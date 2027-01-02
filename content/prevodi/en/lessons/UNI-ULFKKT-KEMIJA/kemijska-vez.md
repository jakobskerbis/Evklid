---
izvirnik: 1d605489fe28
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Sugar melts into caramel in a dry pan, while salt stays solid up to $801\,^\circ\mathrm{C}$. Both dissolve in water, but oil does not. Guess: what do salt and sugar have in common that makes them dissolve in water, and what sets them apart? The keys to the puzzle are the **chemical bond** and the **forces between molecules**.

From **electronegativity** we infer the type of bond, from the **VSEPR** model and **hybridisation** the shape of the molecule, and from shape and polarity the **intermolecular forces**, which determine boiling point, solubility and the structure of DNA and proteins.

## Razlaga

### Electronegativity and types of bonds

**Electronegativity** $\chi$ is a measure of how strongly an atom in a bond attracts the shared electrons. On the Pauling scale it is highest for fluorine ($3.98$), high for oxygen ($3.44$), nitrogen ($3.04$) and chlorine ($3.16$), and low for the alkali metals (sodium $0.93$).

Compare three substances that all contain chlorine. Table salt $\mathrm{NaCl}$ ($\Delta\chi = 3.16 - 0.93 = 2.23$) is a hard crystal of ions. Hydrogen chloride $\mathrm{HCl}$ ($\Delta\chi = 0.96$) is a gas of molecules with two partial charges. Chlorine $\mathrm{Cl_2}$ ($\Delta\chi = 0$) is a gas of completely symmetrical molecules. The pattern: the greater the difference, the more the shared pair shifts towards one atom, and at the greatest differences an electron is transferred completely. Such comparisons give a rule of thumb for the difference $\Delta\chi$ between the bonded atoms:

- $\Delta\chi < 0.4$: **non-polar covalent** bond (the electrons are evenly distributed, e.g. $\mathrm{Cl_2}$, the $\mathrm{C{-}H}$ bond),
- $0.4 \le \Delta\chi \le 1.7$: **polar covalent** bond (partial charges $\delta^+$ and $\delta^-$, e.g. $\mathrm{H{-}Cl}$, $\mathrm{O{-}H}$),
- $\Delta\chi > 1.7$: predominantly **ionic** bond (electron transfer, e.g. $\mathrm{NaCl}$).

The boundaries are not sharp: the transition from a covalent to an ionic bond is continuous.

### The ionic bond

An atom with a low ionisation energy (a metal) gives up electrons, and an atom with a high electron affinity (a non-metal) accepts them. The resulting cations and anions attract each other electrically in all directions, so they do not form molecules but an **ionic crystal lattice**. The strength of the lattice is described by the **lattice enthalpy** $\Delta H_{\mathrm{latt}}$: the enthalpy change when one mole of the crystal is formed from gaseous ions, e.g. $\mathrm{Na^+(g) + Cl^-(g) \to NaCl(s)}$. It is negative; its absolute value is the **lattice energy**. From Coulomb's law $E = \frac{z_+ z_- e^2}{4\pi\varepsilon_0 r}$ ($z_+$, $z_-$: charge numbers of the ions, $r$: distance, $e$: elementary charge) it follows that, for the same type of lattice, $|\Delta H_{\mathrm{latt}}|$ is approximately proportional to $\frac{|z_+ z_-|}{r_+ + r_-}$: larger charges and smaller ions give a stronger lattice (and a higher melting point). Ionic substances are hard and brittle, and conduct electricity when molten and in solution.

**The Born-Haber cycle.** We cannot measure the lattice enthalpy directly. Since enthalpy is a state function, by **Hess's law** the enthalpy of formation equals the sum of the enthalpies along the path via the gaseous ions. For a compound $\mathrm{MX}$ formed from the metal $\mathrm{M(s)}$ and diatomic $\mathrm{X_2(g)}$:

$$\Delta H_f^\circ = \Delta H_{\mathrm{sub}}(\mathrm{M}) + I(\mathrm{M}) + \tfrac{1}{2}D(\mathrm{X_2}) + \Delta H_{\mathrm{ea}}(\mathrm{X}) + \Delta H_{\mathrm{latt}},$$

where $I$ is the ionisation energy, $D$ the bond dissociation energy and $\Delta H_{\mathrm{ea}}$ the electron gain enthalpy. From the known terms we express $\Delta H_{\mathrm{latt}}$.

### The covalent bond

Two atoms share an electron pair. A **Lewis structure** shows the bonding and non-bonding (lone) electron pairs. Procedure: (1) count the valence electrons (for ions add or subtract the charge), (2) connect the atoms with single bonds, (3) complete the octets of the outer atoms, (4) place what is left on the central atom, (5) if necessary, form double or triple bonds. The **formal charge** of an atom is

$$\mathrm{FC} = (\text{valence } e^-) - (\text{non-bonding } e^-) - \tfrac{1}{2}(\text{bonding } e^-),$$

