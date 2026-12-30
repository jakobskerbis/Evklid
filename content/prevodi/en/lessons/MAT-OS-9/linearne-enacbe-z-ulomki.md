---
izvirnik: 50c9a107b898
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You are saving for a telescope that would let you see Saturn's rings. You have already saved half of the price. Your grandmother has promised you a third. You are still $40\,€$ short. How much does the telescope cost?

Let the price be $x$. Half of the price, a third of the price and $40\,€$ together make the whole price:

$$\frac{x}{2}+\frac{x}{3}+40=x$$

This is a linear equation, except that it contains fractions. You already know how to solve linear equations: you bring the terms with $x$ to one side, the numbers to the other, and divide. With fractions, however, the calculation is long and it is easy to slip up. So we first **clear** the fractions: we multiply the equation by a suitable number so that only whole numbers remain. At the end we **check** the result in the original equation.

You get similar equations in all problems with parts of a whole: “a third of the journey”, “a quarter of the amount”, “half of the supplies”.

## Razlaga

**1. Equivalent equation.** Two equations that have exactly the same solutions are **equivalent**. If we multiply both sides of an equation by the same number other than $0$, we get an equivalent equation. The equation $\dfrac{x}{2}=4$ has the solution $8$. When we multiply both sides by $2$, we get $x=8$: the solution is the same.

*Hitro preverjanje:* does the equation $10x=30$ have the same solution as $x=3$? *(Yes: the first is the second multiplied by $10$.)*

**2. Lowest common multiple of the denominators.** We look for a number that is divisible by all the denominators. We take the smallest such number, the **lowest common multiple**. For the denominators $2$ and $3$ in the telescope equation this is $6$. For the denominators $2$, $3$ and $4$ it is $12$. A larger common multiple would also work, for example $24$, but we would get larger numbers.

*Hitro preverjanje:* what is the lowest common multiple of the denominators $4$ and $6$? *(It is $12$, not $24$: $12$ is also divisible by $4$ and by $6$.)*

**3. Every term.** We multiply **every term** on both sides by the chosen number, including the one without a fraction. The table shows what happens when we multiply by $12$:

| Term | Multiplied by $12$ | After cancelling |
|---|---|---|
| $\dfrac{x}{4}$ | $12\cdot\dfrac{x}{4}$ | $3x$ |
| $\dfrac{x+1}{3}$ | $12\cdot\dfrac{x+1}{3}$ | $4(x+1)$ |
| $5$ | $12\cdot 5$ | $60$ |

The fraction disappears because the denominator cancels with the chosen number. A term without a fraction only gets larger.

:::premisli
Matic multiplied the equation $\dfrac{x}{2}+3=5$ by $2$ and got $x+3=5$, so $x=2$. Is $2$ really a solution of the original equation? Before you look, substitute $2$ and find where Matic went wrong.
---
It is not. For $x=2$ the left-hand side is $\dfrac{2}{2}+3=4$, not $5$. Matic forgot to multiply the terms $3$ and $5$. The correct equation is $x+6=10$, so $x=4$; check: $\dfrac{4}{2}+3=5$.
:::

**4. A numerator with a sum or difference goes in brackets.** When the numerator is a sum or a difference (for example $\dfrac{x-2}{6}$), we write it in **brackets** when cancelling. From $12\cdot\dfrac{x-2}{6}$ we get $2(x-2)$, and then we expand the brackets: $2x-4$. The brackets are especially important when there is a minus in front of the fraction. Then the minus changes the sign of **every** term in the brackets: $-2(x-2)=-2x+4$.

*Hitro preverjanje:* what does $-6\cdot\dfrac{x+1}{3}$ become? *(It becomes $-2(x+1)=-2x-2$.)*

**5. Check.** We substitute the solution into the **original** equation, the one with fractions. We calculate the left-hand and right-hand sides separately. If they are equal, the solution is correct. For the telescope: we multiply by $6$ and get $3x+2x+240=6x$, so $5x+240=6x$ and $x=240$. Check: $\dfrac{240}{2}+\dfrac{240}{3}+40=120+80+40=240$. The telescope costs $240\,€$.

:::premisli
Why do we check the solution in the original equation with fractions and not in the equation we got after multiplying?
---
If we made a mistake while multiplying (for example, forgot a term or a sign), the new equation is wrong. Our solution satisfies it, but not the original one. Only a check in the original equation reveals the mistake.
:::

**The procedure in brief:**

