---
izvirnik: e125598be1ba
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A phone is clamped in a holder that a small motor turns steadily in a vertical plane: one turn in $60\,\text{s}$, that is $6^\circ$ per second. At the start the phone lies horizontally. The accelerometer in the phone measures what fraction of gravity acts along the screen. This fraction is exactly $\sin x$, where $x$ is the angle of rotation.

At which seconds in the first two minutes does the phone show the value $0.5$?

For $\sin x = 0.5$ a calculator (the $\sin^{-1}$ key) offers a single angle, $30^\circ$, which means $5\,\text{s}$. But the phone keeps turning and shows the value $0.5$ several times. An equation in which the unknown is an angle inside a trigonometric function is called a **trigonometric equation**. Because trigonometric functions repeat, such an equation usually has infinitely many solutions. Yet you can capture them all in one short expression. The same problem is solved by apps that measure tilt, and by electrical engineers working with the alternating voltage in a socket.

## Razlaga

**1. Two points on the circle.** On the unit circle $\sin x$ is the $y$-coordinate of a point. So the equation $\sin x = 0.5$ asks where the horizontal line $y = 0.5$ cuts the circle. It cuts it at **two** points: at $30^\circ$ and at $180^\circ - 30^\circ = 150^\circ$. The points are mirror images in the $y$-axis.

**2. The pattern in the solutions.** The phone keeps turning and visits both points again every $360^\circ$. Turning backwards (negative angles) gives solutions too. Let us arrange them into families:

| first family | second family |
|---|---|
| $30^\circ$ | $150^\circ$ |
| $390^\circ$ | $510^\circ$ |
| $750^\circ$ | $870^\circ$ |
| $-330^\circ$ | $-210^\circ$ |

In each column the angles differ by a multiple of $360^\circ$. So we write all the solutions with two expressions:

$$x = 30^\circ + k \cdot 360^\circ \quad \text{or} \quad x = 150^\circ + k \cdot 360^\circ$$

Here $k$ is any **integer** ($k \in \mathbb{Z}$: $\ldots, -2, -1, 0, 1, 2, \ldots$). This form is called the **general solution** of the equation.

:::premisli
Predict at which seconds in the first $120\,\text{s}$ the phone from the introduction shows $0.5$. The phone turns through $6^\circ$ per second.
---
At $5\,\text{s}$, $25\,\text{s}$, $65\,\text{s}$ and $85\,\text{s}$. These are the angles $30^\circ$, $150^\circ$, $390^\circ$ and $510^\circ$, divided by $6^\circ$ per second.
:::

**3. The calculator and the arc functions.** The angle that the calculator offers (the $\sin^{-1}$ key) is called the **arcsine**: $\arcsin a$ is the angle between $-90^\circ$ and $90^\circ$ whose sine is $a$. We call this angle the **principal solution** $x_1$. Similarly, $\arccos a$ is the angle between $0^\circ$ and $180^\circ$ whose cosine is $a$. For both functions $-1 \le a \le 1$ must hold. And $\arctan a$ is the angle between $-90^\circ$ and $90^\circ$ (endpoints excluded) whose tangent is $a$; here $a$ can be any real number. The functions $\arcsin$, $\arccos$ and $\arctan$ are called **inverse trigonometric functions**.

*Values without a calculator.* For the well-known values ($0$, $\frac{1}{2}$, $\frac{\sqrt{2}}{2}$, $\frac{\sqrt{3}}{2}$, $1$, and for the tangent also $\frac{\sqrt{3}}{3}$ and $\sqrt{3}$) you look up the angle in the table of trigonometric functions. Then you check that it lies in the right interval. So $\arcsin\frac{\sqrt{3}}{2} = 60^\circ$, $\arccos 0 = 90^\circ$ and $\arctan 1 = 45^\circ$.

*Negative numbers.* Here the functions differ. Arcsine and arctangent return a negative angle in quadrant IV: $\arcsin\left(-\frac{1}{2}\right) = -30^\circ$, $\arctan(-1) = -45^\circ$. We have $\arcsin(-a) = -\arcsin a$ and $\arctan(-a) = -\arctan a$. Arccosine, however, never returns a negative angle. A point with a negative $x$-coordinate and an angle between $0^\circ$ and $180^\circ$ lies in quadrant II, so $\arccos(-a) = 180^\circ - \arccos a$. For example, $\arccos\left(-\frac{1}{2}\right) = 180^\circ - 60^\circ = 120^\circ$.

*Radians and the calculator.* In radians $\arcsin\frac{1}{2} = \frac{\pi}{6}$ and $\arccos\left(-\frac{1}{2}\right) = \frac{2\pi}{3}$. In DEG mode the calculator returns degrees, in RAD mode radians: $\arccos 0.3 \approx 72.54^\circ \approx 1.266$.

**4. The rules for all three functions.** The pattern from the table holds in general.

For $\sin x = a$, $-1 \le a \le 1$, $x_1 = \arcsin a$:

$$x = x_1 + k \cdot 360^\circ \quad \text{or} \quad x = 180^\circ - x_1 + k \cdot 360^\circ$$

For the cosine, $\cos x$ is the $x$-coordinate of the point, so we cut the circle with the vertical line $x = a$. The points are mirror images in the $x$-axis, so they differ only in the sign of the angle. For $\cos x = a$, $-1 \le a \le 1$, $x_1 = \arccos a$:

$$x = \pm x_1 + k \cdot 360^\circ$$

For the tangent, $\tan x = \frac{\sin x}{\cos x}$ is the gradient of the ray from the origin to the point. A line through the origin with gradient $a$ therefore cuts the circle at two opposite points, which are $180^\circ$ apart. For $\tan x = a$ (any $a$), $x_1 = \arctan a$:

$$x = x_1 + k \cdot 180^\circ$$

If $a > 1$ or $a < -1$, the equations $\sin x = a$ and $\cos x = a$ **have no solutions**, because the line does not cut the circle.

**5. Radians.** The same form holds in radians: $360^\circ$ is replaced by $2\pi$, and $180^\circ$ by $\pi$. For $\sin x = 0.5$ you get $x = \frac{\pi}{6} + 2k\pi$ or $x = \frac{5\pi}{6} + 2k\pi$. Do not mix degrees and radians in one expression.

In the simulation below (“Trigonometric equation sin x = a”) choose $\sin x = a$ and set the slider “right-hand side a” to $0.5$. Watch the two points on the circle and the two intersections on the graph within one turn. Then move the slider to $1$ and on to $1.2$. What happens to the number of solutions?

:::premisli
How many solutions does $\sin x = 1$ have on the interval $[0^\circ, 360^\circ)$? Why do the two families merge into one here?
---
Just one, $x = 90^\circ$. The line $y = 1$ only touches the circle. The second family gives $180^\circ - 90^\circ = 90^\circ$, the same angle as the first.
:::

**6. Sum to product and half angles (Higher Level).** If an equation contains the sum or difference of two sines (or cosines) with different arguments, we factorise it with a sum-to-product formula, for example

$$\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$

A product is $0$ when at least one factor is $0$, so we get two simple equations (Example 6).

When the angles $x$ and $\frac{x}{2}$ both appear, we write everything in terms of the half angle. In the equation $1 + \cos x = \cos\frac{x}{2}$ we use the half-angle formula to replace $1 + \cos x = 2\cos^2\frac{x}{2}$, move everything to the left and take out the common factor: $\cos\frac{x}{2}\left(2\cos\frac{x}{2} - 1\right) = 0$.

From $\cos\frac{x}{2} = 0$ it follows that $\frac{x}{2} = 90^\circ + k \cdot 180^\circ$, so $x = 180^\circ + k \cdot 360^\circ$. From $\cos\frac{x}{2} = \frac{1}{2}$ it follows that $\frac{x}{2} = \pm 60^\circ + k \cdot 360^\circ$, so $x = \pm 120^\circ + k \cdot 720^\circ$. Careful: when we multiply by $2$, the step doubles too.

## Rešeni primeri

### Example 1 (easier): cosine

Solve the equation $\cos x = -\dfrac{1}{2}$. Write the general solution and all the solutions on $[0^\circ, 360^\circ)$.

**Podatki:** $\cos x = -\dfrac{1}{2}$, interval $[0^\circ, 360^\circ)$
**Iščemo:** the general solution and the solutions on the interval

:::formula
$\cos x = a \ \Rightarrow\ x = \pm x_1 + k \cdot 360^\circ$, $\ x_1 = \arccos a$
:::

**Rešitev:**

1. Principal solution: $\cos 60^\circ = \frac{1}{2}$, the cosine is negative in the second quadrant, so $x_1 = 180^\circ - 60^\circ = 120^\circ$.
2. General solution: $x = \pm 120^\circ + k \cdot 360^\circ$, $k \in \mathbb{Z}$.
3. On the interval: for $+120^\circ$ we take $k = 0$ and get $120^\circ$. For $-120^\circ$ we take $k = 1$ and get $-120^\circ + 360^\circ = 240^\circ$.
4. Answer: $x = \pm 120^\circ + k \cdot 360^\circ$; on $[0^\circ, 360^\circ)$ the solutions are $120^\circ$ and $240^\circ$.

### Example 2: a negative principal solution

Solve the equation $3\sin x + 1 = 0$ on $[0^\circ, 360^\circ)$. Round the angles to the nearest hundredth of a degree.

**Podatki:** $3\sin x + 1 = 0$, interval $[0^\circ, 360^\circ)$
**Iščemo:** all the solutions on the interval

:::formula
$\sin x = a \ \Rightarrow\ x = x_1 + k \cdot 360^\circ$ or $x = 180^\circ - x_1 + k \cdot 360^\circ$
:::

**Rešitev:**

1. First we isolate the sine: $3\sin x = -1$, so $\sin x = -\dfrac{1}{3}$.
2. Calculator: $x_1 = \arcsin\left(-\frac{1}{3}\right) \approx -19.47^\circ$. The angle is negative, which is to be expected with $\arcsin$ of a negative number.
3. First family: $-19.47^\circ + 360^\circ = 340.53^\circ$.
4. Second family: $180^\circ - (-19.47^\circ) = 199.47^\circ$. Watch the bracket: minus and minus make plus.
5. Check: both solutions lie in quadrant III or IV, where the sine is negative. ✓
6. Answer: the solutions on the interval are $x \approx 199.47^\circ$ and $x \approx 340.53^\circ$.

### Example 3 (harder): the voltage for a charger

A phone charger is plugged into a socket with voltage $u = 325\,\text{V} \cdot \sin(100\pi t)$, where $t$ is the time in seconds and the angle is in radians. One period lasts $0.02\,\text{s}$. At which times in the first period is the voltage $162.5\,\text{V}$?

