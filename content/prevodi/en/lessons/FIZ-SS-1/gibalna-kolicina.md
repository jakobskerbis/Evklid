---
izvirnik: 089fed45c443
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

After a summer storm there are dents in the roof of a car parked outside a block of flats. The week before, the same car stood in the rain all day and nothing happened to it. A large raindrop with a diameter of about $4.5\,\mathrm{mm}$ has a mass of about $0.05\,\mathrm{g}$ and falls at a speed of about $9\,\mathrm{m/s}$. A hailstone with a diameter of about $3.5\,\mathrm{cm}$ has a mass of about $20\,\mathrm{g}$ and arrives at a speed of about $25\,\mathrm{m/s}$.

The mass of the hailstone is $400$ times larger, its speed only a little less than $3$ times. So how many times harder does the hailstone hit? The dent is made by a force, so we will also have to find out what that force depends on. We need a quantity that combines both. It is called **momentum**. With it you can explain why snow softens a fall, how fast a falcon flies once it has caught a pigeon, and how two bodies move after a collision.

## Razlaga

**1. What decides how hard it is to stop a body.** Pieces of ice are sliding across a smooth frozen pond. We neglect friction. We stop each one with a hand that acts on it with a constant force of $3\,\mathrm{N}$. We calculate the stopping time from $a = \dfrac{F}{m}$ and $t = \dfrac{v}{a}$:

| Piece | $m$ [kg] | $v$ [m/s] | $t$ [s] |
|---|---|---|---|
| A | $0.5$ | $6$ | $1$ |
| B | $1$ | $3$ | $1$ |
| C | $1.5$ | $2$ | $1$ |
| D | $1.5$ | $4$ | $2$ |

Pieces A, B and C have very different masses and speeds, yet they stop in the same time. Before you read on, find what they have in common.

The product $m \cdot v$ is the same for all three, $3\,\mathrm{kg\,m/s}$. For piece D the product is twice as large, and it needs twice as much time.

:::premisli
A piece of ice with a mass of $2\,\mathrm{kg}$ slides at a speed of $4.5\,\mathrm{m/s}$. How long does it take to stop it with the same force of $3\,\mathrm{N}$? Predict it without the formula for acceleration.
---
$3\,\mathrm{s}$. The product $m \cdot v$ is $9\,\mathrm{kg\,m/s}$, which is three times more than for pieces A, B and C, so stopping takes three times as long.
:::

**2. Momentum.** The product of mass and velocity is called **momentum** $\vec p$ (in some Slovenian textbooks $\vec G$):

$$\vec p = m\,\vec v$$

It is a vector and points in the direction of the velocity. Its unit is $\mathrm{kg\,m/s}$, which is the same as $\mathrm{N\,s}$. For motion along a straight line we choose a positive direction. Momentum in the opposite direction is negative.

**3. The impulse–momentum theorem.** From the table it follows that $F \cdot t = m \cdot v$. This is no coincidence. By Newton's second law the resultant force is $F = m\,a$ (previously $F_\mathrm{r}$, here $F$ for short), and the acceleration is $a = \dfrac{\Delta v}{\Delta t}$. So $F\,\Delta t = m\,\Delta v$. On the right is the change in momentum $\Delta p$. On the left is the product of the force and the time for which it acts, which we call the **impulse**. The impulse–momentum theorem says:

$$F\,\Delta t = \Delta p$$

The impulse of the resultant force is equal to the change in momentum of the body, $\Delta p = p' - p$ (the prime means “after”).

The consequence is important. When a body has to lose a certain momentum, the longer the stopping time, the smaller the force. A marten with a mass of $1.5\,\mathrm{kg}$ jumps from a branch and lands at a speed of $4\,\mathrm{m/s}$. It has to lose a momentum of $6\,\mathrm{N\,s}$. With stiff legs it stops in $0.05\,\mathrm{s}$, by bending its legs in $0.2\,\mathrm{s}$. The average resultant force on it is $F = \dfrac{\Delta p}{\Delta t}$: with stiff legs $120\,\mathrm{N}$, with bent legs only $30\,\mathrm{N}$.

