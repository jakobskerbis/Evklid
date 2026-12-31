---
izvirnik: 6c5b221cddda
stanje: preverjeno
demo: linearna
avtor: AI
---

## Zakaj se tega učimo

At 20:00 you start watching a live broadcast on your phone: a probe is going to land on Mars at 23:30. The battery still has $60\,\%$, but streaming the video drains it by $15\,\%$ every hour. You left the charger at a friend's. Will you still see the landing?

The battery percentage after $x$ hours is described by the linear function $y = -15x + 60$: the y-intercept is $n = 60$ and the gradient $k = -15$, because the battery is falling. The real question is: for which $x$ will $y = 0$ be true? On the graph this is the point where the line crosses the $x$-axis. Engineers ask themselves such questions in space flights too: when will the lander be on the ground, when will the rocket run out of fuel. Once you can draw the graph and read from it where it crosses the two axes, you answer such questions in one line.

## Razlaga

From the lesson Linear function you know that the graph of the function $y = kx + n$ is a line, that $k$ is the gradient and $n$ the y-intercept. Now we will use this for drawing.

**1. A graph from a table.** For $y = -2x + 4$ we choose a few values of $x$ and calculate $y$:

| $x$ | $y = -2x + 4$ |
|---|---|
| $-1$ | $6$ |
| $0$ | $4$ |
| $1$ | $2$ |
| $2$ | $0$ |
| $3$ | $-2$ |

We plot the points in a coordinate system and with a ruler draw a line through them, extended beyond the outermost points. Since the graph is a line, two points are enough. The third is for checking: if it does not lie on the line, we have made a mistake somewhere.

*Hitro preveri:* does the point $(3, -2)$ lie on the graph? (Yes: $-2 \cdot 3 + 4 = -2$.)

**2. Quick drawing with $k$ and $n$.** We start at the point $(0, n)$ on the $y$-axis. From there we make a **step**: $1$ to the right and $k$ up, or down for a negative $k$. For $y = -2x + 4$ we go from $(0, 4)$ $1$ to the right and $2$ down, to the point $(1, 2)$, and once more, to $(2, 0)$.

*Hitro preveri:* where do you get to from $(0, 1)$ if $k = 3$? (To the point $(1, 4)$.)

:::premisli
For $y = \dfrac{1}{2}x - 1$ the step should go only half a unit up, which is hard to draw precisely. How can you draw this line without halves?
---
You make a double step: $2$ to the right and $1$ up. From $(0, -1)$ you get to the point $(2, 0)$. This works because $k = \dfrac{1}{2}$ means half a unit up for every unit to the right, so a whole unit up for two units to the right.
:::

**3. The intersection with the $y$-axis.** All the points on the $y$-axis have the first coordinate $x = 0$. We substitute: $y = k \cdot 0 + n = n$. The intersection with the $y$-axis is the point $(0, n)$. For $y = -2x + 4$ this is $(0, 4)$.

*Hitro preveri:* where does the graph of the function $y = 2x - 8$ cross the $y$-axis? (At the point $(0, -8)$.)

**4. The zero and the intersection with the $x$-axis.** Points on the $x$-axis have the second coordinate $y = 0$. The **zero** of a function is the number $x$ for which $y = 0$. We get it as the solution of the equation $kx + n = 0$. From this $kx = -n$. If $k \ne 0$, we may divide by $k$ (we must not divide by $0$):

$$x = -\frac{n}{k}.$$

The intersection with the $x$-axis is the point $\left(-\dfrac{n}{k}, 0\right)$. For $y = -2x + 4$ we solve $-2x + 4 = 0$, so $-2x = -4$ and $x = 2$. The intersection is $(2, 0)$.

:::risba graf
opis: The graph of the function y = −2x + 4. The line falls from left to right. It crosses the y-axis at the point (0, 4) and the x-axis at the point (2, 0). The point (3, −2) is also marked for checking.
x: -2 .. 4 | 1 | x
y: -3 .. 7 | 1 | y
f: -2*x + 4 | modra
točka: 0; 4 | (0, 4) | desno
točka: 2; 0 | zero (2, 0) | desno
točka: 3; -2 | (3, −2) | levo
podnapis: The intersections with the two axes are enough for drawing, the third point is a check.
:::

