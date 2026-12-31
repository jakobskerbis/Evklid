---
izvirnik: 7506a71cd431
stanje: preverjeno
demo: klada
avtor: AI
---

## Zakaj se tega učimo

Two scenes from the same Saturday shopping trip.

In the shop you push a crate with six bottles of water across the floor. An empty crate slides at a gentle nudge. A full one resists, and you have to push much harder.

Then you ride home on your bike with a new cardboard box strapped upright on the rack. When you speed up downhill, you feel the air pulling you back. Without the box this pull is much weaker.

The two scenes look completely different: one is about the floor, the other about air. What they have in common is something that costs you effort every day and sometimes money too: the substance touching an object **opposes its motion**. With the floor we call this force **friction**, in air or water **drag**. We will find out what each of them depends on.

## Razlaga

**Arrows on the crate.** Draw a crate on the floor. To its right, draw the arrow of your force, with which you pull. At the bottom edge, where the crate touches the floor, draw an arrow in the opposite direction: this is the **friction force**. It always lies along the contact surface and points against the sliding (or against the direction in which the object would slide).

The two surfaces are never perfectly smooth. Under a magnifying glass each has tiny bumps that catch between the bumps of the other surface. The harder the object presses on the surface below, the deeper the bumps catch.

**Measuring with a newton meter.** We attach a newton meter to the crate and pull it across the shop floor so that it slides steadily, without jerks. Then the pulling force and the friction force are balanced, so the newton meter shows exactly the friction force. Then we add bottles to the crate:

| weight of the crate $F_g$ [N] | friction force $F_{fr}$ [N] | $F_{fr} : F_g$ |
|---|---|---|
| 20 | 8 | 0,4 |
| 40 | 16 | 0,4 |
| 60 | 24 | 0,4 |

A crate twice as heavy, twice the friction. Three times as heavy, three times the friction. The ratio in the last column is the same all the time.

:::premisli
We turn the empty crate (first row of the table: weight $20\,\mathrm{N}$, friction $8\,\mathrm{N}$) onto its narrow side, so that only half as much surface touches the floor as before. What will the newton meter show? Make a prediction before you look.
---
About $8\,\mathrm{N}$ again. The crate presses on the smaller surface with the same force as it did on the larger one, since its weight has not changed. It presses harder on each square centimetre, but there are fewer of those centimetres; the two effects cancel out. Friction is almost independent of the contact area.
:::

**What else affects it.** We pull the same crate over three surfaces. On smooth tiles the friction is smaller than on the rubber mat at the entrance, and on an icy car park it almost disappears. So friction depends on the **type and roughness of both surfaces**.

**From rest to sliding.** In the simulation below (Friction when pulling a block), slowly increase the pulling force. Notice that at first the block stays at rest even though you are pulling it. The force that holds it in place is **static friction**; it grows together with your force up to a certain maximum value. When your force exceeds this maximum value, the block starts to slide, and from then on a slightly smaller force is enough to pull it. The maximum static friction is therefore larger than the sliding friction: a full crate is hardest to *get moving*, after that it goes more easily.

**Rolling.** A shopping trolley with a full load weighs more than a crate of water, yet you push it with ease. Its wheels roll, they do not slide. For the same weight, **rolling friction** is many times smaller than sliding friction.

**Drag.** Air and water do not press on an object the way the floor does; the object has to push them aside as it moves. The drag force depends on:

- **speed**: at twice the speed, the drag is about four times larger;
- **the size of the frontal area** that the object turns towards the direction of motion (a box standing upright, a cyclist sitting up);
- **shape**: a rounded, elongated object (a drop, a fish) has less drag than a flat one;
- **the substance around the object**: drag is much larger in water than in air.

Drag does not depend on weight, though. An empty and a full box of the same shape have the same drag at the same speed.

:::premisli
A cyclist with a box on the rack speeds up from $10\,\mathrm{km/h}$ to $30\,\mathrm{km/h}$. By approximately what factor does the air resistance increase? Why not by a factor of three?
---
About nine ($3 \cdot 3 = 9$). At a higher speed the object pushes aside more air every second, and it pushes each bit of air aside faster. The two effects multiply.
:::

