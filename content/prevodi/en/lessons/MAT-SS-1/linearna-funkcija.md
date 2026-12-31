---
izvirnik: 9e2ea2b8a95b
stanje: preverjeno
demo: linearna
avtor: AI
---

## Zakaj se tega učimo

A mobile plan costs $5\,\text{€}$ per month, and every gigabyte (GB) of data used costs another $2\,\text{€}$. How much do you pay if you use $3\,\text{GB}$? And for $7\,\text{GB}$? You quickly work out $11\,\text{€}$ and $19\,\text{€}$. Each additional GB adds the same $2\,\text{€}$, so the price grows at a constant rate.

It is exactly this steady growth that a linear function describes. A linear function is the simplest way of describing change at a constant rate: the price depending on the number of items bought, the distance at constant speed, the cost of a taxi depending on the kilometres travelled. If you know the formula, you can **predict a value you have not yet measured**, and find out when something important happens (e.g. when the balance in an account will be zero). The linear function is also the foundation for the equations, inequalities and systems of equations that follow.

## Razlaga

**1. Definition.** A linear function is a function of the form

$$f(x) = kx + n, \qquad \text{or} \qquad y = kx + n,$$

where $k$ and $n$ are real numbers. The variable $x$ is independent (you choose it yourself), while $y$ is the dependent variable (you calculate it). The price of the plan from the introduction is $y = 2x + 5$: $x$ is the number of GB, $y$ the price in euros.

*Hitri preizkus:* is $y = 3x^2 + 1$ a linear function? (No, because $x$ appears squared.)

**2. The meaning of the numbers $k$ and $n$.**

- $k$ is the **gradient**. It tells you by how much $y$ changes when $x$ increases by $1$. In the plan $k = 2$: each GB adds $2\,\text{€}$.
- $n$ is the **y-intercept** (the initial value). It tells you what $y$ is at $x = 0$, that is, where the graph crosses the $y$-axis: at the point $(0, n)$. In the plan $n = 5$: this is what you pay even if you use nothing.

*Hitri preizkus:* what are $k$ and $n$ for $y = 0.5x + 8$? ($k = 0.5$; $n = 8$.)

**3. The graph.** The graph of a linear function is a **straight line**. Two points are enough to draw it. The easiest way is to take the point $(0, n)$ and one more, which you get by substituting any $x$. For the plan these are $(0, 5)$ and $(3, 11)$:

:::risba graf
opis: The graph of the function y = 2x + 5 for x from 0 to 6. The line passes through the points (0, 5) and (3, 11) and ends at (6, 17).
x: 0 .. 6 | 1 | x (GB)
y: 0 .. 18 | 2 | y (€)
f: 2*x + 5 | modra | 0 .. 6
točka: 0; 5 | (0, 5) | desno
točka: 3; 11 | (3, 11) | desno
:::

*Hitri preizkus:* which point of the graph gives the price for $6\,\text{GB}$? (The point $(6, 17)$, so $17\,\text{€}$.)

**4. The gradient and the position of the line.**

- $k > 0$: the function is **increasing** (the line goes up from left to right).
- $k < 0$: the function is **decreasing** (the line goes down).
- $k = 0$: the function is **constant**, $y = n$, and the line is horizontal.
- The larger $|k|$ is, the steeper the line.

In the picture $k = 1$ and $n = 2$; in the app you can change them with the sliders below the picture. The dashed step shows the gradient: when you go $1$ to the right from the point $(0, n)$, the line rises by $k$ (for negative $k$ it falls).

:::risba graf
opis: The graph of the line y = kx + n in a coordinate system from −6 to 6 on both axes. In the app, sliders change the gradient k from −3 to 3 and the y-intercept n from −3 to 3. The chosen values are k = {k} and n = {n}: the line crosses the y-axis at the point (0, {n}), and the dashed step goes from this point 1 to the right and then by k to the line.
x: -6 .. 6
y: -6 .. 6
enako: da
drsnik: k | -3 .. 3 | 0,5 | 1 | gradient k
drsnik: n | -3 .. 3 | 1 | 2 | y-intercept n
f: k*x + n
črta: 0; n -> 1; n -> 1; k + n | oranžna črtkano
točka: 0; n | (0, {n}) | levo | oranžna
podnapis: y = kx + n for k = {k} and n = {n}
:::

