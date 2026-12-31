---
izvirnik: 4ae8486320b1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When you push a full shopping trolley around a shop at constant velocity, the sum of the forces on it is exactly zero. What is more, by the third law the trolley pushes you back with a force just as large as the one with which you push it forwards. So how does it move at all? Kinematics describes **how** a body moves; dynamics, with forces and Newton's three laws, tells us **why**. With them you can predict the motion of a grain of sand in a centrifuge, a car on a bend and a satellite in orbit.

At university we use Newton's laws in vector form and systematically: we draw all the forces, choose a coordinate system, write the equations component by component and solve them. We pay special attention to three forces that you meet everywhere:

- **friction**, which opposes sliding and at the same time makes walking, driving and braking possible,
- **forces in circular motion**, which keep a body on a curved path,
- **gravity**, which keeps the Moon near the Earth and the planets near the Sun.

## Razlaga

### A tempting wrong idea: motion needs a force

A trolley that you stop pushing soon comes to rest. So it seems that a force maintains motion, and following Aristotle this was taught for almost two thousand years. The mistake is that we forget about friction and drag: your force merely compensates for them, so that the sum of the forces is zero. On smooth ice the trolley would slide on with almost no pushing. A force does not maintain velocity, it **changes** it. This corrected picture is written down in Newton's laws.

**1. Newton's laws.**

- **First law (law of inertia).** There exist reference frames in which the following holds: if the sum of the forces on a body is zero, the body is at rest or moves uniformly in a straight line. Such frames are called **inertial**; every frame that moves uniformly in a straight line relative to an inertial frame is also inertial. For most laboratory experiments a frame fixed to the Earth is good enough.
- **Second law.** In an inertial frame the sum of all external forces on a body equals the time derivative of its momentum $\vec{G} = m\vec{v}$:

$$\sum \vec{F} = \frac{\mathrm{d}\vec{G}}{\mathrm{d}t} = m\vec{a} \quad (\text{for constant mass}).$$

  The unit of force is the newton: $1\,\mathrm{N} = 1\,\mathrm{kg\,m/s^2}$. The equation is a vector equation, so it holds for each component separately: $\sum F_x = ma_x$, $\sum F_y = ma_y$.
- **Third law (law of action and reaction).** If body $A$ acts on body $B$ with a force $\vec{F}_{AB}$, then $B$ acts on $A$ with a force $\vec{F}_{BA} = -\vec{F}_{AB}$ that lies along the same line. The forces act on **different** bodies, so they do not cancel in the equation of motion of one body.

:::premisli
The trolley pushes you back with the same force with which you push it forwards. Which forces decide whether the trolley accelerates, and which force accelerates **you** forwards?
---
The two forces act on different bodies, so they do not cancel. For the trolley, only the forces **on it** count: your force forwards and friction backwards; if yours is greater, the trolley accelerates. You move because the ground pushes you forwards through static friction under your soles; when you accelerate, this force is greater than the force of the trolley on you.
:::

**2. Solution procedure.** (1) Choose the body. (2) Draw a **free-body diagram** (all the forces that act **on** this body). (3) Choose the axes, preferably one in the direction of the acceleration. (4) Write the second law component by component. (5) Solve, and check the units and limiting cases.

### Forces we draw in the diagram

**3. Common forces.**

