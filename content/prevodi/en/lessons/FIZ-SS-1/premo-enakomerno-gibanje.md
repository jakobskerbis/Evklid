---
izvirnik: 312547fb7105
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nika is a sound engineer at an open-air concert. The stage has the main speakers, and $102\,\mathrm{m}$ further back in the audience there is another speaker tower for the last rows. If the tower plays at the same time as the stage, the listeners at the back hear every drumbeat twice: first from the tower, then from the stage. Nika has to set a **delay** for the tower. How long should it be?

Sound travels through air at a constant speed, at around $15\,^\circ\mathrm{C}$ approximately $340\,\mathrm{m/s}$. From primary school you know the formula $v = \dfrac{s}{t}$, so $t = \dfrac{102\,\mathrm{m}}{340\,\mathrm{m/s}} = 0.3\,\mathrm{s}$. Nika sets $0.3\,\mathrm{s}$ and the two beats merge into one. In practice sound engineers add a few more milliseconds: the sound from the tower then arrives slightly after the sound from the stage, and it seems to the listener that everything comes from the stage.

Now we build on this knowledge: we start **describing motion with graphs**. A graph tells you much more than a single number. From it you can see where a body is at any time, whether it is at rest, whether it moves fast or slowly and in which direction. During a run, a running app uses GPS to record where you were at what time; from such data you can draw exactly this kind of graph. In Example 2 we read a runner's speed from one.

The simplest motion is **uniform motion in a straight line**. With it we learn to draw and read the graphs $s(t)$ and $v(t)$, which we will need for all the harder kinds of motion.

## Razlaga

**Nika's sound, step by step.** Let us follow a drumbeat from the stage towards the tower. Every tenth of a second we write down how far from the stage the sound is:

| $t\,(\mathrm{s})$ | $s\,(\mathrm{m})$ |
|---|---|
| $0$ | $0$ |
| $0.1$ | $34$ |
| $0.2$ | $68$ |
| $0.3$ | $102$ |

In every tenth of a second the sound advances by the same $34\,\mathrm{m}$. When we plot the points in a coordinate system with time on the horizontal axis, they lie on a straight line:

:::risba graf
opis: A graph of the position of the sound against time. Time from 0 to 0.3 seconds, position from 0 to 102 metres. The points (0; 0), (0.1; 34), (0.2; 68) and (0.3; 102) lie on a straight line through the origin.
x: 0 .. 0,3 | 0,1 | t [s]
y: 0 .. 120 | 20 | s [m]
f: 340*x | modra | 0 .. 0,3
točka: 0; 0
točka: 0,1; 34
točka: 0,2; 68
točka: 0,3; 102 | tower | nad levo
:::

:::premisli
How far from the stage is the sound after $0.5\,\mathrm{s}$? Predict it from the pattern in the table, not from the formula.
---
$170\,\mathrm{m}$. Every tenth adds $34\,\mathrm{m}$, so five tenths add $5 \cdot 34\,\mathrm{m}$. The point lies on the same line, only further to the right.
:::

From this one example we now generalise.

**1. What uniform motion in a straight line is.** The body moves along a straight line and in every equal time interval it covers an equal distance (uniformly). Its velocity is therefore **constant** all the time.

**2. Velocity.** In this motion the velocity equals the quotient of the change in position and the time. The **position** $s$ is the distance from the origin, with a sign. If the body starts at the origin and moves in the positive direction, the position is simply the distance travelled:

$$v = \frac{s}{t}$$

The unit is $\mathrm{m/s}$. From the formula we also get the distance:

$$s = v \cdot t$$

**3. Initial position.** If the body does not start at the origin but at $s_0$, its position at time $t$ is:

$$s = s_0 + v \cdot t$$

We will mostly take $s_0 = 0$ and measure $t$ from the start of the motion.

**4. The $s(t)$ graph (position against time).** We plot the time $t$ on the horizontal axis and the position $s$ on the vertical axis. Since $s = v \cdot t$, the graph is a **straight line through the origin** (if $s_0 = 0$).

