---
izvirnik: 26165a9191e1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nurse Tina raises the head of the hospital bed for Mr Kos, who is having difficulty breathing. Half an hour later she finds he has slid down towards the foot of the bed. Her colleague Rok shrugs: “Well, Mr Kos is heavy. Heavy patients slide sooner, light ones stay put.” Tina has to decide how far she may raise the head of the bed and whether she has to position heavier patients differently.

In nursing, the “rule of 30” is often recommended: we raise the head of the bed to at most about $30^\circ$, say, unless the patient's condition (for example difficulty breathing) requires more. Such a limit reduces sliding and shear, in which the skin moves differently from the tissue beneath it.

Is Rok right? Try it at home. Put a salt shaker on a wooden chopping board and slowly raise the board at one end. The salt shaker stays put for a while, then suddenly slides. With a ruler, measure the height of the raised end ($h$) and the horizontal distance from the lower end to the point directly below the raised end ($d$). Repeat with a full and with an almost empty salt shaker: does the heavier one slide sooner, later or at the same inclination?

By the end of the lesson you will be able to calculate from $h$ and $d$ how “grippy” the board is, and to explain to Rok where he goes wrong.

## Razlaga

**A tempting thought.** Rok reasons like this: a heavier patient has a greater weight, so he is pulled more strongly down the bed, so he slides sooner. The first part is true. But he forgot that a heavier patient also presses harder on the bed. To find out what this means for friction, we first take measurements on a horizontal surface.

**First experiment: a pot on the worktop.** We put a pot on the kitchen worktop and pull it horizontally with a dynamometer. We gradually pour water into it so that, with its contents, it has a mass of $1$, $2$ and $3\,\mathrm{kg}$. The worktop pushes up on the pot with a force equal to the weight. When we deal with friction we call it the **normal force** $F_\mathrm{p}$: this is the force with which the surface and the body are pressed together. For each pot we write down two forces: the largest one at which the pot still stays put, and the force once it is sliding uniformly. In this experiment we calculate with the rounded value $g \approx 9.8\,\mathrm{m/s^2}$.

| $F_\mathrm{p}$ [N] | pot stays put up to [N] | while sliding [N] |
|---|---|---|
| $9.8$ | $3.9$ | $2.9$ |
| $19.6$ | $7.8$ | $5.9$ |
| $29.4$ | $11.8$ | $8.8$ |

Before you read on, find two patterns in the table.

**What we notice.** When the normal force doubles, both forces double too. The ratio is constant: in the middle column $\dfrac{3.9}{9.8} \approx 0.40$ in every row, in the right one about $0.30$. The second pattern: we always need more force to get the pot moving than to keep it sliding.

The graph below shows how the worktop responds when we slowly increase the pulling force $F$. The picture shows a pot with a mass of $2\,\mathrm{kg}$: up to $7.84\,\mathrm{N}$ (rounded to $7.8\,\mathrm{N}$ in the table) the horizontal force of the worktop is equal to yours, then it drops to $5.88\,\mathrm{N}$ ($5.9\,\mathrm{N}$ in the table) and stays there. In the app, move the mass slider and watch how both sections stretch proportionally, while the shape “ramp, drop, plateau” remains.

:::risba graf
opis: Graph of the horizontal force with which the worktop holds back the pot against the pulling force F. The mass of the pot is {m} kg. From zero to {3.92*m:.2} N the graph rises as the line y = F: the pot is at rest. At {3.92*m:.2} N it drops to {2.94*m:.2} N and stays horizontal: the pot slides.
x: 0 .. 15 | 3 | F (N)
y: 0 .. 15 | 3 | horizontal force of the worktop (N)
drsnik: m | 1 .. 3 | 0,5 | 2 | mass of the pot m in kilograms
črta: 0; 0 -> 3.92*m; 3.92*m | modra debelo
črta: 3.92*m; 3.92*m -> 3.92*m; 2.94*m | siva črtkano
črta: 3.92*m; 2.94*m -> 15; 2.94*m | rdeča debelo
napis: 0,3; 8 | static friction | desno | modra
puščica: 1,2; 7,2 -> 1,6; 1,6 | | | siva
napis: 12; 2.94*m | kinetic friction | pod | rdeča
točka: 3.92*m; 3.92*m | {3.92*m:.2} N | nad
podnapis: Mass m = {m} kg: static friction up to {3.92*m:.2} N, kinetic friction {2.94*m:.2} N
:::

One more experiment: we pull a full carton of milk once standing upright and once lying on its side. The face touching the worktop is now much larger, but the dynamometer shows about $2.1\,\mathrm{N}$ both times. **The size of the contact area has no effect.**

Why? No surface is perfectly smooth. Under a microscope it has tiny peaks, and the two bodies really touch only at these peaks. On a larger face the weight is spread over more peaks, so each one is compressed less and flattens less. The total area of real contact is therefore almost the same: it depends on the normal force, not on the size of the face.

