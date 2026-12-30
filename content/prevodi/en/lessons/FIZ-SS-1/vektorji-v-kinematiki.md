---
izvirnik: 3d74e75cb6f3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tina sets off across a river in a kayak. On the map a jetty is marked on the other bank, exactly opposite the starting point. The river is $60\,\text{m}$ wide there and flows at a speed of $0.8\,\text{m/s}$. Tina paddles at a speed of $1.5\,\text{m/s}$ relative to the water and keeps the kayak pointed perpendicularly across the river the whole time.

Will she land at the jetty? No, because the current carries her along while she is paddling. But where will she land? And how far up the river, i.e. upstream, must she start in order to arrive exactly at the jetty?

Two ideas answer these questions. The first: velocity has a direction, so we do not always add two velocities like ordinary numbers. The second: the motion across the river and the motion along the river take place independently of each other. The same two ideas also explain where a stone lands when you throw it horizontally from a bridge.

## Razlaga

**One second on the map.** In one second Tina paddles $1.5\,\text{m}$ across the river. In the same second the current carries her $0.8\,\text{m}$ along the river. Let's draw the two displacements one after the other:

:::risba skica
opis: Displacements of the kayak in one second. The vertical arrow of 1.5 m is the paddling across the river. From its end goes a horizontal arrow of 0.8 m, the displacement with the current. The slanting arrow from start to finish is the actual displacement, 1.7 m long. The arrows form a right-angled triangle.
območje: -1,9; -0,3 .. 2,6; 2,1
enota: 68
puščica: 0; 0 -> 0; 1,5 | paddling 1.5 m | levo | modra
puščica: 0; 1,5 -> 0,8; 1,5 | current 0.8 m | nad | modra
puščica: 0; 0 -> 0,8; 1,5 | actual displacement 1.7 m | desno | oranžna debelo
točka: 0; 0 | starting point | pod
:::

The actual displacement is the slanting arrow. It is not $1.5 + 0.8 = 2.3\,\text{m}$ long, because the displacements do not point in the same direction. The three displacements form a right-angled triangle, so Pythagoras' theorem gives the length of the slanting side. The displacement in one second is the velocity, so the same holds for velocities:

$$v = \sqrt{1.5^2 + 0.8^2}\,\text{m/s} = 1.7\,\text{m/s}$$

**Vector.** A quantity that has a direction as well as a magnitude is a **vector**. Velocity is a vector; we draw it as an arrow whose length gives the magnitude. We **combine** two velocities by drawing the second arrow starting at the end of the first. The arrow from the start of the first to the end of the second is the **resultant**, the total velocity. The velocities it is made up of are its **components**.

The table puts what you know side by side with what is new:

| directions of the velocities | picture | resultant |
|---|---|---|
| same | $\to\to$ | $v_1 + v_2$ |
| opposite | $\to\leftarrow$ | $\lvert v_1 - v_2 \rvert$ |
| perpendicular | $\uparrow\to$ | $\sqrt{v_1^2 + v_2^2}$ |

For perpendicular velocities the resultant is larger than each component but smaller than their sum.

**Where Tina lands.** The crossing time is determined only by the velocity across the river $v_1$. For a river of width $d$ it is $t = \dfrac{d}{v_1} = \dfrac{60\,\text{m}}{1.5\,\text{m/s}} = 40\,\text{s}$. During all this time the current carries her along the river at velocity $v_2$, so she lands $s = v_2 t = 0.8\,\text{m/s} \cdot 40\,\text{s} = 32\,\text{m}$ downstream of the jetty (in the direction of the current, to the right on the map). We call the distance $s$ the **drift**. The path on the map is a straight slanting line:

:::risba graf
opis: Map of a river 60 m wide. The banks are horizontal lines at 0 and 60 m. The jetty is on the other bank exactly opposite the starting point. The path of the kayak is a straight slanting arrow from the starting point to the landing point. In the app the speed of the current is changed with a slider; the chosen value is {u} m/s, and the landing point is {40*u} m downstream of the jetty.
x: -20 .. 100 | 20 | along the river (m)
y: -10 .. 80 | 20 | across the river (m)
drsnik: u | 0,4 .. 2 | 0,1 | 0,8 | speed of the current (m/s)
črta: -20; 0 -> 100; 0 | siva debelo
črta: -20; 60 -> 100; 60 | siva debelo
puščica: 60; 15 -> 90; 15 | direction of current | nad | modra
točka: 0; 60 | jetty | nad levo
točka: 0; 0 | starting point | pod desno
puščica: 0; 0 -> 40*u; 60 | | | oranžna debelo
točka: 40*u; 60 | landing point | nad | oranžna
podnapis: Current {u} m/s: the kayak lands {40*u} m downstream of the jetty.
:::

