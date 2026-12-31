---
izvirnik: 8454e064318c
stanje: preverjeno
demo: vieta
avtor: AI
---

## Zakaj se tega učimo

Jan is setting up a home studio in his room. The sound bounces off the bare wall, so he is going to hang a rectangular acoustic panel on it. For the frame he has a strip of wood exactly $3\,\mathrm{m}$ long, and a piece of absorbing foam with the area $0.5\,\mathrm{m^2}$. He wants to use up both with nothing left over. How long should the sides be?

Jan does not know the sides, but he does know their sum, $1.5\,\mathrm{m}$ (half of the perimeter), and their product, $0.5\,\mathrm{m^2}$. These are exactly the two pieces of information that the coefficients of a quadratic polynomial give about its zeros. François Viète described this link between zeros and coefficients as early as the 16th century. In competitions it is one of the most common tools: often you do not calculate the zeros at all, because their sums and products are enough.

## Razlaga

**1. Zeros on a graph.** A **zero** of a polynomial $p$ is a number $x_0$ for which $p(x_0) = 0$; there the graph crosses the $x$ axis. Below is the graph of a polynomial that we built from three zeros: $p(x) = (x - 1)(x - 2)(x - 3)$.

:::risba graf
opis: The graph of the cubic polynomial p(x) = (x − 1)(x − 2)(x − 3). The graph crosses the x axis at the points 1, 2 and 3. Between 1 and 2 it is above the axis, between 2 and 3 below it.
x: -1 .. 4 | 1 | x
y: -4 .. 5 | 1 | y
f: (x-1)*(x-2)*(x-3) | modra | 0,3 .. 3,8
točka: 1; 0 | x₁ = 1 | levo
točka: 2; 0 | x₂ = 2 | nad
točka: 3; 0 | x₃ = 3 | desno
:::

When you multiply out the brackets, you get $p(x) = x^3 - 6x^2 + 11x - 6$. Compare the zeros with the coefficients:

| | sum of the zeros | products in pairs | product of the zeros |
|---|---|---|---|
| from the zeros $1, 2, 3$ | $6$ | $2 + 3 + 6 = 11$ | $6$ |
| coefficient in $p(x)$ | $-6$ | $11$ | $-6$ |

Each coefficient is one of these sums, and the signs alternate: minus, plus, minus.

:::premisli
The polynomial $(x - 1)(x - 2)(x - 3)(x - 4)$ has the leading coefficient $1$. Predict its constant term without multiplying out the brackets.
---
$+24$. The constant term is the product of all the $(-x_i)$, so $(-1)(-2)(-3)(-4) = 24$. With an even number of zeros the minuses cancel out.
:::

**2. Division by $x - x_0$.** We can divide any polynomial $p$ by $x - x_0$ just like numbers: we get a quotient $q$ and a remainder $r$.

$$p(x) = (x - x_0)\,q(x) + r$$

The divisor has degree $1$, so the remainder is just a number. If you substitute $x = x_0$, the bracket disappears and $r = p(x_0)$ remains. This is the **remainder theorem**. From it follows the **factor theorem**: $x_0$ is a zero exactly when $x - x_0$ divides $p(x)$.

The quickest way to divide is **Horner's method**. You copy the coefficients into the first row. You bring the leading coefficient down to the last row, multiply it by $x_0$ and write the result under the next coefficient. You add up the column, write the sum in the last row and repeat. For $x^3 - 6x^2 + 11x - 6$ and $x_0 = 1$:

| $1$ | $-6$ | $11$ | $-6$ |
|---|---|---|---|
| | $1$ | $-5$ | $6$ |
| $1$ | $-5$ | $6$ | $0$ |

The last row without the last number gives the coefficients of the quotient $x^2 - 5x + 6$; the last number is the remainder $0$, so $1$ really is a zero.

