---
izvirnik: 7920489139dc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Put two 1 euro coins on a smooth kitchen table. With a finger, flick one sharply straight into the other. The first coin stops almost on the spot, and the second slides on at almost the same speed. Now flick a 1 cent coin into a stationary 2 euro coin: the small coin bounces back. Finally, hit the stationary euro slightly off-centre. The coins fly apart, and their paths make almost a right angle.

The law of conservation of momentum from the lesson “Momentum” does not explain all of this. In the first experiment it would also allow the coins to stick together and continue at half the speed. And in the third the coins no longer move along the same straight line. We need momentum as a true vector and one more conserved quantity, which you know from the lesson “Energy”.

## Razlaga

**1. Impulse as a vector.** A table tennis ball with a mass of $2.7\,\mathrm{g}$ hits a tiled wall at a speed of $10\,\mathrm{m/s}$ at an angle of $30^\circ$ to the wall. It bounces off almost elastically: at the same speed and at the same angle. We resolve the velocity into components, as in the lesson “Vectors in kinematics”: **parallel to the wall** $v_\parallel = v\cos 30^\circ \approx 8.66\,\mathrm{m/s}$ and **perpendicular to the wall** $v_\perp = v\sin 30^\circ = 5\,\mathrm{m/s}$.

:::risba skica
opis: A view from above of a ball bouncing off a wall, which is at the top. The blue arrow v arrives from the lower left at an angle of 30 degrees to the wall. The orange arrow v′ leaves downwards to the right at the same angle. The dashed components: the one parallel to the wall, v∥, is the same before and after the bounce and points to the right; the perpendicular one, v⊥, points towards the wall before the bounce and away from it after the bounce.
območje: 0; 3,4 .. 10; 7,4
enota: 30
črta: 0; 6,3 -> 10; 6,3 | siva debelo
napis: 5; 6,9 | wall | sredina
krog: 5; 6 | 0,3 | siva
puščica: 1,536; 4 -> 5; 6 | v | pod desno | modra debelo
puščica: 5; 6 -> 8,464; 4 | v′ | pod levo | oranžna debelo
puščica: 1,536; 4 -> 1,536; 6 | v_⊥ | levo | modra črtkano
puščica: 1,536; 6 -> 5; 6 | v_∥ | pod levo | modra črtkano
puščica: 5; 6 -> 8,464; 6 | v_∥ | pod desno | oranžna črtkano
puščica: 8,464; 6 -> 8,464; 4 | v_⊥ | desno | oranžna črtkano
podnapis: The parallel component stays the same, the perpendicular one reverses.
:::

The wall acts on the ball only with a force perpendicular to the wall (we neglect friction). The parallel component therefore does not change, while the perpendicular one reverses. We now write the impulse–momentum theorem with vectors:

$$\vec F\,\Delta t = \Delta\vec p$$

$$\Delta\vec p = m\,\vec v' - m\,\vec v$$

In the formula sheet of the Matura, momentum is denoted by $G$ (there $G = mv$); it is the same quantity as our $p$.

We draw the difference of the vectors by starting $\vec p$ and $\vec p\,'$ at the same point. The arrow $\Delta\vec p$ goes from the tip of $\vec p$ to the tip of $\vec p\,'$, since $\vec p + \Delta\vec p = \vec p\,'$:

:::risba skica
opis: A triangle of momenta for the bounce of the ball; the wall is at the top. From the same point go the blue arrow p, slanting towards the wall, and the orange arrow p′, slanting away from the wall. The green arrow Δp goes from the tip of p vertically downwards to the tip of p′, that is, perpendicularly away from the wall, and is 0.027 N s long. The dashed horizontal line is the parallel component, the same for p and p′.
območje: 0; 0 .. 8; 7,2
enota: 37
črta: 0; 6,8 -> 8; 6,8 | siva
napis: 4; 6,8 | wall | nad
puščica: 0,5; 3,2 -> 5,177; 5,9 | p | nad levo | modra debelo
puščica: 0,5; 3,2 -> 5,177; 0,5 | p′ | pod levo | oranžna debelo
puščica: 5,177; 5,9 -> 5,177; 0,5 | Δp | desno | zelena debelo
črta: 0,5; 3,2 -> 5,177; 3,2 | siva črtkano
napis: 2,8; 3,2 | p_∥ | pod
podnapis: Δp = p′ − p points perpendicularly away from the wall.
:::

The perpendicular component of the momentum changes from $+m v_\perp$ to $-m v_\perp$, so the size of the change is $\Delta p = 2\,m\,v_\perp$. The parallel one does not change. The direction of $\Delta\vec p$ is the direction of the impulse from the wall, that is, perpendicularly away from the wall, not in the direction of the ball's motion.

