---
izvirnik: 28153077b14f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to start with. Three scenes from nature:

- **A.** All day long a strong wind blows against a large boulder on a slope. The boulder does not move even a millimetre.
- **B.** A gust of wind pushes a dry leaf $2\,\mathrm{m}$ along the pavement.
- **C.** A stork carries a branch for its nest horizontally above a meadow. It holds the branch in its beak so that it does not fall, and flies $100\,\mathrm{m}$ with it.

In which scene does the force on the boulder, the leaf or the branch do **work**? In everyday speech we would say that the wind at the boulder is “trying” hardest. But physics has a precise rule for work, and this rule gives a different answer. Write down your own answer before you read on.

Work is also a bridge to energy. We will soon use it to explain why a stone at the top of a cliff has energy and where that energy goes when the stone falls.

## Razlaga

**1. A few examples.** A beaver drags logs along the bank to the water. It drags one log with a force of $50\,\mathrm{N}$. Let us compare four pulls and estimate how much “work” there is in each:

| example | $F$ [N] | $s$ [m] | how much work |
|---|---|---|---|
| one log | 50 | 10 | baseline |
| two logs | 100 | 10 | twice as much |
| one log, further | 50 | 20 | twice as much |
| two logs, further | 100 | 20 | ? |

Two logs over the same distance are like one log twice. One log over twice the distance is like two pulls one after the other. So work grows with force and grows with distance.

:::premisli
How many times more work than in the “baseline” does the beaver do in the last row? Make a prediction before you read on.
---
Four times more. The force is twice as large and the distance twice as long, $2 \cdot 2 = 4$. Work grows as the product of force and distance.
:::

**2. The rule.** We write the pattern from the table as an equation. If a constant force $F$ acts on an object in the direction of motion and the object travels a distance $s$, the **work** done by this force is

$$A = F \cdot s$$

For the beaver: $A = 50\,\mathrm{N} \cdot 10\,\mathrm{m} = 500\,\mathrm{N\,m}$, and in the last row $100 \cdot 20 = 2000\,\mathrm{N\,m}$, which is indeed four times more.

**3. The unit.** The unit of work is the **joule** ($\mathrm{J}$), pronounced “jool”:

$$1\,\mathrm{J} = 1\,\mathrm{N} \cdot 1\,\mathrm{m}$$

A force of $1\,\mathrm{N}$ does $1\,\mathrm{J}$ of work when it moves an object by $1\,\mathrm{m}$ in its own direction. That is roughly the work done when you lift an apple ($1\,\mathrm{N}$) by one metre. We write larger amounts of work in kilojoules: $1\,\mathrm{kJ} = 1000\,\mathrm{J}$.

**4. When work is zero.** Now you can solve the puzzle from the beginning.

:::premisli
In which scene of the puzzle is the work zero, and why? Use $F$ and $s$ in the rule to help you.
---
In scene A, because the distance moved by the boulder is $s = 0$, and in scene C, because the force with which the stork holds the branch points upwards while the branch moves horizontally. Only the wind in scene B does work: the force and the displacement of the leaf point in the same direction.
:::

- If the object does not move ($s = 0$), then $A = 0$, no matter how large the force is.
- If the force is **perpendicular** to the direction of motion, it does no work. The stork holds the branch upwards but moves it horizontally. This force only keeps the branch from falling; it does not move it forwards.

In the simulation below, “Work done by a force”, leave the force and the distance the same, and set the angle between the force and the direction of motion first to $0°$, then to $90°$. Notice how the work drops to zero. At angles in between, the work is smaller, because only part of the force pulls forwards.

**5. Lifting.** When we lift an object steadily (at a constant speed), the upward force must balance its weight $F_g = m \cdot g$, where $g \approx 10\,\mathrm{\frac{N}{kg}}$. The distance in the direction of the force is the height of the lift $h$, so

$$A = F_g \cdot h$$

The weight in newtons goes into the equation, not the mass in kilograms. The work done against the weight depends only on the height: a squirrel that climbs to the same branch by a winding route or straight up does the same work against its weight.

**6. Units before calculating.** Write the force in $\mathrm{N}$, the distance in $\mathrm{m}$ and the mass in $\mathrm{kg}$. For example $250\,\mathrm{cm} = 2.5\,\mathrm{m}$ and $400\,\mathrm{g} = 0.4\,\mathrm{kg}$. Only then do you get the work in joules.

## Rešeni primeri

### Example 1: the wind and a sailing boat (easier)

