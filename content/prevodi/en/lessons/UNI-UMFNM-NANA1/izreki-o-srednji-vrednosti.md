---
izvirnik: bf8cd2dc71be
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your classmate Miha claims: “A space probe covered $36\,000\,\mathrm{km}$ in two hours. Its average speed was $5\,\mathrm{km/s}$, but this does not mean that it ever flew at *exactly* $5\,\mathrm{km/s}$. Perhaps it was slightly faster or slightly slower all the time.”

It sounds reasonable, but it is not true. If the position of the probe changes smoothly (is a differentiable function of time), then there is at least one moment when the instantaneous speed is exactly equal to the average speed. This is guaranteed by **Lagrange's mean value theorem**. With it we use data at the endpoints of an interval to draw conclusions about the derivative somewhere in between.

From Lagrange's theorem it follows that a function with derivative $0$ is constant and that a positive derivative means the function is increasing, and it also gives us error estimates for measurements. At the end we add two more tools that you need later on: the **differential** and **higher derivatives**.

## Razlaga

We build piece by piece. After each piece there is a short question in a single line; answer it before you read on.

**Piece 1: at a peak the tangent is horizontal.** The function $f$ has a **local maximum** at an interior point $c$ if $f(x) \le f(c)$ for all $x$ near $c$. If $f$ is differentiable at $c$, then $f'(c) = 0$. The reason: to the left of $c$ the difference quotient is $\frac{f(x)-f(c)}{x-c} \ge 0$, to the right it is $\le 0$; the limit of both is the same number $f'(c)$, which is therefore $0$. The same holds for a local minimum (Fermat's theorem).

*Preveri:* does it follow from $f'(c) = 0$ that there is an extremum at $c$? *No: $f(x) = x^3$ has $f'(0) = 0$, but at $0$ it simply increases through a horizontal tangent.*

**Piece 2: Rolle's theorem.** Let $f$ be continuous on the closed interval $[a,b]$ and differentiable on the open interval $(a,b)$, and let $f(a) = f(b)$. Then there is a $\xi \in (a,b)$ such that $f'(\xi) = 0$.

The picture in words: a stone thrown vertically upwards on the Moon lands at the same height from which it left. Somewhere in between it must have been at rest for a moment, at the highest point. There the velocity (the derivative of the height) equals $0$.

*Preveri:* $f(x) = |x|$ on $[-1{,}1]$ has $f(-1) = f(1)$. Why does Rolle's theorem not apply here? *Because $f$ is not differentiable at $0$; the derivative is only $\pm 1$.*

:::premisli
Does Rolle's theorem say *how many* points $\xi$ there are and where they lie? Predict for $f(x) = \sin x$ on $[0, 4\pi]$.
---
No. The theorem guarantees at least one point; there may be more. For $\sin x$ on $[0{,}4\pi]$ there are four: $\frac{\pi}{2}, \frac{3\pi}{2}, \frac{5\pi}{2}, \frac{7\pi}{2}$. We have to calculate where they lie ourselves, from $f'(\xi) = 0$.
:::

**Piece 3: Lagrange's theorem.** We drop the condition $f(a) = f(b)$. Let $f$ be continuous on $[a,b]$ and differentiable on $(a,b)$. Then there is a $\xi \in (a,b)$ such that

$$\frac{f(b)-f(a)}{b-a} = f'(\xi).$$

On the left is the gradient of the **secant** through the points $(a, f(a))$ and $(b, f(b))$, on the right the gradient of the **tangent** at $\xi$. So the theorem says: somewhere in between, the tangent is parallel to the secant. Rolle's theorem is the special case when the secant is horizontal.

For Miha's probe: $s(t)$ is the distance travelled in km, $t$ is the time in s. The average speed is $\frac{36\,000}{7200} = 5\,\mathrm{km/s}$, so there is a moment $\xi$ with $s'(\xi) = 5\,\mathrm{km/s}$. Miha is wrong.

*Preveri:* for $f(x) = x^3$ on $[0{,}3]$ the gradient of the secant is $9$. Where is $\xi$? *From $3\xi^2 = 9$ it follows that $\xi = \sqrt 3 \approx 1.73$, not the midpoint $1.5$.*

**Piece 4: what follows from this.** We write Lagrange's theorem as $f(y) - f(x) = f'(\xi)(y - x)$ for some $\xi$ between $x$ and $y$. The table below follows from this immediately. For example, when $f' > 0$ and $y > x$, both factors $f'(\xi)$ and $y - x$ are positive, so $f(y) > f(x)$.

| What we know about $f'$ on the interval | What follows for $f$ |
|---|---|
| $f'(x) = 0$ everywhere | $f$ is constant |
| $f'(x) > 0$ everywhere | $f$ is strictly increasing |
| $f'(x) < 0$ everywhere | $f$ is strictly decreasing |
| $\lvert f'(x)\rvert \le M$ everywhere | $\lvert f(y) - f(x)\rvert \le M\lvert y - x\rvert$ |

The last row is the **estimate by the derivative**. Example: since $|\cos x| \le 1$, we have $|\sin y - \sin x| \le |y - x|$ for all $x, y$.

*Preveri:* if $f' = g'$ on an interval, what holds for $f$ and $g$? *They differ by a constant, because $(f-g)' = 0$.*

**Piece 5: the differential.** When $x$ changes by a small $\Delta x$, $f$ changes by $\Delta f = f(x+\Delta x) - f(x)$. The tangent predicts this change as

$$\mathrm{d}f = f'(x)\,\mathrm{d}x, \qquad \mathrm{d}x = \Delta x.$$

The expression $\mathrm{d}f$ is called the **differential** of the function $f$ at the point $x$. It is the change we would get if we moved along the tangent instead of along the graph. For small $\Delta x$ we have $\Delta f \approx \mathrm{d}f$, and the error tends to $0$ faster than $\Delta x$.

*Preveri:* estimate $\sqrt{4.1}$ with the differential of $\sqrt x$ at $x = 4$. *$\mathrm{d}f = \frac{1}{2\sqrt 4}\cdot 0.1 = 0.025$, so $\sqrt{4.1} \approx 2.025$; the exact value is $2.0248\ldots$*

**Piece 6: higher derivatives.** If the derivative $f'$ is again a differentiable function, its derivative is the **second derivative** $f'' = (f')'$. Continuing, $f''' = (f'')'$, and in general $f^{(n)} = \big(f^{(n-1)}\big)'$. In motion, $s'$ is the velocity and $s''$ is the acceleration. The sign of $f''$ tells us whether $f'$ is increasing or decreasing, that is, how the graph bends.

