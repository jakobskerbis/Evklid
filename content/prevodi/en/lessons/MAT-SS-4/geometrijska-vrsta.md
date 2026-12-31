---
izvirnik: ebfe108576ce
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the 5th century BC the Greek philosopher Zeno of Elea set a puzzle about a race. Swift Achilles is running after a tortoise that has a bit of a head start. When Achilles reaches the place where the tortoise started, the tortoise has already moved ahead. When Achilles gets there, the tortoise is again a little further on. And so on without end.

Zeno reasoned like this: Achilles must run infinitely many sections, so he never catches the tortoise. Anyone who has ever run on an athletics track knows that this is not true. But where is the mistake in the reasoning? People argued about it for centuries.

The mistake is revealed by the **geometric series**: the sum of infinitely many terms can be a finite number. Archimedes used a similar sum when he calculated the area of a parabolic segment. And you will use it to calculate the path of a bouncing ball, write a recurring decimal as a fraction and prepare for compound interest.

## Razlaga

**First, one example to the end.** Suppose Achilles runs at a speed of $10\,\mathrm{m/s}$ and the tortoise at a speed of $1\,\mathrm{m/s}$ (very generous for a tortoise). The tortoise has a head start of $100\,\mathrm{m}$. While Achilles runs $100\,\mathrm{m}$, the tortoise walks $10\,\mathrm{m}$. When Achilles has run these $10\,\mathrm{m}$ too, the tortoise is $1\,\mathrm{m}$ ahead.

Each following section is a tenth of the previous one. So Achilles' sections are a geometric sequence with first term $a_1 = 100\,\mathrm{m}$ and common ratio $q = \frac{1}{10}$. Let us add them one by one ($a_n$ is the $n$th section, $S_n$ the total distance after $n$ sections):

| $n$ | $a_n$ [m] | $S_n$ [m] |
|---|---|---|
| 1 | 100 | 100 |
| 2 | 10 | 110 |
| 3 | 1 | 111 |
| 4 | 0.1 | 111.1 |
| 5 | 0.01 | 111.11 |

The total distance grows, but by less each time.

:::premisli
Does the total distance ever exceed $112\,\mathrm{m}$ if we add enough sections? Predict, then justify.
---
No. Each new section only adds a one in the next decimal place: $111.1$, $111.11$, $111.111$ … All these sums are less than $111{,}\overline{1}$, and that is less than $112$.
:::

Let us also check with the motion. After time $t$ (in seconds) Achilles has run $10t$ metres, and the tortoise is $100 + t$ metres from Achilles' start. Achilles catches it when $10t = 100 + t$, that is at $t = \frac{100}{9}\,\mathrm{s} \approx 11.1\,\mathrm{s}$. By then he has run $\frac{1000}{9}\,\mathrm{m} = 111{,}\overline{1}\,\mathrm{m}$. Infinitely many sections, but a finite distance and a finite time. Zeno wrongly thought that infinitely many terms necessarily give an infinite sum.

**Names.** An expression with infinitely many terms

$$a_1 + a_1 q + a_1 q^2 + a_1 q^3 + \dots$$

is called a **geometric series**. The sum of the first $n$ terms $S_n$ is called the **$n$th partial sum**. The partial sums $S_1, S_2, S_3, \dots$ themselves form a new sequence, for Achilles $100, 110, 111, \dots$

If the sequence of partial sums has a limit $S$, we say that the series **converges** and that $S$ is its **sum**. If there is no limit, the series **diverges** and has no sum.

**From the example to the formula.** You already have the formula $S_n = a_1 \cdot \frac{q^n - 1}{q - 1}$ for a partial sum of a geometric sequence. For $|q| < 1$ both the numerator and the denominator are negative, so we multiply both by $-1$:

$$S_n = a_1 \cdot \frac{1 - q^n}{1 - q}$$

For Achilles $q^n = 0.1,\ 0.01,\ 0.001, \dots$ The powers tend to $0$. So $1 - q^n$ tends to $1$, and the partial sums tend to $\frac{100}{1 - 0.1} = \frac{1000}{9}$. Exactly the same as in the calculation with the motion.

