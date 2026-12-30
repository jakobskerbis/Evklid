---
izvirnik: 202f3602863a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

While your phone is loading a page, a dot on the screen spins around the centre of an icon. Let us say that it moves around a circle with radius $1\,\text{cm}$. It starts to the right of the centre, at the same height, and turns anticlockwise. After a turn of $30^\circ$ it is $0.5\,\text{cm}$ above the centre, because $\sin 30^\circ = \frac12$.

**A puzzle.** How high is the dot after a turn of $150^\circ$? And after $210^\circ$? Draw a circle and try before you read on.

A right-angled triangle does not help here: there is no angle of $150^\circ$ in any right-angled triangle. So we extend the trigonometric functions to **any angle**: to obtuse angles, angles above $360^\circ$ and also to negative angles. The **unit circle** helps us. You will also meet a new unit for angles, the **radian**. It is used by the programs that draw animations on your phone, and also by physics and all further mathematics.

## Razlaga

**1. An angle means a turn.** Think of an angle as the rotation of an arm. The **fixed arm** lies on the positive half of the $x$-axis. The **moving arm** rotates about the origin. If it turns anticlockwise, the angle is **positive**, and if it turns clockwise, it is **negative**. In this way an angle of $400^\circ$ (one full turn and another $40^\circ$) or an angle of $-90^\circ$ also makes sense.

**2. The unit circle.** The **unit circle** is the circle with its centre at the origin and radius $1$. The moving arm of the angle $\alpha$ crosses it at the point $T(x, y)$. We define:

$$\cos\alpha = x, \qquad \sin\alpha = y$$

$$\tan\alpha = \frac{y}{x} = \frac{\sin\alpha}{\cos\alpha}, \quad x \neq 0$$

So cosine is the horizontal coordinate of the point $T$, and sine the vertical one. For acute angles this agrees with the old definition: from the point $T$ we drop a perpendicular to the $x$-axis and get a right-angled triangle with hypotenuse $1$. The adjacent side is $x$, the opposite side is $y$.

Compare the old and the new definition:

| | triangle | circle |
|---|---|---|
| angle | acute | any |
| $\sin\alpha$ | $\frac{\text{opposite}}{\text{hypotenuse}}$ | $y$ of the point $T$ |
| $\cos\alpha$ | $\frac{\text{adjacent}}{\text{hypotenuse}}$ | $x$ of the point $T$ |

The difference is in the sign. In a triangle sine and cosine are always positive; on the circle the sign depends on the position of $T$. The length of a side cannot be negative, but a coordinate can be.

**3. Special angles.** On the axes we read off the point $T$ straight from the picture:

| angle $\alpha$ | point $T$ | $\cos\alpha$ | $\sin\alpha$ |
|---|---|---|---|
| $0^\circ$ | $(1, 0)$ | $1$ | $0$ |
| $90^\circ$ | $(0, 1)$ | $0$ | $1$ |
| $180^\circ$ | $(-1, 0)$ | $-1$ | $0$ |
| $270^\circ$ | $(0, -1)$ | $0$ | $-1$ |

At $90^\circ$ and $270^\circ$ we have $x = 0$, so $\tan\alpha$ is **not defined** there.

:::premisli
The angle $\alpha = 120^\circ$ is between $90^\circ$ and $180^\circ$. Without calculating, predict the signs of $\cos 120^\circ$ and $\sin 120^\circ$.
---
The point $T$ lies to the left of the $y$-axis and above the $x$-axis. So $\cos 120^\circ < 0$ and $\sin 120^\circ > 0$.
:::

**4. Signs by quadrant.** A **quadrant** is a quarter of the plane between the axes; points on the axes do not belong to any quadrant. The sign of sine is the sign of the coordinate $y$, the sign of cosine is the sign of the coordinate $x$. Tangent is positive when the two coordinates have the same sign:

| quadrant | $\sin$ | $\cos$ | $\tan$ |
|---|---|---|---|
| I. $0^\circ$–$90^\circ$ | $+$ | $+$ | $+$ |
| II. $90^\circ$–$180^\circ$ | $+$ | $-$ | $-$ |
| III. $180^\circ$–$270^\circ$ | $-$ | $-$ | $+$ |
| IV. $270^\circ$–$360^\circ$ | $-$ | $+$ | $-$ |

