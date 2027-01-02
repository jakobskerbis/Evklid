---
izvirnik: 29b9d5ccc698
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

All the mathematical analysis you will meet in the first year stands on the **real numbers**. Concepts such as limit, continuity, derivative and integral work because the real numbers have no “holes”: every sequence whose terms bunch together has a limit among the real numbers. It is therefore right to take a closer look at what the real numbers are and which of their properties we use.

But the real numbers are not enough to solve every equation. The equation $x^2 + 1 = 0$ has no real solution. When we add the number $i$ with the property $i^2 = -1$, we get the **complex numbers**, in which every polynomial equation has a solution. Complex numbers are not just a mathematical curiosity: they give an elegant description of oscillations, waves, alternating current, solutions of differential equations and quantum mechanics. Engineers use them to calculate impedance, and chemists meet them in wave functions and spectroscopy.

The path leads from real to complex numbers; by the end you will know:

- the properties of the real numbers that we need in analysis,
- **calculating with complex numbers** in algebraic form,
- the **polar form** of a complex number and **Euler's formula**,
- calculating powers and **$n$-th roots** of complex numbers.

## Razlaga

**1. Number sets.** We extend the natural numbers $\mathbb{N} = \{1, 2, 3, \dots\}$ with zero and the negative numbers to the integers $\mathbb{Z}$, then with fractions to the rational numbers $\mathbb{Q} = \{\frac{p}{q} : p \in \mathbb{Z},\ q \in \mathbb{N}\}$. Rational numbers have a finite or recurring decimal expansion. Numbers such as $\sqrt{2}$, $\pi$ and $e$ are not rational (they are **irrational**); together with the rational numbers they form the **real numbers** $\mathbb{R}$. We have $\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R} \subset \mathbb{C}$.

**Proposition.** $\sqrt{2}$ is not a rational number. *Proof (by contradiction).* Suppose that $\sqrt{2} = \frac{p}{q}$ with the fraction in lowest terms ($p, q \in \mathbb{N}$ coprime). Then $p^2 = 2q^2$, so $p^2$ is even and therefore $p$ is even too (the square of an odd number is odd). We write $p = 2m$ and get $4m^2 = 2q^2$, so $q^2 = 2m^2$ and $q$ is even as well. The numbers $p$ and $q$ are both even, which contradicts the fraction being in lowest terms. $\square$

**2. Properties of the real numbers.** The real numbers are an **ordered field**: we add, multiply, subtract and divide (except by $0$) by the familiar rules; in addition, for any two numbers $a < b$, $a = b$ or $a > b$, and the order is compatible with the arithmetic operations. The key additional property is **completeness**.

**Definition.** Let $A \subseteq \mathbb{R}$ be non-empty. The number $M$ is an **upper bound** of the set $A$ if $a \le M$ for every $a \in A$; the set is **bounded above** if it has some upper bound. The number $s$ is the **least upper bound** or **supremum**, $s = \sup A$, if
(i) $s$ is an upper bound of the set $A$ and
(ii) for every $\varepsilon > 0$ there is an $a \in A$ with $a > s - \varepsilon$ (no smaller number is an upper bound).
If $\sup A$ belongs to $A$, it is the **maximum**. We define the **infimum** (greatest lower bound) and the minimum analogously. Example: $\sup\,(0, 1) = 1$, but the interval $(0, 1)$ has no maximum.

**Supremum axiom (completeness).** Every non-empty set of real numbers that is bounded above has a supremum in $\mathbb{R}$. The rational numbers do not have this property: the set $\{x \in \mathbb{Q} : x^2 < 2\}$ is bounded above (by $2$), but its supremum in $\mathbb{R}$ is the irrational number $\sqrt{2}$. Every rational upper bound $q$ is therefore greater than $\sqrt{2}$, and between $\sqrt{2}$ and $q$ there is a smaller rational number that is also an upper bound; so there is no least rational upper bound.

The **absolute value** is $|x| = x$ for $x \ge 0$ and $|x| = -x$ for $x < 0$; $|x|$ is the distance of the number $x$ from $0$, and $|a - b|$ is the distance between $a$ and $b$. The **triangle inequality** holds: $|a + b| \le |a| + |b|$. *Proof:* we add $-|a| \le a \le |a|$ and $-|b| \le b \le |b|$ to get $-(|a| + |b|) \le a + b \le |a| + |b|$, which is exactly $|a + b| \le |a| + |b|$. The inequality $|x - a| < r$ is satisfied exactly by the numbers in the interval $(a - r, a + r)$; this is a **neighbourhood** of the point $a$.

**3. Complex numbers.** The **imaginary unit** $i$ is a number with the property $i^2 = -1$. A **complex number** in **algebraic form** is

$$z = a + bi, \qquad a, b \in \mathbb{R}.$$

