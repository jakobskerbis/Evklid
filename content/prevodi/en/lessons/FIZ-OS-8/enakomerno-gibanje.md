---
izvirnik: 06f0bd1e3339
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A summer evening, lightning over the hills. Jan counts the seconds from the flash to the thunder and says: “Six seconds. Every second is one kilometre, so the storm is $6\,\mathrm{km}$ away.”

Is he right? We see the flash almost instantly, because light travels extremely fast. The sound of thunder, however, travels through the air much more slowly, and at almost the same speed all the way. Once you can link **speed**, **distance** and **time**, you will check Jan's claim yourself (in Example 2). The same calculation tells you in how many minutes the storm cloud will be over your village, or how far a leaf will drift down a river.

## Razlaga

**1. A leaf on a river.** On a calm part of a river we throw a leaf into the water and measure along the bank how far it has been carried. Every $5\,\mathrm{s}$ we write down how many metres it has travelled from the start:

| time $t$ (s) | distance $s$ (m) | $s : t$ (m/s) |
|---|---|---|
| 5 | 4 | 0.8 |
| 10 | 8 | 0.8 |
| 15 | 12 | 0.8 |
| 20 | 16 | 0.8 |

Look at the second column. In every $5\,\mathrm{s}$ the distance increases by the same amount, by $4\,\mathrm{m}$. Look at the third column. The quotient of distance and time is the same in every row.

**2. Uniform motion.** This kind of motion has a name. A body moves **uniformly** when it travels equal distances in equal time intervals. **Distance** $s$ is the length the body travels (in metres, $\mathrm{m}$, or kilometres, $\mathrm{km}$). **Time** $t$ is how long the motion lasts (in seconds, $\mathrm{s}$, minutes, $\mathrm{min}$, or hours, $\mathrm{h}$). Here we deal with motion along a straight line, so we also call it uniform motion in a straight line.

**3. Speed.** The constant quotient from the table is called the **speed** $v$. It tells you what distance the body travels in a unit of time:

$$v = \frac{s}{t}$$

The unit is $\mathrm{m/s}$ or $\mathrm{km/h}$. The leaf has a speed of $0.8\,\mathrm{m/s}$: every second the water carries it $0.8\,\mathrm{m}$ further. In uniform motion the speed does not change.

:::premisli
Where will the leaf be after $30\,\mathrm{s}$ if the water carries it just as before? Predict before you calculate.
---
$24\,\mathrm{m}$ from the start. Every second it travels $0.8\,\mathrm{m}$, so in $30\,\mathrm{s}$ it travels $30$ times as much. Also from the table: in $15\,\mathrm{s}$ it is $12\,\mathrm{m}$, in twice the time twice the distance.
:::

**4. Distance and time from speed.** From $v = \dfrac{s}{t}$ we get two more forms:

$$s = v \cdot t \qquad t = \frac{s}{v}$$

We get distance by multiplying, time by dividing. Choose the form in which the unknown is alone on the left.

**5. From m/s to km/h.** We know that $1\,\mathrm{m} = 0.001\,\mathrm{km}$ and $1\,\mathrm{h} = 3600\,\mathrm{s}$. In one hour a body travels $3600$ times as far as in one second. At $1\,\mathrm{m/s}$ this is $3600\,\mathrm{m} = 3.6\,\mathrm{km}$ per hour:

$$1\,\mathrm{m/s} = 3.6\,\mathrm{km/h}$$

From $\mathrm{m/s}$ to $\mathrm{km/h}$ we **multiply** by $3.6$, in the opposite direction we **divide** by $3.6$. Before calculating, express all the quantities in units that match: $\mathrm{km/h}$ with $\mathrm{km}$ and $\mathrm{h}$, $\mathrm{m/s}$ with $\mathrm{m}$ and $\mathrm{s}$.

**6. The distance graph $s(t)$.** We plot the points from the table in a coordinate system: time on the horizontal axis, distance on the vertical one. The points $(5, 4)$, $(10, 8)$, $(15, 12)$ and $(20, 16)$ lie on a **straight line through the origin**. This holds for every uniform motion that begins at time $0$ at the start. A faster leaf (for example in the middle of the river, where the water flows faster) would travel further in the same time, so its line would be **steeper**. The steepness tells you by how many metres the distance increases in one second, and that is exactly the speed.

