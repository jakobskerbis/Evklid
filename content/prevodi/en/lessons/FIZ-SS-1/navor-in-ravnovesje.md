---
izvirnik: 5fed4121c3be
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the playground, Neža with a mass of $25\,\mathrm{kg}$ and her father with $75\,\mathrm{kg}$ are sitting on a seesaw. Her father is three times heavier, and yet Neža can stay sitting at the bottom while her father hangs in the air. Her brother Tim does not believe it: “The heavier one always tips it. Where anyone sits makes no difference.”

The secret lies in where they sit. Neža sits right at the end, $1.5\,\mathrm{m}$ from the pivot, while her father moves up very close to the middle. You know the same thing from doors: at the handle they open easily, but right by the hinges they hardly move with the same force. The force is the same, but the effect is completely different.

The quantity that describes this is called **torque**. With it you can understand when a seesaw comes to rest, how you can use a bar to move a rock that you could not move with your hands, why the wind brings down a tall tree and when a rock on a slope tips over.

## Razlaga

**1. What you already know: balance of forces.** From Newton's laws you know: if the resultant force on a body is zero, the body is at rest or moves uniformly in a straight line. For a stone lying on the ground, its weight and the force of the ground are equal and opposite, so the stone is at rest.

**2. Where this is not enough.** Two children are pulling a fallen tree trunk that is lying on snow. The first pulls the left end with a force of $50\,\mathrm{N}$ perpendicular to the trunk, the second pulls the right end equally hard in the opposite direction. The resultant is zero. The trunk turns all the same. The sum of the forces tells you whether a body **moves along**, but not whether it **rotates**. For rotation it also matters **where** the force acts.

**3. Torque.** A body that can rotate rotates about an **axis** (for a tree this is the place at the roots, for a door the hinges). An experiment with a lever shows what counts in rotation: a weight of $4\,\mathrm{kg}$ at $0.2\,\mathrm{m}$ from the pivot balances $2\,\mathrm{kg}$ at $0.4\,\mathrm{m}$ or $1\,\mathrm{kg}$ at $0.8\,\mathrm{m}$. Half the weight needs twice the distance, but their product stays the same. That is why we describe the turning effect with a product.

The **line of action of a force** is the straight line on which the arrow of the force lies. The **lever arm** $r$ is the perpendicular distance from the axis to the line of action. The **torque** of a force is the product of the force and the lever arm:

$$M = F\,r$$

The unit is the newton metre, $\mathrm{N\,m}$. The torque is large if the force is large or if the lever arm is long.

Compare the two quantities:

| | force | torque |
|---|---|---|
| changes | the speed of motion | the speed of rotation |
| direction | direction of the force | direction of rotation (clockwise or anticlockwise) |
| unit | $\mathrm{N}$ | $\mathrm{N\,m}$ |
| equilibrium | the sum of the forces is $0$ | the sum of the torques is $0$ |

**4. The lever arm is not just any distance.** The lever arm is the distance to the **line of action**, not to the point where the force acts. Imagine a branch sticking out horizontally from the trunk. If you pull it down at the end, the line of action is vertical and the lever arm is the full length of the branch. If you pull at an angle, the line of action is closer to the axis and the lever arm is shorter than the branch.

:::premisli
At the end of a horizontal branch $2\,\mathrm{m}$ long, a force of $100\,\mathrm{N}$ acts along the branch, towards the trunk. What is the torque about the place where the branch grows out of the trunk? Guess before you read on.
---
Zero. The line of action of the force passes through the axis, so the lever arm is $0$ and $M = 100\,\mathrm{N} \cdot 0 = 0$. Such a force compresses the branch; it does not rotate it.
:::

In the picture the branch is a horizontal line segment from the axis O to the point where the force acts, $2\,\mathrm{m}$ to the right. The force of $100\,\mathrm{N}$ makes an angle of $60^\circ$ with the branch. The dashed line is the line of action, and the orange line segment from O perpendicular to the line of action is the lever arm. The branch, the lever arm and the line of action form a right-angled triangle with angles $60^\circ$ and $30^\circ$ and hypotenuse $2\,\mathrm{m}$. Such a triangle is half of an equilateral one, so the side on the line of action is half the hypotenuse, $1\,\mathrm{m}$. By Pythagoras' theorem the lever arm is $r = \sqrt{(2\,\mathrm{m})^2 - (1\,\mathrm{m})^2} \approx 1.73\,\mathrm{m}$, so $M \approx 173\,\mathrm{N\,m}$, not $200\,\mathrm{N\,m}$.