**5. The reference angle.** The angle $150^\circ$ is $30^\circ$ away from the negative half of the $x$-axis. This acute angle between the moving arm and the $x$-axis is called the **reference angle**. The point for $150^\circ$ is the mirror image of the point for $30^\circ$ in the $y$-axis. So $\sin 150^\circ = \sin 30^\circ = \frac12$ and $\cos 150^\circ = -\cos 30^\circ = -\frac{\sqrt3}{2}$. In general: you get the **absolute value** from the reference angle and the **sign** from the quadrant.

This also solves the puzzle with the dot: at $150^\circ$ it is $0.5\,\text{cm}$ above the centre, and at $210^\circ$ it is $0.5\,\text{cm}$ below it, because $\sin 210^\circ = -\sin 30^\circ = -\frac12$.

In the simulation below (“The unit circle”) set the angle first to $30^\circ$, then to $150^\circ$. Notice that the vertical coordinate of the point stays the same, while the horizontal one changes sign. Then also try $210^\circ$ and $330^\circ$.

**6. The fundamental identity.** The point $T(x, y)$ lies on a circle with radius $1$, so by Pythagoras' theorem $x^2 + y^2 = 1$:

$$\sin^2\alpha + \cos^2\alpha = 1$$

It also follows from this that sine and cosine are always between $-1$ and $1$.

**7. Angles above $360^\circ$ and negative angles.** The angles $\alpha$ and $\alpha + 360^\circ$ have the same moving arm, so they have the same values of the trigonometric functions. Thus $\sin 390^\circ = \sin 30^\circ$ and $\cos(-60^\circ) = \cos 300^\circ$, because $-60^\circ + 360^\circ = 300^\circ$.

**8. The radian.** The degree is a convention: we divide a full angle into $360$ equal parts. But we can also measure an angle by the **length of the arc** on the unit circle. A **radian** (rad) is the angle at the centre that corresponds to an arc as long as the radius. The circumference of the unit circle is $2\pi$, so a full angle is $2\pi$ radians:

$$360^\circ = 2\pi\,\text{rad}, \qquad 180^\circ = \pi\,\text{rad}$$

One radian is $\frac{180^\circ}{\pi} \approx 57.3^\circ$. Remember the common angles:

| degrees | radians |
|---|---|
| $30^\circ$ | $\frac{\pi}{6}$ |
| $45^\circ$ | $\frac{\pi}{4}$ |
| $60^\circ$ | $\frac{\pi}{3}$ |
| $90^\circ$ | $\frac{\pi}{2}$ |

When an angle is given in radians, we usually leave out the unit rad: $\sin\frac{\pi}{2} = 1$. That is why the calculator on your phone has two modes: DEG for degrees and RAD for radians.

:::premisli
In which quadrant is the angle $3$ (radians)? First estimate, then think how much $\pi$ is.
---
In quadrant II. We have $\frac{\pi}{2} \approx 1.57 < 3 < \pi \approx 3.14$, so the angle is slightly smaller than a straight angle ($3\,\text{rad} \approx 171.9^\circ$).
:::

## Rešeni primeri

### Example 1 (easier)

Convert the angle $150^\circ$ to radians and the angle $\frac{5\pi}{4}$ to degrees.

**Podatki:** $\alpha = 150^\circ$, $\beta = \frac{5\pi}{4}\,\text{rad}$
**Iščemo:** $\alpha$ in radians, $\beta$ in degrees

:::formula
$\pi\,\text{rad} = 180^\circ$, so $\alpha_{\text{rad}} = \alpha^\circ \cdot \dfrac{\pi}{180^\circ}$ and $\beta^\circ = \beta_{\text{rad}} \cdot \dfrac{180^\circ}{\pi}$
:::

**Rešitev:**

1. Degrees to radians: $150^\circ \cdot \frac{\pi}{180^\circ} = \frac{5\pi}{6}$, because $\frac{150}{180}$ simplifies to $\frac56$.
2. Radians to degrees: $\frac{5\pi}{4} \cdot \frac{180^\circ}{\pi} = 5 \cdot 45^\circ = 225^\circ$, because $\pi$ cancels.
3. Answer: $150^\circ = \frac{5\pi}{6}$ and $\frac{5\pi}{4} = 225^\circ$.

