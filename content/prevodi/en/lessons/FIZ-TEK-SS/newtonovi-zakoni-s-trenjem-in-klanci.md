---
izvirnik: 121ecc1298a6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a road over a mountain pass, a road sign and the map warn you: “14% gradient”. At the roadside stands a parked car with its handbrake on. In winter, on an icy road, such a car could slowly slide downhill.

A few hours later you are on a ferry. You bring your suitcase up the sloping vehicle ramp and put it down for a moment. Does it stay put or slide away?

The two situations look different: a tonne of sheet metal on tarmac and fifteen kilograms of plastic on steel. In fact the same rule decides both, and mass does not appear in it at all. Only the steepness and the roughness of the contact matter. In competitions, almost every dynamics problem is put together from exactly these pieces: a slope, friction, a string and a pulley. If you can take them apart, you can solve even complicated systems.

## Razlaga

**A tempting shortcut.** Many people remember “the friction force is the coefficient times the weight”. Let us test it. A suitcase with a mass of $15\,\mathrm{kg}$ is at rest on a ramp with an inclination of $20^\circ$. The coefficient of static friction between the suitcase and the ramp is $0.50$.

:::premisli
How large is the static friction force holding the suitcase? According to the shortcut it would be $0.50 \cdot 15\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \approx 74\,\mathrm{N}$. Predict whether it really is that large.
---
It is not. The suitcase is at rest, so the sum of the forces is zero. Static friction only has to balance the part of the weight along the ramp: $15 \cdot 9.81 \cdot \sin 20^\circ \approx 50\,\mathrm{N}$. If static friction were $74\,\mathrm{N}$, the suitcase would accelerate up the ramp.
:::

The shortcut contains two mistakes. Let us correct them one by one.

**First correction: the normal force is not always the weight.** The **normal force** $F_\mathrm{N}$ is the force of the surface perpendicular to the contact surface. On a slope we get it by resolving the weight $F_\mathrm{g} = mg$ into two components: along the slope and perpendicular to it.

:::risba skica
opis: A block on a slope with an inclination of 25 degrees. The weight F g points vertically downwards. It is resolved into the component F g sin α down along the slope and the component F g cos α perpendicular into the slope. The normal force F N points perpendicularly out of the slope, and the friction force F tr points up along the slope, because the block is sliding down.
območje: -0,5; -0,8 .. 8,5; 4,6
enota: 32
lik: 0; 0 -> 8; 0 -> 8; 3,73 | siva | ozadje
lik: 2,90; 1,35 -> 4,35; 2,03 -> 3,97; 2,84 -> 2,52; 2,17 | modra | polno
napis: 1,1; 0,25 | α | desno
puščica: 3,44; 2,10 -> 3,44; -0,30 | F_g | desno | debelo
puščica: 3,44; 2,10 -> 2,52; 4,07 | F_N | levo | zelena
puščica: 3,44; 2,10 -> 4,26; 2,48 | F_{fr} | nad | rdeča
puščica: 3,44; 2,10 -> 2,52; 1,67 | F_g sin α | levo | črtkano
puščica: 3,44; 2,10 -> 4,35; 0,13 | F_g cos α | desno | črtkano
:::

The angle between the weight and the normal to the slope is equal to the inclination $\alpha$. So the component along the slope is $mg\sin\alpha$ and the perpendicular one is $mg\cos\alpha$. The block does not move perpendicular to the slope, so

$$F_\mathrm{N} = mg\cos\alpha$$

This is true only if no other force acts perpendicular to the slope. If you also press the block against the slope or it is pulled by a string at an angle, you calculate the normal force from the equilibrium of all the perpendicular forces.

**Second correction: static friction is as large as it needs to be.** The **static friction force** $F_\mathrm{l}$ acts between bodies that are in contact and not sliding against each other. It adapts to the situation but has an upper limit: $F_\mathrm{l} \le k_\mathrm{l} F_\mathrm{N}$, where $k_\mathrm{l}$ is the **coefficient of static friction**. When a body slides, a **kinetic friction force** acts, with size

$$F_\mathrm{fr} = k_\mathrm{fr} F_\mathrm{N}$$

