---
izvirnik: f47263b73b4c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two situations from a shopping centre.

- At the checkout you may draw one coupon from a box without looking. There are $40$ coupons in the box, and $10$ of them give a discount.
- At a stall you spin a wheel of fortune with $8$ equal sectors. Two sectors give a prize.

Where do you have a better chance? At first sight the box is better, since it has $10$ winning coupons, while the wheel has only $2$ winning sectors. But in the box a quarter of the coupons win ($10$ out of $40$), and on the wheel a quarter of the sectors win ($2$ out of $8$). The chances are equal.

Both situations hide the same idea: what counts is the **fraction** of winning possibilities among all the equally likely ones. We call this fraction the **probability**. With it you can judge prize games, “every fourth wins” offers and promises that sound too good to be true.

## Razlaga

**1. A tempting wrong idea.** “On the wheel of fortune I win or I don't win. That is two possibilities, so the probability is $50\,\%$.”

Count the sectors. The wheel has $8$ equal sectors, and only $2$ of them win. If you spin it $80$ times, the pointer stops on a winning sector approximately $20$ times, not $40$ times. The mistake is that “I win” and “I don't win” are not **equally likely** possibilities: “I don't win” covers $6$ sectors, “I win” only $2$. We must count equally likely possibilities, and those are the sectors.

**2. Experiment and outcome.** An **experiment** is an action whose result we cannot predict in advance but which we can repeat: spinning a wheel, drawing a coupon, rolling a dice. An **outcome** is one possible result of the experiment. The wheel has $8$ outcomes (the sectors), a dice has $6$ outcomes ($1, 2, 3, 4, 5, 6$), a coin $2$ (heads and tails).

**3. Event.** An **event** is a statement about the result of an experiment, for example “I win a prize” or “an even number comes up”. The outcomes for which the event happens are the **favourable outcomes**. For “an even number comes up” the favourable outcomes are $2$, $4$ and $6$.

- A **certain event** happens for every outcome: “I draw a coupon” (there are only coupons in the box).
- An **impossible event** does not happen for any outcome: “a $7$ comes up”.
- A **random event** may or may not happen: “I draw a discount coupon”.

**4. Probability.** If all the outcomes of an experiment are equally likely, the probability of the event $A$ is:

$$P(A) = \frac{\text{number of favourable outcomes}}{\text{number of all outcomes}}$$

For the wheel: $P(\text{prize}) = \dfrac{2}{8} = \dfrac{1}{4}$. For the box: $P(\text{discount}) = \dfrac{10}{40} = \dfrac{1}{4}$.

:::premisli
Wheel $X$ has $4$ equal sectors and one of them wins. Wheel $Y$ has $12$ equal sectors and three of them win. A friend says: “I'll spin $Y$, it has three times as many winning sectors.” Is he right?
---
Both are the same: $\dfrac{1}{4} = \dfrac{3}{12}$. More winning sectors do not necessarily mean a higher probability; what counts is the fraction.
:::

**5. From $0$ to $1$.** There are never fewer than $0$ favourable outcomes and never more than all of them, so

$$0 \le P(A) \le 1$$

We write a probability as a fraction, a decimal or a percentage: $\dfrac{1}{4} = 0.25 = 25\,\%$.

| Event | Favourable | All | $P$ |
|---|---|---|---|
| I draw a voucher for $100$ € (there is none) | $0$ | $40$ | $0$ |
| I draw a discount coupon | $10$ | $40$ | $0.25$ |
| heads comes up | $1$ | $2$ | $0.5$ |
| I draw a coupon | $40$ | $40$ | $1$ |

:::risba premica
opis: Number line from 0 to 1 with marks at every quarter. At 0 there is the impossible event, at 0.25 a discount coupon, at 0.5 heads when tossing a coin, at 1 the certain event.
od: 0
do: 1
korak: 0,25
točka: 0 | impossible
točka: 0,25 | discount
točka: 0,5 | heads
točka: 1 | certain
:::

**6. Complementary event.** The complementary event of the event $A$ is “$A$ does not happen”. All the outcomes that are not favourable for $A$ are favourable for it, so

$$P(\text{not } A) = 1 - P(A)$$

For the box: $P(\text{no discount}) = 1 - \dfrac{1}{4} = \dfrac{3}{4}$.