The number $a = \operatorname{Re} z$ is the **real part**, and $b = \operatorname{Im} z$ is the **imaginary part** (a real number, without $i$). Two complex numbers are equal if their real parts are equal and their imaginary parts are equal. The set of all complex numbers is denoted by $\mathbb{C}$. In electrical engineering the imaginary unit is often written as $j$, because $i$ is reserved for current.

**Arithmetic operations.** We calculate as with binomials and use $i^2 = -1$:

- $(a + bi) \pm (c + di) = (a \pm c) + (b \pm d)i$,
- $(a + bi)(c + di) = (ac - bd) + (ad + bc)i$.

The powers of the unit repeat with period $4$: $i^1 = i$, $i^2 = -1$, $i^3 = -i$, $i^4 = 1$.

The **conjugate** of $z = a + bi$ is $\bar z = a - bi$. We have $z \bar z = a^2 + b^2$, which is real and non-negative. The **absolute value** (modulus) is $|z| = \sqrt{a^2 + b^2} = \sqrt{z \bar z}$. For all $z, w \in \mathbb{C}$

$$\overline{z \pm w} = \bar z \pm \bar w, \qquad \overline{zw} = \bar z\,\bar w, \qquad |zw| = |z|\,|w|, \qquad \operatorname{Re} z = \frac{z + \bar z}{2}, \qquad \operatorname{Im} z = \frac{z - \bar z}{2i}.$$

We check the rule $\overline{zw} = \bar z\,\bar w$ by writing it out: for $z = a + bi$, $w = c + di$ both sides equal $(ac - bd) - (ad + bc)i$. This gives $|zw|^2 = zw\,\overline{zw} = z\bar z\,w\bar w = |z|^2|w|^2$. To **divide**, we multiply the numerator and the denominator by the conjugate of the denominator:

$$\frac{a + bi}{c + di} = \frac{(a + bi)(c - di)}{c^2 + d^2}.$$

**The complex plane.** We represent the number $z = a + bi$ by the point $(a, b)$ in the **complex (Gaussian) plane**: the horizontal axis is real, the vertical one imaginary. Addition corresponds to addition of vectors, conjugation to reflection in the real axis, and $|z|$ to the distance from the origin.

**Sets in the complex plane.** Since $|z - w|$ is the distance between the points $z$ and $w$, we can describe shapes with equations and inequalities. The equation $|z - i| = 2$ describes a circle with centre at the point $i$ and radius $2$, while the inequality $|z - i| < 2$ describes the interior of this circle. The equation $|z - 1| = |z + 1|$ describes the points equidistant from $1$ and $-1$, that is, the imaginary axis. The condition $\operatorname{Re} z > 0$ means the right half-plane. This geometric view often saves a long calculation.

**4. Polar form.** The point $(a, b)$ can also be given by the distance $r = |z|$ from the origin and the angle $\varphi$ that the line segment from the origin to $z$ makes with the positive real axis. The angle $\varphi$ is the **argument** of the number $z$, $\varphi = \arg z$. Since $a = r\cos\varphi$ and $b = r\sin\varphi$, we have

$$z = r(\cos\varphi + i\sin\varphi).$$

The argument is determined up to a multiple of $2\pi$; we choose the **principal value** in the interval $(-\pi, \pi]$ or $[0, 2\pi)$. We calculate it from $\cos\varphi = \frac{a}{r}$, $\sin\varphi = \frac{b}{r}$. The formula $\tan\varphi = \frac{b}{a}$ alone is not enough: we must determine the quadrant from the signs of $a$ and $b$.

**5. Euler's formula.** For every real $\varphi$

$$e^{i\varphi} = \cos\varphi + i\sin\varphi.$$

So the polar form is, more briefly, $z = r e^{i\varphi}$ (exponential form). For $\varphi = \pi$ we get the famous identity $e^{i\pi} + 1 = 0$. The number $e^{i\varphi}$ lies on the unit circle; as $\varphi$ increases, it circles around the origin.

**Multiplication and division in polar form.** From the rules for powers it follows that

$$r_1 e^{i\varphi_1} \cdot r_2 e^{i\varphi_2} = r_1 r_2\, e^{i(\varphi_1 + \varphi_2)}, \qquad \frac{r_1 e^{i\varphi_1}}{r_2 e^{i\varphi_2}} = \frac{r_1}{r_2}\, e^{i(\varphi_1 - \varphi_2)}.$$

In multiplication the absolute values are multiplied and the arguments are added. Multiplication by $i = e^{i\pi/2}$ is a rotation through $90^\circ$ in the positive direction.

:::premisli
What happens to the point $z$ if we multiply it by $-i$? And what if we multiply it by $i$ twice in a row?
---
$-i = e^{-i\pi/2}$, so this is a rotation through $90^\circ$ clockwise. Multiplying twice by $i$ is a rotation through $180^\circ$: the point goes to $-z$, which agrees with $i^2 = -1$.
:::

