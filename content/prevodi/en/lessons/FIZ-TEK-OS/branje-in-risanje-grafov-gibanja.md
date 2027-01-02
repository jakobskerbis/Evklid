---
izvirnik: 358075d40c67
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At a school competition you were given the speed graph of a plate on a conveyor belt in a sushi restaurant. The line on the graph is horizontal from start to finish, at the height $0.2\,\mathrm{m/s}$. Your classmate Luka says at once: “A horizontal line means that nothing is happening. The plate is standing still.”

Is he right? A graph of motion is like a recipe: every part tells you something, but only if you know how to read it. In competitions, almost every motion problem is given with a graph or asks you to draw one. Once you can read them, you can get the position, speed, acceleration and distance from a single picture without doing sums in your head. By the end of the explanation you will know where Luka went wrong.

## Razlaga

We will build the graph piece by piece. After each piece there is a short question; answer it before you go on.

**1. The distance graph $s(t)$.** Marko the cook walks from the cooker to the fridge, spends some time there choosing ingredients, then slowly carries a heavy pot to the table at the end of the kitchen. On the horizontal axis we plot the **time** $t$, on the vertical axis the **distance** $s$, which is how far Marko has walked from the cooker. Every point of the graph says: at this time he was this many metres away.

:::risba graf
opis: Graph of the distance s in metres against the time t in seconds. Section A goes from the point (0, 0) to (4, 6), section B is horizontal from (4, 6) to (10, 6), section C goes from (10, 6) to (16, 9).
x: 0 .. 16 | 2 | t [s]
y: 0 .. 10 | 2 | s [m]
črta: 0; 0 -> 4; 6 -> 10; 6 -> 16; 9 | modra debelo
napis: 2; 3 | A | nad levo
napis: 7; 6 | B | nad
napis: 13; 7,5 | C | nad levo
podnapis: Marko in the kitchen: walking to the fridge (A), choosing (B), carrying the pot (C).
:::

*Preveri:* where was Marko at $t = 2\,\mathrm{s}$? *(Odgovor: $3\,\mathrm{m}$ from the cooker, the point lies in the middle of section A.)*

**2. The gradient is the speed.** In section A Marko walked $6\,\mathrm{m}$ in $4\,\mathrm{s}$. We denote the change in distance by $\Delta s$ (read “delta s”) and the elapsed time by $\Delta t$. Their ratio is the **gradient** of the graph and at the same time the speed:

$$v = \frac{\Delta s}{\Delta t}$$

In section A: $v = \dfrac{6\,\mathrm{m}}{4\,\mathrm{s}} = 1.5\,\mathrm{m/s}$. In section C we have $\Delta s = 9\,\mathrm{m} - 6\,\mathrm{m} = 3\,\mathrm{m}$ and $\Delta t = 16\,\mathrm{s} - 10\,\mathrm{s} = 6\,\mathrm{s}$, so $v = \dfrac{3\,\mathrm{m}}{6\,\mathrm{s}} = 0.5\,\mathrm{m/s}$. A steeper section means faster walking.

:::premisli
What is Marko's speed in section B? Predict it from the shape of the section, do not calculate.
---
Zero. The section is horizontal: time passes but the distance stays $6\,\mathrm{m}$, so $\Delta s = 0$ and $v = 0$. On the graph $s(t)$ a horizontal part means **rest**.
:::

**3. The speed graph $v(t)$.** From the gradients we draw a new graph: on the vertical axis we now plot the speed. In each section the speed is constant, so each part is a horizontal line at the height given by the gradient. The shaded rectangles under the lines will have their turn in step 4.