we assign to an atom all its non-bonding electrons and half of its bonding ones. The sum of the formal charges equals the charge of the species. The best structure has formal charges as close to zero as possible, with negative ones on the more electronegative atoms. Atoms of period 3 and beyond ($\mathrm{P}$, $\mathrm{S}$, $\mathrm{Cl}$, $\mathrm{Xe}$) can have an **expanded octet** ($\mathrm{PCl_5}$, $\mathrm{SF_6}$).

**Resonance.** If several Lewis structures can be drawn for the same arrangement of atoms (e.g. $\mathrm{O_3}$, $\mathrm{CO_3^{2-}}$), the actual state is a **resonance hybrid**: the $\pi$ electrons are delocalised, the equivalent bonds have equal lengths, and the bond order is the average (in $\mathrm{CO_3^{2-}}$ it is $\frac{4}{3}$, because one double bond is spread over three bonds). The **bond order** (single, double, triple) is related to the length and energy of the bond: for carbon, $\mathrm{C{-}C}$ is approximately $154\,\mathrm{pm}$ long ($347\,\mathrm{kJ/mol}$), $\mathrm{C{=}C}$ $134\,\mathrm{pm}$ ($614\,\mathrm{kJ/mol}$) and $\mathrm{C{\equiv}C}$ $120\,\mathrm{pm}$ ($839\,\mathrm{kJ/mol}$).

### The VSEPR model

The electron pairs around the central atom repel each other and arrange themselves as far apart as possible. We count **electron groups**: each bonded atom (regardless of the bond order) and each lone pair. The notation $\mathrm{AX}_m\mathrm{E}_n$ means a central atom $\mathrm{A}$, $m$ bonded atoms and $n$ lone pairs.

:::premisli
Methane $\mathrm{CH_4}$ has four bonds around the carbon and an angle of $109.5^\circ$. Ammonia $\mathrm{NH_3}$ has three bonds and one lone pair around the nitrogen, so also four groups. Will the $\mathrm{H{-}N{-}H}$ angle be larger or smaller than $109.5^\circ$?
---
Smaller, about $107^\circ$. The arrangement of the groups is still tetrahedral, but a lone pair is closer to the nucleus and repels more strongly than a bonding pair, so it pushes the bonds together.
:::

- $2$ groups: linear, $180^\circ$ ($\mathrm{CO_2}$),
- $3$ groups: trigonal planar, $120^\circ$ ($\mathrm{BF_3}$); with one lone pair, bent ($\mathrm{SO_2}$),
- $4$ groups: tetrahedral, $109.5^\circ$ ($\mathrm{CH_4}$); $\mathrm{AX_3E}$ trigonal pyramidal ($\mathrm{NH_3}$, approximately $107^\circ$); $\mathrm{AX_2E_2}$ bent ($\mathrm{H_2O}$, approximately $104.5^\circ$),
- $5$ groups: trigonal bipyramidal ($\mathrm{PCl_5}$, $90^\circ$ and $120^\circ$); lone pairs occupy equatorial positions: $\mathrm{AX_4E}$ a distorted tetrahedron or “seesaw” ($\mathrm{SF_4}$), $\mathrm{AX_3E_2}$ T-shaped ($\mathrm{ClF_3}$), $\mathrm{AX_2E_3}$ linear ($\mathrm{XeF_2}$, $\mathrm{I_3^-}$),
- $6$ groups: octahedral ($\mathrm{SF_6}$, $90^\circ$); $\mathrm{AX_5E}$ square pyramidal ($\mathrm{BrF_5}$), $\mathrm{AX_4E_2}$ square planar ($\mathrm{XeF_4}$, lone pairs opposite each other).

Lone pairs repel more strongly than bonding pairs, so they compress the angles. The **arrangement of the electron groups** and the **shape of the molecule** (the arrangement of the atoms) differ when the central atom has lone pairs.

### Hybridisation

The atomic orbitals of the central atom mix into equivalent **hybrid orbitals**, directed as VSEPR requires. The number of hybrid orbitals equals the number of electron groups:

- $2$ groups: $sp$ (one $s$ and one $p$), $180^\circ$,
- $3$ groups: $sp^2$, $120^\circ$,
- $4$ groups: $sp^3$, $109.5^\circ$,
- $5$ and $6$ groups: formally $sp^3d$ and $sp^3d^2$.

From $k$ atomic orbitals exactly $k$ hybrid ones are formed. Hybrid orbitals form **$\sigma$ bonds** (overlap along the bond axis). Unhybridised $p$ orbitals can overlap sideways to form **$\pi$ bonds**. A single bond is one $\sigma$, a double bond $\sigma + \pi$, a triple bond $\sigma + 2\pi$. Since a $\pi$ bond requires parallel $p$ orbitals, there is no free rotation about a double bond (hence *cis-trans* isomerism).

### Polarity of a molecule

