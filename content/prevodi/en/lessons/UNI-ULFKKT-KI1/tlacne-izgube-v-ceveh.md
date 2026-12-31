---
izvirnik: ef8eb4551d49
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle from a chemical plant. A reactor in which the reaction releases heat is cooled by water that a pump drives through $100\,\mathrm{m}$ of steel pipe. The flow rate has to be $5\,\mathrm{L/s}$. Two pipes are available, one with an inner diameter of $50\,\mathrm{mm}$ and one with a diameter of $100\,\mathrm{mm}$. How many times less power does the pump spend on friction in the wider pipe? Write down your estimate before you read on.

Most people say two or four times. The calculation shows otherwise: in the narrower pipe friction takes about $708\,\mathrm{W}$, in the wider one about $22\,\mathrm{W}$. The ratio is approximately **32**.

Bernoulli's equation does not explain this, because it knows nothing about friction. According to it, the pressure in a horizontal pipe of constant cross-section would be the same everywhere and the pump would have no work to do. This lesson adds the missing term. With it a designer chooses the diameter of a water main, the power of a circulation pump, the net head of a hydroelectric plant or the pressure at a fire hydrant.

## Razlaga

### What the numbers show

Water at $20\,^\circ\mathrm{C}$ flows through a horizontal steel pipe. The table shows what pressure difference $\Delta p$ is needed to drive it at an average velocity $v$ ($\bar v$ in the previous lesson).

| $L$; $D$ | $v$ [m/s] | $\Delta p$ [kPa] |
|---|---|---|
| A: $10\,\mathrm{m}$; $50\,\mathrm{mm}$ | $1.0$ | $2.41$ |
| B: $20\,\mathrm{m}$; $50\,\mathrm{mm}$ | $1.0$ | $4.83$ |
| C: $10\,\mathrm{m}$; $50\,\mathrm{mm}$ | $2.0$ | $8.92$ |
| D: $10\,\mathrm{m}$; $100\,\mathrm{mm}$ | $1.0$ | $1.02$ |

Compare each row with A and look for the pattern:

- A pipe twice as long: the loss is **exactly twice** as large. Every metre of pipe takes the same amount.
- Twice the velocity: the loss is $3.7$ times as large, so **almost** $2^2 = 4$.
- Twice the diameter at the same velocity: the loss is $2.4$ times smaller, so **a little more** than twice.

The pattern is $\Delta p \propto \dfrac{L}{D}\,v^2$, only it is not perfect. The deviations “almost” and “a little more” will be taken over by a single dimensionless factor that changes slowly with velocity and diameter.

### The Darcy-Weisbach equation

**Definition.** The *Darcy friction factor* $f$ is a dimensionless number that tells you how large the shear stress at the wall $\tau_\mathrm{s}$ is compared with the dynamic pressure:

$$f = \frac{8\tau_\mathrm{s}}{\rho v^2}$$

**Theorem (Darcy-Weisbach).** In steady, fully developed flow of an incompressible fluid in a straight circular pipe of constant diameter $D$, the pressure loss due to friction over a length $L$ is

$$\Delta p_\mathrm{fr} = f\,\frac{L}{D}\,\frac{\rho v^2}{2}$$

*Steady* means that the flow does not change with time; *fully developed* means that the velocity profile is the same everywhere along the pipe.

**Derivation.** Consider the cylinder of fluid that fills a horizontal pipe of length $L$. Since the velocity profile does not change, the momentum of the fluid is conserved and the sum of the forces is zero. The pressure difference pushes forwards on the cross-section $\pi D^2/4$, and the shear stress on the lateral surface $\pi D L$ drags backwards:

$$\Delta p_\mathrm{fr}\,\frac{\pi D^2}{4} = \tau_\mathrm{s}\,\pi D L$$

Hence $\Delta p_\mathrm{fr} = \dfrac{4\tau_\mathrm{s}L}{D}$. From the definition we substitute $\tau_\mathrm{s} = \dfrac{f\rho v^2}{8}$ and obtain the theorem. Nowhere does the derivation require laminar flow, so the equation holds **for laminar and turbulent flow**; the difference is hidden in $f$.

The loss is often written as the height of a column of the flowing fluid, the **head loss**:

$$h_\mathrm{fr} = \frac{\Delta p_\mathrm{fr}}{\rho g} = f\,\frac{L}{D}\,\frac{v^2}{2g}$$

Be careful with sources: some use the *Fanning* friction factor, which is a quarter of the Darcy one. You can recognise it by the laminar formula $16/\mathrm{Re}$ instead of $64/\mathrm{Re}$.

### What the friction factor depends on

**Theorem (laminar flow).** In fully developed laminar flow of a Newtonian fluid in a circular pipe ($\mathrm{Re} < 2100$), $f$ depends only on the Reynolds number:

$$f = \frac{64}{\mathrm{Re}}$$

**Proof.** The Hagen-Poiseuille law states $\Delta p = \dfrac{32\mu L v}{D^2}$. We set it equal to the Darcy-Weisbach equation and solve for $f$:

$$f = \frac{32\mu L v}{D^2}\cdot\frac{D}{L}\cdot\frac{2}{\rho v^2} = \frac{64\mu}{\rho v D}$$

The fraction $\dfrac{\mu}{\rho v D}$ is exactly $1/\mathrm{Re}$. The laminar loss is therefore proportional to $v$, not to $v^2$: one power of the velocity is cancelled by $f$.

In turbulent flow the eddies reach almost to the wall and hit its bumps. So the **roughness** $\varepsilon$, the characteristic height of the bumps, matters too. What decides is the ratio $\varepsilon/D$, the *relative roughness*.

| Inner wall | $\varepsilon$ [mm] |
|---|---|
| plastic, drawn copper | $0.0015$ |
| new steel | $0.05$ |
| galvanised steel | $0.15$ |
| concrete | $0.3$ to $3$ |

For $\mathrm{Re} > 4000$ the empirical **Colebrook equation** holds

$$\frac{1}{\sqrt f} = -2\log_{10}\left(\frac{\varepsilon/D}{3.7} + \frac{2.51}{\mathrm{Re}\sqrt f}\right)$$

In it $f$ appears on both sides, so we solve it by trial and improvement. For calculation by hand the **Swamee-Jain approximation** is more convenient; it differs from it by a few per cent at most ($5000 < \mathrm{Re} < 10^8$, $10^{-6} < \varepsilon/D < 10^{-2}$):

