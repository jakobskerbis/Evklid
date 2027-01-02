---
izvirnik: 6a3a9bd6e1b6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nina has an assignment in her pharmaceutical chemistry class: she has to attach bromine to a benzene ring while keeping the ring intact. She knows that cyclohexene decolourises bromine water instantly, because bromine adds to the double bond. On paper benzene has as many as three double bonds, yet it does not decolourise bromine water. It reacts with bromine only with a $\text{FeBr}_3$ catalyst, and even then bromobenzene with an untouched ring forms, not an addition product.

This “resistance” is due to **aromaticity**: the special stability of certain cyclic systems with delocalised $\pi$ electrons. Aromatic rings occur in many medicines (paracetamol, ibuprofen), dyes and biomolecules (phenylalanine, the bases of DNA). Their main reaction is **electrophilic aromatic substitution**.

## Razlaga

### First an example: benzene is more stable than you would expect

The hydrogenation of cyclohexene (one double bond) releases approximately $120\,\text{kJ/mol}$. For “cyclohexatriene” with three separate double bonds we would expect three times as much, $3 \cdot 120 = 360\,\text{kJ/mol}$. But we measure only $208\,\text{kJ/mol}$. The difference, $360 - 208 = 152\,\text{kJ/mol}$, is the **resonance (aromatic) stabilisation**: this is how much lower benzene lies on the energy scale.

### Where this stability comes from: the structure of benzene

All six carbons are $sp^2$ hybridised, the ring is planar and the angles are $120^\circ$. Each carbon has one unhybridised $p$ orbital perpendicular to the plane of the ring. The six $p$ orbitals overlap into a closed circle above and below the plane, which holds six $\pi$ electrons. All the C–C bonds are equally long ($139\,\text{pm}$), between a single bond ($154\,\text{pm}$) and a double bond ($134\,\text{pm}$). The two Kekulé structures (a hexagon with alternating single and double bonds, once one way and once shifted) are only resonance structures; the real molecule is a hybrid, so we often draw benzene as a hexagon with a circle.

### Generalisation: Hückel's rule

Benzene is not the only ring like this. **Hückel's rule:** a compound (molecule or ion) is **aromatic** if all of the following hold:

- it is cyclic and planar,
- every atom in the ring has a $p$ orbital (a closed, unbroken $\pi$ system),
- the $\pi$ system contains $4n + 2$ electrons ($n = 0, 1, 2, \ldots$), that is, $2$, $6$, $10$, $14$ …

If the first two points are satisfied but there are $4n$ $\pi$ electrons ($4$, $8$ …), the compound is **antiaromatic** and particularly unstable. Molecules that do not satisfy the first two points are **non-aromatic**: they behave like ordinary polyenes. The rule holds strictly for monocyclic systems; for fused rings (naphthalene) we count all the $\pi$ electrons and use it as a good estimate.