**6. Powers (de Moivre's formula).** **Theorem.** For $z = r(\cos\varphi + i\sin\varphi)$ and every natural number $n$

$$z^n = r^n e^{in\varphi} = r^n(\cos n\varphi + i\sin n\varphi).$$

*Proof by induction.* For $n = 1$ the formula holds. If it holds for $n$, then by the multiplication rule (absolute values are multiplied, arguments are added) $z^{n+1} = z^n \cdot z = r^n r\,(\cos(n\varphi + \varphi) + i\sin(n\varphi + \varphi))$, which is the formula for $n + 1$. The formula also holds for integers $n$, since $z^{-1} = r^{-1}e^{-i\varphi}$ for $z \neq 0$.

**7. Roots.** **Theorem.** Let $z = r e^{i\varphi} \neq 0$ and $n \in \mathbb{N}$. Then the equation $w^n = z$ has exactly $n$ different solutions

$$w_k = \sqrt[n]{r}\, e^{i\frac{\varphi + 2k\pi}{n}}, \qquad k = 0, 1, \dots, n - 1.$$

*Derivation.* We look for $w = \rho e^{i\psi}$. From $\rho^n e^{in\psi} = re^{i\varphi}$ it follows that $\rho^n = r$ (equal absolute values) and $n\psi = \varphi + 2k\pi$ for some $k \in \mathbb{Z}$ (the arguments agree up to a multiple of $2\pi$). So $\rho = \sqrt[n]{r}$, $\psi = \frac{\varphi + 2k\pi}{n}$; $k$ and $k + n$ give the same number, while for $k = 0, 1, \dots, n - 1$ the arguments differ by less than $2\pi$, so these numbers are different; there are therefore exactly $n$ solutions.

All the roots lie on a circle with radius $\sqrt[n]{r}$ and form the vertices of a regular $n$-gon. In particular, the **$n$-th roots of unity** ($w^n = 1$) have arguments $\frac{2k\pi}{n}$.

:::premisli
Does the equation $w^4 = -1$ have any real solution? Where do its solutions lie?
---
It has no real solution, because the fourth power of a real number is non-negative. From $-1 = e^{i\pi}$ we get the arguments $\frac{\pi}{4} + \frac{k\pi}{2}$, that is $45^\circ$, $135^\circ$, $225^\circ$ and $315^\circ$: the vertices of a square on the unit circle, none of them on the axes.
:::

**8. Fundamental theorem of algebra.** **Theorem.** Every polynomial $p(z) = a_nz^n + \dots + a_1z + a_0$ of degree $n \ge 1$ with complex coefficients has at least one zero in $\mathbb{C}$. Corollary: $p(z) = a_n(z - z_1)(z - z_2)\cdots(z - z_n)$, where $z_1, \dots, z_n$ are the zeros, counted with multiplicity (when we find a zero $z_1$, we divide by $z - z_1$ and repeat with the polynomial of degree $n - 1$).

**Proposition.** If $p$ has real coefficients and $p(z_0) = 0$, then also $p(\bar z_0) = 0$. *Proof:* since conjugation is compatible with sums and products and $\bar a_k = a_k$, we have $p(\bar z_0) = \sum a_k\bar z_0^{\,k} = \overline{\sum a_kz_0^k} = \overline{p(z_0)} = \bar 0 = 0$. The non-real zeros of a real polynomial therefore occur in conjugate pairs, and a pair gives the real quadratic factor $(z - z_0)(z - \bar z_0) = z^2 - 2\operatorname{Re} z_0\, z + |z_0|^2$. A quadratic equation with a negative discriminant has the solutions $z = \frac{-b \pm i\sqrt{-D}}{2a}$; for example, $z^2 + 2z + 5 = 0$ has $D = -16$ and the solutions $z = -1 \pm 2i$.

## Rešeni primeri

### Example 1 (easier)

The numbers $z = 3 + 4i$ and $w = 1 - 2i$ are given. Calculate $z + w$, $z \cdot w$, $\frac{z}{w}$ and $|z|$.

**Podatki:** $z = 3 + 4i$, $w = 1 - 2i$
**Iščemo:** $z + w$, $zw$, $\frac{z}{w}$, $|z|$

:::formula
$(a + bi)(c + di) = (ac - bd) + (ad + bc)i$; $\dfrac{z}{w} = \dfrac{z \bar w}{|w|^2}$; $|a + bi| = \sqrt{a^2 + b^2}$.
:::

**Rešitev:**

1. Sum: $z + w = (3 + 1) + (4 - 2)i = 4 + 2i$.
2. Product: $zw = 3 - 6i + 4i - 8i^2 = 3 - 2i + 8 = 11 - 2i$.
3. Quotient: $\bar w = 1 + 2i$, $|w|^2 = 1 + 4 = 5$. Numerator: $(3 + 4i)(1 + 2i) = 3 + 6i + 4i + 8i^2 = -5 + 10i$. So $\frac{z}{w} = \frac{-5 + 10i}{5} = -1 + 2i$.
4. Check of the quotient: $(-1 + 2i)(1 - 2i) = -1 + 2i + 2i - 4i^2 = 3 + 4i = z$.
5. Absolute value: $|z| = \sqrt{9 + 16} = 5$.
6. Answer: $z + w = 4 + 2i$, $zw = 11 - 2i$, $\frac{z}{w} = -1 + 2i$, $|z| = 5$.

### Example 2

Write $z = 1 + i\sqrt{3}$ in polar and exponential form and calculate $z^6$.

**Podatki:** $z = 1 + i\sqrt{3}$, exponent $n = 6$
**Iščemo:** $r$, $\varphi$ and $z^6$

:::formula
$r = \sqrt{a^2 + b^2}$, $\cos\varphi = \dfrac{a}{r}$, $\sin\varphi = \dfrac{b}{r}$; de Moivre: $z^n = r^n e^{in\varphi}$.
:::

**Rešitev:**

1. $r = \sqrt{1 + 3} = 2$.
2. $\cos\varphi = \frac{1}{2}$, $\sin\varphi = \frac{\sqrt{3}}{2}$; both values are positive, so $\varphi$ is in the first quadrant: $\varphi = \frac{\pi}{3}$.
3. Polar form: $z = 2\left(\cos\frac{\pi}{3} + i\sin\frac{\pi}{3}\right) = 2e^{i\pi/3}$.
4. Power: $z^6 = 2^6 e^{i \cdot 6 \cdot \pi/3} = 64\, e^{2\pi i}$.
5. Since $e^{2\pi i} = \cos 2\pi + i\sin 2\pi = 1$, we have $z^6 = 64$.
6. Answer: $z = 2e^{i\pi/3}$ and $z^6 = 64$. The calculation with the binomial formula would be considerably longer.

### Example 3 (harder)

Solve the equation $z^3 = -8$ in complex numbers and draw the solutions in the complex plane. Factorise the polynomial $z^3 + 8$ into linear factors over $\mathbb{C}$ and into irreducible factors over $\mathbb{R}$, and calculate the area of the triangle whose vertices are the solutions.

**Podatki:** the equation $z^3 = -8$, degree $n = 3$, polynomial $z^3 + 8$
**Iščemo:** all three solutions $z_0$, $z_1$, $z_2$, the factorisation over $\mathbb{C}$ and over $\mathbb{R}$, the area $S$ of the triangle

:::formula
$w_k = \sqrt[n]{r}\, e^{i\frac{\varphi + 2k\pi}{n}}$, $k = 0, 1, \dots, n - 1$, where $z = r e^{i\varphi}$; $(z - z_0)(z - \bar z_0) = z^2 - 2\operatorname{Re} z_0\, z + |z_0|^2$; the area of an equilateral triangle with side $l$ is $S = \frac{\sqrt{3}}{4}l^2$.
:::

**Rešitev:**

1. The right-hand side in polar form: $-8$ lies on the negative real axis, so $r = 8$, $\varphi = \pi$, and therefore $-8 = 8e^{i\pi}$.
2. Absolute value of the solutions: $\sqrt[3]{8} = 2$.
3. $k = 0$: $z_0 = 2e^{i\pi/3} = 2\left(\frac{1}{2} + i\frac{\sqrt{3}}{2}\right) = 1 + i\sqrt{3}$.
4. $k = 1$: $z_1 = 2e^{i\pi} = -2$.
5. $k = 2$: $z_2 = 2e^{i5\pi/3} = 2\left(\frac{1}{2} - i\frac{\sqrt{3}}{2}\right) = 1 - i\sqrt{3}$.
6. Check: $(-2)^3 = -8$; from Example 2, $(1 + i\sqrt{3})^3 = 2^3 e^{i\pi} = -8$.
7. In the picture the solutions are the vertices of an equilateral triangle inscribed in a circle with radius $2$; $z_0$ and $z_2$ are a conjugate pair, as they must be for a real equation.
8. Factorisation over $\mathbb{C}$ (fundamental theorem of algebra, leading coefficient $1$): $z^3 + 8 = (z + 2)(z - 1 - i\sqrt{3})(z - 1 + i\sqrt{3})$.
9. Over $\mathbb{R}$ we combine the conjugate pair: $\operatorname{Re} z_0 = 1$, $|z_0|^2 = 4$, so $(z - z_0)(z - \bar z_0) = z^2 - 2z + 4$ and $z^3 + 8 = (z + 2)(z^2 - 2z + 4)$. The quadratic factor has discriminant $4 - 16 = -12 < 0$, so it is irreducible over $\mathbb{R}$. Check by expanding: $(z + 2)(z^2 - 2z + 4) = z^3 - 2z^2 + 4z + 2z^2 - 4z + 8 = z^3 + 8$ ✓.
10. Area: the side is $l = |z_0 - z_2| = |2i\sqrt{3}| = 2\sqrt{3}$, so $S = \frac{\sqrt{3}}{4} \cdot 12 = 3\sqrt{3} \approx 5.20$.
11. Answer: the solutions are $z_0 = 1 + i\sqrt{3}$, $z_1 = -2$ and $z_2 = 1 - i\sqrt{3}$; $z^3 + 8 = (z + 2)(z^2 - 2z + 4)$ over $\mathbb{R}$; the triangle has area $3\sqrt{3} \approx 5.20$.

## Pogoste napake

- **$\operatorname{Im}(a + bi) = bi$.** The imaginary part is the real number $b$, without $i$. For $z = 3 - 4i$ we have $\operatorname{Im} z = -4$.
- **$|a + bi| = a + b$ or $\sqrt{a^2 - b^2}$.** The correct formula is $\sqrt{a^2 + b^2}$. For $-5 + 12i$ we have $|z| = 13$.
- **Wrong quadrant of the argument.** For $z = -1 - i$ we have $\arctan\frac{-1}{-1} = \frac{\pi}{4}$, but the number lies in the third quadrant: $\arg z = -\frac{3\pi}{4}$ (or $\frac{5\pi}{4}$).
- **Forgotten roots.** The equation $z^4 = 16$ has not only the solutions $\pm 2$ but also $\pm 2i$. The equation $z^n = w$ always has $n$ different solutions when $w \neq 0$.
- **$\sqrt{-4}\sqrt{-9} = \sqrt{36} = 6$.** The rule $\sqrt{a}\sqrt{b} = \sqrt{ab}$ does not hold for complex numbers: $\sqrt{-4} = 2i$, $\sqrt{-9} = 3i$, and the product is $6i^2 = -6$.
- **Dividing without conjugating.** $\frac{1}{a + bi} \neq \frac{1}{a} + \frac{1}{bi}$. Multiply the numerator and the denominator by the conjugate of the denominator.
- **Ordering complex numbers by size.** The expression $2 + i < 3$ makes no sense; we can only compare absolute values.

## Povzetek

- $\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q} \subset \mathbb{R} \subset \mathbb{C}$; $\mathbb{R}$ is a complete ordered field (supremum axiom).
- $z = a + bi$, $i^2 = -1$, $\operatorname{Re} z = a$, $\operatorname{Im} z = b$, $\bar z = a - bi$, $|z| = \sqrt{a^2 + b^2}$, $z\bar z = |z|^2$.
- Division: multiply the numerator and the denominator by the conjugate of the denominator.
- Polar form: $z = r(\cos\varphi + i\sin\varphi) = re^{i\varphi}$; Euler's formula $e^{i\varphi} = \cos\varphi + i\sin\varphi$.
- In multiplication the absolute values are multiplied and the arguments added; $z^n = r^n e^{in\varphi}$.
- $n$-th roots: $\sqrt[n]{r}\, e^{i(\varphi + 2k\pi)/n}$, $k = 0, \dots, n - 1$; the vertices of a regular $n$-gon.

