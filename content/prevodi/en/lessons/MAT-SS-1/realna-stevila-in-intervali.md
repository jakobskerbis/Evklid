---
izvirnik: db808f1a6f08
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The doctor takes your temperature and says: “Below $38\,°\text{C}$ you do not have a fever yet.” So what is the highest temperature without a fever? $37.9$? No, $37.99$ is higher and still below the limit. What about $37.999$? To every candidate you can add one more nine and get a higher number that is still below $38$. It sounds strange, but it is true: **there is no highest temperature of this kind**.

The number line hides another surprise. The rational numbers are dense on it: between any two there is always a third. And yet they do not fill the line. By Pythagoras' theorem, a square with side $1\,\text{cm}$ has a diagonal $d$ for which $d^2 = 1^2 + 1^2 = 2$. The diagonal has some length, but there is no fraction that gives $2$ when multiplied by itself. The line has “holes”, which are filled only by the **real numbers** $\mathbb{R}$.

On a laboratory blood report each value has a **reference range** next to it, e.g. for potassium from $3.5$ to $5.1\,\text{mmol/L}$. We call such a range an **interval**. The doctor also wants to know how far the measured value is from the middle of the range, no matter whether it is above or below it. This is what the **absolute value** tells us. You will also use intervals to write the solutions of inequalities and the domains of functions.

## Razlaga

**1. Irrational and real numbers.** It is tempting to think that every number is a fraction, since fractions are everywhere on the line. The diagonal from the introduction disproves this. A number that is not rational is called **irrational**. Two examples are $\sqrt{2} = 1.41421356\ldots$ and $\pi = 3.14159265\ldots$. The decimal expansion of a rational number is finite or recurring. The decimal expansion of an irrational number is infinite and **non-recurring**. We denote the set of irrational numbers by $\mathbb{I}$ (we also write it as $\mathbb{R} \setminus \mathbb{Q}$). Together with the rational numbers they form the **real numbers**:

$$\mathbb{R} = \mathbb{Q} \cup \mathbb{I}, \qquad \mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R}.$$

Every real number corresponds to exactly one point on the number line, and every point to exactly one real number. This is why the number line is also called the **real line**. The same rules hold for calculating and comparing as for rational numbers.

The square root of a natural number is an integer if the number is a perfect square ($\sqrt{9} = 3$, $\sqrt{16} = 4$); otherwise it is irrational ($\sqrt{2}$, $\sqrt{3}$, $\sqrt{5}$). We cannot write an irrational number exactly with decimals, so we calculate with approximations. Let us estimate $\sqrt{2}$: since $1.41^2 = 1.9881$ and $1.42^2 = 2.0164$, we have $1.41 < \sqrt{2} < 1.42$.

**2. Absolute value.** A common first thought is: “the absolute value deletes the minus”. For $|-5| = 5$ this works. But in $|x|$ there is no minus, so “deleting” would give $|x| = x$. For $x = -5$ this would be $-5$, but a distance cannot be negative. The correction lies in the meaning: the absolute value of a number $x$ is its **distance from $0$** on the number line:

$$|x| = \begin{cases} x, & x \ge 0 \\ -x, & x < 0 \end{cases}$$

So the absolute value is always non-negative. Examples: $|5| = 5$, $|-5| = 5$, $|0| = 0$. In $|\sqrt{2} - 2|$ the expression inside the absolute value is negative, because $\sqrt{2} < 2$, so $|\sqrt{2} - 2| = 2 - \sqrt{2}$.

:::premisli
For which numbers $x$ is $|x| = -x$ true? Predict before you look.
---
For all $x \le 0$. For negative $x$, $-x$ is positive and equal to the distance from $0$, e.g. for $x = -4$ we have $|-4| = 4 = -(-4)$. It is also true for $x = 0$. For positive $x$ it is not true, because the right side would be negative.
:::

The **distance** between the points that correspond to the numbers $a$ and $b$ on the line (their **coordinates**) is $|a - b| = |b - a|$. Properties:

- $|x| \ge 0$, and $|x| = 0$ exactly when $x = 0$,
- $|-x| = |x|$,
- $|a \cdot b| = |a| \cdot |b|$ and $\left|\dfrac{a}{b}\right| = \dfrac{|a|}{|b|}$ for $b \neq 0$,
- the triangle inequality: $|a + b| \le |a| + |b|$.

**An equation with an absolute value.** The equation $|x| = a$ means “the point $x$ is at a distance $a$ from $0$”:

- for $a > 0$ the solutions are $x = a$ and $x = -a$,
- for $a = 0$ the only solution is $x = 0$,
- for $a < 0$ there is no solution, because an absolute value is not negative.

Similarly, $|x - c| = r$ ($r > 0$) is the equation of the points at a distance $r$ from $c$: $x = c - r$ or $x = c + r$.