:::risba graf
opis: Graph of the speed v in metres per second against the time t in seconds. From 0 to 4 s the speed is 1.5 m/s, from 4 to 10 s it is 0, from 10 to 16 s it is 0.5 m/s. Under the first part is a rectangle with area 6 m, under the third a rectangle with area 3 m.
x: 0 .. 16 | 2 | t [s]
y: 0 .. 2 | 0,5 | v [m/s]
pravokotnik: 0; 0 .. 4; 1,5 | zelena ozadje
pravokotnik: 10; 0 .. 16; 0,5 | zelena ozadje
črta: 0; 1,5 -> 4; 1,5 | modra debelo
črta: 4; 0 -> 10; 0 | modra debelo
črta: 10; 0,5 -> 16; 0,5 | modra debelo
napis: 2; 0,75 | 6 m | sredina
napis: 13; 0,25 | 3 m | sredina
:::

Now you can judge Luka's claim. A horizontal line on the graph $v(t)$ at $0.2\,\mathrm{m/s}$ means that the plate is moving at the same speed all the time: **uniform motion**. The plate would be standing still only if the line lay on the time axis, at $v = 0$. Luka mixed up the speed graph with the distance graph.

*Preveri:* what is the graph $v(t)$ like for a cook who stands by the cooker for a whole minute? *(Odgovor: a horizontal line on the $t$-axis, at $v = 0$.)*

**4. The area under the graph $v(t)$ is the distance.** Under section A is a rectangle with sides $4\,\mathrm{s}$ and $1.5\,\mathrm{m/s}$. Its area is $4\,\mathrm{s} \cdot 1.5\,\mathrm{m/s} = 6\,\mathrm{m}$, which is exactly the distance in section A. This is no coincidence: in uniform motion $s = v \cdot t$, and that is precisely “height times width”. Under section C is a rectangle with area $0.5\,\mathrm{m/s} \cdot 6\,\mathrm{s} = 3\,\mathrm{m}$. Altogether $6\,\mathrm{m} + 3\,\mathrm{m} = 9\,\mathrm{m}$, the same as at the end of the graph $s(t)$.

*Preveri:* the conveyor belt from the introduction carries the plate for $30\,\mathrm{s}$. What is the area under its graph? *(Odgovor: $0.2\,\mathrm{m/s} \cdot 30\,\mathrm{s} = 6\,\mathrm{m}$, that is how far the plate travels.)*

**5. Accelerated motion.** The cook pushes a trolley of dishes so that it accelerates uniformly: in $4\,\mathrm{s}$ it reaches a speed of $2\,\mathrm{m/s}$. The graph $v(t)$ is now a sloping straight line through the origin. Its gradient is the **acceleration** $a$, the change in speed in each second:

$$a = \frac{\Delta v}{\Delta t}$$

Here $a = \dfrac{2\,\mathrm{m/s}}{4\,\mathrm{s}} = 0.5\,\mathrm{m/s^2}$. The area under the graph is now a triangle: $\dfrac{4\,\mathrm{s} \cdot 2\,\mathrm{m/s}}{2} = 4\,\mathrm{m}$. The rule “the area is the distance” holds for every shape of graph, not only for a rectangle.

:::premisli
What is the graph $s(t)$ for this trolley like: a straight line, a curve that gets steeper and steeper, or a curve that gets flatter and flatter? Why?
---
A curve that gets steeper and steeper. The gradient of the graph $s(t)$ is the speed, and the speed increases all the time. In each second the trolley covers more than in the previous one, so the graph rises faster and faster.
:::

*Preveri:* what does a sloping straight line that falls towards the $t$-axis mean on the graph $v(t)$? *(Odgovor: the object is slowing down uniformly; the gradient and the acceleration are negative.)*

**6. A strategy for competitions.** When you are given a graph, first ask yourself what is on the vertical axis. With $s(t)$ you look for the **gradient** (speed), with $v(t)$ you look for the **gradient** (acceleration) and the **area** (distance). Cut the graph into sections where the shape is simple and deal with each one separately. If you are drawing a graph from a text, first write out the times at which something changes.

## Rešeni primeri

### Example 1: a robot vacuum cleaner in the kitchen

