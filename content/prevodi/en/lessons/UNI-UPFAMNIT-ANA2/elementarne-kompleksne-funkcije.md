---
izvirnik: 691f03e46ba3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nina runs an online shop with ski equipment. An analyst leaves her a model of the monthly sales in thousands of euros:

$$P(t) = 50 + \operatorname{Re}\big(20\,e^{i\pi t/6}\big),$$

where $t$ is the number of months since January. By Friday Nina has to order the stock for May and July. At first she reasons: “The exponential function is always positive. So the sales are always above €$50$ thousand and I can order the same as in winter.”

If she ordered like that, she would be left with a full warehouse in summer. The mistake is not in the model but in Nina's idea of what $e$ to a complex power is. The complex exponential function describes everything that repeats: seasonal sales, alternating current, oscillations, waves. With it, trigonometry turns into calculating with powers.

## Razlaga

**The temptation: “$e^{z}$ is simply $e$ multiplied by itself $z$ times.”** For $z = 3$ this works. For $z = \tfrac12$ we still understand it as a root. But for $z = i$ the sentence “multiply $e$ by itself $i$ times” has no meaning at all. Nina carried the rule “$e^{x} > 0$” over into a world where nobody has proved it. We need a definition that does not speak of repeated multiplication.

**The correction: a definition by a series.** From the previous lesson you know that for real $x$

$$e^{x} = \sum_{n=0}^{\infty} \frac{x^{n}}{n!}$$

and that this series has radius of convergence $\infty$. We can also substitute a complex number $z$ into the series. Because the series $\sum |z|^{n}/n!$ converges (its sum is $e^{|z|}$), the series $\sum z^{n}/n!$ converges absolutely. So we define the **complex exponential function**

$$e^{z} = \exp z = \sum_{n=0}^{\infty} \frac{z^{n}}{n!}, \qquad z \in \mathbb{C}.$$

On the real axis it agrees with the old function, elsewhere it is new.

**What happens at $z = ix$.** The powers of the number $i$ repeat with period $4$:

| $n$ | $i^{n}$ | $n$ | $i^{n}$ |
|---|---|---|---|
| $0$ | $1$ | $4$ | $1$ |
| $1$ | $i$ | $5$ | $i$ |
| $2$ | $-1$ | $6$ | $-1$ |
| $3$ | $-i$ | $7$ | $-i$ |

In the series for $e^{ix}$ the even terms are real with alternating signs, and the odd ones are imaginary:

$$e^{ix} = \Big(1 - \frac{x^{2}}{2!} + \frac{x^{4}}{4!} - \dots\Big)$$

$$\qquad + \, i\Big(x - \frac{x^{3}}{3!} + \frac{x^{5}}{5!} - \dots\Big).$$

You recognise the Taylor series of cosine and sine. This gives **Euler's formula**

$$e^{ix} = \cos x + i \sin x, \qquad x \in \mathbb{R}.$$

Rearranging the terms is allowed, because the series converges absolutely.

**The picture: a point on the unit circle.** In the complex plane $\cos x + i\sin x$ is a point on the circle of radius $1$ that makes an angle $x$ (in radians) with the real axis. As $x$ grows, the point $e^{ix}$ runs around the circle in the positive direction:

| $x$ | $e^{ix}$ |
|---|---|
| $0$ | $1$ |
| $\pi/2$ | $i$ |
| $\pi$ | $-1$ |
| $3\pi/2$ | $-i$ |
| $2\pi$ | $1$ |

Here Nina's mistake is plain to see: $e^{ix}$ does not grow, it goes round in a circle. Its absolute value is always $|e^{ix}| = \sqrt{\cos^{2}x + \sin^{2}x} = 1$.

:::premisli
In which month $t$ is the point $e^{i\pi t/6}$ at the left end of the circle, and what are the sales in Nina's shop then?
---
At $t = 6$ (July), since the angle is then $\pi$ and $e^{i\pi} = -1$. The sales are $P(6) = 50 + 20 \cdot (-1) = 30$ thousand euros, so below $50$, not above.
:::

