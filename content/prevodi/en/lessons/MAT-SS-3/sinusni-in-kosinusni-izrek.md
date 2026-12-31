---
izvirnik: 0edc607477af
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nika is playing golf. It is $150\,\mathrm{m}$ from the place of the shot to the flag. She hits hard and the ball flies $120\,\mathrm{m}$, but a crosswind carries it away: the direction of flight differs from the direction towards the flag by $20^\circ$. The ball comes to rest in the grass. How far is it from the flag now? This decides which club Nika takes for the next shot.

The place of the shot, the ball and the flag form a triangle. Nika knows two sides and the angle between them. There is no right angle in this triangle, so Pythagoras' theorem does not help.

For such triangles we have two theorems: the **sine rule** and the **cosine rule**. With them you calculate all the other sides and angles from three suitable pieces of data. We call this **solving a triangle**. This is how surveyors measured the heights of mountains, and how judges at a regatta determine the position of a sailing boat. We find Nika's distance in Example 1.

## Razlaga

**Picture and notation.** Draw any triangle with vertices $A$, $B$ and $C$. The angle at $A$ is $\alpha$, at $B$ it is $\beta$, at $C$ it is $\gamma$. The side opposite the vertex $A$ is $a$, opposite $B$ it is $b$, opposite $C$ it is $c$.

So each side has “its own” angle: the one on the other side of the triangle. A side together with the angle opposite it, for example $a$ and $\alpha$, is called a **pair**. Both theorems rest on pairs.

**The height divides the triangle.** From the vertex $C$ drop the height $v_c$ perpendicular to the side $c$. The triangle splits into two right-angled triangles. In both of them the height is the side opposite the angle that lies on the side $c$. In the left one the hypotenuse is $b$, so $v_c = b\sin\alpha$. In the right one the hypotenuse is $a$, so $v_c = a\sin\beta$.

The same height is written in two ways: $b\sin\alpha = a\sin\beta$. When you divide both sides by $\sin\alpha\sin\beta$, you get $\dfrac{a}{\sin\alpha} = \dfrac{b}{\sin\beta}$. With the height from another vertex you show the same for the pair $c$ and $\gamma$. If one of the angles is obtuse, the height falls outside the triangle, but the conclusion stays the same, because $\sin(180^\circ - \alpha) = \sin\alpha$.

This is the **sine rule**:

$$\frac{a}{\sin\alpha} = \frac{b}{\sin\beta} = \frac{c}{\sin\gamma} = 2R$$

The ratio of a side to the sine of the opposite angle is the same number throughout the triangle. This number is equal to the diameter $2R$ of the **circumscribed circle** of the triangle (the circle through all three vertices). Because two angles of a triangle together are less than $180^\circ$, the larger angle also has the larger sine. So the longer side lies opposite the larger angle.

**When there is no pair.** Nika knows $a$, $b$ and the angle $\gamma$ between them. No known side has a known opposite angle, so the sine rule has nowhere to start. Here the **cosine rule** helps:

$$c^2 = a^2 + b^2 - 2ab\cos\gamma$$

Imagine a pair of compasses with legs of lengths $a$ and $b$. The angle $\gamma$ is how wide the compasses are open, and $c$ is the distance between the tips. For a right angle $c^2 = a^2 + b^2$, which is Pythagoras' theorem. The term $-2ab\cos\gamma$ is the correction when the angle is not a right angle.

:::premisli
Predict before you calculate: the legs are $a = 3$ and $b = 4$. For $\gamma = 90^\circ$ we have $c = 5$. For $\gamma = 120^\circ$, will the side $c$ be longer or shorter than $5$? Why?
---
Longer. Because $\cos 120^\circ = -0.5$, the correction is $-2 \cdot 3 \cdot 4 \cdot (-0.5) = +12$. So $c^2 = 25 + 12 = 37$ and $c \approx 6.1$. The wider the compasses are open, the further apart the tips are.
:::

How the sign of the cosine changes the correction:

