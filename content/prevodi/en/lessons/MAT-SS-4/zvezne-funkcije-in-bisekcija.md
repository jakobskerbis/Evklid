---
izvirnik: 45a1a9234d62
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests the properties of continuous functions on a closed interval and bisection only at Higher Level.*

At a petrol station the counter runs from €$0$ to €$60$ while you fill up. Did it show exactly €$35$ at some instant? Of course: the fuel flows without interruption, so the counter cannot skip any amount.

A second story. You drive from home, at an altitude of $300\,\mathrm{m}$, to a ski resort at $1500\,\mathrm{m}$. Were you at exactly $1000\,\mathrm{m}$ at some point? Here too the answer is yes, although the road goes down and up along the way.

The two examples look quite different, but the idea is the same. A quantity that changes without jumps must reach every intermediate value on its way from the initial to the final value. One of the simplest methods for solving equations that you cannot solve with a formula rests on this thought. With it you will even calculate the hidden interest when buying in instalments.

## Razlaga

**1. A tempting but wrong idea.** Many people reason: “If the value is negative at the start and positive at the end, it was equal to $0$ somewhere in between.” Check this on a bank balance. In the morning it is $-30$ euros (an allowed overdraft). At noon wages of €$80$ arrive and the balance is $+50$ euros. It was negative, then positive, but never exactly €$0$.

:::risba graf
opis: Bank balance in euros against time in hours. From 0 to 12 hours the balance is −€30 all the time, at 12 hours it jumps to +€50 and stays there until 20 hours. The graph never reaches the value 0.
x: 0 .. 20 | 4 | time [h]
y: -40 .. 60 | 20 | balance [€]
črta: 0; -30 -> 12; -30 | modra debelo
črta: 12; 50 -> 20; 50 | modra debelo
krog: 12; -30 | 0,3 | modra
točka: 12; 50
napis: 6; -30 | −30 € | nad
napis: 16; 50 | +50 € | pod
:::

At $12$ hours the graph has a **jump**. The money does not flow into the account gradually but arrives all at once. So the idea “it was zero in between” is not wrong, it only lacks a condition: the function must not jump.

