---
izvirnik: ec4ed1998066
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The limit is a fundamental concept of analysis. We use it to define the derivative (rate of change), the definite integral (area, work, amount of substance) and the sum of an infinite series. Without the limit we cannot say precisely what “speed at an instant” or “concentration as time tends to infinity” means.

We are often interested in what happens to a function as $x$ approaches a point at which the function is not defined at all. The expression $\frac{\sin x}{x}$ has no value at $x = 0$, but for small $x$ its values approach $1$. This is exactly what the limit describes.

**Continuity**, in turn, describes functions that have no “jumps”: a small change in the input causes a small change in the output. Most physical and chemical quantities change continuously, so powerful theorems hold for continuous functions: on a closed interval they attain their least and greatest values and every value in between. Numerical methods for solving equations are based on this.

There are three aims:

- to calculate limits of functions and resolve **indeterminate forms**,
- to recognise **continuous** functions and the types of discontinuity,
- to use the properties of continuous functions on a **closed interval**.

## Razlaga

**1. The limit of a function (intuitively).** The notation

$$\lim_{x \to a} f(x) = L$$

means: as $x$ gets arbitrarily close to $a$ (but $x \neq a$), $f(x)$ gets arbitrarily close to $L$. The value $f(a)$ does not matter here; the function need not even be defined at $a$. Precisely:

**Definition (ε-δ).** Let $f$ be defined on some neighbourhood of the point $a$, except perhaps at $a$. The number $L$ is the **limit** of the function $f$ at the point $a$ if for every $\varepsilon > 0$ there exists $\delta > 0$ such that for all $x$ with $0 < |x - a| < \delta$ we have $|f(x) - L| < \varepsilon$.

So for every tolerance $\varepsilon$ around $L$ (however narrow) there exists a neighbourhood of the point $a$ on which all the values of the function are within the tolerance. *Example.* Let us show that $\lim_{x \to 2}(3x - 1) = 5$. We have $|(3x - 1) - 5| = 3|x - 2|$. For a given $\varepsilon$ we choose $\delta = \frac{\varepsilon}{3}$; from $0 < |x - 2| < \delta$ it follows that $|(3x - 1) - 5| < 3\delta = \varepsilon$.

**Left-hand and right-hand limits.** $\lim_{x \to a^-} f(x) = L$ means the same, except that we look only at $x$ with $a - \delta < x < a$ (approaching from the left); for the right-hand limit $\lim_{x \to a^+} f(x)$ at $x$ with $a < x < a + \delta$. The limit exists if and only if both one-sided limits exist and are equal. Example: for $f(x) = \frac{|x|}{x}$ the left-hand limit at $0$ is $-1$ and the right-hand limit is $1$, so the limit does not exist.

**Limits at infinity** and **infinite limits**: $\lim_{x \to \infty} f(x) = L$ if for every $\varepsilon > 0$ there exists $M$ such that for all $x > M$ we have $|f(x) - L| < \varepsilon$; $\lim_{x \to a} f(x) = \infty$ if for every $M$ there exists $\delta > 0$ such that for $0 < |x - a| < \delta$ we have $f(x) > M$. So $\lim_{x \to \infty} \frac{1}{x} = 0$ (we take $M = \frac{1}{\varepsilon}$), whereas $\lim_{x \to 0^+} \frac{1}{x} = \infty$ means that the values grow without bound. The line $y = L$ is a **horizontal asymptote** if $\lim_{x \to \pm\infty} f(x) = L$, and the line $x = a$ is a **vertical asymptote** if at least one one-sided limit at $a$ is infinite.

**2. Rules for calculation.** If $\lim_{x \to a} f(x) = A$ and $\lim_{x \to a} g(x) = B$ exist, then:

- $\lim (f \pm g) = A \pm B$, $\lim (f \cdot g) = A \cdot B$,
- $\lim \frac{f}{g} = \frac{A}{B}$, if $B \neq 0$,
- $\lim h(f(x)) = h(A)$, if $h$ is continuous at $A$.

