---
izvirnik: 607dd163ea33
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First story: on holiday you ride a tourist bus. Getting on costs $2\,€$, and each kilometre travelled another $0.50\,€$. You have $8\,€$ in your pocket. How far can you go?

Second story: a family is setting off on a car journey. There are $45$ litres of fuel in the tank, and the car uses $0.06$ litres per kilometre. Dad wants at least $9$ litres to remain in the tank as a reserve. How long a journey can they plan on the map?

The stories look different, but they hide the same idea. In both we are not looking for one single distance but for **all distances up to some limit**. With the bus you can go $5\,\text{km}$ or $10\,\text{km}$; both are fine. We write such a condition as an **inequality**. We solve it almost like an equation. Almost: one rule is new, and it is exactly there that most mistakes happen.

## Razlaga

**1. What an inequality is.** An inequality is a statement in which two expressions are connected by one of the signs:

- $<$ (less than), $>$ (greater than),
- $\le$ (less than or equal to), $\ge$ (greater than or equal to).

The signs $<$ and $>$ are **strict**, the signs $\le$ and $\ge$ are **non-strict**. For the bus: the price of the ride must be less than or equal to $8\,€$. If $x$ stands for the number of kilometres, this is the **linear inequality** $2+0.5x \le 8$.

**2. Solution of an inequality.** A solution is any number that gives a correct (true) statement when substituted into the inequality. The inequality $x<4$ has the solutions $3$; $0$; $-5$; $3.9$ and infinitely many others. The number $4$ is not a solution, because $4<4$ is not true.

**3. The temptation: “I solve an inequality exactly like an equation.”** For the bus this works. We subtract $2$ from both sides and get $0.5x \le 6$. We divide both sides by $0.5$ and get $x \le 12$. Check: at $x=10$ the price is $2+5=7$, which does not exceed $8$. At $x=14$ the price is $2+7=9$, which is too much. You can go at most $12\,\text{km}$.

The solutions really do not change if we **add or subtract** the same number on both sides, or if we **multiply or divide both sides by the same positive number**.

**4. Where the temptation fails.** Solve the inequality $-2x<6$ in the same way. We divide by $-2$ as with an equation and get $x<-3$. We check with the number $-4$, which is supposed to be a solution: $-2\cdot(-4)=8$, but $8<6$ is not true.

:::premisli
Is $x=0$ a solution of the inequality $-2x<6$? What does this tell you about the answer $x<-3$?
---
It is: $-2\cdot 0=0$ and $0<6$ is true. But the number $0$ is not less than $-3$, so the answer $x<-3$ cannot be correct. The solutions lie on exactly the other side of the number $-3$.
:::

Correction: the right solution is $x>-3$. The rule says: **if we multiply or divide both sides by a negative number, the inequality sign is reversed.** The sign $<$ becomes $>$, $\le$ becomes $\ge$, and vice versa.

Why? Take the true inequality $2<5$ and multiply both sides by $-1$. You get $-2$ and $-5$. Multiplying by $-1$ reflects every number across $0$ on the number line, so left and right are swapped: $-5$ is now to the left of $-2$, so $-2>-5$. The order has been reversed, so the sign must be reversed too.

**5. Showing the solution on a number line.** We draw the solution $x>-3$ like this:

:::risba premica
opis: Number line from −6 to 4. At −3 there is an open circle, and the part of the line to the right of −3 is shaded: these are the solutions of the inequality x > −3. The shaded part continues to the right without end.
od: -6
do: 4
interval: -3 .. 4 | x > −3 | modra
točka: -3 | −3 | prazna
:::

- For a **strict** inequality ($<$, $>$) there is an **open circle** at the boundary: the boundary is not a solution.
- For a **non-strict** inequality ($\le$, $\ge$) there is a **closed circle** at the boundary: the boundary is a solution.
- We shade the part of the line where the solutions are: for $x>a$ to the right of $a$, for $x<a$ to the left of $a$.

:::premisli
The bus inequality has the solution $x \le 12$. What kind of circle do you draw at $12$? For the bus, do you really shade the whole line to the left of $12$?
---
A closed circle, because the sign is non-strict: at $12\,\text{km}$ you pay exactly $8\,€$, which is still fine. You shade to the left of $12$, because the solutions are smaller distances. In reality a distance cannot be negative, so for the bus we shade only from $0$ to $12$.
:::

