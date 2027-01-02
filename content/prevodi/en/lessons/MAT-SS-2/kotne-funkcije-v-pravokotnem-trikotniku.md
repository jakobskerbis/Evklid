---
izvirnik: 08f661272801
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A sky-watching app on your phone shows that at five in the afternoon the Sun is $25^\circ$ above the horizon. You are $1.75\,\text{m}$ tall. How long is your shadow on a flat playing field? You, your shadow and the ray of sunlight passing the top of your head form a right-angled triangle. You know one of the two shorter sides and one acute angle. Pythagoras' theorem does not help here, because it contains no angles at all.

When you studied similarity, you learned that two triangles with two equal angles are similar. So all right-angled triangles with an acute angle of $25^\circ$ are similar and have equal ratios of corresponding sides. The ratio of two sides depends **only on the angle**. We call these ratios **trigonometric functions**: sine, cosine and tangent. As early as 1610, Galileo Galilei used the geometry of a right-angled triangle to estimate how high the mountains on the Moon are. Today trigonometric functions are used by astronomers, surveyors, builders and pilots. Before you read on, estimate: will your shadow be longer or shorter than you are? We calculate it in section 2.

## Razlaga

**1. Labels.** The right-angled triangle $ABC$ has its right angle at the vertex $C$, so $\gamma = 90^\circ$. The hypotenuse is $c$, and the two shorter sides (legs) are $a$ (opposite the angle $\alpha$) and $b$ (opposite the angle $\beta$). The acute angles are complementary: $\alpha + \beta = 90^\circ$.

With respect to the acute angle $\alpha$, the two shorter sides have special names:

- the **opposite side** of the angle $\alpha$ lies opposite the angle, that is $a$,
- the **adjacent side** of the angle $\alpha$ is the shorter side that is an arm of the angle (the other arm is the hypotenuse), that is $b$.

For the angle $\beta$ the roles are swapped: for it, $b$ is the opposite side and $a$ the adjacent side. The hypotenuse is never the opposite or adjacent side.

*Preizkus:* which side is adjacent to the angle $\beta$? (The side $a$, because it is an arm of the angle $\beta$.)

**2. Definitions.** For an acute angle $\alpha$ in a right-angled triangle we define:

$$\sin \alpha = \frac{\text{opposite side}}{\text{hypotenuse}} = \frac{a}{c}$$

$$\cos \alpha = \frac{\text{adjacent side}}{\text{hypotenuse}} = \frac{b}{c}$$

$$\tan \alpha = \frac{\text{opposite side}}{\text{adjacent side}} = \frac{a}{b}$$

For the angle $\beta$ we have $\sin \beta = \dfrac{b}{c}$, $\cos \beta = \dfrac{a}{c}$, $\tan \beta = \dfrac{b}{a}$. In some places the tangent is also written $\tan  \alpha$. The reciprocal of the tangent is the **cotangent**, $\cot \alpha = \dfrac{b}{a}$.

The shadow from the introduction: the ray of sunlight makes an angle of $25^\circ$ with the ground at the tip of the shadow. Your height is the opposite side of this angle, and the shadow $s$ is the adjacent side. So $\tan 25^\circ = \dfrac{1.75\,\text{m}}{s}$ and $s = \dfrac{1.75\,\text{m}}{\tan 25^\circ} \approx 3.75\,\text{m}$.

In the simulation below (“Trigonometric functions in a right-angled triangle”), set the angle $\alpha$ to $35^\circ$ and change the hypotenuse $c$. Observe: the sides grow and shrink, but the values $\sin \alpha$, $\cos \alpha$ and $\tan \alpha$ stay the same.

*Preizkus:* a triangle has $a = 3$, $b = 4$, $c = 5$. What is $\cos \alpha$? ($\dfrac{4}{5}$.)

**3. The values of sine and cosine are between $0$ and $1$.** The opposite and adjacent sides are always shorter than the hypotenuse, so for an acute angle $0 < \sin \alpha < 1$ and $0 < \cos \alpha < 1$. The tangent can be any positive number: at $45^\circ$ the two shorter sides are equal and $\tan 45^\circ = 1$, while for angles close to $90^\circ$ the tangent is very large. As the angle grows, sine and tangent increase and cosine decreases.

:::premisli
Can $\sin \alpha = 1.2$ for some acute angle? And what about $\tan \alpha = 1.2$? Explain using the sides of the triangle, and predict whether such an angle is smaller or larger than $45^\circ$.
---
Not the sine, because the opposite side would then be longer than the hypotenuse. The tangent can: the opposite side can be longer than the adjacent side. This happens for angles above $45^\circ$; for $\tan \alpha = 1.2$ we have $\alpha \approx 50.19^\circ$.
:::

**4. Relations between trigonometric functions of the same angle.** From the definitions and Pythagoras' theorem $a^2 + b^2 = c^2$ it follows that:

$$\sin^2 \alpha + \cos^2 \alpha = 1, \qquad \tan \alpha = \frac{\sin \alpha}{\cos \alpha}$$

