---
izvirnik: fd9ceda20921
stanje: preverjeno
demo: linearna
avtor: AI
---

## Zakaj se tega učimo

The weather forecast promises a whole day of moderate rain. Put a glass with a flat bottom and vertical sides on the balcony or window sill, and stand a ruler upright next to it. There is already $12\,\mathrm{mm}$ of water in the glass from the day before. Every hour, measure how high the water reaches.

A glass like this is a simple **rain gauge**. Meteorologists also measure rainfall in millimetres: $1\,\mathrm{mm}$ of water in a rain gauge means $1\,\mathrm{L}$ of water on every square metre of ground.

If the rain falls steadily, the water rises by the same height every hour. Can you use a few measurements to predict how much water there will be in the glass in the evening, without waiting? You can, with a single rule that we call a linear function. With a rule of the same form you can describe how the air cools as you climb a hill, or how snow builds up during steady snowfall.

## Razlaga

**1. Measurements.** Suppose you measured the following in the glass ($x$ is the time in hours, $y$ the height of the water in millimetres):

| $x$ (h) | $y$ (mm) | in the last hour |
|---|---|---|
| $0$ | $12$ | – |
| $1$ | $16$ | $+4$ |
| $2$ | $20$ | $+4$ |
| $3$ | $24$ | $+4$ |

Each hour brings $4\,\mathrm{mm}$. So the height is the $12\,\mathrm{mm}$ that were already in the glass, plus $4\,\mathrm{mm}$ for every hour: $y = 4x + 12$.

*Hitro preveri:* how much water does the rule give after $2$ hours? (Odgovor: $4 \cdot 2 + 12 = 20$, as in the table.)

**2. Function.** At each time $x$ the water in the glass has exactly one height $y$. A rule that assigns exactly one number $y$ to every number $x$ is called a **function**. The number $x$ is the **independent variable**, because we choose it ourselves. The number $y$ is the **dependent variable**, because it depends on $x$.

*Hitro preveri:* can you measure two different water heights at the same time? (No, so the height is a function of time.)

**3. The rule of a linear function.** A linear function has the rule

$$y = kx + n,$$

where $k$ and $n$ are given real numbers. We also write $f(x) = kx + n$. For the rain gauge $k = 4$ and $n = 12$. If we draw all the pairs $(x, y)$ in a coordinate system, they lie on a **straight line**. Hence the name: *linear* comes from the Latin word for line.

:::risba graf
opis: Graph of the height of the water in the rain gauge. The horizontal axis is time from 0 to 6 hours, the vertical axis is the height of the water from 0 to 40 mm. The points (0, 12), (1, 16), (2, 20) and (3, 24) lie on the line y = 4x + 12, which crosses the y-axis at 12.
x: 0 .. 6 | 1 | time x (h)
y: 0 .. 40 | 8 | height y (mm)
f: 4*x + 12 | modra | 0 .. 6
točka: 0; 12 | (0, 12) | desno
točka: 1; 16
točka: 2; 20
točka: 3; 24 | (3, 24) | desno
podnapis: Each hour raises the water by 4 mm, so the points lie on a straight line.
:::

*Hitro preveri:* what are $k$ and $n$ for $y = 5x - 2$? (Odgovor: $k = 5$, $n = -2$.)

:::premisli
The rain keeps falling just as heavily. How much water will there be in the glass after $6$ hours? Make a prediction without a table.
---
$36\,\mathrm{mm}$: $y = 4 \cdot 6 + 12 = 36$. You do not need to wait six hours; the rule holds for every $x$, as long as the rain falls steadily.
:::

**4. The y-intercept $n$.** Substitute $x = 0$: $y = k \cdot 0 + n = n$. The number $n$ is the value of the function at $x = 0$ and is called the **y-intercept**. The line crosses the $y$-axis at the point $(0, n)$. For the rain gauge this is the $12\,\mathrm{mm}$ of water that were in the glass before the first measurement.

The y-intercept can also be negative. For $y = 2x - 5$ we have $n = -5$, and the line crosses the $y$-axis at the point $(0, -5)$, below the $x$-axis.