We solve in the same way when there is another expression inside the absolute value: from $|u| = a$ with $a > 0$ it follows that $u = a$ or $u = -a$. The equation $|2x - 1| = 7$ gives $2x - 1 = 7$, so $x = 4$, or $2x - 1 = -7$, so $x = -3$. If the absolute value is not alone on one side, we isolate it first. At the end we check the solutions.

**The absolute value of an expression with a variable.** In $|x - 3|$ we do not know whether $x - 3$ is positive or negative. What decides is the zero of the expression inside the absolute value, here $x = 3$:

$$|x - 3| = \begin{cases} x - 3, & x \ge 3 \\ 3 - x, & x < 3 \end{cases}$$

If we know on which interval $x$ lies, we can remove the absolute value. For $x < 3$ we have $|x - 3| + x = (3 - x) + x = 3$; the expression is constant there.

**3. Intervals.** An **interval** is the set of **all** real numbers between two **endpoints** $a$ and $b$ ($a < b$). So $[2, 5]$ does not mean only “the numbers $2, 3, 4, 5$”, but also contains $2.5$, $\pi$ and $\sqrt{10}$. An endpoint can be included or excluded. An interval can also be unbounded if it extends to infinity.

| Interval | Inequality |
|---|---|
| $(a, b)$ | $a < x < b$ |
| $[a, b]$ | $a \le x \le b$ |
| $[a, b)$ | $a \le x < b$ |
| $(a, b]$ | $a < x \le b$ |
| $(a, \infty)$ | $x > a$ |
| $[a, \infty)$ | $x \ge a$ |
| $(-\infty, b)$ | $x < b$ |
| $(-\infty, b]$ | $x \le b$ |
| $(-\infty, \infty)$ | every $x$ |

In order, these are the **open**, the **closed**, two **half-open** and five **unbounded** intervals. On the number line we draw an excluded endpoint with an empty circle and an included one with a filled circle. An interval up to $\infty$ has an arrow to the right, an interval from $-\infty$ an arrow to the left, and $(-\infty, \infty)$ is the whole line $\mathbb{R}$.

Rules for writing intervals:

- A **round bracket** means that the endpoint is **not** in the set (strict sign $<$ or $>$).
- A **square bracket** means that the endpoint **is** in the set ($\le$ or $\ge$).
- The symbols $\infty$ and $-\infty$ are not numbers, so we always write a round bracket next to them.
- The length of the interval is $b - a$, and its midpoint is $\dfrac{a + b}{2}$.
- When an interval contains decimal numbers, we write them with a decimal point and separate the endpoints with a comma: $[3.5\,,\,5.1]$.

Now the paradox from the introduction becomes clear. The temperatures without a fever are those with $t < 38$; the right endpoint $38$ is not included. For every such temperature $t$ the number $\dfrac{t + 38}{2}$ is closer to $38$ and still less than $38$. So there is no greatest element. With the condition $t \le 38$ the greatest element would be exactly $38$.

**4. Operations with intervals.** Intervals are sets, so the operations from the lesson on sets apply to them: the **intersection** $A \cap B$ (elements that are in both), the **union** $A \cup B$ (elements that are in at least one) and the **difference** $A \setminus B$ (elements of $A$ that are not in $B$). For $A = [1, 5]$ and $B = (3, 8)$ we have

$$A \cap B = (3, 5], \qquad A \cup B = [1, 8), \qquad A \setminus B = [1, 3].$$

If the intervals do not touch, the union stays in two parts, e.g. $(-\infty, -2) \cup (3, \infty)$. Always draw both intervals on the same line and check the endpoints.

In the simulation “Intervals, union and intersection” below, set $A$ from $1$ to $5$ and $B$ from $3$ to $8$ ($B$ is always closed there) and choose $\cap$. Then switch off “A includes the right endpoint”. Watch the intersection change from $[3, 5]$ to $[3, 5)$: an endpoint stays in the intersection only if it is in both intervals.

**5. Absolute value and intervals (Higher Level).** Anyone who solves $|x| > 3$ as $x > 3$ loses half of the solutions: $-4$ is also more than $3$ away from $0$. The condition $|x - c| < r$ means “$x$ is less than $r$ away from $c$”. So $x$ lies on the interval with centre $c$ and radius $r$:

- $|x - c| < r \iff c - r < x < c + r \iff x \in (c - r,\, c + r)$,
- $|x - c| \le r \iff x \in [c - r,\, c + r]$,
- $|x - c| > r \iff x \in (-\infty,\, c - r) \cup (c + r,\, \infty)$,
- $|x - c| \ge r \iff x \in (-\infty,\, c - r] \cup [c + r,\, \infty)$.

Remember: “less than” means **between** (one piece), “more than” means **outside** (two pieces). Example: $|x - 2| < 3$ gives $x \in (-1, 5)$.

