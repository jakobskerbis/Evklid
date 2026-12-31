---
izvirnik: 8cf45d3fa5b7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Cisplatin, one of the most important anticancer drugs, has the formula $[\mathrm{PtCl_2(NH_3)_2}]$. A compound with the *same* formula, transplatin, has almost no effect on cancer. An exam question that you cannot yet solve: how many isomers does this formula have if the complex is tetrahedral, and how many if it is square planar? How do you find out from a measurement of magnetic properties which shape is the right one, and why does the drug start working only inside the cell?

The answer requires four building blocks: what a ligand is, how we name a complex, how we count isomers, and how crystal field theory links the shape with the $d$ electrons. From the lesson on transition elements you already know the octahedral splitting $\Delta_\mathrm{o}$, LFSE, and high-spin and low-spin complexes; we do not repeat these derivations here but extend them to other shapes. The full answer is in the section For the exam, Task 1.

## Razlaga

**1. Ligand and coordination number.**

**Definition.** A **coordination compound** contains a **complex**: a central metal atom or ion to which **ligands** are bound by coordinate bonds. A ligand is a Lewis base that donates a lone electron pair; the metal is a Lewis acid. The **donor atom** is the atom of the ligand that is bonded directly to the metal. The **coordination number** (CN) is the number of donor atoms around the metal, not the number of ligands.

A ligand is **monodentate** if it has one donor atom ($\mathrm{H_2O}$, $\mathrm{NH_3}$, $\mathrm{Cl^-}$, $\mathrm{CN^-}$), **bidentate** with two (ethylenediamine $\mathrm{H_2NCH_2CH_2NH_2}$, “en”; oxalate $\mathrm{C_2O_4^{2-}}$, “ox”) and **polydentate** with more (EDTA$^{4-}$ with six). A polydentate ligand that closes a ring with the metal is a **chelating** ligand, and the complex is a **chelate**. An **ambidentate** ligand can bind through either of two different atoms: $\mathrm{NO_2^-}$ through N or through O, $\mathrm{SCN^-}$ through S or through N.

The complex in square brackets is the **inner sphere**; the ions outside it (the **outer sphere**) balance the charge and dissociate freely in water.

*Preizkus:* the CN in $[\mathrm{Co(en)_3}]^{3+}$? (Six: three ligands with two N donor atoms each.)

**2. Oxidation number and shape.** The oxidation number of the metal is the charge of the complex minus the sum of the charges of the ligands. Common shapes: CN $2$ linear ($[\mathrm{Ag(NH_3)_2}]^+$), CN $4$ tetrahedral or square planar, CN $6$ octahedral.

*Preizkus:* the oxidation number of Fe in $[\mathrm{Fe(CN)_6}]^{4-}$? ($-4 - 6 \cdot (-1) = +2$.)

**3. Nomenclature (IUPAC).**

1. In a salt we name the cation first, then the anion (as in $\mathrm{NaCl}$: sodium chloride).
2. In a complex we first name the ligands **in alphabetical order**, then the metal. The multiplying prefixes (di-, tri-, tetra-, penta-, hexa-; for complicated ligands bis-, tris-) do not count for the alphabetical order.
3. Anionic ligands take the ending -o: chlorido ($\mathrm{Cl^-}$), cyanido ($\mathrm{CN^-}$), hydroxido, oxido, oxalato; in older books chloro, cyano, oxo. Neutral ones: aqua ($\mathrm{H_2O}$), ammine ($\mathrm{NH_3}$), carbonyl ($\mathrm{CO}$), ethylenediamine.
4. The oxidation number of the metal is given as a Roman numeral in brackets. In a cation the metal keeps its ordinary name (cobalt, copper), and likewise in a neutral complex (platinum), while in an anion it takes the ending -ate: ferrate (Fe), cuprate (Cu), cobaltate, platinate, chromate, nickelate.

Examples: $[\mathrm{Cu(NH_3)_4}]\mathrm{SO_4}$ is tetraamminecopper(II) sulfate; $\mathrm{K_4[Fe(CN)_6]}$ is potassium hexacyanidoferrate(II); $[\mathrm{PtCl_2(NH_3)_2}]$ is diamminedichloridoplatinum(II).

*Preizkus:* the name of $\mathrm{K_3[Fe(CN)_6]}$? (Potassium hexacyanidoferrate(III).)

**4. Isomerism.** Isomers have the same composition but are different compounds.

*Structural isomers* differ in their bonds:

- **ionisation**: an ion changes places between the inner and outer spheres, $[\mathrm{Co(NH_3)_5Br}]\mathrm{SO_4}$ and $[\mathrm{Co(NH_3)_5(SO_4)}]\mathrm{Br}$;
- **hydrate**: water in the inner or outer sphere, $[\mathrm{Cr(H_2O)_6}]\mathrm{Cl_3}$ (violet) and $[\mathrm{Cr(H_2O)_5Cl}]\mathrm{Cl_2 \cdot H_2O}$ (green);
- **linkage**: an ambidentate ligand is bound through a different atom, $-\mathrm{NO_2}$ (nitrito-κN) and $-\mathrm{ONO}$ (nitrito-κO).

*Stereoisomers* have the same bonds but a different arrangement in space:

- **geometric**: *cis* (identical ligands adjacent, at $90^\circ$) and *trans* (opposite, $180^\circ$); for $\mathrm{MA_3B_3}$ *fac* (the three identical ones on one face of the octahedron) and *mer* (on a “meridian”);
- **optical**: mirror images that cannot be superimposed (enantiomers). A complex is chiral if it has no mirror plane and no centre of symmetry (strictly: no improper rotation axis); typical examples are $[\mathrm{M(AA)_3}]$ and *cis*-$[\mathrm{M(AA)_2B_2}]$.

:::risba molekula
opis: Two square planar structures with a platinum atom Pt at the centre and four ligands at the corners. On the left cis: the chloride ligands Cl are adjacent (top left and bottom left), and the ammonia ligands NH₃ are at the top right and bottom right. On the right trans: the chloride ligands are opposite (top left and bottom right), and the ammonia ligands are at the top right and bottom left.
---
   cis            trans

Cl    NH3      Cl    NH3
  \  /           \  /
   Pt             Pt
  /  \           /  \
Cl    NH3     H3N    Cl
:::

In a tetrahedron all four positions are adjacent to one another (all angles $109.5^\circ$), so $\mathrm{MA_2B_2}$ has no *cis* and *trans*.

:::premisli
How many stereoisomers does octahedral $[\mathrm{CoCl_2(en)_2}]^+$ have? Predict, then think about the mirror image of each.
---
Three. The *trans* isomer has a mirror plane (containing both en rings), so it is achiral. The *cis* isomer has no mirror plane: the rings are twisted like the blades of a propeller, left-handed and right-handed. We obtain *trans* and a pair of *cis* enantiomers.
:::

**5. The crystal field in other shapes.** In an octahedron ($\Delta_\mathrm{o}$) the $e_g$ orbitals, which point towards the ligands, are raised. In a **tetrahedron** the ligands lie between the axes, so the arrangement is reversed: the $e$ orbitals are at the bottom, the three $t_2$ orbitals at the top, and the splitting is smaller,
$$\Delta_\mathrm{t} \approx \frac{4}{9}\Delta_\mathrm{o}.$$
The reasons: only four ligands instead of six, and no orbital points directly towards them. Because $\Delta_\mathrm{t}$ is almost always smaller than the pairing energy, tetrahedral complexes are **high-spin**. The barycentre is again preserved: $e$ is at $-0.6\,\Delta_\mathrm{t}$, $t_2$ at $+0.4\,\Delta_\mathrm{t}$.

:::risba skica
opis: Energy diagram of the splitting of the d orbitals. Left, octahedron: three t₂g orbitals at the bottom at −0.4 Δo, two eg orbitals at the top at +0.6 Δo, with the splitting Δo between them. Right, tetrahedron, reversed and with a smaller splitting Δt, which is 4/9 Δo: two e orbitals at the bottom at −0.6 Δt, three t₂ orbitals at the top at +0.4 Δt.
območje: 0; 0 .. 34; 16
napis: 5,2; 15 | octahedron
napis: 22,7; 15 | tetrahedron
črta: 2,5; 12,4 -> 4,9; 12,4 | debelo
črta: 5,5; 12,4 -> 7,9; 12,4 | debelo
črta: 1; 3,4 -> 3,4; 3,4 | debelo
črta: 4; 3,4 -> 6,4; 3,4 | debelo
črta: 7; 3,4 -> 9,4; 3,4 | debelo
napis: 10; 12,4 | e_g | desno
napis: 10; 3,4 | t_{2g} | desno
puščica: 14,2; 12,4 -> 14,2; 3,4 | | | siva
puščica: 14,2; 3,4 -> 14,2; 12,4 | Δ_o | desno | siva
črta: 18,5; 8,6 -> 20,9; 8,6 | debelo
črta: 21,5; 8,6 -> 23,9; 8,6 | debelo
črta: 24,5; 8,6 -> 26,9; 8,6 | debelo
črta: 20; 4,6 -> 22,4; 4,6 | debelo
črta: 23; 4,6 -> 25,4; 4,6 | debelo
napis: 27,5; 8,6 | t_2 | desno
napis: 27,5; 4,6 | e | desno
puščica: 30,5; 8,6 -> 30,5; 4,6 | | | siva
puščica: 30,5; 4,6 -> 30,5; 8,6 | Δ_t | desno | siva
:::

We can picture a **square planar** field as an octahedron from which we move away the two ligands on the $z$ axis. The orbitals with a $z$ component are lowered, while $d_{x^2-y^2}$ (which points towards the four ligands in the plane) remains by far the highest. For $d^8$ and a strong field this orbital is empty, all eight electrons are paired and the complex is **diamagnetic**. These are the complexes of $\mathrm{Pt^{2+}}$, $\mathrm{Pd^{2+}}$, $\mathrm{Au^{3+}}$ and of $\mathrm{Ni^{2+}}$ with strong ligands.

**What determines the size of the splitting.**

