---
izvirnik: a8781b5a130d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take $5$ pebbles and $4$ cups or glasses. Share the pebbles out among the cups however you like. Try to do it so that there is at most one pebble in each cup.

It cannot be done. No matter how hard you try, at least two pebbles end up in some cup. Repeat the experiment with $9$ pebbles and $4$ cups: now at least three always end up in some cup.

This simple experiment is the heart of **Dirichlet's principle** (also called the pigeonhole principle). In competitions you use it to prove that something *certainly exists*: two days with the same weather, two birds in the same tree, two points close together. And you do not even know which two they are.

## Razlaga

**From invariants to boxes.** With invariants we proved that a goal *cannot* be reached. Dirichlet's principle does exactly the opposite: it proves that something *must* happen. The two methods have something in common: you do not try out all the possibilities, but find one reason that holds for all of them at once.

| | Invariant | Dirichlet's principle |
|---|---|---|
| What we prove | that something cannot be reached | that something certainly exists |
| What we look for | a property that does not change | boxes for objects |
| Typical answer | “never” | “always at least …” |

**The principle.** We have $n$ boxes and share out $n + 1$ objects among them. Then at least one box contains at least $2$ objects.

**Why it holds.** We prove it by **contradiction**: we assume the opposite and show that this cannot be true. Suppose there is at most one object in each box. Then there are at most $n$ objects altogether. But we have $n + 1$ of them. This is a contradiction, so the assumption is false.

:::premisli
You have $n$ objects and $n$ boxes. Are there certainly two in some box? Predict before you look.
---
No. Each object can go into its own box, and none is doubled up. The principle requires at least one object *more* than there are boxes.
:::

**More objects.** What if there are many more objects? A more general form holds: if there are more than $k \cdot n$ objects, then some box contains at least $k + 1$ objects. The proof is the same: if there were at most $k$ in each box, there would be at most $k \cdot n$ altogether.

In short: you divide the number of objects by the number of boxes and **round** the result **up**. For $9$ pebbles and $4$ cups $9 : 4 = 2.25$, which rounds up to $3$.

**How this differs from the average.** The average of $2.25$ pebbles does not exist in reality. Because pebbles come whole, at least one cup must exceed the average, so it must have at least $3$.

