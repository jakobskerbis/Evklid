---
izvirnik: 3cb8acc42d98
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

For a school project Nika is programming a simple synthesiser. She knows that the concert pitch a¹ has a frequency of $440\,\mathrm{Hz}$, and the note a², one **octave** higher, $880\,\mathrm{Hz}$. Between them she must place another $11$ keys, so that from a¹ to a² there are $12$ equal steps. Musicians call such a step a **semitone**.

First idea: divide the difference $880 - 440 = 440\,\mathrm{Hz}$ into $12$ equal parts, so each step adds about $36.67\,\mathrm{Hz}$. When she plays the scale, it sounds out of tune: the lower steps are too large, the upper ones too small. The ear does not hear equal *differences* of frequency but equal *ratios*. Every semitone must **multiply** the frequency by the same factor.

Which function has this property, and what does its graph look like? It is the **exponential function**.

## Razlaga

**1. One example from start to finish.** We first tune Nika's synthesiser in octaves. Every octave up doubles the frequency, every octave down halves it. Let $x$ be the number of octaves the note is above a¹ (below a¹, $x$ is negative). The frequency is then $440 \cdot 2^x$ hertz:

| $x$ | $2^x$ | Hz |
|---|---|---|
| $-2$ | $\frac{1}{4}$ | $110$ |
| $-1$ | $\frac{1}{2}$ | $220$ |
| $0$ | $1$ | $440$ |
| $\frac{1}{2}$ | $\sqrt{2} \approx 1.4142$ | $\approx 622.25$ |
| $1$ | $2$ | $880$ |
| $2$ | $4$ | $1760$ |

So the note in the middle of the octave, $6$ semitones above a¹, has $440 \cdot \sqrt{2} \approx 622.25\,\mathrm{Hz}$ and not $660\,\mathrm{Hz}$, as Nika's first idea would give. One semitone is $\frac{1}{12}$ of an octave, so every semitone multiplies the frequency by $2^{\frac{1}{12}} \approx 1.0595$.

:::risba graf
opis: The frequency of a note in hertz against the number of semitones n above the note a¹, for n from 0 to 12. The dashed straight line is Nika's first idea with equal differences, the solid curved line is the correct tuning, 440 times 2 to the power n twelfths. Both start at the point (0, 440) and end at the point (12, 880). At n = 6 the straight line is at 660 Hz and the curve is lower, at about 622 Hz; the vertical dashed line segment between them shows the difference of 38 Hz.
x: 0 .. 12 | 2 | n (semitones)
y: 350 .. 900 | 100 | Hz
f: 440 + 440*x/12 | siva črtkano | 0 .. 12
f: 440*2^(x/12) | modra debelo | 0 .. 12
črta: 6; 622,25 -> 6; 660 | oranžna črtkano
točka: 6; 660 | 660 | nad levo | siva
točka: 6; 622,25 | 622 | pod desno | modra
napis: 9,2; 545 | at n = 6: difference 38 Hz | sredina | oranžna
točka: 0; 440 | a¹ | pod desno
točka: 12; 880 | a² | nad
podnapis: Dashed straight line: equal differences (660 Hz at n = 6). Solid curve: equal ratios (622 Hz). The y-axis starts at 350 Hz.
:::

The lines agree only at the ends, at a¹ and a²; in between the curve lies below the straight line. In the middle of the octave Nika's idea gives $660\,\mathrm{Hz}$, which is almost exactly the note e² ($659.26\,\mathrm{Hz}$), $7$ semitones above a¹. She missed by a whole semitone, and that is why the scale sounded out of tune.

:::premisli
Nika would like a note $10$ octaves below a¹. Will its frequency be negative, equal to $0$ or positive? Predict before you look.
---
Positive: $440 \cdot 2^{-10} = \dfrac{440}{1024} \approx 0.43\,\mathrm{Hz}$. Each octave down only halves the frequency, and half of a positive number is still positive. So we never reach $0$.
:::

**2. From the example to the general case.** The factor $440$ only stretches the graph in the direction of the $y$-axis, which you know from transformations of graphs. The essence is in the part $2^x$: the variable is in the **exponent**, while the base $2$ is constant. In $x^2$ it is exactly the other way round.

**3. Definition.** An exponential function is a function with the rule

$$f(x) = a^x, \qquad a > 0,\ a \ne 1.$$

The number $a$ is the **base**. We need the condition $a > 0$ because powers with a negative base cannot be defined for all rational exponents. Already $(-2)^{\frac{1}{2}} = \sqrt{-2}$ is not a real number, so the graph would have holes. For $a = 1$ the function would be constant, $1^x = 1$, so we exclude this base too. The domain is the whole of $\mathbb{R}$, including irrational exponents: the section “More precisely” explains what $2^{\sqrt{2}}$ means.

**4. Table of values.** Let us calculate some values of the functions $f(x) = 2^x$ and $g(x) = \left(\dfrac{1}{2}\right)^x$:

| $x$ | $2^x$ | $\left(\frac{1}{2}\right)^x$ |
|---|---|---|
| $-3$ | $\frac{1}{8}$ | $8$ |
| $-2$ | $\frac{1}{4}$ | $4$ |
| $-1$ | $\frac{1}{2}$ | $2$ |
| $0$ | $1$ | $1$ |
| $1$ | $2$ | $\frac{1}{2}$ |
| $2$ | $4$ | $\frac{1}{4}$ |
| $3$ | $8$ | $\frac{1}{8}$ |

:::risba graf
opis: The graphs of the functions y = 2ˣ (solid line) and y = (1/2)ˣ (dashed line) for x from −3 to 3. The graph of 2ˣ rises through the points (−1, ½), (0, 1), (1, 2) and (3, 8). The graph of (1/2)ˣ falls through the points (−3, 8), (−1, 2) and (0, 1). The graphs cross at the point (0, 1) and are mirror images of each other in the y-axis. Both approach the x-axis but do not reach it.
x: -3 .. 3 | 1 | x
y: 0 .. 8 | 1 | y
f: 2^x | modra debelo
f: 0.5^x | oranžna črtkano
točka: 0; 1
točka: 1; 2 | (1, 2) | desno | modra
točka: 3; 8 | (3, 8) | levo | modra
točka: -1; 2 | (−1, 2) | levo | oranžna
točka: -3; 8 | (−3, 8) | desno | oranžna
napis: 2; 6,5 | 2ˣ | sredina | modra
napis: -1,8; 6,5 | (1/2)ˣ | sredina | oranžna
podnapis: Solid line: y = 2ˣ. Dashed line: y = (1/2)ˣ. They cross at the point (0, 1).
:::

