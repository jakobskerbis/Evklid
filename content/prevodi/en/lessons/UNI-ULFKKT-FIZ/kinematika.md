---
izvirnik: 816168315070
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nejc is buying a used car. The seller boasts that it accelerates from $0$ to $100\,\mathrm{km/h}$ in $8.0\,\mathrm{s}$, but Nejc is interested in something else: will a short acceleration lane before the motorway be long enough for him to merge safely? So he needs a distance, not a time, and that is exactly what kinematics calculates from the data on acceleration.

Kinematics describes motion without asking about its cause: where a body is, how fast it is moving and how its velocity is changing. At university we write this in **vector** form and with **derivatives**: position is a function of time $\vec{r}(t)$, velocity is its derivative, and acceleration is the derivative of velocity. A single notation covers driving in a straight line, projectile motion and the rotation of a centrifuge rotor; in the same language you will later write Newton's laws, oscillations and fluid flow, and track cells under a microscope.

## Razlaga

### One example first

Nejc's car is at rest, then accelerates uniformly for $8.0\,\mathrm{s}$. The graph of velocity against time is a straight line: its gradient is the acceleration, and the area of the triangle under it is the distance travelled. All the concepts of kinematics are already in this picture; below we generalise them to vectors, curvilinear motion and circular motion.

### Position, velocity and acceleration as vectors

**1. Position, displacement and distance.** We describe the position of a point particle by the position vector $\vec{r}(t) = x(t)\,\vec{i} + y(t)\,\vec{j} + z(t)\,\vec{k}$ relative to a chosen origin. The **displacement** in a time interval is $\Delta\vec{r} = \vec{r}(t_2) - \vec{r}(t_1)$, while the **distance travelled** $s$ is the length of the curve that the body traces out. Displacement is a vector; distance is a scalar and is always at least as large as $|\Delta\vec{r}|$.

**2. Velocity.** The average velocity is $\bar{\vec{v}} = \Delta\vec{r}/\Delta t$. **Definition.** Let $\vec{r}(t)$ be a differentiable function of time. The **instantaneous velocity** at time $t$ is the limit of the average velocity as $\Delta t \to 0$:

$$\vec{v}(t) = \lim_{\Delta t \to 0}\frac{\vec{r}(t + \Delta t) - \vec{r}(t)}{\Delta t} = \frac{\mathrm{d}\vec{r}}{\mathrm{d}t},$$

in components

$$\vec{v} = \dot{x}\,\vec{i} + \dot{y}\,\vec{j} + \dot{z}\,\vec{k}.$$

The derivative of a vector is the vector of the derivatives of its components, because $\vec{i}, \vec{j}, \vec{k}$ are constant. Velocity is always **tangential** to the trajectory: the secant $\Delta\vec{r}$ between two points of the trajectory becomes the tangent as $\Delta t \to 0$. Its magnitude $v = |\vec{v}| = \mathrm{d}s/\mathrm{d}t$ is the speed shown by a car's speedometer.

**3. Acceleration.** Acceleration is the derivative of velocity with respect to time:

$$\vec{a} = \frac{\mathrm{d}\vec{v}}{\mathrm{d}t} = \frac{\mathrm{d}^2\vec{r}}{\mathrm{d}t^2}.$$

Acceleration is non-zero whenever the magnitude **or** the direction of the velocity changes. That is why a body in uniform circular motion also has an acceleration.

:::premisli
A car is driving along a circular motorway slip road and the speedometer shows $60\,\mathrm{km/h}$ all the time. Is the car accelerating? If so, in which direction does the acceleration point?
---
Yes. The magnitude of the velocity is constant, but its direction is changing all the time, so $\mathrm{d}\vec{v}/\mathrm{d}t \neq 0$. The acceleration points towards the centre of the slip road; a passenger feels it as a push towards the outside.
:::

**4. The reverse route: integration.** If we know the acceleration, we obtain the velocity and position by integration:

$$\vec{v}(t) = \vec{v}_0 + \int_0^t \vec{a}\,\mathrm{d}t', \qquad \vec{r}(t) = \vec{r}_0 + \int_0^t \vec{v}\,\mathrm{d}t'.$$

The initial position $\vec{r}_0$ and the initial velocity $\vec{v}_0$ are the constants of integration. Without them the motion is not determined.

### Rectilinear and curvilinear motion

**5. Rectilinear motion.** For motion in a straight line a single coordinate $x(t)$ is sufficient.

- **Uniform motion** ($a = 0$): $x = x_0 + vt$.
- **Uniformly accelerated motion.** Let the acceleration $a$ be constant and let the position at $t = 0$ be $x_0$ and the velocity $v_0$. Then

$$v = v_0 + at, \qquad x = x_0 + v_0 t + \tfrac{1}{2}at^2, \qquad v^2 = v_0^2 + 2a(x - x_0).$$

*Derivation.* We integrate $\dot{v} = a$: $v(t) = v_0 + \int_0^t a\,\mathrm{d}t' = v_0 + at$. We integrate $\dot{x} = v$: $x(t) = x_0 + \int_0^t (v_0 + at')\,\mathrm{d}t' = x_0 + v_0t + \tfrac{1}{2}at^2$. We obtain the third equation by eliminating time from the first two: we substitute $t = (v - v_0)/a$ into the second and rearrange. Free fall is a special case with $a = g \approx 9.81\,\mathrm{m/s^2}$ downwards. In a $v(t)$ graph the acceleration is the gradient, and the area under the curve is the displacement.

