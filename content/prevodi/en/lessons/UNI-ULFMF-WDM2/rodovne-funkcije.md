---
izvirnik: 3877f1dadd36
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First a puzzle. A space probe sends codes of four characters towards Earth. Every character is A, B or C. For error checking, the number of characters A must be **even** (zero, two or four). How many such codes are there? Try it before you read on.

By hand we go case by case. Without A there are $2^4 = 16$ codes. With two As we choose their positions in $\binom{4}{2} = 6$ ways and fill the remaining positions with B or C in $2^2 = 4$ ways, which gives $24$ codes. With four As there is only one code. In total $41$.

With length $10$ there would be six cases, with length $100$ fifty-one. There is a shorter way: we pack all the answers at once into a single function and get the formula $\frac{3^n + 1}{2}$. For $n = 10$ this gives $29\,525$ codes without a single case.

The tool for this is the **exponential generating function**. Along the way you will meet the **Catalan numbers**, which count surprisingly many structures: rocket flight profiles, valid brackets, triangulations of polygons.

## Razlaga

**A familiar tool: the ordinary generating function.** To the sequence $a_0, a_1, a_2, \dots$ we assign the formal power series
$$A(x) = \sum_{n \ge 0} a_n x^n.$$
The variable $x$ is only a peg to hang the terms on. We do not care about convergence; we calculate with series as with polynomials.

The sequence of all ones corresponds to $\frac{1}{1-x}$. The essential thing is the product:
$$A(x)B(x) = \sum_{n} \Big(\sum_{k=0}^{n} a_k b_{n-k}\Big) x^n.$$
If $a_k$ counts the ways for a first part of size $k$, and $b_m$ those for a second part of size $m$, the coefficient of the product counts all the divisions of $n$ **identical** units into two parts. Example: we divide $n$ identical fuel tanks between two modules of a station. Each module gets any number of tanks in one way, which is $\frac{1}{1-x}$, so the product $\frac{1}{(1-x)^2}$ gives $n+1$ ways.

**Where the ordinary one fails.** In the codes from the puzzle the positions are not identical: the first position is different from the third. When we split the code into “positions with A” and “other positions”, we also have to choose *which* positions get A. This is the additional factor $\binom{n}{k}$, which the ordinary product does not know. Such objects are called **labelled**.

**A new tool: the exponential generating function.** We divide the terms by a factorial:
$$\hat A(x) = \sum_{n \ge 0} a_n \frac{x^n}{n!}.$$
In the product of two such series, next to $\frac{x^n}{n!}$ we get
$$\sum_{k=0}^{n} \frac{n!}{k!\,(n-k)!}\, a_k b_{n-k} = \sum_{k=0}^{n} \binom{n}{k} a_k b_{n-k}.$$
The binomial coefficient appears by itself. This is the **binomial convolution**: choose which $k$ of the $n$ labels go into the first part, then build both parts independently.

A side-by-side comparison:

| | ordinary | exponential |
|---|---|---|
| series | $\sum a_n x^n$ | $\sum a_n \frac{x^n}{n!}$ |
| $a_n = 1$ | $\frac{1}{1-x}$ | $e^x$ |
| product | $\sum a_k b_{n-k}$ | $\sum \binom{n}{k} a_k b_{n-k}$ |
| objects | unlabelled | labelled |
| reading $a_n$ | coefficient of $x^n$ | $n! \cdot$ coefficient of $x^n$ |

**Solution of the puzzle.** The part with A has an even number of positions, which we fill in just one way: $1 + \frac{x^2}{2!} + \frac{x^4}{4!} + \dots = \cosh x = \frac{e^x + e^{-x}}{2}$. At each of the other positions there is B or C, so $2^m$ possibilities: $\sum 2^m \frac{x^m}{m!} = e^{2x}$. The product:
$$\frac{e^x + e^{-x}}{2}\, e^{2x} = \frac{e^{3x} + e^{x}}{2}.$$
Since $e^{cx} = \sum c^n \frac{x^n}{n!}$, we read off $a_n = \frac{3^n + 1}{2}$. For $n = 4$ we get $41$, as when counting by hand.

