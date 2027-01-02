---
izvirnik: 68e79d1e3711
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Luka is helping his uncle, who is laying screed in the bathroom. The mixture is still soft when Luka says: “It doesn't matter whether I step on it in my trainers or onto a wide board. The imprint will be just as deep, because I weigh the same in both cases.”

His uncle smiles, lays a board on the screed and steps onto it. Under the board there is only a barely visible imprint; the trainers would leave two deep hollows. Who is right, and why?

What matters is not only the force but also **how large the surface is** that it acts on. For this we have the quantity **pressure**. It explains a sharp chisel, the wide foundation of a house, the water supply in a block of flats and the thick wall of a dam. We will check Luka's claim in Example 2.

## Razlaga

**1. The same force, a different surface.** Put a brick on soft soil first flat, then upright. Its weight is the same both times, but upright the brick sinks in deeper, because the same force is spread over a smaller surface.

**Pressure** is the quotient of the force acting perpendicular to a surface and the area of that surface:

$$p = \frac{F}{S}$$

Here $p$ is the pressure, $F$ the force perpendicular to the surface and $S$ the area of the surface. For an object lying on horizontal ground, this force is its weight $F_g = m \cdot g$, where $g \approx 10\,\mathrm{N/kg}$.

*Hitri preizkus:* where is the pressure larger, with $100\,\mathrm{N}$ on $1\,\mathrm{m^2}$ or with $100\,\mathrm{N}$ on $0.5\,\mathrm{m^2}$? (With the second: $200\,\mathrm{Pa}$ instead of $100\,\mathrm{Pa}$.)

**2. The unit pascal.** If the force is in newtons and the area in square metres, the pressure is in **pascals**:

$$1\,\mathrm{Pa} = 1\,\frac{\mathrm{N}}{\mathrm{m^2}}$$

The pascal is a small unit: it is roughly the pressure of a sheet of paper lying on a table. That is why we often write $1\,\mathrm{kPa} = 1000\,\mathrm{Pa}$ or $1\,\mathrm{bar} = 100\,000\,\mathrm{Pa}$. Air pressure at sea level is about $100\,000\,\mathrm{Pa}$.

Convert areas in $\mathrm{cm^2}$ before calculating: $1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$.

*Hitri preizkus:* how many $\mathrm{m^2}$ is $50\,\mathrm{cm^2}$? ($0.005\,\mathrm{m^2}$.)

**3. Increasing or decreasing pressure.** Craftspeople make use of this every day:

| Where | Surface | Pressure | Why |
|---|---|---|---|
| chisel, nail, saw | very small | large | goes into the wood |
| board on screed | large | small | leaves no imprint |
| foundation under a wall | larger than the wall | smaller | the ground settles less |

In the simulation below (“Pressure on a surface and pressure in a liquid”), choose the brick and place it flat, then upright. Watch the contact area and the pressure: upright, the area is almost four times smaller and the pressure almost four times larger.

:::premisli
The wall of a house is $30\,\mathrm{cm}$ thick, and the concrete strip under it (the foundation) is $60\,\mathrm{cm}$ wide. Predict: how many times smaller is the pressure on the soil than it would be if the wall stood directly on the soil? Why does this matter to builders?
---
The foundation spreads the weight of the wall and the roof over twice the area, so the pressure on the soil is about half as large. The soil gives way less and the house settles less.
:::

**4. Liquids press in all directions.** Because of its weight, the water in a tank presses on the bottom, but also on the walls and on every object in it. This pressure acts **in all directions** and always perpendicular to the surface the liquid is touching. At the same depth the pressure is the same everywhere, and it increases with depth.

In the lab below (“Lab: hydrostatic pressure and the manometer”), lower the probe into the water and turn its membrane upwards, downwards and sideways. At the same depth the manometer shows the same value.

*Hitri preizkus:* in which direction does the water press on the side wall of a pool? (Perpendicular to the wall, outwards.)