*Proof for the sum.* For a given $\varepsilon > 0$ there exist $\delta_1$ and $\delta_2$ such that $|f(x) - A| < \frac{\varepsilon}{2}$ for $0 < |x - a| < \delta_1$ and $|g(x) - B| < \frac{\varepsilon}{2}$ for $0 < |x - a| < \delta_2$. For $\delta = \min(\delta_1, \delta_2)$ the triangle inequality gives $|f(x) + g(x) - (A + B)| \le |f(x) - A| + |g(x) - B| < \varepsilon$. $\square$

For polynomials and rational, exponential, logarithmic and trigonometric functions, the limit at a point of the domain is simply the value of the function, because these functions are continuous (point 4): $\lim_{x \to 2} (x^2 + 1) = 5$.

**3. Indeterminate forms.** Difficulties arise when the rules give one of the expressions

$$\frac{0}{0},\quad \frac{\infty}{\infty},\quad \infty - \infty,\quad 0 \cdot \infty,\quad 1^\infty,\quad 0^0,\quad \infty^0.$$

:::premisli
The expressions $\frac{x}{x}$ and $\frac{x^2}{x}$ are both of the form $\frac{0}{0}$ as $x \to 0$. What does each of them tend to?
---
For $x \neq 0$ the first is equal to $1$ and the second to $x$, so they tend to $1$ and $0$. The same “form” $\frac{0}{0}$ gives different results.
:::

These expressions are not numbers: the result depends on how fast the individual parts tend to their limits. We must first transform the expression. The most common techniques:

- **Factorising and cancelling** (for $\frac{0}{0}$ with rational functions): we cancel the common factor $(x - a)$.
- **Rationalisation** (with roots): we multiply by the conjugate expression, e.g. $\sqrt{u} - \sqrt{v} = \frac{u - v}{\sqrt{u} + \sqrt{v}}$.
- **Dividing by the highest power** (for $\frac{\infty}{\infty}$ and $x \to \infty$): for a rational function the limit is the quotient of the leading coefficients if the degrees are equal, $0$ if the denominator has the higher degree, and $\pm\infty$ if the numerator has the higher degree.
- **Known limits:**

$$\lim_{x \to 0} \frac{\sin x}{x} = 1, \quad \lim_{x \to 0} \frac{e^x - 1}{x} = 1,$$

$$\lim_{x \to 0} \frac{\ln(1 + x)}{x} = 1, \quad \lim_{x \to \infty}\left(1 + \frac{1}{x}\right)^x = e.$$

For $1^\infty$, $0^0$ and $\infty^0$ we write $f^g = e^{g \ln f}$ and calculate the limit of the exponent. Later we will also meet L'Hôpital's rule, which uses derivatives.

**The sandwich theorem.** Let $g(x) \le f(x) \le h(x)$ for all $x$ in some neighbourhood of the point $a$, except perhaps for $x = a$, and let $\lim_{x \to a} g(x) = \lim_{x \to a} h(x) = L$. Then $\lim_{x \to a} f(x) = L$ as well.

*Proof.* For a given $\varepsilon > 0$, when $|x - a| > 0$ is small enough, both $L - \varepsilon < g(x)$ and $h(x) < L + \varepsilon$ hold, so $L - \varepsilon < f(x) < L + \varepsilon$. $\square$

This is how we prove $\lim_{x \to 0} x \sin \frac{1}{x} = 0$, since $-|x| \le x \sin\frac{1}{x} \le |x|$.

**Proof of the known limit $\lim_{x \to 0} \frac{\sin x}{x} = 1$.** For $0 < x < \frac{\pi}{2}$ we compare areas in the unit circle: the triangle under the arc, the sector and the larger triangle at the tangent give $\frac{\sin x}{2} \le \frac{x}{2} \le \frac{\tan x}{2}$. We divide by $\frac{\sin x}{2} > 0$ and take reciprocals: $\cos x \le \frac{\sin x}{x} \le 1$. Since cosine is continuous, $\cos x \to 1$, and the sandwich theorem gives the limit $1$. The function $\frac{\sin x}{x}$ is even, so the same holds for $x \to 0^-$. $\square$

**4. Continuity.** The function $f$ is **continuous at the point** $a \in D_f$ if

$$\lim_{x \to a} f(x) = f(a).$$

