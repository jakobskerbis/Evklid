---
izvirnik: 583fcafdb8ca
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*(Higher Level) In the Matura, irrational equations are tested only at the Higher Level. The exception is section 7 on equations $x^n = a$, which is part of the syllabus at both levels.*

Take the false statement $-3 = 3$ and square both sides. You get $(-3)^2 = 3^2$, so $9 = 9$, which is true. Squaring has turned a lie into a truth. It sounds like a trick, but exactly this effect is waiting in every equation with a root.

For the dose of some medicines a doctor needs the patient's **body surface area**. It is estimated with the Mosteller formula

$$S = \sqrt{\frac{h \cdot m}{3600}}$$

Here $h$ is the height in centimetres, $m$ the mass in kilograms, and $S$ the surface area in $\mathrm{m^2}$. At what mass does a patient $180\,\mathrm{cm}$ tall have a surface area of $1.8\,\mathrm{m^2}$? The unknown is under a root. You remove the root by squaring, but in doing so “solutions” that are not solutions can creep in. You will learn how to catch them and why they arise at all.

## Razlaga

**1. One equation to the end.** An equation in which the unknown stands under a root is an **irrational equation**. Example: $\sqrt{x + 6} = x$. The root is already on its own on the left side. We square both sides, because $\left(\sqrt{a}\right)^2 = a$ for $a \ge 0$.

We get an equation without a root: $x + 6 = x^2$, rearranged $x^2 - x - 6 = 0$. We factorise the trinomial with Vieta's rule: the numbers with product $-6$ and sum $-1$ are $-3$ and $2$. The equation becomes $(x - 3)(x + 2) = 0$. A product is zero when any one of its factors is zero: $x = 3$ or $x = -2$.

**2. The check.** We substitute both numbers into the *original* equation:

| $x$ | left | right | true? |
|---|---|---|---|
| $3$ | $\sqrt{9} = 3$ | $3$ | yes |
| $-2$ | $\sqrt{4} = 2$ | $-2$ | no |

A number that we get during the calculation but that does not solve the original equation is an **extraneous solution**. The equation $\sqrt{x + 6} = x$ has just one solution, $x = 3$.

:::premisli
The number $x = -2$ satisfies the condition $x + 6 \ge 0$, so the root exists. Which other condition would eliminate it even before the check, without substituting?
---
The condition $x \ge 0$ for the right side. A square root is always non-negative: $\sqrt{4} = 2$. But for $x = -2$ the right side is negative. A non-negative number cannot equal a negative one, so the right side must be non-negative too.
:::

**3. What we see on the graph.** We read the left side of the equation as the function $y = \sqrt{x + 6}$ and the right side as the line $y = x$. The solutions of the equation are the x-coordinates of the intersections.

:::risba graf
opis: The solid blue curve is the graph of y = √(x + 6); it starts at the point (−6, 0) and rises. The dashed grey curve is its mirror image y = −√(x + 6). The orange line is y = x. The solid curve crosses the line only at the point (3, 3). The dashed curve crosses the line at the point (−2, −2).
x: -7 .. 5 | 1 | x
y: -5 .. 5 | 1 | y
enako: da
f: sqrt(x+6) | modra | -6 .. 5
f: -sqrt(x+6) | siva črtkano | -6 .. 5
f: x | oranžna | -5 .. 5
točka: 3; 3 | (3, 3) | nad levo | modra
točka: -2; -2 | (−2, −2) | desno | siva
napis: -4; 2 | y = √(x + 6) | nad | modra
napis: -4; -2 | y = −√(x + 6) | pod | siva
napis: -4,5; -4,5 | y = x | desno | oranžna
podnapis: The solid curve gives the true solution, the dashed one the extraneous one.
:::

The solid curve and the line cross only at $(3, 3)$. So where does $-2$ come from? The equation $x + 6 = x^2$ does not distinguish between $\sqrt{x + 6}$ and $-\sqrt{x + 6}$, since they have the same square. So after squaring we are looking for the intersections of the line with **both** curves. The dashed one crosses it at $(-2, -2)$: this is the extraneous solution.