:::premisli
A car with the same brakes brakes once from $50\,\mathrm{km/h}$ and a second time from $100\,\mathrm{km/h}$. How many times longer is the braking distance in the second case, and why?
---
Four times. From $v^2 = v_0^2 + 2a(x - x_0)$ with zero final velocity it follows that $\Delta x = v_0^2/(2|a|)$: the distance is proportional to the square of the initial speed, because at twice the speed the car brakes for twice as long and, while doing so, travels twice as fast on average.
:::

**6. Curvilinear motion in a plane.** Since the equation $\vec{a} = \mathrm{d}\vec{v}/\mathrm{d}t$ is a vector equation, it holds component by component. With constant acceleration each component separately is uniformly accelerated motion. In curvilinear motion we often resolve the acceleration into:

- the **tangential acceleration** $a_t = \mathrm{d}v/\mathrm{d}t$ (along the velocity, changes the magnitude of the velocity),
- the **radial (normal) acceleration** $a_r = v^2/R$ (perpendicular to the velocity, towards the centre of curvature with radius $R$, changes the direction).

**Theorem.** Let $\vec{e}_t = \vec{v}/v$ be the unit tangent vector ($v \neq 0$) and, where the trajectory is curved, let $\vec{e}_n$ be the unit vector towards the centre of curvature. Then $\vec{a} = \dfrac{\mathrm{d}v}{\mathrm{d}t}\vec{e}_t + \dfrac{v^2}{R}\vec{e}_n$ and the magnitude of the total acceleration is $a = \sqrt{a_t^2 + a_r^2}$. Where the trajectory is not curved, $a_r = 0$ and $\vec{a} = \dfrac{\mathrm{d}v}{\mathrm{d}t}\vec{e}_t$. *Sketch of the proof:* we differentiate $\vec{v} = v\vec{e}_t$ as a product; since $|\vec{e}_t| = 1$, $\mathrm{d}\vec{e}_t/\mathrm{d}t$ is perpendicular to $\vec{e}_t$ (details in the section “More precisely”).

**7. Projectile motion.** We throw a body with initial speed $v_0$ at an angle $\alpha$ to the horizontal. We neglect air resistance, the $y$ axis points upwards and the acceleration is $\vec{a} = (0, -g)$. The two components of the motion are independent:

$$x = v_0\cos\alpha\,t, \qquad y = v_0\sin\alpha\,t - \tfrac{1}{2}gt^2,$$
$$v_x = v_0\cos\alpha, \qquad v_y = v_0\sin\alpha - gt.$$

Horizontally the motion is uniform, vertically it is uniformly accelerated. If we express $t = x/(v_0\cos\alpha)$ from $x(t)$ and substitute it into $y(t)$, we obtain the equation of the trajectory, a parabola:

$$y = x\tan\alpha - \frac{g x^2}{2v_0^2\cos^2\alpha}.$$

For a throw from horizontal ground with landing at the same height:

$$t_{\text{flight}} = \frac{2v_0\sin\alpha}{g}, \qquad h_{\max} = \frac{v_0^2\sin^2\alpha}{2g}, \qquad D = \frac{v_0^2\sin 2\alpha}{g}.$$

*Derivation.* Landing: $y = 0$ gives $t(v_0\sin\alpha - \tfrac{1}{2}gt) = 0$, and the solution $t \ne 0$ is $t_{\text{flight}}$. Highest point: $v_y = 0$ at $t = t_{\text{flight}}/2$; we substitute this into $y(t)$ and obtain $h_{\max}$. Range: $D = v_0\cos\alpha \cdot t_{\text{flight}} = 2v_0^2\sin\alpha\cos\alpha/g$. Since $\sin 2\alpha \le 1$ with equality at $2\alpha = 90^\circ$, the range is greatest at $\alpha = 45^\circ$, while the angles $\alpha$ and $90^\circ - \alpha$ give the same range. At the highest point $v_y = 0$, but the velocity is not zero: $v_x$ remains.

### Circular motion and relative motion

**8. Circular motion.** For motion on a circle of radius $r$ we describe the position by the angle $\varphi(t)$. We introduce:

- the **angular velocity** $\omega = \mathrm{d}\varphi/\mathrm{d}t$ (unit $\mathrm{s^{-1}}$ or $\mathrm{rad/s}$),
- the **angular acceleration** $\alpha = \mathrm{d}\omega/\mathrm{d}t$ (unit $\mathrm{s^{-2}}$).

The relations between the linear and angular quantities are $s = r\varphi$, $v = \omega r$, $a_t = \alpha r$, $a_r = v^2/r = \omega^2 r$ (angle in radians).

*Proof for $a_r$:* for $\vec{r} = r(\cos\varphi, \sin\varphi)$ with constant $r$ we have $\vec{v} = \omega r(-\sin\varphi, \cos\varphi)$, and for constant $\omega$ also $\vec{a} = -\omega^2 r(\cos\varphi, \sin\varphi) = -\omega^2\vec{r}$: the acceleration points towards the centre and has magnitude $\omega^2 r$.

In **uniform circular motion** $\omega$ is constant, the period is $t_0 = 2\pi/\omega$ and the frequency is $\nu = 1/t_0$. In **uniformly accelerated circular motion** the equations are analogous to those of rectilinear motion: $\omega = \omega_0 + \alpha t$, $\varphi = \omega_0 t + \tfrac{1}{2}\alpha t^2$.

Watch out for two different meanings of the symbol: $\alpha$ for the angle of projection and $\alpha$ for the angular acceleration. It is always clear from the context which one is meant, but in your own notes you can distinguish them with a subscript.