:::premisli
And what if we require an **odd** number of As? Predict the exponential generating function and the number of codes of length $4$.
---
An odd number: $x + \frac{x^3}{3!} + \dots = \sinh x = \frac{e^x - e^{-x}}{2}$. The product with $e^{2x}$ is $\frac{e^{3x} - e^x}{2}$, so $a_n = \frac{3^n - 1}{2}$ and $a_4 = 40$. Check: $41 + 40 = 81 = 3^4$, all the codes.
:::

**The Catalan numbers: a rocket flight profile.** A test rocket goes up or down by one level every minute. It starts and ends on the ground and does not go below the ground. Such a profile of length $2n$ is a **Dyck path** with $n$ rises (U, up) and $n$ falls (D, down). Their number is the **Catalan number** $C_n$. For $n = 3$ there are five paths:

- UDUDUD, UDUUDD, UUDDUD, UUDUDD, UUUDDD.

There are no labels here to be mixed, so we go back to the **ordinary** function. We break every non-empty path at its **first return to the ground**: path $= $ U $P_1$ D $P_2$. The part $P_1$ has $k$ rises and lies one level higher, $P_2$ has the remaining $n-1-k$. The parts are simply joined together, and we do not choose positions. So
$$C_n = \sum_{k=0}^{n-1} C_k\, C_{n-1-k}, \qquad C_0 = 1.$$
In the language of generating functions: $C(x) = 1 + x\,C(x)^2$. The factor $x$ counts the added pair U…D. The quadratic equation in $C(x)$ gives
$$C(x) = \frac{1 - \sqrt{1 - 4x}}{2x}.$$

:::premisli
The quadratic equation has two solutions, with $+$ and with $-$ in front of the root. Why do we take the minus?
---
As $x \to 0$, the numerator with the plus is close to $2$, and the fraction grows like $\frac{1}{x}$. This is not a power series. With the minus the numerator is $2x + \dots$ and $C(0) = 1 = C_0$, as it should be.
:::

Expanding the root with the generalised binomial theorem (the calculation is in “Another way: More precisely”) gives the closed form
$$C_n = \frac{1}{n+1}\binom{2n}{n}.$$
The first numbers are $1, 1, 2, 5, 14, 42, 132, 429$. The same numbers count the valid sequences of $n$ pairs of brackets, the triangulations of a convex $(n+2)$-gon and the handshakes of $2n$ people around a table without crossing arms.

## Rešeni primeri

### Example 1 (easier): eight minutes of flight

A test flight of a rocket lasts $8$ minutes. Every minute the rocket goes up or down by one level; it starts and ends on the ground and never goes below the ground. How many flight profiles are possible?

**Podatki:** duration $2n = 8$ minutes, step $\pm 1$ level, start and end on the ground, never below the ground; $C_0 = 1$, $C_1 = 1$, $C_2 = 2$, $C_3 = 5$
**Iščemo:** the number of profiles $C_4$

:::formula
$C_n = \sum_{k=0}^{n-1} C_k C_{n-1-k}$, check $C_n = \dfrac{1}{n+1}\dbinom{2n}{n}$
:::

**Rešitev:**

1. There are as many rises as falls, so $n = 4$.
2. We break at the first return to the ground: $C_4 = C_0C_3 + C_1C_2 + C_2C_1 + C_3C_0$.
3. We substitute: $1 \cdot 5 + 1 \cdot 2 + 2 \cdot 1 + 5 \cdot 1 = 14$.
4. Check with the closed form: $\binom{8}{4} = 70$ and $\dfrac{70}{5} = 14$.
5. Answer: the rocket has $14$ possible flight profiles.

### Example 2: a code with parity

A probe sends codes of length $6$ made of the characters A, B, C. The number of characters A must be even, the number of characters B odd, and there can be any number of Cs. How many such codes are there?

**Podatki:** length $n = 6$; A an even number of times, B an odd number of times, C any number of times; the positions are distinguishable
**Iščemo:** the number of codes $a_6$

:::formula
Exponential generating functions: even $\to \cosh x$, odd $\to \sinh x$, any number $\to e^x$; $a_n = n! \cdot [x^n]$ of the product
:::

**Rešitev:**