In the app, move the slider for the speed of the current. Notice two things: the path tilts, but the crossing time stays $40\,\text{s}$, so the drift is proportional to the speed of the current. At $1.6\,\text{m/s}$ the drift is twice as large, $64\,\text{m}$. The answer for Tina: she must set off $32\,\text{m}$ upstream of the jetty (to the left on the map) and again paddle perpendicularly across the river.

Alternatively, she can set off directly opposite the jetty and point the kayak at a slant upstream. Then her velocity relative to the water, $1.5\,\text{m/s}$, must have an upstream component of $0.8\,\text{m/s}$, which exactly cancels the current. Now $1.5\,\text{m/s}$ is the slanting side of the triangle:

:::risba skica
opis: A kayak pointed at a slant upstream. The slanting arrow of 1.5 m/s is the velocity relative to the water and points up and to the left. From its end goes a horizontal arrow of 0.8 m/s to the right, the current. The vertical arrow from start to finish is the actual velocity across the river, 1.27 m/s, straight towards the jetty.
območje: -2,4; -0,3 .. 1,9; 1,7
enota: 70
puščica: 0; 0 -> -0,8; 1,27 | paddling 1.5 m/s | levo | modra
puščica: -0,8; 1,27 -> 0; 1,27 | current 0.8 m/s | nad | modra
puščica: 0; 0 -> 0; 1,27 | across the river 1.27 m/s | desno | oranžna debelo
točka: 0; 0 | starting point | pod
:::

She is left with $\sqrt{1.5^2 - 0.8^2}\,\text{m/s} \approx 1.27\,\text{m/s}$ across the river, so the crossing takes $\dfrac{60\,\text{m}}{1.27\,\text{m/s}} \approx 47\,\text{s}$ instead of $40\,\text{s}$.

:::premisli
After a storm the river flows twice as fast. Tina paddles just as before and again points the kayak perpendicularly across the river. Predict: will she reach the other bank sooner, later or in the same time as before?
---
In the same time, after $40\,\text{s}$. The current is perpendicular to the direction across the river, so it does not change the velocity across the river, which stays $1.5\,\text{m/s}$. Only where she lands changes: the drift doubles to $64\,\text{m}$.
:::

**Horizontal throw: two familiar motions at once.** We throw a body horizontally with velocity $v_0$, for example a stone from a bridge. Again we separate two components and compare each with a motion you already know:

- **Horizontally** there is no acceleration (we neglect air resistance). This is uniform motion in a straight line: $v_x = v_0$ and $x = v_0 t$.
- **Vertically** the body accelerates downwards with $g$, and the initial vertical velocity is $0$. This is exactly free fall: $v_y = g t$ and $y = \dfrac{g t^2}{2}$, where $y$ is the drop below the initial height.

You can check this yourself. Put two coins on the edge of a table. Strike with a ruler so that the first flies off horizontally, while the second just drops down from the edge. You hear a single “click” on the floor: the coins land at the same time. The reason: vertically both start with $v_y = 0$ and have the same acceleration $g$, and the horizontal velocity does not change the vertical motion. The picture below shows what is happening. It shows the position of a body in free fall and the position of a body thrown horizontally with $v_0 = 2\,\text{m/s}$, every tenth of a second:

:::risba graf
opis: Stroboscopic picture of two bodies every tenth of a second. The left body falls vertically, the right one is thrown horizontally at 2 m/s. The vertical axis shows the height relative to the start, so positions below the start are negative. At the same time both bodies are at the same height: 0; 0.05; 0.20; 0.44 and 0.78 m below the start. The horizontal spacing of the right body is 0.2 m each time. The right body flies along a parabola.
x: -0,8 .. 1 | 0,2 | x (m)
y: -1 .. 0,1 | 0,2 | height (m)
enako: da
oznake: ne
oznakax: 0 | 0
oznakax: 0,2 | 0,2
oznakax: 0,4 | 0,4
oznakax: 0,6 | 0,6
oznakax: 0,8 | 0,8
oznakax: 1 | 1
oznakay: 0 | 0
oznakay: -0,2 | −0,2
oznakay: -0,4 | −0,4
oznakay: -0,6 | −0,6
oznakay: -0,8 | −0,8
oznakay: -1 | −1
f: -1.22625*x^2 | oranžna | 0 .. 0,8
črta: -0,35; -0,049 -> 0,2; -0,049 | siva črtkano
črta: -0,35; -0,196 -> 0,4; -0,196 | siva črtkano
črta: -0,35; -0,441 -> 0,6; -0,441 | siva črtkano
črta: -0,35; -0,785 -> 0,8; -0,785 | siva črtkano
točka: -0,35; 0
točka: -0,35; -0,049 | 0,1 s | levo
točka: -0,35; -0,196 | 0,2 s | levo
točka: -0,35; -0,441 | 0,3 s | levo
točka: -0,35; -0,785 | 0,4 s | levo
točka: 0; 0 | | | oranžna
točka: 0,2; -0,049 | | | oranžna
točka: 0,4; -0,196 | | | oranžna
točka: 0,6; -0,441 | | | oranžna
točka: 0,8; -0,785 | | | oranžna
napis: 0,45; -0,12 | horizontal throw | desno
napis: -0,6; -0,9 | free fall | desno
:::

The horizontal spacings are equal, $0.2\,\text{m}$ each time: the horizontal motion is uniform. The vertical spacings grow as in free fall. The dashed lines show that at every time both bodies are at the same height. The positions of the thrown body lie on a curve that bends downwards more and more. Why is it a **parabola**? From $x = v_0 t$ we get $t = \dfrac{x}{v_0}$; we substitute this into $y = \dfrac{g t^2}{2}$ and obtain $y = \dfrac{g}{2 v_0^2}\,x^2$. The drop is proportional to the square of the horizontal distance, as for the parabola $y = k x^2$. At $v_0 = 2\,\text{m/s}$ we have $k = \dfrac{9.81}{8} \approx 1.23\,\text{m}^{-1}$: when $x$ is twice as large, the drop is four times as large.

| $t$ [s] | $x$ [m] | drop $y$ [m] | $v_y$ [m/s] |
|---|---|---|---|
| $0.1$ | $0.2$ | $0.05$ | $0.98$ |
| $0.2$ | $0.4$ | $0.20$ | $1.96$ |
| $0.3$ | $0.6$ | $0.44$ | $2.94$ |
| $0.4$ | $0.8$ | $0.78$ | $3.92$ |

:::premisli
A coin flies off the same table at twice the speed. What happens to the fall time and to the distance from the table at which it lands?
---
The time stays the same, because it depends only on the height of the table ($y = \dfrac{g t^2}{2}$ does not contain $v_0$). The distance $x = v_0 t$ doubles, because the time is the same and the speed is twice as large.
:::

**Fall time and range.** The body hits the ground when the drop $y$ is equal to the height $h$. From $h = \dfrac{g t^2}{2}$ we get the fall time $t = \sqrt{\dfrac{2h}{g}}$. The horizontal distance to the landing point is the **range** $x = v_0 t$.

:::risba graf
opis: Path of a body thrown horizontally from the edge of a cliff. The grey rectangle is the cliff, {h} m high; the curve is a parabola from the edge to the ground. In the app the initial velocity and the height are changed with sliders; the chosen values are v₀ = {v} m/s and h = {h} m, the fall time is {sqrt(2*h/9.81):.2} s, the range {v*sqrt(2*h/9.81):.2} m.
x: -1 .. 11 | 1 | x (m)
y: 0 .. 11 | 1 | height (m)
drsnik: v | 1 .. 6 | 0,5 | 3 | initial velocity v₀ (m/s)
drsnik: h | 2 .. 10 | 1 | 5 | height of the cliff h (m)
pravokotnik: -1; 0 .. 0; h | siva ozadje
f: h - 4.905*x^2/v^2 | oranžna | 0 .. 11
točka: 0; h | edge | nad desno
točka: v*sqrt(2*h/9.81); 0 | | | oranžna
podnapis: v₀ = {v} m/s, h = {h} m: fall time {sqrt(2*h/9.81):.2} s, range {v*sqrt(2*h/9.81):.2} m
:::

In the picture $v_0 = 3\,\text{m/s}$ and $h = 5\,\text{m}$: the body falls for $1.01\,\text{s}$ and lands $3.03\,\text{m}$ from the cliff. In the app, first move only the initial velocity. The range grows in proportion to it, while the fall time in the caption does not change. Then move the height: now the time changes, but more slowly than the height. A cliff four times as high gives a time only twice as long.

