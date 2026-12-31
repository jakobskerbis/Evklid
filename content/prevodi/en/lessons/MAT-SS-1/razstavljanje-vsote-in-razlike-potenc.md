---
izvirnik: 2962e78162e7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the 17th century a monk named Marin Mersenne lived in Paris. He wrote about music and sound: he studied how the pitch of a string depends on its length, tension and thickness. At the same time he was interested in numbers of the form $2^n - 1$, for example $3$, $7$, $31$, $127$, $1023$. For which $n$ is such a number prime?

With a question like this it does not help to divide blindly. What does help is noticing that $2^n - 1$ can sometimes be factorised as an expression, not just as a number. If $n = 10$, then $2^{10} - 1 = 1023$, and even without dividing we can show that it is divisible by $3$ and $31$.

You can already factorise the difference of two squares $a^2 - b^2$. Now we go one step higher: the sum and difference of cubes, and at the Higher Level also $a^n \pm b^n$ for any $n$. You use them for factorising, simplifying fractions, mental arithmetic and proving divisibility.

## Razlaga

**1. A cube without a cube.** Imagine a wooden cube with edge $a$, from which we cut out a smaller cube with edge $b$ at one corner. What remains is a solid with volume $a^3 - b^3$. We cut this solid into three slabs, all of thickness $a - b$:

| slab | face | volume |
|---|---|---|
| top | $a \times a$ | $a^2(a - b)$ |
| front | $a \times b$ | $ab(a - b)$ |
| side | $b \times b$ | $b^2(a - b)$ |

If we lay the slabs next to each other, all we see is three faces of the same thickness:

:::risba skica
opis: The three faces we get when a cube with edge a, without a cube with edge b, is cut into slabs. On the left an a by a square, in the middle an a by b rectangle, on the right a b by b square. All three slabs have thickness a minus b.
območje: -1; -1 .. 14; 5
enota: 20
pravokotnik: 0; 0 .. 4; 4 | modra
pravokotnik: 5; 0 .. 9; 3 | oranžna
pravokotnik: 10; 0 .. 13; 3 | zelena
napis: 2; 2 | a^2 | sredina | debelo
napis: 7; 1,5 | ab | sredina | debelo
napis: 11,5; 1,5 | b^2 | sredina | debelo
napis: 2; -0,2 | a | pod
napis: 7; -0,2 | a | pod
napis: 11,5; -0,2 | b | pod
napis: -0,2; 2 | a | levo
napis: 4,5; 1,5 | b | sredina
napis: 9,5; 1,5 | b | sredina
podnapis: All three slabs have thickness a − b.
:::

The shared thickness is a common factor. When we take it out, we get the **difference of cubes**:

$$a^3 - b^3 = (a - b)(a^2 + ab + b^2)$$

A check with numbers: for $a = 4$ and $b = 3$ we have $64 - 27 = 37$ and $(4 - 3)(16 + 12 + 9) = 37$.

:::premisli
Predict without multiplying: into which two factors does $999 = 10^3 - 1^3$ split?
---
$a = 10$, $b = 1$: $(10 - 1)(100 + 10 + 1) = 9 \cdot 111 = 999$.
:::

**2. Sum of cubes.** For the sum of cubes we do not need a new picture, the signs are enough. Since $(-b)^3 = -b^3$, we have $a^3 + b^3 = a^3 - (-b)^3$. Into the difference of cubes we substitute $-b$ for $b$:

$$a^3 + b^3 = (a + b)(a^2 - ab + b^2)$$

The first bracket becomes $a + b$, while in the second only the middle term changes: $a \cdot (-b) = -ab$. To remember the signs: in the first bracket the **same** sign as in the problem, the middle term the **opposite**, the last term **always plus**.

The second bracket $a^2 \pm ab + b^2$ cannot be factorised further with real numbers if $a$ and $b$ are of degree at most one and have no common factor (e.g. $2x$ and $3$). It is not the square of a binomial: the middle term is $ab$, whereas in a square it would be $2ab$. For higher degrees check separately: for $a = x^2$ and $b = 1$ we have $x^4 + x^2 + 1 = (x^2 + x + 1)(x^2 - x + 1)$.

