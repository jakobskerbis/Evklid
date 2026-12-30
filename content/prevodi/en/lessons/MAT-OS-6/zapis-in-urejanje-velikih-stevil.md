---
izvirnik: d0f2ca59a14f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A million and a billion sound almost the same. Both are “a huge amount of money”, right? Imagine that you get a million euros and spend $1\,000$ € every day. You run out of money after $1\,000$ days, which is less than three years.

But with a billion euros and the same spending, you would last more than $2\,700$ years. If you had started spending at the time of the ancient Romans, you would still have some left today.

The difference is hidden in the notation: a million has six zeros, a billion nine. Three more zeros mean a thousand times more. If you can read large numbers, you do not fall into such traps with the prices of flats and cars, with salaries or with lottery wins.

## Razlaga

**First, an example.** A lottery says that the main prize is $6080250$ €. We cannot simply read a string of digits like this. So we divide it from right to left into groups of three digits and leave a space between them: $6\,080\,250$.

Each group is one **period**. On the right is the ones period, to the left of it the thousands period, then the millions period. Each period has three places: hundreds, tens and ones.

| period | hundreds | tens | ones |
|---|---|---|---|
| millions | | | 6 |
| thousands | 0 | 8 | 0 |
| ones | 2 | 5 | 0 |

We read each period as a three-digit number and add the name of the period: *six million eighty thousand two hundred and fifty euros*.

**From the example to a general rule.** We read every large number in the same way:

1. You divide it from right to left into groups of three digits.
2. You read from left to right, group by group.
3. For each group you say the number and the name of the period (million, thousand). You leave out a period that contains only zeros.

When writing in digits, we go the other way. Every period except the leftmost must have exactly three digits. We fill empty places with zeros.

**Place value.** The same digit has a different value depending on the place where it stands. In the number $6\,080\,250$ the eight means $80\,000$, but the five only $50$. Each place is worth **ten times** as much as the place to its right. The names of the places from the right: ones, tens, hundreds, thousands, ten thousands, hundred thousands, millions.

A zero in some place tells you that there is nothing there. It is important all the same, because it keeps the other digits in the right places. $6\,080\,250$ and $680\,250$ differ by only one zero, but the first number is almost nine times as large.

**Million and billion.** A thousand thousands is a million: $1\,000 \cdot 1\,000 = 1\,000\,000$. A thousand millions is a billion, which we write as a one followed by nine zeros.

:::premisli
The number $999\,999$ has six nines, while $1\,000\,000$ has almost only zeros. Which is greater, and by how much?
---
A million is greater, by $1$. When you add one to the nine in the ones place, it carries through all the places and you get a seven-digit number. The number of digits decides, not the size of the digits.
:::

**Ordering.** Flat A costs $285\,400$ €, flat B $258\,900$ €. Both numbers have six digits. So we compare the digits from the left: the hundred thousands digit is $2$ in both, and the ten thousands digits are $8$ and $5$. As $8 > 5$, A is more expensive: $285\,400 > 258\,900$.

The general rule for natural numbers:

- The number with more digits is greater.
- If the numbers have the same number of digits, we compare from left to right. The first digit that differs decides.

We can order numbers in **ascending** order (from the smallest) with the sign $<$ or in **descending** order (from the largest) with the sign $>$.

**Rounding.** A car costs $23\,680$ €. The salesperson says it costs “approximately $24\,000$ €”. They have rounded the number to the nearest **thousand**. On the number line, $23\,680$ lies between $23\,000$ and $24\,000$:

:::risba premica
opis: A number line from 23 000 to 24 000 with a mark at every 100. The middle is 23 500. The number 23 680 lies to the right of the middle, closer to 24 000.
od: 23000
do: 24000
korak: 100
oznake: ne
oznaka: 23000 | 23 000
oznaka: 23500 | 23 500 (sredina)
oznaka: 24000 | 24 000
točka: 23680 | 23 680 | oranžna
:::

The number is to the right of the middle, so it is closer to $24\,000$. We write $23\,680 \approx 24\,000$. The sign $\approx$ means “approximately equal to”.

Without drawing a number line, we find the same thing like this:

1. We find the place we are rounding to (here thousands, the digit $3$).
2. We look at **only one** digit to the right of it (here hundreds, the digit $6$).
3. If this digit is $0$, $1$, $2$, $3$ or $4$, the chosen place stays the same. If it is $5$, $6$, $7$, $8$ or $9$, it increases by $1$.
4. All the digits to the right of the chosen place become zeros.

:::premisli
A price rounded to the nearest thousand is $24\,000$ €. What are the lowest and the highest possible prices in whole euros?
---
The lowest is $23\,500$ €, because a five in the hundreds place already rounds up. The highest is $24\,499$ €, because $24\,500$ already rounds to $25\,000$.
:::

In the simulation below (Place values and rounding), use the arrows ▲ and ▼ to set the digit in each place. Choose “round to the nearest thousand” and change only the hundreds digit from $4$ to $5$. Watch how the arrow on the number line jumps from the left boundary to the right one.

## Rešeni primeri