**Velocity on landing.** During the flight the components of the velocity are perpendicular: $v_x = v_0$ stays the same, $v_y = g t$ grows. We get the magnitude of the velocity from the same Pythagoras' theorem as for the kayak:

$$v = \sqrt{v_x^2 + v_y^2}$$

In the simulation “Projectile motion: velocity components” below, set the angle to the smallest value, $5^\circ$ (the throw is almost horizontal), and the initial height to $20\,\text{m}$. During the flight watch the component arrows: the horizontal one stays the same length all the time. At $5^\circ$ the vertical one still points slightly upwards for a moment at the start. After a fraction of a second it is zero; from there on the motion is exactly a horizontal throw, and the vertical arrow gets longer downwards at a steady rate.

## Rešeni primeri

### Example 1: a drone draws a map

A drone is photographing a field for a map. Relative to the air it flies at a speed of $6\,\text{m/s}$ towards the north, and the wind blows at a speed of $2.5\,\text{m/s}$ towards the east. What is the velocity of the drone relative to the ground?

**Podatki:** $v_1 = 6\,\text{m/s}$ (towards the north), $v_2 = 2.5\,\text{m/s}$ (towards the east)
**Iščemo:** the magnitude of the resultant $v$

:::formula
The velocities are perpendicular: $v = \sqrt{v_1^2 + v_2^2}$
:::

**Rešitev:**

1. The directions are perpendicular, so we do not add the velocities but use Pythagoras' theorem.
2. $v_1^2 + v_2^2 = 36 + 6.25 = 42.25$ (v $\text{m}^2/\text{s}^2$).
3. $v = \sqrt{42.25}\,\text{m/s} = 6.5\,\text{m/s}$.
4. Direction: every second the drone flies $6\,\text{m}$ towards the north and $2.5\,\text{m}$ towards the east. The arrows form the same kind of triangle as for the kayak:

:::risba skica
opis: Velocities of the drone. The vertical arrow of 6 m/s points north; from its end goes a horizontal arrow of 2.5 m/s to the east, the wind. The slanting arrow from start to finish is the velocity relative to the ground, 6.5 m/s.
območje: -4,2; -0,8 .. 5,4; 7,4
enota: 30
puščica: 0; 0 -> 0; 6 | north 6 m/s | levo | modra
puščica: 0; 6 -> 2,5; 6 | wind 2.5 m/s | nad | modra
puščica: 0; 0 -> 2,5; 6 | 6,5 m/s | desno | oranžna debelo
:::

5. Answer: relative to the ground the drone moves at a speed of $6.5\,\text{m/s}$, mostly towards the north and slightly towards the east. The resultant is closer to north, because the northern component is more than twice as large as the eastern one.

### Example 2: a phone slides off a table

A phone slides off the edge of a table $0.80\,\text{m}$ high at a speed of $1.5\,\text{m/s}$. How long does it fall and how far from the edge of the table does it land?

**Podatki:** $h = 0.80\,\text{m}$, $v_0 = 1.5\,\text{m/s}$, $g = 9.81\,\text{m/s}^2$
**Iščemo:** fall time $t$ and range $x$

:::formula
Vertically: $h = \dfrac{g t^2}{2}$, so $t = \sqrt{\dfrac{2h}{g}}$. Horizontally: $x = v_0 t$
:::

**Rešitev:**

1. The time is determined only by the vertical motion, which is the same as free fall.
2. $t = \sqrt{\dfrac{2 \cdot 0.80\,\text{m}}{9.81\,\text{m/s}^2}} \approx 0.404\,\text{s}$.
3. During all this time the phone moves horizontally at a constant velocity: $x = 1.5\,\text{m/s} \cdot 0.404\,\text{s} \approx 0.61\,\text{m}$.
4. Answer: the phone falls for approximately $0.40\,\text{s}$ and lands approximately $0.61\,\text{m}$ from the edge of the table.

### Example 3: the cliff divers of Acapulco

In Acapulco, Mexico, tourists watch divers jump into the sea from the La Quebrada cliff, which is approximately $35\,\text{m}$ high. Let's assume that a diver jumps from a slightly lower rock, $h = 30\,\text{m}$, and that the rocks at the foot reach, say, $5\,\text{m}$ into the sea. With what horizontal velocity, at least, must the diver push off to clear the rocks? At what speed does the diver hit the water? We treat the diver as a point and neglect air resistance. (The water in the narrow gorge is shallow and its depth depends on the waves, so the divers time their dive with a wave. The width of the rocks is our assumption.)

