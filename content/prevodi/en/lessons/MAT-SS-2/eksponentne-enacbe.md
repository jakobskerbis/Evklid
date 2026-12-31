---
izvirnik: 9d08b9144c7d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A chessboard has $64$ squares. In the 13th century the Arab historian Ibn Khallikan wrote down an old story about the inventor of chess. As a reward he asked for one grain of wheat on the first square, two on the second, four on the third and on every next square twice as many as on the previous one. At first the ruler thought the request modest, but his reckoners found that there was not that much wheat in the whole kingdom.

On the $n$th square there are $2^{n-1}$ grains. The reckoners were also interested in the reverse question: on which square are there already $1024$ of them? Here the unknown $n$ is in the **exponent**. The organiser of a knockout tournament asks a similar question: how many rounds are needed for $256$ players if the number of players halves in each round? Such equations are called **exponential equations**. We will solve them by **writing both sides with the same base** and by **introducing a new variable**.

## Razlaga

**1. First the chessboard.** On which square are there $1024$ grains? We solve the equation $2^{n-1} = 1024$. We write the right side as a power of $2$: $2^1 = 2$, $2^2 = 4$, $2^3 = 8$, … and $2^{10} = 1024$. The equation becomes $2^{n-1} = 2^{10}$. Because the bases are equal, the exponents must be equal too: $n - 1 = 10$, so $n = 11$. Check: $2^{11-1} = 2^{10} = 1024$. There are $1024$ grains on the eleventh square.

**2. What an exponential equation is.** An exponential equation is an equation in which the unknown is in the exponent of a power. Examples: $2^x = 32$, $\;3^{2x-1} = \dfrac{1}{27}$, $\;4^x - 3 \cdot 2^x - 4 = 0$. The equation $x^2 = 9$ is not exponential, because the unknown is in the base.

**3. The key property.** Let $a > 0$ and $a \ne 1$. The exponential function $f(x) = a^x$ is increasing for $a > 1$ and decreasing for $0 < a < 1$. So it takes each of its values **exactly once**. From this follows the rule on which all the solving is based:

$$a^{u} = a^{v} \iff u = v \qquad (a > 0,\ a \ne 1).$$

If both sides of the equation are powers **with the same base**, we may equate the exponents. The condition $a \ne 1$ is important: $1^5 = 1^7$, and yet $5 \ne 7$.

**4. When an equation has no solution.** For $a > 0$ the power $a^x$ is always positive. So the equations $2^x = -4$ or $3^x = 0$ have no real solution. You check this at once, before you start calculating.

:::premisli
Both sides of the equation $2^x = 2^{x+1}$ have base $2$. How many solutions does the equation have? Decide before you write anything down.
---
None. By equating the exponents we get the equation $x = x + 1$, which is not true for any $x$. Another way: $2^{x+1} = 2 \cdot 2^x$, and from the equation $2^x = 2 \cdot 2^x$ it would follow that $2^x = 0$, which is impossible.
:::

**5. Using the same base.** We write both sides as powers of the same base and equate the exponents. A table of common powers and the laws of indices will help you:

| Base | Powers |
|---|---|
| $2$ | $4 = 2^2$, $8 = 2^3$, $16 = 2^4$, $32 = 2^5$, $64 = 2^6$, $128 = 2^7$, $256 = 2^8$ |
| $3$ | $9 = 3^2$, $27 = 3^3$, $81 = 3^4$, $243 = 3^5$ |
| $5$ | $25 = 5^2$, $125 = 5^3$, $625 = 5^4$ |
| every $a$ | $1 = a^0$, $\;\dfrac{1}{a^n} = a^{-n}$, $\;\sqrt[n]{a^m} = a^{\frac{m}{n}}$ |

Example: $8^{x} = 4^{x+1}$. Because $8 = 2^3$ and $4 = 2^2$, we get $2^{3x} = 2^{2x+2}$, so $3x = 2x + 2$ and $x = 2$.

**6. Taking out a common factor.** If the equation contains a **sum or difference** of powers with the same base, for example $3^{x+1} - 3^{x-1} = 72$, we cannot equate exponents yet. We write all the terms with the power $3^x$: $3^{x+1} = 3 \cdot 3^x$ and $3^{x-1} = \dfrac{1}{3} \cdot 3^x$. Then we take out $3^x$:

$$3^x \left(3 - \frac{1}{3}\right) = 72 \;\Rightarrow\; 3^x \cdot \frac{8}{3} = 72$$

$$3^x = 72 \cdot \frac{3}{8} = 27 = 3^3 \;\Rightarrow\; x = 3.$$

**7. Introducing a new variable.** When an equation contains both $a^x$ and $a^{2x}$, we can often give it the form of a quadratic equation. We use $a^{2x} = \left(a^x\right)^2$ and introduce $t = a^x$. Because $a^x > 0$, we must also have $t > 0$. The method:

1. Write all the powers with $a^x$ (for example $4^x = \left(2^x\right)^2$, $2^{x+1} = 2 \cdot 2^x$).
2. Introduce $t = a^x$ with the requirement $t > 0$.
3. Solve the quadratic equation for $t$.
4. **Reject** the solutions $t \le 0$.
5. For each accepted $t$ solve the equation $a^x = t$ by using the same base.

:::premisli
With $t = 2^x$, a classmate also rejects the solution $t = \frac{1}{2}$: “Surely the power $2^x$ is at least $1$.” Is he right? And why do we really reject a negative solution?
---
Because $2^x$ is always positive, the equation $2^x = t$ with $t \le 0$ has no solution. But every positive number is a value of the power: the equation $2^x = \frac{1}{2}$ has the solution $x = -1$. A small positive $t$ only means a negative $x$.
:::