When $x$ increases by $1$, $2^x$ **doubles** and $\left(\frac{1}{2}\right)^x$ **halves**. The values are always positive, even for negative $x$: $2^{-3} = \dfrac{1}{8}$.

**5. Properties of the function $f(x) = a^x$.**

For every base the domain is $\mathbb{R}$, the range is $(0, \infty)$ and the intersection with the $y$-axis is the point $(0, 1)$. There are no zeros. The function is bounded below (by $0$), not above, and it is strictly monotonic. The $x$-axis ($y = 0$) is an asymptote. The base decides only the following:

| | $a > 1$ | $0 < a < 1$ |
|---|---|---|
| graph | increases | decreases |
| $x > 0$ | $a^x > 1$ | $0 < a^x < 1$ |
| asymptote | on the left | on the right |

Every graph passes through $(0, 1)$ and $(1, a)$, because $a^0 = 1$ and $a^1 = a$. The $x$-axis is a **horizontal asymptote**: the graph gets arbitrarily close to it but does not reach it. All positive values are attained: with octaves up the frequency exceeds every bound, with octaves down it falls below every positive bound, and in between the graph has no holes. Because the function is strictly monotonic, it is **injective**: it attains each value at only one $x$ (a horizontal line crosses the graph at most once).

The essential property follows from the rule for multiplying powers: $a^{x+1} = a^x \cdot a$. A step of $1$ to the right always **multiplies** the value by $a$, whereas for a linear function $k$ is added. Compare the values at $x = 0, 1, 2, 3$: $2^x$ gives $1, 2, 4, 8$ (times $2$ each time), while $2x + 1$ gives $1, 3, 5, 7$ (plus $2$ each time). So equal steps in $x$ give equal ratios, not equal differences, just as Nika heard with the semitones.

**6. The effect of the base.** For $a > 1$ the graph is steeper for $x > 0$ the larger the base: from $x = 1$ to $x = 2$, $2^x$ grows by $2$, $3^x$ by $6$ and $4^x$ by $12$.

:::premisli
Which graph is higher at $x = -1$: the graph of $y = 2^x$ or the graph of $y = 3^x$? Why?
---
$y = 2^x$ is higher, because $2^{-1} = \frac{1}{2}$ is greater than $3^{-1} = \frac{1}{3}$. A negative exponent means division, and a larger base divides by a larger number. So to the left of the $y$-axis the graph with the larger base is lower and hugs the $x$-axis more closely.
:::

For $0 < a < 1$ the mirror image holds: for $x < 0$ the graph is steeper the closer the base is to $0$.

:::risba graf
opis: The graph of the function y = aˣ for x from −3 to 3. In the app the base a changes with a slider from 0.2 to 4; the chosen value is a = {a}. The graph passes through the points (0, 1) and (1, {a}). Dashed steps: the first goes from the point (0, 1) by 1 to the right and then vertically to the graph, to the height {a}; the second from the point (−1, {1/a}) by 1 to the right and then vertically to the point (0, 1).
x: -3 .. 3 | 1 | x
y: 0 .. 8 | 1 | y
drsnik: a | 0,2 .. 4 | 0,1 | 2 | base a
f: a^x | modra debelo
črta: -1; 1/a -> 0; 1/a -> 0; 1 | oranžna črtkano
črta: 0; 1 -> 1; 1 -> 1; a | oranžna črtkano
točka: -1; 1/a | | | oranžna
točka: 0; 1
točka: 1; a | | | oranžna
napis: 0,7; 7,3 | a = {a}
podnapis: y = aˣ for a = {a}; the graph passes through (0, 1) and (1, {a})
:::

The picture shows the graph for $a = 2$: the step from $(0, 1)$ by $1$ to the right leads to the height $a$, and the step from $\left(-1, \frac{1}{a}\right)$ to the height $1$. In both, the right end is $a$ times as high as the left: each step to the right multiplies the value by $a$. Predict what happens to the left half of the graph when $a$ falls below $1$. Then, in the app, slowly move the slider from $4$ towards $0.2$. The point $(0, 1)$ stays still for every base. At $a = 1$ the graph flattens into the line $y = 1$, which is why we do not count this base; the steps then flatten into a horizontal line. Below $1$ they turn downwards and the graph falls; at $a = 0.5$ it is exactly the mirror image of the graph at $a = 2$.

**7. Reflection.** Because $\left(\dfrac{1}{a}\right)^x = a^{-x}$, the graph of the function $y = \left(\dfrac{1}{a}\right)^x$ is the mirror image of the graph of $y = a^x$ in the $y$-axis. An example from point 4: the value of $2^x$ at $x = 3$ is equal to the value of $\left(\frac{1}{2}\right)^x$ at $x = -3$.

**8. The number $e$.** In science we most often use the base $e \approx 2.718$, **Euler's number**: we use it to describe continuous growth and decay (interest, radioactive decay), and you will meet it again with the natural logarithm. The function $f(x) = e^x$ is called the **natural exponential function**. Because $2 < e < 3$, its graph lies between the graphs of $2^x$ and $3^x$. Where does $e$ come from? Imagine a bank that pays $100\,\%$ interest a year on €$1$ and adds the interest $n$ times, $\frac{100}{n}\,\%$ each time. After a year we have $\left(1 + \frac{1}{n}\right)^n$ euros: for $n = 1, 2, 12, 365$ we get $2,\ 2.25,\ 2.613,\ 2.7146$. As $n$ increases, the values approach the number $e = 2.71828\ldots$.

**9. Shifts of the graph.** From the graph of $y = a^x$ we get the graphs of related functions:

- $y = a^x + q$: we shift the graph by $q$ in the direction of the $y$-axis; the asymptote becomes $y = q$, the range $(q, \infty)$.
- $y = a^{x - p}$: we shift the graph by $p$ in the direction of the $x$-axis (to the right for $p > 0$); the asymptote stays $y = 0$.
- $y = -a^x$: we reflect the graph in the $x$-axis; the range becomes $(-\infty, 0)$.
- $y = c \cdot a^x$, $c > 0$: we stretch the graph in the direction of the $y$-axis; it crosses the $y$-axis at $(0, c)$, and the asymptote stays $y = 0$.

