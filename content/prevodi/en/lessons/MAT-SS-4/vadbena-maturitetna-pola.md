---
izvirnik: 76265824396b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle. You have $20$ minutes left until the end of the paper, and in front of you are four questions about the weather. For each you know how many marks it brings and how much time it would take you:

| question | marks | time |
|---|---|---|
| A: rain | $2$ | $3$ min |
| B: temperature | $6$ | $10$ min |
| C: snow | $8$ | $18$ min |
| D: wind | $3$ | $4$ min |

You are not quite sure that you can do question C. Which questions do you answer to collect as many marks as possible? Try it before you read on.

C brings the most marks, but on its own it takes up $18$ minutes. No other question fits alongside it, and it is not even certain that you will finish it. A, B and D together take $3 + 10 + 4 = 17$ minutes and bring $2 + 6 + 3 = 11$ marks. So the richest question is not the best choice.

The Matura in mathematics does not measure only what you know. You write two papers of $90$ minutes each, and whoever has a plan collects more marks than a classmate with the same knowledge who gets stuck on the third question. Here you get that plan, and at the end you try it out on a complete Paper 1 and a complete Paper 2.

## Razlaga

**1. The structure of a paper.** Paper 1 lasts $90$ minutes and you write it without a calculator. Paper 2 also lasts $90$ minutes, and you may use a basic calculator in it. Each paper brings $40\,\%$ of the grade, and the oral exam the remaining $20\,\%$. Both come with a **formula sheet**, a sheet with formulas that you do not have to know by heart. Look at it during the school year, so that at the exam you know what you can find on it and what you cannot.

At Ordinary Level a paper has $60$ marks. The first part is $8$ **short questions** (each up to $3$ marks, $20$ in total). The second part is $6$ **shorter structured questions** (each $5$ to $8$ marks, $40$ in total). A structured question has parts a), b), c), which often build on one another. At Higher Level there are no short questions: besides the six shorter structured ones you also answer $2$ **structured questions** of $9$ to $11$ marks, again $60$ marks in total.

**2. How much time one mark has.** Divide the time of the paper in the same way as the marks are divided, and see how many minutes there are per mark in each part:

| part | marks | min |
|---|---|---|
| short | $20$ | $30$ |
| shorter | $40$ | $60$ |
| two long | $20$ | $30$ |
| whole paper | $60$ | $90$ |

(The “two long” ones are the structured questions of $9$ to $11$ marks, which you have only at Higher Level.)

In every row there is the same number of minutes per mark, $1.5$: $30 : 20 = 60 : 40 = 90 : 60 = 1.5$. This is the **minute-and-a-half rule**. A question with $k$ marks should take you approximately

$$m = 1.5 \cdot k$$

minutes. So a short question with $3$ marks has $4.5$ minutes, a structured one with $7$ marks $10.5$ minutes.

The rule has a gap: it leaves no time for reading through the paper and for checking. It is smarter to spend the first $5$ minutes on reading through and the last $10$ on checking. That leaves $90 - 15 = 75$ minutes for solving, which is $75 : 60 = 1.25$ minutes per mark.

:::risba stolpci
opis: Bar chart “Plan for an Ordinary Level paper”. The vertical axis shows minutes from 0 to 50 in steps of 5. Reading through the paper 5 minutes, short questions 25 minutes, structured questions 50 minutes, checking 10 minutes.
podnapis: Plan for an Ordinary Level paper (90 minutes in total)
os: minutes
korak: 5
stolpec: reading | 5
stolpec: short | 25
stolpec: structured | 50
stolpec: checking | 10
:::

**3. The order.** You may answer the questions on the paper in any order. In the first five minutes skim all of them and put a mark next to each: ✓ (I know how), ? (maybe), ✗ (no idea). First answer the questions with ✓, then those with ?, and only at the end try the questions with ✗.

While you work, the **skip rule** applies: if a question takes twice as much time as the minute-and-a-half rule gives it and you still cannot see the end, write down what you have, mark the question and move on. This is question C from the puzzle: it is not forbidden, it just comes last.

:::premisli
Short questions bring only a third of the marks. Why is it still smart to answer them before the structured ones?
---
Because the marks in them are the safest: they are short and often need one tool, so you rarely get stuck. When you have them behind you, you know how much time is left for the long questions, and you write without the fear of losing easy marks because of the clock.
:::

**4. How the examiner gives marks.** Look at how three solutions of the same short question “Solve the equation $\log_3 (x - 1) = 2$” (2 marks) are marked. The mark scheme gives $1$ mark for writing $x - 1 = 3^2$ and $1$ mark for $x = 10$.

- **Ana** writes $x - 1 = 9$, so $x = 10$: $2$ marks.
- **Bor** writes only “$x = 10$”: up to $1$ mark.
- **Cene** writes $x - 1 = 3^2$, so $x = 11$: $1$ mark.

What do you notice? The marks are given not for the final number but for the **steps**. The instructions on the paper require the path to the result to be clearly written down with intermediate calculations and conclusions, so Bor, with a correct result but no working, loses most of the marks or all of them. Cene made a mistake in the last calculation, but the set-up is correct and the examiner gives a mark for it.

The rules for writing follow from this:

- Write down the set-up (an equation, a formula with the data substituted), the intermediate results and the conclusion.
- In a word problem answer with a sentence and with a unit; answer the question that was asked (“at what time”, not “at $t = 6$”).
- In Paper 2 round as the question requires, and do not round intermediate results.
- If you have solved a question in two ways, clearly cross out the one that should not be marked.

:::premisli
In part a) you get a wrong result and use it in part b). Predict: have you lost all the marks for part b)?
---
Often not. If the method in b) is correct and you have used the wrong result from a) consistently, the examiner usually gives the marks for the method, but you lose the mark for the final result. So always carry on, even with a wrong a).
:::

**5. From words to a tool.** In Paper 1 every question connects two or three topics. Keywords from the first three years of secondary school (to the left of the arrow is what the text says, to the right the tool and how to write it):

- “intersection” → equation, $f(x) = g(x)$
- “$\log_a x$” → condition, $x > 0$
- “exact” → circle, $\sin 60° = \tfrac{\sqrt{3}}{2}$
- “perpendicular” → product, $\vec a \cdot \vec b = 0$
- “divisible” → remainder, $p(a) = 0$
- “pole” → fraction, $q(x) = 0$

The shorter labels: “circle” is the unit circle, “product” the dot product, “remainder” the remainder theorem (a polynomial $p$ is divisible by $x - a$ exactly when $p(a) = 0$), and $q$ is the denominator of the rational function.

**6. Checking, and when you get stuck.** In the last ten minutes check your results in three ways: substitute the solution into the original equation, check the conditions (root, logarithm, denominator) and judge whether the result makes sense (time and length are positive, probability is between $0$ and $1$). In a question where you do not know how to go on, write down the data, a formula from the formula sheet and the set-up; one mark is often given just for the set-up. Part b) can very often be solved even without part a).

In the simulation below (“Collection of simulations for the Matura”) choose “Quadratic function” in the “simulation” selector and set a = 1, p = 2 and q = −1. Read off the zeros $1$ and $3$ and the vertex $(2, -1)$: this is how you check, in practice, a result that you calculate by hand.

## Rešeni primeri

### Example 1 (easier): water lilies, short question, 3 marks, Paper 1

Water lilies cover $3\,\mathrm{m^2}$ of a pond. Every week the covered area triples. After how many weeks will the water lilies cover $243\,\mathrm{m^2}$?

**Podatki:** initial area $P_0 = 3\,\mathrm{m^2}$, ratio $q = 3$ per week, final area $P_n = 243\,\mathrm{m^2}$
**Iščemo:** the number of weeks $n$

:::formula
The areas after each week form a geometric sequence: $P_n = P_0 \cdot q^n$
:::

**Rešitev:** (geometric sequence + exponential equation)

1. The words “every week it triples” mean a geometric sequence with $q = 3$, so the equation is $3 \cdot 3^n = 243$. Examiner: $1$ mark for the set-up.
2. We divide by $3$: $3^n = 81 = 3^4$. Powers with the same base are equal when the exponents are equal, so $n = 4$. Examiner: $1$ mark.
3. Check: $3 \cdot 3^4 = 3 \cdot 81 = 243$.
4. Answer: the water lilies will cover $243\,\mathrm{m^2}$ after $4$ weeks. Examiner: $1$ mark for the answer with the right unit (weeks).

A student who writes the sequence $3$, $9$, $27$, $81$, $243$ and counts four steps also gets all three marks: every correct and clearly written path earns marks.

:::simboli
P_0 | initial covered area | | m^2 |
P_n | covered area after $n$ weeks | P_n = P_0 \cdot q^n | m^2 |
q | ratio (how many times the area increases in a week) | | – |
n | number of weeks | | – |
:::

### Example 2: an autumn day, shorter structured question, 7 marks, Paper 1

The air temperature on an autumn day between 6:00 and 18:00 is described by the function $T(t) = -\frac{1}{4}t^2 + 3t + 2$, where $t$ is the time in hours since 6:00 and $T$ is the temperature in $°\mathrm{C}$.

a) What is the temperature at 6:00 and at 18:00? (1 mark)
b) Use the derivative to determine when it is warmest and how many degrees it is then. (3 marks)
c) In which time interval is it warmer than $10\,°\mathrm{C}$? (3 marks)

**Podatki:** $T(t) = -\frac{1}{4}t^2 + 3t + 2$ in $°\mathrm{C}$, $t \in [0, 12]$ in hours since 6:00
**Iščemo:** $T(0)$ and $T(12)$; the time and value of the highest temperature; the interval in which $T > 10\,°\mathrm{C}$

:::formula
Greatest value: $T'(t) = 0$. Quadratic inequality: zeros, then the sign.
:::

**Rešitev:** (derivative + quadratic inequality)

1. a) $T(0) = 2$ and $T(12) = -36 + 36 + 2 = 2$, so at 6:00 and at 18:00 it is $2\,°\mathrm{C}$.
2. b) The derivative is $T'(t) = -\frac{1}{2}t + 3$. The equation $-\frac{1}{2}t + 3 = 0$ gives $t = 6$.
3. b) Before $t = 6$ the derivative is positive and after it negative, so there is a maximum there: $T(6) = -9 + 18 + 2 = 11$.
4. b) The time $t = 6$ means six hours after 6:00. It is warmest at 12:00, when it is $11\,°\mathrm{C}$.
5. c) The inequality $-\frac{1}{4}t^2 + 3t + 2 > 10$; we multiply by $-4$ and reverse the inequality sign: $t^2 - 12t + 32 < 0$.
6. c) The factorisation $(t - 4)(t - 8)$ gives the zeros $4$ and $8$. The parabola opens upwards, so it is negative between the zeros: $4 < t < 8$.
7. c) Answer: it is warmer than $10\,°\mathrm{C}$ between 10:00 and 14:00.

**Točkovanje:** a) $1$ mark; b) $1$ for the derivative, $1$ for $t = 6$, $1$ for “at 12:00, $11\,°\mathrm{C}$”; c) $1$ for the inequality $t^2 - 12t + 32 < 0$, $1$ for the zeros $4$ and $8$, $1$ for the interval from 10:00 to 14:00.

In b) Rok wrote “$t = 6$, it is warmest at 6:00”, and in c) he wrote only $4 < t < 8$ as the answer. By this mark scheme he gets $1 + 2 + 2 = 5$ out of $7$ marks. His calculations were correct, but he lost both of the last marks because he did not answer the question “when”.

:::simboli
T | air temperature | T(t) = -\frac{1}{4}t^2 + 3t + 2 | °C |
T' | derivative of the temperature with respect to time | | °C/h |
t | time in hours | | h |
:::