You get the same by resolving the force, which you know from the chapter on forces. The component perpendicular to the branch is $100\,\mathrm{N} \cdot \sin 60^\circ \approx 86.6\,\mathrm{N}$; its lever arm is the full length of the branch: $86.6\,\mathrm{N} \cdot 2\,\mathrm{m} \approx 173\,\mathrm{N\,m}$. The component along the branch, $50\,\mathrm{N}$, only stretches the branch. So the lever arm is just a shorter way of saying “only the perpendicular part of the force causes rotation”.

:::risba graf
opis: A branch 2 m long can rotate about the axis O at its left end. At the right end a force of 100 N acts at an angle of {a}° to the branch. The dashed line is the line of action of the force, the lever arm r is the perpendicular distance from O to the line of action: r = {2*sin(a*pi/180):.2} m, torque M = {200*sin(a*pi/180):.0} N m. In the app the angle is changed with a slider.
x: -1 .. 4,5 | 0,5 | m
y: -2,2 .. 3,4 | 0,5 | m
enako: da
oznake: ne
drsnik: a | 15 .. 165 | 5 | 60 | angle between the force and the branch in degrees
črta: 0; 0.6 -> 2; 0.6 | debelo
točka: 0; 0.6 | O | pod levo
črta: 2 - 2.4*cos(a*pi/180); 0.6 - 2.4*sin(a*pi/180) -> 2 + 2.4*cos(a*pi/180); 0.6 + 2.4*sin(a*pi/180) | siva črtkano
črta: 2; 0.6 -> 2.6; 0.6 | siva črtkano
puščica: 2; 0.6 -> 2 + 1.2*cos(a*pi/180); 0.6 + 1.2*sin(a*pi/180) |  |  | modra
napis: 2 + 0.75*cos(a*pi/180) + 0.3*sin(a*pi/180); 0.6 + 0.75*sin(a*pi/180) - 0.3*cos(a*pi/180) | F | sredina | modra
črta: 0; 0.6 -> 2 - 2*cos(a*pi/180)^2; 0.6 - 2*cos(a*pi/180)*sin(a*pi/180) | oranžna debelo
napis: 1 - cos(a*pi/180)^2; 0.6 - cos(a*pi/180)*sin(a*pi/180) | r | pod levo | oranžna
napis: 1; 0.6 - 0.6*floor(a/145) | branch 2 m | nad
napis: 2 + 0.45*cos(a*pi/360); 0.6 + 0.45*sin(a*pi/360) | {a}° | sredina
podnapis: Angle {a}°: lever arm r = {2*sin(a*pi/180):.2} m, torque M = {200*sin(a*pi/180):.0} N m
:::

In the app, move the slider for the angle. Notice: the lever arm is longest ($2\,\mathrm{m}$) at $90^\circ$, when the force is perpendicular to the branch. The closer the angle gets to $0^\circ$ or $180^\circ$, the closer the line of action passes to O: at $15^\circ$ and $165^\circ$ the lever arm is only $0.52\,\mathrm{m}$ and the torque $52\,\mathrm{N\,m}$, even though the force is $100\,\mathrm{N}$ all the time.

**5. The direction of torque.** Torque has a direction too: it turns a body either clockwise or anticlockwise. We count torques that turn in one direction as positive and the opposite ones as negative. On the seesaw from the introduction Neža turns it anticlockwise, her father clockwise. Neža's weight is $25\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \approx 245\,\mathrm{N}$, her father's $75\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \approx 736\,\mathrm{N}$. When her father sits $0.5\,\mathrm{m}$ from the axis, the torques are $245\,\mathrm{N} \cdot 1.5\,\mathrm{m} \approx 368\,\mathrm{N\,m}$ and $736\,\mathrm{N} \cdot 0.5\,\mathrm{m} \approx 368\,\mathrm{N\,m}$, and their sum is $+368\,\mathrm{N\,m} - 368\,\mathrm{N\,m} = 0$.

**6. Equilibrium of a rigid body.** A **rigid body** is a body that does not deform (a plank, a stone, a tree trunk). It is in equilibrium if **both** conditions hold at the same time:

- the sum of the forces is zero (the body does not start to move along),
- the sum of the torques about any axis is zero (the body does not start to rotate).

You already know the first condition; the second is new. We may choose the axis anywhere. The smartest choice is the point where an unknown force acts: its line of action passes through the axis, so its torque is zero and the force drops out of the equation.

**7. The lever.** A **lever** is a rigid body that rotates about a pivot, for example a bar with which you lift a stone. On one side of the pivot the load $F_2$ acts with lever arm $r_2$, on the other side your force $F_1$ with lever arm $r_1$. The lever is at rest when the sum of the torques is zero (point 6): $+F_1 r_1 - F_2 r_2 = 0$, so

$$F_1 r_1 = F_2 r_2$$