Three conditions are hidden here: $f(a)$ exists, the limit exists, and the two are equal. With $\varepsilon$ and $\delta$: $f$ is continuous at $a$ if for every $\varepsilon > 0$ there exists $\delta > 0$ such that for all $x \in D_f$ with $|x - a| < \delta$ we have $|f(x) - f(a)| < \varepsilon$ (here $x = a$ is also allowed, and $L$ is $f(a)$). A function is continuous on an interval if it is continuous at every point of it (one-sidedly at the endpoints of a closed interval). All elementary functions are continuous on their domains. If $f$ and $g$ are continuous at $a$, then $f \pm g$, $f \cdot g$ and $\frac{f}{g}$ are continuous at $a$ (the last one if $g(a) \neq 0$); if $f$ is continuous at $a$ and $h$ is continuous at $f(a)$, the composition $h \circ f$ is continuous at $a$.

**Types of discontinuity** at a point $a$:

- **removable discontinuity:** the limit exists but is different from $f(a)$, or $f(a)$ is not defined; we repair the function by taking the limit as $f(a)$ (example: $\frac{\sin x}{x}$ at $0$),
- **jump:** both one-sided limits exist but are different (example: $\frac{|x|}{x}$ at $0$),
- **pole** or another infinite discontinuity: at least one one-sided limit is infinite (example: $\frac{1}{x}$ at $0$).

**5. Continuous functions on a closed interval.** Let $f$ be continuous on the closed bounded interval $[a, b]$. Then:

- **Boundedness:** there exists $M$ such that $|f(x)| \le M$ for all $x \in [a, b]$.
- **Weierstrass's theorem:** there exist $x_m, x_M \in [a, b]$ such that $f(x_m) \le f(x) \le f(x_M)$ for all $x \in [a, b]$; so $f$ attains its least and greatest values.
- **Bolzano's theorem:** if $f(a) \cdot f(b) < 0$, there exists $c \in (a, b)$ with $f(c) = 0$.
- **Intermediate value theorem:** for every $d$ between $f(a)$ and $f(b)$ there exists $c \in [a, b]$ with $f(c) = d$.

*Proof of the intermediate value theorem from Bolzano's theorem.* If $d = f(a)$ or $d = f(b)$, the statement is obvious. Otherwise $g(x) = f(x) - d$ is continuous on $[a, b]$ and $g(a) \cdot g(b) < 0$, because $d$ lies strictly between $f(a)$ and $f(b)$. By Bolzano's theorem there exists $c$ with $g(c) = 0$, so $f(c) = d$. $\square$ Together with Weierstrass's theorem (we use the intermediate value theorem on the interval between $x_m$ and $x_M$) it follows that the range of a continuous function on $[a, b]$ is the closed interval $[f(x_m), f(x_M)]$.

:::premisli
The temperature in a reactor is $20\,^\circ\mathrm{C}$ at 8:00 and $80\,^\circ\mathrm{C}$ at 9:00. Was it exactly $50\,^\circ\mathrm{C}$ at some time in between? What must you assume?
---
Yes, by the intermediate value theorem, if the temperature is a continuous function of time (which is physically true). But the theorem does not say when, nor that it happened only once.
:::

All the conditions are necessary. The function $\frac{1}{x}$ is continuous on $(0, 1]$ but not bounded (the interval is not closed). The function $f(x) = x$ on $(0, 1)$ attains neither a least nor a greatest value. A function with a jump can jump over zero.

**Bisection.** Bolzano's theorem gives a simple numerical method: we halve the interval containing the zero, calculate the value at the midpoint and keep the half on which the function changes sign. After $n$ steps the zero is determined to within $\frac{b - a}{2^n}$.

## Rešeni primeri

### Example 1 (easier)

Calculate $\displaystyle \lim_{x \to 3} \frac{x^2 - 9}{x^2 - x - 6}$.

**Podatki:** $f(x) = \dfrac{x^2 - 9}{x^2 - x - 6}$, $x \to 3$
**Iščemo:** the limit $\lim_{x \to 3} f(x)$

:::formula
For $\frac{0}{0}$ with a rational function we factorise the numerator and the denominator and cancel the common factor $(x - a)$. Then we substitute $x = a$.
:::

**Rešitev:**

