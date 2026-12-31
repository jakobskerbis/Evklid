---
izvirnik: 943b75332fd8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

**A puzzle.** A phone is lying on the dashboard of a car. The car pulls away sharply and the phone slides backwards, towards you. What pushed the phone backwards?

Before you read on, write down your answer. The solution is in the first part of the explanation.

The puzzle, the seat belt, the flight of a drone and the launch of a rocket are all explained by **Newton's three laws**. They tell you what a force does to a body: when its speed does not change, by how much it changes and why forces always come in pairs. They are used by engineers who design seat belts, drones and even the accelerometer in your phone.

## Razlaga

We will set each law next to something you already know and look at how the two differ.

**1. From equilibrium to the first law.** You know from Year 8 of primary school: if two forces of equal size and opposite direction act on a body along the same line, the **resultant** (a single force with the same effect as all the forces together) is zero. A body at rest stays at rest.

What is new is that the same holds for a body that is already moving. **Newton's first law (the law of equilibrium or the law of inertia):** if the resultant of the forces on a body is zero, the body is at rest or moves uniformly in a straight line.

As far as forces are concerned, rest and uniform motion in a straight line are therefore *equal* states. No resultant is needed for motion at a constant velocity. It is needed only for a **change** in the size or direction of the velocity.

The property of a body that it keeps its motion is called **inertia**. The greater the mass, the greater the inertia.

*Solution to the puzzle:* nothing pushed the phone backwards. Because of inertia the phone stayed almost where it was, while the car accelerated forwards beneath it. The friction between the phone and the dashboard was too small to accelerate the phone together with the car.

:::premisli
A space probe far from planets and stars switches off its engine. Predict: what happens to its velocity?
---
It stays the same in size and direction. There is no air or friction there, the resultant is almost zero, so the probe keeps flying uniformly in a straight line, even for many years.
:::

**2. From a zero resultant to a resultant that is not zero.** What if the forces are not in equilibrium? Then the velocity of the body changes, the body **accelerates**. The **acceleration** $a$ tells you by how much the velocity changes in every second; its unit is $\mathrm{m/s^2}$. An acceleration of $2\,\mathrm{m/s^2}$ means that the speed increases by $2\,\mathrm{m/s}$ every second.

**Newton's second law:** the acceleration is directly proportional to the resultant and inversely proportional to the mass:

$$a = \frac{F}{m}$$

$$F = m \cdot a$$

Here $F$ is the resultant in newtons, $m$ the mass in kilograms and $a$ the acceleration. The acceleration has the **direction of the resultant**. This gives us the unit of force: $1\,\mathrm{N} = 1\,\mathrm{kg \cdot m/s^2}$. A force of $1\,\mathrm{N}$ gives a body with a mass of $1\,\mathrm{kg}$ an acceleration of $1\,\mathrm{m/s^2}$.

| Mass $m$ | Resultant $F$ | Acceleration $a$ |
|---|---|---|
| $2\,\mathrm{kg}$ | $10\,\mathrm{N}$ | $5\,\mathrm{m/s^2}$ |
| $2\,\mathrm{kg}$ | $20\,\mathrm{N}$ | $10\,\mathrm{m/s^2}$ |
| $4\,\mathrm{kg}$ | $20\,\mathrm{N}$ | $5\,\mathrm{m/s^2}$ |
| $4\,\mathrm{kg}$ | $0\,\mathrm{N}$ | $0\,\mathrm{m/s^2}$ |

From the first row to the second the force doubles, and so does the acceleration. From the second to the third the mass doubles and the acceleration halves. The last row is the first law again.

In the simulation below (“Force, mass and acceleration”, surface without friction), set the pulling force to $10\,\mathrm{N}$ and the mass to $5\,\mathrm{kg}$ and click Release. Then double both. Notice: the line on the velocity graph is equally steep both times, and the acceleration is $2\,\mathrm{m/s^2}$. If you set the pulling force to zero during the motion, the block keeps moving at a constant velocity.

**Weight.** Weight is the force with which the Earth attracts a body:

$$F_g = m \cdot g$$

Here $g \approx 10\,\mathrm{N/kg} = 10\,\mathrm{m/s^2}$ is the gravitational acceleration. Mass ($\mathrm{kg}$) tells you how much matter there is in a body, while weight ($\mathrm{N}$) is a force. A phone with a mass of $0.2\,\mathrm{kg}$ has a weight of $2\,\mathrm{N}$.

**3. From the equilibrium of two forces to interaction.** **Newton's third law (the law of interaction):** if one body exerts a force on a second body, the second body exerts a force of equal size and opposite direction on the first:

$$\vec F_{1\to 2} = -\vec F_{2\to 1}$$