:::premisli
The ball hits the wall perpendicularly at the same speed. Will the impulse from the wall be larger than, smaller than or equal to that in the oblique bounce at $30^\circ$?
---
Twice as large. Now the whole velocity is perpendicular to the wall, $v_\perp = 10\,\mathrm{m/s}$, so the change in momentum (in $\mathrm{N\,s}$) is:

$$\Delta p = 2 \cdot 0.0027 \cdot 10 = 0.054$$

In the oblique bounce it was $0.027\,\mathrm{N\,s}$: the ball only “grazes” the wall.
:::

**2. Elastic collision: what else is conserved (advanced topic, Matura Paper 2).** On an air track in the school laboratory, glider 1 hits the stationary glider 2 at a speed of $0.6\,\mathrm{m/s}$. The bumpers are made of elastic springs. The measured velocities before the collision ($v$) and after it ($v'$) in $\mathrm{m/s}$:

| $m_1$; $m_2$ [kg] | $v_1$; $v_2$ | $v_1'$; $v_2'$ |
|---|---|---|
| A: $0.2$; $0.2$ | $0.6$; $0$ | $0$; $0.6$ |
| B: $0.2$; $0.6$ | $0.6$; $0$ | $-0.3$; $0.3$ |
| C: $0.6$; $0.2$ | $0.6$; $0$ | $0.3$; $0.9$ |

Momentum is conserved in all three rows; you already know that. Now also calculate the sum of the kinetic energies $W_k = \frac{m v^2}{2}$ from the lesson “Energy” before and after the collision. For A and B you get $0.036\,\mathrm{J}$ before and after, for C $0.108\,\mathrm{J}$ before and after. Compare this with the collision from the lesson “Momentum”, where two pieces of ice of $2\,\mathrm{kg}$ each, with velocities of $4$ and $-1\,\mathrm{m/s}$, stick together and continue at $1.5\,\mathrm{m/s}$: before the collision they have $17\,\mathrm{J}$, after it only $4.5\,\mathrm{J}$. The difference becomes internal energy (heating, deformation).

A collision in which both momentum **and** kinetic energy are conserved is called an **elastic collision**:

$$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$$

$$\frac{m_1 v_1^2}{2} + \frac{m_2 v_2^2}{2} = \frac{m_1 v_1'^2}{2} + \frac{m_2 v_2'^2}{2}$$

Collisions of billiard balls, steel balls and coins are almost elastic.

**3. Relative velocity (advanced topic, Matura Paper 2).** Look at the table once more. Before the collision the gliders approach each other at $0.6\,\mathrm{m/s}$ and after it they separate at $0.6\,\mathrm{m/s}$, in all three rows. We used this rule in the lesson “Momentum” to describe an elastic collision. Now let us show that it follows from the two conservation laws. We rearrange the equations above so that the quantities of body 1 are on the left (we also multiply the energy equation by 2):

$$m_1 (v_1 - v_1') = m_2 (v_2' - v_2)$$

$$m_1 (v_1^2 - v_1'^2) = m_2 (v_2'^2 - v_2^2)$$

On both sides of the second equation there is a difference of squares, $v_1^2 - v_1'^2 = (v_1 - v_1')(v_1 + v_1')$. The velocities change in the collision ($v_1' \ne v_1$), so we divide the second equation by the first and get $v_1 + v_1' = v_2 + v_2'$, which we rearrange into the rule

$$v_1 - v_2 = v_2' - v_1'$$

In an elastic collision **the speed of separation equals the speed of approach**. Together with the conservation of momentum this gives two linear equations for the unknowns $v_1'$ and $v_2'$. For a second body at rest ($v_2 = 0$) the solution is

$$v_1' = \frac{m_1 - m_2}{m_1 + m_2}\,v_1$$

$$v_2' = \frac{2\,m_1}{m_1 + m_2}\,v_1$$

Special cases:

- **Equal masses** ($m_1 = m_2$): $v_1' = 0$, $v_2' = v_1$. The bodies exchange velocities, like the 1 euro coins.
- **A light body hits a very heavy one** ($m_2 \gg m_1$): $v_1' \approx -v_1$, $v_2' \approx 0$. The ball bounces back as from a wall.
- **A heavy body hits a light one** ($m_1 \gg m_2$): $v_1' \approx v_1$, $v_2' \approx 2\,v_1$. The light body flies off at almost twice the speed of the heavy one; that is why a golf ball flies faster after the stroke than the head of the club.

