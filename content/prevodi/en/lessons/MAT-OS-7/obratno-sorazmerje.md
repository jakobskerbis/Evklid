---
izvirnik: e8c4711d5da8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Three bricklayers build a garden wall in $8$ days. The school caretaker asks how long $6$ bricklayers would need. Žan answers at once: “$16$ days. Twice as many bricklayers, twice as many days. This is direct proportion!”

Is that true? Think about what the foreman on a building site would say. If he sends more people to the same wall, the work is finished **sooner**, not later. Žan used a rule he knows from direct proportion, but it does not apply here.

In direct proportion both quantities grow together. But in a workshop and on a building site you often meet the opposite relation: more workers means fewer days, wider boards mean fewer boards, longer pieces of a batten mean fewer pieces. We call this relation **inverse proportion**. Once you recognise it, you can disprove Žan's claim in one line.

## Razlaga

**Step 1: one doubling.** Three bricklayers are replaced by six. Each one works equally fast, so each does half as much work as before. So the wall is finished in half as many days: $8 : 2 = 4$ days. The number of bricklayers doubled, and the number of days halved.

*Hitri preizkus:* two carpenters make a wardrobe in $6$ days. In how many days do four make it? (Odgovor: in $3$ days.)

**Step 2: a name for this relation.** Two quantities are **inversely proportional** if, when one becomes a certain number of times larger, the other becomes **the same number of times smaller**. If one triples, the other is three times smaller. If one decreases to a quarter, the other is four times larger.

:::premisli
Three bricklayers build a wall in $8$ days. For how many days would a single bricklayer be building it? Predict before you read on.
---
$24$ days. There are three times fewer bricklayers, so it takes three times as long: $8 \cdot 3 = 24$.
:::

**Step 3: what stays the same.** Let us write all the possibilities for the same wall in a table and add a column with the product.

| bricklayers $x$ | days $y$ | product $x \cdot y$ |
|---|---|---|
| $1$ | $24$ | $24$ |
| $2$ | $12$ | $24$ |
| $3$ | $8$ | $24$ |
| $4$ | $6$ | $24$ |
| $6$ | $4$ | $24$ |

The product is the same in every row. This is no coincidence: $24$ is the amount of work expressed in “bricklayer-days”. This is how many days a single bricklayer would work.

In inverse proportion the **product** is constant:

$$x \cdot y = k$$

The number $k$ is the **constant of inverse proportion**. In direct proportion the quotient $\dfrac{y}{x}$ was constant, here the product is constant.

*Hitri preizkus:* does the pair “$5$ bricklayers, $5$ days” belong in the table? (No, because $5 \cdot 5 = 25$, not $24$.)

**Step 4: calculating with two pairs.** If you know one pair $(x_1, y_1)$ and one quantity of the other pair, use the equality of the products:

$$x_1 \cdot y_1 = x_2 \cdot y_2$$

For Žan's problem: $3 \cdot 8 = 6 \cdot y$, so $24 = 6 \cdot y$ and $y = 24 : 6 = 4$ days. Žan was wrong: six bricklayers need $4$ days, not $16$.

*Hitri preizkus:* how many days would $12$ bricklayers need? (Odgovor: $24 : 12 = 2$ days.)

**Step 5: with fractions too.** The factor is not always a natural number. Four roofers build a roof frame in $9$ days. If $6$ roofers come, their number increases by the factor $\dfrac{6}{4} = \dfrac{3}{2}$. So the number of days is multiplied by the reciprocal $\dfrac{2}{3}$: $9 \cdot \dfrac{2}{3} = 6$ days. Let us check with the product: $4 \cdot 9 = 36$ and $6 \cdot 6 = 36$.

*Hitri preizkus:* we multiply the number of workers by $\dfrac{4}{3}$. By what is the number of days multiplied? (By $\dfrac{3}{4}$.)

**Step 6: not every decrease is inverse proportion.** A carpenter cuts a piece off a board of length $100\,\text{cm}$. Let the length of the piece cut off be $x$ and the length of what is left $y$. As $x$ grows, $y$ falls.

