---
izvirnik: 2275494f4f7a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your classmate Žan is convinced: “Jure, a master tiler, tiles a bathroom in $6$ hours, his apprentice in $12$ hours. If they work together, they will need the average, so $9$ hours.”

Something does not add up here. According to Žan's calculation the apprentice would only get in the master's way, since Jure finishes in $6$ hours by himself. But two workers do get more done than one. By the end of the lesson we will tell Žan exactly how long they will need and where he went wrong.

The same trap is hidden in problems about average speed, about meeting, and about mixing mortar or paint. The question is always the same: which quantities may we add, and which not? These problems appear often in competitions.

## Razlaga

Let us check Žan's claim with a simple table. Each hour Jure tiles $\dfrac{1}{6}$ of the bathroom, the apprentice $\dfrac{1}{12}$.

| time | Jure | apprentice | together |
|---|---|---|---|
| $1\,\mathrm{h}$ | $\frac{1}{6}$ | $\frac{1}{12}$ | $\frac{3}{12} = \frac{1}{4}$ |
| $2\,\mathrm{h}$ | $\frac{2}{6}$ | $\frac{2}{12}$ | $\frac{1}{2}$ |
| $4\,\mathrm{h}$ | $\frac{4}{6}$ | $\frac{4}{12}$ | $1$ |

Each hour they do a quarter of the job together, so they finish in $4$ hours, not in $9$. The fraction of the job that someone does in one hour is called the **work rate**. Anyone who finishes the job in time $t$ has a work rate of $\dfrac{1}{t}$.

The rule: **when people work together, we add the work rates, not the times.**

$$\frac{1}{t} = \frac{1}{t_1} + \frac{1}{t_2}$$

Here $t_1$ and $t_2$ are the times of the individuals, and $t$ is the time when they work together.

:::premisli
The team is joined by a second apprentice, who also takes $12$ hours. Predict: how long will the three of them need now?
---
$\dfrac{1}{6} + \dfrac{1}{12} + \dfrac{1}{12} = \dfrac{4}{12} = \dfrac{1}{3}$ of the bathroom per hour, so $3$ hours. Every new worker shortens the time, even a slow one.
:::

There is a similar trap in **average speed**. A delivery van takes tiles $120\,\mathrm{km}$ away at a speed of $60\,\mathrm{km/h}$ and returns empty at $40\,\mathrm{km/h}$. Is the average $50\,\mathrm{km/h}$? Let us try two different distances:

| distance one way | time there | time back | average speed |
|---|---|---|---|
| $120\,\mathrm{km}$ | $2\,\mathrm{h}$ | $3\,\mathrm{h}$ | $\frac{240}{5} = 48\,\mathrm{km/h}$ |
| $60\,\mathrm{km}$ | $1\,\mathrm{h}$ | $1.5\,\mathrm{h}$ | $\frac{120}{2.5} = 48\,\mathrm{km/h}$ |

Both times we get $48$, not $50$. The distance does not affect the result. The average speed is always the **total distance divided by the total time**: $v_\mathrm{p} = \dfrac{s}{t}$. If the distances there and back are equal, there is a shorter formula $v_\mathrm{p} = \dfrac{2 v_1 v_2}{v_1 + v_2}$. Check: $\dfrac{2 \cdot 60 \cdot 40}{100} = 48$.

:::premisli
Why is the average speed $48\,\mathrm{km/h}$ closer to $40$ than to $60$?
---
Because the van drives for longer at $40\,\mathrm{km/h}$: $3$ hours, while at $60\,\mathrm{km/h}$ it drives for only $2$ hours. The average speed takes into account how long it drives at each speed.
:::

In **meeting** problems the distance between the two participants gets shorter every hour. When they move towards each other, it gets shorter by $v_1 + v_2$. When the faster one is catching up with the slower one, it gets shorter by only $v_1 - v_2$. The time until they meet is therefore the distance divided by this **closing speed**.

The simulation below (Meeting and catching up) shows this on a graph: choose “Driving towards each other”, set $v_1 = 60\,\mathrm{km/h}$, $v_2 = 40\,\mathrm{km/h}$ and the distance $100\,\mathrm{km}$, then press “Run”. Notice that they meet after $1$ hour. Switch to “Catching up” with the same settings: now it takes $5$ hours, because the gap shrinks by only $20\,\mathrm{km}$ each hour. The intersection of the lines on the graph shows the time and place of meeting.

The last type of problem is **mixtures**. A bricklayer mixes $10\,\mathrm{kg}$ of dry mix with $10\,\%$ cement and $30\,\mathrm{kg}$ of a mix with $30\,\%$ cement. Does the result have $20\,\%$? Let us count the kilograms of cement: $1\,\mathrm{kg} + 9\,\mathrm{kg} = 10\,\mathrm{kg}$ in $40\,\mathrm{kg}$ of mix, so $25\,\%$. The result is closer to the percentage of the larger quantity: from $25\,\%$ to $10\,\%$ is three times as far as to $30\,\%$, because there is three times as much of the second mix.

