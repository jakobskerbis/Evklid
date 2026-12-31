---
izvirnik: d23189388a77
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tim is pushing a shopping trolley in a shop. When he lets go of it, the trolley stops after a few metres. “Of course,” he says, “without pushing, nothing moves. Even the Voyager 1 probe, which has been flying since 1977, must have its engines on all the time, otherwise it would stop.”

It sounds logical, but it is wrong. Voyager 1 is moving away from the Sun at a speed of about $17\,\mathrm{km/s}$. So far from the Sun and the planets almost no force acts on it, and yet it does not stop. Kinematics tells you *how* a body moves. But it does not tell you *why* the trolley stops and the probe does not.

The answer is given by **Newton's laws**. They connect force, mass and acceleration, so you can calculate in advance how a body will move. Engineers use them to design vehicles, lifts and rockets.

## Razlaga

**1. Remember: forces and the resultant.** A force $F$ is a vector with a size and a direction; its unit is the newton ($\mathrm{N}$). Weight is $F_\mathrm{g} = m\,g$ with $g \approx 9.8\,\mathrm{m/s^2}$, the normal force of the surface is perpendicular to the surface, friction opposes sliding (in this lesson it is always given). In these problems we treat a body as a point, so we draw all the forces on it from its centre. Their sum is the **resultant** $F_\mathrm{r}$: we add forces in the same direction and subtract forces in opposite directions.

:::risba skica
opis: A box on a horizontal surface and four forces on it. The weight of 98 N points downwards, the normal force of 98 N upwards, the pulling force of 50 N to the right, friction of 20 N to the left. The lengths of the arrows are proportional to the forces: the vertical ones are equally long, the right one is two and a half times longer than the left one. The resultant is 30 N to the right.
območje: -4; -5,5 .. 4; 5,5
enota: 28
pravokotnik: -0,4; -0,4 .. 0,4; 0,4 | siva
puščica: 0; 0 -> 0; -4,9 | F_g = 98 N | desno | modra
puščica: 0; 0 -> 0; 4,9 | F_p = 98 N | desno | zelena
puščica: 0; 0 -> 2,5; 0 | F_v = 50 N | nad desno | oranžna
puščica: 0; 0 -> -1; 0 | F_{fr} = 20 N | pod levo | rdeča
:::

*Hiter preizkus:* what is the resultant in the picture?

*Odgovor:* the vertical forces cancel out; horizontally $50\,\mathrm{N} - 20\,\mathrm{N} = 30\,\mathrm{N}$ to the right remains.

**2. Newton's first law (the law of inertia).** A body is at rest or moves uniformly in a straight line as long as the resultant force on it is zero:

$$F_\mathrm{r} = 0 \;\Rightarrow\; \vec v = \text{constant}$$

The property of a body to resist a change in its motion is called **inertia**. The larger the mass, the larger the inertia.

So Tim's trolley does not stop because it “runs out of force”, but because friction and the resistance of the wheels act on it. Without them the velocity does not change.

A full trolley with a mass of $20\,\mathrm{kg}$ has an initial velocity of $1\,\mathrm{m/s}$, and the resistive forces act on it with a total force of $10\,\mathrm{N}$ backwards. You push it forwards with a force $F$. In the picture $F = 10\,\mathrm{N}$: the push and the resistive forces are equally large, the resultant is zero and the velocity stays $1\,\mathrm{m/s}$ all the time. In the app, move the slider. For $F$ above $10\,\mathrm{N}$ the resultant points forwards and the velocity increases. For $F$ below $10\,\mathrm{N}$ it points backwards and the velocity decreases; at $F = 0$ the trolley stops and then stays at rest. Notice: the line is horizontal exactly when the resultant is zero, not when there is no force at all.

:::risba graf
opis: A graph of the velocity of a shopping trolley against time from 0 to 5 seconds. The mass is 20 kg, the initial velocity 1 m/s, the resistive forces 10 N. In the app the pushing force F is changed with a slider; the selected value is F = {F} N and the velocity after 4 s is {max(0, 1+(F-10)/20*4)} m/s.
x: 0 .. 5 | 1 | t (s)
y: 0 .. 6 | 1 | v (m/s)
drsnik: F | 0 .. 30 | 5 | 10 | pushing force F in newtons
f: max(0, 1 + (F - 10)/20*x) | modra | 0 .. 4,5
točka: 4; max(0, 1 + (F - 10)/20*4) | v = {max(0, 1+(F-10)/20*4)} m/s | nad levo
podnapis: Push F = {F} N, resistive forces 10 N, resultant during the motion {F-10} N
:::

:::premisli
Voyager is far from the Sun and the planets, and their forces on it are almost zero. What happens to its velocity? Who was right, Tim or Newton?
---
The velocity stays almost the same, because the resultant force is almost zero. No force is needed for motion; it is needed only for a change in velocity. Tim is wrong.
:::