$$f = \frac{0.25}{\left[\log_{10}\left(\dfrac{\varepsilon/D}{3.7} + \dfrac{5.74}{\mathrm{Re}^{0.9}}\right)\right]^2}$$

For a hydraulically **smooth** pipe and $4000 < \mathrm{Re} < 10^5$ the even shorter Blasius formula $f = \dfrac{0.316}{\mathrm{Re}^{0.25}}$ is sufficient. The **Moody chart** brings all of this together. In the picture below the Reynolds number is on a logarithmic axis; in the app you change the relative roughness with a slider.

:::risba graf
opis: Moody chart. The horizontal axis is Re from 10³ to 10⁷ on a logarithmic scale, the vertical axis is the friction factor f. The laminar curve 64/Re falls steeply to f = 0.03 at Re = 2100. The turbulent curve for a smooth pipe falls to 0.008. The curve for relative roughness {r} levels off at large Re.
x: 3 .. 7 | 1 | Re
y: 0 .. 0,07 | 0,01 | f
oznake: ne
višina: 230
oznakax: 3 | 10^3
oznakax: 4 | 10^4
oznakax: 5 | 10^5
oznakax: 6 | 10^6
oznakax: 7 | 10^7
oznakay: 0 | 0
oznakay: 0,02 | 0,02
oznakay: 0,04 | 0,04
oznakay: 0,06 | 0,06
drsnik: r | 0,001 .. 0,01 | 0,001 | 0,002 | relative roughness ε/D
f: 64/10^x | oranžna debelo | 3 .. 3,322
f: 0,25/(log(5,74/10^(0,9*x)))^2 | siva črtkano | 3,602 .. 7
f: 0,25/(log(r/3,7+5,74/10^(0,9*x)))^2 | modra debelo | 3,602 .. 7
napis: 3,25; 0,052 | laminar 64/Re | desno
napis: 5,1; 0,009 | smooth pipe | sredina
napis: 5,8; 0,03 | ε/D = {r} | sredina
podnapis: Moody chart; the solid turbulent curve is for ε/D = {r}
:::

From the chart we read three regions:

1. **Laminar**: only Re matters, roughness has no effect.
2. **Intermediate turbulent**: both Re and $\varepsilon/D$ matter; $f$ falls slowly with velocity. This is where the “almost” in the table comes from.
3. **Fully rough**: the curve is horizontal, only $\varepsilon/D$ counts. Only here is $\Delta p_\mathrm{fr}$ exactly proportional to $v^2$.

Between $\mathrm{Re} = 2100$ and $4000$ the flow is unreliable and $f$ is not uniquely determined; a designer avoids this region or calculates with the turbulent value.

:::premisli
A very viscous syrup flows through an old steel pipe with $\mathrm{Re} = 300$. A maintenance technician suggests replacing the pipe with one of the same width but polished smooth, to reduce friction. How much would be gained, and what would really reduce the loss?
---
Almost nothing. In laminar flow $f = 64/\mathrm{Re}$ and roughness does not appear in the formula: next to the wall there is a slow layer that covers the bumps. A wider pipe would help, or heating the syrup, which lowers its viscosity.
:::

### Local losses

A bend, a valve, a contraction or a pipe entrance separates the flow from the wall. Eddies form, and their energy is converted into the internal energy of the fluid. In turbulent flow these losses, too, are almost proportional to $v^2$.

**Definition.** The *local loss coefficient* $K$ (also $\zeta$ or $\xi$) is the ratio of the additional pressure loss in the element to the dynamic pressure:

$$\Delta p_\mathrm{loc} = K\,\frac{\rho v^2}{2}$$

| Element | $K$ |
|---|---|
| sharp-edged pipe entrance | $0.5$ |
| $90^\circ$ bend | $0.9$ |
| open ball valve | $0.1$ to $0.2$ |
| exit into a vessel | $1.0$ |

The values in the table are typical of turbulent flow; they are measured and differ between manufacturers. Instead of $K$ a catalogue sometimes gives the **equivalent length** $L_\mathrm{e} = KD/f$: this many metres of straight pipe cause the same loss.

**Theorem (Borda-Carnot).** At a sudden expansion from cross-section $A_1$ to $A_2$ in turbulent flow the loss is

$$\Delta p_\mathrm{loc} = \frac{\rho(v_1 - v_2)^2}{2}$$

**Proof.** We assume flat velocity profiles and a pressure $p_1$ over the whole of the widened wall just behind the edge, and we neglect friction over the short section. The momentum theorem for the fluid between the edge and cross-section 2 gives

$$(p_1 - p_2)A_2 = \rho A_2 v_2(v_2 - v_1)$$

The loss is the difference of the total pressures: $\Delta p_\mathrm{loc} = p_1 - p_2 + \dfrac{\rho(v_1^2 - v_2^2)}{2}$. We substitute $p_1 - p_2 = \rho v_2^2 - \rho v_1 v_2$ and obtain $\dfrac{\rho}{2}(v_1^2 - 2v_1v_2 + v_2^2)$, which is a perfect square. For an exit into a large vessel $v_2 = 0$ and $K = 1$: all the kinetic energy is lost.

### The generalised Bernoulli equation

We collect all the losses between points 1 and 2 in $h_\mathrm{loss}$. A pump adds a head $h_\mathrm{p}$ to the fluid, a turbine removes $h_\mathrm{t}$:

$$H_1 + h_\mathrm{p} = H_2 + h_\mathrm{t} + h_\mathrm{loss}$$

Here $H$ is the total head, the sum of the pressure head, velocity head and elevation head at a point:

$$H = \frac{p}{\rho g} + \frac{v^2}{2g} + z$$

For a constant diameter

$$h_\mathrm{loss} = \left(f\,\frac{L}{D} + \sum K\right)\frac{v^2}{2g}$$

The equation holds for steady flow of an incompressible fluid; $v$ is the average velocity in turbulent flow (for laminar flow see “More precisely”). If the diameter changes, calculate the losses for each section separately with its own velocity. The power that must be supplied by the motor of a pump with efficiency $\eta$ is

$$P = \frac{\rho g Q h_\mathrm{p}}{\eta}$$

### Solving the puzzle

The flow rate is prescribed, the velocity is not. From the continuity equation $v = \dfrac{4Q}{\pi D^2}$, so

$$\Delta p_\mathrm{fr} = \frac{8 f L \rho Q^2}{\pi^2 D^5}$$

For an approximately constant $f$ the loss is **inversely proportional to the fifth power of the diameter**: one power comes from $L/D$, four from $v^2$. Twice the diameter therefore means a loss $2^5 = 32$ times smaller.