Writing $\sin^2 \alpha$ means $(\sin \alpha)^2$. We get the first relation by dividing Pythagoras' theorem by $c^2$: $\left(\dfrac{a}{c}\right)^2 + \left(\dfrac{b}{c}\right)^2 = 1$. We get the second by dividing $\dfrac{a}{c}$ by $\dfrac{b}{c}$.

*Preizkus:* can $\sin \alpha$ and $\cos \alpha$ both be equal to $0.5$ at the same time? (No, because $0.25 + 0.25 = 0.5$ and not $1$.)

**5. Complementary angles.** The opposite side of the angle $\alpha$ is the adjacent side of the angle $\beta = 90^\circ - \alpha$. So

$$\sin \alpha = \cos (90^\circ - \alpha), \qquad \cos \alpha = \sin (90^\circ - \alpha)$$

For example, $\sin 30^\circ = \cos 60^\circ$.

:::premisli
Predict without a calculator: which is larger, $\sin 20^\circ$ or $\cos 70^\circ$? Explain your answer with a sketch of just one triangle, not with a formula.
---
They are equal. The angles $20^\circ$ and $70^\circ$ are the acute angles of the same right-angled triangle, since $20^\circ + 70^\circ = 90^\circ$. The side opposite the angle $20^\circ$ is adjacent to the angle $70^\circ$, and the hypotenuse is the same.
:::

**6. Special values.** For the angles $30^\circ$, $45^\circ$ and $60^\circ$ we know the exact values (the derivation is in the section “Step by step with numbers”):

| $\alpha$ | $30^\circ$ | $45^\circ$ | $60^\circ$ |
|---|---|---|---|
| $\sin \alpha$ | $\frac{1}{2}$ | $\frac{\sqrt{2}}{2}$ | $\frac{\sqrt{3}}{2}$ |
| $\cos \alpha$ | $\frac{\sqrt{3}}{2}$ | $\frac{\sqrt{2}}{2}$ | $\frac{1}{2}$ |
| $\tan \alpha$ | $\frac{\sqrt{3}}{3}$ | $1$ | $\sqrt{3}$ |

*Preizkus:* what is $\tan 30^\circ \cdot \tan 60^\circ$? ($\dfrac{\sqrt{3}}{3} \cdot \sqrt{3} = 1$.)

**7. Calculator.** For other angles we work out the values with a calculator, which must be set to **degrees** (DEG mode). If we know the value of a trigonometric function and are looking for the angle, we use the key $\sin^{-1}$, $\cos^{-1}$ or $\tan^{-1}$ (often with the SHIFT key). For example, from $\sin \alpha = 0.5$ we get $\alpha = 30^\circ$. We write angles in degrees and minutes: $1^\circ = 60'$, so $22.62^\circ \approx 22^\circ 37'$.

*Preizkus:* what is $40.5^\circ$ in degrees and minutes? ($40^\circ 30'$, because half a degree is $30'$.)

**8. Solving a right-angled triangle.** Besides the right angle, a triangle is determined if we know two sides, or one side and one acute angle. Procedure:

- sketch the triangle and label the given quantities,
- for the quantity you are looking for, choose the trigonometric function that connects the **given** quantity and the **unknown** quantity,
- rearrange for the unknown and calculate; you get the other acute angle from $\beta = 90^\circ - \alpha$, and the third side also from Pythagoras' theorem.

*Preizkus:* $c$ and $\alpha$ are given, and you are looking for $b$. Which function do you choose? (Cosine, because it connects the adjacent side and the hypotenuse.)

## Rešeni primeri

### Example 1 (easier)

A right-angled triangle has shorter sides $a = 5\,\text{cm}$ and $b = 12\,\text{cm}$. Calculate the hypotenuse, the values $\sin \alpha$, $\cos \alpha$ and $\tan \alpha$, and the angle $\alpha$ to the nearest hundredth of a degree.

**Podatki:** $a = 5\,\text{cm}$, $b = 12\,\text{cm}$, $\gamma = 90^\circ$; we round the angle to a hundredth of a degree
**Iščemo:** the hypotenuse $c$, $\sin \alpha$, $\cos \alpha$, $\tan \alpha$ and the angle $\alpha$

:::formula
$c^2 = a^2 + b^2$; $\;\sin \alpha = \dfrac{a}{c}$, $\;\cos \alpha = \dfrac{b}{c}$, $\;\tan \alpha = \dfrac{a}{b}$
:::

**Rešitev:**

