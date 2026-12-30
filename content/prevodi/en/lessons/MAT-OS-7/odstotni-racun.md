---
izvirnik: 46efe7c02699
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At basketball practice Luka scores $9$ out of $15$ free throws, Maja $12$ out of $20$. Later, at home, Maja plays a computer game: her hero still has $150$ out of $250$ life points.

Two completely different situations, but the same idea is hidden in both: **what part of the whole** we have. For Luka, for Maja and for the hero it is exactly $60$ out of every $100$, that is $60\,\%$.

Percentages are a common language for such comparisons. You use them to compare shooters who took different numbers of shots, to check whether football boots in a sale are really good value, and to work out by how much the membership fee at a club goes up.

## Razlaga

**A tempting wrong idea.** Maja scored $12$ free throws, Luka only $9$. So Maja is better? Almost everyone would conclude this. But Maja also took more throws. The number of successful throws alone does not tell us how successful a shooter was; we have to compare **the part of the whole**.

**Correction: we compare everything with $100$.** Imagine that both of them took $100$ throws and were just as successful.

- Luka: $\dfrac{9}{15} = \dfrac{60}{100}$.
- Maja: $\dfrac{12}{20} = \dfrac{60}{100}$.

Both would score $60$ out of $100$. They are equally successful. **Per cent** means “out of a hundred”; we write it with the sign $\%$:

$$1\,\% = \frac{1}{100} = 0.01$$

:::premisli
A third player scores $7$ out of $10$ throws. Predict: is he more successful than Luka and Maja or not?
---
He is. $\dfrac{7}{10} = \dfrac{70}{100} = 70\,\%$, which is more than $60\,\%$, although he has the fewest successful throws.
:::

**Three quantities.** Every percentage problem has three quantities:

- **base** $o$: the whole, which corresponds to $100\,\%$ (all the throws, all the points, the original price);
- **percentage** $p\,\%$: how many hundredths of the base we take;
- **part** $d$: the part of the base that corresponds to the percentage (successful throws, remaining points).

For Maja the base is $20$ throws, the part is $12$ successful throws, the percentage is $60\,\%$.

**Picture: a double number line.** Above the line we write percentages, below it the same points in throws. Both scales stretch in direct proportion:

| Percentage | $10\,\%$ | $60\,\%$ | $100\,\%$ |
|---|---|---|---|
| Maja (throws) | $2$ | $12$ | $20$ |

Because the scales are directly proportional, the relationship $\dfrac{d}{o} = \dfrac{p}{100}$ holds. From it we get:

$$d = o \cdot \frac{p}{100}$$

$$p = \frac{d}{o} \cdot 100$$

$$o = \frac{d \cdot 100}{p}$$

You can replace all three with the unitary method, which you already know: first work out $1\,\%$, then the percentage you want.

In the simulation below (“Percentages on a grid and a double number line”), set the base to $250$ and the percentage to $60\,\%$. On the grid $60$ out of $100$ squares are coloured, and on the line you can read the part: $150$, exactly as many points as Maja's hero has.

**Discount and price rise.** Another tempting mistake is hidden here: “a discount of $20\,\%$ means $20$ euros less”. No. A percentage is always a part of the base, and the base is the **original price**.

- A discount of $p\,\%$: we pay $(100 - p)\,\%$ of the original price. For a discount of $20\,\%$ this is $80\,\%$, that is $0.8$ of the original price.
- A price rise of $p\,\%$: the new price is $(100 + p)\,\%$ of the original. For a price rise of $20\,\%$ this is $120\,\%$, that is $1.2$ of the original price.

:::premisli
The price of a pair of football boots goes up by $10\,\%$, and a month later it goes down by $10\,\%$. Do the boots cost the same as at the start? Why?
---
No, they cost less. For $100\,\text{€}$: a rise to $110\,\text{€}$, then a discount of $10\,\%$ of $110\,\text{€}$, which is $11\,\text{€}$, so $99\,\text{€}$. We work out the second percentage from a larger base, so more euros are taken off than were added.
:::

## Rešeni primeri

### Example 1: wins in a season

A basketball team played $30$ games in a season and won $40\,\%$ of them. How many wins did it have?

**Podatki:** base $o = 30$ games, percentage $p = 40\,\%$
**Iščemo:** the part $d$ (number of wins)

:::formula
$d = o \cdot \dfrac{p}{100}$
:::

**Rešitev:**

1. The base is all the games, because the percentage describes a part of the season.
2. $\dfrac{40}{100} = 0.4$.
3. $d = 30 \cdot 0.4 = 12$.
4. Answer: the team won $12$ times.

### Example 2: who is the better shooter?

The handball player Tim scored $18$ out of $24$ seven-metre throws, Nik $21$ out of $30$. Who is the more successful shooter?