A longer lever arm means that a smaller force is needed. In the simulation below (Torque and the equilibrium of a lever, in the app), put a weight close to the pivot and find where on the other side you have to put a weight half as heavy. Notice: you find it at twice the lever arm; the ratio of the lever arms is the inverse of the ratio of the forces.

The seesaw from the introduction is such a lever. In the picture her father sits $1\,\mathrm{m}$ from the axis: his torque $736\,\mathrm{N} \cdot 1\,\mathrm{m} = 736\,\mathrm{N\,m}$ is larger than Neža's, $368\,\mathrm{N\,m}$, so his side goes down.

:::risba graf
opis: A seesaw with its axis in the middle. Neža, with a weight of 245 N, sits 1.5 m to the left of the axis; her father, with a weight of 736 N, sits {d} m to the right of the axis. Neža's torque is 368 N m, her father's torque {735.75*d:.0} N m. The side with the larger torque goes down; when the torques are equal, the seesaw is horizontal. In the app the father's distance is changed with a slider.
x: -2,5 .. 3,4 | 0,5 | position (m)
y: -0,5 .. 2,6 | 0,5 |
oznake: ne
oznakax: -2 | −2
oznakax: -1 | −1
oznakax: 1 | 1
oznakax: 2 | 2
drsnik: d | 0,3 .. 2 | 0,1 | 1 | father's distance from the axis in metres
lik: 0; 0,8 -> -0,3; 0 -> 0,3; 0 | siva polno
črta: -2.2; 0.8 + 0.25*sign(75*d - 37.5) -> 2.2; 0.8 - 0.25*sign(75*d - 37.5) | debelo
puščica: -1.5; 1.3 + 0.17*sign(75*d - 37.5) -> -1.5; 0.8 + 0.17*sign(75*d - 37.5) | Neža 245 N | levo | modra
puščica: d; 2.3 - 0.25*d/2.2*sign(75*d - 37.5) -> d; 0.8 - 0.25*d/2.2*sign(75*d - 37.5) | father 736 N | desno | modra
podnapis: Father {d} m from the axis: Neža's torque 368 N m, father's torque {735.75*d:.0} N m
:::

In the app, move the father towards the axis. At $0.5\,\mathrm{m}$ the torques are equal and the seesaw is horizontal: a force three times larger on a lever arm three times shorter. Even closer to the axis, Neža tips it. Tim was wrong: what counts is the torque, not just the weight.

:::premisli
You want to move a rock with a bar. Is it better to place the stone on which you rest the bar as a pivot closer to the rock or closer to your hands? Why?
---
Closer to the rock. That way the lever arm of the load is short and your lever arm is long. Since $F_1 r_1 = F_2 r_2$ must hold, with a long lever arm $r_1$ a small force $F_1$ is enough.
:::

**8. Centre of gravity.** Weight acts on every bit of a body. When we calculate torques, we replace it with a single force $F_\mathrm{g} = m\,g$ that acts at the **centre of gravity**. For a uniform trunk or plank the centre of gravity is in the middle. For a fallen tree that is thicker at the root end, it is closer to the roots.

A body standing on a surface does not tip over as long as the vertical line through its centre of gravity falls **within the base of support**, that is, the area between the points where the body touches the surface. A rock on a slope or a leaning tree tips over when the centre of gravity passes beyond the edge of the support: then the weight creates a torque that turns the body outwards.

:::risba graf
opis: A cuboid 1 m wide and 2 m high is tilted by {b}° about its bottom right edge. The centre of gravity T is at its centre. The horizontal distance of T from the edge is {0.5*cos(b*pi/180) - sin(b*pi/180):.2} m; positive means that T is above the support, negative that it is beyond the edge. In the app the tilt is changed with a slider.
x: -2 .. 2 | 0,5 | m
y: -0,3 .. 2,5 | 0,5 | m
enako: da
oznake: ne
drsnik: b | 0 .. 40 | 1 | 15 | tilt of the cuboid in degrees
črta: -2; 0 -> 2; 0 | siva
lik: 0; 0 -> -cos(b*pi/180); sin(b*pi/180) -> -cos(b*pi/180) + 2*sin(b*pi/180); sin(b*pi/180) + 2*cos(b*pi/180) -> 2*sin(b*pi/180); 2*cos(b*pi/180) | modra
točka: -0.5*cos(b*pi/180) + sin(b*pi/180); 0.5*sin(b*pi/180) + cos(b*pi/180) | T | levo
črta: -0.5*cos(b*pi/180) + sin(b*pi/180); 0.5*sin(b*pi/180) + cos(b*pi/180) -> -0.5*cos(b*pi/180) + sin(b*pi/180); 0 | oranžna črtkano
točka: 0; 0 | edge | pod desno
podnapis: Tilt {b}°: horizontal distance of T from the edge {0.5*cos(b*pi/180) - sin(b*pi/180):.2} m (positive: above the support, negative: beyond the edge)
:::