:::premisli
A 1 cent coin ($2.3\,\mathrm{g}$) elastically hits a stationary 2 euro coin ($8.5\,\mathrm{g}$). Is the speed of the cent after the collision larger or smaller than its speed before the collision? Which way does its velocity point?
---
Smaller, and it points backwards. $v_1' = \frac{2.3 - 8.5}{10.8}\,v_1 \approx -0.57\,v_1$. The 2 euro coin is not infinitely heavy, so it carries away part of the energy, and the cent does not bounce back at full speed as it would from a wall.
:::

In the simulation “Elastic collision: velocities and kinetic energy” below, choose the elastic collision and set $m_1 = 1\,\mathrm{kg}$, $v_1 = 3\,\mathrm{m/s}$, $m_2 = 5\,\mathrm{kg}$ and $v_2 = 0$. Predict with the two expressions above: $v_1' = -2\,\mathrm{m/s}$, $v_2' = 1\,\mathrm{m/s}$. Run it and check that the kinetic energy shown is $4.5\,\mathrm{J}$ before and after the collision.

**4. Collisions in a plane (advanced topic, Matura Paper 2).** When the coins fly apart sideways, the law of conservation of momentum holds for vectors. Two vectors are equal when both of their components are equal. So we choose the axes $x$ and $y$ and write the conservation law **for each component separately**:

$$p_{1x} + p_{2x} = p_{1x}' + p_{2x}'$$

$$p_{1y} + p_{2y} = p_{1y}' + p_{2y}'$$

We get the components with trigonometric functions, as for forces ($p_x = p\cos\alpha$, $p_y = p\sin\alpha$). From the components after the collision we calculate the size with Pythagoras' theorem and the direction with the tangent. Kinetic energy is a scalar, so in an elastic collision in a plane the sum of the numbers $\frac{m v^2}{2}$ is conserved, without components.

## Rešeni primeri

### Example 1: a ball against the tiles

A table tennis ball with a mass of $2.7\,\mathrm{g}$ hits a tiled wall at a speed of $10\,\mathrm{m/s}$ at an angle of $30^\circ$ to the wall and bounces off elastically. The contact lasts $1\,\mathrm{ms}$. How large is the change in momentum, and in which direction does it point? With what average force does the wall act on the ball?

**Podatki:** $m = 0.0027\,\mathrm{kg}$, $v = v' = 10\,\mathrm{m/s}$, $\alpha = 30^\circ$ (to the wall), $\Delta t = 0.001\,\mathrm{s}$
**Iščemo:** $\Delta\vec p$ and the average force $F$

:::formula
$\Delta\vec p = m\,\vec v' - m\,\vec v$, perpendicular to the wall $\Delta p = 2\,m\,v\sin\alpha$; $F = \frac{\Delta p}{\Delta t}$
:::

**Rešitev:**

1. The parallel component is the same before and after the bounce:

$$p_\parallel = 0.0027 \cdot 8.66 \approx 0.0234\,\mathrm{kg\,m/s}$$

2. The perpendicular component points towards the wall before the bounce and, equally large, away from the wall after it:

$$p_\perp = m\,v\sin 30^\circ$$

$$p_\perp = 0.0027 \cdot 5 = 0.0135\,\mathrm{kg\,m/s}$$

3. The change: $\Delta p = 2 \cdot 0.0135 = 0.027\,\mathrm{N\,s}$, directed perpendicularly away from the wall (the triangle in the second picture).
4. The force: $F = \frac{0.027}{0.001} = 27\,\mathrm{N}$, also perpendicularly away from the wall.
5. Answer: $\Delta\vec p$ has a size of $0.027\,\mathrm{N\,s}$ and points perpendicularly away from the wall; the wall acts on the ball with an average force of $27\,\mathrm{N}$, which is about $1000$ times the weight of the ball ($0.026\,\mathrm{N}$).

### Example 2: gliders on an air track

A glider with a mass of $0.30\,\mathrm{kg}$ moves to the right at a speed of $0.50\,\mathrm{m/s}$. A glider with a mass of $0.20\,\mathrm{kg}$ comes towards it at a speed of $0.30\,\mathrm{m/s}$. The collision is elastic. What are the velocities after the collision?

**Podatki:** $m_1 = 0.30\,\mathrm{kg}$, $v_1 = 0.50\,\mathrm{m/s}$, $m_2 = 0.20\,\mathrm{kg}$, $v_2 = -0.30\,\mathrm{m/s}$ (to the right is positive)
**Iščemo:** $v_1'$ and $v_2'$