:::risba graf
opis: A graph of force against time as a marten lands. Rectangle with a dashed outline: stiff legs, force 120 N, time 0.05 s. Rectangle with a solid outline: stopping takes {d:.2} s, the force is {6/d:.0} N. A grey curve labelled F·Δt = 6 N s joins the corners of all rectangles with an area of 6 N s. In the app the stopping time is changed with a slider.
x: 0 .. 0,45 | 0,05 | Δt [s]
y: 0 .. 140 | 20 | F [N]
drsnik: d | 0,05 .. 0,4 | 0,01 | 0,2 | stopping time in seconds
f: 6/x | siva | 0,045 .. 0,4
pravokotnik: 0; 0 .. 0,05; 120 | modra črtkano
pravokotnik: 0; 0 .. d; 6/d | oranžna
napis: 0,3; 36 | F·Δt = 6 N s | desno
točka: d; 6/d | {6/d:.0} N | nad desno | oranžna
podnapis: The area is the impulse. Dashed, stiff legs: 0.05 s · 120 N = 6 N s. Solid outline: {d:.2} s · {6/d:.0} N = 6 N s.
:::

The area of the rectangle is the impulse. In the app, move the “stopping time” slider. The rectangle with the solid outline stretches to the right and gets lower at the same time, and its corner slides along the grey curve labelled $F \cdot \Delta t = 6\,\mathrm{N\,s}$. The area stays $6\,\mathrm{N\,s}$, but the force drops: at $0.1\,\mathrm{s}$ it is $60\,\mathrm{N}$, at $0.4\,\mathrm{s}$ only $15\,\mathrm{N}$. The printed picture shows a time of $0.2\,\mathrm{s}$: there the force is four times smaller than with stiff legs. A thick blanket of snow, a pile of leaves or a helmet works in the same way.

Even when the force changes during a collision, the impulse equals the area under the $F(t)$ graph; $F$ in the theorem is then the average force.

**4. Collisions.** Two pieces of ice collide on a smooth pond. We measure the momentum of each before and after the collision. Each cell gives $p_1$; $p_2$ in $\mathrm{kg\,m/s}$, with the direction to the right positive:

| Collision | before | after |
|---|---|---|
| A: $1\,\mathrm{kg}$ and $1\,\mathrm{kg}$, they bounce apart | $3$; $-1$ | $-1$; $3$ |
| B: $3\,\mathrm{kg}$ and $1\,\mathrm{kg}$, they bounce apart | $6$; $0$ | $3$; $3$ |
| C: $2\,\mathrm{kg}$ and $2\,\mathrm{kg}$, they stick together | $8$; $-2$ | $3$; $3$ |

The momentum of each individual piece changes in the collision. But add the two numbers in each cell: in every row the sum before the collision equals the sum after it ($2$; $6$; $6$).