**Podatki:** $h = 30\,\text{m}$, $x = 5\,\text{m}$, $g = 9.81\,\text{m/s}^2$
**Iščemo:** the smallest initial velocity $v_0$ and the speed on entering the water $v$

:::formula
$t = \sqrt{\dfrac{2h}{g}}$, $v_0 = \dfrac{x}{t}$, $v_y = g t$, $v = \sqrt{v_0^2 + v_y^2}$
:::

**Rešitev:**

1. First the time from the height, because $v_0$ does not change it: $t = \sqrt{\dfrac{2 \cdot 30\,\text{m}}{9.81\,\text{m/s}^2}} \approx 2.47\,\text{s}$.
2. In this time the diver must cover at least $5\,\text{m}$ horizontally, and the motion is uniform: $v_0 = \dfrac{5\,\text{m}}{2.47\,\text{s}} \approx 2.0\,\text{m/s}$.
3. The vertical component on entering the water is the same as in free fall from height $h$: $v_y = g t = \sqrt{2 g h} = \sqrt{2 \cdot 9.81\,\text{m/s}^2 \cdot 30\,\text{m}} \approx 24.3\,\text{m/s}$.
4. The components are perpendicular: $v = \sqrt{(2.0\,\text{m/s})^2 + (24.3\,\text{m/s})^2} \approx 24\,\text{m/s}$.
5. Answer: a push-off of about $2\,\text{m/s}$ is enough, which is the speed of a slow jog. The diver hits the water at approximately $24\,\text{m/s}$ (about $88\,\text{km/h}$), almost vertically.

### Example 4: now it's your turn

A pupil uses a phone to film a small ball rolling off a shelf. From the video the pupil measures that it rolled off the shelf at a speed of $1.8\,\text{m/s}$ and landed $0.90\,\text{m}$ from the edge of the shelf. How high is the shelf and at what speed does the ball hit the floor?

**Podatki:** $v_0 = 1.8\,\text{m/s}$, $x = 0.90\,\text{m}$, $g = 9.81\,\text{m/s}^2$
**Iščemo:** height of the shelf $h$ and speed on landing $v$

:::formula
$t = \dfrac{x}{v_0}$, $h = \dfrac{g t^2}{2}$, $v_y = g t$, $v = \sqrt{v_0^2 + v_y^2}$
:::

**Rešitev:**

1. This time we get the time from the horizontal motion, because we know the speed and the distance: $t = \dfrac{0.90\,\text{m}}{1.8\,\text{m/s}} = 0.50\,\text{s}$.
2. This time is also the time of free fall from the shelf. Calculate the height of the shelf and the speed on landing yourself, then check:

:::premisli
How high is the shelf and at what speed does the ball hit the floor?
---
$h = \dfrac{9.81\,\text{m/s}^2 \cdot (0.50\,\text{s})^2}{2} \approx 1.2\,\text{m}$. Vertical component: $v_y = 9.81\,\text{m/s}^2 \cdot 0.50\,\text{s} \approx 4.9\,\text{m/s}$. Speed: $v = \sqrt{(1.8\,\text{m/s})^2 + (4.9\,\text{m/s})^2} \approx 5.2\,\text{m/s}$, mostly downwards.
:::

## Pogoste napake

- **Adding velocities in different directions like numbers.** A kayak with $1.5\,\text{m/s}$ in a current of $0.8\,\text{m/s}$ does not have a speed of $2.3\,\text{m/s}$. Simple addition holds only for the same direction. For perpendicular velocities use Pythagoras' theorem: $\sqrt{2.25 + 0.64} = 1.7\,\text{m/s}$. The reverse is also true: for velocities along the same line Pythagoras' theorem does not hold; there you add or subtract.
- **“The current makes the path longer, so the crossing takes longer.”** The path is indeed longer, but the speed is greater too. Only the component across the river determines the time: $t = \dfrac{d}{v_1}$. The current changes only where you land.
- **“A body thrown faster falls for longer.”** Intuition says that the fast coin “hovers” for longer. But the fall time depends only on the height, because the vertical motion is the same as free fall. A larger $v_0$ increases only the range. When calculating the time, watch out for the $2$ and the square root: $t = \sqrt{\dfrac{2h}{g}}$, not $\sqrt{\dfrac{h}{g}}$ and not $\dfrac{2h}{g}$.
- **“The horizontal velocity dies away during the flight.”** Without air resistance nothing slows the horizontal motion, so $v_x = v_0$ stays the same all the way to the ground. Only $v_y$ changes.
- **The speed on landing is $v_0 + g t$ (or just $g t$).** The components are perpendicular, so we do not add them like numbers. The magnitude of the velocity is $\sqrt{v_0^2 + (g t)^2}$: larger than each component, smaller than their sum.