1. Hypotenuse: $c = \sqrt{5^2 + 12^2}\,\text{cm} = \sqrt{169}\,\text{cm} = 13\,\text{cm}$.
2. $\sin \alpha = \dfrac{5}{13} \approx 0.3846$, $\;\cos \alpha = \dfrac{12}{13} \approx 0.9231$, $\;\tan \alpha = \dfrac{5}{12} \approx 0.4167$.
3. We calculate the angle from the tangent, because it contains the given quantities: $\alpha = \tan^{-1} \dfrac{5}{12} \approx 22.62^\circ$.
4. Check: $\sin^2 \alpha + \cos^2 \alpha = \dfrac{25}{169} + \dfrac{144}{169} = 1$. ✓
5. Answer: the hypotenuse measures $13\,\text{cm}$, $\sin \alpha = \dfrac{5}{13}$, $\cos \alpha = \dfrac{12}{13}$, $\tan \alpha = \dfrac{5}{12}$ and $\alpha \approx 22.62^\circ$ (about $22^\circ 37'$).

### Example 2 (medium)

In a right-angled triangle the hypotenuse is $c = 8\,\text{cm}$ and an acute angle is $\alpha = 35^\circ$. Calculate the two shorter sides, the other acute angle and the area. Round the lengths to a hundredth of a centimetre.

**Podatki:** $c = 8\,\text{cm}$, $\alpha = 35^\circ$, $\gamma = 90^\circ$; we round to hundredths
**Iščemo:** the shorter sides $a$ and $b$, the angle $\beta$ and the area $S$

:::formula
$a = c \cdot \sin \alpha$, $\;b = c \cdot \cos \alpha$, $\;\beta = 90^\circ - \alpha$, $\;S = \dfrac{a \cdot b}{2}$
:::

**Rešitev:**

1. The side $a$ is opposite the angle $\alpha$ and the hypotenuse is given, so we use the sine: $\sin \alpha = \dfrac{a}{c}$, so $a = c \sin \alpha = 8\,\text{cm} \cdot \sin 35^\circ \approx 8\,\text{cm} \cdot 0.5736 \approx 4.59\,\text{cm}$.
2. The side $b$ is adjacent, so we use the cosine: $b = c \cos \alpha = 8\,\text{cm} \cdot \cos 35^\circ \approx 8\,\text{cm} \cdot 0.8192 \approx 6.55\,\text{cm}$.
3. The other acute angle: $\beta = 90^\circ - 35^\circ = 55^\circ$.
4. Area (we calculate with the unrounded sides): $S = \dfrac{a \cdot b}{2} \approx \dfrac{4.5886 \cdot 6.5532}{2}\,\text{cm}^2 \approx 15.04\,\text{cm}^2$.
5. Check with Pythagoras' theorem: $4.5886^2 + 6.5532^2 \approx 21.06 + 42.94 = 64 = 8^2$. ✓
6. Answer: the two shorter sides measure about $4.59\,\text{cm}$ and $6.55\,\text{cm}$, the other acute angle is $55^\circ$, and the area is about $15.04\,\text{cm}^2$.

### Example 3 (harder)

From level ground we observe the top of a vertical tower at an angle of $30^\circ$ to the horizontal. When we move $20\,\text{m}$ closer to the tower along the level ground, we see the top at an angle of $45^\circ$. How high is the tower? Ignore the height of the eyes, and give the result exactly and to the nearest centimetre.

**Podatki:** first angle $\alpha_1 = 30^\circ$, second angle $\alpha_2 = 45^\circ$, a move of $20\,\text{m}$ towards the tower, the ground is level, we ignore the height of the eyes; result exactly and to the nearest centimetre
**Iščemo:** the height of the tower $h$

:::formula
$\tan \alpha = \dfrac{\text{opposite side}}{\text{adjacent side}}$; $\;\tan 45^\circ = 1$, $\;\tan 30^\circ = \dfrac{\sqrt{3}}{3} = \dfrac{1}{\sqrt{3}}$
:::

**Rešitev:**

1. Let $d$ be the distance from the nearer observation point to the foot of the tower. The farther observation point is $d + 20\,\text{m}$ from the foot. This gives two right-angled triangles with the common side $h$.
2. From the nearer point: $\tan 45^\circ = \dfrac{h}{d}$, so $h = d$.
3. From the farther point: $\tan 30^\circ = \dfrac{h}{d + 20}$, so $h = \dfrac{d + 20}{\sqrt{3}}$.
4. We substitute $d = h$ and multiply by $\sqrt{3}$: $\sqrt{3}\,h = h + 20$, so $h(\sqrt{3} - 1) = 20$ and $h = \dfrac{20}{\sqrt{3} - 1}\,\text{m}$.
5. We rationalise the denominator: $h = \dfrac{20(\sqrt{3} + 1)}{3 - 1}\,\text{m} = 10(\sqrt{3} + 1)\,\text{m} \approx 27.32\,\text{m}$.
6. Check: the farther observation point is $47.32\,\text{m}$ from the foot; $\;47.32 \cdot \tan 30^\circ \approx 47.32 \cdot 0.5774 \approx 27.32$. ✓
7. Answer: the tower is $10(\sqrt{3} + 1)\,\text{m}$ high, which is about $27.32\,\text{m}$.

### Example 4: your turn – a mountain on the Moon

A photo of the Moon shows the shadow of a lone mountain on the flat floor of a crater. The tip of the shadow is a horizontal distance of $15\,\text{km}$ from the point directly below the summit. The Sun there is $6^\circ$ above the horizon. How high is the mountain? Round the result to a hundredth of a kilometre.

**Podatki:** length of the shadow $s = 15\,\text{km}$, height of the Sun above the horizon $\alpha = 6^\circ$, the ground is flat; result to a hundredth of a kilometre
**Iščemo:** the height of the mountain $h$

:::formula
$\tan \alpha = \dfrac{h}{s}$, so $h = s \cdot \tan \alpha$
:::

**Rešitev:**

1. The ray of sunlight passes the summit and reaches the tip of the shadow. The height of the mountain, the shadow and the ray form a right-angled triangle with the right angle below the summit.
2. The angle $\alpha$ is at the tip of the shadow. The height $h$ lies opposite it and the shadow $s$ is the adjacent side, so we choose the tangent.
3. Calculate it yourself, then check:

:::premisli
What is $h = 15\,\text{km} \cdot \tan 6^\circ$?
---
$\tan 6^\circ \approx 0.1051$, so $h \approx 15\,\text{km} \cdot 0.1051 \approx 1.58\,\text{km}$. Because the Sun is low, the shadow is about ten times as long as the mountain is high.
:::

## Pogoste napake

- **Swapping the opposite and adjacent sides.** The name of a side depends on the angle you are looking at. For the angle $\alpha$, $a$ is the opposite side, but for the angle $\beta$ it is the adjacent side. Correct: first mark the angle in the sketch, then find the side that **lies opposite** the angle and the shorter side that is an **arm** of the angle.
- **Calculator in radians.** If you get $\sin 30^\circ \approx -0.988$, the calculator is set to radians (RAD). Set it to degrees (DEG) and check: $\sin 30^\circ = 0.5$.
- **$\sin^{-1}$ is not the reciprocal.** The key $\sin^{-1}$ turns a value into an **angle**, not into $\dfrac{1}{\sin \alpha}$. From $\sin \alpha = 0.5$ you get $\alpha = 30^\circ$, whereas $\dfrac{1}{\sin 30^\circ} = 2$.
- **Dividing instead of multiplying.** From $\sin \alpha = \dfrac{a}{c}$ it follows that $a = c \cdot \sin \alpha$, not $a = \dfrac{c}{\sin \alpha}$. Check that the result makes sense: the opposite or adjacent side must be shorter than the hypotenuse; with $c = 8\,\text{cm}$ and $\alpha = 35^\circ$ the wrong formula would give $13.95\,\text{cm}$.
- **Using the definitions in a triangle that is not right-angled.** The ratios $\dfrac{a}{c}$ and $\dfrac{b}{c}$ hold only in a right-angled triangle, where $c$ is the hypotenuse. In other triangles, first find or draw a height that divides the shape into right-angled triangles.

## Povzetek

- **Right-angled triangle**: $\gamma = 90^\circ$, hypotenuse $c$, shorter sides $a$ and $b$, $\alpha + \beta = 90^\circ$.

$$\sin \alpha = \frac{a}{c} = \frac{\text{opposite}}{\text{hypotenuse}}$$

$$\cos \alpha = \frac{b}{c} = \frac{\text{adjacent}}{\text{hypotenuse}}$$

$$\tan \alpha = \frac{a}{b} = \frac{\text{opposite}}{\text{adjacent}}$$

**Relations:**

$$\sin^2 \alpha + \cos^2 \alpha = 1$$

$$\tan \alpha = \frac{\sin \alpha}{\cos \alpha}$$

$$\sin \alpha = \cos (90^\circ - \alpha)$$

**Special values:**

$$\sin 30^\circ = \cos 60^\circ = \frac{1}{2}$$

$$\sin 45^\circ = \cos 45^\circ = \frac{\sqrt{2}}{2}$$

$$\tan 45^\circ = 1, \quad \tan 60^\circ = \sqrt{3}$$

- For an acute angle, $0 < \sin \alpha < 1$, $0 < \cos \alpha < 1$ and $\tan \alpha > 0$.

**From a side and an angle:**

$$a = c \sin \alpha, \quad b = c \cos \alpha$$

$$a = b \tan \alpha$$

- You get the angle from the ratio with $\sin^{-1}$, $\cos^{-1}$ or $\tan^{-1}$ (calculator in degrees).

## Ponovitev

**Formule**
- $\sin \alpha = \dfrac{a}{c}$, $\;\cos \alpha = \dfrac{b}{c}$, $\;\tan \alpha = \dfrac{a}{b}$ (learn by heart)
- $\sin^2 \alpha + \cos^2 \alpha = 1$ (learn by heart)
- $\tan \alpha = \dfrac{\sin \alpha}{\cos \alpha}$, $\;\sin \alpha = \cos (90^\circ - \alpha)$ (learn by heart)
- $\sin 30^\circ = \dfrac{1}{2}$, $\sin 45^\circ = \dfrac{\sqrt{2}}{2}$, $\tan 60^\circ = \sqrt{3}$ (learn by heart)

**Postopek**
1. Draw a sketch and mark the right angle and the angle you are looking at.
2. Identify the opposite and adjacent sides for this angle.
3. Choose the function that connects the known and the unknown quantity.
4. Rearrange for the unknown, e.g. $a = c \sin \alpha$, and calculate.
5. You get the angle with $\sin^{-1}$, $\cos^{-1}$ or $\tan^{-1}$.
6. Check that the result makes sense: the other two sides are shorter than the hypotenuse.

**Pazi na**
- Name the shorter sides according to the angle you are looking at: the opposite side lies opposite the angle, the adjacent side is its arm.
- The calculator should be in degrees (DEG), not in radians.
- From $\sin \alpha = \dfrac{a}{c}$ it follows that $a = c \sin \alpha$; do not divide by $\sin \alpha$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

For an acute angle $\alpha$, $\tan \alpha = 2$. Without a calculator, work out the exact values of $\sin \alpha$ and $\cos \alpha$. Write the results with a rationalised denominator.

**Rešitev:**

1. We draw a right-angled triangle with an angle $\alpha$ for which $\tan \alpha = \dfrac{a}{b} = 2$: we take the shorter sides $a = 2$ and $b = 1$ (the ratios depend only on the angle, not on the size of the triangle).
2. Hypotenuse: $c = \sqrt{2^2 + 1^2} = \sqrt{5}$.
3. $\sin \alpha = \dfrac{a}{c} = \dfrac{2}{\sqrt{5}} = \dfrac{2\sqrt{5}}{5}$ and $\cos \alpha = \dfrac{b}{c} = \dfrac{1}{\sqrt{5}} = \dfrac{\sqrt{5}}{5}$.
4. We check: $\sin^2 \alpha + \cos^2 \alpha = \dfrac{4}{5} + \dfrac{1}{5} = 1$. ✓
5. Answer: $\sin \alpha = \dfrac{2\sqrt{5}}{5}$ and $\cos \alpha = \dfrac{\sqrt{5}}{5}$.

**Točkovanje:** 1 mark for a triangle with its shorter sides in the ratio $2 : 1$ and hypotenuse $\sqrt{5}$ (or for the relation $1 + \tan^2 \alpha = \dfrac{1}{\cos^2 \alpha}$ with $\tan \alpha = 2$ substituted), 1 mark for $\cos \alpha = \dfrac{\sqrt{5}}{5}$, 1 mark for $\sin \alpha = \dfrac{2\sqrt{5}}{5}$.

### Question 2: shorter structured question, 7 marks, Paper 2 (with a calculator)

The diagonals of the rhombus $ABCD$ measure $e = |AC| = 10\,\text{cm}$ and $f = |BD| = 6\,\text{cm}$. The diagonals intersect at the point $M$.

a) Calculate the side length of the rhombus. Round the result to a hundredth of a centimetre. (2 marks)
b) Calculate the interior angles of the rhombus at the vertices $A$ and $B$. Round the results to a hundredth of a degree. (3 marks)
c) Use a trigonometric function to calculate the height of the rhombus $v$. Round the result to a hundredth of a centimetre. (2 marks)

