---
izvirnik: 3de9ce4407b6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At concerts there are often tall, narrow towers of loudspeakers beside the stage. Such a tower sends sound mostly straight ahead; at the sides it is quieter. Acousticians describe how strong the sound is in a given direction, compared with the sound straight ahead, by the function

$$f(x) = \frac{\sin x}{x}$$

Here $x$ is a number that depends on the angle (in radians); the direction straight ahead is $x = 0$. The value $1$ means “just as strong as straight ahead”.

And now a paradox. Straight in front of the loudspeaker the sound is the strongest, you can hear that with your own ears. But when you substitute $x = 0$ into the formula, you get $\dfrac{\sin 0}{0} = \dfrac{0}{0}$, and the calculator reports an error. So the formula fails precisely in the direction that interests us most.

How can we find the value where we cannot calculate it? The answer is the **limit of a function**. In the next lessons you will use it to build the derivative, find the asymptotes of graphs and understand why we draw some functions “without lifting the pencil”.

## Razlaga

**1. One example from start to finish.** The formula does not work at $x = 0$, but for $x$ close to $0$ it works without any trouble. Let us calculate it closer and closer to zero, from both sides. Since $\sin(-x) = -\sin x$, we have $f(-x) = f(x)$, so the two columns are the same.

| $x$ | $f(x)$ | $f(-x)$ |
|---|---|---|
| $0.5$ | $0.958851$ | $0.958851$ |
| $0.1$ | $0.998334$ | $0.998334$ |
| $0.01$ | $0.999983$ | $0.999983$ |
| $0.001$ | $0.9999998$ | $0.9999998$ |

From both sides the values get closer and closer to the number $1$. The closer $x$ is to zero, the smaller the difference from $1$. We write:

$$\lim_{x \to 0} \frac{\sin x}{x} = 1$$

Read: “the limit of $\dfrac{\sin x}{x}$ as $x$ approaches $0$ is $1$”. The paradox is solved: straight ahead the sound has its full strength, the value $1$. The formula failed only at one single point, and the neighbourhood told us what is there.

**2. What a limit is in general.** The number $L$ is the **limit of the function** $f$ at the point $a$ if the values $f(x)$ come arbitrarily close to $L$ when $x$ comes close enough to $a$, where $x \ne a$. We write $\lim\limits_{x \to a} f(x) = L$.

In terms of sequences, which you already know: take any sequence $x_n$ that has the limit $a$ and no term equal to $a$. Then the sequence $f(x_n)$ has the limit $L$. Our table showed one such sequence: $0.1$; $0.01$; $0.001$ …

Pay attention to the condition $x \ne a$ in the definition. What does it mean for the point $a$ itself?

:::premisli
To the function $\dfrac{\sin x}{x}$ we add the rule $f(0) = 5$. A classmate says: “Now the limit as $x \to 0$ is equal to $5$, because the value there is $5$.” Is he right?
---
No, the limit is still $1$. The limit looks only at the values for $x \ne 0$, and these have not changed. Only the value at one point has changed. So the limit does not look at the value $f(a)$: it may exist or not, and it may also be completely different.
:::

**3. Left-hand and right-hand limits.** Sometimes the values approach one number from the left and another from the right. Example:

$$g(x) = \begin{cases} x, & x < 1 \\ x + 1, & x \ge 1 \end{cases}$$

As $x$ approaches $1$ from the left ($x < 1$), $g(x)$ approaches $1$. We write $\lim\limits_{x \to 1^-} g(x) = 1$ (the **left-hand limit**). From the right it approaches $2$: $\lim\limits_{x \to 1^+} g(x) = 2$ (the **right-hand limit**). The limit exists exactly when the left-hand and right-hand limits both exist and are equal. So $g$ has no limit at the point $1$.

**4. Rules for calculating.** Let $\lim\limits_{x \to a} f(x) = A$ and $\lim\limits_{x \to a} g(x) = B$. Then the limit of the sum is $A + B$, of the difference $A - B$, of the product $A \cdot B$ and of the quotient $\dfrac{A}{B}$, if $B \ne 0$. The rules are the same as for limits of sequences.

It follows that for a polynomial you get the limit simply by substituting. For example $\lim\limits_{x \to 2} (x^3 - 4x + 1) = 8 - 8 + 1 = 1$.

**5. The indeterminate form $\frac{0}{0}$.** If substituting gives $\dfrac{0}{0}$, this is not a number and not an answer. It is an **indeterminate form**: a sign that we must first rewrite the expression. The most common ways are:

- factorise the numerator and the denominator and cancel the common factor $(x - a)$; we may do this because $x \ne a$;
- with roots, multiply the numerator and the denominator, for example by $\sqrt{x} + 2$, to get a difference of squares in the numerator.

