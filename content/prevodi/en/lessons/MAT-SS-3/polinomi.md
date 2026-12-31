---
izvirnik: 81832abe76cf
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to start with. A space telescope is turning during a manoeuvre. Its deviation from the target (in degrees) is described by the expression

$$f(t) = t^3 - 6t^2 + 11t - 6,$$

where $t$ is the time in minutes. When is the telescope pointing exactly at the target, that is, when is $f(t) = 0$? Before you read on, substitute a few integers: $0$, $1$, $2$, $3$, $4$.

If you persevered, you found three moments: $t = 1$, $t = 2$ and $t = 3$. Two questions remain. Is there a fourth? And how would you find the solutions if guessing did not work with such small numbers? The answer is provided by **polynomials**: we can divide them, quickly calculate their values and get the other zeros from one that we have found.

## Razlaga

We build up the material in blocks. Each block ends with a quick test.

**Block 1: a polynomial.** The expression $f(t)$ from the puzzle is a **polynomial**: a sum of terms of the form number times a power of the variable with exponent $0, 1, 2, \dots$. In general we write it as

$$p(x) = a_n x^n + a_{n-1}x^{n-1} + \dots + a_1 x + a_0, \quad a_n \ne 0.$$

The numbers $a_n, \dots, a_0$ are the **coefficients**. The largest exponent $n$ is the **degree**, $a_n$ is the **leading coefficient**, and $a_0$ is the **constant term** (the term without $x$).

**Hitri test:** what are the degree, the leading coefficient and the constant term of the polynomial $p(x) = 4 - 2x^3 + x$? *Odgovor: degree $3$, leading coefficient $-2$, constant term $4$; the order of the terms does not matter.*

**Polynomial function.** A function that assigns to every real number $x$ the value of the polynomial $p(x)$ is a **polynomial function**. You already know two of them well:

- **Linear** $kx + n$ ($k \ne 0$): degree $1$, the leading coefficient is the gradient $k$, the constant term is the y-intercept $n$.
- **Quadratic** $ax^2 + bx + c$ ($a \ne 0$): degree $2$, leading coefficient $a$, constant term $c$.

The constant function $p(x) = a_0$ with $a_0 \ne 0$ is a polynomial of degree $0$. Linear and quadratic functions are therefore special cases of a polynomial function. Everything that is true for polynomials is also true for them: a polynomial of degree $1$ has one zero, a polynomial of degree $2$ at most two.

**Block 2: value and zero.** You get the value $p(a)$ when you substitute the number $a$ for $x$. If $p(a) = 0$, then $a$ is a **zero** of the polynomial. The solutions of the puzzle are therefore the zeros of the polynomial $f$.

**Hitri test:** is $t = 4$ a zero of $f$? *Odgovor: no, $f(4) = 64 - 96 + 44 - 6 = 6$.*

**Block 3: division of polynomials.** We divide polynomials in a similar way to numbers. For numbers we have $157 = 12 \cdot 13 + 1$: the dividend is the divisor times the quotient plus the remainder, and the remainder is smaller than the divisor. For polynomials “smaller” means of lower degree:

$$p(x) = q(x)\,k(x) + r(x)$$

Here $p$ is the dividend, $q$ the divisor, $k$ the quotient and $r$ the remainder, which has a lower degree than $q$.

Let us divide $(2x^3 - 3x^2 + 4x - 5) : (x - 2)$. In each step we divide only the leading terms, multiply back and subtract:

1. $2x^3 : x = 2x^2$. We multiply by $x - 2$: $2x^3 - 4x^2$. This leaves $x^2 + 4x - 5$.
2. $x^2 : x = x$. We multiply by $x - 2$: $x^2 - 2x$. This leaves $6x - 5$.
3. $6x : x = 6$. We multiply by $x - 2$: $6x - 12$. This leaves $7$.

The quotient is $k(x) = 2x^2 + x + 6$, the remainder $r = 7$. We stop when what is left has a lower degree than the divisor.

:::premisli
Calculate $p(2)$ for $p(x) = 2x^3 - 3x^2 + 4x - 5$. What do you notice when you compare the result with the remainder?
---
$p(2) = 16 - 12 + 8 - 5 = 7$, which is exactly the remainder. This is no accident: in the expression $p(x) = (x - 2)\,k(x) + 7$ the first term disappears at $x = 2$.
:::

**Block 4: the remainder theorem.** Let us generalise this reasoning. When we divide by $x - a$, the remainder is a number and we have

$$p(x) = (x - a)\,k(x) + r, \qquad r = p(a).$$

