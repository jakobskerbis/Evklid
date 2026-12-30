---
izvirnik: 6f9c0bfc06aa
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the seaside in summer you dive to the bottom, which is $4.0\,\mathrm{m}$ below the surface. Already halfway down you feel pressure in your ears. By how much is the pressure at the bottom greater than at the surface?

The second puzzle comes from the northern seas. An iceberg is a huge piece of ice, and yet it floats. Only about a tenth of it shows above the water; everything else is hidden below the surface. Why exactly a tenth?

From primary school you already know pressure as the quotient of force and area ($p = F/S$) and the density of a substance ($\rho = m/V$). You also know that your ears “pop” when you dive deep, and that wood floats while a stone sinks.

Both phenomena come from the same idea: the pressure in a liquid increases with depth. From this follow **hydrostatic pressure** and **Archimedes' principle**. Example 1 answers the question about your ears, and Example 3 the question about the iceberg.

## Razlaga

**Remember: mass and density.** **Mass** $m$ tells you how much matter there is in a body and is a measure of its inertia: a body with a larger mass is harder to accelerate. The unit is the kilogram. The mass of a body is the same everywhere; on the Moon only its weight is smaller. **Density** $\rho$ tells you the mass of a unit volume of a substance:

$$\rho = \frac{m}{V}$$

The unit is $\mathrm{kg/m^3}$. You will often also meet $\mathrm{g/cm^3}$: $1\,\mathrm{g/cm^3} = 1000\,\mathrm{kg/m^3}$, which is also $1\,\mathrm{kg/L}$. Density is a property of the **substance**, not of the body: an iron nail and an iron rail have the same density, although their masses are very different. It also depends on temperature: most substances expand when heated, so their density decreases. For a body made of several substances (a ship with air in its hull) we use the **average density**: we divide the total mass by the total volume.

| substance | $\rho$ [kg/m³] |
|---|---|
| air (20 °C) | $1.2$ |
| oil | $920$ |
| ice | $920$ |
| water | $1000$ |
| seawater | $1025$ |
| aluminium | $2700$ |
| iron | $7800$ |
| lead | $11\,300$ |

**1. Pressure.** Pressure is the quotient of the force perpendicular to a surface and the area of that surface:

$$p = \frac{F}{S}$$

The unit is the pascal: $1\,\text{Pa} = 1\,\text{N/m}^2$. We often also use $1\,\text{bar} = 100\,000\,\text{Pa}$. Air pressure at sea level is approximately $1\,\text{bar}$.

*Hitri preizkus:* what pressure do you exert on the ground if you stand with a weight of $600\,\mathrm{N}$ on soles with a total area of $0.040\,\mathrm{m^2}$? ($600 / 0.040 = 15\,000\,\mathrm{Pa}$.)

**2. Is it the amount of water that matters?** On a shelf stand a tall bottle with $1.5\,\mathrm{L}$ of water and a low, wide canister with $5\,\mathrm{L}$ of water. Where does the water press harder on the bottom? The water in the bottle is $0.30\,\mathrm{m}$ high, and its base has an area of $0.0050\,\mathrm{m^2}$. The canister has a base with an area of $0.020\,\mathrm{m^2}$, and the water in it is $0.25\,\mathrm{m}$ high. We simplify the bottle to a cylinder (we neglect the narrowing at the neck). Both containers then have vertical walls, so the pressure at the bottom is the weight of the water divided by the area of the base:

| | bottle | canister |
|---|---|---|
| mass of water | $1.5\,\mathrm{kg}$ | $5.0\,\mathrm{kg}$ |
| weight $F_g$ | $14.7\,\mathrm{N}$ | $49\,\mathrm{N}$ |
| area of base $S$ | $0.0050\,\mathrm{m^2}$ | $0.020\,\mathrm{m^2}$ |
| pressure $F_g/S$ | $2940\,\mathrm{Pa}$ | $2450\,\mathrm{Pa}$ |

Surprisingly the bottle wins, although it holds less than a third of the water. The weight of the water in the canister is indeed greater, but it is spread over a base four times as large. What matters is the height of the water: $0.30\,\mathrm{m}$ against $0.25\,\mathrm{m}$.

:::premisli
You pour the water from the bottle into a narrow, tall cylinder, where it is $0.40\,\mathrm{m}$ high. What happens to the pressure at the bottom, even though the amount of water is the same?
---
The pressure increases. The same weight $14.7\,\mathrm{N}$ presses on a smaller base, and by exactly so much that the pressure is proportional to the height: $\dfrac{0.40}{0.30} \cdot 2940\,\mathrm{Pa} = 3920\,\mathrm{Pa}$.
:::

**3. Hydrostatic pressure.** Now the same with letters. In a liquid at rest the pressure increases with depth, because the lower layers of the liquid carry the weight of the upper ones. Think of a vertical column of liquid with cross-sectional area $S$ and height $h$:

- volume: $V = S\,h$,
- mass: $m = \rho\,V = \rho\,S\,h$,
- weight: $F_g = m g = \rho\,S\,h\,g$.

This weight presses on the area $S$, so the pressure caused by the liquid is:

$$p_h = \frac{F_g}{S} = \rho\,g\,h$$

Here $\rho$ is the density of the liquid, $g \approx 9.8\,\text{m/s}^2$ the gravitational acceleration and $h$ the depth below the surface. The area $S$ has cancelled out, so the width of the container does not matter. Check with the bottle: $1000 \cdot 9.8 \cdot 0.30 = 2940\,\mathrm{Pa}$, the same as in the table.

*Hitri preizkus:* by how much does the pressure increase when you go down $1.0\,\mathrm{m}$ in water? ($1000 \cdot 9.8 \cdot 1.0 = 9800\,\mathrm{Pa}$, almost $10\,\mathrm{kPa}$.)

**4. Total pressure.** If the surface is open to the atmosphere, the air also presses on the liquid. The total pressure at depth $h$ is

$$p = p_0 + \rho\,g\,h$$

where $p_0$ is the external (air) pressure, approximately $100\,\mathrm{kPa}$ at sea level.

:::risba graf
opis: Graph of the pressure in a liquid against depth h from 0 to 20 m. The solid line is the total pressure p and starts at 100 kPa at the surface. The dashed line is the hydrostatic pressure and starts at 0. The chosen density is {r} kg/m³, the depth {d} m: the hydrostatic pressure is {r*9.8*d/1000:.1} kPa, the total pressure {100 + r*9.8*d/1000:.1} kPa.
x: 0 .. 20 | 5 | h (m)
y: 0 .. 400 | 100 | p (kPa)
drsnik: r | 700 .. 1400 | 25 | 1000 | density of the liquid in kg/m³
drsnik: d | 0 .. 20 | 1 | 10 | depth in metres
f: 100 + r*9.8*x/1000 | modra
f: r*9.8*x/1000 | siva črtkano
točka: d; 100 + r*9.8*d/1000
točka: d; r*9.8*d/1000
napis: 0,5; 385 | total: {100 + r*9.8*d/1000:.1} kPa | desno
napis: 0,5; 345 | hydrostatic: {r*9.8*d/1000:.1} kPa | desno
napis: 18; 100 + r*9.8*18/1000 | p | nad levo
napis: 18; r*9.8*18/1000 | p_h | nad levo
podnapis: Solid line p: total pressure. Dashed line pₕ: hydrostatic pressure. Density {r} kg/m³, depth {d} m.
:::

The picture shows water at a depth of $10\,\mathrm{m}$: the hydrostatic pressure is $98\,\mathrm{kPa}$, the total pressure $198\,\mathrm{kPa}$. In the app, move the depth slider to $20\,\mathrm{m}$. Notice that the hydrostatic pressure doubles to $196\,\mathrm{kPa}$, while the total pressure rises only to $296\,\mathrm{kPa}$, because the air part stays the same. Then increase the density: both lines become steeper, by the same amount, and stay straight; the solid one is always $100\,\mathrm{kPa}$ above the dashed one.

*Hitri preizkus:* why does the solid line not pass through the origin? (At the surface the pressure is already $p_0$, not zero.)

**5. Properties of hydrostatic pressure.**

- It depends only on the depth, the density of the liquid and $g$, **not** on the shape of the container or the amount of liquid.
- At the same depth the pressure in a liquid is the same everywhere (regardless of the direction of the surface).
- The pressure force acts perpendicularly to the walls of the container.

**6. Upthrust.** A body immersed in a liquid experiences an upward force from the liquid. The cause is a difference in pressure: a greater pressure (greater depth) acts on the bottom face of the body than on the top face, so the upward force is greater than the downward one.

:::risba graf
opis: A cube with an edge of 0.10 m, fully immersed in water; the surface is at the top of the picture. The vertical arrow from the surface to the top face shows its depth h = {h:.2} m. The force of hydrostatic pressure on the top face points down and is F₁ = {98*h:.1} N, the one on the bottom face points up and is F₂ = {98*(h+0.1):.1} N. The side forces are equal in size and opposite. The difference F₂ − F₁ = 9.8 N is the upthrust.
x: 0 .. 8 | 1 | 
y: 0 .. 10 | 1 | 
enako: da
oznake: ne
mreža: ne
drsnik: h | 0,15 .. 0,4 | 0,05 | 0,2 | depth of the top face in metres
pravokotnik: 0; 0 .. 8; 9 | modra
črta: 0; 9 -> 8; 9 | modra
napis: 0,2; 9,5 | surface | desno
pravokotnik: 3,5; 8 - 10*h .. 4,5; 9 - 10*h | debelo
puščica: 1; 9 -> 1; 9 - 10*h | h = {h:.2} m | desno
puščica: 4; 9 - 5*h -> 4; 9 - 10*h | F_1 = {98*h:.1} N | desno
puščica: 4; 8 - 10*h - 5*(h + 0.1) -> 4; 8 - 10*h | F_2 = {98*(h + 0.1):.1} N | desno
puščica: 3,5 - 5*(h + 0.05); 8,5 - 10*h -> 3,5; 8,5 - 10*h | | | siva
puščica: 4,5 + 5*(h + 0.05); 8,5 - 10*h -> 4,5; 8,5 - 10*h | | | siva
podnapis: Top face at a depth of {h:.2} m: upthrust F₂ − F₁ = 9.8 N.
:::