**4. Why squaring is not a safe step.** From $a = b$ it always follows that $a^2 = b^2$. The converse is not true: from $a^2 = b^2$ it follows only that $a = b$ *or* $a = -b$. This is exactly what happened with $-3$ and $3$ at the beginning. Squaring can add solutions, but it cannot lose them. We say that squaring is not an **equivalent transformation**: it does not preserve the set of solutions. So for an irrational equation the check is part of the solution, not a decoration.

**5. The method in general.** We write the equation in the form $\sqrt{A} = B$, where $A$ and $B$ are expressions in $x$.

1. We **isolate** the root: only the root is on one side.
2. We write down the **conditions**: $A \ge 0$ (the root exists) and $B \ge 0$ (the root is non-negative).
3. We square both sides: we get the equation $A = B^2$.
4. We solve the equation without a root.
5. We verify every candidate with the conditions or with a **check** in the original equation.

**6. Two roots.** If there are two roots in the equation, we first isolate one and square. One root remains; we isolate it and square once more. In the first squaring there is a sum on the other side, so we need the formula $(p + q)^2 = p^2 + 2pq + q^2$.

:::premisli
What do you get if you square the equation $\sqrt{x} + 1 = 3$ straight away, without isolating? Predict whether the root disappears.
---
It does not disappear. The left side is a sum: $(\sqrt{x} + 1)^2 = x + 2\sqrt{x} + 1$. The double product $2\sqrt{x}$ still contains a root. But if you first isolate $\sqrt{x} = 2$, after squaring you get $x = 4$ at once.
:::

**7. Equations $x^n = a$ (basic and Higher Level).** The Matura tests this part at both levels. We solve a simple equation with a power in two ways.

- **By taking roots.** For odd $n$ the equation has one solution, $x = \sqrt[n]{a}$, also for negative $a$: the equation $x^3 = 8$ gives $x = \sqrt[3]{8} = 2$, the equation $x^3 = -27$ gives $x = -3$. For even $n$ and $a > 0$ there are two solutions, $x = \pm\sqrt[n]{a}$: the equation $x^4 = 16$ gives $x = 2$ or $x = -2$. For even $n$ and $a < 0$ there is no real solution.
- **By factorising.** We move everything to the left and factorise. For the difference of cubes we have $a^3 - b^3 = (a - b)(a^2 + ab + b^2)$ (you can verify it by multiplying out). The equation $x^3 - 8 = 0$ becomes $(x - 2)(x^2 + 2x + 4) = 0$. We complete the square in the second factor: $x^2 + 2x + 4 = (x + 1)^2 + 3 \ge 3$, so it is never zero and $x = 2$ is the only solution. The equation $x^4 - 16 = 0$ becomes $(x^2 - 4)(x^2 + 4) = 0$ and, after one more difference of squares, $(x - 2)(x + 2)(x^2 + 4) = 0$, which gives $x = 2$ and $x = -2$.

Both ways give the same solutions. Factorising shows *why* an even power has two solutions: the difference of squares gives the factors $x - 2$ and $x + 2$.

In the simulation below (“Root function and a line”) change n from $2$ to $5$ and compare the graph of $\sqrt[n]{x}$ with the graph of $x^n$: the graphs are mirror images in the line $y = x$. Notice that for even n the root exists only for $x \ge 0$, while for odd n it exists for all real numbers. That is why the equation $x^3 = -27$ has a solution and the equation $x^2 = -4$ does not.

## Rešeni primeri

### Example 1 (easier): first isolate the root

Solve the equation $x - \sqrt{x + 1} = 5$.

**Podatki:** equation $x - \sqrt{x + 1} = 5$
**Iščemo:** all real solutions $x$

:::formula
The equation $\sqrt{A} = B$: conditions $A \ge 0$ and $B \ge 0$, then we square to get $A = B^2$.
:::

**Rešitev:**

1. We isolate the root so that squaring removes it: the equation becomes $\sqrt{x + 1} = x - 5$.
2. Conditions: $x + 1 \ge 0$ and $x - 5 \ge 0$. Together they give $x \ge 5$.
3. We square, using the formula for the square of a difference on the right: the equation $x + 1 = x^2 - 10x + 25$.
4. We rearrange to the equation $x^2 - 11x + 24 = 0$ and factorise: $(x - 3)(x - 8) = 0$, so $x = 3$ or $x = 8$.
5. The number $3$ does not satisfy the condition $x \ge 5$, so it drops out. Check for $8$: $8 - \sqrt{9} = 5$, it fits.
6. Answer: the equation has one solution, $x = 8$.

