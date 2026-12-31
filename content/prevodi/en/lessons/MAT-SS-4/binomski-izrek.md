---
izvirnik: 1332421e1721
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a tourist map of a city with a rectangular grid of streets (Manhattan in New York, for example), a museum lies $4$ blocks east and $4$ blocks north of a hotel. A block is the part of a street between two neighbouring junctions. Every shortest path to the museum is $8$ blocks long. How many different shortest paths are there?

Most people guess $8$ or $16$. The correct number is $70$. Even stranger is where the same number appears a second time: when you expand $(a+b)^8$ by multiplying, the coefficient in front of the term $a^4 b^4$ is exactly $70$. The map and the algebra are counting the same thing.

This is no coincidence. The binomial theorem tells you how to expand a power of a binomial $(a+b)^n$ in a single step, without seven multiplications one after another. You will need it for the probability of repeated trials, for approximate calculation of powers, and wherever we count “either – or” choices.

## Razlaga

**1. Counting paths on a map.** Take a smaller map: the museum $M$ is $3$ blocks east and $2$ blocks north of the hotel $H$. A shortest path always goes only east (V, from Slovenian *vzhod*) or north (S, from *sever*). Next to each junction we write how many shortest paths lead to it.

:::risba skica
opis: A grid of streets with 3 blocks towards the east and 2 blocks towards the north. The hotel H is at the bottom left, the museum M at the top right. Next to the junctions is the number of shortest paths from H. Bottom row: 1, 1, 1, 1. Middle row: 1, 2, 3, 4. Top row: 1, 3, 6, 10. At the museum it is 10.
območje: -1; -1 .. 4,5; 3
enota: 55
črta: 0; 0 -> 3; 0 | siva
črta: 0; 1 -> 3; 1 | siva
črta: 0; 2 -> 3; 2 | siva
črta: 0; 0 -> 0; 2 | siva
črta: 1; 0 -> 1; 2 | siva
črta: 2; 0 -> 2; 2 | siva
črta: 3; 0 -> 3; 2 | siva
točka: 0; 0 | 1 | nad desno
točka: 1; 0 | 1 | nad desno
točka: 2; 0 | 1 | nad desno
točka: 3; 0 | 1 | nad desno
točka: 0; 1 | 1 | nad desno
točka: 1; 1 | 2 | nad desno
točka: 2; 1 | 3 | nad desno
točka: 3; 1 | 4 | nad desno
točka: 0; 2 | 1 | nad desno
točka: 1; 2 | 3 | nad desno
točka: 2; 2 | 6 | nad desno
točka: 3; 2 | 10 | nad desno | oranžna
napis: 0; -0,5 | H (hotel) | pod
napis: 3,6; 2,5 | M (museum) | desno
:::

One path leads to a junction on the edge (only east or only north). You reach every other junction either from the west or from the south. So the number at a junction is the **sum of the numbers to its left and below it**: $3 + 3 = 6$, then $6 + 4 = 10$. $10$ paths lead to the museum.

Combinatorics gives the same number. The path to the museum has $5$ blocks, $2$ of them towards the north. Once we choose which $2$ of the $5$ steps go north, the path is determined. There are $C_5^2 = \binom{5}{2} = 10$ such choices.

**2. Pascal's triangle.** Turn the map so that the hotel is at the top. Junctions that are equally far from the hotel now line up in horizontal rows, and their numbers form **Pascal's triangle**. We count the rows from $0$: row $n$ corresponds to paths $n$ blocks long.

