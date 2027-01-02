---
izvirnik: 25b0a13799b3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 17th century, the Scottish mathematician John Napier published tables of logarithms. Astronomers and sailors needed them. Their calculations were full of multiplications of long numbers, and the logarithm turned multiplication into addition. Johannes Kepler soon used the new tables to calculate the orbits of the planets.

Today a pharmacist uses the same tool. A drug breaks down in the blood: every $6$ hours the amount of the drug halves. Immediately after a dose the concentration is $80\,\mathrm{mg/L}$, but the drug works only above $10\,\mathrm{mg/L}$. After how many hours must the patient get the next dose?

Three chapters meet in this question: the **exponential function** (the model of the breakdown), the **exponential equation** (when it reaches the limit) and the **inequality** (when it is below the limit). This is how Matura questions are built too. Nowhere does it say “use a logarithm”; you have to recognise the tool yourself.

## Razlaga

**First we solve the pharmacy example.** Let's write down what happens every $6$ hours:

| time $t$ [h] | $c$ [mg/L] |
|---|---|
| $0$ | $80$ |
| $6$ | $40$ |
| $12$ | $20$ |
| $18$ | $10$ |
| $24$ | $5$ |

In each step the concentration is multiplied by $\frac{1}{2}$. After $t$ hours there have been $\frac{t}{6}$ such steps, so

$$c(t) = 80 \cdot \left(\frac{1}{2}\right)^{t/6}$$

This is an **exponential function**: the variable $t$ is in the exponent. On the graph it falls more and more slowly, but never to zero.

:::risba graf
opis: A graph of the drug concentration c against time t from 0 to 24 hours. The curve starts at 80 and halves every 6 hours: the points (6, 40), (12, 20), (18, 10). The horizontal dashed line at c = 10 is the limit of effectiveness; the curve crosses it at t = 18.
x: 0 .. 24 | 6 | t [h]
y: 0 .. 90 | 10 | c [mg/L]
f: 80*0,5^(x/6) | modra | 0 .. 24
črta: 0; 10 -> 24; 10 | oranžna črtkano
točka: 6; 40 | (6; 40) | desno
točka: 12; 20 | (12; 20) | nad
točka: 18; 10 | (18; 10) | nad
:::

We now translate the question “when does it fall to $10$” into an equation: $80 \cdot \left(\frac{1}{2}\right)^{t/6} = 10$. We divide by $80$ and get $\left(\frac{1}{2}\right)^{t/6} = \frac{1}{8} = \left(\frac{1}{2}\right)^{3}$. The bases are equal, so the exponents are equal too: $\frac{t}{6} = 3$ and $t = 18\,\mathrm{h}$. Because the function is decreasing, the concentration is below the limit for $t > 18$. So the next dose comes after $18$ hours.

:::premisli
What would change if the limit of effectiveness were $12\,\mathrm{mg/L}$ instead of $10\,\mathrm{mg/L}$? Could you still solve the equation without a calculator?
---
No. The equation would be $\left(\frac{1}{2}\right)^{t/6} = \frac{12}{80} = 0.15$, but we cannot write the number $0.15$ as a power of $\frac{1}{2}$. This is where the logarithm comes in: $\frac{t}{6} = \log_{1/2} 0.15$, so $t \approx 16.4\,\mathrm{h}$. Equations like this are exactly what we solve with logarithms.
:::

**From the example to the method.** What did we do? Each step is repeated in every mixed question:

1. **Recognise the tool from the words.** “Halves every $6$ hours” means an exponential function. “When does it fall to” means an equation.
2. **Break down the chain.** First the model, then the equation, and finally the answer to the question. Each link is one small task.
3. **Write down intermediate results.** We wrote down the function $c(t)$ before we put it into an equation. If you make a mistake later, you already have the marks for the model.
4. **Check the sense and the conditions.** Time must be positive. With a logarithm, the expression under it must be positive; with an even root, it must be non-negative. You discard a solution that does not satisfy the condition.

The first step is the hardest. This table for the topics of the first and second years of secondary school will help you.

