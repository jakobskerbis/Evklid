---
izvirnik: 5a6966295f37
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) The Matura tests equations, inequalities and systems with a parameter only at the Higher Level.*

At the end of the 16th century the French lawyer and royal adviser François Viète suggested something that seems obvious today: letters should stand not only for unknowns but also for known numbers. He wrote unknowns with vowels and given quantities with consonants. Before that, mathematicians solved each problem separately with its own numbers. With Viète's notation, one solution was valid for a whole family of problems.

Today we call such letters for a “known but not yet chosen” number **parameters**. You meet them at the doctor's too. The dose of a medicine depends on body mass, and the rate at which it is removed depends on the kidneys and the liver. The formula must hold for every patient. An inequality with a parameter hides a trap: even whether the inequality sign reverses can depend on the value of the parameter.

## Razlaga

Let us start with one patient and specific numbers, and only then move on to the general case.

**1. One patient from start to finish.** At the start a patient has $20\,\text{mg}$ of a medicine in the blood. An infusion supplies the medicine and the body removes it; in a simple model the amount changes by $a\,\text{mg}$ every hour. The medicine works as long as there is at least $12\,\text{mg}$ of it in the blood. So after $t$ hours the following must hold

$$20 + a t \ge 12$$

Say the amount decreases by $2\,\text{mg}$ every hour, so $a = -2$. We get $-2t \ge -8$. We divide by the negative number $-2$, so the sign reverses: $t \le 4$. The medicine works for $4$ hours.

For $a = 3$ (the supply prevails) we have $3t \ge -8$, so $t \ge -\dfrac{8}{3}$. This holds for every $t \ge 0$: the medicine works all the time. For $a = 0$ we get $0 \cdot t \ge -8$, which also always holds.

The same inequality required three different steps: division with the sign reversed, division without reversing it, and an inequality with no $t$ in it at all. The sign of the number $a$ decided which.

**2. In general: the inequality $ax > b$.** The letter $a$ is now a parameter. We may divide only by $a \neq 0$, and for negative $a$ the sign reverses:

| condition | solution |
|---|---|
| $a > 0$ | $x > \frac{b}{a}$ |
| $a < 0$ | $x < \frac{b}{a}$ (sign reversed) |
| $a = 0$, $b < 0$ | every $x \in \mathbb{R}$ |
| $a = 0$, $b \ge 0$ | no solution |

The last two rows follow from the inequality $0 > b$, in which $x$ does not appear at all: it holds either for all $x$ or for none. For the non-strict inequality $ax \ge b$ and $a = 0$ you check $0 \ge b$, so for $b = 0$ all real numbers form the solution.

Often the parameter is not on its own but in an expression. In $(m-1)x > 3$ the coefficient is $m - 1$: positive for $m > 1$, negative for $m < 1$, equal to $0$ at $m = 1$.

:::premisli
Ana wrote: “The solution of $(m-1)x > 3$ is $x > \dfrac{3}{m-1}$ for all $m \neq 1$.” Test her answer at $m = 0$ with $x = 0$. What do you notice?
---
At $m = 0$ the inequality is $-x > 3$; for $x = 0$ we get $0 > 3$, which is not true. But according to Ana's answer $x = 0$ would be a solution, since $0 > -3$. For $m < 1$ the coefficient is negative and the sign reverses: $x < \dfrac{3}{m-1}$.
:::

**3. Revision: an equation with a parameter.** From linear equations you already know that $ax = b$ has one solution $x = \dfrac{b}{a}$ for $a \neq 0$, none for $a = 0$ and $b \neq 0$, while for $a = 0$ and $b = 0$ every real number is a solution. In an equation there is no sign to reverse, but the case $a = 0$ is just as important.

Example: $(m^2 - 4)x = m - 2$. We factorise the coefficient: $(m-2)(m+2)x = m - 2$.

- For $m \neq 2$ and $m \neq -2$: $x = \dfrac{m-2}{(m-2)(m+2)} = \dfrac{1}{m+2}$.
- For $m = 2$: $0 \cdot x = 0$, every real number is a solution.
- For $m = -2$: $0 \cdot x = -4$, there is no solution.