**3. Newton's second law (the fundamental law of dynamics).** And what if the resultant is *not* zero? On a smooth floor, where resistive forces are negligible, we push the trolley with a force meter and measure the acceleration with a phone in the basket. The measurements are slightly scattered:

| resultant $F_\mathrm{r}$ | mass $m$ | measured $a$ |
|---|---|---|
| $10\,\mathrm{N}$ | $10\,\mathrm{kg}$ | $0.98\,\mathrm{m/s^2}$ |
| $20\,\mathrm{N}$ | $10\,\mathrm{kg}$ | $2.03\,\mathrm{m/s^2}$ |
| $20\,\mathrm{N}$ | $20\,\mathrm{kg}$ | $0.99\,\mathrm{m/s^2}$ |
| $40\,\mathrm{N}$ | $20\,\mathrm{kg}$ | $1.97\,\mathrm{m/s^2}$ |

Compare the first two rows: twice the force gives approximately twice the acceleration. The second and third: twice the mass gives approximately half the acceleration. In every row, within the measurement error, the force equals mass times acceleration. This is Newton's second law: the resultant force on a body is equal to the product of its mass and acceleration:

$$F_\mathrm{r} = m\,a$$

The acceleration has the same direction as the resultant. The law also gives us the unit: $1\,\mathrm{N}$ is the force that gives a body with a mass of $1\,\mathrm{kg}$ an acceleration of $1\,\mathrm{m/s^2}$.

The graph below shows the acceleration against the resultant, $a = \dfrac{F_\mathrm{r}}{m}$. For a mass of $20\,\mathrm{kg}$ it is a straight line through the origin; at $40\,\mathrm{N}$ you read off $2\,\mathrm{m/s^2}$, almost the same as in the last row of the table. In the app, increase the mass to $40\,\mathrm{kg}$ and watch: the line becomes less steep, and at $40\,\mathrm{N}$ the acceleration is only $1\,\mathrm{m/s^2}$. A larger mass means a larger inertia.

:::risba graf
opis: A graph of the acceleration a against the resultant force F from 0 to 60 N. A line through the origin with a gradient of 1 divided by the mass. In the app the mass m is changed with a slider; the selected value is m = {m} kg, and at 40 N the acceleration is {40/m:.1} m/s².
x: 0 .. 60 | 10 | F_r (N)
y: 0 .. 6 | 1 | a (m/s^2)
drsnik: m | 10 .. 40 | 5 | 20 | mass of the trolley m in kilograms
f: x/m | modra
črta: 40; 0 -> 40; 40/m | siva črtkano
točka: 40; 40/m | a = {40/m:.1} m/s^2 | nad levo
podnapis: Mass m = {m} kg: at 40 N the acceleration is {40/m:.1} m/s²
:::

In the simulation “Force, mass and acceleration” below (in the app), double the force with the same mass, then double the mass with the same force. Expect this: twice the force gives twice the acceleration, but twice the mass gives half the acceleration.

*Hiter preizkus:* go back to the graph of the trolley ($20\,\mathrm{kg}$, $1\,\mathrm{m/s}$, resistive forces $10\,\mathrm{N}$). At what pushing force will the velocity after $4\,\mathrm{s}$ be $3\,\mathrm{m/s}$? Predict it, then check with the slider.

*Odgovor:* in $4\,\mathrm{s}$ the velocity must increase by $2\,\mathrm{m/s}$, so $a = 0.5\,\mathrm{m/s^2}$ and $F_\mathrm{r} = 20\,\mathrm{kg}\cdot 0.5\,\mathrm{m/s^2} = 10\,\mathrm{N}$. The push must also overcome the resistive forces: $F = 20\,\mathrm{N}$.

**4. Newton's third law (the law of interaction).** If the first body acts on the second with a force $\vec F_{12}$, the second acts on the first with a force that is equally large and in the opposite direction:

$$\vec F_{21} = -\vec F_{12}$$

Important: the two forces act on **different bodies**, so they do not cancel each other out. When Tim pushes the trolley, the trolley pushes Tim back equally hard. Tim still moves forwards, because he pushes off the floor with his feet and the floor pushes him forwards with the force of friction. In the picture an astronaut pushes off the wall of a space station with a force of $160\,\mathrm{N}$. One arrow is drawn on the astronaut, the other on the wall: each accelerates its own body.

:::risba skica
opis: An astronaut on the left and the wall of a space station on the right, touching each other. Both arrows start at the point of contact. On the astronaut there is an arrow of 160 N to the left: the force of the wall on the astronaut. On the wall there is an equally long arrow of 160 N to the right: the force of the astronaut on the wall. The arrows are on different bodies.
območje: -6,5; -2,4 .. 6; 2,6
enota: 24
pravokotnik: -1,5; -0,6 .. 0; 0,6 | siva
pravokotnik: 0; -2 .. 0,8; 2 | siva
napis: -0,1; 0,6 | astronaut | nad levo
napis: 0,4; 2 | wall | nad
puščica: 0; 0,3 -> -4,4; 0,3 | | | oranžna
napis: -4,2; 0,3 | 160 N | nad
napis: -4,4; 0,3 | on the astronaut | pod
puščica: 0; -0,4 -> 4,4; -0,4 | | | modra
napis: 3,4; -0,4 | 160 N | nad
napis: 3,4; -0,4 | on the wall | pod
:::

