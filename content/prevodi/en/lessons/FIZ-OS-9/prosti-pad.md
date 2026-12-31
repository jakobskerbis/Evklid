---
izvirnik: 5b3418e1058f
stanje: preverjeno
demo: prosti-pad
avtor: AI
---

## Zakaj se tega učimo

An experiment for two; all you need is a ruler. A friend holds the ruler vertically with the zero at the bottom. You open your thumb and index finger at the zero mark without touching the ruler. Your friend drops it without warning, and you grip it as fast as you can. You read off how many centimetres slipped through your fingers. For most people it is about $20\,\mathrm{cm}$.

From these centimetres you can calculate your reaction time, even though you have no stopwatch. The ruler always falls according to the same rule. Once you know the rule, you can get the time from the length of the fall and the length from the time.

The same rule tells you why the area under scaffolding is fenced off and why the workers below wear helmets: a nail that slips from a height of $20\,\mathrm{m}$ has the speed of a car when it reaches the ground.

## Razlaga

**1. What free fall is.** Free fall is the motion of a body under the influence of its weight alone, without other forces. On Earth, air resistance always acts as well. For dense, small bodies (a stone, a brick, a nail) it is so small over a few metres that we can neglect it. A feather or a sheet of paper, however, is noticeably slowed by the air, so they fall slowly. A body in free fall falls vertically downwards, in the direction that a bricklayer checks with a **plumb line** (a weight hanging freely on a string).

*Preveri:* is the fall of a dry leaf free fall? *(No, air resistance acts on it noticeably.)*

**2. Acceleration.** A dropped brick does not move uniformly: its speed increases with time. **Acceleration** tells you by how much the velocity changes in one second. In free fall the acceleration is the same all the time. We call it the **gravitational acceleration** and denote it by $g$. On Earth it is

$$g \approx 9.8\,\mathrm{\frac{m}{s^2}}$$

Every second the speed of a falling body increases by about $9.8\,\mathrm{\frac{m}{s}}$. This is the same $g$ as in $F_g = m \cdot g$, since $1\,\mathrm{\frac{N}{kg}} = 1\,\mathrm{\frac{m}{s^2}}$. For easier calculation we often take $g \approx 10\,\mathrm{\frac{m}{s^2}}$. When a problem does not say otherwise, we use $9.8\,\mathrm{\frac{m}{s^2}}$.

*Preveri:* by how much does the speed of a falling body increase in half a second? *(By $4.9\,\mathrm{\frac{m}{s}}$.)*

:::premisli
From scaffolding, a bricklayer drops at the same time a bucket full of mortar and an empty bucket of the same shape, which is ten times lighter. We neglect air resistance. What do you predict: which bucket hits the ground first?
---
They land at the same time. The weight acting on the full bucket is ten times greater, but its mass is also ten times greater, so by $a = F/m$ the acceleration of both is the same.
:::

**3. All bodies fall equally.** Without air resistance, a heavy body and a light one fall with the same acceleration $g$. The Earth does pull a body that is twice as heavy with twice the force. But twice the mass is also twice as hard to accelerate, so by $a = F/m$ the acceleration is the same.

*Preveri:* a brick and a nail fall off the scaffolding at the same time. Which has the higher speed after $1\,\mathrm{s}$? *(Neither, both have $9.8\,\mathrm{\frac{m}{s}}$.)*

**4. Speed.** We drop the body, so its initial speed is $0$. Every second it gains a speed of $g$, so after a time $t$

$$v = g\,t$$

*Preveri:* after what time does a dropped brick have a speed of $19.6\,\mathrm{\frac{m}{s}}$? *(After $2\,\mathrm{s}$.)*

**5. Distance (height of the fall).** The speed increases uniformly from $0$ to $g\,t$. The average speed is therefore half of the final speed, $\dfrac{g\,t}{2}$. The distance is the average speed times the time, $h = \dfrac{g\,t}{2} \cdot t$, so

$$h = \frac{1}{2}\,g\,t^2$$

:::premisli
With $g \approx 10\,\mathrm{\frac{m}{s^2}}$ a stone falls $5\,\mathrm{m}$ in the first second. How far does it fall in the first two seconds: $10\,\mathrm{m}$ or more? Why?
---
More, $20\,\mathrm{m}$: $h = \frac{1}{2} \cdot 10 \cdot 2^2 = 20\,\mathrm{m}$. In the second second the stone is already faster, so it covers a longer distance than in the first.
:::