### Example 2: two roots, squaring twice

Solve the equation $\sqrt{3x + 1} - \sqrt{x + 4} = 1$.

**Podatki:** equation $\sqrt{3x + 1} - \sqrt{x + 4} = 1$
**Iščemo:** all real solutions $x$

:::formula
$(p + q)^2 = p^2 + 2pq + q^2$ and $\left(\sqrt{A}\right)^2 = A$ for $A \ge 0$
:::

**Rešitev:**

1. Both roots must exist: $3x + 1 \ge 0$ and $x + 4 \ge 0$, so $x \ge -\dfrac{1}{3}$.
2. We isolate the first root so that it is on its own on the left: the equation $\sqrt{3x + 1} = 1 + \sqrt{x + 4}$. The right side is positive, so no new condition arises.
3. We square; there is a sum on the right, so we get a double product: the equation $3x + 1 = 1 + 2\sqrt{x + 4} + x + 4$.
4. We rearrange to $2x - 4 = 2\sqrt{x + 4}$ and divide by $2$ so that the second root is left on its own: the equation $x - 2 = \sqrt{x + 4}$. A new condition: $x - 2 \ge 0$, so $x \ge 2$.
5. We square once more: the equation $x^2 - 4x + 4 = x + 4$, rearranged $x^2 - 5x = 0$, factorised $x(x - 5) = 0$. The candidates are $x = 0$ and $x = 5$.
6. The number $0$ does not satisfy the condition $x \ge 2$. The check for $0$ confirms this: $\sqrt{1} - \sqrt{4} = -1$, not $1$. Check for $5$: $\sqrt{16} - \sqrt{9} = 1$, it fits.
7. Answer: the solution is $x = 5$.

### Example 3 (harder): a patient's body surface area

A patient is $180\,\mathrm{cm}$ tall. a) At what mass would the patient's body surface area by the Mosteller formula be $1.8\,\mathrm{m^2}$? b) Another patient of the same height has a surface area $10\,\%$ larger. By what percentage is this patient's mass larger?

**Podatki:** $h = 180\,\mathrm{cm}$, $S_1 = 1.8\,\mathrm{m^2}$, $S_2$ is $10\,\%$ larger than $S_1$
**Iščemo:** the mass $m_1$, the mass $m_2$ and by what percentage $m_2$ is larger than $m_1$

:::formula
$S = \sqrt{\dfrac{h \cdot m}{3600}}$, after squaring $m = \dfrac{3600\,S^2}{h}$
:::

**Rešitev:**

1. Conditions: the right side $1.8$ is positive, and the radicand is positive for every mass $m > 0$.
2. We square to get rid of the root: $\dfrac{180 \cdot m_1}{3600} = 1.8^2$, so $\dfrac{m_1}{20} = 3.24$.
3. So $m_1 = 20 \cdot 3.24 = 64.8\,\mathrm{kg}$. Check: $\dfrac{180 \cdot 64.8}{3600} = 3.24$ and $\sqrt{3.24} = 1.8$, it fits.
4. The second surface area: $S_2 = 1.1 \cdot 1.8 = 1.98\,\mathrm{m^2}$. In the same way as before, $m_2 = 20 \cdot 1.98^2 = 78.408\,\mathrm{kg}$, which is approximately $78.4\,\mathrm{kg}$.
5. The ratio of the masses: because $m = 20\,S^2$, we have $\dfrac{m_2}{m_1} = \left(\dfrac{S_2}{S_1}\right)^2 = 1.1^2 = 1.21$. The mass is $21\,\%$ larger, the surface area only $10\,\%$ larger.
6. Explanation of the result: the mass is under the root, so when the surface area increases, the mass increases by the square of the factor. Squaring a negative surface area $-1.8$ would give the same mass, but there is no negative surface area. The condition $S \ge 0$ rules out such an “answer”.
7. Answer: the patient would have a mass of $64.8\,\mathrm{kg}$; with a surface area of $1.98\,\mathrm{m^2}$ the mass is about $78.4\,\mathrm{kg}$, which is $21\,\%$ more.