In the picture the cuboid is tilted by $15^\circ$ and the vertical line through the centre of gravity still falls $0.22\,\mathrm{m}$ to the left of the edge: when you let it go, its weight turns the cuboid back onto the surface. In the app, increase the tilt. At approximately $27^\circ$ the centre of gravity is exactly above the edge; at a larger tilt the vertical line falls beyond the edge and the cuboid tips over. A higher centre of gravity or a narrower base means that a smaller tilt is enough.

## Rešeni primeri

### Example 1: wind on the crown of a tree

The wind pushes the crown of a young tree with a horizontal force of approximately $400\,\mathrm{N}$. The force acts $6\,\mathrm{m}$ above the ground, and the trunk is vertical. What is the torque about the foot of the tree? What would it be if the same force acted $0.5\,\mathrm{m}$ above the ground?

**Podatki:** $F = 400\,\mathrm{N}$ horizontally, $r_1 = 6\,\mathrm{m}$, $r_2 = 0.5\,\mathrm{m}$
**Iščemo:** the torques $M_1$ and $M_2$

:::formula
$M = F\,r$, the lever arm is the vertical distance from the ground to the horizontal line of action
:::

**Rešitev:**

1. The force is horizontal and the trunk vertical, so the lever arm is simply the height at which the force acts.
2. High up: $M_1 = 400\,\mathrm{N} \cdot 6\,\mathrm{m} = 2400\,\mathrm{N\,m}$.
3. Low down: $M_2 = 400\,\mathrm{N} \cdot 0.5\,\mathrm{m} = 200\,\mathrm{N\,m}$.
4. Answer: the torque at the crown is $2400\,\mathrm{N\,m}$, near the foot only $200\,\mathrm{N\,m}$, twelve times less. For the same force, what decides is where the wind hits the tree.

### Example 2: a rock on a mountain path

After a storm a rock with a mass of approximately $245\,\mathrm{kg}$ has come to rest on the path. You are lifting it with a bar that rests on a stone. One edge of the rock stays on the ground, so the rock presses on the bar with about half its weight, with a force of $1200\,\mathrm{N}$, at a distance of $0.3\,\mathrm{m}$ from the pivot. Your hands are $1.5\,\mathrm{m}$ from the pivot. With what force must you press down for the bar to be in equilibrium? Treat the bar as light.

**Podatki:** $F_2 = 1200\,\mathrm{N}$, $r_2 = 0.3\,\mathrm{m}$, $r_1 = 1.5\,\mathrm{m}$
**Iščemo:** the force of the hands $F_1$

:::formula
Equilibrium of a lever: $F_1 r_1 = F_2 r_2$, so $F_1 = \dfrac{F_2 r_2}{r_1}$
:::

**Rešitev:**

1. The axis is the pivot. The load turns the bar in one direction and the hands in the other, so the torques must be equal.
2. The torque of the load: $M_2 = 1200\,\mathrm{N} \cdot 0.3\,\mathrm{m} = 360\,\mathrm{N\,m}$.
3. $F_1 = \dfrac{360\,\mathrm{N\,m}}{1.5\,\mathrm{m}} = 240\,\mathrm{N}$.
4. Answer: you must press with a force of $240\,\mathrm{N}$, five times less than the force of the load, because your lever arm is five times longer.

### Example 3: a barbell with a plate on one side only

A men's competition weightlifting bar has a mass of $20\,\mathrm{kg}$ and is $2.2\,\mathrm{m}$ long. It rests on a rack on two hooks, which are $0.6\,\mathrm{m}$ to the left and right of the middle of the bar. You slide a plate with a mass of $20\,\mathrm{kg}$ onto the right side; its centre is $0.7\,\mathrm{m}$ to the right of the middle. With what force does each hook act on the bar?