:::premisli
An astronaut in a space station pushes off the wall. Is the force of the wall on the astronaut larger than, smaller than or equal to the force with which the astronaut pushes the wall? Why then does almost only the astronaut move?
---
The forces are equally large. But the station has an enormous mass, so its acceleration $a = \dfrac{F}{m}$ is very small, while the astronaut's is large.
:::

**5. Procedure for solving problems.**

1. Draw a sketch and find all the bodies that act with a force on the body in question (the Earth, a surface, a rope, a hand …).
2. Draw in all the forces on the body (weight, normal force, pulling force, friction).
3. Choose the positive direction (usually the direction of motion).
4. Write $F_\mathrm{r} = m\,a$ with signs.
5. Calculate the unknown and check the units and whether the result makes sense.

**6. A system of bodies: external and internal forces.** When several bodies are connected, first choose what you are observing. The bodies you choose are the **system**; everything else is the **surroundings**. Forces between the bodies of the system are **internal forces**. Forces with which bodies from the surroundings act on the bodies of the system are **external forces**.

Take two carts connected by a light string, which you pull by the front cart. If the system is both carts, the force of the string is internal: the string pulls the rear cart forwards and the front cart backwards with an equally large force. By the third law internal forces occur in pairs, so their sum is zero and they do not change the motion of the system as a whole. The external forces are your pulling force, the weights, the normal forces and any friction. When both bodies move with the same acceleration, the second law holds for the whole system with the sum of the external forces and the total mass:

$$F_\mathrm{ext} = (m_1 + m_2)\,a$$

If you choose only the rear cart as the system, the force of the string $F_\mathrm{string}$ on it is external and is the only horizontal force: $F_\mathrm{string} = m_2\,a$. So whether a force is internal or external is not a property of the force itself. It depends on what you choose as the system.

## Rešeni primeri

### Example 1 (easier): the box from the first picture

In the shop's storeroom a box of goods with a mass of $10\,\mathrm{kg}$ lies on a horizontal floor. This is the box from the first picture. We pull it with a horizontal force of $50\,\mathrm{N}$, and the force of friction is $20\,\mathrm{N}$. The box is at rest at first. What is the acceleration, and how far does the box travel in $4\,\mathrm{s}$?

**Podatki:** $m = 10\,\mathrm{kg}$, $F = 50\,\mathrm{N}$ (horizontal pulling force), $F_\mathrm{fr} = 20\,\mathrm{N}$, $v_0 = 0$, $t = 4\,\mathrm{s}$
**Iščemo:** the acceleration $a$ and the distance $s$

:::formula
$F_\mathrm{r} = F - F_\mathrm{fr} = m\,a$, then the distance for $v_0 = 0$: $s = \dfrac{1}{2}a t^2$
:::

**Rešitev:**

1. The forces are already in the first picture. The vertical forces (weight and normal force) cancel out, so only the horizontal direction counts.
2. Let the positive direction be the direction of the pulling force; friction points the opposite way, so we subtract it: $F_\mathrm{r} = 50\,\mathrm{N} - 20\,\mathrm{N} = 30\,\mathrm{N}$.
3. Acceleration: $a = \dfrac{30\,\mathrm{N}}{10\,\mathrm{kg}} = 3\,\mathrm{m/s^2}$. The unit $\mathrm{N/kg} = \mathrm{m/s^2}$ is indeed the unit of acceleration.
4. Since the acceleration is constant and the initial velocity is zero, we use the formula from kinematics: $s = \dfrac{1}{2}\cdot 3\,\mathrm{m/s^2}\cdot (4\,\mathrm{s})^2 = 24\,\mathrm{m}$.
5. Answer: the acceleration is $3\,\mathrm{m/s^2}$ and the distance is $24\,\mathrm{m}$.

### Example 2: a delivery van braking

A shop's delivery van with a mass of $1200\,\mathrm{kg}$ is travelling at a speed of $20\,\mathrm{m/s}$. The driver brakes and the resultant force on the van is $6000\,\mathrm{N}$, directed backwards. This is about half the weight of the van ($1200\cdot 9.8 \approx 11\,800\,\mathrm{N}$). How long does it brake until it stops, and what is the braking distance?

**Podatki:** $m = 1200\,\mathrm{kg}$, $F_\mathrm{r} = 6000\,\mathrm{N}$ (opposite to the velocity), $v_0 = 20\,\mathrm{m/s}$, final velocity $v = 0$
**Iščemo:** the time $t$ and the braking distance $s$

