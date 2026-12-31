---
izvirnik: d097a054ddae
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First a puzzle, without calculating. Two peas are lying on a kitchen table $0.80\,\mathrm{m}$ high. You flick the first one over the edge with your finger so that it flies off horizontally. At the same moment you simply drop the second one from the edge. Which one hits the floor first?

A) The dropped one, because its path is shorter.
B) The flicked one, because it is faster.
C) Both at the same time.

Decide before you read on.

The correct answer is C: both land after approximately $0.40\,\mathrm{s}$. The flicked pea does travel a longer path, but it falls downwards in exactly the same way as the dropped one. The horizontal motion does not affect the falling. This is the key to all problems about projectile motion: you split motion in a plane into two simple motions that you already know, and put them back together at the end. In competitions this idea is the basis of problems about range, height, hitting a target and throws from a height.

## Razlaga

**1. What you already know: vertical throw.** You throw a body straight up with an initial velocity $v_0$. Because only its weight acts on it (we ignore air resistance), it has an acceleration $g = 9.81\,\mathrm{m/s^2}$ downwards all the time. Its velocity decreases uniformly:

$$v_y = v_0 - g t$$

At the highest point the body stops for an instant, so it gets there after a time $\dfrac{v_0}{g}$ and rises to a height $\dfrac{v_0^2}{2g}$.

**2. What is new: a horizontal direction too.** In projectile motion a body has a horizontal velocity in addition to the vertical one. There is no force in the horizontal direction, so the horizontal velocity stays the same all the time. You treat the two directions separately; they are linked only by the common time $t$:

| | horizontal ($x$) | vertical ($y$) |
|---|---|---|
| acceleration | $0$ | $g$ downwards |
| velocity | $v_{0x}$, constant | $v_{0y} - g t$ |
| position | $v_{0x} t$ | $v_{0y} t - \frac{g t^2}{2}$ |

The $y$ column is the vertical throw you already know. The $x$ column is uniform motion. The only new thing is the table that puts them side by side.

$$x = v_{0x} t$$

$$y = v_{0y} t - \frac{g t^2}{2}$$

**3. Resolving the initial velocity.** You resolve the initial velocity $v_0$ at an angle $\alpha$ above the horizontal into components:

$$v_{0x} = v_0 \cos\alpha$$

$$v_{0y} = v_0 \sin\alpha$$

:::risba skica
opis: The initial velocity vector v₀ points obliquely upwards at an angle α above the horizontal. It is resolved into a horizontal component v₀ₓ = v₀ cos α, which points to the right, and a vertical component v₀ᵧ = v₀ sin α, which points upwards. The components are the two shorter sides of a right-angled triangle, and v₀ is its hypotenuse.
območje: 0; 0 .. 9; 4,5
enota: 34
puščica: 1; 0,6 -> 5; 3,6 | v_0 | nad levo | modra debelo
puščica: 1; 0,6 -> 5; 0,6 | v_{0x} = v_0 cos α | pod | oranžna
puščica: 5; 0,6 -> 5; 3,6 | v_{0y} = v_0 sin α | desno | zelena
pravikot: 5; 0,6 | 1; 0,6 | 5; 3,6
napis: 1,9; 0,9 | α | desno
:::

The cosine belongs to the horizontal component, because it is adjacent to the angle $\alpha$.

**4. The highest point.** Here the vertical velocity is zero, just as in a vertical throw. So everything from the first step holds, except that you write $v_{0y}$ instead of $v_0$:

$$t_v = \frac{v_0 \sin\alpha}{g}$$

$$H = \frac{v_0^2 \sin^2\alpha}{2g}$$

:::premisli
In a vertical throw the body has zero velocity at the highest point. What is the velocity at the highest point in projectile motion? Where on the path is the body slowest? Make a prediction, then read on.
---
It is not zero. Only the vertical component is zero; the horizontal one is still $v_0 \cos\alpha$, because it does not change during the flight. This is also the smallest speed on the whole path.
:::