**9. Relative motion.** Position, velocity and acceleration depend on the observer. **Galilean transformation.** Let the reference frame $S'$ move in a straight line (without rotation) with velocity $\vec{u}$ relative to the frame $S$, let the origins coincide at $t = 0$ and let $u$ be much smaller than the speed of light (time is the same in both frames). Then

$$\vec{r} = \vec{r}\,' + \vec{u}t, \qquad \vec{v} = \vec{v}\,' + \vec{u}, \qquad \vec{a} = \vec{a}\,' \quad (\text{for constant } \vec{u}).$$

Velocities add as vectors. A boat moving at $3.0\,\mathrm{m/s}$ relative to the water, perpendicular to a current of speed $4.0\,\mathrm{m/s}$, has a speed of $5.0\,\mathrm{m/s}$ relative to the bank. The acceleration is the same in both frames as long as $S'$ moves uniformly; that is why the same laws of motion hold in all such (inertial) frames.

**10. How to tackle a problem.** (1) Draw a sketch and choose the origin and the directions of the axes. (2) Write down the initial conditions: $\vec{r}_0$, $\vec{v}_0$. (3) Find out whether the acceleration is constant; if it is, use the constant-acceleration equations component by component, otherwise integrate. (4) Find the condition that determines the required instant (landing: $y = 0$; highest point: $v_y = 0$; meeting: equal positions). (5) Check the units and whether the result makes sense.

## Rešeni primeri

### Example 1 (easier)

The car Nejc has chosen accelerates uniformly from rest and reaches a speed of $100\,\mathrm{km/h}$ in $8.0\,\mathrm{s}$. What is its acceleration and what distance does it cover in doing so?

**Podatki:** $v_0 = 0$, $v = 100\,\mathrm{km/h}$, $t = 8.0\,\mathrm{s}$
**Iščemo:** the acceleration $a$ and the distance $s$

:::formula
$v = v_0 + at$, $s = v_0 t + \tfrac{1}{2}at^2$
:::

**Rešitev:**

1. We convert the speed to $\mathrm{m/s}$, because the time is in seconds: $v = 100\,\mathrm{km/h} = 100/3.6\,\mathrm{m/s} \approx 27.8\,\mathrm{m/s}$.
2. The acceleration is constant, so $v = v_0 + at$ gives $a = (v - v_0)/t = 27.8\,\mathrm{m/s} / 8.0\,\mathrm{s} \approx 3.47\,\mathrm{m/s^2}$ (calculated with the unrounded speed).
3. Since $v_0 = 0$, only the term with the acceleration remains: $s = \tfrac{1}{2}at^2 = \tfrac{1}{2} \cdot 3.47\,\mathrm{m/s^2} \cdot (8.0\,\mathrm{s})^2 \approx 111\,\mathrm{m}$.
4. Check using the average speed: $s = \tfrac{v_0 + v}{2}\,t = 13.9\,\mathrm{m/s} \cdot 8.0\,\mathrm{s} \approx 111\,\mathrm{m}$.
5. Answer: the acceleration is approximately $3.47\,\mathrm{m/s^2}$, and the car covers approximately $111\,\mathrm{m}$.

### Example 2

We throw a ball from horizontal ground with a speed of $20\,\mathrm{m/s}$ at an angle of $35^\circ$ to the horizontal. How long is the ball in the air, how high does it rise and how far away does it land? Neglect air resistance, $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $v_0 = 20\,\mathrm{m/s}$, $\alpha = 35^\circ$, the initial and final heights are equal, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the time of flight $t_{\text{flight}}$, the maximum height $h_{\max}$, the range $D$

:::formula
$v_x = v_0\cos\alpha$, $v_{0y} = v_0\sin\alpha$; $t_{\text{flight}} = \dfrac{2v_{0y}}{g}$, $h_{\max} = \dfrac{v_{0y}^2}{2g}$, $D = v_x\,t_{\text{flight}}$
:::

**Rešitev:**

1. The components of the motion are independent, so we resolve the initial velocity: $v_x = 20 \cdot \cos 35^\circ\,\mathrm{m/s} \approx 16.4\,\mathrm{m/s}$, $v_{0y} = 20 \cdot \sin 35^\circ\,\mathrm{m/s} \approx 11.5\,\mathrm{m/s}$.
2. The ball lands when $y = 0$ again: $v_{0y}t - \tfrac{1}{2}gt^2 = 0$, so $t_{\text{flight}} = 2v_{0y}/g = 2 \cdot 11.47 / 9.81\,\mathrm{s} \approx 2.34\,\mathrm{s}$.
3. At the highest point $v_y = 0$: $h_{\max} = v_{0y}^2/(2g) = 11.47^2 / (2 \cdot 9.81)\,\mathrm{m} \approx 6.71\,\mathrm{m}$.
4. Horizontally the motion is uniform: $D = v_x t_{\text{flight}} = 16.38\,\mathrm{m/s} \cdot 2.339\,\mathrm{s} \approx 38.3\,\mathrm{m}$.
5. Check: $D = v_0^2\sin 70^\circ / g = 400 \cdot 0.940 / 9.81\,\mathrm{m} \approx 38.3\,\mathrm{m}$.
6. Answer: the ball is in the air for approximately $2.34\,\mathrm{s}$, rises to a height of approximately $6.71\,\mathrm{m}$ and lands approximately $38.3\,\mathrm{m}$ away.

### Example 3 (harder)