- **Weight** $\vec{F}_g = m\vec{g}$, $g \approx 9.81\,\mathrm{m/s^2}$ near the Earth's surface.
- **Normal force of the surface** $\vec{F}_N$ is perpendicular to the surface. It is not always equal to $mg$: on a slope $F_N = mg\cos\alpha$, and in a lift accelerating upwards $F_N = m(g + a)$.
- **Force of a rope** (tension) acts along the rope.
- **Force of a spring** $F = -kx$ (Hooke's law).

**4. Friction.** Friction acts parallel to the contact surface and opposes the (actual or impending) relative motion.

- **Static friction:** as long as the body does not slide, the static friction force is exactly as large as is needed for equilibrium, but at most $F_{l,\max} = k_l F_N$. So an inequality holds: $F_l \le k_l F_N$.
- **Kinetic friction (sliding friction):** when the body slides, $F_{fr} = k_t F_N$, approximately independent of the speed and of the size of the contact surface.

The coefficients $k_l$ and $k_t$ are dimensionless and depend on the pair of materials; usually $k_t < k_l$. That is why it is harder to get a wardrobe moving than to keep pushing it afterwards. **Proposition:** a body at rest on a slope of inclination $\alpha$ remains at rest if and only if $\tan\alpha \le k_l$. *Proof:* at rest the sum of the forces is zero, so along the slope $F_l = mg\sin\alpha$ and perpendicular to it $F_N = mg\cos\alpha$. The condition $F_l \le k_lF_N$ reads $mg\sin\alpha \le k_lmg\cos\alpha$, that is, $\tan\alpha \le k_l$; for $\tan\alpha > k_l$ the body starts to slide.

### Circular motion and gravity

**5. Forces in circular motion.** In uniform circular motion with radius $r$ and speed $v$ (angular velocity $\omega = v/r$) the direction of the velocity changes constantly. The body has a **radial (centripetal) acceleration** towards the centre:

$$a_r = \frac{v^2}{r} = \omega^2 r.$$

*Derivation:* the position is $\vec{r}(t) = r(\cos\omega t, \sin\omega t)$. Its derivative gives the velocity $\vec{v} = r\omega(-\sin\omega t, \cos\omega t)$, which is perpendicular to $\vec{r}$ and has length $v = \omega r$; the second derivative gives $\vec{a} = -r\omega^2(\cos\omega t, \sin\omega t) = -\omega^2\vec{r}$. The acceleration therefore points towards the centre and has magnitude $\omega^2 r = v^2/r$.

By the second law the sum of the forces in the radial direction must point towards the centre and equal $F_r = m v^2/r$.

:::premisli
A coin lies on a rotating turntable and goes round with it. Many people say that a “centrifugal force pulls it outwards”. Which force actually keeps it on the circle, and what happens when you spin the turntable faster?
---
The static friction between the coin and the turntable, directed towards the centre. The required force $m\omega^2 r$ increases with the square of the angular velocity; when it exceeds the maximum static friction $k_l mg$, the coin slips and flies off approximately along the tangent, not radially outwards.
:::

The radial force is not a new kind of force but a **role** played by some familiar force: the tension of the string when whirling a stone, the static friction between tyre and road on a bend, gravity for a satellite, the electric force for an electron in the classical model of the atom. If this force disappears, the body continues along the tangent. The “centrifugal force” appears only in a rotating (non-inertial) frame; in an inertial frame we do not write it.

**6. Gravity.** Newton's law of gravitation: let bodies with masses $m_1$ and $m_2$ be point-like or spherically symmetric, and let $r$ be the distance between their centres. Then they attract each other with the force

$$F = G\frac{m_1 m_2}{r^2}, \qquad G = 6.674 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}.$$

For spherically symmetric bodies this follows from the shell theorem: such a body attracts objects outside it as if all its mass were concentrated at its centre. Near the Earth's surface the weight (if we neglect the rotation of the Earth) is the gravitational force: $mg = G\frac{mM_Z}{R_Z^2}$, so $g = GM_Z/R_Z^2 \approx 9.8\,\mathrm{m/s^2}$. With height, $g$ decreases with the square of the distance from the centre. For a **circular orbit** of a satellite, gravity plays the role of the radial force:

$$G\frac{mM}{r^2} = m\frac{v^2}{r} \quad\Rightarrow\quad v = \sqrt{\frac{GM}{r}},$$

$$T^2 = \frac{4\pi^2}{GM}\,r^3.$$

The second equation follows from $T = 2\pi r/v$ and is Kepler's third law for circular orbits. The mass of the satellite cancels, so all bodies at the same height orbit at the same speed.

## Rešeni primeri

### Example 1 (easier)

We pull a crate of drinks of mass $10\,\mathrm{kg}$ along the horizontal floor of a shop's storeroom with a horizontal force of $50\,\mathrm{N}$. The coefficient of kinetic friction between the crate and the floor is $0.30$. What is the acceleration of the crate? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $m = 10\,\mathrm{kg}$, $F = 50\,\mathrm{N}$ (horizontal), $k_t = 0.30$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the acceleration $a$

:::formula
$F_N = mg$, $F_{fr} = k_t F_N$, $\sum F_x = F - F_{fr} = ma$
:::

**Rešitev:**

1. There is no vertical acceleration: $F_N = mg = 10\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} = 98.1\,\mathrm{N}$.
2. The crate slides, so kinetic friction applies: $F_{fr} = 0.30 \cdot 98.1\,\mathrm{N} \approx 29.4\,\mathrm{N}$.
3. Horizontally, friction points opposite to the pulling force: $ma = 50\,\mathrm{N} - 29.4\,\mathrm{N} = 20.6\,\mathrm{N}$.
4. $a = 20.6\,\mathrm{N} / 10\,\mathrm{kg} \approx 2.06\,\mathrm{m/s^2}$.
5. Answer: the crate moves with an acceleration of approximately $2.06\,\mathrm{m/s^2}$ in the direction of the pulling force.

### Example 2