:::premisli
For $f(x) = x^4$ calculate $f^{(4)}$ and $f^{(5)}$. What holds for the derivatives of a polynomial of degree $n$ from order $n+1$ onwards, and why?
---
$f' = 4x^3$, $f'' = 12x^2$, $f''' = 24x$, $f^{(4)} = 24$, $f^{(5)} = 0$. Every derivative lowers the degree by $1$. After $n$ derivatives the constant $n!\cdot a_n$ remains, the next derivative is $0$, and so are all the following ones.
:::

## Rešeni primeri

### Example 1 (easier): a stone on the Moon

An astronaut on the Moon throws a stone vertically upwards with an initial velocity of $8.1\,\mathrm{m/s}$. The acceleration due to gravity on the Moon is $1.62\,\mathrm{m/s^2}$, so the height is $h(t) = 8.1\,t - 0.81\,t^2$ (in m, $t$ in s). The stone falls back to its initial height at $t = 10\,\mathrm{s}$. Find the moment guaranteed by Rolle's theorem and the height of the stone at that moment.

**Podatki:** $h(t) = 8.1\,t - 0.81\,t^2$, $v_0 = 8.1\,\mathrm{m/s}$, $g = 1.62\,\mathrm{m/s^2}$, interval $[0, 10]\,\mathrm{s}$, $h(0) = h(10) = 0$
**Iščemo:** $\xi \in (0{,}10)$ with $h'(\xi) = 0$ and the height $h(\xi)$

:::formula
Rolle's theorem: $f$ continuous on $[a,b]$, differentiable on $(a,b)$, $f(a) = f(b)$ $\Rightarrow$ there is a $\xi \in (a,b)$ with $f'(\xi) = 0$.
:::

**Rešitev:**

1. Conditions: $h$ is a polynomial, so it is continuous and differentiable everywhere; $h(10) = 81 - 81 = 0 = h(0)$.
2. Derivative: $h'(t) = 8.1 - 1.62\,t$.
3. From $h'(\xi) = 0$ we get $\xi = \dfrac{8.1}{1.62} = 5\,\mathrm{s}$, which lies in $(0{,}10)$.
4. Height: $h(5) = 40.5 - 20.25 = 20.25\,\mathrm{m}$.
5. Answer: at $t = 5\,\mathrm{s}$ the stone is at rest at the highest point, $20.25\,\mathrm{m}$ above the point from which it was thrown.