:::risba skica
opis: Pascal's triangle, rows 0 to 6. Row 0: 1. Row 1: 1, 1. Row 2: 1, 2, 1. Row 3: 1, 3, 3, 1. Row 4: 1, 4, 6, 4, 1. Row 5: 1, 5, 10, 10, 5, 1. Row 6: 1, 6, 15, 20, 15, 6, 1. Arrows show that 4 and 6 from row 4 add up to 10 in row 5.
območje: -1; -0,6 .. 13; 6,6
enota: 22
napis: 6; 6 | 1 | sredina
napis: 5; 5 | 1 | sredina
napis: 7; 5 | 1 | sredina
napis: 4; 4 | 1 | sredina
napis: 6; 4 | 2 | sredina
napis: 8; 4 | 1 | sredina
napis: 3; 3 | 1 | sredina
napis: 5; 3 | 3 | sredina
napis: 7; 3 | 3 | sredina
napis: 9; 3 | 1 | sredina
napis: 2; 2 | 1 | sredina
napis: 4; 2 | 4 | sredina | oranžna
napis: 6; 2 | 6 | sredina | oranžna
napis: 8; 2 | 4 | sredina
napis: 10; 2 | 1 | sredina
napis: 1; 1 | 1 | sredina
napis: 3; 1 | 5 | sredina
napis: 5; 1 | 10 | sredina | oranžna
napis: 7; 1 | 10 | sredina
napis: 9; 1 | 5 | sredina
napis: 11; 1 | 1 | sredina
napis: 0; 0 | 1 | sredina
napis: 2; 0 | 6 | sredina
napis: 4; 0 | 15 | sredina
napis: 6; 0 | 20 | sredina
napis: 8; 0 | 15 | sredina
napis: 10; 0 | 6 | sredina
napis: 12; 0 | 1 | sredina
puščica: 4,2; 1,7 -> 4,8; 1,35 | oranžna
puščica: 5,8; 1,7 -> 5,2; 1,35 | oranžna
:::

From the picture we read three rules:

- **The neighbour rule:** every inner number is the sum of the two neighbours above it ($4 + 6 = 10$). There are ones on the edge.
- **Symmetry:** a row reads the same from the left and from the right.
- **The sum of row** $n$ is $2^n$, since each of the $n$ steps has two possibilities: $1 + 6 + 15 + 20 + 15 + 6 + 1 = 64 = 2^6$.

:::premisli
Predict row $7$ without copying it from anywhere. What must its sum be?
---
$1, 7, 21, 35, 35, 21, 7, 1$ (for example $6 + 15 = 21$ and $15 + 20 = 35$). The sum is $2^7 = 128$, which is twice the sum of row $6$: every number in row $6$ contributes to two neighbours below.
:::

**3. From paths to brackets.** Why do the same numbers appear with powers? Look at $(V+S)^2 = (V+S)(V+S)$. From each bracket we take $V$ or $S$, exactly as we choose a direction on each block of the path:

$$(V+S)^2 = VV + VS + SV + SS = V^2 + 2VS + S^2$$

The terms $VS$ and $SV$ are two different paths that end at the same junction, so they add up to $2VS$. For $(a+b)^n$ we multiply $n$ brackets. We get the term $a^{n-k}b^k$ every time we take $b$ from $k$ brackets and $a$ from the others. There are $\binom{n}{k}$ such choices.

**4. Rules for higher powers.** From row $4$ of Pascal's triangle we can write down straight away:

$$(a+b)^4 = a^4 + 4a^3b + 6a^2b^2 + 4ab^3 + b^4$$

For every $n$:

- the expansion has $n + 1$ terms;
- the exponent of $a$ falls from $n$ to $0$, the exponent of $b$ rises from $0$ to $n$;
- in every term the sum of the exponents equals $n$;
- the coefficients are row $n$ of Pascal's triangle.

**5. The binomial theorem.** Now we write the rules with symbols. The **binomial coefficient** $\binom{n}{k}$ (read “$n$ choose $k$”) is the number of combinations $C_n^k = \frac{n!}{k!\,(n-k)!}$ from combinatorics and at the same time the $k$th number in row $n$ (counting from $0$):

$$(a+b)^n = \binom{n}{0}a^n + \binom{n}{1}a^{n-1}b + \binom{n}{2}a^{n-2}b^2 + \dots + \binom{n}{n}b^n$$

The term containing $\binom{n}{k}$ is the $(k+1)$th in order, so we call it the **general term**:

$$T_{k+1} = \binom{n}{k}a^{n-k}b^k$$

In symbols the neighbour rule is $\binom{n}{k} + \binom{n}{k+1} = \binom{n+1}{k+1}$, and the symmetry is $\binom{n}{k} = \binom{n}{n-k}$.

In the simulation below (“Combinations and the binomial coefficient”) set n = 5 and k = 2 and switch off “the order matters”: the simulation lists all $\binom{5}{2} = 10$ selections. Then set k = 3 and notice that there are $10$ again. This is the symmetry $\binom{5}{2} = \binom{5}{3}$ in Pascal's triangle: every selection of two letters also determines the three that are not selected.