1. Substitute $x = 3$: the numerator is $9 - 9 = 0$, the denominator $9 - 3 - 6 = 0$. We get the indeterminate form $\frac{0}{0}$.
2. Factorise: $x^2 - 9 = (x - 3)(x + 3)$ and $x^2 - x - 6 = (x - 3)(x + 2)$.
3. For $x \neq 3$ we cancel: $f(x) = \dfrac{x + 3}{x + 2}$.
4. This function is continuous at $3$, so the limit is $\dfrac{3 + 3}{3 + 2} = \dfrac{6}{5} = 1.2$.
5. Answer: the limit is equal to $\frac{6}{5} = 1.2$. The function has a removable discontinuity at $x = 3$.

### Example 2

The function
$f(x) = \dfrac{e^{2x} - 1}{x}$ for $x < 0$ and $f(x) = x^2 + a$ for $x \ge 0$ is given.
Determine the parameter $a$ so that $f$ is continuous on the whole of $\mathbb{R}$.

**Podatki:** $f(x) = \dfrac{e^{2x} - 1}{x}$ for $x < 0$, $f(x) = x^2 + a$ for $x \ge 0$
**Iščemo:** the value of the parameter $a$

:::formula
$f$ is continuous at $0$ if $\lim_{x \to 0^-} f(x) = \lim_{x \to 0^+} f(x) = f(0)$. Known limit: $\lim_{u \to 0} \dfrac{e^u - 1}{u} = 1$.
:::

**Rešitev:**

1. For $x < 0$ and for $x > 0$, $f$ is an elementary function that is defined there, so it is continuous there. We need to check only the point $0$.
2. Left-hand limit: $\dfrac{e^{2x} - 1}{x} = 2 \cdot \dfrac{e^{2x} - 1}{2x}$. With $u = 2x \to 0$ we get $\lim_{x \to 0^-} f(x) = 2 \cdot 1 = 2$.
3. Right-hand limit and value: $\lim_{x \to 0^+} (x^2 + a) = a = f(0)$.
4. Condition for continuity: $a = 2$.
5. Answer: for $a = 2$ the function is continuous on the whole of $\mathbb{R}$; for any other $a$ it has a jump at $0$.

### Example 3 (harder)

Show that the equation $x^3 + x - 1 = 0$ has a solution on the interval $[0, 1]$, and use three steps of bisection to narrow it down to an interval of length $0.125$. Is there only one solution? How many steps of bisection, starting from $[0, 1]$, are needed to narrow the zero down to an interval of length at most $10^{-3}$?

**Podatki:** $f(x) = x^3 + x - 1$, interval $[0, 1]$, number of bisection steps $3$, final length of the interval $0.125$, required accuracy $10^{-3}$
**Iščemo:** a proof that a zero exists, an interval of length $0.125$ that contains it, whether the zero is unique, and the smallest number of steps $n$ for a length $\le 10^{-3}$

:::formula
Bolzano's theorem: $f$ continuous on $[a, b]$ and $f(a) f(b) < 0 \Rightarrow$ there exists $c \in (a, b)$ with $f(c) = 0$. Bisection: $m = \frac{a + b}{2}$, we keep the half on which $f$ changes sign; after $n$ steps the length of the interval is $\frac{b - a}{2^n}$.
:::

**Rešitev:**

1. $f$ is a polynomial, so it is continuous. $f(0) = -1 < 0$ and $f(1) = 1 + 1 - 1 = 1 > 0$. By Bolzano's theorem there is a zero in $(0, 1)$.
2. First step: $m = 0.5$, $f(0.5) = 0.125 + 0.5 - 1 = -0.375 < 0$. The zero is in $(0.5,\ 1)$.
3. Second step: $m = 0.75$, $f(0.75) = 0.421875 + 0.75 - 1 = 0.171875 > 0$. The zero is in $(0.5,\ 0.75)$.
4. Third step: $m = 0.625$, $f(0.625) = 0.244140625 + 0.625 - 1 \approx -0.1309 < 0$. The zero is in $(0.625,\ 0.75)$, which has length $0.125$.
5. Uniqueness: from $x_1 < x_2$ it follows that $x_1^3 < x_2^3$ and therefore $f(x_1) < f(x_2)$; $f$ is strictly increasing on the whole of $\mathbb{R}$ and has at most one zero.
6. Number of steps: we require $\frac{1 - 0}{2^n} \le 10^{-3}$, so $2^n \ge 1000$, that is, $n \ge \log_2 1000 \approx 9.97$. Since $2^9 = 512 < 1000 \le 1024 = 2^{10}$, the smallest is $n = 10$.
7. Answer: the equation has exactly one real solution, which lies in the interval $(0.625,\ 0.75)$ (more precisely $x \approx 0.682$); for an accuracy of $10^{-3}$, $10$ steps of bisection are needed.

