---
izvirnik: ed4879edbc85
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A cabin suitcase has a volume of $40\,\mathrm{L}$. Suppose you fill it with identical marbles. If you only shake them, they occupy about $64\,\%$ of the space, i.e. approximately $25.6\,\mathrm{L}$. If you stack them carefully in layers, like oranges on a market stall, they occupy at most $74\,\%$, which is $29.6\,\mathrm{L}$. You cannot do better, however hard you try. The astronomer Johannes Kepler already suspected that this really is the limit, but it was proved only with the help of a computer.

Atoms in a metal have the same problem. An iron meteorite consists mostly of an alloy of iron and nickel. With X-ray diffraction we measure the distances between the atoms in it without weighing it. From these distances we can calculate the density, the atomic radius and the fraction of empty space. For ionic substances such as halite ($\mathrm{NaCl}$), which has also been found in meteorites, we deduce the size of the ions from the distances.

## Razlaga

**Molecule versus crystal.** A $\mathrm{CH_4}$ molecule has a precisely defined number of atoms: five. A crystal of diamond or iron, however, has no “finite” formula. The same pattern of atoms repeats in three directions until the crystal ends. We therefore do not describe a crystal atom by atom but describe the smallest part that repeats.

**Lattice and unit cell.** Let $\vec a$, $\vec b$, $\vec c$ be three non-coplanar vectors. A **crystal lattice** is the set of points $\vec r = n_1\vec a + n_2\vec b + n_3\vec c$, where $n_1, n_2, n_3$ are integers. A **crystal structure** is obtained when we assign the same group of atoms (the *basis*) to every lattice point.

A **unit cell** is a parallelepiped spanned by $\vec a$, $\vec b$, $\vec c$: by translations through lattice vectors (without rotation) it fills space without gaps or overlaps. We choose the smallest one that still shows the full symmetry of the crystal; for the cubic cells below this is a cube, although an even smaller, oblique cell would exist. For cubic cells it is described by a single length, the **lattice parameter** $a$ (the edge of the cube). Typical values are a few hundred picometres ($1\,\mathrm{pm} = 10^{-12}\,\mathrm{m}$).

**Who shares the atoms.** An atom at a corner is shared by eight cells, so only $\tfrac18$ of the atom belongs to one cell. On a face an atom is shared by two cells, on an edge by four.

| position of the atom | share in one cell |
|---|---|
| corner | $\tfrac18$ |
| edge | $\tfrac14$ |
| face | $\tfrac12$ |
| interior | $1$ |

The number of atoms (or formula units) that belong in full to one cell is called $Z$.

**Three cubic cells, built from their differences.** Let us start with the **simple cubic** cell (sc): atoms only at the corners. $Z = 8 \cdot \tfrac18 = 1$. The atoms touch along the edge, so $a = 2r$. Each atom has 6 nearest neighbours; this number is called the **coordination number** (CN).

Now let us add one atom at the centre of the cube. This is the **body-centred cubic** cell (bcc), $Z = 8 \cdot \tfrac18 + 1 = 2$. The contact is now along the **body diagonal** (of length $a\sqrt3$), on which lie a radius, a diameter and a radius: $a\sqrt3 = 4r$. The CN is 8.

Instead of the centre we can fill the centres of the faces. This is the **face-centred cubic** cell (fcc): $Z = 8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$. The contact is now along the **face diagonal**: $a\sqrt2 = 4r$. The CN is 12. The hexagonal close packing (hcp) is equally dense; the two differ only in the sequence of close-packed layers, which are like the layers of oranges on a stall (ABCABC versus ABAB).

:::premisli
For sc, $a = 2r$. Predict without calculating: in bcc made of the same atoms, is the edge $a$ longer or shorter than $2r$, and why?
---
Longer, because the central atom stands between the corners and pushes them apart. The atoms at neighbouring corners do not touch; the distance between them is greater than $2r$. Only the atoms on the body diagonal touch, so $a\sqrt3 = 4r$.
:::

**Packing density.** This is the fraction of the volume of the cell occupied by the atoms:

$$f = \frac{Z \cdot \tfrac43 \pi r^3}{a^3}$$