The condition that $f$ is constant is not innocent. In the sketch, change the diameter first for water, then for the rapeseed oil from Example 1, and compare how many times the power decreases when you go from $50$ to $100\,\mathrm{mm}$.

:::skica premer-cevi/cev
opis: Interactive sketch. A flow of 5 L/s runs through 100 m of steel pipe; the student changes the diameter from 40 to 120 mm and the fluid. Water: at 50 mm the power for friction is 708 W, at 100 mm it is 22 W, so 32 times smaller. Rapeseed oil: at 50 mm it is 978 W, at 100 mm it is 61 W, only 16 times smaller, because the flow is laminar.
:::

In laminar flow $f = 64/\mathrm{Re}$ is proportional to $D$ (at constant $Q$, $\mathrm{Re} \propto 1/D$), so of the fifth power the fourth remains: for oil, twice the diameter reduces the loss $2^4 = 16$ times.

:::premisli
Because the reaction now releases more heat, the same reactor needs twice the flow rate of cooling water; the pipe stays the same. For an estimate, assume that the flow is in the fully rough region. How many times larger is the power that the fluid spends on friction?
---
Eight times. The pressure loss grows with the square of the flow rate, so four times. The power is $P = Q\,\Delta p$, so $Q$ doubles as well: $2 \cdot 4 = 8$.
:::

## Rešeni primeri

### Example 1: vegetable oil in a bottling plant

In a food factory rapeseed oil is pumped from a storage tank to the filling line through $15\,\mathrm{m}$ of horizontal smooth pipe with an inner diameter of $40\,\mathrm{mm}$. The oil has a density of $915\,\mathrm{kg/m^3}$ and a viscosity of $60\,\mathrm{mPa\cdot s}$, and it flows at an average velocity of $0.80\,\mathrm{m/s}$. What is the pressure loss due to friction?

**Podatki:** $L = 15\,\mathrm{m}$, $D = 0.040\,\mathrm{m}$, $\rho = 915\,\mathrm{kg/m^3}$, $\mu = 0.060\,\mathrm{Pa\cdot s}$, $v = 0.80\,\mathrm{m/s}$
**Iščemo:** the pressure loss $\Delta p_\mathrm{fr}$

:::formula
$\mathrm{Re} = \dfrac{\rho v D}{\mu}$, laminar $f = \dfrac{64}{\mathrm{Re}}$, then $\Delta p_\mathrm{fr} = f\,\dfrac{L}{D}\,\dfrac{\rho v^2}{2}$
:::

**Rešitev:**

1. First the regime, because it determines the formula for $f$: $\mathrm{Re} = \dfrac{915 \cdot 0.80 \cdot 0.040}{0.060} = 488$. The flow is laminar.
2. Friction factor: $f = \dfrac{64}{488} \approx 0.1311$.
3. Dynamic pressure:

$$\dfrac{\rho v^2}{2} = \dfrac{915 \cdot 0.80^2}{2}\,\mathrm{Pa} = 292.8\,\mathrm{Pa}$$

4. Loss:

$$\begin{aligned}\Delta p_\mathrm{fr} &= 0.1311 \cdot \dfrac{15}{0.040} \cdot 292.8\,\mathrm{Pa} \\ &\approx 1.44 \cdot 10^4\,\mathrm{Pa}\end{aligned}$$

5. Check with the Hagen-Poiseuille law:

$$\begin{aligned}&\dfrac{32 \cdot 0.060 \cdot 15 \cdot 0.80}{0.040^2}\,\mathrm{Pa} \\ &\quad = 14\,400\,\mathrm{Pa}\end{aligned}$$

The two routes agree.

6. Answer: friction lowers the pressure by approximately $14.4\,\mathrm{kPa}$.

### Example 2: a circulation pump for heating a building

Water at a temperature of $60\,^\circ\mathrm{C}$ ($\rho = 983\,\mathrm{kg/m^3}$, $\mu = 0.467\,\mathrm{mPa\cdot s}$) circulates in the closed heating circuit of a block of flats with a flow rate of $1.2\,\mathrm{L/s}$. The steel pipe ($\varepsilon = 0.05\,\mathrm{mm}$) has an inner diameter of $40\,\mathrm{mm}$ and a total length of $80\,\mathrm{m}$. The circuit contains 6 bends ($K = 0.9$), 2 ball valves ($K = 0.2$) and a control valve ($K = 4.0$). The highest radiator is $12\,\mathrm{m}$ above the pump. What pressure difference and what electrical power does a pump with an efficiency of $0.60$ need?

**Podatki:** $\rho = 983\,\mathrm{kg/m^3}$, $\mu = 4.67 \cdot 10^{-4}\,\mathrm{Pa\cdot s}$, $Q = 1.2 \cdot 10^{-3}\,\mathrm{m^3/s}$, $\varepsilon = 0.05\,\mathrm{mm}$, $D = 0.040\,\mathrm{m}$, $L = 80\,\mathrm{m}$, $K$: $6 \times 0.9$; $2 \times 0.2$; $4.0$; height $12\,\mathrm{m}$, $\eta = 0.60$
**Iščemo:** the pressure difference $\Delta p$ and the power $P$

:::formula
$\Delta p = \left(f\,\dfrac{L}{D} + \sum K\right)\dfrac{\rho v^2}{2}$, $\quad P = \dfrac{Q\,\Delta p}{\eta}$
:::

**Rešitev:**

1. In a closed circuit the water returns to the same height, so the elevation terms cancel and the figure $12\,\mathrm{m}$ has no effect. The pump only overcomes the losses.
2. Velocity:

$$\begin{aligned}v &= \dfrac{4 \cdot 1.2 \cdot 10^{-3}}{\pi \cdot 0.040^2}\,\mathrm{m/s} \\ &\approx 0.955\,\mathrm{m/s}\end{aligned}$$

3. Regime: $\mathrm{Re} = \dfrac{983 \cdot 0.955 \cdot 0.040}{4.67 \cdot 10^{-4}} \approx 8.04 \cdot 10^4$, turbulent.
4. The relative roughness is $\dfrac{\varepsilon}{D} = \dfrac{0.05}{40} = 0.00125$. We substitute it into the Swamee-Jain approximation:

$$\begin{aligned}f &= \frac{0.25}{\left[\log_{10}\left(\dfrac{0.00125}{3.7} + \dfrac{5.74}{80\,400^{0.9}}\right)\right]^2} \\ &\approx 0.0236\end{aligned}$$