## Pogoste napake

- **Substituting into an indeterminate form.** For $\frac{0}{0}$ a student writes that the limit is $0$ or $1$. The expression $\frac{0}{0}$ is not a number; transform it first.
- **$\infty - \infty = 0$ and $1^\infty = 1$.** Both expressions are indeterminate. For example $\lim_{x \to \infty} (1 + \frac{1}{x})^x = e$, not $1$.
- **Confusion about $\frac{\sin x}{x}$ as $x \to \infty$.** The known limit $1$ is for $x \to 0$. As $x \to \infty$, $\lim \frac{\sin x}{x} = 0$ (sandwich theorem).
- **Overlooked one-sided limit.** For functions with $|x|$, with a root or defined piecewise, always check the left-hand and right-hand limits separately.
- **“Continuous” means “defined”.** The function $\frac{1}{x}$ is continuous on its domain $\mathbb{R} \setminus \{0\}$, but we cannot treat it as continuous on $[-1, 1]$, since it is not defined at $0$. We must therefore not use Bolzano's theorem: $\frac{1}{x}$ changes sign but has no zero.
- **Forgotten conditions of the theorems.** Weierstrass's theorem and Bolzano's theorem need a closed interval and continuity on the whole interval.

## Povzetek

- $\lim_{x \to a} f(x) = L$: as $x \to a$ ($x \neq a$), $f(x) \to L$. The limit exists if the left-hand and right-hand limits are equal.
- The rules for the sum, product and quotient hold if no indeterminate form arises ($\frac{0}{0}$, $\frac{\infty}{\infty}$, $\infty - \infty$, $0 \cdot \infty$, $1^\infty$, $0^0$, $\infty^0$).
- Techniques: cancelling, rationalisation, dividing by the highest power, known limits ($\frac{\sin x}{x}$, $\frac{e^x - 1}{x}$, $(1 + \frac{1}{x})^x$), sandwich theorem.
- $f$ is continuous at $a$ if $\lim_{x \to a} f(x) = f(a)$. Elementary functions are continuous on their $D_f$.
- Discontinuities: removable, jump, pole.
- A continuous function on $[a, b]$ is bounded and attains its min and max and all values in between (Bolzano: a zero where the sign changes).

## Za izpit

You must be able to state:

- the definition of a limit with $\varepsilon$ and $\delta$, of one-sided limits, and of limits at infinity and infinite limits;
- the definition of continuity at a point (all three conditions) and the types of discontinuity;
- the sandwich theorem with its conditions and proof, and the proof of $\lim_{x \to 0} \frac{\sin x}{x} = 1$;
- Weierstrass's theorem, Bolzano's theorem and the intermediate value theorem with all their conditions, counterexamples for when a condition is not satisfied, and the proof of the intermediate value theorem from Bolzano's theorem;
- the proof of a limit from the definition: finding $\delta$ for a given $\varepsilon$.

### Task 1

The function $f(x) = \dfrac{1 - \cos 2x}{x^2}$ for $x < 0$, $f(0) = a$ and $f(x) = \dfrac{\sqrt{x + 4} - 2}{bx}$ for $x > 0$ is given, where $b \neq 0$. Determine the parameters $a$ and $b$ so that $f$ is continuous on the whole of $\mathbb{R}$. For these values calculate $\lim_{x \to -\infty} f(x)$ and $\lim_{x \to \infty} f(x)$, and say what this means for the asymptotes of the graph.

**Rešitev:**