### Example 3 (harder): river level after a downpour, Paper 1

During a downpour the level of a river changes at a rate of $v(t) = 6t - t^2$ centimetres per hour, where $t$ is the time in hours since the start of the downpour. For how long does the level rise, and by how many centimetres does it go up in this time?

**Podatki:** rate of change of the water level $v(t) = 6t - t^2$ in $\mathrm{cm/h}$, time $t \geq 0$ in hours
**Iščemo:** how long the level rises and the rise of the water level $\Delta h$

:::formula
The water level rises where $v(t) > 0$. The rise: $\Delta h = \int_a^b v(t)\,dt$
:::

**Rešitev:** (quadratic function + definite integral)

1. The factorisation $v(t) = t(6 - t)$ has zeros $0$ and $6$. The parabola opens downwards, so $v(t) > 0$ between the zeros. The water level rises for $6$ hours.
2. The rise is the integral of the rate over time: $\Delta h = \int_0^6 (6t - t^2)\,dt$. This set-up alone is worth a mark in the mark scheme, even if you got stuck at the integration.
3. An antiderivative is $3t^2 - \frac{t^3}{3}$.
4. Substitute the limits and write the answer yourself, then check:

:::premisli
What is $\left[3t^2 - \frac{t^3}{3}\right]_0^6$, and by how much does the water level rise?
---
$3 \cdot 36 - \frac{216}{3} = 108 - 72 = 36$, the water level rises by $36\,\mathrm{cm}$. Does it make sense: the greatest rate is $v(3) = 9\,\mathrm{cm/h}$, so in six hours the rise is less than $6 \cdot 9 = 54\,\mathrm{cm}$. The result $36\,\mathrm{cm}$ is below this limit.
:::

:::simboli
v | rate of change of the water level | v(t) = 6t - t^2 | cm/h |
t | time in hours | | h |
\Delta h | rise of the water level | \Delta h = \int_a^b v(t)\,dt | cm |
a, b | limits of the integral (start and end time) | | h |
d | differential sign in the integral ($dt$) | | |
:::

## Pogoste napake

- **Working in order to the very end.** “I am on question 3 and I am staying on it until I solve it.” This way the clock eats up the easy marks at the end of the paper. Fix: the skip rule; after twice the time mark the question and come back at the end.
- **Only the result.** “The result is correct, so I get all the marks.” The marks are given for the steps, and without written working you can lose most of the marks or all of them. Fix: write down the set-up, the intermediate results and the conclusion.
- **An answer to a different question.** “I calculated $t = 6$, that is the answer.” The question asks “at what time”, so the last step is missing. Fix: before answering read the question once more and write a sentence with a unit.
- **A forgotten condition.** When you multiply by a denominator or work with logarithms, you may get a solution that does not solve the original equation. Fix: substitute every solution back or check the conditions.
- **“No a), no b).”** With a wrong or missing a), a student gives up on the whole question. Part b) is often independent, and you get marks for the method even with a wrong intermediate result. Fix: always try all the parts.

## Povzetek

- A paper lasts $90$ minutes.
- **Paper 1** is without a calculator, **Paper 2** with a basic calculator; both come with a formula sheet.
- **Ordinary Level:** $8$ short questions ($20$ marks in total) and $6$ shorter structured ones ($40$ in total).
- **Higher Level:** $6$ shorter structured questions and $2$ structured questions of $9$ to $11$ marks.
- **Minute-and-a-half rule:** a question with $k$ marks has approximately $1.5 \cdot k$ minutes.
- With $15$ minutes for reading through and checking you have $1.25$ minutes per mark.
- First skim the paper and answer the questions you know how to do.
- After twice the time skip the question and come back.
- **The marks are for the steps:** set-up, intermediate result, result, answer with a unit.
- A result without working can lose most of the marks or all of them.
- **Checking:** substitute back, check the conditions, judge whether it makes sense.
- When you get stuck, write down the set-up.

## Ponovitev

**Formule**
- paper: $90$ minutes, $60$ marks (learn by heart)
- a question with $k$ marks: approximately $1.5 \cdot k$ minutes (learn by heart)
- with $15$ minutes for reading through and checking: $1.25$ minutes per mark (learn by heart)
- marks = set-up + intermediate result + result + answer with a unit (learn by heart)

**Postopek**
1. Skim the whole paper.
2. First answer the questions you know how to do.
3. After twice the planned time mark the question, skip it and come back at the end.
4. In every question write down the set-up and the intermediate results.
5. Before answering read the question once more; answer in a sentence with a unit.
6. At the end check: substitute back, check the conditions, judge whether it makes sense.

**Pazi na**
- A result without working can lose most of the marks; write down the working.
- With denominators and logarithms substitute the solutions back or check the conditions.
- Always try all the parts; b) is often independent of a).

## Za maturo

Paper 1: $90$ minutes, no calculator, with a formula sheet. At Ordinary Level you answer Questions 1–14 ($60$ marks), at Higher Level Questions 9–16 ($60$ marks). For each mark you have approximately a minute and a half; start the clock when you begin.

### Question 1: short question, 2 marks, Paper 1 (no calculator)

Solve the equation $2^{3x - 1} = 4^{x + 1}$.

**Rešitev:** (powers + exponential equation)

1. $4^{x + 1} = (2^2)^{x + 1} = 2^{2x + 2}$, so we get the equation $2^{3x - 1} = 2^{2x + 2}$.
2. The bases are equal, so the exponents are equal: the equation $3x - 1 = 2x + 2$ gives $x = 3$.
3. Check: $2^8 = 256$ and $4^4 = 256$.
4. Answer: the solution is $x = 3$.

**Točkovanje:** $1$ mark for writing both sides as a power with base $2$, $1$ mark for $x = 3$.

### Question 2: short question, 3 marks, Paper 1 (no calculator)

Calculate the coordinates of the intersections of the graph of the function $f(x) = x^2 - 2x - 3$ with the graph of the linear function $g(x) = x + 1$.

**Rešitev:** (linear function + quadratic equation)

1. At an intersection the equation $x^2 - 2x - 3 = x + 1$ holds, so $x^2 - 3x - 4 = 0$.
2. The factorisation $(x - 4)(x + 1) = 0$ gives $x_1 = 4$ and $x_2 = -1$.
3. $g(4) = 5$ and $g(-1) = 0$.
4. Answer: the intersections are $A(4, 5)$ and $B(-1, 0)$.

**Točkovanje:** $1$ mark for the equation $x^2 - 3x - 4 = 0$, $1$ mark for the x-coordinates $4$ and $-1$, $1$ mark for both points.

### Question 3: short question, 2 marks, Paper 1 (no calculator)

Calculate the exact value of the expression $\dfrac{\sin 120°}{1 - \cos 150°}$. Write the result without a root in the denominator.

**Rešitev:** (trigonometric functions of any angle + roots)

1. $\sin 120° = \sin 60° = \frac{\sqrt{3}}{2}$ and $\cos 150° = -\cos 30° = -\frac{\sqrt{3}}{2}$.
2. The expression is $\dfrac{\frac{\sqrt{3}}{2}}{1 + \frac{\sqrt{3}}{2}} = \dfrac{\sqrt{3}}{2 + \sqrt{3}}$.
3. We multiply top and bottom by $2 - \sqrt{3}$: $\dfrac{\sqrt{3}\,(2 - \sqrt{3})}{4 - 3} = 2\sqrt{3} - 3$.
4. Answer: the value of the expression is $2\sqrt{3} - 3$.

**Točkovanje:** $1$ mark for the values $\sin 120°$ and $\cos 150°$, $1$ mark for the rationalised result $2\sqrt{3} - 3$.

### Question 4: short question, 3 marks, Paper 1 (no calculator)

The polynomial $p(x) = x^3 + ax^2 - 4x - 4$ is divisible by $x - 2$. Find $a$ and all the zeros of the polynomial $p$.

**Rešitev:** (polynomials + factorisation)

1. The polynomial is divisible by $x - 2$, so the equation $p(2) = 0$ holds: $8 + 4a - 8 - 4 = 0$, so $a = 1$.
2. $p(x) = x^3 + x^2 - 4x - 4 = x^2(x + 1) - 4(x + 1) = (x + 1)(x^2 - 4)$.
3. $p(x) = (x + 1)(x - 2)(x + 2)$.
4. Answer: $a = 1$, the zeros are $-2$, $-1$ and $2$.

**Točkovanje:** $1$ mark for $a = 1$, $1$ mark for the factorisation (or Horner's method), $1$ mark for all three zeros.

:::simboli
p | polynomial | p(x) = x^3 + ax^2 - 4x - 4 | |
a | coefficient of $x^2$ in the polynomial | | – |
:::

### Question 5: short question, 2 marks, Paper 1 (no calculator)

In an arithmetic sequence $a_3 = 7$ and $a_8 = 22$. Calculate the first term and the common difference of the sequence.

**Rešitev:** (arithmetic sequence + system of linear equations)

1. From $a_n = a_1 + (n - 1)d$ we get the system $a_1 + 2d = 7$ and $a_1 + 7d = 22$.
2. We subtract the first equation from the second: $5d = 15$, $d = 3$; then $a_1 = 7 - 6 = 1$.
3. Answer: $a_1 = 1$ and $d = 3$.

**Točkovanje:** $1$ mark for the system of equations, $1$ mark for $a_1 = 1$ and $d = 3$.

:::simboli
a_n | general ($n$-th) term of the sequence | a_n = a_1 + (n - 1)d | – |
a_1 | first term of the sequence | | – |
a_3 | third term of the sequence | a_3 = a_1 + 2d | – |
a_8 | eighth term of the sequence | a_8 = a_1 + 7d | – |
d | common difference of the sequence | d = a_{n+1} - a_n | – |
n | position of the term in the sequence | | – |
:::

### Question 6: short question, 3 marks, Paper 1 (no calculator)

For which values of the parameter $m$ are the vectors $\vec a = (m, 2, -1)$ and $\vec b = (m, m, 8)$ perpendicular?

**Rešitev:** (dot product + quadratic equation)

1. The vectors are perpendicular exactly when $\vec a \cdot \vec b = 0$.
2. $\vec a \cdot \vec b = m^2 + 2m - 8$, so we solve the equation $m^2 + 2m - 8 = 0$.
3. The factorisation $(m + 4)(m - 2) = 0$ gives $m = -4$ or $m = 2$.
4. Check for $m = 2$: $4 + 4 - 8 = 0$.
5. Answer: the vectors are perpendicular for $m = -4$ and for $m = 2$.

**Točkovanje:** $1$ mark for the condition $\vec a \cdot \vec b = 0$, $1$ mark for the equation $m^2 + 2m - 8 = 0$, $1$ mark for both solutions.

:::simboli
m | parameter (the real number we are looking for) | | – |
\vec a, \vec b | given vectors | | |
:::

### Question 7: short question, 2 marks, Paper 1 (no calculator)

Calculate the limit $\lim\limits_{x \to 3} \dfrac{x^2 - 9}{x^2 - 3x}$.

**Rešitev:** (factorisation + limit of a function)

1. Substituting $x = 3$ gives $\frac{0}{0}$, so we factorise the numerator and the denominator: $\dfrac{(x - 3)(x + 3)}{x(x - 3)} = \dfrac{x + 3}{x}$ for $x \neq 3$ and $x \neq 0$.
2. $\lim\limits_{x \to 3} \dfrac{x + 3}{x} = \dfrac{6}{3} = 2$.
3. Answer: the limit is $2$.

**Točkovanje:** $1$ mark for factorising and cancelling, $1$ mark for the limit $2$.

### Question 8: short question, 3 marks, Paper 1 (no calculator)

From the digits $1$, $2$, $3$, $4$ and $5$ we form four-digit numbers in which no digit is repeated.

a) How many such numbers are there altogether? (1 mark)
b) How many of them are divisible by $4$? (2 marks)