**8. Equal exponents, different bases.** If $a^{u} = b^{u}$ for different positive bases $a$ and $b$, we divide by $b^u$ and get $\left(\dfrac{a}{b}\right)^u = 1 = \left(\dfrac{a}{b}\right)^0$, so $u = 0$. So the solution of the equation $2^{x-3} = 5^{x-3}$ is the number $x = 3$.

**9. Check.** Always substitute the solution into the original equation. With exponential equations the check is usually quick, because the powers are small integers or simple fractions.

**10. The graphical view.** The solution of the equation $f(x) = g(x)$ is the x-coordinate of the intersection of the graphs of the functions $f$ and $g$. So the solutions of the equation $2^x = 8$ are the x-coordinates of the intersections of the curve $y = 2^x$ and the horizontal line $y = 8$; the intersection is at $x = 3$. In the simulation below (“Exponential equation graphically”) set $a = 2$ and move the right side $b$ from $10$ towards $0.2$. Watch the intersection slide down the curve and to the left: for $b = 1$ it is at $x = 0$, and below $1$, $x$ is negative. The line $y = b$ crosses the curve exactly once. If you lowered it to the $x$-axis or below, there would be no intersection any more.

What about the equation $2^x = 5$? We do not know how to write $5$ as a power of $2$ with a simple exponent. The solution still exists; the graph shows it near $x \approx 2.3$. We will be able to write it exactly only in the next lesson.

**11. Solving an exponential inequality graphically (Higher Level).** Instead of an equals sign, an inequality has the sign $<$, $>$, $\le$ or $\ge$. We solve the inequality $f(x) < g(x)$ graphically by finding all $x$ for which the graph of the function $f$ lies **below** the graph of the function $g$ (for $f(x) > g(x)$ we look for where it lies **above** it). The method:

1. Write the inequality in the form $f(x) < g(x)$ (or with another inequality sign), where you can draw the graph of each side (an exponential function, a line …).
2. Draw both graphs in the same coordinate system.
3. Find the intersections of the graphs and **check** their x-coordinates **by calculation**: substitute them into both sides. A reading from the graph is only an approximation.
4. Read off the intervals on which the graph of $f$ is below the graph of $g$ (for $>$ and $\ge$, above it). For the sign $\le$ or $\ge$ include the x-coordinates of the intersections, for $<$ or $>$ do not.

The simplest example is $2^x < 8$. The rising curve $y = 2^x$ is below the line $y = 8$ to the left of the intersection $(3, 8)$, so the inequality holds for $x < 3$. The falling curve $y = \left(\frac{1}{2}\right)^x$, however, is below the line $y = 8$ to the right of the intersection $(-3, 8)$, so the inequality $\left(\frac{1}{2}\right)^x < 8$ is solved by all $x > -3$. So which way we read depends on whether the curve rises or falls.

The graphical method is most useful when there is a line on the other side of the inequality, for example $2^x \le x + 1$. We do not know how to solve such an inequality by calculation, but with a graph we solve it in a few steps (Example 5).

## Rešeni primeri

### Example 1 (easier)

Solve the equations: a) $3^{2x-1} = \dfrac{1}{27}$, b) $4^{x} = 8\sqrt{2}$.

**Podatki:** equation a) $3^{2x-1} = \dfrac{1}{27}$, equation b) $4^{x} = 8\sqrt{2}$
**Iščemo:** the solution $x$ of each equation

:::formula
$a^{u} = a^{v} \iff u = v$ (for $a > 0$, $a \ne 1$); $\;\dfrac{1}{a^n} = a^{-n}$, $\;\sqrt{a} = a^{\frac{1}{2}}$, $\;(a^m)^n = a^{mn}$
:::

**Rešitev:**

1. a) We write the right side as a power of $3$: $\dfrac{1}{27} = \dfrac{1}{3^3} = 3^{-3}$.
2. We get $3^{2x-1} = 3^{-3}$, so $2x - 1 = -3$, $2x = -2$ and $x = -1$.
3. Check: $3^{2 \cdot (-1) - 1} = 3^{-3} = \dfrac{1}{27}$. It agrees.
4. b) We write both sides as powers of $2$: $4^x = \left(2^2\right)^x = 2^{2x}$ and $8\sqrt{2} = 2^3 \cdot 2^{\frac{1}{2}} = 2^{\frac{7}{2}}$.
5. From $2^{2x} = 2^{\frac{7}{2}}$ it follows that $2x = \dfrac{7}{2}$ and $x = \dfrac{7}{4}$.
6. Check: $4^{\frac{7}{4}} = 2^{\frac{7}{2}} \approx 11.31$ and $8\sqrt{2} \approx 8 \cdot 1.414 \approx 11.31$. It agrees.
7. Answer: the solution of equation a) is $x = -1$, the solution of equation b) is $x = \dfrac{7}{4}$.

### Example 2 (medium)

Solve the equation $2^{x+2} + 2^{x-1} = 36$.

**Podatki:** equation $2^{x+2} + 2^{x-1} = 36$
**Iščemo:** the solution $x$

:::formula
$a^{x+n} = a^n \cdot a^x$; we take out the common factor $a^x$, then $a^{u} = a^{v} \iff u = v$
:::

**Rešitev:**

