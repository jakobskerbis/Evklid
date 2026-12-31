---
izvirnik: e5db3428fc72
stanje: preverjeno
demo: kompleksna
avtor: AI
---

## Zakaj se tega učimo

At a mountain camp Nika was given a map and a note: “From the camp go straight to the point that is $3\,\text{km}$ east and $4\,\text{km}$ north. There turn left through a right angle and walk the same distance in the new direction. The treasure is there.” Before she sets off, she would like to know where she will end up and how far that is from the camp as the crow flies.

On a map every point has two coordinates, east–west and north–south. If we write the pair as one single number, movements, turns and distances become ordinary calculations. But for this we need a number that does not exist among the real numbers. With roots you saw that no real number squared gives $-1$. It will turn out that a turn through a right angle is described by multiplying by just such a number. This is how **complex numbers** arise. Electrical engineers use them to calculate alternating current, and engineers use them to process sound and images. We will find Nika's treasure in Example 3.

## Razlaga

**1. The map as a plane of numbers.** You already know the number line: positive numbers are to the right of $0$, negative ones to the left. Lay it on the map so that it points east, with zero at the camp. Through the camp also draw a vertical line towards the north. We write the point that is $3$ units east and $4$ north as one number $3 + 4i$. The letter $i$ tells us that we are counting $4$ in the direction of north.

| point on the map | number |
|---|---|
| $3$ east, $4$ north | $3 + 4i$ |
| $2$ west, $1$ south | $-2 - i$ |
| only $5$ east | $5$ |
| only $3$ north | $3i$ |

Now the same with symbols. A **complex number** is $z = a + bi$, where $a$ and $b$ are real numbers. The number $a$ is the **real part** ($\mathrm{Re}\,z = a$), and $b$ is the **imaginary part** ($\mathrm{Im}\,z = b$). Careful: the imaginary part is the real number $b$, not $bi$. The horizontal axis is the **real axis**, the vertical one the **imaginary axis**, and the whole plane is the **complex** or **Gaussian plane**. We denote the set of complex numbers by $\mathbb{C}$.

- For $b = 0$, $z = a$ is a real number on the real axis. So $\mathbb{R} \subset \mathbb{C}$.
- For $a = 0$ and $b \ne 0$, $z = bi$ is a **purely imaginary** number, for example $3i$.
- Two numbers are **equal** if they mean the same point: $a + bi = c + di$ exactly when $a = c$ and $b = d$.

**2. A turn to the left is multiplication by $i$.** Stand at the camp and look towards the point $1$, that is, east. A turn to the left through a right angle turns you to the north, towards the point $i$. Let us agree to write such a turn as multiplication by the number $i$: $1 \cdot i = i$. Another turn to the left turns you to the west, towards the point $-1$. Two turns are $i \cdot i$, and the result is $-1$:

$$i^2 = -1$$

The number $i$ is called the **imaginary unit**. It is not real, since the square of every real number is non-negative. After four turns you are looking east again, so the powers of the number $i$ repeat with period $4$. What matters is the remainder $n$ on division by $4$:

| remainder $n$ | $i^n$ | direction |
|---|---|---|
| $0$ | $1$ | east |
| $1$ | $i$ | north |
| $2$ | $-1$ | west |
| $3$ | $-i$ | south |

:::premisli
Nika starts by looking east and turns to the left $27$ times. Where is she looking at the end? So what is $i^{27}$?
---
South. Because $27 = 6 \cdot 4 + 3$, six full circles do not change anything and three turns remain. So $i^{27} = i^{24} \cdot i^3 = 1 \cdot (-i) = -i$.
:::

**3. Addition is one movement after another.** First you go by $3 + 4i$, then by $-1 + 2i$ ($1$ west and $2$ north). You end up at the point $2 + 6i$. In the picture you move the arrow of the second movement to the end of the first. In the calculation we add the real parts and the imaginary parts separately:

$$(a + bi) \pm (c + di) = (a \pm c) + (b \pm d)\,i$$

**Graphically.** We draw the numbers as arrows from the origin. The arrows $z_1$ and $z_2$ span a parallelogram, and the sum $z_1 + z_2$ is its diagonal from the origin (the parallelogram rule). We get the same if we move the arrow $z_2$ to the end of the arrow $z_1$. A difference is a sum with the opposite number: $z_1 - z_2 = z_1 + (-z_2)$. The number $-z_2$ is the mirror image of $z_2$ in the origin. The arrow $z_1 - z_2$ is parallel to the line segment from the point $z_2$ to the point $z_1$ and equally long, so $|z_1 - z_2|$ is the distance between the points. The drawing is in Example 1.

**4. Multiplication.** Because $i$ is a number, we multiply as with two binomials, every term by every term, and then replace $i^2$ with $-1$:

$$(a + bi)(c + di) = (ac - bd) + (ad + bc)\,i$$

You do not need to memorise the formula; it is enough to multiply as with two binomials. Example: $i(3 + 4i) = 3i + 4i^2 = -4 + 3i$. The point $3 + 4i$ has turned to the left through a right angle, anticlockwise.

**5. The conjugate is a mirror image.** Reflect a point in the real axis, that is, in the east–west axis. From $3 + 4i$ you get $3 - 4i$. This is the **complex conjugate**:

$$\bar{z} = a - bi$$

Only the sign of the imaginary part changes: $\overline{3 + 2i} = 3 - 2i$, $\overline{-4i} = 4i$, $\overline{5} = 5$. We have $z + \bar{z} = 2a$. In the product the mixed terms $-abi$ and $+abi$ cancel out:

$$z \cdot \bar{z} = (a + bi)(a - bi) = a^2 - b^2 i^2$$

$$z \cdot \bar{z} = a^2 + b^2$$

So the product of a number and its conjugate is always real and non-negative.

**6. The absolute value is the straight-line distance.** The point $a + bi$, the origin and the point $a$ on the real axis form a right-angled triangle with shorter sides $|a|$ and $|b|$. The distance of the point from the origin is the hypotenuse. It is called the **absolute value**, and we calculate it with Pythagoras' theorem:

$$|z| = \sqrt{a^2 + b^2}$$

For example, $|3 - 4i| = \sqrt{9 + 16} = 5$. For a real number it agrees with the absolute value you know: $|-7| = \sqrt{49} = 7$. Because $a^2 + b^2 = z \cdot \bar{z}$, we also have $|z| = \sqrt{z \cdot \bar{z}}$. A reflection does not change the distance, so $|\bar{z}| = |z|$. We also have $|z_1 \cdot z_2| = |z_1| \cdot |z_2|$ and $\left|\dfrac{z_1}{z_2}\right| = \dfrac{|z_1|}{|z_2|}$.

:::premisli
Is $|3 + 4i|$ equal to $|3| + |4i|$? First make a prediction, then calculate and explain with a picture.
---
No. $|3| + |4i| = 3 + 4 = 7$, $|3 + 4i| = 5$. Going $3$ east and then $4$ north is a detour along the two shorter sides. The straight line is the hypotenuse, and it is shorter. In general the absolute value of a sum is not the sum of the absolute values.
:::

**7. Division.** We multiply the numerator and the denominator by the conjugate of the **denominator**. The denominator becomes real, $c^2 + d^2$, and then we split the fraction into its real and imaginary parts (for $c + di \ne 0$):

$$\frac{a + bi}{c + di} = \frac{(a + bi)(c - di)}{c^2 + d^2}$$

This is the same method as rationalising the denominator with the conjugate expression when working with roots.

**Reciprocal.** The reciprocal of a number $z \ne 0$ is the number whose product with $z$ is $1$. We denote it by $\dfrac{1}{z}$, so $z \cdot \dfrac{1}{z} = 1$. We calculate it like any quotient: we multiply the numerator and the denominator by $\bar{z}$, and the denominator becomes $z \cdot \bar{z} = a^2 + b^2$:

$$\frac{1}{a + bi} = \frac{a - bi}{a^2 + b^2}$$

For example, $\dfrac{1}{3 + 4i} = \dfrac{3 - 4i}{25} = \dfrac{3}{25} - \dfrac{4}{25}\,i$. Check: $(3 + 4i)(3 - 4i) = 9 + 16 = 25$, divided by $25$ this is $1$. In particular, $\dfrac{1}{i} = -i$, since $i \cdot (-i) = -i^2 = 1$. Careful: $\dfrac{1}{3 + 4i}$ is not $\dfrac{1}{3} + \dfrac{1}{4}\,i$; you must not split a fraction by the terms of its denominator.

In the simulation below (“Complex numbers in the plane”) choose multiplication and put the point $w$ at $(0, 1)$, so that $w = i$. Move the point $z$ and watch: $z \cdot w$ is always $z$ turned to the left through a right angle, with the same absolute value. Then choose $\bar{z}$ and look at the reflection in the real axis.

**8. Quadratic equations with complex solutions.** The equation $x^2 = -9$ has no solution in the real numbers; in the complex numbers it has two: $x_{1{,}2} = \pm 3i$, since $(3i)^2 = (-3i)^2 = 9i^2 = -9$. In this way we solve every quadratic equation with real coefficients for which a negative number remains on the right after completing the square. Because $(x - 3)^2 = x^2 - 6x + 9$, we write the equation $x^2 - 6x + 13 = 0$ as $(x - 3)^2 + 4 = 0$, so $(x - 3)^2 = -4$. From this $x - 3 = 2i$ or $x - 3 = -2i$.

The solutions $x_{1{,}2} = 3 \pm 2i$ are conjugates, $x_2 = \bar{x}_1$, mirror images in the real axis in the plane. It is like this for every quadratic equation with real coefficients that has no real solutions. The sum and the product of conjugate numbers are real: $(3 + 2i) + (3 - 2i) = 6$ and $(3 + 2i)(3 - 2i) = 9 + 4 = 13$. So the product $(x - 3 - 2i)(x - 3 + 2i) = x^2 - 6x + 13$ has real coefficients. You will meet the general formula for the solutions in the lesson on the quadratic equation.

## Rešeni primeri

### Example 1 (easier)

The numbers $z_1 = 3 + 2i$ and $z_2 = 1 - 4i$ are given. Calculate $z_1 + z_2$, $z_1 - z_2$ and $z_1 \cdot z_2$. Also determine the sum and the difference graphically.