| angle $\gamma$ | $\cos\gamma$ | comparison |
|---|---|---|
| acute | positive | $c^2 < a^2 + b^2$ |
| right | $0$ | $c^2 = a^2 + b^2$ |
| obtuse | negative | $c^2 > a^2 + b^2$ |

The rule holds for every side; you just change the letters: $a^2 = b^2 + c^2 - 2bc\cos\alpha$. If you know all three sides, you rearrange it for the angle: $\cos\gamma = \dfrac{a^2 + b^2 - c^2}{2ab}$.

**Which rule to choose.** Decide by what you know:

- three sides → cosine rule (the angle from $\cos$);
- two sides and the angle between them → cosine rule (first the third side);
- a side and two angles → sine rule (the third angle from $180^\circ$);
- two sides and the angle opposite one of them → sine rule (there may be two solutions).

**The sine trap.** When you look for an angle with the sine rule, you get its sine. From the lesson on trigonometric equations you know that $\sin x = 0.9$ has two solutions between $0^\circ$ and $180^\circ$: $x \approx 64.2^\circ$ and $x \approx 115.8^\circ$. The calculator shows only the first. A triangle may exist with both angles, with only one or with neither. So check for each candidate whether its sum with the known angle is less than $180^\circ$.

A safe shortcut: an obtuse angle can lie only opposite the longest side. The angle opposite a shorter side is certainly acute, so you can calculate it with the sine without worry.

:::premisli
Why does the cosine rule not have this trap when you use it to find an angle?
---
Between $0^\circ$ and $180^\circ$ every angle has a different cosine. Obtuse angles have a negative cosine, acute ones a positive cosine. So from $\cos\gamma$ you get exactly one angle.
:::

In the simulation below, “Sine and cosine rule”, drag the vertex $C$ until the angle $\gamma$ becomes a right angle. Watch how the term with the cosine disappears and Pythagoras' theorem remains. Then make $\gamma$ obtuse and look whether $c^2$ is greater or less than $a^2 + b^2$. All the time also check that all three ratios of the sine rule are equal.

## Rešeni primeri

### Example 1: Nika's ball

It is $150\,\mathrm{m}$ from the place of the shot to the flag. The ball flies $120\,\mathrm{m}$, but the direction of flight is off the direction towards the flag by $20^\circ$. How far is the ball from the flag?

**Podatki:** $b = 150\,\mathrm{m}$ (to the flag), $a = 120\,\mathrm{m}$ (flight of the ball), $\gamma = 20^\circ$ (angle between the directions)
**Iščemo:** the distance $c$ between the ball and the flag

:::formula
$c^2 = a^2 + b^2 - 2ab\cos\gamma$
:::

**Rešitev:**

1. Two sides and the angle between them are known, so we choose the cosine rule.
2. Squares: $a^2 = 14400\,\mathrm{m^2}$, $b^2 = 22500\,\mathrm{m^2}$. Also $2ab = 36000\,\mathrm{m^2}$.
3. Because $\cos 20^\circ \approx 0.9397$, the correction is $2ab\cos\gamma \approx 33829\,\mathrm{m^2}$.
4. $c^2 \approx 14400 + 22500 - 33829 = 3071$, so $c^2 \approx 3071\,\mathrm{m^2}$.
5. We take the square root: $c \approx 55.4\,\mathrm{m}$.
6. Answer: the ball is approximately $55\,\mathrm{m}$ from the flag. Without the deviation only $30\,\mathrm{m}$ would remain.

### Example 2: A sailing boat between buoys

The judges at a regatta stand at the buoys $A$ and $B$, which are $400\,\mathrm{m}$ apart. The judge at $A$ sees the sailing boat $C$ at an angle of $52^\circ$ to the line segment $AB$, the judge at $B$ at an angle of $71^\circ$. How far is the sailing boat from each buoy?

**Podatki:** $c = 400\,\mathrm{m}$, $\alpha = 52^\circ$, $\beta = 71^\circ$
**Iščemo:** the distances $b = AC$ and $a = BC$

