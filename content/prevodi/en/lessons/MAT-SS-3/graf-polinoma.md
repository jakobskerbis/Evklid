---
izvirnik: 8cac40e4f664
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

**A puzzle before you start.** The warden of a mountain hut noted that between 18:00 and 4:00 the air temperature roughly followed the model

$$T(t) = -0.04\,(t - 2)(t - 7)^2,$$

where $t$ is the time in hours after 18:00 and $T$ is the temperature in $^\circ\mathrm{C}$. The model holds for $0 \le t \le 10$. At 18:00 it was $3.92\,^\circ\mathrm{C}$, and at 20:00 the temperature fell to freezing point. At 1:00 ($t = 7$) the thermometer again showed exactly $0\,^\circ\mathrm{C}$.

Did it ever warm up above freezing point again after 1:00? Decide now, before the explanation. You may calculate a few values, but try to find the answer without a table as well.

A few calculated points can be misleading: between two points the graph can do all sorts of things. From the *factorised form* of a polynomial, however, you can sketch the graph reliably. You see where it crosses the $x$-axis, where it only touches it and where it goes at both ends. You need this for models in science, for polynomial inequalities and in the next lesson for rational functions.

## Razlaga

We will build the graph piece by piece. After each piece there is a quick test with the answer.

**1. We read the zeros from the factorised form.** A zero of the polynomial $p$ is a number $c$ for which $p(c) = 0$. On the graph it is a point on the $x$-axis. If the polynomial is written as a product of factors, the zeros are obvious: a product is $0$ when at least one factor is $0$.

*Preizkus:* what are the zeros of $p(x) = 2(x + 1)(x - 4)$? *Odgovor:* $x = -1$ and $x = 4$.

If the polynomial is not factorised, you factorise it with the tools from the lesson on polynomials. You look for integer zeros among the divisors of the constant term, and with Horner's method you split off the factor $x - c$.

**2. Between neighbouring zeros the sign is constant.** The graph of a polynomial is a continuous curve, without jumps or holes. If it wants to get from the upper half of the plane to the lower half, it must cross the $x$-axis, that is, pass through a zero. So on every interval between neighbouring zeros the polynomial has a single sign. One test point is enough for each interval.

*Preizkus:* what sign does $p(x) = 2(x + 1)(x - 4)$ have between $-1$ and $4$? *Odgovor:* the test point $x = 0$ gives $2 \cdot 1 \cdot (-4) = -8$, so negative.

**3. The multiplicity of a zero.** If the factor $(x - c)$ appears $k$ times in the factorised form, that is, as $(x - c)^k$, then $c$ is a **zero of multiplicity $k$** (we also call it a $k$-fold zero). In general we write a factorised polynomial as

$$p(x) = a\,(x - x_1)^{k_1}(x - x_2)^{k_2}\cdots$$

Here $x_1$ is a zero of multiplicity $k_1$, $x_2$ is a zero of multiplicity $k_2$ and so on.

The multiplicity of a zero decides what the graph does there. The factor $(x - 1)^2$ is a square, so it is positive both to the left and to the right of $1$. At a zero of multiplicity $2$ the sign of the polynomial therefore does not change: the graph only touches the $x$-axis and turns back. The factor $(x - 1)$ or $(x - 1)^3$, on the other hand, is negative to the left of $1$ and positive to the right. The sign changes and the graph crosses the axis.

- Zero of odd multiplicity ($1, 3, \dots$): the graph crosses the $x$-axis, the sign changes.
- Zero of even multiplicity ($2, 4, \dots$): the graph touches the $x$-axis, the sign stays the same.

When the multiplicity is $3$ or more, the graph also flattens out at the zero: it stays close to the axis for longer.

:::premisli
The graph of the polynomial $q(x) = x^2(x - 3)$ is below the $x$-axis at $x = 1$. Is it above or below the axis at $x = -1$? Answer without calculating.
---
Below the axis. Between $-1$ and $1$ there is only the zero $0$, and it has multiplicity $2$, so the sign does not change there. The calculation confirms it: $q(-1) = 1 \cdot (-4) = -4$.
:::

**4. The degree of the polynomial from the factorised form.** If you multiply out all the brackets, you get the leading term $a\,x^{k_1 + k_2 + \dots}$. The degree of the polynomial is therefore the sum of the multiplicities of all its zeros (when it is factorised into linear factors only), and the leading coefficient is the number $a$ in front of the brackets.

*Preizkus:* the degree and leading coefficient of the polynomial $p(x) = -3x(x - 2)^2$? *Odgovor:* degree $1 + 2 = 3$, leading coefficient $-3$.