With a divisor of higher degree the remainder is a polynomial, but its degree is lower than the degree of the divisor. A typical competition problem: a polynomial gives the remainder $3$ when divided by $x - 1$, and the remainder $5$ when divided by $x - 2$. What is the remainder when it is divided by $(x - 1)(x - 2)$? The divisor is quadratic, so the remainder has the form $ux + v$. When you substitute $x = 1$ and $x = 2$, the divisor disappears and by the remainder theorem you get $u + v = 3$ and $2u + v = 5$. So $u = 2$, $v = 1$, and the remainder is $2x + 1$.

Where should you look for zeros? If a polynomial has integer coefficients and an integer zero $x_0$, then $x_0$ divides the constant term. If the constant term is not $0$, there are therefore only finitely many candidates. If the constant term is equal to $0$, one of the zeros is $x = 0$; then first take out $x$ and look for the zeros of the remaining factor.

:::premisli
Why must an integer zero divide the constant term? Hint: in the equation $p(x_0) = 0$ move the constant term to the other side.
---
All the terms except the constant one contain the factor $x_0$. When you move the constant term to the other side, on one side you have $x_0$ times an integer, and on the other the constant term with the opposite sign. So $x_0$ divides the constant term.
:::

**3. Vieta's formulas.** For a quadratic polynomial with the zeros $x_1$ and $x_2$ we have $(x - x_1)(x - x_2) = x^2 - (x_1 + x_2)x + x_1 x_2$. If the leading coefficient is $a$, we first divide the polynomial $ax^2 + bx + c$ by $a$. For the roots of the equation $ax^2 + bx + c = 0$ we have:

$$x_1 + x_2 = -\frac{b}{a}$$

$$x_1 x_2 = \frac{c}{a}$$

Now Jan solves his puzzle. The sum of the sides is $1.5$, the product $0.5$, so the sides are the zeros of the polynomial $x^2 - 1.5x + 0.5 = (x - 1)(x - 0.5)$, that is $1\,\mathrm{m}$ and $0.5\,\mathrm{m}$.

For the cubic polynomial $ax^3 + bx^2 + cx + d$ with the zeros $x_1, x_2, x_3$ the same reasoning gives:

$$x_1 + x_2 + x_3 = -\frac{b}{a}$$

$$x_1 x_2 + x_2 x_3 + x_3 x_1 = \frac{c}{a}$$

$$x_1 x_2 x_3 = -\frac{d}{a}$$

The expressions on the left do not change if you shuffle the zeros. We call them the **elementary symmetric functions** of the zeros and denote them by $e_1$, $e_2$, $e_3$.

In the simulation below, “Zeros and coefficients: Vieta's formulas”, drag the zeros of the quadratic polynomial to $-2$ and $2$. Notice that the linear term disappears, because the sum of the zeros is $0$. Then move one zero across the origin: the constant term becomes positive, because the zeros now have the same sign.

**4. Symmetric expressions.** An expression in the zeros is **symmetric** if it does not change when you swap the zeros with each other. The basic theorem says: every symmetric polynomial in the zeros can be written with $e_1, e_2, \dots$, so with the coefficients. The ones you need most often:

$$x_1^2 + x_2^2 = (x_1 + x_2)^2 - 2x_1 x_2$$

$$\frac{1}{x_1} + \frac{1}{x_2} = \frac{x_1 + x_2}{x_1 x_2}$$

$$x_1^2 + x_2^2 + x_3^2 = (x_1 + x_2 + x_3)^2 - 2(x_1 x_2 + x_2 x_3 + x_3 x_1)$$

You get higher powers with a recursion. A zero satisfies $x_i^2 = e_1 x_i - e_2$. Multiply this by $x_i^{n-2}$ and add up for both zeros: for $s_n = x_1^n + x_2^n$ we have $s_n = e_1 s_{n-1} - e_2 s_{n-2}$. For $x^2 - x - 1$ we have $e_1 = 1$, $e_2 = -1$ and $s_n = s_{n-1} + s_{n-2}$. From $s_0 = 1 + 1 = 2$ and $s_1 = e_1 = 1$ you get $2, 1, 3, 4, 7, 11$, so $x_1^5 + x_2^5 = 11$, without calculating with $\sqrt{5}$.

## Rešeni primeri

### Example 1 (easier): without solving the equation