**2. The corrected statement.** A function $f$ is **continuous on a closed interval** $[a, b]$ if it is continuous at every point of this interval; you can draw its graph over $[a, b]$ without lifting your pencil. For such a function the **intermediate value theorem** holds, here in its version for zeros (**Bolzano's theorem**):

$$f(a) \cdot f(b) < 0 \;\Rightarrow\; f(c) = 0 \text{ for at least one } c \in (a, b)$$

The condition $f(a) \cdot f(b) < 0$ is short for “the values at the endpoints have different signs”. Note the words **at least**: there may also be more zeros.

:::premisli
At the endpoints of the interval $[-2, 2]$ the function $f(x) = x^2 - 1$ has the values $f(-2) = 3$ and $f(2) = 3$, so the same sign. Does this mean that it has no zero on $[-2, 2]$?
---
No. The zeros are $x = -1$ and $x = 1$. The graph dips below the axis and comes back. The theorem only tells us what holds for different signs; for equal signs it tells us nothing.
:::

**3. All the intermediate values.** Bolzano's theorem is a special case of the general intermediate value theorem. A continuous function on $[a, b]$ takes **every value between $f(a)$ and $f(b)$**. This is exactly the petrol pump example: a counter going from €$0$ to €$60$ shows every amount in between.

In the simulation below choose the function “jump”. On the interval $[0, 2]$ we have $f(0) = 0$ and $f(2) = 3$. Look for a point with the value $1.5$ on the graph. Notice that there is none: the left part ends just below $1$, and the right part starts at $2$.

**4. The largest and the smallest value.** A continuous function on a **closed** interval $[a, b]$ reaches its smallest value $m$ and its largest value $M$ there. So it takes all the values from $m$ to $M$ and none outside.

Both conditions, continuity and a closed interval, are necessary. The function $f(x) = x$ is continuous on the open interval $(0, 1)$, but it has no largest value: $0.9$; $0.99$; $0.999$ … are all reached, but $1$ is not. The function $f(x) = \frac{1}{x}$ is not continuous on $[-1, 1]$, because it is not defined at $0$; close to $0$ it grows without bound and has no largest value.

**5. Bisection.** You cannot solve the equation $x^3 + x - 3 = 0$ with a formula. But the intermediate value theorem (Bolzano's theorem) gives you a plan. We have $f(1) = -1 < 0$ and $f(2) = 7 > 0$, so there is a zero on $[1, 2]$. You halve the interval at its midpoint $c = \frac{a + b}{2}$ and calculate $f(c)$. If $f(c) = 0$, then $c$ is a zero and you are done. Otherwise you keep the half on which the sign changes. You repeat the procedure. This method is called **bisection** (halving).

After each step the interval is half as long. After $n$ steps its length is

$$d_n = \frac{b - a}{2^n}$$

You know the zero to a **precision** of $d_n$: you do not know exactly where it is, but you know that it is in an interval of this length.

:::premisli
You start with an interval of length $1$. How many steps of bisection do you need for the interval to be shorter than $0.001$?
---
$10$ steps. $2^{9} = 512$ is still too little ($\frac{1}{512} > 0.001$), but $2^{10} = 1024$ is enough. Every step halves the interval, so three decimal places cost approximately $10$ steps.
:::

**6. Technology.** Calculating values by hand is slow. There are two ways to help yourself.

- **A pocket calculator with a table of values:** you enter $f(x)$, the start, the end and the step. First you use the step $0.1$ to find where the sign changes, then the step $0.01$ on that section. Every new table gives one more decimal place. Many calculators also have a command for solving an equation.
- **A graph-drawing program:** you draw the graph and read off the point with the command for a zero or an intersection. You set the number of decimal places yourself.

A result to $k$ decimal places is reliable only when both endpoints of the final interval round to the same number. Other problems can also be turned into looking for a zero. A point on a curve, for example where $f(x) = 2$, is a zero of the function $f(x) - 2$. An intersection of the graphs of $f$ and $g$ is a zero of the difference $f - g$.

## Rešeni primeri

### Example 1: what we know without calculating the zeros

The function $f(x) = x^3 - 3x + 1$ is given on the interval $[0, 2]$. What can we say about it using the theorems on continuous functions?

**Podatki:** $f(x) = x^3 - 3x + 1$, interval $[0, 2]$
**Iščemo:** the number of zeros on $[0, 2]$ and which values the function certainly takes

:::formula
Intermediate value theorem (Bolzano's theorem): $f$ continuous on $[a, b]$ and $f(a) \cdot f(b) < 0$ ⇒ a zero on $(a, b)$. A continuous function on $[a, b]$ reaches its smallest and its largest value.
:::

**Rešitev:**

1. A polynomial is a continuous function on all real numbers, so also on $[0, 2]$.
2. Values: $f(0) = 1$, $f(1) = 1 - 3 + 1 = -1$, $f(2) = 8 - 6 + 1 = 3$.
3. The sign changes on $[0, 1]$, so there is at least one zero there. The same holds on $[1, 2]$.
4. A polynomial of degree three has at most $3$ zeros, and on $[0, 2]$ this one has at least $2$.
5. The function reaches a smallest value $m \le -1$ and a largest value $M \ge 3$. It takes all the values from $-1$ to $3$, for example also $2$.
6. Answer: on $[0, 2]$, $f$ has at least two zeros (one on $(0, 1)$, the other on $(1, 2)$) and takes every value between $-1$ and $3$.

:::risba graf
opis: Graph of the function f(x) = x³ − 3x + 1 on the interval from 0 to 2. At the point 0 the value is 1, at the point 1 it is −1, at the point 2 it is 3. The graph crosses the x-axis once between 0 and 1 and once between 1 and 2.
x: -0,5 .. 2,5 | 0,5
y: -2 .. 4 | 1
f: x^3 - 3*x + 1 | modra | 0 .. 2
točka: 0; 1 | (0, 1) | desno
točka: 1; -1 | (1, −1) | pod
točka: 2; 3 | (2, 3) | levo
:::

### Example 2: bisection with a table

Use bisection to find the zero of the function $f(x) = x^3 + x - 3$ on the interval $[1, 2]$ to one decimal place.

**Podatki:** $f(x) = x^3 + x - 3$, initial interval $[1, 2]$, precision one decimal place
**Iščemo:** an approximation of the zero

:::formula
Midpoint of the interval: $c = \dfrac{a + b}{2}$. Keep the half where the values at the endpoints have different signs.
:::

**Rešitev:**

1. We check the condition: $f(1) = -1 < 0$, $f(2) = 7 > 0$. The function is continuous, the zero is on $[1, 2]$.
2. We calculate step by step. Since $f(a) < 0$ and $f(b) > 0$, we replace $b$ when $f(c) > 0$, and $a$ when $f(c) < 0$. For each step the interval $[a, b]$, the midpoint $c$ and $f(c)$ are written down:

- step 1: $[1, 2]$, $c = 1.5$, $f(c) = 1.875 > 0$
- step 2: $[1, 1.5]$, $c = 1.25$, $f(c) \approx 0.203 > 0$
- step 3: $[1, 1.25]$, $c = 1.125$, $f(c) \approx -0.451 < 0$
- step 4: $[1.125, 1.25]$, $c = 1.1875$, $f(c) \approx -0.138 < 0$
- step 5: $[1.1875, 1.25]$, $c = 1.21875$, $f(c) \approx 0.029 > 0$

3. After the fifth step the interval $[1.1875, 1.21875]$ remains, of length $\frac{1}{32} = 0.03125$.
4. Both endpoints round to $1.2$ to one decimal place. After the fourth step the interval was $[1.1875, 1.25]$ and this was not yet true: $1.25$ would give $1.3$.
5. Answer: the zero is $x \approx 1.2$.

### Example 3: hidden interest when buying in instalments

A laptop costs €$1000$. The shop offers payment in three annual instalments of €$370$, the first one after one year. What is the annual interest rate $p$, to a tenth of a per cent?

**Podatki:** debt €$1000$, $3$ instalments of €$370$ at the end of each year, compound interest
**Iščemo:** the interest rate $p$ (to $0.1$ %)

:::formula
After each year the debt is multiplied by $r = 1 + \dfrac{p}{100}$ and reduced by the instalment. After the third instalment the debt is $0$:
$((1000r - 370)r - 370)r - 370 = 0$
:::

**Rešitev:**

1. We expand the left-hand side: $1000r^3 - 370r^2 - 370r - 370 = 0$. We divide by $10$ and get $f(r) = 100r^3 - 37r^2 - 37r - 37 = 0$.
2. This third-degree equation has no nice solution. We search between $0$ % and $10$ %: $f(1) = -11 < 0$ and $f(1.1) \approx 10.63 > 0$.
3. Four steps of bisection: $f(1.05) = -0.88 < 0$, $f(1.075) \approx 4.70 > 0$, $f(1.0625) \approx 1.86 > 0$, $f(1.05625) \approx 0.48 > 0$. What remains is $[1.05, 1.05625]$, so $p$ is between $5$ % and $5.625$ %.
4. We continue with a table on the calculator from $1.05$ with the step $0.001$: $f(1.054) \approx -0.011 < 0$ and $f(1.055) \approx 0.21 > 0$.
5. For a tenth of a per cent we check the rounding limits $p = 5.35$ % and $p = 5.45$ %: $f(1.0535) \approx -0.12 < 0$ and $f(1.0545) \approx 0.098 > 0$. The zero is on $(1.0535, 1.0545)$.
6. Check with $r = 1.054$: the debts year by year are €$684$, approximately €$350.94$ and almost €$0$.
7. Answer: the hidden annual interest rate is approximately $5.4$ %. In instalments you pay €$1110$ instead of €$1000$.

### Example 4: your turn – a point on a curve with a table

On the curve $y = x^3 - 3x + 1$ find the point with $y = 2$ whose $x$ is on the interval $[1, 2]$. Give the x-coordinate to two decimal places.

**Podatki:** curve $y = x^3 - 3x + 1$, y-coordinate $y = 2$, interval $[1, 2]$, precision two decimal places
**Iščemo:** the point $T(x, 2)$

:::formula
The point with $y = 2$ is a zero of the function $g(x) = x^3 - 3x + 1 - 2 = x^3 - 3x - 1$.
:::

**Rešitev:**

1. Table with step $0.1$: $g(1.8) = -0.568 < 0$, $g(1.9) = 0.159 > 0$. The zero is on $[1.8, 1.9]$.
2. Table with step $0.01$: $g(1.87) \approx -0.071 < 0$, $g(1.88) \approx 0.005 > 0$.
3. To two decimal places this may be $1.87$ or $1.88$. Decide yourself: calculate $g(1.875)$ and write down the point.

:::premisli
What is $g(1.875)$ and which is the required point?
---
$g(1.875) \approx -0.033 < 0$, so the zero is on $(1.875, 1.88)$ and rounds to $1.88$. The point is $T(1.88, 2)$.
:::

## Pogoste napake

- **“Different signs, so there is a zero” without continuity.** Anyone who reasons like this for $f(x) = \frac{1}{x}$ on $[-1, 1]$ is looking for a zero that does not exist: the function is not defined at $0$ and jumps. First check that the function is continuous on $[a, b]$.
- **“Exactly one zero”.** The theorem guarantees **at least** one zero. The function from Example 1 has $f(-2) = -1$ and $f(2) = 3$, but three zeros on $[-2, 2]$. You find the number of zeros only with more values or a graph.
- **“Equal signs, so there is no zero”.** $x^2 - 1$ has the value $3$ at both endpoints of $[-2, 2]$ and still has two zeros. You cannot conclude anything from equal signs.
- **The wrong half in bisection.** Some people keep the half where $f(c) > 0$, regardless of the other endpoint. Keep the half where the **endpoints** have different signs; otherwise you move away from the zero.
- **Stopping too early.** An interval of length $0.0625$ does not yet mean one correct decimal place (Example 2 after the fourth step). You stop when both endpoints round to the same number.

## Povzetek

- $f$ is **continuous** on $[a, b]$ if it is continuous at every point; the graph has no jumps or holes.
- A continuous function on $[a, b]$ reaches its smallest and its largest value and takes all the values in between.
- **Intermediate value theorem (Bolzano's theorem):** if $f$ is continuous on $[a, b]$ and $f(a) \cdot f(b) < 0$, it has at least one zero on $(a, b)$.
- With equal signs or without continuity the theorem tells us nothing.

**Bisection:**

$$c = \frac{a + b}{2}$$

- Keep the half with different signs.
- After $n$ steps the length is $\frac{b - a}{2^n}$.
- **With technology:** a table of values with a smaller and smaller step, or the command for a zero or an intersection in a graphing program.
- A point on a curve or an intersection = a zero of the difference.

## Ponovitev

*(Higher Level)*

**Formule**
- $f$ continuous on $[a, b]$ and $f(a) \cdot f(b) < 0$ $\Rightarrow$ at least one zero on $(a, b)$ (learn by heart)
- continuous on $[a, b]$: reaches its smallest and its largest value (learn by heart)
- $c = \frac{a + b}{2}$ (learn by heart)
- length after $n$ steps: $\frac{b - a}{2^n}$ (learn by heart)

**Postopek**
1. Turn an intersection or a point on a curve into a zero of the difference, e.g. $f(x) - 2$.
2. Check that $f$ is continuous on $[a, b]$.
3. Calculate $f(a)$ and $f(b)$ and check that they have different signs.
4. Calculate $c = \frac{a + b}{2}$ and $f(c)$. If $f(c) = 0$, then $c$ is a zero and you are done.
5. Keep the half whose endpoints have different signs.
6. Repeat until both endpoints round to the same number.

**Pazi na**
- Without continuity the theorem does not hold: $\frac{1}{x}$ has no zero on $[-1, 1]$.
- The theorem guarantees at least one zero, not exactly one; equal signs tell us nothing.
- Keep the half with different signs at the endpoints, not the one with $f(c) > 0$.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = x^3 - 4x + 1$ is given.

a) Justify that the equation $x^3 - 4x + 1 = 0$ has exactly three real solutions, and for each write down the interval between consecutive integers on which it lies. (3 marks)
b) With two steps of bisection, starting on the interval $[0, 1]$, narrow the interval on which one of the zeros lies. (2 marks)
c) Justify that $f$ reaches a smallest value $m$ on the interval $[0, 2]$, and show that $m \le -2$. (2 marks)

**Rešitev:**

1. a) $f$ is a polynomial, so it is continuous on all real numbers. Values: $f(-3) = -27 + 12 + 1 = -14$, $f(-2) = -8 + 8 + 1 = 1$, $f(0) = 1$, $f(1) = 1 - 4 + 1 = -2$, $f(2) = 8 - 8 + 1 = 1$.
2. a) The sign changes on the intervals $[-3, -2]$, $[0, 1]$ and $[1, 2]$, so by the intermediate value theorem $f$ has at least one zero on each of them.
3. a) A polynomial of degree three has at most $3$ zeros, so the equation has exactly three solutions, one on each of these intervals.
4. b) First step: $c_1 = 0.5$ and $f(0.5) = 0.125 - 2 + 1 = -0.875 < 0$. Since $f(0) > 0$, we keep $[0, 0.5]$.
5. b) Second step: $c_2 = 0.25$ and $f(0.25) = \frac{1}{64} - 1 + 1 = \frac{1}{64} > 0$. Since $f(0.5) < 0$, we keep $[0.25, 0.5]$.
6. c) $f$ is continuous on the closed interval $[0, 2]$, so it reaches a smallest value $m$ there. Since $1 \in [0, 2]$, $m \le f(1) = -2$.
7. Answer: a) the solutions lie on $(-3, -2)$, $(0, 1)$ and $(1, 2)$; b) the zero is on $[0.25, 0.5]$; c) a smallest value exists and $m \le -2$.

