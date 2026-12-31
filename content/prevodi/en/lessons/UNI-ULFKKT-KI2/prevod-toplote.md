---
izvirnik: f0ad0dbe6392
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A pharmacy receives vaccines in a polystyrene box with ice packs. The label on the box says that the vaccine stays below $8\,^\circ\mathrm{C}$ for approximately $24$ hours. Another box, which looks the same but has walls twice as thick, lasts almost $48$ hours. From thermodynamics you know how to calculate *how much* heat ice needs in order to melt ($Q = m\,q_t$), but not *how fast* this heat gets through the wall. The first law says nothing about time. For time we need a law that links the heat flow with the thickness of the wall, the substance and the temperature difference. This is **Fourier's law of heat conduction**. We use it to design cold chains for medicines and blood, the insulation of steam pipes for autoclaves and the walls of incubators and freeze dryers, and also to understand why subcutaneous fat protects the body from the cold.

## Razlaga

### What the measurements show

The thermal conductivity of insulation boards is measured with a guarded hot plate apparatus: a sample board is clamped between a warm and a cold metal plate, and the electrical power of the heater is measured, which in the steady state equals the heat flow through the sample. Four measurements on the same type of expanded polystyrene with an area of $0.25\,\mathrm{m^2}$ (thickness $d$ in mm, temperature difference $\Delta T$ in K, heat flow $\Phi$ in W):

| $d$ | $\Delta T$ | $\Phi$ |
|---|---|---|
| $20$ | $10$ | $4.38$ |
| $20$ | $20$ | $8.75$ |
| $40$ | $20$ | $4.38$ |
| $40$ | $40$ | $8.75$ |

From the first two rows: twice the temperature difference gives twice the heat flow. From the second and third: twice the thickness gives half the heat flow. The fourth row confirms both: the heat flow depends only on the ratio $\Delta T/d$. Repeating the measurement with a board of twice the area gives twice the heat flow. So a single material constant $\lambda$ describes all the measurements:

$$\Phi = \lambda A \frac{\Delta T}{d}.$$

From the first row $\lambda = \Phi d/(A\,\Delta T) = 4.375 \cdot 0.020/(0.25 \cdot 10) = 0.035\,\mathrm{W/(m\,K)}$.

### Concepts

**Definition.** The **heat flow** $\Phi = \mathrm{d}Q/\mathrm{d}t$ is the heat that passes through a surface per unit time; the unit is $\mathrm{W}$. The **heat flux** $q = \Phi/A$ is the heat flow through a unit area perpendicular to the direction of flow; the unit is $\mathrm{W/m^2}$.

**Definition.** **Conduction** is the transfer of heat through a substance without macroscopic motion of the substance: energy is exchanged between neighbouring particles (lattice vibrations, collisions of molecules, in metals mainly free electrons). Conduction is the only way heat is transferred in a solid opaque substance; in liquids and gases it is accompanied by convection and radiation, which we deal with later.

**Definition.** The **steady state** is a state in which the temperature does not change with time at any point. Then all the heat that enters a layer also leaves it.

### Fourier's law

**Fourier's law.** In an isotropic substance the heat flux is proportional to the temperature gradient and directed towards the lower temperature:

$$\vec{q} = -\lambda\,\nabla T, \qquad q_x = -\lambda\frac{\mathrm{d}T}{\mathrm{d}x}.$$

The coefficient of proportionality $\lambda$ is the **thermal conductivity** with the unit $\mathrm{W/(m\,K)}$. The minus sign means that heat flows in the direction of falling temperature: where $T$ falls with $x$ ($\mathrm{d}T/\mathrm{d}x < 0$), $q_x > 0$. The law is empirical, like Ohm's law; it holds as long as $\lambda$ does not depend on direction (wood and composites are anisotropic) and the gradients are moderate.

Orders of magnitude at room temperature (in $\mathrm{W/(m\,K)}$): copper $400$; aluminium $237$; carbon steel $50$; stainless steel $16$; glass $1.0$; water $0.60$; muscle $0.5$; fatty tissue $0.2$; mineral wool $0.040$; polystyrene $0.035$; polyurethane foam $0.025$; still air $0.026$. Good insulators are mostly air trapped in small cells so that it cannot move.

**Derivation for a plane wall.** Let the wall have thickness $d$ and be made of a homogeneous substance with constant $\lambda$; let it be very wide compared with $d$ (heat flows only in the $x$ direction), in the steady state and without heat sources in it. The surface temperatures are $T_1$ at $x = 0$ and $T_2$ at $x = d$.

1. Balance for a thin layer between $x$ and $x + \mathrm{d}x$: what enters must leave, so $q(x) = q(x + \mathrm{d}x)$, hence $\mathrm{d}q/\mathrm{d}x = 0$ and $q$ is constant.
2. From Fourier's law $\mathrm{d}T/\mathrm{d}x = -q/\lambda$ is constant, so the temperature in the wall is a **linear** function of $x$.
3. Integration from $0$ to $d$: $T_2 - T_1 = -q\,d/\lambda$, hence $q = \lambda(T_1 - T_2)/d$ and

$$\Phi = \frac{\lambda A}{d}\,(T_1 - T_2).$$

This is exactly what the measurements showed, but now we also know under what conditions it holds.

:::premisli
In a wall with constant $\lambda$ the temperature profile is a straight line. What would it be like if $\lambda$ increased with temperature (as it does in many insulating materials)? Where would it be steeper?
---
It would no longer be a straight line. The heat flux $q = -\lambda\,\mathrm{d}T/\mathrm{d}x$ is still the same everywhere, so the steepness $|\mathrm{d}T/\mathrm{d}x| = q/\lambda$ must be larger where $\lambda$ is smaller, that is, on the cold side. The profile is flatter on the warm side and steeper on the cold side.
:::

### Thermal resistance

The expression $\Phi = \lambda A\Delta T/d$ has the same form as Ohm's law $I = U/R$: the heat flow corresponds to the electric current, the temperature difference to the voltage. We therefore define:

**Definition.** The **thermal resistance** of a layer is the ratio of the temperature difference across it to the heat flow through it, $R_t = \Delta T/\Phi$; the unit is $\mathrm{K/W}$. For a plane wall