**Symbols at the end.** We call the ratio from the table the **coefficient of friction** $k_{fr}$. It is a number without a unit and tells you how “grippy” the two surfaces are. The force with which an object presses perpendicularly on the surface below it is the **normal force** $F_N$. On horizontal ground it is equal to the weight, $F_N = F_g$. So we get:

$$F_{fr} = k_{fr} \cdot F_N$$

For wood on wood $k_{fr}$ is around $0.3$, for rubber on dry concrete around $0.7$, for metal on ice only around $0.05$.

## Rešeni primeri

### Example 1: a pack of nappies

You push a pack of nappies with a weight of $90\,\mathrm{N}$ across the shop floor. The coefficient of friction between the cardboard and the tiles is $0.3$. With what force do you have to push for the pack to slide at a constant speed?

**Podatki:** $F_g = 90\,\mathrm{N}$, $k_{fr} = 0.3$, the floor is horizontal
**Iščemo:** the friction force $F_{fr}$ (your force must be equally large)

:::formula
$F_{fr} = k_{fr} \cdot F_N$, on a horizontal floor $F_N = F_g$
:::

**Rešitev:**

1. The floor is horizontal, so the pack presses on it with its whole weight: $F_N = 90\,\mathrm{N}$.
2. $F_{fr} = 0.3 \cdot 90\,\mathrm{N} = 27\,\mathrm{N}$.
3. When sliding at a constant speed, your force and friction are balanced, so they are equally large.
4. Answer: you have to push with a force of $27\,\mathrm{N}$.

### Example 2: a trolley at the checkout

You push a full shopping trolley towards the checkout with a force of $35\,\mathrm{N}$. Rolling friction and drag together oppose the motion with a force of $20\,\mathrm{N}$. What is the resultant force, and what happens to the trolley? With what force would you have to push it for it to move at a constant speed?

**Podatki:** $F = 35\,\mathrm{N}$ (forwards), $F_{fr} = 20\,\mathrm{N}$ (backwards)
**Iščemo:** the resultant $R$ and the force for motion at a constant speed

:::formula
Forces in opposite directions: $R = F - F_{fr}$, in the direction of the larger force
:::

**Rešitev:**

1. The forces lie on the same line and point in opposite directions, so we subtract them: $R = 35\,\mathrm{N} - 20\,\mathrm{N} = 15\,\mathrm{N}$.
2. The resultant points forwards, in the direction of the larger force, so the trolley accelerates.
3. For motion at a constant speed the forces must be balanced, $R = 0$; your force must be equal to the friction, $20\,\mathrm{N}$.
4. Answer: the resultant is $15\,\mathrm{N}$ forwards and the trolley accelerates. It would move at a constant speed with a force of $20\,\mathrm{N}$.

### Example 3: a box of flour

You push a cardboard box with a weight of $50\,\mathrm{N}$ along a counter. When it slides at a constant speed, the newton meter shows $15\,\mathrm{N}$. Then you put another $3\,\mathrm{kg}$ of flour into it. What is the friction force now?

**Podatki:** $F_{g1} = 50\,\mathrm{N}$, $F_{tr1} = 15\,\mathrm{N}$, added mass $m = 3\,\mathrm{kg}$, $g = 9.81\,\mathrm{N/kg}$
**Iščemo:** the new friction force $F_{tr2}$

:::formula
$k_{fr} = \dfrac{F_{fr}}{F_N}$, then $F_{tr2} = k_{fr} \cdot F_{N2}$
:::

**Rešitev:**

1. We get the coefficient from the first measurement, since the counter and the cardboard have not changed: $k_{fr} = \dfrac{15\,\mathrm{N}}{50\,\mathrm{N}} = 0.3$.
2. The weight of the flour, because the friction formula needs a force, not a mass: $F_g = 3\,\mathrm{kg} \cdot 9.81\,\mathrm{N/kg} = 29.43\,\mathrm{N}$.
3. The new normal force: $F_{N2} = 50\,\mathrm{N} + 29.43\,\mathrm{N} = 79.43\,\mathrm{N}$.
4. $F_{tr2} = 0.3 \cdot 79.43\,\mathrm{N} \approx 23.8\,\mathrm{N}$.
5. Answer: the friction force increases to about $23.8\,\mathrm{N}$.

### Example 4: your turn

