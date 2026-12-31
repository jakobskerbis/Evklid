---
izvirnik: 90931abc94e2
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tine is a runner in training, and for a week he wears a sensor under his skin that estimates his blood sugar from the glucose in the fluid between the cells and draws a curve on his phone. After breakfast at 7:00 the curve is almost the same every day: from $5\,\mathrm{mmol/L}$ it rises to $7\,\mathrm{mmol/L}$ in one hour and returns to $5$ in the next hour. On Saturday he has a race, so he will not have breakfast until 9:00. His coach wants to know when his sugar will be highest and when it will be back at $5$.

Tine does not need to measure again. Let's assume that his body responds to the same breakfast in the same way, only two hours later. The curve is the same, just **translated** $2$ hours to the right: the peak will be at 10:00, and at 11:00 his sugar will be back at $5$. If the sensor is not calibrated and always reads $0.5\,\mathrm{mmol/L}$ too much, the curve also moves up. Neither of these two changes affects the shape.

The graphs of functions work in the same way. If you know a few basic graphs, for example $x^2$, $|x|$ and $\sqrt{x}$, you can draw hundreds of others with a few translations, reflections and stretches, without calculating a table for each one.

## Razlaga

The temptation is great: in the rule $(x - 2)^2$ there is a minus, so the graph of $x^2$ moves $2$ to the left. It sounds logical, but it is wrong. Convince yourself with a table. The basic function is $f(x) = x^2$. Next to it are two changed functions: adding outside the brackets and subtracting inside them.

| $x$ | $x^2$ | $x^2 + 2$ | $(x - 2)^2$ |
|---|---|---|---|
| $-1$ | $1$ | $3$ | $9$ |
| $0$ | $0$ | $2$ | $4$ |
| $1$ | $1$ | $3$ | $1$ |
| $2$ | $4$ | $6$ | $0$ |
| $3$ | $9$ | $11$ | $1$ |
| $4$ | $16$ | $18$ | $4$ |

In the third column every value is $2$ larger. The graph rises by $2$, and the vertex of the parabola (its lowest point) goes from $(0, 0)$ to $(0, 2)$. In the fourth column there are the same numbers $0, 1, 4$ as for $x^2$, only two rows lower: the smallest value $0$ is now at $x = 2$. The vertex has moved $2$ to the **right**, although we subtracted $2$.

The picture shows all three parabolas from the table. The shape is the same everywhere; only the vertex is in a different place.

:::risba graf
opis: Three parabolas in the same coordinate system. The basic y = x² is grey and dashed, with its vertex at (0, 0). The parabola y = x² + 2 has its vertex at (0, 2), that is, 2 units higher. The parabola y = (x − 2)² has its vertex at (2, 0), that is, 2 units further to the right.
x: -3 .. 5
y: -1 .. 7
enako: da
f: x^2 | siva črtkano
f: x^2 + 2 | modra
f: (x - 2)^2 | oranžna
točka: 0; 0 | (0, 0) | pod levo | siva
točka: 0; 2 | | | modra
točka: 2; 0 | (2, 0) | pod desno | oranžna
napis: 1,75; 5,6 | x^2 + 2 | levo | modra
napis: 4,9; 0,6 | (x − 2)^2 | levo | oranžna
napis: -1,9; 1,6 | x^2 | levo | siva
podnapis: Dashed: x². Vertex (0, 2): x² + 2, translation up. Vertex (2, 0): (x − 2)², translation to the right.
:::

**Translation.** From the pattern we get two rules:

- $g(x) = f(x) + q$ translates the graph $q$ up (down when $q < 0$);
- $g(x) = f(x - p)$ translates the graph $p$ to the right (to the left when $p < 0$).

Why to the right? At $x$ the function $g$ calculates what $f$ calculated at $x - p$, that is, $p$ units further to the left. So every value of the graph of $f$ appears for $g$ $p$ units further to the right.

With the numbers from the table, where $p = 2$: at $x = 3$ the function $(x - 2)^2$ calculates $1^2 = 1$, that is, the same as $x^2$ at $x = 1$. It is the same for Tine: his sugar at 10:00 on Saturday is what it usually is at 8:00.

The picture below shows the parabola $y = (x - p)^2 + q$ for $p = 2$ and $q = 1$, with its vertex at $(2, 1)$; the basic $x^2$ is dashed. In the app, move the slider $p$ and watch only the vertex: when $p = 2$ the rule contains $x - 2$, but the vertex is at $x = +2$. Also set $p = -3$: below the picture you see $(x + 3)^2$, but the vertex is at $x = -3$. Then move $q$: the vertex goes up and down, but not left or right at all. Notice also that neither slider changes the shape of the parabola; when $p = 0$ and $q = 0$ the graphs coincide: below the picture it says $(x + 0)^2 + 0$, which is $x^2$.

:::risba graf
opis: The parabola y = (x − p)² + q and the dashed basic parabola y = x². In the app, p and q are changed with sliders; the chosen values are p = {p} and q = {q}. The vertex is at the point ({p}, {q}); the dashed lines lead from the vertex to the axes: you read p on the x-axis and q on the y-axis.
x: -6 .. 6
y: -4 .. 8
enako: da
drsnik: p | -4 .. 4 | 1 | 2 | horizontal translation p
drsnik: q | -3 .. 3 | 1 | 1 | vertical translation q
f: x^2 | siva črtkano
f: (x - p)^2 + q
črta: 0; q -> p; q | oranžna črtkano
črta: p; 0 -> p; q | oranžna črtkano
točka: p; q | | | oranžna
podnapis: p = {p}, q = {q}: y = (x {+(-p)})² {+q}; vertex ({p}, {q})
:::

:::premisli
Where does the vertex of the parabola $y = (x + 3)^2 - 1$ move to? Predict, then check with one value.
---
To $(-3, -1)$. Since $x + 3 = x - (-3)$, $p = -3$, a translation $3$ to the left, then $1$ down. Test: at $x = -3$ we have $0^2 - 1 = -1$.
:::

