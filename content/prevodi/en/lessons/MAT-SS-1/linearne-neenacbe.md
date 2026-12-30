---
izvirnik: df727fa57d0a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You need wooden slats for a garden fence. At the builders' merchant one slat costs $4.50\,\text{€}$ and home delivery $6\,\text{€}$. You have $33\,\text{€}$ in your wallet. How many slats can you order?

The answer is not one single number. There is enough money for $3$ slats, for $5$ and also for $6$, but no longer for $7$. We are looking for a **range of values** that satisfies the condition “no more than $33\,\text{€}$”. You already know how to solve linear equations, for example $2x + 3 = 11$, and how to compare numbers on the number line: $-3 < 2$. From these two we now build a new tool.

A similar question comes up on a building site. A lift can carry at most $600\,\text{kg}$. How many boxes of $45\,\text{kg}$ each can you load alongside yourself if you weigh $70\,\text{kg}$?

Here too we get a **set of solutions**, which we write as an **interval**. For a linear function this means: for which $x$ the graph is above or below a certain value.

## Razlaga

**1. Linear inequality.** This is an inequality in which the unknown $x$ appears only to the first power, e.g. $3x - 5 < 7$. Instead of the sign $=$ the signs are:

- $<$ less than,
- $>$ greater than,
- $\le$ less than or equal to,
- $\ge$ greater than or equal to.

*Hitro preveri:* is $4x + 1 \ge 0$ a linear inequality? (Yes: $x$ is to the first power.)

**2. A solution** is any number that turns the inequality into a true statement. For $x + 1 > 3$ the solutions are $2.5$; $3$; $10$ … namely all the numbers greater than $2$. So there are infinitely many solutions.

*Hitro preveri:* is $x = 2$ a solution of the inequality $x + 1 > 3$? (No: $3 > 3$ is not true.)

**3. Equivalent transformations.** We solve an inequality in much the same way as an equation:

- we can **add or subtract** the same number on both sides, and the sign stays the same;
- we can **multiply or divide** both sides **by a positive** number, and the sign stays the same;
- we can **multiply or divide** both sides **by a negative** number, but the sign is **reversed** ($<$ becomes $>$ and vice versa).

Why is it reversed? $2 < 5$ is true. If we multiply by $-1$, we get $-2$ and $-5$, but on the number line $-5$ is to the left of $-2$, so $-2 > -5$.

:::premisli
Take the inequality $-x > 3$. Predict whether $x = -5$ is a solution and whether $x = 0$ is a solution. What does this tell you about the direction of the final sign?
---
$x = -5$ is a solution, because $5 > 3$. $x = 0$ is not, because $0 > 3$ is not true. So the solutions are the numbers to the **left** of $-3$: $x < -3$. On dividing by $-1$, $>$ changed into $<$.
:::

*Hitro preveri:* what do you get from $-2x < 8$? ($x > -4$, because you are dividing by a negative number.)

In the simulation below (“Linear inequalities”) leave b = 1, c = 7 and the sign <, and move the slider a to $-2$. The inequality $-2x + 1 < 7$ has the solution $x > -3$: the sign was reversed on dividing by $-2$. Use the “test x” slider to check that $x = 0$ is a solution but $x = -5$ is not.

**4. Writing the solution as an interval.** We show the set of solutions on the number line and with an interval:

| Inequality | Interval |
|---|---|
| $x > a$ | $(a, \infty)$ |
| $x \ge a$ | $[a, \infty)$ |
| $x < a$ | $(-\infty, a)$ |
| $x \le a$ | $(-\infty, a]$ |

The first two intervals extend from $a$ onwards, the last two up to $a$.

- A **round bracket** $($ or $)$ means that the endpoint is **not** in the set (with the strict signs $<$, $>$). On the number line we draw it as an **open circle**.
- A **square bracket** $[$ or $]$ means that the endpoint **is** in the set (with $\le$, $\ge$). We draw it as a **filled circle**.
- At $\infty$ and $-\infty$ the bracket is always round, since these are not numbers.

*Hitro preveri:* how do you write $x \le 7$? ($(-\infty, 7]$.)

**5. A special case.** Sometimes the terms with $x$ drop out when simplifying and an inequality without $x$ remains, for example $0 \cdot x < 5$ or $0 \cdot x > 5$. If it is true, every real number $(-\infty, \infty)$ is a solution; if it is not, there is no solution (the empty set).