## Za izpit

You need to be able to state:

- the definition of an upper bound, the supremum and the infimum (both conditions) and the supremum axiom; the difference between a supremum and a maximum;
- the proof that $\sqrt{2}$ is not a rational number, and the proof of the triangle inequality;
- the properties of conjugation and of the absolute value of complex numbers ($\overline{zw} = \bar z\bar w$, $|zw| = |z||w|$);
- de Moivre's formula with a proof by induction, and the derivation of the formula for $n$-th roots;
- the fundamental theorem of algebra and the proof that the non-real zeros of a real polynomial occur in conjugate pairs.

### Task 1

Find all complex numbers $z$ for which $z^3 = 4\bar z$, and draw them in the complex plane. Then calculate $w = \dfrac{(1 + i)^{10}}{(1 - i\sqrt{3})^6}$ and write it in algebraic form.

**Rešitev:**

1. We take the absolute value of both sides: $|z|^3 = 4|\bar z| = 4|z|$, so $|z|\,(|z|^2 - 4) = 0$ and $|z| = 0$ or $|z| = 2$.
2. $|z| = 0$ gives the solution $z = 0$.
3. For $|z| = 2$ we write $z = 2e^{i\varphi}$, $\bar z = 2e^{-i\varphi}$: $8e^{3i\varphi} = 8e^{-i\varphi}$, so $e^{4i\varphi} = 1$.
4. Hence $4\varphi = 2k\pi$, $\varphi = \frac{k\pi}{2}$ for $k = 0, 1, 2, 3$ (other values of $k$ repeat the same numbers): $z = 2$, $2i$, $-2$, $-2i$.
5. Check for $z = 2i$: $(2i)^3 = -8i$ and $4 \cdot \overline{2i} = 4 \cdot (-2i) = -8i$ ✓.
6. Numerator: $1 + i = \sqrt{2}\,e^{i\pi/4}$, so $(1 + i)^{10} = (\sqrt{2})^{10}e^{i10\pi/4} = 32\,e^{i5\pi/2} = 32\,e^{i\pi/2} = 32i$.
7. Denominator: $|1 - i\sqrt{3}| = 2$, the number is in the fourth quadrant with argument $-\frac{\pi}{3}$, so $(1 - i\sqrt{3})^6 = 64\,e^{-2\pi i} = 64$.
8. $w = \frac{32i}{64} = \frac{i}{2}$.
9. Answer: the solutions of the equation are $0$, $2$, $2i$, $-2$ and $-2i$ (the origin and the vertices of a square on a circle with radius $2$); $w = \frac{1}{2}i$.