**Točkovanje:** a) 1 mark for the values with three changes of sign, 1 mark for using the intermediate value theorem (Bolzano's theorem) and mentioning continuity, 1 mark for the conclusion “exactly three” (a polynomial of degree three has at most three zeros); b) 1 mark for the first step (interval $[0, 0.5]$) and 1 mark for the second step (interval $[0.25, 0.5]$); c) 1 mark for the justification with continuity on a closed interval and 1 mark for $m \le f(1) = -2$.

### Question 2 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

The curves $y = 2^x$ and $y = 3 - x^2$ are given.

a) Show that $x = 1$ is the x-coordinate of one of the intersections of the curves, and write down the function $h$ whose zeros are the x-coordinates of all the intersections. (2 marks)
b) Justify that the curves have an intersection with x-coordinate on the interval $[-2, -1]$. (2 marks)
c) Carry out three steps of bisection on the interval $[-2, -1]$. Round the values of the function to three decimal places. (3 marks)
d) Use a calculator (for example a table of values) to find the x-coordinate of this intersection, rounded to two decimal places. Justify the rounding with values of the function $h$. (2 marks)
e) What is the smallest number of steps of bisection, starting on $[-2, -1]$, needed for the interval to be shorter than $0.005$? (1 mark)

**Rešitev:**