**A general exponent.** For the exponential function the addition theorem $e^{z+w} = e^{z}e^{w}$ holds for all $z, w \in \mathbb{C}$. We prove it by multiplying two absolutely convergent series and using the binomial formula. For $z = x + iy$ we therefore get

$$e^{x+iy} = e^{x}\,(\cos y + i \sin y).$$

The real part of the exponent determines the **magnitude**, $|e^{z}| = e^{\operatorname{Re} z}$. The imaginary part determines the **direction**: the angle of the number $e^{z}$ is $\operatorname{Im} z$. Two properties follow from this:

- $e^{z} \neq 0$ for every $z$, because $e^{x} > 0$.
- $e^{z + 2\pi i} = e^{z}$: the function is **periodic with period $2\pi i$**, so it is not injective.

:::premisli
Find all the solutions of the equation $e^{z} = 1$ in $\mathbb{C}$. How many of them lie on the real axis? Make a prediction before you read on.
---
Infinitely many. From $e^{x}(\cos y + i\sin y) = 1$ it follows that $e^{x} = 1$ and that the angle $y$ is a multiple of $2\pi$. The solutions are $z = 2k\pi i$, $k \in \mathbb{Z}$. On the real axis the only solution was $z = 0$.
:::

**Cosine and sine of a complex number.** If we write Euler's formula for $x$ and $-x$ and then add or subtract, we get

$$\cos z = \frac{e^{iz} + e^{-iz}}{2}, \qquad \sin z = \frac{e^{iz} - e^{-iz}}{2i}.$$

We take these two formulas as the definition for complex $z$. They agree with the Taylor series. Careful: the complex cosine is not bounded: $\cos i = \dfrac{e^{-1} + e}{2} \approx 1.543$ is already greater than $1$, and $\cos(iy) = \dfrac{e^{-y} + e^{y}}{2}$ grows beyond all bounds as $y$ grows.

**Logarithm.** Because $\exp$ is not injective, the equation $e^{w} = z$ for $z \neq 0$ has infinitely many solutions: $w = \ln|z| + i(\varphi + 2k\pi)$, where $\varphi$ is the angle of the number $z$. The complex logarithm is therefore multivalued: every $z \neq 0$ has infinitely many logarithms. For calculations we choose one branch (one choice of $k$), usually the one with $\varphi \in (-\pi, \pi]$.

## Rešeni primeri

### Example 1 (easier): values of the exponential function

Calculate $e^{i\pi/3}$, $e^{2 + i\pi/2}$ and $e^{\ln 2 + i\pi/4}$ in the form $a + bi$.

**Podatki:** $z_1 = i\pi/3$, $z_2 = 2 + i\pi/2$, $z_3 = \ln 2 + i\pi/4$
**Iščemo:** $e^{z_1}$, $e^{z_2}$, $e^{z_3}$ in the form $a + bi$

:::formula
$e^{x+iy} = e^{x}(\cos y + i\sin y)$
:::

**Rešitev:**

1. For $z_1$ we have $x = 0$, so $e^{i\pi/3} = \cos\frac{\pi}{3} + i\sin\frac{\pi}{3} = \frac12 + \frac{\sqrt3}{2}i \approx 0.5 + 0.866i$.
2. For $z_2$ we have $\cos\frac{\pi}{2} = 0$ and $\sin\frac{\pi}{2} = 1$, so $e^{2+i\pi/2} = e^{2}\,i \approx 7.389\,i$. The number lies on the imaginary axis, because the angle is a right angle.
3. For $z_3$ we have $e^{\ln 2} = 2$, so $e^{z_3} = 2\big(\frac{\sqrt2}{2} + \frac{\sqrt2}{2}i\big) = \sqrt2 + \sqrt2\,i \approx 1.414 + 1.414i$.
4. Answer: $e^{i\pi/3} \approx 0.5 + 0.866i$, $e^{2+i\pi/2} = e^{2} i$, $e^{\ln 2 + i\pi/4} = \sqrt2 + \sqrt2\,i$.

