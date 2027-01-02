---
izvirnik: f74b5b44dd6a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a pilot plant a steel reactor is being cooled. The mixture in it is at $80\,^\circ\mathrm{C}$, the water in the cooling jacket at $20\,^\circ\mathrm{C}$ on average. The wall is made of stainless steel, $5.0\,\mathrm{mm}$ thick, and its area is $1.2\,\mathrm{m^2}$. A process engineer uses the equation for a plane wall and predicts a cooling power of $\Phi = 16 \cdot 1.2 \cdot 60/0.0050\,\mathrm{W} = 230\,400\,\mathrm{W}$, that is $230\,\mathrm{kW}$.

A measurement says something else. The flow of water through the jacket is $0.30\,\mathrm{kg/s}$, and it warms up by $15.0\,\mathrm{K}$. So the water carries away only $0.30 \cdot 4180 \cdot 15.0\,\mathrm{W} = 18\,810\,\mathrm{W}$. The prediction was twelve times too large. If the cooling of a vigorous reaction were designed on that basis, the mixture would run out of control.

There is nothing wrong with the steel, nor with the arithmetic. What is wrong is one single tacit assumption. Anyone who can correct it can also estimate how fast wood dries, whether the sheet metal of a furnace will burn someone and why a fan saves electronics.

## Razlaga

### A tempting assumption and its correction

The engineer assumed that the surface of the wall has the same temperature as the fluid next to it. It sounds self-evident: after all, the fluid touches the wall. Let us check with thermocouples attached to both sides of the steel:

| Place | $T$ in $^\circ\mathrm{C}$ | Drop in K |
|---|---|---|
| mixture, far from the wall | $80.0$ | |
| inner surface | $53.9$ | $26.1$ |
| outer surface | $49.0$ | $4.9$ |
| water, far from the wall | $20.0$ | $29.0$ |

Less than $5\,\mathrm{K}$ of the $60\,\mathrm{K}$ drops across the steel. The remaining $55\,\mathrm{K}$ drops in the fluids, namely in thin layers right next to the wall.

Why exactly there? Right at the surface the fluid is at rest, because viscosity makes it stick to the wall. In this layer there is no mixing that would carry heat away, so heat passes through it by conduction. But fluids conduct poorly: water has $\lambda \approx 0.6\,\mathrm{W/(m\,K)}$, air as little as $0.026\,\mathrm{W/(m\,K)}$. A millimetre of water hinders heat as much as almost three centimetres of stainless steel.

:::risba graf
opis: Temperature against position x in millimetres. To the left of the wall is the mixture at 80 °C; in the last few millimetres before the wall the temperature slides down to 53.9 °C. In the steel between x = 0 and x = 5 mm it falls linearly to 49.0 °C. To the right of the wall it slides down within a few millimetres to 20 °C, the temperature of the water. The dashed tangents at the wall reach the temperature of the fluid approximately 1 mm from the surface.
x: -6 .. 12 | 2 | x [mm]
y: 0 .. 100 | 20 | T [°C]
pravokotnik: 0; 0 .. 5; 100 | siva
f: 80 - 26,1*exp(x) | oranžna debelo | -6 .. 0
črta: 0; 53,9 -> 5; 49 | modra debelo
f: 20 + 29*exp(-(x-5)/1,11) | modra debelo | 5 .. 12
črta: 0; 53,9 -> -1; 80 | siva črtkano
črta: 5; 49 -> 6,11; 20 | siva črtkano
točka: 0; 53,9 | 53,9 | levo
točka: 5; 49 | 49,0 | desno
napis: -3,7; 88 | mixture 80 °C
napis: 2,5; 88 | steel
napis: 9; 38 | water 20 °C
podnapis: Temperature from the mixture through the wall to the cooling water
:::

**Definition.** **Convection** is the transfer of heat in a liquid or gas in which conduction combines with the motion of the substance. In **forced** convection the flow is driven by a pump, a fan or the wind. In **natural** convection it is driven by upthrust, because the heated fluid is less dense.

**Definition.** The **thermal boundary layer** is the region next to a surface in which the temperature changes from the surface temperature $T_\mathrm{s}$ almost to the temperature $T_\infty$ far from it. The sign $\infty$ here means “outside the boundary layer”. In a pipe, where “far away” does not exist, we take the average temperature of the flow at the given cross-section instead of $T_\infty$.

### Heat transfer coefficient

The passage of heat between a surface and a fluid is called **convective heat transfer**. We describe it with an equation known as Newton's law of cooling:

$$\Phi = \alpha A\,(T_\mathrm{s} - T_\infty)$$

**Definition.** The **heat transfer coefficient** $\alpha$ is the ratio of the heat flux at the surface to the difference between the temperatures of the surface and the fluid, $\alpha = q/(T_\mathrm{s} - T_\infty)$. The unit is $\mathrm{W/(m^2\,K)}$. In English-language literature its symbol is $h$.

For the reactor $q = 18\,810/1.2\,\mathrm{W/m^2} = 15\,675\,\mathrm{W/m^2}$. On the mixture side $\alpha = 15\,675/26.1 \approx 601\,\mathrm{W/(m^2\,K)}$, on the water side $\alpha = 15\,675/29.0 \approx 541\,\mathrm{W/(m^2\,K)}$.

The equation looks like a law of nature, but it is really the definition of the quantity $\alpha$. All the physics of the flow is hidden in it. You look up the conductivity $\lambda$ in a table of substances, but not $\alpha$: it depends on the velocity, on the shape and size of the body and on the properties of the fluid.

**Deriving the link with the boundary layer.** Let $y$ be the distance from the wall.

1. At $y = 0$ the fluid is at rest, so the transfer there is pure conduction and Fourier's law holds: $q = -\lambda\,(\mathrm{d}T/\mathrm{d}y)_{y=0}$, where $\lambda$ is the conductivity of the **fluid**.
2. We write the same flux with the heat transfer coefficient: $q = \alpha(T_\mathrm{s} - T_\infty)$.
3. We equate the two and obtain

$$\alpha = \frac{-\lambda\,(\mathrm{d}T/\mathrm{d}y)_{y=0}}{T_\mathrm{s} - T_\infty}.$$

If we write the steepness at the wall as $(T_\mathrm{s} - T_\infty)/\delta$, it follows that $\alpha = \lambda/\delta$. The length $\delta$ is the thickness of the **equivalent film**: a layer at rest that would give the same resistance. In the drawing it is shown by the dashed tangents. For the water in the jacket $\delta = 0.60/541\,\mathrm{m} \approx 1.1\,\mathrm{mm}$. Anything that speeds up or mixes the flow makes the film thinner and increases $\alpha$.

Typical values of $\alpha$ in $\mathrm{W/(m^2\,K)}$:

| Case | $\alpha$ |
|---|---|
| air, natural convection | $2$ to $25$ |
| air, forced | $10$ to $250$ |
| water, forced | $500$ to $10\,000$ |
| boiling, condensation of steam | $2500$ to $100\,000$ |