**5. Time of flight and range.** If the body lands at the same height from which it was thrown, the path is symmetrical: the way down takes as long as the way up. So the time of flight is

$$t_l = \frac{2 v_0 \sin\alpha}{g}$$

In this time the body moves horizontally by the **range** $D = v_{0x} t_l$. When you substitute the two components, you get $D = \dfrac{2 v_0^2 \sin\alpha \cos\alpha}{g}$, which can be written more briefly with the rule $2 \sin\alpha \cos\alpha = \sin 2\alpha$:

$$D = \frac{v_0^2 \sin 2\alpha}{g}$$

It is greatest when $\sin 2\alpha = 1$, that is, at $\alpha = 45^\circ$, and then $D = \dfrac{v_0^2}{g}$.

First answer the question below, then check it in the simulation “Projectile motion”: at the same speed, set the angle first to $30^\circ$, then to $60^\circ$. Observe where the body lands and how high it rises.

:::premisli
A cook throws two dumplings at the same speed, one at $30^\circ$, the other at $60^\circ$. Which one lands farther away? Which one is in the air longer?
---
They land equally far away, because $\sin(2 \cdot 30^\circ) = \sin 60^\circ$ is the same as $\sin(2 \cdot 60^\circ) = \sin 120^\circ$. Angles that add up to $90^\circ$ give the same range. The dumpling at $60^\circ$, however, flies higher (three times higher, because $\sin^2 60^\circ = 3 \sin^2 30^\circ$) and for longer, which you will also notice in the simulation.
:::

**6. When it lands somewhere else.** The formula for $D$ holds only for landing at the height of the throw. If you throw from a counter of height $h$ onto the floor, you write the height above the floor, $h + v_{0y} t - \dfrac{g t^2}{2}$, set it equal to zero and get the time of flight from this equation; only then do you calculate $x = v_{0x} t$. A horizontal throw from a height $h$ is also like this: there $v_{0y} = 0$ and the time of fall is the same as in free fall.

**7. The path.** If you express $t$ from $x = v_{0x} t$ and substitute it into $y$, you get the equation of the path:

$$y = x \tan\alpha - \frac{g x^2}{2 v_0^2 \cos^2\alpha}$$

This is a parabola that opens downwards. In a competition you use it when the problem gives a point through which the body must fly (the rim of a pot, a window) and not a time.

## Rešeni primeri

### Example 1 (easier): a pea from the table

A pea slides horizontally off the edge of a table at a speed of $1.5\,\mathrm{m/s}$. The table is $0.80\,\mathrm{m}$ high. How long does it fall, and how far from the edge of the table does it hit the floor?

**Podatki:** $v_{0x} = 1.5\,\mathrm{m/s}$, $v_{0y} = 0$, $h = 0.80\,\mathrm{m}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the time of fall $t$ and the horizontal distance $x$

:::formula
Vertically, free fall: $t = \sqrt{\dfrac{2h}{g}}$; horizontally, uniform motion: $x = v_{0x} t$
:::

**Rešitev:**

1. Vertically the pea starts with no velocity, so it falls like a dropped one: $t = \sqrt{\dfrac{2 \cdot 0.80}{9.81}} \approx 0.404$, so $0.404\,\mathrm{s}$.
2. During this time it moves uniformly in the horizontal direction: $x = 1.5 \cdot 0.404 = 0.606$, so approximately $0.61\,\mathrm{m}$.
3. Answer: the pea falls for $0.40\,\mathrm{s}$ and lands $0.61\,\mathrm{m}$ from the edge of the table.

### Example 2: carrots into the pot

A cook throws a cube of carrot at a speed of $3.0\,\mathrm{m/s}$ at an angle of $60^\circ$ above the horizontal. The cube lands on the rim of a pot that is level with his hand. How high above his hand does it rise, how far away is the pot, and how fast is the cube at the highest point?

**Podatki:** $v_0 = 3.0\,\mathrm{m/s}$, $\alpha = 60^\circ$, landing at the height of the throw, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the height $H$, the range $D$, the speed at the highest point

