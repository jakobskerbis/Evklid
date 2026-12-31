---
izvirnik: 8254f5a29949
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a sheet of squared paper and scissors. Cut out a rectangle that is $3$ little squares high and $5$ wide, then another one, $3$ high and $7$ wide. The first has $3 \cdot 5 = 15$ little squares, the second $3 \cdot 7 = 21$, altogether $36$.

Now put them tightly side by side, so that they touch along the sides of equal height. You get **one** rectangle, $3$ high and $5 + 7 = 12$ wide. The number of little squares is again $3 \cdot 12 = 36$. So we have described the same paper in two ways:

$$3 \cdot 5 + 3 \cdot 7 = 3 \cdot (5 + 7)$$

On the left is the **sum** of two areas, on the right the **product** of two sides. A tiler laying tiles on two parts of a wall with the same height thinks in the same way: instead of two calculations they do one.

From the lesson on multiplying expressions you know the way from a product to a sum: $3(2x + 5) = 6x + 15$. Today we go in the opposite direction. From $6x + 15$ we will make $3(2x + 5)$ again. We call this **factorising**. You will need it for equations, for simplifying fractions with expressions and for mental arithmetic: $37 \cdot 15 + 37 \cdot 85 = 37 \cdot 100 = 3700$.

## Razlaga

**1. Sum or product?** Numbers or expressions that we multiply together are called **factors**. The result of multiplication is the **product**. In $3 \cdot (2x + 5)$ the factors are $3$ and $(2x + 5)$. To **factorise an expression** means to write it as a product of factors.

*Hitra preizkušnja:* is $2x + 6$ factorised? (No, this is a sum.) Is $2(x + 3)$? (Yes, this is a product.)

**2. The rule.** When all the terms of a sum have the same factor, we write it in front of the brackets:

$$ab + ac = a(b + c)$$

We call the factor $a$ the **common factor**, and the procedure **taking out the common factor**. This is the distributive law, read from right to left.

*Hitra preizkušnja:* $5 \cdot 4 + 5 \cdot 6 = 5 \cdot (\ldots)$. ($4 + 6 = 10$ goes in the brackets.)

**3. The numbers in front of the letters.** For the coefficients we find the **highest common factor** (HCF, symbol $D$). For $12$ and $18$ this is $D(12, 18) = 6$, since $6$ divides both and no larger number does.

*Hitra preizkušnja:* what is $D(8, 12)$? (It is $4$.)

**4. Variables.** We take out only a variable that is in **all** the terms, and with the **smallest** exponent. The table shows this for $12x^3$ and $18x^2$:

| | $12x^3$ | $18x^2$ | common factor |
|---|---|---|---|
| coefficient | $12$ | $18$ | $\text{HCF} = 6$ |
| exponent of $x$ | $3$ | $2$ | smallest: $x^2$ |

The common factor is $6x^2$. Why the smallest exponent? Because $x^3 = x \cdot x \cdot x$ and $x^2 = x \cdot x$ have only two factors $x$ in common.

*Hitra preizkušnja:* what is the common factor of $x^2$ and $5x$? (It is $x$.)

**5. The procedure.**

1. Find the highest common factor of all the terms.
2. Write it in front of the brackets.
3. In the brackets write what you must multiply the common factor by to get each term.
4. Check: multiply the brackets out again. You must get the original expression.

:::premisli
Factorise $4x + 4 = 4(x + \ldots)$. What goes in place of the dots, and why must there not be nothing there?
---
$1$ goes in place of the dots, because $4 \cdot 1 = 4$. If you wrote $4(x + 0)$ or just $4x$, multiplying would give you $4x$ and the second term would disappear.
:::

In the simulation below, “Factorising with algebra tiles”, set $p = 3$ and look only at the top row of tiles. The square $x^2$ and the three rods $x$ are all $x$ high. Notice that together they form a rectangle with sides $x$ and $x + 3$: $x^2 + 3x = x(x + 3)$. The common height is the common factor. You will factorise the whole rectangle with the unit tiles in secondary school.