The graph shows the distance covered by a robot vacuum cleaner that is cleaning the kitchen. What is its speed in the first $20\,\mathrm{s}$? How long does it stand still? How many metres has it travelled by $t = 40\,\mathrm{s}$?

:::risba graf
opis: Graph of the distance s in metres against the time t in seconds for a robot vacuum cleaner. From (0, 0) to (20, 6) the graph rises uniformly, from 20 to 30 s it is horizontal at 6 m, from (30, 6) to (50, 10) it rises again.
x: 0 .. 50 | 10 | t [s]
y: 0 .. 12 | 2 | s [m]
črta: 0; 0 -> 20; 6 -> 30; 6 -> 50; 10 | modra debelo
:::

**Podatki:** readings from the graph: from $0$ to $20\,\mathrm{s}$ the distance increases from $0$ to $6\,\mathrm{m}$; from $20$ to $30\,\mathrm{s}$ it stays $6\,\mathrm{m}$; from $30$ to $50\,\mathrm{s}$ it increases from $6$ to $10\,\mathrm{m}$
**Iščemo:** the speed $v_1$ in the first section, the time at rest and the distance at $t = 40\,\mathrm{s}$

:::formula
The speed is the gradient of the graph $s(t)$: $v = \dfrac{\Delta s}{\Delta t}$
:::

**Rešitev:**

1. The first section: $v_1 = \dfrac{6\,\mathrm{m}}{20\,\mathrm{s}} = 0.3\,\mathrm{m/s}$.
2. The horizontal part lasts from $20$ to $30\,\mathrm{s}$, so the vacuum cleaner stands still for $10\,\mathrm{s}$ (perhaps it is turning round or emptying its container).
3. The third section has the gradient $v_3 = \dfrac{10\,\mathrm{m} - 6\,\mathrm{m}}{50\,\mathrm{s} - 30\,\mathrm{s}} = 0.2\,\mathrm{m/s}$; we need it because $t = 40\,\mathrm{s}$ lies in this section.
4. From $30$ to $40\,\mathrm{s}$ it travels another $0.2\,\mathrm{m/s} \cdot 10\,\mathrm{s} = 2\,\mathrm{m}$, altogether $6\,\mathrm{m} + 2\,\mathrm{m} = 8\,\mathrm{m}$.
5. Answer: in the first $20\,\mathrm{s}$ it moves at a speed of $0.3\,\mathrm{m/s}$, it stands still for $10\,\mathrm{s}$, and by $t = 40\,\mathrm{s}$ it has travelled $8\,\mathrm{m}$.

### Example 2: a waiter with a tray

A waiter with soup on his tray accelerates uniformly from rest for $2\,\mathrm{s}$ until he reaches a speed of $1.2\,\mathrm{m/s}$. Then he walks at this speed for $5\,\mathrm{s}$, and after that he comes to a uniform stop at the table in $1\,\mathrm{s}$. Draw the graph $v(t)$. What is the acceleration in the first part, and how far is the table from the kitchen?

**Podatki:** initial speed $0$; accelerating $t_1 = 2\,\mathrm{s}$; maximum speed $v = 1.2\,\mathrm{m/s}$; uniform walking $t_2 = 5\,\mathrm{s}$; braking $t_3 = 1\,\mathrm{s}$
**Iščemo:** the acceleration $a$ and the total distance $s$

:::formula
$a = \dfrac{\Delta v}{\Delta t}$; the distance is the area under the graph $v(t)$ (triangle, rectangle, triangle)
:::

**Rešitev:**

