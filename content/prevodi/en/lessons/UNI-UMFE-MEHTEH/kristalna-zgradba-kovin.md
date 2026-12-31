---
izvirnik: 9e8a29b7f79e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The aluminium frame of a phone has a mass of approximately $27\,\mathrm{g}$. That is almost exactly one mole of aluminium, that is, about $6 \cdot 10^{23}$ atoms. The density of aluminium is $2.70\,\mathrm{g/cm^3}$. Can you calculate the density just from how big the atoms are and how they are stacked? And why does the frame bend when the phone is dropped, instead of shattering like the glass of the screen?

The answer lies in order. In winter you see six identical arms on a snowflake, because water molecules stack into a regular hexagonal pattern. On a galvanised roadside fence that has stood in the rain for years, you see blotchy “flowers” up to a few centimetres across. Each blotch is one grain of zinc in which the atoms are stacked in the same pattern, only turned differently from the neighbouring grain.

So metals are crystals too. The way the atoms are stacked determines the density, the malleability, the behaviour in the cold and what happens to steel during heat treatment.

## Razlaga

**1. Crystal and lattice.** In a crystal the atoms are arranged in a pattern that repeats in all three directions. We describe this pattern with a **crystal lattice**: the set of points where the centres of the atoms sit. The opposite of a crystal is an **amorphous** substance, for example window glass, which has no order over longer distances.

*Preveri:* is an ice cube crystalline or amorphous? (Crystalline: a snowflake shows its hexagonal lattice.)

**2. The unit cell.** It is enough to describe the smallest building block that fills all of space when stacked side by side: the **unit cell**. For cubic lattices this is a cube with edge $a$, which we call the **lattice parameter**. For metals $a$ is about $0.3\,\mathrm{nm}$. In $1\,\mathrm{mm}$ of iron, approximately $3.5$ million cells line up in a single row.

*Preveri:* is $a$ greater or smaller than the diameter of one atom? (Greater or equal: the corner atoms along an edge must not overlap.)

**3. Sharing atoms.** An atom at a corner of the cube is shared by eight neighbouring cells, so only $\frac{1}{8}$ of the atom belongs to one cell. An atom in the middle of a face is shared by two cells ($\frac{1}{2}$), while an atom at the centre of the cube belongs entirely to the cell.

*Preveri:* how many atoms belong to a cell that has atoms only at the corners? ($8 \cdot \frac{1}{8} = 1$.)

**4. The three lattices of metals.** Most engineering metals have one of three lattices:

| lattice | atoms per cell | neighbours | examples |
|---|---|---|---|
| BCC (body-centred cubic) | 2 | 8 | α-Fe, Cr, W, Mo |
| FCC (face-centred cubic) | 4 | 12 | Al, Cu, Au, Ni, γ-Fe |
| HCP (hexagonal close-packed) | 6 | 12 | Zn, Mg, Ti |

BCC is a cube with an atom at each corner and one at the centre. FCC is a cube with atoms at the corners and in the middle of each of the six faces. HCP is a hexagonal prism made of layers of spheres stacked like oranges on a market stall.

The number of neighbours that touch an atom is called the **coordination number**.

:::premisli
In FCC and HCP an atom has 12 neighbours, in BCC only 8. Predict: in which lattice do the atoms fill space better, and which therefore has the greater density for the same atoms?
---
FCC and HCP. More neighbours means tighter packing: the atoms fill $74\,\%$ of the space, but in BCC only $68\,\%$. That is why iron shrinks at $912\,^\circ\mathrm{C}$, when it changes from BCC to FCC.
:::

**5. Where the atoms touch.** We picture atoms as hard spheres of radius $r$. In BCC they touch along the body diagonal of the cube, which has length $a\sqrt{3}$ and contains four radii. In FCC they touch along the face diagonal, $a\sqrt{2}$, which also measures four radii:

$$a_\mathrm{BCC} = \frac{4r}{\sqrt{3}}$$

$$a_\mathrm{FCC} = 2\sqrt{2}\,r$$

*Preveri:* for the same $r$, which lattice has the longer edge $a$? ($2\sqrt{2} \approx 2.83$ is more than $\frac{4}{\sqrt{3}} \approx 2.31$, so FCC.)

**6. Density from the lattice.** A cell contains $n$ atoms, each with mass $\frac{M}{N_\mathrm{A}}$. We divide the mass of the cell by its volume $a^3$:

$$\rho = \frac{n \cdot M}{N_\mathrm{A} \cdot a^3}$$

Here $n$ is the number of atoms per cell, $M$ the molar mass and $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$ the Avogadro constant.

**7. Allotropy.** The same metal can have different lattices at different temperatures. Up to $912\,^\circ\mathrm{C}$ iron is BCC (ferrite, α-Fe), between $912$ and $1394\,^\circ\mathrm{C}$ it is FCC (austenite, γ-Fe), and then BCC again up to the melting point. The heat treatment of steels is based on this.

The lattice also affects the behaviour in the cold. Metals with FCC (aluminium, copper, austenitic stainless steel) stay tough even at $-196\,^\circ\mathrm{C}$. Many BCC steels, however, become brittle below a certain temperature, so specially tested steels are used for steel bridges and ships in polar seas.

*Preveri:* which lattice does iron have in a hot forge at $1000\,^\circ\mathrm{C}$? (FCC, austenite.)

**8. Defects in crystals.** A real crystal is not perfect. We classify defects by how many dimensions they have:

- **Point defects.** A *vacancy* is an empty site in the lattice. An *interstitial atom* is a small foreign atom squeezed between the lattice atoms, for example carbon in iron. A *substitutional atom* replaces a lattice atom, for example zinc in copper in brass.
- **Line defects: dislocations.** An *edge dislocation* is the edge of an inserted half-plane of atoms that ends in the middle of the crystal. In a *screw* dislocation the planes are twisted around the line like a spiral staircase.
- **Planar defects.** A *grain boundary* separates two grains with differently oriented lattices, like the blotches on a galvanised fence. A *twin boundary* separates two parts of a grain that are mirror images of each other.
- **Volume defects.** Pores, cracks and inclusions (for example oxides or sulfides).

*Preveri:* what kind of defect is a chromium atom in stainless steel? (A substitutional atom, a point defect.)

**9. Why dislocations are so important.** If one atomic plane slipped over another all at once, all the bonds would have to be broken at the same time. This would need a stress a hundred to a thousand times greater than the one measured. A dislocation, however, moves gradually, one row of atoms at a time. Think of a caterpillar on a leaf: it does not lift its whole body at once but sends a hump along it. That is why metals deform plastically at low stresses and the phone frame bends.

:::premisli
We want to strengthen a metal. Why do foreign atoms in the lattice, fine grains or cold working help, even though they are all “defects”?
---
They all hinder the movement of dislocations. Foreign atoms distort the lattice, the direction of the slip planes changes at a grain boundary, and during cold working dislocations multiply and become tangled. Harder movement of dislocations means greater strength but usually lower ductility. Fine grains are an exception, as they also improve toughness.
:::

## Rešeni primeri

### Example 1: a gold grain from a river

In the gravel of a mountain river you find a grain of gold. Gold has the FCC lattice, and the radius of its atom is $r = 0.144\,\mathrm{nm}$. How many atoms belong to one unit cell and what is the lattice parameter?

**Podatki:** FCC lattice, $r = 0.144\,\mathrm{nm}$; 8 atoms at the corners, 6 on the faces
**Iščemo:** number of atoms per cell $n$ and lattice parameter $a$

:::formula
$n = 8 \cdot \frac{1}{8} + 6 \cdot \frac{1}{2}$ and $a = 2\sqrt{2}\,r$
:::

**Rešitev:**

1. Corner atoms: $8 \cdot \frac{1}{8} = 1$, because each is shared by eight cells.
2. Face atoms: $6 \cdot \frac{1}{2} = 3$, because each is shared by two cells.
3. In total: $n = 1 + 3 = 4$.
4. The atoms touch along the face diagonal: $a = 2\sqrt{2} \cdot 0.144\,\mathrm{nm} \approx 0.407\,\mathrm{nm}$.
5. Answer: 4 atoms belong to a gold cell, and its edge measures approximately $0.407\,\mathrm{nm}$.

### Example 2: the density of an iron fence

The iron fence at a weather station is made of ferrite (α-Fe, BCC) at the outdoor temperature. The radius of the iron atom is $r = 0.1241\,\mathrm{nm}$, the molar mass $M = 55.85\,\mathrm{g/mol}$. Calculate the density of iron.

