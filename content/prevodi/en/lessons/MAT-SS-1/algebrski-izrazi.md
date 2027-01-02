---
izvirnik: d84443ecc2d6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At home, find a square baking tray and measure its side with a ruler. Say it measures $20\,\text{cm}$. For the bottom you need $20 \cdot 20 = 400\,\text{cm}^2$ of baking paper. Now imagine a larger tray whose side is $5\,\text{cm}$ longer. How much paper do you need for it?

Many people quickly say $400 + 5^2 = 425\,\text{cm}^2$. Measure or calculate: $25 \cdot 25 = 625\,\text{cm}^2$. A whole $200\,\text{cm}^2$ is missing. Put the small sheet of paper in the corner of the large tray and you will see the answer: along two edges two strips are left uncovered, each measuring $20\,\text{cm} \times 5\,\text{cm}$.

With letters we carry out this reasoning for all trays at once. We raise letters to powers and multiply them by the same rules as numbers, so your knowledge of powers helps you here. You will need the rules for multiplying expressions in factorising, in algebraic fractions and in solving equations.

## Razlaga

**1. An algebraic expression and its value.** An algebraic expression is an expression made of numbers and letters (**variables**) connected by arithmetic operations. We get its **value** by substituting numbers for the letters. Take the expression $3x^2 - 5x + 2$. At $x = 2$ its value is $3 \cdot 4 - 10 + 2 = 4$. At $x = -1$ it is $3 \cdot (-1)^2 - 5 \cdot (-1) + 2 = 3 + 5 + 2 = 10$. When substituting, always write a negative number in brackets. An expression has no equals sign and claims nothing; only an equation, for example $3x^2 - 5x + 2 = 4$, is a statement in which the letter is an unknown (we compare expressions and equations in more detail in linear equations).

**2. Monomial.** A monomial is a product of a number and powers of variables, for example $-4a^2b^3$. The number $-4$ is the **coefficient**, and the **degree** of the monomial is the sum of the exponents: $2 + 3 = 5$. Two monomials are **like terms** if they have the same **variable part** (everything that remains when you ignore the coefficient): $5ab$ and $-2ab$ are like terms, $5ab$ and $5a^2b$ are not.

- We add like monomials by adding the coefficients, while the variable part stays: $5ab - 2ab = 3ab$. Unlike monomials cannot be combined.
- We multiply monomials by multiplying the coefficients and multiplying the powers of the same variable by the rule $a^m \cdot a^n = a^{m+n}$: $(-3a^2b) \cdot (4ab^3) = -12a^3b^4$.

**3. Polynomial.** A sum of monomials is a **polynomial**. A polynomial with two terms is a binomial (for example $a + b$), and one with three is a trinomial (for example $2x^3 - 5x + 7$). The degree of a polynomial is the highest degree of its terms, so for $2x^3 - 5x + 7$ it is $3$. We usually arrange the terms in descending powers.

When adding and subtracting polynomials, we remove the brackets and collect like terms. Watch the rule: **a minus in front of brackets changes the sign of every term in the brackets**.

$$(3x^2 - 2x + 1) - (x^2 + 4x - 5) = 3x^2 - 2x + 1 - x^2 - 4x + 5 = 2x^2 - 6x + 6$$

**4. Multiplying a monomial by a polynomial.** We use the distributive law $a(b + c) = ab + ac$: we multiply every term in the brackets by the monomial.

$$-2x(3x^2 - x + 4) = -6x^3 + 2x^2 - 8x$$

**5. Multiplying polynomials.** We multiply every term of the first polynomial by every term of the second, then collect like terms:

$$(a + b)(c + d) = ac + ad + bc + bd.$$

For example $(2x + 3)(x - 5) = 2x^2 - 10x + 3x - 15 = 2x^2 - 7x - 15$. If the first polynomial has $m$ terms and the second $n$, there are $m \cdot n$ terms before collecting; so for two binomials there are four.

