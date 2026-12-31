---
izvirnik: 1abafc67d224
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests rational inequalities only at the Higher Level.*

Solve $\frac{1}{x} < 1$. It looks easy: you multiply by $x$ and get $1 < x$. Now substitute $x = -2$. We have $\frac{1}{-2} = -0.5$, which is less than $1$. So the number $-2$ solves the inequality, although it is not greater than $1$. A calculation that looked correct has lost a whole heap of solutions.

Where did it go wrong? The answer is the main idea of this topic. You will also need it for sound: when an ambulance with its siren on drives towards you, you hear a higher tone than the siren emits. The ratio of the frequencies is a fraction with the speed of the vehicle in the denominator. The question “When do I hear a tone at least a semitone higher?” is a rational inequality. With the wrong multiplication you also get speeds at which the formula means nothing.

## Razlaga

Let us take the same inequality $\frac{1}{x} < 1$ and solve it to the end. Only then do we extract the procedure from it.

**1. Where the trap was.** When we multiply by a positive number the inequality sign stays, when we multiply by a negative one it reverses. We do not know the sign of $x$, so we **must not multiply** by it. Instead we move everything to one side, so that the other is $0$:

$$\frac{1}{x} - 1 < 0$$

Then we write the left-hand side as a single fraction:

$$\frac{1 - x}{x} < 0$$

Now we are asking only about the **sign** of the fraction.

**2. Sign table.** A fraction can change sign only where the numerator or the denominator is equal to $0$. The zero of the numerator, $x = 1$, is a **zero** of the fraction. The zero of the denominator, $x = 0$, is a **pole**: the fraction is not defined there. These two numbers divide the real line into three intervals. On each of them the sign is constant, so one test number is enough.

| interval | $1 - x$ | $x$ | $\frac{1 - x}{x}$ |
|---|---|---|---|
| $(-\infty, 0)$ | $+$ | $-$ | $-$ |
| $(0, 1)$ | $+$ | $+$ | $+$ |
| $(1, \infty)$ | $-$ | $+$ | $-$ |

We are looking for negative values: $x \in (-\infty, 0) \cup (1, \infty)$. At $x = 1$ the fraction is $0$, which is not less than $0$; at $x = 0$ it does not exist at all. The naive multiplication lost all the negative numbers.

**3. The same on a graph.** The inequality $f(x) < 0$ for $f(x) = \frac{1 - x}{x}$ asks where the graph lies below the $x$-axis.

:::risba graf
opis: Graph of the function f(x) = (1 − x)/x. The vertical asymptote is the y-axis (pole 0), the horizontal asymptote is y = −1. The graph crosses the x-axis at x = 1. To the left of 0 the whole graph is below the x-axis (minus sign), between 0 and 1 above it (plus sign), to the right of 1 below it again (minus sign).
x: -4 .. 4
y: -6 .. 4
f: (1-x)/x | modra | -4 .. -0,25
f: (1-x)/x | modra | 0,25 .. 4
črta: -4; -1 -> 4; -1 | črtkano siva
točka: 1; 0 | 1 | nad
napis: -2; 2 | − | sredina | debelo
napis: 0,6; 3,5 | + | desno | debelo
napis: 2,5; 2 | − | sredina | debelo
:::

The graph crosses the $x$-axis at the zero, and at the pole it jumps from one side of the axis to the other. So the sign table is just a record of what the graph of the rational function shows.

**4. General procedure.** An inequality with the unknown in a denominator is called a **rational inequality**. We bring each one to the form

$$\frac{p(x)}{q(x)} > 0$$

(or with $<$, $\ge$, $\le$), where $p$ and $q$ are polynomials. Steps:

1. Move all the terms to one side, so that $0$ remains on the other. Do not multiply by an expression of unknown sign.
2. Write the left-hand side as a single fraction.
3. Factorise the numerator and the denominator and cancel the common factors. The points where the denominator was $0$ before cancelling do not belong to the solution. Find the zeros (from the numerator) and the poles (from the denominator).
4. Fill in the sign table: the rows are intervals, the columns are factors, the last column is the fraction.
5. Choose the intervals with the right sign and decide about the endpoints.

When there are several factors, write the sign of the whole numerator in one column and the sign of the whole denominator in another. That way the table stays clear, whatever the number of intervals.

