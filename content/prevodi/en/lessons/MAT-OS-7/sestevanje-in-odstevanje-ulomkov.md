---
izvirnik: 75b08d17246f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At swimming training Nika swims $\frac{1}{2}$ km in the morning and another $\frac{1}{3}$ km in the afternoon. How far did she swim that day?

At home, Grandma bakes a pie. At lunch the family eats $\frac{1}{2}$ of the pie, and in the evening another $\frac{1}{3}$. What fraction of the pie has disappeared?

The two stories look completely different: one is about a pool, the other about a pie. But the same calculation hides in both, $\frac{1}{2} + \frac{1}{3}$, and the same difficulty. Halves and thirds are pieces of different sizes, so we cannot simply count them.

If you can add or subtract two fractions with different denominators, you can solve both problems with one method. In sport you need it all the time: for training time, for part of a course or for how much of the match is still left. When the sum is greater than one whole, you get a **mixed number**, for example $1\frac{1}{2}$ hours of training.

## Razlaga

**First an example: Nika's day at the pool.** Imagine a kilometre as a strip. We cut it into $6$ equal pieces, sixths. Half of the strip is made up of $3$ such pieces, and a third of $2$:

| Part of training | Written as | In sixths |
|---|---|---|
| morning | $\frac{1}{2}$ km | $\frac{3}{6}$ km |
| afternoon | $\frac{1}{3}$ km | $\frac{2}{6}$ km |
| total | ? | $\frac{5}{6}$ km |

Once both parts are written in sixths, we simply count the pieces: $3 + 2 = 5$ sixths. Nika swam $\frac{5}{6}$ km. Grandma's family ate $\frac{5}{6}$ of the pie.

:::premisli
A classmate claims that the sum $\frac{1}{2} + \frac{1}{3}$ equals $\frac{2}{5}$, because he added the numerators and the denominators. How can you see without calculating that this cannot be right? Hint: compare with $\frac{1}{2}$.
---
$\frac{2}{5}$ is less than $\frac{1}{2}$, because $2 \cdot 2 < 5$. If you add something to a half, you cannot end up with less than a half. The correct result is $\frac{5}{6}$.
:::

**Why sixths?** We needed pieces into which both a half and a third can be cut with nothing left over. The number of pieces must therefore be a multiple of $2$ and $3$. The smallest such number is $v(2, 3) = 6$. We call this number a **common denominator**. $12$ or $18$ would also work, but the numbers would be larger and we would still have to simplify the result.

**First generalisation: equal denominators.** If the pieces are already the same size, we just count them. We add or subtract the numerators and the denominator stays:

$$\frac{a}{c} + \frac{b}{c} = \frac{a + b}{c}$$

$$\frac{a}{c} - \frac{b}{c} = \frac{a - b}{c}$$

For example, $\frac{2}{7} + \frac{3}{7} = \frac{5}{7}$. We do not add the denominators, because the denominator tells us the size of the pieces: sevenths stay sevenths.

**Second generalisation: different denominators.** We write Nika's calculation as a four-step method:

1. Find the lowest common multiple (LCM) of the denominators.
2. Write each fraction as an equivalent fraction with this denominator.
3. Add or subtract the numerators and copy the denominator.
4. Simplify the result if possible.

Subtraction works the same way: $\frac{1}{2} - \frac{1}{3} = \frac{3}{6} - \frac{2}{6} = \frac{1}{6}$.

**Mixed numbers.** The number $2\frac{3}{5}$ is the sum of a whole part and a fraction: $2 + \frac{3}{5}$. We convert it to an **improper fraction** (the numerator is greater than or equal to the denominator) by multiplying the whole part by the denominator and adding the numerator:

$$2\frac{3}{5} = \frac{2 \cdot 5 + 3}{5} = \frac{13}{5}$$

To go back, we divide with a remainder. For $\frac{17}{5}$ we have $17 = 3 \cdot 5 + 2$; the quotient $3$ is the whole part and the remainder $2$ is the new numerator: $\frac{17}{5} = 3\frac{2}{5}$.

**Calculating with mixed numbers.** You can choose one of two ways:

- Convert both numbers to improper fractions and calculate as above.
- Work with the whole parts and the fractions separately. If, in a subtraction, the fraction being subtracted is larger, you **borrow** one whole from the whole part. For example, $3\frac{3}{12} = 2\frac{15}{12}$, because $1 = \frac{12}{12}$.