In the simulation below (Dirichlet's principle), set the boxes to $n = 4$ and the objects to $N = 9$. Then increase the number of objects to $12$ and on to $13$. Watch at which number of objects the guaranteed number in one box jumps from $3$ to $4$.

**The worst case.** For the question “what is the smallest number we must take so that certainly …”, imagine an **unlucky person** who always has the worst possible luck: their objects are spread out as evenly as possible, so that the goal is not yet reached. Only one more object is certain to reach the goal.

:::premisli
Why is the worst case an *even* distribution and not a heap of all the objects in one box?
---
Because piling them up in one box reaches the goal sooner. With an even distribution there are as few objects as possible in each box, so the goal is reached as late as possible.
:::

**The hardest part is choosing the boxes.** In a problem about the weather, the boxes are the types of weather. In a problem about numbers, the boxes can be even and odd, or pairs of numbers. In geometry the boxes are parts of a shape. Ask yourself: what do I want to prove about two objects? A box should be such that two objects in the same box already satisfy it.

## Rešeni primeri

### Example 1 (easier): April weather

For each day of April a meteorologist records one of four types of weather: sunny, cloudy, rainy or snowy. April has $30$ days. What is the smallest number of days with the same weather that must have been recorded?

**Podatki:** $30$ days (objects), $4$ types of weather (boxes)
**Iščemo:** the smallest number of days that certainly belongs to the same type of weather

:::formula
If there are more than $k \cdot n$ objects, some box contains at least $k + 1$ objects.
:::

**Rešitev:**

1. The boxes are the types of weather, $n = 4$; the objects are the days.
2. We look for the largest $k$ for which $k \cdot n$ is still less than $30$: $4 \cdot 7 = 28$, which is less than $30$. So some box contains at least $8$ days.
3. Is $8$ really the best answer? The distribution $8 + 8 + 7 + 7 = 30$ shows that more than $8$ is not guaranteed.
4. Answer: there were certainly at least $8$ days with the same weather.

### Example 2: nuts in the dark

A cloth bag contains $10$ chestnuts, $8$ acorns and $5$ walnuts. You take them out without looking. (a) What is the smallest number you must take to be certain of $3$ of the same kind? (b) What is the smallest number to be certain of $3$ acorns?

**Podatki:** $10$ chestnuts, $8$ acorns, $5$ walnuts; $3$ kinds
**Iščemo:** the smallest number taken for (a) $3$ of the same kind and (b) $3$ acorns

:::formula
The worst case: the largest number you can take *without* reaching the goal, $+1$.
:::

**Rešitev:**

1. (a) The boxes are the three kinds. The unlucky person takes $2$ of each kind and does not yet have three of the same: $3 \cdot 2 = 6$.
2. The next one falls into a box that already contains two: $6 + 1 = 7$.
3. (b) Now we are interested in only one box. The unlucky person first picks everything that is not an acorn, and then $2$ acorns: $10 + 5 + 2 = 17$.
4. The next one is certainly an acorn: $17 + 1 = 18$.
5. Answer: for $3$ of the same kind you need to take $7$, but for $3$ acorns as many as $18$.

### Example 3 (harder): pairs with a sum of $21$

From the numbers $1, 2, \dots, 20$ we choose several different ones. What is the smallest number we must choose so that among those chosen there are certainly two with a sum of $21$?

**Podatki:** the numbers from $1$ to $20$, we choose different numbers
**Iščemo:** the smallest number of chosen numbers that guarantees a pair with a sum of $21$

:::formula
The boxes are the pairs $\{1, 20\}, \{2, 19\}, \dots, \{10, 11\}$; each pair has a sum of $21$.
:::

**Rešitev:**

1. We choose the boxes so that two numbers in the same box already give a sum of $21$. Each number $a$ has exactly one “partner” $21 - a$.
2. There are $20 : 2 = 10$ pairs. That is $10$ boxes.
3. If we choose $11$ numbers, then by the principle two of them are in the same pair, and their sum is $21$.
4. Is $10$ enough? No: we choose $1, 2, \dots, 10$. The largest sum of two of them is $9 + 10 = 19$, which is less than $21$.
5. Answer: we must choose at least $11$ numbers; with $10$ numbers a pair is not yet guaranteed.

### Example 4: your turn – three measurements

On three days a weather station measures the morning temperature in whole degrees (it may also be below zero). Prove that among the three measurements there are two whose sum is even.

**Podatki:** $3$ integers (temperatures)
**Iščemo:** a proof that two of them have an even sum

:::formula
Boxes: even numbers and odd numbers. The sum of two numbers of the same parity is even.
:::

**Rešitev:**

1. There are two boxes: “even” and “odd”.
2. The objects are the three measurements, which is more than $2$.
3. Finish it yourself:

:::premisli
What follows from the principle, and why is the sum of those two measurements even?
---
By the principle two measurements are in the same box, so they have the same parity. Even $+$ even is even, and odd $+$ odd is also even. So their sum is even.
:::

## Pogoste napake

- **“In every box” instead of “in some box”.** With $13$ birds in $12$ trees someone concludes that there are two in every tree. The principle only says that there is *at least one* tree with two; others may be empty.
- **Forgetting the $+1$.** With $n$ objects in $n$ boxes nothing is guaranteed. For “what is the smallest number”, always work out the worst case and add $1$.
- **Rounding down.** With $30$ days and $4$ types of weather $30 : 4 = 7.5$. The answer is not $7$, because then there would be at most $28$ days altogether. You round up: $8$.
- **For a specific kind we count only that kind.** Anyone who answers $3$ or $7$ to “certainly $3$ acorns” forgets that the unlucky person may first pick all the chestnuts and walnuts.
- **Too many boxes.** If there are as many boxes as objects, or more, the principle tells you nothing. Choose larger boxes so that there are fewer of them.

## Povzetek

- Dirichlet's (pigeonhole) principle: $n + 1$ objects in $n$ boxes, some box contains at least $2$.
- In general: more than $k \cdot n$ objects in $n$ boxes, some box contains at least $k + 1$ (number of objects : number of boxes, rounded up).
- Proof by contradiction: if there were at most $k$ in each box, there would be at most $k \cdot n$ altogether.
- The principle says that the box exists, but not which one it is.
- “The smallest number to be certain”: the worst case (as evenly as possible, or everything else) and $+1$.
- The key is the choice of boxes: two objects in the same box must already satisfy what we are proving (parity, pairs with the same sum, parts of a shape).
- In the answer also give an example showing that a smaller number is not enough.

## Drugače: Na sliki

Seven birds land on three branches. We draw each bird as `o` and the branches as boxes:

```
branch A | o o o |
branch B | o o   |
branch C | o o   |
```

In the worst arrangement no branch has three birds yet: two sit on each, which is six birds. The seventh has no empty choice left: wherever it lands, a branch with three appears. The picture also shows that more than three birds are not guaranteed, because the arrangement $3 + 2 + 2 = 7$ exists.

Draw a geometry problem in the same way. In a square meadow with side $2\,\text{m}$ there are $5$ molehills. Let us show that two molehills are close together. Cut the square into $4$ small squares with side $1\,\text{m}$; these are the boxes. Five molehills in four boxes: two are in the same small square, so they are at most the diagonal of the small square apart, which is approximately $1.41\,\text{m}$.

## Drugače: Iz vsakdanjega življenja

- **Birth months.** A year has $12$ months. Among $13$ classmates there are certainly two born in the same month. Among $12$ not necessarily, since each could be born in a different month.
- **Socks in the dark.** A drawer contains black and white socks. Three socks taken out certainly give a pair of the same colour, because there are only two colours.
- **The cloakroom at school.** If there are $25$ pupils and $24$ coat hooks, somebody shares a hook. We do not know who, but we do know that it must happen.

In all these cases you ask yourself the same thing: what are the boxes, how many are there and how many objects are there.

## Preveri se

? $7$ birds are sitting in $3$ trees. Which arrangement shows that the principle does **not** guarantee more than $3$ birds in one tree?
- $7, 0, 0$
~ Such an arrangement is possible, but it has $7$ birds in one tree. It does not show that $3$ is the most that is guaranteed.
+ $3, 2, 2$
- $2, 2, 2$
~ There are only $6$ birds here. With $7$ birds it is impossible for all the trees to have at most two; that is exactly the principle.
- $4, 2, 1$
~ There are $4$ birds in one tree. You have to show an arrangement in which no tree has more than $3$.
> The arrangement $3 + 2 + 2 = 7$ has at most $3$ birds in a tree, so more than $3$ is not guaranteed. But the principle guarantees at least $3$, because with at most $2$ in a tree there would be at most $6$ birds altogether.

? In a forest there are $1\,000\,000$ trees, each with at most $200\,000$ leaves. What is the smallest number of trees that certainly have the same number of leaves? Look for the largest number that the principle still **guarantees**.
- $2$
~ Two trees are indeed guaranteed, but the principle guarantees more. There are $200\,001$ boxes, but almost five times as many trees.
+ $5$
- $50$
~ You divided the number of trees by $20\,000$ instead of by $200\,001$ (the number of boxes).
- None, because all the trees are different.
~ The trees are different, but their numbers of leaves can be the same. There are fewer boxes (numbers of leaves) than trees.
> The boxes are the possible numbers of leaves from $0$ to $200\,000$, which is $200\,001$ boxes. Because $200\,001 \cdot 4 = 800\,004$ is less than a million, some box contains at least $5$ trees.

? Why do $12$ classmates **not** guarantee two with a birthday in the same month?
- Because the probability of this is small.
~ The principle is not about probability but about what is certain. With $12$ a pair is even very likely, but not certain.
+ Because each could be born in a different month.
- Because February has fewer days than the other months.
~ The length of the months does not matter. The boxes are the months; all that counts is that there are $12$ of them.
> There are as many objects as boxes, so each can go into its own box. Only classmate number $13$ guarantees a pair.

? We record the weather as sunny, cloudy or rainy. What is the smallest number of days we must record so that there are certainly at least $5$ days with the same weather?
- $12$
~ This is the worst case ($4$ days of each type), which does not yet reach the goal. You have to add $1$.
+ $13$
- $15$
~ This is $3 \cdot 5$. You get this if you require $5$ days for *each* type, not for one.
- $5$
~ Five days can be of different types. The unlucky person spreads the days out as evenly as possible.
> The worst case: $4$ days of each type, which is $3 \cdot 4 = 12$ days without five the same. The thirteenth day guarantees five the same.

? We draw $5$ points in an equilateral triangle with side $2\,\text{cm}$. Which boxes do you choose to prove that two of the points are at most $1\,\text{cm}$ apart?
- Two halves of the triangle.
~ One half will indeed contain at least $3$ points, but a half is too big: two points in it can be more than $1\,\text{cm}$ apart.
+ Four equilateral triangles with side $1\,\text{cm}$, which you get by joining the midpoints of the sides.
- Five triangles, one for each point.
~ There are as many boxes as points, so the principle tells you nothing. There must be fewer boxes than objects.
> The line segments between the midpoints of the sides divide the triangle into $4$ triangles with side $1\,\text{cm}$. Five points in $4$ boxes: two are in the same small triangle, so they are at most $1\,\text{cm}$ apart.

:::simboli
n | number of boxes | | |
k | number of objects per box that some box exceeds | | | with more than k · n objects, some box contains at least k + 1
:::