## Povzetek

- Velocity is a vector: it has a magnitude and a direction, and we draw it as an arrow.
- We add velocities in the same direction, subtract those in opposite directions, and use Pythagoras' theorem for perpendicular ones: $v = \sqrt{v_1^2 + v_2^2}$.
- Perpendicular components of motion are independent: one does not change the time or the velocity in the other direction. The time to cross a river is $t = \dfrac{d}{v_1}$, the drift $s = v_2 t$.
- Horizontal throw: horizontally $v_x = v_0$, $x = v_0 t$; vertically as in free fall, $v_y = g t$, $y = \dfrac{g t^2}{2}$.
- The fall time is $t = \sqrt{\dfrac{2h}{g}}$ and does not depend on $v_0$; the range is $x = v_0 t$; the path is a parabola.
- Speed on landing: $v = \sqrt{v_0^2 + (g t)^2}$.

## Drugače: Z analogijo

Imagine that two cameras are filming a horizontal throw. The first is high above the scene and looks vertically down. It sees only how the body moves along the ground: uniformly, like a car on cruise control on a straight road. The second camera stands far in front of the thrower, in the direction of the throw, and looks straight at the thrower, so it does not see the horizontal displacement. To it, the body is simply in free fall, like a stone dropped from a bridge.

Each camera sees a motion that you already know how to calculate. You get the true path when you combine the two recordings: at every time you take the horizontal position from the first camera and the height from the second. Because the cameras do not know about each other, the components do not affect each other either.

The same holds for the kayak: a camera looking along the river from a bridge sees only the paddling across the river. A camera looking across the river from the bank sees only the drift with the current.

## Drugače: Iz vsakdanjega življenja

At the airport you walk along a moving walkway. Let the walkway move at $0.9\,\text{m/s}$ while you walk at $1.2\,\text{m/s}$. If you walk in the direction of the walkway, the velocities add up: $2.1\,\text{m/s}$, and you overtake people beside the walkway. If you turn round and walk against the walkway, they are subtracted: you advance at only $0.3\,\text{m/s}$.

You meet perpendicular velocities on a ferry. The ferry sails at $4\,\text{m/s}$, and you cross the deck from one side to the other at $1.2\,\text{m/s}$. Relative to the sea you move at a slant at $\sqrt{4^2 + 1.2^2}\,\text{m/s} \approx 4.2\,\text{m/s}$: slightly faster than the ferry and much less than $5.2\,\text{m/s}$.

On a train travelling uniformly, throw your keys vertically upwards. They fall back into your hand. Besides the vertical velocity, the keys also have the horizontal velocity of the train and keep it throughout the flight, just as you do. But an observer on the platform sees the keys fly in an arc: to them it is a combined motion, uniform horizontally and accelerated vertically.

## Preveri se

? Which statement about a horizontal throw (without air resistance) is **not** true?
- The horizontal component of the velocity stays the same all the time.
~ This statement is true: there is no horizontal acceleration, so $v_x = v_0$ all the way to the ground.
- Vertically the body moves as in free fall.
~ This statement is true: the initial vertical velocity is $0$ and the acceleration $g$.
+ A body thrown with a greater velocity falls for longer.
- The path of the body is a parabola.
~ This statement is true: $x$ grows uniformly, $y$ with the square of the time.
> The fall time is $t = \sqrt{\dfrac{2h}{g}}$ and does not depend on $v_0$. A greater initial velocity increases only the range.

