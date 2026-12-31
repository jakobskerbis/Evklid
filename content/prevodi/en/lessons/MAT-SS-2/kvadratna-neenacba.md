---
izvirnik: a4bc6769e3d3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the map, a road over a mountain pass is almost a straight line, but its height profile is an arc. We place the origin at the top of the pass. Let $x$ be the horizontal distance from the top in kilometres: to the east $x$ is positive, to the west negative. The altitude of the road is about $h(x) = 1600 - 25x^2$ metres (the model holds for $-6 \le x \le 6$). The snow line is at $1200\,\text{m}$. On which part of the road do you need snow chains in winter?

A classmate calculates as if it were an equation: $1600 - 25x^2 > 1200$, so $25x^2 < 400$ and $x^2 < 16$. Then he “takes the square root” and gets $x < 4$. Every step seems correct. But according to this result, the point $x = -6$, six kilometres west of the pass, would also be above the snow line. There the road is at an altitude of $h(-6) = 700\,\text{m}$, far below the line. Where did it go wrong?

The question “where is a quantity greater or less than a given value” leads to a **quadratic inequality**. We will solve it **with a graph**: the parabola itself shows where the quadratic function is positive and where it is negative.

## Razlaga

**1. First we solve the pass.** We move all the terms to the left: $1600 - 25x^2 - 1200 > 0$, so $400 - 25x^2 > 0$. The question is now: where is the graph of the function $f(x) = 400 - 25x^2$ **above the $x$-axis**?

We get the zeros from the equation $400 - 25x^2 = 0$: $x^2 = 16$, so $x_1 = -4$ and $x_2 = 4$. The leading coefficient is $-25 < 0$, so the parabola opens downwards. Between the zeros it is above the axis, and to the left and right of them it is below it. The zeros divide the $x$-axis into three parts; in each of them we check one number:

| part of the axis | test |
|---|---|
| $x < -4$ | $f(-5) = -225 < 0$ |
| $-4 < x < 4$ | $f(0) = 400 > 0$ |
| $x > 4$ | $f(5) = -225 < 0$ |

The solution is $x \in (-4, 4)$: $8\,\text{km}$ of the road is above the snow line, four on each side of the top. The classmate forgot that $\sqrt{x^2} = |x|$. From $x^2 < 16$ it follows that $|x| < 4$, so $-4 < x < 4$, not just $x < 4$.

:::premisli
And what if the snow line were at $1700\,\text{m}$? Predict the solution before you calculate.
---
There is no solution. The highest point of the road is the top of the pass at $1600\,\text{m}$. The inequality $1600 - 25x^2 > 1700$ gives $-25x^2 - 100 > 0$; the parabola $-25x^2 - 100$ opens downwards with its peak at $-100$, so the whole graph is below the axis.
:::

**2. Definition.** A quadratic inequality is an inequality that can be rewritten in one of the forms

$$ax^2 + bx + c > 0, \quad ax^2 + bx + c \ge 0,$$

$$ax^2 + bx + c < 0, \quad ax^2 + bx + c \le 0,$$

where $a, b, c$ are real numbers and $a \ne 0$. The **solution** of the inequality is the set of all real numbers $x$ for which the inequality holds. We usually write it with intervals or with a union of intervals.

**3. The key idea.** Let $f(x) = ax^2 + bx + c$. The inequality $f(x) > 0$ asks where the graph of the function $f$ is **above the $x$-axis**, and the inequality $f(x) < 0$ asks where the graph is **below the $x$-axis**. For inequalities with $\ge$ and $\le$ we also add the points where the graph crosses or touches the $x$-axis, that is, the zeros.

**4. How to solve with a graph.**

1. Rewrite the inequality so that there is $0$ on the right-hand side: move all the terms to the left and put them in order.
2. Find the zeros of the function $f(x) = ax^2 + bx + c$ (the discriminant $D = b^2 - 4ac$ and the formula $x_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2a}$).
3. Sketch the parabola: mark the zeros on the $x$-axis and use the sign of $a$ to find out whether the parabola opens upwards ($a > 0$) or downwards ($a < 0$). The vertex and the exact shape are not needed.
4. Read from the sketch where the parabola is above or below the $x$-axis.
5. Write the solution with intervals. With a strict inequality sign ($>$, $<$) the zeros are **not** part of the solution (round bracket); with a non-strict one ($\ge$, $\le$) they **are** (square bracket).

**5. The case $a > 0$ and $D > 0$.** The parabola opens upwards and crosses the $x$-axis at the zeros $x_1 < x_2$. Between the zeros it is below the axis, and outside them it is above the axis:

| Inequality | Solution |
|---|---|
| $f(x) > 0$ | $(-\infty, x_1) \cup (x_2, \infty)$ |
| $f(x) \ge 0$ | $(-\infty, x_1] \cup [x_2, \infty)$ |
| $f(x) < 0$ | $(x_1, x_2)$ |
| $f(x) \le 0$ | $[x_1, x_2]$ |

**6. The case $D = 0$.** The parabola only touches the $x$-axis at one point (the vertex lies on the axis). For $a > 0$ the graph is above the axis everywhere else. For $f(x) = (x - 2)^2$ we get: $f(x) > 0$ for $x \in \mathbb{R} \setminus \{2\}$, $f(x) \ge 0$ for all $x \in \mathbb{R}$, $f(x) < 0$ has no solution ($\emptyset$), and $f(x) \le 0$ holds only for $x = 2$, so the solution is $\{2\}$.

**7. The case $D < 0$.** The parabola has no real zeros and does not reach the $x$-axis. When $a > 0$ the whole graph is above the axis, so $f(x) > 0$ (and $f(x) \ge 0$) is satisfied for all $x \in \mathbb{R}$, while the inequalities $f(x) < 0$ and $f(x) \le 0$ have no solution. When $a < 0$ it is exactly the other way round.

In the simulation below (“Quadratic inequality”), set $a = 1$, $b = -4$ and the sign “$< 0$”, then increase $c$ from $0$ to $6$. Watch the segment of the $x$-axis that marks the solution: at $c = 3$ it is the interval $(1, 3)$, as $c$ grows it shrinks, and at $c = 4$ (when $D = 0$) it disappears. With the sign “$\le 0$”, a single point remains at $c = 4$.

**8. When $a < 0$.** The parabola opens downwards, so it is above the axis **between** the zeros and below the axis outside them. But you can also first multiply the inequality by $-1$ and get a positive leading coefficient. When you do this, **reverse the inequality sign**: from $-x^2 + 4 > 0$ you get $x^2 - 4 < 0$.

:::premisli
Let $a > 0$ and $D > 0$. Can the solution of the inequality $f(x) > 0$ be a single unbounded interval, for example only $(x_2, \infty)$? Answer before you look.
---
It cannot. A parabola opening upwards has only its “bottom” between the zeros below the axis. Its arms rise to infinity on both sides, so it is above the axis to the left of $x_1$ and to the right of $x_2$, that is, on two separate pieces.
:::

## Rešeni primeri

### Example 1 (easier)

Solve the inequality $x^2 - x - 6 < 0$.

**Podatki:** the inequality $x^2 - x - 6 < 0$; coefficients $a = 1$, $b = -1$, $c = -6$
**Iščemo:** the set of all $x$ for which the inequality holds

:::formula
$D = b^2 - 4ac$, $\; x_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2a}$; when $a > 0$, $f(x) < 0$ between the zeros.
:::

**Rešitev:**

1. The right-hand side is already $0$. Discriminant: $D = (-1)^2 - 4 \cdot 1 \cdot (-6) = 1 + 24 = 25$.
2. Zeros: $x_{1{,}2} = \dfrac{1 \pm 5}{2}$, so $x_1 = -2$ and $x_2 = 3$.
3. Since $a = 1 > 0$, the parabola opens upwards. It is below the $x$-axis between the zeros.
4. The inequality sign is strict, so we do not include the zeros.
5. Test with a number from the interval, for example $x = 0$: $0 - 0 - 6 = -6 < 0$. True. For $x = 4$: $16 - 4 - 6 = 6$, which is not less than $0$, and $4$ is indeed not in the solution.
6. Answer: the solution of the inequality is the interval $(-2, 3)$.

### Example 2 (medium)

Solve the inequality $-2x^2 + 5x + 3 \ge 0$. How many integers satisfy the inequality?

**Podatki:** the inequality $-2x^2 + 5x + 3 \ge 0$; coefficients $a = -2$, $b = 5$, $c = 3$
**Iščemo:** the solution of the inequality and the number of integer solutions

:::formula
$D = b^2 - 4ac$, $\; x_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2a}$; when $a < 0$, $f(x) \ge 0$ between the zeros, including the zeros.
:::

**Rešitev:**