:::formula
$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$ and $v_1 - v_2 = v_2' - v_1'$
:::

**Rešitev:**

1. The momenta before the collision are $0.30 \cdot 0.50 = 0.15$ and $0.20 \cdot (-0.30) = -0.06$, in $\mathrm{kg\,m/s}$. In total:

$$p = 0.15 - 0.06 = 0.09\,\mathrm{kg\,m/s}$$

2. The speed of approach: $0.50 - (-0.30) = 0.80\,\mathrm{m/s}$, so $v_2' = v_1' + 0.80\,\mathrm{m/s}$.
3. We put this into the conservation of momentum:

$$0.30\,v_1' + 0.20\,(v_1' + 0.80) = 0.09$$

So $0.50\,v_1' = -0.07$ and $v_1' = -0.14\,\mathrm{m/s}$.
4. The second glider: $v_2' = -0.14 + 0.80 = 0.66\,\mathrm{m/s}$.
5. A check with energy. Before the collision $\frac{0.30 \cdot 0.25}{2} = 0.0375\,\mathrm{J}$ and $\frac{0.20 \cdot 0.09}{2} = 0.009\,\mathrm{J}$, in total $0.0465\,\mathrm{J}$. After the collision $\frac{0.30 \cdot 0.0196}{2} = 0.00294\,\mathrm{J}$ and $\frac{0.20 \cdot 0.4356}{2} = 0.04356\,\mathrm{J}$, in total again $0.0465\,\mathrm{J}$.

6. Answer: the heavier glider bounces back to the left at a speed of $0.14\,\mathrm{m/s}$, and the lighter one moves off to the right at a speed of $0.66\,\mathrm{m/s}$.

:::risba skica
opis: Gliders on an air track before and after the collision. Top, before the collision: glider m₁ on the left with an arrow of 0.50 m/s to the right, glider m₂ on the right with an arrow of 0.30 m/s to the left. Bottom, after the collision: glider m₁ with a short arrow of 0.14 m/s to the left, glider m₂ with a long arrow of 0.66 m/s to the right.
območje: 0; 0 .. 10; 6,6
enota: 30
napis: 5; 6,2 | before the collision | sredina
črta: 0; 3,4 -> 10; 3,4 | siva
pravokotnik: 0,8; 3,4 .. 2,4; 4,4 | modra
napis: 1,6; 3,9 | m_1 | sredina
pravokotnik: 6,8; 3,4 .. 8; 4,4 | oranžna
napis: 7,4; 3,9 | m_2 | sredina
puščica: 1,6; 5 -> 3,6; 5 | 0,50 m/s | nad | modra debelo
puščica: 7,4; 5 -> 6,2; 5 | 0,30 m/s | nad | oranžna debelo
napis: 5; 2,8 | after the collision | sredina
črta: 0; 0,2 -> 10; 0,2 | siva
pravokotnik: 2,6; 0,2 .. 4,2; 1,2 | modra
napis: 3,4; 0,7 | m_1 | sredina
pravokotnik: 4,2; 0,2 .. 5,4; 1,2 | oranžna
napis: 4,8; 0,7 | m_2 | sredina
puščica: 3,4; 1,8 -> 2,84; 1,8 | 0,14 m/s | levo | modra debelo
puščica: 5,2; 1,8 -> 7,84; 1,8 | 0,66 m/s | nad | oranžna debelo
podnapis: Approach 0.80 m/s, separation 0.66 + 0.14 = 0.80 m/s.
:::

### Example 3: coins on a table

A 1 euro coin ($7.5\,\mathrm{g}$) slides at a speed of $0.60\,\mathrm{m/s}$ and hits an identical stationary coin off-centre. Immediately after the collision the first coin moves at a speed of $0.30\,\mathrm{m/s}$ at an angle of $60^\circ$ to the original direction. How fast and in which direction does the second coin move? Was the collision elastic? We neglect friction during the short collision.

**Podatki:** $m_1 = m_2 = 0.0075\,\mathrm{kg}$, $v_1 = 0.60\,\mathrm{m/s}$, $v_2 = 0$, $v_1' = 0.30\,\mathrm{m/s}$ at $60^\circ$
**Iščemo:** the size and direction of $\vec v_2\,'$

:::formula
$p_{1x} = p_{1x}' + p_{2x}'$ and $0 = p_{1y}' + p_{2y}'$
:::

**Rešitev:**

1. The $x$ axis is the original direction, the $y$ axis is perpendicular to it. The masses are equal, so they cancel in both equations and we can calculate directly with velocities.
2. The components of the first coin after the collision:

$$v_{1x}' = 0.30 \cdot \cos 60^\circ = 0.15\,\mathrm{m/s}$$

$$v_{1y}' = 0.30 \cdot \sin 60^\circ \approx 0.26\,\mathrm{m/s}$$

3. The $x$ direction: $0.60 = 0.15 + v_{2x}'$, so $v_{2x}' = 0.45\,\mathrm{m/s}$. The $y$ direction: $0 = 0.26 + v_{2y}'$, so $v_{2y}' \approx -0.26\,\mathrm{m/s}$.
4. The size:

$$v_2' = \sqrt{0.45^2 + 0.26^2} \approx 0.52\,\mathrm{m/s}$$

The direction: $\tan\beta = \frac{0.26}{0.45} \approx 0.58$, so $\beta \approx 30^\circ$ on the other side of the $x$ axis.
5. Energy: before the collision $v_1^2 = 0.36\,\mathrm{m^2/s^2}$, after it $0.30^2 + 0.52^2 \approx 0.36\,\mathrm{m^2/s^2}$ (the mass and the half cancel). The kinetic energy is conserved; the collision is elastic.
6. Answer: the second coin slides off at a speed of $0.52\,\mathrm{m/s}$ at an angle of $30^\circ$ on the other side of the original direction. The paths make an angle of $60^\circ + 30^\circ = 90^\circ$, as in the experiment on the table.

:::risba skica
opis: A triangle of the coins' momenta in units of 0.001 N s. The blue arrow p₁, of length 4.5, points horizontally to the right. The orange arrow p₁′, of length 2.25, points from the same point 60 degrees upwards. The green arrow p₂′, of length 3.9, goes from the tip of p₁′ to the tip of p₁; at the tip of p₁′ there is a right angle. The dashed green arrow p₂′ from the starting point points 30 degrees downwards.
območje: -0,4; -2,5 .. 5,4; 2,6
enota: 52
puščica: 0; 0 -> 4,5; 0 | p_1 | pod | modra debelo
puščica: 0; 0 -> 1,125; 1,949 | p_1′ | levo | oranžna debelo
puščica: 1,125; 1,949 -> 4,5; 0 | p_2′ | nad desno | zelena debelo
puščica: 0; 0 -> 3,375; -1,949 | p_2′ | pod | zelena črtkano
pravikot: 1,125; 1,949 | 0; 0 | 4,5; 0
napis: 0,9; 0,45 | 60° | sredina
napis: 1,1; -0,32 | 30° | sredina
podnapis: p₁′ + p₂′ = p₁ (as vectors).
:::

The right angle is no coincidence. For equal masses, $\vec v_1 = \vec v_1\,' + \vec v_2\,'$ holds for the vectors, and from energy $v_1^2 = v_1'^2 + v_2'^2$. The triangle made of these arrows therefore satisfies Pythagoras' theorem, so it is right-angled: the right angle is between $\vec v_1\,'$ and $\vec v_2\,'$. This holds for every elastic collision that is not head-on, if the masses are equal and the second body is at rest. With real coins, the friction between them and their rotation spoil this slightly, so the angle is only almost a right angle.

### Example 4: your turn

At a crossroads a car ($1200\,\mathrm{kg}$) travelling east crashes into a van ($1800\,\mathrm{kg}$) travelling north. The vehicles become locked together. From the marks on the road it is calculated that immediately after the collision the wreckage was moving at a speed of $7.0\,\mathrm{m/s}$ at an angle of $40^\circ$ north of east. We neglect external forces during the short collision. What were the speeds of the vehicles before the collision?

**Podatki:** $m_A = 1200\,\mathrm{kg}$ (eastwards), $m_B = 1800\,\mathrm{kg}$ (northwards), $v' = 7.0\,\mathrm{m/s}$, $\alpha = 40^\circ$
**Iščemo:** $v_A$ and $v_B$

:::formula
$m_A v_A = (m_A + m_B)\,v'\cos\alpha$ and $m_B v_B = (m_A + m_B)\,v'\sin\alpha$
:::

**Rešitev:**

1. The momentum of the wreckage: $p' = 3000 \cdot 7 = 21000\,\mathrm{N\,s}$.
2. The components in $\mathrm{N\,s}$: eastwards $21000 \cdot \cos 40^\circ \approx 16087$, northwards $21000 \cdot \sin 40^\circ \approx 13499$. Before the collision only the car had a component towards the east, and only the van towards the north.
3. Calculate the speeds yourself and convert them into $\mathrm{km/h}$:

:::premisli
What are $v_A$ and $v_B$?
---
$v_A = \frac{16087}{1200} \approx 13.4\,\mathrm{m/s}$, which is approximately $48\,\mathrm{km/h}$. $v_B = \frac{13499}{1800} \approx 7.5\,\mathrm{m/s}$, which is approximately $27\,\mathrm{km/h}$.
:::

## Pogoste napake

- **“In an oblique bounce $\Delta p = 0$, because the speed is the same.”** The size stays the same, but the direction does not. The difference of the vectors is $2\,m\,v_\perp$.
- **“$\Delta\vec p$ points in the direction of motion.”** The change in momentum has the direction of the impulse. The wall pushes only perpendicularly to itself, so $\Delta\vec p$ points perpendicularly away from the wall.
- **“Kinetic energy is conserved in every collision.”** It is conserved only in an elastic collision. For the pieces of ice that stick together in the lesson “Momentum”, only $4.5\,\mathrm{J}$ remained of $17\,\mathrm{J}$. Momentum, however, is conserved in all collisions.
- **“In an elastic collision the bodies swap velocities.”** This holds only for equal masses. For $0.30$ and $0.20\,\mathrm{kg}$ in Example 2 the velocities after the collision are $-0.14$ and $0.66\,\mathrm{m/s}$.
- **Adding sizes in a plane.** Write the conservation separately for $x$ and for $y$, and only then calculate the size.

## Povzetek

- The impulse–momentum theorem is a vector law: $\vec F\,\Delta t = \Delta\vec p = m\,\vec v' - m\,\vec v$.
- Oblique bounce off a wall: the parallel component stays, the perpendicular one reverses; $\Delta p = 2\,m\,v_\perp$, perpendicularly away from the wall.
- **Elastic collision** (advanced topic, Matura Paper 2): momentum and kinetic energy are conserved.
- In an elastic collision the speed of separation equals the speed of approach:

$$v_1 - v_2 = v_2' - v_1'$$

- Equal masses exchange velocities; a light body bounces off a very heavy one with an equal and opposite velocity.
- In an inelastic collision part of the kinetic energy is converted into internal energy.
- **Collision in a plane** (advanced topic, Matura Paper 2): momentum is conserved in the $x$ and $y$ components; the size comes from Pythagoras' theorem, the direction from the tangent.

## Drugače: Korak za korakom s številkami

A recipe for an elastic collision along a straight line, using the gliders from the table (row B: $0.2\,\mathrm{kg}$ at $0.6\,\mathrm{m/s}$ into a stationary glider with a mass of $0.6\,\mathrm{kg}$):

1. **Direction.** To the right is positive: $v_1 = 0.6\,\mathrm{m/s}$, $v_2 = 0$.
2. **Momentum.** $0.2 \cdot 0.6 = 0.12\,\mathrm{kg\,m/s}$ must remain.
3. **Relative velocity.** They approach at $0.6\,\mathrm{m/s}$, so $v_2' = v_1' + 0.6$.
4. **Put in.** $0.2\,v_1' + 0.6\,(v_1' + 0.6) = 0.12$, so $0.8\,v_1' = -0.24$ and $v_1' = -0.3\,\mathrm{m/s}$.
5. **The second one.** $v_2' = -0.3 + 0.6 = 0.3\,\mathrm{m/s}$.
6. **Check.** $\frac{0.2 \cdot 0.36}{2} = 0.036\,\mathrm{J}$ before; $\frac{0.2 \cdot 0.09}{2} + \frac{0.6 \cdot 0.09}{2} = 0.036\,\mathrm{J}$ after.

For a collision in a plane you repeat steps 2–5 twice, once for the $x$ axis and once for the $y$ axis.

## Drugače: Kot zgodba

Maja was waiting for a pizza in the kitchen and playing with coins. The euro that she flicked into another euro stopped dead. “As if they were passing on a relay baton,” she thought. It handed over all its momentum and all its kinetic energy to the other one, because they are equally heavy.

The cent, however, bounced back from the 2 euro coin: for it the heavier coin was almost like a wall.

Finally she hit the euro off-centre. The coins flew apart almost at a right angle. Maja drew the arrows for herself: the momenta after the collision combined exactly into the arrow from before the collision. The oven beeped.

## Preveri se

