---
izvirnik: e3611c1682b6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A cyclist with a mass of $60\,\mathrm{kg}$ stands on the pedal and presses on it with a force of about $600\,\mathrm{N}$. The crank is $17\,\mathrm{cm}$ long, so the pedal axle receives a torque of $600\,\mathrm{N} \cdot 0.17\,\mathrm{m} = 102\,\mathrm{N\,m}$. The axle does not break and hardly twists. How thick does it have to be for this?

The same question is tackled by engineers building a Mars rover. The motor of each wheel drives it through a shaft with a torque of about $150\,\mathrm{N\,m}$. Every gram launched into space costs money, so the shaft must not be thicker than necessary. But it must not break either, since there is no mechanic on Mars.

A shaft loaded by a torque about its own axis is in **torsion** (twisting). You will calculate the greatest shear stress in a circular shaft and the angle through which the shaft twists. Drive shafts, screwdriver shanks and torsion springs are calculated in the same way.

## Razlaga

In axial loading we pull a bar along its axis. In torsion we turn it about its axis: one end is held by a wheel or a fixed support, and at the other end a motor acts with a **torque** $T$ (measured in $\mathrm{N\,m}$). We build the new idea from the differences from axial loading, which you already know.

**Difference 1: the type of deformation.** Draw a grid of small squares on the surface of the shaft. In tension a square gets longer. In torsion it tilts sideways into a rhombus: its upper edge shifts sideways relative to the lower one. This is the **shear strain** $\gamma$, the angle by which the originally right angle tilts (in radians). With it goes the **shear stress** $\tau$, a force per unit area that acts *in the plane* of the cross-section. Hooke's law for shear is $\tau = G\gamma$, where $G$ is the **shear modulus** (steel $80\,\mathrm{GPa}$, titanium about $44\,\mathrm{GPa}$, aluminium about $26\,\mathrm{GPa}$). It holds up to the proportional limit in shear; for an isotropic material $G = \frac{E}{2(1 + \nu)}$, where $\nu$ is Poisson's ratio.

**Difference 2: how the stress is distributed.** In tension every fibre carries the same stress $\sigma = F/A$. Not so in torsion. A line that you draw along the shaft twists into a helix. If the end of the shaft turns through an angle $\varphi$, a point at a distance $\rho$ from the axis moves along an arc $\rho\varphi$. A point on the axis does not move at all. This displacement is spread over the whole length $L$, so the tilt of the square is the arc divided by the length:

$$\gamma = \frac{\rho\,\varphi}{L}, \qquad \tau = G\,\frac{\rho\,\varphi}{L}$$

The stress grows **linearly from zero on the axis to its greatest value at the surface**.

**Assumptions.** The shaft is straight, with a constant solid or annular circular cross-section, the material is homogeneous, isotropic and linearly elastic, and the torque acts about the axis. The cross-sections remain plane and circular, and the radii in them remain straight and only rotate. This is exactly what we used above for $\gamma = \rho\varphi/L$.

**Theorem.** If, under these assumptions, a shaft of length $L$ transmits a constant torque $T$, then $\tau(\rho) = \frac{T\rho}{J}$ and $\varphi = \frac{TL}{GJ}$, where $J = \int_A \rho^2\,\mathrm{d}A$ is the polar second moment of area of the cross-section (its meaning is explained in difference 3).

*Proof.* The stress $\tau = G\rho\varphi/L$ on a small area $\mathrm{d}A$ gives a torque $\tau\rho\,\mathrm{d}A$ about the axis. Equilibrium of a part of the shaft: $T = \int_A \tau\rho\,\mathrm{d}A = \frac{G\varphi}{L}\int_A \rho^2\,\mathrm{d}A = \frac{G\varphi}{L} J$. Hence $\varphi = \frac{TL}{GJ}$; substituting this into $\tau = G\rho\varphi/L$ gives $\tau = \frac{T\rho}{J}$. $\square$

:::premisli
In a steel shaft of radius $10\,\mathrm{mm}$ the stress at the surface is $\tau = 90\,\mathrm{MPa}$. We would like to drill out the core up to a radius of $5\,\mathrm{mm}$. What is the greatest shear stress in the material we remove? Where would a crack start to form in an overload?
---
$45\,\mathrm{MPa}$, because $\tau$ is proportional to $\rho$ and $5\,\mathrm{mm}$ is half the radius. A crack starts at the surface, where the stress is greatest.
:::

