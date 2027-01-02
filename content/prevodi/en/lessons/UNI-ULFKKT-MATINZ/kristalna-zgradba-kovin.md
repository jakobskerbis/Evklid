---
izvirnik: 63904e9a39ca
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A roll of aluminium foil costs about €$3$ in a shop. The packaging says that the foil is $11\,\mu\mathrm{m}$ thick. How many “storeys” of atoms is that: ten, a thousand or ten thousand?

A second kitchen question. You place a cast-iron pan and a pot made of 18/10 stainless steel on an induction hob. A magnet sticks to the pan but not to the pot. Yet the pot, too, is about seven tenths iron.

A third: you crumple the foil into a ball and it does not break. A porcelain plate cracks in the same experiment.

All three answers lie in how the atoms in a metal are arranged and where this order is not perfect. Density, magnetism, malleability and strength all follow from the crystal structure. Phase diagrams and the heat treatment of steels are also based on it.

## Razlaga

**1. The lattice and the unit cell.** In a metal the atoms are arranged in a regular pattern that repeats in all three directions. A substance with such order is called a **crystal**. A **crystal lattice** is an infinite set of points $\vec r = n_1\vec a_1 + n_2\vec a_2 + n_3\vec a_3$, where $n_1, n_2, n_3$ are integers and $\vec a_1, \vec a_2, \vec a_3$ are three non-coplanar vectors; the surroundings of every point are the same. The **unit cell** is the smallest parallelepiped with edges along lattice vectors that has the full symmetry of the lattice and that, when stacked side by side (translated by the lengths of its edges), fills all space without gaps or overlaps. For the BCC and FCC lattices (points 3 and 4) this is a cube that contains several lattice points ($2$ and $4$ respectively). For cubic cells the edge length is the **lattice parameter** $a$, usually between $0.25$ and $0.5\,\mathrm{nm}$.

Aluminium has $a = 0.405\,\mathrm{nm}$. So $\dfrac{11\,\mu\mathrm{m}}{0.405\,\mathrm{nm}} \approx 27\,000$ cells are lined up across the thickness of the foil, which means at least that many layers of atoms. The first question is solved: more than ten thousand.

*Hitri preizkus:* about how many aluminium cells are there in $1\,\mu\mathrm{m}$? *(About $2500$.)*

**2. Counting the atoms in a cell.** An atom at a corner of the cube is shared by $8$ neighbouring cells, so $\tfrac18$ of an atom belongs to the cell. An atom on a face is shared by $2$ cells, so $\tfrac12$ belongs to each. An atom in the centre belongs entirely to the cell.

*Hitri preizkus:* how many atoms does a simple cubic cell have, with atoms only at the corners? *(One: $8 \cdot \tfrac18 = 1$.)*

**3. The body-centred cubic lattice (BCC).** There are atoms at the corners and one more in the centre of the cube. The cell has $8 \cdot \tfrac18 + 1 = 2$ atoms. The atoms are hard spheres of radius $R$ that touch along the body diagonal. Its length is $a\sqrt3$: by Pythagoras' theorem the face diagonal is $\sqrt{a^2 + a^2} = a\sqrt2$, and the body diagonal $\sqrt{(a\sqrt2)^2 + a^2} = a\sqrt3$. On it lie half of a corner atom, the whole central atom and half of the opposite corner atom, so $a\sqrt3 = 4R$. Each atom has $8$ nearest neighbours. The **coordination number** (CN) is the number of atoms that are at the smallest interatomic distance from a given atom (for hard spheres: that touch it). Iron at room temperature (α-Fe), chromium and tungsten have this lattice.

*Hitri preizkus:* which atoms are the nearest neighbours of the atom in the centre? *(All $8$ at the corners.)*

**4. The face-centred cubic lattice (FCC).** There are atoms at the corners and in the middle of all six faces. The cell has $8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$ atoms. They touch along the face diagonal: $a\sqrt2 = 4R$. The CN is $12$. Aluminium, copper, nickel, silver and gold have this lattice.