Only then do we substitute $x = a$.

**6. Limit at infinity and infinite limit.** Just as for the sequence $\frac{1}{n}$, we have $\lim\limits_{x \to \infty} \dfrac{1}{x} = 0$. For a quotient of polynomials we divide the numerator and the denominator by the highest power of $x$ in the denominator; all terms of the form $\dfrac{c}{x^n}$ approach $0$.

Sound helps again. The sound intensity of a point source with power $P$ at the distance $r$ is

$$I = \frac{P}{4\pi r^2}$$

As $r \to \infty$, $I \to 0$: far from the stage you can hardly hear the music. As $r \to 0$, $I$ grows beyond all bounds. We write $\lim\limits_{r \to 0} I = \infty$, which means that there is no finite limit. The graph has a vertical asymptote there, and the point is called a **pole**. (Right next to the source the model of course no longer holds, since a loudspeaker is not a point.)

:::premisli
You double the distance to the loudspeaker. By what factor does the intensity $I$ change? Predict, then check with the formula.
---
The intensity falls to a quarter. The distance is squared in the denominator: $(2r)^2 = 4r^2$, so the new intensity is $\dfrac{P}{4\pi \cdot 4r^2} = \dfrac{I}{4}$.
:::

**7. Continuity.** The function $f$ is **continuous** at the point $a$ if all of the following hold:

1. $f(a)$ exists,
2. $\lim\limits_{x \to a} f(x)$ exists,
3. $\lim\limits_{x \to a} f(x) = f(a)$.

In a picture: you can draw the graph around this point without lifting the pencil. If one condition fails, there is a **discontinuity** at $a$. You already know three types:

- **hole**: the limit exists but $f(a)$ does not (or is different), like $\dfrac{\sin x}{x}$ at $0$; we “patch” the hole by adding $f(0) = 1$;
- **jump**: the left-hand and right-hand limits are different, as for $g$ at the point $1$;
- **pole**: the values grow beyond all bounds, like $I$ at $r = 0$.

Polynomials, rational functions, roots, $\sin x$, $\cos x$, exponential and logarithmic functions are continuous wherever they are defined. So for them the limit at a point of the domain is simply the value of the function.

In the simulation below (“Limit and continuity of a function”) choose the function with a jump and reduce $h$ to $0.001$. Watch whether the values just to the left and just to the right of $x = 1$ agree. Then do the same for the hole.

**8. Intervals of continuity.** A function is **continuous on an interval** if it is continuous at every point of that interval. We find the intervals on which a given function is continuous in three steps:

1. Write down the domain: exclude the zeros of the denominator, require a non-negative radicand for an even root and a positive argument for a logarithm.
2. An elementary function is continuous on every interval that lies entirely in its domain.
3. If the function is given by several rules, check at every joining point, using the definition from block 7, whether the left-hand limit, the right-hand limit and the value agree.

At an endpoint that belongs to the interval, we compare the value only with the one-sided limit from inside the interval. That is why $\sqrt{x}$ is continuous on $[0, \infty)$, although the left-hand limit at $0$ does not exist.

For example, $f(x) = \dfrac{x + 1}{x^2 - 4}$ is not defined at $x = -2$ and $x = 2$, so it is continuous on the intervals $(-\infty, -2)$, $(-2, 2)$ and $(2, \infty)$. The zero of the numerator $x = -1$ is not a discontinuity; there we simply have $f(-1) = 0$.

## Rešeni primeri

### Example 1: cancelling with $\frac{0}{0}$

Calculate $\lim\limits_{x \to 3} \dfrac{x^2 - 9}{x - 3}$.

**Podatki:** the function $f(x) = \dfrac{x^2 - 9}{x - 3}$, the point $a = 3$
**Iščemo:** $\lim\limits_{x \to 3} f(x)$

:::formula
With $\frac{0}{0}$ we factorise and cancel: $x^2 - 9 = (x - 3)(x + 3)$, then substitute.
:::

**Rešitev:**

1. Substitute $x = 3$: the numerator is $9 - 9 = 0$, the denominator $3 - 3 = 0$. We get $\frac{0}{0}$, so we must rewrite the expression.
2. Factorise the numerator as a difference of squares: $\dfrac{(x - 3)(x + 3)}{x - 3}$.
3. Cancel $(x - 3)$; we may do this because in the limit $x \ne 3$. What is left is $x + 3$.
4. Substitute: $3 + 3 = 6$.
5. Answer: the limit is $6$, although the function is not defined at $x = 3$.

### Example 2: a limit at infinity

