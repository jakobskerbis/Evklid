---
izvirnik: 96399efe7664
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You have a square metal sheet with side $30\,\mathrm{cm}$. From all four corners you cut out equal small squares with side $x$ and fold the edges up. You get a baking tin without a lid. A sponge cake recipe needs a tin that holds exactly $1\,\mathrm{L}$ of batter, that is, $1000\,\mathrm{cm^3}$. How large must the squares you cut out be?

The question comes from the kitchen, but the answer comes from three chapters of the third year of secondary school. The volume of a cuboid is the geometry of solids. It leads to a polynomial of degree three. In the end geometry tells you which zeros of the polynomial are possible at all. Such chains are common in the Matura: the text mentions a baking tin, a circle or a triangle, while the calculation runs through several chapters.

## Razlaga

**Try a few values.** The tin has height $x$, and its base is a square with side $a = 30 - 2x$ (you cut off $x$ on each side). Let us calculate the volume for a few choices:

| $x$ [cm] | $a$ [cm] | $V$ [$\mathrm{cm^3}$] |
|---|---|---|
| $1$ | $28$ | $784$ |
| $2$ | $26$ | $1352$ |
| $5$ | $20$ | $2000$ |
| $10$ | $10$ | $1000$ |
| $14$ | $2$ | $56$ |

What do you notice? The volume first increases, then decreases. In the table we reach the value $1000$ at $x = 10$. Because at $x = 1$ the volume is below $1000$ and at $x = 2$ above it, there is another solution between them. So there are at least two answers: a shallow wide tin and a deep narrow tin.

:::premisli
Can you cut out squares with side $15\,\mathrm{cm}$ or more? What does this mean for the solutions of the equation we are going to write down?
---
No. At $x = 15$ the side of the base is $30 - 30 = 0$, and for larger $x$ it would be negative. So only $0 < x < 15$ is possible. The equation may also have a solution outside this interval, but the tin cannot have it.
:::

**From the table to an equation.** In general the volume is $V(x) = x(30 - 2x)^2$ for $0 < x < 15$. The condition $V(x) = 1000$ is an equation of degree three. When we multiply out the expression and move everything to the left, we get $4x^3 - 120x^2 + 900x - 1000 = 0$. We divide by $4$ and get

$$x^3 - 30x^2 + 225x - 250 = 0$$