A table for $g = 10\,\mathrm{\frac{m}{s^2}}$:

| $t$ [s] | $v$ [m/s] | $h$ [m] |
|---|---|---|
| 0 | 0 | 0 |
| 1 | 10 | 5 |
| 2 | 20 | 20 |
| 3 | 30 | 45 |
| 4 | 40 | 80 |

The speed increases uniformly, the distance with the **square** of the time: twice the time means four times the distance.

*Preveri:* how far does a stone fall in $5\,\mathrm{s}$ if $g = 10\,\mathrm{\frac{m}{s^2}}$? *(It falls $125\,\mathrm{m}$.)*

**6. Other celestial bodies.** The gravitational acceleration depends on the celestial body. On the Moon it is about $1.6\,\mathrm{\frac{m}{s^2}}$, on Mars about $3.7\,\mathrm{\frac{m}{s^2}}$. The formulas stay the same, only $g$ changes.

In the simulation below, “Free fall on the Earth, the Moon and Mars”, set the height to $20\,\mathrm{m}$ and drop the ball first on the Earth, then on the Moon. Notice: on the Earth it falls for about $2\,\mathrm{s}$, on the Moon for about $5\,\mathrm{s}$, because $g$ is smaller there.

## Rešeni primeri

### Example 1: a brick from the scaffolding (easier)

A brick slips from a bricklayer's hands on the scaffolding. What is its speed after falling for $1.5\,\mathrm{s}$? We neglect air resistance.

**Podatki:** $t = 1.5\,\mathrm{s}$, initial speed $v_0 = 0$ (the brick slips), $g = 9.8\,\mathrm{\frac{m}{s^2}}$
**Iščemo:** the speed $v$ after $1.5\,\mathrm{s}$

:::formula
Speed in free fall from rest: $v = g\,t$
:::

**Rešitev:**

1. The brick starts from rest, so $v = g\,t$ holds.
2. Substitute: $v = 9.8 \cdot 1.5 = 14.7\,\mathrm{\frac{m}{s}}$.
3. Does it make sense? In one second it gains $9.8\,\mathrm{\frac{m}{s}}$, in half a second another half of that, $4.9\,\mathrm{\frac{m}{s}}$. ✓
4. Answer: after $1.5\,\mathrm{s}$ the brick has a speed of $14.7\,\mathrm{\frac{m}{s}}$.

### Example 2: the depth of a shaft

A new building does not have its lift yet. A worker drops a nut into the empty shaft and hears it hit the bottom after $2\,\mathrm{s}$. How deep is the shaft? We neglect the travel time of the sound and air resistance.

**Podatki:** $t = 2\,\mathrm{s}$, $v_0 = 0$ (the nut is dropped), $g = 9.8\,\mathrm{\frac{m}{s^2}}$
**Iščemo:** the depth of the shaft $h$

:::formula
Distance in free fall from rest: $h = \dfrac{1}{2}\,g\,t^2$
:::

**Rešitev:**

1. The time is given and we are looking for the distance, so we use $h = \dfrac{1}{2}\,g\,t^2$.
2. First we square the time (not the product $g\,t$): $t^2 = 2^2 = 4\,\mathrm{s^2}$.
3. Substitute: $h = \dfrac{1}{2} \cdot 9.8 \cdot 4 = 19.6\,\mathrm{m}$.
4. Check using the speed: the final speed is $19.6\,\mathrm{\frac{m}{s}}$, the average speed $9.8\,\mathrm{\frac{m}{s}}$, and the distance $9.8 \cdot 2 = 19.6\,\mathrm{m}$. ✓
5. Answer: the shaft is about $19.6\,\mathrm{m}$ deep.

### Example 3: a spirit level from a height of 20 m (harder)

A worker on scaffolding at a height of $20\,\mathrm{m}$ lets a spirit level slip. How much time does a co-worker below have to move out of the way, and at what speed does the spirit level hit the ground? Take $g = 10\,\mathrm{\frac{m}{s^2}}$.

**Podatki:** $h = 20\,\mathrm{m}$, $v_0 = 0$, $g = 10\,\mathrm{\frac{m}{s^2}}$, air resistance neglected
**Iščemo:** the time of fall $t$ and the speed at the ground $v$