**Podatki:** $z_1 = 3 + 2i$, $z_2 = 1 - 4i$
**Iščemo:** the sum $z_1 + z_2$, the difference $z_1 - z_2$ (by calculation and graphically) and the product $z_1 \cdot z_2$

:::formula
$(a + bi) \pm (c + di) = (a \pm c) + (b \pm d)i$; we multiply as with two binomials and use $i^2 = -1$; graphically: the parallelogram rule, $z_1 - z_2 = z_1 + (-z_2)$
:::

**Rešitev:**

1. Sum: $(3 + 2i) + (1 - 4i) = (3 + 1) + (2 - 4)i = 4 - 2i$.
2. Difference: $(3 + 2i) - (1 - 4i) = (3 - 1) + (2 + 4)i = 2 + 6i$.
3. Product: $(3 + 2i)(1 - 4i) = 3 - 12i + 2i - 8i^2 = 3 - 10i + 8 = 11 - 10i$.
4. Graphically: the arrows $z_1$ and $z_2$ span a parallelogram, and its diagonal from the origin ends at the point $4 - 2i$. For the difference we draw $-z_2 = -1 + 4i$ and with the arrow $z_1$ span a second parallelogram. Its diagonal ends at the point $2 + 6i$. Both results agree with the calculation.

:::risba graf
opis: The complex plane. Blue arrows from the origin point to z₁ = 3 + 2i and z₂ = 1 − 4i, an orange one to −z₂ = −1 + 4i. The dashed parallelogram with vertices 0, z₁, 4 − 2i and z₂ has a green diagonal to z₁ + z₂ = 4 − 2i. The dashed parallelogram with vertices 0, −z₂, 2 + 6i and z₁ has a red diagonal to z₁ − z₂ = 2 + 6i.
x: -3 .. 6 | 1 | Re
y: -5 .. 7 | 1 | Im
enako: da
črta: 3; 2 -> 4; -2 -> 1; -4 | siva črtkano
črta: -1; 4 -> 2; 6 -> 3; 2 | siva črtkano
puščica: 0; 0 -> 3; 2 | | | modra
puščica: 0; 0 -> 1; -4 | | | modra
puščica: 0; 0 -> -1; 4 | | | oranžna
puščica: 0; 0 -> 4; -2 | | | zelena
puščica: 0; 0 -> 2; 6 | | | rdeča
točka: 3; 2 | z_1 | desno
točka: 1; -4 | z_2 | desno
točka: -1; 4 | −z_2 | levo
točka: 4; -2 | z_1 + z_2 | desno
točka: 2; 6 | z_1 − z_2 | desno
:::

5. Answer: $z_1 + z_2 = 4 - 2i$, $z_1 - z_2 = 2 + 6i$ and $z_1 \cdot z_2 = 11 - 10i$.

### Example 2 (medium)

Calculate the quotient $w = \dfrac{1 + 8i}{2 + i}$ and then its absolute value $|w|$.

**Podatki:** numerator $1 + 8i$, denominator $2 + i$
**Iščemo:** the quotient $w$ in the form $a + bi$, and $|w|$

:::formula
$\dfrac{z_1}{z_2} = \dfrac{z_1 \cdot \bar{z}_2}{z_2 \cdot \bar{z}_2}$, $\;(c + di)(c - di) = c^2 + d^2$, $\;|a + bi| = \sqrt{a^2 + b^2}$
:::

**Rešitev:**

1. The conjugate of the denominator is $2 - i$. We multiply the numerator and the denominator by it.
2. Denominator: $(2 + i)(2 - i) = 2^2 + 1^2 = 5$.
3. Numerator: $(1 + 8i)(2 - i) = 2 - i + 16i - 8i^2 = 2 + 15i + 8 = 10 + 15i$.
4. Quotient: $w = \dfrac{10 + 15i}{5} = 2 + 3i$.
5. Check: $(2 + 3i)(2 + i) = 4 + 2i + 6i + 3i^2 = 1 + 8i$. It agrees.
6. Absolute value: $|w| = \sqrt{2^2 + 3^2} = \sqrt{13} \approx 3.61$. Another way: $\dfrac{|1 + 8i|}{|2 + i|} = \dfrac{\sqrt{65}}{\sqrt{5}} = \sqrt{13}$.
7. Answer: $w = 2 + 3i$ and $|w| = \sqrt{13}$.

### Example 3 (harder): Nika's treasure

From the camp Nika goes straight to the point that is $3\,\text{km}$ east and $4\,\text{km}$ north. There she turns left through a right angle and walks the same distance in the new direction. Where is the treasure relative to the camp, how far is it to the camp as the crow flies, and how far has Nika walked?

**Podatki:** first movement $z_1 = 3 + 4i$ (in km; east is the real direction, north the imaginary one), the second movement is equally long and turned to the left through a right angle
**Iščemo:** the position of the treasure $z$, the straight-line distance $|z|$ and the distance walked

:::formula
a turn to the left through a right angle: $z_2 = i \cdot z_1$; $\;z = z_1 + z_2$; $\;|z| = \sqrt{a^2 + b^2}$
:::