:::premisli
You can stand ten minutes in a sauna at $90\,^\circ\mathrm{C}$, but in water at $90\,^\circ\mathrm{C}$ you are scalded in an instant. The temperature is the same. What is different, and why does it burn in the sauna if you blow on your own skin?
---
The heat transfer coefficient. Air has a small $\lambda$, so in natural convection $\alpha$ is only a few $\mathrm{W/(m^2\,K)}$; for water it is a hundred times larger, so the heat flux into the skin is larger too. By blowing you make the boundary layer of air thinner, $\alpha$ increases and the skin receives more heat, although the temperature of the air has not risen.
:::

### Convective resistance and the overall heat transfer coefficient

From $\Phi = \alpha A\Delta T$ the thermal resistance of convective heat transfer follows at once: $R_\alpha = 1/(\alpha A)$. Now we can correct the engineer's calculation: we add both convective resistances to the chain of resistances.

**Theorem (overall heat transfer coefficient).** In the steady state without sources, let heat pass from fluid 1 through a plane wall of thickness $d$ and conductivity $\lambda_\mathrm{s}$ into fluid 2. Then $\Phi = UA\,(T_{1} - T_{2})$, where the **overall heat transfer coefficient** $U$ satisfies

$$\frac{1}{U} = \frac{1}{\alpha_1} + \frac{d}{\lambda_\mathrm{s}} + \frac{1}{\alpha_2}.$$

**Proof.** The same $q$ flows through both films and the wall, otherwise heat would accumulate somewhere. The drops are $q/\alpha_1$, $qd/\lambda_\mathrm{s}$ and $q/\alpha_2$. Their sum is $T_1 - T_2 = q\,(1/\alpha_1 + d/\lambda_\mathrm{s} + 1/\alpha_2)$, and by definition $q = U(T_1 - T_2)$. ∎

For a pipe the inner and outer areas are different, so we add the actual resistances: $1/(\alpha_1A_1)$, the resistance of the cylindrical wall and $1/(\alpha_2A_2)$. We then always state the overall coefficient $U$ together with the area to which it refers.

The overall coefficient is smaller than the **smallest** heat transfer coefficient, because all the terms of the sum are positive. So the largest resistance determines the outcome. The graph below shows this for a thin metal wall whose resistance we neglect.

:::risba graf
opis: Overall coefficient U against the heat transfer coefficient α₁ when the other coefficient α₂ = {a} W/(m² K) is constant. The curve first rises steeply, then approaches the horizontal dashed line at U = α₂ and never reaches it. In the app α₂ is changed with a slider.
x: 0 .. 2000 | 500 | α_1
y: 0 .. 1000 | 200 | U
drsnik: a | 100 .. 900 | 100 | 400 | heat transfer coefficient α₂ in W/(m² K)
f: x*a/(x+a) | modra debelo
črta: 0; a -> 2000; a | siva črtkano
točka: a; a/2 | U = {a/2} | pod desno
podnapis: Overall coefficient U at α₂ = {a} W/(m² K); both axes are in W/(m² K)
:::

:::premisli
On one side of a thin wall steam condenses ($\alpha_1 = 10\,000$), on the other side air flows ($\alpha_2 = 40$, both in $\mathrm{W/(m^2\,K)}$). You have money for one measure: you double $\alpha_1$ or you double $\alpha_2$. Predict the effect of each.
---
At present $U \approx 39.8$. Doubling $\alpha_1$ gives $U \approx 39.9$, so almost nothing. Doubling $\alpha_2$ gives $U \approx 79.4$, almost twice as much. It pays to improve only the side with the larger resistance; this is why a car radiator has fins on the air side, not on the water side.
:::

Try the same on the reactor from the introduction. Let us assume that $\alpha$ is proportional to $v^{0.8}$, as in turbulent flow in a pipe (you will find out why under correlations). There the resistances of the two films are similar, so a stirrer four times faster raises $U$ from $261$ to $369\,\mathrm{W/(m^2\,K)}$, not to four times the value. Then replace the water in the jacket with air, taking its heat transfer coefficient to be $40\,\mathrm{W/(m^2\,K)}$: the same measure now changes $U$ only from $37.1$ to $38.7\,\mathrm{W/(m^2\,K)}$, while air flowing four times faster would on its own raise it to $97.8\,\mathrm{W/(m^2\,K)}$. Watch on which side most of the temperature drops.

:::skica prestop-toplote/hitrosti
opis: Interactive sketch. Temperature from the mixture at 80 °C through 5 mm of steel to the water at 20 °C; the surfaces of the wall are at 53.9 °C and 49.0 °C, the overall coefficient is 261 W/(m² K). The student changes the velocities of the mixture and the coolant and replaces the water with air. A faster flow makes its film thinner, but the overall coefficient increases noticeably only if the side with the large resistance is speeded up.
:::

### Why dimensionless numbers

The heat transfer coefficient for flow through a long smooth pipe depends on six quantities: velocity $v$, diameter $L$, density $\rho$, viscosity $\eta$ (the symbol $\mu$ is also common), conductivity $\lambda$ and specific heat capacity $c_p$. If we tested each at ten values, we would need a million measurements. Dimensional analysis offers a solution.

**Theorem (Buckingham Π theorem).** If a relation between $n$ quantities is independent of the choice of units and $k$ independent base dimensions appear in them, it can be written as a relation between $n - k$ independent dimensionless numbers.

**Application.** The number of quantities is $n = 7$ (the six listed and $\alpha$), the number of dimensions is $k = 4$: mass, length, time, temperature. Three numbers remain:

$$\mathrm{Nu} = \frac{\alpha L}{\lambda} \qquad \mathrm{Re} = \frac{\rho vL}{\eta} \qquad \mathrm{Pr} = \frac{\eta c_p}{\lambda}$$

They are independent, because $\alpha$ appears only in the first, $v$ only in the second and $c_p$ only in the third. Therefore $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$. With ten values of each number the million measurements shrink to a hundred, and the result holds for water, milk and air and for a pipe of any diameter.

| Number | What it compares |
|---|---|
| Nusselt $\mathrm{Nu}$ | the size of the body with the thickness of the film, $L/\delta$ |
| Reynolds $\mathrm{Re}$ | the inertia of the flow with viscosity |
| Prandtl $\mathrm{Pr}$ | the transfer of momentum with the transfer of heat |
| Grashof $\mathrm{Gr}$ | upthrust with viscosity |

$\mathrm{Pr}$ is a property of the substance: air has approximately $0.7$, water at room temperature about $7$, oils a hundred and more. In natural convection we do not know the velocity in advance, so $\mathrm{Re}$ is replaced by

$$\mathrm{Gr} = \frac{g\beta\,\Delta T\,L^3}{\nu^2},$$

where $\nu = \eta/\rho$ is the kinematic viscosity, $\beta$ the coefficient of volume expansion (for an ideal gas $\beta = 1/T$, $T$ in kelvins), and $\Delta T$ the difference between the surface and the surroundings. The product $\mathrm{Ra} = \mathrm{Gr}\,\mathrm{Pr}$ is the **Rayleigh number**.

### Correlations and their conditions

A **correlation** is an equation fitted to measurements. Outside the range for which it was determined it does not hold. For this lesson four types of flow are enough:

- **Turbulent flow in a pipe** (Dittus–Boelter): $\mathrm{Nu} = 0.023\,\mathrm{Re}^{0.8}\,\mathrm{Pr}^{n}$, where $n = 0.4$ when the fluid is heated and $n = 0.3$ when it is cooled. Conditions: smooth pipe, $\mathrm{Re} > 10^4$, $0.6 < \mathrm{Pr} < 160$, a pipe longer than ten diameters, moderate temperature differences.
- **Laminar flow in a pipe** ($\mathrm{Re} < 2300$; the limit is a convention, some sources give $2100$), developed flow: $\mathrm{Nu} = 3.66$ at constant wall temperature and $4.36$ at constant heat flux. The flow is thermally developed only after approximately $0.05\,\mathrm{Re}\,\mathrm{Pr}$ pipe diameters; for oils with a large $\mathrm{Pr}$ this can be several hundred metres. In a shorter pipe $\mathrm{Nu}$ is larger.
- **Laminar flow along a plate** ($\mathrm{Re} < 5 \cdot 10^5$, $\mathrm{Pr} > 0.6$), constant surface temperature, average over the whole length: $\mathrm{Nu} = 0.664\,\mathrm{Re}^{1/2}\,\mathrm{Pr}^{1/3}$.
- **Natural convection at a vertical wall** of height $L$: $\mathrm{Nu} = 0.59\,\mathrm{Ra}^{1/4}$ for $10^4 < \mathrm{Ra} < 10^9$ and $\mathrm{Nu} = 0.10\,\mathrm{Ra}^{1/3}$ for $10^9 < \mathrm{Ra} < 10^{13}$.

The length $L$ in these numbers is called the **characteristic length**. For a pipe it is the inner diameter, for a plate the length in the direction of flow, for a vertical wall the height. In a pipe we read off the material properties at the average temperature of the fluid, for a plate and in natural convection at the **film temperature** $(T_\mathrm{s} + T_\infty)/2$. Correlations usually predict $\alpha$ to within $10$ to $25\,\%$, so more than two or three significant figures make no sense.

### Procedure

(1) Identify the type of flow: forced or natural, in a pipe or at a surface. (2) Choose the characteristic length and the temperature for the material properties. (3) Calculate $\mathrm{Re}$ (or $\mathrm{Ra}$) and $\mathrm{Pr}$. (4) Choose a correlation and check its conditions. (5) From $\mathrm{Nu}$ calculate $\alpha = \mathrm{Nu}\,\lambda/L$. (6) Include the convective resistances in the chain of resistances.

## Rešeni primeri

### Example 1 (easier): a heat sink for drive electronics

A frequency converter that controls the motor of a machine tool gives off $45\,\mathrm{W}$ of heat to a heat sink (a piece of metal with fins) with a total surface area of $0.12\,\mathrm{m^2}$. The air in the cabinet is at $25\,^\circ\mathrm{C}$. While the fan is running we measure $55\,^\circ\mathrm{C}$ on the surface. What is the heat transfer coefficient? What will the surface temperature be after the fan fails, when the heat transfer coefficient drops to $5.0\,\mathrm{W/(m^2\,K)}$? Neglect radiation.

**Podatki:** $\Phi = 45\,\mathrm{W}$, $A = 0.12\,\mathrm{m^2}$, $T_\infty = 25\,^\circ\mathrm{C}$, $T_\mathrm{s} = 55\,^\circ\mathrm{C}$, after the failure $\alpha_2 = 5.0\,\mathrm{W/(m^2\,K)}$
**Iščemo:** the heat transfer coefficient $\alpha_1$ and the surface temperature after the failure

:::formula
$\Phi = \alpha A\,(T_\mathrm{s} - T_\infty)$
:::

**Rešitev:**

1. In the steady state all the electrical loss goes into the air. The difference is $55 - 25 = 30\,\mathrm{K}$.
2. $\alpha_1 = 45/(0.12 \cdot 30)\,\mathrm{W/(m^2\,K)} = 12.5\,\mathrm{W/(m^2\,K)}$.
3. After the failure the same heat flow has to pass through the same surface, so the difference grows: $T_\mathrm{s} - T_\infty = 45/(5.0 \cdot 0.12)\,\mathrm{K} = 75\,\mathrm{K}$.
4. Answer: the heat transfer coefficient with the fan is $12.5\,\mathrm{W/(m^2\,K)}$; without it the surface heats up to $25\,^\circ\mathrm{C} + 75\,\mathrm{K} = 100\,^\circ\mathrm{C}$. This is too much for the electronics and dangerous for a maintenance technician's hand.

### Example 2: milk in a heat-treatment pipe

Milk with an average temperature of $40\,^\circ\mathrm{C}$ is heated in a pipe with an inner diameter of $25\,\mathrm{mm}$; it flows at a velocity of $1.2\,\mathrm{m/s}$. At this temperature it has a density of $1025\,\mathrm{kg/m^3}$, a viscosity of $1.0 \cdot 10^{-3}\,\mathrm{Pa\,s}$, a conductivity of $0.57\,\mathrm{W/(m\,K)}$ and a specific heat capacity of $3900\,\mathrm{J/(kg\,K)}$. Calculate the heat transfer coefficient and the thickness of the equivalent film.

**Podatki:** $L = 0.025\,\mathrm{m}$, $v = 1.2\,\mathrm{m/s}$, $\rho = 1025\,\mathrm{kg/m^3}$, $\eta = 1.0 \cdot 10^{-3}\,\mathrm{Pa\,s}$, $\lambda = 0.57\,\mathrm{W/(m\,K)}$, $c_p = 3900\,\mathrm{J/(kg\,K)}$, heating
**Iščemo:** $\alpha$ and $\delta$

:::formula
$\mathrm{Re} = \dfrac{\rho vL}{\eta}$, $\mathrm{Pr} = \dfrac{\eta c_p}{\lambda}$, $\mathrm{Nu} = 0.023\,\mathrm{Re}^{0.8}\,\mathrm{Pr}^{0.4}$, $\alpha = \dfrac{\mathrm{Nu}\,\lambda}{L}$
:::

**Rešitev:**

1. $\mathrm{Re} = 1025 \cdot 1.2 \cdot 0.025/0.0010 = 30\,750$. The flow is turbulent and above $10^4$.
2. $\mathrm{Pr} = 0.0010 \cdot 3900/0.57 \approx 6.84$, which is within the range of the correlation.
3. The milk is being heated, so $n = 0.4$: $\mathrm{Nu} = 0.023 \cdot 30\,750^{0.8} \cdot 6.84^{0.4} \approx 193$.
4. $\alpha = 193 \cdot 0.57/0.025\,\mathrm{W/(m^2\,K)} \approx 4400\,\mathrm{W/(m^2\,K)}$.
5. Film: $\delta = \lambda/\alpha = 0.57/4400\,\mathrm{m} \approx 1.3 \cdot 10^{-4}\,\mathrm{m}$.
6. Answer: the heat transfer coefficient is about $4.4\,\mathrm{kW/(m^2\,K)}$, and all the resistance is in a layer $0.13\,\mathrm{mm}$ thick. Right at the wall the milk has the temperature of the wall; if this exceeds approximately $70\,^\circ\mathrm{C}$, proteins begin to deposit there.

### Example 3 (harder): losses from a hot-water pipe