$$R_t = \frac{d}{\lambda A}.$$

The **area-specific thermal resistance** $R_A = d/\lambda$ (unit $\mathrm{m^2\,K/W}$) is the resistance of one square metre; with it $q = \Delta T/R_A$. In civil engineering it is simply called $R$, and the reciprocal of the total resistance of the wall is called the thermal transmittance $U$.

**Theorem (series connection).** In the steady state, let heat pass through $n$ layers that are in close contact and through which the same heat flow $\Phi$ passes. Then the total resistance is the sum of the resistances of the layers:

$$R_\mathrm{tot} = R_1 + R_2 + \dots + R_n.$$

**Proof.** Across layer $i$ the temperature drop is $\Delta T_i = \Phi R_i$, because $\Phi$ is the same for all layers (steady state, no sources). The total difference is the sum of the drops: $\Delta T = \sum\Delta T_i = \Phi\sum R_i$, so $\Delta T/\Phi = \sum R_i$. ∎

Two consequences are the most important in practice. First, the temperature drop across a layer is proportional to its resistance: $\Delta T_i/\Delta T = R_i/R_\mathrm{tot}$. Almost the entire difference “drops” across the insulation, while the metal casing has almost the same temperature on both sides. Second, we calculate the intermediate temperatures one after another, $T_{i+1} = T_i - \Phi R_i$.

**Theorem (parallel connection).** Let heat pass between the same two temperatures along several parallel paths (a wall and a window) with negligible exchange between them. Then the heat flows add up, so $1/R_\mathrm{tot} = \sum 1/R_i$. The proof is the same as for electrical resistances: $\Phi = \sum\Phi_i = \Delta T\sum 1/R_i$.

The condition of close contact is not self-evident: between rough surfaces air gaps remain, which add a **contact resistance**. For insulation we neglect it, but not when cooling electronics or in the heating plates of a freeze dryer (which is why thermally conductive pastes are used there).

### Cylindrical wall

Pipes, cable sheaths and reactor walls are cylindrical. Heat flows radially, and the area through which it passes increases with $r$.

**Derivation.** Take a cylindrical layer with inner radius $r_1$, outer radius $r_2$ and length $L$ made of a substance with constant $\lambda$; the state is steady, without sources, the surface temperatures are $T_1$ and $T_2$, and the flow is purely radial (we neglect the ends).

1. The same heat flow $\Phi$ passes through every cylindrical surface of radius $r$ ($r_1 \le r \le r_2$), and the area of this surface is $A(r) = 2\pi rL$. So the heat flux falls as $1/r$.
2. Fourier: $\Phi = -\lambda\,2\pi rL\,\dfrac{\mathrm{d}T}{\mathrm{d}r}$, hence $\mathrm{d}T = -\dfrac{\Phi}{2\pi\lambda L}\,\dfrac{\mathrm{d}r}{r}$.
3. Integration from $r_1$ to $r_2$: $T_2 - T_1 = -\dfrac{\Phi}{2\pi\lambda L}\ln\dfrac{r_2}{r_1}$, hence

$$\Phi = \frac{2\pi\lambda L\,(T_1 - T_2)}{\ln(r_2/r_1)}.$$

The thermal resistance of a cylindrical layer is therefore

$$R_c = \frac{\ln(r_2/r_1)}{2\pi\lambda L}.$$

The temperature in the wall falls logarithmically, not linearly: near the inner surface the profile is steep, and it becomes flatter and flatter outwards. For a thin wall ($r_2 - r_1 = \delta \ll r_1$) we have $\ln(r_2/r_1) \approx \delta/r_1$ and $R_c \approx \delta/(\lambda\,2\pi r_1L)$, which is the resistance of a plane wall with the area of the lateral surface. This is why we may treat a thin steel pipe as a flat plate, but not thick insulation.

:::premisli
We put two equally thick layers of insulation made of the same substance on a pipe. Are their thermal resistances equal? Which has the larger one?
---
They are not equal. The inner layer has the larger resistance, because for the same thickness the ratio $r_2/r_1$ is larger (smaller inner radius), and heat has to pass through a smaller area. Each further layer of insulation of the same thickness brings less.
:::

For a hollow sphere with radii $r_1$ and $r_2$ the same route (area $4\pi r^2$) gives $R_k = \dfrac{1/r_1 - 1/r_2}{4\pi\lambda}$; the derivation is a problem in the “For the exam” section.

### Procedure

(1) Sketch the wall, the layers and the known temperatures. (2) Check the conditions: steady state, flow in one direction, no sources, close contact. (3) For each layer calculate the resistance according to its geometry (plane or cylindrical). (4) Add the resistances of layers in series, combine parallel paths using reciprocals. (5) $\Phi = \Delta T/R_\mathrm{tot}$, then the intermediate temperatures from the drops $\Phi R_i$. (6) Check that the drops together give the total difference.

## Rešeni primeri

### Example 1 (easier)

The wall of a cool box for vaccines is made of expanded polystyrene with a thermal conductivity of $0.033\,\mathrm{W/(m\,K)}$ and a thickness of $3.0\,\mathrm{cm}$. The total area of the walls is $0.60\,\mathrm{m^2}$. The inner surface is at $5\,^\circ\mathrm{C}$, the outer surface at $30\,^\circ\mathrm{C}$. What is the heat flow into the box? How long would $1.0\,\mathrm{kg}$ of melting ice last at this heat flow (latent heat of fusion of ice $334\,\mathrm{kJ/kg}$)?

**Podatki:** $\lambda = 0.033\,\mathrm{W/(m\,K)}$, $d = 3.0\,\mathrm{cm} = 0.030\,\mathrm{m}$, $A = 0.60\,\mathrm{m^2}$, $T_1 = 30\,^\circ\mathrm{C}$, $T_2 = 5\,^\circ\mathrm{C}$, $m = 1.0\,\mathrm{kg}$, $q_t = 334\,\mathrm{kJ/kg}$
**Iščemo:** the heat flow $\Phi$ and the time $t$ in which the ice melts