*Hitro preveri:* what is the y-intercept of the function $y = -3x + 7$? (Odgovor: $7$.)

**5. The gradient $k$.** The number $k$ tells us **by how much $y$ changes when $x$ increases by $1$**. We call it the **gradient**. For the rain gauge $k = 4$: each hour adds $4\,\mathrm{mm}$.

- If $k > 0$, the function is **increasing**: the line goes up from left to right.
- If $k < 0$, the function is **decreasing**. Snow that melts by $2\,\mathrm{cm}$ per hour has $k = -2$.
- If $k = 0$, then $y = n$ for every $x$: the function is **constant** and the line is horizontal. This is what happens when the rain stops.

The larger the absolute value $|k|$, the steeper the line. A downpour with $10\,\mathrm{mm}$ per hour gives a steeper line than drizzle with $1\,\mathrm{mm}$ per hour.

*Hitro preveri:* is the function $y = -0.5x + 3$ increasing or decreasing? (Odgovor: decreasing, because $k < 0$.)

**6. The gradient from two points.** What if the measurements are not taken every hour? For the points $A(x_1, y_1)$ and $B(x_2, y_2)$ on a line, where $x_2 \ne x_1$, the formula below holds. The small numbers $1$ and $2$ (subscripts) only distinguish the first point from the second:

$$k = \frac{y_2 - y_1}{x_2 - x_1}.$$

The numerator tells us by how much $y$ has changed, and the denominator by how much $x$ has changed. Dividing gives the change per unit of $x$. From the measurements $(1, 16)$ and $(3, 24)$ we get $k = \dfrac{24 - 16}{3 - 1} = \dfrac{8}{2} = 4$, the same as before.

*Hitro preveri:* what is $k$ for the line through $(0, 12)$ and $(2, 20)$? (Odgovor: $\dfrac{8}{2} = 4$.)

**7. The special case $n = 0$.** Then $y = kx$. This is direct proportion, which you already know: the line passes through the origin $(0, 0)$.

:::premisli
You empty the glass and measure again, with the rain falling as heavily as before. Is the new line steeper, less steep or just as steep as the old one, and where does it lie? Write down the new rule as well.
---
The new rule is $y = 4x$. The rain is the same, so $k = 4$ stays; at the start there is no water, so $n = 0$. The line has the same gradient as before (it is parallel), only $12$ units lower, and it passes through the origin.
:::

You will learn where the line crosses the $x$-axis in the lesson Graph of a linear function.

## Rešeni primeri

### Example 1: reading $k$ and $n$ and calculating values

You are given the function $y = 2x + 3$. Determine $k$ and $n$ and calculate the values of the function at $x = 0$, $x = 1$ and $x = 4$.

**Podatki:** the rule $y = 2x + 3$; the values $x = 0$, $x = 1$, $x = 4$
**Iščemo:** $k$, $n$ and the corresponding values of $y$

:::formula
$y = kx + n$: $k$ is the number next to $x$, $n$ is the number on its own.
:::

**Rešitev:**

1. We compare the rule with $y = kx + n$. The number next to $x$ is $k = 2$, the number on its own is $n = 3$.
2. At $x = 0$: $y = 2 \cdot 0 + 3 = 3$. This is exactly $n$, as it should be.
3. At $x = 1$: $y = 2 \cdot 1 + 3 = 5$.
4. At $x = 4$: $y = 2 \cdot 4 + 3 = 8 + 3 = 11$.
5. Check with $k$: when $x$ increases from $0$ to $1$, $y$ increases from $3$ to $5$, that is by $2 = k$.
6. Answer: $k = 2$, $n = 3$; the values are $3$, $5$ and $11$.

### Example 2: temperature on a hill

At the bottom of a valley the thermometer shows $18\,^\circ\mathrm{C}$. As we climb, the air cools: with every kilometre of height it is approximately $6\,^\circ\mathrm{C}$ colder. Write the rule for the temperature $y$ as a function of the height $x$ (in km above the valley floor). What is the temperature at the summit, which is $2.5\,\mathrm{km}$ above the valley floor?

