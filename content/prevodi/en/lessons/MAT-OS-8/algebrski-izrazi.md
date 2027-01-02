---
izvirnik: 9e359601d801
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tim keeps the score at a school basketball tournament. After every match he has to work out the points for twelve players. A basket from open play brings $2$ points (a two-pointer), a shot from behind the line $3$ points (a three-pointer), and a free throw $1$ point.

The first player takes him a minute, the second another minute. Tim notices that he repeats the same calculation every time and only the numbers of shots change. So in the margin of the score sheet he writes a single rule with letters. What does this rule look like and how can he use it to calculate quickly? This is exactly what algebraic expressions are.

## Razlaga

**First, one player.** Jan scored $4$ two-pointers, $1$ three-pointer and $3$ free throws. Tim calculates:

$$4 \cdot 2 + 1 \cdot 3 + 3 \cdot 1 = 8 + 3 + 3 = 14$$

Jan has $14$ points.

**From the example to a rule.** For each player only three numbers change: how many two-pointers, three-pointers and free throws they scored. Let us denote them by the letters $d$, $t$ and $p$. The rule for the points is then:

$$2d + 3t + p$$

A letter that stands for any number is called a **variable**. An **algebraic expression** is a piece of notation in which numbers and variables are connected by arithmetic operations. Examples: $3x$, $a + 5$, $2d + 3t + p$, $x^2 - 4$.

**Agreements about notation.**

- We leave out the multiplication sign between a number and a letter: instead of $2 \cdot d$ we write $2d$.
- We write the number before the letter: $5a$, not $a5$.
- Instead of $1 \cdot p$ we write $p$, and instead of $(-1) \cdot x$ we write $-x$.
- Instead of $x \cdot x$ we write $x^2$.
- We write division as a fraction: $a : 4 = \dfrac{a}{4}$.

**Words into an expression.** Common phrases:

| Text | Expression |
|---|---|
| the number $x$ increased by $7$ | $x + 7$ |
| the number $x$ decreased by $7$ | $x - 7$ |
| $7$ decreased by $x$ | $7 - x$ |
| three times the number $x$ | $3x$ |
| a third of the number $x$ | $\dfrac{x}{3}$ |
| the square of the number $x$ | $x^2$ |

In subtraction the order matters: $x - 7$ and $7 - x$ are not the same.

**The value of an expression.** When we substitute numbers for the variables, we get a numerical expression. The number we calculate is the **value of the expression** for the chosen numbers. For Jan we substituted $d = 4$, $t = 1$, $p = 3$ and got the value $14$.

We calculate in the usual order: brackets, powers, multiplication and division, and finally addition and subtraction. We always put a negative number in brackets when we substitute it.

:::premisli
In a match Ema scored only three-pointers, $5$ of them. What is the value of the expression $2d + 3t + p$ for her? Predict before you calculate.
---
$15$. We substitute $d = 0$, $t = 5$, $p = 0$: $2 \cdot 0 + 3 \cdot 5 + 0 = 15$. The terms with $d$ and $p$ are equal to $0$.
:::

**Terms and like terms.** An expression is made up of **terms**, which are separated by the signs $+$ and $-$. A term has a **coefficient** (a numerical factor) and a **letter part**. In the term $-5xy$ the coefficient is $-5$ and the letter part is $xy$.

In the first match Jan scored $4$ two-pointers, in the second $3$ two-pointers. Together that is $7$ two-pointers. The same is true for shots worth $x$ points: $4$ shots of $x$ and another $3$ shots of $x$ make $7$ shots of $x$, so $4x + 3x = 7x$.

But if he scored $4$ shots of $x$ points and $3$ shots of $y$ points, he does not have $7$ equal shots. The expression $4x + 3y$ stays as it is.

**Like terms** have the same letter part; their coefficients may be different. $3x$ and $-7x$ are like terms. The terms $3x$ and $3x^2$ are not like terms, because $x$ is a different letter part from $x^2$. Terms without letters, for example $5$ and $-2$, are like each other.

**Simplifying.** We add like terms by adding the coefficients and copying the letter part:

$$3x + 5x = (3 + 5)x = 8x$$

We do not combine unlike terms: $3x + 5y$ stays $3x + 5y$.

In the simulation below (“Algebra tiles: like terms”) each term is a tile: a large square is $x^2$, a rod is $x$, a small square is $1$. Build $2x^2 - x + 3$, then add one more $+x$ tile. Notice that $x$ and $-x$ cancel out, while the squares and the ones stay as they were.

:::premisli
Can we write $3x + 2x^2$ as a single term, for example $5x^2$? Think about it with tiles.
---
No. The rod $x$ and the square $x^2$ are tiles of different shapes, so we do not count them together. For $x = 2$ we have $3x + 2x^2 = 6 + 8 = 14$, while $5x^2$ would give $20$.
:::

## Rešeni primeri

### Example 1 (easier): writing an expression

At training Maja runs $n$ laps of $400\,\text{m}$, then another $150\,\text{m}$ to the changing room. Write an expression for the distance she runs and check it for $n = 3$.