**4. A system with a parameter.** Take the system

$$\begin{cases} y = mx + 1 \\ y = (m^2 - 2)x + m - 1 \end{cases}$$

First a specific case, $m = 1$: $y = x + 1$ and $y = -x$. We set them equal: $x + 1 = -x$, so $x = -\dfrac{1}{2}$ and $y = \dfrac{1}{2}$.

Now in general. We set the right-hand sides equal: $mx + 1 = (m^2 - 2)x + m - 1$. We collect the terms with $x$ on the left: $(m - m^2 + 2)x = m - 2$. We factorise the coefficient, $m - m^2 + 2 = -(m-2)(m+1)$, and get $-(m-2)(m+1)x = m - 2$. This is an equation with a parameter from the previous section.

- For $m \neq 2$ and $m \neq -1$: $x = -\dfrac{1}{m+1}$ and $y = mx + 1 = \dfrac{1}{m+1}$. One solution.
- For $m = 2$: $0 \cdot x = 0$. Both equations are $y = 2x + 1$: infinitely many solutions.
- For $m = -1$: $0 \cdot x = -3$. The lines $y = -x + 1$ and $y = -x - 2$ are parallel: there is no solution.

Check at $m = 1$: the formula gives $x = -\dfrac{1}{2}$ and $y = \dfrac{1}{2}$, the same as above. A check like this with a specific value of the parameter quickly catches a sign error.

The picture shows both lines. In the app you change the parameter $m$ with a slider:

:::risba graf
opis: The lines of the system: blue y = mx + 1 and orange dashed y = (m² − 2)x + m − 1. In the app the parameter m is changed with a slider from −3 to 3; the chosen value is m = {m}. At m = 1 the lines intersect at the point (−0.5, 0.5), at m = 2 they coincide, at m = −1 they are parallel.
x: -4 .. 4 | 1 | x
y: -4 .. 4 | 1 | y
enako: da
drsnik: m | -3 .. 3 | 1 | 1 | parameter m
f: m*x + 1 | modra
f: (m*m - 2)*x + m - 1 | oranžna črtkano
podnapis: The lines of the system at m = {m}
:::

When we combine the equations of the system into one equation $Ax = B$ (here $A = -(m-2)(m+1)$, $B = m - 2$), the number of solutions matches the position of the lines:

- $A \neq 0$: one solution, the lines intersect;
- $A = 0$, $B \neq 0$: no solution, the lines are parallel;
- $A = 0$, $B = 0$: infinitely many solutions, the lines coincide.

:::premisli
You could have found the special values $m = 2$ and $m = -1$ without setting the equations equal, just by looking at the equations of the system. How? And how do you then tell whether the lines coincide or are parallel?
---
The gradients are $m$ and $m^2 - 2$; they are equal when $m^2 - m - 2 = 0$, so at $m = 2$ and $m = -1$. At $m = 2$ the y-intercepts are equal too ($1$ and $1$), so the lines coincide and there are infinitely many solutions. At $m = -1$ the y-intercepts are $1$ and $-2$, so the lines are parallel and there is no solution.
:::

In the simulation below (“A system of two equations graphically”) set two lines with the same gradient. Notice that the point of intersection disappears, unless the lines coincide completely.

## Rešeni primeri

### Example 1: an inequality with a parameter

Solve the inequality $mx - 1 > 2x + 3$ for all values of the parameter $m$.

**Podatki:** inequality $mx - 1 > 2x + 3$, parameter $m \in \mathbb{R}$
**Iščemo:** the solution $x$ for each value of $m$

:::formula
$ax > b$: for $a > 0$ we have $x > \dfrac{b}{a}$, for $a < 0$ we have $x < \dfrac{b}{a}$, for $a = 0$ check $0 > b$
:::

**Rešitev:**