**7. Probability and trials.** From statistics you know the relative frequency $f_r = \dfrac{f}{n}$: how many times the event happened ($f$) divided by the number of trials ($n$). The relative frequency is measured, the probability is calculated. With few trials they can differ a lot. With a very large number of trials the relative frequency is as a rule close to the probability.

In the simulation below (“Probability with trials”) choose “rolling a dice” and press “10” a few times. Then press “1000”. Watch how the bars (relative frequencies) get closer to the lines (the probabilities $\dfrac{1}{6}$).

:::premisli
You are going to roll a dice $60$ times. A friend claims: “Because $P = \dfrac{1}{6}$, a six will come up exactly $10$ times.” What do you answer?
---
Probability does not dictate the outcomes; it only tells us where the relative frequency settles after a very large number of rolls. In $60$ rolls, $8$ or $13$ sixes are quite usual. A dice does not remember what has already come up, so it does not “correct” anything.
:::

## Rešeni primeri

### Example 1 (easier): rolling a dice

What is the probability that a number greater than $4$ comes up when we roll a fair dice?

**Podatki:** fair dice, outcomes $1, 2, 3, 4, 5, 6$; event $A$: “a number greater than $4$ comes up”
**Iščemo:** $P(A)$

:::formula
$P(A) = \dfrac{\text{number of favourable outcomes}}{\text{number of all outcomes}}$ (outcomes equally likely)
:::

**Rešitev:**

1. There are $6$ outcomes in all. The dice is fair, so they are equally likely and we may use the formula.
2. The favourable outcomes are $5$ and $6$. The number $4$ is not greater than $4$, so it is not a favourable outcome.
3. $P(A) = \dfrac{2}{6} = \dfrac{1}{3}$.
4. Check: the result lies between $0$ and $1$.

The probability is $\dfrac{1}{3}$, approximately $33\,\%$.

### Example 2: coupons at the checkout

In a box at the checkout there are $40$ coupons: $24$ that say “Thank you for your purchase”, $10$ with a $5\,\%$ discount, $5$ with a $10\,\%$ discount and $1$ gift voucher for $20$ €. A customer draws one coupon without looking. What is the probability of getting a discount or the voucher?

**Podatki:** $24$ “Thank you” coupons, $10$ coupons with $5\,\%$, $5$ coupons with $10\,\%$, $1$ voucher for $20$ €
**Iščemo:** $P(\text{discount or voucher})$

:::formula
$P(A) = \dfrac{\text{number of favourable outcomes}}{\text{number of all outcomes}}$ and $P(\text{not } A) = 1 - P(A)$
:::

**Rešitev:**

1. The total number of coupons is $24 + 10 + 5 + 1 = 40$. Each coupon is one equally likely outcome.
2. All the coupons with a discount or a voucher are favourable: $10 + 5 + 1 = 16$.
3. $P = \dfrac{16}{40} = \dfrac{2}{5} = 0.4$.
4. Check with the complementary event: $P(\text{“Thank you”}) = \dfrac{24}{40} = \dfrac{3}{5}$, so $P = 1 - \dfrac{3}{5} = \dfrac{2}{5}$.

The customer gets a discount or the voucher with probability $\dfrac{2}{5}$, that is $40\,\%$.

### Example 3 (harder): how many blank tickets

A shopkeeper has $5$ winning tickets for a prize draw. He would like the probability of winning to be exactly $\dfrac{1}{8}$. How many blank tickets must he add to the drum?

**Podatki:** $5$ winning tickets, desired probability $P = \dfrac{1}{8}$
**Iščemo:** the number of blank tickets

:::formula
$P = \dfrac{\text{winning tickets}}{\text{all tickets}}$
:::

**Rešitev:**

1. The winning tickets must be an eighth of all the tickets, because $P = \dfrac{1}{8}$.
2. So the total number of tickets is $8 \cdot 5 = 40$.
3. The number of blank ones is $40 - 5 = 35$.
4. Check: $\dfrac{5}{40} = \dfrac{1}{8}$.

The shopkeeper must add $35$ blank tickets.

### Example 4 – your turn: two coins

We toss two coins at once. What is the probability that exactly one head comes up?

**Podatki:** two fair coins; H = heads, T = tails
**Iščemo:** $P(\text{exactly one head})$