We already know the solution $x = 10$ from the table, so we divide the polynomial by $x - 10$ (Horner's method) and get a quadratic factor. You will finish this in Example 4.

**A second experiment: a line and a circle.** The circle $x^2 + y^2 = 8$ has its centre at the origin and radius $2\sqrt{2}$. The line $y = x + n$ can cross it, touch it or miss it. We substitute $y$ into the equation of the circle, $x^2 + (x + n)^2 = 8$, and collect the terms:

$$2x^2 + 2nx + n^2 - 8 = 0$$

The discriminant is $D = 4n^2 - 8(n^2 - 8) = 64 - 4n^2$. Let us look at three cases:

| $n$ | $D$ | solutions $x$ | position |
|---|---|---|---|
| $2$ | $48$ | two | crosses |
| $4$ | $0$ | one | touches |
| $6$ | $-80$ | none | misses |

**The rule you can see in both experiments:** you turn a geometrical question into an equation. The number of solutions of the equation is the number of common points; each solution is one point. For a quadratic equation the discriminant tells you the number of solutions: $D > 0$ two intersections, $D = 0$ a point of contact (the line is a tangent), $D < 0$ no common points. Geometry then rules out the solutions that do not fit (for the baking tin $x \ge 15$).

:::premisli
For $n = 4$ we have $D = 0$. Predict where the line touches the circle before you calculate. Hint: what angle does a tangent make with the radius?
---
A tangent is perpendicular to the radius at the point of contact. The radius lies on the line $y = -x$ through the centre, which is perpendicular to $y = x + 4$. From $-x = x + 4$ you get $x = -2$ and $y = 2$, the point $(-2, 2)$. The calculation confirms it: for $D = 0$, $x = -\frac{2n}{4} = -2$.
:::

In every mixed problem the procedure is the same: find what the unknown is and write down the restrictions; translate the words into an equation or a vector; solve it with the tool from that chapter; use the restrictions to choose the solutions that make sense. This list for the third-year material tells you which tool the text calls for (the text says → tool and notation):

- “angle between vectors” → dot product, $\cos\varphi = \frac{\vec a \cdot \vec b}{\lvert\vec a\rvert\,\lvert\vec b\rvert}$
- “perpendicular” → dot product $\vec a \cdot \vec b = 0$
- “opposite the angle” → cosine or sine rule
- “circumscribed circle” → sine rule, $\frac{a}{\sin\alpha} = 2R$
- “touches”, “tangent” → discriminant, condition $D = 0$
- “intersections of curves” → system, then the equation $f(x) = g(x)$
- “where is it positive” → zeros, poles, sign table
- “how much does it hold” → volume, $V = S v$ or $\frac{S v}{3}$

In the simulation below (Collection of simulations for the Matura) open Trigonometric functions and drag the angle beyond $90^\circ$. Notice that cosine becomes negative: that is why a negative dot product of two vectors means that the angle between them is greater than $90^\circ$.

## Rešeni primeri

### Example 1 (easier): an angle and an area from coordinates

A triangle has the vertices $A(0, 0)$, $B(4, 0)$ and $C(2, 2)$. Calculate the angle $\alpha$ at the vertex $A$ and the area of the triangle. (vectors + trigonometric functions + area of a triangle)

**Podatki:** $A(0, 0)$, $B(4, 0)$, $C(2, 2)$
**Iščemo:** the angle $\alpha$ and the area $S$

:::formula
$\cos\alpha = \dfrac{\vec{AB} \cdot \vec{AC}}{|\vec{AB}|\,|\vec{AC}|}$, $\;S = \dfrac{1}{2}\,|\vec{AB}|\,|\vec{AC}|\sin\alpha$
:::

**Rešitev:**

1. The vectors from the vertex $A$: $\vec{AB} = (4, 0)$, $\vec{AC} = (2, 2)$.
2. Dot product: $4 \cdot 2 + 0 \cdot 2 = 8$.
3. Lengths: $|\vec{AB}| = 4$, $|\vec{AC}| = \sqrt{8} = 2\sqrt{2}$.
4. $\cos\alpha = \frac{8}{4 \cdot 2\sqrt{2}} = \frac{\sqrt{2}}{2}$, so $\alpha = 45^\circ$ (a special angle, no calculator needed).
5. Area: $S = \frac{1}{2} \cdot 4 \cdot 2\sqrt{2} \cdot \frac{\sqrt{2}}{2} = 4$.
6. Does it make sense? The base $AB$ is $4$ long, the height from $C$ is $2$, and $\frac{4 \cdot 2}{2} = 4$.
7. Answer: the angle at $A$ is $45^\circ$, the area of the triangle is $4$ square units.

### Example 2 (Higher Level): where the graph is above the line

For which $x$ does the graph of the function $f(x) = \dfrac{x + 6}{x}$ lie above the line $y = x$? (rational functions + rational inequalities + polynomials)

**Podatki:** $f(x) = \dfrac{x + 6}{x}$, line $y = x$
**Iščemo:** the set of all $x$ for which $f(x) > x$

:::formula
the inequality $\dfrac{x + 6}{x} - x > 0$, common denominator, zeros and poles, sign table
:::

**Rešitev:**

1. We move everything to the left so that $0$ is on the right: $\frac{x + 6 - x^2}{x} > 0$. We do not multiply by the denominator, because we do not know whether it is positive.
2. We factorise the numerator: $-x^2 + x + 6 = -(x - 3)(x + 2)$. The zeros are $-2$ and $3$, the pole is $0$.
3. We check the sign on each interval with a test point. At $x = -3$ the expression is $2 > 0$, at $x = -1$ it is $-4 < 0$, at $x = 1$ it is $6 > 0$, at $x = 4$ it is $-1.5 < 0$.
4. The zeros $-2$ and $3$ are not solutions, because the inequality is strict (“$>$”, not “$\ge$”); there the graph and the line intersect at $(-2, -2)$ and $(3, 3)$.
5. Answer: the graph is above the line for $x \in (-\infty, -2) \cup (0, 3)$.

### Example 3 (harder): a cocktail glass

A glass has the shape of a cone with its tip pointing down: the radius of the rim is $4\,\mathrm{cm}$, the depth is $12\,\mathrm{cm}$. Up to what height above the tip must you pour juice so that the glass is filled to half its volume? Round the result to the nearest millimetre. (similarity + volume of a cone + cube root)

**Podatki:** $r = 4\,\mathrm{cm}$, $v = 12\,\mathrm{cm}$; the juice takes up half the volume
**Iščemo:** the height of the juice surface $h$

:::formula
$V = \dfrac{\pi r^2 v}{3}$; the juice forms a similar cone with surface radius $\rho$: $\dfrac{\rho}{h} = \dfrac{r}{v}$
:::

**Rešitev:**

1. Volume of the glass: $V = \frac{\pi \cdot 16 \cdot 12}{3} = 64\pi \approx 201.1\,\mathrm{cm^3}$. Half of it is $32\pi\,\mathrm{cm^3}$.
2. The juice in the glass is a smaller cone, similar to the whole one. The radius of the surface $\rho$ is therefore in the same ratio: $\rho = \frac{4}{12}h = \frac{h}{3}$.
3. Volume of the juice: $V_s = \frac{\pi}{3} \cdot \frac{h^2}{9} \cdot h = \frac{\pi h^3}{27}$.
4. The equation $\frac{\pi h^3}{27} = 32\pi$ gives $h^3 = 864$.
5. $h = \sqrt[3]{864} \approx 9.52\,\mathrm{cm}$.
6. Does it make sense? Half the height would give only $\left(\frac{1}{2}\right)^3 = \frac{1}{8}$ of the volume, because for similar solids the volume changes with the cube of the scale factor. So the surface must be much higher than $6\,\mathrm{cm}$.
7. Answer: you pour the juice to a height of approximately $9.5\,\mathrm{cm}$ above the tip.

### Example 4: your turn – finishing the baking tin

Finish the problem from the introduction: solve the equation $x^3 - 30x^2 + 225x - 250 = 0$ under the condition $0 < x < 15$. Round the result to the nearest millimetre. (solids + polynomials + quadratic equation)

**Podatki:** metal sheet $30\,\mathrm{cm} \times 30\,\mathrm{cm}$, $V = 1000\,\mathrm{cm^3}$, one solution $x = 10$
**Iščemo:** all sensible sides of the squares $x$

:::formula
Horner's method for $x = 10$; $\;x_{1{,}2} = \dfrac{-b \pm \sqrt{b^2 - 4ac}}{2a}$
:::

**Rešitev:**

1. Horner's method with the coefficients $1$, $-30$, $225$, $-250$ at $x = 10$ gives $1$, $-20$, $25$ and the remainder $0$.
2. So $x^3 - 30x^2 + 225x - 250 = (x - 10)(x^2 - 20x + 25)$.
3. Solve the quadratic equation $x^2 - 20x + 25 = 0$ yourself and use the condition $0 < x < 15$ to choose the solutions.

:::premisli
Which sides of the squares give a tin with a volume of $1\,\mathrm{L}$?
---
$x = \frac{20 \pm \sqrt{400 - 100}}{2} = 10 \pm 5\sqrt{3}$, so $x \approx 1.34\,\mathrm{cm}$ or $x \approx 18.66\,\mathrm{cm}$. The second is greater than $15$, so it is ruled out. Answer: you cut out squares with side $10\,\mathrm{cm}$ (a deep tin) or approximately $1.3\,\mathrm{cm}$ (a shallow tin).
:::

## Pogoste napake

- **Cosine without the lengths.** Someone writes $\cos\alpha = \vec a \cdot \vec b$ and gets a “cosine” of $8$. You must divide the dot product by the product of the lengths; cosine is always between $-1$ and $1$.
- **Calculator in the wrong mode.** In radians $\cos^{-1}\frac{1}{\sqrt{3}}$ gives the value $0.96$, in degrees $54.74^\circ$. Before calculating, check what the question asks for.
- **A solution that geometry does not allow.** The polynomial for the tin has the zero $18.66$, but a tin with such a side of the square does not exist. Write down the restrictions at the start and use them at the end.
- (Higher Level) **Multiplying an inequality by the denominator.** From $\frac{x + 6}{x} > x$, multiplying by $x$ gives $x + 6 > x^2$, which holds only for $x > 0$. You get $(-2, 3)$: you lose the interval $(-\infty, -2)$ and mistakenly add $(-2, 0)$. Move everything to one side and use a sign table.
- **“Half the height, half the volume.”** For similar solids lengths are multiplied by $k$, areas by $k^2$, volumes by $k^3$. A cone filled to half its height is only one eighth full.

## Povzetek

- A **mixed problem** is a chain: unknown and restrictions, translation into an equation or a vector, calculation chapter by chapter, choice of solutions using the restrictions.
- The **number of solutions** of a system is the number of common points of the curves.
- For a quadratic equation the discriminant tells you this number; $D = 0$ means a tangent.

**Angle between vectors:**

$$\cos\varphi = \frac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$$

- **Perpendicularity:** $\vec a \cdot \vec b = 0$.

**Area of a triangle** from two sides and the angle between them:

$$S = \frac{1}{2}ab\sin\gamma$$

- You divide a polynomial of degree three with a known zero $x_0$ by $x - x_0$ (Horner) and solve the quadratic factor.
- **Similar solids:** the volume changes by the factor $k^3$.
- (Higher Level) **Rational inequality:** everything on one side, zeros and poles, sign table; do not multiply by the denominator.

## Ponovitev

**Formule**
- $\cos\varphi = \frac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$ (learn by heart)
- Perpendicularity: $\vec a \cdot \vec b = 0$ (learn by heart)
- $S = \frac{1}{2}ab\sin\gamma$ (learn by heart)
- Tangent: discriminant $D = 0$ (learn by heart)
- Similar solids: areas by $k^2$, volumes by $k^3$ (learn by heart)

**Postopek**
1. Determine the unknown and write down the restrictions, for example $0 < x < 15$.
2. Translate the text into an equation, a system or a vector.
3. Choose the tool: “perpendicular” gives a dot product, “tangent” gives $D = 0$.
4. Solve; for a polynomial with a known zero $x_0$ divide by $x - x_0$.
5. Use the restrictions to choose the solutions that make sense and write down the answer.

**Pazi na**
- Divide the dot product by the product of the lengths; cosine is between $-1$ and $1$.
- Use the restrictions at the end: the zero $18.66$ is not possible for the tin.
- A cone filled to half its height is only one eighth full ($k^3$).

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

In a triangle the side $a = 6\,\mathrm{cm}$ and the angle opposite it is $\alpha = 30^\circ$. Calculate the radius of the circumscribed circle of the triangle and the area of this circle. (sine rule + area of a circle)

**Rešitev:**

1. By the sine rule $\frac{a}{\sin\alpha} = 2R$, so $2R = \frac{6}{1/2} = 12\,\mathrm{cm}$.
2. $R = 6\,\mathrm{cm}$.
3. Area of the circle: $\pi R^2 = 36\pi\,\mathrm{cm^2}$.
4. Answer: the radius of the circumscribed circle is $6\,\mathrm{cm}$, the area of the circle is $36\pi\,\mathrm{cm^2}$.

**Točkovanje:** 1 mark for writing the sine rule with $2R$, 1 mark for $R = 6\,\mathrm{cm}$, 1 mark for the area $36\pi\,\mathrm{cm^2}$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The polynomial $p(x) = 2x^3 - x^2 - 2x + 1$ is given. (polynomials + polynomial inequality + trigonometric equation)

a) Factorise the polynomial and write down its zeros. (2 marks)

