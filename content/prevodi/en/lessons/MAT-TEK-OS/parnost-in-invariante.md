---
izvirnik: 03fcc4a4f9f2
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You have an $8 \times 8$ chessboard and $31$ dominoes. Each domino covers exactly two neighbouring squares. You cut two opposite corner squares out of the chessboard, e.g. the bottom left and the top right. That leaves $64 - 2 = 62$ squares, and the dominoes cover $31 \cdot 2 = 62$ squares. The numbers match. Can you cover the whole of the cut-down chessboard with the dominoes?

You can try for hours and hours, and it will not work. But “I didn't manage it” is not a proof. Perhaps you just did not try enough. Here you will learn how to **prove** in a few lines that something is impossible. The tool is called an **invariant**, and in competitions you meet it in problems about coins, numbers on a board, chessboards and games.

## Razlaga

**1. The step and the invariant.** Many problems describe an **allowed step**: turn over two coins, erase two numbers, move a piece. They ask whether the steps can take us from the start to the goal. An **invariant** is a property that does not change in any allowed step.

Example: the numbers $1$, $2$, $3$, $4$ are on the board. In one step you erase two numbers and write their sum. The sum of all the numbers on the board does not change, because you replace $a$ and $b$ by $a + b$. So the number on the board at the end is $1 + 2 + 3 + 4 = 10$, whatever the order.

**2. Why an invariant proves “impossible”.** If the start has one value of the invariant and the goal has another, you will never reach the goal. Every step keeps the value from the start. The converse does not hold: if the values match, that is not yet a proof that it can be done. Then you have to show the way.

**3. Parity.** A number is **even** if it is divisible by $2$, and **odd** if it is not. The property of being even or odd is called **parity**. For a sum we have:

| $+$ | even | odd |
|---|---|---|
| **even** | even | odd |
| **odd** | odd | even |

So a sum is odd exactly when it has an **odd number of odd terms**. Even terms do not affect the parity. The same holds for a difference, because $a - b$ and $a + b$ differ by $2b$, which is even.

:::premisli
Is the sum $13 + 25 + 37 + 41 + 59$ even or odd? Answer without adding up.
---
Odd. All the terms are odd and there are $5$ of them, which is an odd number. As a check: the sum is $175$.
:::

**4. Parity as an invariant.** Often a quantity does change in a step, but always by an even number, e.g. by $-2$, $0$ or $+2$. Then its parity is preserved. The quantity itself is not an invariant, but its parity is. This is the most common invariant in competitions.

**5. Colouring squares.** In problems on a grid we colour the squares in order to notice an invariant. The most common is the **chessboard colouring**: two neighbouring squares always have different colours. On a chessboard:

:::risba skica
opis: An 8 by 8 chessboard with the chessboard colouring: the squares are alternately white (W, not coloured) and dark (D, coloured), with white at the top left. Two neighbouring squares always have different colours.
območje: 0; 0 .. 8; 8
enota: 30
pravokotnik: 0; 7 .. 1; 8 | ozadje
pravokotnik: 1; 7 .. 2; 8 | modra
pravokotnik: 2; 7 .. 3; 8 | ozadje
pravokotnik: 3; 7 .. 4; 8 | modra
pravokotnik: 4; 7 .. 5; 8 | ozadje
pravokotnik: 5; 7 .. 6; 8 | modra
pravokotnik: 6; 7 .. 7; 8 | ozadje
pravokotnik: 7; 7 .. 8; 8 | modra
pravokotnik: 0; 6 .. 1; 7 | modra
pravokotnik: 1; 6 .. 2; 7 | ozadje
pravokotnik: 2; 6 .. 3; 7 | modra
pravokotnik: 3; 6 .. 4; 7 | ozadje
pravokotnik: 4; 6 .. 5; 7 | modra
pravokotnik: 5; 6 .. 6; 7 | ozadje
pravokotnik: 6; 6 .. 7; 7 | modra
pravokotnik: 7; 6 .. 8; 7 | ozadje
pravokotnik: 0; 5 .. 1; 6 | ozadje
pravokotnik: 1; 5 .. 2; 6 | modra
pravokotnik: 2; 5 .. 3; 6 | ozadje
pravokotnik: 3; 5 .. 4; 6 | modra
pravokotnik: 4; 5 .. 5; 6 | ozadje
pravokotnik: 5; 5 .. 6; 6 | modra
pravokotnik: 6; 5 .. 7; 6 | ozadje
pravokotnik: 7; 5 .. 8; 6 | modra
pravokotnik: 0; 4 .. 1; 5 | modra
pravokotnik: 1; 4 .. 2; 5 | ozadje
pravokotnik: 2; 4 .. 3; 5 | modra
pravokotnik: 3; 4 .. 4; 5 | ozadje
pravokotnik: 4; 4 .. 5; 5 | modra
pravokotnik: 5; 4 .. 6; 5 | ozadje
pravokotnik: 6; 4 .. 7; 5 | modra
pravokotnik: 7; 4 .. 8; 5 | ozadje
pravokotnik: 0; 3 .. 1; 4 | ozadje
pravokotnik: 1; 3 .. 2; 4 | modra
pravokotnik: 2; 3 .. 3; 4 | ozadje
pravokotnik: 3; 3 .. 4; 4 | modra
pravokotnik: 4; 3 .. 5; 4 | ozadje
pravokotnik: 5; 3 .. 6; 4 | modra
pravokotnik: 6; 3 .. 7; 4 | ozadje
pravokotnik: 7; 3 .. 8; 4 | modra
pravokotnik: 0; 2 .. 1; 3 | modra
pravokotnik: 1; 2 .. 2; 3 | ozadje
pravokotnik: 2; 2 .. 3; 3 | modra
pravokotnik: 3; 2 .. 4; 3 | ozadje
pravokotnik: 4; 2 .. 5; 3 | modra
pravokotnik: 5; 2 .. 6; 3 | ozadje
pravokotnik: 6; 2 .. 7; 3 | modra
pravokotnik: 7; 2 .. 8; 3 | ozadje
pravokotnik: 0; 1 .. 1; 2 | ozadje
pravokotnik: 1; 1 .. 2; 2 | modra
pravokotnik: 2; 1 .. 3; 2 | ozadje
pravokotnik: 3; 1 .. 4; 2 | modra
pravokotnik: 4; 1 .. 5; 2 | ozadje
pravokotnik: 5; 1 .. 6; 2 | modra
pravokotnik: 6; 1 .. 7; 2 | ozadje
pravokotnik: 7; 1 .. 8; 2 | modra
pravokotnik: 0; 0 .. 1; 1 | modra
pravokotnik: 1; 0 .. 2; 1 | ozadje
pravokotnik: 2; 0 .. 3; 1 | modra
pravokotnik: 3; 0 .. 4; 1 | ozadje
pravokotnik: 4; 0 .. 5; 1 | modra
pravokotnik: 5; 0 .. 6; 1 | ozadje
pravokotnik: 6; 0 .. 7; 1 | modra
pravokotnik: 7; 0 .. 8; 1 | ozadje
črta: 0; 0 -> 8; 0 | siva
črta: 0; 0 -> 0; 8 | siva
črta: 0; 1 -> 8; 1 | siva
črta: 1; 0 -> 1; 8 | siva
črta: 0; 2 -> 8; 2 | siva
črta: 2; 0 -> 2; 8 | siva
črta: 0; 3 -> 8; 3 | siva
črta: 3; 0 -> 3; 8 | siva
črta: 0; 4 -> 8; 4 | siva
črta: 4; 0 -> 4; 8 | siva
črta: 0; 5 -> 8; 5 | siva
črta: 5; 0 -> 5; 8 | siva
črta: 0; 6 -> 8; 6 | siva
črta: 6; 0 -> 6; 8 | siva
črta: 0; 7 -> 8; 7 | siva
črta: 7; 0 -> 7; 8 | siva
črta: 0; 8 -> 8; 8 | siva
črta: 8; 0 -> 8; 8 | siva
napis: 0,5; 7,5 | W
napis: 1,5; 7,5 | D
napis: 2,5; 7,5 | W
napis: 3,5; 7,5 | D
napis: 4,5; 7,5 | W
napis: 5,5; 7,5 | D
napis: 6,5; 7,5 | W
napis: 7,5; 7,5 | D
napis: 0,5; 6,5 | D
napis: 1,5; 6,5 | W
napis: 2,5; 6,5 | D
napis: 3,5; 6,5 | W
napis: 4,5; 6,5 | D
napis: 5,5; 6,5 | W
napis: 6,5; 6,5 | D
napis: 7,5; 6,5 | W
napis: 0,5; 5,5 | W
napis: 1,5; 5,5 | D
napis: 2,5; 5,5 | W
napis: 3,5; 5,5 | D
napis: 4,5; 5,5 | W
napis: 5,5; 5,5 | D
napis: 6,5; 5,5 | W
napis: 7,5; 5,5 | D
napis: 0,5; 4,5 | D
napis: 1,5; 4,5 | W
napis: 2,5; 4,5 | D
napis: 3,5; 4,5 | W
napis: 4,5; 4,5 | D
napis: 5,5; 4,5 | W
napis: 6,5; 4,5 | D
napis: 7,5; 4,5 | W
napis: 0,5; 3,5 | W
napis: 1,5; 3,5 | D
napis: 2,5; 3,5 | W
napis: 3,5; 3,5 | D
napis: 4,5; 3,5 | W
napis: 5,5; 3,5 | D
napis: 6,5; 3,5 | W
napis: 7,5; 3,5 | D
napis: 0,5; 2,5 | D
napis: 1,5; 2,5 | W
napis: 2,5; 2,5 | D
napis: 3,5; 2,5 | W
napis: 4,5; 2,5 | D
napis: 5,5; 2,5 | W
napis: 6,5; 2,5 | D
napis: 7,5; 2,5 | W
napis: 0,5; 1,5 | W
napis: 1,5; 1,5 | D
napis: 2,5; 1,5 | W
napis: 3,5; 1,5 | D
napis: 4,5; 1,5 | W
napis: 5,5; 1,5 | D
napis: 6,5; 1,5 | W
napis: 7,5; 1,5 | D
napis: 0,5; 0,5 | D
napis: 1,5; 0,5 | W
napis: 2,5; 0,5 | D
napis: 3,5; 0,5 | W
napis: 4,5; 0,5 | D
napis: 5,5; 0,5 | W
napis: 6,5; 0,5 | D
napis: 7,5; 0,5 | W
podnapis: D = dark square (coloured), W = white square (not coloured).
:::

