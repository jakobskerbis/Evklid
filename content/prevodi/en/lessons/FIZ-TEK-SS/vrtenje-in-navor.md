---
izvirnik: dbe6658e1ce1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A pianist lifts the lid of a grand piano. If she holds it at the very edge, it goes up almost by itself. If she tries with her fingers right next to the hinges, it hardly moves. The lid is the same, and so is its weight.

A guitarist is tuning a string. The tuning peg on the head of the guitar has a flat button that he can turn with two fingers. Without the button he would have to turn the bare metal shaft and would hardly tighten the string.

The two scenes seem far apart, but they hide the same idea. For rotation it is not only the size of the force that matters, but also **how far from the axis** and in which direction it acts. In competitions this idea hides in problems about levers, ladders, poles and wheels. If you master it, you can solve them with a single equation written about a cleverly chosen point.

## Razlaga

**1. A tempting idea: “only the force decides”.** A musical mobile is a light rod hanging on a string. A large bell hangs on the left side, a small one on the right. According to this idea the rod would tip to the left. But it does not if the small bell hangs far enough from the string. The force and its distance from the axis affect the rotation **together**.

We call this combined measure **torque** $M$. If a force acts perpendicular to the rod at a distance $d$ from the axis, it is

$$M = d \cdot F$$

The unit is the newton metre, $\mathrm{N\,m}$. It is not wise to write it as a joule, because torque is not work. Torque also has a direction of rotation. Let us agree that a torque that turns anticlockwise is positive and a clockwise torque is negative.

**2. What if the force is not perpendicular?** With a tuning peg, your finger often does not push exactly perpendicular to the button. Only the part of the force that is perpendicular to the button turns the peg. It is simpler to think of the line along which the force acts. We call this line the **line of action of the force**. The **lever arm** $d$ is the perpendicular distance from the axis to the line of action.

:::risba skica
opis: The button of the peg is a horizontal line segment from the axis O to the point of application at a distance r. At the point of application a force F acts at an angle phi of 30 degrees to the button. The line of action of the force is a dashed line. A dashed perpendicular line segment runs from the axis to the line of action: this is the lever arm d = r · sin phi, half of the length r.
območje: 0; 0 .. 8; 5
enota: 38
črta: 1; 3 -> 6; 3 | debelo
točka: 1; 3 | O | nad
napis: 3,5; 3 | r | nad
črta: 2,25; 0,835 -> 6; 3 | črtkano
puščica: 6; 3 -> 7,73; 4 | F | nad | oranžna
črta: 1; 3 -> 2,25; 0,835 | črtkano modra
pravikot: 2,25; 0,835 | 1; 3 | 6; 3
napis: 1,5; 1,9 | d | levo | modra
napis: 4,6; 2,62 | φ | sredina
:::

From the right-angled triangle in the drawing you read off $d = r \sin\varphi$. Here $r$ is the distance from the axis to the point of application, and $\varphi$ is the angle between the button and the force. So

$$M = r F \sin\varphi$$

At $\varphi = 90^\circ$ the lever arm is simply $r$. At $\varphi = 30^\circ$ the lever arm is half as long, and the torque is halved too.

:::premisli
You press on the button of the peg with a force pointing straight towards the axis. What is the torque? Make a prediction before you look.
---
Zero. The line of action of the force passes through the axis, so the lever arm is $d = 0$ (also $\sin 0^\circ = 0$). You only push the peg against its axis; you do not turn it.
:::

**3. A second tempting idea: “if the sum of the forces is zero, the body is at rest”.** Timpani are tuned with a T-shaped key. With one hand you push one arm forwards, with the other you push the other arm backwards, with an equally large force. The sum of the forces is zero, but the key still turns. Two equal and opposite forces on different lines of action are called a **couple**. A couple does not move a body along, but it turns it.

So a rigid body is at rest only if **both** conditions for equilibrium hold:

- the sum of all the forces is zero (the body does not move along),
- the sum of all the torques about any axis is zero (the body does not turn).

You choose the axis in the second condition yourself. Choose it through the point of application of a force that you do not know and are not looking for: this force then has no torque and drops out of the equation. The weight of the whole body acts at the **centre of mass**, for a uniform pole at its middle.