:::formula
From $h = \dfrac{1}{2}\,g\,t^2$ we make the time the subject: $t = \sqrt{\dfrac{2h}{g}}$, then $v = g\,t$
:::

**Rešitev:**

1. **Order.** We cannot calculate the speed without the time, so first $t$, then $v$.
2. **Time from distance.** We multiply the equation $h = \dfrac{1}{2}\,g\,t^2$ by $2$ and divide by $g$:
 $$t^2 = \frac{2h}{g} = \frac{2 \cdot 20}{10} = 4\,\mathrm{s^2}$$
3. **Square root.** We are looking for $t$, not $t^2$: $t = \sqrt{4} = 2\,\mathrm{s}$.
4. **Speed.** $v = g\,t = 10 \cdot 2 = 20\,\mathrm{\frac{m}{s}}$.
5. **Check.** $\dfrac{1}{2} \cdot 10 \cdot 2^2 = 20\,\mathrm{m}$, which is indeed the height of the scaffolding. ✓
6. **A feel for it.** $20\,\mathrm{\frac{m}{s}} = 72\,\mathrm{\frac{km}{h}}$, since $20 \cdot 3.6 = 72$. That is how fast a car travels on a regional road.

**Odgovor:** the co-worker has only $2\,\mathrm{s}$, and the spirit level hits the ground at a speed of $20\,\mathrm{\frac{m}{s}}$.

### Example 4: your turn – reaction time

Let us return to the ruler from the beginning. You caught it when it had fallen $20\,\mathrm{cm}$. What is your reaction time? Take $g = 10\,\mathrm{\frac{m}{s^2}}$.

**Podatki:** $h = 20\,\mathrm{cm} = 0.2\,\mathrm{m}$, $v_0 = 0$, $g = 10\,\mathrm{\frac{m}{s^2}}$, air resistance neglected
**Iščemo:** the time of fall $t$ (this is the reaction time)

:::formula
$t = \sqrt{\dfrac{2h}{g}}$
:::

**Rešitev:**

1. Convert the height to metres, because $g$ is in $\mathrm{\frac{m}{s^2}}$: $h = 0.2\,\mathrm{m}$.
2. Calculate the square of the time: $t^2 = \dfrac{2 \cdot 0.2}{10} = 0.04\,\mathrm{s^2}$.
3. From $t^2$ calculate the time yourself, then check:

:::premisli
What is your reaction time $t$ if $t^2 = 0.04\,\mathrm{s^2}$?
---
$t = 0.2\,\mathrm{s}$, because $0.2 \cdot 0.2 = 0.04$. Your reaction time is about two tenths of a second (with $g = 9.8\,\mathrm{\frac{m}{s^2}}$ you get $0.202\,\mathrm{s}$).
:::

## Pogoste napake

- **“A heavier body lands first.”** It seems logical, because the Earth pulls a heavier body more strongly. But a larger mass is also harder to accelerate, so the acceleration of both is $g$. Mass does not appear in $v = g\,t$ and $h = \frac{1}{2}\,g\,t^2$ at all. The differences you see between a leaf and a stone are caused by air resistance.
- **Distance proportional to time.** “In $1\,\mathrm{s}$ it falls $5\,\mathrm{m}$, so in $3\,\mathrm{s}$ it falls $15\,\mathrm{m}$.” That would be true at a constant speed, but in a fall the speed increases. The distance goes with $t^2$: in $3\,\mathrm{s}$ it falls $9$ times as far, $45\,\mathrm{m}$. Be careful with squaring too: $3^2 = 3 \cdot 3 = 9$, not $3 \cdot 2 = 6$.
- **Forgotten factor $\frac{1}{2}$.** Anyone who calculates $h = g\,t^2$ takes the final speed instead of the average and gets a distance twice as long as it should be.
- **Forgotten square root.** When you calculate the time from the height, you first get $t^2$. The result $16\,\mathrm{s^2}$ is not the time yet: you have to take the square root, $t = 4\,\mathrm{s}$.
- **Acceleration confused with speed.** “The body falls at a speed of $10\,\mathrm{\frac{m}{s}}$, so it covers $80\,\mathrm{m}$ in $8\,\mathrm{s}$.” Wrong: $g$ is not a speed, it tells you by how much the speed grows every second. Even the unit $\mathrm{\frac{m}{s^2}}$ differs from the unit of speed $\mathrm{\frac{m}{s}}$.