**5. Behaviour at infinity.** Far to the left and far to the right there are no more zeros. We call these two ends of the graph its **arms**. Where do they go? Let us compare $p(x) = x^3 - 10x^2 + 5$ with its leading term $x^3$:

| $x$ | $p(x)$ | $x^3$ |
|---|---|---|
| $10$ | $5$ | $10^3$ |
| $100$ | $900\,005$ | $10^6$ |
| $1000$ | $990\,000\,005$ | $10^9$ |

At $x = 10$ the values are still very different, at $x = 1000$ they differ by only one per cent. The leading term grows faster than all the others and dominates them. For a polynomial of degree $n$ with leading coefficient $a_n$ we therefore have

$$p(x) \approx a_n x^n \quad \text{for very large } |x|.$$

Where the arms of the graph go is determined only by whether the degree $n$ is even or odd and by the sign of $a_n$:

| | left | right |
|---|---|---|
| $n$ even, $a_n > 0$ | $+\infty$ | $+\infty$ |
| $n$ even, $a_n < 0$ | $-\infty$ | $-\infty$ |
| $n$ odd, $a_n > 0$ | $-\infty$ | $+\infty$ |
| $n$ odd, $a_n < 0$ | $+\infty$ | $-\infty$ |

“Right $+\infty$” means: as $x \to +\infty$, $p(x) \to +\infty$, so the graph rises beyond all bounds. For an even degree both arms are on the same side of the $x$-axis, for an odd degree they are on opposite sides. The sign of $a_n$ always tells you where the right arm goes.

:::premisli
Which way do the arms of the graph of $p(x) = 7 + 2x - x^4$ point? Predict, then check in the table.
---
Both down, $-\infty$ on the left and on the right. The leading term is $-x^4$: the degree $4$ is even and the leading coefficient $-1$ is negative. The constant term $7$ does not affect the arms, even though it is written first.
:::

**6. The intersection with the $y$-axis.** This is the point $(0, p(0))$, where $p(0)$ is the constant term. For a factorised polynomial you substitute $x = 0$ into every factor.

**7. A sketch in five steps.**

1. The zeros and their multiplicities.
2. The arms from the leading term.
3. The intersection with the $y$-axis.
4. The signs on the intervals: start at the right arm and move to the left. At a zero of odd multiplicity you change the sign, at a zero of even multiplicity you keep it.
5. Join the points into a smooth curve.

In the simulation below, “Graph of a polynomial: zeros and their multiplicity”, set the multiplicity of the zero $x_2$ first to $2$, then to $1$ and to $3$. Watch when the graph crosses the $x$-axis at $x_2$ and when it only touches it. Pay attention to the left arm too: what happens to it when the total degree changes from even to odd?

**Solution to the puzzle.** In the model $T(t) = -0.04\,(t - 2)(t - 7)^2$, $t = 7$ is a zero of multiplicity $2$. The graph only touches the axis and the sign does not change. Between $t = 2$ and $t = 7$ the temperature is negative, e.g. $T(5) = -0.04 \cdot 3 \cdot 4 = -0.48$. So it is also negative after $t = 7$. At 1:00 the air only warmed up to freezing point and then cooled again; it did not rise above freezing point before 4:00.

**8. Building a model (Higher Level).** The model in the puzzle was given. How do we build one ourselves?

1. We choose the variables with their units and the range in which the model holds.
2. We choose the form. If we know the zeros and know whether the graph crosses or touches the axis there, we take the factorised form $a\,(x - x_1)^{k_1}\cdots$; only $a$ is unknown. If we only have measurements, we take the expanded form with unknown coefficients. A polynomial of degree $n$ has $n + 1$ coefficients, so it is determined by $n + 1$ points with different $x$.
3. We calculate the coefficients: $a$ from one point, or in the expanded form from a system of linear equations (each point gives one equation).
4. We check the model with a measurement we have not used, and state where it no longer makes sense.

We choose the lowest degree that fits the data. The arms of the graph go to $\pm\infty$, so a polynomial model holds only in a limited range.

## Rešeni primeri

### Example 1: a sketch from the factorised form

Sketch the graph of the polynomial $p(x) = (x + 2)(x - 1)^2(x - 3)$.

**Podatki:** $p(x) = (x + 2)(x - 1)^2(x - 3)$
**Iščemo:** the zeros and their multiplicities, the arms, the intersection with the $y$-axis, the signs, a sketch

:::formula
The factor $(x - c)^k$ gives a zero $c$ of multiplicity $k$; the arms are determined by $a_n x^n$, where $n = k_1 + k_2 + k_3$.
:::

**Rešitev:**