In the simulation “Torque and equilibrium” below, place a $4\,\mathrm{kg}$ weight at a distance of $2$ and find where you must put a $2\,\mathrm{kg}$ weight for the lever to settle. Observe the torques shown: in equilibrium the products $F_1 r_1$ and $F_2 r_2$ are equal.

**4. A third tempting idea: “equally heavy bodies are equally easy to rotate”.** Take a tambourine (a ring with jingles at its rim) and an equally heavy wooden disc of the same radius. The tambourine is harder to start rotating and harder to stop. For rotation it is not only the mass that matters, but also how far from the axis it is distributed.

This is measured by the **moment of inertia** $J$. For small pieces with masses $m_i$ at distances $r_i$ from the axis it is

$$J = \sum m_i r_i^2$$

The unit is $\mathrm{kg\,m^2}$. The distance is squared, so mass far from the axis counts much more than mass close to it. For simple uniform bodies of mass $m$ and radius $r$ (axis through the centre):

| Body | $J$ |
|---|---|
| thin hoop | $m r^2$ |
| solid cylinder or disc | $\frac{1}{2} m r^2$ |
| solid sphere | $\frac{2}{5} m r^2$ |
| thin rod of length $L$ | $\frac{1}{12} m L^2$ |

We describe rotation in a similar way to motion in a straight line. The **angular velocity** $\omega$ tells you how many radians the body turns through in a second. The **angular acceleration** $\alpha$ tells you how quickly $\omega$ changes.

| Straight-line motion | Rotation |
|---|---|
| force $F$ | torque $M$ |
| mass $m$ | moment of inertia $J$ |
| acceleration $a$ | angular acceleration $\alpha$ |
| $F = m a$ | $M = J \alpha$ |

So Newton's second law for rotation is

$$M = J \alpha$$

A rotating body also has rotational kinetic energy

$$W_{rot} = \frac{1}{2} J \omega^2$$

A body that rolls without slipping moves along and rotates at the same time. The speed of its centre and its angular velocity are then related: $v = \omega r$.

In the simulation “Rolling down a slope” below, release a sphere, a cylinder and a hoop at the same time. Observe which one reaches the bottom first and whether the order changes when you change the slope.

:::premisli
Why does the hoop reach the bottom last, although its weight pulls it just as much as a sphere of the same mass?
---
In rolling, the potential energy is divided between the energy of the straight-line motion and the energy of rotation. The hoop has all its mass at the rim, so its $J$ relative to $m r^2$ is the largest ($1$ against $\frac{2}{5}$ for the sphere). A larger share of the energy goes into rotation, less is left for the straight-line motion, and the hoop is slower. The mass and the radius cancel here.
:::

## Rešeni primeri

### Example 1: a tuning peg

A guitarist pushes the button of a peg with a force of $12\,\mathrm{N}$ at a distance of $3.0\,\mathrm{cm}$ from the axis. What is the torque if he pushes perpendicular to the button? What is it if the force makes an angle of $30^\circ$ with the button?

**Podatki:** $F = 12\,\mathrm{N}$, $r = 3.0\,\mathrm{cm}$, $\varphi_1 = 90^\circ$, $\varphi_2 = 30^\circ$
**Iščemo:** the torques $M_1$ and $M_2$

:::formula
$M = r F \sin\varphi$
:::

**Rešitev:**

1. We convert to metres: $r = 0.030\,\mathrm{m}$.
2. At a right angle $\sin 90^\circ = 1$ and the lever arm is the whole of $r$: $M_1 = 0.030\,\mathrm{m} \cdot 12\,\mathrm{N} = 0.36\,\mathrm{N\,m}$.
3. At $30^\circ$, $\sin 30^\circ = 0.5$, so the lever arm halves: $M_2 = 0.36\,\mathrm{N\,m} \cdot 0.5 = 0.18\,\mathrm{N\,m}$.
4. Answer: a perpendicular push gives a torque of $0.36\,\mathrm{N\,m}$, a push at $30^\circ$ only $0.18\,\mathrm{N\,m}$.

### Example 2: a gong on a pole

A uniform pole with a length of $1.20\,\mathrm{m}$ and a mass of $3.0\,\mathrm{kg}$ lies horizontally on two stands at its ends. A gong with a mass of $9.0\,\mathrm{kg}$ hangs on the pole. It is $0.30\,\mathrm{m}$ from the left-hand end. With what force does the pole press on each stand? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $L = 1.20\,\mathrm{m}$, $m_2 = 3.0\,\mathrm{kg}$ (pole), $m_1 = 9.0\,\mathrm{kg}$ (gong), $x_1 = 0.30\,\mathrm{m}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the forces of the stands $F_L$ and $F_D$