1. We collect the terms with $x$ on the left: $mx - 2x > 3 + 1$, so $(m - 2)x > 4$.
2. For $m > 2$ the coefficient is positive: $x > \dfrac{4}{m-2}$.
3. For $m < 2$ it is negative, so the sign reverses: $x < \dfrac{4}{m-2}$.
4. For $m = 2$: $0 \cdot x > 4$, which does not hold for any $x$.
5. Check at $m = 0$: $-2x > 4$ gives $x < -2$, the formula gives $\dfrac{4}{0 - 2} = -2$.
6. Answer: for $m > 2$ we have $x \in \left(\dfrac{4}{m-2}, \infty\right)$, for $m < 2$ we have $x \in \left(-\infty, \dfrac{4}{m-2}\right)$, for $m = 2$ there is no solution.

### Example 2: when the solution becomes all real numbers

Solve the inequality $ax + 3 \le x + a + 2$ for all values of the parameter $a$.

**Podatki:** inequality $ax + 3 \le x + a + 2$, parameter $a \in \mathbb{R}$
**Iščemo:** the solution $x$ for each value of $a$

:::formula
$ax \le b$: divide by a positive coefficient, reverse the sign for a negative one, solve the case $0$ separately
:::

**Rešitev:**

1. We rearrange: $ax - x \le a + 2 - 3$, so $(a - 1)x \le a - 1$.
2. For $a > 1$ we divide by the positive $a - 1$: $x \le 1$.
3. For $a < 1$ we divide by the negative $a - 1$ and reverse the sign: $x \ge 1$.
4. For $a = 1$: $0 \cdot x \le 0$, which holds for every $x$ (the inequality is not strict).
5. Answer: for $a > 1$ we have $x \in (-\infty, 1]$, for $a < 1$ we have $x \in [1, \infty)$, for $a = 1$ every real number is a solution.

Compare this with the equation $(a-1)x = a - 1$: there the solution is the same for all $a \neq 1$, namely $x = 1$. In the inequality, the sign of $a - 1$ decides on which side of $1$ the solutions lie.

### Example 3: a system in general form

For which values of the parameter $m$ does the system $x + my = 2$, $mx + 4y = 4$ have one solution, for which none and for which infinitely many? When there is one solution, express it in terms of $m$.

**Podatki:** $x + my = 2$, $mx + 4y = 4$, parameter $m \in \mathbb{R}$
**Iščemo:** the number of solutions depending on $m$, and the solution $(x, y)$ when there is one

:::formula
substitution: from the first equation $x = 2 - my$, substitute into the second; you get an equation $Ay = B$ with a parameter
:::

**Rešitev:**

1. From the first equation: $x = 2 - my$.
2. We substitute into the second: $m(2 - my) + 4y = 4$, so $(4 - m^2)y = 4 - 2m$.
3. We factorise: $(2 - m)(2 + m)y = 2(2 - m)$.
4. For $m \neq \pm 2$: $y = \dfrac{2}{m+2}$ and $x = 2 - \dfrac{2m}{m+2} = \dfrac{4}{m+2}$.
5. For $m = 2$: $0 \cdot y = 0$. The second equation $2x + 4y = 4$ is twice the first: the lines coincide, there are infinitely many solutions.
6. For $m = -2$: $0 \cdot y = 8$. The equations are $x - 2y = 2$ and $-2x + 4y = 4$, which after division by $-2$ is $x - 2y = -2$: parallel lines, no solution.
7. Check at $m = 0$: the system $x = 2$, $4y = 4$ has the solution $(2, 1)$, the formula gives $\left(\dfrac{4}{2}, \dfrac{2}{2}\right) = (2, 1)$.
8. Answer: for $m \neq \pm 2$ there is one solution $\left(\dfrac{4}{m+2}, \dfrac{2}{m+2}\right)$; for $m = 2$ there are infinitely many, for $m = -2$ there is none.

### Example 4: your turn

A patient has $30\,\text{mg}$ of a medicine in the blood. Every hour the amount changes by $a\,\text{mg}$. Above $45\,\text{mg}$ the medicine would be harmful. How long is the patient safe, depending on the value of $a$? How many hours is this at $a = 5$?

**Podatki:** initial amount $30\,\text{mg}$, change $a\,\text{mg}$ per hour, limit $45\,\text{mg}$, $t \ge 0$
**Iščemo:** the time $t$ when the amount is at most $45\,\text{mg}$, depending on $a$; the value at $a = 5$