**5. Endpoints.** For $<$ and $>$ all the endpoints are open. For $\le$ and $\ge$ you include the zeros, since the fraction there is $0$. You **never** include the poles: the fraction does not exist there.

:::premisli
For $\frac{x - 2}{x + 1} \ge 0$, $-1$ is a pole and $2$ is a zero. Write the solution as a union of intervals before you look. At which endpoint do you use a square bracket?
---
The fraction is positive to the left of $-1$ and to the right of $2$ (check: $x = -2$ gives $4$, $x = 0$ gives $-2$, $x = 3$ gives $\frac{1}{4}$). You include the zero $2$: the fraction there is $0$ and $0 \ge 0$ is true. You do not include the pole $-1$, because the denominator becomes $0$ there. The solution is $(-\infty, -1) \cup [2, \infty)$.
:::

**6. Double zeros and poles of even order.** From the graph of a polynomial you know that at a zero of even multiplicity the graph only touches the axis and the sign stays the same. The same holds for a pole of even order: both branches go in the same direction. So the signs in the table do not alternate automatically. Consider each factor separately: $(x - 2)^2$ is non-negative everywhere.

:::premisli
For $\frac{(x - 2)^2}{x + 3} > 0$ a classmate simply writes $+$, $-$, $+$ alternately over the intervals from the right. Which two intervals does he get wrong, and what is the correct solution?
---
The factor $(x - 2)^2$ does not change sign at $x = 2$. The fraction is positive for all $x > -3$ except at $x = 2$, where it is $0$. The solution is $(-3, 2) \cup (2, \infty)$. Writing alternately from the right would wrongly exclude the interval $(-3, 2)$ and wrongly take $(-\infty, -3)$.
:::

In the simulation below (“Sign of a rational function”) set $a = 1$, the zero $2$, the pole $-1$ and the order of the pole $1$. The graph is above the axis to the left of $-1$ and to the right of $2$. Then switch the order of the pole to $2$. Notice that at the pole the graph stays on the same side of the axis: the sign no longer changes there.

## Rešeni primeri

### Example 1 (easier): the right-hand side is not $0$

Solve the inequality $\frac{x + 5}{x - 1} \ge 2$.

**Podatki:** $\frac{x + 5}{x - 1} \ge 2$, $x \in \mathbb{R}$
**Iščemo:** all $x$ that satisfy the inequality

:::formula
Form $\dfrac{p(x)}{q(x)} \ge 0$; we include the zeros, we exclude the poles.
:::

**Rešitev:**

1. We move everything to one side: $\frac{x + 5}{x - 1} - 2 \ge 0$. We do not multiply by $x - 1$, because we do not know its sign.
2. A single fraction: $\frac{x + 5 - 2(x - 1)}{x - 1} = \frac{7 - x}{x - 1} \ge 0$.
3. Zero $x = 7$, pole $x = 1$.
4. Sign table (above the line the sign of the numerator, below it the sign of the denominator, after the equals sign the sign of the fraction):

| interval | $\frac{7 - x}{x - 1}$ |
|---|---|
| $(-\infty, 1)$ | $\frac{+}{-} = -$ |
| $(1, 7)$ | $\frac{+}{+} = +$ |
| $(7, \infty)$ | $\frac{-}{+} = -$ |

5. The fraction is positive on $(1, 7)$. We include the zero $7$, because the sign is $\ge$; we exclude the pole $1$.
6. Check: at $x = 3$ we have $\frac{8}{2} = 4 \ge 2$. At $x = 0$ we have $\frac{5}{-1} = -5$, which is not $\ge 2$, although the “multiplied” inequality ($x + 5 \ge 2x - 2$, so $x \le 7$) would accept the number $0$.
7. Answer: $x \in (1, 7]$.

:::risba premica
opis: Number line from −1 to 9. The solution is the interval from 1 to 7. At 1 there is an empty dot (pole, not included), at 7 a filled dot (zero, included).
od: -1
do: 9
interval: 1 .. 7 | solution
točka: 1 | pole | prazna
točka: 7 | zero
:::

### Example 2: a double zero

Solve the inequality $\frac{x^2 - 4x + 4}{x^2 - 9} < 0$.

**Podatki:** $\frac{x^2 - 4x + 4}{x^2 - 9} < 0$
**Iščemo:** all $x$ that satisfy the inequality

:::formula
Factorised form: $x^2 - 4x + 4 = (x - 2)^2$ and $x^2 - 9 = (x - 3)(x + 3)$; a factor of even degree does not change sign.
:::

