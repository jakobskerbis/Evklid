---
izvirnik: 705128a0aea7
stanje: preverjeno
demo: gostota
avtor: AI
---

## Zakaj se tega učimo

In front of a shop there is a tub of icy water with cans of drink in it. The regular colas are lying on the bottom. The diet ones, in exactly the same cans and at the same price, are floating on the surface.

This seems wrong. The cans are the same size, made of the same metal, and both contain $0.33\,\mathrm{L}$ of drink. They differ only in sugar: a regular cola has about $35\,\mathrm{g}$ of it, a diet one almost none. How can a little sugar decide whether a can sinks?

The answer lies in the force that water exerts on every object in it: **upthrust**. It explains why a steel ship floats, why it is easier to swim in the sea than in a lake and why an old egg floats while a fresh one sinks.

## Razlaga

**A cube under water.** Imagine a cube with an edge of $10\,\mathrm{cm}$, submerged so that its top face is $10\,\mathrm{cm}$ below the surface and its bottom face $20\,\mathrm{cm}$. Water presses on it from all sides, perpendicular to each face. The forces on the left and right sides are equal and opposite, so they cancel out. At the top and bottom it is different, because pressure increases with depth ($p = \rho g h$). Each face has an area of $S = 0.01\,\mathrm{m^2}$, and the force on it is pressure times area, $F = p \cdot S$:

| face | depth | water pressure | force on the face |
|---|---|---|---|
| top (force downwards) | $0.1\,\mathrm{m}$ | $981\,\mathrm{Pa}$ | $9.81\,\mathrm{N}$ |
| bottom (force upwards) | $0.2\,\mathrm{m}$ | $1962\,\mathrm{Pa}$ | $19.62\,\mathrm{N}$ |

The water pushes harder from below than from above. The resultant of the two forces points upwards and is $19.62\,\mathrm{N} - 9.81\,\mathrm{N} = 9.81\,\mathrm{N}$. This is **upthrust**: the force with which a liquid pushes a submerged object upwards.

:::premisli
We lower the cube another $20\,\mathrm{cm}$. Will the upthrust be larger, smaller or the same? Why?
---
The same. The pressure on the top face increases, but the pressure on the bottom face increases by the same amount: the forces are now $29.43\,\mathrm{N}$ and $39.24\,\mathrm{N}$, and the difference is again $9.81\,\mathrm{N}$. Once an object is completely under water, the upthrust does not depend on depth.
:::

**What $9.81\,\mathrm{N}$ means.** A cube with an edge of $10\,\mathrm{cm}$ has a volume of $1\,\mathrm{dm^3} = 1\,\mathrm{L}$. That is how much water the cube has pushed out of the space it now takes up itself; we say that it has **displaced** it. A litre of water has a mass of $1\,\mathrm{kg}$ and a weight of exactly $9.81\,\mathrm{N}$. So the upthrust is equal to the weight of the water that would be in the cube's place.

This holds for every object and every liquid. We call this rule **Archimedes' principle**: the upthrust is equal to the weight of the displaced liquid. The upthrust does not depend on what the object is made of or on its weight. It depends on the volume of the submerged part and on the density of the liquid.

**A newton meter in water.** We hang an object on a newton meter and take the reading in air and then in water. In water the newton meter shows less, because the upthrust takes over part of the weight:

| what we measure | newton meter reading |
|---|---|
| in air | weight of the object $F_g$ |
| in water | $F_g - F_{b}$ |
| difference | upthrust $F_{b}$ |

