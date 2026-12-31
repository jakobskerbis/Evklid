---
izvirnik: 46244cb5bce7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 20th century two mathematicians asked a question that seems more suited to players than to scientists. The American mathematician Charles Bouton completely solved a game of taking objects from heaps and gave it the name **Nim**: for every position he could say in advance who would win. The German mathematician Ernst Zermelo wondered about chess: does one of the players have a way to win no matter how the opponent plays?

Both were after the same insight: if there is no luck in a game and both players can see everything, you can **calculate** the outcome in advance. Later the first computer players were built on this idea.

At a music camp Ana and Bor play a game with a drum during the break: they take turns to play $1$ or $2$ beats, and whoever plays the tenth beat wins. Ana starts. Can she win, however well Bor plays? Games like this are common in competitions, and the answer is strategy, not luck.

## Razlaga

**1. One example, all the way through.** Let us solve the drum game. Instead of the beats already played, we count how many beats are **still left** until the tenth. We start from the end, where everything is clear.

- $0$ left: the opponent has just played the tenth beat. The player to move has lost.
- $1$ or $2$ left: the player to move plays them all and wins.
- $3$ left: you play $1$ and leave $2$, or you play $2$ and leave $1$. Both times the opponent wins. You have lost.
- $4$ or $5$ left: you play just enough to leave $3$. Now it is the opponent who is in a bad position.

On the number line we mark a losing position with **P** and a winning position with **Z** (from the Slovenian words *poraz*, defeat, and *zmaga*, victory), always for the player **to move**:

:::risba premica
opis: A number line from 0 to 10 for the number of beats still left. At 0, 3, 6 and 9 there is a P (losing position, empty circle), at 1, 2, 4, 5, 7, 8 and 10 a Z (winning position, filled circle), always for the player to move.
od: 0
do: 10
točka: 0 | P | prazna rdeča
točka: 1 | Z | zelena
točka: 2 | Z | zelena
točka: 3 | P | prazna rdeča
točka: 4 | Z | zelena
točka: 5 | Z | zelena
točka: 6 | P | prazna rdeča
točka: 7 | Z | zelena
točka: 8 | Z | zelena
točka: 9 | P | prazna rdeča
točka: 10 | Z | zelena
podnapis: The number tells you how many beats are still left. P: losing (empty circle), Z: winning (filled circle).
:::

At the start $10$ are left, which is **Z**. Ana plays $1$ beat and leaves Bor $9$. After that she always makes Bor's move up to $3$: if Bor plays $1$, Ana plays $2$; if Bor plays $2$, Ana plays $1$. The numbers left go $9, 6, 3, 0$, and the tenth beat is Ana's.

:::premisli
Who wins if the twelfth beat wins instead of the tenth? Predict using the number line before you look.
---
Bor. The number $12$ is a multiple of $3$, so this is a **P** position for Ana. Whatever she plays, Bor makes it up to $3$ and again leaves her a multiple of $3$.
:::

**2. The rules for positions.** From the example we can read off two rules that hold for every game without luck that is certain to end:

- A position is **winning (Z)** if there is *at least one* move that leaves the opponent a **P** position.
- A position is **losing (P)** if *all* moves lead to **Z** positions. A position with no move is also **P**, when the player who makes the last move wins.

A **strategy** is an instruction for what to do in every position. A winning strategy means: always leave your opponent **P** positions.

**3. Generalisation.** Instead of beats we often take counters from a heap. If you may take from $1$ to $k$ counters and whoever takes the last one wins, the **P** positions are exactly the multiples of $k + 1$. Whatever the opponent takes, you make it up to $k + 1$. In the simulation below (A game with counters: find the winning strategy), set $16$ counters and at most $3$ per turn, then switch on “show the strategy”. Notice that the losing positions are $4$ apart.

**4. Symmetry.** You can solve some games without a table. Suppose there are two **equal heaps** on the table, and the player to move takes any number of counters from one heap. The second player always takes the same number from the other heap. So after their move the heaps are equal again. If the first player still has a move, so does the second; that is why the second player takes the last counter. This is called a **mirror strategy**.

:::premisli
Why does the mirror strategy not work if the heaps are different, for example $5$ and $3$, and it is the first player's turn?
---
Because the one who mirrors must be the player who has just left *equal* heaps to the other. With $5$ and $3$ the first player takes $2$ from the larger heap, makes $3$ and $3$, and from then on does the mirroring. Here the mirror strategy belongs to the first player.
:::

**5. The procedure.** Final position → mark **P** and **Z** working backwards → look for a pattern or a symmetry → describe the move that always leaves the opponent **P**.

## Rešeni primeri

### Example 1 (easier): $21$ beats

Two drummers take turns to play $1$, $2$ or $3$ beats. Whoever plays the twenty-first beat wins. Who has a winning strategy and what is the first move?

**Podatki:** $21$ beats, $1$ to $3$ beats per turn, the last beat wins
**Iščemo:** who wins and with what strategy

:::formula
The **P** positions are multiples of $k + 1$; here $k = 3$, so multiples of $4$.
:::