**6. A negative common factor.** When the first term is negative, we usually take out a negative factor. Then the signs of all the terms in the brackets change:

$$-4x^2 - 10x = -2x(2x + 5)$$

We check: $-2x \cdot 2x = -4x^2$ and $-2x \cdot 5 = -10x$.

:::premisli
Predict: what is left in the brackets if we take $-3$ out of $-6x + 9$?
---
$-6x + 9 = -3(2x - 3)$. The first term was negative and becomes positive in the brackets; the second was positive and becomes negative, because $-3 \cdot (-3) = 9$.
:::

## Rešeni primeri

### Example 1: two terms

Factorise the expression $6x + 9$.

**Podatki:** the expression $6x + 9$
**Iščemo:** the expression written as a product

:::formula
$ab + ac = a(b + c)$
:::

**Rešitev:**

1. The highest common factor of the coefficients: $D(6, 9) = 3$. The term $9$ has no $x$, so we do not take out $x$.
2. The common factor is $3$; we write it in front of the brackets.
3. In the brackets goes $2x$, because $3 \cdot 2x = 6x$, and $3$, because $3 \cdot 3 = 9$.
4. We check: $3 \cdot 2x + 3 \cdot 3 = 6x + 9$.
5. Answer: $6x + 9 = 3(2x + 3)$.

### Example 2: three terms and two variables

Factorise the expression $12x^2y - 18xy^2 + 6xy$.

**Podatki:** the expression $12x^2y - 18xy^2 + 6xy$
**Iščemo:** the highest common factor and the expression written as a product

:::formula
$ab + ac + ad = a(b + c + d)$
:::

**Rešitev:**

1. The coefficients: $D(12, 18, 6) = 6$.
2. The variable $x$ is in all the terms, with exponents $2$, $1$, $1$. The smallest is $1$, so we take out $x$.
3. The variable $y$ has exponents $1$, $2$, $1$, so we take out $y$. The common factor is $6xy$.
4. In the brackets we write what we multiply $6xy$ by:
   - $6xy \cdot 2x = 12x^2y$, so $2x$;
   - $6xy \cdot 3y = 18xy^2$, so $3y$, the minus sign stays;
   - $6xy \cdot 1 = 6xy$, so $1$. We must not leave out the one.
5. We check: $6xy(2x - 3y + 1) = 12x^2y - 18xy^2 + 6xy$.
6. Answer: $12x^2y - 18xy^2 + 6xy = 6xy(2x - 3y + 1)$.

### Example 3: a terrace

A rectangular terrace has an area of $S = 8x^2 + 12x$ (in $\text{m}^2$). The tiler knows that one side is $4x$ metres long. How long is the other side? Check the result for $x = 5$.

**Podatki:** $S = 8x^2 + 12x$ ($\text{m}^2$), first side $4x$ (m), for checking $x = 5$
**Iščemo:** the other side of the terrace

:::formula
$S = \text{side} \cdot \text{side}$; since $8x^2 + 12x = 4x(\ldots)$, the other side is the expression in the brackets.
:::

**Rešitev:**

1. The area of a rectangle is the product of its sides, so we must write $8x^2 + 12x$ as $4x \cdot (\ldots)$. This is factorising.
2. $4x$ really is a common factor: $D(8, 12) = 4$, the smallest exponent of $x$ is $1$.
3. $4x \cdot 2x = 8x^2$ and $4x \cdot 3 = 12x$, so $S = 4x(2x + 3)$.
4. We check with the number $x = 5$: $8 \cdot 25 + 12 \cdot 5 = 200 + 60 = 260$ and $4 \cdot 5 \cdot 13 = 260$. Both forms give the same area, $260\,\text{m}^2$.
5. Answer: the other side is $(2x + 3)$ metres long; for $x = 5$ the terrace measures $20\,\text{m} \times 13\,\text{m}$.

