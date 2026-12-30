---
izvirnik: 5975518dbe8d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The music teacher writes a puzzle on the board: “I divided a piece of music into $4$ equally long verses. Each one has $8$ bars. How many bars does the whole piece have?” Then she adds: “When you write the puzzle down there will be a division, but you get to the answer by multiplying. And the answer will be greater than all the numbers you can see.”

It sounds wrong. How can division lead to a greater number? Let us write the puzzle down: we divide an unknown number of bars into $4$ parts and get $8$. If $x$ stands for the number of bars, this is $x : 4 = 8$. The answer is $32$ bars, because $32 : 4 = 8$. The teacher was right.

We call this kind of notation an equation. It helps you find an unknown number when you know the result of a calculation: how many songs are on a playlist, how many bars a song has, how much one string costs.

## Razlaga

Let us start with an idea that occurs to almost everyone. In $x + 5 = 12$ you see a plus, so you add: $5 + 12 = 17$. Is $x = 17$?

Check. Put $17$ in place of $x$: $17 + 5 = 22$. That is not $12$. So the idea “do what it says” is wrong. What goes wrong?

An **equation** is a statement in which two expressions are connected by the sign $=$, and one of them contains an **unknown**, a letter that stands for an unknown number (usually $x$). The sign $=$ means that both sides have the same value. An equation is like a balance in equilibrium:

```
   [ x ] + 5 balls     |   12 balls
  ────────────────────┴────────────────────
              balanced
```

The **solution of an equation** is the number you put in place of the unknown so that both sides give the same value. The plus in an equation does not tell you what to do. It tells you what happened to the unknown number: someone added $5$ to it and got $12$.

**Reasoning.** To find the unknown number, you go backwards. If someone added $5$ and got $12$, take $5$ away: $x = 12 - 5 = 7$. On the balance you take $5$ balls away from both sides and it stays balanced. This is how you use the **inverse operation**: addition and subtraction are inverse operations, and so are multiplication and division.

| in the equation | inverse | example |
|---|---|---|
| $+$ | $-$ | $x + 5 = 12$, $x = 12 - 5 = 7$ |
| $-$ | $+$ | $x - 4 = 9$, $x = 9 + 4 = 13$ |
| $\cdot$ | $:$ | $3 \cdot x = 18$, $x = 18 : 3 = 6$ |
| $:$ | $\cdot$ | $x : 4 = 8$, $x = 8 \cdot 4 = 32$ |

The last row explains the puzzle from the introduction.

:::premisli
For $x - 4 = 9$, predict before you calculate: will the solution be greater or less than $9$? Why?
---
Greater. We took $4$ away from the unknown number and $9$ was left, so there was more before: $x = 9 + 4 = 13$.
:::

**Check.** Put every solution into the original equation and work out both sides. For $x = 7$: left side $7 + 5 = 12$, right side $12$. They are equal, so the solution is correct. It was the check that revealed that $17$ is not the solution.

**Trial.** Sometimes the reasoning is not obvious, for example with $3 \cdot x + 2 = 20$. Then you put in numbers and see when the two sides agree:

| $x$ | $3 \cdot x + 2$ | equal to $20$? |
|---|---|---|
| $4$ | $14$ | too small |
| $5$ | $17$ | too small |
| $6$ | $20$ | yes |

The solution is $x = 6$. Smart trial is not blind guessing. Each attempt tells you which direction to go next.

:::premisli
For $3 \cdot x + 2 = 20$ you tried $x = 4$ and got $14$. Should you try a greater or a smaller number next? Why?
---
A greater one. The left side ($14$) is too small, and it grows with a greater $x$, because $3 \cdot x$ becomes greater.
:::

In the simulation below (“Equation as a balance”), the equation on the balance is $2 \cdot x + 3 = 11$ (written there as $2x + 3 = 11$). Use the slider “try x =” to find the $x$ at which the scales are balanced. Then take $1$ at a time away from both sides and see that the scales stay balanced. Think about what would happen if you took it away from one side only.

## Rešeni primeri

### Example 1: a playlist

Maja had some songs on her party playlist. She added $5$ more and now she has $17$. How many songs did she have at the start?

**Podatki:** she added $5$ songs, there are $17$ altogether; equation $x + 5 = 17$
**Iščemo:** the number of songs at the start $x$

:::formula
unknown addend = sum $-$ known addend
:::

**Rešitev:**

1. $5$ was added to the unknown number, so we go backwards by subtracting: $x = 17 - 5 = 12$.
2. Check: $12 + 5 = 17$, correct.
3. Answer: Maja had $12$ songs at the start.