- The gradient of the line equals the velocity: $v = \dfrac{\Delta s}{\Delta t}$.
- A steeper line means a higher velocity.
- A horizontal line means that the body is at rest ($v = 0$).

In the picture $v = 5\,\mathrm{m/s}$ and $s_0 = 0$. The triangle by the line shows that in $4\,\mathrm{s}$ (from $2\,\mathrm{s}$ to $6\,\mathrm{s}$) the position changes by $20\,\mathrm{m}$, so $v = \dfrac{20\,\mathrm{m}}{4\,\mathrm{s}} = 5\,\mathrm{m/s}$. The velocity can also be negative; that is why the vertical axis has negative positions too. In the app, predict what will happen before each move:

- Move the velocity from $0$ to $6\,\mathrm{m/s}$. Notice: the vertical side of the triangle grows together with the gradient.
- Set $v = -4\,\mathrm{m/s}$. Notice: the line falls, because the position decreases; the body moves in the negative direction, and after $8\,\mathrm{s}$ it is at $-32\,\mathrm{m}$.
- Go back to $v = 5\,\mathrm{m/s}$ and change only $s_0$. Notice: the line shifts upwards parallel to itself, and the gradient stays the same.

:::risba graf
opis: A graph of the position s against time t for the motion s = s₀ + v·t. The selected values are v = {v} m/s and s₀ = {n} m. The triangle between t = 2 s and t = 6 s has a horizontal side Δt = 4 s and a vertical side Δs = {4*v} m.
x: 0 .. 8 | 1 | t [s]
y: -40 .. 80 | 20 | s [m]
drsnik: v | -4 .. 6 | 1 | 5 | velocity v in metres per second
drsnik: n | 0 .. 20 | 5 | 0 | initial position s₀ in metres
f: n + v*x | modra debelo
črta: 2; n + 2*v -> 6; n + 2*v -> 6; n + 6*v | oranžna debelo
napis: 0,3; 70 | triangle: Δt = 4 s, Δs = {4*v} m | desno | oranžna
točka: 0; n
podnapis: v = {v} m/s and s₀ = {n} m: in every 4 s the position changes by {4*v} m.
:::

**5. The $v(t)$ graph (velocity against time).** We plot the velocity on the vertical axis. Since the velocity is constant, the graph is a **horizontal line** at the height $v$.

:::premisli
In the middle of a piece, the drummer of a marching brass band stops on the spot for $4\,\mathrm{s}$, then marches on as fast as before. What does this part of the $s(t)$ graph look like, and what does this part of the $v(t)$ graph look like?
---
On $s(t)$ there is a horizontal section: the position does not change. On $v(t)$ the line drops to $0$ for $4\,\mathrm{s}$ and then returns to its previous height. The vertical jumps are a simplification: in reality the drummer stops and speeds up again in a short, but not zero, time. Horizontal on $s(t)$ means at rest, while horizontal on $v(t)$ means constant velocity.
:::

In the simulation below, “Uniform motion in a straight line”, the position is labelled $x$. Switch between the graphs $x(t)$ and $v(t)$ and notice that $v(t)$ is horizontal for every velocity.

**6. The area under the $v(t)$ graph.** Under the horizontal line there is a rectangle with sides $v$ and $t$. Its area is $v \cdot t$. Therefore:

> The area under the $v(t)$ graph equals the change in position; for motion in one direction this is the distance travelled.

For $v < 0$ the rectangle lies below the $t$ axis; we count its area with a minus sign, and it gives the change in position in the negative direction.

In the picture $v = 3\,\mathrm{m/s}$ and $t = 8\,\mathrm{s}$, so the area is $3 \cdot 8 = 24$, that is $24\,\mathrm{m}$. In the app, move the sliders for the velocity and the time. Notice: twice the velocity or twice the time doubles the area and so the distance. The two graphs thus complement each other: the gradient of $s(t)$ is the height of $v(t)$, and the area under $v(t)$ is the change in position on $s(t)$.