**Rešitev:**

1. The second movement: $z_2 = i(3 + 4i) = 3i + 4i^2 = -4 + 3i$, because multiplying by $i$ turns to the left. So Nika goes $4\,\text{km}$ west and $3\,\text{km}$ north.
2. The position of the treasure is the sum of the movements: $z = (3 + 4i) + (-4 + 3i) = -1 + 7i$.
3. Straight-line distance: $|z| = \sqrt{(-1)^2 + 7^2} = \sqrt{50} \approx 7.07$, so approximately $7.07\,\text{km}$.
4. Each movement has length $|3 + 4i| = \sqrt{9 + 16} = 5$, so the distance walked is $5\,\text{km} + 5\,\text{km} = 10\,\text{km}$. This is more than the straight-line distance, as it must be for a detour.
5. Answer: the treasure is $1\,\text{km}$ west and $7\,\text{km}$ north of the camp, the straight-line distance to the camp is approximately $7.07\,\text{km}$, and Nika has walked $10\,\text{km}$.

### Example 4: your turn

Find the complex number $z$ for which $(1 + i)\,z + 3\bar{z} = 10 - i$. Also calculate $|z|$.

**Podatki:** equation $(1 + i)\,z + 3\bar{z} = 10 - i$
**Iščemo:** the number $z$ and its absolute value $|z|$

:::formula
$z = a + bi$, $\;\bar{z} = a - bi$; two complex numbers are equal when their real parts and their imaginary parts agree
:::

**Rešitev:**

1. We write $z = a + bi$, where $a$ and $b$ are real unknowns. Then $\bar{z} = a - bi$.
2. $(1 + i)(a + bi) = a + bi + ai + bi^2 = (a - b) + (a + b)i$.
3. $3\bar{z} = 3a - 3bi$.
4. The sum of the left side: $(a - b + 3a) + (a + b - 3b)i = (4a - b) + (a - 2b)i$.
5. We set it equal to the right side $10 - i$; because two numbers are equal only if both parts agree, the real parts give $4a - b = 10$ and the imaginary parts $a - 2b = -1$.
6. Solve this system of two linear equations, calculate $|z|$ and do a check.

:::premisli
What are $a$ and $b$, what is $z$ and how large is $|z|$?
---
From the second equation $a = 2b - 1$. We substitute into the first: $4(2b - 1) - b = 10$, so $7b = 14$ and $b = 2$, then $a = 2 \cdot 2 - 1 = 3$. So $z = 3 + 2i$ and $|z| = \sqrt{3^2 + 2^2} = \sqrt{13} \approx 3.61$. Check: $(1 + i)(3 + 2i) = 3 + 2i + 3i - 2 = 1 + 5i$ and $3(3 - 2i) = 9 - 6i$, the sum is $10 - i$.
:::

## Pogoste napake

- **$i^2 = 1$.** When you multiply, it is easy to forget that $i^2 = -1$. Wrong: $(3 + 2i)(1 - 4i) = 3 - 10i - 8$. Correct: $-8i^2 = -8 \cdot (-1) = +8$, so the result is $11 - 10i$.
- **The imaginary part with $i$.** For $z = 4 - 7i$ we have $\mathrm{Im}\,z = -7$, not $-7i$. The imaginary part is the real number in front of $i$, including its sign.
- **Conjugating the real part.** $\overline{3 + 2i} = -3 - 2i$ is wrong. Only the sign of the imaginary part changes: $\overline{3 + 2i} = 3 - 2i$. A reflection in the real axis does not move the point left or right. The number $-3 - 2i$ is the opposite number.
- **Absolute value without squares or with $i$.** Wrong: $|3 - 4i| = 3 - 4 = -1$ or $\sqrt{3^2 + (-4i)^2} = \sqrt{9 - 16}$, which is not even real. Into the formula you substitute the real numbers $a = 3$ and $b = -4$, and both squares are positive: $|3 - 4i| = \sqrt{3^2 + (-4)^2} = 5$. The absolute value is a distance, so it is never negative.
- **The rule for roots with negative numbers.** “$i^2 = \sqrt{-1} \cdot \sqrt{-1} = \sqrt{(-1)(-1)} = \sqrt{1} = 1$” is a wrong conclusion. The rule $\sqrt{a}\sqrt{b} = \sqrt{ab}$ is valid only for $a, b \ge 0$. It is better to calculate with $i$ and use $i^2 = -1$.

## Povzetek

**Imaginary unit:** $i^2 = -1$.

- **Complex number** $z = a + bi$ ($a, b \in \mathbb{R}$): $\mathrm{Re}\,z = a$, $\mathrm{Im}\,z = b$.
- It is the point $(a, b)$ in the complex plane: real axis horizontal, imaginary axis vertical.
- **Equality**: $a + bi = c + di$ exactly when $a = c$ and $b = d$.
- You add and subtract the real and the imaginary parts separately (one movement after another).
- You multiply as with two binomials and use $i^2 = -1$.
- Multiplying by $i$ turns a point to the left through a right angle.
- The powers of $i$ repeat with period $4$: $i, -1, -i, 1$.
- The **complex conjugate** $\bar{z} = a - bi$ is the mirror image in the real axis.