**Rešitev:** (combinatorics + divisibility)

1. a) We choose the first digit in $5$ ways, the second in $4$, the third in $3$, the fourth in $2$: $5 \cdot 4 \cdot 3 \cdot 2 = 120$.
2. b) A number is divisible by $4$ if the two-digit number formed by its last two digits is divisible by $4$. From the given digits without repetition these are $12$, $24$, $32$ and $52$: four endings.
3. b) For each ending we choose the first two digits from the remaining three in $3 \cdot 2 = 6$ ways, $4 \cdot 6 = 24$ altogether.
4. Answer: there are $120$ numbers altogether, and $24$ of them are divisible by $4$.

**Točkovanje:** a) $1$ mark for $120$; b) $1$ mark for the four endings, $1$ mark for $24$.

### Question 9: shorter structured question, 6 marks, Paper 1 (no calculator)

The function $f(x) = \log_2 (x + 2)$ is given.

a) Write down the domain of the function $f$ and calculate its zero. (2 marks)
b) Solve the equation $\log_2 (x + 2) + \log_2 (x - 2) = 5$. (3 marks)
c) For which $x$ is $f(x) < 3$? (1 mark)

**Rešitev:** (logarithmic function + quadratic equation + linear inequality)

1. a) The argument must be positive: $x + 2 > 0$, so $D_f = (-2, \infty)$.
2. a) Zero: $\log_2 (x + 2) = 0$ means $x + 2 = 1$, so $x = -1$.
3. b) The condition for both logarithms is $x > 2$. The sum of logarithms is the logarithm of the product: $\log_2 \big((x + 2)(x - 2)\big) = 5$, so the equation is $x^2 - 4 = 32$.
4. b) $x^2 = 36$, $x = 6$ or $x = -6$. The solution $x = -6$ does not satisfy the condition $x > 2$.
5. b) Check: $\log_2 8 + \log_2 4 = 3 + 2 = 5$.
6. c) The function $\log_2$ is increasing, so from $\log_2 (x + 2) < 3$ it follows that $0 < x + 2 < 8$, that is $-2 < x < 6$.
7. Answer: $D_f = (-2, \infty)$, zero $x = -1$; the solution of the equation is $x = 6$; $f(x) < 3$ for $x \in (-2, 6)$.

**Točkovanje:** a) $1$ mark for the domain, $1$ mark for the zero; b) $1$ mark for the equation $x^2 - 4 = 32$, $1$ mark for $\pm 6$, $1$ mark for rejecting $-6$ and for the solution $x = 6$; c) $1$ mark for the interval $(-2, 6)$.

### Question 10: shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = \dfrac{2x^2 - 2}{x^2 - 4}$ is given.

a) Calculate the zeros, the poles and the y-intercept of the function $f$. (3 marks)
b) Write the equation of the horizontal asymptote and show that the graph of the function does not cross it. (2 marks)
c) For which $x$ is $f(x) = \frac{5}{2}$? (2 marks)

**Rešitev:** (factorisation + rational function + rational equation)

1. a) We factorise: $f(x) = \dfrac{2(x - 1)(x + 1)}{(x - 2)(x + 2)}$. The zeros are $-1$ and $1$, the poles are $-2$ and $2$.
2. a) The y-intercept: $f(0) = \dfrac{-2}{-4} = \dfrac{1}{2}$.
3. b) The numerator and the denominator have the same degree, so the horizontal asymptote is $y = \frac{2}{1} = 2$.
4. b) An intersection with the asymptote would solve the equation $2x^2 - 2 = 2(x^2 - 4)$, that is $-2 = -8$, which is not true. The graph does not cross the asymptote.
5. c) The condition is $x \neq \pm 2$. We multiply the equation $\frac{2x^2 - 2}{x^2 - 4} = \frac{5}{2}$ by $2(x^2 - 4)$: $4x^2 - 4 = 5x^2 - 20$, so $x^2 = 16$.
6. c) The solutions $x = -4$ and $x = 4$ satisfy the condition. Check: $f(4) = \frac{30}{12} = \frac{5}{2}$.
7. Answer: zeros $\pm 1$, poles $\pm 2$, y-intercept $\frac{1}{2}$; asymptote $y = 2$; $f(x) = \frac{5}{2}$ for $x = -4$ and $x = 4$.

**Točkovanje:** a) $1$ mark for the zeros, $1$ mark for the poles, $1$ mark for the y-intercept; b) $1$ mark for $y = 2$, $1$ mark for the justification; c) $1$ mark for the equation $x^2 = 16$ (or equivalent), $1$ mark for both solutions with the condition checked.

### Question 11: shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = x^3 - 3x^2 - 9x + 5$ is given.

a) Calculate the stationary points of the function $f$ and determine their type. (4 marks)
b) Write down the intervals on which the function $f$ is increasing. (1 mark)
c) Write the equation of the tangent to the graph of the function $f$ at the point with x-coordinate $x_0 = 0$. (2 marks)

**Rešitev:** (polynomial + derivative + quadratic equation)

1. a) $f'(x) = 3x^2 - 6x - 9 = 3(x^2 - 2x - 3) = 3(x - 3)(x + 1)$; the equation $f'(x) = 0$ has the solutions $-1$ and $3$.
2. a) $f(-1) = -1 - 3 + 9 + 5 = 10$ and $f(3) = 27 - 27 - 27 + 5 = -22$.
3. a) The derivative is positive for $x < -1$, negative between $-1$ and $3$ and positive for $x > 3$. The point $(-1, 10)$ is a local maximum, $(3, -22)$ a local minimum.
4. b) The function is increasing on $(-\infty, -1)$ and on $(3, \infty)$.
5. c) $f(0) = 5$ and $f'(0) = -9$, so the tangent is $y = -9x + 5$.
6. Answer: maximum $(-1, 10)$, minimum $(3, -22)$; increasing on $(-\infty, -1)$ and $(3, \infty)$; tangent $y = -9x + 5$.

**Točkovanje:** a) $1$ mark for the derivative, $1$ mark for the zeros of the derivative, $1$ mark for the y-coordinates $10$ and $-22$, $1$ mark for the type of both points; b) $1$ mark; c) $1$ mark for $f'(0) = -9$, $1$ mark for the equation of the tangent.

### Question 12: shorter structured question, 6 marks, Paper 1 (no calculator)

A forester plants young spruces in rows. He plants $2$ spruces in the first row, and in each following row $3$ more than in the previous one.

a) How many spruces does he plant in the tenth row? (1 mark)
b) Show that in the first $n$ rows there are $\dfrac{n(3n + 1)}{2}$ spruces in total. (2 marks)
c) The forester has $155$ seedlings and uses all of them. How many rows does he plant? (3 marks)

**Rešitev:** (arithmetic sequence + quadratic equation)

1. a) The numbers of spruces in the rows form an arithmetic sequence with $a_1 = 2$ and $d = 3$: $a_{10} = 2 + 9 \cdot 3 = 29$.
2. b) $S_n = \frac{n}{2}\big(2a_1 + (n - 1)d\big) = \frac{n}{2}(4 + 3n - 3) = \frac{n(3n + 1)}{2}$.
3. c) The equation $\frac{n(3n + 1)}{2} = 155$ gives $3n^2 + n - 310 = 0$.
4. c) The discriminant is $1 + 12 \cdot 310 = 3721 = 61^2$, so $n = \frac{-1 \pm 61}{6}$: $n = 10$ or $n = -\frac{31}{3}$.
5. c) The number of rows is a natural number, so $n = 10$. Check: $\frac{10 \cdot 31}{2} = 155$.
6. Answer: there are $29$ spruces in the tenth row, and with $155$ seedlings the forester plants $10$ rows.

**Točkovanje:** a) $1$ mark; b) $1$ mark for the sum formula with $a_1$ and $d$ substituted, $1$ mark for simplifying; c) $1$ mark for the quadratic equation, $1$ mark for the solutions, $1$ mark for choosing $n = 10$ with an answer.

:::simboli
a_1 | number of spruces in the first row (first term) | | – |
a_{10} | number of spruces in the tenth row | a_{10} = a_1 + 9d | – |
d | how many more spruces each next row has (common difference) | | – |
n | number of rows | | – |
S_n | total number of spruces in the first $n$ rows | S_n = \frac{n}{2}\big(2a_1 + (n - 1)d\big) | – |
:::

### Question 13: shorter structured question, 7 marks, Paper 1 (no calculator)

The points $A(1, 2, 0)$, $B(2, 3, 0)$ and $C(1, 3, 1)$ are given.

a) Write down the vectors $\vec{AB}$ and $\vec{AC}$ and calculate their lengths. (2 marks)
b) Calculate the angle $\alpha$ between the vectors $\vec{AB}$ and $\vec{AC}$. (2 marks)
c) Show that the triangle $ABC$ is equilateral. (1 mark)
d) Find the point $D$ such that the quadrilateral $ABDC$ is a parallelogram. (2 marks)

**Rešitev:** (vectors + dot product + trigonometric functions of special angles)

1. a) $\vec{AB} = (1, 1, 0)$ and $\vec{AC} = (0, 1, 1)$; $|\vec{AB}| = |\vec{AC}| = \sqrt{2}$.
2. b) $\cos \alpha = \dfrac{\vec{AB} \cdot \vec{AC}}{|\vec{AB}|\,|\vec{AC}|} = \dfrac{1}{\sqrt{2} \cdot \sqrt{2}} = \dfrac{1}{2}$, so $\alpha = 60°$.
3. c) $\vec{BC} = (-1, 0, 1)$ and $|\vec{BC}| = \sqrt{2}$: all three sides have length $\sqrt{2}$.
4. d) In the parallelogram $ABDC$ we have $\vec{CD} = \vec{AB}$, so $D = C + \vec{AB} = (2, 4, 1)$.
5. Answer: $\vec{AB} = (1, 1, 0)$, $\vec{AC} = (0, 1, 1)$, both lengths $\sqrt{2}$; $\alpha = 60°$; the triangle is equilateral; $D(2, 4, 1)$.

**Točkovanje:** a) $1$ mark for the vectors, $1$ mark for the lengths; b) $1$ mark for $\cos \alpha = \frac{1}{2}$, $1$ mark for $60°$; c) $1$ mark; d) $1$ mark for $\vec{CD} = \vec{AB}$ (or $\vec{BD} = \vec{AC}$), $1$ mark for $D(2, 4, 1)$.

:::simboli
\alpha | angle between the vectors $\vec{AB}$ and $\vec{AC}$ | | ° |
:::

### Question 14: shorter structured question, 7 marks, Paper 1 (no calculator)

The expression $\left(x^2 - \dfrac{2}{x}\right)^6$, $x \neq 0$ is given.

a) Write the general term of the expansion so that the variable $x$ appears in it in a single power. (2 marks)
b) Calculate the term of the expansion that does not contain $x$. (2 marks)
c) Calculate the coefficient of $x^3$. (2 marks)
d) Calculate the sum of all the coefficients of the expansion. (1 mark)

**Rešitev:** (binomial theorem + powers)

