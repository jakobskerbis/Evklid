---
izvirnik: 2a29ebd3c4c9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

**A puzzle to start with.** There are two slices of pizza on a tray. The first is from a pizza cut into $8$ equal slices, so it has an angle of $45^\circ$ at the tip. The second is from a pizza cut into $12$ slices, with an angle of $30^\circ$. You place them side by side and get a sector with an angle of $75^\circ$.

What is $\sin 75^\circ$ if you know only the values for $45^\circ$ and $30^\circ$? The first idea that comes to mind: you add, $\sin 45^\circ + \sin 30^\circ$. Try it before you read on.

You get $\dfrac{\sqrt{2}}{2} + \dfrac{1}{2} \approx 1.207$. This cannot be true, since the sine never exceeds $1$. So the sine of a sum is **not** the sum of the sines.

How is it “put together”, then? The answer is given by the **addition formulas** (Latin *additio* = adding). With them you calculate exact values for angles that are not in the table, simplify complicated expressions and, later on, solve trigonometric equations. They also help with rotations: in Example 3 you calculate where a cup on the turntable of a microwave oven moves to.

## Razlaga

**1. Looking for a pattern.** Let's take a few pairs of angles for which we know $\sin(\alpha + \beta)$, and test two ideas. The first is the naive sum of the sines. The second is the “cross” expression $\sin\alpha\cos\beta + \cos\alpha\sin\beta$, in which the sine of one angle is multiplied by the cosine of the other.

| $\alpha + \beta$ | cross | $\sin(\alpha+\beta)$ |
|---|---|---|
| $30^\circ + 60^\circ$ | $1$ | $1$ |
| $30^\circ + 30^\circ$ | $0.866$ | $0.866$ |
| $60^\circ + 90^\circ$ | $0.5$ | $0.5$ |
| $45^\circ + 30^\circ$ | $0.966$ | $0.966$ |

The sum of the sines does not agree anywhere: for the same pairs of angles it gives $1.366$, $1$, $1.866$ and $1.207$. The cross expression agrees in every row. This is not a coincidence but a rule that holds for all angles.

**2. The sine of a sum.** The rule is called the addition formula for sine:

$$\sin(\alpha + \beta) = \sin\alpha\cos\beta + \cos\alpha\sin\beta$$

You can remember it as “sin-cos plus cos-sin”.

:::premisli
Use the formula to predict what $\sin(90^\circ + \beta)$ is for any angle $\beta$. Which familiar function is it equal to?
---
$\sin 90^\circ\cos\beta + \cos 90^\circ\sin\beta = 1 \cdot \cos\beta + 0 \cdot \sin\beta = \cos\beta$. The graph of sine translated $90^\circ$ to the left is exactly the graph of cosine.
:::

**3. The cosine of a sum.** For cosine, the same functions are multiplied in each product (cosine by cosine, sine by sine), and there is a **minus** between the terms:

$$\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$$

Test with $\alpha = 30^\circ$, $\beta = 60^\circ$: $\cos 30^\circ \cos 60^\circ - \sin 30^\circ \sin 60^\circ = \dfrac{\sqrt{3}}{4} - \dfrac{\sqrt{3}}{4} = 0$, and indeed $\cos 90^\circ = 0$. With a plus we would get $\dfrac{\sqrt{3}}{2} \approx 0.866$, which is wrong.

**4. The difference of angles.** The point on the unit circle for the angle $-\beta$ is the reflection in the $x$-axis of the point for $\beta$. So $\cos(-\beta) = \cos\beta$ and $\sin(-\beta) = -\sin\beta$. When we substitute $-\beta$ into both formulas, only the signs between the terms are reversed:

$$\sin(\alpha - \beta) = \sin\alpha\cos\beta - \cos\alpha\sin\beta$$

$$\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta$$

From $\tan = \dfrac{\sin}{\cos}$ we also get the formula for tangent. In the fraction $\dfrac{\sin(\alpha \pm \beta)}{\cos(\alpha \pm \beta)}$ we write out the numerator and the denominator and divide both by $\cos\alpha\cos\beta$:

$$\tan(\alpha \pm \beta) = \frac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$$

The upper signs are for the sum, the lower ones for the difference.

In the simulation below (“Addition formulas”), set $\alpha = 45^\circ$ and $\beta = 30^\circ$. Observe how the two products add up to $\sin 75^\circ$ and that the result agrees with the coordinate of the point on the circle. Then set $\beta$ equal to $\alpha$: the expressions for the double angle appear below the formulas.

**5. The double angle.** If $\beta = \alpha$, the sum gives us the **double angle** $2\alpha$:

$$\sin 2\alpha = 2\sin\alpha\cos\alpha$$

$$\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$$

With the identity $\sin^2\alpha + \cos^2\alpha = 1$, the cosine of the double angle has two more forms. You choose the one that contains the function you know:

$$\cos 2\alpha = 1 - 2\sin^2\alpha = 2\cos^2\alpha - 1$$

For tangent we have $\tan 2\alpha = \dfrac{2\tan\alpha}{1 - \tan^2\alpha}$.