### Example 2: the addition formula for cosine without drawing

Use Euler's formula to derive the formula for $\cos(a + b)$, where $a, b \in \mathbb{R}$.

**Podatki:** $a, b \in \mathbb{R}$; we have $e^{i(a+b)} = e^{ia}e^{ib}$
**Iščemo:** $\cos(a+b)$ expressed in terms of $\cos a$, $\sin a$, $\cos b$, $\sin b$

:::formula
$e^{ix} = \cos x + i\sin x$ and $e^{z+w} = e^{z}e^{w}$
:::

**Rešitev:**

1. Left-hand side: $e^{i(a+b)} = \cos(a+b) + i\sin(a+b)$.
2. Right-hand side: $(\cos a + i\sin a)(\cos b + i\sin b)$. We multiply out and use $i^{2} = -1$:
   $= (\cos a\cos b - \sin a\sin b) + i(\sin a\cos b + \cos a\sin b)$.
3. Two complex numbers are equal exactly when their real and imaginary parts agree. The real parts give
   $\cos(a+b) = \cos a\cos b - \sin a\sin b$.
4. Answer: we have obtained the addition formula for cosine; the imaginary parts also give the one for sine.

### Example 3 (harder): Nina's orders

Let us return to the model $P(t) = 50 + \operatorname{Re}\big(20\,e^{i\pi t/6}\big)$ in thousands of euros, where $t = 0$ is January. What are the expected sales in May? In which month are the sales lowest, and what are they?

**Podatki:** $P(t) = 50 + \operatorname{Re}(20\,e^{i\pi t/6})$ (thousands of €), May is $t = 4$
**Iščemo:** $P(4)$, and the $t$ at which $P$ is smallest, and the value of $P$ there

:::formula
$\operatorname{Re}\big(e^{iy}\big) = \cos y$, so $P(t) = 50 + 20\cos\dfrac{\pi t}{6}$
:::

**Rešitev:**

1. With Euler's formula we write the model without complex numbers: $P(t) = 50 + 20\cos\frac{\pi t}{6}$.
2. May: $\frac{\pi \cdot 4}{6} = \frac{2\pi}{3}$ and $\cos\frac{2\pi}{3} = -\frac12$. So $P(4) = 50 + 20 \cdot (-0.5) = 40$.
3. We get the smallest value when the cosine is equal to $-1$, that is when the point $e^{i\pi t/6}$ is at the left end of the circle: $\frac{\pi t}{6} = \pi$, $t = 6$.
4. $P(6) = 50 - 20 = 30$.
5. Answer: in May Nina expects €$40$ thousand, and the least in July, €$30$ thousand. The stock for summer must be smaller than the winter stock.

### Example 4: your turn

Solve the equation $e^{z} = -2$ in $\mathbb{C}$.

**Podatki:** $e^{z} = -2$, $z = x + iy$
**Iščemo:** all the solutions $z$

:::formula
$|e^{z}| = e^{x}$, the angle of the number $e^{z}$ is $y$
:::

**Rešitev:**

1. The absolute values must agree: $e^{x} = |-2| = 2$, so $x = \ln 2$.
2. The number $-2$ lies on the negative real axis, its angle is $\pi$.
3. Now write down the condition for $y$ and all the solutions, then check:

:::premisli
Which $y$ are allowed, and what are all the solutions?
---
The angle is determined up to a multiple of $2\pi$: $y = \pi + 2k\pi$. The solutions are $z = \ln 2 + i(2k+1)\pi$, $k \in \mathbb{Z}$, for example $\ln 2 + i\pi \approx 0.693 + 3.142i$.
:::

## Pogoste napake