A pack of mineral water has a mass of $9\,\mathrm{kg}$. You push it across tiles, and the coefficient of friction is $0.25$. What is the friction force? Round to one decimal place.

**Podatki:** $m = 9\,\mathrm{kg}$, $k_{fr} = 0.25$, $g = 9.81\,\mathrm{N/kg}$
**Iščemo:** the friction force $F_{fr}$

:::formula
$F_g = m \cdot g$, then $F_{fr} = k_{fr} \cdot F_N$ with $F_N = F_g$
:::

**Rešitev:**

1. First the weight, because the mass is given: $F_g = 9\,\mathrm{kg} \cdot 9.81\,\mathrm{N/kg} = 88.29\,\mathrm{N}$.
2. The floor is horizontal, so $F_N = 88.29\,\mathrm{N}$.
3. Calculate the last step yourself:

:::premisli
What is $F_{fr} = 0.25 \cdot 88.29\,\mathrm{N}$?
---
$F_{fr} \approx 22.1\,\mathrm{N}$ (exactly $22.0725\,\mathrm{N}$).
:::

## Pogoste napake

- **“A wider surface, more friction.”** It seems that a larger surface “grips” more. But on a larger surface the same weight is spread over more places, so each part presses less hard. Friction depends on the normal force and the type of surfaces, not on the contact area.
- **Mass instead of weight.** Anyone who puts $9\,\mathrm{kg}$ into $F_{fr} = k_{fr} \cdot F_N$ gets $2.25$ and thinks that these are newtons. The normal force is a force in N. First multiply the mass by $g$.
- **“Friction is always $k_{fr} \cdot F_N$.”** Even when you only gently push a crate with a weight of $100\,\mathrm{N}$ ($k_{fr} = 0.3$) with $5\,\mathrm{N}$ and it does not move? Then it is held by static friction, which is equal to your force, $5\,\mathrm{N}$. The formula applies to sliding.
- **“Friction is only harmful.”** Without friction you could not walk, a bike could not brake and the conveyor belt at the checkout would not carry the products. We reduce friction where it gets in our way (wheels, oil) and increase it where we need it (the tread on shoes).
- **“A heavier object has more air resistance.”** Drag depends on speed, frontal area and shape. We take weight into account for friction with the ground, but not for air resistance.

## Povzetek

- Friction is a force at the contact surface of two objects; it points against the sliding.
- Friction force: $F_{fr} = k_{fr} \cdot F_N$. It depends on the normal force (on horizontal ground $F_N = F_g$) and on the type and roughness of the surfaces, and hardly at all on the contact area.
- Static friction holds an object at rest; the maximum static friction is larger than sliding friction. Rolling friction is much smaller than sliding friction.
- The drag of air or water increases with speed (at twice the speed about four times) and with frontal area, and depends on shape; it is larger in water than in air. It does not depend on weight.
- In motion at a constant speed the pulling force is balanced by friction and drag.

## Drugače: Z analogijo

Friction is like two shoe brushes placed one on top of the other with their bristles together. If you pull them apart sideways without pressing, they slide easily. If you press the top one with your palm, the bristles mesh deeply and pulling is hard. The pressing is the normal force $F_N$, while the density and hardness of the bristles are like the type of surfaces, which is described by $k_{fr}$.

Drag is like pushing your way through a crowd on the first day of the sales. If you walk slowly, you get around people without effort. If you run, you hit more people every second, and each one harder. If you carry wide bags, you push more people aside at once. Speed and width, not the weight of the bags, decide how hard it is to get through.

The comparison has its limits: surfaces have no bristles, they are only rough, and air is not people who would step aside by themselves.

## Drugače: Iz vsakdanjega življenja

- **A roof box on a car.** On the motorway it increases the frontal area, so fuel consumption goes up, often by a tenth or more. On a long trip to the seaside this means a few euros more for fuel. Anyone who does not need it takes it off.
- **The conveyor belt at the checkout.** When the rubber belt starts moving, static friction pulls the bag of oranges along so that it does not stay behind.
- **A shopping trolley.** Wheels turn sliding into rolling. That is why you can push a full trolley with a few tens of newtons, even though it weighs more than a hundred newtons.
- **A cyclist leans down.** This reduces the frontal area and with it the air resistance, so the cyclist rides faster with the same power.
- **Winter tyres and sand on the pavement.** Both increase friction so that a car can brake and a pedestrian does not slip.

