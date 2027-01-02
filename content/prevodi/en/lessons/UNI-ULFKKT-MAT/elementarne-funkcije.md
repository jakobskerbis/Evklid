---
izvirnik: 736abd9bc2bd
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First, a puzzle. Every wall between a router and a phone weakens the Wi-Fi signal to about a half. How many walls must the signal pass through to fall below one per cent of its initial power? By trial and error you find $2^{-6} \approx 1.6\,\%$ and $2^{-7} \approx 0.78\,\%$, so seven walls. The reverse question, how many walls correspond to a given power, is answered only by the inverse of the exponential function, the logarithm: $\log_2 100 \approx 6.64$. We write such relationships with a handful of **elementary functions**: powers and roots, polynomials, rational functions, the exponential and logarithmic functions, and the trigonometric (circular) functions and their inverses.

You already met these functions at grammar school, mostly in concrete examples. At university we need them more precisely, because we build limits, derivatives, integrals and differential equations on them. So we must know:

- where a function is defined and which values it takes,
- which properties it has (monotonicity, being even or odd, periodicity, boundedness),
- when it has an **inverse function** and how we calculate it,
- how the exponential, logarithmic and trigonometric functions and their inverses behave.

Anyone who knows these functions well will later find it much easier to differentiate, integrate and understand models in chemistry, biology and engineering.

## Razlaga

**1. Function.** A function $f\colon A \to B$ is a rule that assigns to every element $x \in A$ exactly one element $f(x) \in B$. The set $A$ is the **domain** $D_f$, and the set of all values actually taken $f(A) = \{f(x) : x \in A\}$ is the **range** $Z_f$. When a function is given only by a formula, we take $D_f$ to be the largest set of real numbers for which the formula makes sense. We watch out for three conditions: a denominator must not be $0$, there must be a non-negative number under an even root, and the argument of a logarithm must be positive.

The **graph** of a function is the set of points $\{(x, f(x)) : x \in D_f\}$ in the plane. A vertical line meets the graph of a function at most once.

**2. Properties of functions.**

- **Injectivity:** $f\colon A \to B$ is injective if for all $x_1, x_2 \in A$, $x_1 \neq x_2$ implies $f(x_1) \neq f(x_2)$. Every horizontal line meets the graph at most once.
- **Surjectivity:** $Z_f = B$, that is, for every $y \in B$ there exists $x \in A$ with $f(x) = y$.
- **Bijectivity:** the function is both injective and surjective.
- **Monotonicity:** let $I \subseteq D_f$ (usually an interval). $f$ is **increasing** on $I$ if for all $x_1, x_2 \in I$, $x_1 < x_2$ implies $f(x_1) \le f(x_2)$, and **strictly increasing** if it implies $f(x_1) < f(x_2)$. We define a (strictly) decreasing function similarly.
- **Even and odd functions:** let $D_f$ be symmetric about $0$ ($x \in D_f$ implies $-x \in D_f$). Then $f$ is **even** if $f(-x) = f(x)$ for all $x \in D_f$ (the graph is symmetric about the $y$-axis), and **odd** if $f(-x) = -f(x)$ for all $x \in D_f$ (the graph is symmetric about the origin).
- **Periodicity:** $f$ is periodic with period $\omega > 0$ if for all $x \in D_f$ we have $x + \omega \in D_f$ and $f(x + \omega) = f(x)$. The smallest such $\omega$, if it exists, is called the **fundamental period**.
- **Boundedness:** $f$ is bounded if there exists $M$ such that $|f(x)| \le M$ for all $x \in D_f$.

**Translations and stretches of a graph.** From the graph of $y = f(x)$ we can quickly draw related graphs. The graph of $y = f(x - a)$ is translated by $a$ to the right, the graph of $y = f(x) + b$ by $b$ upwards. The graph of $y = c \cdot f(x)$ is stretched vertically by the factor $c$, and the graph of $y = f(kx)$ is compressed horizontally by the factor $k$ (for $k > 1$). The graph of $y = -f(x)$ is reflected in the $x$-axis, the graph of $y = f(-x)$ in the $y$-axis. So, for example, we get the graph of $y = 2\sin(3x) + 1$ from the sine curve by compressing it to the period $\frac{2\pi}{3}$, stretching it to the amplitude $2$ and raising it by $1$.

**3. Composition and the inverse function.** The **composition** of functions is $(g \circ f)(x) = g(f(x))$: first $f$ acts, then $g$. For example, for $f(x) = x^2 + 1$ and $g(x) = \ln x$ we have $(g \circ f)(x) = \ln(x^2 + 1)$. Composition is not commutative: $(f \circ g)(x) = (\ln x)^2 + 1$ is a different function.

**Theorem.** A function $f\colon A \to B$ has an **inverse function** $f^{-1}\colon B \to A$ if and only if it is bijective. (Surjectivity ensures that every $y \in B$ has at least one preimage, and injectivity that there is only one.) For a bijective $f\colon D_f \to Z_f$ we therefore have $f^{-1}\colon Z_f \to D_f$ and

$$f^{-1}(f(x)) = x \ \text{for } x \in D_f, \qquad f(f^{-1}(y)) = y \ \text{for } y \in Z_f.$$