$$z \cdot \bar{z} = a^2 + b^2$$

The **absolute value** is the distance of the point $(a, b)$ from the origin:

$$|z| = \sqrt{a^2 + b^2}$$

- **Division:** you multiply the numerator and the denominator by the conjugate of the denominator.

**Reciprocal:**

$$\frac{1}{a + bi} = \frac{a - bi}{a^2 + b^2}$$

- Graphically, the sum is the diagonal of the parallelogram with sides $z_1$ and $z_2$; $z_1 - z_2 = z_1 + (-z_2)$.
- A quadratic equation with real coefficients and no real solutions has two conjugate complex solutions.

## Ponovitev

**Formule**
- $i^2 = -1$, $z = a + bi$, $\mathrm{Re}\,z = a$, $\mathrm{Im}\,z = b$ (learn by heart)
- $\bar{z} = a - bi$, $\;z \cdot \bar{z} = a^2 + b^2$ (learn by heart)
- $|z| = \sqrt{a^2 + b^2}$ (learn by heart)
- $\dfrac{1}{a + bi} = \dfrac{a - bi}{a^2 + b^2}$ (learn by heart)
- the powers of $i$ repeat with period $4$: $i, -1, -i, 1$ (learn by heart)

**Postopek**
1. Add the real and the imaginary parts separately.
2. Multiply as with two binomials and replace $i^2$ with $-1$.
3. When dividing, multiply the numerator and the denominator by the conjugate of the denominator.
4. Write the result in the form $a + bi$.
5. In an equation, equate the real parts and the imaginary parts.

**Pazi na**
- $i^2 = -1$, not $1$: so $-8i^2 = +8$.
- $\mathrm{Im}\,z$ is a real number without $i$: for $4 - 7i$ it is $-7$.
- You conjugate only the imaginary part: $\overline{3 + 2i} = 3 - 2i$.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

The number $z = 2 + i^{23}$ is given. Calculate the reciprocal $\dfrac{1}{z}$ and write it in the form $a + bi$.

**Rešitev:**

1. Because $23 = 5 \cdot 4 + 3$, we have $i^{23} = \left(i^4\right)^5 \cdot i^3 = 1 \cdot (-i) = -i$. So $z = 2 - i$.
2. We multiply the numerator and the denominator by the conjugate of the denominator: $\dfrac{1}{2 - i} = \dfrac{2 + i}{(2 - i)(2 + i)}$, the denominator is $2^2 + 1^2 = 5$.
3. $\dfrac{1}{z} = \dfrac{2 + i}{5} = \dfrac{2}{5} + \dfrac{1}{5}\,i$.
4. Answer: $\dfrac{1}{z} = \dfrac{2}{5} + \dfrac{1}{5}\,i$.

**Točkovanje:** 1 mark for $i^{23} = -i$ (or $z = 2 - i$), 1 mark for multiplying the numerator and the denominator by $2 + i$ and the denominator $5$, 1 mark for $\frac{2}{5} + \frac{1}{5}\,i$.

### Task 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The equation $x^2 - 4x + 13 = 0$ is given.

a) Solve the equation in the set of complex numbers. (2 marks)
b) Denote the solution with a positive imaginary part by $z_1$ and the other one by $z_2$. Describe where they lie in the complex plane and how they are related, and calculate their absolute values. (2 marks)
c) Calculate the quotient $\dfrac{z_1}{z_2}$ in the form $a + bi$ and its absolute value. (3 marks)

**Rešitev:**

1. a) Discriminant: $D = (-4)^2 - 4 \cdot 1 \cdot 13 = 16 - 52 = -36$, so $\sqrt{D} = \sqrt{-36} = 6i$.
2. a) $x_{1{,}2} = \dfrac{4 \pm 6i}{2} = 2 \pm 3i$.
3. b) $z_1 = 2 + 3i$ is the point $(2, 3)$, $z_2 = 2 - 3i$ is the point $(2, -3)$. The numbers are conjugates, $z_2 = \bar{z}_1$, so the points are mirror images in the real axis.
4. b) $|z_1| = |z_2| = \sqrt{2^2 + 3^2} = \sqrt{13}$; a reflection does not change the distance from the origin.
5. c) We multiply the numerator and the denominator by $2 + 3i$, the conjugate of the denominator: numerator $(2 + 3i)^2 = 4 + 12i + 9i^2 = -5 + 12i$, denominator $(2 - 3i)(2 + 3i) = 4 + 9 = 13$.
6. c) $\dfrac{z_1}{z_2} = \dfrac{-5 + 12i}{13} = -\dfrac{5}{13} + \dfrac{12}{13}\,i$.
7. c) $\left|\dfrac{z_1}{z_2}\right| = \dfrac{\sqrt{25 + 144}}{13} = \dfrac{13}{13} = 1$. This agrees with $\dfrac{|z_1|}{|z_2|} = \dfrac{\sqrt{13}}{\sqrt{13}} = 1$.
8. Answer: $z_1 = 2 + 3i$, $z_2 = 2 - 3i$; the points are mirror images in the real axis, $|z_1| = |z_2| = \sqrt{13}$; $\dfrac{z_1}{z_2} = -\dfrac{5}{13} + \dfrac{12}{13}\,i$ with absolute value $1$.