A block of mass $5.0\,\mathrm{kg}$ is on a slope of inclination $30^\circ$. The coefficient of static friction is $0.25$ and the coefficient of kinetic friction is $0.20$. Does the block slide? If it does, what is its acceleration, and what speed does it reach after sliding $2.0\,\mathrm{m}$ from rest? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $m = 5.0\,\mathrm{kg}$, $\alpha = 30^\circ$, $k_l = 0.25$, $k_t = 0.20$, $s = 2.0\,\mathrm{m}$, $v_0 = 0$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** whether it slides, the acceleration $a$ and the speed $v$ after $2.0\,\mathrm{m}$

:::formula
It slides if $\tan\alpha > k_l$. Along the slope: $ma = mg\sin\alpha - k_t\,mg\cos\alpha$, so $a = g(\sin\alpha - k_t\cos\alpha)$; $v^2 = v_0^2 + 2as$
:::

**Rešitev:**

1. $\tan 30^\circ \approx 0.577 > 0.25$, so static friction cannot hold the block: it slides.
2. The component of the weight along the slope pulls the block downwards: $mg\sin\alpha = 5.0 \cdot 9.81 \cdot 0.5\,\mathrm{N} \approx 24.5\,\mathrm{N}$.
3. Perpendicular to the slope there is no acceleration, so the normal force is $F_N = mg\cos\alpha = 5.0 \cdot 9.81 \cdot 0.866\,\mathrm{N} \approx 42.5\,\mathrm{N}$; friction $F_{fr} = 0.20 \cdot 42.5\,\mathrm{N} \approx 8.50\,\mathrm{N}$.
4. Resultant along the slope: $24.5\,\mathrm{N} - 8.50\,\mathrm{N} \approx 16.0\,\mathrm{N}$, acceleration $a = 16.0\,\mathrm{N} / 5.0\,\mathrm{kg} \approx 3.21\,\mathrm{m/s^2}$ (with unrounded intermediate values).
5. The block starts from rest ($v_0 = 0$), so $v = \sqrt{2as} = \sqrt{2 \cdot 3.21\,\mathrm{m/s^2} \cdot 2.0\,\mathrm{m}} \approx 3.58\,\mathrm{m/s}$.
6. Answer: the block slides with an acceleration of approximately $3.21\,\mathrm{m/s^2}$ and after $2.0\,\mathrm{m}$ reaches a speed of approximately $3.58\,\mathrm{m/s}$.

### Example 3 (harder)

A geostationary satellite orbits above the equator with a period equal to the time in which the Earth rotates once about its axis, $T = 86\,164\,\mathrm{s}$. What is the radius of its orbit, what is its height above the surface and what is its orbital speed? Up to what latitude is the satellite (on its own meridian) still above the horizon? The mass of the Earth is $5.972 \cdot 10^{24}\,\mathrm{kg}$, its radius is $6371\,\mathrm{km}$, $G = 6.674 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$.

**Podatki:** $T = 86\,164\,\mathrm{s}$, $M_Z = 5.972 \cdot 10^{24}\,\mathrm{kg}$, $R_Z = 6371\,\mathrm{km}$, $G = 6.674 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$
**Iščemo:** the orbital radius $r$, the height $h = r - R_Z$, the speed $v$, the greatest latitude $\varphi_{\max}$

:::formula
$G\dfrac{mM_Z}{r^2} = m\omega^2 r$, $\omega = \dfrac{2\pi}{T}$ $\Rightarrow$ $r = \sqrt[3]{\dfrac{GM_Z T^2}{4\pi^2}}$, $v = \dfrac{2\pi r}{T}$; $\cos\varphi_{\max} = \dfrac{R_Z}{r}$
:::

**Rešitev:**

1. Gravity is the only force and plays the role of the radial force; the mass of the satellite cancels.
2. $GM_Z = 6.674 \cdot 10^{-11} \cdot 5.972 \cdot 10^{24}\,\mathrm{m^3/s^2} \approx 3.986 \cdot 10^{14}\,\mathrm{m^3/s^2}$.
3. $r^3 = \dfrac{3.986 \cdot 10^{14} \cdot (86\,164)^2}{4\pi^2}\,\mathrm{m^3} \approx 7.496 \cdot 10^{22}\,\mathrm{m^3}$.
4. $r = \sqrt[3]{7.496 \cdot 10^{22}}\,\mathrm{m} \approx 4.216 \cdot 10^{7}\,\mathrm{m} \approx 42\,160\,\mathrm{km}$.
5. Height: $h = 42\,160\,\mathrm{km} - 6371\,\mathrm{km} \approx 35\,790\,\mathrm{km}$.
6. Speed: $v = \dfrac{2\pi \cdot 4.216 \cdot 10^7\,\mathrm{m}}{86\,164\,\mathrm{s}} \approx 3.07 \cdot 10^3\,\mathrm{m/s}$. Check: $\sqrt{GM_Z/r} = \sqrt{3.986 \cdot 10^{14} / 4.216 \cdot 10^7}\,\mathrm{m/s} \approx 3.07 \cdot 10^3\,\mathrm{m/s}$.
7. The satellite is exactly on the horizon when the line from the observer to the satellite is a tangent to the Earth, that is, perpendicular to the radius to the observer. In the right-angled triangle centre–observer–satellite, $\cos\varphi_{\max} = R_Z/r = 6371/42\,160 \approx 0.1511$.
8. $\varphi_{\max} = \arccos 0.1511 \approx 81.3^\circ$.
9. Answer: the orbit has a radius of approximately $42\,160\,\mathrm{km}$, and the satellite is approximately $35\,790\,\mathrm{km}$ above the surface and moves at a speed of approximately $3.07\,\mathrm{km/s}$. On its meridian it can be seen up to a latitude of about $81^\circ$, which is why geostationary satellites do not cover the polar regions.