**Rešitev:**

1. The right-hand side is already $0$, and the left is a single fraction. We factorise: $\frac{(x - 2)^2}{(x - 3)(x + 3)} < 0$.
2. The zero $x = 2$ is double. The poles are $x = -3$ and $x = 3$.
3. Sign table (we treat the denominator as a whole):

| interval | $\frac{(x - 2)^2}{x^2 - 9}$ |
|---|---|
| $(-\infty, -3)$ | $\frac{+}{+} = +$ |
| $(-3, 2)$ | $\frac{+}{-} = -$ |
| $(2, 3)$ | $\frac{+}{-} = -$ |
| $(3, \infty)$ | $\frac{+}{+} = +$ |

4. At $x = 2$ the sign does not change, because the zero is double. The fraction there is $0$, which is not $< 0$, so we exclude $2$.
5. Answer: $x \in (-3, 2) \cup (2, 3)$.

### Example 3 (harder): a siren a semitone higher

The siren of an ambulance emits a tone with frequency $f_0$. You are standing by the road, and the vehicle is driving straight towards you at a constant speed $v$ (in $\mathrm{m/s}$). By the Doppler effect for a source approaching a listener at rest, you hear a frequency $f$ for which $\frac{f}{f_0} = \frac{340}{340 - v}$; $340\,\mathrm{m/s}$ is the speed of sound. The tone is approximately a semitone higher when the ratio of the frequencies is $\frac{17}{16}$. How fast must the vehicle drive for the tone you hear to be at least a semitone higher?

**Podatki:** $\frac{f}{f_0} = \frac{340}{340 - v}$; speed of sound $340\,\mathrm{m/s}$; condition $\frac{f}{f_0} \ge \frac{17}{16}$; $v \ge 0$
**Iščemo:** the speeds $v$ that satisfy the condition

:::formula
$\dfrac{340}{340 - v} \ge \dfrac{17}{16}$
:::

**Rešitev:**

1. To one side: $\frac{340}{340 - v} - \frac{17}{16} \ge 0$.
2. The common denominator is $16(340 - v)$. Numerator: $16 \cdot 340 - 17(340 - v) = 5440 - 5780 + 17v = 17v - 340$.
3. The inequality is $\frac{17v - 340}{16(340 - v)} \ge 0$. Zero $v = 20$, pole $v = 340$.
4. Sign table:

| interval | $\frac{17v - 340}{16(340 - v)}$ |
|---|---|
| $(-\infty, 20)$ | $\frac{-}{+} = -$ |
| $(20, 340)$ | $\frac{+}{+} = +$ |
| $(340, \infty)$ | $\frac{+}{-} = -$ |

5. The solution of the inequality is $[20, 340)$; all these numbers are positive, so the condition $v \ge 0$ changes nothing.
6. Conversion: $20\,\mathrm{m/s} = 20 \cdot 3.6\,\mathrm{km/h} = 72\,\mathrm{km/h}$.
7. Answer: the vehicle must drive at a speed of at least $20\,\mathrm{m/s}$ ($72\,\mathrm{km/h}$) and less than the speed of sound. Multiplying by $340 - v$ would give $v \ge 20$ and would also accept $v > 340$, where the ratio is negative and makes no sense.

### Example 4: your turn

Solve the inequality $\frac{x}{x + 2} > \frac{1}{x}$.

**Podatki:** $\frac{x}{x + 2} > \frac{1}{x}$
**Iščemo:** all $x$ that satisfy the inequality

:::formula
To one side, common denominator $x(x + 2)$, then a sign table; the inequality is strict.
:::

**Rešitev:**

1. To one side and a single fraction: $\frac{x}{x + 2} - \frac{1}{x} = \frac{x^2 - x - 2}{x(x + 2)} > 0$.
2. We factorise the numerator: $x^2 - x - 2 = (x - 2)(x + 1)$. The zeros are $-1$ and $2$, the poles $-2$ and $0$.
3. The signs of the numerator and the denominator by intervals:

| interval | $\frac{(x - 2)(x + 1)}{x(x + 2)}$ |
|---|---|
| $(-\infty, -2)$ | $\frac{+}{+}$ |
| $(-2, -1)$ | $\frac{+}{-}$ |
| $(-1, 0)$ | $\frac{-}{-}$ |
| $(0, 2)$ | $\frac{-}{+}$ |
| $(2, \infty)$ | $\frac{+}{+}$ |

