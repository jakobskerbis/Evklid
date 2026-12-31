---
izvirnik: b532c270f8d7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take your phone, start the stopwatch and choose a path in the kitchen from the door to the window, say $5\,\mathrm{m}$. Walk to the window slowly, as if you were carrying a full pot of soup. Come back fast, with empty hands. Write down both times.

A classmate measured: there $10\,\mathrm{s}$, back $2.5\,\mathrm{s}$. Her speeds were $0.5\,\mathrm{m/s}$ and $2\,\mathrm{m/s}$. What was the average speed for the way there and back? Almost everyone says $1.25\,\mathrm{m/s}$, since that is the middle of the two speeds. The correct answer is $0.8\,\mathrm{m/s}$.

In competitions almost every motion problem is a compound one: the motion has several sections, there is a stop in between, two objects move at the same time, they meet or one catches up with the other. You solve all such problems with two ideas. The first: divide the total distance by the total time. The second: watch how fast the gap between the objects changes.

## Razlaga

**1. Three experiments in the kitchen.** We repeat the experiment in two more ways. In the first one you walk slowly ($0.5\,\mathrm{m/s}$) for $4\,\mathrm{s}$ and then fast ($2\,\mathrm{m/s}$) for $4\,\mathrm{s}$; altogether you cover $2\,\mathrm{m} + 8\,\mathrm{m} = 10\,\mathrm{m}$, the same as there and back. In the second one (stop) you stop at the window for $5\,\mathrm{s}$ to stir the soup, and the rest is as in the introduction.

| experiment | $s$ [m] | $t$ [s] | $s/t$ [m/s] |
|---|---|---|---|
| equal times | $10$ | $8$ | $1.25$ |
| equal distances | $10$ | $12.5$ | $0.8$ |
| stop | $10$ | $17.5$ | $0.57$ |

Compare the rows. When the two parts last equally long, you really do get the middle of the speeds. When the distances are equal, the result is smaller: the slow part lasts four times as long as the fast one, so it dominates the total time.

A stop does not make the distance longer, but it does make the time longer. That is why it lowers the average speed further.

**2. The rule.** The **average speed** $\bar v$ is the total distance divided by the total time, including stops:

$$\bar v = \frac{s}{t}$$

With several sections, add up the distances, and separately the times:

$$\bar v = \frac{s_1 + s_2 + \dots}{t_1 + t_2 + \dots}$$

You get the time of each section from its distance and speed, for example $t_1 = \dfrac{s_1}{v_1}$. For different speeds, the middle of the speeds $\dfrac{v_1 + v_2}{2}$ is correct only when the two sections lasted equally long.

:::premisli
The table shows only one example. You walk to the window and back at any two different speeds $v_1$ and $v_2$. Is the average speed always smaller than $\dfrac{v_1 + v_2}{2}$, or can it also be larger? Why?
---
Always smaller. You walk for longer at the slower speed, so this speed dominates the total time. They would be equal only for $v_1 = v_2$.
:::

When the distances are equal ($s$ there and $s$ back), substitute $t_1 = \dfrac{s}{v_1}$ and $t_2 = \dfrac{s}{v_2}$ into $\bar v = \dfrac{2s}{t_1 + t_2}$. The distance $s$ cancels and an expression without the distance is left, useful for “there and back” questions:

$$\bar v = \frac{2 v_1 v_2}{v_1 + v_2}$$

For the kitchen experiment: $\dfrac{2 \cdot 0.5 \cdot 2}{0.5 + 2} = 0.8$, the same as in the table.

**3. Two objects at once.** On a kitchen counter there are two ants, $200\,\mathrm{cm}$ apart. One crawls at a speed of $3\,\mathrm{cm/s}$, the other at $2\,\mathrm{cm/s}$. Let's watch the **gap** (the distance between them) in two cases: when they crawl towards each other (towards) and when the faster one chases the slower one (chase).

| time [s] | towards [cm] | chase [cm] |
|---|---|---|
| $0$ | $200$ | $200$ |
| $10$ | $150$ | $190$ |
| $20$ | $100$ | $180$ |
| $40$ | $0$ | $160$ |