The domain and the range swap roles. The graph of $f^{-1}$ is the mirror image of the graph of $f$ in the line $y = x$. We calculate the inverse function by expressing $x$ in terms of $y$ in the equation $y = f(x)$ and then renaming the variables. Careful: $f^{-1}(x)$ is not the same as $\frac{1}{f(x)}$.

:::premisli
Why does the function $x^2$ have no inverse on the whole of $\mathbb{R}$?
---
The horizontal line $y = 4$ meets the graph at the points $x = -2$ and $x = 2$. The inverse would have to assign two values to the number $4$, but a function assigns exactly one to every argument.
:::

The easiest way to show injectivity is through monotonicity.

**Theorem.** Let $f\colon D \to \mathbb{R}$ be strictly increasing. Then $f$ is injective, and its inverse $f^{-1}\colon f(D) \to D$ is also strictly increasing. (The same holds for a strictly decreasing function.)

*Proof.* Let $x_1 \neq x_2$, say $x_1 < x_2$. Then $f(x_1) < f(x_2)$, so $f(x_1) \neq f(x_2)$, and therefore $f$ is injective. Let $y_1 < y_2$ be from $f(D)$ and let $x_i = f^{-1}(y_i)$. If we had $x_1 \ge x_2$, then by monotonicity $y_1 = f(x_1) \ge f(x_2) = y_2$, which is a contradiction. So $x_1 < x_2$. $\square$

When $f$ is not injective, we **restrict** it to an interval on which it is strictly monotonic. This is how we get $\sqrt{x}$ as the inverse of the function $x^2$ restricted to $[0, \infty)$.

**4. Powers, polynomials, rational functions.** The power function $x^n$ is even for even $n$ and odd for odd $n$. A **polynomial** of degree $n$ is $p(x) = a_n x^n + \dots + a_1 x + a_0$ with $a_n \neq 0$; it is defined on the whole of $\mathbb{R}$ and has at most $n$ real zeros. A **rational function** is a quotient of polynomials $\frac{p(x)}{q(x)}$; it is defined everywhere except at the zeros of the denominator, where it has poles (near the vertical asymptote the graph runs off to $\pm\infty$) or holes, if the zero of the denominator cancels with the numerator.

**5. The exponential function.** For a base $a > 0$, $a \neq 1$, the function $f(x) = a^x$ is defined on $\mathbb{R}$ and its range is $(0, \infty)$. For $a > 1$ it is strictly increasing, for $0 < a < 1$ strictly decreasing. It always passes through the point $(0, 1)$. Rules: $a^{x+y} = a^x a^y$, $(a^x)^y = a^{xy}$, $a^{-x} = \frac{1}{a^x}$. A special role is played by the **natural exponential function** $e^x$ with base $e \approx 2.718$, which we will meet again with derivatives: it is the only exponential function that is equal to itself after differentiation.

**6. The logarithmic function.** The pattern comes first, then the rule. Write down some powers of the number $2$:

| $n$ | $2^n$ |
|---|---|
| $1$ | $2$ |
| $2$ | $4$ |
| $3$ | $8$ |
| $4$ | $16$ |
| $5$ | $32$ |

Multiply two values from the right-hand column, for example $4 \cdot 8 = 32$, and look at the exponents: $2 + 3 = 5$. Multiplying the values corresponds to adding the exponents. The function that takes the value $2^n$ back to the exponent $n$ therefore turns multiplication into addition.

:::premisli
What is $\log_2 (8 \cdot 16)$, without multiplying?
---
$3 + 4 = 7$, because $8 = 2^3$ and $16 = 2^4$. Indeed $2^7 = 128 = 8 \cdot 16$.
:::

This function is the **logarithm**: $\log_a x$ is the inverse of the exponential function $a^x$:

$$y = \log_a x \iff a^y = x, \qquad x > 0.$$

So $D = (0, \infty)$ and $Z = \mathbb{R}$, and the graph passes through $(1, 0)$. For $a > 0$, $a \neq 1$, $x, y > 0$ and $r \in \mathbb{R}$ we have the rules $\log_a(xy) = \log_a x + \log_a y$, $\log_a \frac{x}{y} = \log_a x - \log_a y$, $\log_a x^r = r \log_a x$ and the change of base $\log_a x = \frac{\ln x}{\ln a}$.

*Derivation.* Let $u = \log_a x$ and $v = \log_a y$, so $a^u = x$ and $a^v = y$. Then $a^{u+v} = a^u a^v = xy$, so $\log_a(xy) = u + v$. From $x^r = (a^u)^r = a^{ru}$ it follows that $\log_a x^r = r\log_a x$, and the quotient rule follows from $\frac{x}{y} = x \cdot y^{-1}$ and $\log_a y^{-1} = -\log_a y$. For the change of base we apply $\ln$ to the equality $x = a^{\log_a x}$: $\ln x = \log_a x \cdot \ln a$, and divide by $\ln a \neq 0$. $\square$ The natural logarithm is $\ln x = \log_e x$ and the common logarithm is $\log x = \log_{10} x$. We have $e^{\ln x} = x$ for $x > 0$ and $\ln e^x = x$ for all $x$.