**Difference 3: what measures the “thickness” of the cross-section.** In tension what matters is the area $A$. In torsion a piece of area $\mathrm{d}A$ at a distance $\rho$ carries a stress proportional to $\rho$ and has a lever arm $\rho$, so what counts is $\rho^2\,\mathrm{d}A$. The sum is the **polar second moment of area** $J$. For a solid circle of diameter $d$ and for a tube with outer diameter $D$ and inner diameter $d$:

$$J = \frac{\pi d^4}{32}, \qquad J_{\text{tube}} = \frac{\pi (D^4 - d^4)}{32}$$

*Derivation.* A ring of radius $\rho$ and thickness $\mathrm{d}\rho$ has $\mathrm{d}A = 2\pi\rho\,\mathrm{d}\rho$, so for a solid circle of radius $r = d/2$: $J = \int_0^{r} 2\pi\rho^3\,\mathrm{d}\rho = \frac{\pi r^4}{2} = \frac{\pi d^4}{32}$. For a tube we integrate from $d/2$ to $D/2$.

From bending you know $I = \pi d^4/64$. For a circle $J = 2I$, because $\rho^2 = y^2 + z^2$ and therefore $J = I_y + I_z$.

Comparison of the two types of loading:

| | Axial loading | Torsion |
|---|---|---|
| load | force $F$ | torque $T$ |
| stress | $\sigma = F/A$, uniform | $\tau = T\rho/J$, linear |
| strain | $\varepsilon$ | $\gamma$ |
| modulus | $E$ | $G$ |
| stiffness | $EA$ | $GJ$ |
| change of shape | $\Delta L = \dfrac{FL}{EA}$ | $\varphi = \dfrac{TL}{GJ}$ |

The greatest stress is at the surface ($\rho = d/2$):

$$\tau_{\max} = \frac{T\,d/2}{J} = \frac{16\,T}{\pi d^3}$$

We obtain the angle of twist $\varphi$ in **radians**. We convert it to degrees with $180^\circ/\pi$. For a tube $\tau_{\max} = \frac{T\,D/2}{J_{\text{tube}}}$. The quotient of $J$ and the radius of the outer surface is called the **polar section modulus**: $W_\mathrm{p} = J/(d/2)$ for a solid shaft and $W_\mathrm{p} = J_{\text{tube}}/(D/2)$ for a tube. Then $\tau_{\max} = T/W_\mathrm{p}$.

**Sizing.** A shaft must satisfy the **strength condition** $\tau_{\max} \le \tau_\mathrm{allow}$ and often also the **stiffness condition** $\varphi/L \le \theta_\mathrm{allow}$ (the allowable twist per metre, e.g. $0.25^\circ/\mathrm{m}$ for drive shafts). The torque is often not given directly but through the power $P$ and the rotational frequency $n$: from $P = T\omega$ and $\omega = 2\pi n$ it follows that $T = \frac{P}{2\pi n}$.

**A statically indeterminate shaft.** If a shaft is fixed at both ends and the torque $T$ acts in between, at distances $a$ and $b$ from the supports, equilibrium gives only $T_A + T_B = T$. The second equation comes from compatibility: the cross-section where $T$ acts has a single angle of twist, so $\frac{T_A a}{GJ} = \frac{T_B b}{GJ}$. It follows that $T_A = \frac{Tb}{a + b}$ and $T_B = \frac{Ta}{a + b}$: the nearer support takes the larger share.

:::premisli
You double the diameter of a shaft while the torque stays the same. By what factor do $\tau_{\max}$ and $\varphi$ decrease? Compare this with a bar in tension whose diameter you double.
---
$\tau_{\max} \propto 1/d^3$ becomes eight times smaller, $\varphi \propto 1/d^4$ sixteen times smaller. In tension $\sigma$ and $\Delta L$ become only four times smaller, because $A \propto d^2$. In torsion the diameter is a much more powerful lever.
:::

Something else follows from the linear distribution: material near the axis carries a small stress and contributes almost nothing to $J$. That is why shafts in spacecraft are often hollow. The formulas hold only for circular cross-sections and in the elastic region.