:::risba graf
opis: The graph of the function y = 2 to the power (x − p), plus q, with the basic graph y = 2ˣ next to it as a dashed curve. In the app the shifts p and q change with sliders from −3 to 3; the chosen values are p = {p} and q = {q}. The labelled horizontal dashed line is the asymptote y = {q}. The point (0, 1) of the basic graph moves to the point ({p}, {1+q}).
x: -5 .. 5 | 1 | x
y: -4 .. 8 | 1 | y
drsnik: p | -3 .. 3 | 1 | 2 | shift p in the direction of the x-axis
drsnik: q | -3 .. 3 | 1 | -2 | shift q in the direction of the y-axis
f: 2^x | siva črtkano
f: 2^(x-p) + q | modra debelo
črta: -5; q -> 5; q | oranžna črtkano
napis: 4; q-0,5 | y = {q} | sredina | oranžna
točka: 0; 1 | | | siva
točka: p; 1+q | | | modra
napis: -3; 7,4 | point ({p}, {1+q}) | sredina | modra
podnapis: p = {p}, q = {q}: the point (0, 1) moves to ({p}, {1+q}), the labelled horizontal dashed line is the asymptote y = {q}. Dashed curve: y = 2ˣ, solid: the shifted graph.
:::

The picture shows $y = 2^{x-2} - 2$: the point $(0, 1)$ of the basic graph moves to $(2, -1)$, and the asymptote from the $x$-axis to the line $y = -2$. Because the asymptote is now below the $x$-axis, the graph crosses the $x$-axis: the zero is at $x = 3$, since $2^{1} - 2 = 0$. In the app first move only $p$: the graph slides left and right, the asymptote stays still. Then only $q$: the asymptote moves together with the graph. For $q \ge 0$ the zero disappears, because the whole graph is above the $x$-axis.

In the simulation below (“Exponential function”) with a = 2, move the slider q to $-2$. Watch the horizontal asymptote move to $y = -2$ and the point $(0, 1)$ to $(0, -1)$. Predict where this point moves if you also set p = 1, and check.

**10. Comparing powers.** Because for $a > 1$ the function is strictly increasing, from $x_1 < x_2$ it follows that $a^{x_1} < a^{x_2}$. For $0 < a < 1$ it is strictly decreasing, so from $x_1 < x_2$ it follows that $a^{x_1} > a^{x_2}$. In this way we compare powers with the same base without calculating.

**11. Power or exponential growth.** Compare the power function $x^2$ and the exponential $2^x$ at $x = 1, 2, 3, 4, 5, 10$: $\;1 < 2,\; 4 = 4,\; 9 > 8,\; 16 = 16,\; 25 < 32,\; 100 < 1024$. For $x > 0$ the graphs cross at $(2, 4)$ and $(4, 16)$, and for $x > 4$, $2^x$ is larger. Reason: a step of $1$ always doubles the value of $2^x$, but multiplies the value of $x^2$ only by $\left(\frac{x+1}{x}\right)^2$, which for large $x$ is close to $1$. In general: for $a > 1$ the function $a^x$ sooner or later exceeds every power $x^n$, sometimes only late: $1.1^x$ overtakes $x^{10}$ at $x \approx 685$.

## Rešeni primeri

### Example 1 (easier)

For the function $f(x) = 3^x$ calculate $f(-2)$, $f(0)$, $f\!\left(\dfrac{1}{2}\right)$ and $f(2)$. Is the function increasing or decreasing? Where does it cross the $y$-axis? By how much and by what factor does the value change from $x = 0$ to $x = 2$?

**Podatki:** $f(x) = 3^x$, base $a = 3$, values $x = -2$, $x = 0$, $x = \dfrac{1}{2}$, $x = 2$
**Iščemo:** values of the function, monotonicity, intersection with the $y$-axis, and the difference and factor from $x = 0$ to $x = 2$

:::formula
$a^{-n} = \dfrac{1}{a^n}$, $\;a^0 = 1$, $\;a^{\frac{1}{2}} = \sqrt{a}$; for $a > 1$, $a^x$ is increasing.
:::

**Rešitev:**

1. $f(-2) = 3^{-2} = \dfrac{1}{3^2} = \dfrac{1}{9}$.
2. $f(0) = 3^0 = 1$.
3. $f\!\left(\dfrac{1}{2}\right) = 3^{\frac{1}{2}} = \sqrt{3} \approx 1.73$.
4. $f(2) = 3^2 = 9$.
5. The base $a = 3$ is greater than $1$, so the function is strictly increasing, as the values also show: $\dfrac{1}{9} < 1 < 1.73 < 9$.
6. From $x = 0$ to $x = 2$ the value grows by $9 - 1 = 8$, that is, to $9$ times its size. Every step of $2$ gives the factor $9 = 3^2$ (also from $\frac{1}{9}$ to $1$), but not the difference $8$.
7. Answer: the values are $\dfrac{1}{9}$, $1$, $\sqrt{3} \approx 1.73$ and $9$. The function increases and crosses the $y$-axis at $(0, 1)$. From $x = 0$ to $x = 2$ it grows by $8$, that is, $9$ times.

### Example 2 (medium)

Without a calculator, find out which number is larger: a) $2^{0.7}$ or $2^{0.4}$; b) $0.3^{-1.2}$ or $0.3^{-0.8}$; c) $\left(\dfrac{1}{2}\right)^{-0.3}$ or $2^{0.2}$.

**Podatki:** pairs of numbers $2^{0.7}$ and $2^{0.4}$; $0.3^{-1.2}$ and $0.3^{-0.8}$; $\left(\frac{1}{2}\right)^{-0.3}$ and $2^{0.2}$
**Iščemo:** the larger number in each pair

:::formula
For $a > 1$: $x_1 < x_2 \Rightarrow a^{x_1} < a^{x_2}$. For $0 < a < 1$: $x_1 < x_2 \Rightarrow a^{x_1} > a^{x_2}$. We have $\left(\dfrac{1}{a}\right)^x = a^{-x}$.
:::

**Rešitev:**