:::formula
$30 + a t \le 45$
:::

**Rešitev:**

1. We rearrange: $a t \le 15$.
2. For $a \le 0$ we have $a t \le 0 < 15$ for every $t \ge 0$: the patient is safe all the time.
3. Now deal with $a > 0$ as well and substitute $a = 5$.

:::premisli
What do you get for $a > 0$, and how many hours is this at $a = 5$?
---
For $a > 0$ we divide by a positive number and the sign stays: $t \le \dfrac{15}{a}$. At $a = 5$ we have $t \le \dfrac{15}{5} = 3$: the patient is safe for $3$ hours.
:::

## Pogoste napake

- **“I divide by $m - 2$ and that's it.”** The sign stays only when the divisor is positive. Anyone who writes $x > \dfrac{4}{m-2}$ for all $m$ has exactly the opposite solutions for $m < 2$. Correction: deal with a positive and a negative coefficient separately.
- **Forgetting the case when the coefficient is $0$.** You must not divide by an expression with a parameter until you have excluded the values for which it is equal to $0$. Correction: first find these values and deal with those cases separately.
- **“$0 \cdot x > b$ never has a solution.”** Wrong: for $b < 0$ the inequality $0 > b$ holds for every $x$. Watch strictness too: $0 > 0$ is not true, $0 \ge 0$ is true.
- **“$0 = 0$ means $x = 0$.”** In a system or an equation, the equality $0 = 0$ says that every $x$ satisfies it (the lines coincide), not that $x = 0$. And $0 = 8$ means that there is no solution.
- **Cancelling without a condition.** Anyone who simply cancels $2 - m$ in $(2 - m)(2 + m)y = 2(2 - m)$ loses the case $m = 2$ with infinitely many solutions.

## Povzetek

- A **parameter** is a letter for a given but arbitrary number.
- We write the solution **case by case**, depending on the value of the parameter.

**The equation $ax = b$:**

| case | solutions |
|:-:|:-:|
| $a \neq 0$ | one |
| $a = 0$, $b \neq 0$ | none |
| $a = 0$, $b = 0$ | every $x \in \mathbb{R}$ |

**The inequality $ax > b$:**

| case | solution |
|:-:|:-:|
| $a > 0$ | $x > \frac{b}{a}$ |
| $a < 0$ | $x < \frac{b}{a}$ |
| $a = 0$ | all $x$ or none |

- For $a = 0$ we check $0 > b$: if it is true, all $x$ are solutions, otherwise none.
- Dividing by a negative number reverses the inequality sign.
- We reduce a **system** of two linear equations with a parameter to an equation $Ax = B$ with a parameter:

| solutions | lines |
|:-:|:-:|
| one | intersect |
| none | parallel |
| infinitely many | coincide |

- We check the result by substituting one specific value of the parameter.

## Ponovitev

**Formule**
- $ax > b$, $a > 0$: $x > \frac{b}{a}$; $a < 0$: $x < \frac{b}{a}$ (learn by heart)
- $ax > b$, $a = 0$: check $0 > b$ (all $x$ or none) (learn by heart)
- $ax = b$, $a \ne 0$: one solution $x = \frac{b}{a}$ (learn by heart)
- $0 \cdot x = b$: $b \ne 0$ none, $b = 0$ all $x \in \mathbb{R}$ (learn by heart)

**Postopek**
1. Rearrange into $ax = b$ or $ax > b$ (for a system into $Ax = B$).
2. Find the values of the parameter for which the coefficient $a$ is equal to $0$.
3. Substitute these values and solve directly.
4. Divide separately for $a > 0$ and $a < 0$; for $a < 0$ reverse the sign.
5. Write the solution case by case; check with one specific value.

**Pazi na**
- Divide by an expression with a parameter only after you have excluded the case $a = 0$.
- With a negative divisor the inequality sign reverses.
- $0 = 0$ means every $x$ (the lines coincide), while $0 = 8$ means no solution.

## Za maturo

### Question 1 (Higher Level): shorter structured question, 6 marks, Paper 1 (no calculator)