### Example 4: your turn

Solve the equation $\sqrt{5 - x} = x + 1$.

**Podatki:** equation $\sqrt{5 - x} = x + 1$
**Iščemo:** all real solutions $x$

:::formula
The equation $\sqrt{A} = B$: conditions $A \ge 0$ and $B \ge 0$, then we square to get $A = B^2$.
:::

**Rešitev:**

1. The root is already isolated. Conditions: $5 - x \ge 0$ and $x + 1 \ge 0$, so $-1 \le x \le 5$.
2. We square: the equation $5 - x = x^2 + 2x + 1$, rearranged $x^2 + 3x - 4 = 0$.
3. We factorise: $(x + 4)(x - 1) = 0$. The candidates are $x = -4$ and $x = 1$.
4. Your turn: which candidate is a solution? Justify it with the conditions and with a check.

:::premisli
Which candidate remains?
---
$x = 1$ remains. Check: $\sqrt{4} = 2$ and $1 + 1 = 2$. The candidate $x = -4$ does not satisfy the condition $x \ge -1$: the left side would be $\sqrt{9} = 3$, the right $-3$. It is an extraneous solution.
:::

## Pogoste napake

- **Squaring term by term.** From $\sqrt{x + 1} + 2 = x$ a student writes $x + 1 + 4 = x^2$ (wrong). You do not square a sum term by term, because the double product is missing. First isolate the root, $\sqrt{x + 1} = x - 2$, and only then square. The same goes for the second squaring: $\left(1 + \sqrt{x + 4}\right)^2$ has the term $2\sqrt{x + 4}$.
- **No check.** “I solved the equation, the solutions are $3$ and $-2$.” Squaring adds candidates, so for $\sqrt{x + 6} = x$ only $3$ remains. Verify every candidate in the original equation or with the conditions.
- **You check only whether the root exists.** The condition $A \ge 0$ is not enough: for $x = -2$ we have $x + 6 = 4 \ge 0$, and yet $-2$ is not a solution. A root is non-negative, so the other side must be non-negative too, $B \ge 0$.
- **A forgotten $\pm$ or a wrong sign in $x^n = a$.** The equation $x^4 = 16$ has not only the solution $2$ but also $-2$. On the other hand, $x^3 = -27$ has the solution $-3$: an odd root of a negative number exists.

## Povzetek

- An **irrational equation** has the unknown under a root.
- You solve it by isolating the root and squaring both sides.
- **Conditions** for $\sqrt{A} = B$: $A \ge 0$ and $B \ge 0$, since a root is non-negative.
- **Squaring** is not an equivalent transformation: from $a^2 = b^2$ it follows that $a = b$ or $a = -b$.
- So it can add **extraneous solutions**; a check in the original equation is compulsory.
- On the graph an extraneous solution is an intersection with the mirror curve $y = -\sqrt{A}$.
- Two roots: isolate one, square, isolate the other, square once more; watch out for the double product.

**The equation** $x^n = a$:

| $n$ | $a$ | Solution |
|:-:|:-:|:-:|
| odd | any | $x = \sqrt[n]{a}$ |
| even | $a > 0$ | $x = \pm\sqrt[n]{a}$ |
| even | $a < 0$ | no real solution |

You get the same by factorising.

- In a word problem explain the result: a candidate that makes no sense (a negative surface area) drops out.

## Ponovitev

**Formule**
- $\sqrt{A} = B$: conditions $A \ge 0$ and $B \ge 0$ (learn by heart)
- $\sqrt{A} = B \;\Rightarrow\; A = B^2$, then a check (learn by heart)
- $(p + q)^2 = p^2 + 2pq + q^2$ (learn by heart)
- $x^n = a$, odd $n$: $x = \sqrt[n]{a}$ (learn by heart)
- $x^n = a$, even $n$, $a > 0$: $x = \pm\sqrt[n]{a}$ (learn by heart)

**Postopek**
1. Isolate the root on one side of the equation.
2. Write down the conditions $A \ge 0$ and $B \ge 0$.
3. Square both sides and solve the resulting equation.
4. If there are two roots, isolate the second root and square once more.
5. Verify every candidate in the original equation.

