---
izvirnik: 56e3709d5305
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The five members of a school band greet each other before a concert. Everyone shakes hands with everyone else once. How many handshakes are there?

At the end of the concert the audience asks for an encore. The band has five songs ready, but two will be enough for the encore. How many choices of a pair of songs are there?

The two situations look different, but the answer in both is $10$. In both you choose two out of five things and you do not care which one comes first. Anyone who recognises this solves both problems with the same calculation. In competition problems the same idea also hides in counting lines through points, “everyone plays everyone” matches and committees.

## Razlaga

**Arranging in places.** A band has three songs: A, B and C. The concert list has three free slots:

```
 1. slot    2. slot    3. slot
   ___        ___        ___
   3    ·     2     ·    1
```

Any of the three songs can go in the first slot. One of the remaining two goes in the second. Only one is left for the third. By the product rule there are $3 \cdot 2 \cdot 1 = 6$ lists: ABC, ACB, BAC, BCA, CAB, CBA.

Every such arrangement of all the elements in a row is called a **permutation**. With $n$ elements there are $n \cdot (n - 1) \cdots 2 \cdot 1$ permutations. We write this product more briefly as $n!$ and read it “$n$ factorial”.

| $n$ | $n!$ |
|---|---|
| $3$ | $6$ |
| $4$ | $24$ |
| $5$ | $120$ |
| $6$ | $720$ |

:::premisli
The table shows that $720$ is exactly six times as much as $120$. Why exactly six times? Explain it with the slots on the list, not with a calculation.
---
The new song can stand in any of the $6$ slots, and the remaining five are arranged in $120$ ways: $6 \cdot 120 = 720$.
:::

**Only some places.** $8$ singers perform at a school singing competition, but there are three prizes: gold, silver and bronze. There are three places and eight candidates:

```
  gold     silver   bronze
   ___      ___      ___
    8   ·    7   ·    6
```

There are $8 \cdot 7 \cdot 6 = 336$ arrangements for the podium. We multiply only as many factors as there are places.

**When order does not count.** Now choose $2$ of the $4$ songs A, B, C, D for the encore, without deciding which one will be first. First count the ordered pairs: $4 \cdot 3 = 12$. Then arrange them in a table where the same row holds the same pair of songs. The curly brackets $\{\ \}$ mean that the order within the pair does not count:

| chosen pair | one order | the other order |
|---|---|---|
| $\{A, B\}$ | AB | BA |
| $\{A, C\}$ | AC | CA |
| $\{A, D\}$ | AD | DA |
| $\{B, C\}$ | BC | CB |
| $\{B, D\}$ | BD | DB |
| $\{C, D\}$ | CD | DC |

Each pair appears in two orders. So the number of choices without order is $12 : 2 = 6$.

With three songs out of eight there are $336$ ordered triples, the same as the number of podium arrangements ($8 \cdot 7 \cdot 6$). The number of groups without order is $336 : 6 = 56$.

A group of $k$ elements chosen from $n$ elements without order is called a **combination**. We write the number of them as $\binom{n}{k}$ and read it “$n$ choose $k$”:

$$\binom{n}{k} = \frac{n \cdot (n - 1) \cdots (n - k + 1)}{k!}$$

The numerator has as many factors as the denominator.

:::premisli
Why did we divide $336$ by $6$ above and not by $3$, even though we chose three songs?
---
Because the same triple appears $3! = 3 \cdot 2 \cdot 1 = 6$ times in the list of ordered triples, not three times. For example, A, B, C appears as ABC, ACB, BAC, BCA, CAB, CBA.
:::

In the simulation below (“Arrangements and choices”) set $n = 4$ and $k = 2$. Turn the switch “the order matters” on and off and watch how $12$ tiles shrink to $6$: the pairs AB and BA merge into one.

**Counting by the complement.** A drummer makes up a rhythm of $4$ beats. Each beat is a drum or a cymbal. How many rhythms have *at least one* cymbal? Let us draw all the rhythms as a rectangle:

```
+-------------------------------------+
|   all rhythms: 2 · 2 · 2 · 2 = 16   |
|   +--------------------------+      |
|   |  no cymbal: 1 rhythm     |      |
|   +--------------------------+      |
|   remainder = at least one cymbal   |
+-------------------------------------+
```

There are $16 - 1 = 15$ rhythms with at least one cymbal. When a question says “at least one” or “not all the same”, it is often easier to count the opposite (the **complement**) and subtract it from all the possibilities.

## Rešeni primeri

### Example 1 (easier): a photo of the band

Five musicians line up in a row for a photo. The singer must stand in the middle. In how many ways can they line up?

**Podatki:** $5$ musicians in a row, the singer in place $3.$
**Iščemo:** the number of arrangements