When we insert the relationship between $a$ and $r$, $r$ cancels. For fcc $r = a\sqrt2/4$, i.e. $r^3 = 2\sqrt2\,a^3/64$ and $f = 4 \cdot \tfrac43\pi \cdot \dfrac{2\sqrt2\,a^3}{64} \Big/ a^3 = \dfrac{\pi}{3\sqrt2}$. In the same way, from $r = a/2$ we obtain $\pi/6$ for sc, and from $r = a\sqrt3/4$ we obtain $\pi\sqrt3/8$ for bcc. The packing density depends only on the type of cell, not on the size of the atoms:

| cell | $Z$ | CN | $f$ |
|---|---|---|---|
| sc | 1 | 6 | $\pi/6 \approx 0.524$ |
| bcc | 2 | 8 | $\pi\sqrt3/8 \approx 0.680$ |
| fcc (hcp: same CN and $f$) | 4 | 12 | $\pi/(3\sqrt2) \approx 0.740$ |

The value $0.74$ is exactly the limit for the marbles in the introduction.

**Density of the substance.** The mass of one cell is $Z \cdot M / N_\mathrm{A}$ and its volume $a^3$. Therefore

$$\rho = \frac{Z \cdot M}{N_\mathrm{A} \cdot a^3}$$

Because $a$ is in picometres, convert it to centimetres before cubing: $1\,\mathrm{pm} = 10^{-10}\,\mathrm{cm}$.

**Bragg's law.** The lattice parameter is measured by X-ray diffraction. X-rays of wavelength $\lambda$ are reflected with reinforcement from a family of parallel lattice planes with spacing $d$ if and only if $n\lambda = 2d\sin\theta$ ($n$ a natural number, $\theta$ the angle between the ray and the plane). Derivation: a ray reflected from the next deeper plane travels an additional path $2d\sin\theta$; the waves reinforce each other when this difference is an integer multiple of $\lambda$.

A plane is described by its **Miller indices** $(hkl)$: these are integers without a common divisor, proportional to the reciprocals of the intercepts of the plane on the axes, measured in units of $a$, $b$, $c$ (index $0$: the plane is parallel to the axis). In a cubic cell the spacing of the $(hkl)$ planes is $d_{hkl} = a/\sqrt{h^2+k^2+l^2}$.

**Ionic crystal versus metal.** In a metal all the particles are the same. In an ionic crystal there are two kinds of particles with opposite charges and often different sizes. The larger anions form the framework, and the smaller cations sit in the empty spaces (**holes**, or interstices) between them. Which neighbours surround an ion is determined by the radius ratio $r_+/r_-$:

| $r_+/r_-$ | CN | example |
|---|---|---|
| $0.225$ to $0.414$ | 4 | $\mathrm{ZnS}$ (sphalerite) |
| $0.414$ to $0.732$ | 6 | $\mathrm{NaCl}$, $\mathrm{MgO}$ |
| above $0.732$ | 8 | $\mathrm{CsCl}$ |

**The radius ratio rule.** Assumptions: the ions are rigid spheres, the bonding is ionic, and the cation touches all the neighbouring anions. Coordination with CN $k$ is stable as long as $r_+/r_-$ is at least the limiting value at which the anions also touch one another; below it the cation would “rattle” in the hole, while the anions would touch and repel one another, so a smaller CN is adopted. Derivation for CN 6: four of the six anions lie in a square around the cation with side $2r_-$ (at the limit they touch); along the diagonal of the square $2(r_+ + r_-) = 2\sqrt2\,r_-$, i.e. $r_+/r_- = \sqrt2 - 1 \approx 0.414$. For CN 8 (a cube of anions with edge $2r_-$), along the body diagonal $2(r_+ + r_-) = 2\sqrt3\,r_-$, and the limit is $\sqrt3 - 1 \approx 0.732$; for CN 4 (a tetrahedron) the limit is $\sqrt{3/2} - 1 \approx 0.225$. The rule is only a guideline: it often fails for more covalent bonds.

