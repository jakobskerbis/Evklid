---
izvirnik: d07780d89f9d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

We thread a bead onto an almost smooth wire hoop of radius $10\,\mathrm{cm}$. The hoop stands upright and a motor rotates it about its vertical diameter. We slowly increase the rotation rate, waiting each time for the weak damping to bring the bead to rest relative to the hoop. Would you expect the bead to start rising as soon as the hoop begins to rotate? The calculation shows otherwise:

| revolutions per minute | angle from the bottom |
|---|---|
| $90$ | $0^\circ$ |
| $100$ | $27^\circ$ |
| $120$ | $52^\circ$ |

Up to slightly less than $95$ revolutions per minute the bead stays at the bottom, and only then does it start to rise. Stranger still: a heavy bead and a light bead come to rest at the same place. (Where these angles come from is shown in the explanation.)

With Newton's law we would have to keep track of the unknown force of the wire in three dimensions. Joseph-Louis Lagrange showed that we do not need to know this force to find the motion. Two energies are enough.

## Razlaga

### How many numbers the picture needs

:::risba skica
opis: A vertical hoop with radius R and centre C. A vertical axis runs through the centre, and the hoop rotates about it with angular velocity ω. The bead B is on the hoop at the lower right; the line segment from the centre to it is inclined at an angle θ from the downward direction.
območje: -1,7; -1,5 .. 1,7; 1,6
enota: 90
krog: 0; 0 | 1 | modra debelo
črta: 0; -1,35 -> 0; 1,4 | siva črtkano
črta: 0; 0 -> 0,783; -0,622 | oranžna
točka: 0; 0 | C | levo
točka: 0,783; -0,622 | B | desno
napis: 0,5; -0,2 | R | sredina
napis: 0,2; -0,42 | θ | sredina
napis: 0,25; 1,35 | ω | sredina
podnapis: A single angle gives the position of the bead on the rotating hoop
:::

The position of a free bead is described by three numbers. The wire takes away two: the distance from the centre is $R$, and at time $t$ the plane of the hoop is turned through $\omega t$. **One** number remains, the angle $\theta$.

**Definition.** A constraint is **holonomic** if the restriction can be written as an equation between coordinates and time, $f(\mathbf r_1, \dots, \mathbf r_N, t) = 0$. With $k$ independent equations of this kind, a system of $N$ point bodies has

$$n = 3N - k$$

**degrees of freedom**. **Generalised coordinates** $q_1, \dots, q_n$ are independent numbers that at every time determine the positions of all the bodies, $\mathbf r_i = \mathbf r_i(q_1, \dots, q_n, t)$. The derivatives $\dot q_j$ are **generalised velocities**.

A disc that rolls on a plane without slipping and turns has a constraint between *velocities* that cannot be integrated. Such a constraint is **non-holonomic**; the procedure below does not apply to it without an extension.

### A displacement for which the wire is silent

A **virtual displacement** is an imagined displacement that is consistent with the constraints, at a fixed time:

$$\delta\mathbf r_i = \sum_{j}\frac{\partial\mathbf r_i}{\partial q_j}\,\delta q_j$$

**Definition.** Constraints are **ideal** if the total virtual work of the constraint forces is zero. Examples are a smooth surface, a light inextensible string, a rigid joint, and rolling without slipping on a rigid surface.

:::premisli
A bead moves on a smooth hoop that a motor rotates about its vertical diameter. As the bead moves away from the axis, the wire really does increase its energy. Why may we nevertheless leave out the force of the wire in the virtual work?
---
We make a virtual displacement with time frozen, that is, with the hoop at rest. It points along the wire and is perpendicular to its force. The real displacement also includes a displacement together with the hoop; on this part of the path the wire does work, and the motor supplies the energy for it.
:::

### From Newton to Lagrange

**Derivation.** We take the dot product of Newton's laws $m_i\ddot{\mathbf r}_i = \mathbf F_i + \mathbf F_i^{\mathrm{con}}$ with $\delta\mathbf r_i$ and add them up. The forces of ideal constraints drop out (**d'Alembert's principle**):

$$\sum_i\left(\mathbf F_i - m_i\ddot{\mathbf r}_i\right)\cdot\delta\mathbf r_i = 0$$

The forces give $\sum_j Q_j\,\delta q_j$ with the **generalised force** $Q_j = \sum_i\mathbf F_i\cdot\frac{\partial\mathbf r_i}{\partial q_j}$. For the second term we need the relations

$$\frac{\partial\dot{\mathbf r}_i}{\partial\dot q_j} = \frac{\partial\mathbf r_i}{\partial q_j}$$

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial\mathbf r_i}{\partial q_j} = \frac{\partial\dot{\mathbf r}_i}{\partial q_j}$$

We read the first from $\dot{\mathbf r}_i = \sum_j\frac{\partial\mathbf r_i}{\partial q_j}\dot q_j + \frac{\partial\mathbf r_i}{\partial t}$; the second follows from the equality of mixed derivatives. Therefore

$$\ddot{\mathbf r}_i\cdot\frac{\partial\mathbf r_i}{\partial q_j} = \frac{\mathrm d}{\mathrm dt}\left(\dot{\mathbf r}_i\cdot\frac{\partial\dot{\mathbf r}_i}{\partial\dot q_j}\right) - \dot{\mathbf r}_i\cdot\frac{\partial\dot{\mathbf r}_i}{\partial q_j}$$

We multiply by $m_i$, add up and recognise the derivatives of the kinetic energy $T$:

$$\sum_j\left(\frac{\mathrm d}{\mathrm dt}\frac{\partial T}{\partial\dot q_j} - \frac{\partial T}{\partial q_j} - Q_j\right)\delta q_j = 0$$

The displacements $\delta q_j$ are independent, so each bracket is zero. If $Q_j = -\partial V/\partial q_j$ and $V(q, t)$ does not depend on the velocities, we obtain:

**Theorem (Lagrange's equations).** Let the constraints be holonomic and ideal, let the coordinates be independent, and let the other forces have potential energy $V(q, t)$. With the **Lagrangian** $L = T - V$, for every $j$

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q_j} - \frac{\partial L}{\partial q_j} = 0$$

The velocities in $T$ must be measured in an **inertial** frame. Forces without a potential stay on the right-hand side as $Q_j$.

### The hoop, now with two energies

The velocities $R\dot\theta$ and $\omega R\sin\theta$ are perpendicular:

$$L = \tfrac{1}{2}mR^2\dot\theta^2 + \tfrac{1}{2}mR^2\omega^2\sin^2\theta + mgR\cos\theta$$