| in the text | tool: notation |
|---|---|
| halves | exp. function: $c_0 q^t$ |
| when does it reach | logarithm: $\log_q b$ |
| intersection | equation: $f = g$ |
| above the limit | inequality: $f > M$ |
| largest | vertex: $-\frac{b}{2a}$ |
| smallest | vertex: $-\frac{b}{2a}$ |
| root | power: $a^{m/n}$ |
| shadow, scale | similarity: $a' = ka$ |
| gradient, angle | tangent: $\tan \alpha$ |

:::premisli
A question says: “The graph of the function $f(x) = \log_2 (x + 1)$ crosses the line $y = 3$.” Which two tools from the table do you need, and why must you not forget the condition at the end?
---
The tools are the equation (“crosses” means an intersection) and the logarithm. The intersection of the graphs is the equation $\log_2 (x + 1) = 3$; you remove the logarithm by definition, $x + 1 = 2^3 = 8$, so $x = 7$. The condition $x + 1 > 0$ holds here, but in equations where you combine two logarithms you may get a solution that does not satisfy the condition.
:::

In the simulation below (Collection of simulations for the Matura), open Exponential function and set the base between $0$ and $1$. Notice that the graph falls but stays above the $x$-axis; that is why the equation $q^t = b$ with a negative $b$ has no solution.

## Rešeni primeri

### Example 1 (easier): a root in a logarithm

Work out $\log_2 \dfrac{8\sqrt{2}}{\sqrt[3]{4}}$ without a calculator. (roots + powers + logarithm)

**Podatki:** the expression $\log_2 \dfrac{8\sqrt{2}}{\sqrt[3]{4}}$, no calculator
**Iščemo:** the value of the expression

:::formula
$\sqrt[n]{a^m} = a^{m/n}$, $\;\dfrac{a^r \cdot a^s}{a^u} = a^{r + s - u}$, $\;\log_2 2^r = r$
:::

**Rešitev:**

1. We write all the numbers as powers of $2$, because the base of the logarithm is $2$: $8 = 2^3$, $\sqrt{2} = 2^{1/2}$, $\sqrt[3]{4} = 2^{2/3}$.
2. When multiplying powers with the same base we add the exponents, and when dividing we subtract them: $3 + \frac{1}{2} - \frac{2}{3} = \frac{17}{6}$.
3. So the fraction is $2^{17/6}$, and the logarithm returns the exponent.
4. Answer: $\log_2 \dfrac{8\sqrt{2}}{\sqrt[3]{4}} = \dfrac{17}{6}$.

### Example 2: an exponential equation that is a hidden quadratic

Solve the equation $4^x - 3 \cdot 2^{x+1} + 8 = 0$. (exponential equations + quadratic equation)

**Podatki:** the equation $4^x - 3 \cdot 2^{x+1} + 8 = 0$
**Iščemo:** all real solutions $x$

:::formula
$4^x = \left(2^x\right)^2$, $\;2^{x+1} = 2 \cdot 2^x$, new unknown $s = 2^x > 0$
:::

**Rešitev:**

1. We express all the powers in terms of $2^x$: $\left(2^x\right)^2 - 6 \cdot 2^x + 8 = 0$.
2. We introduce $s = 2^x$ and get the quadratic equation $s^2 - 6s + 8 = 0$, which factorises into $(s - 2)(s - 4) = 0$.
3. The solutions are $s_1 = 2$ and $s_2 = 4$; both are positive, so both satisfy the condition $2^x > 0$.
4. We return to $x$: from $2^x = 2$ it follows that $x = 1$, and from $2^x = 4$ that $x = 2$.
5. Check: $4 - 12 + 8 = 0$ and $16 - 24 + 8 = 0$.
6. Answer: the solutions of the equation are $x = 1$ and $x = 2$.

### Example 3 (harder): how fast the body eliminates a drug

A patient gets a drug in a single dose. Every hour the body eliminates the same percentage of the drug that is still in the blood. After $8$ hours a quarter of the initial amount is left in the blood. What percentage of the drug does the body eliminate in one hour? After how many hours is only $10\,\%$ of the initial amount left? Round the percentage to one decimal place and the time to a tenth of an hour. (exponential function + roots + logarithm)

**Podatki:** the fraction left after $8$ hours $\frac{1}{4}$; every hour the amount is multiplied by the same $q$
**Iščemo:** the percentage the body eliminates in one hour; the time $t$ when $10\,\%$ is left

