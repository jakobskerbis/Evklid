---
izvirnik: a6c3ed534c06
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Find a clock with hands in the kitchen, or use the wall clock in your classroom. If it has a setting wheel at the back, use it to turn the minute hand slowly through one full circle, from 3.00 to 4.00. Keep your eyes on the **hour** hand the whole time. If there is no wheel, watch the clock for ten minutes.

The hour hand does not jump from the three to the four only at 4.00. It has been creeping all the time, slowly and evenly. This small detail is the trap in many competition problems about clocks.

In the kitchen we count time in several ways: minutes of baking, the best-before date of the jam, the age of the grandmother who wrote down the recipe. Such problems are common in competitions because they look simple. But each one is solved with one key observation, which you will discover for yourself in the three parts below.

## Razlaga

### Ages: what does not change with time

Petra, the mum, is 32 years old and her daughter Lina is 8. Every year they bake a cake together for Lina's birthday. Let us write down how old they will be:

| In how many years | Mum | Lina | Difference |
|---|---|---|---|
| 0 | 32 | 8 | 24 |
| 4 | 36 | 12 | 24 |
| 16 | 48 | 24 | 24 |

Today Mum is 4 times as old as Lina, in 4 years she will be 3 times as old, and in 16 years only 2 times as old. So the **ratio** of the ages changes. But the **difference** stays $24$ years, because each year both of them become one year older.

This is the key to problems about ages: the difference between two people's ages is **constant**. When a problem asks “when will she be $k$ times as old”, imagine the daughter's age as 1 part. Mum then has $k$ parts, and the difference is $k - 1$ parts. The daughter is then $\dfrac{\text{difference}}{k - 1}$ years old.

The second rule is for groups. If all $m$ people have already been born, the **sum** of their ages increases by $m \cdot n$ years in $n$ years, because each person gains $n$ years.

:::premisli
Will Petra ever be exactly $1.5$ times as old as Lina? Predict whether Lina will then be younger or older than 30, and only then calculate.
---
Yes, and Lina will by then be older than 30. The difference of $24$ years is $1.5 - 1 = 0.5$ of Lina's age, so Lina is $24 : 0.5 = 48$ years old and Mum is $72$. Over time the ratio gets closer and closer to 1, but never reaches it.
:::

### The clock: two hands, two speeds

A clock face has $360^\circ$ and 12 numbers. So between neighbouring numbers there are $360^\circ : 12 = 30^\circ$. We measure the position of a hand from the twelve in the direction in which the hands turn.

The minute hand makes a full circle in 60 minutes, so $360^\circ : 60 = 6^\circ$ per minute.

For the hour hand, look at the measurements between 3.00 and 4.00, made with a set square protractor on the clock face:

| Time | Minute hand | Hour hand | Angle between them |
|---|---|---|---|
| 3.00 | $0^\circ$ | $90^\circ$ | $90^\circ$ |
| 3.15 | $90^\circ$ | $97.5^\circ$ | $7.5^\circ$ |
| 3.30 | $180^\circ$ | $105^\circ$ | $75^\circ$ |
| 3.45 | $270^\circ$ | $112.5^\circ$ | $157.5^\circ$ |

Do you notice the pattern? Every 15 minutes the hour hand moves by $7.5^\circ$. This is $0.5^\circ$ per minute, or $30^\circ$ per hour. So at 3.15 the hands are **not** on top of each other, although at first glance both point to the three.

The rule: when the clock shows $h$ hours and $m$ minutes,

- the hour hand is at $30^\circ \cdot h + 0.5^\circ \cdot m$,
- the minute hand is at $6^\circ \cdot m$.

The angle between the hands is the difference between these two positions. If it is greater than $180^\circ$, take $360^\circ$ minus the difference, because problems almost always ask for the smaller angle. Since $6^\circ - 0.5^\circ = 5.5^\circ$, we can write the difference briefly as $|30 \cdot h - 5.5 \cdot m|$ degrees.

In the simulation below, “Angle between the hands of a clock”, set 3.00 and slowly add minutes up to 3.20. Watch how the angle first gets smaller, drops to zero somewhere between 3.15 and 3.20 and then grows again. Remember when: in Example 4 you will calculate this moment.