:::premisli
You pull a pot with a mass of $3\,\mathrm{kg}$ with a force of $6\,\mathrm{N}$ and it still stays put. With what force does the worktop hold it back then? Make a prediction before you look.
---
With exactly $6\,\mathrm{N}$, not with $11.8\,\mathrm{N}$. The pot is at rest, so the resultant must be zero: the worktop returns exactly as much as you pull. $11.8\,\mathrm{N}$ is only the limit of what it can manage.
:::

**A name for the observation.** The force that holds a body back while it is at rest is **static friction** $F_\mathrm{l}$. It adjusts to your force, but only up to a maximum value:

$$F_\mathrm{l,max} = k_\mathrm{l}\,F_\mathrm{p}$$

The number $k_\mathrm{l}$ is the **coefficient of static friction**. It has no unit and depends on both substances and on the roughness of the surfaces. For the pot on the worktop it is $0.40$.

When the body slides, **kinetic friction** (sliding friction) acts. It is approximately constant, no matter how hard you pull or how fast the body slides:

$$F_\mathrm{fr} = k_\mathrm{fr}\,F_\mathrm{p}$$

The number $k_\mathrm{fr}$ is the **coefficient of kinetic friction**. Almost always $k_\mathrm{fr} < k_\mathrm{l}$, so “getting it moving” takes more than “keeping it moving”. Both forces act along the surface and oppose the (possible) sliding.

The coefficients vary a great deal. A healthy joint in the body has a coefficient of friction of about $0.005$, roughly as little as an ice skate on ice. The joint surface hardly rubs at all, so it wears down very slowly.

**Second experiment: the chopping board.** Let's return to the salt shaker. On a tilted board with inclination $\alpha$ we resolve the weight $F_\mathrm{g} = m\,g$ into two components, as in the resolution of forces. The angle between the weight and the perpendicular to the board is exactly the inclination $\alpha$, so the perpendicular component lies next to the angle (cosine):

- the **parallel component** down along the board, $F_\parallel = F_\mathrm{g}\sin\alpha$, which pulls the salt shaker along the board;
- the **perpendicular component** at right angles to the board, $F_\perp = F_\mathrm{g}\cos\alpha$, which presses it against the board. So on a slope $F_\mathrm{p} = F_\mathrm{g}\cos\alpha$, less than on a horizontal surface.

:::risba skica
opis: A slope with an inclination of 30 degrees, rising to the left, with a square block on it. From the centre of the block the weight Fg, 2 units long, points vertically down. It is resolved into a component down along the slope, 1 unit long, and a component perpendicularly into the slope, 1.73 units long; the dashed lines complete the parallelogram. The normal force Fp points perpendicularly out of the slope and is as long as the perpendicular component. The static friction Fl points up the slope at the contact and is as long as the component along the slope.
območje: -6,5; -0,5 .. 1; 5
enota: 36
črta: -6; 3,464 -> 0; 0 -> -6; 0 | siva
lik: -3,933; 2,271 -> -3,067; 1,771 -> -2,567; 2,637 -> -3,433; 3,137 | siva zaprto
črta: -2,384; 1,954 -> -3,25; 0,454 -> -4,116; 0,954 | siva črtkano
puščica: -3,25; 2,454 -> -3,25; 0,454 | | | modra
napis: -3,15; 0,5 | F_g | desno | modra
puščica: -3,25; 2,454 -> -2,384; 1,954 | | | oranžna
napis: -2,25; 2,2 | F_∥ | desno | oranžna
puščica: -3,25; 2,454 -> -4,116; 0,954 | | | oranžna
napis: -4,2; 0,95 | F_⊥ | levo | oranžna
puščica: -3,25; 2,454 -> -2,384; 3,954 | | | zelena
napis: -2,3; 3,95 | F_p | desno | zelena
puščica: -3,45; 2,13 -> -4,316; 2,63 | | | rdeča
napis: -4,4; 2,75 | F_l | nad levo | rdeča
napis: -1,25; 0,32 | α | sredina
napis: -3,48; 1,5 | α | sredina
podnapis: Inclination 30°: the component along the slope is half the weight, the perpendicular component 0.87 of the weight.
:::

In the picture the inclination is $30^\circ$. Because $\sin 30^\circ = 0.5$, the arrow $F_\parallel$ is half as long as $F_\mathrm{g}$; $F_\perp$ is $\cos 30^\circ \approx 0.87$ of the weight. The block is at rest, so the normal force balances $F_\perp$, and static friction balances $F_\parallel$. It can manage this only if $k_\mathrm{l} \ge \tan 30^\circ \approx 0.58$; the calculation below shows why it is the tangent.

Try it in the simulation “Friction on a slope” below: set the coefficient of static friction to $0.5$ and slowly increase the inclination. Write down the angle at which the block starts to slide. Then change the mass and repeat. Watch whether the angle changes.