### Example 2: the error in the volume of the Moon

We measure the radius of the Moon as $r = 1737\,\mathrm{km}$ with an uncertainty of $\pm 2\,\mathrm{km}$. Use the differential to estimate by how much the calculated volume may be wrong, and the relative error.

**Podatki:** $r = 1737\,\mathrm{km}$, $\mathrm{d}r = 2\,\mathrm{km}$, $V(r) = \frac{4}{3}\pi r^3$
**Iščemo:** $\mathrm{d}V$ and $\dfrac{\mathrm{d}V}{V}$

:::formula
$\mathrm{d}V = V'(r)\,\mathrm{d}r = 4\pi r^2\,\mathrm{d}r$, $\quad \dfrac{\mathrm{d}V}{V} = \dfrac{3\,\mathrm{d}r}{r}$
:::

**Rešitev:**

1. Derivative: $V'(r) = 4\pi r^2$, which is the surface area of the sphere.
2. Differential: $\mathrm{d}V = 4\pi \cdot 1737^2 \cdot 2 \approx 7.58\cdot 10^{7}\,\mathrm{km^3}$.
3. Volume: $V \approx 2.20 \cdot 10^{10}\,\mathrm{km^3}$.
4. Relative: $\dfrac{\mathrm{d}V}{V} = \dfrac{3 \cdot 2}{1737} \approx 0.0035$, because $\pi$ and $r^2$ cancel.
5. Answer: the volume is uncertain by approximately $7.6\cdot 10^7\,\mathrm{km^3}$, which is $0.35\,\%$; the relative error of the volume is three times the relative error of the radius.

### Example 3 (harder): the shortest time to escape velocity

A probe has a speed of $3\,\mathrm{km/s}$. The engine can give it an acceleration of at most $40\,\mathrm{m/s^2}$. What is the minimum time it needs to reach the Earth's escape velocity, $11.2\,\mathrm{km/s}$? The speed $v(t)$ is differentiable.

**Podatki:** $v(0) = 3000\,\mathrm{m/s}$, $v(T) = 11\,200\,\mathrm{m/s}$, $|v'(t)| \le 40\,\mathrm{m/s^2}$
**Iščemo:** the smallest possible $T$

:::formula
Lagrange for $v$ on $[0,T]$: $v(T) - v(0) = v'(\xi)\,T$, and $v' = s''$ is the acceleration.
:::

**Rešitev:**

1. Acceleration is the second derivative of position, that is the first derivative of velocity, so we apply Lagrange's theorem to $v$.
2. There is a $\xi \in (0,T)$: $11\,200 - 3000 = v'(\xi)\,T$, so $8200 = v'(\xi)\,T$.
3. Since $v'(\xi) \le 40$, we have $8200 \le 40\,T$.
4. Hence $T \ge \dfrac{8200}{40} = 205\,\mathrm{s}$.
5. Answer: it needs at least $205\,\mathrm{s}$, slightly less than $3.5$ minutes; no way of accelerating can do it in less.

### Example 4: your turn – higher derivatives

For $f(x) = x\,e^{x}$ find $f^{(5)}(0)$.

**Podatki:** $f(x) = x\,e^{x}$, order of the derivative $5$, point $x = 0$
**Iščemo:** $f^{(5)}(0)$

:::formula
Product rule: $(uv)' = u'v + uv'$; $(e^x)' = e^x$
:::

**Rešitev:**

1. $f'(x) = e^x + x e^x = (x+1)\,e^x$.
2. $f''(x) = e^x + (x+1)\,e^x = (x+2)\,e^x$.
3. Every derivative adds $1$ in the bracket. Write down $f^{(5)}$ and substitute $x = 0$:

:::premisli
What is $f^{(5)}(0)$?
---
$f^{(5)}(x) = (x+5)\,e^x$, so $f^{(5)}(0) = 5 \cdot e^0 = 5$. You can prove the formula $f^{(n)}(x) = (x+n)\,e^x$ by induction.
:::

## Pogoste napake