At temperatures between $912\,^\circ\mathrm{C}$ and $1394\,^\circ\mathrm{C}$ iron also has the FCC lattice (γ-Fe, **austenite**). The nickel in 18/10 stainless steel (18% chromium, 10% nickel) preserves this lattice down to room temperature. Austenite is not ferromagnetic, so a magnet does not stick to the pot. The cast-iron pan consists mostly of α-Fe with the BCC lattice, which is ferromagnetic. The same metal, a different lattice, a different property. The phenomenon in which a solid has different lattices at different temperatures is called **allotropy** (polymorphism).

:::premisli
An atom in BCC has $8$ nearest neighbours, in FCC $12$. Before you look at the table below, predict: in which lattice do the atoms fill a larger part of the space?
---
In FCC. More touching neighbours mean closer packing. The fraction of filled space is $0.74$ in FCC and $0.68$ in BCC.
:::

**5. Hexagonal close packing (HCP).** Arrange spheres in a layer, like oranges on a tray: each has $6$ neighbours. This is layer A. The second layer, B, lies in the hollows of the first. The third layer has two possibilities. If it lies exactly above A, we get the sequence ABAB and hexagonal close packing (magnesium, zinc, titanium). If it lies in the hollows covered by neither A nor B, we get ABCABC, which is precisely the FCC lattice. The two packings are equally dense. The HCP cell that is usually drawn is a hexagonal prism with $6$ atoms; the true unit cell (a parallelepiped) is three times smaller and contains $2$ atoms.

*Hitri preizkus:* an atom has $6$ neighbours in its own layer. How many nearest neighbours does it have when you add the layers above and below it? *(Twelve: six in the layer and three each above and below.)*

The **packing fraction** (atomic packing factor) is the ratio of the volume of the atoms in the cell, treated as hard spheres, to the volume of the cell: $\mathrm{APF} = \dfrac{n \cdot \tfrac43\pi R^3}{V_\mathrm{c}}$. *Proof for FCC:* $n = 4$, $a = 2\sqrt2 R$, $V_\mathrm{c} = a^3 = 16\sqrt2 R^3$, so $\mathrm{APF} = \dfrac{\tfrac{16}{3}\pi R^3}{16\sqrt2 R^3} = \dfrac{\pi}{3\sqrt2} \approx 0.740$. *For BCC:* $n = 2$, $a = \dfrac{4R}{\sqrt3}$, $a^3 = \dfrac{64R^3}{3\sqrt3}$, so $\mathrm{APF} = \dfrac{\tfrac83\pi R^3 \cdot 3\sqrt3}{64R^3} = \dfrac{\pi\sqrt3}{8} \approx 0.680$. The result does not depend on $R$, so it holds for all metals with the same lattice.

| Lattice | atoms per cell | CN | packing fraction |
|---|---|---|---|
| BCC | $2$ | $8$ | $0.68$ |
| FCC | $4$ | $12$ | $0.74$ |
| HCP | $6$ | $12$ | $0.74$ |

**6. Density from structure.** Let the crystal be perfect (without vacancies or foreign atoms) with a cubic cell. The mass of the cell is that of $n$ atoms, each with mass $\dfrac{M}{N_\mathrm{A}}$. The volume of the cell is $a^3$. The theoretical density is therefore

$$\rho = \frac{n\,M}{a^3\,N_\mathrm{A}}$$

where $n$ is the number of atoms in the cell, $M$ the molar mass and $N_\mathrm{A} = 6.022\cdot10^{23}\,\mathrm{mol^{-1}}$.

*Hitri preizkus:* which $n$ do you use for iron at room temperature? *(Two, the lattice is BCC.)*

**7. Point defects.** A real crystal is not perfect. A **vacancy** is a site in the lattice where an atom is missing. Vacancies exist at every temperature above absolute zero. Let the crystal at temperature $T$ be in thermodynamic equilibrium (kept at $T$ for long enough). Then the equilibrium fraction of empty sites is

$$\frac{N_\mathrm{v}}{N} = e^{-Q_\mathrm{v}/(kT)}$$

where $Q_\mathrm{v}$ is the vacancy formation energy, $k = 8.617\cdot10^{-5}\,\mathrm{eV/K}$ the Boltzmann constant and $T$ the temperature in kelvins. The fraction rises steeply with temperature. Atoms travel through the crystal by way of vacancies (diffusion).

