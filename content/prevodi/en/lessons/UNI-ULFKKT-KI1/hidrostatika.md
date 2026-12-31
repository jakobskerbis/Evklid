---
izvirnik: 7a2e751b3dc1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A freediver goes down on one breath to the bottom of a $5\,\mathrm{m}$ deep diving pool, and their ears begin to hurt. At the same depth in a lake they feel almost exactly the same pain, although the lake is a thousand times larger.

A water polo player pushes the ball under the water and lets go. The ball shoots out of the water as though someone had kicked it from below.

Both situations hide the same idea: **the pressure in a fluid at rest increases with depth and depends only on depth**. The pain in the ear is the pressure difference across the eardrum. The ball is pushed upwards by the pressure difference between its lower and upper parts. In process engineering the same idea determines the wall thickness of storage tanks, the force on gates and windows, manometer readings and the floating of measuring floats.

## Razlaga

**1. A concrete example.** Take a pool $2\,\mathrm{m}$ deep. On the bottom, imagine a square with an area of $1\,\mathrm{m^2}$ and above it a vertical column of water up to the surface.

- Volume of the column: $1\,\mathrm{m^2} \cdot 2\,\mathrm{m} = 2\,\mathrm{m^3}$.
- Mass: $1000\,\mathrm{kg/m^3} \cdot 2\,\mathrm{m^3} = 2000\,\mathrm{kg}$.
- Weight: $2000\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} = 19\,620\,\mathrm{N}$.

The column is at rest, so the bottom must act on it with an upward force of $19\,620\,\mathrm{N}$. The water therefore presses on the square with $19\,620\,\mathrm{N}$. **Pressure** is force per unit area, $p = F/A$, so $19\,620\,\mathrm{Pa}$. Above the surface there is also air with atmospheric pressure $p_0 \approx 101\,325\,\mathrm{Pa}$, which is transmitted through the water. In total: $120\,945\,\mathrm{Pa}$, about $1.21\,\mathrm{bar}$.

**2. Generalising to any depth.** Instead of $2\,\mathrm{m}$ take a depth $h$, instead of water a liquid with density $\rho$, and an area $A$. The weight of the column is $\rho \, g \, h A$. We divide by $A$:

$$p = p_0 + \rho g h$$

The area has cancelled. The pressure does not depend on how large the pool is, only on the depth below the surface and on the density of the liquid. The term $\rho g h$ is called the **hydrostatic pressure**.

**The basic equation of hydrostatics.** Let a fluid be at rest in a uniform gravitational field (axis $z$ vertically upwards). Then

$$\frac{\mathrm{d}p}{\mathrm{d}z} = -\rho g, \qquad \frac{\partial p}{\partial x} = \frac{\partial p}{\partial y} = 0.$$

*Derivation.* A cuboid of fluid with base $\mathrm{d}A$ and height $\mathrm{d}z$ is acted on by the pressure force from below $p\,\mathrm{d}A$, from above $(p + \mathrm{d}p)\,\mathrm{d}A$, and by its weight $\rho g\,\mathrm{d}A\,\mathrm{d}z$. At rest the sum is zero, and after cancelling $\mathrm{d}A$ we are left with $\mathrm{d}p = -\rho g\,\mathrm{d}z$; there is no weight horizontally, so the pressure does not change horizontally. If $\rho$ is constant (an incompressible liquid), integrating from the surface with pressure $p_0$ down to depth $h$ gives $p = p_0 + \rho g h$.

*Consequence.* In a connected liquid of uniform density at rest, the pressure at the same height is equal everywhere (communicating vessels). For a U-tube manometer with a manometer liquid of density $\rho_\mathrm{m}$, connected to two points at the same height in a liquid of density $\rho$, it follows that $p_1 - p_2 = (\rho_\mathrm{m} - \rho)\,g\,\Delta h$, where $\Delta h$ is the difference between the levels of the manometer liquid.

:::premisli
A bottle has a base with an area of $1\,\mathrm{m^2}$ and a narrow neck. The water in it reaches a height of $5\,\mathrm{m}$, but because of the narrowing it contains only $1\,\mathrm{m^3}$ of water. Is the force of the water on the base larger than, smaller than or equal to the weight of this water? Predict before you look.
---
Larger, five times larger in fact. The pressure at the base is $\rho g h$, as in a lake $5\,\mathrm{m}$ deep, so the force on the base is $\rho g h A$, equal to the weight of a column of $5\,\mathrm{m^3}$ of water. The difference is taken up by the sloping walls: the water presses on them at right angles, so partly upwards, and the walls push the water down just as strongly. What counts is the depth, not the quantity of water.
:::