### Example 4: your turn

A carton of milk of mass $1.0\,\mathrm{kg}$ lies on the conveyor belt at a checkout. The cashier starts the belt, which accelerates uniformly and reaches a speed of $0.40\,\mathrm{m/s}$ in $0.50\,\mathrm{s}$. The coefficient of static friction between the packaging and the belt is $0.35$. What static friction force acts on the carton, and does the carton slip on the belt? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $m = 1.0\,\mathrm{kg}$, $v_0 = 0$, $v = 0.40\,\mathrm{m/s}$, $\Delta t = 0.50\,\mathrm{s}$, $k_l = 0.35$, $g = 9.81\,\mathrm{m/s^2}$, the belt is horizontal
**Iščemo:** the required static friction force $F_l$, whether the carton slips, the greatest acceleration of the belt without slipping

:::formula
$a = \dfrac{\Delta v}{\Delta t}$, $F_l = ma$, $F_{l,\max} = k_l mg$
:::

**Rešitev:**

1. If the carton does not slip, it has the same acceleration as the belt: $a = 0.40\,\mathrm{m/s} / 0.50\,\mathrm{s} = 0.80\,\mathrm{m/s^2}$.
2. Static friction is the only horizontal force on the carton, so it must provide all the acceleration: $F_l = 1.0\,\mathrm{kg} \cdot 0.80\,\mathrm{m/s^2} = 0.80\,\mathrm{N}$.
3. There is no vertical acceleration, so $F_N = mg = 9.81\,\mathrm{N}$ and $F_{l,\max} = 0.35 \cdot 9.81\,\mathrm{N} \approx 3.43\,\mathrm{N}$.
4. Compare the forces and draw the conclusion yourself, then check:

:::premisli
Does the carton slip? What is the greatest acceleration of the belt at which the carton does not yet slip, and does it depend on the mass of the carton?
---
It does not slip, because the required force $0.80\,\mathrm{N}$ is less than the maximum static friction $3.43\,\mathrm{N}$. From $ma_{\max} = k_l mg$ we get $a_{\max} = k_l g \approx 3.43\,\mathrm{m/s^2}$; the mass cancels, so the same holds for a light and a heavy carton.
:::

## Pogoste napake

- **Motion needs a force.** A force does not maintain velocity, it changes it. In uniform motion the sum of the forces is zero; pushing merely balances friction.
- **$F_N = mg$ always.** On a slope $F_N = mg\cos\alpha$, and if we pull obliquely upwards or are in an accelerating lift, it is different again. Always calculate the normal force from the force balance perpendicular to the surface.
- **Static friction equal to $k_l F_N$ even at rest.** $k_l F_N$ is only the **maximum** static friction force. If we push a wardrobe with $20\,\mathrm{N}$ and it does not move, the static friction force is $20\,\mathrm{N}$, not $k_l F_N$.
- **Centripetal or centrifugal force as an extra force in the diagram.** In a free-body diagram we draw only real forces (weight, rope, friction, gravity). Their radial resultant is $mv^2/r$. A body on a bend is not “pulled outwards”; when the force towards the centre gives way, the body continues along the tangent.
- **The third-law pair of forces cancels.** The forces $\vec{F}_{AB}$ and $\vec{F}_{BA}$ act on different bodies, so they cannot be in equilibrium on the same body.
- **Distance in gravitation measured from the surface.** In $G\frac{m_1 m_2}{r^2}$, $r$ is the distance between the centres, not the height above the ground. Convert distances to metres before using them with $G$, and for slopes check that your calculator is in degrees.

## Povzetek