### Example 2 (medium)

Calculate the exact values of $\sin\alpha$, $\cos\alpha$ and $\tan\alpha$ for $\alpha = \frac{4\pi}{3}$.

**Podatki:** $\alpha = \frac{4\pi}{3}$
**Iščemo:** $\sin\alpha$, $\cos\alpha$, $\tan\alpha$

:::formula
Absolute value from the reference angle, sign from the quadrant; $\tan\alpha = \dfrac{\sin\alpha}{\cos\alpha}$
:::

**Rešitev:**

1. We convert to degrees so that the angle is easier to draw: $\frac{4\pi}{3} = 240^\circ$.
2. The angle is between $180^\circ$ and $270^\circ$, so in quadrant III, where sine and cosine are negative.
3. The reference angle is $240^\circ - 180^\circ = 60^\circ$, because we measure the angle from the negative half of the $x$-axis.
4. $\sin 240^\circ = -\sin 60^\circ = -\frac{\sqrt3}{2}$ and $\cos 240^\circ = -\cos 60^\circ = -\frac12$.
5. $\tan 240^\circ = \dfrac{-\sqrt3/2}{-1/2} = \sqrt3$, which is positive, as it must be in quadrant III.
6. Answer: $\sin\frac{4\pi}{3} = -\frac{\sqrt3}{2}$, $\cos\frac{4\pi}{3} = -\frac12$ and $\tan\frac{4\pi}{3} = \sqrt3$.

### Example 3 (harder)

The dot on a loading icon moves around the centre of the icon in a circle with radius $12\,\text{mm}$. The centre of the icon is $40\,\text{mm}$ above the bottom edge of the screen. The dot starts to the right of the centre, at the height of the centre, and turns in the positive direction through an angle of $\frac{7\pi}{6}$. How high above the bottom edge of the screen is it now, and how far horizontally from the centre?

**Podatki:** $r = 12\,\text{mm}$, height of the centre $h_0 = 40\,\text{mm}$, angle $\varphi = \frac{7\pi}{6}$, starting position: to the right of the centre at its height
**Iščemo:** the height of the dot $h$ and its horizontal displacement $x$ from the centre

:::formula
A point on a circle with radius $r$: $x = r\cos\varphi$, $y = r\sin\varphi$; height $h = h_0 + y$
:::

**Rešitev:**

1. We place the origin at the centre of the icon. A circle with radius $12$ is the unit circle enlarged $12$ times, so both coordinates are multiplied by $r$.
2. We convert the angle: $\frac{7\pi}{6} = 210^\circ$, which is quadrant III with the reference angle $30^\circ$.
3. $\sin 210^\circ = -\frac12$ and $\cos 210^\circ = -\frac{\sqrt3}{2}$, because both are negative in quadrant III.
4. $y = 12\,\text{mm} \cdot \left(-\frac12\right) = -6\,\text{mm}$: the dot is $6\,\text{mm}$ below the centre.
5. $h = 40\,\text{mm} - 6\,\text{mm} = 34\,\text{mm}$, because we measure the height from the bottom edge.
6. $x = 12\,\text{mm} \cdot \left(-\frac{\sqrt3}{2}\right) = -6\sqrt3\,\text{mm} \approx -10.4\,\text{mm}$, which means to the left of the centre.
7. Answer: the dot is $34\,\text{mm}$ above the bottom edge of the screen and approximately $10.4\,\text{mm}$ to the left of the centre of the icon.

### Example 4: your turn

The angle $\alpha$ is in quadrant II and $\sin\alpha = \frac35$. Calculate $\cos\alpha$ and $\tan\alpha$.

**Podatki:** $\sin\alpha = \frac35$, $\alpha$ in quadrant II
**Iščemo:** $\cos\alpha$, $\tan\alpha$

:::formula
$\sin^2\alpha + \cos^2\alpha = 1$, $\quad \tan\alpha = \dfrac{\sin\alpha}{\cos\alpha}$
:::

**Rešitev:**

1. From the fundamental identity: $\cos^2\alpha = 1 - \frac{9}{25} = \frac{16}{25}$.
2. So $\cos\alpha = \frac45$ or $\cos\alpha = -\frac45$; taking the square root gives two possibilities.
3. Choose the correct sign and calculate the tangent as well:

:::premisli
What are $\cos\alpha$ and $\tan\alpha$?
---
In quadrant II cosine is negative, so $\cos\alpha = -\frac45$. Then $\tan\alpha = \dfrac{3/5}{-4/5} = -\frac34$.
:::

## Pogoste napake

- **Forgotten sign.** “$\cos 120^\circ = \cos 60^\circ = \frac12$.” The reference angle gives only the absolute value. The point for $120^\circ$ lies to the left of the $y$-axis, so $\cos 120^\circ = -\frac12$. Always determine the quadrant first.
- **A radian is as small as a degree.** “The angle $2$ is almost nothing, so it is in quadrant I.” One radian is approximately $57.3^\circ$, not $1^\circ$. The angle $2$ is approximately $114.6^\circ$, so it is in quadrant II. Compare it with $\frac{\pi}{2} \approx 1.57$ and $\pi \approx 3.14$.
- **Calculator in the wrong mode.** “$\sin 30 = -0.988$, so the sine of $30^\circ$ is negative.” The calculator was set to radians (RAD) and calculated the sine of $30$ radians. For degrees switch to DEG; otherwise convert the angle.
- **The tangent of a right angle.** “$\tan 90^\circ = 0$” or “$\tan 90^\circ = 1$”. At $90^\circ$ we have $x = \cos 90^\circ = 0$, and we cannot divide by zero. So $\tan 90^\circ$ is not defined.
- **Swapped coordinates.** “Sine is the horizontal coordinate.” Cosine is $x$ (horizontal), sine is $y$ (vertical). The alphabet helps: $x$ comes before $y$ and $\cos$ before $\sin$, as in the pair $(\cos\alpha, \sin\alpha)$.

## Povzetek

- The **unit circle** has its centre at the origin and radius $1$.
- We measure an angle from the positive half of the $x$-axis, positive in the anticlockwise direction.
- The moving arm crosses the circle at the point $T(\cos\alpha, \sin\alpha)$.

$$\tan\alpha = \frac{\sin\alpha}{\cos\alpha},\quad \cos\alpha \neq 0$$

- You get the **sign** from the quadrant and the absolute value from the reference angle.

$$\sin^2\alpha + \cos^2\alpha = 1$$

- So $-1 \le \sin\alpha \le 1$ and $-1 \le \cos\alpha \le 1$.
- The angles $\alpha$ and $\alpha + 360^\circ$ have the same values of the trigonometric functions.

**The radian:**

$$\pi\,\text{rad} = 180^\circ,\quad 1\,\text{rad} \approx 57.3^\circ$$

- Degrees to radians: multiply by $\dfrac{\pi}{180^\circ}$.
- Radians to degrees: multiply by $\dfrac{180^\circ}{\pi}$.

## Ponovitev

**Formule**
- On the unit circle: $T(\cos\alpha, \sin\alpha)$ (know by heart)
- $\tan\alpha = \frac{\sin\alpha}{\cos\alpha}$ for $\cos\alpha \ne 0$ (know by heart)
- $\sin^2\alpha + \cos^2\alpha = 1$ (know by heart)
- $\pi\,\text{rad} = 180^\circ$, $1\,\text{rad} \approx 57.3^\circ$ (know by heart)

**Postopek**
1. Convert an angle in radians to degrees: $\frac{7\pi}{6} = 210^\circ$.
2. Subtract multiples of $360^\circ$.
3. Determine the quadrant and the reference angle.
4. Take the absolute value at the reference angle.
5. Determine the sign from the quadrant.

**Pazi na**
- The sign comes from the quadrant: $\cos 120^\circ = -\frac12$, not $\frac12$.
- $1\,\text{rad} \approx 57.3^\circ$: the angle $2$ is in quadrant II.
- Calculator: DEG for degrees, RAD for radians.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Without using a calculator, work out the exact value of the expression $\sin\frac{7\pi}{4} \cdot \cos\frac{3\pi}{4} - \tan\frac{8\pi}{3}$.

**Rešitev:**