:::premisli
Is $3\frac{1}{4} - 1\frac{5}{6}$ more or less than $2$? Predict without an exact calculation.
---
Less. First we subtract one whole: $3\frac{1}{4} - 1 = 2\frac{1}{4}$. Then we subtract another $\frac{5}{6}$, which is more than $\frac{1}{4}$, so we drop below $2$. The exact result is $1\frac{5}{12}$ (Example 3).
:::

In the simulation below (“Adding and subtracting fractions”) set $\frac{3}{4} + \frac{1}{6}$. Watch how many equal pieces both strips are divided into and how many pieces the result gets. Check that there are $v(4, 6) = 12$ pieces and that the sum is $\frac{11}{12}$.

## Rešeni primeri

### Example 1: a cycle race

The cyclist Matic covered $\frac{3}{8}$ of the course in the first hour of the race and $\frac{1}{4}$ of the course in the second hour. What fraction of the course did he cover in two hours?

**Podatki:** first hour $\frac{3}{8}$ of the course, second hour $\frac{1}{4}$ of the course
**Iščemo:** the total fraction of the course $x$

:::formula
$x = \frac{3}{8} + \frac{1}{4}$; we write both as equivalent fractions with the denominator $v(8, 4)$ (v is the lowest common multiple) and add the numerators.
:::

**Rešitev:**

1. The lowest common multiple is $v(8, 4) = 8$, because $8$ is already a multiple of $4$.
2. We only change the second fraction, multiplying its numerator and denominator by $2$: $\frac{1}{4} = \frac{1 \cdot 2}{4 \cdot 2} = \frac{2}{8}$.
3. We add the numerators: $\frac{3}{8} + \frac{2}{8} = \frac{5}{8}$.
4. The numbers $5$ and $8$ are coprime, so we cannot simplify the result.
5. Answer: Matic covered $\frac{5}{8}$ of the course in two hours.

### Example 2: two swimmers

At training Žan swam $\frac{5}{6}$ km, and Tim swam $\frac{1}{10}$ km less. How far did Tim swim?

**Podatki:** Žan $\frac{5}{6}$ km, Tim $\frac{1}{10}$ km less than Žan
**Iščemo:** Tim's distance $x$

:::formula
$x = \frac{5}{6} - \frac{1}{10}$; the common denominator is $v(6, 10)$.
:::

**Rešitev:**

1. “Less” means subtraction: $x = \frac{5}{6} - \frac{1}{10}$.
2. Since $6 = 2 \cdot 3$ and $10 = 2 \cdot 5$, we have $v(6, 10) = 2 \cdot 3 \cdot 5 = 30$.
3. We write equivalent fractions: $\frac{5}{6} = \frac{25}{30}$ (multiplying by $5$) and $\frac{1}{10} = \frac{3}{30}$ (multiplying by $3$).
4. We subtract the numerators: $\frac{25}{30} - \frac{3}{30} = \frac{22}{30}$.
5. We simplify by $D(22, 30) = 2$: $\frac{22}{30} = \frac{11}{15}$.
6. Answer: Tim swam $\frac{11}{15}$ km.

### Example 3: an orienteering race in three stages

A team has $3\frac{1}{4}$ hours available for an orienteering race with three stages. The first stage took them $1\frac{1}{2}$ hours and the second $\frac{1}{3}$ of an hour. How much time is left for the third stage? Give the result in hours and minutes as well.

**Podatki:** available $3\frac{1}{4}$ h, first stage $1\frac{1}{2}$ h, second stage $\frac{1}{3}$ h
**Iščemo:** the time $t$ left for the third stage

:::formula
$t = 3\frac{1}{4} - \left(1\frac{1}{2} + \frac{1}{3}\right)$
:::

**Rešitev:**