In the picture the top face of a cube with an edge of $0.10\,\mathrm{m}$ is at a depth of $0.20\,\mathrm{m}$, the bottom face at $0.30\,\mathrm{m}$. The force of hydrostatic pressure on the top face is $F_1 = 19.6\,\mathrm{N}$, on the bottom face $F_2 = 29.4\,\mathrm{N}$, and the difference is $9.8\,\mathrm{N}$. We do not count the air pressure here: it presses equally on both faces and cancels out in the difference (see “More precisely”). In the app, lower the cube deeper. Notice that both arrows get longer by the same amount, so their difference stays $9.8\,\mathrm{N}$. That is the weight of the litre of water that would fill the space of the cube.

**7. Archimedes' principle.** The upthrust is equal to the weight of the displaced liquid:

$$F_v = \rho_t\,g\,V_i$$

Here $\rho_t$ is the density of the **liquid** and $V_i$ the volume of the **immersed part** of the body (this is the volume of the displaced liquid).

*Hitri preizkus:* what upthrust acts on an immersed bottle with a volume of $0.5\,\mathrm{L}$? ($1000 \cdot 9.8 \cdot 0.0005 = 4.9\,\mathrm{N}$.)

:::premisli
A ball of modelling clay sinks in water. You shape the same ball into a little boat and it floats. The mass has not changed. Why does it float now?
---
The ball displaces only as much water as its own volume. The immersed part of the little boat, together with the air in it, is much larger, so it displaces more water. A larger displaced volume $V_i$ means a larger upthrust, which can now balance the weight. Steel ships float in the same way.
:::

**8. Floating, being suspended, sinking.** We compare the density of the body $\rho$ with the density of the liquid $\rho_t$ (for a body that is fully immersed):

- $\rho < \rho_t$: the upthrust is greater than the weight, the body rises to the surface and floats,
- $\rho = \rho_t$: the upthrust is equal to the weight, the body stays suspended in the liquid,
- $\rho > \rho_t$: the upthrust is less than the weight, the body sinks.

For a floating body the upthrust is equal to the weight of the body: $F_v = F_g$, so $\rho_t\,g\,V_i = \rho\,g\,V$. When we cancel $g$, we get the fraction that is immersed:

$$\frac{V_i}{V} = \frac{\rho}{\rho_t}$$

:::risba graf
opis: A cuboid floats in seawater with a density of 1025 kg/m³. The density of the cuboid is {r} kg/m³, so {100*r/1025:.0} % of its volume is below the surface and {100 - 100*r/1025:.0} % above it. The weight acts at the centre of the cuboid and points down, the upthrust acts at the centre of the immersed part and points up; the two forces are equal.
x: 0 .. 10 | 1 | 
y: 0 .. 9 | 1 | 
enako: da
oznake: ne
mreža: ne
drsnik: r | 550 .. 1000 | 10 | 920 | density of the body in kg/m³
pravokotnik: 0; 0 .. 10; 5 | modra
črta: 0; 5 -> 10; 5 | modra
pravokotnik: 2,5; 5 - 4*r/1025 .. 5,5; 9 - 4*r/1025 | debelo
napis: 6,5; 5 | surface | nad desno
puščica: 3,3; 7 - 4*r/1025 -> 3,3; 6 - 4*r/1025 | F_g | desno
puščica: 4,7; 5 - 2*r/1025 -> 4,7; 6 - 2*r/1025 | F_v | desno
napis: 5,8; 2 | {100*r/1025:.0} % under water | desno
podnapis: Density of the body {r} kg/m³ in the sea: {100*r/1025:.0} % below the surface, {100 - 100*r/1025:.0} % above it.
:::

The picture shows ice with a density of $920\,\mathrm{kg/m^3}$: $90\,\%$ of the cuboid is below the surface. In the app, reduce the density of the body to $600\,\mathrm{kg/m^3}$ (wood). Notice that the cuboid rises and only $59\,\%$ of it is below the surface. At $1000\,\mathrm{kg/m^3}$ as much as $98\,\%$ of the cuboid is below the surface.

*Hitri preizkus:* a drop of oil with a density of $920\,\mathrm{kg/m^3}$ is under water. What does it do? (It rises to the surface, because its density is lower than that of water.)

## Rešeni primeri

### Example 1: at the bottom of the sea (easier)

What is the hydrostatic pressure on the seabed at a depth of $4.0\,\text{m}$ from the opening question? The density of seawater is $1025\,\text{kg/m}^3$.