:::formula
$\gamma = 180^\circ - \alpha - \beta$, then $\dfrac{a}{\sin\alpha} = \dfrac{b}{\sin\beta} = \dfrac{c}{\sin\gamma}$
:::

**Rešitev:**

1. Third angle: $\gamma = 180^\circ - 52^\circ - 71^\circ = 57^\circ$. Now we have a complete pair $c$ and $\gamma$.
2. Common ratio: $\dfrac{c}{\sin\gamma} = \dfrac{400\,\mathrm{m}}{\sin 57^\circ} \approx 476.9\,\mathrm{m}$.
3. The side $b$ lies opposite $\beta$, so $b = \dfrac{c}{\sin\gamma} \cdot \sin\beta \approx 451.0\,\mathrm{m}$ (with the unrounded ratio).
4. The side $a$ lies opposite $\alpha$: $a \approx 476.9\,\mathrm{m} \cdot \sin 52^\circ \approx 375.8\,\mathrm{m}$.
5. Check: the largest angle $\beta$ has the longest side $b$ opposite it. It agrees.
6. Answer: the sailing boat is approximately $451\,\mathrm{m}$ from the buoy $A$ and $376\,\mathrm{m}$ from the buoy $B$.

### Example 3: The shooting angle (two steps)

A footballer $P$ stands just outside the penalty area. It is $18\,\mathrm{m}$ to the near post $L$ and $20\,\mathrm{m}$ to the far post $D$. The goal is $7.32\,\mathrm{m}$ wide. At what angle $\varphi$ does he see the goal? What are the angles $\delta$ and $\lambda$ of the triangle at the posts $D$ and $L$?

**Podatki:** $d = PL = 18\,\mathrm{m}$ (opposite $D$), $l = PD = 20\,\mathrm{m}$ (opposite $L$), $p = LD = 7.32\,\mathrm{m}$ (opposite $P$)
**Iščemo:** the angles $\varphi$, $\delta$ and $\lambda$

:::formula
$\cos\varphi = \dfrac{l^2 + d^2 - p^2}{2ld}$
then $\sin\delta = \dfrac{d\sin\varphi}{p}$ and $\lambda = 180^\circ - \varphi - \delta$
:::

**Rešitev:**

1. Three sides are known, so we find the angle $\varphi$ with the cosine rule.
2. $l^2 = 400\,\mathrm{m^2}$; $d^2 = 324\,\mathrm{m^2}$; $p^2 \approx 53.58\,\mathrm{m^2}$; $2ld = 720\,\mathrm{m^2}$.
3. $\cos\varphi \approx \dfrac{400 + 324 - 53.58}{720} \approx 0.9311$, so $\varphi \approx 21.4^\circ$.
4. We choose the second angle with care. The angle $\delta$ lies opposite $d = 18\,\mathrm{m}$, which is not the longest side, so $\delta$ is certainly acute.
5. From the sine rule (with the unrounded $\varphi$): $\sin\delta = \dfrac{18\,\mathrm{m} \cdot \sin\varphi}{7.32\,\mathrm{m}} \approx 0.8967$, so $\delta \approx 63.7^\circ$.
6. Third angle: $\lambda \approx 180^\circ - 21.4^\circ - 63.7^\circ = 94.9^\circ$. It is obtuse and lies opposite the longest side $l$, as it must.
7. Answer: the shooting angle is approximately $21.4^\circ$, and the angles at the posts are approximately $63.7^\circ$ (at $D$) and $94.9^\circ$ (at $L$).

If you calculated the angle $\lambda$ with the sine, the calculator would return $85.1^\circ$. The equation for the sine has two solutions and the calculator returns the wrong one: the correct angle is $180^\circ - 85.1^\circ = 94.9^\circ$.

### Example 4: your turn

An orienteering course has the start $S$ and the checkpoints $K_1$ and $K_2$. We have $SK_1 = 2.4\,\mathrm{km}$, $K_1K_2 = 3.1\,\mathrm{km}$ and $K_2S = 3.5\,\mathrm{km}$. What is the largest angle of the triangle?

