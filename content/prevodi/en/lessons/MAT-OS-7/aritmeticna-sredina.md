---
izvirnik: 24ba92813216
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Five friends come back from a trip with sweets: Ana has $3$, Bor $7$, Cene $4$, Dana $8$ and Eva $3$. Eva complains that this is not fair. How many sweets would each one have if they shared them fairly?

You meet this kind of “fair value” every day: the average mark in a school report, the average temperature in a month, a basketball player's average number of points per game. All of these are the **arithmetic mean**. It describes a whole group of data with a single number and makes comparison possible, for example between two classes with different numbers of pupils.

## Razlaga

**1. Evening out.** We put the sweets in one pile: $3 + 7 + 4 + 8 + 3 = 25$. We share them between $5$ friends: $25 : 5 = 5$. If it were fair, each one would have $5$ sweets.

The **arithmetic mean** of the data is the number you get when you divide the sum of all the data by the number of data values. It tells you how much each one would get if everything were shared equally.

**2. Deviations.** The **deviation** of a data value from the mean is the difference between the value and the mean. It is positive if the value is greater than the mean, and negative if it is smaller.

| Name | Sweets | Deviation from $5$ |
|---|---|---|
| Ana | $3$ | $-2$ |
| Bor | $7$ | $+2$ |
| Cene | $4$ | $-1$ |
| Dana | $8$ | $+3$ |
| Eva | $3$ | $-2$ |

Bor and Dana together have $5$ sweets too many, while Ana, Cene and Eva together have $5$ too few. The sum of the deviations is $0$. This holds for any data and is the most important property of the mean.

:::premisli
Eva gets another $5$ sweets from her grandmother. Predict the new mean before you calculate.
---
$6$. The sum is now $30$ and there are still $5$ data values, so $30 : 5 = 6$. In fair sharing, the extra $5$ sweets are divided between $5$ friends, and each one gets $1$ more.
:::

**3. On a number line.** Mark the data on a number line: two dots at $3$, one each at $4$, $7$ and $8$. Imagine that the line is a light rod and that the dots are equal weights. The rod is balanced if you support it at $5$. The distances of the weights to the left of $5$ add up to $2 + 1 + 2 = 5$, and those of the weights to the right to $2 + 3 = 5$. The arithmetic mean is the **balance point** of the data.

In the simulation below (“The arithmetic mean as balance”), remove dots until three are left and drag them to $2$, $4$ and $9$. Look where the support (the balance point) goes and notice: it is at $5$, although none of the data values is $5$. It is closer to the small values because there are two of them, while there is only one large value, which is therefore further away.

**4. Writing it with symbols.** We denote the data by $x_1, x_2, \dots, x_n$, where $n$ is the number of data values. We denote the arithmetic mean by $\bar{x}$ (read “x bar”):

$$\bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n}$$

If you multiply both sides by $n$, you get: **sum of the data** $= \bar{x} \cdot n$. You use this when you know the mean and are looking for the sum or for a missing value.

**5. Properties.**

- The mean lies between the smallest and the largest data value.
- It is not necessarily equal to any of the data values, and it can be a decimal number even if all the data are whole numbers.
- A very large or very small value shifts it a lot.

:::premisli
Why can the mean never be greater than the largest data value?
---
In fair sharing nobody can get more than the richest one had. If every share were greater than the largest data value, the sum of the shares would be greater than the sum of the data, but the sum does not change when sharing.
:::

**6. The effect of an outlier.** Five friends get €$10$, €$12$, €$8$, €$10$ and €$60$ of pocket money a week. The sum is €$100$, the mean $100 : 5 = 20$ euros. But four of the five get at most €$12$. A single large value has raised the mean a lot. So with a mean, always look at the data themselves too.

## Rešeni primeri

### Example 1 (easier)

During one week the following temperatures were measured at noon: $12\,^\circ\text{C}$, $15\,^\circ\text{C}$, $9\,^\circ\text{C}$, $14\,^\circ\text{C}$, $10\,^\circ\text{C}$, $13\,^\circ\text{C}$ and $11\,^\circ\text{C}$. What is the average noon temperature?