:::risba skica
opis: A horizontal bar 2.2 m long rests on two hooks, 0.6 m to the left and right of the middle. The weight of the bar, 196.2 N, acts downwards at the middle, and the weight of the plate, 196.2 N, acts 0.7 m to the right of the middle. The hooks act upwards with forces F L (82 N) and F D (311 N). The lengths of the arrows are to scale.
območje: -1,3; -1,7 .. 1,3; 1,3
enota: 110
črta: -1,1; 0 -> 1,1; 0 | debelo
pravokotnik: 0,68; -0,3 .. 0,72; 0,3 | siva ozadje
puščica: 0; 0,6 -> 0; 0 | 196,2 N | levo | modra
puščica: 0,7; 0,9 -> 0,7; 0,3 | 196,2 N | desno | modra
puščica: -0,6; -0,25 -> -0,6; 0 | F_L | levo | zelena
puščica: 0,6; -0,95 -> 0,6; 0 | | levo | zelena
napis: 0,55; -0,8 | F_D | levo | zelena
črta: -0,6; -1,25 -> 0,7; -1,25 | oranžna
črta: -0,6; -1,15 -> -0,6; -1,35 | oranžna
črta: 0; -1,15 -> 0; -1,35 | oranžna
črta: 0,6; -1,15 -> 0,6; -1,35 | oranžna
črta: 0,7; -1,15 -> 0,7; -1,35 | oranžna
napis: -0,3; -1,25 | 0,6 m | pod | oranžna
napis: 0,3; -1,25 | 0,6 m | pod | oranžna
napis: 0,8; -1,25 | 0,1 m | desno | oranžna
:::

**Podatki:** $m_\mathrm{d} = 20\,\mathrm{kg}$, $l = 2.2\,\mathrm{m}$, hooks $0.6\,\mathrm{m}$ to the left and right of the middle, $m_\mathrm{k} = 20\,\mathrm{kg}$ at $0.7\,\mathrm{m}$ to the right of the middle, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the forces of the hooks $F_\mathrm{L}$ and $F_\mathrm{D}$

:::formula
The sum of the torques about the left hook is zero: $F_\mathrm{D} \cdot 1.2\,\mathrm{m} = m_\mathrm{d} g \cdot 0.6\,\mathrm{m} + m_\mathrm{k} g \cdot 1.3\,\mathrm{m}$

The sum of the forces is zero: $F_\mathrm{L} + F_\mathrm{D} = (m_\mathrm{d} + m_\mathrm{k})\,g$
:::

**Rešitev:**

1. The weights: the bar $20\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} = 196.2\,\mathrm{N}$ at the centre of gravity in the middle (the bar is uniform), the plate also $196.2\,\mathrm{N}$.
2. We place the axis at the left hook, so that its unknown force has no torque. The lever arms of the weights are $0.6\,\mathrm{m}$ and $0.6\,\mathrm{m} + 0.7\,\mathrm{m} = 1.3\,\mathrm{m}$.
3. The torques of the weights: $196.2\,\mathrm{N} \cdot 0.6\,\mathrm{m} = 117.72\,\mathrm{N\,m}$ and $196.2\,\mathrm{N} \cdot 1.3\,\mathrm{m} = 255.06\,\mathrm{N\,m}$; in total $372.78\,\mathrm{N\,m}$.
4. The right hook is $1.2\,\mathrm{m}$ from the axis and must provide an equal torque in the opposite direction: $F_\mathrm{D} = \dfrac{372.78\,\mathrm{N\,m}}{1.2\,\mathrm{m}} = 310.65\,\mathrm{N}$.
5. From the sum of the forces: $F_\mathrm{L} = 392.4\,\mathrm{N} - 310.65\,\mathrm{N} = 81.75\,\mathrm{N}$.
6. Answer: the right hook carries approximately $311\,\mathrm{N}$, the left one only about $82\,\mathrm{N}$. The plate is outside the right hook, so the left hook carries less than half the weight of the bar. That is why in the picture the arrow $F_\mathrm{D}$ is almost four times longer than $F_\mathrm{L}$. If the plate were heavier than $120\,\mathrm{kg}$ (then $m_\mathrm{k} \cdot 0.1\,\mathrm{m} > m_\mathrm{d} \cdot 0.6\,\mathrm{m}$), $F_\mathrm{L}$ would drop below zero: the bar would tip over the right hook.

### Example 4: your turn

Two children are seesawing on a fallen tree trunk that lies across a rock. The first has a mass of $30\,\mathrm{kg}$ and sits $2\,\mathrm{m}$ from the rock. The second has a mass of $40\,\mathrm{kg}$. How far from the rock must the second child sit on the other side for the trunk to be in equilibrium? The centre of gravity of the trunk is above the rock.

**Podatki:** $m_1 = 30\,\mathrm{kg}$, $r_1 = 2\,\mathrm{m}$, $m_2 = 40\,\mathrm{kg}$, $g = 9.81\,\mathrm{m/s^2}$, centre of gravity of the trunk above the pivot
**Iščemo:** the lever arm $r_2$

:::formula
$F_1 r_1 = F_2 r_2$ with $F = m\,g$; since $g$ is on both sides, $m_1 r_1 = m_2 r_2$ also holds
:::

**Rešitev:**