**5. Hydrostatic pressure.** The pressure caused by the weight of a liquid at rest is **hydrostatic pressure**. Imagine a vertical column of liquid with area $S$, reaching from the surface down to the depth $h$. Its weight presses on the area $S$ below. From this we get (the derivation is in the section “More precisely”):

$$p = \rho \cdot g \cdot h$$

Here $\rho$ is the density of the liquid in $\mathrm{kg/m^3}$ and $h$ is the **depth below the surface** in metres. For water:

| Depth $h$ | Hydrostatic pressure $p$ |
|---|---|
| $1\,\mathrm{m}$ | $10\,000\,\mathrm{Pa}$ |
| $2\,\mathrm{m}$ | $20\,000\,\mathrm{Pa}$ |
| $5\,\mathrm{m}$ | $50\,000\,\mathrm{Pa}$ |
| $10\,\mathrm{m}$ | $100\,000\,\mathrm{Pa}$ |

Twice as deep means twice the pressure: pressure is directly proportional to depth. Every $10\,\mathrm{m}$ of water adds about as much as the air pressure.

*Hitri preizkus:* what is the hydrostatic pressure $4\,\mathrm{m}$ below the surface of water? ($40\,000\,\mathrm{Pa}$.)

**6. A narrow pipe or a wide pool?** The formula $p = \rho g h$ holds for every container. Test what this means:

:::premisli
A plumber has a narrow vertical pipe $4\,\mathrm{m}$ high and a wide pool $4\,\mathrm{m}$ deep. Both are full of water. Predict: where is the hydrostatic pressure at the bottom larger?
---
Nowhere, it is the same: $40\,000\,\mathrm{Pa}$. There is much more water in the pool, but it presses on a much larger bottom. On each square metre of the bottom presses a column of the same height $h$.
:::

So the shape of the container does not matter: the formula $p = \rho g h$ contains neither the area nor the volume of the water.

Air also presses on the surface of the liquid in an open container. The total pressure at depth is therefore $p_0 + \rho g h$, where $p_0$ is the air pressure. In the problems below we calculate only the hydrostatic part.

## Rešeni primeri

### Example 1: a brick on the ground

A brick with a weight of $40\,\mathrm{N}$ lies on the ground on a face with an area of $200\,\mathrm{cm^2}$. What pressure does it exert on the ground?

**Podatki:** $F = F_g = 40\,\mathrm{N}$, $S = 200\,\mathrm{cm^2}$
**Iščemo:** the pressure $p$ on the ground

:::formula
$p = \dfrac{F}{S}$, area in $\mathrm{m^2}$ ($1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$)
:::

**Rešitev:**

1. We convert the area to $\mathrm{m^2}$, because the pascal is defined with square metres: $S = 200 : 10\,000 = 0.02\,\mathrm{m^2}$.
2. The force on the ground is the weight of the brick, $F = 40\,\mathrm{N}$, because the brick is lying on horizontal ground.
3. $p = \dfrac{40\,\mathrm{N}}{0.02\,\mathrm{m^2}} = 2000\,\mathrm{Pa}$.
4. Answer: the brick presses on the ground with a pressure of $2000\,\mathrm{Pa} = 2\,\mathrm{kPa}$.

### Example 2: is Luka right?

Luka has a weight of $600\,\mathrm{N}$. The soles of his trainers have a total area of $400\,\mathrm{cm^2}$. The board is $1\,\mathrm{m}$ long and $0.3\,\mathrm{m}$ wide, and we neglect its weight. What pressure does Luka exert on the screed in his trainers, and what pressure on the board? By what factor do the pressures differ?

**Podatki:** $F = 600\,\mathrm{N}$, $S_1 = 400\,\mathrm{cm^2}$, board $1\,\mathrm{m} \times 0.3\,\mathrm{m}$
**Iščemo:** the pressures $p_1$ and $p_2$ and their ratio

:::formula
$p = \dfrac{F}{S}$, area of a rectangle $S = a \cdot b$
:::

**Rešitev:**