Here $k_\mathrm{fr}$ is the **coefficient of kinetic friction**, usually slightly smaller than $k_\mathrm{l}$. Kinetic friction always opposes the *relative* motion of the surfaces in contact. For a block sliding up, it points down.

**When a body stays at rest on a slope.** Static friction can balance $mg\sin\alpha$ if $mg\sin\alpha \le k_\mathrm{l}\,mg\cos\alpha$. The mass cancels, and the condition that remains is

$$\tan\alpha \le k_\mathrm{l}$$

This is the secret of both situations from the introduction. A gradient of “14%” on a sign means $\tan\alpha = 0.14$: for every $100\,\mathrm{m}$ horizontally the road rises by $14\,\mathrm{m}$, so $\alpha \approx 8.0^\circ$. For rubber on dry tarmac $k_\mathrm{l}$ is about $0.8$, on ice only about $0.1$. On ice $0.14 > 0.1$, so a car with locked wheels slides, whether it is light or heavy.

**When a body slides.** We place the $x$-axis down along the slope. Along it, the component of the weight $mg\sin\alpha$ pulls down and kinetic friction $k_\mathrm{fr}\,mg\cos\alpha$ pulls up. Newton's second law, divided by $m$, gives

$$a = g\,(\sin\alpha - k_\mathrm{fr}\cos\alpha)$$

If the body slides *up* (for example, because we give it a push), kinetic friction points down and the deceleration is $g\,(\sin\alpha + k_\mathrm{fr}\cos\alpha)$. So the same slope has two different sizes of acceleration, depending on the direction of sliding.

In the simulation “Slope with friction” below, set the coefficient of static friction to $0.5$ and increase the inclination degree by degree. At $26^\circ$ the block is still at rest, at $27^\circ$ it slides, because $\tan 26.6^\circ \approx 0.5$. Then change the mass: the limiting angle stays the same.

**Strings and pulleys.** An **ideal string** has no mass and does not stretch. So the same **tension** $F_\mathrm{v}$ acts all along the string, and the bodies at its ends have accelerations of the same size. An **ideal pulley** (without mass and friction) only redirects the tension and does not change its size.

:::premisli
A mass hangs on a string that passes over a pulley to a block on a table. The system is moving, and the hanging mass is accelerating downwards. Is the tension greater than, equal to or less than the weight of the hanging mass? Why?
---
Less. The hanging mass accelerates downwards, so the resultant on it must be directed downwards: $m g - F_\mathrm{v} = m a > 0$. The tension would be equal to the weight only if the hanging mass were at rest or moving uniformly.
:::

A **movable pulley** hangs in a loop of string. Both parts of the string pull on it, with a total force of $2F_\mathrm{v}$. When you pull the free end of the string by $x$, the pulley rises by only $x/2$. So its acceleration is also half the acceleration of the free end. For a load of mass $m$ being raised on a movable pulley, we therefore have $2F_\mathrm{v} - mg = m \cdot \tfrac{a}{2}$, where $a$ is the acceleration of the free end. We call such a relation between accelerations a **constraint**. In competitions it is often the key to the problem.

**A procedure for every problem.**

| Step | What you do |
|---|---|
| 1 | Draw the forces on each body separately. |
| 2 | Set the axes along the slope and perpendicular to it. |
| 3 | Check whether the system moves, and in which direction. |
| 4 | Write $\sum F = ma$ for each body, and the constraint. |
| 5 | Check limiting cases, e.g. $k_\mathrm{fr} = 0$. |

Almost everyone skips step 3. But the direction of friction depends on the direction of motion, so you must not guess it before calculating.

## Rešeni primeri

### Example 1: a suitcase on a ramp

At an airport a suitcase with a mass of $18\,\mathrm{kg}$ is placed on a metal ramp with an inclination of $25^\circ$. The coefficient of static friction is $0.40$, the coefficient of kinetic friction $0.30$. Does the suitcase slide? If it does, with what acceleration?

**Podatki:** $m = 18\,\mathrm{kg}$, $\alpha = 25^\circ$, $k_\mathrm{l} = 0.40$, $k_\mathrm{fr} = 0.30$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** whether it slides, the acceleration $a$

:::formula
Condition for rest $\tan\alpha \le k_\mathrm{l}$; when sliding $a = g\,(\sin\alpha - k_\mathrm{fr}\cos\alpha)$
:::