1. The angle $\frac{7\pi}{4} = 315^\circ$ is in quadrant IV with the reference angle $45^\circ$, so $\sin\frac{7\pi}{4} = -\frac{\sqrt2}{2}$. The angle $\frac{3\pi}{4} = 135^\circ$ is in quadrant II with the reference angle $45^\circ$, so $\cos\frac{3\pi}{4} = -\frac{\sqrt2}{2}$.
2. The product: $\left(-\frac{\sqrt2}{2}\right) \cdot \left(-\frac{\sqrt2}{2}\right) = \frac{2}{4} = \frac12$.
3. We have $\frac{8\pi}{3} = 2\pi + \frac{2\pi}{3}$, so $\tan\frac{8\pi}{3} = \tan\frac{2\pi}{3} = \tan 120^\circ$. The angle $120^\circ$ is in quadrant II with the reference angle $60^\circ$, where tangent is negative: $\tan\frac{8\pi}{3} = -\sqrt3$.
4. The expression: $\frac12 - \left(-\sqrt3\right) = \frac12 + \sqrt3$.
5. Answer: the value of the expression is $\frac12 + \sqrt3$.

**Točkovanje:** 1 mark for $\sin\frac{7\pi}{4} = -\frac{\sqrt2}{2}$ and $\cos\frac{3\pi}{4} = -\frac{\sqrt2}{2}$ with the correct signs, 1 mark for $\tan\frac{8\pi}{3} = -\sqrt3$ (with the full angle subtracted), 1 mark for the final result $\frac12 + \sqrt3$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The moving arm of the angle $\alpha$, $0 \le \alpha < 2\pi$, crosses the unit circle at the point $T\left(-\frac{5}{13}, y\right)$, which lies below the $x$-axis.

a) Calculate $y$ and write down $\cos\alpha$ and $\sin\alpha$. (2 marks)
b) Determine in which quadrant the angle $\alpha$ lies, and calculate $\tan\alpha$. (2 marks)
c) The point $S$ is the mirror image of the point $T$ in the $x$-axis. The moving arm of the angle $\beta$, $0 \le \beta < 2\pi$, crosses the unit circle at the point $S$. Write down the coordinates of the point $S$, express $\beta$ in terms of $\alpha$ and write down $\sin\beta$ and $\cos\beta$. (3 marks)

**Rešitev:**

1. a) The point $T$ lies on the unit circle, so $\left(-\frac{5}{13}\right)^2 + y^2 = 1$ and $y^2 = 1 - \frac{25}{169} = \frac{144}{169}$.
2. a) The point $T$ lies below the $x$-axis, so $y < 0$ and $y = -\frac{12}{13}$. Hence $\cos\alpha = -\frac{5}{13}$ and $\sin\alpha = -\frac{12}{13}$.
3. b) Both coordinates of the point $T$ are negative, so the angle $\alpha$ is in quadrant III.
4. b) $\tan\alpha = \dfrac{\sin\alpha}{\cos\alpha} = \dfrac{-12/13}{-5/13} = \dfrac{12}{5}$, which is positive, as it must be in quadrant III.
5. c) Reflection in the $x$-axis keeps the coordinate $x$ and changes the sign of the coordinate $y$: $S\left(-\frac{5}{13}, \frac{12}{13}\right)$.
6. c) The arm of the angle $\beta$ is the mirror image of the arm of the angle $\alpha$ in the $x$-axis, so $\beta = -\alpha + 2\pi = 2\pi - \alpha$. Because $\pi < \alpha < \frac{3\pi}{2}$, we have $\frac{\pi}{2} < \beta < \pi$, so $\beta$ does lie in $[0, 2\pi)$.
7. c) From the coordinates of the point $S$: $\sin\beta = \frac{12}{13}$ and $\cos\beta = -\frac{5}{13}$.
8. Answer: a) $y = -\frac{12}{13}$, $\cos\alpha = -\frac{5}{13}$, $\sin\alpha = -\frac{12}{13}$; b) quadrant III, $\tan\alpha = \frac{12}{5}$; c) $S\left(-\frac{5}{13}, \frac{12}{13}\right)$, $\beta = 2\pi - \alpha$, $\sin\beta = \frac{12}{13}$, $\cos\beta = -\frac{5}{13}$.