In the simulation below (“Graph of the function y = kx + n”) set $n = 5$ and move $k$ from $2$ to $-2$. Notice that the line turns about the point $(0, 5)$ and that it is horizontal at $k = 0$.

:::premisli
Another provider offers the plan $y = 3x + 2$. Which graph is steeper, and why do the lines cross somewhere?
---
The steeper one is $y = 3x + 2$, because $3 > 2$. It starts lower ($2 < 5$) but grows faster, so at some point it catches up with the other line (at $x = 3$ both prices are $11\,\text{€}$).
:::

**5. Calculating the gradient from two points.** If you know the points $A(x_1, y_1)$ and $B(x_2, y_2)$, where $x_1 \ne x_2$, then

$$k = \frac{y_2 - y_1}{x_2 - x_1}.$$

The fraction tells you how much $y$ changes per unit change in $x$.

*Hitri preizkus:* what is $k$ through $(0, 5)$ and $(3, 11)$? ($k = \dfrac{6}{3} = 2$, the same as for the plan.)

**6. The zero.** A zero of a function is a value of $x$ at which $f(x) = 0$. On the graph it is the intersection with the $x$-axis, the point $(x_0, 0)$. We find it by solving the equation $kx + n = 0$:

$$x_0 = -\frac{n}{k}, \qquad k \ne 0.$$

If $k = 0$ and $n \ne 0$, there is no zero (the line is parallel to the $x$-axis). If $k = 0$ and $n = 0$, every $x$ is a zero.

:::premisli
A phone battery is at $100\,\%$ and loses $10\,\%$ every hour: $y = -10x + 100$. What does the zero mean in this story, and why does the price plan $y = 2x + 5$ have no zero for $x \ge 0$?
---
The zero $x_0 = 10$ means that the phone is flat after $10$ hours. With the plan the price only grows from $5\,\text{€}$ upwards, so for $x \ge 0$ it is never $0$ (the zero $-2.5$ makes no sense, as the number of GB cannot be negative).
:::

## Rešeni primeri

### Example 1 (easier): the graph and the zero

Draw the graph of the function $f(x) = 2x - 4$ and calculate its zero.

**Podatki:** $f(x) = 2x - 4$
**Iščemo:** two points of the graph and the zero $x_0$

:::formula
$f(x) = kx + n$, the intersection with the $y$-axis is $(0, n)$; the zero: $f(x_0) = 0$
:::

**Rešitev:**

1. We read off: $k = 2$, $n = -4$. Since $k > 0$, the function is increasing.
2. The first point is the intersection with the $y$-axis: $(0, -4)$. Why: at $x = 0$ we have $f(0) = n$.
3. The second point: we choose $x = 3$, $f(3) = 2 \cdot 3 - 4 = 2$, so $(3, 2)$.
4. We draw a line through the points $(0,-4)$ and $(3{,}2)$.
5. The zero: $2x - 4 = 0$, so $2x = 4$ and $x_0 = 2$. Why: the zero is the $x$ at which $y = 0$.
6. We check: $f(2) = 2 \cdot 2 - 4 = 0$. ✓ The point $(2, 0)$ lies on the line between the two chosen points, which makes sense.
7. Answer: the line passes through $(0, -4)$ and $(3, 2)$, and the zero of the function is $x_0 = 2$.

### Example 2: a function from two points

A line passes through the points $A(1, 5)$ and $B(4, -1)$. Write down the equation of the function and calculate its zero.

**Podatki:** $A(1, 5)$, $B(4, -1)$
**Iščemo:** the equation $y = kx + n$ and the zero $x_0$

:::formula
$k = \dfrac{y_2 - y_1}{x_2 - x_1}$, then $n$ from $y_1 = k x_1 + n$
:::