Foreign atoms can sit on lattice sites in place of the host atoms: **substitutional** atoms, for example chromium and nickel in stainless steel or zinc in brass. Small atoms, such as carbon in iron, squeeze into the gaps between the atoms of the lattice: **interstitial** atoms. This is how solid solutions form, the basis of all alloys.

**8. Dislocations.** A **dislocation** is a line defect. In an **edge** dislocation one plane of atoms ends in the middle of the crystal, as if you had slipped half a sheet between the pages of a book. In a **screw** dislocation the planes are twisted into a spiral around the line. The size and direction of the displacement of the atoms around a dislocation are described by the **Burgers vector** $\vec b$. We define it with the **Burgers circuit**: around the dislocation line we make a closed path from atom to atom, with an equal number of steps in each direction. We repeat the same path in a perfect crystal; there it does not close, and the vector that closes it is $\vec b$. In an edge dislocation $\vec b$ is perpendicular to the line, in a screw dislocation it is parallel to it.

Under load a dislocation glides, breaking only one row of bonds at a time. Think of a tablecloth with a ruck in it: you can push the ruck across the table with a small force, while pulling the whole cloth is harder. That is why the foil bends without cracking. In porcelain dislocations can hardly glide, so it cracks.

:::premisli
Pure copper is soft, whereas brass (copper with zinc) is harder. Why do foreign atoms harden a metal?
---
Foreign atoms distort the lattice around them. A dislocation gets held up at them, so a higher stress is needed to move it. Anything that hinders the glide of dislocations hardens the metal.
:::

**9. Planar and volume defects.** A metal does not grow from the melt into one crystal but into many **grains** with different orientations. The interface between two grains is a **grain boundary**. Dislocations are stopped there, so a fine-grained metal is stronger. Grains range in size from a few $\mu\mathrm{m}$ to a few $\mathrm{mm}$; on galvanised sheet metal you can see them with the naked eye. Volume defects are pores, inclusions and cracks.

## Rešeni primeri

### Example 1: the lattice parameter from the radius

The base of a copper pot is made of copper with the FCC lattice. The radius of a copper atom is $0.128\,\mathrm{nm}$. What is the lattice parameter?

**Podatki:** FCC lattice, $R = 0.128\,\mathrm{nm}$
**Iščemo:** the lattice parameter $a$

:::formula
In FCC the atoms touch along the face diagonal: $a\sqrt2 = 4R$, so $a = 2\sqrt2\,R$
:::

**Rešitev:**

1. The face diagonal has length $a\sqrt2$. On it lie half of a corner atom, the whole atom on the face and half of the other corner atom, together $4R$.
2. $a = \dfrac{4R}{\sqrt2} = 2\sqrt2 \cdot 0.128\,\mathrm{nm} \approx 0.362\,\mathrm{nm}$.
3. Answer: the lattice parameter of copper is approximately $0.362\,\mathrm{nm}$.

### Example 2: the theoretical density of copper

Calculate the density of copper from its structure and compare it with the tabulated value $8.96\,\mathrm{g/cm^3}$.

**Podatki:** FCC lattice ($n = 4$), $a = 0.362\,\mathrm{nm}$, $M = 63.55\,\mathrm{g/mol}$, $N_\mathrm{A} = 6.022\cdot10^{23}\,\mathrm{mol^{-1}}$, $\rho_\mathrm{tab} = 8.96\,\mathrm{g/cm^3}$
**Iščemo:** the density $\rho$

:::formula
$\rho = \dfrac{n\,M}{a^3\,N_\mathrm{A}}$
:::

**Rešitev:**

1. We want the density in $\mathrm{g/cm^3}$, so we convert: $1\,\mathrm{nm} = 10^{-7}\,\mathrm{cm}$, hence $a = 3.62\cdot10^{-8}\,\mathrm{cm}$.
2. Volume of the cell: $a^3 \approx 4.744\cdot10^{-23}\,\mathrm{cm^3}$.
3. Denominator: $a^3 N_\mathrm{A} \approx 28.57\,\mathrm{cm^3/mol}$.
4. Numerator: $n M = 4 \cdot 63.55 = 254.2$, in $\mathrm{g/mol}$.
5. $\rho = \dfrac{254.2}{28.57}\,\mathrm{g/cm^3} \approx 8.90\,\mathrm{g/cm^3}$.
6. Answer: the theoretical density is $8.90\,\mathrm{g/cm^3}$, only about $0.7\,\%$ less than the tabulated one. The difference comes from the rounded radius.

