---
izvirnik: 4758607f4c68
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a marble music machine, steel balls run along grooves and strike the bars of a vibraphone. A ball with a mass of $100\,\mathrm{g}$ arrives at a speed of $2.0\,\mathrm{m/s}$ and hits a stationary ball with a mass of $300\,\mathrm{g}$ head-on. This one rolls off towards the bar at a speed of $1.0\,\mathrm{m/s}$.

Calculate the product of mass and velocity. The first ball brought $0.10 \cdot 2.0 = 0.20\,\mathrm{kg\,m/s}$. The ball that was hit carries away $0.30 \cdot 1.0 = 0.30\,\mathrm{kg\,m/s}$, which is *more*. And yet this quantity is supposed to be conserved in a collision!

It looks like an error in the measurement, but it is not. Resolving the paradox is the heart of this topic. Once you understand it, you can solve collisions, rebounds, explosions and push-offs at a competition in a few lines, even where you would not get far with forces because you do not know how the force varies during the collision.

## Razlaga

**First, a single example.** Two equipment cases on wheels are standing on a stage. A technician pushes the case with a mass of $40\,\mathrm{kg}$ so that it rolls at a speed of $1.5\,\mathrm{m/s}$ towards a stationary case with a mass of $60\,\mathrm{kg}$. When they collide, the latches snap shut and the cases continue together. We measure a common speed of $0.6\,\mathrm{m/s}$.

Let us compare two quantities before and after the collision:

| Quantity | Before the collision | After the collision |
|---|---|---|
| sum of $m v$ | $60\,\mathrm{kg\,m/s}$ | $60\,\mathrm{kg\,m/s}$ |
| sum of $\tfrac12 m v^2$ | $45\,\mathrm{J}$ | $18\,\mathrm{J}$ |

The first row has not changed: $40 \cdot 1.5 = 60$ and $100 \cdot 0.6 = 60$. The second has decreased by $27\,\mathrm{J}$. This energy went into the sound of the impact, into heating and into deforming the latches.

**Momentum.** We call the product of a body's mass and velocity its **momentum**:

$$p = m v$$

The unit is $\mathrm{kg\,m/s}$. Momentum is a vector and has the direction of the velocity. For motion along a straight line this means a sign: we choose a positive direction and write a velocity in the opposite direction with a minus.

**Why it is conserved.** During the collision the first case exerts a force $F$ on the second, and by Newton's third law the second exerts a force $-F$ on the first, for the same length of time, $\Delta t$. The product of a force and the time for which it acts is the **impulse**. By Newton's second law, $F = ma = m\,\Delta v / \Delta t$, it is equal to the change in momentum:

$$F \Delta t = \Delta p$$

Whatever one body gains, the other loses. The sum is conserved if the sum of the external forces (weight, the force of the surface, friction) is zero or if their impulse during a short collision is negligible. We call such a system a **closed system**. For two bodies on a straight line,

$$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$$

The prime denotes the velocity after the collision.

:::premisli
Instead of latches, the cases have elastic bumpers, so they bounce apart. Will the second case move off faster or slower than $0.6\,\mathrm{m/s}$? Make a prediction before you read on.
---
Faster. When it bounces back, the velocity of the first case changes more than when they stick together (it even reverses), so it passes more momentum to the second. From the formulas below you get $v_2' = \dfrac{2 \cdot 40}{100} \cdot 1.5 = 1.2\,\mathrm{m/s}$, and the first case rolls back at $0.3\,\mathrm{m/s}$.
:::

**Impulse and a drum.** A drummer strikes the drumhead with a stick with a mass of $50\,\mathrm{g}$, which arrives at a speed of $5\,\mathrm{m/s}$. The stick touches the drumhead for approximately $2\,\mathrm{ms}$.

:::premisli
In one case the stick stays lying on the drumhead, in the other it bounces back at a speed of $3\,\mathrm{m/s}$. In which case does the drumhead receive the larger impulse, and why?
---
When the stick bounces back. The drumhead receives an impulse equal and opposite to that received by the stick. The velocity of the stick changes from $+5$ to $-3\,\mathrm{m/s}$, that is, by $8\,\mathrm{m/s}$, and not just by $5\,\mathrm{m/s}$. The change in momentum is $0.05 \cdot 8 = 0.40\,\mathrm{kg\,m/s}$ instead of $0.25\,\mathrm{kg\,m/s}$. The average force is $0.40 / 0.002 = 200\,\mathrm{N}$. That is why drummers let the stick bounce back.
:::