On a surface element, equal shear stresses also act in the longitudinal planes (**complementary shear stresses**). In the directions at $45^\circ$ to the axis the principal stresses are therefore $\sigma_{1{,}2} = \pm\tau$: a brittle material cracks along a helix at $45^\circ$ because of tension, a ductile one breaks across the cross-section because of shear.

## Rešeni primeri

### Example 1: a rover wheel shaft

A solid steel shaft that drives a rover wheel has a diameter of $20\,\mathrm{mm}$ and transmits a torque of $150\,\mathrm{N\,m}$. What is the greatest shear stress? What is the stress $5\,\mathrm{mm}$ from the axis?

**Podatki:** $T = 150\,\mathrm{N\,m} = 150\,000\,\mathrm{N\,mm}$, $d = 20\,\mathrm{mm}$, $\rho = 5\,\mathrm{mm}$
**Iščemo:** $\tau_{\max}$, and $\tau$ at $\rho = 5\,\mathrm{mm}$

:::formula
$\tau_{\max} = \dfrac{16\,T}{\pi d^3}$, $\quad \tau(\rho) = \tau_{\max}\,\dfrac{\rho}{d/2}$
:::

**Rešitev:**

1. We convert the torque to $\mathrm{N\,mm}$ so that we get the stress in $\mathrm{N/mm^2} = \mathrm{MPa}$.
2. $\tau_{\max} = \dfrac{16 \cdot 150\,000\,\mathrm{N\,mm}}{\pi \cdot (20\,\mathrm{mm})^3} \approx 95.5\,\mathrm{MPa}$.
3. The point $5\,\mathrm{mm}$ from the axis lies at half the radius, so $\tau \approx 95.5\,\mathrm{MPa} / 2 \approx 47.7\,\mathrm{MPa}$ (using the unrounded stress).
4. Answer: at the surface $\tau_{\max} \approx 95.5\,\mathrm{MPa}$, and at half the radius about $47.7\,\mathrm{MPa}$.

### Example 2: how much the shaft twists

The same shaft is $300\,\mathrm{mm}$ long between the motor and the wheel. By how many degrees does the wheel turn relative to the motor when the shaft transmits $150\,\mathrm{N\,m}$?

**Podatki:** $T = 150\,000\,\mathrm{N\,mm}$, $L = 300\,\mathrm{mm}$, $d = 20\,\mathrm{mm}$, $G = 80\,000\,\mathrm{MPa}$
**Iščemo:** the angle of twist $\varphi$

:::formula
$J = \dfrac{\pi d^4}{32}$, $\quad \varphi = \dfrac{TL}{GJ}$
:::

**Rešitev:**

1. $J = \dfrac{\pi \cdot (20\,\mathrm{mm})^4}{32} \approx 15\,708\,\mathrm{mm^4}$.
2. Torsional stiffness: $GJ \approx 80\,000\,\mathrm{MPa} \cdot 15\,708\,\mathrm{mm^4} \approx 1.257 \cdot 10^9\,\mathrm{N\,mm^2}$.
3. $\varphi = \dfrac{150\,000\,\mathrm{N\,mm} \cdot 300\,\mathrm{mm}}{1.257 \cdot 10^9\,\mathrm{N\,mm^2}} \approx 0.0358\,\mathrm{rad}$.
4. In degrees: $0.0358 \cdot 180^\circ / \pi \approx 2.05^\circ$.
5. Answer: the wheel lags behind the motor by approximately $2^\circ$.

### Example 3: a hollow shaft is lighter and stronger

The engineers replace the solid shaft from Examples 1 and 2 with a hollow steel tube with an outer diameter of $24\,\mathrm{mm}$ and an inner diameter of $18\,\mathrm{mm}$. The torque is still $150\,\mathrm{N\,m}$. Is the tube lighter? What is the greatest shear stress in it? Then the reverse: what is the smallest outer diameter of a tube with a diameter ratio of $d/D = 0.75$ that has the same $\tau_{\max}$ as the solid shaft, and how much lighter is this tube?

**Podatki:** $D = 24\,\mathrm{mm}$, $d = 18\,\mathrm{mm}$, $T = 150\,000\,\mathrm{N\,mm}$; solid shaft: $d_0 = 20\,\mathrm{mm}$, $\tau_{\max,0} \approx 95.5\,\mathrm{MPa}$; for the second part $k = d/D = 0.75$
**Iščemo:** the ratio of the masses (for the same length and material), $\tau_{\max}$ in the tube, and $D$ of the second tube and its mass ratio