### Example 3 (harder): which lattice? (the reverse question)

The bottom of a pot says “aluminium”. In a handbook you find the density $2.70\,\mathrm{g/cm^3}$, the lattice parameter of the cubic cell $0.405\,\mathrm{nm}$ and the molar mass $26.98\,\mathrm{g/mol}$. (a) Is the lattice BCC or FCC? (b) What are the radius of the atom and the smallest distance between the centres of neighbouring atoms? (c) How many atoms are there in $1\,\mathrm{cm^3}$ of aluminium?

**Podatki:** $\rho = 2.70\,\mathrm{g/cm^3}$, $a = 0.405\,\mathrm{nm}$, $M = 26.98\,\mathrm{g/mol}$, $N_\mathrm{A} = 6.022\cdot10^{23}\,\mathrm{mol^{-1}}$
**Iščemo:** the number of atoms in the cell $n$ and hence the type of lattice, the radius $R$, the distance $2R$, the number of atoms per $\mathrm{cm^3}$

:::formula
From $\rho = \dfrac{n\,M}{a^3 N_\mathrm{A}}$ we express $n = \dfrac{\rho\, a^3 N_\mathrm{A}}{M}$; in FCC $R = \dfrac{a\sqrt2}{4}$; atoms per unit volume $= \dfrac{n}{a^3}$
:::

**Rešitev:**

1. This time we know the density, not the lattice, so we rearrange the equation for $n$.
2. $a = 4.05\cdot10^{-8}\,\mathrm{cm}$, $a^3 \approx 6.643\cdot10^{-23}\,\mathrm{cm^3}$.
3. $a^3 N_\mathrm{A} \approx 40.0\,\mathrm{cm^3/mol}$.
4. $n = \dfrac{2.70 \cdot 40.0}{26.98} \approx 4.00$.
5. It is FCC that has four atoms in the cell; BCC would give $n = 2$ and hence half the density, about $1.35\,\mathrm{g/cm^3}$.
6. Now that we know the lattice, we know that the atoms touch along the face diagonal: $R = \dfrac{0.405\,\mathrm{nm} \cdot \sqrt2}{4} \approx 0.143\,\mathrm{nm}$.
7. Neighbouring atoms touch, so the smallest distance between their centres is $2R = \dfrac{a\sqrt2}{2} \approx 0.286\,\mathrm{nm}$.
8. In each cell of volume $a^3$ there are $4$ atoms: $\dfrac{4}{6.643\cdot10^{-23}\,\mathrm{cm^3}} \approx 6.02\cdot10^{22}\,\mathrm{cm^{-3}}$. Check: $\dfrac{\rho N_\mathrm{A}}{M} = \dfrac{2.70 \cdot 6.022\cdot10^{23}}{26.98} \approx 6.03\cdot10^{22}\,\mathrm{cm^{-3}}$.
9. Answer: aluminium has the FCC lattice, the radius of the atom is $0.143\,\mathrm{nm}$, neighbouring atoms are $0.286\,\mathrm{nm}$ apart, and $1\,\mathrm{cm^3}$ contains about $6.0\cdot10^{22}$ atoms.

### Example 4: your turn – vacancies in hot aluminium

We heat a piece of pure aluminium to $600\,^\circ\mathrm{C}$, just below its melting point ($660\,^\circ\mathrm{C}$). The vacancy formation energy is $0.68\,\mathrm{eV}$. What fraction of the lattice sites is empty?

**Podatki:** $T = 600\,^\circ\mathrm{C}$, $Q_\mathrm{v} = 0.68\,\mathrm{eV}$, $k = 8.617\cdot10^{-5}\,\mathrm{eV/K}$
**Iščemo:** the fraction of vacancies $N_\mathrm{v}/N$

:::formula
$\dfrac{N_\mathrm{v}}{N} = e^{-Q_\mathrm{v}/(kT)}$
:::

**Rešitev:**