b) Solve the inequality $p(x) < 0$. (2 marks)

c) Solve the equation $p(\cos x) = 0$ on the interval $[0, 2\pi)$. (3 marks)

**Rešitev:**

1. a) We group the terms: $x^2(2x - 1) - (2x - 1) = (2x - 1)(x^2 - 1) = (2x - 1)(x - 1)(x + 1)$.
2. a) The zeros are $-1$, $\frac{1}{2}$ and $1$, all simple.
3. b) The leading coefficient is positive, so $p$ is positive for large $x$ and changes sign at every simple zero. From the right: positive above $1$, negative on $\left(\frac{1}{2}, 1\right)$, positive on $\left(-1, \frac{1}{2}\right)$, negative below $-1$.
4. b) $p(x) < 0$ for $x \in (-\infty, -1) \cup \left(\frac{1}{2}, 1\right)$.
5. c) For $t = \cos x$, $t$ must be a zero of the polynomial: $\cos x = -1$, $\cos x = \frac{1}{2}$ or $\cos x = 1$.
6. c) On $[0, 2\pi)$: $\cos x = 1$ gives $x = 0$; $\cos x = -1$ gives $x = \pi$; $\cos x = \frac{1}{2}$ gives $x = \frac{\pi}{3}$ and $x = \frac{5\pi}{3}$.
7. Answer: the zeros are $-1$, $\frac{1}{2}$, $1$; the inequality holds on $(-\infty, -1) \cup \left(\frac{1}{2}, 1\right)$; the solutions of the equation are $0$, $\frac{\pi}{3}$, $\pi$ and $\frac{5\pi}{3}$.