The wind pushes a sailing boat on a lake with a constant force of $200\,\mathrm{N}$ in the direction of motion. The boat sails $50\,\mathrm{m}$. How much work does the force of the wind do?

**Podatki:** $F = 200\,\mathrm{N}$ (constant, in the direction of motion), $s = 50\,\mathrm{m}$
**Iščemo:** the work $A$

:::formula
$A = F \cdot s$
:::

**Rešitev:**

1. The force and the displacement point in the same direction, so $A = F \cdot s$ applies.
2. Substitute: $A = 200\,\mathrm{N} \cdot 50\,\mathrm{m} = 10\,000\,\mathrm{J}$.
3. We write large numbers more briefly: $10\,000\,\mathrm{J} = 10\,\mathrm{kJ}$, because $1\,\mathrm{kJ} = 1000\,\mathrm{J}$.
4. Answer: the force of the wind does $10\,\mathrm{kJ}$ of work.

### Example 2: a squirrel in a tree

A squirrel with a mass of $400\,\mathrm{g}$ climbs steadily to a branch that is $5\,\mathrm{m}$ above the ground. How much work does it do against its weight? Take $g = 10\,\mathrm{\frac{N}{kg}}$.

**Podatki:** $m = 400\,\mathrm{g}$, $h = 5\,\mathrm{m}$, $g = 10\,\mathrm{\frac{N}{kg}}$, the climbing is steady
**Iščemo:** the work $A$

:::formula
Weight: $F_g = m \cdot g$, then $A = F_g \cdot h$
:::

**Rešitev:**

1. We convert the mass to kilograms, because $g$ is in $\mathrm{\frac{N}{kg}}$: $m = 0.4\,\mathrm{kg}$.
2. In steady climbing the upward force is equal to the weight: $F_g = 0.4 \cdot 10 = 4\,\mathrm{N}$.
3. The distance in the direction of this force is the height: $A = 4\,\mathrm{N} \cdot 5\,\mathrm{m} = 20\,\mathrm{J}$.
4. Answer: the squirrel does $20\,\mathrm{J}$ of work against its weight.

### Example 3: a storm on the terrace (harder)

During a storm the wind pushes a garden chair $250\,\mathrm{cm}$ across a terrace with a constant force and does $90\,\mathrm{J}$ of work. With what force did the wind push the chair in the direction of motion?

**Podatki:** $s = 250\,\mathrm{cm}$, $A = 90\,\mathrm{J}$, the force is constant and points in the direction of motion
**Iščemo:** the force $F$

:::formula
From $A = F \cdot s$ it follows that $F = \dfrac{A}{s}$
:::

**Rešitev:**

1. We convert the distance to metres so that the force will be in newtons: $s = 2.5\,\mathrm{m}$.
2. We are looking for the force, so we divide the equation by $s$: $F = \dfrac{A}{s}$.
3. Substitute: $F = \dfrac{90}{2.5} = 36\,\mathrm{N}$.
4. Check: $36 \cdot 2.5 = 90$, the work is indeed $90\,\mathrm{J}$. ✓
5. Answer: the wind pushed the chair with a force of $36\,\mathrm{N}$.

### Example 4: your turn – a hailstone

A hailstone with a mass of $10\,\mathrm{g}$ falls from a cloud from a height of $2\,\mathrm{km}$. How much work does its weight do along the way? Take $g = 10\,\mathrm{\frac{N}{kg}}$.

**Podatki:** $m = 10\,\mathrm{g}$, $h = 2\,\mathrm{km}$, $g = 10\,\mathrm{\frac{N}{kg}}$
**Iščemo:** the work done by the weight $A$

:::formula
$F_g = m \cdot g$, then $A = F_g \cdot h$
:::

**Rešitev:**

1. We convert the units: $m = 0.01\,\mathrm{kg}$, $h = 2000\,\mathrm{m}$.
2. The weight points downwards and the hailstone moves downwards, so the weight does work. Weight of the hailstone: $F_g = 0.01 \cdot 10 = 0.1\,\mathrm{N}$.
3. Decide which distance to use and calculate the work yourself, then check:

:::premisli
How much work does the weight of the hailstone do over the whole distance from the cloud to the ground?
---
$A = 200\,\mathrm{J}$. A small force over a very long distance does quite a lot of work.
:::

## Pogoste napake