1. The weight of the trunk acts at the pivot, so it has no torque and we do not include it.
2. The torque of the first child: $M_1 = 30\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \cdot 2\,\mathrm{m} = 588.6\,\mathrm{N\,m}$.
3. Calculate $r_2$ yourself, then check:

:::premisli
What must the lever arm $r_2$ be for the weight of the second child ($392.4\,\mathrm{N}$) to give a torque of $588.6\,\mathrm{N\,m}$?
---
$r_2 = \dfrac{588.6\,\mathrm{N\,m}}{392.4\,\mathrm{N}} = 1.5\,\mathrm{m}$. The heavier child sits closer to the pivot.
:::

## Pogoste napake

- **“A force is a force; where it acts makes no difference.”** This is Tim's mistake with the seesaw: “the heavier one always tips it”. For moving along, only the sum of the forces counts, but for rotation the lever arm counts too. The same force at the crown has twelve times the torque it has near the foot (Example 1). That is also why a zero resultant does not yet mean equilibrium: two opposite forces at the ends of a trunk rotate it. The sum of the torques must be zero as well.
- **Distance to the point where the force acts instead of the lever arm.** For a force along the branch some people calculate $100\,\mathrm{N} \cdot 2\,\mathrm{m} = 200\,\mathrm{N\,m}$. The line of action passes through the axis, the lever arm is zero, the torque is zero. The lever arm is always the perpendicular distance from the axis to the line of action.
- **Upside-down proportion for a lever.** Anyone who thinks that a longer lever arm needs a larger force writes $F_1 = \dfrac{F_2 r_1}{r_2}$. For a lever, force and lever arm are inversely proportional: twice the lever arm, half the force.
- **Mass instead of weight.** For a lump of $2\,\mathrm{kg}$ at $3\,\mathrm{m}$ some people write $2 \cdot 3 = 6\,\mathrm{N\,m}$. Torque is force times lever arm, so first calculate the weight: $2\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} = 19.62\,\mathrm{N}$.
- **Forgetting the weight of the body itself.** If you include only the plate in Example 3, you get $F_\mathrm{D} = 212.55\,\mathrm{N}$ and $F_\mathrm{L} = -16.35\,\mathrm{N}$, which would mean that the bar tips over. The bar has its own weight at the centre of gravity in the middle; it is this weight that keeps it on the left hook.

## Povzetek

- Torque describes how strongly a force turns a body about an axis: $M = F\,r$, unit $\mathrm{N\,m}$.
- The lever arm $r$ is the perpendicular distance from the axis to the line of action of the force; if the line of action passes through the axis, the torque is zero.
- We count torques in one direction of rotation as positive and in the other as negative.
- A rigid body is in equilibrium when the sum of the forces is zero **and** the sum of the torques is zero.
- Lever: $F_1 r_1 = F_2 r_2$; a longer lever arm, a smaller force.
- Weight acts at the centre of gravity; a body does not tip over as long as its centre of gravity is above the base of support.
- When calculating, place the axis where an unknown force acts.

## Drugače: Z analogijo

Imagine torque as the **area of a rectangle**: one side is the force, the other the lever arm. Draw a horizontal line segment; this is the lever. Below the middle draw a triangle; this is the pivot. On the left side, $2$ squares from the pivot, draw an arrow pointing downwards, $3$ squares long (the force). On the right side, $3$ squares from the pivot, draw an arrow $2$ squares long.

:::risba skica
opis: A lever on a square grid with the pivot in the middle. On the left, 2 squares from the pivot, a force 3 squares long acts downwards. On the right, 3 squares from the pivot, a force 2 squares long acts downwards. The grey rectangles 2 by 3 and 3 by 2 each have an area of 6 squares.
območje: -4; -2,6 .. 4,8; 3,6
mreža: da
pravokotnik: -2; 0 .. 0; 3 | siva ozadje
pravokotnik: 0; 0 .. 3; 2 | siva ozadje
črta: -3,6; 0 -> 3,6; 0 | debelo
lik: 0; 0 -> -0,5; -0,8 -> 0,5; -0,8 | siva
puščica: -2; 3 -> -2; 0 | F_1 = 3 | levo | modra
puščica: 3; 2 -> 3; 0 | F_2 = 2 | desno | modra
napis: -1; 1,5 | 6 | sredina
napis: 1,5; 1 | 6 | sredina
črta: -2; -1,5 -> 0; -1,5 | oranžna
črta: 0; -1,5 -> 3; -1,5 | oranžna
črta: -2; -1,3 -> -2; -1,7 | oranžna
črta: 0; -1,3 -> 0; -1,7 | oranžna
črta: 3; -1,3 -> 3; -1,7 | oranžna
napis: -1; -1,5 | r_1 = 2 | pod | oranžna
napis: 1,5; -1,5 | r_2 = 3 | pod | oranžna
:::