:::premisli
How many pieces does the solution of the inequality $|x - 4| \ge 1$ have? Is the number $4$ in it? Predict without calculating.
---
Two pieces, $(-\infty, 3] \cup [5, \infty)$: “at least $1$ away from $4$” means to the left or to the right. The number $4$ is not in the solution, because $|4 - 4| = 0 < 1$. The endpoints $3$ and $5$ are included because of the sign $\ge$.
:::

## Rešeni primeri

### Example 1 (easier)

Calculate the value of the expression $|{-3}| + |5 - 9| - |{-2}|$ and the distance between the points $A(-4)$ and $B(3)$ on the number line.

**Podatki:** expression $|{-3}| + |5 - 9| - |{-2}|$, points $A(-4)$ and $B(3)$ on the number line
**Iščemo:** the value of the expression and the distance $|AB|$

:::formula
$|x| = x$ for $x \ge 0$ and $|x| = -x$ for $x < 0$. The distance between the points $A(a)$ and $B(b)$ is $|AB| = |b - a|$.
:::

**Rešitev:**

1. The number $-3$ is negative, so $|{-3}| = 3$.
2. First we calculate the value inside the absolute value: $5 - 9 = -4$, so $|5 - 9| = |{-4}| = 4$.
3. Similarly $|{-2}| = 2$.
4. Value of the expression: $3 + 4 - 2 = 5$.
5. Distance: $|AB| = |3 - (-4)| = |7| = 7$. Check in the other direction: $|{-4} - 3| = |{-7}| = 7$.
6. Answer: the value of the expression is $5$, and the points $A$ and $B$ are $7$ units apart.

### Example 2 (medium)

The intervals $A = [-2, 4)$ and $B = (1, 6]$ are given. Determine $A \cap B$, $A \cup B$ and $A \setminus B$ and write the results as intervals.

**Podatki:** $A = [-2, 4)$, $B = (1, 6]$
**Iščemo:** the intersection $A \cap B$, the union $A \cup B$ and the difference $A \setminus B$

:::formula
$x \in A \cap B \iff x \in A \text{ and } x \in B$; $\;x \in A \cup B \iff x \in A \text{ or } x \in B$; $\;x \in A \setminus B \iff x \in A \text{ and } x \notin B$
:::

**Rešitev:**

1. With inequalities: $A$ is the numbers with $-2 \le x < 4$, and $B$ the numbers with $1 < x \le 6$.
2. **Intersection:** both inequalities must hold at the same time. The larger left bound is $1$ (excluded, because $1 \notin B$), the smaller right bound is $4$ (excluded, because $4 \notin A$). So $A \cap B = (1, 4)$.
3. **Union:** the smallest element is $-2$ (in $A$), the largest is $6$ (in $B$). The intervals overlap, so there is no gap in between. So $A \cup B = [-2, 6]$. We check the endpoints: $1 \in A$, $4 \in B$, so there is no hole.
4. **Difference:** from $A$ we remove everything that is in $B$, that is, the numbers with $x > 1$. The numbers with $-2 \le x \le 1$ remain. The number $1$ is not in $B$, so it stays: $A \setminus B = [-2, 1]$.
5. Check with numbers: $x = 1$ is in $A$ and not in $B$, so it is in the difference. The number $x = 4$ is in $B$ and not in $A$, so it is in the union but not in the intersection.
6. Answer: $A \cap B = (1, 4)$, $A \cup B = [-2, 6]$, $A \setminus B = [-2, 1]$.

### Example 3 (harder, Higher Level)

A medical report says that the normal resting heart rate of an adult is from $60$ to $100$ beats per minute, both limits included. (a) Write the range as an interval. (b) Write the same condition with an absolute value in the form $|x - c| \le r$. (c) Are heart rates of $58$ and $96$ beats per minute normal?

**Podatki:** lower limit $a = 60$ beats per minute, upper limit $b = 100$ beats per minute, both limits included; measured heart rates $58$ and $96$ beats per minute
**Iščemo:** the interval, the centre $c$ and radius $r$ for the condition $|x - c| \le r$, and whether the heart rates are normal

:::formula
$c = \dfrac{a + b}{2}$, $\; r = \dfrac{b - a}{2}$ and $|x - c| \le r \iff x \in [c - r,\, c + r]$
:::

**Rešitev:**

1. “Both limits included” means $60 \le x \le 100$, so the brackets are square: $x \in [60, 100]$.
2. The centre lies halfway between the limits: $c = \dfrac{60 + 100}{2} = 80$.
3. The radius is half the length of the interval, because it reaches equally far from the centre in both directions: $r = \dfrac{100 - 60}{2} = 20$.
4. The condition is $|x - 80| \le 20$. Check: $80 - 20 = 60$ and $80 + 20 = 100$, which are exactly the limits.
5. Your turn: for both heart rates calculate the deviation from $80$ and compare it with $20$.