1. Zeros: $-2$ (multiplicity $1$), $1$ (multiplicity $2$), $3$ (multiplicity $1$), because each factor gives its own zero.
2. The degree of the polynomial is $1 + 2 + 1 = 4$, the leading coefficient is $1$. Even degree and positive coefficient: both arms go to $+\infty$.
3. $p(0) = 2 \cdot 1 \cdot (-3) = -6$, so the graph crosses the $y$-axis at the point $(0, -6)$.
4. Signs from right to left: for $x > 3$ positive (right arm). At $3$ (odd) it changes: between $1$ and $3$ negative. At $1$ (even) it stays: between $-2$ and $1$ negative. At $-2$ (odd) it changes: for $x < -2$ positive.
5. Check with a test point: $p(2) = 4 \cdot 1 \cdot (-1) = -4 < 0$, which agrees with step 4.
6. Answer: the graph comes from the upper left, crosses the $x$-axis at $-2$, goes below the axis through $(0, -6)$, at $1$ touches the axis from below and turns back down, at $3$ crosses the axis and rises towards $+\infty$.

### Example 2: the level of an intermittent lake

Lake Cerknica is an intermittent lake: its water level rises and falls quickly. The deviation of the level from its usual height (in cm) $d$ days after the start of measuring is described by the model $v(d) = d^3 - 9d^2 + 24d - 20$, which holds for $0 \le d \le 7$. When is the level above its usual height?

**Podatki:** $v(d) = d^3 - 9d^2 + 24d - 20$ (in cm), $d$ in days, $0 \le d \le 7$
**Iščemo:** the days when $v(d) > 0$

:::formula
Integer zeros are among the divisors of the constant term $-20$; Horner's method splits off the factor $d - c$ when $v(c) = 0$.
:::

**Rešitev:**

1. Candidates for integer zeros: $\pm 1, \pm 2, \pm 4, \pm 5, \pm 10, \pm 20$. We have $v(1) = 1 - 9 + 24 - 20 = -4$, $v(2) = 8 - 36 + 48 - 20 = 0$. The zero is $2$.
2. Horner with $2$: the coefficients $1, -9, 24, -20$ give $1, -7, 10$ and remainder $0$. The quotient is $d^2 - 7d + 10 = (d - 2)(d - 5)$.
3. Factorised form: $v(d) = (d - 2)^2(d - 5)$. The zero $2$ has multiplicity $2$, the zero $5$ has multiplicity $1$.
4. Signs: the leading coefficient $1$ is positive, so for $d > 5$ the deviation is positive. At $5$ (odd) the sign changes: between $2$ and $5$ negative. At $2$ (even) it stays: from $0$ to $2$ negative.
5. Check: $v(3) = 1 \cdot (-2) = -2$ and $v(0) = -20$, both negative.
6. Answer: the level is above its usual height only after the fifth day, for $5 < d \le 7$. On the second day it rose exactly to the usual height and then fell again.

### Example 3: a polynomial from a description of its graph

Find the polynomial of the lowest degree whose graph crosses the $x$-axis at $-1$ and at $4$, touches the $x$-axis at $2$ and passes through the point $(0, 8)$. Where do its arms go?

**Podatki:** crossings of the $x$-axis: $-1$ and $4$; point of contact: $2$; point $(0, 8)$; lowest possible degree
**Iščemo:** the polynomial $p(x)$ and the direction of both arms

:::formula
$p(x) = a\,(x + 1)(x - 2)^2(x - 4)$, the number $a$ from the condition $p(0) = 8$
:::

**Rešitev:**

1. Crossing means odd multiplicity, the lowest is $1$: factors $(x + 1)$ and $(x - 4)$. Touching means even multiplicity, the lowest is $2$: factor $(x - 2)^2$.
2. The polynomial is $p(x) = a\,(x + 1)(x - 2)^2(x - 4)$ and has degree $4$.
3. We substitute the point: $p(0) = a \cdot 1 \cdot 4 \cdot (-4) = -16a$, and this must be $8$.
4. Your turn: calculate $a$ and determine the direction of the arms.

:::premisli
What is $a$ and where do the arms go?
---
From $-16a = 8$ it follows that $a = -0.5$. The degree $4$ is even and the leading coefficient $-0.5$ is negative, so both arms go to $-\infty$. The polynomial: $p(x) = -0.5\,(x + 1)(x - 2)^2(x - 4)$.
:::

### Example 4 (Higher Level): a model from measurements

After a tablet is taken, the concentration of the drug in the blood $C$ (in $\mathrm{mg/l}$) is measured at time $t$ (in hours):

| $t$ | $C$ |
|---|---|
| $0$ | $0$ |
| $1$ | $25$ |
| $2$ | $32$ |
| $3$ | $27$ |
| $4$ | $16$ |