:::premisli
For $\alpha = 60^\circ$ we have $2\sin\alpha \approx 1.732$, but $\sin 120^\circ$ is only $0.866$. Why is $\sin 2\alpha$ always less than $2\sin\alpha$ for acute angles?
---
Because $\sin 2\alpha = 2\sin\alpha \cdot \cos\alpha$, and for an acute angle $0 < \cos\alpha < 1$. Multiplying by a number less than $1$ makes a positive value smaller. Equality would hold only when $\cos\alpha = 1$ or $\sin\alpha = 0$.
:::

**6. Rewriting expressions.** The formulas work in both directions. You can write the expression $2\sin x\cos x$ more briefly as $\sin 2x$, and the expression $\cos^2 x - \sin^2 x$ as $\cos 2x$. When simplifying, you look for exactly such patterns and replace them with the shorter form.

**7. Half angles (Higher Level).** Since $\alpha$ is the double angle of $\frac{\alpha}{2}$, it follows from point 5 that $\cos\alpha = 1 - 2\sin^2\frac{\alpha}{2} = 2\cos^2\frac{\alpha}{2} - 1$. We express the squares:

$$\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2}$$

$$\cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$$

When we take the square root we get $\pm$; the sign is determined by the quadrant of the angle $\frac{\alpha}{2}$, not of the angle $\alpha$.

**8. Sum to product (Higher Level).** We add the formulas for $\sin(u + v)$ and $\sin(u - v)$ and get $\sin(u + v) + \sin(u - v) = 2\sin u\cos v$. Let $\alpha = u + v$ and $\beta = u - v$, so $u = \frac{\alpha + \beta}{2}$ and $v = \frac{\alpha - \beta}{2}$:

$$\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$

In a similar way we also get:

$$\sin\alpha - \sin\beta = 2\cos\frac{\alpha + \beta}{2}\sin\frac{\alpha - \beta}{2}$$

$$\cos\alpha + \cos\beta = 2\cos\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$

$$\cos\alpha - \cos\beta = -2\sin\frac{\alpha + \beta}{2}\sin\frac{\alpha - \beta}{2}$$

This is how we break a sum down into a product (**factorisation**), and, read backwards, a product into a sum. Test: $\sin 75^\circ + \sin 15^\circ = 2\sin 45^\circ\cos 30^\circ = \frac{\sqrt{6}}{2} \approx 1.225$.

## Rešeni primeri

### Example 1 (easier): an exact value

Calculate the exact value of $\cos 15^\circ$.

**Podatki:** the angle $15^\circ = 45^\circ - 30^\circ$; the known values $\sin 45^\circ = \cos 45^\circ = \dfrac{\sqrt{2}}{2}$, $\sin 30^\circ = \dfrac{1}{2}$, $\cos 30^\circ = \dfrac{\sqrt{3}}{2}$
**Iščemo:** $\cos 15^\circ$

:::formula
$\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta$
:::

**Rešitev:**

1. We split the angle into angles from the table: $15^\circ = 45^\circ - 30^\circ$.
2. We substitute: $\cos 15^\circ = \dfrac{\sqrt{2}}{2} \cdot \dfrac{\sqrt{3}}{2} + \dfrac{\sqrt{2}}{2} \cdot \dfrac{1}{2}$. For a difference, cosine has a plus.
3. We multiply: $\cos 15^\circ = \dfrac{\sqrt{6}}{4} + \dfrac{\sqrt{2}}{4} = \dfrac{\sqrt{6} + \sqrt{2}}{4}$.
4. Check with a calculator: $\dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 0.966$, which is equal to $\cos 15^\circ$.
5. Answer: $\cos 15^\circ = \dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 0.966$. It is equal to $\sin 75^\circ$ from the puzzle, since the two angles add up to $90^\circ$ and $\cos x = \sin(90^\circ - x)$ holds.

### Example 2: the double angle

For an angle $\alpha$ in the second quadrant ($90^\circ < \alpha < 180^\circ$) we have $\sin\alpha = \dfrac{3}{5}$. Calculate $\sin 2\alpha$ and $\cos 2\alpha$.

**Podatki:** $\sin\alpha = \dfrac{3}{5}$, $90^\circ < \alpha < 180^\circ$
**Iščemo:** $\sin 2\alpha$, $\cos 2\alpha$

:::formula
$\sin 2\alpha = 2\sin\alpha\cos\alpha$, $\quad \cos 2\alpha = 1 - 2\sin^2\alpha$, $\quad \cos\alpha = \pm\sqrt{1 - \sin^2\alpha}$
:::

**Rešitev:**

1. First the cosine: $\cos^2\alpha = 1 - \dfrac{9}{25} = \dfrac{16}{25}$, so $|\cos\alpha| = \dfrac{4}{5}$.
2. In the second quadrant the cosine is negative, so $\cos\alpha = -\dfrac{4}{5}$.
3. $\sin 2\alpha = 2 \cdot \dfrac{3}{5} \cdot \left(-\dfrac{4}{5}\right) = -\dfrac{24}{25} = -0.96$.
4. For $\cos 2\alpha$ we take the form with sine, because the sine is given: $\cos 2\alpha = 1 - 2 \cdot \dfrac{9}{25} = \dfrac{7}{25} = 0.28$.
5. Check: $\sin^2 2\alpha + \cos^2 2\alpha = \dfrac{576}{625} + \dfrac{49}{625} = 1$. ✓
6. Answer: $\sin 2\alpha = -0.96$ and $\cos 2\alpha = 0.28$. The angle $2\alpha$ lies in the fourth quadrant.