### Example 4: your turn

Factorise $-6x^2 - 15x$ by taking out a negative factor.

**Podatki:** the expression $-6x^2 - 15x$, the first term is negative
**Iščemo:** the expression written as a product with a negative common factor

:::formula
$-ab - ac = -a(b + c)$
:::

**Rešitev:**

1. $D(6, 15) = 3$, the variable $x$ is in both terms with the smallest exponent $1$.
2. Since the first term is negative, we take out $-3x$.
3. Your turn: find what you must multiply $-3x$ by to get $-6x^2$ and $-15x$. Then check the result by multiplying.

:::premisli
What do you get?
---
$-6x^2 - 15x = -3x(2x + 5)$. We check: $-3x \cdot 2x = -6x^2$ and $-3x \cdot 5 = -15x$. Both signs in the brackets are plus, because the minus is already in front of the brackets.
:::

## Pogoste napake

- **The forgotten one.** “$3x + 3 = 3x$” or “$3(x)$”: the pupil thinks that a term equal to the common factor disappears. It does not disappear, because $3 = 3 \cdot 1$. Correct: $3x + 3 = 3(x + 1)$.
- **The common factor with only one term.** “$5x + 20 = 5(x) + 20$” or, for an area, “$5x + 4$” instead of $5(x + 4)$. The factor in front of the brackets multiplies **all** the terms in the brackets. Correct: $5x + 20 = 5(x + 4)$.
- **Not taking out everything.** $12x + 18 = 2(6x + 9)$ is a correct equality, but $6x$ and $9$ still have the common factor $3$. Take out the **highest** common factor: $12x + 18 = 6(2x + 3)$.
- **Wrong signs with a negative factor.** “$-2x - 6 = -2(x - 3)$”: multiplying out would give $-2x + 6$. Minus times minus is plus, so the correct form is: $-2x - 6 = -2(x + 3)$.
- **A variable that is not in all the terms.** In $3x^2 + 5y$ there is no common variable, and the HCF of the coefficients is $1$. Such an expression cannot be factorised by taking out a common factor. Checking helps: always multiply the brackets out again.

## Povzetek

- To factorise an expression means to write a sum as a product of factors.
- Taking out the common factor is the distributive law in reverse: $ab + ac = a(b + c)$.
- The common factor is made up of the HCF of the coefficients and every variable that is in all the terms, with the smallest exponent.
- In the brackets we write what we multiply the common factor by to get each term. When a term is equal to the factor, $1$ is left.
- With a negative common factor the signs in the brackets change.
- In a picture: we join two rectangles with an equal side into one; the shared side is the common factor.
- Always check by multiplying out the brackets.

## Drugače: Na sliki

We divide a rectangle with height $4x$ vertically into two parts:

:::risba skica
opis: A rectangle with height 4x is divided vertically into two parts. The left part is 2x wide and has area 8x², the right part is 3 wide and has area 12x.
območje: 0; 0 .. 10; 5,2
pravokotnik: 1,4; 0,4 .. 6,4; 4,4
pravokotnik: 6,4; 0,4 .. 9,4; 4,4 | oranžna
napis: 3,9; 4,4 | 2x | nad
napis: 7,9; 4,4 | 3 | nad
napis: 1,4; 2,4 | 4x | levo
napis: 3,9; 2,4 | 8x^2 | sredina | debelo
napis: 7,9; 2,4 | 12x | sredina | debelo
:::

The left part is $2x$ wide and has area $4x \cdot 2x = 8x^2$. The right part is $3$ wide and has area $4x \cdot 3 = 12x$. Together this is $8x^2 + 12x$.

But the same shape is also **one** large rectangle with height $4x$ and width $2x + 3$. Its area is $4x(2x + 3)$.

So taking out the common factor means that you join two rectangles of equal height into one. The common factor is the side that is equally long in both, as with the squared paper at the beginning.