**Podatki:** $x = SK_1 = 2.4\,\mathrm{km}$, $y = K_1K_2 = 3.1\,\mathrm{km}$, $z = K_2S = 3.5\,\mathrm{km}$
**Iščemo:** the largest angle $\kappa$

:::formula
$\cos\kappa = \dfrac{x^2 + y^2 - z^2}{2xy}$
:::

**Rešitev:**

1. The largest angle lies opposite the longest side $z = 3.5\,\mathrm{km}$, so at the point $K_1$, between the sides $x$ and $y$.
2. Squares: $2.4^2 = 5.76$; $3.1^2 = 9.61$; $3.5^2 = 12.25$. Denominator: $2 \cdot 2.4 \cdot 3.1 = 14.88$.
3. Calculate $\cos\kappa$ and then $\kappa$, then check:

:::premisli
What are $\cos\kappa$ and $\kappa$?
---
$\cos\kappa = \dfrac{5.76 + 9.61 - 12.25}{14.88} = \dfrac{3.12}{14.88} \approx 0.2097$, so $\kappa \approx 77.9^\circ$. The cosine is positive, so even the largest angle is acute.
:::

## Pogoste napake

- **A side with the wrong angle.** In the sine rule someone writes $\dfrac{a}{\sin\beta}$, because $a$ and $\beta$ are “close” in the picture. The rule holds only for pairs: a side and the angle that lies *opposite* it. Before calculating, join each side to the opposite vertex in the picture.
- **One solution from the arcsine.** For $\sin\alpha = 0.9$ the calculator returns $64.2^\circ$, and you leave out the obtuse angle $115.8^\circ$. The sine is the same for the angles $x$ and $180^\circ - x$. Check both candidates, or else calculate the angle opposite a shorter side.
- **Wrong order of calculation.** You calculate $(a^2 + b^2 - 2ab) \cdot \cos\gamma$. The cosine belongs only to the correction: first calculate $2ab\cos\gamma$, then subtract it from $a^2 + b^2$.
- **The angle of the turn instead of the interior angle.** A runner turns by $50^\circ$, but the interior angle of the triangle is $180^\circ - 50^\circ = 130^\circ$. The angle that goes into the rule is the one *between the sides*, so always draw the route.
- **Forgotten root.** The cosine rule gives $c^2$, not $c$. The result $c^2 = 39$ means $c \approx 6.24$.

## Povzetek

- A **pair** is a side and the opposite angle: $a$–$\alpha$, $b$–$\beta$, $c$–$\gamma$.

You use the **sine rule** when you know at least one complete pair:

$$\frac{a}{\sin\alpha} = \frac{b}{\sin\beta} = \frac{c}{\sin\gamma} = 2R$$

You use the **cosine rule** with three sides, or with two sides and the angle between them:

$$c^2 = a^2 + b^2 - 2ab\cos\gamma$$

- For $\gamma = 90^\circ$ it becomes Pythagoras' theorem.
- For obtuse $\gamma$ we have $c^2 > a^2 + b^2$.
- An angle from a sine can have two values, $x$ and $180^\circ - x$.
- An angle from a cosine is unique.
- The longest side lies opposite the largest angle; an obtuse angle can only be there.

## Ponovitev

**Formule**
- $\dfrac{a}{\sin\alpha} = \dfrac{b}{\sin\beta} = \dfrac{c}{\sin\gamma} = 2R$ (learn by heart)
- $c^2 = a^2 + b^2 - 2ab\cos\gamma$ (learn by heart)
- $\cos\gamma = \dfrac{a^2 + b^2 - c^2}{2ab}$ (learn by heart)
- $\sin x = \sin(180^\circ - x)$ (learn by heart)

**Postopek**
1. Sketch the triangle and join each side to the opposite angle.
2. If you know a complete pair (a side and the opposite angle), use the sine rule.
3. With three sides, or two sides and the angle between them, use the cosine rule.
4. For an angle from a sine check both candidates, $x$ and $180^\circ - x$.
5. Calculate the third angle from the angle sum $180^\circ$.

