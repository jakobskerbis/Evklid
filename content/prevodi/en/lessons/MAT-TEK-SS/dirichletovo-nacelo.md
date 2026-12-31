---
izvirnik: 5f7acbad4f83
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the table lie ten receipts from a shop, in the order in which the till printed them. The amounts are arbitrary: €$2.37$, €$1.48$, €$4.09$ and so on. The claim: among them you can always find one receipt or several consecutive receipts whose total has a zero in the last place, such as €$17.90$.

At first glance this is impossible to guarantee. Nobody chose the amounts on purpose, and there is a huge number of combinations. And yet the claim is true for any ten receipts. The proof is only a few lines long and rests on an observation that every child understands: if there are more pigeons than holes in the pigeon loft, there are at least two pigeons in some hole.

This observation is called **Dirichlet's principle** (also the pigeonhole principle). In competitions it is one of the most powerful tools for proving that something **definitely exists**.

## Razlaga

Let us start with a picture. We distribute $5$ coins among the $4$ pockets of a jacket in any way we like.

:::risba skica
opis: Four pockets, labelled Ž1 to Ž4 (from žep, the Slovenian word for pocket). There is one coin in each pocket. The fifth coin is in pocket Ž1, which therefore has 2 coins.
območje: 0; 0 .. 9; 3,6
enota: 34
pravokotnik: 0,3; 0,4 .. 2,1; 2,4 | modra
pravokotnik: 2,5; 0,4 .. 4,3; 2,4 | modra
pravokotnik: 4,7; 0,4 .. 6,5; 2,4 | modra
pravokotnik: 6,9; 0,4 .. 8,7; 2,4 | modra
krog: 1,2; 1 | 0,35 | siva polno
krog: 3,4; 1 | 0,35 | siva polno
krog: 5,6; 1 | 0,35 | siva polno
krog: 7,8; 1 | 0,35 | siva polno
krog: 1,2; 1,8 | 0,35 | oranžna polno
napis: 1,2; 2,9 | Ž1: 2 | sredina
napis: 3,4; 2,9 | Ž2: 1 | sredina
napis: 5,6; 2,9 | Ž3: 1 | sredina
napis: 7,8; 2,9 | Ž4: 1 | sredina
:::

Let us try to distribute the coins as evenly as possible. The first four each go into their own pocket. For the fifth there is no empty pocket left, so it joins another coin. No matter where we put it, some pocket has at least $2$ coins.

The important word is **definitely**. We are asking what is true for every distribution, even the least favourable one. The least favourable is the most even one: a coin that we put into an already fuller pocket only helps us. That is why we always think about it. Distributing coins among $4$ pockets:

| coins | most even | definitely at least |
|---|---|---|
| $4$ | $1, 1, 1, 1$ | $1$ |
| $5$ | $2, 1, 1, 1$ | $2$ |
| $8$ | $2, 2, 2, 2$ | $2$ |
| $9$ | $3, 2, 2, 2$ | $3$ |
| $13$ | $4, 3, 3, 3$ | $4$ |

The guaranteed number grows immediately after each multiple of the number of pockets: at $5$, $9$, $13$.

:::premisli
How many coins must you put into $4$ pockets so that some pocket definitely has at least $5$ coins? Explain also why one coin fewer is not enough.
---
$17$. With $16$ coins the distribution $4, 4, 4, 4$ is still possible. The seventeenth coin has to go into some pocket with four.
:::

In the simulation below, “Generalised Dirichlet's principle”, set $5$ boxes and increase the number of objects from $1$ to $16$. Watch at which numbers of objects the guaranteed number increases: at $6$, $11$ and $16$.

In competition problems the boxes are not drawn. You have to invent them yourself, and that is the whole art. The boxes must be such that two objects in the same box already give the property we are proving. An example: in a shop you choose $6$ items with prices in whole euros. We claim that two of the items have prices whose difference is divisible by $5$. The boxes are the remainders on division by $5$: $0$, $1$, $2$, $3$, $4$. Six prices in five boxes give two prices with the same remainder, and their difference is divisible by $5$.