The inequality $m(x - 1) \ge 3x - 6$ is given, with the unknown $x$ and the real parameter $m$.

a) Solve the inequality for $m = 0$. (1 mark)
b) Solve the inequality for all values of the parameter $m$. (4 marks)
c) For which values of $m$ is the number $0$ a solution of the inequality? (1 mark)

**Rešitev:**

1. a) At $m = 0$ the inequality is $0 \ge 3x - 6$, so $3x \le 6$ and $x \le 2$, which is the interval $(-\infty, 2]$.
2. b) We rearrange: $mx - m \ge 3x - 6$, $mx - 3x \ge m - 6$, so $(m - 3)x \ge m - 6$.
3. b) For $m > 3$ the coefficient $m - 3$ is positive and the sign stays: $x \ge \dfrac{m - 6}{m - 3}$.
4. b) For $m < 3$ the coefficient is negative, so the sign reverses: $x \le \dfrac{m - 6}{m - 3}$.
5. b) For $m = 3$ we get $0 \cdot x \ge -3$, which holds for every $x$.
6. b) Check at $m = 0$: $\dfrac{0 - 6}{0 - 3} = 2$ and $x \le 2$, the same as in a). At $m = 4$: $4x - 4 \ge 3x - 6$ gives $x \ge -2$, and the formula gives $\dfrac{4 - 6}{4 - 3} = -2$.
7. c) We substitute $x = 0$: $m \cdot (0 - 1) \ge 0 - 6$, so $-m \ge -6$ and $m \le 6$.
8. Answer: a) $x \in (-\infty, 2]$; b) for $m > 3$ we have $x \in \left[\dfrac{m - 6}{m - 3}, \infty\right)$, for $m < 3$ we have $x \in \left(-\infty, \dfrac{m - 6}{m - 3}\right]$, for $m = 3$ every real number is a solution; c) $m \le 6$.

**Točkovanje:** a) 1 mark for $x \le 2$; b) 1 mark for $(m - 3)x \ge m - 6$, 1 mark for the case $m > 3$, 1 mark for the case $m < 3$ with the sign reversed, 1 mark for the case $m = 3$; c) 1 mark for $m \le 6$.

### Question 2 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The system of equations

$$\begin{cases} (m + 1)x + 2y = 3 \\ 4x + (m - 1)y = m \end{cases}$$

is given, with the unknowns $x$, $y$ and the real parameter $m$.

a) Solve the system for $m = 0$. (2 marks)
b) Eliminate $y$ from the system and show that $(m^2 - 9)x = m - 3$. (2 marks)
c) For which values of $m$ does the system have exactly one solution, for which none and for which infinitely many? For each case describe the position of the lines. (3 marks)
d) When there is only one solution, express it in terms of the parameter $m$. (2 marks)
e) When the system has exactly one solution, for which value of $m$ does this solution lie on the line $y = 2x$? (1 mark)

**Rešitev:**