The roots of the equation $x^2 - 7x + 3 = 0$ are $x_1$ and $x_2$. Calculate $x_1^2 + x_2^2$ and $\frac{1}{x_1} + \frac{1}{x_2}$ without calculating the roots.

**Podatki:** $a = 1$, $b = -7$, $c = 3$
**Iščemo:** $x_1^2 + x_2^2$ and $\frac{1}{x_1} + \frac{1}{x_2}$

:::formula
$x_1 + x_2 = -\dfrac{b}{a}$, $x_1 x_2 = \dfrac{c}{a}$; $x_1^2 + x_2^2 = (x_1 + x_2)^2 - 2x_1 x_2$
:::

**Rešitev:**

1. Vieta: $x_1 + x_2 = 7$ and $x_1 x_2 = 3$.
2. The sum of the squares: $7^2 - 2 \cdot 3 = 43$. The square of the sum also contains the double product, which we subtract.
3. The sum of the reciprocals: $\frac{x_1 + x_2}{x_1 x_2} = \frac{7}{3}$, because we bring the fractions to a common denominator.
4. Answer: $x_1^2 + x_2^2 = 43$ and $\frac{1}{x_1} + \frac{1}{x_2} = \frac{7}{3}$.

### Example 2: all the zeros of a cubic polynomial

Find all the zeros of the polynomial $p(x) = x^3 - 4x^2 + x + 6$.

**Podatki:** $p(x) = x^3 - 4x^2 + x + 6$, integer coefficients, constant term $6$
**Iščemo:** all the zeros of $p$

:::formula
An integer zero divides the constant term; $p(x) = (x - x_0)\,q(x) + p(x_0)$ (Horner)
:::

**Rešitev:**

1. The candidates are the divisors of the number $6$: $\pm 1$, $\pm 2$, $\pm 3$, $\pm 6$.
2. We try $x_0 = 2$: $p(2) = 8 - 16 + 2 + 6 = 0$, so $2$ is a zero.
3. Horner with $x_0 = 2$:

| $1$ | $-4$ | $1$ | $6$ |
|---|---|---|---|
| | $2$ | $-4$ | $-6$ |
| $1$ | $-2$ | $-3$ | $0$ |

4. The quotient is $q(x) = x^2 - 2x - 3$. We are looking for two numbers with the sum $2$ and the product $-3$: these are $3$ and $-1$, so $q(x) = (x - 3)(x + 1)$.
5. Check with Vieta: the sum $-1 + 2 + 3 = 4$ matches $-(-4)$, the product $(-1) \cdot 2 \cdot 3 = -6$ matches $-6$.
6. Answer: the zeros are $-1$, $2$ and $3$.

### Example 3 (harder): a major triad

Maja is programming a synthesiser. The frequencies of the three notes of a major triad in just intonation are in the ratio $4 : 5 : 6$. In her program the frequencies, expressed in units of $100\,\mathrm{Hz}$, are the zeros of the polynomial $x^3 - 15x^2 + mx - n$. Determine $m$, $n$ and the frequencies of the notes.

**Podatki:** zeros in the ratio $4 : 5 : 6$; polynomial $x^3 - 15x^2 + mx - n$; unit $100\,\mathrm{Hz}$
**Iščemo:** the coefficients $m$, $n$ and three frequencies

:::formula
$x_1 + x_2 + x_3 = -\dfrac{b}{a}$, $x_1 x_2 + x_2 x_3 + x_3 x_1 = \dfrac{c}{a}$, $x_1 x_2 x_3 = -\dfrac{d}{a}$
:::

**Rešitev:**