1. The graph $v(t)$: a straight line from $(0, 0)$ to $(2\,\mathrm{s}, 1.2\,\mathrm{m/s})$, a horizontal line to $t = 7\,\mathrm{s}$, then a straight line to $(8\,\mathrm{s}, 0)$. The shape is a trapezium (picture below the solution).
2. Acceleration: $a = \dfrac{1.2\,\mathrm{m/s}}{2\,\mathrm{s}} = 0.6\,\mathrm{m/s^2}$.
3. First triangle: $s_1 = \dfrac{2\,\mathrm{s} \cdot 1.2\,\mathrm{m/s}}{2} = 1.2\,\mathrm{m}$.
4. Rectangle: $s_2 = 5\,\mathrm{s} \cdot 1.2\,\mathrm{m/s} = 6\,\mathrm{m}$.
5. Second triangle: $s_3 = \dfrac{1\,\mathrm{s} \cdot 1.2\,\mathrm{m/s}}{2} = 0.6\,\mathrm{m}$.
6. We add them up, because the sections follow one after another: $s = 1.2\,\mathrm{m} + 6\,\mathrm{m} + 0.6\,\mathrm{m} = 7.8\,\mathrm{m}$.
7. Answer: the waiter accelerates at $0.6\,\mathrm{m/s^2}$, and the table is $7.8\,\mathrm{m}$ from the kitchen.

:::risba graf
opis: Graph of the speed v in metres per second against the time t in seconds for the waiter. From (0, 0) to (2, 1.2) the speed increases uniformly, from 2 to 7 s it is constant at 1.2 m/s, from (7, 1.2) to (8, 0) it decreases uniformly. The shape under the graph is a trapezium.
x: 0 .. 8 | 1 | t [s]
y: 0 .. 1,6 | 0,4 | v [m/s]
črta: 0; 0 -> 2; 1,2 -> 7; 1,2 -> 8; 0 | modra debelo
:::

### Example 3: the kitchen lift (the question in reverse)

A kitchen lift raises plates from the kitchen in the basement to the restaurant $6\,\mathrm{m}$ higher. For the first $2\,\mathrm{s}$ it accelerates uniformly, then it moves at a constant speed, and for the last $2\,\mathrm{s}$ it slows down uniformly to a stop. The ride takes $8\,\mathrm{s}$. What is the maximum speed of the lift, and what is the acceleration at the start?

**Podatki:** distance $s = 6\,\mathrm{m}$; total time $t = 8\,\mathrm{s}$; accelerating $2\,\mathrm{s}$; braking $2\,\mathrm{s}$; it starts and finishes at rest
**Iščemo:** the maximum speed $v_{\max}$ and the acceleration $a$

:::formula
The area of the trapezium under the graph $v(t)$: $s = v_{\max} \cdot \dfrac{t + t_\mathrm{e}}{2}$, where $t_\mathrm{e}$ is the time of travel at constant speed; then $a = \dfrac{v_{\max}}{2\,\mathrm{s}}$
:::

**Rešitev:**

1. The graph $v(t)$ is a trapezium: the base on the $t$-axis is $8\,\mathrm{s}$ long, and the top side is the time at constant speed.
2. Time at constant speed: $t_\mathrm{e} = 8\,\mathrm{s} - 2\,\mathrm{s} - 2\,\mathrm{s} = 4\,\mathrm{s}$.
3. The height of the trapezium is the unknown $v_{\max}$, and the area must be the distance $6\,\mathrm{m}$: $v_{\max} \cdot \dfrac{8\,\mathrm{s} + 4\,\mathrm{s}}{2} = 6\,\mathrm{m}$.
4. Calculate $v_{\max}$ yourself and then the acceleration as well, then check:

:::premisli
What are $v_{\max}$ and $a$?
---
From $v_{\max} \cdot 6\,\mathrm{s} = 6\,\mathrm{m}$ it follows that $v_{\max} = 1\,\mathrm{m/s}$. Acceleration: $a = \dfrac{1\,\mathrm{m/s}}{2\,\mathrm{s}} = 0.5\,\mathrm{m/s^2}$. The lift moves at $1\,\mathrm{m/s}$ at most and accelerates at $0.5\,\mathrm{m/s^2}$ at the start.
:::

## Pogoste napake