1. a) At $m = 0$ the system is $x + 2y = 3$, $4x - y = 0$. From the second equation $y = 4x$; we substitute into the first: $9x = 3$, so $x = \dfrac{1}{3}$ and $y = \dfrac{4}{3}$.
2. b) We multiply the first equation by $m - 1$ and the second by $2$: $(m + 1)(m - 1)x + 2(m - 1)y = 3(m - 1)$ and $8x + 2(m - 1)y = 2m$.
3. b) We subtract the equations: $\big((m + 1)(m - 1) - 8\big)x = 3(m - 1) - 2m$, so $(m^2 - 9)x = m - 3$.
4. c) We factorise: $(m - 3)(m + 3)x = m - 3$. For $m \neq 3$ and $m \neq -3$ the coefficient is not equal to $0$, the system has exactly one solution and the lines intersect.
5. c) For $m = 3$ both equations are $4x + 2y = 3$: the lines coincide and there are infinitely many solutions.
6. c) For $m = -3$ the equations are $-2x + 2y = 3$ and $4x - 4y = -3$. The second, divided by $-2$, is $-2x + 2y = \dfrac{3}{2}$. The lines are parallel and distinct, so there is no solution (the equation from b) gives $0 \cdot x = -6$).
7. d) For $m \neq \pm 3$ we have $x = \dfrac{m - 3}{(m - 3)(m + 3)} = \dfrac{1}{m + 3}$.
8. d) From the first equation: $2y = 3 - \dfrac{m + 1}{m + 3} = \dfrac{3m + 9 - m - 1}{m + 3} = \dfrac{2m + 8}{m + 3}$, so $y = \dfrac{m + 4}{m + 3}$. The check at $m = 0$ gives $\left(\dfrac{1}{3}, \dfrac{4}{3}\right)$, the same as in a).
9. e) From $y = 2x$ it follows that $\dfrac{m + 4}{m + 3} = \dfrac{2}{m + 3}$, so $m + 4 = 2$ and $m = -2$, which is not an excluded value. Check: at $m = -2$ the solution is $(1, 2)$; indeed $-1 + 4 = 3$ and $4 - 6 = -2$.
10. Answer: a) $\left(\dfrac{1}{3}, \dfrac{4}{3}\right)$; c) for $m \neq \pm 3$ one solution (the lines intersect), for $m = 3$ infinitely many solutions (the lines coincide), for $m = -3$ none (the lines are parallel); d) $\left(\dfrac{1}{m + 3}, \dfrac{m + 4}{m + 3}\right)$; e) $m = -2$.

**Točkovanje:** a) 1 mark for the method (substitution or opposite coefficients), 1 mark for $\left(\dfrac{1}{3}, \dfrac{4}{3}\right)$; b) 1 mark for eliminating $y$ correctly, 1 mark for $(m^2 - 9)x = m - 3$; c) 1 mark for one solution at $m \neq \pm 3$ with lines that intersect, 1 mark for $m = 3$ (the lines coincide), 1 mark for $m = -3$ (the lines are parallel); d) 1 mark for $x = \dfrac{1}{m + 3}$, 1 mark for $y = \dfrac{m + 4}{m + 3}$; e) 1 mark for $m = -2$.

### Oral question 1

:::premisli
(Higher Level) Explain how we solve the linear inequality $ax > b$ in which $a$ is a parameter, and why we must distinguish three cases.
---
For $a > 0$ we divide both sides by a positive number, the sign stays and the solution is $x > \dfrac{b}{a}$. For $a < 0$ we divide by a negative number, so the sign reverses and the solution is $x < \dfrac{b}{a}$. For $a = 0$ we may not divide; the inequality becomes $0 > b$ and no longer contains the unknown. This inequality holds for every $x$ if $b < 0$, and for no $x$ if $b \ge 0$.
:::

### Oral question 2

:::premisli
(Higher Level) How is the number of solutions of a system of two linear equations in two unknowns connected with the position of the lines? Give an example of a system with a parameter that has no solution for some value of the parameter.
---
Each equation of the system represents a line in the plane, and the solutions of the system are the common points of the two lines. If the lines intersect, the system has exactly one solution; if they are parallel and distinct, there is no solution; if they coincide, there are infinitely many solutions. An example is the system $x + my = 1$, $x + y = 2$, which at $m = 1$ consists of the lines $x + y = 1$ and $x + y = 2$. These lines are parallel and distinct, so the system has no solution at $m = 1$.
:::

### Oral question 3

:::premisli
(Higher Level) Explain what the equalities $0 = 0$ and $0 = 5$ mean if you get them when solving an equation or a system with a parameter.
---
Both equalities arise when, for a special value of the parameter, the coefficient of the unknown is equal to $0$ and the unknown disappears. The equality $0 = 0$ is true for every value of the unknown, so every real number is a solution; for a system there are infinitely many solutions, because the lines coincide. The equality $0 = 5$ is not true for any value of the unknown, so the equation or the system has no solution; for a system the lines are parallel. It is wrong to conclude that $0 = 0$ means $x = 0$.
:::

## Drugače: Z analogijo

**An underground car park.** Floor $3$ is higher than floor $1$. But below ground, $-3$ is deeper than $-1$. Multiplying by $-1$ “mirrors” the floors $1$ and $3$ across $0$ to $-1$ and $-3$, and the order reverses. That is why the inequality sign reverses when we divide by a negative parameter. With a parameter we do not know in advance whether we are above or below ground, so we look at both cases.

