---
izvirnik: 40575e7712aa
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

After a concert Luka, the drummer in a student band, is lowering a case with an amplifier down a curved ramp from the stage. If it gets away from him, how fast does it hit the floor? With Newton's law $\sum\vec{F} = m\vec{a}$ he would have to follow the force on every little piece of the ramp, and in the impact of a drumstick on a drum he would not even know the force between them. So from Newton's law we derive two new tools, **energy** and **momentum**, together with the laws of their conservation: with them you connect the initial and final states without following everything in between. Conservation laws are among the most general in nature; you meet energy calculations in metabolism, chemical reactions, power stations and machines, and momentum in car crashes, jet propulsion, explosions and collisions of molecules in a gas.

## Razlaga

### First an example

Let us calculate Luka's case with the conservation of energy, which you know from grammar school: mass $10\,\mathrm{kg}$, height of the stage $0.80\,\mathrm{m}$, the case slides from rest, and we neglect friction. The normal force of the ramp is always perpendicular to the motion and does no work, so the case receives all of the potential energy it loses, $mgh = 10 \cdot 9.81 \cdot 0.80\,\mathrm{J} \approx 78.5\,\mathrm{J}$, as kinetic energy. From $\tfrac{1}{2}mv^2 = mgh$ it follows that $v = \sqrt{2gh} = \sqrt{2 \cdot 9.81 \cdot 0.80}\,\mathrm{m/s} \approx 3.96\,\mathrm{m/s}$. The mass cancels, and the shape of the ramp does not appear in the calculation at all. Below we generalise step by step why such a calculation works: from the work of a force through potential energy to the conservation of energy, and then to momentum, which governs collisions.

### Work and power

**1. Work of a force.** A constant force $\vec{F}$ over a displacement $\Delta\vec{r}$ does the work

$$A = \vec{F}\cdot\Delta\vec{r} = F\,\Delta r\cos\varphi,$$

where $\varphi$ is the angle between the force and the displacement. The unit is the joule: $1\,\mathrm{J} = 1\,\mathrm{N\,m}$. Work is positive if the force has a component in the direction of motion, negative if it has a component against the motion (friction), and zero if the force is perpendicular to the displacement (the normal force of a surface, the force in uniform circular motion). In general: let a body move along a curve from position $\vec{r}_1$ to position $\vec{r}_2$, and let a force $\vec{F}$ act on it that may vary along the path. The work of the force is the line integral

$$A = \int_{\vec{r}_1}^{\vec{r}_2} \vec{F}\cdot\mathrm{d}\vec{r}.$$

In one dimension this is the area under the graph of $F(x)$. A spring acts with a force $F = -kx$; to stretch it by $x$ we have to act with a force $kx'$ at each intermediate extension $x'$, so the work required is $A = \int_0^x kx'\,\mathrm{d}x' = \tfrac{1}{2}kx^2$.

:::premisli
You carry a heavy bag at constant speed along a horizontal corridor. Does the force of your hand do work on the bag?
---
No. The hand holds the bag with a force vertically upwards, while the displacement is horizontal, so $\cos\varphi = \cos 90^\circ = 0$ and $A = 0$. Tiredness is a consequence of the consumption of chemical energy in the muscles themselves (the fibres keep contracting), not of work on the bag.
:::

**2. Power.** Power is work per unit time: $P = \mathrm{d}A/\mathrm{d}t$. Since $\mathrm{d}A = \vec{F}\cdot\mathrm{d}\vec{r}$ and $\mathrm{d}\vec{r} = \vec{v}\,\mathrm{d}t$, we have $P = \vec{F}\cdot\vec{v}$. The unit is the watt, $1\,\mathrm{W} = 1\,\mathrm{J/s}$.

### Energy

**3. Kinetic energy and the work–energy theorem.** The kinetic energy of a body of mass $m$ and speed $v$ is $W_k = \tfrac{1}{2}mv^2$. **Work–energy theorem:** let several forces act on a point body of constant mass $m$, and let the body move from position 1 (speed $v_1$) to position 2 (speed $v_2$). Then the work of the resultant of all the forces is

$$A_{\text{all forces}} = \Delta W_k = \tfrac{1}{2}mv_2^2 - \tfrac{1}{2}mv_1^2.$$

*Proof.* From $\sum\vec{F} = m\,\mathrm{d}\vec{v}/\mathrm{d}t$ and $\mathrm{d}\vec{r} = \vec{v}\,\mathrm{d}t$ it follows that $\sum\vec{F}\cdot\mathrm{d}\vec{r} = m\vec{v}\cdot\mathrm{d}\vec{v} = \mathrm{d}\left(\tfrac{1}{2}mv^2\right)$. The integral from position 1 to position 2 gives $A_{\text{all forces}} = \tfrac{1}{2}mv_2^2 - \tfrac{1}{2}mv_1^2$.

