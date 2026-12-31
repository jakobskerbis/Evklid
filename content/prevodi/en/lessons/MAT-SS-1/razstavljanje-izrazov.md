---
izvirnik: f2e75c3bdddd
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A meadow has the shape of a square with side $52\,\mathrm{m}$. In the middle of it is a square pond with side $48\,\mathrm{m}$. You want to sow grass around the pond, and a bag of seed is enough for $50\,\mathrm{m}^2$. How many bags do you buy?

The first way needs two large squares: $52^2 = 2704$ and $48^2 = 2304$, and the difference is $400\,\mathrm{m}^2$. The second way works in your head: $52^2 - 48^2 = (52 - 48)(52 + 48) = 4 \cdot 100 = 400$. You buy $8$ bags.

The second way is quicker because we wrote the difference as a **product**. We call this **factorising**. A product is equal to $0$ only when at least one factor is equal to $0$, so from the factorisation you see immediately when the expression is zero. You will also need factorising to simplify algebraic fractions in one of the following topics.

## Razlaga

**1. What factorising means.** With algebraic expressions you expanded brackets and turned a product into a sum. Factorising is the same equality read in the opposite direction. It is similar to the prime factorisation of a number:

- **Multiplying**: product → sum; with numbers $7 \cdot 13 = 91$, with expressions $3x(x + 2) = 3x^2 + 6x$; the procedure is always the same (every term with every term).
- **Factorising**: sum → product; with numbers $91 = 7 \cdot 13$, with expressions $3x^2 + 6x = 3x(x + 2)$; we look for a pattern, and there are several ways.

The difference is in the procedure: you can always multiply, but when factorising you have to recognise which pattern the expression hides. To factorise an expression means to write it as a product of factors. The factorisation is **complete** when no factor can be factorised any further. You can always check that it is correct: multiply the factors and you must get the original expression.

**2. Taking out a common factor.** We read the distributive law $ab + ac = a(b + c)$ in the opposite direction. The procedure:

1. Find the greatest common divisor of all the coefficients.
2. Take every variable that occurs in all the terms with its smallest exponent.
3. The product of these two parts is the common factor. Divide each term by it and write the quotients in brackets.

Example: in $12x^3y - 18x^2y^2$ the greatest common divisor of the coefficients is $6$, the variable $x$ has the smallest exponent $2$ and the variable $y$ has $1$. The common factor is $6x^2y$ and we have $12x^3y - 18x^2y^2 = 6x^2y(2x - 3y)$. If a whole bracket is a common factor, you take it out in the same way: $a(x+1) + b(x+1) = (a+b)(x+1)$.

:::premisli
What would happen to the second term if from $12x^3y - 18x^2y^2$ we took out $x^3$, which the first term has?
---
The second term has only $x^2$. If we divided it by $x^3$, we would not get a polynomial but a fraction. A common factor must divide all the terms, so we take the smallest exponent.
:::

**Factorising by grouping.** With four terms we group them into two pairs, each with its own common factor, and hope that the same expression appears in the brackets:

$$ax + ay + bx + by = a(x+y) + b(x+y) = (a+b)(x+y).$$

If we take out a negative factor, the sign of every term in the brackets changes: $-a - b = -(a+b)$ and $b - a = -(a - b)$.

**3. Formulas for factorising.** Read the formulas you know from algebraic expressions from right to left:

- two terms with a minus between them, both squares: $a^2 - b^2 = (a-b)(a+b)$, e.g. $9x^2 - 16 = (3x-4)(3x+4)$;
- three terms, square of a sum: $a^2 + 2ab + b^2 = (a+b)^2$, e.g. $x^2 + 10x + 25 = (x+5)^2$;
- three terms, square of a difference: $a^2 - 2ab + b^2 = (a-b)^2$, e.g. $4x^2 - 12x + 9 = (2x-3)^2$.

With a difference of squares it is important to recognise the squares: $9x^2 = (3x)^2$ and $16 = 4^2$. A sum of squares $x^2 + b^2$ (with a plus sign, $b \neq 0$) cannot be factorised into a product $(x + m)(x + n)$ with real numbers $m$ and $n$.

**4. Vieta's rule.** Look at what you get when you multiply two binomials:

$$(x+a)(x+b) = x^2 + (a+b)\,x + a\cdot b.$$