In the “towards” column the gap gets smaller by $5\,\mathrm{cm}$ every second, which is $3 + 2$. Each ant crawls its own part, and the two parts add up. In the “chase” column it gets smaller by only $1\,\mathrm{cm}$, which is $3 - 2$: in one second the faster ant gets $3\,\mathrm{cm}$ closer, but the slower one moves $2\,\mathrm{cm}$ away from it.

**Meeting.** The objects move towards each other, and the initial gap is $d$. The gap closes at the speed $v_1 + v_2$, so they meet after the time

$$t = \frac{d}{v_1 + v_2}$$

**Catching up.** The objects move in the same direction, and the faster one ($v_1$) is behind. The gap closes at the difference of the speeds, so it catches up after the time

$$t = \frac{d}{v_1 - v_2}$$

For $v_1 \le v_2$ it never catches up. We call the one who is chasing the **pursuer** and the one being chased the **runaway**. If the pursuer sets off from the same place $t_0$ later, the runaway has a **head start** $d = v_2 \cdot t_0$ at that moment. Only from this moment on do you calculate with the difference of the speeds.

:::premisli
The faster ant is chasing the slower one, and the gap is $200\,\mathrm{cm}$. What if each of them were $1\,\mathrm{cm/s}$ faster from the beginning? Predict: does it catch up earlier, later or at the same time?
---
At the same time, after $200\,\mathrm{s}$. The gap closes at the difference of the speeds, $4 - 3 = 1\,\mathrm{cm/s}$, and this is the same as before.
:::

In the simulation “Meeting and catching up” below, choose “Catching up” and set $v_1 = 60\,\mathrm{km/h}$, $v_2 = 40\,\mathrm{km/h}$ and the distance $40\,\mathrm{km}$. Car A catches up with car B after $2\,\mathrm{h}$. Then increase both speeds by $20\,\mathrm{km/h}$. Notice that the time does not change.

## Rešeni primeri

### Example 1 (easier): to get flour and back

There is no flour left for the pancakes. Maja walks to the shop, which is $720\,\mathrm{m}$ from home, at a speed of $1.2\,\mathrm{m/s}$. She stays in the shop for $5\,\mathrm{min}$. On the way back she carries a heavy bag and walks at a speed of $0.8\,\mathrm{m/s}$. What is her average speed for the whole trip?

**Podatki:** $s_1 = s_2 = 720\,\mathrm{m}$, $v_1 = 1.2\,\mathrm{m/s}$, $v_2 = 0.8\,\mathrm{m/s}$, stop $t_3 = 5\,\mathrm{min}$
**Iščemo:** the average speed $\bar v$

:::formula
$\bar v = \dfrac{s_1 + s_2}{t_1 + t_2 + t_3}$, where $t_1 = \dfrac{s_1}{v_1}$ and $t_2 = \dfrac{s_2}{v_2}$
:::

**Rešitev:**

1. We convert the stop to seconds: $t_3 = 5 \cdot 60\,\mathrm{s} = 300\,\mathrm{s}$.
2. Time for the way there: $t_1 = \dfrac{720\,\mathrm{m}}{1.2\,\mathrm{m/s}} = 600\,\mathrm{s}$.
3. Time for the way back: $t_2 = \dfrac{720\,\mathrm{m}}{0.8\,\mathrm{m/s}} = 900\,\mathrm{s}$. She walks back more slowly, so it takes longer.
4. The total time including the stop, because it is part of the trip: $t = 600\,\mathrm{s} + 900\,\mathrm{s} + 300\,\mathrm{s} = 1800\,\mathrm{s}$.
5. Total distance: $s = 2 \cdot 720\,\mathrm{m} = 1440\,\mathrm{m}$.
6. $\bar v = \dfrac{1440\,\mathrm{m}}{1800\,\mathrm{s}} = 0.8\,\mathrm{m/s}$.
7. Answer: Maja's average speed is $0.8\,\mathrm{m/s}$. Without the stop it would be $0.96\,\mathrm{m/s}$, and the middle of the speeds is $1\,\mathrm{m/s}$; neither of these two values is the answer.

### Example 2: Mum comes to meet him

Jaka has bought flour and is walking home. He has $900\,\mathrm{m}$ to go and walks at a speed of $1.2\,\mathrm{m/s}$. At the same moment his mum sets off along the same path to meet him at a speed of $1.8\,\mathrm{m/s}$. When and how far from home do they meet?