1. Discriminant: $D = 5^2 - 4 \cdot (-2) \cdot 3 = 25 + 24 = 49$.
2. Zeros: $x_{1{,}2} = \dfrac{-5 \pm 7}{2 \cdot (-2)} = \dfrac{-5 \pm 7}{-4}$. So $x_1 = \dfrac{2}{-4} = -\dfrac{1}{2}$ and $x_2 = \dfrac{-12}{-4} = 3$.
3. Since $a = -2 < 0$, the parabola opens downwards. It is above the $x$-axis between the zeros.
4. The inequality sign is non-strict, so the zeros belong to the solution: $x \in \left[-\dfrac{1}{2}, 3\right]$.
5. The integers in this interval are $0$, $1$, $2$ and $3$ (the number $-1$ is less than $-\dfrac{1}{2}$).
6. Test: for $x = 3$ we have $-18 + 15 + 3 = 0 \ge 0$, and for $x = -1$ we have $-2 - 5 + 3 = -4 < 0$, so $-1$ is indeed not a solution.
7. Answer: the solution is the interval $\left[-\dfrac{1}{2}, 3\right]$, which contains four integers: $0$, $1$, $2$ and $3$.

### Example 3 (harder): fuel consumption on the motorway

Before a long journey you want to know what speed is worth driving at. The fuel consumption of a car at a constant speed $v$ (in $\text{km/h}$) is about $p(v) = 0.001v^2 - 0.16v + 11$ litres per $100\,\text{km}$ (the model holds for $30 \le v \le 130$). At which speeds does the car use less than $5.5\,\text{L}$ per $100\,\text{km}$? Can it use less than $4.5\,\text{L}$?

**Podatki:** $p(v) = 0.001v^2 - 0.16v + 11$ ($p$ in $\text{L}/100\,\text{km}$, $v$ in $\text{km/h}$), model for $30 \le v \le 130$, limits $5.5\,\text{L}/100\,\text{km}$ and $4.5\,\text{L}/100\,\text{km}$
**Iščemo:** the speeds at which $p(v) < 5.5$, and whether $p(v) < 4.5$ has any solution

:::formula
Rewrite the inequality as $av^2 + bv + c < 0$; multiplying by a positive number does not reverse the inequality sign. $D = b^2 - 4ac$
:::

**Rešitev:**

1. The first inequality: $0.001v^2 - 0.16v + 11 < 5.5$. We move everything to the left: $0.001v^2 - 0.16v + 5.5 < 0$.
2. We multiply by $1000$ to get rid of the decimals; the number is positive, so the inequality sign stays: $v^2 - 160v + 5500 < 0$.
3. Discriminant: $D = 160^2 - 4 \cdot 5500 = 25600 - 22000 = 3600$, zeros $v_{1{,}2} = \dfrac{160 \pm 60}{2}$, so $v_1 = 50$ and $v_2 = 110$.
4. The parabola $v^2 - 160v + 5500$ opens upwards and is below the axis between the zeros: $v \in (50, 110)$. The interval lies within the range of the model.
5. Test for $v = 80$: $p(80) = 6.4 - 12.8 + 11 = 4.6 < 5.5$. True.
6. The second inequality: $0.001v^2 - 0.16v + 11 < 4.5$ gives $v^2 - 160v + 6500 < 0$ after the same steps. Your turn: calculate the discriminant and decide.

:::premisli
Does the inequality $v^2 - 160v + 6500 < 0$ have a solution?
---
It does not. $D = 25600 - 26000 = -400 < 0$, the parabola opens upwards and is entirely above the axis. Answer: the car uses less than $5.5\,\text{L}/100\,\text{km}$ at speeds between $50$ and $110\,\text{km/h}$, and it never gets below $4.5\,\text{L}$. The lowest consumption is $4.6\,\text{L}/100\,\text{km}$ at $80\,\text{km/h}$ (the vertex of the parabola).
:::

## Pogoste napake

- **Dividing by a negative number without reversing the inequality sign.** From $-x^2 + 9 > 0$ you do not get $x^2 - 9 > 0$. When multiplying or dividing by a negative number, the inequality sign is reversed: $x^2 - 9 < 0$, and the solution is $(-3, 3)$. If you are not sure, simply draw the parabola for the original function, opening downwards.
- **“Taking the square root” of an inequality.** From $x^2 > 9$ it is not true that $x > 3$. You forgot the negative numbers: $(-4)^2 = 16 > 9$ too. Correct: $x^2 - 9 > 0$, zeros $-3$ and $3$, solution $(-\infty, -3) \cup (3, \infty)$.
- **Dividing by $x$.** From $x^2 > 2x$ you must not get $x > 2$, since you do not know whether $x$ is positive, and you lose solutions. Correct: $x^2 - 2x > 0$, zeros $0$ and $2$, solution $(-\infty, 0) \cup (2, \infty)$. For example, $x = -1$: $1 > -2$ is true.
- **Choosing the wrong region.** Students often always write down the interval between the zeros. Whether the solution is between the zeros or outside them depends on the sign of $a$ and on the inequality sign. Draw a sketch and check with one number.
- **“$D < 0$ means that there is no solution.”** For a quadratic equation this is true (in the real numbers), but for an inequality it is not. The inequality $x^2 + x + 1 > 0$ has $D = -3$, yet it holds for **all** real $x$, because the parabola is above the axis all the time.