**Podatki:** $7$ measurements: $12$, $15$, $9$, $14$, $10$, $13$, $11\,^\circ\text{C}$; $n = 7$
**Iščemo:** the arithmetic mean $\bar{x}$

:::formula
$\bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n}$
:::

**Rešitev:**

1. We add all the data, because the mean needs the sum: $12 + 15 + 9 + 14 + 10 + 13 + 11 = 84$.
2. We divide by the number of data values, because we measured on $7$ days: $\bar{x} = \dfrac{84\,^\circ\text{C}}{7} = 12\,^\circ\text{C}$.
3. Let us check: $12$ lies between the smallest ($9$) and the largest ($15$) value.
4. Answer: the average noon temperature was $12\,^\circ\text{C}$.

### Example 2 (medium)

The pupils of a class got the test marks collected in the table (Slovenian marks go from 1 to 5, and 5 is the best). What is the average mark?

| Mark | Number of pupils |
|---|---|
| $5$ | $4$ |
| $4$ | $7$ |
| $3$ | $6$ |
| $2$ | $2$ |
| $1$ | $1$ |

**Podatki:** mark $5$: $4$ pupils, mark $4$: $7$, mark $3$: $6$, mark $2$: $2$, mark $1$: $1$ pupil
**Iščemo:** the average mark $\bar{x}$

:::formula
$\bar{x} = \dfrac{\text{sum of all the marks}}{\text{number of pupils}}$; we multiply each mark by its **frequency**, that is, by how many times it occurs.
:::

**Rešitev:**

1. The number of data values is the number of pupils, not the number of different marks: $n = 4 + 7 + 6 + 2 + 1 = 20$.
2. We get the sum by multiplying, because each mark occurs several times: $5 \cdot 4 + 4 \cdot 7 + 3 \cdot 6 + 2 \cdot 2 + 1 \cdot 1 = 20 + 28 + 18 + 4 + 1 = 71$.
3. We divide: $\bar{x} = \dfrac{71}{20} = 3.55$.
4. Answer: the average mark of the class is $3.55$. It is not a whole number, although all the marks are.

### Example 3 (harder)

Nika scored an average of $78$ points on four tests. How many points must she score on the fifth test for her average to be $80$ points?

**Podatki:** $n_1 = 4$ tests, $\bar{x}_1 = 78$ points; $n_2 = 5$ tests, desired $\bar{x}_2 = 80$ points
**Iščemo:** the number of points on the fifth test $x_5$

:::formula
sum of the data $= \bar{x} \cdot n$
:::

**Rešitev:**

1. The sum of the points on the first four tests: $78 \cdot 4 = 312$, because the mean is the sum divided by $4$.
2. The desired sum after five tests: $80 \cdot 5 = 400$, for the same reason.
3. The fifth test must bring the difference: $x_5 = 400 - 312 = 88$.
4. Let us check: $\dfrac{312 + 88}{5} = \dfrac{400}{5} = 80$.
5. Answer: Nika must score $88$ points on the fifth test.

### Example 4: your turn

Five basketball players have an average height of $186\,\text{cm}$. The coach replaces a player who is $178\,\text{cm}$ tall with a player who is $193\,\text{cm}$ tall. What is the new average height of the team?

**Podatki:** $n = 5$, $\bar{x} = 186\,\text{cm}$, the player with $178\,\text{cm}$ leaves, the player with $193\,\text{cm}$ comes in
**Iščemo:** the new average height $\bar{x}_\text{new}$

:::formula
sum of the data $= \bar{x} \cdot n$, then $\bar{x}_\text{new} = \dfrac{\text{new sum}}{n}$
:::

**Rešitev:**

1. The sum of the heights before: $186\,\text{cm} \cdot 5 = 930\,\text{cm}$.
2. The new sum: $930\,\text{cm} - 178\,\text{cm} + 193\,\text{cm} = 945\,\text{cm}$, because one player leaves and another comes in.
3. There are still $5$ players. Work it out yourself, then check:

:::premisli
What is the new average height?
---
$\bar{x}_\text{new} = \dfrac{945\,\text{cm}}{5} = 189\,\text{cm}$. The new player is $15\,\text{cm}$ taller, and the difference is shared between $5$ players, so the average is $3\,\text{cm}$ higher.
:::

## Pogoste napake

- **“Zero is not a data value.”** Data $4$, $0$, $5$, $3$: a pupil works out $12 : 3 = 4$, because they do not count the zero. Zero is a real data value (e.g. a match without a goal). Correction: $12 : 4 = 3$.
- **With a table, adding only the different values.** A pupil works out $(5 + 4 + 3 + 2 + 1) : 5 = 3$ and forgets how many pupils have each mark. Correction: multiply each value by its frequency and divide by the number of all the data values.
- **“The mean must be one of the data values or a whole number.”** The average number of children in a family can be $1.6$, although no family has $1.6$ children. The mean is the result of fair sharing, not a measured value.
- **The average of averages.** After two tests with an average of $70$ and a third test with $85$ points, a pupil works out $(70 + 85) : 2 = 77.5$. But $70$ represents two tests. Correction: $(140 + 85) : 3 = 75$.
- **“The mean is the value in the middle of the list.”** With the data $2$, $9$, $4$, the value in the middle is $9$, but the mean is $15 : 3 = 5$. Correction: always work out the sum divided by the number of data values.

## Povzetek

- Arithmetic mean: $\bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n}$ (the sum of the data divided by the number of data values).
- It tells you how much each one would get if everything were shared equally; it is the balance point of the data.
- The sum of the deviations from the mean is $0$.
- The other way round: sum of the data $= \bar{x} \cdot n$; this is how you find a missing value.
- With a frequency table, multiply each value by its frequency and divide by the total number of data values.
- The mean lies between the smallest and the largest value, it can be a decimal number and is not necessarily one of the data values.
- An outlier shifts the mean a lot.

## Drugače: Na sliki

Draw a bar chart of the sweets from the introduction: bars $3$, $7$, $4$, $8$ and $3$ squares high. Draw a horizontal line across all the bars at a height of $5$.

Now imagine that the squares are made of modelling clay. You cut off everything above the line: $2$ squares from Bor, $3$ from Dana, $5$ altogether. With this you fill the holes below the line: Ana is missing $2$, Cene $1$, Eva $2$, $5$ altogether. What you cut off is exactly as much as the holes need. In the end all the bars are $5$ high.

So the arithmetic mean is **the height at which the bars even out** when you move the peaks into the valleys. If you placed the line at $6$, there would be more holes than cut-off pieces, and at $4$ the other way round.

## Drugače: Iz vsakdanjega življenja

Four friends go for a pizza. They pay the bill together, and each one puts in something: Ana €$9$, Bor €$6$, Cene €$12$ and Dana €$5$. Altogether €$32$. It would be fair for everyone to pay the same, that is $32 : 4 = 8$ euros.

Who owes whom? Ana paid €$1$ too much, Cene €$4$ too much. Bor paid €$2$ too little, Dana €$3$ too little. The overpaid amount is $1 + 4 = 5$ euros, the underpaid amount $2 + 3 = 5$ euros. Bor and Dana together hand over €$5$: Ana gets €$1$, Cene €$4$. Then everyone has paid exactly the mean.

The average fuel consumption of a car or the average speed on a trip works in a similar way: the actual values vary, and the mean tells you what the value would be if it were the same all the time.

## Drugače: Korak za korakom s številkami

We weigh four apples: $152\,\text{g}$, $148\,\text{g}$, $160\,\text{g}$ and $140\,\text{g}$. Let us show two methods.

**Method A, with the sum:**

1. Add: $152 + 148 + 160 + 140 = 600$.
2. Count the data values: $n = 4$.
3. Divide: $600 : 4 = 150$. The average mass is $150\,\text{g}$.

**Method B, with deviations from a guessed value:**