**Holes in fcc.** A hole is **octahedral** if it is surrounded by six atoms at the corners of an octahedron, and **tetrahedral** if it is surrounded by four at the corners of a tetrahedron. In fcc with $N$ atoms there are $N$ octahedral and $2N$ tetrahedral holes. In the cell ($Z = 4$) the octahedral holes are at the centre of the cube and at the midpoints of the edges, $1 + 12 \cdot \tfrac14 = 4$, and the tetrahedral ones at the centres of the eight smaller cubes with edge $a/2$, i.e. $8$.

In the **NaCl structure** the $\mathrm{Cl^-}$ ions form an fcc arrangement, and the $\mathrm{Na^+}$ ions fill all the **octahedral holes** (each surrounded by six anions at the corners of an octahedron): the centres of the edges and the centre of the cube. There are $12 \cdot \tfrac14 + 1 = 4$ $\mathrm{Na^+}$ ions, and likewise 4 $\mathrm{Cl^-}$ ions. So $Z = 4$ formula units. The cation and anion touch along the edge: $a = 2(r_+ + r_-)$.

In the **CsCl structure** the $\mathrm{Cl^-}$ ions are at the corners and one $\mathrm{Cs^+}$ is at the centre. $Z = 1$, the CN is 8, and the contact is along the body diagonal: $a\sqrt3 = 2(r_+ + r_-)$.

:::premisli
At first sight the CsCl cell is the same as the bcc cell. Why do crystallographers say that CsCl is **not** body-centred?
---
In bcc the particle at the centre must be the same as those at the corners, so that when we shift the cell by half the diagonal we obtain the same picture. In CsCl there is $\mathrm{Cs^+}$ at the centre and $\mathrm{Cl^-}$ at the corners. The lattice is therefore simple cubic with two ions per lattice point.
:::

## Rešeni primeri

### Example 1 (easier): the radius of an atom in a meteorite

Kamacite, the main mineral of iron meteorites, has the structure of $\alpha$-iron: bcc with $a = 286.6\,\mathrm{pm}$. How many atoms are there in the unit cell and what is the atomic radius?

**Podatki:** bcc, $a = 286.6\,\mathrm{pm}$
**Iščemo:** $Z$ and the radius $r$

:::formula
$Z = 8 \cdot \tfrac18 + 1$, $\quad a\sqrt3 = 4r \Rightarrow r = \dfrac{a\sqrt3}{4}$
:::

**Rešitev:**

1. The corners contribute $8 \cdot \tfrac18 = 1$ atom and the centre one more: $Z = 2$.
2. The atoms touch on the body diagonal, so we use $a\sqrt3 = 4r$.
3. $r = \dfrac{286.6\,\mathrm{pm} \cdot \sqrt3}{4} \approx 124.1\,\mathrm{pm}$.
4. Answer: there are 2 iron atoms in the cell, and the atomic radius is approximately $124\,\mathrm{pm}$.

### Example 2: density from the lattice parameter

Calculate the density of the kamacite from Example 1, treating it as pure iron.

**Podatki:** $Z = 2$, $a = 286.6\,\mathrm{pm}$, $M(\mathrm{Fe}) = 55.85\,\mathrm{g/mol}$, $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$
**Iščemo:** density $\rho$

:::formula
$\rho = \dfrac{Z \cdot M}{N_\mathrm{A} \cdot a^3}$
:::

**Rešitev:**

1. We convert: $a = 286.6 \cdot 10^{-10}\,\mathrm{cm} = 2.866 \cdot 10^{-8}\,\mathrm{cm}$.
2. Volume of the cell: $a^3 \approx 2.354 \cdot 10^{-23}\,\mathrm{cm^3}$.
3. Mass in the cell: $Z \cdot M = 2 \cdot 55.85 = 111.7\,\mathrm{g/mol}$.
4. Denominator: $6.022 \cdot 2.354 \approx 14.18$ (the powers $10^{23}$ and $10^{-23}$ cancel).
5. $\rho \approx \dfrac{111.7}{14.18}\,\mathrm{g/cm^3} \approx 7.88\,\mathrm{g/cm^3}$.
6. Answer: the density is approximately $7.88\,\mathrm{g/cm^3}$, which agrees with the tabulated density of iron ($7.87\,\mathrm{g/cm^3}$).