:::risba graf
opis: A graph of velocity against time. The velocity is constant, v = {v} m/s, so the graph is a horizontal line. Below it, between t = 0 and t = {c} s, a rectangle with an area of {v*c} m is shaded; this is the change in position.
x: 0 .. 11 | 1 | t [s]
y: 0 .. 6 | 1 | v [m/s]
drsnik: v | 0,5 .. 5 | 0,5 | 3 | velocity v in metres per second
drsnik: c | 1 .. 10 | 1 | 8 | time of motion t in seconds
pravokotnik: 0; 0 .. c; v | zelena
f: v | modra debelo | 0 .. 10
napis: (c/2 + 5/2 + abs(c/2 - 5/2))/2; v + 0,45 | s = {v*c} m | sredina
podnapis: Area of the rectangle: {v} m/s · {c} s = {v*c} m
:::

**7. Average and instantaneous velocity.** The average speed is the total distance divided by the total time. The instantaneous speed is the speed at a chosen moment, as shown by the speedometer on a bicycle. In uniform motion they are equal (for $v < 0$, equal in size), because the $s(t)$ line has the same gradient everywhere. In accelerated motion they will differ.

## Rešeni primeri

### Example 1 (easier): calculating the distance and drawing graphs

A cyclist rides uniformly at a speed of $v = 5\,\mathrm{m/s}$. What distance does the cyclist cover in $4\,\mathrm{s}$? Make a table of values for the $s(t)$ graph.

**Podatki:** $v = 5\,\mathrm{m/s}$, $t = 4\,\mathrm{s}$, start at the origin ($s_0 = 0$)
**Iščemo:** the distance $s$ and a table of values for the $s(t)$ graph

:::formula
$s = v \cdot t$
:::

**Rešitev:**

1. The motion is uniform, so we use $s = v \cdot t$.
2. We put in the numbers: $s = 5\,\mathrm{m/s} \cdot 4\,\mathrm{s} = 20\,\mathrm{m}$.
3. The table of values (why: two points are enough for a straight line, the third serves as a check):

| $t\,(\mathrm{s})$ | $s\,(\mathrm{m})$ |
|---|---|
| $0$ | $0$ |
| $2$ | $10$ |
| $4$ | $20$ |

4. The points lie on a straight line through the origin. The $v(t)$ graph is a horizontal line at $5\,\mathrm{m/s}$.
5. Answer: in $4\,\mathrm{s}$ the cyclist covers a distance of $20\,\mathrm{m}$.

### Example 2: reading the speed from the graph $s(t)$

Tjaša is running uniformly while listening to music on her headphones. From the data of the app on her phone we draw the graph $s(t)$ of her position, measured from a bench in the park. The app started measuring when Tjaša was already a little past the bench, so the line does not pass through the origin. From the graph we read off the points $(2\,\mathrm{s},\ 14\,\mathrm{m})$ and $(6\,\mathrm{s},\ 30\,\mathrm{m})$. What is Tjaša's speed, and where was she at $t = 0$?

:::risba graf
opis: A graph of the position s against time t for Tjaša's run. The line starts at 6 m on the vertical axis and passes through the points (2; 14) and (6; 30). Between them is a triangle with a horizontal side Δt = 4 s and a vertical side Δs = 16 m.
x: 0 .. 8 | 1 | t [s]
y: 0 .. 40 | 10 | s [m]
f: 6 + 4*x | modra debelo | 0 .. 8
črta: 2; 14 -> 6; 14 -> 6; 30 | oranžna debelo
napis: 4; 14 | Δt = 4 s | pod | oranžna
napis: 6; 22 | Δs = 16 m | desno | oranžna
točka: 2; 14 | (2; 14) | nad levo
točka: 6; 30 | (6; 30) | nad levo
točka: 0; 6 | s₀ | desno
:::

**Podatki:** points on the line of the graph $s(t)$: $(2\,\mathrm{s},\ 14\,\mathrm{m})$ and $(6\,\mathrm{s},\ 30\,\mathrm{m})$
**Iščemo:** the velocity $v$ and the initial position $s_0$