- **The theorem without checked conditions.** “$|x|$ has equal values at the endpoints of the interval $[-1{,}1]$, so somewhere $f' = 0$.” Wrong, because $|x|$ is not differentiable at $0$. Before using the theorem, always check continuity on $[a,b]$ and differentiability on $(a,b)$.
- **$\xi$ is the midpoint of the interval.** The theorem says only that $\xi$ exists. For $x^3$ on $[0{,}3]$ we have $\xi = \sqrt 3$, not $1.5$. You calculate the point from the equation $f'(\xi) = \frac{f(b)-f(a)}{b-a}$.
- **$f'(c) = 0$ means an extremum.** Only the converse is true. For $x^3$ at $0$ the derivative is $0$, but there is no extremum. A zero of the derivative is only a candidate.
- **The differential is the exact change.** $\mathrm{d}f$ is the change along the tangent, $\Delta f$ along the graph. For $x^2$ at $3$ with $\mathrm{d}x = 0.1$ we have $\mathrm{d}f = 0.6$, $\Delta f = 0.61$. For small $\mathrm{d}x$ they are close, but not equal.
- **You mix up $f''$ and $(f')^2$.** The second derivative is the derivative of the derivative, not its square. For $f = x^3$ we have $f'' = 6x$, $(f')^2 = 9x^4$.

## Povzetek

- Fermat: at an interior local extremum of a differentiable function, $f'(c) = 0$.
- Rolle: $f$ continuous on $[a,b]$, differentiable on $(a,b)$, $f(a) = f(b)$ $\Rightarrow$ $f'(\xi) = 0$ for some $\xi \in (a,b)$.
- Lagrange: under the same conditions without $f(a) = f(b)$, there is a $\xi$ with $f'(\xi) = \frac{f(b)-f(a)}{b-a}$ (the tangent is parallel to the secant).
- Consequences: $f' = 0 \Rightarrow$ constant; $f' > 0 \Rightarrow$ increasing; $|f'| \le M \Rightarrow |f(y)-f(x)| \le M|y-x|$.
- The differential $\mathrm{d}f = f'(x)\,\mathrm{d}x$ is the linear approximation of the change $\Delta f$.
- Higher derivatives: $f^{(n)} = (f^{(n-1)})'$; $s''$ is the acceleration.

## Za izpit