1. We write the terms with the power $2^x$: $2^{x+2} = 4 \cdot 2^x$ and $2^{x-1} = \dfrac{1}{2} \cdot 2^x$.
2. We take out $2^x$: $2^x \left(4 + \dfrac{1}{2}\right) = 36$, so $2^x \cdot \dfrac{9}{2} = 36$.
3. We divide by $\dfrac{9}{2}$: $2^x = 36 \cdot \dfrac{2}{9} = 8$.
4. Because $8 = 2^3$, we have $x = 3$.
5. Check: $2^{5} + 2^{2} = 32 + 4 = 36$. It agrees.
6. Answer: the solution of the equation is $x = 3$.

### Example 3 (harder)

Solve the equation $9^{x} - 2 \cdot 3^{x+1} - 27 = 0$.

**Podatki:** equation $9^{x} - 2 \cdot 3^{x+1} - 27 = 0$
**Iščemo:** all real solutions $x$

:::formula
$9^x = \left(3^x\right)^2$, $\;3^{x+1} = 3 \cdot 3^x$; new variable $t = 3^x$, $t > 0$; $\;t_{1{,}2} = \dfrac{-b \pm \sqrt{b^2 - 4ac}}{2a}$
:::

**Rešitev:**

1. We write all the powers with $3^x$: $9^x = \left(3^2\right)^x = \left(3^x\right)^2$ and $2 \cdot 3^{x+1} = 2 \cdot 3 \cdot 3^x = 6 \cdot 3^x$.
2. The equation becomes $\left(3^x\right)^2 - 6 \cdot 3^x - 27 = 0$.
3. We introduce $t = 3^x$, where $t > 0$: $\;t^2 - 6t - 27 = 0$.
4. We solve the quadratic equation. The discriminant is $D = 36 + 108 = 144$, so $t_{1{,}2} = \dfrac{6 \pm 12}{2}$, that is, $t_1 = 9$ and $t_2 = -3$. (The factorisation $(t - 9)(t + 3) = 0$ gives the same.)
5. We reject the solution $t_2 = -3$, because $3^x$ cannot be negative.
6. From $3^x = 9 = 3^2$ we get $x = 2$.
7. Check: $9^2 - 2 \cdot 3^3 - 27 = 81 - 54 - 27 = 0$. It agrees.
8. Answer: the equation has one solution, $x = 2$.

### Example 4: your turn

A table tennis tournament is played as a knockout: in each round the players play in pairs and the losers drop out. At the start there are $256$ players, and after $n$ rounds $N(n) = 256 \cdot \left(\frac{1}{2}\right)^n$ remain. After how many rounds are only the two finalists left? How many rounds does the tournament have, including the final?

**Podatki:** $256$ players at the start; $N(n) = 256 \cdot \left(\frac{1}{2}\right)^n$; the finalists: $N(n) = 2$
**Iščemo:** the number of rounds $n$ before the final and the total number of rounds

:::formula
$\left(\frac{1}{2}\right)^n = \dfrac{1}{2^n}$; $\;a^{u} = a^{v} \iff u = v$ (for $a > 0$, $a \ne 1$)
:::

**Rešitev:**

1. We are looking for the round after which $2$ players remain, so we set up the equation $256 \cdot \left(\frac{1}{2}\right)^n = 2$.
2. We divide by $256$: $\left(\frac{1}{2}\right)^n = \frac{2}{256} = \frac{1}{128}$.
3. Your turn: write $\frac{1}{128}$ as a power with base $\frac{1}{2}$, equate the exponents and find out how many rounds the tournament has.

:::premisli
After how many rounds are the finalists left, and how many rounds does the tournament have?
---
Because $128 = 2^7$, we have $\frac{1}{128} = \left(\frac{1}{2}\right)^7$ and $n = 7$. Check: $256 \cdot \frac{1}{128} = 2$. After $7$ rounds the finalists are left. The final is one more round, so the tournament has $8$ rounds; after it $256 \cdot \left(\frac{1}{2}\right)^8 = 1$ winner remains.
:::

### Example 5 (Higher Level): two inequalities solved with a graph

Solve graphically the inequalities a) $2^x < 6 - x$ and b) $2^x \le x + 1$.

**Podatki:** inequality a) $2^x < 6 - x$, inequality b) $2^x \le x + 1$
**Iščemo:** all $x$ that solve inequality a), and all that solve inequality b)

:::formula
The inequality $f(x) < g(x)$ is solved by the x-coordinates of the points at which the graph of $f$ is below the graph of $g$. We check the x-coordinates of the intersections by calculation.
:::

**Rešitev:**

1. We draw the curve $y = 2^x$ through the points $(-1, 0.5)$, $(0, 1)$, $(1, 2)$, $(2, 4)$ and $(3, 8)$, and the lines $y = 6 - x$ and $y = x + 1$.
2. a) The curve crosses the line $y = 6 - x$ at the point $(2, 4)$. Check: $2^2 = 4$ and $6 - 2 = 4$. The curve rises and the line falls, so there is no other intersection.
3. a) To the left of $x = 2$ the curve is below the line (at $x = 0$ we have $1 < 6$), to the right above it. The sign $<$ is strict, so $x = 2$ is not a solution: the solution is $x \in (-\infty, 2)$.
4. b) The curve crosses the line $y = x + 1$ at the points $(0, 1)$ and $(1, 2)$. Check: $2^0 = 1 = 0 + 1$ and $2^1 = 2 = 1 + 1$. The curve $y = 2^x$ gets steeper and steeper and bends upwards, so a line crosses it at no more than two points: there is no third intersection.
5. b) Between the intersections the curve is below the line: at $x = \frac{1}{2}$ we have $2^{\frac{1}{2}} \approx 1.41 < 1.5$. To the left of $0$ and to the right of $1$ it is above the line, for example $2^{-1} = 0.5 > 0$ and $2^3 = 8 > 4$.
6. b) The sign $\le$ allows equality too, so we include the x-coordinates of the intersections: the solution is $x \in [0, 1]$.
7. Answer: inequality a) is solved by all $x \in (-\infty, 2)$, inequality b) by all $x \in [0, 1]$.