1. For $x < 0$ and for $x > 0$, $f$ is a quotient of continuous functions with a non-zero denominator, so it is continuous there. We need to check only $0$: we need $\lim_{x \to 0^-} f(x) = \lim_{x \to 0^+} f(x) = f(0) = a$.
2. The left-hand limit is of the form $\frac{0}{0}$. Since $1 - \cos 2x = 2\sin^2 x$, we have $f(x) = 2\left(\frac{\sin x}{x}\right)^2 \to 2 \cdot 1^2 = 2$ (known limit and continuity of the square).
3. The right-hand limit is of the form $\frac{0}{0}$. We rationalise: $\dfrac{\sqrt{x + 4} - 2}{bx} = \dfrac{(x + 4) - 4}{bx\left(\sqrt{x + 4} + 2\right)} = \dfrac{1}{b\left(\sqrt{x + 4} + 2\right)} \to \dfrac{1}{4b}$.
4. Conditions for continuity: $a = 2$ and $\frac{1}{4b} = 2$, so $b = \frac{1}{8}$.
5. $x \to \infty$: $f(x) = \dfrac{8}{\sqrt{x + 4} + 2} \to 0$, because the denominator grows without bound.
6. $x \to -\infty$: since $0 \le 1 - \cos 2x \le 2$, we have $0 \le f(x) \le \frac{2}{x^2}$; since $\frac{2}{x^2} \to 0$, the sandwich theorem gives $f(x) \to 0$.
7. Check near $0$: $f(-0.01) \approx 1.99993$ and $f(0.01) = \frac{8}{\sqrt{4.01} + 2} \approx 1.99875$; both values are close to $2$.
8. Answer: $a = 2$ and $b = \frac{1}{8}$; both limits at infinity are then equal to $0$, so $y = 0$ is a horizontal asymptote on both sides, and the graph has no vertical asymptote because $f$ is continuous on the whole of $\mathbb{R}$.

### Task 2

State Bolzano's theorem precisely. Justify whether it remains true if we replace continuity on $[a, b]$ by continuity on the open interval $(a, b)$. Then prove that every polynomial of odd degree with real coefficients has at least one real zero.

**Rešitev:**

1. Bolzano's theorem: let $f$ be continuous on the closed interval $[a, b]$ and let $f(a) \cdot f(b) < 0$. Then there exists $c \in (a, b)$ with $f(c) = 0$.
2. It does not. Let $f(0) = -1$ and $f(x) = 1$ for $0 < x \le 1$. The function is constant on $(0, 1)$, so it is continuous there, and $f(0) \cdot f(1) = -1 < 0$, but it has no zero. What spoils it is the jump at the endpoint $0$.
3. Let $p(x) = a_n x^n + \dots + a_1 x + a_0$, with $n$ odd and $a_n \neq 0$; without loss of generality $a_n > 0$ (otherwise we consider $-p$, which has the same zeros).
4. For $x \neq 0$ we have $p(x) = a_n x^n \left(1 + \frac{a_{n-1}}{a_n x} + \dots + \frac{a_0}{a_n x^n}\right)$, and the bracket tends to $1$ as $x \to \pm\infty$.
5. Since $n$ is odd, $x^n \to \infty$ as $x \to \infty$ and $x^n \to -\infty$ as $x \to -\infty$. For a sufficiently large $M > 0$ the bracket is positive at $\pm M$, so $p(M) > 0$ and $p(-M) < 0$.
6. The polynomial is continuous on $[-M, M]$ and $p(-M) \cdot p(M) < 0$, so by Bolzano's theorem there exists $c \in (-M, M)$ with $p(c) = 0$.
7. Answer: without continuity at the endpoints the theorem does not hold; a polynomial of odd degree has at least one real zero (for even degrees this is not true, e.g. $x^2 + 1$).

### Task 3

From the definition with $\varepsilon$ and $\delta$ prove that $\lim_{x \to 3} x^2 = 9$, and for $\varepsilon = 0.1$ give a suitable $\delta$.

**Rešitev:**

1. We estimate $|x^2 - 9| = |x - 3| \cdot |x + 3|$.
2. First we restrict ourselves to $\delta \le 1$: from $|x - 3| < 1$ it follows that $2 < x < 4$ and therefore $|x + 3| < 7$.
3. Then $|x^2 - 9| < 7|x - 3|$. For a given $\varepsilon > 0$ we choose $\delta = \min\left(1, \frac{\varepsilon}{7}\right)$.
4. If $0 < |x - 3| < \delta$, then $|x^2 - 9| < 7\delta \le \varepsilon$. This proves the limit. $\square$
5. For $\varepsilon = 0.1$: $\delta = \min\left(1, \frac{0.1}{7}\right) = \frac{1}{70} \approx 0.0143$.
6. Check at the edge: for $x = 3 + \frac{1}{70}$ we have $x^2 - 9 = \frac{6}{70} + \frac{1}{4900} \approx 0.0859 < 0.1$ ✓.
7. Answer: $\delta = \min\left(1, \frac{\varepsilon}{7}\right)$ is suitable for every $\varepsilon > 0$; for $\varepsilon = 0.1$, $\delta = \frac{1}{70}$ is sufficient.