1. a) At $x = 1$ we have $2^1 = 2$ and $3 - 1^2 = 2$, so $T(1, 2)$ is an intersection. The x-coordinates of the intersections are the solutions of the equation $2^x = 3 - x^2$, that is, the zeros of the function $h(x) = 2^x + x^2 - 3$.
2. b) $h$ is a sum of continuous functions, so it is continuous. $h(-2) = 0.25 + 4 - 3 = 1.25 > 0$ and $h(-1) = 0.5 + 1 - 3 = -1.5 < 0$, so by the intermediate value theorem $h$ has at least one zero on $(-2, -1)$.
3. c) Since $h(a) > 0$ and $h(b) < 0$, we replace $b$ when $h(c) < 0$, and $a$ when $h(c) > 0$. For each step the interval $[a, b]$, the midpoint $c$ and $h(c)$ are written down:

- step 1: $[-2, -1]$, $c = -1.5$, $h(c) \approx -0.396 < 0$
- step 2: $[-2, -1.5]$, $c = -1.75$, $h(c) \approx 0.360 > 0$
- step 3: $[-1.75, -1.5]$, $c = -1.625$, $h(c) \approx -0.035 < 0$

4. c) After the third step the interval $[-1.75, -1.625]$ remains.
5. d) Table with step $0.1$: $h(-1.7) \approx 0.198 > 0$ and $h(-1.6) \approx -0.110 < 0$. Table with step $0.01$: $h(-1.64) \approx 0.0105 > 0$ and $h(-1.63) \approx -0.0200 < 0$, so the zero is on $(-1.64, -1.63)$.
6. d) Rounding limit: $h(-1.635) \approx -0.0048 < 0$, so the zero is on $(-1.64, -1.635)$ and rounds to $-1.64$.
7. e) After $n$ steps the length is $\frac{1}{2^n}$. We need $2^n > 200$: $2^7 = 128$ is too little, $2^8 = 256$ is enough, so $8$ steps.
8. Answer: a) $h(x) = 2^x + x^2 - 3$; b) $h(-2) > 0$ and $h(-1) < 0$, so there is a zero on $(-2, -1)$; c) after three steps of bisection the x-coordinate is on $[-1.75, -1.625]$; d) the x-coordinate of the intersection on $[-2, -1]$ is $x \approx -1.64$; e) for a length below $0.005$, $8$ steps are needed.