1. Temperature in kelvins: $T = 600 + 273.15 = 873.15\,\mathrm{K}$.
2. $kT \approx 0.0752\,\mathrm{eV}$.
3. Exponent: $\dfrac{Q_\mathrm{v}}{kT} = \dfrac{0.68}{0.0752} \approx 9.04$.
4. Calculate the power and express the result as “one vacancy per how many atoms”.

:::premisli
How much is $e^{-9.04}$, and what does it mean?
---
$e^{-9.04} \approx 1.19\cdot10^{-4}$, so approximately one vacancy per $8400$ atoms. At room temperature you would get only about $3\cdot10^{-12}$: at $600\,^\circ\mathrm{C}$ there are more than a million times more vacancies.
:::

## Pogoste napake

- **Counting all the atoms drawn.** The picture of an FCC cell shows $14$ spheres, so some people take $n = 14$. But most of the spheres also belong to neighbouring cells. The correct count is $8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$.
- **Contact along the edge of the cube.** The relation $a = 2R$ holds only for the simple cubic lattice. In BCC the atoms touch along the body diagonal ($a = \tfrac{4R}{\sqrt3}$), in FCC along the face diagonal ($a = \tfrac{4R}{\sqrt2}$).
- **Forgetting to convert nm to cm.** If you insert $a = 0.362$ directly in cm, the density is wrong by a factor of $10^{21}$. Always convert: $1\,\mathrm{nm} = 10^{-7}\,\mathrm{cm}$.
- **“Closer packing means a heavier metal.”** Aluminium (FCC, $0.74$) has a density of $2.70\,\mathrm{g/cm^3}$, while iron (BCC, $0.68$) has $7.87\,\mathrm{g/cm^3}$. Density depends mainly on the mass of the atom; the packing fraction only adjusts it slightly.
- **“Defects are always bad” or “a dislocation is a crack”.** A dislocation is not an empty gap but a displaced row of atoms. Without dislocations a metal could not deform plastically, and foreign atoms are the basis of alloys.

## Povzetek

- A crystal is a periodically ordered substance; the unit cell with lattice parameter $a$ fills space by stacking.
- BCC: $2$ atoms, CN $8$, packing fraction $0.68$, $a\sqrt3 = 4R$ (α-Fe, Cr, W).
- FCC: $4$ atoms; CN $12$; packing fraction $0.74$; $a\sqrt2 = 4R$ (Al, Cu, Ni, γ-Fe). HCP: $6$ atoms; CN $12$; packing fraction $0.74$ (Mg, Zn, Ti).
- Theoretical density: $\rho = \dfrac{nM}{a^3 N_\mathrm{A}}$.
- Iron is allotropic: at $912\,^\circ\mathrm{C}$ it changes from BCC to FCC.
- Defects: point (vacancy, substitutional and interstitial atom), line (edge and screw dislocation), planar (grain boundaries), volume (pores, inclusions).
- The fraction of vacancies $e^{-Q_\mathrm{v}/(kT)}$ rises steeply with temperature. The glide of dislocations makes plastic deformation possible; obstacles to it harden the metal.

## Za izpit

You must be able to explain:

- The precise definitions of crystal lattice, unit cell, lattice parameter, coordination number and packing fraction.
- How to count the atoms in a cell and derive the relations $a\sqrt3 = 4R$ (BCC) and $a\sqrt2 = 4R$ (FCC).
- The proof that the packing fraction of FCC is $\dfrac{\pi}{3\sqrt2} \approx 0.74$ and that of BCC is $\dfrac{\pi\sqrt3}{8} \approx 0.68$; the sequences ABAB and ABCABC.
- The derivation of $\rho = \dfrac{nM}{a^3N_\mathrm{A}}$ with its conditions (perfect crystal) and its reverse use to determine the lattice.
- The classification of defects by dimension, the equilibrium fraction of vacancies with its conditions, the definition of the Burgers vector by means of the Burgers circuit, and the difference between an edge and a screw dislocation.

### Task 1

At $912\,^\circ\mathrm{C}$ iron transforms from BCC to FCC. At this temperature the radius of the atom is $0.1258\,\mathrm{nm}$ in the BCC lattice and $0.1289\,\mathrm{nm}$ in the FCC lattice; $M = 55.85\,\mathrm{g/mol}$. (a) Calculate the lattice parameters of both lattices. (b) By what percentage does the volume of a piece of iron change in the transformation? (c) Calculate the densities of the two phases at $912\,^\circ\mathrm{C}$.