**Podatki:** BCC lattice ($n = 2$), $r = 0.1241\,\mathrm{nm}$, $M = 55.85\,\mathrm{g/mol}$, $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$
**Iščemo:** density $\rho$ in $\mathrm{g/cm^3}$

:::formula
$a = \dfrac{4r}{\sqrt{3}}$, then $\rho = \dfrac{n \cdot M}{N_\mathrm{A} \cdot a^3}$
:::

**Rešitev:**

1. Lattice parameter: $a = \dfrac{4 \cdot 0.1241\,\mathrm{nm}}{\sqrt{3}} \approx 0.2866\,\mathrm{nm}$, because the atoms touch along the body diagonal.
2. Into centimetres, because we want the density in $\mathrm{g/cm^3}$: $0.2866\,\mathrm{nm} = 0.2866 \cdot 10^{-7}\,\mathrm{cm}$.
3. Volume of the cell: $a^3 \approx 2.354 \cdot 10^{-23}\,\mathrm{cm^3}$.
4. Mass of the atoms in the cell: $n \cdot M = 2 \cdot 55.85 = 111.7\,\mathrm{g/mol}$.
5. Denominator: $N_\mathrm{A} \cdot a^3 \approx 14.18\,\mathrm{cm^3/mol}$.
6. $\rho = \dfrac{111.7}{14.18}\,\mathrm{g/cm^3} \approx 7.88\,\mathrm{g/cm^3}$.
7. Answer: the density of iron is approximately $7.88\,\mathrm{g/cm^3}$; the tabulated value is $7.87\,\mathrm{g/cm^3}$.

### Example 3: which lattice does aluminium have?

Let us return to the phone frame. X-ray analysis gives a lattice parameter of $a = 0.4049\,\mathrm{nm}$ and a cubic lattice; the density is $2.70\,\mathrm{g/cm^3}$ and the molar mass $26.98\,\mathrm{g/mol}$. Is the lattice BCC or FCC? How many unit cells are there in a frame with a mass of $27\,\mathrm{g}$?

**Podatki:** $a = 0.4049\,\mathrm{nm}$, $\rho = 2.70\,\mathrm{g/cm^3}$, $M = 26.98\,\mathrm{g/mol}$, $m = 27\,\mathrm{g}$, $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$
**Iščemo:** number of atoms per cell $n$ (and hence the lattice) and number of cells $N_\mathrm{c}$

:::formula
$n = \dfrac{\rho \cdot N_\mathrm{A} \cdot a^3}{M}$, then $N_\mathrm{c} = \dfrac{m}{M} \cdot \dfrac{N_\mathrm{A}}{n}$
:::

**Rešitev:**

1. We rearrange the equation for density, because the unknown is now $n$.
2. $a^3 = (0.4049 \cdot 10^{-7}\,\mathrm{cm})^3 \approx 6.638 \cdot 10^{-23}\,\mathrm{cm^3}$.
3. $\rho \cdot N_\mathrm{A} \cdot a^3 \approx 107.9\,\mathrm{g/mol}$.
4. $n = \dfrac{107.9}{26.98} \approx 4.00$. Four atoms per cell means FCC.
5. Atoms in the frame: $\dfrac{27}{26.98} \cdot 6.022 \cdot 10^{23} \approx 6.03 \cdot 10^{23}$.
6. Cells: $\dfrac{6.03 \cdot 10^{23}}{4} \approx 1.5 \cdot 10^{23}$.
7. Answer: aluminium has the FCC lattice; the frame consists of about $1.5 \cdot 10^{23}$ unit cells.

### Example 4: your turn

What fraction of the volume of a BCC cell is filled by the atoms? This fraction is called the **packing factor** $f$.

**Podatki:** BCC lattice, $n = 2$, $a = \dfrac{4r}{\sqrt{3}}$, the atom is a sphere of radius $r$
**Iščemo:** packing factor $f$

:::formula
$f = \dfrac{n \cdot \frac{4}{3}\pi r^3}{a^3}$
:::

**Rešitev:**

1. Volume of the atoms in the cell: $2 \cdot \frac{4}{3}\pi r^3 = \frac{8}{3}\pi r^3$.
2. Volume of the cell: $a^3 = \dfrac{64\,r^3}{3\sqrt{3}}$, because $(\sqrt{3})^3 = 3\sqrt{3}$.
3. Divide and simplify yourself. The radius $r$ must cancel.