## Povzetek

- **Quadratic inequality**: $ax^2 + bx + c > 0$ (or $\ge$, $<$, $\le$), $a \ne 0$.
- The solution is a set of numbers, written with intervals.
- First move everything to the left so that there is $0$ on the right.

Find the **zeros** with the discriminant and the formula, then sketch the parabola:

$$D = b^2 - 4ac$$

$$x_{1{,}2} = \frac{-b \pm \sqrt{D}}{2a}$$

- $f(x) > 0$: graph above the $x$-axis; $f(x) < 0$: graph below the $x$-axis.

**For $a > 0$, $D > 0$:**

| Inequality | Solution |
|:-:|:-:|
| $f(x) < 0$ | $(x_1, x_2)$ |
| $f(x) > 0$ | $(-\infty, x_1) \cup (x_2, \infty)$ |

- **Strict** inequality sign ($<$, $>$): you exclude the zeros, bracket $(\;)$.
- **Non-strict** inequality sign ($\le$, $\ge$): you include the zeros, bracket $[\;]$.
- When $D < 0$, $ax^2 + bx + c$ has the sign of the coefficient $a$ for all $x$.
- When multiplying or dividing by a negative number, reverse the inequality sign.

## Ponovitev

**Formule**
- $D = b^2 - 4ac$, $\;x_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2a}$ (learn by heart)
- $a > 0$, $D > 0$: $f(x) < 0$ for $x \in (x_1, x_2)$ (learn by heart)
- $a > 0$, $D > 0$: $f(x) > 0$ outside $[x_1, x_2]$ (learn by heart)
- $D < 0$: $f(x)$ has the sign of $a$ for all $x$ (learn by heart)

**Postopek**
1. Move everything to the left so that there is $0$ on the right.
2. Find the zeros with $D$ and the formula.
3. Sketch the parabola according to the sign of $a$.
4. Read off where the graph is above or below the $x$-axis.
5. Write the solution with intervals: strict inequality sign $(\;)$, non-strict $[\;]$.
6. Check with one number.

**Pazi na**
- When dividing by a negative number, reverse the inequality sign.
- Do not take the square root of an inequality: $x^2 > 9$ also holds for $x < -3$.
- Whether the solution is between the zeros or outside them is decided by the sketch, not by habit.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Solve the inequality $2x^2 \ge x + 6$.

**Rešitev:**

1. We move everything to the left: $2x^2 - x - 6 \ge 0$.
2. $D = (-1)^2 - 4 \cdot 2 \cdot (-6) = 49$, $x_{1{,}2} = \dfrac{1 \pm 7}{4}$, so $x_1 = -\dfrac{3}{2}$ and $x_2 = 2$.
3. Since $a = 2 > 0$, the parabola opens upwards and is above the $x$-axis outside the zeros.
4. The inequality sign is non-strict, so the zeros belong to the solution.
5. Answer: $x \in \left(-\infty, -\dfrac{3}{2}\right] \cup [2, \infty)$.

**Točkovanje:** 1 mark for the zeros $-\frac{3}{2}$ and $2$, 1 mark for choosing the part of the axis outside the zeros, 1 mark for writing the solution correctly with the zeros included.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = x^2 - 2x + c$ is given, where $c$ is a real number.

a) Let $c = -3$. Solve the inequality $f(x) > 0$. (2 marks)
b) For which values of $c$ does the inequality $f(x) > 0$ hold for all real numbers $x$? Justify your answer. (2 marks)
c) Find $c$ such that the solution of the inequality $f(x) \le 0$ is a closed interval of length $6$. Write down this interval. (3 marks)

**Rešitev:**

