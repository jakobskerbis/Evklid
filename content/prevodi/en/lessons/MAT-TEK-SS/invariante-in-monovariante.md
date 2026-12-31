---
izvirnik: de7a8a65483f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a sheet of squared paper and cut out a square of $8 \times 8$ squares. Cut off two opposite corner squares, top left and bottom right. $62$ squares remain. Then cut dominoes, $1 \times 2$ rectangles, out of another sheet and try to cover all $62$ squares with them, without overlapping and without cutting.

A tiler faces the same problem. A bathroom has a floor of $8 \times 8$ squares, in two opposite corners there are drain pipes, and he has only $1 \times 2$ tiles. The numbers work out nicely: $62$ squares, $31$ tiles. And yet it does not work.

A lack of persistence is not to blame. A short proof shows that it will **never** work, however he turns the tiles. The secret is in a quantity that does not change as the tiles are laid. Such a quantity is called an **invariant**. With invariants and monovariants (quantities that change in the same direction with every move) you solve competition problems of the type “is it possible …?” and “does the procedure end?”.

## Razlaga

**Colouring reveals the obstacle.** Colour the floor like a chessboard, white and black. Neighbouring squares always have different colours. So a $1 \times 2$ tile always covers exactly one white and one black square, no matter where and how we lay it.

Opposite corners are the same colour, say white. After removing them, $32$ black and $30$ white squares remain. All $31$ tiles would cover $31$ white and $31$ black squares. So there is no such covering.

What has been preserved? The difference between the number of black squares covered and the number of white squares covered. Before the first tile it is $0$, and every new tile leaves it at $0$. For a complete covering it would have to be $32 - 30 = 2$.

:::premisli
Suppose the pipes are on two **neighbouring** squares instead of in the corners. Does the colouring still prove that a covering is impossible?
---
No. Neighbouring squares have different colours, so $31$ white and $31$ black squares remain. The invariant finds no obstacle. But this is not yet a proof that a covering exists: an equal number of the two colours is a **necessary** condition, not a sufficient one. You show that it works only by actually laying the tiles.
:::

In the simulation below (“Invariant by colouring”, a $6 \times 6$ board) two squares of the same colour, opposite corners, have already been removed. Press Tile. Then click to put one corner back and remove a square of the other colour. Notice that the text under the picture changes as soon as the numbers of white and dark squares become equal.

**An invariant next to induction.** Remember mathematical induction: a property holds at the start, the step $n \to n + 1$ preserves it, so it holds everywhere. An invariant is the same idea, except that the steps are not numbers $n$ but **moves**: a tile laid, a swap, a flick of a switch. An invariant is a quantity or a property of the state that no allowed move changes. If the goal has a different value of the invariant from the start, no sequence of moves reaches it.

**Parity and remainders.** Often it is not the quantity itself that is preserved but its parity (even or odd) or its remainder on division by $3$ or $4$. Colouring is in fact parity: add the row number and the column number of a square. An even sum (remainder $0$ on division by $2$) is white, an odd one (remainder $1$) black. For $1 \times 4$ tiles we take four colours, the remainders on division by $4$.

**A monovariant next to recursion.** In the recursion $a_{n+1} = q a_n + d$ with $0 < q < 1$ the distance from the equilibrium $L$, the value that the sequence approaches, decreases every time, unless we start at $L$ already. For $q = 0.5$ it is, for example, $1$; $0.5$; $0.25$; … A monovariant is a quantity that changes in the same direction with every move, say it strictly decreases. If in addition it is a **non-negative integer**, the procedure must end. Every fall decreases it by at least $1$, so from the starting value $M$ it falls at most $M$ times:

$$k \le M$$

Here $k$ is the number of moves. An invariant tells you what cannot be reached. A monovariant tells you that the procedure stops, and often also after at most how many moves.

:::premisli
The distance from $L$ in the recursion above falls at every step and is never negative. Does this guarantee that the procedure ends? Which condition of a monovariant is it missing?
---
A real number can fall for ever: $1$; $0.5$; $0.25$; $0.125$; … Every term is smaller than the one before and none is negative, but the procedure does not end. For integers every fall is at least $1$, so the descent stops at $0$ at the latest.
:::

**How do you find an invariant?**