:::formula
$\Phi = \dfrac{\lambda A\,(T_1 - T_2)}{d}$, $t = \dfrac{m\,q_t}{\Phi}$
:::

**Rešitev:**

1. The temperature difference is the same in $^\circ\mathrm{C}$ and in K: $T_1 - T_2 = 25\,\mathrm{K}$.
2. The wall is thin compared with the size of the box, so we treat it as plane: $\Phi = 0.033 \cdot 0.60 \cdot 25/0.030\,\mathrm{W} = 16.5\,\mathrm{W}$.
3. The ice uses all the heat it receives for melting: $m\,q_t = 1.0\,\mathrm{kg} \cdot 334\,000\,\mathrm{J/kg} = 334\,000\,\mathrm{J}$.
4. Time: $t = 334\,000\,\mathrm{J}/16.5\,\mathrm{W} \approx 20\,200\,\mathrm{s} \approx 5.6\,\mathrm{h}$.
5. Answer: approximately $16.5\,\mathrm{W}$ flows into the box, and a kilogram of ice melts in approximately $5.6$ hours. A wall twice as thick would double the time, which explains the figure on the box from the introduction.

### Example 2

The wall of a pharmaceutical freezer room for blood plasma is a panel made of two sheets of stainless steel $1.0\,\mathrm{mm}$ thick ($\lambda_j = 16\,\mathrm{W/(m\,K)}$) with polyurethane foam $100\,\mathrm{mm}$ thick ($\lambda_p = 0.025\,\mathrm{W/(m\,K)}$) between them. The inner surface is at $-20\,^\circ\mathrm{C}$, the outer at $25\,^\circ\mathrm{C}$, and the area of the walls is $60\,\mathrm{m^2}$. Calculate the heat flux, the total heat flow and the temperatures on both sides of the foam.

**Podatki:** $d_j = 1.0\,\mathrm{mm} = 0.0010\,\mathrm{m}$ (twice), $\lambda_j = 16\,\mathrm{W/(m\,K)}$, $d_p = 0.100\,\mathrm{m}$, $\lambda_p = 0.025\,\mathrm{W/(m\,K)}$, $T_\mathrm{z} = 25\,^\circ\mathrm{C}$, $T_\mathrm{n} = -20\,^\circ\mathrm{C}$, $A = 60\,\mathrm{m^2}$
**Iščemo:** $q$, $\Phi$, the temperatures at the interfaces between steel and foam

:::formula
$R_A = \dfrac{d_j}{\lambda_j} + \dfrac{d_p}{\lambda_p} + \dfrac{d_j}{\lambda_j}$, $q = \dfrac{T_\mathrm{z} - T_\mathrm{n}}{R_A}$, $\Delta T_i = q\,\dfrac{d_i}{\lambda_i}$
:::

**Rešitev:**

1. The layers are in series, so we add the area-specific resistances. Each steel sheet: $0.0010/16\,\mathrm{m^2\,K/W} = 6.25 \cdot 10^{-5}\,\mathrm{m^2\,K/W}$.
2. Foam: $0.100/0.025\,\mathrm{m^2\,K/W} = 4.0\,\mathrm{m^2\,K/W}$.
3. Together $R_A \approx 4.000\,\mathrm{m^2\,K/W}$; the steel contributes only $0.003\,\%$.
4. Heat flux: $q = 45\,\mathrm{K}/4.000\,\mathrm{m^2\,K/W} \approx 11.25\,\mathrm{W/m^2}$.
5. Total heat flow: $\Phi = qA = 11.25 \cdot 60\,\mathrm{W} = 675\,\mathrm{W}$. This is how much heat the refrigeration unit has to remove continuously because of the walls alone.
6. Drop across a steel sheet: $\Delta T_j = 11.25 \cdot 6.25 \cdot 10^{-5}\,\mathrm{K} \approx 7 \cdot 10^{-4}\,\mathrm{K}$. The interfaces are therefore practically at $25\,^\circ\mathrm{C}$ and $-20\,^\circ\mathrm{C}$.
7. Answer: $q \approx 11.3\,\mathrm{W/m^2}$, $\Phi \approx 675\,\mathrm{W}$; the whole temperature difference drops across the foam, and the steel sheets are almost isothermal. The steel gives the wall strength, not insulation.

### Example 3 (harder)

Steam for an autoclave flows through a steel pipe with an inner radius of $2.5\,\mathrm{cm}$ and an outer radius of $3.0\,\mathrm{cm}$ ($\lambda_j = 45\,\mathrm{W/(m\,K)}$). The pipe is surrounded by $4.0\,\mathrm{cm}$ of mineral wool ($\lambda_v = 0.040\,\mathrm{W/(m\,K)}$). The inner surface of the pipe is at $134\,^\circ\mathrm{C}$, the outer surface of the insulation at $35\,^\circ\mathrm{C}$.
a) Calculate the heat flow per metre of pipe and the temperature at the interface between the steel and the wool.
b) What heat flow would you get if you wrongly treated the wool as a plane wall with the area of the inner surface of the wool?
c) How much energy does a pipeline $25\,\mathrm{m}$ long lose in $8$ hours of operation?
d) How thick would the wool have to be for the heat flow to be at most $20\,\mathrm{W}$ per metre (the surface temperatures stay the same)?

**Podatki:** $r_1 = 0.025\,\mathrm{m}$, $r_2 = 0.030\,\mathrm{m}$, $r_3 = r_2 + 0.040\,\mathrm{m} = 0.070\,\mathrm{m}$, $\lambda_j = 45\,\mathrm{W/(m\,K)}$, $\lambda_v = 0.040\,\mathrm{W/(m\,K)}$, $T_1 = 134\,^\circ\mathrm{C}$, $T_3 = 35\,^\circ\mathrm{C}$, $L = 1\,\mathrm{m}$ (per metre), length of the pipeline $25\,\mathrm{m}$, $t = 8\,\mathrm{h}$, limit $20\,\mathrm{W}$ per metre
**Iščemo:** $\Phi$ per metre, $T_2$, the heat flow by the wrong model, the energy $E$, the required radius $r_3$