## Drugače: Na sliki

Draw the graph of $f(x) = \frac{x^2 - 9}{x^2 - x - 6}$ from Example 1. After cancelling it is $\frac{x + 3}{x + 2}$, a hyperbola with the vertical asymptote $x = -2$ and the horizontal asymptote $y = 1$. At the point $(3,\ 1.2)$, however, there is a **hole**: an empty circle, because the original function is not defined there. The limit looks at where the curve “points” near the hole, so it is $1.2$.

At a **jump** the graph breaks: the left branch ends at one height and the right one starts at another. At a **pole** the graph runs along the vertical asymptote towards $+\infty$ or $-\infty$.

Imagine Bolzano's theorem as a river: if one point is below the surface ($f(a) < 0$) and another above it ($f(b) > 0$), then on an unbroken path between them you must cross the surface $y = 0$ at least once.

## Drugače: Uporaba v stroki

**Pharmacokinetics.** During an infusion at a constant rate, the concentration of a drug in plasma is $c(t) = c_\infty (1 - e^{-kt})$. Since $\lim_{t \to \infty} e^{-kt} = 0$, we have $\lim_{t \to \infty} c(t) = c_\infty$: the **steady-state concentration**, which the infusion never quite reaches. After four half-lives the fraction reached is $1 - 2^{-4} \approx 94\,\%$, after five about $97\,\%$; that is why clinical practice uses the rule “steady state after 4–5 half-lives”.

**Enzyme kinetics.** The rate of the reaction is $v(S) = \frac{v_{\max} S}{K_M + S}$ and $\lim_{S \to \infty} v = v_{\max}$. We do not measure this limit directly in the laboratory, because we would need an infinite substrate concentration. That is why we display the measurements as $\frac{1}{v} = \frac{K_M}{v_{\max}}\cdot\frac{1}{S} + \frac{1}{v_{\max}}$ (Lineweaver-Burk): as $\frac{1}{S} \to 0$, the line meets the vertical axis at $\frac{1}{v_{\max}}$.

**Phase transitions.** The density of water at a pressure of $1\,\mathrm{atm}$ has a jump at $100\,^\circ\mathrm{C}$: the liquid has about $958\,\mathrm{kg/m^3}$, the vapour about $0.6\,\mathrm{kg/m^3}$. The enthalpy also has a jump there (the heat of vaporisation), which we measure in calorimetry as a peak in the heat flow.

**Numerical solvers.** When calculating the pH of a solution of a weak acid, we look for the zero of a continuous charge-balance function of $[\mathrm{H_3O^+}]$. When the function has different signs at the endpoints of the interval, Bolzano's theorem guarantees a solution, and bisection (or Brent's method, which uses it as a safeguard) finds it reliably.

## Drugače: Korak za korakom s številkami

Let us calculate $\lim_{x \to \infty} \left(\sqrt{x^2 + 4x} - x\right)$.

1. **Type of expression.** For large $x$ both terms tend to $\infty$: the indeterminate form $\infty - \infty$.
2. **A feel for the numbers.** For $x = 100$: $\sqrt{10\,400} - 100 \approx 101.980 - 100 = 1.980$. For $x = 10\,000$: $\sqrt{100\,040\,000} - 10\,000 \approx 1.9998$. We suspect that the limit is $2$.
3. **Rationalisation.** We multiply and divide by $\sqrt{x^2 + 4x} + x$:
$$\sqrt{x^2 + 4x} - x = \frac{(x^2 + 4x) - x^2}{\sqrt{x^2 + 4x} + x} = \frac{4x}{\sqrt{x^2 + 4x} + x}.$$
4. **Dividing by $x$** (for $x > 0$ we have $\sqrt{x^2} = x$): $\dfrac{4}{\sqrt{1 + \frac{4}{x}} + 1}$.
5. **Limit.** $\frac{4}{x} \to 0$, so the expression tends to $\frac{4}{\sqrt{1} + 1} = \frac{4}{2} = 2$.
6. **Check.** The result agrees with the numerical estimate from step 2.