4. Determine the sign of the fraction yourself and write down the solution.

:::premisli
Where is the fraction positive, and which endpoints do you take?
---
The fraction is positive where the numerator and the denominator have the same sign: on $(-\infty, -2)$, $(-1, 0)$ and $(2, \infty)$. The inequality is strict, so all the endpoints are open. Solution: $x \in (-\infty, -2) \cup (-1, 0) \cup (2, \infty)$.
:::

## Pogoste napake

- **Multiplying by the denominator.** From $\frac{1}{x} < 1$ you make $1 < x$. For negative $x$ the sign would have to reverse, so you lose all the negative solutions. Always move everything to one side and use a sign table.
- **The table before moving everything over.** For $\frac{x + 5}{x - 1} \ge 2$ you put the zero $-5$ and the pole $1$ into the table, as if the right-hand side were $0$. The table tells you where the fraction is greater than $0$, not than $2$. First subtract $2$ and get the new numerator $7 - x$.
- **A pole in the solution.** For $\ge$ you write $[1, 7]$, because “the inequality is not strict”. A non-strict sign includes only the zeros. A pole always stays open, because the fraction does not exist there.
- **Automatically alternating signs.** You write the signs over the intervals as $+, -, +, -$ without thinking. At a zero or pole of even order the sign does not change. Determine the sign separately for each factor.
- **A double zero in a strict inequality.** For $\frac{(x - 2)^2}{x^2 - 9} < 0$ you write $(-3, 3)$. At $x = 2$ the fraction is $0$, which is not $< 0$, so you exclude the point $2$.

## Povzetek

- We **do not multiply** an inequality by an expression of unknown sign.
- We move everything to one side, so that the other is $0$.
- We write the left-hand side as a single fraction $\frac{p(x)}{q(x)}$, factorise it and cancel the common factors.
- After cancelling, the zeros of the numerator are the **zeros**, and the zeros of the denominator are the **poles**. We always exclude the points where the denominator was $0$ before cancelling.
- The sign can change only at a zero or a pole, and even then only if its order is odd.
- On each interval one **test number** is enough.
- **Sign table**: the rows are intervals, the columns are the factors and the fraction.
- For $\le$, $\ge$ we include the zeros, for $<$, $>$ we do not.
- We never include the **poles**.
- The solutions of the inequality $f(x) > 0$ are those $x$ where the graph of the rational function is above the $x$-axis.

## Ponovitev

**Formule**
- form: $\dfrac{p(x)}{q(x)} > 0$ (or $<$, $\ge$, $\le$), right-hand side $0$ (learn by heart)
- the sign changes only at a zero or pole of odd order (learn by heart)
- $\le$, $\ge$: include the zeros; the poles never (learn by heart)

**Postopek**
1. Move everything to one side, so that the other is $0$.
2. Write the left-hand side as a single fraction, factorise the numerator and the denominator and cancel the common factors.
3. Find the zeros (numerator) and the poles (denominator).
4. Draw up a sign table by intervals; separately for each factor.
5. Choose the intervals with the required sign; include the zeros only for $\le$, $\ge$.

**Pazi na**
- Do not multiply by a denominator of unknown sign; use a sign table.
- For $\frac{x + 5}{x - 1} \ge 2$ first subtract $2$, only then draw up the table.
- A pole always stays open, even in a non-strict inequality.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 7 marks, Paper 1 (no calculator)

The functions $g(x) = \dfrac{x + 3}{x - 1}$ and $h(x) = x + 3$ are given.

a) Calculate the coordinates of the intersections of the graphs of the functions $g$ and $h$. (2 marks)
b) Solve the inequality $g(x) \ge h(x)$. (4 marks)
c) Write down all $x$ for which the graph of the function $g$ lies below the graph of the function $h$. (1 mark)

**Rešitev:**