:::formula
$R_c = \dfrac{\ln(r_\mathrm{ext}/r_\mathrm{int})}{2\pi\lambda L}$, $\Phi = \dfrac{T_1 - T_3}{R_j + R_v}$, $T_2 = T_1 - \Phi R_j$, $E = \Phi t$
:::

**Rešitev:**

1. Resistance of the steel per metre: $R_j = \ln(1.2)/(2\pi \cdot 45)\,\mathrm{K/W} \approx 6.45 \cdot 10^{-4}\,\mathrm{K/W}$.
2. Resistance of the wool: $R_v = \ln(0.070/0.030)/(2\pi \cdot 0.040)\,\mathrm{K/W} = 0.8473/0.2513\,\mathrm{K/W} \approx 3.371\,\mathrm{K/W}$.
3. The resistances are in series, together $3.372\,\mathrm{K/W}$. Heat flow: $\Phi = 99\,\mathrm{K}/3.372\,\mathrm{K/W} \approx 29.4\,\mathrm{W}$ per metre.
4. Interface: $T_2 = 134\,^\circ\mathrm{C} - 29.4 \cdot 6.45 \cdot 10^{-4}\,\mathrm{K} \approx 133.98\,^\circ\mathrm{C}$; the steel is almost isothermal.
5. b) Plane wall with area $2\pi r_2 L = 0.1885\,\mathrm{m^2}$: $R = 0.040/(0.040 \cdot 0.1885)\,\mathrm{K/W} \approx 5.31\,\mathrm{K/W}$ and $\Phi \approx 99/5.31\,\mathrm{W} \approx 18.7\,\mathrm{W}$. The error is more than a third, because the area more than doubles from the inner to the outer edge of the wool.
6. c) For the whole pipeline: $E = 29.36\,\mathrm{W/m} \cdot 25\,\mathrm{m} \cdot 28\,800\,\mathrm{s} \approx 2.11 \cdot 10^7\,\mathrm{J} = 21\,\mathrm{MJ}$.
7. d) Required total resistance: $99/20\,\mathrm{K/W} = 4.95\,\mathrm{K/W}$; the wool must provide $4.95 - 0.000645 \approx 4.949\,\mathrm{K/W}$.
8. From $\ln(r_3/r_2) = 2\pi\lambda_v R_v = 0.2513 \cdot 4.949 \approx 1.244$ it follows that $r_3 = 0.030\,\mathrm{m} \cdot \mathrm{e}^{1.244} \approx 0.104\,\mathrm{m}$.
9. Answer: a) approximately $29.4\,\mathrm{W}$ per metre, the interface is at $134\,^\circ\mathrm{C}$; b) the plane model gives an incorrect $18.7\,\mathrm{W}$; c) in one shift the pipeline loses about $21\,\mathrm{MJ}$; d) the wool would have to be about $7.4\,\mathrm{cm}$ thick instead of $4.0\,\mathrm{cm}$. Because the resistance grows only logarithmically, insulation almost twice as thick reduces the heat flow by only a third.

### Example 4: your turn

A physiotherapist puts a cold pack at a temperature of $0\,^\circ\mathrm{C}$ on a knee, with a towel $3.0\,\mathrm{mm}$ thick ($\lambda_b = 0.060\,\mathrm{W/(m\,K)}$) between the pack and the skin. Under the towel there is a $10\,\mathrm{mm}$ thick layer of skin and subcutaneous tissue with an average $\lambda_k = 0.30\,\mathrm{W/(m\,K)}$, and under that tissue at $34\,^\circ\mathrm{C}$. Assume a steady state and a plane layer. What is the temperature of the skin under the towel?

**Podatki:** $T_o = 0\,^\circ\mathrm{C}$, $d_b = 0.0030\,\mathrm{m}$, $\lambda_b = 0.060\,\mathrm{W/(m\,K)}$, $d_k = 0.010\,\mathrm{m}$, $\lambda_k = 0.30\,\mathrm{W/(m\,K)}$, $T_t = 34\,^\circ\mathrm{C}$
**Iščemo:** the skin temperature $T_s$ at the interface with the towel

:::formula
$R_A = \dfrac{d_b}{\lambda_b} + \dfrac{d_k}{\lambda_k}$, $q = \dfrac{T_t - T_o}{R_A}$, $T_s = T_o + q\,\dfrac{d_b}{\lambda_b}$
:::

**Rešitev:**

1. Towel: $0.0030/0.060\,\mathrm{m^2\,K/W} = 0.050\,\mathrm{m^2\,K/W}$.
2. Skin and subcutaneous tissue: $0.010/0.30\,\mathrm{m^2\,K/W} \approx 0.0333\,\mathrm{m^2\,K/W}$; together $R_A \approx 0.0833\,\mathrm{m^2\,K/W}$.
3. Your turn: calculate the heat flux and the skin temperature.

:::premisli
What are $q$ and $T_s$? What would happen without the towel?
---
$q = 34\,\mathrm{K}/0.0833\,\mathrm{m^2\,K/W} \approx 408\,\mathrm{W/m^2}$, $T_s = 0\,^\circ\mathrm{C} + 408 \cdot 0.050\,\mathrm{K} \approx 20.4\,^\circ\mathrm{C}$. The towel has a larger resistance than the skin, so more than half the difference drops across it. Without it the skin would be at almost $0\,^\circ\mathrm{C}$, which can cause frostbite; this is why a cold pack is never placed directly on the skin.
:::

## Pogoste napake

