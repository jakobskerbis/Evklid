---
izvirnik: ddbd407152c3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A ceramic kitchen knife is harder than any steel one and stays sharp for years. But if it falls on tiles, it chips or snaps, while a steel knife bends at most. A concrete column carries a building, but a concrete beam without steel bars cracks under even a small load when the span is large. On the surface this is about a kitchen and a building site; in fact it is about the same structure: a material that withstands compression very well, but is destroyed in tension by even a tiny crack.

The first part of the lesson explains why a ceramic is like this: what its structure is and why a crack in it does not stop. The second part shows the solution that engineers use everywhere, from concrete to aircraft wings: the **composite**, in which another material takes over what the first cannot do. The properties of a composite can be calculated from data on its constituents, which is everyday work in choosing materials.

## Razlaga

**1. The picture first: a ceramic crystal.** Imagine a plane in a crystal of magnesium oxide, MgO:

:::risba skica
opis: A plane of an MgO crystal: three rows of five ions. In every row and every column a large O²⁻ ion and a small Mg²⁺ ion alternate (first row O, Mg, O, Mg, O; second Mg, O, Mg, O, Mg; third like the first). In the plane, every ion has four ions of opposite charge as its nearest neighbours; ions with the same charge do not touch.
območje: -0,9; -0,9 .. 4,9; 2,9
krog: 0; 2 | 0,66 | modra ozadje
krog: 2; 2 | 0,66 | modra ozadje
krog: 4; 2 | 0,66 | modra ozadje
krog: 1; 1 | 0,66 | modra ozadje
krog: 3; 1 | 0,66 | modra ozadje
krog: 0; 0 | 0,66 | modra ozadje
krog: 2; 0 | 0,66 | modra ozadje
krog: 4; 0 | 0,66 | modra ozadje
krog: 1; 2 | 0,34 | oranžna polno
krog: 3; 2 | 0,34 | oranžna polno
krog: 0; 1 | 0,34 | oranžna polno
krog: 2; 1 | 0,34 | oranžna polno
krog: 4; 1 | 0,34 | oranžna polno
krog: 1; 0 | 0,34 | oranžna polno
krog: 3; 0 | 0,34 | oranžna polno
napis: 0; 2 | O | sredina
napis: 2; 2 | O | sredina
napis: 4; 2 | O | sredina
napis: 1; 1 | O | sredina
napis: 3; 1 | O | sredina
napis: 0; 0 | O | sredina
napis: 2; 0 | O | sredina
napis: 4; 0 | O | sredina
napis: 1; 2 | Mg | sredina
napis: 3; 2 | Mg | sredina
napis: 0; 1 | Mg | sredina
napis: 2; 1 | Mg | sredina
napis: 4; 1 | Mg | sredina
napis: 1; 0 | Mg | sredina
napis: 3; 0 | Mg | sredina
podnapis: A plane of an MgO crystal: the large circles are O²⁻ ions, the small ones Mg²⁺ ions
:::

Every Mg²⁺ ion has as neighbours four O²⁻ ions in the plane plus one above and one below it, six in total. Ions with the same charge never touch. If we tried to shift one row by one ion to the right, for a moment $\mathrm{Mg^{2+}}$ would end up next to $\mathrm{Mg^{2+}}$ and $\mathrm{O^{2-}}$ next to $\mathrm{O^{2-}}$; the repulsion is enormous. This is the essence of brittleness.

**Definition.** **Ceramics** are inorganic non-metallic materials, usually compounds of metals with non-metals (oxides, carbides, nitrides, silicates), with **ionic** and **covalent** bonds. Examples: $\mathrm{Al_2O_3}$ (corundum), $\mathrm{ZrO_2}$, SiC, $\mathrm{Si_3N_4}$, porcelain, glass, concrete.

**2. How the ions are arranged.** Two rules apply in an ionic ceramic:

- **electrical neutrality:** the composition is such that the charges cancel out ($\mathrm{MgO}$, $\mathrm{Al_2O_3}$, $\mathrm{ZrO_2}$);
- **the radius ratio** of the cation and the anion, $\frac{r_\mathrm{K}}{r_\mathrm{A}}$, determines the **coordination number** (the number of nearest anions around a cation). The cation must “fill” the space between the anions, otherwise the structure is not stable.

Approximate limits:

- $0.225$ to $0.414$: coordination number $4$ (tetrahedron),
- $0.414$ to $0.732$: coordination number $6$ (octahedron, as in NaCl),
- $0.732$ to $1$: coordination number $8$ (cube, as in CsCl).

