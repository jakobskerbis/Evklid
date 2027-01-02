---
izvirnik: ff54f27c225a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nika is programming an app for tuning a guitar. The microphone measures the frequency of the string $\nu$, and the screen must show how many octaves the note is above or below the note A with a frequency of $440\,\mathrm{Hz}$. From the exponential function Nika knows that the frequency doubles with every octave: a note that is $x$ octaves above A has a frequency of $440 \cdot 2^x\,\mathrm{Hz}$. But the app receives the frequency and has to find $x$. So it needs the reverse route: from the frequency back to the exponent.

This reverse route is the logarithm, written as a function: $x = \log_2 \dfrac{\nu}{440\,\mathrm{Hz}}$. The A string on a guitar sounds at $110\,\mathrm{Hz}$ and the app shows $-2$, two octaves lower. But what should it show when the room is silent and the microphone detects nothing? The domain answers this question, and the graph shows how the reading changes with the pitch of the note.

## Razlaga

**1. From octaves to a table.** On a keyboard all octaves are equally wide, but the frequencies do not increase by equal steps; they double. Let's read this from a table:

| frequency $\nu$ [Hz] | octaves above A |
|---|---|
| $110$ | $-2$ |
| $220$ | $-1$ |
| $440$ | $0$ |
| $880$ | $1$ |
| $1760$ | $2$ |

In the left-hand column each step down multiplies by $2$, while in the right-hand column it adds $1$. Multiplication on the left turns into addition on the right. The right-hand column is an exponent, so this is a job for the logarithm.

:::premisli
How many octaves above A is a note with a frequency of $3520\,\mathrm{Hz}$? And what should the app show at $0\,\mathrm{Hz}$?
---
Since $3520 : 440 = 8 = 2^3$, the note is $3$ octaves above A. At $0\,\mathrm{Hz}$ there is no answer: the power $2^x$ is always positive, so no number of octaves gives the frequency $0$. The logarithm of $0$ (and of a negative number) does not exist.
:::

**2. From the table to the graph.** Let's leave out the music and simply take $y = \log_2 x$. We read the values from the powers of $2$:

| $x$ | $\log_2 x$ |
|---|---|
| $\frac{1}{2}$ | $-1$ |
| $1$ | $0$ |
| $2$ | $1$ |
| $4$ | $2$ |
| $8$ | $3$ |

This is the table of the function $y = 2^x$, only with the columns swapped. The point $(2, 4)$ on the graph of $y = 2^x$ therefore becomes the point $(4, 2)$ on the graph of $y = \log_2 x$. Imagine a sheet of paper with the graph of $y = 2^x$ and the dashed line $y = x$ (the bisector of the first and third quadrants). If you fold the sheet along the dashed line, the graph is printed on the other side and you get the graph of $y = \log_2 x$. The horizontal asymptote $y = 0$ of the exponential function turns into the vertical asymptote $x = 0$.

Two functions that “cancel” each other's effect are called **inverse functions**: we have $\log_a a^x = x$ and $a^{\log_a x} = x$ for $x > 0$. The graphs of inverse functions are always mirror images in the line $y = x$.

**3. Definition.** Let $a > 0$ and $a \ne 1$. The function

$$f(x) = \log_a x$$

is called the **logarithmic function** to base $a$. Because the logarithm is defined only for positive numbers, its **domain** (the set of all $x$ for which the function is defined) is $D_f = (0, \infty)$. Its **range** is $Z_f = \mathbb{R}$: a logarithm can be any real number.

**4. Properties.** The properties depend on whether the base is greater or less than $1$:

| property | $a > 1$ | $0 < a < 1$ |
|---|---|---|
| $D_f$ | $(0, \infty)$ | $(0, \infty)$ |
| $Z_f$ | $\mathbb{R}$ | $\mathbb{R}$ |
| graph | increasing | decreasing |
| zero | $x = 1$ | $x = 1$ |
| point | $(a, 1)$ | $(a, 1)$ |
| asymptote | $x = 0$ | $x = 0$ |
| $f(x) < 0$ | $(0, 1)$ | $(1, \infty)$ |
| $f(x) > 0$ | $(1, \infty)$ | $(0, 1)$ |

The graph of every logarithmic function passes through the point $(1, 0)$, because $\log_a 1 = 0$. The $y$-axis is a **vertical asymptote**: when $a > 1$, as $x$ approaches $0$, the graph goes down without bound and gets closer and closer to the $y$-axis, but never reaches it. The graph does not cross the $y$-axis, because $0$ is not in the domain. For $x > 1$ and $a > 1$ the graph rises more and more slowly, but it is not bounded above: $\log_2 x = 10$ is reached only at $x = 1024$.

The graphs of the functions $y = \log_a x$ and $y = \log_{\frac{1}{a}} x$ are symmetric about the $x$-axis, because $\log_{\frac{1}{a}} x = -\log_a x$: from $a^y = x$ it follows that $\left(\frac{1}{a}\right)^{-y} = x$. In the simulation below (“Logarithmic function”), change the base from $2$ to $\frac{1}{2}$ and observe: the graph is reflected in the $x$-axis, but the point $(1, 0)$ stays in place.

**5. Translations and stretches of the graph.** We get the function $g(x) = \log_a (x - p) + q$ from $y = \log_a x$ by a translation of $p$ in the direction of the $x$-axis and of $q$ in the direction of the $y$-axis:

- the asymptote is the line $x = p$,
- the domain is $(p, \infty)$, because we must have $x - p > 0$,
- the point $(1, 0)$ becomes $(1 + p, q)$.