1. The positions are labelled, so we multiply exponential functions: $\cosh x \cdot \sinh x \cdot e^x$.
2. The first two factors: $\frac{(e^x + e^{-x})(e^x - e^{-x})}{4} = \frac{e^{2x} - e^{-2x}}{4}$.
3. We multiply by $e^x$: $\frac{e^{3x} - e^{-x}}{4}$.
4. We read off $a_n = \frac{3^n - (-1)^n}{4}$, because $e^{cx}$ contributes $c^n$.
5. Check for $n = 1$: $\frac{3 + 1}{4} = 1$, the only code is “B”. The formula makes sense.
6. For $n = 6$: $\dfrac{729 - 1}{4} = 182$.
7. Answer: there are $182$ codes.

### Example 3 (harder): handshakes under the cupola

Ten astronauts are standing around the round window of an observation cupola. Each shakes hands with exactly one other at the same time, but their arms must not cross above the window. In how many ways can they split into pairs?

**Podatki:** $2n = 10$ people on a circle, each in exactly one pair, no crossings; $C_0, \dots, C_4 = 1, 1, 2, 5, 14$
**Iščemo:** the number of ways to split into pairs

:::formula
The same recurrence as for Dyck paths: $C_n = \sum_{k=0}^{n-1} C_k C_{n-1-k}$
:::

**Rešitev:**

1. We look at astronaut $1$. Their pair divides the others into two sides, which may not shake hands with each other.
2. There must be an even number of people on each side, otherwise someone would be left without a partner. The pair of astronaut $1$ uses up two people, which leaves $8$, so $4$ pairs. If there are $k$ pairs on one side, there are $4 - k$ on the other.
3. Each side is again the same problem, so the number of ways is $\sum_{k=0}^{4} C_k C_{4-k} = C_5$.
4. Calculation: $1 \cdot 14 + 1 \cdot 5 + 2 \cdot 2 + 5 \cdot 1 + 14 \cdot 1 = 42$.
5. Check: $\binom{10}{5} = 252$ and $\dfrac{252}{6} = 42$.
6. Answer: the astronauts can split up in $42$ ways.

### Example 4: your turn

We assign five different satellites to two orbits, a low one and a high one. Each orbit must get at least one satellite. How many arrangements are there?

**Podatki:** $n = 5$ labelled satellites, $2$ different orbits, at least $1$ satellite in each orbit
**Iščemo:** the number of arrangements $a_5$

:::formula
A non-empty set of labelled objects: $e^x - 1$; two orbits: $(e^x - 1)^2$
:::

**Rešitev:**

1. $k \ge 1$ satellites go into one orbit in one way, so $\frac{x}{1!} + \frac{x^2}{2!} + \dots = e^x - 1$.
2. The satellites are labelled, so we multiply: $(e^x - 1)^2 = e^{2x} - 2e^x + 1$.
3. Read off $a_n$ and substitute $n = 5$.

:::premisli
What is $a_5$?
---
$a_n = 2^n - 2$ for $n \ge 1$, so $a_5 = 32 - 2 = 30$. Each satellite chooses an orbit ($2^5$), and we subtract the two arrangements with an empty orbit.
:::

## Pogoste napake

- **An ordinary function for labelled objects.** “I build the code from the A part and the rest, so I multiply the ordinary functions.” This gives $\sum a_k b_{n-k}$, and you count only *how many* As there are, not *where* they are. For $n = 3$ and an even number of As you get $8 + 2 = 10$ instead of $14$. Correction: if the positions or objects are distinguishable, multiply exponential functions.
- **The forgotten $n!$.** The coefficient of $x^n$ in $\frac{e^{3x}+e^x}{2}$ is $\frac{3^n+1}{2\,n!}$, which in general is not even an integer. Correction: $a_n = n! \cdot [x^n]$. If you get a fraction where you are counting, you have forgotten the factorial.
- **The wrong denominator for Catalan.** $\frac{1}{n}\binom{2n}{n}$ gives the value $154$ for $n = 6$ instead of $132$. Correction: the denominator is $n+1$; check it on $C_1 = 1$.
- **Shifted indices.** $C_n = \sum_{k=0}^{n} C_k C_{n-k}$ is wrong: the added pair U…D uses up one pair, so the parts together carry $n-1$ pairs. The wrong formula gives $C_1 = 2C_1$, which is nonsense. Also: a path of length $2n$ corresponds to $C_n$, not $C_{2n}$.
- **Plus in front of the root.** The solution $\frac{1+\sqrt{1-4x}}{2x}$ blows up at $x = 0$, so it is not the generating function of a sequence.