1. a) $\binom{6}{k} (x^2)^{6 - k} \left(-\frac{2}{x}\right)^k = \binom{6}{k} (-2)^k x^{12 - 3k}$ for $k = 0, 1, \ldots, 6$.
2. b) Without $x$: the equation $12 - 3k = 0$ gives $k = 4$; the term is $\binom{6}{4} \cdot 16 = 15 \cdot 16 = 240$.
3. c) For $x^3$: the equation $12 - 3k = 3$ gives $k = 3$; the coefficient is $\binom{6}{3} \cdot (-8) = 20 \cdot (-8) = -160$.
4. d) We get the sum of the coefficients at $x = 1$: $(1 - 2)^6 = 1$.
5. Answer: general term $\binom{6}{k} (-2)^k x^{12 - 3k}$; the term without $x$ is $240$; the coefficient of $x^3$ is $-160$; the sum of the coefficients is $1$.

**Točkovanje:** a) $1$ mark for the binomial theorem, $1$ mark for the power $x^{12 - 3k}$; b) $1$ mark for $k = 4$, $1$ mark for $240$; c) $1$ mark for $k = 3$, $1$ mark for $-160$; d) $1$ mark.

:::simboli
k | index of the term in the expansion, from $0$ to $6$ | | – | the first term has $k = 0$
:::

### Question 15 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The functions $f(x) = \sin x$ and $g(x) = \sin 2x$ are given on the interval $[0, \pi]$.

a) Solve the equation $\sin 2x = \sin x$ on the interval $[0, \pi]$. (3 marks)
b) On which part of the interval $[0, \pi]$ does the graph of the function $g$ lie above the graph of the function $f$? (2 marks)
c) Calculate the area of the region enclosed by the graphs of the functions $f$ and $g$ on the interval $[0, \pi]$. (5 marks)

**Rešitev:** (double-angle formulas + trigonometric equation + definite integral)

1. a) With the double angle we get the equation $2 \sin x \cos x = \sin x$, so $\sin x\,(2 \cos x - 1) = 0$. We do not divide the equation by $\sin x$, because we would lose solutions.
2. a) On $[0, \pi]$ the equation $\sin x = 0$ gives the solutions $x = 0$ and $x = \pi$, and the equation $\cos x = \frac{1}{2}$ gives $x = \frac{\pi}{3}$.
3. b) The difference is $g(x) - f(x) = \sin x\,(2 \cos x - 1)$. On $(0, \pi)$ we have $\sin x > 0$, so the difference has the sign of the expression $2 \cos x - 1$: positive for $0 < x < \frac{\pi}{3}$ and negative for $\frac{\pi}{3} < x < \pi$.
4. b) The graph of the function $g$ lies above the graph of the function $f$ on the interval $\left(0, \frac{\pi}{3}\right)$.
5. c) We divide the region into two parts, $S = S_1 + S_2$. Here $S_1 = \int_0^{\pi/3} (\sin 2x - \sin x)\,dx$ and $S_2 = \int_{\pi/3}^{\pi} (\sin x - \sin 2x)\,dx$.
6. c) An antiderivative of $\sin 2x - \sin x$ is $F(x) = -\frac{1}{2} \cos 2x + \cos x$, and of $\sin x - \sin 2x$ it is $-F(x)$.
7. c) $F\left(\frac{\pi}{3}\right) = \frac{1}{4} + \frac{1}{2} = \frac{3}{4}$, $F(0) = -\frac{1}{2} + 1 = \frac{1}{2}$ and $F(\pi) = -\frac{1}{2} - 1 = -\frac{3}{2}$.
8. c) $S_1 = \frac{3}{4} - \frac{1}{2} = \frac{1}{4}$ and $S_2 = \frac{3}{4} + \frac{3}{2} = \frac{9}{4}$.
9. c) $S = \frac{1}{4} + \frac{9}{4} = \frac{5}{2}$.
10. Answer: the solutions of the equation are $0$, $\frac{\pi}{3}$ and $\pi$; the graph of $g$ lies above the graph of $f$ on $\left(0, \frac{\pi}{3}\right)$; the area of the region is $\frac{5}{2}$.

**Točkovanje:** a) $1$ mark for $\sin x\,(2 \cos x - 1) = 0$, $1$ mark for $0$ and $\pi$, $1$ mark for $\frac{\pi}{3}$; b) $1$ mark for the sign of the difference $g - f$, $1$ mark for the interval $\left(0, \frac{\pi}{3}\right)$; c) $1$ mark for splitting into two integrals with the right order of the functions, $1$ mark for the antiderivative, $1$ mark for $S_1 = \frac{1}{4}$, $1$ mark for $S_2 = \frac{9}{4}$, $1$ mark for $S = \frac{5}{2}$.

:::simboli
S | area of the region between the graphs | S = S_1 + S_2 | |
S_1 | area of the left part (where the graph of $g$ is on top) | | |
S_2 | area of the right part (where the graph of $f$ is on top) | | |
F | antiderivative of the difference $g - f$ | F(x) = -\frac{1}{2}\cos 2x + \cos x | |
d | differential sign in the integral ($dx$) | | |
:::

### Question 16 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The sequence with general term $a_n = \dfrac{2n + 1}{n + 3}$, $n \in \mathbb{N}$ is given.

a) Calculate the limit of the sequence. (2 marks)
b) Prove that the sequence is increasing. (3 marks)
c) Show that the sequence is bounded, and write down its greatest lower bound and one upper bound. (2 marks)
d) From which term onwards do the terms of the sequence differ from the limit by less than $0.01$? (3 marks)

**Rešitev:** (sequences + limit + algebraic fractions and an inequality)

1. a) We divide the numerator and the denominator by $n$: $a_n = \dfrac{2 + \frac{1}{n}}{1 + \frac{3}{n}}$, so the limit is $2$.
2. b) $a_{n+1} - a_n = \dfrac{2n + 3}{n + 4} - \dfrac{2n + 1}{n + 3}$. Over the common denominator $(n + 3)(n + 4)$ the numerator is $(2n + 3)(n + 3) - (2n + 1)(n + 4)$.
3. b) The numerator is $(2n^2 + 9n + 9) - (2n^2 + 9n + 4) = 5$, so $a_{n+1} - a_n = \dfrac{5}{(n + 3)(n + 4)} > 0$ for every $n$.
4. c) The sequence is increasing, so its greatest lower bound is the first term $a_1 = \frac{3}{4}$.
5. c) The form $a_n = 2 - \dfrac{5}{n + 3}$ shows that $a_n < 2$ for every $n$: $2$ is an upper bound.
6. d) $|a_n - 2| = \dfrac{5}{n + 3}$, we require $\dfrac{5}{n + 3} < \dfrac{1}{100}$, so $n + 3 > 500$ and $n > 497$.
7. d) For $n = 497$ the difference is exactly $\frac{5}{500} = 0.01$, which is not less than $0.01$.
8. Answer: the limit is $2$; the sequence is increasing; $\frac{3}{4} \leq a_n < 2$; from the $498$th term onwards the difference from the limit is less than $0.01$.

**Točkovanje:** a) $1$ mark for the method, $1$ mark for the limit $2$; b) $1$ mark for the difference $a_{n+1} - a_n$, $1$ mark for the numerator $5$, $1$ mark for the conclusion; c) $1$ mark for the lower bound $\frac{3}{4}$, $1$ mark for the upper bound $2$ with a justification; d) $1$ mark for the inequality $\frac{5}{n + 3} < \frac{1}{100}$, $1$ mark for $n > 497$, $1$ mark for the answer $498$.

Paper 2: $90$ minutes, with a basic calculator (no graphic or programmable one) and with a formula sheet. At Ordinary Level you answer Questions 17–30 ($60$ marks: $8$ short ones for $20$ and $6$ shorter structured ones for $40$), at Higher Level Questions 25–32 ($60$ marks). Keep intermediate results unrounded in the calculator and round only the final result, in the way the question requires.

:::simboli
a_n | general ($n$-th) term of the sequence | a_n = \frac{2n + 1}{n + 3} | – |
a_{n+1} | the term after $a_n$ | | – |
a_1 | first term of the sequence | | – |
n | position of the term in the sequence | | – |
:::

### Question 17: short question, 3 marks, Paper 2 (with a calculator)

A ladder $4.5\,\text{m}$ long is leaning against a vertical wall. Its lower end is on horizontal ground $1.4\,\text{m}$ from the wall. Calculate the angle between the ladder and the ground (round to a tenth of a degree) and the height the ladder reaches on the wall (round to the nearest centimetre).

**Rešitev:**

1. The ladder, the ground and the wall form a right-angled triangle with hypotenuse $4.5\,\text{m}$ and a shorter side along the ground $1.4\,\text{m}$ (triangle and Pythagoras' theorem + trigonometric functions in a right-angled triangle).
2. The angle $\alpha$ at the ground: $\cos \alpha = \dfrac{1.4}{4.5} = 0.3111\ldots$, so $\alpha = 71.873\ldots^\circ \approx 71.9^\circ$.
3. Height: $h = \sqrt{4.5^2 - 1.4^2} = \sqrt{18.29} = 4.2766\ldots\,\text{m} \approx 4.28\,\text{m}$.
4. Answer: the ladder makes an angle of approximately $71.9^\circ$ with the ground and reaches a height of approximately $4.28\,\text{m}$.

**Točkovanje:** 1 mark for writing $\cos \alpha = \frac{1.4}{4.5}$ (or equivalent), 1 mark for the angle $71.9^\circ$ and 1 mark for the height $4.28\,\text{m}$.

:::simboli
\alpha | angle between the ladder and the ground | | ° |
h | height that the ladder reaches | | m |
:::

### Question 18: short question, 2 marks, Paper 2 (with a calculator)

In the year $2020$ a town had $12\,400$ inhabitants, and in $2025$ it had $13\,900$. Assume that the number of inhabitants grows exponentially according to the law $N(t) = 12\,400 \cdot a^t$, where $t$ is the number of years since $2020$. Calculate $a$ (round to five decimal places) and predict the number of inhabitants in $2035$ (round to a whole number).

**Rešitev:**

1. From $N(5) = 13\,900$ we get $12\,400 \cdot a^5 = 13\,900$, so $a^5 = \dfrac{13\,900}{12\,400} = 1.12096\ldots$ (exponential function + roots).
2. $a = \sqrt[5]{1.12096\ldots} = 1.023101\ldots \approx 1.02310$.
3. The year $2035$ is $t = 15$: $N(15) = 12\,400 \cdot a^{15} = 17\,466.3\ldots \approx 17\,466$.
4. Answer: $a \approx 1.02310$, in $2035$ the town will have approximately $17\,466$ inhabitants.

**Točkovanje:** 1 mark for $a \approx 1.02310$; 1 mark for the prediction $17\,466$ (a result obtained with the rounded $a$ is also accepted).

:::simboli
N | number of inhabitants | N(t) = 12\,400 \cdot a^t | – |
a | yearly growth factor (how many times the population grows in one year) | | – |
t | number of years since $2020$ | | year |
:::

### Question 19: short question, 3 marks, Paper 2 (with a calculator)

The acidity of a solution is measured by $\text{pH} = -\log c$, where $c$ is the concentration of hydrogen ions in $\text{mol/l}$.

a) Calculate the pH of a solution with concentration $c = 3.2 \cdot 10^{-5}\,\text{mol/l}$. Round the result to two decimal places. (1 mark)

b) We dilute the solution so that the pH increases by $1.5$. By what factor does the concentration decrease, and what is the new concentration? Round the factor to one decimal place and write the concentration in the form $a \cdot 10^{k}$ with $a$ to two decimal places. (2 marks)

**Rešitev:**

