---
izvirnik: 1a7a8120f475
stanje: preverjeno
demo: prosti-pad
avtor: AI
---

## Zakaj se tega učimo

You are watching a live rocket launch on your phone. A speed counter runs in the corner of the screen. At ignition it shows $0\,\mathrm{m/s}$, after $1\,\text{s}$ $4\,\mathrm{m/s}$, after $2\,\text{s}$ $8\,\mathrm{m/s}$, after $3\,\text{s}$ $12\,\mathrm{m/s}$. What will the speed be after $10\,\text{s}$ if it goes on like this? And how high will the rocket be then?

The formula $v = \dfrac{s}{t}$ from uniform motion does not help here, because the speed is changing all the time. It is the same with a car that pulls away at a green light and with a stone you drop from a bridge. We need a new quantity that tells us **how fast the speed changes**: **acceleration**. With it you can predict how fast a body will be moving in a few seconds and how far it will have travelled by then.

## Razlaga

**1. Three examples.** Let us write down the speed every second for three bodies that start from rest:

| time | rocket | cyclist | stone on the Moon |
|---|---|---|---|
| $0\,\text{s}$ | $0\,\mathrm{m/s}$ | $0\,\mathrm{m/s}$ | $0\,\mathrm{m/s}$ |
| $1\,\text{s}$ | $4\,\mathrm{m/s}$ | $0.5\,\mathrm{m/s}$ | $1.6\,\mathrm{m/s}$ |
| $2\,\text{s}$ | $8\,\mathrm{m/s}$ | $1\,\mathrm{m/s}$ | $3.2\,\mathrm{m/s}$ |
| $3\,\text{s}$ | $12\,\mathrm{m/s}$ | $1.5\,\mathrm{m/s}$ | $4.8\,\mathrm{m/s}$ |

Compare the rows from top to bottom. For the rocket the speed increases by $4\,\mathrm{m/s}$ every second, for the cyclist by $0.5\,\mathrm{m/s}$, for the stone by $1.6\,\mathrm{m/s}$. Each body has its own constant “increase in speed per second”.

**2. A name for the pattern.** Motion in which the speed increases is **accelerated motion**. When the speed increases by the same amount every second, the motion is **uniformly accelerated**. The increase in speed in one second is the **acceleration** $a$. If the speed decreases, for example in braking, the motion is **decelerated**; here we calculate only speeding up.

We calculate acceleration as the change in speed divided by the time in which it happened:

$$a = \frac{\Delta v}{\Delta t}$$

The sign $\Delta$ (delta) means “change”: $\Delta v = v - v_0$ is the final speed minus the initial speed, and $\Delta t$ is the elapsed time. The unit is $\dfrac{\mathrm{m/s}}{\mathrm{s}}$, which we write as $\mathrm{m/s^2}$. So the rocket has an acceleration of $4\,\mathrm{m/s^2}$: its speed increases by $4\,\mathrm{m/s}$ every second.

**3. Speed after a time $t$.** In the table the speed is always the acceleration multiplied by the time: after $3\,\text{s}$ the rocket has $4 \cdot 3 = 12\,\mathrm{m/s}$. For a body that starts from rest ($v_0 = 0$):

$$v = a \cdot t$$

:::premisli
What is the speed of the rocket from the introduction after $10\,\text{s}$ if the acceleration stays the same? Predict before you calculate.
---
$40\,\mathrm{m/s}$. Every second $4\,\mathrm{m/s}$ is added, so in ten seconds $10 \cdot 4\,\mathrm{m/s} = 40\,\mathrm{m/s}$.
:::

**4. Distance from the graph.** In uniform motion you learned that the distance equals the area under the graph $v(t)$. Now the graph $v(t)$ is a straight line rising from the origin. Under it, up to the time $t$, lies a right-angled triangle: its base is the time $t$, its height the final speed $v = a \cdot t$. The area of a triangle is half the product of the base and the height, so half of $t \cdot a t = a t^2$:

$$s = \frac{a \cdot t^2}{2}$$

For the rocket: after $1\,\text{s}$, $s = 2\,\text{m}$; after $2\,\text{s}$, $8\,\text{m}$; after $3\,\text{s}$, $18\,\text{m}$. The distance does not increase in proportion to the time. So how does it increase?

:::premisli
The time doubles from $2\,\text{s}$ to $4\,\text{s}$. How many times further does the rocket travel? Why not twice as far?
---
Four times: $s = \dfrac{4 \cdot 4^2}{2} = 32\,\text{m}$ instead of $8\,\text{m}$. In twice the time the final speed is also twice as large, so the triangle under the graph grows in both directions: twice as wide and twice as high, and four times the area.
:::