:::premisli
Is the claim about a difference divisible by $5$ also true for only $5$ items? Why?
---
No. The prices €$1$, €$2$, €$3$, €$4$ and €$5$ have five different remainders, so no difference is divisible by $5$. There must be more objects than boxes.
:::

The boxes can also be intervals. Among $11$ items with prices from €$0.01$ to €$10.00$ there are definitely two whose prices differ by less than €$1$. We divide the prices into $10$ boxes: up to and including €$1$, over €$1$ up to and including €$2$, …, over €$9$ up to and including €$10$. Two of the $11$ prices fall into the same box, so their difference is less than €$1$.

Only now let us write everything with symbols. We have $N$ objects and $n$ boxes. The ceiling $\lceil x \rceil$ is the smallest integer that is not less than $x$, for example $\lceil 2.25 \rceil = 3$ and $\lceil 2 \rceil = 2$.

**The generalised Dirichlet principle:** some box contains at least

$$g = \left\lceil \frac{N}{n} \right\rceil$$

objects. Proof by contradiction. Because $g$ is the smallest integer that is not less than $\frac{N}{n}$, we have $g - 1 < \frac{N}{n}$. If every box had at most $g - 1$ objects, there would be fewer than $n \cdot \frac{N}{n} = N$ altogether.

We often need the question the other way round. With $n \cdot m$ objects a distribution with $m$ in each box is still possible. For some box to have definitely at least $m + 1$ objects, the smallest number of objects needed is

$$N = n \cdot m + 1$$

Two more generalisations. **Average:** among the numbers $x_1, \dots, x_n$ at least one is greater than or equal to their average and at least one is less than or equal to it.

**Infinite form:** if we distribute infinitely many objects among finitely many boxes, some box contains infinitely many objects. An example: in every infinite sequence of natural numbers some last digit appears infinitely many times, because there are only $10$ digits.

## Rešeni primeri

### Example 1 (easier): coins from a money box

A money box contains many coins of all $8$ kinds of euro coin ($1$, $2$, $5$, $10$, $20$ and $50$ cents and €$1$ and €$2$). How many coins must you shake out of it without looking so that you definitely have $3$ coins of the same kind?

**Podatki:** $8$ kinds of coin, enough of each; we want at least $3$ of the same kind
**Iščemo:** the smallest number of coins $N$

:::formula
$N = n \cdot m + 1$, where $n$ is the number of boxes and $m + 1$ the desired number in one box
:::

**Rešitev:**

1. The boxes are the kinds of coin: $n = 8$. We want $3 = m + 1$, so $m = 2$.
2. The least favourable case: $2$ coins of each kind, which is $16$ coins without three the same. So $16$ is not enough.
3. $N = 8 \cdot 2 + 1 = 17$: the seventeenth coin is the third of some kind.
4. Answer: you must shake out $17$ coins.

### Example 2: prices that add up to €21

On a shelf there are $20$ items with the prices €$1$, €$2$, …, €$20$ (each price once). How many items must you choose so that among them there are definitely two that together cost exactly €$21$?

**Podatki:** $20$ items, prices from €$1$ to €$20$, all different; the required sum is €$21$
**Iščemo:** the smallest number of chosen items $N$

:::formula
The boxes are the pairs of prices $\{c, 21 - c\}$; $N = n + 1$
:::

**Rešitev:**

1. We group the prices into pairs with the sum $21$: $\{1, 20\}$, $\{2, 19\}$, …, $\{10, 11\}$. There are $n = 10$ boxes.
2. If you choose $11$ items, two of them are in the same pair, so together they cost €$21$.
3. Ten is not enough: for the items from €$1$ to €$10$ the largest sum of two is $10 + 9 = 19$ euros.
4. Answer: you must choose $11$ items.

### Example 3 (harder): ten receipts