1. Write down precisely what one move does.
2. Try candidates: the sum, the parity, the remainder, the number of squares of each colour, the number of pairs in the wrong order.
3. Check that the candidate is preserved by **every** kind of move (a horizontal and a vertical tile, a larger and a smaller number).
4. Compare the value at the start and at the goal.

## Rešeni primeri

### Example 1 (easier): parity

The numbers $1, 2, \dots, 10$ are written on a board. In one move we erase two numbers $a$ and $b$ and write $|a - b|$ in their place. After $9$ moves a single number remains. Can this number be $0$?

**Podatki:** the numbers $1, 2, \dots, 10$; a move: $a, b \to |a - b|$; $9$ moves
**Iščemo:** whether the last number can be equal to $0$

:::formula
The numbers $a + b$ and $|a - b|$ differ by twice the smaller of $a$ and $b$, so they have the same parity. The parity of the sum of all the numbers on the board is an invariant.
:::

**Rešitev:**

1. The sum at the start: $\frac{10 \cdot 11}{2} = 55$, which is odd.
2. A move takes away $a + b$ and adds $|a - b|$. The difference between them is even, so the parity of the sum does not change.
3. After $9$ moves the sum is simply the last number. It must be odd, as the sum was at the start.
4. Answer: the last number cannot be $0$, because it is always odd.

### Example 2: a monovariant in sorting chisels

On a shelf, from left to right, a carpenter has chisels $12$, $6$, $25$, $10$, $20$ and $16$ millimetres wide. He would like to arrange them from the narrowest to the widest. In one move he swaps two neighbouring chisels of which the left one is wider than the right one. Does the procedure definitely end? After how many swaps?

**Podatki:** widths $12$, $6$, $25$, $10$, $20$, $16$ (in mm, from the left); a move: swapping neighbouring chisels in the wrong order
**Iščemo:** whether the procedure ends, and the number of swaps

:::formula
An inversion is a pair of chisels in which the wider one stands to the left of the narrower one. Let $I$ be the number of inversions. One swap of neighbouring chisels in the wrong order decreases $I$ by exactly $1$.
:::

**Rešitev:**

1. Why by exactly $1$: a swap changes only the order of the swapped pair, and all the other pairs stay in the same relation. This pair was an inversion; after the swap it no longer is.
2. For each chisel count the narrower chisels to its right: $12$ has $2$ ($6$ and $10$), $6$ has none, $25$ has $3$, $10$ none, $20$ has $1$, $16$ none.
3. Altogether: $I = 2 + 0 + 3 + 0 + 1 + 0 = 6$.
4. $I$ is a non-negative integer and every move decreases it, so it is a monovariant. The procedure ends when there is no longer a neighbouring pair in the wrong order. Then the chisels are sorted and $I = 0$.
5. Because every move decreases $I$ by exactly $1$, there are always $6$ swaps, no matter which pair the carpenter chooses.
6. Answer: the procedure definitely ends, after exactly $6$ swaps.

### Example 3 (harder): $1 \times 4$ tiles

A tiler has to tile a floor of $10 \times 10$ squares ($1\,\mathrm{m} \times 1\,\mathrm{m}$, a square measures $10\,\mathrm{cm}$) with $10\,\mathrm{cm} \times 40\,\mathrm{cm}$ tiles, that is, $1 \times 4$ squares. He may not cut the tiles. Can he succeed?

**Podatki:** a floor of $10 \times 10$ squares (a square measures $10\,\mathrm{cm}$); a tile of $1 \times 4$ squares ($10\,\mathrm{cm} \times 40\,\mathrm{cm}$), horizontal or vertical, no cutting
**Iščemo:** whether a tiling exists

:::formula
We colour the square in row $i$ and column $j$ with the remainder of $i + j$ when divided by $4$ (colours $0$, $1$, $2$, $3$).
:::

**Rešitev:**

1. Number of tiles: $\frac{100}{4} = 25$. The numbers alone do not rule out a tiling.
2. A tile covers four consecutive squares in a row or column. The sums $i + j$ there are four consecutive numbers, which give all four remainders. So every tile covers one square of each colour.
3. With $25$ tiles there would therefore be exactly $25$ squares of each colour. Let us count them.
4. The left $8$ columns: in each row there are $8$ consecutive sums, each remainder twice. This gives $10 \cdot 2 = 20$ squares of each colour.
5. The two right-hand columns: the sums $i + 9$ are the numbers from $10$ to $19$, and the sums $i + 10$ those from $11$ to $20$. We count the remainders:

| colour | left $8$ columns | right $2$ columns | total |
|---|---|---|---|
| $0$ | $20$ | $5$ | $25$ |
| $1$ | $20$ | $4$ | $24$ |
| $2$ | $20$ | $5$ | $25$ |
| $3$ | $20$ | $6$ | $26$ |

6. There are $26$ squares of colour $3$, but only $24$ of colour $1$. The tiles would have to cover $25$ of each.
7. Answer: a tiling is not possible, although $100$ is divisible by $4$.

### Example 4: your turn

A potter has $13$ white, $15$ grey and $17$ black tiles. In the glazing kiln he can reglaze two tiles of **different** colours into the third colour. For example, a white and a grey one become two black ones. Can he get all the tiles to be the same colour?

**Podatki:** $13$ white, $15$ grey, $17$ black tiles; a move: two tiles of different colours become two tiles of the third colour
**Iščemo:** whether all the tiles can be the same colour

:::formula
Watch the differences between the numbers of tiles of the individual colours and whether they are divisible by $3$.
:::

**Rešitev:**

1. In the move white and grey → two black, the numbers change by $-1$, $-1$ and $+2$. The difference between white and grey stays the same, and the differences with black change by $3$. The same is true for the other two moves.
2. So for no difference does it change whether it is divisible by $3$. This is the invariant.
3. At the goal all $45$ tiles are the same colour, and there are $0$ of the other two colours. The difference between these two is $0$, which is divisible by $3$.
4. Calculate the three starting differences and answer for yourself.

:::premisli
Is any of the starting differences divisible by $3$? What does this mean for the goal?
---
The differences are $15 - 13 = 2$, $17 - 15 = 2$ and $17 - 13 = 4$. None is divisible by $3$, and none ever will be. But at the goal one difference would be $0$. So the potter can never get all the tiles to be the same colour.
:::

## Pogoste napake

- **“I tried ten times and it did not work, so it is impossible.”** Failed attempts are not a proof, because they do not cover all the possibilities. Only an invariant that every move preserves gives a proof of “never”.
- **“The invariant matches, so it works.”** An equal number of white and black squares is a necessary condition, not a sufficient one. When the invariant at the start and at the goal matches, you still have to construct the covering or the sequence of moves.
- **A colouring that does not distinguish.** For $1 \times 4$ tiles the chessboard colouring says nothing, because each covers two white and two black squares. Choose a colouring in which every piece covers equally many squares of each colour, but the colours are not equally represented on the floor. Check the first condition for horizontal and vertical pieces.
- **“It falls, so it ends.”** A quantity that falls but can be any real number can fall for ever ($1$; $0.5$; $0.25$; …). A strictly decreasing quantity must be a non-negative integer or have only finitely many values.

## Povzetek

- An invariant is a quantity or property that no allowed move changes. If it differs at the start and at the goal, the goal cannot be reached.
- A matching invariant is only a necessary condition; you show that the goal can be reached with a construction.
- Common invariants: the parity of a sum, the remainder on division by $3$ or $4$, the difference between the numbers of squares of two colours in a colouring.
- Choose the colouring so that every piece covers the same number of squares of each colour, but the colours are not equally represented on the floor: a chessboard for $1 \times 2$, the remainders of $i + j$ on division by $4$ for $1 \times 4$.
- A monovariant changes in the same direction with every move. If it strictly decreases and is a non-negative integer with the starting value $M$, the procedure ends after at most $M$ moves.
- The number of inversions is a monovariant when neighbouring elements in the wrong order are swapped: every such swap decreases it by exactly $1$.

## Drugače: Na sliki

One row of the floor from Example 3 (row $i = 1$). Each square shows its colour, the remainder of $1 + j$ on division by $4$:

:::risba skica
opis: A row of ten squares. The colours 2, 3, 0, 1, 2, 3, 0, 1, 2, 3 are written in the squares in order. A thick rectangle, a 1 × 4 tile, covers the third to the sixth square with the colours 0, 1, 2, 3.
območje: 0; 0 .. 10; 3
enota: 30
pravokotnik: 0; 1 .. 1; 2 | siva
pravokotnik: 1; 1 .. 2; 2 | siva
pravokotnik: 2; 1 .. 3; 2 | siva
pravokotnik: 3; 1 .. 4; 2 | siva
pravokotnik: 4; 1 .. 5; 2 | siva
pravokotnik: 5; 1 .. 6; 2 | siva
pravokotnik: 6; 1 .. 7; 2 | siva
pravokotnik: 7; 1 .. 8; 2 | siva
pravokotnik: 8; 1 .. 9; 2 | siva
pravokotnik: 9; 1 .. 10; 2 | siva
napis: 0,5; 1,5 | 2 | sredina
napis: 1,5; 1,5 | 3 | sredina
napis: 2,5; 1,5 | 0 | sredina
napis: 3,5; 1,5 | 1 | sredina
napis: 4,5; 1,5 | 2 | sredina
napis: 5,5; 1,5 | 3 | sredina
napis: 6,5; 1,5 | 0 | sredina
napis: 7,5; 1,5 | 1 | sredina
napis: 8,5; 1,5 | 2 | sredina
napis: 9,5; 1,5 | 3 | sredina
pravokotnik: 2; 0,85 .. 6; 2,15 | oranžna debelo
napis: 4; 0,4 | 1 × 4 tile | sredina | oranžna
:::

The colours repeat in the cycle $0, 1, 2, 3$. Wherever in the row you lay a tile, it covers four consecutive squares and so each colour once. In a column it is the same, because there $i$ changes instead of $j$. Because the floor does not have equally many squares of all four colours, the tiles cannot cover them.

## Drugače: Iz vsakdanjega življenja

**A two-way light switch.** In a hallway there are two switches for the same light. Every flick turns the light on or off. If it was off in the morning and there were $15$ flicks during the day, it is on in the evening, whoever did the switching. Only the parity of the number of flicks decides.

**Tidying the workshop.** Every evening you put at least one tool from the floor back on the shelf, and you do not leave any new ones on the floor. The number of tools on the floor is an integer, non-negative and smaller every evening. If there are $14$ of them today, the floor will be clear after $14$ evenings at the latest. This is a monovariant.

## Preveri se

? A quantity $Q$ decreases with every move of a procedure. What else must be true for the procedure definitely to end?
- Nothing, decreasing is enough.
~ A real number can fall for ever: $1$; $0.5$; $0.25$; … Then the procedure does not end.
+ $Q$ is a non-negative integer the whole time.
- $Q$ must decrease by at least $2$.
~ The size of the step is not essential. An integer falls by at least $1$, which is already enough if $Q$ cannot become negative.
> A non-negative integer with the starting value $M$ can strictly decrease at most $M$ times, so the procedure stops.

? On a $4 \times 4$ floor two squares, marked with ×, are occupied. Can we cover the remaining squares with $1 \times 2$ tiles?
:::risba skica
opis: A floor of 4 × 4 squares, coloured like a chessboard. Each square has the letter B for white or Č for black. First row from the left: ×, Č, B, Č. Second row: Č, ×, Č, B. Third row: B, Č, B, Č. Fourth row: Č, B, Č, B. The occupied squares marked × are at the top left and the second square in the second row; both would be white.
območje: 0; 0 .. 4; 4
enota: 45
mreža: da
pravokotnik: 1; 3 .. 2; 4 | siva ozadje
pravokotnik: 3; 3 .. 4; 4 | siva ozadje
pravokotnik: 0; 2 .. 1; 3 | siva ozadje
pravokotnik: 2; 2 .. 3; 3 | siva ozadje
pravokotnik: 1; 1 .. 2; 2 | siva ozadje
pravokotnik: 3; 1 .. 4; 2 | siva ozadje
pravokotnik: 0; 0 .. 1; 1 | siva ozadje
pravokotnik: 2; 0 .. 3; 1 | siva ozadje
napis: 0,5; 3,5 | × | sredina | debelo
napis: 1,5; 3,5 | Č | sredina
napis: 2,5; 3,5 | B | sredina
napis: 3,5; 3,5 | Č | sredina
napis: 0,5; 2,5 | Č | sredina
napis: 1,5; 2,5 | × | sredina | debelo
napis: 2,5; 2,5 | Č | sredina
napis: 3,5; 2,5 | B | sredina
napis: 0,5; 1,5 | B | sredina
napis: 1,5; 1,5 | Č | sredina
napis: 2,5; 1,5 | B | sredina
napis: 3,5; 1,5 | Č | sredina
napis: 0,5; 0,5 | Č | sredina
napis: 1,5; 0,5 | B | sredina
napis: 2,5; 0,5 | Č | sredina
napis: 3,5; 0,5 | B | sredina
:::
- Yes, because $14$ squares remain, which is an even number.
~ An even number of squares is necessary but not enough. Count the colours too.
- Yes, if we also place tiles vertically.
~ A vertical tile also covers one white and one black square. Turning the tiles does not help.
+ No, because $6$ white and $8$ black squares remain.
> Both occupied squares are white. $6$ white and $8$ black squares remain, but every tile covers one white and one black, so a covering is not possible.