:::formula
$v = \dfrac{\Delta s}{\Delta t}$, $\quad s = s_0 + v\,t$
:::

**Rešitev:**

1. The velocity is the gradient of the line, so we need two points: $\Delta s = 30\,\mathrm{m} - 14\,\mathrm{m} = 16\,\mathrm{m}$, $\Delta t = 6\,\mathrm{s} - 2\,\mathrm{s} = 4\,\mathrm{s}$.
2. $v = \dfrac{16\,\mathrm{m}}{4\,\mathrm{s}} = 4\,\mathrm{m/s}$.
3. A trap: $\dfrac{30\,\mathrm{m}}{6\,\mathrm{s}} = 5\,\mathrm{m/s}$ is wrong, because the line does not pass through the origin and $30\,\mathrm{m}$ is not the distance run in $6\,\mathrm{s}$.
4. Initial position: from the point $(2\,\mathrm{s},\ 14\,\mathrm{m})$ we go back by $2\,\mathrm{s}$, and the position decreases by $4\,\mathrm{m/s} \cdot 2\,\mathrm{s} = 8\,\mathrm{m}$. So $s_0 = 14\,\mathrm{m} - 8\,\mathrm{m} = 6\,\mathrm{m}$.
5. The equation of motion: $s = 6\,\mathrm{m} + 4\,\mathrm{m/s} \cdot t$. We check it at $t = 6\,\mathrm{s}$: $6 + 4 \cdot 6 = 30\,\mathrm{m}$. ✓
6. Answer: Tjaša runs at a speed of $4\,\mathrm{m/s}$; at $t = 0$ she was $6\,\mathrm{m}$ from the bench.

### Example 3 (harder): two bodies with different initial positions

At $t = 0$ a pedestrian is at $s_0 = 20\,\mathrm{m}$ and walks at a speed of $1.5\,\mathrm{m/s}$ in the positive direction. A cyclist starts at $t = 0$ at the origin ($s_0 = 0$) and rides at a speed of $5\,\mathrm{m/s}$ in the same direction. When and where does the cyclist catch up with the pedestrian? Who is ahead at $t = 3\,\mathrm{s}$, and by how much?

**Podatki:** pedestrian: $s_{0P} = 20\,\mathrm{m}$, $v_P = 1.5\,\mathrm{m/s}$; cyclist: $s_{0K} = 0$, $v_K = 5\,\mathrm{m/s}$; both start at $t = 0$ and move in the same (positive) direction
**Iščemo:** the time $t$ and the place $s$ where the cyclist catches up with the pedestrian; the distance between them at $t = 3\,\mathrm{s}$

:::formula
The equation of motion for each body: $s = s_0 + v\,t$; catching up means $s_K = s_P$
:::

**Rešitev:**

1. **Equations of motion** (why: each body has its own position as a function of time):
   - pedestrian: $s_P = 20 + 1.5\,t$,
   - cyclist: $s_K = 5\,t$.
2. **Catching up** means that they are at the same place: $s_K = s_P$.
3. $5\,t = 20 + 1.5\,t$, so $3.5\,t = 20$. Why $3.5$: every second the cyclist covers $3.5\,\mathrm{m}$ more than the pedestrian, so the lead of $20\,\mathrm{m}$ closes at a speed of $3.5\,\mathrm{m/s}$.
4. $t = \dfrac{20}{3.5} \approx 5.71\,\mathrm{s}$.
5. Place: $s_K = 5 \cdot 5.71 \approx 28.6\,\mathrm{m}$.
6. **We check** with the pedestrian: $20 + 1.5 \cdot 5.71 \approx 20 + 8.57 \approx 28.6\,\mathrm{m}$. ✓
7. **On the graph $s(t)$** the lines intersect at this point. The cyclist's line is steeper, while the pedestrian's line starts higher, at $20\,\mathrm{m}$. Before the intersection the pedestrian is ahead of the cyclist, after it the cyclist is ahead of the pedestrian.