- **Ligand** (the spectrochemical series, from weak to strong): $\mathrm{I^-} < \mathrm{Br^-} < \mathrm{Cl^-} < \mathrm{F^-} < \mathrm{OH^-} < \mathrm{H_2O} < \mathrm{NH_3} < \mathrm{en} < \mathrm{NO_2^-} < \mathrm{CN^-} < \mathrm{CO}$.
- **Oxidation number**: a higher charge on the metal pulls the ligands closer, and $\Delta$ increases by about a half from $\mathrm{M^{2+}}$ to $\mathrm{M^{3+}}$.
- **Period**: for $4d$ and $5d$ metals $\Delta$ is $30$ to $50\,\%$ larger than for $3d$ metals, so their complexes are almost always low-spin.

**The Jahn–Teller effect.** If the degenerate $e_g$ set is unevenly occupied (e.g. $d^9$, $\mathrm{Cu^{2+}}$), the octahedron is elongated along one axis, because this lowers the energy. That is why $[\mathrm{Cu(H_2O)_6}]^{2+}$ has two longer Cu–O bonds.

*Preizkus:* $\Delta_\mathrm{o} = 90\,\mathrm{kJ/mol}$. Approximately how large is $\Delta_\mathrm{t}$ for the same metal and ligand? (About $40\,\mathrm{kJ/mol}$.)

**6. The chelate effect.** Chelates are much more stable than complexes with the same donor atoms in monodentate ligands: for $[\mathrm{Ni(NH_3)_6}]^{2+}$, $\log\beta_6 \approx 8.6$, whereas for $[\mathrm{Ni(en)_3}]^{2+}$, $\log\beta_3 \approx 18.3$. The Ni–N bonds are almost the same in both, and $\Delta H$ differs little. The difference lies in the **entropy**: in the exchange
$$[\mathrm{Ni(NH_3)_6}]^{2+} + 3\,\mathrm{en} \rightleftharpoons [\mathrm{Ni(en)_3}]^{2+} + 6\,\mathrm{NH_3}$$
the number of free particles in solution increases from $4$ to $7$. It also helps that the second donor atom of an already bound ligand is right next to the metal.

:::premisli
Why do chelates do even better than monodentate ligands in a cell membrane or in blood, where there are few metal ions? Consider what happens when one Ni–N bond breaks for a moment.
---
With a monodentate ligand a broken bond means that the ligand drifts away, and in a dilute solution a new one can hardly replace it. With a chelate the other end of the ligand stays bound and the free end is right next to the metal, so the bond quickly forms again. This effect is most important at low concentrations, which is why drugs for binding metals are almost always chelating agents.
:::

## Rešeni primeri

### Example 1: Werner's experiment

A solution contains $0.010\,\mathrm{mol}$ of the compound $[\mathrm{Co(NH_3)_5Cl}]\mathrm{Cl_2}$. We add an excess of $\mathrm{AgNO_3}$. Determine the oxidation number and CN of cobalt, name the compound and calculate how much $\mathrm{AgCl}$ precipitates.

**Podatki:** $n = 0.010\,\mathrm{mol}$ of $[\mathrm{Co(NH_3)_5Cl}]\mathrm{Cl_2}$; excess $\mathrm{Ag^+}$; $M(\mathrm{AgCl}) = 143.3\,\mathrm{g/mol}$
**Iščemo:** oxidation number, CN, name, $m(\mathrm{AgCl})$

:::formula
charge of the complex = oxidation number + sum of the charges of the ligands; with $\mathrm{Ag^+}$ only the outer-sphere chlorides precipitate
:::

**Rešitev:**

1. The complex cation has the charge $+2$ (two chlorides outside). Ligands: $5 \cdot 0 + 1 \cdot (-1) = -1$, so the oxidation number is $+2 + 1 = +3$.
2. CN: five $\mathrm{NH_3}$ and one $\mathrm{Cl^-}$, $6$ in total (octahedron).
3. Name: ligands in alphabetical order, ammine before chlorido: pentaamminechloridocobalt(III) chloride.
4. In water: $[\mathrm{Co(NH_3)_5Cl}]^{2+} + 2\,\mathrm{Cl^-}$; the bound chloride stays in the complex.
5. $n(\mathrm{AgCl}) = 2 \cdot 0.010\,\mathrm{mol} = 0.020\,\mathrm{mol}$, $m = 0.020 \cdot 143.3\,\mathrm{g} \approx 2.87\,\mathrm{g}$.
6. Answer: cobalt(III), CN $6$, pentaamminechloridocobalt(III) chloride; $2.87\,\mathrm{g}$ of $\mathrm{AgCl}$ precipitates, not $4.30\,\mathrm{g}$ as would be the case with three free chlorides.

### Example 2: isomers of a cobalt complex

For the octahedral complex $[\mathrm{Co(NH_3)_3Cl_3}]$ determine the number and type of stereoisomers. What changes if we replace the three $\mathrm{NH_3}$ with one tridentate ligand that can occupy only three adjacent sites on one face?

**Podatki:** octahedron, $\mathrm{MA_3B_3}$ ($\mathrm{A} = \mathrm{NH_3}$, $\mathrm{B} = \mathrm{Cl^-}$); in the second part a tridentate ligand on one face only
**Iščemo:** number of stereoisomers in both cases

:::formula
$\mathrm{MA_3B_3}$: *fac* (three A on one face) and *mer* (three A on a meridian)
:::

**Rešitev:**