:::premisli
Are heart rates of $58$ and $96$ normal?
---
$|58 - 80| = |-22| = 22 > 20$, so a heart rate of $58$ is not normal (it is too low). $|96 - 80| = 16 \le 20$, so a heart rate of $96$ is normal. The interval tells us the same: $58 < 60$, while $96$ lies in $[60, 100]$. Answer: the condition is $|x - 80| \le 20$, and only the heart rate of $96$ per minute is normal.
:::

### Example 4: An expression and an equation with an absolute value

(a) Simplify the expression $E = |x + 1| + |x - 3|$ for $-1 \le x < 3$ and for $x \ge 3$. (b) Solve the equation $|5 - 2x| = 3$.

**Podatki:** expression $E = |x + 1| + |x - 3|$, intervals $[-1, 3)$ and $[3, \infty)$, equation $|5 - 2x| = 3$
**Iščemo:** $E$ without absolute values on both intervals, the solutions of the equation

:::formula
$|u| = u$ for $u \ge 0$ and $|u| = -u$ for $u < 0$; $\;|u| = a$ with $a > 0$ $\iff u = a$ or $u = -a$
:::

**Rešitev:**

1. The zeros of the expressions inside the absolute values are $x = -1$ and $x = 3$. On each of the three parts into which they divide the line, each expression has a constant sign.
2. For $-1 \le x < 3$ we have $x + 1 \ge 0$ and $x - 3 < 0$, so $E = (x + 1) + (3 - x) = 4$. Check with $x = 0$: $|1| + |-3| = 4$.
3. For $x \ge 3$ both expressions are non-negative, so $E = (x + 1) + (x - 3) = 2x - 2$. Check with $x = 5$: $|6| + |2| = 8 = 2 \cdot 5 - 2$.
4. On the number line $E$ is the sum of the distances of the point $x$ from $-1$ and from $3$. For points between them this sum equals the distance $4$ between $-1$ and $3$.
5. Equation: $5 - 2x = 3$ or $5 - 2x = -3$. The first gives $-2x = -2$ and $x = 1$, the second $-2x = -8$ and $x = 4$.
6. Check: $|5 - 2| = 3$ and $|5 - 8| = |-3| = 3$.
7. Answer: for $-1 \le x < 3$ we have $E = 4$, for $x \ge 3$ we have $E = 2x - 2$. The solutions of the equation are $x = 1$ and $x = 4$.

## Pogoste napake

- **“The absolute value of a sum is the sum of the absolute values”: $|a + b| = |a| + |b|$.** This is true only if $a$ and $b$ have the same sign (or one of them is $0$). For $a = 3$, $b = -5$ we have $|3 + (-5)| = |{-2}| = 2$, whereas $|3| + |{-5}| = 8$. Correct: first calculate the sum, then take its absolute value. In general only $|a + b| \le |a| + |b|$ holds.
- **Removing the minus by feel: $|2 - 5| = 2 + 5 = 7$.** The absolute value does not change the signs inside the expression. Correct: $2 - 5 = -3$, this value is negative, so you replace it with its opposite: $|{-3}| = 3$.
- **Confused directions in inequalities (Higher Level): you write the solution of $|x| > 3$ as $(-3, 3)$.** A distance from $0$ greater than $3$ means **outside** this segment. Correct: $|x| < 3$ is $(-3, 3)$, while $|x| > 3$ is $(-\infty, -3) \cup (3, \infty)$.
- **Wrong brackets: $[2, \infty]$ for $x \ge 2$ or $(2, 5)$ for $2 \le x \le 5$.** The symbol $\infty$ is not a number, so it is followed by a round bracket: $[2, \infty)$. For $\le$ and $\ge$ write a square bracket, for $<$ and $>$ a round one. Correct: $2 \le x \le 5$ is $[2, 5]$.
- **“An interval contains only the numbers you can see”: reading $[3.5,\,5.1]$ as $3.5,\ 3.6,\ \dots,\ 5.1$.** The notation with two endpoints is not a list. The interval contains all the real numbers between the endpoints, including $4.27$ or $\sqrt{20}$. Correct: for each number ask only whether it lies between the endpoints and whether the endpoint is included.

## Povzetek

**Real numbers:**

$$\mathbb{R} = \mathbb{Q} \cup \mathbb{I}$$

- **Irrational numbers** ($\sqrt{2}$, $\pi$) have an infinite non-recurring decimal expansion.
- Real numbers correspond to the points on the number line.
- **Absolute value**: $|x| = x$ for $x \ge 0$, $|x| = -x$ for $x < 0$.
- $|x|$ is the distance from $0$; the distance between $a$ and $b$ is $|a - b|$.
- Properties: $|{-x}| = |x|$, $|ab| = |a||b|$, $|a + b| \le |a| + |b|$.

**The equation $|x| = a$:**

| $a > 0$ | $a = 0$ | $a < 0$ |
|:-:|:-:|:-:|
| $x = \pm a$ | $x = 0$ | no solution |