The rule: **we add the quantities of the substance (kilograms of cement), never the percentages.** The **proportion** is the quantity of the substance divided by the total quantity of the mixture.

What all four types have in common: we add work rates, speeds in meeting problems, distances, times and kilograms. We do not add or average the times of joint work, the speeds on parts of a journey, or percentages.

## Rešeni primeri

### Example 1 (easier): two painters

Ana paints a room on her own in $3$ hours, Bor in $6$ hours. How long do they need if they work together?

**Podatki:** $t_1 = 3\,\mathrm{h}$, $t_2 = 6\,\mathrm{h}$
**Iščemo:** the joint time $t$

:::formula
$\dfrac{1}{t} = \dfrac{1}{t_1} + \dfrac{1}{t_2}$
:::

**Rešitev:**

1. In one hour Ana paints $\dfrac{1}{3}$ of the room, Bor $\dfrac{1}{6}$ of the room.
2. Together per hour: $\dfrac{1}{3} + \dfrac{1}{6} = \dfrac{1}{2}$ of the room, because work rates are added.
3. Half a room per hour means a whole room in $2$ hours.
4. Answer: together they paint the room in $2$ hours.

### Example 2: a trench from both ends

A trench $180\,\mathrm{m}$ long has to be dug for a water pipe. Excavator A digs from one end at a rate of $12\,\mathrm{m/h}$, excavator B from the other at $8\,\mathrm{m/h}$. They start at the same time. After how many hours do they meet, and how many metres does excavator A dig?

**Podatki:** $d = 180\,\mathrm{m}$, $v_A = 12\,\mathrm{m/h}$, $v_B = 8\,\mathrm{m/h}$, they start at the same time
**Iščemo:** the meeting time $t$ and the length $s_A$ dug by A

:::formula
$t = \dfrac{d}{v_A + v_B}$, then $s_A = v_A \cdot t$
:::

**Rešitev:**

1. The excavators are approaching each other, so the undug part gets shorter by $12 + 8 = 20$ metres every hour.
2. $t = 180 : 20 = 9$ hours.
3. Excavator A digs $12 \cdot 9 = 108$ metres, excavator B $8 \cdot 9 = 72$ metres.
4. We check: $108 + 72 = 180$, which is the whole trench.
5. Answer: they meet after $9$ hours, and excavator A digs $108\,\mathrm{m}$.

### Example 3 (harder): how much cement to add

A bricklayer has $30\,\mathrm{kg}$ of dry mix containing $20\,\%$ cement. For a stronger mortar he needs $25\,\%$ cement. How many kilograms of pure cement must he add?

**Podatki:** $m = 30\,\mathrm{kg}$, proportion of cement $20\,\%$, desired proportion $25\,\%$, we add pure cement
**Iščemo:** the mass of cement added $x$

:::formula
$\text{proportion} = \dfrac{\text{mass of cement}}{\text{mass of mix}}$, so $\dfrac{6 + x}{30 + x} = 0.25$
:::

**Rešitev:**

1. At the moment there are $0.2 \cdot 30 = 6$ kilograms of cement.
2. When we add $x$ kilograms, both the mass of cement and the mass of the whole mix increase: $\dfrac{6 + x}{30 + x} = 0.25$.
3. We multiply by the denominator: $6 + x = 7.5 + 0.25x$.
4. We rearrange: $0.75x = 1.5$, so $x = 2$.
5. We check: $\dfrac{8}{32} = 0.25$.
6. Answer: he must add $2\,\mathrm{kg}$ of cement.

### Example 4: your turn – the way back

A van takes material to a building site $60\,\mathrm{km}$ away. Because of heavy traffic its average speed on the way there is $30\,\mathrm{km/h}$. How fast must it drive back so that the average speed for the whole journey is $40\,\mathrm{km/h}$?

**Podatki:** $s = 60\,\mathrm{km}$ one way, $v_1 = 30\,\mathrm{km/h}$, $v_\mathrm{p} = 40\,\mathrm{km/h}$
**Iščemo:** the speed on the way back $v_2$

:::formula
$v_\mathrm{p} = \dfrac{\text{total distance}}{\text{total time}}$
:::

**Rešitev:**

1. The way there takes $60 : 30 = 2$ hours.
2. For $120$ kilometres (there and back) with an average of $40\,\mathrm{km/h}$ it may take $120 : 40 = 3$ hours.
3. Calculate the time for the way back and the speed yourself:

:::premisli
What is the speed $v_2$?
---
That leaves $3 - 2 = 1$ hour for the way back, so $v_2 = 60\,\mathrm{km} : 1\,\mathrm{h} = 60\,\mathrm{km/h}$. Not $50\,\mathrm{km/h}$, as averaging the speeds would give.
:::

## Pogoste napake

- **Averaging the times.** Žan's calculation $\dfrac{6 + 12}{2} = 9$ hours is wrong, because the times of joint work are not a quantity that can be added. The joint time must be shorter than the time of the faster worker. Add the work rates $\dfrac{1}{t}$ and take the reciprocal.
- **Averaging the speeds.** $\dfrac{60 + 40}{2} = 50$ would be true only if the van drove for equally long at both speeds. Because it drives for longer at the slower speed, the average is smaller. Always calculate the total distance divided by the total time.
- **The wrong sign in meeting problems.** Anyone who adds the speeds when one participant is catching up with another gets a time that is too short. Ask yourself by how much the gap shrinks in one hour: towards each other $v_1 + v_2$, in the same direction $v_1 - v_2$.
- **Forgetting the new mass of the mix.** Anyone who in Example 3 adds $5\,\%$ of $30\,\mathrm{kg}$, that is $1.5\,\mathrm{kg}$, forgets that adding cement also increases the mass of the mix. This gives only about $23.8\,\%$. Always write the proportion as a fraction with an updated denominator.
- **Decimal hours.** $1.2\,\mathrm{h}$ is not $1\,\mathrm{h}\,20\,\mathrm{min}$ but $1\,\mathrm{h}\,12\,\mathrm{min}$, because $0.2 \cdot 60 = 12$.

## Povzetek

- Work rate: anyone who finishes in time $t$ does $\dfrac{1}{t}$ of the job per hour. When people work together, the rates are added: $\dfrac{1}{t} = \dfrac{1}{t_1} + \dfrac{1}{t_2}$.
- The average speed is the total distance divided by the total time. For equal distances: $\dfrac{2v_1v_2}{v_1 + v_2}$; if the speeds are different, it is always less than the ordinary average.
- Meeting: the time is the distance divided by $v_1 + v_2$ (towards each other) or $v_1 - v_2$ (catching up).
- Mixtures: add the quantities of the substance, not the percentages. When you add something, the total quantity changes too.
- Check the result: the joint time is shorter than the shortest one, and the mixture is between the two percentages.

## Drugače: Korak za korakom s številkami

You solve each of the four types with the same recipe: first find the quantity that can be added.

1. **Working together** (Jure $6\,\mathrm{h}$, apprentice $12\,\mathrm{h}$): $\dfrac{1}{6} = \dfrac{2}{12}$, $\dfrac{2}{12} + \dfrac{1}{12} = \dfrac{3}{12} = \dfrac{1}{4}$ per hour, so $4\,\mathrm{h}$.
2. **Average speed** ($120\,\mathrm{km}$ there at $60$, back at $40$): times $2\,\mathrm{h}$ and $3\,\mathrm{h}$, together $5\,\mathrm{h}$; distance $240\,\mathrm{km}$; $240 : 5 = 48\,\mathrm{km/h}$.
3. **Meeting** (trench $180\,\mathrm{m}$, $12$ and $8\,\mathrm{m/h}$): closing speed $20\,\mathrm{m/h}$; $180 : 20 = 9\,\mathrm{h}$.
4. **Mixture** ($10\,\mathrm{kg}$ with $10\,\%$ and $30\,\mathrm{kg}$ with $30\,\%$): cement $1 + 9 = 10\,\mathrm{kg}$; in total $40\,\mathrm{kg}$; $10 : 40 = 25\,\%$.
5. **Does it make sense?** $4\,\mathrm{h} < 6\,\mathrm{h}$; $48$ is between $40$ and $60$; $25\,\%$ is between $10\,\%$ and $30\,\%$.

## Drugače: Kot zgodba

One morning the master tiler Jure and his apprentice arrive at a house where they are to tile the bathroom. Jure knows that on his own he would work for $6$ hours. He draws twelve equal strips on the wall. “I will do two strips every hour, you will do one. Together that is three an hour.” After four hours all twelve strips are covered. The apprentice is amazed: “Žan said nine hours!”

In the afternoon the apprentice takes the leftovers to the tip in the van. He drives there fast and comes back slowly in heavy traffic. He notices that the slow part takes him more hours. That is why the average speed is not in the middle but closer to the slow one.

In the evening he mixes mortar. One bag has little cement, the other a lot, and there is three times as much of the other. So the mixture “leans” towards the stronger bag. The apprentice writes in his notebook: *add work, distance, time and kilograms, never the hours of joint work, the speeds on parts of a journey or percentages.*