:::formula
$v_{0x} = v_0 \cos\alpha$, $v_{0y} = v_0 \sin\alpha$, $H = \dfrac{v_{0y}^2}{2g}$, $D = \dfrac{v_0^2 \sin 2\alpha}{g}$
:::

**Rešitev:**

1. We resolve the velocity, because we calculate each direction separately. Because $\cos 60^\circ = 0.5$ and $\sin 60^\circ \approx 0.866$: $v_{0x} = 3.0 \cdot 0.5 = 1.5$ and $v_{0y} = 3.0 \cdot 0.866 \approx 2.60$ (in $\mathrm{m/s}$).
2. Vertically this is a vertical throw with $v_{0y}$: $t_v = \dfrac{2.60}{9.81} \approx 0.265$, so $0.265\,\mathrm{s}$ to the top.
3. Height: $H = \dfrac{2.60^2}{2 \cdot 9.81} \approx 0.34$, so $0.34\,\mathrm{m}$ above the hand.
4. The landing is at the height of the throw, so we may use the range formula, in which $\sin 2\alpha = \sin 120^\circ \approx 0.866$: $D = \dfrac{3.0^2 \cdot 0.866}{9.81} \approx 0.79$, so $0.79\,\mathrm{m}$.
5. At the highest point only the horizontal component is left, $1.5\,\mathrm{m/s}$.
6. Answer: the cube rises $0.34\,\mathrm{m}$ above the hand, the pot is $0.79\,\mathrm{m}$ away, and at the top the cube's speed is $1.5\,\mathrm{m/s}$.

### Example 3 (harder): at what angle?

A cook wants to throw a dumpling into a pot that is $2.0\,\mathrm{m}$ away and level with his hand. He throws the dumpling at a speed of $5.0\,\mathrm{m/s}$. At what angle should he throw it? Which throw is quicker, and why does this matter in a kitchen with an extractor hood above the cooker?

**Podatki:** $D = 2.0\,\mathrm{m}$, $v_0 = 5.0\,\mathrm{m/s}$, landing at the height of the throw, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the angle $\alpha$ (there may be more than one) and the time of flight $t_l$

:::formula
$D = \dfrac{v_0^2 \sin 2\alpha}{g}$, from which $\sin 2\alpha = \dfrac{D g}{v_0^2}$; $t_l = \dfrac{2 v_0 \sin\alpha}{g}$
:::

**Rešitev:**

1. This time the unknown is the angle, so we rearrange the range formula: $\sin 2\alpha = \dfrac{2.0 \cdot 9.81}{5.0^2} \approx 0.785$.
2. Because $0.785 < 1$, the throw is possible. The calculator (set to degrees) gives $2\alpha_1 \approx 51.7^\circ$, so $\alpha_1 \approx 25.9^\circ$.
3. We calculate the time of flight with the unrounded angle: $\sin 25.85^\circ \approx 0.436$, so $t_1 = \dfrac{2 \cdot 5.0 \cdot 0.436}{9.81} \approx 0.444$, that is, $0.444\,\mathrm{s}$.
4. But the sine has the value $0.785$ at one more angle between $90^\circ$ and $180^\circ$. Find the second angle of the throw and its time of flight yourself.

:::premisli
What is the second angle $\alpha_2$, and how long does the dumpling fly at this angle? Which throw do you choose under the extractor hood?
---
$2\alpha_2 = 180^\circ - 51.7^\circ = 128.3^\circ$, so $\alpha_2 \approx 64.1^\circ$; the angles do add up to $90^\circ$. Because $\sin 64.1^\circ \approx 0.900$, $t_2 = \dfrac{2 \cdot 5.0 \cdot 0.900}{9.81} \approx 0.917$, so $0.917\,\mathrm{s}$, twice as long. The high throw would rise by $H = \dfrac{5.0^2 \cdot 0.900^2}{2 \cdot 9.81} \approx 1.03$, that is, just over a metre, and hit the hood, so you choose the low one at $25.9^\circ$.
:::

## Pogoste napake