Each domino covers two neighbouring squares, so **one dark and one white**. If we place $k$ dominoes, they cover $k$ dark and $k$ white squares. For a covering, the numbers of dark and white squares must be equal.

Opposite corners of the chessboard have the same colour, here both dark. After cutting them out, $32 - 2 = 30$ dark and $32$ white squares are left. $31$ dominoes would cover $31$ dark squares, but there are only $30$. A covering is impossible, and this is a proof.

A knight in chess also changes the colour of its square with every move. After an odd number of moves it is on the other colour than at the start, after an even number on the same one.

:::premisli
Now we cut two corners in the same row out of the $8 \times 8$ chessboard (bottom left and bottom right). Does the colouring prove that a covering is impossible? Predict, then check.
---
No. Corners in the same row have different colours, because they are $7$ steps apart, so $31$ dark and $31$ white squares are left. The colouring does not forbid anything. Here a covering exists: the remaining $6$ squares of the bottom row are covered by $3$ horizontal dominoes, and each of the other $7$ rows by $4$ dominoes. Altogether $3 + 7 \cdot 4 = 31$ dominoes.
:::

In the **simulation below** (“Colouring a chessboard and dominoes”) the board is $6 \times 6$ without two opposite corners. Read how many white and how many dark squares there are. Then click one of the corners that have been cut out to put it back, and cut out the square right next to it. Watch how the numbers become equal and when a tiling becomes possible.

## Rešeni primeri

### Example 1 (Kangaroo, easier)

There are $7$ coins on the table, all heads up. In one step you turn over exactly $2$ coins. Can you, after some number of steps, get all the coins to show tails?

**Podatki:** $7$ coins, at the start $7$ heads up; step: turn over exactly $2$ coins; goal: $0$ heads up
**Iščemo:** whether the goal can be reached

:::formula
If a quantity changes by an even number in every step, its parity is preserved.
:::

**Rešitev:**

1. We watch the number of heads up, $g$. There are three possibilities in a step:

| We turn over | Change in $g$ |
|---|---|
| two heads | $-2$ |
| a head and a tail | $0$ |
| two tails | $+2$ |

2. The change is always even, so the parity of the number $g$ does not change: this is the invariant.
3. At the start $g = 7$, which is odd. The goal is $g = 0$, which is even.
4. An odd number never becomes even, so we cannot reach the goal.
5. Answer: no, you cannot do it, however you turn the coins.

### Example 2 (numbers on the board, medium)

The numbers $1, 2, 3, \ldots, 10$ are on the board. In one step you erase two numbers and write their difference in their place (the larger minus the smaller). After nine steps one number is left. Can it be $0$?

**Podatki:** the numbers from $1$ to $10$; step: replace $a$ and $b$ (where $a \ge b$) by $a - b$; $9$ steps, one number is left
**Iščemo:** whether the last number can be $0$

:::formula
Watch the parity of the sum of all the numbers on the board; $a + b$ and $a - b$ have the same parity.
:::