In **silicates** the basic unit is the $\mathrm{SiO_4^{4-}}$ tetrahedron: a silicon ion in the middle, four oxygen ions at the vertices. The tetrahedra link through shared oxygen ions into chains, layers (clay minerals, e.g. kaolinite, and mica) or a three-dimensional network (quartz, feldspars). Glass is the same network without long-range order.

*Hiter preizkus:* why does $\mathrm{Al_2O_3}$ have exactly this formula? (Two $\mathrm{Al^{3+}}$ ions give $+6$, three $\mathrm{O^{2-}}$ give $-6$.)

**3. Why a ceramic is brittle.** In a metal, plastic deformation happens by the slip of **dislocations**; the metallic bond is not directional and does not separate charges, so slip does not cost much. In an ionic ceramic, slip brings ions of the same charge together (the picture above), and in a covalent one (SiC, diamond) it would have to break directional bonds. There are therefore very few slip systems, and at room temperature dislocations hardly move.

Consequence: a ceramic deforms only elastically up to fracture. Every crack, pore or grain of impurity is a place where stress concentrates instead of being “spread out” by plastic deformation.

:::risba skica
opis: A ceramic plate in tension. The stress sigma pulls it up and down (arrows). A sharp crack of length a extends horizontally into the plate from the left edge; the stress concentrates at its tip.
območje: -1,6; -1,3 .. 6; 5,3
pravokotnik: 0; 0 .. 4; 4 | siva ozadje
lik: 0; 2,12 -> 1,5; 2 -> 0; 1,88 | rdeča polno
puščica: 2; 4 -> 2; 5 | σ | desno
puščica: 2; 0 -> 2; -1 | σ | desno
črta: 0; 1,4 -> 1,5; 1,4 | siva
črta: 0; 1,3 -> 0; 1,5 | siva
črta: 1,5; 1,3 -> 1,5; 1,5 | siva
napis: 0,75; 1,4 | a | pod
točka: 1,5; 2 | crack tip | nad | rdeča
podnapis: A crack of length a in a plate loaded with tensile stress σ
:::

At the tip of a crack of length $a$ with tip radius $\rho$ the stress is approximately $\sigma_\mathrm{max} = 2\sigma\sqrt{a/\rho}$, which for a sharp crack is many times greater than the average. The engineering measure of resistance is the **fracture toughness** $K_\mathrm{Ic}$:

$$K_\mathrm{Ic} = Y\sigma_\mathrm{c}\sqrt{\pi a}.$$

Here $\sigma_\mathrm{c}$ is the stress at which a crack of length $a$ spreads uncontrollably, and $Y \approx 1$ is a shape factor. Ceramics have $K_\mathrm{Ic} \approx 1$–$5\,\mathrm{MPa\,\sqrt{m}}$, steel $50$–$150\,\mathrm{MPa\,\sqrt{m}}$.

In **compression** cracks close, so the compressive strength of a ceramic is about ten times greater than its tensile strength. Strength is also strongly affected by **porosity**: just $5\,\%$ of pores can reduce the strength by a third. That is why ceramics are shaped from powder and **sintered** (heated below the melting point so that the grains grow together by diffusion and the pores close).

:::premisli
We make a notch in two identical ceramic bars: $0.1\,\mathrm{mm}$ deep in the first and $0.4\,\mathrm{mm}$ deep in the second. What will the tensile strength of the second bar be compared with the first?
---
Half. From $\sigma_\mathrm{c} = \frac{K_\mathrm{Ic}}{Y\sqrt{\pi a}}$ it follows that a crack four times as long reduces the strength by a factor of $\sqrt{4} = 2$. That is why ceramic parts are polished: smaller surface cracks mean greater strength.
:::

**4. Composites.** **Definition.** A **composite** is a material made of two or more phases that are separated by a clear boundary and together give properties that no single phase has on its own. The continuous phase is the **matrix**, the embedded phase is the **reinforcement**.

By the shape of the reinforcement we distinguish:

- **particle composites:** concrete (stones and sand in cement), WC–Co cemented carbides (carbide particles in cobalt) for cutting tools;
- **fibre composites:** glass, carbon or aramid fibres in a polymer; the fibres are long and aligned, or short and random;
- **structural composites:** laminates (layers with different fibre directions) and sandwich panels (two hard faces and a light core, honeycomb or foam).

By the matrix we distinguish polymer (PMC), metal (MMC) and ceramic matrix composites (CMC). In a CMC (e.g. SiC fibres in SiC) the fibres bridge a crack and prevent it from spreading; the toughness increases several times over.

