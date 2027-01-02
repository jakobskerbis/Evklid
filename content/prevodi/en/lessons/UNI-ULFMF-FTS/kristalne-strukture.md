---
izvirnik: 2617676a52e1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A silicon wafer is covered with a mask, suitably oriented square windows are left in the mask, and the wafer is immersed in a hot $\mathrm{KOH}$ solution. Under each window a pit with four flat walls forms. The walls of all the pits have the same slope: $54.7^\circ$. If the same crystal is cut at a different angle, the same solution and a suitably oriented mask give grooves with *vertical* walls.

The chemistry of the solution does not explain this angle. A liquid has no special direction. The angle can be hidden only in the arrangement of the atoms.

The same process is used for solar cells: tiny pyramids on the surface reduce the reflection of light. In Example 2 we will calculate the angle from just two facts: the silicon lattice is cubic, and the planes that dissolve most slowly are those perpendicular to the body diagonals of the cube.

## Razlaga

### Lattice and basis

**Definition.** Let $\vec a_1, \vec a_2, \vec a_3$ be vectors that do not lie in the same plane. A **crystal (Bravais) lattice** is the set of points

$$\vec R = n_1\vec a_1 + n_2\vec a_2 + n_3\vec a_3$$

where $n_1, n_2, n_3$ are integers. The **basis** is a group of atoms that we place in the same way at every lattice point. Lattice and basis together give the **crystal structure**.

A simple test follows from the definition: the view of the lattice is the same from every lattice point, including its *direction*. The atoms in a crystal do not always pass it. In a honeycomb, such as the one formed by the carbon atoms in graphene, the surroundings of all the atoms have the same shape, but for half of them they are rotated:

:::risba skica
opis: Part of a honeycomb made of hexagons. The blue atoms have neighbours to the right, upper left and lower left, and the orange ones to the left, upper right and lower right. A rhombus is marked whose sides run from one blue atom to another; it contains one blue and one orange atom.
območje: -0,4; -2 .. 6,4; 2
enota: 43
lik: 1,50; 0,87 -> 3,00; 0,00 -> 4,50; 0,87 -> 3,00; 1,73 | zelena ozadje
črta: 0,00; -1,73 -> 1,00; -1,73 | siva
črta: 0,00; 0,00 -> 1,00; 0,00 | siva
črta: 1,50; -0,87 -> 2,50; -0,87 | siva
črta: 1,50; -0,87 -> 1,00; 0,00 | siva
črta: 1,50; -0,87 -> 1,00; -1,73 | siva
črta: 3,00; -1,73 -> 4,00; -1,73 | siva
črta: 3,00; -1,73 -> 2,50; -0,87 | siva
črta: 0,00; 1,73 -> 1,00; 1,73 | siva
črta: 1,50; 0,87 -> 2,50; 0,87 | siva
črta: 1,50; 0,87 -> 1,00; 1,73 | siva
črta: 1,50; 0,87 -> 1,00; 0,00 | siva
črta: 3,00; 0,00 -> 4,00; 0,00 | siva
črta: 3,00; 0,00 -> 2,50; 0,87 | siva
črta: 3,00; 0,00 -> 2,50; -0,87 | siva
črta: 4,50; -0,87 -> 5,50; -0,87 | siva
črta: 4,50; -0,87 -> 4,00; 0,00 | siva
črta: 4,50; -0,87 -> 4,00; -1,73 | siva
črta: 6,00; -1,73 -> 5,50; -0,87 | siva
črta: 3,00; 1,73 -> 4,00; 1,73 | siva
črta: 3,00; 1,73 -> 2,50; 0,87 | siva
črta: 4,50; 0,87 -> 5,50; 0,87 | siva
črta: 4,50; 0,87 -> 4,00; 1,73 | siva
črta: 4,50; 0,87 -> 4,00; 0,00 | siva
črta: 6,00; 0,00 -> 5,50; 0,87 | siva
črta: 6,00; 0,00 -> 5,50; -0,87 | siva
črta: 6,00; 1,73 -> 5,50; 0,87 | siva
krog: 0,00; -1,73 | 0,16 | modra polno
krog: 0,00; 0,00 | 0,16 | modra polno
krog: 0,00; 1,73 | 0,16 | modra polno
krog: 1,50; -0,87 | 0,16 | modra polno
krog: 1,50; 0,87 | 0,16 | modra polno
krog: 3,00; -1,73 | 0,16 | modra polno
krog: 3,00; 0,00 | 0,16 | modra polno
krog: 3,00; 1,73 | 0,16 | modra polno
krog: 4,50; -0,87 | 0,16 | modra polno
krog: 4,50; 0,87 | 0,16 | modra polno
krog: 6,00; -1,73 | 0,16 | modra polno
krog: 6,00; 0,00 | 0,16 | modra polno
krog: 6,00; 1,73 | 0,16 | modra polno
krog: 1,00; -1,73 | 0,16 | oranžna polno
krog: 1,00; 0,00 | 0,16 | oranžna polno
krog: 1,00; 1,73 | 0,16 | oranžna polno
krog: 2,50; -0,87 | 0,16 | oranžna polno
krog: 2,50; 0,87 | 0,16 | oranžna polno
krog: 4,00; -1,73 | 0,16 | oranžna polno
krog: 4,00; 0,00 | 0,16 | oranžna polno
krog: 4,00; 1,73 | 0,16 | oranžna polno
krog: 5,50; -0,87 | 0,16 | oranžna polno
krog: 5,50; 0,87 | 0,16 | oranžna polno
črta: 1,50; 0,87 -> 3,00; 0,00 -> 4,50; 0,87 -> 3,00; 1,73 -> 1,50; 0,87 | zelena debelo
podnapis: The honeycomb: the basis of the lattice has two atoms (blue and orange)
:::

The lattice points are therefore only the blue atoms (or only the orange ones), and the basis has two atoms.

*Preizkus:* in $\mathrm{CsCl}$ one ion is at the corners of the cube and the other at the centre. Is the lattice body-centred? No: the two ions are different. The lattice is simple cubic, and the basis is a pair of ions.

### Unit cell

**Definition.** A **primitive cell** is a part of space that, when translated through all the lattice vectors, fills space without overlaps or gaps. It contains exactly one lattice point. The **conventional** cell is larger; we choose it because it shows the symmetry.

We can choose the primitive cell in many ways, but all of them have the same volume, since each lattice point has an equal share of space:

$$V_0 = \lvert\vec a_1\cdot(\vec a_2\times\vec a_3)\rvert$$