From the first four measurements build a model with a polynomial of degree three, check it with the fifth and find out when, according to the model, there is no drug left in the blood.

**Podatki:** measurements $(0, 0)$, $(1, 25)$, $(2, 32)$, $(3, 27)$, control measurement $(4, 16)$; polynomial of degree three
**Iščemo:** the model $C(t)$, its zero after the tablet is taken and the range of validity

:::formula
$C(t) = a_3 t^3 + a_2 t^2 + a_1 t + a_0$; each measurement $(t_i, C_i)$ gives an equation $C(t_i) = C_i$.
:::

**Rešitev:**

1. From $C(0) = 0$ it follows that $a_0 = 0$.
2. The other three measurements give a system (we divided the second and third equations by $2$ and $3$): $a_3 + a_2 + a_1 = 25$, $4a_3 + 2a_2 + a_1 = 16$, $9a_3 + 3a_2 + a_1 = 9$.
3. We subtract consecutive equations: $3a_3 + a_2 = -9$ and $5a_3 + a_2 = -7$. Hence $2a_3 = 2$, so $a_3 = 1$, $a_2 = -12$, $a_1 = 36$.
4. Model: $C(t) = t^3 - 12t^2 + 36t = t\,(t - 6)^2$.
5. Check with the fifth measurement: $C(4) = 4 \cdot 4 = 16$. It agrees.
6. The zero $6$ has multiplicity $2$: the graph touches the axis and turns upwards. For $t > 6$ the concentration would rise again, which does not happen without a new tablet.
7. Answer: $C(t) = t\,(t - 6)^2$; according to the model there is no drug left in the blood after $6$ hours, and the model holds for $0 \le t \le 6$.

## Pogoste napake

- **“Every zero is a crossing.”** If you think this, then for $(x - 1)^2$ you draw a graph that goes through the axis. But a square is positive on both sides, so the graph only touches the axis. Correction: at every zero first look at the exponent of its factor.
- **“The signs always alternate.”** The sequence $+, -, +, -$ holds only if all zeros have odd multiplicity. For $(x + 1)(x - 2)^2$ the signs from left to right are $-, +, +$. Correction: at each zero decide separately whether to change the sign.
- **Arms from the constant term or from the first term written.** For $p(x) = 5 + 3x^2 - 2x^3$ some people see the positive $5$ and say that the right arm goes up. But it is the term with the highest power that decides, $-2x^3$: right $-\infty$, left $+\infty$.
- **The degree equals the number of zeros.** The polynomial $(x - 1)^2(x + 2)$ has two different zeros, but degree $3$. Correction: add up the exponents of all the factors.
- **The model holds everywhere.** The polynomial from Example 2 goes to $+\infty$ for large $d$, but the lake will not keep rising forever. The model describes only the days for which it was made.

## Povzetek

**Multiplicity of a zero:** in the factorised form

$$p(x) = a\,(x - x_1)^{k_1}(x - x_2)^{k_2}\cdots$$

$k_1$ is the multiplicity of the zero $x_1$.

- Zero of **odd multiplicity**: the graph crosses the $x$-axis, the sign changes.
- Zero of **even multiplicity**: the graph touches the axis, the sign stays.

- Between neighbouring zeros the sign is constant; you determine it with one test point.
- For large $|x|$, $p(x) \approx a_n x^n$.
- Even $n$: arms on the same side; odd $n$: on opposite sides.
- The sign of $a_n$ tells you the direction of the right arm.
- **The intersection with the $y$-axis** is $(0, p(0))$.

## Ponovitev

**Formule**
- $p(x) = a\,(x - x_1)^{k_1}(x - x_2)^{k_2}\cdots$ (learn by heart)
- $k$ odd: the graph crosses the $x$-axis; $k$ even: it touches it (learn by heart)
- For large $|x|$: $p(x) \approx a_n x^n$ (learn by heart)
- Intersection with the $y$-axis: $(0, p(0))$ (learn by heart)

**Postopek**
1. Factorise the polynomial and read off the zeros with their multiplicities.
2. Calculate $p(0)$.
3. From $a_n x^n$ determine the direction of both arms.
4. At each zero decide whether the graph crosses the axis or touches it.
5. Draw the graph from left to right; settle any doubt with a test point.

**Pazi na**
- At a zero of even multiplicity the graph only touches the axis, the sign stays.
- The signs alternate only if all zeros have odd multiplicity.
- The arms are determined by the term with the highest power, not by the constant term.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Solve the inequality $x^3 - 4x^2 + 4x \le 0$.

**Rešitev:**