**Podatki:** initial gap $d = 900\,\mathrm{m}$, Mum $v_1 = 1.8\,\mathrm{m/s}$, Jaka $v_2 = 1.2\,\mathrm{m/s}$, they set off at the same time
**Iščemo:** the time until they meet $t$ and Mum's distance $s_1$ from home

:::formula
$t = \dfrac{d}{v_1 + v_2}$, then $s_1 = v_1 \cdot t$
:::

**Rešitev:**

1. They move towards each other, so the gap closes at the speed $v_1 + v_2 = 3\,\mathrm{m/s}$.
2. $t = \dfrac{900\,\mathrm{m}}{3\,\mathrm{m/s}} = 300\,\mathrm{s}$, which is $5\,\mathrm{min}$.
3. In this time Mum walks $s_1 = 1.8\,\mathrm{m/s} \cdot 300\,\mathrm{s} = 540\,\mathrm{m}$.
4. We check with Jaka's distance: $s_2 = 1.2\,\mathrm{m/s} \cdot 300\,\mathrm{s} = 360\,\mathrm{m}$, altogether $540\,\mathrm{m} + 360\,\mathrm{m} = 900\,\mathrm{m}$.
5. Answer: they meet after $5\,\mathrm{min}$, $540\,\mathrm{m}$ from home.

On the graph of the distance from home against time, the meeting is the point where the two lines intersect:

:::risba graf
opis: Graph of the distance from home s in metres against the time t in seconds. Mum's line goes up from the origin, Jaka's starts at 900 m and falls. The lines intersect at 300 s and 540 m, which is the meeting.
x: 0 .. 400 | 100 | t [s]
y: 0 .. 900 | 300 | s [m]
f: 9*x/5 | modra | 0 .. 400
f: 900 - 6*x/5 | oranžna | 0 .. 400
točka: 300; 540 | meeting | levo
napis: 100; 180 | Mum | pod
napis: 100; 780 | Jaka | nad
:::

### Example 3 (harder): the forgotten wallet

Tim is walking to the shop for eggs at a speed of $1.5\,\mathrm{m/s}$. After $4\,\mathrm{min}$ his mum notices that he has forgotten his wallet and cycles after him along the same path at a speed of $6\,\mathrm{m/s}$. The shop is $800\,\mathrm{m}$ from home. Does she catch up with him before the shop? How long does she ride?

**Podatki:** Tim $v_2 = 1.5\,\mathrm{m/s}$, Mum $v_1 = 6\,\mathrm{m/s}$, delay $t_0 = 4\,\mathrm{min}$, to the shop $800\,\mathrm{m}$
**Iščemo:** Mum's riding time $t$ and the place where she catches up

:::formula
head start $d = v_2 \cdot t_0$, then $t = \dfrac{d}{v_1 - v_2}$
:::

**Rešitev:**

1. The delay in seconds: $t_0 = 4 \cdot 60\,\mathrm{s} = 240\,\mathrm{s}$.
2. Tim's head start when Mum sets off: $d = 1.5\,\mathrm{m/s} \cdot 240\,\mathrm{s} = 360\,\mathrm{m}$.
3. They move in the same direction, so the gap closes at the difference of the speeds: $v_1 - v_2 = 4.5\,\mathrm{m/s}$.
4. $t = \dfrac{360\,\mathrm{m}}{4.5\,\mathrm{m/s}} = 80\,\mathrm{s}$.
5. The place: Mum rides $6\,\mathrm{m/s} \cdot 80\,\mathrm{s} = 480\,\mathrm{m}$, which is less than $800\,\mathrm{m}$.
6. We check with Tim: $360\,\mathrm{m} + 1.5\,\mathrm{m/s} \cdot 80\,\mathrm{s} = 480\,\mathrm{m}$. It matches.
7. Answer: Mum catches up with Tim after $80\,\mathrm{s}$ of riding, $480\,\mathrm{m}$ from home, so before he reaches the shop.

### Example 4: now you

Luka cycles to his grandma's to get jam at a speed of $6\,\mathrm{m/s}$ and returns along the same path. How fast must he ride back for the average speed for the way there and back to be $4\,\mathrm{m/s}$?

**Podatki:** $v_1 = 6\,\mathrm{m/s}$, $\bar v = 4\,\mathrm{m/s}$, the way there is as long as the way back ($s_1 = s_2$), the length is not given
**Iščemo:** the speed on the way back $v_2$