Water at $60\,^\circ\mathrm{C}$ flows at a velocity of $0.80\,\mathrm{m/s}$ through a steel pipe in a heating substation (the room where a building takes heat from the district network). The inner diameter is $40\,\mathrm{mm}$, the outer $48\,\mathrm{mm}$, the conductivity of steel $45\,\mathrm{W/(m\,K)}$. The air in the room is at $20\,^\circ\mathrm{C}$, and the heat transfer coefficient on the outside (convection and radiation together) is $15\,\mathrm{W/(m^2\,K)}$. For water at $60\,^\circ\mathrm{C}$: $\rho = 983\,\mathrm{kg/m^3}$, $\eta = 4.67 \cdot 10^{-4}\,\mathrm{Pa\,s}$, $\lambda = 0.651\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 2.99$.
a) Calculate the heat transfer coefficient on the water side.
b) Calculate the loss per metre of pipe, the overall coefficient based on the outer area and the temperature of the outer surface.
c) How is the loss changed by twice the water velocity, and how by twice the outer heat transfer coefficient?
d) The pipe is covered with $30\,\mathrm{mm}$ of insulation ($0.040\,\mathrm{W/(m\,K)}$); on its surface the heat transfer coefficient is $10\,\mathrm{W/(m^2\,K)}$. What is the loss now?

**Podatki:** $d_1 = 0.040\,\mathrm{m}$, $d_2 = 0.048\,\mathrm{m}$, $d_3 = 0.108\,\mathrm{m}$, $\lambda_\mathrm{s} = 45\,\mathrm{W/(m\,K)}$, $\lambda_\mathrm{ins} = 0.040\,\mathrm{W/(m\,K)}$, $v = 0.80\,\mathrm{m/s}$, $T_1 = 60\,^\circ\mathrm{C}$, $T_2 = 20\,^\circ\mathrm{C}$, $\alpha_2 = 15\,\mathrm{W/(m^2\,K)}$, with insulation $10\,\mathrm{W/(m^2\,K)}$, properties of water as in the text, length $l = 1\,\mathrm{m}$
**Iščemo:** $\alpha_1$, $\Phi$ per metre, $U$, the surface temperature, the effect of the changes, the loss with insulation

:::formula
$R_\alpha = \dfrac{1}{\alpha\pi dl}$, $R_\mathrm{c} = \dfrac{\ln(d_2/d_1)}{2\pi\lambda_\mathrm{s}l}$, $\Phi = \dfrac{T_1 - T_2}{\sum R}$
:::

**Rešitev:**

1. a) $\mathrm{Re} = 983 \cdot 0.80 \cdot 0.040/(4.67 \cdot 10^{-4}) \approx 67\,360$, the flow is turbulent.
2. The water is cooling, so $n = 0.3$: $\mathrm{Nu} = 0.023 \cdot 67\,360^{0.8} \cdot 2.99^{0.3} \approx 233$.
3. $\alpha_1 = 233 \cdot 0.651/0.040\,\mathrm{W/(m^2\,K)} \approx 3790\,\mathrm{W/(m^2\,K)}$.
4. b) Resistances per metre: water $1/(3790 \cdot \pi \cdot 0.040) \approx 0.00210\,\mathrm{K/W}$; steel $\ln(1.2)/(2\pi \cdot 45) \approx 0.00064\,\mathrm{K/W}$; air $1/(15 \cdot \pi \cdot 0.048) \approx 0.4421\,\mathrm{K/W}$.
5. The sum is $0.4448\,\mathrm{K/W}$, so $\Phi = 40/0.4448\,\mathrm{W} \approx 89.9\,\mathrm{W}$ per metre.
6. $U = 1/(0.4448 \cdot \pi \cdot 0.048)\,\mathrm{W/(m^2\,K)} \approx 14.9\,\mathrm{W/(m^2\,K)}$, barely less than $\alpha_2$.
7. Surface: $20\,^\circ\mathrm{C} + 89.9 \cdot 0.4421\,\mathrm{K} \approx 59.8\,^\circ\mathrm{C}$. The air accounts for $99\,\%$ of the total resistance.
8. c) Twice the velocity increases $\alpha_1$ by a factor of $2^{0.8} \approx 1.74$. The resistance of the water falls to $0.00121\,\mathrm{K/W}$, and the loss rises only to $90.1\,\mathrm{W}$. Twice $\alpha_2$ halves the largest resistance and gives $178.7\,\mathrm{W}$.
9. d) Insulation: $\ln(0.108/0.048)/(2\pi \cdot 0.040) \approx 3.227\,\mathrm{K/W}$. The air next to it: $1/(10 \cdot \pi \cdot 0.108) \approx 0.295\,\mathrm{K/W}$.
10. Together with the first two resistances $3.524\,\mathrm{K/W}$, so $\Phi = 40/3.524\,\mathrm{W} \approx 11.4\,\mathrm{W}$ per metre.
11. Answer: the bare pipe loses $90\,\mathrm{W}$ per metre and is almost at the temperature of the water; the water velocity has no noticeable effect on the loss, but the outside air has a strong one. Three centimetres of insulation cut the loss to an eighth.

### Example 4: your turn – drying a board

In a laboratory dryer air at $60\,^\circ\mathrm{C}$ blows at a velocity of $3.0\,\mathrm{m/s}$ along a wet board that is $0.20\,\mathrm{m}$ long in the direction of flow. As long as the surface is wet, evaporation keeps it at a constant temperature of $35\,^\circ\mathrm{C}$, and all the heat supplied is used for evaporation (latent heat of vaporisation $2.42\,\mathrm{MJ/kg}$). Properties of air at the film temperature: $\nu = 1.8 \cdot 10^{-5}\,\mathrm{m^2/s}$, $\lambda = 0.028\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 0.71$. How much water evaporates per hour from a square metre?

**Podatki:** $T_\infty = 60\,^\circ\mathrm{C}$, $T_\mathrm{s} = 35\,^\circ\mathrm{C}$, $v = 3.0\,\mathrm{m/s}$, $L = 0.20\,\mathrm{m}$, $q_i = 2.42 \cdot 10^6\,\mathrm{J/kg}$, $\nu = 1.8 \cdot 10^{-5}\,\mathrm{m^2/s}$, $\lambda = 0.028\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 0.71$
**Iščemo:** the mass of water evaporated per $1\,\mathrm{m^2}$ and hour, $j$

:::formula
$\mathrm{Re} = \dfrac{vL}{\nu}$, $\mathrm{Nu} = 0.664\,\mathrm{Re}^{1/2}\,\mathrm{Pr}^{1/3}$, $j = \dfrac{\alpha\,(T_\infty - T_\mathrm{s})}{q_i}$
:::

**Rešitev:**

1. $\mathrm{Re} = 3.0 \cdot 0.20/(1.8 \cdot 10^{-5}) \approx 33\,333$. This is below $5 \cdot 10^5$, so the boundary layer on the plate is laminar.
2. $\mathrm{Nu} = 0.664 \cdot 33\,333^{1/2} \cdot 0.71^{1/3} \approx 108.15$.
3. Your turn: calculate $\alpha$, the heat flux and the rate of evaporation.

