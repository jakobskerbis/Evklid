---
izvirnik: 7b4794b12eed
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In ancient Alexandria the mathematician Diophantus wrote a collection of problems, the *Arithmetica*. He looked for solutions of equations in fractions and integers, not in arbitrary real numbers. Many centuries later Pierre de Fermat read the book. Alongside its problems he asked new questions about integers and invented a method that we now call infinite descent.

Why did both of them insist on integers? Because many things are counted in whole pieces. You cannot have two and a half tickets, coins, cars on a ferry or squares on a map. An equation for which we look only for integer solutions is called a **Diophantine equation**. In competitions it is one of the most common types of problem.

## Razlaga

**A tempting thought.** “One equation with two unknowns has infinitely many solutions. I choose $x$ and calculate $y$.” For real numbers this is true. Let us test it for integers.

A traveller buys train tickets at $6\,€$ and bus tickets at $9\,€$. Can she spend exactly $20\,€$? The equation is $6x + 9y = 20$. For $x = 1$ you get $y = \frac{14}{9}$, and for $x = 2$ you get $y = \frac{8}{9}$. You never get an integer $y$. The reason: the left-hand side is always divisible by $3$, the right-hand side is not.

**Correction: the condition for solvability.** Let $d = D(a, b)$. The linear Diophantine equation

$$ax + by = c$$

has integer solutions exactly when $d \mid c$. If $d \nmid c$, there are no solutions, because $d$ divides the left-hand side. If $d \mid c$, you use the Euclidean algorithm backwards to write $d = ax' + by'$ and multiply by $\frac{c}{d}$.

In the simulation below (“Linear Diophantine equations”) set $6x + 9y = c$ and change $c$. Watch how the integer points appear only for $c$ divisible by $3$.

**One solution is not everything.** Let the train cost $7\,€$ and the bus $4\,€$, with $50\,€$ spent. One solution is $x = 2$, $y = 9$. Let $(x, y)$ be any other. We subtract the equations and get $7(x - 2) = 4(9 - y)$. Because $7$ and $4$ are coprime, $4$ must divide $x - 2$. So $x = 2 + 4t$, and substituting this we get $y = 9 - 7t$ for an integer $t$.

:::risba graf
opis: The line 7x + 4y = 50 in the first quadrant. It crosses the y-axis at 12.5 and the x-axis at about 7.1. The integer points (2, 9) and (6, 2) are marked on it. From the first to the second, x increases by 4 and y decreases by 7.
x: 0 .. 8 | 1 | x
y: 0 .. 13 | 1 | y
f: (50 - 7*x)/4 | modra | 0 .. 7,14
točka: 2; 9 | (2; 9) | desno | oranžna
točka: 6; 2 | (6; 2) | desno | oranžna
puščica: 2,3; 8,5 -> 5,7; 2,5 | step (4, −7) | desno | siva
podnapis: The integer points on the line are separated by the step (4, −7).
:::

There are infinitely many real points on the line, but the integer ones are rare and evenly spaced. With $x \geq 0$ and $y \geq 0$ there are only two: two train journeys and nine by bus, or six by train and two by bus.

In general, if $(x_0, y_0)$ is one solution, all the solutions are

$$x = x_0 + \frac{b}{d}\,t, \quad y = y_0 - \frac{a}{d}\,t$$

where $t$ is any integer.

:::premisli
For the equation $6x + 9y = 21$, $(2, 1)$ is a solution. Is $(5, -1)$ also a solution? What does this say about the step by which $x$ changes?
---
It is: $6 \cdot 5 + 9 \cdot (-1) = 21$. The step for $x$ is $3 = \frac{9}{3}$, not $9$. Because $6$ and $9$ have the common factor $3$, it cancels in the step.
:::

**A second tempting thought: “I keep trying until I find it.”** For non-linear equations, trial and error finds some solutions. But it does not prove that there are no others. For a complete solution you need a method that closes off the possibilities.