**5. The rule of mixtures.** A unidirectional fibre composite has two extreme cases.

Force **along the fibres**: the fibres and the matrix stretch equally (equal strain). The force is shared in proportion to $E \cdot V$, so

$$E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}.$$

Force **across the fibres**: both phases carry the same stress and the strains add up, so

$$\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}.$$

Here $V_\mathrm{v}$ and $V_\mathrm{m} = 1 - V_\mathrm{v}$ are the volume fractions of the fibres and the matrix. The density is always $\rho = \rho_\mathrm{v}V_\mathrm{v} + \rho_\mathrm{m}V_\mathrm{m}$. The fraction of the force carried by the fibres along their direction is $\frac{E_\mathrm{v}V_\mathrm{v}}{E_\parallel}$.

Short fibres take over the force through the shear stress at the interface with the matrix. For a fibre to be loaded up to its strength $\sigma_\mathrm{v}$, it must be at least as long as the **critical length** $l_\mathrm{c} = \frac{\sigma_\mathrm{v}d}{2\tau_\mathrm{c}}$, where $d$ is the fibre diameter and $\tau_\mathrm{c}$ is the shear strength of the interface.

:::premisli
A composite with $60\,\%$ carbon fibres is about $16$ times stiffer along the fibres than across them. What does this mean for the designer of a bicycle frame, and how is it solved?
---
A unidirectional composite is strongly anisotropic: with $60\,\%$ carbon fibres it is only two to three times stiffer than the matrix across the fibres, but about forty times stiffer along them. A frame is loaded by forces in several directions, so a **laminate** is built up from layers with different fibre orientations (e.g. $0°$, $\pm 45°$, $90°$), so that it is stiff in all the directions needed.
:::

## Rešeni primeri

### Example 1 (easier)

Use the radius ratio to predict the coordination number of the cation in MgO, $\mathrm{SiO_2}$ and CsCl. Radii: $\mathrm{Mg^{2+}}$ $0.072\,\mathrm{nm}$, $\mathrm{Si^{4+}}$ $0.040\,\mathrm{nm}$, $\mathrm{Cs^{+}}$ $0.170\,\mathrm{nm}$, $\mathrm{O^{2-}}$ $0.140\,\mathrm{nm}$, $\mathrm{Cl^{-}}$ $0.181\,\mathrm{nm}$.

**Podatki:** $r(\mathrm{Mg^{2+}}) = 0.072\,\mathrm{nm}$, $r(\mathrm{Si^{4+}}) = 0.040\,\mathrm{nm}$, $r(\mathrm{Cs^{+}}) = 0.170\,\mathrm{nm}$, $r(\mathrm{O^{2-}}) = 0.140\,\mathrm{nm}$, $r(\mathrm{Cl^{-}}) = 0.181\,\mathrm{nm}$
**Iščemo:** the coordination number of the cation in each compound

:::formula
The ratio $\frac{r_\mathrm{K}}{r_\mathrm{A}}$: $0.225$–$0.414$ gives $4$; $0.414$–$0.732$ gives $6$; $0.732$–$1$ gives $8$.
:::

**Rešitev:**

1. MgO: $\frac{0.072}{0.140} \approx 0.514$, in the range for $6$; each Mg is in an octahedron of six oxygens (NaCl structure).
2. $\mathrm{SiO_2}$: $\frac{0.040}{0.140} \approx 0.286$, in the range for $4$; this is the $\mathrm{SiO_4}$ tetrahedron.
3. CsCl: $\frac{0.170}{0.181} \approx 0.939$, in the range for $8$; Cs is at the centre of a cube of eight Cl.
4. Answer: the coordination numbers are $6$, $4$ and $8$. The predictions agree with the measured structures; but the rule is only approximate and sometimes fails (e.g. $\mathrm{Al_2O_3}$: a ratio of about $0.38$ predicts $4$, while the actual number is $6$).

### Example 2

A plate made of $\mathrm{Al_2O_3}$ has a fracture toughness of $4\,\mathrm{MPa\,\sqrt{m}}$. During inspection the largest crack found is $50\,\mu\mathrm{m}$ long ($Y = 1$). At what tensile stress does the plate break? How long may a crack be for the plate to withstand $500\,\mathrm{MPa}$? For comparison, calculate the critical stress for steel with $K_\mathrm{Ic} = 50\,\mathrm{MPa\,\sqrt{m}}$ and the same crack.

