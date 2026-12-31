---
izvirnik: bfde0ded87f4
stanje: preverjeno
demo: graf
avtor: AI
---

## Zakaj se tega učimo

An experiment for home: throw a ball vertically upwards and use the stopwatch on your phone to measure how long it is in the air before you catch it again. Let's say you measure $1.0\,\text{s}$. From physics it follows that the height of the ball above your hand after a time $t$ (in seconds) is about $h(t) = 4.9t - 4.9t^2$ metres.

When is the ball $1\,\text{m}$ above your hand? From $4.9t - 4.9t^2 = 1$ you get the equation $4.9t^2 - 4.9t + 1 = 0$. You cannot factorise this trinomial in your head. And does the ball even reach $1.5\,\text{m}$?

You need a formula that solves every quadratic equation, and a number that tells you whether a solution exists before you even start solving. The same calculations are used in space flights: on the Moon the acceleration due to gravity is about six times smaller than on Earth, so the same throw would lift the ball about six times higher.

## Razlaga

**1. Standard form.** A quadratic equation is an equation that can be written in **standard form**

$$ax^2 + bx + c = 0, \qquad a, b, c \in \mathbb{R},\ a \ne 0.$$

The number $a$ is the leading coefficient, $b$ the linear coefficient and $c$ the constant term. The solutions of the equation are exactly the zeros of the quadratic function $f(x) = ax^2 + bx + c$. Before you read off the coefficients, move all the terms to the left so that there is $0$ on the right.

*Preveri:* what are $a$, $b$, $c$ in $3x = 5 - 2x^2$? (The equation is $2x^2 + 3x - 5 = 0$, so $a = 2$, $b = 3$, $c = -5$.)

**2. Incomplete equations.** If $b = 0$ or $c = 0$, you do not need the formula.

- $c = 0$: take out the common factor $x$. From $ax^2 + bx = 0$ it follows that $x(ax + b) = 0$, so $x_1 = 0$ and $x_2 = -\dfrac{b}{a}$.
- $b = 0$: from $ax^2 + c = 0$ it follows that $x^2 = -\dfrac{c}{a}$. If the right-hand side is negative, the solutions are complex: the equation $x^2 = -9$ gives $x_{1{,}2} = \pm 3i$. If it is positive, the equation has the form $x^2 = k$ with $k > 0$.

You can solve the equation $x^2 = k$, where $k > 0$, in two ways:

- **by taking square roots**: $x_{1{,}2} = \pm\sqrt{k}$; the equation $x^2 = 9$ gives $x_{1{,}2} = \pm 3$;
- **by factorising**: move $k$ to the left and use the difference of two squares, $x^2 - k = (x - \sqrt{k})(x + \sqrt{k})$. The equation $x^2 - 9 = 0$ becomes $(x - 3)(x + 3) = 0$, so $x_1 = 3$ or $x_2 = -3$.

The factorisation shows where the $\pm$ comes from: each factor gives its own solution, so you do not lose the negative one. It also works when $k$ is not a perfect square: $x^2 - 5 = (x - \sqrt{5})(x + \sqrt{5})$, and the solutions are $\pm\sqrt{5}$.

*Preveri:* solve $x^2 = 5x$. (From $x(x - 5) = 0$ it follows that $x_1 = 0$ and $x_2 = 5$; do not divide by $x$.)

**3. Factorisable equations.** The idea from point 2 also works for equations of higher degree. An equation is **factorisable** if we can rewrite it so that there is $0$ on the right and a product of factors on the left. We solve it with this rule: a product equals $0$ exactly when at least one factor equals $0$. So from $A \cdot B = 0$ it follows that $A = 0$ or $B = 0$.

1. Move all the terms to the left so that there is $0$ on the right.
2. Factorise the left-hand side: take out a common factor, use the difference of two squares or Vieta's rule, or group the terms in pairs.
3. Set each factor equal to $0$ and solve the simpler equations you get.

Take the equation $x^3 = 4x$. To the left: $x^3 - 4x = 0$. We take out $x$ and get $x(x^2 - 4) = 0$, and with the difference of two squares $x(x - 2)(x + 2) = 0$. The solutions are $x_1 = 0$, $x_2 = 2$ and $x_3 = -2$. So a cubic equation can have three solutions, and you could not have solved it with the quadratic formula alone.

*Preveri:* solve $(x + 1)(x^2 - 9) = 0$. (From $x + 1 = 0$ or $x^2 - 9 = 0$ it follows that $x_1 = -1$, $x_2 = 3$ and $x_3 = -3$.)

**4. The discriminant and the formula.** For every quadratic equation we calculate the **discriminant**

$$D = b^2 - 4ac$$

and the solutions from the formula

$$x_{1{,}2} = \frac{-b \pm \sqrt{D}}{2a}.$$

The fraction bar runs under the whole numerator $-b \pm \sqrt{D}$. Where the formula comes from is explained in the section “More precisely”.

The ball from the introduction: in the equation $4.9t^2 - 4.9t + 1 = 0$ we have $a = 4.9$, $b = -4.9$, $c = 1$.

$$D = 4.9^2 - 4 \cdot 4.9 \cdot 1 = 24.01 - 19.6 = 4.41$$

Since $\sqrt{4.41} = 2.1$, the solutions are $t_{1{,}2} = \dfrac{4.9 \pm 2.1}{9.8}$, so $t_1 \approx 0.29\,\text{s}$ and $t_2 \approx 0.71\,\text{s}$. The ball is at the height $1\,\text{m}$ twice: on the way up and on the way down.