1. a) The base $2 > 1$, so the function $2^x$ increases. Because $0.4 < 0.7$, we have $2^{0.4} < 2^{0.7}$.
2. b) The base $0.3$ is between $0$ and $1$, so the function $0.3^x$ decreases. Because $-1.2 < -0.8$, we have $0.3^{-1.2} > 0.3^{-0.8}$.
3. c) The bases are different, so we first write the first number with base $2$: $\left(\frac{1}{2}\right)^{-0.3} = 2^{0.3}$. The function $2^x$ increases and $0.2 < 0.3$, so $2^{0.2} < 2^{0.3}$.
4. Check (with a calculator, only as a control): $2^{0.7} \approx 1.62 > 2^{0.4} \approx 1.32$; $0.3^{-1.2} \approx 4.24 > 0.3^{-0.8} \approx 2.62$; $2^{0.3} \approx 1.23 > 2^{0.2} \approx 1.15$.
5. Answer: the larger numbers are $2^{0.7}$, $0.3^{-1.2}$ and $\left(\frac{1}{2}\right)^{-0.3}$.

### Example 3 (harder): frets on a guitar

The string of a classical guitar is $650\,\mathrm{mm}$ long. The frequency of a string is inversely proportional to the length of the part that vibrates: a semitone higher means the frequency times $2^{\frac{1}{12}}$, and so the length times $2^{-\frac{1}{12}}$. When you press the string at the $n$th fret, only a part of length $L(n) = 650 \cdot 2^{-\frac{n}{12}}$ (in mm) still vibrates, and the note is $n$ semitones higher. a) Does $L$ increase or decrease, and by what factor does it change from fret to fret? b) How far from the nut (the upper end of the string at the head of the guitar) is the $5$th fret? c) At which fret does exactly half of the string vibrate? d) Why do the frets get closer and closer together towards the body of the guitar?

**Podatki:** $L(n) = 650 \cdot 2^{-\frac{n}{12}}$ (in mm); whole string $L(0) = 650\,\mathrm{mm}$; fret $n = 5$; half of the string $325\,\mathrm{mm}$
**Iščemo:** a) monotonicity and factor, b) the distance $650 - L(5)$, c) the $n$ for which $L(n) = 325\,\mathrm{mm}$, d) an explanation of the spacing between the frets

:::formula
$2^{-\frac{n}{12}} = \left(2^{-\frac{1}{12}}\right)^n$ (power of a power); $2^{-1} = \dfrac{1}{2}$.
:::

**Rešitev:**

1. a) We write the rule with a single base: $2^{-\frac{n}{12}} = \left(2^{-\frac{1}{12}}\right)^n$; the base is $2^{-\frac{1}{12}} \approx 0.9439$.
2. The base is between $0$ and $1$, so $L$ is strictly decreasing. Each fret **multiplies** the vibrating part by $0.9439$, so it shortens it by about $5.6\,\%$.
3. b) $L(5) = 650 \cdot 2^{-\frac{5}{12}}$. With a calculator: $650 \cdot 0.74915 \approx 486.95$, so $486.95\,\mathrm{mm}$ of the string still vibrates.
4. The distance of the fret from the nut is the remainder: $650 - 486.95 = 163.05\,\mathrm{mm}$.
5. c) The question is reversed: we know the value and look for $n$. Because $325 = 650 \cdot \dfrac{1}{2} = 650 \cdot 2^{-1}$, the exponent $-\dfrac{n}{12}$ must equal $-1$, so $n = 12$. Because $L$ is strictly decreasing, there is no other such $n$.
6. d) Each gap is about $5.6\,\%$ of the length that still vibrates. This length decreases, so the gaps decrease too: the first measures $650 - 613.52 = 36.48\,\mathrm{mm}$, but the gap between the $11$th and $12$th frets measures only $344.33 - 325 = 19.33\,\mathrm{mm}$.
7. Answer: $L$ decreases; from fret to fret it is multiplied by $2^{-\frac{1}{12}} \approx 0.9439$. The fifth fret is about $163\,\mathrm{mm}$ from the nut, and half of the string vibrates at the $12$th fret. The gaps get smaller because the length that still vibrates gets shorter.

### Example 4: your turn

The function $g(x) = 2^{x+1} - 4$ is given. Determine its domain, range, asymptote and intersection with the $y$-axis. Show that $x = 1$ is its zero, and explain why it has no other zero. For which $x$ is the function negative?

**Podatki:** $g(x) = 2^{x+1} - 4$, base $a = 2$, candidate for a zero $x = 1$
**Iščemo:** $D_g$, $Z_g$, asymptote, intersection with the $y$-axis, zeros and where $g(x) < 0$

:::formula
The graph of $y = a^{x-p} + q$: the graph of $y = a^x$ shifted by $p$ along the $x$-axis and by $q$ along the $y$-axis; asymptote $y = q$, range $(q, \infty)$.
:::

**Rešitev:**

1. The form $2^{x+1} = 2^{x-(-1)}$ means a shift of the graph of $y = 2^x$ by $1$ to the **left**, and the term $-4$ a shift by $4$ **down**.
2. $D_g = \mathbb{R}$, because we can calculate the power $2^{x+1}$ for every $x$.
3. Because $2^{x+1} > 0$, we have $g(x) > -4$. So $Z_g = (-4, \infty)$, and the asymptote is $y = -4$.
4. Intersection with the $y$-axis: $g(0) = 2^1 - 4 = -2$, so the point $(0, -2)$.
5. Your turn: calculate $g(1)$ and explain why there is no other zero. Then find out for which $x$ we have $g(x) < 0$.

:::premisli
Is $x = 1$ a zero of the function $g$, and where is $g$ negative?
---
$g(1) = 2^2 - 4 = 0$, so $x = 1$ is a zero. The base $2 > 1$, so $g$ is strictly increasing and attains the value $0$ only once: there is no other zero. To the left of the zero the values are smaller, $g(-1) = 2^0 - 4 = -3 < 0$, to the right larger, $g(2) = 2^3 - 4 = 4 > 0$. Answer: the only zero is $x = 1$, and $g(x) < 0$ for $x \in (-\infty, 1)$.
:::

First draw the graph yourself, and only then compare it with the picture.