In a face-centred cubic lattice (fcc) with cube edge $a$ we choose the vectors from a corner to the centres of three faces, $\frac{a}{2}(0, 1, 1)$, $\frac{a}{2}(1, 0, 1)$ and $\frac{a}{2}(1, 1, 0)$. The scalar triple product gives $V_0 = \frac{a^3}{4}$. The cube therefore has four lattice points, as we also find by counting corners and faces: $8 \cdot \frac{1}{8} + 6 \cdot \frac{1}{2} = 4$.

A special primitive cell that *keeps* the symmetry is the **Wigner-Seitz cell**: all the points that are closer to the chosen lattice point than to any other. It is bounded by planes that bisect the lines joining the point to its neighbours.

### Seven systems and the forbidden five

Lattices are classified by their symmetry into **seven crystal systems** and, with additional points at the centre or on the faces, into **fourteen Bravais lattices**:

| system | edges | angles |
|---|---|---|
| cubic | $a = b = c$ | all $90^\circ$ |
| tetragonal | $a = b \ne c$ | all $90^\circ$ |
| orthorhombic | different | all $90^\circ$ |
| hexagonal | $a = b \ne c$ | $90^\circ, 90^\circ, 120^\circ$ |
| trigonal | $a = b = c$ | equal, not $90^\circ$ |
| monoclinic | different | two $90^\circ$ |
| triclinic | different | different |

Here the sign $\ne$ means that the symmetry does not require equality. The trigonal system is described with a rhombohedral cell; trigonal crystals can also have a hexagonal lattice. In the order of the rows of the table, the number of lattices is $3 + 2 + 4 + 1 + 1 + 2 + 1 = 14$.

**Theorem.** If a rotation through an angle $\frac{360^\circ}{n}$ maps a three-dimensional lattice onto itself, $n$ can only be $1$, $2$, $3$, $4$ or $6$.

**Proof.** The rotation maps each of $\vec a_1, \vec a_2, \vec a_3$ to a lattice vector, that is, to an integer combination of the same three. The matrix of the rotation in this basis therefore has integer entries and an integer trace. The trace is the same in every basis; in an orthogonal one with the $z$ axis along the axis of rotation it is $1 + 2\cos\varphi$. Therefore $2\cos\varphi$ is an integer: $-2$, $-1$, $0$, $1$ or $2$. The corresponding angles are $180^\circ$, $120^\circ$, $90^\circ$, $60^\circ$ and $360^\circ$. $\blacksquare$

*Preizkus:* a fivefold axis? $2\cos 72^\circ \approx 0.618$ is not an integer.

### How densely atoms are packed

The **packing density** $f$ is the fraction of the volume occupied by identical spheres when the closest ones touch. You know the derivations for metals from the lessons on crystal structure: you find the direction of contact and express the radius $r$ in terms of $a$. In the table sc is the simple cubic, bcc the body-centred cubic and fcc the face-centred cubic structure; we count the atoms in a cube with edge $a$.

| packing | atoms / neighbours | $f$ |
|---|---|---|
| sc | $1$ / $6$ | $0.52$ |
| bcc | $2$ / $8$ | $0.68$ |
| fcc | $4$ / $12$ | $0.74$ |
| diamond | $8$ / $4$ | $0.34$ |

The exact values are, in order, $\frac{\pi}{6}$, $\frac{\pi\sqrt3}{8}$, $\frac{\pi}{3\sqrt2}$ and $\frac{\pi\sqrt3}{16}$.

What is new is the **diamond structure**, in which silicon and germanium crystallise: an fcc lattice with two atoms in the basis, at $(0, 0, 0)$ and at $\frac{a}{4}(1, 1, 1)$. The distance between nearest neighbours is $\frac{a\sqrt3}{4} = 2r$. Hence $r = \frac{a\sqrt3}{8}$ and

$$f = \frac{8 \cdot \frac{4}{3}\pi r^3}{a^3} = \frac{\pi\sqrt3}{16}$$

The packing is loose because the number of neighbours is determined by four directed bonds and not by a tendency towards close packing. If the two atoms in the basis are different, for example $\mathrm{Ga}$ and $\mathrm{As}$, we get the **sphalerite** structure.

The hexagonal close-packed structure (hcp) has the same $f$ as fcc, but it is not a Bravais lattice: its basis has two atoms. For touching spheres $\frac{c}{a} = \sqrt{\frac{8}{3}} \approx 1.633$.

### Directions and planes

**Definition.** The **direction** $[uvw]$ is the direction of the vector $u\vec a + v\vec b + w\vec c$ with the smallest integers. A plane that does not pass through the origin cuts off intercepts on the axes; we measure them in units of $a$, $b$, $c$. The smallest integers in the ratio of the *reciprocals* of the intercepts are the **Miller indices** $(hkl)$ of this plane and of all planes parallel to it. An intercept at infinity corresponds to $0$. We write a minus sign above the digit: $[1\bar10]$.

All directions equivalent by symmetry are denoted by $\langle uvw\rangle$, and planes by $\{hkl\}$.

:::risba skica
opis: Three cubes with planes drawn in them. In the first, the face turned towards the viewer is shaded, the (100) plane. In the second, the (110) plane runs diagonally through two vertical edges, front left and back right. In the third, the (111) plane passes through the three corners adjacent to the origin and is an equilateral triangle.
območje: -0,5; -0,75 .. 4,65; 1,15
enota: 58
lik: -0,40; -0,30 -> 0,60; -0,30 -> 0,60; 0,70 -> -0,40; 0,70 | modra polno
črta: 0,00; 0,00 -> 0,00; 1,00 | siva črtkano
črta: 0,00; 0,00 -> 1,00; 0,00 | siva črtkano
črta: 0,00; 0,00 -> -0,40; -0,30 | siva črtkano
črta: 0,00; 1,00 -> 1,00; 1,00 | siva
črta: 0,00; 1,00 -> -0,40; 0,70 | siva
črta: 1,00; 0,00 -> 1,00; 1,00 | siva
črta: 1,00; 0,00 -> 0,60; -0,30 | siva
črta: 1,00; 1,00 -> 0,60; 0,70 | siva
črta: -0,40; -0,30 -> -0,40; 0,70 | siva
črta: -0,40; -0,30 -> 0,60; -0,30 | siva
črta: -0,40; 0,70 -> 0,60; 0,70 | siva
črta: 0,60; -0,30 -> 0,60; 0,70 | siva
napis: 0,30; -0,55 | (100) | sredina
lik: 1,35; -0,30 -> 2,75; 0,00 -> 2,75; 1,00 -> 1,35; 0,70 | modra polno
črta: 1,75; 0,00 -> 1,75; 1,00 | siva črtkano
črta: 1,75; 0,00 -> 2,75; 0,00 | siva črtkano
črta: 1,75; 0,00 -> 1,35; -0,30 | siva črtkano
črta: 1,75; 1,00 -> 2,75; 1,00 | siva
črta: 1,75; 1,00 -> 1,35; 0,70 | siva
črta: 2,75; 0,00 -> 2,75; 1,00 | siva
črta: 2,75; 0,00 -> 2,35; -0,30 | siva
črta: 2,75; 1,00 -> 2,35; 0,70 | siva
črta: 1,35; -0,30 -> 1,35; 0,70 | siva
črta: 1,35; -0,30 -> 2,35; -0,30 | siva
črta: 1,35; 0,70 -> 2,35; 0,70 | siva
črta: 2,35; -0,30 -> 2,35; 0,70 | siva
napis: 2,05; -0,55 | (110) | sredina
lik: 3,10; -0,30 -> 4,50; 0,00 -> 3,50; 1,00 | modra polno
črta: 3,50; 0,00 -> 3,50; 1,00 | siva črtkano
črta: 3,50; 0,00 -> 4,50; 0,00 | siva črtkano
črta: 3,50; 0,00 -> 3,10; -0,30 | siva črtkano
črta: 3,50; 1,00 -> 4,50; 1,00 | siva
črta: 3,50; 1,00 -> 3,10; 0,70 | siva
črta: 4,50; 0,00 -> 4,50; 1,00 | siva
črta: 4,50; 0,00 -> 4,10; -0,30 | siva
črta: 4,50; 1,00 -> 4,10; 0,70 | siva
črta: 3,10; -0,30 -> 3,10; 0,70 | siva
črta: 3,10; -0,30 -> 4,10; -0,30 | siva
črta: 3,10; 0,70 -> 4,10; 0,70 | siva
črta: 4,10; -0,30 -> 4,10; 0,70 | siva
napis: 3,80; -0,55 | (111) | sredina
podnapis: The origin is at the back bottom left, the x axis points towards the viewer, y to the right, z upwards
:::