**Točkovanje:** a) 1 mark for the factorised form and 1 mark for the zeros; b) 1 mark for the signs between the zeros and 1 mark for the correct union of intervals; c) 1 mark for the three equations for $\cos x$, 1 mark for $0$ and $\pi$, 1 mark for $\frac{\pi}{3}$ and $\frac{5\pi}{3}$.

### Question 3: shorter structured question, 6 marks, Paper 2 (calculator allowed)

A regular square pyramid has a base edge $a = 6\,\mathrm{cm}$ and a lateral edge $s = 8\,\mathrm{cm}$. (geometry in space + trigonometric functions + volume of solids)

a) Calculate the height of the pyramid. Round the result to two decimal places. (2 marks)

b) Calculate the angle between a lateral edge and the base. Round the result to two decimal places. (2 marks)

c) Calculate the volume of the pyramid. Round the result to two decimal places. (2 marks)

**Rešitev:**

1. a) The projection of a lateral edge onto the base is half the diagonal of the square: $\frac{a\sqrt{2}}{2} = 3\sqrt{2} \approx 4.24\,\mathrm{cm}$.
2. a) The lateral edge, the height and half the diagonal form a right-angled triangle: $v = \sqrt{64 - 18} = \sqrt{46} \approx 6.78\,\mathrm{cm}$.
3. b) The angle $\varphi$ between the edge and the base is the angle between the edge and its projection: $\cos\varphi = \frac{3\sqrt{2}}{8}$, so $\varphi \approx 57.97^\circ$.
4. c) $V = \frac{a^2 v}{3} = \frac{36\sqrt{46}}{3} = 12\sqrt{46} \approx 81.39\,\mathrm{cm^3}$.
5. Answer: the height is approximately $6.78\,\mathrm{cm}$, the angle is approximately $57.97^\circ$, the volume is approximately $81.39\,\mathrm{cm^3}$.