The most important consequence follows from this: **$a$ is a zero of the polynomial exactly when $p$ is divisible by $x - a$.** So every zero you find splits off a factor $x - a$ and lowers the degree of the polynomial by one.

**Hitri test:** what is the remainder when $x^2 + 1$ is divided by $x - 3$? *Odgovor: $3^2 + 1 = 10$, there is no need to divide.*

**Block 5: Horner's method.** Division by $x - a$ can be done more briefly. In the top row we write only the coefficients (a missing power is replaced by $0$). We copy the first coefficient into the bottom row. Then we repeat: we multiply the last bottom number by $a$, write the product in the middle row under the next coefficient and add the two. For the same example, $a = 2$:

| $2$ | $-3$ | $4$ | $-5$ |
|---|---|---|---|
| | $4$ | $2$ | $12$ |
| $2$ | $1$ | $6$ | $\mathbf{7}$ |

The bottom row contains the coefficients of the quotient $2x^2 + x + 6$, and the last number is the remainder $7$, so also $p(2)$. One procedure gives the value, the remainder and the quotient at the same time.

:::premisli
In Horner's method for division by $x + 3$ you must choose the number $a$ by which you multiply. Which one and why?
---
The number $-3$, because $x + 3 = x - (-3)$. The method always calculates the value at the point $a$ from the form $x - a$.
:::

**Block 6: finding zeros.** If a polynomial has integer coefficients, every integer zero is a divisor of the constant term. Why? In $p(a) = 0$ all the terms except $a_0$ are divisible by $a$, so $a_0$ must be divisible by $a$ too. In the puzzle the constant term is $-6$, so the candidates are $\pm 1, \pm 2, \pm 3, \pm 6$. When we find $t = 1$, Horner's method gives us the quotient $t^2 - 5t + 6$, which has the zeros $2$ and $3$:

$$f(t) = (t - 1)(t - 2)(t - 3).$$

A polynomial of degree $n$ has at most $n$ zeros, so there is no fourth moment. In the simulation below (“A polynomial and its zeros”) set the leading coefficient (slider a) to $1$ and the zeros to $1$, $2$ and $3$, all with multiplicity $1$ (the multiplicity of a zero tells you how many times the factor $x - a$ is repeated). Notice that the graph crosses the $x$-axis at exactly these points. Then set the multiplicity of one zero to $0$: the polynomial loses a factor and one intersection.

**Hitri test:** what are the possible candidates for integer zeros of $x^3 + 2x - 5$? *Odgovor: $\pm 1$ and $\pm 5$.*

**Block 7: the fundamental theorem of algebra.** The polynomial $x^2 + 1$ has no real zeros. Among the complex numbers, however, it has two: $i$ and $-i$, since $x^2 + 1 = (x - i)(x + i)$. This is no coincidence.

**The fundamental theorem of algebra:** every polynomial of degree $n \ge 1$ has at least one complex zero. (Real numbers are also complex.)

The theorem guarantees only one zero, but much more follows from it:

1. **Factorisation into linear factors.** The zero $z_1$ splits off the factor $x - z_1$. The quotient has degree $n - 1$ and by the theorem again a zero. When we repeat this $n$ times, we get $p(x) = a_n (x - z_1)(x - z_2)\cdots(x - z_n)$.
2. **Exactly $n$ zeros.** A polynomial of degree $n$ has exactly $n$ complex zeros if we count each one as many times as its multiplicity. The polynomial $(x - 2)^2(x + 1)$ has the zeros $2$, $2$ and $-1$.
3. **Conjugate pairs.** If a polynomial has real coefficients and $z$ is one of its zeros, then $\bar{z}$ is also a zero, with the same multiplicity. This is because conjugation preserves sums and products and does not change real coefficients, so $p(\bar{z}) = \overline{p(z)} = \bar{0} = 0$.
4. **Real factorisation.** For a non-real zero $z = u + wi$ ($w \ne 0$), $(x - z)(x - \bar{z}) = x^2 - 2ux + u^2 + w^2$ is a quadratic polynomial with real coefficients and a negative discriminant. So every polynomial with real coefficients can be factorised into factors with real coefficients: linear ones and quadratic ones without real zeros.
5. **Odd degree.** Non-real zeros come in pairs, so there is an even number of them. A polynomial of odd degree with real coefficients therefore has at least one real zero.

Example: $x^3 - 1 = (x - 1)(x^2 + x + 1)$. The quadratic factor has the discriminant $1 - 4 = -3$ and the conjugate zeros $-\frac{1}{2} \pm \frac{\sqrt{3}}{2}\,i$. The polynomial has three complex zeros, one of which is real.