The same holds for every $q$ between $-1$ and $1$: each multiplication by such a $q$ makes the absolute value of the power smaller, so $q^n \to 0$. This gives us the sum of a geometric series:

$$S = \frac{a_1}{1 - q}, \qquad |q| < 1$$

**When a series diverges.** For $|q| \ge 1$ (and $a_1 \ne 0$) there is no sum:

- $q = 1$: $5 + 5 + 5 + \dots$ has $S_n = 5n$, which grows beyond all bounds.
- $q > 1$: for $1 + 2 + 4 + 8 + \dots$ the partial sums grow even faster.
- $q = -1$: for $1 - 1 + 1 - 1 + \dots$ the partial sums jump $1, 0, 1, 0, \dots$ and do not settle.
- $q < -1$: the absolute values of the terms get larger and larger, and the partial sums jump further and further up and down.

So a series with $a_1 \ne 0$ converges exactly when $|q| < 1$.

:::premisli
Why does the series not converge for $|q| \ge 1$ even when the terms change sign and partly “cancel out”? Hint: look at how much two consecutive partial sums differ by.
---
Consecutive partial sums differ by a whole term: $S_n - S_{n-1} = a_n$. For $|q| \ge 1$ the absolute value of every term is at least $|a_1|$. A sequence that keeps jumping by a step at least that large cannot settle at any limit.
:::

In the simulation “Geometric series” below set $a_1 = 1$ and first $q = 0.5$, then $q = -0.5$ and finally $q = 1.1$. Watch the partial sums. For $q = 0.5$ they approach the sum $2$ from below. For $q = -0.5$ they jump above and below the sum $\frac{2}{3}$, but closer and closer. For $q = 1.1$ they grow without bound.

## Rešeni primeri

### Example 1 (easier): the sum of a series

Calculate the sum of the series $6 + 2 + \frac{2}{3} + \frac{2}{9} + \dots$

**Podatki:** $a_1 = 6$, $a_2 = 2$, $a_3 = \frac{2}{3}$, $a_4 = \frac{2}{9}$; the series continues to infinity
**Iščemo:** whether the series converges, and its sum $S$

:::formula
$q = \dfrac{a_2}{a_1}$; for $|q| < 1$: $S = \dfrac{a_1}{1 - q}$
:::

**Rešitev:**

1. Common ratio: $q = \dfrac{2}{6} = \dfrac{1}{3}$. We get the same ratio from $a_3 : a_2$ and $a_4 : a_3$, so the series really is geometric.
2. Since $|q| = \frac{1}{3} < 1$, the series converges.
3. $S = \dfrac{6}{1 - \frac{1}{3}} = \dfrac{6}{\frac{2}{3}} = 9$.
4. Answer: the series converges and its sum is $9$.

### Example 2: a negative common ratio

Do the series $12 - 6 + 3 - \frac{3}{2} + \dots$ and $12 - 18 + 27 - \dots$ converge? Calculate the sum of the one that converges.

**Podatki:** first series: $a_1 = 12$, $a_2 = -6$, $a_3 = 3$, $a_4 = -\frac{3}{2}$; second series: $b_1 = 12$, $b_2 = -18$, $b_3 = 27$
**Iščemo:** whether the series converge; the sum $S$ of the convergent series

:::formula
the series converges exactly when $|q| < 1$; then $S = \dfrac{a_1}{1 - q}$
:::

**Rešitev:**

1. First series: $q = \dfrac{-6}{12} = -\dfrac{1}{2}$. Since $|q| = \frac{1}{2} < 1$, the series converges.
2. $S = \dfrac{12}{1 - \left(-\frac{1}{2}\right)} = \dfrac{12}{\frac{3}{2}} = 8$. Watch the sign: $1 - \left(-\frac{1}{2}\right) = \frac{3}{2}$.
3. Does it make sense? The partial sums are $12, 6, 9, 7.5, \dots$ They jump around $8$ and approach it.
4. Second series: $q = \dfrac{-18}{12} = -\dfrac{3}{2}$. Since $|q| = \frac{3}{2} > 1$, the series diverges. The formula would give $\frac{12}{5/2} = 4.8$, but we must not write this number down as a sum: the partial sums $12, -6, 21, \dots$ jump further and further.
5. Answer: the first series converges and has the sum $8$; the second diverges and has no sum.