Watch the sign: with $\log_2 (x - 3)$ the graph moves by $3$ **to the right**.

:::premisli
Where is the asymptote of the graph of $y = \log_2 (x + 3)$, and where does the point $(1, 0)$ move? Predict before you calculate.
---
The asymptote is $x = -3$, and the point $(1, 0)$ becomes $(-2, 0)$. Here $p = -3$, because $x + 3 = x - (-3)$, so the graph moves by $3$ to the left. Test: $\log_2 (-2 + 3) = \log_2 1 = 0$.
:::

**Stretches.** With $g(x) = c \cdot \log_a x$ every value is multiplied by $c$: the point $(x, y)$ becomes $(x, cy)$. When $c > 1$ the graph is stretched in the direction of the $y$-axis, when $0 < c < 1$ it is compressed, and when $c < 0$ it is also reflected in the $x$-axis. The zero $x = 1$, the asymptote $x = 0$ and $D_g = (0, \infty)$ stay the same, while the point $(a, 1)$ becomes $(a, c)$. For example, $y = \log_4 x$ is the graph of $y = \log_2 x$ compressed in the direction of the $y$-axis by a factor of $\frac{1}{2}$, because from $4^y = x$ it follows that $2^{2y} = x$.

With $g(x) = \log_a (kx)$, where $k > 0$, the graph is compressed in the direction of the $x$-axis by a factor of $k$ when $k > 1$, and stretched by a factor of $\frac{1}{k}$ when $0 < k < 1$ (as with any function). But for a logarithm $\log_a (kx) = \log_a k + \log_a x$, so this is at the same time a translation of $\log_a k$ in the direction of the $y$-axis: the graph of $y = \log_2 (4x)$ is the graph of $y = \log_2 x$ moved up by $2$. The asymptote $x = 0$ stays, and the zero is $x = \frac{1}{k}$.

**6. The domain of a composite function.** If there is an expression under the logarithm, we require it to be **strictly positive**. For $f(x) = \log_3 (6 - 2x)$ we solve the inequality $6 - 2x > 0$ and get $x < 3$, so $D_f = (-\infty, 3)$. If there is a quadratic expression under the logarithm, we solve a quadratic inequality. With $\log (x^2 - x - 6)$ the expression $(x - 3)(x + 2)$ has the zeros $-2$ and $3$; the parabola opens upwards, so the expression is positive outside the zeros and $D = (-\infty, -2) \cup (3, \infty)$.

**7. Logarithmic equations.** In a logarithmic equation the unknown is in the argument (or in the base). Because a logarithmic function is strictly monotonic, it takes no value twice, so from the equality of logarithms to the same base it follows that the arguments are equal. The main types:

- $\log_a A = c$: by definition we write $A = a^c$.
- $\log_a A = \log_a B$: we conclude that $A = B$.
- Several logarithms to the same base: we use the rules to **combine** them into one logarithm, for example $\log_a A + \log_a B = \log_a (A \cdot B)$, and then continue as above.
- The equation contains $\log_a x$ and $(\log_a x)^2$: we introduce a **new unknown** $t = \log_a x$ and solve a quadratic equation.

**8. The check is compulsory.** When logarithms are combined, the domain can become larger (in Example 2 the product $(x + 3)(x - 1)$ is positive at $x = -7$, although both factors are negative), so we may get a “solution” for which the original logarithms are not defined. That is why we write down the conditions (all arguments are positive) **before** solving, and check every solution **after** solving.

**9. Exponential and logarithmic growth.** Both functions $y = 2^x$ and $y = \log_2 x$ are increasing, but very differently:

| $x$ | $\log_2 x$ | $2^x$ |
|---|---|---|
| $1$ | $0$ | $2$ |
| $2$ | $1$ | $4$ |
| $4$ | $2$ | $16$ |
| $8$ | $3$ | $256$ |
| $16$ | $4$ | $65\,536$ |

When $x$ increases by $1$, $2^x$ **doubles**. But for $\log_2 x$ to increase by $1$, $x$ must **double**. So the exponential function grows faster and faster, and the logarithmic one more and more slowly. $2^x$ reaches the value $1000$ already at $x \approx 9.97$, while $\log_2 x$ reaches it only at $x = 2^{1000}$, a number with $302$ digits.

:::risba graf
opis: The graphs of the functions y = 2 to the power x (blue), y = x (grey dashed) and y = log₂ x (orange) for x from −2 to 7. The exponential graph lies above the line y = x and rises quickly; the logarithmic graph lies below it and becomes flatter and flatter. The graphs are mirror images in the line y = x; the points (2, 4) and (4, 2) are marked.
x: -2 .. 7 | 1 | x
y: -2 .. 7 | 1 | y
enako: da
f: 2^x | modra | -2 .. 2,8
f: x | siva črtkano
f: ln(x)/ln(2) | oranžna | 0,25 .. 7
točka: 2; 4 | (2, 4) | levo
točka: 4; 2 | (4, 2) | pod desno
podnapis: The exponential function rises above the line y = x, the logarithmic function below it
:::

The graphs are mirror images in the line $y = x$; the graph of $y = 2^x$ lies entirely above it, and the graph of $y = \log_2 x$ entirely below it. So for every $x > 0$ we have $\log_2 x < x < 2^x$. For every base $a > 1$ even more is true: $a^x$ eventually overtakes every power $x^n$, while $\log_a x$ eventually falls behind even $\sqrt{x}$ (at $x = 2^{20}$ we have $\log_2 x = 20$, $\sqrt{x} = 1024$).