**Podatki:** Tim $d_1 = 18$, $o_1 = 24$; Nik $d_2 = 21$, $o_2 = 30$
**Iščemo:** the success percentages $p_1$ and $p_2$

:::formula
$p = \dfrac{d}{o} \cdot 100$
:::

**Rešitev:**

1. Tim: $\dfrac{18}{24} = 0.75$, so $p_1 = 75\,\%$.
2. Nik: $\dfrac{21}{30} = 0.7$, so $p_2 = 70\,\%$.
3. Nik has more goals, but he also took more throws. The percentage decides.
4. Answer: Tim is more successful ($75\,\%$ against $70\,\%$).

### Example 3: the price before the discount

After a discount of $25\,\%$ football boots cost $63\,\text{€}$. How much did they cost before the discount?

**Podatki:** discount $25\,\%$, price after the discount $63\,\text{€}$
**Iščemo:** the original price $o$

:::formula
After a discount of $25\,\%$ we pay $p = (100 - 25)\,\% = 75\,\%$ of the base.

$o = \dfrac{d \cdot 100}{p}$
:::

**Rešitev:**

1. The base is the original price, which we do not know. The price $63\,\text{€}$ is not $100\,\%$.
2. After the discount we pay $100\,\% - 25\,\% = 75\,\%$ of the original price, so $d = 63\,\text{€}$ and $p = 75\,\%$.
3. $1\,\%$ of the original price is $63 : 75 = 0.84\,\text{€}$.
4. $100\,\%$ is $0.84 \cdot 100 = 84\,\text{€}$.
5. Check: $25\,\%$ of $84\,\text{€}$ is $21\,\text{€}$, and $84 - 21 = 63$. ✓
6. Answer: the boots cost $84\,\text{€}$.

### Example 4: now you

The annual membership fee at a tennis club is $240\,\text{€}$. The club raises it by $15\,\%$. What is the new membership fee?

**Podatki:** base $o = 240\,\text{€}$, price rise $15\,\%$
**Iščemo:** the new membership fee

:::formula
After the rise the price is $(100 + p)\,\%$ of the base.
:::

**Rešitev:**

1. The base is the old membership fee, because we work out the rise from it.
2. The new membership fee is $100\,\% + 15\,\% = 115\,\%$ of the old one, that is $1.15$ of the old one.
3. Work it out yourself, then check:

:::premisli
How much is the new membership fee?
---
$240 \cdot 1.15 = 276\,\text{€}$. Another way: the rise is $240 \cdot 0.15 = 36\,\text{€}$, the new price $240 + 36 = 276\,\text{€}$.
:::

## Pogoste napake

- **Comparing the number of goals instead of percentages.** “Nik scored $21$, Tim $18$, so Nik is better.” Wrong, because they took different numbers of throws. Correction: work out the percentage for both and compare the percentages.
- **A percentage as euros.** “A discount of $20\,\%$ on $30\,\text{€}$ is $30 - 20 = 10\,\text{€}$.” A percentage is not an amount, it is a part of the base: $20\,\%$ of $30\,\text{€}$ is $6\,\text{€}$, so we pay $24\,\text{€}$.
- **The wrong base when working backwards.** When looking for the price before a discount, pupils add $25\,\%$ of $63\,\text{€}$ and get $78.75\,\text{€}$. But $25\,\%$ is a part of the original price, not of the new one. Correction: the new price is $75\,\%$ of the original; from there work out $1\,\%$ and $100\,\%$.
- **“A discount and a price rise cancel out.”** After a rise of $10\,\%$ and a discount of $10\,\%$ the price falls from $100\,\text{€}$ to $99\,\text{€}$, because the bases are different.
- **The loss instead of what is left.** If a game takes $30\,\%$ of the points, $30\,\%$ is the loss; $70\,\%$ is left. Read what the problem is asking.

## Povzetek

- $1\,\% = \dfrac{1}{100}$; the percentage tells us how many hundredths of the base we take.
- The base $o$ is the whole ($100\,\%$), the part $d$ is a part of the base, $p\,\%$ is the percentage.
- $d = o \cdot \dfrac{p}{100}$, $p = \dfrac{d}{o} \cdot 100$, $o = \dfrac{d \cdot 100}{p}$; all three come from $\dfrac{d}{o} = \dfrac{p}{100}$.
- Unitary method: first $1\,\%$, then the percentage you want.
- We compare success with percentages, not with the number of goals.
- A discount of $p\,\%$: we pay $(100 - p)\,\%$ of the original price. A price rise of $p\,\%$: the new price is $(100 + p)\,\%$.
- In every problem, first decide what the base is.

## Drugače: Kot zgodba

Zala is the statistician of a football team. The coach asked her: “Who should take the penalties, Jan or Tilen?” Jan scored $8$ out of $10$, Tilen $12$ out of $16$.