## Povzetek

- Ordinary generating function $\sum a_n x^n$: the product is the convolution $\sum a_k b_{n-k}$, for unlabelled objects.
- Exponential generating function $\sum a_n \frac{x^n}{n!}$: the product is the binomial convolution $\sum \binom{n}{k} a_k b_{n-k}$, for labelled objects (codes, arrangements).
- Building blocks: $e^x$ (any number), $\cosh x$ (even), $\sinh x$ (odd), $e^x - 1$ (at least one); $a_n = n! \cdot [x^n]$.
- Catalan numbers: $C_0 = 1$, $C_n = \sum_{k=0}^{n-1} C_k C_{n-1-k}$, $C(x) = \frac{1-\sqrt{1-4x}}{2x}$, $C_n = \frac{1}{n+1}\binom{2n}{n}$.
- $C_n$ counts Dyck paths of length $2n$, valid bracket sequences with $n$ pairs, triangulations of an $(n+2)$-gon, and non-crossing handshakes of $2n$ people.

## Za izpit

You must be able to state:
- the definition of the ordinary and the exponential generating function of a sequence $(a_n)$, and how you read off $a_n$ from each;
- the formula for the coefficients of the product of two ordinary and of two exponential generating functions (convolution, binomial convolution), with its derivation and combinatorial meaning;
- when you use which function (unlabelled and labelled objects), and the building blocks $e^x$, $\cosh x$, $\sinh x$, $e^x - 1$;
- the definition of a Dyck path and the derivation of the recurrence $C_n = \sum_{k=0}^{n-1} C_k C_{n-1-k}$ by decomposition at the first return to the ground;
- the derivation of $C(x) = \frac{1-\sqrt{1-4x}}{2x}$ from $C(x) = 1 + x\,C(x)^2$ with a justification of the sign, and the closed form $C_n = \frac{1}{n+1}\binom{2n}{n}$;
- at least three families of objects counted by $C_n$.

### Task 1

A probe sends codes of length $n$ made of the characters A, B, C, D. The number of characters A must be even, the number of characters B even, the character C must appear at least once, and there can be any number of characters D. (a) Write down the exponential generating function of the number of codes $a_n$. (b) Derive a closed formula for $a_n$ when $n \ge 1$ and check it for $n = 1$ and $n = 2$. (c) Calculate $a_6$.

**Rešitev:**

1. The positions in the code are distinguishable, so we multiply exponential functions: A and B give $\cosh x$ each, C gives $e^x - 1$, D gives $e^x$. So $\hat A(x) = \cosh^2 x \cdot (e^x - 1) \cdot e^x$.
2. The square: $\cosh^2 x = \frac{(e^x + e^{-x})^2}{4} = \frac{e^{2x} + 2 + e^{-2x}}{4}$.
3. The last two factors: $(e^x - 1)\,e^x = e^{2x} - e^x$.
4. We multiply term by term: $\hat A(x) = \frac{e^{4x} - e^{3x} + 2e^{2x} - 2e^{x} + 1 - e^{-x}}{4}$.
5. Since $e^{cx}$ contributes $c^n$, and the constant $1$ only contributes to the term $n = 0$, for $n \ge 1$ we have: $a_n = \frac{4^n - 3^n + 2^{n+1} - 2 - (-1)^n}{4}$.
6. Check for $n = 1$: $\frac{4 - 3 + 4 - 2 + 1}{4} = 1$, the only code is “C”. For $n = 2$: $\frac{16 - 9 + 8 - 2 - 1}{4} = 3$, the codes are CC, CD and DC.
7. For $n = 6$: $\frac{4096 - 729 + 128 - 2 - 1}{4} = \frac{3492}{4} = 873$.
8. Answer: $\hat A(x) = \cosh^2 x\,(e^x - 1)\,e^x$, $a_n = \frac{4^n - 3^n + 2^{n+1} - 2 - (-1)^n}{4}$ for $n \ge 1$, and $a_6 = 873$.