1. Place the three A. Among three positions of an octahedron only two arrangements are possible: all three mutually *cis* (a face), or two *trans* with the third between them (a meridian).
2. In *fac* all the A–Co–A angles are $90^\circ$; in *mer* one angle is $180^\circ$.
3. Both isomers have a mirror plane, so they are not chiral.
4. A ligand that can occupy only three adjacent sites on one face permits only *fac*.
5. Answer: $[\mathrm{Co(NH_3)_3Cl_3}]$ has two stereoisomers, *fac* and *mer*; with such a tridentate ligand only one remains (*fac*).

### Example 3: shape from the magnetic moment

The ion $[\mathrm{NiCl_4}]^{2-}$ is paramagnetic with a magnetic moment of about $2.8\,\mu_\mathrm{B}$ (spin-only), while the ion $[\mathrm{Ni(CN)_4}]^{2-}$ is diamagnetic. Both have CN $4$. Name both ions, determine their shapes from the arrangement of the $d$ electrons, and calculate the LFSE of the tetrahedral ion in units of $\Delta_\mathrm{t}$ and $\Delta_\mathrm{o}$. How many stereoisomers would the ion $[\mathrm{NiCl_2(CN)_2}]^{2-}$ have in each shape?

**Podatki:** $[\mathrm{NiCl_4}]^{2-}$: $\mu \approx 2.8\,\mu_\mathrm{B}$; $[\mathrm{Ni(CN)_4}]^{2-}$: $\mu = 0$; CN $4$; $\Delta_\mathrm{t} \approx \frac{4}{9}\Delta_\mathrm{o}$
**Iščemo:** names, shape, electron arrangement, LFSE, number of isomers

:::formula
$\mu = \sqrt{n(n+2)}\,\mu_\mathrm{B}$; tetrahedron: $\mathrm{LFSE} = (-0.6\,n_e + 0.4\,n_t)\,\Delta_\mathrm{t}$
:::

**Rešitev:**

1. Oxidation number: $-2 - 4 \cdot (-1) = +2$ in both; Ni is in group 10, so there are $10 - 2 = 8$ $d$ electrons.
2. Names (anion, ending -ate): tetrachloridonickelate(II) and tetracyanidonickelate(II).
3. From $\mu$: $\sqrt{n(n+2)} = 2.8$ gives $n = 2$, since $\sqrt{8} \approx 2.83$. (The measured moment of tetrahedral Ni(II) complexes is higher because of the orbital contribution, about $3.5$ to $4\,\mu_\mathrm{B}$; this value too can be explained only by two unpaired electrons, since a $d^8$ ion can have only zero or two unpaired electrons.)
4. Tetrahedron with $d^8$: $e^4\,t_2^4$, with two unpaired electrons in $t_2$. Square with $d^8$: $d_{x^2-y^2}$ empty, no unpaired electrons. So $[\mathrm{NiCl_4}]^{2-}$ is tetrahedral and $[\mathrm{Ni(CN)_4}]^{2-}$ square planar.
5. This agrees with the spectrochemical series: the weak and large ligands $\mathrm{Cl^-}$ give a tetrahedron with a small splitting, and the strong $\mathrm{CN^-}$ a large splitting, for which it pays to leave $d_{x^2-y^2}$ empty.
6. LFSE: $(-0.6 \cdot 4 + 0.4 \cdot 4)\,\Delta_\mathrm{t} = -0.8\,\Delta_\mathrm{t} \approx -0.8 \cdot \frac{4}{9}\Delta_\mathrm{o} \approx -0.36\,\Delta_\mathrm{o}$.
7. Isomers of $\mathrm{MA_2B_2}$: $1$ in a tetrahedron, $2$ in a square (*cis*, *trans*).
8. Answer: tetrachloridonickelate(II) is tetrahedral ($e^4\,t_2^4$, LFSE $-0.8\,\Delta_\mathrm{t} \approx -0.36\,\Delta_\mathrm{o}$), tetracyanidonickelate(II) is square planar and diamagnetic. $[\mathrm{NiCl_2(CN)_2}]^{2-}$ would have one isomer as a tetrahedron and two as a square.

### Example 4: your turn

Calculate the constant of the exchange $[\mathrm{Ni(NH_3)_6}]^{2+} + 3\,\mathrm{en} \rightleftharpoons [\mathrm{Ni(en)_3}]^{2+} + 6\,\mathrm{NH_3}$ and its $\Delta G^\circ$ at $25\,^\circ\mathrm{C}$.

**Podatki:** $\log\beta_6(\mathrm{NH_3}) = 8.61$, $\log\beta_3(\mathrm{en}) = 18.28$, $T = 298.15\,\mathrm{K}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** $K$ and $\Delta G^\circ$

:::formula
$K = \frac{\beta_3(\mathrm{en})}{\beta_6(\mathrm{NH_3})}$, $\quad \Delta G^\circ = -RT\ln K$
:::

**Rešitev:**

1. The reaction is the difference between two formations, so the constants are divided: $\log K = 18.28 - 8.61 = 9.67$.
2. $K = 10^{9.67} \approx 4.7 \cdot 10^9$.
3. Calculate $\Delta G^\circ$ yourself and judge what the sign means.