**Podatki:** $u = 325\,\text{V} \cdot \sin(100\pi t)$; $u = 162.5\,\text{V}$; $0 \le t < 0.02\,\text{s}$
**Iščemo:** the times $t$

:::formula
$\sin y = a \ \Rightarrow\ y = x_1 + 2k\pi$ or $y = \pi - x_1 + 2k\pi$, with the new unknown $y = 100\pi t$
:::

**Rešitev:**

1. We divide by the amplitude: $\sin(100\pi t) = \dfrac{162.5}{325} = 0.5$.
2. We denote the whole argument by $y = 100\pi t$ and solve $\sin y = 0.5$: $y = \dfrac{\pi}{6} + 2k\pi$ or $y = \dfrac{5\pi}{6} + 2k\pi$.
3. From $y$ we calculate $t$ by dividing by $100\pi$: $t = \dfrac{1}{600} + \dfrac{k}{50}$ or $t = \dfrac{1}{120} + \dfrac{k}{50}$ (in seconds).
4. In the first period $k = 0$, since already $k = 1$ adds a whole period $\frac{1}{50}\,\text{s} = 0.02\,\text{s}$.
5. $t_1 = \dfrac{1}{600}\,\text{s} \approx 0.00167\,\text{s}$ and $t_2 = \dfrac{1}{120}\,\text{s} \approx 0.00833\,\text{s}$.
6. Answer: the voltage is $162.5\,\text{V}$ at approximately $1.67\,\text{ms}$ and $8.33\,\text{ms}$ after the start of the period.

### Example 4: your turn – an equation with a double angle

Solve the equation $\sin 2x = \cos x$ on $[0^\circ, 360^\circ)$.

**Podatki:** $\sin 2x = \cos x$, interval $[0^\circ, 360^\circ)$
**Iščemo:** all the solutions on the interval

:::formula
$\sin 2x = 2\sin x\cos x$; a product is $0$ when at least one factor is $0$.
:::

**Rešitev:**

1. We expand the double angle: $2\sin x\cos x = \cos x$.
2. We move everything to the left and take out the common factor: $\cos x\,(2\sin x - 1) = 0$. We do not divide by $\cos x$, because we would lose the solutions where $\cos x = 0$.
3. We get two simple equations: $\cos x = 0$ or $\sin x = \frac{1}{2}$. Solve them yourself, then check:

:::premisli
What are all the solutions on $[0^\circ, 360^\circ)$?
---
$\cos x = 0$: $x = 90^\circ$ and $x = 270^\circ$. $\sin x = \frac{1}{2}$: $x = 30^\circ$ and $x = 150^\circ$. Four solutions in total: $30^\circ$, $90^\circ$, $150^\circ$, $270^\circ$.
:::

### Example 5: values of inverse trigonometric functions

Without a calculator, find $\arcsin\left(-\dfrac{\sqrt{3}}{2}\right)$, $\arccos\left(-\dfrac{\sqrt{2}}{2}\right)$ and $\arctan\left(-\dfrac{\sqrt{3}}{3}\right)$ in degrees and radians. Then use a calculator to find $\arccos(-0.3)$ to the nearest hundredth of a degree.

**Podatki:** the values $-\frac{\sqrt{3}}{2}$, $-\frac{\sqrt{2}}{2}$, $-\frac{\sqrt{3}}{3}$ and $-0.3$
**Iščemo:** the angles in degrees and radians

:::formula
$\arcsin$ and $\arctan$: an angle between $-90^\circ$ and $90^\circ$; $\arccos$: an angle between $0^\circ$ and $180^\circ$; $\arccos(-a) = 180^\circ - \arccos a$
:::

**Rešitev:**

1. $\sin 60^\circ = \frac{\sqrt{3}}{2}$, so $\arcsin\left(-\frac{\sqrt{3}}{2}\right) = -60^\circ = -\frac{\pi}{3}$. The angle lies between $-90^\circ$ and $90^\circ$.
2. $\cos 45^\circ = \frac{\sqrt{2}}{2}$. For the negative value we take the angle in quadrant II: $\arccos\left(-\frac{\sqrt{2}}{2}\right) = 180^\circ - 45^\circ = 135^\circ = \frac{3\pi}{4}$. The angle $-45^\circ$ would be wrong, because it is not between $0^\circ$ and $180^\circ$.
3. $\tan 30^\circ = \frac{\sqrt{3}}{3}$, so $\arctan\left(-\frac{\sqrt{3}}{3}\right) = -30^\circ = -\frac{\pi}{6}$.
4. Calculator in DEG mode: $\arccos(-0.3) \approx 107.46^\circ$. Check with the identity: $180^\circ - \arccos 0.3 \approx 180^\circ - 72.54^\circ = 107.46^\circ$. ✓
5. Answer: $-60^\circ = -\frac{\pi}{3}$, $135^\circ = \frac{3\pi}{4}$, $-30^\circ = -\frac{\pi}{6}$ and $\arccos(-0.3) \approx 107.46^\circ$.

### Example 6 (Higher Level): a sum of sines

Solve the equation $\sin 3x + \sin x = \cos x$ on $[0^\circ, 360^\circ)$.

**Podatki:** $\sin 3x + \sin x = \cos x$, interval $[0^\circ, 360^\circ)$
**Iščemo:** all the solutions on the interval