1. a) For $x \ne 1$ we solve the equation $\dfrac{x + 3}{x - 1} = x + 3$. In an equation we may multiply by $x - 1 \ne 0$: $x + 3 = (x + 3)(x - 1)$.
2. a) We move everything to one side and take out the factor $x + 3$ (we do not divide by it, so as not to lose a solution): $(x + 3)(x - 1 - 1) = 0$, so $(x + 3)(x - 2) = 0$. The solutions are $x = -3$ and $x = 2$; $h(-3) = 0$, $h(2) = 5$. The intersections are $(-3, 0)$ and $(2, 5)$.
3. b) We move everything to one side: $\dfrac{x + 3}{x - 1} - (x + 3) \ge 0$. We do not multiply by $x - 1$, because we do not know its sign.
4. b) A single fraction: $\dfrac{x + 3 - (x + 3)(x - 1)}{x - 1} = \dfrac{(x + 3)(2 - x)}{x - 1} \ge 0$. The zeros are $-3$ and $2$, the pole is $1$.
5. b) Sign table:

| interval | $\frac{(x + 3)(2 - x)}{x - 1}$ |
|---|---|
| $(-\infty, -3)$ | $\frac{-}{-} = +$ |
| $(-3, 1)$ | $\frac{+}{-} = -$ |
| $(1, 2)$ | $\frac{+}{+} = +$ |
| $(2, \infty)$ | $\frac{-}{+} = -$ |

6. b) The fraction is positive on $(-\infty, -3)$ and $(1, 2)$. We include the zeros $-3$ and $2$, because the sign is $\ge$; we exclude the pole $1$. Solution: $x \in (-\infty, -3] \cup (1, 2]$.
7. c) The graph of $g$ lies below the graph of $h$ where $g(x) < h(x)$, that is, where the fraction from step 4 is negative. At $-3$ and $2$ the values are equal, at $1$ the function $g$ is not defined, so all the endpoints are open: $x \in (-3, 1) \cup (2, \infty)$.
8. Answer: a) $(-3, 0)$ and $(2, 5)$; b) $x \in (-\infty, -3] \cup (1, 2]$; c) $x \in (-3, 1) \cup (2, \infty)$.

**Točkovanje:** a) 1 mark for the equation $(x + 3)(x - 2) = 0$ with both solutions, 1 mark for both intersections; b) 1 mark for writing it as a single fraction $\dfrac{(x + 3)(2 - x)}{x - 1} \ge 0$, 1 mark for the zeros and the pole, 1 mark for the correct signs on the intervals, 1 mark for the solution with the correct endpoints; c) 1 mark for $(-3, 1) \cup (2, \infty)$.

### Question 2 (Higher Level): structured question, 10 marks, Paper 2 (calculator allowed)

The concentration of a medicine in the blood $t$ hours after it is taken is $c(t) = \dfrac{30t}{t^2 + 9}$ (in $\mathrm{mg/L}$), $t \ge 0$.

a) Calculate the concentration of the medicine $1$ hour and $6$ hours after it is taken. (2 marks)
b) Write down the equation of the horizontal asymptote of the graph of the function $c$ and explain what it says about the concentration. (2 marks)
c) The medicine is effective when the concentration is at least $2.5\,\mathrm{mg/L}$. By solving an inequality determine from when until when the medicine is effective, and for how long. Round the times to the nearest minute. (4 marks)
d) By solving the inequality $c(t) \le 5$ justify that the concentration never exceeds $5\,\mathrm{mg/L}$, and write down when it is equal to $5\,\mathrm{mg/L}$. (2 marks)

**Rešitev:**

