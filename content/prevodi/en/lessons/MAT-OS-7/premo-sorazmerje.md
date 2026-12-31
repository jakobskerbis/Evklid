---
izvirnik: 8cc917a31f5b
stanje: preverjeno
demo: linearna
avtor: AI
---

## Zakaj se tega učimo

First scene: a hiking map says that $1\,\text{cm}$ means $2\,\text{km}$ in real life. The path to the mountain hut is $3\,\text{cm}$ long on the map, so it is $6\,\text{km}$ long. The path to the lake is $6\,\text{cm}$ long, so $12\,\text{km}$.

Second scene: at a petrol station a litre of fuel costs $1.60\,\text{€}$. For $20$ litres you pay $32\,\text{€}$, and for $40$ litres $64\,\text{€}$.

The two scenes seem far apart: one is about centimetres and kilometres, the other about litres and euros. But the same rule holds in both. However many times longer the line on the map is, the path is that many times longer. However many times more litres you put in, you pay that many times more. We call such a relationship **direct proportion**.

Once you recognise it, you can work out all the other pairs from one known pair: the distance to any place, the price of any amount of fuel, the time of any journey. You have three tools for this: a **table**, a **graph** and the **unitary method**.

## Razlaga

**First, a trap.** Many pupils think: “If one quantity grows when the other grows, they are directly proportional.” Look at a taxi. A ride costs $3\,\text{€}$ when you get in and another $1\,\text{€}$ for every kilometre. For $5\,\text{km}$ you pay $8\,\text{€}$, and for $10\,\text{km}$ you pay $13\,\text{€}$. The price grows with the distance, but the distance has doubled and the price has not. This is not direct proportion.

:::premisli
A bus ticket costs $1.50\,\text{€}$ per stop, with no starting fee. Predict: for $10$ stops do you pay twice as much as for $5$? How is this different from the taxi?
---
Yes: $5$ stops cost $7.50\,\text{€}$; $10$ stops cost $15\,\text{€}$. The bus has no starting amount, so $0$ stops cost $0\,\text{€}$ and the price really does double. With the taxi, the starting fee of $3\,\text{€}$ prevents the doubling.
:::

**Rule.** Two quantities are **directly proportional** if this holds: however many times we increase (or decrease) one, the other increases (or decreases) that many times. Growth alone is not enough. They must grow in the same ratio.

**Table.** We write the pairs of values in a table. For a map on which $1\,\text{cm}$ means $2\,\text{km}$:

| on the map $x$ (cm) | $1$ | $2$ | $3$ |
|---|---|---|---|
| in real life $y$ (km) | $2$ | $4$ | $6$ |

In every column we divide the lower number by the upper one: $2 : 1 = 2$, $4 : 2 = 2$, $6 : 3 = 2$. The quotient is always the same. This is the value of the ratio $y : x$, which you already know. In direct proportion we call it the **constant of proportionality** and denote it by $k$. It tells us how much $y$ is when $x = 1$. The relationship $y = k \cdot x$ holds.

A test for every table: work out $y : x$ in all the columns. If all the quotients are equal, the relationship is a direct proportion.

**Graph.** Every column of the table is one point in the coordinate system: $x$ on the horizontal axis, $y$ on the vertical one. The points $(1, 2)$, $(2, 4)$, $(3, 6)$ lie on the same line. Extend it downwards with a ruler and it will hit the point $(0, 0)$, the **origin**.

:::premisli
Why must the graph of every direct proportion pass through the origin? Answer using the example of the map.
---
A line of length $0\,\text{cm}$ on the map means $0\,\text{km}$ in real life. In general: from $y = k \cdot x$ with $x = 0$ we get $y = 0$. That is why the taxi graph does not pass through the origin, because you pay $3\,\text{€}$ already at $0\,\text{km}$.
:::

The larger $k$ is, the steeper the line. On a map where $1\,\text{cm}$ means $5\,\text{km}$, the line rises faster than with $2\,\text{km}$.

In the simulation below, “Direct proportion”, move the slider for kilograms from $2$ to $4$. Watch how the price doubles and the point stays on the same line through the origin. Then change the price for $1\,\text{kg}$ and see how the line tilts.