:::formula
Torques about the left-hand end: $F_D L = m_1 g\,x_1 + m_2 g\,\dfrac{L}{2}$

Forces: $F_L = (m_1 + m_2) g - F_D$
:::

**Rešitev:**

1. The weights: gong $m_1 g = 9.0 \cdot 9.81 = 88.29\,\mathrm{N}$, pole $m_2 g = 3.0 \cdot 9.81 = 29.43\,\mathrm{N}$ at the centre of mass in the middle, $0.60\,\mathrm{m}$ from the left-hand end.
2. We place the axis at the left-hand end, because the unknown $F_L$ acts there and so drops out of the equation.
3. The torques of the weights: $88.29 \cdot 0.30 \approx 26.49\,\mathrm{N\,m}$ and $29.43 \cdot 0.60 \approx 17.66\,\mathrm{N\,m}$, together $26.49 + 17.66 = 44.15\,\mathrm{N\,m}$.
4. The torque of $F_D$ must be equally large: $F_D = \dfrac{44.15\,\mathrm{N\,m}}{1.20\,\mathrm{m}} \approx 36.8\,\mathrm{N}$.
5. The sum of the forces is zero: $F_L = 117.72\,\mathrm{N} - 36.79\,\mathrm{N} \approx 80.9\,\mathrm{N}$.
6. A check with the axis at the right-hand end: $F_L = \dfrac{88.29 \cdot 0.90 + 29.43 \cdot 0.60}{1.20} \approx 80.9\,\mathrm{N}$. It agrees.
7. Answer: the left stand carries $80.9\,\mathrm{N}$, the right one $36.8\,\mathrm{N}$. The left one carries more because the gong is closer to it.

### Example 3: a double bass against a wall

During a break a musician leans a double bass against a smooth wall (there is no friction with the wall). Treat the double bass as a uniform rod with a mass of $10\,\mathrm{kg}$ and a length of $1.8\,\mathrm{m}$ that makes an angle of $70^\circ$ with the floor. What must the coefficient of static friction between the floor and the double bass be at least, so that it does not slip?

**Podatki:** $m = 10\,\mathrm{kg}$, $L = 1.8\,\mathrm{m}$, $\beta = 70^\circ$, $g = 9.81\,\mathrm{m/s^2}$, wall without friction
**Iščemo:** the smallest coefficient of static friction $k_l$

:::formula
Torques about the point of contact with the floor: $N_s L \sin\beta = m g\,\dfrac{L}{2} \cos\beta$

Forces: $F_l = N_s$, $N_t = m g$, condition $k_l \ge \dfrac{F_l}{N_t}$
:::

**Rešitev:**

1. The forces: the weight $m g = 98.1\,\mathrm{N}$ at the centre of mass, the force of the wall $N_s$ perpendicular to the wall (horizontal), the floor upwards ($N_t$) and the static friction force $F_l$ horizontally towards the wall.
2. We place the axis at the point of contact with the floor. Two unknown forces act there, $N_t$ and $F_l$, and both drop out.
3. The lever arm of the force of the wall is the vertical distance $L \sin\beta$, and the lever arm of the weight is the horizontal distance $\frac{L}{2}\cos\beta$. From the torques it follows that $N_s = \dfrac{m g}{2\tan\beta}$; the length $L$ cancels.
4. With $\tan 70^\circ \approx 2.747$: $N_s = \dfrac{98.1\,\mathrm{N}}{5.494} \approx 17.9\,\mathrm{N}$.
5. Horizontally: $F_l = N_s \approx 17.9\,\mathrm{N}$. Vertically: $N_t = m g = 98.1\,\mathrm{N}$.
6. The static friction condition: $k_l \ge \dfrac{17.85}{98.1} \approx 0.18$.
7. Answer: the coefficient of static friction must be at least approximately $0.18$ (more precisely $0.182$). The length of the double bass has no effect. A more upright double bass (larger $\beta$) needs even less static friction.

### Example 4: now you – a turntable