**3. Where we go wrong.** The difference of cubes is not the same as the cube of a difference: $a^3 - b^3 \neq (a - b)^3$, because $(a - b)^3$ has four terms. For $a = 2$, $b = 1$ you get $8 - 1 = 7$, but $(2 - 1)^3 = 1$. Likewise, the second bracket is not $(a - b)^2$ or $(a + b)^2$.

**4. A pattern for all powers (Higher Level).** Let us also factorise $a^4 - b^4$, $a^5 - b^5$ and look at the second factor:

| $n$ | $a^n - b^n = (a - b) \cdot (\ldots)$ |
|---|---|
| $2$ | $a + b$ |
| $3$ | $a^2 + ab + b^2$ |
| $4$ | $a^3 + a^2b + ab^2 + b^3$ |
| $5$ | $a^4 + a^3b + a^2b^2 + ab^3 + b^4$ |

The powers of $a$ go down by one, the powers of $b$ go up by one, there are $n$ terms in all, and they all have a plus sign. For every natural number $n$ we have

$$a^n - b^n = (a - b)(a^{n-1} + a^{n-2}b + \ldots + ab^{n-2} + b^{n-1})$$

Why? Multiply out the brackets. When you multiply the second bracket by $a$, you get $a^n, a^{n-1}b, \ldots, ab^{n-1}$. When you multiply it by $-b$, you get $-a^{n-1}b, \ldots, -ab^{n-1}, -b^n$. All the terms in between cancel in pairs, leaving only $a^n$ and $-b^n$.

This also lets us simplify fractions: $\dfrac{x^5 - 1}{x - 1} = x^4 + x^3 + x^2 + x + 1$ for $x \neq 1$.

**5. Sum of odd powers (Higher Level).** As with cubes, we substitute $-b$ for $b$. If $n$ is odd, then $(-b)^n = -b^n$, and the signs in the second bracket alternate:

$$a^n + b^n = (a + b)(a^{n-1} - a^{n-2}b + \ldots - ab^{n-2} + b^{n-1})$$

For example, $a^5 + b^5 = (a + b)(a^4 - a^3b + a^2b^2 - ab^3 + b^4)$.

:::premisli
Why does the formula for $a^n + b^n$ hold only for odd $n$? What goes wrong when $n = 2$?
---
For even $n$ we have $(-b)^n = +b^n$, so substituting $-b$ into $a^n - b^n$ gives $a^n - b^n$ again, not a sum. One more check: if $a + b$ is a factor, the expression must equal $0$ whenever $a + b = 0$. For $a = 1$, $b = -1$ the factor $a + b$ would give $0$, but the sum $1^2 + (-1)^2 = 2$ is not $0$, so $a + b$ is not a factor of $a^2 + b^2$.
:::

**6. Even powers.**

(Higher Level) The expressions $a^2 + b^2$ and $a^4 + b^4$ cannot be factorised with the factor $a + b$ or $a - b$: the same check with $a = 1$, $b = \pm 1$ gives $2 \neq 0$. The expression $a^2 + b^2$ cannot be factorised with real numbers at all; $a^4 + b^4$ can be factorised only with a different, more demanding technique, which we do not need here.

For a difference of even powers, **use the difference of two squares first**. Let us factorise $x^6 - 1$ in two ways:

- as a difference of squares: $x^6 - 1 = (x^3 - 1)(x^3 + 1)$, then each bracket as a difference or a sum of cubes:
  $$x^6 - 1 = (x - 1)(x^2 + x + 1)(x + 1)(x^2 - x + 1)$$
- as a difference of cubes $(x^2)^3 - 1^3$: we get $(x^2 - 1)(x^4 + x^2 + 1) = (x - 1)(x + 1)(x^4 + x^2 + 1)$. The last factor looks finished, but it is not: $x^4 + x^2 + 1 = (x^2 + x + 1)(x^2 - x + 1)$.

The first route reaches the end at once, the second hides two factors in one.

In the simulation below (“Multiplying expressions with areas”) set a = 3 and b = −3. Watch how the rectangles $3x$ and $-3x$ cancel, leaving $(x + 3)(x - 3) = x^2 - 9$: this is the difference of two squares, with which you start for every difference of even powers.

## Rešeni primeri

### Example 1 (easier): difference of cubes

Factorise $8x^3 - 27$.

**Podatki:** expression $8x^3 - 27$
**Iščemo:** factorisation

:::formula
$a^3 - b^3 = (a - b)(a^2 + ab + b^2)$
:::