So if a **trinomial** $x^2 + px + q$ is given with the coefficient $p$ of $x$ and the **constant term** $q$, we look for numbers $a$ and $b$ for which

$$a + b = p \qquad \text{and} \qquad a \cdot b = q,$$

and then $x^2 + px + q = (x+a)(x+b)$. First write down all the pairs of integer factors of the number $q$, then find the pair among them with the sum $p$. The signs help you narrow down the search:

- $q > 0$ and $p > 0$: both numbers are positive;
- $q > 0$ and $p < 0$: both numbers are negative;
- $q < 0$ (for any $p$): the numbers have different signs; if $p \neq 0$, the one with the larger absolute value has the same sign as $p$.

Example: $x^2 + 7x + 12$. We are looking for numbers with the sum $7$ and the product $12$. The pairs of factors of the number $12$ are $1\cdot12$, $2\cdot6$, $3\cdot4$. The pair $3$ and $4$ has the sum $7$, so $x^2 + 7x + 12 = (x+3)(x+4)$. If there is no such pair, we cannot factorise the trinomial with integers.

In the simulation below (“Factorising a trinomial”) set the sliders to $3$ and $4$: the tile $x^2$, $7$ strips $x$ and $12$ unit tiles fit together into a rectangle with sides $x + 3$ and $x + 4$. Then set both sliders to $3$ and notice that the rectangle becomes a square $(x + 3)^2$.

:::premisli
For $x^2 + 7x + 12$ the numbers are $3$ and $4$. Predict what signs the numbers have for $x^2 - 7x + 12$, and justify this with the product and the sum, not with a table.
---
Both are negative. The product $12$ is positive, so the numbers have the same sign. The sum $-7$ is negative, so both are negative: $-3$ and $-4$, that is, $x^2 - 7x + 12 = (x-3)(x-4)$.
:::

If there is a coefficient other than $1$ in front of $x^2$, first try to take out a common factor: $2x^2 - 10x + 12 = 2(x^2 - 5x + 6) = 2(x-2)(x-3)$.

**5. The order of steps.** In every question proceed like this:

1. Take out a common factor if there is one.
2. Count the terms in the brackets. Two terms: try a difference of squares. Three: a perfect square or Vieta's rule. Four: group them.
3. Check each factor you get to see whether it can be factorised further.
4. Check by multiplying.

**6. An equation solved by factorising.** Factorising also helps with equations. A product is equal to $0$ exactly when at least one factor is equal to $0$: from $A \cdot B = 0$ it follows that $A = 0$ or $B = 0$. An equation is **factorisable** if we can write it with $0$ on the right and a product of factors on the left. You solve it in three steps: move all the terms to the left, factorise the left-hand side, set each factor equal to $0$.

Example: $x^3 = x^2 + 6x$. To the left: $x^3 - x^2 - 6x = 0$. We take out $x$: $x(x^2 - x - 6) = 0$. The numbers with the sum $-1$ and the product $-6$ are $2$ and $-3$, so $x(x + 2)(x - 3) = 0$. The solutions are $x_1 = 0$, $x_2 = -2$ and $x_3 = 3$. Check for $x = 3$: the left-hand side is $27$, the right-hand side $9 + 18 = 27$.

Watch out for two traps. Do not divide the equation by $x$, because you would lose the solution $x = 0$. The conclusion “at least one factor is $0$” holds only when the product is $0$: from $x(x + 2) = 15$ it does not follow that $x = 15$. First write $x^2 + 2x - 15 = 0$, so $(x + 5)(x - 3) = 0$ and $x_1 = -5$, $x_2 = 3$. You will solve more equations by factorising, including ones where you group the terms into pairs, in the topic on the quadratic equation.

## Rešeni primeri

### Example 1 (easier)

Factorise the expression $12a^2b - 18ab^2 + 6ab$.

**Podatki:** the expression $12a^2b - 18ab^2 + 6ab$ with three terms
**Iščemo:** the complete factorisation of the expression into a product

:::formula
$ab + ac + ad = a(b + c + d)$
:::

**Rešitev:**