The platter of a turntable is a uniform disc with a mass of $1.5\,\mathrm{kg}$ and a radius of $15\,\mathrm{cm}$. The motor acts on it with a constant torque of $0.050\,\mathrm{N\,m}$. In what time does the platter, starting from rest, reach $33\tfrac{1}{3}$ revolutions per minute? Ignore friction.

**Podatki:** $m = 1.5\,\mathrm{kg}$, $r = 0.15\,\mathrm{m}$, $M = 0.050\,\mathrm{N\,m}$, $n = 33\tfrac{1}{3}\,\mathrm{min^{-1}}$
**Iščemo:** the time $t$

:::formula
$J = \dfrac{1}{2} m r^2$, $\omega = 2\pi n$, $\alpha = \dfrac{M}{J}$, $t = \dfrac{\omega}{\alpha}$
:::

**Rešitev:**

1. The moment of inertia of the disc: $J = 0.5 \cdot 1.5 \cdot 0.0225 = 0.016875\,\mathrm{kg\,m^2}$.
2. The final angular velocity: $n = \frac{100}{3}\,\mathrm{min^{-1}}$, which is $0.5556$ revolutions per second, so $\omega = 2\pi \cdot 0.5556\,\mathrm{s^{-1}} \approx 3.49\,\mathrm{rad/s}$.
3. Calculate the angular acceleration and the time yourself, then check:

:::premisli
What are $\alpha = \dfrac{M}{J}$ and $t = \dfrac{\omega}{\alpha}$?
---
$\alpha = \dfrac{0.050}{0.016875} \approx 2.96\,\mathrm{rad/s^2}$, then $t = \dfrac{3.49}{2.96} \approx 1.18\,\mathrm{s}$. The platter reaches the right speed in just over a second.
:::

## Pogoste napake

- **“The heavier side always tips down.”** If you look only at the forces, you predict the wrong direction for a mobile or a lever. What counts is the product of the force and the lever arm. A small force on a long lever arm can balance a large force on a short one.
- **The lever arm is simply the distance to the point of application.** This is true only if the force is perpendicular. For a force at an angle, the lever arm is $d = r \sin\varphi$, the perpendicular distance to the line of action. For a force directed towards the axis, the torque is zero.
- **A zero sum of forces is enough for equilibrium.** A couple has a sum of zero, yet it turns the body. Always write both conditions: the sum of the forces and the sum of the torques.
- **The moment of inertia is simply the mass.** A hoop and a sphere of the same mass do not roll equally fast. What counts is how far from the axis the mass is: $J = \sum m_i r_i^2$.
- **Putting the length of the body into $J = m r^2$.** You must put in the distance from the axis and square it. For small balls at the ends of a rod rotating about its middle, this is half the length of the rod.

## Povzetek

- Torque: $M = r F \sin\varphi = d \cdot F$, the lever arm $d$ is the perpendicular distance from the axis to the line of action of the force. Unit $\mathrm{N\,m}$.
- A rigid body is at rest if the sum of the forces is zero and the sum of the torques about any axis is zero. Choose the axis through an unknown force that you are not looking for.
- The weight acts at the centre of mass; for a uniform pole, at its middle.
- Moment of inertia $J = \sum m_i r_i^2$ (hoop $m r^2$, cylinder $\frac{1}{2} m r^2$, sphere $\frac{2}{5} m r^2$).
- For rotation, $M = J \alpha$ and $W_{rot} = \frac{1}{2} J \omega^2$. In rolling, the body with the smaller $J/(m r^2)$ reaches the bottom first.

## Drugače: Kot zgodba

Tina is making a musical mobile for her younger sister. She hangs two bells on a light rod: the heavier one has a mass of $60\,\mathrm{g}$, the lighter one $20\,\mathrm{g}$. She ties the string exactly to the middle of the rod, and the mobile immediately tips towards the heavier bell.

“The heavier bell is just heavier,” thinks Tina and wants to buy two identical ones. Her brother suggests another solution: “Move the string.” Tina moves it towards the heavier bell. When the heavier bell is $10\,\mathrm{cm}$ from the string and the lighter one $30\,\mathrm{cm}$, the rod hangs horizontally.

Why exactly there? The heavier bell is three times as heavy but has a lever arm three times as short. The products are equal: $60 \cdot 10 = 20 \cdot 30$. The torques on the two sides are equally large and opposite, so the rod does not turn.