- **The graph as a picture of the path.** “The graph $s(t)$ goes up, so the trolley was going uphill.” A graph is not a map: the vertical axis is the distance, not the height. A graph that rises only means that the distance is increasing. Always read the label on the vertical axis first.
- **Horizontal means rest, whatever the graph.** This was Luka's mistake. A horizontal part of the graph $s(t)$ means rest, but a horizontal part of the graph $v(t)$ means uniform motion. On the graph $v(t)$ the object is standing still only where the line is on the $t$-axis.
- **Speed from a single point.** For a section that does not start at the origin, a pupil calculates $v = \dfrac{s}{t}$ with the values at the end of the section. The correct ratio is that of the **changes** $\dfrac{\Delta s}{\Delta t}$: subtract the start of the section from its end.
- **A triangle calculated as a rectangle.** When accelerating from rest, the distance is half of the product $t \cdot v$, because the shape under the graph is a triangle. Anyone who forgets to divide by $2$ gets twice the distance.
- **The intersection of the graphs $v(t)$ is a meeting.** If the speed graphs of two trolleys cross, at that moment they have the **same speed**, but not necessarily the same position. To meet, they need the same position: read it from the graph $s(t)$ or, if the trolleys start at the same place, compare the areas under the graphs $v(t)$.

## Povzetek

- Graph $s(t)$: the gradient $\dfrac{\Delta s}{\Delta t}$ is the speed; a horizontal part means rest, a steeper part a higher speed.
- Graph $v(t)$: a horizontal line is uniform motion, and on the $t$-axis it is rest; the gradient $\dfrac{\Delta v}{\Delta t}$ is the acceleration.
- The area under the graph $v(t)$ is the distance (rectangle, triangle, trapezium); with a triangle, do not forget to divide by $2$.
- In accelerated motion the graph $s(t)$ is a curve that gets steeper and steeper.
- Strategy: read the axes, cut the graph into simple sections, and in reverse problems set the area equal to the known distance.

## Drugače: Na sliki

The three basic kinds of motion (rest, uniform and uniformly accelerated) and their graphs:

| Motion | $s(t)$ | $v(t)$ |
|---|---|---|
| $v = 0$ | horizontal | on the axis |
| $v$ constant | straight line | horizontal |
| $v$ increasing | curve | straight line |

In the last row the graph $s(t)$ is a curve that gets steeper and steeper, and the graph $v(t)$ is a sloping straight line that rises.

The graph below shows the distance covered by the trolley from part 5 of the explanation. Compare it with the graph $v(t)$, where there was a triangle with area $4\,\mathrm{m}$: the curve ends exactly at $4\,\mathrm{m}$.

:::risba graf
opis: Graph of the distance s in metres for a trolley that accelerates from rest at 0.5 m/s². The curve starts horizontally at the origin and gets steeper and steeper; at t = 4 s it reaches 4 m.
x: 0 .. 5 | 1 | t [s]
y: 0 .. 5 | 1 | s [m]
f: 0.25*x^2 | modra | 0 .. 4
točka: 4; 4 | (4 s; 4 m) | levo
:::

In the simulation “Graphs of uniform motion” below, set the speed first to $4\,\mathrm{m/s}$, then to $8\,\mathrm{m/s}$, and look at the graph $x(t)$ both times (the position graph; when the motion is only forwards, it is the same as the distance graph $s(t)$). Notice that at twice the speed the line is twice as steep. Then switch to $v(t)$ and look at the shaded area: this is the distance travelled.

## Drugače: Bolj natančno

**Position and distance.** So far Marko has only moved forwards. But what if he goes back? For this, physicists draw a graph of the **position** $x(t)$: how many metres the object is from a chosen point, say from the cooker. If Marko returns from $9\,\mathrm{m}$ to the cooker in $6\,\mathrm{s}$, the graph $x(t)$ falls from $9\,\mathrm{m}$ to $0$. The gradient is negative: $v = \dfrac{0 - 9\,\mathrm{m}}{6\,\mathrm{s}} = -1.5\,\mathrm{m/s}$. The minus tells you the direction, not “less than no speed”. The distance walked, however, does not get smaller: $9\,\mathrm{m}$ there and $9\,\mathrm{m}$ back is $18\,\mathrm{m}$.