1. The time used. Since $v(2, 3) = 6$: $1\frac{1}{2} + \frac{1}{3} = 1\frac{3}{6} + \frac{2}{6} = 1\frac{5}{6}$ hours.
2. What remains is $3\frac{1}{4} - 1\frac{5}{6}$. We convert to improper fractions: $\frac{13}{4}$ and $\frac{11}{6}$.
3. The common denominator is $v(4, 6) = 12$: $\frac{13}{4} = \frac{39}{12}$ and $\frac{11}{6} = \frac{22}{12}$.
4. We subtract: $\frac{39}{12} - \frac{22}{12} = \frac{17}{12}$.
5. Back to a mixed number: $17 = 1 \cdot 12 + 5$, so $\frac{17}{12} = 1\frac{5}{12}$.
6. In minutes: $\frac{1}{12}$ of an hour is $5$ minutes, so $\frac{5}{12}$ of an hour is $5 \cdot 5 = 25$ minutes.
7. Check by the other way (whole parts separately): $3\frac{3}{12} - 1\frac{10}{12}$. Since $\frac{3}{12}$ is less than $\frac{10}{12}$, we borrow one whole: $2\frac{15}{12} - 1\frac{10}{12} = 1\frac{5}{12}$.
8. Answer: $1\frac{5}{12}$ hours are left for the third stage, that is $1$ hour and $25$ minutes.

### Example 4: your turn

A cyclist rode for $2\frac{2}{3}$ hours on Saturday and for $1\frac{3}{4}$ hours on Sunday. How long did she cycle on both days together?

**Podatki:** Saturday $2\frac{2}{3}$ h, Sunday $1\frac{3}{4}$ h
**Iščemo:** the total time $t$

:::formula
$t = 2\frac{2}{3} + 1\frac{3}{4}$; we write the improper fractions as equivalent fractions with the denominator $v(3, 4)$.
:::

**Rešitev:**

1. Improper fractions: $2\frac{2}{3} = \frac{8}{3}$ and $1\frac{3}{4} = \frac{7}{4}$.
2. The common denominator is $v(3, 4) = 12$: $\frac{8}{3} = \frac{32}{12}$ and $\frac{7}{4} = \frac{21}{12}$.
3. Add them yourself, write the result as a mixed number and then check:

:::premisli
What is $\frac{32}{12} + \frac{21}{12}$ as a mixed number? How many hours and minutes is that?
---
$\frac{53}{12} = 4\frac{5}{12}$, because $53 = 4 \cdot 12 + 5$. That is $4$ hours and $25$ minutes.
:::

## Pogoste napake

- **Adding the denominators.** “$\frac{1}{2} + \frac{1}{3} = \frac{2}{5}$.” The denominator tells you the size of the pieces. You are adding pieces, not their sizes, and $\frac{2}{5}$ is even less than $\frac{1}{2}$. Correction: first find a common denominator, $\frac{3}{6} + \frac{2}{6} = \frac{5}{6}$.
- **Only the denominator multiplied.** “I need twelfths, so $\frac{1}{4} = \frac{1}{12}$.” This gives you three times less than there was. Correction: multiply the numerator by the same number as the denominator, $\frac{1}{4} = \frac{3}{12}$.
- **A mixed number as a product.** “$2\frac{3}{5} = 2 \cdot \frac{3}{5} = \frac{6}{5}$.” Between the whole part and the fraction there is a hidden $+$, not $\cdot$. Correction: $2\frac{3}{5} = 2 + \frac{3}{5} = \frac{13}{5}$.
- **Subtracting the fractions the wrong way round.** For $4\frac{2}{6} - 2\frac{3}{6}$ a pupil says: “$\frac{2}{6} - \frac{3}{6}$ doesn't work, so I'll calculate $\frac{3}{6} - \frac{2}{6}$” and gets $2\frac{1}{6}$. But you have to subtract $\frac{3}{6}$, not $\frac{2}{6}$. Correction: borrow one whole, $3\frac{8}{6} - 2\frac{3}{6} = 1\frac{5}{6}$.
- **The borrowed whole also stays in the whole part.** “$4\frac{2}{6} = 4\frac{8}{6}$.” You added $\frac{6}{6} = 1$ to the fraction but took nothing from the whole part, so the number grew by $1$. Correction: when you borrow one whole, reduce the whole part by $1$, $4\frac{2}{6} = 3\frac{8}{6}$.

## Povzetek