**6. A binomial with a minus.** We write $(a-b)^n$ as $(a+(-b))^n$. With an odd power the minus stays, $(-b)^3 = -b^3$, with an even power it disappears, $(-b)^2 = b^2$, so the signs alternate:

$$(a-b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$$

:::premisli
What is the sum of all the coefficients in the expansion of $(x-1)^7$? Answer without expanding.
---
$0$. You get the sum of the coefficients by substituting $x = 1$, and $(1-1)^7 = 0$. The positive and negative coefficients cancel out exactly.
:::

## Rešeni primeri

### Example 1 (easier): paths through a city

A tourist goes from the station to a viewpoint $4$ blocks east and $2$ blocks north, always along a shortest path. How many such paths are there? Which coefficient in the expansion of $(V+S)^6$ counts them?

**Podatki:** $4$ steps east, $2$ steps north, in total $n = 6$
**Iščemo:** the number of shortest paths and the corresponding coefficient

:::formula
$T_{k+1} = \binom{n}{k}a^{n-k}b^k$, here $a = V$, $b = S$
:::

**Rešitev:**

1. The path is determined once we choose which $2$ of the $6$ steps go north, so $k = 2$.
2. $\binom{6}{2} = \frac{6 \cdot 5}{2} = 15$, which is also the number $15$ in row $6$ of Pascal's triangle.
3. In the expansion of $(V+S)^6$ this is the coefficient of the term $15V^4S^2$.
4. Answer: the tourist can choose from $15$ shortest paths; they are counted by the coefficient of $V^4S^2$.

### Example 2: a binomial with a minus

Expand $(x-2)^5$.

**Podatki:** binomial $x - 2$, so $a = x$, $b = -2$; exponent $n = 5$
**Iščemo:** the expansion of the power

:::formula
$(a+b)^5 = a^5 + 5a^4b + 10a^3b^2 + 10a^2b^3 + 5ab^4 + b^5$
:::

**Rešitev:**

1. The coefficients from row $5$: $1, 5, 10, 10, 5, 1$.
2. The powers of $b = -2$: $1$; $-2$; $4$; $-8$; $16$; $-32$ (an odd power is negative).
3. We multiply in order: $5 \cdot (-2) = -10$, $10 \cdot 4 = 40$, $10 \cdot (-8) = -80$, $5 \cdot 16 = 80$.
4. Answer: $(x-2)^5 = x^5 - 10x^4 + 40x^3 - 80x^2 + 80x - 32$.

Check: for $x = 1$ the left-hand side is $(-1)^5 = -1$, and the right-hand side is $1 - 10 + 40 - 80 + 80 - 32 = -1$.

### Example 3 (harder): the term without $x$

In the expansion of $\left(x^2 - \frac{2}{x}\right)^6$ find the term that does not contain $x$, and the coefficient of $x^3$.

**Podatki:** $a = x^2$, $b = -\frac{2}{x}$, $n = 6$
**Iščemo:** the term without $x$ and the coefficient of $x^3$

:::formula
$T_{k+1} = \binom{6}{k}(x^2)^{6-k}\left(-\frac{2}{x}\right)^k = \binom{6}{k}(-2)^k x^{12-3k}$
:::

**Rešitev:**

1. We simplify the general term: $(x^2)^{6-k} = x^{12-2k}$ and $\frac{1}{x^k} = x^{-k}$, together $x^{12-3k}$.
2. The term without $x$ has exponent $0$: $12 - 3k = 0$, so $k = 4$.
3. $T_5 = \binom{6}{4}(-2)^4 = 15 \cdot 16 = 240$. The sign is positive because the power is even.
4. For $x^3$: $12 - 3k = 3$, so $k = 3$ and the coefficient is $\binom{6}{3}(-2)^3 = 20 \cdot (-8) = -160$.
5. Answer: the term without $x$ is the fifth term, $240$; the coefficient of $x^3$ is $-160$.

### Example 4: your turn

Find the coefficient of $x^3$ in the expansion of $(2x-1)^5$.

**Podatki:** $a = 2x$, $b = -1$, $n = 5$
**Iščemo:** the coefficient of $x^3$

:::formula
$T_{k+1} = \binom{5}{k}(2x)^{5-k}(-1)^k$
:::

**Rešitev:**

1. The power $x^3$ comes from $(2x)^{3}$, so $5 - k = 3$ and $k = 2$.
2. The whole power $(2x)^3 = 8x^3$ goes into the coefficient, not only $x^3$.
3. Calculate $\binom{5}{2} \cdot 2^3 \cdot (-1)^2$ yourself, then check:

:::premisli
What is the coefficient of $x^3$?
---
$\binom{5}{2} \cdot 8 \cdot 1 = 10 \cdot 8 = 80$. The sign is positive because $(-1)^2 = 1$.
:::

## Pogoste napake

- **“The power is shared out.”** Writing $(a+b)^3 = a^3 + b^3$ is wrong: it leaves out all the mixed terms, that is, all the paths that turn. Correct: the expansion has $n + 1$ terms.
- **The number in front of the variable is left without its power.** For $(2x-1)^5$ someone takes $(2x)^3$ as $2x^3$ and gets $20$ instead of $80$. You raise the whole term to the power, including the number and the sign.
- **A minus only on the last term.** For $(a-b)^n$ all the terms with an odd power of $b$ are negative, not only the last one. Use $(a+(-b))^n$ to help you.
- **The wrong row or the wrong term.** The row $1, 4, 6, 4, 1$ is row $4$, not $5$, because we count from $0$. The term with $\binom{n}{k}$ is the $(k+1)$th: the term without $x$ in Example 3 is the fifth, although $k = 4$.
- **The coefficient is only the binomial coefficient.** For $(x+3)^5$ the coefficient of $x^3$ is not $\binom{5}{2} = 10$ but $10 \cdot 3^2 = 90$: the power of the second term goes with it.

## Povzetek

- **Pascal's triangle**: the edges are $1$, an inner number is the sum of the neighbours above it.
- Row $n$ (counting from $0$) has the sum $2^n$.

The **binomial coefficient** is the $k$th number in row $n$:

$$\binom{n}{k} = C_n^k = \frac{n!}{k!\,(n-k)!}$$

**Binomial theorem:**

$$(a+b)^n = \binom{n}{0}a^n + \dots + \binom{n}{n}b^n$$

- The second term is $\binom{n}{1}a^{n-1}b$; there are $n + 1$ terms in total.
- The exponents of $a$ fall, those of $b$ rise, and their sum is always $n$.

**General term:**

$$T_{k+1} = \binom{n}{k}a^{n-k}b^k$$

- For the term with $x^m$ set the exponent equal to $m$ and calculate $k$.
- For $(a-b)^n$ the signs alternate.
- Raise the whole term to the power, including the number.

## Ponovitev

**Formule**
- $\binom{n}{k} = \frac{n!}{k!\,(n-k)!}$ (learn by heart)
- $(a+b)^n = \binom{n}{0}a^n + \dots + \binom{n}{n}b^n$ (learn by heart)
- $T_{k+1} = \binom{n}{k}a^{n-k}b^k$ (learn by heart)
- $\binom{n}{k} + \binom{n}{k+1} = \binom{n+1}{k+1}$ (learn by heart)

**Postopek**
1. Write the general term $T_{k+1}$; take $a$ and $b$ together with their numbers and signs.
2. Work out the powers and collect the exponent of $x$.
3. Set the exponent equal to the required $m$ and calculate $k$.
4. Substitute $k$ and calculate the coefficient, together with the power of the number.

**Pazi na**
- For $n \ge 2$, in general $(a+b)^n \ne a^n + b^n$: the expansion has $n + 1$ terms.
- Raise the whole term to the power: $(2x)^3 = 8x^3$; for $(a-b)^n$ write $(a+(-b))^n$.
- The term with $\binom{n}{k}$ is the $(k+1)$th, and we count rows from $0$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Use the binomial theorem to calculate $(1+\sqrt{2})^4$ and write the result in the form $a + b\sqrt{2}$, where $a$ and $b$ are integers.

**Rešitev:**

1. The coefficients from row $4$ of Pascal's triangle are $1, 4, 6, 4, 1$, so $(1+\sqrt{2})^4 = 1 + 4\sqrt{2} + 6(\sqrt{2})^2 + 4(\sqrt{2})^3 + (\sqrt{2})^4$.
2. Powers: $(\sqrt{2})^2 = 2$, $(\sqrt{2})^3 = 2\sqrt{2}$, $(\sqrt{2})^4 = 4$, so we get $1 + 4\sqrt{2} + 12 + 8\sqrt{2} + 4$.
3. Answer: $(1+\sqrt{2})^4 = 17 + 12\sqrt{2}$.

**Točkovanje:** 1 mark for the expansion with the coefficients $1, 4, 6, 4, 1$, 1 mark for correctly calculated powers of $\sqrt{2}$, 1 mark for the final result $17 + 12\sqrt{2}$.

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

In the expansion of the power $(1 + 2x)^n$, where $n$ is a natural number, the coefficient of $x^2$ equals $112$.

a) Calculate $n$. (3 marks)
b) State how many terms the expansion has and calculate its middle term. (2 marks)
c) Calculate the sum of all the coefficients of the expansion. (2 marks)