Now you can also answer the question about the phone: from $-15x + 60 = 0$ it follows that $-15x = -60$ and $x = 4$. The battery runs out after $4$ hours, at midnight, so you will still see the landing at 23:30.

*Hitro preveri:* what is the zero of the function $y = 2x - 8$? (Odgovor: $x = 4$.)

**5. Special cases.**

- If $k = 0$ and $n \ne 0$, then $y = n$ for every $x$. The graph is a horizontal line that never reaches the $x$-axis: the function **has no zero**. Example: $y = 3$.
- If $k = 0$ and $n = 0$, then $y = 0$: the graph is the $x$-axis itself and every $x$ is a zero.
- If $n = 0$ and $k \ne 0$, the graph passes through the origin and the zero is $x = 0$.

:::premisli
The line with $k = 0.01$ is almost horizontal. Is there a linear function with $k \ne 0$ whose graph never reaches the $x$-axis? Why?
---
There is not. With $k \ne 0$ the line is not horizontal: it rises in one direction and falls in the other, so it crosses the $x$-axis exactly once. By calculation, too, we always get one zero $x = -\dfrac{n}{k}$, because with $k \ne 0$ we may divide.
:::

**6. The graph in a word problem.** For the phone only times from $0$ to $4$ hours make sense: before that there is no broadcast yet, and later the battery would be negative. So we draw only a **line segment** from $(0, 60)$ to $(4, 0)$. If every $x \ge 0$ without end makes sense, we draw a **ray** that starts on the $y$-axis.

*Hitro preveri:* why do we not draw the point for $x = 5$ in the phone example? (Because then $y = -15$, and the battery cannot have $-15\,\%$.)

## Rešeni primeri

### Example 1: a graph from the equation of a function

Draw the graph of the function $y = 2x + 1$.

**Podatki:** the equation of the function $y = 2x + 1$
**Iščemo:** the graph (at least three points on the line)

:::formula
$y = kx + n$: we start the graph at $(0, n)$, the step is $1$ to the right and $k$ up.
:::

**Rešitev:**

1. From the equation we read $k = 2$ and $n = 1$. Since $k > 0$, the function is increasing.
2. We calculate the table:

| $x$ | $0$ | $1$ | $2$ |
|---|---|---|---|
| $y = 2x + 1$ | $1$ | $3$ | $5$ |

3. We plot the points $(0, 1)$, $(1, 3)$ and $(2, 5)$ and draw a line through them.
4. A check with the step: from $(0, 1)$ we go $1$ to the right and $2$ up and get to $(1, 3)$, which is already in the table.

:::risba graf
opis: The graph of the function y = 2x + 1. The line rises and passes through the points (0, 1), (1, 3) and (2, 5).
x: -3 .. 3 | 1 | x
y: -3 .. 7 | 1 | y
f: 2*x + 1 | modra
točka: 0; 1 | (0, 1) | levo
točka: 1; 3 | (1, 3) | levo
točka: 2; 5 | (2, 5) | levo
:::

5. Answer: the graph is an increasing line through $(0, 1)$, $(1, 3)$ and $(2, 5)$.

### Example 2: the intersections with the axes

For the function $y = -\dfrac{1}{2}x + 3$ find the zero and the intersections of the graph with the two axes, and draw the graph.

**Podatki:** the equation of the function $y = -\dfrac{1}{2}x + 3$
**Iščemo:** the zero, the intersection with the $y$-axis and the intersection with the $x$-axis

:::formula
The intersection with the $y$-axis: $(0, n)$. The zero: the solution of the equation $kx + n = 0$; the intersection with the $x$-axis is $(\text{zero}, 0)$.
:::

**Rešitev:**