### Example 3 (harder): the size of an ion from the density

Halite from a meteorite has a density of $2.165\,\mathrm{g/cm^3}$ and the NaCl structure. The radius of the $\mathrm{Cl^-}$ ion is $181\,\mathrm{pm}$. What is the lattice parameter and what is the radius of the $\mathrm{Na^+}$ ion? Does the radius ratio correspond to CN 6? What fraction of the volume do the ions occupy, and why is this less than $0.74$ although the anions form an fcc arrangement?

**Podatki:** $\rho = 2.165\,\mathrm{g/cm^3}$, $M(\mathrm{NaCl}) = 58.44\,\mathrm{g/mol}$, $Z = 4$, $r_- = 181\,\mathrm{pm}$, $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$
**Iščemo:** $a$, $r_+$, $r_+/r_-$ and the packing density $f$

:::formula
$a^3 = \dfrac{Z \cdot M}{N_\mathrm{A} \cdot \rho}$, $\quad a = 2(r_+ + r_-)$, $\quad f = \dfrac{Z \cdot \tfrac43\pi (r_+^3 + r_-^3)}{a^3}$
:::

**Rešitev:**

1. We rearrange the density equation: $a^3 = \dfrac{4 \cdot 58.44}{6.022 \cdot 10^{23} \cdot 2.165}\,\mathrm{cm^3} \approx 1.793 \cdot 10^{-22}\,\mathrm{cm^3}$.
2. Cube root: $a \approx 5.639 \cdot 10^{-8}\,\mathrm{cm} = 563.9\,\mathrm{pm}$.
3. The ions touch along the edge, so $r_+ + r_- = \dfrac{a}{2} \approx 281.9\,\mathrm{pm}$.
4. $r_+ = 281.9\,\mathrm{pm} - 181\,\mathrm{pm} = 100.9\,\mathrm{pm}$.
5. Ratio: $\dfrac{r_+}{r_-} \approx \dfrac{101}{181} \approx 0.56$; it lies between $0.414$ and $0.732$.
6. Packing density: the cell contains 4 cations and 4 anions, $f = \dfrac{4 \cdot \tfrac43\pi\,(100.9^3 + 181^3)}{563.9^3} \approx 0.650$.
7. Why less than $0.74$: the cation is larger than the octahedral hole ($0.414 \cdot 181\,\mathrm{pm} \approx 75\,\mathrm{pm}$), so it pushes the anions apart. The distance between neighbouring $\mathrm{Cl^-}$ ions is half the face diagonal, $\dfrac{a}{\sqrt2} \approx 398.7\,\mathrm{pm}$, more than $2r_- = 362\,\mathrm{pm}$: the anions do not touch.
8. Answer: $a \approx 564\,\mathrm{pm}$, $r(\mathrm{Na^+}) \approx 101\,\mathrm{pm}$; the ratio $0.56$ does indeed correspond to CN 6. The ions occupy $65\,\%$ of the volume, because $\mathrm{Na^+}$ pushes the fcc arrangement of anions apart.

### Example 4: your turn

$\mathrm{CsCl}$ has the lattice parameter $a = 412.3\,\mathrm{pm}$, and the radius of $\mathrm{Cl^-}$ is $181\,\mathrm{pm}$. What is the radius of $\mathrm{Cs^+}$, and does the radius ratio correspond to CN 8?

**Podatki:** CsCl structure, $a = 412.3\,\mathrm{pm}$, $r_- = 181\,\mathrm{pm}$
**Iščemo:** $r_+$ and $r_+/r_-$

:::formula
$a\sqrt3 = 2(r_+ + r_-)$
:::

**Rešitev:**

1. The contact is along the body diagonal, because $\mathrm{Cs^+}$ is at the centre of the cube.
2. $r_+ + r_- = \dfrac{a\sqrt3}{2} \approx 357.1\,\mathrm{pm}$.
3. Subtract $r_-$ and compare the ratio with the limits in the table:

:::premisli
What is $r_+$ and what is the ratio $r_+/r_-$?
---
$r_+ \approx 357.1 - 181 = 176\,\mathrm{pm}$, ratio $\approx 0.97$. This is above $0.732$, so CN 8 is appropriate.
:::