1. a) $x^2 - 2x - 3 = (x + 1)(x - 3)$, the zeros are $-1$ and $3$.
2. a) The parabola opens upwards and is above the axis outside the zeros; the inequality sign is strict: $x \in (-\infty, -1) \cup (3, \infty)$.
3. b) The parabola opens upwards, so the whole graph is above the $x$-axis exactly when it has no real zeros, that is, when $D < 0$.
4. b) $D = 4 - 4c < 0$ gives $c > 1$. (When $c = 1$ we have $f(x) = (x - 1)^2$ and $f(1) = 0$, so $c = 1$ does not work.)
5. c) The solution of $f(x) \le 0$ is the interval between the zeros. The zeros are symmetric about the axis of the parabola $x = -\dfrac{-2}{2} = 1$.
6. c) The interval of length $6$ with centre $1$ is $[-2, 4]$, so the zeros are $-2$ and $4$.
7. c) By Vieta, $c = x_1 x_2 = (-2) \cdot 4 = -8$. Check: $x^2 - 2x - 8 = (x + 2)(x - 4)$.
8. Answer: a) $(-\infty, -1) \cup (3, \infty)$; b) $c > 1$; c) $c = -8$, interval $[-2, 4]$.

**Točkovanje:** a) 1 mark for the zeros, 1 mark for the solution; b) 1 mark for the condition $D < 0$ (graph above the axis), 1 mark for $c > 1$; c) 1 mark for the axis $x = 1$ (or the zeros $1 \pm 3$), 1 mark for the zeros $-2$ and $4$, 1 mark for $c = -8$ and the interval $[-2, 4]$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

The stopping distance of a car is the distance the car travels from the moment the driver notices an obstacle until it stops. It consists of the distance travelled during the reaction time, which is proportional to the speed $v$, and the braking distance, which is proportional to the square of the speed. On a dry road at a speed of $50\,\text{km/h}$, the reaction-time distance is $15\,\text{m}$ and the braking distance is $20\,\text{m}$.

a) Show that the stopping distance on a dry road at a speed $v$ (in $\text{km/h}$) is $d(v) = 0.3v + 0.008v^2$ metres. (2 marks)
b) A driver notices an obstacle $60\,\text{m}$ in front of the car. At which speeds does the car stop before the obstacle? Round the limiting speed to one decimal place. (3 marks)
c) On a wet road the braking distance is $1.5$ times as long, while the reaction-time distance is the same. Write down the model for the stopping distance $d_m(v)$ on a wet road and calculate at which speeds the car stops before an obstacle at a distance of $60\,\text{m}$. Round the limiting speed to one decimal place. (3 marks)
d) By what percentage is the limiting speed on a wet road lower than the limiting speed on a dry road? Round the result to a tenth of a per cent. (2 marks)

**Rešitev:**

1. a) The reaction-time distance is proportional to $v$: for each $\text{km/h}$ it is $\dfrac{15}{50} = 0.3\,\text{m}$, so $0.3v$.
2. a) The braking distance is proportional to $v^2$: the coefficient is $\dfrac{20}{50^2} = \dfrac{20}{2500} = 0.008$, so $0.008v^2$. Together $d(v) = 0.3v + 0.008v^2$.
3. b) We are looking for $v \ge 0$ for which $0.008v^2 + 0.3v < 60$. We multiply by $125$ (a positive number): $v^2 + 37.5v - 7500 < 0$.
4. b) $D = 37.5^2 + 4 \cdot 7500 = 31406.25$, $v_{1{,}2} = \dfrac{-37.5 \pm \sqrt{31406.25}}{2}$, so $v_1 \approx -107.359$ and $v_2 \approx 69.859$.
5. b) The parabola opens upwards and is below the axis between the zeros: $v_1 < v < v_2$.
6. b) The speed is not negative, so the car stops before the obstacle when $0 \le v < 69.859\,\text{km/h}$, that is, at speeds up to about $69.9\,\text{km/h}$.
7. c) The braking distance is $1.5 \cdot 0.008v^2 = 0.012v^2$, so $d_m(v) = 0.3v + 0.012v^2$.
8. c) The inequality $0.012v^2 + 0.3v < 60$, multiplied by $\dfrac{250}{3}$, gives $v^2 + 25v - 5000 < 0$; $D = 625 + 20000 = 20625$.
9. c) The positive zero is $v = \dfrac{-25 + \sqrt{20625}}{2} \approx 59.307$, so the car stops when $0 \le v < 59.3\,\text{km/h}$.
10. d) The difference between the limiting speeds is $69.859 - 59.307 = 10.552\,\text{km/h}$.
11. d) $\dfrac{10.552}{69.859} \approx 0.151$, so the limiting speed is lower by about $15.1\,\%$.
12. Answer: b) $0 \le v < 69.859\,\text{km/h}$ (up to about $69.9\,\text{km/h}$); c) $d_m(v) = 0.3v + 0.012v^2$ and $v < 59.3\,\text{km/h}$; d) by about $15.1\,\%$.