5. Friction:

$$f\,\dfrac{L}{D} = 0.02363 \cdot \dfrac{80}{0.040} \approx 47.3$$

Local: $\sum K = 6 \cdot 0.9 + 2 \cdot 0.2 + 4.0 = 9.8$.

6. Dynamic pressure:

$$\dfrac{983 \cdot 0.955^2}{2}\,\mathrm{Pa} \approx 448\,\mathrm{Pa}$$

7. Total:

$$\begin{aligned}\Delta p &= (47.3 + 9.8) \cdot 448\,\mathrm{Pa} \\ &\approx 2.56 \cdot 10^4\,\mathrm{Pa}\end{aligned}$$

8. Power:

$$\begin{aligned}P &= \dfrac{1.2 \cdot 10^{-3} \cdot 2.56 \cdot 10^4}{0.60}\,\mathrm{W} \\ &\approx 51\,\mathrm{W}\end{aligned}$$

9. Answer: the pump must produce approximately $25.6\,\mathrm{kPa}$ and needs about $51\,\mathrm{W}$; the local losses contribute just under a fifth.

### Example 3: the penstock of a small hydroelectric plant

A steel penstock with a length of $400\,\mathrm{m}$, an inner diameter of $0.40\,\mathrm{m}$ and a roughness of $0.10\,\mathrm{mm}$ leads from the intake to the turbine. The gross head, that is the height difference between the water surfaces of the intake and the tailrace, is $60\,\mathrm{m}$. The flow rate is $0.20\,\mathrm{m^3/s}$, the kinematic viscosity of water $1.31 \cdot 10^{-6}\,\mathrm{m^2/s}$ and the density $1000\,\mathrm{kg/m^3}$. The local loss coefficients are: entrance $0.5$, three gentle bends at $0.2$ each, butterfly valve $0.2$ and exit into the tailrace $1.0$. The efficiency of the generating set is $0.85$. (a) What is the head loss? (b) What is the electrical power? (c) How much would be gained with a diameter of $0.50\,\mathrm{m}$?

**Podatki:** $L = 400\,\mathrm{m}$, $D = 0.40\,\mathrm{m}$, $\varepsilon = 0.10\,\mathrm{mm}$, $z_1 - z_2 = 60\,\mathrm{m}$, $Q = 0.20\,\mathrm{m^3/s}$, $\nu = 1.31 \cdot 10^{-6}\,\mathrm{m^2/s}$, $\rho = 1000\,\mathrm{kg/m^3}$, $K$: $0.5$; $3 \times 0.2$; $0.2$; $1.0$; $\eta = 0.85$; second diameter $0.50\,\mathrm{m}$
**Iščemo:** $h_\mathrm{loss}$, $P$ and the power with the larger diameter

:::formula
$h_\mathrm{t} = z_1 - z_2 - h_\mathrm{loss}$, $\quad h_\mathrm{loss} = \left(f\,\dfrac{L}{D} + \sum K\right)\dfrac{v^2}{2g}$, $\quad P = \eta\rho g Q h_\mathrm{t}$
:::

**Rešitev:**

1. We choose the points on the two water surfaces: there the pressure is atmospheric and the velocity is negligible. Of Bernoulli's equation, $z_1 - z_2 = h_\mathrm{t} + h_\mathrm{loss}$ remains.
2. Velocity:

$$v = \dfrac{4 \cdot 0.20}{\pi \cdot 0.40^2}\,\mathrm{m/s} \approx 1.592\,\mathrm{m/s}$$

3. $\mathrm{Re} = \dfrac{vD}{\nu} = \dfrac{1.592 \cdot 0.40}{1.31 \cdot 10^{-6}} \approx 4.86 \cdot 10^5$ and $\dfrac{\varepsilon}{D} = \dfrac{0.10}{400} = 0.00025$, so by Swamee-Jain $f \approx 0.0160$.
4. We add up: $f\,\dfrac{L}{D} \approx 0.0160 \cdot 1000 = 16.0$ and $\sum K = 0.5 + 0.6 + 0.2 + 1.0 = 2.3$.
5. Velocity head:

$$\dfrac{v^2}{2g} = \dfrac{1.592^2}{2 \cdot 9.81}\,\mathrm{m} \approx 0.129\,\mathrm{m}$$

6. (a) $h_\mathrm{loss} = (16.0 + 2.3) \cdot 0.129\,\mathrm{m} \approx 2.36\,\mathrm{m}$, which is $3.9\,\%$ of the gross head.
7. (b) The net head is $h_\mathrm{t} = 60 - 2.36 = 57.64\,\mathrm{m}$. Power: $P = 0.85 \cdot 1000 \cdot 9.81 \cdot 0.20 \cdot 57.64\,\mathrm{W} \approx 9.61 \cdot 10^4\,\mathrm{W}$.
8. (c) For $D = 0.50\,\mathrm{m}$ we have $v \approx 1.019\,\mathrm{m/s}$, $\mathrm{Re} \approx 3.89 \cdot 10^5$, $f \approx 0.0159$, so $h_\mathrm{loss} = (12.7 + 2.3) \cdot 0.0529\,\mathrm{m} \approx 0.79\,\mathrm{m}$.
9. The new power is $P = 0.85 \cdot 1000 \cdot 9.81 \cdot 0.20 \cdot 59.21\,\mathrm{W} \approx 9.87 \cdot 10^4\,\mathrm{W}$.
10. Answer: the loss is $2.36\,\mathrm{m}$, the power $96.1\,\mathrm{kW}$. The wider pipe would add approximately $2.6\,\mathrm{kW}$; whether it pays off is decided by the price of the pipe and the number of operating hours.

### Example 4: your turn – cooling a laboratory reactor

A glass reactor in a laboratory is cooled by a mixture of water and glycol from a chiller ($\rho = 1050\,\mathrm{kg/m^3}$, $\mu = 2.5\,\mathrm{mPa\cdot s}$). It flows at a velocity of $1.2\,\mathrm{m/s}$ through $8.0\,\mathrm{m}$ of smooth tube with an inner diameter of $16\,\mathrm{mm}$. Find the pressure loss due to friction.

**Podatki:** $\rho = 1050\,\mathrm{kg/m^3}$, $\mu = 2.5 \cdot 10^{-3}\,\mathrm{Pa\cdot s}$, $v = 1.2\,\mathrm{m/s}$, $L = 8.0\,\mathrm{m}$, $D = 0.016\,\mathrm{m}$
**Iščemo:** $\Delta p_\mathrm{fr}$