- From $|u| = a$ ($a > 0$) it follows that $u = a$ or $u = -a$.
- The expression inside an absolute value changes sign at its zero.
- On an interval with a constant sign we remove the absolute value by the definition.
- **Intervals**: $(a, b)$, $[a, b]$, $[a, b)$, $(a, b]$ and unbounded ones.
- Round bracket: the endpoint is not included; square: it is included; next to $\infty$ always round.
- Intersection, union and difference of intervals: draw them on the same line and check the endpoints.

**Higher Level** – between:

$$|x - c| < r \iff x \in (c - r,\, c + r)$$

Outside: $|x - c| > r$ holds exactly for

$$x \in (-\infty,\, c - r) \cup (c + r,\, \infty)$$

## Ponovitev

**Formule**
- $|x| = x$ for $x \ge 0$, $|x| = -x$ for $x < 0$ (learn by heart)
- distance between $a$ and $b$: $|a - b|$ (learn by heart)
- $|ab| = |a||b|$, $|a + b| \le |a| + |b|$ (learn by heart)
- $|u| = a$, $a > 0$ $\Rightarrow$ $u = a$ or $u = -a$; for $a < 0$ there is no solution (learn by heart)
- Higher Level: $|x - c| < r \iff x \in (c - r,\, c + r)$ (learn by heart)

**Postopek**
1. Find the zero of the expression inside the absolute value.
2. On each interval remove the absolute value by the definition.
3. Solve and keep only the solutions from the relevant interval.
4. For intersections and unions draw the intervals on the same line.
5. Check the endpoints: included means a square bracket, not included a round one.

**Pazi na**
- $|a + b|$ is not always $|a| + |b|$: first calculate the sum, then the absolute value.
- Higher Level: $|x| > 3$ is outside: $(-\infty, -3) \cup (3, \infty)$, not $(-3, 3)$.
- For $\le$ and $\ge$ a square bracket, next to $\infty$ always a round one: $[2, \infty)$.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

Solve the equation $2|x + 1| - 3 = 5$.

**Rešitev:**

1. We isolate the absolute value: $2|x + 1| = 8$, so $|x + 1| = 4$.
2. The number $x + 1$ is at a distance $4$ from $0$, so $x + 1 = 4$ or $x + 1 = -4$.
3. From the first equation we get $x = 3$, from the second $x = -5$. Check: $2|4| - 3 = 5$ and $2|{-4}| - 3 = 5$.
4. Answer: the solutions are $x = 3$ and $x = -5$.

**Točkovanje:** 1 mark for $|x + 1| = 4$, 1 mark for splitting into the cases $x + 1 = 4$ and $x + 1 = -4$, 1 mark for both solutions.

### Task 2: shorter structured question, 6 marks, Paper 1 (no calculator)

The intervals $A = (-3, \sqrt{10}\,]$ and $B = [0, 6)$ are given.

a) Describe how to use Pythagoras' theorem to construct, with a ruler and compasses, the point on the number line that corresponds to the number $\sqrt{10}$. (2 marks)
b) Between which two consecutive integers does $\sqrt{10}$ lie? Justify your answer. (1 mark)
c) Determine $A \cap B$ and $A \cup B$. (2 marks)
d) Write down all the integers in the set $A \setminus B$. (1 mark)

**Rešitev:**

1. a) We have $10 = 3^2 + 1^2$. On the number line we draw a line segment from $0$ to $3$, erect a perpendicular at the point $3$ and mark off a segment of length $1$ on it.
2. a) By Pythagoras' theorem the hypotenuse of a right-angled triangle with shorter sides $3$ and $1$ measures $\sqrt{3^2 + 1^2} = \sqrt{10}$. With compasses centred at $0$ we transfer it to the number line and obtain the point $\sqrt{10}$.
3. b) Since $3^2 = 9 < 10 < 16 = 4^2$, we have $3 < \sqrt{10} < 4$.
4. c) $A$ is the numbers with $-3 < x \le \sqrt{10}$, and $B$ the numbers with $0 \le x < 6$. For the intersection we take the larger left bound $0$ (included, because $0 \in A$ and $0 \in B$) and the smaller right bound $\sqrt{10}$ (included, because $\sqrt{10} \in A$ and $\sqrt{10} \in B$): $A \cap B = [0, \sqrt{10}\,]$.
5. c) The intervals overlap, so the union is one interval from the smallest to the largest bound: $A \cup B = (-3, 6)$.
6. d) $A \setminus B$ is the numbers from $A$ that are not in $B$, so $-3 < x < 0$: $A \setminus B = (-3, 0)$. The integers in it are $-2$ and $-1$.
7. Answer: $3 < \sqrt{10} < 4$, $A \cap B = [0, \sqrt{10}\,]$, $A \cup B = (-3, 6)$, and $A \setminus B$ contains the integers $-2$ and $-1$.