A centrifuge rotor of radius $0.30\,\mathrm{m}$ starts to accelerate uniformly from rest and reaches an angular velocity of $20\,\mathrm{s^{-1}}$ in $4.0\,\mathrm{s}$. For a point on the rim, calculate the tangential, radial and total acceleration at the end of the acceleration, the number of revolutions the rotor makes in this time and the distance travelled by the point on the rim. At what time during the acceleration does the total acceleration make an angle of $45^\circ$ with the velocity?

**Podatki:** $r = 0.30\,\mathrm{m}$, $\omega_0 = 0$, $\omega = 20\,\mathrm{s^{-1}}$, $t = 4.0\,\mathrm{s}$, the angular acceleration is constant
**Iščemo:** $a_t$, $a_r$, $a$ at $t = 4.0\,\mathrm{s}$, the number of revolutions $N$, the distance $s$ and the time $t_1$ at which the angle between $\vec{a}$ and $\vec{v}$ is $45^\circ$

:::formula
$\alpha = \dfrac{\omega - \omega_0}{t}$, $a_t = \alpha r$, $a_r = \omega^2 r$, $a = \sqrt{a_t^2 + a_r^2}$, $\varphi = \tfrac{1}{2}\alpha t^2$, $N = \dfrac{\varphi}{2\pi}$, $s = r\varphi$; the angle is $45^\circ$ when $a_r = a_t$
:::

**Rešitev:**

1. The angular acceleration is constant, so $\alpha = 20\,\mathrm{s^{-1}} / 4.0\,\mathrm{s} = 5.0\,\mathrm{s^{-2}}$.
2. Tangential acceleration: $a_t = \alpha r = 5.0\,\mathrm{s^{-2}} \cdot 0.30\,\mathrm{m} = 1.5\,\mathrm{m/s^2}$. It is the same throughout the acceleration.
3. Radial acceleration at the end: $a_r = \omega^2 r = (20\,\mathrm{s^{-1}})^2 \cdot 0.30\,\mathrm{m} = 120\,\mathrm{m/s^2}$.
4. Total acceleration: $a = \sqrt{1.5^2 + 120^2}\,\mathrm{m/s^2} \approx 120\,\mathrm{m/s^2}$; the radial part strongly dominates.
5. Angle of rotation (the same equation as for rectilinear motion, only with angular quantities): $\varphi = \tfrac{1}{2} \cdot 5.0\,\mathrm{s^{-2}} \cdot (4.0\,\mathrm{s})^2 = 40\,\mathrm{rad}$.
6. The number of revolutions is $N = 40 / (2\pi) \approx 6.4$, and the distance travelled by the point on the rim is $s = r\varphi = 0.30\,\mathrm{m} \cdot 40 = 12\,\mathrm{m}$.
7. The velocity points in the direction of $\vec{e}_t$: $a_t$ lies along it and $a_r$ perpendicular to it, so the tangent of the angle between $\vec{a}$ and $\vec{v}$ is $a_r/a_t$. The angle is $45^\circ$ when $a_r = a_t$: $\omega^2 r = \alpha r$, so $\omega = \sqrt{\alpha} = \sqrt{5.0}\,\mathrm{s^{-1}} \approx 2.24\,\mathrm{s^{-1}}$.
8. The angular velocity increases as $\omega = \alpha t$, so $t_1 = \omega/\alpha = 2.236/5.0\,\mathrm{s} \approx 0.45\,\mathrm{s}$. Before that the tangential acceleration dominates, afterwards the radial one.
9. Answer: at the end $a_t = 1.5\,\mathrm{m/s^2}$, $a_r = 120\,\mathrm{m/s^2}$ and $a \approx 120\,\mathrm{m/s^2}$ (approximately $12\,g$); while accelerating, the rotor makes approximately $6.4$ revolutions and the point on the rim travels $12\,\mathrm{m}$. The angle between the acceleration and the velocity is $45^\circ$ at $t_1 \approx 0.45\,\mathrm{s}$.

### Example 4: your turn

A delivery drone carrying a parcel from an online shop flies horizontally at a speed of $10\,\mathrm{m/s}$ at a height of $20\,\mathrm{m}$ above a courtyard. How many metres before the target (horizontally) must it release the parcel so that it lands exactly on the target? With what speed does the parcel hit the ground? Neglect air resistance, $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $v_x = 10\,\mathrm{m/s}$, $v_{0y} = 0$, $h = 20\,\mathrm{m}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the horizontal distance $D$, the speed on landing $v$

:::formula
$h = \tfrac{1}{2}gt^2$, $D = v_x t$, $v_y = gt$, $v = \sqrt{v_x^2 + v_y^2}$
:::

**Rešitev:**

1. On release the parcel has the velocity of the drone, so $v_x = 10\,\mathrm{m/s}$ and $v_{0y} = 0$; horizontally it moves uniformly, vertically it falls freely.
2. The time of fall is determined by the vertical motion alone: $t = \sqrt{2h/g} = \sqrt{2 \cdot 20/9.81}\,\mathrm{s} \approx 2.02\,\mathrm{s}$.
3. Your turn: this time gives you the horizontal distance and the vertical velocity; combine them into $D$ and $v$, then open the solution:

:::premisli
What are $D$ and the speed of the parcel on landing?
---
$D = 10\,\mathrm{m/s} \cdot 2.02\,\mathrm{s} \approx 20.2\,\mathrm{m}$. The vertical velocity is $v_y = 9.81 \cdot 2.02\,\mathrm{m/s} \approx 19.8\,\mathrm{m/s}$, so $v = \sqrt{10^2 + 19.8^2}\,\mathrm{m/s} \approx 22.2\,\mathrm{m/s}$.
:::

## Pogoste napake