:::formula
$a = \dfrac{F_\mathrm{r}}{m}$, $t = \dfrac{v_0}{a}$, $s = v_0 t - \dfrac{1}{2}a t^2$
:::

**Rešitev:**

1. Let the positive direction be the direction of motion. The resultant points backwards, so the velocity decreases: the van is decelerating.
2. The size of the deceleration: $a = \dfrac{6000\,\mathrm{N}}{1200\,\mathrm{kg}} = 5\,\mathrm{m/s^2}$. Every second it loses $5\,\mathrm{m/s}$ of its speed.
3. Time: $t = \dfrac{20\,\mathrm{m/s}}{5\,\mathrm{m/s^2}} = 4\,\mathrm{s}$, because it has to lose all its speed.
4. Distance: $s = 20\,\mathrm{m/s}\cdot 4\,\mathrm{s} - \dfrac{1}{2}\cdot 5\,\mathrm{m/s^2}\cdot(4\,\mathrm{s})^2 = 80\,\mathrm{m} - 40\,\mathrm{m} = 40\,\mathrm{m}$.
5. Answer: the van brakes for $4\,\mathrm{s}$ and stops after $40\,\mathrm{m}$. A full van (larger mass) would take longer to brake with the same force.

### Example 3 (harder): a lift

A person with a mass of $70\,\mathrm{kg}$ is standing on scales in the lift of a shopping centre. The lift starts to move upwards with an acceleration of $1.2\,\mathrm{m/s^2}$. What force do the scales show? Take $g = 9.8\,\mathrm{m/s^2}$.

**Podatki:** $m = 70\,\mathrm{kg}$, $a = 1.2\,\mathrm{m/s^2}$ (upwards), $g = 9.8\,\mathrm{m/s^2}$
**Iščemo:** the normal force $F_\mathrm{p}$ shown by the scales

:::formula
Newton's second law with the positive direction upwards: $F_\mathrm{p} - F_\mathrm{g} = m\,a$, where $F_\mathrm{g} = m\,g$
:::

**Rešitev:**

1. Two forces act on the person: the weight $F_\mathrm{g}$ downwards and the normal force $F_\mathrm{p}$ upwards. The scales show precisely the normal force (by the third law it equals the force with which the person presses on the scales).
2. Let the positive direction be upwards, since that is the direction of the acceleration.
3. We write down the second law: $F_\mathrm{p} - F_\mathrm{g} = m\,a$.
4. We rearrange: $F_\mathrm{p} = m\,g + m\,a = m\,(g + a)$.
5. We put in the numbers: $F_\mathrm{p} = 70\,\mathrm{kg}\cdot(9.8 + 1.2)\,\mathrm{m/s^2} = 70\cdot 11\,\mathrm{N} = 770\,\mathrm{N}$.
6. A comparison: the weight is $70\cdot 9.8 = 686\,\mathrm{N}$, and the resultant $770\,\mathrm{N} - 686\,\mathrm{N} = 84\,\mathrm{N} = m\,a$ points upwards. The scales show more, because the person has to be not only held up but also accelerated upwards. This agrees with the feeling of being pressed to the floor when a lift starts moving up.
7. Answer: the scales show a force of $770\,\mathrm{N}$.

:::risba skica
opis: A person in a lift drawn as a rectangle. The arrow of the normal force, 770 N, points upwards; the shorter arrow of the weight, 686 N, points downwards. A dashed horizontal line marks the height of 686 N; next to the part of the normal force arrow above it, the arrow of the resultant, 84 N, points upwards. On the left is the arrow of the acceleration, 1.2 m/s² upwards.
območje: -7; -7,5 .. 7; 8,5
enota: 20
pravokotnik: -0,6; -1 .. 0,6; 1 | siva
puščica: 0; 0 -> 0; 7,7 | F_p = 770 N | desno | zelena
puščica: 0; 0 -> 0; -6,86 | F_g = 686 N | desno | modra
puščica: -2,5; -1 -> -2,5; 1,4 | a = 1,2 m/s^2 | levo | oranžna
črta: -0,7; 6,86 -> 0,7; 6,86 | siva črtkano
napis: -0,8; 6,86 | 686 N | levo | siva
puščica: 1,2; 6,86 -> 1,2; 7,7 | F_r = 84 N | desno | rdeča
podnapis: The arrow of the normal force is 84 N longer than the arrow of the weight (the dashed line shows the height of 686 N); the excess is the resultant, which points upwards, in the direction of the acceleration.
:::

### Example 4: your turn – a rocket launch

According to SpaceX data for the Falcon 9 Block 5, the rocket has a mass of $549\,\mathrm{t}$ at lift-off, and near the ground its engines push it upwards with a force of approximately $7.6\,\mathrm{MN}$. What is its acceleration at the first moment? Neglect air resistance, $g = 9.8\,\mathrm{m/s^2}$.