:::formula
$f = \dfrac{0.316}{\mathrm{Re}^{0.25}}$ for a smooth pipe, then $\Delta p_\mathrm{fr} = f\,\dfrac{L}{D}\,\dfrac{\rho v^2}{2}$
:::

**Rešitev:**

1. $\mathrm{Re} = \dfrac{1050 \cdot 1.2 \cdot 0.016}{2.5 \cdot 10^{-3}} = 8064$, so turbulent and within the range of the Blasius formula.
2. The dynamic pressure is $\dfrac{1050 \cdot 1.2^2}{2}\,\mathrm{Pa} = 756\,\mathrm{Pa}$.
3. Finish the friction factor and the loss yourself.

:::premisli
What are $f$ and $\Delta p_\mathrm{fr}$?
---
$f = \dfrac{0.316}{8064^{0.25}} \approx 0.0333$ and $\Delta p_\mathrm{fr} = 0.0333 \cdot \dfrac{8.0}{0.016} \cdot 756\,\mathrm{Pa} \approx 12.6\,\mathrm{kPa}$. The fittings and the cooling jacket of the reactor would add local losses, which in circuits like this are often larger than friction.
:::

## Pogoste napake

- **“A pipe twice as wide, a loss twice as small.”** The equation does contain $L/D$, but at the same flow rate the velocity changes too. Through $v^2$ it brings in another $D^{-4}$. When the flow rate is prescribed, think in terms of $D^5$.
- **The formula $64/\mathrm{Re}$ for every flow.** At $\mathrm{Re} = 60\,000$ it would give $f \approx 0.001$, almost twenty times too little. It holds only for laminar flow, so the first step is always to calculate Re.
- **The wrong friction factor.** A Fanning $f$ from a foreign table, put into the Darcy-Weisbach equation, gives a loss four times too small. Check the laminar formula in the source: $64/\mathrm{Re}$ is Darcy, $16/\mathrm{Re}$ is Fanning.
- **“The pressure difference is the same as the loss.”** This is true only in a horizontal pipe of constant diameter without a pump. In a rising pipe the pressure also falls because of the height, and in an expansion it can even rise despite the loss (Problem 3).
- **Height in a closed circuit.** Anyone who adds $12\,\mathrm{m}$ in Example 2 chooses a pump that is far too powerful. What the water gains on the way down covers the climb.

## Povzetek

- **The Darcy-Weisbach equation** holds for laminar and turbulent flow:

$$\Delta p_\mathrm{fr} = f\,\frac{L}{D}\,\frac{\rho v^2}{2}$$

- **Laminar** ($\mathrm{Re} < 2100$): $f = 64/\mathrm{Re}$, roughness has no effect.
- **Turbulent** ($\mathrm{Re} > 4000$): $f$ depends on Re and $\varepsilon/D$ (Colebrook, Swamee-Jain, Moody chart); in the fully rough region only on $\varepsilon/D$.
- **Local loss** in a bend, valve or entrance: $\Delta p_\mathrm{loc} = K\rho v^2/2$.
- **The total head loss** goes into the generalised Bernoulli equation:

$$h_\mathrm{loss} = \left(f\,\frac{L}{D} + \sum K\right)\frac{v^2}{2g}$$

- For a given flow rate and constant $f$ the loss due to friction is proportional to $Q^2/D^5$.

## Za izpit

You must be able to state:

- The definition of the Darcy friction factor and the Darcy-Weisbach equation with its conditions: steady, fully developed flow of an incompressible fluid in a straight pipe of constant diameter.
- The derivation of the equation from the balance of pressure and shear forces, and the proof that in laminar flow $f = 64/\mathrm{Re}$.
- The three regions of the Moody chart and what $f$ depends on in each.
- The definitions of the local loss coefficient and the equivalent length; the Borda-Carnot theorem with its proof.
- The generalised Bernoulli equation with a pump, a turbine and losses; the meaning of each term.

### Problem 1

A fire-water reservoir feeds an outlet for a fire engine through a galvanised pipeline with a length of $300\,\mathrm{m}$, a diameter of $150\,\mathrm{mm}$ and a roughness of $0.15\,\mathrm{mm}$. The water surface of the reservoir is $8.0\,\mathrm{m}$ above the outlet, where the water flows out freely into the air. The local loss coefficients are: entrance $0.5$, four bends at $0.9$ each, gate valve $0.2$. For water take $\rho = 998\,\mathrm{kg/m^3}$ and $\nu = 1.0 \cdot 10^{-6}\,\mathrm{m^2/s}$. (a) What flow rate does the pipeline give without a pump? (b) What head and what electrical power does a pump with an efficiency of $0.70$ need to double the flow rate?

**Rešitev:**

1. Bernoulli's equation between the water surface and the jet ($p_1 = p_2$, $v_1 \approx 0$): $H = \left(1 + f\,\dfrac{L}{D} + \sum K\right)\dfrac{v^2}{2g}$, where $H = 8.0\,\mathrm{m}$ and the one is the kinetic energy of the jet.
2. Constants: $\dfrac{L}{D} = \dfrac{300}{0.150} = 2000$ and $1 + \sum K = 1 + 0.5 + 3.6 + 0.2 = 5.3$.
3. Both $v$ and $f$ are unknown, so we calculate by iteration. We start in the fully rough region with $\varepsilon/D = 0.001$: $f_0 = \dfrac{0.25}{[\log_{10}(0.001/3.7)]^2} \approx 0.0196$.
4. First approximation: $v = \sqrt{\dfrac{2 \cdot 9.81 \cdot 8.0}{0.0196 \cdot 2000 + 5.3}}\,\mathrm{m/s} \approx 1.88\,\mathrm{m/s}$, $\mathrm{Re} \approx 2.82 \cdot 10^5$, new $f \approx 0.0208$.
5. Second approximation: $v = \sqrt{\dfrac{156.96}{0.0208 \cdot 2000 + 5.3}}\,\mathrm{m/s} \approx 1.83\,\mathrm{m/s}$, $\mathrm{Re} \approx 2.74 \cdot 10^5$, $f \approx 0.0208$. The value no longer changes.
6. (a) $Q = \dfrac{\pi \cdot 0.150^2}{4} \cdot 1.828\,\mathrm{m^3/s} \approx 0.0323\,\mathrm{m^3/s}$, so $32.3\,\mathrm{L/s}$.
7. (b) At twice the flow rate $v = 3.656\,\mathrm{m/s}$, $\mathrm{Re} \approx 5.48 \cdot 10^5$ and $f \approx 0.0203$.
8. Required head:

$$\begin{aligned}&\left(0.0203 \cdot 2000 + 5.3\right) \cdot \dfrac{3.656^2}{2 \cdot 9.81}\,\mathrm{m} \\ &\quad \approx 31.3\,\mathrm{m}\end{aligned}$$

9. The reservoir contributes $8.0\,\mathrm{m}$, the pump the rest: $h_\mathrm{p} \approx 23.3\,\mathrm{m}$.
10. Power:

$$\begin{aligned}P &= \dfrac{998 \cdot 9.81 \cdot 0.0646 \cdot 23.3}{0.70}\,\mathrm{W} \\ &\approx 2.1 \cdot 10^4\,\mathrm{W}\end{aligned}$$

11. Answer: without a pump the flow rate is $32.3\,\mathrm{L/s}$. To double it we need a pump with a head of about $23.3\,\mathrm{m}$ and a power of about $21\,\mathrm{kW}$.

### Problem 2

State the Darcy-Weisbach equation precisely, with its conditions, and derive it. Prove that in laminar flow $f = 64/\mathrm{Re}$. Then justify whether a site manager's claim is true: “If we pump twice as much out of the excavation, the loss in the pipe always doubles.” Consider water in a fully rough pipe and a thick bentonite slurry (a suspension of clay used to support the excavation), which for this problem you should treat as a Newtonian fluid in laminar flow.

**Rešitev:**

1. Conditions: steady, fully developed flow of an incompressible fluid in a straight circular pipe with constant $D$. Statement: $\Delta p_\mathrm{fr} = f\,\dfrac{L}{D}\,\dfrac{\rho v^2}{2}$, where $f = \dfrac{8\tau_\mathrm{s}}{\rho v^2}$.
2. Fully developed flow has no acceleration, so the sum of the forces on a horizontal cylinder of fluid is zero: $\Delta p_\mathrm{fr}\,\dfrac{\pi D^2}{4} = \tau_\mathrm{s}\pi D L$, hence $\Delta p_\mathrm{fr} = \dfrac{4\tau_\mathrm{s} L}{D}$.
3. We substitute $\tau_\mathrm{s} = \dfrac{f\rho v^2}{8}$ and obtain the statement.
4. In laminar flow $\Delta p_\mathrm{fr} = \dfrac{32\mu L v}{D^2}$ also holds. We equate the two and solve: $f = \dfrac{64\mu}{\rho v D} = \dfrac{64}{\mathrm{Re}}$.
5. Water in a fully rough pipe: $f$ depends only on $\varepsilon/D$, which does not change. The loss is proportional to $Q^2$ and becomes **four times as large**.
6. Laminar slurry: $\Delta p_\mathrm{fr} \propto \mu L v/D^2$, so when the flow rate doubles the loss **doubles**, as long as $\mathrm{Re} < 2100$ at the new flow rate as well.
7. Answer: the claim is not true in general. It holds for laminar flow; in a rough turbulent pipe the factor is 4, and in the intermediate turbulent region it is slightly less than 4.

### Problem 3

A solution with a density of $1000\,\mathrm{kg/m^3}$ flows into a tubular reactor (a pipe in which a chemical reaction takes place during the flow). The feed pipe with a diameter of $50\,\mathrm{mm}$ suddenly widens into the reactor tube with a diameter of $100\,\mathrm{mm}$; the velocity in the feed pipe is $3.0\,\mathrm{m/s}$ and the flow is turbulent. The pressure gauge after the expansion shows a higher pressure than before it, so a technician concludes that there is no loss. Calculate the loss and the change in pressure, and assess the conclusion.

**Rešitev:**

1. Continuity:

$$\begin{aligned}v_2 &= v_1\left(\dfrac{D_1}{D_2}\right)^2 \\ &= 3.0 \cdot \left(\dfrac{50}{100}\right)^2\,\mathrm{m/s} \\ &= 0.75\,\mathrm{m/s}\end{aligned}$$

2. Borda-Carnot loss:

$$\begin{aligned}\Delta p_\mathrm{loc} &= \dfrac{1000 \cdot (3.0 - 0.75)^2}{2}\,\mathrm{Pa} \\ &\approx 2531\,\mathrm{Pa}\end{aligned}$$

3. Without the loss the pressure would rise by $\dfrac{1000 \cdot (3.0^2 - 0.75^2)}{2}\,\mathrm{Pa} \approx 4219\,\mathrm{Pa}$, because the fluid slows down.
4. Actual rise: $p_2 - p_1 = 4219 - 2531 = 1688\,\mathrm{Pa}$.
5. Check from momentum:

$$\begin{aligned}\rho v_2(v_1 - v_2) &= 1000 \cdot 0.75 \cdot 2.25\,\mathrm{Pa} \\ &= 1687.5\,\mathrm{Pa}\end{aligned}$$

It agrees.

6. Answer: the pressure does rise by about $1.69\,\mathrm{kPa}$, and yet $2.53\,\mathrm{kPa}$ is lost. The conclusion is wrong: the loss is shown by the total pressure $p + \rho v^2/2$, not by the static pressure on the gauge.

## Drugače: Uporaba v stroki

**Economic diameter.** A wider pipe is more expensive but reduces the electricity bill. Designers of water mains and cooling circuits add up both costs over the whole service life and look for the smallest sum. For water in pumping systems the result is often a velocity of about $1$ to $2\,\mathrm{m/s}$.

**Pump control.** A partly closed valve reduces the flow rate by increasing $K$, and the surplus energy merely heats the water in eddies. A frequency converter slows the motor down instead. Because the friction power falls approximately with the third power of the flow rate, this saves a lot of energy with circulation pumps.

**Food industry.** Viscous products such as chocolate mass and syrup are pumped warm and through short, wide pipes. In laminar flow a lower viscosity directly reduces the loss and with it the load on the seals.

**Fire safety.** A hydrant network is tested at full flow. With the hydrant closed the pressure gauge shows only the hydrostatic pressure; an old pipe narrowed by deposits is revealed only by the pressure drop while water is being drawn.

## Drugače: Korak za korakom s številkami

The puzzle from the beginning, the narrower pipe: $Q = 5\,\mathrm{L/s}$, $L = 100\,\mathrm{m}$, $D = 50\,\mathrm{mm}$, water $\rho = 998\,\mathrm{kg/m^3}$, $\mu = 1.0\,\mathrm{mPa\cdot s}$, $\varepsilon = 0.05\,\mathrm{mm}$.