**Podatki:** $K_\mathrm{Ic} = 4\,\mathrm{MPa\,\sqrt{m}}$, $a = 50\,\mu\mathrm{m}$, $Y = 1$, required stress $500\,\mathrm{MPa}$; steel $K_\mathrm{Ic} = 50\,\mathrm{MPa\,\sqrt{m}}$
**Iščemo:** $\sigma_\mathrm{c}$ for the ceramic and the steel, the greatest permissible crack length

:::formula
$\sigma_\mathrm{c} = \frac{K_\mathrm{Ic}}{Y\sqrt{\pi a}}$, $a_\mathrm{c} = \frac{1}{\pi}\left(\frac{K_\mathrm{Ic}}{Y\sigma}\right)^2$
:::

**Rešitev:**

1. The length in metres: $a = 5 \cdot 10^{-5}\,\mathrm{m}$; $\sqrt{\pi a} \approx 0.01253\,\mathrm{\sqrt{m}}$.
2. Ceramic: $\sigma_\mathrm{c} = \frac{4}{0.01253} \approx 319\,\mathrm{MPa}$.
3. For $500\,\mathrm{MPa}$: $\frac{K_\mathrm{Ic}}{\sigma} = \frac{4}{500} = 0.008\,\mathrm{\sqrt{m}}$; $a_\mathrm{c} = \frac{0.008^2}{\pi} \approx 2.04 \cdot 10^{-5}\,\mathrm{m} \approx 20\,\mu\mathrm{m}$.
4. Steel: $\sigma_\mathrm{c} = \frac{50}{0.01253} \approx 3990\,\mathrm{MPa}$. This is more than the yield strength of steel, so with this crack steel does not break in a brittle way but deforms plastically first.
5. Answer: the plate breaks at about $320\,\mathrm{MPa}$; for $500\,\mathrm{MPa}$ all the cracks must be shorter than approximately $20\,\mu\mathrm{m}$. With ceramics, flaw control (polished surfaces, measuring cracks) is therefore part of the design.

### Example 3 (harder)

A unidirectional composite contains $60\,\%$ (by volume) carbon fibres in epoxy resin. Fibres: $E_\mathrm{v} = 230\,\mathrm{GPa}$, $\rho_\mathrm{v} = 1.8\,\mathrm{g/cm^3}$; resin: $E_\mathrm{m} = 3.5\,\mathrm{GPa}$, $\rho_\mathrm{m} = 1.2\,\mathrm{g/cm^3}$. Calculate the modulus along and across the fibres, the density and the fraction of the force carried by the fibres when loaded along them. Compare the specific stiffness $\frac{E}{\rho}$ with steel ($210\,\mathrm{GPa}$; $7.85\,\mathrm{g/cm^3}$) and aluminium ($70\,\mathrm{GPa}$; $2.7\,\mathrm{g/cm^3}$).

**Podatki:** $V_\mathrm{v} = 0.6$, $E_\mathrm{v} = 230\,\mathrm{GPa}$, $\rho_\mathrm{v} = 1.8\,\mathrm{g/cm^3}$, $E_\mathrm{m} = 3.5\,\mathrm{GPa}$, $\rho_\mathrm{m} = 1.2\,\mathrm{g/cm^3}$; steel $210\,\mathrm{GPa}$; $7.85\,\mathrm{g/cm^3}$; aluminium $70\,\mathrm{GPa}$; $2.7\,\mathrm{g/cm^3}$
**Iščemo:** $E_\parallel$, $E_\perp$, $\rho$, the fraction of the force in the fibres, $\frac{E}{\rho}$

:::formula
$E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}$; $\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}$; $\rho = \rho_\mathrm{v}V_\mathrm{v} + \rho_\mathrm{m}V_\mathrm{m}$
:::

**Rešitev:**

1. Fraction of the matrix: $V_\mathrm{m} = 1 - 0.6 = 0.4$.
2. Along the fibres: $E_\parallel = 230 \cdot 0.6 + 3.5 \cdot 0.4 = 139.4\,\mathrm{GPa}$.
3. Across the fibres: $\frac{0.6}{230} + \frac{0.4}{3.5} \approx 0.00261 + 0.11429 \approx 0.11690\,\mathrm{GPa^{-1}}$, so $E_\perp \approx 8.55\,\mathrm{GPa}$.
4. Density: $\rho = 1.8 \cdot 0.6 + 1.2 \cdot 0.4 = 1.56\,\mathrm{g/cm^3}$.
5. Fraction of the force in the fibres: $\frac{230 \cdot 0.6}{139.4} \approx 0.990$.
6. Specific stiffness (in $\mathrm{GPa\,cm^3/g}$): the composite along the fibres $\frac{139.4}{1.56} \approx 89.4$, across them $\frac{8.55}{1.56} \approx 5.5$; steel $\frac{210}{7.85} \approx 26.8$; aluminium $\frac{70}{2.7} \approx 25.9$.
7. Answer: $E_\parallel = 139\,\mathrm{GPa}$, $E_\perp = 8.6\,\mathrm{GPa}$, $\rho = 1.56\,\mathrm{g/cm^3}$; the fibres carry $99\,\%$ of the force. Along the fibres the composite is, for the same mass, more than three times stiffer than steel and aluminium, but across them it is considerably worse than both; hence laminates.