### Example 2: bars and beats

In a piece of music, every bar has $4$ beats. Over the whole piece the drummer played on $96$ beats, once on each. How many bars does the piece have?

**Podatki:** $4$ beats in a bar, $96$ beats altogether; equation $4 \cdot x = 96$
**Iščemo:** the number of bars $x$

:::formula
unknown factor = product $:$ known factor
:::

**Rešitev:**

1. The number of bars was multiplied by $4$, so we go backwards by dividing: $x = 96 : 4 = 24$.
2. Check: $4 \cdot 24 = 96$, correct.
3. Answer: the piece has $24$ bars.

### Example 3: concert tickets

You buy $2$ identical concert tickets and pay another $3\,\text{€}$ for the booking. You pay $27\,\text{€}$ altogether. How much does one ticket cost?

**Podatki:** $2$ tickets at $x$ euros each, booking $3\,\text{€}$, total $27\,\text{€}$; equation $2 \cdot x + 3 = 27$
**Iščemo:** the price of one ticket $x$

:::formula
trial: keep putting in $x$ until $2 \cdot x + 3 = 27$; or reasoning backwards: first $-3$, then $:2$
:::

**Rešitev:**

1. Let us try the round number $10$: $2 \cdot 10 + 3 = 23$. Too small, so we go greater.
2. $x = 11$: $2 \cdot 11 + 3 = 25$. Still too small.
3. $x = 12$: $2 \cdot 12 + 3 = 27$. Correct.
4. Reasoning backwards confirms it: without the booking, it is $27 - 3 = 24\,\text{€}$ for two tickets, and $24 : 2 = 12\,\text{€}$ for one.
5. Answer: one ticket costs $12\,\text{€}$.

### Example 4: now you

A set of $6$ identical guitar strings costs $10.80\,\text{€}$. How much does one string cost?

**Podatki:** $6$ strings, total $10.80\,\text{€}$; equation $6 \cdot x = 10.8$
**Iščemo:** the price of one string $x$

:::formula
unknown factor = product $:$ known factor
:::

**Rešitev:**

1. The equation contains multiplication by $6$, and the inverse operation is division by $6$.
2. Work it out yourself and do the check:

:::premisli
Predict first: does one string cost more or less than $2\,\text{€}$? Why? Then work out $x$.
---
Less, because $6$ strings at $2\,\text{€}$ each would cost $12\,\text{€}$, which is more than $10.80\,\text{€}$. Exactly: $x = 10.8 : 6 = 1.8$, so one string costs $1.80\,\text{€}$. Check: $6 \cdot 1.8 = 10.8$.
:::

## Pogoste napake

- **“I do what it says.”** For $x + 5 = 12$ a pupil adds and gets $17$. The plus tells you what happened to $x$, not what you have to do. Go backwards with the inverse operation: $12 - 5 = 7$.
- **Subtracting when there is a minus.** For $x - 4 = 9$ a pupil works out $9 - 4 = 5$. But we took $4$ away from $x$ and $9$ was left, so $x$ was greater: $9 + 4 = 13$.
- **Dividing when there is a division.** For $x : 4 = 8$ a pupil works out $8 : 4 = 2$. The check $2 : 4$ is not $8$. Correct: $x = 8 \cdot 4 = 32$.
- **Stopping halfway.** For $5 \cdot x + 8 = 43$ a pupil subtracts $8$ and writes $x = 35$. That is only $5 \cdot x$. You still have to divide by $5$: $x = 7$.
- **The solution is the number on the right.** “For $x + 5 = 17$ the solution is $17$.” The solution is the number you put in for $x$. Always do a check.

## Povzetek

- An equation has the sign $=$ and an unknown; both sides have the same value, like balanced scales.
- The solution is the number you put in for the unknown so that the equality holds.
- Reasoning: you go backwards with the inverse operation. Plus and minus are inverse, and so are times and divide.
- For $x - a = b$ we have $x = b + a$, and for $x : a = b$ we have $x = b \cdot a$. If the numbers are greater than $0$, the solution here is greater than $b$ (for division only if $a$ is greater than $1$).
- Trial: you put in numbers, and each attempt tells you whether to go greater or smaller next.
- With two operations ($2 \cdot x + 3 = 27$) we go backwards in reverse order: first $-3$, then $:2$.
- Always check the solution in the original equation.

## Drugače: Kot zgodba

Tim the drummer thought of a secret number. He subtracted $5$ from it. He divided what was left into $3$ equal parts. One part was $4$. What number did he think of?

Play the story backwards, like a recording running in reverse. You undo the last action first.