- $\sum \vec{F} = \mathrm{d}\vec{G}/\mathrm{d}t = m\vec{a}$; the action and reaction forces act on different bodies.
- Procedure: body, free-body diagram, axes, equations by components, solution, check.
- Static friction: $F_l \le k_l F_N$; kinetic friction: $F_{fr} = k_t F_N$; on a slope a body slides when $\tan\alpha > k_l$.
- Circular motion: $a_r = v^2/r = \omega^2 r$, the radial resultant $F_r = mv^2/r$ points towards the centre.
- Gravity: $F = Gm_1m_2/r^2$; $g = GM/R^2$; circular orbit: $v = \sqrt{GM/r}$, $T^2 = 4\pi^2 r^3/(GM)$.

## Za izpit

You must be able to state:

- all three of Newton's laws precisely, with the definition of an inertial frame and the condition for the form $\sum\vec{F} = m\vec{a}$ (constant mass);
- the laws of static friction ($F_l \le k_lF_N$, an inequality) and kinetic friction, and the proof that a body on a slope stays at rest exactly when $\tan\alpha \le k_l$;
- the derivation of the radial acceleration $a_r = \omega^2 r = v^2/r$ from the position vector;
- the law of gravitation with its conditions (point-like or spherically symmetric bodies) and the derivations of $g = GM/R^2$, $v = \sqrt{GM/r}$ and Kepler's third law.

### Problem 1

A bend of radius $80\,\mathrm{m}$ on a racing circuit is banked at $15^\circ$ towards the centre. The coefficient of static friction between the tyres and the road is $0.60$, $g = 9.81\,\mathrm{m/s^2}$. (a) At what speed does a car go round the bend without the help of static friction? (b) Derive an expression for the maximum speed without skidding and calculate it. (c) Justify whether a car can stand still on the bend without sliding down.

**Rešitev:**

1. Forces: weight $mg$ downwards, normal force $F_N$ perpendicular to the road, static friction $F_l$ along the road. Axes: horizontal towards the centre (in the direction of the acceleration $v^2/r$) and vertical.
2. (a) Without static friction: vertically $F_N\cos\alpha = mg$, radially $F_N\sin\alpha = mv^2/r$. Dividing gives $\tan\alpha = v^2/(rg)$, $v = \sqrt{rg\tan\alpha} = \sqrt{80 \cdot 9.81 \cdot 0.2679}\,\mathrm{m/s} \approx 14.5\,\mathrm{m/s} \approx 52\,\mathrm{km/h}$.
3. (b) At a higher speed the car tends to move outwards, so static friction points down the road surface; at the maximum speed $F_l = k_lF_N$.
4. Vertically: $F_N\cos\alpha - k_lF_N\sin\alpha - mg = 0$, so $F_N = \dfrac{mg}{\cos\alpha - k_l\sin\alpha}$.
5. Radially: $F_N\sin\alpha + k_lF_N\cos\alpha = mv^2/r$, so $v_{\max}^2 = rg\,\dfrac{\sin\alpha + k_l\cos\alpha}{\cos\alpha - k_l\sin\alpha}$; the mass cancels. The expression holds if $\cos\alpha > k_l\sin\alpha$ (here $\cos\alpha - k_l\sin\alpha \approx 0.81$); otherwise the car does not skid outwards at any speed.
6. Numbers: $\dfrac{0.2588 + 0.60 \cdot 0.9659}{0.9659 - 0.60 \cdot 0.2588} = \dfrac{0.8383}{0.8106} \approx 1.034$, $v_{\max} = \sqrt{80 \cdot 9.81 \cdot 1.034}\,\mathrm{m/s} \approx 28.5\,\mathrm{m/s} \approx 103\,\mathrm{km/h}$.
7. (c) At $v = 0$ this is equilibrium on a slope: the car stays at rest exactly when $\tan\alpha \le k_l$. Since $\tan 15^\circ \approx 0.268 \le 0.60$, the car does not slide.
8. Answer: without static friction the car travels at about $52\,\mathrm{km/h}$, the maximum speed is $v_{\max} = \sqrt{rg(\sin\alpha + k_l\cos\alpha)/(\cos\alpha - k_l\sin\alpha)} \approx 103\,\mathrm{km/h}$, and a stationary car does not slide.

### Problem 2

State Newton's law of gravitation precisely, with its conditions, and from it derive the speed of a satellite in a circular orbit and Kepler's third law. Justify whether the speed and the period depend on the mass of the satellite. Calculate the speed and the period of a satellite at a height of $400\,\mathrm{km}$ ($GM_Z = 3.986 \cdot 10^{14}\,\mathrm{m^3/s^2}$, $R_Z = 6371\,\mathrm{km}$).

**Rešitev:**