:::formula
$\sin\alpha + \sin\beta = 2\sin\dfrac{\alpha + \beta}{2}\cos\dfrac{\alpha - \beta}{2}$; a product is $0$ when at least one factor is $0$.
:::

**Rešitev:**

1. We write the left-hand side as a product. Since $\frac{3x + x}{2} = 2x$ and $\frac{3x - x}{2} = x$, we have $\sin 3x + \sin x = 2\sin 2x\cos x$.
2. The equation is now $2\sin 2x\cos x = \cos x$. We move everything to the left and take out the common factor: $\cos x\,(2\sin 2x - 1) = 0$. We do not divide by $\cos x$.
3. $\cos x = 0$: $x = 90^\circ$ or $x = 270^\circ$.
4. $\sin 2x = \frac{1}{2}$: $2x = 30^\circ + k \cdot 360^\circ$ or $2x = 150^\circ + k \cdot 360^\circ$, so $x = 15^\circ + k \cdot 180^\circ$ or $x = 75^\circ + k \cdot 180^\circ$. On the interval these are $15^\circ$, $75^\circ$, $195^\circ$ and $255^\circ$.
5. Answer: the equation has six solutions on the interval: $15^\circ$, $75^\circ$, $90^\circ$, $195^\circ$, $255^\circ$ and $270^\circ$.

## Pogoste napake

- **Only the one solution from the calculator.** The calculator returns only the principal solution. On the circle there are usually two points for the sine and the cosine. Always add the second family: $180^\circ - x_1$ for the sine, $-x_1$ for the cosine.
- **The wrong period.** Anyone who remembers “the tangent has $180^\circ$” sometimes writes $k \cdot 180^\circ$ for the sine too. This gives angles where the sine has the opposite sign. For the sine and the cosine the step is $360^\circ$, for the tangent $180^\circ$.
- **The minus with a negative principal solution.** From $x_1 = -19.47^\circ$ some people write $180^\circ - 19.47^\circ = 160.53^\circ$. The correct result is $180^\circ - (-19.47^\circ) = 199.47^\circ$. Check the sign: $\sin 160.53^\circ$ is positive, but we were looking for a negative one.
- **Dividing by a trigonometric function.** If you divide the equation $2\sin x\cos x = \cos x$ by $\cos x$, you lose the solutions $90^\circ$ and $270^\circ$. Take out the common factor instead of dividing.
- **A solution that does not exist.** For $\sin x = 1.2$ the calculator reports an error. This is not a fault of the calculator: the sine never exceeds $1$, so the equation has no solutions.

## Povzetek

- A trigonometric equation usually has infinitely many solutions; we write them with the **general solution**, $k \in \mathbb{Z}$.

**$\sin x = a$**, $x_1 = \arcsin a$:

$$x = x_1 + k \cdot 360^\circ$$

or

$$x = 180^\circ - x_1 + k \cdot 360^\circ$$

**$\cos x = a$**, $x_1 = \arccos a$:

$$x = \pm x_1 + k \cdot 360^\circ$$

**$\tan x = a$**, $x_1 = \arctan a$:

$$x = x_1 + k \cdot 180^\circ$$

- For $|a| > 1$ the equations with sine and cosine have no solutions.

**Inverse trigonometric functions:**

- $\arcsin a$ and $\arctan a$ are angles between $-90^\circ$ and $90^\circ$.
- $\arccos a$ is an angle between $0^\circ$ and $180^\circ$.
- We have $\arcsin(-a) = -\arcsin a$ and $\arctan(-a) = -\arctan a$.
- We have $\arccos(-a) = 180^\circ - \arccos a$.

**When solving:**

- In radians $360^\circ \to 2\pi$, $180^\circ \to \pi$.
- For $\sin(bx) = a$ first solve for $bx$, then divide by $b$.
- Do not cancel trigonometric functions, **take out the common factor** instead.
- (Higher Level) Turn a sum of sines or cosines into a product and set each factor equal to $0$.
- (Higher Level) With the angles $x$ and $\frac{x}{2}$ write everything in terms of the half angle, e.g. $1 + \cos x = 2\cos^2\frac{x}{2}$.

## Ponovitev

**Formule**
- $\sin x = a$: $x = x_1 + k \cdot 360^\circ$ (learn by heart)
- or $x = 180^\circ - x_1 + k \cdot 360^\circ$ (learn by heart)
- $\cos x = a$: $x = \pm x_1 + k \cdot 360^\circ$ (learn by heart)
- $\tan x = a$: $x = x_1 + k \cdot 180^\circ$ (learn by heart)
- $|a| > 1$: $\sin x = a$ and $\cos x = a$ have no solutions (learn by heart)
- (Higher Level) $\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$ (formula sheet, Higher Level)

**Postopek**
1. Rewrite the equation in the form $\sin x = a$, $\cos x = a$ or $\tan x = a$; take out any common factor.
2. Check that $|a| \le 1$ (for sine and cosine).
3. Use the calculator to find the principal solution $x_1$ ($\arcsin a$, $\arccos a$ or $\arctan a$).
4. Add the second family and the period, $k \in \mathbb{Z}$.
5. For $\sin(bx) = a$ solve for $bx$, then divide by $b$; choose the solutions on the given interval.