The rectangle on each side is as wide as the lever arm and as high as the force (grey in the picture). The left one has $2 \cdot 3 = 6$ squares, the right one $3 \cdot 2 = 6$. The areas are equal, so the lever is in equilibrium. A tall arrow close in makes the same “area” as a short arrow further out.

For a force that is not perpendicular to the lever, extend the line of action with a dashed line. From the pivot drop a perpendicular onto it. The length of this perpendicular is the lever arm.

## Drugače: Iz vsakdanjega življenja

- **Spanner.** You can undo a rusty nut on a wheel more easily with a longer spanner: the same force, a longer lever arm, a larger torque.
- **Snow on a branch.** The same lump of snow bends a branch more at its end than close to the trunk. Under wet snow, branches therefore break near the trunk, where the torque of the whole load is largest.
- **Rucksack.** With a heavy rucksack you lean forward so that the common centre of gravity stays above your feet. Otherwise the torque of the weight would pull you backwards.

## Preveri se

? Which statement is correct?
- If the sum of the forces on a body is zero, the body certainly does not rotate.
~ Two opposite forces at different ends give a zero resultant, but they rotate the body. The condition for torques is needed as well.
- The lever arm is the distance from the axis to the point where the force acts.
~ The lever arm is the distance to the line of action, measured perpendicularly. It equals the distance to the point where the force acts only if the force is perpendicular to the line joining the axis and that point.
+ The torque of a force whose line of action passes through the axis is zero.
- We measure torque in newtons per metre, $\mathrm{N/m}$.
~ Torque is the product of force and lever arm, so the unit is $\mathrm{N\,m}$. $\mathrm{N/m}$ is the unit of the spring constant.
> If the line of action passes through the axis, the lever arm is zero and $M = F \cdot 0 = 0$.

? Two children are sitting on a seesaw as the picture shows (the arrows are their weights, the position is measured from the axis). What happens when we let the seesaw go from the horizontal position?
:::risba graf
opis: A horizontal seesaw with its axis at 0. At −2 m a force of 300 N acts downwards, at 1.5 m a force of 400 N acts downwards.
x: -2,5 .. 2,5 | 0,5 | position (m)
y: -0,4 .. 2 | 0,5 |
oznake: ne
oznakax: -2 | −2
oznakax: -1 | −1
oznakax: 1 | 1
oznakax: 1,5 | 1,5
oznakax: 2 | 2
lik: 0; 0,6 -> -0,25; 0 -> 0,25; 0 | siva polno
črta: -2,3; 0,6 -> 2,3; 0,6 | debelo
puščica: -2; 1,5 -> -2; 0,6 | 300 N | desno | modra
puščica: 1,5; 1,8 -> 1,5; 0,6 | 400 N | desno | modra
:::
- The right side goes down, because the child on the right is heavier.
~ Weight alone does not decide. The lighter child has a longer lever arm, so compare the torques, not the forces.
+ The seesaw stays horizontal.
- The left side goes down, because the child on the left is further from the axis.
~ A longer lever arm alone does not decide either: the child on the left is lighter. Only the product of force and lever arm gives the torque.
> Left: $300\,\mathrm{N} \cdot 2\,\mathrm{m} = 600\,\mathrm{N\,m}$, right: $400\,\mathrm{N} \cdot 1.5\,\mathrm{m} = 600\,\mathrm{N\,m}$. The torques are equal, so the seesaw stays in equilibrium.

? You are changing a wheel on a car and undoing a rusty nut. Put the cases in order from the smallest to the largest torque about the nut.
1. A force of $400\,\mathrm{N}$ acts along the spanner towards the nut.
2. A force of $300\,\mathrm{N}$ acts perpendicular to the spanner $0.2\,\mathrm{m}$ from the nut.
3. A force of $250\,\mathrm{N}$ acts perpendicular to the spanner $0.3\,\mathrm{m}$ from the nut.
4. A force of $200\,\mathrm{N}$ acts perpendicular to the spanner $0.4\,\mathrm{m}$ from the nut.
5. A force of $125\,\mathrm{N}$ acts perpendicular to a pipe slipped over the spanner, $0.8\,\mathrm{m}$ from the nut.
> The torques: $0$ (line of action through the axis); $60$; $75$; $80$ and $100\,\mathrm{N\,m}$. The largest force has the smallest torque, the smallest force the largest: what counts is the product $F\,r$.