**Reflection in the $x$-axis.** For $g(x) = -f(x)$ every value changes sign. The point $(x, y)$ goes to $(x, -y)$, and the parabola $x^2$ turns upside down.

**Reflection in the $y$-axis.** For $g(x) = f(-x)$, $g$ has at $x$ what $f$ had at $-x$. The point $(x, y)$ goes to $(-x, y)$. The graph of $\sqrt{x}$ lies to the right of the $y$-axis, and the graph of $\sqrt{-x}$ to the left, since it is defined for $x \le 0$.

In the picture, follow the point $(4, 2)$ of the graph of $\sqrt{x}$: the minus outside sends it to $(4, -2)$, the minus inside to $(-4, 2)$.

:::risba graf
opis: Three graphs. The basic y = √x is grey and dashed, starts at (0, 0) and passes through (4, 2). The graph of y = −√x lies below the x-axis, is the reflection in the x-axis and passes through (4, −2). The graph of y = √(−x) lies to the left of the y-axis, is the reflection in the y-axis and passes through (−4, 2).
x: -6 .. 6
y: -3 .. 3
enako: da
f: sqrt(x) | siva črtkano | 0 .. 6
f: -sqrt(x) | modra | 0 .. 6
f: sqrt(-x) | oranžna | -6 .. 0
točka: 4; 2 | (4, 2) | nad levo | siva
točka: 4; -2 | (4, −2) | pod levo | modra
točka: -4; 2 | (−4, 2) | nad desno | oranžna
napis: 5; 1,3 | √x | sredina | siva
napis: 5; -1,3 | −√x | sredina | modra
napis: -5; 1,3 | √(−x) | sredina | oranžna
podnapis: Dashed: √x. Below the x-axis: −√x (reflection in the x-axis). To the left of the y-axis: √(−x) (reflection in the y-axis).
:::

**Stretching in the direction of the $y$-axis.** For $g(x) = a \cdot f(x)$ with $a > 0$ every value is multiplied by $a$: the point $(x, y)$ goes to $(x, ay)$. When $a > 1$ the graph is stretched away from the $x$-axis and becomes steeper; when $0 < a < 1$ it is compressed towards the $x$-axis. For negative $a$ the graph is stretched or compressed by the factor $|a|$ and also reflected in the $x$-axis.

The picture below shows $y = a \cdot |x|$ for $a = 2$: the point $(1, 1)$ of the basic graph rises to $(1, 2)$. In the app, drag the slider $a$ from $2$ towards $0$ and on to $-3$. Notice three things: the point stays on the vertical line $x = 1$, for $a$ between $0$ and $1$ the graph is shallower than the basic one, and for negative $a$ the “V” turns upside down. In between there are two borderline cases: when $a = 1$ the graphs coincide, and when $a = 0$ the graph flattens into the $x$-axis, because all the values are $0$. The tip at $(0, 0)$ stays still all the time, because $a \cdot 0 = 0$.

:::risba graf
opis: The graph of y = a·|x| and the dashed basic graph of y = |x|. In the app, a is changed with a slider; the chosen value is a = {a}. The point (1, 1) of the basic graph goes to the point (1, {a}) on the dashed vertical line x = 1. From the new point a horizontal dashed line leads to the y-axis, where you read a. The tip stays at (0, 0).
x: -4 .. 4
y: -4 .. 4
enako: da
drsnik: a | -3 .. 3 | 0,5 | 2 | factor a
f: abs(x) | siva črtkano
f: a*abs(x)
črta: 1; -4 -> 1; 4 | oranžna črtkano
črta: 0; a -> 1; a | oranžna črtkano
točka: 1; 1 | | | siva
točka: 1; a | | | oranžna
podnapis: y = a·|x| for a = {a}: the point (1, 1) of the dashed graph |x| goes to (1, {a}); a short line leads from it to the y-axis
:::

**Stretching in the direction of the $x$-axis.** For $g(x) = f(kx)$ with $k > 0$ the graph is compressed horizontally by the factor $k$ (when $0 < k < 1$ it is actually stretched). The point $(x, y)$ goes to $\left(\frac{x}{k}, y\right)$. The reason is the same as for a translation: at $x$, $g$ calculates what $f$ calculates at $kx$, that is, $k$ times as far from the $y$-axis. So every value appears $k$ times closer to the $y$-axis. Here too, a change inside the brackets works “in reverse”: $k = 2$ squeezes the graph to half its width. Test: $x^2$ reaches $4$ at $x = 2$, but $(2x)^2$ already does so at $x = 1$. For the parabola $(2x)^2 = 4x^2$: a horizontal compression by the factor $2$ gives the same graph as a vertical stretch by the factor $4$.

The picture below shows $y = \sqrt{kx}$ for $k = 2$ alongside the dashed $\sqrt{x}$. The basic graph reaches the value $2$ at $x = 4$, the new one already at $x = 2$, because $\sqrt{2 \cdot 2} = 2$. In the app, move the slider $k$ and watch where the graph meets the line $y = 2$: always at $x = \frac{4}{k}$. When $k = 4$ this is $x = 1$, and when $k = 0.5$ only at $x = 8$.

:::risba graf
opis: The graph of y = √(kx) and the dashed basic graph of y = √x. In the app, k is changed with a slider; the chosen value is k = {k}. The basic graph reaches the value 2 at x = 4, the new one at x = {4/k}. A horizontal dashed line marks the value 2; from the point of the new graph on it, a vertical dashed line leads to the x-axis.
x: -1 .. 9
y: -1 .. 6
enako: da
drsnik: k | 0,5 .. 4 | 0,5 | 2 | factor k next to x
f: sqrt(x) | siva črtkano | 0 .. 9
f: sqrt(k*x) | modra | 0 .. 9
črta: 0; 2 -> 9; 2 | oranžna črtkano
točka: 4; 2 | | | siva
črta: 4/k; 0 -> 4/k; 2 | oranžna črtkano
točka: 4/k; 2 | | | oranžna
podnapis: y = √(kx) for k = {k}: it reaches the value 2 at x = {4/k}, the dashed √x at x = 4
:::