The salt shaker stays put as long as static friction can cope: $F_\parallel \le k_\mathrm{l}\,F_\mathrm{p}$. At the limit $m\,g\sin\alpha = k_\mathrm{l}\,m\,g\cos\alpha$ holds. The mass and $g$ are on both sides, so they cancel out. We divide the equation by $\cos\alpha$ and use $\dfrac{\sin\alpha}{\cos\alpha} = \tan\alpha$. What remains is the **critical angle** $\alpha_\mathrm{m}$:

$$\tan\alpha_\mathrm{m} = k_\mathrm{l}$$

On the board $\tan\alpha = \dfrac{h}{d}$, so your measurement gives you the coefficient of static friction directly: $k_\mathrm{l} = \dfrac{h}{d}$.

The graph below shows both forces against the inclination. The solid blue curve is $F_\parallel = m\,g\sin\alpha$, which increases with inclination. The dashed orange one is the maximum static friction $k_\mathrm{l}\,m\,g\cos\alpha$, which decreases with inclination. The critical angle is where they intersect: to the left of it the body is at rest, to the right it slides. In the picture $m = 1\,\mathrm{kg}$ and $k_\mathrm{l} = 0.5$, and the intersection is at $26.6^\circ$. In the app, first move the mass slider: both curves stretch, but the intersection stays at the same angle. Then move $k_\mathrm{l}$: only this shifts the critical angle.

:::risba graf
opis: Graph of two forces against the inclination α from 0 to 60 degrees, for mass {m} kg and coefficient of static friction {k}. The rising blue curve is the component of the weight along the slope, the falling dashed orange curve is the maximum static friction. They intersect at the critical angle {arctan(k)*180/π:.1} degrees; to the left of it the body is at rest, to the right it slides.
x: 0 .. 60 | 10 | α (°)
y: 0 .. 24 | 4 | force (N)
drsnik: m | 1 .. 2 | 0,25 | 1 | mass m in kilograms
drsnik: k | 0,2 .. 1 | 0,05 | 0,5 | coefficient of static friction
f: 9.81*m*sin(x°) | modra
f: k*9.81*m*cos(x°) | oranžna črtkano
napis: 57; 9.81*m*sin(57°) | F_∥ | nad | modra
napis: 2; k*9.81*m + 0.8 | F_{l,max} | nad desno | oranžna
napis: arctan(k)*108/π; 22 | at rest | sredina
napis: arctan(k)*180/π + 1; 22 | slides | desno
črta: arctan(k)*180/π; 0 -> arctan(k)*180/π; 9.81*m*sin(arctan(k)) | siva črtkano
točka: arctan(k)*180/π; 9.81*m*sin(arctan(k)) | | nad
podnapis: m = {m} kg, coefficient of static friction {k}: critical angle {arctan(k)*180/π:.1}°
:::

:::premisli
A full salt shaker is three times as heavy as an empty one. How many times larger is its component $F_\parallel$, and how many times larger is its maximum static friction? So does it slide at a smaller, larger or the same inclination as the empty one?
---
At the same one. The full one is heavier, so it is pulled down more strongly, but it also presses harder against the board and the static friction is larger by the same factor. The mass cancels out in the condition, and only $\tan\alpha_\mathrm{m} = k_\mathrm{l}$ remains.
:::

So Rok was wrong. In a simple model, where the torso is a block on a tilted bed head, the downward pull and the maximum static friction are both proportional to the mass. Only the inclination and the coefficient of static friction between the clothing and the sheet decide whether the patient slides. The $30^\circ$ rule therefore applies equally to light and heavy patients. Tina now also knows why the limit helps: at $30^\circ$ we have $\tan 30^\circ \approx 0.58$, so in this model nobody slides for whom $k_\mathrm{l}$ between clothing and sheet is at least $0.58$. With a steeper bed head the grip has to be better.

**Once it is sliding.** If the slope is steeper than the critical angle, the body slides down. The resultant along the slope is $F_\mathrm{r} = F_\parallel - F_\mathrm{fr}$, and by Newton's second law the acceleration is $a = \dfrac{F_\mathrm{r}}{m}$.

**Drag.** Friction is not the only force that opposes motion. A body moving through air or water has to push the medium out of the way, so the medium acts on it with a **drag force** $F_\mathrm{u}$. It points opposite to the velocity of the body relative to the medium. It depends on three things:

- **on the speed:** at rest there is none, and it grows rapidly with increasing speed (whereas kinetic friction is almost independent of speed); in fast motion through air it grows approximately with the square of the speed, so twice the speed gives approximately four times the drag;
- **on the shape and size of the body:** the larger the cross-section perpendicular to the direction of motion, the larger the drag; an elongated, rounded (aerodynamic) shape reduces it;
- **on the medium:** at the same speed it is much larger in water than in air, because water has a much higher density.