- **“$e^{z}$ is always positive.”** This is true only for real $z$. Nina's case: $e^{i\pi} = -1$. For a complex exponent only the absolute value $|e^{z}| = e^{\operatorname{Re} z}$ is positive.
- **Adding instead of multiplying.** Anyone who writes $e^{x+iy} = e^{x} + e^{iy}$ is confusing the rule for powers with a rule for sums. The correct form is $e^{x+iy} = e^{x}e^{iy}$.
- **Angles in degrees.** Euler's formula comes from the Taylor series, and those hold only for radians. $e^{i\cdot 90}$ is not $i$; the correct form is $e^{i\pi/2} = i$.
- **“$|e^{z}| = e^{|z|}$.”** The magnitude is determined only by the real part. For example $|e^{3i}| = 1$, not $e^{3}$.
- **One solution of the equation $e^{z} = w$ ($w \neq 0$).** Because $\exp$ is periodic with period $2\pi i$, there are infinitely many solutions, all differing by $2k\pi i$.

## Povzetek

- We define the complex exponential function by the series $e^{z} = \sum z^{n}/n!$, which converges for all $z \in \mathbb{C}$.
- Euler's formula: $e^{ix} = \cos x + i\sin x$; the point $e^{ix}$ lies on the unit circle at the angle $x$ (radians). In particular $e^{i\pi} = -1$.
- $e^{x+iy} = e^{x}(\cos y + i\sin y)$, $|e^{z}| = e^{\operatorname{Re} z}$, $e^{z+w} = e^{z}e^{w}$.
- $e^{z} \neq 0$, the function is periodic with period $2\pi i$; the logarithm is therefore multivalued.
- $\cos z = \frac{e^{iz}+e^{-iz}}{2}$, $\sin z = \frac{e^{iz}-e^{-iz}}{2i}$; for complex $z$ they are not bounded.

## Za izpit

You must be able to state:
- the definition $e^{z} = \sum_{n=0}^{\infty} \frac{z^{n}}{n!}$ for $z \in \mathbb{C}$, and why the series converges absolutely for every $z$;
- Euler's formula $e^{ix} = \cos x + i\sin x$ with its derivation from the series (powers of the number $i$, separating the even and odd terms, why the rearrangement is allowed);
- the addition theorem $e^{z+w} = e^{z}e^{w}$ and its consequences: $e^{x+iy} = e^{x}(\cos y + i\sin y)$, $|e^{z}| = e^{\operatorname{Re} z}$, $e^{z} \neq 0$, period $2\pi i$;
- the definitions $\cos z = \frac{e^{iz}+e^{-iz}}{2}$ and $\sin z = \frac{e^{iz}-e^{-iz}}{2i}$, and why they are not bounded for complex $z$;
- all the solutions of the equation $e^{w} = z$ for $z \neq 0$: $w = \ln|z| + i(\varphi + 2k\pi)$, and what it means that the logarithm is multivalued.

### Task 1

Find all the solutions of the equation $\cos z = 2$ in $\mathbb{C}$. Write the solutions in the form $x + iy$ and check one of them by direct calculation.

**Rešitev:**