**Točkovanje:** a) 1 mark for the term $0.3v$, 1 mark for the term $0.008v^2$; b) 1 mark for the inequality $0.008v^2 + 0.3v - 60 < 0$, 1 mark for the zeros (values before rounding), 1 mark for the interval between the zeros, taking $v \ge 0$ into account; c) 1 mark for the model $d_m$, 1 mark for the inequality and the positive zero, 1 mark for $v < 59.3\,\text{km/h}$; d) 1 mark for the method (the difference divided by the speed on a dry road), 1 mark for $15.1\,\%$ ($15.2\,\%$, calculated with the rounded limits $69.9$ and $59.3$, is also accepted).

### Oral question 1

:::premisli
Describe how to solve a quadratic inequality with a graph, and explain when the zeros belong to the solution.
---
We first rewrite the inequality so that there is $0$ on the right-hand side and the quadratic expression $ax^2 + bx + c$ on the left. We find the zeros of this expression and sketch the parabola, which opens upwards when $a > 0$ and downwards when $a < 0$. From the sketch we read where the graph is above the $x$-axis (for $> 0$) or below it (for $< 0$). With a strict inequality sign we do not include the zeros; with a non-strict one we do. We write the solution as an interval or as a union of intervals.
:::

### Oral question 2

:::premisli
Justify why the quadratic expression $ax^2 + bx + c$ with a negative discriminant has the sign of the leading coefficient for all real numbers.
---
By completing the square we write $ax^2 + bx + c = a\left[\left(x + \frac{b}{2a}\right)^2 - \frac{D}{4a^2}\right]$. The first term in the square brackets is a square and so is not negative. When $D < 0$ the second term $-\frac{D}{4a^2}$ is positive, so the whole square bracket is positive for every $x$. The sign of the expression is therefore always the same as the sign of $a$, which means that the parabola does not reach the $x$-axis.
:::

### Oral question 3

:::premisli
Give an example of a quadratic inequality whose solution is a single real number, and explain why this is so.
---
An example is the inequality $(x - 2)^2 \le 0$. The square of a real number is never negative, so the inequality is satisfied only when $(x - 2)^2 = 0$. This is true only for $x = 2$, so the solution is the set $\{2\}$. On the graph, the parabola $y = (x - 2)^2$ only touches the $x$-axis at the vertex and is above the axis everywhere else.
:::

## Drugače: Z analogijo

Imagine that the $x$-axis is the surface of the water and the parabola is a mountain range or a valley. The question $f(x) > 0$ means: where is the landscape **above the surface**? And the question $f(x) < 0$: where is it **under water**?

A parabola opening upwards is like a valley. If it reaches below the surface, a lake forms, stretching from one zero to the other. So only the segment between the zeros is under water; everything to the left and right is dry. If you raise the valley so that its bottom just touches the surface ($D = 0$), nothing is under water; only one point, the bottom, is on the surface. If you raise it even higher ($D < 0$), the whole landscape is above the water.

A parabola opening downwards is like a hill. Only its top, between the zeros, sticks out above the surface, and the slopes to the left and right disappear under the water.

## Drugače: Korak za korakom s številkami

Solve $x^2 + 2x > 8$ and check the solution with a test.

1. **Make the right-hand side zero:** $x^2 + 2x - 8 > 0$.
2. **Coefficients:** $a = 1$, $b = 2$, $c = -8$.
3. **Discriminant:** $D = 2^2 - 4 \cdot 1 \cdot (-8) = 4 + 32 = 36$.
4. **Zeros:** $x_{1{,}2} = \dfrac{-2 \pm 6}{2}$, so $x_1 = -4$ and $x_2 = 2$.
5. **Sketch:** $a > 0$, the parabola opens upwards and is above the axis to the left of $-4$ and to the right of $2$.
6. **Brackets:** the inequality sign is strict, so we exclude the zeros.
7. **Rešitev:** $(-\infty, -4) \cup (2, \infty)$.

**Test with one number from each part:**

| $x$ | $x^2 + 2x$ | Is it $> 8$? |
|---|---|---|
| $-5$ | $25 - 10 = 15$ | yes |
| $0$ | $0$ | no |
| $3$ | $9 + 6 = 15$ | yes |

The zeros divide the $x$-axis into parts in which the expression has the same sign everywhere, so it is enough to check one number from each part.

## Drugače: Bolj natančno

