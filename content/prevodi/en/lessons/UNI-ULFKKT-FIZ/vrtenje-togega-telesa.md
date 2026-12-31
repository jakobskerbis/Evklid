---
izvirnik: c223d79c8965
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A classmate claims: “A motor spins up two equally heavy rotors equally fast; mass is just mass.” For motion in a straight line he would be right, but for rotation he is not. The fan in a laptop, the vibration motor in a phone and the rotor of a hard disk are all rotors for which it matters how far from the axis the mass is, not just how much of it there is. The phone also measures rotation: the gyroscope inside it detects how fast you are turning it. To describe rotation we need three new quantities, **torque**, **moment of inertia** and **angular momentum**, each of which has its counterpart in straight-line motion. You refute your classmate's claim when you see how the counterparts differ.

## Razlaga

### What stays the same and what is new

Rotation about a fixed axis is built on the pattern of motion in a straight line; each quantity has its counterpart. The differences are what you have to learn anew:

| straight-line motion | rotation about a fixed axis | what is new |
|---|---|---|
| distance $x$, velocity $v$ | angle $\varphi$, angular velocity $\omega$ | all points have the same $\omega$ but not the same $v = \omega r$ |
| force $F$ | torque $M = r_\perp F$ | it also matters where and in what direction the force acts |
| mass $m$ | moment of inertia $J = \sum m_ir_i^2$ | depends on the distribution of mass and the choice of axis |
| $F = ma$ | $M = J\alpha$ | |
| $G = mv$ | $\Gamma = J\omega$ | a body can change its own $J$ by means of internal forces |

### Kinematics and torque

**1. Rigid body and rotation about a fixed axis.** A rigid body is an idealisation in which the distances between the parts of the body do not change. In rotation about a fixed axis all points turn through the same angle $\varphi$, so they have the same angular velocity $\omega = \mathrm{d}\varphi/\mathrm{d}t$ and the same angular acceleration $\alpha = \mathrm{d}\omega/\mathrm{d}t$. A point at a distance $r$ from the axis has speed $v = \omega r$.

**2. Torque.** The torque of a force $\vec{F}$ acting at a point with position vector $\vec{r}$ relative to the axis (or to a chosen point) is

$$\vec{M} = \vec{r} \times \vec{F}, \qquad M = rF\sin\varphi = r_\perp F.$$

Here $\varphi$ is the angle between $\vec{r}$ and $\vec{F}$, and $r_\perp = r\sin\varphi$ is the **lever arm**: the perpendicular distance from the axis to the line of action of the force. The unit is $\mathrm{N\,m}$ (we do not write J, although the unit is the same). A force whose line of action passes through the axis has no torque. The direction of the vector $\vec{M}$ is given by the right-hand rule: fingers in the direction of rotation, thumb in the direction of the torque.

### Inertia in rotation

**3. Moment of inertia.** The kinetic energy of a rotating body is the sum of the contributions of its individual parts: $W_k = \sum\tfrac{1}{2}m_iv_i^2 = \tfrac{1}{2}\left(\sum m_ir_i^2\right)\omega^2$. The expression in brackets is the **moment of inertia** about the chosen axis:

$$J = \sum_i m_ir_i^2 \quad\text{or}\quad J = \int r^2\,\mathrm{d}m.$$

The unit is $\mathrm{kg\,m^2}$. The moment of inertia depends not only on the mass but also on how far from the axis the mass is distributed. Some values for homogeneous bodies of mass $m$:

| body | axis | $J$ |
|---|---|---|
| thin ring, radius $R$ | through the centre, perpendicular | $mR^2$ |
| solid cylinder (disc), radius $R$ | geometric axis | $\tfrac{1}{2}mR^2$ |
| solid sphere, radius $R$ | through the centre | $\tfrac{2}{5}mR^2$ |
| thin rod, length $l$ | through the centre, perpendicular | $\tfrac{1}{12}ml^2$ |
| thin rod, length $l$ | through the end, perpendicular | $\tfrac{1}{3}ml^2$ |

An example of the calculation: for a thin rod of linear density $\lambda = m/l$ and an axis through its end, $J = \int_0^l x^2\lambda\,\mathrm{d}x = \lambda l^3/3 = \tfrac13 ml^2$.