:::risba graf
opis: The curve y = 2ˣ (blue, solid) and the lines y = 6 − x (orange, falling) and y = x + 1 (green, dashed, rising) for x from −2 to 4. The curve crosses the falling line at the point (2, 4); to the left of this point it is below the line. It crosses the line y = x + 1 at the points (0, 1) and (1, 2); between them the curve is slightly below the line, to the left and right of them above it.
x: -2 .. 4 | 1 | x
y: -1 .. 9 | 1 | y
f: 2^x | modra debelo | -2 .. 3
f: 6 - x | oranžna | -2 .. 4
f: x + 1 | zelena črtkano | -2 .. 4
točka: 2; 4 | (2, 4) | desno
točka: 0; 1 | (0, 1) | nad levo
točka: 1; 2 | (1, 2) | pod desno
napis: 2,3; 8,3 | y = 2^x | levo | modra
napis: -1; 8,3 | y = 6 − x | sredina | oranžna
napis: 3,4; 5,8 | y = x + 1 | sredina | zelena
podnapis: a) the curve is below the falling line for x < 2; b) it is below the line y = x + 1 for x between 0 and 1.
:::

## Pogoste napake

- **Equating exponents with different bases.** From $2^x = 4^{x-1}$ some people conclude $x = x - 1$ and decide that there is no solution. You may equate the exponents only when the bases are equal. Correct: $4^{x-1} = 2^{2x-2}$, so $x = 2x - 2$ and $x = 2$ (check: $2^2 = 4 = 4^1$).
- **“Breaking up” a power incorrectly.** $2^{x+3} = 2^x + 2^3$ is not true, because a sum in the exponent means a **product** of powers: $2^{x+3} = 2^3 \cdot 2^x = 8 \cdot 2^x$. Similarly, $2^x + 2^x$ is not $4^x$ but $2 \cdot 2^x = 2^{x+1}$.
- **The coefficient mixed into the base.** $2 \cdot 3^x$ is not equal to $6^x$, because only the base $3$ is raised to the power, not the factor $2$. Check with $x = 2$: $2 \cdot 9 = 18$, $6^2 = 36$. Leave the coefficient in front of the power and, if necessary, take it out or divide by it.
- **Accepting a negative value of the new variable.** When you introduce $t = a^x$, the quadratic equation sometimes gives you $t < 0$. The equation $3^x = -3$ has no solution, because $3^x$ is always positive. When introducing a new variable, always write down the condition $t > 0$ and reject unsuitable values.
- **Wrong sign with a reciprocal.** $\dfrac{1}{8} = 2^{3}$ or $\dfrac{1}{8} = 2^{\frac{1}{3}}$ is wrong. A reciprocal means a negative exponent: $\dfrac{1}{8} = 2^{-3}$, while a root means a fraction in the exponent: $\sqrt[3]{2} = 2^{\frac{1}{3}}$. Similarly, the number of steps is the exponent, not the factor: from the equation $\left(\frac{1}{2}\right)^n = \frac{1}{8}$ it follows that $n = 3$, not $n = 8$.

## Povzetek

- An **exponential equation** has the unknown in the exponent.

**Using the same base** (for $a > 0$, $a \ne 1$):

$$a^{u} = a^{v} \iff u = v$$

- Because $a^x > 0$, the equation $a^x = c$ with $c \le 0$ has no solution.

**Useful facts:**

$$\dfrac{1}{a^n} = a^{-n} \qquad \sqrt[n]{a^m} = a^{\frac{m}{n}}$$

$$(a^m)^n = a^{mn} \qquad a^{x+n} = a^n \cdot a^x$$

- For a sum of powers with the same base, take out the common factor $a^x$.
- If $a^{2x}$ and $a^x$ both appear, introduce $t = a^x$ with the condition $t > 0$ and solve the quadratic equation.
- From $a^u = b^u$ for different positive bases it follows that $u = 0$.
- Verify every solution with a **check** in the original equation.

## Ponovitev

**Formule**
- $a^{u} = a^{v} \iff u = v$ ($a > 0$, $a \ne 1$) (learn by heart)
- $\dfrac{1}{a^n} = a^{-n}$, $\sqrt[n]{a^m} = a^{\frac{m}{n}}$ (learn by heart)
- $(a^m)^n = a^{mn}$, $a^{x+n} = a^n \cdot a^x$ (learn by heart)
- $a^x = c$ with $c \le 0$ has no solution (learn by heart)
- $a^u = b^u$, $a \ne b$ $\Rightarrow$ $u = 0$ (learn by heart)

**Postopek**
1. Write both sides as powers with the same base, e.g. $\dfrac{1}{8} = 2^{-3}$.
2. For a sum of powers with the same base, take out the common factor $a^x$.
3. If $a^{2x}$ and $a^x$ both appear, introduce $t = a^x$ with the condition $t > 0$.
4. Equate the exponents and solve the resulting equation.
5. Check every solution in the original equation.