**Rešitev:**

1. Gradient: $k = \dfrac{-1 - 5}{4 - 1} = \dfrac{-6}{3} = -2$. Why: the fraction gives the change in $y$ per unit of $x$. Since $k < 0$, the function is decreasing, which agrees with $y$ falling from $5$ to $-1$.
2. We write $y = -2x + n$ and substitute the point $A$: $5 = -2 \cdot 1 + n$.
3. We solve: $n = 5 + 2 = 7$.
4. The equation: $y = -2x + 7$.
5. We check with the other point: $-2 \cdot 4 + 7 = -8 + 7 = -1$. ✓
6. The zero: $-2x + 7 = 0$, $x_0 = \dfrac{7}{2} = 3.5$. Why: on the $x$-axis $y = 0$.
7. Answer: the function is $y = -2x + 7$ and its zero is $x_0 = 3.5$.

### Example 3 (harder): a word problem, the last step is yours

A provider charges a monthly fee of $3\,\text{€}$ for a tablet and $1.20\,\text{€}$ for each GB used. (a) Write down the price function. (b) How much is the bill for $15\,\text{GB}$? (c) How many GB did we use if the bill is $27\,\text{€}$?

**Podatki:** monthly fee $3\,\text{€}$, price of one GB $1.20\,\text{€}$, usage $15\,\text{GB}$, bill $27\,\text{€}$
**Iščemo:** the price function, the bill for $15\,\text{GB}$ and the usage for a bill of $27\,\text{€}$

:::formula
$y = kx + n$: $k$ is the price of one GB, $n$ is the monthly fee
:::

**Rešitev:**

1. **Variables.** Let $x$ be the number of GB used and $y$ the bill in euros.
2. **(a)** At $x = 0$ we pay $3$, so $n = 3$. Each GB adds $1.20$, so $k = 1.2$. The function: $y = 1.2x + 3$.
3. **(b)** We substitute $x = 15$: $y = 1.2 \cdot 15 + 3 = 18 + 3 = 21$. The bill is $21\,\text{€}$.
4. **(c)** Here $y$ is known and we are looking for $x$, so we write the equation $1.2x + 3 = 27$. Solve it yourself and check by substitution.

:::premisli
How many GB did we use if the bill is $27\,\text{€}$?
---
We subtract $3$: $1.2x = 24$. We divide by $1.2$: $x = 20$. Check: $1.2 \cdot 20 + 3 = 27$. We used $20\,\text{GB}$; for $15\,\text{GB}$ the bill is $21\,\text{€}$.
:::

## Pogoste napake

- **Mixing up $k$ and $n$.** “In $y = -4x + 1$ the first number is the y-intercept, so $(0, -4)$.” Wrong: $k$ is the number next to $x$ (the gradient), $n$ is the constant term. Fix: first underline the term with $x$; in $y = -4x + 1$ we have $k = -4$, $n = 1$.
- **Wrong sign of the zero.** “From $3x - 12 = 0$ we get $x = -4$, because there is a minus in the equation.” Wrong: you move $-12$ to the right as $+12$, so $3x = 12$ and $x = 4$. Fix: calculate the zero by solving the equation and check it by substitution.
- **The fraction for $k$ upside down.** “$k = \dfrac{x_2 - x_1}{y_2 - y_1}$.” Wrong: $k$ gives the change in $y$ per unit of $x$, so the difference in $y$ is in the numerator. Fix: $k = \dfrac{y_2 - y_1}{x_2 - x_1}$, with both differences subtracted in the same order.
- **The zero as the point $(0, n)$.** “The zero of $3x - 12$ is $-12$, because that is where the line is on the axis.” Wrong: $(0, n)$ lies on the $y$-axis, whereas the zero lies on the $x$-axis, where $y = 0$. Fix: always set $f(x) = 0$.
- **$k$ without a minus for a decreasing function.** “The zero is $3$ and $n = 6$, so $k = \dfrac{6}{3} = 2$.” Wrong: if $y$ falls as $x$ increases (from $6$ at $x = 0$ to $0$ at $x = 3$), $k$ is negative. Fix: use the formula with the points $(0, 6)$ and $(3, 0)$, which gives $k = -2$.