**Podatki:** one lap $= 400\,\text{m}$, number of laps $n$, an extra $150\,\text{m}$, check for $n = 3$
**Iščemo:** an expression for the distance in metres and its value for $n = 3$

:::formula
distance $=$ (length of a lap) $\cdot$ (number of laps) $+$ extra distance
:::

**Rešitev:**

1. $n$ laps of $400\,\text{m}$ is $400n$ metres, because the lap is repeated $n$ times.
2. We add the extra $150\,\text{m}$: the expression is $400n + 150$.
3. We check for $n = 3$: $400 \cdot 3 + 150 = 1350$.
4. Answer: Maja runs $400n + 150$ metres; with three laps that is $1350\,\text{m}$.

### Example 2: the value of an expression

Calculate the value of the expression $2a^2 - 3b$ for $a = -3$ and $b = 4$.

**Podatki:** the expression $2a^2 - 3b$, $a = -3$, $b = 4$
**Iščemo:** the value of the expression

:::formula
Substitute the numbers (negative ones in brackets), then: powers, multiplication, subtraction.
:::

**Rešitev:**

1. We substitute, with the negative number in brackets: $2 \cdot (-3)^2 - 3 \cdot 4$.
2. First the power: $(-3)^2 = 9$, because the product of two negative numbers is positive.
3. Then multiplication: $2 \cdot 9 = 18$ and $3 \cdot 4 = 12$.
4. Finally subtraction: $18 - 12 = 6$.
5. Answer: the value of the expression is $6$.

### Example 3 (harder): simplifying and the value

Simplify the expression $4x + 3y - 7x + 5 - y + 2$ and calculate its value for $x = 2$ and $y = -1$.

**Podatki:** the expression $4x + 3y - 7x + 5 - y + 2$, $x = 2$, $y = -1$
**Iščemo:** the simplified expression and its value

:::formula
$ma + na = (m + n)a$ (we add the coefficients of like terms)
:::

**Rešitev:**

1. We sort the terms by their letter part; the sign in front of a term goes with it:
   - with $x$: $4x$ and $-7x$,
   - with $y$: $3y$ and $-y$ (coefficient $-1$),
   - numbers: $5$ and $2$.
2. We add the coefficients: $4x - 7x = -3x$, $3y - y = 2y$, $5 + 2 = 7$.
3. The simplified expression: $-3x + 2y + 7$.
4. We substitute: $-3 \cdot 2 + 2 \cdot (-1) + 7 = -6 - 2 + 7 = -1$.
5. We check with the original expression: $8 - 3 - 14 + 5 + 1 + 2 = -1$. It agrees, so the simplification is correct.
6. Answer: the expression equals $-3x + 2y + 7$, and its value is $-1$.

### Example 4: your turn

In a board game a blue token is worth $x$ points and a red one $y$ points. The values are decided by a die before the last round. Lara has $5$ blue and $2$ red tokens. In the last round she gets another $3$ blue ones, but has to give back $1$ red one. The die decides $x = 3$ and $y = -2$. How many points does Lara have?

**Podatki:** $5$ blue and $2$ red, then $+3$ blue and $-1$ red; $x = 3$, $y = -2$
**Iščemo:** Lara's points

:::formula
Simplify with $ma + na = (m + n)a$, then substitute.
:::

**Rešitev:**

1. The expression for the points: $5x + 2y + 3x - y$.
2. Like terms: $5x + 3x = 8x$ and $2y - y = y$, so $8x + y$.
3. Substitute $x = 3$ and $y = -2$ and calculate it yourself, then check:

:::premisli
What is the value of the expression $8x + y$ for $x = 3$ and $y = -2$?
---
$8 \cdot 3 + (-2) = 24 - 2 = 22$. Lara has $22$ points.
:::

## Pogoste napake

- **Combining unlike terms.** “$3x + 2y = 5xy$, because I add the numbers and put the letters together.” The terms have different letter parts, like two-pointers and three-pointers. For $x = 2$, $y = 1$ we have $3x + 2y = 8$, but $5xy$ is $10$. Leave the expression as it is.
- **The power increases when adding.** “$3x^2 + 2x^2 = 5x^4$.” When adding like terms only the coefficient changes; the letter part stays: $5x^2$. The power increases only when multiplying, $x \cdot x = x^2$.
- **Forgetting the coefficient $1$.** “In $3y - y$ the term $y$ has no number, so I'll leave it out.” The term $y$ has the coefficient $1$, and the term $-y$ has $-1$. Correct: $3y - y = 2y$.
- **A negative number without brackets.** For $x = -2$ a pupil writes $-2^2 = -4$. Without brackets only the $2$ is squared. Correct: $(-2)^2 = 4$.
- **Reversed order in subtraction.** “$7$ decreased by $x$” is written as $x - 7$. It is the number $7$ that we are decreasing, so the expression is $7 - x$. Check with a number: for $x = 2$ we have $7 - 2 = 5$.

## Povzetek