1. a) $c(1) = \dfrac{30}{1 + 9} = 3$ and $c(6) = \dfrac{180}{36 + 9} = 4$. The concentrations are $3\,\mathrm{mg/L}$ and $4\,\mathrm{mg/L}$.
2. b) The numerator has degree $1$, the denominator degree $2$, so the horizontal asymptote is $c = 0$ (the $t$-axis). After a long time the concentration approaches $0$: the medicine is eliminated from the blood.
3. c) We solve $\dfrac{30t}{t^2 + 9} \ge 2.5$. To one side and a single fraction: $\dfrac{30t - 2.5(t^2 + 9)}{t^2 + 9} = \dfrac{-2.5(t^2 - 12t + 9)}{t^2 + 9} \ge 0$.
4. c) The denominator $t^2 + 9$ is always positive (there are no poles), so the sign of the fraction is the same as the sign of the numerator. We divide by $-2.5$ and reverse the sign: $t^2 - 12t + 9 \le 0$.
5. c) Zeros: $t_{1{,}2} = \dfrac{12 \pm \sqrt{144 - 36}}{2} = 6 \pm 3\sqrt{3}$, so $t_1 \approx 0.8038$ and $t_2 \approx 11.1962$. The parabola opens upwards, so the expression is non-positive between the zeros: $t \in [6 - 3\sqrt{3}, 6 + 3\sqrt{3}]$.
6. c) Conversion to minutes: $0.8038 \cdot 60 \approx 48.2$ and $0.1962 \cdot 60 \approx 11.8$. The medicine is effective from approximately $48\,\mathrm{min}$ to approximately $11\,\mathrm{h}\ 12\,\mathrm{min}$ after it is taken.
7. c) Duration: $t_2 - t_1 = 6\sqrt{3} \approx 10.3923\,\mathrm{h}$ and $0.3923 \cdot 60 \approx 23.5$, so approximately $10\,\mathrm{h}\ 24\,\mathrm{min}$.
8. d) $c(t) - 5 = \dfrac{30t - 5(t^2 + 9)}{t^2 + 9} = \dfrac{-5(t - 3)^2}{t^2 + 9}$.
9. d) The numerator is a square multiplied by $-5$, so it is not positive; the denominator is positive. So $c(t) - 5 \le 0$, that is, $c(t) \le 5$ for every $t \ge 0$. The zero $t = 3$ is double, so the sign stays the same there; equality holds only at $t = 3$, check $c(3) = \frac{90}{18} = 5$.
10. Answer: a) $3\,\mathrm{mg/L}$ and $4\,\mathrm{mg/L}$; b) $c = 0$, the medicine is eliminated over time; c) the medicine is effective from $48\,\mathrm{min}$ to $11\,\mathrm{h}\ 12\,\mathrm{min}$ after it is taken, approximately $10\,\mathrm{h}\ 24\,\mathrm{min}$; d) the concentration never exceeds $5\,\mathrm{mg/L}$; it is equal to $5\,\mathrm{mg/L}$ exactly $3$ hours after it is taken.

**Točkovanje:** a) 1 mark for $c(1) = 3\,\mathrm{mg/L}$, 1 mark for $c(6) = 4\,\mathrm{mg/L}$; b) 1 mark for the asymptote $c = 0$, 1 mark for its meaning; c) 1 mark for the inequality $t^2 - 12t + 9 \le 0$ with the justification that the denominator is positive, 1 mark for the zeros $6 \pm 3\sqrt{3}$, 1 mark for the interval from $48\,\mathrm{min}$ to $11\,\mathrm{h}\ 12\,\mathrm{min}$, 1 mark for the duration $10\,\mathrm{h}\ 24\,\mathrm{min}$; d) 1 mark for writing $c(t) - 5 = \dfrac{-5(t - 3)^2}{t^2 + 9}$, 1 mark for the conclusion $c(t) \le 5$ and the time $3\,\mathrm{h}$.

### Oral question 1

:::premisli
(Higher Level) Describe the procedure for solving a rational inequality and explain why we must not multiply it by the denominator.
---
The denominator contains the unknown, so we do not know its sign; if we multiplied by a negative expression, the inequality sign would reverse, and we could lose or add solutions. So we move all the terms to one side, so that the other is $0$, and write the left-hand side as a single fraction $\frac{p(x)}{q(x)}$. We factorise the numerator and the denominator and find the zeros and poles, which divide the real line into intervals. With a sign table we determine the sign of the fraction on each interval and choose the intervals with the right sign. In a non-strict inequality we include the zeros, but never the poles.
:::

### Oral question 2

:::premisli
(Higher Level) Justify why a rational function can change sign only at its zeros and poles, and explain when it does not change sign at such a point.
---
The polynomials in the numerator and the denominator are continuous functions, so they can change sign only where they are equal to $0$. So between two neighbouring zeros or poles the sign of the fraction is constant, and we determine it with one test number. If $c$ is a zero or pole of order $m$, the fraction contains the factor $(x - c)^m$, while the other factors do not change sign at $c$; if $m$ is odd, this factor changes sign at $c$, so the fraction changes sign too. If the order is even, the factor $(x - c)^m$ is positive on both sides of the point $c$, so the sign of the fraction stays the same.
:::

### Oral question 3