? On one side of a lever a force of $50\,\mathrm{N}$ acts with a lever arm of $0.6\,\mathrm{m}$. What force on the other side with a lever arm of $0.2\,\mathrm{m}$ balances it?
= 150 N | 1
~ 50 | For a lever the torques must be equal, not the forces. The lever arms are different.
~ 16.7 | That is $\dfrac{50 \cdot 0.2}{0.6}$: the ratio of the lever arms is upside down. A shorter lever arm needs a larger force.
~ 30 | That is the torque $50 \cdot 0.6 = 30\,\mathrm{N\,m}$, not the force. You still have to divide it by the lever arm $0.2\,\mathrm{m}$.
> $F_2 = \dfrac{F_1 r_1}{r_2} = \dfrac{50\,\mathrm{N} \cdot 0.6\,\mathrm{m}}{0.2\,\mathrm{m}} = 150\,\mathrm{N}$.

? A lump of wet snow with a mass of $2\,\mathrm{kg}$ lies on a horizontal branch $1\,\mathrm{m}$ from the trunk. The lump slides to $3\,\mathrm{m}$ from the trunk. What is the torque of its weight about the trunk now, in $\mathrm{N\,m}$?
= 58.86 N m | 0.1
~ 19.62 | That is the torque at $1\,\mathrm{m}$. The weight is indeed the same, but the lever arm is now three times longer.
~ 6.54 | That is division by $3$: closer to the axis means a shorter lever arm and a smaller torque, but further from the axis means a larger one.
~ 6 | That is $2\,\mathrm{kg} \cdot 3\,\mathrm{m}$. Mass is not a force: into the torque you put the weight $m\,g = 19.62\,\mathrm{N}$.
> $M = F\,r = 19.62\,\mathrm{N} \cdot 3\,\mathrm{m} = 58.86\,\mathrm{N\,m}$, three times more than at $1\,\mathrm{m}$.

? A large rock stands on a steep slope. After a storm the slope subsides a little and the rock tilts. When does it tip over down the slope?
+ When the vertical line through its centre of gravity falls outside the base of support.
- When its weight is larger than the force of the ground.
~ A rock at rest has balanced forces. It is tipped over by the torque of its weight when the centre of gravity moves beyond the edge.
- When the slope is smooth enough.
~ A smooth slope can cause sliding, not tipping over. For tipping over, the position of the centre of gravity decides.
> Then the weight creates a torque about the lower edge that turns the rock outwards, and the ground can no longer balance it.

:::simboli
M | torque | M = F\,r | N\,m | positive or negative depending on the direction of rotation
F | force | | N
r | lever arm | | m | perpendicular distance from the axis to the line of action
M_1, M_2 | torques | M = F\,r | N\,m
r_1, r_2 | lever arms | | m
F_1, F_2 | forces on the two sides of the pivot | | N | in Example 2 your force and the load, in Example 4 the weights of the children
F_\mathrm{g} | weight | F_\mathrm{g} = m\,g | N | acts at the centre of gravity
m | mass | | kg
m_1, m_2 | masses of the children | | kg
g | acceleration due to gravity | | m/s^2 | $9.81\,\mathrm{m/s^2}$
l | length of the bar | | m
m_\mathrm{d} | mass of the bar | | kg
m_\mathrm{k} | mass of the plate | | kg
F_\mathrm{L}, F_\mathrm{D} | forces of the left and right hooks | | N
:::

<<RACUN
vrednost: 25*9.81*1.5 | 367.875
vrednost: 75*9.81*0.5 | 367.875
vrednost: 2*sin(60°) | 1.73
vrednost: sqrt(2**2-1**2) | 1.73
vrednost: 100*sin(60°) | 86.6
vrednost: 86.6*2 | 173.2
vrednost: 245*9.81/2 | 1201.7
vrednost: 200*sin(60°) | 173.2
vrednost: atan(0.5)*180/pi | 26.57
vrednost: 0.5*cos(15°)-sin(15°) | 0.22
vrednost: 400*6 | 2400
vrednost: 400*0.5 | 200
vrednost: 1200*0.3/1.5 | 240
vrednost: (20*9.81*0.6+20*9.81*1.3)/1.2 | 310.65
vrednost: 40*9.81-310.65 | 81.75
vrednost: 20*0.6/0.1 | 120
vrednost: 588.6/(40*9.81) | 1.5
vrednost: 300*2-400*1.5 | 0
vrednost: 50*0.6/0.2 | 150
vrednost: 2*9.81*3 | 58.86
vrednost: 25*9.81*1.5-75*9.81*0.5 | 0
vrednost: 20*9.81*1.3/1.2 | 212.55
vrednost: 20*9.81-212.55 | -16.35
vrednost: 300*0.2 | 60
vrednost: 250*0.3 | 75
vrednost: 200*0.4 | 80
vrednost: 125*0.8 | 100
>>