### Task 2

A test flight of a rocket lasts $12$ minutes. Every minute the rocket goes up or down by one level; it starts and ends on the ground and never goes below the ground. How many flight profiles are there in which the rocket touches the ground exactly twice during the flight (not counting the start and the end)? Solve the problem with the generating function $C(x)$.

**Rešitev:**

1. The length of the path is $2n = 12$, so $n = 6$. The two touches in between cut the path into three consecutive pieces; each piece touches the ground only at its start and end.
2. Such a piece has the form U $P$ D, where $P$ is any Dyck path. The pair U…D contributes the factor $x$, so the generating function of the pieces is $x\,C(x)$.
3. The pieces are simply joined together (the objects are unlabelled), so the generating function of the paths we want is $\big(x\,C(x)\big)^3 = x^3 C(x)^3$. We are looking for the coefficient of $x^6$, which is the coefficient of $x^3$ in $C(x)^3$.
4. From $C(x) = 1 + x\,C(x)^2$ it follows that $C(x)^2 = \frac{C(x) - 1}{x}$, so the coefficient of $x^m$ in $C(x)^2$ equals $C_{m+1}$: $1, 2, 5, 14$ for $m = 0, 1, 2, 3$.
5. $C(x)^3 = C(x) \cdot C(x)^2$, so the coefficient of $x^3$ is a convolution: $C_0 \cdot 14 + C_1 \cdot 5 + C_2 \cdot 2 + C_3 \cdot 1$.
6. Calculation: $1 \cdot 14 + 1 \cdot 5 + 2 \cdot 2 + 5 \cdot 1 = 28$.
7. Answer: there are $28$ such profiles (out of all $C_6 = 132$).

### Task 3

State precisely the definition of an exponential generating function. Derive the formula for the coefficients of the product of two exponential generating functions and justify its combinatorial meaning. Use it to justify the equality $\sum_{k=0}^{n} \binom{n}{k} = 2^n$.

**Rešitev:**

1. Definition: the exponential generating function of the sequence $(a_n)_{n \ge 0}$ is the formal power series $\hat A(x) = \sum_{n \ge 0} a_n \frac{x^n}{n!}$. The term $a_n$ is $n!$ times the coefficient of $x^n$.
2. Product: $\hat A(x)\hat B(x) = \sum_{k \ge 0}\sum_{m \ge 0} a_k b_m \frac{x^{k+m}}{k!\,m!}$. We collect the terms with $k + m = n$: the coefficient of $x^n$ is $\sum_{k=0}^{n} \frac{a_k b_{n-k}}{k!\,(n-k)!}$.
3. To get the coefficient of $\frac{x^n}{n!}$, we multiply by $n!$: $c_n = \sum_{k=0}^{n} \frac{n!}{k!\,(n-k)!}\, a_k b_{n-k} = \sum_{k=0}^{n} \binom{n}{k} a_k b_{n-k}$. So $\hat A(x)\hat B(x)$ is the exponential generating function of the sequence $(c_n)$.
4. Meaning: we build a structure on $n$ labels by choosing which $k$ labels go to the first part ($\binom{n}{k}$ ways), building a structure of the first kind on them ($a_k$ ways), and a structure of the second kind on the remaining $n - k$ labels ($b_{n-k}$ ways). We add up over all $k$. The product therefore counts ordered pairs of structures on a division of the labelled set into two parts.
5. Application: for $a_n = b_n = 1$ we have $\hat A(x) = \hat B(x) = e^x$. The product is $e^x \cdot e^x = e^{2x} = \sum_{n \ge 0} 2^n \frac{x^n}{n!}$, and by the formula from step 3 its coefficient is $c_n = \sum_{k=0}^{n} \binom{n}{k}$.
6. Two formal power series are equal exactly when they agree in all their coefficients, so $\sum_{k=0}^{n} \binom{n}{k} = 2^n$. Combinatorially: each of the $n$ labels goes into the first or the second part.

## Drugače: Na sliki