**Rešitev:**

1. We compare: $\tan 25^\circ \approx 0.466$, which is more than $k_\mathrm{l} = 0.40$. Static friction cannot hold the suitcase, so it slides.
2. Components: $\sin 25^\circ \approx 0.4226$ and $\cos 25^\circ \approx 0.9063$.
3. Acceleration: $a = 9.81 \cdot (0.4226 - 0.30 \cdot 0.9063) \approx 1.48\,\mathrm{m/s^2}$. The mass does not appear, because both forces are proportional to it.
4. Answer: the suitcase slides with an acceleration of approximately $1.5\,\mathrm{m/s^2}$.

### Example 2: a goods cableway to a mountain hut

A hiking map shows a goods cableway beside a mountain hut. On a hillside with an inclination of $30^\circ$ lies a crate with a mass of $4.0\,\mathrm{kg}$. A string runs from the crate parallel to the hillside over a pulley at the top, and at its other end hangs a mass of $3.0\,\mathrm{kg}$. The coefficient of kinetic friction between the crate and the hillside is $0.20$. What are the acceleration and the tension?

**Podatki:** $m_1 = 4.0\,\mathrm{kg}$, $m_2 = 3.0\,\mathrm{kg}$, $\alpha = 30^\circ$, $k_\mathrm{fr} = 0.20$, $g = 9.81\,\mathrm{m/s^2}$; the string and the pulley are ideal
**Iščemo:** the acceleration $a$, the tension $F_\mathrm{v}$

:::formula
$m_2 g - F_\mathrm{v} = m_2 a$ and $F_\mathrm{v} - m_1 g\sin\alpha - k_\mathrm{fr} m_1 g\cos\alpha = m_1 a$
:::

**Rešitev:**

1. Direction: the hanging mass pulls with a force of $m_2 g = 29.43\,\mathrm{N}$. Along the hillside the crate is opposed by $m_1 g\sin\alpha = 19.62\,\mathrm{N}$ and friction $k_\mathrm{fr} m_1 g\cos\alpha \approx 6.80\,\mathrm{N}$, together $26.42\,\mathrm{N}$. The hanging mass is stronger, so the crate goes up and the friction on it points down.
2. We add the equations, and the tension cancels: $(m_1 + m_2)\,a = 29.43\,\mathrm{N} - 26.42\,\mathrm{N} = 3.01\,\mathrm{N}$.
3. $a = \dfrac{3.01\,\mathrm{N}}{7.0\,\mathrm{kg}} = 0.43\,\mathrm{m/s^2}$.
4. The tension from the equation for the hanging mass: $F_\mathrm{v} = m_2\,(g - a) = 3.0 \cdot (9.81 - 0.43) = 28.14\,\mathrm{N}$.
5. Check: the tension is less than the weight of the hanging mass, as it must be for a mass accelerating downwards.
6. Answer: the system accelerates at $0.43\,\mathrm{m/s^2}$, and the tension is approximately $28\,\mathrm{N}$.

**A competition extension.** For which hanging masses would the crate stay at rest if the coefficient of static friction is $k_\mathrm{l} = 0.25$? Static friction can point up the hillside (a light hanging mass, the crate would slide down) or down it (a heavy hanging mass, the crate would start moving up), so you get two limits: $m_1(\sin\alpha - k_\mathrm{l}\cos\alpha) \le m_2 \le m_1(\sin\alpha + k_\mathrm{l}\cos\alpha)$, that is, from $1.13\,\mathrm{kg}$ to $2.87\,\mathrm{kg}$. A hanging mass of $3.0\,\mathrm{kg}$ is above the upper limit, so the crate really does start moving up.

### Example 3: a skid mark on a mountain road

On a road marked on the map with a gradient of $12\,\%$, a car braked downhill with locked wheels. A police officer measures a skid mark $40\,\mathrm{m}$ long. The coefficient of kinetic friction between rubber and dry tarmac is $0.70$. At what speed did the car start braking?

**Podatki:** $\tan\alpha = 0.12$, $s = 40\,\mathrm{m}$, $k_\mathrm{fr} = 0.70$, $g = 9.81\,\mathrm{m/s^2}$, final speed $0$
**Iščemo:** the initial speed $v_0$