1. Because of the ratio we write the zeros as $4t$, $5t$ and $6t$ for some positive number $t$.
2. Sum: $4t + 5t + 6t = 15t$, while Vieta gives $15$. So $t = 1$, and the zeros are $4$, $5$, $6$.
3. Products in pairs: $m = 4 \cdot 5 + 5 \cdot 6 + 6 \cdot 4 = 74$.
4. The product of the zeros is $-\frac{d}{a} = n$, because $d = -n$. So $n = 4 \cdot 5 \cdot 6 = 120$.
5. Frequencies: $4 \cdot 100\,\mathrm{Hz} = 400\,\mathrm{Hz}$, $500\,\mathrm{Hz}$ and $600\,\mathrm{Hz}$.
6. Answer: $m = 74$, $n = 120$; the notes have $400\,\mathrm{Hz}$, $500\,\mathrm{Hz}$ and $600\,\mathrm{Hz}$.

### Example 4: your turn

The zeros of the polynomial $x^3 - 2x^2 - 3x + 1$ are $x_1$, $x_2$, $x_3$. Calculate $x_1^2 + x_2^2 + x_3^2$ and $\frac{1}{x_1} + \frac{1}{x_2} + \frac{1}{x_3}$. The zeros are not integers, so do not calculate them.

**Podatki:** $a = 1$, $b = -2$, $c = -3$, $d = 1$
**Iščemo:** the sum of the squares of the zeros and the sum of their reciprocals

:::formula
$x_1^2 + x_2^2 + x_3^2 = e_1^2 - 2e_2$; $\dfrac{1}{x_1} + \dfrac{1}{x_2} + \dfrac{1}{x_3} = \dfrac{e_2}{e_3}$
:::

**Rešitev:**

1. Vieta: $e_1 = 2$, $e_2 = -3$, $e_3 = -1$.
2. The sum of the squares: $2^2 - 2 \cdot (-3) = 10$.
3. For the sum of the reciprocals bring the fractions to the common denominator $x_1 x_2 x_3$ and calculate it yourself.

:::premisli
What is $\frac{1}{x_1} + \frac{1}{x_2} + \frac{1}{x_3}$?
---
The common denominator is $e_3$, the numerator is $x_2 x_3 + x_1 x_3 + x_1 x_2 = e_2$. So $\frac{e_2}{e_3} = \frac{-3}{-1} = 3$.
:::

## Pogoste napake

- **The wrong sign of the sum.** Anyone who reads $x_1 + x_2 = -7$ from $x^2 - 7x + 3$ has forgotten the minus in $-\frac{b}{a}$. Correct: $x_1 + x_2 = 7$. Use $(x - x_1)(x - x_2)$ to help you: next to $x$ there is *minus* the sum.
- **The leading coefficient forgotten.** For $2x^2 - 6x + 4$ the product of the zeros is $\frac{4}{2} = 2$, not $4$. Vieta's formulas hold in this form only once you have divided the polynomial by $a$.
- **The square of the sum instead of the sum of the squares.** $x_1^2 + x_2^2$ is not $(x_1 + x_2)^2$. $-2x_1 x_2$ is missing; without it the result is wrong by the double product.
- **The wrong $x_0$ in the remainder theorem.** When dividing by $x + 1$ we have $x_0 = -1$, because $x + 1 = x - (-1)$. You have to substitute $-1$, not $1$.
- **Two numbers with a given sum and product always exist.** Real numbers with the sum $2$ and the product $5$ do not exist: the equation $x^2 - 2x + 5 = 0$ has the discriminant $4 - 20 = -16 < 0$. Vieta's formulas hold, but check with the discriminant whether the zeros are real.

## Povzetek

- $x_0$ is a zero of the polynomial $p$ when $p(x_0) = 0$; this is so exactly when $x - x_0$ divides $p(x)$.
- Remainder theorem: the remainder on division by $x - x_0$ is $p(x_0)$. You divide with Horner's method.
- An integer zero of a polynomial with integer coefficients divides the constant term.
- Vieta for $ax^2 + bx + c$: $x_1 + x_2 = -\frac{b}{a}$, $x_1 x_2 = \frac{c}{a}$. For a cubic: $e_1 = -\frac{b}{a}$, $e_2 = \frac{c}{a}$, $e_3 = -\frac{d}{a}$.
- Write symmetric expressions with $e_1, e_2, e_3$: $x_1^2 + x_2^2 = e_1^2 - 2e_2$, $\frac{1}{x_1} + \frac{1}{x_2} = \frac{e_1}{e_2}$.
- You get power sums with the recursion $s_n = e_1 s_{n-1} - e_2 s_{n-2}$.