- **“At the highest point the body is at rest.”** This is true only for a vertical throw. In projectile motion only the vertical component is zero; the body is still moving at $v_0 \cos\alpha$.
- **“The horizontal velocity fades during the flight.”** Intuition says that the “push of the throw” gets used up. But no force acts horizontally (without air resistance), so $v_{0x}$ stays the same. The weight changes only the vertical component.
- **The range formula for a throw from a height.** $D = \dfrac{v_0^2 \sin 2\alpha}{g}$ holds only when the body lands at the height of the throw. For a throw from a counter onto the floor, you must first calculate the time of flight from the vertical equation.
- **Sine and cosine swapped.** We measure the angle $\alpha$ from the horizontal, so $v_{0x} = v_0 \cos\alpha$. Also check whether your calculator is working in degrees: $\sin 30$ in radians is $-0.99$, not $0.5$.
- **“Twice as fast, twice as far.”** The range and the height are proportional to the square of the speed. Twice the speed at the same angle gives four times the range and four times the height.

## Povzetek

- Projectile motion = uniform motion horizontally + vertical throw vertically; they are linked by the common time.
- Components: $v_{0x} = v_0 \cos\alpha$ (constant all the time), $v_{0y} = v_0 \sin\alpha$ (changes as in a vertical throw).
- Highest point: the vertical velocity is zero, $t_v = \dfrac{v_0 \sin\alpha}{g}$, $H = \dfrac{v_0^2 \sin^2\alpha}{2g}$; the speed there is $v_0 \cos\alpha$.
- Landing at the height of the throw: $t_l = 2 t_v$, $D = \dfrac{v_0^2 \sin 2\alpha}{g}$; the greatest range is at $45^\circ$, and angles with a sum of $90^\circ$ give the same range.
- Landing somewhere else: the time from the vertical equation, then $x = v_{0x} t$.
- The path is a parabola $y = x \tan\alpha - \dfrac{g x^2}{2 v_0^2 \cos^2\alpha}$.

## Drugače: Na sliki

Imagine a photograph taken with a flash that fires every $0.1\,\mathrm{s}$. We throw a small ball at a speed of $4.0\,\mathrm{m/s}$ at $45^\circ$.

:::risba graf
opis: The path of a ball thrown at a speed of 4.0 m/s at an angle of 45°. The points show its position every 0.1 s: (0, 0), (0.28, 0.23), (0.57, 0.37), (0.85, 0.41), (1.13, 0.35) and (1.41, 0.19). A dashed vertical line runs from each point to the ground. The vertical lines are equally spaced, 0.28 m apart.
x: 0 .. 1,8 | 0,2 | x [m]
y: 0 .. 0,5 | 0,1 | y [m]
f: x - 0.613125*x^2 | modra | 0 .. 1,63
točka: 0; 0
točka: 0,28; 0,23
točka: 0,57; 0,37
točka: 0,85; 0,41
točka: 1,13; 0,35
točka: 1,41; 0,19
črta: 0,28; 0,23 -> 0,28; 0 | črtkano siva
črta: 0,57; 0,37 -> 0,57; 0 | črtkano siva
črta: 0,85; 0,41 -> 0,85; 0 | črtkano siva
črta: 1,13; 0,35 -> 1,13; 0 | črtkano siva
črta: 1,41; 0,19 -> 1,41; 0 | črtkano siva
:::

First look at the shadows on the ground (the dashed vertical lines): every $0.1\,\mathrm{s}$ they move by the same $0.28\,\mathrm{m}$. This is uniform motion. Then look at the heights: in successive intervals the ball rises by $0.23$; $0.14$; $0.04\,\mathrm{m}$, then drops by $0.06$ and $0.16\,\mathrm{m}$. If you count a drop as a negative displacement ($-0.06$ and $-0.16$), each displacement is approximately $0.1\,\mathrm{m}$ smaller than the previous one, which is typical of uniformly decelerated and then accelerated motion. So a parabola is just both motions at once: uniform motion horizontally and a vertical throw.