1. Guess a round value close to the data, e.g. $150$.
2. Write down the deviations: $+2$, $-2$, $+10$, $-10$.
3. Add the deviations: $0$. Divide by $4$: $0$.
4. Add this to the guessed value: $150 + 0 = 150\,\text{g}$.

If you had guessed $145$, the deviations would be $+7$, $+3$, $+15$, $-5$, the sum $20$, divided by $4$ this is $5$, and $145 + 5 = 150$. Method B is quick for mental arithmetic.

## Drugače: Bolj natančno

Why is the sum of the deviations always $0$? The sum of the deviations is $(x_1 - \bar{x}) + (x_2 - \bar{x}) + \dots + (x_n - \bar{x})$. This is the sum of all the data reduced by $n \cdot \bar{x}$. As $n \cdot \bar{x}$ is exactly the sum of the data, the result is $0$.

Some rules follow from this:

- If you add the same number $k$ to every data value, the mean increases by $k$. The sum increases by $n \cdot k$, and you divide by $n$.
- If you add a data value equal to the mean, the mean does not change, because its deviation is $0$.
- If you add a data value greater than the mean, the mean increases; if it is smaller, the mean decreases.
- As every data value is at least as large as the smallest, the sum is at least $n$ times the smallest value. When you divide by $n$, the mean is at least equal to the smallest value. The same reasoning works for the largest.

## Preveri se

? How do you work out the arithmetic mean of data?
- You add the smallest and the largest value and divide by $2$.
~ That takes only two values into account. The mean must take all the data into account.
- You take the value in the middle of the list.
~ The position in the list does not matter; you can write the list in any order.
+ You divide the sum of all the data by the number of data values.
> $\bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n}$.

? Can the average number of children in a group of families be $1.6$?
- No, because no family has $1.6$ children.
~ The mean is not a measured value but the result of fair sharing, so it can be a decimal number.
+ Yes, the mean can be a decimal number even if all the data are whole numbers.
- No, the mean must be equal to one of the data values.
~ The mean is not necessarily one of the data values: for $2$, $4$, $9$ it is $5$.
> E.g. families with $1$, $2$, $1$, $2$ and $2$ children have $8$ children altogether, $8 : 5 = 1.6$.

? You add a new value to the data that is greater than their mean. What happens to the mean?
- It stays the same, because both the sum and the number of data values increase.
~ It stays the same only if the new value equals the mean. A greater value brings a positive deviation.
- It decreases, because you divide by a larger number.
~ You do divide by a larger number, but the sum also increases by more than the mean.
+ It increases.
> The new value has a positive deviation from the old mean, so the balance point moves towards it.

? In $10$ matches a football team scored: $0$ goals in $3$ matches, $1$ goal in $4$ matches, $2$ goals in $2$ matches and $3$ goals in $1$ match. What is the average number of goals per match?
- $1.5$
~ That is $(0 + 1 + 2 + 3) : 4$; you added only the different values without the frequencies.
- approximately $1.6$
~ That is $11 : 7$; you left out the matches without a goal. Zero is a data value too.
+ $1.1$
> The sum of the goals: $0 \cdot 3 + 1 \cdot 4 + 2 \cdot 2 + 3 \cdot 1 = 11$, there are $10$ matches, so $11 : 10 = 1.1$.

? After two tests Jan has an average of $70$ points. On the third test he gets $85$ points. What is his new average?
- $77.5$
~ You averaged $70$ and $85$ as if each were one test. But $70$ represents two tests.
+ $75$
- It cannot be worked out, because we do not know the points on the first two tests.
~ You do not need the individual points: you get the sum from the average, $70 \cdot 2 = 140$.
> The sum of the first two tests is $70 \cdot 2 = 140$; the new sum $140 + 85 = 225$; $225 : 3 = 75$.

:::simboli
\bar{x} | arithmetic mean (average) | \bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n}
x_1, x_2, x_n | data | | | x₁ is the first and xₙ the last data value
n | number of data values | | | sum of the data = x̄ · n
\bar{x}_{\text{new}} | new arithmetic mean | \bar{x}_\text{new} = \dfrac{\text{new sum}}{n} |
:::