:::formula
$A = \dfrac{\pi (D^2 - d^2)}{4}$, $\quad J = \dfrac{\pi (D^4 - d^4)}{32}$, $\quad \tau_{\max} = \dfrac{T\,D/2}{J} = \dfrac{16\,T}{\pi D^3 (1 - k^4)}$
:::

**Rešitev:**

1. The mass is proportional to the cross-sectional area. Ratio: $\dfrac{D^2 - d^2}{d_0^2} = \dfrac{576 - 324}{400} = 0.63$.
2. So the tube has only $63\,\%$ of the mass of the solid shaft; it is $37\,\%$ lighter.
3. $J = \dfrac{\pi \cdot (331\,776 - 104\,976)\,\mathrm{mm^4}}{32} \approx 22\,266\,\mathrm{mm^4}$, more than for the solid shaft ($15\,708\,\mathrm{mm^4}$).
4. Stress at the outer surface: $\tau_{\max} = \dfrac{150\,000\,\mathrm{N\,mm} \cdot 12\,\mathrm{mm}}{22\,266\,\mathrm{mm^4}} \approx 80.8\,\mathrm{MPa}$.
5. The reverse question: the same $\tau_{\max}$ with the same $T$ requires the same $W_\mathrm{p}$, that is, $D^3(1 - k^4) = d_0^3$. With $1 - 0.75^4 = 0.6836$ we get $D = 20\,\mathrm{mm}/\sqrt[3]{0.6836} \approx 22.7\,\mathrm{mm}$ and an inner diameter of $0.75 \cdot 22.7 \approx 17.0\,\mathrm{mm}$.
6. Mass ratio: $\dfrac{D^2(1 - k^2)}{d_0^2} = \dfrac{22.7^2 \cdot 0.4375}{400} \approx 0.564$.
7. Answer: the first tube is $37\,\%$ lighter, and the greatest stress falls from $95.5$ to approximately $80.8\,\mathrm{MPa}$. A tube with $D \approx 22.7\,\mathrm{mm}$ and $d \approx 17.0\,\mathrm{mm}$ is as strong as the solid shaft and about $44\,\%$ lighter. We have moved the material to where it carries the most.

### Example 4: your turn

A drill bit that drills rock samples on Mars is driven by a solid titanium shaft. It transmits a torque of $40\,\mathrm{N\,m}$, and the allowable shear stress is $60\,\mathrm{MPa}$. What is the smallest diameter the shaft must have?

**Podatki:** $T = 40\,\mathrm{N\,m} = 40\,000\,\mathrm{N\,mm}$, $\tau_{\text{allow}} = 60\,\mathrm{MPa}$
**Iščemo:** the smallest diameter $d$

:::formula
$\tau_{\max} = \dfrac{16\,T}{\pi d^3} \le \tau_{\text{allow}}$ $\;\Rightarrow\;$ $d \ge \sqrt[3]{\dfrac{16\,T}{\pi\,\tau_{\text{allow}}}}$
:::

**Rešitev:**

1. The unknown is the diameter, so we rearrange the equation for $\tau_{\max}$: $d^3 = \dfrac{16\,T}{\pi\,\tau_{\text{allow}}}$.
2. Substitute: $d^3 = \dfrac{16 \cdot 40\,000\,\mathrm{N\,mm}}{\pi \cdot 60\,\mathrm{N/mm^2}}$. Calculate it yourself, then check:

:::premisli
What is $d^3$ and what is $d$?
---
$d^3 \approx 3395\,\mathrm{mm^3}$, so $d \ge \sqrt[3]{3395}\,\mathrm{mm} \approx 15.03\,\mathrm{mm}$; we choose $16\,\mathrm{mm}$ ($15\,\mathrm{mm}$ would be slightly too little). The material ($G$) does not appear in the strength calculation; it affects only the angle of twist.
:::

## Pogoste napake