:::premisli
Does the inequality $2x + 1 < 2x - 3$ have any solution? Make a prediction before you simplify.
---
It does not. When you subtract $2x$ on both sides, $1 < -3$ remains, which is not true for any $x$. For every $x$ the left-hand side is greater than the right-hand side by $4$.
:::

## Rešeni primeri

### Example 1: a basic inequality

Solve the inequality $2x + 3 < 11$ and write the solution as an interval.

**Podatki:** the inequality $2x + 3 < 11$, the coefficient of $x$ is $2$ (positive)
**Iščemo:** the set of solutions as an interval

:::formula
Subtracting the same number and dividing by a positive number do not change the sign: from $ax < b$ it follows that $x < \dfrac{b}{a}$ if $a > 0$.
:::

**Rešitev:**

1. We subtract $3$ on both sides to separate the term with $x$: $2x < 8$.
2. We divide by $2$. Since $2$ is a positive number, the sign is **not** reversed: $x < 4$.
3. Interval: $(-\infty, 4)$. The endpoint $4$ is not a solution, because the sign is strict (open circle).
4. Check: $x = 0$ gives $3 < 11$ ✓. $x = 4$ gives $11 < 11$, which is not true, so $4$ is not a solution ✓.
5. Answer: the solutions are all real numbers less than $4$, that is, the interval $(-\infty, 4)$.

### Example 2: a negative coefficient

Solve the inequality $5 - 3x \le 14$.

**Podatki:** the inequality $5 - 3x \le 14$, the coefficient of $x$ is $-3$ (negative)
**Iščemo:** the set of solutions as an interval

:::formula
Dividing by a negative number reverses the sign: from $ax \le b$ it follows that $x \ge \dfrac{b}{a}$ if $a < 0$.
:::

**Rešitev:**

1. We subtract $5$: $-3x \le 9$.
2. We divide by $-3$. Since we are dividing by a negative number, the sign is **reversed**: $x \ge -3$.
3. Interval: $[-3, \infty)$. The sign is $\ge$, so $-3$ is a solution (filled circle).
4. Check: $x = -3$ gives $5 + 9 = 14 \le 14$ ✓. $x = 0$ gives $5 \le 14$ ✓. $x = -4$ gives $5 + 12 = 17 \le 14$, which is not true, so $-4$ is not a solution ✓.
5. Answer: the solution is the interval $[-3, \infty)$.

### Example 3: slats for a fence

Let us return to the question from the beginning. A slat costs $4.50\,\text{€}$, delivery $6\,\text{€}$, and you have $33\,\text{€}$. How many slats can you order?

**Podatki:** price of a slat $4.50\,\text{€}$, delivery $6\,\text{€}$, money $33\,\text{€}$
**Iščemo:** all the possible numbers of slats $x$

:::formula
delivery $+$ price of a slat $\cdot\, x \le$ money, with $x \ge 0$
:::

**Rešitev:**

1. **The unknown.** Let $x$ be the number of slats. We have $x \ge 0$, since there is no negative number of slats.
2. **The inequality.** The bill is $6 + 4.5x$ and must not exceed $33$, so $6 + 4.5x \le 33$.
3. We subtract $6$ so that only the term with $x$ remains: $4.5x \le 27$.
4. We divide by $4.5$, which is positive, so the sign stays: $x \le 6$.
5. We also take $x \ge 0$ into account: the mathematical solution is the interval $[0, 6]$.
6. We buy whole slats, so we take the integers $0, 1, \dots, 6$ from the interval.
7. Check: for $6$ slats the bill is $6 + 4.5 \cdot 6 = 33\,\text{€}$, which is still all right. For $7$ it would be $37.5\,\text{€}$.
8. **Answer.** You can order at most $6$ slats.

### Example 4: now it's your turn

Solve the inequality $3(x - 2) \ge 5x + 4$ and write the solution as an interval.

**Podatki:** the inequality $3(x - 2) \ge 5x + 4$
**Iščemo:** the set of solutions as an interval

:::formula
$a(x - b) = ax - ab$; when dividing by a negative number the sign is reversed.
:::

**Rešitev:**

1. We expand the bracket so that all the terms are visible: $3x - 6 \ge 5x + 4$.
2. We collect the terms with $x$ on the left and the numbers on the right: $3x - 5x \ge 4 + 6$, so $-2x \ge 10$.
3. Now divide yourself and write down the interval. Watch the sign of the coefficient.