:::premisli
What are $\alpha$, $q$ and $j$? Would twice the air velocity double the rate of drying?
---
$\alpha = 108.15 \cdot 0.028/0.20 \approx 15.14\,\mathrm{W/(m^2\,K)}$, $q = 15.14 \cdot 25 = 378.5\,\mathrm{W/m^2}$, $j = 378.5 \cdot 3600/(2.42 \cdot 10^6) \approx 0.56\,\mathrm{kg}$ per square metre and hour. Twice the velocity does not double it: in laminar flow $\alpha \propto v^{1/2}$, so it increases only by a factor of $1.41$. Once the surface has dried, the air velocity loses its importance, because drying is then limited by the path of the water through the wood.
:::

## Pogoste napake

- **The surface has the temperature of the fluid.** The mistake from the introduction. It is approximately true only on a side with a very small resistance (the water in Example 3). On a side with a large resistance the difference between the surface and the fluid can be almost the entire available difference.
- **Conductivity of the wall in the Nusselt number.** In $\mathrm{Nu} = \alpha L/\lambda$, $\lambda$ is the conductivity of the **fluid**, because it describes the film. Anyone who puts in steel in Example 3 gets an $\alpha$ almost seventy times too large.
- **A correlation without checked conditions.** Oil in a narrow pipe is often in laminar flow. The Dittus–Boelter equation returns a number even then, but a wrong one. First $\mathrm{Re}$, then the choice of equation.
- **Adding heat transfer coefficients.** Convective heat transfer on the two sides of a wall gives two resistances in series, so we add $1/\alpha$. The overall coefficient $U$ cannot exceed the smaller of the two heat transfer coefficients.
- **Improving the wrong side.** “Let's speed up the water and it will heat better” does not help if $99\,\%$ of the resistance is in the air. Compare the resistances before you act.

## Povzetek

- **Convection** is conduction combined with the motion of a fluid; forced convection is driven by a pump or a fan, natural convection by upthrust.
- **Convective heat transfer** at a surface:

$$\Phi = \alpha A\,(T_\mathrm{s} - T_\infty)$$

- **The heat transfer coefficient** $\alpha$ is not a material property; it depends on the flow, the shape and the fluid. We have $\alpha = \lambda/\delta$, where $\delta$ is the thickness of the equivalent film.
- **The convective resistance** is $1/(\alpha A)$; for a plane wall

$$\frac{1}{U} = \frac{1}{\alpha_1} + \frac{d}{\lambda_\mathrm{s}} + \frac{1}{\alpha_2}$$

- The overall coefficient $U$ is smaller than the smallest $\alpha$; improve the side with the largest resistance.
- **Dimensionless numbers:** $\mathrm{Nu} = \alpha L/\lambda$, $\mathrm{Re} = \rho vL/\eta$, $\mathrm{Pr} = \eta c_p/\lambda$. Forced convection: $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$, natural convection: $\mathrm{Nu} = f(\mathrm{Gr}, \mathrm{Pr})$.
- In turbulent flow in a pipe $\alpha \propto v^{0.8}$. Every correlation holds only within its own range.

## Za izpit

You must be able to state:

- the definitions of convection, the thermal boundary layer, the heat transfer coefficient and the overall heat transfer coefficient, with units;
- the derivation of the relation $\alpha = -\lambda\,(\mathrm{d}T/\mathrm{d}y)_{y=0}/(T_\mathrm{s} - T_\infty)$ and the meaning of the equivalent film;
- the theorem on the overall coefficient with its proof and conditions (steady state, no sources, plane wall);
- the Buckingham theorem and the derivation of $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$;
- the definitions and physical meaning of the numbers $\mathrm{Nu}$, $\mathrm{Re}$, $\mathrm{Pr}$, $\mathrm{Gr}$, and the conditions for the Dittus–Boelter correlation.

### Task 1: the condenser of a steam power plant

Steam from the turbine condenses on the outside of the tubes, and cooling water with an average temperature of $40\,^\circ\mathrm{C}$ flows through them. The inner diameter is $20\,\mathrm{mm}$. With constant conditions on the steam side, the overall coefficient based on the inner area was measured:

| $v$ in m/s | $U$ in $\mathrm{W/(m^2\,K)}$ |
|---|---|
| $0.50$ | $1672$ |
| $1.0$ | $2222$ |
| $2.0$ | $2741$ |
| $3.0$ | $3003$ |

a) Show that $1/U$ is a linear function of the variable $v^{-0.8}$, and from the two extreme measurements find the resistance on the steam side together with the wall and the heat transfer coefficient of the water at $1.0\,\mathrm{m/s}$. Check with the other two measurements.
b) Compare the heat transfer coefficient with the Dittus–Boelter correlation ($\rho = 992\,\mathrm{kg/m^3}$, $\eta = 6.53 \cdot 10^{-4}\,\mathrm{Pa\,s}$, $\lambda = 0.631\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 4.32$, the water is being heated).
c) What is the largest overall coefficient that can be reached by increasing the velocity?
d) After half a year the overall coefficient at $1.0\,\mathrm{m/s}$ is only $1600\,\mathrm{W/(m^2\,K)}$. What is the resistance of the deposit in the tubes?

**Rešitev:**

1. a) The resistances of the steam and the wall do not depend on the water velocity; we denote their sum by $R_0$. In turbulent flow $\alpha = \alpha_0v^{0.8}$, where $\alpha_0$ is the heat transfer coefficient at $1\,\mathrm{m/s}$. Therefore $1/U = R_0 + v^{-0.8}/\alpha_0$: a straight line with gradient $1/\alpha_0$ and intercept $R_0$.
2. Values of $v^{-0.8}$: at $0.50\,\mathrm{m/s}$ it is $0.50^{-0.8} \approx 1.7411$, at $3.0\,\mathrm{m/s}$ it is $3.0^{-0.8} \approx 0.4152$.
3. Reciprocals: $1/1672 \approx 5.981 \cdot 10^{-4}$ and $1/3003 \approx 3.330 \cdot 10^{-4}$, in $\mathrm{m^2\,K/W}$.
4. Gradient: $(5.981 - 3.330) \cdot 10^{-4}/(1.7411 - 0.4152) \approx 2.00 \cdot 10^{-4}$, so $\alpha_0 \approx 5000\,\mathrm{W/(m^2\,K)}$.
5. Intercept: $R_0 = 5.981 \cdot 10^{-4} - 2.00 \cdot 10^{-4} \cdot 1.7411 \approx 2.50 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$.
6. Check at $1.0\,\mathrm{m/s}$: $1/(4.50 \cdot 10^{-4}) \approx 2222$; at $2.0\,\mathrm{m/s}$, where $v^{-0.8} \approx 0.5743$: $1/(3.649 \cdot 10^{-4}) \approx 2741$. Both agree.
7. b) $\mathrm{Re} = 992 \cdot 1.0 \cdot 0.020/(6.53 \cdot 10^{-4}) \approx 30\,380$, $\mathrm{Nu} = 0.023 \cdot 30\,380^{0.8} \cdot 4.32^{0.4} \approx 159$ and $\alpha = 159 \cdot 0.631/0.020 \approx 5020\,\mathrm{W/(m^2\,K)}$. The difference is less than one per cent, much less than the usual uncertainty of the correlation.
8. c) As $v$ grows, $v^{-0.8}$ tends to $0$, so $U$ tends to $1/R_0 = 4000\,\mathrm{W/(m^2\,K)}$. No pump can exceed this limit.
9. d) The deposit is an additional resistance in series: $1/1600 - 1/2222 \approx 1.75 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$.
10. Answer: $R_0 \approx 2.5 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$, $\alpha_0 \approx 5.0\,\mathrm{kW/(m^2\,K)}$, the limit is $4.0\,\mathrm{kW/(m^2\,K)}$, the deposit adds $1.75 \cdot 10^{-4}\,\mathrm{m^2\,K/W}$. The graph of $1/U$ against $v^{-0.8}$ is called a Wilson plot; it separates the heat transfer coefficients without the wall temperature having to be measured.

