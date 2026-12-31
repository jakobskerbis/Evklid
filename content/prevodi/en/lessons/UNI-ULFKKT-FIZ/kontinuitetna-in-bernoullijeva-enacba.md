---
izvirnik: 214108e91e3f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On holiday you dive to a depth of $15\,\mathrm{m}$: how many times greater is the pressure on your eardrums than on the beach? Almost two and a half times, as Example 1 shows. When you cover part of the opening of a garden hose with your thumb, the jet squirts further. We describe a fluid by its **pressure**, **density** and **flow velocity** at every point.

First a fluid at rest (**hydrostatics**), then the flow of an **ideal fluid**: the **continuity equation** expresses conservation of mass, and **Bernoulli's equation** conservation of energy. With them you can calculate the pressure in a water supply, the flow rate in a pipe of a chemical plant and the time a tank takes to drain.

## Razlaga

### A fluid at rest

**1. Pressure and density.** Pressure is the force per unit area acting perpendicular to a surface: $p = F/S$. The unit is the pascal, $1\,\mathrm{Pa} = 1\,\mathrm{N/m^2}$; we also often use $1\,\mathrm{bar} = 10^5\,\mathrm{Pa}$, and standard atmospheric pressure is $p_0 \approx 1.013 \cdot 10^5\,\mathrm{Pa}$. Density is $\rho = m/V$; for water $\rho \approx 1000\,\mathrm{kg/m^3}$, for air at room conditions about $1.2\,\mathrm{kg/m^3}$. Liquids are almost incompressible, so their density is practically constant.

**2. Hydrostatic pressure.** In a fluid at rest the pressure increases with depth, because each layer has to support the weight of the fluid above it.

**Theorem.** Let the fluid be incompressible (density $\rho$ the same everywhere) and at rest in a uniform gravitational field $g$. Then the pressure at a depth $h$ below the surface, at which the pressure is $p_0$, is

$$p(h) = p_0 + \rho g h.$$

*Derivation:* a thin horizontal layer of area $S$ and thickness $\mathrm{d}z$ ($z$ increases upwards) is at rest, so the sum of the vertical forces is zero: $p(z)S - p(z + \mathrm{d}z)S - \rho g S\,\mathrm{d}z = 0$, hence $\mathrm{d}p/\mathrm{d}z = -\rho g$. Since $\rho$ is constant, integration from the surface to the depth $h$ gives $p - p_0 = \rho g h$. The pressure depends only on depth, not on the shape of the container (the hydrostatic paradox). The difference $p - p_0$ is called the gauge pressure; manometers usually show gauge pressure, while barometers show absolute pressure.

*Hiter preizkus:* is the pressure at the bottom of a narrow, $10\,\mathrm{m}$ high tube of water lower than at the bottom of a lake $10\,\mathrm{m}$ deep? *(No, it is the same: only depth matters.)*

**3. Pascal's law.** Let an incompressible fluid in a closed container be at rest. If we increase the pressure at one place by $\Delta p$, the pressure increases by the same $\Delta p$ at every point of the fluid and on the walls of the container. This follows from the theorem in point 2: the pressure difference between two points is $\rho g$ times the height difference and does not change when we change $p_0$. Hydraulic presses and brakes are based on this: for piston areas $S_1$ and $S_2$, $F_2 = F_1 S_2/S_1$.

*Hiter preizkus:* the large piston has $50$ times the area of the small one, and you push on the small one with $100\,\mathrm{N}$. What is the force of the large piston? *($5000\,\mathrm{N}$.)*