Polar bonds do not yet mean a polar molecule. Two charges $+q$ and $-q$ at a distance $d$ have a **dipole moment** of magnitude $\mu = q d$ (unit $\mathrm{C\,m}$ or the debye, $1\,\mathrm{D} = 3.336 \cdot 10^{-30}\,\mathrm{C\,m}$). The dipole moment of a molecule is the vector sum of the dipole moments of its bonds; a molecule is polar if and only if this sum is not zero. In symmetrical molecules ($\mathrm{CO_2}$, $\mathrm{BF_3}$, $\mathrm{CH_4}$, $\mathrm{CCl_4}$) they cancel and the molecule is non-polar; in bent $\mathrm{H_2O}$ or pyramidal $\mathrm{NH_3}$ they do not.

### Molecular orbital theory

In MO theory **molecular orbitals** are linear combinations of atomic orbitals and extend over the whole molecule; from $k$ atomic orbitals $k$ molecular orbitals are formed. The sum of the atomic orbitals (constructive overlap) gives a **bonding** orbital of lower energy, and their difference an **antibonding** one (label $*$) of higher energy. We fill the orbitals in order of energy, following the Pauli principle and Hund's rule. For diatomic molecules of period 2 the order is

$$\sigma_{2s} < \sigma^*_{2s} < \sigma_{2p} < \pi_{2p} < \pi^*_{2p} < \sigma^*_{2p} \quad (\mathrm{O_2},\ \mathrm{F_2}),$$

in $\mathrm{B_2}$, $\mathrm{C_2}$ and $\mathrm{N_2}$, $\pi_{2p}$ lies below $\sigma_{2p}$. The **bond order** is

$$\text{bond order} = \tfrac{1}{2}\left(n_{\text{bonding}} - n_{\text{antibonding}}\right).$$

A molecule is stable only if its bond order is greater than $0$ ($\mathrm{He_2}$ has order $0$ and does not exist); a higher order means a shorter and stronger bond. A molecule with unpaired electrons is **paramagnetic**. For $\mathrm{N_2}$ the order is $3$ and for $\mathrm{O_2}$ it is $2$, and $\mathrm{O_2}$ has two unpaired electrons in $\pi^*$ orbitals: oxygen is paramagnetic, which the Lewis structure with all electrons paired does not explain.

### Intermolecular forces

From the weakest to the strongest, roughly:

- **dispersion (London) forces**: between all molecules, because of instantaneous dipoles; greater for a larger number of electrons and a larger molecular surface,
- **dipole-dipole**: between polar molecules,
- **hydrogen bond**: when hydrogen is bonded to $\mathrm{F}$, $\mathrm{O}$ or $\mathrm{N}$ and is attracted by a lone pair of a neighbouring molecule ($10$ to $40\,\mathrm{kJ/mol}$),
- **ion-dipole**: when ionic substances dissolve in water.

All of them are much weaker than covalent bonds ($150$ to $1000\,\mathrm{kJ/mol}$). Stronger intermolecular forces mean a higher boiling point, higher surface tension and higher viscosity. Propane ($44.1\,\mathrm{g/mol}$, dispersion forces only), dimethyl ether ($46.1\,\mathrm{g/mol}$, also dipole-dipole) and ethanol ($46.1\,\mathrm{g/mol}$, also hydrogen bonds through the $\mathrm{O{-}H}$ group) have almost equal dispersion forces, but boiling points of $-42\,^\circ\mathrm{C}$, $-24\,^\circ\mathrm{C}$ and $78\,^\circ\mathrm{C}$. For solubility the rule is “like dissolves like”.

:::premisli
Now go back to the puzzle from the introduction: why does sugar dissolve in water but oil does not, although sugar is not an ionic substance like salt?
---
Sugar has many $\mathrm{O{-}H}$ groups and forms hydrogen bonds with water, while salt binds to water through ion-dipole forces. Oil is almost non-polar and has only dispersion forces; water molecules prefer to stay linked to each other by hydrogen bonds and push the oil out.
:::

## Rešeni primeri

### Example 1 (easier)

Use electronegativities to classify the bonds in table salt $\mathrm{NaCl}$, in $\mathrm{HCl}$ and $\mathrm{Cl_2}$, and the $\mathrm{C{-}H}$ bond in methane. Electronegativities: $\chi(\mathrm{Na}) = 0.93$, $\chi(\mathrm{H}) = 2.20$, $\chi(\mathrm{C}) = 2.55$, $\chi(\mathrm{Cl}) = 3.16$.

**Podatki:** $\chi(\mathrm{Na}) = 0.93$, $\chi(\mathrm{H}) = 2.20$, $\chi(\mathrm{C}) = 2.55$, $\chi(\mathrm{Cl}) = 3.16$; bonds $\mathrm{Na{-}Cl}$, $\mathrm{H{-}Cl}$, $\mathrm{Cl{-}Cl}$, $\mathrm{C{-}H}$
**Iščemo:** the type of each bond and the atom that carries the partial negative charge

:::formula
$\Delta\chi = \chi_{\text{larger}} - \chi_{\text{smaller}}$; $\Delta\chi < 0.4$ non-polar, $0.4$ to $1.7$ polar covalent, $> 1.7$ ionic
:::

**Rešitev:**