**7. Trigonometric (circular) functions.** On the unit circle, the point at angle $x$ (in radians) has the coordinates $(\cos x, \sin x)$. The functions $\sin$ and $\cos$ are defined on $\mathbb{R}$, their range is $[-1, 1]$ and their period is $2\pi$. Sine is odd, cosine is even. We have $\sin^2 x + \cos^2 x = 1$. The tangent $\tan x = \frac{\sin x}{\cos x}$ is not defined at the points $x = \frac{\pi}{2} + k\pi$, $k \in \mathbb{Z}$, has the period $\pi$ and is odd; the cotangent $\cot x = \frac{\cos x}{\sin x}$ is not defined at $x = k\pi$. In analysis we always measure angles in radians: $180^\circ = \pi\,\mathrm{rad}$.

**8. Inverse trigonometric functions.** The trigonometric functions are not injective, so we restrict them before inverting:

- $\arcsin\colon [-1, 1] \to [-\frac{\pi}{2}, \frac{\pi}{2}]$ is the inverse of sine restricted to $[-\frac{\pi}{2}, \frac{\pi}{2}]$,
- $\arccos\colon [-1, 1] \to [0, \pi]$ is the inverse of cosine restricted to $[0, \pi]$,
- $\arctan\colon \mathbb{R} \to (-\frac{\pi}{2}, \frac{\pi}{2})$ is the inverse of tangent restricted to $(-\frac{\pi}{2}, \frac{\pi}{2})$.

So, for example, $\arcsin(\sin x) = x$ only for $x \in [-\frac{\pi}{2}, \frac{\pi}{2}]$, whereas $\sin(\arcsin x) = x$ holds for all $x \in [-1, 1]$.

**Proposition.** For every $x \in [-1, 1]$ we have $\arcsin x + \arccos x = \frac{\pi}{2}$ and $\cos(\arcsin x) = \sqrt{1 - x^2}$.

*Proof.* Let $\alpha = \arcsin x$, so $\alpha \in [-\frac{\pi}{2}, \frac{\pi}{2}]$ and $\sin\alpha = x$. The angle $\frac{\pi}{2} - \alpha$ lies in $[0, \pi]$ and $\cos(\frac{\pi}{2} - \alpha) = \sin\alpha = x$; since $\arccos x$ is the only angle in $[0, \pi]$ with cosine $x$, we have $\arccos x = \frac{\pi}{2} - \alpha$. Since $\alpha \in [-\frac{\pi}{2}, \frac{\pi}{2}]$, we have $\cos\alpha \ge 0$; from $\cos^2\alpha = 1 - \sin^2\alpha = 1 - x^2$ it therefore follows that $\cos(\arcsin x) = \sqrt{1 - x^2}$. $\square$

**9. Hyperbolic functions.** With catenaries, in thermodynamics and in solving differential equations we also meet $\sinh x = \frac{e^x - e^{-x}}{2}$ (odd) and $\cosh x = \frac{e^x + e^{-x}}{2}$ (even), for which $\cosh^2 x - \sinh^2 x = 1$ holds for all $x \in \mathbb{R}$. Proof: $\cosh^2 x - \sinh^2 x = \frac{(e^{2x} + 2 + e^{-2x}) - (e^{2x} - 2 + e^{-2x})}{4} = \frac{4}{4} = 1$.

**Elementary functions** are all the functions that we get from constants, powers and the exponential, logarithmic, trigonometric and inverse trigonometric functions with finitely many additions, subtractions, multiplications, divisions and compositions.

## Rešeni primeri

### Example 1 (easier)

Determine the domain of the function $f(x) = \ln(4 - x^2) + \sqrt{x + 1}$.

**Podatki:** $f(x) = \ln(4 - x^2) + \sqrt{x + 1}$
**Iščemo:** the domain $D_f$

:::formula
The argument of the logarithm must be positive: $4 - x^2 > 0$. There must be a non-negative number under an even root: $x + 1 \ge 0$. $D_f$ is the intersection of the two sets.
:::

**Rešitev:**

1. Logarithm: $4 - x^2 > 0 \iff x^2 < 4 \iff -2 < x < 2$, so $x \in (-2, 2)$.
2. Root: $x + 1 \ge 0 \iff x \ge -1$, so $x \in [-1, \infty)$.
3. The intersection, because both conditions must hold at once: $(-2, 2) \cap [-1, \infty) = [-1, 2)$.
4. Check: $f(-1) = \ln 3 + 0$ exists, but $x = 2$ gives $\ln 0$, which does not exist.
5. Answer: the domain is $D_f = [-1, 2)$.

### Example 2

Show that the function $f(x) = \dfrac{2x + 1}{x - 3}$ is injective and calculate its inverse function. Determine the domain and range of both functions.

**Podatki:** $f(x) = \dfrac{2x + 1}{x - 3}$, $D_f = \mathbb{R} \setminus \{3\}$
**Iščemo:** $f^{-1}(x)$, $D_{f^{-1}}$ and $Z_{f^{-1}}$

:::formula
From $y = f(x)$ we express $x$; then we swap the labels. We have $D_{f^{-1}} = Z_f$ and $Z_{f^{-1}} = D_f$.
:::