:::risba graf
opis: Graphs of position against time for the pedestrian and the cyclist. The pedestrian's line starts at 20 m and rises gently to 32 m at 8 s. The cyclist's line goes steeply from the origin to 40 m at 8 s. The lines intersect at t approximately 5.7 s and s approximately 28.6 m.
x: 0 .. 8 | 1 | t [s]
y: 0 .. 40 | 10 | s [m]
f: 20 + 1,5*x | oranžna | 0 .. 8
f: 5*x | modra debelo | 0 .. 8
napis: 1; 21,5 | pedestrian | nad | oranžna
napis: 2; 5 | cyclist | desno | modra
črta: 5,714; 0 -> 5,714; 28,57 | siva črtkano
točka: 5,714; 28,57 | meeting | desno pod
črta: 3; 15 -> 3; 24,5 | oranžna črtkano
napis: 3; 19,75 | 9,5 m | levo | oranžna
:::

8. **At $t = 3\,\mathrm{s}$** the intersection is still to the right, so the pedestrian is ahead. On the graph the pedestrian's line is at $s_P = 20 + 1.5 \cdot 3 = 24.5\,\mathrm{m}$ and the cyclist's at $s_K = 5 \cdot 3 = 15\,\mathrm{m}$. The distance is the vertical difference between the lines: $24.5\,\mathrm{m} - 15\,\mathrm{m} = 9.5\,\mathrm{m}$.
9. Answer: the cyclist catches up with the pedestrian after approximately $5.71\,\mathrm{s}$, approximately $28.6\,\mathrm{m}$ from the origin. At $3\,\mathrm{s}$ the pedestrian is $9.5\,\mathrm{m}$ ahead of the cyclist.

### Example 4: your turn – how far away is the stage?

At a concert you see the drummer hit the cymbals, but you hear the sound $0.25\,\mathrm{s}$ later. Light reaches you almost instantly. How far from the stage are you standing? The speed of sound is $340\,\mathrm{m/s}$.

**Podatki:** $v = 340\,\mathrm{m/s}$, $t = 0.25\,\mathrm{s}$
**Iščemo:** the distance $s$ to the stage

:::formula
$s = v \cdot t$
:::

**Rešitev:**

1. Sound travels at a constant speed, so this is uniform motion in a straight line.
2. The delay of $0.25\,\mathrm{s}$ is exactly the time the sound needs from the stage to you, because light has almost no delay.
3. Put in the numbers and calculate it yourself, then check:

:::premisli
What is $s = 340\,\mathrm{m/s} \cdot 0.25\,\mathrm{s}$?
---
$s = 85\,\mathrm{m}$. You are standing $85\,\mathrm{m}$ from the stage, a little closer than Nika's speaker tower.
:::

## Pogoste napake

- **We confuse the $s(t)$ graph with a picture of the path.** Wrong: “The line goes up, so the body is climbing.” A graph is not a map; the vertical axis shows position, not height. Correction: a rising line means that the position increases with time, but the body may be moving on flat ground.
- **A horizontal line on $s(t)$ means constant velocity.** Wrong: “The line is straight and even, so the body moves uniformly.” On $s(t)$ a horizontal line means that the position does not change. Correction: horizontal on $s(t)$ is at rest ($v = 0$), horizontal on $v(t)$ is constant velocity.
- **Velocity from a single point.** Wrong: the line passes through $(20\,\mathrm{s},\ 70\,\mathrm{m})$, so $v = \dfrac{70}{20}$. This holds only if $s_0 = 0$; otherwise you forget that the body did not start at the origin. Correction: take two points and calculate $v = \dfrac{\Delta s}{\Delta t}$. The same goes for the area under $v(t)$: the width of the rectangle is $\Delta t$, not the final time.
- **The area under the wrong graph.** Wrong: “The distance is the area under the $s(t)$ graph.” An area has the unit of the product of the axes; for $v(t)$ this is $\mathrm{m/s} \cdot \mathrm{s} = \mathrm{m}$, but for $s(t)$ it is $\mathrm{m} \cdot \mathrm{s}$, which is not a distance. Correction: the distance is the area under $v(t)$, while on $s(t)$ the change in position is the difference between two readings on the vertical axis.
- **Mixing units.** Wrong: you multiply a speed in $\mathrm{m/s}$ by a time in minutes. The result is $60$ times too small. Correction: convert before calculating, $1\,\mathrm{min} = 60\,\mathrm{s}$.