**Rešitev:**

1. The sum changes in a step: instead of $a + b$ there is $a - b$ on the board. So the sum is not an invariant.
2. The difference between $a + b$ and $a - b$ is $2b$, which is even. The sum decreases by an even number, so its **parity** is preserved.
3. The sum at the start: $1 + 2 + 3 + 4 + 5 + 6 + 7 + 8 + 9 + 10 = 55$, which is odd.
4. When one number is left, that number is also the sum. So it must be odd.
5. The number $0$ is even, so it cannot be left.
6. Answer: no, the last number is always odd, so it is never $0$.

### Example 3 (colouring, harder)

There is one beetle on every square of a $5 \times 5$ board. At a signal all the beetles jump at the same time, each to one of the neighbouring squares (up, down, left or right). Can there again be exactly one beetle on every square after the jump?

**Podatki:** a $5 \times 5$ board, one beetle on each of the $25$ squares; each jumps to a neighbouring square
**Iščemo:** whether there can be exactly one beetle on every square after the jump

:::formula
Chessboard colouring: a jump to a neighbouring square always changes the colour.
:::

**Rešitev:**

1. We colour the board like a chessboard, with dark corners. The colours alternate in every row, so there are $3 + 2 + 3 + 2 + 3 = 13$ dark squares and $25 - 13 = 12$ white ones.
2. Neighbouring squares have different colours. So every beetle on a dark square jumps to a white square.
3. There are $13$ beetles on the dark squares and they all jump to white squares. There are only $12$ white squares.
4. When we place $13$ beetles on $12$ squares, at least two of them must land on the same square.
5. Since there are as many beetles as squares, two beetles in one place mean that some other square is empty.
6. Answer: no, after the jump at least one square is empty and at least one has two or more beetles.

### Example 4: your turn

From a $7 \times 7$ board we cut out the square right next to a corner (in the same row as the corner). Can we cover the remaining squares with $1 \times 2$ dominoes?

**Podatki:** a $7 \times 7$ board ($49$ squares); we cut out a square next to a corner; each domino covers two neighbouring squares
**Iščemo:** whether a covering is possible

:::formula
One domino covers one dark and one white square; the numbers of dark and white squares must be equal.
:::

**Rešitev:**

1. We colour like a chessboard, with dark corners. Rows with $4$ and with $3$ dark squares alternate, so there are $4 + 3 + 4 + 3 + 4 + 3 + 4 = 25$ dark and $49 - 25 = 24$ white squares.
2. The square next to the corner is a neighbour of the corner, so it is white.
3. Work out yourself how many dark and how many white squares are left, and draw the conclusion.

:::premisli
How many squares of each colour are left, and what does this mean for the covering?
---
There are $25$ dark and $24 - 1 = 23$ white squares left, $48$ altogether. For $48$ squares we would need $24$ dominoes, which would cover $24$ dark and $24$ white squares. There are only $23$ white squares, so a covering is impossible.
:::

## Pogoste napake

- **“I tried and it didn't work, so it's impossible.”** Failed attempts are not a proof, because perhaps you just did not find the right way. Correction: find an invariant that is different at the start and at the goal, and write that down.
- **“The invariant matches, so it can be done.”** An invariant only gives a condition that must hold. If it holds, the goal may be reachable, but it does not have to be. Correction: when the invariant matches, show a concrete way (e.g. an arrangement of the dominoes) or look for another invariant.
- **The wrong parity of a sum:** “odd $+$ odd is odd”. E.g. $3 + 5 = 8$, which is even. Correction: count the odd terms. If there is an odd number of them, the sum is odd, otherwise it is even.
- **Taking the changing quantity itself as the invariant.** A student watches the number of heads and finds “it changes, so there is no invariant”. Correction: if a quantity always changes by an even number, watch its parity.
- **Counting the colours wrongly.** For a board with an odd side ($5 \times 5$, $7 \times 7$) a student thinks that there are equally many squares of both colours. Correction: the corner squares all have the same colour, and there is one more square of that colour.

## Povzetek

- An invariant is a property that does not change in an allowed step.
- If the invariant differs between the start and the goal, the goal cannot be reached. If it matches, you still have to show the way.
- Parity: a sum is odd exactly when it has an odd number of odd terms. $a + b$ and $a - b$ have the same parity.
- If a quantity changes by an even number, its parity is preserved.
- Chessboard colouring: a domino covers one dark and one white square; a jump to a neighbouring square changes the colour.
- An $8 \times 8$ chessboard without two opposite corners: $30$ dark and $32$ white squares, so we cannot cover it with dominoes.
- Procedure: what is the step → what does not change → compare the start and the goal.