? The arrows in the picture show the velocity components of a stone thrown horizontally, at a certain moment. One square means $1\,\text{m/s}$. At what speed is the stone moving at this moment?
:::risba graf
opis: A grid with squares of 1 m/s. The horizontal arrow is 3 squares long and points to the right, the vertical arrow is 4 squares long and points down. Both start from the same point. The slanting arrow from this point to the opposite corner of the rectangle shows the total velocity.
x: 0 .. 5 | 1
y: -6 .. 0 | 1
enako: da
mreža: da
oznake: ne
črta: 4; -1 -> 4; -5 | siva črtkano
črta: 1; -5 -> 4; -5 | siva črtkano
puščica: 1; -1 -> 4; -1 | v_x | nad | modra
puščica: 1; -1 -> 1; -5 | v_y | levo | modra
puščica: 1; -1 -> 4; -5 | | | oranžna debelo
napis: 2,9; -2,6 | v | desno
:::
= 5 m/s | 0.1
~ 7 | You added the components like numbers. You combine perpendicular components with Pythagoras' theorem.
~ 1 | You subtracted the components. The resultant of perpendicular components is larger than each one separately.
~ 25 | This is $v^2$. The final square root is still missing.
> $v_x = 3\,\text{m/s}$, $v_y = 4\,\text{m/s}$, so $v = \sqrt{9 + 16}\,\text{m/s} = 5\,\text{m/s}$.

? The map shows two paths of Tina's kayak across a river $60\,\text{m}$ wide. Both times she paddles at $1.5\,\text{m/s}$ perpendicularly across the river. Path A is for a current of $0.8\,\text{m/s}$ (the crossing takes $40\,\text{s}$), path B for a current twice as fast. How long does the crossing along path B take?
:::risba graf
opis: Map of a river 60 m wide. Both paths begin at the starting point. Path A is a slanting arrow to a point 32 m downstream on the other bank, path B is a more tilted arrow to a point 64 m downstream.
x: -10 .. 100 | 20 | along the river (m)
y: -10 .. 80 | 20 | across the river (m)
črta: -10; 0 -> 100; 0 | siva debelo
črta: -10; 60 -> 100; 60 | siva debelo
puščica: 0; 0 -> 32; 60 | | | modra
puščica: 0; 0 -> 64; 60 | | | oranžna debelo
točka: 32; 60 | A | nad
točka: 64; 60 | B | nad
:::
+ $40\,\text{s}$, the same as along path A.
- $80\,\text{s}$, because the drift is twice as large.
~ The drift is larger because the current acts for the same time but twice as fast. The current does not affect the crossing time.
- Approximately $58\,\text{s}$, because path B is longer.
~ Path B is indeed about $88\,\text{m}$ long, but the kayak moves faster along it, at $\sqrt{1.5^2 + 1.6^2}\,\text{m/s} \approx 2.2\,\text{m/s}$. A longer path and a greater speed give the same time.
- $20\,\text{s}$, because the faster current drives her more.
~ The current drives her along the river, not across it. The velocity across the river stays $1.5\,\text{m/s}$.
> The crossing time is $t = \dfrac{d}{v_1} = \dfrac{60\,\text{m}}{1.5\,\text{m/s}} = 40\,\text{s}$ and the current does not change it. The faster current doubles only the drift, from $32$ to $64\,\text{m}$.

? We throw a stone horizontally from a bridge $20\,\text{m}$ high at a speed of $5\,\text{m/s}$. A pupil calculates the speed at which it hits the water. In which step is the mistake?
- 1. $t = \sqrt{\dfrac{2 \cdot 20\,\text{m}}{9.81\,\text{m/s}^2}} \approx 2.02\,\text{s}$
~ This step is correct: the fall time is determined only by the height.
- 2. $x = 5\,\text{m/s} \cdot 2.02\,\text{s} \approx 10.1\,\text{m}$
~ This step is correct: horizontally the motion is uniform. It is not needed for the speed on landing, though.
- 3. $v_y = 9.81\,\text{m/s}^2 \cdot 2.02\,\text{s} \approx 19.8\,\text{m/s}$
~ This step is correct: vertically this is free fall, $v_y = g t$.
+ 4. $v = 5\,\text{m/s} + 19.8\,\text{m/s} = 24.8\,\text{m/s}$
> The components are perpendicular, so $v = \sqrt{(5\,\text{m/s})^2 + (19.8\,\text{m/s})^2} \approx 20.4\,\text{m/s}$.

? Put in order the steps for calculating the speed on landing for a horizontal throw from a known height.
1. Establish that the initial vertical velocity is $0$, so the vertical motion is free fall.
2. Calculate the fall time $t = \sqrt{\dfrac{2h}{g}}$ from the height.
3. From the time calculate the vertical component of the velocity on landing $v_y = g t$.
4. Combine the vertical component and $v_x = v_0$ using Pythagoras' theorem: $v = \sqrt{v_0^2 + v_y^2}$.
> Each step needs the result of the previous one: the formula for the time holds because the vertical motion is free fall; $v_y$ needs the time; Pythagoras' theorem needs $v_y$.