**6. Square of a binomial.** Let us go back to the baking tray. We compare the square of the sum with the sum of the squares for a few pairs of numbers:

| $a + b$ | $(a + b)^2$ | $a^2 + b^2$ |
|---|---|---|
| $3 + 2$ | $25$ | $13$ |
| $5 + 1$ | $36$ | $26$ |
| $4 + 3$ | $49$ | $25$ |
| $20 + 5$ | $625$ | $425$ |

The differences between the second and third columns are, in order, $12$, $10$, $24$ and $200$. They are not random. For $3 + 2$ we have $12 = 2 \cdot 3 \cdot 2$, for $5 + 1$ we have $10 = 2 \cdot 5 \cdot 1$. Check that the same pattern holds in the other two rows as well.

:::premisli
What pattern do you see in the differences? Use it to predict the difference $(10 + 3)^2 - (10^2 + 3^2)$ before you calculate. Then check.
---
By the pattern it is $2 \cdot 10 \cdot 3 = 60$. Check: $169 - 109 = 60$.
:::

So the difference is always $2ab$. Why exactly $2ab$? We cut a square with side $a + b$ (the bottom of the tray) with one horizontal and one vertical cut:

| | $a$ | $b$ |
|---|---|---|
| $a$ | $a^2$ | $ab$ |
| $b$ | $ab$ | $b^2$ |

We get two squares, $a^2$ and $b^2$, and two rectangles $ab$.

The calculation gives the same: $(a + b)^2 = (a + b)(a + b) = a^2 + ab + ba + b^2$. Because $ba = ab$, the rule for the **square of a binomial** holds:

$$(a + b)^2 = a^2 + 2ab + b^2$$

$$(a - b)^2 = a^2 - 2ab + b^2$$

In words: the square of the first term, twice the product of the two terms and the square of the second term. For a difference the minus is only in the middle term, since $(-b)^2 = b^2$. Examples: $(x + 4)^2 = x^2 + 8x + 16$ and $(3x - 2)^2 = (3x)^2 - 2 \cdot 3x \cdot 2 + 2^2 = 9x^2 - 12x + 4$.

In the simulation below (“Multiplying expressions and the square of a binomial”) set the sliders a and b to the same number, for example $3$. Notice that the square $(x + 3)^2$ splits into the square $x^2$, two equal rectangles $3x$ and the small square $9$, as predicted by $(x + 3)^2 = x^2 + 6x + 9$.

**7. Product of a sum and a difference.** In $(a + b)(a - b) = a^2 - ab + ab - b^2$ the middle terms cancel:

$$(a + b)(a - b) = a^2 - b^2.$$

The result is a difference of squares. Example: $(2x + 5)(2x - 5) = 4x^2 - 25$.

In the simulation also set a = 3 and b = −3: the rectangles $3x$ and $-3x$ cancel out (the red parts have negative area), so $(x + 3)(x - 3) = x^2 - 9$ remains.

**8. Cube of a binomial.** Build a large cube with an edge of $3$ cubes out of sugar cubes. You need $3^3 = 27$ cubes, not $2^3 + 1^3 = 9$. Split the edge into $2 + 1$ and take the cube apart: you get a cube $2 \cdot 2 \cdot 2 = 8$, three slabs of $2 \cdot 2 \cdot 1$ (altogether $12$), three rods of $2 \cdot 1 \cdot 1$ (altogether $6$) and one single cube. Indeed $8 + 12 + 6 + 1 = 27$.

The calculation gives the same. We derive the cube from the square: $(a + b)^3 = (a + b)^2(a + b) = (a^2 + 2ab + b^2)(a + b)$. We multiply every term by every term: $a^3 + a^2b + 2a^2b + 2ab^2 + ab^2 + b^3$. We collect like terms:

$$(a + b)^3 = a^3 + 3a^2b + 3ab^2 + b^3$$