Why is the sign of the quadratic expression the same on the whole interval between the zeros? If $f(x) = ax^2 + bx + c$ has the real zeros $x_1 < x_2$, we can factorise it:

$$ax^2 + bx + c = a(x - x_1)(x - x_2).$$

The sign of the product depends on the signs of the three factors. The factor $x - x_1$ is negative for $x < x_1$ and positive for $x > x_1$, and similarly for $x - x_2$. For $x < x_1$ both factors are negative and their product is positive; for $x_1 < x < x_2$ the product is negative; for $x > x_2$ it is positive again. We multiply by $a$: when $a > 0$ we get the signs $+, -, +$, and when $a < 0$ we get $-, +, -$. This is exactly the picture of the parabola. This way of reasoning is also called a sign table.

If $D < 0$, we use the vertex form:

$$ax^2 + bx + c = a\left[\left(x + \frac{b}{2a}\right)^2 - \frac{D}{4a^2}\right].$$

The expression in the square brackets is the sum of a non-negative square and the positive number $-\dfrac{D}{4a^2}$, so it is always positive. The sign of the whole expression is therefore always the same as the sign of $a$.

## Preveri se

? The height of the road above the snow line is $f(x)$, where $x$ is the distance from the top of the pass in km. What is the solution of the inequality $f(x) > 0$?
- the zeros of the function $f$
~ The zeros are the solutions of the equation $f(x) = 0$: there the road is exactly at the snow line. The inequality asks for all the points above it.
+ the set of all $x$ where the graph of $f$ is above the $x$-axis
- the vertex of the parabola
~ The vertex is only the highest point of the road. A whole stretch around it is above the line, not one point.
- the value $f(x)$ at the top of the pass
~ The solution of the inequality consists of values of $x$ (places on the road), not heights $f(x)$.
> The inequality $f(x) > 0$ asks for which $x$ the graph is above the $x$-axis; the solution is the set of such $x$, written with intervals.

? In what order do you solve $3x^2 > 2x + 1$ correctly?
- divide by $x$, then solve the linear inequality
~ You must not divide by $x$: you do not know whether it is positive, and you lose solutions (for example $x = -1$).
- calculate the zeros, then write down the interval between them
~ The interval between the zeros is not always the solution. It depends on the sign of $a$ and the inequality sign, so you need a sketch.
+ move everything to the left, calculate the zeros, sketch the parabola, write down the intervals
- take the square root of both sides, then move everything to the left
~ Taking the square root of an inequality is not allowed; you lose the negative solutions, like the classmate with the pass.
> First $3x^2 - 2x - 1 > 0$, zeros $-\dfrac{1}{3}$ and $1$, the parabola opens upwards, solution $\left(-\infty, -\dfrac{1}{3}\right) \cup (1, \infty)$.

? The solution of the inequality $x^2 - 4x + 3 < 0$ is $(1, 3)$. What happens to the solution if we move the parabola up by $2$, that is, if we solve $x^2 - 4x + 5 < 0$?
- it stays $(1, 3)$
~ The translation changes the zeros, so the solution changes too.
- the interval gets wider
~ When you raise a parabola that opens upwards, less of the graph is below the axis, not more.
+ there is no solution
- the solution is all real numbers
~ When $D < 0$ the expression has the sign of $a$ everywhere, so it is positive everywhere. All real numbers solve $x^2 - 4x + 5 > 0$, not $< 0$.
> The vertex was at $(2, -1)$, and after the translation it is at $(2, 1)$. $D = 16 - 20 = -4 < 0$, the parabola is entirely above the axis, so $x^2 - 4x + 5 < 0$ has no solution.

? The solution of the inequality $x^2 - 9 < 0$ is:
- $(-\infty, 3)$
~ You get this by “taking the square root” to give $x < 3$. You forgot the negative numbers: $(-5)^2 = 25$ is not less than $9$.
+ $(-3, 3)$
- $(-\infty, -3) \cup (3, \infty)$
~ This is the solution of $x^2 - 9 > 0$. When $a > 0$ the graph is below the axis between the zeros, not outside them.
- $(3, \infty)$
~ Here the graph is above the axis, for example $4^2 - 9 = 7 > 0$.
> The zeros are $-3$ and $3$. The parabola opens upwards and is below the axis between the zeros, so $(-3, 3)$.