1. Factorise: $x^3 - 4x^2 + 4x = x(x^2 - 4x + 4) = x(x - 2)^2$. The zeros are $0$ (multiplicity $1$) and $2$ (multiplicity $2$).
2. The leading coefficient is positive, so for $x > 2$ the polynomial is positive. At $2$ (even multiplicity) the sign does not change: on $(0, 2)$ it is positive. At $0$ (odd multiplicity) it changes: for $x < 0$ it is negative.
3. The polynomial is negative for $x < 0$ and equal to $0$ at $x = 0$ and $x = 2$.
4. Answer: $x \in (-\infty, 0] \cup \{2\}$.

**Točkovanje:** 1 mark for the factorised form $x(x - 2)^2$, 1 mark for the correct signs (no change at $2$), 1 mark for the solution $(-\infty, 0] \cup \{2\}$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The polynomial $p(x) = -x^3 + 3x + 2$ is given.

a) Show that the number $2$ is a zero of the polynomial $p$, and factorise $p$ into linear factors. (2 marks)
b) Write down the zeros of the polynomial $p$ with their multiplicities, the intersection of the graph with the $y$-axis and the behaviour of both arms. Then sketch the graph of the polynomial $p$. (3 marks)
c) Solve the inequality $p(x) > 0$. (2 marks)

**Rešitev:**

1. a) Horner's method with $2$ on the coefficients $-1, 0, 3, 2$: $-1$; $-2$; $-1$; $0$. The remainder $0$ means $p(2) = 0$, and the quotient is $-x^2 - 2x - 1 = -(x + 1)^2$.
2. a) $p(x) = -(x - 2)(x + 1)^2$.
3. b) Zeros: $-1$ of multiplicity $2$ (the graph touches the axis) and $2$ of multiplicity $1$ (the graph crosses the axis). $p(0) = 2$, so the intersection with the $y$-axis is $(0, 2)$.
4. b) The leading term is $-x^3$: the degree is odd and the coefficient is negative, so the left arm goes to $+\infty$ and the right arm to $-\infty$.
5. b) Signs from the right: for $x > 2$ negative; at $2$ it changes, on $(-1, 2)$ positive; at $-1$ (even) it stays, for $x < -1$ positive. Sketch: the graph comes from the upper left, touches the axis at $-1$ and turns back up, passes through $(0, 2)$, crosses the axis at $2$ and falls towards $-\infty$.
6. c) $p(x) > 0$ holds everywhere to the left of $2$, except at the zero $-1$.
7. Answer: $p(x) = -(x - 2)(x + 1)^2$; the inequality holds for $x \in (-\infty, -1) \cup (-1, 2)$.

**Točkovanje:** a) 1 mark for $p(2) = 0$ and the quotient, 1 mark for the factorised form $-(x - 2)(x + 1)^2$; b) 1 mark for the zeros with their multiplicities and the point $(0, 2)$, 1 mark for the arms, 1 mark for the sketch (touching at $-1$, crossing at $2$); c) 1 mark for $x < 2$, 1 mark for excluding $x = -1$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 2 (calculator allowed)

After heavy rain the level of a flood reservoir rises above its usual height. We describe the deviation of the level from its usual height $v$ (in centimetres) $d$ days after the start of the rain with a polynomial of degree three. At $d = 0$ the level is at its usual height. At $d = 8$ it returns to the usual height, and there the graph only touches the $d$-axis. At $d = 2$ the level was $36\,\mathrm{cm}$ above the usual height.

a) Construct the polynomial $v(d)$ that fits the description. (3 marks)
b) By how many centimetres was the level above its usual height at $d = 5$? (1 mark)
c) The sluice gate is open when the level is at least $32\,\mathrm{cm}$ above the usual height. Show that $d = 4$ is a solution of the equation $v(d) = 32$, and find its other two solutions. (3 marks)
d) For how long is the sluice gate open? Round the result to the nearest hour. (2 marks)
e) Explain why the model does not hold for $d > 8$. (1 mark)

**Rešitev:**