? Put in order the steps for solving a collision in a plane.
1. Choose the axes $x$ and $y$.
2. Resolve the momenta before the collision into components.
3. Write the conservation of momentum separately for $x$ and for $y$.
4. From these equations calculate the unknown components after the collision.
5. From the components calculate the size (Pythagoras' theorem) and the direction (tangent).
> The vector law splits into two equations with numbers, one for each axis. Only when you know both components can you put together the size and the direction.

? A ball bounces obliquely and elastically off a wall. Which arrow shows the direction of the change in its momentum $\Delta\vec p$?
:::risba skica
opis: A vertical wall on the right. The arrow v arrives from the upper left towards the wall, the arrow v′ leaves downwards to the left. On the left are four arrows from the same point: A points to the left (away from the wall), B downwards (parallel to the wall), C to the right (towards the wall), D diagonally downwards to the left (like v′).
območje: 0; 0 .. 8; 6
enota: 37
črta: 7,3; 0 -> 7,3; 6 | siva debelo
puščica: 4,4; 5,5 -> 7; 3,5 | v | nad desno | modra
puščica: 7; 3,5 -> 4,4; 1,5 | v′ | pod desno | oranžna
puščica: 2; 3 -> 0,5; 3
puščica: 2; 3 -> 2; 1,2
puščica: 2; 3 -> 3,5; 3
puščica: 2; 3 -> 0,7; 2
napis: 0,5; 3,2 | A | nad
napis: 2,2; 1,1 | B | desno
napis: 3,5; 3,2 | C | nad
napis: 0,6; 1,8 | D | pod
:::
+ A
- B
~ The parallel component of the velocity does not change, so there is no change in momentum in this direction.
- C
~ It was the perpendicular component before the bounce that pointed towards the wall. The change points from $\vec p$ to $\vec p\,'$, that is, away from the wall.
- D
~ That is the direction of $\vec v\,'$ or $\vec p\,'$, not of the difference $\vec p\,' - \vec p$.
> The wall acts only perpendicularly to itself, so $\Delta\vec p$ also points perpendicularly away from the wall.

? A coin hits an identical stationary coin head-on and elastically. Why does the first one stop?
- Because the second coin receives a larger impulse than the first.
~ By Newton's third law the impulses are equally large and opposite.
- Because it is stopped by friction with the table.
~ Friction acts all the time while the coin slides and slows it down gradually. The sudden stop is a result of the collision.
+ Because only in this way are momentum and kinetic energy conserved at the same time.
- Because velocity is always conserved in a collision.
~ Velocity is not a conserved quantity. Momentum and (in an elastic collision) kinetic energy are conserved.
> For $m_1 = m_2$, $v_2 = 0$ and $v_1' \ne v_1$ the two equations together give $v_1' = 0$ and $v_2' = v_1$: the coins exchange velocities.

? Two identical lumps of dough of $50\,\mathrm{g}$ each slide across an oiled baking tray at right angles to each other, each at a speed of $2.0\,\mathrm{m/s}$. When they collide, they stick together. What is their common speed immediately after the collision (in m/s)?
= 1.41 m/s | 0.03
~ 2 | You added the velocities like numbers and divided by 2. You combine perpendicular momenta with Pythagoras' theorem.
~ 2.83 | That is the size of the sum of the velocities. You still have to divide by twice the mass, because $100\,\mathrm{g}$ is moving.
~ 0 | The lumps do not move towards each other but at right angles, so the momenta do not cancel out.
> Each direction has $0.05 \cdot 2 = 0.1\,\mathrm{kg\,m/s}$. The total momentum is $\sqrt{0.1^2 + 0.1^2} \approx 0.141\,\mathrm{kg\,m/s}$, the speed $\frac{0.141}{0.1} = 1.41\,\mathrm{m/s}$ at $45^\circ$.

? A glider with a mass of $0.20\,\mathrm{kg}$ and a speed of $0.90\,\mathrm{m/s}$ elastically hits a stationary glider. After the collision the first one bounces back at a speed of $0.30\,\mathrm{m/s}$. What is the mass of the second glider (in kg)?
= 0.40 kg | 0.01
~ 0.2 | You put in the backward velocity $0.30\,\mathrm{m/s}$ with a positive sign. After the collision the first glider has $-0.30\,\mathrm{m/s}$.
~ 0.27 | You assumed that the second one moves off at $0.90\,\mathrm{m/s}$. It is the speed of separation that is $0.90\,\mathrm{m/s}$, so $v_2' = -0.30 + 0.90 = 0.60\,\mathrm{m/s}$.
> $v_2' = v_1' + (v_1 - v_2) = 0.60\,\mathrm{m/s}$. Conservation: $0.20 \cdot 0.90 = 0.20 \cdot (-0.30) + m_2 \cdot 0.60$, so $m_2 = \frac{0.24}{0.60} = 0.40\,\mathrm{kg}$.

<<RACUN
vrednost: 10*cos(pi/6) | 8.66
vrednost: 10*sin(pi/6) | 5
vrednost: 0.0027*8.66 | 0.0234
vrednost: 0.0027*5 | 0.0135
vrednost: 2*0.0135 | 0.027
vrednost: 0.027/0.001 | 27
vrednost: 2*0.0027*10 | 0.054
vrednost: 0.2*0.6**2/2 | 0.036
vrednost: 0.2*0.3**2/2+0.6*0.3**2/2 | 0.036
vrednost: 0.6*0.6**2/2 | 0.108
vrednost: 0.6*0.3**2/2+0.2*0.9**2/2 | 0.108
vrednost: 2*4**2/2+2*1**2/2 | 17
vrednost: 4*1.5**2/2 | 4.5
vrednost: (2.3-8.5)/10.8 | -0.574
vrednost: (1-5)/(1+5)*3 | -2
vrednost: 2*1/(1+5)*3 | 1
vrednost: 1*3**2/2 | 4.5
vrednost: 1*2**2/2+5*1**2/2 | 4.5
vrednost: 0.30*0.50+0.20*(-0.30) | 0.09
resi: 0.30*v+0.20*(v+0.80)=0.09 | v | -0.14
vrednost: -0.14+0.80 | 0.66
vrednost: 0.30*0.25/2+0.20*0.09/2 | 0.0465
vrednost: 0.30*0.0196/2+0.20*0.4356/2 | 0.0465
vrednost: 0.30*cos(pi/3) | 0.15
vrednost: 0.30*0.25/2 | 0.0375
vrednost: 0.30*0.0196/2 | 0.00294
vrednost: 0.20*0.4356/2 | 0.04356
vrednost: 0.30*sin(pi/3) | 0.2598
vrednost: sqrt(0.45**2+0.2598**2) | 0.5196
vrednost: atan(0.2598/0.45)*180/pi | 30
vrednost: 0.30**2+0.5196**2 | 0.36
vrednost: 3000*7.0 | 21000
vrednost: 21000*cos(40*pi/180) | 16086.9
vrednost: 21000*sin(40*pi/180) | 13498.5
vrednost: 16087/1200 | 13.41
vrednost: 16087/1200*3.6 | 48.3
vrednost: 13499/1800 | 7.50
vrednost: 13499/1800*3.6 | 27.0
resi: 0.2*v+0.6*(v+0.6)=0.12 | v | -0.3
vrednost: sqrt(0.1**2+0.1**2)/0.1 | 1.414
resi: 0.20*0.90=0.20*(-0.30)+m*0.60 | m | 0.4
>>

:::simboli
\vec F, F | average force of the wall (resultant force) | F = \frac{\Delta p}{\Delta t} | N |
\Delta t | duration of the collision | | s |
\vec p, p | momentum | p = m\,v | kg\,m/s | in the formula sheet $\vec G$
p' | momentum after the collision | p' = m\,v' | kg\,m/s |
\Delta p | change in momentum | \Delta p = p' - p | N\,s | equal to the impulse
m | mass | | kg |
\vec v, v | velocity before the collision | | m/s |
v' | velocity after the collision | | m/s |
v_\parallel | component of the velocity parallel to the wall | v_\parallel = v\cos\alpha | m/s | does not change in the bounce
v_\perp | component of the velocity perpendicular to the wall | v_\perp = v\sin\alpha | m/s | reverses in the bounce
\alpha | angle between the velocity and the wall (for a collision in a plane: angle of the direction) | | ° |
\beta | angle of the second coin's direction to the $x$ axis | | ° |
m_1, m_2 | masses of the bodies | | kg |
v_1, v_2 | velocities of the bodies before the collision | | m/s | with a sign
v_1', v_2' | velocities of the bodies after the collision | | m/s | with a sign
W_k | kinetic energy | W_k = \frac{m v^2}{2} | J |
p_{1x}, p_{2x} | components of the momenta in the $x$ direction before the collision | p_x = p\cos\alpha | kg\,m/s |
p_{1y}, p_{2y} | components of the momenta in the $y$ direction before the collision | p_y = p\sin\alpha | kg\,m/s |
p_{1x}', p_{2x}' | components in the $x$ direction after the collision | | kg\,m/s |
p_{1y}', p_{2y}' | components in the $y$ direction after the collision | | kg\,m/s |
p_x, p_y | components of the momentum | | kg\,m/s |
m_A, m_B | masses of the car and the van | | kg |
v_A, v_B | speeds of the car and the van before the collision | | m/s |
:::