1. The coefficients are $12$, $18$ and $6$. Their greatest common divisor is $6$.
2. The variable $a$ occurs with the exponents $2$, $1$, $1$ (the smallest is $1$), the variable $b$ with the exponents $1$, $2$, $1$ (the smallest is $1$). The common factor is $6ab$.
3. We divide the individual terms: $12a^2b : 6ab = 2a$, $18ab^2 : 6ab = 3b$, $6ab : 6ab = 1$.
4. We write: $12a^2b - 18ab^2 + 6ab = 6ab(2a - 3b + 1)$.
5. Check: $6ab \cdot 2a = 12a^2b$, $6ab \cdot 3b = 18ab^2$, $6ab \cdot 1 = 6ab$. It agrees.
6. Answer: $12a^2b - 18ab^2 + 6ab = 6ab(2a - 3b + 1)$.

### Example 2 (medium)

A rectangular forest clearing has an area of $(x^2 - 5x - 14)\,\mathrm{m}^2$, where $x > 7$. The sides are binomials of the form $x + a$ and $x + b$ with integers $a$ and $b$. Find them and calculate how long they are for $x = 17$.

**Podatki:** area $(x^2 - 5x - 14)\,\mathrm{m}^2$, so $p = -5$ and $q = -14$; $x > 7$; then $x = 17$
**Iščemo:** the sides $x + a$ and $x + b$ and their lengths for $x = 17$

:::formula
Vieta's rule: $x^2 + px + q = (x+a)(x+b)$, if $a + b = p$ and $a \cdot b = q$.
:::

**Rešitev:**

1. We are looking for numbers with the sum $-5$ and the product $-14$.
2. The product is negative, so the numbers have different signs. The sum is negative, so the one with the larger absolute value has a minus sign.
3. The pairs of factors of the number $14$ are $1 \cdot 14$ and $2 \cdot 7$. For the pair $1$ and $-14$ the sum is $-13$, and for the pair $2$ and $-7$ it is $2 + (-7) = -5$. The second pair fits.
4. We write $a = 2$ and $b = -7$: $x^2 - 5x - 14 = (x+2)(x-7)$.
5. Check: $(x+2)(x-7) = x^2 - 7x + 2x - 14 = x^2 - 5x - 14$. It agrees.
6. For $x = 17$: $x + 2 = 19$ and $x - 7 = 10$. The condition $x > 7$ makes sure that $x - 7$ is also a positive length.
7. Verification: $19 \cdot 10 = 190$ and $17^2 - 5 \cdot 17 - 14 = 190$.
8. Answer: the sides of the clearing are $(x + 2)\,\mathrm{m}$ and $(x - 7)\,\mathrm{m}$, and for $x = 17$ they measure $19\,\mathrm{m}$ and $10\,\mathrm{m}$.

### Example 3 (harder)

Factorise the expression $2x^3 + 4x^2 - 18x - 36$ completely.

**Podatki:** the expression $2x^3 + 4x^2 - 18x - 36$ with four terms
**Iščemo:** the complete factorisation of the expression into a product

:::formula
$ab + ac = a(b + c)$, $\quad ax + ay + bx + by = (a+b)(x+y)$, $\quad a^2 - b^2 = (a-b)(a+b)$
:::

**Rešitev:**

1. All the coefficients are divisible by $2$, so we take out $2$: $2x^3 + 4x^2 - 18x - 36 = 2(x^3 + 2x^2 - 9x - 18)$.
2. There are four terms in the brackets. We group the first two and the last two: $x^2(x+2) - 9(x+2)$.
3. We take out the common factor $(x+2)$: $(x+2)(x^2 - 9)$.
4. The second factor is a difference of squares, $x^2 - 9 = (x-3)(x+3)$.
5. Altogether: $2(x+2)(x-3)(x+3)$.
6. Check: $(x-3)(x+3) = x^2 - 9$, then $(x+2)(x^2-9) = x^3 + 2x^2 - 9x - 18$, and after multiplying by $2$ we get $2x^3 + 4x^2 - 18x - 36$. We also check for $x = 1$: the original expression is $2 + 4 - 18 - 36 = -48$, and the factorisation $2 \cdot 3 \cdot (-2) \cdot 4 = -48$.
7. Answer: $2x^3 + 4x^2 - 18x - 36 = 2(x+2)(x-3)(x+3)$.

### Example 4: now it's your turn

A square field of sunflowers has side $(x + 3)\,\mathrm{m}$, where $x > 3$. The farmer reduces it to a square with side $(x - 3)\,\mathrm{m}$. By how many square metres does the area decrease? Factorise and simplify the expression.