- At the end he divided by $3$ and got $4$. So before the division there was $4 \cdot 3 = 12$.
- Before that he subtracted $5$. Before he subtracted, there was $12 + 5 = 17$.

Tim thought of $17$. Check going forwards: $17 - 5 = 12$, $12 : 3 = 4$. The story fits.

Every equation is a short story like this. The unknown is the secret number, the operations are the actions, and the right side is the end of the story.

## Drugače: Korak za korakom s številkami

A recipe for reasoning, example $x - 6 = 10$:

| step | what you do | result |
|---|---|---|
| 1 | which operation is next to $x$? | minus $6$ |
| 2 | the inverse operation | plus $6$ |
| 3 | use it on the right side | $10 + 6 = 16$ |
| 4 | check | $16 - 6 = 10$, correct |

A recipe for trial, example $3 \cdot x = 21$, options $5$, $6$, $7$, $8$:

| $x$ | $3 \cdot x$ | equal to $21$? |
|---|---|---|
| $5$ | $15$ | too small |
| $6$ | $18$ | too small |
| $7$ | $21$ | yes |

The solution is $x = 7$. There is no need to try the number $8$: it would give $24$, which is already too much.

## Preveri se

? After adding $5$ songs, Maja has $17$ songs on her playlist: $x + 5 = 17$. What is the solution of this equation?
- The number $17$, because it is on the right side.
~ $17$ is the value of the right side. The solution is the number you put in for $x$.
- The letter $x$.
~ $x$ is the unknown, a label for the number we are looking for. The solution is the number that $x$ represents.
+ The number $12$, because $12 + 5 = 17$.
- The number $22$, because $17 + 5 = 22$.
~ You added because there is a plus in the equation. The check $22 + 5 = 27$ shows that this is not the solution.
> The solution is the number for which both sides give the same value: $12 + 5 = 17$.

? Order the equations by the size of their solution, from smallest to largest: A: $x + 6 = 10$, B: $x - 6 = 10$, C: $x : 2 = 10$, D: $5 \cdot x = 10$.
+ D, A, B, C
- B, C, A, D
~ You get this if you do what it says ($10 - 6$, $10 : 2$, $10 + 6$, $10 \cdot 5$). You have to use the inverse operations.
- C, B, A, D
~ This is the order from largest to smallest. The solutions are D $2$, A $4$, B $16$, C $20$.
- A, D, B, C
~ For D the solution is $10 : 5 = 2$, which is less than $4$ for A.
> Solutions: D $x = 10 : 5 = 2$, A $x = 10 - 6 = 4$, B $x = 10 + 6 = 16$, C $x = 10 \cdot 2 = 20$.

? What happens to the solution of the equation $x + 3 = 10$ if we increase the right side to $12$?
- The solution decreases by $2$.
~ A greater sum with the same addend $3$ means a greater $x$, not a smaller one.
- The solution stays the same.
~ The solution depends on the right side: $10 - 3 = 7$, but $12 - 3 = 9$.
+ The solution increases by $2$.
> Before $x = 10 - 3 = 7$, now $x = 12 - 3 = 9$. The solution increases by as much as the right side.

? We divide a melody into $3$ equal phrases, each with $7$ bars: $x : 3 = 7$. How many bars does the melody have?
- $4$
~ That is $7 - 3$. The equation contains division, and its inverse operation is multiplication.
- $10$
~ That is $7 + 3$. The inverse operation of division is multiplication, not addition.
+ $21$
- approximately $2.3$
~ That is $7 : 3$. You did what it says; the check $2.3 : 3$ is not $7$.
> $x = 7 \cdot 3 = 21$. Check: $21 : 3 = 7$.

? A music school charges a $8\,\text{€}$ enrolment fee and $x$ euros for each lesson. For $5$ lessons with the enrolment fee you pay $43\,\text{€}$: $5 \cdot x + 8 = 43$. How much does one lesson cost?
- $35\,\text{€}$
~ That is only the price of five lessons ($43 - 8$). You still have to divide by $5$.
- $10.20\,\text{€}$
~ You added the enrolment fee ($43 + 8 = 51$). The enrolment fee was added, so subtract it.
+ $7\,\text{€}$
- $8.60\,\text{€}$
~ That is $43 : 5$, as if there were no enrolment fee. First subtract $8$, then divide by $5$.
> $5 \cdot x = 43 - 8 = 35$, $x = 35 : 5 = 7$. Check: $5 \cdot 7 + 8 = 43$.

:::simboli
x | unknown | | | the number we are looking for
:::