**Hitri test:** a polynomial with real coefficients has the zero $3 - 2i$. Which other number is certainly its zero? *Odgovor: $3 + 2i$.*

## Rešeni primeri

### Example 1 (easier): is the number a zero?

Use Horner's method to check whether $x = 3$ is a zero of the polynomial $p(x) = x^3 - 2x^2 - 5x + 6$, and write down the quotient when it is divided by $x - 3$.

**Podatki:** $p(x) = x^3 - 2x^2 - 5x + 6$, $a = 3$
**Iščemo:** $p(3)$ and the quotient $k(x)$

:::formula
Horner's method: copy the first coefficient, then “multiply by $a$, add the next one”; the last number is $p(a)$.
:::

**Rešitev:**

1. Coefficients: $1, -2, -5, 6$; no power is missing, so there is no need to add zeros.
2. We copy $1$. Then: $1 \cdot 3 - 2 = 1$, then $1 \cdot 3 - 5 = -2$, then $-2 \cdot 3 + 6 = 0$.
3. The last number is $0$, so $p(3) = 0$.
4. Answer: $x = 3$ is a zero, the quotient is $k(x) = x^2 + x - 2$, so $p(x) = (x - 3)(x^2 + x - 2)$.

### Example 2: division by a polynomial of degree two

Divide $(x^4 - 3x^3 + x - 5) : (x^2 + 1)$.

**Podatki:** dividend $p(x) = x^4 - 3x^3 + x - 5$, divisor $q(x) = x^2 + 1$
**Iščemo:** the quotient $k(x)$ and the remainder $r(x)$

:::formula
$p(x) = q(x)\,k(x) + r(x)$, degree of $r$ less than $2$
:::

**Rešitev:**

1. The divisor is not of the form $x - a$, so we cannot use Horner's method and divide “by hand”. We fill in the missing term of the dividend: $x^4 - 3x^3 + 0x^2 + x - 5$. In this way the columns do not get out of line when we subtract.
2. $x^4 : x^2 = x^2$; $x^2(x^2 + 1) = x^4 + x^2$; this leaves $-3x^3 - x^2 + x - 5$.
3. $-3x^3 : x^2 = -3x$; $-3x(x^2 + 1) = -3x^3 - 3x$; this leaves $-x^2 + 4x - 5$.
4. $-x^2 : x^2 = -1$; $-1 \cdot (x^2 + 1) = -x^2 - 1$; this leaves $4x - 4$. This has degree one, so we stop.
5. Check at $x = 2$: $p(2) = -11$, right-hand side $5 \cdot (-3) + 4 = -11$. They agree.
6. Answer: $k(x) = x^2 - 3x - 1$, $r(x) = 4x - 4$.

### Example 3 (harder): a probe on its orbit

During an orbit correction the deviation of a space probe from its planned orbit (in metres) is described by the polynomial $h(t) = t^3 - 7t^2 + 7t + 15$, where $t$ is the time in minutes from the start of the correction, $0 \le t \le 6$. When is the probe exactly on its orbit?

**Podatki:** $h(t) = t^3 - 7t^2 + 7t + 15$, $0 \le t \le 6$ (min)
**Iščemo:** the times $t$ at which $h(t) = 0$

:::formula
Integer zeros are among the divisors of the constant term; when you find a zero $a$, Horner's method gives you $h(t) = (t - a)\,k(t)$.
:::

**Rešitev:**

1. The candidates are the divisors of $15$: $\pm 1, \pm 3, \pm 5, \pm 15$.
2. $h(1) = 1 - 7 + 7 + 15 = 16$, not a zero. $h(-1) = -1 - 7 - 7 + 15 = 0$, a zero.
3. Horner with $a = -1$: $1$; $1 \cdot (-1) - 7 = -8$; $-8 \cdot (-1) + 7 = 15$; $15 \cdot (-1) + 15 = 0$. The quotient is $t^2 - 8t + 15$.
4. We factorise the quadratic part: $t^2 - 8t + 15 = (t - 3)(t - 5)$, because $3 \cdot 5 = 15$ and $3 + 5 = 8$.
5. So $h(t) = (t + 1)(t - 3)(t - 5)$, and the zeros are $-1$, $3$ and $5$.
6. The zero $t = -1$ is before the start of the correction, so it makes no sense in this problem.
7. Answer: the probe is on its orbit $3$ minutes and $5$ minutes after the start of the correction.

### Example 4: your turn

Determine the quotient and the remainder when $p(x) = 2x^3 + x^2 - 8x + 1$ is divided by $x + 2$.