**Podatki:** original side $(x + 3)\,\mathrm{m}$, new side $(x - 3)\,\mathrm{m}$, $x > 3$
**Iščemo:** the difference of the areas $(x + 3)^2 - (x - 3)^2$ in the shortest possible form

:::formula
$a^2 - b^2 = (a - b)(a + b)$, where $a = x + 3$ and $b = x - 3$
:::

**Rešitev:**

1. The difference of the areas is a difference of squares, so there is no need to square the brackets.
2. We write: $(x + 3)^2 - (x - 3)^2 = \big[(x + 3) - (x - 3)\big]\big[(x + 3) + (x - 3)\big]$.
3. Simplify both brackets yourself and multiply them, then check:

:::premisli
What is the difference of the areas? Check for $x = 10$.
---
The first bracket is $x + 3 - x + 3 = 6$, the second $2x$, so the difference is $6 \cdot 2x = 12x\,\mathrm{m}^2$. For $x = 10$: $13^2 - 7^2 = 169 - 49 = 120$ and $12 \cdot 10 = 120$.
:::

## Pogoste napake

- **Forgetting the number one when taking out a factor.** You write $4x^2 + 4x = 4x \cdot x$. Reason: when a whole term is equal to the common factor, what remains is not nothing but $1$. Correct: $4x^2 + 4x = 4x(x + 1)$. Check: $4x(x+1) = 4x^2 + 4x$.
- **The factorisation is not complete.** You write $6x^2 - 9x = 3(2x^2 - 3x)$ or stop at $x^4 - 16 = (x^2-4)(x^2+4)$. Reason: you did not take out the greatest common factor (including the variable), or you did not look whether any factor can be factorised further. Correct: $6x^2 - 9x = 3x(2x - 3)$ and $x^4 - 16 = (x-2)(x+2)(x^2+4)$.
- **Wrong sign when taking out a minus.** You write $-x^2 + 4x = -x(x + 4)$. Reason: when you take out $-x$, the signs of both terms in the brackets are reversed. Correct: $-x^2 + 4x = -x(x - 4)$. Check: $-x \cdot x = -x^2$ and $-x \cdot (-4) = 4x$.
- **Mixing up the formulas.** You write $x^2 + 9 = (x+3)^2$ or $x^2 - 9 = (x-3)^2$. Reason: $(x+3)^2 = x^2 + 6x + 9$ has a middle term, a difference of squares does not, and $x^2 + 9$ cannot be factorised. Correct: $x^2 - 9 = (x-3)(x+3)$, while the expression $x^2 + 9$ stays unfactorised.
- **Vieta's rule with the wrong signs.** For $x^2 - 5x + 6$ you write $(x+2)(x+3)$, because $2 \cdot 3 = 6$. Reason: you checked only the product and not the sum; $2 + 3 = 5$, not $-5$. Correct: you are looking for numbers with the sum $-5$ and the product $6$, which are $-2$ and $-3$, so $x^2 - 5x + 6 = (x-2)(x-3)$.

## Povzetek

- To **factorise** means to write a sum as a product.
- Check: multiply the factors back.

**Taking out a common factor:**

$$ab + ac = a(b + c)$$

- Take the greatest common divisor of the coefficients and every variable with its smallest exponent.
- Watch out for a term that becomes $1$.

**By grouping:**

$$ax + ay + bx + by = (a + b)(x + y)$$

**Difference of squares:**

$$a^2 - b^2 = (a - b)(a + b)$$

- You cannot factorise the sum $x^2 + b^2$ ($b \neq 0$) with real numbers.

**Perfect square:**

$$a^2 \pm 2ab + b^2 = (a \pm b)^2$$

**Vieta's rule** ($a + b = p$, $a \cdot b = q$):

$$x^2 + px + q = (x + a)(x + b)$$

- **The order**: common factor, then a formula according to the number of terms, then look at all the factors, and finally check.
- **An equation solved by factorising**: everything to the left, factorise the left-hand side, set each factor equal to $0$.
- A product is $0$ exactly when at least one factor is $0$.

## Ponovitev

**Formule**
- $ab + ac = a(b + c)$ (learn by heart)
- $ax + ay + bx + by = (a + b)(x + y)$ (learn by heart)
- $a^2 - b^2 = (a - b)(a + b)$ (learn by heart)
- $a^2 \pm 2ab + b^2 = (a \pm b)^2$ (learn by heart)
- $x^2 + px + q = (x + a)(x + b)$, $a + b = p$, $a \cdot b = q$ (learn by heart)