## Pogoste napake

- **Counting the spheres drawn.** The picture of fcc shows 14 spheres, so “$Z = 14$”. The mistake: the cell shares its corners and faces with its neighbours. Correct: use the weight of each position ($\tfrac18$, $\tfrac14$, $\tfrac12$, $1$), which for fcc gives $Z = 4$.
- **$a = 2r$ everywhere.** This holds only for sc. In bcc and fcc the corners do not touch. Correct: first find the line along which the spheres really touch (edge, face diagonal or body diagonal).
- **CsCl is bcc.** The picture is similar, but there is a different ion at the centre. Correct: the lattice is simple cubic, $Z = 1$ formula unit.
- **Picometres straight into the formula.** Anyone who inserts $a = 286.6$ and divides by $a^3$ without converting gets a density that is wrong by a factor of $10^{30}$. Correct: $1\,\mathrm{pm} = 10^{-10}\,\mathrm{cm}$, and only then cube.
- **Larger atoms, denser packing.** Wrong: $r$ cancels in $f$. Correct: $f$ is determined only by the geometry of the cell; the size of the atoms affects the density $\rho$, not $f$.

## Povzetek

- The unit cell is the smallest part with the full symmetry of the crystal that builds up the whole crystal by stacking; a cubic one is described by its edge $a$.
- Shares: corner $\tfrac18$, edge $\tfrac14$, face $\tfrac12$, interior $1$.
- sc: $Z=1$, $a=2r$, CN 6, $f=0.524$. bcc: $Z=2$, $a\sqrt3=4r$, CN 8, $f=0.680$. fcc: $Z=4$, $a\sqrt2=4r$, CN 12, $f=0.740$ (hcp: same CN and $f$).
- Density: $\rho = Z M/(N_\mathrm{A} a^3)$, $a$ in cm.
- Ionic crystals: the ratio $r_+/r_-$ determines the CN (4, 6, 8). NaCl: fcc of anions, cations in octahedral holes, $Z=4$, $a = 2(r_+ + r_-)$. CsCl: simple cubic, $Z=1$, $a\sqrt3 = 2(r_+ + r_-)$.

## Za izpit

You must be able to state:

- the definitions of crystal lattice, basis, unit cell, lattice parameter, $Z$ and coordination number;
- the relationships between $a$ and $r$ for sc, bcc and fcc with their derivation (along which line the spheres touch), and the derivation of $f$ and $\rho = ZM/(N_\mathrm{A}a^3)$;
- the radius ratio rule with its assumptions and the derivation of the limits $0.225$; $0.414$; $0.732$;
- the number of octahedral and tetrahedral holes in fcc, and the NaCl and CsCl structures (why CsCl is not bcc);
- Bragg's law with its derivation, and $d_{hkl} = a/\sqrt{h^2+k^2+l^2}$.

### Task 1

Chromium has a density of $7.19\,\mathrm{g/cm^3}$, a molar mass of $52.00\,\mathrm{g/mol}$ and a metallic radius of $124.9\,\mathrm{pm}$; $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$. (a) Determine by calculation whether it crystallises in bcc or in fcc. (b) At what angle $2\theta$ does the first-order diffraction from the $(110)$ planes appear if we measure with Cu K$\alpha$ X-rays ($\lambda = 154.06\,\mathrm{pm}$)?

**Rešitev:**