### Example 3 (harder): the turntable in a microwave oven

A cup stands on the turntable of a microwave oven, $12\,\text{cm}$ from the centre. The centre is the origin of the coordinate system. At the start the cup is at the point $(9.6\,\text{cm},\ 7.2\,\text{cm})$. The turntable rotates by $30^\circ$ in the positive direction. Where is the cup now?

**Podatki:** radius $r = 12\,\text{cm}$, starting position $x_0 = 9.6\,\text{cm}$, $y_0 = 7.2\,\text{cm}$, rotation $\beta = 30^\circ$
**Iščemo:** the new coordinates $x$ and $y$

:::formula
A point on a circle with radius $r$ at the angle $\varphi$: $(r\cos\varphi,\ r\sin\varphi)$. After the rotation the angle is $\alpha + \beta$, so

$x = r(\cos\alpha\cos\beta - \sin\alpha\sin\beta)$

$y = r(\sin\alpha\cos\beta + \cos\alpha\sin\beta)$
:::

**Rešitev:**

1. We do not need the angle $\alpha$, only its sine and cosine. We divide the coordinates by the radius: $\cos\alpha = \dfrac{9.6}{12} = 0.8$, $\sin\alpha = \dfrac{7.2}{12} = 0.6$.
2. The cosine of the sum: $\cos(\alpha + 30^\circ) = 0.8 \cdot \dfrac{\sqrt{3}}{2} - 0.6 \cdot \dfrac{1}{2} \approx 0.6928 - 0.3 = 0.3928$.
3. The sine of the sum: $\sin(\alpha + 30^\circ) = 0.6 \cdot \dfrac{\sqrt{3}}{2} + 0.8 \cdot \dfrac{1}{2} \approx 0.5196 + 0.4 = 0.9196$.
4. We multiply by the radius: $x \approx 12\,\text{cm} \cdot 0.3928 \approx 4.71\,\text{cm}$, $y \approx 12\,\text{cm} \cdot 0.9196 \approx 11.04\,\text{cm}$.
5. Check: the distance from the centre must remain $12\,\text{cm}$. Indeed, $\sqrt{4.71^2 + 11.04^2} \approx 12.0$.
6. Answer: after the rotation the cup is at approximately the point $(4.71\,\text{cm},\ 11.04\,\text{cm})$.

### Example 4: your turn – simplify an expression

Simplify the expression $\dfrac{\sin 2\alpha}{1 + \cos 2\alpha}$ (for angles for which the denominator is not $0$).

**Podatki:** the expression $\dfrac{\sin 2\alpha}{1 + \cos 2\alpha}$
**Iščemo:** a shorter form of the expression

:::formula
$\sin 2\alpha = 2\sin\alpha\cos\alpha$, $\quad \cos 2\alpha = 2\cos^2\alpha - 1$
:::

**Rešitev:**

1. In the denominator we choose the form $2\cos^2\alpha - 1$ so that the ones cancel out: $1 + \cos 2\alpha = 1 + 2\cos^2\alpha - 1 = 2\cos^2\alpha$.
2. We write the numerator as $2\sin\alpha\cos\alpha$.
3. Simplify the fraction yourself, then check:

:::premisli
What is left of $\dfrac{2\sin\alpha\cos\alpha}{2\cos^2\alpha}$?
---
We cancel $2\cos\alpha$ and are left with $\dfrac{\sin\alpha}{\cos\alpha} = \tan\alpha$. Test with $\alpha = 30^\circ$: $\dfrac{\sin 60^\circ}{1 + \cos 60^\circ} \approx \dfrac{0.866}{1.5} \approx 0.577 \approx \tan 30^\circ$.
:::

### Example 5 (Higher Level): the half angle

For the angle $\alpha$, $180^\circ < \alpha < 270^\circ$, we have $\cos\alpha = -\dfrac{7}{25}$. Calculate $\sin\dfrac{\alpha}{2}$ and $\cos\dfrac{\alpha}{2}$.

**Podatki:** $\cos\alpha = -\dfrac{7}{25}$, $180^\circ < \alpha < 270^\circ$
**Iščemo:** $\sin\dfrac{\alpha}{2}$, $\cos\dfrac{\alpha}{2}$

:::formula
$\sin^2\dfrac{\alpha}{2} = \dfrac{1 - \cos\alpha}{2}$, $\quad \cos^2\dfrac{\alpha}{2} = \dfrac{1 + \cos\alpha}{2}$
:::

**Rešitev:**