1. a) $\text{pH} = -\log\left(3.2 \cdot 10^{-5}\right) = 4.4948\ldots \approx 4.49$ (logarithm).
2. b) If $\text{pH}_2 = \text{pH}_1 + 1.5$, then $-\log c_2 = -\log c_1 + 1.5$, so $\log \dfrac{c_1}{c_2} = 1.5$ and $\dfrac{c_1}{c_2} = 10^{1.5} = 31.62\ldots \approx 31.6$ (logarithm + powers with rational exponents).
3. b) $c_2 = \dfrac{3.2 \cdot 10^{-5}}{10^{1.5}} = 1.0119\ldots \cdot 10^{-6} \approx 1.01 \cdot 10^{-6}\,\text{mol/l}$ (scientific notation).
4. Answer: the pH is approximately $4.49$; the concentration decreases by a factor of approximately $31.6$, to approximately $1.01 \cdot 10^{-6}\,\text{mol/l}$.

**Točkovanje:** a) 1 mark for $\text{pH} \approx 4.49$. b) 1 mark for the factor $10^{1.5} \approx 31.6$ and 1 mark for the concentration $1.01 \cdot 10^{-6}\,\text{mol/l}$.

:::simboli
c | concentration of hydrogen ions | | mol/l |
c_1 | concentration before the dilution | | mol/l |
c_2 | concentration after the dilution | | mol/l |
a | number in front of the power in scientific notation | | – | $1 \leq a < 10$
k | exponent of the power of $10$ in scientific notation | | – |
:::

### Question 20: short question, 2 marks, Paper 2 (with a calculator)

For eight days in a row Maja counted the push-ups she did: $12$, $15$, $11$, $18$, $14$, $16$, $13$, $19$. Calculate the arithmetic mean $\bar x$ and the standard deviation $\sigma$ of these eight data (divide the sum of the squared deviations by the number of data $N = 8$; round to two decimal places) and find how many of the data lie in the interval $(\bar x - \sigma, \bar x + \sigma)$.

**Rešitev:**

1. The sum of the data is $12 + 15 + 11 + 18 + 14 + 16 + 13 + 19 = 118$, so $\bar x = \dfrac{118}{8} = 14.75$ (statistics).
2. The sum of the squared deviations: $7.5625 + 0.0625 + 14.0625 + 10.5625 + 0.5625 + 1.5625 + 3.0625 + 18.0625 = 55.5$.
3. $\sigma = \sqrt{\dfrac{55.5}{8}} = \sqrt{6.9375} = 2.6339\ldots \approx 2.63$. On the calculator this is the key $\sigma_x$; the key $s_x$ divides by $N - 1 = 7$ and gives $2.82$, which is not the required deviation here.
4. The interval is $(12.12, 17.38)$ (real numbers and intervals). It contains the data $13$, $14$, $15$ and $16$, that is $4$ data.
5. Answer: $\bar x = 14.75$, $\sigma \approx 2.63$, there are $4$ data in the interval.

**Točkovanje:** 1 mark for $\bar x = 14.75$ and $\sigma \approx 2.63$; 1 mark for the interval and $4$ data. The deviation $2.82$ (dividing by $N - 1$) does not earn the first mark; if you use it correctly to find the interval and $5$ data, the second mark for the method remains.

:::simboli
\bar x | arithmetic mean of the data | | – |
\sigma | standard deviation of the data | | – |
N | number of data values | | – |
:::

### Question 21: short question, 3 marks, Paper 2 (with a calculator)

A regular nonagon is inscribed in a circle with radius $5\,\text{cm}$. Calculate the side length and the area of the nonagon and what percentage of the area of the circle the nonagon covers. Round all the results to two decimal places.

**Rešitev:**

1. We divide the nonagon into $9$ isosceles triangles with equal sides $r = 5\,\text{cm}$ and an angle at the centre of $\dfrac{360^\circ}{9} = 40^\circ$ (polygons and the circle + trigonometric functions).
2. Side: the height to the base bisects the triangle, so $\dfrac{a}{2} = r \sin 20^\circ$ and $a = 10 \sin 20^\circ = 3.4202\ldots \approx 3.42\,\text{cm}$.
3. Area: $S = 9 \cdot \dfrac{r^2 \sin 40^\circ}{2} = \dfrac{225 \sin 40^\circ}{2} = 72.3136\ldots \approx 72.31\,\text{cm}^2$.
4. Proportion: $\dfrac{S}{\pi r^2} = \dfrac{72.3136\ldots}{78.5398\ldots} = 0.920725\ldots \approx 92.07\,\%$.
5. Answer: the side is approximately $3.42\,\text{cm}$ long, the area is approximately $72.31\,\text{cm}^2$, the nonagon covers approximately $92.07\,\%$ of the circle.

**Točkovanje:** 1 mark for the side $3.42\,\text{cm}$, 1 mark for the area $72.31\,\text{cm}^2$ and 1 mark for the proportion $92.07\,\%$.

:::simboli
r | radius of the circle (also the leg of each triangle) | | cm |
a | side of the nonagon | a = 2r \sin 20^\circ | cm |
S | area of the nonagon | S = 9 \cdot \frac{r^2 \sin 40^\circ}{2} | cm^2 |
:::

### Question 22: short question, 2 marks, Paper 2 (with a calculator)

We choose a point at random in the rectangle $ABCD$ with sides $|AB| = 8\,\text{cm}$ and $|BC| = 5\,\text{cm}$. Calculate the probability that the point is less than $3\,\text{cm}$ from the vertex $A$ or from the vertex $C$. Round the result to four decimal places.

**Rešitev:**

1. The points that are less than $3\,\text{cm}$ from $A$ form a quarter of a circle with radius $3\,\text{cm}$ (the angle at the vertex is a right angle); the same holds at $C$ (circle + geometric probability).
2. The quarters do not overlap, because the diagonal $|AC| = \sqrt{89} \approx 9.43\,\text{cm}$ is longer than $3 + 3 = 6\,\text{cm}$. The favourable area is $2 \cdot \dfrac{\pi \cdot 3^2}{4} = \dfrac{9\pi}{2} = 14.137\ldots\,\text{cm}^2$.
3. $P = \dfrac{9\pi/2}{8 \cdot 5} = \dfrac{9\pi}{80} = 0.353429\ldots \approx 0.3534$.
4. Answer: the probability is approximately $0.3534$.

**Točkovanje:** 1 mark for the favourable area $\frac{9\pi}{2}\,\text{cm}^2$ (two quarter circles), 1 mark for the probability $0.3534$.

:::simboli
P | probability that the point is close enough to $A$ or $C$ | | – |
:::

### Question 23: short question, 3 marks, Paper 2 (with a calculator)

The ellipse with equation $\dfrac{x^2}{16} + \dfrac{y^2}{9} = 1$ is given. The point $T$ lies on the ellipse in the first quadrant and has x-coordinate $2$. Calculate the coordinates of the foci $F_1$ and $F_2$, the distances $|F_1T|$ and $|F_2T|$ and the size of the angle $\angle F_1TF_2$. Round the distances to two decimal places and the angle to a tenth of a degree.

**Rešitev:**

1. $a = 4$, $b = 3$, $e = \sqrt{a^2 - b^2} = \sqrt{7}$, so $F_1(-\sqrt{7}, 0)$ and $F_2(\sqrt{7}, 0)$ (ellipse).
2. $T$: $\dfrac{4}{16} + \dfrac{y^2}{9} = 1$ gives $y^2 = \dfrac{27}{4}$ and $y = \dfrac{3\sqrt{3}}{2} \approx 2.598$, so $T\left(2, \tfrac{3\sqrt{3}}{2}\right)$.
3. Distance between two points: $|F_1T| = \sqrt{(2 + \sqrt{7})^2 + \tfrac{27}{4}} = 5.3228\ldots \approx 5.32$ and $|F_2T| = \sqrt{(2 - \sqrt{7})^2 + \tfrac{27}{4}} = 2.6771\ldots \approx 2.68$ (coordinate system). Check: the sum is $8 = 2a$.
4. Exactly, $|F_1T|^2 + |F_2T|^2 = 2(4 + 7) + \tfrac{27}{2} = 35.5$ and $|F_1T| \cdot |F_2T| = 14.25$.
5. The cosine rule in the triangle $F_1TF_2$ with $|F_1F_2| = 2\sqrt{7}$: $\cos \varphi = \dfrac{|F_1T|^2 + |F_2T|^2 - 28}{2\,|F_1T|\,|F_2T|} = \dfrac{35.5 - 28}{28.5} = \dfrac{5}{19}$.
6. $\varphi = 74.742\ldots^\circ \approx 74.7^\circ$.
7. Answer: $F_1(-\sqrt{7}, 0)$, $F_2(\sqrt{7}, 0)$, $|F_1T| \approx 5.32$, $|F_2T| \approx 2.68$, the angle is approximately $74.7^\circ$.

**Točkovanje:** 1 mark for the foci, 1 mark for the distances $5.32$ and $2.68$ and 1 mark for the angle $74.7^\circ$.

:::simboli
a | semi-major axis of the ellipse | | |
b | semi-minor axis of the ellipse | | |
e | linear eccentricity (distance from the centre to a focus) | e = \sqrt{a^2 - b^2} | |
F_1, F_2 | foci of the ellipse | | |
T | point on the ellipse with x-coordinate $2$ | | |
\varphi | angle between the segments from $T$ to the foci | | ° |
:::

### Question 24: short question, 2 marks, Paper 2 (with a calculator)

A cylindrical can has a volume of $0.5\,\text{l}$ and a height of $11\,\text{cm}$. Calculate the radius of the base (round to the nearest millimetre) and the surface area of the can (round to the nearest square centimetre).

**Rešitev:**

1. $0.5\,\text{l} = 500\,\text{cm}^3$ (converting units). From $V = \pi r^2 v$ we get $r = \sqrt{\dfrac{500}{11\pi}} = 3.8037\ldots\,\text{cm} \approx 3.8\,\text{cm}$ (volume of a cylinder + roots).
2. $P = 2\pi r^2 + 2\pi r v = 90.90\ldots + 262.89\ldots = 353.80\ldots\,\text{cm}^2 \approx 354\,\text{cm}^2$.
3. Answer: the radius is approximately $3.8\,\text{cm}$, the surface area is approximately $354\,\text{cm}^2$.

**Točkovanje:** 1 mark for the radius $3.8\,\text{cm}$ and 1 mark for the surface area $354\,\text{cm}^2$ (with the rounded $r = 3.8\,\text{cm}$ we also accept $353\,\text{cm}^2$).

:::simboli
V | volume of the cylinder | V = \pi r^2 v | cm^3 |
r | radius of the base | | cm |
v | height of the cylinder | | cm |
P | surface area of the cylinder | P = 2\pi r^2 + 2\pi r v | cm^2 |
:::

### Question 25: shorter structured question, 7 marks, Paper 2 (with a calculator)

A plot of land has the shape of a triangle $ABC$ with $|AB| = 85\,\text{m}$, $|AC| = 62\,\text{m}$ and $\angle BAC = 58^\circ$.

a) Calculate the length of the side $BC$. Round the result to the nearest decimetre. (2 marks)

b) Calculate the size of the angle $\angle ABC$. Round the result to a tenth of a degree. (2 marks)

c) Calculate the area of the plot in ares ($1\,\text{a} = 100\,\text{m}^2$). Round the result to two decimal places. (2 marks)

d) Calculate the distance from the vertex $A$ to the side $BC$. Round the result to the nearest decimetre. (1 mark)

**Rešitev:**