- **“The stress is the same over the cross-section, as in tension.”** In torsion it is zero on the axis and grows linearly towards the surface. So $\tau = T/A$ does not hold; the correct formula is $\tau = T\rho/J$.
- **An angle in degrees in the formula.** $\varphi = TL/(GJ)$ and $\gamma = \rho\varphi/L$ require radians. First multiply an angle measured in degrees by $\pi/180^\circ$.
- **Confusing $J$ and $I$.** From bending you know $I = \pi d^4/64$. Torsion requires the polar $J = \pi d^4/32 = 2I$. Anyone who uses $I$ gets twice the correct stress and twist.
- **Radius instead of diameter.** In $\tau_{\max} = 16T/(\pi d^3)$, $d$ is the diameter. Anyone who inserts the radius gets a stress eight times too large. In $\tau = T\rho/J$, however, $\rho$ is the distance from the axis, which at the surface is $d/2$.
- **$E$ instead of $G$.** For shear, the shear modulus is what counts. Steel has $E = 200\,\mathrm{GPa}$ but $G = 80\,\mathrm{GPa}$; with $E$ you get a twist $2.5$ times too small.

## Povzetek

- Torsion: a torque $T$ about the axis of the shaft. It produces shear stresses $\tau$ and shear strains $\gamma$, $\tau = G\gamma$.
- In a circular shaft $\tau = T\rho/J$ grows linearly from $0$ on the axis to $\tau_{\max} = \dfrac{16T}{\pi d^3}$ at the surface.
- Polar second moment of area: $J = \pi d^4/32$ (solid circle), $J = \pi(D^4 - d^4)/32$ (tube); $J = 2I$.
- Angle of twist in radians: $\varphi = \dfrac{TL}{GJ}$, analogous to $\Delta L = \dfrac{FL}{EA}$.
- $\tau_{\max} \propto 1/d^3$, $\varphi \propto 1/d^4$. For the same mass, a hollow shaft can carry more.
- Calculate in $\mathrm{N\,mm}$, $\mathrm{mm}$, $\mathrm{MPa}$; steel $G = 80\,\mathrm{GPa}$.

## Za izpit

You must be able to state:

- the assumptions of the torsion of a circular shaft (plane and circular cross-sections, straight radii, linearly elastic homogeneous material) and Hooke's law for shear $\tau = G\gamma$;
- the derivation of $\gamma = \rho\varphi/L$, $\tau = T\rho/J$ and $\varphi = TL/(GJ)$ from the equilibrium of torques;
- the derivation of $J = \pi d^4/32$ for a circle and $J = \pi(D^4 - d^4)/32$ for a tube, and the relation $J = 2I$;
- the strength and stiffness conditions, and $T = P/(2\pi n)$;
- how to solve a shaft fixed at both ends (equilibrium + compatibility of the angles of twist) and why a brittle shaft cracks at $45^\circ$.

### Task 1

A solid steel shaft ($G = 80\,\mathrm{GPa}$) with a diameter of $40\,\mathrm{mm}$ and a length of $1.2\,\mathrm{m}$ is rigidly fixed at both ends. At a distance $a = 0.4\,\mathrm{m}$ from the left-hand support A a torque $T = 1.2\,\mathrm{kN\,m}$ acts on it. (a) Calculate the reaction torques at the supports. (b) Check the strength condition with $\tau_\mathrm{allow} = 60\,\mathrm{MPa}$ and find the smallest diameter required. (c) By how many degrees does the cross-section where the torque acts turn (for $d = 40\,\mathrm{mm}$)?

**Rešitev:**