1. From $180^\circ < \alpha < 270^\circ$ it follows that $90^\circ < \dfrac{\alpha}{2} < 135^\circ$. In the second quadrant the sine is positive and the cosine negative.
2. $\sin^2\dfrac{\alpha}{2} = \dfrac{1 + \frac{7}{25}}{2} = \dfrac{16}{25}$, so $\sin\dfrac{\alpha}{2} = \dfrac{4}{5}$.
3. $\cos^2\dfrac{\alpha}{2} = \dfrac{1 - \frac{7}{25}}{2} = \dfrac{9}{25}$, so $\cos\dfrac{\alpha}{2} = -\dfrac{3}{5}$.
4. Check: $\cos^2\dfrac{\alpha}{2} - \sin^2\dfrac{\alpha}{2} = \dfrac{9}{25} - \dfrac{16}{25} = -\dfrac{7}{25}$. ✓
5. Answer: $\sin\dfrac{\alpha}{2} = 0.8$ and $\cos\dfrac{\alpha}{2} = -0.6$.

## Pogoste napake

- **“The sine of a sum is the sum of the sines.”** Writing $\sin(\alpha + \beta) = \sin\alpha + \sin\beta$ looks like expanding brackets. But sine is not multiplication by a number, so you must not “expand” the brackets. Even $\sin 45^\circ + \sin 30^\circ > 1$ shows that this is impossible. Use the cross expression.
- **The wrong sign for cosine.** Anyone who remembers that the sine of a sum has a plus tends to write a plus for cosine too. For cosine the sign is exactly the opposite: a minus for the sum, a plus for the difference. Check with $\cos(30^\circ + 60^\circ) = 0$.
- **$\sin 2\alpha = 2\sin\alpha$.** The two in front of the angle is not a two in front of the function. The correct form is $2\sin\alpha\cos\alpha$, which for acute angles is always less than $2\sin\alpha$.
- **$\cos 2\alpha = \cos^2\alpha + \sin^2\alpha$.** This expression is always $1$, so it cannot be $\cos 2\alpha$. There is a minus between the squares.
- **The sign forgotten when taking the root.** From $\sin\alpha$ you get $|\cos\alpha|$, but the sign is determined by the quadrant. In Example 2, with $\cos\alpha = +\frac{4}{5}$ you would get $\sin 2\alpha = +0.96$, which is wrong.

## Povzetek

**Addition formulas:**

$$\sin(\alpha \pm \beta) = \sin\alpha\cos\beta \pm \cos\alpha\sin\beta$$

$$\cos(\alpha \pm \beta) = \cos\alpha\cos\beta \mp \sin\alpha\sin\beta$$

$$\tan(\alpha \pm \beta) = \dfrac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$$

- For cosine the sign is reversed ($\mp$).
- The formulas work in both directions: with them you split an angle or put an expression together into a shorter form.
- **Careful:** $\sin(\alpha + \beta) \neq \sin\alpha + \sin\beta$ and $\sin 2\alpha \neq 2\sin\alpha$.

**Double angle:**

$$\sin 2\alpha = 2\sin\alpha\cos\alpha$$

$$\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$$

$$\cos 2\alpha = 1 - 2\sin^2\alpha = 2\cos^2\alpha - 1$$

**Half angle** (Higher Level):

$$\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2}$$

$$\cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$$

- You determine the sign from the quadrant of the angle $\frac{\alpha}{2}$.

**Sum to product** (Higher Level):

$$\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$

- Similarly for the other three.

## Ponovitev

**Formule**
- $\sin(\alpha \pm \beta) = \sin\alpha\cos\beta \pm \cos\alpha\sin\beta$ (formula sheet)
- $\cos(\alpha \pm \beta) = \cos\alpha\cos\beta \mp \sin\alpha\sin\beta$ (formula sheet)
- $\tan(\alpha \pm \beta) = \frac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$ (formula sheet)
- $\sin 2\alpha = 2\sin\alpha\cos\alpha$ (learn by heart)
- $\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$ (learn by heart)
- (Higher Level) $\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2}$, $\cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$ (formula sheet)

**Postopek**
1. Split the angle into two known angles, for example $75^\circ = 45^\circ + 30^\circ$.
2. Calculate the missing function from $\sin^2\alpha + \cos^2\alpha = 1$.
3. Determine the sign of the root from the quadrant of the angle.
4. Substitute into the right formula and simplify.
5. Check with a simple angle or with a calculator.

**Pazi na**
- $\sin(\alpha + \beta) \ne \sin\alpha + \sin\beta$: use the cross expression.
- For cosine the sign is reversed: a minus for the sum, a plus for the difference.
- $\sin 2\alpha = 2\sin\alpha\cos\alpha$, not $2\sin\alpha$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Without using a calculator, calculate the exact value of $\tan 75^\circ$. Write the result without a root in the denominator.

**Rešitev:**

1. We split the angle into angles from the table: $75^\circ = 45^\circ + 30^\circ$, where $\tan 45^\circ = 1$ and $\tan 30^\circ = \frac{\sqrt3}{3}$.
2. The addition formula for tangent: $\tan 75^\circ = \dfrac{1 + \frac{\sqrt3}{3}}{1 - 1 \cdot \frac{\sqrt3}{3}} = \dfrac{3 + \sqrt3}{3 - \sqrt3}$, when we multiply the numerator and denominator by $3$.
3. We rationalise the denominator by multiplying the numerator and denominator by $3 + \sqrt3$: $\dfrac{(3 + \sqrt3)^2}{(3 - \sqrt3)(3 + \sqrt3)} = \dfrac{9 + 6\sqrt3 + 3}{9 - 3} = \dfrac{12 + 6\sqrt3}{6} = 2 + \sqrt3$.
4. Answer: $\tan 75^\circ = 2 + \sqrt3$.