:::formula
$\bar v = \dfrac{s_1 + s_2}{t_1 + t_2}$ or, for equal distances, $\bar v = \dfrac{2 v_1 v_2}{v_1 + v_2}$
:::

**Rešitev:**

1. The length of the path is not given, but the result does not depend on it. So we choose it ourselves so that the numbers are nice: $s_1 = s_2 = 1200\,\mathrm{m}$.
2. Time for the way there: $t_1 = \dfrac{1200\,\mathrm{m}}{6\,\mathrm{m/s}} = 200\,\mathrm{s}$.
3. For the average $4\,\mathrm{m/s}$ the whole trip must take $t = \dfrac{2400\,\mathrm{m}}{4\,\mathrm{m/s}} = 600\,\mathrm{s}$.
4. Calculate yourself how much time is left for the way back and what the speed $v_2$ is.

:::premisli
What are $t_2$ and $v_2$?
---
$t_2 = 600\,\mathrm{s} - 200\,\mathrm{s} = 400\,\mathrm{s}$ and $v_2 = \dfrac{1200\,\mathrm{m}}{400\,\mathrm{s}} = 3\,\mathrm{m/s}$. Check with the formula: $\dfrac{2 \cdot 6 \cdot 3}{6 + 3} = 4$. The middle of the speeds would wrongly give $2\,\mathrm{m/s}$.
:::

## Pogoste napake

- **The middle of the speeds instead of distance / time.** “There $4\,\mathrm{km/h}$, back $6\,\mathrm{km/h}$, so on average $5\,\mathrm{km/h}$.” This would be true only for equal times. For equal distances the slow part lasts longer; the correct value is $4.8\,\mathrm{km/h}$. Always calculate the total distance and the total time.
- **A forgotten stop.** Because you do not move during a stop, it seems not to count. It does count: time passes, distance does not. Add the stop to the total time.
- **The wrong sign with the speeds.** When objects meet, some people subtract the speeds; when one catches up, they add them. Ask yourself whether the gap is closing from both sides (sum) or one is running away from the other (difference).
- **A forgotten head start.** When there is a delay, some people simply divide the distance to the destination by the difference of the speeds, or measure the time from the wrong moment. First calculate where the runaway is when the pursuer sets off: $d = v_2 \cdot t_0$.
- **Mixing units.** Minutes with m/s, or km/h with metres. Before calculating, convert everything to matching units, for example m, s and m/s.

## Povzetek

- The average speed is the total distance divided by the total time: $\bar v = \dfrac{s}{t}$; stops count towards the time.
- The middle of the speeds is valid only when the sections last equally long; for equal distances $\bar v = \dfrac{2 v_1 v_2}{v_1 + v_2}$, and this is smaller than the middle.
- Meeting: the gap $d$ closes at $v_1 + v_2$, so $t = \dfrac{d}{v_1 + v_2}$.
- Catching up: the gap closes at $v_1 - v_2$, so $t = \dfrac{d}{v_1 - v_2}$; with a delay the head start is $d = v_2 \cdot t_0$.
- On the graph $s(t)$, meeting or catching up is the point where the lines intersect.
- If the length of the path is not given, choose it yourself.

## Drugače: Korak za korakom s številkami

Let's take Example 3 and look at how far from home Mum and Tim are (in metres) every $20\,\mathrm{s}$ from the moment Mum sets off. Tim has a head start of $360\,\mathrm{m}$ and walks $30\,\mathrm{m}$ in $20\,\mathrm{s}$, while Mum rides $120\,\mathrm{m}$.

| $t$ [s] | Tim | Mum | gap |
|---|---|---|---|
| $0$ | $360$ | $0$ | $360$ |
| $20$ | $390$ | $120$ | $270$ |
| $40$ | $420$ | $240$ | $180$ |
| $60$ | $450$ | $360$ | $90$ |
| $80$ | $480$ | $480$ | $0$ |

Every $20\,\mathrm{s}$ the gap gets smaller by the same $90\,\mathrm{m}$, which is $4.5\,\mathrm{m}$ per second. When it drops to zero, Mum has caught up with Tim. The formula $t = \dfrac{d}{v_1 - v_2}$ just skips all the rows at once.

## Drugače: Kot zgodba