### Task 2

State precisely the definition of the supremum of a set $A \subseteq \mathbb{R}$. For the set $A = \left\{\frac{n}{n + 1} : n \in \mathbb{N}\right\}$ determine $\sup A$ and $\inf A$, and justify whether they are the maximum and the minimum, respectively. Also justify whether every non-empty subset of $\mathbb{Q}$ that is bounded above has a supremum in $\mathbb{Q}$.

**Rešitev:**

1. Definition: $s = \sup A$ if (i) $a \le s$ for every $a \in A$ and (ii) for every $\varepsilon > 0$ there is an $a \in A$ with $a > s - \varepsilon$.
2. Since $\frac{n}{n + 1} = 1 - \frac{1}{n + 1} < 1$, $1$ is an upper bound; condition (i) holds for $s = 1$.
3. Condition (ii): the inequality $1 - \frac{1}{n + 1} > 1 - \varepsilon$ is equivalent to $n + 1 > \frac{1}{\varepsilon}$, and such an $n \in \mathbb{N}$ exists (the natural numbers are not bounded above). So $\sup A = 1$.
4. The equation $\frac{n}{n + 1} = 1$ has no solution, so $1 \notin A$ and $A$ has no maximum.
5. The sequence is increasing: $\frac{n + 1}{n + 2} - \frac{n}{n + 1} = \frac{1}{(n + 1)(n + 2)} > 0$. The smallest element is $\frac{1}{2}$ at $n = 1$, so $\inf A = \min A = \frac{1}{2}$.
6. For $\mathbb{Q}$ the answer is no: $B = \{x \in \mathbb{Q} : x^2 < 2\}$ is non-empty and bounded above by $2$, and its supremum in $\mathbb{R}$ is $\sqrt{2}$, which is not rational. Every rational upper bound $q$ is therefore greater than $\sqrt{2}$, and between them there is a rational number $q' < q$ that is also an upper bound, so there is no least upper bound in $\mathbb{Q}$.
7. Answer: $\sup A = 1$ (not a maximum), $\inf A = \min A = \frac{1}{2}$; $\mathbb{Q}$ does not have the completeness property.