## Drugače: Iz vsakdanjega življenja

- **A ball on a train.** On a train moving steadily, you throw a ball vertically upwards and catch it in your hand again. For you it flies up and down. For an observer on the platform it flies along a parabola, because it also has the horizontal velocity of the train, which is always the same as yours. The same motion, only described from two points of view.
- **A garden hose.** When you water the garden, the jet reaches farthest if you tilt the hose at approximately $45^\circ$. If you tilt it more or less, the jet lands closer; at two tilts that add up to $90^\circ$ it lands in approximately the same place.
- **Basketball.** A high, “soft” shot and a low, “hard” shot can go into the same basket. The high one flies for longer and drops more vertically into the hoop, which is an advantage in basketball but a drawback under a kitchen hood.

## Preveri se

? Which statement about projectile motion without air resistance is correct?
- At the highest point the velocity of the body is zero.
~ Only the vertical component is zero. The horizontal one, $v_0 \cos\alpha$, remains.
+ The horizontal component of the velocity is the same throughout the flight.
- The acceleration always points in the direction of motion.
~ The acceleration is always $g$ vertically downwards, while the direction of motion changes.
- The greatest range is always at $45^\circ$, even for a throw from a counter onto the floor.
~ $45^\circ$ is best only for landing at the height of the throw. For a throw from a height, the best angle is smaller.
> There is no force in the horizontal direction, so $v_{0x}$ does not change.

? An olive flies into a bowl at the same height from which it was thrown. Read off from the graph how high it rises and calculate how long it is in the air ($g = 9.81\,\mathrm{m/s^2}$).
:::risba graf
opis: The path of the olive: a parabola that starts at the point (0, 0), reaches its highest point (0.9, 0.45) and lands at the point (1.8, 0). A dashed vertical line runs from the highest point to the horizontal axis.
x: 0 .. 2 | 0,2 | x [m]
y: 0 .. 0,6 | 0,1 | y [m]
f: x - x^2/1.8 | modra | 0 .. 1,8
točka: 0,9; 0,45 | top | nad
črta: 0,9; 0,45 -> 0,9; 0 | črtkano siva
:::
= 0.61 s | 0.02
~ 0.30 | This is only the time to the top. The way down takes just as long, so double the time.
~ 0.09 | You forgot the square root: the time to the top is $\sqrt{\dfrac{2H}{g}}$.
> $H = 0.45\,\mathrm{m}$. The time to the top is $\sqrt{\dfrac{2 \cdot 0.45}{9.81}} \approx 0.303$, so $0.30\,\mathrm{s}$, and the whole flight takes twice as long, $0.61\,\mathrm{s}$.

? A cook throws a sugar cube from a counter that is $0.90\,\mathrm{m}$ above the floor, at a speed of $2.0\,\mathrm{m/s}$ at an upward angle of $30^\circ$. A student calculates how far from the counter it hits the floor: 1) $v_{0x} = 2.0 \cdot \cos 30^\circ \approx 1.73\,\mathrm{m/s}$; 2) $v_{0y} = 2.0 \cdot \sin 30^\circ = 1.0\,\mathrm{m/s}$; 3) $D = \dfrac{v_0^2 \sin 60^\circ}{g} \approx 0.35\,\mathrm{m}$. Where is the mistake?
- In step 1: the horizontal component requires the sine.
~ We measure the angle from the horizontal, so the horizontal component does take the cosine. Step 1 is correct.
- In step 2: $\sin 30^\circ$ is not $0.5$.
~ $\sin 30^\circ = 0.5$, so $v_{0y} = 1.0\,\mathrm{m/s}$ is correct.
+ In step 3: the range formula holds only for landing at the height of the throw.
- There is no mistake.
~ The cube lands $0.90\,\mathrm{m}$ lower than it was thrown from, so it flies farther than the range formula says.
> You get the time of flight from $0 = 0.90 + 1.0\,t - 4.905\,t^2$: $t \approx 0.542\,\mathrm{s}$. Then $x = 1.73 \cdot 0.542 \approx 0.94$, so the cube lands $0.94\,\mathrm{m}$ from the counter, not $0.35\,\mathrm{m}$.