## Povzetek

- Free fall is motion under the influence of weight alone (we neglect air resistance).
- The gravitational acceleration on Earth is $g \approx 9.8\,\mathrm{\frac{m}{s^2}}$ (approximately $10\,\mathrm{\frac{m}{s^2}}$); on the Moon about $1.6$, on Mars about $3.7\,\mathrm{\frac{m}{s^2}}$.
- All bodies fall with the same acceleration, regardless of their mass.
- Speed: $v = g\,t$. Distance: $h = \frac{1}{2}\,g\,t^2$. Time from height: $t = \sqrt{2h/g}$.
- The speed increases uniformly, the distance with the square of the time.

## Drugače: Na sliki

Imagine a photograph of a falling brick, taken with a flash every second ($g = 10\,\mathrm{\frac{m}{s^2}}$). In the picture, next to a tape measure, you see the brick at:

$0\,\mathrm{m}$ → $5\,\mathrm{m}$ → $20\,\mathrm{m}$ → $45\,\mathrm{m}$ → $80\,\mathrm{m}$

The gaps between successive images are $5$, $15$, $25$, $35\,\mathrm{m}$. Each is $10\,\mathrm{m}$ longer than the one before, because every second the brick is $10\,\mathrm{\frac{m}{s}}$ faster. On the Moon all the images would be closer together, but the shape of the pattern would stay the same.

Also draw a graph of speed against time. You get a **line through the origin** that rises to $g\,t$. The distance is the area under this line: a triangle with base $t$ and height $g\,t$, so $\frac{1}{2}\,t \cdot g\,t = \frac{1}{2}\,g\,t^2$.

## Drugače: Bolj natančno

Acceleration is the change in velocity divided by the time in which it happened (we read $\Delta$ as “change”):

$$a = \frac{\Delta v}{\Delta t}$$

In free fall $a = g$ is constant. If we drop the body ($v_0 = 0$), the change in speed after a time $t$ is simply $v$, so $g = \dfrac{v}{t}$ or $v = g\,t$.

Why does mass not affect the acceleration? By Newton's second law $a = F/m$, and the weight is $F_g = m\,g$. So

$$a = \frac{m\,g}{m} = g$$

The mass cancels. In 1971 the astronaut David Scott demonstrated this on the Moon, where there is no air: he dropped a hammer and a falcon feather at the same time, and both landed at the same time.

Even on Earth $g$ is not exactly the same everywhere: at the equator it is about $9.78\,\mathrm{\frac{m}{s^2}}$, at the poles about $9.83\,\mathrm{\frac{m}{s^2}}$. For school calculations these differences are negligible.

Air resistance increases with speed. In a long fall (a parachutist before the parachute opens) it can balance the weight. Then the resultant is zero, the body no longer accelerates and falls at an almost constant speed. That is no longer free fall.

## Preveri se

? A stone falls off scaffolding ($g = 10\,\mathrm{\frac{m}{s^2}}$, no air resistance). Which sequence of speeds after $0$, $1$, $2$ and $3\,\mathrm{s}$ matches free fall?
- $0$, $10$, $10$, $10\,\mathrm{\frac{m}{s}}$
~ You think that the body immediately reaches a constant speed $g$. But acceleration tells you that the speed keeps growing every second.
- $0$, $5$, $20$, $45\,\mathrm{\frac{m}{s}}$
~ These are distances in metres ($h = 5\,t^2$), not speeds.
+ $0$, $10$, $20$, $30\,\mathrm{\frac{m}{s}}$
- $0$, $10$, $40$, $90\,\mathrm{\frac{m}{s}}$
~ You squared the time for the speed as well. The square appears only in the distance; the speed $v = g\,t$ increases uniformly.
> The speed is $v = g\,t$: every second it grows by $10\,\mathrm{\frac{m}{s}}$, so $0$, $10$, $20$, $30\,\mathrm{\frac{m}{s}}$.