**Rešitev:**

1. a) The diagonals of a rhombus bisect each other and are perpendicular, so the triangle $AMB$ is right-angled, with the right angle at $M$ and with shorter sides $|AM| = 5\,\text{cm}$ and $|BM| = 3\,\text{cm}$.
2. a) The side is the hypotenuse of this triangle: $|AB| = \sqrt{5^2 + 3^2}\,\text{cm} = \sqrt{34}\,\text{cm} \approx 5.8310\,\text{cm} \approx 5.83\,\text{cm}$.
3. b) The diagonal $AC$ bisects the angle at the vertex $A$. In the triangle $AMB$, $|BM|$ is the opposite side and $|AM|$ the adjacent side of the angle $\angle MAB$, so $\tan \angle MAB = \dfrac{3}{5}$ and $\angle MAB \approx 30.9638^\circ$.
4. b) The angle at the vertex $A$: $\angle DAB = 2 \cdot \angle MAB \approx 61.9275^\circ \approx 61.93^\circ$.
5. b) Neighbouring angles of a rhombus are supplementary: $\angle ABC = 180^\circ - \angle DAB \approx 118.0725^\circ \approx 118.07^\circ$.
6. c) The height from the vertex $D$ to the side $AB$, the side $AD$ and part of the side $AB$ form a right-angled triangle with hypotenuse $|AD| = \sqrt{34}\,\text{cm}$. The height $v$ lies opposite the angle $\angle DAB$, so $v = |AD| \cdot \sin \angle DAB = \sqrt{34}\,\text{cm} \cdot \sin 61.9275^\circ \approx 5.14496\,\text{cm} \approx 5.14\,\text{cm}$.
7. c) We check with the area: the area of the rhombus is $\dfrac{e \cdot f}{2} = \dfrac{10 \cdot 6}{2} = 30\,\text{cm}^2$, and it is also $|AB| \cdot v$, so $v = \dfrac{30}{\sqrt{34}}\,\text{cm} \approx 5.14\,\text{cm}$. ✓
8. Answer: a) the side measures about $5.83\,\text{cm}$; b) the angle at $A$ measures about $61.93^\circ$, the angle at $B$ about $118.07^\circ$; c) the height of the rhombus measures about $5.14\,\text{cm}$.