1. Find the lowest common multiple of all the denominators.
2. Multiply **every term** on both sides by it.
3. Cancel; write numerators with a sum or difference in brackets.
4. Expand the brackets and watch the signs.
5. Solve the resulting linear equation: collect the terms with $x$, collect the numbers, divide.
6. Check in the original equation.

In the simulation below (Equations with fractions), first use the “try x” slider to find the value at which the scales balance. Then press “multiply both sides by the denominator” and notice that the balance stays at the same $x$, but the fractions are gone.

## Rešeni primeri

### Example 1 (easier)

Solve the equation $\dfrac{x}{3}+\dfrac{x}{2}=5$ and check the solution.

**Podatki:** the equation $\dfrac{x}{3}+\dfrac{x}{2}=5$; the denominators $3$ and $2$
**Iščemo:** the unknown $x$ and a check

:::formula
We multiply every term by the lowest common multiple of the denominators.
:::

**Rešitev:**

1. The lowest common multiple of $3$ and $2$ is $6$, because it is the smallest number divisible by both.
2. We multiply every term by $6$ to get an equivalent equation without fractions:
$$6\cdot\frac{x}{3}+6\cdot\frac{x}{2}=6\cdot 5$$
3. We cancel: $2x+3x=30$.
4. We collect the terms with $x$: $5x=30$.
5. We divide by $5$ so that $x$ is left on its own: $x=6$.
6. Check: the left-hand side is $\dfrac{6}{3}+\dfrac{6}{2}=2+3=5$, the right-hand side is $5$. The sides are equal.
7. Answer: the solution of the equation is $x=6$.

### Example 2

Solve the equation $\dfrac{x+1}{2}-\dfrac{2x-1}{3}=1$ and check the solution.

**Podatki:** the equation $\dfrac{x+1}{2}-\dfrac{2x-1}{3}=1$; the denominators $2$ and $3$; there is a minus in front of the second fraction
**Iščemo:** the unknown $x$ and a check

:::formula
Multiply every term by the lowest common multiple; write the numerators in brackets; a minus in front of brackets changes the sign of all the terms in the brackets.
:::

**Rešitev:**

1. The lowest common multiple of $2$ and $3$ is $6$.
2. We multiply every term by $6$, including the $1$ on the right:
$$6\cdot\frac{x+1}{2}-6\cdot\frac{2x-1}{3}=6\cdot 1$$
3. We cancel and write the numerators in brackets, because they are a sum and a difference respectively: $3(x+1)-2(2x-1)=6$.
4. We expand the brackets. In front of the second brackets there is $-2$, so the sign of both terms inside changes: $3x+3-4x+2=6$.
5. We collect: $-x+5=6$, so $-x=1$ and $x=-1$.
6. Check: the left-hand side is $\dfrac{-1+1}{2}-\dfrac{2\cdot(-1)-1}{3}=\dfrac{0}{2}-\dfrac{-3}{3}=0-(-1)=1$, the right-hand side is $1$. The sides are equal.
7. Answer: the solution of the equation is $x=-1$.

### Example 3 (harder): the journey of a space probe

In its first year a space probe covered a third of the journey to its destination, and in its second year two fifths of the journey. It still had $120$ million kilometres to go to its destination. How long is the whole journey?

**Podatki:** first year $\dfrac{1}{3}$ of the journey; second year $\dfrac{2}{5}$ of the journey; remainder $120$ million km
**Iščemo:** the length of the whole journey $x$ (in millions of km)

:::formula
The first part, the second part and the remainder together make the whole journey: $\dfrac{x}{3}+\dfrac{2x}{5}+120=x$
:::

**Rešitev:**

1. We write the equation, because the parts together make the whole: $\dfrac{x}{3}+\dfrac{2x}{5}+120=x$.
2. The lowest common multiple of $3$ and $5$ is $15$.
3. We multiply every term by $15$, including $120$ and the $x$ on the right: $5x+6x+1800=15x$.
4. We collect: $11x+1800=15x$.
5. We subtract $11x$ from both sides so that the terms with $x$ are on one side only: $1800=4x$.
6. We divide by $4$: $x=450$.
7. Check: $\dfrac{450}{3}=150$, $\dfrac{2\cdot 450}{5}=180$ and $150+180+120=450$. The parts really do add up to the whole journey.
8. Answer: the whole journey of the probe is $450$ million kilometres long.

### Example 4 – your turn

Solve the equation $\dfrac{3x-1}{4}-\dfrac{x-2}{6}=\dfrac{x}{2}+\dfrac{1}{3}$.