### Task 3

Prove that if a polynomial $p$ with real coefficients has a zero $z_0$, then $\bar z_0$ is also a zero, and justify why every real polynomial of odd degree has at least one real zero. Find all the zeros of the polynomial $p(z) = z^3 - 3z^2 + 7z - 5$, given that $1 + 2i$ is one of its zeros.

**Rešitev:**

1. Proof: $p(\bar z_0) = \sum_k a_k\bar z_0^{\,k} = \overline{\sum_k a_kz_0^k} = \overline{p(z_0)} = 0$, because $\bar a_k = a_k$, $\overline{z + w} = \bar z + \bar w$ and $\overline{zw} = \bar z\bar w$.
2. By the fundamental theorem of algebra a polynomial of degree $n$ has exactly $n$ zeros (with multiplicity). The non-real zeros occur in pairs $z_0, \bar z_0$, so there is an even number of them; for odd $n$ at least one zero must be real.
3. Check: $(1 + 2i)^2 = -3 + 4i$, $(1 + 2i)^3 = -11 - 2i$, so $p(1 + 2i) = -11 - 2i + 9 - 12i + 7 + 14i - 5 = 0$ ✓.
4. $1 - 2i$ is also a zero; their factor is $(z - 1 - 2i)(z - 1 + 2i) = z^2 - 2z + 5$.
5. Division: $p(z) = (z^2 - 2z + 5)(z - 1)$; expanding gives $z^3 - z^2 - 2z^2 + 2z + 5z - 5 = z^3 - 3z^2 + 7z - 5$ ✓.
6. Answer: the zeros are $1$, $1 + 2i$ and $1 - 2i$.