**Točkovanje:** a) 1 mark for the right-angled triangle with shorter sides $5\,\text{cm}$ and $3\,\text{cm}$ (half of each diagonal), 1 mark for $|AB| \approx 5.83\,\text{cm}$; b) 1 mark for $\tan \angle MAB = \dfrac{3}{5}$ (or an equivalent relation with sine or cosine), 1 mark for the angle at $A$, $\angle DAB \approx 61.93^\circ$, and 1 mark for the angle at $B$, $\angle ABC \approx 118.07^\circ$; c) 1 mark for the relation $v = |AD| \cdot \sin \angle DAB$, 1 mark for $v \approx 5.14\,\text{cm}$ (the exact value $5.14496\,\text{cm}$ is close to the rounding boundary: anyone who calculates with the rounded angle $61.93^\circ$ and the unrounded side gets $5.15\,\text{cm}$, which is also accepted).

### Oral question 1

:::premisli
Define the sine, cosine and tangent of an acute angle in a right-angled triangle, and explain why their values depend only on the angle.
---
The sine of an acute angle is the ratio of the opposite side to the hypotenuse, and the cosine is the ratio of the adjacent side to the hypotenuse. The tangent is the ratio of the opposite side to the adjacent side. All right-angled triangles with the same acute angle have two equal angles, so they are similar by the AA theorem. In similar triangles the ratios of corresponding sides are equal, so the value of each trigonometric function depends only on the angle, not on the size of the triangle.
:::