1. a) Cosine rule: $a^2 = 62^2 + 85^2 - 2 \cdot 62 \cdot 85 \cos 58^\circ = 5483.65\ldots$, so $a = |BC| = 74.0516\ldots\,\text{m} \approx 74.1\,\text{m}$ (sine and cosine rules).
2. b) The angle $\beta$ lies opposite the side $b = 62\,\text{m}$, which is shorter than $a$, so it is acute. Sine rule: $\sin \beta = \dfrac{62 \sin 58^\circ}{a} = 0.71003\ldots$, so $\beta = 45.237\ldots^\circ \approx 45.2^\circ$.
3. c) $S = \dfrac{b c \sin \alpha}{2} = \dfrac{62 \cdot 85 \cdot \sin 58^\circ}{2} = 2234.606\ldots\,\text{m}^2 \approx 22.35\,\text{a}$ (area of a triangle + converting units).
4. d) The distance is the height to the side $a$: $v_a = \dfrac{2S}{a} = \dfrac{4469.21\ldots}{74.0516\ldots} = 60.352\ldots\,\text{m} \approx 60.4\,\text{m}$.
5. Answer: $|BC| \approx 74.1\,\text{m}$, $\angle ABC \approx 45.2^\circ$, the area is approximately $22.35\,\text{a}$, the distance from $A$ to $BC$ is approximately $60.4\,\text{m}$.

**Točkovanje:** a) 1 mark for the set-up with the cosine rule, 1 mark for $74.1\,\text{m}$; b) 1 mark for the set-up with the sine rule (or the cosine rule), 1 mark for $45.2^\circ$; c) 1 mark for $S \approx 2234.6\,\text{m}^2$, 1 mark for $22.35\,\text{a}$; d) 1 mark for $60.4\,\text{m}$.

:::simboli
a | side $BC$ | | m |
b | side $AC$ | | m |
c | side $AB$ | | m |
\alpha | angle at vertex $A$ | | ° |
\beta | angle at vertex $B$ | | ° |
S | area of the triangle | S = \frac{bc \sin \alpha}{2} | m^2 |
v_a | height to side $a$ | v_a = \frac{2S}{a} | m |
:::

### Question 26: shorter structured question, 6 marks, Paper 2 (with a calculator)

The temperature of tea in a cup follows the law $T(t) = 22 + 68 \cdot e^{-kt}$, where $T$ is the temperature in $^\circ\text{C}$ and $t$ is the time in minutes. After $10$ minutes the tea is at $60\,^\circ\text{C}$.

a) What was the initial temperature of the tea? (1 mark)

b) Calculate the constant $k$. Round the result to four decimal places. (2 marks)

c) After how many minutes does the tea cool to $40\,^\circ\text{C}$? Round the result to a tenth of a minute. (2 marks)

d) Calculate the rate of change of the temperature at time $t = 0$. Round the result to two decimal places. (1 mark)

**Rešitev:**

1. a) $T(0) = 22 + 68 \cdot e^0 = 90\,^\circ\text{C}$ (exponential function).
2. b) $22 + 68 e^{-10k} = 60$ gives $e^{-10k} = \dfrac{38}{68}$, we take logarithms: $-10k = \ln \dfrac{38}{68}$ (logarithmic equation).
3. b) $k = \dfrac{1}{10} \ln \dfrac{68}{38} = 0.058192\ldots \approx 0.0582$.
4. c) $22 + 68 e^{-kt} = 40$ gives $e^{-kt} = \dfrac{18}{68}$, so $t = \dfrac{\ln \frac{68}{18}}{k} = \dfrac{1.32913\ldots}{0.058192\ldots} = 22.84\ldots \approx 22.8$ minutes.
5. d) $T'(t) = -68k\, e^{-kt}$, so $T'(0) = -68k = -3.957\ldots \approx -3.96\,^\circ\text{C/min}$ (derivative).
6. Answer: the initial temperature is $90\,^\circ\text{C}$; $k \approx 0.0582$; the tea cools to $40\,^\circ\text{C}$ after approximately $22.8$ minutes; at the start it is cooling at a rate of approximately $3.96\,^\circ\text{C}$ per minute ($T'(0) \approx -3.96$).

**Točkovanje:** a) 1 mark for $90\,^\circ\text{C}$; b) 1 mark for the equation $e^{-10k} = \frac{38}{68}$ with taking logarithms, 1 mark for $k \approx 0.0582$; c) 1 mark for $t = \frac{1}{k}\ln\frac{68}{18}$, 1 mark for $22.8$ minutes; d) 1 mark for $T'(0) \approx -3.96\,^\circ\text{C/min}$.

:::simboli
T | temperature of the tea | T(t) = 22 + 68 \cdot e^{-kt} | °C |
T' | rate of change of the temperature (derivative with respect to time) | T'(t) = -68k\,e^{-kt} | °C/min |
t | time in minutes | | min |
k | cooling constant | | 1/min | a larger $k$ means faster cooling
:::

### Question 27: shorter structured question, 7 marks, Paper 2 (with a calculator)

The cross-section of an irrigation channel is described by the parabola $y = 0.08x^2 - 2$ between its zeros (the units on both axes are metres, the $x$-axis is the water surface when the channel is full). The channel is $250\,\text{m}$ long.

a) Calculate the width of the channel at the surface and its greatest depth. (1 mark)

b) Use a definite integral to calculate the area of the cross-section of the channel. Round the result to two decimal places. (3 marks)

c) How many cubic metres of water are there in the full channel? Round the result to the nearest cubic metre. (1 mark)

d) Calculate the angle that the bank of the channel makes with the horizontal at the edge of the channel. Round the result to a tenth of a degree. (2 marks)

**Rešitev:**

1. a) $0.08x^2 - 2 = 0$ gives $x^2 = 25$ and $x = \pm 5$. The width is $10\,\text{m}$ and the greatest depth is $|y(0)| = 2\,\text{m}$ (quadratic function).
2. b) Between its zeros the parabola lies below the $x$-axis, so $S = \int_{-5}^{5} \left(2 - 0.08x^2\right) dx$ (definite integral).
3. b) $S = \left[2x - \dfrac{0.08x^3}{3}\right]_{-5}^{5} = 2\left(10 - \dfrac{10}{3}\right) = \dfrac{40}{3} = 13.333\ldots\,\text{m}^2 \approx 13.33\,\text{m}^2$.
4. c) The channel is a right prism with the cross-section as its base: $V = S \cdot 250 = 3333.3\ldots\,\text{m}^3 \approx 3333\,\text{m}^3$ (volume of a prism).
5. d) At the edge $x = 5$: $y' = 0.16x$ and $y'(5) = 0.8$. The angle of inclination of the tangent: $\tan \varphi = 0.8$, $\varphi = 38.659\ldots^\circ \approx 38.7^\circ$ (derivative + angle of inclination of a line). By symmetry the angle at the left edge is the same.
6. Answer: width $10\,\text{m}$, depth $2\,\text{m}$; the cross-section measures approximately $13.33\,\text{m}^2$; there are approximately $3333\,\text{m}^3$ of water in the channel; the bank makes an angle of approximately $38.7^\circ$ with the horizontal.

**Točkovanje:** a) 1 mark for the width $10\,\text{m}$ and the depth $2\,\text{m}$; b) 1 mark for the integral with limits $-5$ and $5$ and the right sign, 1 mark for the antiderivative, 1 mark for $13.33\,\text{m}^2$; c) 1 mark for $3333\,\text{m}^3$; d) 1 mark for $y'(5) = 0.8$ and 1 mark for the angle $38.7^\circ$.

:::simboli
S | area of the cross-section of the channel | | m^2 |
V | volume of water in the full channel | V = S \cdot 250 | m^3 |
\varphi | angle of inclination of the tangent at the edge of the channel | \tan \varphi = 0.8 | ° |
d | differential sign in the integral ($dx$) | | |
:::

### Question 28: shorter structured question, 6 marks, Paper 2 (with a calculator)

A bag contains $20$ tomato seeds of equal size: $14$ seeds of a red variety and $6$ seeds of a yellow variety. Without looking you take $4$ seeds at once. Round all the probabilities to four decimal places.

a) Calculate the probability that all four seeds are of the red variety. (2 marks)

b) Calculate the probability that exactly one of them is of the yellow variety. (2 marks)

c) Calculate the probability that at least two of them are of the yellow variety. (2 marks)

**Rešitev:**

1. a) There are $\binom{20}{4} = 4845$ possible selections of $4$ seeds from $20$, of which $\binom{14}{4} = 1001$ are favourable (combinations + mathematical probability).
2. a) $P(A) = \dfrac{1001}{4845} = 0.20660\ldots \approx 0.2066$.
3. b) We choose the yellow seed in $6$ ways and three red ones in $\binom{14}{3} = 364$ ways: $P(B) = \dfrac{6 \cdot 364}{4845} = \dfrac{2184}{4845} = 0.45077\ldots \approx 0.4508$.
4. c) The complementary event is “at most one yellow seed”, which is the sum of the mutually exclusive events $A$ and $B$ (complementary event + sum of events).
5. c) $P(C) = 1 - \dfrac{1001 + 2184}{4845} = \dfrac{1660}{4845} = 0.34262\ldots \approx 0.3426$.
6. Answer: a) $0.2066$; b) $0.4508$; c) $0.3426$.

**Točkovanje:** a) 1 mark for $\binom{20}{4}$ and $\binom{14}{4}$, 1 mark for $0.2066$; b) 1 mark for $6 \cdot \binom{14}{3}$ favourable selections, 1 mark for $0.4508$; c) 1 mark for $1 - P(A) - P(B)$, 1 mark for $0.3426$.

:::simboli
P | probability of the event in brackets | | – |
:::

### Question 29: shorter structured question, 7 marks, Paper 2 (with a calculator)

A right cone has slant height $s = 20\,\text{cm}$. Denote the height of the cone by $h$.

a) Express the volume of the cone as a function of the variable $h$ and write down for which $h$ the problem makes sense. (2 marks)

b) Calculate the $h$ for which the volume of the cone is greatest, and justify that it is a maximum. Round the result to two decimal places. (3 marks)

c) Calculate the greatest volume (round to the nearest cubic centimetre) and the angle at the apex of the axial section of this cone (round to a tenth of a degree). (2 marks)

**Rešitev:**

1. a) In the axial section the height $h$, the radius $r$ and the slant height $s$ form a right-angled triangle with hypotenuse $s$. Pythagoras' theorem: $r^2 = 400 - h^2$ (Pythagoras' theorem + cone).
2. a) $V(h) = \dfrac{\pi r^2 h}{3} = \dfrac{\pi}{3}\left(400h - h^3\right)$ for $0 < h < 20$.
3. b) $V'(h) = \dfrac{\pi}{3}\left(400 - 3h^2\right) = 0$ gives $h^2 = \dfrac{400}{3}$ and $h = \dfrac{20}{\sqrt{3}} = 11.547\ldots \approx 11.55\,\text{cm}$ (derivative, optimisation problem).
4. b) For $h < \frac{20}{\sqrt{3}}$ we have $V'(h) > 0$, for $h > \frac{20}{\sqrt{3}}$ we have $V'(h) < 0$, so the function first increases, then decreases, and therefore this is a maximum.
5. c) $r^2 = 400 - \dfrac{400}{3} = \dfrac{800}{3}$, $r = 16.329\ldots\,\text{cm}$, $V = \dfrac{\pi}{3} \cdot \dfrac{800}{3} \cdot \dfrac{20}{\sqrt{3}} = 3224.53\ldots\,\text{cm}^3 \approx 3225\,\text{cm}^3$.
6. c) Half of the angle at the apex: $\tan \dfrac{\varphi}{2} = \dfrac{r}{h} = \sqrt{2}$, $\dfrac{\varphi}{2} = 54.735\ldots^\circ$, so $\varphi = 109.47\ldots^\circ \approx 109.5^\circ$ (trigonometric functions in a right-angled triangle).
7. Answer: $V(h) = \frac{\pi}{3}(400h - h^3)$ for $0 < h < 20$; the greatest volume is at $h \approx 11.55\,\text{cm}$ and is approximately $3225\,\text{cm}^3$; the angle at the apex of the axial section is approximately $109.5^\circ$.