So the distance grows with the **square of the time**: twice the time means four times the distance.

In the simulation “Accelerated motion and graphs” below, set the initial speed to $0$ and the acceleration to $2\,\mathrm{m/s^2}$, choose the graph $v(t)$ and press “Drive”. Notice: the graph $v(t)$ is a straight line from the origin, while the dots showing the position of the car every second are further and further apart.

**5. Falling without air.** A body that you let go of falls with uniform acceleration if air resistance can be neglected. This kind of falling is called **free fall**; you will learn about it in more detail in Year 9 of primary school. Its acceleration is $g$, the same $g$ that you know from weight: on Earth $9.81\,\mathrm{N/kg} = 9.81\,\mathrm{m/s^2}$, often rounded to $10\,\mathrm{m/s^2}$ in exercises. On the Moon $g$ is approximately $1.6\,\mathrm{m/s^2}$, on Mars approximately $3.7\,\mathrm{m/s^2}$. In the formulas we substitute $g$ for $a$.

## Rešeni primeri

### Example 1: calculating acceleration

A car goes from rest to a speed of $20\,\mathrm{m/s}$ in $5\,\text{s}$. What is the acceleration?

**Podatki:** $v_0 = 0$ (from rest), $v = 20\,\mathrm{m/s}$, $\Delta t = 5\,\text{s}$
**Iščemo:** the acceleration $a$

:::formula
$a = \dfrac{\Delta v}{\Delta t}$, where $\Delta v = v - v_0$
:::

**Rešitev:**

1. The speed changed from $0$ to $20\,\mathrm{m/s}$, so $\Delta v = 20\,\mathrm{m/s}$.
2. The time of the change is $\Delta t = 5\,\text{s}$.
3. We use the definition of acceleration: $a = \dfrac{\Delta v}{\Delta t} = \dfrac{20\,\mathrm{m/s}}{5\,\text{s}} = 4\,\mathrm{m/s^2}$.
4. Does it make sense? Every second the speed increases by $4\,\mathrm{m/s}$. After $5$ seconds this is $5 \cdot 4 = 20\,\mathrm{m/s}$. ✓
5. Answer: the acceleration of the car is $4\,\mathrm{m/s^2}$.

### Example 2: speed and distance

A cyclist accelerates from rest with an acceleration of $0.5\,\mathrm{m/s^2}$. What is his speed and what distance does he cover in $8\,\text{s}$?

**Podatki:** $v_0 = 0$ (from rest), $a = 0.5\,\mathrm{m/s^2}$, $t = 8\,\text{s}$
**Iščemo:** the speed $v$ and the distance $s$ after $8\,\text{s}$

:::formula
$v = a \cdot t$, $s = \dfrac{a \cdot t^2}{2}$
:::

**Rešitev:**

1. **Speed.** He started from rest, so $v = a \cdot t = 0.5 \cdot 8 = 4\,\mathrm{m/s}$.
2. **Distance.** $s = \dfrac{a t^2}{2} = \dfrac{0.5 \cdot 8^2}{2} = \dfrac{0.5 \cdot 64}{2} = \dfrac{32}{2} = 16\,\text{m}$.
3. **We check.** The speed increased from $0$ to $4\,\mathrm{m/s}$, so the average speed was $\dfrac{0 + 4}{2} = 2\,\mathrm{m/s}$. The distance is $2 \cdot 8 = 16\,\text{m}$. ✓
4. **Answer.** After $8\,\text{s}$ he has a speed of $4\,\mathrm{m/s}$ and covers $16\,\text{m}$.

### Example 3: a stone into a lunar crater

A stone breaks off the rim of a crater on the Moon and falls $20\,\text{m}$ down to the bottom. How long does it fall and at what speed does it hit the bottom? Compare this with a fall from the same height on Earth ($g = 10\,\mathrm{m/s^2}$, neglect air resistance). On the Moon $g = 1.6\,\mathrm{m/s^2}$.

**Podatki:** height $s = 20\,\text{m}$, $v_0 = 0$ (the stone breaks off and starts falling from rest); a) Earth $g = 10\,\mathrm{m/s^2}$, b) Moon $g = 1.6\,\mathrm{m/s^2}$; we neglect air resistance (the Moon has no air)
**Iščemo:** the time of fall $t$ and the speed at the ground $v$ on Earth and on the Moon