1. $\mathrm{NaCl}$: $\Delta\chi = 3.16 - 0.93 = 2.23 > 1.7$, ionic bond; chlorine is the anion $\mathrm{Cl^-}$.
2. $\mathrm{HCl}$: $\Delta\chi = 3.16 - 2.20 = 0.96$, polar covalent; $\delta^-$ is on chlorine.
3. $\mathrm{Cl_2}$: $\Delta\chi = 0$, non-polar covalent.
4. $\mathrm{C{-}H}$: $\Delta\chi = 2.55 - 2.20 = 0.35 < 0.4$, practically non-polar.
5. Answer: $\mathrm{NaCl}$ has an ionic bond, $\mathrm{HCl}$ a polar covalent bond (negative pole on $\mathrm{Cl}$), and $\mathrm{Cl_2}$ and $\mathrm{C{-}H}$ have non-polar covalent bonds.

### Example 2

Use the VSEPR model to determine the shape, the approximate bond angle, the hybridisation of the central atom and the polarity of the molecules $\mathrm{NH_3}$ and $\mathrm{BF_3}$. Nitrogen has $5$, boron $3$, hydrogen $1$ and fluorine $7$ valence electrons.

**Podatki:** $\mathrm{NH_3}$ and $\mathrm{BF_3}$; valence electrons: $\mathrm{N}$ $5$, $\mathrm{B}$ $3$, $\mathrm{H}$ $1$, $\mathrm{F}$ $7$
**Iščemo:** the shape, angle, hybridisation and polarity of both molecules

:::formula
Number of electron groups $=$ bonded atoms $+$ lone pairs; $\mathrm{AX}_m\mathrm{E}_n$; $2 \to sp$, $3 \to sp^2$, $4 \to sp^3$
:::

**Rešitev:**

1. $\mathrm{NH_3}$: $5 + 3 \cdot 1 = 8$ valence electrons, that is, $4$ pairs. Three pairs are bonding ($\mathrm{N{-}H}$), and one is a lone pair on nitrogen: $\mathrm{AX_3E}$.
2. Four groups: tetrahedral arrangement, $sp^3$ hybridisation. The shape of the molecule (atoms only) is **trigonal pyramidal**; the lone pair compresses the angle to approximately $107^\circ$.
3. The dipoles of the $\mathrm{N{-}H}$ bonds ($\Delta\chi = 0.84$) do not cancel in the pyramid: $\mathrm{NH_3}$ is **polar**.
4. $\mathrm{BF_3}$: $3 + 3 \cdot 7 = 24$ electrons. Three $\mathrm{B{-}F}$ bonds ($3$ pairs), each fluorine has $3$ lone pairs ($9$ pairs), in total $12$ pairs $= 24$ electrons. Boron has no lone pair: $\mathrm{AX_3}$.
5. Three groups: **trigonal planar**, $120^\circ$, $sp^2$ hybridisation; boron has only $6$ electrons (an incomplete octet), and its empty $p$ orbital makes it a Lewis acid.
6. Three equal dipoles at $120^\circ$ cancel: $\mathrm{BF_3}$ is **non-polar**, although its bonds are very polar.
7. Answer: $\mathrm{NH_3}$ is a polar trigonal pyramid with angles of about $107^\circ$ ($sp^3$), and $\mathrm{BF_3}$ is a non-polar trigonal planar molecule with angles of $120^\circ$ ($sp^2$).

### Example 3 (harder)

Use the Born-Haber cycle to calculate the lattice enthalpy of sodium chloride. Then calculate the enthalpy of formation of the gaseous ions $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ from the gaseous atoms and explain why the formation of $\mathrm{NaCl(s)}$ from its elements is nevertheless exothermic. Data in $\mathrm{kJ/mol}$: enthalpy of sublimation of sodium $107$, first ionisation energy of sodium $496$, dissociation energy of $\mathrm{Cl_2}$ $242$, electron gain enthalpy of chlorine $-349$, standard enthalpy of formation of $\mathrm{NaCl(s)}$ $-411$.

**Podatki:** $\Delta H_{\mathrm{sub}}(\mathrm{Na}) = 107\,\mathrm{kJ/mol}$, $I(\mathrm{Na}) = 496\,\mathrm{kJ/mol}$, $D(\mathrm{Cl_2}) = 242\,\mathrm{kJ/mol}$, $\Delta H_{\mathrm{ea}}(\mathrm{Cl}) = -349\,\mathrm{kJ/mol}$, $\Delta H_f^\circ(\mathrm{NaCl}) = -411\,\mathrm{kJ/mol}$
**Iščemo:** $\Delta H_{\mathrm{latt}}(\mathrm{NaCl})$, the enthalpy of $\mathrm{Na(g) + Cl(g) \to Na^+(g) + Cl^-(g)}$ and an explanation