- **Confusing distance and displacement.** A runner who completes one lap of a stadium covers a distance of $400\,\mathrm{m}$, but has zero displacement. The average velocity (a vector) is therefore zero, but the average speed is not.
- **“At the highest point the velocity is zero.”** In projectile motion only the vertical component is zero; the horizontal one remains $v_0\cos\alpha$. At the highest point the acceleration is still $g$ downwards.
- **Uniform circular motion without acceleration.** The magnitude of the velocity is constant, but its direction changes, so $a_r = v^2/r \neq 0$.
- **Constant-acceleration formulas everywhere.** $x = x_0 + v_0 t + \tfrac{1}{2}at^2$ holds only for constant $a$. If the acceleration depends on time, you have to integrate.
- **Signs.** Choose the direction of the axes and stick to it. If the $y$ axis points upwards, the acceleration of free fall is $-g$.
- **Degrees and radians.** In $s = r\varphi$ and $v = \omega r$ the angle must be in radians. Convert revolutions per minute to angular velocity using $\omega = 2\pi \nu$, where $\nu$ is in revolutions per second (divide by $60$).
- **Kilometres per hour.** Before calculating, convert to $\mathrm{m/s}$: divide by $3.6$.

## Povzetek

- $\vec{v} = \mathrm{d}\vec{r}/\mathrm{d}t$ is tangential to the trajectory, $\vec{a} = \mathrm{d}\vec{v}/\mathrm{d}t$; conversely, we obtain position and velocity by integration with known initial conditions.
- Constant acceleration: $v = v_0 + at$, $x = x_0 + v_0t + \tfrac{1}{2}at^2$, $v^2 = v_0^2 + 2a\Delta x$.
- Curvilinear motion: the components are independent; $a_t = \mathrm{d}v/\mathrm{d}t$, $a_r = v^2/R$.
- Projectile motion: horizontally uniform, vertically accelerated with $-g$; $D = v_0^2\sin 2\alpha/g$, greatest at $45^\circ$.
- Circular motion: $\omega = \mathrm{d}\varphi/\mathrm{d}t$, $v = \omega r$, $a_t = \alpha r$, $a_r = \omega^2 r$, $t_0 = 2\pi/\omega$.

## Za izpit

You must be able to state:

- the definitions of displacement, distance, instantaneous velocity (as a limit) and acceleration, and the justification of why velocity is tangential to the trajectory;
- the derivation of the constant-acceleration equations by integration, including $v^2 = v_0^2 + 2a(x - x_0)$, and when you must not use them;
- the theorem on resolving the acceleration into tangential and radial parts, and the proof of $\vec{a} = -\omega^2\vec{r}$ for uniform circular motion;
- the derivation of the equation of the trajectory, the time of flight, the maximum height and the range of a projectile, and the proof that the range is greatest at $45^\circ$;
- the Galilean transformation with its conditions, and why the acceleration is the same in both frames.

### Task 1

From the edge of a flat roof at a height of $12\,\mathrm{m}$ we throw a ball with a speed of $15\,\mathrm{m/s}$ at an angle of $30^\circ$ above the horizontal. When and how far from the building does it hit the ground? With what speed and at what angle to the horizontal does it hit the ground? What are the tangential and radial accelerations and the radius of curvature of the trajectory at the highest point? Neglect air resistance, $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. We place the origin at the foot of the building below the point of projection, with the $y$ axis upwards: $y_0 = 12\,\mathrm{m}$, $v_x = 15\cos 30^\circ\,\mathrm{m/s} \approx 12.99\,\mathrm{m/s}$, $v_{0y} = 15\sin 30^\circ\,\mathrm{m/s} = 7.5\,\mathrm{m/s}$.
2. Landing is at $y = 0$: $12 + 7.5t - 4.905t^2 = 0$. The positive solution of the quadratic equation: $t = \dfrac{7.5 + \sqrt{7.5^2 + 4 \cdot 4.905 \cdot 12}}{2 \cdot 4.905}\,\mathrm{s} = \dfrac{7.5 + 17.08}{9.81}\,\mathrm{s} \approx 2.51\,\mathrm{s}$.
3. Horizontally the motion is uniform: $D = v_xt = 12.99 \cdot 2.505\,\mathrm{m} \approx 32.5\,\mathrm{m}$.
4. The vertical velocity on landing: $v_y = 7.5 - 9.81 \cdot 2.5055\,\mathrm{m/s} \approx -17.08\,\mathrm{m/s}$, so $v = \sqrt{12.99^2 + 17.08^2}\,\mathrm{m/s} \approx 21.5\,\mathrm{m/s}$. Check using $v^2 = v_0^2 + 2gh$: $\sqrt{225 + 2 \cdot 9.81 \cdot 12}\,\mathrm{m/s} \approx 21.5\,\mathrm{m/s}$. ✓
5. The angle below the horizontal: $\tan\beta = 17.08/12.99 \approx 1.315$, $\beta \approx 52.7^\circ$.
6. At the highest point $\vec{v}$ is horizontal and $\vec{g}$ is perpendicular to it: $a_t = 0$, $a_r = g = 9.81\,\mathrm{m/s^2}$.
7. From $a_r = v^2/R$ it follows that $R = v_x^2/g = 12.99^2/9.81\,\mathrm{m} \approx 17.2\,\mathrm{m}$.
8. Answer: after approximately $2.51\,\mathrm{s}$ the ball lands $32.5\,\mathrm{m}$ from the building, with a speed of $21.5\,\mathrm{m/s}$ at an angle of approximately $53^\circ$ below the horizontal; at the highest point all the acceleration is radial, and the radius of curvature of the trajectory is about $17\,\mathrm{m}$.

