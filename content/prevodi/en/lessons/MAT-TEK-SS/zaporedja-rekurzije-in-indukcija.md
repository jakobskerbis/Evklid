---
izvirnik: ccf71c680aaf
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Every morning a patient takes a tablet with $100\,\mathrm{mg}$ of a medicine. By the next morning the liver and kidneys remove half of what is in the body. Does the medicine build up without end?

A second story: every day we pour $100\,\mathrm{L}$ of water into a tank for watering, and during the day half of the water in it evaporates or is used up. Does the tank ever overflow?

The body and the tank have nothing in common, but the calculation is the same both times: *tomorrow's amount is half of today's plus $100$.* A rule that calculates each term of a sequence from the previous ones is called a **recursion**. In competitions you meet recursions in counting, divisibility and inequalities. Two questions are open: how to get a formula for the $n$-th term from a recursion, and how to prove by **induction** that the formula really holds for all natural numbers.

## Razlaga

**Picture 1: the medicine levels off.** Let $a_n$ be the amount of medicine in milligrams just after the $n$-th tablet. The first tablet gives $a_1 = 100$, and then each time we halve and add $100$:

| $n$ | $a_n$ [mg] | missing to $200\,\mathrm{mg}$ |
|---|---|---|
| 1 | 100 | 100 |
| 2 | 150 | 50 |
| 3 | 175 | 25 |
| 4 | 187,5 | 12,5 |
| 5 | 193,75 | 6,25 |

The right-hand column tells us everything: the distance to $200$ halves every day. On a number line these are jumps that get shorter and shorter:

:::risba premica
opis: A number line from 0 to 200. The points 100, 150, 175 and 187.5 are the first four amounts of the medicine. The jumps between them are 50, 25 and 12.5 long. The limit L is marked at 200.
od: 0
do: 200
korak: 25
oznake: 2
točka: 100 | a₁ | modra
točka: 150 | a₂ | modra
točka: 175 | a₃ | modra
točka: 187,5 | a₄ | modra
točka: 200 | L | prazna
skok: 100 -> 150 | +50
skok: 150 -> 175 | +25
skok: 175 -> 187,5 | +12,5
:::

So the medicine does not build up without end but levels off at $200\,\mathrm{mg}$. The number at which the sequence would no longer change is called the **equilibrium** (fixed point): $\frac{200}{2} + 100 = 200$.

:::premisli
What happens if the patient starts with a loading dose and $a_1 = 300\,\mathrm{mg}$? Predict the first three terms.
---
The sequence falls towards the same equilibrium: $300$, $250$, $225$. The distance to $200$ is $100$, $50$, $25$ and still keeps halving; the start changes only the path, not the destination.
:::

Only now the symbols. A recursion of the form $a_{n+1} = q\,a_n + d$ is a **first-order linear recursion**. The equilibrium $L$ solves the equation $L = qL + d$, so $L = \frac{d}{1 - q}$ (when $q \ne 1$). The distance to the equilibrium is multiplied by $q$ each time:

$$a_n - L = q^{\,n-1}(a_1 - L)$$

For the medicine: $a_n = 200 - 100 \cdot \left(\frac{1}{2}\right)^{n-1}$.

The same trick solves the Towers of Hanoi, where we move a tower of discs to another rod, one disc at a time and never a larger one onto a smaller one. For $n$ discs we need $h_n = 2h_{n-1} + 1$ moves. The equilibrium is $-1$, so $h_n + 1$ doubles each time and $h_n = 2^n - 1$. In the simulation below (Towers of Hanoi: recursion) move a tower with $4$ discs and notice: first you transfer the top $3$ ($7$ moves), then the largest one ($1$ move), then the $3$ again ($7$ moves), altogether $15$.

**Picture 2: cells divide.** In a cell culture every cell that is at least two days old produces two new ones every day. Let $a_n$ be the number of cells on day $n$, $a_0 = a_1 = 1$. Today we have all of yesterday's cells and two new ones for each cell that existed the day before yesterday: $a_{n+2} = a_{n+1} + 2a_n$. A table with the ratio of consecutive terms:

| $n$ | $a_n$ | $a_n : a_{n-1}$ |
|---|---|---|
| 2 | 3 | 3 |
| 3 | 5 | 1,667 |
| 4 | 11 | 2,2 |
| 5 | 21 | 1,909 |
| 6 | 43 | 2,048 |
| 7 | 85 | 1,977 |

The ratio jumps around $2$: once above, once below. The growth is almost geometric with the ratio $2$, with a small correction that changes sign.

This leads us to try the form $a_n = r^n$. We substitute it into the recursion and divide by $r^n$: we get $r^2 = r + 2$, so $r = 2$ or $r = -1$. The term with $(-1)^n$ is exactly the correction that changes sign. Because the recursion only adds multiples of terms, a sum of multiples of the two powers solves it too:

$$a_n = A \cdot 2^n + B \cdot (-1)^n$$

From $a_0 = 1$ we get $A + B = 1$, and from $a_1 = 1$ we get $2A - B = 1$. So $A = \frac{2}{3}$, $B = \frac{1}{3}$ and $a_n = \frac{2^{n+1} + (-1)^n}{3}$. For $n = 6$: $\frac{128 + 1}{3} = 43$, as in the table.

The general rule. For a **second-order linear recursion** $a_{n+2} = b\,a_{n+1} + c\,a_n$ we write the **characteristic equation** $r^2 = br + c$. If it has different roots $r_1$ and $r_2$, then $a_n = A r_1^{\,n} + B r_2^{\,n}$; the constants $A$ and $B$ are determined by the first two terms. (For a double root $r \ne 0$ we have $a_n = (A + Bn)\,r^n$.) You already know the recursion for the power sums $s_n = x_1^n + x_2^n$, that is $s_n = e_1 s_{n-1} - e_2 s_{n-2}$ with $e_1 = x_1 + x_2$ and $e_2 = x_1 x_2$, from Vieta's formulas: the roots of its characteristic equation are exactly $x_1$ and $x_2$.

**Picture 3: induction as a chain of jumps.** We guessed the formula from the table. That it holds for *all* $n$ we prove by induction. Imagine the natural numbers as points on a line.

**Mathematical induction** has two parts. *Base case:* we check the statement at the starting $n_0$. *Induction step:* we prove that if it holds for $n$, it follows that it holds for $n + 1$. The base case places the first point, the step is a jump to the next one; in this way we get to every point.

In **strong induction** we may use the statement for *all* smaller numbers in the step, not only for the one just before. An example: tablets of $3\,\mathrm{mg}$ and $5\,\mathrm{mg}$. We put together the doses $8$, $9$ and $10\,\mathrm{mg}$ directly, and we get each larger one with a jump of $3$ from the dose that is smaller by $3$:

:::risba premica
opis: A number line from 7 to 17. The points 8, 9 and 10 are the base cases. Jumps of length 3 lead from 8 to 11 and 14, from 9 to 12 and 15, from 10 to 13 and 16.
od: 7
do: 17
točka: 8 | base | zelena
točka: 9 | base | zelena
točka: 10 | base | zelena
skok: 8 -> 11 | +3
skok: 9 -> 12 | +3
skok: 10 -> 13 | +3
skok: 11 -> 14 | +3
skok: 12 -> 15 | +3
skok: 13 -> 16 | +3
:::

Together the three chains of jumps cover all the numbers from $8$ onwards. That is why we need three base cases: a jump of $3$ from a single base case would hit only every third number.

Strong induction also proves the formula for the cells. Let it hold for $n$ and $n + 1$. We substitute both formulas into $a_{n+2} = a_{n+1} + 2a_n$:

$$a_{n+2} = \frac{2^{n+2} + (-1)^{n+1}}{3} + \frac{2 \cdot 2^{n+1} + 2 \cdot (-1)^n}{3}$$