**Podatki:** temperature at the bottom of the valley $18\,^\circ\mathrm{C}$; cooling $6\,^\circ\mathrm{C}$ for every kilometre; height of the summit $x = 2.5\,\mathrm{km}$
**Iščemo:** the rule $y = kx + n$ and the temperature $y$ at the summit

:::formula
$y = kx + n$, where $n$ is the value at $x = 0$ and $k$ is the change in $y$ per $1\,\mathrm{km}$.
:::

**Rešitev:**

1. At $x = 0$ we are at the bottom of the valley, so $n = 18$.
2. For every kilometre it is $6\,^\circ\mathrm{C}$ less. The temperature decreases, so $k$ is negative: $k = -6$.
3. The rule: $y = -6x + 18$.
4. The summit: $y = -6 \cdot 2.5 + 18 = -15 + 18 = 3$.
5. Answer: at the summit it is approximately $3\,^\circ\mathrm{C}$. The rule holds only on average; the actual temperature also depends on the weather.

### Example 3: how much snow there was in the morning

Meteorologists start measuring the depth of the snow at 6:00, when there is already some snow on the ground from the night. It is snowing steadily. At 8:00 there is $9\,\mathrm{cm}$ of snow, and at 11:00 $18\,\mathrm{cm}$. Write the rule for the depth of the snow and find out how much snow there was at 6:00.

**Podatki:** we count the time $x$ in hours from 6:00; at 8:00 $y = 9\,\mathrm{cm}$; at 11:00 $y = 18\,\mathrm{cm}$; it is snowing steadily
**Iščemo:** the rule $y = kx + n$ and the y-intercept $n$ (the snow at 6:00)

:::formula
$k = \dfrac{y_2 - y_1}{x_2 - x_1}$, then we substitute one measured point into $y = kx + n$ and calculate $n$.
:::

**Rešitev:**

1. We count the time from 6:00, so 8:00 is at $x = 2$ and 11:00 at $x = 5$. We have the points $(2, 9)$ and $(5, 18)$.
2. The gradient: $k = \dfrac{18 - 9}{5 - 2} = \dfrac{9}{3} = 3$. Every hour $3\,\mathrm{cm}$ of snow falls.
3. The rule is $y = 3x + n$. That leaves $n$: substitute the point $(2, 9)$ and calculate it yourself.

:::premisli
What is $n$ and what is the rule? Check it with the point $(5, 18)$ as well.
---
From the equation $9 = 3 \cdot 2 + n$ we get $n = 9 - 6 = 3$. The rule is $y = 3x + 3$: at 6:00 there was $3\,\mathrm{cm}$ of snow on the ground. Check: $3 \cdot 5 + 3 = 18$, it matches.
:::

## Pogoste napake

- **Swapping $k$ and $n$.** For $y = 5x + 1$ a pupil says “$k = 1$, because it comes last”. The order of the terms does not matter: $k$ is the number next to $x$, $n$ is the number on its own. Fix: substitute $x = 0$; what remains is $n = 1$.
- **Losing the sign.** For $y = 4 - 3x$ we have $k = -3$, not $3$, and for $y = 2x - 5$ we have $n = -5$. The sign belongs to the number after it. Fix: first arrange the rule into the form $y = kx + n$, here $y = -3x + 4$.
- **Incomplete calculation of $kx + n$.** For $y = -5x + 18$ and $x = 1.6$ someone calculates only $-5 \cdot 1.6 = -8$ (forgetting the y-intercept) or only $18 - 5 = 13$ (substituting $x = 1$ instead of $1.6$). Fix: always calculate the whole $kx + n$: $-8 + 18 = 10$.
- **The difference instead of the gradient.** When the water in a container drops from $40\,\mathrm{cm}$ to $34\,\mathrm{cm}$ in $3$ minutes, it is not true that $k = -6$: $k$ is the change in *one* minute. You still have to divide by the change in $x$: $k = \dfrac{-6}{3} = -2$. The inverted quotient $\dfrac{x_2 - x_1}{y_2 - y_1}$ is wrong too; the difference in $y$ is always in the numerator, and in both differences you subtract in the same order.
- **Confusing increasing with steepness.** The sign of $k$ tells you whether the function is increasing or decreasing, and $|k|$ tells you how steep the line is. A line with $k = -4$ is steeper than a line with $k = 2$, but it is decreasing.