### Example 4: your turn

A wind turbine blade is made of glass fibres ($E_\mathrm{v} = 72\,\mathrm{GPa}$) in polyester ($E_\mathrm{m} = 3\,\mathrm{GPa}$), $V_\mathrm{v} = 0.4$. Calculate $E_\parallel$ and $E_\perp$.

**Podatki:** $E_\mathrm{v} = 72\,\mathrm{GPa}$, $E_\mathrm{m} = 3\,\mathrm{GPa}$, $V_\mathrm{v} = 0.4$
**Iščemo:** $E_\parallel$, $E_\perp$

:::formula
$E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}$; $\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}$
:::

**Rešitev:**

1. $V_\mathrm{m} = 0.6$; $E_\parallel = 72 \cdot 0.4 + 3 \cdot 0.6 = 30.6\,\mathrm{GPa}$.
2. Now calculate $E_\perp$. Which term in the sum dominates, and why?

:::premisli
What is $E_\perp$?
---
$\frac{0.4}{72} + \frac{0.6}{3} \approx 0.0056 + 0.2 = 0.2056\,\mathrm{GPa^{-1}}$, $E_\perp \approx 4.86\,\mathrm{GPa}$. The matrix term dominates because the matrix is soft: in a series arrangement the most compliant phase decides.
:::

## Pogoste napake

- **“A hard ceramic is strong and tough.”** Hardness (resistance to scratching) and toughness (resistance to crack growth) are different properties. A ceramic is very hard and not very tough.
- **Tensile and compressive strength are equal.** In ceramics the compressive strength is about ten times greater, because cracks close in compression. That is why ceramic parts are designed for compression.
- **The rule of mixtures holds in all directions.** The linear rule holds only along long fibres. Across them the inverse (harmonic) rule holds, and the modulus is much closer to the modulus of the matrix than to that of the fibres.
- **Mass fraction instead of volume fraction.** The rule of mixtures uses volume fractions. You convert a mass fraction using the densities of the phases.
- **Short fibres are just as good as long ones.** A fibre shorter than the critical length is not loaded up to its strength; a composite with fibres that are too short is only slightly better than the matrix.

## Povzetek

- Ceramics: inorganic non-metallic compounds with ionic and covalent bonds; hard, stiff, stable at high temperature, brittle.
- Structure of ionic ceramics: neutrality and the ratio $\frac{r_\mathrm{K}}{r_\mathrm{A}}$ (limits $0.225$; $0.414$; $0.732$ for coordination numbers $4$, $6$, $8$); silicates made of $\mathrm{SiO_4}$ tetrahedra.
- Brittleness: dislocations do not move; fracture is determined by the longest crack, $\sigma_\mathrm{c} = \frac{K_\mathrm{Ic}}{Y\sqrt{\pi a}}$; compression $\gg$ tension; pores reduce the strength.
- Composites: matrix and reinforcement; particle, fibre, structural; PMC, MMC, CMC.
- Rule of mixtures: $E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}$, $\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}$; critical fibre length $l_\mathrm{c} = \frac{\sigma_\mathrm{v}d}{2\tau_\mathrm{c}}$.

## Za izpit

You must be able to state:

- the definition of a ceramic and of a composite, and the types of composites by reinforcement and by matrix,
- the two rules for the structure of ionic ceramics (neutrality, radius ratio) and the structure of silicates,
- the reason for the brittleness of ceramics and the meaning of fracture toughness,
- the derivation of the rule of mixtures for loading along and across the fibres,
- the meaning of the critical fibre length.

### Task 1