**Podatki:** the equation $\dfrac{3x-1}{4}-\dfrac{x-2}{6}=\dfrac{x}{2}+\dfrac{1}{3}$; the denominators $4$, $6$, $2$ and $3$
**Iščemo:** the unknown $x$ and a check

:::formula
We multiply every term by the lowest common multiple of the denominators; we write numerators with a difference in brackets.
:::

**Rešitev:**

1. The lowest common multiple of $4$, $6$, $2$ and $3$ is $12$.
2. We multiply every term by $12$ and cancel: $3(3x-1)-2(x-2)=6x+4$.
3. We expand the brackets; the minus in front of the second brackets changes both signs: $9x-3-2x+4=6x+4$.
4. We simplify the left-hand side: $7x+1=6x+4$.
5. Finish it yourself: bring the terms with $x$ to the left and the numbers to the right, then do the check.

:::premisli
What is $x$? Do the two sides match in the check?
---
$7x-6x=4-1$, so $x=3$. Check: the left-hand side is $\dfrac{3\cdot 3-1}{4}-\dfrac{3-2}{6}=2-\dfrac{1}{6}=\dfrac{11}{6}$, the right-hand side is $\dfrac{3}{2}+\dfrac{1}{3}=\dfrac{9}{6}+\dfrac{2}{6}=\dfrac{11}{6}$. The sides are equal.
:::

## Pogoste napake

- **Forgetting a term without a fraction.** A pupil thinks: “I multiply to get rid of the fractions, so I multiply only the fractions.” For $\dfrac{x}{2}+3=5$ this gives $x+3=5$. This is not an equivalent equation, because the left-hand and right-hand sides have not been multiplied as a whole. Correct: multiply $3$ and $5$ by $2$ too, so $x+6=10$.
- **A minus in front of a fraction.** From $-\dfrac{x-2}{6}$, when multiplying by $6$, a pupil writes $-x-2$. But the minus applies to the whole numerator, not only to $x$. Correct: $-(x-2)=-x+2$. So always write the numerator in brackets first.
- **Wrong cancelling.** From $12\cdot\dfrac{3x-1}{4}$ a pupil writes $3\cdot 3x-1=9x-1$. But the whole numerator has to be multiplied by $3$. Correct: $3(3x-1)=9x-3$.
- **Multiplying only one side.** A pupil multiplies the left-hand side by $6$ and leaves the right-hand side as it is. The scales are no longer balanced: you must multiply **both** sides by the same number.
- **Skipping the check.** A pupil thinks: “I knew the procedure, so the result must be right.” But a sign error only shows up when you substitute the solution into the original equation and the sides are not equal.

## Povzetek

- We clear the fractions by multiplying the equation by the lowest common multiple of the denominators.
- **Every term** on both sides must be multiplied.
- We write numerators with a sum or difference in brackets, then watch the signs.
- We get an ordinary linear equation, which we solve in the familiar way.
- We always check the solution in the original equation.

## Drugače: Na sliki

We draw the price of the telescope as a strip. We divide it into $6$ equal parts, because $6$ is the lowest common multiple of the denominators $2$ and $3$.

:::risba skica
opis: The strip represents the price of the telescope x and is divided into 6 equal parts. The first three parts are half of the price, the next two parts are a third of the price, the last part is 40 euros.
območje: 0; 0 .. 12; 4
enota: 24
pravokotnik: 0; 1 .. 6; 2,5 | modra ozadje
pravokotnik: 6; 1 .. 10; 2,5 | oranžna ozadje
pravokotnik: 10; 1 .. 12; 2,5 | zelena ozadje
črta: 2; 1 -> 2; 2,5 | siva črtkano
črta: 4; 1 -> 4; 2,5 | siva črtkano
črta: 8; 1 -> 8; 2,5 | siva črtkano
napis: 3; 1,75 | half | sredina
napis: 8; 1,75 | a third | sredina
napis: 11; 1,75 | 40 € | sredina
črta: 0; 3,1 -> 12; 3,1 | siva
napis: 6; 3,6 | price x | sredina
napis: 6; 0,4 | 6 equal parts | sredina
:::

Half is $3$ parts, a third is $2$ parts. Exactly $1$ part is left, and it is worth $40\,€$. The whole strip has $6$ parts, so the price is $6\cdot 40=240\,€$.

Multiplying the equation by $6$ does the same: instead of “halves” and “thirds” you count whole parts, $3x+2x+240=6x$. The scales in the simulation below show another side of it: when you make the contents of both pans the same number of times larger, the scales stay balanced.

## Drugače: Bolj natančno