**Točkovanje:** 1 mark for the split $75^\circ = 45^\circ + 30^\circ$ and the correctly written addition formula for tangent, 1 mark for the substituted values $\tan 45^\circ = 1$ and $\tan 30^\circ = \frac{\sqrt3}{3}$, 1 mark for the rationalised result $2 + \sqrt3$.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

The angles $\alpha$ and $\beta$ are acute. We have $\cos\alpha = \frac{7}{25}$ and $\tan\beta = \frac43$.

a) Calculate $\sin\alpha$, $\sin\beta$ and $\cos\beta$. (2 marks)
b) Calculate $\sin(\alpha + \beta)$ and $\cos(\alpha + \beta)$. (2 marks)
c) Justify whether the angle $\alpha + \beta$ is acute or obtuse. (1 mark)
d) Calculate $\sin 2\beta$ and $\cos 2\beta$, and show that $\alpha + 2\beta = 180^\circ$. (3 marks)

**Rešitev:**

1. a) $\sin^2\alpha = 1 - \frac{49}{625} = \frac{576}{625}$. The angle $\alpha$ is acute, so $\sin\alpha = \frac{24}{25}$.
2. a) From the condition $\tan\beta = \frac43$ we get the equation $\sin\beta = \frac43\cos\beta$. We substitute into $\sin^2\beta + \cos^2\beta = 1$: $\frac{16}{9}\cos^2\beta + \cos^2\beta = \frac{25}{9}\cos^2\beta = 1$, so $\cos^2\beta = \frac{9}{25}$. The angle $\beta$ is acute, so $\cos\beta = \frac35$ and $\sin\beta = \frac43 \cdot \frac35 = \frac45$.
3. b) $\sin(\alpha + \beta) = \frac{24}{25} \cdot \frac35 + \frac{7}{25} \cdot \frac45 = \frac{72 + 28}{125} = \frac{100}{125} = \frac45$.
4. b) $\cos(\alpha + \beta) = \frac{7}{25} \cdot \frac35 - \frac{24}{25} \cdot \frac45 = \frac{21 - 96}{125} = -\frac{75}{125} = -\frac35$.
5. c) The sum of two acute angles lies between $0^\circ$ and $180^\circ$. On this interval the cosine is negative only for obtuse angles, so $\alpha + \beta$ is an obtuse angle.
6. d) $\sin 2\beta = 2 \cdot \frac45 \cdot \frac35 = \frac{24}{25}$ and $\cos 2\beta = \cos^2\beta - \sin^2\beta = \frac{9}{25} - \frac{16}{25} = -\frac{7}{25}$.
7. d) By the addition formula: $\cos(\alpha + 2\beta) = \cos\alpha\cos 2\beta - \sin\alpha\sin 2\beta = \frac{7}{25} \cdot \left(-\frac{7}{25}\right) - \frac{24}{25} \cdot \frac{24}{25} = -\frac{49 + 576}{625} = -1$.
8. d) Since $0^\circ < \alpha < 90^\circ$ and $0^\circ < 2\beta < 180^\circ$, we have $0^\circ < \alpha + 2\beta < 270^\circ$. On this interval the cosine has the value $-1$ only at $180^\circ$, so $\alpha + 2\beta = 180^\circ$.
9. Answer: a) $\sin\alpha = \frac{24}{25}$, $\sin\beta = \frac45$, $\cos\beta = \frac35$; b) $\sin(\alpha + \beta) = \frac45$, $\cos(\alpha + \beta) = -\frac35$; c) the angle $\alpha + \beta$ is obtuse; d) $\sin 2\beta = \frac{24}{25}$, $\cos 2\beta = -\frac{7}{25}$ and $\alpha + 2\beta = 180^\circ$.

**Točkovanje:** a) 1 mark for $\sin\alpha = \frac{24}{25}$, 1 mark for $\cos\beta = \frac35$ and $\sin\beta = \frac45$; b) 1 mark for $\sin(\alpha + \beta) = \frac45$, 1 mark for $\cos(\alpha + \beta) = -\frac35$; c) 1 mark for the conclusion that the angle is obtuse, justified by the negative cosine; d) 1 mark for $\sin 2\beta$ and $\cos 2\beta$, 1 mark for $\cos(\alpha + 2\beta) = -1$ (or an equivalent calculation), 1 mark for the conclusion with a justification of the interval in which $\alpha + 2\beta$ lies.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The expression $E(\alpha) = \sin 3\alpha - \sin\alpha$ is given.

a) Write the expression $E(\alpha)$ as a product. (2 marks)
b) Determine all angles $\alpha \in [0^\circ, 180^\circ]$ for which $E(\alpha) = 0$. (3 marks)
c) Use the half-angle formula to calculate the exact value of $\sin 22.5^\circ$, and then also the exact value of $E(22.5^\circ)$. (3 marks)
d) Show that for every angle $\alpha$ we have $E(\alpha) = 2\sin\alpha - 4\sin^3\alpha$. (2 marks)

**Rešitev:**