:::premisli
What is $f$ for BCC?
---
$f = \dfrac{\frac{8}{3}\pi r^3 \cdot 3\sqrt{3}}{64\,r^3} = \dfrac{\pi\sqrt{3}}{8} \approx 0.68$. The atoms fill $68\,\%$ of the space, no matter how big they are.
:::

## Pogoste napake

- **Counting every atom as whole.** If you count all the spheres drawn, you get 9 atoms for BCC and 14 for FCC. Wrong: an atom at a corner is shared by 8 cells, an atom on a face by 2. Correct: BCC has 2 and FCC 4 atoms per cell.
- **$a = 2r$ in every cubic lattice.** This holds only for the simple cubic lattice, where the atoms touch along the edge. In BCC they touch along the body diagonal ($a = \frac{4r}{\sqrt{3}}$), in FCC along the face diagonal ($a = 2\sqrt{2}\,r$).
- **“A metal is not a crystal, because it has no faces like quartz.”** The grains are usually too small to see with the naked eye, and each is turned differently. A microscope shows them after etching.
- **A dislocation is a tiny crack.** There is no empty space in a dislocation. It is a line along which the lattice is distorted, but the crystal stays continuous. A crack weakens the metal, whereas the movement of dislocations lets the metal bend without breaking.

## Povzetek

- Metals are crystalline: the atoms form a lattice, described by the unit cell with lattice parameter $a$.
- BCC: 2 atoms per cell, 8 neighbours, $a = \frac{4r}{\sqrt{3}}$, $f = 0.68$ (α-Fe, Cr, W).
- FCC: 4 atoms, 12 neighbours, $a = 2\sqrt{2}\,r$, $f = 0.74$ (Al, Cu, Au, γ-Fe). HCP: 6 atoms, 12 neighbours, $f = 0.74$ (Zn, Mg, Ti).
- Density from the lattice: $\rho = \frac{n M}{N_\mathrm{A} a^3}$.
- Iron is allotropic: BCC (ferrite) up to $912\,^\circ\mathrm{C}$, FCC (austenite) between $912$ and $1394\,^\circ\mathrm{C}$.
- Defects: point (vacancies, interstitial and substitutional atoms), line (dislocations), planar (grain boundaries), volume (pores, inclusions).
- Plastic deformation takes place through the movement of dislocations; everything that hinders them strengthens the metal.

## Za izpit

You need to be able to state:

- the definitions of crystal lattice, unit cell, lattice parameter, coordination number and packing factor;
- for BCC, FCC and HCP the number of atoms per cell, the coordination number, the packing factor and two examples of metals each;
- the derivation of the relationships $a = \frac{4r}{\sqrt{3}}$ (BCC) and $a = 2\sqrt{2}\,r$ (FCC) from the direction in which the atoms touch;
- the derivation of the equation $\rho = \frac{n M}{N_\mathrm{A} a^3}$ and the derivation of the packing factor for BCC and FCC;
- the allotropic forms of iron with the transformation temperatures $912\,^\circ\mathrm{C}$ and $1394\,^\circ\mathrm{C}$;
- the classification of crystal defects by dimension and the role of dislocations in plastic deformation and strengthening.

### Task 1

We heat a rod of pure iron. Just below $912\,^\circ\mathrm{C}$ iron has the BCC lattice with $a_\mathrm{BCC} = 0.2903\,\mathrm{nm}$, and just above this temperature the FCC lattice with $a_\mathrm{FCC} = 0.3647\,\mathrm{nm}$. The molar mass is $M = 55.85\,\mathrm{g/mol}$, $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$. (a) By what percentage does the volume change during the transformation, and by how many millimetres does the length of a rod change if it is $500\,\mathrm{mm}$ long before the transformation? (b) Calculate the density of iron just below the transformation and just above it. (c) Calculate the atomic radius in both lattices and explain why the change in volume is much smaller than predicted by the model of equally large hard spheres.

**Rešitev:**