1. By definition $\cos z = \dfrac{e^{iz} + e^{-iz}}{2}$. Let $w = e^{iz}$; because $e^{iz} \neq 0$, we have $e^{-iz} = \dfrac{1}{w}$. The equation becomes $w + \dfrac{1}{w} = 4$.
2. We multiply by $w$: $w^{2} - 4w + 1 = 0$, so $w = \dfrac{4 \pm \sqrt{12}}{2} = 2 \pm \sqrt3$. Both values are positive real numbers: $2 + \sqrt3 \approx 3.732$ and $2 - \sqrt3 \approx 0.268$.
3. Because $(2+\sqrt3)(2-\sqrt3) = 4 - 3 = 1$, we have $2 - \sqrt3 = \dfrac{1}{2+\sqrt3}$ and $\ln(2-\sqrt3) = -\ln(2+\sqrt3)$.
4. We solve $e^{iz} = w$. The number $w$ is positive, its angle is $0$, so $iz = \ln w + 2k\pi i$, $k \in \mathbb{Z}$. We divide by $i$ (using $\frac{1}{i} = -i$): $z = 2k\pi - i\ln w$.
5. For $w = 2 + \sqrt3$ we get $z = 2k\pi - i\ln(2+\sqrt3)$, and for $w = 2 - \sqrt3$ we get $z = 2k\pi + i\ln(2+\sqrt3)$.
6. Check for $z = i\ln(2+\sqrt3)$: $e^{iz} = e^{-\ln(2+\sqrt3)} = 2 - \sqrt3$ and $e^{-iz} = 2 + \sqrt3$, so $\cos z = \dfrac{(2-\sqrt3) + (2+\sqrt3)}{2} = 2$.
7. Answer: $z = 2k\pi \pm i\ln(2+\sqrt3)$, $k \in \mathbb{Z}$, where $\ln(2+\sqrt3) \approx 1.317$. No solution is real, which agrees with $|\cos x| \le 1$ for real $x$.

### Task 2

Use Euler's formula to express $\cos^{4}x$ ($x \in \mathbb{R}$) as a sum of cosines of multiples of the angle $x$, and then calculate $\displaystyle\int_{0}^{\pi/2} \cos^{4}x\,dx$.

**Rešitev:**

1. For real $x$ we have $\cos x = \dfrac{e^{ix} + e^{-ix}}{2}$, so $\cos^{4}x = \dfrac{(e^{ix} + e^{-ix})^{4}}{16}$.
2. The binomial formula with the coefficients $1, 4, 6, 4, 1$ and the rule $e^{z}e^{w} = e^{z+w}$ give
   $(e^{ix} + e^{-ix})^{4} = e^{4ix} + 4e^{2ix} + 6 + 4e^{-2ix} + e^{-4ix}$.
3. We combine the symmetric terms: $e^{4ix} + e^{-4ix} = 2\cos 4x$ and $4(e^{2ix} + e^{-2ix}) = 8\cos 2x$.
4. So $\cos^{4}x = \dfrac{2\cos 4x + 8\cos 2x + 6}{16} = \dfrac{3}{8} + \dfrac{1}{2}\cos 2x + \dfrac{1}{8}\cos 4x$.
5. Check at $x = 0$: $\frac38 + \frac12 + \frac18 = 1 = \cos^{4}0$.
6. We integrate term by term: $\displaystyle\int_{0}^{\pi/2}\cos^{4}x\,dx = \Big[\frac{3x}{8} + \frac{\sin 2x}{4} + \frac{\sin 4x}{32}\Big]_{0}^{\pi/2}$. Because $\sin\pi = \sin 2\pi = 0$, only the first term remains.
7. Answer: $\cos^{4}x = \frac38 + \frac12\cos 2x + \frac18\cos 4x$ and $\displaystyle\int_{0}^{\pi/2}\cos^{4}x\,dx = \frac{3\pi}{16} \approx 0.589$.

### Task 3

State precisely the definition of the complex exponential function and the addition theorem. Then justify: (a) $|e^{z}| = e^{\operatorname{Re} z}$ and $e^{z} \neq 0$ for every $z \in \mathbb{C}$; (b) $e^{z} = e^{w}$ holds exactly when $z - w = 2k\pi i$ for some $k \in \mathbb{Z}$. What follows from (b) for the logarithm?

**Rešitev:**

