---
izvirnik: 4aa7096327f0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tilen is stacking wooden blocks to make stairs for a model house. The first step is one block, the second a column of two blocks, the third of three … For $10$ steps he used $55$ blocks. “For $20$ steps I will need twice as many, so $110$ blocks,” he tells a classmate. Is he right?

There is no need to guess. You get the answer with a single calculation once you know two kinds of sequence that you meet in every workshop. In an **arithmetic** sequence you get the next term by always adding the same number: each step has one more block, each row of roof tiles has two more. In a **geometric** sequence you always multiply by the same number: a board that you saw in half each time gets shorter by half each time. For both kinds you will be able to calculate any term and the sum of the first $n$ terms without adding the terms one by one.

## Razlaga

**1. Two sequences in a table.** Both sequences start with $2$. The first increases by $3$ each time, the second is multiplied by $3$ each time:

| $n$ | we add $3$ | we multiply by $3$ |
|---|---|---|
| 1 | $2$ | $2$ |
| 2 | $5$ | $6$ |
| 3 | $8$ | $18$ |
| 4 | $11$ | $54$ |
| 5 | $14$ | $162$ |

The first grows steadily, the second faster and faster.

*Preveri:* what is the sixth term in each column? *(Odgovor: $17$ and $486$.)*

**2. Arithmetic sequence.** A sequence is **arithmetic** if the difference between two consecutive terms is always the same. This constant difference is called the **common difference** and is denoted by $d$:

$$a_{n+1} - a_n = d.$$

*Preveri:* what is the common difference of the sequence $10, 7, 4, 1, \ldots$? *(Odgovor: $d = -3$; the common difference can be negative.)*

**3. The general term of an arithmetic sequence.** From $a_1$ to $a_n$ we take $n - 1$ steps, and each brings $d$. So the general term is

$$a_n = a_1 + (n-1)\,d.$$

If $d > 0$, the sequence is strictly increasing, if $d < 0$, strictly decreasing, and for $d = 0$ it is constant.

:::premisli
The sequence is $3, 7, 11, \ldots$ A classmate calculates $a_{10} = 3 + 10 \cdot 4 = 43$. Where is the mistake, and what is $a_{10}$ really?
---
$d = 4$, $a_{10} = 3 + 9 \cdot 4 = 39$. From the first to the tenth term there are only $9$ steps: we already have the first term, and we add the common difference for each following term.
:::

**4. The sum of an arithmetic sequence.** We denote the **sum of the first $n$ terms** by $S_n$: $S_n = a_1 + a_2 + \ldots + a_n$. The young Gauss is said to have added up $1 + 2 + \ldots + 100$ in a few minutes. Below the sum he wrote the same sum in reverse order and added the numbers standing one below the other: $1 + 100$, $2 + 99$, $3 + 98$ … Each pair gives $101$, and there are $100$ pairs. Since every number appears twice in the calculation, this is double the sum. So the sum is $\dfrac{100 \cdot 101}{2} = 5050$.

The same reasoning holds for every arithmetic sequence, because from pair to pair the first term increases by $d$ and the second decreases by $d$, so each of the $n$ pairs has the sum $a_1 + a_n$:

$$S_n = \frac{n}{2}\,(a_1 + a_n) = \frac{n}{2}\,\bigl(2a_1 + (n-1)\,d\bigr).$$

*Preveri:* how many blocks does Tilen need for $20$ steps? *(Odgovor: $\frac{20}{2}(1 + 20) = 210$, almost four times as many as for $10$ steps. Tilen is wrong: each of the new steps has more blocks than any of the first ten.)*

**5. Geometric sequence.** A sequence with non-zero terms is **geometric** if the ratio of two consecutive terms is always the same. This constant number is called the **common ratio** and is denoted by $q$:

$$\frac{a_{n+1}}{a_n} = q.$$

*Preveri:* the remaining pieces of a board that you saw in half each time measure $96$, $48$, $24$ … centimetres. What is $q$? *(Odgovor: $q = \frac{1}{2}$.)*