*Preizkus:* a plane cuts the axes at $a$ and $2a$ and is parallel to the third. The reciprocals are $1$, $\frac{1}{2}$, $0$, and the indices $(210)$.

**Theorem.** In a *cubic* crystal the direction $[hkl]$ is perpendicular to the $(hkl)$ planes. The spacing between adjacent planes of the family, drawn through the corners of the cubes, is

$$d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}}$$

**Proof.** The plane with intercepts $\frac{a}{h}$, $\frac{a}{k}$, $\frac{a}{l}$ has the equation $hx + ky + lz = a$. In rectangular coordinates its normal is $(h, k, l)$, which is the direction $[hkl]$. At the corners of the cubes $hx + ky + lz$ is an integer multiple of $a$, so the adjacent plane of the family passes through the origin. The distance from the origin is $\frac{a}{\sqrt{h^2 + k^2 + l^2}}$. $\blacksquare$

The angle between two planes is therefore the angle between their normals:

$$\cos\alpha = \frac{h_1h_2 + k_1k_2 + l_1l_2}{\sqrt{h_1^2 + k_1^2 + l_1^2}\,\sqrt{h_2^2 + k_2^2 + l_2^2}}$$

In centred lattices there can be further planes between these, equally occupied by atoms; in fcc the $(100)$ layers are $\frac{a}{2}$ apart. In other systems the theorem on perpendicularity does not hold in general. In the hexagonal system we often write four indices $(hkil)$ with $i = -(h + k)$, so that equivalent planes can also be recognised from their numbers.

### Turn the plane

Choose where the plane cuts the axes of the cube, and predict its indices. Start with three finite intercepts, then move one to infinity and finally one to the negative side of its axis. After each prediction compare the intercepts, their reciprocals and the indices.

:::skica ravnine-in-odseki/odseki
opis: Interactive sketch. A cube with axes x, y and z; the student moves the intercepts of a plane on the axes and predicts the Miller indices. For intercepts 1, one half and 1 the indices are 1, 2, 1. For intercepts 1, infinity and one half they are 1, 0, 2. For intercepts 1, minus 1 and 2 they are 2, minus 2, 1, and the spacing between adjacent planes of the family is one third of the edge. The cube also shows parallel planes with the same indices and the direction perpendicular to them.
:::

The angles between planes decide the shape of pits in silicon. The $\mathrm{KOH}$ solution dissolves the $\{111\}$ planes much more slowly than the others, so they remain as walls. First find the angle between $\{111\}$ and the surface, and only then predict the depth. The opening in the mask is $160\,\mathrm{\mu m}$ wide; the calculation for a different width is in Example 2.

:::skica ravnine-in-odseki/jedkanje
opis: Interactive sketch. Cross-section of a silicon wafer with an opening in the mask 160 micrometres wide. On a wafer with a (100) surface the walls are inclined at 54.7 degrees and meet 113 micrometres down; there etching almost stops. On a (110) wafer the two walls of a suitably oriented groove are vertical, and the bottom goes on down to 150 micrometres. The student first predicts the depth.
:::

:::premisli
The atoms in the $(111)$ plane of an fcc lattice are more densely packed than in the $(100)$ plane. What can you say about the spacings between the layers without any calculation, and why?
---
There is only one volume density of atoms. It equals the planar density divided by the spacing between the layers, whichever family we choose. More densely occupied layers must therefore be further apart. In fcc the spacing between the $(111)$ layers is $\frac{a}{\sqrt3} \approx 0.58a$, and between the $(100)$ layers $0.50a$.
:::

### From crystal to sheet: textures

A piece of metal is usually a **polycrystal**, made up of many grains. If the grains are oriented at random, the properties are on average the same in all directions. If their orientations are not evenly distributed, the material has a **texture**. For rolled sheet we use the notation $\{hkl\}\langle uvw\rangle$, which means: the $\{hkl\}$ planes are parallel to the sheet, and the $\langle uvw\rangle$ directions point along the rolling direction.

Iron shows how important this is. Its crystals are most easily magnetised along the edges of the cube, in the $\langle100\rangle$ directions. A single crystal magnetised along such an edge is already saturated in a field below $100\,\mathrm{A/m}$. A polycrystal with grains in all directions needs approximately $2 \cdot 10^5\,\mathrm{A/m}$, because the magnetisation in the grains must be turned away from the easy directions. In the core of a transformer the magnetic field runs along the sheet. A favourable texture is therefore one in which an edge of the cube points in this direction.

### The ionic crystal: energy from geometry

$\mathrm{NaCl}$ has an fcc lattice and a basis consisting of a $\mathrm{Na^+}$ ion at $(0, 0, 0)$ and a $\mathrm{Cl^-}$ ion at $\frac{a}{2}(1, 0, 0)$. The smallest distance between two ions is $r_0 = \frac{a}{2}$. Each ion has $6$ neighbours of opposite charge at $r_0$, $12$ of the same charge at $r_0\sqrt2$, $8$ of opposite charge at $r_0\sqrt3$, and so on. The electrical energy per ion pair is