:::premisli
Are $x$ and $y$ inversely proportional? Compare $x = 20\,\text{cm}$ and $x = 40\,\text{cm}$.
---
No. For $x = 20$ we have $y = 80$, and for $x = 40$ we have $y = 60$. The piece doubled, but what is left did not halve. The products $20 \cdot 80 = 1600$ and $40 \cdot 60 = 2400$ are not equal. It is the sum $x + y = 100$ that is constant, not the product.
:::

So always check the products, not just the direction of change.

**Step 7: in the simulation.** In the simulation below (Inverse proportion), set “days for 1 worker” to $24$. Then move the “workers” slider from $2$ to $6$. Watch the coloured rectangle: it becomes wider and lower, but its area stays $24$. The points do not lie on a straight line but on a curve that falls and only gets closer and closer to the axes.

**Condition.** We calculate as if everyone works equally fast and nobody gets in anyone's way. With a very large number of workers this no longer holds: $240$ bricklayers do not build a wall in a tenth of a day, because they cannot all get to the wall at the same time.

## Rešeni primeri

### Example 1: pieces of a batten

A carpenter cuts a batten of length $240\,\text{cm}$ into equal pieces. He wrote down how many pieces he gets for different lengths of a piece. Are the length of a piece and the number of pieces inversely proportional?

| length of a piece [cm] | number of pieces |
|---|---|
| $20$ | $12$ |
| $30$ | $8$ |
| $40$ | $6$ |
| $60$ | $4$ |

**Podatki:** length of the batten $240\,\text{cm}$; pairs (length of a piece, number of pieces): $(20\,\text{cm}, 12)$, $(30\,\text{cm}, 8)$, $(40\,\text{cm}, 6)$, $(60\,\text{cm}, 4)$
**Iščemo:** whether the quantities are inversely proportional, and the constant $k$

:::formula
Inverse proportion: the product $x \cdot y = k$ is the same in all the pairs.
:::

**Rešitev:**

1. We work out the products, because inverse proportion requires them to be equal: $20 \cdot 12 = 240$, $30 \cdot 8 = 240$, $40 \cdot 6 = 240$, $60 \cdot 4 = 240$.
2. All the products are equal to $240$, so $k = 240$. This is simply the length of the batten in centimetres.
3. Answer: the length of a piece and the number of pieces are inversely proportional, the constant is $k = 240$.

### Example 2: roofers

Six roofers put up a roof frame in $10$ days. In how many days do four roofers put it up if they work equally fast?

**Podatki:** $x_1 = 6$ roofers, $y_1 = 10$ days, $x_2 = 4$ roofers
**Iščemo:** the number of days $y_2$

:::formula
$x_1 \cdot y_1 = x_2 \cdot y_2$
:::

**Rešitev:**

1. Fewer roofers means more days, so this is inverse proportion.
2. The amount of work: $6 \cdot 10 = 60$ roofer-days.
3. The equation for four roofers: $4 \cdot y_2 = 60$.
4. We divide by $4$: $y_2 = 60 : 4 = 15$.
5. We check the direction: there are fewer roofers and more days. ✓
6. Answer: four roofers put up the roof frame in $15$ days.

### Example 3: help in the middle of the work (harder)

Eight workers would pave a courtyard in $15$ days. After $5$ days of work, two more equally fast workers join them. How many days does the paving take altogether?

**Podatki:** $8$ workers, $15$ days for the whole job; after $5$ days $2$ more workers come
**Iščemo:** the total number of days

:::formula
Work in worker-days: $k = x \cdot y$; remaining work $=$ number of workers $\cdot$ days
:::

**Rešitev:**

1. The whole job is $8 \cdot 15 = 120$ worker-days.
2. In the first five days they do $8 \cdot 5 = 40$ worker-days.
3. This leaves $120 - 40 = 80$ worker-days.
4. Now $8 + 2 = 10$ workers are working, so they need another $80 : 10 = 8$ days.
5. Altogether: $5 + 8 = 13$ days.
6. Answer: the paving takes $13$ days, two days fewer than without the help.

Careful: by dividing $120 : 10 = 12$ you would get a wrong answer, because you would overlook that only eight workers were working for the first five days.

### Example 4: your turn

For a workshop floor we need $48$ boards of width $15\,\text{cm}$. How many boards of the same length do we need if they are $12\,\text{cm}$ wide?

**Podatki:** $48$ boards, width $15\,\text{cm}$; new width $12\,\text{cm}$, the length of the boards is the same
**Iščemo:** the number of boards of width $12\,\text{cm}$