**Several steps at once.** Read the general rule

$$g(x) = a \cdot f(x - p) + q$$

from the inside out: a horizontal translation by $p$, a stretch and a possible reflection with $a$, and finally a vertical translation by $q$. The point $(x, y)$ of the graph of $f$ goes to $(x + p,\ ay + q)$.

The order matters. With “first times $2$, then plus $1$” the point $(1, 1)$ of the graph of $x^2$ goes to $(1, 3)$, but with “first plus $1$, then times $2$” it goes to $(1, 4)$. The rule $a \cdot f(x) + q$ means the first of these. When there is a minus in front of $x$ under a root or in brackets, take it out first: write $\sqrt{2 - x}$ as $\sqrt{-(x - 2)}$. This is the graph of $\sqrt{-x}$ translated $2$ to the right, not to the left. Test: at $x = 2$ the value is $0$, and at $x = -2$ it is $\sqrt{4} = 2$; the graph starts at $(2, 0)$ and goes to the left.

:::premisli
You reflect the graph of $f(x) = |x|$ in the $y$-axis. What happens and why? And what if you reflect $x^3$ in the $y$-axis?
---
The graph of $|x|$ does not change, because $|x|$ is an even function: $|-x| = |x|$, so the graph is already symmetric about the $y$-axis. For $x^3$ you get $(-x)^3 = -x^3$: since $x^3$ is odd, reflection in the $y$-axis gives the same graph as reflection in the $x$-axis.
:::

All the transformations in one place:

- $f(x) + q$: $(x, y) \to (x,\ y + q)$, vertical translation;
- $f(x - p)$: $(x, y) \to (x + p,\ y)$, horizontal translation;
- $-f(x)$: $(x, y) \to (x,\ -y)$, reflection in the $x$-axis;
- $f(-x)$: $(x, y) \to (-x,\ y)$, reflection in the $y$-axis;
- $a \cdot f(x)$: $(x, y) \to (x,\ ay)$, vertical stretch;
- $f(kx)$: $(x, y) \to \left(\frac{x}{k},\ y\right)$, horizontal compression.

A change outside $f$ works vertically and just as it is written. A change next to $x$ works horizontally and in reverse.

In the simulation below, “Translating, reflecting and stretching a graph”, choose $f(x) = \sqrt{x}$ and set $p = 2$ and $q = -1$. Observe where the starting point of the graph moves to. Then return $p$ and $q$ to $0$ and switch to $b = -1$ (this gives $f(-x)$: reflection in the $y$-axis), first for $\sqrt{x}$ and then for $x^2$. Before you do, predict for which one the graph will not change, and why.

## Rešeni primeri

### Example 1 (easier): a translated parabola

Draw the graph of $g(x) = (x - 3)^2 + 1$ from the graph of $f(x) = x^2$. Where is the vertex?

**Podatki:** $f(x) = x^2$, $g(x) = (x - 3)^2 + 1$
**Iščemo:** the vertex and a few points of the graph of $g$

:::formula
$g(x) = f(x - p) + q$: a translation $p$ to the right and $q$ up; $(x, y) \mapsto (x + p,\ y + q)$
:::

**Rešitev:**

1. We compare with $f(x - p) + q$: $p = 3$, $q = 1$.
2. The vertex $(0, 0)$ goes to $(0 + 3,\ 0 + 1) = (3, 1)$.
3. The points $(1, 1)$ and $(-1, 1)$ of the graph of $f$ go to $(4, 2)$ and $(2, 2)$. Test: $g(4) = 1^2 + 1 = 2$.
4. The point $(2, 4)$ goes to $(5, 5)$; $g(5) = 2^2 + 1 = 5$.
5. Answer: the graph of $g$ is the parabola $x^2$ translated $3$ to the right and $1$ up, with its vertex at $(3, 1)$.

:::risba graf
opis: The dashed basic parabola y = x² with its vertex at (0, 0) and the parabola y = (x − 3)² + 1 with its vertex at (3, 1), which passes through the points (2, 2), (4, 2) and (5, 5).
x: -3 .. 7
y: -1 .. 7
enako: da
f: x^2 | siva črtkano
f: (x - 3)^2 + 1 | modra
točka: 3; 1 | (3, 1) | pod | modra
točka: 2; 2 | | | modra
točka: 4; 2 | (4, 2) | pod desno | modra
točka: 5; 5 | (5, 5) | desno | modra
podnapis: Dashed: x². Solid line: (x − 3)² + 1 with the vertex (3, 1); the unlabelled point is (2, 2).
:::

### Example 2: a stretch and a reflection

Describe how you get the graph of $g(x) = -2|x| + 4$ from the graph of $f(x) = |x|$. Determine the vertex, the zeros and the range.

**Podatki:** $f(x) = |x|$, $g(x) = -2|x| + 4$
**Iščemo:** the sequence of transformations, the vertex, the zeros, $Z_g$

:::formula
$g(x) = a \cdot f(x) + q$; $(x, y) \mapsto (x,\ ay + q)$
:::

**Rešitev:**

1. We compare with the rule: $a = -2$, $q = 4$. The factor $2$ stretches the graph in the direction of the $y$-axis: the arm through $(1, 1)$ now passes through $(1, 2)$, and the graph is steeper.
2. The minus reflects the graph in the $x$-axis: the “V” turns into a “Λ”, and the point $(1, 2)$ goes to $(1, -2)$.
3. Adding $4$ raises everything by $4$: the tip $(0, 0)$ goes to $(0, 4)$, the point $(1, -2)$ to $(1, 2)$. Test: $g(1) = -2 + 4 = 2$.
4. The zeros from $-2|x| + 4 = 0$: $|x| = 2$, so $x = -2$ or $x = 2$.
5. After the reflection the vertex is the highest point, so $Z_g = (-\infty, 4]$.
6. Answer: we stretch the graph of $|x|$ by the factor $2$, reflect it in the $x$-axis and translate it $4$ up. The vertex is $(0, 4)$, the zeros are $\pm 2$, and the range is $(-\infty, 4]$.