**Postopek**
1. Take out the greatest common factor.
2. Count the terms: two, difference of squares; three, perfect square or Vieta; four, by grouping.
3. Look at all the factors and factorise further.
4. Check: multiply the factors back.
5. When solving an equation by factorising, set each factor equal to $0$.

**Pazi na**
- When taking out a factor, $1$ remains: $4x^2 + 4x = 4x(x + 1)$.
- When you take out $-x$, reverse the signs: $-x^2 + 4x = -x(x - 4)$.
- With Vieta check the sum and the product: $x^2 - 5x + 6 = (x - 2)(x - 3)$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Factorise the expression $x^4 - 13x^2 + 36$ completely.

**Rešitev:**

1. The expression is a trinomial in $x^2$: we are looking for numbers with the sum $-13$ and the product $36$. These are $-4$ and $-9$, so $x^4 - 13x^2 + 36 = (x^2 - 4)(x^2 - 9)$.
2. Both factors are differences of squares: $x^2 - 4 = (x - 2)(x + 2)$ and $x^2 - 9 = (x - 3)(x + 3)$.
3. Check for $x = 1$: the original expression is $1 - 13 + 36 = 24$, and the factorisation $(-1) \cdot 3 \cdot (-2) \cdot 4 = 24$.
4. Answer: $x^4 - 13x^2 + 36 = (x - 2)(x + 2)(x - 3)(x + 3)$.

**Točkovanje:** 1 mark for the factorisation $(x^2 - 4)(x^2 - 9)$ by Vieta's rule, 1 mark for using the difference of squares on both factors, 1 mark for the complete factorisation $(x - 2)(x + 2)(x - 3)(x + 3)$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The expression $x^3 - 2x^2 - 4x + 8$ is given.

a) Factorise the expression completely; write equal factors as a power. (3 marks)
b) Solve the equation $x^3 - 2x^2 - 4x + 8 = 0$. (2 marks)
c) Using the factorisation, calculate the value of the expression for $x = 52$ without a calculator. (2 marks)

**Rešitev:**

1. a) We group the first two and the last two terms: $x^2(x - 2) - 4(x - 2)$.
2. a) We take out the common factor $x - 2$: $(x - 2)(x^2 - 4)$.
3. a) The second factor is a difference of squares, $x^2 - 4 = (x - 2)(x + 2)$, so the expression is equal to $(x - 2)(x - 2)(x + 2) = (x - 2)^2(x + 2)$. Check for $x = 1$: $1 - 2 - 4 + 8 = 3$ and $(-1)^2 \cdot 3 = 3$.
4. b) The equation is $(x - 2)^2(x + 2) = 0$. A product is equal to $0$ exactly when at least one factor is equal to $0$.
5. b) From $x - 2 = 0$ we get $x_1 = 2$ (the factor $x - 2$ occurs twice, but gives the same solution), and from $x + 2 = 0$ we get $x_2 = -2$.
6. c) For $x = 52$ we have $x - 2 = 50$ and $x + 2 = 54$, so the value is $50^2 \cdot 54 = 2500 \cdot 54$.
7. c) $2500 \cdot 54 = 2500 \cdot 50 + 2500 \cdot 4 = 125\,000 + 10\,000 = 135\,000$.
8. Answer: $x^3 - 2x^2 - 4x + 8 = (x - 2)^2(x + 2)$; the solutions of the equation are $2$ and $-2$; for $x = 52$ the value of the expression is $135\,000$.

**Točkovanje:** a) 1 mark for grouping into pairs $x^2(x - 2) - 4(x - 2)$, 1 mark for $(x - 2)(x^2 - 4)$, 1 mark for the complete factorisation $(x - 2)^2(x + 2)$; b) 1 mark for justifying that a product is $0$ when at least one factor is $0$, 1 mark for both solutions $2$ and $-2$; c) 1 mark for the product $50^2 \cdot 54$, 1 mark for the result $135\,000$.

### Oral question 1

:::premisli
What does it mean to factorise an algebraic expression, and when is the factorisation complete?
---
To factorise an expression means to write it as a product of factors. Factorising is the reverse of multiplying, so we check that it is correct by multiplying the factors and getting the original expression. The factorisation is complete when no factor can be factorised any further. So we first take out the greatest common factor and then check each factor we get to see whether it can still be factorised.
:::