:::formula
Permutations of the others: $4! = 4 \cdot 3 \cdot 2 \cdot 1$
:::

**Rešitev:**

1. The singer's place is fixed, so there is $1$ possibility for her.
2. The other four are arranged in the four free places. This is a permutation of four: $4 \cdot 3 \cdot 2 \cdot 1 = 24$.
3. Answer: the musicians can line up in $24$ ways.

### Example 2: songs for a show

A choir has $7$ songs ready. It chooses $3$ for the school show, but will decide on the order only later. How many choices are there? How many would there be if it decided on the order at the same time?

**Podatki:** $n = 7$ songs, $k = 3$ chosen; first the order does not matter, then it does
**Iščemo:** the number of choices without order and with it

:::formula
$\binom{7}{3} = \dfrac{7 \cdot 6 \cdot 5}{3 \cdot 2 \cdot 1}$
:::

**Rešitev:**

1. Ordered triples: $7 \cdot 6 \cdot 5 = 210$. This is already the answer to the second question.
2. Each group of three songs appears $3 \cdot 2 \cdot 1 = 6$ times among the ordered triples.
3. So there are $210 : 6 = 35$ groups.
4. Answer: there are $35$ choices without order and $210$ with order.

### Example 3 (harder): a jury with at least one male teacher

A music school is choosing a three-member jury from $5$ female teachers and $4$ male teachers. There must be at least one male teacher on the jury. How many different juries are there?

**Podatki:** $5$ female teachers, $4$ male teachers, the jury has $3$ members, at least one male teacher; the roles on the jury are equal
**Iščemo:** the number of juries

:::formula
Complement: all juries $-$ juries without a male teacher $= \binom{9}{3} - \binom{5}{3}$
:::

**Rešitev:**

1. The roles are equal, so the order does not matter and we count combinations.
2. The number of all juries from $9$ people is $\dfrac{9 \cdot 8 \cdot 7}{3 \cdot 2 \cdot 1} = 84$.
3. The opposite of “at least one male teacher” is “female teachers only”: $\dfrac{5 \cdot 4 \cdot 3}{3 \cdot 2 \cdot 1} = 10$.
4. We subtract: $84 - 10 = 74$.
5. Answer: there are $74$ different juries.

### Example 4: your turn – a melody with a repeated note

A composer is putting together a melody of $4$ consecutive notes. She chooses each note from the $7$ notes of the scale (do, re, mi, fa, sol, la, ti), and notes may be repeated. How many melodies have at least one note that is repeated?

**Podatki:** $4$ notes in a row, $7$ notes to choose from, repetition allowed
**Iščemo:** the number of melodies in which some note is repeated

:::formula
Complement: all melodies $-$ melodies with different notes
:::

**Rešitev:**

1. All melodies: each of the $4$ notes has $7$ possibilities, so $7 \cdot 7 \cdot 7 \cdot 7 = 2401$.
2. The opposite of “at least one note is repeated” is “all four notes are different”. Count these melodies and subtract them.

:::premisli
How many melodies have four different notes and how many melodies have a repeated note?
---
Different notes: $7 \cdot 6 \cdot 5 \cdot 4 = 840$. The number of melodies with a repeated note is $2401 - 840 = 1561$.
:::

## Pogoste napake

- **Order where there is none.** For a jury of three equal members some people calculate $9 \cdot 8 \cdot 7 = 504$. This counts each jury six times. Ask yourself: would swapping two of the chosen people give a new outcome? If not, divide by $k!$.
- **Dividing by $k$ instead of $k!$.** For three songs out of eight someone calculates $336 : 3 = 112$. But the same triple has $3 \cdot 2 \cdot 1 = 6$ orders, not $3$. The correct answer is $56$.
- **“First I choose one, then any two.”** For a jury with at least one male teacher someone chooses a male teacher ($4$ ways) and then any two of the other eight ($28$ ways), so $4 \cdot 28 = 112$. This counts a jury with two male teachers twice, because either of them can be “the first”, and a jury with three male teachers three times. Use the complement.
- **The wrong complement.** The opposite of “at least one male teacher” is not “exactly one male teacher” but “no male teacher”. Before you subtract, write the opposite statement as a full sentence.
- **The factorial as a sum.** $5!$ is not $5 + 4 + 3 + 2 + 1 = 15$ but $5 \cdot 4 \cdot 3 \cdot 2 \cdot 1 = 120$.

## Povzetek