## Povzetek

- A function assigns exactly one $y$ to every $x$; $x$ is the independent and $y$ the dependent variable.
- A linear function has the rule $y = kx + n$, and its graph is a straight line.
- $k$ is the gradient: it tells you by how much $y$ changes when $x$ increases by $1$. For $k > 0$ the function is increasing, for $k < 0$ it is decreasing, for $k = 0$ it is constant (a horizontal line). A larger $|k|$ means a steeper line.
- $n$ is the y-intercept: $y$ at $x = 0$; the line crosses the $y$-axis at the point $(0, n)$.
- From two points: $k = \dfrac{y_2 - y_1}{x_2 - x_1}$, then you get $n$ by substituting one point into the rule.
- For $n = 0$, $y = kx$ is direct proportion and the line passes through the origin.

## Drugače: Na sliki

:::risba graf
opis: The line y = kx + n with a step. In the app, k and n are changed with sliders; the chosen values are k = {k} and n = {n}. From the point (0, {n}) on the y-axis a dashed step leads 1 unit to the right and {k} units vertically to the point (1, {k+n}).
x: -6 .. 6
y: -6 .. 6
enako: da
drsnik: k | -3 .. 3 | 0,5 | 1 | gradient k
drsnik: n | -3 .. 3 | 1 | 2 | y-intercept n
f: k*x + n
črta: 0; n -> 1; n | črtkano
črta: 1; n -> 1; k + n | črtkano
točka: 0; n | (0, {n}) | levo
podnapis: The line for k = {k} and n = {n}
:::

- Move only the slider for $n$: the line shifts up and down, but its gradient stays the same. It always crosses the $y$-axis at the value $n$.
- Move only the slider for $k$: the line turns about the point $(0, n)$. For $k = 0$ it is horizontal, for negative $k$ it is decreasing.

The dashed step shows the meaning of $k$: from the point $(0, n)$ you go $1$ to the right and then $k$ vertically (downwards for negative $k$). For $k = 2$ this is $1$ right and $2$ up. For $k = \dfrac{1}{2}$ it is easier to make a double step: $2$ right and $1$ up.

In the simulation below (“Graph of the function y = kx + n”) set $n = 0$ and change only $k$. Notice that the line passes through the origin all the time: this is direct proportion $y = kx$.

## Drugače: Bolj natančno

Why is the ratio $\dfrac{y_2 - y_1}{x_2 - x_1}$ the same for every pair of points on the line? Let $(x_1, y_1)$ and $(x_2, y_2)$ be points on the graph of the function $y = kx + n$. Then

$$y_1 = kx_1 + n, \qquad y_2 = kx_2 + n.$$

When we subtract the first equality from the second, $n$ cancels out:

$$y_2 - y_1 = kx_2 - kx_1 = k(x_2 - x_1).$$

If we divide by $x_2 - x_1 \ne 0$, we get

$$\frac{y_2 - y_1}{x_2 - x_1} = k.$$

The ratio does not depend on the choice of points and is equal to $k$. This is exactly what uniform change means: when $x$ increases by some number, $y$ changes by $k$ times that number.

For real quantities $k$ also has a unit: the unit of $y$ divided by the unit of $x$. For the rain gauge $k = 4\,\mathrm{mm/h}$, for the cooling of air $k = -6\,^\circ\mathrm{C/km}$. The unit of $n$ is the same as the unit of $y$. The linear rule here holds only within a certain range: when the rain stops, the water in the glass no longer rises, and cooling by $6\,^\circ\mathrm{C}$ per kilometre is only an average.

## Preveri se