### Task 2: theory and a model experiment

The heat transfer coefficient in forced flow depends on $v$, $L$, $\rho$, $\eta$, $\lambda$ and $c_p$. State the Buckingham theorem precisely and derive that $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$. Then justify whether these statements are true:
a) “We test a model of a blade on a scale of $1 : 4$ in the same fluid at four times the velocity. The heat transfer coefficient of the model is equal to that of the real blade.”
b) “If there is a fluid at rest between two parallel plates a distance $L$ apart, then $\mathrm{Nu} = 1$.”

**Rešitev:**

1. Theorem: a relation between $n$ quantities that does not depend on the choice of units and contains $k$ independent base dimensions can be written with $n - k$ independent dimensionless numbers.
2. Here $n = 7$. The quantities $L$, $\rho$, $\eta$, $\lambda$ together contain length, mass, time and temperature in independent ways, so $k = 4$ and three numbers remain.
3. We complete each of the remaining quantities to a dimensionless number. From $v$ we get $\rho vL/\eta$, from $c_p$ we get $\eta c_p/\lambda$, from $\alpha$ we get $\alpha L/\lambda$.
4. Check of the last one: $\mathrm{W/(m^2\,K)} \cdot \mathrm{m}$ divided by $\mathrm{W/(m\,K)}$ is $1$. The numbers are independent, because each contains a quantity that is not in the other two. It follows that $\mathrm{Nu} = f(\mathrm{Re}, \mathrm{Pr})$.
5. a) Not true. The product $vL$ is the same and the fluid is the same, so $\mathrm{Re}$ and $\mathrm{Pr}$ are equal, and therefore $\mathrm{Nu}$ too. But the heat transfer coefficient $\alpha = \mathrm{Nu}\,\lambda/L$ is **four times larger** on the model, because $L$ is four times smaller. The numbers are equal, not the heat transfer coefficients.
6. b) True. Heat passes through a layer at rest by pure conduction: $q = \lambda\Delta T/L$. From $q = \alpha\Delta T$ it follows that $\alpha = \lambda/L$ and $\mathrm{Nu} = 1$. In such a gap $\mathrm{Nu}$ therefore tells you how many times the motion increases the transfer compared with conduction alone. For bodies in an unbounded fluid the value $1$ does not have this meaning.

### Task 3: a safe wall temperature for an annealing furnace

The vertical wall of a small furnace for the heat treatment of steel is $0.50\,\mathrm{m}$ high and $0.80\,\mathrm{m}$ wide. Its outer surface is at $70\,^\circ\mathrm{C}$, the air in the workshop is at $20\,^\circ\mathrm{C}$ and is still. Properties of air at $45\,^\circ\mathrm{C}$ ($318\,\mathrm{K}$): $\nu = 1.75 \cdot 10^{-5}\,\mathrm{m^2/s}$, $\lambda = 0.0276\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 0.705$; take $g = 9.81\,\mathrm{m/s^2}$.
a) Calculate the convective loss through the wall.
b) Also calculate the heat transfer coefficient for an equally hot wall $1.50\,\mathrm{m}$ high.
c) Derive that for $\mathrm{Ra} > 10^9$ the heat transfer coefficient does not depend on the height of the wall.

**Rešitev:**

1. a) Since the air is still, this is natural convection. The film temperature is $45\,^\circ\mathrm{C}$, $\beta = 1/318\,\mathrm{K^{-1}}$ and $\Delta T = 50\,\mathrm{K}$.
2. $\mathrm{Gr} = 9.81 \cdot 50 \cdot 0.50^3/(318 \cdot (1.75 \cdot 10^{-5})^2) \approx 6.30 \cdot 10^8$.
3. $\mathrm{Ra} = 6.30 \cdot 10^8 \cdot 0.705 \approx 4.44 \cdot 10^8$. This is below $10^9$, so we take the exponent $1/4$.
4. $\mathrm{Nu} = 0.59 \cdot (4.44 \cdot 10^8)^{1/4} \approx 85.64$ and $\alpha = 85.64 \cdot 0.0276/0.50 \approx 4.727\,\mathrm{W/(m^2\,K)}$.
5. $\Phi = 4.727 \cdot 0.50 \cdot 0.80 \cdot 50\,\mathrm{W} \approx 94.5\,\mathrm{W}$.
6. b) The height is three times larger, so $\mathrm{Ra}$ is larger by a factor of $3^3 = 27$: $\mathrm{Ra} \approx 1.20 \cdot 10^{10}$. The flow is turbulent and the exponent $1/3$ applies.
7. $\mathrm{Nu} = 0.10 \cdot (1.20 \cdot 10^{10})^{1/3} \approx 229$ and $\alpha = 229 \cdot 0.0276/1.50 \approx 4.21\,\mathrm{W/(m^2\,K)}$.
8. c) $\alpha = \dfrac{\lambda}{L} \cdot 0.10\left(\dfrac{g\beta\Delta T\,L^3\,\mathrm{Pr}}{\nu^2}\right)^{1/3}$. The cube root of $L^3$ is $L$ and cancels with the denominator, so $\alpha = 0.10\,\lambda\left(\dfrac{g\beta\Delta T\,\mathrm{Pr}}{\nu^2}\right)^{1/3}$ remains, independent of $L$.
9. Answer: the wall gives off about $95\,\mathrm{W}$ by convection, and the heat transfer coefficient of the tall wall is $4.2\,\mathrm{W/(m^2\,K)}$. In reality the total loss is larger, because the surface also radiates. Metal at $70\,^\circ\mathrm{C}$ burns the skin within a second, so a safety inspection would require thicker insulation or a protective grille.

## Drugače: Uporaba v stroki

**Measuring air velocity.** A hot-wire anemometer measures velocity indirectly. A thin wire is electrically heated to a constant temperature; faster air has a larger $\alpha$, so the wire needs more power. From the power and the calibration curve $\mathrm{Nu}(\mathrm{Re})$ the electronics calculates the velocity. Because the wire is only a few micrometres thick, it also detects rapid turbulent gusts.

**Quenching steel.** A glowing workpiece immersed in water is first surrounded by a layer of steam. This acts as insulation, so $\alpha$ is small at first. When the steam layer collapses, the water boils on the surface and $\alpha$ jumps to several tens of thousands of $\mathrm{W/(m^2\,K)}$. An uneven transition between the two states causes stresses and cracks, so choosing a quenching medium means choosing how $\alpha$ develops.