$$(a - b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$$

The coefficients are $1, 3, 3, 1$. The powers of the first term decrease from left to right, the powers of the second increase. For a difference the signs alternate: $+, -, +, -$. Examples: $(x + 2)^3 = x^3 + 6x^2 + 12x + 8$ and $(x - 2)^3 = x^3 - 6x^2 + 12x - 8$.

:::premisli
You take apart a cube with edge $4 = 3 + 1$ in the same way. How many sugar cubes are in the three slabs and how many in the three rods?
---
The slabs are $3 \cdot 3 \cdot 1$, altogether $3 \cdot 9 = 27$ cubes. The rods are $3 \cdot 1 \cdot 1$, altogether $9$ cubes. With the large cube of $27$ and one single cube this is $27 + 27 + 9 + 1 = 64 = 4^3$.
:::

**9. Overview.**

| Expression | Result |
|---|---|
| $(a + b)^2$ | $a^2 + 2ab + b^2$ |
| $(a - b)^2$ | $a^2 - 2ab + b^2$ |
| $(a + b)(a - b)$ | $a^2 - b^2$ |

In order, these are the square of a sum, the square of a difference and the product of a sum and a difference. The cube of a sum and the cube of a difference:

$$(a + b)^3 = a^3 + 3a^2b + 3ab^2 + b^3$$

$$(a - b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$$

We can replace the letters $a$ and $b$ with any expressions, including monomials: for $(2x - 5)^2$ we have $a = 2x$ and $b = 5$.

**10. Check.** You check an expanded expression by substituting the same small number into the original and into the expanded expression. If the values do not match, you have made a mistake. Do not choose zero, because then most of the terms vanish and the mistake stays hidden.

## Rešeni primeri

### Example 1 (easier)

Simplify the expression $(2x^2 - 3x + 5) - (x^2 + 4x - 7)$ and calculate its value for $x = 2$.

**Podatki:** the expression $(2x^2 - 3x + 5) - (x^2 + 4x - 7)$, value of the variable $x = 2$
**Iščemo:** the simplified expression and its value at $x = 2$

:::formula
A minus in front of brackets changes the sign of every term inside: $-(p + q - r) = -p - q + r$. We collect like terms: $m x^k + n x^k = (m + n) x^k$.
:::

**Rešitev:**

1. We remove the second brackets and change the signs: $2x^2 - 3x + 5 - x^2 - 4x + 7$.
2. We collect the terms with $x^2$: $2x^2 - x^2 = x^2$. We collect the terms with $x$: $-3x - 4x = -7x$. We collect the numbers: $5 + 7 = 12$.
3. The simplified expression is $x^2 - 7x + 12$.
4. The value at $x = 2$: $2^2 - 7 \cdot 2 + 12 = 4 - 14 + 12 = 2$.
5. Check with the original expression: $(2 \cdot 4 - 6 + 5) - (4 + 8 - 7) = 7 - 5 = 2$. The results match.
6. Answer: the expression is equal to $x^2 - 7x + 12$, and its value at $x = 2$ is $2$.

### Example 2 (medium)

Expand and simplify the expression $(3x - 2)(2x + 5) - (x - 4)(x + 4)$.

**Podatki:** the expression $(3x - 2)(2x + 5) - (x - 4)(x + 4)$
**Iščemo:** the simplified expression without brackets

:::formula
$(a + b)(c + d) = ac + ad + bc + bd$ and $(a + b)(a - b) = a^2 - b^2$
:::

**Rešitev:**

1. The first product (every term by every term): $(3x - 2)(2x + 5) = 6x^2 + 15x - 4x - 10 = 6x^2 + 11x - 10$.
2. The second product is the product of a sum and a difference: $(x - 4)(x + 4) = x^2 - 16$.
3. We put the second result in brackets, because there is a minus in front of it: $(6x^2 + 11x - 10) - (x^2 - 16) = 6x^2 + 11x - 10 - x^2 + 16$.
4. We collect like terms: $6x^2 - x^2 = 5x^2$, the term $11x$ stays, $-10 + 16 = 6$. Result: $5x^2 + 11x + 6$.
5. Check at $x = 1$: the original expression is $(1) \cdot (7) - (-3) \cdot (5) = 7 + 15 = 22$, and the result is $5 + 11 + 6 = 22$.
6. Answer: the expression is equal to $5x^2 + 11x + 6$.

### Example 3 (harder, your turn)

A cube of cheese has an edge of $x$ centimetres. A cook cuts off a rind $1\,\text{cm}$ thick from all six faces. Write the volume of the rind cut off as a polynomial. Then calculate it for $x = 10$.

**Podatki:** edge of the cube $x$ (in cm), thickness of the rind $1\,\text{cm}$ on every face, for the calculation $x = 10$
**Iščemo:** the volume of the rind $V$ as a polynomial and its value at $x = 10$

:::formula
The volume of a cube with edge $a$ is $a^3$. Cube of a difference: $(a - b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$
:::

**Rešitev:**

1. The inside is a cube. Its edge is shorter by $1\,\text{cm}$ on each side, so it measures $x - 2$.
2. The rind is the whole cube without the inside: $V = x^3 - (x - 2)^3$.
3. We expand the cube of a difference with $a = x$ and $b = 2$: $(x - 2)^3 = x^3 - 6x^2 + 12x - 8$.
4. We subtract. The minus in front of the brackets reverses all the signs: $V = x^3 - x^3 + 6x^2 - 12x + 8 = 6x^2 - 12x + 8$.
5. Your turn: calculate $V$ at $x = 10$ and check the result with the difference $10^3 - 8^3$.

:::premisli
How many cubic centimetres of cheese does the cook cut off at $x = 10$?
---
$6 \cdot 100 - 12 \cdot 10 + 8 = 600 - 120 + 8 = 488$. Check: $1000 - 512 = 488$. The cook cuts off $488\,\text{cm}^3$ of rind, almost half of the cube.
:::

## Pogoste napake

- **“$(a + b)^2 = a^2 + b^2$” and “$(a + b)^3 = a^3 + b^3$”.** Reason: a square means multiplying the brackets by themselves, which also produces the mixed terms. Check: $(2 + 3)^2 = 25$, but $2^2 + 3^2 = 13$. Correct: $(a + b)^2 = a^2 + 2ab + b^2$ and $(a + b)^3 = a^3 + 3a^2b + 3ab^2 + b^3$.
- **Wrong sign in the square of a difference: “$(x - 3)^2 = x^2 - 9$” or “$x^2 - 6x - 9$”.** Reason: the minus is only in the middle term, since $(-3)^2 = +9$. The expression $x^2 - 9$ is the result of the product $(x - 3)(x + 3)$, which is a different case. Correct: $(x - 3)^2 = x^2 - 6x + 9$.
- **A minus in front of brackets: “$5x - (2x - 3) = 3x - 3$”.** Reason: the minus changes the sign of every term in the brackets, so also of the last one. Correct: $5x - (2x - 3) = 5x - 2x + 3 = 3x + 3$.
- **Not multiplying every term by every term: “$(x + 2)(x + 3) = x^2 + 6$”.** Reason: only the first terms and the last terms were multiplied. Correct: we multiply all four pairs, $(x + 2)(x + 3) = x^2 + 3x + 2x + 6 = x^2 + 5x + 6$. Hint: count the terms before collecting; for two binomials there must be four.
- **Confusing the sum and the product of monomials: “$3x + 2x^2 = 5x^3$” or “$3x \cdot 2x = 6x$”.** Reason: we add only like terms, whereas in multiplication the exponents of the same variable are added ($x \cdot x = x^2$). Correct: $3x + 2x^2$ cannot be simplified, $3x + 2x = 5x$ and $3x \cdot 2x = 6x^2$.

## Povzetek

- An **algebraic expression** is made up of numbers, variables and arithmetic operations.
- You get the **value of an expression** by substituting numbers; substitute negative numbers in brackets.
- **Like terms** have the same variable part.
- We add only like terms: the coefficients are added.
- In **multiplication** the coefficients are multiplied and the exponents of the same variable are added.
- **A minus in front of brackets** changes the sign of all the terms in the brackets.
- We multiply **polynomials** by multiplying every term by every term:

$$(a + b)(c + d) = ac + ad + bc + bd$$

**Square of a binomial:**

$$(a \pm b)^2 = a^2 \pm 2ab + b^2$$

**Product of a sum and a difference:**

$$(a + b)(a - b) = a^2 - b^2$$

**Cube of a binomial** (coefficients $1, 3, 3, 1$):

$$(a \pm b)^3 = a^3 \pm 3a^2b + 3ab^2 \pm b^3$$

- Check an expanded expression by substituting the same small number, other than $0$, into both expressions.

## Ponovitev

**Formule**
- $(a + b)(c + d) = ac + ad + bc + bd$ (learn by heart)
- $(a \pm b)^2 = a^2 \pm 2ab + b^2$ (learn by heart)
- $(a + b)(a - b) = a^2 - b^2$ (learn by heart)
- $(a \pm b)^3 = a^3 \pm 3a^2b + 3ab^2 \pm b^3$ (learn by heart)

**Postopek**
1. Expand the squares and cubes of binomials using the formulas.
2. Remove the brackets: every term by every term, a minus in front of brackets reverses all the signs.
3. Collect like terms (the same variable part).
4. Check: substitute the same small number, other than $0$, into the initial and the final expression.

**Pazi na**
- $(a + b)^2 \ne a^2 + b^2$: do not forget the mixed term $2ab$.
- In $(x - 3)^2$ the minus is only in the middle term: $x^2 - 6x + 9$.
- You add only like terms: $3x + 2x^2$ stays as it is, $3x \cdot 2x = 6x^2$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Simplify the expression $(x + 2)^3 - x(x + 3)^2$.

**Rešitev:**

1. Cube of a sum: $(x + 2)^3 = x^3 + 3 \cdot x^2 \cdot 2 + 3 \cdot x \cdot 2^2 + 2^3 = x^3 + 6x^2 + 12x + 8$.
2. Square of a sum and multiplication by $x$: $x(x + 3)^2 = x(x^2 + 6x + 9) = x^3 + 6x^2 + 9x$.
3. We subtract; the minus changes the sign of all the terms: $x^3 + 6x^2 + 12x + 8 - x^3 - 6x^2 - 9x = 3x + 8$.
4. Check at $x = 1$: the original expression is $3^3 - 1 \cdot 4^2 = 27 - 16 = 11$, and the result is $3 + 8 = 11$.
5. Answer: $(x + 2)^3 - x(x + 3)^2 = 3x + 8$.

**Točkovanje:** 1 mark for the expansion $(x + 2)^3 = x^3 + 6x^2 + 12x + 8$, 1 mark for $x(x + 3)^2 = x^3 + 6x^2 + 9x$, 1 mark for the result $3x + 8$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

A cuboid has edges of length $x$, $x + 2$ and $x - 2$ centimetres, where $x > 2$.

a) Write the volume of the cuboid as a polynomial. (2 marks)
b) Write the surface area of the cuboid as a polynomial. (2 marks)
c) A cube has an edge of $x + 1$ centimetres. Write as a polynomial by how much the volume of the cube is greater than the volume of the cuboid, and check the result at $x = 5$. (3 marks)