:::premisli
The minute hand is faster than the hour hand by $6^\circ - 0.5^\circ = 5.5^\circ$ per minute. Why do the hands overlap only 11 times in 12 hours and not 12 times?
---
For the minute hand to catch the hour hand once more, it must gain a full circle, $360^\circ$. This takes $360 : 5.5 = \dfrac{720}{11} \approx 65.5$ minutes, so more than one hour. In 12 hours ($720$ minutes) it manages this only $11$ times. Between 11.00 and 1.00 the hands overlap only once, at 12.00.
:::

### The calendar: calculating with sevens

On a kitchen calendar each week is one row with seven boxes. If the 3rd of the month is a Monday, then the 10th, 17th, 24th and 31st are also Mondays. These dates differ by $7$ or by a multiple of $7$.

So for the day of the week only the **remainder** when the number of days is divided by $7$ matters. Calculating only with remainders on division by $7$ is called **calculating modulo 7**.

- In $n$ days' time: find the remainder of $n$ when divided by $7$ and move forward by that many days. For “$n$ days ago” move back by that many days.
- An ordinary year has $365 = 52 \cdot 7 + 1$ days. The next year the same date moves by **1** day of the week.
- A leap year has $366 = 52 \cdot 7 + 2$ days. The shift is **2** days if 29 February lies between the two dates.
- A year is a leap year if it is divisible by $4$. The exception is century years: 1900 was not a leap year, but 2000 was, because it is divisible by $400$.

In the simulation below, “Days of the week (arithmetic modulo 7)”, keep adding days. Notice that $7$, $14$ or $70$ days leave the day of the week the same.

## Rešeni primeri

### Example 1 (easier): grandmother and granddaughter

Grandmother Marija is 67 years old and her granddaughter Ana is 11. Together they bake biscuits using Grandmother's recipe. In how many years will Grandmother be exactly 5 times as old as Ana?

**Podatki:** Grandmother is $67$ years old, Ana is $11$; Grandmother is to be $5$ times as old
**Iščemo:** the number of years $x$ until then

:::formula
The difference between the ages is constant. When the older person is $k$ times as old, the younger one is $\dfrac{\text{difference}}{k - 1}$ years old.
:::

**Rešitev:**

1. Difference: $67 - 11 = 56$ years. This stays the same for ever.
2. When Grandmother is 5 times as old, the difference equals $5 - 1 = 4$ times Ana's age. Ana is then $56 : 4 = 14$ years old.
3. Until then $14 - 11 = 3$ years pass.
4. Check: Grandmother will be $67 + 3 = 70$ years old and indeed $5 \cdot 14 = 70$.
5. Answer: Grandmother will be 5 times as old as Ana in 3 years.

### Example 2: when the water boils

When the water for the pasta boils, the kitchen clock shows 2.48. What is the smaller angle between the hands?

**Podatki:** the clock shows $h = 2$ and $m = 48$; the hour hand moves by $30^\circ$ per hour and $0.5^\circ$ per minute; the minute hand by $6^\circ$ per minute
**Iščemo:** the smaller angle between the hands

:::formula
hour hand: $30^\circ \cdot h + 0.5^\circ \cdot m$

minute hand: $6^\circ \cdot m$

the smaller angle is at most $180^\circ$
:::

**Rešitev:**

1. Hour hand: $30^\circ \cdot 2 + 0.5^\circ \cdot 48 = 84^\circ$. It is almost at the three, because it is almost three o'clock.
2. Minute hand: $6^\circ \cdot 48 = 288^\circ$.
3. Difference: $288^\circ - 84^\circ = 204^\circ$. This is more than $180^\circ$, so we have found the larger angle.
4. Smaller angle: $360^\circ - 204^\circ = 156^\circ$.
5. Answer: the hands form an angle of $156^\circ$.

### Example 3 (harder): the best-before date of the jam

Aunt Vera made jam on Saturday, 14 August. She wrote on the jar: “Best within 100 days.” On which day of the week and on which date do these 100 days run out?

**Podatki:** the start is Saturday, 14 August; the time is $100$ days; August has $31$ days, September $30$, October $31$
**Iščemo:** the day of the week and the date

:::formula
day of the week: the remainder of $100$ when divided by $7$

date: subtract the days month by month
:::

**Rešitev:**

1. $100 = 14 \cdot 7 + 2$. The remainder is $2$, because 14 whole weeks do not change the day of the week.
2. Saturday and 2 more days: Sunday, Monday. So Monday.
3. Date: there are $31 - 14 = 17$ days left to the end of August. $100 - 17 = 83$ days remain.
4. September uses up 30 days: $83 - 30 = 53$. October uses up 31 days: $53 - 31 = 22$. The remaining 22 days fall in November.
5. Answer: the time runs out on Monday, 22 November.