- With equal denominators we add or subtract the numerators; the denominator stays.
- With different denominators we first write equivalent fractions with a common denominator (best of all, the LCM of the denominators).
- We always multiply the numerator and the denominator by the same number.
- A mixed number is a sum: $a\frac{b}{c} = a + \frac{b}{c} = \frac{a \cdot c + b}{c}$.
- With mixed numbers we convert to improper fractions or work with the whole parts and the fractions separately; when subtracting, we borrow one whole if necessary and reduce the whole part by $1$.
- We simplify the result, and write an improper fraction as a mixed number.

## Drugače: Z analogijo

In your wallet you have $2$ coins of $50$ cents and $3$ coins of $20$ cents. Do you have “$5$ coins of money”? The number of coins does not tell you how much money you have, because the coins are not worth the same. So you convert everything to cents: $2 \cdot 50 + 3 \cdot 20 = 160$ cents.

With fractions, the denominator is the type of coin and the numerator is the number of coins. Halves and thirds are different “coins”. Sixths are the common unit, much like cents. You may add the numerators only when all the pieces are of the same type.

The comparison has its limit: with money the common unit is always the cent, but with fractions you look for it anew each time, as the lowest common multiple of the denominators.

## Drugače: Iz vsakdanjega življenja

For baking you need $1\frac{1}{2}$ cups of flour for the dough and another $\frac{3}{4}$ of a cup for dusting. How much flour do you need altogether?

Use quarters: $1\frac{1}{2} = 1\frac{2}{4}$. Altogether that is $1\frac{2}{4} + \frac{3}{4} = 1\frac{5}{4} = 2\frac{1}{4}$ cups. Since $\frac{5}{4}$ is more than one whole, we carried $\frac{4}{4}$ over to the whole part.

It is similar with time: an hour and three quarters ($1\frac{3}{4}$ h) and another half an hour ($\frac{1}{2}$ h) is $1\frac{3}{4} + \frac{2}{4} = 1\frac{5}{4} = 2\frac{1}{4}$ h, that is $2$ hours and $15$ minutes.

## Drugače: Bolj natančno

Why can we multiply the numerator and the denominator by the same number without changing the value? Because this means multiplying the fraction by $1$ in the form $\frac{k}{k}$:

$$\frac{a}{b} = \frac{a}{b} \cdot \frac{k}{k} = \frac{a \cdot k}{b \cdot k}$$

Why can we add just the numerators when the denominators are equal? The fraction $\frac{a}{c}$ means $a$ pieces of size $\frac{1}{c}$. If we have $a$ pieces and another $b$ pieces of the same size, we have $a + b$ pieces of that size, that is $\frac{a + b}{c}$.

A common denominator does not have to be the lowest common multiple. We can also use the product of the denominators: $\frac{1}{4} + \frac{1}{6} = \frac{6}{24} + \frac{4}{24} = \frac{10}{24} = \frac{5}{12}$. The calculation is correct, but larger numbers need more simplifying. With the lowest common multiple ($12$) we reach the same result faster: $\frac{3}{12} + \frac{2}{12} = \frac{5}{12}$.

In general: $\frac{a}{b} + \frac{c}{d} = \frac{a \cdot d + c \cdot b}{b \cdot d}$. This formula always works, but the result often still has to be simplified.

## Preveri se

? The coach says: “You played for $1\frac{3}{4}$ hours in the match.” What does the mixed number $1\frac{3}{4}$ mean?
- $1 \cdot \frac{3}{4}$ hours, so $\frac{3}{4}$ of an hour
~ A mixed number is not a product. Between the whole part and the fraction there is a hidden $+$ sign.
+ $1 + \frac{3}{4}$ hours, so $1$ hour and $45$ minutes
- $1$ hour and $34$ minutes
~ You cannot read a fraction as minutes. A quarter of an hour is $15$ minutes, three quarters are $45$ minutes.
- $\frac{13}{4}$ hours
~ You just put the digits together. The correct conversion is $\frac{1 \cdot 4 + 3}{4} = \frac{7}{4}$.
> A mixed number is the sum of a whole part and a fraction: $1\frac{3}{4} = 1 + \frac{3}{4} = \frac{7}{4}$ hours. Three quarters of an hour are $3 \cdot 15 = 45$ minutes.