$$E_{\mathrm{el}} = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r}$$

$$\alpha = 6 - \frac{12}{\sqrt2} + \frac{8}{\sqrt3} - \frac{6}{2} + \dots$$

**Definition.** The number $\alpha$ is the **Madelung constant**. It depends only on the *geometry* of the structure:

| structure | neighbours | $\alpha$ |
|---|---|---|
| $\mathrm{CsCl}$ | $8$ | $1.763$ |
| $\mathrm{NaCl}$ | $6$ | $1.748$ |
| sphalerite | $4$ | $1.638$ |

Since $\alpha > 1$, a pair in the crystal is bound more strongly than an isolated pair at the same distance. We must not add up the series in order of increasing distance: the partial sums $6$; $-2.49$; $2.13$; $-0.87$ do not settle down (see “In more detail”).

The ions do not come arbitrarily close, because their electron clouds repel each other. The **Born model** describes the repulsion with the term $\frac{B}{r^n}$:

$$E(r) = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r} + \frac{B}{r^n}$$

In equilibrium $E'(r_0) = 0$, so $B = \frac{\alpha e_0^2}{4\pi\varepsilon_0}\cdot\frac{r_0^{n-1}}{n}$. We substitute this:

$$E_0 = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r_0}\left(1 - \frac{1}{n}\right)$$

:::risba graf
opis: The energy per ion pair in sodium chloride as a function of the smallest distance between the ions. At small distances it falls steeply, it has a minimum of minus 7.8 electronvolts at 0.282 nanometres, and then it rises slowly towards zero. The dashed curve is the electrical energy alone, which reaches minus 8.9 electronvolts at the same distance.
x: 0,2 .. 0,8 | 0,1 | r (nm)
y: -11 .. 3 | 2 | energy (eV)
f: -2,5165/x+0,0000606/x^7,78 | modra debelo | 0,207 .. 0,8
f: -2,5165/x | siva črtkano | 0,23 .. 0,8
točka: 0,282; -7,78 | (0,282; −7,78) | desno pod
podnapis: Solid line: attraction and repulsion; dashed: attraction only
:::

Repulsion therefore takes away only about one eighth of the electrical energy, although it is what determines the distance.

:::premisli
The $\mathrm{CsCl}$ structure has a larger Madelung constant than the $\mathrm{NaCl}$ structure. Why, then, does table salt not crystallise in it?
---
We may compare the energies only at *their own* equilibrium distances. In the $\mathrm{CsCl}$ structure an ion is repelled by eight neighbours instead of six, so the equilibrium distance is larger. If the repulsion is proportional to the number of neighbours and $n = 8$, then $\lvert E_0\rvert$ is proportional to $\alpha^{8/7}/z^{1/7}$, where $z$ is the number of neighbours. For the $\mathrm{NaCl}$ structure it is approximately $3\,\%$ larger. The difference is small, so for other salts the omitted contributions may tip the balance the other way.
:::

## Rešeni primeri

The examples use $N_A = 6.02214 \cdot 10^{23}\,\mathrm{mol^{-1}}$ and $\frac{e_0^2}{4\pi\varepsilon_0} = 1.43996\,\mathrm{eV\,nm} = 2.30708 \cdot 10^{-28}\,\mathrm{J\,m}$.

### Example 1 (easier): silicon in numbers

The edge of the conventional cell of silicon is $543.102\,\mathrm{pm}$, and the molar mass is $28.085\,\mathrm{g/mol}$. Calculate the number of atoms in a cubic metre, the density and the distance between nearest-neighbour atoms.

**Podatki:** $a = 5.43102 \cdot 10^{-10}\,\mathrm m$, $M = 0.028085\,\mathrm{kg/mol}$, diamond structure
**Iščemo:** $n_a$, $\varrho$, $d$

:::formula
$n_a = \dfrac{8}{a^3}$, $\quad \varrho = \dfrac{n_aM}{N_A}$, $\quad d = \dfrac{a\sqrt3}{4}$
:::

**Rešitev:**

1. The cube contains $4$ lattice points, each with $2$ atoms, $8$ in total.
2. $n_a = \dfrac{8}{(5.43102 \cdot 10^{-10})^3} \approx 4.994 \cdot 10^{28}$ (in $\mathrm{m^{-3}}$).
3. $\varrho = \dfrac{4.994 \cdot 10^{28} \cdot 0.028085}{6.02214 \cdot 10^{23}} \approx 2329$ (in $\mathrm{kg/m^3}$).
4. $d = \dfrac{543.102 \cdot \sqrt3}{4} \approx 235.2$ (in $\mathrm{pm}$).
5. Answer: $5.0 \cdot 10^{28}$ atoms per cubic metre, a density of $2.33\,\mathrm{g/cm^3}$, the same as in tables, and a distance of $235\,\mathrm{pm}$.

### Example 2: the secret of the angle $54.7^\circ$

A $\mathrm{KOH}$ solution etches silicon at $\{100\}$ planes up to $400$ times faster than at $\{111\}$ planes. (a) What is the slope of the walls of a pit on a wafer with a $(100)$ surface? (b) How deep is the pit when the walls under a square window with side $100\,\mathrm{\mu m}$ (made-up value) meet? The sides of the window are parallel to the $\langle110\rangle$ directions, along which the $\{111\}$ planes intersect the surface. (c) Why are vertical walls possible on a $(110)$ wafer?

**Podatki:** surface $(100)$ or $(110)$, walls $\{111\}$, $w = 100\,\mathrm{\mu m}$
**Iščemo:** the angle $\alpha$, the depth $t$

:::formula
$\cos\alpha = \dfrac{h_1h_2 + k_1k_2 + l_1l_2}{\sqrt{h_1^2 + k_1^2 + l_1^2}\,\sqrt{h_2^2 + k_2^2 + l_2^2}}$
:::

**Rešitev:**

1. In a pit the fast planes disappear and the slowest remain. The walls are $\{111\}$.
2. (a) $\cos\alpha = \dfrac{1 \cdot 1 + 0 \cdot 1 + 0 \cdot 1}{1 \cdot \sqrt3} = \dfrac{1}{\sqrt3}$, so $\alpha \approx 54.7^\circ$. The planes $(111)$, $(1\bar11)$, $(11\bar1)$ and $(1\bar1\bar1)$ give the same angle: hence the four identical walls.
3. (b) Opposite walls meet below the middle of the window, $\tan\alpha = \sqrt2$:
   $$t = \frac{w}{2}\tan\alpha = \frac{100\,\mathrm{\mu m}}{2} \cdot \sqrt2 \approx 70.7\,\mathrm{\mu m}$$