From $a_1$ to $a_n$ we again take $n - 1$ steps, except that each step means multiplying by $q$:

$$a_n = a_1 \cdot q^{\,n-1}.$$

For $a_1 > 0$ the sequence is strictly increasing when $q > 1$, strictly decreasing when $0 < q < 1$, and constant when $q = 1$. For $q < 0$ the terms alternate in sign, so the sequence is not monotonic. Such a sequence is called **alternating**.

:::premisli
The sequences $2, 4, 6, \ldots$ and $2, 4, 8, \ldots$ start in the same way. Predict the tenth term of each.
---
The first is arithmetic with $d = 2$: $a_{10} = 2 + 9 \cdot 2 = 20$. The second is geometric with $q = 2$: $a_{10} = 2 \cdot 2^9 = 1024$. For $a_1 > 0$ and $q > 1$ a geometric sequence sooner or later overtakes every arithmetic one.
:::

**6. The sum of a geometric sequence.** We multiply the sum $S_n = a_1 + a_1 q + \ldots + a_1 q^{n-1}$ by $q$: $q S_n = a_1 q + a_1 q^2 + \ldots + a_1 q^n$. The two sums have all their terms in common except $a_1$ and $a_1 q^n$, so subtracting leaves $S_n - q S_n = a_1 - a_1 q^n$. For $q \ne 1$ we take out $S_n$ as a common factor, divide by $1 - q$ and multiply the numerator and denominator by $-1$:

$$S_n = a_1 \cdot \frac{q^n - 1}{q - 1}.$$

For $q = 1$ all the terms are equal to $a_1$, so $S_n = n \cdot a_1$.

*Preveri:* what is $1 + 2 + 4 + 8 + 16$ by the formula? *(Odgovor: $\frac{2^5 - 1}{2 - 1} = 31$.)*

In the simulation below (“Arithmetic and geometric sequence”) compare the graphs of the two kinds of sequence. Your task: for the arithmetic sequence check that the points $(n, a_n)$ lie on one line; for a geometric sequence with a common ratio greater than $1$ notice that the gaps between neighbouring points keep getting larger.

**7. A sequence from a pattern.** In a “continue the sequence” question we look for a rule that all the given terms satisfy. From a few examples we infer a general rule: this is called **inductive reasoning**. These questions, taken in order, help:

1. Are the differences of neighbouring terms equal (arithmetic sequence)? Are the ratios equal (geometric)?
2. If not, do the differences themselves form a simple sequence? For $1, 4, 9, 16, \ldots$ the differences are $3, 5, 7$: each is larger by $2$, so the next difference is $9$ and the next term is $25$.
3. Is a term connected with its index $n$ or with a known sequence (squares, powers)? The terms $1, 4, 9, 16$ are squares: $a_n = n^2$. The terms $4, 10, 28, 82$ are $1$ more than the powers of $3$: $a_n = 3^n + 1$, and the next term is $244$.
4. **Check your conjecture for the general term against all the given terms.** Only then does the generalisation make sense.

A few given terms do not determine a sequence uniquely. You can continue the sequence $1, 2, 4, \ldots$ with $8$ (doubling) or with $7$ (differences $1, 2, 3$). So write down the rule you used. A formula obtained by inductive reasoning is only a conjecture. That it holds for every $n$ still has to be proved, for example by mathematical induction.

*Preveri:* continue the sequence $1, 3, 7, 15, 31, \ldots$ and write the general term. *(Odgovor: $63$; each term is $1$ less than a power of $2$, $a_n = 2^n - 1$.)*

## Rešeni primeri

### Example 1 (easier)

An arithmetic sequence has first term $a_1 = 5$ and common difference $d = 3$. Calculate the twentieth term and the sum of the first twenty terms.

**Podatki:** $a_1 = 5$, $d = 3$, $n = 20$
**Iščemo:** the term $a_{20}$ and the sum $S_{20}$

:::formula
$a_n = a_1 + (n-1)\,d$, $\quad S_n = \dfrac{n}{2}\,(a_1 + a_n)$
:::

**Rešitev:**