:::formula
$s = \dfrac{g \cdot t^2}{2}$, hence $t^2 = \dfrac{2s}{g}$; then $v = g \cdot t$
:::

**Rešitev:**

1. **We rearrange the formula for distance.** From $s = \dfrac{g t^2}{2}$ it follows that $t^2 = \dfrac{2s}{g}$. We do this because we know the distance and are looking for the time.
2. **(a) Earth.** $t^2 = \dfrac{2 \cdot 20}{10} = 4$, so $t = \sqrt{4} = 2\,\text{s}$. Speed at the ground: $v = g t = 10 \cdot 2 = 20\,\mathrm{m/s}$.
3. **(b) Moon.** $t^2 = \dfrac{2 \cdot 20}{1.6} = \dfrac{40}{1.6} = 25$, so $t = \sqrt{25} = 5\,\text{s}$. Speed at the ground: $v = g t = 1.6 \cdot 5 = 8\,\mathrm{m/s}$.
4. **Answer.** On the Moon the stone falls for $5\,\text{s}$ and hits the bottom at a speed of $8\,\mathrm{m/s}$. On Earth it would fall from the same height for only $2\,\text{s}$ and land at $20\,\mathrm{m/s}$. Because the acceleration on the Moon is smaller, the stone falls for longer and lands at a lower speed.

### Example 4: your turn

Let us return to the rocket from the introduction. It accelerates from rest with an acceleration of $4\,\mathrm{m/s^2}$. What is its speed after $10\,\text{s}$ and how high is it then? Assume that the acceleration is the same all the time.

**Podatki:** $v_0 = 0$, $a = 4\,\mathrm{m/s^2}$, $t = 10\,\text{s}$
**Iščemo:** the speed $v$ and the distance (height) $s$ after $10\,\text{s}$

:::formula
$v = a \cdot t$, $s = \dfrac{a \cdot t^2}{2}$
:::

**Rešitev:**

1. **Speed.** $v = a \cdot t = 4 \cdot 10 = 40\,\mathrm{m/s}$.
2. **Distance.** Square the time, multiply by the acceleration and divide by $2$. Do the calculation on paper, and only then open the solution:

:::premisli
What is $s = \dfrac{4 \cdot 10^2}{2}$?
---
$s = \dfrac{4 \cdot 100}{2} = 200\,\text{m}$. A check with the average speed: the speed increased from $0$ to $40\,\mathrm{m/s}$, on average $20\,\mathrm{m/s}$, and $20\,\mathrm{m/s} \cdot 10\,\text{s} = 200\,\text{m}$. After $10\,\text{s}$ the rocket is $200\,\text{m}$ high and flying at a speed of $40\,\mathrm{m/s}$.
:::

## Pogoste napake

- **“An acceleration of $3\,\mathrm{m/s^2}$ means a speed of $3\,\mathrm{m/s}$.”** Speed ($\mathrm{m/s}$) tells you how fast a body is moving, while acceleration ($\mathrm{m/s^2}$) tells you by how much the speed changes every second. A plane flying uniformly at $250\,\mathrm{m/s}$ has an acceleration of $0$. Check the unit of every quantity.
- **Forgetting to divide by $2$ for the distance.** Anyone who calculates $s = a \cdot t^2$ takes the rectangle under the graph $v(t)$ instead of the triangle. The distance is therefore twice too large. Correct: $s = \dfrac{a \cdot t^2}{2}$.
- **Squaring the whole product.** In the formula for distance only the time is squared: $a \cdot t^2$, not $(a \cdot t)^2$. For $a = 2\,\mathrm{m/s^2}$ and $t = 3\,\text{s}$, $a \cdot t^2 = 18$, while $(a \cdot t)^2$ is $36$.
- **“Twice the time, twice the distance.”** This is true for uniform motion. In accelerated motion the body is faster in the second half of the time, so the distance grows with the square of the time: twice the time, four times the distance.
- **“Heavier bodies fall faster.”** Without air all bodies fall with the same acceleration $g$. A feather on Earth falls slowly because of air resistance, not because of its small mass.

## Povzetek

- Acceleration tells you by how much the speed changes in one second: $a = \dfrac{\Delta v}{\Delta t}$, unit $\mathrm{m/s^2}$.
- In uniformly accelerated motion the acceleration is constant and the speed increases uniformly.
- From rest, $v = a t$ and $s = \dfrac{a t^2}{2}$.
- Falling without air (free fall) is uniformly accelerated motion with the acceleration $g$: on Earth $9.81\,\mathrm{m/s^2}$ (rounded $10\,\mathrm{m/s^2}$), on the Moon $1.6\,\mathrm{m/s^2}$, on Mars $3.7\,\mathrm{m/s^2}$.
- If the time is twice as long, the distance is four times as long.