$$\ddot\theta = \sin\theta\left(\omega^2\cos\theta - \frac{g}{R}\right)$$

The second line is Lagrange's equation for $\theta$ divided by $mR^2$. The bead is at rest at the bottom, at the top and, if $\omega^2R > g$, at $\cos\theta_0 = \frac{g}{\omega^2R}$. The right-hand side multiplied by $mR^2$ is equal to $-\frac{\mathrm dV_{\mathrm{eff}}}{\mathrm d\theta}$. So the bead moves as if the hoop were at rest and the bead had the **effective potential energy**

$$V_{\mathrm{eff}} = -mgR\cos\theta - \tfrac{1}{2}mR^2\omega^2\sin^2\theta$$

:::risba graf
opis: Effective potential energy of the bead, divided by mgR, as a function of the angle θ at the ratio ω²R/g = {p}. For ratios up to 1 the curve has one valley at the bottom of the hoop. For a larger ratio there is a hump at the bottom and one valley on each side; at 1.6 the valleys are at about 51 degrees.
x: -120 .. 120 | 30 | θ [°]
y: -1,8 .. 0,6 | 0,3 | V/(mgR)
drsnik: p | 0 .. 3 | 0,1 | 1,6 | ratio ω²R/g
f: -cos(0,01745329*x) - 0,5*p*sin(0,01745329*x)^2 | modra debelo
podnapis: Effective potential energy at ω²R/g = {p}
:::

A valley of the curve is a stable position: after a small displacement the bead stays near it, and with damping it returns to it. A hump is unstable. The transition between one and two valleys is at $\omega_k = \sqrt{g/R}$. For $R = 0.10\,\mathrm{m}$ this is $9.90\,\mathrm{s^{-1}}$, or $94.6$ revolutions per minute. At $120$ revolutions per minute $\cos\theta_0 = 0.621$ and $\theta_0 = 51.6^\circ$.

Below we connect the curve with the bead on the hoop. First predict where the bead comes to rest at $140$ revolutions per minute, and set the hoop rotating. Then slowly reduce the rotation rate and observe what happens to the valleys and to the bead when you go below $95$.

:::skica kroglica-na-obrocu/dolini
opis: Interactive diagram. On the left is a vertical hoop of radius 10 cm with a bead, on the right its effective potential energy. You choose the rotation rate, initially 140 per minute, predict the angle and set the hoop rotating. Up to 94.6 revolutions per minute the curve has one valley at the bottom of the hoop, above this limit it has two; at 100 revolutions per minute they are at 27 degrees to the left and right, at 120 at 52, at 140 at 63. The bead comes to rest in one of them.
:::

### What is conserved

**Definition.** $p_j = \frac{\partial L}{\partial\dot q_j}$ is the **generalised momentum**. A coordinate is **cyclic** if $L$ does not depend on it.

**Theorem.** If there is no additional force $Q_j$ on the right-hand side of Lagrange's equation, the momentum of a cyclic coordinate is conserved. **Proof.** $\dot p_j = \frac{\partial L}{\partial q_j} = 0$. $\blacksquare$

**Theorem.** If $L$ does not depend explicitly on time and there are no additional forces $Q_j$, the **energy function** is conserved

$$h = \sum_j\dot q_j\frac{\partial L}{\partial\dot q_j} - L$$

**Proof.** By the chain rule

$$\frac{\mathrm dL}{\mathrm dt} = \sum_j\left(\frac{\partial L}{\partial q_j}\dot q_j + p_j\ddot q_j\right) + \frac{\partial L}{\partial t}$$

Because of Lagrange's equations $\frac{\partial L}{\partial q_j} = \dot p_j$, so the bracket equals $\frac{\mathrm d}{\mathrm dt}(p_j\dot q_j)$. We move it to the other side and are left with $\frac{\mathrm dh}{\mathrm dt} = -\frac{\partial L}{\partial t}$. $\blacksquare$

If the relations $\mathbf r_i(q)$ do not contain time and $V$ does not depend on the velocities, then $h = T + V$. This is because $T$ is then quadratic in the velocities, so $\sum_j\dot q_j\frac{\partial T}{\partial\dot q_j} = 2T$ and $h = 2T - (T - V)$. For the hoop with a motor the relation contains time and $h$ is not equal to the energy: $T + V = h + mR^2\omega^2\sin^2\theta$. As the bead moves away from the axis, the energy $T + V$ increases; the motor supplies the increase.

:::premisli
A pendulum has a Lagrangian $L$ that depends on $\theta$ and $\dot\theta$. A classmate multiplies it by $2$ and also adds $5\dot\theta$ to it. Will the resulting motion be wrong?
---
No. The factor $2$ cancels, the derivative of the added term with respect to $\dot\theta$ is the constant $5$, and its time derivative is zero. In general, we may add to $L$ the time derivative of any function of the coordinates and time.
:::

### When we do need the constraint force after all

We keep the redundant coordinates and leave the constraints $f_a(q, t) = 0$ written separately. The displacements $\delta q_j$ are now no longer independent; they satisfy the relations $\sum_j\frac{\partial f_a}{\partial q_j}\,\delta q_j = 0$. We multiply each one by an arbitrary number $\lambda_a$ (a **Lagrange multiplier**) and subtract it from d'Alembert's sum.

Each constraint makes one displacement dependent on the others. We choose the multipliers so that the coefficients of these dependent displacements are zero. The remaining displacements are independent, so their coefficients are zero too. So for every $j$

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q_j} - \frac{\partial L}{\partial q_j} = \sum_a\lambda_a\frac{\partial f_a}{\partial q_j}$$

The right-hand side is the generalised constraint force. The unknowns are the coordinates and the multipliers; the equations are Lagrange's equations and the constraint equations.

An example is a pendulum on a string with the constraint $r - l = 0$. In $L = \frac{1}{2}m(\dot r^2 + r^2\dot\theta^2) + mgr\cos\theta$ we leave $r$ variable and write down the equation for it: $m\ddot r - mr\dot\theta^2 - mg\cos\theta = \lambda$. Only now do we insert $r = l$ and obtain $\lambda = -m(l\dot\theta^2 + g\cos\theta)$, the force in the string; the negative sign tells us that it points towards the point of suspension.

### Procedure

(1) Count the degrees of freedom and choose the coordinates. (2) Write down the positions relative to an inertial frame and differentiate them. (3) Put together $T$, $V$ and $L$. (4) Find the cyclic coordinates and check whether $L$ contains time. (5) Only then write down the remaining Lagrange's equations. (6) Test the result in a known limiting case.