**Unitary method.** When you know one pair, the calculation has two steps:

1. **Go to one unit:** we divide to get the value for $1$ (for $1\,\text{cm}$, $1$ litre, $1$ hour).
2. **Go to the number you want:** we multiply this value by the number of units we want.

The value for $1$ unit is exactly the constant $k$. So the unitary method is the same as $y = k \cdot x$, only said in words.

## Rešeni primeri

### Example 1 (easier): a table from a map

Lana measures three distances on a map and writes down how long they are in real life: $2\,\text{cm}$ is $5\,\text{km}$, $4\,\text{cm}$ is $10\,\text{km}$, $6\,\text{cm}$ is $15\,\text{km}$. Are the quantities directly proportional? How many kilometres does $10\,\text{cm}$ mean?

**Podatki:** $2\,\text{cm} \to 5\,\text{km}$, $4\,\text{cm} \to 10\,\text{km}$, $6\,\text{cm} \to 15\,\text{km}$; the new distance $x = 10\,\text{cm}$
**Iščemo:** whether the relationship is a direct proportion, the constant $k$ and the distance $y$ for $10\,\text{cm}$

:::formula
Direct proportion: $\dfrac{y}{x} = k$ is the same in all the columns, $y = k \cdot x$
:::

**Rešitev:**

1. Quotients: $5 : 2 = 2.5$; $10 : 4 = 2.5$; $15 : 6 = 2.5$.
2. They are all equal, so the relationship is a direct proportion and $k = 2.5$: $1\,\text{cm}$ means $2.5\,\text{km}$.
3. For $10\,\text{cm}$: $2.5 \cdot 10 = 25$.

The quantities are directly proportional; $10\,\text{cm}$ on the map means $25\,\text{km}$ in real life.

### Example 2: fuel for a longer journey

A family is driving to the seaside. On the first $300\,\text{km}$ the car uses $21$ litres of fuel. The whole journey is $500\,\text{km}$ long. How many litres does it use on the whole journey if it uses fuel at a steady rate?

**Podatki:** $300\,\text{km} \to 21\,\text{l}$; the whole journey $500\,\text{km}$; the fuel consumption is steady
**Iščemo:** the fuel used for $500\,\text{km}$

:::formula
Unitary method: value for $1\,\text{km}$ $=$ fuel used $:$ distance, then we multiply by the new distance.
:::

**Rešitev:**

1. Go to one unit: for $1\,\text{km}$ the car uses $21 : 300 = 0.07$ of a litre.
2. Go to the number you want: for $500\,\text{km}$ it uses $0.07 \cdot 500 = 35$ litres.
3. Does it make sense? The distance is longer than $300\,\text{km}$, so the fuel used must also be more than $21\,\text{l}$. It is.

On the whole journey the car uses $35$ litres of fuel.

### Example 3 (harder): from the map to the walking time

Lana reads on the map that $6\,\text{cm}$ means $15\,\text{km}$. The footpath to the mountain hut is $8.4\,\text{cm}$ long on the map. Lana walks $4\,\text{km}$ in one hour. How long will she walk?

**Podatki:** $6\,\text{cm} \to 15\,\text{km}$; the path on the map $8.4\,\text{cm}$; walking speed $4\,\text{km}$ per hour
**Iščemo:** the walking time

:::formula
Two direct proportions one after the other: first the distance in real life $y = k \cdot x$, then time $=$ distance $:$ distance in one hour.
:::

**Rešitev:**

1. The constant of the map: $15 : 6 = 2.5$, so $1\,\text{cm}$ means $2.5\,\text{km}$.
2. The path in real life: $8.4 \cdot 2.5 = 21$, so $21\,\text{km}$.
3. In walking, time and distance are directly proportional. In $1$ hour Lana walks $4\,\text{km}$, so for $21\,\text{km}$ she needs $21 : 4 = 5.25$ hours.
4. We convert the remaining $0.25$ of an hour into minutes: $0.25 \cdot 60 = 15$.

Lana will walk for $5$ hours and $15$ minutes.

### Example 4: your turn

The graph of a car's fuel consumption is a line through the origin and the point $(150, 9)$: for $150\,\text{km}$ the car uses $9$ litres. How many litres does it use for $350\,\text{km}$?