### Example 3 (harder): a bouncing ball

We drop a basketball from a height of $2\,\mathrm{m}$. After each bounce it rises to $60\,\%$ of the height from which it fell. What distance does the ball travel before it comes to rest? Assume that it bounces infinitely many times.

**Podatki:** initial height $h_0 = 2\,\mathrm{m}$; each rise is $60\,\%$ of the previous height, so $q = 0.6$
**Iščemo:** the total distance $s$

:::formula
$s = h_0 + 2\,(h_1 + h_2 + h_3 + \dots)$, where $h_1 + h_2 + \dots = \dfrac{h_1}{1 - q}$
:::

**Rešitev:**

1. The first fall is $h_0 = 2\,\mathrm{m}$ long. The ball travels this section only once, downwards.
2. The ball travels every following height twice: up and then down. The heights of the rises are $h_1 = 0.6 \cdot 2\,\mathrm{m} = 1.2\,\mathrm{m}$, $h_2 = 0.6 \cdot 1.2\,\mathrm{m} = 0.72\,\mathrm{m}$ … This is a geometric series with $q = 0.6$.
3. Since $|q| < 1$, it has a sum: $h_1 + h_2 + \dots = \dfrac{1.2\,\mathrm{m}}{1 - 0.6} = \dfrac{1.2\,\mathrm{m}}{0.4} = 3\,\mathrm{m}$.
4. Total distance: $s = 2\,\mathrm{m} + 2 \cdot 3\,\mathrm{m} = 8\,\mathrm{m}$.
5. Answer: the ball travels $8\,\mathrm{m}$. A real ball comes to rest after finitely many bounces, but the last bounces are tiny, so $8\,\mathrm{m}$ is a very good approximation.

### Example 4: your turn – a recurring decimal

Write $0{,}\overline{36}$ as a fraction in its lowest terms.

**Podatki:** $0{,}\overline{36} = 0.363636\ldots$
**Iščemo:** the fraction equal to $0{,}\overline{36}$

:::formula
$0{,}\overline{36} = 0.36 + 0.0036 + 0.000036 + \dots$ and $S = \dfrac{a_1}{1 - q}$
:::

**Rešitev:**

1. The first term is $a_1 = 0.36$. Each following term is $100$ times smaller, so $q = 0.01$.
2. Since $|q| < 1$, the series converges.
3. Substitute into the formula, calculate and simplify the fraction. Then check:

:::premisli
What is $S = \dfrac{0.36}{1 - 0.01}$?
---
$S = \dfrac{0.36}{0.99} = \dfrac{36}{99} = \dfrac{4}{11}$. Check: $4 : 11 = 0.3636\ldots$
:::

## Pogoste napake

- **The formula without checking the common ratio.** “$1 + 2 + 4 + \dots = \frac{1}{1-2} = -1$.” A sum of positive numbers cannot be negative. The formula $S = \frac{a_1}{1-q}$ holds only for $|q| < 1$. So first check $|q|$, and only then calculate.
- **“Infinitely many terms, an infinite sum.”** This is Zeno's mistake. If $|q| < 1$, the terms shrink so fast that the partial sums are bounded. The series $\frac{1}{2} + \frac{1}{4} + \frac{1}{8} + \dots$ has the sum $1$.
- **The sign with a negative common ratio.** For $q = -\frac{1}{2}$ we have $1 - q = \frac{3}{2}$, not $\frac{1}{2}$. Anyone who mixes this up gets the sum $24$ in Example 2 instead of $8$. Substitute a negative $q$ in brackets.
- **The ratio upside down.** $q = \frac{a_1}{a_2}$ instead of $\frac{a_2}{a_1}$. For the series $6 + 2 + \dots$ you would get $q = 3$ and wrongly conclude that the series diverges. The common ratio is always “the next one divided by the previous one”.
- **The forgotten double section.** For the ball some people add $2 + 1.2 + 0.72 + \dots = \frac{2}{1 - 0.6} = 5\,\mathrm{m}$. The ball travels every height after a bounce twice, so the correct answer is $8\,\mathrm{m}$. First draw the path, then write the series.