**Točkovanje:** a) 1 mark for checking the intersection $T(1, 2)$ and 1 mark for $h(x) = 2^x + x^2 - 3$ (or $3 - x^2 - 2^x$); b) 1 mark for the values $h(-2)$ and $h(-1)$ with different signs and 1 mark for the justification with continuity and the intermediate value theorem (Bolzano's theorem); c) 1 mark for each of the three correctly performed steps (midpoint, sign, new interval); d) 1 mark for the interval $(-1.64, -1.63)$ with values of $h$ of different signs and 1 mark for checking the limit $-1.635$ (or another correct justification of the rounding) and the result $x \approx -1.64$; e) 1 mark for $8$ steps.

### Oral question 1

:::premisli
(Higher Level) State the intermediate value theorem for a zero of a continuous function (Bolzano's theorem) and explain why both conditions of the theorem are necessary.
---
If a function $f$ is continuous on a closed interval $[a, b]$ and $f(a) \cdot f(b) < 0$, then $f$ has at least one zero on the open interval $(a, b)$. Without continuity the theorem does not hold, because a function can jump from a negative value to a positive one and never reach zero, like the function that on $[-1, 1]$ equals $-1$ for $x < 0$ and $1$ for $x \ge 0$. Without the condition of different signs the conclusion does not hold either: $f(x) = x^2 + 1$ is continuous on $[-1, 1]$, has equal signs at the endpoints and has no zero, while the function $x^2$ has a zero on the same interval with equal signs, so in this case the theorem tells us nothing. The theorem guarantees at least one zero, not exactly one.
:::

### Oral question 2

:::premisli
(Higher Level) What holds for the values of a continuous function on a closed interval? Give an example that shows that the interval has to be closed.
---
A continuous function on a closed interval $[a, b]$ reaches its smallest value $m$ and its largest value $M$ there. It also takes every value between $m$ and $M$, in particular every value between $f(a)$ and $f(b)$. On an open interval a continuous function does not necessarily reach a smallest or a largest value: the function $f(x) = x$ is continuous on $(0, 1)$ but has no largest value, because it does not reach the value $1$.
:::

### Oral question 3

:::premisli
(Higher Level) Describe the bisection method for finding a zero and explain how precisely we know the zero after $n$ steps.
---
We start with an interval $[a, b]$ on which $f$ is continuous and has values of different signs at the endpoints. We calculate the midpoint $c = \frac{a + b}{2}$ and the value $f(c)$. If $f(c) = 0$, then $c$ is the required zero, otherwise we keep the half on which the endpoints have values of different signs. Every step halves the interval, so after $n$ steps its length is $\frac{b - a}{2^n}$ and we know the zero to this precision. When both endpoints round to the same number, the zero is determined to that many decimal places.
:::

## Drugače: Kot zgodba

Maja is playing a game from a television show: she has to guess the price of a bicycle. She knows only that the price is a whole number of euros, higher than €$200$ and at most €$264$. Maja asks: “Is it more expensive than €$232$?” “Yes.” The price is now between €$233$ and €$264$. She asks the next question in the middle again: “Is it more expensive than €$248$?” “No.” Only €$233$ to €$248$ remain.

Every answer halves the list of possible prices. At the start there are $64$ possibilities, after six questions one is left, because $\frac{64}{2^6} = 1$. Anyone guessing price by price would need up to $64$ questions.

Bisection is exactly this. The list of prices is the interval, the answer “yes” or “no” is the sign of $f(c)$, and the right price is the zero. With functions the game works only if the zero cannot be “skipped”, and this is guaranteed by continuity.

## Drugače: Korak za korakom s številkami

Bisection for $f(x) = x^3 - 2x - 5$ on $[2, 3]$:

1. Endpoints: $f(2) = -1 < 0$, $f(3) = 16 > 0$. The function is a polynomial, so it is continuous; the zero is on $[2, 3]$.
2. Midpoint $2.5$: $f(2.5) = 5.625 > 0$. The sign changes between $2$ and $2.5$: new interval $[2, 2.5]$.
3. Midpoint $2.25$: $f(2.25) \approx 1.89 > 0$. New interval $[2, 2.25]$.
4. Midpoint $2.125$: $f(2.125) \approx 0.35 > 0$. New interval $[2, 2.125]$, of length $0.125$.
5. This is not yet enough for one decimal place: $2$ and $2.125$ round to $2.0$ and $2.1$. Continue until the endpoints agree.

## Preveri se

? The function $f$ is continuous on $[1, 4]$, $f(1) = -2$ and $f(4) = 5$. Which statement certainly holds?
- $f$ has exactly one zero on $(1, 4)$.
~ The theorem guarantees at least one zero; the graph may cross the axis three times or more.
+ $f$ takes the value $3$ on $[1, 4]$.
- The largest value of $f$ on $[1, 4]$ is $5$.
~ The largest value is at least $5$, but it may be larger: the graph may rise above $5$ in between.
- $f$ is increasing on $[1, 4]$.
~ Continuity says nothing about increasing; the graph may also decrease in between.
> A continuous function takes every value between $f(1) = -2$ and $f(4) = 5$, so also $3$.

? The graph shows a function $f$ on $[0, 4]$ with $f(0) = -3$ and $f(4) = 4$. What happens if you use bisection on $[0, 4]$?
:::risba graf
opis: Graph of a function on the interval from 0 to 4. From x = 0 to just before x = 2 it is a line from (0, −3) to (2, −1), with an empty circle at height −1 at x = 2. At x = 2 there is a full point at height 2, and from there the line rises to (4, 4). The graph never crosses the x-axis.
x: 0 .. 4 | 1
y: -4 .. 5 | 1
f: x - 3 | modra | 0 .. 2
f: x | modra | 2 .. 4
krog: 2; -1 | 0,08 | modra
točka: 2; 2 | (2, 2) | levo
točka: 0; -3 | (0, −3) | desno
točka: 4; 4 | (4, 4) | levo
:::
- Bisection finds the zero $x = 2$.
~ $f(2) = 2$, not $0$. The intervals do shrink towards $2$, but there is a jump there, not a zero.
- Bisection cannot start, because $f(2) > 0$.
~ The first step is quite ordinary: $f(2) > 0$ means that you keep $[0, 2]$.
+ The intervals shrink towards $x = 2$, where the function jumps; there is no zero.
- It finds the zero $x = 3$.
~ $f(3) = 3$. After the first step bisection keeps $[0, 2]$ and does not deal with the point $3$ at all.
> The continuity condition is not satisfied. Bisection returns the point where the sign changes, and here this is the jump at $x = 2$.

? Put the steps of bisection in order.
1. Check that $f$ is continuous on $[a, b]$ and that $f(a)$ and $f(b)$ have different signs.
2. Calculate the midpoint $c = \frac{a + b}{2}$.
3. Calculate $f(c)$ and determine its sign.
4. Keep the half on which the endpoints have different signs.
5. Repeat until the endpoints round to the same number.
> Without the first step you do not know whether a zero exists at all. Steps 2 to 4 are repeated, and the last one tells you when to stop.

? (no calculator) You start bisection on the interval $[2, 3]$. What is the smallest number of steps you need for the interval to be shorter than $0.01$?
= 7 | 0
~ 6 | After $6$ steps the length is $\frac{1}{64} \approx 0.016$, which is still more than $0.01$.
~ 100 | It would be so if you shortened the interval by one hundredth each time. Bisection halves it.
> The length after $n$ steps is $\frac{1}{2^n}$. You need $2^n > 100$: $2^6 = 64$ is too little, $2^7 = 128$ is enough.

? Carry out bisection for $f(x) = x^3 + 2x - 5$ on $[1, 2]$. What is the third midpoint $c_3$?
= 1.375 | 0.0001
~ 1.875 | You kept the half $[c, b]$, where both values are positive, instead of the one where the sign changes.
~ 1.25 | That is the second midpoint. Do one more step.
~ 1.3125 | That is already the midpoint after the third step, the fourth in order.
> $f(1) = -2$, $f(2) = 7$; $f(1.5) = 1.375 > 0$ → $[1, 1.5]$; $f(1.25) \approx -0.547 < 0$ → $[1.25, 1.5]$; the third midpoint is $c_3 = 1.375$.

<<RACUN
vrednost: 2^3-3*2+1 | 3
vrednost: 1.5^3+1.5-3 | 1.875
vrednost: 1.25^3+1.25-3 | 0.203
vrednost: 1.125^3+1.125-3 | -0.451
vrednost: 1.1875^3+1.1875-3 | -0.138
vrednost: 1.21875^3+1.21875-3 | 0.029
vrednost: 100*1.1^3-37*1.1^2-37*1.1-37 | 10.63
vrednost: 100*1.05^3-37*1.05^2-37*1.05-37 | -0.88
vrednost: 100*1.075^3-37*1.075^2-37*1.075-37 | 4.70
vrednost: 100*1.0625^3-37*1.0625^2-37*1.0625-37 | 1.86
vrednost: 100*1.05625^3-37*1.05625^2-37*1.05625-37 | 0.48
vrednost: 100*1.054^3-37*1.054^2-37*1.054-37 | -0.011
vrednost: 100*1.055^3-37*1.055^2-37*1.055-37 | 0.21
vrednost: 1.8^3-3*1.8-1 | -0.568
vrednost: 1.9^3-3*1.9-1 | 0.159
vrednost: 1.87^3-3*1.87-1 | -0.071
vrednost: 2.5^3-2*2.5-5 | 5.625
vrednost: 2.125^3-2*2.125-5 | 0.35
vrednost: 100*1.0535^3-37*1.0535^2-37*1.0535-37 | -0.12
vrednost: 100*1.0545^3-37*1.0545^2-37*1.0545-37 | 0.098
vrednost: ((1000*1.054-370)*1.054-370) | 350.94
vrednost: 1.875^3-3*1.875-1 | -0.033
vrednost: 1.88^3-3*1.88-1 | 0.005
vrednost: 2.25^3-2*2.25-5 | 1.89
vrednost: 1/2^7 | 0.0078125
vrednost: 1.5^3+2*1.5-5 | 1.375
vrednost: 1.25^3+2*1.25-5 | -0.547
vrednost: 1.375^3+2*1.375-5 | 0.350
vrednost: (-3)^3-4*(-3)+1 | -14
vrednost: 1^3-4*1+1 | -2
vrednost: 0.5^3-4*0.5+1 | -0.875
vrednost: 0.25^3-4*0.25+1 | 0.015625
vrednost: 2^(-2)+(-2)^2-3 | 1.25
vrednost: 2^(-1)+(-1)^2-3 | -1.5
vrednost: 2^(-1.5)+1.5^2-3 | -0.396
vrednost: 2^(-1.75)+1.75^2-3 | 0.360
vrednost: 2^(-1.625)+1.625^2-3 | -0.035
vrednost: 2^(-1.7)+1.7^2-3 | 0.198
vrednost: 2^(-1.6)+1.6^2-3 | -0.110
vrednost: 2^(-1.64)+1.64^2-3 | 0.0105
vrednost: 2^(-1.63)+1.63^2-3 | -0.0200
vrednost: 2^(-1.635)+1.635^2-3 | -0.0048
vrednost: 1/2^8 | 0.00390625
>>

:::simboli
f | function | | | continuous on $[a, b]$
a, b | endpoints of the interval | | |
c | midpoint of the interval or zero | c = \frac{a + b}{2} | |
d_n | length of the interval after $n$ steps | d_n = \frac{b - a}{2^n} | |
n | number of steps of bisection | | |
m | smallest value of the function on $[a, b]$ | | |
M | largest value of the function on $[a, b]$ | | |
r | growth factor | r = 1 + \frac{p}{100} | – |
p | annual interest rate | | \% | in per cent
g | auxiliary function whose zero we are looking for | g(x) = x^3 - 3x - 1 | |
h | difference of the functions, whose zeros are the x-coordinates of the intersections of the curves | | |
x | independent variable | | |
y | y-coordinate of a point on the curve | | |
:::
