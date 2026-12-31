---
izvirnik: 556b76689213
stanje: preverjeno
demo: kombinatorika
avtor: AI
---

## Zakaj se tega učimo

In his monastery garden, the monk Gregor Mendel crossed pea plants and counted which traits their offspring had. Later the British biologist Reginald Punnett drew a table for this kind of counting: along the left edge is what one parent can pass on to the offspring, along the top what the other can pass on. Each cell is one possible combination. Biologists and doctors still use it today when they explain how traits, for example blood groups, are passed from parents to children.

Behind it is a simple question: **how many different possibilities are there at all**, and how can we count them without missing any or counting any twice? If you do it in your head, you easily forget one. In a **picture**, in a tree diagram or a table, every possibility gets its own place.

We call such problems **combinatorial situations**: choosing an appointment at the doctor’s, the code of a lock, a schedule of matches.

## Razlaga

**1. A tree for appointments.** A dentist has free appointments on Tuesday and on Thursday, each day at $8$, $10$ and $12$ o’clock. How many appointments can you choose from? Draw a picture:

:::risba skica
opis: Tree diagram. From the starting point on the left there are two branches, to Tuesday and to Thursday. From each day there are three branches, to 8, 10 and 12 o’clock. On the right there are six branch ends, and each end is one appointment.
območje: 0; 0 .. 10; 6
črta: 0,5; 3 -> 3,5; 4,5
črta: 0,5; 3 -> 3,5; 1,5
črta: 3,5; 4,5 -> 6,5; 5,5
črta: 3,5; 4,5 -> 6,5; 4,5
črta: 3,5; 4,5 -> 6,5; 3,5
črta: 3,5; 1,5 -> 6,5; 2,5
črta: 3,5; 1,5 -> 6,5; 1,5
črta: 3,5; 1,5 -> 6,5; 0,5
točka: 0,5; 3 | start | pod
točka: 3,5; 4,5 | Tuesday | nad
točka: 3,5; 1,5 | Thursday | pod
točka: 6,5; 5,5 | at 8 | desno
točka: 6,5; 4,5 | at 10 | desno
točka: 6,5; 3,5 | at 12 | desno
točka: 6,5; 2,5 | at 8 | desno
točka: 6,5; 1,5 | at 10 | desno
točka: 6,5; 0,5 | at 12 | desno
:::

You read the tree from left to right. **Two branches** leave the starting point, because in the first **step** you choose the day. From each of them grow **three new branches**, because in the second step you choose the time. Every path from the start to the right-hand edge is **one possibility** (outcome), for example *Tuesday at 10*. There are as many possibilities as there are ends of the last branches; we call these ends **tips**. Here there are $6$ of them, so there are $6$ appointments.

**2. How to draw a tree.** We draw the tree from left to right (or from top to bottom):

- from the starting point we draw as many branches as there are choices in the first step,
- from the end of each branch we draw new branches for all the choices in the second step,
- we continue in this way for every step.

The tree forces us to be orderly: first all the times for Tuesday, then all for Thursday. We leave out no possibility and repeat none.

:::premisli
The dentist adds Wednesday with the same three times. How does the tree change, and how many appointments are there now?
---
A third branch grows from the starting point, and from it three more. There are $3 + 3 + 3 = 9$ tips, which is $3 \cdot 3 = 9$ appointments.
:::

**3. A table.** When there are **two** steps, we can draw a table instead of a tree: the choices of the first step go in the rows, the choices of the second in the columns.

| day \ time | at 8 | at 10 | at 12 |
|---|---|---|---|
| Tuesday (Tu) | Tu8 | Tu10 | Tu12 |
| Thursday (Th) | Th8 | Th10 | Th12 |

Each cell is one possibility. There are $2$ rows and $3$ columns, so there are $2 \cdot 3 = 6$ cells, the same as the number of tips on the tree.

**4. Can a choice be repeated?** It is important to read whether we may choose the same thing more than once.

- In the code of a lock a digit can be repeated (the code $3\,3$ is allowed).
- When placing competitors on the podium this is not possible: the same competitor cannot be first and second at the same time. So in each following step there is one choice fewer.

:::premisli
You make two-digit numbers from the digits $1$, $2$ and $3$. How many are there if the digits may be repeated, and how many if they may not? Why are the results different?
---
With repetition, $3$ twigs grow from each of the $3$ branches: $3 \cdot 3 = 9$. Without repetition only $2$ do, because you may not take a used digit again: $3 \cdot 2 = 6$. The numbers $11$, $22$ and $33$ drop out.
:::