1. a) The zeros are $0$ and $8$. Touching at $8$ means that the zero has even multiplicity, hence the factor $(d - 8)^2$. The polynomial has degree three, so the factor $d$ is left for the zero $0$: $v(d) = a\,d\,(d - 8)^2$.
2. a) From $v(2) = a \cdot 2 \cdot 36 = 72a = 36$ it follows that $a = \frac{1}{2}$, so $v(d) = \frac{1}{2}\,d\,(d - 8)^2$.
3. b) $v(5) = \frac{1}{2} \cdot 5 \cdot 9 = 22.5\,\mathrm{cm}$.
4. c) $v(4) = \frac{1}{2} \cdot 4 \cdot 16 = 32$, so $d = 4$ is a solution. The equation $\frac{1}{2}\,d\,(d - 8)^2 = 32$ is equivalent to $d^3 - 16d^2 + 64d - 64 = 0$.
5. c) Horner with $4$ on $1, -16, 64, -64$: $1$; $-12$; $16$; $0$. The quotient is $d^2 - 12d + 16$.
6. c) $d^2 - 12d + 16 = 0$ gives $d = 6 \pm 2\sqrt{5}$, so $d \approx 1.5279$ or $d \approx 10.4721$. The second solution is outside the range of the model $0 \le d \le 8$.
7. d) At $d = 2$ we have $v = 36 > 32$, so the level is at least $32\,\mathrm{cm}$ above the usual height between $d = 6 - 2\sqrt{5}$ and $d = 4$. Between $4$ and $8$ there are no further solutions, so there it stays below $32\,\mathrm{cm}$.
8. d) Duration: $4 - (6 - 2\sqrt{5}) = 2\sqrt{5} - 2 \approx 2.4721$ days $\approx 59.33\,\mathrm{h}$.
9. e) For $d > 8$ both $d$ and $(d - 8)^2$ are positive and the right arm goes to $+\infty$. The level would keep rising forever without rain, which makes no sense; the model describes only $0 \le d \le 8$.
10. Answer: $v(d) = \frac{1}{2}\,d\,(d - 8)^2$; $v(5) = 22.5\,\mathrm{cm}$; the other solution within the range of the model is $d = 6 - 2\sqrt{5} \approx 1.53$; the sluice gate is open for approximately $59$ hours.

**Točkovanje:** a) 1 mark for the zeros $0$ and $8$ with the correct multiplicities, 1 mark for the form $a\,d\,(d - 8)^2$, 1 mark for $a = \frac{1}{2}$; b) 1 mark for $22.5\,\mathrm{cm}$; c) 1 mark for $v(4) = 32$; 1 mark for the quotient $d^2 - 12d + 16$; 1 mark for $d = 6 \pm 2\sqrt{5}$; d) 1 mark for the interval $[6 - 2\sqrt{5}, 4]$; 1 mark for approximately $59$ hours; e) 1 mark for the justification.

### Oral question 1

:::premisli
How does the multiplicity of a zero affect the shape of the graph of a polynomial at that zero, and why?
---
If $c$ is a zero of multiplicity $k$, we can write the polynomial as $p(x) = (x - c)^k s(x)$, where $s(c) \ne 0$. Near $c$, $s$ has a constant sign, so the sign of $p$ changes exactly when the sign of $(x - c)^k$ changes. For an odd multiplicity $k$ the sign changes and the graph crosses the $x$-axis. For an even multiplicity $k$ the sign stays and the graph only touches the $x$-axis. For multiplicity $3$ or more the graph also flattens out at the zero.
:::

### Oral question 2

:::premisli
How do we find out from the degree and the leading coefficient of a polynomial where the arms of its graph go?
---
For very large $|x|$ the leading term dominates the others, so $p(x) \approx a_n x^n$. The sign of the leading coefficient $a_n$ tells us where the right arm goes: for $a_n > 0$ to $+\infty$, for $a_n < 0$ to $-\infty$. For an even degree $n$ the left arm goes in the same direction as the right one. For an odd degree $n$ the left arm goes in the opposite direction.
:::

### Oral question 3

:::premisli
Explain the procedure for solving a polynomial inequality using the example $(x - 1)^2(x + 2) > 0$.
---
First we determine the zeros and their multiplicities: $1$ is a zero of multiplicity $2$, and $-2$ is a zero of multiplicity $1$. The leading coefficient is positive, so the polynomial is positive for $x > 1$. At the zero $1$ of even multiplicity the sign does not change, so the polynomial is also positive on $(-2, 1)$; at the zero $-2$ of odd multiplicity it changes, so for $x < -2$ it is negative. Because the inequality is strict, we do not include the zeros, and the solution is $(-2, 1) \cup (1, \infty)$.
:::

## Drugače: Na sliki

Imagine the $x$-axis as the surface of the sea and the graph as the path of a dolphin. At a zero of odd multiplicity the dolphin passes through the surface: it leaps out of the water into the air or dives from the air into the water. At a zero of even multiplicity it only touches the surface with its back and stays on the same side.

For the polynomial from Example 1 all this is gathered in the picture. At the top, the sign of the polynomial is written between the zeros; at the bottom, the multiplicity is written at each zero:

:::risba graf
opis: The graph of the polynomial p(x) = (x + 2)(x − 1)²(x − 3). The zeros are −2 (multiplicity 1), 1 (multiplicity 2) and 3 (multiplicity 1). To the left of −2 the graph is above the x-axis, between −2 and 1 below it, at 1 it only touches the axis, between 1 and 3 it is below it again, and to the right of 3 above it. It crosses the y-axis at −6.
x: -3 .. 4
y: -20 .. 20 | 10
f: (x+2)*(x-1)^2*(x-3)
črta: -2; -20 -> -2; 20 | črtkano siva
črta: 1; -20 -> 1; 20 | črtkano siva
črta: 3; -20 -> 3; 20 | črtkano siva
točka: -2; 0
točka: 1; 0
točka: 3; 0
napis: -2,65; 12 | + | sredina | debelo
napis: -0,5; 12 | − | sredina | debelo
napis: 2; 12 | − | sredina | debelo
napis: 3,75; 12 | + | sredina | debelo
napis: -2; -17 | mult. 1 | levo
napis: 1; -17 | mult. 2 | desno
napis: 3; -17 | mult. 1 | desno
:::

At the zero $1$ the sign does not change, because the multiplicity $2$ is even.

You can remember the shape of the arms with a sketch. A polynomial of even degree with positive $a_n$ has arms like the letter U (both up), with a negative one like an upside-down U. A polynomial of odd degree with positive $a_n$ goes like a climbing path from bottom left to top right, with a negative one the other way round.

## Drugače: Bolj natančno

**Why the leading term dominates.** For $x \ne 0$ we take out the leading term as a common factor:

$$p(x) = a_n x^n \left(1 + \dfrac{a_{n-1}}{a_n x} + \dots + \dfrac{a_0}{a_n x^n}\right)$$

Every fraction in the bracket has a power of $x$ in the denominator, so it tends to $0$ as $|x|$ grows. The bracket tends to $1$ and $p(x)$ behaves like $a_n x^n$.

**Why it matters whether the multiplicity of a zero is even or odd.** If $c$ is a zero of multiplicity $k$, then $p(x) = (x - c)^k s(x)$, where $s(c) \ne 0$. Near $c$ the polynomial $s$ has no zeros, so everywhere there it has the same sign as $s(c)$. The sign of $p$ therefore changes exactly when the sign of $(x - c)^k$ changes, and that happens for odd $k$.

**Factors without zeros.** The factor $x^2 + 1$ is always positive, so it never changes the sign and does not bring the graph to the axis. The polynomial $(x - 2)(x^2 + 1)$ has degree $3$, but only one real zero.

**Two more facts.** A polynomial of odd degree always has at least one real zero, since its arms are on opposite sides of the $x$-axis. The graph of a polynomial of degree $n$ has at most $n - 1$ “turning points” (local extrema); you will prove this when you learn derivatives.

## Preveri se

? Which statement about a zero of multiplicity $2$ is correct?
- The graph crosses the $x$-axis there, because it is a zero.
~ It crosses it only at a zero of odd multiplicity. The factor $(x - c)^2$ is positive on both sides of $c$.
+ The graph touches the $x$-axis there, the sign of the polynomial stays the same.
- The polynomial has two different zeros there that are very close together.
~ There is only one zero; multiplicity $2$ tells you that the factor $(x - c)$ appears twice in the factorised form.
> At a zero of even multiplicity the graph touches the axis and turns back, the sign does not change.

? (no calculator) What is $p(0)$ for $p(x) = -2(x - 1)^3(x + 4)^2$?
= 32 | 0
~ -32 | $(0 - 1)^3 = -1$, not $1$: an odd power of a negative number is negative.
~ 8 | You left out the square: $(0 + 4)^2 = 16$, not $4$.
~ -8 | There are two mistakes at once here: you took $(-1)^3$ as $1$, and $4^2$ as $4$.
> $p(0) = -2 \cdot (-1)^3 \cdot 4^2 = -2 \cdot (-1) \cdot 16 = 32$.

? Jana determined the signs of the polynomial $p(x) = (x + 1)(x - 2)^2$: for $x < -1$ negative, between $-1$ and $2$ positive, for $x > 2$ negative. Where did she go wrong?
- For $x < -1$: the polynomial is positive there.
~ The test point $x = -2$ gives $(-1) \cdot 16 = -16$, so Jana was right here.
- At the zero $-1$: the sign should not change there.
~ The zero $-1$ has multiplicity $1$, which is odd, so the sign really does change there.
+ For $x > 2$: the zero $2$ has multiplicity $2$, so the sign stays positive.
> Jana simply alternated the signs. The zero $2$ has even multiplicity, so the graph only touches the axis. Check: $p(3) = 4 \cdot 1 = 4 > 0$.