:::premisli
A stone lies on the bank and does not move. What does its graph $s(t)$ look like and how does it differ from the leaf's graph?
---
A horizontal line: time passes, but the distance stays the same. The stone is at rest, its speed is $0$. Uniform motion with a speed greater than $0$ is always a sloping straight line in the graph $s(t)$.
:::

**7. The speed graph $v(t)$.** Now we plot speed on the vertical axis. Because it is constant, the graph is a **horizontal line**, for the leaf at the height $0.8\,\mathrm{m/s}$. Under the line, up to the time $20\,\mathrm{s}$, a rectangle is formed with height $0.8$ and width $20$. Its area is $0.8 \cdot 20 = 16$, exactly the distance $16\,\mathrm{m}$ from the table. The area under the graph $v(t)$ is the distance travelled.

In the simulation below, “Uniform motion and graphs”, first set a low speed, then one twice as high. Watch how the line in the graph $s(t)$ becomes steeper, while the line in the graph $v(t)$ moves up but stays horizontal.

**8. In nature.** Real motion is rarely completely uniform: the wind drops, the river narrows. Calculations with constant speed therefore give a good estimate, not an exact value.

## Rešeni primeri

### Example 1: the swallow

A swallow flies straight over a meadow and covers $60\,\mathrm{m}$ in $4\,\mathrm{s}$. What is its speed in $\mathrm{m/s}$ and in $\mathrm{km/h}$?

**Podatki:** $s = 60\,\mathrm{m}$, $t = 4\,\mathrm{s}$
**Iščemo:** the speed $v$

:::formula
$v = \dfrac{s}{t}$; $1\,\mathrm{m/s} = 3.6\,\mathrm{km/h}$
:::

**Rešitev:**

1. We are looking for the speed, so we divide the distance by the time: $v = \dfrac{60\,\mathrm{m}}{4\,\mathrm{s}} = 15\,\mathrm{m/s}$.
2. To get $\mathrm{km/h}$ we multiply by $3.6$, because in an hour it flies $3600$ times as far as in a second: $15 \cdot 3.6 = 54$.
3. Answer: the swallow flies at a speed of $15\,\mathrm{m/s}$, which is $54\,\mathrm{km/h}$.

### Example 2: how far away the lightning is

$6\,\mathrm{s}$ pass between the flash and the thunder. Sound travels through the air at a speed of approximately $340\,\mathrm{m/s}$. How far away did the lightning strike? Was Jan from the introduction right?

**Podatki:** $t = 6\,\mathrm{s}$, $v = 340\,\mathrm{m/s}$; the light of the flash reaches us almost instantly
**Iščemo:** the distance travelled by the sound $s$ (the distance to the lightning)

:::formula
$s = v \cdot t$
:::

**Rešitev:**

1. We see the light almost at once, so $6\,\mathrm{s}$ is the time the sound needed for the journey.
2. We are looking for the distance, so we multiply the speed by the time: $s = 340\,\mathrm{m/s} \cdot 6\,\mathrm{s} = 2040\,\mathrm{m}$.
3. $2040\,\mathrm{m}$ is approximately $2\,\mathrm{km}$. Sound travels one kilometre in approximately $3\,\mathrm{s}$, since $3 \cdot 340\,\mathrm{m} = 1020\,\mathrm{m}$.
4. Answer: the lightning struck approximately $2\,\mathrm{km}$ away. Jan was wrong: the seconds must be divided by $3$, not taken as kilometres.

### Example 3: a storm cloud over the village

A storm cloud is $15\,\mathrm{km}$ from a village. The wind moves it straight towards the village at a constant speed of $36\,\mathrm{km/h}$. In how many minutes will the cloud be over the village?

**Podatki:** $s = 15\,\mathrm{km}$, $v = 36\,\mathrm{km/h}$
**Iščemo:** the time $t$ in minutes

:::formula
$t = \dfrac{s}{v}$; $1\,\mathrm{h} = 60\,\mathrm{min}$
:::

**Rešitev:**