To reinforce a beam we need a unidirectional carbon–epoxy composite ($E_\mathrm{v} = 230\,\mathrm{GPa}$, $E_\mathrm{m} = 3.5\,\mathrm{GPa}$, $\rho_\mathrm{v} = 1.8\,\mathrm{g/cm^3}$, $\rho_\mathrm{m} = 1.2\,\mathrm{g/cm^3}$) with a modulus along the fibres of $100\,\mathrm{GPa}$. (a) What must the volume fraction of the fibres be, and what is the density? (b) We load the composite along the fibres with $500\,\mathrm{MPa}$. What are the strain and the stresses in the fibres and in the matrix? (c) A cheaper version would have short fibres of length $0.2\,\mathrm{mm}$ with diameter $7\,\mu\mathrm{m}$ and strength $3500\,\mathrm{MPa}$; the shear strength of the interface is $40\,\mathrm{MPa}$. Are the fibres long enough?

**Rešitev:**

1. (a) From $100 = 230V_\mathrm{v} + 3.5(1 - V_\mathrm{v})$ it follows that $V_\mathrm{v} = \frac{100 - 3.5}{230 - 3.5} \approx 0.426$.
2. Density: $\rho = 1.8 \cdot 0.426 + 1.2 \cdot 0.574 \approx 1.456\,\mathrm{g/cm^3}$.
3. (b) Along the fibres the strain is the same for both phases: $\varepsilon = \frac{500\,\mathrm{MPa}}{100\,000\,\mathrm{MPa}} = 0.005$.
4. Stress in the fibres: $230\,000 \cdot 0.005 = 1150\,\mathrm{MPa}$; in the matrix: $3500 \cdot 0.005 = 17.5\,\mathrm{MPa}$.
5. Check of equilibrium: $0.426 \cdot 1150 + 0.574 \cdot 17.5 \approx 500\,\mathrm{MPa}$.
6. (c) Critical length: $l_\mathrm{c} = \frac{3500 \cdot 7 \cdot 10^{-6}}{2 \cdot 40} \approx 3.06 \cdot 10^{-4}\,\mathrm{m} \approx 0.31\,\mathrm{mm}$.
7. Fibres of $0.2\,\mathrm{mm}$ are shorter than $l_\mathrm{c}$, so no fibre is loaded up to its strength; the interface gives way first.
8. Answer: $42.6\,\%$ of fibres is needed, the density is $1.46\,\mathrm{g/cm^3}$; at $500\,\mathrm{MPa}$ the strain is $\varepsilon = 0.5\,\%$, the fibres carry $1150\,\mathrm{MPa}$ and the matrix only $17.5\,\mathrm{MPa}$. The short fibres are not suitable; they would have to be at least about $0.3\,\mathrm{mm}$ long, and longer for good efficiency (about $15 l_\mathrm{c}$).

### Task 2

(a) Justify why an ionic ceramic is brittle at room temperature but a metal is not. (b) Derive the two rules of mixtures for the modulus of a unidirectional composite along and across the fibres. (c) Prove that for every $0 < V_\mathrm{v} < 1$ and $E_\mathrm{v} \ne E_\mathrm{m}$ the modulus across the fibres is strictly smaller than the modulus along them.

**Rešitev:**

1. (a) Plastic deformation is the slip of dislocations. In a metal the bond is not directional and does not separate charges, so slip is easy. In an ionic crystal, slip would for a moment place ions of the same charge next to each other; the repulsion is enormous and there are few slip systems. The stress at a crack is therefore not relieved by plastic deformation, and the crack spreads.
2. (b) Along the fibres: the force $F = F_\mathrm{v} + F_\mathrm{m}$, the same strain $\varepsilon$. With $F_i = E_i\varepsilon A_i$ and division by the cross-section $A$: $\sigma = \varepsilon(E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m})$, so $E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}$ (for long fibres the volume fraction equals the fraction of the cross-section).
3. Across the fibres: the stress $\sigma$ is the same in both phases, and the extensions add up in proportion to the thicknesses: $\varepsilon = V_\mathrm{v}\frac{\sigma}{E_\mathrm{v}} + V_\mathrm{m}\frac{\sigma}{E_\mathrm{m}}$, so $\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}$.
4. (c) We have $E_\parallel \cdot \frac{1}{E_\perp} = (E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m})\left(\frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}\right) = V_\mathrm{v}^2 + V_\mathrm{m}^2 + V_\mathrm{v}V_\mathrm{m}\left(\frac{E_\mathrm{v}}{E_\mathrm{m}} + \frac{E_\mathrm{m}}{E_\mathrm{v}}\right)$.
5. For $x = \frac{E_\mathrm{v}}{E_\mathrm{m}} > 0$, $x \ne 1$, we have $x + \frac1x > 2$, because $\left(\sqrt x - \frac{1}{\sqrt x}\right)^2 > 0$.
6. The expression is therefore greater than $V_\mathrm{v}^2 + V_\mathrm{m}^2 + 2V_\mathrm{v}V_\mathrm{m} = (V_\mathrm{v} + V_\mathrm{m})^2 = 1$, so $E_\parallel > E_\perp$.
7. Answer: brittleness comes from immobile dislocations; the two rules of mixtures follow from equal strain and equal stress respectively; the modulus across the fibres is always smaller (the harmonic mean is smaller than the arithmetic mean), and the two are equal only for identical phases.