**Rešitev:**

1. a) The general term is $T_{k+1} = \binom{n}{k} \cdot 1^{n-k} \cdot (2x)^k = \binom{n}{k} 2^k x^k$. For $x^2$ we have $k = 2$, and the coefficient is $\binom{n}{2} \cdot 2^2$.
2. a) From $4 \cdot \frac{n(n-1)}{2} = 112$ we get $n(n-1) = 56$, or $n^2 - n - 56 = 0$, so $(n-8)(n+7) = 0$.
3. a) The solution $n = -7$ is not a natural number, so $n = 8$.
4. b) The expansion has $n + 1 = 9$ terms; the middle one is the fifth term, so $k = 4$.
5. b) $T_5 = \binom{8}{4}(2x)^4 = 70 \cdot 16x^4 = 1120x^4$.
6. c) We get the sum of the coefficients by substituting $x = 1$: $(1 + 2 \cdot 1)^8 = 3^8 = 6561$.
7. Answer: a) $n = 8$, b) the expansion has $9$ terms and the middle term is $1120x^4$, c) the sum of the coefficients is $6561$.

**Točkovanje:** a) 1 mark for the coefficient of $x^2$ in the form $\binom{n}{2} \cdot 2^2$, 1 mark for the equation $n^2 - n - 56 = 0$, 1 mark for $n = 8$ with a justification of why $n = -7$ is not possible; b) 1 mark for $9$ terms and for finding that the middle one is the fifth term ($k = 4$), 1 mark for $1120x^4$; c) 1 mark for substituting $x = 1$, 1 mark for $6561$.