**Podatki:** $h = 4.0\,\text{m}$, $\rho = 1025\,\text{kg/m}^3$ (seawater), $g = 9.8\,\text{m/s}^2$, air pressure $p_0 \approx 100\,000\,\text{Pa}$ (for the total pressure)
**Iščemo:** hydrostatic pressure $p_h$ (and also the total pressure $p$)

:::formula
$p_h = \rho\,g\,h$, total pressure $p = p_0 + p_h$
:::

**Rešitev:**

1. We are looking for the pressure due to the water, so we use $p_h = \rho\,g\,h$.
2. We substitute: $p_h = 1025 \cdot 9.8 \cdot 4.0 = 40\,180\,\text{Pa} \approx 4.0 \cdot 10^4\,\text{Pa}$. We round to 2 significant figures, because the depth $4.0\,\text{m}$ has only two.
3. This is approximately $40\,\text{kPa}$ or $0.4\,\text{bar}$.
4. We get the total pressure by adding the air pressure that presses on the surface: $p \approx 100\,000 + 40\,000 = 140\,000\,\text{Pa}$.

Answer: the pressure at the bottom is approximately $40\,\text{kPa}$ greater than at the surface, about $1.4\,\text{bar}$ in total. This greater pressure presses on the eardrum from outside, while from inside there is air at the same pressure as at the surface, so your ears hurt. For roughly every $10\,\text{m}$ of depth in water the pressure increases by about $1\,\text{bar}$.

### Example 2: a cube in oil (medium)

We hang an aluminium cube with an edge of $5.0\,\text{cm}$ on a newton meter and immerse it fully in oil. What is the upthrust and what does the newton meter show?

**Podatki:** $a = 5.0\,\text{cm}$, the cube is fully immersed, $\rho_t = 920\,\text{kg/m}^3$ (oil), $\rho = 2700\,\text{kg/m}^3$ (aluminium), $g = 9.8\,\text{m/s}^2$
**Iščemo:** upthrust $F_v$ and the reading of the newton meter $F_s$

:::formula
$F_v = \rho_t\,g\,V_i$, $F_g = \rho\,g\,V$, reading $F_s = F_g - F_v$
:::

**Rešitev:**

1. The edge in metres: $a = 0.050\,\text{m}$, volume $V = a^3 = 1.25 \cdot 10^{-4}\,\text{m}^3$ (that is $125\,\text{cm}^3$).
2. The cube is entirely below the surface, so $V_i = V$.
3. We get the upthrust from the density of the **oil**, because it is caused by the liquid: $F_v = 920 \cdot 9.8 \cdot 1.25 \cdot 10^{-4} \approx 1.13\,\text{N}$.
4. For the weight we need the density of **aluminium**: $F_g = 2700 \cdot 9.8 \cdot 1.25 \cdot 10^{-4} \approx 3.31\,\text{N}$.
5. The newton meter holds the cube together with the upthrust, so it shows the difference: $F_s = 3.31 - 1.13 = 2.18\,\text{N}$.

Answer: the upthrust is approximately $1.1\,\text{N}$, and the newton meter shows about $2.2\,\text{N}$. In water the upthrust would be slightly larger, because water has a higher density than oil.

### Example 3: an iceberg (harder)

An iceberg floats in the sea. There is $2000\,\text{m}^3$ of ice above the surface. The density of ice is approximately $920\,\text{kg/m}^3$, the density of seawater approximately $1025\,\text{kg/m}^3$. What are the volume and the mass of the whole iceberg?

**Podatki:** volume above the surface $2000\,\text{m}^3$, $\rho = 920\,\text{kg/m}^3$ (ice), $\rho_t = 1025\,\text{kg/m}^3$ (seawater), the iceberg floats
**Iščemo:** the total volume $V$ and the mass $m$

:::formula
The body floats: $F_v = F_g$, so $\rho_t\,g\,V_i = \rho\,g\,V$ and $\dfrac{V_i}{V} = \dfrac{\rho}{\rho_t}$; mass $m = \rho\,V$
:::

**Rešitev:**

1. **Condition for floating.** The iceberg is at rest, so the upthrust is equal to the weight: $\rho_t\,g\,V_i = \rho\,g\,V$. When we cancel $g$, we get $\dfrac{V_i}{V} = \dfrac{\rho}{\rho_t}$.
2. **Fraction below the surface:** $\dfrac{920}{1025} \approx 0.898$, so approximately $90\,\%$.
3. **Fraction above the surface:** $1 - 0.898 = 0.102$. This is the tenth from the beginning: only the ratio of the densities matters, not the size of the iceberg.
4. **Total volume.** More precisely, $\dfrac{1025 - 920}{1025} = \dfrac{105}{1025}$ of the volume is above the surface, so $V = 2000 \cdot \dfrac{1025}{105} \approx 19\,524\,\text{m}^3 \approx 2.0 \cdot 10^4\,\text{m}^3$. We round to 2 significant figures, because the densities are given only approximately.
5. **Mass:** $m = \rho\,V = 920 \cdot 19\,524 \approx 1.8 \cdot 10^7\,\text{kg}$.