**Rešitev:**

1. Write $y = \dfrac{2x + 1}{x - 3}$ and multiply by $x - 3$: $y(x - 3) = 2x + 1$.
2. Rearrange: $yx - 3y = 2x + 1$, so $x(y - 2) = 3y + 1$.
3. For $y \neq 2$ we get exactly one solution $x = \dfrac{3y + 1}{y - 2}$. Since every value $y$ has at most one $x$, $f$ is injective. The function does not take the value $y = 2$ (the equation $0 = 7$ has no solution), so $Z_f = \mathbb{R} \setminus \{2\}$.
4. Rename the variables so that $x$ is again the independent variable: $f^{-1}(x) = \dfrac{3x + 1}{x - 2}$.
5. Check: $f(4) = \frac{9}{1} = 9$ and $f^{-1}(9) = \frac{28}{7} = 4$.
6. Answer: $f^{-1}(x) = \dfrac{3x + 1}{x - 2}$, $D_{f^{-1}} = \mathbb{R} \setminus \{2\}$ and $Z_{f^{-1}} = \mathbb{R} \setminus \{3\}$. The graph of $f$ has the vertical asymptote $x = 3$ and the horizontal asymptote $y = 2$, and for the graph of $f^{-1}$ it is exactly the other way round.

### Example 3 (harder)

In a first-order reaction the amount concentration of the reactant falls according to the law $c(t) = c_0 e^{-kt}$, but $c_0$ and $k$ are not known. In the laboratory we measure $c = 0.64\,\mathrm{mol/L}$ at $t_1 = 5\,\mathrm{min}$ and $c = 0.32\,\mathrm{mol/L}$ at $t_2 = 20\,\mathrm{min}$. Determine the rate constant $k$, the half-life and the initial concentration $c_0$, express time as a function of concentration (with its domain) and calculate when the concentration falls to $0.08\,\mathrm{mol/L}$.

**Podatki:** $c(t) = c_0 e^{-kt}$, $c(t_1) = 0.64\,\mathrm{mol/L}$ at $t_1 = 5\,\mathrm{min}$, $c(t_2) = 0.32\,\mathrm{mol/L}$ at $t_2 = 20\,\mathrm{min}$, final concentration $c = 0.08\,\mathrm{mol/L}$
**Iščemo:** $k$, the half-life $t_{1/2}$, $c_0$, the inverse function $t(c)$ and the time $t$ at which $c = 0.08\,\mathrm{mol/L}$

:::formula
Quotient of the measurements: $\dfrac{c(t_1)}{c(t_2)} = e^{k(t_2 - t_1)}$. The logarithm is the inverse of the exponential function: $e^{u} = v \iff u = \ln v$. So from $c = c_0 e^{-kt}$ it follows that $t = \dfrac{1}{k} \ln \dfrac{c_0}{c}$ and $t_{1/2} = \dfrac{\ln 2}{k}$.
:::

**Rešitev:**

1. Divide the measurements so that the unknown $c_0$ cancels: $\dfrac{c(t_1)}{c(t_2)} = \dfrac{c_0 e^{-kt_1}}{c_0 e^{-kt_2}} = e^{k(t_2 - t_1)}$, so $e^{15k} = \dfrac{0.64}{0.32} = 2$ ($k$ in $\mathrm{min^{-1}}$).
2. Take logarithms, because $\ln$ is the inverse of the function $e^x$: $15k = \ln 2$, so $k = \dfrac{0.6931}{15\,\mathrm{min}} \approx 0.0462\,\mathrm{min^{-1}}$.
3. Half-life: from $\frac{c_0}{2} = c_0 e^{-kt_{1/2}}$ it follows that $t_{1/2} = \dfrac{\ln 2}{k} = 15\,\mathrm{min}$. The measurements already show this: in $15\,\mathrm{min}$ the concentration fell to a half. It is independent of $c_0$.
4. The initial concentration from the first measurement: $c_0 = c(t_1)\, e^{kt_1}$, where $e^{5k} = 2^{5/15} = 2^{1/3} \approx 1.260$, so $c_0 \approx 0.64 \cdot 1.260\,\mathrm{mol/L} \approx 0.806\,\mathrm{mol/L}$.
5. The inverse function: from $\frac{c}{c_0} = e^{-kt}$, taking logarithms, $t(c) = \dfrac{1}{k} \ln \dfrac{c_0}{c}$. Since $c(t)$ is strictly decreasing for $t \ge 0$ with the range $(0, c_0]$, $t(c)$ is defined for $0 < c \le c_0$.
6. For $c = 0.08\,\mathrm{mol/L}$: $\dfrac{1}{k} = \dfrac{15\,\mathrm{min}}{\ln 2} \approx 21.64\,\mathrm{min}$ and $\ln\dfrac{0.806}{0.08} \approx 2.310$, so $t \approx 21.64 \cdot 2.310\,\mathrm{min} \approx 50.0\,\mathrm{min}$.
7. Check without a calculator: from $0.32$ to $0.08\,\mathrm{mol/L}$ the concentration falls to a quarter, so in two half-lives: $20\,\mathrm{min} + 2 \cdot 15\,\mathrm{min} = 50\,\mathrm{min}$ ✓.
8. Answer: $k \approx 0.0462\,\mathrm{min^{-1}}$, the half-life is $15\,\mathrm{min}$, the initial concentration is about $0.806\,\mathrm{mol/L}$, $t(c) = \frac{1}{k}\ln\frac{c_0}{c}$ for $0 < c \le c_0$, and the concentration $0.08\,\mathrm{mol/L}$ is reached after $50\,\mathrm{min}$.