**Factorising.** You rearrange the equation into the form “product = known number”. For $x^2 - y^2 = 45$ in natural numbers we have $(x - y)(x + y) = 45$. The two factors are divisors of the number $45$, and the smaller one is $x - y$. The pairs $1 \cdot 45$, $3 \cdot 15$ and $5 \cdot 9$ give the solutions $(23, 22)$, $(9, 6)$ and $(7, 2)$. There are no others, because we have gone through all the pairs of divisors.

**Bounding.** With inequalities or remainders you narrow the possibilities down to finitely many cases. An example with remainders: a square leaves the remainder $0$ or $1$ when divided by $4$ (an even number squared is $4k^2$, an odd one $4k^2 + 4k + 1$), so the sum of two squares is $0$, $1$ or $2$ modulo $4$. The equation $x^2 + y^2 = 2027$ has no solution, because $2027 \equiv 3 \pmod 4$.

**Infinite descent.** Let us show that $x^2 = 2y^2$ has no solution in natural numbers. Suppose it has, and take the one with the smallest $y$. Because $x^2$ is even, $x$ is even, $x = 2u$. It follows that $4u^2 = 2y^2$, that is, $y^2 = 2u^2$. So $(y, u)$ is also a solution. Because $x^2 = 2y^2 < 4y^2$, we have $x < 2y$ and therefore $u < y$. This contradicts the choice of the smallest $y$.

:::premisli
Why would it not be enough for the new solution to be only “no larger” than the old one?
---
Because it could be equal to the old one, and there would be no contradiction. Only a strictly decreasing sequence of natural numbers has to stop, after at most as many steps as the starting number.
:::

## Rešeni primeri

### Example 1 (easier)

Find all the integer solutions of the equation $11x + 7y = 3$.

**Podatki:** $a = 11$, $b = 7$, $c = 3$
**Iščemo:** all the integer pairs $(x, y)$

:::formula
The Euclidean algorithm backwards; then $x = x_0 + \frac{b}{d}t$, $y = y_0 - \frac{a}{d}t$
:::

**Rešitev:**

1. Euclidean algorithm: $11 = 1 \cdot 7 + 4$, $7 = 1 \cdot 4 + 3$, $4 = 1 \cdot 3 + 1$. So $d = D(11, 7) = 1$, which divides $3$, and therefore solutions exist.
2. Backwards: $1 = 4 - 3 = 4 - (7 - 4) = 2 \cdot 4 - 7 = 2(11 - 7) - 7 = 2 \cdot 11 - 3 \cdot 7$.
3. We multiply by $3$: $11 \cdot 6 + 7 \cdot (-9) = 3$. One solution is $x_0 = 6$, $y_0 = -9$.
4. Because $d = 1$, the step for $x$ is $7$, and for $y$ it is $11$.
5. Answer: all the solutions are $x = 6 + 7t$, $y = -9 - 11t$, where $t$ is an integer.

### Example 2

On a squared map the side of a square measures $1\,\mathrm{km}$. We want to draw a rectangular area with sides along the grid whose area in $\mathrm{km^2}$ is numerically equal to its perimeter in $\mathrm{km}$. Which dimensions are possible?

**Podatki:** the sides $x$ and $y$ are natural numbers (in km), $x \leq y$; the area $xy$ is numerically equal to the perimeter $2x + 2y$
**Iščemo:** all the pairs $(x, y)$

:::formula
$(x - 2)(y - 2) = 4$
:::

**Rešitev:**

1. The equation $xy = 2x + 2y$ rearranged: $xy - 2x - 2y + 4 = 4$.
2. The left-hand side factorises: $(x - 2)(y - 2) = 4$.
3. Because $x, y \geq 1$, the factors are at least $-1$. The product $4$ is positive, so the factors have the same sign. If one were negative, both would have to be, but $(-1) \cdot (-1) = 1 \neq 4$. So both are positive.
4. Two positive pairs with $x - 2 \leq y - 2$ remain: $1 \cdot 4$ gives $(3, 6)$, $2 \cdot 2$ gives $(4, 4)$.
5. Check: $3 \cdot 6 = 18 = 2 \cdot 3 + 2 \cdot 6$ and $4 \cdot 4 = 16 = 2 \cdot 4 + 2 \cdot 4$.
6. Answer: the area measures $3\,\mathrm{km} \times 6\,\mathrm{km}$ or $4\,\mathrm{km} \times 4\,\mathrm{km}$.