1. There are $19$ steps to the twentieth term: $a_{20} = 5 + 19 \cdot 3 = 62$.
2. The sum by Gauss's reasoning, since we know the first and last terms: $S_{20} = \dfrac{20}{2} \cdot (5 + 62) = 10 \cdot 67 = 670$.
3. Answer: the twentieth term is $62$, the sum of the first twenty terms is $670$.

### Example 2 (medium)

A geometric sequence has first term $a_1 = 3$ and common ratio $q = 2$. Calculate the eighth term and the sum of the first eight terms.

**Podatki:** $a_1 = 3$, $q = 2$, $n = 8$
**Iščemo:** the term $a_8$ and the sum $S_8$

:::formula
$a_n = a_1 \cdot q^{\,n-1}$, $\quad S_n = a_1 \cdot \dfrac{q^n - 1}{q - 1}$
:::

**Rešitev:**

1. There are $7$ multiplications by $2$ to the eighth term: $a_8 = 3 \cdot 2^7 = 3 \cdot 128 = 384$.
2. Since $q \ne 1$, we use the formula for a geometric sum: $S_8 = 3 \cdot \dfrac{2^8 - 1}{2 - 1} = 3 \cdot 255 = 765$.
3. Does it make sense? The sum is slightly less than double the last term, which is to be expected for $q = 2$, since each term is greater than the sum of all the previous ones.
4. Answer: the eighth term is $384$, the sum of the first eight terms is $765$.

### Example 3 (harder)

A roofer is laying tiles on a trapezium-shaped roof. There are $18$ tiles in the top row, and each row further down has $2$ more than the one before. The roofer used exactly $740$ tiles for the roof. How many rows does the roof have, and how many tiles are in the bottom row?

**Podatki:** $a_1 = 18$, $d = 2$, $S_n = 740$
**Iščemo:** the number of rows $n$ and the number of tiles in the bottom row $a_n$

:::formula
$S_n = \dfrac{n}{2}\,\bigl(2a_1 + (n-1)\,d\bigr)$, $\quad a_n = a_1 + (n-1)\,d$
:::

**Rešitev:**

1. The numbers of tiles in the rows form an arithmetic sequence, because they increase by the same number each time.
2. The unknown is $n$, so we use the form of the sum without $a_n$: $740 = \dfrac{n}{2}\,\bigl(36 + 2(n-1)\bigr) = n\,(n + 17)$.
3. We get the quadratic equation $n^2 + 17n - 740 = 0$.
4. Discriminant: $D = 17^2 + 4 \cdot 740 = 289 + 2960 = 3249 = 57^2$.
5. The solutions are $n = \dfrac{-17 + 57}{2} = 20$ and $n = \dfrac{-17 - 57}{2} = -37$. The number of rows is a natural number, so $n = 20$.
6. Bottom row: $a_{20} = 18 + 19 \cdot 2 = 56$. Check: $\dfrac{20}{2} \cdot (18 + 56) = 740$.
7. Answer: the roof has $20$ rows, and there are $56$ tiles in the bottom row.

### Example 4: continue and generalise

A sequence starts with the terms $2, 6, 12, 20, 30, \ldots$ Continue it with two terms, guess the general term and find which term of the sequence equals $420$.

**Podatki:** $a_1 = 2$, $a_2 = 6$, $a_3 = 12$, $a_4 = 20$, $a_5 = 30$, $a_n = 420$
**Iščemo:** $a_6$, $a_7$, the general term $a_n$ and the index $n$ of the term $420$

:::formula
The differences of neighbouring terms $a_{n+1} - a_n$; check your conjecture for $a_n$ against all the given terms.
:::

**Rešitev:**