**Točkovanje:** a) 1 mark for $D = -36$, 1 mark for the solutions $2 \pm 3i$; b) 1 mark for the position of the points and the reflection in the real axis (conjugate numbers), 1 mark for $|z_1| = |z_2| = \sqrt{13}$; c) 1 mark for multiplying the numerator and the denominator by $2 + 3i$ and the denominator $13$, 1 mark for $-\frac{5}{13} + \frac{12}{13}\,i$, 1 mark for the absolute value $1$.

### Oral question 1

:::premisli
What is the conjugate of the complex number $z = a + bi$, what does it mean in the complex plane, and what is the product $z \cdot \bar{z}$?
---
The conjugate is $\bar{z} = a - bi$: the real part stays, the imaginary part changes sign. In the complex plane $\bar{z}$ is the mirror image of the point $z$ in the real axis. The product is $z \cdot \bar{z} = a^2 + b^2$, so a real non-negative number, equal to $|z|^2$. That is why, when dividing, we multiply the numerator and the denominator by the conjugate of the denominator, so that the denominator becomes real.
:::

### Oral question 2

:::premisli
Derive the rule for calculating the powers of the imaginary unit $i^n$, where $n$ is a natural number.
---
By definition $i^1 = i$ and $i^2 = -1$. From this $i^3 = i^2 \cdot i = -i$ and $i^4 = \left(i^2\right)^2 = 1$. Because $i^4 = 1$, for $n = 4k + r$ we have $i^n = \left(i^4\right)^k \cdot i^r = i^r$, so the powers repeat with period $4$. The value of $i^n$ depends only on the remainder $r$ on dividing $n$ by $4$: the remainders $0, 1, 2, 3$ correspond to the values $1, i, -1, -i$.
:::

### Oral question 3

:::premisli
Explain why we introduce complex numbers, and give an example of a quadratic equation with real coefficients that has solutions only in the set of complex numbers.
---
The square of every real number is non-negative, so the equation $x^2 = -1$ has no solution in the real numbers. We introduce the imaginary unit $i$ with the property $i^2 = -1$ and the complex numbers $a + bi$, in which every quadratic equation has a solution. An example is the equation $x^2 + 4 = 0$ with the solutions $x = 2i$ and $x = -2i$. A quadratic equation with real coefficients and a negative discriminant always has two conjugate complex solutions.
:::

## Drugače: Z analogijo

With roots you calculated with expressions such as $3 + 2\sqrt{5}$. You treated $\sqrt{5}$ like a letter and only at the end used $\left(\sqrt{5}\right)^2 = 5$. You treat the number $i$ in the same way, only the rule is $i^2 = -1$.

- **Addition.** Just as $(1 + 2\sqrt{5}) + (3 - \sqrt{5}) = 4 + \sqrt{5}$, we also have $(1 + 2i) + (3 - i) = 4 + i$. You collect like terms.
- **A conjugate pair.** $(3 + \sqrt{5})(3 - \sqrt{5}) = 9 - 5 = 4$ and $(3 + i)(3 - i) = 9 - i^2 = 10$. In both cases the mixed terms cancel out, and what remains is a number without a root or without $i$.
- **Division.** With roots you multiply the numerator and the denominator by the conjugate expression so that the root disappears from the denominator. With complex numbers you multiply them by the conjugate of the denominator so that $i$ disappears from the denominator.

Where the analogy stops working: $\sqrt{5}$ is a real number and lies on the number line between $2$ and $3$. The number $i$ has no place on the line, because its square is negative. So it gets its own axis, the imaginary axis.

## Drugače: Iz vsakdanjega življenja

**A plane and the wind.** A plane flies east at a speed of $400\,\text{km/h}$, while the wind carries it north at a speed of $30\,\text{km/h}$. The velocities add up like complex numbers: $400 + 30i$. So relative to the ground the plane travels slightly north of east at a speed of $\sqrt{400^2 + 30^2}\,\text{km/h} \approx 401\,\text{km/h}$, that is, at the absolute value of the sum.

**Alternating current.** With alternating current a load has an **impedance**, which electrical engineers write as a complex number: the real part is the ordinary resistance, and the imaginary part describes the effect of coils and capacitors. Because they use the letter $i$ for current, they write the imaginary unit as $j$. For a resistance of $30\,\Omega$ and an imaginary part of $40\,\Omega$ the magnitude of the impedance is $\sqrt{30^2 + 40^2}\,\Omega = 50\,\Omega$, which is precisely the absolute value.

## Drugače: Bolj natančno

A complex number can be defined rigorously as an **ordered pair** of real numbers $(a, b)$, where we add component by component and multiply by the rule

$$(a, b) \cdot (c, d) = (ac - bd,\ ad + bc).$$

Pairs of the form $(a, 0)$ behave exactly like real numbers, and we denote the pair $(0, 1)$ by $i$. By the rule $(0, 1) \cdot (0, 1) = (-1, 0)$, so $i^2 = -1$. So the “mysterious” $i$ is nothing other than the point $(0, 1)$, and we derive all the rules of calculation from the definition.