**Justification (MO theory).** In a planar, cyclic system with $N$ $p$ orbitals, the Hückel method gives the energies $E_k = \alpha + 2\beta\cos\dfrac{2\pi k}{N}$, $k = 0, 1, \ldots, N - 1$, where $\beta < 0$.
1. The lowest orbital ($k = 0$, $E = \alpha + 2\beta$) is a single one; the orbitals $k$ and $N - k$ have the same energy, so the higher orbitals come in degenerate pairs (for even $N$ the highest one, $k = N/2$, is also single; it is antibonding and plays no part in counting the bonding electrons).
2. The lowest one takes $2$ electrons, each following pair $4$. The shell is closed exactly at $2 + 4n$ electrons.
3. With $4n$ electrons, two unpaired electrons remain in the highest occupied pair (by Hund's rule), which is energetically unfavourable: antiaromaticity.

For benzene ($N = 6$) we obtain $\alpha + 2\beta$, twice $\alpha + \beta$, twice $\alpha - \beta$ and $\alpha - 2\beta$. Six electrons give $E_\pi = 2(\alpha + 2\beta) + 4(\alpha + \beta) = 6\alpha + 8\beta$, whereas three isolated C=C bonds give $3 \cdot 2(\alpha + \beta) = 6\alpha + 6\beta$. The difference $2\beta$ is the **delocalisation energy**, the theoretical counterpart of the measured resonance stabilisation.

### The rule for other rings: counting $\pi$ electrons

A double bond in the ring contributes $2$ electrons. A lone pair on an atom in the ring contributes $2$ electrons only if it is in a $p$ orbital that is part of the circle. A positive charge on an $sp^2$ carbon means an empty $p$ orbital ($0$ electrons), a negative charge a pair in a $p$ orbital ($2$ electrons).

| Compound | $\pi$ electrons | Planar, closed $p$? | Type |
|---|---|---|---|
| benzene | $6$ | yes | aromatic |
| cyclooctatetraene | $8$ | no (tub shape) | non-aromatic |
| pyrrole | $4 + 2$ (N pair) | yes | aromatic |
| pyridine | $6$ (N pair does not count) | yes | aromatic |

In pyridine the nitrogen is $sp^2$ and already takes part in a double bond; its lone pair lies in the plane of the ring, perpendicular to the $p$ orbitals, so we do not count it. Because it remains free, pyridine is basic. In pyrrole the nitrogen has no double bond, so its pair fills the $p$ orbital and completes the sextet.

:::premisli
Cyclopentadiene ($\text{C}_5\text{H}_6$) is not aromatic. What happens to the aromaticity when a strong base removes a proton from its $\text{CH}_2$ group? Predict before you look.
---
The cyclopentadienide anion forms, and it is aromatic. The carbon that was $sp^3$ becomes $sp^2$, its lone pair moves into a $p$ orbital, and the circle is closed and has $4 + 2 = 6$ $\pi$ electrons. That is why cyclopentadiene is unusually acidic for a hydrocarbon.
:::

### Back to Nina's assignment: why substitution and not addition

The electrophile $\text{E}^+$ attacks the $\pi$ cloud of benzene much as it does in alkenes. This gives a carbocation called the **arenium ion** ($\sigma$ complex). The positive charge is delocalised over three carbons (ortho and para to the site of attack), but the aromaticity is lost, so this step is slow and determines the rate. The ion then has two options:

- it adds a nucleophile, as with alkenes: the product is no longer aromatic, which would cost about $150\,\text{kJ/mol}$;
- it loses a proton from the carbon to which E has bonded: the aromatic ring is restored.

Nature chooses the second path. Schematically:

$$\text{ArH} + \text{E}^+ \xrightarrow{\text{slow}} [\text{Ar(H)E}]^+ \xrightarrow{-\text{H}^+} \text{ArE}$$

### One mechanism, five reactions

Benzene is a weak nucleophile, so it needs a strong electrophile, which is generated by a catalyst or an acid:

| Reaction | Reagents | Electrophile | Product |
|---|---|---|---|
| halogenation | $\text{Br}_2$, $\text{FeBr}_3$ | $\text{Br}^{\delta+}\cdots\text{FeBr}_4^{\delta-}$ | $\text{ArBr}$ |
| nitration | $\text{HNO}_3$, $\text{H}_2\text{SO}_4$ | $\text{NO}_2^+$ | $\text{ArNO}_2$ |
| sulfonation | $\text{SO}_3$, $\text{H}_2\text{SO}_4$ | $\text{SO}_3$ ($\text{HSO}_3^+$) | $\text{ArSO}_3\text{H}$ |
| F.–C. alkylation | $\text{RCl}$, $\text{AlCl}_3$ | $\text{R}^+$ | $\text{ArR}$ |
| F.–C. acylation | $\text{RCOCl}$, $\text{AlCl}_3$ | $\text{RCO}^+$ | $\text{ArCOR}$ |

In Friedel–Crafts alkylation a carbocation forms, which can rearrange into a more stable one, just as in $\text{S}_\text{N}1$ and E1. The acylium ion is stabilised by resonance and does not rearrange. We therefore introduce a straight alkyl chain by acylation and then reduce the carbonyl group to $\text{CH}_2$, e.g. with $\text{Zn(Hg)}/\text{HCl}$ (Clemmensen reduction).

An alkyl group activates the ring, so alkylation also gives polyalkylated products; an acyl group deactivates it, so acylation stops at one substituent. On strongly deactivated rings (nitrobenzene) the Friedel–Crafts reactions do not take place.

### The second substituent: how fast and where

A group that is already on the ring decides how fast the next substitution proceeds and where the new group goes. A group is **activating** if substitution on the substituted benzene is faster than on benzene, and **deactivating** if it is slower. What decides is the stability of the arenium ion:

- **Activating groups** ($-\text{OH}$, $-\text{OR}$, $-\text{NH}_2$, alkyl) donate electrons to the ring. In an attack at the ortho or para position the positive charge reaches the carbon bearing this group, which stabilises it (in the case of $-\text{OH}$ even with the lone pair of oxygen). They direct **ortho/para**, and the reaction is faster than with benzene.
- **Deactivating groups** ($-\text{NO}_2$, $-\text{CN}$, $-\text{CHO}$, $-\text{COR}$, $-\text{COOH}$, $-\text{SO}_3\text{H}$) withdraw electrons. In an ortho/para attack the positive charge would sit right next to the group, which cannot tolerate it. What remains is **meta**, and the reaction is slower.
- **Halogens** are an exception: they deactivate the ring by the inductive effect, but stabilise the ortho/para ion with their lone pair. They direct **ortho/para**, yet the reaction is slower than with benzene.

**Justification of the directing effects.** Let the group G be on C1. We draw the resonance structures of the arenium ion for attack at C2 (ortho), C3 (meta) and C4 (para).
1. The positive charge is always on the carbons ortho and para to the site of attack.
2. In an attack at C2 or C4, one structure therefore has the charge on C1, which carries G; in an attack at C3, never.
3. A donor (alkyl, lone pair) stabilises this structure, in the case of $-\text{OH}$ even with an additional structure $\text{C{=}O}^+\text{H}$ in which all the atoms have an octet. An acceptor destabilises it.
4. By Hammond's postulate the transition state of the slow step resembles the ion, so the stability of the ion determines the rate and the position.

:::premisli
In nitrobenzene all three positions are slower than in benzene. Predict which one nevertheless predominates in further nitration, and explain why. Hint: what charge does the nitrogen in $-\text{NO}_2$ carry?
---
Because meta attack is the “least bad”. In ortho and para attack one resonance structure of the arenium ion places the positive charge on the carbon bonded to $-\text{NO}_2$, which itself has a positive nitrogen. Meta attack avoids this structure, so the meta ion is the least unstable and forms fastest.
:::

## Rešeni primeri

### Example 1 (easier): is it aromatic?

For three cyclic, planar molecules with a closed system of $p$ orbitals, decide whether they are aromatic or antiaromatic: cyclobutadiene ($2$ double bonds), the tropylium cation $\text{C}_7\text{H}_7^+$ ($3$ double bonds and one carbon with a positive charge) and naphthalene ($5$ double bonds in two fused rings).

**Podatki:** all three molecules are cyclic, planar and have a closed $p$ system; cyclobutadiene: $2$ C=C bonds; tropylium: $3$ C=C bonds and $1$ carbon $\text{C}^+$; naphthalene: $5$ C=C bonds
**Iščemo:** the number of $\pi$ electrons and the type (aromatic, antiaromatic)

:::formula
Hückel's rule: aromatic with $4n + 2$ $\pi$ electrons, antiaromatic with $4n$; double bond $= 2$, $\text{C}^+ = 0$.
:::

**Rešitev:**

1. Cyclobutadiene: $2 \cdot 2 = 4$ electrons. This is $4n$ with $n = 1$, so it is antiaromatic (and exists only at very low temperature).
2. Tropylium cation: $3 \cdot 2 + 0 = 6$ electrons, because the $p$ orbital on $\text{C}^+$ is empty. This is $4 \cdot 1 + 2$, so it is aromatic, which explains why this carbocation is unusually stable.
3. Naphthalene: $5 \cdot 2 = 10$ electrons, which is $4 \cdot 2 + 2$. Aromatic.
4. Answer: cyclobutadiene is antiaromatic, the tropylium cation and naphthalene are aromatic.

### Example 2: the mechanism of bromination

Benzene is heated with bromine in the presence of $\text{FeBr}_3$. Write the steps of the mechanism and the product.

**Podatki:** substrate benzene, reagent $\text{Br}_2$, catalyst $\text{FeBr}_3$ (a Lewis acid)
**Iščemo:** the steps of the mechanism and the product

:::formula
$\text{ArH} + \text{E}^+ \to [\text{Ar(H)E}]^+ \to \text{ArE} + \text{H}^+$
:::

**Rešitev:**

1. Formation of the electrophile: $\text{FeBr}_3$ accepts a pair from one bromine. The Br–Br bond becomes polarised and the outer bromine becomes $\text{Br}^{\delta+}$. This is necessary because bromine alone is too weak an electrophile for benzene.
2. Attack: a $\pi$ pair of benzene attacks $\text{Br}^{\delta+}$, giving the arenium ion and $\text{FeBr}_4^-$. Aromaticity is temporarily lost, so this is the slow step.
3. Deprotonation: $\text{FeBr}_4^-$ removes the proton from the carbon that carries the bromine. The ring is aromatic again, and $\text{HBr}$ and once more $\text{FeBr}_3$ form, so the latter really is a catalyst.
4. Answer: bromobenzene ($\text{C}_6\text{H}_5\text{Br}$) and $\text{HBr}$ form; the ring stays aromatic.

### Example 3 (harder): the order of steps in a synthesis

For the synthesis of a pharmaceutical intermediate Nina needs 1-bromo-3-propylbenzene, starting from benzene. She has available $\text{Br}_2/\text{FeBr}_3$, 1-chloropropane with $\text{AlCl}_3$, propanoyl chloride ($\text{CH}_3\text{CH}_2\text{COCl}$) with $\text{AlCl}_3$, and $\text{Zn(Hg)}/\text{HCl}$. Propose a sequence of reactions and justify why the shorter route does not work.

**Podatki:** starting material benzene; target 1-bromo-3-propylbenzene (substituents meta to each other); reagents $\text{Br}_2/\text{FeBr}_3$, $\text{CH}_3\text{CH}_2\text{CH}_2\text{Cl}/\text{AlCl}_3$, $\text{CH}_3\text{CH}_2\text{COCl}/\text{AlCl}_3$, $\text{Zn(Hg)}/\text{HCl}$
**Iščemo:** the sequence of reactions with the intermediate products and a justification

:::formula
Directing effects: $-\text{Br}$ and alkyl ortho/para, $-\text{COR}$ meta. Alkylation with a primary halide: rearrangement of the cation. $\text{Zn(Hg)}/\text{HCl}$: $\text{C{=}O} \to \text{CH}_2$.
:::

**Rešitev:**

1. The substituents are meta to each other, but both ($-\text{Br}$ and propyl) direct ortho/para. No order of direct substitutions gives the meta product, so we need a temporary meta-directing group.
2. We cannot introduce the propyl group with 1-chloropropane: the primary cation rearranges into a secondary one and isopropylbenzene forms.
3. Step 1: acylation with propanoyl chloride gives 1-phenylpropan-1-one ($\text{C}_6\text{H}_5\text{COCH}_2\text{CH}_3$), because the acylium ion does not rearrange.
4. Step 2: bromination. The acyl group deactivates the ring and directs meta, so 1-(3-bromophenyl)propan-1-one forms; somewhat harsher conditions are needed than with benzene.
5. Step 3: Clemmensen reduction converts $\text{C{=}O}$ into $\text{CH}_2$; the C–Br bond on the ring remains, and 1-bromo-3-propylbenzene forms.
6. Check: the reverse order would give bromobenzene, which would direct the acyl group to the ortho and para positions (mainly para), not meta. The same applies to 1-bromo-3-nitrobenzene: the meta director $-\text{NO}_2$ must go onto the ring first, so we nitrate first and then brominate.
7. Answer: acylation, bromination, reduction. We use the meta-directing effect of the acyl group before we convert it into the ortho/para-directing propyl group.

### Example 4: your turn

Anisole (methoxybenzene, $\text{C}_6\text{H}_5\text{OCH}_3$) is nitrated with $\text{HNO}_3/\text{H}_2\text{SO}_4$. Which two products form, and is the reaction faster or slower than with benzene?

**Podatki:** substrate anisole (group $-\text{OCH}_3$), reagents $\text{HNO}_3$, $\text{H}_2\text{SO}_4$
**Iščemo:** the two major products and the rate relative to benzene

:::formula
$-\text{OR}$: activating group, directs ortho/para.
:::

**Rešitev:**

1. The electrophile is the nitronium ion $\text{NO}_2^+$, which forms from $\text{HNO}_3$ in a strong acid.
2. The oxygen of the $-\text{OCH}_3$ group has a lone pair that stabilises the arenium ion in ortho and para attack.
3. Write the products and the rate yourself, then check:

:::premisli
Which two products form, and how fast is the reaction?
---
2-nitroanisole (ortho) and 4-nitroanisole (para) form; para often predominates, because the ortho position is more sterically hindered. The reaction is faster than with benzene, because $-\text{OCH}_3$ is an activating group.
:::

## Pogoste napake

- **“Three double bonds in a ring mean aromaticity.”** What counts is the number of $\pi$ electrons in a closed, planar system, not the number of bonds. Cyclooctatetraene has four double bonds and $8$ electrons, is bent and is non-aromatic.
- **“Benzene reacts like an alkene.”** Without a catalyst benzene does not add bromine, and with a catalyst it gives a substitution product, because this restores the aromaticity. Addition would cost about $150\,\text{kJ/mol}$ of stabilisation.
- **“Halogens deactivate, so they direct meta.”** Rate and directing effect are two different questions. Halogens reduce the rate (inductively), but stabilise the ortho/para ion with their lone pair. The result: slower, yet ortho/para.
- **“Alkylation with 1-chloropropane gives propylbenzene.”** The primary carbocation rearranges into a secondary one, so mainly isopropylbenzene (cumene) forms. You obtain a straight chain by acylation and reduction.

## Povzetek

- An aromatic compound is cyclic, planar, with a closed system of $p$ orbitals and $4n + 2$ $\pi$ electrons ($2, 6, 10$ …); with $4n$ electrons it is antiaromatic.
- Benzene is about $150\,\text{kJ/mol}$ more stable than “cyclohexatriene”; all the C–C bonds are equal ($139\,\text{pm}$).
- A lone pair counts only if it is in a $p$ orbital of the circle (pyrrole yes, pyridine no); $\text{C}^+$ contributes $0$ electrons, $\text{C}^-$ $2$.
- Electrophilic aromatic substitution: formation of $\text{E}^+$, slow attack to give the arenium ion, fast deprotonation that restores aromaticity.
- Reactions: halogenation ($\text{FeX}_3$), nitration ($\text{NO}_2^+$), sulfonation, Friedel–Crafts alkylation (rearrangements) and acylation.
- Activating groups and halogens direct ortho/para, the other deactivating groups meta; in a synthesis the order of the steps matters.

## Za izpit

You must be able to state:

- the definitions of an aromatic, antiaromatic and non-aromatic compound (Hückel's rule with all its conditions) and the justification of the $4n + 2$ rule by MO theory;
- the derivation of the resonance stabilisation of benzene from hydrogenation enthalpies, and of the delocalisation energy $2\beta$;
- the mechanism of electrophilic aromatic substitution and the formation of the electrophile in the five basic reactions;
- the definition of an activating and a deactivating group, and the justification of the directing effects with the resonance structures of the arenium ion;
- the limitations of Friedel–Crafts alkylation (rearrangements, polyalkylation, deactivated rings).

### Task 1

The enthalpies of hydrogenation to cyclohexane are: cyclohexene $-120\,\text{kJ/mol}$, cyclohexa-1,3-diene $-232\,\text{kJ/mol}$, benzene $-208\,\text{kJ/mol}$. (a) Calculate the resonance stabilisation of benzene and the stabilisation due to conjugation in cyclohexa-1,3-diene. (b) Using Hess's law, calculate $\Delta H$ for $\text{C}_6\text{H}_6 + \text{H}_2 \to$ cyclohexa-1,3-diene and explain what the sign means. (c) Equate the delocalisation energy $2\beta$ to the resonance stabilisation and estimate $\beta$.

**Rešitev:**

1. Three isolated double bonds would give $3 \cdot (-120) = -360$, in $\text{kJ/mol}$.
2. Benzene: $-208 - (-360) = 152$, the resonance stabilisation is $152\,\text{kJ/mol}$.
3. Diene: expected $2 \cdot (-120) = -240$, measured $-232$; stabilisation $-232 - (-240) = 8$, so only $8\,\text{kJ/mol}$, which is $152/8 = 19$ times less than for benzene. Conjugation alone is not enough; a closed aromatic circle is needed.
4. Hess's law: we split the path benzene → cyclohexane ($-208$) into benzene → diene ($\Delta H_x$) and diene → cyclohexane ($-232$), so $\Delta H_x = -208 - (-232) = 24$, that is, $+24\,\text{kJ/mol}$.
5. The first addition of $\text{H}_2$ to benzene is endothermic, whereas addition to an alkene is strongly exothermic ($-120\,\text{kJ/mol}$). The loss of aromaticity costs more than is released in the addition; that is why we hydrogenate benzene only under harsh conditions, while the intermediate diene reacts faster and we do not isolate it.
6. Delocalisation lowers the energy, so $2\beta = -152\,\text{kJ/mol}$ and $\beta = -76\,\text{kJ/mol}$.
7. Answer: the stabilisation of benzene is $152\,\text{kJ/mol}$, of the diene $8\,\text{kJ/mol}$; $\Delta H_x = +24\,\text{kJ/mol}$; $\beta \approx -76\,\text{kJ/mol}$.

### Task 2

State Hückel's rule precisely with all its conditions and justify it with molecular orbital theory. Then justify whether the following are aromatic, antiaromatic or non-aromatic: the cyclopropenyl cation $\text{C}_3\text{H}_3^+$, furan $\text{C}_4\text{H}_4\text{O}$, the planar cyclooctatetraene dianion $\text{C}_8\text{H}_8^{2-}$ and cycloheptatriene $\text{C}_7\text{H}_8$.

**Rešitev:**

1. Rule: a monocyclic compound is aromatic if it is planar, every atom of the ring has a $p$ orbital (a closed $\pi$ system) and this system contains $4n + 2$ electrons ($n = 0, 1, 2, \ldots$); with the same first conditions and $4n$ electrons it is antiaromatic.
2. MO: $E_k = \alpha + 2\beta\cos(2\pi k/N)$; the lowest orbital is a single one, the higher ones come in degenerate pairs, so the shell is closed at $2 + 4n$ electrons, while with $4n$ two unpaired electrons remain.
3. $\text{C}_3\text{H}_3^+$: three $sp^2$ carbons, one C=C bond ($2$) and $\text{C}^+$ ($0$), in total $2 = 4 \cdot 0 + 2$: aromatic.
4. Furan: two C=C bonds ($4$) and one lone pair of oxygen in a $p$ orbital ($2$); the other pair lies in the plane and does not count. In total $6 = 4 \cdot 1 + 2$: aromatic.
5. $\text{C}_8\text{H}_8^{2-}$: four C=C bonds ($8$) and two additional electrons ($2$), in total $10 = 4 \cdot 2 + 2$; the ion is planar and closed: aromatic.
6. Cycloheptatriene: the $\text{CH}_2$ group is $sp^3$ and breaks the circle of $p$ orbitals, so it is non-aromatic even though it has $6$ $\pi$ electrons; only the tropylium cation is aromatic (Example 1).
7. Answer: $\text{C}_3\text{H}_3^+$, furan and $\text{C}_8\text{H}_8^{2-}$ are aromatic, cycloheptatriene is non-aromatic.

## Drugače: Na sliki

Seen from the side, benzene is like a table with six carbons; the $p$ orbitals stick out like handles above and below the table and form a “doughnut” of electrons above and below. The electrophile grabs a pair from the upper doughnut, one carbon becomes $sp^3$ and the doughnut is broken: five carbons share four electrons, and three of them share the charge. When the proton leaves, the doughnut is whole again.

## Drugače: Uporaba v stroki

- **Cumene process:** benzene and propene on a zeolite give cumene, and from it oxidation and cleavage give phenol and acetone; this is how most of the world's phenol is made.
- **Pharmacy:** the synthesis of ibuprofen begins with the Friedel–Crafts acylation of isobutylbenzene at the para position.
- **Explosives:** TNT is made by successive nitration of toluene; the methyl group directs to 2, 4 and 6, but each nitro group deactivates, so the conditions are harsher each time.

## Drugače: Bolj natančno

**Frost circle.** You can obtain the energies $E_k$ graphically: in a circle of radius $2|\beta|$ around $\alpha$ you inscribe a regular $N$-gon with a vertex at the bottom; the heights of the vertices are the MO levels. Cyclobutadiene thus has two non-bonding orbitals with one electron each, so it stretches into a rectangle with alternating bonds.

## Preveri se

? How many $\pi$ electrons must a planar, cyclic system with a closed circle of $p$ orbitals have to be aromatic?
- $4n$, for example $4$ or $8$
~ That is the count for an antiaromatic molecule such as cyclobutadiene; an aromatic one has $4n + 2$.
+ $4n + 2$, for example $2$, $6$ or $10$
- Any even number
~ An even number is not enough: $4$ and $8$ are even, but they give antiaromaticity.
> Hückel's rule: $4n + 2$ $\pi$ electrons ($n = 0, 1, 2 \ldots$) give a closed shell of bonding orbitals.

? Why does benzene with $\text{Br}_2/\text{FeBr}_3$ give bromobenzene and not dibromocyclohexadiene?
- Because benzene has no double bonds.
~ The $\pi$ electrons are present, just delocalised. The attack of the electrophile on the $\pi$ cloud really does take place.
- Because $\text{FeBr}_3$ prevents the formation of a carbocation.
~ $\text{FeBr}_3$ generates the electrophile; a carbocation (the arenium ion) still forms as an intermediate.
+ Because the loss of a proton from the arenium ion restores aromaticity, whereas addition would destroy it permanently.
> The substitution product keeps about $150\,\text{kJ/mol}$ of aromatic stabilisation, so this path is more favourable.

? Chlorobenzene reacts with a nitrating mixture. Which is true?
- The reaction is faster than with benzene, and the product is meta.
~ Chlorine deactivates the ring (inductively), so the reaction is slower; and it directs ortho/para.
- The reaction is slower than with benzene, and the product is mainly meta.
~ Slower, yes, but the halogen stabilises the ortho/para ion with its lone pair, so it does not direct meta.
+ The reaction is slower than with benzene, and the products are mainly ortho and para.
> Halogens are deactivating ortho/para directors: the inductive effect lowers the rate, and the resonance of the lone pair determines the position.

? Which of these compounds is aromatic?
- cyclooctatetraene
~ It has $8$ $\pi$ electrons ($4n$) and bends into a tub shape, so it is non-aromatic.
- cyclohexa-1,3-diene
~ The $\text{CH}_2$ carbons (C5, C6) are $sp^3$, so the circle of $p$ orbitals is not closed.
+ pyridine
- cyclopentadiene
~ The $\text{CH}_2$ group is $sp^3$ and breaks the circle; only its anion is aromatic.
> Pyridine is planar and has a closed circle of six $p$ orbitals and $6$ $\pi$ electrons; the lone pair of nitrogen lies in the plane and does not count.

? Benzene reacts with 1-chloropropane and $\text{AlCl}_3$. What is the major product?
- propylbenzene
~ The primary carbocation (or its complex with $\text{AlCl}_3$) rearranges into a secondary one, so the straight chain is not the major product.
+ isopropylbenzene (cumene)
- chlorobenzene
~ Chlorine is part of the alkyl halide that provides the electrophile $\text{R}^+$; it is the alkyl group that bonds to the ring, not chlorine.
> Friedel–Crafts alkylation proceeds via a carbocation that rearranges by a hydride shift into the more stable secondary cation, so isopropylbenzene forms.

:::simboli
n | a non-negative integer in Hückel's rule | | – | n = 0, 1, 2, …; 4n + 2 π electrons is aromatic
E_k | the energy of the π molecular orbital with index $k$ | E_k = \alpha + 2\beta\cos\dfrac{2\pi k}{N} | kJ/mol | Hückel method
\alpha | Coulomb integral: the energy of an electron in a carbon $p$ orbital | | kJ/mol |
\beta | resonance integral: the interaction of neighbouring $p$ orbitals | | kJ/mol | negative, $\beta < 0$
N | the number of $p$ orbitals (atoms) in the ring | | – |
k | the index of the molecular orbital | | – | $k = 0, 1, \ldots, N - 1$
:::