:::premisli
What do you get from $-2x \ge 10$ and which interval is it?
---
We divide by $-2$, so the sign is reversed: $x \le -5$. The interval is $(-\infty, -5]$, with the endpoint $-5$ included. Check: at $x = -5$ both sides are $-21$ ✓.
:::

## Pogoste napake

- **Forgetting to reverse the sign.** When multiplying or dividing by a negative number, the sign is reversed. From $-2x < 6$ it follows that $x > -3$, not $x < -3$.
- **The wrong bracket.** With $<$ and $>$ the endpoint is not a solution, so use a round bracket; with $\le$ and $\ge$ a square one. At $\infty$ the bracket is always round.
- **The wrong direction of the interval.** For $x > 4$ the solution is not $(-\infty, 4)$. An interval is always written from the smaller number to the larger: $(4, \infty)$.
- **Treating it like an equation.** The solution is not one number but a set. Writing $x = 4$ for an inequality is wrong.
- **Forgetting an extra condition or rounding up** in word problems. The number of slats cannot be negative. With whole pieces, $x \le 10.5$ gives at most $10$, not $11$: at $11$ the condition would already be broken.

## Povzetek

- A **linear inequality** has the form $ax + b < c$ (or with the sign $>$, $\le$, $\ge$).
- Adding and subtracting **do not change** the sign.
- Multiplying and dividing by a **positive** number do not change the sign.
- When multiplying or dividing by a **negative** number the sign is **reversed**.
- We write the solution as an **interval**.
- We use a round bracket for a strict inequality and at $\pm\infty$.
- We use a square bracket with $\le$, $\ge$.
- In word problems we also consider whether the solution **makes sense** (e.g. $x \ge 0$).

## Ponovitev

**Formule**
- Adding, subtracting: the sign stays (learn by heart)
- Multiplying or dividing by $c > 0$: the sign stays (learn by heart)
- With $c < 0$ the sign is reversed: $-2x < 6 \Rightarrow x > -3$ (learn by heart)
- $x > 4$: $(4, \infty)$; $x \le 4$: $(-\infty, 4]$ (learn by heart)

**Postopek**
1. Expand the brackets and get rid of fractions.
2. Collect the terms with $x$ on one side.
3. Divide by the coefficient; if it is negative, reverse the sign.
4. Write the solution as an interval and draw it on the number line.
5. In a word problem consider what makes sense (e.g. $x \ge 0$, integers).

**Pazi na**
- When dividing by a negative number reverse the sign.
- A round bracket with $<$, $>$ and $\pm\infty$, a square one with $\le$, $\ge$.
- Write an interval from the smaller number to the larger: $x > 4$ is $(4, \infty)$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Solve the inequality $\dfrac{x - 1}{3} - \dfrac{x + 2}{2} \ge \dfrac{x}{6} - 1$ and write the solution as an interval.

**Rešitev:**

1. We multiply by the positive number $6$; the sign stays: $2(x - 1) - 3(x + 2) \ge x - 6$.
2. We expand the brackets: $2x - 2 - 3x - 6 \ge x - 6$, so $-x - 8 \ge x - 6$ and $-2x \ge 2$.
3. We divide by the negative number $-2$, so the sign is reversed: $x \le -1$.
4. Check: at $x = -1$ the left-hand side is $-\dfrac{2}{3} - \dfrac{1}{2} = -\dfrac{7}{6}$ and the right-hand side $-\dfrac{1}{6} - 1 = -\dfrac{7}{6}$, so $-1$ is a solution. At $x = 0$ we get $-\dfrac{1}{3} - 1 = -\dfrac{4}{3}$, which is not greater than or equal to $-1$, so $0$ is not a solution.
5. Answer: $x \in (-\infty, -1]$.

**Točkovanje:** 1 mark for an inequality without fractions, 1 mark for $-2x \ge 2$ or an equivalent inequality, 1 mark for $x \le -1$ with the sign reversed and the interval $(-\infty, -1]$.

### Question 2: shorter structured question, 6 marks, Paper 2 (with calculator)

A company makes printed T-shirts. The monthly fixed costs are $1350\,\text{€}$, making one T-shirt costs $4.20\,\text{€}$, and a T-shirt is sold for $11.70\,\text{€}$. Let $x$ denote the number of T-shirts made and sold in a month.