? The solution of the inequality $-x^2 + 6x - 8 \ge 0$ is:
- $(-\infty, 2] \cup [4, \infty)$
~ This would be the case when $a > 0$. Here $a = -1 < 0$, the parabola opens downwards and is above the axis between the zeros. You make the same mistake if you multiply by $-1$ and do not reverse the inequality sign.
+ $[2, 4]$
- $(2, 4)$
~ The inequality sign $\ge$ is non-strict, so the zeros belong to the solution: $f(2) = 0 \ge 0$.
> The zeros are $2$ and $4$. The parabola opens downwards and is above the axis between the zeros; the inequality sign is non-strict, so we include the zeros.

? (no calculator) How many integers solve the inequality $x^2 - 2x - 8 < 0$?
= 5 | 0
~ 7 | You are also counting the zeros $-2$ and $4$. The inequality sign $<$ is strict: $f(-2) = 0$ is not less than $0$.
~ 6 | This is the length of the interval, $4 - (-2) = 6$, not the number of integers in it.
> The zeros are $-2$ and $4$ (factorisation $(x + 2)(x - 4)$). The parabola opens upwards and is below the axis between the zeros: $x \in (-2, 4)$. The integers in it are $-1$, $0$, $1$, $2$ and $3$, so there are $5$.

? (no calculator) The road over another pass has the height profile $h(x) = 1500 - 20x^2$ metres, where $x$ is the horizontal distance from the top in km (positive to the east, negative to the west). The snow line is at $1320\,\text{m}$. How many kilometres of the road are above the snow line?
= 6 km | 0
~ 3 | This is only half of the stretch, east of the top. From $x^2 < 9$ it follows that $-3 < x < 3$; the stretch reaches $3\,\text{km}$ on each side.
~ 9 | This is the limit for $x^2$. You get the length of the stretch from the zeros $\pm 3$, not from $9$.
> $1500 - 20x^2 > 1320$ gives $180 - 20x^2 > 0$, so $x^2 < 9$ and $x \in (-3, 3)$. The stretch is $3 - (-3) = 6\,\text{km}$ long.

:::simboli
a | leading coefficient (of $x^2$) | | | $a \ne 0$
b | linear coefficient (of $x$) | | |
c | constant term | | |
x | unknown | | |
f | quadratic function | f(x) = ax^2 + bx + c | |
D | discriminant | D = b^2 - 4ac | |
x_{1,2} | zeros of the quadratic function | x_{1{,}2} = \frac{-b \pm \sqrt{D}}{2a} | |
x_1, x_2 | the smaller and the larger zero | | | $x_1 < x_2$
v | speed of the car (the unknown in Example 3) | | km/h | consumption $p(v)$ in L per 100 km
p | fuel consumption at speed $v$ | p(v) = 0.001v^2 - 0.16v + 11 | | in litres per $100\,\mathrm{km}$
h | altitude of the road | h(x) = 1600 - 25x^2 | m | $x$ is the distance from the top of the pass in km
d | stopping distance on a dry road | d(v) = 0.3v + 0.008v^2 | m | in the Matura question; $v$ in km/h
d_m | stopping distance on a wet road | d_m(v) = 0.3v + 0.012v^2 | m | in the Matura question
v_1, v_2 | zeros of the quadratic expression in the speed $v$ | | km/h | in Example 3 and in the Matura question
:::

<<RACUN
resi: 2*x^2-x-6=0 | x | -3/2, 2
neenacba: 2*x^2>=x+6 | x | (-oo, -3/2] U [2, oo)
neenacba: x^2-2*x-3>0 | x | (-oo, -1) U (3, oo)
neenacba: 4-4*c<0 | c | (1, oo)
neenacba: x^2-2*x+1>0 | x | (-oo, 1) U (1, oo)
resi: (-2)^2-2*(-2)+c=0 | c | -8
neenacba: x^2-2*x-8<=0 | x | [-2, 4]
vrednost: 15/50 | 0.3
vrednost: 20/50^2 | 0.008
resi: 0.008*v^2+0.3*v=60 | v | -75/4-25*sqrt(201)/4, -75/4+25*sqrt(201)/4
vrednost: 37.5^2+4*7500 | 31406.25
vrednost: (-37.5+sqrt(31406.25))/2 | 69.859
vrednost: (-37.5-sqrt(31406.25))/2 | -107.359
resi: 0.012*v^2+0.3*v=60 | v | -25/2-25*sqrt(33)/2, -25/2+25*sqrt(33)/2
vrednost: (-25+sqrt(20625))/2 | 59.307
vrednost: (-37.5+sqrt(31406.25))/2-(-25+sqrt(20625))/2 | 10.552
vrednost: 1-((-25+sqrt(20625))/2)/((-37.5+sqrt(31406.25))/2) | 0.151
neenacba: (x-2)^2<=0 | x | {2}
>>