Aunt Meta drove to the market to get vegetables for soup. It is $15\,\mathrm{km}$ to the market, but the traffic was heavy and she drove at only $30\,\mathrm{km/h}$. “Never mind,” she said, “on the way back I will drive so fast that the average for the whole trip will be $60\,\mathrm{km/h}$.”

Her nephew picked up a pencil. The way there took her $\dfrac{15}{30} = 0.5$ of an hour. For the whole trip, $30\,\mathrm{km}$, at an average of $60\,\mathrm{km/h}$, she would be allowed to take $0.5$ of an hour as well. She had already used up that time on the way there. Nothing is left for the return, so she would have to get back in an instant.

The aunt shook her head and drove home within the rules. The moral of the story: a fast finish does not make up for a slow start, because the average speed counts time, not speeds.

## Preveri se

? Two waiters walk towards each other along a long restaurant corridor at speeds of $1.5\,\mathrm{m/s}$ and $1\,\mathrm{m/s}$. Why does the distance between them get smaller by $2.5\,\mathrm{m}$ every second?
+ Because in one second each of them walks his own part of the distance, and the two parts add up.
- The distance gets smaller by only $0.5\,\mathrm{m}$, because it is the difference of the speeds that counts.
~ The difference applies when they move in the same direction and one is chasing the other. When they move towards each other, the distance closes from both sides.
- Because when two objects move, their speeds are always added.
~ Not always: if they go in the same direction, the gap changes at the difference of the speeds.
> The speed of approach is $1.5 + 1 = 2.5\,\mathrm{m/s}$, because the gap closes from both ends at once.

? Ana is taking soup to her grandma. A little later her brother goes after her, because Ana has forgotten the spoons. Read from the graph how long Ana had already been walking when her brother caught up with her.
:::risba graf
opis: Graph of the distance from home s in metres against the time t in minutes. Ana's line goes from 0 m at 0 min to 720 m at 12 min. Her brother's line goes from 0 m at 4 min to 800 m at 12 min. The point of intersection is marked P.
x: 0 .. 12 | 2 | t [min]
y: 0 .. 800 | 200 | s [m]
f: 60*x | modra | 0 .. 12
f: 100*(x - 4) | oranžna | 4 .. 12
točka: 10; 600 | P | levo
napis: 2; 120 | Ana | nad
napis: 6; 200 | brother | desno
:::
- $4\,\mathrm{min}$
~ At $4\,\mathrm{min}$ her brother was only just setting off from home. He catches up where the lines intersect.
- $6\,\mathrm{min}$
~ That is how long her brother walked (from $4$ to $10\,\mathrm{min}$). The question asks about Ana's time.
+ $10\,\mathrm{min}$
- $12\,\mathrm{min}$
~ At $12\,\mathrm{min}$ the graph simply ends; the lines intersect earlier.
> The point P lies at $t = 10\,\mathrm{min}$ and $s = 600\,\mathrm{m}$. Check: in $10\,\mathrm{min}$ Ana walks $60 \cdot 10 = 600\,\mathrm{m}$, in $6\,\mathrm{min}$ her brother walks $100 \cdot 6 = 600\,\mathrm{m}$.

? Estimate how many seconds you need to bring 6 plates from the kitchen to the table, one at a time. It is $8\,\mathrm{m}$ to the table, you walk at about $1\,\mathrm{m/s}$, and for each plate you lose about $4\,\mathrm{s}$ altogether for picking it up and putting it down.
= 120 s | 15
~ 48 | You are counting only the way to the table. You have to go back for each next plate, so the distance per plate is $16\,\mathrm{m}$.
~ 96 | You forgot the stops. While you are picking up and putting down, time passes even though you are standing still.
> Distance: $6 \cdot 2 \cdot 8\,\mathrm{m} = 96\,\mathrm{m}$, which at $1\,\mathrm{m/s}$ takes $96\,\mathrm{s}$. Stops: $6 \cdot 4\,\mathrm{s} = 24\,\mathrm{s}$. Altogether about $120\,\mathrm{s}$, so two minutes. If you do not count the last return to the kitchen, you get $112\,\mathrm{s}$, which is just as good for an estimate.