:::premisli
(Higher Level) Give an example of a rational inequality with one zero and one pole and explain which endpoints belong to the solution.
---
An example is $\frac{x + 2}{x - 1} \ge 0$ with the zero $-2$ and the pole $1$. The fraction is positive to the left of $-2$ and to the right of $1$, and negative between them. We include the zero $-2$, because the fraction there is $0$ and the inequality is not strict. We do not include the pole $1$, because the denominator there is $0$ and the fraction does not exist, so the solution is $(-\infty, -2] \cup (1, \infty)$.
:::

## Drugače: Z analogijo

Imagine a long corridor with a light and several switches along the wall. You walk from left to right. Every linear factor is a switch: when you pass its zero (or pole), the switch flips and the sign reverses. The factor $(x - 2)^2$ is like a double switch that you press twice in a row: the light stays as it was.

The sign of the fraction is the state of the light: it is decided by how many factors are negative at the moment. For an odd number the fraction is negative, for an even number positive. A pole is a place where part of the corridor floor is missing: you flip the switch beside it, but you cannot stand on it. That is why a pole is never in the solution.

## Drugače: Bolj natančno

Why is the sign constant on an interval? The polynomial $p$ is continuous: its graph is an unbroken curve. If it changed sign between two neighbouring zeros, it would have to cross the $x$-axis somewhere in between as well, so it would have one more zero. The same holds for $q$. So the fraction $\frac{p}{q}$ changes sign only at the zeros of $p$ or $q$.

We may multiply by an expression that we **know** is positive. For $q(x) \ne 0$ we have $q(x)^2 > 0$, so
$\frac{p(x)}{q(x)} > 0$ is equivalent to $p(x) \cdot q(x) > 0$. In this way a rational inequality turns into a polynomial one, which you solve with the graph of a polynomial. For $\ge$ we have $p(x) \cdot q(x) \ge 0$ and at the same time $q(x) \ne 0$: the second condition excludes the poles.

For Example 1 this gives $(7 - x)(x - 1) \ge 0$ and $x \ne 1$. The parabola with zeros $1$ and $7$ opens downwards and is non-negative on $[1, 7]$; without the pole, $(1, 7]$ remains.

## Preveri se

? (no calculator) How many integers solve the inequality $\frac{x + 3}{x - 2} \le 0$?
= 5 | 0
~ 6 | You included the pole $2$. The denominator there is $0$, so the fraction does not exist.
~ 4 | You left out the zero $-3$. With $\le$ the fraction is allowed to be $0$.
> Zero $-3$, pole $2$; the fraction is non-positive on $[-3, 2)$. Integers: $-3$, $-2$, $-1$, $0$, $1$.

? For the inequality $\frac{x - 4}{x + 1} \ge 0$, $x = -1$ is a pole. What does this mean for the solution?
- $-1$ is in the solution, because the inequality is not strict.
~ A non-strict sign includes only the zeros of the numerator, where the fraction is $0$. At a pole the fraction does not exist at all.
+ $-1$ is not in the solution, because the denominator there is $0$ and the fraction does not exist.
- $-1$ is a zero of the fraction, because its value there is $0$.
~ The numerator gives the zeros ($x = 4$). At $x = -1$ it is the denominator that is $0$, not the fraction.
> A pole is a zero of the denominator. The solution is $(-\infty, -1) \cup [4, \infty)$: the zero $4$ is included, the pole $-1$ is not.

? The picture shows the graph of $f(x) = \dfrac{(x - 1)^2}{4(x + 2)}$. The solution of the inequality $f(x) \ge 0$ is $(-2, \infty)$. What happens to the solution if you replace $\ge$ with $>$?
:::risba graf
opis: Graph of the function f(x) = (x − 1)²/(4(x + 2)). The vertical asymptote is at x = −2. To the left of −2 the graph is below the x-axis. To the right of −2 it is above the axis; at x = 1 it only touches the x-axis (f(1) = 0) and then stays above it again.
x: -6 .. 4
y: -8 .. 4
f: (x-1)^2/(4*(x+2)) | modra | -6 .. -2,4
f: (x-1)^2/(4*(x+2)) | modra | -1,5 .. 4
črta: -2; -8 -> -2; 4 | črtkano siva
točka: 1; 0 | 1 | pod
:::
- Nothing changes.
~ At $x = 1$ the graph only touches the axis, $f(1) = 0$. Because $0 > 0$ is not true, the point $1$ drops out.
+ Only $x = 1$ drops out; the solution is $(-2, 1) \cup (1, \infty)$.
- Both $x = 1$ and $x = -2$ drop out.
~ $-2$ was never in the solution, because it is a pole. Only the zero drops out.
- The solution becomes $(1, \infty)$.
~ A zero of even multiplicity does not change the sign: between $-2$ and $1$ the graph is above the axis too.
> The graph touches the axis at the double zero $1$ and stays above it. The strict inequality excludes only the point where $f(x) = 0$.