:::risba graf
opis: The dashed basic graph of y = |x| with its tip at (0, 0) and the graph of y = −2|x| + 4, turned upside down, with its vertex at (0, 4), its zeros at (−2, 0) and (2, 0), and the point (1, 2).
x: -4 .. 4
y: -3 .. 5
enako: da
f: abs(x) | siva črtkano
f: -2*abs(x) + 4 | modra
točka: 0; 4 | (0, 4) | desno | modra
točka: -2; 0 | −2 | nad levo | modra
točka: 2; 0 | 2 | nad desno | modra
točka: 1; 2 | (1, 2) | nad desno | modra
podnapis: Dashed: |x|. Solid line: −2|x| + 4 with the vertex (0, 4) and the zeros −2 and 2.
:::

### Example 3 (harder): the sugar sensor and a late breakfast

In a simple model, Tine's blood sugar after breakfast is described by $m(t) = -2(t - 1)^2 + 7$ (in $\mathrm{mmol/L}$) for $0 \le t \le 2$, where $t$ is the time in hours from 7:00, when he has breakfast.
The model is simplified, but close to measurements. In a study with continuous monitoring of $24$ healthy adults (Freckmann et al., 2007), the average peak after breakfast was $132\,\mathrm{mg/dL}$, which is about $7.3\,\mathrm{mmol/L}$, reached $46$ to $50$ minutes after the meal. Our peak, $7\,\mathrm{mmol/L}$ after $60$ minutes, is a little lower and later, and the real curve is not symmetric.

On Saturday Tine has breakfast $2\,\mathrm{h}$ later, and the sensor is not calibrated and always reads $0.5\,\mathrm{mmol/L}$ too much. Time still runs from 7:00.

1. Write down what the sensor shows on Saturday, $s(t)$.
2. When does it show the highest value, and what is it?
3. When does it show at least $7\,\mathrm{mmol/L}$?
4. Suppose that after lunch everything happens at half the speed: $n(t) = m\left(\frac{t}{2}\right)$, where $t$ runs from lunch. When is the peak?

**Podatki:** $m(t) = -2(t - 1)^2 + 7$ ($\mathrm{mmol/L}$, $t$ in h, $0 \le t \le 2$), delay $2\,\mathrm{h}$, sensor error $+0.5\,\mathrm{mmol/L}$, limit $7\,\mathrm{mmol/L}$, after lunch $n(t) = m\left(\frac{t}{2}\right)$
**Iščemo:** the rule $s(t)$, the highest value, the time when $s(t) \ge 7$, and the peak of the graph of $n$

:::formula
A delay of $p$ in time: $m(t - p)$; a rise of $q$: $s(t) = m(t - p) + q$; $(t, y) \mapsto (t + p,\ y + q)$

A stretch in time: $m(kt)$; $(t, y) \mapsto \left(\frac{t}{k},\ y\right)$
:::

**Rešitev:**

1. Breakfast is $2\,\mathrm{h}$ later, so we translate the graph of $m$ $2$ to the right. We replace every $t$ with $t - 2$: $m(t - 2) = -2(t - 3)^2 + 7$, because $t - 2 - 1 = t - 3$.
2. The sensor reads $0.5$ too much, so we raise the graph by $0.5$: $s(t) = -2(t - 3)^2 + 7.5$ for $2 \le t \le 4$.
3. The peak $(1, 7)$ of the graph of $m$ goes to $(1 + 2,\ 7 + 0.5) = (3,\ 7.5)$. The sensor shows the highest value at 10:00, namely $7.5\,\mathrm{mmol/L}$.
4. Test at the start: $s(2) = -2 \cdot 1 + 7.5 = 5.5$, which is $m(0) + 0.5 = 5 + 0.5$.
5. The equation $-2(t - 3)^2 + 7.5 = 7$ gives $(t - 3)^2 = 0.25$, so $t - 3 = \pm 0.5$ and $t = 2.5$ or $t = 3.5$. Between these two times the parabola is above the limit, because it opens downwards.
6. For $n(t) = m\left(\frac{t}{2}\right)$ we have $k = \frac{1}{2}$: the point $(t, y)$ goes to $(2t, y)$, and the graph is stretched horizontally to twice its width. The peak $(1, 7)$ goes to $(2, 7)$. Test: $n(2) = m(1) = 7$.
7. Answer: $s(t) = -2(t - 3)^2 + 7.5$. The sensor shows the highest value, $7.5\,\mathrm{mmol/L}$, at 10:00, and at least $7\,\mathrm{mmol/L}$ from 9:30 to 10:30. After lunch the peak comes only after $2$ hours.

:::risba graf
opis: Two identical parabolas opening downwards. The dashed m(t) runs from t = 0 to t = 2 with its peak at (1, 7). The solid s(t) runs from t = 2 to t = 4 with its peak at (3, 7.5): it is 2 hours further to the right and 0.5 higher. The horizontal dashed line at 7 meets it at t = 2.5 and t = 3.5.
x: 0 .. 5 | 1 | t (h)
y: 4 .. 8 | 1 | mmol/L
f: -2*(x - 1)^2 + 7 | siva črtkano | 0 .. 2
f: -2*(x - 3)^2 + 7,5 | modra | 2 .. 4
črta: 0; 7 -> 5; 7 | oranžna črtkano
točka: 1; 7 | | | siva
napis: 1; 7,35 | (1; 7) | sredina | siva
točka: 3; 7,5 | (3; 7,5) | nad | modra
napis: 1; 5,6 | m(t) | sredina | siva
napis: 3; 6,5 | s(t) | sredina | modra
točka: 2,5; 7 | 2,5 | nad levo | oranžna
točka: 3,5; 7 | 3,5 | nad desno | oranžna
podnapis: Dashed curve: an ordinary day, m(t). Solid: Saturday on the sensor, s(t). Horizontal line: the limit of 7 mmol/L. The y-axis starts at 4.
:::