**Pazi na**
- Equate exponents only when the bases are equal, so first $4^{x-1} = 2^{2x-2}$.
- A sum in the exponent is a product of powers: $2^{x+3} = 8 \cdot 2^x$, not $2^x + 2^3$.
- With $t = a^x$ reject the values $t \le 0$: $3^x = -3$ has no solution.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

Solve the equation $\sqrt{27^{x}} = \dfrac{9^{x+1}}{3}$.

**Rešitev:**

1. We write the left side as a power of $3$: $\sqrt{27^x} = \left(3^{3x}\right)^{\frac{1}{2}} = 3^{\frac{3x}{2}}$.
2. We write the right side as a power of $3$: $\dfrac{9^{x+1}}{3} = \dfrac{3^{2x+2}}{3^1} = 3^{2x+1}$.
3. We equate the exponents: $\dfrac{3x}{2} = 2x + 1$, so $3x = 4x + 2$ and $x = -2$.
4. Check: $\sqrt{27^{-2}} = \sqrt{\dfrac{1}{729}} = \dfrac{1}{27}$ and $\dfrac{9^{-1}}{3} = \dfrac{1}{27}$.
5. Answer: $x = -2$.

**Točkovanje:** 1 mark for writing the left side as $3^{\frac{3x}{2}}$; 1 mark for writing the right side as $3^{2x+1}$; 1 mark for the solution $x = -2$.

### Task 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The function $f(x) = 4^x - 6 \cdot 2^x + 8$ is given.

a) Calculate the intersection of the graph of the function $f$ with the $y$-axis. (1 mark)
b) Calculate the zeros of the function $f$. (3 marks)
c) Solve the equation $f(x) = 24$. (3 marks)

**Rešitev:**

1. a) $f(0) = 4^0 - 6 \cdot 2^0 + 8 = 1 - 6 + 8 = 3$, so the intersection is the point $(0, 3)$.
2. b) Because $4^x = \left(2^x\right)^2$, we introduce $t = 2^x$ with the condition $t > 0$. The equation $f(x) = 0$ becomes $t^2 - 6t + 8 = 0$.
3. b) The factorisation $(t - 2)(t - 4) = 0$ gives $t_1 = 2$ and $t_2 = 4$; both values are positive.
4. b) From $2^x = 2$ it follows that $x_1 = 1$, and from $2^x = 4 = 2^2$ that $x_2 = 2$.
5. c) With $t = 2^x$ the equation $f(x) = 24$ becomes $t^2 - 6t + 8 = 24$, so $t^2 - 6t - 16 = 0$.
6. c) The factorisation $(t - 8)(t + 2) = 0$ gives $t_1 = 8$ and $t_2 = -2$. We reject the value $t_2 = -2$, because $2^x > 0$.
7. c) From $2^x = 8 = 2^3$ it follows that $x = 3$. Check: $f(3) = 64 - 48 + 8 = 24$.
8. Answer: a) $(0, 3)$; b) the zeros are $x_1 = 1$ and $x_2 = 2$; c) $x = 3$.

**Točkovanje:** a) 1 mark for the point $(0, 3)$; b) 1 mark for the quadratic equation $t^2 - 6t + 8 = 0$; 1 mark for $t_1 = 2$ and $t_2 = 4$; 1 mark for the zeros $x_1 = 1$ and $x_2 = 2$; c) 1 mark for the equation $t^2 - 6t - 16 = 0$; 1 mark for rejecting the value $t = -2$ with a justification; 1 mark for $x = 3$.

### Task 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

Two bacterial cultures are grown in a laboratory. After $x$ hours there are $A(x) = 200 \cdot 2^x$ bacteria in the first culture and $B(x) = 25 \cdot 4^x$ bacteria in the second.

a) How many bacteria are there in each culture at the start? (1 mark)
b) After how many hours do both cultures have the same number of bacteria? How many are there in each one then? (3 marks)
c) After how many hours do the two cultures together have $9600$ bacteria? (3 marks)
d) For $x$ from $0$ to $4$ sketch the graphs of the functions $A$ and $B$ in the same coordinate system. From the graph read off when the second culture has more bacteria than the first, and justify your answer by calculation. (3 marks)

**Rešitev:**

1. a) $A(0) = 200$ and $B(0) = 25$: at the start there are $200$ bacteria in the first culture and $25$ in the second.
2. b) We divide the equation $200 \cdot 2^x = 25 \cdot 4^x$ by $25 \cdot 2^x$ (which is not $0$) and get $8 = \dfrac{4^x}{2^x} = 2^x$.
3. b) From $2^x = 2^3$ it follows that $x = 3$. Then $A(3) = 200 \cdot 8 = 1600$ and $B(3) = 25 \cdot 64 = 1600$.
4. c) The equation $200 \cdot 2^x + 25 \cdot 4^x = 9600$; we divide by $25$ and introduce $t = 2^x$, $t > 0$: $t^2 + 8t - 384 = 0$.
5. c) The discriminant is $D = 64 + 1536 = 1600$, so $t_{1{,}2} = \dfrac{-8 \pm 40}{2}$, that is, $t_1 = 16$ and $t_2 = -24$. We reject the value $t_2 = -24$, because $2^x > 0$.
6. c) From $2^x = 16 = 2^4$ it follows that $x = 4$. Check: $A(4) + B(4) = 3200 + 6400 = 9600$.
7. d) Points of the graph of $A$: $(0, 200)$, $(1, 400)$, $(2, 800)$, $(3, 1600)$, $(4, 3200)$; points of the graph of $B$: $(0, 25)$, $(1, 100)$, $(2, 400)$, $(3, 1600)$, $(4, 6400)$. The graphs cross at the point $(3, 1600)$; to the right of it the graph of $B$ lies above the graph of $A$.
8. d) Calculation: we divide the inequality $25 \cdot 4^x > 200 \cdot 2^x$ by the positive number $25 \cdot 2^x$ and get $2^x > 8 = 2^3$. Because $2^x$ is strictly increasing, this holds exactly for $x > 3$.
9. Answer: a) $200$ and $25$ bacteria; b) after $3$ hours, when there are $1600$ in each; c) after $4$ hours; d) the second culture has more bacteria for $x > 3$, that is, after three hours have passed.