**Točkovanje:** a) 1 mark for half the diagonal and 1 mark for the height $6.78\,\mathrm{cm}$; b) 1 mark for the correct trigonometric function in the triangle with the edge and its projection and 1 mark for $57.97^\circ$; c) 1 mark for the formula with $\frac{1}{3}$ and 1 mark for $81.39\,\mathrm{cm^3}$.

### Question 4 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The circle $K$ with the equation $x^2 + y^2 - 6x - 4y + 8 = 0$ and the line $p$ with the equation $y = x$ are given. (circle + quadratic equation + dot product + tangent + area of a triangle)

a) Determine the centre $S$ and the radius of the circle. (2 marks)

b) Calculate the intersections $A$ and $B$ of the circle with the line $p$, where $A$ has the smaller x-coordinate. (2 marks)

c) Calculate $\cos\angle ASB$. (2 marks)

d) Write down the equation of the tangent to the circle at the point $A$. (2 marks)

e) Calculate the area of the triangle $ASB$. (2 marks)

**Rešitev:**

1. a) We complete the squares: $(x - 3)^2 + (y - 2)^2 = 9 + 4 - 8 = 5$. The centre is $S(3, 2)$, the radius $r = \sqrt{5}$.
2. b) We substitute $y = x$: $2x^2 - 10x + 8 = 0$, that is, $x^2 - 5x + 4 = 0$, so $x = 1$ or $x = 4$. The intersections are $A(1, 1)$ and $B(4, 4)$.
3. c) $\vec{SA} = (-2, -1)$, $\vec{SB} = (1, 2)$, dot product $-2 - 2 = -4$, both lengths are $\sqrt{5}$.
4. c) $\cos\angle ASB = \frac{-4}{\sqrt{5} \cdot \sqrt{5}} = -\frac{4}{5}$; the angle is obtuse.
5. d) The tangent at $A$ is perpendicular to the radius $\vec{SA} = (-2, -1)$, which is its normal vector: $-2(x - 1) - (y - 1) = 0$, so $y = -2x + 3$.
6. e) The angle of a triangle lies between $0^\circ$ and $180^\circ$, so its sine is positive: $\sin\angle ASB = \sqrt{1 - \frac{16}{25}} = \frac{3}{5}$.
7. e) $S_{ASB} = \frac{1}{2} \cdot \sqrt{5} \cdot \sqrt{5} \cdot \frac{3}{5} = \frac{3}{2}$.
8. Answer: $S(3, 2)$, $r = \sqrt{5}$; $A(1, 1)$, $B(4, 4)$; $\cos\angle ASB = -\frac{4}{5}$; tangent $y = -2x + 3$; area $\frac{3}{2}$ square units.