## Povzetek

**Linear function** (its graph is a straight line):

$$f(x) = kx + n$$

- $k$ is the **gradient**:

| $k > 0$ | $k < 0$ | $k = 0$ |
|:-:|:-:|:-:|
| increasing | decreasing | constant |

- $n$ is the **y-intercept**: the line crosses the $y$-axis at the point $(0, n)$.
- **From two points** first calculate:

$$k = \dfrac{y_2 - y_1}{x_2 - x_1}$$

- Then we find $n$ by substituting one of the points.
- The **zero** is the intersection with the $x$-axis; for $k \ne 0$:

$$x_0 = -\dfrac{n}{k}$$

- Always check by substituting into the function.

## Ponovitev

**Formule**
- $f(x) = kx + n$, y-intercept $n$: the point $(0, n)$ (learn by heart)
- $k = \frac{y_2 - y_1}{x_2 - x_1}$ (learn by heart)
- $k > 0$ increasing, $k < 0$ decreasing, $k = 0$ constant (learn by heart)
- Zero: $x_0 = -\frac{n}{k}$, $k \ne 0$ (learn by heart)

**Postopek**
1. From two points calculate $k$.
2. Substitute one point into $y = kx + n$ and calculate $n$.
3. You get the zero from $f(x) = 0$.
4. Draw the line through $(0, n)$ and $(x_0, 0)$.
5. Check by substituting both points.

**Pazi na**
- $k$ is the number next to $x$, $n$ the constant term: in $y = -4x + 1$ we have $k = -4$.
- The difference in $y$ is in the numerator: $k = \frac{y_2 - y_1}{x_2 - x_1}$.
- The zero lies on the $x$-axis: set $f(x) = 0$, do not take $n$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Consider the linear function $f(x) = -\dfrac{2}{3}x + 4$. Calculate the zero of the function and the area of the triangle that the graph of the function encloses with the coordinate axes.

**Rešitev:**

1. The zero: $-\dfrac{2}{3}x + 4 = 0$, so $\dfrac{2}{3}x = 4$ and $x_0 = 6$. The graph crosses the $x$-axis at the point $(6, 0)$.
2. The y-intercept is $n = 4$, so the graph crosses the $y$-axis at the point $(0, 4)$.
3. The triangle with vertices $(0, 0)$, $(6, 0)$ and $(0, 4)$ is right-angled, with shorter sides of length $6$ and $4$: $P = \dfrac{6 \cdot 4}{2} = 12$.
4. Answer: the zero is $x_0 = 6$, the area of the triangle is $12$ square units.

**Točkovanje:** 1 mark for the zero $x_0 = 6$, 1 mark for the intersection with the $y$-axis at $(0, 4)$, 1 mark for the area $12$.

### Question 2: shorter structured question, 7 marks, Paper 2 (with calculator)

At the start of a journey a car has $48$ litres of fuel in its tank, and it uses $6.4$ litres of fuel per $100\,\text{km}$. The amount of fuel $y$ in the tank (in litres) is a linear function of the distance travelled $x$ (in kilometres).

a) Write down the rule of this function and explain what its gradient means. (2 marks)
b) How much fuel is left in the tank after driving $285\,\text{km}$? Round the result to one tenth of a litre. (1 mark)
c) The warning light comes on when there are $7$ litres of fuel left in the tank. After how many kilometres of driving does it come on? Round the result to the nearest kilometre. (2 marks)
d) Calculate the zero of the function and explain its meaning. State for which values of $x$ the model makes sense. (2 marks)

**Rešitev:**