## Drugače: Na sliki

Draw the complex plane with the real axis horizontal and the imaginary axis vertical. The number $3 + 4i$ is the point $(3, 4)$; its distance from the origin is $5$ (a right-angled triangle with shorter sides $3$ and $4$). The conjugate $3 - 4i$ is its reflection in the real axis.

Multiplication by $i$ rotates the point through $90^\circ$ anticlockwise: $i(3 + 4i) = -4 + 3i$, so the point moves from the first quadrant to the second. Multiplication by $2e^{i\pi/3}$ rotates the point through $60^\circ$ and moves it to twice the distance from the origin.

The solutions of the equation $z^6 = 1$ are the vertices of a regular hexagon on the unit circle, with vertices at the angles $0^\circ$, $60^\circ$, $120^\circ$, $180^\circ$, $240^\circ$ and $300^\circ$. One vertex is always at $1$.

## Drugače: Uporaba v stroki

**Alternating current and impedance.** In a circuit with an alternating voltage, a resistor, a coil and a capacitor cause different phase shifts. Engineers combine them into the complex **impedance** $Z = R + iX$. For a resistor with $R = 30\,\Omega$ and a coil with reactance $X_L = 40\,\Omega$ we have $Z = (30 + 40i)\,\Omega$, its absolute value is $|Z| = 50\,\Omega$ and the phase angle $\varphi = \arctan\frac{40}{30} \approx 53.1^\circ$. At an rms voltage of $230\,\mathrm{V}$ a current of $\frac{230\,\mathrm{V}}{50\,\Omega} = 4.6\,\mathrm{A}$ flows, which lags behind the voltage by $53.1^\circ$.

**Electrochemical impedance spectroscopy.** In an electrochemistry laboratory (corrosion, batteries, sensors) we apply a small alternating voltage to an electrode and measure the complex impedance at different frequencies. A capacitor has impedance $Z_C = \frac{1}{i\omega C} = -\frac{i}{\omega C}$. For a double layer with $C = 10\,\mu\mathrm{F}$ at $f = 1\,\mathrm{kHz}$ we have $\omega = 2\pi f \approx 6283\,\mathrm{s^{-1}}$ and $|Z_C| \approx 15.9\,\Omega$; in series with an electrolyte resistance of $20\,\Omega$ we get $Z \approx (20 - 15.9i)\,\Omega$, $|Z| \approx 25.6\,\Omega$ and a phase angle of about $-38.5^\circ$. We plot the measurements in the complex plane (Nyquist plot) and read the equivalent circuit from the shape of the curve.

**Spectroscopy and Fourier analysis.** The signal in NMR and FTIR is a sum of oscillations $A\cos(\omega t + \delta)$, which we write as the real parts of $Ae^{i(\omega t + \delta)}$. The Fourier transform, which calculates the spectrum from the signal, works with complex exponentials; the absolute value gives the intensity, and the argument gives the phase, which we correct when processing the spectrum.

**Process dynamics.** In damped oscillation or in reactor control we get a characteristic equation, for example $\lambda^2 + 2\lambda + 5 = 0$ with the solutions $\lambda = -1 \pm 2i$. The real part $-1$ tells us how fast the oscillation dies away (a negative real part means a stable system), and the imaginary part $2$ gives the angular frequency of the oscillation.

## Drugače: Korak za korakom s številkami

Let us convert $z = -2 + 2i$ to polar form and calculate $z^4$.

1. **Absolute value.** $r = \sqrt{(-2)^2 + 2^2} = \sqrt{8} = 2\sqrt{2} \approx 2.828$.
2. **Quadrant.** The real part is negative and the imaginary part positive: the second quadrant.
3. **Argument.** $\cos\varphi = \frac{-2}{2\sqrt{2}} = -\frac{\sqrt{2}}{2}$, $\sin\varphi = \frac{\sqrt{2}}{2}$, so $\varphi = \frac{3\pi}{4}$ (that is $135^\circ$).
4. **Polar form.** $z = 2\sqrt{2}\, e^{i3\pi/4}$.
5. **Power.** $z^4 = (2\sqrt{2})^4 e^{i \cdot 3\pi} = 64\, e^{i3\pi}$.
6. **Simplification.** $e^{i3\pi} = e^{i\pi} = -1$, because the angle differs by $2\pi$. So $z^4 = -64$.
7. **Algebraic check.** $z^2 = (-2 + 2i)^2 = 4 - 8i + 4i^2 = -8i$, $z^4 = (-8i)^2 = 64i^2 = -64$.

## Drugače: Bolj natančno