## Rešeni primeri

### Example 1 (easier): how much a pulley weighs

In a laboratory the gravitational acceleration is measured with an Atwood machine. A light string that does not slip runs over a pulley of radius $r = 4.0\,\mathrm{cm}$ and moment of inertia $J = 4.0 \cdot 10^{-5}\,\mathrm{kg\,m^2}$. Weights $m_1 = 0.210\,\mathrm{kg}$ and $m_2 = 0.200\,\mathrm{kg}$ hang on it. A sensor measures an acceleration of $a = 0.226\,\mathrm{m/s^2}$. Neglect friction in the bearing. What $g$ follows from the measurement, and what value would we get if we forgot about the pulley?

**Podatki:** $m_1 = 0.210\,\mathrm{kg}$, $m_2 = 0.200\,\mathrm{kg}$, $r = 0.040\,\mathrm{m}$, $J = 4.0 \cdot 10^{-5}\,\mathrm{kg\,m^2}$, $a = 0.226\,\mathrm{m/s^2}$
**Iščemo:** $g$ with the pulley and without it

:::formula
$L = \frac{1}{2}\left(m_1 + m_2 + \dfrac{J}{r^2}\right)\dot x^2 + (m_1 - m_2)gx$
:::

**Rešitev:**

1. The string is inextensible and does not slip, so one coordinate is enough: let $x$ be the distance moved downwards by the weight $m_1$. The other weight rises by $x$, and the pulley rotates with angular velocity $\dot x/r$.
2. The kinetic energy of the pulley is $\frac{1}{2}J\dot x^2/r^2$. It behaves like an additional mass $J/r^2 = \dfrac{4.0 \cdot 10^{-5}}{0.040^2} = 0.025$ (in $\mathrm{kg}$).
3. Lagrange's equation is $\left(m_1 + m_2 + \dfrac{J}{r^2}\right)\ddot x = (m_1 - m_2)g$. There was no need to mention the forces in the string.
4. We express $g$: $\dfrac{0.226 \cdot 0.435}{0.010} \approx 9.83$ (in $\mathrm{m/s^2}$).
5. Without the pulley it would be $\dfrac{0.226 \cdot 0.410}{0.010} \approx 9.27$ (in $\mathrm{m/s^2}$).
6. Answer: the measurement gives $9.83\,\mathrm{m/s^2}$. If you forget about the pulley, you get $9.27\,\mathrm{m/s^2}$, almost $6\,\%$ too little.

### Example 2: a block on a trolley that runs away

A trolley of mass $M = 2.0\,\mathrm{kg}$ is at rest on a smooth horizontal track. On it is a smooth ramp with an inclination of $\alpha = 30^\circ$, on which a block of mass $m = 0.50\,\mathrm{kg}$ is at rest. We release the block and it slides $d = 0.40\,\mathrm{m}$ along the ramp. With what acceleration does the trolley move, for how long does the block slide, and how far does the trolley move in the meantime?

**Podatki:** $M = 2.0\,\mathrm{kg}$, $m = 0.50\,\mathrm{kg}$, $\alpha = 30^\circ$, $d = 0.40\,\mathrm{m}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** $\ddot X$, the time $t$, the displacement of the trolley $\Delta X$

:::risba skica
opis: A trolley with a ramp on a horizontal track. The ramp descends to the right at an angle α, and the block m is on it. The coordinate X measures the position of the trolley from a fixed point on the track, and the coordinate s the distance moved by the block down the ramp.
območje: -0,4; -0,7 .. 4,4; 2,6
enota: 58
črta: -0,3; -0,2 -> 4,3; -0,2 | siva
lik: 0,6; 0 -> 3,6; 0 -> 0,6; 1,732 | modra
krog: 1,1; -0,1 | 0,1 | siva
krog: 3,1; -0,1 | 0,1 | siva
lik: 1,1; 1,443 -> 1,533; 1,193 -> 1,683; 1,453 -> 1,25; 1,703 | oranžna
napis: 1,39; 1,448 | m | sredina
napis: 1,2; 0,6 | M | sredina
napis: 2,85; 0,2 | α | sredina
puščica: 1,95; 1,3 -> 2,6; 0,925 | s | nad desno
puščica: -0,3; -0,45 -> 0,6; -0,45 | X | pod
podnapis: X is measured from the ground, s along the ramp
:::

:::formula
$L = \frac{1}{2}(M + m)\dot X^2 + m\dot X\dot s\cos\alpha$ $+ \frac{1}{2}m\dot s^2 + mgs\sin\alpha$
:::

**Rešitev:**

1. The coordinates are $X$ (the position of the trolley) and $s$ (the distance moved by the block along the ramp, down to the right). Relative to the **ground** the block has horizontal velocity $\dot X + \dot s\cos\alpha$ and vertical velocity $\dot s\sin\alpha$. The sum of the squares gives the mixed term $2\dot X\dot s\cos\alpha$.
2. $X$ does not appear in $L$; it is cyclic. Its momentum $(M + m)\dot X + m\dot s\cos\alpha$ is conserved and equals zero, because the system was at rest. This is the horizontal momentum.
3. The equation for $s$ is $\ddot s + \ddot X\cos\alpha = g\sin\alpha$. We insert $\ddot X = -\dfrac{m\cos\alpha}{M + m}\,\ddot s$ and obtain
   $$\ddot s = \frac{(M + m)g\sin\alpha}{M + m\sin^2\alpha}$$
4. Numerically it is $\dfrac{2.5 \cdot 9.81 \cdot 0.5}{2.0 + 0.5 \cdot 0.25} \approx 5.77$ (in $\mathrm{m/s^2}$). On a fixed ramp it would be $4.905\,\mathrm{m/s^2}$; we also get this from the formula when $M$ tends to infinity.
5. The acceleration of the trolley is $-\dfrac{0.5 \cdot 0.8660 \cdot 5.771}{2.5} \approx -1.00$ (in $\mathrm{m/s^2}$).
6. The time is $t = \sqrt{2d/\ddot s} = \sqrt{0.80/5.771} \approx 0.372\,\mathrm{s}$.
7. We obtain the displacement directly from the conserved momentum: $\Delta X = -\dfrac{m d\cos\alpha}{M + m} = -\dfrac{0.5 \cdot 0.40 \cdot 0.8660}{2.5} \approx -0.069$ (in metres).
8. Answer: the trolley accelerates at $1.00\,\mathrm{m/s^2}$ to the left, the block slides for $0.37\,\mathrm{s}$, the trolley moves by $6.9\,\mathrm{cm}$. The displacement does not depend on $g$.