**Točkovanje:** a) 1 mark for the right-angled triangle with shorter sides $3$ and $1$, 1 mark for transferring the hypotenuse to the line with compasses; b) 1 mark for $3 < \sqrt{10} < 4$ with a justification; c) 1 mark for $A \cap B = [0, \sqrt{10}\,]$, 1 mark for $A \cup B = (-3, 6)$; d) 1 mark for the numbers $-2$ and $-1$.

### Task 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The set $A$ contains all real numbers $x$ that are at most $3$ away from the number $2$. The set $B$ is the set of all solutions of the inequality $|3 - 2x| > 5$.

a) Write the condition for the numbers in $A$ with an absolute value and write the set $A$ as an interval. (2 marks)
b) Solve the inequality $|3 - 2x| > 5$ and write the set $B$ as a union of intervals. (3 marks)
c) Determine $A \cap B$ and $A \cup B$. (2 marks)
d) Write the set $A \setminus B$ as an interval and with an inequality of the form $|x - c| \le r$. (3 marks)

**Rešitev:**

1. a) The distance of the number $x$ from $2$ is $|x - 2|$, so the condition is $|x - 2| \le 3$. Hence $2 - 3 \le x \le 2 + 3$ and $A = [-1, 5]$.
2. b) The expression $3 - 2x$ is more than $5$ away from $0$, so $3 - 2x < -5$ or $3 - 2x > 5$.
3. b) First case: $-2x < -8$. We divide by the negative number $-2$, so the sign reverses: $x > 4$.
4. b) Second case: $-2x > 2$; after dividing by $-2$ we get $x < -1$. So $B = (-\infty, -1) \cup (4, \infty)$.
5. c) The intersection contains the numbers from $[-1, 5]$ that are less than $-1$ or greater than $4$. There are none less than $-1$ in $A$, so $A \cap B = (4, 5]$.
6. c) Union: $B$ covers all numbers to the left of $-1$ and to the right of $4$, and $A$ covers everything from $-1$ to $5$. There is no gap, so $A \cup B = \mathbb{R} = (-\infty, \infty)$.
7. d) From $A = [-1, 5]$ we remove the numbers greater than $4$: $A \setminus B = [-1, 4]$.
8. d) The centre of the interval is $c = \dfrac{-1 + 4}{2} = \dfrac{3}{2}$, and the radius is $r = \dfrac{4 - (-1)}{2} = \dfrac{5}{2}$. The endpoints are included, so $A \setminus B$ is the solution set of the inequality $\left|x - \dfrac{3}{2}\right| \le \dfrac{5}{2}$.
9. Answer: $A = [-1, 5]$, $B = (-\infty, -1) \cup (4, \infty)$, $A \cap B = (4, 5]$, $A \cup B = \mathbb{R}$, $A \setminus B = [-1, 4]$, which is the solution set of the inequality $\left|x - \dfrac{3}{2}\right| \le \dfrac{5}{2}$.

**Točkovanje:** a) 1 mark for the condition $|x - 2| \le 3$, 1 mark for $A = [-1, 5]$; b) 1 mark for splitting into the cases $3 - 2x < -5$ and $3 - 2x > 5$, 1 mark for correctly reversing the signs when dividing by $-2$, 1 mark for $B = (-\infty, -1) \cup (4, \infty)$; c) 1 mark for $A \cap B = (4, 5]$, 1 mark for $A \cup B = \mathbb{R}$; d) 1 mark for $[-1, 4]$, 1 mark for the centre $c = \dfrac{3}{2}$ and radius $r = \dfrac{5}{2}$, 1 mark for the inequality $\left|x - \dfrac{3}{2}\right| \le \dfrac{5}{2}$ (equivalently $|2x - 3| \le 5$).

### Oral question 1

:::premisli
How is the absolute value of a real number defined and what does it mean on the number line?
---
The absolute value is defined by $|x| = x$ for $x \ge 0$ and $|x| = -x$ for $x < 0$. On the number line it means the distance of the point $x$ from the origin $0$, so it is always non-negative. The distance between the points with coordinates $a$ and $b$ is $|a - b| = |b - a|$. We also have $|a \cdot b| = |a| \cdot |b|$ and the triangle inequality $|a + b| \le |a| + |b|$.
:::

### Oral question 2

:::premisli
What is an irrational number? Give an example and explain how to construct it on the number line using Pythagoras' theorem.
---
An irrational number is a real number that cannot be written as a fraction $\dfrac{a}{b}$ with $a$ an integer and $b$ a natural number; its decimal expansion is infinite and non-recurring. Two examples are $\sqrt{2}$ and $\pi$. For $\sqrt{2}$ we draw a right-angled triangle with shorter sides of length $1$ so that one of them lies on the line from $0$ to $1$. By Pythagoras' theorem its hypotenuse measures $\sqrt{1^2 + 1^2} = \sqrt{2}$. With compasses centred at $0$ we transfer the hypotenuse to the line and obtain the point $\sqrt{2}$.
:::

### Oral question 3