**Parallel axis theorem (Steiner's theorem).** Let a body of mass $m$ have moment of inertia $J_{ms}$ about an axis through its centre of mass, and let another axis be parallel to it at a distance $d$. Then the moment of inertia about the other axis is

$$J = J_{ms} + md^2.$$

*Proof:* we measure distances in a plane perpendicular to the axes. Let $\vec{r}_i = \vec{d} + \vec{r}_i\,'$, where $\vec{r}_i\,'$ is measured from the axis through the centre of mass. Then $\sum m_ir_i^2 = md^2 + 2\vec{d}\cdot\sum m_i\vec{r}_i\,' + \sum m_ir_i'^2$; the middle term is zero, because by the definition of the centre of mass $\sum m_i\vec{r}_i\,' = 0$. Consequence: of all parallel axes, a body has the smallest $J$ about the axis through its centre of mass.

**4. The fundamental law of rotation.** Let a rigid body rotate about a stationary axis. Then the sum of the torques of the external forces about this axis is

$$\sum M = J\alpha.$$

*Proof:* the particle $i$ moves in a circle of radius $r_i$, so in the tangential direction $F_{i,t} = m_ia_{i,t} = m_ir_i\alpha$. We multiply by $r_i$ and add: $\sum r_iF_{i,t} = \left(\sum m_ir_i^2\right)\alpha = J\alpha$. Internal forces act in pairs, equal and opposite and along the same line of action, so the sum of their torques is zero and only the torques of the external forces remain on the left.

Comparison with straight-line motion: force $\leftrightarrow$ torque, mass $\leftrightarrow$ moment of inertia, acceleration $\leftrightarrow$ angular acceleration.

:::premisli
Two wheels have the same mass and radius: in the first, all the mass is in a thin ring; the second is a solid disc. Which one spins up faster under the same torque?
---
The disc. The ring has $J = mR^2$ and the disc only $\tfrac{1}{2}mR^2$, because part of its mass is close to the axis. Under the same torque the disc has twice the angular acceleration, although the wheels are equally heavy.
:::

### Energy and angular momentum

**5. Energy and work in rotation.** The kinetic energy of rotation is $W_k = \tfrac{1}{2}J\omega^2$. When a body turns through $\mathrm{d}\varphi$, the point of application of the force moves by $r\,\mathrm{d}\varphi$ and the force does work $F_tr\,\mathrm{d}\varphi = M\,\mathrm{d}\varphi$. So the work of a torque is $A = \int M\,\mathrm{d}\varphi$ (for constant torque $A = M\varphi$) and the power is $P = M\omega$; from $M = J\,\mathrm{d}\omega/\mathrm{d}t$ it follows that $M\,\mathrm{d}\varphi = J\omega\,\mathrm{d}\omega$ (because $\mathrm{d}\varphi/\mathrm{d}t = \omega$) and, after integration, $A = \Delta\left(\tfrac12 J\omega^2\right)$. A body that **rolls** without slipping (the point of contact is at rest) has both kinds of kinetic energy:

$$W_k = \tfrac{1}{2}mv_{ms}^2 + \tfrac{1}{2}J_{ms}\omega^2, \qquad v_{ms} = \omega R.$$

Derivation: at a given instant the body rotates about the point of contact, for which by the parallel axis theorem $J = J_{ms} + mR^2$; so $W_k = \tfrac12(J_{ms} + mR^2)\omega^2$, and with $\omega R = v_{ms}$ we obtain the expression above.

**6. Angular momentum.** For a point particle the angular momentum is $\vec{\Gamma} = \vec{r} \times m\vec{v}$, and for a rigid body rotating about an axis of symmetry $\vec{\Gamma} = J\vec{\omega}$. The unit is $\mathrm{kg\,m^2/s}$. The general law of rotation is

$$\sum\vec{M} = \frac{\mathrm{d}\vec{\Gamma}}{\mathrm{d}t}.$$

*Proof for a particle:* $\dot{\vec{\Gamma}} = \dot{\vec{r}}\times m\vec{v} + \vec{r}\times m\dot{\vec{v}} = \vec{v}\times m\vec{v} + \vec{r}\times\vec{F} = \vec{M}$. For a system of particles we add up; the torques of internal forces cancel in pairs, so $\vec{M}$ is the sum of the torques of the external forces (about a stationary point or the centre of mass).

**Conservation of angular momentum.** If the sum of the torques of the external forces is zero, the angular momentum of the system is constant. For a body that changes its moment of inertia about a fixed axis, $J_1\omega_1 = J_2\omega_2$. A body that reduces its moment of inertia (a figure skater pulling in her arms) spins faster.

:::premisli
You are sitting still on a swivel chair, holding a bicycle wheel above your head. You spin the wheel clockwise (seen from above). What does the chair do?
---
It rotates in the opposite direction. Only internal forces act between you and the wheel, so the total angular momentum remains zero: the angular momentum of the wheel in one direction must be balanced by an equally large angular momentum of you and the chair in the other.
:::

### Equilibrium and procedure

**7. Equilibrium of a rigid body.** A rigid body that is initially at rest remains at rest if both conditions are satisfied at all times:

$$\sum\vec{F} = 0, \qquad \sum\vec{M} = 0.$$

We can calculate torques about any point: if $\sum\vec{F} = 0$, the sum of the torques about the point $\vec{a}$ is $\sum(\vec{r}_i - \vec{a})\times\vec{F}_i = \sum\vec{r}_i\times\vec{F}_i - \vec{a}\times\sum\vec{F}_i = \sum\vec{r}_i\times\vec{F}_i$, so it does not depend on the choice of point. It is best to choose a point through which an unknown force passes, because that force then has no torque.

**8. Procedure.** (1) Draw the body and all the forces with their points of application. (2) Choose the axis and the positive direction of rotation. (3) For each force determine the lever arm and the sign of the torque. (4) For bodies moving in a straight line write $\sum F = ma$, for rotating ones $\sum M = J\alpha$. (5) Link the equations with the kinematic constraint, for example $a = \alpha R$ for a rope that does not slip on a pulley.

## Rešeni primeri

### Example 1 (easier)

We tighten a nut with a spanner $25\,\mathrm{cm}$ long. At the end of the spanner we apply a force of $80\,\mathrm{N}$ at an angle of $60^\circ$ to the handle. What is the torque on the nut?

**Podatki:** $r = 25\,\mathrm{cm} = 0.25\,\mathrm{m}$, $F = 80\,\mathrm{N}$, $\varphi = 60^\circ$ (between the handle and the force)
**Iščemo:** the torque $M$

:::formula
$M = rF\sin\varphi$
:::

**Rešitev:**

1. Only the perpendicular distance from the axis to the line of action of the force counts, so the lever arm is $r_\perp = r\sin\varphi = 0.25\,\mathrm{m} \cdot \sin 60^\circ \approx 0.217\,\mathrm{m}$.
2. Torque: $M = r_\perp F = 0.2165\,\mathrm{m} \cdot 80\,\mathrm{N} \approx 17.3\,\mathrm{N\,m}$.
3. With a perpendicular force the torque would be $0.25 \cdot 80\,\mathrm{N\,m} = 20\,\mathrm{N\,m}$, which is the most we can achieve with this force.
4. Answer: the torque on the nut is approximately $17.3\,\mathrm{N\,m}$.

### Example 2

A light string is wound around a disc (a solid homogeneous cylinder) of mass $3.0\,\mathrm{kg}$ and radius $10\,\mathrm{cm}$ that can rotate without friction about a horizontal axis. A weight of mass $0.50\,\mathrm{kg}$ hangs from the string. We release the weight from rest. What is its acceleration, what is the tension in the string, and what speed does the weight have after descending $1.0\,\mathrm{m}$? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $M_k = 3.0\,\mathrm{kg}$, $R = 10\,\mathrm{cm} = 0.10\,\mathrm{m}$, $J = \tfrac{1}{2}M_kR^2$, $m = 0.50\,\mathrm{kg}$, $v_0 = 0$, $h = 1.0\,\mathrm{m}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the acceleration $a$, the tension in the string $F_v$, the speed $v$ after $1.0\,\mathrm{m}$

:::formula
Weight: $mg - F_v = ma$. Disc: $F_vR = J\alpha$. Constraint: $a = \alpha R$. It follows that $a = \dfrac{mg}{m + J/R^2}$; $v^2 = 2ah$.
:::

**Rešitev:**

1. We need the moment of inertia of the disc in the equation for the disc: $J = \tfrac{1}{2} \cdot 3.0\,\mathrm{kg} \cdot (0.10\,\mathrm{m})^2 = 0.015\,\mathrm{kg\,m^2}$, so $J/R^2 = 1.5\,\mathrm{kg}$.
2. From the equation for the disc and the constraint: $F_v = J\alpha/R = (J/R^2)\,a$. We substitute into the equation for the weight: $mg = (m + J/R^2)\,a$.
3. Acceleration: $a = \dfrac{0.50 \cdot 9.81}{0.50 + 1.5}\,\mathrm{m/s^2} \approx 2.45\,\mathrm{m/s^2}$.
4. The tension in the string from the equation for the weight: $F_v = m(g - a) = 0.50\,\mathrm{kg} \cdot (9.81 - 2.45)\,\mathrm{m/s^2} \approx 3.68\,\mathrm{N}$, which is less than the force of gravity on the weight ($4.91\,\mathrm{N}$).
5. The acceleration is constant, so the speed after $1.0\,\mathrm{m}$ is $v = \sqrt{2ah} = \sqrt{2 \cdot 2.45 \cdot 1.0}\,\mathrm{m/s} \approx 2.21\,\mathrm{m/s}$.
6. Check using energy: $mgh = 4.905\,\mathrm{J}$; $\tfrac{1}{2}mv^2 + \tfrac{1}{2}J(v/R)^2 \approx 1.23\,\mathrm{J} + 3.68\,\mathrm{J} = 4.91\,\mathrm{J}$. ✓
7. Answer: the weight falls with an acceleration of approximately $2.45\,\mathrm{m/s^2}$, the tension in the string is approximately $3.68\,\mathrm{N}$, and after $1.0\,\mathrm{m}$ the weight has a speed of approximately $2.21\,\mathrm{m/s}$.

### Example 3 (harder)

A student sits on a swivel chair holding two weights in outstretched arms. The total moment of inertia is $6.0\,\mathrm{kg\,m^2}$ and the chair rotates at $0.50$ revolutions per second. The student pulls in their arms, which reduces the moment of inertia to $2.0\,\mathrm{kg\,m^2}$. What is the new frequency of rotation? How does the kinetic energy change, and where does the difference come from? To what value would the student have to reduce the moment of inertia to rotate at $2.0$ revolutions per second, and how much work would the student do in the process? Neglect friction in the bearing.

**Podatki:** $J_1 = 6.0\,\mathrm{kg\,m^2}$, $\nu_1 = 0.50\,\mathrm{s^{-1}}$, $J_2 = 2.0\,\mathrm{kg\,m^2}$, $\nu_3 = 2.0\,\mathrm{s^{-1}}$, no external torques
**Iščemo:** $\nu_2$, $W_{k1}$, $W_{k2}$ and the work done by the student; $J_3$ for $\nu_3$ and the work for this change

:::formula
$J_1\omega_1 = J_2\omega_2$, $\omega = 2\pi\nu$, $W_k = \tfrac{1}{2}J\omega^2 = \dfrac{\Gamma^2}{2J}$, $A = \dfrac{\Gamma^2}{2}\left(\dfrac{1}{J_3} - \dfrac{1}{J_1}\right)$
:::

**Rešitev:**

1. The weight and the bearing force are parallel to the axis or have a line of action passing through it, so they have no torque about the vertical axis. Angular momentum is conserved.
2. $\nu_2 = \nu_1 J_1/J_2 = 0.50\,\mathrm{s^{-1}} \cdot 6.0/2.0 = 1.5\,\mathrm{s^{-1}}$.
3. For the energy we need the angular velocities in $\mathrm{s^{-1}}$, not in revolutions per second: $\omega_1 = 2\pi \cdot 0.50\,\mathrm{s^{-1}} = \pi\,\mathrm{s^{-1}} \approx 3.14\,\mathrm{s^{-1}}$, $\omega_2 = 3\pi\,\mathrm{s^{-1}} \approx 9.42\,\mathrm{s^{-1}}$.
4. $W_{k1} = \tfrac{1}{2} \cdot 6.0 \cdot 3.14^2\,\mathrm{J} \approx 29.6\,\mathrm{J}$, $W_{k2} = \tfrac{1}{2} \cdot 2.0 \cdot 9.425^2\,\mathrm{J} \approx 88.8\,\mathrm{J}$.
5. The kinetic energy has increased by approximately $59.2\,\mathrm{J}$. Since $W_k = \Gamma^2/(2J)$ and $\Gamma$ is conserved, the energy increases by a factor of $J_1/J_2 = 3$.
6. The reverse question: from $J_1\nu_1 = J_3\nu_3$ we get $J_3 = 6.0 \cdot 0.50/2.0\,\mathrm{kg\,m^2} = 1.5\,\mathrm{kg\,m^2}$.
7. The work of the muscles is the change in kinetic energy: $\Gamma = J_1\omega_1 = 6.0 \cdot \pi\,\mathrm{kg\,m^2/s} \approx 18.85\,\mathrm{kg\,m^2/s}$, $W_{k3} = \Gamma^2/(2J_3) = 18.85^2/3.0\,\mathrm{J} \approx 118.4\,\mathrm{J}$, so $A = 118.4\,\mathrm{J} - 29.6\,\mathrm{J} \approx 88.8\,\mathrm{J}$. The work grows as $1/J_3$, so each further reduction of $J$ costs more.
8. Answer: the chair rotates at $1.5$ revolutions per second and the kinetic energy increases from $29.6\,\mathrm{J}$ to $88.8\,\mathrm{J}$; the difference, approximately $59\,\mathrm{J}$, is done as work by the student's muscles as they pull the weights towards the axis. For $2.0$ revolutions per second the student would have to reduce $J$ to $1.5\,\mathrm{kg\,m^2}$ and do approximately $88.8\,\mathrm{J}$ of work.

### Example 4: your turn

To film a product in $360^\circ$ you place a phone in the centre of a turntable. The turntable is a solid homogeneous disc of mass $0.80\,\mathrm{kg}$ and radius $0.15\,\mathrm{m}$, and the phone has a moment of inertia of $2.0 \cdot 10^{-4}\,\mathrm{kg\,m^2}$ about the axis. The motor should uniformly spin up the turntable from rest to $0.25$ revolutions per second in $2.0\,\mathrm{s}$. What torque must the motor supply? Neglect friction.

**Podatki:** $m_p = 0.80\,\mathrm{kg}$, $R = 0.15\,\mathrm{m}$, $J_t = 2.0 \cdot 10^{-4}\,\mathrm{kg\,m^2}$, $\omega_0 = 0$, $t = 2.0\,\mathrm{s}$, $\nu = 0.25\,\mathrm{s^{-1}}$
**Iščemo:** the torque of the motor $M$

:::formula
$J_p = \tfrac{1}{2}m_pR^2$, $J = J_p + J_t$, $\omega = 2\pi\nu$, $\alpha = \omega/t$, $M = J\alpha$
:::

**Rešitev:**

1. The turntable is a solid disc: $J_p = 0.5 \cdot 0.80 \cdot 0.15^2\,\mathrm{kg\,m^2} = 0.0090\,\mathrm{kg\,m^2}$.
2. Moments of inertia about the same axis add: $J = 0.0090\,\mathrm{kg\,m^2} + 0.00020\,\mathrm{kg\,m^2} = 0.0092\,\mathrm{kg\,m^2}$.
3. The law of rotation requires the angular velocity in $\mathrm{s^{-1}}$: $\omega = 2\pi \cdot 0.25\,\mathrm{s^{-1}} \approx 1.57\,\mathrm{s^{-1}}$.
4. Now you: calculate the angular acceleration of the turntable and the torque of the motor.

:::premisli
What are the angular acceleration and the torque?
---
$\alpha = \omega/t = 1.57\,\mathrm{s^{-1}}/2.0\,\mathrm{s} \approx 0.785\,\mathrm{s^{-2}}$, $M = J\alpha = 0.0092\,\mathrm{kg\,m^2} \cdot 0.785\,\mathrm{s^{-2}} \approx 7.2 \cdot 10^{-3}\,\mathrm{N\,m}$. The phone contributes only about $2\,\%$ of the moment of inertia, because it is close to the axis.
:::

## Pogoste napake

- **Torque as $rF$ without the angle.** What matters is the perpendicular distance to the line of action of the force. A force along the handle of the spanner has no torque.
- **Moment of inertia as a property of the body.** $J$ depends on the choice of axis. A rod has four times the $J$ about its end as about its centre.
- **Forgotten moment of inertia of the disc.** For a weight on a string wound around a disc, the acceleration is not $g$ and the tension in the string is not $mg$; part of the energy goes into rotating the disc.
- **Rolling without rotational energy.** In rolling $W_k = \tfrac{1}{2}mv^2 + \tfrac{1}{2}J\omega^2$, so a cylinder descends a slope more slowly than a block sliding without friction.
- **Conservation of kinetic energy instead of angular momentum.** When $J$ changes because of internal forces, $\Gamma = J\omega$ is conserved, while the kinetic energy changes.
- **Revolutions and radians.** In $W_k = \tfrac{1}{2}J\omega^2$ and $v = \omega R$ insert $\omega$ in $\mathrm{s^{-1}}$ (rad/s), not the frequency in revolutions per second.

## Povzetek

- Torque $\vec{M} = \vec{r}\times\vec{F}$, $M = r_\perp F$; unit $\mathrm{N\,m}$.
- Moment of inertia $J = \sum m_ir_i^2 = \int r^2\,\mathrm{d}m$; ring $mR^2$, cylinder $\tfrac{1}{2}mR^2$, sphere $\tfrac{2}{5}mR^2$, rod $\tfrac{1}{12}ml^2$; parallel axis theorem $J = J_{ms} + md^2$.
- Law of rotation: $\sum M = J\alpha$, in general $\sum\vec{M} = \mathrm{d}\vec{\Gamma}/\mathrm{d}t$.
- Rotational energy $\tfrac{1}{2}J\omega^2$, work $M\varphi$, power $M\omega$; rolling: $\tfrac{1}{2}mv^2 + \tfrac{1}{2}J\omega^2$.
- Angular momentum $\Gamma = J\omega$ is conserved when there are no external torques: $J_1\omega_1 = J_2\omega_2$.
- Equilibrium: $\sum\vec{F} = 0$ and $\sum\vec{M} = 0$.

## Za izpit

You must be able to state:

- the definitions of torque $\vec{M} = \vec{r}\times\vec{F}$, moment of inertia $J = \int r^2\,\mathrm{d}m$ and angular momentum $\vec{\Gamma} = \vec{r}\times m\vec{v}$ with their units;
- the derivation of $\sum M = J\alpha$ for a rigid body about a stationary axis, and why internal torques cancel out;
- the parallel axis theorem with its conditions and proof;
- the law $\sum\vec{M} = \mathrm{d}\vec{\Gamma}/\mathrm{d}t$ with its proof, and the law of conservation of angular momentum with its condition;
- the derivation of $A = \int M\,\mathrm{d}\varphi$, $P = M\omega$ and the kinetic energy of rolling.

### Problem 1

A block of mass $m_1 = 2.0\,\mathrm{kg}$ lies on a horizontal table (coefficient of friction $k_\mathrm{fr} = 0.20$). A light string running over a pulley at the edge of the table connects it to a weight $m_2 = 1.5\,\mathrm{kg}$ that hangs vertically. The pulley is a solid homogeneous cylinder of mass $1.0\,\mathrm{kg}$ and radius $0.10\,\mathrm{m}$, the bearing is frictionless and the string does not slip on the pulley. We release the system from rest. Calculate the acceleration, the tensions in both parts of the string and the speed of the weight after it has descended $0.80\,\mathrm{m}$; check the result using energy. $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. Pulley: $J = \tfrac12 \cdot 1.0 \cdot 0.10^2\,\mathrm{kg\,m^2} = 0.0050\,\mathrm{kg\,m^2}$, so $J/R^2 = 0.50\,\mathrm{kg}$.
2. Equations: weight $m_2g - F_2 = m_2a$; block $F_1 - k_\mathrm{fr}m_1g = m_1a$; pulley $(F_2 - F_1)R = J\alpha$; constraint $a = \alpha R$, so $F_2 - F_1 = (J/R^2)\,a$. The two tensions in the string are different, because the difference in torques must accelerate the pulley.
3. We add all three equations: $m_2g - k_\mathrm{fr}m_1g = (m_1 + m_2 + J/R^2)\,a$.
4. $a = \dfrac{1.5 \cdot 9.81 - 0.20 \cdot 2.0 \cdot 9.81}{2.0 + 1.5 + 0.50}\,\mathrm{m/s^2} = \dfrac{10.791}{4.0}\,\mathrm{m/s^2} \approx 2.70\,\mathrm{m/s^2}$.
5. $F_2 = m_2(g - a) = 1.5 \cdot (9.81 - 2.698)\,\mathrm{N} \approx 10.67\,\mathrm{N}$; $F_1 = m_1a + k_\mathrm{fr}m_1g = 2.0 \cdot 2.698\,\mathrm{N} + 3.924\,\mathrm{N} \approx 9.32\,\mathrm{N}$. Check: $F_2 - F_1 \approx 1.35\,\mathrm{N} = 0.50\,\mathrm{kg} \cdot 2.698\,\mathrm{m/s^2}$. ✓
6. Speed: $v = \sqrt{2ah} = \sqrt{2 \cdot 2.698 \cdot 0.80}\,\mathrm{m/s} \approx 2.08\,\mathrm{m/s}$.
7. Energy: $m_2gh - k_\mathrm{fr}m_1gh = 10.791 \cdot 0.80\,\mathrm{J} \approx 8.63\,\mathrm{J}$ and $\tfrac12(m_1 + m_2 + J/R^2)v^2 = \tfrac12 \cdot 4.0 \cdot 4.316\,\mathrm{J} \approx 8.63\,\mathrm{J}$. ✓
8. Answer: $a \approx 2.70\,\mathrm{m/s^2}$, the tension in the vertical part of the string is $10.7\,\mathrm{N}$ and in the horizontal part $9.32\,\mathrm{N}$, and the speed of the weight after $0.80\,\mathrm{m}$ is $2.08\,\mathrm{m/s}$.

### Problem 2

State the parallel axis theorem precisely and prove it. Using an integral, calculate the moment of inertia of a thin rod about an axis through its centre perpendicular to the rod, and, using the parallel axis theorem, also about an axis through its end. Justify whether the rod has a smaller moment of inertia about any parallel axis than about the axis through its centre.

**Rešitev:**

1. Theorem: let a body of mass $m$ have moment of inertia $J_{ms}$ about an axis through its centre of mass; for a parallel axis at a distance $d$, $J = J_{ms} + md^2$.
2. Proof: in a plane perpendicular to the axes $\vec{r}_i = \vec{d} + \vec{r}_i\,'$, so $r_i^2 = d^2 + 2\vec{d}\cdot\vec{r}_i\,' + r_i'^2$.
3. We multiply by $m_i$ and add: $J = md^2 + 2\vec{d}\cdot\sum m_i\vec{r}_i\,' + J_{ms}$; the middle term is zero, because the centre of mass is the origin for $\vec{r}_i\,'$.
4. Rod about its centre: $J_{ms} = \int_{-l/2}^{l/2} x^2\frac{m}{l}\,\mathrm{d}x = \frac{m}{l}\cdot\frac{2}{3}\left(\frac{l}{2}\right)^3 = \tfrac{1}{12}ml^2$.
5. About its end: $d = l/2$, $J = \tfrac{1}{12}ml^2 + \tfrac14 ml^2 = \tfrac13 ml^2$.
6. Since $md^2 \geq 0$ and it equals zero only for $d = 0$, $J_{ms}$ is the smallest among all parallel axes; there is no smaller one.

### Problem 3

Derive the speed that a body of mass $m$, radius $R$ and moment of inertia $J_{ms}$ has at the bottom of a slope of height $h$ if it rolls down from rest without slipping. Justify whether the order of arrival of a solid sphere, a solid cylinder and a ring depends on their mass and radius, and calculate the speeds for $h = 0.50\,\mathrm{m}$.

**Rešitev:**

1. In rolling without slipping the point of contact is at rest, so static friction does no work and mechanical energy is conserved: $mgh = \tfrac12 mv^2 + \tfrac12 J_{ms}\omega^2$.
2. With $\omega = v/R$: $mgh = \tfrac12 mv^2\left(1 + \dfrac{J_{ms}}{mR^2}\right)$, so $v = \sqrt{\dfrac{2gh}{1 + J_{ms}/(mR^2)}}$.
3. The ratio $J_{ms}/(mR^2)$ depends only on the shape: sphere $2/5$, cylinder $1/2$, ring $1$. Mass and radius cancel, so the order does not depend on them.
4. For $h = 0.50\,\mathrm{m}$ ($2gh = 9.81\,\mathrm{m^2/s^2}$): sphere $v = \sqrt{9.81/1.4}\,\mathrm{m/s} \approx 2.65\,\mathrm{m/s}$, cylinder $\sqrt{9.81/1.5}\,\mathrm{m/s} \approx 2.56\,\mathrm{m/s}$, ring $\sqrt{9.81/2}\,\mathrm{m/s} \approx 2.21\,\mathrm{m/s}$.
5. Answer: the sphere is the fastest, then the cylinder, then the ring, regardless of mass and radius.

## Drugače: Na sliki

We look at a door from above. The hinges are the axis, and the force acts on the handle:

:::risba skica
opis: A door from above as a thick horizontal line. The axis (hinges) is at the left end, the handle at the right. The distance from the axis to the handle is labelled r. A force F acts on the handle perpendicular to the door; the right angle between the door and the force is marked. With a perpendicular force the torque is greatest.
območje: -1,5; -3,6 .. 11; 2
črta: 0; 0 -> 8; 0 | debelo
točka: 0; 0 | axis (hinges) | pod
točka: 8; 0 | handle | desno
puščica: 4; 1 -> 8; 1
puščica: 4; 1 -> 0; 1
napis: 4; 1,5 | r | sredina
puščica: 8; -2,8 -> 8; -0,15 | F | desno | oranžna
pravikot: 8; 0 | 0; 0 | 8; -2,8
napis: 7; -3,2 | perpendicular: greatest torque | sredina
:::

If we tilt the force towards the hinges, the lever arm (the perpendicular distance from the axis to the line of action of the force) becomes shorter and the door is harder to open. If we push next to the hinges, the lever arm is almost zero and the door does not move.

Picture the moment of inertia using two equally heavy wheels: in the first the mass is in a ring far from the axis, in the second it is concentrated in the hub. The first is harder to spin up and harder to stop, because each part of the mass contributes in proportion to $r^2$.

Table of analogies: $x \leftrightarrow \varphi$, $v \leftrightarrow \omega$, $a \leftrightarrow \alpha$, $m \leftrightarrow J$, $F \leftrightarrow M$, $G = mv \leftrightarrow \Gamma = J\omega$, $\tfrac{1}{2}mv^2 \leftrightarrow \tfrac{1}{2}J\omega^2$.

## Drugače: Uporaba v stroki

**The laboratory centrifuge.** At $12\,000$ revolutions per minute $\omega \approx 1257\,\mathrm{s^{-1}}$; at a radius of $8.0\,\mathrm{cm}$ the centripetal acceleration is $\omega^2r \approx 1.26 \cdot 10^5\,\mathrm{m/s^2}$, about $12\,900\,g$ (relative centrifugal force). A rotor with $J = 0.020\,\mathrm{kg\,m^2}$ then has $\tfrac12 J\omega^2 \approx 16\,\mathrm{kJ}$ of energy, which is why the lid is locked during rotation. The test tubes must be balanced: in an unbalanced rotor the centre of mass is not on the axis, so the bearings experience a large force that rotates together with the rotor.

**Flywheels.** A flywheel stores energy $\tfrac12 J\omega^2$: in piston engines it smooths out the jerky torque, and in uninterruptible power supplies it replaces the grid for a few seconds. Since each part of the mass contributes to $J$ in proportion to the square of its distance from the axis, the mass is concentrated at the rim.

**Rotational spectra of molecules.** A diatomic molecule, for example $\mathrm{CO}$, rotates about an axis perpendicular to the bond with moment of inertia $J = \mu_r r_0^2$ (reduced mass $\mu_r$, bond length $r_0$). From the spacing of the lines in the microwave spectrum we determine $J$ and hence the bond length; rotational energy also contributes to the heat capacity of diatomic gases.

## Drugače: Korak za korakom s številkami

What is the moment of inertia of a rod of mass $1.2\,\mathrm{kg}$ and length $1.0\,\mathrm{m}$ about an axis through its end?

1. **About the centre:** $J_{ms} = \tfrac{1}{12}ml^2 = \tfrac{1}{12} \cdot 1.2 \cdot 1.0^2\,\mathrm{kg\,m^2} = 0.10\,\mathrm{kg\,m^2}$.
2. **Distance between the axes:** $d = l/2 = 0.50\,\mathrm{m}$.
3. **Parallel axis theorem:** $J = J_{ms} + md^2 = 0.10 + 1.2 \cdot 0.25 = 0.10 + 0.30 = 0.40\,\mathrm{kg\,m^2}$.
4. **Check using the formula:** $\tfrac{1}{3}ml^2 = 0.40\,\mathrm{kg\,m^2}$. ✓
5. **Meaning:** the same rod is four times harder to accelerate about its end than about its centre, because its mass is on average further from the axis.

## Drugače: Bolj natančno

**Moment of inertia of a cylinder using an integral.** For a solid cylinder we divide the body into thin cylindrical shells of radius $r$ and mass $\mathrm{d}m = \frac{m}{\pi R^2}2\pi r\,\mathrm{d}r$; the integral $\int_0^R r^2\,\mathrm{d}m$ gives $\tfrac{1}{2}mR^2$.

**The moment of inertia tensor.** In general $\vec{\Gamma}$ is not parallel to $\vec{\omega}$: $\vec{\Gamma} = \underline{J}\,\vec{\omega}$, where $\underline{J}$ is a symmetric $3\times 3$ matrix. In the coordinate system of the principal axes the matrix is diagonal. If the body rotates about a principal axis, $\vec{\Gamma} \parallel \vec{\omega}$; otherwise the bearings experience a torque, which shows up as the wobbling of unbalanced wheels.

## Preveri se

? We apply a force of $20\,\mathrm{N}$ perpendicular to a door at the handle, $0.50\,\mathrm{m}$ from the hinges. What is the torque?
- $40\,\mathrm{N\,m}$
~ You divided the force by the lever arm: $20/0.50 = 40$. Torque is the product of the lever arm and the force.
+ $10\,\mathrm{N\,m}$
- $5.0\,\mathrm{N\,m}$
~ You also multiplied by $\tfrac{1}{2}$, as in kinetic energy. For a perpendicular force the torque is simply $rF$.
> $M = rF = 0.50\,\mathrm{m} \cdot 20\,\mathrm{N} = 10\,\mathrm{N\,m}$. You get $40\,\mathrm{N\,m}$ if you divide the force by the lever arm instead of multiplying.

? What is the moment of inertia of a thin rod of mass $m$ and length $l$ about an axis through its end perpendicular to the rod?
- $\tfrac{1}{12}ml^2$
~ That holds for an axis through the centre. About the end, the mass is on average further from the axis, so $J$ is larger (parallel axis theorem).
- $ml^2$
~ That would be so if all the mass were at the other end, at a distance $l$. The rod has its mass distributed from $0$ to $l$.
+ $\tfrac{1}{3}ml^2$
> By the parallel axis theorem $J = \tfrac{1}{12}ml^2 + m(l/2)^2 = \tfrac{1}{3}ml^2$. $\tfrac{1}{12}ml^2$ holds for an axis through the centre.

? We release a solid cylinder, a solid sphere and a thin ring down a slope at the same time. If they roll without slipping, which body reaches the bottom first?
+ The sphere.
- The ring.
~ The ring has all its mass far from the axis ($J = mR^2$), so the largest share of its energy goes into rotation and it is the slowest.
- All at the same time.
~ That holds for bodies sliding without friction. In rolling, part of the energy is in rotation, and this share depends on the shape of the body.
> In rolling $v^2 = 2gh/(1 + J/(mR^2))$. The sphere has the smallest ratio $J/(mR^2) = 2/5$, so it is the fastest; the ring with a ratio of $1$ is the slowest.

? During a pirouette a figure skater pulls in her arms. What happens to her angular momentum and kinetic energy?
- The angular momentum increases, the kinetic energy stays the same.
~ Internal forces do not change angular momentum; it is conserved when there are no external torques. It is the kinetic energy that changes.
+ The angular momentum stays the same, the kinetic energy increases.
- Both stay the same.
~ Angular momentum is conserved, but kinetic energy is not: the skater does work with her muscles as she pulls in her arms.
> There are no external torques, so $\Gamma = J\omega$ is conserved. Since $W_k = \Gamma^2/(2J)$ and $J$ decreases, the kinetic energy increases; the difference is provided by the muscles.

? The rotor of a laptop fan has a moment of inertia of $2.0 \cdot 10^{-6}\,\mathrm{kg\,m^2}$. A motor spins it up uniformly from rest to an angular velocity of $400\,\mathrm{s^{-1}}$ in $0.50\,\mathrm{s}$. What is the torque of the motor?
- $4.0 \cdot 10^{-4}\,\mathrm{N\,m}$
~ You multiplied the angular velocity by the time instead of dividing: $\alpha = \omega/t$.
- $8.0 \cdot 10^{-4}\,\mathrm{N\,m}$
~ This is the angular momentum $J\omega$ (in $\mathrm{kg\,m^2/s}$), not the torque. Torque is the change in angular momentum per unit time.
+ $1.6 \cdot 10^{-3}\,\mathrm{N\,m}$
> $\alpha = \omega/t = 400\,\mathrm{s^{-1}}/0.50\,\mathrm{s} = 800\,\mathrm{s^{-2}}$, so $M = J\alpha = 2.0 \cdot 10^{-6}\,\mathrm{kg\,m^2} \cdot 800\,\mathrm{s^{-2}} = 1.6 \cdot 10^{-3}\,\mathrm{N\,m}$.

:::simboli
\vec{M} | torque vector | \vec{M} = \vec{r} \times \vec{F} | N\,m
M | torque | M = rF\sin\varphi = r_\perp F | N\,m
\vec{r} | position vector of the point of application of the force | | m | measured from the axis
r | distance of the point of application of the force from the axis | | m
r_\perp | lever arm | r_\perp = r\sin\varphi | m
\vec{F} | force vector | | N
F | force | | N
\varphi | angle between the position vector and the force | | rad | also the angle of rotation
J | moment of inertia | J = \sum_i m_ir_i^2 | kg\,m^2 | depends on the distribution of mass and on the axis
J_{ms} | moment of inertia about an axis through the centre of mass | | kg\,m^2
d | distance between the axis through the centre of mass and the parallel axis | | m | parallel axis theorem
A | work of the torque (of the muscles) | A = \int M\,\mathrm{d}\varphi | J
J_1, J_2 | moments of inertia before and after the change | | kg\,m^2
J_p | moment of inertia of the turntable | J_p = \tfrac{1}{2}m_pR^2 | kg\,m^2
J_t | moment of inertia of the phone | | kg\,m^2
i | number of a particle of the body | | –
m_i | mass of the i-th particle | | kg
r_i | distance of the i-th particle from the axis | | m
m | mass of the body (weight) | | kg
m_p | mass of the turntable | | kg
M_k | mass of the disc | | kg
\alpha | angular acceleration | \alpha = \frac{\mathrm{d}\omega}{\mathrm{d}t} | s^{-2}
\omega | angular velocity | \omega = \frac{\mathrm{d}\varphi}{\mathrm{d}t} | s^{-1} | uniform rotation: ω = 2πν
\omega_1, \omega_2 | angular velocity before and after the change | | s^{-1} | without external torques J₁ω₁ = J₂ω₂
\nu | frequency of rotation (revolutions per second) | | s^{-1}
W_k | kinetic energy | W_k = \tfrac{1}{2}mv_{ms}^2 + \tfrac{1}{2}J_{ms}\omega^2 | J
v_{ms} | velocity of the centre of mass | | m/s | rolling without slipping: v_ms = ωR
v | speed | | m/s
R | radius of the disc or cylinder | | m
\vec{\Gamma} | angular momentum vector | \vec{\Gamma} = \vec{r} \times m\vec{v} | kg\,m^2/s
\Gamma | angular momentum | \Gamma = J\omega | kg\,m^2/s | conserved when there are no external torques
t | time | | s
F_v | tension in the string | | N
a | acceleration of the weight | | m/s^2 | the string does not slip: a = αR
g | acceleration due to gravity | | m/s^2 | 9{,}81 m/s²
h | height through which the weight falls | | m
:::