### Example 4: your turn

During fast charging a phone charges according to the model $Q(t) = 100\,\% \cdot \left(1 - e^{-t/30}\right)$, where $t$ is the time in minutes from the start of charging an empty battery. Express time as a function of the charge level and calculate when the battery is charged to $80\,\%$.

**Podatki:** $Q(t) = 100\,\% \cdot \left(1 - e^{-t/30}\right)$, $t$ in minutes, target charge level $Q = 80\,\%$
**Iščemo:** the inverse function $t(Q)$ and the time $t$ at $Q = 80\,\%$

:::formula
$e^{u} = v \iff u = \ln v$ for $v > 0$.
:::

**Rešitev:**

1. Divide by $100\,\%$ and isolate the exponential function: $e^{-t/30} = 1 - \frac{Q}{100\,\%}$.
2. Take logarithms, because $\ln$ is the inverse of the function $e^x$: $-\frac{t}{30} = \ln\left(1 - \frac{Q}{100\,\%}\right)$, so $t(Q) = -30\,\mathrm{min} \cdot \ln\left(1 - \frac{Q}{100\,\%}\right)$.
3. Substitute $Q = 80\,\%$ and think about the values of $Q$ for which $t(Q)$ is defined at all.

:::premisli
When is the battery charged to $80\,\%$, and what does the model say about $100\,\%$?
---
$t = -30\,\mathrm{min} \cdot \ln 0.2 = 30\,\mathrm{min} \cdot \ln 5 \approx 48.3\,\mathrm{min}$. The function $t(Q)$ is defined only for $0 \le Q < 100\,\%$: for $Q = 100\,\%$ we would get $\ln 0$, which does not exist, so in this model the battery is never full but only approaches it more and more slowly.
:::

## Pogoste napake

- **Confusing $f^{-1}(x)$ and $\frac{1}{f(x)}$.** For $f(x) = e^x$ we have $f^{-1}(x) = \ln x$, not $e^{-x}$. With a function, the symbol $^{-1}$ means the inverse, not the reciprocal.
- **Forgotten restriction.** A student writes that $\sqrt{x}$ is the inverse of $x^2$ on the whole of $\mathbb{R}$. The function $x^2$ is not injective on $\mathbb{R}$, so it has no inverse; we must restrict it to $[0, \infty)$.
- **Wrong rules for logarithms.** $\ln(x + y) \neq \ln x + \ln y$ and $\ln(xy) \neq \ln x \cdot \ln y$. Correct: $\ln(xy) = \ln x + \ln y$; there is no simple formula for a sum. Watch the base too: for doubling, the number of steps is $\log_2 \frac{N}{N_0}$, not $\ln \frac{N}{N_0}$.
- **$\arcsin(\sin x) = x$ for all $x$.** This is true only for $x \in [-\frac{\pi}{2}, \frac{\pi}{2}]$. For example, $\arcsin(\sin \frac{5\pi}{6}) = \frac{\pi}{6}$.
- **Angles in degrees.** In analysis the arguments of trigonometric functions are in radians. Your calculator should be set to RAD.
- **Forgotten conditions for $D_f$.** For $\ln(x - 1)$ we need $x > 1$, not $x \ge 1$; for $\frac{1}{\sqrt{x}}$ we need $x > 0$.

## Povzetek

- A function assigns exactly one value to every $x \in D_f$; $Z_f$ is the set of all values.
- Properties: injectivity, surjectivity, monotonicity, even ($f(-x) = f(x)$), odd ($f(-x) = -f(x)$), periodicity, boundedness.
- A bijective function has an inverse $f^{-1}$; $D$ and $Z$ swap roles, and the graph is reflected in $y = x$. A function that is not injective is restricted first.
- $a^x$: $D = \mathbb{R}$, $Z = (0, \infty)$; $\log_a x$ is its inverse with $D = (0, \infty)$, $Z = \mathbb{R}$.
- $\sin$, $\cos$: period $2\pi$, range $[-1, 1]$; $\tan$: period $\pi$. We measure angles in radians.
- $\arcsin\colon [-1{,}1] \to [-\frac{\pi}{2}, \frac{\pi}{2}]$, $\arccos\colon [-1{,}1] \to [0, \pi]$, $\arctan\colon \mathbb{R} \to (-\frac{\pi}{2}, \frac{\pi}{2})$.

## Za izpit

You must be able to state:

- the definition of a function, domain and range, and of injectivity, surjectivity and bijectivity;
- the theorem: $f\colon A \to B$ has an inverse if and only if it is bijective; the theorem on a strictly monotonic function and its inverse, with its proof;
- the definitions of $a^x$ and $\log_a x$ with the conditions $a > 0$, $a \neq 1$, $x > 0$, and the derivation of the rules for logarithms and of the change of base;
- the definitions of $\arcsin$, $\arccos$, $\arctan$ with their domains and ranges, and the proof of $\arcsin x + \arccos x = \frac{\pi}{2}$;
- the definitions of $\sinh$ and $\cosh$, and the proof of $\cosh^2 x - \sinh^2 x = 1$.