1. Trainers: $S_1 = 400 : 10\,000 = 0.04\,\mathrm{m^2}$, so $p_1 = \dfrac{600\,\mathrm{N}}{0.04\,\mathrm{m^2}} = 15\,000\,\mathrm{Pa}$.
2. Board: $S_2 = 1\,\mathrm{m} \cdot 0.3\,\mathrm{m} = 0.3\,\mathrm{m^2}$, so $p_2 = \dfrac{600\,\mathrm{N}}{0.3\,\mathrm{m^2}} = 2000\,\mathrm{Pa}$.
3. Ratio: $15\,000 : 2000 = 7.5$. The force is the same, but the area is $7.5$ times larger.
4. Answer: in trainers the pressure is $15\,000\,\mathrm{Pa}$, on the board $2000\,\mathrm{Pa}$, which is $7.5$ times smaller. Luka is not right: the same weight does not mean the same pressure.

### Example 3: a plug at the bottom of a tank

In the attic there is a tank with water $1.5\,\mathrm{m}$ deep. An opening in the bottom with an area of $20\,\mathrm{cm^2}$ is closed by a plug. With what force does the water press on the plug? We ignore air pressure, and the density of water is $1000\,\mathrm{kg/m^3}$.

**Podatki:** $h = 1.5\,\mathrm{m}$, $S = 20\,\mathrm{cm^2}$, $\rho = 1000\,\mathrm{kg/m^3}$, $g = 10\,\mathrm{N/kg}$
**Iščemo:** the force $F$ on the plug

:::formula
First $p = \rho \, g \, h$, then from $p = \dfrac{F}{S}$ it follows that $F = p \cdot S$
:::

**Rešitev:**

1. Pressure at the bottom: $p = 1000 \cdot 10 \cdot 1.5 = 15\,000\,\mathrm{Pa}$.
2. Area in $\mathrm{m^2}$: $S = 20 : 10\,000 = 0.002\,\mathrm{m^2}$.
3. We are looking for the force, so we rearrange the formula: $F = p \cdot S$.
4. $F = 15\,000 \cdot 0.002 = 30\,\mathrm{N}$.
5. Answer: the water presses on the plug with a force of $30\,\mathrm{N}$, about the same as the weight of an object with a mass of $3\,\mathrm{kg}$. That is why the plug must be fitted well.

### Example 4: your turn – how high is the water tower?

A manometer on a water pipe in a cellar shows a hydrostatic pressure of $150\,000\,\mathrm{Pa}$. How high above the cellar is the water surface in the water tower?

**Podatki:** $p = 150\,000\,\mathrm{Pa}$, $\rho = 1000\,\mathrm{kg/m^3}$, $g = 10\,\mathrm{N/kg}$
**Iščemo:** the height of the water surface $h$ above the pipe

:::formula
From $p = \rho \, g \, h$ it follows that $h = \dfrac{p}{\rho \cdot g}$
:::

**Rešitev:**

1. The height of the water surface above the pipe is exactly the depth of the pipe below the surface, that is $h$. So we divide $p = \rho g h$ by $\rho \cdot g$.
2. Denominator: $\rho \cdot g = 1000 \cdot 10 = 10\,000$.
3. Calculate $h$ yourself, then check:

:::premisli
What is $h = \dfrac{150\,000}{10\,000}$?
---
$h = 15\,\mathrm{m}$. It makes sense: every $10\,\mathrm{m}$ of water gives about $100\,000\,\mathrm{Pa}$.
:::

## Pogoste napake

- **“The same force, the same effect.”** That is what Luka thought. The effect on the ground depends on the pressure, not only on the force: the same weight on a surface $7.5$ times larger gives a pressure $7.5$ times smaller. Always ask how large the surface is, too.
- **The area stays in $\mathrm{cm^2}$.** Then the result is not in pascals but $10\,000$ times too small. Convert to $\mathrm{m^2}$ before calculating.
- **“More water, more pressure.”** Hydrostatic pressure depends only on density and depth, not on the amount of water or the shape of the container. More water gives a larger force on a larger bottom, but the pressure stays the same.
- **Depth from the bottom.** We measure $h$ from the surface down to the point, not from the bottom up.
- **“Water presses only downwards.”** It presses in all directions, including on the walls and upwards on an object below the surface. That is why water also presses on a dam, and because pressure increases with depth, the dam is thicker at the bottom.