1. The distance is in $\mathrm{km}$ and the speed in $\mathrm{km/h}$; the units match and we will get the time in hours.
2. We are looking for the time, so we divide the distance by the speed: $t = \dfrac{15\,\mathrm{km}}{36\,\mathrm{km/h}} \approx 0.417\,\mathrm{h}$.
3. We convert hours to minutes: $t = \dfrac{15}{36} \cdot 60\,\mathrm{min} = 25\,\mathrm{min}$.
4. We check by another route: $36\,\mathrm{km/h} = 10\,\mathrm{m/s}$ and $15\,000\,\mathrm{m} : 10\,\mathrm{m/s} = 1500\,\mathrm{s}$, which is $25\,\mathrm{min}$.
5. Answer: the cloud will be over the village in approximately $25\,\mathrm{min}$.

### Example 4: your turn – a roe deer in a clearing

The graph $s(t)$ for a roe deer running uniformly across a clearing is a straight line through the origin and through the point $t = 8\,\mathrm{s}$, $s = 40\,\mathrm{m}$. What is its speed? What distance would it run in one minute at this speed?

**Podatki:** a point on the graph: $t = 8\,\mathrm{s}$, $s = 40\,\mathrm{m}$; second time $t_2 = 1\,\mathrm{min}$
**Iščemo:** the speed $v$ and the distance $s_2$ in the time $t_2$

:::formula
$v = \dfrac{s}{t}$, then $s_2 = v \cdot t_2$
:::

**Rešitev:**

1. From the point on the graph: $v = \dfrac{40\,\mathrm{m}}{8\,\mathrm{s}} = 5\,\mathrm{m/s}$.
2. The speed is in $\mathrm{m/s}$, so convert the minute to seconds: $t_2 = 60\,\mathrm{s}$.
3. Calculate $s_2$ yourself, then check:

:::premisli
What distance $s_2$ does the roe deer run in $60\,\mathrm{s}$?
---
$s_2 = 300\,\mathrm{m}$. If you had forgotten to convert the minute, you would have got the wrong answer, $5\,\mathrm{m}$.
:::

## Pogoste napake

- **Mixing units.** “A cloud travels at $36\,\mathrm{km/h}$, in $25\,\mathrm{min}$ it covers $36 \cdot 25 = 900\,\mathrm{km}$.” This result is wrong because the speed contains hours and the time is in minutes. Before calculating, express the time in hours: $25\,\mathrm{min} = \dfrac{25}{60}\,\mathrm{h}$, and the distance is $36 \cdot \dfrac{25}{60} = 15\,\mathrm{km}$.
- **Converting in the wrong direction.** “$15\,\mathrm{m/s}$ is $15 : 3.6 \approx 4\,\mathrm{km/h}$.” Not true: in an hour a body travels much further than in a second, so the number in $\mathrm{km/h}$ is **larger**. From $\mathrm{m/s}$ to $\mathrm{km/h}$, multiply by $3.6$.
- **Hours as a decimal number of minutes.** “$1.5\,\mathrm{h}$ is $150\,\mathrm{min}$.” An hour does not have $100$ minutes but $60$, so $1.5\,\mathrm{h} = 1.5 \cdot 60\,\mathrm{min} = 90\,\mathrm{min}$.
- **The wrong form of the formula.** “Time is $t = s \cdot v$.” Check the units: $\mathrm{km} \cdot \mathrm{km/h}$ is not a unit of time. The correct form is $t = \dfrac{s}{v}$, where the $\mathrm{km}$ cancel and hours remain.
- **A horizontal line in the graph $s(t)$ means constant speed.** No: the distance does not change, the body is at rest. Constant speed is a horizontal line in the graph $v(t)$, and a sloping straight line in the graph $s(t)$.

## Povzetek

- Uniform motion: in equal times the body travels equal distances; the speed is constant.
- Speed $v = \dfrac{s}{t}$, distance $s = v \cdot t$, time $t = \dfrac{s}{v}$.
- $1\,\mathrm{m/s} = 3.6\,\mathrm{km/h}$; make the units match before calculating.
- If at $t = 0$ the distance is $0$, the graph $s(t)$ is a straight line through the origin; a steeper line means a higher speed. A horizontal line in $s(t)$ means rest.
- The graph $v(t)$ is a horizontal line; the area under it is the distance.
- Example: the sound of thunder travels $1\,\mathrm{km}$ in approximately $3\,\mathrm{s}$.