**Pazi na**
- Do not square term by term: first isolate the root, and in the square of a sum do not forget the double product.
- Squaring adds extraneous solutions, so a check is compulsory.
- The condition $A \ge 0$ is not enough: the other side must be $B \ge 0$ too.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

Solve the equation $(x - 1)^4 = 625$ in the real numbers. Use factorising to justify that there are no other real solutions.

**Rešitev:**

1. The exponent $4$ is even and $625 > 0$, so $x - 1 = \sqrt[4]{625} = 5$ or $x - 1 = -\sqrt[4]{625} = -5$.
2. From this $x = 6$ or $x = -4$.
3. We factorise with the difference of squares. With the notation $u = (x - 1)^2$ we have $u^2 - 625 = (u - 25)(u + 25)$, and the first factor is again a difference of squares: $(x - 1)^2 - 25 = (x - 6)(x + 4)$. So $(x - 1)^4 - 625 = (x - 6)(x + 4)\left((x - 1)^2 + 25\right)$. The factor $(x - 1)^2 + 25 \ge 25$ is never zero, so there are no other real solutions.
4. Answer: $x = 6$ or $x = -4$.

**Točkovanje:** 1 mark for $x - 1 = 5$ or $x - 1 = -5$ (both signs), 1 mark for $x = 6$ and $x = -4$, 1 mark for factorising with a justification that the factor $(x - 1)^2 + 25$ is never zero.

### Task 2 (Higher Level): shorter structured question, 6 marks, Paper 1 (no calculator)

Solve the equations in the real numbers:

a) $\sqrt[3]{x^2 - 9} = -2$ (3 marks)
b) $\sqrt{x^2 - 9} = -2$ (1 mark)
c) $\sqrt{x^2 - 9} = x - 1$ (2 marks)

**Rešitev:**

1. a) A cube root exists for every real number, and cubing is an equivalent transformation, because from $a^3 = b^3$ it follows that $a = b$. We cube: $x^2 - 9 = (-2)^3 = -8$.
2. a) From this $x^2 = 1$, so $x = 1$ or $x = -1$.
3. a) Check: for both we have $x^2 - 9 = -8$ and $\sqrt[3]{-8} = -2$. Both numbers are solutions.
4. b) A square root is always non-negative, so it cannot equal $-2$. The equation has no solution. (Squaring would give the candidates $x = \pm\sqrt{13}$, which the check eliminates.)
5. c) Conditions: $x^2 - 9 \ge 0$ and $x - 1 \ge 0$; together they give $x \ge 3$.
6. c) We square: $x^2 - 9 = x^2 - 2x + 1$, so $2x = 10$ and $x = 5$. The number $5$ satisfies the condition; check: $\sqrt{25 - 9} = \sqrt{16} = 4 = 5 - 1$.
7. Answer: a) $x = 1$ or $x = -1$; b) the equation has no real solution; c) $x = 5$.

**Točkovanje:** a) 1 mark for cubing to get $x^2 - 9 = -8$, 1 mark for $x = \pm 1$, 1 mark for justifying that both numbers are solutions (a check or the equivalence of cubing); b) 1 mark for justifying that there is no solution; c) 1 mark for the condition and the equation $2x = 10$ after squaring, 1 mark for $x = 5$ with a check.

### Task 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The functions $f(x) = \sqrt{x + 5}$ and $g(x) = 1 + \sqrt{x - 2}$ are given.

a) Write down the domains of the functions $f$ and $g$ and the interval on which both are defined. (2 marks)
b) Calculate the coordinates of the intersection of the graphs of the functions $f$ and $g$. (5 marks)
c) Calculate the intersection of the graph of the function $f$ with the line $y = x - 1$. Explain why you eliminate one of the candidates. (3 marks)

**Rešitev:**