:::formula
$\Delta H_f^\circ = \Delta H_{\mathrm{sub}}(\mathrm{M}) + I(\mathrm{M}) + \tfrac{1}{2}D(\mathrm{X_2}) + \Delta H_{\mathrm{ea}}(\mathrm{X}) + \Delta H_{\mathrm{latt}}$ (Hess's law)
:::

**Rešitev:**

1. The path via the gaseous ions: $\mathrm{Na(s) \to Na(g)}$ ($+107$), $\mathrm{Na(g) \to Na^+(g) + e^-}$ ($+496$), $\mathrm{\tfrac{1}{2}Cl_2(g) \to Cl(g)}$ ($\tfrac{1}{2} \cdot 242 = +121$; we split only half a mole of $\mathrm{Cl_2}$, because we need one mole of atoms), $\mathrm{Cl(g) + e^- \to Cl^-(g)}$ ($-349$), $\mathrm{Na^+(g) + Cl^-(g) \to NaCl(s)}$ ($\Delta H_{\mathrm{latt}}$).
2. The sum of the known steps: $107 + 496 + 121 - 349 = 375\,\mathrm{kJ/mol}$.
3. From Hess's law: $\Delta H_{\mathrm{latt}} = -411 - 375 = -786\,\mathrm{kJ/mol}$.
4. Formation of the ions from the gaseous atoms: $I + \Delta H_{\mathrm{ea}} = 496 - 349 = +147\,\mathrm{kJ/mol}$. The transfer of an electron between isolated atoms is therefore endothermic, even for a pair as favourable as sodium and chlorine.
5. The sum of all the endothermic steps is $107 + 496 + 121 = 724\,\mathrm{kJ/mol}$, and electron gain returns only $349\,\mathrm{kJ/mol}$. The overall process becomes exothermic only because of the attraction of the ions in the lattice: $|\Delta H_{\mathrm{latt}}| = 786\,\mathrm{kJ/mol}$ exceeds the net cost $375\,\mathrm{kJ/mol}$ by $411\,\mathrm{kJ/mol}$.
6. Answer: the lattice enthalpy of $\mathrm{NaCl}$ is $-786\,\mathrm{kJ/mol}$; forming the gaseous ions from the atoms costs $+147\,\mathrm{kJ/mol}$, and the ionic compound is stable because of the large lattice enthalpy.

### Example 4: your turn

Sucrose molecules contain $\mathrm{C{-}H}$, $\mathrm{C{-}O}$ and $\mathrm{O{-}H}$ bonds. Rank them by polarity and explain which forces link sugar with water. Electronegativities: $\chi(\mathrm{H}) = 2.20$, $\chi(\mathrm{C}) = 2.55$, $\chi(\mathrm{O}) = 3.44$.

**Podatki:** $\chi(\mathrm{H}) = 2.20$, $\chi(\mathrm{C}) = 2.55$, $\chi(\mathrm{O}) = 3.44$; bonds $\mathrm{C{-}H}$, $\mathrm{C{-}O}$, $\mathrm{O{-}H}$
**Iščemo:** the order of bond polarity and the type of forces between sugar and water

:::formula
$\Delta\chi = \chi_{\text{larger}} - \chi_{\text{smaller}}$; a hydrogen bond forms when $\mathrm{H}$ is bonded to $\mathrm{O}$, $\mathrm{N}$ or $\mathrm{F}$
:::

**Rešitev:**

1. $\mathrm{C{-}H}$: $\Delta\chi = 2.55 - 2.20 = 0.35$, practically non-polar, because the difference is below the limit of $0.4$.
2. $\mathrm{C{-}O}$: $\Delta\chi = 3.44 - 2.55 = 0.89$, polar covalent; $\delta^-$ is on oxygen, because it attracts the shared pair more strongly.
3. Calculate $\Delta\chi$ for $\mathrm{O{-}H}$ as well and work out which forces link sugar with water, then check:

:::premisli
Which bond is the most polar, and what kind of forces arise between sugar and water molecules?
---
$\mathrm{O{-}H}$: $\Delta\chi = 3.44 - 2.20 = 1.24$, the most polar bond (the order is $\mathrm{O{-}H} > \mathrm{C{-}O} > \mathrm{C{-}H}$). Since the hydrogen is bonded to oxygen, the $\mathrm{O{-}H}$ groups of sugar form hydrogen bonds with water; that is why sugar dissolves.
:::

## Pogoste napake

- **Confusing bonds with intermolecular forces.** When water boils, it is not the $\mathrm{O{-}H}$ bonds within the molecule that break but the hydrogen bonds **between** molecules.
- **Polar bonds mean a polar molecule.** $\mathrm{CO_2}$ and $\mathrm{CCl_4}$ have polar bonds but are non-polar because of their symmetry.
- **A double bond counts as two groups.** In VSEPR a multiple bond is a single group; $\mathrm{CO_2}$ has two groups around the carbon and is linear ($sp$).
- **A hydrogen bond with hydrogen on carbon.** $\mathrm{CH_4}$ or $\mathrm{CH_3OCH_3}$ do not form hydrogen bonds with themselves; the hydrogen must be bonded to $\mathrm{F}$, $\mathrm{O}$ or $\mathrm{N}$.

## Povzetek

- $\Delta\chi$ roughly distinguishes a non-polar ($< 0.4$), a polar covalent ($0.4$ to $1.7$) and an ionic bond ($> 1.7$).
- Ionic bond: electrostatic attraction of ions in a lattice; the lattice energy increases with the charges and decreases with the size of the ions.
- Covalent bond: shared electron pairs; Lewis structure, formal charge, bond order (higher order: shorter and stronger bond).
- VSEPR: a number of groups $2, 3, 4$ gives a linear ($180^\circ$), trigonal planar ($120^\circ$), tetrahedral ($109.5^\circ$) arrangement; lone pairs change the shape and compress the angles.
- Hybridisation $sp$, $sp^2$, $sp^3$ corresponds to $2$, $3$, $4$ groups; a single bond is $\sigma$, a double bond $\sigma + \pi$, a triple bond $\sigma + 2\pi$.
- Intermolecular forces: dispersion $<$ dipole-dipole $<$ hydrogen bonds; they determine boiling points and solubility.
- The Born-Haber cycle (Hess's law) gives the lattice enthalpy; MO theory: bond order $\tfrac{1}{2}(n_{\text{bonding}} - n_{\text{antibonding}})$, unpaired electrons mean paramagnetism.

## Za izpit

You must be able to state:

- the definition of electronegativity and the approximate limits of $\Delta\chi$ between non-polar covalent, polar covalent and ionic bonds;
- the definition of lattice enthalpy, its dependence on the charges and radii of the ions (Coulomb's law) and the derivation of the Born-Haber cycle from Hess's law;
- the procedure for drawing a Lewis structure, the definition of formal charge and the meaning of resonance (average bond order);
- the VSEPR rules for $2$ to $6$ electron groups with lone pairs, the corresponding hybridisation, and $\sigma$ and $\pi$ bonds;
- the condition for a polar molecule (vector sum of the dipole moments, $\mu = q d$) and the influence of intermolecular forces on boiling point and solubility;
- the bond order in MO theory, the order of the orbitals for diatomic molecules of period 2 and the conclusion about paramagnetism.

### Task 1

The second electron gain enthalpy of oxygen, $\mathrm{O^-(g) + e^- \to O^{2-}(g)}$, cannot be measured. Calculate it using the Born-Haber cycle for $\mathrm{MgO}$ and explain its sign. Then justify why $\mathrm{Mg^{2+}O^{2-}}$ is formed and not $\mathrm{Mg^+O^-}$. Data in $\mathrm{kJ/mol}$: $\Delta H_f^\circ(\mathrm{MgO}) = -602$, $\Delta H_{\mathrm{sub}}(\mathrm{Mg}) = 148$, $I_1(\mathrm{Mg}) = 738$, $I_2(\mathrm{Mg}) = 1451$, $D(\mathrm{O_2}) = 498$, $\Delta H_{\mathrm{ea},1}(\mathrm{O}) = -141$, $\Delta H_{\mathrm{latt}}(\mathrm{MgO}) = -3850$.

**Rešitev:**

1. The steps of the cycle: $\mathrm{Mg(s) \to Mg(g)}$ ($+148$), $\mathrm{Mg(g) \to Mg^+(g)}$ ($+738$), $\mathrm{Mg^+(g) \to Mg^{2+}(g)}$ ($+1451$), $\mathrm{\tfrac{1}{2}O_2 \to O(g)}$ ($\tfrac{1}{2} \cdot 498 = +249$), $\mathrm{O \to O^-}$ ($-141$), $\mathrm{O^- \to O^{2-}}$ ($\Delta H_{\mathrm{ea},2}$), $\mathrm{Mg^{2+}(g) + O^{2-}(g) \to MgO(s)}$ ($-3850$).
2. Hess's law: $-602 = 148 + 738 + 1451 + 249 - 141 + \Delta H_{\mathrm{ea},2} - 3850$.
3. The sum of the known steps without the lattice: $148 + 738 + 1451 + 249 - 141 = 2445\,\mathrm{kJ/mol}$; with the lattice $2445 - 3850 = -1405\,\mathrm{kJ/mol}$.
4. $\Delta H_{\mathrm{ea},2} = -602 + 1405 = +803\,\mathrm{kJ/mol}$.
5. The sign: we add the second electron to an already negative ion $\mathrm{O^-}$, which repels it, so the process is strongly endothermic; the ion $\mathrm{O^{2-}}$ is not stable in the gas phase and is stabilised only by the lattice.
6. The additional cost of $\mathrm{Mg^{2+}O^{2-}}$ compared with $\mathrm{Mg^+O^-}$ is $I_2 + \Delta H_{\mathrm{ea},2} = 1451 + 803 = 2254\,\mathrm{kJ/mol}$. But the product of the charges is $4$ instead of $1$, so by Coulomb's law the lattice enthalpy is roughly $4$ times larger: for $\mathrm{Mg^+O^-}$ it would be about $-3850/4 \approx -963\,\mathrm{kJ/mol}$, and the gain $3850 - 963 = 2887\,\mathrm{kJ/mol}$ exceeds the cost.
7. Answer: $\Delta H_{\mathrm{ea},2}(\mathrm{O}) \approx +803\,\mathrm{kJ/mol}$; nevertheless $\mathrm{Mg^{2+}O^{2-}}$ is formed, because the lattice of doubly charged ions releases much more energy than the second electron costs.

### Task 2

Use a molecular orbital diagram to derive the valence electron configuration and bond order of $\mathrm{O_2^+}$, $\mathrm{O_2}$, $\mathrm{O_2^-}$ and $\mathrm{O_2^{2-}}$. Rank the species by bond length, justify which ones are paramagnetic and explain why the Lewis structure does not predict the paramagnetism of $\mathrm{O_2}$.

**Rešitev:**

1. Oxygen has $6$ valence electrons, so $\mathrm{O_2}$ has $12$; $\mathrm{O_2^+}$ has $11$, $\mathrm{O_2^-}$ $13$ and $\mathrm{O_2^{2-}}$ $14$. The order for $\mathrm{O_2}$: $\sigma_{2s} < \sigma^*_{2s} < \sigma_{2p} < \pi_{2p} < \pi^*_{2p} < \sigma^*_{2p}$.
2. $\mathrm{O_2}$: $(\sigma_{2s})^2(\sigma^*_{2s})^2(\sigma_{2p})^2(\pi_{2p})^4(\pi^*_{2p})^2$. There are $8$ bonding and $4$ antibonding electrons: bond order $\tfrac{1}{2}(8 - 4) = 2$. By Hund's rule the two electrons in the two equivalent $\pi^*$ orbitals are unpaired.
3. The only differences are in $\pi^*$: $\mathrm{O_2^+}$ $(\pi^*)^1$, order $\tfrac{1}{2}(8 - 3) = 2.5$; $\mathrm{O_2^-}$ $(\pi^*)^3$, order $\tfrac{1}{2}(8 - 5) = 1.5$; $\mathrm{O_2^{2-}}$ $(\pi^*)^4$, order $\tfrac{1}{2}(8 - 6) = 1$.
4. A higher order means a shorter bond: $\mathrm{O_2^+} < \mathrm{O_2} < \mathrm{O_2^-} < \mathrm{O_2^{2-}}$ (from the shortest to the longest).
5. Unpaired electrons: $\mathrm{O_2^+}$ $1$, $\mathrm{O_2}$ $2$, $\mathrm{O_2^-}$ $1$, $\mathrm{O_2^{2-}}$ $0$. The first three are paramagnetic; the peroxide ion is diamagnetic.
6. The Lewis structure $\mathrm{O{=}O}$ has all its electrons in pairs (two bonding and four non-bonding), because it treats the pairs as localised; only MO theory has the delocalised $\pi^*$ orbitals of equal energy that the two electrons occupy singly.
7. Answer: the bond orders are $2.5$; $2$; $1.5$; $1$, the bond length increases in this order, and $\mathrm{O_2^+}$, $\mathrm{O_2}$ and $\mathrm{O_2^-}$ are paramagnetic.

## Drugače: Na sliki

| Notation | Shape, angle | Hybridisation | Example |
|---|---|---|---|
| $\mathrm{AX_2}$ | linear, $180^\circ$ | $sp$ | $\mathrm{CO_2}$ |
| $\mathrm{AX_3}$ | trigonal planar, $120^\circ$ | $sp^2$ | $\mathrm{BF_3}$ |
| $\mathrm{AX_2E}$ | bent, below $120^\circ$ | $sp^2$ | $\mathrm{SO_2}$ |
| $\mathrm{AX_4}$ | tetrahedral, $109.5^\circ$ | $sp^3$ | $\mathrm{CH_4}$ |
| $\mathrm{AX_3E}$ | trigonal pyramidal, about $107^\circ$ | $sp^3$ | $\mathrm{NH_3}$ |
| $\mathrm{AX_2E_2}$ | bent, about $104.5^\circ$ | $sp^3$ | $\mathrm{H_2O}$ |

## Drugače: Uporaba v stroki

**Chromatography.** In reversed-phase HPLC the stationary phase is non-polar ($\mathrm{C_{18}}$ chains) and the mobile phase is polar (water with methanol). Polar substances elute earlier.

**Molecular biology.** The guanine-cytosine pair forms three hydrogen bonds, adenine-thymine two; DNA with more $\mathrm{G{-}C}$ melts at a higher temperature, which is taken into account when designing PCR primers.

**Refractory materials.** Because of its charges $2+$ and $2-$ and its small ions, $\mathrm{MgO}$ has a lattice enthalpy about $5$ times greater than $\mathrm{NaCl}$ and a melting point above $2800\,^\circ\mathrm{C}$: linings of melting furnaces.

**IR spectroscopy.** A higher bond order means a higher vibrational wavenumber: $\mathrm{C{=}O}$ about $1700\,\mathrm{cm^{-1}}$, $\mathrm{C{\equiv}N}$ about $2250\,\mathrm{cm^{-1}}$.

## Drugače: Bolj natančno

**Percentage ionic character.** Pauling's estimate of the fraction of ionic character is $1 - e^{-(\Delta\chi)^2/4}$. For $\mathrm{HCl}$ ($\Delta\chi = 0.96$) we get about $21\,\%$, for $\mathrm{NaCl}$ ($\Delta\chi = 2.23$) about $71\,\%$. The limit $1.7$ corresponds to approximately $50\,\%$.

**Mixing of $s$ and $p$.** In $\mathrm{B_2}$, $\mathrm{C_2}$ and $\mathrm{N_2}$ the $2s$ and $2p$ orbitals mix, which raises $\sigma_{2p}$ above $\pi_{2p}$. That is why $\mathrm{B_2}$ is paramagnetic, although without mixing we would expect paired electrons.

## Preveri se

? What is the shape of a water molecule?
- linear
~ You are considering only the two bonds and forgetting the two lone pairs on oxygen; these repel the bonds and bend the molecule.
+ bent (angular)
- trigonal planar
~ A trigonal shape requires three groups; oxygen has four (two bonds and two lone pairs).
> Oxygen has two bonds and two lone pairs ($\mathrm{AX_2E_2}$): the electron groups are arranged tetrahedrally, but the atoms form a bent shape with an angle of about $104.5^\circ$.

? What is the hybridisation of carbon in $\mathrm{CO_2}$?
+ $sp$
- $sp^2$
~ The double bond reminds you of ethene ($sp^2$), but the hybridisation is determined by the number of groups around the carbon, and here there are only two.
- $sp^3$
~ You counted each double bond as two groups; in VSEPR a multiple bond is a single group.
> Carbon has two electron groups (two double bonds, each counted once), so it is linear and $sp$ hybridised.

? Between the molecules of which substance do hydrogen bonds act?
- $\mathrm{CH_4}$
~ Methane has many hydrogens, but they are bonded to carbon; the $\mathrm{C{-}H}$ bond is almost non-polar and the hydrogen has almost no partial positive charge.
- $\mathrm{CCl_4}$
~ The $\mathrm{C{-}Cl}$ bonds are polar, but the molecule is symmetrical and contains no hydrogen at all; only dispersion forces act between the molecules.
+ $\mathrm{CH_3OH}$
> Methanol has a hydrogen bonded to oxygen. In $\mathrm{CH_4}$ and $\mathrm{CCl_4}$ there are no $\mathrm{O{-}H}$, $\mathrm{N{-}H}$ or $\mathrm{F{-}H}$ bonds.

? Which molecule is non-polar although it has polar bonds?
- $\mathrm{H_2O}$
~ The $\mathrm{O{-}H}$ bonds are indeed polar, but water is bent, so the dipoles add up and the molecule is polar.
+ $\mathrm{CO_2}$
- $\mathrm{NH_3}$
~ Three identical atoms sound symmetrical, but the lone pair makes a pyramid; the dipoles all point to the same side and do not cancel.
> In the linear molecule $\mathrm{CO_2}$ the dipoles of the $\mathrm{C{=}O}$ bonds point in opposite directions and cancel.

:::simboli
\Delta H_f | standard enthalpy of formation of the compound | | kJ/mol
\Delta H_{\mathrm{sub}} | enthalpy of sublimation of the metal | | kJ/mol | positive
I | ionisation energy | | kJ/mol | I₁, I₂: first and second
D | bond dissociation energy | | kJ/mol | for X₂ we use ½D
\Delta H_{\mathrm{ea}} | electron gain enthalpy | | kJ/mol | first gain usually negative, second positive
\Delta H_{\mathrm{latt}} | lattice enthalpy | \Delta H_f^\circ = \Delta H_{\mathrm{sub}} + I + \tfrac{1}{2}D + \Delta H_{\mathrm{ea}} + \Delta H_{\mathrm{latt}} | kJ/mol | negative
\mu | dipole moment | \mu = q d | C m | 1 D = 3{,}336·10⁻³⁰ C m
\sigma | sigma bond (overlap along the axis) | | |
\sigma_{2s}, \sigma_{2p} | bonding sigma molecular orbitals | | | antibonding with *
\pi_{2p} | bonding pi molecular orbitals | | | antibonding with *
\mathrm{FC} | formal charge of an atom | \mathrm{FC} = (\text{valence } e^-) - (\text{non-bonding } e^-) - \tfrac{1}{2}(\text{bonding } e^-) | – | the best structure has charges as close to zero as possible
e | electron | | | in Coulomb's law e is the elementary charge, in Pauling's estimate the base of the natural logarithm
n_{\text{bonding}} | number of electrons in bonding orbitals | | –
n_{\text{antibonding}} | number of electrons in antibonding orbitals | | –
\chi | electronegativity | | –
\Delta\chi | difference in electronegativity of the bonded atoms | \Delta\chi = \chi_{\text{larger}} - \chi_{\text{smaller}} | – | below 0.4 non-polar, above 1.7 ionic bond
\chi_{\text{larger}} | larger electronegativity of the bonded atoms | | –
\chi_{\text{smaller}} | smaller electronegativity of the bonded atoms | | –
s | s-type orbital | | | in the hybridisation labels sp, sp², sp³
p | p-type orbital | | | the exponent tells how many p orbitals are involved
:::