Answer: the iceberg has a volume of approximately $20\,000\,\text{m}^3$ and a mass of about $18\,000$ tonnes, although we see only $2000\,\text{m}^3$ above the water.

### Example 4 – your turn: a watermelon from the market

At the market you buy a watermelon with a mass of $6.0\,\text{kg}$. At home you cool it in a trough of water, where it floats. What volume of the watermelon is below the surface?

**Podatki:** $m = 6.0\,\text{kg}$, the watermelon floats, $\rho_t = 1000\,\text{kg/m}^3$ (water), $g = 9.8\,\text{m/s}^2$
**Iščemo:** the volume of the immersed part $V_i$

:::formula
Floating: $F_v = F_g$, so $\rho_t\,g\,V_i = m\,g$
:::

**Rešitev:**

1. **Condition for floating.** The watermelon is at rest, so the upthrust is equal to its weight: $\rho_t\,g\,V_i = m\,g$.
2. **We cancel $g$,** because it appears on both sides: $\rho_t\,V_i = m$, so $V_i = \dfrac{m}{\rho_t}$.
3. Substitute the data and also convert the result to litres.

:::premisli
What is $V_i$?
---
$V_i = \dfrac{6.0\,\text{kg}}{1000\,\text{kg/m}^3} = 0.0060\,\text{m}^3 = 6.0\,\text{L}$. The watermelon displaces as much water as it weighs itself: $6\,\text{L}$ of water has a mass of $6\,\text{kg}$.
:::

### Example 5: an aquarium with seawater

An aquarium has internal dimensions of $50\,\mathrm{cm}$, $30\,\mathrm{cm}$ and $40\,\mathrm{cm}$. You fill it to the top with seawater with a density of $1025\,\mathrm{kg/m^3}$. What is the mass of the water? Can you put the full aquarium on a shelf that can hold at most $50\,\mathrm{kg}$?

**Podatki:** internal dimensions $50\,\mathrm{cm}$, $30\,\mathrm{cm}$ and $40\,\mathrm{cm}$, $\rho = 1025\,\mathrm{kg/m^3}$ (seawater), the shelf can hold at most $50\,\mathrm{kg}$
**Iščemo:** the mass of the water $m$ (and whether the shelf can hold it)

:::formula
$V = \text{length} \cdot \text{width} \cdot \text{height}$, from $\rho = \dfrac{m}{V}$ it follows that $m = \rho\,V$
:::

**Rešitev:**

1. The density is in $\mathrm{kg/m^3}$, so first convert the dimensions to metres: $0.50\,\mathrm{m}$; $0.30\,\mathrm{m}$ and $0.40\,\mathrm{m}$.
2. Volume: $V = 0.50\,\mathrm{m} \cdot 0.30\,\mathrm{m} \cdot 0.40\,\mathrm{m} = 0.060\,\mathrm{m^3}$, which is $60\,\mathrm{L}$.
3. Mass: $m = 1025\,\mathrm{kg/m^3} \cdot 0.060\,\mathrm{m^3} = 61.5\,\mathrm{kg}$.
4. Check with another unit: $1025\,\mathrm{kg/m^3} = 1.025\,\mathrm{kg/L}$, and $60\,\mathrm{L}$ of such water has a mass of $61.5\,\mathrm{kg}$.

Answer: the water has a mass of $61.5\,\mathrm{kg}$. Even without the glass this is more than $50\,\mathrm{kg}$, so the shelf cannot hold the full aquarium.

## Pogoste napake

- **Mixing up the densities.** If you put the density of ice $920\,\text{kg/m}^3$ into $F_v = \rho_t\,g\,V_i$ for the iceberg, you get too small an upthrust. Upthrust is caused by the liquid, so the density of the *liquid* belongs in it. You need the density of the body for its weight. That is why the fraction below the surface depends on both densities: in fresh water it would be different from that in the sea.
- **“Twice as deep, twice the pressure.”** This holds only for the hydrostatic pressure $\rho g h$. The total pressure also has a constant part $p_0$: at $10\,\text{m}$ it is $198\,\text{kPa}$, and at $20\,\text{m}$ it is $296\,\text{kPa}$, not $396\,\text{kPa}$. First ask yourself whether the problem asks for the total pressure or only for the pressure of the water.
- **“More water, more pressure.”** This is how we reason about the canister: it holds more water, so it should press harder on the bottom. But the greater weight is spread over a larger base. Hydrostatic pressure depends only on depth and density, not on the amount of water or the shape of the container.
- **“A heavy thing always sinks.”** A ship weighs thousands of tonnes, and yet it floats. Density decides, not weight: the average density of the ship together with the air in its hull is lower than the density of water.
- **“The upthrust is greater deeper down.”** Because the pressure increases with depth, it seems that the upthrust should increase too. But with depth the pressure on the bottom face and on the top face increases equally, so their difference stays the same. As long as the body is fully immersed, the upthrust is the same at every depth.