### Example 4: your turn

The parabola in the picture is obtained from the graph of $f(x) = x^2$ by a stretch and a translation. Its vertex is at $(-2, -3)$ and it passes through the point $(0, 5)$. Write down its rule.

:::risba graf
opis: A parabola opening upwards with its vertex at the point (−2, −3). It passes through the point (0, 5) on the y-axis.
x: -6 .. 4
y: -4 .. 6
enako: da
f: 2*(x + 2)^2 - 3 | modra
točka: -2; -3 | vertex (−2, −3) | pod | modra
točka: 0; 5 | (0, 5) | desno | modra
podnapis: From the picture you read the vertex (−2, −3) and the point (0, 5); you calculate the factor a.
:::

**Podatki:** $f(x) = x^2$, vertex $(-2, -3)$, point $(0, 5)$
**Iščemo:** the rule $g(x) = a(x - p)^2 + q$

:::formula
$g(x) = a(x - p)^2 + q$, the vertex is at $(p, q)$
:::

**Rešitev:**

1. From the vertex: $p = -2$, $q = -3$, so $g(x) = a(x + 2)^2 - 3$.
2. Your turn: substitute the point $(0, 5)$, calculate $a$ and write down the rule.

:::premisli
What equation do you get, what is $a$, and what is $g(x)$?
---
The equation is $5 = a \cdot 2^2 - 3$, so $4a = 8$, $a = 2$ and $g(x) = 2(x + 2)^2 - 3$. Test: $g(0) = 2 \cdot 4 - 3 = 5$.
:::

## Pogoste napake

- **A minus in the brackets means left.** The student sees $(x - 2)^2$ and moves the graph to the left. Wrong: the value that $f$ had at $0$, $g$ has only at $x = 2$. The translation is to the right. Check by finding the $x$ for which the brackets equal $0$.
- **$f(x) + 2$ and $f(x + 2)$ are the same.** The first raises the graph by $2$, the second translates it $2$ to the left. For $x^2$: $x^2 + 2$ has the vertex $(0, 2)$, but $(x + 2)^2$ has $(-2, 0)$.
- **The axes swapped in a reflection.** $-f(x)$ reflects in the $x$-axis (the values change), $f(-x)$ in the $y$-axis (the inputs change). A minus outside acts on $y$, a minus inside on $x$.
- **“The factor $2$ makes the parabola wider.”** At $x = 1$, $2x^2$ has the value $2$, not $1$: the graph is higher and so looks narrower. A wider parabola comes from a factor between $0$ and $1$, for example $\frac{1}{2}x^2$. The same is true inside the brackets: $(2x)^2$ does not stretch the graph to twice its width but squeezes it to half, since it already reaches $4$ at $x = 1$.
- **The wrong order.** $2(x^2 + 1) = 2x^2 + 2$ is not the same as $2x^2 + 1$. The stretch acts on everything that came before it; the translation by $q$ comes at the end.

## Povzetek

- $f(x) + q$: **translation** $q$ up ($q < 0$: down).
- $f(x - p)$: translation $p$ to the right ($p < 0$: to the left); a change in the brackets works “in reverse”.
- $-f(x)$: **reflection** in the $x$-axis.
- $f(-x)$: reflection in the $y$-axis; an even function does not change.
- $a \cdot f(x)$ with $a > 0$: **stretch** in the direction of the $y$-axis ($a > 1$ steeper, $0 < a < 1$ shallower).
- $f(kx)$ with $k > 0$: **compression** in the direction of the $x$-axis by the factor $k$.

**All together:** for $a \cdot f(x - p) + q$ the point $(x, y)$ goes to

$$(x + p,\ ay + q)$$

- The vertex of $x^2$ goes to $(p, q)$.

## Ponovitev

**Formule**
- $f(x) + q$: translation $q$ up (learn by heart)
- $f(x - p)$: translation $p$ to the right (learn by heart)
- $-f(x)$ reflects in the $x$-axis, $f(-x)$ in the $y$-axis (learn by heart)
- $a \cdot f(x)$: stretch in the direction of the $y$-axis (learn by heart)
- $f(kx)$, $k > 0$: compression in the direction of the $x$-axis by the factor $k$ (learn by heart)
- $a \cdot f(x - p) + q$: $(x, y) \mapsto (x + p,\ ay + q)$ (learn by heart)

**Postopek**
1. Recognise the basic function $f$ and the parameters $a$, $p$, $q$.
2. First take out any minus in front of $x$: $\sqrt{2 - x} = \sqrt{-(x - 2)}$.
3. Translate horizontally: the brackets are $0$ at $x = p$.
4. Stretch by $a$ (when $a < 0$, also reflect in the $x$-axis).
5. Finally, translate vertically by $q$.
6. Check with a point, for example the vertex or the starting point.

**Pazi na**
- $(x - 2)^2$ translates the graph to the right, not to the left.
- The parabola $2x^2$ is narrower, not wider: a wider one comes from $0 < a < 1$.
- The stretch comes before the translation by $q$: $2x^2 + 1 \ne 2(x^2 + 1)$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

We first translate the graph of the function $f(x) = \sqrt{x}$ $4$ units to the left, then reflect it in the $x$-axis, and finally translate it $3$ units up. Write down the rule of the resulting function $g$, its domain and its range.

**Rešitev:**

1. Translation $4$ to the left: $f(x + 4) = \sqrt{x + 4}$. Reflection in the $x$-axis: $-\sqrt{x + 4}$. Translation $3$ up: $g(x) = -\sqrt{x + 4} + 3$.
2. Under the root we must have $x + 4 \ge 0$, so $D_g = [-4, \infty)$. The starting point $(0, 0)$ of the graph of $f$ goes to $(-4, 3)$.
3. The values of $\sqrt{x + 4}$ are all the non-negative numbers, the values of $-\sqrt{x + 4}$ all the non-positive ones, so $Z_g = (-\infty, 3]$. Test: $g(-4) = 3$ and $g(5) = -\sqrt{9} + 3 = 0$.
4. Answer: $g(x) = -\sqrt{x + 4} + 3$, $D_g = [-4, \infty)$, $Z_g = (-\infty, 3]$.