:::risba graf
opis: The graph of the function g(x) = 2 to the power (x + 1), minus 4, for x from −5 to 3. The horizontal dashed line is the asymptote y = −4; on the left the graph approaches it from above. The graph rises, crosses the y-axis at the point (0, −2) and the x-axis at the point (1, 0). To the left of x = 1 it is below the x-axis, to the right above it.
x: -5 .. 3 | 1 | x
y: -6 .. 5 | 1 | y
f: 2^(x+1) - 4 | modra debelo
črta: -5; -4 -> 3; -4 | oranžna črtkano
napis: -3; -4,5 | asymptote y = −4 | sredina | oranžna
točka: 0; -2 | (0, −2) | desno
točka: 1; 0 | (1, 0) | pod desno
:::

## Pogoste napake

- **Confusing $2^x$ with $x^2$ or with uniform growth.** At $x = 3$ we have $2^3 = 8$ and $3^2 = 9$, but at $x = 10$ we have $2^{10} = 1024$ and $10^2 = 100$. The variable is in the exponent, not in the base. Nika's first idea is a mistake of this kind too: a step of $1$ in $x$ **multiplies** the value by $a$; it does not add a constant number.
- **A negative exponent gives a negative value.** $2^{-3} = -8$ is not true. A negative exponent means the reciprocal: $2^{-3} = \dfrac{1}{8}$. The values of $a^x$ are **always positive**, so the graph does not cross the $x$-axis.
- **Direction of the shift.** The graph of $y = 2^{x-3}$ is not shifted to the left but by $3$ to the **right**. $2^{x-3}$ has the value $1$ only at $x = 3$.
- **Wrong direction for a base less than $1$.** For $0 < a < 1$ the function decreases, so a larger exponent gives a smaller value: $0.5^3 = 0.125 < 0.5^2 = 0.25$. Only the base decides the direction, not the factor in front of the power: $8 \cdot 0.5^x$ decreases, although $8 > 1$.
- **$-2^x$ is not $(-2)^x$.** The notation $-2^x$ means $-\left(2^x\right)$, a reflection of the graph in the $x$-axis. $(-2)^x$ is not an exponential function, because its base is not positive.

## Povzetek

**Exponential function** ($a > 0$, $a \ne 1$):

$$f(x) = a^x$$

- $D_f = \mathbb{R}$, $Z_f = (0, \infty)$; no zeros.
- The graph passes through $(0, 1)$ and $(1, a)$.
- When $x$ increases by $1$, the value is multiplied by $a$.

The function is **strictly monotonic**:

| $a > 1$ | $0 < a < 1$ |
|:-:|:-:|
| increasing | decreasing |

- The **horizontal asymptote** is the $x$-axis ($y = 0$).
- The graph of $y = \left(\frac{1}{a}\right)^x = a^{-x}$ is the mirror image of the graph of $y = a^x$ in the $y$-axis.
- **Shift**: $y = a^{x - p} + q$ is a shift by $p$ along the $x$-axis and by $q$ along the $y$-axis; the asymptote is $y = q$.
- **Stretch**: $y = c \cdot a^x$, $c > 0$, is a stretch in the direction of the $y$-axis; the graph passes through $(0, c)$.
- **Natural exponential function**: $e^x$, $e \approx 2.718$.

## Ponovitev

**Formule**
- $f(x) = a^x$, $a > 0$, $a \ne 1$; $D_f = \mathbb{R}$, $Z_f = (0, \infty)$ (learn by heart)
- $a > 1$ increases, $0 < a < 1$ decreases (learn by heart)
- $a^{-x} = \left(\frac{1}{a}\right)^x$, $a^{-3} = \dfrac{1}{a^3}$ (learn by heart)
- $y = a^{x - p} + q$: asymptote $y = q$ (learn by heart)
- $y = c \cdot a^x$, $c > 0$, passes through $(0, c)$ (learn by heart)

**Postopek**
1. From the base determine whether the function increases or decreases.
2. Draw the basic graph through $(0, 1)$ and $(1, a)$.
3. Shift it by $p$ along the $x$-axis and by $q$ along the $y$-axis.
4. Write down the asymptote $y = q$ and the range $(q, \infty)$.
5. Calculate the intersection with the $y$-axis: substitute $x = 0$.

**Pazi na**
- A negative exponent means the reciprocal, not a negative value: $2^{-3} = \dfrac{1}{8}$.
- $y = 2^{x-3}$ is shifted by $3$ to the right, not to the left.
- Only the base decides the direction, not a positive factor in front of the power: $8 \cdot 0.5^x$ decreases.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

The graph of the function $f(x) = c \cdot a^x$, where $c > 0$, $a > 0$ and $a \ne 1$, passes through the points $A(-1, 12)$ and $B(1, 3)$. Determine $a$ and $c$ and explain whether the function $f$ is increasing or decreasing.

**Rešitev:**

1. From the points we get $c \cdot a^{-1} = 12$ and $c \cdot a = 3$. We divide the second equation by the first: $\dfrac{c \cdot a}{c \cdot a^{-1}} = a^2 = \dfrac{3}{12} = \dfrac{1}{4}$.
2. Because $a > 0$, we have $a = \dfrac{1}{2}$. From $c \cdot \dfrac{1}{2} = 3$ it follows that $c = 6$. Check: $6 \cdot \left(\dfrac{1}{2}\right)^{-1} = 6 \cdot 2 = 12$.
3. The base $a = \dfrac{1}{2}$ lies between $0$ and $1$, and the factor $c = 6$ is positive, so $f$ is strictly decreasing.
4. Answer: $a = \dfrac{1}{2}$, $c = 6$, so $f(x) = 6 \cdot \left(\dfrac{1}{2}\right)^x$; the function is decreasing.

**Točkovanje:** 1 mark for $a = \dfrac{1}{2}$ (with the negative value rejected or with the justification $a > 0$), 1 mark for $c = 6$, 1 mark for stating that it decreases, justified by the base $0 < a < 1$.

### Task 2: shorter structured question, 8 marks, Paper 2 (with a calculator)

A patient takes a tablet, after which there is $400\,\mathrm{mg}$ of the drug in his blood. Every hour the body eliminates $15\,\%$ of the amount of the drug that was in the blood at the beginning of that hour. Let $m(t)$ be the amount of the drug in the blood (in mg) $t$ hours after the tablet is taken.

a) Write the rule of the function $m$. (2 marks)
b) How much of the drug is in the blood $3$ hours after it is taken? Round the result to whole milligrams. (2 marks)
c) After how many whole hours is there less than $200\,\mathrm{mg}$ of the drug in the blood for the first time? Justify your answer. (2 marks)
d) By what percentage does the amount of the drug decrease in two hours? (2 marks)