**Pazi na**
- Add the second solution: $180^\circ - x_1$ for the sine, $-x_1$ for the cosine.
- The period is $360^\circ$ for the sine and cosine, $180^\circ$ only for the tangent.
- Do not divide by $\cos x$ or $\sin x$: take out the common factor, otherwise you lose solutions.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Solve the equation $2\cos\left(x - \dfrac{\pi}{6}\right) = 1$ on the interval $[0, 2\pi)$.

**Rešitev:**

1. We isolate the cosine: $\cos\left(x - \frac{\pi}{6}\right) = \frac{1}{2}$. Since $\cos\frac{\pi}{3} = \frac{1}{2}$, we have $x - \frac{\pi}{6} = \pm\frac{\pi}{3} + 2k\pi$, $k \in \mathbb{Z}$.
2. We add $\frac{\pi}{6}$: $x = \frac{\pi}{6} + \frac{\pi}{3} + 2k\pi = \frac{\pi}{2} + 2k\pi$ or $x = \frac{\pi}{6} - \frac{\pi}{3} + 2k\pi = -\frac{\pi}{6} + 2k\pi$.
3. On the interval $[0, 2\pi)$: from the first family $k = 0$ gives $\frac{\pi}{2}$, from the second $k = 1$ gives $-\frac{\pi}{6} + 2\pi = \frac{11\pi}{6}$.
4. Answer: the solutions are $x = \dfrac{\pi}{2}$ and $x = \dfrac{11\pi}{6}$.

**Točkovanje:** 1 mark for $x - \frac{\pi}{6} = \pm\frac{\pi}{3} + 2k\pi$, 1 mark for the general solution for $x$, 1 mark for both solutions on the interval.

### Question 2: shorter structured question, 6 marks, Paper 2 (with a calculator)

A seat on a Ferris wheel is at a height of $h = 20 - 18\cos x$ metres above the ground, where $x$ is the angle through which the wheel has turned since the seat was at its lowest point. The wheel turns steadily and makes one turn in $12$ minutes.

a) At what height is the seat when the wheel has turned through $135^\circ$? Round the result to the nearest centimetre. (1 mark)
b) At which angles $x$ in the first turn, $0^\circ \le x < 360^\circ$, is the seat at a height of $26\,\mathrm{m}$? Round the angles to the nearest hundredth of a degree. (3 marks)
c) For how long in one turn is the seat higher than $26\,\mathrm{m}$? Round the result to the nearest second. (2 marks)

**Rešitev:**

1. a) $h = 20 - 18\cos 135^\circ = 20 + 9\sqrt{2} \approx 32.7279\,\mathrm{m} \approx 32.73\,\mathrm{m}$.
2. b) From $20 - 18\cos x = 26$ it follows that $-18\cos x = 6$, so $\cos x = -\frac{1}{3}$.
3. b) Principal solution: $x_1 = \arccos\left(-\frac{1}{3}\right) \approx 109.4712^\circ$. General solution: $x = \pm 109.4712^\circ + k \cdot 360^\circ$.
4. b) In the first turn: $x \approx 109.47^\circ$ and $x \approx -109.4712^\circ + 360^\circ = 250.5288^\circ \approx 250.53^\circ$.
5. c) The seat is higher than $26\,\mathrm{m}$ when $\cos x < -\frac{1}{3}$, that is, between the two angles from b) (around the highest position at $180^\circ$). This is an arc of $250.5288^\circ - 109.4712^\circ = 141.0576^\circ$.
6. c) One turn ($360^\circ$) takes $720\,\mathrm{s}$, so $2\,\mathrm{s}$ for each degree: $t = 141.0576 \cdot 2\,\mathrm{s} \approx 282.12\,\mathrm{s}$.
7. Answer: a) approximately $32.73\,\mathrm{m}$; b) $x \approx 109.47^\circ$ and $x \approx 250.53^\circ$; c) approximately $282\,\mathrm{s}$ ($4$ minutes and $42$ seconds).

**Točkovanje:** a) 1 mark for $32.73\,\mathrm{m}$; b) 1 mark for $\cos x = -\frac{1}{3}$; 1 mark for $109.47^\circ$; 1 mark for the second solution $250.53^\circ$; c) 1 mark for the arc between the solutions ($141.06^\circ$) or the fraction of a turn; 1 mark for the time $282\,\mathrm{s}$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

a) Use the addition formulas to show that $\cos 3x + \cos x = 2\cos 2x\cos x$ holds for every $x$. (2 marks)
b) Solve the equation $\cos 3x + \cos x = \cos 2x$ on the interval $[0^\circ, 360^\circ)$. (3 marks)
c) Use the identity from a) for the angle $\dfrac{x}{2}$ and, by writing everything in terms of the half angle, solve the equation $\cos\dfrac{3x}{2} + \cos\dfrac{x}{2} = 1 + \cos x$ on the interval $[0^\circ, 720^\circ)$. (5 marks)

**Rešitev:**