**4. Upthrust (Archimedes' principle).** Let a body be wholly or partly immersed in a fluid at rest. Then the resultant of the pressure forces of the fluid on the body is vertical, directed upwards and equal to the weight of the displaced fluid:

$$F_{b} = \rho_{\text{liq}}\,g\,V_{\text{sub}}.$$

*Proof:* in our minds we replace the body by fluid of the same shape. This fluid is at rest, so the pressure forces of the surroundings on it exactly balance its weight $\rho_{\text{liq}} g V_{\text{sub}}$. The pressure forces depend only on the surrounding pressure and the shape of the surface, not on the substance inside, so the body experiences the same resultant. For a vertical cylinder of cross-section $S$ and height $a$: $F_{b} = (p_{\text{bottom}} - p_{\text{top}})S = \rho_{\text{liq}} g a S$. A body floats if its average density is less than the density of the fluid; the immersed fraction of its volume is then $\rho_{\text{body}}/\rho_{\text{liq}}$.

:::premisli
An iron cube and a wooden cube of equal volume are completely immersed in water (you are holding the wooden one below the surface). When you let go of them, the iron one sinks and the wooden one rises. Does this mean that a greater upthrust acts on the wooden one?
---
It is the same on both. The upthrust is the weight of the displaced water, and this depends only on the immersed volume and the density of water, not on the material of the cube. The iron cube sinks because its weight is greater than the upthrust.
:::

### A flowing fluid

**5. Describing the flow.** In **steady flow** the velocity at each point does not change with time. Lines that are tangential to the velocity at every point are **streamlines**; a bundle of streamlines forms a **stream tube**. An **ideal fluid** is incompressible and has no internal friction (it is inviscid). This model describes water and air at moderate speeds well when we are not interested in losses at the walls.

**6. The continuity equation.** The **volume flow rate** is the volume that flows through a cross-section per unit time: $\Phi_V = \mathrm{d}V/\mathrm{d}t = Sv$ (unit $\mathrm{m^3/s}$), and the mass flow rate is $\Phi_m = \rho S v$ (the velocity is perpendicular to the cross-section and uniform over it).

**Theorem.** Let the flow be steady. Then the mass flow rate through every cross-section of a stream tube is the same:

$$\rho_1 S_1 v_1 = \rho_2 S_2 v_2, \qquad \text{for an incompressible fluid } S_1v_1 = S_2v_2.$$

*Proof:* no fluid flows through the lateral surface of the stream tube, because the velocity there is tangential to it. In steady flow the mass between cross-sections 1 and 2 does not change with time, and mass is neither lost nor created. So in the time $\mathrm{d}t$ the mass $\rho_1 S_1 v_1\,\mathrm{d}t$ entering through cross-section 1 must equal the mass $\rho_2 S_2 v_2\,\mathrm{d}t$ leaving through cross-section 2.

Where a pipe narrows, the flow speeds up. For a circular cross-section $S = \pi d^2/4$, so the velocity is inversely proportional to the **square** of the diameter. If a pipe branches, the flow rate in the main pipe equals the sum of the flow rates in the branches.

:::premisli
In the narrower part of a horizontal pipe the water flows faster. Predict: is the pressure there higher or lower than in the wider part? Why?
---
Lower. The water accelerates as it enters the constriction, and for it to accelerate, a resultant of the pressure forces must act on it in the direction of flow. The pressure behind it (in the wider part) must therefore be higher than the pressure in front of it (in the narrower part). Bernoulli's equation states this quantitatively.
:::

**7. Bernoulli's equation.**

**Theorem.** Let the flow be steady, the fluid ideal (incompressible and inviscid), and let the only body force (a force on the whole volume of the fluid, not just on its boundary) be the weight. Then along every streamline

$$p + \tfrac{1}{2}\rho v^2 + \rho g z = \text{const.},$$

where $z$ is the height above a chosen plane.

*Derivation:* consider the fluid in a thin stream tube between cross-sections 1 and 2. In the time $\mathrm{d}t$ the rear boundary moves by $v_1\,\mathrm{d}t$ and the front one by $v_2\,\mathrm{d}t$; because of continuity the displaced volume is the same at both ends, $\mathrm{d}V = S_1v_1\,\mathrm{d}t = S_2v_2\,\mathrm{d}t$. The pressure forces on the cross-sections do work $p_1S_1v_1\,\mathrm{d}t - p_2S_2v_2\,\mathrm{d}t = (p_1 - p_2)\,\mathrm{d}V$; on the lateral surface they are perpendicular to the velocity, and there is no friction. The weight does work $-\rho\,\mathrm{d}V\,g(z_2 - z_1)$. Since the flow is steady, it is as if $\mathrm{d}V$ had been transferred from cross-section 1 to cross-section 2, so the change in kinetic energy is $\tfrac{1}{2}\rho\,\mathrm{d}V(v_2^2 - v_1^2)$. The work-energy theorem (the work of all the forces equals the change in kinetic energy), divided by $\mathrm{d}V$, gives $p_1 + \tfrac{1}{2}\rho v_1^2 + \rho g z_1 = p_2 + \tfrac{1}{2}\rho v_2^2 + \rho g z_2$.

The terms have the unit of pressure and represent energy per unit volume: $p$ is the “pressure” energy (the work of the pressure forces), $\tfrac{1}{2}\rho v^2$ the kinetic energy and $\rho g z$ the potential energy per unit volume. Where the velocity is greater, the pressure is lower (at the same height). For $v = 0$ the equation reduces to the hydrostatic one, $p + \rho g z = \text{const.}$

**8. Consequences of Bernoulli's equation.**

- **Torricelli's theorem:** water flows out of an opening at a depth $h$ below the surface of a large open tank with speed $v = \sqrt{2gh}$, the same as in free fall from a height $h$. The conditions: the pressure at the surface and around the jet is $p_0$, and the opening is small compared with the surface, so by continuity the speed of the surface is negligible. *Derivation:* Bernoulli's equation between the surface ($p_0$, $v \approx 0$, $z = h$) and the jet just outside the opening ($p_0$, $v$, $z = 0$) gives $p_0 + \rho g h = p_0 + \tfrac{1}{2}\rho v^2$.
- **Venturi meter:** in a horizontal constricted pipe we measure the pressure difference $\Delta p = p_1 - p_2 = \tfrac{1}{2}\rho(v_2^2 - v_1^2)$ and calculate the flow rate using the continuity equation.
- **Aerodynamic lift:** air moves faster above a curved wing than below it, so the pressure above is lower.

*Hiter preizkus:* at what speed does water flow out of an opening $20\,\mathrm{m}$ below the surface? *(About $19.8\,\mathrm{m/s}$, like a stone after falling $20\,\mathrm{m}$.)*

**9. Solution procedure.** (1) Choose two points on the same streamline where you know as many quantities as possible. (2) Relate the velocities using the continuity equation. (3) Write down Bernoulli's equation between the points. (4) Solve for the unknown and check whether the pressure makes sense (absolute pressure cannot be negative).

## Rešeni primeri

### Example 1 (easier)

A diver descends to a depth of $15\,\mathrm{m}$ in sea water of density $1025\,\mathrm{kg/m^3}$. The atmospheric pressure above the surface is $1.013 \cdot 10^5\,\mathrm{Pa}$. What are the gauge pressure and the absolute pressure at this depth? Take $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $h = 15\,\mathrm{m}$, $\rho = 1025\,\mathrm{kg/m^3}$, $p_0 = 1.013 \cdot 10^5\,\mathrm{Pa}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the gauge pressure $p - p_0$ and the absolute pressure $p$

:::formula
$p = p_0 + \rho g h$
:::

**Rešitev:**

1. The gauge pressure is caused by the weight of the water above the diver: $\rho g h = 1025\,\mathrm{kg/m^3} \cdot 9.81\,\mathrm{m/s^2} \cdot 15\,\mathrm{m} \approx 1.508 \cdot 10^5\,\mathrm{Pa}$.
2. The air also presses on the surface, so we add its pressure to the gauge pressure: $p = 1.013 \cdot 10^5\,\mathrm{Pa} + 1.508 \cdot 10^5\,\mathrm{Pa} \approx 2.52 \cdot 10^5\,\mathrm{Pa}$.
3. Answer: the gauge pressure is approximately $1.51 \cdot 10^5\,\mathrm{Pa}$ (about $1.5\,\mathrm{bar}$), and the absolute pressure is approximately $2.52 \cdot 10^5\,\mathrm{Pa}$, which is two and a half times as much as at the surface.

### Example 2

Water flows through a pipe with an internal diameter of $2.0\,\mathrm{cm}$ at a speed of $1.5\,\mathrm{m/s}$. At the end there is a nozzle with an internal diameter of $1.0\,\mathrm{cm}$. What is the volume flow rate, and at what speed does the water flow out of the nozzle?

**Podatki:** $d_1 = 2.0\,\mathrm{cm} = 0.020\,\mathrm{m}$, $v_1 = 1.5\,\mathrm{m/s}$, $d_2 = 1.0\,\mathrm{cm} = 0.010\,\mathrm{m}$, water is incompressible
**Iščemo:** the volume flow rate $\Phi_V$ and the speed $v_2$

:::formula
$\Phi_V = S_1v_1$, $S = \dfrac{\pi d^2}{4}$, $S_1v_1 = S_2v_2 \Rightarrow v_2 = v_1\left(\dfrac{d_1}{d_2}\right)^2$
:::

**Rešitev:**

1. The cross-section of the pipe (diameter in metres, so that we get $\mathrm{m^2}$): $S_1 = \pi (0.020\,\mathrm{m})^2/4 \approx 3.14 \cdot 10^{-4}\,\mathrm{m^2}$.
2. Flow rate: $\Phi_V = 3.14 \cdot 10^{-4}\,\mathrm{m^2} \cdot 1.5\,\mathrm{m/s} \approx 4.71 \cdot 10^{-4}\,\mathrm{m^3/s} = 0.471\,\mathrm{L/s}$.
3. The ratio of the diameters is $2$ and the ratio of the cross-sections is $4$, so $v_2 = 4 \cdot 1.5\,\mathrm{m/s} = 6.0\,\mathrm{m/s}$.
4. Answer: the flow rate is approximately $0.47\,\mathrm{L/s}$, and the water flows out of the nozzle at a speed of $6.0\,\mathrm{m/s}$.

### Example 3 (harder)

A water pipe on the ground floor has an internal diameter of $3.0\,\mathrm{cm}$, and the water in it flows at a speed of $0.80\,\mathrm{m/s}$ at an absolute pressure of $3.0 \cdot 10^5\,\mathrm{Pa}$. The pipe rises to the second floor, $6.0\,\mathrm{m}$ higher, where it narrows to a diameter of $1.5\,\mathrm{cm}$. What are the speed and the pressure of the water in the upper pipe? The water heater on the second floor needs at least $2.0 \cdot 10^5\,\mathrm{Pa}$: what is the smallest diameter of the upper pipe for which the pressure does not fall below this limit (the data for the ground floor remain the same)? Treat water as an ideal fluid of density $1000\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $d_1 = 3.0\,\mathrm{cm}$, $v_1 = 0.80\,\mathrm{m/s}$, $p_1 = 3.0 \cdot 10^5\,\mathrm{Pa}$, $z_2 - z_1 = 6.0\,\mathrm{m}$, $d_2 = 1.5\,\mathrm{cm}$, $p_{\min} = 2.0 \cdot 10^5\,\mathrm{Pa}$, $\rho = 1000\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the speed $v_2$ and the pressure $p_2$; the smallest diameter $d_{\min}$

:::formula
$v_2 = v_1\left(\dfrac{d_1}{d_2}\right)^2$; $p_1 + \tfrac{1}{2}\rho v_1^2 + \rho g z_1 = p_2 + \tfrac{1}{2}\rho v_2^2 + \rho g z_2$; $d = d_1\sqrt{v_1/v_2}$
:::

**Rešitev:**

1. Continuity (the cross-section is four times smaller, but the flow rate is the same): $v_2 = 0.80\,\mathrm{m/s} \cdot (3.0/1.5)^2 = 3.2\,\mathrm{m/s}$.
2. From Bernoulli's equation: $p_2 = p_1 + \tfrac{1}{2}\rho(v_1^2 - v_2^2) - \rho g(z_2 - z_1)$.
3. The kinetic term is negative because the water flows faster at the top: $\tfrac{1}{2} \cdot 1000 \cdot (0.64 - 10.24)\,\mathrm{Pa} = -4800\,\mathrm{Pa}$.
4. The height term (the work per unit volume needed to raise the water by $6.0\,\mathrm{m}$): $1000 \cdot 9.81 \cdot 6.0\,\mathrm{Pa} = 58\,860\,\mathrm{Pa}$.
5. $p_2 = 300\,000\,\mathrm{Pa} - 4800\,\mathrm{Pa} - 58\,860\,\mathrm{Pa} \approx 2.36 \cdot 10^5\,\mathrm{Pa}$.
6. The reverse question: a narrower pipe means a larger $v_2$ and therefore a lower $p_2$. The limiting case is $p_2 = p_{\min}$; we solve Bernoulli's equation for the kinetic term (with $\tfrac{1}{2}\rho v_1^2 = 320\,\mathrm{Pa}$): $\tfrac{1}{2}\rho v_2^2 = p_1 - p_{\min} + \tfrac{1}{2}\rho v_1^2 - \rho g(z_2 - z_1) = (300\,000 - 200\,000 + 320 - 58\,860)\,\mathrm{Pa} = 41\,460\,\mathrm{Pa}$.
7. The largest permissible speed: $v_{2,\max} = \sqrt{2 \cdot 41\,460/1000}\,\mathrm{m/s} \approx 9.11\,\mathrm{m/s}$.
8. From continuity, $d_1^2v_1 = d^2v_2$: $d_{\min} = 3.0\,\mathrm{cm} \cdot \sqrt{0.80/9.11} \approx 0.89\,\mathrm{cm}$.
9. Answer: in the upper pipe the water flows at a speed of $3.2\,\mathrm{m/s}$ at a pressure of approximately $2.36 \cdot 10^5\,\mathrm{Pa}$; the pressure decreases mainly because of the height difference and less because of the greater speed. We may narrow the upper pipe to a diameter of about $0.89\,\mathrm{cm}$ at most, otherwise the pressure falls below $2.0 \cdot 10^5\,\mathrm{Pa}$.

### Example 4: your turn

In the greenhouse of a Martian base there is a large open tank for watering plants. At the bottom, $1.8\,\mathrm{m}$ below the surface, there is a small opening with a diameter of $1.0\,\mathrm{cm}$. The gravitational acceleration on Mars is $3.71\,\mathrm{m/s^2}$, and the air in the base has the same pressure everywhere. At what speed and with what flow rate does the water flow out?

**Podatki:** $h = 1.8\,\mathrm{m}$, $d = 1.0\,\mathrm{cm} = 0.010\,\mathrm{m}$, $g_M = 3.71\,\mathrm{m/s^2}$, the tank is large and open, the air pressure above the surface and around the jet is the same
**Iščemo:** the outflow speed $v$ and the volume flow rate $\Phi_V$

:::formula
$v = \sqrt{2g_Mh}$, $S = \dfrac{\pi d^2}{4}$, $\Phi_V = Sv$
:::

**Rešitev:**

1. Torricelli's theorem holds, because the air pressure at the surface and in the jet cancels, and the surface of the large tank hardly moves.
2. Speed: $v = \sqrt{2 \cdot 3.71\,\mathrm{m/s^2} \cdot 1.8\,\mathrm{m}} \approx 3.65\,\mathrm{m/s}$.
3. The cross-section of the opening (diameter in metres): $S = \pi(0.010\,\mathrm{m})^2/4 \approx 7.85 \cdot 10^{-5}\,\mathrm{m^2}$.
4. Calculate the flow rate yourself, then check:

:::premisli
What is the flow rate in litres per second? How many times faster would the same water flow out on Earth?
---
$\Phi_V = 7.85 \cdot 10^{-5}\,\mathrm{m^2} \cdot 3.65\,\mathrm{m/s} \approx 2.87 \cdot 10^{-4}\,\mathrm{m^3/s} \approx 0.29\,\mathrm{L/s}$. Since $v \propto \sqrt{g}$, the speed on Earth would be $\sqrt{9.81/3.71} \approx 1.63$ times greater, about $5.9\,\mathrm{m/s}$.
:::

## Pogoste napake

- **Speed inversely proportional to the diameter.** When a pipe narrows to half its diameter, the cross-section decreases to a quarter and the speed **quadruples**, it does not double. Convert diameters to metres before calculating areas ($1\,\mathrm{cm^2} = 10^{-4}\,\mathrm{m^2}$).
- **Mixing absolute pressure and gauge pressure.** In Bernoulli's equation there may be only one kind of pressure on both sides. For open containers and jets into the air, the pressure at the free surfaces is $p_0$ and it cancels.
- **Greater speed, greater pressure.** This common intuition is wrong: in the narrower part of a horizontal pipe the speed is greater but the pressure is **lower**. The jet from a nozzle is fast because it is driven by a pressure difference.
- **Bernoulli for viscous flow in a long pipe.** In thin tubes (capillaries, hypodermic needles) and for very viscous liquids, losses due to internal friction dominate; the ideal model is not sufficient there.

## Povzetek

- Hydrostatics: $p = p_0 + \rho g h$; Pascal's law; upthrust $F_{b} = \rho_{\text{liq}} g V_{\text{sub}}$.
- Flow rate: $\Phi_V = Sv$, $\Phi_m = \rho S v$.
- Continuity equation (conservation of mass): $S_1v_1 = S_2v_2$ for an incompressible fluid; $v \propto 1/d^2$.
- Bernoulli's equation (conservation of energy, ideal fluid, steady flow, along a streamline): $p + \tfrac{1}{2}\rho v^2 + \rho g z = \text{const.}$
- Consequences: Torricelli $v = \sqrt{2gh}$; in a constriction the speed is greater and the pressure lower (Venturi).

## Za izpit

You must be able to state:

- the theorem on hydrostatic pressure $p = p_0 + \rho g h$ with its conditions (an incompressible fluid at rest in a uniform gravitational field) and its derivation from the equilibrium of a thin layer;
- Archimedes' principle and its proof using substitute fluid;
- the definitions of steady flow, streamline, stream tube, ideal fluid, volume flow rate and mass flow rate;
- the continuity equation with its condition (steady flow) and its proof from conservation of mass;
- Bernoulli's equation with all its conditions, its derivation using the work-energy theorem and, from it, Torricelli's theorem.

### Problem 1

A cylindrical open tank with a diameter of $1.20\,\mathrm{m}$ is filled with water to a height of $2.00\,\mathrm{m}$. At the bottom we open a circular opening with a diameter of $2.0\,\mathrm{cm}$. Treat water as an ideal fluid, $g = 9.81\,\mathrm{m/s^2}$. (a) At what speed and with what flow rate does the water start to flow out? (b) Justify why you may use Torricelli's theorem at every instant, and calculate how long it takes for the surface to fall to half its initial height and how long it takes for the tank to empty.

**Rešitev:**

1. The ratio of the cross-sections of the tank and the opening: $S/s = (D/d)^2 = (1.20/0.020)^2 = 3600$.
2. By continuity the speed of the surface is $3600$ times smaller than the speed of the jet, so its kinetic term is negligible and the flow changes very slowly (it is quasi-steady). Torricelli's theorem therefore holds at every instant with the current height $h$: $v = \sqrt{2gh}$.
3. Initial speed: $v_0 = \sqrt{2 \cdot 9.81 \cdot 2.00}\,\mathrm{m/s} \approx 6.26\,\mathrm{m/s}$.
4. Cross-section of the opening $s = \pi(0.020\,\mathrm{m})^2/4 \approx 3.14 \cdot 10^{-4}\,\mathrm{m^2}$, initial flow rate $\Phi_V = s v_0 \approx 3.14 \cdot 10^{-4} \cdot 6.26\,\mathrm{m^3/s} \approx 1.97 \cdot 10^{-3}\,\mathrm{m^3/s} = 1.97\,\mathrm{L/s}$.
5. The volume in the tank decreases at the rate of the outflow: $S\,\dfrac{\mathrm{d}h}{\mathrm{d}t} = -s\sqrt{2gh}$.
6. We separate the variables, $\dfrac{\mathrm{d}h}{\sqrt{h}} = -\dfrac{s}{S}\sqrt{2g}\,\mathrm{d}t$, and integrate from $H$ to $h$: $2(\sqrt{H} - \sqrt{h}) = \dfrac{s}{S}\sqrt{2g}\,t$, so $t = \dfrac{S}{s}\sqrt{\dfrac{2}{g}}\,(\sqrt{H} - \sqrt{h})$.
7. $\sqrt{2/g} = \sqrt{2/9.81}\,\mathrm{s/\sqrt{m}} \approx 0.4515\,\mathrm{s/\sqrt{m}}$. To half the height: $t_{1/2} = 3600 \cdot 0.4515 \cdot (\sqrt{2.00} - \sqrt{1.00})\,\mathrm{s} \approx 673\,\mathrm{s} \approx 11.2\,\mathrm{min}$.
8. Until empty ($h = 0$): $t = 3600 \cdot 0.4515 \cdot \sqrt{2.00}\,\mathrm{s} \approx 2299\,\mathrm{s} \approx 38.3\,\mathrm{min}$.
9. Answer: the water starts to flow out at a speed of $6.26\,\mathrm{m/s}$ and a flow rate of $1.97\,\mathrm{L/s}$; the surface falls to half its height in about $11\,\mathrm{min}$, and the tank empties in about $38\,\mathrm{min}$. The first half of the height flows out in less than a third of the total time, because the outflow speed is greater when the surface is higher.

### Problem 2

State Bernoulli's equation precisely, with all its conditions, and derive it. Then derive the speed of outflow from a small opening at a depth $h$ below the surface of a large **closed** tank in which there is gas at a gauge pressure $\Delta p$ above the surface (the pressure outside is $p_0$). Justify whether Torricelli's theorem also holds here, and calculate the speed for $h = 1.0\,\mathrm{m}$, $\Delta p = 0.50\,\mathrm{bar}$, $\rho = 1000\,\mathrm{kg/m^3}$, $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. Theorem: let the flow be steady, the fluid incompressible and inviscid, and the weight the only body force. Then along a streamline $p + \tfrac{1}{2}\rho v^2 + \rho g z = \text{const.}$
2. We consider the fluid in a stream tube between cross-sections 1 and 2. In the time $\mathrm{d}t$ the volume $\mathrm{d}V = S_1v_1\,\mathrm{d}t = S_2v_2\,\mathrm{d}t$ is displaced at both ends (incompressibility and continuity).
3. The work of the pressure forces is $p_1S_1v_1\,\mathrm{d}t - p_2S_2v_2\,\mathrm{d}t = (p_1 - p_2)\,\mathrm{d}V$; the forces on the lateral surface are perpendicular to the velocity, and there are no viscous forces. The work of the weight is $-\rho\,\mathrm{d}V\,g(z_2 - z_1)$.
4. Because the flow is steady, the state between the cross-sections does not change, so the change in kinetic energy is the same as if $\mathrm{d}V$ had passed from cross-section 1 to cross-section 2: $\tfrac{1}{2}\rho\,\mathrm{d}V(v_2^2 - v_1^2)$.
5. The work-energy theorem: $(p_1 - p_2)\,\mathrm{d}V - \rho\,\mathrm{d}V\,g(z_2 - z_1) = \tfrac{1}{2}\rho\,\mathrm{d}V(v_2^2 - v_1^2)$. We divide by $\mathrm{d}V$ and rearrange to obtain Bernoulli's equation.
6. Closed tank: point 1 at the surface ($p_0 + \Delta p$, $v_1 \approx 0$ because the tank is large, $z_1 = h$), point 2 in the jet ($p_0$, $v$, $z_2 = 0$): $p_0 + \Delta p + \rho g h = p_0 + \tfrac{1}{2}\rho v^2$, so $v = \sqrt{2gh + 2\Delta p/\rho}$.
7. Torricelli's theorem $v = \sqrt{2gh}$ is the special case for $\Delta p = 0$, when the pressure at the surface equals the pressure around the jet. It does not hold here: a positive gauge pressure increases the speed, a negative one decreases it (for $\Delta p < -\rho g h$ the water does not flow out at all).
8. Numbers: $2gh = 2 \cdot 9.81 \cdot 1.0\,\mathrm{m^2/s^2} = 19.62\,\mathrm{m^2/s^2}$; $2\Delta p/\rho = 2 \cdot 0.50 \cdot 10^5/1000\,\mathrm{m^2/s^2} = 100\,\mathrm{m^2/s^2}$; $v = \sqrt{119.62}\,\mathrm{m/s} \approx 10.9\,\mathrm{m/s}$.
9. Answer: $v = \sqrt{2gh + 2\Delta p/\rho} \approx 10.9\,\mathrm{m/s}$, almost $2.5$ times as much as according to Torricelli ($\sqrt{19.62} \approx 4.43\,\mathrm{m/s}$); Torricelli's theorem holds only if the pressure above the surface equals the external pressure.

## Drugače: Na sliki

A horizontal pipe with a constriction and three manometer tubes:

:::risba skica
opis: A horizontal pipe is wide on the left and on the right and is narrowed to half its diameter in the middle. A vertical manometer tube rises from each part. In both wide parts the water in the tube stands high and at the same level; above the narrow part it is much lower. The velocity arrows in the wide parts are short; the arrow in the narrow part is four times longer.
območje: 0; -1,2 .. 14; 7,6
lik: 0; 0,5 -> 4; 0,5 -> 5,5; 1 -> 8,5; 1 -> 10; 0,5 -> 14; 0,5 -> 14; 2,5 -> 10; 2,5 -> 8,5; 2 -> 5,5; 2 -> 4; 2,5 -> 0; 2,5 | ozadje
pravokotnik: 1,8; 2,5 .. 2,2; 6,5 | modra polno
pravokotnik: 6,8; 2 .. 7,2; 4 | modra polno
pravokotnik: 11,8; 2,5 .. 12,2; 6,5 | modra polno
črta: 0; 2,5 -> 1,8; 2,5 -> 1,8; 7,2 | debelo
črta: 2,2; 7,2 -> 2,2; 2,5 -> 4; 2,5 -> 5,5; 2 -> 6,8; 2 -> 6,8; 7,2 | debelo
črta: 7,2; 7,2 -> 7,2; 2 -> 8,5; 2 -> 10; 2,5 -> 11,8; 2,5 -> 11,8; 7,2 | debelo
črta: 12,2; 7,2 -> 12,2; 2,5 -> 14; 2,5 | debelo
črta: 0; 0,5 -> 4; 0,5 -> 5,5; 1 -> 8,5; 1 -> 10; 0,5 -> 14; 0,5 | debelo
puščica: 1,7; 1,5 -> 2,3; 1,5 | | | oranžna
puščica: 5,8; 1,5 -> 8,2; 1,5 | | | oranžna
puščica: 11,7; 1,5 -> 12,3; 1,5 | | | oranžna
napis: 2; -0,2 | wide: v_1 | pod
napis: 7; -0,2 | narrow: v_2 = 4v_1 | pod
napis: 12; -0,2 | wide: v_1 | pod
napis: 2,5; 6,2 | pressure p_1 | desno
napis: 7,5; 3,7 | pressure p_2 < p_1 | desno
podnapis: The height of the water in the tube shows the pressure, the length of the arrow the flow velocity.
:::

In the narrow part the streamlines are closer together (greater velocity), while the water in the tube is lower (lower pressure). Beyond the constriction both ideally return to their initial values.

## Drugače: Uporaba v stroki

**Flow measurement.** In the process industry, flow rate is measured with Venturi tubes and orifice plates (ISO 5167): it is calculated from the measured pressure difference using Bernoulli's equation and the continuity equation and corrected by the discharge coefficient, which is about $0.98$ for a Venturi tube but only about $0.6$ for a sharp-edged orifice plate (the jet contracts behind it and some of the energy is lost in eddies).

**The Pitot tube** measures the velocity of a gas in ducts and on aircraft: the difference between the stagnation pressure and the static pressure is $\tfrac{1}{2}\rho v^2$, so $240\,\mathrm{Pa}$ in air ($1.2\,\mathrm{kg/m^3}$) means $20\,\mathrm{m/s}$.

**Level and density.** From the hydrostatic gauge pressure at the bottom of a tank, the control system calculates the height of the surface $h = \Delta p/(\rho g)$: $14.7\,\mathrm{kPa}$ for water means $1.50\,\mathrm{m}$. With a hydrostatic balance we obtain the volume of a sample from the upthrust: $50.0\,\mathrm{g}$ in air and $31.5\,\mathrm{g}$ in water give $18.5\,\mathrm{cm^3}$ and a density of $2.70\,\mathrm{g/cm^3}$ (aluminium).

**The water aspirator.** In vacuum filtration a fast jet of water lowers the pressure in a constriction and sucks air out of the Büchner funnel; the lowest attainable pressure is limited by the vapour pressure of water, about $3\,\mathrm{kPa}$.

## Drugače: Bolj natančno

**Compressible fluid.** The equation $\mathrm{d}p/\mathrm{d}z = -\rho g$ from the Explanation also holds when $\rho$ is not constant. For an ideal gas at constant temperature $\rho = pM/(RT)$, and the solution is the barometric formula $p(z) = p_0\,e^{-Mgz/(RT)}$.

**The continuity equation in differential form.** In general, for a compressible fluid $\frac{\partial\rho}{\partial t} + \nabla\cdot(\rho\vec{v}) = 0$; for an incompressible one $\nabla\cdot\vec{v} = 0$. Bernoulli's equation follows from Euler's equation $\rho\left(\frac{\partial\vec{v}}{\partial t} + (\vec{v}\cdot\nabla)\vec{v}\right) = -\nabla p + \rho\vec{g}$ for steady flow, integrated along a streamline.

**Limits of the model.** Real fluids are viscous. In a thin pipe of radius $r$ and length $l$ the flow rate in laminar flow is $\Phi_V = \frac{\pi r^4\Delta p}{8\eta l}$ (Poiseuille's law), where $\eta$ is the viscosity. The type of flow is indicated by the Reynolds number $Re = \rho v d/\eta$; in circular pipes the flow is usually laminar for $Re \lesssim 2000$.

## Preveri se

? What is the gauge pressure in water ($\rho = 1000\,\mathrm{kg/m^3}$) at a depth of $10\,\mathrm{m}$ ($g = 9.81\,\mathrm{m/s^2}$)?
- $9.81\,\mathrm{kPa}$
~ Too small by a factor of $10$: this is the gauge pressure at a depth of $1\,\mathrm{m}$. Check whether you really inserted the depth in metres.
+ $98.1\,\mathrm{kPa}$
- $199\,\mathrm{kPa}$
~ This is the absolute pressure: you added the atmospheric pressure $p_0$ to the gauge pressure, but the question asks only for $\rho g h$.
> $\rho g h = 1000 \cdot 9.81 \cdot 10\,\mathrm{Pa} = 98.1\,\mathrm{kPa}$.

? A pipe narrows to half its diameter. How does the speed of an ideal fluid change?
- It doubles.
~ You linked the speed to the diameter instead of to the cross-sectional area; the area falls to a quarter, because $S \propto d^2$.
+ It increases by a factor of $4$.
- It falls to one half.
~ A narrower pipe does not slow the flow down: the same volume must pass through a smaller cross-section every second, so the flow speeds up.
> From $S_1v_1 = S_2v_2$ and $S \propto d^2$ it follows that $v_2/v_1 = (d_1/d_2)^2 = 4$.

? A wooden cube of density $600\,\mathrm{kg/m^3}$ floats on water ($1000\,\mathrm{kg/m^3}$). What fraction of its volume is below the surface?
- $40\,\%$
~ This is the fraction above the surface, $1 - 0.60$; the question asks for the immersed part.
- $100\,\%$
~ Only a cube denser than water would be completely immersed; wood is less dense, so it floats and part of it sticks out of the water.
+ $60\,\%$
> In equilibrium the upthrust equals the weight: $\rho_v g V_{\text{sub}} = \rho_l g V$, so $V_{\text{sub}}/V = 600/1000 = 0.60$.

? At what speed does water flow out of a small opening $5.0\,\mathrm{m}$ below the surface of a large open tank ($g = 9.81\,\mathrm{m/s^2}$)?
- $49\,\mathrm{m/s}$
~ You calculated $gh \approx 49\,\mathrm{m^2/s^2}$ and forgot the factor $2$ and the square root; the unit of this result is not $\mathrm{m/s}$.
+ $9.9\,\mathrm{m/s}$
- $7.0\,\mathrm{m/s}$
~ You left out the factor $2$ under the square root: $\sqrt{gh} \approx 7.0\,\mathrm{m/s}$. The speed is the same as in free fall, $v^2 = 2gh$.
> According to Torricelli, $v = \sqrt{2gh} = \sqrt{2 \cdot 9.81 \cdot 5.0}\,\mathrm{m/s} \approx 9.9\,\mathrm{m/s}$.

? A horizontal pipe is wide, then narrow, then equally wide again. Which description matches the flow of an ideal fluid (wide – narrow – wide)?
- Speed: low – high – low; pressure: low – high – low.
~ This is the intuition “faster means higher pressure”. It is precisely the pressure difference that accelerates the fluid into the constriction, so the pressure there is lower.
- Speed: high – low – high; pressure: high – low – high.
~ The narrower part is not a “plug” that slows the flow down: by the continuity equation the speed there is greater, because the cross-section is smaller.
+ Speed: low – high – low; pressure: high – low – high.
> By $S_1v_1 = S_2v_2$ the speed is greatest in the narrow part, and by Bernoulli's equation at the same height the pressure there is lowest.

:::simboli
p | pressure | p = \frac{F}{S} | Pa | in a fluid at rest p = p₀ + ρgh
F | force perpendicular to the surface | | N
p_0 | pressure at the surface (atmospheric pressure) | | Pa | standard atmospheric pressure 1.013 · 10⁵ Pa
p_1, p_2 | pressure at cross-sections 1 and 2 | | Pa
h | depth below the surface | | m
\rho | density of the fluid | \rho = \frac{m}{V} | kg/m^3 | water: 1000 kg/m³
\rho_1, \rho_2 | density of the fluid at cross-sections 1 and 2 | | kg/m^3 | equal for an incompressible fluid
\rho_{\text{liq}} | density of the fluid | | kg/m^3
g | acceleration due to gravity | | m/s^2 | 9{,}81 m/s²
g_M | acceleration due to gravity on Mars | | m/s^2 | 3{,}71 m/s²
F_{b} | upthrust | F_{b} = \rho_{\text{liq}}\,g\,V_{\text{sub}} | N
V_{\text{sub}} | volume of the immersed part of the body | | m^3
S | cross-sectional area of the pipe | | m^2 | circular pipe: S = πd²/4
S_1, S_2 | areas of cross-sections 1 and 2 | | m^2
v | velocity of the fluid | | m/s
v_1, v_2 | velocity of the fluid at cross-sections 1 and 2 | S_1v_1 = S_2v_2 | m/s
z | height above a chosen plane | | m
z_1, z_2 | heights of cross-sections 1 and 2 | | m
\Phi_V | volume flow rate | \Phi_V = Sv | m^3/s
d | internal diameter of the pipe | | m
d_1, d_2 | pipe diameters at cross-sections 1 and 2 | | m
d_{\min} | smallest permissible pipe diameter | d_{\min} = d_1\sqrt{v_1/v_{2,\max}} | m
p_{\min} | minimum required pressure | | Pa
\Delta p | pressure difference or gauge pressure | | Pa
\Phi_m | mass flow rate | \Phi_m = \rho S v | kg/s
D | diameter of the tank | | m
H | initial height of the surface | | m
s | cross-section of the opening | | m^2
t | time | | s
:::