**Two mountain paths.** Two straight paths can cross at one point, run parallel and never meet, or be one and the same path. The parameter is like a storm that shifts or turns one of the paths. For most values the paths still cross. Only at special values do they become parallel or coincide.

## Drugače: Bolj natančno

The lines $a_1 x + b_1 y = c_1$ and $a_2 x + b_2 y = c_2$ are parallel or coincide exactly when

$$a_1 b_2 = a_2 b_1$$

For $b_1 \neq 0$ and $b_2 \neq 0$ this is the same as $-\dfrac{a_1}{b_1} = -\dfrac{a_2}{b_2}$, that is, equal gradients; but the condition also covers vertical lines. In Example 3 we have $a_1 = 1$, $b_1 = m$, $a_2 = m$, $b_2 = 4$, and the condition $4 = m^2$ gives exactly $m = \pm 2$. Whether the lines are parallel or the same is then decided by the constant term. Later you will call the number $a_1 b_2 - a_2 b_1$ the determinant of the system.

For an inequality, the reason the sign reverses is this: if $a < 0$, we multiply the inequality $ax > b$ by the negative number $\dfrac{1}{a}$, and this reverses the order of all the numbers on the number line.

## Preveri se

? Three of these inequalities have the same set of solutions. Which is the exception?
- $-2x > 6$
~ You divide by $-2$ and reverse the sign: $x < -3$, the same as for the other two.
- $3x < -9$
~ You divide by the positive $3$, the sign stays: $x < -3$.
+ $-2x < 6$
- $-\dfrac{x}{3} > 1$
~ You multiply by $-3$ and reverse the sign: $x < -3$.
> The other three have the solution $x < -3$. In $-2x < 6$, division by $-2$ reverses the sign and gives $x > -3$.

? The picture shows the lines of the system $y = mx + 1$ and $y = -2x + 3$ at $m = 0$. The parameter $m$ changes only the gradient of the blue solid line $y = mx + 1$. For which $m$ does the system have no solution?
:::risba graf
opis: Blue horizontal line y = 1 (the system at m = 0) and orange dashed decreasing line y = −2x + 3. They intersect at the point (1, 1).
x: -2 .. 4 | 1 | x
y: -2 .. 4 | 1 | y
enako: da
f: 0*x + 1 | modra
f: -2*x + 3 | oranžna črtkano | -0,5 .. 2,5
točka: 1; 1 | (1, 1) | nad
:::
= -2 | 0
~ 0.5 | This is the condition for perpendicular lines ($k_1 k_2 = -1$). There is no solution when the lines are parallel: $k_1 = k_2$.
~ 2 | The gradient of the orange line is $-2$, not $2$.
~ 0 | At $m = 0$ (in the picture) the lines intersect at $(1, 1)$, so there is one solution.
> They are parallel at $m = -2$; the y-intercepts $1$ and $3$ are different, so the lines do not intersect and there is no solution.

? Jure solved the inequality $mx + 3 < 3x + m$ for all $m$:
**A** $mx - 3x < m - 3$
**B** $(m - 3)x < m - 3$
**C** for $m \neq 3$ we divide by $m - 3$ and get $x < 1$
**D** for $m = 3$ we get $0 < 0$, which is not true, so there is no solution
Which step is wrong?
- Step A
~ The terms $3x$ and $3$ are moved correctly, with the opposite sign.
- Step B
~ Taking out $x$ is correct: $mx - 3x = (m-3)x$.
+ Step C
- Step D
~ $0 < 0$ is indeed not true (the inequality is strict), so there is no solution. The step is correct.
> For $m < 3$, $m - 3$ is negative, so the sign reverses: $x > 1$. Correct: for $m > 3$ we have $x < 1$, for $m < 3$ we have $x > 1$.