**Točkovanje:** 1 mark for the rule $g(x) = -\sqrt{x + 4} + 3$, 1 mark for $D_g = [-4, \infty)$, 1 mark for $Z_g = (-\infty, 3]$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The function $g(x) = \frac{1}{2}(x - 4)^2 - 2$ is given.

a) Describe the transformations by which we get the graph of the function $g$ from the graph of the function $y = x^2$, and write down the vertex of the parabola. (2 marks)
b) Calculate the zeros of the function $g$ and the intersection of its graph with the $y$-axis. (2 marks)
c) Write down the range of the function $g$. (1 mark)
d) We reflect the graph of the function $g$ in the $y$-axis. Write down the rule of the function whose graph is the resulting curve, and the vertex of its graph. (2 marks)

**Rešitev:**

1. a) We compress the graph of $y = x^2$ by the factor $\frac{1}{2}$ in the direction of the $y$-axis (the parabola becomes wider), and translate it $4$ to the right and $2$ down.
2. a) The vertex $(0, 0)$ goes to $(4, -2)$.
3. b) From $\frac{1}{2}(x - 4)^2 - 2 = 0$ it follows that $(x - 4)^2 = 4$, so $x - 4 = \pm 2$ and $x = 2$ or $x = 6$.
4. b) $g(0) = \frac{1}{2} \cdot 16 - 2 = 6$, the intersection with the $y$-axis is $(0, 6)$.
5. c) The parabola opens upwards and has its lowest point at the vertex, so $Z_g = [-2, \infty)$.
6. d) Reflection in the $y$-axis gives $g(-x) = \frac{1}{2}(-x - 4)^2 - 2 = \frac{1}{2}(x + 4)^2 - 2$, because $(-x - 4)^2 = (x + 4)^2$.
7. d) The vertex $(4, -2)$ goes to $(-4, -2)$.
8. Answer: vertex $(4, -2)$; zeros $2$ and $6$, intersection $(0, 6)$; $Z_g = [-2, \infty)$; the reflected graph has the rule $y = \frac{1}{2}(x + 4)^2 - 2$ and the vertex $(-4, -2)$.

**Točkovanje:** a) 1 mark for describing all three transformations, 1 mark for the vertex $(4, -2)$; b) 1 mark for the zeros $2$ and $6$, 1 mark for the intersection $(0, 6)$; c) 1 mark for $Z_g = [-2, \infty)$; d) 1 mark for the rule $\frac{1}{2}(x + 4)^2 - 2$, 1 mark for the vertex $(-4, -2)$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The function $f(x) = 2|x - 1| - 4$ is given.

a) Describe how we get the graph of the function $f$ from the graph of $y = |x|$, and write down the vertex of the graph. (2 marks)
b) Calculate the zeros of the function $f$ and the value $f(0)$, and write down the range $Z_f$. (3 marks)
c) Let $g(x) = f(2x)$. Write down the rule of the function $g$, the vertex of its graph and its zeros. (2 marks)
d) Solve the inequality $f(x) \le x - 1$. (3 marks)

**Rešitev:**

1. a) We stretch the graph of $y = |x|$ by the factor $2$ in the direction of the $y$-axis, and translate it $1$ to the right and $4$ down. The vertex $(0, 0)$ goes to $(1, -4)$.
2. b) From $2|x - 1| - 4 = 0$ it follows that $|x - 1| = 2$, so $x - 1 = \pm 2$ and $x = -1$ or $x = 3$.
3. b) $f(0) = 2 \cdot 1 - 4 = -2$. The graph is a “V” with its lowest point at the vertex, so $Z_f = [-4, \infty)$.
4. c) $g(x) = 2|2x - 1| - 4$. The horizontal compression by the factor $2$ halves the x-coordinates: the vertex $(1, -4)$ goes to $\left(\frac{1}{2}, -4\right)$, the zeros $-1$ and $3$ to $-\frac{1}{2}$ and $\frac{3}{2}$.
5. c) Test: $g\left(\frac{3}{2}\right) = 2 \cdot |2| - 4 = 0$.
6. d) By the definition of the absolute value we distinguish two cases. For $x \ge 1$ we have $f(x) = 2(x - 1) - 4 = 2x - 6$. From $2x - 6 \le x - 1$ it follows that $x \le 5$, so with the condition $x \ge 1$ we get $1 \le x \le 5$.
7. d) For $x < 1$ we have $f(x) = -2(x - 1) - 4 = -2x - 2$. From $-2x - 2 \le x - 1$ it follows that $-3x \le 1$ and $x \ge -\frac{1}{3}$, so with the condition $x < 1$ we get $-\frac{1}{3} \le x < 1$.
8. d) The solution is the union of the two parts, $\left[-\frac{1}{3}, 5\right]$. Test of the endpoints: $f(5) = 4 = 5 - 1$ and $f\left(-\frac{1}{3}\right) = -\frac{4}{3} = -\frac{1}{3} - 1$.
9. Answer: vertex $(1, -4)$; zeros $-1$ and $3$, $f(0) = -2$, $Z_f = [-4, \infty)$; $g(x) = 2|2x - 1| - 4$ with the vertex $\left(\frac{1}{2}, -4\right)$ and the zeros $-\frac{1}{2}$, $\frac{3}{2}$; the inequality holds for $x \in \left[-\frac{1}{3}, 5\right]$.

**Točkovanje:** a) 1 mark for describing the transformations, 1 mark for the vertex $(1, -4)$; b) 1 mark for the zeros $-1$ and $3$, 1 mark for $f(0) = -2$, 1 mark for $Z_f = [-4, \infty)$; c) 1 mark for the rule and the vertex $\left(\frac{1}{2}, -4\right)$, 1 mark for the zeros $-\frac{1}{2}$ and $\frac{3}{2}$; d) 1 mark for the case $x \ge 1$ ($1 \le x \le 5$), 1 mark for the case $x < 1$ ($-\frac{1}{3} \le x < 1$), 1 mark for the solution $\left[-\frac{1}{3}, 5\right]$ (a solution with the graphs of $f$ and $y = x - 1$ and their calculated intersections is equally valid).