**Rešitev:**

1. We recognise the cubes: $8x^3 = (2x)^3$ and $27 = 3^3$, so $a = 2x$, $b = 3$.
2. First factor: $a - b = 2x - 3$.
3. Second factor: $a^2 = 4x^2$, $ab = 6x$, $b^2 = 9$, all with a plus.
4. Answer: $8x^3 - 27 = (2x - 3)(4x^2 + 6x + 9)$.

### Example 2: take out the common factor first

Factorise $2a^4 + 54a$.

**Podatki:** expression $2a^4 + 54a$
**Iščemo:** complete factorisation

:::formula
taking out a common factor, then $a^3 + b^3 = (a + b)(a^2 - ab + b^2)$
:::

**Rešitev:**

1. The common factor of both terms is $2a$, because the highest common factor of the two coefficients is 2 (written $D(2, 54) = 2$) and $a$ appears at least to the first power: $2a(a^3 + 27)$.
2. The bracket contains a sum of cubes: $27 = 3^3$.
3. $a^3 + 27 = (a + 3)(a^2 - 3a + 9)$; the middle term has the opposite sign.
4. The factor $a^2 - 3a + 9$ is the second bracket of the sum of cubes formula, so it cannot be factorised further with real numbers.
5. Answer: $2a^4 + 54a = 2a(a + 3)(a^2 - 3a + 9)$.

### Example 3 (harder): a loudspeaker cabinet

A carpenter makes a cabinet for a bass loudspeaker in the shape of a cube. The outer edge measures $32\,\mathrm{cm}$, and inside there is a cubical cavity with edge $30\,\mathrm{cm}$. How many cubic centimetres of wood are used? Work without a calculator.

**Podatki:** outer edge $a = 32\,\mathrm{cm}$, inner edge $b = 30\,\mathrm{cm}$
**Iščemo:** volume of wood $V$

:::formula
$V = a^3 - b^3 = (a - b)(a^2 + ab + b^2)$
:::

**Rešitev:**

1. The wood is the difference between the volumes of two cubes, so it is a difference of cubes.
2. $a - b = 2\,\mathrm{cm}$.
3. $a^2 = 1024$, $ab = 960$, $b^2 = 900$; the sum is $2884$.
4. $V = 2 \cdot 2884 = 5768\,\mathrm{cm^3}$.
5. Answer: the carpenter uses $5768\,\mathrm{cm^3}$ of wood. We replaced the multiplications $32 \cdot 32 \cdot 32$ and $30 \cdot 30 \cdot 30$ with easier squares.

### Example 4: a Mersenne number – your turn

Show that $2^{10} - 1 = 1023$ is divisible by $3$ and by $31$.

**Podatki:** number $2^{10} - 1$
**Iščemo:** a factorisation that shows the divisors $3$ and $31$

:::formula
$a^2 - b^2 = (a - b)(a + b)$
:::

**Rešitev:**

1. The exponent is even, so we start with the difference of two squares: $2^{10} - 1 = (2^5)^2 - 1^2$.
2. So $2^{10} - 1 = (2^5 - 1)(2^5 + 1) = 31 \cdot 33$.
3. Read both divisors from this factorisation yourself, then check:

:::premisli
Why are $3$ and $31$ divisors of $1023$?
---
$31$ is the first factor, and the second factor is $33 = 3 \cdot 11$. So $1023 = 3 \cdot 11 \cdot 31$.

(Higher Level) You can also reach $3$ in another way: $2^{10} - 1 = 4^5 - 1^5 = (4 - 1)(4^4 + 4^3 + 4^2 + 4 + 1) = 3 \cdot 341$.
:::

## Pogoste napake