## Povzetek

A **geometric series** has infinitely many terms:

$$a_1 + a_1 q + a_1 q^2 + \dots$$

**The $n$th partial sum:**

$$S_n = a_1 \cdot \frac{1 - q^n}{1 - q}$$

- The series **converges** if the sequence $S_n$ has a limit.
- For $a_1 \ne 0$ it converges exactly when $|q| < 1$.

**Sum** for $|q| < 1$:

$$S = \frac{a_1}{1 - q}$$

- For $|q| \ge 1$ (and $a_1 \ne 0$) the series **diverges** and has no sum; we must not use the formula.
- For negative $q$ the partial sums jump around the sum.
- Watch the sign in $1 - q$.
- **Uses**: Zeno's paradox, the path of a bouncing ball, recurring decimals as fractions.

## Ponovitev

**Formule**
- $q = \frac{a_2}{a_1}$ (learn by heart)
- $S_n = a_1 \cdot \frac{q^n - 1}{q - 1}$, $q \ne 1$ (formula sheet)
- Convergence for $a_1 \ne 0$ exactly when $|q| < 1$ (learn by heart)
- $S = \frac{a_1}{1 - q}$ for $|q| < 1$ (learn by heart)

**Postopek**
1. Write the series; for a ball first draw the path.
2. Find $a_1$ and $q = \frac{a_2}{a_1}$.
3. Check $|q| < 1$; otherwise the series diverges.
4. Calculate $S = \frac{a_1}{1 - q}$ and simplify the fraction.

**Pazi na**
- Use the formula $S = \frac{a_1}{1 - q}$ only for $|q| < 1$.
- Substitute a negative $q$ in brackets: for $q = -\frac{1}{2}$ we have $1 - q = \frac{3}{2}$.
- A ball travels every height after a bounce twice.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Write the recurring decimal $1.2\overline{7}$ as the sum of a geometric series, and then write it as a fraction in its lowest terms.

**Rešitev:**

1. $1.2\overline{7} = 1.2 + 0.07 + 0.007 + 0.0007 + \ldots$ From the second term on this is a geometric series with first term $0.07$ and common ratio $q = 0.1$.
2. Since $|q| < 1$, the series converges, and its sum is $\dfrac{0.07}{1 - 0.1} = \dfrac{0.07}{0.9} = \dfrac{7}{90}$.
3. We add: $1.2 + \dfrac{7}{90} = \dfrac{108}{90} + \dfrac{7}{90} = \dfrac{115}{90} = \dfrac{23}{18}$.
4. Answer: $1.2\overline{7} = \dfrac{23}{18}$.

**Točkovanje:** 1 mark for writing it with a geometric series (first term and common ratio), 1 mark for the sum of the series $\dfrac{7}{90}$, 1 mark for the fraction in its lowest terms $\dfrac{23}{18}$.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

The series $3 + 3(x - 2) + 3(x - 2)^2 + 3(x - 2)^3 + \ldots$ is given, where $x$ is a real number.

a) For which real numbers $x$ does the series converge? (2 marks)
b) Calculate the sum of the series for $x = \dfrac{3}{2}$. (2 marks)
c) For which $x$ is the sum of the series equal to $4$? (2 marks)
d) Is there an $x$ such that the sum of the series equals $1$? Justify your answer. (2 marks)

**Rešitev:**