## Povzetek

- Pressure is the quotient of the perpendicular force and the area: $p = \dfrac{F}{S}$. The unit is the pascal, $1\,\mathrm{Pa} = 1\,\mathrm{N/m^2}$.
- For the same force, a smaller surface means a larger pressure (a chisel), a larger surface a smaller one (a board, a foundation).
- Before calculating, convert $\mathrm{cm^2}$ to $\mathrm{m^2}$: $1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$.
- A liquid presses in all directions, perpendicular to surfaces; at the same depth the pressure is the same.
- Hydrostatic pressure: $p = \rho g h$, where $h$ is the depth below the surface. It does not depend on the shape of the container or the amount of liquid.
- In water the pressure increases by about $100\,000\,\mathrm{Pa}$ for every $10\,\mathrm{m}$.
- We get the force on a surface from $F = p \cdot S$.

## Drugače: Na sliki

Imagine a tower of stacked bags of water. The bottom bag carries everything above it, the top one almost nothing. It is the same in a tank: the deeper you are, the more water there is above you and the larger the pressure.

Now draw two containers: a tall narrow tube and a wide bowl, both filled to the height $h$. Above every square centimetre of the bottom stands a column of water of the same height. There are more columns in the bowl, but each one presses equally. So the pressure at the bottom is the same, while the force on the whole bottom is larger in the bowl.

For solids, draw the same brick twice: flat and upright. The arrow for the weight is equally long both times, but the surface under the brick is narrow when it is upright. The same arrow on a narrower surface means a larger pressure.

## Drugače: More precisely (derivation)

Take a vertical cylinder of liquid with base area $S$ and height $h$, from the surface down to the depth we are considering. The volume of the cylinder is $V = S \cdot h$ and the mass of the liquid in it is $m = \rho V = \rho S h$. Its weight is

$$F_g = m g = \rho S h g.$$

This weight presses on the area $S$ at the bottom of the cylinder, so the pressure is

$$p = \frac{F_g}{S} = \frac{\rho S h g}{S} = \rho g h.$$

The area $S$ cancels. So the pressure does not depend on the width of the cylinder or the shape of the container, but only on $\rho$, $g$ and $h$.

Why does a liquid also press sideways and upwards? The particles of a liquid move freely. If we squeeze them from above, they push out in all directions until the pressure at the same depth is the same everywhere. That is why the same $p$ also acts on a side wall and on the underside of a submerged object.

## Preveri se

? Which statement about pressure is correct?
- Pressure is another name for the force pressing on a surface.
~ Force and pressure are not the same: the same force gives a large pressure on a small surface and a small pressure on a large one.
+ Pressure tells you how large a force acts on each square metre of a surface; $1\,\mathrm{Pa} = 1\,\mathrm{N/m^2}$.
- Water at rest presses only downwards, on the bottom of the container.
~ Water presses in all directions, including on the walls and upwards. At the same depth the pressure is the same in all directions.
- Hydrostatic pressure is larger in a container that holds more water.
~ The amount of water does not matter; only the depth below the surface counts: $p = \rho g h$.
> Pressure is the quotient of force and area, $p = \dfrac{F}{S}$, so it tells you the force per unit area.