**Terminal velocity.** A parachutist jumps from a plane. At the start the speed is small and the drag negligible, so the parachutist accelerates at almost $g$. As the speed grows, so does the drag. The resultant $F_\mathrm{g} - F_\mathrm{u}$ decreases, and with it the acceleration. When the drag becomes equal to the weight, the resultant is zero. From then on the parachutist falls at a constant **terminal velocity**; when falling freely with arms spread this is about $55\,\mathrm{m/s}$ (approximately $200\,\mathrm{km/h}$). When the parachute opens, the cross-section increases greatly. The drag is now greater than the weight, the resultant points upwards and the parachutist slows down. When the drag again equals the weight, the parachutist falls at a new, small terminal velocity of about $5\,\mathrm{m/s}$.

## Rešeni primeri

### Example 1: a board slides along a worktop

You push a wooden board with a mass of $1.2\,\mathrm{kg}$ along a stone worktop so that it slides. The coefficient of kinetic friction is $0.25$. What is the friction force?

**Podatki:** $m = 1.2\,\mathrm{kg}$, $k_\mathrm{fr} = 0.25$, $g = 9.81\,\mathrm{m/s^2}$, horizontal surface
**Iščemo:** friction force $F_\mathrm{fr}$

:::formula
$F_\mathrm{p} = m\,g$ (horizontal surface), $F_\mathrm{fr} = k_\mathrm{fr}\,F_\mathrm{p}$
:::

**Rešitev:**

1. On a horizontal worktop the normal force is equal to the weight: $F_\mathrm{p} = 1.2\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \approx 11.8\,\mathrm{N}$.
2. The board is sliding, so we use the coefficient of kinetic friction: $F_\mathrm{fr} = 0.25 \cdot 11.772\,\mathrm{N} \approx 2.9\,\mathrm{N}$.
3. Answer: the friction force is about $2.9\,\mathrm{N}$ and points opposite to the direction of sliding.

### Example 2: a nursing trolley with locked wheels

A nursing trolley with a mass of $40\,\mathrm{kg}$ has locked wheels, so it could only slide along the floor. Assume that the coefficient of static friction between the rubber of the wheels and the floor is $0.60$. Tina pushes it horizontally with a force of $150\,\mathrm{N}$. Does it move? What is the static friction? What force would get it moving?

**Podatki:** $m = 40\,\mathrm{kg}$, $k_\mathrm{l} = 0.60$, $F = 150\,\mathrm{N}$, $g = 9.81\,\mathrm{m/s^2}$, horizontal floor
**Iščemo:** whether it moves, $F_\mathrm{l}$, the smallest force that gets it moving

:::formula
$F_\mathrm{l,max} = k_\mathrm{l}\,F_\mathrm{p}$; the body is at rest if $F \le F_\mathrm{l,max}$, in which case $F_\mathrm{l} = F$
:::

**Rešitev:**

1. On a horizontal floor the normal force is equal to the weight: $F_\mathrm{p} = 40\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} = 392.4\,\mathrm{N}$.
2. Limit of static friction: $F_\mathrm{l,max} = 0.60 \cdot 392.4\,\mathrm{N} \approx 235\,\mathrm{N}$.
3. The push of $150\,\mathrm{N}$ is less than the limit, so the trolley stays where it is.
4. The trolley is at rest, so the resultant is zero: the static friction is $150\,\mathrm{N}$, not $235\,\mathrm{N}$.
5. Answer: it does not move; the floor holds it back with $150\,\mathrm{N}$. Only a force greater than about $235\,\mathrm{N}$ would get it moving.

### Example 3: the coefficient from the home experiment

In the home experiment from the beginning, the salt shaker started to slide when the end of the board was raised to $h = 18\,\mathrm{cm}$ and the horizontal distance to the lower end was $d = 36\,\mathrm{cm}$. What is the coefficient of static friction between the salt shaker and the board? Then you cover the board with a tea towel, with which the coefficient of static friction is $0.70$. At what height $h$ does the salt shaker slide now, if $d$ is again $36\,\mathrm{cm}$?

**Podatki:** $h = 18\,\mathrm{cm}$, $d = 36\,\mathrm{cm}$, the salt shaker slides at the limit of static friction; with the tea towel $k_\mathrm{l}' = 0.70$
**Iščemo:** $k_\mathrm{l}$, critical angle $\alpha_\mathrm{m}$ and new height $h'$

:::formula
$\tan\alpha_\mathrm{m} = k_\mathrm{l}$, on the board $\tan\alpha = \dfrac{h}{d}$
:::

**Rešitev:**