:::formula
Deceleration $a = g\,(k_\mathrm{fr}\cos\alpha - \sin\alpha)$, then $v_0^2 = 2as$
:::

**Rešitev:**

1. The angle from the gradient: $\alpha = \arctan 0.12 \approx 6.84^\circ$, so $\sin\alpha \approx 0.1191$ and $\cos\alpha \approx 0.9929$.
2. Friction points up and slows the car, while the component of the weight along the road drives it forward. The deceleration is the difference: $a = 9.81 \cdot (0.70 \cdot 0.9929 - 0.1191) \approx 5.65\,\mathrm{m/s^2}$.
3. The motion is uniformly decelerated until the car stops, so $v_0^2 = 2as$.
4. Calculate $v_0$ yourself and convert it to km/h.

:::premisli
What was the initial speed?
---
$v_0 = \sqrt{2 \cdot 5.65\,\mathrm{m/s^2} \cdot 40\,\mathrm{m}} \approx 21.3\,\mathrm{m/s} \approx 77\,\mathrm{km/h}$. On a level road the same skid mark would mean $\sqrt{2 \cdot 0.70 \cdot 9.81 \cdot 40} \approx 23.4\,\mathrm{m/s}$: a car stops more slowly when going downhill.
:::

## Pogoste napake

- **“Friction is always $k \cdot mg$.”** On a slope $F_\mathrm{N} = mg\cos\alpha$, not $mg$. Always calculate the normal force from the equilibrium perpendicular to the surface.
- **“Static friction is equal to $k_\mathrm{l} F_\mathrm{N}$.”** That is only the largest possible value. A body at rest gets exactly as much static friction as makes the sum of the forces zero.
- **“The tension is equal to the weight of the hanging mass.”** This is true only in equilibrium. When the hanging mass accelerates downwards, $F_\mathrm{v} = m(g - a)$, which is less.
- **“Friction always points up the slope.”** Friction opposes relative motion. For a body sliding up, it points down. So first determine the direction of motion.
- **“A heavier body slides sooner and faster.”** On a slope the mass cancels: the limiting angle and the acceleration are the same for all bodies with the same coefficient.

## Povzetek

- On a slope: $F_\mathrm{N} = mg\cos\alpha$, component of the weight along the slope $mg\sin\alpha$ (if there are no other perpendicular forces).
- Static friction: $F_\mathrm{l} \le k_\mathrm{l} F_\mathrm{N}$, its size is determined by equilibrium. Kinetic friction: $F_\mathrm{fr} = k_\mathrm{fr} F_\mathrm{N}$, opposite to the relative motion.
- A body on a slope is at rest if $\tan\alpha \le k_\mathrm{l}$; the mass does not matter. The gradient as a percentage is $100 \tan\alpha$.
- Sliding down: $a = g\,(\sin\alpha - k_\mathrm{fr}\cos\alpha)$; going up, the deceleration is $g\,(\sin\alpha + k_\mathrm{fr}\cos\alpha)$.
- Ideal string: the same force everywhere, equal accelerations at the ends. Movable pulley: force $2F_\mathrm{v}$, half the displacement and acceleration.
- Procedure: forces on each body, axes along the slope, first the direction of motion, then the equations and the constraint.

## Drugače: Kot zgodba

Ana, a traveller, stops at the pass. The map says “12%”, and in her backpack she has a thick guidebook and a thin notebook, both in the same kind of plastic cover. She puts them both on the same sloping stone slab.

“The book is heavier, so it will slide first,” she thinks. But neither of them slides. Ana raises one edge of the slab. At a certain inclination they both start moving at the same time.

Why? The heavier book pulls down more, but it also presses harder on the slab, so static friction holds it more strongly. Both grow equally fast with the mass. Only the ratio decides: when $\tan\alpha$ exceeds $k_\mathrm{l}$.

In the evening Ana lifts her backpack with a rope over a branch. When she gives it a jerk, the rope creaks: at that moment the tension is greater than the weight of the backpack, because it also has to accelerate it.

## Drugače: Korak za korakom s številkami

A block with a mass of $2.0\,\mathrm{kg}$ lies on a slope with $\alpha = 30^\circ$, $k_\mathrm{l} = 0.5$, $k_\mathrm{fr} = 0.4$.