We add the numerators: $2^{n+2} + 2 \cdot 2^{n+1} = 2^{n+3}$ and $(-1)^{n+1} + 2 \cdot (-1)^n = (-1)^n$. We get $\frac{2^{n+3} + (-1)^n}{3}$, which is the formula for $n + 2$, since $(-1)^{n+2} = (-1)^n$.

:::premisli
Why do we check the base case at $n = 0$ *and* $n = 1$ when proving the formula for the cells, but one base case is enough for the formula for the medicine?
---
The step for the cells uses two previous terms ($a_{n+2}$ from $a_{n+1}$ and $a_n$). From the base case $n = 0$ alone we could not even make the first jump to $n = 2$, and $n = 1$ would remain unproved. For the medicine each term needs only the one just before it.
:::

## Rešeni primeri

### Example 1: equilibrium and formula

A sequence is given by $a_0 = 5$ and $a_{n+1} = 3a_n - 4$. Find a formula for $a_n$ and calculate $a_5$.

**Podatki:** $a_0 = 5$; $a_{n+1} = 3a_n - 4$
**Iščemo:** a formula for $a_n$ and $a_5$

:::formula
Equilibrium $L = qL + d$; the distance to the equilibrium is multiplied by $q$ each time: $a_n - L = q^n (a_0 - L)$ when starting at $a_0$.
:::

**Rešitev:**

1. Equilibrium: $L = 3L - 4$, so $L = 2$.
2. The distance $a_n - 2$ is multiplied by $3$ at each step, because $a_{n+1} - 2 = 3(a_n - 2)$.
3. At the start $a_0 - 2 = 3$, so $a_n - 2 = 3 \cdot 3^n$ and $a_n = 2 + 3^{n+1}$.
4. Check: $a_1 = 3 \cdot 5 - 4 = 11$ and $2 + 3^2 = 11$.
5. $a_5 = 2 + 3^6 = 731$.

Answer: $a_n = 2 + 3^{n+1}$, so $a_5 = 731$.

### Example 2: induction for divisibility

Prove that $7$ divides $3^{2n+1} + 2^{n+2}$ for every integer $n \ge 0$.

**Podatki:** the expression $3^{2n+1} + 2^{n+2}$; $n \ge 0$
**Iščemo:** a proof that the expression is always a multiple of the number $7$

:::formula
Base case at $n = 0$; step: write the new expression with the old one and a multiple of the number $7$.
:::

**Rešitev:**

1. *Base case:* for $n = 0$ the expression is $3^1 + 2^2 = 7$. It holds.
2. *Assumption:* let $3^{2n+1} + 2^{n+2} = 7m$ for some integer $m$.
3. *Step:* for $n + 1$ the expression is $3^{2n+3} + 2^{n+3} = 9 \cdot 3^{2n+1} + 2 \cdot 2^{n+2}$.
4. We write $9 = 2 + 7$: the expression is $2\left(3^{2n+1} + 2^{n+2}\right) + 7 \cdot 3^{2n+1} = 2 \cdot 7m + 7 \cdot 3^{2n+1}$.
5. Both terms are multiples of $7$, so the sum is too. Check for $n = 2$: $3^5 + 2^4 = 259 = 7 \cdot 37$.

Answer: by mathematical induction $7$ divides $3^{2n+1} + 2^{n+2}$ for all $n \ge 0$.

### Example 3: doses from two kinds of tablet

A pharmacy has tablets of $3\,\mathrm{mg}$ and of $5\,\mathrm{mg}$; we do not break the tablets. Prove that we can put together every dose from $8\,\mathrm{mg}$ upwards exactly. What is the largest whole-number dose that we cannot put together?

**Podatki:** tablets $3\,\mathrm{mg}$ and $5\,\mathrm{mg}$; a dose of $n \ge 8$ whole milligrams
**Iščemo:** a proof for all $n \ge 8$ and the largest dose that cannot be reached