Calculate $\lim\limits_{x \to \infty} \dfrac{3x^2 - 5x}{6x^2 + 1}$.

**Podatki:** the function $f(x) = \dfrac{3x^2 - 5x}{6x^2 + 1}$, $x \to \infty$
**Iščemo:** $\lim\limits_{x \to \infty} f(x)$

:::formula
We divide the numerator and the denominator by $x^2$ and use $\lim\limits_{x \to \infty} \dfrac{c}{x^n} = 0$ for $n > 0$.
:::

**Rešitev:**

1. Substituting large $x$ gives “$\frac{\infty}{\infty}$”, which is also an indeterminate form.
2. Divide by $x^2$, the highest power in the denominator: $\dfrac{3 - \frac{5}{x}}{6 + \frac{1}{x^2}}$.
3. As $x \to \infty$, both $\frac{5}{x}$ and $\frac{1}{x^2}$ approach $0$.
4. What is left is $\dfrac{3}{6} = 0.5$.
5. Answer: the limit is $0.5$. The graph has the horizontal asymptote $y = 0.5$.

### Example 3 (Higher Level): a volume envelope without a pop

In a sound editing program a producer puts together the volume envelope of a tone (the relative volume $v$ as a function of the time $t$ in seconds):

$$v(t) = \begin{cases} \dfrac{t^2 + t - 6}{t - 2}, & 0 \le t < 2 \\[2mm] k \cdot t - 3, & t \ge 2 \end{cases}$$

If the envelope has a jump, the loudspeaker “pops” at that moment. For which value of the parameter $k$ is $v$ continuous at $t = 2$?

**Podatki:** $v(t) = \dfrac{t^2 + t - 6}{t - 2}$ for $0 \le t < 2$, $v(t) = k \cdot t - 3$ for $t \ge 2$, the point $t = 2\,\mathrm{s}$
**Iščemo:** the parameter $k$ for which $v$ is continuous at $t = 2$

:::formula
Continuity at $t = 2$: $\lim\limits_{t \to 2^-} v(t) = \lim\limits_{t \to 2^+} v(t) = v(2)$
:::

**Rešitev:**

1. The left-hand limit: substituting gives $\frac{0}{0}$, so we factorise $t^2 + t - 6 = (t - 2)(t + 3)$.
2. Cancel $(t - 2)$, which leaves $t + 3$, so $\lim\limits_{t \to 2^-} v(t) = 2 + 3 = 5$.
3. The right-hand part is a polynomial, so it is continuous: the right-hand limit is equal to $v(2) = 2k - 3$.
4. Without a jump they must be equal: $2k - 3 = 5$, hence $2k = 8$ and $k = 4$.
5. Check: $4 \cdot 2 - 3 = 5$, which agrees with the left-hand limit.
6. Answer: for $k = 4$ the envelope has no jump and the loudspeaker does not pop.

### Example 4: on which intervals is the function continuous

Find the intervals on which the function is continuous:

$$f(x) = \begin{cases} x + 2, & x \le 0 \\[2mm] \dfrac{x + 6}{3 - x}, & x > 0 \end{cases}$$

**Podatki:** $f(x) = x + 2$ for $x \le 0$, $f(x) = \dfrac{x + 6}{3 - x}$ for $x > 0$
**Iščemo:** the intervals on which $f$ is continuous

:::formula
An elementary function is continuous on its domain. At the joining point $a$: $\lim\limits_{x \to a^-} f(x) = \lim\limits_{x \to a^+} f(x) = f(a)$.
:::

**Rešitev:**

1. The left-hand part $x + 2$ is a polynomial, so $f$ is continuous on $(-\infty, 0)$.
2. The right-hand part is a rational function. The denominator $3 - x$ equals $0$ at $x = 3$, and this point lies in the region $x > 0$. There $f(3)$ does not exist, so $f$ is not continuous at $3$. On $(0, 3)$ and $(3, \infty)$ it is continuous.
3. As $x \to 3$, the numerator approaches $9$ and the denominator $0$: the absolute values of the function grow beyond all bounds, so this is a pole.
4. The joining point $x = 0$: the value is $f(0) = 0 + 2 = 2$, the left-hand limit is $2$ and the right-hand limit $\dfrac{0 + 6}{3 - 0} = 2$. All three agree, so $f$ is continuous at $0$.
5. Answer: $f$ is continuous on the intervals $(-\infty, 3)$ and $(3, \infty)$; the only discontinuity is the pole at $x = 3$.

### Example 5: your turn

Calculate $\lim\limits_{x \to 4} \dfrac{\sqrt{x} - 2}{x - 4}$.