- **Permutations:** we arrange $n$ different elements in a row in $n! = n \cdot (n - 1) \cdots 1$ ways.
- **Arrangements in $k$ places** out of $n$ candidates: $n \cdot (n - 1) \cdots (n - k + 1)$, as many factors as there are places.
- **Combinations (choice without order):** we divide the ordered choices by $k!$, because each group has $k!$ orders: $\binom{n}{k} = \dfrac{n(n-1)\cdots(n-k+1)}{k!}$.
- The deciding question: does swapping two of the chosen elements give a new outcome? Yes → arrangement, no → combination.
- **Complement:** with “at least one” or “not all”, count everything and subtract the opposite cases.
- Handshakes among $n$ people, “everyone plays everyone” matches, lines through $n$ points (no three on the same line): they are all $\binom{n}{2}$.

## Drugače: Z analogijo

Imagine two kinds of photo.

**A podium photo** has a left, a middle and a right. If you swap two people, you get a different picture. That is an arrangement: it matters who stands where.

**A group selfie in a lift**, though, is just a crowd. Who is closer to the camera does not matter. All that matters is who is in the picture. That is a combination.

You can “take apart” every selfie of a group of three people into $3! = 6$ podium photos. So there are six times fewer selfies than podium photos. When you do not know whether to divide in a problem, imagine which photo you are taking.

## Drugače: Iz vsakdanjega življenja

- **Pizza:** in a pizzeria you choose $3$ toppings out of $8$. Ham, mushrooms, olives is the same pizza as olives, ham, mushrooms. There are $\dfrac{8 \cdot 7 \cdot 6}{3 \cdot 2 \cdot 1} = 56$ pizzas.
- **League:** in a league with $6$ teams everyone plays everyone once. There are $\dfrac{6 \cdot 5}{2} = 15$ matches, because the match A against B is the same as B against A.
- **Board rota:** six pupils agree on who will clean the board from Monday to Friday, a different one each day. The days are different, so the order matters: $6 \cdot 5 \cdot 4 \cdot 3 \cdot 2 = 720$ rotas.
- **Password:** a four-digit PIN with at least one zero: there are $10\,000$ codes in total, $9 \cdot 9 \cdot 9 \cdot 9 = 6561$ codes without a zero, and $10\,000 - 6561 = 3439$ codes with a zero.

## Preveri se

? Which problem is about choosing without order?
- A band decides in what sequence it will play $4$ songs.
~ A sequence of songs is an arrangement: ABCD and BACD are different concerts.
+ A school buys $3$ new instruments out of $7$ on offer.
- A jury awards a gold, a silver and a bronze prize.
~ The prizes are different, so swapping two winners gives a new outcome. The order matters.
> The instruments bought are just a group: guitar, bass and drum is the same purchase as drum, guitar and bass.

? Order from smallest to largest: $A$ = the number of orders of $4$ songs, $B$ = the number of choices of $2$ songs out of $6$ without order, $C$ = the number of three-digit codes made from the digits $1$, $2$, $3$, which may be repeated.
- $A < B < C$
~ $A = 4! = 24$, not $4$. The factorial grows quickly.
+ $B < A < C$
- $B < C < A$
~ In $C$ each of the three places has $3$ possibilities: $3 \cdot 3 \cdot 3 = 27$, which is more than $24$.
> $B = \dfrac{6 \cdot 5}{2} = 15$, $A = 4 \cdot 3 \cdot 2 \cdot 1 = 24$, $C = 3 \cdot 3 \cdot 3 = 27$.

? What happens to the number of orders when you add a sixth song to a list of $5$ songs?
- It increases by $6$.
~ The new song does not add just six lists: each old list splits into $6$ new ones, because the new song goes into any of the $6$ slots.
- It doubles.
~ The new song has $6$ possible slots, not $2$. The factor is $6$.
+ It is multiplied by $6$.
> $6! = 6 \cdot 5! = 6 \cdot 120 = 720$.

? At a rehearsal $8$ musicians greet each other so that everyone shakes hands with everyone else once. How many handshakes are there?
- $64$
~ $8 \cdot 8$ also counts shaking hands with yourself, and each pair twice.
- $56$
~ $8 \cdot 7$ counts each handshake twice: Ana–Bor and Bor–Ana are the same handshake. Divide by $2$.
+ $28$
> This is a choice of $2$ out of $8$ without order: $\dfrac{8 \cdot 7}{2} = 28$.

? A rhythm has $5$ beats. Each one is a drum beat (B) or a pause (P). How many rhythms have at least two drum beats?
- $31$
~ You subtracted only the rhythm without a B. You forgot to subtract the $5$ rhythms with exactly one B as well.
- $10$
~ These are the rhythms with *exactly* two Bs. “At least two” also includes three, four and five.
+ $26$
- $32$
~ These are all the rhythms. You have to subtract those with fewer than two Bs.
> There are $2^5 = 32$ rhythms in total. $1$ has no B, $5$ have one B. That leaves $32 - 1 - 5 = 26$.

:::simboli
n | the number of all elements | | |
k | the number of chosen elements | | | k ≤ n
:::