**Točkovanje:** a) 1 mark for $200$ and $25$; b) 1 mark for simplifying to $2^x = 8$; 1 mark for $x = 3$; 1 mark for $1600$ bacteria; c) 1 mark for the quadratic equation $t^2 + 8t - 384 = 0$ (or equivalent); 1 mark for $t = 16$ with the value $t = -24$ rejected; 1 mark for $x = 4$; d) 1 mark for both graphs with the intersection $(3, 1600)$; 1 mark for reducing it to $2^x > 8$; 1 mark for the answer $x > 3$, justified by the function $2^x$ being increasing.

### Oral question 1

:::premisli
Explain why $u = v$ follows from the equality $a^u = a^v$, and say which conditions on the base $a$ are needed for this.
---
The base must be positive and different from $1$, so $a > 0$ and $a \ne 1$. For such bases the function $a^x$ is strictly monotonic: it increases for $a > 1$ and decreases for $0 < a < 1$. A strictly monotonic function does not take any value twice, so from $a^u = a^v$ it follows that $u = v$. For $a = 1$ the conclusion does not hold, because $1^u = 1$ for every exponent $u$.
:::

### Oral question 2

:::premisli
Describe how an exponential equation is solved by introducing a new variable, and explain which solutions we reject.
---
We introduce a new variable when the equation contains both $a^{2x}$ and $a^x$, because $a^{2x} = \left(a^x\right)^2$. We introduce $t = a^x$ and get a quadratic equation for $t$, which we solve. Because $a^x > 0$ for every $x$, we reject all solutions $t \le 0$. For each positive solution we then solve the equation $a^x = t$ and check the solutions in the original equation.
:::

### Oral question 3

:::premisli
Give an example of an exponential equation that has no real solution, and explain why it has none.
---
An example is the equation $3^x = -9$. A power with a positive base is positive for every real exponent. So $3^x$ cannot equal a negative number, and the equation has no solution. The same is true for every equation $a^x = c$ with $a > 0$ and $c \le 0$.
:::

## Drugače: Na sliki

Imagine the graph of the function $y = 2^x$ and some of its points:

| $x$ | $2^x$ |
|---|---|
| $-2$ | $\frac{1}{4}$ |
| $-1$ | $\frac{1}{2}$ |
| $0$ | $1$ |
| $1$ | $2$ |
| $2$ | $4$ |
| $3$ | $8$ |
| $4$ | $16$ |

Solving the equation $2^x = 8$ means finding the point on the graph that has the **height** $8$ and reading its **x-coordinate**. Draw the horizontal line $y = 8$: it crosses the curve at exactly one point, $(3, 8)$, so $x = 3$. Because the curve rises all the time, there cannot be more than one intersection; because the curve lies above the $x$-axis, the line $y = -4$ does not cross the curve at all, so the equation $2^x = -4$ has no solution.

When introducing a new variable you can imagine two steps: first you find the heights $t$ that solve the quadratic equation, then for each positive height you draw a horizontal line and read the x-coordinate of the intersection. Negative heights do not exist on the graph at all. In the interactive simulation below, move the horizontal line and watch where it crosses the curve.

## Drugače: Z analogijo

You do not compare prices in euros and dollars directly. First you convert both into the same currency, then you compare only the numbers. In the equation $8^x = 4^{x+1}$ the “currency” is the base: you convert both sides to base $2$, get $2^{3x} = 2^{2x+2}$ and then compare only the exponents.

Introducing a new variable is like putting on a jersey before a match. For a while the power $2^x$ puts on a jersey with the label $t$, the equation looks like a familiar quadratic one, and you solve it. After the match it takes the jersey off: you return to the equation $2^x = t$. Anyone who forgets this step has solved only half of the problem. And only positive numbers may wear the jersey $t$.

## Drugače: Korak za korakom s številkami

**Solve $5^{2x} - 30 \cdot 5^{x} + 125 = 0$.**

1. We notice that $5^{2x} = \left(5^x\right)^2$. The equation contains only $\left(5^x\right)^2$ and $5^x$, which is a sign to use a new variable.
2. We introduce $t = 5^x$, $t > 0$. The equation becomes $t^2 - 30t + 125 = 0$.
3. Discriminant: $D = (-30)^2 - 4 \cdot 1 \cdot 125 = 900 - 500 = 400$, $\sqrt{D} = 20$.
4. The solutions: $t_1 = \dfrac{30 + 20}{2} = 25$ and $t_2 = \dfrac{30 - 20}{2} = 5$. Both are positive, so we keep both.
5. We return to $x$: from $5^x = 25 = 5^2$ we get $x_1 = 2$, from $5^x = 5 = 5^1$ we get $x_2 = 1$.
6. Check for $x = 2$: $625 - 30 \cdot 25 + 125 = 625 - 750 + 125 = 0$.
7. Check for $x = 1$: $25 - 30 \cdot 5 + 125 = 25 - 150 + 125 = 0$.
8. The solutions of the equation are $x_1 = 2$ and $x_2 = 1$.