1. The problem asks the reverse: we are looking for the coefficient from the angle. At the limit $k_\mathrm{l} = \tan\alpha_\mathrm{m}$ holds.
2. We read the tangent from the board, and the units cancel: $\tan\alpha_\mathrm{m} = \dfrac{18}{36} = 0.5$, so $k_\mathrm{l} = 0.50$.
3. The angle: $\alpha_\mathrm{m} \approx 26.6^\circ$ (the $\tan^{-1}$ key on your calculator).
4. With the tea towel the limit is at $\tan\alpha_\mathrm{m}' = 0.70$. Because $d$ is the same, from $\dfrac{h'}{d} = 0.70$ it follows that $h' = 0.70 \cdot 36\,\mathrm{cm} \approx 25\,\mathrm{cm}$ (an angle of about $35^\circ$).
5. Answer: $k_\mathrm{l} = 0.50$ (sliding at about $27^\circ$); with the tea towel the end has to be raised to about $25\,\mathrm{cm}$ before the salt shaker slides.

### Example 4: now it's your turn

A cup with a mass of $0.25\,\mathrm{kg}$ slides along a tray tilted at $35^\circ$. The coefficient of kinetic friction is $0.40$. What is the acceleration of the cup?

**Podatki:** $m = 0.25\,\mathrm{kg}$, $\alpha = 35^\circ$, $k_\mathrm{fr} = 0.40$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** acceleration $a$

:::formula
$F_\parallel = m\,g\sin\alpha$, $F_\mathrm{p} = m\,g\cos\alpha$, $F_\mathrm{fr} = k_\mathrm{fr}\,F_\mathrm{p}$, $a = \dfrac{F_\parallel - F_\mathrm{fr}}{m}$
:::

**Rešitev:**

1. Weight: $F_\mathrm{g} = 0.25\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \approx 2.45\,\mathrm{N}$.
2. Parallel component: $F_\parallel = 2.4525\,\mathrm{N} \cdot \sin 35^\circ \approx 1.41\,\mathrm{N}$.
3. The normal force is equal in magnitude to the perpendicular component: $F_\mathrm{p} = 2.4525\,\mathrm{N} \cdot \cos 35^\circ \approx 2.01\,\mathrm{N}$.
4. Friction: $F_\mathrm{fr} = 0.40 \cdot 2.009\,\mathrm{N} \approx 0.80\,\mathrm{N}$.
5. The last two steps, the resultant and the acceleration, are yours:

:::premisli
What are $F_\mathrm{r} = F_\parallel - F_\mathrm{fr}$ and $a = \dfrac{F_\mathrm{r}}{m}$?
---
$F_\mathrm{r} \approx 1.407\,\mathrm{N} - 0.804\,\mathrm{N} \approx 0.60\,\mathrm{N}$ and $a \approx \dfrac{0.60\,\mathrm{N}}{0.25\,\mathrm{kg}} \approx 2.4\,\mathrm{m/s^2}$ down along the tray.
:::

## Pogoste napake

- **“Static friction is always $k_\mathrm{l}F_\mathrm{p}$.”** That is only its maximum value. When you push the trolley with $150\,\mathrm{N}$ and it stays at rest, the static friction is $150\,\mathrm{N}$. Use the formula $k_\mathrm{l}F_\mathrm{p}$ only for the question “does it move?”.
- **Larger area, larger friction.** A carton on its side slides just like an upright one. Friction depends on the normal force and the type of surfaces, not on the size of the contact area.
- **On a slope the normal force is equal to the weight.** On a tilted board $F_\mathrm{p} = m\,g\cos\alpha$, which is less than $m\,g$. If you take $m\,g$, you get too much friction.
- **A heavier body slides sooner or later.** That is what Rok thought. The critical angle depends only on $k_\mathrm{l}$, because the mass cancels out. A heavier and a lighter salt shaker slide at the same inclination.
- **The coefficient is the force itself.** $k_\mathrm{fr} = 0.3$ is not $0.3\,\mathrm{N}$. The coefficient has no unit; you get a force only when you multiply it by the normal force in newtons.

## Povzetek

- The normal force $F_\mathrm{p}$ presses the body and the surface together; on a horizontal surface $F_\mathrm{p} = m\,g$, on a slope $F_\mathrm{p} = m\,g\cos\alpha$.
- Static friction: while the body is at rest, static friction is equal to the force trying to move it, at most $F_\mathrm{l,max} = k_\mathrm{l}\,F_\mathrm{p}$.
- Sliding: $F_\mathrm{fr} = k_\mathrm{fr}\,F_\mathrm{p}$, almost independent of the speed and the size of the contact area; usually $k_\mathrm{fr} < k_\mathrm{l}$.
- The coefficients have no unit; they depend on the pair of substances.
- On a slope: parallel component $F_\parallel = m\,g\sin\alpha$, perpendicular component $F_\perp = m\,g\cos\alpha$.
- A body on a slope slides when $\tan\alpha > k_\mathrm{l}$; the critical angle $\tan\alpha_\mathrm{m} = k_\mathrm{l}$ does not depend on the mass.
- When sliding down a slope: $F_\mathrm{r} = F_\parallel - F_\mathrm{fr}$, $a = \dfrac{F_\mathrm{r}}{m}$.
- **Drag** points opposite to the velocity and grows with speed; when it equals the weight during a fall, the body falls at a constant **terminal velocity**.