**Podatki:** $m = 549\,\mathrm{t} = 549\,000\,\mathrm{kg}$, $F = 7.6\,\mathrm{MN} = 7\,600\,000\,\mathrm{N}$ (upwards), $g = 9.8\,\mathrm{m/s^2}$
**Iščemo:** the acceleration $a$

:::formula
Positive direction upwards: $F - F_\mathrm{g} = m\,a$, where $F_\mathrm{g} = m\,g$
:::

**Rešitev:**

1. The thrust acts on the rocket upwards and the weight downwards, so the resultant is not simply the thrust.
2. Weight: $F_\mathrm{g} = 549\,000\,\mathrm{kg} \cdot 9.8\,\mathrm{m/s^2} = 5\,380\,200\,\mathrm{N}$.
3. Calculate the resultant and the acceleration yourself, then check:

:::premisli
What are $F_\mathrm{r}$ and $a$?
---
$F_\mathrm{r} = 7\,600\,000\,\mathrm{N} - 5\,380\,200\,\mathrm{N} = 2\,219\,800\,\mathrm{N}$, $a = \dfrac{2\,219\,800\,\mathrm{N}}{549\,000\,\mathrm{kg}} \approx 4.0\,\mathrm{m/s^2}$. Without the weight you would get the wrong value $13.8\,\mathrm{m/s^2}$. During the flight the fuel burns and the mass falls, so the acceleration increases.
:::

### Example 5: carts connected by a string

On a laboratory bench there are two carts connected by a light string. You pull the front cart, with a mass of $4\,\mathrm{kg}$, with a horizontal force of $18\,\mathrm{N}$; the rear cart, with a mass of $2\,\mathrm{kg}$, is pulled along behind it by the string. Neglect friction. What is the acceleration of the carts, and with what force does the string pull the rear cart?

**Podatki:** $m_1 = 4\,\mathrm{kg}$ (front cart), $m_2 = 2\,\mathrm{kg}$ (rear cart), $F = 18\,\mathrm{N}$ (horizontal pulling force), friction neglected
**Iščemo:** the acceleration $a$ and the force of the string $F_\mathrm{string}$

:::formula
System of both carts: $F = (m_1 + m_2)\,a$; system of the rear cart only: $F_\mathrm{string} = m_2\,a$
:::

**Rešitev:**

1. Choose both carts as the system. The force of the string is now internal. The weights and the normal forces cancel out, so the only external horizontal force is $F$.
2. Acceleration: $a = \dfrac{18\,\mathrm{N}}{4\,\mathrm{kg} + 2\,\mathrm{kg}} = 3\,\mathrm{m/s^2}$.
3. Now choose only the rear cart as the system. For it the force of the string is external and is the only horizontal force: $F_\mathrm{string} = 2\,\mathrm{kg}\cdot 3\,\mathrm{m/s^2} = 6\,\mathrm{N}$.
4. Check with the front cart: you pull it forwards with $18\,\mathrm{N}$, and by the third law the string pulls it backwards with $6\,\mathrm{N}$. The resultant is $18\,\mathrm{N} - 6\,\mathrm{N} = 12\,\mathrm{N}$, which is indeed $4\,\mathrm{kg}\cdot 3\,\mathrm{m/s^2} = 12\,\mathrm{N}$.
5. Answer: the carts accelerate at $3\,\mathrm{m/s^2}$, and the string pulls the rear cart with a force of $6\,\mathrm{N}$.

## Pogoste napake

- **“A force is needed for motion.”** This is what Tim thought. But the trolley is stopped by friction and the resistance of the wheels. By the first law a body with no resultant force continues its uniform motion. A force is needed for a *change* of motion (acceleration), not for uniform motion.
- **One force instead of the resultant.** A student puts only the pulling or pushing force into $F = m\,a$ (for the rocket $7.6\,\mathrm{MN}$), or adds all the forces without signs. In $F_\mathrm{r} = m\,a$ it is the resultant that appears: we subtract forces in opposite directions, including friction and weight.
- **The action and reaction forces “cancel out”.** Because they are equally large and opposite, a student adds them and gets zero. They act on different bodies, so we do not add them for the same body. That is why, for example, a trolley that you push can move, even though it pushes you back with an equally large force.
- **Mixing up mass and weight.** “An astronaut has a smaller mass on the Moon.” No: it is the weight that is smaller, because $g$ is smaller there; the mass (in $\mathrm{kg}$) is the same everywhere. Weight is a force in $\mathrm{N}$, $F_\mathrm{g} = m\,g$.
- **“A larger force means a larger acceleration, whatever the mass.”** Anyone who compares only the forces expects the same acceleration for the same force. Acceleration is inversely proportional to mass: the same force gives a body with twice the mass half the acceleration.

## Povzetek