**Točkovanje:** a) 1 mark for the equation $\frac{25}{169} + y^2 = 1$ (or $y^2 = \frac{144}{169}$), 1 mark for $y = -\frac{12}{13}$ with the sign justified, and $\cos\alpha$ and $\sin\alpha$; b) 1 mark for quadrant III, 1 mark for $\tan\alpha = \frac{12}{5}$; c) 1 mark for the coordinates of the point $S$, 1 mark for $\beta = 2\pi - \alpha$, 1 mark for $\sin\beta = \frac{12}{13}$ and $\cos\beta = -\frac{5}{13}$.

### Oral question 1

:::premisli
How do we define the sine, cosine and tangent of any angle with the help of the unit circle?
---
The unit circle has its centre at the origin of the coordinate system and radius $1$. We draw the angle $\alpha$ from the positive half of the $x$-axis, positive in the anticlockwise direction, and its moving arm crosses the unit circle at the point $T(x, y)$. The cosine of the angle is the x-coordinate of this point, $\cos\alpha = x$, and the sine is its y-coordinate, $\sin\alpha = y$. Tangent is the quotient $\tan\alpha = \frac{\sin\alpha}{\cos\alpha}$ and is defined only when $\cos\alpha \neq 0$. For acute angles this definition agrees with the definition in a right-angled triangle.
:::

### Oral question 2

:::premisli
Derive the identity $\sin^2\alpha + \cos^2\alpha = 1$ for any angle and explain what follows from it for the values of sine and cosine.
---
The moving arm of the angle $\alpha$ crosses the unit circle at the point $T(\cos\alpha, \sin\alpha)$. The distance of the point $T$ from the origin equals the radius $1$. By Pythagoras' theorem the square of this distance equals $x^2 + y^2$, so $\cos^2\alpha + \sin^2\alpha = 1$. Both squares are non-negative, so neither is greater than $1$, and therefore sine and cosine are always between $-1$ and $1$.
:::

### Oral question 3

:::premisli
Explain how you use the reference angle to calculate the value of a trigonometric function of an angle that is not acute, and show the procedure with an example.
---
If the angle is greater than $360^\circ$ or negative, we first add or subtract full angles to bring it to an angle between $0^\circ$ and $360^\circ$, and determine the quadrant in which it lies. The reference angle is the acute angle between the moving arm and the $x$-axis: in quadrant II it is $180^\circ - \alpha$, in quadrant III $\alpha - 180^\circ$ and in quadrant IV $360^\circ - \alpha$. We get the absolute value of the trigonometric function from the reference angle, and the sign from the quadrant. For example, the angle $225^\circ$ is in quadrant III with the reference angle $45^\circ$, so $\cos 225^\circ = -\cos 45^\circ = -\frac{\sqrt2}{2}$.
:::

## Drugače: Na sliki

Draw a coordinate system and a circle with radius $1$. From the point $T$ on the circle drop two shadows: one vertically onto the $x$-axis and one horizontally onto the $y$-axis.

- The shadow on the $x$-axis is **cosine**. When $T$ is to the right of the $y$-axis, the shadow is on the positive part, and when it is to the left, on the negative part.
- The shadow on the $y$-axis is **sine**. When $T$ is above the $x$-axis, it is positive, and below it negative.

Now go slowly around the circle. At the top ($90^\circ$) the shadow on the $x$-axis has length zero and the shadow on the $y$-axis is the greatest, $1$. On the left ($180^\circ$) it is just the opposite, except that the shadow on the $x$-axis is now $-1$. The shadows never grow beyond $1$, because the point cannot leave the circle. Two points that are mirror images in the $y$-axis (e.g. $30^\circ$ and $150^\circ$) have the same shadow on the $y$-axis and opposite shadows on the $x$-axis.

## Drugače: Iz vsakdanjega življenja

Think of the valve on a bicycle wheel when the bike is on a stand and you spin the wheel. You look at it from the side, and the axle of the wheel is the origin. We measure the angle $\alpha$ from the position where the valve is at the front at the height of the axle.

- The height of the valve above the axle is $r \cdot \sin\alpha$. When the valve is at the bottom, this height is negative: the valve is below the axle.
- The displacement of the valve forwards or backwards from the axle is $r \cdot \cos\alpha$. Negative means backwards.

When the wheel makes a full turn, the valve is back where it was. So an angle of $400^\circ$ gives the same position as an angle of $40^\circ$.