- **The cube of a sum instead of the sum of cubes.** “$a^3 + b^3 = (a + b)^3$.” Wrong: $(a + b)^3$ also has the terms $3a^2b$ and $3ab^2$. For $a = b = 1$ the left side is $2$ and the right side is $8$. Correction: $a^3 + b^3 = (a + b)(a^2 - ab + b^2)$.
- **A square in the second bracket.** “$a^3 - b^3 = (a - b)(a - b)^2$” or “$(a - b)(a + b)^2$”. Wrong, because the middle term is $ab$, not $2ab$. For $13^3 - 12^3$ the first gives $1$, the second $625$, but the correct value is $469$. Correction: the second bracket is $a^2 + ab + b^2$.
- **Wrong sign of the middle term.** “$x^3 + 8 = (x + 2)(x^2 + 2x + 4)$.” Wrong: this product gives $x^3 + 4x^2 + 8x + 8$. Correction: for a sum of cubes the middle term is negative, $(x + 2)(x^2 - 2x + 4)$.
- **The sum formula for an even power (Higher Level).** “$a^4 + b^4 = (a + b)(a^3 - a^2b + ab^2 - b^3)$.” Wrong: the right side is $a^4 - b^4$. Correction: $a^n + b^n$ can be factorised with the factor $a + b$ only for odd $n$.
- **An unfinished factorisation.** With $x^6 - 1$ via cubes you stop at $x^4 + x^2 + 1$. Correction: for an even exponent start with the difference of two squares, or check whether the last factor can be factorised further.

## Povzetek

**Difference of cubes:**

$$a^3 - b^3 = (a - b)(a^2 + ab + b^2)$$

**Sum of cubes:**

$$a^3 + b^3 = (a + b)(a^2 - ab + b^2)$$

- **Signs**: in the first bracket the same as in the problem, the middle term opposite, the last always plus.
- The second bracket cannot be factorised further with real numbers if $a$ and $b$ are of degree at most one.
- $a^3 \pm b^3 \neq (a \pm b)^3$, and the second bracket is not $(a \pm b)^2$.
- **Postopek**: take out the common factor, recognise the cubes ($8x^3 = (2x)^3$), and finally check by multiplying out.
- For a difference of even powers, first the difference of two squares ($x^6 - 1$).
- Divisibility: $2^{10} - 1 = 31 \cdot 33$, $1001 = 7 \cdot 11 \cdot 13$.

**Higher Level** – for every $n$, $a^n - b^n$ has the factor $a - b$, and the other factor is

$$a^{n-1} + a^{n-2}b + \ldots + b^{n-1}$$

Only for odd $n$ does $a^n + b^n$ have the factor $a + b$; the other factor is

$$a^{n-1} - a^{n-2}b + \ldots + b^{n-1}$$

- $a^2 + b^2$ and $a^4 + b^4$ do not have the factor $a \pm b$.
- Use: simplifying fractions, e.g. $\dfrac{x^5 - 1}{x - 1}$.

## Ponovitev

**Formule**
- $a^3 - b^3 = (a - b)(a^2 + ab + b^2)$ (formula sheet)
- $a^3 + b^3 = (a + b)(a^2 - ab + b^2)$ (formula sheet)
- $a^2 - b^2 = (a - b)(a + b)$ (learn by heart)
- $a^n - b^n = (a - b)(a^{n-1} + \ldots + b^{n-1})$ (formula sheet, Higher Level)
- $a^n + b^n = (a + b)(a^{n-1} - \ldots + b^{n-1})$ only for odd $n$ (formula sheet, Higher Level)

**Postopek**
1. Take out the common factor first.
2. Recognise the cubes and write down $a$ and $b$, e.g. $8x^3 = (2x)^3$, $27 = 3^3$.
3. For an even exponent start with the difference of two squares.
4. Substitute into the formula: in the first bracket the sign of the problem, the middle term opposite, the last always plus.
5. Leave the second bracket $a^2 \pm ab + b^2$ if $a$ and $b$ are of degree at most one; for $a = x^2$ check whether it can be factorised further.
6. Check by multiplying out.

**Pazi na**
- $a^3 + b^3 \neq (a + b)^3$: the correct form is $(a + b)(a^2 - ab + b^2)$.
- The middle term is $ab$ with the opposite sign, not $2ab$: $x^3 + 8 = (x + 2)(x^2 - 2x + 4)$.
- Unfinished factorisation: factorise $x^6 - 1$ first as a difference of squares $(x^3 - 1)(x^3 + 1)$, then each bracket with cubes.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

Factorise the expression $(x + 1)^3 - 8$ and write the second factor as a trinomial in standard form.

**Rešitev:**