**Properties of conjugation.** By calculation you can verify that $\overline{z_1 + z_2} = \bar{z}_1 + \bar{z}_2$ and $\overline{z_1 \cdot z_2} = \bar{z}_1 \cdot \bar{z}_2$. From this follows the rule for the absolute value of a product: $|z_1 z_2|^2 = z_1 z_2 \cdot \bar{z}_1 \bar{z}_2 = \left(z_1 \bar{z}_1\right)\left(z_2 \bar{z}_2\right) = |z_1|^2 |z_2|^2$.

**We do not order complex numbers.** For real numbers the square of every non-zero number is positive. If the same rules of ordering applied to complex numbers, $1 = 1^2$ and $-1 = i^2$ would both be positive, and so would their sum $0$, which is impossible. So the expression $3 + i < 2 + 5i$ makes no sense. We can compare only absolute values, which are real numbers.

## Preveri se

? Three statements about the number $z = 4 - 7i$ are correct, one is wrong and does not belong with them. Which one?
- $\mathrm{Re}\,z = 4$
~ This statement is true: the real part is the number without $i$.
+ $\mathrm{Im}\,z = -7i$
- $\bar{z} = 4 + 7i$
~ This statement is true: in conjugation only the sign of the imaginary part changes, and the real part $4$ stays.
- $|z| = \sqrt{65}$
~ This statement is true: $|z| = \sqrt{4^2 + (-7)^2} = \sqrt{16 + 49} = \sqrt{65}$. The square of the number $-7$ is positive.
> The imaginary part is the real number in front of $i$, including its sign: $\mathrm{Im}\,z = -7$, not $-7i$.

? What is $(2 - i)^2$?
- $5$
~ You wrote $4 - i^2$ and left out the mixed term $-4i$. The square of a binomial has three terms.
- $5 - 4i$
~ You used $i^2 = 1$. Because $i^2 = -1$, we have $4 - 4i + i^2 = 3 - 4i$.
+ $3 - 4i$
- $3 + 4i$
~ The mixed term $2 \cdot 2 \cdot (-i) = -4i$ is negative, because the imaginary part of the number $2 - i$ is $-1$.
> $(2 - i)^2 = 4 - 4i + i^2 = 4 - 4i - 1 = 3 - 4i$.

? You multiply the numerator and the denominator of the fraction $\dfrac{3 + 4i}{1 - 2i}$ by $1 + 2i$. What is the consequence?
- The numerator becomes a real number.
~ The number $1 + 2i$ is the conjugate of the denominator, not of the numerator $3 + 4i$. It is the denominator that becomes real.
+ The denominator becomes the real number $5$, so you can separate the real and the imaginary part.
- The denominator becomes $1 - 4 = -3$.
~ You used $i^2 = 1$. The correct calculation is $(1 - 2i)(1 + 2i) = 1 - 4i^2 = 1 + 4 = 5$.
- The value of the fraction changes.
~ You multiply the numerator and the denominator by the same number, which is multiplying by $1$. The value stays the same, only the form changes.
> $(1 - 2i)(1 + 2i) = 1^2 + 2^2 = 5$. The product of a number and its conjugate is real, so $\dfrac{3 + 4i}{1 - 2i} = \dfrac{-5 + 10i}{5} = -1 + 2i$.

? A student calculates $(2 + 3i)(1 - i)$ in steps: (1) $2 - 2i + 3i - 3i^2$, (2) $2 + i - 3i^2$, (3) $2 + i - 3$, (4) $-1 + i$. In which step is the mistake?
- in step (1)
~ The step is correct: every term by every term gives $2$, $-2i$, $3i$ and $-3i^2$.
- in step (2)
~ The step is correct: $-2i + 3i = i$.
+ in step (3)
- in step (4)
~ Step (4) continues step (3) correctly, since $2 - 3 = -1$. The mistake was made earlier.
> Because $i^2 = -1$, we have $-3i^2 = +3$. The correct result is $2 + i + 3 = 5 + i$.

? From a mountain hut a hiker moves $6\,\text{km}$ west and $8\,\text{km}$ north, that is, by $z = -6 + 8i$. How far is the hiker from the hut as the crow flies?
- $14\,\text{km}$
~ You added the lengths of the two shorter sides, $6 + 8$. That is the distance along the detour; the straight line is the hypotenuse.
- $2\,\text{km}$
~ You added $-6 + 8$ without squaring. The absolute value is $\sqrt{a^2 + b^2}$.
- approximately $5.29\,\text{km}$
~ You calculated $(-6)^2 = -36$ and got $\sqrt{-36 + 64} = \sqrt{28}$. The square of a negative number is positive.
+ $10\,\text{km}$
> $|-6 + 8i| = \sqrt{(-6)^2 + 8^2} = \sqrt{36 + 64} = \sqrt{100} = 10$, so $10\,\text{km}$.