1. **The intersection with the $y$-axis:** for $x = 0$ we have $y = 3$, the point $(0, 3)$.
2. **The zero:** we set $y = 0$ and solve the equation $-\dfrac{1}{2}x + 3 = 0$. We subtract $3$: $-\dfrac{1}{2}x = -3$. We multiply by $-2$ so that $x$ is left alone: $x = 6$.
3. **The intersection with the $x$-axis:** $(6, 0)$.
4. **Preizkus:** $-\dfrac{1}{2} \cdot 6 + 3 = -3 + 3 = 0$.
5. Since $k = -\dfrac{1}{2} < 0$, the function is decreasing. Indeed: from $(0, 3)$ to $(6, 0)$ we go down. We draw the graph through these two points.
6. Answer: the zero is $x = 6$, and the intersections are $(0, 3)$ and $(6, 0)$.

### Example 3: landing on Mars

A lander is $60\,\mathrm{m}$ above the surface of Mars. From there it descends steadily, by $1.5\,\mathrm{m}$ every second. Write the height $y$ (in metres) as a function of time $x$ (in seconds), find the zero and say what it means. Draw the graph. In how many seconds is the lander $15\,\mathrm{m}$ above the ground?

**Podatki:** initial height $60\,\mathrm{m}$; descent $1.5\,\mathrm{m}$ every second; the height we are looking for $15\,\mathrm{m}$
**Iščemo:** the equation of the function, the zero (the time of landing), the graph and the time when $y = 15\,\mathrm{m}$

:::formula
$y = kx + n$; the zero is the solution of the equation $kx + n = 0$.
:::

**Rešitev:**

1. At $x = 0$ the height is $60\,\mathrm{m}$, so $n = 60$. The height falls by $1.5\,\mathrm{m}$ every second, so $k = -1.5$. The equation of the function: $y = -1.5x + 60$.
2. **The zero:** we solve the equation $-1.5x + 60 = 0$. We get $-1.5x = -60$ and $x = 40$. The zero means the moment when the height is $0$: the lander lands after $40\,\mathrm{s}$.
3. **The graph:** only times from $0$ to $40\,\mathrm{s}$ make sense, so we draw a line segment from $(0, 60)$ to $(40, 0)$.

:::risba graf
opis: A graph of the height of the lander. The horizontal axis is time from 0 to 45 seconds, the vertical axis height from 0 to 70 metres. The line segment goes from the point (0, 60) to the point (40, 0).
x: 0 .. 45 | 5 | time x (s)
y: 0 .. 70 | 10 | height y (m)
f: -3*x/2 + 60 | modra | 0 .. 40
točka: 0; 60 | (0, 60) | desno
točka: 40; 0 | landing (40, 0) | nad
:::

4. For the height $15\,\mathrm{m}$ we substitute $y = 15$ into the equation of the function. Solve the equation yourself.

:::premisli
Solve the equation $-1.5x + 60 = 15$. In how many seconds is the lander $15\,\mathrm{m}$ above the ground? Check on the graph too.
---
$-1.5x = 15 - 60 = -45$, so $x = 30$. The lander is $15\,\mathrm{m}$ above the ground after $30\,\mathrm{s}$, $10\,\mathrm{s}$ before landing. Check: $-1.5 \cdot 30 + 60 = -45 + 60 = 15$. On the graph the line segment really is at height $15$ at $x = 30$.
:::

## Pogoste napake

- **The wrong sign of the zero.** For $y = 2x - 6$ the pupil writes the zero $x = -6$ or $x = -3$, because “the zero has the opposite sign”. From the equation $2x - 6 = 0$ it follows that $2x = 6$ and $x = 3$. Correction: always solve the equation step by step and do a check: $2 \cdot 3 - 6 = 0$.
- **$k$ and $n$ swapped.** For $y = 3x + 5$ the graph does not cross the $y$-axis at $(0, 3)$ but at $(0, 5)$. It crosses the $y$-axis at $x = 0$, where only $n$ is left.
- **The coordinates swapped.** The zero $6$ gives the intersection $(6, 0)$ on the $x$-axis, while the point $(0, 6)$ lies on the $y$-axis. The first coordinate is always $x$.
- **The wrong direction of the step.** For $k = -2$, after going $1$ to the right you move $2$ *down*, not up. A negative $k$ means a falling line.
- **“A horizontal line has the zero $n$.”** For $y = 3$ someone says that the zero is $3$. The number $3$ is a value of $y$, not of $x$: $y$ is always $3$ and never $0$, so there is no zero.