:::premisli
What is $\Delta G^\circ$?
---
$\ln K = 9.67 \cdot \ln 10 \approx 22.27$, so $\Delta G^\circ = -8.314 \cdot 298.15 \cdot 22.27\,\mathrm{J/mol} \approx -55.2\,\mathrm{kJ/mol}$. The exchange is highly favourable: in an excess of en all the ammonia is displaced, although the donor atom is nitrogen in both cases.
:::

## Pogoste napake

- **CN = number of ligands.** $[\mathrm{Co(en)_3}]^{3+}$ has three ligands but CN $6$. Count the donor atoms.
- **All the chlorides precipitate.** Chloride bound in the inner sphere does not react quickly with $\mathrm{Ag^+}$. From the mass of the precipitate we deduce how many chlorides are outside, which was Werner's proof of the structure.
- **Cis and trans in a tetrahedron.** In a tetrahedron all positions are adjacent, so $\mathrm{MA_2B_2}$ has no geometric isomers. Two isomers point to a square planar shape.
- **Tetrahedral splitting like octahedral.** In a tetrahedron there are *two* orbitals at the bottom ($e$), the splitting is only about $\frac{4}{9}\Delta_\mathrm{o}$, and there are almost no low-spin tetrahedral complexes.
- **Alphabetical order with prefixes.** For $[\mathrm{CoCl_2(NH_3)_4}]^+$ what decides is the first letter of the ligand's name, not of the prefix: ammine comes before chlorido, so the ion is tetraamminedichloridocobalt(III), not “dichloridotetraamminecobalt(III)”.

## Povzetek

- Complex: a metal (Lewis acid) and ligands (Lewis bases); the CN is the number of donor atoms. Chelating ligands are polydentate ligands that close a ring with the metal.
- Name: cation before anion; ligands in alphabetical order without prefixes, anionic ones ending in -o; oxidation number as a Roman numeral; in an anion the metal ends in -ate.
- Isomerism: ionisation, hydrate, linkage; geometric (*cis/trans*, *fac/mer*) and optical (chiral $[\mathrm{M(AA)_3}]$, *cis*-$[\mathrm{M(AA)_2B_2}]$).
- Tetrahedron: reversed splitting, $\Delta_\mathrm{t} \approx \frac{4}{9}\Delta_\mathrm{o}$, almost always high-spin. Square: $d^8$ with a strong field, diamagnetic.
- $\Delta$ increases with the strength of the ligand (spectrochemical series), with the oxidation number and down a group.
- The chelate effect is mainly entropic: more free particles after the exchange.

## Za izpit

You must be able to state:

- the definitions of ligand, donor atom, CN, chelate and ambidentate ligand;
- the rules of nomenclature, and apply them in both directions (formula → name, name → formula);
- the types of isomerism with examples and the criterion for chirality (no mirror plane and no centre of symmetry);
- the splitting in a tetrahedron and a square, why $\Delta_\mathrm{t}$ is smaller and why tetrahedral complexes are high-spin;
- the factors on which $\Delta$ depends, and the Jahn–Teller effect for $d^9$;
- the explanation of the chelate effect and the calculation of the exchange constant from $\beta$.

### Task 1

Answer the question from the introduction for $[\mathrm{PtCl_2(NH_3)_2}]$. (a) Name the compound and determine the number of $d$ electrons. (b) How many isomers would it have as a tetrahedron and how many as a square? (c) The compound is diamagnetic. What does this tell you about its shape? (d) In the cell chloride is replaced by water: $[\mathrm{PtCl_2(NH_3)_2}] + \mathrm{H_2O} \rightleftharpoons [\mathrm{PtCl(H_2O)(NH_3)_2}]^+ + \mathrm{Cl^-}$. Take $K = 3.0 \cdot 10^{-3}\,\mathrm{mol/L}$ and calculate the fraction of the substituted form in blood plasma ($c(\mathrm{Cl^-}) = 0.100\,\mathrm{mol/L}$) and in the cell ($0.004\,\mathrm{mol/L}$). (e) Explain why only the *cis* isomer is a drug.

**Rešitev:**

1. (a) Apart from the two $\mathrm{Cl^-}$ the ligands are neutral, and so is the complex: Pt(II). Pt is in group 10, so there are $10 - 2 = 8$ $d$ electrons. Name: diamminedichloridoplatinum(II).
2. (b) In a tetrahedron all positions are adjacent: $1$ isomer. In a square there are $2$ (*cis*, *trans*). The very fact that cisplatin and transplatin both exist rules out a tetrahedron.
3. (c) Tetrahedral $d^8$ would be $e^4\,t_2^4$ with two unpaired electrons, i.e. paramagnetic. Square $d^8$ has an empty $d_{x^2-y^2}$ and is diamagnetic. Pt is a $5d$ metal with a large splitting, so the square shape is favourable.
4. (d) Fraction of the substituted form: $x = \frac{c(\text{aqua})}{c(\text{aqua}) + c(\text{cisplatin})} = \frac{K}{K + c(\mathrm{Cl^-})}$, because $\frac{c(\text{aqua})}{c(\text{cisplatin})} = \frac{K}{c(\mathrm{Cl^-})}$.
5. Plasma: $x = \frac{0.0030}{0.0030 + 0.100} \approx 0.029$, i.e. about $3\,\%$.
6. Cell: $x = \frac{0.0030}{0.0030 + 0.004} \approx 0.43$, i.e. about $43\,\%$.
7. The high chloride level in blood protects the drug from substitution; in the cell a reactive aqua form is produced, from which water is easily displaced by the nitrogen of a DNA base.
8. (e) The aqua form binds to the N7 atom of guanine. The *cis* isomer, with two adjacent free sites (at $90^\circ$), links two adjacent guanines on the same strand and bends the DNA; the cell repairs such damage poorly. The *trans* isomer has its free sites at $180^\circ$ and cannot make such a bridge.
9. Answer: diamminedichloridoplatinum(II), $d^8$, square planar and diamagnetic; two isomers (a tetrahedron would have one); about $3\,\%$ is substituted in plasma and about $43\,\%$ in the cell; the drug is the *cis* isomer, because only this one bridges adjacent guanines.