**Wind and frostbite.** Weather instruments on building sites and ski slopes display the wind-chill temperature as well as the temperature. A thermometer in the wind does not read lower, but the skin loses heat faster because of the larger $\alpha$. Safety rules for outdoor work therefore take wind speed into account, not just temperature.

**Scaling up a reactor.** When the diameter of a vessel is ten times larger, the volume increases a thousandfold and the surface area a hundredfold. A reaction that is cooled by air alone in the laboratory needs a cooling coil in production. The heat transfer coefficient of the stirred mixture is predicted from a correlation $\mathrm{Nu}(\mathrm{Re}, \mathrm{Pr})$ measured on a small vessel.

## Drugače: Korak za korakom s številkami

The same pipe with an inner diameter of $25\,\mathrm{mm}$, three fluids. How does $\alpha$ change?

1. **Milk at $1.2\,\mathrm{m/s}$.** From Example 2 we have $\mathrm{Re} = 30\,750$, $\mathrm{Nu} \approx 193$, $\alpha \approx 4400\,\mathrm{W/(m^2\,K)}$.
2. **Air at $10\,\mathrm{m/s}$.** We take $\nu = 1.6 \cdot 10^{-5}\,\mathrm{m^2/s}$, $\lambda = 0.026\,\mathrm{W/(m\,K)}$, $\mathrm{Pr} = 0.71$. First $\mathrm{Re} = 10 \cdot 0.025/(1.6 \cdot 10^{-5}) = 15\,625$.
3. The flow is turbulent and the air is being heated: $\mathrm{Nu} = 0.023 \cdot 15\,625^{0.8} \cdot 0.71^{0.4} \approx 45.4$ and $\alpha = 45.4 \cdot 0.026/0.025 \approx 47\,\mathrm{W/(m^2\,K)}$.
4. **Hydraulic oil at $1.2\,\mathrm{m/s}$.** We take $\rho = 870\,\mathrm{kg/m^3}$, $\eta = 0.050\,\mathrm{Pa\,s}$, $\lambda = 0.14\,\mathrm{W/(m\,K)}$. Now $\mathrm{Re} = 870 \cdot 1.2 \cdot 0.025/0.050 = 522$.
5. The flow is laminar, so we may not use the exponent $0.8$. For developed flow at constant wall temperature $\mathrm{Nu} = 3.66$ and $\alpha = 3.66 \cdot 0.14/0.025 \approx 20\,\mathrm{W/(m^2\,K)}$.
6. **Comparison.** Milk has an $\alpha$ almost a hundred times larger than air, although it flows eight times more slowly. In developed flow oil is worse than air despite its density, because its viscosity keeps it in laminar flow. But to reach developed flow it would need several hundred metres of pipe here; in a pipe a few metres long its $\alpha$ is several times larger than calculated, yet still much smaller than for milk. This is why inserts that mix the flow are fitted in oil coolers.

## Preveri se

? Compare the numbers $\mathrm{Nu}$, $\mathrm{Re}$, $\mathrm{Gr}$ and $\mathrm{Pr}$. Which of them is the odd one out, because it is purely a property of the substance and does not change if we enlarge the body or speed up the flow?
- $\mathrm{Nu}$
~ $\mathrm{Nu} = \alpha L/\lambda$ contains the size of the body and the heat transfer coefficient, which depends on the flow. You confused it with the conductivity, which really is a property of the substance.
- $\mathrm{Re}$
~ $\mathrm{Re} = \rho vL/\eta$ contains the velocity and the size. Only the density and the viscosity are properties of the substance.
+ $\mathrm{Pr}$
- $\mathrm{Gr}$
~ $\mathrm{Gr}$ does not contain the velocity, but it does contain $L^3$ and the temperature difference, so it depends on the body and the conditions.
> $\mathrm{Pr} = \eta c_p/\lambda$ is made up of material properties only. This is why you find it in tables, e.g. about $0.7$ for air.

? The graph shows the temperature in the steady state from a hot fluid (left) through a wall to a cold fluid (right). The heat transfer coefficient on the left side is $800\,\mathrm{W/(m^2\,K)}$. What is the heat transfer coefficient on the right side?
:::risba graf
opis: Temperature from left to right. The hot fluid is at 90 °C, the left surface of the wall at 80 °C, the right surface of the wall at 75 °C, the cold fluid at 25 °C. The wall lies between x = 4 and x = 6, the films between x = 3 and 4 and between x = 6 and 7.
x: 0 .. 10 | 2 | position (not to scale)
y: 0 .. 100 | 10 | T [°C]
pravokotnik: 4; 0 .. 6; 100 | siva
črta: 0; 90 -> 3; 90 -> 4; 80 -> 6; 75 -> 7; 25 -> 10; 25 | modra debelo
točka: 4; 80 | 80 °C | levo
točka: 6; 75 | 75 °C | desno
napis: 1,5; 96 | 90 °C
napis: 8,5; 31 | 25 °C
:::
= 160 W/(m² K) | 1
~ 800 | What is the same on both sides is the heat flow, not the heat transfer coefficient. On the right the drop is five times as many degrees.
~ 4000 | You inverted the ratio: a larger temperature drop means a larger resistance and a smaller heat transfer coefficient.
~ 145 | On the right you took the drop from the left surface of the wall (55 K), so you also included the resistance of the wall.
> The same $q = 800 \cdot 10 = 8000\,\mathrm{W/m^2}$ flows through both films. On the right the drop is $75 - 25 = 50\,\mathrm{K}$, so $\alpha_2 = 8000/50 = 160\,\mathrm{W/(m^2\,K)}$.

? The air in a timber-drying kiln is heated by pipes in which steam condenses. Fins are welded to the outside of the pipes. Why does the heat flow increase strongly?
- Because the fins raise the temperature of the steam in the pipes.
~ The condensation temperature is determined by the steam pressure, not by the shape of the pipe.
- Because the metal of the fins conducts well, so the resistance of the pipe wall decreases.
~ The resistance of the metal wall was already negligible; reducing it makes almost no difference.
+ Because almost all the resistance is on the air side, and the fins increase the area exactly there and reduce $1/(\alpha A)$.
- Because the heat transfer coefficients of the steam and the air add up, and the fins increase both.
~ It is resistances that add up, not heat transfer coefficients. Fins on the outside do not affect the steam.
> The cause is the large resistance of the air due to its small $\alpha$. The consequence: a measure that reduces exactly this resistance increases the total heat flow almost proportionally.

? A trainee calculates the heat transfer coefficient for oil being heated in a pipe: (A) calculates $\mathrm{Re} = 800$ from the inner diameter; (B) takes $\mathrm{Pr} = 150$ from a table at the average temperature of the oil; (C) substitutes into $\mathrm{Nu} = 0.023\,\mathrm{Re}^{0.8}\,\mathrm{Pr}^{0.4}$; (D) calculates $\alpha = \mathrm{Nu}\,\lambda/L$ with the conductivity of the oil. Which step is wrong?
- Step A, because the outer diameter should have been used.
~ The oil flows inside the pipe, so the characteristic length is precisely the inner diameter.
- Step B, because $\mathrm{Pr}$ should have been taken at the wall temperature.
~ For flow in a pipe we read off the properties at the average temperature of the fluid. The value $150$ is normal for oil.
+ Step C, because the correlation holds only for turbulent flow above $\mathrm{Re} = 10^4$.
- Step D, because the conductivity of the pipe should have been used.
~ The Nusselt number describes the film of fluid, so it contains the conductivity of the fluid.
> At $\mathrm{Re} = 800$ the flow is laminar. In a long pipe $\mathrm{Nu} = 3.66$ (constant wall temperature) or $4.36$ (constant heat flux) applies.