**Podatki:** $p(x) = 2x^3 + x^2 - 8x + 1$, divisor $x + 2$
**Iščemo:** the quotient $k(x)$ and the remainder $r$

:::formula
$x + 2 = x - (-2)$, so Horner with $a = -2$; remainder $r = p(-2)$.
:::

**Rešitev:**

1. We take $a = -2$, and in the top row we write the coefficients $2, 1, -8, 1$.
2. We copy $2$, then $2 \cdot (-2) + 1 = -3$.
3. Do the last two steps yourself, then check:

:::premisli
What are the quotient and the remainder?
---
$-3 \cdot (-2) - 8 = -2$ and $-2 \cdot (-2) + 1 = 5$. The quotient is $2x^2 - 3x - 2$, the remainder $5$. Check: $p(-2) = -16 + 4 + 16 + 1 = 5$.
:::

### Example 5: a polynomial from a complex zero

Construct a polynomial of degree three with real coefficients and leading coefficient $1$ that has the zeros $2$ and $1 + i$.

**Podatki:** degree $3$, real coefficients, $a_3 = 1$, zeros $2$ and $1 + i$
**Iščemo:** the polynomial $p(x)$ in expanded form

:::formula
$p(x) = (x - z_1)(x - z_2)(x - z_3)$; for real coefficients, if $z$ is a zero, so is $\bar{z}$.
:::

**Rešitev:**

1. The coefficients are real, so $\overline{1 + i} = 1 - i$ is also a zero. The zeros are $2$, $1 + i$ and $1 - i$. There are no more, because a polynomial of degree $3$ has exactly three.
2. We multiply the conjugate factors first so that $i$ disappears: $(x - 1 - i)(x - 1 + i) = (x - 1)^2 - i^2 = x^2 - 2x + 2$.
3. $p(x) = (x - 2)(x^2 - 2x + 2) = x^3 - 4x^2 + 6x - 4$.
4. Check: $p(2) = 8 - 16 + 12 - 4 = 0$.
5. Answer: $p(x) = x^3 - 4x^2 + 6x - 4$.

## Pogoste napake

- **A missing power without a zero.** For $2x^3 - 5x + 3$ someone writes only $2, -5, 3$ in the Horner table and calculates as if the polynomial had degree two. Every power from the highest down to $x^0$ must have its place, so $2, 0, -5, 3$.
- **Wrong sign of the number $a$.** For division by $x + 2$ it seems natural to take $2$. But the method calculates at the point where the divisor equals $0$: $x + 2 = 0$ at $x = -2$.
- **Subtracting only the first term.** When dividing, a student subtracts $2x^3 - 4x^2$, but adds $-4x^2$ instead of subtracting it and gets $-7x^2$. You subtract the whole bracket, so all the signs change: $-3x^2 - (-4x^2) = x^2$.
- **Only positive candidates.** If you try only $1, 3, 5, 15$, you miss the zero $-1$ in Example 3. We do not need it for the answer there, but for a polynomial with only negative zeros you would not find any. The candidates are the divisors with both signs.
- **“Degree $3$ means three zeros.”** The degree tells you the **maximum** number of zeros. The polynomial $x^3 + x$ has only one real zero, $0$.

## Povzetek

A **polynomial** of degree $n$ ($a_n \ne 0$):

$$p(x) = a_n x^n + \dots + a_1 x + a_0$$

- $a_n$ is the **leading coefficient**, $a_0$ the **constant term**.
- A linear function is a polynomial function of degree $1$, a quadratic function of degree $2$.

**Division:**

$$p(x) = q(x)\,k(x) + r(x)$$

- The degree of the remainder is less than the degree of the divisor.
- We divide the leading terms, multiply back and subtract the whole expression.
- **The remainder theorem:** the remainder when dividing by $x - a$ is $p(a)$.
- The number $a$ is a zero exactly when $x - a$ divides $p$.
- **Horner's method** gives $p(a)$ and the quotient at the same time; replace missing powers by $0$, and for $x + c$ take $a = -c$.
- The **integer zeros** of a polynomial with integer coefficients are among the divisors of the constant term (both signs).
- A polynomial of degree $n$ has at most $n$ zeros.
- **The fundamental theorem of algebra:** a polynomial of degree $n \ge 1$ has a complex zero, and therefore exactly $n$ complex zeros (counted with multiplicity).
- For real coefficients the non-real zeros come in conjugate pairs, so a polynomial of odd degree has at least one real zero.

## Ponovitev