### Oral question 2

:::premisli
Derive the values of sine, cosine and tangent for the angles $30^\circ$ and $60^\circ$.
---
We take an equilateral triangle with side $2$, in which all the angles are $60^\circ$, and draw the height to the base. The height divides it into two right-angled triangles with angles $30^\circ$, $60^\circ$ and $90^\circ$, with hypotenuse $2$ and shortest side $1$. By Pythagoras' theorem the height measures $\sqrt{4 - 1} = \sqrt{3}$. The shortest side lies opposite the angle $30^\circ$, so $\sin 30^\circ = \frac{1}{2}$, $\cos 30^\circ = \frac{\sqrt{3}}{2}$ and $\tan 30^\circ = \frac{1}{\sqrt{3}} = \frac{\sqrt{3}}{3}$. For the angle $60^\circ$ the two shorter sides swap roles, so $\sin 60^\circ = \frac{\sqrt{3}}{2}$, $\cos 60^\circ = \frac{1}{2}$ and $\tan 60^\circ = \sqrt{3}$.
:::

### Oral question 3

:::premisli
Derive the relations $\sin^2 \alpha + \cos^2 \alpha = 1$ and $\tan \alpha = \frac{\sin \alpha}{\cos \alpha}$ for an acute angle of a right-angled triangle.
---
In a right-angled triangle with shorter sides $a$ and $b$ and hypotenuse $c$, we have $\sin \alpha = \frac{a}{c}$, $\cos \alpha = \frac{b}{c}$ and $\tan \alpha = \frac{a}{b}$. We divide Pythagoras' theorem $a^2 + b^2 = c^2$ by $c^2$ and get $\left(\frac{a}{c}\right)^2 + \left(\frac{b}{c}\right)^2 = 1$, that is $\sin^2 \alpha + \cos^2 \alpha = 1$. The quotient $\frac{\sin \alpha}{\cos \alpha} = \frac{a/c}{b/c}$ simplifies to $\frac{a}{b}$, which is $\tan \alpha$.
:::

## Drugače: Na sliki

Draw a right-angled triangle whose hypotenuse measures exactly $1$ (for example $1\,\text{dm}$). The acute angle $\alpha$ should be at the bottom left vertex, with the adjacent side horizontal and the opposite side vertical. Because $c = 1$, we have $\sin \alpha = \dfrac{a}{1} = a$ and $\cos \alpha = b$. So the sine is simply the **height** of the triangle, and the cosine is its **length** along the ground.

Now imagine turning the hypotenuse around the left vertex like the hand of a clock. As the angle $\alpha$ grows, the height (sine) increases and the length along the ground (cosine) decreases. At $45^\circ$ they are equal, and at an angle close to $90^\circ$ the triangle is almost a vertical line: the sine is almost $1$ and the cosine almost $0$. Think of the tangent as the steepness of the hypotenuse: how much it rises when it moves $1$ in the horizontal direction. In the interactive simulation below, change the angle and watch how the side lengths and the values of the trigonometric functions change together.

## Drugače: Korak za korakom s številkami

**Where the values for $45^\circ$ come from.**