- **Heat flow proportional to thickness.** Anyone who swaps the roles writes $\Phi = \lambda A\Delta T\,d$. A check of the dimensions reveals this: $\mathrm{W/(m\,K)} \cdot \mathrm{m^2} \cdot \mathrm{K} \cdot \mathrm{m}$ is not W. The thickness is in the denominator; a thicker wall lets less through.
- **The same temperature drop across every layer.** For layers in series the *heat flow* is the same, not the drop. The drop is proportional to the resistance of the layer, so for metal and insulation almost all of it is across the insulation.
- **Adding conductivities instead of resistances.** Layers in series have a total resistance $\sum d_i/\lambda_i$, not a total conductivity $\sum\lambda_i$ or an average $\lambda$ divided by the total thickness. The average conductivity gives a wrong heat flow, almost always too large.
- **Cylindrical insulation as a plane wall.** With thick pipe insulation the area changes a lot from the inner to the outer edge. Use $R_c = \ln(r_2/r_1)/(2\pi\lambda L)$; the plane model with the inner area underestimates the heat flow, with the outer area it overestimates it.
- **The plane-wall formula in an unsteady state.** Fourier's law $q_x = -\lambda\,\mathrm{d}T/\mathrm{d}x$ also holds during heating, but the formula $\Phi = \lambda A\Delta T/d$ holds only when the temperature no longer changes with time. Just after a heater is switched on, heat warms up the wall and the heat flow is not the same on both sides.

## Povzetek

- Fourier's law: $\vec{q} = -\lambda\nabla T$; heat flows towards the lower temperature, $\lambda$ in $\mathrm{W/(m\,K)}$.
- Plane wall (steady state, no sources, constant $\lambda$): linear profile, $\Phi = \lambda A\Delta T/d$.
- Thermal resistance $R_t = \Delta T/\Phi$: plane wall $d/(\lambda A)$, cylindrical $\ln(r_2/r_1)/(2\pi\lambda L)$, spherical $(1/r_1 - 1/r_2)/(4\pi\lambda)$.
- Layers in series: resistances add up, temperature drops are proportional to the resistances. Parallel paths: heat flows add up.
- In a cylindrical wall the profile is logarithmic; a thin wall may be treated as plane.
- What insulates is trapped still gas; metal layers are almost isothermal.

## Za izpit

You must be able to state:

- the definitions of heat flow, heat flux, thermal conductivity and thermal resistance, with units;
- Fourier's law in vector and one-dimensional form and the meaning of the sign;
- the derivation of the linear profile and of $\Phi = \lambda A\Delta T/d$ for a plane wall with all the conditions;
- the theorem on series and parallel connection of thermal resistances with its proof;
- the derivation of the thermal resistance of a cylindrical and a spherical layer, and why the profile in a cylindrical wall is logarithmic.

### Problem 1

An incubator for cell cultures has the inner surface of its walls at $37\,^\circ\mathrm{C}$ and the outer surface at $22\,^\circ\mathrm{C}$. The walls, with an area of $1.30\,\mathrm{m^2}$, are made of two steel sheets of $1.0\,\mathrm{mm}$ each ($\lambda = 16\,\mathrm{W/(m\,K)}$) and foam $40\,\mathrm{mm}$ thick ($\lambda = 0.030\,\mathrm{W/(m\,K)}$). The door, with an area of $0.20\,\mathrm{m^2}$, is double glazing: two panes of $4.0\,\mathrm{mm}$ each ($\lambda = 1.0\,\mathrm{W/(m\,K)}$) and $10\,\mathrm{mm}$ of still air ($\lambda = 0.026\,\mathrm{W/(m\,K)}$). Calculate the power of the heater that covers the losses, the equivalent thermal resistance and the share of the losses through the door. How thick would the foam have to be for the total losses to be $18\,\mathrm{W}$? Neglect edges and thermal bridges.

**Rešitev:**

1. Wall (layers in series), first the area-specific resistance: $R_A = 2 \cdot 0.0010/16 + 0.040/0.030 \approx 1.3335\,\mathrm{m^2\,K/W}$, then $R_s = 1.3335/1.30\,\mathrm{K/W} \approx 1.026\,\mathrm{K/W}$.
2. Door: $R_A = 2 \cdot 0.0040/1.0 + 0.010/0.026 \approx 0.3926\,\mathrm{m^2\,K/W}$, then $R_v = 0.3926/0.20\,\mathrm{K/W} \approx 1.963\,\mathrm{K/W}$.
3. The walls and the door are parallel paths between the same two temperatures: $\Phi_s = 15/1.026\,\mathrm{W} \approx 14.62\,\mathrm{W}$, $\Phi_v = 15/1.963\,\mathrm{W} \approx 7.64\,\mathrm{W}$.
4. Heater power: $\Phi = 14.62\,\mathrm{W} + 7.64\,\mathrm{W} \approx 22.3\,\mathrm{W}$.
5. Equivalent resistance: $R = 15/22.26\,\mathrm{K/W} \approx 0.674\,\mathrm{K/W}$ (smaller than either of the two, as with electrical resistances in parallel).
6. Share of the door: $7.64/22.26 \approx 0.34$. The door is $13\,\%$ of the area but accounts for $34\,\%$ of the losses.
7. For $18\,\mathrm{W}$ the walls must let through $18 - 7.64 = 10.36\,\mathrm{W}$, so $R_s = 15/10.36\,\mathrm{K/W} \approx 1.448\,\mathrm{K/W}$ and $R_A = 1.448 \cdot 1.30\,\mathrm{m^2\,K/W} \approx 1.882\,\mathrm{m^2\,K/W}$.
8. Foam: $d = (1.882 - 0.000125) \cdot 0.030\,\mathrm{m} \approx 0.0565\,\mathrm{m}$.
9. Answer: the heater must supply about $22\,\mathrm{W}$, the equivalent resistance is $0.67\,\mathrm{K/W}$, and the door carries a third of the losses; for $18\,\mathrm{W}$ about $56\,\mathrm{mm}$ of foam would be needed. It would be more effective to improve the door, which is the weakest path.

### Problem 2

State precisely Fourier's law and the conditions under which the temperature profile in a plane wall is linear. Prove that for layers in series the total thermal resistance is the sum of the resistances, and justify whether this statement is true: “In a two-layer wall the temperature gradient is larger in the layer with the smaller thermal conductivity.”

**Rešitev:**