a) Write down an expression for the monthly profit in terms of $x$. (1 mark)
b) Write down and solve an inequality to find the least number of T-shirts the company must sell for the profit to be positive. (2 marks)
c) What is the least number of T-shirts the company must sell for the profit to be at least $20\,\%$ of the sales revenue? Calculate the boundary value to two decimal places and justify your answer. (3 marks)

**Rešitev:**

1. a) The revenue is $11.70x$, the costs are $1350 + 4.20x$. The profit is $11.70x - 4.20x - 1350 = 7.50x - 1350$ (in euros).
2. b) $7.50x - 1350 > 0$, so $7.50x > 1350$. We divide by a positive number and the sign stays: $x > 180$.
3. b) For $180$ T-shirts the profit is $0\,\text{€}$, so the company must sell at least $181$ T-shirts.
4. c) $20\,\%$ of the revenue is $0.2 \cdot 11.70x = 2.34x$. The inequality: $7.50x - 1350 \ge 2.34x$.
5. c) $5.16x \ge 1350$, so $x \ge \dfrac{1350}{5.16} = 261.627\ldots \approx 261.63$.
6. c) The number of T-shirts is an integer, so the smallest such number is $262$. Check: for $262$ T-shirts the profit is $7.50 \cdot 262 - 1350 = 615\,\text{€}$, and $20\,\%$ of the revenue is $2.34 \cdot 262 = 613.08\,\text{€}$. For $261$ T-shirts the profit is $607.50\,\text{€}$, which is less than $2.34 \cdot 261 = 610.74\,\text{€}$.
7. Answer: a) the profit is $7.50x - 1350$ euros; b) at least $181$ T-shirts; c) at least $262$ T-shirts.

**Točkovanje:** a) 1 mark for the expression $7.50x - 1350$; b) 1 mark for the inequality and $x > 180$, 1 mark for the answer $181$ T-shirts; c) 1 mark for the inequality $7.50x - 1350 \ge 2.34x$; 1 mark for the boundary value $261.63$; 1 mark for the answer $262$ T-shirts with a justification of why we round up.

### Question 3 (Higher level): structured question, 10 marks, Paper 1 (no calculator)

Consider the linear functions $f(x) = \dfrac{x + 7}{2}$ and $g(x) = \dfrac{4x - 2}{3}$.

a) Solve the inequality $f(x) \ge g(x)$ and write the solution as an interval. (3 marks)
b) Explain what the solution from a) tells us about the position of the graphs of the functions $f$ and $g$. (1 mark)
c) For which numbers $x$ are the values of both functions positive? (2 marks)
d) Write down the set of numbers $x$ that satisfy the conditions from a) and c) at the same time. (1 mark)
e) Determine the real parameter $p$ so that the solution set of the inequality $f(x) \ge g(x) + p$ is equal to $(-\infty, 2]$. (3 marks)

**Rešitev:**

1. a) We multiply by $6$: $3(x + 7) \ge 2(4x - 2)$, so $3x + 21 \ge 8x - 4$.
2. a) We rearrange: $-5x \ge -25$. We divide by the negative number $-5$ and reverse the sign: $x \le 5$, so $x \in (-\infty, 5]$.
3. b) At $x = 5$ we have $f(5) = g(5) = 6$, so the graphs intersect at the point $(5, 6)$. To the left of the intersection the graph of the function $f$ lies above the graph of the function $g$, and to the right of it below.
4. c) $f(x) > 0$ holds for $x + 7 > 0$, so $x > -7$. $g(x) > 0$ holds for $4x - 2 > 0$, so $x > \dfrac{1}{2}$.
5. c) Both values are positive when both conditions hold, that is, for $x > \dfrac{1}{2}$, or $x \in \left(\dfrac{1}{2}, \infty\right)$.
6. d) The intersection of the intervals $(-\infty, 5]$ and $\left(\dfrac{1}{2}, \infty\right)$ is $\left(\dfrac{1}{2}, 5\right]$.
7. e) We multiply by $6$: $3x + 21 \ge 8x - 4 + 6p$, so $-5x \ge 6p - 25$ and, after dividing by $-5$ (the sign is reversed), $x \le \dfrac{25 - 6p}{5}$.
8. e) We require $\dfrac{25 - 6p}{5} = 2$, so $25 - 6p = 10$ and $p = \dfrac{5}{2}$.
9. e) Check: $f(2) = \dfrac{9}{2}$ and $g(2) + \dfrac{5}{2} = 2 + \dfrac{5}{2} = \dfrac{9}{2}$, so $2$ is the endpoint of the interval of solutions.
10. Answer: a) $(-\infty, 5]$; b) for $x \le 5$ the graph of the function $f$ lies above the graph of the function $g$ or meets it, and the intersection is $(5, 6)$; c) $\left(\dfrac{1}{2}, \infty\right)$; d) $\left(\dfrac{1}{2}, 5\right]$; e) $p = \dfrac{5}{2}$.