- An algebraic expression is made up of numbers, variables and arithmetic operations, for example $2d + 3t + p$.
- We leave out the multiplication sign between a number and a letter: $3 \cdot x = 3x$; $x \cdot x = x^2$.
- We get the value of an expression by substituting numbers and following the order of operations; we put negative numbers in brackets.
- Like terms have the same letter part. We add them by adding the coefficients: $3x + 5x = 8x$.
- We do not combine unlike terms; $x$ and $x^2$ are not like terms.

## Drugače: Z analogijo

Imagine that $x$ is a box of sweets. All the boxes are the same, but you do not know how many sweets are in one.

- $3x$ is three boxes, $5x$ is five boxes. Together that is eight boxes: $3x + 5x = 8x$. You do not know how many sweets there are, but you can add the number of boxes.
- If you also have $2$ single sweets, you cannot add them to the boxes. You do not know how many sweets are in a box, so $8x + 2$ stays like that.
- $x^2$ is like a large crate containing $x$ boxes. A crate and a box are not the same thing, so we do not add $x$ and $x^2$ together.

When you evaluate an expression, you open the box: you find out how many sweets are in it (the value of $x$) and count them all.

## Drugače: Bolj natančno

Why do we add like terms by adding the coefficients? Because of the **distributive law** of multiplication over addition, which holds for all numbers:

$$ma + na = (m + n)a$$

So $3x + 5x = (3 + 5)x = 8x$. Check for $x = 4$: the left-hand side $3 \cdot 4 + 5 \cdot 4 = 12 + 20 = 32$, the right-hand side $8 \cdot 4 = 32$.

An equality that holds for all values of the variables means that the expressions are **equivalent**: $3x + 5x$ and $8x$ have the same value for every $x$, they are just written differently.

For unlike terms there is no such rule. One counterexample is enough: for $x = 2$ we have $x + x^2 = 2 + 4 = 6$, while $2x^2$ would give $8$. So we cannot write $x + x^2$ as a single term.

## Preveri se

? Which term does **not** belong with the others (is not like the others)?
- $x$
~ The term $x$ has the coefficient $1$, it is just not written. The letter part is $x$, as in the others.
- $-2x$
~ A negative coefficient does not change the letter part. $-2x$ is like $7x$.
+ $3x^2$
- $7x$
~ A large coefficient does not matter. Only the letter part decides whether terms are alike.
> $x$, $-2x$ and $7x$ have the letter part $x$. The term $3x^2$ has the letter part $x^2$, so it is not like the others.

? What is the value of the expression $3x^2 - 2x$ for $x = -2$?
- $-8$
~ You wrote $-2^2 = -4$. Put a negative number in brackets when you substitute it: $(-2)^2 = 4$.
- $8$
~ The term $-2 \cdot (-2)$ is $+4$, not $-4$: the product of two negative numbers is positive.
- $40$
~ You squared $3x$ instead of just $x$. In $3x^2$ only $x$ is squared.
+ $16$
> $3 \cdot (-2)^2 - 2 \cdot (-2) = 3 \cdot 4 + 4 = 16$.

? Why can we write $4x + 3x$ as $7x$, but not the expression $4x + 3y$ as $7xy$?
- Because $y$ stands for a larger number than $x$.
~ The size of the numbers does not matter; $x$ and $y$ can be any numbers.
+ Because $4x$ and $3x$ have the same letter part, but $4x$ and $3y$ do not.
- Because we are not allowed to add terms with letters at all.
~ We are, but only like terms. $4x + 3x = 7x$ holds for every $x$.
> We can add only like terms. For $x = 2$, $y = 1$ we have $4x + 3y = 11$, but $7xy$ is $14$, so the equality does not hold.

? Nik is simplifying $5a + 2b - 3a + b$. **Step 1:** $5a - 3a = 2a$. **Step 2:** $2b + b = 2b$. **Step 3:** the result is $2a + 2b$. Where is the first mistake?
- In step 1.
~ $5a - 3a = (5 - 3)a = 2a$ is correct; the sign $-$ goes with the term $3a$.
+ In step 2.
- In step 3.
~ Step 3 only writes down what the first two gave. The mistake happened earlier.
- There is no mistake.
~ The term $b$ has the coefficient $1$, which Nik left out.
> $2b + b = 2b + 1b = 3b$. The correct result is $2a + 3b$.

? Tina and Ema each hire a tennis court. Tina pays $8h + 3$ euros and Ema $8h + 2$ euros, where $h$ is the number of hours. How much do they pay altogether for $2$ hours?
- $21\,\text{€}$
~ You get this if you take $8h + 8h = 8h$. Add the coefficients: $16h$.
- $42\,\text{€}$
~ You get this if you combine $16h + 5$ into $21h$. The terms $16h$ and $5$ are not like terms.
+ $37\,\text{€}$
> Together: $8h + 3 + 8h + 2 = 16h + 5$. For $h = 2$: $16 \cdot 2 + 5 = 37$, so $37\,\text{€}$.

:::simboli
d | number of two-pointers scored | | | a player's points: 2d + 3t + p
t | number of three-pointers scored | |
p | number of free throws scored | |
x, a | variables in expressions | | | we substitute numbers for them
m, n | coefficients of like terms | | | in the problem about Maja, n is the number of laps
:::