**Podatki:** the function $f(x) = \dfrac{\sqrt{x} - 2}{x - 4}$, the point $a = 4$
**Iščemo:** $\lim\limits_{x \to 4} f(x)$

:::formula
We multiply the numerator and the denominator by $\sqrt{x} + 2$: $(\sqrt{x} - 2)(\sqrt{x} + 2) = x - 4$.
:::

**Rešitev:**

1. Substitute $x = 4$: $\sqrt{4} - 2 = 0$ and $4 - 4 = 0$. Again $\frac{0}{0}$.
2. Multiply the numerator and the denominator by $\sqrt{x} + 2$. The numerator becomes $x - 4$ and the fraction $\dfrac{x - 4}{(x - 4)(\sqrt{x} + 2)}$.
3. Cancel and substitute yourself, then check:

:::premisli
What is the limit?
---
After cancelling, $\dfrac{1}{\sqrt{x} + 2}$ is left. At $x = 4$: $\dfrac{1}{2 + 2} = \dfrac{1}{4} = 0.25$.
:::

## Pogoste napake

- **“$\frac{0}{0}$ is $0$” (or $1$).** Substituting in Example 1 gives $\frac{0}{0}$, but the limit is $6$. Such an expression is indeterminate: it does not tell you the result, only that the expression must be rewritten.
- **“The function is not defined there, so there is no limit.”** The limit looks at the neighbourhood of the point, not at the point itself. $\dfrac{\sin x}{x}$ is not defined at $0$, but the limit is $1$.
- **“The limit is simply $f(a)$.”** This is true only for continuous functions. For $g$ with the jump, $g(1) = 2$, but the left-hand limit is $1$. First check whether the function is continuous at the point.
- **Cancelling terms instead of factors.** “$\dfrac{x^2 - 9}{x - 3} = \dfrac{x^2}{x} - \dfrac{9}{3} = x - 3$” is wrong, because we may not split a fraction by the terms of the denominator. We cancel only factors: factorise first.
- **“$\frac{\infty}{\infty}$ is $1$.”** For $\dfrac{3x^2 - 5x}{6x^2 + 1}$ both parts grow, but for large $x$ the denominator is about twice as large as the numerator, so the limit is $0.5$. Divide by the highest power.

## Povzetek

**Limit:** as $x$ ($x \ne a$) approaches $a$, $f(x)$ approaches $L$:

$$\lim\limits_{x \to a} f(x) = L$$

- The value $f(a)$ does not affect the limit.
- The limit exists when the left-hand and right-hand limits are equal.
- The limit of a sum, difference, product and quotient (denominator $\ne 0$) is the sum, difference, product and quotient of the limits.
- $\frac{0}{0}$ and $\frac{\infty}{\infty}$ are **indeterminate forms**: factorise and cancel, multiply the numerator and the denominator by the conjugate when there are roots, divide by the highest power.

$$\lim\limits_{x \to 0} \frac{\sin x}{x} = 1$$

$$\lim\limits_{x \to \infty} \frac{1}{x} = 0$$

**Continuity:** $f$ is continuous at $a$ if $f(a)$ exists and is equal to the limit:

$$\lim\limits_{x \to a} f(x) = f(a)$$

- **Discontinuities:** hole, jump, pole.
- **Elementary functions** are continuous on their domain: there the limit is simply the value.
- **Intervals of continuity:** split the domain at the points where the function is not defined.
- For a function with several rules, check the joining points as well.

## Ponovitev

**Formule**
- $\lim\limits_{x \to 0} \frac{\sin x}{x} = 1$ (formula sheet)
- $\lim\limits_{x \to \infty} \frac{1}{x} = 0$ (learn by heart)
- The limit exists when the left-hand and right-hand limits are equal (learn by heart)
- Continuity at $a$: $\lim\limits_{x \to a} f(x) = f(a)$ (learn by heart)

**Postopek**
1. For an elementary function substitute $a$; if you get a number, that is the limit.
2. With $\frac{0}{0}$ factorise and cancel; with roots multiply the numerator and the denominator by the conjugate.
3. With $\frac{\infty}{\infty}$ divide by the highest power.
4. At a joining point compare the left-hand limit, the right-hand limit and $f(a)$.

**Pazi na**
- $\frac{0}{0}$ and $\frac{\infty}{\infty}$ are not $0$ or $1$: rewrite the expression.
- You cancel only factors, not terms: factorise first.
- The limit is $f(a)$ only for a continuous function; at a jump there is none.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Calculate $\lim\limits_{x \to 1} \dfrac{x^2 + 2x - 3}{x^2 - 1}$.

**Rešitev:**