1. a) For $x \ne 2$ this is a geometric series with first term $a_1 = 3$ and common ratio $q = x - 2$. It converges exactly when $|x - 2| < 1$, that is $-1 < x - 2 < 1$.
2. a) For $x = 2$ the series is $3 + 0 + 0 + \ldots$: all the partial sums equal $3$, so the series converges and has the sum $3$.
3. a) The series converges for $1 < x < 3$, that is for $x \in (1, 3)$, including $x = 2$.
4. b) For $x = \dfrac{3}{2}$ we have $q = -\dfrac{1}{2}$ and $|q| < 1$, so $S = \dfrac{3}{1 - \left(-\frac{1}{2}\right)} = \dfrac{3}{\frac{3}{2}} = 2$.
5. c) For $x \in (1, 3)$ the sum is $S = \dfrac{3}{1 - (x - 2)} = \dfrac{3}{3 - x}$ (also for $x = 2$, where $S = 3$). From the equation $\dfrac{3}{3 - x} = 4$ it follows that $3 - x = \dfrac{3}{4}$ and $x = \dfrac{9}{4}$.
6. c) We check the condition for convergence: $\dfrac{9}{4}$ lies in the interval $(1, 3)$, the common ratio is $q = \dfrac{1}{4}$, and the sum is $\dfrac{3}{3/4} = 4$.
7. d) The equation $\dfrac{3}{3 - x} = 1$ has the single solution $x = 0$. This does not lie in the interval $(1, 3)$: for $x = 0$ we have $q = -2$, the series diverges and has no sum.
8. Answer: a) the series converges for $1 < x < 3$; b) the sum is $2$; c) $x = \dfrac{9}{4}$; d) no, there is no such $x$.

**Točkovanje:** a) 1 mark for the common ratio $q = x - 2$ and the condition $|q| < 1$, 1 mark for the interval $(1, 3)$ (an interval without $x = 2$ does not earn this mark, because the series converges for $x = 2$ with the sum $3$); b) 1 mark for the common ratio $q = -\dfrac{1}{2}$, 1 mark for the sum $2$; c) 1 mark for the equation $\dfrac{3}{3 - x} = 4$, 1 mark for $x = \dfrac{9}{4}$; d) 1 mark for the solution of the equation $x = 0$, 1 mark for justifying that the series diverges for $x = 0$ (equivalently: for $1 < x < 3$ we have $3 - x < 2$, so the sum $\dfrac{3}{3 - x}$ is greater than $\dfrac{3}{2}$ and cannot be $1$).

### Oral question 1

:::premisli
How does a series differ from a sequence, and when do we say that a series converges?
---
A sequence is an ordered list of terms $a_1, a_2, a_3, \ldots$, while a series is an expression $a_1 + a_2 + a_3 + \ldots$ in which we add these terms to infinity. The sum of the first $n$ terms $S_n = a_1 + a_2 + \ldots + a_n$ is called the $n$th partial sum. The series converges if the sequence of partial sums $(S_n)$ has a limit $S$, which is called the sum of the series. If there is no such limit, the series diverges and has no sum.
:::

### Oral question 2

:::premisli
Derive the formula for the sum of a geometric series and state the condition under which it holds.
---
For $q \ne 1$, the $n$th partial sum of a geometric series is $S_n = a_1 \cdot \dfrac{1 - q^n}{1 - q}$. If $|q| < 1$, $q^n$ tends to $0$ as $n$ tends to infinity. So the partial sums converge to the sum $S = \dfrac{a_1}{1 - q}$. The formula holds only for $|q| < 1$; for $|q| \ge 1$ and $a_1 \ne 0$ the series diverges.
:::

### Oral question 3

:::premisli
Give an example of a divergent geometric series with a negative common ratio, and explain why it has no sum.
---
An example is the series $1 - 2 + 4 - 8 + \ldots$ with common ratio $q = -2$. Its partial sums are $1, -1, 3, -5, \ldots$ and they jump further and further up and down. So the sequence of partial sums has no limit and the series diverges. The formula $\dfrac{a_1}{1 - q}$ would give $\dfrac{1}{3}$, but we must not use it, because $|q| > 1$.
:::