## Rešeni primeri

### Example 1 (easier)

The function $f(x) = \log_3 (x - 2) + 1$ is given. Find its domain, the equation of the asymptote, the zero and the intersection with the $y$-axis, and calculate the values at the points $x = 3$, $x = 5$ and $x = 11$.

**Podatki:** $f(x) = \log_3 (x - 2) + 1$; base $a = 3$, translation $p = 2$ in the direction of the $x$-axis, $q = 1$ in the direction of the $y$-axis; points $x = 3$, $x = 5$, $x = 11$
**Iščemo:** $D_f$, the asymptote, the zero, the intersection with the $y$-axis and $f(3)$, $f(5)$, $f(11)$

:::formula
$g(x) = \log_a (x - p) + q$: $\;D_g = (p, \infty)$, asymptote $x = p$; $\;\log_a A = c \iff A = a^c$
:::

**Rešitev:**

1. The argument must be positive: $x - 2 > 0$, so $x > 2$ and $D_f = (2, \infty)$.
2. The asymptote is the vertical line $x = 2$.
3. Zero: $\log_3 (x - 2) + 1 = 0$, so $\log_3 (x - 2) = -1$. By definition, $x - 2 = 3^{-1} = \dfrac{1}{3}$ and $x = \dfrac{7}{3}$.
4. There is no intersection with the $y$-axis, because $x = 0$ is not in the domain.
5. Values: $f(3) = \log_3 1 + 1 = 1$, $f(5) = \log_3 3 + 1 = 2$, $f(11) = \log_3 9 + 1 = 3$.
6. Since $a = 3 > 1$, the function is strictly increasing.
7. Answer: $D_f = (2, \infty)$, the asymptote is $x = 2$, the zero is $x = \dfrac{7}{3}$, there is no intersection with the $y$-axis; $f(3) = 1$, $f(5) = 2$ and $f(11) = 3$.

### Example 2 (medium)

Solve the equation $\log_2 (x + 3) + \log_2 (x - 1) = 5$.

**Podatki:** the equation $\log_2 (x + 3) + \log_2 (x - 1) = 5$, base $a = 2$
**Iščemo:** all real solutions $x$

:::formula
$\log_a A + \log_a B = \log_a (A \cdot B)$; $\;\log_a C = c \iff C = a^c$
:::

**Rešitev:**

1. Conditions: $x + 3 > 0$ and $x - 1 > 0$. Both hold at the same time for $x > 1$.
2. We combine the logarithms: $\log_2 \big((x + 3)(x - 1)\big) = 5$.
3. By definition: $(x + 3)(x - 1) = 2^5 = 32$.
4. We remove the brackets: $x^2 + 2x - 3 = 32$, so $x^2 + 2x - 35 = 0$.
5. We factorise: $(x + 7)(x - 5) = 0$, so $x_1 = 5$ and $x_2 = -7$.
6. Only $x = 5$ satisfies the condition $x > 1$. With $x = -7$ we would have $\log_2 (-4)$, which is not defined.
7. Check: $\log_2 8 + \log_2 4 = 3 + 2 = 5$. ✓
8. Answer: the equation has one solution, $x = 5$.

### Example 3 (harder): the tuner

Nika's app shows how many semitones $k$ a note is above the note A with a frequency of $440\,\mathrm{Hz}$ (an octave has $12$ semitones). a) What does it show when the A string sounds with a frequency of $110\,\mathrm{Hz}$? b) The note E is $7$ semitones above A. At what frequency does the app show $k = 7$?

**Podatki:** $\nu_0 = 440\,\mathrm{Hz}$, $12$ semitones in an octave, a) $\nu = 110\,\mathrm{Hz}$, b) $k = 7$
**Iščemo:** a) the number of semitones $k$, b) the frequency $\nu$

:::formula
$k = 12 \log_2 \dfrac{\nu}{\nu_0}$; $\;\log_a A = c \iff A = a^c$
:::

**Rešitev:**

1. Condition: $\nu > 0$, since the logarithm is defined only for positive arguments. The app cannot show a zero or negative frequency.
2. a) The ratio is $\dfrac{110}{440} = \dfrac{1}{4} = 2^{-2}$, so $\log_2 \dfrac{1}{4} = -2$.
3. a) We multiply by $12$: $12 \cdot (-2) = -24$. The note is $24$ semitones, that is, two octaves, below A.
4. b) We divide the equation $12 \log_2 \dfrac{\nu}{440} = 7$ by $12$: $\log_2 \dfrac{\nu}{440} = \dfrac{7}{12}$.
5. b) By the definition of the logarithm, $\dfrac{\nu}{440} = 2^{\frac{7}{12}} \approx 1.4983$; the base $2$ is raised to the power, and the right-hand side is the exponent.
6. b) We multiply by $440$: $\nu \approx 440 \cdot 1.4983 \approx 659.3\,\mathrm{Hz}$, which is positive and satisfies the condition.
7. Answer: for the A string the app shows $k = -24$, and it shows the value $k = 7$ at a frequency of about $659.3\,\mathrm{Hz}$ (the note E).

### Example 4: your turn

Solve the equation $(\log x)^2 - \log x^3 + 2 = 0$.

**Podatki:** the equation $(\log x)^2 - \log x^3 + 2 = 0$ with a common logarithm
**Iščemo:** all real solutions $x$

:::formula
$\log_a x^n = n \log_a x$ (for $x > 0$); new unknown $t = \log x$; $\;\log x = c \iff x = 10^c$
:::