1. a) With each kilometre the amount of fuel decreases by $\dfrac{6.4}{100} = 0.064$ litres, so $k = -0.064$. The initial amount is $n = 48$.
2. a) The rule: $y = -0.064x + 48$. The gradient tells us that the amount of fuel decreases by $0.064$ litres with each kilometre travelled.
3. b) $y = -0.064 \cdot 285 + 48 = -18.24 + 48 = 29.76$, so approximately $29.8$ litres.
4. c) $-0.064x + 48 = 7$, so $0.064x = 41$ and $x = 640.625$.
5. c) The light comes on after approximately $641\,\text{km}$ of driving.
6. d) $-0.064x + 48 = 0$, so $x_0 = \dfrac{48}{0.064} = 750$. After $750\,\text{km}$ the tank is empty.
7. d) The distance travelled is not negative, and neither is the amount of fuel, so the model makes sense for $0 \le x \le 750$.
8. Answer: $y = -0.064x + 48$; after $285\,\text{km}$ approximately $29.8$ litres are left; the light comes on after approximately $641\,\text{km}$; the zero $750$ means an empty tank, and the model is valid for $x \in [0, 750]$.

**Točkovanje:** a) 1 mark for the rule $y = -0.064x + 48$, 1 mark for the meaning of the gradient (consumption per kilometre); b) 1 mark for $29.8$ litres; c) 1 mark for the equation $-0.064x + 48 = 7$, 1 mark for $641\,\text{km}$; d) 1 mark for the zero $750$ with an explanation, 1 mark for the interval $[0, 750]$.

### Oral question 1

:::premisli
Define a linear function and explain the meaning of the coefficients $k$ and $n$ in its rule.
---
A linear function is a function with the rule $f(x) = kx + n$, where $k$ and $n$ are real numbers, and its graph is a straight line. The gradient $k$ tells us by how much the value of the function changes when $x$ increases by $1$. For $k > 0$ the function is increasing, for $k < 0$ it is decreasing, and for $k = 0$ it is constant. The y-intercept $n$ is the value of the function at $x = 0$, so the graph crosses the $y$-axis at the point $(0, n)$.
:::

### Oral question 2

:::premisli
Prove that for any two points of the graph of a linear function with different x-coordinates the quotient $\dfrac{y_2 - y_1}{x_2 - x_1}$ is equal to the gradient.
---
Two points on the graph of the function $f(x) = kx + n$ have coordinates $(x_1, kx_1 + n)$ and $(x_2, kx_2 + n)$. The difference of the y-coordinates is $(kx_2 + n) - (kx_1 + n) = k(x_2 - x_1)$, since $n$ cancels out. Because $x_2 \ne x_1$, we may divide by $x_2 - x_1$ and obtain the quotient $k$. So the quotient is the same for every pair of points, and that is why we can calculate the gradient from any two points of the graph.
:::

### Oral question 3

:::premisli
When does a linear function have a zero? Give an example of a linear function without a zero and explain why it has none.
---
A zero is a solution of the equation $kx + n = 0$. For $k \ne 0$ the function has exactly one zero $x_0 = -\dfrac{n}{k}$, where the graph crosses the $x$-axis. For $k = 0$ and $n \ne 0$ there is no zero: the function $f(x) = 3$, for example, has the value $3$ everywhere, and its graph is a horizontal line parallel to the $x$-axis. For $k = 0$ and $n = 0$ every real number is a zero.
:::

## Drugače: Na sliki

In the demonstration “Graph of the function $y = kx + n$” above, move the sliders for $k$ and $n$ and watch the line.

- When you change **$n$**, the line moves up and down, while its gradient stays the same. It always passes through the point $(0, n)$ on the $y$-axis.
- When you change **$k$**, the line turns about the point $(0, n)$. For positive $k$ it goes up, for negative it goes down, and at $k = 0$ it is horizontal.
- Find the point where the line crosses the $x$-axis. Its first coordinate is the zero. Notice that the zero moves when you change $k$ or $n$.

You can see the gradient in the picture as a “step”: when you go $1$ to the right, the line rises (or falls) by $k$. For $k = 2$ you go $1$ right and $2$ up, for $k = -\tfrac{1}{2}$ you go $2$ right and $1$ down.