**Podatki:** a line through $(0, 0)$ and $(150, 9)$; $x$ is the distance in km, $y$ the fuel used in litres; the new distance $350\,\text{km}$
**Iščemo:** the fuel used $y$ for $350\,\text{km}$

:::formula
$k = \dfrac{y}{x}$, then $y = k \cdot x$
:::

**Rešitev:**

1. The graph is a line through the origin, so this is direct proportion.
2. The constant: $9 : 150 = 0.06$ of a litre per kilometre.
3. Now work out the fuel used for $350\,\text{km}$ yourself.

:::premisli
How many litres does the car use for $350\,\text{km}$?
---
$0.06 \cdot 350 = 21$, so $21$ litres. Check: $21 : 350 = 0.06$, the quotient is the same as at the point $(150, 9)$.
:::

## Pogoste napake

- **All growth is direct proportion.** A taxi with a starting fee, the age and height of a child: both quantities grow, but not in the same ratio. Check whether $y : x$ is the same in all the pairs.
- **Adding instead of multiplying.** “$2\,\text{cm}$ is $5\,\text{km}$, so $4\,\text{cm}$ is $7\,\text{km}$, because I added $2$.” In direct proportion the quantities are **multiplied** by the same number: $2\,\text{cm}$ times $2$ is $4\,\text{cm}$, so $5\,\text{km}$ times $2$ is $10\,\text{km}$.
- **Dividing the wrong way round.** When going to one unit, a pupil works out $300 : 21$ instead of $21 : 300$. Ask yourself what you are looking for: litres per $1$ kilometre, so you divide litres by kilometres.
- **A graph that misses the origin.** A pupil draws a line through the points but does not check whether it passes through $(0, 0)$. A line that does not pass through the origin does not show direct proportion.
- **A mix-up with “steady consumption”.** On a shorter journey the consumption per $1\,\text{km}$ ($k$) is the same, but the total fuel used is less. Keep the constant $k$ and the value $y$ apart.

## Povzetek

- Two quantities are directly proportional if this holds: however many times one increases (decreases), the other increases (decreases) that many times.
- The quotient $y : x$ is constant; this is the constant of proportionality $k$, and the relationship is $y = k \cdot x$. $k$ is the value for $1$ unit.
- Table: work out $y : x$ in every column; all the quotients must be equal.
- Graph: the points lie on a line through the origin $(0, 0)$; a larger $k$ means a steeper line.
- Unitary method: first go to one unit (division), then to the number of units you want (multiplication); check that the result makes sense.
- Growth is not enough: a taxi with a starting fee is not direct proportion.

## Drugače: Kot zgodba

Before a trip, Grandpa and Lana spread out a map. In the corner it said: $2\,\text{cm}$ on the map is $1\,\text{km}$ in real life.

“It is $9\,\text{cm}$ to the waterfall,” said Lana. “Is that $9\,\text{km}$?” Grandpa shook his head. “Every $2\,\text{cm}$ is one kilometre. So how many kilometres is just one centimetre?” Lana thought about it: half a kilometre. “So $9\,\text{cm}$ is nine times half a kilometre, $4.5\,\text{km}$.”

“And how long will we walk?” asked Grandpa. “We walk $3\,\text{km}$ per hour.” Lana went through one unit again: in $1$ hour $3\,\text{km}$, so for $4.5\,\text{km}$ an hour and a half, because $4.5 : 3 = 1.5$.

At the waterfall Grandpa showed her one more thing. “If we drew the path twice as long, the walk would be twice as long too. If we drew zero centimetres, we would walk for zero minutes.” Lana added: “So the graph would be a line that starts at the origin.”

## Drugače: Korak za korakom s številkami

Problem: $5$ bus tickets cost $7.50\,\text{€}$. How much do $8$ tickets cost?

**Method 1: the unitary method.**

1. $5$ tickets cost $7.50\,\text{€}$.
2. $1$ ticket costs $7.50 : 5 = 1.50$, so $1.50\,\text{€}$ (division: from many to one).
3. $8$ tickets cost $1.50 \cdot 8 = 12$, so $12\,\text{€}$ (multiplication: from one to many).

**Method 2: a table with the constant.**