- Force is a vector, its unit is $1\,\mathrm{N} = 1\,\mathrm{kg\,m/s^2}$. We add several forces into a resultant.
- **First law:** if $F_\mathrm{r} = 0$, the body is at rest or moves uniformly in a straight line.
- **Second law:** $F_\mathrm{r} = m\,a$; the acceleration has the direction of the resultant.
- **Third law:** the two forces of an interaction are equally large, opposite in direction and act on different bodies.
- Weight: $F_\mathrm{g} = m\,g$; friction opposes sliding.
- In problems: a sketch, all the forces, choice of direction, $F_\mathrm{r} = m\,a$ with signs.
- **Internal forces** (between the bodies of the system) cancel out in the sum; the acceleration of the system is determined by the **external forces** and the total mass.

## Drugače: Z analogijo

Imagine velocity as the balance of a bank account, and the resultant as the **net inflow**: money in minus money out in one month.

- If the net inflow is zero, the balance does not change, even though money flows in both directions. It is the same with the trolley that you push with $10\,\mathrm{N}$ against resistive forces of $10\,\mathrm{N}$: forces act, but the velocity stays the same. This is the first law.
- If there is no money in and no money out, the balance stays as it is; it does not drop to zero by itself. Voyager, too, needs no “inflow” of force for its velocity.
- Mass is like the number of people who share a joint account; velocity is the balance *per person*. The same net inflow of $40\,€$ raises the balance per person by $20\,€$ in a family of two, but only by $10\,€$ in a family of four. The same holds for $a = \dfrac{F_\mathrm{r}}{m}$: the same resultant, twice the mass, half the acceleration.

The analogy has a limit: money has no direction, but force and velocity do. That is why we subtract forces in opposite directions.

## Drugače: Bolj natančno

**The first law as a special case of the second.** If $F_\mathrm{r} = 0$, then $a = 0$, so the velocity does not change. At the same time the first law determines when the laws hold at all: in **inertial frames of reference**, that is, frames that are at rest or move uniformly in a straight line. In an accelerated frame (e.g. in a turning bus) it seems that additional forces act on bodies, forces that do not exist in an inertial frame.

**The accelerations in an interaction.** The force $\vec F_{12}$ accelerates body 2, and the force $\vec F_{21}$ accelerates body 1. The sizes of the accelerations are $a_1 = F/m_1$ and $a_2 = F/m_2$, so the body with the smaller mass accelerates more.

**Forces in two directions.** The second law holds for each direction separately: horizontal forces determine the horizontal acceleration, vertical forces the vertical one. That is why in Example 1 we could leave out the vertical forces (weight and normal force).

## Preveri se

? You push a full shopping trolley with a mass of $25\,\mathrm{kg}$ with a horizontal force of $60\,\mathrm{N}$. The resistive forces act on it with a total force of $10\,\mathrm{N}$. What is the acceleration of the trolley?
= 2 m/s² | 0.05
~ 2.4 | You put in only the pushing force. The resultant belongs in $F_\mathrm{r} = m\,a$, so subtract the resistive forces.
~ 2.8 | You added the resistive forces. They point opposite to the push, so we subtract them.
~ 0.4 | That is the acceleration due to the resistive forces alone ($10/25$). Both forces act on the trolley.
> The resultant is $60\,\mathrm{N} - 10\,\mathrm{N} = 50\,\mathrm{N}$, so $a = \dfrac{50\,\mathrm{N}}{25\,\mathrm{kg}} = 2\,\mathrm{m/s^2}$.

? A book is lying on a table. By Newton's third law, which force is the pair of the normal force with which the table acts on the book?
- the weight of the book
~ The weight is equally large and opposite, but it acts on the same body (the book). The third-law pair acts on the other body.
+ the force of the book on the table
- the force of the Earth on the table
~ This force is between the Earth and the table; the book is not involved in it. The pair must be between the same two bodies.
> A third-law pair consists of the forces between the same two bodies: the table acts on the book, and the book acts on the table. The weight of the book (the force of the Earth on the book) is not its pair, even though for a book at rest they are equally large, because they act on the same body.

? An ice hockey puck slides across smooth ice at a speed of $3\,\mathrm{m/s}$. What happens if we neglect friction and air resistance and nobody hits it any more?
+ It slides on at a constant speed of $3\,\mathrm{m/s}$.
- It gradually stops, because it runs out of force.
~ This is Tim's mistake: “without a force nothing moves”. Only a force can stop it, e.g. friction, but we have neglected that.
- It stops immediately.
~ To stop immediately it would need an enormous acceleration, so a large force. But no horizontal force acts on it.
> The resultant is zero, so by the second law the acceleration is zero too: the speed stays $3\,\mathrm{m/s}$. A force is needed for a change in velocity, not for motion.

