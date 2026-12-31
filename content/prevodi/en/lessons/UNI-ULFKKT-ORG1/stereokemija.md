---
izvirnik: 10302ec69f57
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Make a small ball of modelling clay and stick four toothpicks into it, pointing to the corners of a tetrahedron. Put four balls of different colours on the ends, then build another model that is the mirror image of the first. Turn them as much as you like: you will never get all the colours into the same places. Swap two colours on the second model and the two models suddenly superimpose.

Your model is a carbon with four different groups. Many molecules contain such a carbon. Carvone has a single formula $\mathrm{C_{10}H_{14}O}$ and its atoms are connected in the same way, yet one form smells of spearmint and its mirror image of caraway: the receptors in the nose are made of chiral proteins and tell the two apart, just as a glove tells a left hand from a right one. With medicines the difference can be fatal: one form heals, the mirror-image form is ineffective or harmful.

## Razlaga

### Block 1: types of isomers

Isomers have the same molecular formula. **Constitutional isomers** have their atoms connected in a different order (butan-1-ol and butan-2-ol). **Stereoisomers** have the same connectivity but differ in the arrangement of the atoms in space. Every pair of stereoisomers is either a pair of **enantiomers** (mirror images that are not superimposable) or a pair of **diastereomers** (all other pairs).

*Preveri:* are butan-1-ol and butan-2-ol stereoisomers? (No, the $-\mathrm{OH}$ group is bonded to a different carbon, so they are constitutional isomers.)

### Block 2: chirality

An object is **chiral** if it cannot be superimposed on its mirror image (a hand, a screw). An **achiral** object is superimposable on its mirror image (a spoon, a glass). An achiral molecule usually has a **mirror plane** that divides it into two mirror-image halves. The exact criterion: a molecule is chiral if and only if it has no improper rotation axis $S_n$; the most common ones are $S_1$ (a mirror plane) and $S_2$ (a centre of symmetry).

*Preveri:* is a carpenter's hammer chiral? (No, a mirror plane runs through the handle and the head.)

### Block 3: stereocentre

From the previous chapters you know that an $sp^3$ carbon has four bonds arranged in a tetrahedron. If **four different groups** are bonded to such a carbon, the carbon is a **stereocentre** (chiral centre). A molecule with exactly one stereocentre is chiral: a symmetry operation would have to leave the stereocentre and all four different groups in place, which only the identity can do, not $S_n$.

Example: in butan-2-ol $\mathrm{CH_3CH(OH)CH_2CH_3}$, C2 carries the groups $-\mathrm{H}$, $-\mathrm{OH}$, $-\mathrm{CH_3}$ and $-\mathrm{CH_2CH_3}$. All four are different, so C2 is a stereocentre. In propan-2-ol there are two $-\mathrm{CH_3}$ groups on C2, so C2 is not a stereocentre and the molecule is achiral.

*Preveri:* is C2 in butan-1-ol a stereocentre? (No, it carries two hydrogens.)

### Block 4: enantiomers

Two molecules that are mirror images and are not superimposable are **enantiomers**. They have the same melting point, boiling point, solubility and density. They differ in two things:

- they rotate the plane of **linearly polarised light** by the same angle in opposite directions; this is **optical activity**;
- they react differently with other chiral molecules (enzymes, receptors).