### Example 3 (harder)

Three teams share the course of a relay race. The first covers $\frac{1}{x}$ of the course, the second $\frac{1}{y}$, the third $\frac{1}{z}$, where $x \leq y \leq z$ are natural numbers. Together they cover the whole course. Find all the possible triples.

**Podatki:** $\frac{1}{x} + \frac{1}{y} + \frac{1}{z} = 1$, $x \leq y \leq z$, all three teams ride
**Iščemo:** all the triples $(x, y, z)$

:::formula
Bounding: from $x \leq y \leq z$ it follows that $\frac{1}{x} + \frac{1}{y} + \frac{1}{z} \leq \frac{3}{x}$
:::

**Rešitev:**

1. The smallest denominator gives the largest fraction: $1 \leq \frac{3}{x}$, so $x \leq 3$. Because the other two teams must also ride, $x \geq 2$.
2. The case $x = 2$: what remains is $\frac{1}{y} + \frac{1}{z} = \frac{1}{2}$, and in the same way as above $\frac{2}{y} \geq \frac{1}{2}$, so $y \leq 4$. Because $\frac{1}{y} < \frac{1}{2}$, we have $y \geq 3$.
3. $y = 3$ gives $\frac{1}{z} = \frac{1}{6}$, $z = 6$. $y = 4$ gives $z = 4$.
4. The case $x = 3$: $\frac{1}{y} + \frac{1}{z} = \frac{2}{3}$ and $\frac{2}{y} \geq \frac{2}{3}$, so $y \leq 3$. Because $y \geq x = 3$, we have $y = 3$ and $z = 3$.
5. Answer: the triples are $(2, 3, 6)$, $(2, 4, 4)$ and $(3, 3, 3)$.

### Example 4: your turn

Prove that the equation $x^2 + y^2 = 3z^2$ has only the solution $x = y = z = 0$ in integers.

**Podatki:** $x, y, z$ are integers
**Iščemo:** a proof that $x = y = z = 0$

:::formula
A square leaves the remainder $0$ or $1$ when divided by $3$; infinite descent
:::

**Rešitev:**

1. The right-hand side is divisible by $3$. The sum of two remainders from $\{0, 1\}$ is divisible by $3$ only if both are $0$. So $3 \mid x$ and $3 \mid y$.
2. We substitute $x = 3x_1$, $y = 3y_1$: $9x_1^2 + 9y_1^2 = 3z^2$, so $z^2 = 3(x_1^2 + y_1^2)$ and therefore $3 \mid z$, $z = 3z_1$.
3. After cancelling we get $x_1^2 + y_1^2 = 3z_1^2$. Finish it yourself.

:::premisli
How does the claim follow from this?
---
The triple $(x_1, y_1, z_1)$ solves the same equation. If $z \neq 0$, then $|z_1| = \frac{|z|}{3}$ would be a natural number smaller than $|z|$, and the procedure would repeat without end. An infinite strictly decreasing sequence of natural numbers does not exist, so $z = 0$. Then $x^2 + y^2 = 0$, so $x = y = 0$.
:::

## Pogoste napake