### Task 2

Give precise definitions of the instantaneous velocity and acceleration of a point particle. Prove that in uniform circular motion with radius $r$ and angular velocity $\omega$ the acceleration is directed towards the centre and has magnitude $\omega^2 r$. Justify whether a body can have (a) a constant speed and a non-zero acceleration, (b) zero velocity and a non-zero acceleration at some instant.

**Rešitev:**

1. Let $\vec{r}(t)$ be differentiable. The instantaneous velocity is $\vec{v}(t) = \lim_{\Delta t \to 0}[\vec{r}(t + \Delta t) - \vec{r}(t)]/\Delta t = \mathrm{d}\vec{r}/\mathrm{d}t$ and the acceleration is $\vec{a} = \mathrm{d}\vec{v}/\mathrm{d}t = \mathrm{d}^2\vec{r}/\mathrm{d}t^2$; both derivatives are taken component by component.
2. Circular motion: $\vec{r} = r(\cos\varphi, \sin\varphi)$ with $\varphi = \omega t$ and constant $r$, $\omega$.
3. We differentiate: $\vec{v} = \omega r(-\sin\varphi, \cos\varphi)$; $\vec{v}\cdot\vec{r} = 0$, so the velocity is tangential, and its magnitude is $\omega r$.
4. We differentiate once more: $\vec{a} = -\omega^2 r(\cos\varphi, \sin\varphi) = -\omega^2\vec{r}$. The acceleration is directed opposite to the position vector, that is, towards the centre, with magnitude $\omega^2 r = v^2/r$.
5. (a) Yes: in uniform circular motion $|\vec{v}| = \omega r$ is constant, but $\vec{a} \ne 0$, because the direction of the velocity changes. In general $\mathrm{d}(v^2)/\mathrm{d}t = 2\vec{v}\cdot\vec{a}$, so $v$ is constant if and only if $\vec{a}$ is perpendicular to $\vec{v}$ at all times.
6. (b) Yes: for a body thrown vertically, $v = 0$ at the highest point, while the acceleration is $g$ downwards; the velocity is momentarily zero, but its derivative is not.
7. Answer: in uniform circular motion $\vec{a} = -\omega^2\vec{r}$; both situations (a) and (b) are possible.

## Drugače: Na sliki

The trajectory of a projectile is a parabola. At each point draw the velocity vector as an arrow tangential to the trajectory:

:::risba graf
opis: The trajectory of a projectile is a parabola from the launch at the origin to the landing at the same height; the distance between them is the range D. At the origin the arrow of the initial velocity v₀ is drawn at an angle alpha to the horizontal, tangential to the trajectory. At the highest point, halfway along the range, the velocity arrow is horizontal: only the horizontal component remains.
x: -0,5 .. 9
y: -1,2 .. 3
enako: da
oznake: ne
f: x - x^2/8 | modra | 0 .. 8
puščica: 0; 0 -> 1,5; 1,5 | | | oranžna
napis: 1,6; 1,6 | v_0 | nad | oranžna
napis: 1,1; 0,35 | α
puščica: 4; 2 -> 5,5; 2 | v_x | nad | oranžna
točka: 4; 2
črta: 4; 0 -> 4; 2 | črtkano siva
puščica: 4; -0,8 -> 8; -0,8
puščica: 4; -0,8 -> 0; -0,8
napis: 4; -0,4 | D | sredina
podnapis: At the highest point only the horizontal component of the velocity remains; D is the range.
:::

The horizontal component of the arrow has the same length everywhere; the vertical one shortens uniformly, vanishes at the top and then grows downwards. The acceleration $\vec{g}$ is the same at every point: a short arrow vertically downwards.

For circular motion draw the circle, the velocity vector as a tangent and the radial acceleration as an arrow towards the centre. If the circular motion is speeding up, add the tangential acceleration in the direction of the velocity. The sum of the two arrows is the total acceleration, which no longer points exactly towards the centre.

In a $v(t)$ graph, uniformly accelerated motion is a straight line. The gradient is the acceleration, and the area of the triangle (or trapezium) under the line is the distance travelled.

## Drugače: Uporaba v stroki

**The laboratory centrifuge.** In protocols the condition is given as the “relative centrifugal force” (RCF), the ratio $\omega^2 r / g$, not in revolutions. At $3000$ revolutions per minute and $r = 10\,\mathrm{cm}$ we have $\omega = 2\pi \cdot 50\,\mathrm{s^{-1}} \approx 314\,\mathrm{s^{-1}}$ and $\omega^2 r \approx 9.9 \cdot 10^3\,\mathrm{m/s^2}$, approximately $1000\,g$. Since the RCF is proportional to $r$ and to the square of the rotation rate, when transferring a protocol from a rotor of radius $r_1$ to a rotor of smaller radius $r_2$ you must increase the rotation rate by a factor of $\sqrt{r_1/r_2}$.

**Particle tracking.** In live-cell microscopy and in flow measurement (PIV), velocity is calculated from successive images as $\Delta\vec{r}/\Delta t$, and acceleration from the second difference. Numerical differentiation amplifies noise: a position error $\delta$ gives a velocity error of order $\delta/\Delta t$, so the data are smoothed before differentiation.

**Safety distances in industry.** $\Delta x = v_0^2/(2|a|)$ is used to design the stopping of conveyor belts, lifts and robotic arms, as well as the safety distances of vehicles. The distance is proportional to the **square** of the speed: the braking distance of a vehicle at $100\,\mathrm{km/h}$ is approximately twice as long as at $70\,\mathrm{km/h}$ ($(100/70)^2 \approx 2.04$).