1. Substitute $x = 1$: the numerator is $1 + 2 - 3 = 0$, the denominator $1 - 1 = 0$. We get the indeterminate form $\frac{0}{0}$, so we rewrite the expression.
2. Factorise: $x^2 + 2x - 3 = (x - 1)(x + 3)$ and $x^2 - 1 = (x - 1)(x + 1)$.
3. Cancel $(x - 1)$, which we may do because in the limit $x \ne 1$: what is left is $\dfrac{x + 3}{x + 1}$.
4. Substitute: $\dfrac{1 + 3}{1 + 1} = 2$.
5. Answer: the limit is $2$.

**Točkovanje:** 1 mark for factorising the numerator and the denominator, 1 mark for the simplified expression $\dfrac{x + 3}{x + 1}$, 1 mark for the result $2$.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

The function $f(x) = \dfrac{2x^2 - 8}{x^2 - x - 2}$ is given.

a) Write down the domain of the function $f$. (1 mark)
b) Calculate $\lim\limits_{x \to 2} f(x)$ and explain what kind of discontinuity $f$ has at $x = 2$. (3 marks)
c) Calculate the left-hand and right-hand limits of the function $f$ as $x \to -1$ and write down the equation of the vertical asymptote. (2 marks)
d) Calculate $\lim\limits_{x \to \infty} f(x)$ and write down the equation of the horizontal asymptote. (2 marks)

**Rešitev:**

1. a) Factorise the denominator: $x^2 - x - 2 = (x - 2)(x + 1)$. It equals $0$ at $x = 2$ and $x = -1$, so $D_f = \mathbb{R} \setminus \{-1, 2\}$.
2. b) At $x = 2$ the numerator $2 \cdot 4 - 8 = 0$ and the denominator are both equal to $0$, so we rewrite the expression. The numerator: $2x^2 - 8 = 2(x - 2)(x + 2)$. After cancelling $(x - 2)$, $\dfrac{2(x + 2)}{x + 1}$ is left.
3. b) $\lim\limits_{x \to 2} f(x) = \dfrac{2 \cdot 4}{3} = \dfrac{8}{3}$. The limit exists but the value $f(2)$ does not, so $f$ has a hole at $x = 2$; we patch it by adding $f(2) = \frac{8}{3}$.
4. c) For $x$ close to $-1$ we have $f(x) = \dfrac{2(x + 2)}{x + 1}$. The numerator approaches $2 \cdot 1 = 2 > 0$ and the denominator $0$. From the left $x + 1 < 0$, so $\lim\limits_{x \to -1^-} f(x) = -\infty$; from the right $x + 1 > 0$, so $\lim\limits_{x \to -1^+} f(x) = +\infty$.
5. c) There is a pole at $x = -1$; the vertical asymptote is $x = -1$.
6. d) Divide the numerator and the denominator by $x^2$: $\dfrac{2 - \frac{8}{x^2}}{1 - \frac{1}{x} - \frac{2}{x^2}}$. The fractions with $x$ in the denominator approach $0$, so the limit is $\dfrac{2}{1} = 2$.
7. Answer: a) $D_f = \mathbb{R} \setminus \{-1, 2\}$; b) the limit is $\frac{8}{3}$, there is a hole at $x = 2$; c) the left-hand limit is $-\infty$, the right-hand limit $+\infty$, the asymptote $x = -1$; d) the limit is $2$, the horizontal asymptote is $y = 2$.

**Točkovanje:** a) 1 mark for $D_f = \mathbb{R} \setminus \{-1, 2\}$; b) 1 mark for factorising and cancelling, 1 mark for the limit $\frac{8}{3}$, 1 mark for justifying that there is a hole at $x = 2$ (the limit exists, $f(2)$ does not); c) 1 mark for both one-sided limits and 1 mark for the asymptote $x = -1$; d) 1 mark for the limit $2$ and 1 mark for the asymptote $y = 2$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

Consider the function

$$f(x) = \begin{cases} \dfrac{\sin 2x}{x}, & x < 0 \\[2mm] \dfrac{b\,(\sqrt{x + 4} - 2)}{x}, & x > 0 \end{cases}$$

where $b$ is a real number. At the point $0$ the function is not yet defined.

a) Calculate $\lim\limits_{x \to 0^-} f(x)$. (2 marks)
b) Calculate $\lim\limits_{x \to 0^+} f(x)$; express the result in terms of $b$. (3 marks)
c) Determine $b$ and the value $f(0)$ so that $f$ is continuous at the point $0$. Justify using the definition of continuity. (3 marks)
d) For $b$ and $f(0)$ from c) write down where $f$ is continuous, and calculate $\lim\limits_{x \to \infty} f(x)$. (2 marks)