**Rešitev:**

1. a) In each hour $100\,\% - 15\,\% = 85\,\%$ of the amount remains, so the amount is multiplied by $0.85$ every hour.
2. a) The rule is $m(t) = 400 \cdot 0.85^t$.
3. b) $m(3) = 400 \cdot 0.85^3 = 400 \cdot 0.614125 = 245.65$, rounded $246\,\mathrm{mg}$.
4. c) The base $0.85$ is between $0$ and $1$, so $m$ is strictly decreasing. We calculate successive values: $m(4) = 400 \cdot 0.85^4 \approx 208.80\,\mathrm{mg}$ and $m(5) = 400 \cdot 0.85^5 \approx 177.48\,\mathrm{mg}$.
5. c) Because $m$ decreases, up to the fourth hour the amount is always at least $208.80\,\mathrm{mg}$, and after the fifth hour it is less than $200\,\mathrm{mg}$.
6. d) In two hours the amount is multiplied by $0.85^2 = 0.7225$, so $72.25\,\%$ of the initial amount remains.
7. d) The decrease is $100\,\% - 72.25\,\% = 27.75\,\%$, which is less than $2 \cdot 15\,\% = 30\,\%$, because the second hour takes $15\,\%$ of an already smaller amount.
8. Answer: a) $m(t) = 400 \cdot 0.85^t$; b) about $246\,\mathrm{mg}$; c) after $5$ hours; d) by $27.75\,\%$.

**Točkovanje:** a) 1 mark for the factor $0.85$; 1 mark for the rule $m(t) = 400 \cdot 0.85^t$; b) 1 mark for the calculation $400 \cdot 0.85^3 = 245.65$; 1 mark for the rounded result $246\,\mathrm{mg}$ with the unit; c) 1 mark for $m(4) \approx 208.8\,\mathrm{mg}$ and $m(5) \approx 177.5\,\mathrm{mg}$; 1 mark for the answer $5$ hours with the justification that $m$ decreases; d) 1 mark for the factor $0.85^2 = 0.7225$; 1 mark for $27.75\,\%$.

### Task 3 (Higher Level): structured question, 11 marks, Paper 1 (no calculator)

The functions $f(x) = 2^{x-1} + 1$ and $g(x) = x + 1$ are given.

a) Write down the domain, the range and the equation of the horizontal asymptote of the function $f$. (3 marks)
b) Calculate the intersection of the graph of the function $f$ with the $y$-axis and explain why $f$ has no zeros. (2 marks)
c) In the same coordinate system draw the graphs of the functions $f$ and $g$ for $x$ from $-2$ to $3$. (2 marks)
d) From the graph read off for which $x$ in the interval $[-2, 3]$ we have $f(x) \le g(x)$, and check the x-coordinates of the intersections of the graphs by calculation. (3 marks)
e) The function $h(x) = e^{x-1} + 1$ is also given. Without calculating values, explain why for every $x > 1$ the graph of the function $h$ lies above the graph of the function $f$. (1 mark)

**Rešitev:**

1. a) We get the graph of $f$ from the graph of $y = 2^x$ by a shift of $1$ to the right and $1$ up. We can calculate the power for every $x$, so $D_f = \mathbb{R}$.
2. a) Because $2^{x-1} > 0$, we have $f(x) > 1$; the range is $Z_f = (1, \infty)$, and the horizontal asymptote is the line $y = 1$.
3. b) $f(0) = 2^{-1} + 1 = \dfrac{3}{2}$, so the intersection with the $y$-axis is the point $\left(0, \dfrac{3}{2}\right)$.
4. b) Because $f(x) > 1 > 0$ for every $x$, the function does not attain the value $0$, so it has no zeros.
5. c) Points of the graph of $f$: $\left(-2, \dfrac{9}{8}\right)$, $\left(-1, \dfrac{5}{4}\right)$, $\left(0, \dfrac{3}{2}\right)$, $(1, 2)$, $(2, 3)$, $(3, 5)$; on the left the graph approaches the asymptote $y = 1$. The graph of $g$ is the line through $(-1, 0)$ and $(0, 1)$.
6. d) From the graph we read that the graphs cross at the points $(1, 2)$ and $(2, 3)$. We check: $f(1) = 2^0 + 1 = 2 = g(1)$ and $f(2) = 2^1 + 1 = 3 = g(2)$.
7. d) Between the intersections the graph of $f$ lies below the line, for example $f\!\left(\dfrac{3}{2}\right) = \sqrt{2} + 1 < \dfrac{5}{2} = g\!\left(\dfrac{3}{2}\right)$, because $\sqrt{2} < \dfrac{3}{2}$. On the rest of the interval $[-2, 3]$, to the left of $x = 1$ and to the right of $x = 2$, it lies above the line, for example $f(0) = \dfrac{3}{2} > 1 = g(0)$ and $f(3) = 5 > 4 = g(3)$.
8. e) For $x > 1$ the exponent $x - 1$ is positive. With a positive exponent a larger base gives a larger power, and because $e \approx 2.718 > 2$, we have $e^{x-1} > 2^{x-1}$. So $h(x) = e^{x-1} + 1 > 2^{x-1} + 1 = f(x)$ for every $x > 1$.
9. Answer: a) $D_f = \mathbb{R}$, $Z_f = (1, \infty)$, asymptote $y = 1$; b) $\left(0, \dfrac{3}{2}\right)$, there are no zeros, because $f(x) > 1$; d) on the interval $[-2, 3]$ we have $f(x) \le g(x)$ exactly for $x \in [1, 2]$; e) $h(x) > f(x)$, because $e > 2$ and $x - 1 > 0$.

**Točkovanje:** a) 1 mark for $D_f = \mathbb{R}$, 1 mark for $Z_f = (1, \infty)$, 1 mark for the asymptote $y = 1$; b) 1 mark for the intersection $\left(0, \dfrac{3}{2}\right)$, 1 mark for the justification $f(x) > 1$; c) 1 mark for the graph of $f$ (correct points and asymptote $y = 1$), 1 mark for the line $g$; d) 1 mark for the intersections $(1, 2)$ and $(2, 3)$, 1 mark for checking both by calculation, 1 mark for the solution $[1, 2]$ with the endpoints included; e) 1 mark for justifying $e^{x-1} > 2^{x-1}$ using $e > 2$ and the positive exponent $x - 1$.