## Drugače: Korak za korakom s številkami

The motion of a particle is given by $\vec{r}(t) = (3.0\,\mathrm{m/s} \cdot t)\,\vec{i} + (4.0\,\mathrm{m/s} \cdot t - 1.0\,\mathrm{m/s^2} \cdot t^2)\,\vec{j}$. Where is the particle, how fast is it moving and what is its acceleration at $t = 1.0\,\mathrm{s}$?

1. **Position:** $x = 3.0\,\mathrm{m}$, $y = 4.0 - 1.0 = 3.0\,\mathrm{m}$.
2. **Velocity by components** (we differentiate): $v_x = 3.0\,\mathrm{m/s}$, $v_y = 4.0\,\mathrm{m/s} - 2.0\,\mathrm{m/s^2} \cdot t = 2.0\,\mathrm{m/s}$.
3. **Magnitude of the velocity:** $v = \sqrt{3.0^2 + 2.0^2}\,\mathrm{m/s} \approx 3.61\,\mathrm{m/s}$.
4. **Acceleration** (we differentiate once more): $a_x = 0$, $a_y = -2.0\,\mathrm{m/s^2}$. The acceleration is constant, so the trajectory is a parabola, just as in projectile motion.
5. **Highest point:** $v_y = 0$ at $t = 2.0\,\mathrm{s}$, when $y = 8.0 - 4.0 = 4.0\,\mathrm{m}$.
6. **Tangential acceleration at $t = 1.0\,\mathrm{s}$:** the projection of $\vec{a}$ onto the direction of $\vec{v}$: $a_t = \vec{a}\cdot\vec{v}/v = (-2.0 \cdot 2.0)/3.61\,\mathrm{m/s^2} \approx -1.11\,\mathrm{m/s^2}$; the particle is slowing down.

## Drugače: Bolj natančno

**Derivation of the constant-acceleration equations.** Integrating $\dot{v} = a$ gives $v(t) = v_0 + at$, and $\dot{x} = v$ gives $x(t) = x_0 + v_0 t + \tfrac{1}{2}at^2$. If we write $a = \frac{\mathrm{d}v}{\mathrm{d}t} = \frac{\mathrm{d}v}{\mathrm{d}x}\frac{\mathrm{d}x}{\mathrm{d}t} = v\frac{\mathrm{d}v}{\mathrm{d}x}$ and integrate with respect to $x$, we obtain $\tfrac{1}{2}(v^2 - v_0^2) = a(x - x_0)$.

**Resolving the acceleration.** Let $\vec{e}_t = \vec{v}/v$ be the unit tangent vector. We differentiate $\vec{v} = v\,\vec{e}_t$:

$$\vec{a} = \frac{\mathrm{d}v}{\mathrm{d}t}\,\vec{e}_t + v\,\frac{\mathrm{d}\vec{e}_t}{\mathrm{d}t}.$$

Since $|\vec{e}_t| = 1$, $\mathrm{d}\vec{e}_t/\mathrm{d}t$ is perpendicular to $\vec{e}_t$; its magnitude is $v/R$, where $R$ is the radius of curvature of the trajectory. Where the trajectory is curved, we thus obtain $\vec{a} = a_t\vec{e}_t + \frac{v^2}{R}\vec{e}_n$.

**Circular motion in polar coordinates.** For $\vec{r} = r(\cos\varphi, \sin\varphi)$ with constant $r$ and $\varphi(t)$ we differentiate: $\vec{v} = r\dot{\varphi}(-\sin\varphi, \cos\varphi)$ and $\vec{a} = r\ddot{\varphi}(-\sin\varphi, \cos\varphi) - r\dot{\varphi}^2(\cos\varphi, \sin\varphi)$. The first term is the tangential acceleration $\alpha r$, the second is the radial one $-\omega^2\vec{r}$.

**Range of a projectile.** From $y = x\tan\alpha - \frac{g x^2}{2v_0^2\cos^2\alpha}$ and $y = 0$ it follows that $D = \frac{2v_0^2\sin\alpha\cos\alpha}{g} = \frac{v_0^2\sin 2\alpha}{g}$. The derivative with respect to $\alpha$ is $\frac{2v_0^2\cos 2\alpha}{g}$, which is zero at $\alpha = 45^\circ$; there the range is greatest. With air resistance proportional to $v$ or $v^2$, the trajectory is no longer a parabola and the optimum angle is less than $45^\circ$.

## Preveri se

? A body moves in a straight line with $x(t) = 2.0\,\mathrm{m/s^3} \cdot t^3$. What is its acceleration at $t = 1.0\,\mathrm{s}$?
- $6.0\,\mathrm{m/s^2}$
~ This is the value of the velocity $\dot{x}$ at $t = 1.0\,\mathrm{s}$; for the acceleration you must differentiate once more.
+ $12\,\mathrm{m/s^2}$
- $2.0\,\mathrm{m/s^2}$
~ This is only the coefficient of $t^3$; you get the acceleration only by differentiating the position twice.
> $v = \dot{x} = 6.0\,\mathrm{m/s^3} \cdot t^2$, $a = \dot{v} = 12\,\mathrm{m/s^3} \cdot t$, which at $t = 1.0\,\mathrm{s}$ equals $12\,\mathrm{m/s^2}$. $6.0\,\mathrm{m/s^2}$ is the value of the velocity (in $\mathrm{m/s}$), not of the acceleration.