Draw a Dyck path as a mountain range: a rise is “/”, a fall is “\”. The path UDUUDD:

:::risba skica
opis: The Dyck path UDUUDD as a mountain range above the ground. The path goes through the points (0, 0), (1, 1), (2, 0), (3, 1), (4, 2), (5, 1), (6, 0). After the first rise and fall it returns to the ground for the first time at x = 2, and then comes the mountain range UUDD with its peak at height 2.
območje: -0,6; -0,8 .. 6,6; 2,8
enota: 40
črta: -0,4; 0 -> 6,4; 0 | siva
črta: 0; 0 -> 1; 1 -> 2; 0 -> 3; 1 -> 4; 2 -> 5; 1 -> 6; 0 | modra debelo
točka: 0; 0 | start | pod
točka: 2; 0 | first return | pod | oranžna
točka: 6; 0 | end | pod
napis: 0,5; 0,5 | U | nad levo
napis: 1,5; 0,5 | D | nad desno
napis: 2,5; 0,5 | U | nad levo
napis: 3,5; 1,5 | U | nad levo
napis: 4,5; 1,5 | D | nad desno
napis: 5,5; 0,5 | D | nad desno
podnapis: The path UDUUDD: the first return to the ground is after two steps
:::

You can see the decomposition at the first return to the ground straight away. The first “/” and the “\” where the range first touches the ground enclose the range $P_1$, raised by one level. To the right of it stands the range $P_2$. Here $P_1$ is empty and $P_2$ is UUDD.

You can draw the same picture for triangulations. A pentagon has $C_3 = 5$ triangulations: choose the vertex from which you draw both diagonals. Each of the five vertices gives one. For a hexagon there are already $14$; draw a few and check that the diagonals never cross.

## Drugače: Uporaba v stroki

**The stack in a compiler and sorting with a stack.** A computer keeps intermediate results and function calls on a stack: “push” is U, “pop” is D. You cannot take anything from an empty stack, so the path does not go below the ground. If you push the elements $1, 2, \dots, n$ onto a stack in order and pop them along the way, you can get exactly $C_n$ different orders at the output (Knuth); with three elements five out of six, and only $3, 1, 2$ cannot be reached. The same numbers count binary trees with $n$ nodes, that is, the possible parse trees of an expression with $n$ operators: for $n = 10$ the parser already has to distinguish $16\,796$ of them.

**Interleaving two processes.** The first process carries out $k$ steps, the second $n-k$, each in its own order, and the scheduler interleaves them in any way it likes. There are $\binom{n}{k}$ possible interleavings: you choose only which positions in the joint sequence go to the first process. This is exactly what the exponential product adds. The ordinary product, on the other hand, corresponds to sequential execution, first the first process, then the second, without interleaving. This is essential when verifying concurrent programs: just two processes with $10$ steps each have $\binom{20}{10} = 184\,756$ interleavings, and with longer processes there are so many that tools do not try them all but sample them or merge equivalent ones.

## Drugače: Bolj natančno

The generalised binomial theorem gives $\sqrt{1-4x} = \sum_{n \ge 0} \binom{1/2}{n}(-4x)^n$. For $n \ge 1$ we have $\binom{1/2}{n} = \frac{(-1)^{n-1}}{2^{2n-1}\,n}\binom{2n-2}{n-1}$ (in the numerator $\frac12 \cdot (-\frac12) \cdots (\frac32 - n)$ take out $2^{-n}$ and complete the product of odd numbers to a factorial), so the coefficient simplifies to $-\frac{2}{n}\binom{2n-2}{n-1}$. Therefore
$$\frac{1 - \sqrt{1-4x}}{2x} = \sum_{n \ge 1} \frac{1}{n}\binom{2n-2}{n-1} x^{n-1} = \sum_{m \ge 0} \frac{1}{m+1}\binom{2m}{m} x^m.$$

Formal power series form a ring; $\frac{1}{1-x}$ is the inverse of $1-x$ in this ring, not the sum of a convergent series. For exponential functions the “exponential formula” holds: if $\hat B(x)$ counts connected labelled structures, $e^{\hat B(x)}$ counts all the structures that are disjoint unions of connected ones.

## Preveri se