## Povzetek

- The graph of $y = kx + n$ is a line: two points are enough, the third is a check. Draw with a ruler and extend the line beyond the points.
- Quick drawing: from $(0, n)$ make a step $1$ to the right and $k$ up (down for $k < 0$).
- The intersection with the $y$-axis is $(0, n)$.
- The zero is the $x$ for which $y = 0$: solve $kx + n = 0$; for $k \ne 0$ we have $x = -\dfrac{n}{k}$. The intersection with the $x$-axis is $\left(-\dfrac{n}{k}, 0\right)$.
- For $k = 0$, $n \ne 0$ there is no zero; for $k = 0$, $n = 0$ every $x$ is a zero; for $n = 0$, $k \ne 0$ the zero is $0$.
- In a word problem draw only the values that make sense (a line segment or a ray); the zero often answers the question “when will there be nothing left”.

## Drugače: Na sliki

:::risba graf
opis: The line y = kx + n with both intersections marked. In the app k and n are changed with sliders; the chosen values are k = {k} and n = {n}. It crosses the y-axis at the point (0, {n}) and the x-axis at the zero x = {-n/k}.
x: -6 .. 6
y: -6 .. 6
enako: da
drsnik: k | -3 .. 3 | 0,5 | 1 | gradient k
drsnik: n | -3 .. 3 | 1 | 2 | y-intercept n
f: k*x + n
točka: 0; n | (0, {n}) | levo
točka: -n/k; 0 | zero {-n/k} | pod
podnapis: The line for k = {k} and n = {n}; the zero is {-n/k}
:::

- First predict, then check: where does the zero move for $k = 1$ if you increase $n$ by $1$? (By $1$ to the left, because the zero is $-n$.)
- Change $k$ while keeping $n$ constant: the intersection $(0, n)$ stays in place. If $n \ne 0$, the zero of a steeper line moves closer to the $y$-axis.
- The zero in the picture always agrees with $-\dfrac{n}{k}$. For $k = 0$ the point of the zero disappears, because the line is horizontal.

In the simulation below (“Graph of the function y = kx + n”) set $k = 0$ and slowly change $n$. Notice that the line moves up and down, but reaches the $x$-axis only at $n = 0$, when it coincides with it.

## Drugače: Bolj natančno

In the lesson Linear function we showed that for every pair of points $(x_1, y_1)$ and $(x_2, y_2)$ on the graph, where $x_2 \ne x_1$, the ratio $\dfrac{y_2 - y_1}{x_2 - x_1}$ is equal to $k$. For drawing this means: all the steps between points of the graph have the same ratio of the vertical to the horizontal part, so the triangles under them are similar and all the points lie on the same line. That is why it does not matter which two points we choose for drawing.

The zero: $kx + n = 0$ means $kx = -n$. If $k \ne 0$, we divide by $k$ and get exactly one zero $x = -\dfrac{n}{k}$. If $k = 0$, then $y = n$ is the same everywhere: for $n \ne 0$ there is no zero, and for $n = 0$ every $x$ is a zero.

Every non-vertical line is the graph of some linear function. A vertical line, for example through all the points with $x = 2$, is not the graph of a function: infinitely many values of $y$ would belong to the same $x = 2$, while a function assigns exactly one $y$ to every $x$.

## Preveri se