### Task 1

The function $f(x) = 1 + 2\arcsin\dfrac{x - 3}{2}$ is given. Determine $D_f$ and $Z_f$, justify that $f$ is injective, calculate $f^{-1}$ with its domain and range, and solve the equation $f(x) = 1 + \frac{\pi}{2}$.

**Rešitev:**

1. $\arcsin$ is defined on $[-1, 1]$: $-1 \le \frac{x - 3}{2} \le 1 \iff 1 \le x \le 5$, so $D_f = [1, 5]$.
2. As $x$ runs through $[1, 5]$, $u = \frac{x - 3}{2}$ runs through the whole interval $[-1, 1]$, so $\arcsin u$ runs through $[-\frac{\pi}{2}, \frac{\pi}{2}]$ and $Z_f = [1 - \pi, 1 + \pi] \approx [-2.14,\ 4.14]$.
3. The functions $u = \frac{x - 3}{2}$ and $\arcsin$ are strictly increasing, so their composition is strictly increasing and, by the theorem from the explanation, injective. As a map $D_f \to Z_f$ it is therefore bijective.
4. From $y = 1 + 2\arcsin\frac{x - 3}{2}$ it follows that $\arcsin\frac{x - 3}{2} = \frac{y - 1}{2}$; for $y \in Z_f$ the right-hand side lies in $[-\frac{\pi}{2}, \frac{\pi}{2}]$. We apply $\sin$ to both sides and use $\sin(\arcsin u) = u$: $\frac{x - 3}{2} = \sin\frac{y - 1}{2}$ and $x = 3 + 2\sin\frac{y - 1}{2}$.
5. Rename the variables: $f^{-1}(x) = 3 + 2\sin\dfrac{x - 1}{2}$, $D_{f^{-1}} = [1 - \pi, 1 + \pi]$, $Z_{f^{-1}} = [1, 5]$.
6. The equation: $x = f^{-1}\left(1 + \frac{\pi}{2}\right) = 3 + 2\sin\frac{\pi}{4} = 3 + \sqrt{2} \approx 4.414$, which lies in $D_f$.
7. Check: $f(4) = 1 + 2\arcsin\frac{1}{2} = 1 + \frac{\pi}{3}$ and $f^{-1}\left(1 + \frac{\pi}{3}\right) = 3 + 2\sin\frac{\pi}{6} = 4$ ✓.
8. Answer: $D_f = [1, 5]$, $Z_f = [1 - \pi, 1 + \pi]$, $f^{-1}(x) = 3 + 2\sin\frac{x - 1}{2}$ on $[1 - \pi, 1 + \pi]$ with the range $[1, 5]$, and the solution of the equation is $x = 3 + \sqrt{2}$.

### Task 2

State precisely when a function $f\colon A \to B$ has an inverse function. Prove that $\sinh\colon \mathbb{R} \to \mathbb{R}$ is bijective, derive the formula for its inverse $\operatorname{arsinh}$ and calculate $\operatorname{arsinh}\frac{3}{4}$.

**Rešitev:**

1. $f\colon A \to B$ has an inverse $f^{-1}\colon B \to A$ if and only if it is bijective, that is, injective and surjective.
2. Injectivity: $e^x$ is strictly increasing and $e^{-x}$ strictly decreasing, so $\sinh x = \frac{e^x - e^{-x}}{2}$ is strictly increasing and, by the theorem from the explanation, injective.
3. Surjectivity: for a given $y \in \mathbb{R}$ we solve $\frac{e^x - e^{-x}}{2} = y$. We multiply by $2e^x \neq 0$: $e^{2x} - 2y\,e^x - 1 = 0$, which is a quadratic equation $t^2 - 2yt - 1 = 0$ for $t = e^x$.
4. The solutions are $t = y \pm \sqrt{y^2 + 1}$. Since $\sqrt{y^2 + 1} > |y|$, $y - \sqrt{y^2 + 1} < 0$ and is rejected (because $e^x > 0$), whereas $y + \sqrt{y^2 + 1} > 0$ is admissible. So for every $y$ there exists $x = \ln\left(y + \sqrt{y^2 + 1}\right)$ with $\sinh x = y$, and therefore $\sinh$ is surjective and hence bijective.
5. Rename the variables: $\operatorname{arsinh} x = \ln\left(x + \sqrt{x^2 + 1}\right)$ for all $x \in \mathbb{R}$.
6. $\operatorname{arsinh}\frac{3}{4} = \ln\left(\frac{3}{4} + \sqrt{\frac{9}{16} + 1}\right) = \ln\left(\frac{3}{4} + \frac{5}{4}\right) = \ln 2 \approx 0.693$.
7. Check: $\sinh(\ln 2) = \frac{2 - \frac{1}{2}}{2} = \frac{3}{4}$ ✓. Answer: $\operatorname{arsinh} x = \ln\left(x + \sqrt{x^2 + 1}\right)$ and $\operatorname{arsinh}\frac{3}{4} = \ln 2$.