## Preveri se

? When the conveyor belt at the checkout starts moving, a bag of oranges moves off with it and does not slide on the belt. Which force pulls it along?
- Air resistance
~ Air resistance acts against the motion, so it would slow the bag down, not pull it forwards.
+ The static friction force between the bag and the belt
- The sliding friction force
~ The bag does not slide on the belt; it is at rest relative to it. An object at rest is held by static friction.
- The weight of the bag
~ Weight points vertically downwards, but the bag has to be pulled horizontally, in the direction of the belt.
> The bag is at rest relative to the belt, so it is pulled along by static friction, which acts at the contact surface and prevents slipping.

? The same cyclist rides at the same speed. Order the cases from the **smallest** to the **largest** air resistance: A leaning down without luggage, B sitting up without luggage, C sitting up with a box standing upright on the rack.
- C, B, A
~ That is the order from the largest to the smallest. The box increases the frontal area, so C has the largest drag.
- A, C, B
~ A box standing upright does not reduce drag, it increases it, because it increases the frontal area.
+ A, B, C
- They all have the same drag because the speed is the same.
~ Speed is only one factor. At the same speed, the frontal area also matters, and it is different in all three cases.
> Drag increases with frontal area: a cyclist leaning down has the smallest, one sitting up a larger one, and one sitting up with a box the largest.

? You turn a crate of water lying on its wide side onto its narrow side. The mass stays the same. What happens to the sliding friction force on the same floor?
- It increases, because the pressure on the floor is larger.
~ It does press harder on each square centimetre, but there are fewer of those centimetres. The total normal force is the same.
- It decreases, because the contact surface is smaller.
~ Friction does not depend on the contact area, but on the normal force and the type of surfaces.
+ It stays almost the same.
> The normal force (weight) and the type of surfaces have not changed, so $F_{fr} = k_{fr} \cdot F_N$ is the same.

? A box with a weight of $150\,\mathrm{N}$ slides across the floor, and the coefficient of friction is $0.2$. What is the friction force?
- $750\,\mathrm{N}$
~ That is $150 : 0.2$. You multiply the normal force by the coefficient of friction, you do not divide by it.
- $150\,\mathrm{N}$
~ That is the whole weight. Friction is only a part of the normal force, as large a part as the coefficient says.
+ $30\,\mathrm{N}$
> $F_{fr} = k_{fr} \cdot F_N = 0.2 \cdot 150\,\mathrm{N} = 30\,\mathrm{N}$.

? A crate with a mass of $20\,\mathrm{kg}$ slides across a horizontal floor, $k_{fr} = 0.3$. What is the friction force? ($g = 9.81\,\mathrm{N/kg}$)
- $6\,\mathrm{N}$
~ You used the mass in kilograms. The normal force is the weight: first $m \cdot g$.
- $196.2\,\mathrm{N}$
~ That is the weight of the crate, the normal force. You still have to multiply it by the coefficient of friction.
+ $58.9\,\mathrm{N}$
> $F_N = F_g = 20\,\mathrm{kg} \cdot 9.81\,\mathrm{N/kg} = 196.2\,\mathrm{N}$, then $F_{fr} = 0.3 \cdot 196.2\,\mathrm{N} \approx 58.9\,\mathrm{N}$.

:::simboli
F_{fr} | friction force | F_{fr} = k_{fr} \cdot F_N | N | points against the sliding
k_{fr} | coefficient of friction | k_{fr} = \dfrac{F_{fr}}{F_N} | – | depends on the type of surfaces
F_N | normal force (perpendicular to the surface) | | N | on horizontal ground $F_N = F_g$
F_g | weight | F_g = m \cdot g | N
m | mass | | kg
g | gravitational acceleration | | N/kg | on the Earth $9.81\,\mathrm{N/kg}$
F | force with which you push | | N
R | resultant force | R = F - F_{fr} | N | forces in opposite directions
F_{g1} | weight of the box without flour | | N
F_{tr1} | friction force on the box without flour | | N
F_{N2} | normal force of the box with flour | | N
F_{tr2} | friction force on the box with flour | F_{tr2} = k_{fr} \cdot F_{N2} | N
:::