? You have to calculate the heat flow from water in a pipe to the surrounding air. Put the steps in a sensible order.
1. Determine the type of flow and the characteristic length.
2. Read off the material properties and calculate $\mathrm{Re}$ and $\mathrm{Pr}$.
3. Check the conditions and choose a correlation for $\mathrm{Nu}$.
4. From $\mathrm{Nu}$ calculate the heat transfer coefficient $\alpha$.
5. Add up the two convective resistances and the resistance of the wall.
6. Divide the temperature difference by the total resistance.
> You cannot choose a correlation without $\mathrm{Re}$ and $\mathrm{Pr}$, find the convective resistance without $\alpha$, or find the heat flow without the whole chain of resistances.

:::simboli
\Phi | heat flow | \Phi = \alpha A(T_\mathrm{s} - T_\infty) | W
q | heat flux | q = \frac{\Phi}{A} | W/m^2
\alpha, \alpha_1, \alpha_2 | heat transfer coefficient | \alpha = \frac{q}{T_\mathrm{s} - T_\infty} | W/(m^2\,K) | not a material property
\alpha_0 | heat transfer coefficient of water at a velocity of $1\,\mathrm{m/s}$ | | W/(m^2\,K)
A | surface area | | m^2
T | temperature | | K
T_\mathrm{s} | surface temperature | | K | also in °C
T_\infty | temperature of the fluid outside the boundary layer | | K | also in °C
T_1, T_2 | temperatures of the fluids on the two sides of the wall | | K | also in °C
\Delta T | temperature difference | | K
\lambda | thermal conductivity of the fluid | | W/(m\,K)
\lambda_\mathrm{s} | thermal conductivity of the wall | | W/(m\,K)
\lambda_\mathrm{ins} | thermal conductivity of the insulation | | W/(m\,K)
y | distance from the wall | | m
\delta | thickness of the equivalent film | \delta = \frac{\lambda}{\alpha} | m
U | overall heat transfer coefficient | | W/(m^2\,K) | smaller than the smallest heat transfer coefficient
d | thickness of the wall or diameter of the pipe | | m
d_1, d_2 | inner and outer diameter of the pipe | | m
d_3 | outer diameter of the insulation | | m
R_0 | resistance of the steam and the wall together per unit area | | m^2\,K/W
l | length of the pipe | | m
R | thermal resistance | R = \frac{\Delta T}{\Phi} | K/W
R_\alpha | convective thermal resistance | R_\alpha = \frac{1}{\alpha A} | K/W
R_\mathrm{c} | thermal resistance of the pipe wall | R_\mathrm{c} = \frac{\ln(d_2/d_1)}{2\pi\lambda_\mathrm{s}l} | K/W
L | characteristic length | | m | pipe: inner diameter; wall: height
v | flow velocity | | m/s
\rho | density of the fluid | | kg/m^3
\eta | dynamic viscosity | | Pa\,s
\nu | kinematic viscosity | \nu = \frac{\eta}{\rho} | m^2/s
c_p | specific heat capacity at constant pressure | | J/(kg\,K)
g | gravitational acceleration | | m/s^2
\beta | coefficient of volume expansion | | K^{-1} | ideal gas: $1/T$
\mathrm{Nu} | Nusselt number | \mathrm{Nu} = \frac{\alpha L}{\lambda} | –
\mathrm{Re} | Reynolds number | \mathrm{Re} = \frac{\rho vL}{\eta} | –
\mathrm{Pr} | Prandtl number | \mathrm{Pr} = \frac{\eta c_p}{\lambda} | – | property of the substance
\mathrm{Gr} | Grashof number | \mathrm{Gr} = \frac{g\beta\Delta T L^3}{\nu^2} | –
\mathrm{Ra} | Rayleigh number | \mathrm{Ra} = \mathrm{Gr}\,\mathrm{Pr} | –
q_i | specific latent heat of vaporisation | | J/kg
j | mass of water evaporated per area and time | j = \frac{q}{q_i} | kg/(m^2\,s)
:::

<<RACUN
vrednost: 16*1.2*60/0.0050 | 230400
vrednost: 0.30*4180*15 | 18810
vrednost: 18810/1.2/26.1 | 600.6
vrednost: 18810/1.2/29 | 540.5
vrednost: 18810/1.2*0.005/16 | 4.9
vrednost: 1/(1/10000+1/40) | 39.8
vrednost: 1/(1/20000+1/40) | 39.9
vrednost: 1/(1/10000+1/80) | 79.4
vrednost: 45/(0.12*30) | 12.5
vrednost: 45/(5*0.12) | 75
vrednost: 1025*1.2*0.025/0.001 | 30750
vrednost: 0.023*30750^0.8*(0.001*3900/0.57)^0.4 | 193.2
vrednost: 0.023*67360^0.8*2.99^0.3 | 232.9
vrednost: 40/(1/(3790*pi*0.04)+ln(1.2)/(2*pi*45)+1/(15*pi*0.048)) | 89.9
vrednost: 40/(1/(3790*2^0.8*pi*0.04)+ln(1.2)/(2*pi*45)+1/(15*pi*0.048)) | 90.1
vrednost: 40/(1/(3790*pi*0.04)+ln(1.2)/(2*pi*45)+1/(30*pi*0.048)) | 178.7
vrednost: ln(0.108/0.048)/(2*pi*0.04) | 3.227
vrednost: 40/3.524 | 11.4
vrednost: 0.664*33333^0.5*0.71^(1/3) | 108.15
vrednost: 15.14*25 | 378.5
vrednost: 15.14*25*3600/2420000 | 0.56
vrednost: (1/1672-1/3003)/(0.5^(-0.8)-3^(-0.8)) | 0.000200
vrednost: 0.023*30380^0.8*4.32^0.4 | 159.2
vrednost: 1/1600-1/2222 | 0.000175
vrednost: 0.59*(9.81*50*0.5^3*0.705/(318*0.0000175^2))^0.25 | 85.64
vrednost: 85.64*0.0276/0.5 | 4.727
vrednost: 4.727*0.5*0.8*50 | 94.5
vrednost: 0.1*(9.81*50*1.5^3*0.705/(318*0.0000175^2))^(1/3) | 228.8
vrednost: 0.023*15625^0.8*0.71^0.4 | 45.4
vrednost: 870*1.2*0.025/0.05 | 522
vrednost: 3.66*0.14/0.025 | 20.5
vrednost: 1/(1/(600.6*4^0.8)+0.005/16+1/540.5) | 369
vrednost: 1/(1/600.6+0.005/16+1/40) | 37.1
vrednost: 1/(1/(600.6*4^0.8)+0.005/16+1/40) | 38.7
vrednost: 1/(1/600.6+0.005/16+1/(40*4^0.8)) | 97.8
vrednost: 800*10/50 | 160
>>