**Rešitev:**

1. a) Product of a sum and a difference: $(x + 2)(x - 2) = x^2 - 4$.
2. a) Volume of the cuboid: $x(x + 2)(x - 2) = x(x^2 - 4) = (x^3 - 4x)\,\text{cm}^3$.
3. b) Areas of the three different faces: $x(x + 2) = x^2 + 2x$, $x(x - 2) = x^2 - 2x$ and $(x + 2)(x - 2) = x^2 - 4$.
4. b) Surface area: $2\big[(x^2 + 2x) + (x^2 - 2x) + (x^2 - 4)\big] = 2(3x^2 - 4) = (6x^2 - 8)\,\text{cm}^2$.
5. c) Cube of a sum: $(x + 1)^3 = x^3 + 3x^2 + 3x + 1$.
6. c) Difference of the volumes: $(x^3 + 3x^2 + 3x + 1) - (x^3 - 4x) = x^3 + 3x^2 + 3x + 1 - x^3 + 4x = 3x^2 + 7x + 1$.
7. c) Check at $x = 5$: the cube has edge $6$, the cuboid has edges $5$, $7$ and $3$, so the difference is $216 - 105 = 111$. The polynomial gives $3 \cdot 25 + 7 \cdot 5 + 1 = 111$.
8. Answer: the volume of the cuboid is $(x^3 - 4x)\,\text{cm}^3$, its surface area $(6x^2 - 8)\,\text{cm}^2$, and the volume of the cube is greater by $(3x^2 + 7x + 1)\,\text{cm}^3$, which at $x = 5$ is $111\,\text{cm}^3$.