:::formula
Strong induction: base cases $8$, $9$, $10$; step $n - 3 \to n$ with one more tablet of $3\,\mathrm{mg}$.
:::

**Rešitev:**

1. *Base cases:* $8 = 3 + 5$, $9 = 3 + 3 + 3$, $10 = 5 + 5$.
2. *Step:* let $n \ge 11$ and suppose that every dose from $8$ to $n - 1$ can be put together. Because $n - 3 \ge 8$, $n - 3$ can be put together too. We add one tablet of $3\,\mathrm{mg}$ and get $n$.
3. The step uses the statement for $n - 3$, not for $n - 1$, so this is strong induction.
4. *The reverse question:* $7$ is not possible. Without a tablet of $5\,\mathrm{mg}$, $7$ would have to be a multiple of the number $3$, and with one the rest $7 - 5 = 2$ would; neither is. All larger doses are possible by what we have proved.

Answer: every dose from $8\,\mathrm{mg}$ upwards is possible; the largest that cannot be reached is $7\,\mathrm{mg}$.

### Example 4: your turn

A sequence is given by $a_0 = 2$, $a_1 = 5$ and $a_{n+2} = 5a_{n+1} - 6a_n$. Find a formula for $a_n$ and calculate $a_6$.

**Podatki:** $a_0 = 2$; $a_1 = 5$; $a_{n+2} = 5a_{n+1} - 6a_n$
**Iščemo:** a formula for $a_n$ and $a_6$

:::formula
Characteristic equation $r^2 = br + c$; $a_n = A r_1^{\,n} + B r_2^{\,n}$.
:::

**Rešitev:**

1. The characteristic equation is $r^2 = 5r - 6$, and its roots are $r_1 = 2$ and $r_2 = 3$.
2. The form to try is $a_n = A \cdot 2^n + B \cdot 3^n$. From $a_0$ and $a_1$: $A + B = 2$ and $2A + 3B = 5$.
3. Solve the system and calculate $a_6$.

:::premisli
What are $A$ and $B$, and what is $a_6$?
---
The system gives $B = 1$ and $A = 1$, so $a_n = 2^n + 3^n$. Check: $a_2 = 5 \cdot 5 - 6 \cdot 2 = 13 = 4 + 9$. Then $a_6 = 64 + 729 = 793$.
:::

## Pogoste napake

- **A step without a base case.** “If $n^2 + n$ is odd, then $(n+1)^2 + (n+1) = n^2 + n + 2(n + 1)$ is odd too, so it is always odd.” The step is correct, but the base case does not hold: $1^2 + 1 = 2$ is even. Without a base case the chain of jumps has no beginning. Always check the base case first.
- **One base case, but the step uses two terms.** For a second-order recursion the step needs $n$ and $n + 1$. With only one base case the second initial term remains unproved. Check as many base cases as the step reaches back (three for the tablets).
- **Shifted indices.** For $a_n = A r_1^{\,n} + B r_2^{\,n}$ with the start $a_1$ some people substitute $a_1$ as $n = 0$ and get the wrong $A$ and $B$. Always calculate the constants with the index that the term has.
- **The equilibrium wrong.** “With a double dose the level settles $100\,\mathrm{mg}$ higher” or “it stays $200\,\mathrm{mg}$, because half is always removed”. The equilibrium is $L = \frac{d}{1 - q}$, proportional to the dose $d$: a double dose gives a double equilibrium. But the equilibrium does not depend on the initial value.
- **The sign in the characteristic equation.** From $a_{n+2} = 5a_{n+1} - 6a_n$ someone writes $r^2 + 5r - 6 = 0$. Move the terms to the left with the sign changed: $r^2 - 5r + 6 = 0$.

## Povzetek