1. Equilibrium: $T_A + T_B = T = 1200\,\mathrm{N\,m}$; one equation for two unknowns, so the shaft is statically indeterminate.
2. Compatibility: the angle of twist of cross-section C is the same whether calculated from the left or from the right: $T_A a = T_B b$ with $b = 0.8\,\mathrm{m}$.
3. $T_A = \frac{Tb}{L} = \frac{1200 \cdot 0.8}{1.2} = 800\,\mathrm{N\,m}$, $T_B = 400\,\mathrm{N\,m}$.
4. (b) The greatest torque is in the shorter part: $\tau_{\max} = \dfrac{16 \cdot 800\,000\,\mathrm{N\,mm}}{\pi \cdot (40\,\mathrm{mm})^3} \approx 63.7\,\mathrm{MPa} > 60\,\mathrm{MPa}$, so the condition is not satisfied.
5. Smallest diameter: $d^3 \ge \dfrac{16 \cdot 800\,000}{\pi \cdot 60}\,\mathrm{mm^3} \approx 67\,906\,\mathrm{mm^3}$, $d \ge 40.8\,\mathrm{mm}$; we choose $41\,\mathrm{mm}$ (changing $d$ does not change the reactions, because $GJ$ cancels).
6. (c) $J = \dfrac{\pi \cdot 40^4}{32} \approx 251\,327\,\mathrm{mm^4}$, $GJ \approx 2.011 \cdot 10^{10}\,\mathrm{N\,mm^2}$.
7. $\varphi_C = \dfrac{T_A a}{GJ} = \dfrac{800\,000 \cdot 400}{2.011 \cdot 10^{10}} \approx 0.0159\,\mathrm{rad} \approx 0.91^\circ$; a check from the right: $\frac{400\,000 \cdot 800}{2.011 \cdot 10^{10}}$ gives the same.
8. Answer: $T_A = 800\,\mathrm{N\,m}$, $T_B = 400\,\mathrm{N\,m}$; at $40\,\mathrm{mm}$ we have $\tau_{\max} \approx 63.7\,\mathrm{MPa}$, which is too much, so a diameter of at least $40.8\,\mathrm{mm}$ is needed; cross-section C turns by about $0.91^\circ$.

### Task 2

State the assumptions of the torsion of a circular shaft and derive $\tau = T\rho/J$ and $\varphi = TL/(GJ)$. Derive $J$ for a tube. Explain, with justification, whether a hollow shaft with $d/D = 0.8$ can carry a larger torque than a solid shaft of the same material with the same mass and length, and by what factor.

**Rešitev:**

1. Assumptions: circular cross-section, cross-sections remain plane and circular, radii remain straight, homogeneous isotropic linearly elastic material, torque about the axis.
2. A point at a distance $\rho$ turns along an arc $\rho\varphi$, spread over the length $L$: $\gamma = \rho\varphi/L$, and by Hooke's law $\tau = G\rho\varphi/L$.
3. Equilibrium: $T = \int_A \tau\rho\,\mathrm{d}A = \frac{G\varphi}{L} J$, so $\varphi = \frac{TL}{GJ}$ and $\tau = \frac{T\rho}{J}$.
4. Tube: $J = \int_{d/2}^{D/2} 2\pi\rho^3\,\mathrm{d}\rho = \frac{\pi}{2}\Big[\big(\tfrac{D}{2}\big)^4 - \big(\tfrac{d}{2}\big)^4\Big] = \frac{\pi (D^4 - d^4)}{32}$.
5. Equal mass means equal area: $D^2(1 - 0.8^2) = d_0^2$, so $D = d_0/0.6 \approx 1.667\,d_0$.
6. The torque carried at $\tau_\mathrm{allow}$ is $T = \tau_\mathrm{allow} W_\mathrm{p}$, $W_\mathrm{p} = \frac{\pi D^3(1 - k^4)}{16}$ with $k = 0.8$, and for a solid shaft $\frac{\pi d_0^3}{16}$. Ratio: $\frac{D^3(1 - 0.8^4)}{d_0^3} = 4.630 \cdot 0.5904 \approx 2.73$.
7. Answer: yes, a hollow shaft of the same mass can carry a torque about $2.7$ times larger, because the material has been moved away from the axis to where it carries the most stress. The limit is local buckling of walls that are too thin.

## Drugače: Na sliki

Imagine a shaft as a bundle of thin tubes placed one inside another, like the annual rings in a tree trunk.

| Distance from the axis | Arc on twisting | Tilt $\gamma$ | $\tau$ |
|---|---|---|---|
| $0$ (axis) | $0$ | $0$ | $0$ |
| $r/2$ | $r\varphi/2$ | $\gamma_{\max}/2$ | $\tau_{\max}/2$ |
| $r$ (surface) | $r\varphi$ | $\gamma_{\max}$ | $\tau_{\max}$ |

When you turn the end of the shaft through an angle $\varphi$, all the tubes turn through the same angle. But the outer tube has to travel along a longer arc, so its surface tilts the most and is the most highly stressed. The inner tubes hardly tilt at all.

A line that was drawn along the shaft winds into a helix after twisting. The angle between the helix and the axis is $\gamma$ at the surface. With a shaft twice as long, the end turns twice as much under the same torque, but the tilt $\gamma$ stays the same.