1. The expression is a difference of cubes $a^3 - b^3$, where $a = x + 1$ and $b = 2$, since $8 = 2^3$.
2. By the formula: $(x + 1)^3 - 2^3 = \big[(x + 1) - 2\big]\big[(x + 1)^2 + 2(x + 1) + 4\big]$.
3. Simplify: the first factor is $x - 1$, the second $x^2 + 2x + 1 + 2x + 2 + 4 = x^2 + 4x + 7$.
4. Check at $x = 2$: the original expression is $27 - 8 = 19$, and the factorisation is $1 \cdot (4 + 8 + 7) = 19$.
5. Answer: $(x + 1)^3 - 8 = (x - 1)(x^2 + 4x + 7)$.

**Točkovanje:** 1 mark for recognising a difference of cubes with $a = x + 1$ and $b = 2$, 1 mark for the correctly written formula, 1 mark for the simplified factorisation $(x - 1)(x^2 + 4x + 7)$.

### Task 2: shorter structured question, 6 marks, Paper 1 (no calculator)

The expressions $A = 8x^3 + 1$ and $B = 4x^2 - 1$ are given.

a) Factorise the expression $A$. (2 marks)
b) Factorise the expression $B$ and write down the common factor of the expressions $A$ and $B$. (2 marks)
c) Simplify the fraction $\dfrac{A}{B}$, state for which $x$ it is defined, and calculate its value at $x = 2$. (2 marks)

**Rešitev:**

1. a) $8x^3 = (2x)^3$ and $1 = 1^3$, so $A$ is a sum of cubes: $A = (2x + 1)(4x^2 - 2x + 1)$.
2. b) $4x^2 = (2x)^2$, so $B$ is a difference of two squares: $B = (2x - 1)(2x + 1)$.
3. b) The common factor is $2x + 1$.
4. c) The fraction is defined when $B \neq 0$, that is, for $x \neq \dfrac{1}{2}$ and $x \neq -\dfrac{1}{2}$.
5. c) We cancel the common factor: $\dfrac{A}{B} = \dfrac{(2x + 1)(4x^2 - 2x + 1)}{(2x - 1)(2x + 1)} = \dfrac{4x^2 - 2x + 1}{2x - 1}$.
6. c) At $x = 2$: $\dfrac{16 - 4 + 1}{3} = \dfrac{13}{3}$. Check with the original fraction: $\dfrac{64 + 1}{16 - 1} = \dfrac{65}{15} = \dfrac{13}{3}$.
7. Answer: $A = (2x + 1)(4x^2 - 2x + 1)$, $B = (2x - 1)(2x + 1)$, the common factor is $2x + 1$; $\dfrac{A}{B} = \dfrac{4x^2 - 2x + 1}{2x - 1}$ for $x \neq \pm\dfrac{1}{2}$, and at $x = 2$ the value is $\dfrac{13}{3}$.

**Točkovanje:** a) 1 mark for recognising the cubes $(2x)^3$ and $1^3$, 1 mark for the factorisation $(2x + 1)(4x^2 - 2x + 1)$; b) 1 mark for the factorisation of $B$, 1 mark for the common factor $2x + 1$; c) 1 mark for the simplified fraction with the condition $x \neq \pm\dfrac{1}{2}$, 1 mark for the value $\dfrac{13}{3}$.

### Task 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

We consider expressions of the form $x^n - 2^n$ and $x^n + 2^n$, where $n$ is a natural number.

a) Factorise the expression $x^5 - 32$ into a linear factor and a factor of degree four. (2 marks)
b) Factorise the expression $x^5 + 32$ into a linear factor and a factor of degree four. (2 marks)
c) Use the factorisations from a) and b) to explain, without calculating powers, why the numbers $7^5 - 32$ and $3^5 + 32$ are divisible by $5$. (2 marks)
d) Factorise the expression $x^8 - 256$ into four factors with integer coefficients. (2 marks)
e) Explain why $x - 2$ and $x + 2$ are not factors of the expression $x^4 + 16$. (2 marks)

**Rešitev:**