:::formula
$z(t) = z_0 \cdot q^t$, equation $q^8 = \dfrac{1}{4}$, then $q^t = 0.1$
:::

**Rešitev:**

1. Model: after every hour the fraction $q$ is left, and after $8$ hours $q^8$. So we have the equation $q^8 = \frac{1}{4}$.
2. Since $q > 0$, we have $q = \sqrt[8]{\frac{1}{4}} = \sqrt[8]{2^{-2}} = 2^{-1/4} \approx 0.8409$. So every hour $84.09\,\%$ of the drug is left.
3. The part eliminated: $100\,\% - 84.09\,\% = 15.91\,\% \approx 15.9\,\%$.
4. The second question leads to the equation $q^t = 0.1$. The unknown is in the exponent, so we take logarithms of both sides. From $t \cdot \log q = \log 0.1$ it follows that $t = \dfrac{\log 0.1}{\log q}$.
5. With the unrounded $q$ we get $t \approx 13.3\,\mathrm{h}$. Does it make sense? $10\,\%$ is less than a quarter, so the time must be longer than $8$ hours.
6. Answer: the body eliminates about $15.9\,\%$ of the drug in one hour; $10\,\%$ of it is left after about $13.3$ hours.

### Example 4: your turn – a logarithmic equation with a condition

Solve the equation $\log_2 x + \log_2 (x - 2) = 3$. (logarithmic equations + quadratic equation)

**Podatki:** the equation $\log_2 x + \log_2 (x - 2) = 3$
**Iščemo:** solutions $x$ that satisfy the conditions

:::formula
$\log_a A + \log_a B = \log_a (A \cdot B)$; $\;\log_a C = c \Rightarrow C = a^c$
:::

**Rešitev:**

1. Conditions: $x > 0$ and $x - 2 > 0$, together $x > 2$.
2. We combine the logarithms: $\log_2 \big(x(x - 2)\big) = 3$.
3. By the definition of the logarithm we get the equation $x(x - 2) = 8$, or $x^2 - 2x - 8 = 0$.
4. Solve the quadratic equation yourself and check which solution satisfies the condition from step 1.

:::premisli
What are the solutions of the equation?
---
$x^2 - 2x - 8 = (x - 4)(x + 2) = 0$ gives $x = 4$ or $x = -2$. Only $x = 4$ satisfies the condition $x > 2$. Check: $\log_2 4 + \log_2 2 = 2 + 1 = 3$.
:::

## Pogoste napake

- **“The logarithm of a sum is the sum of the logarithms.”** $\log_2 (4 + 4) = 3$, $\log_2 4 + \log_2 4 = 4$. The rule holds for a product: $\log_a (AB) = \log_a A + \log_a B$. You cannot split a sum under a logarithm.
- **Forgotten conditions.** When you combine two logarithms into one, the domain becomes larger. So you may get a false solution, such as $x = -2$ in Example 4. Write down the conditions at the start and check them at the end.
- **The wrong factor with percentages.** “Eliminates $20\,\%$ every hour” does not mean $q = 0.2$ but $q = 0.8$: $80\,\%$ is left. With $q = 0.2$ a fifth would be left after one hour.
- **The root of a sum.** $\sqrt{a^2 + b^2}$ is not $a + b$. Roots and powers get on well with multiplication and division, not with addition.
- **Rounding too early.** If you take $q \approx 0.84$ in Example 3, you get $t \approx 13.2\,\mathrm{h}$ instead of $13.3\,\mathrm{h}$. Keep intermediate results in the calculator and round only the answer.

## Povzetek

- A **mixed question** is a chain of tools from several chapters; solve each link separately.

**Four steps:**

1. Recognise the tool from the words.
2. Break down the chain.
3. Write down intermediate results.
4. Check the sense and the conditions.

- **Halving** or a constant percentage: exponential function $c_0 \cdot q^t$.
- A percentage decrease $p$ gives the factor $q = 1 - \frac{p}{100}$.
- “When” leads to the equation $q^t = b$ and a logarithm.

Write **roots** as powers with a fractional exponent:

$$\sqrt[n]{a^m} = a^{m/n}$$