1. Weight: $F_\mathrm{g} = 2.0 \cdot 9.81 = 19.62\,\mathrm{N}$.
2. Along the slope: $19.62 \cdot \sin 30^\circ = 19.62 \cdot 0.5 = 9.81\,\mathrm{N}$.
3. Perpendicular: $F_\mathrm{N} = 19.62 \cdot \cos 30^\circ \approx 19.62 \cdot 0.866 \approx 16.99\,\mathrm{N}$.
4. Maximum static friction: $0.5 \cdot 16.99 \approx 8.50\,\mathrm{N}$. This is less than $9.81\,\mathrm{N}$, so the block slides.
5. Friction while sliding: $0.4 \cdot 16.99 \approx 6.80\,\mathrm{N}$.
6. Resultant: $9.81 - 6.80 = 3.01\,\mathrm{N}$, acceleration $3.01 / 2.0 \approx 1.51\,\mathrm{m/s^2}$.

Check with the formula: $9.81 \cdot (0.5 - 0.4 \cdot 0.866) \approx 1.51\,\mathrm{m/s^2}$.

## Preveri se

? A suitcase is at rest on a ramp with an inclination of $\alpha$. The coefficient of static friction is $k_\mathrm{l}$. What is the static friction force on it?
- $k_\mathrm{l}\,mg\cos\alpha$
~ This is the largest possible static friction force. A suitcase at rest needs only enough to balance the component of the weight along the ramp.
+ $mg\sin\alpha$
- $k_\mathrm{l}\,mg$
~ The normal force on a ramp is not $mg$, and even this would be only the upper limit of static friction.
> The suitcase is at rest, so the sum of the forces along the ramp is zero: static friction is equal to $mg\sin\alpha$ and points up the ramp.

? Bodies are sliding down slopes. Put them in order from the largest to the smallest acceleration.
1. $\alpha = 30^\circ$, without friction
2. $\alpha = 45^\circ$, $k_\mathrm{fr} = 0.5$
3. $\alpha = 30^\circ$, $k_\mathrm{fr} = 0.2$
4. $\alpha = 20^\circ$, $k_\mathrm{fr} = 0.1$
> From $a = g\,(\sin\alpha - k_\mathrm{fr}\cos\alpha)$ you get $4.91$; $3.47$; $3.21$ and $2.43\,\mathrm{m/s^2}$. A steep slope with a lot of friction can be faster than a gentle one with little friction.

? A crate on a slope is connected by a string over a pulley to a hanging mass, and the system is sliding. What happens to the acceleration if we double both masses while the coefficient of friction stays the same?
- The acceleration doubles.
~ The forces double, but so does the mass they have to accelerate. The ratio stays the same.
- The acceleration halves.
~ A larger mass by itself does not reduce the acceleration if all the forces also increase in proportion.
+ The acceleration stays the same.
> All the forces (the weights, the normal force, friction) are proportional to the masses, so the factor of 2 in $a = \dfrac{F}{m_1 + m_2}$ cancels.

? A block with a mass of $2.0\,\mathrm{kg}$ lies on a horizontal table, $k_\mathrm{fr} = 0.25$. A string runs over a pulley at the edge of the table to a hanging mass of $1.0\,\mathrm{kg}$. What is the acceleration of the system in $\mathrm{m/s^2}$? Take $g = 9.81\,\mathrm{m/s^2}$.
= 1.64 m/s² | 0.02
~ 3.27 | You forgot about friction: $9.81 / 3$. The friction on the block is $0.25 \cdot 2.0 \cdot 9.81 \approx 4.91\,\mathrm{N}$.
~ 4.91 | You divided the resultant only by the hanging mass. Both bodies have to be accelerated, $3.0\,\mathrm{kg}$ in total.
> $a = \dfrac{m_2 g - k_\mathrm{fr} m_1 g}{m_1 + m_2} = \dfrac{9.81 - 4.905}{3.0} \approx 1.64\,\mathrm{m/s^2}$.