**Formule**
- $p(x) = q(x)\,k(x) + r(x)$, remainder of lower degree (learn by heart)
- the remainder when dividing by $x - a$ is $p(a)$ (learn by heart)
- $p(a) = 0 \iff (x - a)$ divides $p(x)$ (learn by heart)
- for integer coefficients the integer zeros are divisors of the constant term $a_0$, with both signs (learn by heart)

**Postopek**
1. Write down the coefficients of all the powers, with $0$ for the missing ones.
2. Test the divisors of the constant term with Horner's method until you get $p(a) = 0$.
3. From the last row of the table read off the quotient $k(x)$.
4. Factorise the quotient further (for degree $2$ with the quadratic equation).
5. Write $p(x)$ as a product and list all the zeros.

**Pazi na**
- Missing power: write $0$ in the table (for $2x^3 - 5x + 3$ this gives $2, 0, -5, 3$).
- When dividing by $x + 2$ take $a = -2$, not $2$.
- The candidates for zeros are the divisors with both signs, not just the positive ones.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Determine the real number $m$ so that the polynomial $p(x) = x^3 + mx^2 - 4x + 12$ is divisible by $x - 2$. Then write down the quotient of this division.

**Rešitev:**

1. By the remainder theorem $p$ is divisible by $x - 2$ exactly when $p(2) = 0$.
2. $p(2) = 8 + 4m - 8 + 12 = 4m + 12$. From $4m + 12 = 0$ it follows that $m = -3$.
3. Horner's method with $a = 2$ on the coefficients $1, -3, -4, 12$: $1$; $1 \cdot 2 - 3 = -1$; $-1 \cdot 2 - 4 = -6$; $-6 \cdot 2 + 12 = 0$.
4. Answer: $m = -3$, the quotient is $k(x) = x^2 - x - 6$.

**Točkovanje:** 1 mark for the condition $p(2) = 0$, 1 mark for $m = -3$, 1 mark for the quotient $x^2 - x - 6$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The polynomial $p(x) = 2x^3 - 3x^2 - 11x + 6$ is given.

a) Show that the number $3$ is a zero of the polynomial $p$. (1 mark)
b) Factorise $p$ into linear factors and write down all its zeros. (3 marks)
c) Determine the quotient and the remainder when the polynomial $p$ is divided by the polynomial $x^2 - 1$. (3 marks)

**Rešitev:**

1. a) $p(3) = 54 - 27 - 33 + 6 = 0$, so $3$ is a zero.
2. b) Horner's method with $a = 3$ on the coefficients $2, -3, -11, 6$: $2$; $2 \cdot 3 - 3 = 3$; $3 \cdot 3 - 11 = -2$; $-2 \cdot 3 + 6 = 0$. The quotient is $2x^2 + 3x - 2$.
3. b) The zeros of the quotient: $x = \dfrac{-3 \pm \sqrt{9 + 16}}{4} = \dfrac{-3 \pm 5}{4}$, so $x = \dfrac{1}{2}$ or $x = -2$. Hence $2x^2 + 3x - 2 = (2x - 1)(x + 2)$.
4. b) $p(x) = (x - 3)(2x - 1)(x + 2)$; the zeros are $3$, $\dfrac{1}{2}$ and $-2$.
5. c) $2x^3 : x^2 = 2x$; $2x(x^2 - 1) = 2x^3 - 2x$; this leaves $-3x^2 - 9x + 6$.
6. c) $-3x^2 : x^2 = -3$; $-3(x^2 - 1) = -3x^2 + 3$; this leaves $-9x + 3$, which has degree one, so we stop.
7. c) Check at $x = 1$, where $x^2 - 1 = 0$: $p(1) = 2 - 3 - 11 + 6 = -6$ and the remainder is $-9 + 3 = -6$. They agree.
8. Answer: $p(x) = (x - 3)(2x - 1)(x + 2)$ with the zeros $3$, $\frac{1}{2}$ and $-2$; when dividing by $x^2 - 1$ the quotient is $2x - 3$ and the remainder $-9x + 3$.

**Točkovanje:** a) 1 mark for $p(3) = 0$; b) 1 mark for the quotient $2x^2 + 3x - 2$, 1 mark for the zeros $\frac{1}{2}$ and $-2$, 1 mark for the factorisation into linear factors; c) 1 mark for the correct first step of the division, 1 mark for the quotient $2x - 3$, 1 mark for the remainder $-9x + 3$.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

From a rectangular piece of cardboard measuring $16\,\mathrm{cm}$ by $10\,\mathrm{cm}$ we cut out equal squares with side $x$ (in centimetres) from all four corners and fold the edges up. This makes an open box.