1. The differences are $4, 6, 8, 10$, so the sequence is not arithmetic. The ratios $3$, $2$, $1.67$ … are not equal, so it is not geometric either.
2. The differences increase by $2$ each time. The next differences are $12$ and $14$, so $a_6 = 30 + 12 = 42$ and $a_7 = 42 + 14 = 56$.
3. We generalise: $2 = 1 \cdot 2$, $6 = 2 \cdot 3$, $12 = 3 \cdot 4$, $20 = 4 \cdot 5$, $30 = 5 \cdot 6$. Each term is the product of its index and the next number, so the conjecture is $a_n = n(n + 1)$.
4. Check on the new terms: $a_6 = 6 \cdot 7 = 42$ and $a_7 = 7 \cdot 8 = 56$, which agrees with step 2.
5. The term $420$: the equation $n(n + 1) = 420$, or $n^2 + n - 420 = 0$, has the solutions $n = 20$ and $n = -21$. The index is a natural number, so $n = 20$.
6. Answer: the next two terms are $42$ and $56$, the general term is $a_n = n(n + 1)$, and the number $420$ is the twentieth term.

### Example 5: your turn

In a geometric sequence $a_2 = 6$ and $a_5 = 48$. Calculate the sum of the first six terms.

**Podatki:** $a_2 = 6$, $a_5 = 48$, $n = 6$
**Iščemo:** the sum $S_6$

:::formula
$a_n = a_1 \cdot q^{\,n-1}$, $\quad S_n = a_1 \cdot \dfrac{q^n - 1}{q - 1}$
:::

**Rešitev:**

1. There are three steps from $a_2$ to $a_5$, so $a_5 = a_2 \cdot q^3$ and $q^3 = \dfrac{48}{6} = 8$, which gives $q = 2$.
2. The first term is one step before the second: $a_1 = \dfrac{a_2}{q} = \dfrac{6}{2} = 3$.
3. Now calculate the sum yourself, then check:

:::premisli
What is $S_6$ for $a_1 = 3$ and $q = 2$?
---
$S_6 = 3 \cdot \dfrac{2^6 - 1}{2 - 1} = 3 \cdot 63 = 189$. Check: $3 + 6 + 12 + 24 + 48 + 96 = 189$.
:::

## Pogoste napake

- **$n$ steps instead of $n - 1$.** A student wrongly writes $a_n = a_1 + n\,d$ or $a_n = a_1 \cdot q^n$, thinking that it takes $n$ steps to reach the $n$th term. But we already have the first term, so there are only $n - 1$ additions or multiplications. Check for $n = 1$: the right formula must give $a_1$, since $a_1 + 0 \cdot d = a_1$ and $a_1 \cdot q^0 = a_1$.
- **The percentage instead of the common ratio.** If a value falls by $20\,\%$ every year, $80\,\%$ remains, so $q = 0.8$, not $0.2$. For growth of $5\,\%$, $q = 1.05$. The common ratio tells you what fraction of the previous term the next term is.
- **Deciding the kind of sequence from the first two terms.** From $2, 4$ you cannot know whether the next term is $6$ (arithmetic) or $8$ (geometric). In the same way, the sequence $1, 2, 4, 8$ is not arithmetic, even though $2 - 1 = 1$. Check the difference or the ratio for all the given pairs.
- **Gauss's formula for a geometric sum.** The formula $S_n = \dfrac{n}{2}(a_1 + a_n)$ holds only for an arithmetic sequence, because only there are the sums of the pairs equal. For a geometric sequence use $S_n = a_1 \cdot \dfrac{q^n - 1}{q - 1}$.
- **“A geometric sequence with a large $|q|$ always increases.”** For $q = -2$ the terms $5, -10, 20, -40$ change sign, so the sequence is not monotonic. For $a_1 > 0$ monotonicity is determined by the sign of $q$ and by whether $|q|$ is greater or less than $1$.

## Povzetek

**Arithmetic sequence** ($d$ is the common difference):

$$a_{n+1} - a_n = d$$

$$a_n = a_1 + (n-1)\,d$$

$$S_n = \frac{n}{2}(a_1 + a_n)$$

$$S_n = \frac{n}{2}\bigl(2a_1 + (n-1)d\bigr)$$

**Geometric sequence** ($q$ is the common ratio):

$$\frac{a_{n+1}}{a_n} = q$$

$$a_n = a_1 \cdot q^{\,n-1}$$

$$S_n = a_1 \cdot \frac{q^n - 1}{q - 1} \quad (q \ne 1)$$