? Read off the height and the horizontal length of the slope from the drawing. A block slides down it, $k_\mathrm{fr} = 0.25$. What is the acceleration in $\mathrm{m/s^2}$? Take $g = 9.81\,\mathrm{m/s^2}$.
:::risba skica
opis: A right-angled triangle representing a slope. The horizontal side is 4 m long, the vertical one 3 m. A block lies on the sloping side.
območje: 0; 0 .. 6; 4,5
enota: 45
lik: 0,5; 0,5 -> 4,5; 0,5 -> 4,5; 3,5 | siva | ozadje
pravikot: 4,5; 0,5 | 0,5; 0,5 | 4,5; 3,5
lik: 2,30; 1,85 -> 2,94; 2,33 -> 2,64; 2,73 -> 2,00; 2,25 | modra | polno
napis: 2,5; 0,5 | 4 m | pod
napis: 4,5; 2 | 3 m | desno
:::
= 3.92 m/s² | 0.03
~ 5.89 | This is $g\sin\alpha$ without friction. Friction reduces the acceleration by $k_\mathrm{fr}\,g\cos\alpha$.
~ 7.85 | You added the friction. When the block slides down, friction points up and reduces the acceleration.
~ 6.38 | You swapped the sine and the cosine. The side opposite the angle of inclination is the height $3\,\mathrm{m}$.
> The hypotenuse is $5\,\mathrm{m}$, so $\sin\alpha = 0.6$ and $\cos\alpha = 0.8$. $a = 9.81 \cdot (0.6 - 0.25 \cdot 0.8) \approx 3.92\,\mathrm{m/s^2}$.

<<RACUN
vrednost: 15*9.81*sin(20°) | 50.33
vrednost: 0.5*15*9.81*cos(20°) | 69.14
vrednost: atan(0.14)*180/pi | 7.97
vrednost: tan(25°) | 0.466
vrednost: 9.81*(sin(25°)-0.3*cos(25°)) | 1.479
vrednost: 4*9.81*sin(30°)+0.2*4*9.81*cos(30°) | 26.42
vrednost: (3*9.81-4*9.81*sin(30°)-0.2*4*9.81*cos(30°))/7 | 0.4305
vrednost: 3*(9.81-0.4305) | 28.14
vrednost: 4*(sin(30°)-0.25*cos(30°)) | 1.134
vrednost: 4*(sin(30°)+0.25*cos(30°)) | 2.866
vrednost: 9.81*(0.7*cos(atan(0.12))-sin(atan(0.12))) | 5.649
vrednost: sqrt(2*5.649*40) | 21.26
vrednost: sqrt(2*0.7*9.81*40) | 23.44
vrednost: 9.81*(sin(30°)-0.4*cos(30°)) | 1.507
vrednost: 9.81*(sin(45°)-0.5*cos(45°)) | 3.468
vrednost: 9.81*(sin(20°)-0.1*cos(20°)) | 2.433
vrednost: (9.81-0.25*2*9.81)/3 | 1.635
vrednost: 9.81*(0.6-0.25*0.8) | 3.924
>>

:::simboli
F_\mathrm{g} | weight | F_\mathrm{g} = m g | N
F_\mathrm{N} | normal force | F_\mathrm{N} = m g \cos\alpha | N | on a slope without other perpendicular forces
F_\mathrm{l} | static friction force | F_\mathrm{l} \le k_\mathrm{l} F_\mathrm{N} | N
F_\mathrm{fr} | kinetic friction force | F_\mathrm{fr} = k_\mathrm{fr} F_\mathrm{N} | N
F_\mathrm{v} | tension | | N | the same along an ideal string
k_\mathrm{l} | coefficient of static friction | | – | a body is at rest if $\tan\alpha \le k_\mathrm{l}$
k_\mathrm{fr} | coefficient of kinetic friction | | – | when sliding
m | mass of the body | | kg
m_1 | mass of the crate on the hillside | | kg
m_2 | hanging mass | | kg
g | gravitational acceleration | | m/s^2 | $9.81\,\mathrm{m/s^2}$
\alpha | inclination of the slope | | ° | the gradient in % is $100\tan\alpha$
a | acceleration (deceleration) | a = g(\sin\alpha - k_\mathrm{fr}\cos\alpha) | m/s^2 | when sliding down
s | length of the skid mark | | m
v_0 | initial speed | v_0^2 = 2 a s | m/s
:::