:::formula
$P(A) = \dfrac{\text{number of favourable outcomes}}{\text{number of all outcomes}}$
:::

**Rešitev:**

1. We tell the coins apart: first and second. The outcomes are HH, HT, TH, TT. HT and TH are different outcomes. The coins are fair, so all four outcomes are equally likely.
2. Find the favourable outcomes and calculate the probability.

:::premisli
What is the probability?
---
HT and TH are favourable, so $2$ out of $4$: $P = \dfrac{2}{4} = \dfrac{1}{2}$. If you count only “$0$, $1$ or $2$ heads”, you get the wrong answer $\dfrac{1}{3}$, because these three outcomes are not equally likely.
:::

## Pogoste napake

- **“It happens or it doesn't, so $50\,\%$.”** Two possibilities are $50\,\%$ each only if they are equally likely. On a wheel with $8$ sectors and $2$ winning ones, “I don't win” covers $6$ sectors. Count equally likely outcomes.
- **Outcomes that are not equally likely.** With two coins, “$0$ heads, $1$ head, $2$ heads” are not three equally likely outcomes, because one head comes up in two ways (HT and TH). List the outcomes so that you tell the coins apart.
- **Favourable against unfavourable.** With $15$ winning and $45$ blank coupons the probability is not $\dfrac{15}{45}$. The denominator holds **all** the outcomes: $\dfrac{15}{60} = \dfrac{1}{4}$. And if you get a probability greater than $1$, you have inverted the fraction.
- **“Now it's due.”** After six blank spins of the wheel the probability of winning is still $\dfrac{1}{4}$, because the wheel does not remember previous spins. (It is different with tickets that we do not put back into the drum: there the number of tickets changes.)
- **Relative frequency is not probability.** If $13$ sixes come up in $60$ rolls, the dice is not necessarily loaded. The relative frequency $\dfrac{13}{60}$ is measured and varies from trial to trial, while the probability $\dfrac{1}{6}$ is calculated.

## Povzetek

- An experiment is a random action that we can repeat. An outcome is one possible result. An event is a statement about the result; the favourable outcomes are those for which it happens.
- With equally likely outcomes: $P(A) = \dfrac{\text{favourable outcomes}}{\text{all outcomes}}$.
- $0 \le P(A) \le 1$: an impossible event has $0$, a certain one $1$.
- Complementary event: $P(\text{not } A) = 1 - P(A)$.
- “It happens or it doesn't” is not automatically $50\,\%$: we count equally likely outcomes.
- The relative frequency $f_r = \dfrac{f}{n}$ is measured; with many trials it is as a rule close to the probability.

## Drugače: Kot zgodba

On Saturday, in front of a shop, Luka spotted a wheel of fortune with $8$ equal sectors. Two were green with the word “PRIZE”, six were grey with the words “Better luck next time”.

“Either I win or I don't, that's fifty-fifty,” he said to himself and spun. Grey. He spun five more times, grey every time. “But now green has to come, it's due!”

The shop assistant smiled. “The wheel doesn't know what happened before. Every time, $2$ sectors out of $8$ win, and that is a quarter. Today people have spun it approximately $400$ times, and we have given out a prize about $100$ times. Not $200$ times, as it would be with fifty-fifty.”

Luka calculated: $\dfrac{100}{400} = \dfrac{1}{4}$. With many spins the fraction of wins is close to the probability $\dfrac{2}{8}$. But in his six spins anything could have happened.

## Drugače: Korak za korakom s številkami

A procedure for every problem:

1. What is the experiment? (e.g. rolling a dice)
2. List all the outcomes and count them. Are they equally likely?
3. Write down the event and find the favourable outcomes.
4. Calculate $P = \dfrac{\text{favourable}}{\text{all}}$ and simplify.
5. Check whether the result is between $0$ and $1$.

**Example.** The experiment is rolling a dice, the event is “a prime number comes up”. The number $1$ is not a prime number.

| Outcome | Prime number? |
|---|---|
| $1$ | no |
| $2$ | yes |
| $3$ | yes |
| $4$ | no |
| $5$ | yes |
| $6$ | no |

The favourable outcomes are $2$, $3$ and $5$, out of $6$ in all: $P = \dfrac{3}{6} = \dfrac{1}{2}$.

**And trials.** We roll a dice $60$ times and a six comes up $13$ times.