**Pazi na**
- In the sine rule a side goes only with the opposite angle.
- A sine can give two angles; check the obtuse one too.
- The cosine rule gives $c^2$: take the square root at the end.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

The sides of a triangle measure $3\,\mathrm{cm}$, $5\,\mathrm{cm}$ and $7\,\mathrm{cm}$. Calculate the largest interior angle of the triangle.

**Rešitev:**

1. The largest angle lies opposite the longest side. Let $a = 3\,\mathrm{cm}$, $b = 5\,\mathrm{cm}$, $c = 7\,\mathrm{cm}$; we are looking for the angle $\gamma$.
2. By the cosine rule: $\cos\gamma = \dfrac{a^2 + b^2 - c^2}{2ab} = \dfrac{9 + 25 - 49}{30} = \dfrac{-15}{30} = -\dfrac{1}{2}$.
3. Between $0^\circ$ and $180^\circ$ only the angle $120^\circ$ has the cosine $-\frac{1}{2}$.
4. Answer: the largest angle of the triangle measures $120^\circ$.

**Točkovanje:** 1 mark for choosing the angle opposite the longest side, 1 mark for correct substitution into the cosine rule ($\cos\gamma = -\frac{1}{2}$), 1 mark for $\gamma = 120^\circ$.

### Question 2: shorter structured question, 6 marks, Paper 2 (calculator allowed)

A plot of land has the shape of a triangle $ABC$. We have $|AB| = 85\,\mathrm{m}$, $|AC| = 62\,\mathrm{m}$, and the interior angle at the vertex $A$ measures $74^\circ$.

a) Calculate the length of the side $BC$. Round the result to the nearest decimetre. (2 marks)
b) Calculate the interior angle at the vertex $B$. Round the result to the nearest hundredth of a degree. (2 marks)
c) A circular path passing through all three vertices is planned around the plot. Calculate the radius of this circle. Round the result to the nearest decimetre. (2 marks)

**Rešitev:**

1. a) Notation: $c = 85\,\mathrm{m}$, $b = 62\,\mathrm{m}$, $\alpha = 74^\circ$; we are looking for $a = |BC|$. Two sides and the angle between them are known, so we use the cosine rule.
2. a) $a^2 = b^2 + c^2 - 2bc\cos\alpha = 3844 + 7225 - 10540\cos 74^\circ \approx 8163.78\,\mathrm{m^2}$, so $a \approx 90.354\,\mathrm{m} \approx 90.4\,\mathrm{m}$.
3. b) We are looking for $\beta$, which lies opposite $b = 62\,\mathrm{m}$. This side is not the longest, so $\beta$ is acute and the sine rule gives a single angle.
4. b) $\sin\beta = \dfrac{b\sin\alpha}{a} \approx \dfrac{62 \cdot 0.96126}{90.354} \approx 0.65961$, so $\beta \approx 41.270^\circ \approx 41.27^\circ$.
5. c) The circle through all three vertices is the circumscribed circle. From the sine rule $2R = \dfrac{a}{\sin\alpha}$ it follows that $R = \dfrac{a}{2\sin 74^\circ} \approx 46.997\,\mathrm{m}$ (with the unrounded $a$).
6. Answer: a) $|BC| \approx 90.4\,\mathrm{m}$; b) the angle at $B$ measures approximately $41.27^\circ$; c) the radius of the circular path is approximately $47.0\,\mathrm{m}$.

**Točkovanje:** a) 1 mark for correct substitution into the cosine rule, 1 mark for $90.4\,\mathrm{m}$; b) 1 mark for the sine rule with the right pair, 1 mark for $41.27^\circ$ (with the rounded $a = 90.4\,\mathrm{m}$ we get $41.24^\circ$, which is also accepted); c) 1 mark for the relation $2R = \frac{a}{\sin\alpha}$ (or with another pair), 1 mark for $R \approx 47.0\,\mathrm{m}$.

### Oral question 1