**Area below the axis.** When an object is coming back, its velocity is negative, so on the graph $v(t)$ this part lies below the $t$-axis. For the **position** this area is subtracted, but for the **distance** it is added.

**Instantaneous speed on a curve.** On a curved graph $s(t)$ the gradient is not the same everywhere. You get the speed at a chosen moment from the gradient of the **tangent**: a straight line that only just touches the curve at that point. In a competition, draw it with a ruler and read off two points on it that are far apart.

**Counting squares.** If the graph $v(t)$ is not made up of simple shapes, count the grid squares under it. One square is not $1\,\mathrm{m}$, but (the size of a division on the $v$-axis) times (the size of a division on the $t$-axis), for example $0.5\,\mathrm{m/s} \cdot 2\,\mathrm{s} = 1\,\mathrm{m}$.

## Preveri se

? Which statement about the distance graph $s(t)$ is correct?
- Where the graph rises, the object is moving upwards.
~ A graph is not a picture of the path. The vertical axis is the distance, so a rising graph only tells you that the distance is increasing, not that the object is going uphill.
- A horizontal part of the graph means uniform motion.
~ That is true for the graph $v(t)$. On $s(t)$ a horizontal part means that the distance is not changing: the object is at rest.
+ A steeper part of the graph means a higher speed.
- The area under the graph $s(t)$ is the distance travelled.
~ The distance is the area under the graph $v(t)$. On $s(t)$ you simply read the distance off the vertical axis.
> The gradient of the graph $s(t)$ is $\dfrac{\Delta s}{\Delta t}$, which is the speed. A steeper part means a higher speed.

? An ant is walking along a kitchen counter. The graph shows the distance it covers. Put the sections in order from the one with the highest speed to the one with the lowest.
:::risba graf
opis: Graph of the distance s in centimetres against the time t in seconds. Section A from (0, 0) to (2, 4), section B horizontal from (2, 4) to (5, 4), section C from (5, 4) to (6, 8), section D from (6, 8) to (10, 10).
x: 0 .. 10 | 1 | t [s]
y: 0 .. 10 | 2 | s [cm]
črta: 0; 0 -> 2; 4 -> 5; 4 -> 6; 8 -> 10; 10 | modra debelo
napis: 1; 2 | A | nad levo
napis: 3,5; 4 | B | nad
napis: 5,5; 6 | C | levo
napis: 8; 9 | D | nad levo
:::
1. section C
2. section A
3. section D
4. section B
> Gradients: C $\dfrac{4\,\mathrm{cm}}{1\,\mathrm{s}} = 4\,\mathrm{cm/s}$, A $\dfrac{4\,\mathrm{cm}}{2\,\mathrm{s}} = 2\,\mathrm{cm/s}$, D $\dfrac{2\,\mathrm{cm}}{4\,\mathrm{s}} = 0.5\,\mathrm{cm/s}$; B is horizontal, there the ant is standing still.

? A cook is pushing a trolley. The graph shows its speed. What distance does the trolley cover in $10\,\mathrm{s}$?
:::risba graf
opis: Graph of the speed v in metres per second against the time t in seconds. From (0, 0) to (3, 1.5) the speed increases uniformly, from 3 to 7 s it is constant at 1.5 m/s, from (7, 1.5) to (10, 0) it decreases uniformly.
x: 0 .. 10 | 1 | t [s]
y: 0 .. 2 | 0,5 | v [m/s]
črta: 0; 0 -> 3; 1,5 -> 7; 1,5 -> 10; 0 | modra debelo
:::
= 10.5 m | 0.1
~ 15 | You multiplied $1.5\,\mathrm{m/s}$ by the whole time $10\,\mathrm{s}$, as if the shape were a rectangle. The first and the last part are triangles.
~ 6 | You took only the middle part into account. The trolley also moves while it is speeding up and slowing down.
> Triangle $\dfrac{3 \cdot 1.5}{2} = 2.25\,\mathrm{m}$, rectangle $4 \cdot 1.5 = 6\,\mathrm{m}$, triangle $2.25\,\mathrm{m}$. Altogether $10.5\,\mathrm{m}$.