| tickets $x$ | $1$ | $5$ | $8$ |
|---|---|---|---|
| price $y$ (€) | $1.50$ | $7.50$ | ? |

1. $k = 7.50 : 5 = 1.50$.
2. $y = 1.50 \cdot x$.
3. For $x = 8$: $y = 1.50 \cdot 8 = 12$.

Both methods give $12\,\text{€}$. Does it make sense? $8$ is more than $5$, so the price must be higher than $7.50\,\text{€}$.

## Preveri se

? When driving at a constant speed, the time and the distance travelled are directly proportional. What does this mean?
- Only that the distance grows when the time grows.
~ This is also true of a taxi with a starting fee, which is not direct proportion. What matters is that they grow in the same ratio.
+ However many times longer the driving time is, the distance is that many times longer.
- When the time doubles, the distance halves.
~ This is how quantities in inverse proportion behave. In direct proportion the distance doubles.
- Every hour the distance gets longer, but it starts at $10\,\text{km}$.
~ If the distance does not start at $0$, the graph does not pass through the origin and the relationship is not a direct proportion.
> Direct proportion: however many times one quantity increases, the other increases that many times. In a time $2$ times as long you travel a distance $2$ times as long.

? On map A, $1\,\text{cm}$ means $2\,\text{km}$ in real life, on B $5\,\text{km}$, on C $0.5\,\text{km}$. For each of them we draw a graph (distance in real life against distance on the map). Order the lines from the steepest to the least steep.
- C, A, B
~ You reversed the order. A larger constant means that $y$ grows faster, so the line is steeper.
+ B, A, C
- A, B, C
~ This is just the order in which the maps are listed. Compare the constants $5$, $2$ and $0.5$.
> The steepness depends on $k$: B ($k = 5$) is the steepest, then A ($k = 2$), and C is the least steep ($k = 0.5$).

? A car uses $18$ litres of fuel for $300\,\text{km}$. What happens if we shorten the journey to one third and it drives in the same way?
- It uses $3$ litres less, so $15$ litres.
~ One third means dividing by $3$, not subtracting $3$. In direct proportion the quantities are multiplied or divided by the same number.
+ It uses one third of the fuel, so $6$ litres.
- It uses three times as much, so $54$ litres.
~ A shorter journey cannot use more fuel. When the distance decreases, the fuel used decreases too.
- It still uses $18$ litres, because the car is the same.
~ What stays the same is the constant (litres per $1\,\text{km}$), not the total fuel used. On a shorter journey the car uses less.
> The distance decreases to one third, so the fuel used does too: $18 : 3 = 6$ litres.

? On a map $4\,\text{cm}$ means $10\,\text{km}$. How many kilometres does $7\,\text{cm}$ mean?
- $13\,\text{km}$
~ You added $3$, because $7$ is $3$ more than $4$. In direct proportion we multiply, we do not add.
- $28\,\text{km}$
~ That is $7 \cdot 4$. First work out how many kilometres $1\,\text{cm}$ means.
+ $17.5\,\text{km}$
- $2.8\,\text{km}$
~ You divided the wrong way round and got $0.4$ instead of $2.5$. A larger distance on the map means a larger distance in real life.
> $1\,\text{cm}$ means $10 : 4 = 2.5\,\text{km}$, so $7\,\text{cm}$ means $7 \cdot 2.5 = 17.5\,\text{km}$.

? A train at a constant speed travels $240\,\text{km}$ in $3$ hours. How long does it need for $400\,\text{km}$?
- $1.8\,\text{h}$
~ You calculated as if a longer distance took less time (inverse proportion). The train needs more time for a longer distance.
- $4\,\text{h}$
~ For $160\,\text{km}$ more you added one hour. In $1$ hour the train travels $80\,\text{km}$, so $160\,\text{km}$ takes $2$ hours.
+ $5\,\text{h}$
> In $1$ hour the train travels $240 : 3 = 80\,\text{km}$. For $400\,\text{km}$ it needs $400 : 80 = 5$ hours.

:::simboli
x | first quantity, for example the distance on the map | |
y | second quantity, for example the distance in real life | y = k \cdot x |
k | constant of proportionality | k = \dfrac{y}{x} | | how much y is when x = 1
:::