The simulation below (“Graph of the function y = kx + n”) lets you explore lines further: you change the gradient and the y-intercept and watch how the equation changes.

## Drugače: Iz vsakdanjega življenja

Imagine that you have $10\,\text{€}$ on a prepaid card and spend $2\,\text{€}$ every day. The balance after $x$ days is

$$y = -2x + 10.$$

- $n = 10$: the initial balance.
- $k = -2$: the balance falls by $2\,\text{€}$ per day.
- The zero: $-2x + 10 = 0$, so $x = 5$. In $5$ days the card will be empty.

It is similar when walking at constant speed: if you start $100\,\text{m}$ from home and walk away at a speed of $1.5\,\text{m/s}$, the distance is $y = 1.5x + 100$ (in metres, with $x$ in seconds). The speed is the gradient.

Whenever something changes **by the same amount per unit**, it is a linear function. If it changes faster and faster or slower and slower, it is not linear.

## Drugače: Korak za korakom s številkami

A recipe for drawing the graph and finding the zero of $f(x) = -\tfrac{1}{2}x + 3$.

1. Read off $k = -\tfrac{1}{2}$ and $n = 3$.
2. Table of values:

| $x$ | $y = -\tfrac{1}{2}x + 3$ |
|---|---|
| $-2$ | $4$ |
| $0$ | $3$ |
| $2$ | $2$ |
| $6$ | $0$ |

3. Check the calculations: $-\tfrac{1}{2}\cdot(-2) + 3 = 1 + 3 = 4$; $-\tfrac{1}{2}\cdot 2 + 3 = -1 + 3 = 2$; $-\tfrac{1}{2}\cdot 6 + 3 = -3 + 3 = 0$.
4. You notice: when $x$ increases by $2$, $y$ decreases by $1$. The ratio is $\dfrac{-1}{2} = -\dfrac{1}{2} = k$. So the values in the table agree with the gradient.
5. The zero: $-\tfrac{1}{2}x + 3 = 0$, $x = 6$. Indeed, in the table $y = 0$ at $x = 6$.
6. Plot the points in a coordinate system and join them with a straight line.

## Drugače: Bolj natančno

**Why is the graph a straight line, and why does $k$ not depend on the choice of points?**

Let us take any two points on the graph: $A(x_1, kx_1 + n)$ and $B(x_2, kx_2 + n)$. Let us calculate the quotient of the changes:

$$\frac{y_2 - y_1}{x_2 - x_1} = \frac{(kx_2 + n) - (kx_1 + n)}{x_2 - x_1} = \frac{k(x_2 - x_1)}{x_2 - x_1} = k.$$

The ratio is equal to $k$ for **every** pair of points. This is precisely the property of a straight line: a constant gradient. That is why we can calculate $k$ from any two points.

**The zero.** From $kx + n = 0$ we get $kx = -n$. If $k \neq 0$, we can divide by $k$ and obtain $x_0 = -\dfrac{n}{k}$. If $k = 0$, the equation becomes $n = 0$, which is either always true (if $n = 0$) or never (if $n \ne 0$). That is why a constant function does not have exactly one zero.

## Preveri se

? (no calculator) Calculate the zero of the function $f(x) = 3x - 12$. Enter the value of $x$.
= 4 | 0
~ -4 | Wrong sign: $-12$ becomes $+12$ on the right, so $3x = 12$ and $x = 4$.
~ -12 | This is $n$, the intersection with the $y$-axis, not the zero. The zero is where $f(x) = 0$.
~ 12 | You forgot to divide by $3$: from $3x = 12$ it follows that $x = 4$.
> We solve $3x - 12 = 0$, so $3x = 12$ and $x = 4$. The value $-12$ is the intersection with the $y$-axis ($f(0) = -12$), not the zero.