### Task 2

State precisely when a complex is chiral. For $[\mathrm{Cr(ox)_3}]^{3-}$ and $[\mathrm{Co(NH_3)_4Cl_2}]^+$ determine whether they are chiral, and name both. Explain why the chelate effect is mainly entropic, and derive the constant for the exchange of monodentate ligands with a chelating ligand from the overall formation constants.

**Rešitev:**

1. A complex is chiral if its mirror image cannot be superimposed on it by any rotation. This is the case if and only if it has no improper rotation axis; in practice we check for a mirror plane and a centre of symmetry.
2. $[\mathrm{Cr(ox)_3}]^{3-}$, tris(oxalato)chromate(III): the three rings around the metal form a left-handed and a right-handed “propeller” (Λ and Δ), with no mirror plane. Chiral, two enantiomers.
3. $[\mathrm{Co(NH_3)_4Cl_2}]^+$, the tetraamminedichloridocobalt(III) ion: it has a *cis* and a *trans* isomer, both of which have a mirror plane (in *cis* through both Cl and Co). It is not chiral, but it has two geometric isomers.
4. Chelate effect: in the exchange $[\mathrm{ML_6}] + 3\,\mathrm{AA} \rightleftharpoons [\mathrm{M(AA)_3}] + 6\,\mathrm{L}$ the same types of bonds are formed (e.g. M–N), so $\Delta H^\circ$ is small. The number of free particles increases from $4$ to $7$, $\Delta S^\circ > 0$, so $\Delta G^\circ = \Delta H^\circ - T\Delta S^\circ < 0$; most of it comes from the term $-T\Delta S^\circ$.
5. Derivation: $\beta_6 = \frac{[\mathrm{ML_6}]}{[\mathrm{M}][\mathrm{L}]^6}$ and $\beta_3' = \frac{[\mathrm{M(AA)_3}]}{[\mathrm{M}][\mathrm{AA}]^3}$. The quotient $\frac{\beta_3'}{\beta_6} = \frac{[\mathrm{M(AA)_3}][\mathrm{L}]^6}{[\mathrm{ML_6}][\mathrm{AA}]^3} = K$, i.e. $\log K = \log\beta_3' - \log\beta_6$.

### Task 3

A violet compound A and a red compound B have the same composition $\mathrm{CoBr(NH_3)_5SO_4}$. A solution of A gives a white precipitate with $\mathrm{BaCl_2}$ but none with $\mathrm{AgNO_3}$. A solution of B gives a pale yellow precipitate with $\mathrm{AgNO_3}$ but none with $\mathrm{BaCl_2}$. Write the formulas and names, name the type of isomerism and calculate the mass of precipitate given by $1.00\,\mathrm{g}$ of compound B with an excess of $\mathrm{AgNO_3}$.

**Rešitev:**

1. A precipitates $\mathrm{BaSO_4}$, so sulfate is outside: $[\mathrm{Co(NH_3)_5Br}]\mathrm{SO_4}$, pentaamminebromidocobalt(III) sulfate.
2. B precipitates $\mathrm{AgBr}$, so bromide is outside: $[\mathrm{Co(NH_3)_5(SO_4)}]\mathrm{Br}$, pentaamminesulfatocobalt(III) bromide.
3. Type: ionisation isomerism. Both contain cobalt(III): in A $+2 = x - 1$, in B $+1 = x - 2$, i.e. $x = 3$.
4. Molar mass: $M = 58.93 + 79.90 + 5 \cdot 17.03 + 96.06\,\mathrm{g/mol} \approx 320.0\,\mathrm{g/mol}$.
5. $n(\mathrm{B}) = 1.00/320.0\,\mathrm{mol} \approx 3.125 \cdot 10^{-3}\,\mathrm{mol}$; one bromide per formula unit, $M(\mathrm{AgBr}) = 187.77\,\mathrm{g/mol}$.
6. $m(\mathrm{AgBr}) = 3.125 \cdot 10^{-3} \cdot 187.77\,\mathrm{g} \approx 0.587\,\mathrm{g}$.
7. Answer: A is $[\mathrm{Co(NH_3)_5Br}]\mathrm{SO_4}$ and B is $[\mathrm{Co(NH_3)_5(SO_4)}]\mathrm{Br}$, ionisation isomers; $1.00\,\mathrm{g}$ of B gives about $0.587\,\mathrm{g}$ of $\mathrm{AgBr}$.