**6. The solving procedure.**

1. Remove the brackets and fractions (fractions in the same way as in equations: with the lowest common multiple of the denominators, which is positive, so the sign is not reversed).
2. Collect the terms with the unknown on one side and the others on the other side.
3. Divide by the number in front of $x$. If it is negative, reverse the sign.
4. Write the solution as an inequality and draw it on the number line.
5. Check with one number from the solution and one outside it.

In secondary school you will also write the solution as an interval, for example $x>-3$ as $(-3, \infty)$.

In the simulation below (Linear inequalities) set $a=-2$ (the number in front of $x$ in the expression $ax+b$). With the “test x” slider test numbers to the left and right of the boundary and see on which side the solutions are.

## Rešeni primeri

### Example 1 (easier)

Solve the inequality $x+5>9$ and draw the solution on a number line.

**Podatki:** the inequality $x+5>9$
**Iščemo:** all solutions $x$ and their representation on the number line

:::formula
If we subtract the same number on both sides, the sign does not change.
:::

**Rešitev:**

1. We subtract $5$ on both sides so that $x$ is left on its own: $x+5-5>9-5$.
2. We get $x>4$.
3. On the number line: an open circle at $4$, because the sign is strict; shaded to the right, because the solutions are greater than $4$.
4. Check: at $x=5$ we have $5+5=10>9$, true. At $x=4$ we get $9>9$, which is not true, so the circle is open.
5. Answer: the solutions are all numbers greater than $4$.

### Example 2

Solve the inequality $3x-7 \le 8$ and draw the solution on a number line.

**Podatki:** the inequality $3x-7 \le 8$
**Iščemo:** all solutions $x$ and their representation on the number line

:::formula
Adding and dividing by a positive number do not change the sign.
:::

**Rešitev:**

1. We add $7$ to get rid of the $-7$ next to the term with $x$: $3x \le 15$.
2. We divide by $3$. Because $3$ is positive, the sign is not reversed: $x \le 5$.
3. On the number line: a closed circle at $5$, because the sign is non-strict; shaded to the left.
4. Check: at $x=5$ we have $3\cdot 5-7=8 \le 8$, true. At $x=0$ we have $-7 \le 8$, true. At $x=6$ we have $11 \le 8$, not true.
5. Answer: the solutions are all numbers less than or equal to $5$.

### Example 3 (harder): fuel for a trip

Let us solve the second story from the beginning. There are $45$ litres of fuel in the tank, and the car uses $0.06$ litres per kilometre. At the end of the journey at least $9$ litres must remain. How many kilometres long can the journey be?

**Podatki:** initial fuel $45\,\text{L}$; consumption $0.06\,\text{L}$ per km; at least $9\,\text{L}$ must remain
**Iščemo:** all journey lengths $x$ (in km) for which enough fuel remains

:::formula
The remaining fuel is $45-0.06x$ litres and must be at least $9$: $45-0.06x \ge 9$
:::

**Rešitev:**

1. We write an inequality, because the remainder must be “at least” $9$, that is $\ge 9$: $45-0.06x \ge 9$.
2. We subtract $45$ on both sides: $-0.06x \ge -36$.
3. We divide by $-0.06$. The number is negative, so the sign is reversed: $x \le 600$.
4. On the number line: a closed circle at $600$, shaded to the left. The journey cannot be negative, so $0 \le x \le 600$.
5. Check: at $x=600$ there remain $45-36=9$ litres, exactly enough. At $x=700$ only $3$ litres remain, too little.
6. Answer: the journey can be at most $600\,\text{km}$ long.

If you forgot to reverse the sign, you would get $x \ge 600$. That would mean that a short journey is forbidden and a long one allowed, which is obviously nonsense.

### Example 4: your turn

Solve the inequality $5-2x<3x+15$ and draw the solution on a number line.

**Podatki:** the inequality $5-2x<3x+15$
**Iščemo:** all solutions $x$ and their representation on the number line

:::formula
When dividing by a negative number, reverse the sign.
:::

**Rešitev:**

1. We collect the terms with $x$ on the left, so we subtract $3x$ on both sides: $5-5x<15$.
2. We subtract $5$ on both sides: $-5x<10$.
3. Finish it yourself: divide by the number in front of $x$, decide about the sign and draw the solution on the number line.