:::premisli
(Higher Level) How do we solve the inequalities $|x - c| < r$ and $|x - c| > r$ for $r > 0$, and what do the solutions mean on the number line?
---
The expression $|x - c|$ is the distance of the number $x$ from the number $c$ on the number line. The inequality $|x - c| < r$ means that $x$ is less than $r$ away from $c$, so $c - r < x < c + r$ and the solution is the interval $(c - r, c + r)$. The inequality $|x - c| > r$ means that $x$ is more than $r$ away from $c$, so the solution is the union $(-\infty, c - r) \cup (c + r, \infty)$. For the signs $\le$ and $\ge$ the endpoints $c - r$ and $c + r$ are included in the solution.
:::

## Drugače: As a story (Higher Level)

Nurse Nina is working the night shift. The doctor told her: “Call me if a patient's temperature differs from $37\,°\text{C}$ by more than $0.5\,°\text{C}$.” Nina writes the instruction down in her own way: call if $|t - 37| > 0.5$.

At midnight Mr Kovač has $38.2\,°\text{C}$ and Mrs Novak $35.8\,°\text{C}$. One value is above $37$, the other below it, but Nina calculates $|38.2 - 37| = 1.2$ and $|35.8 - 37| = 1.2$. Both are equally far from $37$, so she calls about both. The direction does not matter, only the distance counts.

At two o'clock Mr Kovač has $37.3\,°\text{C}$. The deviation is $|37.3 - 37| = 0.3$, which is not more than $0.5$, so she does not call. She draws a number line in the margin of the chart. The calm values are $|t - 37| \le 0.5$, that is, the interval $[36.5,\,37.5]$ with filled circles. She must call when the temperature is in one of the two pieces outside it: $(-\infty,\,36.5) \cup (37.5,\,\infty)$.

## Drugače: Step by step with numbers (Higher Level)

Solve the inequality $|2x - 1| < 5$ and write the solution as an interval.

| Step | What we do | Result |
|---|---|---|
| 1 | The condition “less than” means that the expression $2x - 1$ is between $-5$ and $5$. | $-5 < 2x - 1 < 5$ |
| 2 | We add $1$ to all three parts. | $-4 < 2x < 6$ |
| 3 | We divide all three parts by $2$ (a positive number, so the signs do not reverse). | $-2 < x < 3$ |
| 4 | We write the interval. | $x \in (-2, 3)$ |
| 5 | Check in the middle: $x = 0$ gives $\lvert{-1}\rvert = 1 < 5$. | true |
| 6 | Check at the endpoints: $x = 3$ gives $\lvert 5 \rvert = 5$, $x = -2$ gives $\lvert{-5}\rvert = 5$. | not true, the endpoints are excluded |
| 7 | Check outside: $x = 4$ gives $\lvert 7 \rvert = 7$. | not true |

One more example with a “greater than or equal to” condition: $|x + 1| \ge 2$. The expression $x + 1$ must be $\le -2$ or $\ge 2$. The first case gives $x \le -3$, the second $x \ge 1$. Solution: $(-\infty, -3] \cup [1, \infty)$. Check: $x = -3$ gives $|{-2}| = 2 \ge 2$, $x = 1$ gives $|2| = 2 \ge 2$, $x = 0$ gives $|1| = 1 < 2$, so the condition does not hold, and $0$ is indeed not in the solution.

## Preveri se

? The reference range for potassium in the blood is $[3.5,\,5.1]\,\text{mmol/L}$. What does this notation tell us?
- Only values with one decimal place are normal: $3.5,\ 3.6,\ \dots,\ 5.1$.
~ An interval is not a list. It contains all the real numbers between the endpoints, including $4.27$.
- Values between $3.5$ and $5.1$ are normal, but the endpoints are not included.
~ That would be the notation $(3.5,\,5.1)$ with round brackets. A square bracket includes the endpoint.
+ All values from $3.5$ to $5.1$ are normal, both limits included.
> The interval $[a, b]$ is the set of all real $x$ with $a \le x \le b$. The square brackets tell us that $3.5$ and $5.1$ are normal values too.

? Put in order from smallest to largest: $p = |-7|$, $q = |3 - 5|$, $u = -|4|$, $v = |0|$.
- $v < q < u < p$
~ Here $u$ is taken as $4$. The minus is outside the absolute value, so $u = -|4| = -4$.
- $u < v < p < q$
~ Here $|3 - 5|$ is calculated as $3 + 5 = 8$. First calculate $3 - 5 = -2$, then $|-2| = 2$.
+ $u < v < q < p$
> The values are $p = 7$, $q = 2$, $u = -4$ and $v = 0$. Only $u$ is negative, because the minus is in front of the absolute value.