1. If bcc: $a = \dfrac{4r}{\sqrt3} = \dfrac{4 \cdot 124.9\,\mathrm{pm}}{\sqrt3} \approx 288.4\,\mathrm{pm}$, $a^3 \approx 2.400 \cdot 10^{-23}\,\mathrm{cm^3}$.
2. $\rho_\text{bcc} = \dfrac{2 \cdot 52.00\,\mathrm{g/mol}}{6.022 \cdot 10^{23}\,\mathrm{mol^{-1}} \cdot 2.400 \cdot 10^{-23}\,\mathrm{cm^3}} \approx 7.20\,\mathrm{g/cm^3}$.
3. If fcc: $a = 2\sqrt2\,r \approx 353.3\,\mathrm{pm}$, $a^3 \approx 4.409 \cdot 10^{-23}\,\mathrm{cm^3}$, $\rho_\text{fcc} = \dfrac{4 \cdot 52.00}{6.022 \cdot 4.409}\,\mathrm{g/cm^3} \approx 7.83\,\mathrm{g/cm^3}$.
4. The measured $7.19\,\mathrm{g/cm^3}$ agrees with bcc; check: $Z = \dfrac{\rho N_\mathrm{A} a^3}{M} \approx 2.00$.
5. Spacing of the planes: $d_{110} = \dfrac{a}{\sqrt{1^2 + 1^2 + 0^2}} = \dfrac{288.4\,\mathrm{pm}}{\sqrt2} \approx 203.9\,\mathrm{pm}$.
6. Bragg for $n = 1$: $\sin\theta = \dfrac{\lambda}{2d} = \dfrac{154.06\,\mathrm{pm}}{2 \cdot 203.9\,\mathrm{pm}} \approx 0.3778$, $\theta \approx 22.20^\circ$.
7. Answer: chromium is bcc; the $(110)$ diffraction is at $2\theta \approx 44.4^\circ$.

### Task 2

State the radius ratio rule precisely with all its assumptions and derive the limiting value for coordination number 6. Then explain whether you expect the NaCl structure for a binary salt with $r_+ = 63\,\mathrm{pm}$ and $r_- = 180\,\mathrm{pm}$, and show that fcc with $N$ atoms has $N$ octahedral holes.

**Rešitev:**

1. Assumptions: the ions are rigid spheres, the bonding is ionic, the cation touches all its anions. CN $k$ is stable as long as $r_+/r_-$ is at least the limit at which the anions also touch one another.
2. For CN 6 the cation lies at the centre of an octahedron; four anions form a square with side $2r_-$ (at the limit they touch).
3. The diagonal of the square passes through the cation: $2r_- \cdot \sqrt2 = 2(r_+ + r_-)$, so $r_+ = (\sqrt2 - 1)\,r_-$ and the limit is $r_+/r_- = \sqrt2 - 1 \approx 0.414$.
4. For the given salt: $\dfrac{63\,\mathrm{pm}}{180\,\mathrm{pm}} = 0.35 < 0.414$. In an octahedral hole the cation would not reach all six anions.
5. Because $0.35$ is between $0.225$ and $0.414$, the model predicts CN 4 (the cation in tetrahedral holes, e.g. the sphalerite type), not NaCl.
6. Holes: in the fcc cell ($Z = 4$) the octahedral ones are at the centre ($1$) and at the midpoints of the $12$ edges, each shared by four cells: $1 + 12 \cdot \tfrac14 = 4$, i.e. one hole per atom.
7. Answer: the limit for CN 6 is $\sqrt2 - 1 \approx 0.414$; a salt with the ratio $0.35$ will probably not have the NaCl structure but CN 4; in fcc there are as many octahedral holes as atoms.

## Drugače: Na sliki

Draw a square, which is one face of the fcc cube. In each corner draw a quarter of a circle, and in the middle a whole circle. They all touch along the diagonal:

:::risba skica
opis: A square face of the fcc cube with edge a. At each of the four corners is the centre of a circle of radius r, a quarter of which lies in the face. At the centre of the face is a whole circle of radius r. The diagonal of the face passes through three circles that touch along it: a radius r, a diameter 2r and a radius r, 4r in total.
območje: -1,3; -1,6 .. 4,2; 4,1
enota: 50
krog: 0; 0 | 1 | siva
krog: 2,828; 0 | 1 | siva
krog: 0; 2,828 | 1 | siva
krog: 2,828; 2,828 | 1 | siva
krog: 1,414; 1,414 | 1 | modra
pravokotnik: 0; 0 .. 2,828; 2,828 | debelo
črta: 0; 0 -> 2,828; 2,828 | oranžna debelo
napis: 0,354; 0,354 | r | desno
napis: 1,65; 1,2 | 2r | desno
napis: 2,475; 2,475 | r | desno
napis: 1,414; 0 | a | pod
podnapis: A face of fcc: r, 2r and r lie on the diagonal, 4r in total
:::