- For $q = 1$, $S_n = n\,a_1$.
- From $a_1$ to $a_n$ there are $n - 1$ steps.
- Always check a formula for $n = 1$.
- Decide the kind of sequence only after checking the difference or the ratio for all the given pairs.
- **A sequence from a pattern**: look for equal differences, equal ratios, a pattern in the differences or a connection with the index $n$.
- Check your conjecture for $a_n$ against all the given terms.

## Ponovitev

**Formule**
- $a_n = a_1 + (n - 1)d$ (learn by heart)
- $S_n = \frac{n}{2}(a_1 + a_n)$ (formula sheet)
- $a_n = a_1 \cdot q^{n-1}$ (learn by heart)
- $S_n = a_1 \cdot \frac{q^n - 1}{q - 1}$, $q \ne 1$ (formula sheet)
- $S_n = n\,a_1$ for $q = 1$ (formula sheet)

**Postopek**
1. Check the difference or the ratio for all the given pairs and decide the kind of sequence.
2. Substitute the known data ($a_1$, $d$ or $q$, $n$) into the formula for $a_n$ or $S_n$.
3. Calculate the unknown from the equation or system.
4. Check the result for $n = 1$ and for the given terms.

**Pazi na**
- There are $n - 1$ steps to $a_n$: $a_1 + (n - 1)d$ and $a_1 \cdot q^{n-1}$.
- A fall of $20\,\%$ means $q = 0.8$, and growth of $5\,\%$ means $q = 1.05$.
- Gauss's formula $S_n = \frac{n}{2}(a_1 + a_n)$ holds only for an arithmetic sequence.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Insert eight numbers between $7$ and $43$ so that all ten numbers in this order form an arithmetic sequence. Write down the inserted numbers and calculate the sum of all ten numbers.

**Rešitev:**

1. The first term is $a_1 = 7$, the tenth $a_{10} = 43$. From $a_{10} = a_1 + 9d$ it follows that $9d = 36$ and $d = 4$.
2. The inserted numbers are $11, 15, 19, 23, 27, 31, 35, 39$.
3. Sum: $S_{10} = \dfrac{10}{2}\,(7 + 43) = 5 \cdot 50 = 250$.
4. Answer: we insert the numbers $11, 15, 19, 23, 27, 31, 35, 39$; the sum of all ten numbers is $250$.

**Točkovanje:** 1 mark for the common difference $d = 4$, 1 mark for the inserted numbers, 1 mark for the sum $250$.

### Question 2: shorter structured question, 8 marks, Paper 2 (with a calculator)

A cyclist is preparing for a race. In the first week of training she rides $120\,\text{km}$, and then every week she rides $8\,\%$ more than in the previous week.

a) How many kilometres does she ride in the sixth week? Round the result to the nearest tenth of a kilometre. (2 marks)
b) How many kilometres does she ride in total in the first ten weeks? Round the result to the nearest tenth of a kilometre. (2 marks)
c) In which week does she ride more than $250\,\text{km}$ for the first time? (2 marks)
d) Her teammate also rides $120\,\text{km}$ in the first week, and then every week he rides $12\,\text{km}$ more than in the previous week. Who rides more in total in the first ten weeks, and by how much? Round the difference to the nearest tenth of a kilometre. (2 marks)

**Rešitev:**