**Točkovanje:** a) 1 mark for the centre and 1 mark for the radius; b) 1 mark for the quadratic equation and 1 mark for both points; c) 1 mark for the vectors and the dot product, 1 mark for $-\frac{4}{5}$; d) 1 mark for the normal vector $\vec{SA}$, 1 mark for the equation of the tangent; e) 1 mark for $\sin\angle ASB = \frac{3}{5}$, 1 mark for the area $\frac{3}{2}$.

### Oral question 1

:::premisli
Define the dot product of two vectors. How do you use it to find out whether two vectors are perpendicular, and how do you calculate the angle between them?
---
The dot product is $\vec a \cdot \vec b = |\vec a|\,|\vec b|\cos\varphi$, where $\varphi$ is the angle between the vectors. In a rectangular coordinate system it is $\vec a \cdot \vec b = a_1 b_1 + a_2 b_2 (+ a_3 b_3)$. Two non-zero vectors are perpendicular exactly when the dot product is $0$. You get the angle from $\cos\varphi = \frac{\vec a \cdot \vec b}{|\vec a|\,|\vec b|}$; a negative dot product means an angle greater than $90^\circ$.
:::

### Oral question 2

:::premisli
(Higher Level) When is a line a tangent to a circle? Describe two ways of checking this.
---
A line is a tangent if it has exactly one point in common with the circle. First way: you substitute the equation of the line into the equation of the circle and get a quadratic equation; the line is a tangent when the discriminant is $0$. Second way: the distance from the centre of the circle to the line equals the radius. A tangent is perpendicular to the radius at the point of contact.
:::

### Oral question 3

:::premisli
What is a zero of a polynomial and how is it related to the divisors of the polynomial? How do you find the other zeros when you know one?
---
The number $a$ is a zero of the polynomial $p$ if $p(a) = 0$. By the factor theorem we then have $p(x) = (x - a)\,q(x)$, so $x - a$ is a divisor of the polynomial. You get the quotient $q$ with Horner's method; its degree is one less, and the other zeros are the zeros of the quotient. The integer zeros of a polynomial with integer coefficients are divisors of the constant term.
:::

## Drugače: Korak za korakom s številkami

The cocktail glass from Example 3, all in numbers:

1. The whole glass: $r = 4$, $v = 12$, volume $64\pi \approx 201.1\,\mathrm{cm^3}$.
2. Up to height $6$ (half): surface radius $2$, volume $\frac{\pi \cdot 4 \cdot 6}{3} = 8\pi \approx 25.1\,\mathrm{cm^3}$. This is one eighth, not one half.
3. Up to height $9$: radius $3$, volume $\frac{\pi \cdot 9 \cdot 9}{3} = 27\pi \approx 84.8\,\mathrm{cm^3}$. Still less than $32\pi \approx 100.5\,\mathrm{cm^3}$.
4. Up to height $10$: radius $\frac{10}{3}$, volume $\frac{1000\pi}{27} \approx 116.4\,\mathrm{cm^3}$. Too much.
5. So the surface is between $9$ and $10\,\mathrm{cm}$; the exact calculation gives $9.52\,\mathrm{cm}$.

A test with numbers like this is not a proof, but it is a good check: if the calculation gave $6\,\mathrm{cm}$ or $11.9\,\mathrm{cm}$, you would know at once that something was wrong.

## Drugače: Kot zgodba

Maja is baking for a birthday. In the kitchen she has a $30 \times 30\,\mathrm{cm}$ metal sheet and a recipe for a litre of batter. First she cuts the corners “by eye”, $2\,\mathrm{cm}$ each, and pours in water: the tin holds $1352\,\mathrm{cm^3}$, too much. Her brother suggests $10\,\mathrm{cm}$ and the tin holds exactly a litre, but it is as deep as a saucepan. Maja wants a shallow one.