- A recursion calculates a term from the previous ones. First-order linear $a_{n+1} = q a_n + d$: equilibrium $L = \frac{d}{1 - q}$, the distance to $L$ is multiplied by $q$ each time.
- Second-order linear $a_{n+2} = b a_{n+1} + c a_n$: characteristic equation $r^2 = br + c$; when the roots are different $a_n = A r_1^{\,n} + B r_2^{\,n}$, with $A$ and $B$ from the first two terms.
- Mathematical induction: a base case at $n_0$ and a step $n \to n + 1$.
- Strong induction: the step may use all smaller cases; there are as many base cases as the step reaches back.
- Always prove a formula guessed from a table by induction, or check it on a few terms.

## Drugače: Z analogijo

Induction is like climbing a ladder. The base case says that you are standing on the first rung. The step says that from any rung you can reach the next one. Together they guarantee that you get to every rung, no matter how high it is.

Strong induction is like a ladder with rungs that are far apart, so you push off from a rung two or three lower. Then you have to stand on several rungs at once at the start, otherwise there are some that you never reach. For the tablets these are the rungs $8$, $9$ and $10$.

A recursion is an instruction for the next rung, while a formula for $a_n$ is the address of the rung to which you jump directly.

## Drugače: Iz vsakdanjega življenja

A cup of coffee has about $100\,\mathrm{mg}$ of caffeine. The body removes it so that after about $6$ hours half of it is left. In $24$ hours that makes four halvings, so by the next morning $\frac{1}{16}$ of the caffeine is left.

If you drink one coffee every morning, the amount in the morning after the coffee is $a_{n+1} = \frac{1}{16} a_n + 100$. The equilibrium is $L = \frac{100}{1 - \frac{1}{16}} \approx 107\,\mathrm{mg}$. So caffeine hardly builds up, because almost all of it is removed in one day. For the medicine at the start of the lesson, where half is left, the equilibrium is twice the dose. The longer the half-life compared with the interval between doses, the higher the equilibrium.

## Preveri se

? When proving that we can put together every dose $n \ge 8$ from tablets of $3\,\mathrm{mg}$ and $5\,\mathrm{mg}$, we use the statement for $n - 3$ in the step. What is this kind of proof called?
- Ordinary induction with the step $n \to n + 1$.
~ The ordinary step uses only the one just before, $n - 1$. Here we reason from $n - 3$, so we need strong induction and three base cases.
+ Strong induction.
- Recursion.
~ Recursion is a rule that determines the terms of a sequence. The method of proof is induction.
- Proof by contradiction.
~ We do not assume anything false and do not arrive at a contradiction; we build larger cases from smaller ones.
> Strong induction may use any smaller case in the step, here $n - 3$. That is why the base cases are $8$, $9$ and $10$.

? The level of a medicine follows $a_{n+1} = 0.5\,a_n + 100$ and settles at $200\,\mathrm{mg}$. What happens if we double the daily dose to $200\,\mathrm{mg}$?
- The level settles at $300\,\mathrm{mg}$.
~ You do not add the extra $100\,\mathrm{mg}$ just once: more comes in every day, so the equilibrium $L = \frac{d}{1 - q}$ is proportional to the dose.
+ The level settles at $400\,\mathrm{mg}$.
- The level stays $200\,\mathrm{mg}$, because half is always removed.
~ Half of what is in the body is removed, so the equilibrium moves together with the dose.
- The level rises without limit.
~ As long as $q = 0.5 < 1$, the distance to the equilibrium keeps halving, whatever the size of the dose.
> $L = \frac{200}{1 - 0.5} = 400\,\mathrm{mg}$: a double dose gives a double equilibrium.

? Put in order the steps for solving a second-order linear recursion $a_{n+2} = b\,a_{n+1} + c\,a_n$.
1. Write down the characteristic equation $r^2 = br + c$.
2. Find its roots $r_1$ and $r_2$.
3. Write down the form $a_n = A r_1^{\,n} + B r_2^{\,n}$.
4. Determine $A$ and $B$ from the first two terms.
5. Check the formula on the next term or prove it by induction.
> You need the roots for the form, and the form for the system for $A$ and $B$; checking comes at the end.