- **Solving without checking the condition.** “Every linear equation has integer solutions, you just have to find them.” For $6x + 9y = 20$ there are none, because $D(6, 9) = 3$ does not divide $20$. First calculate $d$ and check $d \mid c$.
- **The step $b$ instead of $\frac{b}{d}$.** Anyone who writes $x = 2 + 9t$ for $6x + 9y = 21$ misses two thirds of the solutions, for example $(5, -1)$. The step is $\frac{b}{d} = 3$.
- **Only one factorisation.** “$x^2 - y^2 = 12 = 3 \cdot 4$, so $x - y = 3$, $x + y = 4$.” This pair gives no solution, but the pair $2 \cdot 6$ gives $(4, 2)$. You have to go through all the pairs of divisors, and for integers the negative ones too. The factors $x - y$ and $x + y$ always have the same parity.
- **A few examples are not a proof.** If you find $(2, 3, 6)$ and $(3, 3, 3)$, this does not yet mean that there are no others. Only the bound $x \leq 3$ closes off the cases.
- **Descent without a strict decrease.** The new solution must be strictly smaller and still natural, otherwise there is no contradiction.

## Povzetek

- Diophantine equation: we look only for integer solutions.
- $ax + by = c$ is solvable exactly when $d = D(a, b)$ divides $c$. The Euclidean algorithm backwards gives one solution.
- All the solutions: $x = x_0 + \frac{b}{d}t$, $y = y_0 - \frac{a}{d}t$, $t$ an integer.
- Non-linear equations: factorise into “product = number” and go through all the pairs of divisors.
- Bounding: by ordering the unknowns, with inequalities or with remainders you narrow the possibilities down to finitely many cases.
- Infinite descent: from a solution you derive a strictly smaller natural solution; this is impossible, so there is no solution.

## Drugače: Kot zgodba

A traveller comes to a country where they have only coins worth $6$ and $9$ tolars. A shopkeeper asks for $20$ tolars and gives change in the same coins. The traveller counts: whatever she gives and whatever she gets back, the sum is a multiple of $3$. Paying exactly $20$ is impossible, but paying $21$ is easy.

In the neighbouring country they have coins worth $7$ and $4$ tolars. There she can pay any amount, because $D(7, 4) = 1$. For $50$ tolars without change she has exactly two possibilities: $2$ sevens and $9$ fours, or $6$ sevens and $2$ fours. She gets from the first possibility to the second by adding four sevens and taking away seven fours: both are worth $28$ tolars, so the sum does not change.

## Drugače: Korak za korakom s številkami

The procedure for the equation $19x + 8y = 5$:

1. Euclidean algorithm: $19 = 2 \cdot 8 + 3$, $8 = 2 \cdot 3 + 2$, $3 = 1 \cdot 2 + 1$. So $d = 1$, which divides $5$.
2. Backwards: $1 = 3 - 2 = 3 - (8 - 2 \cdot 3) = 3 \cdot 3 - 8$.
3. Substitute $3 = 19 - 2 \cdot 8$: $1 = 3 \cdot 19 - 7 \cdot 8$.
4. Multiply by $5$: $19 \cdot 15 + 8 \cdot (-35) = 5$.
5. All the solutions: $x = 15 + 8t$, $y = -35 - 19t$.
6. For $t = -1$ you get a solution with smaller numbers: $x = 7$, $y = -16$. Check: $133 - 128 = 5$.

## Preveri se

? Which equation is the odd one out, because it is the only one with no integer solutions?
- $6x + 9y = 21$
~ $D(6, 9) = 3$ divides $21$; one solution is, for example, $(2, 1)$.
- $4x + 10y = 14$
~ Both coefficients are even, but $14$ is even too: $D(4, 10) = 2$ divides $14$, and a solution is $(1, 1)$.
- $5x + 7y = 1$
~ The right-hand side is small, but negative solutions are allowed: $(3, -2)$.
+ $6x + 15y = 20$
> $D(6, 15) = 3$, but the number $20$ is not divisible by $3$. For the other three, $d$ divides the right-hand side.

? The picture shows the line $3x + 5y = 30$ on a grid. How many points on it have both coordinates integer and non-negative?
:::risba graf
opis: The line 3x + 5y = 30 on a grid with step 1. It crosses the y-axis at 6 and the x-axis at 10.
x: 0 .. 10 | 1 | x
y: 0 .. 6 | 1 | y
enako: da
f: (30 - 3*x)/5 | modra
:::
= 3
~ 1 | You forgot the points on the axes: $(0, 6)$ and $(10, 0)$ are also solutions, because $0$ is non-negative.
~ 11 | You counted all the vertical lines of the grid. Both coordinates must be integers, and $y$ is an integer only if $5 \mid 30 - 3x$.
> The points are $(0, 6)$, $(5, 3)$ and $(10, 0)$. The step between them is $(5, -3)$, as the formula predicts: $\frac{b}{d} = 5$, $\frac{a}{d} = 3$.