**Rešitev:**

1. BCC: $a_\mathrm{B} = \dfrac{4R}{\sqrt3} = \dfrac{4 \cdot 0.1258}{\sqrt3}\,\mathrm{nm} \approx 0.2905\,\mathrm{nm}$.
2. FCC: $a_\mathrm{F} = 2\sqrt2\,R = 2\sqrt2 \cdot 0.1289\,\mathrm{nm} \approx 0.3646\,\mathrm{nm}$.
3. The number of atoms does not change, so we compare the volume per atom. BCC: $\dfrac{a_\mathrm{B}^3}{2} = \dfrac{0.024521}{2}\,\mathrm{nm^3} \approx 0.0122605\,\mathrm{nm^3}$.
4. FCC: $\dfrac{a_\mathrm{F}^3}{4} = \dfrac{0.048461}{4}\,\mathrm{nm^3} \approx 0.0121153\,\mathrm{nm^3}$.
5. Relative change: $\dfrac{0.0121153 - 0.0122605}{0.0122605} \approx -0.0118 = -1.18\,\%$.
6. The density is the mass of an atom divided by the volume per atom: $\rho_\mathrm{B} = \dfrac{55.85}{6.022\cdot10^{23} \cdot 1.2261\cdot10^{-23}}\,\mathrm{g/cm^3} \approx 7.56\,\mathrm{g/cm^3}$ ($1\,\mathrm{nm^3} = 10^{-21}\,\mathrm{cm^3}$).
7. $\rho_\mathrm{F} = \dfrac{55.85}{6.022\cdot10^{23} \cdot 1.2115\cdot10^{-23}}\,\mathrm{g/cm^3} \approx 7.66\,\mathrm{g/cm^3}$.
8. Answer: $a_\mathrm{BCC} \approx 0.2905\,\mathrm{nm}$, $a_\mathrm{FCC} \approx 0.3646\,\mathrm{nm}$; on heating through $912\,^\circ\mathrm{C}$ iron shrinks by about $1.2\,\%$ in volume, and the density increases from $7.56$ to $7.66\,\mathrm{g/cm^3}$. The shrinkage is smaller than the ratio $0.74/0.68$ alone would give, because the radius of the atom is larger in FCC.

### Task 2

Define the packing fraction precisely and prove that it equals $\dfrac{\pi}{6}$ for the simple cubic lattice (atoms only at the corners) and $\dfrac{\pi}{3\sqrt2}$ for FCC. Decide, with reasons, whether the packing fraction depends on the radius of the atom and whether a higher packing fraction implies a higher density of the metal.

**Rešitev:**

1. Definition: $\mathrm{APF} = \dfrac{n \cdot \tfrac43\pi R^3}{V_\mathrm{c}}$, where $n$ is the number of atoms in the cell, the atoms are hard spheres of radius $R$, and $V_\mathrm{c}$ is the volume of the cell.
2. Simple cubic: $n = 8 \cdot \tfrac18 = 1$, the atoms touch along the edge, $a = 2R$, $V_\mathrm{c} = 8R^3$.
3. $\mathrm{APF} = \dfrac{\tfrac43\pi R^3}{8R^3} = \dfrac{\pi}{6} \approx 0.524$.
4. FCC: $n = 4$, contact along the face diagonal, $a = 2\sqrt2R$, $V_\mathrm{c} = 16\sqrt2R^3$.
5. $\mathrm{APF} = \dfrac{4 \cdot \tfrac43\pi R^3}{16\sqrt2R^3} = \dfrac{\pi}{3\sqrt2} \approx 0.740$.
6. In both expressions $R^3$ cancels, so the fraction depends only on the geometry of the lattice, not on the size of the atom.
7. The density $\rho = \dfrac{nM}{a^3N_\mathrm{A}}$ also depends on the molar mass and the radius, so a higher packing fraction does not mean a higher density: aluminium (FCC) has $2.70\,\mathrm{g/cm^3}$, iron (BCC) $7.87\,\mathrm{g/cm^3}$.
8. Answer: the simple cubic lattice fills $\pi/6 \approx 52\,\%$ of space, FCC $\pi/(3\sqrt2) \approx 74\,\%$; the fraction does not depend on $R$, and a higher fraction does not imply a higher density, except for the same metal in two lattices with almost the same atomic radius (as with iron in Task 1).