**Rešitev:**

1. Condition: $x > 0$ (then $x^3 > 0$ too).
2. We rewrite the second term: $\log x^3 = 3 \log x$. The equation becomes $(\log x)^2 - 3\log x + 2 = 0$.
3. We introduce a new unknown $t = \log x$: $t^2 - 3t + 2 = 0$.
4. We factorise: $(t - 1)(t - 2) = 0$, so $t_1 = 1$ and $t_2 = 2$.
5. Your turn: calculate $x$ from $t_1$ and $t_2$, check the condition and check the solutions.

:::premisli
What are the solutions, and do both pass the check?
---
From $\log x = 1$ it follows that $x = 10^1 = 10$, and from $\log x = 2$ that $x = 10^2 = 100$. Both are positive. Check for $x = 10$: $1^2 - \log 1000 + 2 = 1 - 3 + 2 = 0$. For $x = 100$: $2^2 - \log 10^6 + 2 = 4 - 6 + 2 = 0$. The solutions of the equation are $x = 10$ and $x = 100$.
:::

### Example 5: a stretch and a translation

The graph of the function $g(x) = c \log_2 (x - p)$ has the asymptote $x = 1$ and passes through the point $(5, 6)$. Find $p$ and $c$ and the zero of the function $g$, and describe how the graph of $g$ is obtained from the graph of $y = \log_2 x$.

**Podatki:** $g(x) = c \log_2 (x - p)$; asymptote $x = 1$; the point $(5, 6)$ on the graph
**Iščemo:** $p$, $c$, the zero of the function $g$ and the sequence of transformations

:::formula
$g(x) = c \log_a (x - p)$: asymptote $x = p$; $\;(x, y) \mapsto (x + p,\ cy)$
:::

**Rešitev:**

1. The asymptote of the translated graph is $x = p$, so $p = 1$ and $g(x) = c \log_2 (x - 1)$.
2. We substitute the point: $g(5) = c \log_2 4 = 2c = 6$, so $c = 3$.
3. Zero: $3 \log_2 (x - 1) = 0$ holds when $x - 1 = 1$, so $x = 2$.
4. We move the graph of $y = \log_2 x$ by $1$ to the right and stretch it by a factor of $3$ in the direction of the $y$-axis. The point $(4, 2)$ becomes $(5, 6)$, and the point $(1, 0)$ becomes the zero $(2, 0)$.
5. A check at one more point: $g(9) = 3 \log_2 8 = 9$, and from the point $(8, 3)$ we get $(9, 9)$.
6. Answer: $p = 1$, $c = 3$, the zero is $x = 2$; the graph is obtained by a translation of $1$ to the right and a stretch by a factor of $3$ in the direction of the $y$-axis.

:::risba graf
opis: The graph of y = log₂ x (grey) and the graph of g(x) = 3 log₂ (x − 1) (blue) with the vertical asymptote x = 1 (orange dashed). The blue graph crosses the x-axis at the zero (2, 0) and passes through the point (5, 6), which comes from the point (4, 2) of the grey graph.
x: -1 .. 10 | 1 | x
y: -3 .. 10 | 1 | y
višina: 240
f: ln(x)/ln(2) | siva | 0,125 .. 10
f: 3*ln(x - 1)/ln(2) | modra | 1,5 .. 10
črta: 1; -3 -> 1; 10 | oranžna črtkano
točka: 4; 2 | (4, 2) | pod desno | siva
točka: 2; 0 | (2, 0) | pod desno
točka: 5; 6 | (5, 6) | desno
podnapis: A translation of 1 to the right and a stretch by a factor of 3 in the direction of the y-axis
:::

## Pogoste napake

- **A solution without a check.** In Example 2 the quadratic equation also gives $x = -7$. When we combine the logarithms, the expression $\log_2 \big((x + 3)(x - 1)\big)$ also exists at $x = -7$, but the original equation does not. Correct: write down the conditions at the start, and at the end check every solution in the **original** equation.
- **The logarithm of a sum split into a sum.** $\log_2 (x + 3) = \log_2 x + \log_2 3$ is not true. The rule $\log_a A + \log_a B = \log_a (AB)$ is about a **product** under the logarithm; there is no rule for the sum $x + 3$ under the logarithm, so we leave such a logarithm whole.
- **The wrong way from a logarithm to a power.** From $\log_3 (2x + 1) = 2$ it does not follow that $2x + 1 = 3 \cdot 2$ or $2x + 1 = 2^3$. The base is raised to the power, and the right-hand side is the exponent: $2x + 1 = 3^2 = 9$, so $x = 4$.
- **A translation in the wrong direction.** The graph of $y = \log_2 (x + 3)$ is not moved to the right. You find the asymptote by setting the argument equal to zero: $x + 3 = 0$, so $x = -3$; the graph is moved by $3$ to the left and $D = (-3, \infty)$.
- **Confusing the square of a logarithm with the logarithm of a square.** $(\log x)^2$ is not equal to $\log x^2 = 2\log x$. With the substitution $t = \log x$ we have $(\log x)^2 = t^2$, while $\log x^3$ is $3t$.

## Povzetek

**Logarithmic function** $f(x) = \log_a x$, $a > 0$, $a \ne 1$:

$$D_f = (0, \infty), \quad Z_f = \mathbb{R}$$

