---
izvirnik: eb015e4acfb1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First, a puzzle. A spider's dragline thread has a diameter of about $4\,\mathrm{\mu m}$ and breaks at a force of approximately $0.014\,\mathrm{N}$. A wire of structural steel with a diameter of $1\,\mathrm{mm}$ breaks at about $280\,\mathrm{N}$. Which material is stronger?

Most people say steel, since it withstands a force twenty thousand times greater. But the wire also has a cross-section more than sixty thousand times larger. If we divide the force by the cross-section, we get about $1100\,\mathrm{N/mm^2}$ for the spider's thread and only about $360\,\mathrm{N/mm^2}$ for the steel: per unit cross-section, spider silk is approximately three times stronger. Comparing forces was the wrong question. The right question is how much force falls on each square millimetre. This quantity is called **stress**.

Stress and its partner, **strain**, are the basic language of the strength of materials. With them you choose the diameter of the bolt that holds a bioreactor, judge whether a tendon will hold out during a run, determine the wall thickness of a pressure vessel or check a reinforced concrete column. All of this rests on three things from this lesson: Hooke's law, the tensile test diagram and the allowable stress.

## Razlaga

### What measurements show

We hang up a steel wire, attach weights to it and measure the extension. Four measurements:

| $F$ / N | $A$ / mm² | $L_0$ / m | $\Delta L$ / mm |
|---|---|---|---|
| $100$ | $1.0$ | $1.0$ | $0.50$ |
| $200$ | $1.0$ | $1.0$ | $1.0$ |
| $200$ | $2.0$ | $1.0$ | $0.50$ |
| $100$ | $1.0$ | $2.0$ | $1.0$ |

What do you notice? Twice the force gives twice the extension. Twice the cross-section halves it. A wire twice as long extends twice as much. All four rows are described by one relationship: $\Delta L$ is proportional to $F L_0/A$. Even more telling: in the rows where $F/A$ is the same (the first, third and fourth), the relative extension $\Delta L/L_0 = 0.0005$ is also the same. The material “responds” to the force per unit cross-section with a relative change in length. These are the two concepts that we now define precisely.

### Stress and strain

**Definition.** Let an internal force act on a small surface of area $A$. The **normal stress** is the component of the force perpendicular to the surface per unit area,

$$\sigma = \frac{F}{A},$$

and the **shear stress** is the component parallel to the surface, $\tau = F_t/A$. The unit is $\mathrm{Pa} = \mathrm{N/m^2}$; in engineering we use $\mathrm{MPa} = \mathrm{N/mm^2}$. In tension $\sigma > 0$, in compression $\sigma < 0$.