Why? During the collision the pieces act on each other with forces that are equal in size and opposite in direction (Newton's third law). The forces act for the same time, so the impulses are equal and opposite. The momentum that one piece gains, the other loses. This is the **law of conservation of momentum**: if the sum of the external forces on a system of bodies is zero (these are forces from the surroundings, such as friction or drag), the total momentum does not change.

$$p_1 + p_2 = p_1' + p_2'$$

In an **elastic collision** the bodies bounce off each other so that after the collision they move apart as fast as they were approaching each other before it. In row B the pieces have velocities $2$ and $0\,\mathrm{m/s}$ before the collision, and $1$ and $3\,\mathrm{m/s}$ after it: they approach and separate at $2\,\mathrm{m/s}$. In a **perfectly inelastic collision** the bodies stick together and continue with a common velocity $v'$:

$$m_1 v_1 + m_2 v_2 = (m_1 + m_2)\,v'$$

Real collisions are mostly somewhere in between: a hailstone bounces off the roof, but more slowly than it arrived. We call such collisions inelastic too. The law of conservation of momentum holds for all kinds of collisions, elastic and inelastic, as long as the sum of the external forces on the system is zero. For the hailstone and the car it is not: the ground holds the car, so their total momentum is not conserved.

In the simulation “Collisions and momentum” (after the worked examples), set $m_1 = 3\,\mathrm{kg}$, $v_1 = 2\,\mathrm{m/s}$, $m_2 = 1\,\mathrm{kg}$ and $v_2 = 0$. Run the elastic collision, then the inelastic one. Watch the “total” column: it is equally high before and after the collision, even though the columns $p_1$ and $p_2$ change a lot. The carts in the simulation move like pieces of ice on a smooth pond.

:::premisli
Two identical pieces of ice slide towards each other, each at a speed of $2\,\mathrm{m/s}$. When they collide, they stick together. How do they move afterwards?
---
They stay where they are. The momenta are equal and opposite, so the total momentum is zero even before the collision. It must remain zero after it too, so $v' = 0$.
:::

And what if the momenta do not cancel out? The graph shows the velocities of the pieces of ice in a perfectly inelastic collision. Piece 1 has mass $2\,\mathrm{kg}$ and velocity $4\,\mathrm{m/s}$. Piece 2 has mass $m$ and velocity $u$; in the picture $m = 2\,\mathrm{kg}$ and $u = -1\,\mathrm{m/s}$, as in collision C. At time $1\,\mathrm{s}$ the pieces stick together. The common velocity is $v' = \dfrac{8 + m\,u}{2 + m}$, here $1.5\,\mathrm{m/s}$.

:::risba graf
opis: A graph of velocity against time for a perfectly inelastic collision of two pieces of ice. Before the collision piece 1 (2 kg) has a velocity of 4 m/s, piece 2 ({m} kg) a velocity of {u} m/s. At time 1 s they stick together, and then they have a common velocity of {(8+m*u)/(2+m):.2} m/s. In the app the mass and velocity of piece 2 are changed with sliders.
x: 0 .. 2 | 0,5 | t [s]
y: -5 .. 6 | 1 | v [m/s]
drsnik: m | 0,5 .. 8 | 0,5 | 2 | mass of piece 2 in kilograms
drsnik: u | -4 .. 3,5 | 0,5 | -1 | velocity of piece 2 in metres per second
črta: 1; -5 -> 1; 6 | siva črtkano
črta: 0; 4 -> 1; 4 | modra debelo
črta: 0; u -> 1; u | oranžna debelo
črta: 1; (8+m*u)/(2+m) -> 2; (8+m*u)/(2+m) | zelena debelo
napis: 0,5; 4 | piece 1 | nad
napis: 0,5; u | piece 2 | pod
napis: 1,5; (8+m*u)/(2+m) | together | nad
napis: 1; 6 | collision | desno
podnapis: Before the collision: 8.0 + ({m*u:.1}) = {8+m*u:.1} kg m/s. After the collision: {2+m:.1} kg · {(8+m*u)/(2+m):.2} m/s = {8+m*u:.1} kg m/s.
:::

In the app, first change only the mass of piece 2, for example to $m = 0.5\,\mathrm{kg}$ and then to $m = 8\,\mathrm{kg}$. Notice that the common velocity is always between the velocities of the two pieces and closer to the velocity of the heavier one. Then set $m = 2\,\mathrm{kg}$ and $u = -4\,\mathrm{m/s}$: the momenta are $8$ and $-8\,\mathrm{kg\,m/s}$, so the pieces come to rest after the collision. The slider for $u$ stops at $3.5\,\mathrm{m/s}$: at $u = 4\,\mathrm{m/s}$ the pieces would move equally fast and would never touch. For every setting the caption under the picture shows that the sum before the collision equals the momentum after it.

## Rešeni primeri

### Example 1: raindrop or hailstone

A raindrop with a mass of $0.05\,\mathrm{g}$ falls at a speed of $9\,\mathrm{m/s}$, a hailstone with a mass of $20\,\mathrm{g}$ at a speed of $25\,\mathrm{m/s}$. What are their momenta, and how many times larger is the momentum of the hailstone?

**Podatki:** $m_\mathrm{k} = 0.05\,\mathrm{g}$, $v_\mathrm{k} = 9\,\mathrm{m/s}$, $m_\mathrm{t} = 20\,\mathrm{g}$, $v_\mathrm{t} = 25\,\mathrm{m/s}$
**Iščemo:** the momenta $p_\mathrm{k}$ and $p_\mathrm{t}$ and their ratio

:::formula
$p = m\,v$
:::

**Rešitev:**

1. We convert the mass into kilograms, because the unit is $\mathrm{kg\,m/s}$: $m_\mathrm{k} = 0.00005\,\mathrm{kg}$, $m_\mathrm{t} = 0.02\,\mathrm{kg}$.
2. Raindrop: $p_\mathrm{k} = 0.00005 \cdot 9 = 0.00045\,\mathrm{kg\,m/s}$.
3. Hailstone: $p_\mathrm{t} = 0.02 \cdot 25 = 0.5\,\mathrm{kg\,m/s}$.
4. Ratio: $\dfrac{0.5}{0.00045} \approx 1100$.
5. Answer: the momentum of the hailstone is approximately $1100$ times larger than the momentum of the raindrop. The dent is made by the force, which is $\dfrac{\Delta p}{\Delta t}$: only if both stop in the same time is the force on the metal also that many times larger.

### Example 2: a hailstone bounces off the roof

A hailstone with a mass of $20\,\mathrm{g}$ falls onto the roof of a car at a speed of $25\,\mathrm{m/s}$ and bounces upwards at a speed of $5\,\mathrm{m/s}$. The collision lasts $0.002\,\mathrm{s}$. With what average force does the roof act on the hailstone? We neglect the weight of the hailstone, because it is only about $0.2\,\mathrm{N}$.

**Podatki:** $m = 0.02\,\mathrm{kg}$, $v = -25\,\mathrm{m/s}$ (downwards), $v' = 5\,\mathrm{m/s}$ (upwards), $\Delta t = 0.002\,\mathrm{s}$
**Iščemo:** the average force $F$

:::formula
$F\,\Delta t = \Delta p$, where $\Delta p = m\,(v' - v)$
:::

**Rešitev:**

1. We choose upwards as the positive direction, so the velocity before the collision has a negative sign.
2. The momenta: before the collision $p = 0.02 \cdot (-25) = -0.5\,\mathrm{kg\,m/s}$, after the collision $p' = 0.02 \cdot 5 = 0.1\,\mathrm{kg\,m/s}$.
3. The change in momentum: $\Delta p = 0.02 \cdot (5 - (-25)) = 0.02 \cdot 30 = 0.6\,\mathrm{N\,s}$. In the picture this is the green arrow on the right: shifted parallel to itself, it reaches from the height of the tip of $p$ to the height of the tip of $p'$.

:::risba skica
opis: The momentum of a hailstone bouncing off a roof; the positive direction is upwards, one grid square is 0.1 kg m/s. Before the collision the arrow p points downwards and is 5 squares long. After the collision the arrow p′ points upwards and is 1 square long. On the right both arrows are drawn from the same point; the arrow Δp is shifted parallel to itself, reaches from the height of the tip of p to the height of the tip of p′, points upwards and is 6 squares long.
območje: 0; -6 .. 12; 3
enota: 22
mreža: da
črta: 0; 0 -> 12; 0 | siva
puščica: 2; 0 -> 2; -5 | p | desno | modra debelo
puščica: 5,5; 0 -> 5,5; 1 | p′ | desno | oranžna debelo
puščica: 8,5; 0 -> 8,5; -5 | p | levo | modra črtkano
puščica: 8,5; 0 -> 8,5; 1 | p′ | levo | oranžna črtkano
puščica: 10; -5 -> 10; 1 | Δp | desno | zelena debelo
napis: 2; 2 | before | sredina
napis: 5,5; 2 | after | sredina
napis: 9,5; 2 | difference | sredina
podnapis: One grid square is 0.1 kg m/s. Δp = 0.1 − (−0.5) = 0.6 kg m/s, upwards.
:::

4. The force from the theorem: $F = \dfrac{0.6}{0.002} = 300\,\mathrm{N}$.
5. A comparison: if the hailstone came to rest on the roof, the change would be only $0.5\,\mathrm{N\,s}$ and the force $250\,\mathrm{N}$. Bouncing means a larger change in momentum, because the roof has to stop the hailstone and also send it back.
6. Answer: the roof acts on the hailstone with an average force of $300\,\mathrm{N}$ upwards, which is about $1500$ times its weight. By Newton's third law an equally large force acts downwards on the metal, and that is why a dent forms.

### Example 3: a falcon catches a wood pigeon

A falcon with a mass of $1\,\mathrm{kg}$ flies horizontally at a speed of $30\,\mathrm{m/s}$. It catches up with a wood pigeon with a mass of $0.5\,\mathrm{kg}$, flying in the same direction at a speed of $15\,\mathrm{m/s}$, and grabs it. What is their common speed immediately afterwards? With what average force does the falcon act on the pigeon if the grab lasts $0.1\,\mathrm{s}$?

**Podatki:** $m_1 = 1\,\mathrm{kg}$, $v_1 = 30\,\mathrm{m/s}$, $m_2 = 0.5\,\mathrm{kg}$, $v_2 = 15\,\mathrm{m/s}$, $\Delta t = 0.1\,\mathrm{s}$
**Iščemo:** the common velocity $v'$ and the force $F$ on the pigeon

:::formula
$m_1 v_1 + m_2 v_2 = (m_1 + m_2)\,v'$, then $F\,\Delta t = \Delta p_2$
:::

**Rešitev:**

1. This is a perfectly inelastic collision: after the grab the birds move together. We neglect air resistance during this short time.
2. The total momentum before the grab: $1 \cdot 30 + 0.5 \cdot 15 = 37.5\,\mathrm{kg\,m/s}$.
3. The common velocity: $v' = \dfrac{37.5}{1.5} = 25\,\mathrm{m/s}$.
4. The momentum of the pigeon increases: $\Delta p_2 = 0.5 \cdot (25 - 15) = 5\,\mathrm{N\,s}$. That of the falcon decreases by the same amount: $1 \cdot (25 - 30) = -5\,\mathrm{N\,s}$.
5. The force on the pigeon: $F = \dfrac{5}{0.1} = 50\,\mathrm{N}$.
6. Answer: immediately after the grab they fly at a speed of $25\,\mathrm{m/s}$, and the falcon acts on the pigeon with an average force of $50\,\mathrm{N}$.

A peregrine falcon often attacks its prey in a steep dive from above, but sometimes it also chases it horizontally. We chose such a catch so that the calculation is along a straight line.

### Example 4: your turn

A snowball with a mass of $0.15\,\mathrm{kg}$ flies horizontally into a stationary sledge with a mass of $2.85\,\mathrm{kg}$ on a frozen pond and sticks to it. The sledge moves off at a speed of $0.6\,\mathrm{m/s}$. What was the speed of the snowball?

**Podatki:** $m_1 = 0.15\,\mathrm{kg}$, $m_2 = 2.85\,\mathrm{kg}$, $v_2 = 0$, $v' = 0.6\,\mathrm{m/s}$
**Iščemo:** the speed of the snowball $v_1$

:::formula
$m_1 v_1 + m_2 v_2 = (m_1 + m_2)\,v'$
:::

**Rešitev:**

1. The sledge is at rest, so before the collision the only momentum is that of the snowball, $m_1 v_1$.
2. After the collision: $(m_1 + m_2)\,v' = 3 \cdot 0.6 = 1.8\,\mathrm{kg\,m/s}$.
3. Set the two sides equal and calculate $v_1$ yourself, then check:

:::premisli
What is $v_1$?
---
$0.15 \cdot v_1 = 1.8$, so $v_1 = \dfrac{1.8}{0.15} = 12\,\mathrm{m/s}$. The speed of the snowball is $20$ times the speed of the sledge, because the mass of the sledge with the snowball is $20$ times the mass of the snowball.
:::

## Pogoste napake

- **Adding without signs.** Pieces of ice with $8\,\mathrm{kg\,m/s}$ to the right and $2\,\mathrm{kg\,m/s}$ to the left do not have $10\,\mathrm{kg\,m/s}$ in total. Momentum is a vector. First choose the positive direction, then add: $8 - 2 = 6\,\mathrm{kg\,m/s}$.
- **“Bouncing is gentler than stopping.”** It seems that when something bounces, part of the momentum “comes back”. In fact the change is larger: for the hailstone $0.6$ instead of $0.5\,\mathrm{N\,s}$. In $\Delta p = m\,(v' - v)$ put in both velocities with their signs.
- **“The heavier body receives a larger impulse in a collision.”** The impulses are always equal and opposite, because the forces are equal by Newton's third law. The lighter body simply changes its velocity more, because it has a smaller mass.
- **“A blanket of snow reduces the change in momentum.”** The change is the same, since the body stops in either case. A soft surface lengthens the time $\Delta t$, so the force is smaller.
- **Conservation for each body separately.** Only the *sum* of the momenta of all the bodies in the system is conserved. An individual body always changes its momentum in a collision.

## Povzetek

- Momentum: $\vec p = m\,\vec v$, a vector in the direction of the velocity, unit $\mathrm{kg\,m/s} = \mathrm{N\,s}$.
- The impulse–momentum theorem: $F\,\Delta t = \Delta p$; the impulse of the resultant force is equal to the change in momentum.
- For the same $\Delta p$, a longer time means a smaller force (bent legs, snow, a helmet).
- When a body bounces, $\Delta p$ is larger than when it stops; we put in the velocities with their signs.
- Conservation: if the sum of the external forces is zero, $p_1 + p_2 = p_1' + p_2'$; the individual bodies exchange momentum.
- Perfectly inelastic collision (the bodies stick together): $m_1 v_1 + m_2 v_2 = (m_1 + m_2)\,v'$. Elastic collision: the bodies bounce off each other and after the collision move apart as fast as they were approaching.

## Drugače: Korak za korakom s številkami

A skater with a mass of $60\,\mathrm{kg}$ is gliding across a frozen lake at a speed of $2\,\mathrm{m/s}$. A second skater, a woman with a mass of $40\,\mathrm{kg}$, glides towards him at a speed of $1\,\mathrm{m/s}$. They catch hold of each other and glide on together. A recipe for every collision:

1. **Sketch and direction.** Draw both bodies with arrows for their velocities. Let the positive direction be the direction in which the first skater moves. We neglect the friction of the ice during the short time of the embrace, so the total momentum is conserved.
2. **Signs.** $v_1 = 2\,\mathrm{m/s}$, $v_2 = -1\,\mathrm{m/s}$.
3. **The momentum of each body.** $p_1 = 60 \cdot 2 = 120\,\mathrm{kg\,m/s}$, $p_2 = 40 \cdot (-1) = -40\,\mathrm{kg\,m/s}$.
4. **The sum before the collision.** $120 - 40 = 80\,\mathrm{kg\,m/s}$.
5. **After the collision** the skaters move together, and the mass is $100\,\mathrm{kg}$.
6. **Set equal.** $100 \cdot v' = 80$, so $v' = \dfrac{80}{100} = 0.8\,\mathrm{m/s}$.
7. **Check.** The sign is positive, so together they glide in the direction in which the first skater was moving. The speed is less than $2\,\mathrm{m/s}$, as we expect, because the second skater slowed him down.

## Drugače: Kot zgodba

In January the pond behind the village froze over. Tina sat down on a sledge and waited for someone to push her. Her dog Fido, with a mass of $20\,\mathrm{kg}$, came running across the ice at a speed of $6\,\mathrm{m/s}$ and jumped on next to her. Tina and the sledge have a total mass of $40\,\mathrm{kg}$.

Fido brought a momentum of $120\,\mathrm{kg\,m/s}$ with him. When he landed on the sledge, he shared it with the sledge and Tina. Now $60\,\mathrm{kg}$ was moving, so the speed was only $2\,\mathrm{m/s}$. The total momentum stayed the same, because ice hardly slows anything down.

At the end of the pond there was a pile of snow. Tina made up her mind: she would not crash into the tree trunk but into the snow. In the snow the sledge took about a second to stop; against the trunk it would have stopped in a hundredth of a second. The momentum it had to lose was the same in both cases. Because the snow stretched out the stopping, the force was about a hundred times smaller. Physics worked exactly as the impulse–momentum theorem and the law of conservation of momentum say.

## Preveri se

? Put the bodies in order of the size of their momentum, from the smallest to the largest.
1. a raindrop with a mass of $0.05\,\mathrm{g}$ and a speed of $9\,\mathrm{m/s}$
2. a sparrow with a mass of $30\,\mathrm{g}$ and a speed of $8\,\mathrm{m/s}$
3. a hailstone with a mass of $20\,\mathrm{g}$ and a speed of $25\,\mathrm{m/s}$
4. a falcon with a mass of $1\,\mathrm{kg}$ and a speed of $30\,\mathrm{m/s}$
5. a roe deer with a mass of $25\,\mathrm{kg}$ and a speed of $2\,\mathrm{m/s}$
> The products $m\,v$ in $\mathrm{kg\,m/s}$: $0.00045$; $0.24$; $0.5$; $30$; $50$. The slow roe deer has the largest momentum, because it has by far the largest mass. The sparrow is heavier than the hailstone but slower, so it has a smaller momentum: it is the product that decides.

? Why does a wildcat bend its legs when it lands after jumping from a tree?
- Because this reduces the change in its momentum.
~ The change is the same, since the cat stops in either case. What changes is the stopping time.
- Because this reduces its weight.
~ Its weight is $m\,g$ and does not change with posture. What matters is the time in which it stops.
+ Because this lengthens the stopping time, so for the same impulse the average force of the ground and the resultant are smaller.
- Because this reduces the speed at which it lands.
~ The landing speed is determined by the fall from the tree. Bending the legs changes only the stopping time.
> The theorem $F\,\Delta t = \Delta p$: for the same $\Delta p$, a larger $\Delta t$ means a smaller force $F$.

? The graph shows the force of the ground on a hailstone with a mass of $0.024\,\mathrm{kg}$ that falls onto asphalt and comes to rest on it. Read the impulse from the graph and calculate the speed at which the hailstone arrived.
:::risba graf
opis: A graph of force against time. The force rises steadily from 0 at time 0 to 300 N at time 2 ms and then falls steadily to 0 at time 4 ms. The graph is a triangle.
x: 0 .. 5 | 1 | t [ms]
y: 0 .. 350 | 50 | F [N]
lik: 0; 0 -> 2; 300 -> 4; 0 | modra ozadje
:::
= 25 m/s | 0.5
~ 50 | You calculated the impulse as $300 \cdot 0.004 = 1.2\,\mathrm{N\,s}$. The area of the triangle is half of that.
~ 12.5 | You took $2\,\mathrm{ms}$ as the base of the triangle. The force acts for $4\,\mathrm{ms}$.
~ 25000 | You put in the time in milliseconds. Convert first: $4\,\mathrm{ms} = 0.004\,\mathrm{s}$.
> The impulse is the area of the triangle: $\tfrac{1}{2} \cdot 0.004\,\mathrm{s} \cdot 300\,\mathrm{N} = 0.6\,\mathrm{N\,s}$. That is how much momentum the hailstone lost, so $v = \dfrac{0.6}{0.024} = 25\,\mathrm{m/s}$.

? Two pieces of ice collide on a smooth pond. Before the collision their momenta are $5\,\mathrm{kg\,m/s}$ and $-2\,\mathrm{kg\,m/s}$. Which pair of values after the collision agrees with the law of conservation of momentum?
+ $-1$ and $4\,\mathrm{kg\,m/s}$
- $3$ and $4\,\mathrm{kg\,m/s}$
~ The sum is $7$: you get this if you add the sizes without signs. The correct sum before the collision is $5 - 2 = 3$.
- $-5$ and $2\,\mathrm{kg\,m/s}$
~ A collision does not reverse all of the momentum. The sum $-3$ is not equal to the sum before the collision, $3$.
- $0$ and $0\,\mathrm{kg\,m/s}$
~ The pieces cannot both stop, because the total momentum before the collision was $3$, not $0$.
> The sum is conserved: before the collision $5 + (-2) = 3$, after the collision $-1 + 4 = 3\,\mathrm{kg\,m/s}$.

? A falcon with a mass of $1\,\mathrm{kg}$ grabs a wood pigeon with a mass of $0.5\,\mathrm{kg}$ as in Example 3. Which bird receives the larger impulse during the grab?
- The falcon, because it is heavier.
~ By Newton's third law the forces between the birds are equal in size and act for the same time. Mass does not affect the impulse.
- The pigeon, because its velocity changes more.
~ The pigeon's velocity does change more, but because it has a smaller mass. The change in momentum is equally large for both.
+ Both receive equally large impulses in opposite directions.
- The pigeon, because the falcon is the attacker.
~ It does not matter who grabs whom. The forces of an interaction are always equal.
> In Example 3, $\Delta p_2 = 5\,\mathrm{N\,s}$ for the pigeon and $-5\,\mathrm{N\,s}$ for the falcon. The impulses are equal and opposite; the lighter pigeon just changes its velocity more.

? An angler with a mass of $70\,\mathrm{kg}$ jumps from a stationary boat with a mass of $50\,\mathrm{kg}$ towards the bank with a horizontal velocity of $2\,\mathrm{m/s}$. What is the velocity of the boat immediately after the jump? The direction towards the bank is positive, so enter the velocity with its sign. Neglect the drag of the water.
= -2.8 m/s | 0.05
~ 2.8 | The size is right, the direction is not: the total momentum must stay zero, so the boat moves in the opposite direction to the angler.
~ -2 | It is the momenta that must be equal, not the velocities. The boat has a smaller mass, so it has a higher speed.
~ 0 | Before the jump the total momentum is zero. The angler gains momentum towards the bank, so the boat must gain it in the opposite direction.
> $0 = 70 \cdot 2 + 50 \cdot v'$, so $v' = -2.8\,\mathrm{m/s}$: the boat drifts away from the bank.

<<RACUN
vrednost: 0.00005*9 | 0.00045
vrednost: 0.02*25 | 0.5
vrednost: 0.5/0.00045 | 1111.1
vrednost: 0.02*(5-(-25)) | 0.6
vrednost: 0.6/0.002 | 300
vrednost: 0.5/0.002 | 250
vrednost: 300/0.2 | 1500
vrednost: 6/0.05 | 120
vrednost: 6/0.2 | 30
resi: 1*30+0.5*15=1.5*v | v | 25
vrednost: 0.5*(25-15) | 5
vrednost: 5/0.1 | 50
resi: 0.15*v=3*0.6 | v | 12
resi: 60*2+40*(-1)=100*v | v | 0.8
resi: 20*6=60*v | v | 2
vrednost: 0.5*0.004*300/0.024 | 25
resi: 0=70*2+50*v | v | -2.8
>>

:::simboli
\vec p, p | momentum | p = m\,v | kg\,m/s | a vector in the direction of the velocity
\vec G | momentum (symbol used in some Slovenian textbooks) | G = m\,v | kg\,m/s |
m | mass | | kg |
\vec v, v | velocity | | m/s | with a sign according to the chosen direction
v' | velocity after the collision (common velocity in a perfectly inelastic collision) | | m/s |
t | time (in the table: stopping time) | t = \frac{v}{a} | s |
F | average resultant force | F = \frac{\Delta p}{\Delta t} | N | in the lesson on Newton's laws $F_\mathrm{r}$
\Delta t | time for which the force acts | | s |
\Delta p | change in momentum | \Delta p = p' - p | N\,s | equal to the impulse
p' | momentum after the collision | | kg\,m/s |
p_1, p_2 | momenta of the bodies before the collision | | kg\,m/s |
p_1', p_2' | momenta of the bodies after the collision | | kg\,m/s |
m_1, m_2 | masses of the bodies | | kg |
v_1, v_2 | velocities of the bodies before the collision | | m/s |
p_\mathrm{k}, p_\mathrm{t} | momentum of the raindrop, of the hailstone | | kg\,m/s |
m_\mathrm{k}, m_\mathrm{t} | mass of the raindrop, of the hailstone | | kg |
v_\mathrm{k}, v_\mathrm{t} | speed of the raindrop, of the hailstone | | m/s |
a | acceleration | a = \frac{\Delta v}{\Delta t} | m/s^2 |
\Delta v | change in velocity | | m/s |
u | velocity of piece 2 in the collision graph | | m/s | with a sign
\Delta p_2 | change in momentum of the pigeon | \Delta p_2 = m_2\,(v' - v_2) | N\,s |
:::