? Which description belongs to the graph of the function $y = 3x - 6$?
- It rises, crosses the $y$-axis at $(0, 3)$ and the $x$-axis at $(2, 0)$.
~ The point $(0, 3)$ comes from swapping $k$ and $n$. On the $y$-axis $x = 0$, and then $y = n = -6$.
- It rises, crosses the $y$-axis at $(0, -6)$ and the $x$-axis at $(-2, 0)$.
~ The wrong sign of the zero: from $3x - 6 = 0$ it follows that $3x = 6$ and $x = 2$.
- It rises, crosses the $y$-axis at $(-6, 0)$ and the $x$-axis at $(0, 2)$.
~ The coordinates are swapped: a point on the $y$-axis has the first coordinate $0$, so it is $(0, -6)$.
+ It rises, crosses the $y$-axis at $(0, -6)$ and the $x$-axis at $(2, 0)$.
> $k = 3 > 0$, so it rises. For $x = 0$ we have $y = -6$, and the zero is the solution of $3x - 6 = 0$, so $x = 2$.

? How many zeros does the function $y = 3$ have, and why?
- One, $x = 3$, because $n = 3$.
~ The number $3$ is a value of $y$, not of $x$. For $x = 3$ we have $y = 3$, not $0$.
- One, $x = 0$, because $k = 0$.
~ For $x = 0$ we have $y = 3$, not $0$. $k = 0$ tells only that the line is horizontal.
- Infinitely many, because $k = 0$.
~ Only $y = 0$ ($k = 0$ and $n = 0$) has infinitely many zeros, when the graph lies on the $x$-axis.
+ None, because $y$ is always $3$ and a horizontal line does not cross the $x$-axis.
> For $k = 0$ and $n = 3 \ne 0$ the graph is a horizontal line $3$ units above the $x$-axis. The value $y = 0$ is never reached.

? The zero of the function $y = 2x + n$ is $x = 3$. What is $n$?
- $6$
~ From the equation $2 \cdot 3 + n = 0$ it follows that $n = -6$; the sign changes when a term is moved to the other side.
- $3$
~ The zero is not the y-intercept. The zero is $x$ when $y = 0$, while $n$ is $y$ when $x = 0$.
- $-3$
~ The zero is not $-n$ but $-\dfrac{n}{k}$. For $n = -3$ the zero would be $1.5$.
+ $-6$
> For $x = 3$ we have $y = 0$: from the equation $2 \cdot 3 + n = 0$ it follows that $n = -6$. Check: $2 \cdot 3 - 6 = 0$.

? A probe is $250\,\mathrm{m}$ above the surface of the Moon and descends steadily, $2.4\,\mathrm{m}$ every second. After approximately how long does it land?
- approximately $600\,\mathrm{s}$
~ You multiplied $250 \cdot 2.4$. The zero is the solution of $-2.4x + 250 = 0$, so it is a division.
- approximately $250\,\mathrm{s}$
~ $250$ is the y-intercept $n$ (the height at $x = 0$), not the zero.
+ approximately $100\,\mathrm{s}$
> $y = -2.4x + 250$, the zero is $x = \dfrac{250}{2.4} \approx 104$, so approximately $100\,\mathrm{s}$.

? At ignition a rocket stage has $1200\,\mathrm{kg}$ of fuel and uses $40\,\mathrm{kg}$ every second. After how many seconds does it run out of fuel?
- $-30\,\mathrm{s}$
~ A lost sign: $x = -\dfrac{n}{k} = -\dfrac{1200}{-40} = 30$. The time here cannot be negative.
- $1160\,\mathrm{s}$
~ $1160\,\mathrm{kg}$ of fuel is left after one second; this is not the zero.
- $48\,000\,\mathrm{s}$
~ You multiplied $1200 \cdot 40$. You get the zero by dividing.
+ $30\,\mathrm{s}$
> The mass of the fuel is $y = -40x + 1200$. From the equation $-40x + 1200 = 0$ it follows that $40x = 1200$ and $x = 30$.

:::simboli
x | independent variable (x-coordinate) | | | zero: $x = -\frac{n}{k}$
y | value of the function (y-coordinate) | y = kx + n | |
k | gradient | k = \frac{y_2 - y_1}{x_2 - x_1} | | $k > 0$ increasing, $k < 0$ decreasing
n | y-intercept | | | the graph crosses the $y$-axis at $(0, n)$
x_1, y_1 | coordinates of the first point on the graph | | |
x_2, y_2 | coordinates of the second point on the graph | | |
:::