## Drugače: Na sliki

In the same coordinate system draw the line $y = x$, the graph of $y = e^x$ and the graph of $y = \ln x$. The graph of $e^x$ lies above the $x$-axis, passes through the point $(0, 1)$ and on the left approaches the $x$-axis (horizontal asymptote $y = 0$). The graph of $\ln x$ is its mirror image in the line $y = x$: it lies to the right of the $y$-axis, passes through $(1, 0)$ and descends towards $-\infty$ as $x \to 0^+$ (vertical asymptote $x = 0$).

The same is true of every pair of a function and its inverse. The point $(a, b)$ on the graph of $f$ corresponds to the point $(b, a)$ on the graph of $f^{-1}$:

| $x$ | $e^x$ |
|---|---|
| $-1$ | $0.368$ |
| $0$ | $1$ |
| $1$ | $2.718$ |
| $2$ | $7.389$ |

From the table we read off the points for $\ln x$: $(0.368,\ -1)$; $(1,\ 0)$; $(2.718,\ 1)$; $(7.389,\ 2)$.

For sine, imagine a wavy line between $-1$ and $1$. For $\arcsin$ cut out only the piece from $-\frac{\pi}{2}$ to $\frac{\pi}{2}$, where sine is strictly increasing, and reflect it in $y = x$. You get a short curve from the point $(-1, -\frac{\pi}{2})$ to the point $(1, \frac{\pi}{2})$.

## Drugače: Uporaba v stroki

**pH meter.** $\mathrm{pH} = -\log [\mathrm{H_3O^+}]$ (concentration in $\mathrm{mol/L}$), and the inverse is $[\mathrm{H_3O^+}] = 10^{-\mathrm{pH}}$. A glass electrode gives a voltage that by the Nernst equation is linear in pH, at $25\,^\circ\mathrm{C}$ about $59\,\mathrm{mV}$ per pH unit. That is why we calibrate a pH meter with two buffers: the logarithm turns tenfold changes in concentration into equal steps of voltage.

**Activation energy.** The rate constant follows the Arrhenius equation $k = A\,e^{-E_a/(RT)}$. We take logarithms: $\ln k = \ln A - \frac{E_a}{R}\cdot\frac{1}{T}$. Measurements of $k$ at several temperatures lie on a line with gradient $-\frac{E_a}{R}$ in the graph of $\ln k$ against $\frac{1}{T}$; this is how we read $E_a$ from a linear regression.

**Spectrophotometry.** The transmittance of a solution $\frac{I}{I_0} = 10^{-\varepsilon l c}$ falls exponentially with concentration, whereas the absorbance $\log\frac{I_0}{I} = \varepsilon l c$ is linear (Beer-Lambert law). That is why a calibration line shows absorbance, not transmittance.

**Bioreactor.** In the exponential phase $N(t) = N_0 \cdot 2^{t/T}$ with the generation time $T$. The time to the desired cell density is given by the inverse $t = T \log_2 \frac{N}{N_0}$: from $10^6$ to $10^9$ cells at $T = 20\,\mathrm{min}$ takes $20\,\mathrm{min} \cdot \log_2 1000 \approx 199\,\mathrm{min}$, a good $3$ hours.

## Drugače: Korak za korakom s številkami

Let us calculate values and properties of the function $f(x) = \arctan(2x)$.

1. **Domain.** $\arctan$ is defined on the whole of $\mathbb{R}$, and so is $2x$, so $D_f = \mathbb{R}$.
2. **Range.** Since $2x$ takes all real numbers as values, $f$ takes all the values of $\arctan$: $Z_f = (-\frac{\pi}{2}, \frac{\pi}{2})$. The function is bounded by $\frac{\pi}{2} \approx 1.571$.
3. **Odd function.** $f(-x) = \arctan(-2x) = -\arctan(2x) = -f(x)$, because $\arctan$ is odd. The graph is symmetric about the origin.
4. **Some values.** $f(0) = 0$, $f(\frac{1}{2}) = \arctan 1 = \frac{\pi}{4} \approx 0.785$, $f(-\frac{1}{2}) = -\frac{\pi}{4}$.
5. **Monotonicity.** $2x$ and $\arctan$ are strictly increasing, so their composition is strictly increasing and injective.
6. **Inverse.** $y = \arctan(2x) \iff \tan y = 2x$ for $y \in (-\frac{\pi}{2}, \frac{\pi}{2})$, so $f^{-1}(x) = \frac{1}{2} \tan x$ on the interval $(-\frac{\pi}{2}, \frac{\pi}{2})$.
7. **Check.** $f^{-1}(\frac{\pi}{4}) = \frac{1}{2} \tan \frac{\pi}{4} = \frac{1}{2}$, which agrees with step 4.

## Drugače: Bolj natančno

**Definition of a power with a real exponent.** For rational $r = \frac{p}{q}$ we define $a^r = \sqrt[q]{a^p}$. For irrational $x$ we define $a^x$ as the limit of $a^{r_n}$, where $(r_n)$ is a sequence of rational numbers with the limit $x$. This definition is sound, because $r \mapsto a^r$ is a monotonic function on $\mathbb{Q}$ and the real numbers are complete. In a similar way (with the series $e^x = \sum_{n \ge 0} \frac{x^n}{n!}$) the exponential function is often introduced at the beginning of analysis; the logarithm is then defined as its inverse.