*Preveri:* what is $D$ for $x^2 + 2x - 3 = 0$? ($D = 4 + 12 = 16$.)

:::premisli
Does the ball reach $1.5\,\text{m}$? Predict the sign of the discriminant of the equation $4.9t^2 - 4.9t + 1.5 = 0$, then check.
---
It does not. $D = 24.01 - 4 \cdot 4.9 \cdot 1.5 = 24.01 - 29.4 = -5.39 < 0$, so there is no real time. The ball rises only to about $1.2\,\text{m}$.
:::

**5. What the discriminant tells us.** It tells us what the solutions are like and how the graph of $f(x) = ax^2 + bx + c$ lies relative to the $x$-axis:

- $D > 0$: two different real solutions, the graph crosses the $x$-axis at two points;
- $D = 0$: one double real solution $x_1 = x_2 = -\dfrac{b}{2a}$, the vertex lies on the $x$-axis;
- $D < 0$: two complex conjugate solutions, the graph does not cross the $x$-axis.

In the simulation below (“Quadratic equation and discriminant”), set $a = 1$ and $b = -2$, then change only $c$. The parabola moves up and down. Observe at which value of $c$ the vertex just touches the $x$-axis: there $D = 0$.

*Preveri:* how many real solutions does $x^2 - 6x + 9 = 0$ have? ($D = 36 - 36 = 0$: one double solution, $x = 3$.)

**6. Negative discriminant.** When $D < 0$ there are no real solutions, but there are two complex ones. The negative number $D$ has the square roots $\pm i\sqrt{-D}$, since $\left(i\sqrt{-D}\right)^2 = i^2 \cdot (-D) = D$. So

$$x_{1{,}2} = \frac{-b \pm i\sqrt{-D}}{2a}.$$

The solutions differ only in the sign of the imaginary part, so they are complex conjugates.

*Preveri:* solve $x^2 + 2x + 5 = 0$. ($D = -16$, $x_{1{,}2} = \dfrac{-2 \pm 4i}{2} = -1 \pm 2i$.)

**7. Vieta's formulas.** For the solutions $x_1$ and $x_2$ of the equation $ax^2 + bx + c = 0$ we have

$$x_1 + x_2 = -\frac{b}{a}, \qquad x_1 \cdot x_2 = \frac{c}{a}.$$

The formulas also hold for a double solution (we count it twice) and for complex solutions. We use them for:

- **checking** solutions,
- **forming an equation** with given solutions: $x^2 - (x_1 + x_2)x + x_1 x_2 = 0$,
- **factorising a trinomial**: $ax^2 + bx + c = a(x - x_1)(x - x_2)$, which is the factorised form of the quadratic function,
- calculating expressions such as $x_1^2 + x_2^2$ or $\dfrac{1}{x_1} + \dfrac{1}{x_2}$ without solving the equation.

:::premisli
The equation $x^2 - 10x + 21 = 0$ has integer solutions. Can you guess them without the formula? Why do Vieta's formulas help you with this?
---
The solutions are $3$ and $7$. By Vieta, you are looking for two numbers with sum $10$ and product $21$; among the integer divisors of $21$, only the pair $3$ and $7$ fits.
:::

*Preveri:* which equation with leading coefficient $1$ has the solutions $1$ and $4$? ($x^2 - 5x + 4 = 0$.)

**8. How to solve.** Rewrite the equation in standard form, read off $a$, $b$, $c$, calculate $D$, use the sign of $D$ to find the type of solutions, use the formula and check with Vieta's formulas. If you can quickly factorise the left-hand side, factorising is often the shorter way.

## Rešeni primeri

### Example 1 (easier)

Solve the equation $x^2 - 2x - 15 = 0$ and check the solutions with Vieta's formulas.

**Podatki:** the equation $x^2 - 2x - 15 = 0$, so $a = 1$, $b = -2$, $c = -15$
**Iščemo:** the solutions $x_1$ and $x_2$

:::formula
$D = b^2 - 4ac$, $\; x_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2a}$, $\; x_1 + x_2 = -\dfrac{b}{a}$, $\; x_1 x_2 = \dfrac{c}{a}$
:::

**Rešitev:**

1. Discriminant: $D = (-2)^2 - 4 \cdot 1 \cdot (-15) = 4 + 60 = 64$. Since $D > 0$, there are two real solutions.
2. $\sqrt{D} = 8$, so $x_{1{,}2} = \dfrac{2 \pm 8}{2}$.
3. $x_1 = \dfrac{2 + 8}{2} = 5$ and $x_2 = \dfrac{2 - 8}{2} = -3$.
4. Check: $x_1 + x_2 = 2 = -\dfrac{-2}{1}$ and $x_1 x_2 = -15 = \dfrac{-15}{1}$.
5. Answer: the solutions of the equation are $x_1 = 5$ and $x_2 = -3$.

### Example 2 (medium)

Find out what kind of solutions the equation $2x^2 + 4x + 5 = 0$ has, and calculate them in the set of complex numbers. What does this mean for the graph of the function $f(x) = 2x^2 + 4x + 5$?

**Podatki:** the equation $2x^2 + 4x + 5 = 0$, so $a = 2$, $b = 4$, $c = 5$; the function $f(x) = 2x^2 + 4x + 5$
**Iščemo:** the type of solutions, the solutions $x_1$ and $x_2$ in $\mathbb{C}$, the position of the graph relative to the $x$-axis

:::formula
$D = b^2 - 4ac$; when $D < 0$: $\; x_{1{,}2} = \dfrac{-b \pm i\sqrt{-D}}{2a}$
:::