? Read the numbers $z_1$ and $z_2$ from the drawing. What is the imaginary part of the difference $z_1 - z_2$?
:::risba graf
opis: The complex plane with a grid. The point z₁ lies 2 units to the right of the origin and 3 units above it, the point z₂ lies 4 units to the right of the origin and 1 unit below it. Arrows lead from the origin to both points.
x: -1 .. 5 | 1 | Re
y: -2 .. 4 | 1 | Im
enako: da
puščica: 0; 0 -> 2; 3 | | | modra
puščica: 0; 0 -> 4; -1 | | | modra
točka: 2; 3 | z_1 | desno
točka: 4; -1 | z_2 | pod
:::
= 4 | 0
~ -4 | You calculated $z_2 - z_1$. In the difference $z_1 - z_2$ we subtract $z_2$ from $z_1$.
~ 2 | This is the imaginary part of the sum, $3 + (-1)$. For the difference you subtract: $3 - (-1) = 4$.
> From the drawing: $z_1 = 2 + 3i$, $z_2 = 4 - i$. The difference is $z_1 - z_2 = -2 + 4i$, so the imaginary part is $4$. Graphically: the arrow from $z_2$ to $z_1$ goes $2$ units to the left and $4$ units up.

? (no calculator) Write the reciprocal of the number $z = 1 - 2i$ in the form $a + bi$. What is $b$?
= 0.4
~ -0.4 | In the numerator you wrote $z$ instead of the conjugate $\bar{z} = 1 + 2i$.
~ 2 | You forgot to divide by $z \cdot \bar{z} = 1 + 4 = 5$.
~ -0.5 | You split the fraction term by term, $\dfrac{1}{1} + \dfrac{1}{-2}\,i$. You do not get the reciprocal in this way.
> $\dfrac{1}{1 - 2i} = \dfrac{1 + 2i}{(1 - 2i)(1 + 2i)} = \dfrac{1 + 2i}{5} = \dfrac{1}{5} + \dfrac{2}{5}\,i$, so $b = 0.4$.

? (no calculator) The quadratic equation $x^2 + px + q = 0$ with real coefficients $p$ and $q$ has the solution $x_1 = 2 + 5i$. What is $q$?
= 29 | 0
~ -21 | You calculated $(2 + 5i)(2 - 5i) = 4 - 25$, as if $i^2 = 1$. The correct calculation is $4 - 25i^2 = 4 + 25$.
~ -4 | This is the coefficient $p$ (the equation is $x^2 - 4x + 29 = 0$). The question asks for the constant term $q$.
> Because the coefficients are real, the other solution is the conjugate, $x_2 = 2 - 5i$. We have $(x - 2 - 5i)(x - 2 + 5i) = x^2 - 4x + 29$, so $q = (2 + 5i)(2 - 5i) = 2^2 + 5^2 = 29$.

:::simboli
i | imaginary unit | i^2 = -1 | |
z | complex number | z = a + bi | |
\bar{z} | complex conjugate | \bar{z} = a - bi | | mirror image of $z$ in the real axis
a | real part | a = \mathrm{Re}\,z | |
b | imaginary part | b = \mathrm{Im}\,z | | a real number, not $bi$
c | real part of the second number | | |
d | imaginary part of the second number | | |
z_1, z_2 | complex numbers (in Example 3 the movements) | | | when dividing, $z_2 \ne 0$
w | another complex number: in Example 2 the quotient, in the simulation the second factor | | |
n | exponent of the power $i^n$ | | | a natural number
k | quotient on dividing the exponent $n$ by $4$ | n = 4k + r | |
r | remainder on dividing the exponent $n$ by $4$ | | | $0$, $1$, $2$ or $3$
x | unknown of the quadratic equation | | |
x_1, x_2 | solutions of the quadratic equation | | | for real coefficients and non-real solutions $x_2 = \bar{x}_1$
p, q | real coefficients of the quadratic equation $x^2 + px + q = 0$ | | | $q = x_1 x_2$
D | discriminant of the quadratic equation | | | in the equation $x^2 - 4x + 13 = 0$ we have $D = -36$
:::

<<RACUN
vrednost: I^23 | -I
enako: 1/(2-I) | 2/5+I/5
vrednost: (-4)^2-4*1*13 | -36
enako: (x-2-3*I)*(x-2+3*I) | x^2-4*x+13
vrednost: (4+sqrt(-36))/2 | 2+3*I
enako: (2+3*I)^2 | -5+12*I
enako: (2+3*I)/(2-3*I) | -5/13+12*I/13
vrednost: abs(2+3*I) | sqrt(13)
vrednost: abs(-5/13+12*I/13) | 1
enako: (x-2*I)*(x+2*I) | x^2+4
enako: (3+2*I)+(1-4*I) | 4-2*I
enako: (3+2*I)-(1-4*I) | 2+6*I
enako: (3+2*I)+(-1+4*I) | 2+6*I
enako: 1/(3+4*I) | 3/25-4*I/25
enako: 1/I | -I
enako: (x-3)^2 | x^2-6*x+9
enako: (x-3)^2+4 | x^2-6*x+13
vrednost: (3+2*I)^2-6*(3+2*I)+13 | 0
vrednost: (3*I)^2 | -9
enako: (x-3-2*I)*(x-3+2*I) | x^2-6*x+13
enako: (2+3*I)-(4-I) | -2+4*I
enako: 1/(1-2*I) | 1/5+2*I/5
enako: (x-2-5*I)*(x-2+5*I) | x^2-4*x+29
>>