Count along the diagonal: radius (corner), diameter (middle), radius (corner). In total $4r$, while the diagonal is $a\sqrt2$. For bcc do the same in a section through the body diagonal: a rectangle with sides $a$ and $a\sqrt2$, whose diagonal is $a\sqrt3$.

For NaCl picture a chessboard in three dimensions: the squares alternate, $\mathrm{Na^+}$ and $\mathrm{Cl^-}$, in all directions. Each ion thus has 6 neighbours of the other kind: left, right, front, back, above, below.

## Drugače: Uporaba v stroki

- **Steel.** Below $912\,^\circ\mathrm{C}$ iron is bcc (ferrite), and between $912$ and $1394\,^\circ\mathrm{C}$ it is fcc (austenite). Although fcc is a denser packing, its octahedral holes are larger (radius $0.414\,r$ versus $0.155\,r$ in bcc), so austenite dissolves up to $2.1\,\%$ carbon (by mass), ferrite only about $0.02\,\%$. In quenching, rapidly cooled austenite has no time to expel the carbon, and hard martensite is formed, a distorted (tetragonal) variant of bcc.
- **Phase analysis.** Powder X-ray diffraction is used in the pigment industry, pharmacy and geology to find out which crystalline phase is in a sample. Rutile and anatase are both $\mathrm{TiO_2}$ but have different diffraction angles; the recorded pattern is compared with a database of diffraction patterns. In pharmacy this is how polymorphs of an active ingredient, which differ in solubility, are distinguished.
- **X-ray density.** $\rho = ZM/(N_\mathrm{A}a^3)$ is the density of an ideal crystal. If the measured density is lower, the sample has vacancies or pores; this is how porosity is estimated in ceramics.
- **Batteries.** In the $\mathrm{LiCoO_2}$ cathode the oxide ions are in a close packing, with $\mathrm{Li^+}$ and $\mathrm{Co^{3+}}$ in alternate layers of octahedral holes. During charging lithium leaves its layers, but the framework remains.

## Drugače: Bolj natančno

Derivation of the packing density: into $f = Z \cdot \tfrac43\pi r^3 / a^3$ we insert $r$ expressed in terms of $a$.

- sc: $r = a/2$, $f = 1 \cdot \tfrac43\pi \tfrac{a^3}{8} / a^3 = \tfrac{\pi}{6} \approx 0.524$.
- bcc: $r = a\sqrt3/4$, $f = 2 \cdot \tfrac43\pi \tfrac{3\sqrt3\,a^3}{64} / a^3 = \tfrac{\pi\sqrt3}{8} \approx 0.680$.
- fcc: $r = a\sqrt2/4$, $f = 4 \cdot \tfrac43\pi \tfrac{2\sqrt2\,a^3}{64} / a^3 = \tfrac{\pi}{3\sqrt2} \approx 0.740$.

**Ideal hcp.** In hcp an atom of layer B lies above the centre of a triangle of three atoms of layer A; all four form a regular tetrahedron with edge $2r = a$. The height of the tetrahedron is $a\sqrt{2/3}$, and the distance between two A layers is twice this height, so $c/a = 2\sqrt{2/3} = \sqrt{8/3} \approx 1.633$. Metals with a ratio close to this (Mg $1.62$) are almost ideal spheres; Zn ($1.86$) and Cd deviate.

**Selection rules for diffraction.** In bcc the reflections with odd $h + k + l$ cancel out, because the central atom lies halfway between the planes and scatters in antiphase. The first bcc diffraction is therefore $(110)$, not $(100)$. In fcc only reflections with $h, k, l$ all odd or all even appear: $(111)$, $(200)$, $(220)$. From the sequence of diffractions we can thus determine the type of cell.

**The Kepler conjecture.** That $\pi/(3\sqrt2)$ is the densest packing not only among lattices but among all arrangements of equal spheres was proved by T. Hales (1998) with a computer; a formally verified proof was published in 2017.

## Preveri se