**5. Does the order matter?** With two-digit numbers, $12$ is a different number from $21$, so we count both. With handshakes, however, “Ana shakes hands with Bor” is the same as “Bor shakes hands with Ana”, so we count such a pair only once.

**6. A shortcut with multiplication.** In all the trees above, the same number of new branches grows from every branch of the same step. In that case we do not have to count the tips, we can calculate them. If there are $a$ choices in step 1, $b$ choices in step 2 and $c$ choices in step 3, the total number of possibilities is

$$N = a \cdot b \cdot c$$

With two steps it is $N = a \cdot b$. We call this the **product rule**. It also holds when a choice may not be repeated: *which* choices remain changes, but *how many* remain is the same for every branch.

When the number of choices depends on the previous choice, multiplying does not work. Example: two-digit numbers made from $1$, $2$, $3$ in which the second digit is greater than the first. After $1$ there are $2$ choices left, after $2$ one, after $3$ none, in total $2 + 1 + 0 = 3$ ($12$, $13$, $23$). The tree always works, the shortcut only sometimes.

**7. Method.**

1. Work out in which steps you choose.
2. For each step count the choices (may a choice be repeated, does the order matter, is zero among the digits?).
3. Draw a tree or a table.
4. Count the ends of the last branches and check by multiplying.
5. Answer in a sentence.

In the simulation below (**Tree diagram of possibilities**) set the “shoes” slider to $1$ to get the tree for T-shirts and trousers. Then add another pair of shoes and observe: every tip splits into two, so there are twice as many tips.

## Rešeni primeri

### Example 1 (easier)

Nika has 3 T-shirts: a red, a blue and a green one. She also has 2 pairs of trousers: jeans and shorts. In how many different ways can she get dressed if she puts on one T-shirt and one pair of trousers?

**Podatki:** 3 T-shirts: red (R), blue (B), green (G); 2 pairs of trousers: jeans (J), shorts (S); she chooses one T-shirt and one pair of trousers
**Iščemo:** the number of different ways of getting dressed (pairs of a T-shirt and trousers)

:::formula
Tree diagram: 3 branches from the start (T-shirts), 2 branches from each (trousers). Number of possibilities $= 3 \cdot 2$.
:::

**Rešitev:**

1. We draw the tree. From the starting point there are 3 branches: R, B, G.
2. From each T-shirt there are 2 branches: J and S.
3. We list the paths in order: RJ, RS, BJ, BS, GJ, GS.
4. We count the ends of the branches: $6$.
5. We check by multiplying: $3 \cdot 2 = 6$. ✓
6. Answer: Nika can get dressed in $6$ different ways.

### Example 2 (medium)

A laboratory labels test tubes of blood with two-digit numbers made from the digits $0$, $1$, $2$ and $3$. A digit may not be repeated within the same number. How many different labels can they make? Also write them all down.

**Podatki:** digits $0$, $1$, $2$, $3$ (4 digits); the number has two digits; a digit is not repeated within the same number
**Iščemo:** the number of all such two-digit numbers and a list of them

:::formula
A two-digit number does not start with $0$. For the units, all the digits except the used one remain. Number of possibilities $=$ (choices for the tens) $\cdot$ (choices for the units).
:::

**Rešitev:**

1. Tens: $0$ drops out, because $03$ is not a two-digit number. That leaves $1$, $2$, $3$, so $3$ choices.
2. Units: all four digits except the one in the tens place, so $3$ choices (here $0$ is allowed).
3. So the tree has 3 branches, with 3 new branches from each. The numbers in order:
   - tens digit $1$: $10$, $12$, $13$,
   - tens digit $2$: $20$, $21$, $23$,
   - tens digit $3$: $30$, $31$, $32$.
4. We count: $3 + 3 + 3 = 9$.
5. We check by multiplying: $3 \cdot 3 = 9$. ✓
6. Answer: the laboratory can make $9$ different labels.

### Example 3 (harder)

Five doctors, Ana, Bor, Cene, Dana and Eva, get together for a meeting. Each shakes hands with each of the others exactly once. How many handshakes were there?

**Podatki:** 5 doctors: Ana (A), Bor (B), Cene (C), Dana (D), Eva (E); each shakes hands with each of the others exactly once
**Iščemo:** the number of all handshakes

:::formula
A handshake is a pair of two different people. The order does not matter: the pair AB is the same as BA, so we count it only once.
:::

**Rešitev:**

1. We put the people in alphabetical order. For each of them we write only the handshakes with those who come after them in the list. In this way we write each pair only once: BA is the same handshake as AB, and nobody shakes hands with themselves.
2. We write the handshakes in a table:

| Person | New handshakes | Number |
|---|---|---|
| Ana | AB, AC, AD, AE | $4$ |
| Bor | BC, BD, BE | $3$ |
| Cene | CD, CE | $2$ |
| Dana | DE | $1$ |
| Eva | – | $0$ |

3. We count by rows: Ana shakes hands with 4 colleagues, Bor with 3 more (the one with Ana is already counted), Cene with 2 more, Dana with 1 more, Eva with nobody new.
4. We add: $4 + 3 + 2 + 1 = 10$.
5. We check in another way: each of the 5 doctors shakes the hands of 4 others, $5 \cdot 4 = 20$. This counts every handshake twice, so $20 : 2 = 10$. ✓
6. Answer: there were $10$ handshakes.

### Example 4 – your turn

A physiotherapist prescribes three exercises for Nika: stretching (S), squat (Q) and bridge (B). She does each one once and chooses the order herself. In how many different orders can she exercise?

**Podatki:** 3 exercises S, Q, B; each is done exactly once (a choice is not repeated); the order matters
**Iščemo:** the number of all orders

:::formula
Without repetition there is one choice fewer in each step. Number of possibilities $N = a \cdot b \cdot c$.
:::

**Rešitev:**

1. First exercise: the choice is among all three, so $3$ choices.
2. Second exercise: one is already done, so only $2$ twigs grow from each branch.
3. Work out the third exercise and the total number yourself, then check:

:::premisli
How many choices are there for the third exercise, and how many orders are there?
---
$1$ exercise remains, so there are $N = 3 \cdot 2 \cdot 1 = 6$ orders: SQB, SBQ, QSB, QBS, BSQ, BQS.
:::

## Pogoste napake

- **Listing in your head.** Without an order you miss a possibility or write one down twice. *Correct:* draw a tree or a table and list along the branches.
- **Adding instead of multiplying.** With 3 T-shirts and 2 pairs of trousers some people calculate $3 + 2 = 5$. This is the number of items of clothing, not of outfits. Every T-shirt goes with every pair of trousers, so there are $3 \cdot 2 = 6$ outfits.
- **Overlooking the condition that a choice is not repeated.** The number of two-digit numbers made from the digits $1$, $2$, $3$ without repetition is not $3 \cdot 3 = 9$ but $3 \cdot 2 = 6$. *Correct:* at every step ask yourself which choices are still available.
- **Zero in the first place.** $05$ is not a two-digit number, it is the number $5$. *Correct:* zero may not go in the first place, so there is one choice fewer there.
- **Counting pairs twice.** With handshakes or “everyone against everyone” matches, AB and BA are the same pair; if you count both, you get twice as many as there really are. *Correct:* connect each person only with those who come after them in the list, or divide the number you get by $2$.

## Povzetek

- Combinatorial situation: we choose in several steps; one possibility is one complete selection.
- Tree diagram: from every branch we draw branches for all the choices of the next step; every path to the end is one possibility.
- With two steps we can draw a table instead of a tree: each cell is one possibility.
- Product rule: if the number of choices in a step does not depend on the previous choice, there are $N = a \cdot b \cdot c$ possibilities; otherwise we add up the tips branch by branch.
- If a choice may not be repeated, there is one choice fewer in the next step (e.g. $3 \cdot 2 \cdot 1 = 6$). A multi-digit number does not start with $0$.
- For pairs in which the order does not matter (handshakes), we count each pair only once.

## Drugače: Z analogijo

A tree is like a **park with paths**. Three paths lead from the entrance, and each splits into two trails to benches. Only one route leads from the entrance to each bench, so there are as many benches as different routes: $3 \cdot 2 = 6$. If every trail split into two once more, there would be $6 \cdot 2 = 12$ benches.

A table, on the other hand, is like a **rectangle made of small squares**. A rectangle with $2$ rows and $3$ columns has $2 \cdot 3 = 6$ squares, just as with area. For the dentist’s appointments, each square is one appointment.

## Drugače: Iz vsakdanjega življenja

For a snack, the school kitchen offers 2 kinds of bread, 3 spreads and 2 drinks (tea or milk). How many different snacks are possible?

Every bread goes with any spread: $2 \cdot 3 = 6$ sandwiches. With each one you take tea or milk, so there are $6 \cdot 2 = 12$ snacks.

It is similar with a combination lock for a bicycle that has three wheels with digits from $0$ to $9$. On each wheel there are $10$ choices and digits can be repeated, so there are $10 \cdot 10 \cdot 10 = 1000$ codes, from $000$ to $999$. With two wheels there would be only $100$ codes, so locks with more wheels are safer.

## Preveri se