- The graph is the mirror image of the graph of $y = a^x$ in the line $y = x$.
- It passes through $(1, 0)$ and $(a, 1)$; the $y$-axis is a vertical asymptote.
- For $a > 1$ the function is strictly increasing, for $0 < a < 1$ strictly decreasing.
- $g(x) = \log_a (x - p) + q$: asymptote $x = p$, $D_g = (p, \infty)$.
- $c \log_a x$: a stretch in the direction of the $y$-axis.
- $\log_a (kx) = \log_a k + \log_a x$.
- $2^x$ grows faster and faster, $\log_2 x$ more and more slowly:

$$\log_2 x < x < 2^x$$

- **Domain**: the expression under the logarithm must be strictly positive.

**Equations:**

$$\log_a A = c \Rightarrow A = a^c$$

$$\log_a A = \log_a B \Rightarrow A = B$$

- If necessary, introduce a new unknown $t = \log_a x$.
- Write down the conditions at the start and do a check at the end.

## Ponovitev

**Formule**
- $f(x) = \log_a x$: $D_f = (0, \infty)$, $Z_f = \mathbb{R}$ (learn by heart)
- $g(x) = \log_a (x - p) + q$: asymptote $x = p$, $D_g = (p, \infty)$ (learn by heart)
- $\log_a A = c \Rightarrow A = a^c$ (learn by heart)
- $\log_a A = \log_a B \Rightarrow A = B$ (learn by heart)
- $\log_a A + \log_a B = \log_a (AB)$ (learn by heart)

**Postopek**
1. Write down the conditions: the expressions under the logarithms are strictly positive.
2. Combine logarithms to the same base into one.
3. Convert to a power, $A = a^c$, or set the arguments equal.
4. With $(\log x)^2$, introduce a new unknown $t = \log x$.
5. Solve the equation you get.
6. Check every solution in the original equation.

**Pazi na**
- Without conditions and a check, false solutions remain.
- You raise the base to a power: from $\log_3 (2x + 1) = 2$ it follows that $2x + 1 = 3^2$.
- There is no rule for a sum under the logarithm: leave $\log_2 (x + 3)$ whole.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Solve the equation $\log_2 (x + 1) - \log_2 (x - 2) = 2$.

**Rešitev:**

1. Conditions: $x + 1 > 0$ and $x - 2 > 0$; both hold at the same time for $x > 2$.
2. We combine the logarithms: $\log_2 \dfrac{x + 1}{x - 2} = 2$, so by definition $\dfrac{x + 1}{x - 2} = 2^2 = 4$.
3. From $x + 1 = 4x - 8$ it follows that $3x = 9$ and $x = 3$, which satisfies the condition $x > 2$.
4. Check: $\log_2 4 - \log_2 1 = 2 - 0 = 2$.
5. Answer: $x = 3$.

**Točkovanje:** 1 mark for the condition $x > 2$ and combining into the logarithm of a quotient; 1 mark for the equation $\dfrac{x + 1}{x - 2} = 4$; 1 mark for $x = 3$ with a check or with the condition verified.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

The function $f(x) = \log_2 (x + 4) - 1$ is given.

a) Write down the domain of the function $f$ and the equation of the asymptote of its graph. (2 marks)
b) Calculate the zero of the function $f$ and the intersection of its graph with the $y$-axis. (2 marks)
c) Write down the rule of the inverse function $f^{-1}$ and its range. (2 marks)
d) Draw the graphs of the functions $f$ and $f^{-1}$ in the same coordinate system. (2 marks)

**Rešitev:**

1. a) The argument must be positive: $x + 4 > 0$, so $D_f = (-4, \infty)$. The asymptote is the vertical line $x = -4$.
2. b) From $\log_2 (x + 4) - 1 = 0$ it follows that $\log_2 (x + 4) = 1$, so $x + 4 = 2$ and $x = -2$.
3. b) $f(0) = \log_2 4 - 1 = 2 - 1 = 1$, the intersection with the $y$-axis is the point $(0, 1)$.
4. c) We write $y = \log_2 (x + 4) - 1$ and rearrange for $x$: $y + 1 = \log_2 (x + 4)$, by definition $x + 4 = 2^{y+1}$ and $x = 2^{y+1} - 4$.
5. c) We swap the roles of the variables: $f^{-1}(x) = 2^{x+1} - 4$. The range of the inverse function is the domain of the function $f$, so $Z_{f^{-1}} = (-4, \infty)$; this agrees with $2^{x+1} > 0$.
6. d) Points on the graph of $f$: $(-3, -1)$, $(-2, 0)$, $(0, 1)$, $(4, 2)$, vertical asymptote $x = -4$. We get points on the graph of $f^{-1}$ by swapping the coordinates: $(-1, -3)$, $(0, -2)$, $(1, 0)$, $(2, 4)$, horizontal asymptote $y = -4$. The graphs are mirror images in the line $y = x$.
7. Answer: a) $D_f = (-4, \infty)$, asymptote $x = -4$; b) zero $x = -2$, intersection $(0, 1)$; c) $f^{-1}(x) = 2^{x+1} - 4$, $Z_{f^{-1}} = (-4, \infty)$.

**Točkovanje:** a) 1 mark for $D_f = (-4, \infty)$; 1 mark for the asymptote $x = -4$; b) 1 mark for the zero $x = -2$; 1 mark for the intersection $(0, 1)$; c) 1 mark for the rule $f^{-1}(x) = 2^{x+1} - 4$; 1 mark for $Z_{f^{-1}} = (-4, \infty)$; d) 1 mark for the graph of $f$ with its asymptote; 1 mark for the graph of $f^{-1}$, reflected in $y = x$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 2 (with a calculator)