1. a) We write $3x = 2x + x$ and $x = 2x - x$. By the addition formulas $\cos(2x + x) = \cos 2x\cos x - \sin 2x\sin x$ and $\cos(2x - x) = \cos 2x\cos x + \sin 2x\sin x$.
2. a) We add: the terms with sines cancel, so $\cos 3x + \cos x = 2\cos 2x\cos x$. (The formula $\cos\alpha + \cos\beta = 2\cos\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$ gives the same.)
3. b) By a) the equation is $2\cos 2x\cos x = \cos 2x$. We move everything to the left and take out the common factor (we do not divide by $\cos 2x$): $\cos 2x\,(2\cos x - 1) = 0$.
4. b) $\cos 2x = 0$: $2x = 90^\circ + k \cdot 180^\circ$, so $x = 45^\circ + k \cdot 90^\circ$. On the interval: $45^\circ$, $135^\circ$, $225^\circ$, $315^\circ$.
5. b) $\cos x = \frac{1}{2}$: $x = \pm 60^\circ + k \cdot 360^\circ$. On the interval: $60^\circ$ and $300^\circ$.
6. c) We write the identity from a) for the angle $\frac{x}{2}$ (then $2 \cdot \frac{x}{2} = x$ and $3 \cdot \frac{x}{2} = \frac{3x}{2}$): the left-hand side is $\cos\frac{3x}{2} + \cos\frac{x}{2} = 2\cos x\cos\frac{x}{2}$.
7. c) We write the right-hand side in terms of the half angle: $\cos x = \cos^2\frac{x}{2} - \sin^2\frac{x}{2} = 2\cos^2\frac{x}{2} - 1$, so $1 + \cos x = 2\cos^2\frac{x}{2}$. The equation is $2\cos x\cos\frac{x}{2} = 2\cos^2\frac{x}{2}$; we move everything to the left and take out the common factor: $2\cos\frac{x}{2}\left(\cos x - \cos\frac{x}{2}\right) = 0$.
8. c) $\cos\frac{x}{2} = 0$: $\frac{x}{2} = 90^\circ + k \cdot 180^\circ$, so $x = 180^\circ + k \cdot 360^\circ$. On the interval: $180^\circ$ and $540^\circ$.
9. c) The equation $\cos x = \cos\frac{x}{2}$: with $\cos x = 2\cos^2\frac{x}{2} - 1$ and $z = \cos\frac{x}{2}$ we get $2z^2 - z - 1 = (2z + 1)(z - 1) = 0$, so $z = 1$ or $z = -\frac{1}{2}$.
10. c) $\cos\frac{x}{2} = 1$: $\frac{x}{2} = k \cdot 360^\circ$, so $x = k \cdot 720^\circ$; on the interval this is $0^\circ$. $\cos\frac{x}{2} = -\frac{1}{2}$: $\frac{x}{2} = \pm 120^\circ + k \cdot 360^\circ$, so $x = \pm 240^\circ + k \cdot 720^\circ$; on the interval these are $240^\circ$ and $-240^\circ + 720^\circ = 480^\circ$.
11. Answer: b) $x \in \{45^\circ, 60^\circ, 135^\circ, 225^\circ, 300^\circ, 315^\circ\}$; c) $x \in \{0^\circ, 180^\circ, 240^\circ, 480^\circ, 540^\circ\}$.

**Točkovanje:** a) 1 mark for writing both addition formulas, 1 mark for the conclusion; b) 1 mark for the factorised form $\cos 2x\,(2\cos x - 1) = 0$, 1 mark for $45^\circ$, $135^\circ$, $225^\circ$ and $315^\circ$, 1 mark for $60^\circ$ and $300^\circ$; c) 1 mark for the left-hand side $2\cos x\cos\frac{x}{2}$, 1 mark for $1 + \cos x = 2\cos^2\frac{x}{2}$ and the factorised form, 1 mark for $180^\circ$ and $540^\circ$, 1 mark for $\cos\frac{x}{2} = 1$ or $\cos\frac{x}{2} = -\frac{1}{2}$, 1 mark for $0^\circ$, $240^\circ$ and $480^\circ$.

### Oral question 1

:::premisli
Write the general solution of the equation $\sin x = a$ and explain for which values of $a$ the equation has solutions.
---
The equation $\sin x = a$ has solutions exactly when $-1 \le a \le 1$, because $\sin x$ is the $y$-coordinate of a point on the unit circle. If $x_1 = \arcsin a$, all the solutions are $x = x_1 + k \cdot 360^\circ$ or $x = 180^\circ - x_1 + k \cdot 360^\circ$, where $k$ is any integer. There are two families because the horizontal line $y = a$ cuts the unit circle at two points that are mirror images in the $y$-axis. The step $360^\circ$ is the period of the sine.
:::

### Oral question 2

:::premisli
Give an example of a trigonometric equation where dividing by a trigonometric function loses solutions, and explain how to solve it correctly.
---
An example is the equation $\sin 2x = \sin x$, which we write as $2\sin x\cos x = \sin x$. If we divide it by $\sin x$, we lose all the solutions where $\sin x = 0$, that is $x = k \cdot 180^\circ$. The correct way is to move everything to one side and take out the common factor: $\sin x\,(2\cos x - 1) = 0$. A product equals $0$ when at least one factor equals $0$, so we solve $\sin x = 0$ and $\cos x = \frac{1}{2}$ and combine the solutions of both equations.
:::

### Oral question 3

:::premisli
(Higher Level) Derive the identity $1 + \cos x = 2\cos^2\frac{x}{2}$ and explain when we use it in solving trigonometric equations.
---
We write the angle $x$ as the double angle $2 \cdot \frac{x}{2}$ and use the formula for the cosine of a double angle: $\cos x = \cos^2\frac{x}{2} - \sin^2\frac{x}{2}$. Since $\sin^2\frac{x}{2} = 1 - \cos^2\frac{x}{2}$, we have $\cos x = 2\cos^2\frac{x}{2} - 1$, or $1 + \cos x = 2\cos^2\frac{x}{2}$. We use the identity when both angles $x$ and $\frac{x}{2}$ appear in the equation, so that everything is written with a function of the half angle. When we multiply the solutions for $\frac{x}{2}$ by $2$, the step of the period doubles too.
:::