**Rešitev:**

1. $D = 4^2 - 4 \cdot 2 \cdot 5 = 16 - 40 = -24 < 0$. There are no real solutions; in $\mathbb{C}$ there are two complex conjugate solutions.
2. $\sqrt{-D} = \sqrt{24} = \sqrt{4 \cdot 6} = 2\sqrt{6}$.
3. $x_{1{,}2} = \dfrac{-4 \pm 2\sqrt{6}\, i}{4} = -1 \pm \dfrac{\sqrt{6}}{2}\, i$.
4. Check with Vieta's formulas: the sum is $-1 + (-1) = -2 = -\dfrac{4}{2}$; the product of conjugate numbers is $(m + ni)(m - ni) = m^2 + n^2$, here $(-1)^2 + \left(\dfrac{\sqrt{6}}{2}\right)^2 = 1 + \dfrac{6}{4} = \dfrac{5}{2}$, which is $\dfrac{c}{a}$.
5. Graph: $a = 2 > 0$, the vertex is at $x = -\dfrac{4}{4} = -1$, $f(-1) = 2 - 4 + 5 = 3 > 0$. The parabola opens upwards and lies entirely above the $x$-axis.
6. Answer: the solutions are $x_{1{,}2} = -1 \pm \dfrac{\sqrt{6}}{2}\, i$; because they are not real, the graph of the function $f$ does not cross the $x$-axis.

### Example 3 (harder): a stone on the Moon

An astronaut on the Moon throws a stone vertically upwards with an initial velocity of $3.24\,\text{m/s}$. The acceleration due to gravity on the Moon is $1.62\,\text{m/s}^2$, so the height of the stone above the hand after a time $t$ is $h(t) = 3.24t - 0.81t^2$ (in metres, $t$ in seconds). When is the stone $2.43\,\text{m}$ above the hand? Does it reach $4\,\text{m}$?

**Podatki:** $v_0 = 3.24\,\text{m/s}$, $g = 1.62\,\text{m/s}^2$, $h(t) = 3.24t - 0.81t^2$, heights $h_1 = 2.43\,\text{m}$ and $h_2 = 4\,\text{m}$
**Iščemo:** the times $t$ when $h(t) = h_1$; whether the height $h_2$ is ever reached

:::formula
$h(t) = v_0 t - \dfrac{g}{2}t^2$; the equation $h(t) = h_1$ in standard form: $\dfrac{g}{2}t^2 - v_0 t + h_1 = 0$; $\; D = b^2 - 4ac$, $\; t_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2a}$
:::

**Rešitev:**

1. We rewrite the equation $3.24t - 0.81t^2 = 2.43$ as $0.81t^2 - 3.24t + 2.43 = 0$, so $a = 0.81$, $b = -3.24$, $c = 2.43$.
2. Discriminant: $D = 3.24^2 - 4 \cdot 0.81 \cdot 2.43 = 10.4976 - 7.8732 = 2.6244$. Since $D > 0$, the stone is at this height twice.
3. $\sqrt{D} = 1.62$ and $2a = 1.62$, so $t_{1{,}2} = \dfrac{3.24 \pm 1.62}{1.62}$: $t_1 = 1\,\text{s}$ and $t_2 = 3\,\text{s}$.
4. Check with Vieta: $t_1 + t_2 = 4$, which is $\dfrac{3.24}{0.81}$, and $t_1 t_2 = 3$, which is $\dfrac{2.43}{0.81}$.
5. The height $4\,\text{m}$ gives the equation $0.81t^2 - 3.24t + 4 = 0$ with the discriminant $D = 10.4976 - 4 \cdot 0.81 \cdot 4 = 10.4976 - 12.96 = -2.4624$. Since $D < 0$, there is no real time. (We get the highest point when $D = 0$: from $10.4976 = 4 \cdot 0.81 \cdot h$ it follows that $h = 3.24\,\text{m}$.)
6. Answer: the stone is $2.43\,\text{m}$ above the hand after $1\,\text{s}$ (on the way up) and after $3\,\text{s}$ (on the way down); it does not reach the height $4\,\text{m}$.

### Example 4: your turn

Let $x_1$ and $x_2$ be the solutions of the equation $x^2 - 7x + 3 = 0$. Without solving the equation, calculate $x_1^2 + x_2^2$ and form a quadratic equation with leading coefficient $1$ whose solutions are $x_1^2$ and $x_2^2$.

**Podatki:** the equation $x^2 - 7x + 3 = 0$, so $a = 1$, $b = -7$, $c = 3$; the new equation has leading coefficient $1$ and solutions $x_1^2$, $x_2^2$
**Iščemo:** the value of $x_1^2 + x_2^2$ and the new equation

:::formula
$x_1 + x_2 = -\dfrac{b}{a}$, $\; x_1 x_2 = \dfrac{c}{a}$, $\; x_1^2 + x_2^2 = (x_1 + x_2)^2 - 2x_1 x_2$; the equation with solutions $y_1$, $y_2$: $\; y^2 - (y_1 + y_2)y + y_1 y_2 = 0$
:::

**Rešitev:**

1. Vieta's formulas: $x_1 + x_2 = 7$, $x_1 x_2 = 3$. (Since $D = 49 - 12 = 37 > 0$, the solutions are real.)
2. From $(x_1 + x_2)^2 = x_1^2 + 2x_1 x_2 + x_2^2$ it follows that $x_1^2 + x_2^2 = 7^2 - 2 \cdot 3 = 49 - 6 = 43$. This is the sum of the new solutions.
3. Your turn: calculate the product of the new solutions $x_1^2 \cdot x_2^2$ and form the equation.