### Oral question 2

:::premisli
Justify Vieta's rule for factorising the trinomial $x^2 + px + q$ and explain how the signs of $p$ and $q$ help you find the numbers.
---
If we multiply $(x + a)(x + b)$, we get $x^2 + (a + b)x + ab$. So the trinomial $x^2 + px + q$ is equal to $(x + a)(x + b)$ if $a + b = p$ and $a \cdot b = q$. If $q > 0$, the numbers have the same sign, namely the sign of the number $p$. If $q < 0$, the numbers have different signs, and if $p \neq 0$, the one with the larger absolute value has the sign of the number $p$.
:::

### Oral question 3

:::premisli
Prove that the expression $x^2 + c$, where $c > 0$, cannot be factorised into a product $(x + a)(x + b)$ with real numbers $a$ and $b$.
---
Suppose that $x^2 + c = (x + a)(x + b)$ held for every $x$. For $x = -a$ the right-hand side is equal to $0$, because the first factor is equal to $0$. For $x = -a$ the left-hand side is equal to $a^2 + c$, which is positive, because $a^2 \ge 0$ and $c > 0$. This is a contradiction, so there is no such factorisation with real numbers.
:::

## Drugače: Na sliki

Imagine the expressions as areas of rectangles.

**Taking out a common factor.** A rectangle with height $a$ and width $b + c$ is made up of two rectangles that have height $a$ and widths $b$ and $c$. Their areas are $ab$ and $ac$. The whole area is $a(b+c)$ and also $ab + ac$. Factorising means that you stick two rectangles with the common side $a$ together.

**Difference of squares.** From a square with side $a$ cut out a square with side $b$ in the lower right corner. What remains is an L-shaped figure with area $a^2 - b^2$. Cut it into an upper strip (height $a-b$, width $a$) and a lower left piece (height $b$, width $a-b$). Rotate the second piece and stick it to the right of the first. You get a rectangle with height $a-b$ and width $a+b$, so $a^2 - b^2 = (a-b)(a+b)$.

**Vieta's rule.** We divide a rectangle with sides $x+3$ and $x+4$ into four parts:

| | $x$ | $4$ |
|---|---|---|
| $x$ | $x^2$ | $4x$ |
| $3$ | $3x$ | $12$ |

The sum of the areas is $x^2 + 4x + 3x + 12 = x^2 + 7x + 12$. The middle term came from $4x + 3x$, so $7 = 3 + 4$, and the last term from $3 \cdot 4 = 12$.

## Drugače: Iz vsakdanjega življenja

**Shopping.** You buy $12$ exercise books at $z$ euros each and $12$ pencils at $s$ euros each. You pay $12z + 12s$. It is easier to first calculate the price of one set and multiply it: $12(z + s)$. This is taking out a common factor in practice. With numbers: $37 \cdot 8 + 37 \cdot 2 = 37 \cdot 10 = 370$.

**Mental arithmetic.** You use the difference of squares for quick calculations: $98 \cdot 102 = (100-2)(100+2) = 100^2 - 2^2 = 10\,000 - 4 = 9\,996$. Likewise $47 \cdot 53 = (50-3)(50+3) = 50^2 - 3^2 = 2\,491$.

**Dimensions.** A rectangular terrace has an area of $x^2 + 7x + 12$ square metres. When drawing the plan, the worker needs to know how long the sides are. The factorisation $(x+3)(x+4)$ tells us that the sides are $x+3$ and $x+4$ metres long. For $x = 2$ this is a rectangle $5\,\text{m} \times 6\,\text{m}$ with area $30\,\text{m}^2$, which agrees with $4 + 14 + 12 = 30$.

## Drugače: Korak za korakom s številkami

**Question A:** factorise $4x^3 - 36x$.

| Step | What we do | Result |
|---|---|---|
| 1 | We take out $4x$ (the coefficients are $4$ and $36$, $D(4, 36) = 4$; $x$ with the smallest exponent $1$) | $4x(x^2 - 9)$ |
| 2 | The second factor is a difference of squares $x^2 - 3^2$ | $4x(x-3)(x+3)$ |
| 3 | Check for $x = 2$: original expression $4 \cdot 8 - 72 = -40$, factorisation $4 \cdot 2 \cdot (-1) \cdot 5 = -40$ | equal |