? Which row describes the face-centred cubic cell (fcc)?
- $Z = 14$, CN 12, $f = 0.74$
~ 14 is the number of spheres drawn. The cell shares its corners and faces with its neighbours, so $Z = 4$.
- $Z = 2$, CN 8, $f = 0.68$
~ This is the body-centred cell (bcc), with an atom at the centre of the cube.
+ $Z = 4$, CN 12, $f = 0.74$
- $Z = 4$, CN 6, $f = 0.52$
~ CN 6 and $f = 0.52$ belong to the simple cubic cell, where the atoms touch only along the edges.
> fcc: $8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$ atoms, each has 12 nearest neighbours, and $74\,\%$ of the space is occupied.

? Potassium crystallises in bcc. Approximately what fraction of the volume of the crystal is empty?
- Approximately $26\,\%$
~ This is true for the closest packing (fcc, hcp). bcc is less dense.
+ Approximately $32\,\%$
- Approximately $68\,\%$
~ $68\,\%$ is the fraction **occupied** by atoms, not the empty part.
- It depends on the radius of the potassium atom; without it we cannot estimate it.
~ The radius cancels in the packing density; $f$ depends only on the type of cell.
> For bcc $f \approx 0.68$, so $1 - 0.68 = 0.32$ is empty, approximately a third of the space.

? Why are the atoms at neighbouring corners of the bcc unit cell not in contact?
- Because the atoms in a metal repel one another and always keep a gap.
~ In metals the atoms are tightly packed; the gap between the corners is a consequence of the geometry, not of repulsion.
+ Because the atom at the centre pushes them apart: they touch only along the body diagonal.
- Because the lattice parameter is always $2r$, which is too little for contact.
~ $a = 2r$ holds for the simple cubic cell, where the corners **do touch**. For bcc $a = 4r/\sqrt3 > 2r$.
> On the body diagonal lie a radius, a diameter and a radius: $a\sqrt3 = 4r$. Therefore $a > 2r$ and the corners do not touch.

? Copper has an fcc cell with $a = 361.5\,\mathrm{pm}$. What is the radius of a copper atom?
- $180.8\,\mathrm{pm}$
~ This is $a/2$, as if the atoms touched along the edge (sc). In fcc the contact is on the face diagonal.
- $156.5\,\mathrm{pm}$
~ This is $a\sqrt3/4$, the formula for bcc. Copper is fcc.
+ $127.8\,\mathrm{pm}$
- $255.6\,\mathrm{pm}$
~ This is $a\sqrt2/2$, half the face diagonal. There are four radii on the diagonal, not two.
> $a\sqrt2 = 4r$, so $r = \dfrac{361.5\,\mathrm{pm} \cdot \sqrt2}{4} \approx 127.8\,\mathrm{pm}$.

? Minerals have been found on the surface of Mars, oxides among them. $\mathrm{MgO}$ has the NaCl structure. How many $\mathrm{Mg^{2+}}$ ions and how many $\mathrm{O^{2-}}$ ions belong to one unit cell?
- 13 and 14
~ These are all the spheres drawn. The cell shares its corners, edges and faces with neighbouring cells.
- 6 and 6
~ 6 is the coordination number (the neighbours of one ion), not the number of ions in the cell.
+ 4 and 4
- 1 and 1
~ The CsCl structure has one pair of ions per cell. NaCl is based on fcc, which has 4 lattice points.
> Anions: $8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$. Cations: $12 \cdot \tfrac14 + 1 = 4$. So $Z = 4$ formula units of $\mathrm{MgO}$.

:::simboli
f | packing density (fraction of the volume filled) | f = \frac{Z \cdot \tfrac43 \pi r^3}{a^3} | – | depends only on the type of cell
Z | number of atoms (formula units) in the cell | | – | e.g. body-centred cube: Z = 2
r | atomic radius | | pm | bcc: a√3 = 4r
r_+ | radius of the cation | | pm
r_- | radius of the anion | | pm
a | lattice parameter (edge of the cube) | | pm | 1 pm = 10⁻¹⁰ cm
\rho | density of the substance | \rho = \dfrac{Z \cdot M}{N_\mathrm{A} \cdot a^3} | g/cm^3
M | molar mass | | g/mol
N_\mathrm{A} | Avogadro constant | | 1/mol | 6.022 · 10²³ mol⁻¹
:::