? (no calculator) A line passes through the points $(2, 1)$ and $(5, 7)$. What is the gradient $k$?
= 2 | 0
~ 0.5 | The fraction is upside down: the difference in $x$ does not belong in the numerator. $k = \dfrac{y_2 - y_1}{x_2 - x_1}$.
~ 3 | This is only the difference in $x$ ($5 - 2$). You have to divide the change in $y$ by it.
~ 6 | This is only the difference in $y$ ($7 - 1$). You still have to divide it by the difference in $x$.
~ -2 | You subtracted the two differences in different orders. As $x$ increases, $y$ increases too, so $k > 0$.
> $k = \dfrac{7 - 1}{5 - 2} = \dfrac{6}{3} = 2$. The answer $\dfrac12$ is the fraction upside down, while $-2$ would be right for a decreasing function.

? Which table of values at $x = 0$; $1$; $2$ belongs to the function $y = -4x + 1$?
- $y$: $-4$; $-3$; $-2$
~ You mixed up $k$ and $n$: this is the table for $y = x - 4$. The y-intercept is $n = 1$.
- $y$: $1$; $5$; $9$
~ You left out the minus in $k$: this is $y = 4x + 1$, which is increasing.
+ $y$: $1$; $-3$; $-7$
> At $x = 0$ we have $y = n = 1$, then with each step of $1$ the value of $y$ decreases by $4$, because $k = -4$. The function is decreasing and crosses the $y$-axis at $(0, 1)$.

? A phone has $100\,\%$ battery and uses $7\,\%$ per hour. In approximately how many hours will it be flat?
- approximately $7$ hours
~ $7$ is the gradient (consumption per hour), not the time. You are looking for the zero of the function $y = -7x + 100$.
+ approximately $14$ hours
- approximately $100$ hours
~ $100$ is the y-intercept $n$, not the zero. The zero is where $y = 0$.
- approximately $-14$ hours
~ Wrong sign: $x_0 = -\dfrac{n}{k} = -\dfrac{100}{-7}$, which is positive.
> The zero of the function $y = -7x + 100$: $x_0 = \dfrac{100}{7} \approx 14.3$. After approximately $14$ hours the battery is flat.

? A line has the zero $x_0 = 3$ and crosses the $y$-axis at $(0, 6)$. Nik claims that $k = 2$. Why is he wrong?
- Because $k = \dfrac{1}{2}$: the difference in $x$ is $3$, the difference in $y$ is $6$.
~ The fraction is upside down and has no sign either. The numerator is the difference in $y$.
+ Because $y$ falls from $6$ to $0$ as $x$ increases from $0$ to $3$, so $k = \dfrac{0 - 6}{3 - 0} = -2$.
- Because $k$ is always equal to the zero of the function, so $k = 3$.
~ The zero is the intersection with the $x$-axis, not the gradient. You calculate the gradient from two points.
> The points $(0, 6)$ and $(3, 0)$ give $k = \dfrac{0 - 6}{3 - 0} = -2$. The line goes down, so $k$ cannot be positive; Nik forgot the sign.

:::simboli
f | linear function | f(x) = kx + n | |
x | independent variable | | |
y | dependent variable (value of the function) | y = kx + n | |
k | gradient | k = \frac{y_2 - y_1}{x_2 - x_1} | | by how much y changes when x increases by 1
n | y-intercept (intersection with the y-axis) | | |
x_1, x_2 | x-coordinates of two points of the graph | | | x₁ ≠ x₂
y_1, y_2 | y-coordinates of two points of the graph | | |
x_0 | zero of the function | x_0 = -\frac{n}{k} | | k ≠ 0; the graph crosses the x-axis at (x₀, 0)
:::

<<RACUN
resi: -2/3*x+4=0 | x | 6
vrednost: 6*4/2 | 12
vrednost: 6.4/100 | 0.064
vrednost: -0.064*285+48 | 29.76
resi: -0.064*x+48=7 | x | 640.625
resi: -0.064*x+48=0 | x | 750
vrednost: 48/0.064 | 750
resi: 3*x-12=0 | x | 4
vrednost: (7-1)/(5-2) | 2
>>