## Drugače: Bolj natančno

The distributive law holds for any numbers or expressions: $a(b + c) = ab + ac$. We read the equality in both directions. From left to right we expand the brackets, from right to left we take out the common factor.

**Why exactly the highest common factor?** From $12x + 18$ we can also take out $2$:

$$12x + 18 = 2(6x + 9)$$

But $6x + 9 = 3(2x + 3)$, so:

$$12x + 18 = 2 \cdot 3 \cdot (2x + 3) = 6(2x + 3)$$

If we take out a smaller factor, there is still a common factor left in the brackets and the factorising is not finished. Only when we take out the HCF do the terms in the brackets no longer have a common factor greater than $1$.

**Why the smallest exponent?** The term $x^3$ contains three factors $x$, and the term $x^2$ two. All the terms have only two factors $x$ in common, that is, $x^2$. We cannot take out a higher power, because it is not in every term.

## Preveri se

? A rectangle is made up of two parts with the same height $5$: the first is $x$ wide, the second $4$. Which product describes the area of the whole shape?
- $5x + 4$
~ You multiplied the factor $5$ only by the first width. The height $5$ applies to both parts, so $5 \cdot 4 = 20$.
+ $5(x + 4)$
- $5 \cdot x \cdot 4$
~ The widths lie next to each other, so we add them, we do not multiply them.
> Both parts have height $5$, the total width is $x + 4$, so the area is $5(x + 4) = 5x + 20$.

? Calculate in your head by taking out a common factor: what is $49 \cdot 13 + 49 \cdot 7$?
- $69$
~ This is the sum $49 + 13 + 7$. The numbers in each term are multiplied, not added.
+ $980$
- $4459$
~ This is $49 \cdot 13 \cdot 7$. After taking out the common factor we add the numbers $13$ and $7$ in the brackets, we do not multiply them.
> We take out $49$: $49 \cdot (13 + 7) = 49 \cdot 20 = 980$.

? Why is $12x + 18 = 2(6x + 9)$ not yet fully factorised?
- Because the equality is not correct.
~ The equality is correct: $2 \cdot 6x + 2 \cdot 9 = 12x + 18$. The problem is elsewhere.
+ Because $6x$ and $9$ still have the common factor $3$.
- Because we must always take out $x$ too.
~ We take out a variable only if it is in all the terms; the term $18$ has no $x$.
> We must take out the highest common factor $6$: $12x + 18 = 6(2x + 3)$.

? The factorised expression is $-3x(2x - 5)$. Which expression was factorised?
- $-6x^2 - 15x$
~ You forgot that minus times minus is plus: $-3x \cdot (-5) = +15x$.
+ $-6x^2 + 15x$
- $-6x + 15$
~ You multiplied only by $-3$ and forgot the factor $x$. The correct product is $-3x \cdot 2x = -6x^2$.
> $-3x \cdot 2x = -6x^2$ and $-3x \cdot (-5) = 15x$, so $-6x^2 + 15x$.

? A rectangular bathroom wall has an area of $6x^2 + 9x$ (in $\text{dm}^2$), and its height is $3x$ decimetres. How long is the wall?
- $2x + 9$
~ You divided only the first term by $3x$. The factor in front of the brackets multiplies all the terms, so $3x \cdot 3 = 9x$.
- $2x^2 + 3x$
~ You took out only the number $3$, but not $x$. The common factor is $3x$.
+ $2x + 3$
> $6x^2 + 9x = 3x(2x + 3)$, because $3x \cdot 2x = 6x^2$ and $3x \cdot 3 = 9x$. The wall is $(2x + 3)$ dm long.

:::simboli
a | common factor | | | we take it out in front of the brackets
b, c, d | the remaining factors of the terms | | | they stay in the brackets
x | variable | |
S | area of the rectangle | | m^2 | the product of the two sides
:::