Prove the claim from the introduction: among $10$ receipts with amounts in whole cents, following one another in a row, there is always one receipt or several consecutive receipts whose total in cents is divisible by $10$.

**Podatki:** the amounts $a_1, a_2, \dots, a_{10}$ in cents, integers, in the given order
**Iščemo:** a proof that for some $i < j$ the sum $a_{i+1} + \dots + a_j$ is divisible by $10$

:::formula
Partial sums $S_j = a_1 + \dots + a_j$ and $S_j - S_i = a_{i+1} + \dots + a_j$; the boxes are the remainders on division by $10$
:::

**Rešitev:**

1. We calculate the $10$ partial sums $S_1, S_2, \dots, S_{10}$. A sum of consecutive receipts is the difference of two partial sums.
2. If some $S_j$ has the remainder $0$, the receipts we are looking for are the first to the $j$-th.
3. Otherwise all $10$ sums have remainders between $1$ and $9$. That is $10$ objects in $9$ boxes, so some $S_i$ and $S_j$, $i < j$, have the same remainder.
4. The difference of sums with the same remainder is divisible by $10$, and this difference is exactly $a_{i+1} + \dots + a_j$. This proves the claim.
5. A numerical example. The receipts in cents and the remainders of the partial sums:

| $j$ | $a_j$ | $S_j$ | remainder |
|---|---|---|---|
| $1$ | $237$ | $237$ | $7$ |
| $2$ | $148$ | $385$ | $5$ |
| $3$ | $409$ | $794$ | $4$ |
| $4$ | $512$ | $1306$ | $6$ |
| $5$ | $356$ | $1662$ | $2$ |
| $6$ | $91$ | $1753$ | $3$ |
| $7$ | $274$ | $2027$ | $7$ |
| $8$ | $184$ | $2211$ | $1$ |
| $9$ | $625$ | $2836$ | $6$ |
| $10$ | $718$ | $3554$ | $4$ |

6. The remainder $7$ repeats at $S_1$ and $S_7$: $S_7 - S_1 = 2027 - 237 = 1790$. The receipts from the second to the seventh cost €$17.90$ altogether.
7. Answer: such consecutive receipts always exist; in the example they are receipts $2$ to $7$.

### Example 4: your turn – a hundred receipts

A till has issued $100$ receipts. Each amount is a whole number of euros from €$1$ to €$20$. Prove that at least $5$ receipts have the same amount. Are $6$ receipts with the same amount also guaranteed?

**Podatki:** $N = 100$ receipts, the amounts are integers from $1$ to $20$ (€)
**Iščemo:** the guaranteed number of receipts with the same amount $g$; whether $g \ge 6$

:::formula
$g = \left\lceil \dfrac{N}{n} \right\rceil$
:::

**Rešitev:**

1. The boxes are the possible amounts: $n = 20$.
2. The objects are the receipts: $N = 100$.
3. Calculate $g$ yourself and answer the second question with the least favourable distribution:

:::premisli
What is $g$, and are $6$ equal amounts guaranteed?
---
$g = \left\lceil \frac{100}{20} \right\rceil = 5$. Six are not guaranteed: $5$ receipts with each of the $20$ amounts make exactly $100$ receipts, and no amount appears six times.
:::

## Pogoste napake

- **As many objects as boxes.** With $12$ customers and $12$ months all of them can have their birthdays in different months. The principle requires $N > n$.
- **The $+1$ is missing.** In Example 1 the answer $16$ is wrong, because a distribution with $2$ coins of each kind is still possible. Always write down the least favourable distribution and add one object to it.
- **The floor instead of the ceiling.** With $9$ coins in $4$ pockets we have $\frac{9}{4} = 2.25$. The guaranteed number is $\lceil 2.25 \rceil = 3$, not $2$.
- **The principle tells you which box is full.** It does not. It only says that such a box exists, not which one, and not that all the boxes have that many.
- **Badly chosen boxes.** In Example 2 the boxes “even price” and “odd price” do not help: two even prices do not necessarily add up to $21$. Two objects in the same box must give the required property.