:::premisli
State the sine rule and prove it using the height of a triangle.
---
The sine rule says that in every triangle $\frac{a}{\sin\alpha} = \frac{b}{\sin\beta} = \frac{c}{\sin\gamma} = 2R$, where $R$ is the radius of the circumscribed circle. The height $v_c$ from the vertex $C$ divides the triangle into two right-angled triangles, so $v_c = b\sin\alpha$ and $v_c = a\sin\beta$. From $b\sin\alpha = a\sin\beta$, after dividing by $\sin\alpha\sin\beta$, we get $\frac{a}{\sin\alpha} = \frac{b}{\sin\beta}$. With the height from another vertex we show the equality for the pair $c$ and $\gamma$ in the same way; that the common ratio is equal to $2R$ is proved separately with an inscribed angle in the circumscribed circle. For an obtuse angle the height falls outside the triangle, but the conclusion stays, because $\sin(180^\circ - \alpha) = \sin\alpha$.
:::

### Oral question 2

:::premisli
What does the cosine rule say, and how do we use it to find whether an angle of a triangle is acute, right or obtuse?
---
The cosine rule says $c^2 = a^2 + b^2 - 2ab\cos\gamma$, where $\gamma$ is the angle between the sides $a$ and $b$. The angle $\gamma$ is a right angle exactly when $\cos\gamma = 0$, that is, $c^2 = a^2 + b^2$; then the rule becomes Pythagoras' theorem. If $c^2 < a^2 + b^2$, then $\cos\gamma > 0$ and the angle $\gamma$ is acute. If $c^2 > a^2 + b^2$, then $\cos\gamma < 0$ and the angle $\gamma$ is obtuse.
:::

### Oral question 3

:::premisli
Explain why, given two sides and the angle opposite one of them, we can get two different triangles.
---
We calculate the unknown angle with the sine rule, which gives only its sine. Between $0^\circ$ and $180^\circ$ the angles $x$ and $180^\circ - x$ have the same sine, so there are two candidates. A triangle exists with every candidate for which the sum with the given angle is less than $180^\circ$. If the given angle lies opposite the longer of the two given sides, the required angle is opposite the shorter side and is therefore acute, so there is only one triangle.
:::

## Drugače: Z analogijo

**The cosine rule is a pair of compasses.** The legs of the compasses have fixed lengths $a$ and $b$. When you close the compasses, the tips come closer; when you open them, they move apart. At a right angle the distance is exactly what Pythagoras' theorem gives. The term $-2ab\cos\gamma$ tells you how much “closing” below $90^\circ$ takes away or “opening” beyond $90^\circ$ adds.

**The sine rule is an exchange rate.** Imagine that every angle “pays” for its opposite side. The price is the same throughout the triangle: for each unit of sine you get $2R$ of length. When you know the rate from one pair, you convert all the others: a side is the sine of its angle multiplied by the rate. That is why you need at least one pair: without it you do not know the rate.

## Drugače: Iz vsakdanjega življenja

**The Hawk-Eye system** in tennis determines whether the ball landed in the court. The ball is filmed at the same time by several cameras in known places. The distance between two cameras is known, and the cameras measure the angles at which each of them sees the ball. This is exactly Example 2: a side and two angles, then the sine rule. We call this kind of measurement **triangulation**.

**Crossing a river.** You cannot measure the width of a river with a tape. Along the bank you measure off a line segment, for example $50\,\mathrm{m}$, and from both ends you measure the angle towards a tree on the other bank. The sine rule gives the distance to the tree.

**When the angle in between is known,** for example in sailing: a sailing boat sails $2\,\mathrm{km}$ in one direction, then turns and sails another $3\,\mathrm{km}$. From the angle of the turn you get the interior angle, and the cosine rule gives the distance from the start.

## Preveri se

? With three of these sets of data you can start solving the triangle with the sine rule. Which set does not belong?
- $a$, $\alpha$, $\beta$
~ Here you have the complete pair $a$ and $\alpha$, so the sine rule gives $b$ straight away.
- $b$, $c$, $\beta$
~ Here too there is a complete pair, $b$ and $\beta$. There may be two solutions, but you start with the sine rule.
+ $a$, $b$, $\gamma$
- $c$, $\alpha$, $\gamma$
~ The pair $c$ and $\gamma$ is known, so the sine rule works.
> The angle $\gamma$ lies between the sides $a$ and $b$, and no known side has a known opposite angle. Here you start with the cosine rule.