**Construction of $\mathbb{C}$.** We can introduce the complex numbers without the “mysterious” $i$: they are ordered pairs of real numbers $(a, b)$ with the operations $(a, b) + (c, d) = (a + c, b + d)$ and $(a, b)(c, d) = (ac - bd, ad + bc)$. We can check that this is a field; we identify the pair $(a, 0)$ with the real number $a$, and denote the pair $(0, 1)$ by $i$. Then $i^2 = (0, 1)(0, 1) = (-1, 0) = -1$. The field $\mathbb{C}$ is not ordered: in an ordered field every square is non-negative, so we would have $-1 = i^2 \ge 0$, which is a contradiction.

**The triangle inequality** also holds in $\mathbb{C}$: $|z + w| \le |z| + |w|$. Proof: $|z + w|^2 = (z + w)(\bar z + \bar w) = |z|^2 + |w|^2 + 2\operatorname{Re}(z\bar w) \le |z|^2 + |w|^2 + 2|z||w| = (|z| + |w|)^2$.

**Justification of Euler's formula.** We define the exponential function for complex arguments by the series $e^z = \sum_{n \ge 0} \frac{z^n}{n!}$. We substitute $z = i\varphi$ and separate the even and odd powers; since $i^{2k} = (-1)^k$, we get

$$e^{i\varphi} = \sum_{k \ge 0} \frac{(-1)^k \varphi^{2k}}{(2k)!} + i\sum_{k \ge 0} \frac{(-1)^k \varphi^{2k+1}}{(2k + 1)!} = \cos\varphi + i\sin\varphi,$$

where we have recognised the Taylor series of the cosine and the sine. From $e^{z + w} = e^z e^w$ follows the rule for adding arguments in multiplication, and from this the addition formulas for the sine and cosine.

## Preveri se

? What is $i^{2026}$?
+ $-1$
- $1$
~ $i^n = 1$ holds when the remainder is $0$ on division by $4$; here the remainder is $2$.
- $i$
~ $i^n = i$ holds when the remainder is $1$.
- $-i$
~ $i^n = -i$ holds when the remainder is $3$.
> The powers of $i$ repeat with period $4$. Since $2026 = 4 \cdot 506 + 2$, we have $i^{2026} = i^2 = -1$.

? What is the absolute value of the number $z = -5 + 12i$?
- $7$
~ This is $a + b$; the modulus is $\sqrt{a^2 + b^2}$.
+ $13$
- $\sqrt{119}$
~ This is $\sqrt{12^2 - 5^2}$; the squares are added.
> $|z| = \sqrt{(-5)^2 + 12^2} = \sqrt{25 + 144} = \sqrt{169} = 13$.

? What is $e^{i\pi/2}$?
+ $i$
- $-1$
~ This is $e^{i\pi}$; the angle $\frac{\pi}{2}$ is only a quarter of a turn.
- $1$
~ This is $e^{0} = e^{2\pi i}$.
> By Euler's formula $e^{i\pi/2} = \cos\frac{\pi}{2} + i\sin\frac{\pi}{2} = 0 + i \cdot 1 = i$.

? How many different complex solutions does the equation $z^4 = 16$ have?
- $1$
~ The real solution $2$ is not the only one.
- $2$
~ These are only the real solutions $\pm 2$; $\pm 2i$ are missing.
+ $4$
> The equation $z^n = w$ with $w \neq 0$ has $n$ different solutions; here they are $2$, $2i$, $-2$ and $-2i$.

:::simboli
z | complex number | z = a + bi | |
a | real part of the number z | a = \operatorname{Re} z | | in the quadratic formula the coefficient of z²
b | imaginary part of the number z | b = \operatorname{Im} z | | a real number, without i; in the quadratic formula the coefficient of z
i | imaginary unit | i^2 = -1 | |
c | real part of the second number c + di | | |
d | imaginary part of the second number c + di | | | in division c + di ≠ 0
r | absolute value (modulus) of the number z | r = \sqrt{a^2 + b^2} | | distance from the origin, r = |z|
\varphi | argument of the number z | \cos\varphi = \frac{a}{r} | | angle with the positive part of the real axis
e | Euler's number | | | e ≈ 2{,}718
r_1, r_2 | absolute values of the two factors | | |
\varphi_1, \varphi_2 | arguments of the two factors | | | in multiplication they are added
n | degree of the power or of the root | | | a natural number
w_k | k-th of the n-th roots of the number z | w_k = \sqrt[n]{r}\, e^{i\frac{\varphi + 2k\pi}{n}} | | they lie on a circle with radius ⁿ√r
k | index of the root | | | k = 0, 1, …, n − 1
w | complex number (divisor) | | | w ≠ 0
\bar w | conjugate of the number w | \bar w = c - di | | for w = c + di; we change the sign of the imaginary part
S | area of the triangle with vertices at the solutions of the equation | S = \frac{\sqrt{3}}{4}l^2 | | an equilateral triangle
l | side of the triangle | | |
:::