## Povzetek

- **Density** is a property of a substance: $\rho = m/V$, unit $\mathrm{kg/m^3}$ ($1\,\mathrm{g/cm^3} = 1000\,\mathrm{kg/m^3}$).
- Pressure: $p = F/S$, unit $1\,\text{Pa} = 1\,\text{N/m}^2$.
- Hydrostatic pressure: $p_h = \rho\,g\,h$. It increases with depth and does not depend on the shape of the container.
- Total pressure in a liquid with an open surface: $p = p_0 + \rho\,g\,h$.
- Archimedes' principle: the upthrust is equal to the weight of the displaced liquid, $F_v = \rho_t\,g\,V_i$.
- A body floats if $\rho < \rho_t$, stays suspended at $\rho = \rho_t$ and sinks at $\rho > \rho_t$.
- For a floating body $F_v = F_g$ holds; the immersed fraction is $V_i/V = \rho/\rho_t$ (ice in the sea: about $90\,\%$).

## Drugače: Na sliki

Imagine a vertical tower of boxes stacked one on top of another. The bottom box carries everything above it, the top one almost nothing. Water works in a similar way: the layer at the bottom “carries” all the water above it, so the pressure is greatest there. The graph of pressure against depth is therefore a **straight line** that starts at $p_0$ at the surface and rises by $\rho g$ for every metre.

Picture upthrust as arrows. On the bottom face of an immersed cube the pressure arrows point up and are longer; on the top face they point down and are shorter. The side arrows cancel out. What remains is a difference that points up, and that is the upthrust.

These very arrows are drawn in the picture of the cube in the explanation, with numbers for the forces of hydrostatic pressure: $19.6\,\mathrm{N}$ downwards, $29.4\,\mathrm{N}$ upwards. And in the simulation “Upthrust and Archimedes' principle” below, try out which bodies float and which sink.

## Drugače: Iz vsakdanjega življenja

**Diving.** A diver at a depth of $10\,\text{m}$ feels about twice the pressure at the surface: $1\,\text{bar}$ from the air and roughly an extra $1\,\text{bar}$ from the water. That is why the diver's ears hurt if the pressure is not equalised.

**A dam.** The wall of a dam is thicker at the bottom, because the pressure is greatest there. Pressure does not know how big the reservoir is: at the same depth it is the same in a small pond and in a large lake.

**The deepest sea.** The Challenger Deep in the Mariana Trench is about $10\,900\,\text{m}$ deep. The hydrostatic pressure there is approximately $1025 \cdot 9.8 \cdot 10\,900 \approx 1.1 \cdot 10^8\,\text{Pa}$, which is about $1100\,\text{bar}$: more than a thousand times the air pressure at sea level.

## Drugače: Korak za korakom s številkami

A recipe for upthrust problems:

1. Draw the body and the liquid. Draw in the weight pointing down and the upthrust pointing up.
2. Ask yourself: is the body fully immersed or does it float?
3. Convert all units to $\text{kg}$, $\text{m}$, $\text{m}^3$.
4. Calculate the displaced volume $V_i$ (the whole volume or only the immersed part).
5. Substitute into $F_v = \rho_t\,g\,V_i$.
6. If the body floats or is suspended, set $F_v = F_g$.

**A numerical example.** An iron weight has a volume of $0.0005\,\text{m}^3$ and a mass of $3.9\,\text{kg}$. We immerse it in water.

- Density of the weight: $\rho = 3.9 / 0.0005 = 7800\,\text{kg/m}^3$.
- Comparison: $7800 > 1000$, so it sinks.
- Upthrust: $F_v = 1000 \cdot 9.8 \cdot 0.0005 = 4.9\,\text{N}$.
- Weight: $F_g = 3.9 \cdot 9.8 \approx 38\,\text{N}$.
- A newton meter on which we hang the iron weight in water shows the difference: $38 - 4.9 \approx 33\,\text{N}$, which corresponds to the weight of a body with a mass of approximately $3.4\,\text{kg}$. The iron weight seems lighter.

## Drugače: Bolj natančno

**Derivation of the upthrust on a cuboid.** Take a cuboid with base area $S$ and height $H$, immersed vertically in a liquid so that its top face is at depth $h_1$ and its bottom face at depth $h_2 = h_1 + H$.

- Pressure at the top face: $p_1 = p_0 + \rho_t g h_1$, downward force: $F_1 = p_1 S$.
- Pressure at the bottom face: $p_2 = p_0 + \rho_t g h_2$, upward force: $F_2 = p_2 S$.
- The side forces at the same depth cancel out.

The resultant of the pressure forces is

$$F_v = F_2 - F_1 = \rho_t\,g\,(h_2 - h_1)\,S = \rho_t\,g\,H\,S = \rho_t\,g\,V$$