? A roofer drops a hammer ($1\,\mathrm{kg}$) and a nail ($5\,\mathrm{g}$) from a roof at the same time. We neglect air resistance. What happens and why?
- The hammer lands first, because the Earth pulls it with a greater force.
~ The force on the hammer is indeed greater, but the hammer also has a greater mass that has to be accelerated. The acceleration $a = F/m$ is the same for both.
- They land at the same time, because the same weight acts on them.
~ The weights are not equal: the hammer is $200$ times heavier than the nail. It is the accelerations that are equal, not the forces.
+ They land at the same time, because the hammer's mass is as many times greater as its weight, so the acceleration of both is $g$.
- The nail lands first, because it is lighter and accelerates faster.
~ A lighter body does not accelerate faster: it has a smaller mass, but also a smaller force. Without air resistance, mass does not affect the acceleration.
> By $a = F/m$ and $F_g = m\,g$ we have $a = g$ for every body. The greater weight of the hammer is balanced by its greater mass.

? A nail slips off the gutter of a house about $5\,\mathrm{m}$ high. Estimate how long it falls ($g \approx 10\,\mathrm{\frac{m}{s^2}}$).
- about $0.1\,\mathrm{s}$
~ Too short: in $0.1\,\mathrm{s}$ a body falls only $5\,\mathrm{cm}$.
- about $0.5\,\mathrm{s}$
~ You divided the height by $g$ ($5 : 10$), as if $g$ were a speed. The correct relation is $t^2 = \frac{2h}{g}$.
+ about $1\,\mathrm{s}$
- about $5\,\mathrm{s}$
~ You think that the nail falls slowly and uniformly. In $5\,\mathrm{s}$ it would fall as much as $125\,\mathrm{m}$.
> $t^2 = \dfrac{2h}{g} = \dfrac{2 \cdot 5}{10} = 1\,\mathrm{s^2}$, so $t \approx 1\,\mathrm{s}$. The table says the same: in the first second a body falls $5\,\mathrm{m}$.

? A brick hits the ground at a speed of $15\,\mathrm{\frac{m}{s}}$. How long was it falling? Take $g = 10\,\mathrm{\frac{m}{s^2}}$ and neglect air resistance.
- $150\,\mathrm{s}$
~ You multiplied the speed by $g$. From $v = g\,t$ you get the time by dividing: $t = v/g$.
- $0.67\,\mathrm{s}$
~ You divided in the wrong order ($10 : 15$). The time is $t = v/g$, not $g/v$.
- $3\,\mathrm{s}$
~ You used half of $g$, as for the distance. The factor $\frac{1}{2}$ appears only in $h = \frac{1}{2}\,g\,t^2$, the speed is $v = g\,t$.
+ $1.5\,\mathrm{s}$
> From $v = g\,t$ it follows that $t = \dfrac{v}{g} = \dfrac{15}{10} = 1.5\,\mathrm{s}$.

? An astronaut on the Moon ($g \approx 1.6\,\mathrm{\frac{m}{s^2}}$) drops a spanner from a height of $0.8\,\mathrm{m}$. How long does it fall?
- $0.4\,\mathrm{s}$
~ You calculated with the Earth's $g \approx 10\,\mathrm{\frac{m}{s^2}}$. The formula is the same, but $g$ is smaller on the Moon.
- $0.5\,\mathrm{s}$
~ You divided the height by $g$ ($0.8 : 1.6$). The correct relation is $t^2 = \frac{2h}{g}$, followed by the square root.
+ $1\,\mathrm{s}$
- $0.71\,\mathrm{s}$
~ You forgot the factor $\frac{1}{2}$: from $0.8 = 1.6\,t^2$ you get $t^2 = 0.5\,\mathrm{s^2}$. The correct relation is $h = \frac{1}{2}\,g\,t^2$.
> $t^2 = \dfrac{2h}{g} = \dfrac{2 \cdot 0.8}{1.6} = 1\,\mathrm{s^2}$, so $t = 1\,\mathrm{s}$. On Earth the spanner would fall for only about $0.4\,\mathrm{s}$.

:::simboli
g | gravitational acceleration | | m/s^2 | on Earth about 9.8 m/s², often 10 m/s² in calculations
v | speed | v = g\,t | m/s | holds if the body is dropped ($v_0 = 0$)
t | time of fall | t = \sqrt{\dfrac{2h}{g}} | s
h | height of the fall (distance covered) | h = \dfrac{1}{2}\,g\,t^2 | m
a | acceleration | a = \frac{\Delta v}{\Delta t} | m/s^2 | in free fall $a = g$
\Delta v | change in speed | | m/s
\Delta t | time in which the speed changes | | s
m | mass | | kg | the acceleration does not depend on the mass
F_g | weight | F_g = m\,g | N
:::