? From a viewing bridge over a gorge, $45\,\text{m}$ above the water, we throw a pebble horizontally at a speed of $4\,\text{m/s}$. How far from the vertical line below the bridge does it hit the water?
= 12.1 m | 0.2
~ 36.7 | For the time you took $\dfrac{2h}{g}$, which is $t^2$. The square root is still missing.
~ 8.6 | For the time you took $\sqrt{\dfrac{h}{g}}$. From $h = \dfrac{g t^2}{2}$ it follows that $t = \sqrt{\dfrac{2h}{g}}$.
~ 18.3 | For the time you took $\dfrac{h}{g}$, without the square root. From $h = \dfrac{g t^2}{2}$ it follows that $t = \sqrt{\dfrac{2h}{g}}$.
> $t = \sqrt{\dfrac{2 \cdot 45\,\text{m}}{9.81\,\text{m/s}^2}} \approx 3.03\,\text{s}$, so $x = 4\,\text{m/s} \cdot 3.03\,\text{s} \approx 12.1\,\text{m}$.

<<RACUN
vrednost: sqrt(1.5^2+0.8^2) | 1.7
vrednost: 60/1.5 | 40
vrednost: 0.8*40 | 32
vrednost: 1.6*40 | 64
vrednost: sqrt(2*5/9.81) | 1.01
vrednost: 3*sqrt(2*5/9.81) | 3.03
vrednost: sqrt(6^2+2.5^2) | 6.5
vrednost: sqrt(2*0.80/9.81) | 0.404
vrednost: sqrt(1.5^2-0.8^2) | 1.27
vrednost: 60/sqrt(1.5^2-0.8^2) | ≈47
vrednost: sqrt(60^2+64^2) | ≈88
vrednost: sqrt(1.5^2+1.6^2) | 2.2
vrednost: sqrt(60^2+64^2)/1.5 | ≈58
vrednost: sqrt(4^2+1.2^2) | 4.2
vrednost: 9.81/(2*2^2) | 1.23
vrednost: 1.5*sqrt(2*0.80/9.81) | 0.61
vrednost: sqrt(2*30/9.81) | 2.47
vrednost: 5/sqrt(2*30/9.81) | 2.0
vrednost: sqrt(2*9.81*30) | 24.3
vrednost: 9.81*sqrt(2*30/9.81) | 24.3
vrednost: sqrt(2.0^2+24.3^2) | ≈24
vrednost: 3.6*sqrt((5/sqrt(2*30/9.81))^2+2*9.81*30) | ≈88
vrednost: 0.90/1.8 | 0.50
vrednost: 9.81*0.5^2/2 | 1.2
vrednost: 9.81*0.5 | 4.9
vrednost: sqrt(1.8^2+(9.81*0.5)^2) | 5.2
vrednost: sqrt(2*20/9.81) | 2.02
vrednost: 5*sqrt(2*20/9.81) | 10.1
vrednost: 9.81*sqrt(2*20/9.81) | 19.8
vrednost: 4*sqrt(2*45/9.81) | 12.1
vrednost: sqrt(25+(9.81*sqrt(40/9.81))^2) | 20.4
>>

:::simboli
v | magnitude of the resultant velocity | v = \sqrt{v_x^2 + v_y^2} | m/s | for perpendicular velocities
v_1 | velocity of the drone relative to the air (of the kayak relative to the water) | | m/s
v_2 | velocity of the wind (of the river current) | | m/s
v_x | horizontal component of the velocity | | m/s | for a horizontal throw always $v_0$
v_y | vertical component of the velocity | v_y = g t | m/s
v_0 | initial (horizontal) velocity | v_0 = \dfrac{x}{t} | m/s
h | height from which the body falls | h = \dfrac{g t^2}{2} | m
g | gravitational acceleration | | m/s^2 | approximately $9.81\,\mathrm{m/s^2}$
t | time (of falling or of crossing the river) | t = \sqrt{\dfrac{2h}{g}} | s | for the river $t = d/v_1$
x | horizontal distance (range) | x = v_0 t | m
y | drop below the initial height | y = \dfrac{g t^2}{2} | m
d | width of the river | | m
s | drift with the current | s = v_2 t | m
:::