1. a) We use the formula that turns a difference of sines into a product: $\sin 3\alpha - \sin\alpha = 2\cos\frac{3\alpha + \alpha}{2}\sin\frac{3\alpha - \alpha}{2}$.
2. a) So $E(\alpha) = 2\cos 2\alpha\sin\alpha$.
3. b) The product equals $0$ when $\sin\alpha = 0$ or $\cos 2\alpha = 0$.
4. b) On the interval $[0^\circ, 180^\circ]$ we have $\sin\alpha = 0$ at $\alpha = 0^\circ$ and $\alpha = 180^\circ$.
5. b) For $\alpha \in [0^\circ, 180^\circ]$ we have $2\alpha \in [0^\circ, 360^\circ]$. There the cosine equals $0$ at $2\alpha = 90^\circ$ and $2\alpha = 270^\circ$, that is, at $\alpha = 45^\circ$ and $\alpha = 135^\circ$.
6. c) Since $22.5^\circ = \frac{45^\circ}{2}$, we have $\sin^2 22.5^\circ = \dfrac{1 - \cos 45^\circ}{2} = \dfrac{1 - \frac{\sqrt2}{2}}{2} = \dfrac{2 - \sqrt2}{4}$.
7. c) The angle $22.5^\circ$ lies in quadrant I, so the sine is positive: $\sin 22.5^\circ = \dfrac{\sqrt{2 - \sqrt2}}{2}$.
8. c) From the form in a): $E(22.5^\circ) = 2\cos 45^\circ \sin 22.5^\circ = 2 \cdot \dfrac{\sqrt2}{2} \cdot \dfrac{\sqrt{2 - \sqrt2}}{2} = \dfrac{\sqrt{2(2 - \sqrt2)}}{2} = \dfrac{\sqrt{4 - 2\sqrt2}}{2}$.
9. d) Into the product from a) we substitute $\cos 2\alpha = 1 - 2\sin^2\alpha$: $E(\alpha) = 2\sin\alpha\,(1 - 2\sin^2\alpha) = 2\sin\alpha - 4\sin^3\alpha$.
10. Answer: a) $E(\alpha) = 2\cos 2\alpha\sin\alpha$; b) $\alpha \in \{0^\circ, 45^\circ, 135^\circ, 180^\circ\}$; c) $\sin 22.5^\circ = \frac{\sqrt{2 - \sqrt2}}{2}$, $E(22.5^\circ) = \frac{\sqrt{4 - 2\sqrt2}}{2}$; d) the equality holds.

**Točkovanje:** a) 1 mark for using the formula for the difference of sines; 1 mark for $E(\alpha) = 2\cos 2\alpha\sin\alpha$. b) 1 mark for the condition $\sin\alpha = 0$ or $\cos 2\alpha = 0$; 1 mark for $0^\circ$ and $180^\circ$; 1 mark for $45^\circ$ and $135^\circ$. c) 1 mark for substituting into the half-angle formula; 1 mark for $\sin 22.5^\circ = \frac{\sqrt{2 - \sqrt2}}{2}$ with the sign justified; 1 mark for $E(22.5^\circ) = \frac{\sqrt{4 - 2\sqrt2}}{2}$ (or an equivalent form). d) 1 mark for using $\cos 2\alpha = 1 - 2\sin^2\alpha$; 1 mark for the final form.

### Oral question 1

:::premisli
State the addition formulas for the sine and cosine of the sum of two angles, and derive from them the formulas for the difference of angles.
---
For any two angles we have $\sin(\alpha + \beta) = \sin\alpha\cos\beta + \cos\alpha\sin\beta$ and $\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$. We write the difference as the sum $\alpha - \beta = \alpha + (-\beta)$. The point on the unit circle for the angle $-\beta$ is the reflection in the $x$-axis of the point for the angle $\beta$, so $\cos(-\beta) = \cos\beta$ and $\sin(-\beta) = -\sin\beta$. When we substitute this into the formulas for the sum, we get $\sin(\alpha - \beta) = \sin\alpha\cos\beta - \cos\alpha\sin\beta$ and $\cos(\alpha - \beta) = \cos\alpha\cos\beta + \sin\alpha\sin\beta$.
:::

### Oral question 2

:::premisli
Derive the formulas for the sine and cosine of the double angle, and write down the other two forms of the cosine of the double angle as well.
---
The double angle is the sum $2\alpha = \alpha + \alpha$, so we substitute $\beta = \alpha$ into the addition formulas. From the formula for the sine of a sum we get $\sin 2\alpha = \sin\alpha\cos\alpha + \cos\alpha\sin\alpha = 2\sin\alpha\cos\alpha$. From the formula for the cosine of a sum we get $\cos 2\alpha = \cos^2\alpha - \sin^2\alpha$. With the identity $\sin^2\alpha + \cos^2\alpha = 1$ we replace one of the squares and also get $\cos 2\alpha = 1 - 2\sin^2\alpha$ and $\cos 2\alpha = 2\cos^2\alpha - 1$.
:::

### Oral question 3