1. The law: $\vec{q} = -\lambda\nabla T$, in one dimension $q_x = -\lambda\,\mathrm{d}T/\mathrm{d}x$; $\lambda > 0$ is the thermal conductivity, and the minus means flow towards the lower temperature.
2. Conditions for a linear profile: steady state, flow only in the $x$ direction, no heat sources in the wall, $\lambda$ constant. Then the balance gives $\mathrm{d}q/\mathrm{d}x = 0$, and the law gives $\mathrm{d}T/\mathrm{d}x = -q/\lambda = $ const.
3. Layers in series: in the steady state without sources the same $\Phi$ passes through every layer, otherwise heat would accumulate at an interface and the temperature would change. The drop across layer $i$ is $\Delta T_i = \Phi R_i$, and the sum of the drops is the total difference, so $R_\mathrm{tot} = \Delta T/\Phi = \sum R_i$.
4. The statement is true: the heat flux $q$ is the same in both layers (same area, same heat flow), so $|\mathrm{d}T/\mathrm{d}x| = q/\lambda$ is inversely proportional to $\lambda$. The layer with the smaller $\lambda$ has the steeper profile.
5. Be careful: this is about the gradient, not the drop. The drop $q\,d_i/\lambda_i$ also depends on the thickness; a thin, poorly conducting layer can have a smaller drop than a thick, well-conducting one.

### Problem 3

Derive the thermal resistance of a spherical layer with radii $r_1 < r_2$ and constant $\lambda$. Show that it is equal to the resistance of a plane wall of thickness $r_2 - r_1$ with area $4\pi r_1r_2$. Calculate the heat flow into a spherical vessel with a frozen preparation ($r_1 = 0.20\,\mathrm{m}$, $r_2 = 0.30\,\mathrm{m}$, polyurethane $\lambda = 0.025\,\mathrm{W/(m\,K)}$, surfaces at $-20\,^\circ\mathrm{C}$ and $25\,^\circ\mathrm{C}$) and compare it with the plane approximation using the areas of the inner and the outer surface.

**Rešitev:**

1. In the steady state without sources the same $\Phi$ passes through every spherical surface of radius $r$; the area is $4\pi r^2$.
2. Fourier: $\Phi = -\lambda\,4\pi r^2\,\mathrm{d}T/\mathrm{d}r$, hence $\mathrm{d}T = -\dfrac{\Phi}{4\pi\lambda}\dfrac{\mathrm{d}r}{r^2}$.
3. Integration: $T_1 - T_2 = \dfrac{\Phi}{4\pi\lambda}\left(\dfrac{1}{r_1} - \dfrac{1}{r_2}\right)$, hence $R_k = \dfrac{1/r_1 - 1/r_2}{4\pi\lambda}$.
4. Since $\dfrac{1}{r_1} - \dfrac{1}{r_2} = \dfrac{r_2 - r_1}{r_1r_2}$, $R_k = \dfrac{r_2 - r_1}{\lambda\,4\pi r_1r_2}$: a plane wall of thickness $r_2 - r_1$ with area $4\pi r_1r_2$ (the geometric mean of the inner and outer areas).
5. Numbers: $4\pi r_1r_2 = 4\pi \cdot 0.20 \cdot 0.30\,\mathrm{m^2} \approx 0.754\,\mathrm{m^2}$, $R_k = 0.10/(0.025 \cdot 0.754)\,\mathrm{K/W} \approx 5.31\,\mathrm{K/W}$, $\Phi = 45/5.31\,\mathrm{W} \approx 8.48\,\mathrm{W}$.
6. Plane approximation with the inner area $4\pi r_1^2 \approx 0.503\,\mathrm{m^2}$: $\Phi \approx 5.65\,\mathrm{W}$; with the outer area $4\pi r_2^2 \approx 1.131\,\mathrm{m^2}$: $\Phi \approx 12.7\,\mathrm{W}$.
7. Answer: the exact heat flow is $8.5\,\mathrm{W}$; the approximation with the inner area underestimates it by a third, with the outer area it overestimates it by a half. For thick layers the geometry is essential.

## Drugače: Na sliki

Temperature profile in the panel of the freezer room (steel – foam – steel), warm outside on the left:

:::risba graf
opis: Temperature in the panel against depth x in millimetres, warm outside on the left. In the outer steel sheet from 0 to 1 mm the line is horizontal at 25 °C. In the foam from 1 to 101 mm the temperature falls in a straight line from 25 °C to −20 °C. In the inner sheet from 101 to 102 mm the line is horizontal again at −20 °C.
x: -10 .. 122 | 20 | x [mm]
y: -30 .. 35 | 10 | T [°C]
pravokotnik: 0; -30 .. 1; 35 | siva
pravokotnik: 101; -30 .. 102; 35 | siva
črta: 0; 25 -> 1; 25 -> 101; -20 -> 102; -20 | modra debelo
točka: 1; 25 | 25 °C | nad desno
točka: 101; -20 | −20 °C | pod levo
napis: 10; -10 | foam, 100 mm | desno
napis: 1; -25 | steel, 1 mm | desno
napis: 101; 30 | steel, 1 mm | levo
podnapis: Temperature profile in the steel – foam – steel panel (Example 2)
:::

In the thin steel layers the line is horizontal, because their resistance is negligible. In the foam it is a straight line, because $\lambda$ is constant and the heat flow is the same everywhere. In cylindrical insulation the same line would be curved: steep at the pipe and flatter outwards, because the area increases with $r$.

Electrical analogy for Example 2:

:::risba skica
opis: Three resistances in series between the outer surface at 25 °C at the top and the inner surface at −20 °C at the bottom. The steel has an area-specific resistance of 0.0000625 m² K/W, the foam 4.0 m² K/W, the second steel sheet 0.0000625 m² K/W. The same heat flux q = 11.25 W/m² passes through all three, downwards.
območje: 0; 0 .. 16; 11
napis: 4; 10,3 | 25 °C (outside)
črta: 4; 9,7 -> 4; 8,5
pravokotnik: 2,5; 7 .. 5,5; 8,5 | siva
napis: 4; 7,75 | steel
napis: 6; 7,75 | R_A = 0,0000625 m² K/W | desno
črta: 4; 7 -> 4; 6,25
pravokotnik: 2,5; 4,75 .. 5,5; 6,25 | oranžna
napis: 4; 5,5 | foam
napis: 6; 5,5 | R_A = 4,0 m² K/W | desno
črta: 4; 4,75 -> 4; 4
pravokotnik: 2,5; 2,5 .. 5,5; 4 | siva
napis: 4; 3,25 | steel
napis: 6; 3,25 | R_A = 0,0000625 m² K/W | desno
črta: 4; 2,5 -> 4; 1,3
napis: 4; 0,7 | −20 °C (inside)
puščica: 1,2; 8,5 -> 1,2; 2,5 | q | levo | modra
:::