? The sides $a$ and $b$ stay the same, while the angle $\gamma$ between them is increased from $60^\circ$ to $120^\circ$. What happens to the side $c$?
- It stays the same, because $\sin 60^\circ = \sin 120^\circ$.
~ It is the sines that are equal, but the cosine rule contains the cosine. $\cos 60^\circ = 0.5$, $\cos 120^\circ = -0.5$.
- It gets shorter, because the cosine is negative and so we subtract less.
~ When the cosine is negative, $-2ab\cos\gamma$ is positive. We do not subtract less, we add.
+ It gets longer, because $\cos\gamma$ becomes negative and the correction is added.
- It doubles, because the angle has doubled.
~ The side is not proportional to the angle. It changes by the cosine rule, not linearly.
> For $\gamma = 120^\circ$ we have $\cos\gamma < 0$, so $c^2 = a^2 + b^2 + 2ab \cdot 0.5$, which is more than for $60^\circ$. The compasses are open wider, so the tips are further apart.

? In a triangle $a = 5\,\mathrm{cm}$, $b = 7\,\mathrm{cm}$ and $\gamma = 60^\circ$. How long is $c$? Enter it in centimetres, rounded to two decimal places.
= 6.24 cm | 0.01
~ 8.60 | That is $\sqrt{25 + 49}$, Pythagoras' theorem. The triangle is not right-angled, so the correction $-2ab\cos\gamma$ is missing.
~ 10.44 | You get this if you add the correction: $\sqrt{74 + 35}$. For an acute angle the correction is subtracted.
~ 39 | That is $c^2$. You still have to take the square root at the end.
> $c^2 = 25 + 49 - 2 \cdot 5 \cdot 7 \cdot 0.5 = 39$, so $c = \sqrt{39}\,\mathrm{cm} \approx 6.24\,\mathrm{cm}$.

? Luka is looking for the angle $\alpha$ in a triangle with $a = 9\,\mathrm{cm}$, $b = 5\,\mathrm{cm}$ and $\beta = 30^\circ$. Step 1: $\dfrac{a}{\sin\alpha} = \dfrac{b}{\sin\beta}$. Step 2: $\sin\alpha = \dfrac{9 \cdot 0.5}{5} = 0.9$. Step 3: $\alpha \approx 64.2^\circ$, and this is the only solution. Which step is wrong?
- Step 1
~ The pairs $a$–$\alpha$ and $b$–$\beta$ are put together correctly, and the rule is written correctly.
- Step 2
~ The calculation is correct: $\sin 30^\circ = 0.5$ and $9 \cdot 0.5 : 5 = 0.9$.
+ Step 3
- All the steps are correct.
~ The calculator gives only the acute angle. You also have to check $180^\circ - 64.2^\circ$.
> $\alpha \approx 115.8^\circ$ also has the sine $0.9$, and with $\beta = 30^\circ$ the sum is still below $180^\circ$ ($\gamma \approx 34.2^\circ$). There are two triangles.

? A cross-country skier covers $3\,\mathrm{km}$ towards the east, then turns $50^\circ$ to the left and covers another $2\,\mathrm{km}$. How far is he from the start?
- $2.30\,\mathrm{km}$
~ You get this if you substitute the angle of the turn $50^\circ$ into the rule. The interior angle between the two sections is $130^\circ$.
- $5\,\mathrm{km}$
~ This would be true only if he skied straight ahead. Because of the turn the distance is shorter than the sum of the sections.
+ $4.55\,\mathrm{km}$
- $3.61\,\mathrm{km}$
~ That is $\sqrt{9 + 4}$, Pythagoras' theorem. It holds only for a turn of $90^\circ$.
> The interior angle is $180^\circ - 50^\circ = 130^\circ$. So $c^2 = 9 + 4 - 12\cos 130^\circ \approx 20.71$ and $c \approx 4.55\,\mathrm{km}$.