:::formula
$x_1 \cdot y_1 = x_2 \cdot y_2$ (width of a board $\cdot$ number of boards is the width of the floor)
:::

**Rešitev:**

1. Narrower boards mean more boards, so this is inverse proportion.
2. The width of the floor: $48 \cdot 15 = 720\,\text{cm}$.
3. Write the equation for boards of width $12\,\text{cm}$ and solve it. Then check the direction of change.

:::premisli
How many boards of width $12\,\text{cm}$ do we need?
---
$12 \cdot y = 720$, so $y = 720 : 12 = 60$ boards. The boards are narrower, so there are more of them. ✓
:::

## Pogoste napake

- **Žan's mistake: direct instead of inverse.** With $3$ bricklayers and $8$ days he works out $6$ bricklayers $\Rightarrow$ $16$ days. This is the rule for direct proportion. Before you calculate, ask yourself: do more workers mean more time or less? In inverse proportion the answer is “less”.
- **The difference instead of “how many times”.** Someone thinks: $5$ pumps take $12$ minutes, with $10$ pumps there are $5$ more, so $5$ minutes less, $7$ minutes. Inverse proportion is not about “how much more” but about “how many times”. There are twice as many pumps, so the time is half as long: $6$ minutes.
- **Declaring every decrease to be inverse proportion.** With the $100\,\text{cm}$ board, what is left falls as the piece grows, but the product is not constant. Check the products in at least two pairs.
- **An equation from direct proportion.** The equation $\dfrac{4}{6} = \dfrac{8}{y}$ belongs to direct proportion and leads to $y = 12$. In inverse proportion write the equality of the products: $4 \cdot 6 = 8 \cdot y$, so $y = 3$.
- **Overlooking the part already done.** In problems where the number of workers changes in the middle of the work, first subtract what has already been done, as in Example 3.

## Povzetek

- Two quantities are inversely proportional if, when one becomes a certain number of times larger, the other becomes the same number of times smaller.
- The **product** is constant: $x \cdot y = k$; $k$ is the constant of inverse proportion.
- For two pairs we have $x_1 \cdot y_1 = x_2 \cdot y_2$.
- If we multiply one quantity by the fraction $\dfrac{p}{q}$, the other is multiplied by $\dfrac{q}{p}$.
- In direct proportion the quotient is constant, in inverse proportion the product. A decrease alone is not yet proof.
- Typical examples: workers and days, width and number of boards, length and number of pieces.
- Check the result by its direction: more workers, fewer days.

## Drugače: Na sliki

On squared paper, draw all the rectangles made of $24$ squares:

- $1$ by $24$: very narrow and tall,
- $2$ by $12$,
- $3$ by $8$,
- $4$ by $6$,
- $6$ by $4$,
- $8$ by $3$,
- $12$ by $2$,
- $24$ by $1$: very wide and low.

The width is the number of bricklayers, the height the number of days. All the rectangles have the same area, $24$ squares: this is the constant product $k$. When you make the rectangle wider, it must become lower, otherwise there would no longer be $24$ squares.

Plot the top right vertices of these rectangles in a coordinate system: $(1, 24)$, $(2, 12)$, $(3, 8)$, $(4, 6)$, $(6, 4)$, $(8, 3)$, $(12, 2)$, $(24, 1)$. They do not lie on a straight line, as in direct proportion, but on a curve that falls steeply at first and then more and more gently. It never touches the axes, because no product with zero is $24$.

## Drugače: Bolj natančno

From $x \cdot y = k$ we express $y$:

$$y = \frac{k}{x}$$

So $x$ must not be $0$: we cannot divide by zero. $k$ is not $0$ either.

Why does a constant product mean “$n$ times more, $n$ times less”? Let $x_1 \cdot y_1 = k$ and $x_2 = n \cdot x_1$. Then:

$$y_2 = \frac{k}{n \cdot x_1} = \frac{1}{n} \cdot \frac{k}{x_1} = \frac{y_1}{n}$$

This holds for fractions too. If we multiply $x$ by $\dfrac{3}{2}$, $y$ is multiplied by $\dfrac{2}{3}$, because $\dfrac{3}{2} \cdot \dfrac{2}{3} = 1$ and the product stays $k$.