Why does multiplying an equation not change its solutions? If $A=B$, then also $k\cdot A=k\cdot B$ for every number $k$. If $k\neq 0$, the converse holds as well: in $kA=kB$ we divide by $k$ and get $A=B$. So the original and the new equation have exactly the same solutions. The condition $k\neq 0$ is important: with $0$ we would get $0=0$, which is true for every $x$, and we would lose all the information.

Why must every term be multiplied? The left-hand side is one expression made up of several terms. Multiplying the expression $\dfrac{x}{3}+\dfrac{x}{2}$ by $6$ is multiplying a sum, so by the distributive law we multiply every term:

$$6\left(\frac{x}{3}+\frac{x}{2}\right)=6\cdot\frac{x}{3}+6\cdot\frac{x}{2}=2x+3x$$

Why the lowest common multiple? Every common multiple clears the fractions, because every denominator cancels with it. The lowest one gives the smallest numbers and so the fewest chances for an arithmetic error.

The check tests the whole procedure. If we made a mistake somewhere, substituting the solution into the original equation will give unequal sides.

## Preveri se

? Which line in the table is the equation $\dfrac{x}{2}+\dfrac{2}{3}=\dfrac{5}{6}$ correctly multiplied by $6$?

| Line | Equation |
|---|---|
| A | $3x+2=5$ |
| B | $3x+4=\dfrac{5}{6}$ |
| C | $3x+4=5$ |

- A
~ For the term $\dfrac{2}{3}$ you only divided $6$ by $3$ and forgot to multiply by the numerator $2$ as well: $6\cdot\dfrac{2}{3}=2\cdot 2=4$.
- B
~ The right-hand side was not multiplied. Every term on both sides must be multiplied by the same number.
+ C
> $6\cdot\dfrac{x}{2}=3x$, $6\cdot\dfrac{2}{3}=4$ and $6\cdot\dfrac{5}{6}=5$, so $3x+4=5$.

? Without calculating exactly, estimate: which number is the solution of the equation $\dfrac{x}{3}+\dfrac{x}{4}=7$?
- approximately $2$
~ A third and a quarter of $2$ would give only approximately $1$. For the sum $7$, $x$ must be much larger.
+ $12$
- approximately $50$
~ A third of $50$ is already more than $16$, which is more than $7$. This number is too large.
> A third and a quarter together are a little more than half of the number. Half of the number is a little less than $7$, so $x$ is a little less than $14$. Exactly: we multiply by $12$, $4x+3x=84$, $7x=84$, $x=12$; check $4+3=7$.

? In the equation $\dfrac{x}{2}+3=5$, why must we also multiply the numbers $3$ and $5$ by $2$?
- Because this makes the calculation easier.
~ It is not about easier calculation. If you do not multiply them, you get an equation with a different solution.
+ Because we must multiply both whole sides by the same number, otherwise the new equation does not have the same solution.
- We do not have to, because there is no fraction in these two terms.
~ A term without a fraction is still part of the side. We multiply the whole side, not only the fractions.
> We multiply every term by $2$: $x+6=10$, $x=4$. If you do not multiply $3$ and $5$, you get $x+3=5$ and the wrong $x=2$.

? Nika multiplied an equation by $6$ and got $3x-2(x-1)=12$. Which equation did she start with?
+ $\dfrac{x}{2}-\dfrac{x-1}{3}=2$
- $\dfrac{x}{2}-\dfrac{x-1}{3}=12$
~ You forgot that the right-hand side was also multiplied by $6$. This equation would give $72$ on the right.
- $\dfrac{x}{3}-\dfrac{x-1}{2}=2$
~ The denominators are swapped: $6\cdot\dfrac{x}{3}=2x$, not $3x$.
> $6\cdot\dfrac{x}{2}=3x$, $6\cdot\dfrac{x-1}{3}=2(x-1)$ and $6\cdot 2=12$.

? On a space station, half of the water supply is used for drinking and food, a third for washing, and the remaining $30$ litres are a reserve. How many litres of water are in the supply?
- $30$ litres
~ When multiplying by $6$ you forgot to multiply the term $30$: from $3x+2x+30=6x$ you get the wrong $x=30$.
- $36$ litres
~ You took $30$ as the five sixths that were used. But these $30$ litres are the remaining sixth.
+ $180$ litres
> $\dfrac{x}{2}+\dfrac{x}{3}+30=x$; we multiply by $6$: $3x+2x+180=6x$, so $x=180$. Check: $90+60+30=180$.

:::simboli
x | unknown | |
:::