? We throw four balls at the same speed at different angles, and they all land at the height of the throw. Put them in order from the shortest to the longest time of flight.
1. $15^\circ$
2. $30^\circ$
3. $45^\circ$
4. $75^\circ$
> The time of flight is $t_l = \dfrac{2 v_0 \sin\alpha}{g}$ and it grows with $\sin\alpha$, that is, with the angle (up to $90^\circ$). The balls at $15^\circ$ and $75^\circ$ land equally far away, but the second is in the air almost four times as long.

? A cook tosses a pancake out of a pan so that it rises $10\,\mathrm{cm}$ above the pan. Next time he tosses it at the same angle but at twice the speed. How high does it rise now?
- $20\,\mathrm{cm}$
~ The height is not proportional to the speed but to the square of the speed: $H = \dfrac{v_0^2 \sin^2\alpha}{2g}$.
- $14\,\mathrm{cm}$
~ This would be so if the height were proportional to the square root of the speed. But it is proportional to the square.
+ $40\,\mathrm{cm}$
- $10\,\mathrm{cm}$
~ The height depends on the speed; it is independent only of the mass of the pancake.
> Twice the speed means $2^2 = 4$ times the height: $4 \cdot 10\,\mathrm{cm} = 40\,\mathrm{cm}$. That is why even a small adjustment in strength is enough for kitchen throws.

<<RACUN
vrednost: sqrt(2*0.80/9.81) | 0.404
vrednost: 1.5*0.404 | 0.606
vrednost: 3.0*cos(60°) | 1.5
vrednost: 3.0*sin(60°) | 2.60
vrednost: 2.60/9.81 | 0.265
vrednost: 2.60^2/(2*9.81) | 0.34
vrednost: 3.0^2*sin(120°)/9.81 | 0.79
vrednost: 2.0*9.81/5.0^2 | 0.785
vrednost: asin(0.785)*180/pi | 51.7
vrednost: 2*5.0*sin(25.85°)/9.81 | 0.444
vrednost: 180-51.7 | 128.3
vrednost: 2*5.0*sin(64.1°)/9.81 | 0.917
vrednost: 5.0^2*0.900^2/(2*9.81) | 1.03
vrednost: 2*sqrt(2*0.45/9.81) | 0.61
vrednost: 2.0^2*sin(60°)/9.81 | 0.35
vrednost: (1.0+sqrt(1.0^2+2*9.81*0.90))/9.81 | 0.542
vrednost: 1.73*0.542 | 0.94
enako: v^2*sin(2*a)/g | 2*v^2*sin(a)*cos(a)/g
enako: sin(2*(pi/2-a)) | sin(2*a)
vrednost: 2^2*10 | 40
>>

:::simboli
v_y | vertical component of the velocity | | m/s |
v_0 | initial velocity | | m/s |
g | gravitational acceleration | | m/s^2 | $9.81\,\mathrm{m/s^2}$, downwards
t | time since the throw | | s |
x | horizontal position | x = v_{0x} t | m |
y | height above the point of the throw | y = v_{0y} t - \frac{g t^2}{2} | m |
v_{0x} | horizontal component of the initial velocity | v_{0x} = v_0 \cos\alpha | m/s | constant during the flight
v_{0y} | vertical component of the initial velocity | v_{0y} = v_0 \sin\alpha | m/s |
\alpha | angle of the throw above the horizontal | | ° |
t_v | time to the highest point | t_v = \frac{v_0 \sin\alpha}{g} | s |
H | greatest height above the point of the throw | H = \frac{v_0^2 \sin^2\alpha}{2g} | m |
t_l | time of flight | t_l = \frac{2 v_0 \sin\alpha}{g} | s | landing at the height of the throw
D | range | D = \frac{v_0^2 \sin 2\alpha}{g} | m | landing at the height of the throw
h | height of the point of the throw above the floor (table) | | m |
:::