a) Write the volume of the box $V(x)$ as a polynomial in expanded form and determine for which $x$ the problem makes sense. (3 marks)
b) Determine all $x$ for which the box has a volume of $144\,\mathrm{cm^3}$. (5 marks)
c) Use the factorisation from b) to write $V(x) - 144$ as a product of linear factors and justify that no such box has a volume greater than $144\,\mathrm{cm^3}$. (2 marks)

**Rešitev:**

1. a) The base of the box measures $(16 - 2x)$ by $(10 - 2x)$, the height is $x$. So $V(x) = x(16 - 2x)(10 - 2x)$.
2. a) $(16 - 2x)(10 - 2x) = 160 - 52x + 4x^2$, so $V(x) = 4x^3 - 52x^2 + 160x$.
3. a) All three dimensions must be positive: $x > 0$ and $10 - 2x > 0$ (then $16 - 2x > 0$ too). The problem makes sense for $0 < x < 5$.
4. b) $4x^3 - 52x^2 + 160x = 144$; we divide by $4$ and move everything to one side: $x^3 - 13x^2 + 40x - 36 = 0$.
5. b) We look for integer zeros among the divisors of $36$. $x = 1$: $1 - 13 + 40 - 36 = -8$; $x = 2$: $8 - 52 + 80 - 36 = 0$. The zero is $2$.
6. b) Horner with $a = 2$ on $1, -13, 40, -36$: $1$; $-11$; $18$; $0$. Quotient $x^2 - 11x + 18 = (x - 2)(x - 9)$.
7. b) $x^3 - 13x^2 + 40x - 36 = (x - 2)^2(x - 9)$, the zeros are $2$ (double) and $9$. Because $9$ is not between $0$ and $5$, only $x = 2$ is left.
8. c) From steps 4–7: $V(x) - 144 = 4(x^3 - 13x^2 + 40x - 36) = 4(x - 2)^2(x - 9)$.
9. c) For $0 < x < 5$ we have $(x - 2)^2 \ge 0$ and $x - 9 < 0$, so $V(x) - 144 \le 0$, and equality holds only at $x = 2$. Therefore $V(x) \le 144$.
10. Answer: $V(x) = 4x^3 - 52x^2 + 160x$ for $0 < x < 5$; the volume is $144\,\mathrm{cm^3}$ only at $x = 2\,\mathrm{cm}$, and this is the greatest possible volume.

**Točkovanje:** a) 1 mark for $V(x) = x(16 - 2x)(10 - 2x)$, 1 mark for the expanded form, 1 mark for $0 < x < 5$; b) 1 mark for the equation $x^3 - 13x^2 + 40x - 36 = 0$, 1 mark for finding the zero $2$, 1 mark for the quotient $x^2 - 11x + 18$, 1 mark for the zeros $2$ and $9$, 1 mark for ruling out $x = 9$ and the answer $x = 2$; c) 1 mark for the factorisation $V(x) - 144 = 4(x - 2)^2(x - 9)$, 1 mark for the justification using the signs of the factors.

### Oral question 1

:::premisli
What does the theorem on division of polynomials say, and what follows from it when a polynomial is divided by a linear polynomial $x - a$?
---
For polynomials $p$ and $q \ne 0$ there exist exactly one quotient $k$ and exactly one remainder $r$ such that $p = q k + r$, where $r = 0$ or $r$ has a lower degree than $q$. When dividing by $x - a$ the remainder is therefore a constant. When we substitute $x = a$ into $p(x) = (x - a)\,k(x) + r$, we get $r = p(a)$. It follows that $a$ is a zero of the polynomial $p$ exactly when $p$ is divisible by $x - a$.
:::

### Oral question 2

:::premisli
Prove that every integer zero of a polynomial with integer coefficients is a divisor of its constant term.
---
Let the integer $a$ be a zero of the polynomial $p(x) = a_n x^n + \dots + a_1 x + a_0$ with integer coefficients, so $a_n a^n + \dots + a_1 a + a_0 = 0$. Hence $a_0 = -a\,(a_n a^{n-1} + \dots + a_1)$. The expression in the bracket is an integer, because the coefficients and $a$ are integers. So $a_0$ is a multiple of the number $a$, and therefore $a$ is a divisor of the constant term.
:::

### Oral question 3