### Oral question 1

:::premisli
State the binomial theorem for the power $(a+b)^n$ and write its general term.
---
For every natural number $n$ we have $(a+b)^n = \binom{n}{0}a^n + \binom{n}{1}a^{n-1}b + \dots + \binom{n}{n}b^n$. The expansion has $n + 1$ terms, the exponent of $a$ falls from $n$ to $0$, the exponent of $b$ rises from $0$ to $n$, and the sum of the exponents in each term is $n$. The coefficients are the binomial coefficients $\binom{n}{k} = \frac{n!}{k!\,(n-k)!}$, which form row $n$ of Pascal's triangle. The general, $(k+1)$th term is $T_{k+1} = \binom{n}{k}a^{n-k}b^k$.
:::

### Oral question 2

:::premisli
Justify why the coefficient of $a^{n-k}b^k$ in the expansion of $(a+b)^n$ equals $\binom{n}{k}$.
---
The power $(a+b)^n$ is the product of $n$ equal brackets $(a+b)$. When multiplying, we take either $a$ or $b$ from each bracket and multiply the terms we have taken. We get the product $a^{n-k}b^k$ exactly when we take $b$ from $k$ brackets and $a$ from the remaining $n - k$. These $k$ brackets can be chosen from $n$ in $\binom{n}{k}$ ways, so $\binom{n}{k}$ equal products add up to the coefficient $\binom{n}{k}$.
:::

### Oral question 3