? The first four terms of the sequence $a_{n+1} = q\,a_n + d$ are on the line. Read off the lengths of the jumps and determine the equilibrium $L$.
:::risba premica
opis: A number line from 0 to 90. The points 0, 40, 60 and 70 are the terms a₀, a₁, a₂ and a₃. The jumps between them are 40, 20 and 10 long.
od: 0
do: 90
korak: 10
točka: 0 | a₀ | modra
točka: 40 | a₁ | modra
točka: 60 | a₂ | modra
točka: 70 | a₃ | modra
skok: 0 -> 40 | +40
skok: 40 -> 60 | +20
skok: 60 -> 70 | +10
:::
= 80
~ 75 | This is only the next term $a_4$. The jumps continue: $5 + 2.5 + \dots = 10$, so the limit is $70 + 10$.
~ 70 | This is the last point drawn, but the sequence is still increasing.
> The jumps keep halving, so $q = 0.5$ and $d = a_1 - q a_0 = 40$. The equilibrium is $L = \frac{40}{1 - 0.5} = 80$.

? A sequence is given by $a_0 = 2$, $a_1 = 3$ and $a_{n+2} = 3a_{n+1} - 2a_n$. What is $a_{10}$?
= 1025
~ 1024 | This is only $2^{10}$. You forgot the term $A \cdot 1^n = 1$, which comes from the root $r = 1$.
~ 2049 | You shifted the index: $2^{11} + 1$ is $a_{11}$.
> The characteristic equation $r^2 = 3r - 2$ has the roots $1$ and $2$. From $A + B = 2$ and $A + 2B = 3$ we get $A = B = 1$, so $a_n = 1 + 2^n$ and $a_{10} = 1025$.

<<RACUN
vrednost: 100/2+100 | 150
vrednost: 187.5/2+100 | 193.75
vrednost: 100/(1-1/2) | 200
vrednost: 200-100*(1/2)^4 | 193.75
vrednost: 2^4-1 | 15
resi: r^2=r+2 | r | -1, 2
resi: A+B=1, 2*A-B=1 | A, B | A=2/3, B=1/3
vrednost: (2^7+(-1)^6)/3 | 43
enako: (2^(n+2)+(-1)^(n+1))/3+(2*2^(n+1)+2*(-1)^n)/3 | (2^(n+3)+(-1)^n)/3
resi: L=3*L-4 | L | 2
vrednost: 2+3^6 | 731
enako: 3^(2*n+3)+2^(n+3) | 2*(3^(2*n+1)+2^(n+2))+7*3^(2*n+1)
vrednost: 3^5+2^4 | 259
resi: r^2=5*r-6 | r | 2, 3
resi: A+B=2, 2*A+3*B=5 | A, B | A=1, B=1
vrednost: 2^6+3^6 | 793
vrednost: 200/(1-0.5) | 400
vrednost: 40/(1-0.5) | 80
vrednost: 1+2^10 | 1025
vrednost: 100/(1-1/16) | 1600/15
>>

:::simboli
a_n | $n$-th term of the sequence | | | for the medicine in mg
a_1 | first term (for the medicine after the first tablet) | | |
a_0 | initial term | | |
a_{n+2} | term calculated from the two previous ones | a_{n+2} = b\,a_{n+1} + c\,a_n | |
q | factor by which the previous term is multiplied | | – | for the medicine the fraction that is left
d | constant amount added at each step | | | for the medicine the daily dose
L | equilibrium (fixed point) | L = \frac{d}{1 - q} | |
n | index of the term | | |
h_n | number of moves for $n$ discs | h_n = 2h_{n-1} + 1 | |
A, B | constants in the formula for $a_n$ | | | determined by the first two terms
r | root of the characteristic equation | r^2 = br + c | |
b, c | coefficients of the second-order recursion | | |
:::
