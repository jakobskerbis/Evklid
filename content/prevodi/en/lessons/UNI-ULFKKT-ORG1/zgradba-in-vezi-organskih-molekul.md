---
izvirnik: 21c1c3b603f1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The properties of an organic compound (boiling point, solubility, acidity, reactivity, colour, biological effect) are a consequence of its **structure**: which atoms are connected, by what kind of bonds, at what angles, and how the electrons are distributed. Ethanol and dimethyl ether have the same molecular formula $\mathrm{C_2H_6O}$, yet the first is a liquid that mixes with water and the second is a gas. Diamond and graphite are both pure carbon, but the first is the hardest natural material while the second is soft and conducts electricity. The difference lies in the bonds.

We now connect what we know about chemical bonding with organic molecules:

- **hybridisation** of carbon and other atoms predicts the geometry, the angles and the type of bond ($\sigma$, $\pi$),
- **resonance** describes molecules for which one Lewis structure is not enough, and explains the stability of benzene or the acidity of carboxylic acids,
- **functional groups** are the parts of molecules that determine the chemical behaviour of a whole class of compounds.

You need Lewis structures, electronegativity and a basic idea of the atomic orbitals $s$ and $p$.

## Razlaga

**1. Carbon and Lewis structures.** Carbon has four valence electrons ($1s^2\, 2s^2\, 2p^2$) and in organic molecules it almost always forms **four bonds**: four single bonds, a double and two single, two double, or a triple and a single bond. Hydrogen forms one bond, oxygen two (with two lone pairs of electrons), nitrogen three (with one lone pair), and halogens one (with three lone pairs).

When an atom forms a different number of bonds, it carries a **formal charge**

$$\mathrm{FN} = V - N - \tfrac{1}{2}B,$$

where $V$ is the number of valence electrons of the free atom, $N$ the number of non-bonding electrons and $B$ the number of electrons in the bonds of this atom. Oxygen with one bond and three lone pairs has $\mathrm{FN} = 6 - 6 - 1 = -1$, nitrogen with four bonds (as in the ammonium ion) has $\mathrm{FN} = 5 - 0 - 4 = +1$. The sum of the formal charges equals the charge of the particle. Derivation: we assign to the atom all of its non-bonding electrons and half of the electrons in each bond (the other half belongs to its neighbour); the formal charge is the difference between $V$ and this number, $V - (N + \tfrac{1}{2}B)$.

**2. Hybridisation.** Carbon in methane forms four equivalent bonds at angles of $109.5^\circ$, even though it has one $2s$ orbital and three $2p$ orbitals of different shapes available. The model of **hybridisation** explains this: atomic orbitals of the same atom combine into new, equivalent **hybrid orbitals** that point as far away from each other as possible. More precisely: one $s$ orbital and $m$ $p$ orbitals of the same atom give $m + 1$ equivalent $sp^m$ hybrids, which are mutually orthogonal; the remaining $3 - m$ $p$ orbitals stay unhybridised.

**Derivation of the angles.** Let an $sp^\lambda$ hybrid have the form $h = (s + \sqrt{\lambda}\,p_{\vec u})/\sqrt{1 + \lambda}$, where $p_{\vec u}$ is a $p$ orbital in the direction of the unit vector $\vec u$. The $s$ and $p$ orbitals are orthogonal, and for two $p$ orbitals we have $\langle p_{\vec u_1} | p_{\vec u_2} \rangle = \cos\theta$. From the requirement $\langle h_1 | h_2 \rangle = (1 + \lambda\cos\theta)/(1 + \lambda) = 0$ it follows that $\cos\theta = -1/\lambda$: for $\lambda = 3, 2, 1$ we get $\theta = 109.47^\circ, 120^\circ, 180^\circ$. The fraction of the $s$ orbital in the hybrid is $1/(1 + \lambda)$.

We determine the hybridisation of an atom from its **steric number**: the number of atoms bonded to it plus the number of lone pairs.

| steric number | hybridisation | arrangement and angle | example |
|---|---|---|---|
| $4$ | $sp^3$ | tetrahedral, $109.5^\circ$ | $\mathrm{CH_4}$, $\mathrm{C}$ in ethane |
| $3$ | $sp^2$ | trigonal planar, $120^\circ$ | $\mathrm{C}$ in ethene, $\mathrm{C{=}O}$ |
| $2$ | $sp$ | linear, $180^\circ$ | $\mathrm{C}$ in ethyne, $\mathrm{CO_2}$ |

Heteroatoms are hybridised too. Oxygen in water and alcohols has two bonds and two lone pairs, so it is $sp^3$; because of the repulsion of the lone pairs the angle is smaller, $104.5^\circ$ in water. Nitrogen in ammonia and amines is $sp^3$ with an angle of approximately $107^\circ$.