**Rešitev:**

1. a) For $x < 0$ multiply and divide the fraction by $2$: $\dfrac{\sin 2x}{x} = 2 \cdot \dfrac{\sin 2x}{2x}$. Now the denominator contains the same angle $2x$ as the sine. As $x \to 0$, also $2x \to 0$, so by the known limit $\lim\limits_{x \to 0} \dfrac{\sin x}{x} = 1$, with $2x$ in place of $x$, the fraction $\dfrac{\sin 2x}{2x}$ approaches $1$. ($\dfrac{\sin 2x}{x}$ itself does not approach $1$, because the angle in the sine ($2x$) is not equal to the denominator ($x$).)
2. a) $\lim\limits_{x \to 0^-} f(x) = 2 \cdot 1 = 2$.
3. b) Substituting gives $\frac{0}{0}$, so we multiply the numerator and the denominator by $\sqrt{x + 4} + 2$: $\dfrac{b\,(\sqrt{x + 4} - 2)(\sqrt{x + 4} + 2)}{x\,(\sqrt{x + 4} + 2)} = \dfrac{b\,(x + 4 - 4)}{x\,(\sqrt{x + 4} + 2)}$.
4. b) Cancel $x$ (in the limit $x \ne 0$): what is left is $\dfrac{b}{\sqrt{x + 4} + 2}$.
5. b) $\lim\limits_{x \to 0^+} f(x) = \dfrac{b}{\sqrt{4} + 2} = \dfrac{b}{4}$.
6. c) $f$ is continuous at $0$ if $f(0)$ is defined, the limit at $0$ exists (the left-hand and right-hand limits are equal) and it is equal to $f(0)$.
7. c) From $\dfrac{b}{4} = 2$ it follows that $b = 8$. Then $\lim\limits_{x \to 0} f(x) = 2$, so we must have $f(0) = 2$.
8. d) For $x < 0$, $f$ is a quotient of continuous functions with a non-zero denominator, and likewise for $x > 0$ (the root is defined for $x \ge -4$). At the point $0$, $f$ is continuous by c), so it is continuous on the whole of $\mathbb{R}$.
9. d) For $x > 0$ we have $f(x) = \dfrac{8}{\sqrt{x + 4} + 2}$. The denominator grows beyond all bounds, so $\lim\limits_{x \to \infty} f(x) = 0$.
10. Answer: the left-hand limit is $2$, the right-hand limit $\frac{b}{4}$; $f$ is continuous at $0$ for $b = 8$ and $f(0) = 2$; it is then continuous on $\mathbb{R}$, and its limit at infinity is $0$.

**Točkovanje:** a) 1 mark for writing it with $\dfrac{\sin 2x}{2x}$ (using $\lim\limits_{x \to 0} \frac{\sin x}{x} = 1$ for the angle $2x$) and 1 mark for the result $2$; b) 1 mark for multiplying the numerator and the denominator by $\sqrt{x + 4} + 2$, 1 mark for the simplified expression $\dfrac{b}{\sqrt{x + 4} + 2}$, 1 mark for $\dfrac{b}{4}$; c) 1 mark for the continuity condition (left-hand limit = right-hand limit = $f(0)$), 1 mark for $b = 8$, 1 mark for $f(0) = 2$; d) 1 mark for continuity on $\mathbb{R}$ with a justification and 1 mark for the limit $0$.

### Oral question 1

:::premisli
When is the function $f$ continuous at the point $a$? List the conditions and describe three types of discontinuity.
---
The function $f$ is continuous at the point $a$ if the value $f(a)$ is defined, the limit $\lim\limits_{x \to a} f(x)$ exists and it is equal to $f(a)$. If any of the conditions is not met, $f$ has a discontinuity at the point $a$. At a hole the limit exists, but the value $f(a)$ does not exist or is different from the limit. At a jump the left-hand and right-hand limits are different, and at a pole the absolute values of the function grow beyond all bounds as $x$ approaches $a$.
:::

### Oral question 2

:::premisli
Explain the difference between the limit of a function at infinity and an infinite limit, and give an example of each.
---
A limit at infinity tells us which number the values $f(x)$ approach as $x$ grows beyond all bounds, for example $\lim\limits_{x \to \infty} \frac{1}{x} = 0$. If this limit is the number $L$, the graph has the horizontal asymptote $y = L$. An infinite limit, however, means that the values $f(x)$ grow beyond all bounds as $x$ approaches a finite point $a$, for example $\lim\limits_{x \to 0} \frac{1}{x^2} = \infty$. In that case there is no finite limit, and the graph has a pole and a vertical asymptote at $x = a$.
:::

### Oral question 3