1. a) The radicands must be non-negative: $x + 5 \ge 0$ gives $D_f = [-5, \infty)$, $x - 2 \ge 0$ gives $D_g = [2, \infty)$.
2. a) Both functions are defined on the intersection $[2, \infty)$.
3. b) We solve $\sqrt{x + 5} = 1 + \sqrt{x - 2}$ for $x \ge 2$. The first root is isolated and the right side is positive, so no new condition arises.
4. b) We square, using the formula for the square of a sum on the right: $x + 5 = 1 + 2\sqrt{x - 2} + x - 2$, rearranged $6 = 2\sqrt{x - 2}$, that is, $\sqrt{x - 2} = 3$.
5. b) We square once more: $x - 2 = 9$, so $x = 11$.
6. b) $f(11) = \sqrt{16} = 4$ and $g(11) = 1 + \sqrt{9} = 4$; the check agrees. The intersection is $P(11, 4)$.
7. c) We solve $\sqrt{x + 5} = x - 1$. Conditions: $x + 5 \ge 0$ and $x - 1 \ge 0$, together $x \ge 1$.
8. c) We square: $x + 5 = x^2 - 2x + 1$, rearranged $x^2 - 3x - 4 = 0$, factorised $(x - 4)(x + 1) = 0$. The candidates are $x = 4$ and $x = -1$.
9. c) The candidate $-1$ does not satisfy the condition $x \ge 1$: for it $\sqrt{4} = 2$, but the right side is $-2$. It is the intersection of the line with the curve $y = -\sqrt{x + 5}$, so it is an extraneous solution. For $x = 4$ we have $\sqrt{9} = 3 = 4 - 1$.
10. Answer: $D_f = [-5, \infty)$, $D_g = [2, \infty)$, both are defined on $[2, \infty)$; the graphs of $f$ and $g$ cross at $P(11, 4)$; the graph of $f$ crosses the line $y = x - 1$ at the point $(4, 3)$, and the candidate $x = -1$ is extraneous.

**Točkovanje:** a) 1 mark for $D_f$ and $D_g$, 1 mark for the interval $[2, \infty)$; b) 1 mark for the equation with the condition $x \ge 2$, 1 mark for the correct first squaring with the double product, 1 mark for $\sqrt{x - 2} = 3$, 1 mark for $x = 11$, 1 mark for the y-coordinate $4$ (the intersection $P(11, 4)$); c) 1 mark for the quadratic equation $x^2 - 3x - 4 = 0$, 1 mark for the candidates $4$ and $-1$, 1 mark for eliminating $-1$ with a justification and the intersection $(4, 3)$.

### Oral question 1

:::premisli
(Higher Level) Explain why we can get extraneous solutions when solving an irrational equation by squaring, and how we eliminate them.
---
From $a = b$ it always follows that $a^2 = b^2$, but from $a^2 = b^2$ only that $a = b$ or $a = -b$. So squaring is not an equivalent transformation: it does not lose solutions, but it can add new ones. The equation $A = B^2$, which we get from $\sqrt{A} = B$, is also satisfied by the solutions of the equation $-\sqrt{A} = B$, so the solutions of the equation $A = B^2$ are only candidates. We eliminate extraneous solutions with the condition $B \ge 0$ or with a check in the original equation.
:::

### Oral question 2

:::premisli
(Higher Level) Give an example of an irrational equation with no real solution for which squaring still gives a candidate, and explain why this candidate is not a solution.
---
An example is the equation $\sqrt{2x + 1} = -x - 1$. After squaring we get $2x + 1 = x^2 + 2x + 1$, so $x^2 = 0$ and the candidate $x = 0$. The check gives $\sqrt{1} = 1$ on the left side and $-1$ on the right, so $0$ is not a solution. The conditions $2x + 1 \ge 0$ and $-x - 1 \ge 0$ alone already require $x \ge -\frac{1}{2}$ and $x \le -1$, which exclude each other, so the equation has no solution.
:::

### Oral question 3

:::premisli
Compare solving the equation $x^n = a$ by taking roots and by factorising, and explain how many real solutions it has depending on $n$ and $a$.
---
For odd $n$ the equation has one solution $x = \sqrt[n]{a}$, also for negative $a$. For even $n$ and $a > 0$ it has two solutions $x = \pm\sqrt[n]{a}$, for $a = 0$ only the solution $x = 0$, and for even $n$ and $a < 0$ there is no real solution. When factorising we move everything to the left side, for example $x^4 - 81 = (x^2 - 9)(x^2 + 9) = (x - 3)(x + 3)(x^2 + 9)$. The factor $x^2 + 9$ is never zero, so the solutions are $3$ and $-3$, the same as by taking roots, $x = \pm\sqrt[4]{81}$. Factorising shows why an even power has two solutions: the difference of squares gives the factors $x - 3$ and $x + 3$.
:::