:::premisli
What is the product $x_1^2 x_2^2$, and what is the equation we are looking for?
---
$x_1^2 x_2^2 = (x_1 x_2)^2 = 3^2 = 9$, so the equation is $y^2 - 43y + 9 = 0$. Check with approximations: $x_1 \approx 6.54$ and $x_2 \approx 0.46$, so $x_1^2 \approx 42.79$ and $x_2^2 \approx 0.21$; the sum is $43$ and the product about $9$.
:::

### Example 5: a factorisable cubic equation

Solve the equation $x^3 - 2x^2 = 9x - 18$.

**Podatki:** the equation $x^3 - 2x^2 = 9x - 18$
**Iščemo:** all solutions $x$

:::formula
From $A \cdot B = 0$ it follows that $A = 0$ or $B = 0$; $\; x^2 - k = (x - \sqrt{k})(x + \sqrt{k})$
:::

**Rešitev:**

1. We move all the terms to the left: $x^3 - 2x^2 - 9x + 18 = 0$.
2. There is no factor common to all four terms, so we group them in pairs: $x^2(x - 2) - 9(x - 2) = 0$.
3. We take out the common factor $x - 2$: $(x - 2)(x^2 - 9) = 0$.
4. We factorise the second factor as a difference of two squares: $(x - 2)(x - 3)(x + 3) = 0$. (We could also solve the equation $x^2 - 9 = 0$ by taking square roots, $x = \pm 3$.)
5. We set each factor equal to $0$: $x_1 = 2$, $x_2 = 3$ and $x_3 = -3$.
6. Check for $x = -3$: the left-hand side is $-27 - 18 = -45$, the right-hand side $-27 - 18 = -45$. For $x = 3$ both sides equal $9$, and for $x = 2$ both equal $0$.
7. Answer: the solutions of the equation are $x_1 = 2$, $x_2 = 3$ and $x_3 = -3$.

## Pogoste napake

- **Coefficients from an equation that is not in standard form.** In $x^2 = 3x + 4$ it is not true that $c = 4$. Reason: the formula holds only for the form $ax^2 + bx + c = 0$. Correct: first move everything to the left, $x^2 - 3x - 4 = 0$, and only then read off $a = 1$, $b = -3$, $c = -4$.
- **A sign error in $b^2$ and $-b$.** When $b = -3$, we have $b^2 = (-3)^2 = 9$, not $-9$, and $-b = 3$. Reason: the square of a negative number is positive. Correct: always put a negative $b$ in brackets.
- **The fraction bar only under the root.** Writing $-b \pm \dfrac{\sqrt{D}}{2a}$ is wrong. Reason: we divide the whole numerator by $2a$. Correct: $x_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2a}$.
- **Dividing by the unknown.** With $x^2 = 3x$, some people divide by $x$ and get only $x = 3$. Reason: we may divide by $x$ only if $x \ne 0$, so you lose the solution $x = 0$. Correct: $x^2 - 3x = 0$, $x(x - 3) = 0$, $x_1 = 0$, $x_2 = 3$.
- **Factorising when the right-hand side is not $0$.** From $(x - 1)(x - 2) = 6$ it does not follow that $x - 1 = 6$ or $x - 2 = 6$ (wrong). Reason: the conclusion “at least one factor is $0$” holds only when the product equals $0$; you can get the product $6$ in infinitely many ways. Correct: first $x^2 - 3x - 4 = 0$, then $(x - 4)(x + 1) = 0$, so $x_1 = 4$ and $x_2 = -1$.
- **Vieta's formula without the minus** and the conclusion “no solution”. The sum of the solutions is $-\dfrac{b}{a}$, not $\dfrac{b}{a}$. And when $D < 0$, it is not true that the equation has no solutions: it has none in $\mathbb{R}$, but in $\mathbb{C}$ it has two conjugate ones.

## Povzetek

- **Quadratic equation**: $ax^2 + bx + c = 0$, $a \ne 0$.
- Its solutions are the zeros of the function $f(x) = ax^2 + bx + c$.

**Discriminant** and solutions:

$$D = b^2 - 4ac$$

$$x_{1{,}2} = \frac{-b \pm \sqrt{D}}{2a}$$

| $D$ | Solutions |
|:-:|:-|
| $> 0$ | two different real |
| $= 0$ | one double real |
| $< 0$ | two complex conjugate |

- Solve **incomplete equations** by taking out a common factor ($c = 0$) or by taking square roots ($b = 0$); do not divide by $x$.
- You solve $x^2 = k$, $k > 0$, by taking square roots or by factorising $(x - \sqrt{k})(x + \sqrt{k}) = 0$.
- **Factorisable equation**: move everything to the left, factorise the left-hand side, set each factor equal to $0$.
- This is also how you solve equations of higher degree.

**Vieta's formulas:**

$$x_1 + x_2 = -\frac{b}{a}, \quad x_1 x_2 = \frac{c}{a}$$

**Factorisation:**

$$ax^2 + bx + c = a(x - x_1)(x - x_2)$$

**Equation with solutions** $x_1$, $x_2$:

$$x^2 - (x_1 + x_2)x + x_1 x_2 = 0$$

## Ponovitev

**Formule**
- $D = b^2 - 4ac$ (learn by heart)
- $x_{1{,}2} = \dfrac{-b \pm \sqrt{D}}{2a}$ (learn by heart)
- $x_1 + x_2 = -\dfrac{b}{a}$, $\;x_1 x_2 = \dfrac{c}{a}$ (learn by heart)
- $ax^2 + bx + c = a(x - x_1)(x - x_2)$ (learn by heart)