The external pressure $p_0$ cancels out in the subtraction. Because $H S = V$ is the volume of the cuboid, we obtain Archimedes' principle. For bodies of any shape the principle holds generally, because we can think of a body as the sum of many small cuboids.

**Why does the pressure not depend on the container?** In the derivation of $p_h = \rho g h$ the area $S$ cancels out, so the result does not depend on the cross-section of the column.

## Preveri se

? A stone, fully immersed in a lake, is lowered from a depth of $2\,\text{m}$ to a depth of $8\,\text{m}$. What happens to the upthrust?
+ It stays the same.
- It increases, because the pressure is greater deeper down.
~ The pressure increases equally on the bottom and on the top face; the difference between them, i.e. the upthrust, stays the same.
- It decreases, because the water above the stone presses down.
~ The greater pressure from above is accompanied by an equally greater pressure from below. The upthrust does not decrease.
> The upthrust is $F_v = \rho_t\,g\,V_i$. The density of the water and the volume of the stone do not change, so the upthrust is the same at both depths (as in the picture of the cube in the explanation).

? Order the containers by the pressure of the liquid at the bottom, from the highest to the lowest.
1. a tall vase with seawater ($1025\,\text{kg/m}^3$), height $0.30\,\text{m}$
2. a narrow bottle of water, height $0.30\,\text{m}$
3. a bottle of oil ($920\,\text{kg/m}^3$), height $0.30\,\text{m}$
4. a wide canister of water, height $0.25\,\text{m}$
> The pressure is $\rho g h$: density and height count, not quantity. Seawater: $3014\,\text{Pa}$, bottle of water: $2940\,\text{Pa}$, oil: $2705\,\text{Pa}$, canister: $2450\,\text{Pa}$. The canister holds the most water, yet has the lowest pressure.

? The graph shows the total pressure in an unknown liquid against depth. Read the necessary data from the graph and calculate the density of the liquid in $\text{kg/m}^3$. Take $g = 9.8\,\text{m/s}^2$.
:::risba graf
opis: Graph of the total pressure p in an unknown liquid against depth h from 0 to 10 m. The line starts at 100 kPa at the surface and at a depth of 10 m reaches a marked point at 178.4 kPa.
x: 0 .. 10 | 2 | h (m)
y: 0 .. 200 | 50 | p (kPa)
f: 100 + 7.84*x | modra
točka: 10; 178,4 | 178.4 kPa | nad levo
:::
= 800 kg/m³ | 15
~ 1820 | You substituted the total pressure $178.4\,\text{kPa}$. Only the hydrostatic part determines the density: subtract the pressure at the surface.
~ 0.8 | You left the pressure in kPa. Convert it to pascals: $78.4\,\text{kPa} = 78\,400\,\text{Pa}$.
~ 1.82 | You substituted the total pressure and left it in kPa. Subtract $100\,\text{kPa}$ and convert to pascals.
> At the surface the pressure is $100\,\text{kPa}$, so the hydrostatic pressure at $10\,\text{m}$ is $78.4\,\text{kPa}$. $\rho = \dfrac{78\,400}{9.8 \cdot 10} = 800\,\text{kg/m}^3$.

? A diver in a lake ($\rho = 1000\,\text{kg/m}^3$) measures a total pressure of $250\,\text{kPa}$. The air pressure at the surface is $100\,\text{kPa}$. At what depth is the diver? Take $g = 9.8\,\text{m/s}^2$.
= 15.3 m | 0.4
~ 25.5 | You get this if you attribute all the pressure to the water. The air also presses on the surface with $100\,\text{kPa}$: subtract it.
> The hydrostatic pressure is $250 - 100 = 150\,\text{kPa}$. $h = \dfrac{150\,000}{1000 \cdot 9.8} \approx 15.3\,\text{m}$.

? A stone hangs on a newton meter. In air the newton meter shows $12.0\,\text{N}$, and when the stone is fully in water, $7.2\,\text{N}$. What is the density of the stone in $\text{kg/m}^3$?
= 2500 kg/m³ | 30
~ 1500 | You put the reading in water $7.2\,\text{N}$ in the numerator. The weight of the stone is the reading in air, $12.0\,\text{N}$.
~ 1667 | You divided by the force in water. The upthrust is the difference of the readings, $12.0 - 7.2 = 4.8\,\text{N}$.
> The upthrust is $12.0 - 7.2 = 4.8\,\text{N}$, which is the weight of water with the volume of the stone. The stone weighs $\dfrac{12.0}{4.8} = 2.5$ times as much as an equal volume of water, so $\rho = 2.5 \cdot 1000 = 2500\,\text{kg/m}^3$.