1. Law: point-like or spherically symmetric bodies with masses $m_1$, $m_2$ and centres a distance $r$ apart attract each other with a force $F = Gm_1m_2/r^2$ along the line joining their centres.
2. In a circular orbit gravity is the only force on the satellite, so it plays the role of the radial force: $GmM/r^2 = mv^2/r$.
3. The mass of the satellite $m$ cancels: $v = \sqrt{GM/r}$. The speed and the period depend only on $M$ and $r$, not on the mass of the satellite (that is why everything in a space station floats together).
4. Period: $T = 2\pi r/v = 2\pi\sqrt{r^3/(GM)}$; squaring gives $T^2 = \dfrac{4\pi^2}{GM}\,r^3$ (Kepler's third law).
5. Orbital radius: $r = 6371\,\mathrm{km} + 400\,\mathrm{km} = 6.771 \cdot 10^6\,\mathrm{m}$ (the distance from the centre, not from the surface).
6. $v = \sqrt{3.986 \cdot 10^{14}/6.771 \cdot 10^6}\,\mathrm{m/s} \approx 7.67 \cdot 10^3\,\mathrm{m/s}$.
7. $T = 2\pi\sqrt{(6.771 \cdot 10^6)^3/3.986 \cdot 10^{14}}\,\mathrm{s} \approx 5545\,\mathrm{s} \approx 92.4\,\mathrm{min}$.
8. Answer: $v = \sqrt{GM/r} \approx 7.67\,\mathrm{km/s}$, $T \approx 92\,\mathrm{min}$; both quantities are independent of the mass of the satellite.

## Drugače: Na sliki

Free-body diagram for the block on the slope (Example 2):

:::risba skica
opis: A slope of inclination α = 30° descends to the right, with a block on it. Three forces are drawn to scale from the centre of the block: the weight F g = mg = 49 N vertically downwards, the normal force F N = 42.5 N perpendicular to the slope and upwards, and friction F tr = 8.5 N up along the slope. The components of the weight are drawn dashed: mg sin α = 24.5 N down along the slope and mg cos α = 42.5 N perpendicularly into the slope. An arrow above the slope shows the direction of motion down the slope.
območje: -0,5; -0,6 .. 13,5; 7,6
lik: 0; 6,93 -> 0; 0 -> 12; 0 | ozadje
črta: 0; 6,93 -> 12; 0 | debelo
črta: 0; 0 -> 12; 0
lik: 5,39; 3,81 -> 6,61; 3,11 -> 7,31; 4,33 -> 6,09; 5,03 | siva
puščica: 6,35; 4,07 -> 4,96; 1,67 | | | črtkano siva
napis: 4,8; 1,7 | mg cos α | levo | siva
puščica: 6,35; 4,07 -> 7,74; 3,27 | | | črtkano siva
napis: 7,9; 3,1 | mg sin α | desno | siva
puščica: 6,35; 4,07 -> 6,35; 0,87 | | | modra
napis: 6,1; 1 | F_g = mg | levo | modra
puščica: 6,35; 4,07 -> 7,74; 6,47 | | | zelena
napis: 7,9; 6,4 | F_N | desno | zelena
puščica: 6,35; 4,07 -> 5,87; 4,35 | | | rdeča
napis: 5,3; 5 | F_{fr} | nad levo | rdeča
puščica: 9,55; 4,42 -> 10,76; 3,72 | | | oranžna
napis: 10,2; 4,3 | direction of motion | nad | oranžna
napis: 10,6; 0,5 | α = 30° | levo
podnapis: The forces on the block from Example 2, drawn to scale.
:::

We resolve the weight into a component along the slope $mg\sin\alpha$ (which pulls the block downwards) and a component perpendicular to the slope $mg\cos\alpha$ (which presses the block against the surface). Perpendicular to the slope, $F_N$ and $mg\cos\alpha$ cancel; along the slope, $mg\sin\alpha$ and $F_{fr}$ do not cancel and give the acceleration.

For circular motion, imagine a stone on a string that you whirl above your head. The velocity is always tangential to the circle, while the force of the string points towards your hand. When you let go of the string, the stone flies off along the tangent, not radially outwards.

## Drugače: Uporaba v stroki

**The laboratory centrifuge.** A test tube rotates at $10\,000$ revolutions per minute at a radius of $10\,\mathrm{cm}$. The angular velocity is $\omega = 2\pi \cdot 10\,000 / 60\,\mathrm{s^{-1}} \approx 1047\,\mathrm{s^{-1}}$ and the radial acceleration $\omega^2 r \approx 1.1 \cdot 10^5\,\mathrm{m/s^2}$, which is about $11\,000\,g$. In protocols we therefore quote the relative centrifugal force (RCF), the ratio $\omega^2 r/g$, rather than the revolutions; it also depends on the radius of the rotor. Particles of higher density (cells, proteins) settle quickly in such a field.

**Weighing.** A balance measures the force of the support, not the mass. The acceleration due to gravity is about $9.78\,\mathrm{m/s^2}$ at the equator and $9.83\,\mathrm{m/s^2}$ at the poles, so analytical balances are calibrated with a weight at the place of use.

**Transport and friction.** On an inclined conveyor belt the load does not slip as long as $\tan\alpha \le k_l$; in the laboratory we measure the coefficient of static friction by tilting a plate until the sample slips. Since $k_t < k_l$, the ABS system continually releases the brakes so that the wheels do not skid, and in this way shortens the braking distance.

## Drugače: Korak za korakom s številkami

What is the maximum speed at which a car can still safely go round a horizontal bend of radius $50\,\mathrm{m}$ if the coefficient of static friction between the tyres and the dry road is $0.80$?

1. **Forces:** weight $mg$ downwards, normal force $F_N$ upwards, static friction $F_l$ horizontally towards the centre of the bend.
2. **Vertically:** $F_N = mg$.
3. **Radially:** static friction plays the role of the radial force: $F_l = mv^2/r$.
4. **Condition for not skidding:** $F_l \le k_l F_N$, so $mv^2/r \le k_l mg$.
5. **The mass cancels:** $v^2 \le k_l g r = 0.80 \cdot 9.81 \cdot 50\,\mathrm{m^2/s^2} = 392.4\,\mathrm{m^2/s^2}$.
6. **Maximum speed:** $v_{\max} = \sqrt{392.4}\,\mathrm{m/s} \approx 19.8\,\mathrm{m/s}$.
7. **In km/h:** $19.8 \cdot 3.6 \approx 71\,\mathrm{km/h}$.

On a wet road $k_l$ may be only about $0.4$; since $v_{\max} \propto \sqrt{k_l}$, the maximum speed decreases by a factor of $\sqrt{2}$, to approximately $50\,\mathrm{km/h}$.

## Drugače: Bolj natančno

**The second law with momentum.** The general form $\sum \vec{F} = \mathrm{d}\vec{G}/\mathrm{d}t$ is also useful for bodies of variable mass (a rocket, a conveyor belt onto which sand is falling) if we write it for the whole system, together with the ejected or added matter. From it follow the **impulse-momentum theorem** $\Delta\vec{G} = \int \vec{F}\,\mathrm{d}t$ (impulse) and, for a closed system without external forces, together with the third law, **conservation of momentum**: the internal forces cancel in pairs.

**Non-uniform circular motion.** The derivation in the Explanation holds for constant $\omega$; if the speed changes, a tangential acceleration $a_t = \mathrm{d}v/\mathrm{d}t$ is added to the radial acceleration $v^2/r$.

**Gravitation of spherical bodies.** The shell theorem was proved by Newton by integrating over thin spherical shells. The value $9.82\,\mathrm{m/s^2}$ given by the formula differs from the measured $9.81\,\mathrm{m/s^2}$ because of the rotation of the Earth and its flattening: at the equator part of the gravitational force is “used up” for the radial acceleration $\omega^2 R_Z \approx 0.034\,\mathrm{m/s^2}$.

**The friction model.** The laws $F_{fr} = k_t F_N$ and $F_l \le k_l F_N$ (Amontons-Coulomb) are empirical. Microscopically the surfaces touch only at the peaks of their roughness, and the true contact area is proportional to the normal force; that is why friction is approximately independent of the apparent area. For motion in fluids the drag depends on the speed ($F \propto v$ at low speeds, $F \propto v^2$ at high speeds), which leads to the differential equation $m\dot{v} = mg - bv$ with terminal velocity $v_\infty = mg/b$.

## Preveri se

? We push a wardrobe, for which the maximum static friction force is $30\,\mathrm{N}$, with a horizontal force of $20\,\mathrm{N}$ and it does not move. What is the static friction force?
- $30\,\mathrm{N}$
~ $k_l F_N$ is only the maximum possible static friction force; as long as the wardrobe is at rest, static friction is as large as is needed for equilibrium.
+ $20\,\mathrm{N}$
- $10\,\mathrm{N}$
~ You subtracted $30\,\mathrm{N} - 20\,\mathrm{N}$; static friction is not “what is left” up to the limit, it exactly balances the push.
> The wardrobe is at rest, so the sum of the forces is zero: static friction is exactly $20\,\mathrm{N}$ and opposite to the pushing force. $30\,\mathrm{N}$ is only the upper limit.

? A body of mass $0.20\,\mathrm{kg}$ moves at a speed of $3.0\,\mathrm{m/s}$ in a circle of radius $0.50\,\mathrm{m}$. What is the radial resultant of the forces?
- $1.2\,\mathrm{N}$
~ You did not square the speed: $0.20 \cdot 3.0/0.50 = 1.2$. The radial acceleration is $v^2/r$.
- $0.90\,\mathrm{N}$
~ You multiplied by the radius instead of dividing: $0.20 \cdot 9.0 \cdot 0.50 = 0.90$. A larger radius at the same speed means a smaller force.
+ $3.6\,\mathrm{N}$
> $F_r = mv^2/r = 0.20 \cdot 9.0 / 0.50\,\mathrm{N} = 3.6\,\mathrm{N}$. You get the answer $1.2\,\mathrm{N}$ if you do not square the speed.

? How does the gravitational force between two bodies change if the distance between their centres doubles?
- It decreases to one half.
~ You took the force to be inversely proportional to the distance; in the law of gravitation the denominator contains $r^2$.
+ It decreases to one quarter.
- It stays the same.
~ The masses indeed do not change, but the force also depends on the distance between the centres.
> The force is inversely proportional to the square of the distance: $1/2^2 = 1/4$.

? A person of mass $60\,\mathrm{kg}$ is standing in a lift that is accelerating upwards at $2.0\,\mathrm{m/s^2}$. What is the normal force of the floor on the person ($g = 9.81\,\mathrm{m/s^2}$)?
- $589\,\mathrm{N}$
~ This is the weight $mg$. The lift is accelerating, so the sum of the forces is not zero and $F_N$ must be greater than the weight.
- $469\,\mathrm{N}$
~ You subtracted the acceleration, as if the lift were accelerating downwards: $m(g - a)$.
+ $709\,\mathrm{N}$
> $F_N - mg = ma$, so $F_N = m(g + a) = 60 \cdot 11.81\,\mathrm{N} \approx 709\,\mathrm{N}$. $589\,\mathrm{N}$ is the weight, and $469\,\mathrm{N}$ would be the force for a downward acceleration.

? A shopping trolley that you are pushing moves in a straight line at constant speed across the shop floor. What does Newton's first law say about the forces on it?
- The sum of the forces on it points in the direction of motion, otherwise it would stop.
~ This is Aristotle's idea that motion is maintained by an unbalanced force. A force does not maintain velocity, it changes it; pushing merely balances friction.
- No force acts on it.
~ Forces do act (weight, normal force, pushing, friction), it is just that their sum is zero.
+ The sum of all the forces on it is zero.
> First law: a body moves uniformly in a straight line exactly when the sum of the forces on it is zero. The individual forces can be large, but they balance.

:::simboli
\vec{F} | force vector | \sum \vec{F} = m\vec{a} | N | sum of all external forces
F | magnitude of the force | | N | gravitational: F = G m₁m₂/r²; in the example, the pulling force
F_x | component of the force in the x direction | | N
F_N | normal force of the surface | | N | on a horizontal surface mg, on a slope mg cos α
F_{fr} | friction force (kinetic friction) | F_{fr} = k_t F_N | N
F_l | static friction force | | N | at most k_l F_N
F_{l,\max} | maximum static friction force | F_{l,\max} = k_l F_N | N
k_t | coefficient of kinetic friction | | – | usually less than k_l
k_l | coefficient of static friction | | – | a body slides when tan α > k_l
G | gravitational constant | | N\,m^2/kg^2 | 6.674 · 10⁻¹¹ N m²/kg²
\vec{G} | momentum | \vec{G} = m\vec{v} | kg\,m/s
m | mass of the body | | kg
m_1, m_2 | masses of the bodies that attract each other | | kg
M | mass of the central body (e.g. the Earth) | | kg
M_Z | mass of the Earth | | kg | 5.972 · 10²⁴ kg
\vec{a} | acceleration vector | | m/s^2
a | acceleration | | m/s^2
a_r | radial (centripetal) acceleration | a_r = \frac{v^2}{r} = \omega^2 r | m/s^2 | points towards the centre
v | speed | | m/s | in circular motion, the speed along the circle
v_0 | initial velocity | | m/s
r | radius of the circular motion (distance between the centres) | | m
\omega | angular velocity | \omega = \frac{2\pi}{T} | s^{-1}
T | period | | s
t | time | | s
g | acceleration due to gravity | | m/s^2 | 9.81 m/s² near the Earth's surface
\alpha | angle of inclination of the slope | | °
s | distance along the slope | | m
R_Z | radius of the Earth | | m | 6371 km
\varphi_{\max} | greatest latitude at which the satellite is above the horizon | \cos\varphi_{\max} = \frac{R_Z}{r} | °
v_{\max} | maximum speed on the bend | | m/s
h | height above the surface | h = r - R_Z | m
:::