### Example 4: your turn – biscuits in the oven

Mum puts the biscuits in the oven at 3.00. She takes them out when the hands of the kitchen clock overlap for the first time. How many minutes after 3.00 is this?

**Podatki:** start at 3.00; the hour hand is then at $90^\circ$, the minute hand at $0^\circ$; the minute hand moves by $6^\circ$ per minute, the hour hand by $0.5^\circ$ per minute
**Iščemo:** the time $m$ in minutes until the first overlap

:::formula
The minute hand gains on the hour hand by $6^\circ - 0.5^\circ = 5.5^\circ$ per minute.

The hands overlap when $5.5 \cdot m = 90$.
:::

**Rešitev:**

1. At 3.00 the minute hand is $90^\circ$ behind the hour hand.
2. Every minute the gap shrinks by $5.5^\circ$, so we are looking for $m$ such that $5.5 \cdot m = 90$.
3. Solve the equation yourself and write the result in minutes and seconds.

:::premisli
What is $m$?
---
$m = 90 : 5.5 = \dfrac{180}{11} = 16\tfrac{4}{11}$ minutes, which is about 16 minutes and 22 seconds. The biscuits come out a little after 3.16. Not at 3.15: then the hour hand is still $7.5^\circ$ ahead of the minute hand.
:::

## Pogoste napake

- **“The ratio of the ages stays the same.”** If Mum is 4 times as old today, in 10 years she will no longer be 4 times as old. Each year you add 1 to both ages, you do not multiply them. The difference is constant, so calculate with it.
- **The hour hand “stands still” on the full hour.** At 3.15 someone says that the angle is $0^\circ$, because both hands point to the three. But in 15 minutes the hour hand has moved by $7.5^\circ$. Add $0.5^\circ$ to it for every minute.
- **The larger angle instead of the smaller one.** The difference between the positions can be more than $180^\circ$; at 2.48 it is $204^\circ$. A problem almost always means the smaller angle, so subtract the difference from $360^\circ$.
- **A shift in the wrong direction or the wrong leap year.** For the question “which day *was* it” you move back, not forward. The 2-day shift applies only if 29 February lies in between.
- **A sum of ages with someone who has not been born yet.** If the sum of the ages of four people increases by less than $4 \cdot 5 = 20$ in 5 years, one of them had not yet been born at the start. You may count only the years that someone has actually lived.

## Povzetek

- The difference between two people's ages is constant, the ratio approaches 1 over time. When one is $k$ times as old, the younger one is $\dfrac{\text{difference}}{k-1}$ years old.
- In $n$ years the sum of the ages of $m$ people increases by $m \cdot n$, if they have all already been born.
- Minute hand: $6^\circ$ per minute. Hour hand: $30^\circ$ per hour and $0.5^\circ$ per minute.
- The angle at $h$ hours and $m$ minutes: $|30 \cdot h - 5.5 \cdot m|$ degrees; if it is more than $180^\circ$, take $360^\circ$ minus this.
- The hands overlap every $\dfrac{720}{11}$ minutes, 11 times in 12 hours.
- The day of the week in $n$ days' time is determined by the remainder of $n$ when divided by $7$. An ordinary year moves a date by 1 day, a leap year by 2.

## Drugače: Korak za korakom s številkami

**The angle between the hands at 8.20.**

1. Hour hand, whole hours: $30^\circ \cdot 8 = 240^\circ$.
2. Hour hand, extra for the minutes: $0.5^\circ \cdot 20 = 10^\circ$. Together $240^\circ + 10^\circ = 250^\circ$.
3. Minute hand: $6^\circ \cdot 20 = 120^\circ$.
4. Difference: $250^\circ - 120^\circ = 130^\circ$.
5. Is it more than $180^\circ$? No, so the angle is $130^\circ$.

**A father is 41 years old and his son is 9. When will the father be 3 times as old?**

1. Difference: $41 - 9 = 32$.
2. The difference is $3 - 1 = 2$ times the son's age.
3. The son will then be $32 : 2 = 16$ years old.
4. This will be in $16 - 9 = 7$ years. Check: the father will be $41 + 7 = 48$ years old, and $3 \cdot 16 = 48$.

**Today is Wednesday. Which day will it be in 45 days?**

1. $45 = 6 \cdot 7 + 3$.
2. Wednesday and 3 more days: Thursday, Friday, Saturday.