At first Zala wanted to say “Tilen, because he scored more”. Then she remembered that Tilen had also taken more shots. So she imagined that each of them took $100$ shots. Jan scores $8$ out of $10$, that is $80$ out of $100$. Tilen scores $12$ out of $16$; this is $3$ out of $4$, that is $75$ out of $100$.

“Jan, with $80\,\%$,” she told the coach. “Tilen has $75\,\%$.”

After the match the club sold shirts at a discount of $20\,\%$. A shirt had cost $50\,\text{€}$ before. Zala did not subtract $20$ euros; she worked out $20\,\%$ of $50\,\text{€}$, which is $10\,\text{€}$, and paid $40\,\text{€}$. For both decisions she first asked herself the same thing: “What is the whole here?”

## Drugače: Korak za korakom s številkami

The unitary method through $1\,\%$ works for all three types of problem.

**Part:** how much is $15\,\%$ of $240\,\text{€}$?

| Step | Calculation |
|---|---|
| $100\,\%$ | $240\,\text{€}$ |
| $1\,\%$ | $240 : 100 = 2.4\,\text{€}$ |
| $15\,\%$ | $15 \cdot 2.4 = 36\,\text{€}$ |

**Base:** $75\,\%$ of the price is $63\,\text{€}$. What is the whole price?

| Step | Calculation |
|---|---|
| $75\,\%$ | $63\,\text{€}$ |
| $1\,\%$ | $63 : 75 = 0.84\,\text{€}$ |
| $100\,\%$ | $0.84 \cdot 100 = 84\,\text{€}$ |

**Percentage:** $18$ goals out of $24$ throws. We divide the part by the base and multiply by $100$: $\dfrac{18}{24} \cdot 100 = 75$, so $75\,\%$.

Always: at the top write what $100\,\%$ is, then go to $1\,\%$ and from there to the row you are looking for.

## Preveri se

? A handball player scored $6$ out of $8$ shots, which is $75\,\%$. What is the base in this case?
- $6$
~ $6$ is the part: the successful shots are only a part of all the shots.
+ $8$
- $75$
~ $75$ is the percentage, not the base; it tells us how many hundredths of the base the part is.
- $100$
~ $100\,\%$ corresponds to the base, but the base itself is the number of shots, $8$.
> The base is the whole, so all $8$ shots. The part is the $6$ successful ones, the percentage is $75\,\%$.

? Three shooters: A scored $16$ out of $20$, B $9$ out of $12$, C $14$ out of $25$. Order them from the most to the least successful.
+ A, B, C
- A, C, B
~ This is the order by number of goals. C took the most shots, so more goals do not give him a higher percentage.
- B, A, C
~ This is the order by fewest missed shots. This does not take into account how many shots each one took either.
> A: $80\,\%$, B: $75\,\%$, C: $56\,\%$. We compare success with percentages.

? What happens to the price of a ball if it first goes up by $20\,\%$ and then goes down by $20\,\%$?
- The price is the same as at the start.
~ The percentages do not cancel out, because the second is worked out from the higher, increased price.
+ The price is lower than at the start.
- The price is higher than at the start.
~ The discount is worked out from the higher price, so it takes off more euros than the rise added.
> For $100\,\text{€}$: $100 \cdot 1.2 = 120\,\text{€}$, then $120 \cdot 0.8 = 96\,\text{€}$. The price is lower by $4\,\text{€}$.

? A hero in a game has $250$ life points. An attack takes $30\,\%$ of the points. How many points are left?
- $75$
~ These are the lost points, not the remaining ones. The problem asks what is left.
- $220$
~ You subtracted $30$ points instead of $30\,\%$ of $250$.
+ $175$
> Loss: $250 \cdot 0.3 = 75$ points. $250 - 75 = 175$ points are left, which is $70\,\%$.

? After a discount of $20\,\%$ a tennis racket costs $48\,\text{€}$. What was the original price?
- $57.60\,\text{€}$
~ This is $48\,\text{€}$ plus $20\,\%$ of $48\,\text{€}$. The discount was worked out from the original price, not from $48\,\text{€}$.
- $68\,\text{€}$
~ You added $20$ euros. A percentage is not an amount in euros.
+ $60\,\text{€}$
- $38.40\,\text{€}$
~ You subtracted the discount once more. You are looking for the price before the discount, which is higher than $48\,\text{€}$.
> $48\,\text{€}$ is $80\,\%$ of the original price. $1\,\%$ is $48 : 80 = 0.6\,\text{€}$; $100\,\%$ is $60\,\text{€}$. Check: $60 \cdot 0.8 = 48$.

:::simboli
d | part | d = o \cdot \frac{p}{100} | | a part of the base
o | base (the whole) | o = \frac{d \cdot 100}{p} | | corresponds to 100 %
p | percentage | p = \frac{d}{o} \cdot 100 | | we write p %; 1 % = 1/100
:::