? In a shop you push four trolleys, each loaded differently, with different forces. For each one the resultant force (the resistive forces have already been subtracted) and the mass are given. Put them in order from the smallest to the largest acceleration.
1. resultant $30\,\mathrm{N}$, mass $20\,\mathrm{kg}$
2. resultant $60\,\mathrm{N}$, mass $30\,\mathrm{kg}$
3. resultant $45\,\mathrm{N}$, mass $15\,\mathrm{kg}$
4. resultant $20\,\mathrm{N}$, mass $5\,\mathrm{kg}$
> The accelerations are $a = \dfrac{F_\mathrm{r}}{m}$: $1.5$; $2$; $3$ and $4\,\mathrm{m/s^2}$. Neither the force nor the mass alone determines the order: the trolley with the smallest force has the largest acceleration, because it has a very small mass.

? The graph shows how the acceleration of a trolley depends on the resultant force on it. Read one pair of values from the graph and calculate the mass of the trolley.
:::risba graf
opis: A straight line through the origin on a graph of the acceleration a against the resultant F. The F axis goes from 0 to 60 N with lines every 10 N, the a axis from 0 to 4 m/s² with lines every 1 m/s². The line passes through the point at 30 N and 2 m/s² and reaches 4 m/s² at 60 N.
x: 0 .. 60 | 10 | F_r (N)
y: 0 .. 4 | 1 | a (m/s^2)
f: x/15 | modra
točka: 30; 2 | | nad
:::
= 15 kg | 0.5
~ 0.07 | You divided the acceleration by the force. The mass is $m = \dfrac{F_\mathrm{r}}{a}$; the force is in the numerator.
~ 60 | You multiplied the force and the acceleration. From $F_\mathrm{r} = m\,a$ it follows that $m = \dfrac{F_\mathrm{r}}{a}$.
~ 240 | You multiplied the force and the acceleration ($60\,\mathrm{N}\cdot 4\,\mathrm{m/s^2}$). The mass is $m = \dfrac{F_\mathrm{r}}{a}$.
> At $F_\mathrm{r} = 30\,\mathrm{N}$ we have $a = 2\,\mathrm{m/s^2}$, so $m = \dfrac{30\,\mathrm{N}}{2\,\mathrm{m/s^2}} = 15\,\mathrm{kg}$. You get the same at $60\,\mathrm{N}$ and $4\,\mathrm{m/s^2}$.

? Nina, with a mass of $60\,\mathrm{kg}$, is standing on scales in a lift that is going up and brakes before the top floor with a deceleration of $1.8\,\mathrm{m/s^2}$. What force do the scales show? Take $g = 9.8\,\mathrm{m/s^2}$.
= 480 N | 5
~ 696 | You added the acceleration as in Example 3. The lift is braking and the acceleration points downwards, so subtract it: $F_\mathrm{p} = m\,(g - a)$.
~ 588 | That is the weight. The scales show the weight only when the lift moves uniformly or is at rest.
~ 108 | That is only $m\,a$, the resultant. The scales show the normal force, not the resultant.
> Let the positive direction be upwards; the acceleration is $-1.8\,\mathrm{m/s^2}$. From $F_\mathrm{p} - m\,g = m\,a$ it follows that $F_\mathrm{p} = 60\,\mathrm{kg}\cdot(9.8 - 1.8)\,\mathrm{m/s^2} = 480\,\mathrm{N}$, less than the weight $588\,\mathrm{N}$. That is why you feel lighter when the lift is stopping.

? Nika is solving a problem: “An astronaut with a mass of $80\,\mathrm{kg}$ pushes off a wall in a space station with a force of $160\,\mathrm{N}$.” She writes: “The wall pushes the astronaut with $160\,\mathrm{N}$, and the astronaut pushes the wall back with $160\,\mathrm{N}$. The forces cancel out, so during the push $a = 0$.” Where is the mistake?
- There is no mistake; the astronaut really does not accelerate.
~ The astronaut moves away from the wall, so there was an acceleration. The conclusion “$a = 0$” contradicts what we see.
- The force of the wall on the astronaut is smaller, because the wall is heavier.
~ By the third law the forces are always equally large, whatever the masses of the bodies.
+ The forces act on different bodies, so we must not add them; $160\,\mathrm{N}$ acts on the astronaut and $a = 2\,\mathrm{m/s^2}$.
- She should have taken the weight of the astronaut instead of the mass.
~ In $F_\mathrm{r} = m\,a$ it is the mass in $\mathrm{kg}$ that appears, not the weight. The mistake is elsewhere.
> Only the force of the wall acts on the astronaut, $a = \dfrac{160\,\mathrm{N}}{80\,\mathrm{kg}} = 2\,\mathrm{m/s^2}$. The force of the astronaut acts on the wall (the station) and accelerates it.