## Drugače: Korak za korakom s številkami

You always answer the question “does the body slide, and how fast does it accelerate?” in the same order. Example: a bowl with a mass of $2.0\,\mathrm{kg}$ on a board with an inclination of $30^\circ$, $k_\mathrm{l} = 0.50$, $k_\mathrm{fr} = 0.40$.

1. Weight: $F_\mathrm{g} = 2.0\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \approx 19.6\,\mathrm{N}$.
2. Resolve it. Along the board: $F_\parallel = 19.62\,\mathrm{N} \cdot \sin 30^\circ \approx 9.8\,\mathrm{N}$. Perpendicular: $F_\mathrm{p} = 19.62\,\mathrm{N} \cdot \cos 30^\circ \approx 17.0\,\mathrm{N}$.
3. Limit of static friction: $F_\mathrm{l,max} = 0.50 \cdot 16.99\,\mathrm{N} \approx 8.5\,\mathrm{N}$.
4. Compare: $9.8\,\mathrm{N} > 8.5\,\mathrm{N}$, so the bowl slides. (Quick check: $\tan 30^\circ \approx 0.58 > 0.50$.)
5. When it slides, kinetic friction applies: $F_\mathrm{fr} = 0.40 \cdot 16.99\,\mathrm{N} \approx 6.8\,\mathrm{N}$.
6. Resultant: $F_\mathrm{r} \approx 9.8\,\mathrm{N} - 6.8\,\mathrm{N} = 3.0\,\mathrm{N}$.
7. Acceleration: $a \approx \dfrac{3.0\,\mathrm{N}}{2.0\,\mathrm{kg}} = 1.5\,\mathrm{m/s^2}$.

And what about an inclination of $20^\circ$? Then $F_\parallel = 19.62\,\mathrm{N} \cdot \sin 20^\circ \approx 6.7\,\mathrm{N}$, while the limit of static friction is $0.50 \cdot 19.62\,\mathrm{N} \cdot \cos 20^\circ \approx 9.2\,\mathrm{N}$. Because $6.7\,\mathrm{N} < 9.2\,\mathrm{N}$, the bowl is at rest. The static friction is then $6.7\,\mathrm{N}$, not $9.2\,\mathrm{N}$, there is no acceleration, and steps 5 to 7 fall away.

## Drugače: Kot zgodba

Nika is tidying the kitchen and wants to move the cupboard with the pots by half a metre. She leans against it. Nothing. She leans harder. Still nothing, but the cupboard “returns” each of her pushes, exactly as much as she gives it. This is static friction: it quietly adjusts.

Then Nika pushes just a little harder and the cupboard suddenly gives way. Surprised, she almost falls forwards, because she now needs noticeably less force to keep the cupboard sliding. Static friction has given way and been replaced by the weaker kinetic friction.

Her brother advises her: “Take the pots out first.” Nika stacks them on the table and the cupboard moves with a noticeably smaller push. Less weight means a smaller normal force, so the maximum static friction and the kinetic friction are smaller too.

In the end she wonders whether it would help to tip the cupboard onto its back so that a larger face touches the floor. It would not: friction does not care about the size of the face, only about the normal force and what the floor and the cupboard are made of.

## Preveri se

? Three of the things listed affect the kinetic friction between a block and a surface, but one does not. Which is the odd one out?
- the normal force
~ The normal force does have an effect: with the pot, friction doubled when the normal force doubled.
- the type of substance of both surfaces
~ The type of substance does have an effect: that is why a joint has a coefficient of $0.005$ and a pot on a worktop $0.30$.
- the roughness of the surfaces
~ Roughness has an effect through the coefficient of friction; rougher surfaces catch on each other more.
+ the size of the contact area
> $F_\mathrm{fr} = k_\mathrm{fr}\,F_\mathrm{p}$: the coefficient depends on the pair of substances and the roughness, $F_\mathrm{p}$ on how strongly the bodies are pressed together. There is no area in the equation: a carton on its side slides just like an upright one.