1. a) $32 = 2^5$, so by the formula for $a^n - b^n$ with $a = x$, $b = 2$, $n = 5$: $x^5 - 32 = (x - 2)(x^4 + 2x^3 + 4x^2 + 8x + 16)$.
2. b) The exponent $5$ is odd, so the formula for a sum of odd powers with alternating signs applies: $x^5 + 32 = (x + 2)(x^4 - 2x^3 + 4x^2 - 8x + 16)$.
3. c) Into the factorisation from a) we substitute $x = 7$: $7^5 - 32 = 5 \cdot (7^4 + 2 \cdot 7^3 + 4 \cdot 7^2 + 8 \cdot 7 + 16)$. The second factor is an integer, so $7^5 - 32$ is divisible by $5$.
4. c) Into the factorisation from b) we substitute $x = 3$: $3^5 + 32 = 5 \cdot (3^4 - 2 \cdot 3^3 + 4 \cdot 3^2 - 8 \cdot 3 + 16)$. The second factor is an integer, so $3^5 + 32$ is also divisible by $5$.
5. d) The exponent is even, so we start with the difference of two squares: $x^8 - 256 = (x^4 - 16)(x^4 + 16)$.
6. d) We continue with the difference of two squares: $x^4 - 16 = (x^2 - 4)(x^2 + 4) = (x - 2)(x + 2)(x^2 + 4)$. So $x^8 - 256 = (x - 2)(x + 2)(x^2 + 4)(x^4 + 16)$.
7. e) If $x - c$ were a factor of the expression, the value of the expression at $x = c$ would be $0$, because this factor would then be $0$.
8. e) At $x = 2$ and at $x = -2$ we have $x^4 + 16 = 16 + 16 = 32 \neq 0$, so neither $x - 2$ nor $x + 2$ is a factor of the expression $x^4 + 16$.
9. Answer: $x^5 - 32 = (x - 2)(x^4 + 2x^3 + 4x^2 + 8x + 16)$, $x^5 + 32 = (x + 2)(x^4 - 2x^3 + 4x^2 - 8x + 16)$, the numbers $7^5 - 32$ and $3^5 + 32$ have the factor $5$, $x^8 - 256 = (x - 2)(x + 2)(x^2 + 4)(x^4 + 16)$, and the expression $x^4 + 16$ is not equal to $0$ at $x = \pm 2$.

**Točkovanje:** a) 1 mark for the factor $x - 2$, 1 mark for the correct second factor; b) 1 mark for the factor $x + 2$, 1 mark for the second factor with correctly alternating signs; c) 1 mark for explaining the divisibility of $7^5 - 32$, 1 mark for explaining the divisibility of $3^5 + 32$; d) 1 mark for $(x^4 - 16)(x^4 + 16)$, 1 mark for the factorisation into four factors; e) 1 mark for the criterion (the value at $x = \pm 2$ would have to be $0$), 1 mark for the calculation $32 \neq 0$ and the conclusion.

### Oral question 1

:::premisli
Derive the formula for factorising the difference of cubes $a^3 - b^3$ and, from it, the formula for the sum of cubes.
---
We have $a^3 - b^3 = (a - b)(a^2 + ab + b^2)$, which we confirm by multiplying out: $a^3 + a^2b + ab^2 - a^2b - ab^2 - b^3 = a^3 - b^3$. Since $(-b)^3 = -b^3$, we can write the sum as a difference $a^3 + b^3 = a^3 - (-b)^3$. Into the formula for the difference of cubes we substitute $-b$ for $b$ and get $a^3 + b^3 = (a + b)(a^2 - ab + b^2)$. The second factor $a^2 \pm ab + b^2$ cannot be factorised further with real numbers if $a$ and $b$ are of degree at most one (e.g. $2x$ and $3$).
:::

### Oral question 2

:::premisli
(Higher Level) Write down the formula for factorising the expression $a^n - b^n$ for a natural number $n$ and justify it by multiplying out.
---
We have $a^n - b^n = (a - b)(a^{n-1} + a^{n-2}b + \ldots + ab^{n-2} + b^{n-1})$. The second factor has $n$ terms, the powers of $a$ go down, the powers of $b$ go up, and all the terms have a plus sign. When we multiply the second factor by $a$, we get the terms from $a^n$ to $ab^{n-1}$; when we multiply it by $-b$, we get the terms from $-a^{n-1}b$ to $-b^n$. All the terms in between cancel in pairs, so only $a^n - b^n$ remains.
:::

### Oral question 3