**Postopek**
1. Move everything to the left: $ax^2 + bx + c = 0$.
2. Read off $a$, $b$ and $c$ with their signs.
3. Solve an incomplete equation by taking out a common factor or by taking square roots.
4. If you can, factorise the left-hand side and set each factor equal to $0$.
5. Otherwise calculate $D$ and the solutions with the formula; when $D < 0$ there are no real solutions.

**Pazi na**
- Read off the coefficients only from the standard form with $0$ on the right.
- Put a negative $b$ in brackets: $(-3)^2 = 9$.
- Do not divide by $x$: take it out as a factor and keep the solution $x = 0$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Solve the equation $(x - 3)^2 = 2x - 6$.

**Rešitev:**

1. We write the right-hand side as $2x - 6 = 2(x - 3)$ and move everything to the left: $(x - 3)^2 - 2(x - 3) = 0$.
2. We take out the common factor $x - 3$: $(x - 3)(x - 3 - 2) = 0$, so $(x - 3)(x - 5) = 0$.
3. The product equals $0$ when at least one factor equals $0$: $x_1 = 3$ or $x_2 = 5$. We must not divide by $x - 3$, because we would lose the solution $x = 3$.
4. Check: for $x = 3$ both sides equal $0$, and for $x = 5$ both equal $4$.
5. Answer: the solutions are $x_1 = 3$ and $x_2 = 5$.

**Točkovanje:** 1 mark for writing the equation with zero on the right (or the standard form $x^2 - 8x + 15 = 0$), 1 mark for the factorisation $(x - 3)(x - 5) = 0$, 1 mark for both solutions.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The equation $x^2 - 6x + c = 0$ is given, where $c$ is a real number.

a) For which values of $c$ does the equation have two different real solutions? (2 marks)
b) One solution of the equation is $x_1 = 2$. Without using the formula for the solutions, find the other solution $x_2$ and the number $c$. (2 marks)
c) Let $c = 13$. Solve the equation in the set of complex numbers and check the solutions with Vieta's formulas. (3 marks)

**Rešitev:**

1. a) The discriminant is $D = (-6)^2 - 4 \cdot 1 \cdot c = 36 - 4c$.
2. a) There are two different real solutions when $D > 0$: from $36 - 4c > 0$ it follows that $c < 9$.
3. b) By Vieta, $x_1 + x_2 = 6$, so $x_2 = 6 - 2 = 4$.
4. b) Likewise $x_1 x_2 = c$, so $c = 2 \cdot 4 = 8$. Check: $2^2 - 6 \cdot 2 + 8 = 0$.
5. c) $D = 36 - 52 = -16 < 0$, so there are no real solutions; $\sqrt{-D} = 4$.
6. c) $x_{1{,}2} = \dfrac{6 \pm 4i}{2} = 3 \pm 2i$.
7. c) Sum: $(3 + 2i) + (3 - 2i) = 6 = -\dfrac{-6}{1}$. Product: $(3 + 2i)(3 - 2i) = 9 + 4 = 13 = \dfrac{13}{1}$.
8. Answer: a) $c < 9$; b) $x_2 = 4$, $c = 8$; c) $x_{1{,}2} = 3 \pm 2i$.

**Točkovanje:** a) 1 mark for $D = 36 - 4c$, 1 mark for $c < 9$; b) 1 mark for $x_2 = 4$, 1 mark for $c = 8$; c) 1 mark for $D = -16$, 1 mark for the solutions $3 \pm 2i$, 1 mark for checking the sum and product.

### Question 3 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

A picture measuring $40\,\text{cm} \times 30\,\text{cm}$ is surrounded by a mount (a cardboard border) that is $x$ centimetres wide on all four sides.

a) Show that the area of the mount (without the picture) is $P(x) = 4x^2 + 140x$ in $\text{cm}^2$. (2 marks)
b) How wide must the mount be for its area to equal the area of the picture? Round the result to the nearest millimetre. (3 marks)
c) Justify that the function $P$ is increasing on the interval $[0, \infty)$, and conclude from this that the equation $P(x) = S$ has exactly one positive solution for every positive number $S$. (2 marks)
d) Another picture has the same area but measures $60\,\text{cm} \times 20\,\text{cm}$. How wide a mount does it need for the area of the mount to equal the area of the picture? Round the result to the nearest millimetre and explain why the mount is narrower than for the first picture. (3 marks)

**Rešitev:**