:::premisli
Describe how to build Pascal's triangle, and explain why the sum of the numbers in row $n$ equals $2^n$.
---
At the top of the triangle, in row $0$, there is $1$, and on the edges of every row there are ones. Every inner number is the sum of the two neighbouring numbers above it, which we write as $\binom{n}{k} + \binom{n}{k+1} = \binom{n+1}{k+1}$. Row $n$ contains the binomial coefficients $\binom{n}{0}, \binom{n}{1}, \dots, \binom{n}{n}$. If we substitute $a = b = 1$ into the binomial theorem, we get $\binom{n}{0} + \binom{n}{1} + \dots + \binom{n}{n} = (1+1)^n = 2^n$.
:::

## Drugače: Z analogijo

The expansion of $(a+b)^n$ is like putting together lunch in a canteen with $n$ counters. At each counter you take one of two dishes, $a$ or $b$. When the tray reaches the till, the cashier does not look at the order, only at how many portions of $b$ you have. There are as many trays with $k$ portions of $b$ as there are ways to choose $k$ counters out of $n$, that is $\binom{n}{k}$. The sum of all the trays, sorted by the number of portions of $b$, is exactly the expansion of $(a+b)^n$.

If the dish $b$ is “negative” (for example, a refund coupon), every pair of coupons gives a plus again. That is why the signs alternate for $(a-b)^n$.

## Drugače: Iz vsakdanjega življenja

On a train journey you have $5$ stations where you change trains, and at each you choose an express or a regional train. There are $2^5 = 32$ combinations in total, which is the sum of row $5$: $1 + 5 + 10 + 10 + 5 + 1$. You can choose exactly $2$ express trains in $\binom{5}{2} = 10$ ways.

A nice side effect: $11^2 = 121$, $11^3 = 1331$ and $11^4 = 14641$. These are rows of Pascal's triangle, because $11 = 10 + 1$ and $(10+1)^4 = 1 \cdot 10^4 + 4 \cdot 10^3 + 6 \cdot 10^2 + 4 \cdot 10 + 1$. With $11^5$ it breaks down, because row $5$ contains the two-digit number $10$ and its 1 is carried over to the next place.

## Preveri se

? The drawing shows part of a city map; next to the junctions are numbers calculated with the neighbour rule. What does the number $6$ at the junction $C$ mean?
:::risba skica
opis: A grid of streets, 2 by 2 blocks. The hotel H is at the bottom left, the junction C at the top right. Bottom row: 1, 1, 1. Middle row: 1, 2, 3. Top row: 1, 3, 6. At C it is 6.
območje: -1; -1 .. 3,5; 3
enota: 60
črta: 0; 0 -> 2; 0 | siva
črta: 0; 1 -> 2; 1 | siva
črta: 0; 2 -> 2; 2 | siva
črta: 0; 0 -> 0; 2 | siva
črta: 1; 0 -> 1; 2 | siva
črta: 2; 0 -> 2; 2 | siva
točka: 0; 0 | 1 | nad desno
točka: 1; 0 | 1 | nad desno
točka: 2; 0 | 1 | nad desno
točka: 0; 1 | 1 | nad desno
točka: 1; 1 | 2 | nad desno
točka: 2; 1 | 3 | nad desno
točka: 0; 2 | 1 | nad desno
točka: 1; 2 | 3 | nad desno
točka: 2; 2 | 6 | nad desno
napis: 0; -0,5 | H | pod
napis: 2,6; 2,5 | C | desno
:::
- The number of blocks you walk from $H$ to $C$.
~ You walk $4$ blocks to $C$. The number $6$ counts paths, not steps.
+ The number of shortest paths from $H$ to $C$, that is $\binom{4}{2}$.
- The number of junctions you pass from $H$ to $C$.
~ Every shortest path passes the same number of junctions. The number at a junction is the sum of the numbers to its left and below it, so it counts paths.
> The path to $C$ has $4$ steps, $2$ of them north: $\binom{4}{2} = 6$. This is also the coefficient of $a^2b^2$ in $(a+b)^4$.

? Put the steps for finding the term without $x$ in the expansion of $\left(x + \frac{1}{x^2}\right)^9$ in order.
1. Write the general term $\binom{9}{k}x^{9-k}\left(\frac{1}{x^2}\right)^k$.
2. Combine the powers: $x^{9-3k}$.
3. Set the exponent equal to $0$ and calculate $k = 3$.
4. Substitute $k$ into the general term and calculate the coefficient.
> First the general term, then the combined exponent of $x$; from the condition “exponent $0$” you get $k$, and only at the end the number $\binom{9}{3} = 84$.