- You turn an equation with $a^{2x}$ and $a^x$ into a quadratic one with the new unknown $s = a^x > 0$.
- With logarithmic equations, write down the conditions at the start and use them to rule out false solutions.

## Ponovitev

**Formule**
- a decrease of $p\,\%$ per unit of time: $c_0 \cdot q^t$, $\;q = 1 - \frac{p}{100}$ (learn by heart)
- $q^t = b \Rightarrow t \cdot \log q = \log b$ (learn by heart)
- $\sqrt[n]{a^m} = a^{m/n}$ (learn by heart)
- $\log_a (AB) = \log_a A + \log_a B$ (learn by heart)
- $a^{2x}$ and $a^x$: new unknown $s = a^x > 0$ (learn by heart)

**Postopek**
1. Recognise the tool from the words: percentage, logarithm, vertex, equation.
2. Break the question down into a chain of smaller steps.
3. With logarithms, write down the conditions at the start.
4. Write down intermediate results and keep them in the calculator.
5. Check the sense of the answer and the conditions.

**Pazi na**
- You cannot split a sum under a logarithm; the rule holds for a product.
- When you combine logarithms, check the conditions, otherwise a false solution remains.
- “Eliminates $20\,\%$” means $q = 0.8$, not $0.2$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

The function $f(x) = \log_3 (x + 1) - 2$ is given. Write down the equation of the vertical asymptote and calculate the zero and the intersection of the graph with the $y$-axis. (logarithmic function + transformations of graphs + logarithmic equation)

**Rešitev:**

1. The graph of the function $\log_3 x$ is moved by $1$ to the left and by $2$ down, so the asymptote is $x = -1$.
2. Zero: $\log_3 (x + 1) = 2$ gives $x + 1 = 3^2 = 9$, so $x = 8$; the condition $x > -1$ holds.
3. Intersection with the $y$-axis: $f(0) = \log_3 1 - 2 = -2$, the point $(0, -2)$.
4. Answer: asymptote $x = -1$, zero $x = 8$, the intersection with the $y$-axis is $(0, -2)$.

**Točkovanje:** 1 mark for the asymptote $x = -1$, 1 mark for the zero $8$, 1 mark for the intersection $(0, -2)$.

### Question 2: shorter structured question, 6 marks, Paper 2 (with a calculator)

A ramp in front of a health centre covers a height difference of $0.45\,\mathrm{m}$ over a horizontal distance of $6\,\mathrm{m}$. (trigonometric functions + Pythagoras' theorem + similarity)

a) Calculate the angle of inclination of the ramp in degrees, to two decimal places. (2 marks)

b) Calculate the length of the ramp to the nearest centimetre. (2 marks)

c) At a horizontal distance of $2\,\mathrm{m}$ from the lower end there is a vertical supporting pillar under the ramp. How high is it? (2 marks)

**Rešitev:**

1. a) The height and the horizontal distance are the two shorter sides, so $\tan \alpha = \frac{0.45}{6} = 0.075$ and $\alpha \approx 4.29^\circ$.
2. b) The ramp is the hypotenuse: $d = \sqrt{6^2 + 0.45^2} = \sqrt{36.2025} \approx 6.02\,\mathrm{m}$.
3. c) The pillar, the ramp and the ground form a triangle similar to the whole one (common angle $\alpha$, both right-angled). The similarity ratio is $\frac{2}{6} = \frac{1}{3}$, so the pillar is $\frac{0.45}{3} = 0.15\,\mathrm{m}$ high.
4. Answer: the angle of inclination is about $4.29^\circ$, the ramp is about $6.02\,\mathrm{m}$ long, and the pillar is $0.15\,\mathrm{m}$ high.

**Točkovanje:** a) 1 mark for $\tan \alpha = 0.075$ and 1 mark for $4.29^\circ$; b) 1 mark for Pythagoras' theorem with the given data and 1 mark for $6.02\,\mathrm{m}$; c) 1 mark for the proportion or $\tan \alpha \cdot 2$ and 1 mark for $0.15\,\mathrm{m}$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The function $f(x) = -x^2 + 2x + 8$ and the function $h(x) = \log_2 f(x)$ are given. (quadratic function + quadratic inequality + logarithmic function + logarithmic equation)

a) Calculate the zeros and the vertex of the function $f$. (2 marks)