1. a) The outer dimensions are $40 + 2x$ and $30 + 2x$, so the area of the whole rectangle is $(40 + 2x)(30 + 2x) = 4x^2 + 140x + 1200$.
2. a) We subtract the area of the picture $1200\,\text{cm}^2$: $P(x) = 4x^2 + 140x$.
3. b) The equation $4x^2 + 140x = 1200$ after dividing by $4$: $x^2 + 35x - 300 = 0$.
4. b) $D = 35^2 + 4 \cdot 300 = 2425$, $x_{1{,}2} = \dfrac{-35 \pm \sqrt{2425}}{2}$, so $x_1 \approx 7.1221$ and $x_2 \approx -42.1221$.
5. b) The width cannot be negative, so only $x_1 \approx 7.1\,\text{cm}$ fits.
6. c) The graph of the function $P$ is a parabola opening upwards ($4 > 0$) with its vertex at $x = -\dfrac{140}{2 \cdot 4} = -17.5$. To the right of the vertex the function is increasing, so it is increasing on the whole interval $[0, \infty)$.
7. c) Since $P(0) = 0$ and $P$ increases without bound on $[0, \infty)$, it takes every positive value $S$ at exactly one $x > 0$. (The same follows from Vieta's formulas: the solutions of the equation $4x^2 + 140x - S = 0$ have the product $-\dfrac{S}{4} < 0$, so exactly one is positive.)
8. d) The area of the mount is now $(60 + 2x)(20 + 2x) - 1200 = 4x^2 + 160x$. The equation $4x^2 + 160x = 1200$ gives $x^2 + 40x - 300 = 0$.
9. d) $D = 1600 + 1200 = 2800$, the positive solution is $x = \dfrac{-40 + \sqrt{2800}}{2} \approx 6.4575$, so $x \approx 6.5\,\text{cm}$.
10. d) The linear term of the area of the mount is the perimeter of the picture times $x$: $140x$ for the first picture and $160x$ for the second. For the same area, an elongated picture has a larger perimeter, so each centimetre of width gives more cardboard and a narrower mount is enough.
11. Answer: b) about $7.1\,\text{cm}$; d) about $6.5\,\text{cm}$, because the second picture has a larger perimeter.