## Povzetek

- Uniform motion in a straight line: a straight path, constant velocity.
- $v = \dfrac{s}{t}$, $s = v t$, with an initial position $s = s_0 + v t$.
- The $s(t)$ graph is a straight line, and its gradient is the velocity. A steeper line means a higher velocity, a horizontal one means at rest.
- The $v(t)$ graph is a horizontal line.
- The area under the $v(t)$ graph is the change in position; for motion in one direction this is the distance.
- When two bodies meet: we set their equations of motion equal, or find the intersection of the graphs.

## Drugače: Z analogijo

Uniform motion in a straight line is like music played to a **metronome**. The metronome ticks at a constant tempo, and at every tick the musician takes one equally long step forward.

- The **tempo** (how many steps per second) corresponds to the velocity. A faster tempo means more distance in the same second, so a steeper line on $s(t)$.
- A **constant tempo** is a horizontal line on $v(t)$: the velocity does not change during the piece.
- The **number of steps taken** corresponds to the distance: tempo times duration, just like $s = v \cdot t$.
- A **rest**, during which the musician stands still, is a horizontal section on $s(t)$.

If the conductor speeds up the tempo in the middle of the piece, the motion is no longer uniform and the $s(t)$ graph is no longer one single line but becomes steeper.

## Drugače: Korak za korakom s številkami

**Problem:** A motion is given by a table. Is it uniform? What is the velocity?

| $t\,(\mathrm{s})$ | $s\,(\mathrm{m})$ |
|---|---|
| $0$ | $10$ |
| $2$ | $16$ |
| $4$ | $22$ |
| $6$ | $28$ |

1. **Calculate the changes in position** in equal time steps: $16 - 10 = 6$, $22 - 16 = 6$, $28 - 22 = 6$ (each in $2\,\mathrm{s}$).
2. **Compare.** The changes are equal, so the motion is uniform. If they differed, it would not be.
3. **Velocity:** $v = \dfrac{6\,\mathrm{m}}{2\,\mathrm{s}} = 3\,\mathrm{m/s}$.
4. **Initial position:** at $t = 0$ it is $s_0 = 10\,\mathrm{m}$.
5. **Equation:** $s = 10 + 3\,t$.
6. **Check** at $t = 6\,\mathrm{s}$: $10 + 3 \cdot 6 = 28\,\mathrm{m}$. ✓
7. **The $s(t)$ graph:** a straight line that starts at $10\,\mathrm{m}$ on the vertical axis. **The $v(t)$ graph:** a horizontal line at $3\,\mathrm{m/s}$.

## Drugače: Bolj natančno

In general the velocity of a body is defined as the change in position over time:

$$v = \frac{\Delta s}{\Delta t} = \frac{s_2 - s_1}{t_2 - t_1}$$

Uniform motion in a straight line is motion in which this quotient is **the same for every choice** of $t_1$ and $t_2$. If we take $t_1 = 0$ (position $s_0$) and any $t_2 = t$ (position $s$), we get:

$$v = \frac{s - s_0}{t} \quad\Rightarrow\quad s = s_0 + v\,t$$

This is the equation of a straight line $y = k x + n$, where $k = v$ (the gradient) and $n = s_0$ (the intercept on the vertical axis). That is why the $s(t)$ graph really is a straight line.

If $v < 0$, the line falls. The body moves in the negative direction. Velocity therefore has a sign, which gives the direction of motion relative to the chosen positive direction. The distance (the length of the path covered), however, cannot decrease.

The area under $v(t)$: if $v$ is constant, the shape between the graph, the $t$ axis and the vertical lines at $0$ and $t$ is a rectangle with area $v t$, which is exactly $s - s_0$ (the change in position).