:::premisli
What is the solution and how do you draw it?
---
We divide by $-5$, which is negative, so we reverse the sign: $x>-2$. On the number line there is an open circle at $-2$ (the sign is strict), shaded to the right. Check: at $x=0$ we have $5<15$, true; at $x=-3$ the left is $11$, the right $6$, and $11<6$ is not true.
:::

## Pogoste napake

- **Forgetting to reverse the sign.** A pupil thinks: “An inequality is like an equation.” From $-3x>12$ they write $x>-4$. A check with $x=0$ reveals the mistake: $0>12$ is not true, but $0$ is greater than $-4$. Correct: we divide by $-3$ and reverse the sign, $x<-4$.
- **Reversing the sign because of the wrong minus.** For $2x>-6$ a pupil reverses the sign because they see a negative number on the right, and gets $x<-3$. The sign is reversed only when multiplying or dividing by a negative number. Here we divide by the positive $2$, so $x>-3$. When adding and subtracting, the sign is never reversed.
- **The wrong circle.** For $x \le 5$ a pupil draws an open circle “because it is the boundary”. But the number $5$ is a solution, since $5 \le 5$ is true. For $<$ and $>$ the circle is open, for $\le$ and $\ge$ it is closed.
- **Shading in the wrong direction.** For $-2<x$ a pupil shades to the left, because the sign $<$ “points left”. The solutions are numbers greater than $-2$, so to the right. Check with one number, for example $0$.
- **Swapping the sides without reversing.** A pupil writes $-2<x$ as $x<-2$. Swapping the sides also means swapping the direction of the sign: $-2<x$ is the same as $x>-2$.

## Povzetek

- An inequality usually has infinitely many solutions.
- Adding, subtracting, and multiplying or dividing by a positive number do not change the sign.
- Multiplying or dividing by a **negative** number **reverses** the sign.
- Strict signs ($<$, $>$): an open circle on the number line. Non-strict signs ($\le$, $\ge$): a closed circle.
- We write the solution as an inequality and shade it on the number line.
- We check the solution with one number from the solution and one outside it.

## Drugače: Kot zgodba

Maja rents an electric bike for a trip. The battery is full ($100\,\%$), and every kilometre uses $4\,\%$. Maja wants at least $20\,\%$ to be left, just in case. She writes:

$$100-4x \ge 20$$

She subtracts $100$ and gets $-4x \ge -80$. She divides by $-4$ and in a hurry writes $x \ge 20$. Her brother looks over her shoulder: “So you can ride $1000$ kilometres, but not $5$?” Maja tests $x=5$: $100-20=80\,\%$ is left, which is more than $20\,\%$. So five kilometres is a solution, but her result says it is not. She remembers: she divided by a negative number, so the sign is reversed. The correct answer is $x \le 20$.

At the end she also remembers that she has to come back. The way there and back is twice as long, so the hut can be at most $10\,\text{km}$ away. On a map with a scale of $1 : 100\,000$, $1\,\text{cm}$ equals $1\,\text{km}$, so with a ruler she looks for huts at most $10\,\text{cm}$ from the rental shop (as the crow flies; the road is usually longer).

## Drugače: Korak za korakom s številkami

Solve $-4x+6 \ge 18$.

| Step | Working | What we did |
|---|---|---|
| 1 | $-4x+6 \ge 18$ | the initial inequality |
| 2 | $-4x \ge 12$ | we subtract $6$, the sign stays |
| 3 | $x \le -3$ | we divide by $-4$, the sign is reversed |
| 4 | closed circle at $-3$ | the sign is non-strict, we shade to the left |

:::risba premica
opis: Number line from −7 to 2. At −3 there is a closed circle, and the part of the line to the left of −3 is shaded: these are the solutions of the inequality x ≤ −3. The shaded part continues to the left without end.
od: -7
do: 2
interval: -7 .. -3 | x ≤ −3 | modra
točka: -3 | −3 | polno
:::

A check with three numbers:

| $x$ | $-4x+6$ | $\ge 18$? |
|---|---|---|
| $-5$ | $26$ | yes |
| $-3$ | $18$ | yes |
| $0$ | $6$ | no |

The numbers $-5$ and $-3$ are in the solution $x \le -3$, and the number $0$ is not. Everything matches.

## Drugače: Bolj natančno