- **Distance in centimetres.** “$90\,\mathrm{J} : 250 = 0.36\,\mathrm{N}$.” A joule is a newton times a **metre**, so a distance in centimetres gives a result that is a hundred times too small. Convert first: $250\,\mathrm{cm} = 2.5\,\mathrm{m}$.
- **Mass instead of weight.** “I lift $2\,\mathrm{kg}$ by $3\,\mathrm{m}$, the work is $6\,\mathrm{J}$.” In $A = F \cdot s$ the force is in newtons, and mass is not a force. First $F_g = m \cdot g = 20\,\mathrm{N}$, then $A = 60\,\mathrm{J}$.
- **“I am making an effort, so I am doing work.”** Anyone who pushes against a wall or holds a heavy branch gets tired. Muscles do use energy, but the force does no work on the wall or the branch, because $s = 0$.
- **Distance that is not in the direction of the force.** “I carry a bucket of water $100\,\mathrm{m}$ on level ground, the work is weight times $100\,\mathrm{m}$.” The force of the hand points upwards and the displacement is horizontal, so this work is zero. Only the distance in the direction of the force counts.
- **Wrong unit.** “The work is $120\,\mathrm{N}$.” The newton is the unit of force. Work is force times distance, so $\mathrm{N} \cdot \mathrm{m} = \mathrm{J}$.

## Povzetek

- A force does work when it moves an object in its own direction.
- For a constant force in the direction of motion: $A = F \cdot s$; rearranged $F = A/s$, $s = A/F$.
- The unit is the joule: $1\,\mathrm{J} = 1\,\mathrm{N} \cdot 1\,\mathrm{m}$; $1\,\mathrm{kJ} = 1000\,\mathrm{J}$.
- Work is zero if $s = 0$ or if the force is perpendicular to the motion.
- In steady lifting: $F_g = m \cdot g$ and $s = h$, so $A = m \cdot g \cdot h$.
- Before calculating, convert to $\mathrm{N}$, $\mathrm{m}$ and $\mathrm{kg}$.

## Drugače: Korak za korakom s številkami

A recipe:

1. Write down the data and convert them to $\mathrm{N}$, $\mathrm{m}$ and $\mathrm{kg}$.
2. Check whether the force points in the direction of motion. If it is perpendicular or the object does not move, then $A = 0$.
3. If the mass is given, calculate the weight: $F_g = m \cdot g$.
4. Use $A = F \cdot s$ (or rearranged $F = \dfrac{A}{s}$, $s = \dfrac{A}{F}$).
5. Write the result in $\mathrm{J}$ (or $\mathrm{kJ}$).

Examples in which one quantity changes at a time:

| $F$ [N] | $s$ [m] | $A$ [J] |
|---|---|---|
| 10 | 2 | 20 |
| 10 | 4 | 40 |
| 20 | 4 | 80 |
| 40 | 0.5 | 20 |

From the first row to the second the distance doubles and the work doubles. From the second to the third the force doubles and so does the work again. In the last row the force is four times larger than in the first, but the distance is four times shorter, so the work is the same as in the first.

## Drugače: Kot zgodba

A hailstone is born high up in a storm cloud. A strong updraught, wind that blows upwards, carries it higher and higher. The force of the wind points upwards and the hailstone rises upwards: the wind is doing work.

When the hailstone gets too heavy, the updraught can no longer carry it. The hailstone falls towards the ground. Now the weight does the work, because it points downwards, in the direction of the fall.

The hailstone lands on a lettuce leaf. The leaf holds it with an upward force, but the hailstone is no longer moving. The distance is zero, so the leaf does no work, even though it is holding the hailstone all the time.

Then wind blows along the ground and rolls the hailstone $1\,\mathrm{m}$ across the garden. The force of the wind and the displacement are both horizontal: the wind is doing work again. In every part of the story the answer is the same: there is work where an object moves in the direction of the force.

## Drugače: Bolj natančno

We can write the joule in terms of base units. Since $1\,\mathrm{N} = 1\,\mathrm{kg \cdot m/s^2}$, we have $1\,\mathrm{J} = 1\,\mathrm{N \cdot m} = 1\,\mathrm{kg \cdot m^2/s^2}$.

The formula $A = F \cdot s$ holds when the force is constant and points in the direction of motion. If the force makes an angle with the direction of motion, only its part in the direction of the displacement does work (the simulation shows this). If the force points against the motion, such as air resistance on a falling hailstone, it does **negative** work: it slows the object down. If the force changes along the path, the work is the area under the graph of force against distance. For a constant force this shape is a rectangle with sides $F$ and $s$.

## Preveri se