:::premisli
What is the hybridisation of nitrogen in the nitrile group $\mathrm{R{-}C{\equiv}N}$ and of oxygen in the carbonyl group $\mathrm{C{=}O}$? Count the neighbours and the lone pairs.
---
Nitrogen has one neighbour (C) and one lone pair, so its steric number is $2$: $sp$. Oxygen has one neighbour and two lone pairs, so its steric number is $3$: $sp^2$. The number of bonds does not decide; what counts is neighbours and lone pairs.
:::

**3. $\sigma$ and $\pi$ bonds.** A $\sigma$ bond is formed by the overlap of orbitals **along the axis** between the nuclei (hybrid with hybrid, or hybrid with the $s$ orbital of hydrogen). A $\pi$ bond is formed by the **sideways** overlap of unhybridised $p$ orbitals, which are perpendicular to the plane of the $\sigma$ bonds; the electron density lies above and below the bond axis.

- A **single bond** is one $\sigma$ bond.
- A **double bond** is one $\sigma$ and one $\pi$ bond. The two atoms are usually $sp^2$.
- A **triple bond** is one $\sigma$ and two $\pi$ bonds. The two atoms are $sp$.

Rotation about a single bond is free, but about a double bond it is not, because twisting would break the $\pi$ bond. That is why alkenes have **cis-trans** (E/Z) isomers. Multiple bonds are shorter and stronger:

| bond | length | average bond energy |
|---|---|---|
| $\mathrm{C{-}C}$ | $154\,\mathrm{pm}$ | $347\,\mathrm{kJ/mol}$ |
| $\mathrm{C{=}C}$ | $134\,\mathrm{pm}$ | $614\,\mathrm{kJ/mol}$ |
| $\mathrm{C{\equiv}C}$ | $120\,\mathrm{pm}$ | $839\,\mathrm{kJ/mol}$ |

A $\pi$ bond is weaker than a $\sigma$ bond (a double bond is not twice as strong as a single bond), so it is the site of most reactions of alkenes.

The fraction of the $s$ orbital in a hybrid orbital is $25\,\%$ for $sp^3$, $33\,\%$ for $sp^2$ and $50\,\%$ for $sp$. A larger $s$ fraction means that the electrons are closer to the nucleus: an $sp$ carbon is more electronegative than an $sp^3$ carbon. That is why a hydrogen on ethyne (p$K_\mathrm{a} \approx 25$) is much more acidic than one on ethane (p$K_\mathrm{a} \approx 50$).

**4. Bond polarity.** A bond between atoms of different electronegativity is polar: $\mathrm{C^{\delta+}{-}O^{\delta-}}$, $\mathrm{C^{\delta+}{-}Cl^{\delta-}}$. The $\mathrm{C{-}H}$ bond is almost non-polar. Polar groups allow dipole interactions, and the $\mathrm{O{-}H}$ and $\mathrm{N{-}H}$ groups also hydrogen bonds, which raise the boiling point and the solubility in water.

**5. Resonance.** For some molecules and ions we can draw several correct Lewis structures that differ **only in the arrangement of the $\pi$ electrons and lone pairs**, while the positions of the atoms are the same. Such structures are **resonance structures**, and we connect them with a double-headed arrow $\leftrightarrow$. The real molecule is none of them and does not “jump” between them; it is their **resonance hybrid**: the electrons are **delocalised** over several atoms.

Rules for drawing and assessing them:

1. We move only electrons ($\pi$ bonds and lone pairs), the atoms stay in place; we do not break $\sigma$ bonds.
2. All the structures have the same number of electrons and the same total charge.
3. Atoms of the second period have no more than an octet.
4. A larger contribution comes from structures with more bonds, with full octets, with fewer formal charges and with the negative charge on the more electronegative atom.

Delocalisation lowers the energy, so resonance-stabilised molecules are more stable than expected. We call this difference the **resonance energy**; we measure it as the difference between the expected and the measured enthalpy of hydrogenation (Exercise 1 in “For the exam”). Examples:

- **Benzene** $\mathrm{C_6H_6}$: two Kekulé structures. All the $\mathrm{C{-}C}$ bonds are equally long ($139\,\mathrm{pm}$, between a single and a double bond), the molecule is planar, and six $\pi$ electrons are delocalised around the ring.
- **Carboxylate ion** $\mathrm{RCOO^-}$: the negative charge is spread over both oxygens.
- **Amide group**: the lone pair of nitrogen is delocalised towards the carbonyl oxygen. The $\mathrm{C{-}N}$ bond has partial double-bond character, the group is planar, and nitrogen is in fact $sp^2$. This determines the shape of the peptide bond in proteins.
- **Conjugated systems** (alternating single and double bonds, as in buta-1,3-diene or $\beta$-carotene) have electrons delocalised over the whole chain.