**4. Conservative forces and potential energy.** A force $\vec{F}(\vec{r})$ that depends only on position is **conservative** if its work between any two positions is the same along all paths; equivalently: the work around every closed path is zero (weight, spring force, gravitation, electric force). For such a force we choose a reference position $\vec{r}_0$ and define the **potential energy** $W_p(\vec{r}) = -\int_{\vec{r}_0}^{\vec{r}}\vec{F}\cdot\mathrm{d}\vec{r}$; then $A_{\text{cons}} = -\Delta W_p$:

- weight near the surface ($F_z = -mg$, $z$ axis upwards, reference $z = 0$): $W_p = -\int_0^h(-mg)\,\mathrm{d}z = mgh$,
- elastic energy of a spring (reference $x = 0$): $W_p = \tfrac{1}{2}kx^2$,
- gravitation (reference at infinity): $W_p = -\int_\infty^r\left(-\dfrac{GmM}{r'^2}\right)\mathrm{d}r' = -G\dfrac{mM}{r}$.

Friction and drag are not conservative: their work depends on the length of the path and is negative in sliding over a surface at rest.

**5. The theorem of conservation of mechanical energy.** If all the forces that do work on a body are conservative (the work of the other forces is $A' = 0$), then the **mechanical energy** $W_k + W_p$ is constant. *Proof.* We split the work of all the forces: $A_{\text{all forces}} = A_{\text{cons}} + A' = -\Delta W_p + A'$. By the work–energy theorem this is $\Delta W_k$, so

$$\Delta W_k + \Delta W_p = A',$$

and when $A' = 0$, $\Delta(W_k + W_p) = 0$. Friction reduces the mechanical energy ($A' < 0$), a motor or muscles increase it ($A' > 0$). The total energy, which also includes internal energy, is always conserved: the “lost” mechanical energy is converted to internal energy (heating).

### Momentum and collisions

**6. Momentum and impulse.** Momentum is the vector $\vec{G} = m\vec{v}$, with the unit $\mathrm{kg\,m/s}$. Newton's second law in its general form is $\sum\vec{F} = \mathrm{d}\vec{G}/\mathrm{d}t$. Integrating from $t_1$ to $t_2$ gives the **impulse–momentum theorem**:

$$\Delta\vec{G} = \int_{t_1}^{t_2}\sum\vec{F}\,\mathrm{d}t.$$

The integral on the right is the **impulse**. We can achieve the same impulse with a large force over a short time or with a small force over a long time.

**7. The theorem of conservation of momentum.** Let there be a system of $N$ bodies between which internal forces $\vec{F}_{ij}$ act (the force of body $j$ on body $i$), and let external forces also act on the bodies. If the sum of the external forces on the system is zero (or negligible during a short collision), then the total momentum is constant:

$$\sum_i m_i\vec{v}_i = \sum_i m_i\vec{v}_i\,'.$$

*Proof.* $\dfrac{\mathrm{d}}{\mathrm{d}t}\sum_i\vec{G}_i = \sum_i\vec{F}_i^{\text{zun}} + \sum_i\sum_{j\neq i}\vec{F}_{ij}$. By Newton's third law $\vec{F}_{ij} = -\vec{F}_{ji}$, so the terms in the double sum cancel in pairs and we are left with $\mathrm{d}\vec{G}/\mathrm{d}t = \sum\vec{F}^{\text{zun}} = 0$. The equation is a vector equation: if only one component of the external forces is zero (for example the horizontal one), only that component of $\vec{G}$ is conserved.

**8. Collisions.** In every collision (when external forces are negligible) momentum is conserved. The kinds of collision differ in what happens to the kinetic energy:

| Collision | Momentum | Kinetic energy | Example |
|---|---|---|---|
| elastic | is conserved | is conserved | billiard balls, gas molecules |
| inelastic | is conserved | part is converted to internal energy and deformation | a ball that bounces lower than it fell from |
| perfectly inelastic | is conserved | the loss is the greatest possible; the bodies move together after the collision | ballistic pendulum, carts that stick together |

In a perfectly inelastic collision the common velocity is $\vec{v}\,' = \dfrac{m_1\vec{v}_1 + m_2\vec{v}_2}{m_1 + m_2}$.

For a head-on elastic collision in which the second body is at rest before the collision, the two conservation laws give:

$$v_1' = \frac{m_1 - m_2}{m_1 + m_2}\,v_1, \qquad v_2' = \frac{2m_1}{m_1 + m_2}\,v_1.$$

*Derivation.* We write the conservation laws as $m_1(v_1 - v_1') = m_2v_2'$ and $m_1(v_1^2 - v_1'^2) = m_2v_2'^2$. We divide the second equation by the first (for $v_1' \neq v_1$) and get $v_1 + v_1' = v_2'$: the relative velocity only changes sign. We substitute this into the first equation and solve for $v_1'$, and then for $v_2'$.

When the masses are equal, the bodies exchange velocities. A light body bounces off a heavy one with almost unchanged speed, while a heavy body sends a light one forwards at almost twice its own speed.

:::premisli
Can **all** the kinetic energy be converted to internal energy in a collision of two bodies? When?
---
Only if the total momentum before the collision is zero, for example when two identical bodies with equal and opposite velocities crash into each other and stick together. Since momentum is conserved, the bodies must move after the collision if the momentum was different from zero before it, and some of the kinetic energy remains.
:::

**9. Centre of mass.** For a system of bodies we define the centre of mass $\vec{r}_{ms} = \sum m_i\vec{r}_i / \sum m_i$. By differentiating we get $\vec{G} = m_{\text{tot}}\vec{v}_{ms}$, and from the proof in point 7 $m_{\text{tot}}\vec{a}_{ms} = \sum\vec{F}^{\text{zun}}$. The centre of mass of a system without external forces therefore moves uniformly in a straight line, whatever goes on between the bodies.

## Rešeni primeri

### Example 1 (easier)

A technician pushes a case of guitar effects along a smooth stage. The case has a mass of $2.0\,\mathrm{kg}$ and is initially at rest, and over a distance of $3.0\,\mathrm{m}$ the technician acts on it with a horizontal force of $10\,\mathrm{N}$. We neglect friction. What speed does the case reach?

**Podatki:** $m = 2.0\,\mathrm{kg}$, $v_1 = 0$, $F = 10\,\mathrm{N}$ (parallel to the displacement), $s = 3.0\,\mathrm{m}$, no friction
**Iščemo:** the final speed $v_2$

:::formula
$A = Fs$, $A = \Delta W_k = \tfrac{1}{2}mv_2^2 - \tfrac{1}{2}mv_1^2$
:::

**Rešitev:**

1. The weight and the normal force are perpendicular to the displacement and do no work. Only the pushing force does work: $A = 10\,\mathrm{N} \cdot 3.0\,\mathrm{m} = 30\,\mathrm{J}$.
2. By the work–energy theorem $\tfrac{1}{2}mv_2^2 = 30\,\mathrm{J}$ (since the case is initially at rest, all the work is simply the final kinetic energy).
3. $v_2 = \sqrt{2A/m} = \sqrt{2 \cdot 30\,\mathrm{J} / 2.0\,\mathrm{kg}} = \sqrt{30}\,\mathrm{m/s} \approx 5.48\,\mathrm{m/s}$.
4. Answer: the case reaches a speed of approximately $5.48\,\mathrm{m/s}$.

### Example 2

A child on a sledge (total mass $20\,\mathrm{kg}$) starts from rest down a hill $10\,\mathrm{m}$ high and reaches a speed of $12\,\mathrm{m/s}$ at the bottom. How much work was done by friction? What would the speed be without friction? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $m = 20\,\mathrm{kg}$, $h = 10\,\mathrm{m}$, $v_1 = 0$, $v_2 = 12\,\mathrm{m/s}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the work of friction $A_{fr}$ and the speed $v_0$ without friction

:::formula
$\Delta W_k + \Delta W_p = A_{fr}$; without friction $\tfrac{1}{2}mv_0^2 = mgh$
:::

**Rešitev:**

1. The change in potential energy is negative, because the sledge goes down: $\Delta W_p = -mgh = -20 \cdot 9.81 \cdot 10\,\mathrm{J} = -1962\,\mathrm{J}$.
2. The change in kinetic energy: $\Delta W_k = \tfrac{1}{2} \cdot 20\,\mathrm{kg} \cdot (12\,\mathrm{m/s})^2 = 1440\,\mathrm{J}$.
3. Friction is the only non-conservative force that does work, so from $\Delta W_k + \Delta W_p = A_{fr}$ it follows that $A_{fr} = 1440\,\mathrm{J} - 1962\,\mathrm{J} = -522\,\mathrm{J}$.
4. Without friction the mechanical energy is conserved, so $\tfrac{1}{2}mv_0^2 = mgh$ and the mass cancels: $v_0 = \sqrt{2gh} = \sqrt{2 \cdot 9.81 \cdot 10}\,\mathrm{m/s} \approx 14.0\,\mathrm{m/s}$.
5. Answer: friction did $-522\,\mathrm{J}$ of work (this much mechanical energy was converted to internal energy of the snow and sledge); without friction the speed would be approximately $14.0\,\mathrm{m/s}$.

### Example 3 (harder)

A wooden block of mass $2.0\,\mathrm{kg}$ hangs on strings of length $1.50\,\mathrm{m}$ (a ballistic pendulum). A projectile of mass $10\,\mathrm{g}$ flies into it horizontally and gets stuck in it; the block then swings to at most $30.0^\circ$ from the vertical. What was the speed of the projectile, and what fraction of its kinetic energy is converted to internal energy in the collision? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $m = 10\,\mathrm{g} = 0.010\,\mathrm{kg}$, $M = 2.0\,\mathrm{kg}$ (initially at rest), $l = 1.50\,\mathrm{m}$, $\vartheta = 30.0^\circ$, the collision is perfectly inelastic, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the speed of the projectile $v$, the fraction of kinetic energy lost

:::formula
Swing after the collision: $h = l(1 - \cos\vartheta)$, $\tfrac{1}{2}(m + M)v'^2 = (m + M)gh$. Collision: $mv = (m + M)v'$.
:::

**Rešitev:**

1. We split the event into two parts with different conservation laws: in the collision the horizontal momentum is conserved (energy is not), and in the swing after the collision the mechanical energy is conserved (the strings are perpendicular to the motion and do no work). We calculate backwards from the end.
2. The rise of the block from geometry: $h = l(1 - \cos\vartheta) = 1.50 \cdot (1 - \cos 30.0^\circ)\,\mathrm{m} \approx 0.201\,\mathrm{m}$.
3. The speed just after the collision from the conservation of mechanical energy (the mass cancels): $v' = \sqrt{2gh} = \sqrt{2 \cdot 9.81 \cdot 0.201}\,\mathrm{m/s} \approx 1.99\,\mathrm{m/s}$.
4. During the short collision the strings stay vertical, so there are no horizontal external forces and $mv = (m + M)v'$: $v = \dfrac{(m + M)v'}{m} = \dfrac{2.010 \cdot 1.986}{0.010}\,\mathrm{m/s} \approx 399\,\mathrm{m/s}$.
5. The fraction in general: since $v' = mv/(m + M)$, we have $W_k' = \tfrac{1}{2}(m + M)v'^2 = \dfrac{(mv)^2}{2(m + M)}$ and $W_k = \dfrac{(mv)^2}{2m}$, so $W_k'/W_k = m/(m + M)$, and the fraction converted to internal energy is $\dfrac{M}{m + M} = \dfrac{2.0}{2.010} \approx 0.995$.
6. Answer: the projectile arrived at a speed of approximately $400\,\mathrm{m/s}$, and in the collision approximately $99.5\,\%$ of its kinetic energy is converted to internal energy of the block and the projectile.

### Example 4: your turn

We push a block of mass $0.50\,\mathrm{kg}$ against a spring with a spring constant of $200\,\mathrm{N/m}$, compress the spring by $10\,\mathrm{cm}$ and release the block. The surface is smooth. At what speed does the block leave the spring?

**Podatki:** $m = 0.50\,\mathrm{kg}$, $k = 200\,\mathrm{N/m}$, $x = 10\,\mathrm{cm} = 0.10\,\mathrm{m}$, $v_1 = 0$, no friction
**Iščemo:** the speed $v$ when the block leaves the spring

:::formula
$\tfrac{1}{2}kx^2 = \tfrac{1}{2}mv^2$
:::

**Rešitev:**

1. The surface is smooth, and the weight and the normal force are perpendicular to the displacement and do no work. The mechanical energy is therefore conserved: the elastic energy of the spring is converted entirely to the kinetic energy of the block.
2. The elastic energy of the compressed spring: $W_p = \tfrac{1}{2} \cdot 200\,\mathrm{N/m} \cdot (0.10\,\mathrm{m})^2 = 1.0\,\mathrm{J}$.
3. Now you: write $\tfrac{1}{2}mv^2 = W_p$, solve for $v$ and substitute the data.

:::premisli
What is the speed of the block when it leaves the spring?
---
$v = \sqrt{2W_p/m} = \sqrt{2 \cdot 1.0\,\mathrm{J}/0.50\,\mathrm{kg}} = 2.0\,\mathrm{m/s}$.
:::

## Pogoste napake

- **Conserving energy in an inelastic collision.** Momentum is always conserved in a collision, but kinetic energy only in an elastic one. For a ballistic pendulum the collision and the swing must be treated separately.
- **Momentum as a scalar.** $\vec{G}$ is a vector. A ball at $5\,\mathrm{m/s}$ that bounces back at $5\,\mathrm{m/s}$ changes its momentum by $2mv$, not by zero.
- **Work of the normal or radial force.** A force perpendicular to the displacement does no work, even if it is large.
- **Forgotten work of friction.** Friction does the work $-F_{fr}s$, which depends on the length of the path, not on the height difference.
- **The work–energy theorem with only one force.** The theorem uses the work of **all** the forces on the body (or the work of the resultant), not just the work of the force mentioned in the problem.
- **The zero of potential energy.** The choice of where $W_p = 0$ is arbitrary, but the whole calculation must use the same choice; only differences matter physically.
- **Grams.** Convert the mass to kilograms before calculating ($10\,\mathrm{g} = 0.010\,\mathrm{kg}$).

## Povzetek

- Work: $A = \int\vec{F}\cdot\mathrm{d}\vec{r}$, for a constant force $A = Fs\cos\varphi$; power $P = \vec{F}\cdot\vec{v}$.
- Work–energy theorem: $A_{\text{all forces}} = \Delta(\tfrac{1}{2}mv^2)$.
- Conservative forces have a potential energy ($mgh$, $\tfrac{1}{2}kx^2$, $-GmM/r$); $\Delta W_k + \Delta W_p = A'$; without non-conservative forces the mechanical energy is conserved.
- $\vec{G} = m\vec{v}$, $\Delta\vec{G} = \int\vec{F}\,\mathrm{d}t$; without external forces the total momentum is conserved.
- Collisions: momentum is always conserved, kinetic energy only in an elastic collision; perfectly inelastic collision: common velocity $\sum m_i v_i / \sum m_i$.

## Za izpit

You must be able to state:

- the definition of work as a line integral and of power, and the derivation of $P = \vec{F}\cdot\vec{v}$ and of the work in stretching a spring;
- the work–energy theorem with its conditions and its proof from Newton's second law;
- the definition of a conservative force and of potential energy, and the theorem of conservation of mechanical energy with its condition and proof;
- the impulse–momentum theorem and the theorem of conservation of momentum of a system (condition: the sum of the external forces is zero) with the proof from Newton's third law;
- the derivation of the velocities after a head-on elastic collision and of the fraction of kinetic energy lost in a perfectly inelastic collision.

### Problem 1

Block A of mass $0.40\,\mathrm{kg}$ slides from rest down a smooth curved ramp from a height of $0.80\,\mathrm{m}$ onto a horizontal surface. The first part of the surface is $1.0\,\mathrm{m}$ long and rough (coefficient of friction $0.20$), followed by a smooth part. At the beginning of the smooth part block B of mass $1.20\,\mathrm{kg}$ is at rest, and behind it is a horizontal spring with a spring constant of $480\,\mathrm{N/m}$. Block A collides with B head-on and elastically. Calculate the speed of A just before the collision, the velocities of both blocks after the collision, the maximum compression of the spring and where A stops. Take $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. From the top to the collision: the normal forces do no work, friction does $A_{fr} = -\mu m_A g s$. From $\Delta W_k + \Delta W_p = A_{fr}$ it follows that $\tfrac{1}{2}m_Av_A^2 = m_Agh - \mu m_Ags$, so $v_A = \sqrt{2g(h - \mu s)}$. Since $h - \mu s = 0.80\,\mathrm{m} - 0.20 \cdot 1.0\,\mathrm{m} = 0.60\,\mathrm{m}$, we have $v_A = \sqrt{2 \cdot 9.81 \cdot 0.60}\,\mathrm{m/s} \approx 3.43\,\mathrm{m/s}$.
2. Elastic collision with B at rest: $v_A' = \dfrac{0.40 - 1.20}{1.60} \cdot 3.431\,\mathrm{m/s} \approx -1.72\,\mathrm{m/s}$ (A bounces back), $v_B' = \dfrac{2 \cdot 0.40}{1.60} \cdot 3.431\,\mathrm{m/s} \approx 1.72\,\mathrm{m/s}$.
3. Momentum check: before the collision $0.40 \cdot 3.431 \approx 1.37\,\mathrm{kg\,m/s}$, after the collision $0.40 \cdot (-1.716) + 1.20 \cdot 1.716 \approx 1.37\,\mathrm{kg\,m/s}$.
4. Spring: on the smooth part the mechanical energy is conserved, $\tfrac{1}{2}m_Bv_B'^2 = \tfrac{1}{2}kx^2$, so $x = v_B'\sqrt{m_B/k} = 1.716 \cdot \sqrt{1.20/480}\,\mathrm{m} \approx 0.086\,\mathrm{m}$.
5. Block A returns to the rough part and is stopped by friction: $\tfrac{1}{2}m_Av_A'^2 = \mu m_Agd$, so $d = \dfrac{v_A'^2}{2\mu g} = \dfrac{1.716^2}{2 \cdot 0.20 \cdot 9.81}\,\mathrm{m} \approx 0.75\,\mathrm{m}$. This is less than $1.0\,\mathrm{m}$, so A does not reach the ramp again.
6. Answer: just before the collision A has a speed of $3.43\,\mathrm{m/s}$; after the collision A moves back at $1.72\,\mathrm{m/s}$ and B forwards at $1.72\,\mathrm{m/s}$; the spring is compressed by at most $8.6\,\mathrm{cm}$, and A stops $0.75\,\mathrm{m}$ before the place of the collision (that is, $0.25\,\mathrm{m}$ from the bottom of the ramp).

### Problem 2

State precisely the theorem of conservation of momentum for a system of bodies and prove it. A body of mass $m_1$ and velocity $v_1$ collides head-on with a body of mass $m_2$ at rest. Derive the velocities after an elastic collision and the fraction of kinetic energy that is converted to internal energy in a perfectly inelastic collision. Justify whether all the kinetic energy can be converted to internal energy in this collision.

**Rešitev:**

1. Theorem: if the sum of the external forces on a system of bodies is zero, the total momentum $\vec{G} = \sum_i m_i\vec{v}_i$ is constant.
2. Proof: $\dfrac{\mathrm{d}\vec{G}}{\mathrm{d}t} = \sum_i\vec{F}_i^{\text{zun}} + \sum_i\sum_{j\neq i}\vec{F}_{ij}$. By Newton's third law $\vec{F}_{ij} = -\vec{F}_{ji}$, so the double sum is zero, and when $\sum\vec{F}^{\text{zun}} = 0$ we have $\mathrm{d}\vec{G}/\mathrm{d}t = 0$.
3. Elastic collision: $m_1(v_1 - v_1') = m_2v_2'$ and $m_1(v_1^2 - v_1'^2) = m_2v_2'^2$. Dividing the second equation by the first gives $v_2' = v_1 + v_1'$.
4. We substitute into the first: $m_1(v_1 - v_1') = m_2(v_1 + v_1')$, so $v_1' = \dfrac{m_1 - m_2}{m_1 + m_2}\,v_1$ and $v_2' = v_1 + v_1' = \dfrac{2m_1}{m_1 + m_2}\,v_1$.
5. Perfectly inelastic collision: $v' = \dfrac{m_1v_1}{m_1 + m_2}$, $W_k' = \tfrac{1}{2}(m_1 + m_2)v'^2 = \dfrac{m_1}{m_1 + m_2} \cdot \tfrac{1}{2}m_1v_1^2$. The fraction converted to internal energy is $1 - \dfrac{m_1}{m_1 + m_2} = \dfrac{m_2}{m_1 + m_2}$.
6. For $m_1 > 0$ this fraction is always less than 1: the momentum $m_1v_1 \neq 0$ is conserved, so the bodies move after the collision and some kinetic energy remains. All of it would be converted only if the total momentum before the collision were zero.
7. Answer: $v_1' = \dfrac{m_1 - m_2}{m_1 + m_2}v_1$, $v_2' = \dfrac{2m_1}{m_1 + m_2}v_1$; in a perfectly inelastic collision the fraction $m_2/(m_1 + m_2)$ is lost, never all of the kinetic energy.

## Drugače: Na sliki

Energy is like water in three containers: during the descent it flows from the “potential” container to the “kinetic” one, and friction is a hole through which it drains into the “internal energy” container. The sum in all three is the same at all times.

For a collision, draw arrows for the momenta before and after it: their vector sum is the same before and after the collision.

The graph of $F(t)$ during a collision is a narrow peak; the area under it is the impulse, equal to the change in momentum. A cushion makes the peak lower and wider with the same area.

## Drugače: Uporaba v stroki

**Impact toughness (Charpy test).** The hammer of a pendulum ($20\,\mathrm{kg}$) is released from a height of $1.50\,\mathrm{m}$; after breaking a notched test specimen it rises only to $1.10\,\mathrm{m}$. The energy used for the fracture is $mg\Delta h = 20 \cdot 9.81 \cdot 0.40\,\mathrm{J} \approx 78\,\mathrm{J}$.

**Moderating neutrons.** In a nuclear reactor neutrons are slowed down by elastic collisions with the nuclei of the moderator. By the formula for a head-on elastic collision, a neutron stops on hitting a proton (equal mass), while on hitting a carbon nucleus ($m_2 \approx 12m_1$) it keeps $(11/13)^2 \approx 72\,\%$ of its kinetic energy, so it needs fewer collisions in water than in graphite.

**Mass spectrometry.** An ion with charge $e$ accelerated by a voltage $U$ gains $\tfrac{1}{2}mv^2 = eU$, so the time in which the ion covers the same distance is proportional to $\sqrt{m}$; this is the basis of the time-of-flight (TOF) spectrometer.

**Pumps.** To raise $10\,\mathrm{L/s}$ of water by $20\,\mathrm{m}$ at an efficiency of $70\,\%$, a pump needs a power of $P = \rho Q g h/\eta = 1000 \cdot 0.010 \cdot 9.81 \cdot 20/0.70\,\mathrm{W} \approx 2.8\,\mathrm{kW}$.

## Drugače: Korak za korakom s številkami

A small ball of mass $1.0\,\mathrm{kg}$ and velocity $6.0\,\mathrm{m/s}$ collides head-on and elastically with a ball of mass $2.0\,\mathrm{kg}$ at rest. What are the velocities after the collision?

1. **Conservation of momentum:** $1.0 \cdot 6.0 = 1.0\,v_1' + 2.0\,v_2'$.
2. **Conservation of kinetic energy:** $\tfrac{1}{2} \cdot 1.0 \cdot 36 = \tfrac{1}{2} \cdot 1.0\,v_1'^2 + \tfrac{1}{2} \cdot 2.0\,v_2'^2$.
3. **Formula for an elastic collision:** $v_1' = \frac{1.0 - 2.0}{3.0} \cdot 6.0\,\mathrm{m/s} = -2.0\,\mathrm{m/s}$.
4. **The second ball:** $v_2' = \frac{2 \cdot 1.0}{3.0} \cdot 6.0\,\mathrm{m/s} = 4.0\,\mathrm{m/s}$.
5. **Preizkus:** $1.0 \cdot (-2.0) + 2.0 \cdot 4.0 = 6.0\,\mathrm{kg\,m/s}$ ✓ and $\tfrac{1}{2} \cdot 1.0 \cdot 4.0 + \tfrac{1}{2} \cdot 2.0 \cdot 16 = 18\,\mathrm{J}$ ✓. The lighter ball bounces back.

## Drugače: Bolj natančno

**Conservative force and gradient.** If $\oint\vec{F}\cdot\mathrm{d}\vec{r} = 0$ around every closed path, there exists $W_p(\vec{r})$ such that $\vec{F} = -\nabla W_p$; in one dimension $F = -\mathrm{d}W_p/\mathrm{d}x$. Equilibrium positions are at the points where $\mathrm{d}W_p/\mathrm{d}x = 0$; a minimum is a stable equilibrium.

**The centre-of-mass frame.** We have $W_k = \tfrac{1}{2}m_{\text{tot}}v_{ms}^2 + W_k'$, where $W_k'$ is the kinetic energy relative to the centre of mass. The first term is conserved in a collision (because $\vec{G}$ is conserved), so at most $W_k'$ is converted to internal energy, and all of it in a perfectly inelastic collision.

## Preveri se

? What is the kinetic energy of a body of mass $2.0\,\mathrm{kg}$ moving at a speed of $3.0\,\mathrm{m/s}$?
- $6.0\,\mathrm{J}$
~ This is $mv = 6.0\,\mathrm{kg\,m/s}$, the momentum, not the energy; in kinetic energy the speed is squared.
+ $9.0\,\mathrm{J}$
- $18\,\mathrm{J}$
~ This is $mv^2$: you forgot the factor $\tfrac{1}{2}$.
> $W_k = \tfrac{1}{2}mv^2 = \tfrac{1}{2} \cdot 2.0 \cdot 9.0\,\mathrm{J} = 9.0\,\mathrm{J}$. You get $18\,\mathrm{J}$ if you forget the factor $\tfrac{1}{2}$, while $6.0$ is the momentum in $\mathrm{kg\,m/s}$.

? A cart of mass $1.0\,\mathrm{kg}$ and velocity $4.0\,\mathrm{m/s}$ runs into a cart of mass $3.0\,\mathrm{kg}$ at rest and sticks to it. What is the common velocity?
+ $1.0\,\mathrm{m/s}$
- $1.3\,\mathrm{m/s}$
~ You divided the momentum $4.0\,\mathrm{kg\,m/s}$ only by the mass of the cart at rest; after the collision both move, $4.0\,\mathrm{kg}$ together.
- $2.0\,\mathrm{m/s}$
~ You get this if you conserve kinetic energy; in a collision in which the carts stick together, part of the kinetic energy is converted to internal energy.
> $v' = \frac{1.0 \cdot 4.0}{4.0}\,\mathrm{m/s} = 1.0\,\mathrm{m/s}$. It is momentum that is conserved, not kinetic energy.

? What happens in a head-on elastic collision of two identical balls if the second is at rest before the collision?
- Both move forwards at half the speed.
~ This is how a perfectly inelastic collision ends; in an elastic collision the kinetic energy must also be conserved, but here it would be halved.
- The first bounces back with unchanged speed.
~ This is how a light ball bounces off a very heavy one. With equal masses the second ball would then have to gain the velocity $2v$ for momentum to be conserved, and the kinetic energy would increase, which is impossible.
+ The first stops and the second carries on with the velocity of the first.
> When $m_1 = m_2$, we have $v_1' = 0$ and $v_2' = v_1$: the balls exchange velocities. The first answer would be a perfectly inelastic collision, in which half of the kinetic energy is lost.

? A lift raises a load of mass $500\,\mathrm{kg}$ by $20\,\mathrm{m}$ in $25\,\mathrm{s}$ at constant speed. What is the average power for the lifting ($g = 9.81\,\mathrm{m/s^2}$)?
- $400\,\mathrm{W}$
~ You used the mass instead of the weight: the lift has to overcome the force $mg$, so the factor $g$ is missing.
- $98\,\mathrm{kW}$
~ This is the number for the work done, $mgh \approx 98\,\mathrm{kJ}$; for the power you still have to divide it by the time.
+ $3.9\,\mathrm{kW}$
> $P = mgh/t = 500 \cdot 9.81 \cdot 20 / 25\,\mathrm{W} = 3924\,\mathrm{W} \approx 3.9\,\mathrm{kW}$. $98\,\mathrm{kW}$ is the work done in $\mathrm{kJ}$, not the power.

? A ball of mass $m$ falls vertically to the floor at speed $v$ and bounces upwards at an equal speed. What is the change in its momentum?
- Zero, because the speed after the bounce is the same as before it.
~ Momentum is a vector: its magnitude is indeed the same, but its direction reverses, so $\Delta\vec{G} = m\vec{v}\,' - m\vec{v} \neq 0$.
+ $2mv$, directed upwards.
- $mv$, directed upwards.
~ You took into account only the momentum after the bounce; you also have to subtract the initial one, which points downwards, so the two magnitudes add up.
> Let us take upwards as the positive direction: $\Delta G = mv - (-mv) = 2mv$. This impulse is given to the ball by the floor, so the force of the floor during the bounce is large.

:::simboli
A | work of a force | A = \vec{F}\cdot\Delta\vec{r} = F\,\Delta r\cos\varphi | J |
A' | work of the non-conservative forces | A' = \Delta W_k + \Delta W_p | J | when A' = 0 the mechanical energy is conserved
F | force | | N
r | position vector | | m | Δr: displacement
\varphi | angle between the force and the displacement | | °
A_{\text{all forces}} | work of all the forces on the body | A_{\text{all forces}} = \Delta W_k | J | work–energy theorem
\Delta W_k | change in kinetic energy | \Delta W_k = \tfrac{1}{2}mv_2^2 - \tfrac{1}{2}mv_1^2 | J | kinetic energy is ½mv²
\Delta W_p | change in potential energy | | J | the work of conservative forces is −ΔW_p
m | mass of the body (ball) | | kg
v | speed | | m/s |
v' | common velocity after a perfectly inelastic collision | | m/s
v_1' | velocity of the first body after an elastic collision | v_1' = \frac{m_1 - m_2}{m_1 + m_2}\,v_1 | m/s | the second body is at rest before the collision
v_2' | velocity of the second body after an elastic collision | v_2' = \frac{2m_1}{m_1 + m_2}\,v_1 | m/s | the second body is at rest before the collision
v_1 | velocity of the first body (initial velocity) | | m/s | in a collision: velocity of the first body before the collision
v_2 | velocity of the second body (final velocity) | | m/s | in a collision: velocity of the second body
v_0 | speed at the bottom without friction | \tfrac{1}{2}mv_0^2 = mgh | m/s
G | momentum | G = mv | kg m/s | elsewhere G: gravitational constant
t | time | | s
i | index of a body in the system | | –
m_i | mass of the i-th body | | kg
m_1 | mass of the first body | | kg
m_2 | mass of the second body | | kg
s | distance | | m
A_{fr} | work of the friction force | A_{fr} = \Delta W_k + \Delta W_p | J | negative, because friction reduces the mechanical energy
g | gravitational acceleration | | m/s^2 | 9{,}81 m/s²
h | height | | m
M | mass of the block | | kg | elsewhere: mass of the Earth in −GmM/r
k | spring constant | | N/m
x | extension of the spring | | m
l | length of the strings of the pendulum | | m
\vartheta | maximum deflection of the pendulum from the vertical | h = l(1 - \cos\vartheta) | °
:::