:::premisli
(Higher Level) Prove that the limit of the function $\frac{\sin x}{x}$ as $x$ approaches $0$ is equal to $1$.
---
For $0 < x < \frac{\pi}{2}$ we compare the areas of two triangles and a circular sector on the unit circle, which gives $\sin x < x < \tan x$. We divide the inequalities by the positive $\sin x$ and take reciprocals, which gives $\cos x < \frac{\sin x}{x} < 1$. Since $\frac{\sin x}{x}$ is an even function, the same inequality also holds for $-\frac{\pi}{2} < x < 0$. As $x \to 0$, $\cos x \to 1$, so the fraction is squeezed between two functions with the limit $1$, and by the sandwich theorem it has the limit $1$ itself.
:::

## Drugače: Z analogijo

Imagine a violin recording with a scratch lasting a fraction of a second: a single sound sample is missing. A sound editing program easily replaces it. It looks at the samples just before the scratch and just after it, and if both approach the same value, it inserts that value. That is exactly what a limit is: a value determined by the neighbourhood, even when the point itself is missing. Such a scratch is a **hole** that we patch.

It is different when a musician suddenly jumps to another note in the middle of a note. The samples on the left approach one value, those on the right another. No “repaired” value makes the transition smooth. This is a **jump**: the left-hand and right-hand limits differ.

The third possibility is a microphone that you bring close to a loudspeaker, so that it starts to whistle louder and louder, without limit. This is like a **pole**: the values grow beyond all bounds and no number patches the hole.

## Drugače: Bolj natančno

We can write “arbitrarily close” and “close enough” with the numbers $\varepsilon$ and $\delta$. $\lim\limits_{x \to a} f(x) = L$ means: for every $\varepsilon > 0$ there is a $\delta > 0$ such that $0 < |x - a| < \delta$ implies $|f(x) - L| < \varepsilon$.

In words: no matter how narrow a band $\varepsilon$ around $L$ you demand, you can find a band $\delta$ around $a$ so narrow that there (except perhaps at $a$) all the values of the function lie in your band.

Example: $\lim\limits_{x \to 3} (2x + 1) = 7$. We have $|2x + 1 - 7| = 2\,|x - 3|$. If we choose $\delta = \dfrac{\varepsilon}{2}$, then $|x - 3| < \delta$ implies $|2x + 1 - 7| < 2 \cdot \dfrac{\varepsilon}{2} = \varepsilon$.

Why is $\lim\limits_{x \to 0} \dfrac{\sin x}{x} = 1$ really true, not just in the table? On the unit circle, for $0 < x < \frac{\pi}{2}$, we compare the areas of two triangles and a sector: $\sin x < x < \tan x$. We divide by $\sin x$ and take reciprocals: $\cos x < \dfrac{\sin x}{x} < 1$. The fraction is an even function, so the same holds for $-\frac{\pi}{2} < x < 0$. Since $\cos x \to 1$, the fraction is “squeezed” between two functions with the limit $1$, so it has the limit $1$ itself (the sandwich theorem).

## Preveri se

? A producer is checking the volume envelope $v(t)$ at the moment $t = 2$. When is $v$ continuous at $t = 2$?
- When $v(2)$ is defined.
~ A defined value is not enough: a function with a jump has $v(2)$, and it still pops.
- When the left-hand limit at $t = 2$ exists.
~ The right-hand limit may be different; then there is no limit and we have a jump.
+ When $v(2)$ exists and $\lim\limits_{t \to 2} v(t) = v(2)$.
- When $v(2) = 0$.
~ The value $0$ has nothing to do with continuity; what matters is that the limit and the value agree.
> Continuity requires all three: the value exists, the limit exists, and the two are equal.

? Put the limits in order from the smallest to the largest: $A = \lim\limits_{x \to \infty} \dfrac{2x + 1}{x - 3}$, $B = \lim\limits_{x \to 0} \dfrac{\sin x}{x}$, $C = \lim\limits_{x \to 2} \dfrac{x^2 - 4}{x - 2}$.
- $C < B < A$
~ You get this if you calculate $C$ as $\frac{0}{0} = 0$. After factorising, $C = 2 + 2 = 4$.
- $A = B < C$
~ You get this if you take $\frac{\infty}{\infty} = 1$. After dividing by $x$, $A = 2$.
+ $B < A < C$
> $B = 1$, $A = \dfrac{2}{1} = 2$ (dividing by $x$), $C = 4$ (factorising $(x - 2)(x + 2)$).