## Drugače: Z analogijo

You have a bar of chocolate. You eat half. Then you eat half of what is left, then half of the new remainder, and so on.

After the first step you have eaten $\frac{1}{2}$, after the second $\frac{3}{4}$, after the third $\frac{7}{8}$ of the bar. Each time half of what was there before stays on the plate. The remainder shrinks towards zero, so the part you have eaten approaches the whole bar. It cannot be more than one bar, because you are always taking from the same one.

This is the series $\frac{1}{2} + \frac{1}{4} + \frac{1}{8} + \dots$ with $q = \frac{1}{2}$. The formula says the same: $\frac{1/2}{1 - 1/2} = 1$.

And what about $q \ge 1$? That is as if someone brought you a new bar every day, equally large or even larger. The amount you have eaten would grow without bound. The series converges only if the piece you add shrinks in proportion.

## Drugače: Bolj natančno

**Partial sum.** Let $S_n = a_1 + a_1 q + \dots + a_1 q^{n-1}$. We multiply by $q$: $q S_n = a_1 q + \dots + a_1 q^n$. Difference: $S_n - q S_n = a_1 - a_1 q^n$. For $q \ne 1$ it follows that $S_n = a_1 \cdot \frac{1 - q^n}{1 - q}$.

**Why $q^n \to 0$ for $|q| < 1$.** The sequence $x_n = |q|^n$ is decreasing ($x_{n+1} = |q|\,x_n \le x_n$) and bounded below by $0$. A monotonic and bounded sequence is convergent, say with limit $L$. From $x_{n+1} = |q|\,x_n$ we get $L = |q|\,L$ in the limit. Since $|q| \ne 1$, $L = 0$. So $S_n \to \frac{a_1}{1-q}$.

**Divergence for $|q| \ge 1$.** If $S_n \to S$, then also $S_{n-1} \to S$, so the terms $a_n = S_n - S_{n-1}$ would tend to $0$. But for $|q| \ge 1$ and $a_1 \ne 0$ we have $|a_n| = |a_1|\,|q|^{n-1} \ge |a_1| > 0$. A contradiction.

**How many terms are enough.** The error of a partial sum is $S - S_n = \frac{a_1 q^n}{1 - q}$. For Achilles after five sections: $\frac{100 \cdot 0.1^5}{0.9} \approx 0.0011\,\mathrm{m}$, which is approximately a millimetre.

**The trivial case.** If $a_1 = 0$, all the terms are $0$ and the sum is $0$ for every $q$. That is why we always add $a_1 \ne 0$ to the condition for divergence.

## Preveri se

? Which series is the odd one out, because it is the only one that has **no** sum?
- $9 + 3 + 1 + \dots$
~ Here $q = \frac{1}{3}$, so $|q| < 1$. The series converges, and the sum is $\frac{9}{1 - 1/3} = 13.5$.
- $10 - 5 + 2.5 - \dots$
~ Alternating signs do not mean divergence. $q = -\frac{1}{2}$, $|q| < 1$, the sum is $\frac{20}{3}$.
+ $1 - 1 + 1 - 1 + \dots$
- $0.5 + 0.05 + 0.005 + \dots$
~ Here $q = 0.1$; the series converges to $\frac{0.5}{0.9} = \frac{5}{9}$.
> For $1 - 1 + 1 - \dots$ we have $q = -1$, so $|q| = 1$. The partial sums $1, 0, 1, 0, \dots$ do not settle, so the series diverges.

? Why does a geometric series with $|q| < 1$ have a finite sum?
- Because it has finitely many terms.
~ A series has infinitely many terms. It is the sum that is finite, not the number of terms.
+ Because $q^n$ tends to $0$, so the partial sums approach the number $\frac{a_1}{1 - q}$.
- Because all its terms are positive.
~ Positive terms are not enough ($1 + 1 + 1 + \dots$ diverges), and a series with negative $q$ also converges.
- Because the first term is small enough.
~ The first term affects only the size of the sum. The common ratio $q$ decides about convergence.
> In $S_n = a_1 \cdot \frac{1 - q^n}{1 - q}$, for $|q| < 1$ the power $q^n$ tends to $0$, so $S_n$ tends to $\frac{a_1}{1 - q}$.