## Drugače: Korak za korakom s številkami

A procedure for every problem:

1. Write down what is given and what you are looking for, e.g. $s = 180\,\mathrm{m}$, $t = 2\,\mathrm{min}$, I am looking for $v$.
2. Make the units match: $t = 2\,\mathrm{min} = 120\,\mathrm{s}$.
3. Choose the form: looking for $v$ → $\dfrac{s}{t}$, looking for $s$ → $v \cdot t$, looking for $t$ → $\dfrac{s}{v}$.
4. Substitute with units: $v = \dfrac{180\,\mathrm{m}}{120\,\mathrm{s}} = 1.5\,\mathrm{m/s}$.
5. Judge whether it makes sense: $1.5\,\mathrm{m/s}$ is the speed of a brisk walk or a slow river.

You check whether motion is uniform with a table. A river carries a boat at a constant speed of $2\,\mathrm{m/s}$:

| $t$ (s) | $s$ (m) | $s : t$ |
|---|---|---|
| 1 | 2 | 2 |
| 2 | 4 | 2 |
| 3 | 6 | 2 |
| 4 | 8 | 2 |

Every second the distance grows by $2\,\mathrm{m}$, and the quotient $s : t$ is the same everywhere. If the quotient changed from row to row, the motion would not be uniform.

## Drugače: Kot zgodba

Eva sets off along a straight forest path to a hut. Every $10\,\mathrm{min}$ she looks at her phone to see how far she has walked: $0.8\,\mathrm{km}$; $1.6\,\mathrm{km}$; $2.4\,\mathrm{km}$. The same stretch of path every ten minutes, so she is walking uniformly, at a speed of $0.8\,\mathrm{km}$ in $10\,\mathrm{min}$, which is $4.8\,\mathrm{km/h}$. So far her graph $s(t)$ is a sloping straight line.

After $30\,\mathrm{min}$ she sits down on a tree stump and watches a squirrel for $10\,\mathrm{min}$. The clock runs but the kilometres do not: the graph $s(t)$ becomes horizontal at $2.4\,\mathrm{km}$, and the graph $v(t)$ drops to zero.

Then she gets up and walks just as fast as before. The graph $s(t)$ rises again, just as steeply as at the beginning. In $20\,\mathrm{min}$ she covers another $1.6\,\mathrm{km}$, and one hour after setting off she is at the hut, $4\,\mathrm{km}$ from the start.

Eva's story in graphs: sloping, horizontal, sloping again in $s(t)$; and in $v(t)$ the height is $4.8$, zero, then $4.8$ again.

## Drugače: Bolj natančno

In uniform motion distance and time are **directly proportional**: double the time gives double the distance. That is why the graph $s(t)$ is a straight line through the origin, and its equation $s = v \cdot t$ has the form $y = k \cdot x$ from maths (direct proportion); the coefficient $k$ is the speed.

If at time $0$ the body is not at the start but already $s_0$ away from it, its distance from the start at time $t$ is $s_0 + v \cdot t$. The graph is a straight line with the same steepness, only shifted up by $s_0$.

The area under the graph $v(t)$ equals the distance even when the speed is not constant. In that case the shape under the graph is no longer a rectangle; you will meet this in accelerated motion.

## Preveri se

? Which statement about uniform motion is true?
- The speed of the body increases by the same amount every second.
~ This describes accelerated motion. In uniform motion it is the distance that increases by the same amount every second, while the speed stays the same.
- The graph $s(t)$ is a horizontal line.
~ A horizontal line in the graph $s(t)$ means that the distance does not change: the body is at rest.
+ The graph $v(t)$ is a horizontal line.
- The graph $v(t)$ is a sloping straight line through the origin.
~ A sloping straight line through the origin is the graph $s(t)$. The speed is constant, so the graph $v(t)$ is horizontal.
> In uniform motion the speed is constant, so the graph $v(t)$ is a horizontal line. The graph $s(t)$ is a sloping straight line.