A beginner's typing speed can be described approximately by the model $h(x) = r + s \log_2 (x + 1)$, where $x$ is the number of weeks of practice and $h(x)$ is the number of words they type in one minute. At the start they type $20$ words per minute, and after $3$ weeks $32$ words per minute.

a) Find the parameters $r$ and $s$. (2 marks)
b) How many words per minute do they type after $7$ weeks of practice? (1 mark)
c) After how many weeks of practice do they type $50$ words per minute? (2 marks)
d) How many weeks do they need for the speed to increase from $20$ to $32$ words per minute, and how many for it to increase from $32$ to $44$ words per minute? What does this tell us about how the function $h$ increases? (2 marks)
e) After how many weeks of practice do they type $40$ words per minute? Round the result to a tenth of a week. (3 marks)

**Rešitev:**

1. a) $h(0) = r + s \log_2 1 = r$, so $r = 20$.
2. a) $h(3) = 20 + s \log_2 4 = 20 + 2s = 32$, so $s = 6$ and $h(x) = 20 + 6 \log_2 (x + 1)$.
3. b) $h(7) = 20 + 6 \log_2 8 = 20 + 18 = 38$ words per minute.
4. c) From $20 + 6 \log_2 (x + 1) = 50$ it follows that $\log_2 (x + 1) = 5$, so $x + 1 = 2^5 = 32$ and $x = 31$ weeks.
5. d) The speed $32$ is reached at $x = 3$. From $20 + 6 \log_2 (x + 1) = 44$ it follows that $\log_2 (x + 1) = 4$ and $x = 15$.
6. d) They need $3$ weeks for the first $12$ words per minute, and $15 - 3 = 12$ weeks for the next $12$. The function $h$ is increasing, but more and more slowly: it needs more and more time for the same increase.
7. e) From $20 + 6 \log_2 (x + 1) = 40$ it follows that $\log_2 (x + 1) = \dfrac{10}{3}$, by definition $x + 1 = 2^{\frac{10}{3}}$.
8. e) With a calculator: $2^{\frac{10}{3}} \approx 10.0794$, so $x \approx 9.0794$, rounded $9.1$ weeks.
9. Answer: a) $r = 20$, $s = 6$; b) $38$ words per minute; c) after $31$ weeks; d) $3$ weeks and $12$ weeks, the growth slows down; e) after about $9.1$ weeks.

**Točkovanje:** a) 1 mark for $r = 20$; 1 mark for $s = 6$; b) 1 mark for $38$ words per minute; c) 1 mark for the equation $\log_2 (x + 1) = 5$; 1 mark for $31$ weeks; d) 1 mark for $3$ weeks and $12$ weeks; 1 mark for stating that $h$ increases more and more slowly; e) 1 mark for the equation $\log_2 (x + 1) = \dfrac{10}{3}$; 1 mark for $x + 1 = 2^{\frac{10}{3}}$; 1 mark for the result $9.1$ weeks.

### Oral question 1

:::premisli
How do we get the graph of the logarithmic function $y = \log_a x$ from the graph of the exponential function $y = a^x$, and what happens to the asymptote?
---
The functions $y = a^x$ and $y = \log_a x$ are inverses of each other. So the graph of the logarithmic function is the mirror image of the graph of the exponential function in the line $y = x$. The point $(0, 1)$ becomes the point $(1, 0)$, and the point $(1, a)$ becomes the point $(a, 1)$. The horizontal asymptote $y = 0$ turns into the vertical asymptote $x = 0$.
:::

### Oral question 2

:::premisli
List the properties of the logarithmic function $f(x) = \log_a x$ with base $0 < a < 1$.
---
The domain is $(0, \infty)$ and the range is $\mathbb{R}$. The function is strictly decreasing. Its only zero is $x = 1$, and the graph also passes through the point $(a, 1)$. The $y$-axis is a vertical asymptote of the graph. The function is positive on the interval $(0, 1)$ and negative on the interval $(1, \infty)$.
:::

### Oral question 3

:::premisli
Give an example of a logarithmic equation in which we get an extraneous solution, and explain how we rule it out.
---
An example is the equation $\log_2 x + \log_2 (x - 2) = 3$. When we combine the logarithms, we get the equation $x(x - 2) = 8$ with the solutions $x = 4$ and $x = -2$. At $x = -2$ the arguments are not positive, so the original equation is not defined there and $-2$ is not a solution of it. We rule out extraneous solutions with the conditions that all arguments are positive, or by checking in the original equation.
:::

## Drugače: Z analogijo

A logarithm is like a fold counter. A sheet of paper is $0.1\,\mathrm{mm}$ thick; each fold doubles the thickness. The exponential function answers the question “How thick is the stack after $x$ folds?”, and the logarithmic function answers the reverse one: “How many times must I fold to get a given thickness?” For $0.8\,\mathrm{mm}$ the answer is $\log_2 8 = 3$.

The analogy also shows the domain. The thickness is always positive, so the question “how many times until the thickness is $0$” has no answer. For a thickness of $0.05\,\mathrm{mm}$ we would have to “unfold” the sheet once, so the answer is negative: $\log_2 \frac{1}{2} = -1$. The stack grows more with every fold, so fewer and fewer folds are needed for each extra millimetre: the graph of the logarithm rises less and less steeply.

## Drugače: Iz vsakdanjega življenja