? Which statement about the unit of work is true?
- We measure work in newtons because it is done by a force.
~ The newton is the unit of force. Work is force times distance, so the unit is $\mathrm{N} \cdot \mathrm{m}$, which is the joule.
+ $1\,\mathrm{J}$ is the work done by a force of $1\,\mathrm{N}$ that moves an object by $1\,\mathrm{m}$ in its own direction.
- $1\,\mathrm{kJ} = 100\,\mathrm{J}$
~ The prefix kilo means a thousand, as in $1\,\mathrm{km} = 1000\,\mathrm{m}$.
- $1\,\mathrm{J} = 1\,\mathrm{kg} \cdot 1\,\mathrm{m}$
~ In the rule there is a force in newtons, not a mass in kilograms. Mass is not a force.
> $A = F \cdot s$, so $1\,\mathrm{J} = 1\,\mathrm{N} \cdot 1\,\mathrm{m}$: a force of $1\,\mathrm{N}$ over a distance of $1\,\mathrm{m}$ in the direction of the force.

? A gust of wind pushes a branch across a frozen pond with a constant force of $30\,\mathrm{N}$ for $4\,\mathrm{m}$ in the direction of the wind. How much work does the wind do?
- $7.5\,\mathrm{J}$
~ You divided the force by the distance. Work is a product: $A = F \cdot s$.
- $34\,\mathrm{J}$
~ You added the force and the distance. Work grows with force and with distance at the same time, so we multiply them.
+ $120\,\mathrm{J}$
- $120\,\mathrm{N}$
~ The number is right, the unit is not. The newton is the unit of force; we measure work in joules.
> $A = F \cdot s = 30\,\mathrm{N} \cdot 4\,\mathrm{m} = 120\,\mathrm{J}$.

? Nina calculated how much work an eagle does when it steadily lifts a fish with a mass of $2\,\mathrm{kg}$ by $3\,\mathrm{m}$: “$A = 2 \cdot 3 = 6\,\mathrm{J}$.” Where is the mistake ($g = 10\,\mathrm{\frac{N}{kg}}$)?
- There is no mistake, the work is $6\,\mathrm{J}$.
~ Kilograms are not newtons. In $A = F \cdot s$ there must be a force; in lifting, it is the weight of the fish.
+ She used the mass instead of the weight. The weight is $20\,\mathrm{N}$ and the work is $60\,\mathrm{J}$.
- She should have used the height in centimetres.
~ The distance in $\mathrm{m}$ is already right. A joule is a newton times a metre; centimetres would give a wrong result.
- She should have divided the mass by the height: $2 : 3$.
~ Work is the product of force and distance, not the quotient.
> First the weight: $F_g = 2 \cdot 10 = 20\,\mathrm{N}$. Then $A = 20\,\mathrm{N} \cdot 3\,\mathrm{m} = 60\,\mathrm{J}$.

? The wind pushes boat A with a force of $100\,\mathrm{N}$ for $30\,\mathrm{m}$, and boat B with a force of $300\,\mathrm{N}$ for $10\,\mathrm{m}$. For which boat does the wind do more work?
- For boat A, because the distance is longer.
~ You are looking only at the distance. Work depends on force and distance together.
- For boat B, because the force is larger.
~ You are looking only at the force. Three times the force over a distance three times shorter gives the same work.
+ The same for both.
> $A_A = 100 \cdot 30 = 3000\,\mathrm{J}$ and $A_B = 300 \cdot 10 = 3000\,\mathrm{J}$. It is the product $F \cdot s$ that counts.

? A hiker carries a heavy backpack $2\,\mathrm{km}$ along a level forest path. How much work does the force holding the backpack up do?
- A lot, because the path is long and the backpack is heavy.
~ You are multiplying the weight by a distance that is not in the direction of the force. The force on the backpack points upwards, but the path is horizontal.
+ None, because the force is perpendicular to the direction of motion.
- None, because the hiker does not get tired.
~ The hiker does get tired, since muscles use energy. The work is zero because of the direction of the force, not because of tiredness.
> Only a force in the direction of motion does work. The force on the backpack is vertical and the displacement is horizontal, so this work is $0\,\mathrm{J}$.

:::simboli
A | work | A = F \cdot s | J | in lifting $A = F_g \cdot h$
F | force in the direction of motion | F = \dfrac{A}{s} | N
s | distance in the direction of the force | s = \dfrac{A}{F} | m
F_g | weight | F_g = m \cdot g | N
h | height of the lift or fall | | m
m | mass | | kg
g | acceleration due to gravity | | N/kg | about 10 N/kg
:::