? (no calculator) In a triangle $a = 7\,\mathrm{cm}$, $b = 8\,\mathrm{cm}$ and $\gamma = 120^\circ$. How many centimetres long is $c$?
= 13 cm | 0
~ 7.55 | You took $\cos 120^\circ = 0.5$. The angle is obtuse, so $\cos 120^\circ = -0.5$ and the correction $2ab \cdot 0.5$ is added.
~ 10.63 | That is $\sqrt{49 + 64}$, Pythagoras' theorem. The triangle is not right-angled, so the correction $-2ab\cos\gamma$ is missing.
~ 169 | That is $c^2$. You still have to take the square root at the end.
> $c^2 = 49 + 64 - 2 \cdot 7 \cdot 8 \cdot \left(-\frac{1}{2}\right) = 113 + 56 = 169$, so $c = 13\,\mathrm{cm}$.

<<RACUN
vrednost: (3^2+5^2-7^2)/(2*3*5) | -1/2
vrednost: acos(-1/2)*180/pi | 120
vrednost: 85^2+62^2-2*85*62*cos(74°) | 8163.78
vrednost: sqrt(85^2+62^2-2*85*62*cos(74°)) | 90.35
vrednost: 62*sin(74°)/sqrt(85^2+62^2-2*85*62*cos(74°)) | 0.6596
vrednost: asin(62*sin(74°)/sqrt(85^2+62^2-2*85*62*cos(74°)))*180/pi | 41.27
vrednost: sqrt(85^2+62^2-2*85*62*cos(74°))/(2*sin(74°)) | 47.00
vrednost: asin(62*sin(74°)/90.4)*180/pi | 41.24
vrednost: sqrt(120^2+150^2-2*120*150*cos(20°)) | 55.4
vrednost: 400/sin(57°)*sin(71°) | 451.0
vrednost: 400/sin(57°)*sin(52°) | 375.8
vrednost: acos((20^2+18^2-7.32^2)/(2*20*18))*180/pi | 21.4
vrednost: asin(18*sin(acos((20^2+18^2-7.32^2)/(2*20*18)))/7.32)*180/pi | 63.7
vrednost: acos((2.4^2+3.1^2-3.5^2)/(2*2.4*3.1))*180/pi | 77.9
vrednost: sqrt(5^2+7^2-2*5*7*cos(60°)) | 6.24
vrednost: sqrt(3^2+2^2-2*3*2*cos(130°)) | 4.55
vrednost: sqrt(7^2+8^2-2*7*8*cos(120°)) | 13
>>

:::simboli
a, b, c | sides of the triangle | | | $a$ lies opposite the vertex $A$, etc.
\alpha, \beta, \gamma | interior angles of the triangle | | ° | angles at the vertices $A$, $B$, $C$
R | radius of the circumscribed circle | 2R = \frac{a}{\sin\alpha} | | the circle passes through all three vertices
v_c | height to the side $c$ | v_c = b\sin\alpha = a\sin\beta | |
\varphi | shooting angle at the player $P$ | \cos\varphi = \frac{l^2 + d^2 - p^2}{2ld} | ° |
\delta | angle at the far post $D$ | \sin\delta = \frac{d\sin\varphi}{p} | ° |
\lambda | angle at the near post $L$ | \lambda = 180^\circ - \varphi - \delta | ° |
d | distance from the player to the near post | | m | side opposite $D$
l | distance from the player to the far post | | m | side opposite $L$
p | width of the goal | | m | side opposite $P$
\kappa | largest angle of the orienteering course | \cos\kappa = \frac{x^2 + y^2 - z^2}{2xy} | ° | at the point $K_1$
x | section from the start $S$ to $K_1$ (Example 4) | | km | in the sine trap $x$ is an angle in degrees
y | section from $K_1$ to $K_2$ | | km |
z | section from $K_2$ back to $S$ | | km | longest side
:::