### Oral question 1

:::premisli
Define the exponential function and explain why its base must be positive and different from $1$.
---
The exponential function is a function with the rule $f(x) = a^x$, where the base $a > 0$ and $a \ne 1$. With a negative base the power is not defined for all real exponents; for example, $(-2)^{\frac{1}{2}}$ is not a real number. For $a = 1$ we have $1^x = 1$ for every $x$, so the function would be constant. The domain of the exponential function is $\mathbb{R}$, and the range is $(0, \infty)$.
:::

### Oral question 2

:::premisli
Prove that the exponential function $f(x) = a^x$ with base $a > 1$ is strictly increasing.
---
Take any $x_1 < x_2$; then the difference $x_2 - x_1$ is positive. We write $a^{x_2} = a^{x_1} \cdot a^{x_2 - x_1}$. Because $a > 1$ and the exponent $x_2 - x_1$ is positive, we have $a^{x_2 - x_1} > 1$. Because also $a^{x_1} > 0$, it follows that $a^{x_2} > a^{x_1}$, so the function is strictly increasing.
:::

### Oral question 3

:::premisli
Give an example of a phenomenon described by an exponential function and explain how you distinguish it from linear growth.
---
An example is money in a bank with compound interest, which every year is multiplied by the same factor greater than $1$. In an exponential relationship the value is multiplied by the same factor in equal time steps. In a linear relationship the same number is added to the value in equal steps. So an exponential relationship has constant ratios of successive values, and a linear one constant differences.
:::

## Drugače: Z analogijo

Exponential growth is like folding a sheet of paper. The sheet is $0.1\,\mathrm{mm}$ thick, and every fold doubles the thickness. After $n$ folds the bundle is $0.1 \cdot 2^n$ millimetres thick. If you could fold the sheet $10$ times, it would already be $0.1 \cdot 1024 = 102.4\,\mathrm{mm}$ thick, more than $10\,\mathrm{cm}$. With linear growth every fold would add only $0.1\,\mathrm{mm}$, and the bundle would measure barely $1.1\,\mathrm{mm}$.

The falling graph of $y = \left(\frac{1}{2}\right)^x$ is like a cake that you keep cutting in half. The piece is smaller each time, but half of a piece is still a piece, so you never reach nothing.

## Drugače: Bolj natančno

**Why is the function $a^x$ increasing for $a > 1$?** Let $x_1 < x_2$. Then $x_2 - x_1 > 0$ and

$$a^{x_2} = a^{x_1} \cdot a^{x_2 - x_1}.$$

For $a > 1$ and a positive exponent we have $a^{x_2 - x_1} > 1$. Because $a^{x_1} > 0$, it follows that $a^{x_2} > a^{x_1}$. For $0 < a < 1$ we have $a^{x_2 - x_1} < 1$ and the inequality reverses.

**Irrational exponents.** So far we have known powers only with rational exponents. What does $2^{\sqrt{2}}$ mean? We approximate the exponent $\sqrt{2} = 1.41421\ldots$ by $1.4$; $1.41$; $1.414$; … Because of monotonicity the powers $2^{1.4}$, $2^{1.41}$, $2^{1.414}$, … increase, they are less than $2^{1.5}$, and they approach one single number, $2^{\sqrt{2}} \approx 2.665$. In this way $a^x$ is defined for every real $x$, and the graph is an unbroken curve without holes.

**A characteristic property.** For the exponential function we have $f(u + v) = f(u) \cdot f(v)$, because $a^{u+v} = a^u \cdot a^v$. Together with injectivity (point 5), this is the basis for solving exponential equations.

## Preveri se

? Put the numbers in order from smallest to largest. You do not need a calculator.
1. $0.5^{3}$
2. $0.5^{0.5}$
3. $3^{0}$
4. $3^{0.2}$
5. $0.5^{-2}$
> Compare each number with $a^0 = 1$. The function $0.5^x$ decreases, so $0.5^3 < 0.5^{0.5} < 0.5^0 = 1$, and with a negative exponent the value is above $1$: $0.5^{-2} = 2^2 = 4$. The function $3^x$ increases, so $3^{0.2}$ is slightly above $3^0 = 1$ and below $3^1 = 3$.

? The picture shows the graph of the function $y = a^x$. Read the points off the graph and determine the base $a$.
:::risba graf
opis: The falling graph of the function y = aˣ for x from −2 to 3. Two points without labels are marked on the graph; from the grid you can read that they are (−1, 4) and (0, 1). On the right the graph approaches the x-axis.
x: -2 .. 3 | 1 | x
y: 0 .. 8 | 1 | y
f: 0.25^x | modra debelo
točka: -1; 4
točka: 0; 1
:::
- $a = 4$
~ The negative exponent was overlooked: for $a = 4$ we would have $a^{-1} = \frac{1}{4}$, not $4$, and the graph would rise.
- $a = -4$
~ The base cannot be negative. A falling graph means a base between $0$ and $1$.
+ $a = \dfrac{1}{4}$
- $a = \dfrac{1}{2}$
~ The graph does fall, but for $a = \frac{1}{2}$ it would pass through $(-1, 2)$, not through $(-1, 4)$.
> From the point $(-1, 4)$ it follows that $a^{-1} = 4$, so $\dfrac{1}{a} = 4$ and $a = \dfrac{1}{4}$. The graph falls, which agrees with a base between $0$ and $1$.

? The picture shows the graph of the function $y = 2^x + q$. Read the horizontal asymptote off the graph and enter $q$.
:::risba graf
opis: The rising graph of the function y = 2ˣ + q for x from −5 to 3. The asymptote is not drawn: on the left the graph hugs the horizontal grid line at y = −3. The graph crosses the y-axis at the point (0, −2) and passes through the point (2, 1).
x: -5 .. 3 | 1 | x
y: -5 .. 5 | 1 | y
f: 2^x - 3 | modra debelo
:::
= -3 | 0.01
~ -2 | That is the intersection with the $y$-axis, not the asymptote: the value there is $2^0 + q = 1 + q$.
~ 3 | The sign: on the left the graph hugs a line below the $x$-axis, so $q$ is negative.
~ 0 | The $x$-axis is the asymptote only for $y = 2^x$. This graph crosses the $x$-axis, so it is shifted down.
> On the left the graph hugs the line $y = -3$, which is the asymptote $y = q$, so $q = -3$. Check: $2^0 - 3 = -2$, and the graph does cross the $y$-axis at $-2$.