## Drugače: Na sliki

A section through a face of the FCC cell (a square with side $a$; the circles are atoms of radius $R$):

:::risba skica
opis: Square face of an FCC cell with side a. At each corner and in the centre of the face there is the centre of an atom; the atoms are circles of radius R. Along the diagonal the circles touch: from the corner to the edge of the first circle is R, across the middle circle 2R, and to the opposite corner another R, together 4R = a√2. Along the side of the square the corner circles do not touch; there is a gap between them.
območje: -2; -2 .. 6; 6
krog: 0; 0 | 1,41 | siva
krog: 4; 0 | 1,41 | siva
krog: 0; 4 | 1,41 | siva
krog: 4; 4 | 1,41 | siva
krog: 2; 2 | 1,41 | siva
pravokotnik: 0; 0 .. 4; 4 | debelo
črta: 0; 4 -> 4; 0 | modra debelo
točka: 0; 0
točka: 4; 0
točka: 0; 4
točka: 4; 4
točka: 2; 2
napis: 0,7; 3,65 | R | desno | modra
napis: 2; 2 | 2R | desno | modra
napis: 3,4; 0,95 | R | desno | modra
napis: 2; 0 | a | pod
napis: 2; 4 | gap | nad
podnapis: Along the face diagonal: R + 2R + R = 4R = a√2
:::

Along the diagonal come, in order: half of a corner atom ($R$), the whole atom on the face ($2R$) and half of the other corner atom ($R$). Together $4R = a\sqrt2$. Along the edge of the cube the atoms do not touch; there is a gap between them.

For BCC, take a section through two opposite edges of the cube. You get a rectangle with sides $a$ and $a\sqrt2$ and an atom in the middle. Along the diagonal of this rectangle, which is the body diagonal of the cube, lie $R + 2R + R = 4R = a\sqrt3$.

Draw an edge dislocation as a grid of vertical lines in which one line ends in the middle of the picture. Above the end the lines are squeezed together, below it they are spread apart. The symbol ⊥ marks the end of the inserted half-plane.

## Drugače: Bolj natančno

**Hexagonal packing.** For ideal HCP the ratio of the height to the base edge of the cell is $c/a = \sqrt{8/3} \approx 1.633$, and the packing fraction is the same as for FCC. That $\pi/(3\sqrt2)$ is the greatest possible packing density of equal spheres is the Kepler conjecture, which was first proved by T. Hales.

**Slip systems.** Dislocations glide on the most densely packed planes in the most densely packed directions. FCC has $12$ such slip systems, so Al, Cu and Ni are ductile even at low temperatures. HCP has few of them at room temperature, so Mg and Zn are less formable. In FCC the shortest Burgers vector is along the face diagonal, $|\vec b| = \tfrac{a\sqrt2}{2}$, which is exactly the distance between neighbouring atoms.

**Equilibrium vacancies.** A vacancy increases the energy of the crystal by $Q_\mathrm{v}$, but it also increases the entropy, because it can be placed on many different sites. The minimum of the free energy is at a finite fraction of vacancies; from the Boltzmann distribution it follows that $N_\mathrm{v}/N \propto e^{-Q_\mathrm{v}/(kT)}$. A crystal without vacancies is therefore not stable at $T > 0$.

## Preveri se

? Which row correctly describes the FCC lattice (atoms per cell, CN, packing fraction)?
- $14$; $12$; $0.74$
~ $14$ is the number of spheres drawn. The corner and face atoms also belong to neighbouring cells.
- $2$; $8$; $0.68$
~ This is the row for BCC, which has a single atom in the centre.
+ $4$; $12$; $0.74$
- $6$; $12$; $0.74$
~ It is the hexagonal HCP cell that has six atoms. The CN and the packing fraction are the same, but the count is not.
> $8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$ atoms, each has $12$ nearest neighbours, and the atoms fill $74\,\%$ of the space.