You can picture radians with a piece of string: cut a string as long as the radius of the wheel and stretch it along the rim. The angle that this arc makes at the centre is $1$ radian. You lay slightly more than six such strings along the rim ($2\pi \approx 6.28$) to get all the way round.

## Drugače: Korak za korakom s številkami

For each angle repeat the same four steps: quadrant, reference angle, both signs, values.

| angle | quadrant | acute angle | $(\cos, \sin)$ |
|---|---|---|---|
| $30^\circ$ | I. | $30^\circ$ | $(\frac{\sqrt3}{2}, \frac12)$ |
| $150^\circ$ | II. | $30^\circ$ | $(-\frac{\sqrt3}{2}, \frac12)$ |
| $210^\circ$ | III. | $30^\circ$ | $(-\frac{\sqrt3}{2}, -\frac12)$ |
| $330^\circ$ | IV. | $30^\circ$ | $(\frac{\sqrt3}{2}, -\frac12)$ |

You get the reference angle like this: in quadrant II $180^\circ - \alpha$, in quadrant III $\alpha - 180^\circ$, in quadrant IV $360^\circ - \alpha$.

You can see the pattern: all four points are vertices of a rectangle inscribed in the circle. The numbers are the same, only the signs change. Also check the fundamental identity for $150^\circ$: $\left(-\frac{\sqrt3}{2}\right)^2 + \left(\frac12\right)^2 = \frac34 + \frac14 = 1$.

## Drugače: Bolj natančno

Trigonometric functions are functions of a real variable. To every real number $\alpha$ (an angle in radians) we assign the point $T$ on the unit circle that we reach if we travel an arc of length $|\alpha|$ from the point $(1, 0)$, anticlockwise for positive $\alpha$. Then $\cos\alpha$ is the x-coordinate and $\sin\alpha$ the y-coordinate of the point $T$.

Because the circumference of the unit circle is $2\pi$, for every integer $k$ we have
$$\sin(\alpha + 2k\pi) = \sin\alpha, \quad \cos(\alpha + 2k\pi) = \cos\alpha.$$

From the symmetry of the circle in the $x$-axis it follows that $\sin(-\alpha) = -\sin\alpha$ and $\cos(-\alpha) = \cos\alpha$. From the symmetry in the $y$-axis it follows that $\sin(\pi - \alpha) = \sin\alpha$ and $\cos(\pi - \alpha) = -\cos\alpha$.

The radian is a natural unit: on a circle with radius $r$ the length of the arc for the angle at the centre $\alpha$ (in radians) is simply $l = r\alpha$, without the factor $\frac{\pi}{180}$.

## Preveri se

? Which statement is correct?
- The sine of an angle is always positive, because it is the ratio of two lengths.
~ This is true only for acute angles in a right-angled triangle. On the unit circle sine is the coordinate $y$, which can be negative.
+ The sine of an angle is the vertical coordinate of the point where the moving arm crosses the unit circle.
- $\tan 90^\circ = 0$.
~ At $90^\circ$ it is cosine that is zero, and it is in the denominator, not sine in the numerator. So $\tan 90^\circ$ is not defined.
- One radian is one degree.
~ A radian is the angle for which the arc is as long as the radius. This is approximately $57.3^\circ$.
> The moving arm crosses the unit circle at $T(\cos\alpha, \sin\alpha)$: sine is the coordinate $y$, cosine the coordinate $x$.

? (no calculator) What is $\cos 120^\circ$? Enter a decimal number.
= -0.5 | 0.001
~ 0.5 | That is $\cos 60^\circ$ without the sign. The angle $120^\circ$ is in quadrant II, where cosine is negative.
~ -0.87 | The sign is correct, but the absolute value is $\sin 60^\circ = \frac{\sqrt3}{2} \approx 0.87$, not $\cos 60^\circ$. You swapped sine and cosine.
> The reference angle is $60^\circ$, $\cos 60^\circ = \frac12$, and in quadrant II cosine is negative: $\cos 120^\circ = -\frac12$.