### Example 3 (exam level): a puck on a table, a weight below it

A puck of mass $m_1 = 0.30\,\mathrm{kg}$ slides on a smooth horizontal table. A light string runs from it through a smooth hole in the table to a weight $m_2 = 0.20\,\mathrm{kg}$, which hangs and moves only vertically. The string stays taut. (a) Write down $L$ and the two conserved quantities. (b) At what speed must the puck circle at a distance of $r_0 = 0.40\,\mathrm{m}$? (c) At this distance we launch it perpendicular to the string with $v_0 = 2.64\,\mathrm{m/s}$. What is the greatest distance it reaches? (d) We give the circling puck from (b) a slight push towards the hole. With what period does the distance $r$ oscillate?

**Podatki:** $m_1 = 0.30\,\mathrm{kg}$, $m_2 = 0.20\,\mathrm{kg}$, $r_0 = 0.40\,\mathrm{m}$, $v_0 = 2.64\,\mathrm{m/s}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** $L$, the circular orbital speed $v_k$, the greatest distance $r_m$, the period of oscillation $t_r$

:::formula
$L = \frac{1}{2}(m_1 + m_2)\dot r^2 + \frac{1}{2}m_1r^2\dot\varphi^2 - m_2gr$
:::

**Rešitev:**

1. (a) The two bodies have $6$ coordinates and there are four constraints: the puck is on the table, the weight is on a vertical line (two equations), and the length of the string is constant. $r$ and $\varphi$ remain. When $r$ increases, the weight rises by the same amount; hence the term $-m_2gr$ and the total mass multiplying $\dot r^2$.
2. $\varphi$ is cyclic, so $\Gamma = m_1r^2\dot\varphi$, the angular momentum, is conserved. $L$ does not contain time and neither do the relations with the positions, so the energy $T + V$ is also conserved.
3. The equation for $r$ is $(m_1 + m_2)\ddot r = m_1r\dot\varphi^2 - m_2g$.
4. (b) In circular motion $\ddot r = 0$, so $m_1v_k^2/r_0 = m_2g$. The speed is $v_k = \sqrt{\dfrac{0.20 \cdot 9.81 \cdot 0.40}{0.30}} \approx 1.62\,\mathrm{m/s}$.
5. (c) At the extreme position $\dot r = 0$, and because $\Gamma$ is conserved the speed equals $v_0r_0/r$. The energy equation is $\frac{1}{2}m_1v_0^2\left(1 - \dfrac{r_0^2}{r^2}\right) = m_2g(r - r_0)$.
6. We divide by $r - r_0$ (the solution $r = r_0$ is the initial position) and rearrange into $m_2gr^2 - \frac{1}{2}m_1v_0^2(r + r_0) = 0$, numerically $1.962r^2 - 1.0454r - 0.4182 = 0$. The positive solution is $r_m \approx 0.80\,\mathrm{m}$.
7. (d) We insert $\dot\varphi = \Gamma/(m_1r^2)$ into the equation from step 3 and obtain $(m_1 + m_2)\ddot r = \dfrac{\Gamma^2}{m_1r^3} - m_2g$. The push towards the hole does not change $\Gamma$.
8. For a small displacement $u = r - r_0$ we expand the right-hand side. In equilibrium $\Gamma^2/(m_1r_0^3) = m_2g$, the derivative of the first term is $-3m_2g/r_0$, so $\ddot u = -\omega_r^2u$ with
   $$\omega_r^2 = \frac{3m_2g}{(m_1 + m_2)r_0}$$
9. Numerically $\omega_r^2 = \dfrac{3 \cdot 0.20 \cdot 9.81}{0.50 \cdot 0.40} = 29.43$ (in $\mathrm{s^{-2}}$) and $t_r = 2\pi/\sqrt{29.43} \approx 1.16\,\mathrm{s}$.
10. Answer: the puck circles at $1.62\,\mathrm{m/s}$. At $2.64\,\mathrm{m/s}$ it reaches $0.80\,\mathrm{m}$. The distance oscillates with a period of $1.16\,\mathrm{s}$, while one revolution takes $1.55\,\mathrm{s}$, so the path does not close after one revolution.

:::risba graf
opis: Effective potential energy of the puck and the weight at an initial speed of 2.64 m/s as a function of the distance r. The curve has a minimum at about 0.55 m. The horizontal dashed line at 1.83 J is the total energy; it crosses the curve at 0.40 m and at 0.80 m, where the puck turns back.
x: 0,3 .. 1 | 0,1 | r [m]
y: 1,2 .. 2,6 | 0,2 | energy [J]
f: 0,16727/x^2 + 1,962*x | modra debelo
f: 1,8302 | oranžna črtkano
točka: 0,4; 1,8302 | 0,40 m | nad desno
točka: 0,8; 1,8302 | 0,80 m | nad levo
podnapis: The distance r moves in the valley between 0.40 m and 0.80 m
:::

### Example 4: your turn – a pendulum as an accelerometer

A pendulum, a small ball on a light rod of length $l = 1.20\,\mathrm{m}$, hangs in a railway carriage. On a straight track the train sets off with constant acceleration $a$. The pendulum comes to rest in a position inclined at $7.0^\circ$ from the vertical, opposite to the direction of travel. Determine $a$ and the period of small oscillations about this position.

**Podatki:** $l = 1.20\,\mathrm{m}$, inclination $7.0^\circ$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** $a$, the period of oscillation $t_0$

:::formula
relative to the ground: $x = \frac{1}{2}at^2 + l\sin\theta$, $\quad y = -l\cos\theta$
:::

**Rešitev:**

1. There is one degree of freedom, the angle $\theta$, positive in the direction of travel. The constraint contains time, because the point of suspension is moving.
2. The velocities relative to the ground are $\dot x = at + l\dot\theta\cos\theta$ and $\dot y = l\dot\theta\sin\theta$, so
   $$L = \tfrac{1}{2}ml^2\dot\theta^2 + mlat\dot\theta\cos\theta + \tfrac{1}{2}ma^2t^2 + mgl\cos\theta$$
3. We also differentiate the derivative $\frac{\partial L}{\partial\dot\theta} = ml^2\dot\theta + mlat\cos\theta$ with respect to time. The terms with $mlat\dot\theta\sin\theta$ cancel in Lagrange's equation, and $l\ddot\theta = -g\sin\theta - a\cos\theta$ remains.
4. Carry on by yourself: determine $a$ from the equilibrium, then expand the equation about the equilibrium position.