**Hückel's rule.** Let a system be cyclic, planar and fully conjugated (every ring atom has a $p$ orbital). If it has $4k + 2$ $\pi$ electrons ($k = 0, 1, 2, \dots$), it is **aromatic** and particularly stable; if it has $4k$, it is **antiaromatic** and less stable than the corresponding chain. Benzene has $6 = 4 \cdot 1 + 2$ $\pi$ electrons. If the system is not cyclic, planar or fully conjugated, it is non-aromatic.

:::premisli
Cyclohexa-1,3-diene has $4$ $\pi$ electrons in its ring, which is of the form $4k$. Is it antiaromatic?
---
No. Carbons C5 and C6 are $sp^3$ and have no $p$ orbital, so the ring is not fully conjugated. The compound is a non-aromatic diene; counting $4k$ or $4k + 2$ makes sense only when the first three conditions are met.
:::

**6. Functional groups.** A **functional group** is an atom or a group of atoms that determines the characteristic reactions of a compound. We denote a hydrocarbon group by $\mathrm{R}$.

| class | group | example |
|---|---|---|
| alkene | $\mathrm{C{=}C}$ | ethene |
| alkyne | $\mathrm{C{\equiv}C}$ | ethyne |
| arene | benzene ring | methylbenzene |
| haloalkane | $\mathrm{R{-}X}$ ($\mathrm{X}$ = F, Cl, Br, I) | chloromethane |
| alcohol | $\mathrm{R{-}OH}$ | ethanol |
| phenol | $\mathrm{Ar{-}OH}$ | phenol |
| ether | $\mathrm{R{-}O{-}R'}$ | diethyl ether |
| aldehyde | $\mathrm{R{-}CHO}$ | ethanal |
| ketone | $\mathrm{R{-}CO{-}R'}$ | propanone |
| carboxylic acid | $\mathrm{R{-}COOH}$ | ethanoic acid |
| ester | $\mathrm{R{-}COO{-}R'}$ | ethyl ethanoate |
| amide | $\mathrm{R{-}CONH_2}$ | ethanamide |
| amine | $\mathrm{R{-}NH_2}$ | methanamine |
| nitrile | $\mathrm{R{-}C{\equiv}N}$ | ethanenitrile |
| thiol | $\mathrm{R{-}SH}$ | ethanethiol |

Aldehydes, ketones, acids, esters and amides contain the **carbonyl group** $\mathrm{C{=}O}$ with an $sp^2$ carbon. We tell them apart by what else is bonded to the carbonyl carbon.

**7. Degree of unsaturation.** From the molecular formula $\mathrm{C}_c\mathrm{H}_h\mathrm{N}_n\mathrm{O}_o\mathrm{X}_x$ we calculate the number of rings and $\pi$ bonds:

$$\mathrm{SN} = \frac{2c + 2 + n - h - x}{2}.$$

Oxygen does not affect the result. Each ring or $\pi$ bond contributes $1$, a triple bond $2$, a benzene ring $4$ (the ring and three $\pi$ bonds).

**Derivation.** Let the compound be acyclic and saturated with $c$ carbons. The skeleton is connected and has no rings, so it has $c - 1$ $\mathrm{C{-}C}$ bonds, which use $2(c - 1)$ of the $4c$ valences of carbon. This leaves $4c - 2(c - 1) = 2c + 2$ valences for hydrogen. Each ring or $\pi$ bond uses two more valences and reduces the number of H by $2$, so $\mathrm{SN} = (2c + 2 - h)/2$. A halogen is monovalent like H, so we add it to $h$. A trivalent nitrogen inserted into a bond brings one extra valence (one more H): $+n$. A divalent oxygen is inserted without changing the number of H.

## Rešeni primeri

### Example 1 (easier)

For propene $\mathrm{CH_2{=}CH{-}CH_3}$ determine the hybridisation of all the carbon atoms, the approximate bond angles and the number of $\sigma$ and $\pi$ bonds.

**Podatki:** propene $\mathrm{CH_2{=}CH{-}CH_3}$, molecular formula $\mathrm{C_3H_6}$; atoms C1 ($\mathrm{CH_2}$), C2 ($\mathrm{CH}$), C3 ($\mathrm{CH_3}$)
**Iščemo:** the hybridisation of C1, C2, C3, the angles and the number of $\sigma$ and $\pi$ bonds

:::formula
Steric number $4 \to sp^3$ ($109.5^\circ$), $3 \to sp^2$ ($120^\circ$), $2 \to sp$ ($180^\circ$). Single bond: $1\sigma$; double: $1\sigma + 1\pi$; triple: $1\sigma + 2\pi$.
:::

**Rešitev:**

1. C1 is bonded to two H and to C2 (three neighbours, no lone pairs): $sp^2$, angles approximately $120^\circ$.
2. C2 is bonded to C1, H and C3: $sp^2$, angles approximately $120^\circ$.
3. C3 is bonded to C2 and three H: $sp^3$, angles approximately $109.5^\circ$.
4. Bonds: $\mathrm{C1{=}C2}$ gives $1\sigma + 1\pi$, $\mathrm{C2{-}C3}$ gives $1\sigma$, six $\mathrm{C{-}H}$ bonds give $6\sigma$.
5. Total: $1 + 1 + 6 = 8$ $\sigma$ bonds and $1$ $\pi$ bond.
6. Check with the degree of unsaturation: $\mathrm{SN} = \frac{2 \cdot 3 + 2 - 6}{2} = 1$, which corresponds to one $\pi$ bond.
7. Answer: C1 and C2 are $sp^2$ (angles around $120^\circ$), C3 is $sp^3$ (around $109.5^\circ$); propene has $8$ $\sigma$ bonds and $1$ $\pi$ bond.

### Example 2

Draw the resonance structures of the ethanoate (acetate) ion $\mathrm{CH_3COO^-}$, calculate the formal charges on the oxygen atoms and explain why the two $\mathrm{C{-}O}$ bonds are equally long. For comparison: a single $\mathrm{C{-}O}$ bond is approximately $143\,\mathrm{pm}$ long, a double $\mathrm{C{=}O}$ bond approximately $123\,\mathrm{pm}$, while in the ion both are approximately $126\,\mathrm{pm}$.

**Podatki:** the ion $\mathrm{CH_3COO^-}$ (charge $-1$); valence electrons: O $6$, C $4$; lengths $\mathrm{C{-}O}$ $143\,\mathrm{pm}$, $\mathrm{C{=}O}$ $123\,\mathrm{pm}$, in the ion $126\,\mathrm{pm}$
**Iščemo:** the two resonance structures, the formal charges on the oxygens and an explanation of the bond lengths

:::formula
$\mathrm{FN} = V - N - \tfrac{1}{2}B$. Resonance structures differ only in the positions of the $\pi$ electrons and lone pairs.
:::

**Rešitev:**

1. Structure I: $\mathrm{CH_3{-}C({=}O){-}O^-}$. The doubly bonded oxygen has two lone pairs: $\mathrm{FN} = 6 - 4 - \frac{1}{2} \cdot 4 = 0$. The singly bonded oxygen has three lone pairs: $\mathrm{FN} = 6 - 6 - \frac{1}{2} \cdot 2 = -1$.
2. The carboxyl carbon has four bonds and no lone pairs: $\mathrm{FN} = 4 - 0 - 4 = 0$. The sum of the charges is $-1$, which matches the charge of the ion.
3. Structure II is obtained when a lone pair of the negative oxygen forms a $\pi$ bond with C, and the $\pi$ bond of the original $\mathrm{C{=}O}$ group moves to the other oxygen as a lone pair. The two oxygens exchange roles: $\mathrm{CH_3{-}C(O^-){=}O}$.
4. The two structures are **equivalent** (the same number of bonds, full octets, one negative charge on oxygen), so they contribute equally.
5. The hybrid: each $\mathrm{C{-}O}$ bond is a “bond and a half” (bond order $1.5$), and each oxygen has a charge of $-\frac{1}{2}$. The carboxyl carbon is $sp^2$, and the $\mathrm{COO^-}$ group is planar.
6. The length of a bond of order $1.5$ must lie between the lengths of a single and a double bond; $126\,\mathrm{pm}$ is indeed between $123\,\mathrm{pm}$ and $143\,\mathrm{pm}$.
7. Answer: the ethanoate ion has two equivalent resonance structures with the $-1$ charge on one or the other oxygen; in reality both $\mathrm{C{-}O}$ bonds are the same (order $1.5$, approximately $126\,\mathrm{pm}$), and each oxygen carries a charge of $-\frac{1}{2}$.

### Example 3 (harder)

Paracetamol has the structure $\mathrm{HO{-}C_6H_4{-}NH{-}CO{-}CH_3}$ (the $\mathrm{OH}$ and $\mathrm{NH}$ groups are on the benzene ring in the *para* position). Name the functional groups, determine the hybridisation of all the carbon atoms and of nitrogen, check the number of $\pi$ bonds with the degree of unsaturation and count the $\sigma$ bonds. The ring is then catalytically hydrogenated to 4-acetamidocyclohexanol (the amide group is not reduced). How many litres of $\mathrm{H_2}$ at $0\,°\mathrm{C}$ and $101.3\,\mathrm{kPa}$ ($V_m = 22.4\,\mathrm{L/mol}$) does $1.512\,\mathrm{g}$ of paracetamol ($M = 151.2\,\mathrm{g/mol}$) consume, and what is the degree of unsaturation of the product?

**Podatki:** structure $\mathrm{HO{-}C_6H_4{-}NH{-}CO{-}CH_3}$, *para*-disubstituted benzene ring, molecular formula $\mathrm{C_8H_9NO_2}$; $m = 1.512\,\mathrm{g}$, $M = 151.2\,\mathrm{g/mol}$, $V_m = 22.4\,\mathrm{L/mol}$
**Iščemo:** the functional groups, the hybridisation of the C and N atoms, the number of $\pi$ and $\sigma$ bonds, a check with the degree of unsaturation; the volume $V(\mathrm{H_2})$ and SN of the product

:::formula
$\mathrm{SN} = \frac{2c + 2 + n - h - x}{2}$ (number of rings + $\pi$ bonds). The steric number determines the hybridisation; resonance can change the hybridisation of an atom with a lone pair.
:::

**Rešitev:**

1. Functional groups: a **phenolic** $\mathrm{OH}$ group on the ring, an **aromatic** benzene ring and an **amide** group $\mathrm{{-}NH{-}CO{-}}$ (a secondary amide).
2. The six ring carbons are $sp^2$ (each has three neighbours), the carbonyl carbon is $sp^2$, the methyl carbon is $sp^3$. In total $7$ $sp^2$ carbons and $1$ $sp^3$ carbon.
3. Nitrogen has three neighbours and one lone pair, so from the steric number we would expect $sp^3$. But because the lone pair is in resonance with the carbonyl group ($\mathrm{{-}NH{-}C({=}O){-}} \leftrightarrow \mathrm{{-}NH^+{=}C({-}O^-){-}}$), nitrogen is planar and we describe it as $sp^2$; its lone pair is in a $p$ orbital.
4. $\pi$ bonds: three in the ring (one Kekulé structure) and one in $\mathrm{C{=}O}$, in total $4$. There is $1$ ring.
5. Degree of unsaturation: $\mathrm{SN} = \frac{2 \cdot 8 + 2 + 1 - 9}{2} = \frac{10}{2} = 5 = 4 + 1$. It matches.
6. $\sigma$ bonds: in the ring $6$ $\mathrm{C{-}C}$ and $4$ $\mathrm{C{-}H}$, then $\mathrm{C{-}O}$, $\mathrm{O{-}H}$, $\mathrm{C{-}N}$ (ring–nitrogen), $\mathrm{N{-}H}$, $\mathrm{N{-}C}$ (nitrogen–carbonyl carbon), the $\sigma$ bond in $\mathrm{C{=}O}$, $\mathrm{C{-}CH_3}$ and $3$ $\mathrm{C{-}H}$: $6 + 4 + 7 + 3 = 20$. Check: in a connected molecule the number of $\sigma$ bonds is (number of atoms $- 1$) + (number of rings) $= 20 - 1 + 1 = 20$.
7. Amount of substance: $n = 1.512/151.2 = 0.0100\,\mathrm{mol}$. The three $\pi$ bonds of the ring are hydrogenated, so $n(\mathrm{H_2}) = 3 \cdot 0.0100 = 0.0300\,\mathrm{mol}$ and $V = 0.0300 \cdot 22.4 = 0.672\,\mathrm{L}$.
8. Product $\mathrm{C_8H_{15}NO_2}$: $\mathrm{SN} = \frac{2 \cdot 8 + 2 + 1 - 15}{2} = 2$, which is the ring and the $\mathrm{C{=}O}$ bond.
9. Answer: paracetamol has a phenolic group, an aromatic ring and an amide group; $7$ carbons are $sp^2$, the methyl carbon is $sp^3$, and the amide nitrogen is $sp^2$ because of resonance; the molecule has $4$ $\pi$ bonds, $20$ $\sigma$ bonds and one ring ($\mathrm{SN} = 5$). The hydrogenation consumes $0.672\,\mathrm{L}$ of $\mathrm{H_2}$, and the product has $\mathrm{SN} = 2$.

## Pogoste napake

- **Hybridisation from the number of bonds instead of the number of neighbours.** The carbon in $\mathrm{C{=}O}$ has four bonds but only three neighbours, so it is $sp^2$, not $sp^3$.
- **Forgotten lone pairs.** Oxygen in ethanol has only two neighbours, but also two lone pairs, so it is $sp^3$ and not $sp$.
- **A double bond as two equal bonds.** A double bond is one $\sigma$ and one $\pi$ bond, not two $\sigma$ bonds. The $\pi$ bond is weaker and more reactive.
- **Resonance as an equilibrium.** Resonance structures are not molecules that rapidly convert into one another. The arrow $\leftrightarrow$ does not mean an equilibrium (that is $\rightleftharpoons$). There is only one structure, the hybrid.
- **Moving atoms in resonance.** If we move a hydrogen or change the connectivity, we get a different isomer (a tautomer), not a resonance structure.
- **Mixing up functional groups.** $\mathrm{R{-}CO{-}R'}$ is a ketone, $\mathrm{R{-}CHO}$ an aldehyde, $\mathrm{R{-}COO{-}R'}$ an ester, $\mathrm{R{-}O{-}R'}$ an ether. A phenol is not an alcohol, because its $\mathrm{OH}$ group is bonded to an aromatic carbon and is considerably more acidic.
- **Degree of unsaturation with oxygen.** Oxygen in the formula does not change $\mathrm{SN}$; nitrogen increases it by $\frac{1}{2}$, while a halogen decreases it just as hydrogen does.

## Povzetek

- Carbon forms four bonds; formal charge $\mathrm{FN} = V - N - \frac{1}{2}B$.
- Steric numbers $4, 3, 2$ correspond to the hybridisations $sp^3, sp^2, sp$ with angles $109.5^\circ, 120^\circ, 180^\circ$.
- A single bond is $\sigma$, a double bond $\sigma + \pi$, a triple bond $\sigma + 2\pi$; multiple bonds are shorter and stronger, and there is no free rotation about a double bond.
- Resonance structures differ only in the positions of the $\pi$ electrons and lone pairs; the real molecule is a hybrid with delocalised electrons and lower energy (benzene, carboxylate, amide).
- Functional groups determine the class and the reactivity; we tell carbonyl compounds apart by the groups on the carbonyl carbon.
- Degree of unsaturation $\mathrm{SN} = \frac{2c + 2 + n - h - x}{2}$ = rings + $\pi$ bonds.

## Za izpit

You must be able to state:

- the exact definitions: hybrid orbital, steric number, $\sigma$ bond and $\pi$ bond, resonance structures and resonance hybrid, functional group;
- the derivation of the formal charge $\mathrm{FN} = V - N - \tfrac{1}{2}B$;
- the derivation of $\cos\theta = -1/\lambda$ from the orthogonality of the hybrids, and the $s$ fraction in $sp^3$, $sp^2$, $sp$;
- the derivation of the formula for the degree of unsaturation and why oxygen does not affect it;
- Hückel's rule with all its conditions, and the resonance energy of benzene from enthalpies of hydrogenation.

### Exercise 1

The enthalpies of hydrogenation to cyclohexane are: cyclohexene $-120\,\mathrm{kJ/mol}$, cyclohexa-1,3-diene $-232\,\mathrm{kJ/mol}$, benzene $-208\,\mathrm{kJ/mol}$. Calculate (a) the resonance energy of benzene relative to a “cyclohexatriene” with three independent double bonds, (b) the conjugation energy of cyclohexa-1,3-diene, (c) $\Delta H$ of the reaction benzene $+ \mathrm{H_2} \to$ cyclohexa-1,3-diene, and explain it, (d) the heat released in the complete hydrogenation of $3.91\,\mathrm{g}$ of benzene ($M = 78.11\,\mathrm{g/mol}$).

**Rešitev:**

1. (a) Three independent double bonds: $3 \cdot (-120) = -360\,\mathrm{kJ/mol}$. Benzene releases only $208\,\mathrm{kJ/mol}$, so it is more stable by $360 - 208 = 152\,\mathrm{kJ/mol}$.
2. (b) Two independent double bonds: $2 \cdot (-120) = -240\,\mathrm{kJ/mol}$; the diene releases $232\,\mathrm{kJ/mol}$, so conjugation stabilises it by $240 - 232 = 8\,\mathrm{kJ/mol}$. The stabilisation of benzene is therefore much greater than that of ordinary conjugation: this is aromaticity.
3. (c) By Hess's law: benzene $\to$ cyclohexane ($-208$) is the sum of benzene $\to$ diene ($\Delta H$) and diene $\to$ cyclohexane ($-232$). So $\Delta H = -208 - (-232) = +24\,\mathrm{kJ/mol}$.
4. The first addition is endothermic because it destroys the aromatic system; that is why benzene does not undergo addition as easily as alkenes and prefers to react by substitution, which preserves aromaticity.
5. (d) $n = 3.91/78.11 = 0.0501\,\mathrm{mol}$, $Q = 0.0501 \cdot 208 = 10.4\,\mathrm{kJ}$.
6. Answer: the resonance energy of benzene is $152\,\mathrm{kJ/mol}$, the conjugation energy of the diene is $8\,\mathrm{kJ/mol}$, the first step of the hydrogenation of benzene has $\Delta H = +24\,\mathrm{kJ/mol}$, and the hydrogenation of $3.91\,\mathrm{g}$ of benzene releases $10.4\,\mathrm{kJ}$.

### Exercise 2

State Hückel's rule exactly and give reasons whether each species is aromatic, antiaromatic or non-aromatic: the cyclopentadienide anion $\mathrm{C_5H_5^-}$, cyclobutadiene $\mathrm{C_4H_4}$, pyridine $\mathrm{C_5H_5N}$, cycloocta-1,3,5,7-tetraene $\mathrm{C_8H_8}$ (the molecule is tub-shaped).

**Rešitev:**

1. The rule: a cyclic, planar, fully conjugated system with $4k + 2$ $\pi$ electrons is aromatic, with $4k$ electrons antiaromatic; if any of the first three conditions is not met, it is non-aromatic.
2. $\mathrm{C_5H_5^-}$: all five carbons are $sp^2$, and the lone pair of the anion is in a $p$ orbital. The number of $\pi$ electrons is $4 + 2 = 6$ ($k = 1$): aromatic. That is why cyclopentadiene is unusually acidic for a hydrocarbon.
3. $\mathrm{C_4H_4}$: cyclic, planar, conjugated, $4$ $\pi$ electrons ($k = 1$ in $4k$): antiaromatic, and therefore very unstable.
4. Pyridine: six $sp^2$ atoms, each contributing one $\pi$ electron, in total $6$: aromatic. The lone pair of nitrogen is in an $sp^2$ hybrid in the plane of the ring and does not count towards the $\pi$ system; that is why pyridine is a base.
5. $\mathrm{C_8H_8}$: $8$ $\pi$ electrons would give an antiaromatic system, but the molecule is not planar (it is tub-shaped), and the $p$ orbitals of neighbouring double bonds do not overlap well. It is non-aromatic and reacts like an ordinary polyene.
6. Answer: $\mathrm{C_5H_5^-}$ and pyridine are aromatic, cyclobutadiene is antiaromatic, cyclooctatetraene is non-aromatic.

## Drugače: Na sliki

**Ethene** is flat, with angles of $120^\circ$. Above and below the plane there are two “sausages” of $\pi$ bond density; twisting one end by $90^\circ$ would break the overlap of the $p$ orbitals. **Ethyne** is as straight as a rod, and its two perpendicular $\pi$ bonds form a cylinder of density around the axis. **Benzene** drawn with a circle in the hexagon shows the ring of six $\pi$ electrons above and below the plane. **Diamond** is a rigid network of $sp^3$ carbons, **graphite** consists of layers of $sp^2$ carbons with delocalised $\pi$ electrons; the layers slide and conduct electricity.

## Drugače: Uporaba v stroki

- **IR spectroscopy.** A stronger and shorter bond vibrates at a higher frequency: $\mathrm{C{-}H}$ on an $sp$ carbon at around $3300\,\mathrm{cm^{-1}}$, $sp^2$ above $3000\,\mathrm{cm^{-1}}$, $sp^3$ below $3000\,\mathrm{cm^{-1}}$; a carbonyl gives a strong band at around $1700\,\mathrm{cm^{-1}}$. This is a quick way to check the functional groups.
- **Structure determination.** High-resolution mass spectrometry gives the molecular formula; from it, the degree of unsaturation tells us how many rings and $\pi$ bonds the structure must have, and we then confirm the structure by NMR.
- **Biochemistry and dyes.** The planar amide bond limits the flexibility of a protein chain to rotation about two bonds per residue; conjugation (e.g. $11$ double bonds in $\beta$-carotene) shifts the absorption into the visible region.

## Drugače: Korak za korakom s številkami

Acrylonitrile $\mathrm{CH_2{=}CH{-}C{\equiv}N}$, $\mathrm{C_3H_3N}$:

1. $\mathrm{SN} = \frac{2 \cdot 3 + 2 + 1 - 3}{2} = 3$; there is no ring, so there are $3$ $\pi$ bonds.
2. $\sigma$ bonds: $1 + 1 + 1 + 3 = 6$; $\pi$: $1 + 2 = 3$.
3. C1 and C2 are $sp^2$, C3 and N are $sp$; the $\mathrm{C2{-}C3{\equiv}N}$ part is linear, and all the atoms lie in one plane.

## Drugače: Bolj natančno

**Molecular orbital theory.** The Hückel method for benzene gives six $\pi$ MOs with energies $\alpha + 2\beta$, $\alpha + \beta$ (twice), $\alpha - \beta$ (twice) and $\alpha - 2\beta$; six electrons fill the three bonding orbitals. The lowest orbital is single and the higher ones come in pairs, so a closed shell requires $4k + 2$ electrons.

## Preveri se

? What is the hybridisation of the carbon atoms in ethyne $\mathrm{HC{\equiv}CH}$?
- $sp^3$
~ A carbon with four neighbours would be $sp^3$; here each carbon has only two.
- $sp^2$
~ $sp^2$ corresponds to three neighbours, as in ethene; in ethyne a carbon has two.
+ $sp$
- $sp^3d$
~ Carbon has no valence $d$ orbitals and does not exceed the octet.
> Each carbon has two neighbours (H and C) and no lone pair, so its steric number is $2$ and its hybridisation is $sp$; the molecule is linear.

? How many $\sigma$ bonds and how many $\pi$ bonds does ethyne $\mathrm{HC{\equiv}CH}$ have?
- $2\sigma$ and $3\pi$
~ A triple bond, too, contains one $\sigma$ bond; it has only two $\pi$ bonds.
+ $3\sigma$ and $2\pi$
- $5\sigma$ and $0\pi$
~ There can be only one $\sigma$ bond between two atoms; the other two bonds of a triple bond are $\pi$.
- $4\sigma$ and $1\pi$
~ One $\pi$ bond would mean a double bond; a triple bond has two $\pi$ bonds and only one $\sigma$ bond.
> The two $\mathrm{C{-}H}$ bonds are $\sigma$, and the triple bond is $1\sigma + 2\pi$. In total $3\sigma$ and $2\pi$.

? Which compound is an aldehyde?
+ $\mathrm{CH_3CHO}$
- $\mathrm{CH_3COCH_3}$
~ The carbonyl carbon carries two $\mathrm{CH_3}$ groups and no hydrogen: this is a ketone.
- $\mathrm{CH_3COOH}$
~ The carbonyl carbon carries an $\mathrm{OH}$ group: this is a carboxylic acid.
- $\mathrm{CH_3OCH_3}$
~ This compound has no carbonyl group; oxygen connects two carbons: this is an ether.
> An aldehyde has at least one hydrogen on the carbonyl carbon ($\mathrm{{-}CHO}$). $\mathrm{CH_3COCH_3}$ is a ketone, $\mathrm{CH_3COOH}$ a carboxylic acid, $\mathrm{CH_3OCH_3}$ an ether.

? Which statement about benzene is correct?
- The molecule rapidly jumps between the two Kekulé structures.
~ Resonance is not an equilibrium; there is only one molecule, the resonance hybrid.
- Benzene has three shorter and three longer $\mathrm{C{-}C}$ bonds.
~ That would be so if one Kekulé structure were the real one; the measured bonds are all equally long.
+ All the $\mathrm{C{-}C}$ bonds are equally long, and the $\pi$ electrons are delocalised around the ring.
- The carbon atoms in benzene are $sp^3$ hybridised.
~ Each carbon has three neighbours (two C and an H), so it is $sp^2$ and has a $p$ orbital for the $\pi$ system.
> Benzene is a resonance hybrid; all the bonds are $139\,\mathrm{pm}$ long, the carbons are $sp^2$, and the molecule is planar. The Kekulé structures are not actual molecules.

:::simboli
\mathrm{FN} | formal charge | \mathrm{FN} = V - N - \tfrac{1}{2}B | – |
V | number of valence electrons of the free atom | | – | in Example 3, $V$ is the volume of the gas (L)
N | number of non-bonding electrons of the atom | | – |
B | number of electrons in the bonds of the atom | | – |
\mathrm{SN} | degree of unsaturation | \mathrm{SN} = \frac{2c + 2 + n - h - x}{2} | – | number of rings + π bonds
c | number of carbon atoms | | – |
n | number of nitrogen atoms | | – | in calculations with mass, $n$ is the amount of substance (mol)
h | number of hydrogen atoms | | – | in the derivation of the angles, $h$ is a hybrid orbital
x | number of halogen atoms | | – |
\lambda | ratio of the p and s fractions in an sp^λ hybrid | | – | λ = 3, 2, 1 for sp³, sp², sp
\theta | angle between two hybrid orbitals | \cos\theta = -\frac{1}{\lambda} | ° | 109{,}5°, 120°, 180°
s, p | s and p atomic orbitals | | |
\sigma | σ bond (overlap along the axis) | | |
:::