1. Definition: $e^{z} = \sum_{n=0}^{\infty} \dfrac{z^{n}}{n!}$ for $z \in \mathbb{C}$. The series converges absolutely, because the series of absolute values $\sum \dfrac{|z|^{n}}{n!}$ converges (its sum is $e^{|z|}$).
2. Addition theorem: $e^{z+w} = e^{z}e^{w}$ for all $z, w \in \mathbb{C}$. From it and from Euler's formula it follows for $z = x + iy$ ($x, y \in \mathbb{R}$) that $e^{z} = e^{x}e^{iy} = e^{x}(\cos y + i\sin y)$.
3. (a) The absolute value of a product is the product of the absolute values: $|e^{z}| = e^{x}\,|\cos y + i\sin y| = e^{x}\sqrt{\cos^{2}y + \sin^{2}y} = e^{x} = e^{\operatorname{Re} z}$.
4. The real exponential function is positive, so $|e^{z}| = e^{x} > 0$ and $e^{z} \neq 0$. A second proof: $e^{z}e^{-z} = e^{0} = 1$, so neither factor is equal to $0$.
5. (b) The direction “$\Leftarrow$”: $e^{2k\pi i} = \cos 2k\pi + i\sin 2k\pi = 1$, so $e^{w + 2k\pi i} = e^{w}e^{2k\pi i} = e^{w}$.
6. The direction “$\Rightarrow$”: from $e^{z} = e^{w}$ it follows that $e^{z-w} = e^{z}e^{-w} = e^{w}e^{-w} = 1$. Let us write $z - w = u + iv$ with real $u$ and $v$. From $|e^{u+iv}| = e^{u} = 1$ it follows that $u = 0$. We are left with $\cos v + i\sin v = 1$, so $\cos v = 1$ and $\sin v = 0$, which holds exactly for $v = 2k\pi$. Therefore $z - w = 2k\pi i$.
7. Conclusion: $\exp$ is not an injective function; it takes every value $z \neq 0$ at infinitely many points, which differ by multiples of $2\pi i$. The equation $e^{w} = z$ therefore has the solutions $w = \ln|z| + i(\varphi + 2k\pi)$, the logarithm is multivalued, and for calculations we must choose one branch, usually $\varphi \in (-\pi, \pi]$.

## Drugače: Kot zgodba

Boris, a trader, has an account with interest that is added at every instant. At an interest rate of $1$ the balance satisfies $K'(t) = K(t)$, so the balance grows like $e^{t}$: at every moment a little piece is added in the direction of the present balance.

One night he dreams of a strange bank. The interest there is “imaginary”: at every moment a little piece is added that is turned by $90^{\circ}$ relative to the current balance. This is $K'(t) = i\,K(t)$, and the solution is $K(t) = e^{it}$ if he starts with $1$.

What happens to Boris's money? The displacement is always perpendicular to the direction from the origin to the balance, just as with a string that you whirl above your head. The distance from the origin therefore does not change, and the balance goes round the unit circle. After a time $\pi$ Boris is on the opposite side: he owes as much as he had. After a time $2\pi$ he is back at the start. He wakes up with Euler's formula in his head: real interest stretches, imaginary interest rotates.

## Drugače: Korak za korakom s številkami

Let us add up the series $\sum (i\pi)^{n}/n!$ term by term, with rounded values. The partial sums $S_n$ (from $n = 4$ onwards only every other row):

| $n$ | term | $S_n$ |
|---|---|---|
| $0$ | $1$ | $1$ |
| $1$ | $3.1416\,i$ | $1 + 3.1416\,i$ |
| $2$ | $-4.9348$ | $-3.9348 + 3.1416\,i$ |
| $3$ | $-5.1677\,i$ | $-3.9348 - 2.0261\,i$ |
| $4$ | $4.0587$ | $0.1239 - 2.0261\,i$ |
| $6$ | $-1.3353$ | $-1.2114 + 0.5240\,i$ |
| $8$ | $0.2353$ | $-0.9760 - 0.0752\,i$ |
| $10$ | $-0.0258$ | $-1.0018 + 0.0069\,i$ |
| $12$ | $0.0019$ | $-0.9999 - 0.0004\,i$ |

1. The terms turn by $90^{\circ}$ each time (multiplication by $i$), so the partial sums jump around the plane like a spiral.
2. Because $n!$ grows fast, the steps become shorter and shorter.
3. The spiral settles at $-1$: this is $e^{i\pi} = -1$, calculated without trigonometry.