:::premisli
A pendulum hangs in a railway carriage that sets off with constant acceleration $a$. We measure the angle $\theta$ from the vertical; it is positive in the direction of travel. The equation of motion is $l\ddot\theta = -g\sin\theta - a\cos\theta$. A pendulum with $l = 1.20\,\mathrm{m}$ comes to rest at $\theta_0 = -7.0^\circ$, $g = 9.81\,\mathrm{m/s^2}$. What are $a$ and the period of small oscillations about this position?
---
In equilibrium $\tan\theta_0 = -a/g$, so $a = 9.81 \cdot \tan 7.0^\circ \approx 1.20\,\mathrm{m/s^2}$. We differentiate the right-hand side with respect to $\theta$ at $\theta_0$: $-(g\cos\theta_0 - a\sin\theta_0) = -\sqrt{g^2 + a^2}$. So the pendulum oscillates as if the gravitational acceleration were $\sqrt{9.81^2 + 1.20^2} \approx 9.88\,\mathrm{m/s^2}$. The period is $2\pi\sqrt{1.20/9.88} \approx 2.19\,\mathrm{s}$, slightly less than in a carriage at rest ($2.20\,\mathrm{s}$).
:::

## Pogoste napake

- **A velocity measured in an accelerating frame.** In Example 2 it is tempting to write $T = \frac{1}{2}M\dot X^2 + \frac{1}{2}m\dot s^2$, because the block slides along the ramp with velocity $\dot s$. This is its velocity relative to the trolley. Write down the positions relative to the ground, and only then differentiate them.
- **“$L$ is an energy, so it is conserved.”** $L = T - V$ generally changes. What is conserved is $h$, if $L$ does not contain time, and even this is not necessarily equal to $T + V$.
- **A total derivative done by halves.** Besides $mr^2\ddot\varphi$, the derivative $\frac{\mathrm d}{\mathrm dt}(mr^2\dot\varphi)$ also contains the term $2mr\dot r\dot\varphi$. The operator $\frac{\mathrm d}{\mathrm dt}$ differentiates everything that depends on time, including the coordinates.
- **A constraint inserted too early.** If you write $r = l$ in $L$ straight away, you get the correct motion, but you can no longer read the force in the string from that $L$. To find the force, keep $r$ and use a multiplier.
- **Thinking that a cyclic coordinate means constant velocity.** It is the *momentum* that is conserved. For the puck on the table $\Gamma = m_1r^2\dot\varphi$ is constant, while $\dot\varphi$ changes with $r$.

## Povzetek

- **Degrees of freedom:** $n = 3N - k$, which is also the number of generalised coordinates.
- **Lagrange's equation** with $L = T - V$ in an inertial frame:

$$\frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q_j} - \frac{\partial L}{\partial q_j} = 0$$

- **Cyclic coordinate:** its momentum $p_j$ is conserved.
- The **energy function** $h$ is conserved if $L$ does not depend explicitly on time.
- A **Lagrange multiplier** gives the constraint force.

## Za izpit

You must be able to explain:

- what a holonomic constraint, a degree of freedom, a generalised coordinate and an ideal constraint are;
- the derivation of Lagrange's equations from d'Alembert's principle, with the conditions on the constraints and the forces;
- the definition of generalised momentum and the proof that the momentum of a cyclic coordinate is conserved;
- the definition of the energy function $h$, the proof of its conservation and the two conditions under which $h = T + V$;
- how to obtain the constraint force with Lagrange multipliers.

### Task 1

A thin hoop of radius $R = 0.20\,\mathrm{m}$ can rotate freely about its vertical diameter; its moment of inertia about this axis is $J = 2.0 \cdot 10^{-3}\,\mathrm{kg\,m^2}$. A bead of mass $m = 0.050\,\mathrm{kg}$ slides on it without friction. Initially the bead is at the top, the hoop rotates with angular velocity $\omega_0 = 10\,\mathrm{s^{-1}}$, and there is no motor. A negligible push moves the bead away from the top. (a) Write down $L$ and the two conserved quantities. (b) What are the angular velocity of the hoop and the speed of the bead relative to the hoop when the bead passes the height of the centre? (c) What would the latter be if a motor maintained $\omega = 10\,\mathrm{s^{-1}}$, and how much work would it do up to that point? Take $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. (a) There are two degrees of freedom: the angle $\theta$ from the bottom and the rotation of the hoop $\varphi$. The Lagrangian is $L = \frac{1}{2}J\dot\varphi^2 + \frac{1}{2}mR^2(\dot\theta^2 + \dot\varphi^2\sin^2\theta) + mgR\cos\theta$.
2. $\varphi$ is cyclic, so $p_\varphi = (J + mR^2\sin^2\theta)\dot\varphi$ is conserved. The constraints do not contain time, so the energy $T + V$ is also conserved.
3. (b) At the top $\sin\theta = 0$, at the height of the centre $\sin\theta = 1$. Since $mR^2 = 0.050 \cdot 0.20^2 = 0.0020$ (in $\mathrm{kg\,m^2}$), which is equal to $J$, the angular velocity is halved: $\dot\varphi = 5.0\,\mathrm{s^{-1}}$.
4. The bead descends by $R$. Energy gives $\frac{1}{2}m(R\dot\theta)^2 = \frac{1}{2}J\omega_0^2 + mgR - \frac{1}{2}(J + mR^2)\dot\varphi^2$.
5. The right-hand side is $0.1000 + 0.0981 - 0.0500 = 0.1481$ (in $\mathrm{J}$), so $R\dot\theta = \sqrt{2 \cdot 0.1481/0.050} \approx 2.43\,\mathrm{m/s}$.
6. (c) With a motor, $\varphi = \omega t$ is a constraint containing time, and one degree of freedom drops out. $h = \frac{1}{2}mR^2\dot\theta^2 - \frac{1}{2}mR^2\omega^2\sin^2\theta - mgR\cos\theta$ is conserved.
7. Between the top and the height of the centre it follows that $(R\dot\theta)^2 = R^2\omega^2 + 2gR = 4.0 + 3.924 = 7.924$ (in $\mathrm{m^2/s^2}$) and $R\dot\theta \approx 2.81\,\mathrm{m/s}$.
8. The energy of the bead is $h + mR^2\omega^2\sin^2\theta$. From the top to the height of the centre it increases by $0.0020 \cdot 10^2 = 0.20$ (in $\mathrm{J}$), and this is how much work the motor does.
9. Answer: the free hoop slows down to $5.0\,\mathrm{s^{-1}}$, and the bead has a speed of $2.43\,\mathrm{m/s}$ relative to it. With a motor it would have $2.81\,\mathrm{m/s}$, and the motor would do $0.20\,\mathrm{J}$ of work.