? Two skaters with masses of $50\,\mathrm{kg}$ and $75\,\mathrm{kg}$ are standing on ice and push off each other. The lighter one pushes the heavier one with a force of $150\,\mathrm{N}$. What is the acceleration of the heavier skater during the push?
= 2 m/s² | 0.05
~ 3 | That is the acceleration of the lighter skater ($150/50$). The heavier one has a larger mass.
~ 0 | The action and reaction forces do not cancel out, because they act on different skaters.
~ 1.2 | You divided the force by the sum of the masses. Only the force of the lighter skater acts on the heavier one, so divide by the heavier skater's mass.
> $150\,\mathrm{N}$ acts on the heavier skater, so $a = \dfrac{150\,\mathrm{N}}{75\,\mathrm{kg}} = 2\,\mathrm{m/s^2}$. By the third law the lighter one gets an equally large force back and an acceleration of $3\,\mathrm{m/s^2}$.

? Two carts are connected by a light string. You pull the front cart, with a mass of $3\,\mathrm{kg}$, along a horizontal surface with a horizontal force of $24\,\mathrm{N}$; the rear one has a mass of $5\,\mathrm{kg}$. Neglect friction. With what force does the string pull the rear cart?
= 15 N | 0.2
~ 24 | The pulling force acts on the front cart, not on the rear one. Part of it accelerates the front cart, so the force of the string is smaller: $F_\mathrm{string} = m_2\,a$.
~ 9 | That is $m_1\,a$, the resultant on the front cart. The string pulls the rear cart, so take its mass.
~ 3 | That is the acceleration in $\mathrm{m/s^2}$, not the force of the string.
> For the system of both carts the force of the string is internal, so $a = \dfrac{24\,\mathrm{N}}{3\,\mathrm{kg} + 5\,\mathrm{kg}} = 3\,\mathrm{m/s^2}$. For the rear cart the force of the string is external and is the only horizontal force: $F_\mathrm{string} = 5\,\mathrm{kg}\cdot 3\,\mathrm{m/s^2} = 15\,\mathrm{N}$.

:::simboli
F_{\mathrm{r}} | resultant force | F_\mathrm{r} = m\,a | N | F_r = 0: the body is at rest or moves uniformly in a straight line
m | mass | | kg
a | acceleration | a = \dfrac{F_\mathrm{r}}{m} | m/s^2
v | velocity | | m/s
v_0 | initial velocity | | m/s
F | force (pushing or pulling) | | N
F_{\mathrm{fr}} | force of friction | | N | always given in this lesson
\vec F_{12} | force of the first body on the second | \vec F_{21} = -\vec F_{12} | N | Newton's third law
\vec F_{21} | force of the second body on the first | | N
F_{\mathrm{p}} | normal force | | N | this is what the scales show
F_{\mathrm{g}} | weight | F_\mathrm{g} = m\,g | N
g | acceleration due to gravity | | m/s^2 | approximately 9.8 m/s²
s | distance | s = v_0 t - \dfrac{1}{2}a t^2 | m | when braking; for $v_0 = 0$ it is $s = \frac{1}{2}a t^2$
t | time | | s
F_{\mathrm{ext}} | sum of the external forces on the system | F_\mathrm{ext} = (m_1 + m_2)\,a | N | internal forces cancel out in the sum
m_1, m_2 | masses of the bodies in the system | | kg
F_{\mathrm{string}} | force of the string | F_\mathrm{string} = m_2\,a | N | internal if both bodies are in the system
:::

<<RACUN
vrednost: 50-20 | 30
vrednost: (50-20)/10 | 3
vrednost: 6000/1200 | 5
vrednost: 20/5 | 4
vrednost: 20*4-0.5*5*4^2 | 40
vrednost: 1200*9.8 | 11760
vrednost: 770-686 | 84
vrednost: 1+(20-10)/20*4 | 3
vrednost: 20*0.5 | 10
vrednost: 60*4 | 240
vrednost: 30/20 | 1.5
vrednost: 60/30 | 2
vrednost: 45/15 | 3
vrednost: 60*(9.8-1.8) | 480
vrednost: 60*9.8 | 588
vrednost: 60*(9.8+1.8) | 696
vrednost: 0.5*3*4^2 | 24
vrednost: 70*(9.8+1.2) | 770
vrednost: 70*9.8 | 686
vrednost: 549000*9.8 | 5380200
vrednost: (7600000-5380200)/549000 | 4.0
vrednost: 7600000/549000 | 13.8
vrednost: (60-10)/25 | 2
vrednost: 30/2 | 15
vrednost: 160/80 | 2
vrednost: 150/75 | 2
vrednost: 150/50 | 3
vrednost: 150/125 | 1.2
vrednost: 20/5 | 4
vrednost: 18/(4+2) | 3
vrednost: 2*3 | 6
vrednost: 18-6 | 12
vrednost: 4*3 | 12
vrednost: 24/(3+5) | 3
vrednost: 5*3 | 15
vrednost: 3*3 | 9
enote: 1*N | 1*kg*m/s^2
>>