### Oral question 1

:::premisli
How does the graph of the function $f$ move under the transformations $f(x) + q$ and $f(x - p)$, where $p$ and $q$ are positive numbers? Explain why the graph moves to the right for $f(x - p)$.
---
For $f(x) + q$ every value increases by $q$, the point $(x, y)$ goes to $(x, y + q)$ and the graph moves $q$ units up. For the input $x$ the function $g(x) = f(x - p)$ calculates the same value as $f$ calculates at $x - p$. So the value that $f$ has at some x-coordinate, $g$ has only $p$ units further to the right, the point $(x, y)$ goes to $(x + p, y)$ and the graph moves $p$ units to the right. For $(x - 2)^2$, for example, the vertex is at $x = 2$, where the brackets equal $0$.
:::

### Oral question 2

:::premisli
How does the graph of the function $f$ change under the transformations $-f(x)$ and $f(-x)$? Give an example of a function whose graph does not change when reflected in the $y$-axis.
---
For $-f(x)$ every value changes sign, the point $(x, y)$ goes to $(x, -y)$ and the graph is reflected in the $x$-axis. For $f(-x)$ the sign of the input changes, the point $(x, y)$ goes to $(-x, y)$ and the graph is reflected in the $y$-axis. The graph of an even function, for example $x^2$ or $|x|$, does not change when reflected in the $y$-axis, because $f(-x) = f(x)$ holds.
:::

### Oral question 3

:::premisli
What do the rules $a \cdot f(x)$ and $f(kx)$, where $a$ and $k$ are positive numbers, do to the graph of the function $f$?
---
For $a \cdot f(x)$ every value is multiplied by $a$ and the point $(x, y)$ goes to $(x, ay)$. When $a > 1$ the graph is stretched in the direction of the $y$-axis, when $0 < a < 1$ it is compressed towards the $x$-axis. For $f(kx)$ the point $(x, y)$ goes to $\left(\frac{x}{k}, y\right)$, so the graph is compressed in the direction of the $x$-axis by the factor $k$. When $k > 1$ the graph is narrower, and when $0 < k < 1$ it is wider.
:::

## Drugače: Korak za korakom s številkami

For $g(x) = 3\sqrt{x + 1} - 2$ follow three points through all the steps.

1. On the graph of $f(x) = \sqrt{x}$ choose easy points: $(0, 0)$, $(1, 1)$, $(4, 2)$.
2. The brackets $x + 1 = x - (-1)$ give $p = -1$: decrease every $x$ by $1$. The points are $(-1, 0)$, $(0, 1)$, $(3, 2)$.
3. The factor $3$ multiplies the values: $(-1, 0)$, $(0, 3)$, $(3, 6)$.
4. Finally, subtract $2$ from the values: $(-1, -2)$, $(0, 1)$, $(3, 4)$.
5. Test at $x = 3$: $g(3) = 3\sqrt{4} - 2 = 6 - 2 = 4$. It agrees.
6. The graph starts at $(-1, -2)$, which is the translated starting point of the root.

Now a reflection, $g(x) = \sqrt{-x} + 1$. The minus at the input reverses the sign of every $x$: $(0, 0)$, $(1, 1)$, $(4, 2)$ become $(0, 0)$, $(-1, 1)$, $(-4, 2)$. Adding $1$ raises them to $(0, 1)$, $(-1, 2)$, $(-4, 3)$. Test: $g(-4) = \sqrt{4} + 1 = 3$. The domain is reflected too: instead of $x \ge 0$ it is now $x \le 0$.

## Drugače: Kot zgodba

The parabola $x^2$ is a piece of scenery on a stage that three stagehands move around without building it again. The first pushes it $p$ to the right. What used to stand at $0$ now stands at $p$, so the brackets must equal $0$ at $x = p$: he writes $x - p$. The second stretches it upwards with ropes so that it is twice as tall: he writes $2$ in front of everything. If he turns it upside down, he adds a minus too. The third raises the stage floor by $q$ with a lift and adds $+\,q$ at the end.

When you look at the finished rule $2(x - p)^2 + q$, you can read the whole story from it: who pushed the scenery, who stretched it and who raised it.

## Preveri se

? Put the parabolas in order from the narrowest to the widest.
1. $(2x)^2$
2. $3x^2$
3. $x^2 + 5$
4. $\frac{1}{2}x^2$
> Only the factor determines the width: $(2x)^2 = 4x^2$ is the narrowest, followed by $3x^2$. Adding $5$ only raises the parabola, so $x^2 + 5$ is as wide as $x^2$. The factor $\frac{1}{2}$ makes it wider.

? (no calculator) The point $(4, 2)$ lies on the graph of $f(x) = \sqrt{x}$. We transform the graph into $g(x) = -2\sqrt{x - 1} + 3$. Enter the $y$-coordinate of the point that $(4, 2)$ goes to.
= -1 | 0
~ 7 | You left out the minus in front of $2$. A negative factor also reflects the value in the $x$-axis.
~ -10 | You first added $3$ and only then multiplied by $-2$. The stretch comes before the translation $q$.
~ -0.46 | This is $g(4)$. The point also moves horizontally, to $x = 5$.
> The point $(x, y)$ goes to $(x + p,\ ay + q)$: $x = 4 + 1 = 5$ and $y = -2 \cdot 2 + 3 = -1$. The new point is $(5, -1)$.

? Why does the graph of $g(x) = f(x - 3)$ lie $3$ units to the right of the graph of $f$?
- Because $3$ is subtracted from the value of the function.
~ Subtracting from the value would be $f(x) - 3$ and would move the graph down.
- Because every minus reflects the graph in the $y$-axis.
~ Only a minus in front of the whole $x$ reflects, as in $f(-x)$. Here a number is subtracted from $x$.
+ Because at $x$ $g$ has the value that $f$ has at $x - 3$, that is, $3$ units further to the left.
- Because $3$ is subtracted from the $x$-coordinate of every point of the graph.
~ Then the graph would move to the left. $3$ is added to the $x$-coordinate: $(x, y)$ goes to $(x + 3, y)$.
> Every value of the graph of $f$ appears for $g$ $3$ units further to the right, so the whole graph is translated to the right.