### Task 2

A pebble is at rest on top of a smooth hemisphere of radius $R = 1.50\,\mathrm{m}$, which is fixed with its flat face to horizontal ground. A negligible push sets it moving. Using a Lagrange multiplier, determine the force of the surface as a function of the angle $\theta$ from the vertical, the angle and the speed at which the pebble leaves the hemisphere, and the distance from the centre of the hemisphere at which it hits the ground. Take $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. We keep both coordinates, $r$ and $\theta$; the constraint is $f = r - R = 0$. The Lagrangian is $L = \frac{1}{2}m(\dot r^2 + r^2\dot\theta^2) - mgr\cos\theta$.
2. The equation for $r$ is $m\ddot r - mr\dot\theta^2 + mg\cos\theta = \lambda$. Now we insert the constraint, $r = R$ and $\ddot r = 0$: $\lambda = mg\cos\theta - mR\dot\theta^2$. Since $\partial f/\partial r = 1$, $\lambda$ is simply the force of the surface in the outward direction.
3. The surface is at rest and smooth, so energy is conserved: $\frac{1}{2}R\dot\theta^2 = g(1 - \cos\theta)$. It follows that
   $$\lambda = mg(3\cos\theta - 2)$$
4. The surface can only push the pebble away, so the constraint holds until $\lambda = 0$. This happens at $\cos\theta = \frac{2}{3}$, so $\theta \approx 48.2^\circ$. The speed there is $v = \sqrt{2gR/3} = \sqrt{9.81} \approx 3.13\,\mathrm{m/s}$.
5. From then on it flies freely. The initial position is $x_0 = R\sin\theta \approx 1.118\,\mathrm{m}$ and $y_0 = R\cos\theta = 1.00\,\mathrm{m}$. The velocity points along the tangent: $v\cos\theta \approx 2.088\,\mathrm{m/s}$ horizontally, $v\sin\theta \approx 2.335\,\mathrm{m/s}$ downwards.
6. The time to reach the ground is the positive solution of the equation $4.905t^2 + 2.335t - 1.00 = 0$, that is, $t \approx 0.272\,\mathrm{s}$.
7. The distance is $1.118 + 2.088 \cdot 0.2724 \approx 1.69$ (in metres).
8. Answer: the force of the surface is $mg(3\cos\theta - 2)$, the pebble flies off at $48.2^\circ$ with a speed of $3.13\,\mathrm{m/s}$ and lands $1.69\,\mathrm{m}$ from the centre, $19\,\mathrm{cm}$ from the edge of the hemisphere.

### Task 3

a) State d'Alembert's principle and from it derive Lagrange's equations for a system with one degree of freedom. b) Prove that $L$ and $L' = L + \dfrac{\mathrm dF(q, t)}{\mathrm dt}$ give the same equation of motion. c) Justify whether the following is true: “If the energy function $h$ is conserved, then the mechanical energy $T + V$ is conserved too.”

**Rešitev:**

1. a) The principle: with ideal constraints $\sum_i(\mathbf F_i - m_i\ddot{\mathbf r}_i)\cdot\delta\mathbf r_i = 0$ for every virtual displacement. With one coordinate $\delta\mathbf r_i = \frac{\partial\mathbf r_i}{\partial q}\delta q$.
2. The first term gives $Q\,\delta q$ with $Q = \sum_i\mathbf F_i\cdot\frac{\partial\mathbf r_i}{\partial q}$. In the second we use $\frac{\partial\dot{\mathbf r}_i}{\partial\dot q} = \frac{\partial\mathbf r_i}{\partial q}$ and $\frac{\mathrm d}{\mathrm dt}\frac{\partial\mathbf r_i}{\partial q} = \frac{\partial\dot{\mathbf r}_i}{\partial q}$, so it equals $\left(\frac{\mathrm d}{\mathrm dt}\frac{\partial T}{\partial\dot q} - \frac{\partial T}{\partial q}\right)\delta q$.
3. $\delta q$ is arbitrary, so $\frac{\mathrm d}{\mathrm dt}\frac{\partial T}{\partial\dot q} - \frac{\partial T}{\partial q} = Q$. For $Q = -\frac{\partial V}{\partial q}$ and $V(q, t)$ this is Lagrange's equation for $L = T - V$.
4. b) The added term is $D = \frac{\partial F}{\partial q}\dot q + \frac{\partial F}{\partial t}$. Its derivative with respect to $\dot q$ is $\frac{\partial F}{\partial q}$.
5. The time derivative of this is $\frac{\partial^2F}{\partial q^2}\dot q + \frac{\partial^2F}{\partial t\,\partial q}$. $\frac{\partial D}{\partial q}$ is the same, since the mixed derivatives of a smooth function are equal. The contribution of the added term to Lagrange's equation is therefore zero.
6. c) The statement is not true. For a hoop that a motor rotates with constant $\omega$, $L$ does not contain time and $h$ is conserved, but the energy $T + V = h + mR^2\omega^2\sin^2\theta$ changes with $\theta$. The conclusion holds if the relations $\mathbf r_i(q)$ do not contain time and $V$ does not depend on the velocities, because then $h = T + V$.

## Drugače: Z analogijo

A train driver and a surveyor describe the same train. The surveyor writes down three coordinates and for each one has to know with what force the rails push the train sideways. For the driver one number is enough, the **kilometre of the line**. The bends are hidden in the relation between the kilometre and the position, and the sideways force of the rails is of no interest to the driver, because it does not change the magnitude of the velocity. The kilometre of the line is a generalised coordinate.

The coordinate does not have to be a length. It can be the rotation of a wheel, or the time that a pedestrian would take. Lagrange's equation has the same form for every choice. Newton's does not: in angles, additional terms appear that you have to remember. Here the differentiation produces them by itself.

A track maintenance engineer, however, is interested in exactly what the driver leaves out: with what force the train pushes on the rails. So the engineer must allow, at least in thought, the train to move off the line and ask what holds it back. This is the role of the **Lagrange multiplier**.

Where does the analogy stop? If the track itself moves, for example a toy train on a rotating platform, the rails can add energy to the train. The driver still needs one number, but the energy $T + V$ is in general no longer conserved.

## Drugače: Uporaba v stroki

