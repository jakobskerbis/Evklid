---
izvirnik: 2466e151609a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to start with. A recipe for biscuits says $0.4\,\text{kg}$ of flour. You are baking only half the recipe, so you multiply the flour by $0.5$. Mum says you need $0.2\,\text{kg}$. Your brother claims it is $2\,\text{kg}$, and your sister $0.02\,\text{kg}$. Who is right? Try to answer before you read on.

Common sense helps: half of $0.4\,\text{kg}$ must be less than $0.4\,\text{kg}$. So your brother is certainly wrong. Between Mum and your sister, the rule for the decimal point decides. Mum is right. The multiplication rule in the explanation tells you why. In the kitchen, in shops and when measuring you calculate with decimal numbers every day, so it is worth knowing where to put the decimal point.

## Razlaga

You can already add, subtract, multiply and divide natural numbers with written methods. With decimal numbers we use the same digits in the same way. Only one thing is new: **where the decimal point goes**. So we will place each operation next to the calculation with natural numbers and look for the difference.

| Operation | Natural numbers | Decimal numbers |
|---|---|---|
| addition, subtraction | ones under ones | point under point |
| multiplication | we do not line anything up | we count the decimal places |
| division | we stop at the remainder | point in the quotient, we add zeros |

**1. Addition and subtraction.** With natural numbers we write one number under the other lined up on the right, because that is where the ones are. In decimal numbers the ones are just before the decimal point. So we write the numbers **point under point**. We fill the missing places with zeros, which do not change the value. You put $2.5\,\text{kg}$ of potatoes in a bowl and then another $0.75\,\text{kg}$:

```
  2,50
+ 0,75
------
  3,25
```

Then we calculate as with natural numbers and write the decimal point under the decimal points. There are $3.25\,\text{kg}$ of potatoes in the bowl.

**2. Multiplication.** Here the difference is greatest: we **do not line up** the decimal points. First we ignore the decimal points and multiply the natural numbers. Then we count the decimal places of both factors together. The product has that many decimal places.

Why? One tenth of one tenth is a hundredth. For $0.3 \cdot 0.2$ we multiply $3 \cdot 2 = 6$, but each part is a hundredth, so $0.3 \cdot 0.2 = 0.06$.

Now you can solve the puzzle: $4 \cdot 5 = 20$, there are two decimal places, so $0.4 \cdot 0.5 = 0.20 = 0.2$. Your sister crossed out the zero at the end too early and got $0.02$. We may delete the zero only when the decimal point is in the right place.

:::premisli
With natural numbers, multiplication never makes a number smaller. Predict: is $8 \cdot 0.5$ more or less than $8$?
---
Less: $8 \cdot 0.5 = 4$. If you multiply by a number between $0$ and $1$, you take only a part of the number. This is a new difference compared with natural numbers.
:::

**3. Multiplying and dividing by $10$, $100$, $1000$.** When multiplying, the decimal point moves to the right by as many places as the multiplier has zeros: $3.47 \cdot 100 = 347$. When dividing, it moves to the left: $45.6 : 10 = 4.56$.

**4. Dividing by a natural number.** We divide as with natural numbers. There are two differences. When we cross the decimal point in the dividend, we also write it in the quotient. When we have a remainder, we do not stop but add a zero to the dividend and keep dividing.

**5. Dividing by a decimal number.** We have no written method for dividing by a decimal divisor. So we **multiply the dividend and the divisor by the same number** ($10$, $100$ or $1000$) to make the divisor a natural number. The quotient does not change. An example from the kitchen: how many $0.6\,\text{l}$ glasses can you fill from $4.8\,\text{l}$? In decilitres this is $48\,\text{dl} : 6\,\text{dl}$, so $4.8 : 0.6 = 48 : 6 = 8$ glasses.

:::premisli
Why is $3 : 0.5$ more than $3$, although with natural numbers division does not make a number greater?
---
We are asking how many times a half goes into $3$. Two halves go into each whole, so $3 : 0.5 = 30 : 5 = 6$. Dividing by a number between $0$ and $1$ makes the result greater.
:::

**6. Estimate and check.** Before you calculate, estimate the result with rounded numbers. Afterwards, check it with the inverse operation: subtraction with addition, division with multiplication.