## Drugače: Z analogijo

Imagine a playlist with three songs. When you turn on shuffle, the songs are mixed up, but the total duration stays the same. The total duration is a **symmetric function**: it does not know which song comes first. In the same way the polynomial $(x - x_1)(x - x_2)(x - x_3)$ does not change if you shuffle the zeros, so its coefficients are symmetric in the zeros.

The coefficients are like a summary at the end of the playlist: the total duration, the “sum of pairs” and the “product”. You cannot tell the order of the songs from the summary, but you can calculate everything that does not depend on the order, for example the sum of the squares of the durations.

## Drugače: Iz vsakdanjega življenja

A gardener has $20\,\mathrm{m}$ of netting to fence a rectangular bed and wants the area $21\,\mathrm{m^2}$. The sides have the sum $10\,\mathrm{m}$ and the product $21\,\mathrm{m^2}$, so they are the roots of $x^2 - 10x + 21 = 0$: $3\,\mathrm{m}$ and $7\,\mathrm{m}$. You can use the same trick in your homework: when you solve $x^2 - 5x + 6 = 0$ and get $2$ and $3$, you check in a second that the sum is $5$ and the product $6$.

## Preveri se

? The roots of the equation $x^2 - 5x + 2 = 0$ are $x_1$ and $x_2$. What is $x_1^2 + x_2^2$?
= 21 | 0
~ 25 | This is $(x_1 + x_2)^2$. You still have to subtract $2x_1 x_2 = 4$.
~ 29 | You added the double product. Correct: $(x_1 + x_2)^2 - 2x_1 x_2$.
~ 23 | You subtracted only $x_1 x_2 = 2$, not the double product $4$.
> $x_1 + x_2 = 5$, $x_1 x_2 = 2$, so $x_1^2 + x_2^2 = 25 - 4 = 21$.

? Which expression is **not** symmetric in the zeros $x_1$ and $x_2$?
- $x_1^2 + x_2^2$
~ If you swap the zeros, you get $x_2^2 + x_1^2$, which is the same. The expression is symmetric.
- $x_1 x_2 + 3$
~ The product does not change when they are swapped, and neither does adding a number. The expression is symmetric.
+ $x_1 - x_2$
- $\frac{1}{x_1} + \frac{1}{x_2}$
~ Addition is commutative, so swapping the zeros does not change the expression. The expression is symmetric and equal to $\frac{e_1}{e_2}$.
> Swapping gives $x_2 - x_1 = -(x_1 - x_2)$, so the expression changes. Only its square $(x_1 - x_2)^2 = e_1^2 - 4e_2$ is symmetric.

? Read off the zeros A and B from the graph of the polynomial $x^2 + bx + c$. Then you shift the graph by $1$ to the right, so that both zeros increase by $1$. What happens to the coefficients $b$ and $c$?
:::risba graf
opis: A parabola that crosses the x axis at the points A = −1 and B = 3 and has its vertex at the point (1, −4).
x: -3 .. 5 | 1 | x
y: -5 .. 6 | 1 | y
f: x*x - 2*x - 3 | modra | -2 .. 4
točka: -1; 0 | A | levo
točka: 3; 0 | B | desno
:::
- They stay $b = -2$ and $c = -3$, because the shift does not change the shape of the graph.
~ The shape of the parabola stays, but the zeros move, so the sum and the product of the zeros change, and therefore $b$ and $c$ do too.
+ They become $b = -4$ and $c = 0$, because the new sum of the zeros is $4$ and the new product $0$.
- They become $b = -1$ and $c = -2$, because each coefficient increases by $1$.
~ Shifting the zeros does not increase the coefficients by $1$. Calculate the new zeros $0$ and $4$ and use Vieta.
- They become $b = 4$ and $c = 0$, because the new sum of the zeros is $4$.
~ The sum of the zeros is $-b$, not $b$. For the sum $4$ we have $b = -4$.
> The zeros move from $-1$ and $3$ to $0$ and $4$. The new sum is $4 = -b$, the new product $0 = c$, and the polynomial is $x^2 - 4x$.