1. The number of atoms does not change during the transformation, so we compare the volume per atom, $\frac{a^3}{n}$.
2. BCC ($n = 2$): $\dfrac{0.2903^3}{2}\,\mathrm{nm^3} \approx 0.012232\,\mathrm{nm^3}$.
3. FCC ($n = 4$): $\dfrac{0.3647^3}{4}\,\mathrm{nm^3} \approx 0.012127\,\mathrm{nm^3}$.
4. Ratio of the volumes: $\dfrac{0.012127}{0.012232} \approx 0.9914$. The volume decreases by approximately $0.86\,\%$.
5. The length changes with the cube root of this ratio: $\sqrt[3]{0.9914} \approx 0.9971$. The rod shrinks by approximately $0.29\,\%$, that is, by about $1.4\,\mathrm{mm}$.
6. Density of BCC: $a^3 \approx 2.4465 \cdot 10^{-23}\,\mathrm{cm^3}$, $N_\mathrm{A} \cdot a^3 \approx 14.73\,\mathrm{cm^3/mol}$, so $\rho = \dfrac{2 \cdot 55.85}{14.73}\,\mathrm{g/cm^3} \approx 7.58\,\mathrm{g/cm^3}$.
7. Density of FCC: $a^3 \approx 4.8507 \cdot 10^{-23}\,\mathrm{cm^3}$, $N_\mathrm{A} \cdot a^3 \approx 29.21\,\mathrm{cm^3/mol}$, so $\rho = \dfrac{4 \cdot 55.85}{29.21}\,\mathrm{g/cm^3} \approx 7.65\,\mathrm{g/cm^3}$.
8. Atomic radius: in BCC $r = \dfrac{a\sqrt{3}}{4} \approx 0.1257\,\mathrm{nm}$, in FCC $r = \dfrac{a\sqrt{2}}{4} \approx 0.1289\,\mathrm{nm}$.
9. For the same $r$ the ratio of the volumes would equal the ratio of the packing factors, $\dfrac{0.680}{0.740} \approx 0.919$, which would mean a contraction of about $8\,\%$. In reality the atomic radius in FCC is about $2.6\,\%$ greater than in BCC, because an atom with 12 neighbours is slightly further from each of them than an atom with 8 neighbours. This almost cancels the effect of the tighter packing.
10. Answer: (a) the volume decreases by about $0.86\,\%$ and the rod becomes shorter by about $1.4\,\mathrm{mm}$; (b) the density rises from $7.58$ to $7.65\,\mathrm{g/cm^3}$; (c) the radius is $0.1257\,\mathrm{nm}$ in BCC and $0.1289\,\mathrm{nm}$ in FCC, so the hard-sphere model with the same $r$ greatly overestimates the contraction.

### Task 2

Derive the relationship between the lattice parameter $a$ and the atomic radius $r$ for the BCC and FCC lattices. Then derive the packing factor of the FCC lattice and explain why it does not depend on the size of the atom.

**Rešitev:**

1. Model: the atoms are hard spheres of radius $r$ that touch in the direction in which their centres are closest together.
2. BCC: the central atom touches the corner atoms. On the body diagonal lie the radius of a corner atom, the diameter of the central atom and the radius of the opposite corner atom, together $4r$.
3. Body diagonal of the cube: the face diagonal is $a\sqrt{2}$ and forms a right-angled triangle with the edge $a$, so $\sqrt{2a^2 + a^2} = a\sqrt{3}$. From $a\sqrt{3} = 4r$ it follows that $a = \dfrac{4r}{\sqrt{3}}$.
4. FCC: the atom in the middle of a face touches the four corner atoms of the same face. On the face diagonal there are again four radii: $a\sqrt{2} = 4r$, so $a = \dfrac{4r}{\sqrt{2}} = 2\sqrt{2}\,r$.
5. Atoms per FCC cell: $8 \cdot \frac{1}{8} + 6 \cdot \frac{1}{2} = 4$. Their volume is $4 \cdot \frac{4}{3}\pi r^3 = \frac{16}{3}\pi r^3$.
6. Volume of the cell: $a^3 = (2\sqrt{2}\,r)^3 = 16\sqrt{2}\,r^3$.
7. $f = \dfrac{\frac{16}{3}\pi r^3}{16\sqrt{2}\,r^3} = \dfrac{\pi}{3\sqrt{2}} \approx 0.740$.
8. Explanation: $a$ is proportional to $r$, so the volume of the atoms and the volume of the cell are both proportional to $r^3$, and $r$ cancels. The packing factor is a property of the geometry of packing, not of the type of atom; this is why aluminium, copper and gold have the same $f = 0.74$.

### Task 3

State precisely the classification of crystal defects by dimension, with one example for each group. Explain why the measured yield strength of metals is a hundred to a thousand times smaller than the theoretical strength of a perfect crystal, and why alloying, fine grains and cold working strengthen a metal.