1. **Velocity** from the flow rate:

$$v = \dfrac{4 \cdot 0.005}{\pi \cdot 0.050^2}\,\mathrm{m/s} \approx 2.55\,\mathrm{m/s}$$

2. **Regime**: $\mathrm{Re} = \dfrac{998 \cdot 2.546 \cdot 0.050}{0.0010} \approx 1.27 \cdot 10^5$, turbulent.
3. **Friction factor**: $\varepsilon/D = 0.001$ and $f \approx 0.0219$.
4. **Loss**:

$$\Delta p_\mathrm{fr} = 0.0219 \cdot 2000 \cdot \dfrac{998 \cdot 2.546^2}{2}\,\mathrm{Pa} \approx 1.42 \cdot 10^5\,\mathrm{Pa}$$

5. **Power** for friction:

$$Q\,\Delta p_\mathrm{fr} = 0.005 \cdot 1.416 \cdot 10^5\,\mathrm{W} \approx 708\,\mathrm{W}$$

Repeat with $D = 100\,\mathrm{mm}$: the velocity is four times smaller ($0.637\,\mathrm{m/s}$), Re is half as large, $f \approx 0.0218$ is almost the same. You get $\Delta p_\mathrm{fr} \approx 4.40\,\mathrm{kPa}$ and $22\,\mathrm{W}$. The order **flow rate, velocity, Re, $f$, loss, power** suits every problem with a known flow rate.

## Drugače: Bolj natančno

**Three types of problem.** If $Q$ and $D$ are known, you calculate the loss directly. If you are looking for $Q$, you iterate with $f$ as in Problem 1. If you are looking for $D$, you guess a diameter, calculate the loss and correct the diameter; at the end you take the next larger standard diameter.

**The kinetic term.** The average of the cubes of the velocity is not equal to the cube of the average, so the exact equation contains $\alpha v^2/(2g)$. In turbulent flow $\alpha \approx 1.05$ and we leave it out; in laminar flow in a circular pipe $\alpha = 2$.

**Non-circular cross-sections.** For a duct with cross-section $A$ and wetted perimeter $O$ we take the *hydraulic diameter* $D_\mathrm{h} = 4A/O$ instead of the diameter. In turbulent flow the approximation is good; in laminar flow the number 64 changes too, for example to 96 for a wide flat channel.

**Entrance length.** The theorem requires fully developed flow. In turbulent flow this is established after a few tens of diameters, in laminar flow only after approximately $0.06\,\mathrm{Re}\,D$. In shorter pipes the loss is larger than calculated.

**Gases.** The density of a gas changes with pressure. We therefore use the equation only if the loss is small compared with the absolute pressure, as a rule of thumb up to approximately $10\,\%$; otherwise we divide the pipe into shorter sections.

## Preveri se

? Which statement about the Darcy friction factor $f$ is correct?
- In laminar flow it is larger in a rougher pipe.
~ Roughness matters in turbulent flow. In laminar flow $f = 64/\mathrm{Re}$, and there is no roughness in this formula.
- The Darcy-Weisbach equation holds only for turbulent flow, so $f$ is not defined in laminar flow.
~ The equation follows from the balance of forces and holds for both regimes. In laminar flow $f = 64/\mathrm{Re}$.
+ In the fully rough region it depends only on the relative roughness.
- It always increases with velocity, because the loss is larger at a higher velocity.
~ The loss grows because of $v^2$. $f$ itself falls with velocity or, in the fully rough region, stays constant.
> At sufficiently large Re the curves in the Moody chart level off: only $\varepsilon/D$ still counts.

? A cooling-water pipeline has a straight section with a length of $250\,\mathrm{m}$ and an inner diameter of $100\,\mathrm{mm}$. Water ($\rho = 1000\,\mathrm{kg/m^3}$) flows at a velocity of $1.5\,\mathrm{m/s}$, $f = 0.020$. What is the pressure loss in kilopascals?
= 56.25 kPa | 0.5
~ 112.5 | You forgot the half in the dynamic pressure $\rho v^2/2$.
~ 14.06 | You calculated with a quarter, as if the Fanning friction factor had been given. In this equation $f$ is the Darcy one.
~ 37.5 | You did not square the velocity.
> $\Delta p_\mathrm{fr} = 0.020 \cdot \dfrac{250}{0.100} \cdot \dfrac{1000 \cdot 1.5^2}{2}\,\mathrm{Pa} = 56\,250\,\mathrm{Pa} \approx 56\,\mathrm{kPa}$.

? A student calculates the loss for water ($\nu = 1.0 \cdot 10^{-6}\,\mathrm{m^2/s}$) with a flow rate of $2.0\,\mathrm{L/s}$ in a smooth pipe with a diameter of $40\,\mathrm{mm}$. **Step 1:** $v = 1.59\,\mathrm{m/s}$. **Step 2:** $\mathrm{Re} \approx 63\,700$. **Step 3:** $f = 64/\mathrm{Re} \approx 0.0010$. Where is the mistake?
- In step 1: the formula for the cross-section should have used the radius $40\,\mathrm{mm}$.
~ $40\,\mathrm{mm}$ is the diameter, the radius is $20\,\mathrm{mm}$. The velocity $1.59\,\mathrm{m/s}$ is correct.
- In step 2: a flow like this has $\mathrm{Re}$ below $2100$, because the pipe is smooth.
~ The smoothness of the wall does not affect Re. $\mathrm{Re} = vD/\nu$ has been calculated correctly.
+ In step 3: the flow is turbulent, so the formula $64/\mathrm{Re}$ does not hold.
- There is no mistake.
~ The resulting $f$ is almost twenty times too small. Check in which regime the formula holds.
> At $\mathrm{Re} \approx 63\,700$ Blasius or Swamee-Jain applies for a smooth pipe, which gives $f \approx 0.020$.