### Example 1 (easier): writing in digits

In an advertisement for a house the price is written in words: *five million twenty thousand and eight euros*. Write the price in digits.

**Podatki:** the price in words: five million twenty thousand and eight euros
**Iščemo:** the price written in digits

:::formula
millions | thousands | ones; every period except the first has three digits, empty places are zeros
:::

**Rešitev:**

1. The millions period: “five million” gives $5$.
2. The thousands period: “twenty thousand” gives $20$. As we need three digits, we write $020$.
3. The ones period: “eight” gives $8$, with three digits $008$.
4. We put the groups together: $5\,020\,008$.
5. Check by reading: five million, twenty thousand, eight. It matches.

The house costs $5\,020\,008$ €.

### Example 2: ordering prices

Four flats cost $312\,500$ €, $98\,900$ €, $321\,050$ € and $312\,050$ €. Order the prices in ascending order.

**Podatki:** $312\,500$ €, $98\,900$ €, $321\,050$ €, $312\,050$ €
**Iščemo:** the prices from the lowest to the highest

:::formula
more digits means a greater number; with the same number of digits, the first different digit from the left decides
:::

**Rešitev:**

1. The number $98\,900$ has five digits, the other three have six. So it is the smallest, although it starts with $9$.
2. The other three prices have $3$ hundred thousands. In the ten thousands place $321\,050$ has a two, while the other two have a one. So $321\,050$ is the largest.
3. $312\,500$ and $312\,050$ are left. They are the same down to the thousands, and in the hundreds place $5 > 0$. So $312\,500$ is larger.
4. Written in order: $98\,900 < 312\,050 < 312\,500 < 321\,050$.

The cheapest flat costs $98\,900$ €, the most expensive one $321\,050$ €.

### Example 3 (harder): back from a rounded price

A used-car dealer says that a car costs “$15\,000$ €, rounded to the nearest thousand”. What can the real price in whole euros be? Give the lowest and the highest.

**Podatki:** rounded price $15\,000$ €, rounded to the nearest thousand, price in whole euros
**Iščemo:** the lowest and the highest possible real price

:::formula
when rounding to the nearest thousand, the hundreds digit decides: $0$ to $4$ down, $5$ to $9$ up
:::

**Rešitev:**

1. Prices from $14\,000$ onwards whose hundreds digit is at least $5$ round up to $15\,000$. The lowest of these is $14\,500$.
2. Prices from $15\,000$ onwards whose hundreds digit is at most $4$ round down to $15\,000$. The highest of these is $15\,499$.
3. Checking the boundaries: $14\,499 \approx 14\,000$ and $15\,500 \approx 16\,000$, so these two prices are already outside.

The real price can be from $14\,500$ € to $15\,499$ €.

### Example 4: now you

A municipality spent $2\,349\,950$ € on a new road. Round the amount to the nearest thousand and to the nearest hundred thousand.

**Podatki:** amount $2\,349\,950$ €
**Iščemo:** the amount rounded to the nearest thousand and the amount rounded to the nearest hundred thousand

:::formula
we look at one digit to the right of the chosen place: $0$ to $4$ down, $5$ to $9$ up
:::

**Rešitev:**

1. To the nearest thousand: the thousands digit is $9$, and to the right of it are the hundreds with the digit $9$. We round up. $9$ thousands and $1$ more is $10$ thousands, so the ten thousands place increases too.
2. To the nearest hundred thousand: the hundred thousands digit is $3$, and to the right of it are the ten thousands with the digit $4$.
3. Finish both numbers yourself.

:::premisli
What are the two rounded amounts?
---
To the nearest thousand $2\,350\,000$ €, to the nearest hundred thousand $2\,300\,000$ €. In the second case we do not look at the nines on the right, because only the digit $4$ decides.
:::

## Pogoste napake

**Comparing only by the first digit.** Anyone who thinks that $98\,900 > 312\,500$ because $9 > 3$ forgets about the number of digits. A six-digit number is always greater than a five-digit one. First count the digits, and only then compare them.

**Missing zeros.** Some people write “five million twenty thousand and eight” as $5\,208$ or $520\,008$. The digits move to the wrong places. Every period except the first must have three digits, so $5\,020\,008$.

**Rounding in steps.** Someone rounds the number $14\,457$ to the nearest thousand like this: $14\,460$, then $14\,500$, then $15\,000$. Each step brings a new error. The correct way is to look only at the hundreds: $4$ means down, so $14\,000$.

**A forgotten carry.** When $199\,600$ is rounded to the nearest thousand, the nine in the thousands place increases to $10$. If you write $190\,000$, you have left out the carry. There can be only one digit in one place: ten thousands are one more ten thousand, and ten ten-thousands are one more hundred thousand. So $199\,600 \approx 200\,000$.

## Povzetek

- We write large numbers in groups of three digits from the right: $6\,080\,250$.
- The periods are ones, thousands, millions; each has hundreds, tens and ones.
- Each place is worth ten times as much as the place to its right. Zeros keep digits in the right places.
- A million has six zeros, a billion nine; a billion is a thousand millions.
- Comparing: first the number of digits, then the first different digit from the left.
- Rounding: you look at one digit to the right of the chosen place; $0$ to $4$ down, $5$ to $9$ up; all zeros to the right.