At first glance this pair is similar to the equilibrium of two forces. The difference is in which body the forces act on:

| | Equilibrium of two forces | Pair in the 3rd law |
|---|---|---|
| On which body | both on the same body | each on a different body |
| Size, direction | equal, opposite | equal, opposite |
| Do they cancel? | yes, the resultant is zero | no |
| Phone on a table | the weight and the force of the table on the phone | phone on table, table on phone |

The forces of the pair appear and disappear at the same time. This is always true: whether the bodies are at rest, accelerating or colliding.

:::premisli
Why could a drone with propellers not fly in a place without air, for example on the Moon?
---
The propellers push the air down, and by the 3rd law the air pushes the drone up. Without air the propellers have nothing to push away, so there is no upward force.
:::

## Rešeni primeri

### Example 1: a remote-controlled car

A horizontal resultant of $2\,\mathrm{N}$ acts on a toy car with a mass of $0.5\,\mathrm{kg}$. What is its acceleration?

**Podatki:** $m = 0.5\,\mathrm{kg}$, $F = 2\,\mathrm{N}$
**Iščemo:** the acceleration $a$

:::formula
Newton's second law: $a = \dfrac{F}{m}$
:::

**Rešitev:**

1. The resultant is already given, so we use the second law straight away.
2. $a = \dfrac{2\,\mathrm{N}}{0.5\,\mathrm{kg}} = 4\,\mathrm{m/s^2}$.
3. Answer: the toy car accelerates at $4\,\mathrm{m/s^2}$ in the direction of the resultant; every second it is $4\,\mathrm{m/s}$ faster.

### Example 2: a drone rises

A drone with a mass of $1.5\,\mathrm{kg}$ rises vertically. The propellers push it upwards with a force of $24\,\mathrm{N}$, and we neglect air resistance. What is the acceleration of the drone?

**Podatki:** $m = 1.5\,\mathrm{kg}$, force of the propellers $F_p = 24\,\mathrm{N}$ upwards, $g = 10\,\mathrm{N/kg}$
**Iščemo:** the acceleration $a$

:::formula
$F_g = m \cdot g$, resultant $F = F_p - F_g$, then $a = \dfrac{F}{m}$
:::

**Rešitev:**

1. The weight points down, so we must take it into account: $F_g = 1.5 \cdot 10 = 15\,\mathrm{N}$.
2. The forces are opposite, so we subtract them: $F = 24\,\mathrm{N} - 15\,\mathrm{N} = 9\,\mathrm{N}$ upwards.
3. $a = \dfrac{9\,\mathrm{N}}{1.5\,\mathrm{kg}} = 6\,\mathrm{m/s^2}$.
4. Answer: the drone accelerates upwards at $6\,\mathrm{m/s^2}$. If the propellers gave exactly $15\,\mathrm{N}$, the drone would hover or rise at a constant speed.

### Example 3: what a phone in a car shows

A phone fixed in a holder, with an accelerometer app, measures that the car is accelerating at $2\,\mathrm{m/s^2}$. The car has a mass of $1200\,\mathrm{kg}$; air resistance and rolling friction together slow it down with $400\,\mathrm{N}$. With what force does the engine drive it?

**Podatki:** $a = 2\,\mathrm{m/s^2}$, $m = 1200\,\mathrm{kg}$, resistive force $F_u = 400\,\mathrm{N}$
**Iščemo:** the force of the engine $F_m$

:::formula
Resultant from the second law: $F = m \cdot a$; since $F = F_m - F_u$, we have $F_m = F + F_u$
:::

**Rešitev:**

1. The resultant first, because it is determined by the acceleration: $F = 1200 \cdot 2 = 2400\,\mathrm{N}$.
2. The engine must provide the resultant and also overcome the resistance: $F_m = 2400\,\mathrm{N} + 400\,\mathrm{N} = 2800\,\mathrm{N}$.
3. Answer: the engine drives the car with a force of $2800\,\mathrm{N}$.
4. As an extra: the holder must give a phone with a mass of $0.2\,\mathrm{kg}$ a force of $0.2 \cdot 2 = 0.4\,\mathrm{N}$ forwards. On the dashboard, friction has to provide this force. When the car pulls away sharply, the force needed is greater than friction can manage, which is why the phone in the puzzle slid.

### Example 4: your turn – robots pushing off

Two small robots on wheels stand next to each other. The first has a mass of $0.4\,\mathrm{kg}$, the second $0.8\,\mathrm{kg}$. A spring between them pushes them apart: it exerts a force of $2.4\,\mathrm{N}$ on the first. We neglect friction. What are the accelerations of the robots?