? The graph shows the pressure loss in two pipes. In one the fluid flows in the laminar regime, in the other it is turbulent in the fully rough region. What do you read from the graph?
:::risba graf
opis: Pressure loss in kilopascals against flow rate in litres per second. Curve A is a straight line through the points (2, 8) and (3, 12). Curve B is a parabola through the points (1, 2), (2, 8) and (3, 18). They intersect at a flow rate of 2.
x: 0 .. 4 | 1 | Q [L/s]
y: 0 .. 20 | 4 | Δp [kPa]
f: 4*x | modra | 0 .. 4
f: 2*x^2 | oranžna črtkano | 0 .. 3,1
točka: 1; 2
točka: 2; 8
točka: 3; 18
napis: 3,7; 13 | A | desno
napis: 2,8; 17,5 | B | levo
:::
- The turbulent flow is A, because it has a larger loss at a small flow rate.
~ The regime is decided by the shape, not by the height. A is a straight line, which means proportionality to $Q$, so laminar flow.
+ The turbulent flow is B: at three times the flow rate the loss becomes nine times as large.
- The turbulent flow is B: at three times the flow rate the loss becomes three times as large.
~ From the graph read $2\,\mathrm{kPa}$ at $1\,\mathrm{L/s}$ and $18\,\mathrm{kPa}$ at $3\,\mathrm{L/s}$; the ratio is 9.
> In the fully rough region $f$ is constant and $\Delta p \propto Q^2$: $18/2 = 9 = 3^2$. The straight line A corresponds to the Hagen-Poiseuille law.

? Limescale has built up in a water pipe and the inner diameter has decreased from $20\,\mathrm{mm}$ to $16\,\mathrm{mm}$. By what factor does the loss due to friction increase at the same flow rate if $f$ does not change? Round to two decimal places.
= 3.05 | 0.02
~ 1.25 | You took only $L/D$ into account. At the same flow rate the velocity increases too.
~ 1.56 | This is the ratio of the velocities. In the loss the velocity is squared, and there is also $1/D$.
~ 2.44 | This is the ratio of the squares of the velocities; you also forgot $D$ in the ratio $L/D$.
> $\Delta p_\mathrm{fr} \propto D^{-5}$, so the ratio is $(20/16)^5 = 1.25^5 \approx 3.05$. In reality it is even larger, because the deposit also increases the roughness.

<<RACUN
vrednost: 915*0.80*0.040/0.060 | 488
vrednost: 64/488*15/0.040*915*0.80^2/2/1000 | 14.4
vrednost: 4*1.2*10^-3/(pi*0.040^2) | 0.955
vrednost: 0.25/(log(0.00125/3.7+5.74/80400^0.9)/log(10))^2 | 0.0236
vrednost: (0.02363*80/0.040+9.8)*983*0.955^2/2/1000 | 25.6
vrednost: 1.2*10^-3*25600/0.60 | 51.2
vrednost: (0.0160*1000+2.3)*1.592^2/(2*9.81) | 2.36
vrednost: 0.85*1000*9.81*0.20*57.64/1000 | 96.1
vrednost: 0.85*1000*9.81*0.20*59.21/1000 | 98.7
vrednost: 0.25/(log(0.00025/3.7+5.74/486000^0.9)/log(10))^2 | 0.0160
vrednost: (0.0159*800+2.3)*1.0186^2/(2*9.81) | 0.79
vrednost: 0.316/8064^0.25*500*756/1000 | 12.6
vrednost: sqrt(156.96/(0.0208*2000+5.3)) | 1.83
vrednost: pi*0.150^2/4*1.828 | 0.0323
vrednost: (0.0203*2000+5.3)*3.656^2/(2*9.81) | 31.3
vrednost: 998*9.81*0.0646*23.3/0.70/1000 | 21.1
enako: (v1-v2)^2/2 | v2^2-v1*v2+(v1^2-v2^2)/2
vrednost: 1000*(3.0-0.75)^2/2/1000 | 2.53
vrednost: 0.0219*2000*998*2.546^2/2/1000 | 141.7
vrednost: 0.020*250/0.100*1000*1.5^2/2 | 56250
vrednost: 1000*0.75*(3.0-0.75) | 1687.5
vrednost: 1050*1.2*0.016/0.0025 | 8064
vrednost: (20/16)^5 | 3.05
>>

:::simboli
\Delta p_\mathrm{fr} | pressure loss due to friction | \Delta p_\mathrm{fr} = f\,\frac{L}{D}\,\frac{\rho v^2}{2} | Pa
\Delta p_\mathrm{loc} | local pressure loss | \Delta p_\mathrm{loc} = K\,\frac{\rho v^2}{2} | Pa
\Delta p | pressure difference that covers the losses | | Pa
f | Darcy friction factor | f = \frac{8\tau_\mathrm{s}}{\rho v^2} | – | laminar $64/\mathrm{Re}$
\tau_\mathrm{s} | shear stress at the wall | \tau_\mathrm{s} = \frac{f\rho v^2}{8} | Pa
L | length of the pipe | | m
D | inner diameter of the pipe | | m
\rho | density of the fluid | \rho = \frac{m}{V} | kg/m^3
v | average flow velocity | v = \frac{4Q}{\pi D^2} | m/s
\mu | dynamic viscosity | | Pa\,s
\nu | kinematic viscosity | \nu = \frac{\mu}{\rho} | m^2/s
\mathrm{Re} | Reynolds number | \mathrm{Re} = \frac{\rho v D}{\mu} | –
\varepsilon | roughness of the wall | | m | characteristic height of the bumps
K | local loss coefficient | K = \frac{2\Delta p_\mathrm{loc}}{\rho v^2} | –
h_\mathrm{fr} | head loss due to friction | h_\mathrm{fr} = f\,\frac{L}{D}\,\frac{v^2}{2g} | m
h_\mathrm{loss} | total head loss | h_\mathrm{loss} = \left(f\,\frac{L}{D} + \sum K\right)\frac{v^2}{2g} | m
h_\mathrm{p} | head added by the pump | | m
h_\mathrm{t} | head removed by the turbine | | m
g | gravitational acceleration | | m/s^2
Q | volumetric flow rate | Q = \frac{\pi D^2 v}{4} | m^3/s
P | power of the pump or turbine | P = \frac{\rho g Q h_\mathrm{p}}{\eta} | W
H, H_1, H_2 | total head at a point | H = \frac{p}{\rho g} + \frac{v^2}{2g} + z | m | in Problem 1 the height of the water surface
p | pressure at a point | | Pa
z | height of a point | | m
\eta | efficiency | | –
p_1, p_2 | pressure at cross-section 1 or 2 | | Pa
v_1, v_2 | velocity at cross-section 1 or 2 | | m/s
z_1, z_2 | height of point 1 or 2 | | m
A_1, A_2 | cross-section before and after the expansion, respectively | | m^2
L_\mathrm{e} | equivalent length of a local loss | L_\mathrm{e} = \frac{KD}{f} | m
:::