1. Take a square with side $1$ and draw a diagonal. This gives an isosceles right-angled triangle with two angles of $45^\circ$.
2. The two shorter sides measure $1$, and by Pythagoras' theorem the hypotenuse measures $\sqrt{1 + 1} = \sqrt{2}$.
3. $\sin 45^\circ = \dfrac{1}{\sqrt{2}} = \dfrac{\sqrt{2}}{2} \approx 0.7071$, the same for $\cos 45^\circ$, $\tan 45^\circ = \dfrac{1}{1} = 1$.

**Where the values for $30^\circ$ and $60^\circ$ come from.**

1. Take an equilateral triangle with side $2$. All its angles measure $60^\circ$.
2. Draw the height to the base. It divides the triangle into two right-angled triangles with angles $30^\circ$, $60^\circ$ and $90^\circ$.
3. In each of them the hypotenuse is $2$, the shortest side (half of the base) is $1$, and the height is $\sqrt{4 - 1} = \sqrt{3}$.
4. The shortest side lies opposite the angle $30^\circ$: $\sin 30^\circ = \dfrac{1}{2}$, $\cos 30^\circ = \dfrac{\sqrt{3}}{2} \approx 0.8660$, $\tan 30^\circ = \dfrac{1}{\sqrt{3}} = \dfrac{\sqrt{3}}{3} \approx 0.5774$.
5. For the angle $60^\circ$ the two shorter sides swap roles: $\sin 60^\circ = \dfrac{\sqrt{3}}{2}$, $\cos 60^\circ = \dfrac{1}{2}$, $\tan 60^\circ = \sqrt{3} \approx 1.7321$.

## Drugače: Bolj natančno

