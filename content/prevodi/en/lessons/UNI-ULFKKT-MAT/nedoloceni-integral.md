---
izvirnik: 84ba1f44ff0a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When we differentiate a function, we get its rate of change. In science, however, it is very often the rate that we know, while the quantity itself is what we are looking for: from the rate of a reaction we want the concentration, from the acceleration the velocity and position, from the growth rate of a population its size. The operation inverse to differentiation is **integration**.

The **indefinite integral** is the family of all functions whose derivative is the given function. We need it to calculate definite integrals (areas, volumes, work), and above all to solve **differential equations**, with which we describe kinetics, growth, cooling, oscillations and electric circuits.

Differentiation is “mechanical”: for every elementary function we have rules that always lead to a result. Integration is more demanding. We have a rule for a sum, but none for a product, a quotient or a composite function. That is why we learn some **methods** that reduce harder integrals to standard ones:

- **introducing a new variable** (substitution),
- **integration by parts**,
- **decomposition of rational functions into partial fractions**.

## Razlaga

**1. Antiderivative.** A function $F$ is an **antiderivative** (primitive function) of the function $f$ on the interval $I$ if $F'(x) = f(x)$ for all $x \in I$. Example: $F(x) = x^3$ is an antiderivative of $f(x) = 3x^2$. So are $x^3 + 5$ and $x^3 - \pi$, because the constant disappears on differentiation.

**Theorem.** Let $F$ and $G$ be antiderivatives of the same function $f$ on an **interval** $I$. Then there is a constant $C$ such that $G(x) = F(x) + C$ for all $x \in I$.

*Proof.* For $H = G - F$ we have $H' = f - f = 0$ on $I$. For any $x_1 < x_2$ from $I$, the mean value theorem (Lagrange's theorem) gives a $\xi \in (x_1, x_2)$ with $H(x_2) - H(x_1) = H'(\xi)(x_2 - x_1) = 0$, so $H$ is constant. $\square$

The condition “interval” is essential: on $\mathbb R \setminus \{0\}$ the constant can be different on each part. Every **continuous** function on an interval has an antiderivative (the fundamental theorem of calculus), but it is not necessarily elementary. The **indefinite integral** is the set of all antiderivatives:

$$\int f(x)\, dx = F(x) + C, \qquad C \in \mathbb{R}.$$

The constant $C$ is the **constant of integration**. Every result can be checked by differentiation.

**2. Table of standard integrals.**

| $f(x)$ | $\int f(x)\, dx$ |
|---|---|
| $x^n$, $n \neq -1$ | $\frac{x^{n+1}}{n + 1} + C$ |
| $\frac{1}{x}$ | $\ln|x| + C$ |
| $e^x$ | $e^x + C$ |
| $a^x$, $a > 0$, $a \neq 1$ | $\frac{a^x}{\ln a} + C$ |
| $\sin x$ | $-\cos x + C$ |
| $\cos x$ | $\sin x + C$ |
| $\frac{1}{\cos^2 x}$ | $\tan x + C$ |
| $\frac{1}{1 + x^2}$ | $\arctan x + C$ |
| $\frac{1}{\sqrt{1 - x^2}}$ | $\arcsin x + C$ |

**Linearity:** $\int (\alpha f + \beta g)\, dx = \alpha \int f\, dx + \beta \int g\, dx$, because $(\alpha F + \beta G)' = \alpha f + \beta g$. We therefore integrate polynomials term by term.

**Linear argument.** If $\int f(x)\, dx = F(x) + C$, then $\int f(ax + b)\, dx = \frac{1}{a} F(ax + b) + C$ for $a \neq 0$. For example, $\int e^{3x}\, dx = \frac{1}{3} e^{3x} + C$ and $\int \cos(2x + 1)\, dx = \frac{1}{2}\sin(2x + 1) + C$.

**3. Introducing a new variable (substitution).**

**Theorem.** Let $g$ be continuously differentiable on the interval $I$, let $f$ be continuous on an interval containing $g(I)$, and let $F$ be an antiderivative of $f$. Then

$$\int f(g(x))\, g'(x)\, dx = F(g(x)) + C, \quad \text{in short} \quad \int f(g(x))\, g'(x)\, dx = \int f(t)\, dt, \qquad t = g(x),\ dt = g'(x)\, dx.$$