## Drugače: Z analogijo

Imagine a cash desk in a bank where money is put into bigger and bigger bundles.

- You swap ten $1$ € coins for a $10$ € note.
- Ten $10$ € notes are one $100$ € note.
- Ten $100$ € notes are put into an envelope with $1\,000$ €.
- Ten envelopes go into a small box, ten small boxes into a crate, ten crates into a large crate with a million euros.

Each place in a number is one kind of bundle. The digit tells you how many bundles of this kind you have. There are never more than nine: you swap the tenth bundle for one of the bigger kind. This is exactly the carrying in $999\,999 + 1$ and when rounding $199\,600$ up.

A zero in the number is an empty drawer: you do not have this bundle, but the drawer must stay, otherwise the other bundles would move.

## Drugače: Bolj natančno

Place values are products made only of tens:

- a thousand: $10 \cdot 10 \cdot 10 = 1\,000$,
- a million: six tens multiplied together, $1\,000\,000$,
- a billion: nine tens multiplied together, $1\,000\,000\,000$.

After a billion comes a **trillion** (a thousand billions, twelve zeros). Careful when reading Slovenian news: the Slovenian word *bilijon* means a **trillion**, not a billion; the Slovenian word for a billion is *milijarda*.

When rounding to the nearest thousand, all the numbers with the same rounded result lie in an exactly determined range. All the natural numbers from $23\,500$ up to and including $24\,499$ round to $24\,000$. The middle, the digit $5$, rounds up by agreement. To the left of $24\,000$ these are the numbers from $23\,500$ to $23\,999$, to the right the numbers from $24\,000$ to $24\,499$: $500$ numbers on each side.

A rounded number is not “wrong”. It is an agreed precision: we say which places are important and replace the others with zeros.

## Preveri se

? A bill for a flat says $245\,300$ €. What does the digit $4$ mean in this number?
- $4$ €
~ The digit alone does not tell you the value; what matters is the place where it stands.
- $4\,000$ €
~ The thousands place is taken by the five. The four is one place further to the left.
+ $40\,000$ €
- $400\,000$ €
~ The two is in the hundred thousands place. The four is in the ten thousands place.
> From the right: ones $0$, tens $0$, hundreds $3$, thousands $5$, ten thousands $4$. The four means $40\,000$ €.

? Which list of prices is in ascending order?
- $97\,000 < 105\,000 < 99\,500 < 120\,000$
~ Here $105\,000$ comes before $99\,500$, although a six-digit number is greater than any five-digit number.
- $120\,000 < 105\,000 < 99\,500 < 97\,000$
~ This is the order from the highest price to the lowest, so it is descending. With the sign $<$ the statement is not true.
+ $97\,000 < 99\,500 < 105\,000 < 120\,000$
- $105\,000 < 120\,000 < 97\,000 < 99\,500$
~ Here only the first digit was compared ($1 < 9$), and the number of digits was not taken into account.
> The five-digit numbers are smaller than the six-digit ones. Between the five-digit ones the thousands digit decides ($97\,000 < 99\,500$), between the six-digit ones the ten thousands digit ($105\,000 < 120\,000$).

? What happens to the price $52\,000$ € if we write one more zero on the right?
- It stays the same, because a zero has no value.
~ The zero itself has no value, but it moves all the other digits one place to the left.
- It increases by $10$ €.
~ The added zero does not add ten, it changes the place of every digit.
+ It becomes ten times as large, $520\,000$ €.
- It becomes a thousand times as large.
~ It would be a thousand times as large if we added three zeros.
> Every digit moves one place to the left and every place is worth ten times as much, so the price is ten times as large: $520\,000$ €.

? Round $2\,649\,500$ € to the nearest hundred thousand.
- $2\,700\,000$ €
~ You get this by rounding in steps ($2\,650\,000$, then $2\,700\,000$). You may look at only one digit to the right.
- $2\,650\,000$ €
~ This is rounded to the nearest ten thousand, not hundred thousand.
+ $2\,600\,000$ €
- $3\,000\,000$ €
~ This is rounded to the nearest million.
> The hundred thousands digit is $6$, and to the right of it is $4$. We round down: $2\,600\,000$ €.

? How many $100$ € notes do you need for a million euros?
- $1\,000$
~ $1\,000$ notes of $100$ € are only $100\,000$ €, a tenth of a million.
+ $10\,000$
- $100\,000$
~ That would be $10\,000\,000$ €, ten times too much. Count the zeros: a million has six of them, a hundred has two.
- $100$
~ A hundred $100$ € notes are only $10\,000$ €.
> $1\,000\,000 : 100 = 10\,000$. You take two zeros away from a million, because a hundred has two zeros.

:::simboli
\text{period} | group of three places (hundreds, tens, ones) | | | periods: ones, thousands, millions
\text{hundreds digit} | the digit that decides when rounding to the nearest thousand | | | 0 to 4 down, 5 to 9 up
:::