:::premisli
(Higher Level) Derive the formula with which we write the sum $\sin\alpha + \sin\beta$ as a product.
---
We write down the addition formulas $\sin(u + v) = \sin u\cos v + \cos u\sin v$ and $\sin(u - v) = \sin u\cos v - \cos u\sin v$. When we add them, the terms with $\cos u\sin v$ cancel out, so $\sin(u + v) + \sin(u - v) = 2\sin u\cos v$. Let $\alpha = u + v$ and $\beta = u - v$; from this, $u = \frac{\alpha + \beta}{2}$ and $v = \frac{\alpha - \beta}{2}$. This gives us $\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$.
:::

## Drugače: Korak za korakom s številkami

Let's calculate $\sin 105^\circ$ without a calculator.

1. Split the angle into angles from the table: $105^\circ = 60^\circ + 45^\circ$.
2. Write out the values: $\sin 60^\circ = \frac{\sqrt{3}}{2}$, $\cos 60^\circ = \frac{1}{2}$, $\sin 45^\circ = \cos 45^\circ = \frac{\sqrt{2}}{2}$.
3. Choose the formula: a sum, sine, so “sin-cos plus cos-sin”.
4. Substitute: $\frac{\sqrt{3}}{2} \cdot \frac{\sqrt{2}}{2} + \frac{1}{2} \cdot \frac{\sqrt{2}}{2} = \frac{\sqrt{6} + \sqrt{2}}{4}$.
5. Check that it makes sense: $\frac{\sqrt{6} + \sqrt{2}}{4} \approx 0.966$. This is the same as $\sin 75^\circ$, which agrees, since $\sin(180^\circ - x) = \sin x$.

And a test of the three forms of $\cos 2\alpha$ for $\alpha = 30^\circ$, where the result must be $\cos 60^\circ = 0.5$:

- $\cos^2 30^\circ - \sin^2 30^\circ = 0.75 - 0.25 = 0.5$
- $1 - 2\sin^2 30^\circ = 1 - 0.5 = 0.5$
- $2\cos^2 30^\circ - 1 = 1.5 - 1 = 0.5$

## Drugače: Kot zgodba

Tina, a pastry chef, is decorating a cake on a rotating stand. She places a strawberry on the edge of the cake and turns the stand by the angle $\alpha$. The strawberry is now “$\cos\alpha$ to the right and $\sin\alpha$ up” from the centre (if the radius of the cake is $1$).

Then she turns the stand by another $\beta$. Luka, her apprentice, says: “The height is now $\sin\alpha + \sin\beta$.” Tina smiles: “Then with two rotations of $60^\circ$ the strawberry would fly off the cake, to a height of $1.73$.”

Tina explains it differently. She splits the displacement of the strawberry into two parts: the “right part” $\cos\alpha$ and the “upper part” $\sin\alpha$. In the second rotation both parts rotate. The right part tilts upwards and contributes $\cos\alpha \cdot \sin\beta$ to the height. The upper part tilts, and $\sin\alpha \cdot \cos\beta$ remains of its height. Together:

height $= \sin\alpha\cos\beta + \cos\alpha\sin\beta$.

Luka checks with $\alpha = \beta = 60^\circ$: $2 \cdot \frac{\sqrt{3}}{2} \cdot \frac{1}{2} = \frac{\sqrt{3}}{2} = \sin 120^\circ \approx 0.866$. The strawberry stays on the cake.

## Preveri se