*Proof:* by the chain rule, $\big(F(g(x))\big)' = F'(g(x))\, g'(x) = f(g(x))\, g'(x)$.

Procedure: (1) in the integrand we find an inner function $g(x)$ whose derivative (up to a constant factor) is also in the integrand, (2) we introduce $t = g(x)$ and express $dx$ or $g'(x)\, dx$ in terms of $dt$, (3) we integrate in the variable $t$, (4) we put $t = g(x)$ back.

An important special case is the **logarithmic integral**:

$$\int \frac{g'(x)}{g(x)}\, dx = \ln|g(x)| + C,$$

which holds on an interval where $g(x) \neq 0$: with $t = g(x)$ we get $\int \frac{dt}{t} = \ln|t| + C$.

For example, $\int \tan x\, dx = \int \frac{\sin x}{\cos x}\, dx = -\ln|\cos x| + C$, because the numerator is $\sin x = -(\cos x)'$.

:::premisli
Can you calculate $\int e^{x^2}\, dx$ with the substitution $t = x^2$? What about $\int x\, e^{x^2}\, dx$?
---
Not the first one: $dt = 2x\, dx$, but there is no factor $x$ in the integrand. In the second one $x\, dx = \frac12\, dt$, so $\int x\, e^{x^2}\, dx = \frac12 e^{x^2} + C$.
:::

**4. Integration by parts.**

**Theorem.** Let $u$ and $v$ be continuously differentiable on the interval $I$. Then

$$\int u\, v'\, dx = uv - \int u'\, v\, dx, \qquad \text{in short} \qquad \int u\, dv = uv - \int v\, du.$$

*Derivation:* $(uv)' = u'v + uv'$, so $uv$ is an antiderivative of $u'v + uv'$, $\int (u'v + uv')\, dx = uv + C$. By linearity, $\int uv'\, dx = uv - \int u'v\, dx$.

We split the integrand into two parts: $u$, which we differentiate, and $dv$, which we integrate. The choice is good if the new integral $\int v\, du$ is simpler than the original one. A practical rule: for $u$ we choose the function that gets simpler on differentiation. Logarithms and inverse trigonometric (arc) functions, such as $\arctan x$, come first, then polynomials; for $dv$ we prefer to take an exponential or trigonometric function.

Typical examples: $\int x e^x\, dx$ ($u = x$), $\int x \sin x\, dx$ ($u = x$), $\int \ln x\, dx$ ($u = \ln x$, $dv = dx$), $\int \arctan x\, dx$ ($u = \arctan x$). Sometimes we repeat the procedure, and for $\int e^x \sin x\, dx$ two steps give an equation for the integral we want.

Let us look at this “circular” example. We write $I = \int e^x \sin x\, dx$. The first time we take $u = \sin x$, $dv = e^x\, dx$ and get $I = e^x \sin x - \int e^x \cos x\, dx$. The second time we take $u = \cos x$, $dv = e^x\, dx$: $\int e^x \cos x\, dx = e^x \cos x + \int e^x \sin x\, dx = e^x\cos x + I$. Together this gives $I = e^x \sin x - e^x \cos x - I$, from which $I = \frac{e^x}{2}(\sin x - \cos x) + C$. It is important to choose the same type of function for $dv$ in both steps (here the exponential), otherwise we come back to where we started.

In $\int \ln x\, dx$ the second factor is hidden: we write $\ln x \cdot 1$, take $u = \ln x$, $dv = dx$ and get $x\ln x - \int x \cdot \frac{1}{x}\, dx = x\ln x - x + C$.

**5. Rational functions.** We solve the integral $\int \frac{p(x)}{q(x)}\, dx$, where $p$ and $q$ are polynomials, in three steps.

1. **Division.** If the degree of $p$ is greater than or equal to the degree of $q$, we divide the polynomials: $\frac{p}{q} = s(x) + \frac{r(x)}{q(x)}$, where the remainder $r$ has a lower degree than $q$. We integrate the polynomial $s$ term by term.
2. **Factorisation of the denominator** into linear factors $(x - a)$ and irreducible quadratic factors $x^2 + px + q$ (with a negative discriminant).
3. **Partial fractions.** Each factor $(x - a)^k$ has the terms $\frac{A_1}{x - a} + \dots + \frac{A_k}{(x - a)^k}$, and an irreducible quadratic factor has the term $\frac{Bx + C}{x^2 + px + q}$ (while a factor $(x^2 + px + q)^m$ has the terms $\frac{B_1x + C_1}{x^2 + px + q} + \dots + \frac{B_mx + C_m}{(x^2 + px + q)^m}$). We find the unknown coefficients by multiplying by the denominator and comparing coefficients, or by substituting suitable values of $x$.

**Theorem (partial fraction decomposition).** Let $r$ and $q$ be real polynomials with $\deg r < \deg q$. Then $\frac{r}{q}$ can be written as a sum of partial fractions of the above form that correspond to the factors of $q$, and in exactly one way. Since every real polynomial factorises into linear and irreducible quadratic factors, every rational function has an elementary antiderivative.

The individual terms are integrated as follows:

$$\int \frac{dx}{x - a} = \ln|x - a| + C, \qquad \int \frac{dx}{(x - a)^k} = \frac{-1}{(k - 1)(x - a)^{k-1}} + C \ (k \ge 2),$$

$$\int \frac{dx}{x^2 + a^2} = \frac{1}{a} \arctan\frac{x}{a} + C \quad (a > 0).$$

*Derivation of the last one:* with $x = at$, $dx = a\, dt$ we have $\int \frac{a\, dt}{a^2(t^2 + 1)} = \frac1a \arctan t + C$.

:::premisli
Write down the form of the partial fraction decomposition of $\frac{x + 5}{(x - 1)^2(x^2 + 4)}$. How many unknown coefficients does it have?
---
$\frac{A}{x - 1} + \frac{B}{(x - 1)^2} + \frac{Cx + D}{x^2 + 4}$, so four, the same as the degree of the denominator.
:::

For a general quadratic denominator we complete the square and split the numerator into a part that is the derivative of the denominator (which gives a logarithm) and a constant (which gives an arctangent).

An example with a quadratic denominator: $\int \frac{dx}{x^2 + 2x + 5}$. The discriminant is $4 - 20 < 0$, so we do not factorise the denominator. We complete the square: $x^2 + 2x + 5 = (x + 1)^2 + 4$. With the substitution $t = x + 1$ we get $\int \frac{dt}{t^2 + 2^2} = \frac{1}{2}\arctan\frac{x + 1}{2} + C$.

**6. How to choose the method.** With a new integral we ask ourselves a few questions in order.

1. Is the integral a standard one or a sum of standard ones (perhaps after rewriting, e.g. expanding a bracket or dividing)? Then we integrate term by term.
2. Does the integrand contain a composite function whose inner function has its derivative (up to a constant) in the integrand too? Then we use substitution.
3. Is the integrand a product of two different types of function, for example a polynomial and an exponential, trigonometric or logarithmic function? Then we try integration by parts.
4. Is the integrand a quotient of polynomials? Then we divide and decompose into partial fractions.

**Powers of trigonometric functions.** For $\int \sin^2 x\, dx$ we use the half-angle formula $\sin^2 x = \frac{1 - \cos 2x}{2}$ and get $\frac{x}{2} - \frac{\sin 2x}{4} + C$. For $\int \sin^3 x\, dx$ we save one factor $\sin x$ for the differential: $\sin^3 x = (1 - \cos^2 x)\sin x$, and introduce $t = \cos x$.

Integration is a skill that we learn by practice. The same integral can often be solved in several ways; the results may then differ by a constant, but they are all correct.

## Rešeni primeri

### Example 1 (easier)

Calculate $\displaystyle \int x (x^2 + 1)^5\, dx$.

**Podatki:** the integrand $f(x) = x(x^2 + 1)^5$
**Iščemo:** the indefinite integral $\int f(x)\, dx$

:::formula
Substitution: $t = g(x)$, $dt = g'(x)\, dx$, $\int f(g(x))\, g'(x)\, dx = \int f(t)\, dt$. Power: $\int t^n\, dt = \frac{t^{n+1}}{n+1} + C$.
:::

**Rešitev:**

1. The inner function is $t = x^2 + 1$; its derivative $2x$ is in the integrand, up to the factor $2$.
2. $dt = 2x\, dx$, so $x\, dx = \frac{1}{2}\, dt$.
3. $\int x(x^2 + 1)^5\, dx = \int t^5 \cdot \frac{1}{2}\, dt = \frac{1}{2} \cdot \frac{t^6}{6} + C = \frac{t^6}{12} + C$.
4. We return to the original variable: $\frac{(x^2 + 1)^6}{12} + C$.
5. Check: $\left(\frac{(x^2 + 1)^6}{12}\right)' = \frac{6(x^2 + 1)^5 \cdot 2x}{12} = x(x^2 + 1)^5$.
6. Answer: $\int x(x^2 + 1)^5\, dx = \frac{(x^2 + 1)^6}{12} + C$.

### Example 2

Calculate $\displaystyle \int x \ln x\, dx$ for $x > 0$.

**Podatki:** the integrand $f(x) = x \ln x$, $x > 0$
**Iščemo:** the indefinite integral $\int x \ln x\, dx$

:::formula
Integration by parts: $\int u\, dv = uv - \int v\, du$. For $u$ we choose the logarithm, because it gets simpler on differentiation.
:::

**Rešitev:**

1. We choose $u = \ln x$ and $dv = x\, dx$.
2. Then $du = \frac{1}{x}\, dx$ and $v = \frac{x^2}{2}$.
3. $\int x \ln x\, dx = \frac{x^2}{2}\ln x - \int \frac{x^2}{2} \cdot \frac{1}{x}\, dx = \frac{x^2}{2}\ln x - \frac{1}{2}\int x\, dx$.
4. $\frac{1}{2}\int x\, dx = \frac{x^2}{4}$, so the result is $\frac{x^2}{2}\ln x - \frac{x^2}{4} + C$.
5. Check: $\left(\frac{x^2}{2}\ln x - \frac{x^2}{4}\right)' = x \ln x + \frac{x^2}{2} \cdot \frac{1}{x} - \frac{x}{2} = x \ln x$.
6. Answer: $\int x \ln x\, dx = \frac{x^2}{2}\ln x - \frac{x^2}{4} + C = \frac{x^2}{4}(2\ln x - 1) + C$.

### Example 3 (harder)

Calculate $\displaystyle \int \frac{2x^2 + 4x + 2}{(x - 1)(x^2 + 2x + 5)}\, dx$.

**Podatki:** a rational function with numerator $r(x) = 2x^2 + 4x + 2$ and denominator $q(x) = (x - 1)(x^2 + 2x + 5)$
**Iščemo:** the indefinite integral

:::formula
$\frac{r(x)}{(x - a)(x^2 + px + q)} = \frac{A}{x - a} + \frac{Bx + C}{x^2 + px + q}$; $\int \frac{g'}{g}\, dx = \ln|g| + C$, $\int \frac{dt}{t^2 + a^2} = \frac1a \arctan\frac ta + C$.
:::

**Rešitev:**

1. The degree of the numerator ($2$) is less than the degree of the denominator ($3$), so no division is needed. The factor $x^2 + 2x + 5$ has discriminant $4 - 20 = -16 < 0$ and is irreducible.
2. We set up: $2x^2 + 4x + 2 = A(x^2 + 2x + 5) + (Bx + C)(x - 1)$.
3. For $x = 1$: $8 = 8A$, $A = 1$.
4. We compare coefficients: at $x^2$: $A + B = 2$, so $B = 1$; constant term: $5A - C = 2$, so $C = 3$. Check at $x$: $2A - B + C = 2 - 1 + 3 = 4$.
5. First term: $\int \frac{dx}{x - 1} = \ln|x - 1|$.
6. We split the second term into the derivative of the denominator and a constant: $x + 3 = \frac12(2x + 2) + 2$, so $\int \frac{x + 3}{x^2 + 2x + 5}\, dx = \frac12\ln(x^2 + 2x + 5) + 2\int \frac{dx}{(x + 1)^2 + 4}$.
7. With $t = x + 1$: $2\int \frac{dt}{t^2 + 2^2} = 2 \cdot \frac12 \arctan\frac t2 = \arctan\frac{x + 1}{2}$.
8. Answer: $\int \frac{2x^2 + 4x + 2}{(x - 1)(x^2 + 2x + 5)}\, dx = \ln|x - 1| + \frac12\ln(x^2 + 2x + 5) + \arctan\frac{x + 1}{2} + C$ (here $C$ is again the constant of integration, not the coefficient from the decomposition; no absolute value is needed in the second logarithm, because $x^2 + 2x + 5 > 0$).

## Pogoste napake

- **Forgotten constant $C$.** The indefinite integral is a family of functions. When solving differential equations we determine $C$ from the initial condition, so we must not leave it out.
- **$\int \frac{1}{x}\, dx = \frac{x^0}{0}$.** The power rule does not hold for $n = -1$. Correct: $\ln|x| + C$, with the absolute value, because $\frac{1}{x}$ is also defined for $x < 0$.
- **The integral of a product as the product of the integrals.** $\int x e^x\, dx \neq \frac{x^2}{2} e^x$. For products use integration by parts or substitution.
- **Substitution without $dx$.** A student replaces $x^2 + 1$ by $t$ but forgets to convert $dx$ into $dt$. Every substitution must change the differential as well.
- **An unsuitable $u$ in integration by parts.** For $\int x e^x\, dx$ the choice $u = e^x$, $dv = x\, dx$ leads to $\int \frac{x^2}{2} e^x\, dx$, which is harder than the original. Choose $u = x$.
- **Partial fractions without division.** If the degree of the numerator is not less than the degree of the denominator, divide the polynomials first.
- **$\int \frac{1}{x^2 + 1}\, dx = \ln(x^2 + 1)$.** We get a logarithm only if the numerator is the derivative of the denominator, here $2x$. Correct: $\arctan x + C$.

## Povzetek

- $F$ is an antiderivative of $f$ if $F' = f$; $\int f(x)\, dx = F(x) + C$. Always check the result by differentiation.
- Standard integrals: $x^n$, $\frac{1}{x}$, $e^x$, $\sin x$, $\cos x$, $\frac{1}{1 + x^2}$, $\frac{1}{\sqrt{1 - x^2}}$.
- Substitution: $t = g(x)$, $dt = g'(x)\, dx$; in particular $\int \frac{g'}{g}\, dx = \ln|g| + C$.
- By parts: $\int u\, dv = uv - \int v\, du$; $u$ should get simpler on differentiation.
- Rational functions: division, factorisation of the denominator, partial fractions; the terms give $\ln|x - a|$, the powers $(x - a)^{-k}$ and $\arctan$.

## Za izpit

You need to be able to state:

- the definition of an antiderivative and of the indefinite integral, and the theorem that two antiderivatives on an interval differ by a constant, with a proof (mean value theorem) and a counterexample when the domain is not an interval,
- the substitution theorem with its conditions and the proof by the chain rule,
- the formula for integration by parts with its conditions and its derivation from the derivative of a product,
- the theorem on partial fraction decomposition and the derivation of the integrals $\int \frac{dx}{(x - a)^k}$ and $\int \frac{dx}{x^2 + a^2}$,
- that every continuous function on an interval has an antiderivative, which is not necessarily elementary ($\int e^{-x^2}\, dx$).

### Task 1

Find the antiderivative $F$ of the function $f(x) = \dfrac{2x^3 + 2x^2 + x + 1}{x^2(x^2 + 1)}$ on the interval $(0, \infty)$ for which $F(1) = 0$.

**Rešitev:**

1. The degree of the numerator ($3$) is less than the degree of the denominator ($4$). The factor $x$ is double, $x^2 + 1$ is irreducible.
2. We set up: $\frac{2x^3 + 2x^2 + x + 1}{x^2(x^2 + 1)} = \frac Ax + \frac{B}{x^2} + \frac{Cx + D}{x^2 + 1}$, so $2x^3 + 2x^2 + x + 1 = Ax(x^2 + 1) + B(x^2 + 1) + (Cx + D)x^2$.
3. We compare coefficients: $x^3$: $A + C = 2$; $x^2$: $B + D = 2$; $x$: $A = 1$; constant term: $B = 1$. So $A = B = C = D = 1$.
4. We integrate term by term: $\int \frac{dx}{x} = \ln x$ (on $(0, \infty)$), $\int \frac{dx}{x^2} = -\frac1x$, $\int \frac{x\, dx}{x^2 + 1} = \frac12\ln(x^2 + 1)$, $\int \frac{dx}{x^2 + 1} = \arctan x$.
5. $F(x) = \ln x - \frac1x + \frac12\ln(x^2 + 1) + \arctan x + K$ (we write the constant of integration as $K$, because $C$ is already a coefficient in the decomposition).
6. Condition: $F(1) = 0 - 1 + \frac12\ln 2 + \frac\pi4 + K = 0$, so $K = 1 - \frac12\ln 2 - \frac\pi4 \approx -0.132$.
7. Answer: $F(x) = \ln x - \frac1x + \frac12\ln(x^2 + 1) + \arctan x + 1 - \frac12\ln 2 - \frac\pi4$. Since $(0, \infty)$ is an interval, this $F$ is unique by the theorem on the constant.

### Task 2

State precisely and prove the theorem on the difference of two antiderivatives of the same function. Then justify whether $F(x) = \arctan x$ and $G(x) = -\arctan\frac1x$ are antiderivatives of the same function on $\mathbb R \setminus \{0\}$ and whether $G - F$ is constant there.

**Rešitev:**

1. Theorem: if $F$, $G$ are antiderivatives of $f$ on an interval $I$, there is a $C$ such that $G = F + C$ on $I$.
2. Proof: $H = G - F$ has $H' = 0$; by the mean value theorem $H(x_2) - H(x_1) = H'(\xi)(x_2 - x_1) = 0$ for all $x_1 < x_2$ from $I$.
3. $F'(x) = \frac{1}{1 + x^2}$. By the chain rule $G'(x) = -\frac{1}{1 + 1/x^2} \cdot \left(-\frac{1}{x^2}\right) = \frac{1}{x^2 + 1}$. Both are antiderivatives of $\frac{1}{1 + x^2}$ on $\mathbb R \setminus \{0\}$.
4. At $x = 1$: $G - F = -\frac\pi4 - \frac\pi4 = -\frac\pi2$. At $x = -1$: $G - F = \frac\pi4 + \frac\pi4 = \frac\pi2$.
5. So the difference is not constant. This does not contradict the theorem, because $\mathbb R \setminus \{0\}$ is not an interval; on $(0, \infty)$ we have $G - F = -\frac\pi2$, while on $(-\infty, 0)$ the difference is $\frac\pi2$.
6. Answer: yes, both are antiderivatives of the same function, but $G - F$ is constant only on each of the intervals $(-\infty, 0)$ and $(0, \infty)$ separately.

### Task 3

Derive the formula for integration by parts (with its conditions) and use it to derive a recurrence formula for $I_n = \int x^n e^x\, dx$, $n \in \mathbb N$. Calculate $I_3$.

**Rešitev:**

1. For continuously differentiable $u$, $v$ on an interval we have $(uv)' = u'v + uv'$, so $\int uv'\, dx = uv - \int u'v\, dx$.
2. For $I_n$ we take $u = x^n$, $v' = e^x$: $u' = nx^{n-1}$, $v = e^x$.
3. Recurrence: $I_n = x^ne^x - n I_{n-1}$, starting with $I_0 = e^x + C$.
4. $I_1 = xe^x - e^x = (x - 1)e^x$.
5. $I_2 = x^2e^x - 2(x - 1)e^x = (x^2 - 2x + 2)e^x$.
6. $I_3 = x^3e^x - 3(x^2 - 2x + 2)e^x = (x^3 - 3x^2 + 6x - 6)e^x + C$.
7. Check: $\big((x^3 - 3x^2 + 6x - 6)e^x\big)' = (3x^2 - 6x + 6 + x^3 - 3x^2 + 6x - 6)e^x = x^3e^x$.

## Drugače: Na sliki

Draw the graphs of the functions $F(x) = x^2 + C$ for $C = -2, -1, 0, 1, 2$. You get five identical parabolas, shifted up or down. At each $x$ they all have the **same gradient of the tangent**, $2x$. The indefinite integral $\int 2x\, dx$ is this whole family of parallel curves.

If an **initial condition** is also given, for example that the curve passes through the point $(1, 3)$, we choose one of all the parabolas: $1 + C = 3$, $C = 2$, so $F(x) = x^2 + 2$.

On the graph of $f$, the value $F(b) - F(a)$ (for $f \ge 0$) is the area under the graph from $a$ to $b$. The constant $C$ cancels in this difference, so for the area it does not matter which antiderivative we choose.

## Drugače: Uporaba v stroki

**First-order kinetics.** The rate of decomposition of a substance is proportional to its concentration: $\frac{dc}{dt} = -kc$. We separate the variables and integrate: $\int \frac{dc}{c} = -\int k\, dt$, so $\ln c = -kt + C$. From the initial condition $c(0) = c_0$ we get $c(t) = c_0 e^{-kt}$ and the half-life $t_{1/2} = \frac{\ln 2}{k}$. We have used the logarithmic integral.

**Second-order kinetics with two reactants.** For the reaction $\mathrm{A} + \mathrm{B} \to$ products with initial concentrations $a \neq b$ and conversion $x$, we have $\frac{dx}{dt} = k(a - x)(b - x)$. With the partial fractions $\frac{1}{(a - x)(b - x)} = \frac{1}{b - a}\left(\frac{1}{a - x} - \frac{1}{b - x}\right)$ and the condition $x(0) = 0$ we get the integrated rate law $kt = \frac{1}{b - a}\ln\frac{a(b - x)}{b(a - x)}$, from which we determine $k$ in the laboratory by linear regression.

**The Clausius-Clapeyron equation.** For the vapour pressure, $\frac{dp}{dT} = \frac{\Delta H_{\mathrm{vap}}\, p}{RT^2}$. We separate the variables and assume that $\Delta H_{\mathrm{vap}}$ does not depend on $T$: $\int \frac{dp}{p} = \frac{\Delta H_{\mathrm{vap}}}{R}\int \frac{dT}{T^2}$, so $\ln p = -\frac{\Delta H_{\mathrm{vap}}}{RT} + C$. The graph of $\ln p$ against $\frac1T$ is a line with gradient $-\frac{\Delta H_{\mathrm{vap}}}{R}$; this is how we determine the enthalpy of vaporisation from vapour pressure measurements.

**Growth in a bioreactor.** The growth of microorganisms with a limited substrate is described by the logistic equation $\frac{dN}{dt} = rN\left(1 - \frac{N}{K}\right)$; we decompose the integral $\int \frac{K\, dN}{N(K - N)}$ into $\frac{1}{N} + \frac{1}{K - N}$.

## Drugače: Korak za korakom s številkami

Let us calculate $\displaystyle \int \frac{x^3 + 2x}{x^2 - 1}\, dx$.

1. **Degrees.** The numerator has degree $3$ and the denominator $2$, so we divide first.
2. **Division.** $x^3 + 2x = x(x^2 - 1) + 3x$, so $\frac{x^3 + 2x}{x^2 - 1} = x + \frac{3x}{x^2 - 1}$.
3. **Factorisation of the denominator.** $x^2 - 1 = (x - 1)(x + 1)$.
4. **Partial fractions.** $3x = A(x + 1) + B(x - 1)$. For $x = 1$: $3 = 2A$, $A = \frac{3}{2}$. For $x = -1$: $-3 = -2B$, $B = \frac{3}{2}$.
5. **Integration.** $\int x\, dx + \frac{3}{2}\int \frac{dx}{x - 1} + \frac{3}{2}\int \frac{dx}{x + 1} = \frac{x^2}{2} + \frac{3}{2}\ln|x - 1| + \frac{3}{2}\ln|x + 1| + C$.
6. **Shorter form.** $\frac{3}{2}\left(\ln|x - 1| + \ln|x + 1|\right) = \frac{3}{2}\ln|x^2 - 1|$. We get the same result faster with the logarithmic integral, since $3x = \frac{3}{2}(x^2 - 1)'$.
7. **Check.** $\left(\frac{x^2}{2} + \frac{3}{2}\ln|x^2 - 1|\right)' = x + \frac{3}{2}\cdot\frac{2x}{x^2 - 1} = x + \frac{3x}{x^2 - 1}$, which is the integrand from step 2.

## Drugače: Bolj natančno

**Proposition.** If $F' = G'$ on an interval $I$, then $G - F$ is constant on $I$.

*Proof.* Let $H = G - F$, so $H' = 0$ on $I$. For any $x_1 < x_2$ from $I$, the mean value theorem gives a $\xi \in (x_1, x_2)$ with $H(x_2) - H(x_1) = H'(\xi)(x_2 - x_1) = 0$. So $H(x_1) = H(x_2)$. $\square$

The condition that $I$ is an **interval** is essential. The functions $\ln|x|$ and $\ln|x| + \operatorname{sgn}(x)$ both have the derivative $\frac{1}{x}$ on $\mathbb{R} \setminus \{0\}$, but their difference is not constant. On each part of the domain the constant can be different.

**Justification of substitution.** Let $F' = f$. By the chain rule $\frac{d}{dx} F(g(x)) = f(g(x))\, g'(x)$, so $F(g(x))$ is an antiderivative of the integrand on the left. The notation $dt = g'(x)\, dx$ is a convenient device that is justified precisely by this chain rule.

**Existence of an antiderivative.** By the fundamental theorem of calculus every continuous function on an interval has an antiderivative, for example $F(x) = \int_a^x f(t)\, dt$. But this antiderivative is not necessarily elementary. The integrals $\int e^{-x^2}\, dx$, $\int \frac{\sin x}{x}\, dx$ and $\int \frac{dx}{\ln x}$ cannot be expressed in terms of elementary functions (Liouville's theorem). For them we use series or numerical methods.

**The decomposition theorem.** Every proper rational function with real coefficients can be written as a sum of partial fractions of the form described above, and in exactly one way. The theorem follows from the fundamental theorem of algebra, by which every real polynomial factorises into linear and irreducible quadratic factors. So every rational function is integrable in elementary terms.

## Preveri se

? What is $\displaystyle \int \cos(3x)\, dx$?
+ $\frac{1}{3}\sin(3x) + C$
- $3\sin(3x) + C$
- $-\frac{1}{3}\sin(3x) + C$
> With a linear argument we divide by the coefficient: $\left(\frac{1}{3}\sin 3x\right)' = \cos 3x$.

? What is $\displaystyle \int \frac{2x}{x^2 + 5}\, dx$?
+ $\ln(x^2 + 5) + C$
- $2\ln(x^2 + 5) + C$
~ The factor $2$ in the numerator is already part of the derivative of the denominator, so it does not appear again.
- $\frac{1}{x^2 + 5} + C$
~ The derivative of this function is $-\frac{2x}{(x^2 + 5)^2}$, not the integrand.
> The numerator is the derivative of the denominator, so the integral is $\ln|x^2 + 5| + C$; we can leave out the absolute value because $x^2 + 5 > 0$.

? What is $\displaystyle \int x e^x\, dx$?
- $x e^x + C$
+ $(x - 1)e^x + C$
- $(x + 1)e^x + C$
> By parts with $u = x$, $dv = e^x\, dx$: $x e^x - \int e^x\, dx = x e^x - e^x + C$. Check: $((x - 1)e^x)' = e^x + (x - 1)e^x = x e^x$.

? What is $\displaystyle \int \frac{dx}{x(x + 1)}$?
+ $\ln|x| - \ln|x + 1| + C$
- $\ln|x(x + 1)| + C$
- $\ln|x| \cdot \ln|x + 1| + C$
> Partial fractions: $\frac{1}{x(x + 1)} = \frac{1}{x} - \frac{1}{x + 1}$. Each term gives one logarithm.

:::simboli
f | function under the integral sign (integrand) | | | F'(x) = f(x)
x | independent variable (variable of integration) | | |
d | differential symbol (dx, dt, du, dv) | | | tells us with respect to which variable we integrate
F | antiderivative | F'(x) = f(x) | |
C | constant of integration | | | any real number; in the form Bx + C a coefficient of the partial fraction
g | inner function in a substitution | | | its derivative g' must be in the integrand
t | new variable in a substitution | t = g(x) | | dt = g′(x) dx
g' | derivative of the inner function g | | |
u | factor that we differentiate (integration by parts) | | | du = u′ dx
v | function that we get by integrating dv | v = \int dv | |
a | real constant (zero of the denominator x − a) | | | in aˣ the base of the power, a > 0
b | second zero of the denominator (x − b) | | | in f(ax + b) the constant term
k | power (multiplicity) of the factor (x − a)ᵏ | | | a natural number; in the integral of the power k ≥ 2
n | exponent of the power | | | n ≠ −1
p | polynomial in the numerator of a rational function | | | in x² + px + q a coefficient
r | remainder in polynomial division (numerator of a proper rational function) | | |
q | polynomial in the denominator of a rational function | | | in x² + px + q the constant term
D | coefficient of a partial fraction | |
I_n | the integral ∫ xⁿ eˣ dx | I_n = x^n e^x - n I_{n-1} |
A, B | coefficients of the partial fractions | | | we find them by comparing numerators
:::