:::premisli
Give an example of a polynomial of degree three with only one real zero and explain why a polynomial of degree $n$ has at most $n$ zeros.
---
An example is $p(x) = x^3 + x = x(x^2 + 1)$: the factor $x^2 + 1$ is always positive, so the only real zero is $0$. Every zero $a$ splits off a linear factor $x - a$, since by the remainder theorem the polynomial is divisible by $x - a$, and the quotient $k$ has a degree lower by $1$. Every other zero $b \ne a$ is a zero of the quotient, since from $(b - a)\,k(b) = 0$ and $b - a \ne 0$ it follows that $k(b) = 0$. Because the degree falls by $1$ each time a factor is split off and a polynomial of degree $0$ has no zeros, a polynomial of degree $n$ has at most $n$ different zeros.
:::

## Drugače: Na sliki

Draw the graph of $f(t) = (t - 1)(t - 2)(t - 3)$ and next to it a sign table (the middle column shows, in order, the signs of the factors $t - 1$, $t - 2$ and $t - 3$):

| interval | signs | $f(t)$ |
|---|---|---|
| $t < 1$ | $-\ -\ -$ | $-$ |
| $1 < t < 2$ | $+\ -\ -$ | $+$ |
| $2 < t < 3$ | $+\ +\ -$ | $-$ |
| $t > 3$ | $+\ +\ +$ | $+$ |

The product is negative, positive, negative and positive in turn. So the graph comes from below, crosses the $t$-axis upwards at $1$, downwards at $2$ and upwards again at $3$. In the picture every factor $t - a$ is one intersection with the axis at $t = a$. When you split off a factor with Horner's method, you “remove” one intersection from the graph, while the remaining zeros stay in the same places.

## Drugače: Bolj natančno

**The division theorem.** For polynomials $p$ and $q \ne 0$ there exist exactly one quotient $k$ and exactly one remainder $r$ such that $p = q k + r$ and either $r = 0$ or the degree of $r$ is less than the degree of $q$.

**Proof of the remainder theorem.** For $q(x) = x - a$ the degree of the remainder is less than $1$, so $r$ is a constant. We substitute $x = a$: $p(a) = (a - a)\,k(a) + r = r$.

**At most $n$ zeros.** Every zero splits off one linear factor and lowers the degree by $1$. After $n$ steps a constant $a_n \ne 0$ is left, which has no zeros. A zero can be repeated, e.g. for $(x - 2)^2(x + 1)$, $2$ is a **double** zero; there the graph only touches the axis.

**Rational zeros.** If a polynomial with integer coefficients has a zero $\frac{m}{s}$ (a fraction in its lowest terms), then $m$ divides $a_0$ and $s$ divides $a_n$. So for $a_n = 1$ all rational zeros are integers.

## Preveri se

? What is true for the polynomial $p(x) = 3x^4 - x + 7$?
- The degree is $3$, because the polynomial has three terms.
~ The degree is the largest exponent, not the number of terms.
- The leading coefficient is $7$, because it stands at the end.
~ $7$ is the constant term. The leading coefficient belongs to the highest power.
+ The degree is $4$, the constant term is $7$.
> The highest power is $x^4$ with the coefficient $3$; the term without $x$ is $7$.

? What is the remainder when $x^3 - 2x + 4$ is divided by $x - 3$?
- $-17$
~ That is $p(-3)$. When dividing by $x - 3$ you substitute $3$, not $-3$.
- $7$
~ You get this if in Horner's method you leave out the $0$ for the missing $x^2$ and calculate with $1, -2, 4$.
+ $25$
> The remainder theorem: $p(3) = 27 - 6 + 4 = 25$.

? Ana divides $2x^3 - 5x + 3$ by $x - 2$. In the Horner table she writes the coefficients $2, -5, 3$ and gets the remainder $1$. Where is the mistake?
- She should multiply by $a = -2$.
~ For $x - 2$, $a = 2$; she would need the minus for $x + 2$.
+ For the missing term $x^2$ she should enter the coefficient $0$.
- She should write the coefficients from the lowest power upwards.
~ The Horner table starts with the highest power; the order was correct.
- There is no mistake, the remainder really is $1$.
~ A check says otherwise: $p(2) = 16 - 10 + 3 = 9$.
> With the coefficients $2, 0, -5, 3$: $2$; $4$; $3$; $9$. The remainder is $9$.

? Compare the remainders when $p(x) = x^3 - x$ is divided by $x - 2$ and by $x + 2$.
- Both are $6$.
~ Odd powers change sign: $(-2)^3 = -8$, so $p(-2) \ne p(2)$.
- The first is $-6$, the second $6$.
~ You swapped the signs of $a$: for $x - 2$ you substitute $2$, and for $x + 2$ you substitute $-2$.
+ The first is $6$, the second $-6$.
> $p(2) = 8 - 2 = 6$ and $p(-2) = -8 + 2 = -6$.