## Drugače: Uporaba v stroki

- **Mixers and pumps.** The motor of a reactor stirrer with a power of $5.5\,\mathrm{kW}$ at $150\,\mathrm{min^{-1}}$ loads the shaft with $T = P/(2\pi n) \approx 350\,\mathrm{N\,m}$. The shaft is sized with a margin, because the keyway causes a stress concentration and repeated starts cause fatigue.
- **Safety valve springs.** The wire of a helical spring is loaded mainly in torsion, $\tau \approx \frac{8FD_\mathrm{v}}{\pi d^3}$ ($D_\mathrm{v}$ is the mean diameter of the spring), with a correction factor for curvature. The spring determines the pressure at which the valve opens.
- **Measuring torque.** Strain gauges glued to a shaft at $\pm 45^\circ$ measure the principal strains; from these we obtain $\gamma$ and the torque. This is how torque-measuring shafts on test rigs work.
- **Investigating fractures.** A ductile shaft that has failed in torsion has a smooth transverse fracture; a brittle one (cast iron) cracks along a helix at $45^\circ$, like chalk twisted between your fingers. In an accident investigation the shape of the fracture shows whether the cause was a torque overload or fatigue.

## Drugače: Bolj natančno

Assumptions: cross-sections remain plane and circular, radii remain straight, the material is elastic and homogeneous. Then $\gamma(\rho) = \rho\,\varphi/L$ and $\tau(\rho) = G\rho\,\varphi/L$. Equilibrium between the external torque and the internal stresses:

$$T = \int_A \tau\,\rho\,\mathrm{d}A = \frac{G\varphi}{L}\int_A \rho^2\,\mathrm{d}A = \frac{G\varphi}{L}\,J$$

Hence $\varphi = TL/(GJ)$, and by substituting into $\tau$ we get $\tau = T\rho/J$. For a circle with $\mathrm{d}A = 2\pi\rho\,\mathrm{d}\rho$ we have $J = \int_0^{r} 2\pi\rho^3\,\mathrm{d}\rho = \pi r^4/2 = \pi d^4/32$. Since $\rho^2 = y^2 + z^2$, $J = I_y + I_z = 2I$ holds.

For non-circular shapes (a rectangle, an I-section) the cross-sections no longer remain plane but warp, and these formulas do not hold. For a shaft with varying torque or diameter we add up the twist of the individual parts: $\varphi = \sum_i T_i L_i/(G_i J_i)$.

## Preveri se

? Why are shafts in spacecraft often hollow?
- Because in a hollow shaft the stress is uniform over the cross-section.
~ In a tube too the stress grows with $\rho$; the only difference is that the part with low stress is missing.
+ Because material near the axis carries a small stress and contributes little to $J$, so we can remove it with little loss of strength.
- Because a hollow shaft with the same outer diameter is stronger than a solid one.
~ With the same outer diameter a tube has a smaller $J$ and is weaker (for $d/D = 0.75$ by about $32\,\%$). The advantage lies in the ratio of strength to mass.
> The contribution to $J$ is proportional to $\rho^2$, so the core carries almost nothing yet weighs a lot.

? Which distribution of shear stress along the radius corresponds to a solid circular shaft in torsion?
- $\rho = 0,\ r/2,\ r$: $\tau = 60,\ 60,\ 60\,\mathrm{MPa}$
~ A uniform stress applies to axial loading. In torsion a point on the axis does not deform.
+ $\rho = 0,\ r/2,\ r$: $\tau = 0,\ 30,\ 60\,\mathrm{MPa}$
- $\rho = 0,\ r/2,\ r$: $\tau = 60,\ 30,\ 0\,\mathrm{MPa}$
~ It is the other way round: the surface, which travels along the longest arc, deforms the most, and the axis not at all.
> $\tau = T\rho/J$ is proportional to the distance from the axis: $0$ on the axis, greatest at the surface.

? We double both the length and the diameter of a shaft, and the torque stays the same. How does the angle of twist $\varphi$ change?
- It stays the same, because the twos cancel.
~ Length and diameter do not have equally strong effects: $\varphi \propto L/d^4$, not $L/d$.
- It becomes sixteen times smaller.
~ That is only the effect of the diameter. A shaft twice as long twists twice as much under the same torque.
- It becomes half as large.
~ You would get this from $\varphi \propto L/d^2$, as in $\Delta L = FL/(EA)$. In torsion what counts is $J \propto d^4$.
+ It becomes eight times smaller.
> $\varphi = TL/(GJ) \propto L/d^4$: $2/2^4 = 1/8$.