Comparing the two kinds of proportion:

| | direct | inverse |
|---|---|---|
| when $x$ doubles, $y$ | doubles | halves |
| what is constant | $\dfrac{y}{x} = k$ | $x \cdot y = k$ |
| written as | $y = k \cdot x$ | $y = \dfrac{k}{x}$ |
| graph | a straight line through $(0, 0)$ | a curve that falls |

The relation $x + y = 100$ for the board is a third kind: the sum is constant. As $x$ grows, $y$ always falls by the same number of centimetres, but not by the same factor.

## Preveri se

? Which statement about inversely proportional quantities is true?
- Their quotient is always the same.
~ Direct proportion has a constant quotient. In inverse proportion the product is constant.
+ Their product is always the same.
- Every relation in which one quantity grows and the other falls is called inverse proportion.
~ With the $100\,\text{cm}$ board, what is left falls, but the product is not constant. It must fall by the same factor.
- When one doubles, the other decreases by $2$.
~ Not “by $2$” but “to a half”: inverse proportion is about “how many times”.
> In inverse proportion $x \cdot y = k$ holds for all pairs.

? Tina solved the problem: “$4$ bricklayers build a wall in $6$ days. In how many days do $8$ bricklayers build it?” She wrote $\dfrac{4}{6} = \dfrac{8}{y}$ and got $y = 12$ days. Where is the mistake?
- The mistake is in the calculation; $y$ should be $16$.
~ The calculation from her equation is correct. It is the equation that is wrong.
+ She used direct proportion; the correct equation is $4 \cdot 6 = 8 \cdot y$, so $y = 3$.
- There is no mistake: more bricklayers means more work, so more days.
~ The wall is the same, so the work is the same. More bricklayers finish it sooner.
> More bricklayers means fewer days, so this is inverse proportion: $24 = 8 \cdot y$, $y = 3$ days.

? Workshop A: $3$ carpenters make a kitchen in $12$ days. Workshop B: $4$ carpenters make another kitchen in $10$ days. Which kitchen needed more work (all the carpenters work equally fast)?
- Kitchen A, because it took more days.
~ The number of days alone does not tell you the amount of work; it also matters how many carpenters were working.
+ Kitchen B, because $4 \cdot 10 = 40$ is more than $3 \cdot 12 = 36$ carpenter-days.
- Both the same, because both took about two weeks.
~ We compare the work with the product carpenters $\cdot$ days: $36$ and $40$ are not equal.
> The amount of work is the product of the number of carpenters and the number of days: A $36$, B $40$ carpenter-days.

? Five identical pumps pump the water out of a construction pit in $12$ minutes. In how many minutes do $10$ of these pumps do it?
- $24$ minutes
~ That is direct proportion. More pumps have to work for a shorter time.
- $7$ minutes
~ There are not “$5$ more” pumps but twice as many; the time is half as long, not $5$ minutes shorter.
+ $6$ minutes
- $60$ minutes
~ $60$ is the constant $5 \cdot 12$, which you still have to divide by $10$.
> $5 \cdot 12 = 60$, then $10 \cdot t = 60$ and $t = 6$ minutes.

? Six pupils would make the scenery for a play in $10$ hours. After $4$ hours three more equally fast pupils join them. How many hours does the work take altogether?
- $15$ hours
~ That is direct proportion ($10 \cdot 9 : 6$). More pupils means fewer hours.
- $4$ hours
~ That is how long only the remaining part takes. Add the first $4$ hours as well.
+ $8$ hours
- Approximately $6.7$ hours
~ That would be the case if nine pupils had worked from the beginning. For the first $4$ hours there were six of them.
> The work: $6 \cdot 10 = 60$. In $4$ hours they do $24$, which leaves $36$. Nine pupils need $36 : 9 = 4$ hours. Altogether $4 + 4 = 8$ hours.

:::simboli
x | first quantity, for example the number of bricklayers | |
y | second quantity, for example the number of days | y = \frac{k}{x} |
k | constant of inverse proportion | k = x \cdot y | | the constant product of the quantities
x_1, y_1 | first pair of values | |
x_2, y_2 | second pair of values | | | x₁ · y₁ = x₂ · y₂
n | how many times the first quantity increases | | | if x₂ = n · x₁, then y₂ = y₁ : n
:::