**Rešitev:**

1. Losing positions (number of beats left): $0, 4, 8, 12, 16, 20$.
2. At the start $21$ are left; this is not a multiple of $4$, so the position is **Z** for the first player.
3. The first player plays $21 - 20 = 1$ beat and leaves the opponent $20$.
4. After that they always make the opponent's move up to $4$: the numbers left are $16, 12, 8, 4, 0$.
5. Answer: the first drummer wins; they first play $1$ beat, and then each time just enough to make $4$ altogether in the round.

### Example 2: two piles of sheet music

On a music stand there are two piles of sheet music: $9$ and $6$ sheets. The players take turns to take any number of sheets (at least one) from **one** pile. Whoever takes the last sheet wins. Who wins?

**Podatki:** piles of $9$ and $6$, one move takes $1$ or more sheets from one pile, the last sheet wins
**Iščemo:** the winner and their strategy

:::formula
Two equal piles are a **P** position for the player to move (the opponent's mirror strategy).
:::

**Rešitev:**

1. The piles are not equal, so the first player can make them equal: they take $9 - 6 = 3$ sheets from the larger pile.
2. The second player now gets $6$ and $6$, which is a **P** position.
3. Whatever the second player takes from one pile, the first takes the same from the other. After each move of the first player the piles are equal.
4. When the second player empties one pile, the first empties the other and takes the last sheet.
5. Answer: the first player wins; they first take $3$ sheets from the larger pile and then mirror.

### Example 3 (harder): a game with keys

A toy has a row of $15$ keys, numbered from $1$ to $15$. The players take turns to press **one** key or **two neighbouring** keys. A pressed key stays down and must not be pressed again. Whoever cannot play any more loses. Who has a winning strategy?

**Podatki:** $15$ keys in a row; a move: one key or two neighbouring free keys; with no move you lose
**Iščemo:** the winner and their strategy

:::formula
Symmetry: the first player creates two equal groups, then mirrors key $t$ to key $16 - t$.
:::

**Rešitev:**

1. A table of positions would be too long, so we look for symmetry around the middle key $8$.
2. The first player presses key $8$. Two separate groups are left: keys $1$ to $7$ and $9$ to $15$, with $7$ keys each.
3. If the second player presses key $t$, the first presses $16 - t$. If the second presses the neighbouring keys $t$ and $t + 1$, the first presses $15 - t$ and $16 - t$. These keys are on the other side and still free, because the position before the second player's move is symmetrical.
4. After each move of the first player the position is symmetrical again, so the first player always has a reply. It is the second player who runs out of moves.
5. Answer: the first player wins; they start with the middle key and then mirror. (With $14$ keys the first player would press the two neighbouring middle keys $7$ and $8$.)

### Example 4 – now you: the last beat loses

The rules are as in Example 1, but with one change: whoever plays the **last** beat **loses**. There are $22$ beats, $1$ to $3$ per turn.

**Podatki:** $22$ beats, $1$ to $3$ per turn, the last beat loses
**Iščemo:** the winner's first move

:::formula
The aim: to leave the opponent exactly $1$ beat. The losing positions are $4$ apart.
:::

**Rešitev:**

1. If you leave the opponent $1$ beat, they have to play it and lose. So $1$ left is a **P** position.
2. Because you make moves up to $4$, the **P** positions are: $1, 5, 9, 13, 17, 21$.
3. Finish it yourself:

:::premisli
Does the first player win? How many beats do they play at the start?
---
Yes. From $22$ they play $22 - 21 = 1$ beat and leave the opponent $21$, which is a **P** position. After that they make each move up to $4$; at the end the opponent is left with a single beat.
:::

## Pogoste napake

- **Greedy play.** “I will take as many as I can to reach the goal sooner.” It does not matter how many you take, but what position you leave. With $10$ beats and moves of $1$ or $2$, Ana leaves $8$ by playing $2$ beats, which is **Z** for Bor.
- **Multiples of $k$ instead of $k + 1$.** Anyone who may take up to $3$ may think that the losing positions are multiples of $3$. But you make moves up to $k + 1 = 4$, because the opponent takes $1$ to $3$ and you take the rest up to $4$.
- **The rules the wrong way round.** A position is not winning if you can move to **Z**. It is winning if you can move to **P**; it is losing only if *all* moves lead to **Z**.
- **Whom the label applies to.** **P** and **Z** apply to the player *to move*, not to the one who has just played. It is a good position when your opponent receives **P**.
- **Mirroring without symmetry.** The mirror strategy requires symmetry *after your move*. If you start and there is no symmetry, create it first; if the position is already symmetrical and it is your turn, it is your opponent who mirrors.

## Povzetek

- You can solve games without luck, in which both players see everything, in advance.
- **P** (losing) and **Z** (winning) apply to the player to move.
- **Z**: there is a move to **P**. **P**: all moves lead to **Z** (or there is no move, if the last move wins).
- Working backwards: from the end towards the start mark **P** and **Z**, then look for a pattern.
- Taking $1$ to $k$, the last one wins: **P** are the multiples of $k + 1$; you make moves up to $k + 1$.
- The last one loses: **P** are $1, k + 2, 2(k + 1) + 1, \dots$ (remainder $1$ when divided by $k + 1$).
- Two equal heaps are **P**: the opponent mirrors. With different heaps, make them equal.
- Symmetry in a row or on a board: take the middle, then mirror.

## Drugače: Z analogijo

Imagine a piece of music that ends on one particular note. A musician who knows where the end falls builds the phrases so that the final note is theirs. The **P** positions are like the “strong beats” in a bar: every $4$th beat. Anyone who can always land on the strong beat decides how the piece ends.

The mirror strategy is like an echo. Whatever the first player plays, the echo repeats on the other side of the hall. The echo is never left without a “move”, because it only ever repeats. That is why the last sound in the hall is the echo.

## Drugače: Bolj natančno

Why does every position have exactly one label, **P** or **Z**? The game is certain to end, so every position has only finitely many continuations. We label the final positions straight away. We give every other position its label once all the positions we can move to are labelled: if there is at least one **P** among them, it is **Z**, otherwise **P**. Because we always go one step back, we reach the start.

This is the heart of Zermelo's reasoning: in a finite game without luck and without a draw, one of the players has a winning strategy. In chess a draw is possible, so the following holds: either one of the players can guarantee a win, or both can guarantee at least a draw. Nobody knows which of these cases applies to chess, because there are too many positions.

For a game with several heaps Bouton discovered a rule that uses the binary representation of numbers. For two heaps it simplifies to what you already know: a position is **P** exactly when the heaps are equal.

## Preveri se

? A game: you take $1$ or $2$ counters, and whoever takes the last one wins. Which position (number of counters before your move) **does not belong** with the others?
- $6$
~ $6$ is a multiple of $3$, so it is losing, like the other three.
- $9$
~ $9$ is a multiple of $3$, so it is losing, like the other three.
+ $8$
- $12$
~ $12$ is a multiple of $3$, so it is losing, like the other three.
> The **P** positions are multiples of $1 + 2 = 3$: $6$, $9$ and $12$. From $8$ you take $2$ and leave the opponent $6$, so $8$ is a **Z** position.

? There are $32$ counters on the table. Two players take turns to take $1$ to $4$ counters, and the last counter wins. How many counters should the first player take?
- The first player has no winning move.
~ You conclude this if you think that the losing positions are multiples of $4$. You make moves up to $k + 1 = 5$.
- $4$
~ A greedy move. It would leave $28$, which is not a multiple of $5$, so the opponent would take $3$ and leave you $25$.
+ $2$
- $1$
~ It would leave $31$, which is not a multiple of $5$; the opponent takes $1$ and leaves $30$.
> The losing positions are multiples of $5$. Because $32 = 30 + 2$, the first player takes $2$ and leaves $30$, then makes each move up to $5$.

? The heaps are $5$ and $5$. The players may take any number from one heap, and the last one wins. Ana starts. What is the reason that Bor wins?
- Bor has more moves available than Ana.
~ Both have the same rules. What decides is the position a player receives, not the number of options.
+ After each of Bor's moves the heaps are equal again, so Bor always has a reply and takes the last counter.
- Ana has to take a whole heap at once.
~ Ana may take any number. Whatever she takes, Bor takes the same from the other heap.
> Equal heaps are a **P** position for Ana. Bor mirrors, so after his move the position is symmetrical again, and he takes the last counter.

? A game: you take $1$ or $2$, the last one wins. Luka analyses the positions. Which step is wrong?
- Step 1: $0$ is **P**, because the player to move has no move.
~ This step is correct: when there are no counters, the opponent has taken the last one and won.
- Step 2: $1$ and $2$ are **Z**, because you can take them all.
~ This step is correct: with one move you leave $0$, which is **P**.
- Step 3: $3$ is **P**, because both moves lead to **Z**.
~ This step is correct: from $3$ you can move only to $2$ or $1$, and both are **Z**.
+ Step 4: $4$ is **P**, because with one move you can reach $3$, which is **P**.
> If there is a move to **P**, the position is **Z**. From $4$ you take $1$, leave the opponent $3$ and win.

? You and your brother count aloud from $1$ upwards. You take turns to say $1$, $2$ or $3$ consecutive numbers. Whoever says $21$ loses. Is it better to start?
- Yes, the first player can always win.
~ That would be so if $21$ won. Because $21$ loses, you aim for $20$, and the first player cannot force that.
+ No, the second player wins if they always count up to the next multiple of $4$.
- Luck decides, there is no strategy.
~ There is no luck in the game and both players see everything, so one of them has a winning strategy.
> Whoever says $20$ wins. The target numbers are $4, 8, 12, 16, 20$. The first player can count at most to $3$, so the second counts to $4$ and then always makes the move up to $4$.

:::simboli
k | the largest number of counters in one move | | | the P positions are multiples of k + 1
t | the number of the key pressed by the second player | | | the first player replies with key 16 − t
:::