**Točkovanje:** a) 1 mark for $r^2 = 400 - h^2$, 1 mark for $V(h)$ with the domain $0 < h < 20$; b) 1 mark for the derivative, 1 mark for $h \approx 11.55\,\text{cm}$ and 1 mark for justifying the maximum; c) 1 mark for $3225\,\text{cm}^3$, 1 mark for the angle $109.5^\circ$.

:::simboli
s | slant height of the cone | | cm |
h | height of the cone | | cm |
r | radius of the base | r^2 = s^2 - h^2 | cm |
V | volume of the cone | V = \frac{\pi r^2 h}{3} | cm^3 |
V' | derivative of the volume with respect to the height | V'(h) = \frac{\pi}{3}(400 - 3h^2) | cm^2 |
\varphi | apex angle of the axial section | \tan \frac{\varphi}{2} = \frac{r}{h} | ° |
:::

### Question 30: shorter structured question, 7 marks, Paper 2 (with a calculator)

A bank pays interest on deposits at an annual rate of $3.2\,\%$ (compound interest).

a) You deposit $8000\,\text{€}$ in the bank and let the interest be added annually. How much do you have in the account after $6$ years? Round the result to the nearest cent. (1 mark)

b) Calculate the equivalent monthly interest rate. Round the result as a percentage to four decimal places. (2 marks)

c) After how many whole years does the deposit from a) at least double for the first time, if the interest is added annually? (2 marks)

d) Instead of a single deposit you deposit $100\,\text{€}$ every month at the end of the month, and the interest is added monthly at the equivalent interest rate from b). How much do you have in the account immediately after the $72$nd deposit? Round the result to the nearest cent. (2 marks)

**Rešitev:**

1. a) $K_6 = 8000 \cdot 1.032^6 = 9664.2503\ldots \approx 9664.25\,\text{€}$ (interest calculation).
2. b) The monthly growth factor $r_{12}$ must satisfy $r_{12}^{12} = 1.032$, so $r_{12} = \sqrt[12]{1.032} = 1.0026283\ldots$ (roots).
3. b) $p_k = (r_{12} - 1) \cdot 100\,\% \approx 0.2628\,\%$.
4. c) We require $1.032^n \ge 2$, we take logarithms: $n \ge \dfrac{\ln 2}{\ln 1.032} = 22.0056\ldots$ (logarithm). Since $n$ is an integer, $n = 23$. Check: $1.032^{22} \approx 1.9996 < 2$; $1.032^{23} \approx 2.0636 \ge 2$.
5. d) The first deposit earns interest for $71$ months, the last for $0$, so the balance is the sum of a geometric sequence with first term $100$ and ratio $r_{12}$: $S_{72} = 100 \cdot \dfrac{r_{12}^{72} - 1}{r_{12} - 1}$ (geometric sequence).
6. d) $r_{12}^{72} = 1.032^6 = 1.20803\ldots$, so $S_{72} = 100 \cdot \dfrac{0.20803\ldots}{0.0026283\ldots} = 7914.939\ldots \approx 7914.94\,\text{€}$.
7. Answer: a) $9664.25\,\text{€}$; b) $p_k \approx 0.2628\,\%$; c) after $23$ years; d) $7914.94\,\text{€}$.

**Točkovanje:** a) 1 mark for $9664.25\,\text{€}$; b) 1 mark for $r_{12} = \sqrt[12]{1.032}$, 1 mark for $0.2628\,\%$; c) 1 mark for $n \ge \frac{\ln 2}{\ln 1.032} \approx 22.01$ and 1 mark for the answer $23$ years; d) 1 mark for the sum of the geometric sequence, 1 mark for $7914.94\,\text{€}$.

:::simboli
K_6 | balance after $6$ years | | € |
r_{12} | monthly growth factor | r_{12}^{12} = 1.032 | – |
p_k | equivalent monthly interest rate | p_k = (r_{12} - 1) \cdot 100\,\% | \% |
n | number of years | | year |
S_{72} | balance right after the $72$nd deposit | | € |
:::

### Question 31 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

The circle $K$ with equation $x^2 + y^2 - 6x - 4y - 12 = 0$ and the line $p$ with equation $x - 3y + 8 = 0$ are given.

a) Calculate the coordinates of the centre $S$ and the radius of the circle $K$. (2 marks)

b) Calculate the intersections $A$ and $B$ of the line $p$ with the circle $K$ (the point $A$ should have the larger x-coordinate). (2 marks)

c) Use the dot product to calculate the central angle $\angle ASB$ (round to a hundredth of a degree) and the area of the smaller circular segment that the line $p$ cuts off from the circle (round to two decimal places). (3 marks)

d) Write the equation of the tangent $t$ to the circle $K$ at the point $A$ and calculate the angle between the tangent $t$ and the line $p$ (round to a hundredth of a degree). Compare it with the angle from c). (3 marks)

**Rešitev:**

1. a) We complete the squares: $(x - 3)^2 - 9 + (y - 2)^2 - 4 - 12 = 0$, so $(x - 3)^2 + (y - 2)^2 = 25$ (circle).
2. a) $S(3, 2)$, $r = 5$.
3. b) From $p$: $x = 3y - 8$. We substitute: $(3y - 11)^2 + (y - 2)^2 = 25$ gives $10y^2 - 70y + 100 = 0$, or $y^2 - 7y + 10 = 0$ (system + quadratic equation).
4. b) $y_1 = 5$, $y_2 = 2$, so $A(7, 5)$ and $B(-2, 2)$.
5. c) $\vec{SA} = (4, 3)$, $\vec{SB} = (-5, 0)$, $\cos \varphi = \dfrac{\vec{SA} \cdot \vec{SB}}{|\vec{SA}|\,|\vec{SB}|} = \dfrac{-20}{25} = -0.8$, so $\varphi = 143.130\ldots^\circ \approx 143.13^\circ$ (dot product).
6. c) The segment is the sector without the triangle $ASB$: $S_o = \dfrac{r^2}{2}(\varphi - \sin \varphi)$ with $\varphi$ in radians, $\varphi = 2.49809\ldots$ and $\sin \varphi = 0.6$ (circle + circular functions).
7. c) $S_o = 12.5 \cdot (2.49809\ldots - 0.6) = 31.226\ldots - 7.5 = 23.726\ldots \approx 23.73$ square units.
8. d) The tangent at $A$ is perpendicular to $\vec{SA} = (4, 3)$: $4(x - 7) + 3(y - 5) = 0$, so $t\colon 4x + 3y - 43 = 0$.
9. d) Gradients: $k_t = -\dfrac{4}{3}$, $k_p = \dfrac{1}{3}$. $\tan \delta = \left|\dfrac{k_p - k_t}{1 + k_p k_t}\right| = \left|\dfrac{\frac{5}{3}}{\frac{5}{9}}\right| = 3$, so $\delta = 71.565\ldots^\circ \approx 71.57^\circ$ (angle between two lines).
10. d) $\dfrac{143.130\ldots^\circ}{2} = 71.565\ldots^\circ$: the angle between the tangent and the chord is half the central angle over the same chord.
11. Answer: a) $S(3, 2)$, $r = 5$; b) $A(7, 5)$, $B(-2, 2)$; c) $\angle ASB \approx 143.13^\circ$, the segment measures approximately $23.73$ square units; d) $t\colon 4x + 3y - 43 = 0$, the angle between $t$ and $p$ is approximately $71.57^\circ$, which is half the central angle.

**Točkovanje:** a) 1 mark for writing $(x - 3)^2 + (y - 2)^2 = 25$, 1 mark for $S(3, 2)$ and $r = 5$; b) 1 mark for the quadratic equation $y^2 - 7y + 10 = 0$ (or equivalent), 1 mark for $A(7, 5)$ and $B(-2, 2)$; c) 1 mark for the segment formula with the angle in radians, 1 mark for $\varphi \approx 143.13^\circ$ and 1 mark for $23.73$; d) 1 mark for the equation of the tangent, 1 mark for the angle $71.57^\circ$ and 1 mark for finding that the angle is half the central angle.

:::simboli
K | circle | | |
p | line that intersects the circle | | |
t | tangent to the circle at the point $A$ | | |
S | centre of the circle | | |
r | radius of the circle | | |
\varphi | central angle $ASB$ | | ° | in the formula for the area of the segment it must be in radians
S_o | area of the circular segment | S_o = \frac{r^2}{2}(\varphi - \sin \varphi) | | in this formula $\varphi$ must be in radians
k_t | gradient of the tangent | | – |
k_p | gradient of the line $p$ | | – |
\delta | angle between the tangent and the line | \tan \delta = \left\lvert \frac{k_p - k_t}{1 + k_p k_t} \right\rvert | ° |
:::

### Question 32 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

The concentration of a drug in the blood $t$ hours after taking it is described by the function $c(t) = 10t \cdot e^{-0.5t}$ (in $\text{mg/l}$), $t \ge 0$.

a) When is the concentration greatest, and what is it? Justify that it is a maximum. Round the concentration to two decimal places. (3 marks)

b) The drug is effective as long as the concentration is at least $2\,\text{mg/l}$. Show that the concentration falls below this limit somewhere between $t = 7$ and $t = 8$, and narrow the interval with two steps of bisection. Round the values of the function to three decimal places. (3 marks)

c) The average concentration during the first $6$ hours is $\bar c = \dfrac{1}{6} \int_0^6 c(t)\,dt$. Calculate it. Round the result to two decimal places. (4 marks)

**Rešitev:**

1. a) Derivative of a product: $c'(t) = 10e^{-0.5t} + 10t \cdot (-0.5)e^{-0.5t} = 10e^{-0.5t}(1 - 0.5t)$ (exponential function + derivative).
2. a) Since $e^{-0.5t} > 0$, $c'(t) = 0$ exactly at $t = 2$. For $t < 2$ we have $c'(t) > 0$, for $t > 2$ we have $c'(t) < 0$, so there is a maximum at $t = 2$.
3. a) $c(2) = 20e^{-1} = 7.3575\ldots \approx 7.36\,\text{mg/l}$.
4. b) For $t > 2$ the function is decreasing. $c(7) = 70e^{-3.5} \approx 2.114 > 2$ and $c(8) = 80e^{-4} \approx 1.465 < 2$. The function $c(t) - 2$ is continuous and changes sign between the endpoints of $[7, 8]$, so it has a zero in between (continuous functions and bisection).
5. b) $c(7.5) \approx 1.764 < 2$, so the zero lies in $[7, 7.5]$. $c(7.25) \approx 1.932 < 2$, so the zero lies in $[7, 7.25]$.
6. c) By parts with $u = t$, $dv = e^{-0.5t}\,dt$, $v = -2e^{-0.5t}$: $\int t e^{-0.5t}\,dt = -2te^{-0.5t} + 2\int e^{-0.5t}\,dt = -2te^{-0.5t} - 4e^{-0.5t} + C$ (integration by parts).
7. c) $\int_0^6 t e^{-0.5t}\,dt = \left[-2te^{-0.5t} - 4e^{-0.5t}\right]_0^6 = -16e^{-3} + 4 = 3.2034\ldots$ (definite integral).
8. c) $\bar c = \dfrac{1}{6} \cdot 10 \cdot 3.2034\ldots = 5.3390\ldots \approx 5.34\,\text{mg/l}$.
9. Answer: a) the greatest concentration is $2$ hours after taking the drug and is approximately $7.36\,\text{mg/l}$; b) the concentration falls below $2\,\text{mg/l}$ between $7$ and $7.25$ hours after taking the drug; c) the average concentration during the first six hours is approximately $5.34\,\text{mg/l}$.