b) Solve the inequality $f(x) \ge 0$. (2 marks)

c) Write down the domain of the function $h$. (1 mark)

d) Solve the equation $h(x) = 3$. (3 marks)

e) Justify that $h$ has a largest value, and calculate it. (2 marks)

**Rešitev:**

1. a) $-x^2 + 2x + 8 = -(x - 4)(x + 2)$, the zeros are $x_1 = -2$ and $x_2 = 4$. The x-coordinate of the vertex is $p = -\frac{2}{2 \cdot (-1)} = 1$, $q = f(1) = 9$, vertex $T(1, 9)$.
2. b) The parabola opens downwards and is above the $x$-axis between the zeros: $x \in [-2, 4]$.
3. c) There must be a strictly positive number under the logarithm, so $D_h = (-2, 4)$.
4. d) $\log_2 f(x) = 3$ gives $f(x) = 8$, so $-x^2 + 2x = 0$, or $x(2 - x) = 0$.
5. d) The solutions $x = 0$ and $x = 2$ lie in $D_h$, so both are valid.
6. e) The function $\log_2$ is strictly increasing, so $h$ is largest where $f$ is largest, at the vertex at $x = 1$.
7. e) $h(1) = \log_2 9 = 2 \log_2 3$.
8. Answer: zeros $-2$ and $4$, vertex $T(1, 9)$; $f(x) \ge 0$ for $x \in [-2, 4]$; $D_h = (-2, 4)$; solutions $0$ and $2$; the largest value of $h$ is $2\log_2 3$ at $x = 1$.

**Točkovanje:** a) 1 mark for the zeros, 1 mark for the vertex; b) 1 mark for stating that $f$ is non-negative between the zeros, 1 mark for the interval $[-2, 4]$; c) 1 mark for the open interval $(-2, 4)$; d) 1 mark for $f(x) = 8$, 1 mark for the solutions $0$ and $2$, 1 mark for checking the condition; e) 1 mark for the justification that the logarithm is increasing, 1 mark for $\log_2 9$.

### Oral question 1

:::premisli
Define the logarithm and list the rules for the logarithm of a product, a quotient and a power. Why do we check the conditions in logarithmic equations?
---
$\log_a x = y$ exactly when $a^y = x$, where $a > 0$, $a \ne 1$ and $x > 0$. Rules: $\log_a (xy) = \log_a x + \log_a y$, $\log_a \frac{x}{y} = \log_a x - \log_a y$, $\log_a x^r = r \log_a x$. When we rewrite an equation with these rules, the domain can become larger; for example, $\log_2 x + \log_2 (x - 2)$ requires $x > 2$, but $\log_2 \big(x(x - 2)\big)$ requires only $x(x - 2) > 0$. That is why we check the solutions against the initial conditions.
:::

### Oral question 2

:::premisli
Describe the exponential function $f(x) = a^x$: its domain, range, where it increases, and its asymptote. How is it related to the logarithmic function?
---
For $a > 0$, $a \ne 1$ we have $D_f = \mathbb{R}$ and $Z_f = (0, \infty)$. For $a > 1$ it is strictly increasing, for $0 < a < 1$ strictly decreasing. The graph passes through $(0, 1)$, and the $x$-axis is a horizontal asymptote. As a map from $\mathbb{R}$ onto $(0, \infty)$ it is bijective, and its inverse function is $\log_a x$; the graphs are symmetric about the line $y = x$.
:::

### Oral question 3

:::premisli
Why does the value of $\sin \alpha$ in a right-angled triangle depend only on the angle $\alpha$ and not on the size of the triangle?
---
All right-angled triangles with the acute angle $\alpha$ have two equal angles, so they are similar by the AA theorem. In similar triangles the ratios of corresponding sides are equal, so the ratio $\frac{a}{c} = \sin \alpha$ is also the same in all of them.
:::

## Drugače: Z analogijo

A mixed question is like a visit to the doctor. The patient describes the symptoms (the text of the question). The doctor recognises the illness (the tool): “halves” is like a fever with flu, a sign that almost always points in the same direction. Then the doctor prescribes treatment step by step (the chain of calculations) and finally does a check-up (the check and the conditions).