4. (c) For $(110)$ and $(1\bar11)$ the numerator is $1 \cdot 1 + 1 \cdot (-1) + 0 \cdot 1 = 0$, and the angle is $90^\circ$.
5. Answer: $54.7^\circ$, depth $71\,\mathrm{\mu m}$; for a $(110)$ wafer two families of $\{111\}$ planes are perpendicular to the surface. The lattice parameter has cancelled: the angle is a property of cubic symmetry, not of silicon.

### Example 3 (exam level): the binding of sodium chloride

$\mathrm{NaCl}$ has $r_0 = 0.2820\,\mathrm{nm}$ and a bulk modulus of $K = 24.0\,\mathrm{GPa}$. (a) Express $K$ with the Born model. (b) Find the exponent $n$. (c) Calculate the energy per pair and per mole. (d) Compare it with the measured value.

**Podatki:** $r_0 = 2.820 \cdot 10^{-10}\,\mathrm m$, $K = 2.40 \cdot 10^{10}\,\mathrm{Pa}$, $\alpha = 1.7476$
**Iščemo:** $n$, $E_0$

:::formula
$K = V\,\dfrac{\mathrm d^2E}{\mathrm dV^2}$, $\quad E_0 = -\alpha\,\dfrac{e_0^2}{4\pi\varepsilon_0r_0}\left(1 - \dfrac{1}{n}\right)$
:::

**Rešitev:**

1. (a) A cube of volume $8r^3$ contains four pairs, so per pair $V = 2r^3$ and $\frac{\mathrm dV}{\mathrm dr} = 6r^2$. In equilibrium $E'(r_0) = 0$, so $\frac{\mathrm d^2E}{\mathrm dV^2} = \frac{E''(r_0)}{(6r_0^2)^2}$.
2. Differentiating twice gives $E''(r_0) = \frac{\alpha e_0^2}{4\pi\varepsilon_0}\cdot\frac{n - 1}{r_0^3}$, so
   $$K = \frac{\alpha e_0^2}{4\pi\varepsilon_0}\cdot\frac{n - 1}{18\,r_0^4}$$
3. (b) $18Kr_0^4 \approx 2.732 \cdot 10^{-27}\,\mathrm{J\,m}$ and $\frac{\alpha e_0^2}{4\pi\varepsilon_0} \approx 4.032 \cdot 10^{-28}\,\mathrm{J\,m}$, so $n - 1 = \dfrac{2.732 \cdot 10^{-27}}{4.032 \cdot 10^{-28}} \approx 6.78$ and $n \approx 7.78$.
4. (c) Attraction: $\dfrac{1.7476 \cdot 1.43996}{0.2820} \approx 8.924$ (in $\mathrm{eV}$).
   $$E_0 = -8.924 \cdot \left(1 - \frac{1}{7.78}\right) \approx -7.78\,\mathrm{eV}$$
5. Per mole this is $7.78 \cdot 96.485 \approx 751$ (in $\mathrm{kJ/mol}$).
6. (d) We do not measure it directly; we obtain it from a cycle of processes. We decompose the crystal into the elements ($411.1$), vaporise the sodium ($107.5$) and ionise it ($495.8$), make atoms from chlorine molecules ($121.3$) and add an electron to each ($-348.6$). The data are in $\mathrm{kJ/mol}$ at $298\,\mathrm K$ (NIST):
   $$411.1 + 107.5 + 495.8 + 121.3 - 348.6 \approx 787$$
7. This is an *enthalpy*. It includes the work done at constant pressure by the two moles of ion gas that are formed, approximately $5\,\mathrm{kJ/mol}$. The *energy* is therefore approximately $782\,\mathrm{kJ/mol}$, and our model is $4\,\%$ lower. Among other things it has left out the van der Waals attraction, which increases the binding, and the zero-point vibration, which decreases it. In textbooks you will also find $764$ or $769\,\mathrm{kJ/mol}$. Differences this large are not explained by going from energy to enthalpy, so check from which data the value was calculated.
8. Answer: $n \approx 7.8$, binding energy $7.8\,\mathrm{eV}$ per pair or $751\,\mathrm{kJ/mol}$.

### Example 4: your turn – sheet for a transformer

Iron sheet has a texture with the $(110)$ planes parallel to the sheet and the $[001]$ direction along the rolling direction. The anisotropy energy tells us how much energy it costs to turn the magnetisation away from the easy direction. Its density is $w_a = K_1(\alpha_1^2\alpha_2^2 + \alpha_2^2\alpha_3^2 + \alpha_3^2\alpha_1^2)$ with $K_1 = 4.8 \cdot 10^4\,\mathrm{J/m^3}$; $\alpha_i$ are the cosines of the angles between the magnetisation and the edges of the cube. Compare magnetisation in the directions $[001]$, $[1\bar10]$ and $[1\bar11]$.

**Podatki:** the directions, $K_1 = 4.8 \cdot 10^4\,\mathrm{J/m^3}$
**Iščemo:** the angle to the rolling direction and $w_a$

:::formula
$\alpha_1 = \dfrac{u}{\sqrt{u^2 + v^2 + w^2}}$ and similarly for $\alpha_2$, $\alpha_3$
:::

**Rešitev:**

1. All three directions lie in the sheet, since the dot product with the normal $[110]$ is zero: $0$; $1 - 1$; $1 - 1$.
2. The angle between $[1\bar11]$ and $[001]$: $\cos\alpha = \dfrac{1}{\sqrt3}$, so $54.7^\circ$. The direction $[1\bar10]$ is perpendicular to $[001]$.
3. Continue on your own: for each direction write down the three cosines and calculate $w_a$.

:::premisli
The anisotropy energy of iron is $K_1(\alpha_1^2\alpha_2^2 + \alpha_2^2\alpha_3^2 + \alpha_3^2\alpha_1^2)$, $K_1 = 4.8 \cdot 10^4\,\mathrm{J/m^3}$. What is it for magnetisation in the directions $[001]$, $[1\bar10]$ and $[1\bar11]$? In which direction should the magnetic flux run?
---
$[001]$: cosines $0, 0, 1$, energy $0$. $[1\bar10]$: $\frac{1}{\sqrt2}, -\frac{1}{\sqrt2}, 0$, energy $\frac{K_1}{4} = 1.2 \cdot 10^4\,\mathrm{J/m^3}$. $[1\bar11]$: all of magnitude $\frac{1}{\sqrt3}$, energy $3 \cdot \frac{K_1}{9} = 1.6 \cdot 10^4\,\mathrm{J/m^3}$. The flux should run along the rolling direction, which is $[001]$. The most unfavourable direction is not the perpendicular one but the one at an angle of $54.7^\circ$.
:::

## Pogoste napake