**Robotics.** The position of a robotic arm is given by the angles in its joints. From $T$ and $V$ follows an equation that tells us what torques the motors must supply for the desired motion; the forces in the bearings do not appear in it. The mixed velocity terms explain why a fast swing of one joint jolts another.

**Computational chemistry.** In a simulation of water the O–H bonds vibrate so fast that they would require a very short time step. They are therefore often treated as constraints of constant length. After each step the SHAKE procedure finds the Lagrange multipliers for which the lengths are correct again.

**Measurement technology.** In a micromechanical gyroscope a tiny mass oscillates. In a frame that rotates together with the chip, $L$, written with velocities relative to an inertial frame, gives a term that couples the oscillations in two perpendicular directions. The oscillation in the second direction is a measure of the angular velocity.

**Physics.** The same procedure, applied to fields instead of coordinates, gives Maxwell's equations. Theories of elementary particles are usually written down directly with a Lagrangian.

## Drugače: Bolj natančno

**The principle of stationary action.** We arrive at the same equations without forces. Among all smooth paths $q(t)$ that start and end in the same positions at the times $t_1$ and $t_2$, the actual ones are exactly those for which the **action**

$$S = \int_{t_1}^{t_2}L(q, \dot q, t)\,\mathrm dt$$

is stationary. We change the path by $\delta q(t)$, which is zero at the endpoints, and integrate the second term by parts:

$$\delta S = \int_{t_1}^{t_2}\left(\frac{\partial L}{\partial q} - \frac{\mathrm d}{\mathrm dt}\frac{\partial L}{\partial\dot q}\right)\delta q\,\mathrm dt$$

Since $\delta q$ is arbitrary, the bracket must be zero. The action is not necessarily a minimum; it is sufficient that it does not change to first order. This immediately makes it clear why the added term $\frac{\mathrm dF}{\mathrm dt}$ does not affect the motion: it only adds to the action the difference between the values of $F$ at the endpoints.

**Noether's theorem.** Suppose that under a displacement of the coordinates $q_j \to q_j + \epsilon K_j(q)$, $L$ does not change to first order in $\epsilon$. Then $\sum_jp_jK_j$ is conserved. The proof is one line: the time derivative of this sum is $\sum_j(\dot p_jK_j + p_j\dot K_j)$, which by Lagrange's equations is exactly the change in $L$ divided by $\epsilon$. Translational symmetry gives momentum, rotational symmetry gives angular momentum. A cyclic coordinate is a special case with $K_j = 1$ for one coordinate.

**A velocity-dependent force.** The magnetic force has no potential energy $V(q, t)$, yet a Lagrangian exists. For a particle with charge $e$ in fields with potentials $\phi$ and $\mathbf A$, at speeds small compared with the speed of light, it is

$$L = \tfrac{1}{2}m\mathbf v^2 - e\phi + e\,\mathbf v\cdot\mathbf A$$

The generalised momentum is then $\mathbf p = m\mathbf v + e\mathbf A$ and is not equal to the momentum $m\mathbf v$.

## Preveri se

? A thin coin rolls upright on a table without slipping, turning in any way it likes. Why is its constraint non-holonomic?
- Because friction between the coin and the table does work.
~ In rolling without slipping the point of contact is momentarily at rest, so static friction on a rigid table does no work.
+ Because it connects velocities and cannot be integrated into an equation between coordinates and time.
- Because the constraint depends on time.
~ The table is at rest. Even a constraint with time can be holonomic, for example a hoop rotated by a motor.
- Because the coin has too many coordinates.
~ The number of coordinates does not decide the type of constraint. What decides is whether the restriction can be written in terms of positions.
> The coin can arrive at the same place along a winding path with a different rotation. So there is no relation between position and rotation that would hold for every path.

? Sort the systems by the number of degrees of freedom, from the smallest to the largest.
1. a bead on a hoop that a motor rotates with constant angular velocity
2. a double pendulum with rigid rods that swings in a given plane
3. a book that slides on a table and always lies on the same face
4. two point bodies connected by a rigid rod, free in space
5. a free rigid body in space
> The numbers of degrees of freedom are, in order, $1$, $2$, $3$ (two for the position, one for the rotation), $3 \cdot 2 - 1 = 5$ and $6$ (three for the position of the centre of mass, three for the rotation).

? A bead on a hoop of radius $10\,\mathrm{cm}$ at $120$ revolutions per minute settles $52^\circ$ from the bottom. We replace the hoop with one half the size, of radius $5\,\mathrm{cm}$, and keep the same rotation rate. Where does the bead settle with weak damping?
- At $52^\circ$ again, because the angle depends only on the rotation rate.
~ The condition $\cos\theta_0 = g/(\omega^2R)$ also contains the radius. The angle does not depend on the mass, but it does depend on the radius.
- At about $26^\circ$, because the radius is halved.
~ The angle is not proportional to the radius. First check whether the equation for $\cos\theta_0$ has a solution at all.
+ At the bottom, because $\omega^2R$ is less than $g$.
- Near the top, because a smaller hoop is more stable.
~ The top is an unstable equilibrium position at every angular velocity.
> Here $\omega^2R \approx 7.9\,\mathrm{m/s^2}$, less than $g$. The critical rate for this hoop is about $134$ revolutions per minute.

? The graph shows the effective potential energy of a bead on a rotating hoop of radius $R = 0.20\,\mathrm{m}$. Read the positions of the valleys from the graph and calculate the angular velocity of the hoop in $\mathrm{s^{-1}}$. Take $g = 9.81\,\mathrm{m/s^2}$.
:::risba graf
opis: Effective potential energy, divided by mgR, from −120 to 120 degrees. At the bottom of the hoop, at angle 0, there is a hump with the value −1. Two valleys with the value −1.25 are exactly above the marks −60 and 60 degrees.
x: -120 .. 120 | 30 | θ [°]
y: -1,5 .. 0 | 0,25 | V/(mgR)
f: -cos(0,01745329*x) - sin(0,01745329*x)^2 | modra debelo
:::
= 9.90 | 0.05
~ 7.00 | This is $\sqrt{g/R}$, the critical value at which the bead only just starts to rise; take the angle into account as well.
~ 98.1 | This is the square of the angular velocity; the square root is still missing.
~ 7.53 | You used the sine of the angle instead of the cosine.
> The valleys are at $60^\circ$, so $\omega^2 = \dfrac{g}{R\cos 60^\circ} = 98.1\,\mathrm{s^{-2}}$ and $\omega \approx 9.90\,\mathrm{s^{-1}}$.