? Why does the graph of the function $y = a^x$ ($a > 0$, $a \ne 1$) never cross the $x$-axis?
- Because the function is increasing.
~ Decreasing functions, for example $0.5^x$, do not cross the $x$-axis either, while the increasing line $y = x$ does cross it.
- Because the graph passes through the point $(0, 1)$.
~ The parabola $y = 1 - x^2$ also passes through $(0, 1)$, but it still crosses the $x$-axis at $x = -1$ and $x = 1$.
- Because the function is not defined for negative $x$.
~ It is defined for every real $x$, for example $2^{-3} = \frac{1}{8}$.
+ Because a power with a positive base is positive for every exponent, so the function does not attain the value $0$.
> For $a > 0$ we have $a^x > 0$ for every $x$, so the function has no zeros. The $x$-axis is only an asymptote: the graph approaches it but does not reach it.

? Rok is determining the properties of the function $f(x) = 3^{x-2} - 1$: (1) the basic graph $y = 3^x$ has the asymptote $y = 0$; (2) the form $x - 2$ means a shift by $2$ to the left; (3) the term $-1$ shifts the graph by $1$ down, so the asymptote is $y = -1$; (4) the range is $(-1, \infty)$. Which step is wrong?
- step (1)
~ The basic graph of $3^x$ does have the asymptote $y = 0$, because $3^x > 0$ for every $x$.
+ step (2)
- step (3)
~ A shift by $1$ down does move the asymptote as well, from $y = 0$ to $y = -1$.
- step (4)
~ Because $3^{x-2} > 0$, we have $f(x) > -1$. The range $(-1, \infty)$ is correct.
> For $y = a^{x-p}$ the graph shifts by $p$ to the **right**: $3^{x-2}$ has the value $1$, which $3^x$ has at $x = 0$, only at $x = 2$.

? Three functions have the following values at $x = 0, 1, 2, 3$: A: $3, 6, 9, 12$; B: $3, 6, 12, 24$; C: $3, 4, 7, 12$. Exactly one is exponential (of the form $c \cdot a^x$). What is its value at $x = 4$?
= 48 | 0.01
~ 15 | In A the differences are equal ($+3$): this is a linear function. An exponential one has equal ratios.
~ 19 | In C the differences grow ($1, 3, 5$), but the ratios are not equal: this is the quadratic function $x^2 + 3$.
~ 36 | The table is right, but continued with the difference $+12$. Every step doubles the value: $24 \cdot 2$.
> Only in B is the ratio of successive values constant: $\frac{6}{3} = \frac{12}{6} = \frac{24}{12} = 2$. The function is $3 \cdot 2^x$, so at $x = 4$ the value is $24 \cdot 2 = 48$.

? (no calculator) Enter the integer part of the number $e^2$.
= 7 | 0
> $2.7 < e < 2.8$, so $7.29 < e^2 < 7.84$.

:::simboli
f | exponential function; in Example 1 $f(x) = 3^x$, in the quiz $f(x) = 3^{x-2} - 1$ | f(x) = a^x | |
g | second function: in point 4 $g(x) = \left(\frac{1}{2}\right)^x$, in Example 4 $g(x) = 2^{x+1} - 4$, in the Matura section (Task 3) $g(x) = x + 1$ | | |
x | independent variable (exponent) | | |
a | base | | | $a > 0$, $a \ne 1$
e | Euler's number, the base of the natural exponential function | | | $e \approx 2.718$
x_1, x_2 | two values of the variable | | | $x_1 < x_2$
n | counter of steps: semitones (Explanation, point 1), fret (Example 3), folds (analogy), interest payments (point 8); in point 11 the exponent of the power $x^n$ | | | in $a^{-n}$ a natural number
L | length of the vibrating part of the string | L(n) = 650 \cdot 2^{-\frac{n}{12}} | mm |
y | y-coordinate of a point on the graph | | |
p | shift of the graph in the direction of the $x$-axis | | | to the right for $p > 0$
q | shift of the graph in the direction of the $y$-axis | | | the asymptote becomes $y = q$
c | stretch factor in the direction of the $y$-axis | y = c \cdot a^x | | the graph passes through $(0, c)$
u, v | exponents in the rule for the product of powers | | |
D_f, D_g | domain of the function $f$ or $g$ respectively | | | for $a^x$ it is $\mathbb{R}$
Z_f, Z_g | range of the function $f$ or $g$ respectively | | | for $a^x$ it is $(0, \infty)$
k | gradient of a linear function (constant increment) | | |
m | amount of the drug in the blood (Matura section, Task 2) | m(t) = 400 \cdot 0.85^t | mg |
t | time since taking the tablet (Matura section, Task 2) | | h |
h | function with base $e$ (Matura section, Task 3 e) | h(x) = e^{x-1} + 1 | |
:::

<<RACUN
vrednost: 3/12 | 1/4
vrednost: 3/(1/2) | 6
vrednost: 6*(1/2)^(-1) | 12
vrednost: 400*0.85^3 | 245.65
vrednost: 400*0.85^4 | 208.80
vrednost: 400*0.85^5 | 177.48
vrednost: 0.85^2 | 0.7225
vrednost: 1-0.85^2 | 0.2775
vrednost: 2^(-1)+1 | 3/2
vrednost: 2^(-2)+1 | 5/4
vrednost: 2^(-3)+1 | 9/8
vrednost: 2^(1-1)+1 | 2
vrednost: 2^(2-1)+1 | 3
vrednost: 2^(3-1)+1 | 5
vrednost: 2^(3/2-1)+1 | 2.414
vrednost: (1+1/2)^2 | 2.25
vrednost: (1+1/12)^12 | 2.613
vrednost: (1+1/365)^365 | 2.7146
vrednost: exp(1) | 2.71828
vrednost: exp(2) | 7.389
vrednost: 2.7^2 | 7.29
vrednost: 2.8^2 | 7.84
vrednost: 2^5 | 32
vrednost: 2^10 | 1024
vrednost: 1.1^685/685^10 | 0.993
vrednost: 1.1^686/686^10 | 1.077
>>