A good doctor does not start treatment before making a diagnosis. You too should not start calculating before you know which tool the question calls for. And just as a doctor writes a report, write down each intermediate result: whoever reads after you can see where you have been.

## Drugače: Bolj natančno

Why do false solutions arise at all? Because some steps are not **equivalent**: the new equation can have more solutions than the old one.

- **Combining logarithms.** The equation $\log_2 x + \log_2 (x - 2) = 3$ is defined for $x > 2$. The equation $\log_2 \big(x(x - 2)\big) = 3$ is already defined for $x(x - 2) > 0$, so also for $x < 0$. That is why $x = -2$ appears.
- **Squaring (Higher Level).** From $\sqrt{x + 2} = x$ you get $x + 2 = x^2$ by squaring, which has the solutions $2$ and $-1$. But $\sqrt{1} = 1 \ne -1$, so $-1$ is not a solution.
- **A new unknown.** With $s = 2^x$ we have $s > 0$. If the quadratic equation gave a negative $s$, you would discard it, because $2^x$ is never negative.

Equivalent steps are those you can reverse: adding the same expression, multiplying by a non-zero number, taking logarithms of both sides when they are positive. With all other steps, check the solution.

## Preveri se

? Which expression is different from the other three?
- $\log_2 (4 + 4)$
~ $\log_2 (4 + 4) = \log_2 8 = 3$, the same as the other two. You cannot split a sum under a logarithm into a sum of logarithms.
+ $\log_2 4 + \log_2 4$
- $\sqrt[3]{27}$
~ $\sqrt[3]{27} = 3$, because $3^3 = 27$. It is equal to the other two.
- $9^{\frac{1}{2}}$
~ The fractional exponent $\frac{1}{2}$ means a square root: $9^{\frac{1}{2}} = 3$.
> $\log_2 4 + \log_2 4 = 2 + 2 = 4$, while the other three expressions are equal to $3$. Anyone who thinks that $\log_2 (4 + 4)$ equals $\log_2 4 + \log_2 4$ is caught out here: the rule holds for a product, not for a sum.

? Solve the equation $2^{x + 1} = \sqrt{32}$ (no calculator).
= 1.5 | 0.01
~ 2.5 | This is the value of $x + 1$. At the end you still have to subtract $1$.
~ 4 | You left out the root: $\sqrt{32} = 2^{5/2}$, not $2^5$.
> $\sqrt{32} = 2^{5/2}$, so $x + 1 = \frac{5}{2}$ and $x = \frac{3}{2} = 1.5$.

? The graph shows the concentration of a drug in the blood after one dose; the drug works above $10\,\mathrm{mg/L}$. The doctor doubles the initial dose. By how many hours does the time during which the drug works increase?
:::risba graf
opis: A graph of the drug concentration c against time t from 0 to 24 hours. The curve starts at 80 mg/L; at t = 6 it is 40, at t = 12 it is 20 and at t = 18 it is 10. The dashed horizontal line at c = 10 is the limit of effectiveness.
x: 0 .. 24 | 6 | t [h]
y: 0 .. 90 | 10 | c [mg/L]
f: 80*0,5^(x/6) | modra | 0 .. 24
črta: 0; 10 -> 24; 10 | oranžna črtkano
točka: 6; 40 | (6; 40) | desno
točka: 12; 20 | (12; 20) | nad
:::
= 6 h | 0
~ 18 | This is how long the drug works with the original dose, but a doubled dose does not double the time. It gets from $160$ to $80$ after one half-life, and from there everything is the same as before.
~ 24 | This is the whole time the drug works with the double dose. The question is by how much the time increases: $24 - 18$.
~ 36 | A doubled dose does not double the time. It gets from $160$ to $80$ after one half-life, and from there everything is the same as before.
> From the graph: the concentration halves in $6$ hours. The double dose $160\,\mathrm{mg/L}$ falls to $80\,\mathrm{mg/L}$ in $6$ hours, and then everything goes the same as before. From $160 \cdot \left(\frac{1}{2}\right)^{t/6} = 10$ you get $t = 24\,\mathrm{h}$ instead of $18\,\mathrm{h}$.