**Types of collision.** Momentum is conserved in every collision in a closed system. Kinetic energy $W_\mathrm{k} = \tfrac12 m v^2$, however, is not necessarily conserved.

- **Elastic collision:** the sum of the kinetic energies is conserved. Steel balls come close to this.
- **Inelastic collision:** part of the kinetic energy is converted into internal energy and sound.
- **Perfectly inelastic collision:** the bodies stick together and continue with a common velocity. The loss is the largest possible.

So the click when steel balls collide is a sign that the collision is not perfectly elastic. A perfectly elastic collision would be silent.

**From an example to the general case.** In a perfectly inelastic collision, the conservation law has one unknown:

$$v' = \frac{m_1 v_1 + m_2 v_2}{m_1 + m_2}$$

In an elastic collision there are two unknowns, so we also need the conservation of kinetic energy. Because the velocities change in the collision, a simple rule follows from the two equations: in a head-on elastic collision the relative velocity is simply reversed,

$$v_1 - v_2 = v_2' - v_1'$$

This linear equation, together with the conservation of momentum, replaces the quadratic equation for the energy. For a stationary second body ($v_2 = 0$) we get

$$v_1' = \frac{m_1 - m_2}{m_1 + m_2}\,v_1$$

$$v_2' = \frac{2 m_1}{m_1 + m_2}\,v_1$$

**Resolving the paradox.** For the balls from the introduction: $v_1' = \frac{0.10 - 0.30}{0.40} \cdot 2.0 = -1.0\,\mathrm{m/s}$. The first ball bounces back and has a momentum of $-0.10\,\mathrm{kg\,m/s}$. The sum after the collision is $-0.10 + 0.30 = 0.20\,\mathrm{kg\,m/s}$, exactly as before. The ball that was hit can get more because the incoming one “goes into the negative”.

Special cases worth learning by heart:

| Masses | First after the collision | Second after the collision |
|---|---|---|
| $m_1 = m_2$ | stops | $v_1$ |
| $m_1 \ll m_2$ | bounces back, almost $-v_1$ | almost at rest |
| $m_1 \gg m_2$ | almost $v_1$ | almost $2 v_1$ |

In the simulation “Elastic and inelastic collisions” below, choose an elastic collision and set $m_1 = 1\,\mathrm{kg}$, $v_1 = 4\,\mathrm{m/s}$, $m_2 = 3\,\mathrm{kg}$ and $v_2 = 0$. Observe the momentum bars after the collision: $p_2$ is $6\,\mathrm{kg\,m/s}$, more than the initial $4\,\mathrm{kg\,m/s}$, while $p_1$ is negative. The “total” bar stays the same.

**For the competition.** Always choose the positive direction first. In an elastic collision, use the rule about the relative velocity. In a plane, the conservation of momentum applies to each component separately.

## Rešeni primeri

### Example 1: a singer and a loudspeaker on ice

At a concert on an ice rink, a singer with a mass of $55\,\mathrm{kg}$ stands still on skates. She pushes away a loudspeaker on a sledge with a total mass of $15\,\mathrm{kg}$, which moves off at a speed of $2.2\,\mathrm{m/s}$. At what speed does the singer glide backwards? We ignore friction.

**Podatki:** $m_1 = 55\,\mathrm{kg}$, $m_2 = 15\,\mathrm{kg}$, $v_2' = 2.2\,\mathrm{m/s}$, both are at rest before the push-off
**Iščemo:** the velocity of the singer $v_1'$

:::formula
$0 = m_1 v_1' + m_2 v_2'$
:::

**Rešitev:**

1. Before the push-off the total momentum is zero, because everything is at rest.
2. After the push-off the sum must again be zero: $v_1' = -\dfrac{m_2 v_2'}{m_1}$.
3. $v_1' = -\dfrac{15 \cdot 2.2}{55} = -0.6\,\mathrm{m/s}$. The minus means the direction opposite to the loudspeaker.
4. Answer: the singer glides backwards at a speed of $0.6\,\mathrm{m/s}$.

### Example 2: a head-on elastic collision of two balls

In a marble music machine, two balls move towards each other along the same groove. The first has a mass of $0.30\,\mathrm{kg}$ and a velocity of $2.0\,\mathrm{m/s}$ to the right, the second a mass of $0.10\,\mathrm{kg}$ and a velocity of $4.0\,\mathrm{m/s}$ to the left. The collision is elastic. What are the velocities after the collision?