**Točkovanje:** a) 1 mark for the derivative, 1 mark for $t = 2$ with a justification of the maximum, 1 mark for $7.36\,\text{mg/l}$; b) 1 mark for $c(7)$ and $c(8)$ with a justification (continuity, change of sign), 1 mark for the first step of bisection, 1 mark for the interval $[7, 7.25]$; c) 1 mark for the choice of $u$ and $dv$, 1 mark for the antiderivative, 1 mark for the value of the integral $4 - 16e^{-3}$, 1 mark for $\bar c \approx 5.34\,\text{mg/l}$.

:::simboli
c | concentration of the drug in the blood | c(t) = 10t \cdot e^{-0.5t} | mg/l |
c' | rate of change of the concentration (derivative with respect to time) | | mg/(l\,h) |
\bar c | average concentration in the first $6$ hours | \bar c = \frac{1}{6} \int_0^6 c(t)\,dt | mg/l |
t | time after taking the drug, in hours | | h |
u, v | functions in integration by parts | \int u\,dv = uv - \int v\,du | |
C | constant of integration | | |
d | differential sign ($dt$, $dv$) | | |
:::

### Oral question 1

:::premisli
Define the logarithm and explain why the logarithm of a negative number is not defined.
---
For $a > 0$, $a \neq 1$ and $x > 0$, $\log_a x$ is the exponent $y$ for which $a^y = x$. The power $a^y$ with a positive base is positive for every real $y$, so no power equals a negative number or $0$. That is why the logarithm is defined only for positive arguments, and why with logarithmic equations we always check the condition that the argument is positive.
:::

:::simboli
a | base of the logarithm and of the power | | – | $a > 0$ and $a \neq 1$
:::

### Oral question 2

:::premisli
When does a rational function have a horizontal asymptote, and how do you find it?
---
A rational function is the quotient of two polynomials. If the degree of the numerator is less than the degree of the denominator, the horizontal asymptote is $y = 0$. If the degrees are equal, the asymptote is $y = \frac{a}{b}$, where $a$ and $b$ are the leading coefficients of the numerator and the denominator. If the degree of the numerator is greater, there is no horizontal asymptote; if it is greater by $1$, the asymptote is an oblique line. The graph may also cross the horizontal asymptote, which we check with the equation $f(x) = \frac{a}{b}$.
:::

:::simboli
a | leading coefficient of the numerator | | – |
b | leading coefficient of the denominator | | – |
:::

### Oral question 3

:::premisli
Derive the formula for the sum of the first $n$ terms of an arithmetic sequence.
---
We write the sum twice, once from the first term forwards and once from the last term backwards: $S_n = a_1 + a_2 + \dots + a_n$ and $S_n = a_n + a_{n-1} + \dots + a_1$. We add the terms in the same positions: each pair has the sum $a_1 + a_n$, because one term increases by $d$ when the other decreases by $d$. There are $n$ pairs, so $2S_n = n(a_1 + a_n)$ and $S_n = \frac{n}{2}(a_1 + a_n)$. With $a_n = a_1 + (n - 1)d$ we also get $S_n = \frac{n}{2}\big(2a_1 + (n - 1)d\big)$.
:::

:::simboli
S_n | sum of the first $n$ terms of the sequence | S_n = \frac{n}{2}(a_1 + a_n) | – |
a_1 | first term of the sequence | | – |
a_n | $n$-th (last) term in the sum | a_n = a_1 + (n - 1)d | – |
d | common difference of the sequence | | – |
n | number of terms | | – |
:::

## Drugače: Korak za korakom s številkami

A plan for a Higher Level paper, calculated step by step:

1. Marks: the six shorter structured questions bring $40$ marks, the two long ones $20$, $60$ in total.
2. Time for solving: from $90$ minutes you subtract $5$ for reading through and $10$ for checking, which leaves $75$ minutes.
3. Minutes per mark: $75 : 60 = 1.25$.
4. Shorter structured questions: $40 \cdot 1.25 = 50$ minutes, two long questions $20 \cdot 1.25 = 25$ minutes.
5. One long question with $10$ marks has $10 \cdot 1.25 = 12.5$ minutes.
6. The skip rule: when this question exceeds twice the time, that is $25$ minutes, you mark it and move on.

At Ordinary Level the calculation is the same, except that the first part is $8$ short questions: $20 \cdot 1.25 = 25$ minutes, which is exactly the “short” column in the picture in the explanation.

## Drugače: Kot zgodba

A June morning, storm clouds are gathering over the school. Neža opens Paper 1 and at first writes nothing. For five minutes she leafs through it, drawing ticks and question marks next to the questions. Next to the question about vectors she draws a cross.

She finishes the short questions in half an hour. She makes a mistake with a limit, but when checking by substituting a number close to $3$ she notices the mistake and corrects it. In the structured question about temperature she calculates $t = 6$, then stops and reads the question once more: “when”. She adds “at 12:00”.

When thunder rumbles outside, she has fifteen minutes left. She returns to the vectors. She cannot see the whole solution, but she writes down the condition for perpendicularity and the equation. Two marks out of three. A classmate who worked in order got stuck on the vectors for twenty minutes and did not even read the last two questions.

## Preveri se

? Which statement about Paper 1 at Ordinary Level is true?
- It lasts $120$ minutes, because it is without a calculator.
~ Both papers last $90$ minutes; without a calculator the numbers in the questions are just nicer.
- The short questions bring $40$ marks in total.
~ You swapped the parts: the short questions bring $20$ marks, the shorter structured ones $40$.
+ It lasts $90$ minutes, has $60$ marks and comes with a formula sheet.
- You do not need to know any formulas, because they are all on the formula sheet.
~ The formula sheet has only some of the formulas; you must know the others yourself, so look at it before the exam.
> Paper 1 lasts $90$ minutes and brings $60$ marks ($8$ short questions for $20$ marks and $6$ shorter structured ones for $40$), a calculator is not allowed, a formula sheet is included.

? In a paper with $60$ marks and $90$ minutes you take $5$ minutes for reading through and $10$ for checking. How many minutes do you have left for one mark?
= 1.25 | 0.01
~ 1.5 | That is the minute-and-a-half rule without a reserve; first subtract $15$ minutes for reading through and checking.
~ 0.8 | You divided the marks by the time ($60 : 75$), which is the number of marks per minute, not minutes per mark.
> For solving you have $90 - 15 = 75$ minutes left, $75 : 60 = 1.25$ minutes per mark.

? A student solved the equation $\frac{x^2 + 2x}{x - 1} = \frac{3}{x - 1}$ like this: (1) he multiplied both sides by $x - 1$: $x^2 + 2x = 3$; (2) rearranged: $x^2 + 2x - 3 = 0$; (3) solved: $x = 1$ or $x = -3$; (4) answer: the solutions are $1$ and $-3$. Where is the mistake?
- In step (1), we must not multiply by the expression $x - 1$.
~ Multiplying by the denominator is a correct step; the mistake only arises because the student did not check the condition $x \neq 1$.
- In step (3), because the equation $x^2 + 2x - 3 = 0$ has different solutions.
~ The factorisation $(x - 1)(x + 3) = 0$ gives exactly $1$ and $-3$; step (3) is calculated correctly.
+ In step (4): at $x = 1$ the denominator equals $0$, so $x = 1$ is not a solution.
- Nowhere, the solution is complete.
~ Multiplying by the denominator can give you a false solution; without checking the condition the wrong answer remains.
> Multiplying by the denominator can add a solution. The condition $x \neq 1$ rules out $x = 1$; check for $x = -3$: both sides equal $-\frac{3}{4}$. The only solution is $x = -3$.

? Luka measured how many minutes he spent on the first four short questions. Question 1 and Question 4 are worth $2$ marks each, Question 2 and Question 3 are worth $3$ marks each. In which question did he exceed the time given by the minute-and-a-half rule the most?
:::risba stolpci
opis: Bar chart “Luka's time on short questions”. The vertical axis shows minutes from 0 to 14 in steps of 2. Question 1: 3 minutes, Question 2: 14 minutes, Question 3: 4 minutes, Question 4: 5 minutes.
podnapis: Luka's time on short questions (in minutes)
os: minutes
korak: 2
stolpec: Question 1 | 3
stolpec: Question 2 | 14
stolpec: Question 3 | 4
stolpec: Question 4 | 5
:::
- Question 1
~ For $2$ marks he has $3$ minutes, and he spent exactly that many.
+ Question 2
- Question 3
~ For $3$ marks he has $4.5$ minutes and he spent $4$, so he was even faster.
- Question 4
~ $5$ minutes is more than $3$, but only by $2$ minutes; in Question 2 the difference is much larger.
> By the rule Question 2 has $1.5 \cdot 3 = 4.5$ minutes, and Luka spent $14$, more than three times as many. By the skip rule he should have marked it after $9$ minutes.

? (no calculator) Algae on a lake double the area they cover every $5$ days. Today they cover $3\,\mathrm{m^2}$. In how many days will they cover $48\,\mathrm{m^2}$?
= 20 dni | 0
~ 4 | That is the number of doublings ($2^4 = 16$); each lasts $5$ days.
~ 80 | You multiplied the factor $16$ by $5$; there are only $4$ doublings, because $2^4 = 16$.
> The equation $3 \cdot 2^{t/5} = 48$ gives $2^{t/5} = 16 = 2^4$, so $\frac{t}{5} = 4$ and $t = 20$ days.

:::simboli
m | time for a question | m = 1.5 \cdot k | min | minute-and-a-half rule
k | number of marks of the question | | – |
:::

<<RACUN
resi: 3*3^n=243 | n | 4
odvod: -t^2/4+3*t+2 | t | -t/2+3
vrednost: -(6^2)/4+3*6+2 | 11
neenacba: -t^2/4+3*t+2>10 | t | (4, 8)
resi: 6*t-t^2=0 | t | 0, 6
integral: 6*t-t^2 | t | 0 | 6 | 36
vrednost: 75/60 | 1.25
resi: (x^2+2*x)/(x-1)=3/(x-1) | x | -3
resi: 3*2^(t/5)=48 | t | 20
resi: 2^(3*x-1)=4^(x+1) | x | 3
resi: x^2-2*x-3=x+1 | x | -1, 4
vrednost: sin(120°)/(1-cos(150°)) | 2*sqrt(3)-3
resi: x^3+x^2-4*x-4=0 | x | -2, -1, 2
resi: a+2*d=7, a+7*d=22 | a, d | a=1, d=3
resi: m^2+2*m-8=0 | m | -4, 2
limita: (x^2-9)/(x^2-3*x) | x | 3 | 2
vrednost: 5*4*3*2 | 120
resi: (x+2)*(x-2)=32 | x | -6, 6
resi: (2*x^2-2)/(x^2-4)=5/2 | x | -4, 4
odvod: x^3-3*x^2-9*x+5 | x | 3*x^2-6*x-9
resi: 3*x^2-6*x-9=0 | x | -1, 3
resi: 3*n^2+n-310=0 | n | -31/3, 10
vrednost: factorial(6)/(factorial(4)*factorial(2))*(-2)^4 | 240
vrednost: factorial(6)/(factorial(3)*factorial(3))*(-2)^3 | -160
integral: sin(2*x)-sin(x) | x | 0 | pi/3 | 1/4
integral: sin(x)-sin(2*x) | x | pi/3 | pi | 9/4
limita: (2*n+1)/(n+3) | n | oo | 2
enako: (2*n+3)/(n+4)-(2*n+1)/(n+3) | 5/((n+3)*(n+4))
>>