? We pull a block on a horizontal table with an ever greater force $F$. The graph shows the force with which the table holds it back. The normal force is $30\,\mathrm{N}$. Read the required force from the graph and calculate the coefficient of static friction.
:::risba graf
opis: Graph of the force of the table against the pulling force F. From zero to 12 N the graph is a straight line where the force of the table is equal to the pulling force. At 12 N a dashed vertical line drops to 9 N, then the graph is horizontal at 9 N up to 18 N.
x: 0 .. 18 | 3 | F (N)
y: 0 .. 15 | 3 | force of the table (N)
črta: 0; 0 -> 12; 12 | modra debelo
črta: 12; 12 -> 12; 9 | siva črtkano
črta: 12; 9 -> 18; 9 | rdeča debelo
točka: 12; 12 | | nad
:::
= 0.40 | 0.01
~ 0.30 | You took the force from the horizontal part, which is kinetic friction. Static friction is the peak of the graph, $12\,\mathrm{N}$.
~ 2.5 | You have to divide the friction force by the normal force, not the other way round; the coefficient is usually less than $1$.
> The block starts to move at the peak of the graph, $F_\mathrm{l,max} = 12\,\mathrm{N}$, so $k_\mathrm{l} = \dfrac{12\,\mathrm{N}}{30\,\mathrm{N}} = 0.40$. The horizontal part at $9\,\mathrm{N}$ gives $k_\mathrm{fr} = 0.30$.

? Tina raises the head of the bed from $25^\circ$ to $40^\circ$ and Mr Kos starts to slide towards the foot of the bed. What is the cause?
+ The component of the weight along the bed has increased and the normal force has decreased, so the maximum static friction is no longer enough.
- At a greater inclination Mr Kos is heavier.
~ The weight $m\,g$ does not depend on the inclination; only the way it splits into components changes.
- At a greater inclination he touches the bed with a smaller area.
~ The size of the area does not affect friction.
- The coefficient of static friction decreases at a greater inclination.
~ The coefficient is a property of the pair of substances (clothing and sheet) and stays the same. It is the forces that change.
> $F_\parallel = m\,g\sin\alpha$ increases with inclination, $F_\mathrm{l,max} = k_\mathrm{l}\,m\,g\cos\alpha$ decreases. When $\tan\alpha > k_\mathrm{l}$, the body slides. So $k_\mathrm{l}$ is between $\tan 25^\circ \approx 0.47$ and $\tan 40^\circ \approx 0.84$.

? Tina tests a new anti-slip mat. She puts a folded pyjama top on it and slowly raises the mat at one end. The pyjama top slides when the end is raised to $h = 15\,\mathrm{cm}$ and the horizontal distance is $d = 25\,\mathrm{cm}$. Calculate the coefficient of static friction between the pyjama top and the mat.
= 0.60 | 0.01
~ 1.67 | You divided $d$ by $h$. The tangent of the inclination is the opposite side ($h$) over the adjacent side ($d$).
~ 0.51 | You calculated the sine, $h$ divided by the length of the board. At the limit $k_\mathrm{l} = \tan\alpha$, not $\sin\alpha$.
~ 31.0 | This is the critical angle in degrees. The coefficient is its tangent and has no unit.
> At the limit $k_\mathrm{l} = \tan\alpha_\mathrm{m} = \dfrac{h}{d} = \dfrac{15\,\mathrm{cm}}{25\,\mathrm{cm}} = 0.60$ holds. Because $0.60 > \tan 30^\circ \approx 0.58$, the pyjama top on this mat does not yet slide when the head of the bed is at $30^\circ$.

? An equipment bag with a mass of $10\,\mathrm{kg}$ slides down a plate with an inclination of $20^\circ$, $k_\mathrm{fr} = 0.30$. Maja calculates the acceleration like this:
1) $F_\mathrm{g} = 10 \cdot 9.81 = 98.1\,\mathrm{N}$;
2) $F_\parallel = 98.1\,\mathrm{N} \cdot \sin 20^\circ \approx 33.6\,\mathrm{N}$;
3) $F_\mathrm{fr} = 0.30 \cdot 98.1\,\mathrm{N} \approx 29.4\,\mathrm{N}$;
4) $a = \dfrac{33.6\,\mathrm{N} - 29.4\,\mathrm{N}}{10\,\mathrm{kg}} \approx 0.42\,\mathrm{m/s^2}$.
Which step is wrong?
- step 1
~ The weight is indeed $m\,g$, regardless of the inclination.
- step 2
~ Along the slope $F_\mathrm{g}\sin\alpha$ does indeed act: at an inclination of $0^\circ$ it would be zero, as it should be.
+ step 3
- step 4
~ The method in step 4 is correct, it just uses a wrong number from one of the previous steps.
> On a slope the normal force is not the weight: $F_\mathrm{p} = 98.1\,\mathrm{N} \cdot \cos 20^\circ \approx 92.2\,\mathrm{N}$, so $F_\mathrm{fr} \approx 27.7\,\mathrm{N}$ and $a \approx 0.59\,\mathrm{m/s^2}$.