**Podatki:** $m_1 = 0.30\,\mathrm{kg}$, $v_1 = 2.0\,\mathrm{m/s}$, $m_2 = 0.10\,\mathrm{kg}$, $v_2 = -4.0\,\mathrm{m/s}$ (right is positive), the collision is elastic
**Iščemo:** $v_1'$ and $v_2'$

:::formula
$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$ and $v_1 - v_2 = v_2' - v_1'$
:::

**Rešitev:**

1. Momentum before the collision: $0.30 \cdot 2.0 + 0.10 \cdot (-4.0) = 0.20\,\mathrm{kg\,m/s}$.
2. The relative velocity before the collision is $2.0 - (-4.0) = 6.0\,\mathrm{m/s}$, so $v_2' = v_1' + 6.0\,\mathrm{m/s}$.
3. We substitute into the conservation equation: $0.30\,v_1' + 0.10\,(v_1' + 6.0) = 0.20$, so $0.40\,v_1' = -0.40$ and $v_1' = -1.0\,\mathrm{m/s}$.
4. Then $v_2' = -1.0 + 6.0 = 5.0\,\mathrm{m/s}$.
5. A check with energy: before the collision $0.6 + 0.8 = 1.4\,\mathrm{J}$, after the collision $0.15 + 1.25 = 1.4\,\mathrm{J}$.
6. Answer: the heavier ball bounces back to the left at $1.0\,\mathrm{m/s}$, the lighter one flies off to the right at $5.0\,\mathrm{m/s}$.

### Example 3: a lump of modelling clay and a gong

For a sound effect in a play, a lump of modelling clay with a mass of $50\,\mathrm{g}$ is thrown horizontally at a gong with a mass of $1.95\,\mathrm{kg}$ that hangs on strings. The lump sticks, the gong rings and swings so that its centre of mass rises by $2.0\,\mathrm{cm}$. At what speed did the lump arrive?

**Podatki:** $m = 0.050\,\mathrm{kg}$, $M = 1.95\,\mathrm{kg}$, $h = 0.020\,\mathrm{m}$, $g = 9.81\,\mathrm{m/s^2}$, the gong is at rest before the collision
**Iščemo:** the speed of the lump $v$

:::formula
After the collision: $V = \sqrt{2 g h}$. During the collision: $m v = (m + M)\,V$
:::

**Rešitev:**

1. We divide the problem into two parts. The collision is short and perfectly inelastic, so only momentum is conserved. In the swing after the collision, mechanical energy is conserved.
2. The second part first, because we know $h$: $V = \sqrt{2 \cdot 9.81 \cdot 0.020} \approx 0.626\,\mathrm{m/s}$.
3. From the conservation of momentum, express $v$ and calculate it.

:::premisli
What was the speed of the lump?
---
$v = \dfrac{m + M}{m}\,V = 40 \cdot 0.626\,\mathrm{m/s} \approx 25\,\mathrm{m/s}$. In the collision, $\frac{M}{m + M} = 97.5\,\%$ of the kinetic energy is lost, so you must not use the energy law across the collision.
:::

## Pogoste napake

- **Adding sizes without signs.** Bodies moving towards each other have momenta with opposite signs. First choose the positive direction.
- **“If momentum is conserved, kinetic energy is conserved too.”** Momentum is conserved in every collision, kinetic energy only in an elastic one. When bodies stick together, some of it is always lost.
- **“In an elastic collision the balls share the velocity.”** If both continue at $v_1/2$, the momentum is correct, but the kinetic energy is only half. With equal masses the first one stops and the second carries away all the velocity.
- **“The body that is hit cannot get more momentum than the incoming one brought.”** It can, if the incoming one bounces back and has negative momentum after the collision.
- **The energy law across an inelastic collision.** For the lump and the gong it is wrong to write $\tfrac12 m v^2 = (m + M) g h$. Divide the collision into two parts with different laws.

## Povzetek

- Momentum $p = mv$ is a vector; on a straight line we write it with a sign.
- Impulse: $F\Delta t = \Delta p$. A rebound gives a larger impulse than stopping.
- In a closed system the sum of the momenta is conserved in every collision, push-off and explosion.
- An elastic collision also conserves kinetic energy; the velocities change, but the relative velocity is simply reversed: $v_1 - v_2 = v_2' - v_1'$.
- Perfectly inelastic collision: $v' = \dfrac{m_1 v_1 + m_2 v_2}{m_1 + m_2}$; the loss of kinetic energy is the largest.
- For $v_2 = 0$ and an elastic collision: $v_1' = \dfrac{m_1 - m_2}{m_1 + m_2}v_1$, $v_2' = \dfrac{2m_1}{m_1 + m_2}v_1$.
- Divide a compound problem into parts: the collision (momentum), the motion before and after it (energy, forces).