? A river carries a boat at a constant speed of $1.5\,\mathrm{m/s}$. What distance does it travel in $2\,\mathrm{min}$?
- $3\,\mathrm{m}$
~ Here the time was left in minutes, but the speed is in metres per **second**. Convert first: $2\,\mathrm{min} = 120\,\mathrm{s}$.
- $80\,\mathrm{m}$
~ This is $120 : 1.5$. You get distance by multiplying, $s = v \cdot t$, not by dividing.
+ $180\,\mathrm{m}$
- $0.0125\,\mathrm{m}$
~ This is $1.5 : 120$; dividing speed by time does not give a distance.
> $t = 2\,\mathrm{min} = 120\,\mathrm{s}$, $s = v \cdot t = 1.5\,\mathrm{m/s} \cdot 120\,\mathrm{s} = 180\,\mathrm{m}$.

? Maja calculates: “The wind carries a cloud at a speed of $18\,\mathrm{km/h}$. In $20\,\mathrm{min}$ it travels $s = 18 \cdot 20 = 360\,\mathrm{km}$.” Where is the mistake?
- The formula is wrong: you get distance by dividing.
~ The formula $s = v \cdot t$ is right. Dividing would give $0.9$, which is not the right distance either.
+ She should have converted the time to hours: $20\,\mathrm{min} = \dfrac{1}{3}\,\mathrm{h}$, so $s = 6\,\mathrm{km}$.
- She should first have multiplied the speed by $3.6$.
~ We use $3.6$ to convert from $\mathrm{m/s}$ to $\mathrm{km/h}$. The speed is already in $\mathrm{km/h}$; it is the time that does not match.
- There is no mistake, clouds really do travel that far.
~ $360\,\mathrm{km}$ in $20\,\mathrm{min}$ would be faster than a plane. Simply judging whether it makes sense reveals the mistake.
> The speed is in $\mathrm{km/h}$, so the time must be in hours: $s = 18\,\mathrm{km/h} \cdot \dfrac{1}{3}\,\mathrm{h} = 6\,\mathrm{km}$.

? In the first storm the wind blew at a speed of $20\,\mathrm{m/s}$, in the second at $70\,\mathrm{km/h}$. When did it blow harder?
- In the second, because $70$ is more than $20$.
~ You cannot directly compare numbers in different units. First express both in the same unit.
+ In the first, because $20\,\mathrm{m/s} = 72\,\mathrm{km/h}$.
- Equally hard both times.
~ $20 \cdot 3.6 = 72$, not $70$. The difference is small, but it exists.
- In the second, because $20\,\mathrm{m/s}$ is only about $5.6\,\mathrm{km/h}$.
~ Here the number was divided by $3.6$ instead of multiplied. The wind travels further in an hour than in a second, so the number in $\mathrm{km/h}$ is larger.
> $20\,\mathrm{m/s} \cdot 3.6 = 72\,\mathrm{km/h}$, which is more than $70\,\mathrm{km/h}$.

? You count $9\,\mathrm{s}$ between the flash and the thunder. Sound travels at a speed of approximately $340\,\mathrm{m/s}$. How far away is the lightning?
- $9\,\mathrm{km}$
~ This is the rule “a second is a kilometre”, which is not true. In one second sound travels only about a third of a kilometre.
+ approximately $3\,\mathrm{km}$
- approximately $38\,\mathrm{m}$
~ This is $340 : 9$. You get distance by multiplying speed and time, not by dividing.
- It cannot be calculated, because the flash and the thunder reach us at the same time.
~ They are produced at the same time, but light travels much faster than sound, so the thunder arrives late.
> $s = v \cdot t = 340\,\mathrm{m/s} \cdot 9\,\mathrm{s} = 3060\,\mathrm{m}$, approximately $3\,\mathrm{km}$.

:::simboli
v | speed | v = \dfrac{s}{t} | m/s | $1\,\mathrm{m/s} = 3.6\,\mathrm{km/h}$
s | distance | s = v \cdot t | m
t | time | t = \dfrac{s}{v} | s
s_2 | distance run by the roe deer in one minute | s_2 = v \cdot t_2 | m
t_2 | running time of the roe deer (one minute) | | s
:::