- **“Every atom is a lattice point.”** A lattice point represents the whole basis. In the diamond structure there are two atoms per point, and likewise in hcp.
- **Indices straight from the intercepts.** A plane with intercepts $a$ and $2a$ is not $(120)$. First take the reciprocals: $(210)$.
- **$[hkl] \perp (hkl)$ everywhere.** This holds in the cubic system. In the tetragonal system $[101]$ is in general not perpendicular to $(101)$, because $a$ and $c$ are different.
- **$d_{hkl}$ as the spacing between layers of atoms.** In centred lattices, and with a larger basis, the layers can be closer together.
- **The Madelung constant from neighbours only.** The nearest neighbours give $6$, the true value is $1.748$. The electric force is long-range, so distant ions count too.

## Povzetek

- **Structure = lattice + basis.** The view from every lattice point is the same, including its direction.
- **A primitive cell** contains one lattice point:

$$V_0 = \lvert\vec a_1\cdot(\vec a_2\times\vec a_3)\rvert$$

- **Symmetry:** seven systems, fourteen lattices; axes of order $1$, $2$, $3$, $4$ and $6$ are possible.
- **Packing density:** fcc and hcp $0.74$, bcc $0.68$, diamond $0.34$.
- **Miller indices** come from the reciprocals of the intercepts. In a cubic crystal $[hkl]$ is the normal to $(hkl)$ and

$$d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}}$$

- **The texture** $\{hkl\}\langle uvw\rangle$ describes the preferred orientation of the grains.
- **Ionic crystal:** the geometry is captured by $\alpha$, the repulsion by the exponent $n$:

$$E_0 = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r_0}\left(1 - \frac{1}{n}\right)$$

## Za izpit

You should be able to state:

- the definitions of the lattice, the basis, the primitive cell and the Wigner-Seitz cell, with an example in which the atoms are not a lattice;
- the proof that there is no fivefold axis;
- the packing density for the cubic structures and diamond;
- the definition of the Miller indices, the derivation of $d_{hkl}$ and of the angle between two planes;
- what the texture $\{hkl\}\langle uvw\rangle$ means;
- the meaning of the Madelung constant and the derivation of $E_0$ in the Born model.

### Task 1

Copper has an fcc lattice with $a = 361.5\,\mathrm{pm}$ and one atom in the basis. (a) Write down the primitive vectors, their length, the angle between them and the volume of the cell. (b) Calculate the planar density of atoms in the planes $(100)$, $(110)$ and $(111)$. (c) Find the spacings between adjacent layers of atoms in all three families.

**Rešitev:**

1. (a) $\vec a_1 = \frac{a}{2}(0, 1, 1)$, $\vec a_2 = \frac{a}{2}(1, 0, 1)$, $\vec a_3 = \frac{a}{2}(1, 1, 0)$. The length is $\dfrac{361.5}{\sqrt2} \approx 255.6$ (in $\mathrm{pm}$), the cosine of the angle is $\frac{a^2/4}{a^2/2} = \frac{1}{2}$, so the angle is $60^\circ$. $V_0 = \dfrac{0.3615^3}{4} \approx 0.011810$ (in $\mathrm{nm^3}$).
2. (b) $(100)$: the square $a^2$ contains $4 \cdot \frac{1}{4} + 1 = 2$ atoms, $\sigma = \dfrac{2}{0.3615^2} \approx 15.30$ (in $\mathrm{nm^{-2}}$).
3. $(110)$: the rectangle $a \times a\sqrt2$ contains $4 \cdot \frac{1}{4} + 2 \cdot \frac{1}{2} = 2$ atoms, $\sigma = \dfrac{2}{\sqrt2 \cdot 0.3615^2} \approx 10.82$ (in $\mathrm{nm^{-2}}$).
4. $(111)$: the equilateral triangle with side $a\sqrt2$ and area $\frac{\sqrt3}{2}a^2$ contains $3 \cdot \frac{1}{6} + 3 \cdot \frac{1}{2} = 2$ atoms, $\sigma = \dfrac{4}{\sqrt3 \cdot 0.3615^2} \approx 17.67$ (in $\mathrm{nm^{-2}}$).
5. (c) The volume density is $\frac{1}{V_0} \approx 84.67\,\mathrm{nm^{-3}}$ and equals $\frac{\sigma}{d}$. Therefore $d_{100} = \dfrac{15.30}{84.67} \approx 0.181$, $d_{110} = \dfrac{10.82}{84.67} \approx 0.128$ and $d_{111} = \dfrac{17.67}{84.67} \approx 0.209$ (in $\mathrm{nm}$).
6. Answer: the $(111)$ layers are the most densely occupied and are also the furthest apart. The formula $\frac{a}{\sqrt{h^2 + k^2 + l^2}}$ agrees only for $(111)$; for $(100)$ and $(110)$ there is one more layer between the planes through the corners, so the spacing is half as large.

### Task 2

A one-dimensional ionic crystal is a chain of alternating ions with charges $\pm e_0$ and spacing $r$. (a) Calculate the Madelung constant. (b) For $n = 8$ and $r_0 = 0.280\,\mathrm{nm}$ (made-up data) calculate the energy per pair. (c) How do $r_0$ and $E_0$ change if we double the charges while the repulsive term stays the same?

**Rešitev:**

1. (a) An ion has two neighbours at every distance $jr$, and the charge alternates: $\alpha = 2\left(1 - \frac{1}{2} + \frac{1}{3} - \dots\right) = 2\ln 2 \approx 1.3863$.
2. (b) $E_0 = -\dfrac{1.3863 \cdot 1.43996}{0.280} \cdot \dfrac{7}{8} \approx -6.24$ (in $\mathrm{eV}$).
3. (c) Let $C$ be the coefficient of $-\frac{1}{r}$. From $E' = 0$ it follows that $r_0^{n-1} = \frac{nB}{C}$. With doubled charges $C$ is four times as large, so $r_0$ is multiplied by $4^{-1/7} \approx 0.820$ and becomes $0.230\,\mathrm{nm}$.
4. The energy $\frac{C}{r_0}\left(1 - \frac{1}{n}\right)$ is multiplied by $4 \cdot 4^{1/7} = 4^{8/7} \approx 4.88$ and becomes approximately $-30.4\,\mathrm{eV}$.
5. Answer: $\alpha = 2\ln 2$, $E_0 = -6.24\,\mathrm{eV}$; with doubled charges the distance is $18\,\%$ smaller, and the binding almost five times as strong.

### Task 3

a) Define a Bravais lattice and a primitive cell. b) Prove that a lattice cannot have a fivefold axis. c) Explain whether the following is true: “The hexagonal close-packed and the face-centred cubic structure are both Bravais lattices, because they have the same packing density and the same number of neighbours.”

**Rešitev:**