## Drugače: Z analogijo

Momentum is like money in a joint account of two band members. In every collision they just transfer it to each other: whatever one gains, the other loses. The total balance does not change.

The paradox from the introduction becomes simple once you allow debt. The first ball has $20$ units at the start. It transfers $30$ to the second and ends up at $-10$ itself. The sum is still $20$.

In this analogy kinetic energy is not money but something that cannot be negative: the square of a velocity is never negative. In an elastic collision this stock is conserved too, while in an inelastic one part of it is “eaten up by costs”: sound, heat, deformation.

## Drugače: Bolj natančno

Most collisions are neither perfectly elastic nor perfectly inelastic. The measure is the **coefficient of restitution**:

$$e = \frac{v_2' - v_1'}{v_1 - v_2}$$

In an elastic collision $e = 1$, when bodies stick together $e = 0$. A ball dropped from a height $H$ that bounces up to $h$ has $e = \sqrt{h/H}$.

A collision is easiest to describe in the **centre-of-mass frame**, which moves with the velocity of the centre of mass

$$v_\mathrm{T} = \frac{m_1 v_1 + m_2 v_2}{m_1 + m_2}$$

In this frame the total momentum is zero. In an elastic collision the bodies simply reverse their velocities; when they stick together, both stop. The part of the kinetic energy tied to the motion of the centre of mass is not lost in any collision. So the loss is

$$\Delta W_\mathrm{k} = \tfrac12\, m_\mathrm{r}\,(v_1 - v_2)^2\,(1 - e^2)$$

where $m_\mathrm{r} = \dfrac{m_1 m_2}{m_1 + m_2}$ is the reduced mass. Let us check with the cases from the stage: $m_\mathrm{r} = 24\,\mathrm{kg}$, $e = 0$, loss $\tfrac12 \cdot 24 \cdot 1.5^2 = 27\,\mathrm{J}$, as in the table.

A beautiful consequence for the plane: in an elastic collision of equal masses, one of which is at rest, the balls fly apart at a right angle, except in a head-on collision.

## Preveri se

? Steel balls in a marble music machine collide almost without loss of kinetic energy. What do we call such a collision?
- An inelastic collision, because you can hear a click.
~ The click means only a small loss. A collision in which kinetic energy is almost conserved is almost elastic.
+ An elastic collision.
- Every collision is like this, because energy is always conserved.
~ The total energy is indeed conserved, but the kinetic energy is not: in an inelastic collision part of it is converted into internal energy and sound.
> An elastic collision is a collision in which the sum of the kinetic energies is conserved. Momentum is conserved in every collision.

? What happens if a steel ball hits an identical, stationary ball elastically and head-on?
- Both continue at half the speed.
~ The momentum would be correct, but the kinetic energy would fall to half. Only balls that stick together move like this.
- The first bounces back at the same speed, the second stays at rest.
~ Then the momentum of the system would be reversed. Only a ball that hits a heavier one bounces back, and at almost the same speed only if it hits a much heavier one.
+ The first stops, the second flies off with the full velocity of the first.
> From $v_1' = \frac{m_1 - m_2}{m_1 + m_2} v_1$ with $m_1 = m_2$ you get $v_1' = 0$ and $v_2' = v_1$. This is how Newton's cradle works.

? A ball with a mass of $0.20\,\mathrm{kg}$ and a speed of $3.0\,\mathrm{m/s}$ hits a stationary ball with a mass of $0.40\,\mathrm{kg}$ elastically and head-on. At what speed in $\mathrm{m/s}$ does the ball that was hit fly off?
= 2.0 m/s | 0.05
~ 1.5 | You assumed that the first ball stops and gives up all its momentum. For $m_1 < m_2$ the first ball bounces back.
~ 1.0 | This is the common velocity if they stick together, or the speed of the first ball after it bounces back, not the velocity of the ball that was hit.
> $v_2' = \dfrac{2 m_1}{m_1 + m_2}\,v_1 = \dfrac{0.40}{0.60} \cdot 3.0 = 2.0\,\mathrm{m/s}$. The first ball bounces back at $-1.0\,\mathrm{m/s}$.