## Drugače: Z analogijo

Reinforced concrete is the oldest everyday composite. Concrete is like a ceramic: it withstands a lot in compression, but in tension it breaks at the first crack. Steel bars are like fibres: in the lower, stretched part of a beam they take over the tension that the concrete cannot bear. When a tiny crack appears in the concrete, it does not spread across the whole cross-section, because the bars “stitch” it together. Carbon fibres in resin and SiC fibres in SiC ceramic work in just the same way. The only difference is the scale: the bars are a centimetre thick, the fibres a few micrometres.

## Drugače: Uporaba v stroki

- **Electronics.** The substrates of printed circuits for power electronics are made of $\mathrm{Al_2O_3}$ or AlN (an insulator that conducts heat well). The piezoelectric ceramic PZT is used in ultrasonic sensors, pressure gauges and injection nozzles.
- **Measurement technology.** The oxygen sensor in a car's exhaust system (lambda sensor) is made of $\mathrm{ZrO_2}$, which conducts oxygen ions at high temperature.
- **Medicine.** Dental crowns and the heads of artificial hips are made of $\mathrm{ZrO_2}$ and $\mathrm{Al_2O_3}$: durable, biocompatible and hard.
- **Aviation and transport.** In the latest passenger aircraft about half of the structural mass is carbon composites. The brake discs of sports cars are made of SiC reinforced with carbon fibres (CMC). Wind turbine blades are made of glass fibres in resin.
- **Quality control.** Because fracture is determined by the longest crack, ceramic and composite parts are inspected with ultrasound and X-ray tomography; delamination of a laminate is the main defect they look for.

## Drugače: Bolj natančno

**Statistics of fracture.** The strength of identical ceramic samples varies greatly, because each sample is differently “unlucky” with its longest crack. It is described by the **Weibull distribution**: the probability of survival at a stress $\sigma$ is $\exp\left[-\left(\frac{\sigma}{\sigma_0}\right)^m\right]$. For ceramics the modulus is $m \approx 5$–$20$, for metals $m > 50$. A larger sample has more flaws and is weaker on average.

**Transformation toughening.** Partially stabilised $\mathrm{ZrO_2}$ has grains at the crack tip that change from the tetragonal to the monoclinic form with an approximately $4\,\%$ larger volume. The expansion squeezes the crack tip and increases the toughness to about $10\,\mathrm{MPa\,\sqrt{m}}$. That is why knives and dental crowns are made from it.

**Limits of the rule of mixtures.** The two rules of mixtures are the upper and lower bounds (Voigt, Reuss) for any arrangement of the phases; the actual modulus of a particle composite lies between them. More accurate estimates (Halpin–Tsai, Hashin–Shtrikman) take the shape and arrangement of the reinforcement into account.

## Preveri se

? An engineer is choosing a material for the insulator of a spark plug: it has to work at $900\,\mathrm{°C}$, be an electrical insulator and must not react with gases. Which group of materials is right, and why?
- metals, because they withstand impacts well
~ Metals conduct electric current, but the insulator has to stop the current.
+ a ceramic (e.g. $\mathrm{Al_2O_3}$), because it has ionic and covalent bonds without free electrons and is chemically stable
- thermoplastics, because they are light
~ Thermoplastics soften at a few hundred degrees or less.
- a carbon fibre composite, because it is very stiff
~ Carbon fibres conduct electric current and oxidise in air at high temperature.
> A ceramic is an insulator (the electrons are bound in ionic and covalent bonds), has a high melting point and is chemically stable.