? A student is solving $\log_2 (x + 3) + \log_2 (x - 3) = 4$. Which step is wrong?
- 1. Condition: $x > 3$.
~ The condition is correct: both expressions under the logarithm must be positive, and $x - 3 > 0$ requires $x > 3$.
- 2. $\log_2 \big((x + 3)(x - 3)\big) = 4$
~ A sum of logarithms to the same base is the logarithm of the product, so this step is correct.
+ 3. $x^2 - 9 = 8$
- 4. The solutions are $x = \pm\sqrt{17}$, only $\sqrt{17}$ is valid.
~ This step follows correctly from step 3 and uses the condition correctly. The mistake is earlier.
> By the definition of the logarithm, $(x + 3)(x - 3) = 2^4 = 16$, not $8$ (that would be $2^3$ or $2 \cdot 4$). Correct: $x^2 = 25$, $x = 5$; $x = -5$ does not satisfy the condition.

? Put the steps for solving a mixed question in the order you learned in this lesson.
1. Recognise the tool from the words (“halves” means an exponential function).
2. Write down the model or equation and the conditions.
3. Solve link by link and write down intermediate results.
4. Check the solutions against the conditions and the sense of the result.
5. Write the answer in a sentence with the unit.
> First the diagnosis (the tool), then writing it down with the conditions, the calculation step by step, the check and the answer. You write down the conditions before calculating and check them at the end.

:::simboli
c | concentration of the drug in the blood | c(t) = 80 \cdot \left(\frac{1}{2}\right)^{t/6} | mg/L
t | time after the dose | | h
c_0 | initial concentration | | mg/L
q | factor per unit of time | q = 1 - \frac{p}{100} | – | for halving, $q = \frac{1}{2}$; in Question 3, $q$ is the y-coordinate of the vertex
p | percentage that disappears in one unit; x-coordinate of the vertex of the parabola | | | for the vertex, $p = -\frac{b}{2a}$
b | given value on the right-hand side of the equation; coefficient of $x$ | | | in $-\frac{b}{2a}$
M | limit (for example, of effectiveness) | | |
f, g, h | functions | | |
d | length of the ramp | | m |
x | unknown, variable | | |
a | base of a power or coefficient of $x^2$ | | |
n, m | index of the root, exponent | | | in $\sqrt[n]{a^m}$
r, s, u | exponents | | | in Example 2, $s = 2^x$
k | similarity ratio | k = \frac{a'}{a} | – |
a' | side of the image | | |
\alpha | acute angle, angle of inclination | | ° |
A, B, C | expressions under the logarithm | | |
z_0, z | initial and current amount of the drug | z(t) = z_0 \cdot q^t | mg |
:::

<<RACUN
vrednost: 80*(1/2)^(18/6) | 10
resi: 80*(1/2)^(t/6)=10 | t | 18
resi: 80*(1/2)^(t/6)=12 | t | 16.4
vrednost: log(8*sqrt(2)/4^(1/3), 2) | 17/6
vrednost: 3+1/2-2/3 | 17/6
resi: t^2-6*t+8=0 | t | 2, 4
resi: 4^x-3*2^(x+1)+8=0 | x | 1, 2
vrednost: (1/4)^(1/8) | 0.8409
vrednost: 100-100*(1/4)^(1/8) | 15.9
vrednost: log(0.1)/log((1/4)^(1/8)) | 13.3
vrednost: log(0.1)/log(0.84) | 13.2
resi: x^2-2*x-8=0 | x | -2, 4
resi: log(x, 2)+log(x-2, 2)=3 | x | 4
resi: log(x+1, 2)=3 | x | 7
resi: 2^(x+1)=sqrt(32) | x | 3/2
resi: 160*(1/2)^(t/6)=10 | t | 24
resi: log(x+3, 2)+log(x-3, 2)=4 | x | 5
resi: log(x+1, 3)-2=0 | x | 8
vrednost: log(1, 3)-2 | -2
vrednost: atan(0.45/6)*180/pi | 4.29
vrednost: sqrt(6^2+0.45^2) | 6.02
vrednost: 0.45*2/6 | 0.15
resi: -x^2+2*x+8=0 | x | -2, 4
neenacba: -x^2+2*x+8>=0 | x | [-2, 4]
resi: log(-x^2+2*x+8, 2)=3 | x | 0, 2
vrednost: -1+2+8 | 9
resi: sqrt(x+2)=x | x | 2
>>