? A classmate was calculating the remainder when $p(x) = x^3 + 2x - 5$ is divided by $x + 1$. In which step did he make a mistake?
1) By the remainder theorem the remainder on division by $x - x_0$ is equal to $p(x_0)$.
2) The divisor $x + 1$ has the form $x - x_0$ with $x_0 = 1$.
3) We calculate $p(1) = 1 + 2 - 5 = -2$.
4) The remainder is $-2$.
- Step 1)
~ The remainder theorem is stated correctly; the problem is in how it is used.
+ Step 2)
- Step 3)
~ The value $p(1)$ is calculated correctly, but $1$ is not the right number to substitute.
- Step 4)
~ The conclusion only copies the value from step 3; the mistake was made earlier, when determining $x_0$.
> $x + 1 = x - (-1)$, so $x_0 = -1$. The correct remainder is $p(-1) = -1 - 2 - 5 = -8$.

? A cubic polynomial has integer coefficients, a non-zero constant term and at least one integer zero. Put in order the steps for finding all its zeros.
1. List the divisors of the constant term as candidates for integer zeros.
2. Substitute the candidates until you find a zero $x_0$.
3. Use Horner's method to divide the polynomial by $x - x_0$.
4. Find the zeros of the quadratic quotient.
5. Write down all the zeros and check them with Vieta's formulas.
> The candidates narrow down the search, one zero lowers the degree, you solve the quadratic quotient, and Vieta quickly checks the result.

<<RACUN
resi: x^2-1.5*x+0.5=0 | x | 0.5, 1
enako: (x-1)*(x-2)*(x-3) | x^3-6*x^2+11*x-6
enako: (x-1)*(x^2-5*x+6) | x^3-6*x^2+11*x-6
vrednost: (-1)*(-2)*(-3)*(-4) | 24
vrednost: 7^2-2*3 | 43
vrednost: 7/3 | 7/3
resi: x^3-4*x^2+x+6=0 | x | -1, 2, 3
enako: (x-2)*(x^2-2*x-3) | x^3-4*x^2+x+6
enako: (x-4)*(x-5)*(x-6) | x^3-15*x^2+74*x-120
vrednost: 2^2-2*(-3) | 10
vrednost: (-3)/(-1) | 3
vrednost: 5^2-2*2 | 21
vrednost: (-1)^3+2*(-1)-5 | -8
enako: (x-0)*(x-4) | x^2-4*x
vrednost: ((1+sqrt(5))/2)^5+((1-sqrt(5))/2)^5 | 11
resi: x^2-10*x+21=0 | x | 3, 7
resi: 15*t=15 | t | 1
vrednost: 4*5*6 | 120
vrednost: 2*1+1 | 3
vrednost: 2*2+1 | 5
resi: (5-v)/2=3-v | v | 1
vrednost: 2^2-4*5 | -16
vrednost: 1^3+2*1-5 | -2
>>

:::simboli
p | polynomial | |
q | quotient on division by $x - x_0$ | |
r | remainder on division by $x - x_0$ | r = p(x_0) |
x | variable of the polynomial | |
x_0 | number in the divisor $x - x_0$ | | | a zero if $p(x_0) = 0$
x_1, x_2, x_3 | zeros of the polynomial | |
a | leading coefficient | | | $a \ne 0$
b, c, d | coefficients of the polynomial $ax^3 + bx^2 + cx + d$ | |
e_1 | sum of the zeros | e_1 = x_1 + x_2 + x_3 | | for a quadratic polynomial $x_1 + x_2$
e_2 | sum of the products of the zeros in pairs | e_2 = x_1 x_2 + x_2 x_3 + x_3 x_1 | | for a quadratic polynomial $x_1 x_2$
e_3 | product of the zeros | e_3 = x_1 x_2 x_3 |
s_n | sum of the $n$-th powers of the zeros | s_n = x_1^n + x_2^n |
:::