**Decomposition into an even and an odd part.** Every function on a symmetric domain can be written as the sum of an even and an odd function:

$$f(x) = \underbrace{\frac{f(x) + f(-x)}{2}}_{\text{even}} + \underbrace{\frac{f(x) - f(-x)}{2}}_{\text{odd}}.$$

For $f(x) = e^x$ these are exactly $\cosh x$ and $\sinh x$. The decomposition is unique: if $f = g + h$ with $g$ even and $h$ odd, then $f(-x) = g(x) - h(x)$, from which we express $g$ and $h$ with the formulas above.

## Preveri se

? What is $\log_2 8 + \ln e^3$?
- $5$
~ You probably took $\log_2 8$ to be $2$; the logarithm is the exponent $y$ for which $2^y = 8$, and that is $3$.
+ $6$
- $9$
~ You multiplied the partial results $3$ and $3$, but the task adds them.
> $\log_2 8 = 3$, because $2^3 = 8$, and $\ln e^3 = 3$. The sum is $6$.

? What is $\arcsin\left(\sin \frac{5\pi}{6}\right)$?
- $\frac{5\pi}{6}$
~ $\arcsin(\sin x) = x$ holds only for $x \in [-\frac{\pi}{2}, \frac{\pi}{2}]$, but $\frac{5\pi}{6}$ is outside this interval.
+ $\frac{\pi}{6}$
- $-\frac{\pi}{6}$
~ The sine of the angle $\frac{5\pi}{6}$ is positive, so its $\arcsin$ is positive too.
> $\sin \frac{5\pi}{6} = \frac{1}{2}$, and $\arcsin$ returns an angle from $[-\frac{\pi}{2}, \frac{\pi}{2}]$, so $\arcsin \frac{1}{2} = \frac{\pi}{6}$.

? Which function is odd?
+ $f(x) = x^3 - \sin x$
- $f(x) = x^2 + \cos x$
~ Both terms are even, so the sum is even: $f(-x) = f(x)$.
- $f(x) = e^x$
~ $e^{-x}$ is not equal to $-e^x$, since $e^x$ is always positive; the function is neither even nor odd.
> $(-x)^3 - \sin(-x) = -x^3 + \sin x = -(x^3 - \sin x)$. The second function is even, and $e^x$ is neither even nor odd.

? What is the inverse function of the function $f(x) = e^{2x} + 1$?
+ $f^{-1}(x) = \frac{1}{2}\ln(x - 1)$ for $x > 1$
- $f^{-1}(x) = \ln\frac{x - 1}{2}$ for $x > 1$
~ The factor $2$ is in the exponent, so you divide by it only after taking logarithms: from $e^{2x} = y - 1$ it follows that $2x = \ln(y - 1)$.
- $f^{-1}(x) = \frac{1}{e^{2x} + 1}$
~ This is the reciprocal $\frac{1}{f(x)}$; with a function, the symbol $^{-1}$ means the inverse.
> From $y = e^{2x} + 1$ it follows that $e^{2x} = y - 1$ and $x = \frac{1}{2}\ln(y - 1)$. The reciprocal $\frac{1}{f(x)}$ is not the inverse.

? A phone app has $2000$ users, and their number doubles every week: $N(t) = 2000 \cdot 2^t$ ($t$ in weeks). After how many weeks does it have $64\,000$ users?
- after $32$ weeks
~ $32$ is the ratio $\frac{N}{N_0}$; the number of weeks is the exponent for which $2^t = 32$.
+ after $5$ weeks
- after about $3.47$ weeks
~ This is $\ln 32$; for doubling you need $\log_2 32 = \frac{\ln 32}{\ln 2}$.
> $2^t = \frac{64\,000}{2000} = 32$, so $t = \log_2 32 = 5$ weeks.

:::simboli
f | function | |
x | independent variable (argument) | |
y | value of the function | y = f(x) |
D_f | domain of the function f | |
Z_f | range of the function f | |
D_{f^{-1}} | domain of the inverse function | D_{f^{-1}} = Z_f |
Z_{f^{-1}} | range of the inverse function | Z_{f^{-1}} = D_f |
a | base of the exponential function and of the logarithm | | | a > 0, a ≠ 1; in translations of a graph, the shift to the right
e | Euler's number | | | e ≈ 2.718; base of the natural logarithm
u | exponent with base e | u = \ln v |
v | positive value of the power e^u | | | v > 0
c | amount concentration of the reactant | c = c_0 e^{-kt} | mol/L | in stretches of a graph, the factor c
c_0 | initial concentration of the reactant | | mol/L
k | rate constant of the reaction | | min^{-1} | with graphs, the compression factor; k ∈ ℤ with periods
t | time | t = \frac{1}{k} \ln \frac{c_0}{c} | min
Q | charge level of the battery (in per cent) | Q(t) = 100\,\% \cdot (1 - e^{-t/30}) | | in Example 4
:::