## Drugače: Z analogijo

Think of a **screening test** in healthcare. The test catches everyone who is ill, but along with them it sometimes also flags healthy people (false positives). So every positive result is also verified by a confirmatory test.

Squaring is the screening test. It does not miss any true solution, but it can also return extraneous ones. The check in the original equation is the confirmatory test: it verifies each candidate separately. If you left out the confirmatory test, you would be “treating” people who are not ill. If you leave out the check, you write down a solution that does not solve the equation.

The analogy has a limit: a screening test can also miss a patient. Squaring never loses a true solution, since from $a = b$ it always follows that $a^2 = b^2$.

## Drugače: Bolj natančno

The equation $\sqrt{A} = B$ is **equivalent** to the system “$A = B^2$ and $B \ge 0$”. The condition $A \ge 0$ is then already satisfied, because $A = B^2 \ge 0$. So in the verification it is above all the sign of the other side that decides.

With an odd root it is different. The function $x \mapsto x^3$ is increasing, so from $a^3 = b^3$ it follows that $a = b$. Cubing *is* an equivalent transformation and does not bring extraneous solutions. Example: the equation $\sqrt[3]{x - 1} = -2$ after cubing gives $x - 1 = -8$, so $x = -7$. Check: $\sqrt[3]{-8} = -2$.

You can also write roots as powers: the equation $(x + 6)^{\frac{1}{2}} = x$ is the same as the equation in the explanation and has the same solution $x = 3$. A power with a rational exponent is defined only for a non-negative base, so the conditions stay the same.

## Preveri se

? A nurse wrote down equations with an unknown mass $m$ for three patients. Which of them is an irrational equation?
- $\sqrt{2} \cdot m = 90$
~ The root is only on the number $2$, which is a coefficient. The unknown $m$ is not under a root, so this is a linear equation.
- $m^2 = 4900$
~ You solve this equation by taking a root, but the unknown is not under a root. An irrational equation is one in which the unknown is under a root.
+ $\sqrt{\dfrac{170 \cdot m}{3600}} = 1.9$
- $m = \sqrt{5000}$
~ There is a root only in the value of the solution. The solution is an irrational number, but the equation is not irrational, because $m$ is not under a root.
> An irrational equation has the unknown under a root. That is true only for the Mosteller equation.

? Put the steps for solving an equation with a root in the right order.
1. You isolate the root on one side of the equation.
2. You write down the conditions: the radicand and the other side are non-negative.
3. You square both sides.
4. You solve the resulting equation without a root.
5. You verify the candidates with the conditions and a check in the original equation.
> Without isolating, squaring does not remove the root. The check is at the end because squaring can add extraneous solutions.

? What happens if you only square and solve the equation $\sqrt{x + 2} = x$, without a check? Use the picture to help you.
:::risba graf
opis: The solid blue curve is the graph of y = √(x + 2), the dashed grey one is y = −√(x + 2), the orange line is y = x. The solid curve crosses the line at the point (2, 2), the dashed one at the point (−1, −1).
x: -3 .. 4 | 1 | x
y: -3 .. 4 | 1 | y
enako: da
f: sqrt(x+2) | modra | -2 .. 4
f: -sqrt(x+2) | siva črtkano | -2 .. 4
f: x | oranžna | -3 .. 4
točka: 2; 2 | (2, 2) | nad levo | modra
točka: -1; -1 | (−1, −1) | desno | siva
:::
+ You get $x = 2$ and $x = -1$; the number $-1$ is an extraneous solution from the dashed curve.
- You get only $x = 2$, because squaring does not add anything.
~ Squaring does not distinguish $\sqrt{x + 2}$ from $-\sqrt{x + 2}$, so you also get the intersection of the line with the dashed curve.
- You get $x = 2$ and $x = -1$; both are solutions, because $x + 2 \ge 0$ for both.
~ The radicand really is non-negative, but for $x = -1$ the right side is negative: $\sqrt{1} = 1$, not $-1$.
- You lose the solution $x = 2$.
~ Squaring does not lose solutions, it can only add them. From $2 = 2$ it follows that $4 = 4$.
> After squaring you get the equation $x + 2 = x^2$ with the candidates $2$ and $-1$. In the picture $-1$ is the intersection with the dashed curve, so the check eliminates it.