Notice that the quadratic equation for $t$ is only an intermediate step. The problem is not finished until you calculate $x$.

## Drugače: Bolj natančno

**Why we may equate the exponents.** Let $a > 1$ and $u < v$. Then $v - u > 0$ and $a^{v-u} > 1$, because a power of a number greater than $1$ with a positive exponent is greater than $1$. So $a^v = a^u \cdot a^{v-u} > a^u$. Different exponents therefore give different powers. For $0 < a < 1$ the reasoning is the same, only the inequality reverses. So from $a^u = a^v$ it follows that $u = v$. This property is called the **injectivity** of the exponential function. For $a = 1$ it fails, because $1^x = 1$ for every $x$.

**Existence of a solution.** The range of the function $a^x$ ($a > 0$, $a \ne 1$) is the interval $(0, \infty)$. So the equation $a^x = c$ has exactly one solution for every $c > 0$, and none for $c \le 0$. By using the same base we find it only if $c$ is a “nice” power of $a$; for other positive $c$ the solution exists, but we write it with a new concept that you will meet in the next lesson.

**Equations with $a^x$ and $a^{-x}$.** We solve the equation $2^x + 2^{-x} = \dfrac{5}{2}$ with $t = 2^x$: $t + \dfrac{1}{t} = \dfrac{5}{2}$. We multiply by $2t$ (we may, because $t > 0$): $2t^2 - 5t + 2 = 0$, so $t = 2$ or $t = \dfrac{1}{2}$, and $x = 1$ or $x = -1$.

## Preveri se

? (no calculator) Solve the equation $5^{x} = \dfrac{1}{25}$. Enter $x$.
= -2 | 0.01
~ 2 | Because $25 = 5^2$, $\frac{1}{25}$ is a reciprocal, so it needs a negative exponent: $\frac{1}{25} = 5^{-2}$.
~ 0.5 | A fraction in the exponent means a root: $5^{\frac{1}{2}} = \sqrt{5}$, not $\frac{1}{25}$.
~ -0.5 | Here a root and a reciprocal are mixed up: $5^{-\frac{1}{2}} = \frac{1}{\sqrt{5}}$, not $\frac{1}{25}$.
> $\dfrac{1}{25} = \dfrac{1}{5^2} = 5^{-2}$, so $x = -2$. A reciprocal means a negative exponent.

? Which first step in solving the equation $2^{x+2} + 2^x = 40$ is correct?
- $2^{2x+2} = 40$
~ In a sum of powers the exponents are not added; that is true only for a product of powers. For a sum, take out the common factor $2^x$.
- $2 \cdot 2^x + 4 = 40$
~ Here $2^{x+2}$ is wrongly broken up into $2^x + 2^2$. A sum in the exponent means a product: $2^{x+2} = 2^2 \cdot 2^x$.
- $3 \cdot 2^x = 40$
~ Here $2^{x+2}$ is written as $2 \cdot 2^x$, as if $+2$ in the exponent were a factor of $2$. Correct is $2^{x+2} = 2^2 \cdot 2^x = 4 \cdot 2^x$.
+ $5 \cdot 2^x = 40$
> $2^{x+2} = 4 \cdot 2^x$, so $2^x(4 + 1) = 5 \cdot 2^x = 40$. It follows that $2^x = 8 = 2^3$ and $x = 3$; check: $32 + 8 = 40$.

? When solving the equation $4^x - 2^x - 12 = 0$ with the new variable $t = 2^x$ we get $t = 4$ or $t = -3$. Why do we reject the value $t = -3$?
- Because in problems like this the quadratic equation always gives one usable and one unusable solution.
~ Not true: for the equation $5^{2x} - 30 \cdot 5^x + 125 = 0$ both solutions for $t$ are positive and both give an $x$. The condition $t > 0$ decides.
- Because it would give a negative $x$, and negative $x$ are not allowed.
~ Negative $x$ are allowed, for example $2^{-1} = \frac{1}{2}$. The problem is the negative $t$, not a negative $x$.
+ Because $2^x > 0$ for every real $x$, so the equation $2^x = -3$ has no solution.
- Because $-3$ is less than $1$.
~ Positive $t$ below $1$ are suitable: the equation $2^x = \frac{1}{2}$ has the solution $x = -1$. The limit is $0$, not $1$.
> The new variable $t = 2^x$ takes only positive values. What remains is the equation $2^x = 4$, so $x = 2$.

? Maja solves the equation $4^x - 3 \cdot 2^x - 4 = 0$: (1) with $t = 2^x$ she gets the equation $t^2 - 3t - 4 = 0$; (2) its solutions are $t = 4$ and $t = -1$; (3) from the equation $2^x = 4$ she gets $x = 2$, and from the equation $2^x = -1$ she gets $x = -1$; (4) she writes the solutions $x = 2$ and $x = -1$. Which is the first wrong step?
- step (1)
~ Because $4^x = \left(2^x\right)^2$, the quadratic equation $t^2 - 3t - 4 = 0$ is correct.
- step (2)
~ The factorisation $(t - 4)(t + 1) = 0$ does give $t = 4$ and $t = -1$. The quadratic equation is solved correctly, only $t = -1$ is not usable.
+ step (3)
- step (4)
~ This step is wrong too, but only as a consequence of step (3). The first mistake is in step (3).
> The equation $2^x = -1$ has no solution, because $2^x > 0$. The value $t = -1$ must be rejected, not used to derive $x = -1$. The only solution is $x = 2$; check: $16 - 12 - 4 = 0$.