Imagine a game: your friend thinks of an integer between $1$ and $1\,000\,000$, you guess, and your friend answers only “higher” or “lower”. The best strategy is to ask about the middle of the interval each time and so halve the number of possibilities. After $n$ questions about $\dfrac{1\,000\,000}{2^n}$ possibilities remain. The game is over when one is left, that is, when $2^n \ge 1\,000\,000$. The solution is $n \ge \log_2 1\,000\,000 \approx 19.93$, so $20$ questions are enough.

For $1000$ numbers $10$ questions are enough, and for a billion only $30$. This is characteristic of the logarithmic function: when $x$ becomes a thousand times as large, $\log_2 x$ increases by only about $10$. The graph rises, but less and less steeply. This slow growth is the basis of looking up words in a dictionary, searching sorted data in a computer, and logarithmic scales such as earthquake magnitude, where an earthquake with a magnitude greater by $1$ means ten times the amplitude of the ground motion.

## Drugače: Bolj natančno

**Why the logarithmic function is a well-defined inverse function.** For $a > 0$, $a \ne 1$ the function $x \mapsto a^x$ is strictly monotonic, so it takes no value twice, and its range is $(0, \infty)$. So for every $y > 0$ there is exactly one $x$ with $a^x = y$. It therefore has an inverse function with the domain $(0, \infty)$ and the range $\mathbb{R}$. This is $\log_a x$. Because the graphs of inverse functions are mirror images in $y = x$, the inverse function inherits the monotonicity: when $a > 1$ it is increasing, when $0 < a < 1$ it is decreasing.

**Injectivity and the conclusion $A = B$.** From $\log_a A = \log_a B$ it follows that $A = B$ precisely because a strictly monotonic function takes no value twice. The converse needs care: from $A = B$ it follows that $\log_a A = \log_a B$ only if $A$ and $B$ are positive.

**The rules change the domain.** The expression $\log x^2$ is defined for every $x \ne 0$, but the expression $2 \log x$ only for $x > 0$. In general, $\log x^2 = 2 \log |x|$. The equation $\log x^2 = 2$ therefore has the solutions $x = 10$ and $x = -10$, while the equation $2\log x = 2$ has only $x = 10$. If you blindly rewrote the first equation as the second, you would **lose** the solution $x = -10$. When combining logarithms (Example 2), on the other hand, an **extraneous** solution can appear. That is why the conditions and the check are part of a correct solution, not just an extra.

## Preveri se

? Which statement about the function $f(x) = \log_2 x$ is **not** true?
- The domain is $(0, \infty)$.
~ This is true: a logarithm exists only for positive numbers. Perhaps you thought that $x$ can be anything, as with $2^x$.
- The graph passes through the point $(1, 0)$.
~ This is true, because $\log_2 1 = 0$. It is the exponential function that has the point $(0, 1)$, not the logarithmic one.
- The $y$-axis is a vertical asymptote.
~ This is true: the graph gets closer and closer to the $y$-axis but does not reach it. It is the exponential function that has a horizontal asymptote.
+ The graph crosses the $y$-axis at the point $(0, 1)$.
> The graph does not cross the $y$-axis, because $x = 0$ is not in the domain. The point $(0, 1)$ lies on the graph of $y = 2^x$; after reflection in $y = x$ it becomes $(1, 0)$.

? When solving $\log x + \log (x - 3) = 1$ we get $x = 5$ and $x = -2$. Why is $x = -2$ not a solution?
+ Because at $x = -2$ the expressions $\log (-2)$ and $\log (-5)$ are not defined.
- Because a logarithm can never be negative.
~ A logarithm can be negative ($\log 0.1 = -1$); it is the argument that must not be negative.
- Because we made a mistake when factorising $x^2 - 3x - 10$.
~ The factorisation $(x - 5)(x + 2)$ is correct; $x = -2$ really does solve the quadratic equation, but not the original one.
- Because a quadratic equation always has only one true solution.
~ A quadratic equation can have two solutions. Here one is ruled out only because of the condition $x > 3$.
> The condition is $x > 3$. When combining into $\log \big(x(x - 3)\big)$ the domain becomes larger, so the extraneous solution $-2$ appears. The check in the original equation rules it out.

? Maja is finding the domain of the function $f(x) = \log (x^2 - 4)$. Which step is wrong?
1) $x^2 - 4 > 0$; 2) $(x - 2)(x + 2) > 0$; 3) the parabola opens upwards, so the expression is positive between the zeros; 4) $D_f = (-2, 2)$.
- step 1
~ Step 1 is correct: the argument must be strictly positive.
- step 2
~ The factorisation of the difference of two squares is correct.
+ step 3
- step 4
~ Step 4 only writes down what follows from step 3. The mistake is earlier, in step 3.
> A parabola opening upwards is below the $x$-axis between its zeros: at $x = 0$ we have $0 - 4 = -4 < 0$. The expression is positive outside the zeros, so $D_f = (-\infty, -2) \cup (2, \infty)$.

? What is the solution of the equation $\log_3 (2x + 1) = 2$?
- $x = 2.5$
~ You get this from $2x + 1 = 3 \cdot 2$. The base is not multiplied by the right-hand side; it is raised to that power.
- $x = 1$
~ You get this from $2x + 1 = 3$, as if the value of the logarithm were $1$, not $2$.
+ $x = 4$
- $x = 3.5$
~ You get this from $2x + 1 = 2^3$: you swapped the base and the exponent.
> By definition, $2x + 1 = 3^2 = 9$, so $x = 4$. Check: $\log_3 9 = 2$.