**Točkovanje:** a) 1 mark for the outer dimensions $40 + 2x$ and $30 + 2x$, 1 mark for $P(x) = 4x^2 + 140x$; b) 1 mark for the equation in standard form, 1 mark for the solutions (values before rounding), 1 mark for $x \approx 7.1\,\text{cm}$ with the negative solution ruled out; c) 1 mark for the vertex at $x = -17.5$ and the function $P$ increasing on $[0, \infty)$, 1 mark for the conclusion that there is exactly one positive solution (a justification with Vieta's formulas is also accepted); d) 1 mark for the equation $x^2 + 40x - 300 = 0$, 1 mark for $x \approx 6.5\,\text{cm}$ and 1 mark for the justification using the perimeter.

### Oral question 1

:::premisli
Derive the formula for the solutions of the quadratic equation $ax^2 + bx + c = 0$ by completing the square.
---
We divide the equation by $a \ne 0$ and get $x^2 + \frac{b}{a}x + \frac{c}{a} = 0$. We complete the square on the left-hand side and get $\left(x + \frac{b}{2a}\right)^2 = \frac{b^2 - 4ac}{4a^2}$. Since $4a^2 > 0$, the right-hand side has the same sign as the discriminant $D = b^2 - 4ac$. When $D \ge 0$ we take square roots and get $x + \frac{b}{2a} = \pm \frac{\sqrt{D}}{2a}$, so $x_{1{,}2} = \frac{-b \pm \sqrt{D}}{2a}$. When $D < 0$ we take square roots in the complex numbers and get $x_{1{,}2} = \frac{-b \pm i\sqrt{-D}}{2a}$.
:::

### Oral question 2

:::premisli
Write down Vieta's formulas for the solutions of a quadratic equation and prove them.
---
For the solutions $x_1$ and $x_2$ of the equation $ax^2 + bx + c = 0$ we have $x_1 + x_2 = -\frac{b}{a}$ and $x_1 x_2 = \frac{c}{a}$. The solutions are $\frac{-b + \sqrt{D}}{2a}$ and $\frac{-b - \sqrt{D}}{2a}$, so when we add them the roots cancel out and the sum is $\frac{-2b}{2a} = -\frac{b}{a}$. When we multiply them, we use the difference of two squares and get $\frac{b^2 - D}{4a^2} = \frac{4ac}{4a^2} = \frac{c}{a}$. The formulas also hold for a double solution and for complex solutions.
:::

### Oral question 3

:::premisli
Give an example of a quadratic equation that has no real solutions, and explain what solutions it has in the complex numbers.
---
An example is the equation $x^2 + 4 = 0$ with the discriminant $D = -16 < 0$. The square of a real number is not negative, so there is no real solution. In the complex numbers the solutions are $x_{1{,}2} = \pm 2i$, since $(2i)^2 = -4$. When $D < 0$, the solutions of an equation with real coefficients are always complex conjugates.
:::

## Drugače: Na sliki

You can think of solving a quadratic equation as a question: **where does the parabola $y = ax^2 + bx + c$ cross the $x$-axis?** The discriminant is then like a forecast you make before you even look at the graph.

Imagine a parabola opening upwards that you slowly raise (you increase $c$). As long as its vertex is below the $x$-axis, its arms cross the $x$-axis at two points, $D > 0$. As you keep raising it, the intersections move closer to the axis of symmetry until they merge into one point: the vertex just touches the axis, $D = 0$. If you raise the parabola even higher, it floats above the axis and there are no more intersections, $D < 0$. The solutions then “escape” from the real line into the complex plane, where they lie symmetrically above and below the real axis, since they are conjugates.

On the graph you can also see Vieta's formula for the sum: the zeros are symmetric about the line $x = -\dfrac{b}{2a}$, so their sum is twice this value, $-\dfrac{b}{a}$. When $D < 0$ the axis of symmetry remains but there are no zeros: the real part of both complex solutions is exactly $-\dfrac{b}{2a}$.

## Drugače: Korak za korakom s številkami

Solve the equation $x(3x + 4) = 2 - x$.

1. **Remove the brackets:** $3x^2 + 4x = 2 - x$.
2. **Move everything to the left-hand side:** $3x^2 + 4x + x - 2 = 0$, so $3x^2 + 5x - 2 = 0$.
3. **Read off the coefficients:** $a = 3$, $b = 5$, $c = -2$.
4. **Discriminant:** $D = 5^2 - 4 \cdot 3 \cdot (-2) = 25 + 24 = 49$. Since $D > 0$, we expect two real solutions. Since $49 = 7^2$, they will be rational.
5. **Formula:** $x_{1{,}2} = \dfrac{-5 \pm 7}{6}$, so $x_1 = \dfrac{2}{6} = \dfrac{1}{3}$ and $x_2 = \dfrac{-12}{6} = -2$.
6. **Check with Vieta:** $x_1 + x_2 = \dfrac{1}{3} - 2 = -\dfrac{5}{3} = -\dfrac{b}{a}$ and $x_1 x_2 = -\dfrac{2}{3} = \dfrac{c}{a}$.
7. **Check in the original equation** for $x = -2$: in the brackets we have $3 \cdot (-2) + 4 = -2$, the left-hand side is $-2 \cdot (-2) = 4$, the right-hand side $2 - (-2) = 4$. For $x = \dfrac{1}{3}$: the left-hand side is $\dfrac{1}{3} \cdot 5 = \dfrac{5}{3}$, the right-hand side $2 - \dfrac{1}{3} = \dfrac{5}{3}$. Both solutions are correct.
8. **Factorisation:** $3x^2 + 5x - 2 = 3\left(x - \dfrac{1}{3}\right)(x + 2) = (3x - 1)(x + 2)$.

## Drugače: Bolj natančno

**Deriving the formula.** We divide the equation $ax^2 + bx + c = 0$ by $a \ne 0$ and complete the square:

$$x^2 + \frac{b}{a}x + \frac{c}{a} = 0 \;\Longrightarrow\; \left(x + \frac{b}{2a}\right)^2 = \frac{b^2 - 4ac}{4a^2} = \frac{D}{4a^2}.$$

The denominator $4a^2$ is positive, so the sign of the right-hand side is the same as the sign of $D$. When $D \ge 0$ we take square roots: $x + \dfrac{b}{2a} = \pm \dfrac{\sqrt{D}}{2a}$, which gives us the formula. When $D < 0$ we take square roots in $\mathbb{C}$: the negative number $\dfrac{D}{4a^2}$ has the square roots $\pm \dfrac{i\sqrt{-D}}{2a}$.

**Proof of Vieta's formulas.** We add the solutions from the formula: the roots cancel out, $x_1 + x_2 = \dfrac{-2b}{2a} = -\dfrac{b}{a}$. For the product we use the difference of two squares:

$$x_1 x_2 = \frac{(-b)^2 - D}{4a^2} = \frac{b^2 - b^2 + 4ac}{4a^2} = \frac{c}{a}.$$

**Factorisation.** From Vieta's formulas it follows that $a(x - x_1)(x - x_2) = a\left(x^2 - (x_1 + x_2)x + x_1 x_2\right) = ax^2 + bx + c$. So a quadratic trinomial with $D \ge 0$ factorises into linear factors with real coefficients, while with $D < 0$ it does so only in $\mathbb{C}$. That is why a quadratic equation with real coefficients always has two solutions in $\mathbb{C}$, if we count a double solution twice.

## Preveri se

? The graph of the function $f(x) = ax^2 + bx + c$ only touches the $x$-axis, at a single point. What is true of the equation $ax^2 + bx + c = 0$?
- $D > 0$, the equation has two different real solutions.
~ Two different real solutions mean two intersections with the $x$-axis, but here there is one point.
+ $D = 0$, the equation has one double real solution.
- $D < 0$, the equation has no solution at all.
~ When $D < 0$ the parabola does not reach the axis at all. Besides, the equation then has two solutions in $\mathbb{C}$.
> The point of contact is the vertex on the $x$-axis: $x_1 = x_2 = -\dfrac{b}{2a}$. This happens exactly when $D = 0$.

? Estimate the solutions of the equation $x^2 - 7x + 3 = 0$, given that $\sqrt{37} \approx 6$.
- about $-6.5$ and $-0.5$
~ The formula contains $-b$: for $b = -7$ we have $-b = 7$, not $-7$.
- about $10$ and $4$
~ You divided only the root by $2$, not the whole numerator. The fraction bar runs under $-b \pm \sqrt{D}$.
+ about $6.5$ and $0.5$
> $D = 49 - 12 = 37$, $x_{1{,}2} = \dfrac{7 \pm \sqrt{37}}{2} \approx \dfrac{7 \pm 6}{2}$, so about $6.5$ and $0.5$. The sum $7$ agrees with Vieta.

? Why does the equation $ax^2 + bx + c = 0$ always have two different real solutions when $a$ and $c$ have different signs?
- Because then $b$ is certainly positive.
~ This condition says nothing about the sign of $b$; $b$ can also be $0$ or negative.
- The statement is not true, since a large $b$ can make $D$ negative.
~ $D$ contains $b^2$, which is never negative, so it can only increase $D$.
+ Because then $-4ac > 0$, and $b^2$ is not negative, so $D > 0$.
> With different signs $ac < 0$, so $-4ac > 0$ and $D = b^2 - 4ac > 0$. The product of the solutions $\dfrac{c}{a}$ is negative: one solution is positive, the other negative.

? Which equation has the solutions $2$ and $-5$?
+ $x^2 + 3x - 10 = 0$
- $x^2 - 3x - 10 = 0$
~ You substituted the sum $-3$ without the minus from Vieta's formula. The linear term is $-(x_1 + x_2)x = +3x$.
- $x^2 + 3x + 10 = 0$
~ The product of the solutions is $2 \cdot (-5) = -10$, not $10$.
> The sum of the solutions is $-3$ and the product $-10$, so $x^2 - (-3)x + (-10) = x^2 + 3x - 10 = 0$.

? On Mars the acceleration due to gravity is $3.72\,\text{m/s}^2$. A stone thrown vertically upwards at a speed of $10\,\text{m/s}$ is at a height of $h(t) = 10t - 1.86t^2$ metres after a time $t$. How many times during its flight is it at a height of $15\,\text{m}$? Enter a number.
= 0 | 0
~ 2 | The equation $1.86t^2 - 10t + 15 = 0$ has two solutions only in $\mathbb{C}$, but time must be real. When $D < 0$ there is no real time.
~ 1 | A single time at this height (the highest point) would mean $D = 0$, but here $D$ is negative.
> $D = 10^2 - 4 \cdot 1.86 \cdot 15 = 100 - 111.6 = -11.6 < 0$. There is no real time; the stone rises only to about $13.4\,\text{m}$.

? (no calculator) How many real solutions does the equation $x^3 = 16x$ have?
= 3 | 0
~ 2 | You lost one solution: either you divided by $x$ and left out $x = 0$, or you forgot $-4$ in $x^2 = 16$.
~ 1 | You got only $x = 4$: you divided by $x$ and forgot the $\pm$ when taking square roots.
> To the left: $x^3 - 16x = 0$, factorised $x(x - 4)(x + 4) = 0$. The solutions are $0$, $4$ and $-4$.

:::simboli
a | leading coefficient (of $x^2$) | | | $a \ne 0$
b | linear coefficient (of $x$) | | |
c | constant term | | |
x | unknown | | |
D | discriminant | D = b^2 - 4ac | | $D > 0$: two real, $D = 0$: one double, $D < 0$: complex
x_{1,2} | the solutions of the quadratic equation | x_{1{,}2} = \frac{-b \pm \sqrt{D}}{2a} | |
x_1, x_2 | the first and second solutions | | | $x_1 + x_2 = -\frac{b}{a}$, $x_1 x_2 = \frac{c}{a}$
x_3 | the third solution of the factorisable equation | | |
k | the right-hand side of the equation $x^2 = k$ | | | $k > 0$: solutions $\pm\sqrt{k}$
A, B | the factors of the product in a factorisable equation | | | from $A \cdot B = 0$ it follows that $A = 0$ or $B = 0$
i | imaginary unit | i^2 = -1 | |
y | the unknown of the new equation | | |
y_1, y_2 | the solutions of the new equation | | |
t | time | | s
t_{1,2} | the times when the object is at a given height | t_{1{,}2} = \frac{-b \pm \sqrt{D}}{2a} | s
h | height above the hand | h(t) = v_0 t - \frac{g}{2}t^2 | m
h_1 | given height | | m
h_2 | the height we check to see whether it is reached | | m
v_0 | initial velocity | | m/s
g | acceleration due to gravity | | m/s^2 | on the Moon $1.62\,\mathrm{m/s^2}$
P | area of the mount | P(x) = 4x^2 + 140x | cm^2 | in the Matura question; $x$ is the width of the mount in cm
S | given area of the mount | | cm^2 | in the Matura question
:::

<<RACUN
resi: (x-3)^2=2*x-6 | x | 3, 5
enako: (x-3)^2-2*(x-3) | (x-3)*(x-5)
neenacba: 36-4*c>0 | c | (-oo, 9)
resi: 2^2-6*2+c=0 | c | 8
resi: x^2-6*x+8=0 | x | 2, 4
vrednost: 36-4*13 | -16
vrednost: (3+2*I)^2-6*(3+2*I)+13 | 0
vrednost: (3-2*I)^2-6*(3-2*I)+13 | 0
vrednost: (3+2*I)*(3-2*I) | 13
vrednost: (3+2*I)+(3-2*I) | 6
enako: (40+2*x)*(30+2*x)-1200 | 4*x^2+140*x
resi: 4*x^2+140*x=1200 | x | -35/2-5*sqrt(97)/2, -35/2+5*sqrt(97)/2
vrednost: (-35+sqrt(2425))/2 | 7.1221
vrednost: (-35-sqrt(2425))/2 | -42.1221
vrednost: -140/(2*4) | -17.5
enako: (60+2*x)*(20+2*x)-1200 | 4*x^2+160*x
resi: x^2+40*x-300=0 | x | -20-10*sqrt(7), -20+10*sqrt(7)
vrednost: (-40+sqrt(2800))/2 | 6.4575
vrednost: (2*I)^2+4 | 0
vrednost: (-2*I)^2+4 | 0
resi: x^2=9 | x | -3, 3
resi: x^2=5 | x | -sqrt(5), sqrt(5)
enako: (x-sqrt(5))*(x+sqrt(5)) | x^2-5
resi: x^3=4*x | x | -2, 0, 2
resi: (x+1)*(x^2-9)=0 | x | -3, -1, 3
resi: x^3-2*x^2=9*x-18 | x | -3, 2, 3
enako: x^2*(x-2)-9*(x-2) | x^3-2*x^2-9*x+18
enako: (x-2)*(x-3)*(x+3) | x^3-2*x^2-9*x+18
vrednost: (-3)^3-2*(-3)^2 | -45
vrednost: 9*(-3)-18 | -45
resi: (x-1)*(x-2)=6 | x | -1, 4
resi: x^3=16*x | x | -4, 0, 4
>>