## Preveri se

? A body moves uniformly in a straight line with a velocity of $2\,\mathrm{m/s}$ and starts at the origin. Three descriptions match this motion, one does not. Which is the odd one out?
- The $s(t)$ graph passes through the point $(5\,\mathrm{s},\ 10\,\mathrm{m})$.
~ This description matches: $s = 2\,\mathrm{m/s} \cdot 5\,\mathrm{s} = 10\,\mathrm{m}$.
- The $v(t)$ graph is a horizontal line at $2\,\mathrm{m/s}$.
~ This description matches: the velocity is constant, so $v(t)$ is horizontal. Horizontal on $v(t)$ does not mean at rest.
- The area under the $v(t)$ graph from $0$ to $3\,\mathrm{s}$ is $6\,\mathrm{m}$.
~ This description matches: the rectangle $2\,\mathrm{m/s} \cdot 3\,\mathrm{s} = 6\,\mathrm{m}$ is the distance covered in three seconds.
+ The $v(t)$ graph is a rising straight line through the origin.
> A rising straight line through the origin is the shape of the $s(t)$ graph. On $v(t)$ it would mean that the velocity increases, but in uniform motion it is constant.

? The drummer of a marching band starts walking twice as fast as before. What happens to the graphs from that moment on?
+ From that moment the $s(t)$ line is twice as steep, and the $v(t)$ line rises to twice the height.
- Both lines become twice as steep.
~ The $v(t)$ graph stays horizontal, because the new velocity is constant again. Only $s(t)$ is steeper.
- The $s(t)$ line only shifts upwards, and its gradient stays the same.
~ A shift upwards means a different initial position $s_0$, not a higher velocity. The velocity is the gradient.
- Nothing changes, because the motion is still uniform.
~ It stays uniform, but with a different velocity: the gradient of $s(t)$ and the height of $v(t)$ are precisely the velocity.
- The $s(t)$ line becomes steeper, because the drummer is now walking uphill.
~ The $s(t)$ graph is not a picture of the path: the vertical axis shows position, not height. A steeper line means a higher velocity.
> The gradient of $s(t)$ is the velocity, and so is the height of the $v(t)$ line. Twice the velocity doubles both. Both remain straight lines: $s(t)$ bends upwards at that moment, $v(t)$ jumps higher.

? The graph shows the position of a trumpeter marching uniformly in a parade. Read the trumpeter's speed from the graph.
:::risba graf
opis: A graph of the position s in metres against time t in seconds. The line starts at the point (0; 10) and rises steadily to the point (8; 22). The grid has divisions of 1 s and 2 m.
x: 0 .. 8 | 1 | t [s]
y: 0 .. 24 | 2 | s [m]
f: 10 + 1,5*x | modra debelo | 0 .. 8
točka: 0; 10
točka: 8; 22
:::
= 1.5 m/s | 0.05
~ 2.75 | You divided $22\,\mathrm{m}$ by $8\,\mathrm{s}$, but the line does not start at the origin. Take $\Delta s = 22\,\mathrm{m} - 10\,\mathrm{m}$.
~ 1.25 | You divided $10\,\mathrm{m}$ by $8\,\mathrm{s}$: the initial position $10\,\mathrm{m}$ is not the change in position.
~ 0.67 | You divided the time by the change in position ($8 : 12$). The velocity is $\dfrac{\Delta s}{\Delta t}$, not the other way round.
> In $8\,\mathrm{s}$ the position changes from $10\,\mathrm{m}$ to $22\,\mathrm{m}$, so $v = \dfrac{12\,\mathrm{m}}{8\,\mathrm{s}} = 1.5\,\mathrm{m/s}$.