When the wind blows on the mobile, it rotates about the string. Tina notices that the mobile with bells at the ends of a long rod rotates slowly and lazily, while the same mobile with a shorter rod rotates briskly. This is the moment of inertia: mass far from the axis resists rotation.

## Drugače: Korak za korakom s številkami

A recipe for every equilibrium problem, shown on the pole from Example 2 but with the gong $0.80\,\mathrm{m}$ from the left-hand end:

1. **Draw all the forces** with their points of application: $F_L$ and $F_D$ upwards at the ends, $88.29\,\mathrm{N}$ at $0.80\,\mathrm{m}$; $29.43\,\mathrm{N}$ at $0.60\,\mathrm{m}$.
2. **Choose the axis** where there is an unknown that you are not looking for (the left-hand end).
3. **Write the torques** with their signs: $F_D$ turns anticlockwise ($+$), the weights clockwise ($-$).
4. **The sum of the torques is zero:** $F_D \cdot 1.20 = 88.29 \cdot 0.80 + 29.43 \cdot 0.60 = 70.63 + 17.66 = 88.29$, so $F_D = \dfrac{88.29}{1.20} \approx 73.6\,\mathrm{N}$.
5. **The sum of the forces is zero:** $F_L = 117.72 - 73.58 \approx 44.1\,\mathrm{N}$.
6. **Check that it makes sense:** the gong is now closer to the right stand, so the right one carries more. The sum $73.6 + 44.1 \approx 117.7\,\mathrm{N}$ is equal to the total weight.

## Preveri se

? A guitarist turns a peg on the head of a guitar. What is the **lever arm** of his force here?
- The length of the whole peg.
~ The length of the body is not the lever arm. What counts is the distance from the axis of rotation to the line of action of the force.
+ The perpendicular distance from the axis of the peg to the line along which the force of the finger acts.
- The distance from the finger to the string.
~ The string is not the axis of rotation. We always measure the lever arm from the axis about which the body rotates.
- The distance from the axis to the finger, regardless of the direction of the force.
~ This is true only for a perpendicular force. For a force at an angle the lever arm is $r \sin\varphi$, shorter than the distance to the finger.
> The lever arm is the perpendicular distance from the axis to the line of action of the force, $d = r \sin\varphi$. The torque is $M = d \cdot F$.

? Four bodies of the same mass and radius are released at the same time from the top of the same slope. Put them in order from the first to the last to reach the bottom.
1. a cube that slides without friction
2. a solid sphere that rolls
3. a solid cylinder that rolls
4. a thin hoop that rolls
> The cube does not rotate, so all the energy goes into straight-line motion. In rolling, part of it goes into rotation, and the larger $J/(m r^2)$ is, the larger this part: sphere $\frac{2}{5}$, cylinder $\frac{1}{2}$, hoop $1$.

? We move the gong from Example 2 closer to the right stand. What happens to the force of the left stand?
- It stays the same, because the gong has not changed.
~ The weight of the gong is the same, but its lever arm about the right stand has changed, so the forces of both stands change.
+ It decreases; the right stand takes over a larger share of the weight.
- It increases, because the gong is now farther from the left stand.
~ A longer lever arm about the left stand increases the torque of the gong about the left-hand end, which has to be balanced by the **right** stand. So the left one carries less.
> With the axis at the right-hand end: $F_L L = m_1 g\,(L - x_1) + m_2 g\,\frac{L}{2}$. As $x_1$ increases, $F_L$ decreases.

? Two bells hang on the light rod of a musical mobile, as shown in the drawing. The string is at the axis O. What must the mass $m$ be for the rod to hang horizontally?
:::risba skica
opis: A light horizontal rod hangs on a string at the axis O. On the left, 0.40 m from the axis, hangs a bell with a mass of 3.0 kg. On the right, 0.60 m from the axis, hangs a bell of unknown mass m.
območje: 0; 0 .. 12; 5
enota: 25
črta: 1; 3,5 -> 11; 3,5 | debelo
črta: 5; 3,5 -> 5; 4,8
točka: 5; 3,5 | O | pod
črta: 1; 3,5 -> 1; 2
pravokotnik: 0,4; 1 .. 1,6; 2 | oranžna
napis: 1; 0,5 | 3.0 kg | pod
črta: 11; 3,5 -> 11; 2
pravokotnik: 10,4; 1 .. 11,6; 2 | modra
napis: 11; 0,5 | m | pod
napis: 3; 3,5 | 0,40 m | nad
napis: 8; 3,5 | 0,60 m | nad
:::
= 2.0 kg | 0.05
~ 4.5 | You inverted the ratio of the lever arms. The bell on the longer lever arm must be lighter, not heavier.
~ 3 | Equal masses would be in equilibrium only with equal lever arms.
> $3.0\,\mathrm{kg} \cdot g \cdot 0.40\,\mathrm{m} = m \cdot g \cdot 0.60\,\mathrm{m}$, so $m = \dfrac{3.0 \cdot 0.40}{0.60} = 2.0\,\mathrm{kg}$.