**Točkovanje:** a) 1 mark for an inequality without fractions, 1 mark for $-5x \ge -25$, 1 mark for $x \le 5$ with the sign reversed and the interval $(-\infty, 5]$; b) 1 mark for an explanation with the intersection $(5, 6)$; c) 1 mark for $x > -7$, 1 mark for $x > \dfrac{1}{2}$ and the common interval; d) 1 mark for $\left(\dfrac{1}{2}, 5\right]$; e) 1 mark for $x \le \dfrac{25 - 6p}{5}$, 1 mark for the equation $\dfrac{25 - 6p}{5} = 2$, 1 mark for $p = \dfrac{5}{2}$.

### Oral question 1

:::premisli
Which transformations of a linear inequality are equivalent? Prove that the inequality sign is reversed when multiplying by a negative number.
---
We may add or subtract the same number on both sides and multiply or divide both sides by the same positive number without the sign changing. When multiplying or dividing by a negative number, the sign is reversed. For the proof let us take $a < b$ and $c < 0$. Then $b - a > 0$, so the product $c(b - a)$ is negative. From $cb - ca < 0$ it follows that $cb < ca$, so $ca > cb$.
:::

### Oral question 2

:::premisli
How do we write the solution set of a linear inequality as an interval? Explain the meaning of the round and the square bracket and give an example.
---
The solution of a linear inequality is usually an infinite set of numbers, which we write as an interval. A square bracket means that the endpoint belongs to the set, which is the case with the signs $\le$ and $\ge$. A round bracket means that the endpoint does not belong to the set, which is the case with the signs $<$ and $>$; at $\infty$ and $-\infty$ the bracket is always round. For example, the solution of the inequality $x \le 3$ is the interval $(-\infty, 3]$, while the solution of the inequality $x > 3$ is the interval $(3, \infty)$.
:::

### Oral question 3

:::premisli
Give an example of a linear inequality without a solution and an example of an inequality satisfied by every real number, and explain how you recognise this.
---
If the terms with $x$ cancel out when simplifying, an inequality without the unknown remains, which is either true or false. In the inequality $x + 2 < x$, after subtracting $x$ we get $2 < 0$, which is not true, so the inequality has no solution. In the inequality $x + 2 > x$ we get $2 > 0$, which is always true, so every real number satisfies it. The solution set is empty in the first case, while in the second it is the interval $(-\infty, \infty)$.
:::

## Drugače: Na sliki

On the number line the solution of an inequality is a **part of the line**, which we colour in.

For $x < 4$ we colour everything to the left of $4$ and draw an open circle at $4$, because $4$ is not a solution.

:::risba premica
opis: A number line from −3 to 6. There is an open circle at 4, and the part of the line to the left of 4 is coloured: these are the solutions of the inequality x < 4. The coloured part continues to the left without end.
od: -3
do: 6
interval: -3 .. 4 | x < 4 | modra
točka: 4 | 4 | prazna
:::

For $x \ge -3$ we colour everything to the right of $-3$ and draw a filled circle at $-3$.

:::risba premica
opis: A number line from −5 to 4. There is a filled circle at −3, and the part of the line to the right of −3 is coloured: these are the solutions of the inequality x ≥ −3. The coloured part continues to the right without end.
od: -5
do: 4
interval: -3 .. 4 | x ≥ −3 | modra
točka: -3 | −3 | polno
:::

The graph of a function helps too. For $f(x) = 2x + 3$ the inequality $2x + 3 < 11$ asks: **for which $x$ is the graph below the horizontal line $y = 11$?** The graph and the line intersect at $x = 4$. Since the graph is increasing, it is below the line to the left of the intersection, that is, for $x < 4$.