## Drugače: Korak za korakom s številkami

A car at traffic lights pulls away from rest with an acceleration of $a = 2\,\mathrm{m/s^2}$. Speed and distance every second:

| time $t$ (s) | speed $v = a t$ (m/s) | distance $s = \dfrac{a t^2}{2}$ (m) |
|---|---|---|
| 0 | 0 | 0 |
| 1 | 2 | 1 |
| 2 | 4 | 4 |
| 3 | 6 | 9 |
| 4 | 8 | 16 |

What do you notice?

1. The speed increases by $2\,\mathrm{m/s}$ every second, that is, uniformly.
2. The distance grows faster and faster: $1,\ 4,\ 9,\ 16$ are the squares of the numbers $1,\ 2,\ 3,\ 4$. This is because for $a = 2\,\mathrm{m/s^2}$ the two in the numerator and the two in the denominator of the formula $\dfrac{a t^2}{2}$ cancel, so the distance in metres is simply the square of the time in seconds.
3. In each successive second the body travels further: in the 1st second $1\,\text{m}$, in the 2nd second $4 - 1 = 3\,\text{m}$, in the 3rd second $9 - 4 = 5\,\text{m}$, in the 4th second $16 - 9 = 7\,\text{m}$.

A recipe for a problem:

1. Write down the known data ($a$, $t$, or $v$, or $s$) and check the units.
2. If you are looking for the speed, use $v = a t$.
3. If you are looking for the distance, use $s = \dfrac{a t^2}{2}$.
4. If you are looking for the acceleration, use $a = \dfrac{\Delta v}{\Delta t}$.
5. Check that the result makes sense (e.g. the speed is not suddenly $1000\,\mathrm{m/s}$ for a cyclist).

## Drugače: Kot zgodba

About four hundred years ago Galileo Galilei claimed something that contradicted the belief of the time that heavier bodies fall faster: if there were no air, a feather and a hammer would fall equally fast. He could not show this on Earth, because the air slows the feather down.

In 1971, during the Apollo 15 mission, the astronaut David Scott stood on the Moon, where there is no air. In front of the camera he held a geological hammer in one hand and a falcon feather in the other. He let go of them at the same time. The television footage shows that they fell side by side and hit the dust at the same time.

What was happening during the fall? On the Moon the speed of every body increases by $1.6\,\mathrm{m/s}$ every second, regardless of its mass. The hammer and the feather started from rest and had the same acceleration all the time, so at every moment they had the same speed and had travelled the same distance. Galileo was right.

In the simulation “Free fall on the Earth, the Moon and Mars” below, drop a ball from a height of $20\,\text{m}$ first on Earth, then on the Moon. Notice that on the Moon it falls for approximately $5\,\text{s}$, but on Earth only for approximately $2\,\text{s}$, just as in example 3.

## Drugače: Bolj natančno

Why is the distance equal to $s = \dfrac{a t^2}{2}$?

In motion from rest the speed increases from $0$ to $v = a t$. Because it increases uniformly, the **average speed** is the midpoint between the initial and the final speed:

$$v_{\text{avg}} = \frac{0 + a t}{2} = \frac{a t}{2}$$

The distance equals the average speed multiplied by the time:

$$s = v_{\text{avg}} \cdot t = \frac{a t}{2} \cdot t = \frac{a t^2}{2}$$

This derivation holds only for uniformly accelerated motion, where the average speed lies exactly in the middle between the initial and the final speed. For motion with changing acceleration we cannot calculate this way.

But what if the body does not start from rest but already has an initial speed $v_0$? Then the speed is $v = v_0 + a \cdot t$ and the distance is $s = v_0 \cdot t + \dfrac{a \cdot t^2}{2}$. The first part is the distance the body would travel uniformly, the second is the addition due to the acceleration. In the simulation below you can try this out with the initial speed slider.

## Preveri se