? (no calculator) What is the sum of the series $20 + 15 + 11.25 + \dots$?
= 80 | 0
~ 46.25 | That is only the sum of the three terms written down. The series continues to infinity.
~ 11.4 | That is $\frac{20}{1 + 0.75}$. The denominator is $1 - q$, not $1 + q$.
> $q = \frac{15}{20} = 0.75$, $S = \frac{20}{1 - 0.75} = \frac{20}{0.25} = 80$. The sum exists even though all the terms are positive and there are infinitely many of them: for $|q| < 1$ the partial sums are bounded (to think the opposite is Zeno's mistake).

? Rok calculated the sum of the series $3 + 6 + 12 + \dots$ like this: (1) $q = \frac{6}{3} = 2$; (2) $S = \frac{a_1}{1 - q}$; (3) $S = \frac{3}{1 - 2} = -3$. Which step is wrong?
- Step (1).
~ The common ratio is correct: $\frac{6}{3} = \frac{12}{6} = 2$.
+ Step (2): the formula holds only for $|q| < 1$, but here $q = 2$ and the series diverges.
- Step (3).
~ The calculation $\frac{3}{-1} = -3$ is correct. The mistake is earlier: we must not use the formula here at all.
- None, the sum really is $-3$.
~ A sum of positive numbers cannot be negative. The partial sums $3, 9, 21, \dots$ grow without bound.
> For $q = 2$ we have $|q| > 1$, so the series diverges. The formula $S = \frac{a_1}{1-q}$ does not hold here.

? We drop a tennis ball from a height of $1\,\mathrm{m}$. After each bounce it rises to half of the previous height. What distance (in metres) does it travel before it comes to rest?
= 3 m | 0.01
~ 2 | That is $\frac{1}{1 - 0.5}$. You forgot that the ball travels every height after a bounce twice, up and down.
~ 4 | Here the first fall is counted twice as well. The ball travels the first $1\,\mathrm{m}$ only downwards.
> First fall $1\,\mathrm{m}$, rises $0.5 + 0.25 + \dots = \frac{0.5}{1 - 0.5} = 1\,\mathrm{m}$, which the ball travels twice: $s = 1\,\mathrm{m} + 2 \cdot 1\,\mathrm{m} = 3\,\mathrm{m}$. So infinitely many bounces do not mean an infinite distance: the heights form a series with $q = 0.5$, which converges.

<<RACUN
vrednost: 0.07/(1-0.1) | 7/90
vrednost: 6/5+7/90 | 23/18
vrednost: 115/90 | 23/18
neenacba: abs(x-2)<1 | x | (1, 3)
vrednost: 3/(1-(-1/2)) | 2
vrednost: 3/(3-2) | 3
enako: 3/(1-(x-2)) | 3/(3-x)
resi: 3/(3-x)=4 | x | 9/4
vrednost: 3/(1-1/4) | 4
resi: 3/(3-x)=1 | x | 0
vrednost: 1-2+4-8 | -5
vrednost: 1/(1-(-2)) | 1/3
>>

:::simboli
a_1 | first term of the series | |
a_2, a_3, a_4 | second, third, fourth terms of the series | a_{n+1} = a_n \cdot q |
q | common ratio | q = \dfrac{a_{n+1}}{a_n} | | the series converges exactly when $|q| < 1$
n | number of terms added | |
S_n | the $n$th partial sum | S_n = a_1 \cdot \dfrac{1 - q^n}{1 - q} |
S | sum of the series | S = \dfrac{a_1}{1 - q} | | limit of the partial sums $S_n$
h_0 | initial height of the ball | | m
h_1, h_2, h_3 | heights of successive rises of the ball | h_{k+1} = q \cdot h_k | m
s | total distance of the ball | s = h_0 + 2\,(h_1 + h_2 + \dots) | m
:::