? (no calculator) Solve the equation $\sqrt{2x + 7} = x + 2$. Enter the solution.
= 1 | 0
~ -3 | The number $-3$ is an extraneous solution: the right side is $-1$, but the root is $\sqrt{1} = 1$. Do a check or test the condition $x + 2 \ge 0$.
> Squaring gives the equation $x^2 + 2x - 3 = 0$, factorised $(x + 3)(x - 1) = 0$. The condition $x \ge -2$ eliminates $-3$. Check for $1$: $\sqrt{9} = 3 = 1 + 2$.

? A patient is $160\,\mathrm{cm}$ tall, and her body surface area by the Mosteller formula $S = \sqrt{\dfrac{h \cdot m}{3600}}$ is $1.6\,\mathrm{m^2}$. What is her mass in kilograms?
= 57.6 kg | 0.1
~ 36 | You forgot to square the surface area: you square both sides, so on the right there is $1.6^2 = 2.56$, not $1.6$.
~ 28.5 | You took the square root of the surface area instead of squaring it. You remove a root by squaring.
> We square: $\dfrac{160 \cdot m}{3600} = 2.56$, so $m = \dfrac{3600 \cdot 2.56}{160} = 57.6\,\mathrm{kg}$.

:::simboli
S | body surface area | S = \sqrt{\dfrac{h \cdot m}{3600}} | m^2 | Mosteller estimate
S_1, S_2 | surface areas of the first and second patients | | m^2
h | body height | | cm
m | body mass | m = \dfrac{3600\,S^2}{h} | kg
m_1, m_2 | masses of the first and second patients | | kg
x | unknown | | |
A | radicand (expression under the root) | | | condition $A \ge 0$
B | expression on the other side of the equation | | | condition $B \ge 0$
p, q | terms of the sum that we square | | |
n | exponent in the equation $x^n = a$ | | | a natural number
a | right side of the equation $x^n = a$; in the rules (e.g. $a^2 = b^2$) any number | | |
f | root function | f(x) = \sqrt{x + 5} |
g | root function shifted upwards | g(x) = 1 + \sqrt{x - 2} |
:::

<<RACUN
resi: sqrt(x+6)=x | x | 3
resi: x^2-x-6=0 | x | -2, 3
resi: x-sqrt(x+1)=5 | x | 8
resi: sqrt(3*x+1)-sqrt(x+4)=1 | x | 5
resi: x-2=sqrt(x+4) | x | 5
resi: sqrt(180*m/3600)=1.8 | m | 64.8
resi: sqrt(180*m/3600)=1.98 | m | 78.408
vrednost: 1.1^2 | 1.21
resi: sqrt(5-x)=x+1 | x | 1
resi: x^3=8 | x | 2
resi: x^4=16 | x | -2, 2
enako: (x-2)*(x^2+2*x+4) | x^3-8
resi: sqrt(x+2)=x | x | 2
resi: sqrt(2*x+7)=x+2 | x | 1
resi: sqrt(160*m/3600)=1.6 | m | 57.6
resi: x-1=(-2)^3 | x | -7
resi: (x-1)^4=625 | x | -4, 6
enako: ((x-1)^2-25)*((x-1)^2+25) | (x-1)^4-625
enako: (x-6)*(x+4) | (x-1)^2-25
resi: x^2-9=(-2)^3 | x | -1, 1
resi: sqrt(x^2-9)=-2 | x | none
resi: x^2-9=4 | x | -sqrt(13), sqrt(13)
resi: sqrt(x^2-9)=x-1 | x | 5
resi: sqrt(x+5)=1+sqrt(x-2) | x | 11
vrednost: sqrt(11+5) | 4
vrednost: 1+sqrt(11-2) | 4
resi: sqrt(x+5)=x-1 | x | 4
resi: x^2-3*x-4=0 | x | -1, 4
resi: sqrt(2*x+1)=-x-1 | x | none
resi: x^4=81 | x | -3, 3
enako: (x-3)*(x+3)*(x^2+9) | x^4-81
>>