In the simulation below, “Calculating with decimal numbers on a number line”, add $0.7$ and $0.5$. Count the small steps of one tenth each: how many are there altogether? Notice why the result is $1.2$ and not $0.12$.

## Rešeni primeri

### Example 1 (easier): flour in the pantry

For bread you mix $1.25\,\text{kg}$ of white flour and $0.6\,\text{kg}$ of wholemeal flour. How much flour do you use? How much is left from a bag with $2\,\text{kg}$ of flour?

**Podatki:** white flour $1.25\,\text{kg}$, wholemeal flour $0.6\,\text{kg}$, bag $2\,\text{kg}$
**Iščemo:** the flour used and the flour left over

:::formula
Addition and subtraction: point under point, fill the missing places with zeros.
:::

**Rešitev:**

1. We add a zero so that the numbers have the same number of decimal places: $1.25 + 0.60$.
2. We add: $1.25 + 0.6 = 1.85$. The estimate $1 + 1 = 2$ agrees.
3. For the flour left over we write $2.00 - 1.85$, because $2$ has no decimal places.
4. We subtract: $2 - 1.85 = 0.15$. Check: $1.85 + 0.15 = 2$.
5. Answer: you use $1.85\,\text{kg}$ of flour, and $0.15\,\text{kg}$ is left.

### Example 2: multiplying and dividing by a natural number

Work out $2.4 \cdot 1.5$ and $7.56 : 4$.

**Podatki:** the product $2.4 \cdot 1.5$, the quotient $7.56 : 4$
**Iščemo:** the values of both calculations

:::formula
Multiplication: decimal places of the product = decimal places of both factors together. Division by a natural number: we write the decimal point in the quotient when we cross it.
:::

**Rešitev:**

1. We ignore the decimal points: $24 \cdot 15 = 360$.
2. The factors have two decimal places altogether, so $2.4 \cdot 1.5 = 3.60 = 3.6$. Estimate: $2 \cdot 1.5 = 3$, and $3.6$ is a little more.
3. Division: $7 : 4 = 1$, remainder $3$. We cross the decimal point and write it in the quotient.
4. We bring down $5$: $35 : 4 = 8$, remainder $3$. We bring down $6$: $36 : 4 = 9$, remainder $0$.
5. Answer: $2.4 \cdot 1.5 = 3.6$ and $7.56 : 4 = 1.89$. Check: $1.89 \cdot 4 = 7.56$.

### Example 3 (harder): juice in glasses

There is $1.8\,\text{l}$ of juice in a jug. One glass holds $0.15\,\text{l}$. How many glasses can you fill? The jug of juice costs $3.60\,€$. How much does one glass of juice cost?

**Podatki:** juice $1.8\,\text{l}$, glass $0.15\,\text{l}$, price of the jug $3.60\,€$
**Iščemo:** the number of glasses and the price of one glass

:::formula
Number of glasses $= 1.8 : 0.15$, price of a glass $= 3.60 : \text{number of glasses}$
:::

**Rešitev:**

1. The divisor $0.15$ has two decimal places, so we multiply both terms by $100$: $180 : 15$.
2. We divide: $180 : 15 = 12$. Check: $0.15 \cdot 12 = 1.8$.
3. The price of one glass: $3.6 : 12$. We have $3 : 12 = 0$, remainder $3$. We write $0$ and the decimal point in the quotient.
4. We bring down $6$: $36 : 12 = 3$, so $3.6 : 12 = 0.3$.
5. Answer: you can fill $12$ glasses, and one glass of juice costs $0.30\,€$.

### Example 4: now you

You share $2.7\,\text{l}$ of soup equally between $6$ bowls. How much soup is in one bowl?

**Podatki:** soup $2.7\,\text{l}$, bowls $6$
**Iščemo:** the soup in one bowl

:::formula
Division by a natural number: $2.7 : 6$
:::

**Rešitev:**

1. Estimate: $3 : 6$ is a half, so the result will be about $0.5\,\text{l}$.
2. $2 : 6 = 0$, remainder $2$. We write $0$ in the quotient, then the decimal point.
3. We bring down $7$: $27 : 6 = 4$, remainder $3$. Continue on your own, then check:

:::premisli
How do you finish the division, and how much soup is in a bowl?
---
We add a zero to the dividend: $30 : 6 = 5$, remainder $0$. There is $2.7 : 6 = 0.45\,\text{l}$ of soup in a bowl. Check: $0.45 \cdot 6 = 2.7$.
:::

## Pogoste napake

- **Lining up on the right.** For $12.75 + 3.4$ a pupil writes $4$ under $5$, as they are used to with natural numbers, and gets $13.09$. This adds hundredths to tenths. Correct: $12.75 + 3.40 = 16.15$, point under point.
- **Too few decimal places in the product.** For $0.4 \cdot 0.3$ a pupil thinks: “Each factor has one decimal place, so the result has one too” and writes $1.2$. The decimal places add up: $1 + 1 = 2$, so $0.12$. An estimate helps: both factors are between $0$ and $1$, so the product must also be less than $1$.
- **“Multiplication always makes a number greater.”** Not true: $8 \cdot 1 = 8$, and with decimal numbers the product can even be smaller. To multiply by a number between $0$ and $1$ means to take a part: $8 \cdot 0.5 = 4$. Similarly, dividing by a number between $0$ and $1$ makes the result greater.
- **A forgotten zero in the quotient.** For $2.7 : 6$ a pupil starts straight away with $27 : 6$ and writes $4.5$. As $6$ goes into $2$ zero times, the quotient must start with $0{,}$, so $0.45$. A check by multiplication shows the mistake at once.
- **Only the divisor is multiplied.** For $6.3 : 0.7$ a pupil changes the divisor to $7$ but not the dividend, and gets $0.9$. The quotient stays the same only if we multiply both terms by the same number: $63 : 7 = 9$.

## Povzetek

- We add and subtract decimal numbers **point under point**, and fill the missing places with zeros.
- When multiplying, we multiply as if they were natural numbers, and the product has as many decimal places as the factors have together.
- When dividing by a natural number, we divide as usual and write the decimal point in the quotient when we cross it; we add zeros to the remainder.
- When dividing by a decimal number, we multiply the dividend and the divisor by the same number ($10$, $100$ or $1000$) so that the divisor is a natural number.
- Multiplying by $10$, $100$, $1000$ moves the decimal point to the right, dividing moves it to the left.
- Multiplying by a number between $0$ and $1$ makes a number smaller, and dividing by it makes it greater.
- We always estimate the result and, if possible, check it with the inverse operation.

## Drugače: Na sliki

Imagine a square whose size is $1$. It is divided into $10$ columns, so one column is $0.1$. If you divide each column into $10$ more small squares, one small square is $0.01$ (a hundredth).

Now look at $0.3 \cdot 0.2$. We divide the square into $10$ horizontal and $10$ vertical strips. We mark $3$ columns and $2$ rows. Where they overlap there are $3 \cdot 2 = 6$ small squares, each of size $0.01$. So $0.3 \cdot 0.2 = 0.06$.

The picture shows why the product has **two** decimal places: a tenth of a tenth is a hundredth. It also shows why the product is smaller than both factors: the overlap is only a small part of the square.

For addition, imagine a number line on which the units are divided into tenths. $3.4 + 0.7$ means a jump of seven small steps from $3.4$. We land at $4.1$.

## Drugače: Iz vsakdanjega življenja

**Money.** Prices are decimal numbers with two decimal places: $1.35\,€$ means $1$ euro and $35$ cents.

You buy bread for $1.35\,€$ and milk for $0.89\,€$:

$$1.35 + 0.89 = 2.24$$

You pay $2.24\,€$ altogether. If you pay with $5\,€$, you get $5.00 - 2.24 = 2.76\,€$ back.

**Multiplication.** Three identical ice creams at $1.80\,€$ each cost $3 \cdot 1.80 = 5.40\,€$. Think: $3 \cdot 180$ cents is $540$ cents.

**Division.** A pizza costs $9.60\,€$, and four friends split the bill into equal parts. Each one pays $9.60 : 4 = 2.40\,€$.

Money is a good way to check: if you calculate in cents (natural numbers) and then put the decimal point back, you get the same result.