## Drugače: Na sliki

An octahedron with six sites numbered so that $1$ and $6$ are opposite:

:::risba skica
opis: Octahedron: a metal M at the centre and six sites on three mutually perpendicular axes. Site 1 is at the top, site 6 at the bottom; site 5 on the left, site 3 on the right; site 2 at the back, upper right, site 4 at the front, lower left. The opposite pairs are 1 and 6, 2 and 4, 3 and 5.
območje: -4; -4 .. 4; 4
enota: 30
črta: 0; -3 -> 0; 3
črta: -3; 0 -> 3; 0
črta: -1,6; -1,2 -> 1,6; 1,2
krog: 0; 0 | 0,45 | ozadje
napis: 0; 0 | M
napis: 0; 3 | 1 | nad
napis: 0; -3 | 6 | pod
napis: -3; 0 | 5 | levo
napis: 3; 0 | 3 | desno
napis: 1,6; 1,2 | 2 | nad desno
napis: -1,6; -1,2 | 4 | pod levo
:::

The opposite pairs are $1$–$6$, $2$–$4$, $3$–$5$; all other pairs are *cis*. For $\mathrm{MA_4B_2}$, B at $1, 6$ gives *trans*, at $1, 2$ *cis*. For $\mathrm{MA_3B_3}$, A at $1, 2, 3$ gives *fac* (a face), at $1, 3, 6$ *mer*. Every other arrangement can be converted by rotation into one of these.

The colour wheel helps with colour: a complex with its absorption maximum in the yellow region is violet, and one with its maximum in the red is blue-green. Violet $[\mathrm{Cr(H_2O)_6}]^{3+}$ and green $[\mathrm{Cr(H_2O)_5Cl}]^{2+}$ differ because $\mathrm{Cl^-}$ is a weaker ligand than water: the maximum shifts to longer wavelengths.

## Drugače: Uporaba v stroki

- **Chemotherapy.** Cisplatin, carboplatin and oxaliplatin are square planar Pt(II) complexes. Carboplatin has a chelating dicarboxylate ligand that is replaced more slowly, so it is less toxic to the kidneys.
- **Metal poisoning.** In lead poisoning $\mathrm{Na_2[Ca(EDTA)]}$ is given, not free EDTA, so as not to remove calcium from the blood. The exchange $[\mathrm{Ca(EDTA)}]^{2-} + \mathrm{Pb^{2+}} \to [\mathrm{Pb(EDTA)}]^{2-} + \mathrm{Ca^{2+}}$ has $\log K \approx 18.0 - 10.7 = 7.3$. Deferoxamine is used for iron, and penicillamine for copper in Wilson's disease.
- **Contrast agents.** Free $\mathrm{Gd^{3+}}$ is toxic, so for magnetic resonance imaging it is bound in chelates with $\log K$ of about $22$ to $25$. Macrocyclic chelates release $\mathrm{Gd^{3+}}$ more slowly than linear ones, so they are preferred.
- **Biological complexes.** Haem in haemoglobin is a complex of Fe(II) with a porphyrin; $\mathrm{CO}$, a strong-field ligand, binds about $200$ times more strongly than $\mathrm{O_2}$. Vitamin $\mathrm{B_{12}}$ is a cobalt complex.

## Drugače: Bolj natančno

**Ligand field theory.** Crystal field theory treats ligands as point charges and does not explain why neutral $\mathrm{CO}$ is a stronger ligand than $\mathrm{F^-}$. Molecular orbital theory explains this with π bonds: π-acceptor ligands ($\mathrm{CO}$, $\mathrm{CN^-}$) have empty π* orbitals that lower $t_{2g}$ and increase $\Delta_\mathrm{o}$; π-donor ligands ($\mathrm{Cl^-}$, $\mathrm{OH^-}$) with filled p orbitals raise $t_{2g}$ and reduce $\Delta_\mathrm{o}$. Hence the order of the spectrochemical series: π donors < pure σ donors < π acceptors.

**The 18-electron rule.** Carbonyl complexes of low-valent metals are stable when the sum of the $d$ electrons of the metal and the electrons donated by the ligands equals $18$: $[\mathrm{Ni(CO)_4}]$ has $10 + 4 \cdot 2 = 18$, $[\mathrm{Cr(CO)_6}]$ $6 + 6 \cdot 2 = 18$.

**The trans effect.** In square planar Pt(II) complexes a ligand accelerates the replacement of the ligand *trans* to itself; the order is $\mathrm{CN^-} > \mathrm{Cl^-} > \mathrm{NH_3} > \mathrm{H_2O}$. That is why $[\mathrm{PtCl_4}]^{2-}$ with ammonia gives precisely the *cis* isomer: the second $\mathrm{NH_3}$ replaces a chloride *trans* to another chloride, not to ammonia. The industrial synthesis of cisplatin is based on this (in practice via $[\mathrm{PtI_4}]^{2-}$, because iodide has an even stronger trans effect than chloride).

## Preveri se