? The solution of the inequality $\frac{x + 6}{x} \ge 4$ is the interval $(0, b]$. What is $b$?
= 2 | 0
~ -6 | You took the zero of the original numerator $x + 6$. First subtract $4$, only then look for the zero.
~ 1.2 | You combined the numerator incorrectly: $x + 6 - 4x = 6 - 3x$, not $6 - 5x$.
> $\frac{x + 6}{x} - 4 = \frac{6 - 3x}{x} \ge 0$. Zero $2$ (included), pole $0$ (excluded), positive between them: $(0, 2]$.

? Put the steps for solving a rational inequality in order.
1. Move all the terms to one side, so that the other is $0$.
2. Write the left-hand side as a single fraction.
3. Factorise the numerator and the denominator, find the zeros and poles.
4. Fill in the sign table by intervals.
5. Choose the intervals with the right sign and decide about the endpoints.
> The table makes sense only when you compare a single fraction with $0$. You decide about the endpoints at the end: the zeros by the inequality sign, the poles never.

<<RACUN
vrednost: 1/(-2) | -0.5
enako: 1/x-1 | (1-x)/x
neenacba: 1/x<1 | x | (-oo, 0) U (1, oo)
neenacba: (x-2)/(x+1)>=0 | x | (-oo, -1) U [2, oo)
neenacba: (x-2)^2/(x+3)>0 | x | (-3, 2) U (2, oo)
enako: (x+5)/(x-1)-2 | (7-x)/(x-1)
neenacba: (x+5)/(x-1)>=2 | x | (1, 7]
enako: x^2-4*x+4 | (x-2)^2
neenacba: (x^2-4*x+4)/(x^2-9)<0 | x | (-3, 2) U (2, 3)
enako: 340/(340-v)-17/16 | (17*v-340)/(16*(340-v))
neenacba: 340/(340-v)>=17/16 | v | [20, 340)
vrednost: 20*3.6 | 72
enako: x/(x+2)-1/x | (x^2-x-2)/(x*(x+2))
neenacba: x/(x+2)>1/x | x | (-oo, -2) U (-1, 0) U (2, oo)
neenacba: (x-4)/(x+1)>=0 | x | (-oo, -1) U [4, oo)
neenacba: (x-1)^2/(4*(x+2))>0 | x | (-2, 1) U (1, oo)
neenacba: (x+3)/(x-2)<=0 | x | [-3, 2)
neenacba: (x+6)/x>=4 | x | (0, 2]
resi: (x+3)/(x-1)=x+3 | x | -3, 2
enako: (x+3)/(x-1)-(x+3) | (x+3)*(2-x)/(x-1)
neenacba: (x+3)/(x-1)>=x+3 | x | (-oo, -3] U (1, 2]
neenacba: (x+3)/(x-1)<x+3 | x | (-3, 1) U (2, oo)
vrednost: 30*1/(1^2+9) | 3
vrednost: 30*6/(6^2+9) | 4
limita: 30*t/(t^2+9) | t | oo | 0
enako: 30*t/(t^2+9)-2.5 | -2.5*(t^2-12*t+9)/(t^2+9)
neenacba: 30*t/(t^2+9)>=5/2 | t | [6-3*sqrt(3), 6+3*sqrt(3)]
vrednost: (6-3*sqrt(3))*60 | 48.2
vrednost: 6*sqrt(3) | 10.3923
enako: 30*t/(t^2+9)-5 | -5*(t-3)^2/(t^2+9)
neenacba: 30*t/(t^2+9)<=5 | t | (-oo, oo)
neenacba: (x+2)/(x-1)>=0 | x | (-oo, -2] U (1, oo)
>>

:::simboli
x | unknown | |
p | numerator, a polynomial | |
q | denominator, a polynomial | | | its zeros are the poles
f | rational function $f(x)$; in Example 3 the frequency heard | | | in Example 3: $f = f_0 \cdot \frac{340}{340 - v}$, unit Hz
f_0 | frequency of the siren | | Hz
v | speed of the vehicle | | m/s | towards the listener
:::