:::premisli
(Higher Level) Explain for which natural exponents $n$ the expression $a^n + b^n$ can be factorised with the factor $a + b$, and give an example where this is not possible.
---
The expression $a^n + b^n$ has the factor $a + b$ when the exponent $n$ is odd. For odd $n$ we have $(-b)^n = -b^n$, so $a^n + b^n = a^n - (-b)^n$ and the formula for the difference of powers gives $a^n + b^n = (a + b)(a^{n-1} - a^{n-2}b + \ldots - ab^{n-2} + b^{n-1})$. If $a + b$ were a factor, the expression would have to equal $0$ at $b = -a$. For even $n$ we have $(-a)^n = a^n$, so at $b = -a$ the expression has the value $2a^n$, which for $a \neq 0$ is not $0$, and $a + b$ is not a factor; an example is $a^2 + b^2$, which at $a = 1$ and $b = -1$ gives $2$.
:::

## Drugače: With an analogy (Higher Level)

The second bracket of $a^n - b^n$ is like two voices in a choir moving in opposite directions. The soprano starts high ($a^{n-1}$) and descends one note at a time, the bass starts at the bottom ($b^0$) and rises one note at a time. At every step the sum of the two “pitches” (exponents) is $n - 1$:

$$a^3 - b^3 = (a - b)(a^2 b^0 + a^1 b^1 + a^0 b^2)$$

For a sum of odd powers a metronome joins in: the signs alternate plus, minus, plus … and the last beat is always plus. For an even power the number of terms is even, the last beat falls on a minus and the product is again $a^n - b^n$. That is why this form does not work for $a^n + b^n$.

## Drugače: Iz vsakdanjega življenja

Take any three-digit number, e.g. $254$, and write it twice in a row: $254254$. Such a number is always divisible by $7$, $11$ and $13$. Why?

1. $254254 = 254 \cdot 1001$.
2. $1001 = 10^3 + 1^3$ is a sum of cubes.
3. $10^3 + 1 = (10 + 1)(100 - 10 + 1) = 11 \cdot 91$.
4. $91 = 7 \cdot 13$, so $1001 = 7 \cdot 11 \cdot 13$.

Similarly, the difference of cubes $999 = 10^3 - 1 = 9 \cdot 111$ tells us that $999$ is divisible by $111$, and since $111 = 3 \cdot 37$, we have $999 = 27 \cdot 37$. So the formulas for cubes are also a tool for mental arithmetic and number tricks.

## Preveri se

? Which expression is the odd one out? Three are a sum or difference of cubes of two monomials with integer coefficients, one is not.
- $x^3 - 8$
~ $8 = 2^3$, so this is a difference of cubes: $(x - 2)(x^2 + 2x + 4)$.
- $27 + y^3$
~ $27 = 3^3$, this is a sum of cubes: $(3 + y)(9 - 3y + y^2)$.
+ $x^3 + 9$
- $64a^3 - 1$
~ $64a^3 = (4a)^3$ and $1 = 1^3$, this is a difference of cubes.
> $9$ is not the cube of an integer, so $x^3 + 9$ cannot be factorised with integer coefficients. The other three are: $8 = 2^3$, $27 = 3^3$, $64a^3 = (4a)^3$.

? (no calculator) Use the difference of cubes to calculate $13^3 - 12^3$.
= 469 | 0
~ 1 | That is $(13 - 12)^3$. The difference of cubes is not the cube of the difference.
~ 625 | You wrote the second bracket as $(13 + 12)^2$. The middle term is $13 \cdot 12$, not $2 \cdot 13 \cdot 12$.
~ 25 | You wrote the second bracket as $13 + 12$, as in the difference of two squares. The second bracket is $13^2 + 13 \cdot 12 + 12^2$.
> $(13 - 12)(169 + 156 + 144) = 1 \cdot 469 = 469$.

? (Higher Level) Why can $a^4 + b^4$ not be factorised with the factor $a + b$?
- Because $4$ is not a prime number.
~ What matters is whether the exponent is even, not whether it is prime. $a^9 + b^9$ (the exponent $9$ is not prime) also has the factor $a + b$.
+ Because $(-b)^4 = b^4$; for $a = 1$, $b = -1$ we have $a + b = 0$, but the expression is $2$, so $a + b$ is not a factor.
- Because a sum of powers can never be factorised.
~ A sum of odd powers can be factorised, e.g. $a^3 + b^3 = (a + b)(a^2 - ab + b^2)$.
> If $a + b$ were a factor, the expression would equal $0$ everywhere where $a + b = 0$. For an even exponent this is not true.

? Ana factorises $x^6 - 64$ in four steps:

Step 1: $x^6 - 64 = (x^3 - 8)(x^3 + 8)$
Step 2: $x^3 - 8 = (x - 2)(x^2 + 2x + 4)$
Step 3: $x^3 + 8 = (x + 2)(x^2 + 2x + 4)$
Step 4: $x^6 - 64 = (x - 2)(x^2 + 2x + 4) \cdot {}$
$\qquad {} \cdot (x + 2)(x^2 + 2x + 4)$

Enter the number of the step that contains the first mistake.
= 3 | 0
~ 1 | Step 1 is correct: $x^6 - 64 = (x^3)^2 - 8^2$ is a difference of two squares.
~ 2 | Step 2 is correct: for a difference of cubes the second bracket has only pluses.
~ 4 | Step 4 only copies the previous two steps; the mistake was made earlier.
> For a sum of cubes the middle term has the opposite sign: $x^3 + 8 = (x + 2)(x^2 - 2x + 4)$.

? Put the steps for factorising the expression $3x^4 - 3x$ in the correct order.
1. Take out the common factor: $3x(x^3 - 1)$.
2. Recognise the difference of cubes: $x^3 - 1^3$.
3. Use the formula: $3x(x - 1)(x^2 + x + 1)$.
4. Check whether any factor can be factorised further.
5. Check by multiplying out.
> We always take out the common factor first, then use the formula, and finally inspect the factors and check: $3x^4 - 3x = 3x(x - 1)(x^2 + x + 1)$.

<<RACUN
enako: a^3-b^3 | (a-b)*(a^2+a*b+b^2)
enako: a^3+b^3 | (a+b)*(a^2-a*b+b^2)
vrednost: 4^3-3^3 | 37
vrednost: 9*111 | 999
enako: a^5+b^5 | (a+b)*(a^4-a^3*b+a^2*b^2-a*b^3+b^4)
enako: a^4-b^4 | (a-b)*(a^3+a^2*b+a*b^2+b^3)
enako: x^6-1 | (x-1)*(x^2+x+1)*(x+1)*(x^2-x+1)
enako: x^4+x^2+1 | (x^2+x+1)*(x^2-x+1)
enako: 8*x^3-27 | (2*x-3)*(4*x^2+6*x+9)
enako: 2*a^4+54*a | 2*a*(a+3)*(a^2-3*a+9)
vrednost: 32^3-30^3 | 5768
vrednost: 2^10-1 | 1023
vrednost: 31*33 | 1023
vrednost: 13^3-12^3 | 469
enako: x^6-64 | (x-2)*(x^2+2*x+4)*(x+2)*(x^2-2*x+4)
enako: 3*x^4-3*x | 3*x*(x-1)*(x^2+x+1)
vrednost: 7*11*13 | 1001
enako: (x+1)^3-8 | (x-1)*(x^2+4*x+7)
vrednost: 3^3-8 | 19
enako: 8*x^3+1 | (2*x+1)*(4*x^2-2*x+1)
enako: 4*x^2-1 | (2*x-1)*(2*x+1)
enako: (8*x^3+1)/(4*x^2-1) | (4*x^2-2*x+1)/(2*x-1)
vrednost: (4*2^2-2*2+1)/(2*2-1) | 13/3
vrednost: (8*2^3+1)/(4*2^2-1) | 13/3
enako: x^5-32 | (x-2)*(x^4+2*x^3+4*x^2+8*x+16)
enako: x^5+32 | (x+2)*(x^4-2*x^3+4*x^2-8*x+16)
vrednost: 7^5-32 | 5*3355
vrednost: 7^4+2*7^3+4*7^2+8*7+16 | 3355
vrednost: 3^5+32 | 5*55
vrednost: 3^4-2*3^3+4*3^2-8*3+16 | 55
enako: x^8-256 | (x^4-16)*(x^4+16)
enako: x^8-256 | (x-2)*(x+2)*(x^2+4)*(x^4+16)
vrednost: (-2)^4+16 | 32
>>

:::simboli
a | base of the first power | | | in Example 3 the outer edge of the cube
b | base of the second power | | | in Example 3 the inner edge of the cube
n | exponent | | | a natural number
x | variable | | |
V | volume of wood | V = a^3 - b^3 | cm^3 |
A, B | the given expressions, which we factorise and use to form a fraction | A = 8x^3 + 1, B = 4x^2 - 1 | |
c | the number at which we check whether $x - c$ is a factor | | |
:::