She sits down and writes $x(30 - 2x)^2 = 1000$. Her brother remembers Horner: since $10$ is already a solution, a quadratic equation is left. They also get $1.34$ and $18.66$. “$18.66$ will not work,” says Maja, “the sheet is only $30\,\mathrm{cm}$ long.” She cuts out squares with side $1.3\,\mathrm{cm}$, and the sponge cake is shallow and crisp.

The story contains all the steps of a mixed problem: a test with numbers, an equation, a tool from another chapter and choosing the solution with common sense.

## Preveri se

? Read off the zeros and the intersection with the $y$-axis from the graph. Which rule belongs to the graph?
:::risba graf
opis: The graph of a polynomial of degree three. It crosses the x-axis at the points −2, 1 and 3, and the y-axis at the point 3. To the left of −2 it is below the x-axis, between −2 and 1 above it, between 1 and 3 below it, to the right of 3 above it.
x: -3 .. 4 | 1 | x
y: -6 .. 6 | 1 | y
f: 0,5*(x+2)*(x-1)*(x-3) | modra | -2,5 .. 3,6
točka: -2; 0 | −2 | nad levo
točka: 1; 0 | 1 | pod levo
točka: 3; 0 | 3 | nad levo
točka: 0; 3 | (0; 3) | desno
:::
- $p(x) = 0.5(x - 2)(x + 1)(x + 3)$
~ The zero $-2$ gives the factor $x + 2$, not $x - 2$: at $x = -2$ the factor must equal $0$.
- $p(x) = (x + 2)(x - 1)(x - 3)$
~ The zeros are right, but this polynomial has $p(0) = 6$. The graph crosses the $y$-axis at $3$, so there is $0.5$ in front of the factors.
+ $p(x) = 0.5(x + 2)(x - 1)(x - 3)$
> The zeros $-2$, $1$, $3$ give the factors $(x + 2)(x - 1)(x - 3)$, which have the value $6$ at $x = 0$. From the graph $p(0) = 3$, so the leading coefficient is $0.5$.

? Estimate: you fill a cone-shaped glass (tip at the bottom) to three quarters of its height. What percentage of the volume of the glass does the juice take up?
= 42.2 % | 1
~ 75 | The height is multiplied by $\frac{3}{4}$, but the volume by $\left(\frac{3}{4}\right)^3$, because the radius of the surface decreases together with the height.
~ 56 | That is $\left(\frac{3}{4}\right)^2$, the change in area. The volume changes with the cube of the scale factor.
> The juice is a cone similar to the glass with the scale factor $\frac{3}{4}$: $\left(\frac{3}{4}\right)^3 = \frac{27}{64} \approx 0.42$, so approximately $42\,\%$.

? Why do we reject the solution $x \approx 18.66\,\mathrm{cm}$ for the tin made from a $30 \times 30\,\mathrm{cm}$ metal sheet?
- Because it is not a whole number.
~ $1.34$ is not a whole number either, but it is a good solution. Measurements can be decimals.
+ Because the side of the base $30 - 2x$ would be negative; the tin must have $0 < x < 15$.
- Because a polynomial of degree three has at most two positive zeros.
~ A polynomial of degree three can have three positive zeros, and this one does: $1.34$; $10$ and $18.66$.
> The equation $x(30 - 2x)^2 = 1000$ does not know that it is about a baking tin. At $x = 18.66$, $(30 - 2x)^2$ is indeed positive, but the side of the base $30 - 2x \approx -7.3$ is not a length. The geometrical restriction rules out this solution.

? (Higher Level) The line $y = x + n$ touches the circle $x^2 + y^2 = 2$. Calculate the positive $n$ (no calculator).
= 2 | 0
~ 1.41 | That is the radius $\sqrt{2}$. The number $n$ is the intersection of the line with the $y$-axis, not the distance of the line from the centre.
~ 4 | That is $n^2$. From $n^2 = 4$ you still have to take the square root.
> We substitute: $2x^2 + 2nx + n^2 - 2 = 0$. The discriminant $4n^2 - 8(n^2 - 2) = 16 - 4n^2 = 0$, so $n^2 = 4$ and $n = 2$.