## Preveri se

? Which of these numbers does **not** lie on the unit circle?
- $e^{i\pi/7}$
~ The exponent is purely imaginary, so $|e^{i\pi/7}| = e^{0} = 1$.
- $e^{-3i}$
~ A negative angle also gives a point on the circle: $|e^{-3i}| = 1$.
+ $e^{1+i}$
- $e^{100i}$
~ A large angle only goes round the circle several times; the absolute value stays $1$.
> $|e^{z}| = e^{\operatorname{Re} z}$. Only for $e^{1+i}$ is the real part $1$, so $|e^{1+i}| = e \approx 2.718$.

? What is $e^{2 + i\pi}$?
- $e^{2} - 1 \approx 6.389$
~ You get this if you split the power into the sum $e^{2} + e^{i\pi}$. The correct form is the product $e^{2}e^{i\pi}$.
+ $-e^{2} \approx -7.389$
- $e^{2} \approx 7.389$
~ You think so if $e^{z}$ is always positive, but $e^{i\pi} = -1$ reverses the sign.
> $e^{2+i\pi} = e^{2}(\cos\pi + i\sin\pi) = -e^{2}$.

? Why does the equation $e^{z} = 0$ have no solution in $\mathbb{C}$?
- Because $e^{z}$ is a positive real number for every $z$.
~ Not true: $e^{i\pi} = -1$, $e^{i\pi/2} = i$. Only the absolute value is positive.
+ Because $|e^{z}| = e^{\operatorname{Re} z} > 0$ for every $z$.
- Because the series $\sum z^{n}/n!$ does not converge for large $|z|$.
~ The series has radius of convergence $\infty$ and converges for every $z$.
> A number with absolute value $e^{x} > 0$ cannot be $0$.

? A student is calculating $|e^{3+4i}|$: (1) $e^{3+4i} = e^{3}e^{4i}$; (2) $|e^{3+4i}| = e^{3}\,|e^{4i}|$; (3) $|e^{4i}| = e^{4}$; (4) the result $e^{7}$. Which step is wrong?
- Step (1)
~ The addition theorem $e^{z+w} = e^{z}e^{w}$ holds for all complex $z$ and $w$.
- Step (2)
~ The absolute value of a product is the product of the absolute values, and $e^{3} > 0$.
+ Step (3)
- Step (4)
~ Step (4) merely follows correctly from the wrong step (3). The mistake is earlier.
> $e^{4i}$ lies on the unit circle, so $|e^{4i}| = 1$ and $|e^{3+4i}| = e^{3}$.

? A roller skate shop has the model of monthly sales $P(t) = 80 + \operatorname{Re}\big(30\,e^{i\pi t/6}\big)$ in thousands of €, where $t = 0$ is January. What are the expected sales in March ($t = 2$)?
- €$110$ thousand
~ Here $e^{i\pi/3}$ has been treated as $1$. The point is on the circle, but at the angle $\pi/3$, and its real part is $\tfrac12$.
+ €$95$ thousand
- approximately €$106$ thousand
~ This is $80 + 30\sin\frac{\pi}{3}$: the imaginary part has been taken instead of the real part.
> $\operatorname{Re}(e^{i\pi/3}) = \cos\frac{\pi}{3} = \frac12$, so $P(2) = 80 + 30 \cdot 0.5 = 95$.

:::simboli
P | monthly sales in the shop | P(t) = 50 + \operatorname{Re}\big(20\,e^{i\pi t/6}\big) | | in thousands of euros
t | number of months since January | | | t = 0 is January
e | Euler's number | | | e ≈ 2{,}718
i | imaginary unit | | | i² = −1
z | complex number | z = x + iy
x | real part of the complex number z | | | a real number in the series for eˣ
y | imaginary part of the complex number z
w | complex number (exponent, logarithm) | | | eʷ = z
n | index of the term of the series
:::