? The pair $(3, -1)$ is a solution of the equation $4x + 6y = 6$, $D(4, 6) = 2$. What does this imply for all the solutions?
- $x$ changes in steps of $6$.
~ You took the step $b$. The common factor $2$ cancels, so the step is $\frac{6}{2}$.
+ $x$ changes in steps of $3$, $y$ in steps of $2$.
- $x$ changes in steps of $2$.
~ $2$ is $D(4, 6)$, not the step. The step for $x$ is $\frac{b}{d} = 3$.
- There is no other solution.
~ A linear equation with one solution has infinitely many: for example $(0, 1)$.
> All the solutions are $x = 3 + 3t$, $y = -1 - 2t$, because $\frac{b}{d} = 3$ and $\frac{a}{d} = 2$.

? A student is solving $x^2 - y^2 = 12$ in natural numbers. Which step is wrong?
(1) $(x - y)(x + y) = 12$.
(2) Because $12 = 3 \cdot 4$, we have $x - y = 3$ and $x + y = 4$.
(3) We add: $2x = 7$, so there is no solution.
- Step (1)
~ This is the correct difference of squares.
+ Step (2)
- Step (3)
~ For the chosen pair the calculation is correct: $x = 3.5$ is not a natural number. The mistake is earlier.
> All the pairs of divisors have to be checked: $1 \cdot 12$, $2 \cdot 6$, $3 \cdot 4$. The factors must have the same parity, so only $2 \cdot 6$ works, and it gives $x = 4$, $y = 2$.

? Put in order the steps for solving the equation $ax + by = c$.
1. Use the Euclidean algorithm to calculate $d = D(a, b)$.
2. Check whether $d$ divides $c$.
3. With the algorithm backwards write $d = ax' + by'$.
4. Multiply by $\frac{c}{d}$ to get one solution $(x_0, y_0)$.
5. Write down all the solutions with the steps $\frac{b}{d}$ and $\frac{a}{d}$.
> Without the condition $d \mid c$ the search is pointless. The algorithm backwards gives a solution for the right-hand side $d$, so only multiplying by $\frac{c}{d}$ gives a solution for $c$.

<<RACUN
vrednost: gcd(6, 9) | 3
vrednost: 7*2+4*9 | 50
vrednost: 7*6+4*2 | 50
enako: 7*(2+4*t)+4*(9-7*t) | 50
vrednost: 6*5+9*(-1) | 21
vrednost: 23^2-22^2 + 9^2-6^2 + 7^2-2^2 | 135
vrednost: Mod(2027, 4) | 3
vrednost: 11*2-3*7 | 1
enako: 11*(6+7*t)+7*(-9-11*t) | 3
enako: (x-2)*(y-2) | x*y-2*x-2*y+4
vrednost: 1/2+1/3+1/6 | 1
vrednost: 1/2+1/4+1/4 | 1
vrednost: 3*19-7*8 | 1
enako: 19*(15+8*t)+8*(-35-19*t) | 5
vrednost: 3*5+5*3 | 30
enako: 4*(3+3*t)+6*(-1-2*t) | 6
>>

:::simboli
a, b | coefficients of the linear equation | | |
c | right-hand side of the equation | | |
d | highest common factor $D(a, b)$ | d = D(a, b) | |
x, y | unknowns (integers) | | |
x_0, y_0 | one (particular) solution | | |
t | any integer (parameter) | | |
z | third unknown | | |
u | half of $x$ in the descent | u = \frac{x}{2} | |
x_1, y_1, z_1 | thirds of $x$, $y$, $z$ in the descent (the smaller solution) | | |
:::