**Rešitev:**

1. Point defects (dimension 0): vacancy, interstitial atom (carbon in iron), substitutional atom (zinc in copper).
2. Line defects (dimension 1): dislocations. An edge dislocation is the edge of an inserted half-plane of atoms; in a screw dislocation the planes are twisted around the dislocation line.
3. Planar defects (dimension 2): a grain boundary between two differently oriented grains, a twin boundary.
4. Volume defects (dimension 3): pores, cracks, inclusions of oxides or sulfides.
5. The theoretical strength assumes that a plane slips over the neighbouring one all at once, so that all the bonds in the plane are broken at the same time. In a real crystal, slip takes place through the movement of a dislocation: only one row of bonds along the dislocation line is broken and formed anew at a time. A much smaller stress is enough for this.
6. When a dislocation has passed across the crystal, the part above the slip plane is shifted by one atomic spacing. Plastic deformation is the sum of a very large number of such slips.
7. Strengthening means hindering the movement of dislocations. Foreign atoms distort the lattice around them. At a grain boundary the direction of the slip planes changes, so dislocations stop there; fine grains mean more boundaries. During cold working dislocations multiply and become tangled.
8. Conclusion: the strength of a metal is determined not by the strength of the bonds but by the mobility of dislocations. Strengthening usually reduces ductility; fine grains are an exception, as they also improve toughness.

## Drugače: Na sliki

Draw a square with a side of $4\,\mathrm{cm}$ and, inside it, circles of radius $1.41\,\mathrm{cm}$ at each corner and one at the centre. This is a face of the FCC cell: the circles touch along the diagonal but not along the edge. The diagonal measures $4\sqrt{2} \approx 5.66\,\mathrm{cm}$, which is four radii (up to the rounding of the radius).

Now stack oranges. In the bottom layer each one has six neighbours. The second layer lies in the hollows of the first. If the third layer lies directly above the first (the pattern ABAB), you get HCP. If it lies in the hollows that the second layer has not yet used (ABCABC), you get FCC. Both stackings are equally tight, $74\,\%$.

Draw a dislocation as a grid of vertical lines in which one line coming from the top ends in the middle of the picture. Beside the inserted line, above its end, the neighbouring lines are squeezed together, and below the end they are spread apart. When you push the upper half to the right, the end of the inserted line moves by one position. When it reaches the edge, the upper half has slipped by one atomic spacing.

## Drugače: Bolj natančno

**The packing factor of FCC.** $n = 4$, $a = 2\sqrt{2}\,r$, $a^3 = 16\sqrt{2}\,r^3$:

$$f_\mathrm{FCC} = \frac{4 \cdot \frac{4}{3}\pi r^3}{16\sqrt{2}\,r^3} = \frac{\pi}{3\sqrt{2}} \approx 0.740$$

**Interstitial holes.** In FCC the largest hole (octahedral) has room for a sphere of radius $(\sqrt{2}-1)\,r \approx 0.414\,r$; in γ-Fe this is about $0.053\,\mathrm{nm}$. In BCC the tetrahedral hole is smaller: its radius is about $0.29\,r$, in α-Fe about $0.036\,\mathrm{nm}$. A carbon atom is larger than both, so it expands the lattice. Up to $2.11\,\%$ carbon dissolves in austenite, but only up to $0.022\,\%$ in ferrite. This difference is the key to the hardening of steel.

**The Burgers vector.** We describe a dislocation with the Burgers vector $\vec{b}$: by how much and in which direction the crystal shifts when the dislocation passes across it. For an edge dislocation $\vec{b}$ is perpendicular to the dislocation line, for a screw dislocation parallel to it. Slip takes place on the most densely packed planes in the most densely packed directions. FCC has 12 such slip systems, which are active even at a low stress. This is why FCC metals are very malleable.

**Grain size.** The yield strength increases as the grains get smaller, according to the Hall-Petch relationship $R_\mathrm{e} = \sigma_0 + k_\mathrm{y}/\sqrt{d}$, where $d$ is the average grain diameter. Fine grains increase strength and toughness at the same time.

## Preveri se