? The graph shows the speed of a cyclist. Luka calculates what distance she covers from $2\,\mathrm{s}$ to $7\,\mathrm{s}$: (1) from the graph he reads $v = 4\,\mathrm{m/s}$; (2) the distance is the area under the $v(t)$ graph; (3) the width of the rectangle is $7\,\mathrm{s}$; (4) $s = 4\,\mathrm{m/s} \cdot 7\,\mathrm{s} = 28\,\mathrm{m}$. Which step is wrong?
:::risba graf
opis: A graph of velocity against time. A horizontal line at 4 m/s from 0 to 8 s. Between t = 2 s and t = 7 s a rectangle is shaded under the line.
x: 0 .. 8 | 1 | t [s]
y: 0 .. 5 | 1 | v [m/s]
pravokotnik: 2; 0 .. 7; 4 | zelena
f: 4 | modra debelo | 0 .. 8
:::
- Step (1)
~ The line really is at $4\,\mathrm{m/s}$.
- Step (2)
~ The area under $v(t)$ really is the distance (the cyclist rides in one direction).
+ Step (3)
- None, the calculation is correct.
~ $28\,\mathrm{m}$ is the distance from $0$ to $7\,\mathrm{s}$. The rectangle starts at $2\,\mathrm{s}$.
> The width of the rectangle is $\Delta t = 7\,\mathrm{s} - 2\,\mathrm{s} = 5\,\mathrm{s}$, so $s = 4\,\mathrm{m/s} \cdot 5\,\mathrm{s} = 20\,\mathrm{m}$.

? A brass band marches uniformly in a parade at a speed of $1.2\,\mathrm{m/s}$. How many metres does it cover in $5\,\mathrm{min}$?
= 360 m | 1
~ 6 | You multiplied by minutes: $1.2 \cdot 5$. The speed is in $\mathrm{m/s}$, so first convert $5\,\mathrm{min} = 300\,\mathrm{s}$.
~ 250 | That is $300 : 1.2$. At a constant speed you get the distance by multiplying: $s = v \cdot t$.
~ 0.24 | That is $1.2 : 5$. Speed divided by time is not distance.
> First the units: $5\,\mathrm{min} = 300\,\mathrm{s}$. Then $s = 1.2\,\mathrm{m/s} \cdot 300\,\mathrm{s} = 360\,\mathrm{m}$.

? A cyclist is catching up with a pedestrian. Put in order the steps with which you calculate when and where the cyclist catches up.
1. For each body write down the equation of motion $s = s_0 + v\,t$.
2. Set the positions of the two bodies equal.
3. From the resulting equation find the time $t$.
4. Put the time into one of the equations of motion and calculate the meeting place.
5. Check the place with the equation of the other body.
> First you need both equations, then the condition for meeting (equal positions), from it the time, from the time the place, and finally the check.

<<RACUN
vrednost: 102/340 | 0.3
vrednost: 5*34 | 170
vrednost: 5*4 | 20
vrednost: (30-14)/(6-2) | 4
vrednost: 14-4*2 | 6
vrednost: 6+4*6 | 30
resi: 5*t=20+1.5*t | t | 40/7
vrednost: 20+1.5*3 | 24.5
vrednost: 24.5-5*3 | 9.5
vrednost: 20/3.5 | 5.71
vrednost: 5*40/7 | 28.6
vrednost: 340*0.25 | 85
vrednost: 3*8 | 24
vrednost: (16-10)/2 | 3
vrednost: 10+3*6 | 28
vrednost: 2*5 | 10
vrednost: (22-10)/8 | 1.5
vrednost: 4*(7-2) | 20
vrednost: 1.2*5*60 | 360
enote: 1.2*m/s*300*s | 360*m
>>

:::simboli
v | velocity | v = \dfrac{\Delta s}{\Delta t} | m/s
s | position (distance from the origin, with a sign) | s = s_0 + v\,t | m
s_0 | initial position | | m | we often take s₀ = 0
t | time | | s
s_1, s_2 | positions at times t₁ and t₂ | | m
t_1, t_2 | times of two observations | | s
s_K | position of the cyclist | | m
s_P | position of the pedestrian | | m
s_{0P}, s_{0K} | initial positions of the pedestrian and the cyclist | | m
v_P, v_K | velocities of the pedestrian and the cyclist | | m/s
:::