**3. Pressure acts in all directions.** A fluid at rest does not support shear forces (forces along a surface), because they would set it moving immediately. So the pressure at a point acts equally on a surface in any orientation, and always at right angles to it. The diver's eardrum feels the same pressure no matter how they turn their head.

*Proof.* Take a small triangular prism of fluid with a horizontal side $\mathrm{d}x$, a vertical side $\mathrm{d}z$ and a sloping face of length $\mathrm{d}s$ at an arbitrary angle $\alpha$ to the horizontal; the depth of the prism is $\mathrm{d}y$ and the pressures on the faces are $p_x$, $p_z$, $p_s$. Since $\mathrm{d}s\sin\alpha = \mathrm{d}z$ and $\mathrm{d}s\cos\alpha = \mathrm{d}x$, equilibrium in the $x$ direction gives $p_x\,\mathrm{d}z\,\mathrm{d}y = p_s\,\mathrm{d}s\sin\alpha\,\mathrm{d}y$, so $p_x = p_s$. In the $z$ direction: $p_z\,\mathrm{d}x\,\mathrm{d}y = p_s\,\mathrm{d}s\cos\alpha\,\mathrm{d}y + \tfrac12\rho g\,\mathrm{d}x\,\mathrm{d}z\,\mathrm{d}y$, so $p_z = p_s + \tfrac12\rho g\,\mathrm{d}z \to p_s$ as we shrink the prism to a point. Since $\alpha$ is arbitrary, the pressure at a point does not depend on direction. $\square$