? A steel shaft ($G = 80\,\mathrm{GPa}$) with $J = 2.0 \cdot 10^{-8}\,\mathrm{m^4}$ and a length of $0.4\,\mathrm{m}$ twists by $1.72^\circ$. What torque does it transmit?
- Approximately $6880\,\mathrm{N\,m}$
~ Here the angle was inserted in degrees. The formula requires radians: $1.72^\circ \approx 0.030\,\mathrm{rad}$.
- Approximately $19\,\mathrm{N\,m}$
~ Here the length was multiplied instead of divided. A longer shaft twists more under the same torque, so $T = GJ\varphi/L$.
+ Approximately $120\,\mathrm{N\,m}$
> $\varphi = 1.72^\circ \cdot \pi/180^\circ \approx 0.030\,\mathrm{rad}$, $T = \dfrac{GJ\varphi}{L} = \dfrac{80 \cdot 10^9 \cdot 2.0 \cdot 10^{-8} \cdot 0.030}{0.4}\,\mathrm{N\,m} \approx 120\,\mathrm{N\,m}$.

? On a spacewalk, an astronaut tightens a bolt with a tool that has a solid steel shank with a diameter of $10\,\mathrm{mm}$. The torque is $20\,\mathrm{N\,m}$. What is the greatest shear stress in the shank?
- Approximately $815\,\mathrm{MPa}$
~ You get this if in $16T/(\pi d^3)$ you insert the radius $5\,\mathrm{mm}$ instead of the diameter.
- Approximately $204\,\mathrm{MPa}$
~ Here $I = \pi d^4/64$ from bending was used instead of the polar $J = \pi d^4/32$.
+ Approximately $102\,\mathrm{MPa}$
- Approximately $0.25\,\mathrm{MPa}$
~ This is $T/A$, as in tension. Torque is not a force and the stress is not uniform.
> $\tau_{\max} = \dfrac{16 \cdot 20\,000\,\mathrm{N\,mm}}{\pi \cdot (10\,\mathrm{mm})^3} \approx 102\,\mathrm{MPa}$. Weightlessness does not change the torque: the shank is stressed by the astronaut's hand, not by weight.

:::simboli
\gamma | shear strain | \gamma = \frac{\rho\,\varphi}{L} | rad |
\rho | distance from the axis of the shaft | | m | at the circumference ρ = d/2
\varphi | angle of twist of the shaft | \varphi = \dfrac{TL}{GJ} | rad |
L | length of the shaft | | m |
\tau | shear stress | \tau = G\,\frac{\rho\,\varphi}{L} | Pa | proportional to ρ
G | shear modulus | | Pa | steel 80 GPa
J | polar second moment of area of the cross-section | J = \int_A \rho^2\,\mathrm{d}A | m^4 | for a solid circle J = πd⁴/32 = 2I
d | diameter of the shaft (for a tube, the inner diameter) | | m | for sizing d ≥ ∛(16T/(π τ_allow))
J_{\text{tube}} | polar second moment of area of the tube | J_{\text{tube}} = \frac{\pi (D^4 - d^4)}{32} | m^4 |
D | outer diameter of the tube | | m |
\tau_{\max} | greatest shear stress (at the circumference) | \tau_{\max} = \frac{T\,d/2}{J} = \frac{16\,T}{\pi d^3} | Pa | for a tube τ_max = T·(D/2)/J
T | torque | | N m | in the examples in N mm
A | cross-sectional area | | m^2 | for a tube A = π(D² − d²)/4
\tau_{\text{allow}} | allowable shear stress | | Pa | in the examples in MPa
W_\mathrm{p} | polar section modulus | W_\mathrm{p} = \frac{J}{d/2} | m^3 | τ_max = T/W_p; for a tube W_p = J/(D/2)
P | power | P = T\omega | W |
n | rotational frequency | | s^{-1} | T = P/(2πn)
k | ratio of the inner to the outer diameter of the tube | k = \frac{d}{D} | – |
:::