1. a) A lattice is the set of all $n_1\vec a_1 + n_2\vec a_2 + n_3\vec a_3$ with integers $n_i$ and non-coplanar vectors. A primitive cell, translated through the lattice vectors, fills space without overlaps; it contains one point.
2. b) In a basis of lattice vectors, the matrix of a rotation that maps the lattice onto itself has integer entries, so its trace is an integer. The trace does not depend on the basis and equals $1 + 2\cos\varphi$. For $\varphi = 72^\circ$, $2\cos\varphi \approx 0.618$. Contradiction.
3. c) Not true. The packing density and the number of neighbours do not decide this. In hcp the vector from an atom in layer A to a neighbour in layer B is not a lattice vector: if we add it once more, we arrive in the next layer A at a place where there is no atom. The sequence is ABAB, whereas the vector would require ABC. So hcp is a hexagonal lattice with two atoms in the basis, whereas fcc with the sequence ABCABC really is a Bravais lattice.

## Drugače: Na sliki

A cross-section of a pit in silicon with a $(100)$ surface, perpendicular to the edge of the window. The opening is $2$ units wide, and the pit is $\sqrt2$ units deep:

:::risba skica
opis: Cross-section of a silicon wafer. At the top there is a mask on the left and right, with a window 2 units wide between them. Below it is a V-shaped pit with walls inclined at 54.7 degrees to the surface; the walls are (111) planes, and the bottom is 1.41 units below the surface.
območje: -2,3; -2,2 .. 2,3; 0,7
enota: 66
lik: -2,2; 0 -> -1; 0 -> 0; -1,414 -> 1; 0 -> 2,2; 0 -> 2,2; -2,1 -> -2,2; -2,1 | modra ozadje
pravokotnik: -2,2; 0 .. -1; 0,14 | siva polno
pravokotnik: 1; 0 .. 2,2; 0,14 | siva polno
črta: -1; 0 -> 0; -1,414 -> 1; 0 | oranžna debelo
črta: -1; 0 -> 1; 0 | siva črtkano
črta: 0; 0 -> 0; -1,414 | siva črtkano
napis: -0,5; -0,2 | 54,7° | sredina
napis: 0,06; -0,5 | √2 | desno
napis: 1; -1 | (111) | sredina
napis: 0; 0,4 | 2 | sredina
podnapis: A pit on a (100) wafer: the slow planes remain
:::

Imagine an octahedron made of eight $\{111\}$ planes, standing on a corner. The pit is the imprint of its lower half. The height of this half compared with half the side of the square is $\sqrt2 : 1$, so the slope is $\arctan\sqrt2$. On a $(110)$ wafer the octahedron lies on an edge; four of its faces are then vertical.

## Drugače: Bolj natančno

**How to add up the series for $\alpha$.** The sum over spheres does not settle down, because the spheres have an unbalanced charge. Let us add up over cubes around the chosen ion, counting ions on a face as one half, on an edge as one quarter and at a corner as one eighth. Each cube is then electrically neutral. The first gives

$$\alpha_1 = \frac{6}{2} - \frac{12}{4\sqrt2} + \frac{8}{8\sqrt3} \approx 1.456$$

The second already gives $1.752$, the third $1.747$.

**Why exactly fourteen lattices.** We can add points to a system at the centre of the cell or on its faces if this does not spoil the symmetry. Sometimes we get nothing new. A tetragonal cell with points on *all* the faces is the same as a body-centred tetragonal one with a smaller base rotated through $45^\circ$. In the cubic system such a replacement does not give a cube, so fcc and bcc are different lattices.

**What remains for later.** The $(hkl)$ planes determine the angles at which a crystal diffracts X-rays. This is the subject of the lesson on X-ray diffraction.

## Drugače: Uporaba v stroki

**Solar cells.** After etching in hot $\mathrm{KOH}$, a polished silicon wafer is covered with pyramids with a base of about a micrometre, and the reflection falls to approximately one third of its previous value. A ray reflected from one wall strikes the neighbouring one as well.

**Micromechanics.** The $\{111\}$ planes act as a built-in gauge: once the walls meet, the etching time hardly matters any more, so the grooves are precise.

## Preveri se

? The picture shows the section of a cubic crystal by the $xy$ plane. The thick line is the trace of a plane parallel to the $z$ axis. What are its Miller indices?
:::risba skica
opis: The coordinate axes x and y with a grid whose step is a. A thick straight line cuts the x axis at half of a and the y axis at a.
območje: -0,5; -0,5 .. 2,4; 2,3
enota: 80
mreža: da
puščica: 0; 0 -> 2,2; 0 | | desno | siva
puščica: 0; 0 -> 0; 2,1 | | desno | siva
črta: 0,5; 0 -> 0; 1 | modra debelo
točka: 0,5; 0 | a/2 | pod
točka: 0; 1 | a | levo
napis: 2,2; -0,25 | x | sredina
napis: -0,25; 2,1 | y | sredina
:::
- $(120)$
~ You used the intercepts ½ and 1, multiplied by 2. You need to take the reciprocals.
+ $(210)$
- $(211)$
~ The plane is parallel to the z axis, so the intercept is at infinity and the third index is 0.
- $(110)$
~ This would be the case for equal intercepts on both axes.
> The intercepts are $\frac{1}{2}$ and $1$, the reciprocals $2$ and $1$, and the third index is $0$.

? Approximately how many atoms are there in a silicon cube with edge $5.0\,\mathrm{nm}$? The edge of the cell is $0.543\,\mathrm{nm}$.
= 6250 | 5900 do 6500
~ 3125 | You counted 4 atoms per cell, as in fcc. The basis of the diamond structure has two atoms, so there are 8 in total.
~ 781 | This is the number of conventional cells. Each contains 8 atoms.
~ 1560 | You counted 2 atoms per cell, which is the number in the primitive cell. The cube with edge a has 8.
> $8 \cdot \left(\frac{5.0}{0.543}\right)^3 \approx 6250$.

? Why do the atoms in graphene not form a Bravais lattice?
- Because each atom has only three neighbours, whereas a lattice must have at least six.
~ A square lattice has four nearest neighbours and is a Bravais lattice. The number of neighbours is not the criterion.
- Because the hexagons are empty and the cell does not fill space.
~ The cell with two atoms does fill the plane. A cell does not have to have an atom in the middle.
+ Because the surroundings of half of the atoms are rotated relative to the surroundings of the others.
- Because a sixfold axis is not allowed in a lattice.
~ A sixfold axis is allowed; it is the fivefold one that is forbidden.
> The vector from a blue atom to a neighbouring orange one, added once more, leads to the empty middle of a hexagon. It is therefore not a lattice vector.