? Which statement is true for the exponential generating function of the sequence $(a_n)$?
- $a_n$ is the coefficient of $x^n$.
~ That is true for the ordinary generating function. For the exponential one, $a_n$ is the coefficient of $\frac{x^n}{n!}$.
+ $a_n$ is $n!$ times the coefficient of $x^n$.
- The sequence of all ones corresponds to $\frac{1}{1-x}$.
~ That is the ordinary generating function. The exponential one for all ones is $e^x$.
> $\hat A(x) = \sum a_n \frac{x^n}{n!}$, so the coefficient of $x^n$ equals $\frac{a_n}{n!}$, and $a_n = n! \cdot [x^n]$.

? Compare: (I) you divide $n$ identical tanks between two modules; (II) you divide $n$ numbered satellites between two orbits. Which choice of functions is right?
+ (I) ordinary, (II) exponential.
- (I) exponential, (II) ordinary.
~ The other way round: identical tanks are unlabelled, numbered satellites are labelled.
- Both ordinary, since both cases are a division into two parts.
~ The division is similar, but with the satellites you also choose *which* ones go into the first orbit. Only the exponential product gives this $\binom{n}{k}$.
> (I): $\frac{1}{(1-x)^2}$ gives $n+1$ divisions. (II): $e^x \cdot e^x = e^{2x}$ gives $2^n$ arrangements.

? From $C(x) = 1 + x\,C(x)^2$ a student writes $C(x) = \frac{1 + \sqrt{1-4x}}{2x}$. Where is the mistake?
- The equation should be $C(x) = 1 + C(x)^2$.
~ The factor $x$ is correct: it counts the added pair U…D. Without it the sizes of the parts do not add up correctly.
+ The wrong sign: with the plus the expression grows like $\frac{1}{x}$ as $x \to 0$ and is not a power series with $C_0 = 1$.
- There is no mistake, both solutions of the quadratic equation are equally good.
~ Algebraically both exist, but only one is a power series with $C(0) = 1$. Combinatorics picks that one.
> With the minus the numerator is $1 - (1 - 2x - \dots) = 2x + \dots$, so $C(0) = 1$.

? How many valid sequences are there with $6$ pairs of brackets?
- $924$
~ This is $\binom{12}{6}$, all the sequences with six “(” and six “)”, including those that “close” before they open.
- $154$
~ This is $\frac{1}{6}\binom{12}{6}$. The denominator is $n+1 = 7$, not $n$.
+ $132$
> $C_6 = \frac{1}{7}\binom{12}{6} = \frac{924}{7} = 132$.

? A telescope sends sequences of three measurements, each labelled A, B or C. The check requires an even number of labels A. How many sequences are allowed?
- $10$
~ This is what you get with the ordinary product ($8 + 2$): you count how many As there are, not where they are. The positions of the measurements are distinguishable.
- $13$
~ Half of $27$ is not an integer. There is one more even sequence than odd ones: $\frac{27+1}{2}$.
+ $14$
> $\frac{e^{3x}+e^x}{2}$ gives $\frac{3^3+1}{2} = 14$. By hand: without A $8$, with two As $3 \cdot 2 = 6$.

:::simboli
A | ordinary generating function of the sequence (aₙ) | A(x) = \sum_{n \ge 0} a_n x^n
\hat{A} | exponential generating function of the sequence (aₙ) | \hat A(x) = \sum_{n \ge 0} a_n \frac{x^n}{n!}
B | generating function of the sequence (bₙ)
x | formal variable | | | only a “peg” for the terms
a_n, a_k | term of the sequence (number of objects of size n) | | | aₖ for a first part of size k
b | term of the sequence (bₙ) | | | bₘ for a second part of size m
n | size of the object (index of the term)
k, m | sizes of the parts when combining | | | k + m = n
C_n, C_k, C_{n-1-k} | Catalan number | C_n = \sum_{k=0}^{n-1} C_k\, C_{n-1-k} | | check: Cₙ = (2n)! / (n! (n + 1)!)
C_0 | initial Catalan number | C_0 = 1
C | generating function of the Catalan numbers | C(x) = 1 + x\,C(x)^2
e | Euler's number | | | e ≈ 2{,}718
:::