The resistances are in series, the same “current” $q$ flows through all three, and the “voltage” (temperature drop) is divided in the ratio of the resistances.

## Drugače: Uporaba v stroki

**The cold chain for medicines.** Vaccines, insulin and biological medicines must stay between $2\,^\circ\mathrm{C}$ and $8\,^\circ\mathrm{C}$. Manufacturers of transport boxes calculate the holding time from $\Phi = \Delta T/R_\mathrm{tot}$ and the latent heat of fusion of the ice packs, then verify it in a chamber with a prescribed profile of outside temperature. Vacuum insulation panels have a $\lambda$ of about $0.004\,\mathrm{W/(m\,K)}$, which for the same thickness makes the holding time almost nine times longer than with polystyrene.

**Freeze-drying.** During freeze-drying the vials stand on heated shelves. Heat has to pass through the bottom of the vial, the thin layer of air beneath it and the frozen product to the sublimation front. The contact resistance between the shelf and the curved bottom of the vial is often the largest term in the chain of resistances; equipment manufacturers therefore determine the heat transfer coefficient for each type of vial separately.

**Thermal insulation of the body.** Subcutaneous fat has a $\lambda$ of about $0.2\,\mathrm{W/(m\,K)}$, muscle about $0.5\,\mathrm{W/(m\,K)}$. In the cold the body narrows the blood vessels in the skin, which reduces the transfer by blood, and the layer of skin acts as a pure conductor with a larger resistance. In therapeutic hypothermia after cardiac arrest, pads with chilled water remove heat through the skin; the rate of cooling is limited precisely by the resistance of the skin and fat.

## Drugače: Korak za korakom s številkami

How much heat per hour is lost by the glass of a laboratory window with an area of $1.5\,\mathrm{m^2}$ and a thickness of $4.0\,\mathrm{mm}$ if the difference between the surfaces of the glass is $2.0\,\mathrm{K}$?

1. **Resistance:** $R_t = d/(\lambda A) = 0.0040/(1.0 \cdot 1.5)\,\mathrm{K/W} \approx 0.00267\,\mathrm{K/W}$.
2. **Heat flow:** $\Phi = \Delta T/R_t = 2.0/0.00267\,\mathrm{W} = 750\,\mathrm{W}$.
3. **Per hour:** $Q = 750\,\mathrm{W} \cdot 3600\,\mathrm{s} = 2.7 \cdot 10^6\,\mathrm{J} = 2.7\,\mathrm{MJ}$.
4. **Meaning:** glass on its own hardly insulates at all; the difference between the surfaces of the glass is therefore small in reality, and most of the resistance of a window is in the layers of air next to the glass and between the panes. This is the subject of the next lesson, on convective heat transfer.

## Drugače: Bolj natančno

**The heat equation.** If the state is not steady, the balance for a small volume gives $\rho c_p\,\partial T/\partial t = -\nabla\cdot\vec{q} + \dot{q}_V$, where $\dot{q}_V$ is the power of the sources per unit volume. With Fourier's law and constant $\lambda$ we get $\partial T/\partial t = a\nabla^2T + \dot{q}_V/(\rho c_p)$, where $a = \lambda/(\rho c_p)$ is the **thermal diffusivity** in $\mathrm{m^2/s}$. The time in which heat penetrates to a depth $d$ is of the order of $d^2/a$: for $1\,\mathrm{cm}$ of meat ($a \approx 1.4 \cdot 10^{-7}\,\mathrm{m^2/s}$) this is about $12$ minutes, for $2\,\mathrm{cm}$ four times as much. This is why a thicker piece takes so much longer to heat up.

**Sources in the wall.** With uniform sources (Joule heating in a conductor, metabolism in tissue), $\lambda\,\mathrm{d}^2T/\mathrm{d}x^2 = -\dot{q}_V$ gives a parabolic profile; if the two surfaces are about equally warm, the highest temperature is in the interior. Bioengineers model tissue temperature in this way with the Pennes equation, which adds the transfer by blood.

**Analogy with diffusion.** Fick's law $J = -D\,\mathrm{d}c/\mathrm{d}x$ has the same form as Fourier's. The resistances to the passage of a substance through membranes, skin or the layers of a tablet add up just like thermal ones; transdermal patches are designed with such a model.

## Preveri se

? A panel made of a steel sheet ($1\,\mathrm{mm}$) and polyurethane foam ($100\,\mathrm{mm}$) is at $25\,^\circ\mathrm{C}$ on the outer side of the steel and at $-20\,^\circ\mathrm{C}$ on the inner side of the foam. Which description of the temperature profile fits the steady state?
- In both layers the temperature falls by half the difference, by $22.5\,\mathrm{K}$.
~ What is the same is the heat flow through the layers, not the temperature drop. The drop is proportional to the resistance of the layer, which is negligible for steel.
- The larger part of the difference drops in the steel, because steel conducts heat better.
~ A layer that conducts well has a small resistance, so the drop across it is small. Steel conducts well and therefore stays almost isothermal.
+ In the steel the profile is almost horizontal, in the foam it is a straight line that falls by almost the whole $45\,\mathrm{K}$.
> The same $q$ passes through both layers, and the drop across a layer is $q\,d/\lambda$. The resistance of the steel is about $6 \cdot 10^{-5}\,\mathrm{m^2\,K/W}$, that of the foam $4\,\mathrm{m^2\,K/W}$, so almost the entire difference drops in the foam, where the profile is linear.