? A puck on a smooth table circles on a string that runs through a hole in the table. At a distance of $0.30\,\mathrm{m}$ it has angular velocity $2.0\,\mathrm{s^{-1}}$. We slowly pull the string so that the distance is $0.10\,\mathrm{m}$. What is the angular velocity now, in $\mathrm{s^{-1}}$?
= 18 | 0.1
~ 6 | You assumed that the speed or the product $r\dot\varphi$ is conserved; it is $mr^2\dot\varphi$ that is conserved.
~ 2 | A cyclic coordinate means constant momentum, not constant angular velocity.
~ 0.22 | You inverted the ratio of the distances: when the distance decreases, the rotation speeds up.
> The angle $\varphi$ is a cyclic coordinate even when we change the length of the string. So $\dot\varphi = 2.0 \cdot (0.30/0.10)^2 = 18\,\mathrm{s^{-1}}$.

:::simboli
n | number of degrees of freedom | n = 3N - k | –
N | number of point bodies | | –
k | number of independent constraints | | –
i, j | indices of the body and the coordinate | | –
a | acceleration of the railway carriage or the weight | | m/s^2 | as a subscript: number of the constraint
L | Lagrangian | L = T - V | J
T | kinetic energy | | J | velocities relative to an inertial frame
V | potential energy | | J
V_{\mathrm{eff}} | effective potential energy | | J
t | time | | s
t_1, t_2 | initial and final time | | s
q, q_j | generalised coordinate | | | a length, an angle or something else
\dot q, \dot q_j | generalised velocity | | | time derivative of the coordinate
\ddot q_j | second time derivative of the coordinate | |
\delta | symbol for a virtual change | | | with time frozen
p_j | generalised momentum | p_j = \frac{\partial L}{\partial\dot q_j} |
Q_j | generalised force | |
h | energy function | | J
r_i | position vector of body $i$ | | m
F_i | force on body $i$ without the constraint forces | | N
m_i | mass of body $i$ | | kg
m | mass of the bead, block or particle | | kg
M | mass of the trolley | | kg
m_1, m_2 | masses of the weights, or of the puck and the weight | | kg
f_a | constraint function | f_a(q, t) = 0 |
\lambda_a, \lambda | Lagrange multiplier | | | in Task 2 the force of the surface
R | radius of the hoop or hemisphere | | m
r | distance from the centre, in Example 1 the radius of the pulley | | m
\theta | angle from the vertical | | rad
\dot\theta | angular velocity of the bead | | rad/s
\ddot\theta | angular acceleration | | rad/s^2
\omega | angular velocity of the hoop | | s^{-1}
g | gravitational acceleration | | m/s^2
J | moment of inertia | | kg\,m^2
x, y | coordinates of a body, in Example 1 the distance moved by the weight | | m
\dot x | velocity of the weight | | m/s
X | position of the trolley | | m
\dot X | velocity of the trolley | | m/s
s | distance moved by the block along the ramp | | m
\dot s | velocity of the block relative to the trolley | | m/s
\ddot s | acceleration of the block relative to the trolley | | m/s^2
\alpha | inclination of the ramp | | rad
\dot r | radial velocity of the puck | | m/s
\Gamma | angular momentum of the puck | \Gamma = m_1r^2\dot\varphi | kg\,m^2/s
\varphi | polar angle of the puck or rotation of the hoop | | rad
\dot\varphi | angular velocity of the puck or of the hoop | | rad/s
\omega_r | angular frequency of the oscillation of the distance | | s^{-1}
r_0 | distance in circular motion | | m
l | length of the pendulum | | m
S | action | S = \int_{t_1}^{t_2}L\,\mathrm dt | J\,s
v | velocity of the particle | | m/s
e | charge of the particle | | A\,s
\phi | electric potential | | V
A | vector potential | | V\,s/m
d | symbol for differentiation | | | $\frac{\mathrm d}{\mathrm dt}$: time derivative
:::

<<RACUN
vrednost: sqrt(9.81/0.1) | 9.905
vrednost: sqrt(9.81/0.1)*30/pi | 94.6
vrednost: 9.81/((120*pi/30)^2*0.1) | 0.621
vrednost: acos(9.81/((120*pi/30)^2*0.1))*180/pi | 51.6
vrednost: acos(9.81/((100*pi/30)^2*0.1))*180/pi | 26.5
vrednost: 0.00004/0.04^2 | 0.025
vrednost: 0.226*(0.21+0.2+0.025)/0.01 | 9.831
vrednost: 0.226*0.41/0.01 | 9.266
vrednost: 2.5*9.81*0.5/(2+0.5*0.25) | 5.7706
vrednost: 0.5*cos(pi/6)*5.7706/2.5 | 0.9995
vrednost: sqrt(0.8/5.7706) | 0.3723
vrednost: 0.5*0.4*cos(pi/6)/2.5 | 0.06928
vrednost: sqrt(0.2*9.81*0.4/0.3) | 1.6174
vrednost: (1.04544+sqrt(1.04544^2+4*1.962*0.418176))/(2*1.962) | 0.7994
vrednost: 3*0.2*9.81/(0.5*0.4) | 29.43
vrednost: 2*pi/sqrt(29.43) | 1.158
vrednost: 2*pi*0.4/1.6174 | 1.554
vrednost: 9.81*tan(7*pi/180) | 1.2045
vrednost: 2*pi*sqrt(1.2/sqrt(9.81^2+1.2045^2)) | 2.189
vrednost: 2*pi*sqrt(1.2/9.81) | 2.1975
enako: 0.05*0.2^2 | 0.002
vrednost: 0.002*10/(0.002+0.002) | 5
vrednost: sqrt(2*(0.5*0.002*100+0.05*9.81*0.2-0.5*0.004*25)/0.05) | 2.434
vrednost: sqrt(0.04*100+2*9.81*0.2) | 2.815
vrednost: 0.002*100 | 0.2
vrednost: acos(2/3)*180/pi | 48.19
vrednost: sqrt(2*9.81*1.5/3) | 3.132
vrednost: (-2.3345+sqrt(2.3345^2+4*4.905))/(2*4.905) | 0.2724
vrednost: 1.5*sqrt(5)/3+3.1321*(2/3)*0.2724 | 1.687
vrednost: (120*pi/30)^2*0.05 | 7.896
vrednost: sqrt(9.81/0.05)*30/pi | 133.8
vrednost: sqrt(9.81/(0.2*0.5)) | 9.905
vrednost: 2*(0.3/0.1)^2 | 18
>>