Check this in the simulation below (Upthrust and Archimedes' principle): slowly lower the object into the water and watch the newton meter. The reading falls until the object is completely submerged, then it stays the same, just as the calculation with the cube predicted.

**Does it float or sink?** Two forces act on an object that we release under water: its weight downwards and the upthrust upwards. As with any two opposite forces, the larger one decides. Instead of the forces we can also compare the densities: a completely submerged object displaces exactly its own volume of water, so this water is heavier than the object precisely when the object is less dense than water.

| forces (object completely under water) | densities | what happens |
|---|---|---|
| upthrust larger than weight | object less dense than the liquid | it rises to the surface |
| upthrust equal to weight | equal densities | it stays suspended |
| upthrust smaller than weight | object denser than the liquid | it sinks |

An object that rises stops at the surface when just enough of its volume is under water for the upthrust to be equal to its weight. The forces are then balanced. That is why a piece of wood floats half submerged, and an iceberg almost completely submerged.

:::premisli
Steel is almost eight times as dense as water, and a nail sinks. So why does a steel ship float?
---
A ship is hollow. With its steel walls and the air inside, it takes up an enormous volume, so it displaces a lot of water and the upthrust is large. The average density of the ship (steel and air together) is less than the density of water. A nail of the same mass displaces only a little water.
:::

**From words to a formula.** The weight of the displaced liquid is its mass multiplied by $g$, and its mass is density times volume. So we get:

$$F_{b} = \rho_t \cdot g \cdot V$$

Here $\rho_t$ is the density of the liquid (not of the object!), $V$ is the volume of the submerged part of the object in $\mathrm{m^3}$ and $g = 9.81\,\mathrm{N/kg}$.

## Rešeni primeri

### Example 1: a bicycle lock

You hang a new bicycle lock on a newton meter. In air it shows $7.8\,\mathrm{N}$, and when you submerge the lock completely in water it shows $6.8\,\mathrm{N}$. What is the upthrust?

**Podatki:** reading in air $F_g = 7.8\,\mathrm{N}$, reading in water $F_1 = 6.8\,\mathrm{N}$
**Iščemo:** the upthrust $F_{b}$

:::formula
$F_{b} = F_g - F_1$
:::

**Rešitev:**

1. In water the newton meter shows less because the upthrust pushes the lock upwards; the difference is exactly the upthrust.
2. $F_{b} = 7.8\,\mathrm{N} - 6.8\,\mathrm{N} = 1.0\,\mathrm{N}$.
3. Answer: the upthrust on the lock is $1.0\,\mathrm{N}$.

### Example 2: a potato on a newton meter

A potato with a volume of $200\,\mathrm{cm^3}$ has a weight of $2.16\,\mathrm{N}$. What upthrust acts on it when it is completely under water? What does the newton meter show then?

**Podatki:** $V = 200\,\mathrm{cm^3}$, $F_g = 2.16\,\mathrm{N}$, $\rho_t = 1000\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{N/kg}$
**Iščemo:** the upthrust $F_{b}$ and the newton meter reading $F_1$

:::formula
$F_{b} = \rho_t \cdot g \cdot V$, then $F_1 = F_g - F_{b}$
:::

**Rešitev:**

1. We convert the volume to $\mathrm{m^3}$, because the density is in $\mathrm{kg/m^3}$: $200\,\mathrm{cm^3} = 0.0002\,\mathrm{m^3}$.
2. $F_{b} = 1000\,\mathrm{kg/m^3} \cdot 9.81\,\mathrm{N/kg} \cdot 0.0002\,\mathrm{m^3} \approx 1.96\,\mathrm{N}$.
3. $F_1 = 2.16\,\mathrm{N} - 1.96\,\mathrm{N} = 0.20\,\mathrm{N}$.
4. Answer: the upthrust is about $1.96\,\mathrm{N}$, and in water the newton meter shows only $0.20\,\mathrm{N}$. The potato is almost as “light” as water, but it still sinks.

### Example 3: the secret of the can

Let us take approximate data for a full can of regular cola: outer volume $360\,\mathrm{cm^3}$, mass $370\,\mathrm{g}$. Does it sink in water? What is the largest mass the can could have without sinking?

**Podatki:** $V = 360\,\mathrm{cm^3}$, $m = 370\,\mathrm{g}$, $\rho_t = 1000\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{N/kg}$
**Iščemo:** a comparison of $F_{b}$ and $F_g$; the largest mass $m_{max}$

:::formula
$F_{b} = \rho_t \cdot g \cdot V$ and $F_g = m \cdot g$; the object does not sink if $F_{b} \ge F_g$
:::

**Rešitev:**

1. We convert: $V = 0.00036\,\mathrm{m^3}$ and $m = 0.37\,\mathrm{kg}$.
2. Upthrust when the can is completely under water: $F_{b} = 1000 \cdot 9.81 \cdot 0.00036 \approx 3.53\,\mathrm{N}$.
3. Weight: $F_g = 0.37 \cdot 9.81 \approx 3.63\,\mathrm{N}$.
4. The weight is larger than the upthrust, so the can sinks.
5. Largest mass: the upthrust must be at least equal to the weight, so the mass of the can must be at most equal to the mass of the displaced water, $m_{max} = 1000\,\mathrm{kg/m^3} \cdot 0.00036\,\mathrm{m^3} = 0.36\,\mathrm{kg}$.
6. Answer: the regular cola sinks. In order not to sink, the can may have a mass of at most $360\,\mathrm{g}$ (then it just stays suspended); the diet one, which without sugar is lighter by more than $10\,\mathrm{g}$, manages this.

### Example 4: your turn

An egg from a shop has a mass of $60\,\mathrm{g}$ and a volume of $55\,\mathrm{cm^3}$. In ordinary water it sinks. Does it float in salt water with a density of $1150\,\mathrm{kg/m^3}$?

**Podatki:** $m = 60\,\mathrm{g}$, $V = 55\,\mathrm{cm^3}$, $\rho_t = 1150\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{N/kg}$
**Iščemo:** whether the upthrust is larger than the weight

:::formula
$F_g = m \cdot g$ and $F_{b} = \rho_t \cdot g \cdot V$
:::

**Rešitev:**

1. We convert: $m = 0.06\,\mathrm{kg}$, $V = 0.000055\,\mathrm{m^3}$.
2. Weight of the egg: $F_g = 0.06 \cdot 9.81 \approx 0.59\,\mathrm{N}$.
3. Calculate the upthrust in salt water and compare it with the weight:

:::premisli
What is $F_{b} = 1150 \cdot 9.81 \cdot 0.000055$, and what happens to the egg?
---
$F_{b} \approx 0.62\,\mathrm{N}$. That is more than the weight $0.59\,\mathrm{N}$, so the egg floats in salt water. In ordinary water the upthrust would be only about $0.54\,\mathrm{N}$, which is why it sinks there.
:::

## Pogoste napake

- **Density of the object instead of density of the liquid.** For the potato, someone might put the density of the potato into $F_{b} = \rho_t \cdot g \cdot V$. Upthrust is the weight of the displaced *liquid*, so the density of water, oil or salt water belongs in the formula.
- **A heavier object has a larger upthrust.** A lock and a lump of modelling clay of the same volume displace the same amount of water and have the same upthrust. Weight decides only whether the object sinks, not how large the upthrust is.
- **Deeper means more upthrust.** It is true that pressure increases with depth, but by the same amount on the top and bottom faces, so the difference between the forces stays the same. Once the object is completely below the surface, the upthrust no longer changes.
- **The whole volume of a floating object.** For a floating object only the submerged part counts. Anyone who uses the whole volume of a piece of wood gets an upthrust larger than the weight, even though the wood is floating calmly in equilibrium.
- **Cubic centimetres in the formula.** If you put in $300$ instead of $0.0003\,\mathrm{m^3}$, you get an upthrust that is a million times too large. Convert to $\mathrm{m^3}$ before calculating.

## Povzetek

- A liquid acts on a submerged object with an upward force, the upthrust $F_{b}$; it arises because the pressure is larger at the bottom than at the top.
- Archimedes' principle: the upthrust is equal to the weight of the displaced liquid, $F_{b} = \rho_t \cdot g \cdot V$.
- The upthrust depends on the density of the liquid and the volume of the submerged part, not on the weight of the object and not on depth (once the object is completely under water).
- Newton meter: the upthrust is the difference between the readings in air and in the liquid.
- A completely submerged object rises if the upthrust is larger than its weight, stays suspended if the forces are equal, and sinks if the upthrust is smaller. A floating object is in equilibrium: $F_{b} = F_g$.

## Drugače: Z analogijo

Imagine a seesaw. On one seat you put the object, on the other “the water that would be in its place”: exactly as much water as the volume of the object. Whichever seat is heavier goes down.

- A can of regular cola is heavier than its “water double”, so it falls to the bottom.
- The diet one is lighter, so the water pushes it upwards.
- A ship has an enormous water double (all the water that would fill its hull), so it wins even though it is made of steel.

The seesaw does not tell you *how much* of an object is below the surface when it floats. Equilibrium tells you that: the object sinks in only until the double of the submerged part is as heavy as the whole object.

## Drugače: Iz vsakdanjega življenja

- **Eggs from the shop.** A fresh egg sinks in a glass of water. In an older one an air bubble builds up inside; the volume stays the same but the mass gets smaller, so it lifts or floats.
- **A cargo ship.** The more it is loaded, the lower it sits in the water, since it has to displace more water for a larger weight. On its hull there are lines showing how far it may be loaded.
- **A life jacket.** Filled with light foam or air, it increases the volume of the body with almost no added weight, so together they float.
- **Sea versus lake.** Salt water is denser, so for the same submerged volume the upthrust is larger. In the Dead Sea a person lies on the water as if on a cushion.
- **A fish with a swim bladder.** When it inflates the bladder, its volume and the upthrust increase, so it rises; when it empties the bladder, it goes down.

## Preveri se

? You hang a stone on a newton meter: in air it shows $9\,\mathrm{N}$, in water $6\,\mathrm{N}$. What does the difference of $3\,\mathrm{N}$ mean?
- The weight of the stone
~ The weight of the stone is $9\,\mathrm{N}$, which is what the newton meter shows in air. The difference appears only in water.
+ The upthrust with which the water pushes the stone upwards
- The friction force between the stone and the water
~ The stone is at rest in the water, so no drag or friction acts on it. The smaller reading is caused by the upward force of the water.
> The difference between the readings in air and in the liquid is the upthrust: $F_{b} = 9\,\mathrm{N} - 6\,\mathrm{N} = 3\,\mathrm{N}$.

? We submerge a piece of iron with a volume of $1\,\mathrm{L}$ completely in oil ($900\,\mathrm{kg/m^3}$), water ($1000\,\mathrm{kg/m^3}$) and salt water ($1100\,\mathrm{kg/m^3}$). Order the liquids from the **largest** to the **smallest** upthrust.
+ salt water, water, oil
- oil, water, salt water
~ You reversed the order. For the same volume, a denser liquid gives a larger upthrust.
- The upthrust is the same in all three, since it is the same piece of iron.
~ Upthrust does not depend on the material of the object, but it does depend on the density of the liquid.
> The volume is the same, so $\rho_t$ decides: about $10.79\,\mathrm{N}$ in salt water, $9.81\,\mathrm{N}$ in water, about $8.83\,\mathrm{N}$ in oil.

? A ball is floating on water and you push it completely below the surface with your hand. What happens to the upthrust?
- It stays the same, because the weight of the ball has not changed.
~ Upthrust does not depend on weight but on the displaced volume, and that has increased.
- It decreases, because the ball is deeper.
~ For a completely submerged object depth does not affect the upthrust, but here the submerged volume increases.
+ It increases, because the ball displaces more water.
> While it was floating, only part of the ball was under water. When you push it under, it displaces more water, the upthrust becomes larger than the weight, and when you let go, it shoots upwards.

? An object with a volume of $300\,\mathrm{cm^3}$ is completely under water. What is the upthrust? ($g = 9.81\,\mathrm{N/kg}$)
- $2\,943\,000\,\mathrm{N}$
~ You put in the volume in $\mathrm{cm^3}$. Convert first: $300\,\mathrm{cm^3} = 0.0003\,\mathrm{m^3}$.
- $0.3\,\mathrm{N}$
~ That is the mass of the displaced water in kilograms ($0.3\,\mathrm{kg}$). To get the force, multiply it by $g$ as well.
+ $2.94\,\mathrm{N}$
> $F_{b} = 1000\,\mathrm{kg/m^3} \cdot 9.81\,\mathrm{N/kg} \cdot 0.0003\,\mathrm{m^3} \approx 2.94\,\mathrm{N}$.

? You hold an object with a volume of $2\,\mathrm{dm^3}$ and a mass of $1.5\,\mathrm{kg}$ completely under water and let go. What is the resultant of the weight and the upthrust at that moment? ($g = 9.81\,\mathrm{N/kg}$)
- $19.6\,\mathrm{N}$ upwards
~ That is only the upthrust. The weight acts against it, and you have to subtract it.
- $34.3\,\mathrm{N}$ upwards
~ Weight and upthrust point in opposite directions, so we subtract them, not add them.
- $4.9\,\mathrm{N}$ downwards
~ The size is right, the direction is not: the resultant points in the direction of the larger force, which here is the upthrust.
+ $4.9\,\mathrm{N}$ upwards
> $F_{b} = 1000 \cdot 9.81 \cdot 0.002 = 19.62\,\mathrm{N}$, $F_g = 1.5 \cdot 9.81 \approx 14.72\,\mathrm{N}$. The difference, about $4.9\,\mathrm{N}$, points upwards, so the object rises.

:::simboli
F_{b} | upthrust | F_{b} = \rho_t \cdot g \cdot V | N | points vertically upwards
\rho_t | density of the liquid | | kg/m^3 | not the density of the object
\rho | density of the liquid | | kg/m^3 | in $p = \rho g h$
g | gravitational acceleration | | N/kg | on the Earth $9.81\,\mathrm{N/kg}$
V | volume of the submerged part of the object | | m^3 | equal to the volume of the displaced liquid
p | pressure in the liquid | p = \rho g h | Pa
h | depth below the surface | | m
S | area of the face | | m^2
F_g | weight of the object | F_g = m \cdot g | N
m | mass of the object | | kg
F_1 | newton meter reading in water | F_1 = F_g - F_{b} | N
m_{max} | largest mass at which the object does not yet sink | m_{max} = \rho_t \cdot V | kg
:::