? Which equality holds for all angles $\alpha$ and $\beta$?
- $\sin(\alpha + \beta) = \sin\alpha + \sin\beta$
~ Sine is not multiplication by a number, so you must not expand the brackets. For $45^\circ$ and $30^\circ$ you would get more than $1$.
+ $\cos(\alpha + \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$
- $\cos(\alpha - \beta) = \cos\alpha\cos\beta - \sin\alpha\sin\beta$
~ For cosine the sign is reversed: for the difference there is a plus. Check with $\alpha = \beta$: you must get $\cos 0^\circ = 1$.
- $\sin 2\alpha = 2\sin\alpha$
~ The two in front of the angle is not a two in front of the function: $\sin 2\alpha = 2\sin\alpha\cos\alpha$.
> In the cosine of a sum the same functions stay together, and there is a minus between the terms. Test: $\cos(30^\circ + 60^\circ) = 0$.

? (no calculator) For the angle $\alpha$ we have $\sin\alpha = 0.6$ and $\cos\alpha = 0.8$. What is $\sin 2\alpha$? Enter a decimal number.
= 0.96 | 0.001
~ 1.2 | This is $2\sin\alpha$. You forgot the factor $\cos\alpha$.
~ 0.48 | This is only $\sin\alpha\cos\alpha$, the two is missing.
~ 0.28 | This is $\cos 2\alpha = 0.64 - 0.36$, not the sine of the double angle.
> $\sin 2\alpha = 2 \cdot 0.6 \cdot 0.8 = 0.96$.

? Nina is calculating $\cos 75^\circ$. (1) $75^\circ = 45^\circ + 30^\circ$. (2) $\cos 75^\circ = \cos 45^\circ\cos 30^\circ + \sin 45^\circ\sin 30^\circ$. (3) Result: $\dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 0.966$. Where is the mistake?
- In step 1.
~ The split is correct, $45^\circ + 30^\circ$ is indeed $75^\circ$.
+ In step 2.
- In step 3.
~ The calculation in step 3 is correct for the expression from step 2. The mistake was made earlier.
- Nowhere, the solution is correct.
~ Cosine is decreasing, so $\cos 75^\circ$ must be less than $\cos 60^\circ = 0.5$. The result $0.966$ is too large.
> The cosine of a sum has a minus: $\cos 75^\circ = \dfrac{\sqrt{6} - \sqrt{2}}{4} \approx 0.259$.

? Compare $\sin 2\alpha$ and $2\sin\alpha$ for an acute angle $\alpha$ ($0^\circ < \alpha < 90^\circ$).
+ $\sin 2\alpha$ is always smaller.
- They are equal.
~ This would be true if $\sin 2\alpha = 2\sin\alpha$. The correct form is $2\sin\alpha\cos\alpha$.
- $\sin 2\alpha$ is always larger.
~ For an acute angle the factor $\cos\alpha$ is less than $1$, so it makes the product smaller.
- It depends on the angle: sometimes one is larger, sometimes the other.
~ For all acute angles $0 < \cos\alpha < 1$ holds, so the relationship is always the same.
> $\sin 2\alpha = 2\sin\alpha \cdot \cos\alpha$ and $0 < \cos\alpha < 1$, so $\sin 2\alpha < 2\sin\alpha$.

? A cup is on the turntable of a microwave oven at the point $(10\,\text{cm},\ 0)$. The turntable rotates by $45^\circ$ and then by another $30^\circ$ in the positive direction. What is the $y$-coordinate of the cup now? Enter it in centimetres, rounded to two decimal places.
= 9.66 cm | 0.01
~ 12.07 | This is $10\,\text{cm} \cdot (\sin 45^\circ + \sin 30^\circ)$. The $y$-coordinate would be greater than the distance of the cup from the centre ($10\,\text{cm}$), which is not possible.
~ 2.59 | This is $10\,\text{cm} \cdot \sin 15^\circ$. The angles of rotation are added, not subtracted.
> The total rotation is $75^\circ$, so $y = 10\,\text{cm} \cdot \sin 75^\circ = 10\,\text{cm} \cdot \dfrac{\sqrt{6} + \sqrt{2}}{4} \approx 9.66\,\text{cm}$.

<<RACUN
enako: sin(a/2)^2 | (1-cos(a))/2
enako: cos(a/2)^2 | (1+cos(a))/2
enako: sin(a)+sin(b) | 2*sin((a+b)/2)*cos((a-b)/2)
enako: sin(a)-sin(b) | 2*cos((a+b)/2)*sin((a-b)/2)
enako: cos(a)+cos(b) | 2*cos((a+b)/2)*cos((a-b)/2)
enako: cos(a)-cos(b) | -2*sin((a+b)/2)*sin((a-b)/2)
vrednost: sin(75°)+sin(15°) | 1.225
vrednost: sin(pi-atan(4/3)) | 0.8
vrednost: cos(pi-atan(4/3)) | -0.6
vrednost: cos(2*(pi-atan(4/3))) | -0.28
vrednost: tan(75°) | 2+sqrt(3)
vrednost: (1+sqrt(3)/3)/(1-sqrt(3)/3) | 2+sqrt(3)
vrednost: (3+sqrt(3))^2/((3-sqrt(3))*(3+sqrt(3))) | 2+sqrt(3)
vrednost: sin(acos(7/25)) | 24/25
vrednost: cos(atan(4/3)) | 3/5
vrednost: sin(atan(4/3)) | 4/5
vrednost: sin(acos(7/25)+atan(4/3)) | 4/5
vrednost: cos(acos(7/25)+atan(4/3)) | -3/5
vrednost: sin(2*atan(4/3)) | 24/25
vrednost: cos(2*atan(4/3)) | -7/25
vrednost: (7/25)*(-7/25)-(24/25)*(24/25) | -1
vrednost: (acos(7/25)+2*atan(4/3))*180/pi | 180
enako: sin(3*a)-sin(a) | 2*cos(2*a)*sin(a)
enako: sin(3*a)-sin(a) | 2*sin(a)-4*sin(a)^3
vrednost: sin(22.5°) | sqrt(2-sqrt(2))/2
vrednost: sin(3*22.5°)-sin(22.5°) | sqrt(4-2*sqrt(2))/2
vrednost: sin(3*45°)-sin(45°) | 0
vrednost: sin(3*135°)-sin(135°) | 0
>>

:::simboli
\alpha | first angle (starting angle) | |
\beta | second angle (rotation) | |
r | radius of the turntable (distance of the cup from the centre) | | cm
\varphi | angle of a point on the circle | |
x | $x$-coordinate of the cup after the rotation | x = r\cos(\alpha + \beta) | cm | in expressions such as $\sin 2x$, $x$ is an angle
y | $y$-coordinate of the cup after the rotation | y = r\sin(\alpha + \beta) | cm
u | auxiliary angle (half the sum) | u = \frac{\alpha + \beta}{2} |
v | auxiliary angle (half the difference) | v = \frac{\alpha - \beta}{2} |
E | expression in Matura question 3 | E(\alpha) = \sin 3\alpha - \sin\alpha |
:::