**Why trigonometric functions are functions of the angle at all.** Let the right-angled triangles $ABC$ and $A'B'C'$ have the same acute angle $\alpha$. Because they also share the right angle, they are similar by the AA theorem, so $\dfrac{a'}{a} = \dfrac{c'}{c} = k$. It follows that $\dfrac{a'}{c'} = \dfrac{k a}{k c} = \dfrac{a}{c}$. So the ratio does not depend on the size of the triangle but only on the angle, and it assigns exactly one number to each acute angle. Without similarity the definition would make no sense.

**From one value to all the others.** If we know one trigonometric function of an acute angle, we can calculate the others without working out the angle. From $\sin \alpha = \dfrac{3}{5}$ it follows that $\cos \alpha = \sqrt{1 - \dfrac{9}{25}} = \dfrac{4}{5}$ (the positive root, because the angle is acute) and $\tan \alpha = \dfrac{3/5}{4/5} = \dfrac{3}{4}$. The relations also give $1 + \tan^2 \alpha = \dfrac{1}{\cos^2 \alpha}$: we divide the first relation by $\cos^2 \alpha$.

**Monotonicity.** With a constant hypotenuse, as the angle $\alpha$ grows, the opposite side increases and the adjacent side decreases. So on the interval $(0^\circ, 90^\circ)$ sine and tangent are increasing, while cosine is decreasing. That is why the value of a trigonometric function determines the acute angle uniquely.

## Preveri se

? Which set of three values ($\sin$, $\cos$, $\tan$ in this order) belongs to the angle $60^\circ$?
- $\dfrac{1}{2}$, $\dfrac{\sqrt{3}}{2}$, $\dfrac{\sqrt{3}}{3}$
~ These are the values for $30^\circ$. At $60^\circ$ the opposite side is longer than the adjacent side, so the sine is greater than the cosine.
+ $\dfrac{\sqrt{3}}{2}$, $\dfrac{1}{2}$, $\sqrt{3}$
- $\dfrac{\sqrt{3}}{2}$, $\dfrac{1}{2}$, $\dfrac{\sqrt{3}}{3}$
~ The sine and cosine are correct, but the tangent is upside down. We have $\tan 60^\circ = \dfrac{\sin 60^\circ}{\cos 60^\circ}$, not the other way round.
- $\dfrac{\sqrt{2}}{2}$, $\dfrac{\sqrt{2}}{2}$, $1$
~ These are the values for $45^\circ$, where the two shorter sides are equal.
> At $60^\circ$ we have $\sin 60^\circ = \dfrac{\sqrt{3}}{2}$, $\cos 60^\circ = \dfrac{1}{2}$ and $\tan 60^\circ = \sqrt{3}$.

? Estimate $\sin 40^\circ$ without a calculator.
- less than $0.5$
~ We have $\sin 30^\circ = 0.5$, and the sine increases as an acute angle grows, so $\sin 40^\circ$ is greater.
+ between $0.5$ and $0.71$
- between $0.71$ and $0.87$
~ This interval belongs to angles between $45^\circ$ and $60^\circ$. The angle $40^\circ$ is smaller than $45^\circ$.
- more than $1$
~ The sine of an acute angle is always less than $1$, because the opposite side is shorter than the hypotenuse.
> The sine of an acute angle increases: $\sin 30^\circ = 0.5$ and $\sin 45^\circ \approx 0.71$, and $\sin 40^\circ$ is in between. The calculator gives $\sin 40^\circ \approx 0.643$.

? Why does $\sin 25^\circ$ have the same value in every right-angled triangle with an angle of $25^\circ$, regardless of the size of the triangle?
- Because all right-angled triangles have a hypotenuse of the same length.
~ The hypotenuse can be any length. Both sides change, but their ratio does not.
+ Because all such triangles are similar (the AA theorem), so they have equal ratios of corresponding sides.
- Because by Pythagoras' theorem $a^2 + b^2 = c^2$.
~ Pythagoras' theorem holds in every right-angled triangle, but it says nothing about the angles.
- Because the sine is always less than $1$.
~ This is true, but it does not explain why the value is always the same for the same angle.
> The triangles share the right angle and the angle $25^\circ$, so they are similar. All the sides are multiplied by the same $k$, and the ratio $\dfrac{a}{c}$ stays the same.

? A vertical stick $1.5\,\text{m}$ high casts a shadow $2.6\,\text{m}$ long on level ground. How high above the horizon is the Sun?
- about $60^\circ$
~ You swapped the two sides. The stick is the opposite side of the angle at the tip of the shadow and the shadow is the adjacent side, so $\tan \alpha = \dfrac{1.5}{2.6}$.
+ about $30^\circ$
- about $0.52^\circ$
~ The calculator was set to radians (RAD). In degrees (DEG) you get about $30^\circ$.
- about $1.73^\circ$
~ The key $\tan^{-1}$ does not mean $\dfrac{1}{\tan}$. The reciprocal of the ratio, $\dfrac{2.6}{1.5} \approx 1.73$, is not an angle.
> $\tan \alpha = \dfrac{1.5\,\text{m}}{2.6\,\text{m}} \approx 0.577$, so $\alpha = \tan^{-1} 0.577 \approx 30^\circ$ (more precisely $29.98^\circ$).

? A ladder $5\,\text{m}$ long leans against a wall and makes an angle of $70^\circ$ with the ground. How high does it reach? Round the result to a hundredth of a metre.
= 4.70 m | 0.01
~ 1.71 | This is $5\,\text{m} \cdot \cos 70^\circ$, the distance of the foot from the wall. The height is the opposite side of the angle at the ground, so use the sine.
~ 5.32 | You divided, $\dfrac{5\,\text{m}}{\sin 70^\circ}$. From $\sin 70^\circ = \dfrac{h}{5\,\text{m}}$ it follows that $h = 5\,\text{m} \cdot \sin 70^\circ$. The height cannot be greater than the ladder.
~ 13.74 | This is $5\,\text{m} \cdot \tan 70^\circ$. The tangent connects the two shorter sides, but the ladder is the hypotenuse.
> The ladder is the hypotenuse, and the height is the opposite side of the angle at the ground: $h = 5\,\text{m} \cdot \sin 70^\circ \approx 4.70\,\text{m}$.

? (no calculator) The side opposite the angle $\alpha = 30^\circ$ in a right-angled triangle measures $7\,\text{cm}$. What is the hypotenuse?
= 14 cm | 0
~ 3.5 | This is $7\,\text{cm} \cdot \sin 30^\circ$. From $\sin 30^\circ = \dfrac{a}{c}$ it follows that $c = \dfrac{a}{\sin 30^\circ}$; you must divide. The hypotenuse is the longest side, so it cannot be shorter than another side.
> $\sin 30^\circ = \dfrac{a}{c} = \dfrac{1}{2}$, so $c = 2a = 2 \cdot 7\,\text{cm} = 14\,\text{cm}$.

:::simboli
\alpha | an acute angle of the right-angled triangle (in Example 4 the height of the Sun above the horizon) | | °
\beta | the other acute angle | \beta = 90^\circ - \alpha | °
\gamma | the right angle | \gamma = 90^\circ | °
a | the side opposite the angle $\alpha$ | a = c \cdot \sin \alpha | cm
b | the side adjacent to the angle $\alpha$ | b = c \cdot \cos \alpha | cm
c | the hypotenuse | c^2 = a^2 + b^2 | cm
S | area of the triangle | S = \frac{a \cdot b}{2} | cm^2
h | height (of the tower in Example 3, of the mountain in Example 4) | h = s \cdot \tan \alpha | m | in km in Example 4
s | length of the shadow | | m | in km in Example 4
e, f | diagonals of the rhombus (Matura question 2) | | cm
v | height of the rhombus (Matura question 2) | | cm
:::

<<RACUN
vrednost: sqrt(2^2+1^2) | sqrt(5)
vrednost: sin(atan(2)) | 2*sqrt(5)/5
vrednost: cos(atan(2)) | sqrt(5)/5
vrednost: sqrt(5^2+3^2) | 5.83
vrednost: atan(3/5)*180/pi | 30.9638
vrednost: 2*atan(3/5)*180/pi | 61.93
vrednost: 180-2*atan(3/5)*180/pi | 118.07
vrednost: sqrt(34)*sin(2*atan(3/5)) | 5.14
vrednost: 10*6/2 | 30
vrednost: 30/sqrt(34) | 5.14
>>