A change in pressure at the surface is transmitted to every point of the fluid (**Pascal's law**); hydraulic presses work on this basis.

**4. Absolute and gauge pressure.** Most gauges measure the difference from the surrounding air: this is the **gauge pressure** $p_\mathrm{n} = p - p_0 = \rho g h$. The **absolute pressure** $p$ is counted from vacuum. A gauge on a bicycle tyre that reads $4\,\mathrm{bar}$ means about $5\,\mathrm{bar}$ absolute. Units: $1\,\mathrm{bar} = 10^5\,\mathrm{Pa}$. In water every $10\,\mathrm{m}$ of depth adds approximately $1\,\mathrm{bar}$.

What this looks like in water:

| Depth $h$ | Gauge pressure $\rho g h$ | Absolute pressure |
|---|---|---|
| $0\,\mathrm{m}$ | $0$ | $\approx 1.0\,\mathrm{bar}$ |
| $2\,\mathrm{m}$ | $\approx 0.2\,\mathrm{bar}$ | $\approx 1.2\,\mathrm{bar}$ |
| $10\,\mathrm{m}$ | $\approx 1.0\,\mathrm{bar}$ | $\approx 2.0\,\mathrm{bar}$ |

**5. Force on a plane surface.** On a horizontal surface (the bottom) the pressure is the same everywhere, so the force is $F = pA$. On a vertical wall, however, the pressure increases linearly with depth. Because the dependence is linear, the average pressure on the surface is equal to the pressure at its **centroid**. The resultant of the gauge pressure on a plane surface is therefore

$$F = \rho g h_\mathrm{T} A,$$

where $h_\mathrm{T}$ is the depth of the centroid of the surface. Atmospheric pressure usually does not count, because it also acts from the other side of the wall. The resultant acts slightly deeper than the centroid (at the **centre of pressure**), because the lower part of the surface carries a larger pressure.

*Derivation.* Let a plane surface $A$ be inclined at an angle $\theta$ to the liquid surface; we measure the distance $y$ along the plane from its intersection with the liquid surface, and the depth is $h = y\sin\theta$. All the forces $\rho g h\,\mathrm{d}A$ are perpendicular to the plane, so we add them as numbers: $F = \rho g \sin\theta \int_A y\,\mathrm{d}A = \rho g \sin\theta\, y_\mathrm{T} A = \rho g h_\mathrm{T} A$, because by the definition of the centroid $\int_A y\,\mathrm{d}A = y_\mathrm{T} A$. The moment about the intersection with the liquid surface: $F y_\mathrm{P} = \rho g \sin\theta \int_A y^2\,\mathrm{d}A = \rho g \sin\theta\,(I_\mathrm{T} + y_\mathrm{T}^2 A)$ by the parallel axis theorem (Steiner's theorem), where $I_\mathrm{T}$ is the second moment of area about the horizontal axis through the centroid. Dividing by $F$ gives

$$y_\mathrm{P} = y_\mathrm{T} + \frac{I_\mathrm{T}}{y_\mathrm{T} A}.$$

:::premisli
A viewing window $0.8\,\mathrm{m}$ high in the wall of a pool is moved $2\,\mathrm{m}$ deeper, so that its upper edge is at $4\,\mathrm{m}$ instead of $2\,\mathrm{m}$. Does the force of the water on the window double?
---
No. The force is proportional to the depth of the centroid, not to the depth of the upper edge. The centroid moves from $2.4\,\mathrm{m}$ to $4.4\,\mathrm{m}$, and the force increases by a factor of $4.4/2.4 \approx 1.83$.
:::

**6. Upthrust.** Submerge a cube with edge $a$. The pressure forces on opposite side faces cancel. The bottom face is $a$ deeper than the top one, so the pressure on it is larger by $\rho g a$. The difference of the forces is

$$F_\mathrm{b} = \rho g a \cdot a^2 = \rho g V.$$

This is the **upthrust**: it is equal to the weight of the liquid displaced (**Archimedes' principle**). Precisely: let a body of volume $V$ be in a liquid at rest with constant density $\rho$, and let the liquid surround its whole surface. Then the resultant of the pressure forces on it is vertically upwards, $F_\mathrm{b} = \rho g V$, and acts at the centroid of the liquid displaced (the **centre of buoyancy**).

*Proof for any shape.* In our minds we replace the body with liquid of the same shape. This liquid is at rest, so the resultant of the pressure forces on it balances its weight $\rho g V$ and passes through its centroid. The pressure at points on the surface depends only on their depth, not on what is inside, so exactly the same resultant acts on the body. (The same follows if we cut the body into thin vertical columns and repeat the calculation with the cube for each of them.)

The upthrust depends on the density of the liquid and the volume of the submerged part, not on the density of the body. A body floats if its average density $\bar\rho$ is less than the density of the liquid. It then sinks in only until the upthrust on the submerged part balances the weight: $\rho g V_\mathrm{sub} = \bar\rho g V$, so $V_\mathrm{sub}/V = \bar\rho/\rho$.

## Rešeni primeri

### Example 1 (easier): the bottom of a diving pool

A diving pool is $5.0\,\mathrm{m}$ deep. What are the gauge pressure and the absolute pressure at the bottom?

**Podatki:** $h = 5.0\,\mathrm{m}$, $\rho = 1000\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{m/s^2}$, $p_0 = 101\,325\,\mathrm{Pa}$
**Iščemo:** the gauge pressure $p_\mathrm{n}$ and the absolute pressure $p$

:::formula
$p_\mathrm{n} = \rho g h$, $\quad p = p_0 + \rho g h$
:::

**Rešitev:**

1. Gauge pressure: $p_\mathrm{n} = 1000\,\mathrm{kg/m^3} \cdot 9.81\,\mathrm{m/s^2} \cdot 5.0\,\mathrm{m} = 49\,050\,\mathrm{Pa}$.
2. We add the atmospheric pressure, because the atmosphere presses on the surface: $101\,325 + 49\,050 = 150\,375$, so $p = 150\,375\,\mathrm{Pa}$.
3. Answer: the gauge pressure at the bottom is about $49\,\mathrm{kPa}$ ($0.49\,\mathrm{bar}$), the absolute pressure about $1.50\,\mathrm{bar}$.

### Example 2: a viewing window in the wall of a pool

A coach films divers through a rectangular window in the vertical wall of a pool. The window is $1.2\,\mathrm{m}$ wide and $0.8\,\mathrm{m}$ high, and its upper edge is $2.0\,\mathrm{m}$ below the surface. With what force does the water press on the window?

**Podatki:** $b = 1.2\,\mathrm{m}$, $a = 0.8\,\mathrm{m}$, depth of the upper edge $h_1 = 2.0\,\mathrm{m}$, $\rho = 1000\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{m/s^2}$; behind the window there is air with the same $p_0$
**Iščemo:** the force of the gauge pressure $F$

:::formula
$F = \rho g h_\mathrm{T} A$, $\quad h_\mathrm{T} = h_1 + \dfrac{a}{2}$, $\quad A = a b$
:::

**Rešitev:**

1. Area of the window: $A = 0.8 \cdot 1.2 = 0.96$, so $0.96\,\mathrm{m^2}$.
2. The centroid of a rectangle is at half its height: $h_\mathrm{T} = 2.0 + 0.4 = 2.4$, so $2.4\,\mathrm{m}$.
3. Pressure at the centroid: $\rho g h_\mathrm{T} = 1000 \cdot 9.81 \cdot 2.4 = 23\,544$, so $23\,544\,\mathrm{Pa}$.
4. Force: $F = 23\,544\,\mathrm{Pa} \cdot 0.96\,\mathrm{m^2} \approx 22\,602\,\mathrm{N}$. Atmospheric pressure does not count, because it acts from both sides.
5. Answer: the water presses on the window with a force of about $22.6\,\mathrm{kN}$, which is the weight of approximately $2.3$ tonnes.

### Example 3 (harder): a water polo ball under water

A water polo ball has a diameter of $22\,\mathrm{cm}$ and a mass of $0.43\,\mathrm{kg}$. (a) With what force must a player hold it so that it stays completely under water and at rest? (b) What fraction of the volume of the ball is under water when it floats freely? (c) What is the smallest mass of a lead weight ($\rho_\mathrm{Pb} = 11\,340\,\mathrm{kg/m^3}$) that we must tie to the ball for it to stay completely under water without being held?

**Podatki:** $d = 22\,\mathrm{cm}$, $m = 0.43\,\mathrm{kg}$, $\rho = 1000\,\mathrm{kg/m^3}$, $\rho_\mathrm{Pb} = 11\,340\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the force of the hand $F$, the fraction of the volume submerged $V_\mathrm{sub}/V$, the mass of the weight $m_\mathrm{Pb}$

:::formula
$V = \dfrac{4}{3}\pi r^3$, $\quad F_\mathrm{b} = \rho g V$, $\quad F = F_\mathrm{b} - m g$

$\dfrac{V_\mathrm{sub}}{V} = \dfrac{m}{\rho V}$, $\quad (m + m_\mathrm{Pb})\,g = \rho g \left(V + \dfrac{m_\mathrm{Pb}}{\rho_\mathrm{Pb}}\right)$
:::

**Rešitev:**

1. Radius in metres: $r = 0.11\,\mathrm{m}$.
2. Volume: $V = \dfrac{4}{3}\pi (0.11\,\mathrm{m})^3 \approx 5.575 \cdot 10^{-3}\,\mathrm{m^3}$ (about $5.6$ litres).
3. Upthrust: $F_\mathrm{b} = 1000 \cdot 9.81 \cdot 5.575 \cdot 10^{-3}\,\mathrm{N} \approx 54.7\,\mathrm{N}$.
4. Weight of the ball: $0.43 \cdot 9.81 = 4.2183$, so $4.22\,\mathrm{N}$.
5. The ball is at rest, so the sum of the forces is zero: the hand pushes down with $F = 54.7\,\mathrm{N} - 4.2\,\mathrm{N} \approx 50.5\,\mathrm{N}$.
6. Freely floating ball: the upthrust on the submerged part is equal to the weight, $\rho V_\mathrm{sub} = m$, so $\dfrac{V_\mathrm{sub}}{V} = \dfrac{0.43}{1000 \cdot 5.575 \cdot 10^{-3}} \approx 0.077$.
7. Lead weight: the upthrust on both bodies acts on the system ball + weight, and the weight displaces $m_\mathrm{Pb}/\rho_\mathrm{Pb}$. From equilibrium $m_\mathrm{Pb}\left(1 - \dfrac{\rho}{\rho_\mathrm{Pb}}\right) = \rho V - m = 5.575 - 0.43 = 5.145\,\mathrm{kg}$ (the mass of the water displaced is $\rho V = 5.575\,\mathrm{kg}$).
8. $1 - \dfrac{1000}{11\,340} \approx 0.9118$, so $m_\mathrm{Pb} = \dfrac{5.145\,\mathrm{kg}}{0.9118} \approx 5.64\,\mathrm{kg}$; with a smaller mass the system rises to the surface.
9. Answer: the player must push the ball down with a force of about $50\,\mathrm{N}$, as if holding a $5\,\mathrm{kg}$ weight, which is why the ball leaps out of the water so abruptly when released. A freely floating ball is only $7.7\,\%$ under water. The lead weight must have a mass of at least $5.64\,\mathrm{kg}$, more than $50\,\mathrm{N}/g$, because the weight itself gets some upthrust.

### Example 4: your turn

A dive computer in the sea shows an absolute pressure of $2.50\,\mathrm{bar}$. The density of seawater is $1025\,\mathrm{kg/m^3}$, and the atmospheric pressure at the surface is $1.013\,\mathrm{bar}$. At what depth is the diver?

**Podatki:** $p = 2.50\,\mathrm{bar}$, $p_0 = 1.013\,\mathrm{bar}$, $\rho = 1025\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the depth $h$

:::formula
$h = \dfrac{p - p_0}{\rho g}$
:::

**Rešitev:**

1. The computer shows the absolute pressure, so we first subtract the atmospheric pressure: $p - p_0 = 2.50 - 1.013 = 1.487$, so $1.487\,\mathrm{bar} = 148\,700\,\mathrm{Pa}$.
2. Denominator: $\rho g = 1025 \cdot 9.81 = 10\,055.25$, so $10\,055.25\,\mathrm{Pa/m}$.
3. Divide and round to a tenth of a metre.

:::premisli
What is $h$?
---
$h = \dfrac{148\,700\,\mathrm{Pa}}{10\,055.25\,\mathrm{Pa/m}} \approx 14.8\,\mathrm{m}$. Without subtracting $p_0$ you would get about $24.9\,\mathrm{m}$, which is about $10\,\mathrm{m}$ too much.
:::

## Pogoste napake

- **“A larger vessel, a larger pressure at the bottom.”** More water means a larger total weight, so the student concludes that the pressure is also larger. Pressure is force per unit area, so the area cancels: $p = p_0 + \rho g h$. Only the depth counts.
- **Pressure at the upper edge instead of the centroid.** For the window in Example 2, the pressure at a depth of $2\,\mathrm{m}$ would give $18.8\,\mathrm{kN}$ instead of $22.6\,\mathrm{kN}$. On a vertical surface, take the depth of the centroid.
- **Mixing up absolute and gauge pressure.** From the absolute pressure you can calculate the depth only after subtracting $p_0$. The force on a wall with air on both sides is calculated with the gauge pressure.
- **“The upthrust depends on the density of the body” or “the deeper, the larger the upthrust”.** The upthrust is the weight of the liquid displaced, $\rho_\text{liquid} g V$. For a submerged incompressible body it is the same at every depth; a heavy and a light ball of equal volume have the same upthrust.
- **Pressure as a downward vector.** The student thinks that water presses only on the bottom. Pressure acts in all directions, at right angles to every surface, so also on the walls and upwards on the underside of a body.

## Povzetek

- Pressure in a liquid at rest: $p = p_0 + \rho g h$; it depends only on the depth and the density, not on the shape of the vessel.
- The pressure at a point acts in all directions, at right angles to a surface; a change at the surface of the liquid is transmitted everywhere (Pascal).
- Gauges show the gauge pressure $p_\mathrm{n} = p - p_0$; in water approximately $1\,\mathrm{bar}$ per $10\,\mathrm{m}$.
- Force on a plane surface: $F = \rho g h_\mathrm{T} A$ with the depth of the centroid $h_\mathrm{T}$; the point of action is deeper than the centroid.
- Upthrust: $F_\mathrm{b} = \rho g V$, the weight of the liquid displaced; a body floats if its average density is less than the density of the liquid.

## Za izpit

You must be able to state:

- the definition of pressure and the proof that the pressure at a point in a fluid at rest does not depend on direction; Pascal's law;
- the basic equation of hydrostatics $\mathrm{d}p/\mathrm{d}z = -\rho g$ with its conditions, its derivation and its integration to $p = p_0 + \rho g h$; the equation of the U-tube manometer;
- the derivation of the force on a plane surface $F = \rho g h_\mathrm{T} A$ and of the position of the centre of pressure $y_\mathrm{P} = y_\mathrm{T} + I_\mathrm{T}/(y_\mathrm{T} A)$;
- Archimedes' principle with its conditions, the proof for any shape, and the condition for floating with the fraction of the volume submerged.

### Task 1

A rectangular gate in the vertical wall of a water tank is $1.5\,\mathrm{m}$ wide and $2.0\,\mathrm{m}$ high. It can turn about a horizontal hinge at its upper edge, which is $1.0\,\mathrm{m}$ below the surface; a latch at its lower edge keeps it closed. On the outside there is air. Calculate (a) the force of the water on the gate, (b) the depth of the centre of pressure, (c) the force in the latch and (d) the force in the hinge. The density of water is $1000\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. $A = 1.5 \cdot 2.0 = 3.0\,\mathrm{m^2}$; the centroid is at half the height, $h_\mathrm{T} = 1.0 + 1.0 = 2.0\,\mathrm{m}$.
2. $F = \rho g h_\mathrm{T} A = 1000 \cdot 9.81 \cdot 2.0 \cdot 3.0\,\mathrm{N} = 58\,860\,\mathrm{N}$; atmospheric pressure acts from both sides and does not count.
3. For a vertical surface $y = h$. $I_\mathrm{T} = \dfrac{b a^3}{12} = \dfrac{1.5 \cdot 2.0^3}{12} = 1.0\,\mathrm{m^4}$.
4. $h_\mathrm{P} = 2.0 + \dfrac{1.0}{2.0 \cdot 3.0}\,\mathrm{m} \approx 2.1667\,\mathrm{m}$, so $16.7\,\mathrm{cm}$ below the centroid.
5. Lever arm of the force about the hinge: $2.1667 - 1.0 = 1.1667\,\mathrm{m}$; moment $M = 58\,860 \cdot 1.1667\,\mathrm{N\,m} \approx 68\,670\,\mathrm{N\,m}$.
6. The latch is $2.0\,\mathrm{m}$ from the hinge; equilibrium of moments: $F_\mathrm{z} = \dfrac{68\,670}{2.0}\,\mathrm{N} \approx 34\,335\,\mathrm{N}$.
7. Equilibrium of forces: $F_\mathrm{t} = 58\,860 - 34\,335 = 24\,525\,\mathrm{N}$.
8. Answer: the water presses on the gate with $58.9\,\mathrm{kN}$, the centre of pressure is at a depth of $2.17\,\mathrm{m}$, the latch carries $34.3\,\mathrm{kN}$ and the hinge $24.5\,\mathrm{kN}$. If we wrongly placed the force at the centroid, we would assign only half of it to the latch, $29.4\,\mathrm{kN}$.

### Task 2

State Archimedes' principle precisely and prove it for a body of any shape. Discuss, with reasons, whether the upthrust on a submerged rigid body changes with depth, and whether the principle holds for a cuboid that fits tightly against the bottom of a vessel so that there is no water under it.

**Rešitev:**

1. Statement: a body of volume $V$, surrounded on all sides by a liquid at rest with constant density $\rho$, experiences a resultant of the pressure forces $F_\mathrm{b} = \rho g V$ vertically upwards, acting at the centroid of the liquid displaced.
2. Proof: we replace the body with liquid of the same shape. This liquid is in equilibrium, so the pressure forces on it give an upward force $\rho g V$ through its centroid.
3. The pressure at the surface depends only on the depth, $p = p_0 + \rho g h$, not on the substance inside, so the same resultant acts on the body.
4. Depth: if we lower the body by $\Delta h$, the pressure at all points of the surface increases by $\rho g\,\Delta h$. A uniformly increased pressure on a closed surface gives a zero resultant, so the upthrust on an incompressible body does not change.
5. Cuboid on the bottom: the condition “the liquid surrounds the whole surface” is not met. No water pressure acts on the bottom face, while $p_0 + \rho g h_\mathrm{up}$ acts on the top face; the side forces cancel.
6. Answer: the upthrust is $\rho g V$ and does not depend on depth; for a cuboid that fits tightly against the bottom the principle does not hold: the liquid presses it down with a force $(p_0 + \rho g h_\mathrm{up})A$, so it is hard to pull off the bottom.

## Drugače: Z analogijo

Think of a human pyramid of fans in the stands. Whoever stands at the top carries no one. Each row further down carries the weight of everyone above it. The bottom row is loaded the most, regardless of whether the pyramid is five or fifty people wide: each person in the bottom row carries only the people above them.

A liquid is like such a pyramid, with two differences. First, the “load” in a liquid also presses sideways and upwards, not just downwards, which is why water presses on the walls and on the ball from below. Second, if someone pushes on the top of the pyramid (atmospheric pressure), the push is transmitted equally to all the rows. Upthrust is then simply the fact that the lower part of the ball stands in a “lower row” than the upper part.

## Drugače: Uporaba v stroki

- **Level measurement.** A differential pressure transmitter at the bottom of a tank measures $\Delta p = \rho g h$, and the controller calculates $h = \Delta p/(\rho g)$. If the density changes (temperature, composition), the reading is wrong, so we compensate for it or measure the density with a second transmitter across a known height difference.
- A **U-tube manometer** on an orifice plate in a pipeline measures the pressure drop, from which we calculate the flow rate; with water above mercury, it is the density difference $\rho_\mathrm{m} - \rho$ that counts.
- **Storage tanks and sluice gates.** The pressure on a wall increases with depth, so the lower courses of the shell of large tanks are thicker, and gates are designed for the force at the centre of pressure.
- A **hydrometer** floats in a solution and sinks in until $V_\mathrm{sub}/V = \bar\rho/\rho$; on its scale we read the density of acids, battery electrolyte or sugar solutions.

## Drugače: Bolj natančno

**Compressible fluid.** The equation $\mathrm{d}p/\mathrm{d}z = -\rho g$ also holds for a gas, except that $\rho$ is not constant. For an ideal gas $\rho = pM/(RT)$; at constant temperature, integration gives an exponential decrease of pressure with height.

**The centre of pressure in numbers.** For the window in Example 2 ($\theta = 90^\circ$): $I_\mathrm{T} = \dfrac{b a^3}{12} = \dfrac{1.2 \cdot 0.8^3}{12} = 0.0512\,\mathrm{m^4}$, so $y_\mathrm{P} = 2.4 + \dfrac{0.0512}{2.4 \cdot 0.96} \approx 2.422\,\mathrm{m}$. The point of action is $2.2\,\mathrm{cm}$ below the centroid; the difference decreases with depth, because $y_\mathrm{T}$ in the denominator grows.

**Upthrust for any body.** The resultant of the pressure on a closed surface $S$ is $\vec F = -\oint_S p\,\vec n\,\mathrm{d}S$. By Gauss's theorem this is $-\int_V \nabla p\,\mathrm{d}V = \rho g V\,\vec e_z$, since $\nabla p = -\rho g\,\vec e_z$. The position of the centre of buoyancy relative to the centre of gravity of the body determines the stability of floating bodies.

## Preveri se

? The pressure gauge on a bicycle pump reads $4\,\mathrm{bar}$. What does it show?
- The absolute pressure of the air in the tyre, $4\,\mathrm{bar}$ above vacuum.
~ Most gauges measure the difference from the surroundings, not from vacuum; the absolute pressure is about $5\,\mathrm{bar}$.
+ The gauge pressure: by how much the pressure in the tyre exceeds the atmospheric pressure of the surroundings.
- The force of the air on the whole inner surface of the tyre.
~ The bar is a unit of pressure (force per unit area), not of force; you would get the force only by multiplying by the area.
> The gauge shows the gauge pressure $p - p_0$. The absolute pressure is $4\,\mathrm{bar} + p_0 \approx 5\,\mathrm{bar}$.

? Three vessels: water ($\rho = 1000\,\mathrm{kg/m^3}$) to a height of $3.0\,\mathrm{m}$, glycerol ($1260\,\mathrm{kg/m^3}$) to $2.5\,\mathrm{m}$ and oil ($920\,\mathrm{kg/m^3}$) to $4.0\,\mathrm{m}$. Rank the gauge pressure at the bottom from the largest to the smallest.
- glycerol > water > oil
~ You looked only at the density. The hydrostatic pressure is proportional to the product $\rho h$.
- oil > water > glycerol
~ You looked only at the height. Despite its lower column, glycerol has a larger $\rho h$ than water.
+ oil > glycerol > water
> $\rho h$: oil $3680$, glycerol $3150$, water $3000\,\mathrm{kg/m^2}$; the pressure is this product multiplied by $g$.

? A swimmer holds a submerged ball $0.5\,\mathrm{m}$ below the surface and pushes it down to $3\,\mathrm{m}$. What happens to the upthrust on the ball (the ball is rigid and does not compress)?
- It increases, because the pressure is larger deeper down.
~ The pressure on all sides of the ball is larger, but the difference between the lower and the upper part stays the same.
- It decreases, because there is more water above the ball pressing it down.
~ The water above the ball increases the pressure below the ball by the same amount too; the difference does not change.
+ It stays the same, because it depends only on the volume of the ball and the density of the water.
> $F_\mathrm{b} = \rho g V$ does not contain the depth. A soft ball would be compressed deeper down, and the upthrust would decrease.

? What is the gauge pressure in fresh water at a depth of $10\,\mathrm{m}$?
- $9.81\,\mathrm{kPa}$
~ That is the pressure at $1\,\mathrm{m}$; did you forget to multiply by the depth?
+ $98.1\,\mathrm{kPa}$
- $199\,\mathrm{kPa}$
~ That is the absolute pressure; the question asks for the gauge pressure, without $p_0$.
> $\rho g h = 1000 \cdot 9.81 \cdot 10\,\mathrm{Pa} = 98\,100\,\mathrm{Pa} \approx 0.98\,\mathrm{bar}$.

? An inflatable stand-up paddleboard (SUP) has a volume of $0.30\,\mathrm{m^3}$ and a mass of $10\,\mathrm{kg}$. What is the largest mass of load it can carry in fresh water before it is completely submerged?
- $300\,\mathrm{kg}$
~ That is the mass of the water displaced; you forgot that part of the upthrust supports the board itself.
+ $290\,\mathrm{kg}$
- $2943\,\mathrm{kg}$
~ You mixed up force and mass: $\rho g V = 2943\,\mathrm{N}$, which is a force, not a mass.
> When fully submerged $\rho V = (m_\text{board} + m_\text{load})$: $1000 \cdot 0.30 - 10 = 290\,\mathrm{kg}$.

:::simboli
p | absolute pressure in the liquid | p = p_0 + \rho g h | Pa
p_0 | atmospheric pressure above the surface | | Pa | approximately 101 325 Pa
p_\mathrm{n} | gauge pressure (hydrostatic pressure) | p_\mathrm{n} = p - p_0 = \rho g h | Pa
\rho | density of the liquid | | kg/m^3 | for water 1000 kg/m³
g | acceleration due to gravity | | m/s^2 | 9{,}81 m/s²
h | depth below the surface | | m
F | force of the liquid on a surface | F = \rho g h_\mathrm{T} A | N | for the ball the resultant F = F_b − mg
h_\mathrm{T} | depth of the centroid of the surface | | m | vertical rectangle: h_T = h₁ + a/2
h_1 | depth of the upper edge of the surface | | m
A | area of the surface | | m^2 | rectangle: A = ab
a | edge of the cube or height of the rectangular surface | | m
b | width of the rectangular surface | | m
F_\mathrm{b} | upthrust | F_\mathrm{b} = \rho g V | N | Archimedes' principle
V | volume of the submerged body | | m^3 | for a sphere V = 4/3 π r³
r | radius of the ball | | m
m | mass of the body | | kg
z | vertical coordinate (axis upwards) | | m
x | horizontal coordinate | | m
\alpha | angle of the sloping face of the prism to the horizontal | | °
\rho_\mathrm{m} | density of the manometer liquid | | kg/m^3
\Delta h | difference between the levels in the U-tube | | m | p_1 − p_2 = (ρ_m − ρ) g Δh
\bar\rho | average density of the body | | kg/m^3 | it floats if this is less than ρ
V_\mathrm{sub} | volume of the submerged part | V_\mathrm{sub} = \dfrac{\bar\rho}{\rho} V | m^3
m_\mathrm{Pb} | mass of the lead weight | | kg
\rho_\mathrm{Pb} | density of lead | | kg/m^3 | 11 340 kg/m³
y | distance along the plane from its intersection with the liquid surface | | m
\theta | angle of inclination of the plane to the liquid surface | | °
y_\mathrm{T} | position of the centroid of the surface, measured along the plane | | m
y_\mathrm{P} | position of the centre of pressure, measured along the plane | y_\mathrm{P} = y_\mathrm{T} + \frac{I_\mathrm{T}}{y_\mathrm{T} A} | m | below the centroid, except for a horizontal surface
I_\mathrm{T} | second moment of area about the axis through the centroid | | m^4 | for a rectangle b a³/12
:::