? Luka calculated $\sin 300^\circ$: “(1) The angle is in quadrant IV. (2) The reference angle is $360^\circ - 300^\circ = 60^\circ$. (3) So $\sin 300^\circ = \frac{\sqrt3}{2}$.” Where is the mistake?
- In step (1): the angle $300^\circ$ is in quadrant III.
~ Quadrant III extends only to $270^\circ$. The angle $300^\circ$ is between $270^\circ$ and $360^\circ$, so it is in quadrant IV.
- In step (2): the reference angle is $300^\circ - 270^\circ = 30^\circ$.
~ We measure the reference angle from the $x$-axis, not from the $y$-axis. In quadrant IV this is $360^\circ - \alpha$.
+ In step (3): in quadrant IV sine is negative, so $\sin 300^\circ = -\frac{\sqrt3}{2}$.
- There is no mistake.
~ The acute angle gives only the absolute value. The point for $300^\circ$ lies below the $x$-axis, so its coordinate $y$ is negative.
> Steps (1) and (2) are right. In quadrant IV $y < 0$, so $\sin 300^\circ = -\sin 60^\circ = -\frac{\sqrt3}{2}$.

? Which angle is greater: $2\,\text{rad}$ or $100^\circ$?
+ $2\,\text{rad}$
- $100^\circ$
~ A radian is not a small unit like a degree. One radian is approximately $57.3^\circ$, and two are already more than $100^\circ$.
- We cannot compare them, because they are in different units.
~ You can convert the units: $\pi\,\text{rad} = 180^\circ$. Only then do you compare.
> $2\,\text{rad} = 2 \cdot \frac{180^\circ}{\pi} \approx 114.6^\circ$, which is more than $100^\circ$.

? On the calculator on your phone you type $\sin 30$ and get $-0.988$. What happened?
- The calculator calculated $\sin 30^\circ$ correctly; it really is negative.
~ The angle $30^\circ$ is in quadrant I, where sine is positive: $\sin 30^\circ = \frac12$.
+ The calculator is in RAD mode and calculated the sine of an angle of $30$ radians.
- The calculator is in DEG mode, so the result is wrong.
~ In DEG mode you would correctly get $\sin 30^\circ = 0.5$. It is the other mode that gives the wrong result.
> In RAD mode the calculator understands the number $30$ as $30\,\text{rad}$, and $\sin 30 \approx -0.988$. Switch to DEG or convert the angle to radians: $30^\circ = \frac{\pi}{6}$.

? (no calculator) What is $\tan 225^\circ$?
= 1 | 0
~ -1 | The angle $225^\circ$ is in quadrant III. There sine and cosine are both negative, but their quotient is positive.
> The reference angle is $225^\circ - 180^\circ = 45^\circ$ and $\tan 45^\circ = 1$. In quadrant III tangent is positive, so $\tan 225^\circ = 1$.

<<RACUN
vrednost: sin(7*pi/4) | -sqrt(2)/2
vrednost: cos(3*pi/4) | -sqrt(2)/2
vrednost: tan(8*pi/3) | -sqrt(3)
vrednost: sin(7*pi/4)*cos(3*pi/4)-tan(8*pi/3) | 1/2+sqrt(3)
resi: (-5/13)^2+y^2=1 | y | -12/13, 12/13
vrednost: (-12/13)/(-5/13) | 12/5
vrednost: sin(2*pi-(2*pi-acos(-5/13))) | 12/13
vrednost: cos(2*pi-acos(-5/13)) | -5/13
vrednost: sin(2*pi-acos(-5/13)) | -12/13
>>

:::simboli
\alpha | angle | | | in degrees or radians
x | x-coordinate of the point T | x = \cos\alpha | | on a circle with radius $r$: $x = r\cos\varphi$
y | y-coordinate of the point T | y = \sin\alpha | | on a circle with radius $r$: $y = r\sin\varphi$
k | any integer | | |
\alpha_{\text{rad}} | the angle $\alpha$ in radians | \alpha_{\text{rad}} = \alpha^\circ \cdot \frac{\pi}{180^\circ} | rad |
\beta | angle given in radians | \beta^\circ = \beta_{\text{rad}} \cdot \frac{180^\circ}{\pi} | | $\beta^\circ$ is the same angle in degrees
r | radius of the circle | | | in Example 3 the radius of the dot's circular path in mm
\varphi | angle through which the dot turns | | rad |
h | height of the dot above the bottom edge of the screen | h = h_0 + y | mm |
h_0 | height of the centre of the icon | | mm |
l | length of the arc | l = r\alpha | | $\alpha$ in radians
:::