| Rolls | Sixes | Relative frequency | Probability |
|---|---|---|---|
| $60$ | $13$ | $\dfrac{13}{60} \approx 0.217$ | $\dfrac{1}{6} \approx 0.167$ |

With so few rolls the difference is usual. With $6\,000$ rolls the relative frequency would as a rule be much closer to $0.167$.

## Preveri se

? At a stall you spin a wheel of fortune with $8$ equal sectors, two of which win. Which of the following is an **event**?
- spinning the wheel
~ Spinning is the experiment: an action whose result we do not know in advance.
+ the pointer stops on a winning sector
- the number $\dfrac{1}{4}$
~ $\dfrac{1}{4}$ is the probability of the event, not the event itself.
- the number $8$
~ $8$ is the number of all the outcomes of the experiment.
> An event is a statement about the result of an experiment. $2$ outcomes out of $8$ are favourable for it, so its probability is $\dfrac{1}{4}$.

? Arrange the events from least to most likely. $A$: rolling a dice gives $6$. $B$: tossing a coin gives heads. $C$: from a drum with $20$ tickets, $3$ of which win, you draw a winning one.
- $A$, $B$, $C$
~ You arranged them by the number of favourable outcomes ($C$ has $3$). The fraction is what counts: $\dfrac{3}{20}$ is less than $\dfrac{1}{6}$.
+ $C$, $A$, $B$
- $B$, $A$, $C$
~ This is the order from most to least likely.
- They are all equally likely, because they are all random.
~ They are all random, but the fractions of favourable outcomes are different.
> $P(C) = \dfrac{3}{20} = 0.15$, $P(A) = \dfrac{1}{6} \approx 0.167$, $P(B) = \dfrac{1}{2} = 0.5$.

? In a drum there are $5$ winning and $15$ blank tickets. What happens to the probability of winning if the shopkeeper adds $5$ more blank ones?
- It stays the same, because there are still $5$ winning ones.
~ The number of favourable outcomes does not change, but the number of all outcomes in the denominator increases.
- It increases, because there are more tickets in the drum.
~ More tickets mean more chances of a blank ticket, not of a winning one.
+ It decreases from $\dfrac{1}{4}$ to $\dfrac{1}{5}$.
> Before $\dfrac{5}{20} = \dfrac{1}{4}$, after $\dfrac{5}{25} = \dfrac{1}{5}$. The number of favourable ones is the same but the total is larger, so the fraction is smaller.

? In a prize drum there are $60$ coupons, and $15$ of them give a discount. What is the probability that a customer does **not** get a discount?
- $\dfrac{1}{4}$
~ This is the probability that they *do* get a discount. The complementary event has probability $1 - \dfrac{1}{4}$.
- $\dfrac{1}{2}$
~ “I get it or I don't” are not equally likely possibilities: there are $45$ coupons without a discount and $15$ with one.
- $\dfrac{1}{3}$
~ This is $\dfrac{15}{45}$, winning against blank. The denominator must contain all the coupons.
+ $\dfrac{3}{4}$
> There are $60 - 15 = 45$ coupons without a discount, so $P = \dfrac{45}{60} = \dfrac{3}{4}$. We get the same with $1 - \dfrac{15}{60}$.

? You roll a fair dice $300$ times. How many sixes do you expect?
- exactly $50$, otherwise the dice is not fair
~ The relative frequency fluctuates. In $300$ rolls, $45$ or $56$ sixes are quite usual.
+ approximately $50$
- approximately $150$, because a six comes up or it doesn't
~ “Six” and “not six” are not equally likely: “not six” covers $5$ outcomes out of $6$.
- approximately $6$
~ $6$ is the number of outcomes in one roll, not the number of sixes in $300$ rolls.
> $P(6) = \dfrac{1}{6}$, so we expect approximately $\dfrac{1}{6} \cdot 300 = 50$ sixes. Probability does not predict the exact number.

:::simboli
P | probability of an event | P(A) = \frac{\text{favourable outcomes}}{\text{all outcomes}} | – | always between $0$ and $1$
A | event | | | complementary event “not $A$”: $1 - P(A)$
f_r | relative frequency | f_r = \frac{f}{n} | – | measured fraction
f | frequency (how many times the event happened) | | – |
n | number of trials | | – |
:::