Why is the sign reversed when multiplying by a negative number? The inequality $a<b$ means that the difference $b-a$ is positive. Let $c<0$. Then

$$bc-ac=(b-a)\cdot c$$

The product of the positive number $b-a$ and the negative number $c$ is negative, so $bc-ac<0$ and $bc<ac$. So from $a<b$ it follows that $ac>bc$: the sign has been reversed.

Adding is different: $(b+c)-(a+c)=b-a>0$, so $a+c<b+c$ still holds, regardless of whether $c$ is positive or negative.

## Preveri se

? When planning a hike on a map, the route $d$ (in km) may be **at most** $12\,\text{km}$ long. Which notation says this?
- $d<12$
~ “At most $12$” means that exactly $12\,\text{km}$ is allowed too. The strict sign $<$ would exclude $12$.
+ $d \le 12$
- $d \ge 12$
~ $d \ge 12$ means “at least $12$”, that is $12$ or more. But we want $12$ or less.
> “At most $12$” means “less than or equal to $12$”: $d \le 12$. On the number line there is a closed circle at $12$.

? Which sequence of steps correctly solves $4-2x \ge 10$?
+ Subtract $4$ → $-2x \ge 6$ → divide by $-2$ and reverse the sign → $x \le -3$
- Subtract $4$ → $-2x \ge 6$ → divide by $-2$ → $x \ge -3$
~ When dividing by the negative number $-2$ the sign must be reversed. A check with $x=0$: $4 \ge 10$ is not true, but $0$ is greater than $-3$.
- Add $2x$ → $4 \ge 10+2x$ → subtract $10$ → $-6 \ge 2x$ → divide by $2$ and reverse the sign → $x \ge -3$
~ We divide by the positive $2$, so we do not reverse the sign. From $-6 \ge 2x$ it follows that $-3 \ge x$, so $x \le -3$.
> We subtract $4$: $-2x \ge 6$. We divide by the negative $-2$ and reverse the sign: $x \le -3$. A check with $x=-3$: $4+6=10 \ge 10$, true.

? What happens if we divide both sides of the inequality $3x>-12$ by $3$?
+ The sign stays, the solution is $x>-4$.
- The sign is reversed because $-12$ is negative, the solution is $x<-4$.
~ What matters is the number we divide by, not what numbers are in the inequality. We divide by the positive $3$.
- The sign is reversed, because dividing always reverses the sign.
~ The sign is reversed only when multiplying or dividing by a negative number.
> We divide by the positive number $3$, so the sign stays: $x>-4$. A check with $x=0$: $0>-12$, true.

? How do you draw the solution of the inequality $-3x<12$ on a number line?
- an open circle at $-4$, shaded to the left
~ This is the picture for $x<-4$: the sign was not reversed when dividing by $-3$.
- a closed circle at $-4$, shaded to the right
~ The sign is strict, so $-4$ is not a solution and the circle is open. Check: $-3\cdot(-4)=12$, $12<12$ is not true.
+ an open circle at $-4$, shaded to the right
- an open circle at $4$, shaded to the right
~ The minus sign was lost when dividing: $\dfrac{12}{-3}=-4$, not $4$.
> We divide by $-3$ and reverse the sign: $x>-4$. The sign is strict, so the circle is open and the solutions are to the right of $-4$.

? It is $40\,\text{km}$ to the hut. A cyclist rides at a speed of $16\,\text{km/h}$, so after $t$ hours there are $40-16t$ kilometres left. How long must they ride so that at most $8\,\text{km}$ is left?
- $t \le 2$
~ The sign was not reversed when dividing by $-16$. After one hour there is still $24\,\text{km}$ left, which is more than $8$.
- $t \ge 3$
~ The number $8$ was moved to the left-hand side without changing its sign: $40+8 \le 16t$, so $16t \ge 48$. Correct is $40-8 \le 16t$, so $16t \ge 32$.
+ $t \ge 2$
> $40-16t \le 8$; we subtract $40$: $-16t \le -32$; we divide by $-16$ and reverse the sign: $t \ge 2$. After $2$ hours exactly $8\,\text{km}$ is left.

:::simboli
x | unknown | |
a, b | numbers for which $a < b$ | | | elsewhere: $a$ is the boundary of the solution ($x > a$) or the number in front of $x$ in the expression $ax + b$
c | the number we multiply by | | | $c < 0$ reverses the inequality sign
:::