? Put the steps of the method for counting possibilities in order.
1. Work out in which steps you choose.
2. For each step count how many choices are available.
3. Draw a tree: from every branch as many new branches as there are choices in the next step.
4. Count the ends of the last branches and check by multiplying.
5. Answer in a sentence.
> You draw the tree only when you know how many choices there are in each step.

? In three of these situations the order matters, in one it does not. Which is the odd one out?
- The code of a lock made of two digits.
~ The code $12$ is not the same as $21$, so the order matters.
- First and second place in a race.
~ Winning and coming second are not the same, so the order matters.
+ A handshake between two doctors at a meeting.
- A two-digit number made of two digits.
~ $12$ and $21$ are different numbers, so the order matters.
> Ana shaking hands with Bor is the same as Bor shaking hands with Ana, so we count such a pair only once.

? The tree shows the choice of vitamin C in a pharmacy: syrup or tablet, each in three flavours. The pharmacy adds a third form, chewable sweets in the same flavours. What happens?
:::risba skica
opis: Tree diagram. From the starting point there are two branches, syrup and tablet. From each there are three branches for the flavours strawberry, lemon and raspberry. On the right there are six branch ends.
območje: 0; 0 .. 10; 6
črta: 0,5; 3 -> 3,5; 4,5
črta: 0,5; 3 -> 3,5; 1,5
črta: 3,5; 4,5 -> 6,5; 5,5
črta: 3,5; 4,5 -> 6,5; 4,5
črta: 3,5; 4,5 -> 6,5; 3,5
črta: 3,5; 1,5 -> 6,5; 2,5
črta: 3,5; 1,5 -> 6,5; 1,5
črta: 3,5; 1,5 -> 6,5; 0,5
točka: 0,5; 3 | start | pod
točka: 3,5; 4,5 | syrup | nad
točka: 3,5; 1,5 | tablet | pod
točka: 6,5; 5,5 | strawberry | desno
točka: 6,5; 4,5 | lemon | desno
točka: 6,5; 3,5 | raspberry | desno
točka: 6,5; 2,5 | strawberry | desno
točka: 6,5; 1,5 | lemon | desno
točka: 6,5; 0,5 | raspberry | desno
:::
- Every branch gets one more twig, so there are $8$ possibilities.
~ That would be so if a fourth flavour were added: $2 \cdot 4 = 8$. But it was a form that was added.
- One tip is added, so there are $7$ possibilities.
~ The new form brings all three flavours, not one. You do not get the possibilities by adding one.
+ A third branch with three twigs grows from the start, so there are $9$ possibilities.
- The number of possibilities doubles to $12$.
~ It would double if the number of forms doubled from $2$ to $4$. Only one was added.
> There are now $3$ forms, and still $3$ flavours: $3 \cdot 3 = 9$.

? Luka is working out how many two-digit numbers he can make from the digits $0$, $4$ and $7$ if a digit is not repeated. **Step 1:** there are $3$ choices for the tens. **Step 2:** $2$ choices remain for the units. **Step 3:** $3 \cdot 2 = 6$ numbers. Where did Luka make a mistake?
+ step 1
- step 2
~ There really are $2$ digits left for the units, and zero is allowed in the units place too.
- step 3
~ The multiplication is correct, the mistake comes earlier.
- none
~ The number $04$ does not have two digits, so one choice drops out.
> Zero may not go in the tens place, so there are only $2$ choices for the tens: $2 \cdot 2 = 4$ numbers ($40$, $47$, $70$, $74$).

? $6$ nurses work on a ward. At the start of the shift each shakes hands with each of the others exactly once. How many handshakes are there?
= 15
~ 30 | You counted every handshake twice: you still have to divide $6 \cdot 5 = 30$ by $2$.
~ 36 | With $6 \cdot 6$ you also counted shaking hands with oneself, and every pair twice.
~ 21 | The first nurse shakes hands with $5$ others, not $6$: $5 + 4 + 3 + 2 + 1$.
> $5 + 4 + 3 + 2 + 1 = 15$ or $6 \cdot 5 : 2 = 15$.

<<RACUN
vrednost: 2*3 | 6
vrednost: 3*3 | 9
vrednost: 3*2 | 6
vrednost: 2+1+0 | 3
vrednost: 4+3+2+1 | 10
vrednost: 5*4/2 | 10
vrednost: 3*2*1 | 6
vrednost: 2*3*2 | 12
vrednost: 10^3 | 1000
vrednost: 2*2 | 4
vrednost: 6*5/2 | 15
vrednost: 5+4+3+2+1 | 15
>>

:::simboli
N | number of all possibilities | N = a \cdot b \cdot c | | product rule, if the number of choices does not depend on the previous choice
a | number of choices in step 1 | |
b | number of choices in step 2 | |
c | number of choices in step 3 | |
:::