? A pizza delivery rider cycles uphill to a customer at a speed of $12\,\mathrm{km/h}$, and downhill back along the same path at a speed of $36\,\mathrm{km/h}$. What is his average speed for the way there and back in km/h?
= 18 km/h | 0.1
~ 24 | That is the middle of the speeds. It would be valid only if the two parts lasted equally long, but he rides uphill three times as long as downhill.
> The distances are equal, so $\bar v = \dfrac{2 \cdot 12 \cdot 36}{12 + 36} = 18\,\mathrm{km/h}$. Without the formula: choose $12\,\mathrm{km}$ in each direction. He rides $60\,\mathrm{min}$ there and $20\,\mathrm{min}$ back, so $24\,\mathrm{km}$ in $80\,\mathrm{min}$.

? A mother and her son are $480\,\mathrm{m}$ apart and set off towards each other at the same time. The mother walks at a speed of $1.5\,\mathrm{m/s}$. They meet after $2\,\mathrm{min}$. What is the son's speed in m/s?
= 2.5 m/s | 0.05
~ 4 | That is the speed at which the gap closes, $v_1 + v_2$. You still have to subtract the mother's $1.5\,\mathrm{m/s}$.
~ 5.5 | You added the mother's speed. The gap closes at the sum of the speeds, so the son's speed is $4 - 1.5$.
~ 238.5 | You put in the time $2\,\mathrm{min}$ as $2$ instead of $120\,\mathrm{s}$.
> $v_1 + v_2 = \dfrac{480\,\mathrm{m}}{120\,\mathrm{s}} = 4\,\mathrm{m/s}$, so the son's speed is $4 - 1.5 = 2.5\,\mathrm{m/s}$.

? A kitchen clock shows exactly 12:00 and the two hands overlap. The minute hand turns by $6^\circ$ per minute, the hour hand by $0.5^\circ$ per minute. After how many minutes do the hands overlap again? Round to a tenth of a minute.
= 65.5 min | 0.2
~ 60 | After one hour the minute hand is at 12 again, but the hour hand has meanwhile moved to 1. The minute hand still has to catch up with it.
~ 5.5 | That is the time after 1 o'clock. The question asks how many minutes pass from 12:00.
> This is catching up: the minute hand has to “lap” the hour hand, that is, gain a full turn of $360^\circ$ on it. The gap closes at $6 - 0.5 = 5.5^\circ$ per minute, so $t = \dfrac{360}{5.5} \approx 65.5\,\mathrm{min}$, a little after 13:05.

:::simboli
\bar v | average speed | \bar v = \frac{s}{t} | m/s | stops count towards the time
s | total distance | | m
t | total time; for meeting and catching up, the time until they meet | | s
s_1, s_2 | distances of the first and the second section | | m
t_1, t_2 | times of the first and the second section | t_1 = \frac{s_1}{v_1} | s
t_3 | time of the stop | | s
v_1 | speed in the first section; for meeting and catching up, the speed of the first object (the pursuer) | | m/s
v_2 | speed in the second section; speed of the second object (the runaway) | | m/s
d | initial gap between the objects (head start) | d = v_2 \cdot t_0 | m | $d = v_2 \cdot t_0$ only with a delayed start
t_0 | delay of the pursuer's start | | s
:::

<<RACUN
vrednost: 10/12.5 | 0.8
vrednost: (2+8)/8 | 1.25
vrednost: 10/17.5 | 0.57
vrednost: 2*0.5*2/(0.5+2) | 0.8
vrednost: 720/1.2 | 600
vrednost: 720/0.8 | 900
vrednost: 1440/(600+900+300) | 0.8
vrednost: 1440/1500 | 0.96
vrednost: 900/(1.8+1.2) | 300
vrednost: 1.8*300 | 540
vrednost: 1.5*240 | 360
vrednost: 360/(6-1.5) | 80
vrednost: 6*80 | 480
resi: 2*6*v/(6+v)=4 | v | 3
vrednost: 2*4*6/(4+6) | 4.8
resi: 60*t=100*(t-4) | t | 10
vrednost: 6*2*8/1+6*4 | 120
vrednost: 11*8/1+6*4 | 112
vrednost: 2*12*36/(12+36) | 18
vrednost: 24/(80/60) | 18
resi: 480/120=1.5+v | v | 2.5
resi: 6*t=0.5*t+360 | t | 720/11
vrednost: 15/30 | 0.5
>>