You must be able to state:
- Fermat's theorem (the necessary condition for a local extremum of a differentiable function at an interior point) and a counterexample to the converse, $x^3$ at $0$;
- Rolle's and Lagrange's theorems with all their conditions (continuity on $[a,b]$, differentiability on $(a,b)$, and for Rolle's theorem also $f(a) = f(b)$) and a counterexample for each omitted condition;
- the proof of Rolle's theorem (maximum and minimum of a continuous function on $[a,b]$, then Fermat) and the derivation of Lagrange's theorem from Rolle's with the auxiliary function $g$;
- the consequences of Lagrange's theorem with proofs: $f' = 0 \Rightarrow f$ constant, $f' > 0 \Rightarrow f$ strictly increasing, $|f'| \le M \Rightarrow |f(y)-f(x)| \le M|y-x|$;
- the definition of the differential $\mathrm{d}f = f'(x)\,\mathrm{d}x$, the difference between $\mathrm{d}f$ and $\Delta f$, and how to estimate the error of a measurement with it;
- the definition of higher derivatives $f^{(n)} = \big(f^{(n-1)}\big)'$ and Leibniz's formula for $(fg)^{(n)}$.

### Task 1

Let $f(x) = \sqrt{x}$. (a) Find the point $\xi$ from Lagrange's theorem on the interval $[100, 121]$. (b) Use Lagrange's theorem to prove that $10 + \frac{1}{11} < \sqrt{102} < 10 + \frac{1}{10}$. (c) Estimate $\sqrt{102}$ with the differential at the point $x = 100$, and use the sign of $f''$ to justify whether the estimate is too large or too small.

**Rešitev:**

1. Conditions: $f$ is continuous on $[100{,}121]$ and differentiable on $(100{,}121)$, $f'(x) = \dfrac{1}{2\sqrt{x}}$.
2. (a) Gradient of the secant: $\dfrac{\sqrt{121}-\sqrt{100}}{121-100} = \dfrac{11 - 10}{21} = \dfrac{1}{21}$.
3. From $\dfrac{1}{2\sqrt{\xi}} = \dfrac{1}{21}$ it follows that $\sqrt{\xi} = 10.5$, so $\xi = 10.5^2 = 110.25$. The point lies in $(100{,}121)$ and is not the midpoint $110.5$ of the interval.
4. (b) Lagrange on $[100{,}102]$: there is a $\xi \in (100{,}102)$ such that $\sqrt{102} - 10 = \dfrac{1}{2\sqrt{\xi}}\cdot 2 = \dfrac{1}{\sqrt{\xi}}$.
5. Since $100 < \xi < 102 < 121$, we have $10 < \sqrt{\xi} < 11$, so $\dfrac{1}{11} < \dfrac{1}{\sqrt{\xi}} < \dfrac{1}{10}$. Hence $10 + \dfrac{1}{11} < \sqrt{102} < 10 + \dfrac{1}{10}$, that is $10.0909 < \sqrt{102} < 10.1$.
6. (c) Differential: $\mathrm{d}f = f'(100)\,\mathrm{d}x = \dfrac{1}{20}\cdot 2 = 0.1$, so $\sqrt{102} \approx 10.1$.
7. Second derivative: $f''(x) = -\dfrac{1}{4}x^{-3/2} < 0$, so $f'$ is decreasing. For $\xi > 100$ we have $f'(\xi) < f'(100)$, so $\Delta f = f'(\xi)\cdot 2 < f'(100)\cdot 2 = \mathrm{d}f$: the graph lies below the tangent.
8. Answer: $\xi = 110.25$; the estimate with the differential, $10.1$, is too large (it is exactly the upper bound from (b)), the exact value is $\sqrt{102} = 10.0995\ldots$, and the error is approximately $0.0005$.

### Task 2

State Lagrange's theorem precisely and derive it from Rolle's theorem. Then use one counterexample for each to justify that we may omit neither continuity on the closed interval nor differentiability on the open interval.

**Rešitev:**

1. Theorem: if $f$ is continuous on $[a,b]$ and differentiable on $(a,b)$, there is a $\xi \in (a,b)$ such that $f'(\xi) = \dfrac{f(b)-f(a)}{b-a}$.
2. Derivation: let $k = \dfrac{f(b)-f(a)}{b-a}$ and $g(x) = f(x) - f(a) - k\,(x-a)$. We have subtracted the secant from $f$.
3. $g$ is continuous on $[a,b]$ and differentiable on $(a,b)$, because it is the difference of the function $f$ and a linear function.
4. Endpoints: $g(a) = 0$ and $g(b) = f(b) - f(a) - k\,(b-a) = 0$, so $g(a) = g(b)$.
5. By Rolle's theorem there is a $\xi \in (a,b)$ with $g'(\xi) = 0$. Since $g'(x) = f'(x) - k$, we have $f'(\xi) = k$.
6. Without differentiability: $f(x) = |x|$ on $[-1{,}1]$ is continuous and the gradient of the secant is $\dfrac{1-1}{2} = 0$, but $f'(x) = \pm 1$ for $x \ne 0$, and at $0$ there is no derivative. There is no point $\xi$.
7. Without continuity at an endpoint: $f(x) = x$ for $0 \le x < 1$ and $f(1) = 0$. The function is differentiable on $(0{,}1)$ with $f' = 1$, but the gradient of the secant is $\dfrac{0-0}{1} = 0$. There is no point $\xi$.
8. Conclusion: we may not omit any of the conditions, otherwise the conclusion of the theorem does not hold in general.

### Task 3

Prove that the equation $x^5 + 5x - 3 = 0$ has exactly one real solution, and justify that it lies in the interval $(0.5,\ 0.6)$.

**Rešitev:**

1. Let $f(x) = x^5 + 5x - 3$. This is a polynomial, so it is continuous and differentiable on the whole real line.
2. Existence: $f(0.5) = 0.03125 + 2.5 - 3 = -0.46875 < 0$ and $f(0.6) = 0.07776 + 3 - 3 = 0.07776 > 0$. A continuous function that changes sign at the endpoints of an interval has at least one zero in $(0.5,\ 0.6)$.
3. Uniqueness: suppose there are two zeros, $x_1 < x_2$. Then $f(x_1) = f(x_2) = 0$, and by Rolle's theorem there is a $\xi \in (x_1, x_2)$ with $f'(\xi) = 0$.
4. But $f'(x) = 5x^4 + 5 \ge 5 > 0$ for every $x$. This is a contradiction, so there are not two zeros.
5. A consequence of Lagrange's theorem says the same: since $f' > 0$ everywhere, $f$ is strictly increasing and takes every value at most once.
6. Answer: the equation has exactly one real solution, and it lies between $0.5$ and $0.6$.

## Drugače: Na sliki

Draw the graph of $f$ on $[a,b]$ and join the endpoints with a ruler; this is the secant. Now move the ruler parallel to itself up or down, without turning it. When it still just touches the graph for the last time, it touches it at the point $\xi$: there the ruler is a tangent.

:::risba graf
opis: The graph of a function over the interval from a to b. A dashed secant joins the endpoints of the graph (a, f(a)) and (b, f(b)). Above it is a parallel line that touches the graph at a single point above ξ: this is the tangent at ξ. The point ξ lies closer to a than to b and is not the midpoint of the interval.
x: 0 .. 5 | 1
y: 0 .. 5 | 1
enako: da
oznake: ne
oznakax: 0 | a
oznakax: 1 | ξ
oznakax: 4 | b
f: 2*sqrt(x) | modra | 0 .. 4
črta: 0; 0 -> 4; 4 | črtkano siva
črta: 0; 1 -> 3,8; 4,8 | oranžna
črta: 1; 0 -> 1; 2 | črtkano siva
točka: 0; 0
točka: 4; 4
točka: 1; 2
napis: 2,9; 2,6 | secant | desno | siva
napis: 2,4; 3,9 | tangent at ξ | levo | oranžna
:::

Above: the dashed secant and, above it, a line in the same direction that touches the graph at $\xi$.

In Rolle's theorem the ruler is horizontal, so the tangent at $\xi$ is horizontal too: this is the top or the bottom of the graph.

The differential in the same picture: from the point $x$ you move along the tangent by $\mathrm{d}x$ to the right; the rise along the tangent is $\mathrm{d}f$, the rise along the graph is $\Delta f$. The difference between them is the small gap between the tangent and the graph.

## Drugače: Bolj natančno

**Proof of Rolle's theorem.** A continuous function on a closed interval attains a maximum $M$ and a minimum $m$. If $M = m$, then $f$ is constant and $f' = 0$ everywhere. Otherwise at least one of the values $M, m$ differs from $f(a) = f(b)$, so it is attained at an interior point $\xi$. By Fermat's theorem $f'(\xi) = 0$.

**Proof of Lagrange's theorem.** Let $k = \frac{f(b)-f(a)}{b-a}$ and

$$g(x) = f(x) - f(a) - k\,(x-a).$$

The function $g$ is continuous on $[a,b]$, differentiable on $(a,b)$, $g(a) = g(b) = 0$. By Rolle there is a $\xi$ with $g'(\xi) = f'(\xi) - k = 0$.

**Cauchy's theorem.** For $f, g$ continuous on $[a,b]$ and differentiable on $(a,b)$, there is a $\xi \in (a,b)$ such that

$$\big(f(b)-f(a)\big)\,g'(\xi) = \big(g(b)-g(a)\big)\,f'(\xi).$$

Proof: Rolle for $h = \big(f(b)-f(a)\big)g - \big(g(b)-g(a)\big)f$. Lagrange is the case $g(x) = x$.

**Differentiability.** $f$ is differentiable at $x$ if and only if there is a number $A$ such that $f(x+h) = f(x) + A h + o(h)$, where $\frac{o(h)}{h} \to 0$. Then $A = f'(x)$, and the linear map $h \mapsto f'(x)h$ is the differential $\mathrm{d}f$.

**Leibniz's formula** for higher derivatives of a product:

$$(fg)^{(n)} = \sum_{k=0}^{n} \binom{n}{k} f^{(k)} g^{(n-k)}.$$

For $x\,e^x$ only the terms with $k = 0, 1$ are non-zero: $(x e^x)^{(n)} = x e^x + n e^x$.

## Preveri se

? Which statement is correct?
- If $f(a) = f(b)$, then $f$ has a point in $(a,b)$ with $f'(\xi) = 0$.
~ The condition of differentiability (and continuity) is missing. Counterexample: $|x|$ on $[-1{,}1]$.
+ If $f$ is continuous on $[a,b]$, differentiable on $(a,b)$ and $f(a) = f(b)$, there is a $\xi \in (a,b)$ with $f'(\xi) = 0$.
- If $f'(c) = 0$, then $f$ has a local extremum at $c$.
~ This is the converse of Fermat's theorem, which is not true: $x^3$ at $0$.
- The point $\xi$ from Rolle's theorem is always the midpoint of the interval.
~ The theorem guarantees existence, not position. You get the position from the equation $f'(\xi) = 0$.
> This is Rolle's theorem with its complete conditions.

? For $f(x) = x^2$ on $[1{,}5]$ find the point $\xi$ from Lagrange's theorem.
- $\xi = 6$
~ $6$ is the gradient of the secant, that is the value $f'(\xi)$, not $\xi$. You still have to solve $2\xi = 6$.
+ $\xi = 3$
- $\xi = 12$
~ You forgot to divide by the length of the interval $b - a = 4$: the gradient is $\frac{24}{4} = 6$, not $24$.
> The gradient of the secant is $\frac{25 - 1}{5 - 1} = 6$; from $f'(\xi) = 2\xi = 6$ it follows that $\xi = 3$.

? A solution: “$f(x) = \frac{1}{x}$ on $[-1{,}1]$: the gradient of the secant is $\frac{1-(-1)}{2} = 1$, but $f'(x) = -\frac{1}{x^2} < 0$ is never $1$. So Lagrange's theorem is not true.” Where is the mistake?
- The gradient of the secant is calculated incorrectly.
~ The gradient is correct: $\frac{f(1)-f(-1)}{1-(-1)} = \frac{2}{2} = 1$.
- The derivative of $\frac{1}{x}$ is wrong.
~ The derivative is correct, $-\frac{1}{x^2}$.
+ The function is not defined at $0$, so it is not continuous on $[-1{,}1]$ and we may not use the theorem.
> The theorem is true; here the condition of continuity on the closed interval is not satisfied, so it says nothing about $\xi$.

? For $f(x) = x^2$ at $x = 3$ with $\mathrm{d}x = 0.1$, compare $\Delta f$ and $\mathrm{d}f$.
- $\Delta f = \mathrm{d}f$
~ The differential is the change along the tangent, not along the graph; they are equal only for linear functions.
- $\Delta f < \mathrm{d}f$
~ The graph of $x^2$ lies above the tangent, so you rise more along the graph than along the tangent.
+ $\Delta f > \mathrm{d}f$
> $\mathrm{d}f = 2\cdot 3\cdot 0.1 = 0.6$, $\Delta f = 3.1^2 - 9 = 0.61$. The difference is $(\mathrm{d}x)^2 = 0.01$.

? An average-speed camera records that a car covered $30\,\mathrm{km}$ in $15$ minutes. What can we conclude?
- Nothing, because the camera does not measure instantaneous speed.
~ Lagrange's theorem draws a conclusion about instantaneous speed from the average: at least once it was equal to the average speed.
- The car was travelling at $120\,\mathrm{km/h}$ all the time.
~ An average does not mean a constant speed; in between it may have travelled faster and slower.
+ There was at least one moment when it was travelling at exactly $120\,\mathrm{km/h}$.
> The average speed is $\frac{30\,\mathrm{km}}{0.25\,\mathrm{h}} = 120\,\mathrm{km/h}$; since position is a differentiable function of time, by Lagrange there is a moment with this speed.

:::simboli
f | a function continuous on [a, b] and differentiable on (a, b)
f' | derivative of the function f
a, b | endpoints of the interval
\xi | an intermediate point in (a, b) | | | there may be several points ξ
x | independent variable | | | dx = Δx is its increment
g | auxiliary function in the proof | g(x) = f(x) - f(a) - k\,(x-a) | | in Cauchy's theorem the second function; in Example 1 the acceleration due to gravity on the Moon
g' | derivative of the function g
k | gradient of the secant through the endpoints | k = \frac{f(b)-f(a)}{b-a} | | in Leibniz's formula the summation index
n | order of the derivative
V | volume of the sphere | V(r) = \frac{4}{3}\pi r^3 | km^3
V' | derivative of the volume with respect to the radius | V'(r) = 4\pi r^2 | km^2 | equal to the surface area of the sphere
r | radius of the Moon | | km | dr = 2 km is the uncertainty
v | speed of the probe | | m/s | in (uv)' = u'v + uv' v is the second function
v' | acceleration of the probe | v' = s'' | m/s^2
s'' | second derivative of the distance (acceleration) | | m/s^2
T | acceleration time | | s
u | a function in the product rule
u' | derivative of the function u
e | Euler's number | | | e ≈ 2{,}718
:::