This expression holds for the average stress over the cross-section. The stress is uniform when the force acts through the centroid of the cross-section and we are far enough from the place where it is introduced (**Saint-Venant's principle**: at a distance of approximately one cross-section width from the point of application, the influence of how the load is introduced dies away).

**Definition.** The **strain** (relative extension) of a bar with initial length $L_0$ that extends by $\Delta L$ is

$$\varepsilon = \frac{\Delta L}{L_0}.$$

It has no unit; it is often written in per mille or per cent. The **shear strain** $\gamma$ is the change in an originally right angle (in radians).

In tension a bar not only gets longer but also thinner. The ratio of the transverse to the longitudinal strain gives **Poisson's ratio**:

$$\nu = -\frac{\varepsilon_q}{\varepsilon}.$$

For metals $\nu \approx 0.3$, for rubber almost $0.5$ (the volume hardly changes), for cork almost $0$, which is why a cork does not widen when it is pushed into a bottle.

### Hooke's law

**Law (Hooke's law for uniaxial stress).** As long as the stress is below the proportional limit of the material, stress and strain are proportional:

$$\sigma = E\,\varepsilon.$$

The constant of proportionality $E$ is the **modulus of elasticity** (Young's modulus), a material constant with the unit of stress. In shear, $\tau = G\gamma$ holds, with the **shear modulus** $G$; for an isotropic material the constants are related, $G = E/(2(1 + \nu))$.

**Derivation of the extension of a bar.** A bar with constant cross-section $A$ is loaded by an axial force $F$. From $\sigma = F/A$, $\varepsilon = \Delta L/L_0$ and $\sigma = E\varepsilon$ it follows that

$$\Delta L = \frac{F L_0}{E A}.$$

This is exactly the pattern from the measurements; they would give $E = F L_0/(A\,\Delta L) = 200\,\mathrm{GPa}$. The product $EA$ is the **axial stiffness** of the cross-section. If the force or the cross-section varies along the bar, we divide the bar into short parts $\mathrm{d}x$ and add them up: $\Delta L = \int_0^{L_0} \frac{N(x)}{E A(x)}\,\mathrm{d}x$, where $N(x)$ is the axial force in the cross-section $x$.

**Two materials in the same cross-section.** When a force $F$ is carried jointly by two rigidly connected parts made of different materials (steel in concrete, a tube with a core), the equilibrium equation $N_1 + N_2 = F$ alone does not tell us how the force is shared. Because the parts are bonded, they have the same strain $\varepsilon$; by Hooke's law $N_i = E_iA_i\,\varepsilon$, that is, $F = \varepsilon\,(E_1A_1 + E_2A_2)$. The force is shared in the ratio of the axial stiffnesses $E_iA_i$, and the ratio of the stresses is $\sigma_1/\sigma_2 = E_1/E_2$. The general procedure for such statically indeterminate cases is covered in the lesson on axial loading.

**Thermal strain.** Strain is also caused by a change in temperature, $\varepsilon_T = \alpha\,\Delta T$ ($\alpha$ is the coefficient of thermal expansion); what happens when the bar is fixed and cannot expand is covered in the lesson on axial loading.

:::premisli
You make a wire of the same steel twice as long and hang the same weight on it. Is it now closer to breaking? And what if you halve its cross-section instead?
---
The longer wire extends twice as much, but the stress $\sigma = F/A$ stays the same, so it is no closer to breaking. With half the cross-section the stress doubles and the wire is much closer to failure. For strength, stress is what counts; for extension, length matters as well.
:::

### The tensile test

We measure material properties with a **tensile test**: a standard specimen (round or flat, with thickened ends for gripping) is stretched steadily in a tensile testing machine until it fractures, while the force and the extension are measured. From these we draw the **stress–strain diagram** with the engineering stress $\sigma = F/A_0$ (divided by the initial cross-section). For structural steel it has these characteristic points:

1. **Linear region** up to the proportional limit: Hooke's law holds, the gradient is $E$.
2. **Elastic limit**: up to this point the specimen returns to its original length after unloading. For steel it is almost equal to the proportional limit.
3. **Yield strength** $R_e$: the strain increases at an almost constant force, the material deforms plastically. For materials without a distinct yield point (aluminium, high-strength steels) we use the **proof stress** $R_{p0.2}$, the stress at which $0.2\,\%$ of permanent strain remains after unloading.
4. **Strain hardening** up to the **tensile strength** $R_m$, the greatest engineering stress.
5. **Necking**: the cross-section narrows at one place, the engineering stress falls and fracture occurs.

Sketch of the diagram for structural steel:

:::risba skica
opis: Schematic stress–strain diagram for structural steel, not to scale. The horizontal axis shows the strain ε, the vertical axis the stress σ. From the origin the curve rises steeply and straight with gradient E up to the yield strength Rₑ, then runs horizontally, rises in an arc with strain hardening to the greatest value Rₘ, then falls and ends with a cross that marks fracture.
območje: -1; -0,8 .. 10; 5
puščica: 0; 0 -> 9,5; 0 | ε | pod
puščica: 0; 0 -> 0; 4,6
napis: 0,3; 4,6 | σ | desno
črta: 0; 0 -> 1; 2,35 -> 2,5; 2,35 -> 3; 2,68 -> 3,5; 2,96 -> 4; 3,19 -> 4,5; 3,37 -> 5; 3,5 -> 5,5; 3,57 -> 6; 3,6 -> 6,5; 3,57 -> 7; 3,48 -> 7,5; 3,32 -> 8; 3,1 | modra debelo
črta: 0; 2,35 -> 1; 2,35 | črtkano siva
črta: 0; 3,6 -> 6; 3,6 | črtkano siva
napis: -0,1; 2,35 | R_e | levo
napis: -0,1; 3,6 | R_m | levo
točka: 1; 2,35
točka: 6; 3,6
napis: 0,8; 1 | gradient E | desno
črta: 7,85; 2,95 -> 8,15; 3,25 | rdeča debelo
črta: 7,85; 3,25 -> 8,15; 2,95 | rdeča debelo
napis: 8,3; 3,1 | fracture | desno
:::

After fracture we also measure two more quantities on the specimen: the **elongation after fracture** $A = (L_u - L_0)/L_0$ (the symbol comes from the standard; do not confuse it with the cross-section) and the **reduction of area** $Z = (A_0 - A_u)/A_0$; both measure **ductility**, the capacity for plastic deformation (toughness is something else: the energy that the material absorbs up to fracture). Ductile materials (steel, aluminium) yield noticeably before fracture and “give a warning”; brittle ones (grey cast iron, glass, concrete in tension) fracture with almost no plastic deformation.

Approximate values:

| material | $E$ / GPa | $R_e$ / MPa | $R_m$ / MPa |
|---|---|---|---|
| S235 steel | $210$ | $235$ | $360$ |
| Al alloy | $70$ | $160$ | $215$ |
| bone | $17$ | – | $130$ |
| tendon | $1.2$ | – | $100$ |

For aluminium, the $R_e$ column gives the proof stress $R_{p0.2}$; bone (cortical bone in tension) and tendon have no distinct yield point: the diagram is slightly curved from the start and fracture occurs without necking.

:::premisli
A steel bar and an aluminium bar of equal dimensions carry the same force. Which has the greater stress, which extends more, and why?
---
The stress $\sigma = F/A$ is the same in both, because the force and the cross-section are the same. Aluminium has an $E$ three times smaller, so at the same stress its strain is three times larger and the aluminium bar extends three times as much.
:::

### Allowable stress

A structure must not reach the yield strength (for brittle materials, the tensile strength); in addition, the loads, dimensions and material properties are uncertain. We therefore compare the stress with the **allowable stress**:

$$\sigma_{allow} = \frac{R_e}{n} \ \text{(ductile materials)}, \qquad \sigma_{allow} = \frac{R_m}{n} \ \text{(brittle materials)},$$

where $n > 1$ is the **safety factor**. For brittle materials we choose a larger factor, because they give no warning. In axial loading there are two typical tasks:

- **checking**: calculate $\sigma = F/A$ and verify that $|\sigma| \leq \sigma_{allow}$;
- **sizing**: choose a cross-section $A \geq F/\sigma_{allow}$ and round it up to a standard size.

Slender bars in compression must also be checked for buckling, which can occur at a stress far lower than $R_e$; this is covered in a separate lesson.

## Rešeni primeri

### Example 1 (easier)

The Achilles tendon has a cross-section of about $70\,\mathrm{mm^2}$ and (including the transition to the muscle) a length of $0.20\,\mathrm{m}$. During running it is subjected to a force of about $3500\,\mathrm{N}$, which is approximately five times the runner's weight. The modulus of elasticity of the tendon is $1.2\,\mathrm{GPa}$, its tensile strength about $100\,\mathrm{MPa}$. What are the stress, the strain and the extension, and what is the safety factor with respect to the strength?

**Podatki:** $A = 70\,\mathrm{mm^2}$, $L_0 = 0.20\,\mathrm{m}$, $F = 3500\,\mathrm{N}$, $E = 1.2\,\mathrm{GPa} = 1200\,\mathrm{MPa}$, $R_m = 100\,\mathrm{MPa}$
**Iščemo:** $\sigma$, $\varepsilon$, $\Delta L$, $n = R_m/\sigma$

:::formula
$\sigma = \dfrac{F}{A}$, $\varepsilon = \dfrac{\sigma}{E}$, $\Delta L = \varepsilon L_0$
:::

**Rešitev:**

1. The stress in $\mathrm{N/mm^2}$, because the cross-section is in $\mathrm{mm^2}$: $\sigma = 3500/70\,\mathrm{MPa} = 50\,\mathrm{MPa}$.
2. The strain from Hooke's law (the units cancel): $\varepsilon = 50/1200 \approx 0.0417$, that is, about $4.2\,\%$.
3. Extension: $\Delta L = 0.0417 \cdot 200\,\mathrm{mm} \approx 8.3\,\mathrm{mm}$.
4. Safety with respect to the strength: $n = 100/50 = 2.0$.
5. Answer: the stress is $50\,\mathrm{MPa}$, the strain about $4\,\%$, the tendon extends by approximately $8\,\mathrm{mm}$, and the stress is half the tensile strength. This extension is not a loss: like a spring, the tendon stores energy and returns it at push-off.

### Example 2

In a biotechnology plant a bioreactor with a mass of $3200\,\mathrm{kg}$ (including its contents) hangs on a single round tension rod made of S235 steel ($R_e = 235\,\mathrm{MPa}$, $E = 210\,\mathrm{GPa}$), which is $2.5\,\mathrm{m}$ long. The safety factor with respect to the yield strength should be $1.5$. Find the smallest rod diameter, choose a whole number of millimetres and calculate the extension of the chosen rod. $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $m = 3200\,\mathrm{kg}$, $g = 9.81\,\mathrm{m/s^2}$, $R_e = 235\,\mathrm{MPa}$, $E = 210\,\mathrm{GPa} = 210\,000\,\mathrm{MPa}$, $L_0 = 2.5\,\mathrm{m}$, $n = 1.5$
**Iščemo:** $d_{min}$, the chosen $d$, $\Delta L$

:::formula
$\sigma_{allow} = \dfrac{R_e}{n}$, $A \geq \dfrac{F}{\sigma_{allow}}$, $A = \dfrac{\pi d^2}{4}$, $\Delta L = \dfrac{F L_0}{E A}$
:::

**Rešitev:**

1. The force in the rod is the weight of the reactor: $F = 3200 \cdot 9.81\,\mathrm{N} = 31\,392\,\mathrm{N}$.
2. Allowable stress: $\sigma_{allow} = 235/1.5\,\mathrm{MPa} \approx 156.7\,\mathrm{MPa}$.
3. Required cross-section: $A \geq 31\,392/156.7\,\mathrm{mm^2} \approx 200.4\,\mathrm{mm^2}$.
4. Diameter: $d \geq \sqrt{4 \cdot 200.4/\pi}\,\mathrm{mm} \approx 15.97\,\mathrm{mm}$; we choose $d = 16\,\mathrm{mm}$ with $A = \pi \cdot 16^2/4\,\mathrm{mm^2} \approx 201.1\,\mathrm{mm^2}$.
5. Check: $\sigma = 31\,392/201.1\,\mathrm{MPa} \approx 156.1\,\mathrm{MPa} \leq 156.7\,\mathrm{MPa}$. ✓
6. Extension: $\Delta L = \sigma L_0/E = 156.1 \cdot 2500/210\,000\,\mathrm{mm} \approx 1.86\,\mathrm{mm}$.
7. Answer: a rod with a diameter of at least $16\,\mathrm{mm}$ is needed; under full load it extends by approximately $1.9\,\mathrm{mm}$, which must be taken into account in the pipe connections to the reactor.

### Example 3 (harder)

A stepped bar is fixed at the top. The upper part is steel ($A_1 = 400\,\mathrm{mm^2}$, $L_1 = 1.5\,\mathrm{m}$, $E_1 = 210\,\mathrm{GPa}$, $R_{e1} = 235\,\mathrm{MPa}$), the lower part is made of an aluminium alloy with a circular cross-section ($A_2 = 300\,\mathrm{mm^2}$, $L_2 = 1.0\,\mathrm{m}$, $E_2 = 70\,\mathrm{GPa}$, $R_{p0.2} = 160\,\mathrm{MPa}$, $\nu_2 = 0.33$). At the junction of the two parts a force of $20\,\mathrm{kN}$ acts downwards, and at the lower end $30\,\mathrm{kN}$ acts downwards. Find the stresses in both parts, check them with a safety factor of $1.5$, and calculate the total extension and the change in diameter of the lower part.

**Podatki:** $A_1 = 400\,\mathrm{mm^2}$, $L_1 = 1500\,\mathrm{mm}$, $E_1 = 210\,000\,\mathrm{MPa}$, $R_{e1} = 235\,\mathrm{MPa}$; $A_2 = 300\,\mathrm{mm^2}$, $L_2 = 1000\,\mathrm{mm}$, $E_2 = 70\,000\,\mathrm{MPa}$, $R_{p0.2} = 160\,\mathrm{MPa}$, $\nu_2 = 0.33$; $F_1 = 20\,\mathrm{kN}$ at the junction, $F_2 = 30\,\mathrm{kN}$ at the end; $n = 1.5$
**Iščemo:** $N_1$, $N_2$, $\sigma_1$, $\sigma_2$, the check, $\Delta L$, $\Delta d_2$

:::formula
axial force from the equilibrium of the lower part cut off by the section; $\sigma_i = \dfrac{N_i}{A_i}$; $\Delta L = \sum_i \dfrac{N_i L_i}{E_i A_i}$; $\varepsilon_q = -\nu\,\varepsilon$, $\Delta d = \varepsilon_q d$
:::

**Rešitev:**

1. Axial force in the lower part: we cut through it and consider the lower piece; only $F_2$ acts on it, so $N_2 = 30\,\mathrm{kN}$ (tension).
2. Axial force in the upper part: the piece below the cut carries both forces, $N_1 = 20 + 30 = 50\,\mathrm{kN}$.
3. Stresses: $\sigma_1 = 50\,000/400\,\mathrm{MPa} = 125\,\mathrm{MPa}$, $\sigma_2 = 30\,000/300\,\mathrm{MPa} = 100\,\mathrm{MPa}$.
4. Check: for steel $\sigma_{allow} = 235/1.5 \approx 156.7\,\mathrm{MPa} \geq 125\,\mathrm{MPa}$ ✓; for aluminium $\sigma_{allow} = 160/1.5 \approx 106.7\,\mathrm{MPa} \geq 100\,\mathrm{MPa}$ ✓. The aluminium part is closer to the limit, although it has the smaller stress.
5. Extensions of the parts: $\Delta L_1 = 125 \cdot 1500/210\,000\,\mathrm{mm} \approx 0.893\,\mathrm{mm}$, $\Delta L_2 = 100 \cdot 1000/70\,000\,\mathrm{mm} \approx 1.429\,\mathrm{mm}$.
6. Total extension: $\Delta L \approx 0.893 + 1.429 = 2.322\,\mathrm{mm}$. The shorter aluminium part contributes more, because its $E$ is three times smaller.
7. Diameter of the lower part: $d_2 = \sqrt{4 \cdot 300/\pi}\,\mathrm{mm} \approx 19.54\,\mathrm{mm}$. Longitudinal strain $\varepsilon_2 = 100/70\,000 \approx 1.429 \cdot 10^{-3}$, transverse strain $\varepsilon_q = -0.33 \cdot 1.429 \cdot 10^{-3} \approx -4.71 \cdot 10^{-4}$.
8. $\Delta d_2 = -4.71 \cdot 10^{-4} \cdot 19.54\,\mathrm{mm} \approx -9.2 \cdot 10^{-3}\,\mathrm{mm}$.
9. Answer: $\sigma_1 = 125\,\mathrm{MPa}$, $\sigma_2 = 100\,\mathrm{MPa}$, both parts are adequate; the bar extends by approximately $2.32\,\mathrm{mm}$, and the diameter of the lower part decreases by about $9\,\mathrm{\mu m}$.

### Example 4: your turn

When you stand on one leg, the femur carries a compressive force of about $2.5\,\mathrm{kN}$. The cross-section of cortical bone at the middle of the femur is about $370\,\mathrm{mm^2}$, the modulus of elasticity is $17\,\mathrm{GPa}$, and the section of bone considered is $0.40\,\mathrm{m}$ long. By how much does this section shorten?

**Podatki:** $F = 2.5\,\mathrm{kN}$ (compression), $A = 370\,\mathrm{mm^2}$, $E = 17\,\mathrm{GPa} = 17\,000\,\mathrm{MPa}$, $L_0 = 0.40\,\mathrm{m}$
**Iščemo:** $\sigma$, $\varepsilon$, $\Delta L$

:::formula
$\sigma = \dfrac{F}{A}$, $\varepsilon = \dfrac{\sigma}{E}$, $\Delta L = \varepsilon L_0$
:::

**Rešitev:**

1. Stress: $\sigma = -2500/370\,\mathrm{MPa} \approx -6.76\,\mathrm{MPa}$ (compression).
2. Your turn: calculate the strain and the shortening, and compare the stress with the compressive strength of bone (about $190\,\mathrm{MPa}$).

:::premisli
What are $\varepsilon$ and $\Delta L$, and how far is the bone from failure?
---
$\varepsilon = -2500/(370 \cdot 17\,000) \approx -3.97 \cdot 10^{-4}$, $\Delta L \approx -3.97 \cdot 10^{-4} \cdot 400\,\mathrm{mm} \approx -0.16\,\mathrm{mm}$. The stress is about $28$ times smaller than the compressive strength; for standing, bone is greatly oversized, because it must also withstand impacts, bending and fatigue.
:::

## Pogoste napake

- **Mixing up units.** $1\,\mathrm{MPa} = 1\,\mathrm{N/mm^2}$, not $\mathrm{N/m^2}$. A force in $\mathrm{N}$ divided by a cross-section in $\mathrm{mm^2}$ gives $\mathrm{MPa}$; if you convert the cross-section to $\mathrm{m^2}$, you get $\mathrm{Pa}$. The most common mistake is a factor of $10^6$.
- **“A longer bar is weaker.”** In axial loading the stress $F/A$ does not depend on length; length affects only the extension (and, in compression, buckling).
- **Hooke's law above the yield strength.** $\sigma = E\varepsilon$ holds only in the linear region. You cannot calculate stresses above $R_e$ from $E\varepsilon$, nor strains after yielding from $\sigma/E$.
- **Allowable stress from the tensile strength for a ductile material.** For steel the criterion is the yield strength: $R_m/n$ would give too large a $\sigma_{allow}$, and the bar would yield permanently even below the allowable load.
- **Diameter instead of radius.** $A = \pi d^2/4 = \pi r^2$. If in $\pi d^2$ you forget to divide by $4$, the cross-section is four times too large and the stress four times too small.

## Povzetek

- Normal stress $\sigma = F/A$, shear stress $\tau = F_t/A$; unit $\mathrm{MPa} = \mathrm{N/mm^2}$.
- Strain $\varepsilon = \Delta L/L_0$; transverse strain $\varepsilon_q = -\nu\varepsilon$.
- Hooke's law $\sigma = E\varepsilon$ (and $\tau = G\gamma$) holds up to the proportional limit; the extension of a bar is $\Delta L = FL_0/(EA)$.
- Thermal strain: $\varepsilon_T = \alpha\,\Delta T$.
- The tensile test gives $E$, $R_e$ (or $R_{p0.2}$), $R_m$, the elongation after fracture and the reduction of area.
- Allowable stress $\sigma_{allow} = R_e/n$ (ductile) or $R_m/n$ (brittle); checking $|\sigma| \leq \sigma_{allow}$, sizing $A \geq F/\sigma_{allow}$.

## Za izpit

You must be able to state:

- the definitions of normal and shear stress, strain and Poisson's ratio, with units;
- Hooke's law with its condition of validity and the derivation of $\Delta L = FL_0/(EA)$;
- how the tensile test is carried out, the characteristic points of the $\sigma$–$\varepsilon$ diagram, and the difference between a ductile and a brittle material;
- how to calculate $E$, $R_e$, $R_m$, the elongation after fracture and the reduction of area from tensile test measurements;
- the definition of allowable stress, and why the criterion is $R_e$ for steel but $R_m$ for brittle materials;
- how a force is shared between two bonded materials (equal strain, ratio of the stiffnesses $E_iA_i$).

### Task 1

A round steel specimen has an initial diameter of $d_0 = 10.0\,\mathrm{mm}$ and a gauge length of $L_0 = 50.0\,\mathrm{mm}$. At a force of $10.0\,\mathrm{kN}$ (still in the linear region) the extension of the gauge length is $0.0303\,\mathrm{mm}$. The material yields distinctly at a force of $F_e = 18.5\,\mathrm{kN}$, and the greatest force during the test is $F_m = 28.3\,\mathrm{kN}$. After fracture the gauge length is $L_u = 63.5\,\mathrm{mm}$ and the smallest diameter at the fracture is $d_u = 6.2\,\mathrm{mm}$. (a) Find $E$, $R_e$, $R_m$, the elongation after fracture $A$ and the reduction of area $Z$. (b) Is the material ductile? (c) With a safety factor of $1.5$, size a round tension rod made of this steel for a force of $50\,\mathrm{kN}$ (round the diameter to a whole millimetre).

**Rešitev:**

1. Initial cross-section: $A_0 = \pi \cdot 10.0^2/4\,\mathrm{mm^2} \approx 78.54\,\mathrm{mm^2}$.
2. (a) Linear region: $\sigma = 10\,000/78.54\,\mathrm{MPa} \approx 127.3\,\mathrm{MPa}$, $\varepsilon = 0.0303/50.0 \approx 6.06 \cdot 10^{-4}$, so $E = \sigma/\varepsilon \approx 127.3/6.06 \cdot 10^{-4}\,\mathrm{MPa} \approx 210\,000\,\mathrm{MPa} = 210\,\mathrm{GPa}$.
3. Yield strength and tensile strength (engineering stresses, divided by $A_0$): $R_e = 18\,500/78.54 \approx 235.5\,\mathrm{MPa}$, $R_m = 28\,300/78.54 \approx 360.3\,\mathrm{MPa}$.
4. Elongation after fracture: $A = (63.5 - 50.0)/50.0 = 0.27$, that is, $27\,\%$ (here $A$ is the standard symbol for the elongation, not the cross-section).
5. Reduction of area: $A_u = \pi \cdot 6.2^2/4\,\mathrm{mm^2} \approx 30.19\,\mathrm{mm^2}$, $Z = (78.54 - 30.19)/78.54 \approx 0.616$, that is, about $62\,\%$.
6. (b) A large elongation and a large reduction of area mean pronounced plastic deformation before fracture: the material is ductile (the values correspond to S235 structural steel).
7. (c) For a ductile material the criterion is the yield strength: $\sigma_{allow} = 235.5/1.5\,\mathrm{MPa} \approx 157\,\mathrm{MPa}$.
8. Required cross-section: $A \geq 50\,000/157\,\mathrm{mm^2} \approx 318.5\,\mathrm{mm^2}$, diameter $d \geq \sqrt{4 \cdot 318.5/\pi}\,\mathrm{mm} \approx 20.14\,\mathrm{mm}$; we choose $d = 21\,\mathrm{mm}$ ($20\,\mathrm{mm}$ would be too little).
9. Answer: $E \approx 210\,\mathrm{GPa}$, $R_e \approx 236\,\mathrm{MPa}$, $R_m \approx 360\,\mathrm{MPa}$, $A = 27\,\%$, $Z \approx 62\,\%$; the material is ductile; the tension rod should have a diameter of $21\,\mathrm{mm}$.

### Task 2

Describe and sketch the stress–strain diagram for structural steel and for a brittle material (e.g. grey cast iron). Give precise definitions of the proportional limit, the yield strength $R_e$, the proof stress $R_{p0.2}$ and the tensile strength $R_m$. Explain why the engineering stress falls after $R_m$ is reached, although the material does not become weaker. Justify why the allowable stress is calculated from $R_e$ for steel but from $R_m$ for brittle materials, and why the safety factor is larger for brittle materials.

**Rešitev:**

1. Steel: a straight line up to the proportional limit (gradient $E$); at $R_e$ a horizontal part (yielding at an almost constant stress); then strain hardening up to the peak $R_m$; then a fall to fracture because of necking. Brittle material: almost a straight line up to fracture, with no yielding or necking, fracture at $R_m$ and a small strain (below about $1\,\%$).
2. The proportional limit is the greatest stress up to which $\sigma = E\varepsilon$ holds. $R_e$ is the stress at which the strain increases without an increase in force. $R_{p0.2}$ is the stress at which $0.2\,\%$ of permanent strain remains after unloading (for materials without a distinct yield point). $R_m = F_m/A_0$ is the greatest engineering stress.
3. After $R_m$ the plastic deformation concentrates at one place, where the cross-section narrows rapidly (the neck). The force carried by the narrowed cross-section falls, and since the engineering stress $F/A_0$ is divided by the initial cross-section, it falls too. The true stress $F/A$ at the narrowed place keeps rising until fracture.
4. Steel: permanent deformation above $R_e$ already means failure (the element is permanently bent or extended), even though it does not yet fracture; hence the criterion is $R_e$. A brittle material does not yield: the first failure is fracture, hence the criterion is $R_m$.
5. A brittle material does not “warn” us by plastic deformation, while defects (pores, cracks) greatly reduce its strength and cause a large scatter. The safety factor for brittle materials is therefore larger (e.g. $3$ to $4$ instead of $1.5$).

### Task 3

A reinforced concrete column with a square cross-section $300\,\mathrm{mm} \times 300\,\mathrm{mm}$ has four steel bars with a diameter of $20\,\mathrm{mm}$. The column carries an axial compressive force of $1200\,\mathrm{kN}$. $E_b = 30\,\mathrm{GPa}$ (concrete), $E_s = 200\,\mathrm{GPa}$ (steel). What are the stresses in the concrete and the steel, and what fraction of the force does the steel carry?

**Rešitev:**

1. The problem is statically indeterminate: one equilibrium equation $N_b + N_s = F$ and two unknowns. We add the compatibility condition: the concrete and the steel are bonded, so they have the same strain $\varepsilon$.
2. Cross-sections: $A_s = 4 \cdot \pi \cdot 20^2/4\,\mathrm{mm^2} \approx 1257\,\mathrm{mm^2}$, $A_b = 90\,000 - 1257 \approx 88\,743\,\mathrm{mm^2}$.
3. Using Hooke's law: $F = \varepsilon\,(E_bA_b + E_sA_s)$.
4. $E_bA_b + E_sA_s \approx 30\,000 \cdot 88\,743 + 200\,000 \cdot 1257\,\mathrm{N} \approx 2.914 \cdot 10^9\,\mathrm{N}$.
5. $\varepsilon = 1.2 \cdot 10^6/2.914 \cdot 10^9 \approx 4.12 \cdot 10^{-4}$ (shortening).
6. Stresses: $\sigma_b = E_b\varepsilon \approx 30\,000 \cdot 4.12 \cdot 10^{-4}\,\mathrm{MPa} \approx 12.4\,\mathrm{MPa}$, $\sigma_s = E_s\varepsilon \approx 200\,000 \cdot 4.12 \cdot 10^{-4}\,\mathrm{MPa} \approx 82.4\,\mathrm{MPa}$ (both compressive).
7. Force in the steel: $N_s \approx 82.4 \cdot 1257\,\mathrm{N} \approx 103.5\,\mathrm{kN}$, that is, about $8.6\,\%$ of the force, although steel makes up only $1.4\,\%$ of the cross-section.
8. Answer: the concrete is under a compressive stress of about $12.4\,\mathrm{MPa}$, the steel about $82.4\,\mathrm{MPa}$; the steel carries approximately $104\,\mathrm{kN}$ or $8.6\,\%$ of the force. The ratio of the stresses is the ratio of the moduli, $E_s/E_b \approx 6.7$.

## Drugače: Korak za korakom s številkami

A steel wire with a diameter of $2.0\,\mathrm{mm}$ and a length of $3.0\,\mathrm{m}$ carries $500\,\mathrm{N}$; $E = 210\,\mathrm{GPa}$, $R_e = 235\,\mathrm{MPa}$.

1. **Cross-section in mm²:** $A = \pi \cdot 2.0^2/4\,\mathrm{mm^2} \approx 3.14\,\mathrm{mm^2}$.
2. **Stress in MPa:** $\sigma = 500/3.14\,\mathrm{MPa} \approx 159\,\mathrm{MPa}$.
3. **Are we in the linear region?** $159 < 235$, yes; Hooke's law holds.
4. **Strain:** $\varepsilon = 159/210\,000 \approx 7.6 \cdot 10^{-4}$, that is, $0.76\,‰$.
5. **Extension in mm:** $\Delta L = 7.6 \cdot 10^{-4} \cdot 3000\,\mathrm{mm} \approx 2.3\,\mathrm{mm}$.
6. **Safety:** $n = 235/159 \approx 1.48$; with $1.5$ required, the wire is slightly too weak, and we would choose a larger diameter.

## Drugače: Bolj natančno

**True and engineering stress.** The engineering stress divides the force by the initial cross-section $A_0$. The true stress divides it by the current cross-section $A$, and the true (logarithmic) strain is $\varepsilon_t = \ln(L/L_0)$. Because volume is conserved in plastic deformation, $\sigma_t = \sigma(1 + \varepsilon)$ and $\varepsilon_t = \ln(1 + \varepsilon)$ hold until necking begins. The true stress increases right up to fracture; the fall in the engineering diagram is a consequence of the narrowing, not of the material “weakening”.

**The stress tensor.** In general, the stress at a point is not a single vector: a different stress acts on each small surface through the point. It is described by a symmetric $3 \times 3$ matrix (the stress tensor) with three normal and three shear components. Hooke's law for an isotropic material relates the six stress components to the six strain components through two constants, $E$ and $\nu$. The uniaxial law $\sigma = E\varepsilon$ is a special case.

**Limit states instead of allowable stress.** Modern standards for structural design (the Eurocodes) use partial factors instead of a single safety factor: loads are increased (e.g. permanent ones by $1.35$, variable ones by $1.5$) and the strength of the material is reduced (e.g. steel by $\gamma_{M0} = 1.0$, concrete by $1.5$). The idea is the same as with the allowable stress, but the uncertainties of the load and of the material are kept separate.

**Biological tissues.** Tendons and ligaments have a J-shaped diagram: at first the wavy collagen fibres straighten out and the tissue is soft, then it becomes almost linear. For tissues $E$ is therefore given for the linear part, and their strength depends on the loading rate (viscoelasticity).

## Drugače: Uporaba v stroki

**Material inspection.** Every batch of structural steel comes with an inspection certificate that lists $R_e$, $R_m$ and the elongation $A$ measured in a tensile test. The designer compares them with the requirements of the standard for the chosen steel grade (e.g. S235: $R_e \geq 235\,\mathrm{MPa}$). The tests are carried out on tensile testing machines following a standardised procedure (specimen shape, loading rate), so that results from different laboratories are comparable.

**Sizing.** Tension rods, bolts, lift ropes and hangers have prescribed safety factors: those for ropes of passenger lifts are much larger than for steel structures, because wear and shocks cannot be predicted precisely. For bolts, the strength class (e.g. $8.8$) refers directly to the tensile test: the first number means $R_m \approx 800\,\mathrm{MPa}$, and the product of the two numbers times ten gives the yield strength, about $640\,\mathrm{MPa}$.

**Inspections and operational safety.** In regular inspections of lifting equipment, hangers and tension rods in plants, the remaining diameters are measured and permanent extensions are looked for: corrosion reduces the cross-section and increases the stress (see the last question in Check yourself), while a permanent extension means that the yield strength was exceeded and the element must be replaced. This is why a ductile element, which yields visibly before fracture, is considered safer than a brittle one.

**Construction practice.** On a construction site, a tensile test of reinforcing bars checks whether the steel supplied is suitable; concrete, on the other hand, is tested by compressing cubes or cylinders, because in tension it is brittle and its tensile strength is generally neglected in calculations.

## Preveri se

? Which statement about the stress–strain diagram of structural steel is correct?
- The tensile strength $R_m$ is the stress at which the specimen fractures.
~ Fracture occurs after necking, when the engineering stress is already falling. $R_m$ is the greatest engineering stress, not the stress at fracture.
+ The gradient of the linear part is the modulus of elasticity $E$.
- Above the yield strength $\sigma = E\varepsilon$ still holds, only with a smaller $E$.
~ Above the yield strength the material deforms plastically; Hooke's law does not hold there, and the deformation does not disappear after unloading.
> In the linear region $\sigma = E\varepsilon$, so the gradient of the line is $E$. $R_m$ is the peak of the diagram, and fracture follows at a lower engineering stress.

? A steel wire with a diameter of $2.0\,\mathrm{mm}$ carries $500\,\mathrm{N}$. What is the stress?
- approximately $40\,\mathrm{MPa}$
~ You calculated the cross-section as $\pi d^2$ without dividing by $4$; the cross-section was four times too large.
+ approximately $159\,\mathrm{MPa}$
- approximately $159\,\mathrm{Pa}$
~ A force in $\mathrm{N}$ divided by a cross-section in $\mathrm{mm^2}$ gives $\mathrm{N/mm^2} = \mathrm{MPa}$, not $\mathrm{Pa}$.
> $A = \pi \cdot 2.0^2/4 \approx 3.14\,\mathrm{mm^2}$, $\sigma = 500/3.14 \approx 159\,\mathrm{N/mm^2} = 159\,\mathrm{MPa}$.

? Where is the mistake in this solution? “A bar with a cross-section of $200\,\mathrm{mm^2}$ carries $40\,\mathrm{kN}$. (1) $A = 200\,\mathrm{mm^2} = 2 \cdot 10^{-4}\,\mathrm{m^2}$. (2) $\sigma = 40\,000/2 \cdot 10^{-4}\,\mathrm{Pa} = 2 \cdot 10^{8}\,\mathrm{Pa}$. (3) So $\sigma = 2000\,\mathrm{MPa}$, and the bar will break.”
- in step 1
~ $200\,\mathrm{mm^2} = 200 \cdot 10^{-6}\,\mathrm{m^2} = 2 \cdot 10^{-4}\,\mathrm{m^2}$; the conversion is correct.
- in step 2
~ $40\,000/(2 \cdot 10^{-4}) = 2 \cdot 10^8$; the calculation is correct.
+ in step 3
> $2 \cdot 10^8\,\mathrm{Pa} = 200\,\mathrm{MPa}$, not $2000\,\mathrm{MPa}$ ($1\,\mathrm{MPa} = 10^6\,\mathrm{Pa}$). Quicker: $40\,000\,\mathrm{N}/200\,\mathrm{mm^2} = 200\,\mathrm{MPa}$.

? An aluminium bar ($E = 70\,\mathrm{GPa}$), $2.0\,\mathrm{m}$ long, extends by $1.0\,\mathrm{mm}$ under load. What is the stress in it?
+ $35\,\mathrm{MPa}$
- $350\,\mathrm{MPa}$
~ You took the length in centimetres ($200$) but the extension in millimetres; both lengths must be in the same unit.
- $0.035\,\mathrm{MPa}$
~ You inserted the modulus in $\mathrm{GPa}$ ($70$) instead of in $\mathrm{MPa}$ ($70\,000$), but wrote the result in $\mathrm{MPa}$.
> $\varepsilon = 1.0/2000 = 5.0 \cdot 10^{-4}$, $\sigma = E\varepsilon = 70\,000 \cdot 5.0 \cdot 10^{-4}\,\mathrm{MPa} = 35\,\mathrm{MPa}$.

? A steel tension rod had a diameter of $16\,\mathrm{mm}$. After years in a damp room, corrosion has thinned it to $14\,\mathrm{mm}$. By how much has the stress increased under the same load?
- by about $14\,\%$
~ You compared the diameters ($16/14 \approx 1.14$). Stress is inversely proportional to the cross-section, which is proportional to the square of the diameter.
+ by about $31\,\%$
- it does not change, because the load has not changed
~ The force is the same but the cross-section is smaller; the stress $F/A$ therefore increases.
> $\sigma_2/\sigma_1 = A_1/A_2 = (16/14)^2 \approx 1.31$. A rod that was at the limit of the allowable stress is now above it, which is why we measure the remaining diameters during inspections.

:::simboli
\sigma | normal stress | \sigma = \frac{F}{A} | MPa | positive in tension
\tau | shear stress | \tau = \frac{F_t}{A} | MPa
F | axial force | | N
F_t | force parallel to the surface | | N
A | cross-section (area) | A = \frac{\pi d^2}{4} | mm^2 | for a circular cross-section
\varepsilon | strain | \varepsilon = \frac{\Delta L}{L_0} | –
\Delta L | extension | \Delta L = \frac{F L_0}{E A} | mm
L_0 | initial length | | mm
\varepsilon_q | transverse strain | \varepsilon_q = -\nu\,\varepsilon | –
\nu | Poisson's ratio | \nu = -\frac{\varepsilon_q}{\varepsilon} | – | about 0.3 for metals
\nu_2 | Poisson's ratio of the lower part | | –
E | modulus of elasticity | \sigma = E\,\varepsilon | GPa
G | shear modulus | G = \frac{E}{2(1 + \nu)} | GPa
\gamma | shear strain | \tau = G\gamma | rad
N | axial force in the cross-section (a function of the position $x$) | | N
x | position of the cross-section along the bar | | m
\varepsilon_T | thermal strain | \varepsilon_T = \alpha\,\Delta T | –
\alpha | coefficient of thermal expansion | | K^{-1}
\Delta T | change in temperature | | K
R_e | yield strength | | MPa
R_m | tensile strength | | MPa
\sigma_{allow} | allowable stress | \sigma_{allow} = \frac{R_e}{n} | MPa
n | safety factor | | –
d | diameter | | mm
m | mass | | kg
g | gravitational acceleration | | m/s^2
N_i | axial force in the i-th part | | N
\sigma_i | stress in the i-th part | \sigma_i = \frac{N_i}{A_i} | MPa
A_i | cross-section of the i-th part | | mm^2
L_i | length of the i-th part | | mm
E_i | modulus of elasticity of the i-th part | | MPa
i | number of the part of the bar | | –
\Delta d | change in diameter | \Delta d = \varepsilon_q d | mm
:::