? Put in order the steps for the problem “does a body on a slope slide, and with what acceleration”.
1. Draw a diagram with all the forces on the body.
2. Resolve the weight into a component along the slope and a component perpendicular to the slope.
3. Calculate the maximum static friction $k_\mathrm{l}\,F_\mathrm{p}$.
4. Compare $F_\parallel$ with the maximum static friction and decide whether the body slides.
5. If it slides, calculate the friction with $k_\mathrm{fr}$ and the resultant.
6. Calculate the acceleration $a = \dfrac{F_\mathrm{r}}{m}$ from the resultant.
> Without resolving you do not know $F_\mathrm{p}$, and without comparing you do not know whether to use static or kinetic friction. The acceleration comes last, because it needs the resultant.

? A parachutist is falling with a closed parachute and has already reached terminal velocity. What is true at this moment?
- The drag is less than the weight, otherwise the parachutist would stop.
~ Drag does not stop the parachutist: if the forces are equal in size, the resultant is zero and the velocity does not change. No force is needed for motion, only for a change of velocity.
- The acceleration is $g$, because the weight acts on the parachutist.
~ Air resistance also acts on the parachutist. The acceleration is almost $g$ only at the start, when the speed is still small.
+ The air resistance is equal in size to the weight, so the acceleration is zero.
- The drag is greater than the weight, because the speed is high.
~ If the drag were greater than the weight, the resultant would point upwards and the parachutist would slow down. This happens only when the parachute opens.
> Drag grows with speed. At terminal velocity $F_\mathrm{u} = F_\mathrm{g}$, the resultant and the acceleration are zero, so the parachutist falls at a constant velocity. When the parachute opens, the cross-section and with it the drag increase; the parachutist slows down to a new, smaller terminal velocity.

:::simboli
F_\mathrm{p} | normal force | F_\mathrm{p} = m\,g\cos\alpha | N | on a horizontal surface $F_\mathrm{p} = m\,g$
F_\mathrm{l} | static friction | | N | equal to the force trying to move the body
F_\mathrm{l,max} | maximum static friction | F_\mathrm{l,max} = k_\mathrm{l}\,F_\mathrm{p} | N
k_\mathrm{l} | coefficient of static friction | k_\mathrm{l} = \tan\alpha_\mathrm{m} | – | depends on the pair of substances
F_\mathrm{fr} | kinetic friction (sliding friction) | F_\mathrm{fr} = k_\mathrm{fr}\,F_\mathrm{p} | N
k_\mathrm{fr} | coefficient of kinetic friction | | – | usually smaller than $k_\mathrm{l}$
F_\mathrm{g} | weight | F_\mathrm{g} = m\,g | N
m | mass | | kg
g | gravitational acceleration | | m/s^2 | approximately $9.81\,\mathrm{m/s^2}$
\alpha | inclination of the slope (board) | | °
\alpha_\mathrm{m} | critical angle at which the body starts to slide | \tan\alpha_\mathrm{m} = k_\mathrm{l} | °
F_\parallel | parallel component of the weight | F_\parallel = F_\mathrm{g}\sin\alpha | N | down along the slope
F_\perp | perpendicular component of the weight | F_\perp = F_\mathrm{g}\cos\alpha | N | at right angles to the slope
h | height of the raised end of the board | | m | in the experiment in cm; in $h/d$ the units cancel
d | horizontal distance under the board | | m | in the experiment in cm; in $h/d$ the units cancel
F | the force with which you pull or push | | N
F_\mathrm{r} | resultant along the slope | F_\mathrm{r} = F_\parallel - F_\mathrm{fr} | N
a | acceleration | a = \frac{F_\mathrm{r}}{m} | m/s^2
F_\mathrm{u} | drag force of the medium (air, water) | | N | grows with speed; at terminal velocity in a fall $F_\mathrm{u} = F_\mathrm{g}$
:::

<<RACUN
vrednost: 0.25*1.2*9.81 | 2.943
vrednost: 0.6*40*9.81 | 235.44
vrednost: 18/36 | 0.5
vrednost: atan(0.5)*180/pi | 26.565
vrednost: 0.25*9.81*sin(35°) | 1.4067
vrednost: 0.25*9.81*cos(35°) | 2.0090
vrednost: (0.25*9.81*sin(35°)-0.4*0.25*9.81*cos(35°))/0.25 | 2.4124
vrednost: 2*9.81*sin(30°) | 9.81
vrednost: 2*9.81*cos(30°) | 16.9914
vrednost: 0.5*2*9.81*cos(30°) | 8.4957
vrednost: (2*9.81*sin(30°)-0.4*2*9.81*cos(30°))/2 | 1.5067
vrednost: 12/30 | 0.4
vrednost: tan(40°) | 0.8391
vrednost: 15/25 | 0.6
vrednost: 0.7*36 | 25.2
vrednost: atan(0.7)*180/pi | 34.992
vrednost: 2*9.81*sin(20°) | 6.7104
vrednost: 0.5*2*9.81*cos(20°) | 9.2184
vrednost: 98.1*cos(20°) | 92.184
vrednost: (98.1*sin(20°)-0.3*98.1*cos(20°))/10 | 0.5897
>>