## Drugače: Bolj natančno

Why do the rules work? Decimal numbers can be written as decimal fractions with denominators $10$, $100$ or $1000$.

**Multiplication.** $0.3 \cdot 0.07 = \dfrac{3}{10} \cdot \dfrac{7}{100} = \dfrac{21}{1000} = 0.021$. The denominators are multiplied: $10 \cdot 100 = 1000$, which means three decimal places. That is why we add the numbers of decimal places.

**Addition.** $0.4 + 0.25 = \dfrac{40}{100} + \dfrac{25}{100} = \dfrac{65}{100} = 0.65$. We can add hundredths only to hundredths. So we even out the numbers by adding zeros (point under point).

**Division.** The quotient does not change if we multiply the dividend and the divisor by the same non-zero number: $4.8 : 0.6 = 48 : 6 = 8$. If we multiplied only the divisor, we would be dividing by a number ten times as large and would get a result ten times smaller.

## Preveri se

? Which statement is correct?
- When multiplying decimal numbers, we write point under point.
~ We write point under point only when adding and subtracting. When multiplying, we count the decimal places.
+ When adding decimal numbers, we write point under point.
- The product has as many decimal places as the factor with more decimal places.
~ The decimal places of both factors add up: $0.4 \cdot 0.3 = 0.12$ has two.
- When dividing by a decimal number, we multiply only the divisor by $10$.
~ If you multiply only the divisor, the quotient changes. You have to multiply both terms.
> Point under point makes sure that ones are under ones, tenths under tenths and hundredths under hundredths.

? Lan wrote: $0.4 \cdot 0.3 = 1.2$. Where is the mistake?
- There is no mistake, each factor has one decimal place and so does the result.
~ We do not copy the decimal places, we add them up. The product of two numbers between $0$ and $1$ is always less than $1$.
+ The product must have two decimal places; the correct answer is $0.12$.
- Lan multiplied incorrectly; the correct answer is $0.7$.
~ $0.7$ is the sum $0.4 + 0.3$, not the product.
- The product must have three decimal places; the correct answer is $0.012$.
~ The factors have $1 + 1 = 2$ decimal places altogether, not three.
> $4 \cdot 3 = 12$, there are two decimal places altogether, so $0.4 \cdot 0.3 = 0.12$.

? Which calculation has the greatest result?
- $5 \cdot 0.8$
~ Multiplying by a number between $0$ and $1$ makes it smaller: $5 \cdot 0.8 = 4$.
- $5 + 0.8$
~ The sum is $5.8$, which is indeed more than $5$, but dividing by $0.8$ gives even more.
+ $5 : 0.8$
- $5 - 0.8$
~ The difference is $4.2$, less than $5$.
> $5 : 0.8 = 50 : 8 = 6.25$. Dividing by a number between $0$ and $1$ makes the result greater, so this is the greatest.

? What is $6.3 : 0.7$?
- $0.9$
~ You multiplied only the divisor: $6.3 : 7 = 0.9$. You have to multiply both terms.
- $90$
~ You multiplied the dividend by $100$ but the divisor by $10$. You have to multiply both by the same number.
+ $9$
> We multiply the dividend and the divisor by $10$: $63 : 7 = 9$. Check: $9 \cdot 0.7 = 6.3$.

? A kilogram of apples for a strudel costs $1.60\,€$. How much do you pay for $2.5\,\text{kg}$?
- $4.10\,€$
~ That is the sum $1.6 + 2.5$. You get the price of several kilograms by multiplying.
- $40\,€$
~ The product $16 \cdot 25 = 400$ has too few decimal places. The factors have two altogether.
+ $4\,€$
- $0.40\,€$
~ You wrote three decimal places instead of two. Estimate: more than $2\,\text{kg}$ at $1.6\,€$ must cost more than $3\,€$.
> $16 \cdot 25 = 400$, two decimal places: $1.6 \cdot 2.5 = 4.00 = 4$. You pay $4\,€$.

:::simboli
\text{number of glasses} | how many glasses we fill from the jug of juice | \text{number of glasses} = 1.8 : 0.15 | | volume of the jug : volume of a glass
:::