The check for $x = 3$ is even more interesting: the original expression is $4 \cdot 27 - 108 = 0$, and in the factorisation the factor $x - 3 = 0$, so the product is $0$.

**Question B:** factorise $x^2 + 2x - 24$. We are looking for numbers with the sum $2$ and the product $-24$. Since the sum is positive, the larger number has a plus sign:

| Pair (product $-24$) | Sum |
|---|---|
| $-1$ and $24$ | $23$ |
| $-2$ and $12$ | $10$ |
| $-3$ and $8$ | $5$ |
| $-4$ and $6$ | $2$ |

The last pair has the sum $2$, so $x^2 + 2x - 24 = (x-4)(x+6)$. Check for $x = 1$: the original expression is $1 + 2 - 24 = -21$, and the factorisation $(-3) \cdot 7 = -21$.

## Drugače: Bolj natančno

**Why Vieta's rule works.** From $(x+a)(x+b) = x^2 + bx + ax + ab = x^2 + (a+b)x + ab$ you see that the coefficient of $x$ is the sum of the numbers $a$ and $b$, and the constant term is their product. Comparing with $x^2 + px + q$ gives exactly the conditions $a + b = p$ and $a \cdot b = q$.

**Why a sum of squares cannot be factorised.** Suppose that $x^2 + 1 = (x+a)(x+b)$ held for all $x$. For $x = -a$ the right-hand side would be equal to $0$, and the left-hand side to $a^2 + 1 \ge 1$. This is a contradiction. The same holds for $x^2 + c$ with every $c > 0$.

**It depends on the set of numbers.** The expression $x^2 - 2$ cannot be factorised with integers, but with real numbers $x^2 - 2 = (x - \sqrt{2})(x + \sqrt{2})$. In this topic we factorise with integers, and the difference of squares works whenever both terms are squares.

**Trinomials in which the coefficient of $x^2$ is not $1$.** For $2x^2 + 7x + 3$ find numbers with the sum $7$ and the product $2 \cdot 3 = 6$. These are $1$ and $6$. We split the middle term: $2x^2 + x + 6x + 3 = x(2x+1) + 3(2x+1) = (2x+1)(x+3)$. Check: $(2x+1)(x+3) = 2x^2 + 6x + x + 3 = 2x^2 + 7x + 3$.

## Preveri se

? Which division of a rectangle matches the trinomial $x^2 + 7x + 10$?
- Sides $x + 3$ and $x + 4$, parts $x^2$, $3x$, $4x$, $12$
~ The sum $3 + 4 = 7$ is right, but the product is $12$, not $10$. You have to check both conditions.
+ Sides $x + 2$ and $x + 5$, parts $x^2$, $2x$, $5x$, $10$
- Sides $x + 1$ and $x + 10$, parts $x^2$, $x$, $10x$, $10$
~ The product $1 \cdot 10 = 10$ is right, but the sum is $11$. The middle part would be $11x$.
> We are looking for numbers with the sum $7$ and the product $10$: these are $2$ and $5$. The parts $2x + 5x = 7x$ give the middle term, the part $2 \cdot 5 = 10$ the constant term.

? (no calculator) What is $x^2 + 4x + 4$ for $x = 98$?
= 10000 | 0
~ 9608 | This is $98^2 + 2^2$. The expression is $(x + 2)^2$, which is not equal to $x^2 + 4$, because it also has the middle term $4x$.
~ 9600 | This is $(98 - 2)(98 + 2)$, a difference of squares. Here both signs are plus, so this is the square of a sum.
~ 9604 | This is only $98^2$. You forgot the terms $4x + 4$.
> $x^2 + 4x + 4 = (x + 2)^2$, and for $x = 98$ this is $100^2 = 10\,000$.

? Why can we not factorise the expression $x^2 + 9$ into $(x + a)(x + b)$ with real $a$ and $b$?
- Because $9$ is not a square.
~ $9 = 3^2$ is a square. The obstacle is the plus sign between the terms, not the number $9$.
- Because it has no common factor.
~ $x^2 - 9$ has no common factor either, but we factorise it into $(x - 3)(x + 3)$.
+ Because we would need $a + b = 0$ and $a \cdot b = 9$, and there are no such real numbers.
- We can: $x^2 + 9 = (x + 3)^2$.
~ $(x + 3)^2 = x^2 + 6x + 9$ has the middle term $6x$, which is not in $x^2 + 9$.
> There is no term with $x$, so $p = 0$. From $a + b = 0$ it follows that $b = -a$ and $a \cdot b = -a^2 \le 0$, which cannot be $9$.