? What is the speed of a ball at the highest point of a throw with $v_0$ at an angle $\alpha$?
- Zero.
~ Only the vertical component is zero; the horizontal component does not change during the flight, because there is no horizontal acceleration.
- $v_0\sin\alpha$
~ This is the initial vertical component, which falls to exactly zero by the highest point.
+ $v_0\cos\alpha$
> At the highest point the vertical component is zero, while the horizontal one is equal to $v_0\cos\alpha$ all the time.

? For which pair of angles does a projectile launched from horizontal ground have the same range (without air resistance)?
+ $30^\circ$ and $60^\circ$
- $30^\circ$ and $45^\circ$
~ At $45^\circ$ the range is greatest and no other angle matches it; $\sin 60^\circ \neq \sin 90^\circ$.
- $20^\circ$ and $40^\circ$
~ The second angle is not twice the first but its complement to $90^\circ$; $\sin 40^\circ \neq \sin 80^\circ$.
> $D \propto \sin 2\alpha$ and $\sin 60^\circ = \sin 120^\circ$. Angles that add up to $90^\circ$ give the same range.

? A point on the rim of a wheel of radius $0.50\,\mathrm{m}$ rotates uniformly at $2.0$ revolutions per second. What is its radial acceleration?
- $6.3\,\mathrm{m/s^2}$
~ This is the rim speed $v = \omega r$ in $\mathrm{m/s}$; the radial acceleration is $\omega^2 r$.
- $2.0\,\mathrm{m/s^2}$
~ This is the frequency in revolutions per second; first calculate $\omega = 2\pi\nu$.
+ $79\,\mathrm{m/s^2}$
> $\omega = 2\pi \cdot 2.0\,\mathrm{s^{-1}} \approx 12.6\,\mathrm{s^{-1}}$, $a_r = \omega^2 r \approx 158 \cdot 0.50\,\mathrm{m/s^2} \approx 79\,\mathrm{m/s^2}$. $6.3\,\mathrm{m/s^2}$ is wrong, because this is the rim speed $v = \omega r$ in $\mathrm{m/s}$.

? A shopper walks from the entrance of a shop along all the aisles to the checkout. Two of the listed quantities of the shopper's motion are vectors, one is a scalar. Which is the odd one out?
- Displacement.
~ Displacement is the difference of the position vectors $\vec{r}(t_2) - \vec{r}(t_1)$ and has a direction: from the entrance towards the checkout.
+ Distance travelled.
- Acceleration.
~ Acceleration is the derivative of the velocity vector and has a direction, e.g. when turning around a shelf it points towards the centre of the turn.
> Distance is the length of the curve that the shopper walks along and has no direction; that is why it is always at least as large as the magnitude of the displacement.

:::simboli
\vec{r} | position vector (position of the body) | \vec{r}(t) = x(t)\,\vec{i} + y(t)\,\vec{j} + z(t)\,\vec{k} | m
\vec{r}_0 | initial position (position vector at t = 0) | | m
r | radius of the circle | | m
\vec{v} | velocity vector | \vec{v} = \frac{\mathrm{d}\vec{r}}{\mathrm{d}t} | m/s
\vec{v}_0 | initial velocity vector | | m/s
v | magnitude of the velocity (speed) | v = \frac{\mathrm{d}s}{\mathrm{d}t} | m/s | shown by the speedometer
v_0 | initial velocity | | m/s
v_x | horizontal component of the velocity | v_x = v_0\cos\alpha | m/s | constant in projectile motion
v_y | vertical component of the velocity | v_y = v_0\sin\alpha - gt | m/s
v_{0y} | vertical component of the initial velocity | v_{0y} = v_0\sin\alpha | m/s
\vec{a} | acceleration vector | \vec{a} = \frac{\mathrm{d}\vec{v}}{\mathrm{d}t} | m/s^2
a | acceleration in rectilinear motion | | m/s^2
a_t | tangential acceleration | a_t = \frac{\mathrm{d}v}{\mathrm{d}t} | m/s^2 | changes the magnitude of the velocity
a_r | radial acceleration | a_r = \frac{v^2}{R} | m/s^2 | in circular motion a_r = ω² r
R | radius of curvature of the trajectory | | m
t | time | | s
t_{\text{flight}} | time of flight | t_{\text{flight}} = \frac{2v_0\sin\alpha}{g} | s
x, y, z | position coordinates of the body | | m
\dot{x}, \dot{y}, \dot{z} | velocity components (derivatives of the coordinates with respect to time) | | m/s
x_0 | initial position | | m
\vec{i}, \vec{j}, \vec{k} | unit vectors in the directions of the x, y, z axes | | – | length 1, perpendicular to one another
\alpha | angle of projection to the horizontal | | ° | in circular motion the angular acceleration in s⁻²
g | acceleration due to gravity | | m/s^2 | 9{,}81 m/s²
h | height | | m
h_{\max} | maximum height of the projectile | h_{\max} = \frac{v_0^2\sin^2\alpha}{2g} | m
D | range | D = v_x\,t_{\text{flight}} | m | greatest at 45°
\vec{u} | velocity of frame S' relative to frame S | | m/s
\vec{e}_t | unit tangent vector | \vec{e}_t = \frac{\vec{v}}{v} | – | points in the direction of the velocity
\vec{e}_n | unit normal vector | | – | points towards the centre of curvature
s | distance travelled | | m | the length of the curve, not the magnitude of the displacement
\varphi | angle of rotation in circular motion | | rad
\omega | angular velocity | \omega = \frac{\mathrm{d}\varphi}{\mathrm{d}t} | s^{-1}
\omega_0 | initial angular velocity | | s^{-1}
N | number of revolutions | N = \frac{\varphi}{2\pi} | –
:::