1. a) The weekly distances form a geometric sequence with $a_1 = 120$ and common ratio $q = 1.08$, because the distance each week is $8\,\%$ greater than in the previous week.
2. a) $a_6 = 120 \cdot 1.08^5 = 176.319\ldots \approx 176.3$ (km).
3. b) $S_{10} = 120 \cdot \dfrac{1.08^{10} - 1}{1.08 - 1} = 1738.387\ldots \approx 1738.4$ (km).
4. c) We rewrite the condition $120 \cdot 1.08^{\,n-1} > 250$ as $1.08^{\,n-1} > \dfrac{25}{12}$ and take logarithms: $n - 1 > \dfrac{\log \frac{25}{12}}{\log 1.08} \approx 9.54$.
5. c) The smallest integer that satisfies this is $n - 1 = 10$, so $n = 11$. Check: $a_{10} = 120 \cdot 1.08^9 \approx 239.9$ and $a_{11} = 120 \cdot 1.08^{10} \approx 259.1$.
6. d) The teammate's distances form an arithmetic sequence with first term $120$ and common difference $d = 12$. In ten weeks he rides $\dfrac{10}{2}\,(2 \cdot 120 + 9 \cdot 12) = 5 \cdot 348 = 1740$ (km).
7. d) Difference: $1740 - 1738.387\ldots \approx 1.6$ (km).
8. Answer: a) approximately $176.3\,\text{km}$; b) approximately $1738.4\,\text{km}$; c) in week $11$; d) the teammate rides more, by approximately $1.6\,\text{km}$.

**Točkovanje:** a) 1 mark for the common ratio $q = 1.08$ and the expression for the term $a_6$, 1 mark for the result $176.3\,\text{km}$; b) 1 mark for correct substitution into the formula for the sum of a geometric sequence, 1 mark for the result $1738.4\,\text{km}$; c) 1 mark for the inequality (or for testing the terms $a_{10}$ and $a_{11}$), 1 mark for the answer week $11$; d) 1 mark for the sum $1740\,\text{km}$, 1 mark for the conclusion that the teammate rides approximately $1.6\,\text{km}$ more.

### Oral question 1

:::premisli
When is a sequence arithmetic and when is it geometric? Write the general term of each.
---
A sequence is arithmetic if the difference of consecutive terms is constant: $a_{n+1} - a_n = d$, where $d$ is the common difference. Its general term is $a_n = a_1 + (n-1)\,d$. A sequence with non-zero terms is geometric if the ratio of consecutive terms is constant: $\dfrac{a_{n+1}}{a_n} = q$. Its general term is $a_n = a_1 \cdot q^{\,n-1}$, because from the first to the $n$th term we take $n - 1$ steps.
:::

### Oral question 2

:::premisli
Derive the formula for the sum of the first $n$ terms of a geometric sequence with common ratio $q \ne 1$.
---
We write the sum as $S_n = a_1 + a_1 q + \ldots + a_1 q^{n-1}$ and multiply it by $q$ to get $q S_n = a_1 q + a_1 q^2 + \ldots + a_1 q^n$. The two sums have all their terms in common except $a_1$ and $a_1 q^n$, so subtracting leaves $S_n - q S_n = a_1 - a_1 q^n$. Since $q \ne 1$, we take out $S_n$ as a common factor and divide by $1 - q$. We get $S_n = a_1 \cdot \dfrac{q^n - 1}{q - 1}$.
:::

### Oral question 3

:::premisli
Give an example of a sequence that is both arithmetic and geometric, and explain why only constant sequences are like this.
---
An example is the constant sequence $5, 5, 5, \ldots$ with common difference $d = 0$ and common ratio $q = 1$. If $a$, $a + d$ and $a + 2d$ are consecutive terms of a geometric sequence, the condition $\dfrac{a + d}{a} = \dfrac{a + 2d}{a + d}$ must hold, that is, the equation $(a + d)^2 = a(a + 2d)$. After simplifying, $d^2 = 0$ remains, so $d = 0$. So every sequence that is both arithmetic and geometric is constant with non-zero terms.
:::

## Drugače: Na sliki

Plot the points $(n, a_n)$. For an arithmetic sequence they all lie on one line: when you move one place to the right, you go up by $d$. So the common difference is the gradient of this line; for negative $d$ the line goes down.

For a geometric sequence with $q > 1$ and $a_1 > 0$ the points lie on a curve that rises more and more steeply. Each step to the right does not add a constant height but a constant *proportion*: the height is multiplied by $q$.

Picture Gauss's sum as Tilen's stairs made of blocks: there are $a_1$ blocks in the first column and $a_n$ in the last. Take another identical set of stairs, turn it upside down and place it against the first. Together they form a rectangle with $n$ columns of height $a_1 + a_n$. One set of stairs is half of the rectangle, so $S_n = \dfrac{n}{2}(a_1 + a_n)$.