? Nika's tuner calculates $k = 12 \log_2 \dfrac{\nu}{440\,\mathrm{Hz}}$ and shows $k = -12$. What is the frequency of the note?
- $428\,\mathrm{Hz}$
~ You subtracted $12$ from $440$. The logarithm counts multiplications by $2$, not steps of $1\,\mathrm{Hz}$.
+ $220\,\mathrm{Hz}$
- $880\,\mathrm{Hz}$
~ A negative $k$ means a note below A, so the frequency is not greater than $440\,\mathrm{Hz}$.
- There is no such frequency, because $k$ is negative.
~ The logarithm can be negative, but the argument cannot: the frequency is positive, only less than $440\,\mathrm{Hz}$.
> From $12 \log_2 \dfrac{\nu}{440} = -12$ it follows that $\log_2 \dfrac{\nu}{440} = -1$ and $\dfrac{\nu}{440} = 2^{-1}$, so $\nu = 220\,\mathrm{Hz}$: one octave below A.

? (no calculator) The graph of the function $g(x) = c \log_3 x$ passes through the point $(9, -4)$. What is $c$?
= -2 | 0
~ 2 | You forgot the sign: since $\log_3 9 = 2$ is positive, $c$ must be negative for $g(9) = -4$.
~ -0.44 | You divided $-4$ by $9$. The factor $c$ multiplies the value $\log_3 9 = 2$, not the x-coordinate $9$.
> $g(9) = c \log_3 9 = 2c = -4$, so $c = -2$: the graph of $\log_3 x$ is stretched by a factor of $2$ and reflected in the $x$-axis.

? (no calculator) The function $y = 2^x$ reaches the value $1024$ already at $x = 10$. At which $x$ does the function $y = \log_2 x$ reach the value $10$?
= 1024 | 0
~ 10 | This is the x-coordinate for $2^x$. The graph of $\log_2 x$ is the mirror image in $y = x$, so the coordinates are swapped.
~ 20 | A logarithm is not a product: from $\log_2 x = 10$ it follows that $x = 2^{10}$, not $x = 2 \cdot 10$.
> From $\log_2 x = 10$ it follows that $x = 2^{10} = 1024$. The point $(10, 1024)$ of the graph of $y = 2^x$ becomes the point $(1024, 10)$ of the graph of $y = \log_2 x$: the exponential function gets to $1024$ in ten steps, while the logarithmic function needs $1024$ units to get to $10$.

:::simboli
f | logarithmic function | f(x) = \log_a x | |
x | variable (unknown) | | | for $\log_a x$, $x > 0$
a | base of the logarithm | | | $a > 0$, $a \ne 1$
D_f, D_g | domain of the function | D_g = (p, \infty) | |
Z_f | range of the function | | |
g | translated or stretched logarithmic function | g(x) = \log_a (x - p) + q | | for a stretch, $g(x) = c \log_a x$
p | translation of the graph in the direction of the $x$-axis | | | the asymptote is $x = p$
q | translation of the graph in the direction of the $y$-axis | | |
A, B, C | expressions with the unknown under the logarithm | | | they must be positive
c | value of the logarithm; for $c \log_a x$, the stretch factor in the direction of the $y$-axis | | | $\log_a A = c$ means $A = a^c$; when $c < 0$ the stretch also reflects in the $x$-axis
n | exponent | | |
t | new unknown | t = \log x | |
k | number of semitones above the note A; for $\log_a (kx)$, the compression factor in the direction of the $x$-axis | k = 12 \log_2 \frac{\nu}{\nu_0} | – | negative below the note A; for $\log_a (kx)$, $k > 0$
\nu | frequency of the note | | Hz | $\nu > 0$
\nu_0 | frequency of the note A | | Hz | $440\,\mathrm{Hz}$
h | typing speed after $x$ weeks of practice (For the Matura, question 3) | h(x) = r + s \log_2 (x + 1) | words/min |
r, s | parameters of the typing speed model | | | $r = 20$, $s = 6$
Z_{f^{-1}} | range of the inverse function | Z_{f^{-1}} = D_f | |
y | value of the function (y-coordinate of a point on the graph) | | |
:::

<<RACUN
vrednost: log(4, 2)-log(1, 2) | 2
resi: (x+1)/(x-2)=4 | x | 3
resi: log(x+4, 2)-1=0 | x | -2
vrednost: log(4, 2)-1 | 1
vrednost: log(1, 2)-1 | -1
vrednost: log(8, 2)-1 | 2
enako: log(2^(x+1)-4+4, 2)-1 | x
resi: 20+2*s=32 | s | 6
vrednost: 20+6*log(8, 2) | 38
resi: 20+6*log(x+1, 2)=50 | x | 31
resi: 20+6*log(x+1, 2)=44 | x | 15
vrednost: 2^(10/3) | 10.0794
resi: 20+6*log(x+1, 2)=40 | x | 9.08
resi: log(x, 2)+log(x-2, 2)=3 | x | 4
resi: x*(x-2)=8 | x | -2, 4
enako: log(4*x, 2) | 2+log(x, 2)
enako: 2*log(x, 4) | log(x, 2)
resi: c*log(4, 2)=6 | c | 3
resi: 3*log(x-1, 2)=0 | x | 2
vrednost: 3*log(8, 2) | 9
resi: 2^x=1000 | x | 9.97
vrednost: 1000*log(2, 10) | 301.03
vrednost: sqrt(2^20) | 1024
resi: c*log(9, 3)=-4 | c | -2
resi: log(x, 2)=10 | x | 1024
>>