**Podatki:** $m_1 = 0.4\,\mathrm{kg}$, $m_2 = 0.8\,\mathrm{kg}$, $F = 2.4\,\mathrm{N}$
**Iščemo:** the accelerations $a_1$ and $a_2$

:::formula
By the third law, a force of equal size acts on the second robot; then $a_1 = \dfrac{F}{m_1}$ and $a_2 = \dfrac{F}{m_2}$
:::

**Rešitev:**

1. By the 3rd law the force on the second robot is also $2.4\,\mathrm{N}$, only in the opposite direction.
2. Apply the second law to each robot with its own mass.
3. Calculate it yourself, then check:

:::premisli
What are $a_1 = \dfrac{2.4\,\mathrm{N}}{0.4\,\mathrm{kg}}$ and $a_2 = \dfrac{2.4\,\mathrm{N}}{0.8\,\mathrm{kg}}$?
---
$a_1 = 6\,\mathrm{m/s^2}$ and $a_2 = 3\,\mathrm{m/s^2}$, in opposite directions. The forces are equal, but the lighter robot gets twice the acceleration.
:::

## Pogoste napake

- **“Without a force there is no motion.”** No resultant is needed for a constant velocity. If a box moves uniformly, the pulling force and friction are equal in size.
- **One force instead of the resultant.** It is the resultant that goes into $F = m \cdot a$: subtract friction from the pulling force, and the weight from the force of the propellers.
- **“A larger body exerts a larger force.”** By the 3rd law the forces of a pair are always equal in size. Only the accelerations are different, because the bodies have different masses.
- **“The forces of a pair cancel.”** They do not, because they act on different bodies. Only forces on the same body cancel.
- **Mass and weight.** “I weigh $50\,\mathrm{kg}$” is about mass. Weight is a force: $F_g = m \cdot g = 500\,\mathrm{N}$. In the formula for weight you substitute the mass in kilograms, not newtons.

## Povzetek

- **1st law (the law of equilibrium):** if the resultant is zero, the body is at rest or moves uniformly in a straight line. Inertia: a body keeps its motion.
- **2nd law:** $F = m \cdot a$, the acceleration has the direction of the resultant; $1\,\mathrm{N} = 1\,\mathrm{kg \cdot m/s^2}$.
- **Weight:** $F_g = m \cdot g$, $g \approx 10\,\mathrm{N/kg}$; mass is in $\mathrm{kg}$, weight in $\mathrm{N}$.
- **3rd law (the law of interaction):** the forces of a pair are equal in size, opposite, and act on different bodies, so they do not cancel.
- In a problem: all the forces on the body, then the resultant, then $a = F/m$.

## Drugače: Na sliki

Draw the body as a square and each force on it as an arrow coming out of it. The length of the arrow shows the size.

- A box you are pulling: weight down, the force of the ground up, the pulling force to the right, friction to the left.
- The vertical arrows are equally long, so the box does not move vertically.
- If the right arrow is longer than the left one, the resultant points right and the box accelerates to the right. If they are equally long, the box moves at a constant velocity or is at rest.

For the 3rd law draw **two** bodies, for example a phone and a table. The arrow “phone on table” starts from the table and points down, the arrow “table on phone” starts from the phone and points up. Because they are on different squares, you cannot add them.

In the simulation below all the arrows are drawn to the same scale. Choose the surface “wood on wood” and slowly increase the pulling force. As long as static friction (the friction that keeps the block at rest) holds, the arrows of the pulling force and static friction are equally long, the resultant is zero and the block is at rest.

## Drugače: Iz vsakdanjega življenja

- **Seat belt:** when a car brakes sharply, your body carries on forwards because of inertia. The belt exerts a backward force on it and stops it together with the car.
- **Phone in a bag:** when a bus brakes, the bag slides forwards along the seat. Nothing pushed it; it was moving forwards and the seat did not slow it down enough.
- **Shopping trolley:** you accelerate an empty one with a small force, a full one needs a larger force for the same acceleration. This is $F = m \cdot a$.
- **Swimming and boating:** with your hands or an oar you push the water backwards, and the water pushes you forwards.
- **Rocket:** it pushes gases backwards out of its nozzles, and the gases push the rocket forwards. That is why a rocket can also fly in space, where there is no air.
- **Jump:** you push the ground down, and the ground pushes you up.

## Preveri se

? A phone is lying on a car seat. The car brakes sharply and the phone slides forwards off the seat. Why?
- The brakes pushed it forwards.
~ The brakes act on the wheels of the car, not on the phone.
- During braking a forward force acts on it, otherwise it would not move.
~ This is the misconception “without a force there is no motion”. The phone was already moving and kept its motion.
+ Because of inertia it kept moving forwards, and the friction of the seat could not stop it as quickly as the car stopped.
> By the 1st law a body keeps its velocity until a resultant changes it. The car was slowed down by a large force from the road, the phone only by weak friction, so it slowed down more gradually.