## Drugače: Bolj natančno

In an arithmetic sequence every term (except the first) is the **arithmetic mean** of its neighbours: $a_n = \dfrac{a_{n-1} + a_{n+1}}{2}$, because $a_{n-1} = a_n - d$ and $a_{n+1} = a_n + d$. In a geometric sequence with positive terms every term is the **geometric mean** of its neighbours: $a_n = \sqrt{a_{n-1}\,a_{n+1}}$, because $a_{n-1}\,a_{n+1} = \dfrac{a_n}{q} \cdot a_n q = a_n^2$. This is where the names of the sequences come from.

The general term $a_n = a_1 + (n-1)d = d\,n + (a_1 - d)$ is a linear function of the variable $n$, so the points lie on a line. The general term $a_n = a_1 q^{\,n-1} = \dfrac{a_1}{q} \cdot q^n$, for $q > 0$, $q \ne 1$, is an exponential function restricted to the natural numbers.

The formula for the sum can also be proved by mathematical induction. For $q \ne 1$, when $n = 1$ we have $a_1 \frac{q - 1}{q - 1} = a_1$. From $S_n$ we get $S_{n+1} = S_n + a_1 q^n = a_1 \frac{q^n - 1 + q^{n+1} - q^n}{q - 1} = a_1 \frac{q^{n+1} - 1}{q - 1}$.

## Preveri se

? Which statement is correct?
- The sequence $1, 2, 4, 8$ is arithmetic, because $2 - 1 = 1$.
~ You must check the difference for all pairs: $4 - 2 = 2$ and $8 - 4 = 4$. The sequence is geometric with $q = 2$.
+ The general term of a geometric sequence is $a_n = a_1 \cdot q^{\,n-1}$.
- A geometric sequence with $a_1 = 5$ and $q = -2$ is strictly increasing, because $|q| > 1$.
~ The absolute values do grow, but the terms themselves do not: $5, -10, 20, -40$. The sequence is alternating.
> From $a_1$ to $a_n$ there are $n - 1$ multiplications by $q$; for $n = 1$ the formula gives $a_1 \cdot q^0 = a_1$.

? (no calculator) An arithmetic sequence has $a_1 = 4$ and $d = 3$. What is $a_{15}$?
= 46 | 0
~ 49 | That is $4 + 15 \cdot 3$. There are only $14$ steps, because you already have the first term.
~ 19131876 | That is $4 \cdot 3^{14}$: this is how you calculate for a geometric sequence. In an arithmetic one you add the common difference.
> $a_{15} = 4 + 14 \cdot 3 = 46$.

? Maja calculated the sum $1 + 3 + 9 + 27 + 81$ like this: $\dfrac{5}{2} \cdot (1 + 81) = 205$. Where is the mistake?
- There are four terms, not five, so she should have written $\dfrac{4}{2}$.
~ There are five terms: $1, 3, 9, 27, 81$. The number of terms is right.
- The last term should be $3^5 = 243$.
~ The fifth term is $a_1 q^4 = 81$, because there is one fewer multiplication than there are terms.
+ Gauss's formula holds only for arithmetic sequences; this one is geometric, and the correct sum is $121$.
> The pairs $1 + 81$ and $3 + 27$ do not have equal sums, so Gauss's reasoning does not work here. Correct: $S_5 = \dfrac{3^5 - 1}{3 - 1} = 121$.

? Two sequences have the same first term $a_1 = 1$: an arithmetic one with $d = 10$ and a geometric one with $q = 2$. Which has the larger sum of the first $8$ terms?
- The geometric one, because geometric growth always overtakes arithmetic growth.
~ It does overtake eventually, but not yet with $8$ terms; with $9$ it does: $511 > 369$.
- The geometric one, because its eighth term $128$ is greater than $71$.
~ A larger last term does not necessarily mean a larger sum. The first terms of the geometric one are small: $1, 2, 4, 8, \ldots$
+ The arithmetic one: $288$ against $255$.
> Arithmetic: $S_8 = \dfrac{8}{2} \cdot (1 + 71) = 288$. Geometric: $S_8 = \dfrac{2^8 - 1}{2 - 1} = 255$.