## Drugače: Kot zgodba

Two snails are crawling round the kitchen clock. The minute snail is fast: it crawls $6^\circ$ in one minute. The hour snail is sleepy: it manages only $0.5^\circ$ in a minute, and in a whole hour just one compartment between two numbers.

At 3.00 the sleepy snail is resting on the three and the fast one on the twelve, $90^\circ$ behind it. The fast one starts chasing and gains $5.5^\circ$ on it every minute. After a quarter of an hour it reaches the three and is delighted, but meanwhile the sleepy one has crawled $7.5^\circ$ further on. It catches it only a little after 3.16.

At the table under the clock a grandmother and her granddaughter are discussing a cake. Every year each gets one more candle on her cake. So Grandmother always has 56 candles more than her granddaughter. When the granddaughter blew out just one candle, Grandmother had $57$ candles, so she was 57 times as old. When the granddaughter blows out 14 candles, Grandmother will have 70, and she will be only 5 times as old. The difference stays, the ratio melts away.

On the wall hangs a calendar with seven columns. After seven steps to the right you are back in the same column, so the calendar cares only about the remainder on division by 7.

## Preveri se

? Which pair “time → smaller angle between the hands” is correct?
- 6.15 → $90^\circ$
~ In 15 minutes the hour hand has moved by $7.5^\circ$ from the six. The correct angle is $97.5^\circ$.
+ 9.00 → $90^\circ$
- 12.30 → $180^\circ$
~ At 12.30 the hour hand is no longer on the twelve but $15^\circ$ further on. The angle is $165^\circ$.
- 3.15 → $0^\circ$
~ Both hands point to the three only at first glance. The hour hand is $7.5^\circ$ past the three, so the angle is $7.5^\circ$.
> At 9.00 the hour hand is at $270^\circ$ and the minute hand at $0^\circ$. The difference $270^\circ$ is more than $180^\circ$, so the smaller angle is $360^\circ - 270^\circ = 90^\circ$.

? A kitchen clock shows 1.05. Roughly how big is the smaller angle between the hands?
- Exactly $0^\circ$, the hands overlap.
~ The minute hand is exactly on the one, but in 5 minutes the hour hand has moved $2.5^\circ$ further on.
+ Only a few degrees.
- About $30^\circ$.
~ $30^\circ$ is the gap between two numbers. Here both hands are near the one.
> The minute hand is at $30^\circ$, the hour hand at $30^\circ + 2.5^\circ = 32.5^\circ$. The angle is only $2.5^\circ$.

? Why does the difference between the ages of a mother and her daughter never change?
- Because the ratio of their ages does not change.
~ The ratio does change: a mum who is 4 times as old today will be only twice as old years from now.
+ Because each year both become exactly one year older.
- Because the mother is always older than the daughter.
~ That is true, but it only says that the difference is positive, not that it is always the same.
> Each year you add $1$ to both, so the difference is preserved. The ratio, however, decreases towards $1$.

? New Year's Day, 1 January 2027, is a Friday. On which day of the week was 1 January 2026?
- Saturday
~ You moved forward instead of back. We are looking for the day one year earlier.
+ Thursday
- Wednesday
~ A shift of 2 days applies only if 29 February lies in between. 2026 is not a leap year, because 2026 is not divisible by 4.
> The year 2026 has $365 = 52 \cdot 7 + 1$ days, so the shift is only 1 day. Going back: the day before Friday is Thursday.

? Today the sum of the ages of a mother, a father and their two children is 80 years, and the older child is more than 5 years old. 5 years ago the sum of the ages of all those who were alive then was 63 years. How old is the younger child?
- 3 years
~ You assumed that all four were alive 5 years ago: $80 - 20 = 60$, and read the difference $63 - 60$ as an age. But 5 years ago only three of them were alive.
+ 2 years
- The data are contradictory, because the sum 5 years ago should have been 60.
~ $60$ would be true if all four had been born 5 years ago. The younger child had not yet been born then.
> If all four had been alive 5 years ago, the sum would have been $80 - 20 = 60$, not $63$. So only three were alive then (the older child had already been born); today they are $63 + 15 = 78$ years old altogether. The younger child is $80 - 78 = 2$ years old, which is less than 5 and fits.

:::simboli
k | how many times as old the older person is | | | the difference in age is k − 1 parts
h | number of hours shown by the clock | | | from 0 to 12
m | number of minutes shown by the clock | | | elsewhere: number of people
:::