? (no calculator) For which value of the parameter $m$ does the system $2x + my = 1$, $4x + 6y = 5$ have no solution?
= 3 | 0
~ -3 | The sign: the gradients are $-\dfrac{2}{m}$ and $-\dfrac{2}{3}$; they are equal at $m = 3$.
~ -1.33 | This is the condition for perpendicular lines. There is no solution when the lines are parallel.
~ 1.33 | The ratio is upside down. The condition is $2 \cdot 6 = 4 \cdot m$.
> $2 \cdot 6 = 4m$ gives $m = 3$. Then the first equation is $2x + 3y = 1$ and the second is $2x + 3y = \dfrac{5}{2}$: parallel lines, no solution.

? Put the steps for solving an inequality with a parameter in order.
1. Collect the terms with $x$ on the left and the others on the right.
2. Take out $x$ to get the form $ax > b$.
3. Find the values of the parameter for which $a = 0$.
4. Deal with $a > 0$ (the sign stays), $a < 0$ (the sign reverses) and $a = 0$ separately.
5. Write the solution for each case separately and check it with a specific value.
> First we rearrange the inequality, then we find out when the coefficient is $0$, and only then do we divide, separately for each sign.

<<RACUN
neenacba: 20-2*t>=12 | t | (-oo, 4]
neenacba: 3*t>=-8 | t | [-8/3, oo)
resi: (1^2-4)*x=1-2 | x | 1/3
enako: (m-2)/((m-2)*(m+2)) | 1/(m+2)
resi: y=x+1, y=-x | x, y | x=-1/2, y=1/2
enako: m-m^2+2 | -(m-2)*(m+1)
enako: m*(-1/(m+1))+1 | 1/(m+1)
resi: y=3*x+1, y=7*x+2 | x, y | x=-1/4, y=1/4
neenacba: 2*x>4 | x | (2, oo)
neenacba: -2*x>4 | x | (-oo, -2)
neenacba: 2*x<=2 | x | (-oo, 1]
neenacba: -x<=-1 | x | [1, oo)
enako: (2-m)*(2+m) | 4-m^2
enako: 2-2*m/(m+2) | 4/(m+2)
resi: x+3*y=2, 3*x+4*y=4 | x, y | x=4/5, y=2/5
resi: x=2, 4*y=4 | x, y | x=2, y=1
resi: x-2*y=2, -2*x+4*y=4 | x, y | none
neenacba: 30+5*t<=45 | t | (-oo, 3]
resi: -2*x+1=-2*x+3 | x | none
resi: 2*x+3*y=1, 4*x+6*y=5 | x, y | none
neenacba: -2*x<6 | x | (-3, oo)
neenacba: -x/3>1 | x | (-oo, -3)
neenacba: 0>=3*x-6 | x | (-oo, 2]
enako: m*(x-1)-(3*x-6) | (m-3)*x-(m-6)
neenacba: 4*(x-1)>=3*x-6 | x | [-2, oo)
neenacba: -m>=-6 | m | (-oo, 6]
resi: x+2*y=3, 4*x-y=0 | x, y | x=1/3, y=4/3
enako: (m+1)*(m-1)-8 | m^2-9
enako: 3*(m-1)-2*m | m-3
enako: (m-3)/(m^2-9) | 1/(m+3)
resi: -2*x+2*y=3, 4*x-4*y=-3 | x, y | none
enako: (3-(m+1)/(m+3))/2 | (m+4)/(m+3)
resi: (m+4)/(m+3)=2/(m+3) | m | -2
resi: -x+2*y=3, 4*x-3*y=-2 | x, y | x=1, y=2
resi: x+y=1, x+y=2 | x, y | none
>>

:::simboli
a | coefficient of the unknown (in Example 2 the parameter itself, for the medicine the change in $\text{mg}$ per hour) | | | its sign decides whether the inequality sign reverses
b | right-hand side of the equation or inequality | | | 
x | unknown | | | 
t | time from the start of observation | | h | 
y | second unknown of the system | | | 
m | parameter | | | a given but arbitrary real number
A, B | coefficient and right-hand side of the combined equation of the system | | | depend on the parameter
a_1, b_1, c_1 | coefficients and constant term of the first equation | | | 
a_2, b_2, c_2 | coefficients and constant term of the second equation | | | 
:::