? The deviation of a probe from its orbit is described by $h(t) = t^3 - 2t^2 - 9t + 18$ ($t$ in minutes, $t \ge 0$). We have $h(t) = (t - 2)(t - 3)(t + 3)$. When is the probe on its orbit?
- At $t = 2$, $t = 3$ and $t = -3$ minutes.
~ The zero $-3$ is correct for the polynomial, but a negative time is before the start and makes no sense.
- Only at $t = 2$ minutes.
~ The search does not end after the first zero; the quotient $t^2 - 9$ also gives $t = 3$.
- At $t = 18$ minutes.
~ $18$ is the constant term, not a zero: $h(18) \ne 0$.
+ At $t = 2$ and $t = 3$ minutes.
> The zeros are $2$, $3$ and $-3$; only the non-negative ones are possible.

? (no calculator) What is the degree of the polynomial function $p(x) = (2x - 1)^2 - 4x^2$?
= 1 | 0
~ 2 | The square of the binomial gives $4x^2 - 4x + 1$, but the term $4x^2$ cancels out. This leaves $-4x + 1$.
~ 4 | Degrees do not add up like that when squaring: $(2x - 1)^2$ has degree $2$, not $4$.
> $p(x) = 4x^2 - 4x + 1 - 4x^2 = -4x + 1$. This is a linear function, so a polynomial function of degree $1$.

? A polynomial of degree four with real coefficients has the zeros $1 + 2i$ and $-3i$. How many real zeros does it have?
= 0 | 0
~ 2 | You forgot the conjugate numbers: $1 - 2i$ and $3i$ are also zeros. That already makes four zeros.
~ 1 | A polynomial of degree four has exactly four complex zeros, counted with multiplicity; all four are already known.
> For real coefficients $1 - 2i$ and $3i$ are also zeros. A polynomial of degree $4$ has exactly four zeros, so there are no real ones.

<<RACUN
resi: 4*m+12=0 | m | -3
vrednost: 2^3-3*2^2-4*2+12 | 0
enako: (x^3-3*x^2-4*x+12)/(x-2) | x^2-x-6
vrednost: 2*3^3-3*3^2-11*3+6 | 0
enako: (2*x^3-3*x^2-11*x+6)/(x-3) | 2*x^2+3*x-2
enako: 2*x^3-3*x^2-11*x+6 | (x-3)*(2*x-1)*(x+2)
resi: 2*x^3-3*x^2-11*x+6=0 | x | -2, 1/2, 3
enako: 2*x^3-3*x^2-11*x+6 | (x^2-1)*(2*x-3)-9*x+3
enako: x*(16-2*x)*(10-2*x) | 4*x^3-52*x^2+160*x
enako: (x^3-13*x^2+40*x-36)/(x-2) | x^2-11*x+18
enako: x^3-13*x^2+40*x-36 | (x-2)^2*(x-9)
resi: 4*x^3-52*x^2+160*x=144 | x | 2, 9
enako: 4*x^3-52*x^2+160*x-144 | 4*(x-2)^2*(x-9)
enako: (x-1-I)*(x-1+I) | x^2-2*x+2
enako: (x-2)*(x^2-2*x+2) | x^3-4*x^2+6*x-4
vrednost: 2^3-4*2^2+6*2-4 | 0
enako: x^3-1 | (x-1)*(x^2+x+1)
enako: (2*x-1)^2-4*x^2 | -4*x+1
>>

:::simboli
p | polynomial (dividend) | p(x) = a_n x^n + \dots + a_0 |
x | variable | |
a_n | leading coefficient | | | not equal to $0$
a_{n-1}, a_1 | coefficients | |
a_0 | constant term | |
n | degree of the polynomial | | | largest exponent; for the linear function $kx + n$ the y-intercept
q | divisor | |
k | quotient | | | for the linear function $kx + n$ the gradient
r | remainder | r = p(a) | | when dividing by $x - a$
a | number at which we calculate the value | | | from the divisor $x - a$; for the quadratic function $ax^2 + bx + c$ the leading coefficient
b | linear coefficient of the quadratic function $ax^2 + bx + c$ | |
c | constant term of the quadratic function $ax^2 + bx + c$ | | | in the divisor $x + c$, $a = -c$
z | complex zero of the polynomial | | | $z = u + wi$
\bar{z} | complex conjugate of the zero $z$ | | | $u - wi$
z_1, z_2, z_3 | zeros of the polynomial | | | counted with multiplicity
f | deviation of the telescope from the target | | ^\circ
t | time | | min
h | deviation of the probe from its orbit | | m
:::