? An iceberg ($920\,\text{kg/m}^3$) drifts from the sea ($1025\,\text{kg/m}^3$) into a fjord, where the water is almost fresh ($1000\,\text{kg/m}^3$). What happens to the part below the surface?
- A smaller part is below the surface, because fresh water is lighter.
~ Water with a lower density gives less upthrust per cubic metre. To balance the same weight, the ice must displace more water, not less.
- It stays the same, because it depends only on the density of ice.
~ Mixing up the densities: the liquid causes the upthrust, so the fraction $\rho/\rho_t$ also depends on the density of the liquid.
+ A larger part is below the surface, approximately $92\,\%$.
- The iceberg sinks, because it is very heavy.
~ Density decides, not weight: ice with $920\,\text{kg/m}^3$ still has a lower density than fresh water, so it floats.
> $\dfrac{V_i}{V} = \dfrac{920}{1000} = 0.92$, while in the sea it is $0.898$. In fresh water the iceberg sits slightly deeper.

? A lead weight for a fishing line has a volume of $25\,\mathrm{cm^3}$. The density of lead is $11\,300\,\mathrm{kg/m^3}$. What is the mass of the weight in grams?
= 283 g | 1
~ 0.28 | This is the mass in kilograms. The problem asks for grams: $0.2825\,\mathrm{kg} = 282.5\,\mathrm{g}$.
~ 452 | You divided the density by the volume. From $\rho = \dfrac{m}{V}$ it follows that $m = \rho\,V$, so you multiply.
~ 282500 | You did not convert the volume to $\mathrm{m^3}$: $25\,\mathrm{cm^3} = 25 \cdot 10^{-6}\,\mathrm{m^3}$.
> $V = 25\,\mathrm{cm^3} = 2.5 \cdot 10^{-5}\,\mathrm{m^3}$, so $m = \rho\,V = 11\,300\,\mathrm{kg/m^3} \cdot 2.5 \cdot 10^{-5}\,\mathrm{m^3} \approx 0.283\,\mathrm{kg} = 283\,\mathrm{g}$. It is quicker with $\mathrm{g/cm^3}$: $11.3\,\mathrm{g/cm^3} \cdot 25\,\mathrm{cm^3} \approx 283\,\mathrm{g}$.

:::simboli
p | pressure | p = p_0 + \rho\,g\,h | Pa | in a liquid the total pressure; in general p = F/S
F | force perpendicular to the surface | | N
S | area of the surface | | m^2
p_h | hydrostatic pressure | p_h = \rho\,g\,h | Pa
p_0 | external (air) pressure | | Pa | approximately 100 000 Pa
\rho | density | | kg/m^3 | for pressure the density of the liquid, for floating the density of the body
g | gravitational acceleration | | m/s^2 | approximately 9.8 m/s²
h | depth below the surface | | m
F_g | weight | F_g = m\,g | N
F_s | reading of the newton meter | F_s = F_g - F_v | N | in Example 2
m | mass of the body | m = \rho\,V | kg | in the derivation of $\rho g h$ the mass of the column of liquid
F_v | upthrust | F_v = \rho_t\,g\,V_i | N | Archimedes' principle
\rho_t | density of the liquid | | kg/m^3
V_i | volume of the immersed part of the body | | m^3 | equal to the volume of the displaced liquid
V | volume of the body | | m^3
a | edge of the cube | | m
F_1 | pressure force on the top face | | N | in the picture of the cube without air pressure, in the derivation (More precisely) with it
F_2 | pressure force on the bottom face | | N | in the picture of the cube without air pressure, in the derivation (More precisely) with it
p_1 | pressure at the top face | p_1 = p_0 + \rho_t\,g\,h_1 | Pa
p_2 | pressure at the bottom face | p_2 = p_0 + \rho_t\,g\,h_2 | Pa
h_1 | depth of the top face | | m
h_2 | depth of the bottom face | | m | h₂ = h₁ + H
H | height of the cuboid | | m
:::

<<RACUN
vrednost: 600/0.040 | 15000
vrednost: 1000*9.8*0.30 | 2940
vrednost: 1000*9.8*0.25 | 2450
vrednost: 100+1000*9.8*20/1000 | 296
vrednost: 1025*9.8*4.0 | 40180
vrednost: 920*9.8*0.050^3 | 1.127
vrednost: 2700*9.8*0.050^3 | 3.3075
vrednost: 2700*9.8*0.050^3-920*9.8*0.050^3 | 2.18
vrednost: 98*0.30-98*0.20 | 9.8
vrednost: 920/1025 | 0.898
vrednost: 2000*1025/105 | 19523.8
vrednost: 920*2000*1025/105 | 1.8*10^7
vrednost: 6.0/1000 | 0.0060
vrednost: 1025*9.8*0.30 | 3013.5
vrednost: 920*9.8*0.30 | 2704.8
vrednost: (178.4-100)*1000/(9.8*10) | 800
vrednost: (250-100)*1000/(1000*9.8) | 15.3
vrednost: 12.0/(12.0-7.2)*1000 | 2500
vrednost: 1025*9.8*10900 | 1.1*10^8
vrednost: 3.9*9.8-4.9 | 33.3
vrednost: 0.50*0.30*0.40 | 0.060
vrednost: 1025*0.060 | 61.5
vrednost: 11300*25*10^-6 | 0.2825
vrednost: 11300/25 | 452
>>