? A drummer twirls a stick with small balls of mass $0.10\,\mathrm{kg}$ each at its ends. The stick is light, $0.40\,\mathrm{m}$ long and rotates about its middle. What is the moment of inertia?
+ $0.008\,\mathrm{kg\,m^2}$
- $0.032\,\mathrm{kg\,m^2}$
~ You put in the length of the stick, $0.40\,\mathrm{m}$. The distance of a ball from the axis is half of that, $0.20\,\mathrm{m}$.
- $0.04\,\mathrm{kg\,m^2}$
~ You forgot to square the distance: $J = \sum m_i r_i^2$, not $\sum m_i r_i$.
- $0.004\,\mathrm{kg\,m^2}$
~ You took only one ball into account. Each one contributes its own $m r^2$.
> $J = 2 \cdot 0.10\,\mathrm{kg} \cdot (0.20\,\mathrm{m})^2 = 0.008\,\mathrm{kg\,m^2}$.

<<RACUN
vrednost: 0.030*12 | 0.36
vrednost: 0.030*12*sin(30°) | 0.18
vrednost: 9.0*9.81 | 88.29
vrednost: 3.0*9.81 | 29.43
vrednost: (88.29*0.30+29.43*0.60)/1.20 | 36.79
vrednost: 9.0*9.81+3.0*9.81-36.79 | 80.93
vrednost: 10*9.81/(2*tan(70°)) | 17.85
vrednost: 1/(2*tan(70°)) | 0.182
vrednost: 0.5*1.5*0.15^2 | 0.016875
vrednost: 2*pi*(100/3)/60 | 3.491
vrednost: 0.050/0.016875 | 2.963
vrednost: 3.491/2.963 | 1.178
vrednost: (88.29*0.80+29.43*0.60)/1.20 | 73.575
vrednost: 117.72-73.575 | 44.145
vrednost: 3.0*0.40/0.60 | 2.0
vrednost: 2*0.10*0.20^2 | 0.008
>>

:::simboli
M | torque | M = r F \sin\varphi | N\,m | positive anticlockwise
d | lever arm | d = r \sin\varphi | m | the perpendicular distance from the axis to the line of action
F | force | | N
r | distance from the axis to the point of application (for bodies, the radius) | | m
\varphi | angle between the button and the force | | °
J | moment of inertia | J = \sum m_i r_i^2 | kg\,m^2
m_i | mass of the $i$-th piece of the body | | kg
r_i | distance of the $i$-th piece from the axis | | m
\alpha | angular acceleration | \alpha = \frac{M}{J} | rad/s^2
\omega | angular velocity | \omega = 2\pi n | rad/s
v | speed of the centre in rolling | v = \omega r | m/s
W_{rot} | rotational kinetic energy | W_{rot} = \frac{1}{2} J \omega^2 | J
F_L | force of the left stand | F_L = (m_1 + m_2) g - F_D | N
F_D | force of the right stand | | N
m_1 | mass of the gong | | kg
m_2 | mass of the pole | | kg
x_1 | distance of the gong from the left-hand end | | m
L | length of the pole or the double bass | | m
g | gravitational acceleration | | m/s^2 | $9.81\,\mathrm{m/s^2}$
m | mass of the body | | kg
N_s | force of the wall | N_s = \frac{m g}{2\tan\beta} | N | horizontal, the wall is smooth
N_t | force of the floor (perpendicular) | N_t = m g | N
F_l | static friction force | F_l = N_s | N
k_l | coefficient of static friction | | –
\beta | angle of the double bass with the floor | | °
n | rotational frequency | | min^{-1} | revolutions per minute; for $\omega = 2\pi n$ convert it to $\mathrm{s^{-1}}$
t | time | t = \frac{\omega}{\alpha} | s
:::