? Arrange the materials by specific stiffness $\frac{E}{\rho}$ from the largest to the smallest: steel ($210\,\mathrm{GPa}$; $7.85\,\mathrm{g/cm^3}$), aluminium ($70\,\mathrm{GPa}$; $2.7\,\mathrm{g/cm^3}$), a unidirectional carbon composite along the fibres ($139\,\mathrm{GPa}$; $1.56\,\mathrm{g/cm^3}$).
- steel, aluminium, composite
~ Steel has the largest modulus, but also by far the largest density; it is the ratio that counts.
+ composite, steel, aluminium
- composite, aluminium, steel
~ Steel ($26.8$) and aluminium ($25.9$) are very close, but steel is slightly ahead of aluminium.
- aluminium, composite, steel
~ Along the fibres the composite has a ratio more than three times that of aluminium.
> $\frac{E}{\rho}$: composite $89$, steel $26.8$, aluminium $25.9$ (in $\mathrm{GPa\,cm^3/g}$).

? What happens to the tensile strength of a ceramic part if the largest surface crack grows to four times its length?
- The strength decreases to a quarter.
~ Strength is inversely proportional to the square root of the crack length, not to the length.
+ The strength decreases to a half.
- The strength stays the same, because it depends only on the material.
~ Fracture toughness is a property of the material, but strength also depends on the crack.
- The strength decreases to a sixteenth.
~ This would hold if the strength were proportional to $\frac{1}{a^2}$.
> $\sigma_\mathrm{c} = \frac{K_\mathrm{Ic}}{Y\sqrt{\pi a}}$; for $4a$ the denominator is twice as large.

? A cation has a radius of $0.100\,\mathrm{nm}$, an anion $0.180\,\mathrm{nm}$. What is the expected coordination number of the cation?
- $4$
~ For $4$ the ratio would have to be between $0.225$ and $0.414$.
+ $6$
- $8$
~ For $8$ the ratio would have to be above $0.732$.
- $12$
~ The coordination number $12$ occurs in close-packed metals, not in an ionic ceramic with this ratio.
> $\frac{0.100}{0.180} \approx 0.556$, which is between $0.414$ and $0.732$: octahedral coordination.

? We reinforce aluminium ($E_\mathrm{m} = 70\,\mathrm{GPa}$) with $30\,\%$ of unidirectional SiC fibres ($E_\mathrm{v} = 400\,\mathrm{GPa}$). What is the modulus along the fibres?
- $93\,\mathrm{GPa}$
~ This is the modulus across the fibres (the harmonic rule).
+ $169\,\mathrm{GPa}$
- $235\,\mathrm{GPa}$
~ This is the ordinary average $\frac{400 + 70}{2}$; the fractions of the phases are not equal.
- $301\,\mathrm{GPa}$
~ The fractions are swapped: $400 \cdot 0.7 + 70 \cdot 0.3$.
> $E_\parallel = 400 \cdot 0.3 + 70 \cdot 0.7 = 120 + 49 = 169\,\mathrm{GPa}$.

:::simboli
r_\mathrm{K} | radius of the cation | | nm
r_\mathrm{A} | radius of the anion | | nm
\sigma | tensile stress | | MPa
\sigma_\mathrm{c} | critical stress for fracture | \sigma_\mathrm{c} = \frac{K_\mathrm{Ic}}{Y\sqrt{\pi a}} | MPa
\sigma_\mathrm{max} | stress at the crack tip | | MPa
K_\mathrm{Ic} | fracture toughness | K_\mathrm{Ic} = Y\sigma_\mathrm{c}\sqrt{\pi a} | MPa\,\sqrt{m}
Y | shape factor of the crack | | – | approximately 1
a | crack length | | m
a_\mathrm{c} | greatest permissible crack length | | m
\rho | density of the composite | \rho = \rho_\mathrm{v}V_\mathrm{v} + \rho_\mathrm{m}V_\mathrm{m} | g/cm^3 | but in $\sigma_\mathrm{max}$ the radius of the crack tip (m)
E_\parallel | modulus along the fibres | E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m} | GPa
E_\perp | modulus across the fibres | | GPa
E_\mathrm{v} | elastic modulus of the fibres | | GPa
E_\mathrm{m} | elastic modulus of the matrix | | GPa
V_\mathrm{v} | volume fraction of the fibres | | –
V_\mathrm{m} | volume fraction of the matrix | V_\mathrm{m} = 1 - V_\mathrm{v} | –
\rho_\mathrm{v} | density of the fibres | | g/cm^3
\rho_\mathrm{m} | density of the matrix | | g/cm^3
l_\mathrm{c} | critical fibre length | l_\mathrm{c} = \frac{\sigma_\mathrm{v}d}{2\tau_\mathrm{c}} | m
\sigma_\mathrm{v} | tensile strength of a fibre | | MPa
d | fibre diameter | | m
\tau_\mathrm{c} | shear strength of the fibre–matrix interface | | MPa
\pi | the number pi | | | $\pi \approx 3.14$
:::