? A line crosses the $y$-axis at the point $(0, -4)$, and the value of $y$ decreases by $3$ when $x$ increases by $1$. What is the rule?
- $y = -4x - 3$
~ You swapped $k$ and $n$. The intersection with the $y$-axis gives $n = -4$, and the change per unit gives $k = -3$.
+ $y = -3x - 4$
- $y = 3x - 4$
~ “Decreases” means that the function is decreasing, so $k$ is negative.
- $y = -3x + 4$
~ The intersection $(0, -4)$ lies below the $x$-axis, so $n = -4$, not $4$.
> The y-intercept is $n = -4$, the gradient $k = -3$, because $y$ decreases. The rule is $y = -3x - 4$.

? Which table belongs to the function $y = 2x - 1$ (values at $x = 0$, $1$, $2$)?
- $y$: $2$, $1$, $0$
~ This is $y = -x + 2$: you swapped $k$ and $n$. At $x = 0$ we must have $y = n = -1$.
- $y$: $1$, $3$, $5$
~ This is $y = 2x + 1$: you lost the sign of $n$.
- $y$: $0$, $2$, $4$
~ This is $y = 2x$: you forgot to subtract the y-intercept.
+ $y$: $-1$, $1$, $3$
> At $x = 0$ we have $y = -1 = n$, then $y$ increases by $2 = k$ at every step.

? Why does the line $y = kx + n$ always cross the $y$-axis exactly at the point $(0, n)$?
+ Because all points on the $y$-axis have the coordinate $x = 0$; then $kx = 0$ and what remains is $y = n$.
- Because $n$ is the gradient of the line.
~ The gradient is $k$. The number $n$ is the y-intercept.
- Because $y$ increases by $n$ when $x$ increases by $1$.
~ This describes $k$, not $n$. The number $n$ is the value of $y$ at $x = 0$.
> On the $y$-axis $x = 0$. We substitute: $y = k \cdot 0 + n = n$, so the intersection is $(0, n)$.

? At the bottom of a valley it is $20\,^\circ\mathrm{C}$, and the temperature falls by approximately $6\,^\circ\mathrm{C}$ for every kilometre of height. Approximately what is the temperature at the summit, which is $2.2\,\mathrm{km}$ above the valley floor?
- approximately $14\,^\circ\mathrm{C}$
~ You subtracted only $6\,^\circ\mathrm{C}$, as if the summit were $1\,\mathrm{km}$ high. You have to multiply by the number of kilometres.
- approximately $33\,^\circ\mathrm{C}$
~ The temperature decreases with height, so $k = -6$, not $6$.
- approximately $-13\,^\circ\mathrm{C}$
~ You forgot the y-intercept $n = 20$. You calculated only $kx$.
+ approximately $7\,^\circ\mathrm{C}$
> $y = -6x + 20$, at $x = 2.2$ we have $y = -13.2 + 20 = 6.8$, so approximately $7\,^\circ\mathrm{C}$.

? At 10:00 there is $30\,\mathrm{cm}$ of snow in the garden, at 14:00 only $22\,\mathrm{cm}$. The snow is melting steadily. What is the gradient if we measure $x$ in hours?
- $2$
~ The snow is melting, its depth is decreasing, so $k$ is negative.
- $-8$
~ This is the change in $4$ hours. You have to divide by the change in time.
- $-\dfrac{1}{2}$
~ This is the inverted quotient. The numerator holds the change in $y$, the denominator the change in $x$.
+ $-2$
> $k = \dfrac{22 - 30}{14 - 10} = \dfrac{-8}{4} = -2$. The snow drops by $2\,\mathrm{cm}$ every hour.

:::simboli
y | value of the function (dependent variable) | y = kx + n | | for the rain gauge, the height of the water in mm
x | independent variable | | | for the rain gauge, the time in hours
k | gradient | k = \frac{y_2 - y_1}{x_2 - x_1} | | the change in $y$ when $x$ increases by 1
n | y-intercept | | | the value of $y$ at $x = 0$
x_1, x_2 | abscissas of two points on the line | | | $x_2 \ne x_1$
y_1, y_2 | ordinates of two points on the line | | |
:::