? Compare the left arms of the graphs of $p(x) = x^3 + 1000$ and $q(x) = -x^4 + x$. What is true as $x \to -\infty$?
+ Both go to $-\infty$.
- $p$ goes to $+\infty$ because of the large constant term, $q$ goes to $-\infty$.
~ The constant term does not decide for large $|x|$: already at $x = -100$ we have $x^3 = -1\,000\,000$.
- $p$ goes to $-\infty$, and $q$ goes to $+\infty$, because it has an even degree.
~ An even degree only tells you that the arms are on the same side. The sign determines which side: $-x^4$ goes to $-\infty$ on both sides.
- Both go to $+\infty$.
~ For $p$ the leading term $x^3$ has odd degree, so the left arm is on the opposite side from the right one, that is, at the bottom.
> For $p$ the leading term is $x^3$ (odd, positive): left $-\infty$. For $q$ it is $-x^4$ (even, negative): both arms to $-\infty$.

? The temperature in $^\circ\mathrm{C}$ $t$ hours after 18:00 is described by the model $T(t) = -0.1\,(t - 1)^2(t - 6)$, $0 \le t \le 7$. When was the temperature below freezing point?
- Between $t = 1$ and $t = 6$.
~ This is what you get if you simply alternate the signs. The zero $1$ has even multiplicity, so the sign does not change there: $T(3) = 1.2\,^\circ\mathrm{C}$.
- Before $t = 1$ and after $t = 6$.
~ At 18:00 $T(0) = 0.6\,^\circ\mathrm{C}$, so above freezing point. Here too the sign was wrongly changed at the zero of even multiplicity.
- Only at $t = 1$ and $t = 6$.
~ At those times the temperature is exactly $0\,^\circ\mathrm{C}$. Below freezing point means $T < 0$.
+ Only after $t = 6$, that is, after midnight.
> For $t > 6$ we have $(t - 6) > 0$ and $(t - 1)^2 > 0$, with $-0.1$ in front of them, so $T < 0$; e.g. $T(7) = -3.6\,^\circ\mathrm{C}$. At the zero $1$ of even multiplicity the sign does not change, so before $t = 6$ the temperature is not below freezing point.

? (Higher Level) We know nothing about the zeros, we only have measurements at different times. What is the smallest number of measurements we need to determine uniquely a model with a polynomial of degree four?
= 5 | 0
~ 4 | A polynomial of degree four has five coefficients, from $a_4$ to $a_0$; each measurement gives only one equation.
> There are $4 + 1 = 5$ unknown coefficients, so we need five equations, that is, five measurements.

<<RACUN
enako: x^3-4*x^2+4*x | x*(x-2)^2
neenacba: x^3-4*x^2+4*x<=0 | x | (-oo, 0] U {2}
vrednost: -(2^3)+3*2+2 | 0
enako: -x^3+3*x+2 | -(x-2)*(x+1)^2
vrednost: -(0^3)+3*0+2 | 2
neenacba: -x^3+3*x+2>0 | x | (-oo, -1) U (-1, 2)
resi: a*2*(2-8)^2=36 | a | 1/2
vrednost: 1/2*5*(5-8)^2 | 22.5
vrednost: 1/2*4*(4-8)^2 | 32
enako: d*(d-8)^2-64 | (d-4)*(d^2-12*d+16)
resi: d^2-12*d+16=0 | d | 6-2*sqrt(5), 6+2*sqrt(5)
vrednost: 6-2*sqrt(5) | 1.5279
vrednost: 2*sqrt(5)-2 | 2.4721
vrednost: (2*sqrt(5)-2)*24 | 59.33
resi: a+b+c=25, 8*a+4*b+2*c=32, 27*a+9*b+3*c=27 | a, b, c | a=1, b=-12, c=36
enako: t^3-12*t^2+36*t | t*(t-6)^2
vrednost: 4*(4-6)^2 | 16
>>

:::simboli
T | air temperature | | ^\circ C | model from the puzzle
t | time (in the puzzle after 18:00, in Example 4 after the tablet is taken) | | h
p | polynomial | |
x | independent variable | |
a | coefficient in front of the brackets (leading coefficient) | |
x_1, x_2 | zeros of the polynomial | p(x_1) = 0 |
k_1, k_2, k_3 | multiplicities of the zeros | | | exponents of the factors in the factorised form
n | degree of the polynomial | n = k_1 + k_2 + \dots |
a_n | leading coefficient | |
c | zero of the polynomial | p(c) = 0 |
k | multiplicity of the zero $c$ | | | exponent of the factor $(x - c)^k$
v | deviation of the level from its usual height | | cm
d | time since the start of measuring | | day
C | concentration of the drug in the blood | C(t) = t\,(t - 6)^2 | mg/l | model from Example 4, $0 \le t \le 6$
a_3, a_2, a_1, a_0 | coefficients of the model | | | we determine them from measurements
t_i, C_i | time and concentration at measurement $i$ | | |
:::