? A drill costs $500\,\text{€}$ and every year loses $20\,\%$ of the value it has at the start of that year. What is it worth after $3$ years?
- $200\,\text{€}$
~ That is the calculation if you subtract $100\,\text{€}$ every year (arithmetic). The percentage is taken of a smaller and smaller value.
- $320\,\text{€}$
~ That is the value after $2$ years. Since $a_1 = 500$ is the purchase price, the value after $3$ years is only $a_4 = 500 \cdot 0.8^3$.
+ $256\,\text{€}$
- $4\,\text{€}$
~ That is $500 \cdot 0.2^3$. $80\,\%$ of the value remains, so $q = 0.8$, not $0.2$.
> The values form a geometric sequence with $q = 0.8$: after $3$ years the drill is worth $500 \cdot 0.8^3 = 256\,\text{€}$.

? (no calculator) Continue the sequence $1, 5, 11, 19, 29, \ldots$ following the pattern. What is the sixth term?
= 41 | 0
~ 39 | The differences are not equal: $4, 6, 8, 10$. Each is $2$ more than the previous one, so the next is $12$, not $10$.
~ 58 | The sequence is not geometric: $\frac{5}{1} \ne \frac{11}{5}$. Look at the differences of neighbouring terms.
> The differences are $4, 6, 8, 10$, the next is $12$: $a_6 = 29 + 12 = 41$. The general term is $a_n = n^2 + n - 1$.

? Which general term fits the sequence $3, 8, 15, 24, \ldots$?
- $a_n = 5n - 2$
~ This formula gives $3$ and $8$, but the third term would be $13$, not $15$. Check your conjecture against all the given terms.
- $a_n = n^2 + 2$
~ This one gives $3, 6, 11, \ldots$: only the first term matches.
+ $a_n = n(n + 2)$
- $a_n = 3n$
~ This one gives $3, 6, 9, \ldots$: the second term is not $8$.
> $1 \cdot 3 = 3$, $2 \cdot 4 = 8$, $3 \cdot 5 = 15$, $4 \cdot 6 = 24$. Each term is $1$ less than a square: $a_n = (n + 1)^2 - 1 = n(n + 2)$.

<<RACUN
vrednost: (43-7)/9 | 4
vrednost: 10/2*(7+43) | 250
vrednost: 7+8*4 | 39
vrednost: 120*1.08^5 | 176.3
vrednost: 120*(1.08^10-1)/(1.08-1) | 1738.4
vrednost: log(25/12)/log(1.08) | 9.54
vrednost: 120*1.08^9 | 239.9
vrednost: 120*1.08^10 | 259.1
vrednost: 10/2*(2*120+9*12) | 1740
vrednost: 1740-120*(1.08^10-1)/(1.08-1) | 1.6
enako: (a+d)^2-a*(a+2*d) | d^2
vrednost: 3^5+1 | 244
vrednost: 2^6-1 | 63
vrednost: 6*7 | 42
vrednost: 7*8 | 56
resi: n^2+n-420=0 | n | -21, 20
vrednost: 6^2+6-1 | 41
enako: (n+1)^2-1 | n*(n+2)
>>

:::simboli
a_n | general ($n$th) term of a sequence | a_n = a_1 + (n-1)\,d | | geometric: $a_n = a_1 q^{n-1}$; for a sequence from a pattern we guess it from the given terms
a_{n+1} | the term that follows the term $a_n$ | | |
a_1 | first term of the sequence | | |
d | common difference of an arithmetic sequence | d = a_{n+1} - a_n | |
q | common ratio of a geometric sequence | q = \frac{a_{n+1}}{a_n} | | in the sum formula $q \ne 1$
n | number of the term (number of terms) | | |
S_n | sum of the first $n$ terms | S_n = \frac{n}{2}\,(a_1 + a_n) | | geometric: $S_n = a_1 \frac{q^n - 1}{q - 1}$
:::