## Povzetek

- Dirichlet's principle: if there are $N$ objects in $n$ boxes and $N > n$, some box has at least $2$ objects.
- Generalised: some box has at least $\left\lceil \frac{N}{n} \right\rceil$ objects.
- For a guaranteed $m + 1$ objects in the same box you need at least $n \cdot m + 1$ objects; fewer are not enough because of the even distribution.
- You check “definitely” with the least favourable, most even distribution.
- You invent the boxes yourself: remainders, pairs with a given sum, intervals, partial sums.
- Generalisations: at least one number is greater than or equal to the average; infinitely many objects in finitely many boxes give a box with infinitely many objects.

## Drugače: Z analogijo

Imagine a prankster who wants to prove you wrong. You claim “some box will have at least $3$”, and he distributes the objects so as to break the claim. The prankster's best strategy is evenness: he fills each box up to $2$ until he can go no further. When all the boxes are filled up to $2$, the next object has to create a triple. Dirichlet's principle says exactly when the prankster runs out of room.

The same thought with an average: $13$ coins in $4$ pockets mean $3.25$ coins per pocket on average. Not all the pockets can be below average, otherwise the sum would be less than $13$. Some pocket has at least $3.25$ coins, and since the number of coins is an integer, at least $4$.

## Drugače: Iz vsakdanjega življenja

- **Socks in the dark.** A drawer contains black and white socks. Three taken without looking definitely give a pair of the same colour: the $2$ colours are the boxes.
- **Customers and birthdays.** Among $367$ customers at least two have their birthday on the same day, because a year has at most $366$ days.
- **Giving change.** A till has $6$ compartments for coins by value. Anyone who throws $13$ coins into them without looking definitely has at least $3$ in some compartment, because $\lceil \frac{13}{6} \rceil = 3$.
- **Codes on receipts.** A short check code on a receipt has only a limited number of values. There are more receipts, so two different receipts necessarily have the same code; the code therefore cannot be completely unique.

## Preveri se

? A shopkeeper claims: “Among $13$ regular customers at least two have their birthday in the same month.” What are the boxes in this argument and what are the objects?
- The boxes are the customers, the objects are the months.
~ We distribute the objects among the boxes. Each customer “falls” into their month, so the customers are the objects.
+ The boxes are the months ($12$), the objects are the customers ($13$).
- The boxes are the days of the year, the objects are the customers.
~ There are $365$ days, more than customers, so such boxes give nothing. The claim is about months.
> $13$ customers in $12$ months: because $13 > 12$, two customers have the same month.

? Order the cases from the smallest to the largest guaranteed number of objects in some box.
1. $5$ coins in $4$ pockets
2. $7$ receipts in $3$ folders
3. $20$ customers in $6$ working days
4. $9$ coins in $2$ pockets
> The guaranteed numbers are $\lceil \frac{5}{4} \rceil = 2$, $\lceil \frac{7}{3} \rceil = 3$, $\lceil \frac{20}{6} \rceil = 4$ and $\lceil \frac{9}{2} \rceil = 5$.

? What happens in Example 2 if the items on the shelf have prices from €$1$ to €$21$ and we are looking for two with a total price of €$22$? How many items must you then choose?
- $11$
~ There are still $10$ pairs with the sum $22$, but the price €$11$ has no partner and is a box on its own. There are $11$ boxes.
+ $12$
- $21$
~ These are all the items on the shelf; you do not need to take that many. The boxes are pairs, so one item more than there are boxes is enough.
> The pairs $\{1, 21\}$, …, $\{10, 12\}$ and the single price €$11$ give $11$ boxes. With $11$ items it is still possible to have no pair (choose €$1$ to €$11$), but the twelfth item completes one.