If the function is decreasing, as with $5 - 3x$, it is exactly the opposite: the graph is below the value $14$ to the right of the intersection. This is a pictorial explanation of why the sign is reversed for a negative coefficient.

## Drugače: Iz vsakdanjega življenja

Imagine a lift with the notice “max. $600\,\text{kg}$”. You weigh $70\,\text{kg}$, each box $45\,\text{kg}$. How many boxes $x$ can you load?

$$70 + 45x \le 600$$

We subtract $70$: $45x \le 530$. We divide by $45$: $x \le 11.77\ldots$ Since boxes cannot be split, the maximum is $11$ boxes. Check: $70 + 45 \cdot 11 = 565 \le 600$ ✓, $70 + 45 \cdot 12 = 610 > 600$ ✗.

This shows that the mathematical solution ($x \le 11.77\ldots$) and the solution in the real world ($x \in \{0, 1, \dots, 11\}$) are not always the same. In word problems always think about whether the solution makes sense.

An analogy for reversing the sign: on a thermometer $5\,^\circ\mathrm{C}$ is warmer than $2\,^\circ\mathrm{C}$, whereas $-5\,^\circ\mathrm{C}$ is colder than $-2\,^\circ\mathrm{C}$. Multiplying by $-1$ reflects the numbers in $0$, so the order is reversed.

## Drugače: Korak za korakom s številkami

Solve $4 - 2x > 10$ and check with sample numbers.

| Step | Working | What we did |
|---|---|---|
| 1 | $4 - 2x > 10$ | the original inequality |
| 2 | $-2x > 6$ | subtracted $4$ |
| 3 | $x < -3$ | divided by $-2$, the sign is reversed |

Interval: $(-\infty, -3)$.

Check with sample numbers:

| $x$ | $4 - 2x$ | Is it $> 10$? |
|---|---|---|
| $-5$ | $14$ | yes |
| $-3$ | $10$ | no (equality, the sign is strict) |
| $0$ | $4$ | no |

Only numbers less than $-3$ fit, which agrees with the solution. If we forgot to reverse the sign and wrote $x > -3$, we would choose the wrong solution. A check with a single number, for example $x = 0$, reveals the mistake at once.

## Drugače: Bolj natančno

**Why is the sign reversed?** Let $a < b$ and $c < 0$. Then $b - a > 0$. The product of a positive and a negative number is negative, so $c(b - a) < 0$, that is, $cb - ca < 0$ or $cb < ca$. So when multiplying by a negative number, from $a < b$ it follows that $ca > cb$.

**The general solution.** For $a \ne 0$ the inequality $ax + b < c$ has the solution:

- for $a > 0$: $x < \dfrac{c - b}{a}$, that is, the interval $\left(-\infty, \dfrac{c - b}{a}\right)$;
- for $a < 0$: $x > \dfrac{c - b}{a}$, that is, the interval $\left(\dfrac{c - b}{a}, \infty\right)$.

**The meaning of intervals.** An interval is the set of all real numbers between two endpoints. A square bracket means that the endpoint is an element of the set, a round one that it is not. The symbol $\infty$ is not a number, so we cannot include it and we use a round bracket with it.

## Preveri se

? Which picture on the number line shows the solutions of $x \le 2$?
- An open circle at $2$, the part to the left of $2$ coloured.
~ An open circle means that $2$ is not a solution. With $\le$, $2$ is a solution, so the circle is filled.
+ A filled circle at $2$, the part to the left of $2$ coloured.
- A filled circle at $2$, the part to the right of $2$ coloured.
~ To the right are the numbers greater than $2$. The sign $\le$ requires smaller numbers, that is, to the left.
> With $\le$ the endpoint is included (filled circle), and the solutions are less than $2$ (to the left). Interval: $(-\infty, 2]$.

? When solving $-4x < 12$ we divide by $-4$. Why do we get $x > -3$ and not $x < -3$?
- Because $12$ is a positive number.
~ The sign of the right-hand side does not decide. The inequality sign is reversed because of the negative number you are dividing by.
+ Because dividing by a negative number reverses the order of numbers on the number line.
- Because the sign is reversed every time we divide.
~ When dividing by a positive number ($2x < 8$ into $x < 4$) the sign stays. It is reversed only with a negative one.
> From $2 < 5$, multiplying by $-1$, you get $-2 > -5$. The same happens when dividing by $-4$, so $x > -3$. Check: $x = 0$ gives $0 < 12$ ✓.