? Aluminium has a cubic cell with edge $404\,\mathrm{pm}$, a density of $2.70\,\mathrm{g/cm^3}$ and a molar mass of $26.98\,\mathrm{g/mol}$. How many atoms are there in the cell?
= 4 | 0.05
~ 2 | That is the number in bcc. Such a crystal with this edge would have half the density.
~ 1 | That is the number in a simple cubic cell. Calculate the mass of the cell and divide it by the mass of an atom.
~ 8 | That is the number in the diamond structure; the density would be twice as large.
> $\frac{\varrho a^3N_A}{M} = \frac{2.70 \cdot (4.04 \cdot 10^{-8})^3 \cdot 6.022 \cdot 10^{23}}{26.98} \approx 3.97$, so $4$: an fcc cell. The small difference comes from the rounded data.

? The magnetic flux in a limb of a transformer core runs along the rolling direction of the iron sheet. The easy directions of iron are $\langle100\rangle$. Which texture is the most favourable?
- $\{100\}\langle011\rangle$
~ The plane of the sheet contains two edges of the cube, but the rolling direction is between them, 45° from each.
+ $\{110\}\langle001\rangle$
- $\{111\}\langle11\bar2\rangle$
~ The rolling direction is 35° from the nearest edge of the cube; no edge of the cube lies in a {111} plane.
- random orientation
~ The grains point in all directions, so in most of them the magnetisation must be turned away from the easy direction.
> The second part of the notation is the rolling direction. Only for $\langle001\rangle$ does an edge of the cube point along the flux.

:::simboli
\vec R | lattice vector | \vec R = n_1\vec a_1 + n_2\vec a_2 + n_3\vec a_3 | m
\vec a_1, \vec a_2, \vec a_3 | primitive vectors of the lattice | | m
n_1, n_2, n_3 | integers | | –
V_0 | volume of the primitive cell | V_0 = \lvert\vec a_1\cdot(\vec a_2\times\vec a_3)\rvert | m^3
a, b, c | edges of the conventional cell (lattice parameters) | | m
f | packing density | f = \frac{8 \cdot \frac{4}{3}\pi r^3}{a^3} | – | written for the diamond structure
r | radius of a sphere; for ions, the smallest distance | | m
r_0 | equilibrium distance between the ions | | m
h, k, l, h_1, k_1, l_1, h_2, k_2, l_2 | Miller indices of a plane | | –
u, v, w | indices of a direction; in Example 2 $w$ is also the width of the window | | –
d_{hkl} | spacing of the planes | d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}} | m
d | distance between neighbouring atoms | d = \frac{a\sqrt3}{4} | m
\alpha | Madelung constant; for planes, an angle | | –
\alpha_1, \alpha_2, \alpha_3 | direction cosines of the magnetisation; $\alpha_1$ is also the first approximation to the sum | | –
K_1 | anisotropy constant of iron | | J/m^3
E, E_{\mathrm{el}} | energy per ion pair | E = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r} + \frac{B}{r^n} | J
E_0 | energy in equilibrium | E_0 = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r_0}\left(1 - \frac{1}{n}\right) | J
B | constant of the repulsive term | | J\,m^n
n | exponent of the repulsion | | –
K | bulk modulus | K = V\,\frac{\mathrm d^2E}{\mathrm dV^2} | Pa
V | volume per ion pair | V = 2r^3 | m^3
n_a | number density of atoms | n_a = \frac{8}{a^3} | m^{-3}
\varrho | density of the substance | \varrho = \frac{n_aM}{N_A} | kg/m^3
M | molar mass | | kg/mol
t | depth of the pit | t = \frac{w}{2}\tan\alpha | m
\sigma | number of atoms per unit area | | m^{-2}
e_0 | elementary charge | | A\,s
\varepsilon_0 | electric constant (vacuum permittivity) | | A\,s/(V\,m)
N_A | Avogadro constant | | mol^{-1}
:::

<<RACUN
vrednost: pi/6 | 0.5236
vrednost: pi*sqrt(3)/8 | 0.6802
vrednost: pi/(3*sqrt(2)) | 0.7405
vrednost: pi*sqrt(3)/16 | 0.3401
enako: 8*4/3*pi*(a*sqrt(3)/8)^3/a^3 | pi*sqrt(3)/16
vrednost: sqrt(8/3) | 1.633
vrednost: 2*cos(72*pi/180) | 0.618
vrednost: 8/5.43102^3 | 0.04994
vrednost: 4.994*0.028085/6.02214*10^5 | 2329.0
vrednost: 543.102*sqrt(3)/4 | 235.17
vrednost: acos(1/sqrt(3))*180/pi | 54.736
vrednost: 100/2*sqrt(2) | 70.71
vrednost: 6-12/sqrt(2) | -2.485
vrednost: 6-12/sqrt(2)+8/sqrt(3) | 2.1335
vrednost: 6-12/sqrt(2)+8/sqrt(3)-3 | -0.8665
vrednost: 18*2.40*10^10*(2.820*10^(-10))^4/(1.7476*2.30708*10^(-28)) | 6.776
vrednost: 1.7476*1.43996/0.2820 | 8.9237
vrednost: 8.924*(1-1/7.78) | 7.777
vrednost: 7.78*96.485 | 750.65
vrednost: 5.13908*96.485 | 495.84
vrednost: 3.6127*96.485 | 348.57
vrednost: 411.1+107.5+495.8+121.3-348.6 | 787.1
vrednost: 2*8.31446*298.15/1000 | 4.958
vrednost: 1-751/782 | 0.0396
vrednost: 2.5165*0.282^6.78/7.78*10^5 | 6.0605
vrednost: 48000/3 | 16000
vrednost: 48000/4 | 12000
vrednost: 361.5/sqrt(2) | 255.62
vrednost: 0.3615^3/4*1000 | 11.810
vrednost: 2/0.3615^2 | 15.304
vrednost: 2/(sqrt(2)*0.3615^2) | 10.822
vrednost: 4/(sqrt(3)*0.3615^2) | 17.672
vrednost: 4/0.3615^3 | 84.671
vrednost: 15.30/84.67 | 0.1807
vrednost: 10.82/84.67 | 0.1278
vrednost: 17.67/84.67 | 0.2087
vrednost: 2*ln(2)*1.43996/0.280*7/8 | 6.238
vrednost: 4^(-1/7) | 0.82034
vrednost: 4^(8/7) | 4.8761
vrednost: 6.238*4.8761 | 30.417
vrednost: 6/2-12/(4*sqrt(2))+8/(8*sqrt(3)) | 1.4560
vrednost: 1.7476^(8/7)/6^(1/7)/(1.763^(8/7)/8^(1/7)) | 1.0317
vrednost: 8*(5/0.543)^3 | 6245.98
vrednost: 2.70*4.04^3*0.6022/26.98 | 3.974
odvod: -C/r+B/r^n | r | C/r^2-n*B/r^(n+1)
>>