## Drugače: Korak za korakom s številkami

The recipe, shown on the equation $\sin x = 0.8$:

1. **Isolate the function.** Already done: $\sin x = 0.8$.
2. **Check that a solution exists.** $0.8$ is between $-1$ and $1$, so yes.
3. **Principal solution.** $x_1 = \arcsin 0.8 \approx 53.13^\circ$.
4. **The second point on the circle.** $180^\circ - 53.13^\circ = 126.87^\circ$.
5. **Add the period.** $x = 53.13^\circ + k \cdot 360^\circ$ or $x = 126.87^\circ + k \cdot 360^\circ$.
6. **Check.** Calculator: $\sin 126.87^\circ \approx 0.8$. ✓
7. **Choose the solutions on the interval**, if the question asks for it: on $[0^\circ, 720^\circ)$ these are $53.13^\circ$, $126.87^\circ$, $413.13^\circ$ and $486.87^\circ$.

## Drugače: Kot zgodba

Maja is programming an app for a rotating phone holder. The phone should vibrate every time the sensor shows $\sin x = 0.5$. In the first version of the code she writes `if (kot == asin(0.5))` (*kot* means angle). The phone vibrates once, at $30^\circ$, and then never again.

First fix: she subtracts all the whole turns from the angle (she takes the remainder on division by $360^\circ$), so that it starts afresh after each turn. Now the phone vibrates once per turn. But Maja notices that the sensor graph crosses $0.5$ twice in every turn: once on the way up, once on the way down.

Second fix: she also adds the angle $180^\circ - 30^\circ = 150^\circ$. Now the phone vibrates at $30^\circ$, $150^\circ$, $390^\circ$, $510^\circ$ … With this, Maja has written the general solution into the code: two families, each with a step of $360^\circ$.

## Preveri se

? Which list correctly gives all the solutions of the equation $\sin x = \frac{\sqrt{2}}{2}$ on $[0^\circ, 720^\circ)$?
- $45^\circ$, $225^\circ$, $405^\circ$, $585^\circ$
~ That is a step of $180^\circ$, as for the tangent. At $225^\circ$ the sine is negative.
+ $45^\circ$, $135^\circ$, $405^\circ$, $495^\circ$
- $45^\circ$, $315^\circ$, $405^\circ$, $675^\circ$
~ That is the $\pm x_1$ rule, which holds for the cosine. At $315^\circ$ the sine is negative.
- $45^\circ$, $405^\circ$
~ That is only the principal solution with the period. The second family $180^\circ - 45^\circ = 135^\circ$ is missing.
> The families are $45^\circ + k \cdot 360^\circ$ and $135^\circ + k \cdot 360^\circ$; on the interval $k = 0$ and $k = 1$.

? Without a calculator, estimate the smallest positive solution of the equation $\cos x = 0.1$.
- approximately $6^\circ$
~ That would be true for $\sin x = 0.1$. The cosine is close to $0$ at angles close to $90^\circ$, not $0^\circ$.
+ approximately $84^\circ$
- approximately $96^\circ$
~ At $96^\circ$ the angle is in the second quadrant, where the cosine is negative.
> The cosine at $90^\circ$ equals $0$, and just before that it is slightly positive. More precisely, $\arccos 0.1 \approx 84.26^\circ$.

? Why is one family with a step of $180^\circ$ enough for $\tan x = 3$, while for $\sin x = 0.3$ we need two families with a step of $360^\circ$?
- Because the tangent is always positive.
~ The tangent is negative in quadrants II and IV. The reason lies in the period.
+ Because the points where the tangent has the same value are opposite and $180^\circ$ apart, while for the sine the points are not opposite.
- Because the equation with the tangent has fewer solutions.
~ On $[0^\circ, 360^\circ)$ both equations have two solutions each. They differ only in how the solutions are written.
> A line through the origin cuts the circle at two opposite points, $x_1$ and $x_1 + 180^\circ$. The tangent has period $180^\circ$, so one family covers both.

? Which equation has the general solution $x = \pm 60^\circ + k \cdot 360^\circ$?
+ $\cos x = \frac{1}{2}$
- $\sin x = \frac{\sqrt{3}}{2}$
~ The sine has the solutions $60^\circ$ and $120^\circ$, not $-60^\circ$; at $-60^\circ$ the sine is negative.
- $\cos x = -\frac{1}{2}$
~ This one has the principal solution $120^\circ$, so $x = \pm 120^\circ + k \cdot 360^\circ$.
- $\tan x = \sqrt{3}$
~ The tangent gives $60^\circ + k \cdot 180^\circ$, that is $60^\circ$ and $240^\circ$, not $-60^\circ$.
> The form $\pm x_1$ is typical of the cosine. $\cos 60^\circ = \cos(-60^\circ) = \frac{1}{2}$.