? (no calculator) We drop a ball from a height of $4\,\mathrm{m}$. After each bounce it rises to half of the previous height, so after $n$ bounces it reaches $4 \cdot \left(\frac{1}{2}\right)^n$ metres. After which bounce does it rise to only $0.5\,\mathrm{m}$? Enter the number of bounces $n$.
= 3 | 0
~ 8 | The number $8$ is the ratio $4 : 0.5$, not the number of halvings. From the equation $\left(\frac{1}{2}\right)^n = \frac{1}{8}$ it follows that $n = 3$, because $8 = 2^3$.
~ 7 | This would be true if the ball lost a constant $0.5\,\mathrm{m}$ at each bounce. The height halves; it does not decrease by a constant difference.
~ 4 | There are four numbers $4$; $2$; $1$; $0.5$, but the first is the starting height, not a bounce. There are only three halvings.
> The equation $4 \cdot \left(\frac{1}{2}\right)^n = 0.5$ gives $\left(\frac{1}{2}\right)^n = \frac{1}{8} = \left(\frac{1}{2}\right)^3$, so $n = 3$.

? (Higher Level) The picture shows the graphs of the functions $y = \left(\frac{1}{2}\right)^x$ and $y = x + 3$. Which set is the solution of the inequality $\left(\frac{1}{2}\right)^x \le x + 3$?
:::risba graf
opis: The falling curve y = (1/2)ˣ and the rising line y = x + 3 for x from −3 to 3. They cross at the point (−1, 2). To the left of this point the curve is above the line, to the right below it.
x: -3 .. 3 | 1 | x
y: -1 .. 8 | 1 | y
f: 0.5^x | modra debelo
f: x + 3 | oranžna
točka: -1; 2 | (−1, 2) | levo
:::
+ $[-1, \infty)$
- $(-\infty, -1]$
~ There the curve is **above** the line; this would be the solution of the inequality with the sign $\ge$.
- $(-1, \infty)$
~ The sign $\le$ allows equality, so the x-coordinate of the intersection $-1$ belongs to the solution.
- $[2, \infty)$
~ $2$ is the y-coordinate of the intersection. We read the solution on the $x$-axis; the x-coordinate of the intersection is $-1$.
> Checking the intersection: $\left(\frac{1}{2}\right)^{-1} = 2$ and $-1 + 3 = 2$. To the right of $x = -1$ the falling curve is below the rising line, so the solution is $x \in [-1, \infty)$.

:::simboli
a | base of a power | | | $a > 0$, $a \ne 1$; in the formula for $t_{1{,}2}$ the leading coefficient
u, v | exponents on the two sides of the equation | | |
x | unknown | | |
m, n | exponents in the laws of indices | | | in the introduction and Example 4: number of the square or number of rounds
N | number of players after $n$ rounds | N(n) = 256 \cdot \left(\frac{1}{2}\right)^n | |
t | new unknown | t = a^x | | $t > 0$, because $a^x > 0$
t_{1,2} | solutions of the quadratic equation for $t$ | t_{1{,}2} = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a} | | we reject a negative solution
b | linear coefficient of the quadratic equation for $t$ | | | in point 8 the other base of a power, in the graphical view the right side $y = b$
c | constant term of the quadratic equation for $t$ | | | in the equation $a^x = c$ the right side
D | discriminant of the quadratic equation for $t$ | D = b^2 - 4ac | |
f | function (Matura section, Task 2) | f(x) = 4^x - 6 \cdot 2^x + 8 | | in points 10 and 11 the left side of the equation or inequality
g | right side of the equation or inequality (points 10 and 11) | | |
A, B | number of bacteria in the first and second cultures after $x$ hours (Matura section, Task 3) | A(x) = 200 \cdot 2^x | | $B(x) = 25 \cdot 4^x$
:::

<<RACUN
resi: sqrt(27^x)=9^(x+1)/3 | x | -2
resi: 3*x/2=2*x+1 | x | -2
vrednost: 9^(-1)/3 | 1/27
vrednost: 4^0-6*2^0+8 | 3
resi: t^2-6*t+8=0 | t | 2, 4
resi: 4^x-6*2^x+8=0 | x | 1, 2
resi: t^2-6*t-16=0 | t | -2, 8
resi: 4^x-6*2^x+8=24 | x | 3
vrednost: 4^3-6*2^3+8 | 24
resi: 200*2^x=25*4^x | x | 3
vrednost: 200*2^3 | 1600
vrednost: 25*4^3 | 1600
resi: t^2+8*t-384=0 | t | -24, 16
resi: 200*2^x+25*4^x=9600 | x | 4
vrednost: 200*2^4+25*4^4 | 9600
neenacba: 25*4^x>200*2^x | x | (3, oo)
neenacba: 2^x<8 | x | (-oo, 3)
vrednost: (1/2)^(-3) | 8
vrednost: 2^2 | 4
vrednost: 6-2 | 4
resi: 2^x=4 | x | 2
vrednost: 2^0 | 1
vrednost: 2^1 | 2
vrednost: 2^(1/2) | 1.41
vrednost: 2^(-1) | 0.5
vrednost: 2^3 | 8
vrednost: (1/2)^(-1) | 2
vrednost: -1+3 | 2
>>