? The picture shows the graph of $g(x) = a|x - p| + q$. Read the factor $a$ from the graph.
:::risba graf
opis: A graph in the shape of an upside-down letter V on a grid with a step of 1; the vertex is marked with a point without coordinates. The position of the vertex and the steepness of the arms must be read from the grid.
x: -3 .. 5
y: -4 .. 4
enako: da
f: -2*abs(x - 1) + 3 | modra
točka: 1; 3 | | | modra
podnapis: Graph of g; the grid has a step of 1
:::
= -2 | 0
~ 2 | You read the steepness correctly, but the graph is upside down. Reflection in the $x$-axis means a negative $a$.
~ -0.5 | You swapped the directions: for $1$ to the right of the vertex the graph falls by $2$, not by $0.5$.
~ 3 | This is $q$, the height of the vertex. The factor $a$ tells you how steep the arms are.
~ 1 | This is $p$, the position of the vertex on the $x$-axis.
> The vertex is at $(1, 3)$. One step to the right of the vertex the graph is $2$ lower, while for $|x|$ it would be $1$ higher: $a = -2$ and $g(x) = -2|x - 1| + 3$.

? Žan draws the graph of $g(x) = -|x - 2| + 3$ from the graph of $|x|$ in three steps. Which step is wrong?
- Step 1: “Because of $x - 2$ I translate the graph $2$ to the right, the tip is at $(2, 0)$.”
~ The minus in the brackets is indeed misleading, but the step is correct: the brackets equal $0$ at $x = 2$, so the tip is there.
+ Step 2: “Because of the minus in front I reflect the graph in the $y$-axis.”
- Step 3: “Because of $+\,3$ I raise the graph by $3$, the vertex is at $(2, 3)$.”
~ Adding outside does indeed raise the graph. Test: $g(2) = -0 + 3 = 3$, the vertex is at $(2, 3)$.
> A minus outside changes the sign of the values, so it reflects in the $x$-axis: the “V” turns upside down. A minus at the input, $f(-x)$, would reflect in the $y$-axis.

? The graph of $T(t)$ shows how the air in a classroom warms up when the caretaker turns on the heating at time $t = 0$ (we measure $t$ in minutes). Tomorrow he will turn it on $5$ minutes later, and everything else will be the same. We still count the time $t$ from the moment he turned it on today. Which rule describes tomorrow's temperature for $t \ge 5$?
+ $T(t - 5)$
- $T(t + 5)$
~ A plus in the brackets translates the graph to the left, so the warming would start earlier.
- $T(t) - 5$
~ This would mean air that is $5$ degrees colder all the time, not a delay in time.
> Tomorrow at time $t$ the air has the temperature it had today at $t - 5$. The graph moves $5$ minutes to the right.

:::simboli
f | basic function | |
g | transformed function | g(x) = a \cdot f(x - p) + q |
x | independent variable | |
y | value of the function (y-coordinate of a point on the graph) | |
a | stretch factor in the direction of the $y$-axis | | | when $a < 0$ also a reflection in the $x$-axis
p | horizontal translation | | | $p > 0$ to the right
q | vertical translation | | | $q > 0$ up
m | blood sugar on an ordinary day | m(t) = -2(t - 1)^2 + 7 | mmol/L
t | time | | | in Example 3 in hours from 7:00, in the quiz in minutes
T | air temperature in the classroom | | ^\circ\mathrm{C}
Z_g | range of the function $g$ | |
b | factor in the simulation | | | when $p = 0$, $b = -1$ gives the graph of $f(-x)$
s | sensor reading on Saturday | s(t) = m(t - p) + q | mmol/L
k | compression factor in the direction of the $x$-axis | | | $k > 0$
n | blood sugar after lunch in the model | n(t) = m\left(\frac{t}{2}\right) | mmol/L
:::

<<RACUN
vrednost: (4-3)^2+1 | 2
vrednost: (5-3)^2+1 | 5
resi: -2*abs(x)+4=0 | x | -2, 2
enako: -2*((t-2)-1)^2+7+0.5 | -2*(t-3)^2+7.5
resi: -2*(t-3)^2+7.5=7 | t | 2.5, 3.5
vrednost: -2*(2/2-1)^2+7 | 7
vrednost: 132/18.016 | 7.3
resi: 5=4*a-3 | a | 2
vrednost: 2*(0+2)^2-3 | 5
vrednost: 3*sqrt(3+1)-2 | 4
enako: (2*x)^2 | 4*x^2
vrednost: -2*2+3 | -1
vrednost: -2*sqrt(4-1)+3 | -0.46
vrednost: -2*abs(2-1)+3 | 1
vrednost: -sqrt(-4+4)+3 | 3
vrednost: -sqrt(5+4)+3 | 0
resi: 1/2*(x-4)^2-2=0 | x | 2, 6
vrednost: 1/2*(0-4)^2-2 | 6
enako: 1/2*(-x-4)^2-2 | 1/2*(x+4)^2-2
resi: 2*abs(x-1)-4=0 | x | -1, 3
vrednost: 2*abs(0-1)-4 | -2
resi: 2*abs(2*x-1)-4=0 | x | -1/2, 3/2
vrednost: 2*abs(2*(3/2)-1)-4 | 0
neenacba: 2*x-6<=x-1 | x | (-oo, 5]
neenacba: -2*x-2<=x-1 | x | [-1/3, oo)
vrednost: 2*abs(-1/3-1)-4 | -4/3
resi: 2*abs(x-1)-4=x-1 | x | -1/3, 5
neenacba: 2*abs(x-1)-4<=x-1 | x | [-1/3, 5]
>>