? The drawing shows two trolleys before a collision. After the collision they stick together. What is their common velocity?
:::risba skica
opis: On the left is a trolley with a mass of 2 kg moving to the right at a speed of 3 m/s. On the right is a trolley with a mass of 1 kg moving to the left at a speed of 4 m/s.
območje: 0; 0 .. 8; 3
enota: 36
črta: 0; 0,5 -> 8; 0,5 | siva
pravokotnik: 1; 0,6 .. 3; 1,6 | modra
pravokotnik: 5,5; 0,6 .. 7; 1,4 | oranžna
napis: 2; 1,1 | 2 kg | sredina
napis: 6,25; 1 | 1 kg | sredina
puščica: 1,4; 2,2 -> 2,6; 2,2 | 3 m/s | nad | puščica
puščica: 7,1; 2,2 -> 5,5; 2,2 | 4 m/s | nad | puščica
:::
- $3.3\,\mathrm{m/s}$ to the right
~ You added the sizes of the momenta, $6 + 4$. The trolley going to the left has negative momentum.
+ $0.67\,\mathrm{m/s}$ to the right
- $0.5\,\mathrm{m/s}$ to the left
~ You took the mean of the velocities, $\frac{3 - 4}{2}$. You must take the masses into account: the heavier trolley contributes more.
- The trolleys stop.
~ The momenta are not equal and opposite: $2 \cdot 3 = 6$, $1 \cdot 4 = 4\,\mathrm{kg\,m/s}$.
> Right is positive: $p = 2 \cdot 3 + 1 \cdot (-4) = 2\,\mathrm{kg\,m/s}$, $v' = \frac{2}{3}\,\mathrm{m/s} \approx 0.67\,\mathrm{m/s}$ to the right.

? A ball hits a stationary ball. Put the collisions in order from the smallest to the largest fraction of kinetic energy lost.
1. elastic collision, $m_2 = 3m_1$
2. sticking together, $m_2 = m_1/4$
3. sticking together, $m_2 = m_1$
4. sticking together, $m_2 = 3m_1$
> An elastic collision loses nothing. When a ball sticks to a stationary body, the fraction lost is $\frac{m_2}{m_1 + m_2}$: $0.2$; $0.5$ and $0.75$.

<<RACUN
vrednost: 40*1.5 | 60
vrednost: 40*1.5/100 | 0.6
vrednost: 0.5*40*1.5^2 | 45
vrednost: 0.5*100*0.6^2 | 18
vrednost: 2*40/100*1.5 | 1.2
vrednost: 0.05*(5+3)/0.002 | 200
vrednost: (0.1-0.3)/0.4*2 | -1
vrednost: 2*0.1/0.4*2 | 1
vrednost: -15*2.2/55 | -0.6
vrednost: 0.3*2+0.1*(-4) | 0.2
resi: 0.3*x+0.1*(x+6)=0.2 | x | -1
vrednost: 0.5*0.3*1^2+0.5*0.1*5^2 | 1.4
vrednost: sqrt(2*9.81*0.02) | 0.626
vrednost: (0.05+1.95)/0.05*sqrt(2*9.81*0.02) | 25.06
vrednost: 2*0.2/0.6*3 | 2
vrednost: (2*3-1*4)/3 | 0.667
vrednost: 0.5*40*60/100*1.5^2 | 27
>>

:::simboli
p | momentum | p = m v | kg\,m/s | a vector; on a straight line with a sign
m | mass | | kg | in Example 3 the mass of the lump
v | velocity | | m/s | in Example 3 the speed of the lump
m_1, m_2 | masses of the bodies | | kg
v_1, v_2 | velocities before the collision | | m/s
v_1', v_2' | velocities after the collision | | m/s
v' | common velocity after sticking together | v' = \frac{m_1 v_1 + m_2 v_2}{m_1 + m_2} | m/s
F | average force during the collision | | N
\Delta t | duration of the collision | | s
\Delta p | change in momentum | \Delta p = F \Delta t | kg\,m/s
W_\mathrm{k} | kinetic energy | W_\mathrm{k} = \tfrac12 m v^2 | J
\Delta W_\mathrm{k} | loss of kinetic energy in the collision | | J
M | mass of the gong | | kg
V | speed of the gong with the lump after the collision | V = \sqrt{2 g h} | m/s
h | height | | m | in Example 3 the rise of the gong's centre of mass
g | gravitational acceleration | | m/s^2
e | coefficient of restitution | e = \frac{v_2' - v_1'}{v_1 - v_2} | – | $1$ elastic, $0$ sticking together
v_\mathrm{T} | velocity of the centre of mass | v_\mathrm{T} = \frac{m_1 v_1 + m_2 v_2}{m_1 + m_2} | m/s
m_\mathrm{r} | reduced mass | m_\mathrm{r} = \frac{m_1 m_2}{m_1 + m_2} | kg
:::