? Find the mistake in the solution. Problem: the graph $s(t)$ goes from the point $(10\,\mathrm{s}, 4\,\mathrm{m})$ to the point $(30\,\mathrm{s}, 8\,\mathrm{m})$. What is the speed in this section? Solution: (1) At the end of the section I read off $s = 8\,\mathrm{m}$ and $t = 30\,\mathrm{s}$. (2) $v = \dfrac{8\,\mathrm{m}}{30\,\mathrm{s}} \approx 0.27\,\mathrm{m/s}$. (3) Answer: $0.27\,\mathrm{m/s}$. Where is the mistake?
- In (1): the reading is wrong.
~ The reading is correct, the end of the section really is at $8\,\mathrm{m}$ and $30\,\mathrm{s}$. The problem is what you do with it.
+ In (2): you have to divide the changes, $\dfrac{8\,\mathrm{m} - 4\,\mathrm{m}}{30\,\mathrm{s} - 10\,\mathrm{s}} = 0.2\,\mathrm{m/s}$.
- The solution is correct.
~ The section does not start at the origin. The quotient $\dfrac{s}{t}$ at the end of the section mixes the earlier motion with the motion in this section.
> The speed is the gradient of the section, so $\dfrac{\Delta s}{\Delta t} = \dfrac{4\,\mathrm{m}}{20\,\mathrm{s}} = 0.2\,\mathrm{m/s}$.

? A waiter is carrying soup: first he accelerates, then he walks uniformly, and in front of the table he slows down uniformly to a stop. What does the graph of his distance $s(t)$ look like?
- Like a hill: first it rises, then it is flat, then it falls back to zero.
~ That is the shape of the graph $v(t)$, not $s(t)$. While you walk forwards, the distance never decreases.
+ First a curve that gets steeper and steeper, then a straight line, then a curve that gets flatter and flatter and ends horizontally.
- A single straight line from the origin to the table.
~ A straight line means a constant speed all the time. But the waiter accelerates at the start and slows down at the end.
> The gradient of $s(t)$ is the speed: it increases (the graph gets steeper), is constant (straight line), decreases to zero (the graph flattens out and becomes horizontal at the end).

:::simboli
s | distance | | m
t | time | | s
v | speed | v = \dfrac{\Delta s}{\Delta t} | m/s
\Delta s | change in distance in the section | | m
\Delta t | elapsed time of the section | | s
a | acceleration | a = \dfrac{\Delta v}{\Delta t} | m/s^2
\Delta v | change in speed | | m/s
v_{\max} | maximum speed of the lift | | m/s
t_\mathrm{e} | time of travel at constant speed | | s
:::

<<RACUN
vrednost: 6/4 | 1.5
vrednost: (9-6)/(16-10) | 0.5
vrednost: 1.5*4+0.5*6 | 9
vrednost: 2/4 | 0.5
vrednost: 4*2/2 | 4
vrednost: 6/20 | 0.3
vrednost: (10-6)/(50-30) | 0.2
vrednost: 6+0.2*10 | 8
vrednost: 1.2/2 | 0.6
vrednost: 2*1.2/2+5*1.2+1*1.2/2 | 7.8
vrednost: 8-2-2 | 4
resi: v*(8+4)/2=6 | v | 1
vrednost: 1/2 | 0.5
vrednost: 3*1.5/2+4*1.5+3*1.5/2 | 10.5
vrednost: (8-4)/(30-10) | 0.2
vrednost: 8/30 | 0.27
vrednost: 0.2*30 | 6
vrednost: (0-9)/6 | -1.5
enote: 1.5*m/s*4*s | 6*m
>>