? What happens to the expansion of $(a+b)^6$ if we replace $b$ with $-b$?
- All the terms become negative.
~ With an even power the minus disappears, $(-b)^2 = b^2$, so the terms with $b^0$, $b^2$, $b^4$, $b^6$ stay the same.
- Only the sign of the last term changes.
~ The last term is $(-b)^6 = b^6$, so it stays the same. The terms with an odd power of $b$ change sign.
+ The absolute values of the coefficients stay the same, and the terms with an odd power of $b$ change sign.
> $(a-b)^6 = a^6 - 6a^5b + 15a^4b^2 - 20a^3b^3 + 15a^2b^4 - 6ab^5 + b^6$: the signs alternate.

? (no calculator) What is the coefficient of $x^3$ in the expansion of $(x+3)^5$?
= 90 | 0
~ 10 | That is only $\binom{5}{2}$. The coefficient also contains $3^2 = 9$.
~ 30 | The number $3$ must be squared: the term is $\binom{5}{2}x^3 \cdot 3^2$.
~ 270 | You took $k = 3$. For $x^3$ the power of the second term is $5 - 3 = 2$.
> $x^3$ means $5 - k = 3$, so $k = 2$: $\binom{5}{2} \cdot 3^2 = 10 \cdot 9 = 90$.

? Calculate the term without $x$ in the expansion of $\left(2x - \frac{1}{x}\right)^6$.
= -160 | 0
~ 160 | For $k = 3$ we have $(-1)^3 = -1$, so the term is negative.
~ 20 | You forgot the power $2^3 = 8$ and the sign: you raise the whole term $2x$ to the power.
~ -20 | You forgot that you raise the $2$ in $2x$ to the power: $(2x)^3 = 8x^3$.
> The general term is $\binom{6}{k}2^{6-k}(-1)^k x^{6-2k}$; $6 - 2k = 0$ gives $k = 3$, and the term is $20 \cdot 8 \cdot (-1) = -160$.

<<RACUN
vrednost: factorial(8)/(factorial(4)*factorial(4)) | 70
vrednost: factorial(5)/(factorial(2)*factorial(3)) | 10
vrednost: 1+6+15+20+15+6+1 | 64
enako: (V+S)^2 | V^2+2*V*S+S^2
enako: (a+b)^4 | a^4+4*a^3*b+6*a^2*b^2+4*a*b^3+b^4
enako: (a-b)^3 | a^3-3*a^2*b+3*a*b^2-b^3
vrednost: 6*5/2 | 15
enako: (x-2)^5 | x^5-10*x^4+40*x^3-80*x^2+80*x-32
enako: (x^2-2/x)^6 | x^12-12*x^9+60*x^6-160*x^3+240-192/x^3+64/x^6
vrednost: 10*2^3*(-1)^2 | 80
vrednost: 10*3^2 | 90
vrednost: factorial(9)/(factorial(3)*factorial(6)) | 84
vrednost: 20*2^3*(-1)^3 | -160
vrednost: 11^4 | 14641
vrednost: (1+sqrt(2))^4 | 17+12*sqrt(2)
resi: 4*n*(n-1)/2=112 | n | -7, 8
vrednost: factorial(8)/(factorial(2)*factorial(6))*2^2 | 112
vrednost: factorial(8)/(factorial(4)*factorial(4))*2^4 | 1120
vrednost: 3^8 | 6561
>>

:::simboli
a, b | terms of the binomial | | | in the examples e.g. $a = x$, $b = -2$
n | exponent of the power (row number) | | | we count rows from $0$
k | number of times the second term $b$ is chosen | | | $0 \le k \le n$
C_n | binomial coefficient $\binom{n}{k}$ (“$n$ choose $k$”), number of combinations $C_n^k$ | C_n^k = \binom{n}{k} = \frac{n!}{k!\,(n-k)!} | | the $k$th number in row $n$
T_{k+1} | general ($(k+1)$th) term of the expansion | T_{k+1} = \binom{n}{k}a^{n-k}b^k | |
V | a step east | | | on the map
S | a step north | | | on the map
x | variable | | |
:::