? The factorisation is $(x - 3)(x + 5)$. Which trinomial did we factorise?
- $x^2 - 2x - 15$
~ The sum is $-3 + 5 = 2$, not $-2$. The signs are swapped.
+ $x^2 + 2x - 15$
- $x^2 + 2x + 15$
~ The product $(-3) \cdot 5$ is negative, so the constant term is $-15$.
- $x^2 + 8x - 15$
~ You have to add the numbers with their signs, $-3 + 5 = 2$, not $3 + 5$.
> $(x - 3)(x + 5) = x^2 + 5x - 3x - 15 = x^2 + 2x - 15$.

? A rectangular field has an area of $(x^2 - x - 12)\,\mathrm{m}^2$, where $x > 4$, and one side measures $(x + 3)\,\mathrm{m}$. How long is the other?
- $(x + 4)\,\mathrm{m}$
~ You checked only $3 \cdot 4 = 12$ without the sign. $(x + 3)(x + 4) = x^2 + 7x + 12$.
- $(x - 2)\,\mathrm{m}$
~ You looked only for the sum, and with $p = 1$ instead of $-1$: $3 + (-2) = 1$. But the product is $3 \cdot (-2) = -6$, not $-12$: $(x + 3)(x - 2) = x^2 + x - 6$.
+ $(x - 4)\,\mathrm{m}$
> We are looking for $b$ with $3 + b = -1$ and $3 \cdot b = -12$, so $b = -4$. Check: $(x + 3)(x - 4) = x^2 - x - 12$.

? (no calculator) Enter the largest solution of the equation $x^2 - 3x = 28$.
= 7 | 0
~ 31 | From $x(x - 3) = 28$ you concluded that $x = 28$ or $x - 3 = 28$. The conclusion “at least one factor is $0$” holds only when there is $0$ on the right.
~ 4 | The numbers $-4$ and $7$ have the sum $3$, not $-3$. The right ones are $4$ and $-7$, so $(x + 4)(x - 7) = 0$.
> To the left: $x^2 - 3x - 28 = 0$. The numbers with the sum $-3$ and the product $-28$ are $4$ and $-7$, so $(x + 4)(x - 7) = 0$. The solutions are $-4$ and $7$, and the larger one is $7$.

<<RACUN
enako: x^4-13*x^2+36 | (x^2-4)*(x^2-9)
enako: x^4-13*x^2+36 | (x-2)*(x+2)*(x-3)*(x+3)
vrednost: 1-13+36 | 24
enako: x^3-2*x^2-4*x+8 | (x-2)*(x^2-4)
enako: x^3-2*x^2-4*x+8 | (x-2)^2*(x+2)
vrednost: 1-2-4+8 | 3
resi: x^3-2*x^2-4*x+8=0 | x | -2, 2
vrednost: 2500*54 | 135000
vrednost: 52^3-2*52^2-4*52+8 | 135000
vrednost: 50^2*54 | 135000
enako: x^3-x^2-6*x | x*(x+2)*(x-3)
resi: x^3=x^2+6*x | x | -2, 0, 3
vrednost: 3^2+6*3 | 27
enako: x^2+2*x-15 | (x+5)*(x-3)
resi: x*(x+2)=15 | x | -5, 3
enako: x^2-3*x-28 | (x+4)*(x-7)
resi: x^2-3*x=28 | x | -4, 7
vrednost: 7*(7-3) | 28
vrednost: 28+3 | 31
vrednost: -4+7 | 3
>>

:::simboli
x, y | variables | | | in an equation solved by factorising (point 6 of the explanation) $x$ is the unknown
x_1, x_2, x_3 | solutions of an equation solved by factorising | | |
A, B | factors of the product in an equation solved by factorising | | | from $A \cdot B = 0$ it follows that $A = 0$ or $B = 0$
a, b | numbers with the sum $p$ and the product $q$ (Vieta's rule) | | | in $ab + ac$, $a$ is the common factor, in $a^2 - b^2$ they are the bases, in Example 1 the variables
c, d | terms in the brackets after taking out a common factor | | | in $x^2 + c$, $c$ is a positive number
p | coefficient of $x$ in the trinomial | p = a + b | |
q | constant term of the trinomial | q = a \cdot b | |
:::