? Why does a metal deform plastically at a much lower stress than would be needed for a whole plane of atoms to slip at once?
- Because there are cracks in the metal, along which a piece breaks off.
~ A dislocation is not a crack; plastic deformation keeps the piece whole.
+ Because a dislocation glides and breaks only one row of bonds at a time.
- Because the bonds in a metal are very weak.
~ Metallic bonds are strong; the theoretical strength of a perfect crystal is very high. Only the stress needed to move a dislocation is small.
> Like a ruck in a tablecloth: a dislocation shifts the plane gradually, row by row, so a small stress is enough.

? A copper wire has a diameter of $1\,\mathrm{mm}$, and the lattice parameter is $0.3615\,\mathrm{nm}$. Approximately how many unit cells are lined up across the diameter?
- about $3\cdot10^{3}$
~ You get this if you write $1\,\mathrm{mm}$ as $10^{-6}\,\mathrm{m}$. A millimetre is $10^{-3}\,\mathrm{m}$.
+ about $3\cdot10^{6}$
- about $3\cdot10^{9}$
~ You get this if you take a nanometre to be $10^{-12}\,\mathrm{m}$. A nanometre is $10^{-9}\,\mathrm{m}$.
> $\dfrac{10^{-3}\,\mathrm{m}}{0.3615\cdot10^{-9}\,\mathrm{m}} \approx 2.8\cdot10^{6}$, that is, a few million cells.

? Iron at room temperature has the BCC lattice with $a = 0.2866\,\mathrm{nm}$. What is the radius of the iron atom?
- $0.143\,\mathrm{nm}$
~ This is $a/2$; it would be so if the atoms touched along the edge of the cube. In BCC they touch along the body diagonal.
- $0.101\,\mathrm{nm}$
~ This is $\tfrac{a\sqrt2}{4}$, the formula for FCC. Iron at room temperature is BCC.
+ $0.124\,\mathrm{nm}$
> In BCC $a\sqrt3 = 4R$, so $R = \dfrac{a\sqrt3}{4} = \dfrac{0.2866\,\mathrm{nm}\cdot\sqrt3}{4} \approx 0.124\,\mathrm{nm}$.

? We slowly heat a piece of iron through $912\,^\circ\mathrm{C}$, where the BCC lattice changes to FCC. What happens to the volume of the piece at the transition (the radius of the atom hardly changes)?
- It increases, because everything expands on heating.
~ Ordinary thermal expansion does apply, but when the lattice changes, the different packing of the atoms prevails.
+ It decreases, because the atoms in FCC fill a larger part of the space.
- It stays the same, because the number of atoms is the same.
~ The same number of atoms can occupy different volumes, depending on how closely they are packed.
> The packing fraction increases from $0.68$ to $0.74$, so the iron shrinks at the transition even though it is being heated. This can be seen on the dilatometer curve of steel.

:::simboli
\rho | density of the metal | \rho = \dfrac{n\,M}{a^3\,N_\mathrm{A}} | g/cm^3
n | number of atoms in the unit cell | n = \dfrac{\rho\, a^3 N_\mathrm{A}}{M} | – | BCC: 2, FCC: 4
M | molar mass | | g/mol
a | lattice parameter (edge length of the cell) | | nm | FCC: a = 2√2 R, BCC: a√3 = 4R; for density in cm
N_\mathrm{A} | Avogadro constant | | mol^{-1} | 6.022 · 10²³ mol⁻¹
N_\mathrm{v} | number of vacancies | | – |
N | total number of atomic sites | | – |
e | Euler's number | | – | e ≈ 2{,}718
Q_\mathrm{v} | vacancy formation energy | | eV |
k | Boltzmann constant | | eV/K | 8.617 · 10⁻⁵ eV/K
T | temperature | | K | we convert °C to kelvins
R | radius of the atom | | nm |
\mathrm{APF} | packing fraction | \mathrm{APF} = \dfrac{n \cdot \tfrac43\pi R^3}{V_\mathrm{c}} | – | BCC 0.68, FCC and HCP 0.74
V_\mathrm{c} | volume of the unit cell | V_\mathrm{c} = a^3 | nm^3 | cubic cell
:::