**Točkovanje:** a) 1 mark for $(x + 2)(x - 2) = x^2 - 4$, 1 mark for $x^3 - 4x$; b) 1 mark for the areas of the three faces, 1 mark for the surface area $6x^2 - 8$; c) 1 mark for the expansion of $(x + 1)^3$, 1 mark for $3x^2 + 7x + 1$ (with the correct signs after removing the brackets), 1 mark for the check at $x = 5$ ($111$).

### Oral question 1

:::premisli
Give an example which shows that the square of a sum is not equal to the sum of the squares, and explain which term is missing.
---
For example $(2 + 3)^2 = 25$, while the sum of the squares is $2^2 + 3^2 = 13$. Correct is $(a + b)^2 = (a + b)(a + b) = a^2 + 2ab + b^2$, so twice the product of the two terms, $2ab$, is missing. Geometrically, a square with side $a + b$ splits into two squares with areas $a^2$ and $b^2$ and two rectangles with area $ab$.
:::

### Oral question 2

:::premisli
Derive the rule for the cube of a binomial $(a + b)^3$ and use it to write the rule for $(a - b)^3$ as well.
---
We write the cube as $(a + b)^3 = (a + b)^2(a + b) = (a^2 + 2ab + b^2)(a + b)$. When we multiply every term by every term, we get $a^3 + a^2b + 2a^2b + 2ab^2 + ab^2 + b^3$. After collecting like terms, $(a + b)^3 = a^3 + 3a^2b + 3ab^2 + b^3$. If we substitute $-b$ for $b$, we get $(a - b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$, since the odd powers of the number $-b$ have a negative sign.
:::

### Oral question 3

:::premisli
Explain the difference between an algebraic expression and an equation, and between a variable and an unknown.
---
An algebraic expression is written with numbers, variables and arithmetic operations, without an equals sign; we can simplify it or calculate its value. An equation is a statement that two expressions are equal, so for given values of the letters it is true or false. A variable is a letter that can take any value from a given set, and the expression has its own value for each of them. An unknown is a letter in an equation whose value we are looking for: we look for the numbers for which the equation is true, and these numbers are the solutions of the equation.
:::

## Drugače: Korak za korakom s številkami

Let us expand $(2x - 5)^2$ step by step and check the result.

1. I recognise the square of a difference $(a - b)^2$ and identify the terms: $a = 2x$, $b = 5$.
2. I square the first term: $(2x)^2 = 4x^2$.
3. Twice the product of the two terms, with a minus sign: $-2 \cdot 2x \cdot 5 = -20x$.
4. I square the second term (the sign is always plus): $5^2 = 25$.
5. I put all three terms together: $4x^2 - 20x + 25$.
6. Check at $x = 3$: $(6 - 5)^2 = 1$ and $36 - 60 + 25 = 1$.

For a cube the procedure is similar. For $(x - 1)^3$ we have $a = x$ and $b = 1$. We write down the coefficients $1, 3, 3, 1$ and the signs $+, -, +, -$. The powers of the first term are $x^3, x^2, x, 1$, and the powers of the second term are $1$ everywhere, since $1^k = 1$. We get $x^3 - 3x^2 + 3x - 1$. Check at $x = 2$: the left-hand side is $(2 - 1)^3 = 1$, the right-hand side $8 - 12 + 6 - 1 = 1$.

## Drugače: Kot zgodba

Marko the baker makes flat bread in a square tray with side $30\,\text{cm}$. For a holiday he is asked for a larger one, with side $40\,\text{cm}$. “The tray is $10\,\text{cm}$ longer, so I'll add a little dough,” he thinks. His apprentice stops him and puts the old tray on the table in the corner of the new one.

Along the right edge an empty strip $30\,\text{cm} \times 10\,\text{cm}$ remains. An identical strip remains along the bottom edge. In the corner between them there is also a small $10\,\text{cm} \times 10\,\text{cm}$ square. Marko adds up: $900 + 300 + 300 + 100 = 1600$. The bottom has not grown by $100\,\text{cm}^2$ but by $700\,\text{cm}^2$.

The apprentice also writes it with letters. The old tray has side $a$, the extension is $b$. The new bottom is $a^2$ (the old bottom), $2ab$ (the two strips) and $b^2$ (the little corner). The two strips are what Marko almost forgets. Anyone who wrongly writes $(a + b)^2 = a^2 + b^2$ forgets them too.

## Preveri se

? A square piece of cake with side $x + 3$ is cut with one horizontal and one vertical cut into four parts. What are the areas of the parts?
- $x^2$ and $9$
~ It seems that $(x + 3)^2 = x^2 + 9$, but along two edges there are two more rectangles.
+ $x^2$, $3x$, $3x$ and $9$
- $x^2$, $3x$ and $9$
~ There are two rectangles, one along the right edge and one along the bottom edge, so the middle term is $2 \cdot 3x = 6x$.
- $x^2$, $6$, $6$ and $9$
~ The rectangle has sides $x$ and $3$, so its area is $3x$, not $2 \cdot 3$.
> The parts are the square $x \cdot x$, two rectangles $x \cdot 3$ and the small square $3 \cdot 3$. Together $(x + 3)^2 = x^2 + 6x + 9$.

? (no calculator) Calculate $98^2$ using $(100 - 2)^2$.
= 9604 | 0
~ 9996 | This is $100^2 - 2^2$, as if the square of a difference were equal to the difference of the squares. The term $-2 \cdot 100 \cdot 2$ is missing.
~ 10004 | This is $100^2 + 2^2$. Because $98 < 100$, $98^2$ must be less than $10\,000$.
~ 9600 | You correctly subtracted $400$ but forgot to add the square of the second term $2^2 = 4$.
> $(100 - 2)^2 = 10\,000 - 400 + 4 = 9604$. Estimate: $98^2$ is a little below $10\,000$, by approximately $2 \cdot 100 \cdot 2 = 400$.

? Why is the last term in the expansion of $(x - 4)^2$ positive?
- Because in a square we write all the terms with a plus.
~ Then the middle term would be positive too and you would get $(x + 4)^2$. The middle term $-8x$ is negative.
+ Because $(-4)^2 = (-4) \cdot (-4) = 16$.
- It is not positive, the correct expansion is $x^2 - 8x - 16$.
~ The minus is only in the middle term. The square of a negative number is positive.
- Because $(x - 4)^2$ is the product of a sum and a difference.
~ The product of a sum and a difference is $(x - 4)(x + 4) = x^2 - 16$, and there the last term is negative.
> The last term is the square of the second term $-4$. The product of two negative numbers is positive, so $(x - 4)^2 = x^2 - 8x + 16$.

? Which binomial has the square $9x^2 - 12x + 4$?
- $(9x - 2)^2$
~ The first term in the brackets is the one whose square is $9x^2$, so $3x$. From $(9x)^2$ you get $81x^2$.
- $(3x + 2)^2$
~ With a plus the middle term would be $+12x$. A negative middle term means the square of a difference.
+ $(3x - 2)^2$
- $(3x - 4)^2$
~ The last term $4$ is the square of the second term, so the second term is $2$. From $(3x - 4)^2$ you get $9x^2 - 24x + 16$.
> $(3x - 2)^2 = 9x^2 - 2 \cdot 3x \cdot 2 + 4 = 9x^2 - 12x + 4$. Check the middle term too, not only the first and the last.

? A cube made of sugar cubes has an edge of $n$ cubes. How many cubes must you add to get a cube with edge $n + 1$?
- $1$
~ This would be true if $(n + 1)^3 = n^3 + 1$. The cube of a sum also has two middle terms.
- $n^3 + 3n^2 + 3n + 1$
~ This is the whole new cube $(n + 1)^3$. The question asks how many cubes you add to the existing ones.
+ $3n^2 + 3n + 1$
- $3n^2 + 1$
~ You added three slabs but forgot three rods. At $b = 1$ the term $3ab^2$ gives another $3n$.
> You must add $(n + 1)^3 - n^3 = 3n^2 + 3n + 1$: three slabs $n \cdot n$, three rods of length $n$ and one cube in the corner. At $n = 2$ this is $12 + 6 + 1 = 19$, and indeed $27 - 8 = 19$.

? (no calculator) Calculate $103 \cdot 97$ using the product of a sum and a difference $(100 + 3)(100 - 3)$.
= 9991 | 0
~ 10009 | This is $100^2 + 3^2$. In the product of a sum and a difference the middle terms cancel and the squares are subtracted: $a^2 - b^2$.
~ 9997 | You subtracted $3$ instead of $3^2 = 9$. You have to square the second term.
> $(100 + 3)(100 - 3) = 100^2 - 3^2 = 10\,000 - 9 = 9991$.

<<RACUN
enako: (2*x^2-3*x+5)-(x^2+4*x-7) | x^2-7*x+12
vrednost: 2^2-7*2+12 | 2
enako: (3*x-2)*(2*x+5)-(x-4)*(x+4) | 5*x^2+11*x+6
enako: x^3-(x-2)^3 | 6*x^2-12*x+8
vrednost: 6*10^2-12*10+8 | 488
enako: (x+2)^3 | x^3+6*x^2+12*x+8
enako: x*(x+3)^2 | x^3+6*x^2+9*x
enako: (x+2)^3-x*(x+3)^2 | 3*x+8
vrednost: 3^3-1*4^2 | 11
enako: x*(x+2)*(x-2) | x^3-4*x
enako: 2*(x*(x+2)+x*(x-2)+(x+2)*(x-2)) | 6*x^2-8
enako: (x+1)^3-(x^3-4*x) | 3*x^2+7*x+1
vrednost: 6^3-5*7*3 | 111
vrednost: 3*5^2+7*5+1 | 111
vrednost: 98^2 | 9604
vrednost: 103*97 | 9991
>>

:::simboli
x | variable | | | in an equation (point 1 of the explanation), the unknown
a, b, c, d | terms in the formulas (numbers or expressions) | | | in Example 3 $a$ is also the edge of a cube
p, q, r | terms of the expression in brackets | | | rule for a minus in front of brackets
V | volume of the rind (Example 3) | V = x^3 - (x - 2)^3 | cm^3 | $x$ is the edge of the cube of cheese in cm
m, n | coefficients of like monomials | | | elsewhere also exponents, numbers of terms or the edge of a cube made of sugar cubes
k | exponent of a variable | | | like monomials have the same exponent
:::