? A cube has a vertex at the origin and edges on the coordinate axes. What angle does the space diagonal with direction $(1, 1, 1)$ make with the edge in the direction $(1, 0, 0)$?
- $35.26^\circ$
~ That is the angle between the space diagonal and the base. Here we are looking for the angle with an edge.
- $0.96^\circ$
~ The calculator was in radians: $0.96$ radians is approximately $54.74^\circ$.
+ $54.74^\circ$
- $45^\circ$
~ It is the face diagonal that makes $45^\circ$ with an edge; the space diagonal is more steeply inclined.
> $\cos\varphi = \frac{(1, 1, 1) \cdot (1, 0, 0)}{\sqrt{3} \cdot 1} = \frac{1}{\sqrt{3}}$, so $\varphi \approx 54.74^\circ$. The angles $54.74^\circ$ and $35.26^\circ$ add up to $90^\circ$.

:::simboli
V | volume | | cm^3 |
x | side of the small square cut out, or the unknown | | cm |
n | intercept of the line on the $y$-axis | | |
D | discriminant | D = b^2 - 4ac | |
\vec a, \vec b | vectors | | |
\varphi | angle between vectors; angle between an edge and the base | \cos\varphi = \frac{\vec a \cdot \vec b}{\lvert\vec a\rvert\,\lvert\vec b\rvert} | ° |
a, b, c | sides of a triangle; coefficients of a quadratic equation | | cm | in Question 3, $a$ is the base edge of the pyramid
s | lateral edge of the pyramid | | cm |
p | polynomial; line | | |
\alpha, \gamma | angles of a triangle | | ° |
R | radius of the circumscribed circle | 2R = \frac{a}{\sin\alpha} | cm |
f, g | functions | | |
S | area of the base or of a triangle; centre of a circle | | cm^2 |
v | height of a solid, depth of the glass | | cm |
A, B, C | vertices of a triangle or points on a circle | | |
r | radius of the rim of the glass | | cm |
\rho | radius of the juice surface | \rho = \frac{h}{3} | cm |
h | height of the juice surface above the tip | | cm |
x_1, x_2 | solutions of the quadratic equation | | |
:::

<<RACUN
vrednost: 1*28^2 | 784
vrednost: 2*26^2 | 1352
vrednost: 5*20^2 | 2000
vrednost: 10*10^2 | 1000
vrednost: 14*2^2 | 56
resi: x^3-30*x^2+225*x-250=0 | x | 10, 10-5*sqrt(3), 10+5*sqrt(3)
resi: x*(30-2*x)^2=1000 | x | 10, 10-5*sqrt(3), 10+5*sqrt(3)
vrednost: 4*4^2-8*(4^2-8) | 0
vrednost: 64-4*2^2 | 48
vrednost: 64-4*6^2 | -80
resi: 2*x^2+8*x+8=0 | x | -2
vrednost: acos(8/(4*2*sqrt(2)))*180/pi | 45
vrednost: 1/2*4*2*sqrt(2)*sqrt(2)/2 | 4
neenacba: (x+6)/x>x | x | (-oo, -2) U (0, 3)
vrednost: pi*16*12/3 | 201.1
resi: pi*h^3/27=32*pi | h | 864^(1/3)
vrednost: 864^(1/3) | 9.52
resi: x^2-20*x+25=0 | x | 10-5*sqrt(3), 10+5*sqrt(3)
vrednost: 10-5*sqrt(3) | 1.34
vrednost: 10+5*sqrt(3) | 18.66
vrednost: 6/(2*sin(30*pi/180)) | 6
resi: 2*x^3-x^2-2*x+1=0 | x | -1, 1/2, 1
neenacba: 2*x^3-x^2-2*x+1<0 | x | (-oo, -1) U (1/2, 1)
vrednost: sqrt(64-18) | 6.78
vrednost: acos(3*sqrt(2)/8)*180/pi | 57.97
vrednost: 12*sqrt(46) | 81.39
resi: x^2-5*x+4=0 | x | 1, 4
vrednost: (-2*1+(-1)*2)/5 | -4/5
vrednost: 1/2*5*3/5 | 3/2
vrednost: (3/4)^3*100 | 42.19
resi: 2*x^2+2*2*x+2^2-2=0 | x | -1
vrednost: acos(1/sqrt(3))*180/pi | 54.74
vrednost: pi*1000/27 | 116.4
>>