? The picture shows $9$ coins in $5$ boxes. How many more coins must you add, wherever you put them, so that some box definitely has at least $3$ coins?
:::risba skica
opis: Five boxes P1 to P5. In boxes P1, P2, P3 and P4 there are 2 coins each, in box P5 there is 1 coin. 9 coins altogether.
območje: 0; 0 .. 10; 3,6
enota: 30
pravokotnik: 0,2; 0,3 .. 1,8; 2,4 | modra
pravokotnik: 2,2; 0,3 .. 3,8; 2,4 | modra
pravokotnik: 4,2; 0,3 .. 5,8; 2,4 | modra
pravokotnik: 6,2; 0,3 .. 7,8; 2,4 | modra
pravokotnik: 8,2; 0,3 .. 9,8; 2,4 | modra
krog: 1; 0,8 | 0,3 | siva polno
krog: 1; 1,6 | 0,3 | siva polno
krog: 3; 0,8 | 0,3 | siva polno
krog: 3; 1,6 | 0,3 | siva polno
krog: 5; 0,8 | 0,3 | siva polno
krog: 5; 1,6 | 0,3 | siva polno
krog: 7; 0,8 | 0,3 | siva polno
krog: 7; 1,6 | 0,3 | siva polno
krog: 9; 0,8 | 0,3 | siva polno
napis: 1; 3 | P1: 2 | sredina
napis: 3; 3 | P2: 2 | sredina
napis: 5; 3 | P3: 2 | sredina
napis: 7; 3 | P4: 2 | sredina
napis: 9; 3 | P5: 1 | sredina
:::
= 2
~ 1 | If you put it in box P5, all the boxes have $2$ coins each and none has $3$.
~ 6 | That is how many you need for every box to have $3$. We are looking for only one such box.
> For a guaranteed $3$ in $5$ boxes you need $5 \cdot 2 + 1 = 11$ coins, so $11 - 9 = 2$ more.

? What is the smallest number of customers that must come into a shop so that at least $4$ customers definitely have their birthday on the same day of the week?
= 22
~ 21 | With $21$ customers a distribution with $3$ on each day of the week is still possible. Add one.
~ 28 | With $28$ customers you do get $4$, but we are looking for the smallest number. $22$ is already enough.
~ 8 | That is how many you need for $2$ on the same day. For $4$ you need $7 \cdot 3 + 1$.
> $N = n \cdot m + 1 = 7 \cdot 3 + 1 = 22$.

<<RACUN
vrednost: 4*4+1 | 17
vrednost: ceiling(9/4) | 3
vrednost: ceiling(13/4) | 4
vrednost: 8*2+1 | 17
vrednost: 10+1 | 11
vrednost: 10+9 | 19
vrednost: 237+148+409+512+356+91+274 | 2027
vrednost: 237+148+409+512+356+91+274+184+625+718 | 3554
vrednost: Mod(2027, 10) | 7
vrednost: Mod(237, 10) | 7
vrednost: 148+409+512+356+91+274 | 1790
vrednost: 2027-237 | 1790
vrednost: ceiling(100/20) | 5
vrednost: ceiling(13/6) | 3
vrednost: ceiling(20/6) | 4
vrednost: ceiling(9/2) | 5
vrednost: 5*2+1-9 | 2
vrednost: 7*3+1 | 22
>>

:::simboli
N | number of objects | | | in Examples 1 and 2 the smallest number needed
n | number of boxes | | |
g | guaranteed number of objects in some box | g = \left\lceil \frac{N}{n} \right\rceil | | $\lceil x \rceil$ is the ceiling
m | number of objects in each box in the least favourable distribution | N = n \cdot m + 1 | | we want $m + 1$ in the same box
c | price of an item in euros | | | the pair $\{c, 21 - c\}$
a_1, a_{i+1}, a_j | amount on the first, $(i+1)$-th and $j$-th receipt respectively, in cents | | |
S_i, S_j | partial sum of the first $i$ and $j$ receipts respectively | S_j = a_1 + \dots + a_j | |
i, j | numbers of the receipts, $i < j$ | | |
:::