## Preveri se

? Which rule would have saved Žan from his mistake?
- When people work together, the joint time is the average of the individual times.
~ The average is longer than the time of the faster worker, which would mean that the helper slows things down. It is the work rates that are added.
+ When people work together, the work rates $\dfrac{1}{t}$ are added, not the times.
- When people work together, the individual times are added.
~ The sum of the times is even longer. Two workers finish sooner than either of them alone.
> Anyone who finishes in time $t$ does $\dfrac{1}{t}$ of the job per hour. We add these fractions, and the joint time is the reciprocal of the sum.

? One pump empties the water from a building pit in $2$ hours, another in $3$ hours. How long do they need together?
- $2.5\,\mathrm{h}$
~ This is the average of the times. The joint time must be shorter than $2$ hours.
- $1\,\mathrm{h}\,20\,\mathrm{min}$
~ $1.2\,\mathrm{h}$ is correct, but $0.2\,\mathrm{h}$ is $12$ minutes, not $20$.
+ $72\,\mathrm{min}$
- $5\,\mathrm{h}$
~ This is the sum of the times. Together they work faster, so the time is shorter.
> $\dfrac{1}{2} + \dfrac{1}{3} = \dfrac{5}{6}$ of the pit per hour, so $\dfrac{6}{5}\,\mathrm{h} = 1.2\,\mathrm{h} = 72\,\mathrm{min}$.

? A carpenter walks to a forest hut at a speed of $4\,\mathrm{km/h}$ and back along the same path at $6\,\mathrm{km/h}$. Solution: “The average speed is $\dfrac{4 + 6}{2} = 5\,\mathrm{km/h}$.” Where is the mistake?
- There is no mistake, the distance is the same both times.
~ The same distance means different times: at the slower speed he walks for longer. So the average is not in the middle.
+ The average speed is the total distance divided by the total time; the correct value is $4.8\,\mathrm{km/h}$.
- The speeds should have been added: $10\,\mathrm{km/h}$.
~ We add speeds in meeting problems, not for the average speed of a single walker.
> For equal distances $v_\mathrm{p} = \dfrac{2 \cdot 4 \cdot 6}{4 + 6} = 4.8\,\mathrm{km/h}$, less than $5$, because he walks for longer at the slower speed.

? Mixture A: $1\,\mathrm{L}$ of paint with $10\,\%$ pigment and $1\,\mathrm{L}$ with $30\,\%$. Mixture B: $1\,\mathrm{L}$ with $10\,\%$ and $3\,\mathrm{L}$ with $30\,\%$. Which has the larger proportion of pigment?
- A
~ A is exactly in the middle, $20\,\%$. There is more of the stronger paint in B, so it leans more towards $30\,\%$.
+ B
- They are the same, because they are made from the same two paints.
~ The ratio of the quantities matters too, not only the kind of paint.
> A: $\dfrac{0.1 + 0.3}{2} = 20\,\%$. B: $\dfrac{0.1 + 0.9}{4} = 25\,\%$.

? At $7.00$ a worker sets off by bicycle from a building site at a speed of $15\,\mathrm{km/h}$. At $7.20$ his boss sets off after him along the same road by car at a speed of $45\,\mathrm{km/h}$, because the worker has forgotten his tools. When does the boss catch up with him?
- At $7.25$
~ You added the speeds. When someone is catching up, the gap shrinks only by the difference $30\,\mathrm{km/h}$.
- At $7.10$
~ $10$ minutes is the correct driving time, but it counts from $7.20$, when the boss sets off.
+ At $7.30$
> By $7.20$ the worker has covered $15 \cdot \dfrac{1}{3} = 5\,\mathrm{km}$. The gap shrinks by $45 - 15 = 30\,\mathrm{km/h}$, so $\dfrac{5}{30}\,\mathrm{h} = 10\,\mathrm{min}$. The boss catches up with him at $7.30$.

:::simboli
t | time of joint work | \frac{1}{t} = \frac{1}{t_1} + \frac{1}{t_2} | h | for the excavators, the time until they meet
t_1, t_2 | times of the individuals for the whole job | | h |
d | length of the trench | | m |
v_A, v_B | digging rates of excavators A and B | | m/h |
s_A | length dug by excavator A | s_A = v_A \cdot t | m |
x | mass of cement added | | kg |
m | mass of the dry mix before adding | | kg |
v_1, v_2 | speeds of the two participants, or speeds on parts of a journey | | km/h |
s | distance | | km | in $v_\mathrm{p} = \dfrac{s}{t}$ the total distance (there $t$ is the total time); in Example 4 the distance one way
v_\mathrm{p} | average speed | v_\mathrm{p} = \frac{\text{total distance}}{\text{total time}} | km/h |
:::
