---
izvirnik: f97ed337c47b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Lena sets off on a long walk with a hiking map and gets more and more tired: $t$ hours after setting off ($t \ge 1$) she walks at a speed of $\dfrac{1}{t^2}$ km/h. On the map she would like to mark a limit that she will never pass, if such a limit exists at all. The distance from $t = 1$ to $t = b$ is the area under the curve $y = \dfrac{1}{t^2}$, but Lena walks without end, so she needs the area of the region all the way to infinity. The region is infinitely long; can it have a finite area?

You know the definite integral $\int_a^b f(x)\,dx$ only for a bounded interval $[a, b]$ and a bounded function. For Lena's region, the work needed to carry a body “to infinity” out of a gravitational field, the probability that a light bulb works for more than $t$ hours, the Laplace transform and the gamma function, we need **improper integrals**. For each one we ask whether it has a finite value and, if it does, what that value is.

## Razlaga

### First the picture: two infinitely long regions

Draw the curves $y = \frac{1}{x^2}$ (Lena's speed) and $y = \frac1x$ for $x \ge 1$. Both start at the point $(1, 1)$, fall towards $0$ and hug the $x$-axis more and more closely to the right. The region under each is infinitely long. Place a flag on the $x$-axis at $b$ and measure the area up to it. Since $\int_1^b \frac{dx}{x^2} = 1 - \frac1b$ and $\int_1^b \frac{dx}{x} = \ln b$, for flags further and further away we get:

| $b$ | $\int_1^b \frac{dx}{x^2}$ | $\int_1^b \frac{dx}{x}$ |
|---|---|---|
| $10$ | $0.9$ | $\approx 2.303$ |
| $100$ | $0.99$ | $\approx 4.605$ |
| $1000$ | $0.999$ | $\approx 6.908$ |

The middle column approaches $1$, while the right one grows beyond all bounds, although slowly. The region under $\frac{1}{x^2}$ gets thinner to the right so fast that it has a finite area $1$: Lena never walks more than $1$ km. The region under $\frac1x$ gets thinner too slowly.

### The definition: we send the flag to infinity

The Riemann integral on $[1, \infty)$ is not defined, because an unbounded interval cannot be divided into finitely many bounded pieces. So we integrate up to a finite limit $b$ and then send $b$ to infinity:

$$\int_a^\infty f(x)\,dx = \lim_{b \to \infty} \int_a^b f(x)\,dx .$$

Here $f$ is integrable on every interval $[a, b]$. If the limit exists and is finite, the improper integral **converges**. Otherwise (the limit is $\pm\infty$ or does not exist) the integral **diverges**.

:::premisli
The functions $\frac1x$ and $\frac1{x^2}$ both tend to $0$. So is the condition $\lim_{x\to\infty} f(x) = 0$ enough for $\int_1^\infty f(x)\,dx$ to converge?
---
No. The example $\frac1x$ shows that a function can tend to $0$ while the integral still diverges. What matters is **how fast** it tends to $0$.
:::

### The rule for powers

For $p \neq 1$ we have $\int_1^b x^{-p}\,dx = \dfrac{b^{1-p} - 1}{1-p}$. The term $b^{1-p}$ tends to $0$ if $p > 1$, and to $\infty$ if $p < 1$. For $p = 1$ we get $\ln b \to \infty$. So:

$$\int_1^\infty \frac{dx}{x^p} \ \text{converges} \iff p > 1 .$$

### An infinitely tall region

Now draw $y = \frac{1}{\sqrt x}$ on $(0, 1]$. The curve is continuous, but near the $y$-axis it rises beyond all bounds: this time the region is infinitely tall, not long. A point near which the function is not bounded (here $x = 0$) is called a **singularity**. The idea is the same as with the flag: we move away from the singularity by $\varepsilon > 0$ and send $\varepsilon \to 0^+$:

$$\int_a^b f(x)\,dx = \lim_{\varepsilon \to 0^+} \int_{a+\varepsilon}^b f(x)\,dx ,$$

if the singularity is at $a$. We do the same if it is at $b$.

For powers the rule is reversed. Since $\int_\varepsilon^1 x^{-p}\,dx = \dfrac{1 - \varepsilon^{1-p}}{1-p}$ for $p \neq 1$, we have:

$$\int_0^1 \frac{dx}{x^p} \ \text{converges} \iff p < 1 .$$

At $\infty$ the function must fall fast enough (large $p$), while at $0$ it must not grow too fast (small $p$). Both rules in one table:

| $p$ | $\int_1^\infty \frac{dx}{x^p}$ | $\int_0^1 \frac{dx}{x^p}$ |
|---|---|---|
| $p < 1$ | diverges | converges |
| $p = 1$ | diverges | diverges |
| $p > 1$ | converges | diverges |

In no row do both converge, so the integral $\int_0^\infty \frac{dx}{x^p}$ diverges for every $p$.

:::premisli
A singularity can also be **in the interior** of the interval, e.g. $\int_{-1}^1 \frac{dx}{x^2}$. How would you define such an integral, and does it converge?
---
We split it at the singularity: $\int_{-1}^0 + \int_0^1$. The integral converges only if **both** parts converge separately. Here $p = 2 \geq 1$, so $\int_0^1 \frac{dx}{x^2}$ already diverges and the whole integral diverges.
:::

### Both limits infinite

We split the integral $\int_{-\infty}^{\infty} f(x)\,dx$ at any point $c$ into $\int_{-\infty}^c + \int_c^\infty$. It converges if both parts converge, and they must do so **independently**: the limits tend to $-\infty$ and $\infty$ each in its own way, not together.

### The comparison test

When we cannot write down an antiderivative, a comparison helps. In the picture: if the curve $f$ lies everywhere below the curve $g$, then the region under $f$ is also contained in the region under $g$. In symbols: if $0 \leq f(x) \leq g(x)$ for all $x \geq a$, then:

- if $\int_a^\infty g$ converges, $\int_a^\infty f$ converges too;
- if $\int_a^\infty f$ diverges, $\int_a^\infty g$ diverges too.

A function below a convergent one is “even smaller”, so it also has a finite area. For the comparison we most often take a power $\frac{1}{x^p}$ or the exponential function $e^{-x}$. The same holds for singularities on a finite interval.

## Rešeni primeri

### Example 1 (easier): an unbounded interval

Where on the map is Lena's limit from the introduction? Calculate $\int_1^\infty \dfrac{dx}{x^2}$ if it converges.

**Podatki:** the function $f(x) = \dfrac{1}{x^2}$, the interval $[1, \infty)$
**Iščemo:** the value of the integral, or the conclusion that it diverges

:::formula
$\displaystyle \int_a^\infty f(x)\,dx = \lim_{b \to \infty} \int_a^b f(x)\,dx$
:::

**Rešitev:**

1. Antiderivative: $\int x^{-2}\,dx = -\dfrac{1}{x} + C$.
2. The integral up to a finite limit: $\int_1^b \dfrac{dx}{x^2} = \left[-\dfrac1x\right]_1^b = 1 - \dfrac1b$.
3. The limit: $\lim_{b\to\infty}\left(1 - \dfrac1b\right) = 1$, because $\dfrac1b \to 0$.
4. Answer: the integral converges and is equal to $1$. After the first hour Lena walks less than $1$ km, so she marks the limit $1$ km further on from where she was at $t = 1$.

### Example 2: an unbounded function

Calculate $\int_0^4 \dfrac{dx}{\sqrt x}$ if it converges.

**Podatki:** the function $f(x) = \dfrac{1}{\sqrt x}$, the interval $(0, 4]$, a singularity at $x = 0$
**Iščemo:** the value of the integral, or the conclusion that it diverges

:::formula
$\displaystyle \int_0^b f(x)\,dx = \lim_{\varepsilon \to 0^+} \int_\varepsilon^b f(x)\,dx$
:::

**Rešitev:**

1. The function is not bounded as $x \to 0^+$, so we move away from $0$ by $\varepsilon$.
2. Antiderivative: $\int x^{-1/2}\,dx = 2\sqrt x + C$.
3. $\int_\varepsilon^4 \dfrac{dx}{\sqrt x} = 2\sqrt 4 - 2\sqrt\varepsilon = 4 - 2\sqrt\varepsilon$.
4. The limit: $\lim_{\varepsilon\to 0^+}(4 - 2\sqrt\varepsilon) = 4$.
5. Answer: the integral converges and is equal to $4$. This agrees with the rule: $p = \frac12 < 1$.

### Example 3 (harder): both limits infinite

Calculate the area of the region between the curve $y = \dfrac{1}{1+x^2}$ and the $x$-axis on the whole real line.

**Podatki:** the function $f(x) = \dfrac{1}{1+x^2} > 0$, the interval $(-\infty, \infty)$
**Iščemo:** the area $S = \int_{-\infty}^{\infty} f(x)\,dx$

:::formula
$\displaystyle \int_{-\infty}^{\infty} f\,dx = \lim_{a\to-\infty}\int_a^0 f\,dx + \lim_{b\to\infty}\int_0^b f\,dx$, $\quad \int \frac{dx}{1+x^2} = \arctan x + C$
:::

**Rešitev:**

1. We split the integral at $c = 0$, because the two limits must not go to infinity together.
2. The right part: $\int_0^b \dfrac{dx}{1+x^2} = \arctan b \to \dfrac{\pi}{2}$ as $b \to \infty$.
3. The left part: $\int_a^0 \dfrac{dx}{1+x^2} = -\arctan a \to \dfrac{\pi}{2}$ as $a \to -\infty$.
4. Both parts converge, so the whole integral converges too: $S = \dfrac\pi2 + \dfrac\pi2 = \pi$.
5. Answer: the infinitely long region has an area of $\pi \approx 3.14$.

### Example 4: your turn – comparison

Does $\int_1^\infty e^{-x^2}\,dx$ converge? An antiderivative of $e^{-x^2}$ cannot be written in terms of elementary functions. Find an upper estimate for the integral.

**Podatki:** the function $f(x) = e^{-x^2} > 0$, the interval $[1, \infty)$
**Iščemo:** whether the integral converges, and an upper bound for it

:::formula
Comparison test: $0 \leq f \leq g$ and $\int_a^\infty g$ converges $\Rightarrow$ $\int_a^\infty f$ converges and $\int_a^\infty f \leq \int_a^\infty g$
:::

**Rešitev:**

1. For $x \geq 1$ we have $x^2 \geq x$, so $-x^2 \leq -x$.
2. The exponential function is increasing, so $0 < e^{-x^2} \leq e^{-x}$ for $x \geq 1$.
3. Calculate $\int_1^\infty e^{-x}\,dx$ and draw the conclusion.

:::premisli
What is $\int_1^\infty e^{-x}\,dx$, and what does this tell you about $\int_1^\infty e^{-x^2}\,dx$?
---
$\int_1^b e^{-x}\,dx = e^{-1} - e^{-b} \to e^{-1} = \frac1e \approx 0.368$. The integral $\int_1^\infty e^{-x}$ converges, so by the comparison test $\int_1^\infty e^{-x^2}\,dx$ also converges and is at most $\frac1e \approx 0.368$. (The exact value is approximately $0.139$.)
:::

## Pogoste napake

- **You overlook a singularity in the interior.** Wrong: $\int_{-1}^1 \frac{dx}{x^2} = \left[-\frac1x\right]_{-1}^1 = -2$. A negative area for a positive function is already a sign that something is wrong. We may not use the Newton–Leibniz formula if the function is not bounded on the interval (it is sufficient, however, that it is continuous on the whole closed interval). Correct: split at $0$; $\int_0^1 \frac{dx}{x^2}$ diverges, so the whole integral diverges.
- **A symmetric limit.** Wrong: $\int_{-\infty}^\infty x\,dx = \lim_{a\to\infty}\int_{-a}^a x\,dx = 0$. The two limits must go to infinity independently. Correct: $\int_0^\infty x\,dx$ diverges, so the whole integral diverges.
- **“The function tends to 0, so the integral converges.”** The condition is not sufficient: $\frac1x \to 0$, but $\int_1^\infty \frac{dx}{x}$ diverges. Correct: compare with $\frac1{x^p}$ and check whether $p > 1$.
- **You mix up the direction of the rule for powers.** At $\infty$ it converges for $p > 1$, but at $0$ for $p < 1$. Anyone who remembers only “$p > 1$” wrongly concludes that $\int_0^1 \frac{dx}{\sqrt x}$ diverges. Correct: at $0$ we want the function not to grow too fast, so a small $p$.
- **“An unbounded function or an infinite interval means divergence.”** Examples 1 and 2 show that such a region can have a finite area. Always calculate the limit or use a comparison.

## Povzetek

- An improper integral is a limit of definite integrals: $\int_a^\infty f = \lim_{b\to\infty}\int_a^b f$; for a singularity at $a$: $\int_a^b f = \lim_{\varepsilon\to0^+}\int_{a+\varepsilon}^b f$.
- It converges if the limit is finite; otherwise it diverges.
- $\int_1^\infty \frac{dx}{x^p}$ converges exactly for $p > 1$; $\int_0^1 \frac{dx}{x^p}$ exactly for $p < 1$.
- A singularity in the interior or two infinite limits: we split the integral; it converges only if each part converges separately (the limits independently).
- Comparison test for $0 \leq f \leq g$: from the convergence of $\int g$ follows the convergence of $\int f$, from the divergence of $\int f$ the divergence of $\int g$.
- The condition $f(x) \to 0$ is not enough for convergence.

## Za izpit

You must be able to give:

- the definition of the improper integral on an unbounded interval and for a singularity at an endpoint (as a limit), and what it means that it converges or diverges;
- how we deal with a singularity in the interior and with two infinite limits (splitting, the limits independently), and why a symmetric limit is not enough;
- the rule for powers with its derivation: $\int_1^\infty \frac{dx}{x^p}$ converges exactly for $p > 1$, $\int_0^1 \frac{dx}{x^p}$ exactly for $p < 1$;
- the comparison test with all its assumptions ($0 \le f \le g$) and its proof;
- a counterexample showing that $f(x) \to 0$ is not sufficient for convergence;
- the concepts of absolute and conditional convergence with the example $\int_1^\infty \frac{\sin x}{x}\,dx$.

### Task 1

Calculate $\displaystyle\int_0^\infty \frac{dx}{\sqrt x\,(1+x)}$ if it converges.

**Rešitev:**

1. There are two difficulties: a singularity at $x = 0$ (the integrand is not bounded there) and an infinite upper limit. We split the integral at the point $1$: $\int_0^1 + \int_1^\infty$.
2. Antiderivative: with the substitution $x = u^2$, $dx = 2u\,du$ we get $\int \dfrac{2u\,du}{u(1+u^2)} = 2\arctan u + C = 2\arctan\sqrt x + C$.
3. The first part: $\int_\varepsilon^1 \dfrac{dx}{\sqrt x\,(1+x)} = 2\arctan 1 - 2\arctan\sqrt\varepsilon = \dfrac\pi2 - 2\arctan\sqrt\varepsilon \to \dfrac\pi2$ as $\varepsilon \to 0^+$.
4. The second part: $\int_1^b \dfrac{dx}{\sqrt x\,(1+x)} = 2\arctan\sqrt b - \dfrac\pi2 \to 2 \cdot \dfrac\pi2 - \dfrac\pi2 = \dfrac\pi2$ as $b \to \infty$.
5. Both parts converge, so the whole integral converges: $\dfrac\pi2 + \dfrac\pi2 = \pi$.
6. Answer: the integral converges and is equal to $\pi \approx 3.14$.

### Task 2

Determine all $p \in \mathbb{R}$ for which $\displaystyle\int_0^\infty \frac{dx}{x^p(1+x)}$ converges. Use the comparison test and the rule for powers.

**Rešitev:**

1. The integrand $f(x) = \dfrac{1}{x^p(1+x)}$ is positive and continuous on $(0, \infty)$. We split the integral at the point $1$; it converges if and only if both parts converge.
2. On $(0, 1]$ we have $1 \le 1 + x \le 2$, so $\dfrac{1}{2x^p} \le f(x) \le \dfrac{1}{x^p}$.
3. If $p < 1$, $\int_0^1 \dfrac{dx}{x^p}$ converges, so by the comparison test $\int_0^1 f$ converges. If $p \ge 1$, $\int_0^1 \dfrac{dx}{2x^p}$ diverges, so $\int_0^1 f$ diverges too. The first part therefore converges exactly for $p < 1$.
4. On $[1, \infty)$ we have $x \le 1 + x \le 2x$, so $\dfrac{1}{2x^{p+1}} \le f(x) \le \dfrac{1}{x^{p+1}}$.
5. If $p + 1 > 1$, $\int_1^\infty \dfrac{dx}{x^{p+1}}$ converges, so $\int_1^\infty f$ converges. If $p + 1 \le 1$, $\int_1^\infty \dfrac{dx}{2x^{p+1}}$ diverges, so $\int_1^\infty f$ diverges. The second part therefore converges exactly for $p > 0$.
6. Both conditions together: $0 < p < 1$.
7. Answer: the integral converges exactly for $0 < p < 1$. Check: $p = \frac12$ is in this interval, and by Task 1 the integral is equal to $\pi$.

### Task 3

State precisely the comparison test for integrals on $[a, \infty)$ and prove it. Then justify whether we may leave out the assumption $f \ge 0$, that is, require only $f(x) \le g(x)$.

**Rešitev:**

1. Theorem: let $f$ and $g$ be integrable on every $[a, b]$ and $0 \le f(x) \le g(x)$ for all $x \ge a$. If $\int_a^\infty g$ converges, then $\int_a^\infty f$ converges too and $\int_a^\infty f \le \int_a^\infty g$. Equivalently: if $\int_a^\infty f$ diverges, then $\int_a^\infty g$ diverges too.
2. Proof: let us write $F(b) = \int_a^b f(x)\,dx$. Since $f \ge 0$, $F$ is increasing: for $b < b'$ we have $F(b') - F(b) = \int_b^{b'} f \ge 0$.
3. $F$ is bounded above: $F(b) \le \int_a^b g \le \int_a^\infty g$. The second inequality holds because, since $g \ge 0$, $b \mapsto \int_a^b g$ is also increasing and therefore does not exceed its limit.
4. The set of values $\{F(b) : b \ge a\}$ is non-empty and bounded above, so by the completeness axiom it has a supremum $s$. For every $\varepsilon > 0$ there exists $b_0$ with $F(b_0) > s - \varepsilon$; since $F$ is increasing, $s - \varepsilon < F(b) \le s$ for all $b \ge b_0$. So $\lim_{b\to\infty} F(b) = s$ and the integral $\int_a^\infty f$ converges. From $F(b) \le \int_a^\infty g$ it also follows that $s \le \int_a^\infty g$.
5. We may not leave out the assumption $f \ge 0$. Counterexample: $f(x) = -1$, $g(x) = 0$ on $[1, \infty)$. We have $f \le g$ and $\int_1^\infty g = 0$ converges, but $\int_1^b f = -(b - 1) \to -\infty$, so $\int_1^\infty f$ diverges.
6. Conclusion: non-negativity guarantees that $F$ is increasing; without it, being bounded above does not give a limit. For functions that change sign we therefore compare $|f|$ and use absolute convergence.

## Drugače: Na sliki

Draw $y = \frac1x$ and $y = \frac1{x^2}$ for $x \geq 1$. Both curves start at the point $(1, 1)$ and hug the $x$-axis more and more closely to the right.

Cut the region into strips of width $1$: from $1$ to $2$, from $2$ to $3$ and so on. For $\frac1{x^2}$ the $n$-th strip has an area of approximately $\frac1{n^2}$, and for $\frac1x$ approximately $\frac1n$. The area of the region is the sum of the areas of the strips. The sum $1 + \frac14 + \frac19 + \dots$ remains finite, while the sum $1 + \frac12 + \frac13 + \dots$ grows beyond all bounds. The strips under $\frac1x$ get thinner, but too slowly.

Picture the singularity at $0$ in the same way, only turned round: the region under $\frac1{\sqrt x}$ is infinitely tall but so narrow that its area is finite. If you swap the roles of the $x$-axis and the $y$-axis, the curve $y = \frac{1}{\sqrt x}$ becomes the curve $x = \frac1{y^2}$, and the infinitely tall region becomes the infinitely long region under $\frac1{y^2}$.

## Drugače: Korak za korakom s številkami

A procedure for every improper integral:

1. **Find all the “difficulties”:** infinite limits and points where the function is not bounded (zeros of the denominator, $\ln$ at $0$ ...).
2. **Split** the integral so that each part has exactly one difficulty, and has it at an endpoint.
3. For each part: replace the difficult limit by a letter ($b$ or $a + \varepsilon$).
4. Calculate the ordinary definite integral, e.g. $\int_1^b \frac{dx}{x^3} = \frac12 - \frac{1}{2b^2}$.
5. **The limit:** $b \to \infty$ gives $\frac12$. If the limit is finite, the part converges.
6. If any part diverges, the whole integral diverges. Otherwise add up the values.
7. If there is no antiderivative you can write down, skip steps 3–5 and compare with $\frac{1}{x^p}$ or $e^{-x}$.

## Drugače: Bolj natančno

**Theorem (comparison test).** Let $f$ and $g$ be integrable on every $[a, b]$ and $0 \leq f \leq g$ on $[a, \infty)$. If $\int_a^\infty g$ converges, then $\int_a^\infty f$ converges too.

*Proof.* The function $F(b) = \int_a^b f(x)\,dx$ is increasing, because $f \geq 0$. It is bounded above: $F(b) \leq \int_a^b g \leq \int_a^\infty g$. An increasing function that is bounded above has a finite limit as $b \to \infty$ (the limit is the supremum of its values). $\square$

**The limit form.** If $f, g > 0$ and $\lim_{x\to\infty} \frac{f(x)}{g(x)} = L \in (0, \infty)$, the integrals $\int_a^\infty f$ and $\int_a^\infty g$ either both converge or both diverge. Example: for large $x$, $\frac{1}{x^2 + \sqrt x}$ behaves like $\frac1{x^2}$, so the integral from $1$ to $\infty$ converges.

**Absolute convergence.** The integral $\int_a^\infty f$ **converges absolutely** if $\int_a^\infty |f|$ converges. Absolute convergence implies convergence (proof with the Cauchy condition: $\left|\int_b^{b'} f\right| \leq \int_b^{b'} |f|$). The converse does not hold: $\int_1^\infty \frac{\sin x}{x}\,dx$ converges (by parts), but $\int_1^\infty \frac{|\sin x|}{x}\,dx$ diverges. Such an integral is called **conditionally convergent**.

**The Cauchy principal value.** The symmetric limit $\lim_{a\to\infty}\int_{-a}^a f$ is called the principal value and is denoted by $\mathrm{v.p.}\int_{-\infty}^\infty f$. It can exist when the integral diverges (e.g. for $f(x) = x$ it is equal to $0$). It is a different concept and must not be identified with the improper integral.

## Preveri se

? For which $p$ does $\int_1^\infty \dfrac{dx}{x^p}$ converge?
- for $p \geq 1$
~ For $p = 1$ we have $\int_1^b \frac{dx}{x} = \ln b \to \infty$, so the boundary value $p = 1$ is not included.
- for $p < 1$
~ This is the condition for a singularity at $0$, $\int_0^1 \frac{dx}{x^p}$. At $\infty$ the function must fall fast, so a large $p$.
+ for $p > 1$
- for every $p > 0$, because $\frac1{x^p} \to 0$
~ It is not enough that the function tends to $0$; $\frac1x$ tends to $0$, but the integral diverges.
> $\int_1^b x^{-p}\,dx = \frac{b^{1-p} - 1}{1-p}$ has a finite limit if and only if $b^{1-p} \to 0$, that is, $p > 1$; for $p = 1$ we get $\ln b \to \infty$.

? A continuous positive function $f$ satisfies $\lim_{x\to\infty} f(x) = 0$. What can we say about $\int_1^\infty f(x)\,dx$?
- It certainly converges.
~ A counterexample is $f(x) = \frac1x$: it tends to $0$, but the integral diverges.
- It certainly diverges.
~ A counterexample is $f(x) = \frac1{x^2}$: the integral is equal to $1$.
+ We cannot draw a conclusion from this information; it depends on how fast $f$ tends to $0$.
> Compare $\frac1x$ (diverges) and $\frac1{x^2}$ (converges). Both tend to $0$, but at different rates.

? What is $\int_{-1}^{1} \dfrac{dx}{x^2}$?
- $-2$
~ You get this from $\left[-\frac1x\right]_{-1}^1$ by overlooking the singularity at $0$. A positive function cannot have a negative integral.
- $0$
~ The function is even and positive, so the areas on the left and on the right do not subtract, they add.
+ The integral diverges.
- $2$
~ This is the Newton–Leibniz formula applied across a singularity, which is not valid here, and with a sign error as well.
> We split at $0$: $\int_0^1 \frac{dx}{x^2}$ diverges ($p = 2 \geq 1$), so the whole integral diverges.

? What is $\int_0^\infty e^{-2x}\,dx$?
- It diverges, because the interval is infinite.
~ An infinite interval does not yet mean divergence. The limit has to be calculated.
- $2$
~ An antiderivative of $e^{-2x}$ is $-\frac12 e^{-2x}$; you divide by the factor $2$, you do not multiply.
+ $\dfrac12$
- $1$
~ This would be the result for $e^{-x}$. For $e^{-2x}$ watch out for the factor from the inner derivative.
> $\int_0^b e^{-2x}\,dx = \frac12 - \frac12 e^{-2b} \to \frac12$ as $b \to \infty$.

? What is $\int_0^8 \dfrac{dx}{\sqrt[3]{x}}$?
- It diverges, because the function is not bounded at $0$.
~ An unbounded function can have a finite integral. Here $p = \frac13 < 1$, so it converges.
- $3$
~ When you substitute, $8^{2/3} = 4$, not $8^{1/3} = 2$.
+ $6$
- $12$
~ An antiderivative of $x^{-1/3}$ is $\frac32 x^{2/3}$, not $3x^{2/3}$.
> $\int_\varepsilon^8 x^{-1/3}\,dx = \frac32\left(8^{2/3} - \varepsilon^{2/3}\right) \to \frac32 \cdot 4 = 6$ as $\varepsilon \to 0^+$.

:::simboli
f | integrand (the function that we integrate) | | | integrable on every [a, b]
x | variable of integration
d | the differential sign (dx) in the integral
a | lower limit of integration
b | upper limit of integration | | | we send it to ∞ or to a singularity
p | exponent in the power 1/xᵖ | | | on [1, ∞) it converges for p > 1, on (0, 1] for p < 1
\varepsilon | distance from the singularity | | | ε → 0⁺
C | constant of integration
g | comparison function | | | 0 ≤ f(x) ≤ g(x)
:::