? Approximately what heat flow passes through $1\,\mathrm{m^2}$ of glass $4\,\mathrm{mm}$ thick ($\lambda \approx 1\,\mathrm{W/(m\,K)}$) if the temperatures of its surfaces differ by $1\,\mathrm{K}$?
- about $0.25\,\mathrm{W}$
~ You put in the thickness in millimetres ($1/4$), not in metres. In Fourier's law all lengths must be in metres.
- about $4\,\mathrm{W}$
~ You multiplied by the thickness instead of dividing (and put it in in millimetres). A thicker wall lets less through, so the thickness is in the denominator.
+ about $250\,\mathrm{W}$
> $\Phi = \lambda A\Delta T/d = 1 \cdot 1 \cdot 1/0.004\,\mathrm{W} = 250\,\mathrm{W}$. Even a difference of one kelvin drives a large heat flow through thin glass, so glass on its own does not insulate.

? Why does the temperature in thick insulation around a pipe not fall linearly with the radius?
- Because the thermal conductivity of the insulation increases with the radius.
~ The profile is logarithmic even with a completely constant $\lambda$; the cause is the geometry, not the material.
+ Because the same heat flow passes through larger and larger areas, so the heat flux and the temperature gradient fall as $1/r$.
- Because the state in the pipe is not steady.
~ The logarithmic profile is precisely the steady-state solution. An unsteady state would change the profile with time, not produce a logarithm.
> In the steady state $\Phi$ is the same through every cylindrical surface, while the area $2\pi rL$ grows with $r$. So $|\mathrm{d}T/\mathrm{d}r| = \Phi/(2\pi\lambda rL)$ is proportional to $1/r$, and the integral gives $\ln r$.

? At a temperature difference of $30\,\mathrm{K}$ the polystyrene wall of a cool box ($\lambda = 0.035\,\mathrm{W/(m\,K)}$) should let through at most $10\,\mathrm{W/m^2}$. What is the minimum thickness?
- $1.2\,\mathrm{cm}$
~ You calculated $\lambda q/\Delta T$ or a similar wrong combination. From $q = \lambda\Delta T/d$ it follows that $d = \lambda\Delta T/q$.
+ $10.5\,\mathrm{cm}$
- $9.5\,\mathrm{m}$
~ You divided the wrong way round: $q/(\lambda\Delta T)$ has the unit $1/\mathrm{m}$, not m. Check the units.
> $d = \lambda\Delta T/q = 0.035 \cdot 30/10\,\mathrm{m} = 0.105\,\mathrm{m} = 10.5\,\mathrm{cm}$.

? A transdermal patch releases an active substance that diffuses through a layer of skin according to Fick's law $J = -D\,\mathrm{d}c/\mathrm{d}x$ (the same form as Fourier's law). How does the flux of the active substance change in the steady state if the protective membrane of the patch is twice as thick and the skin has negligible resistance?
- It stays the same, because the concentration in the patch does not change.
~ For the same difference in concentration the flux is inversely proportional to the thickness of the layer, just as the heat flow is inversely proportional to the thickness of a wall.
- It doubles, because there is more of the substance in a thicker membrane.
~ The amount of substance in the membrane does not determine the flux. The flux is determined by the concentration gradient, which decreases with a thicker layer.
+ It halves, because the concentration gradient halves for the same difference.
> By analogy with $q = \lambda\Delta T/d$ we have $J = D\Delta c/d$. Twice the thickness means twice the “resistance” $d/D$ and half the flux.

:::simboli
\Phi | heat flow | \Phi = \frac{\mathrm{d}Q}{\mathrm{d}t} | W
q | heat flux | q = \frac{\Phi}{A} | W/m^2
q_x | component of the heat flux in the $x$ direction | q_x = -\lambda\frac{\mathrm{d}T}{\mathrm{d}x} | W/m^2
\vec{q} | heat flux vector | \vec{q} = -\lambda\nabla T | W/m^2
\lambda | thermal conductivity | | W/(m\,K) | material property
\lambda_j | thermal conductivity of steel | | W/(m\,K)
\lambda_p | thermal conductivity of polyurethane foam | | W/(m\,K)
\lambda_v | thermal conductivity of mineral wool | | W/(m\,K)
\lambda_b | thermal conductivity of the towel | | W/(m\,K)
\lambda_k | thermal conductivity of skin and subcutaneous tissue | | W/(m\,K)
T | temperature | | K
T_1, T_2, T_3 | temperatures at the surfaces of the layers | | K | also in °C
T_\mathrm{z}, T_\mathrm{n} | temperature of the outer and the inner surface | | K
T_o | temperature of the cold pack | | K
T_t | temperature of the tissue under the skin | | K
T_s | temperature of the skin under the towel | | K
\Delta T | temperature difference | | K
\Delta T_i | temperature drop across layer $i$ | \Delta T_i = \Phi R_i | K
x | position in the direction of flow | | m
d | thickness of a layer | | m
d_j, d_p, d_b, d_k | thicknesses of the layers | | m
d_i | thickness of layer $i$ | | m
\lambda_i | thermal conductivity of layer $i$ | | W/(m\,K)
A | area | | m^2 | perpendicular to the direction of flow
R_t | thermal resistance | R_t = \frac{\Delta T}{\Phi} | K/W | plane wall: d/(λA)
R_A | area-specific thermal resistance | R_A = \frac{d}{\lambda} | m^2\,K/W
R_i, R_1, R_2, R_n | thermal resistances of the individual layers | | K/W
R_\mathrm{tot} | total thermal resistance | R_\mathrm{tot} = \sum R_i | K/W | layers in series
R_c | thermal resistance of a cylindrical layer | R_c = \frac{\ln(r_2/r_1)}{2\pi\lambda L} | K/W
R_k | thermal resistance of a spherical layer | R_k = \frac{1/r_1 - 1/r_2}{4\pi\lambda} | K/W
R_j, R_v | thermal resistances of the steel and the wool | | K/W
r | radius | | m
r_1, r_2, r_3 | radii of the layer boundaries | | m
r_\mathrm{int}, r_\mathrm{ext} | inner and outer radius of a layer | | m
L | length of the pipe | | m
n | number of layers | | –
i | index of a layer | | –
t | time | | s
m | mass of the ice | | kg
q_t | specific latent heat of fusion | | J/kg | ice: 334 kJ/kg
Q | heat | | J
E | energy lost | E = \Phi t | J
:::