## Drugače: Iz vsakdanjega življenja

A light with a push switch: every press changes its state. If the light is off and somebody presses $17$ times, you do not need to follow the individual presses. Since $17$ is odd, the light is on. Only the parity of the number of presses matters.

It is the same with a door that you open and close, or a coin that you turn over. Everything that alternates between two states is a little problem about parity.

## Drugače: Korak za korakom s številkami

A recipe for problems with an invariant:

1. **What is the step?** Write down exactly what happens in one step (e.g. you replace $a$ and $b$ by $a - b$).
2. **Try a few steps** on a small example and write down the sum, the number or the colour. What stays the same?
3. **Check it in general:** show that this is preserved in *every* step, not only in yours.
4. **Work out** the invariant at the start and at the goal.
5. **Conclude:** different values → impossible. Equal values → look for a way.

For the coins in example 1: a step changes $g$ by $-2$, $0$ or $+2$; start $g = 7$ (odd), goal $g = 0$ (even); the values differ → impossible.

## Drugače: Bolj natančno

Parity is the remainder on division by $2$. Sometimes this is not enough, and the remainder on division by $3$ or $4$ helps. Example: we would like to cover a $10 \times 10$ board with $1 \times 4$ tiles. The chessboard colouring does not help here, because a tile covers two dark and two white squares. What does help is a colouring with four colours along the diagonals (the colour of a square is the remainder of the sum $r + s$ on division by $4$, where $r$ and $s$ are the numbers of the row and the column). Each tile covers one square of each colour, but the numbers of squares of the individual colours on the board are not equal. You will learn more about this in the lesson on divisibility and remainders.

A related tool is a **monovariant**: a quantity that only increases (or only decreases) in every step. If it takes only whole-number values and cannot go past some limit (e.g. it decreases but is never negative), the process stops at some point.

## Preveri se

? What is an invariant?
- A quantity that increases in every step.
~ That is a monovariant. An invariant does not change in a step at all.
+ A property that does not change in any allowed step.
- The solution of the problem, which we reach by the steps.
~ An invariant is not the solution but a tool for comparing the start and the goal.
> An invariant stays the same in every step. If it is different at the start and at the goal, we cannot reach the goal.

? The sum of five odd numbers is
- always even.
~ The rule “odd $+$ odd $=$ even” holds for two terms. Count: there are $5$ odd terms, which is an odd number.
+ always odd.
- dependent on which numbers we add.
~ The parity of a sum depends only on the number of odd terms, not on the size of the numbers.
> A sum is odd exactly when it has an odd number of odd terms. Five is an odd number.

? $10$ squares have been cut out of an $8 \times 9$ board. The chessboard colouring shows that $31$ dark and $31$ white squares are left. What follows?
- A covering with dominoes certainly exists.
~ An equal number of squares of both colours is only a condition. The squares may be arranged so that you still cannot place the dominoes, e.g. if both squares next to a corner square are cut out while the corner square is left: it no longer has a neighbour.
- A covering with dominoes is impossible.
~ The colouring forbids a covering only if there are more squares of one colour than of the other. Here it does not forbid anything.
+ The colouring does not decide; we must show a covering or find another reason why there is none.
> An invariant proves only “impossible”, when the values differ. When they match, we must show the way (the covering).

? A knight stands on a dark square of a chessboard and makes $7$ moves. What kind of square is it on now?
- A dark one.
~ That would be true after an even number of moves. Every move changes the colour, and $7$ is odd.
+ A white one.
- We cannot know, it depends on the moves.
~ Every move of a knight changes the colour of its square, so the colour depends only on the number of moves.
> A knight changes colour with every move. After $7$ moves (an odd number) it is on the other colour than at the start, so on a white square.

? The numbers $1, 2, 3, 4, 5, 6$ are on the board. In one step you erase two numbers and write their difference (the larger minus the smaller). What is certainly true of the last number?
- It is $0$.
~ Perhaps you tried one order. The parity of the sum is preserved, and the sum at the start, $21$, is odd.
- It is even.
~ In a step the sum decreases by the even number $2b$, so the parity is preserved. The sum at the start, $21$, is odd.
+ It is odd.
> The sum $1 + 2 + 3 + 4 + 5 + 6 = 21$ is odd. Since $a + b$ and $a - b$ have the same parity, the parity of the sum is preserved, so the last number is odd.

:::simboli
a, b | the two numbers on the board that we replace | | | a + b and a − b have the same parity
:::