? Only one of these statements is true. Which one?
- To move at a constant velocity you need a resultant in the direction of motion.
~ This is the misconception “without a force there is no motion”. At a constant velocity the resultant is zero.
+ The acceleration of a body has the direction of the resultant of the forces on it.
- The forces of an interaction cancel because they are opposite.
~ They act on different bodies, so we do not add them.
- We measure mass in newtons.
~ In newtons we measure force, including weight. Mass is in kilograms.
> From $F = m \cdot a$: the acceleration is the resultant divided by the mass and points in the direction of the resultant.

? A delivery robot with a mass of $20\,\mathrm{kg}$ is driven by its motor with a force of $100\,\mathrm{N}$, while friction and air resistance slow it down with $40\,\mathrm{N}$. What is the acceleration of the robot?
- $5\,\mathrm{m/s^2}$
~ You forgot about the resistive force. In $a = F/m$ we substitute the resultant, not just the force of the motor.
- $7\,\mathrm{m/s^2}$
~ You added the forces. The resistive force points backwards, so we subtract it.
+ $3\,\mathrm{m/s^2}$
- $1200\,\mathrm{m/s^2}$
~ You multiplied the resultant by the mass. You get the acceleration by dividing.
> $F = 100\,\mathrm{N} - 40\,\mathrm{N} = 60\,\mathrm{N}$, $a = \dfrac{60\,\mathrm{N}}{20\,\mathrm{kg}} = 3\,\mathrm{m/s^2}$.

? Nik solved a problem: “The propellers push a drone with a mass of $2\,\mathrm{kg}$ upwards with $30\,\mathrm{N}$. The acceleration is $a = \dfrac{30}{2} = 15\,\mathrm{m/s^2}$.” Is he right?
- He is right.
~ The weight also acts on the drone, downwards. The resultant goes into the second law.
+ He is wrong, he forgot the weight: the resultant is $30\,\mathrm{N} - 20\,\mathrm{N} = 10\,\mathrm{N}$, so $a = 5\,\mathrm{m/s^2}$.
- He is wrong, he should have multiplied: $a = 30 \cdot 2 = 60\,\mathrm{m/s^2}$.
~ From $F = m \cdot a$ it follows that $a = F/m$, so we divide.
- He is wrong, he should have written the mass in newtons, $20\,\mathrm{N}$, and divided by that.
~ In $a = F/m$ the mass is in kilograms. What is in newtons is the weight, which you need for the resultant.
> $F_g = 2 \cdot 10 = 20\,\mathrm{N}$, $F = 30\,\mathrm{N} - 20\,\mathrm{N} = 10\,\mathrm{N}$, $a = \dfrac{10\,\mathrm{N}}{2\,\mathrm{kg}} = 5\,\mathrm{m/s^2}$ upwards.

? A lorry and a small car collide. Compare the forces they exert on each other during the collision.
- The lorry exerts a larger force because it has a larger mass.
~ Mass affects the acceleration, not the size of the forces in the pair. The forces are equal.
+ The forces are equal in size and opposite; the car gets a larger acceleration because it has a smaller mass.
- The forces are equal, so they cancel and nothing happens to either.
~ The forces act on different vehicles, so they do not cancel: each vehicle gets its own acceleration.
> By the 3rd law the forces are equal in size. By $a = F/m$ the lighter car has a larger acceleration, so the crash is worse in it.

:::simboli
a | acceleration | a = \dfrac{F}{m} | m/s^2
F | resultant of the forces | F = m \cdot a | N | in Example 4 the force of the spring
m | mass | | kg
F_g | weight | F_g = m \cdot g | N
g | gravitational acceleration | | N/kg | approximately $10\,\mathrm{N/kg} = 10\,\mathrm{m/s^2}$
\vec F_{1\to 2} | force of the first body on the second | \vec F_{1\to 2} = -\vec F_{2\to 1} | N | Newton's third law
\vec F_{2\to 1} | force of the second body on the first | | N
F_p | force of the propellers | | N
F_m | force of the engine | F_m = F + F_u | N
F_u | resistive force (air resistance and friction) | | N
m_1 | mass of the first robot | | kg
m_2 | mass of the second robot | | kg
a_1 | acceleration of the first robot | a_1 = \dfrac{F}{m_1} | m/s^2
a_2 | acceleration of the second robot | a_2 = \dfrac{F}{m_2} | m/s^2
:::