? A carpenter has $100$ chisels in exactly the reverse order (the widest on the far left). Each swap of two neighbouring chisels in the wrong order takes him $3$ seconds. Roughly how many minutes will the sorting take?
= 247.5 min | 1
~ 495 | The number of pairs is $\frac{100 \cdot 99}{2}$: you forgot to divide by $2$.
~ 5 | It is not one swap per chisel. What counts is the number of pairs in the wrong order.
~ 14850 | These are seconds. Divide by $60$.
> In the reverse order every pair is an inversion: $\frac{100 \cdot 99}{2} = 4950$ inversions. Each swap removes exactly one of them, so it takes $4950 \cdot 3 = 14850$ seconds, which is $247.5$ minutes.

? The numbers $1, 2, \dots, n$ are on a board. A move: you erase $a$ and $b$ and write $|a - b|$. For which smallest number $n > 10$ can the last number be $0$?
= 11
~ 12 | It is not about the parity of $n$ but about the parity of the sum $1 + 2 + \dots + n$. For $n = 11$ the sum is already even.
> The last number has the parity of the sum $\frac{n(n+1)}{2}$, so the sum must be even. For $n = 11$ the sum is $66$. Zero really can be reached: the pairs $(2, 3)$, $(4, 5)$, …, $(10, 11)$ give five ones, together with $1$ that makes six ones, these give three zeros, and the zeros give zero.

? A knight on a chessboard jumps in the shape of the letter L ($2$ squares in one direction and $1$ at right angles to it). Can it return to its starting square after exactly $25$ jumps?
- Yes, if the chessboard is big enough.
~ The size of the chessboard does not change the colour on which the knight lands. The parity of the number of jumps decides.
- We do not know, we would have to try all the paths.
~ Trying is not necessary: the invariant answers for all the paths at once.
+ No, because every jump changes the colour of the square, and after an odd number of jumps the knight stands on the other colour.
> A jump moves the knight by $2 + 1 = 3$ squares, so the sum of the row and column numbers changes by an odd number and the colour changes. After $25$ jumps the colour is different from the one at the start.

<<RACUN
vrednost: 8*8-2 | 62
vrednost: 62/2 | 31
vrednost: 32-30 | 2
vrednost: 10*11/2 | 55
vrednost: 2+0+3+0+1+0 | 6
vrednost: 100/4 | 25
vrednost: 10*2 | 20
vrednost: 20+5 | 25
vrednost: 20+6 | 26
vrednost: 20+4 | 24
vrednost: 25+24+25+26 | 100
vrednost: 13+15+17 | 45
vrednost: 17-13 | 4
vrednost: 100*99/2 | 4950
vrednost: 4950*3/60 | 247.5
vrednost: 100*99*3/60 | 495
vrednost: 100*3/60 | 5
vrednost: 11*12/2 | 66
vrednost: 8-2 | 6
>>

:::simboli
k | number of moves | | | $k \le M$
a, b | the two numbers we erase | | |
I | number of inversions | | | falls by $1$ per swap
i | row number | | |
j | column number | | |
M | starting value of the monovariant | | | a non-negative integer
:::