? Which description matches the splitting of the $d$ orbitals in a tetrahedral field?
- Three orbitals at the bottom, two at the top, the same splitting as in an octahedron.
~ This is octahedral splitting; in a tetrahedron the ligands lie between the axes, so the arrangement is reversed.
+ Two orbitals ($e$) at the bottom, three ($t_2$) at the top, a splitting of about $\frac{4}{9}\Delta_\mathrm{o}$.
- Two orbitals at the bottom, three at the top, a splitting larger than $\Delta_\mathrm{o}$.
~ Four ligands instead of six, not pointing directly at the orbitals, give a smaller splitting, not a larger one.
> In a tetrahedron $d_{xy}$, $d_{xz}$, $d_{yz}$ ($t_2$) are raised because they are closer to the ligands; $\Delta_\mathrm{t} \approx \frac{4}{9}\Delta_\mathrm{o}$.

? For a cobalt(II) complex with the octahedral splitting $\Delta_\mathrm{o} \approx 110\,\mathrm{kJ/mol}$, estimate the splitting in a tetrahedral complex with the same ligand.
- about $110\,\mathrm{kJ/mol}$
~ The splitting is not independent of the shape; fewer ligands give a weaker field.
+ about $50\,\mathrm{kJ/mol}$
- about $250\,\mathrm{kJ/mol}$
~ You multiplied by $\frac{9}{4}$ instead of by $\frac{4}{9}$.
- about $10\,\mathrm{kJ/mol}$
~ The splitting is smaller but of the same order of magnitude; the ratio is about $0.44$, not $0.1$.
> $\frac{4}{9} \cdot 110\,\mathrm{kJ/mol} \approx 49\,\mathrm{kJ/mol}$, which is less than the pairing energy, so the complex is high-spin.

? Why is $[\mathrm{Ni(en)_3}]^{2+}$ about $10$ orders of magnitude more stable than $[\mathrm{Ni(NH_3)_6}]^{2+}$?
- Because the Ni–N bond with ethylenediamine is much stronger.
~ The donor atom is nitrogen in both cases, and the enthalpies of formation are similar.
- Because ethylenediamine is charged and the metal attracts it more strongly.
~ Ethylenediamine is a neutral molecule, just like ammonia.
+ Because the exchange increases the number of free particles, which increases the entropy.
> The chelate effect: $4 \to 7$ particles, $\Delta S^\circ > 0$; in addition, the other end of a bound chelating ligand stays right next to the metal.

? Which formula corresponds to the name potassium hexacyanidoferrate(III)?
- $\mathrm{K_4[Fe(CN)_6]}$
~ This is hexacyanidoferrate(II): with Fe(III) the charge of the anion is $3 - 6 = -3$, so there are three potassium ions.
+ $\mathrm{K_3[Fe(CN)_6]}$
- $\mathrm{K[Fe(CN)_6]}$
~ You forgot the charges of the ligands: six $\mathrm{CN^-}$ give the anion the charge $-3$, not $-1$.
- $\mathrm{K_3[Fe(CN)_3]}$
~ The prefix hexa means six ligands, not three.
> Fe(III) and six $\mathrm{CN^-}$: $[\mathrm{Fe(CN)_6}]^{3-}$, with three $\mathrm{K^+}$ for neutrality.

? A hospital laboratory has a green substance with the composition $\mathrm{CrCl_3 \cdot 6H_2O}$. With $\mathrm{AgNO_3}$ one mole immediately precipitates $2$ moles of $\mathrm{AgCl}$. Which formula does it have?
- $[\mathrm{Cr(H_2O)_6}]\mathrm{Cl_3}$
~ This form has three free chlorides and would precipitate $3$ moles of $\mathrm{AgCl}$; it is violet.
+ $[\mathrm{Cr(H_2O)_5Cl}]\mathrm{Cl_2 \cdot H_2O}$
- $[\mathrm{Cr(H_2O)_3Cl_3}] \cdot 3\,\mathrm{H_2O}$
~ A neutral complex has no free chlorides, so a precipitate would not form immediately.
> Two free chlorides mean one chloride in the inner sphere; the water it displaced is outside in the crystal. This is hydrate isomerism.

:::simboli
\Delta_\mathrm{o} | octahedral crystal field splitting | | kJ/mol
\Delta_\mathrm{t} | tetrahedral crystal field splitting | \Delta_\mathrm{t} \approx \frac{4}{9}\Delta_\mathrm{o} | kJ/mol
\mu | magnetic moment (spin-only) | \mu = \sqrt{n(n+2)}\,\mu_\mathrm{B} | \mu_\mathrm{B}
n | number of unpaired electrons | | –
n_e, n_t | number of electrons in $e$ and $t_2$ respectively | | –
\beta_3, \beta_6, \beta_3' | overall formation constants | | – | with the appropriate concentration units
K | equilibrium constant | | – | in mol/L for the replacement of chloride
\Delta G | standard change in Gibbs energy | \Delta G^\circ = -RT\ln K | kJ/mol
\Delta H | standard enthalpy of reaction | | kJ/mol
\Delta S | standard entropy of reaction | | J/(mol\,K)
R | molar gas constant | | J/(mol\,K)
T | temperature | | K
x | fraction of the substituted (aqua) form | | –
M | molar mass | | g/mol | also the symbol for the metal in $\mathrm{ML_6}$
m | mass | | g
:::