? Which line describes the BCC lattice correctly?
- 8 atoms at the corners, 1 at the centre, 9 atoms belong to the cell, 8 neighbours
~ A corner atom is shared by 8 cells, so it contributes only $\frac{1}{8}$ to the cell; in total $1 + 1 = 2$.
+ 8 atoms at the corners, 1 at the centre, 2 atoms belong to the cell, 8 neighbours
- atoms at the corners and on the faces, 4 atoms belong to the cell, 12 neighbours
~ This describes FCC, not BCC.
- atoms at the corners and at the centre, 2 atoms belong to the cell, 12 neighbours
~ The atom at the centre touches only the eight corner atoms; it is FCC and HCP that have 12 neighbours.
> BCC: $8 \cdot \frac{1}{8} + 1 = 2$ atoms; the central atom has 8 nearest neighbours at the corners.

? Approximately how many unit cells of iron ($a \approx 0.29\,\mathrm{nm}$) line up in a single row along $1\,\mathrm{mm}$?
- about $3\,400$
~ You forgot that $1\,\mathrm{mm} = 10^{6}\,\mathrm{nm}$, not $10^{3}\,\mathrm{nm}$.
+ about $3.4$ million
- about $1.2 \cdot 10^{13}$
~ This would be the number of cells in a square of $1\,\mathrm{mm} \times 1\,\mathrm{mm}$, not in a single row.
> $\dfrac{10^{6}\,\mathrm{nm}}{0.29\,\mathrm{nm}} \approx 3.4 \cdot 10^{6}$ cells.

? Why does a metal deform plastically at a stress a hundred to a thousand times smaller than the theoretical strength of a perfect crystal?
- Because the metal contains tiny cracks at which it breaks.
~ Cracks lead to fracture, not to plastic deformation. A dislocation is not a crack; the crystal stays continuous around it.
- Because the metal is amorphous and its atoms have no fixed positions.
~ Metals are crystalline. Amorphous glass does not deform plastically at room temperature but breaks.
+ Because dislocations move gradually and break only one row of bonds at a time.
> The slip of a plane takes place through the movement of a dislocation, much as a hump travels along a caterpillar. This needs only a small stress.

? In a cubic metal the measured lattice parameter is $a = 0.3615\,\mathrm{nm}$ and the atomic radius $r = 0.1278\,\mathrm{nm}$. Which lattice is it?
- simple cubic, because atoms always touch along the edge
~ With $a = 2r$ the edge would be $0.2556\,\mathrm{nm}$. The measured edge is considerably longer, so the atoms do not touch along the edge.
- BCC
~ For BCC we would have $\frac{a}{r} = \frac{4}{\sqrt{3}} \approx 2.31$, but here the ratio is greater.
+ FCC
> $\frac{a}{r} = \frac{0.3615}{0.1278} \approx 2.83 = 2\sqrt{2}$, so FCC. This is copper.

? You are looking for a material for a liquid nitrogen tank ($-196\,^\circ\mathrm{C}$) that will not become brittle in the cold. What do you choose?
- ordinary structural steel with BCC, because it is the hardest
~ It is precisely BCC steels that can become brittle at low temperatures. Hardness is not the same as toughness.
+ an aluminium alloy or austenitic stainless steel with FCC
- any metal, because all metals are always tough thanks to dislocations
~ In BCC the movement of dislocations becomes much harder in the cold, so the toughness drops. The lattice matters.
> FCC has many slip systems that work even at very low temperatures, so aluminium and austenitic steels stay tough.

:::simboli
a | lattice parameter (edge of the unit cell) | | nm
a_\mathrm{BCC} | lattice parameter of the BCC lattice | a = \frac{4r}{\sqrt{3}} | nm
a_\mathrm{FCC} | lattice parameter of the FCC lattice | a = 2\sqrt{2}\,r | nm
r | atomic radius | | nm
n | number of atoms per unit cell | | – | BCC 2, FCC 4, HCP 6
\rho | density | \rho = \frac{n M}{N_\mathrm{A} a^3} | g/cm^3
M | molar mass | | g/mol
N_\mathrm{A} | Avogadro constant | | mol^{-1} | $6.022 \cdot 10^{23}$
N_\mathrm{c} | number of unit cells in the piece | N_\mathrm{c} = \frac{m}{M}\cdot\frac{N_\mathrm{A}}{n} | –
m | mass of the piece | | g
f | packing factor | f = \frac{n \cdot \frac{4}{3}\pi r^3}{a^3} | – | BCC $0.68$, FCC $0.74$
f_\mathrm{FCC} | packing factor of the FCC lattice | f = \frac{\pi}{3\sqrt{2}} | –
:::