? At training they ran: Ana $\frac{1}{2} + \frac{1}{4}$ of a lap, Bor $\frac{2}{3}$ of a lap, Cene $\frac{1}{3} + \frac{1}{2}$ of a lap. Put them in order from the shortest to the longest distance.
+ Bor, Ana, Cene
- Ana, Cene, Bor
~ You get this order if you add the numerators and the denominators: Ana $\frac{2}{6}$, Cene $\frac{2}{5}$. The correct sums are $\frac{3}{4}$ and $\frac{5}{6}$.
- Cene, Ana, Bor
~ This is the order from the longest to the shortest distance, but the question asks for the opposite.
- Ana, Bor, Cene
~ $\frac{3}{4}$ and $\frac{2}{3}$ are close, but over a common denominator $\frac{9}{12} > \frac{8}{12}$, so Ana ran further than Bor.
> Ana: $\frac{3}{4} = \frac{9}{12}$, Bor: $\frac{2}{3} = \frac{8}{12}$, Cene: $\frac{5}{6} = \frac{10}{12}$. From the shortest distance: Bor, Ana, Cene.

? What happens if, in $\frac{1}{4} + \frac{1}{6}$, you take the denominator $24$ instead of the lowest common denominator $12$?
+ You get $\frac{10}{24}$, which simplifies to the same result $\frac{5}{12}$.
- The result will be wrong, because $24$ is not the lowest common multiple.
~ Any common multiple of the denominators works. The lowest one is just the most convenient, because the numbers are smaller.
- The result will be twice as large.
~ Writing equivalent fractions does not change their value, so the sum does not change either. Only the way it is written changes.
- You cannot do this, because $\frac{1}{6}$ cannot be written as an equivalent fraction with the denominator $24$.
~ It can: $24 : 6 = 4$, so $\frac{1}{6} = \frac{4}{24}$.
> $\frac{1}{4} = \frac{6}{24}$ and $\frac{1}{6} = \frac{4}{24}$, the sum is $\frac{10}{24} = \frac{5}{12}$. Every common denominator gives the right result; with the lowest one there is just less simplifying.

? At training a volleyball player practised serving for $\frac{3}{4}$ of an hour and attacking for $\frac{2}{3}$ of an hour. How long did she practise altogether?
- $\frac{5}{7}$ of an hour
~ You added the numerators and the denominators. You must first convert quarters and thirds to twelfths.
- $\frac{5}{12}$ of an hour
~ You multiplied only the denominators ($\frac{3}{12} + \frac{2}{12}$). You must multiply the numerators too: $\frac{9}{12}$ and $\frac{8}{12}$.
+ $1\frac{5}{12}$ hours
> $v(4, 3) = 12$, $\frac{3}{4} = \frac{9}{12}$ and $\frac{2}{3} = \frac{8}{12}$. The sum is $\frac{17}{12} = 1\frac{5}{12}$ hours, that is $1$ hour and $25$ minutes.

? A mountain running course is $4\frac{1}{3}$ km long. A runner has run $2\frac{1}{2}$ km. How far does he still have to go to the finish?
- $2\frac{1}{6}$ km
~ You swapped the fractions and calculated $\frac{3}{6} - \frac{2}{6}$. When the fraction being subtracted is larger, borrow one whole.
+ $1\frac{5}{6}$ km
- $2\frac{5}{6}$ km
~ You borrowed one whole ($\frac{8}{6}$), but you did not reduce the whole part $4$ to $3$. The result is too large by $1$.
- $1\frac{1}{6}$ km
~ You reduced the whole part, but still subtracted the fractions in the opposite order ($\frac{3}{6} - \frac{2}{6}$).
> $4\frac{1}{3} - 2\frac{1}{2} = 4\frac{2}{6} - 2\frac{3}{6} = 3\frac{8}{6} - 2\frac{3}{6} = 1\frac{5}{6}$ km. Check: $2\frac{3}{6} + 1\frac{5}{6} = 3\frac{8}{6} = 4\frac{2}{6}$.

:::simboli
a, b | numerators of the fractions | | | in a/b = a · k / (b · k), b is the denominator; in a mixed number, a is the whole part
c | common denominator | | | c ≠ 0; in a/b + c/d, c is a numerator
k | the number by which we multiply the numerator and the denominator | | | k ≠ 0
x | the fraction of the course we are looking for | | | in Example 2, Tim's distance
t | the time left for the third stage | | h | in Example 4, the total cycling time
v | lowest common multiple (LCM) of the denominators | | | lowest common denominator
:::