**Statement.** In an achiral environment two enantiomers have all scalar physical properties the same. *Justification:* reflection preserves all distances and angles, so enantiomers have the same energy and the same interactions with achiral molecules. With a chiral partner (R'), however, they form the pairs (R)·(R') and (S)·(R'), which are not mirror images (the mirror image of the pair (R)·(R') is (S)·(S')) but diastereomers with different energies.

A mixture of equal amounts of the two enantiomers is a **racemate**. It is optically inactive because the two rotations cancel out.

*Preveri:* do enantiomers differ in boiling point? (No, the boiling point is the same.)

### Block 5: specific rotation

The angle of rotation $\alpha$ is measured with a polarimeter. It depends on the length of the sample cell $l$ (in dm) and the mass concentration $c$ (in g/mL). The property of the substance itself is the **specific rotation**:

$$[\alpha] = \frac{\alpha}{l \cdot c}$$

The value applies at a given wavelength (usually the sodium D line, $589\,\mathrm{nm}$) and temperature, so we write $[\alpha]_\mathrm{D}^{20}$. The sign $(+)$ means rotation to the right, $(-)$ to the left. This sign is measured; it cannot be read from the formula.

The **enantiomeric excess** of a mixture with amounts of substance $n_S \ge n_R$ is $\mathrm{ee} = (n_S - n_R)/(n_S + n_R)$. Assume that the sample contains no other optically active substances and that the rotations of the enantiomers are additive. Since enantiomers have the same molar mass, the mass fractions are equal to the mole fractions, and $[\alpha] = x_S[\alpha]_{\text{pure}} - x_R[\alpha]_{\text{pure}} = \mathrm{ee} \cdot [\alpha]_{\text{pure}}$. From $x_S + x_R = 1$ and $x_S - x_R = \mathrm{ee}$ it follows that $x_S = (1 + \mathrm{ee})/2$.

*Preveri:* what happens to $\alpha$ if you pour the same solution into a cell twice as long? (The angle doubles, $[\alpha]$ stays the same.)

### Block 6: CIP priority rules

To name the configuration, we first assign priorities to the groups on the stereocentre (the Cahn–Ingold–Prelog rules):

1. We compare the atoms bonded **directly** to the stereocentre. A higher atomic number means a higher priority: $\mathrm{Br} > \mathrm{Cl} > \mathrm{O} > \mathrm{N} > \mathrm{C} > \mathrm{H}$.
2. If the atoms are the same, we compare the **sets of three atoms** bonded to them, listed from the highest down. The first difference decides. $-\mathrm{CH_2OH}$ has the set (O, H, H), $-\mathrm{CH(CH_3)_2}$ has (C, C, H). Because O $>$ C, $-\mathrm{CH_2OH}$ wins even though it is the smaller group.
3. A double bond counts as if the atom were duplicated: $-\mathrm{CH{=}O}$ counts as (O, O, H).

*Preveri:* which has the higher priority, $-\mathrm{OH}$ or $-\mathrm{CH_2Br}$? ($-\mathrm{OH}$: the directly bonded atom decides, O $>$ C; the bromine beyond the carbon does not come into play.)

### Block 7: R or S configuration

We turn the molecule so that the group with the lowest priority (4) points **away from us**. Then we follow the groups $1 \to 2 \to 3$:

- clockwise: **R** (Latin *rectus*, right);
- anticlockwise: **S** (Latin *sinister*, left).

In a wedge-and-dash drawing a solid wedge is a bond towards us and a dashed bond is a bond away from us. If group 4 is on the dashed bond, you read the direction straight from the drawing. If it is on the wedge, you read the direction and **reverse** the result.

**Statement.** Swapping any two groups on a stereocentre inverts the configuration. *Proof:* the plane through the stereocentre and the other two groups bisects the angle between the two swapped bonds. Reflection in this plane leaves the other two groups in place and exchanges the positions of the first two. The swap is therefore a reflection and gives the enantiomer.

:::premisli
On a model of an (R)-compound you first swap groups 1 and 2, then groups 3 and 4 as well. What configuration do you have after the first swap and what after the second? What holds for any even number of swaps?
---
One swap gives (S), that is, the enantiomer. The second swap brings back (R). Each swap of two groups reverses the direction $1 \to 2 \to 3$, so an even number of swaps retains the configuration.
:::

### Block 8: diastereomers

If a molecule has several stereocentres, there can be stereoisomers that are **not** mirror images. These are **diastereomers**. They have different physical properties: melting point, solubility, $R_f$ in chromatography.

With $n$ stereocentres there are at most $2^n$ stereoisomers, because each centre independently has two configurations. For two stereocentres (e.g. in 2-bromo-3-chlorobutane) there are four combinations:

| | (2R,3R) | (2S,3S) | (2R,3S) |
|---|---|---|---|
| (2R,3R) | same | enantiomer | diastereomer |
| (2S,3S) | enantiomer | same | diastereomer |
| (2S,3R) | diastereomer | diastereomer | enantiomer |

The rule: if **all** the stereocentres are inverted, you get the enantiomer. If only **some** of them are inverted, you get a diastereomer.

:::premisli
Distillation and crystallisation separate substances by boiling point and solubility. Can you use them to separate a mixture of enantiomers? What about a mixture of diastereomers? How could a pure chiral reagent help you with enantiomers?
---
You cannot separate enantiomers, because they have the same boiling point and solubility. You can separate diastereomers, because they have different physical properties. That is why we use a chiral reagent to convert enantiomers into diastereomers.
:::

### Block 9: meso compounds

When the two ends of a molecule are the same, one of the combinations has an internal mirror plane. Such a **meso compound** is an achiral stereoisomer with at least two stereocentres that has chiral diastereomers; it is optically inactive. There are therefore fewer than $2^n$ stereoisomers: for even $n$ and identical ends there are $2^{n-1} + 2^{n/2-1}$.

*Preveri:* does 2,3-dibromobutane have a meso form? (Yes, the two ends of the molecule are the same.)

### Block 10: cis and trans

There is no free rotation about a double bond (see the chapter on bonds). So *cis*- and *trans*-but-2-ene are two stereoisomers that are not mirror images. They too are diastereomers: they have different boiling points.

## Rešeni primeri

### Example 1 (easier): finding stereocentres

Which of the compounds 2-chlorobutane, propan-2-ol and 3-methylhexane have a stereocentre? How many stereoisomers does each have?

**Podatki:** 2-chlorobutane $\mathrm{CH_3CHClCH_2CH_3}$, propan-2-ol $\mathrm{(CH_3)_2CHOH}$, 3-methylhexane $\mathrm{CH_3CH_2CH(CH_3)CH_2CH_2CH_3}$
**Iščemo:** the stereocentres and the number of stereoisomers

:::formula
Stereocentre: an $sp^3$ carbon with four different groups. Number of stereoisomers $\le 2^n$.
:::

**Rešitev:**

1. 2-chlorobutane, C2: $-\mathrm{H}$, $-\mathrm{Cl}$, $-\mathrm{CH_3}$, $-\mathrm{CH_2CH_3}$. Four different groups, so it is a stereocentre; $n = 1$, there are $2^1 = 2$ stereoisomers.
2. Propan-2-ol, C2: $-\mathrm{H}$, $-\mathrm{OH}$ and two $-\mathrm{CH_3}$. Two groups are the same, so there is no stereocentre and the molecule is achiral.
3. 3-methylhexane, C3: $-\mathrm{H}$, methyl, ethyl, propyl. It is a hydrocarbon, yet all four groups are different, so C3 is a stereocentre; there are $2$ stereoisomers.
4. Answer: 2-chlorobutane and 3-methylhexane have one stereocentre each and exist as two enantiomers; propan-2-ol is achiral.

### Example 2: assigning the configuration

In the drawing of butan-2-ol, C2 is in the middle. The $-\mathrm{OH}$ group is at the top, $-\mathrm{CH_2CH_3}$ at the bottom right, $-\mathrm{CH_3}$ at the bottom left on a solid wedge, and $-\mathrm{H}$ on a dashed bond. Is this (R)- or (S)-butan-2-ol?

**Podatki:** stereocentre C2; $-\mathrm{OH}$ at the top, $-\mathrm{CH_2CH_3}$ at the bottom right, $-\mathrm{CH_3}$ at the bottom left (wedge), $-\mathrm{H}$ dashed (away from us)
**Iščemo:** the configuration, R or S

:::formula
CIP rules for priority; group 4 away from the observer; $1 \to 2 \to 3$ clockwise is R, anticlockwise is S.
:::

**Rešitev:**

1. Directly bonded atoms: O, C, C, H. So $-\mathrm{OH}$ is first and $-\mathrm{H}$ is fourth.
2. Between $-\mathrm{CH_2CH_3}$ (C, H, H) and $-\mathrm{CH_3}$ (H, H, H) the first atom in the set decides: C $>$ H. Ethyl is the second group and methyl the third.
3. $-\mathrm{H}$ is on the dashed bond and points away from us, so we read the direction straight from the drawing.
4. From the top ($-\mathrm{OH}$) to the bottom right (ethyl) to the bottom left (methyl): this is clockwise.
5. Answer: the drawing shows (R)-butan-2-ol.

### Example 3 (harder): tartaric acid and a meso compound

In 1848 Louis Pasteur, using a magnifying glass and tweezers, sorted the crystals of a salt of racemic tartaric acid by hand: some were mirror images of the others. This was the first time anyone had separated enantiomers. Tartaric acid is 2,3-dihydroxybutanedioic acid, $\mathrm{HOOC{-}CH(OH){-}CH(OH){-}COOH}$. How many stereoisomers does it have? Which is the enantiomer and which the diastereomer of (2R,3R)-tartaric acid? A sample of synthetic tartaric acid contains the (2R,3R), (2S,3S) and meso forms; the mass fraction of the meso form is $20\,\%$. We dissolve $1.50\,\mathrm{g}$ of the sample in water to make $10.0\,\mathrm{mL}$ of solution, and in a cell of length $2.00\,\mathrm{dm}$ we measure $\alpha = +2.16^\circ$. Pure (2R,3R)-tartaric acid has $[\alpha] = +12.0^\circ$ under the same conditions. Calculate the mass fractions of all three forms and $\mathrm{ee}$.

**Podatki:** $\mathrm{HOOC{-}CH(OH){-}CH(OH){-}COOH}$; stereocentres C2 and C3; the two ends of the molecule are the same; $w_{\text{meso}} = 20\,\%$, $m = 1.50\,\mathrm{g}$, $V = 10.0\,\mathrm{mL}$, $l = 2.00\,\mathrm{dm}$, $\alpha = +2.16^\circ$, $[\alpha]_{RR} = +12.0^\circ$
**Iščemo:** the number of stereoisomers, the enantiomer and the diastereomer of the (2R,3R) form; $w_{RR}$, $w_{SS}$, $\mathrm{ee}$

:::formula
At most $2^n$ stereoisomers; a meso form (internal mirror plane) reduces the number. Inverting all the centres gives the enantiomer, inverting some of them a diastereomer. $[\alpha] = \dfrac{\alpha}{l \cdot c}$, $\mathrm{ee} = \dfrac{w_{RR} - w_{SS}}{w_{RR} + w_{SS}}$
:::

**Rešitev:**

1. C2 and C3 each have $-\mathrm{H}$, $-\mathrm{OH}$, $-\mathrm{COOH}$ and the rest of the molecule, so $n = 2$.
2. The maximum number of combinations: $2^2 = 4$, namely (R,R), (S,S), (R,S), (S,R).
3. Because the two ends are the same, (2R,3S) has a mirror plane between C2 and C3. Its mirror image (2S,3R) is the same molecule, so this is one single meso form.
4. The number of different stereoisomers: $4 - 1 = 3$.
5. The enantiomer of (2R,3R) is obtained by inverting both centres: (2S,3S). The diastereomer is obtained by inverting one: the meso form.
6. Concentration of the sample: $c = 1.50\,\mathrm{g}/10.0\,\mathrm{mL} = 0.150\,\mathrm{g/mL}$, so $[\alpha] = \dfrac{2.16^\circ}{2.00 \cdot 0.150} = +7.20^\circ$.
7. The meso form does not rotate the plane, and the enantiomers contribute in opposite senses: $[\alpha] = (w_{RR} - w_{SS}) \cdot 12.0^\circ$, so $w_{RR} - w_{SS} = 7.20/12.0 = 0.600$.
8. Both chiral forms together: $w_{RR} + w_{SS} = 1 - 0.20 = 0.80$. We add the two equations and divide by 2: $w_{RR} = (0.80 + 0.600)/2 = 0.70$, $w_{SS} = 0.10$.
9. The enantiomeric excess refers only to the enantiomers: $\mathrm{ee} = 0.600/0.80 = 0.75$, that is $75\,\%$ (not $60\,\%$, because the meso form merely dilutes the sample).
10. Answer: tartaric acid has three stereoisomers. The enantiomer of (2R,3R) is (2S,3S), and the diastereomer is meso-tartaric acid, which is achiral. The sample contains $70\,\%$ (2R,3R), $10\,\%$ (2S,3S) and $20\,\%$ of the meso form; $\mathrm{ee} = 75\,\%$.

### Example 4: your turn

A solution of a sample of a chiral compound with concentration $0.100\,\text{g/mL}$ in a cell of length $1.00\,\text{dm}$ rotates the plane of polarised light by $+2.40^\circ$. The pure (S)-enantiomer has $[\alpha] = +30.0^\circ$. What is the specific rotation of the sample, what is the enantiomeric excess $\mathrm{ee}$ and what is the composition of the mixture?

**Podatki:** $\alpha = +2.40^\circ$, $l = 1.00\,\text{dm}$, $c = 0.100\,\text{g/mL}$, pure (S): $[\alpha]_{\text{pure}} = +30.0^\circ$
**Iščemo:** $[\alpha]$ of the sample, $\mathrm{ee}$ and the fractions of (S) and (R)

:::formula
$[\alpha] = \dfrac{\alpha}{l \cdot c}$, $\quad \mathrm{ee} = \dfrac{[\alpha]}{[\alpha]_{\text{pure}}} \cdot 100\,\%$, $\quad x_S = \dfrac{100\,\% + \mathrm{ee}}{2}$
:::

**Rešitev:**

1. Specific rotation: $[\alpha] = \dfrac{2.40^\circ}{1.00 \cdot 0.100} = +24.0^\circ$.
2. The sample rotates less than pure (S), so it is partly racemised; the (R) present cancels out part of the rotation.
3. Calculate $\mathrm{ee}$ and the composition yourself.

:::premisli
What are $\mathrm{ee}$ and the fractions of (S) and (R)?
---
$\mathrm{ee} = \dfrac{24.0}{30.0} \cdot 100\,\% = 80\,\%$. The fraction of (S) is $\dfrac{100 + 80}{2} = 90\,\%$, the fraction of (R) is $10\,\%$. Check: $90 - 10 = 80$.
:::

## Pogoste napake

- **Sign of rotation = R or S.** “(R) means $(+)$, so to the right.” Wrong: R/S is a naming convention, whereas $(+)/(-)$ is a measurement. (R)-glyceraldehyde is $(+)$, but (R)-lactic acid is $(-)$. The sign always has to be measured.
- **Forgetting to reverse when H is in front.** You read the direction from the drawing even though group 4 is on the wedge. You get exactly the opposite configuration. Check where group 4 points; if it points towards you, reverse the result.
- **Priority by the size of the group.** “Propyl is bigger than $-\mathrm{CH_2OH}$, so it has a higher priority.” The CIP rules do not look at the mass of the whole group but at the first difference, atom by atom: (O, H, H) beats (C, H, H).
- **Every stereocentre means a chiral molecule.** A meso compound has two stereocentres but is achiral because of its internal mirror plane. That is why $2^n$ holds only as an upper limit.
- **Any two stereoisomers are enantiomers.** (2R,3R) and (2R,3S) are not mirror images, since only one centre has been inverted. They are diastereomers and have different physical properties.

## Povzetek

- Stereoisomers: the same connectivity of atoms, a different arrangement in space; they are divided into enantiomers and diastereomers.
- A chiral molecule is not superimposable on its mirror image; a stereocentre is an $sp^3$ carbon with four different groups.
- Enantiomers have the same physical properties but opposite optical rotation; a racemate is a $1 : 1$ mixture and is optically inactive; $[\alpha] = \alpha / (l \cdot c)$.
- CIP rules: the higher atomic number of the directly bonded atom; in a tie, the first difference in the sets of three; a double bond duplicates the atom.
- Group 4 away from the observer, $1 \to 2 \to 3$ clockwise is R, anticlockwise is S; if group 4 is towards us, reverse.
- Inverting all the stereocentres gives the enantiomer, inverting some of them a diastereomer; diastereomers have different physical properties.
- At most $2^n$ stereoisomers; meso compounds are achiral and reduce the number. *Cis/trans* isomers of alkenes are diastereomers.
- The sign $(+)/(-)$ is not related to the R/S label.

## Za izpit

You must be able to state:

- the exact definitions: constitutional isomers, stereoisomers, enantiomers, diastereomers, chirality (with the $S_n$ axis criterion), stereocentre, meso compound, racemate;
- the specific rotation with its conditions (wavelength, temperature, units of $l$ and $c$) and the derivation of $\mathrm{ee} = [\alpha]/[\alpha]_{\text{pure}}$ and $x_S = (1 + \mathrm{ee})/2$ with their assumptions;
- the proof that swapping two groups inverts the configuration, and the reason why enantiomers differ only in a chiral environment;
- the CIP rules and the procedure for R/S, also when group 4 points towards the observer;
- the upper limit $2^n$ and how meso forms reduce the number of stereoisomers.

### Exercise 1

A racemic acid ($10.0\,\mathrm{g}$) is resolved with a pure chiral amine: the diastereomeric salts have different solubilities, the crystals give $3.80\,\mathrm{g}$ of acid after acidification, and the rest remains in the mother liquor. A solution of the acid from the crystals with $c = 0.0500\,\mathrm{g/mL}$ in a $1.00\,\mathrm{dm}$ cell gives a rotation of $\alpha = -1.53^\circ$. The pure (S)-enantiomer has $[\alpha] = -34.0^\circ$. There are no losses. Calculate (a) $\mathrm{ee}$ and the mass of (S) in the acid from the crystals, (b) the yield of (S) relative to the maximum possible, (c) $\mathrm{ee}$ of the acid in the mother liquor and the angle $\alpha$ measured for its solution at the same $c$ and $l$.

**Rešitev:**

1. Specific rotation of the acid from the crystals: $[\alpha] = \dfrac{-1.53^\circ}{1.00 \cdot 0.0500} = -30.6^\circ$.
2. $\mathrm{ee} = 30.6/34.0 = 0.90$, that is $90\,\%$ (S); $x_S = (1 + 0.90)/2 = 0.95$.
3. Mass of (S): $0.95 \cdot 3.80 = 3.61\,\mathrm{g}$, mass of (R): $3.80 - 3.61 = 0.19\,\mathrm{g}$.
4. (b) The racemate contains $5.00\,\mathrm{g}$ of (S), so the yield is $3.61/5.00 = 0.722$, that is $72.2\,\%$.
5. (c) Mass balance for the mother liquor: (S) $5.00 - 3.61 = 1.39\,\mathrm{g}$, (R) $5.00 - 0.19 = 4.81\,\mathrm{g}$, in total $6.20\,\mathrm{g}$.
6. $\mathrm{ee} = (4.81 - 1.39)/6.20 = 0.552$, that is $55.2\,\%$ in favour of (R).
7. (R) has $[\alpha] = +34.0^\circ$ (the enantiomer, opposite sign), so $[\alpha] = 0.552 \cdot 34.0 = +18.8^\circ$ and $\alpha = 18.8 \cdot 1.00 \cdot 0.0500 = +0.94^\circ$.
8. Answer: the acid from the crystals has $\mathrm{ee} = 90\,\%$ and contains $3.61\,\mathrm{g}$ of (S), which is $72.2\,\%$ of the maximum yield; the acid in the mother liquor has $\mathrm{ee} = 55.2\,\%$ (R) and gives a rotation of $+0.94^\circ$.

### Exercise 2

State the exact definition of a chiral molecule and prove that swapping two groups on a stereocentre gives the enantiomer. Then give reasons whether these statements are correct: (i) every molecule with a stereocentre is chiral; (ii) every chiral molecule has a stereocentre.

**Rešitev:**

1. A molecule is chiral if it cannot be superimposed on its mirror image; equivalently, if it has no improper rotation axis $S_n$ (mirror plane, centre of symmetry, …).
2. Let the stereocentre have the groups $a$, $b$, $c$, $d$ at the corners of a tetrahedron. The plane through the carbon, $c$ and $d$ contains the edge $cd$ and bisects the edge $ab$, so it is a symmetry plane of the tetrahedron.
3. Reflection in this plane leaves $c$ and $d$ in place and exchanges the positions of $a$ and $b$. The swap $a \leftrightarrow b$ is therefore a reflection, which gives the mirror image; because the groups are different, this is not superimposable on the original, so it is the enantiomer.
4. (i) False. Meso-tartaric acid has two stereocentres but a mirror plane between C2 and C3, so it is achiral. The statement holds only for molecules with exactly one stereocentre.
5. (ii) False. The allene $\mathrm{CH_3CH{=}C{=}CHCH_3}$ has no stereocentre, but it has no $S_n$ axis either (neither a mirror plane nor a centre of symmetry), because the two pairs of substituents lie in perpendicular planes; it is chiral (axis of chirality). The same is true of atropisomeric biphenyls.
6. Answer: chirality is determined by symmetry, not by a stereocentre; both statements are false.

## Drugače: Na sliki

A stereocentre is a **steering wheel**: the column is the bond to group 4 and points away from you, and groups 1, 2, 3 are on the rim. Turning $1 \to 2 \to 3$ to the right is R, to the left S. If the column points towards you, reverse the result.

## Drugače: Uporaba v stroki

- **Analysis.** On an ordinary HPLC column the enantiomers elute together. A chiral stationary phase forms a diastereomeric complex of different energy with each of them and separates them; this is how the $\mathrm{ee}$ of active ingredients is measured.
- **Pharmacy.** In ibuprofen (S) is the active form, while (R) is partly converted into (S) in the body. Thalidomide racemises in the body, so a pure enantiomer would not have prevented the harm.
- **Synthesis.** Asymmetric catalysis with chiral complexes (Knowles, Noyori, Nobel Prize 2001) gives one enantiomer without a separation; the first industrial application was the synthesis of L-DOPA.

## Drugače: Bolj natančno

**Fischer projection.** Vertical bonds point away from the observer, horizontal ones towards the observer. If H is on a horizontal bond, we reverse the direction $1 \to 2 \to 3$. The D/L label of sugars and amino acids is not the same as R/S.

## Preveri se

? What is a stereocentre?
- A carbon bonded to four identical atoms.
~ Four identical groups give a symmetrical carbon, which is not a stereocentre.
+ An $sp^3$ carbon bonded to four different groups.
- A carbon with a double bond.
~ An $sp^2$ carbon has only three groups, in a plane, and is not a stereocentre; a double bond gives *cis/trans* isomerism, not a stereocentre.
> Four different groups on a tetrahedral carbon give two arrangements that are mirror images and are not superimposable.

? A compound has two stereocentres and yet is optically inactive, even though it is pure. How is this possible?
- Because it is a racemate.
~ A racemate is a mixture of two compounds, whereas here the sample is a pure compound.
+ Because it is a meso compound with an internal mirror plane.
- Because the rotations of two stereocentres in the same molecule always cancel out.
~ This is true only for the meso form. (2R,3R)-tartaric acid has two stereocentres and is optically active.
> A meso compound has stereocentres, but because of its mirror plane it is achiral and identical to its mirror image.

? An (R)-compound rotates the plane of polarised light by $+15^\circ$. What is true of its (S)-enantiomer under the same conditions?
- It rotates it by $+15^\circ$, because it has the same physical properties.
~ Enantiomers do have the same melting and boiling points, but opposite optical rotation.
+ It rotates it by $-15^\circ$.
- We cannot say anything about the sign.
~ For a compound on its own we cannot predict the sign from R/S, but for its enantiomer we know that the angle is equal and opposite.
> Enantiomers rotate by the same angle in opposite directions. From the R/S label alone, however, we cannot predict the sign.

? Which group has the highest priority under the CIP rules?
- $-\mathrm{CH_2CH_2CH_2CH_3}$
~ The longest group does not win automatically: its set is (C, H, H).
- $-\mathrm{CH(CH_3)_2}$
~ The set (C, C, H) beats (C, H, H), but the O in (O, H, H) is higher than C.
+ $-\mathrm{CH_2OH}$
> All three groups have C attached to the stereocentre. The first difference in the sets decides: (O, H, H) $>$ (C, C, H) $>$ (C, H, H), because O $>$ C.

? How many stereoisomers does 2-bromo-3-chlorobutane, $\mathrm{CH_3CHBrCHClCH_3}$, have?
- $2$
~ This would be true for one stereocentre. Here C2 and C3 are both stereocentres.
- $3$
~ A meso form is possible only if the two ends are the same; here Br and Cl are different, so there is none.
+ $4$
> Two stereocentres and no symmetry: $2^2 = 4$, which is two pairs of enantiomers.

:::simboli
\alpha | measured angle of rotation of the plane of polarised light | | ° | + to the right, − to the left; [α] = α/(l c) is the specific rotation
l | length of the sample cell | | dm |
c | mass concentration | | g/mL |
w_{RR}, w_{SS} | mass fractions of the (2R,3R) and (2S,3S) forms | | – | in Example 3
s, p | s and p orbitals (in the hybridisation label sp³) | | |
n | number of stereocentres | | – | there are at most 2ⁿ stereoisomers
\mathrm{ee} | enantiomeric excess | \mathrm{ee} = \dfrac{[\alpha]}{[\alpha]_{\text{pure}}} \cdot 100\,\% | \% |
x_S | fraction of the (S)-enantiomer | x_S = \dfrac{100\,\% + \mathrm{ee}}{2} | \% | if (S) predominates
:::