## Drugače: Bolj natančno

**Definition of the limit (ε-δ).** Let $f$ be defined on a neighbourhood of the point $a$, except perhaps at $a$. We say that $\lim_{x \to a} f(x) = L$ if

$$\forall \varepsilon > 0 \ \exists \delta > 0 : \ 0 < |x - a| < \delta \Rightarrow |f(x) - L| < \varepsilon.$$

The condition $0 < |x - a|$ excludes the point $a$ itself: the limit does not see the value $f(a)$. The negation of the definition tells us when $L$ is **not** the limit: there exists $\varepsilon > 0$ such that in every neighbourhood of $a$ we find $x \neq a$ with $|f(x) - L| \ge \varepsilon$.

**Heine's definition.** Equivalently: $\lim_{x \to a} f(x) = L$ if and only if for every sequence $x_n \to a$, $x_n \neq a$, we have $f(x_n) \to L$. We use this to show that a limit does not exist: for $f(x) = \sin\frac{1}{x}$ the sequences $x_n = \frac{1}{n\pi}$ and $y_n = \frac{1}{\pi/2 + 2n\pi}$ give the limits $0$ and $1$.

**Idea of the proof of Bolzano's theorem.** Bisection gives a sequence of nested intervals $[a_n, b_n]$ with lengths $\frac{b - a}{2^n}$ on which $f$ changes sign. By the completeness axiom of the real numbers, the sequences $(a_n)$ and $(b_n)$ have a common limit $c$. By continuity $f(c) = \lim f(a_n) \le 0$ and $f(c) = \lim f(b_n) \ge 0$, so $f(c) = 0$.

## Preveri se

? What is $\displaystyle \lim_{x \to 0} \frac{\sin 5x}{x}$?
- $1$
+ $5$
- $0$
~ $\sin 5x \to 0$, but the denominator also tends to $0$: this is the indeterminate form $\frac{0}{0}$.
> $\frac{\sin 5x}{x} = 5 \cdot \frac{\sin 5x}{5x} \to 5 \cdot 1 = 5$.

? What is $\displaystyle \lim_{x \to \infty} \frac{3x^2 - x}{2x^2 + 7}$?
+ $\frac{3}{2}$
- $0$
~ The limit would be $0$ if the denominator had the higher degree.
- $\infty$
~ The numerator does grow without bound, but the denominator grows just as fast.
> The degrees of the numerator and the denominator are equal, so the limit is the quotient of the leading coefficients $\frac{3}{2}$.

? Which expression is **not** indeterminate?
- $\frac{0}{0}$
- $1^\infty$
+ $\infty + \infty$
> The sum of two quantities that grow without bound also grows without bound: $\infty + \infty = \infty$. The expressions $\frac{0}{0}$ and $1^\infty$ are indeterminate.

? The function $f(x) = \frac{x^2 - 1}{x - 1}$ is not defined at $x = 1$. What value must we assign to $f(1)$ so that $f$ is continuous?
- $0$
- $1$
+ $2$
> For $x \neq 1$ we have $f(x) = x + 1$, so $\lim_{x \to 1} f(x) = 2$. The discontinuity is removable.

:::simboli
f | function | |
x | independent variable | |
a | point that x approaches | | | for the interval [a, b] the left endpoint; in Example 2 and Task 1 a parameter
L | limit of the function at the point a | \lim_{x \to a} f(x) = L |
e | Euler's number | | | e ≈ 2{,}718
\varepsilon | permitted deviation from the limit L | | | an arbitrarily small positive number
\delta | radius of the neighbourhood of the point a | | | depends on the chosen ε
u | auxiliary variable | | | u → 0
b | right endpoint of the interval [a, b] | | | in Task 1 a parameter
c | zero of the function on the interval (a, b) | | | exists by Bolzano's theorem
m | midpoint of the interval | m = \frac{a + b}{2} | | bisection method
n | number of bisection steps | \frac{b - a}{2^n} | | in Task 2 the degree of the polynomial
M | bound | | | for a limit at infinity: x > M
:::