? A bag of cement with a weight of $250\,\mathrm{N}$ lies on the ground on a surface of $1250\,\mathrm{cm^2}$. What pressure does it exert on the ground?
- $0.2\,\mathrm{Pa}$
~ You left the area in $\mathrm{cm^2}$. Convert first: $1250\,\mathrm{cm^2} = 0.125\,\mathrm{m^2}$.
- $31.25\,\mathrm{Pa}$
~ You multiplied the force by the area. Pressure is a quotient: you divide the force by the area.
- $250\,\mathrm{Pa}$
~ That is just the weight of the bag. A force in newtons is not yet a pressure; you have to divide it by the area.
+ $2000\,\mathrm{Pa}$
> $S = 0.125\,\mathrm{m^2}$, $p = \dfrac{250\,\mathrm{N}}{0.125\,\mathrm{m^2}} = 2000\,\mathrm{Pa}$.

? A tank is filled with water to a height of $5\,\mathrm{m}$. Ana calculated the pressure at a point $2\,\mathrm{m}$ below the surface: “$h = 5\,\mathrm{m} - 2\,\mathrm{m} = 3\,\mathrm{m}$, so $p = 1000 \cdot 10 \cdot 3 = 30\,000\,\mathrm{Pa}$.” Where is the mistake?
- There is no mistake: we measure depth from the bottom up.
~ The pressure is caused by the water **above** the point, so we measure from the surface down.
+ The depth is $2\,\mathrm{m}$, because we measure it from the surface, so $p = 20\,000\,\mathrm{Pa}$.
- The area of the bottom of the tank is missing; without it we cannot calculate the pressure.
~ There is no area in $p = \rho g h$. The shape and size of the container do not affect hydrostatic pressure.
> Above the point there is $2\,\mathrm{m}$ of water: $p = 1000 \cdot 10 \cdot 2 = 20\,000\,\mathrm{Pa}$.

? A narrow tube with $3\,\mathrm{L}$ of water and a wide barrel with $200\,\mathrm{L}$ of water are filled to the same height $1\,\mathrm{m}$. Compare the hydrostatic pressure at the bottom of each.
- It is larger in the barrel because there is more water in it.
~ More water presses on a larger bottom, so only the total force on the bottom is larger, not the pressure.
- It is larger in the tube because the water is squeezed into a narrow space.
~ The water in the tube is not squeezed any more than in the barrel; above every point of the bottom there is a column of the same height as in the barrel.
+ It is the same in both.
> $p = \rho g h$ depends only on density and depth. Both have water up to $1\,\mathrm{m}$, so the pressure is $10\,000\,\mathrm{Pa}$ in both cases.

? A ladder is sinking into the soil in a waterlogged garden. A craftsman puts a wide board under its feet. Why does this help?
- It does not help, because the weight of the ladder stays the same.
~ The weight is indeed the same, but it is spread over a larger surface. Pressure is what matters, not only force.
+ The same weight acts on a larger surface, so the pressure on the soil is smaller.
- The board reduces the weight of the ladder.
~ The weight of the ladder depends on its mass and stays the same; the board adds its own weight, but spreads it all over a much larger surface.
> From $p = \dfrac{F}{S}$: for the same force a larger area means a smaller pressure, so the ladder does not sink.

:::simboli
p | pressure | p = \dfrac{F}{S} | Pa | in a liquid $p = \rho g h$ (hydrostatic pressure)
p_1 | pressure in trainers | p_1 = \dfrac{F}{S_1} | Pa
p_2 | pressure on the board | p_2 = \dfrac{F}{S_2} | Pa
p_0 | air pressure | | Pa | at sea level about $100\,000\,\mathrm{Pa}$
F | force perpendicular to the surface | F = p \cdot S | N
S | area of the surface | | m^2 | $1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$
S_1 | area of the soles | | m^2
S_2 | area of the board | S_2 = a \cdot b | m^2
a | length of the board | | m
b | width of the board | | m
F_g | weight | F_g = m \cdot g | N
m | mass | m = \rho \cdot V | kg
V | volume of the column of liquid | V = S \cdot h | m^3
\rho | density of the liquid | \rho = \dfrac{m}{V} | kg/m^3
g | acceleration due to gravity | | N/kg | about $10\,\mathrm{N/kg}$
h | depth below the surface | h = \dfrac{p}{\rho \cdot g} | m
:::