? Which inequality has the solution $(-\infty, 5)$?
- $7 - x < 2$
~ From this one you get $-x < -5$ and $x > 5$, so $(5, \infty)$. When dividing by $-1$ the sign is reversed.
+ $7 - x > 2$
- $7 - x \ge 2$
~ This one gives $x \le 5$, so $(-\infty, 5]$: because of $\ge$, $5$ is included and the bracket would be square.
> We subtract $7$: $-x > -5$. We divide by $-1$ and reverse the sign: $x < 5$. The sign is strict, so $5$ is excluded.

? (no calculator) A carpenter cuts a slat of length $250\,\text{cm}$ into pieces of $32\,\text{cm}$ each (ignore the width of the cut). What is the greatest number of whole pieces he gets?
= 7 | 0
~ 7.8 | This is the bound $x \le 7.8\ldots$ from the inequality, but the pieces are whole. Take the largest integer in the interval.
~ 8 | $250 : 32 \approx 7.8$; you rounded up, but $8 \cdot 32 = 256\,\text{cm}$ is already more than $250\,\text{cm}$.
> The inequality $32x \le 250$ gives $x \le 7.8\ldots$ Estimate: $7 \cdot 32 = 224 \le 250$, $8 \cdot 32 = 256 > 250$. At most $7$ pieces.

? (no calculator) A bricklayer is building a wall that may be at most $2.4\,\text{m}$ high. The foundation is $0.3\,\text{m}$ high, and each row of bricks with mortar $0.2\,\text{m}$. What is the greatest number of rows $x$ he can build?
= 10 | 0
~ 10.5 | This is the bound $x \le 10.5$ from the inequality, but the rows are whole. Take the largest integer in the interval.
~ 12 | This is $2.4 : 0.2$: you forgot to subtract the foundation. The inequality is $0.3 + 0.2x \le 2.4$.
~ 11 | You rounded up from $x \le 10.5$. With $11$ rows the wall would be $2.5\,\text{m}$, which is too much.
> $0.3 + 0.2x \le 2.4$, we subtract $0.3$: $0.2x \le 2.1$, we divide by $0.2$: $x \le 10.5$. The rows are whole, so at most $10$.

:::simboli
x | unknown (in word problems the number of slats) | | |
a | coefficient of $x$ | | | its sign decides whether the inequality sign is reversed; in the table of intervals $a$ is an endpoint
b | number on the right-hand side of the inequality $ax < b$ | | | in the form $ax + b < c$, $b$ is the constant term on the left
c | number on the right-hand side of the inequality $ax + b < c$ | | | in the proof of the sign reversal, the negative number we multiply by
f, g | linear functions | | |
p | parameter | | | a given real number
:::

<<RACUN
neenacba: (x-1)/3-(x+2)/2>=x/6-1 | x | (-oo, -1]
neenacba: -2*x>=2 | x | (-oo, -1]
vrednost: (-1-1)/3-(-1+2)/2 | -7/6
vrednost: -1/6-1 | -7/6
enako: 11.7*x-4.2*x-1350 | 7.5*x-1350
neenacba: 7.5*x-1350>0 | x | (180, oo)
neenacba: 15/2*x-1350>=234/100*x | x | [11250/43, oo)
vrednost: 1350/5.16 | 261.63
vrednost: 7.5*262-1350 | 615
vrednost: 2.34*262 | 613.08
vrednost: 7.5*261-1350 | 607.5
vrednost: 2.34*261 | 610.74
neenacba: (x+7)/2>=(4*x-2)/3 | x | (-oo, 5]
vrednost: (5+7)/2 | 6
vrednost: (4*5-2)/3 | 6
neenacba: (x+7)/2>0 | x | (-7, oo)
neenacba: (4*x-2)/3>0 | x | (1/2, oo)
neenacba: (x+7)/2>=(4*x-2)/3+5/2 | x | (-oo, 2]
resi: (25-6*p)/5=2 | p | 5/2
neenacba: x+2<x | x | none
neenacba: x+2>x | x | (-oo, oo)
neenacba: 32*x<=250 | x | (-oo, 125/16]
neenacba: 0.3+0.2*x<=2.4 | x | (-oo, 21/2]
>>