? (Higher Level) The solution of the inequality $|x - 1| < 2$ is $(-1, 3)$. What happens to the solution if we replace the sign $<$ with $\ge$?
- It becomes $[-1, 3]$.
~ You changed only the brackets. The sign $\ge$ means “at least $2$ away from $1$”, and that is outside, not between.
- It becomes $(-\infty, -1) \cup (3, \infty)$.
~ The direction is right, but the endpoints $-1$ and $3$ are exactly $2$ away, so the sign $\ge$ includes them.
- It becomes $[3, \infty)$.
~ You forgot the left side. $-5$ is also more than $2$ away from $1$.
+ It becomes $(-\infty, -1] \cup [3, \infty)$.
> The new solution is all the numbers that the old one did not contain: two pieces outside, with the endpoints, because they are exactly $2$ away.

? (no calculator) What is the value of the expression $|3 - 8| - |{-2}|$?
= 3 | 0
~ 7 | You added the absolute values. There is a minus between them: $5 - 2$.
~ -7 | You left out the first absolute value: $-5 - 2$. First $|3 - 8| = |-5| = 5$.
~ -3 | You left out both absolute values: $-5 - (-2)$. An absolute value is never negative.
> First $3 - 8 = -5$, so $|{-5}| = 5$. Then $|{-2}| = 2$. The result is $5 - 2 = 3$.

? (Higher Level) A tablet must contain an active ingredient of mass $m$ for which $|m - 250| \le 15$ (in mg). Which tablet does NOT meet the requirement?
- $265\,\text{mg}$
~ The deviation is $|265 - 250| = 15$, which is allowed, because the sign $\le$ includes the endpoint.
- $236\,\text{mg}$
~ The difference $236 - 250 = -14$ is negative, but it is the distance that counts: $|-14| = 14 \le 15$.
+ $234\,\text{mg}$
- $250\,\text{mg}$
~ This is the centre of the interval with deviation $0$, so it certainly meets the requirement.
> The allowed masses are $[235, 265]\,\text{mg}$. At $234\,\text{mg}$ the deviation is $|234 - 250| = 16 > 15$, so the tablet does not meet the requirement.

? (no calculator) Solve the equation $|2x - 5| = 9$ and enter the sum of the two solutions.
= 5 | 0
~ 7 | This is only the solution of the equation $2x - 5 = 9$. The other comes from $2x - 5 = -9$ and is $x = -2$.
~ -2 | This is only the solution of the equation $2x - 5 = -9$. The other comes from $2x - 5 = 9$ and is $x = 7$.
> $2x - 5 = 9$ gives $x = 7$, while $2x - 5 = -9$ gives $x = -2$. The sum is $7 + (-2) = 5$.

? For $x > 2$ simplify the expression $|2 - x| + x$.
- $2$
~ You simply left out the absolute value. For $x > 2$ we have $2 - x < 0$, so $|2 - x| = -(2 - x) = x - 2$.
+ $2x - 2$
- $2x + 2$
~ The minus in front of the bracket changes the sign of both terms: $-(2 - x) = -2 + x$, not $2 + x$.
> For $x > 2$ we have $2 - x < 0$, so $|2 - x| = x - 2$ and $|2 - x| + x = x - 2 + x = 2x - 2$.

<<RACUN
vrednost: abs(2-5)+5 | 8
resi: abs(2*x-1)=7 | x | -3, 4
resi: abs(5-2*x)=3 | x | 1, 4
resi: abs(2*x-5)=9 | x | -2, 7
vrednost: abs(0+1)+abs(0-3) | 4
vrednost: abs(5+1)+abs(5-3) | 8
vrednost: 2*5-2 | 8
resi: 2*abs(x+1)-3=5 | x | -5, 3
vrednost: 2*abs(4)-3 | 5
vrednost: 2*abs(-4)-3 | 5
vrednost: 3^2+1^2 | 10
neenacba: abs(x-2)<=3 | x | [-1, 5]
neenacba: abs(3-2*x)>5 | x | (-oo, -1) U (4, oo)
neenacba: abs(x-3/2)<=5/2 | x | [-1, 4]
neenacba: abs(2*x-3)<=5 | x | [-1, 4]
vrednost: (-1+4)/2 | 3/2
vrednost: (4-(-1))/2 | 5/2
>>

:::simboli
x | a real number (in Example 3 the heart rate) | | |
A, B | intervals (sets of real numbers) | | | in Example 1 points on the number line
a, b | endpoints of an interval or coordinates of the points $A$ and $B$ | | | the distance between the points is $\lvert b - a \rvert$; in the equation $\lvert x \rvert = a$, $a$ is a given number
u | the expression inside the absolute value (e.g. $2x - 1$) | | | from $\lvert u \rvert = a$, $a > 0$, it follows that $u = a$ or $u = -a$
E | the expression with absolute values in Example 4 | E = \lvert x + 1 \rvert + \lvert x - 3 \rvert | |
c | the centre from which we measure the distance | c = \frac{a + b}{2} | |
r | the radius: the greatest distance from $c$ | r = \frac{b - a}{2} | | $r > 0$
:::