? What happens to the values $f(x) = \dfrac{1}{(x - 1)^2}$ as $x$ approaches $1$ from both sides?
- They approach $0$.
~ It is the denominator that approaches $0$, not the fraction. Dividing by a smaller and smaller positive number gives a larger and larger number.
- From the left they go to $-\infty$, from the right to $+\infty$.
~ This is true for $\dfrac{1}{x - 1}$. A square is always positive, so $f(x) > 0$ on both sides.
+ They grow beyond all bounds; there is a pole at $x = 1$.
- We cannot say anything, because $f(1)$ does not exist.
~ The limit looks at the values near the point, and these exist.
> The denominator is positive and approaches $0$, so $f(x)$ grows beyond all bounds: $\lim\limits_{x \to 1} f(x) = \infty$, vertical asymptote $x = 1$.

? (no calculator) What is $\lim\limits_{x \to -2} \dfrac{x^2 + 5x + 6}{x + 2}$?
= 1 | 0
~ 0 | Substituting gives $\frac{0}{0}$, which is not $0$ but an indeterminate form. Factorise the expression first.
> $x^2 + 5x + 6 = (x + 2)(x + 3)$; after cancelling, $x + 3$ is left, and at $x = -2$ this is $1$. The limit exists, although the denominator at $x = -2$ is equal to $0$: the limit does not look at the point $-2$ itself but at its neighbourhood.

? After an amplifier is switched on, the relative volume in the hall changes according to the formula $v(t) = \dfrac{12t^2 + 5}{4t^2 + 5}$. Which value does the volume approach as $t \to \infty$?
= 3 | 0
~ 1 | That is $\frac{\infty}{\infty} = 1$, which is not true. (The volume has the value $1$ when the amplifier is switched on, at $t = 0$.)
~ 12 | You must also take into account the leading coefficient of the denominator, $4$.
> We divide by $t^2$: $\dfrac{12 + \frac{5}{t^2}}{4 + \frac{5}{t^2}} \to \dfrac{12}{4} = 3$. The numerator does grow beyond all bounds, but so does the denominator; both grow like $t^2$, so the fraction is bounded.

? On which intervals is the function $f(x) = \dfrac{x + 1}{x^2 - 4x}$ continuous?
- $(-\infty, -1)$ and $(-1, \infty)$
~ A zero of the numerator is not a discontinuity: there we simply have $f(-1) = 0$. The function is not defined at the zeros of the denominator.
- $(-\infty, 4)$ and $(4, \infty)$
~ The denominator is $x(x - 4)$, so it has two zeros: the function is not defined at $x = 0$ either.
+ $(-\infty, 0)$, $(0, 4)$ and $(4, \infty)$
- On the whole of $\mathbb{R}$, because it is a rational function.
~ A rational function is continuous only on its domain, and the zeros of the denominator do not belong to it.
> $x^2 - 4x = x(x - 4)$ equals $0$ at $x = 0$ and $x = 4$. Elsewhere $f$ is a rational function with a non-zero denominator, so it is continuous on $(-\infty, 0)$, $(0, 4)$ and $(4, \infty)$.

<<RACUN
limita: (x^2+2*x-3)/(x^2-1) | x | 1 | 2
enako: (2*x^2-8)/(x^2-x-2) | 2*(x+2)/(x+1)
limita: (2*x^2-8)/(x^2-x-2) | x | 2 | 8/3
limita: (2*x^2-8)/(x^2-x-2) | x | oo | 2
limita: sin(2*x)/x | x | 0 | 2
limita: (sqrt(x+4)-2)/x | x | 0 | 1/4
limita: 8*(sqrt(x+4)-2)/x | x | 0 | 2
limita: 8*(sqrt(x+4)-2)/x | x | oo | 0
resi: 3-x=0 | x | 3
limita: (x+6)/(3-x) | x | 0 | 2
resi: x^2-4*x=0 | x | 0, 4
resi: x^2-4=0 | x | -2, 2
>>

:::simboli
f | function |  |  | in the introduction, the relative strength of the sound in the direction $x$: $f(x) = \dfrac{\sin x}{x}$
x | independent variable (for the loudspeaker it depends on the angle) |  |  | in radians for $\sin x$
a | the point that $x$ approaches |  |  |
L | limit of a function |  |  |
g | function with a jump at $x = 1$ |  |  |
I | sound intensity | I = \dfrac{P}{4\pi r^2} | W/m^2 |
P | power of the sound source |  | W |
r | distance from the source |  | m |
v | relative volume (envelope) |  | – |
t | time |  | s |
k | parameter of the envelope |  | s^{-1} |
c | constant in the numerator |  |  |
b | real parameter in the rule of the function |  |  |
n | natural number: index of a term of a sequence or an exponent |  |  |
\pi | the number pi |  |  | $\pi \approx 3.14$
:::