? A phone in a holder makes one turn in $12\,\text{s}$ ($30^\circ$ per second) and starts at $x = 0^\circ$. The sensor shows $\sin x$. At which seconds in the first $24\,\text{s}$ does it show $-0.5$?
+ $7\,\text{s}$, $11\,\text{s}$, $19\,\text{s}$, $23\,\text{s}$
- $1\,\text{s}$, $5\,\text{s}$, $13\,\text{s}$, $17\,\text{s}$
~ Those are the times for $+0.5$. For a negative value the phone is in quadrants III and IV.
- $11\,\text{s}$, $23\,\text{s}$
~ That is only the family from the calculator ($-30^\circ + k \cdot 360^\circ$). The second one, $210^\circ + k \cdot 360^\circ$, is missing.
- $7\,\text{s}$, $11\,\text{s}$
~ Those are only the times in the first turn. In $24\,\text{s}$ the phone makes two turns.
> $\sin x = -0.5$ gives $x = 210^\circ$, $330^\circ$, $570^\circ$, $690^\circ$. Divided by $30^\circ$ per second: $7$, $11$, $19$ and $23\,\text{s}$.

? (no calculator) Find $\arccos\left(-\dfrac{\sqrt{3}}{2}\right)$. Enter the result in degrees.
= 150 | 0
~ -30 | Arccosine never returns a negative angle. It returns an angle between $0^\circ$ and $180^\circ$.
~ 30 | The cosine of $30^\circ$ is positive, $\frac{\sqrt{3}}{2}$. For a negative value you need an angle in quadrant II.
~ 210 | It is true that $\cos 210^\circ = -\frac{\sqrt{3}}{2}$, but $210^\circ$ is not between $0^\circ$ and $180^\circ$.
> $\cos 30^\circ = \frac{\sqrt{3}}{2}$, so $\arccos\left(-\frac{\sqrt{3}}{2}\right) = 180^\circ - 30^\circ = 150^\circ$.

? (no calculator) What is the smallest positive solution of the equation $\tan x = -1$? Enter it in degrees.
= 135 | 0
~ -45 | That is the principal solution $\arctan(-1)$, which is not positive. Add the period of the tangent $180^\circ$.
~ 315 | $315^\circ$ is also a solution, but not the smallest: the tangent has period $180^\circ$, so $-45^\circ + 180^\circ$ is already a solution.
~ 45 | At $45^\circ$ the tangent is $1$, not $-1$. It is negative in quadrants II and IV.
> $\arctan(-1) = -45^\circ$, the general solution is $x = -45^\circ + k \cdot 180^\circ$. The smallest positive one is at $k = 1$: $x = 135^\circ$.

<<RACUN
vrednost: asin(sqrt(3)/2)*180/pi | 60
vrednost: acos(0)*180/pi | 90
vrednost: atan(1)*180/pi | 45
vrednost: asin(-1/2)*180/pi | -30
vrednost: atan(-1)*180/pi | -45
vrednost: acos(-1/2)*180/pi | 120
vrednost: acos(-1/2) | 2*pi/3
vrednost: acos(0.3)*180/pi | 72.54
vrednost: acos(0.3) | 1.266
vrednost: asin(-sqrt(3)/2) | -pi/3
vrednost: acos(-sqrt(2)/2) | 3*pi/4
vrednost: atan(-sqrt(3)/3) | -pi/6
vrednost: acos(-0.3)*180/pi | 107.46
vrednost: acos(-sqrt(3)/2)*180/pi | 150
enako: sin(3*x)+sin(x) | 2*sin(2*x)*cos(x)
resi: sin(3*x)+sin(x)=cos(x) | x | pi/2+k*pi, pi/12+k*pi, 5*pi/12+k*pi
enako: 1+cos(x) | 2*cos(x/2)^2
resi: 1+cos(x)=cos(x/2) | x | pi+2*k*pi, 2*pi/3+4*k*pi, -2*pi/3+4*k*pi
resi: 2*cos(x-pi/6)=1 | x | pi/2+2*k*pi, -pi/6+2*k*pi
vrednost: 20-18*cos(135°) | 32.73
resi: 20-18*cos(x)=26 | x | acos(-1/3)+2*k*pi, -acos(-1/3)+2*k*pi
vrednost: acos(-1/3)*180/pi | 109.47
vrednost: 360-acos(-1/3)*180/pi | 250.53
vrednost: 360-2*acos(-1/3)*180/pi | 141.06
vrednost: 2*(360-2*acos(-1/3)*180/pi) | 282.12
enako: cos(3*x)+cos(x) | 2*cos(2*x)*cos(x)
resi: cos(3*x)+cos(x)=cos(2*x) | x | pi/4+k*pi, 3*pi/4+k*pi, pi/3+2*k*pi, -pi/3+2*k*pi
enako: cos(3*x/2)+cos(x/2) | 2*cos(x)*cos(x/2)
enako: 1+cos(x) | 2*cos(x/2)^2
resi: 2*z^2-z-1=0 | z | 1, -1/2
resi: cos(3*x/2)+cos(x/2)=1+cos(x) | x | 4*k*pi, pi+2*k*pi, 4*pi/3+4*k*pi, -4*pi/3+4*k*pi
>>

:::simboli
x | angle of rotation (the unknown) | |
a | right-hand side of the equation (given value); the number whose inverse trigonometric function we find | |
x_1 | principal solution | x_1 = \arcsin a | | for the cosine $\arccos a$, for the tangent $\arctan a$
k | any integer | | – | $k \in \mathbb{Z}$
u | voltage in the socket | u = 325\,\text{V} \cdot \sin(100\pi t) | V
t | time | | s
y | new unknown (the whole argument of the sine) | y = 100\pi t | rad
\alpha, \beta | the angles in the sum-to-product formula | |
:::