? Which table of speeds (in $\mathrm{m/s}$, every second from $t = 0$) shows uniformly accelerated motion from rest?
- $3,\ 3,\ 3,\ 3$
~ The speed does not change: this is uniform motion, the acceleration is $0$.
- $0,\ 1,\ 4,\ 9$
~ The increases are $1$, $3$, $5$, which are not equal. This is how the distance increases in accelerated motion, not the speed.
+ $0,\ 3,\ 6,\ 9$
- $0,\ 2,\ 3,\ 7$
~ The speed does increase, but by a different amount every second, so the acceleration is not constant.
> In uniformly accelerated motion the speed increases by the same amount every second, here by $3\,\mathrm{m/s}$. It starts at $0$, so from rest; the acceleration is $3\,\mathrm{m/s^2}$.

? Why did the hammer and the feather land at the same time on the Moon, while on Earth a feather falls much more slowly?
- Because there is no gravity on the Moon and both bodies float equally slowly.
~ There is gravity on the Moon, only weaker: $g$ is $1.6\,\mathrm{m/s^2}$. Without it the bodies would not fall at all.
+ Because there is no air on the Moon; without air resistance both bodies have the same acceleration $g$.
- Because on the Moon the hammer is lighter but the feather is not.
~ The weight of both bodies decreases equally on the Moon, by a factor of six. The difference on Earth is due to air, not weight.
- Because heavier bodies fall faster only on Earth.
~ On Earth too they would fall equally without air. The feather is slowed down by air resistance, not by its small mass.
> Without air all bodies fall with the same acceleration. On Earth air resistance slows a feather down a lot, on the Moon there is no air.

? A cart accelerates uniformly from rest and covers $20\,\text{m}$ in $4\,\text{s}$. Approximately what distance does it cover in $8\,\text{s}$?
- approximately $40\,\text{m}$
~ Twice the time, twice the distance is true only for uniform motion. Here the cart is faster in the second four seconds.
+ approximately $80\,\text{m}$
- approximately $160\,\text{m}$
~ The distance grows with the square of the time: $2^2 = 4$, not $2^3 = 8$.
> The distance is proportional to $t^2$. The time is twice as long, so the distance is $2^2 = 4$ times as long: $4 \cdot 20\,\text{m} = 80\,\text{m}$.

? A rocket reaches a speed of $60\,\mathrm{m/s}$ from rest in $15\,\text{s}$. What is its acceleration if it is constant?
- $900\,\mathrm{m/s^2}$
~ This is the product $60 \cdot 15$. Acceleration is the change in speed **divided** by the time.
- $0.25\,\mathrm{m/s^2}$
~ This is $\dfrac{15}{60}$: time divided by speed. The speed must be in the numerator.
+ $4\,\mathrm{m/s^2}$
- $60\,\mathrm{m/s^2}$
~ This is the final speed, not the acceleration. Acceleration tells you by how much the speed changes in one second, so you divide the change in speed by the time.
> $a = \dfrac{\Delta v}{\Delta t} = \dfrac{60\,\mathrm{m/s}}{15\,\text{s}} = 4\,\mathrm{m/s^2}$.

? A rover on Mars ($g = 3.7\,\mathrm{m/s^2}$) photographs a stone that falls from the top of a cliff to the ground in $4\,\text{s}$. How high is the cliff? Mars has very thin air, so neglect the resistance.
- $14.8\,\text{m}$
~ This is $g \cdot t$, the speed at the ground in $\mathrm{m/s}$, not the distance.
- $59.2\,\text{m}$
~ This is $g \cdot t^2$ without dividing by $2$: a rectangle instead of a triangle under the graph $v(t)$.
+ $29.6\,\text{m}$
- $7.4\,\text{m}$
~ This is $\dfrac{g \cdot t}{2}$: the time is not squared.
> $s = \dfrac{g \cdot t^2}{2} = \dfrac{3.7 \cdot 16}{2} = 29.6\,\text{m}$.

:::simboli
a | acceleration | a = \dfrac{\Delta v}{\Delta t} | m/s^2 | increase in speed in one second
v | speed | v = a \cdot t | m/s | when falling $v = g \cdot t$
v_0 | initial speed | | m/s | from rest $v_0 = 0$
\Delta v | change in speed | \Delta v = v - v_0 | m/s
\Delta t | time in which the speed changes | | s
v_{\text{avg}} | average speed | v_{\text{avg}} = \frac{a t}{2} | m/s | holds for motion from rest
t | time | | s
s | distance | s = \dfrac{a \cdot t^2}{2} | m | holds for motion from rest
g | gravitational acceleration | | m/s^2 | the same $g$ as for weight; Earth $9.81\,\mathrm{m/s^2}$, Moon $1.6\,\mathrm{m/s^2}$
:::
