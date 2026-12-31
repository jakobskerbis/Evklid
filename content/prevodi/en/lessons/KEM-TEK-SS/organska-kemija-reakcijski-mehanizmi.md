---
izvirnik: a24624fee942
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the competition club Tilen explains: “The LCD screen in an older phone contains a chiral additive that twists the liquid crystals into a helix. Some of these additives are esters of octan-2-ol. If a chemist makes the alcohol from (R)-2-bromooctane with $\mathrm{NaOH}$, they get (R)-octan-2-ol. The OH group simply sits down where the Br used to be.”

It sounds logical, but it is wrong. Under the right conditions (S)-octan-2-ol forms, under other conditions a mixture of both forms, or even an alkene instead of the alcohol. The wrong form of the additive twists the crystals in the wrong direction and the screen does not work.

To find out what really forms, it is not enough to know *which* reaction takes place. You have to know *how* it takes place: in what order the bonds break and form, and from which side the attacker comes. This is called the **reaction mechanism**.

## Razlaga

**Known: a base takes a proton.** With acids and bases you learned that $\mathrm{OH^-}$ uses its lone electron pair to grab $\mathrm{H^+}$. The same pair can also attack a carbon atom that is partially positive. A particle that attacks carbon with an electron pair is called a **nucleophile** (“nucleus lover”). A particle that accepts an electron pair is an **electrophile**.

**Difference 1: what $\mathrm{OH^-}$ attacks.** In 2-bromobutane the $\mathrm{C–Br}$ bond is polar because bromine is more electronegative. The $\mathrm{OH^-}$ ion has two options:

- it attacks the carbon with the bromine; bromine leaves as $\mathrm{Br^-}$ (the **leaving group**), and OH takes its place. This is **substitution**: one group replaces another.
- it takes a proton from a neighbouring carbon (the $\beta$ carbon); at the same time $\mathrm{Br^-}$ leaves and a double bond forms between the carbons. This is **elimination**: HBr leaves the molecule.

The same reagent is a nucleophile in one case and a base in the other. High temperature, a strong and bulky base and a branched haloalkane favour elimination: a bulky base has difficulty getting through to the carbon, but easily reaches a proton at the edge of the molecule.

**Difference 2: elimination and addition are the reverse of each other.** In **addition** the double bond opens and something attaches to both carbons. With $\mathrm{HBr}$, the electrophile $\mathrm{H^+}$ first grabs the electrons of the double bond. A **carbocation** forms, an ion with a positive carbon that has only three bonds. Then $\mathrm{Br^-}$ attaches to it.

A carbocation is more stable if the positive carbon has more alkyl groups, because they push electrons towards it: tertiary > secondary > primary. The positive charge stays on the carbon of the double bond to which $\mathrm{H^+}$ has *not* attached. So $\mathrm{H^+}$ attaches to the carbon of the double bond that already has more hydrogens (**Markovnikov's rule**). In the simulation below, “Types of organic reactions”, first choose “Elimination of water (dehydration)”, then “Addition of water (hydration)”. Notice that the reactant and the product have swapped roles.

**Difference 3: one step or two.** Substitution and elimination each have two routes. In the table RX is the haloalkane, Nu the nucleophile and B the base; we explain the last row under stereochemistry.

| | $\mathrm{S_N2}$ | $\mathrm{S_N1}$ | E2 |
|---|---|---|---|
| steps | one, concerted | two, via a carbocation | one, concerted |
| rate | $k \cdot [\mathrm{RX}] \cdot [\mathrm{Nu}]$ | $k \cdot [\mathrm{RX}]$ | $k \cdot [\mathrm{RX}] \cdot [\mathrm{B}]$ |
| substrate | methyl > primary > secondary | tertiary > secondary | secondary, tertiary |
| stereochemistry | inversion | racemisation | H and X anti |

The reaction rate is proportional to the concentrations of the particles that take part in the slowest step; the proportionality factor $k$ is the rate constant. In $\mathrm{S_N2}$ the nucleophile attacks the carbon from the side opposite the bromine, because there is nothing in the way there. Both particles therefore take part in the only step:

$$v_2 = k_2 \cdot [\mathrm{RBr}] \cdot [\mathrm{OH^-}]$$

In $\mathrm{S_N1}$, $\mathrm{Br^-}$ first leaves slowly, then the nucleophile quickly fills the empty place. The nucleophile is not in the slow step, so its concentration does not affect the rate:

$$v_1 = k_1 \cdot [\mathrm{RBr}]$$

E1 is the twin of $\mathrm{S_N1}$: $\mathrm{H^+}$ leaves from the same carbocation instead of the nucleophile attaching. Elimination mostly gives the more substituted alkene, that is, the one with more alkyl groups on the carbons of the double bond (**Zaitsev's rule**).

:::premisli
Why does 2-bromo-2-methylpropane hardly react with hydroxide by $\mathrm{S_N2}$, even though its $\mathrm{C–Br}$ bond is just as polar as in bromomethane?
---
In $\mathrm{S_N2}$ the nucleophile has to reach the carbon from the side opposite the bromine. At a tertiary carbon three methyl groups stand there and block its way. A tertiary haloalkane therefore reacts by $\mathrm{S_N1}$ or E.
:::

**Stereochemistry.** A carbon with four different substituents is a **stereocentre**. A molecule with such a centre is **chiral**: it exists as two mirror images that cannot be superimposed (**enantiomers**), like a left and a right hand. You determine the label using the CIP rules: you give the substituents priorities by the atomic number of the attached atom ($\mathrm{Br} > \mathrm{O} > \mathrm{C} > \mathrm{H}$). If the attached atoms are the same, the atoms attached to them decide. Turn the lowest priority away from you; if the other three follow one another clockwise, it is **R**, otherwise **S**.

Enantiomers rotate the plane of polarised light by the same angle in opposite directions. A $1 : 1$ mixture (**racemic mixture**) is optically inactive.

- $\mathrm{S_N2}$: the nucleophile attacks from behind, and the other three groups flip like an umbrella in the wind. This is **inversion**.
- $\mathrm{S_N1}$: the carbocation is planar, and the nucleophile attacks it from either side with equal probability. A racemic mixture forms.
- E2: H and the leaving group must be on opposite sides of the C–C bond (**anti**).
- Addition of $\mathrm{Br_2}$: the bromine atoms attach from opposite sides (anti). Cyclohexene gives *trans*-1,2-dibromocyclohexane.

Groups do not rotate about a double bond. If each carbon of the double bond has two different substituents, there are two isomers, **Z** (the priority groups on the same side) and **E** (on opposite sides).

:::premisli
You leave an optically pure tertiary haloalkane with a stereocentre standing in water until it has reacted. Will the product rotate the plane of polarised light?
---
No (or hardly at all). Both enantiomers form via the planar carbocation in a ratio of approximately $1 : 1$; their rotations cancel.
:::

## Rešeni primeri

### Example 1 (easier): addition and the mass of the product

We pass $\mathrm{HBr}$ in excess into $5.611\,\mathrm{g}$ of 2-methylpropene. Which product mainly forms and what is its mass if the conversion is complete?

**Podatki:** $m(\mathrm{C_4H_8}) = 5.611\,\mathrm{g}$, $M(\mathrm{C_4H_8}) = 56.11\,\mathrm{g/mol}$, $M(\mathrm{C_4H_9Br}) = 137.02\,\mathrm{g/mol}$, $\mathrm{HBr}$ in excess
**Iščemo:** the product and its mass $m$

:::formula
Markovnikov's rule; $n = \dfrac{m}{M}$; ratio $1 : 1$
:::

**Rešitev:**

1. The double bond is between $\mathrm{CH_2}$ and the carbon with two methyl groups. $\mathrm{H^+}$ attaches to $\mathrm{CH_2}$, because this gives the tertiary carbocation $(\mathrm{CH_3})_3\mathrm{C^+}$.
2. $\mathrm{Br^-}$ attaches to it: 2-bromo-2-methylpropane forms.
3. $n = \dfrac{5.611\,\mathrm{g}}{56.11\,\mathrm{g/mol}} = 0.1000\,\mathrm{mol}$; the addition is $1 : 1$, so there is the same amount of product.
4. $m = 0.1000\,\mathrm{mol} \cdot 137.02\,\mathrm{g/mol} \approx 13.70\,\mathrm{g}$.

Answer: $13.70\,\mathrm{g}$ of 2-bromo-2-methylpropane forms.

### Example 2: kinetics reveals the mechanism

At $[\mathrm{RBr}] = 0.10\,\mathrm{mol/L}$ and $[\mathrm{OH^-}] = 0.10\,\mathrm{mol/L}$ the initial rate is $2.0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$. What will it be at $[\mathrm{RBr}] = 0.050\,\mathrm{mol/L}$ and $[\mathrm{OH^-}] = 0.30\,\mathrm{mol/L}$ if the reaction goes by $\mathrm{S_N2}$, and what if it goes by $\mathrm{S_N1}$?

**Podatki:** $v = 2.0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$ at $0.10\,\mathrm{mol/L}$ of each; new concentrations $0.050\,\mathrm{mol/L}$ (RBr) and $0.30\,\mathrm{mol/L}$ ($\mathrm{OH^-}$)
**Iščemo:** the new rate for both mechanisms

:::formula
$v_2 = k_2 \cdot [\mathrm{RBr}] \cdot [\mathrm{OH^-}]$ and $v_1 = k_1 \cdot [\mathrm{RBr}]$
:::

**Rešitev:**

1. $\mathrm{S_N2}$: $k_2 = \dfrac{2.0 \cdot 10^{-5}}{0.10 \cdot 0.10} = 2.0 \cdot 10^{-3}\,\mathrm{L/(mol\,s)}$.
2. $v_2 = 2.0 \cdot 10^{-3} \cdot 0.050 \cdot 0.30 = 3.0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$; the rate increases, because the tripled $\mathrm{OH^-}$ outweighs the halved RBr.
3. $\mathrm{S_N1}$: $k_1 = \dfrac{2.0 \cdot 10^{-5}}{0.10} = 2.0 \cdot 10^{-4}\,\mathrm{s^{-1}}$.
4. $v_1 = 2.0 \cdot 10^{-4} \cdot 0.050 = 1.0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$; $\mathrm{OH^-}$ is not in the slow step.

Answer: by $\mathrm{S_N2}$ $3.0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$, by $\mathrm{S_N1}$ $1.0 \cdot 10^{-5}\,\mathrm{mol/(L\,s)}$. A measurement like this distinguishes the mechanisms.

### Example 3 (harder): a chiral additive for a screen

From optically pure (R)-2-bromooctane and $\mathrm{NaOH}$ in aqueous acetone, octan-2-ol is prepared for the chiral additive of a screen. In a polarimeter, pure (S)-octan-2-ol would rotate the plane by $+9.90°$; the sample of the product rotates it by $+7.92°$. Which form predominates and what are the fractions of the enantiomers in the product?

**Podatki:** starting material (R), $\alpha_0 = +9.90°$ for pure (S), measured $\alpha = +7.92°$
**Iščemo:** the predominant enantiomer, the fractions $x_S$ and $x_R$

:::formula
$p = \dfrac{\alpha}{\alpha_0}$; $x_S = \dfrac{1 + p}{2}$; $x_R = \dfrac{1 - p}{2}$
:::

**Rešitev:**

1. Priorities in the bromide: $\mathrm{Br} > \mathrm{C_6H_{13}} > \mathrm{CH_3} > \mathrm{H}$; in the alcohol $\mathrm{OH} > \mathrm{C_6H_{13}} > \mathrm{CH_3} > \mathrm{H}$. Hexyl comes before methyl because its first carbon has another C attached, while the methyl carbon has only H. OH takes the same place in the order as Br.
2. $\mathrm{S_N2}$ inverts the geometry; because the order is the same, R changes to S. Tilen was wrong.
3. The sample rotates in the (S) direction, but less than the pure form: part of it reacted by $\mathrm{S_N1}$ and racemised. The racemic part does not rotate light, so the rotation is proportional to the excess of (S) over (R): $p = \dfrac{7.92}{9.90} = 0.80$.
4. From $x_S - x_R = p$ and $x_S + x_R = 1$ calculate the fractions yourself, then check.

:::premisli
What are $x_S$ and $x_R$?
---
$x_S = \dfrac{1 + 0.80}{2} = 0.90$ and $x_R = \dfrac{1 - 0.80}{2} = 0.10$: the product contains $90\,\%$ of (S)- and $10\,\%$ of (R)-octan-2-ol.
:::

## Pogoste napake

- **“The new group sits in the place of the old one.”** In $\mathrm{S_N2}$ the nucleophile comes from the opposite side and the geometry is inverted. Draw the attack from behind before you determine the configuration.
- **“Inversion always means R → S.”** The letter depends on the priorities, not on the geometry alone. If the new group does not take the same place in the order as the old one, the letter may stay the same. Always determine the priorities again.
- **Markovnikov's rule the wrong way round.** “Br goes where there are more H” is a mix-up. $\mathrm{H^+}$ goes to the carbon with more H, because this gives the more stable carbocation; Br ends up on the more substituted carbon.
- **More nucleophile speeds up $\mathrm{S_N1}$.** No: the nucleophile is not in the slow step, so $v_1$ does not depend on it.
- **Forgotten or invented stereoisomers.** But-2-ene has the isomers E and Z. 2-bromo-2-methylpropane, however, has no stereocentre (three identical methyl groups), so there are no enantiomers here.

## Povzetek

- A nucleophile attacks carbon, a base takes the $\beta$-H: the same $\mathrm{OH^-}$ gives substitution or elimination. Heat, a strong bulky base and a branched substrate give elimination.
- $\mathrm{S_N2}$: one step, attack from behind, inversion, $v = k[\mathrm{RX}][\mathrm{Nu}]$, easiest for methyl and primary substrates.
- $\mathrm{S_N1}$ and E1: via a carbocation (tertiary > secondary > primary), $v = k[\mathrm{RX}]$, racemisation.
- Addition of HX: Markovnikov's rule. Elimination: Zaitsev's rule; in E2, H and X are anti. Addition of $\mathrm{Br_2}$ is anti.
- A stereocentre has four different substituents; R/S from the CIP priorities; E/Z for a double bond. A racemic mixture does not rotate light.

## Drugače: Na sliki

:::risba skica
opis: Attack in SN2. On the left is the hydroxide ion OH⁻, with an arrow pointing from it towards the carbon C in the middle. On the right is bromine; another arrow shows that bromine leaves as a bromide ion. The attack comes from the side opposite the bromine.
območje: 0; 0 .. 10; 3
enota: 30
napis: 1; 1,5 | OH⁻ | sredina | debelo
puščica: 1,9; 1,5 -> 4,2; 1,5 | attack from behind | nad
napis: 5; 1,5 | C | sredina | debelo
puščica: 5,8; 1,5 -> 8,1; 1,5 | Br⁻ leaves | nad
napis: 9; 1,5 | Br | sredina | debelo
:::

Besides bromine, the carbon carries three more groups. Before the attack they point to the left, like the ribs of an umbrella. In the transition state they lie in a plane through the carbon, and OH and Br are partially bonded on opposite sides. When Br has left, the three groups point to the right. The umbrella has flipped.

In $\mathrm{S_N1}$, instead of the arrow from the left, Br would leave first. A flat carbocation would remain, which OH can approach from the left or from the right.

## Drugače: Iz vsakdanjega življenja

Think of replacing the battery in a phone.

- **$\mathrm{S_N2}$** is a replacement in which you push the new battery into its slot from one side and it forces the old one out on the other. The job goes faster if you have more new batteries at hand and if the slot is not blocked from behind.
- **$\mathrm{S_N1}$** is a repair shop where they first slowly unglue the old battery. Once it is out, they put the new one in within a moment. The pace is set only by the ungluing, so a pile of new batteries does not speed it up.
- **Elimination** is as if the technician, instead of putting in a new battery, also removes a neighbouring screw and presses the case together: nothing new goes in, two parts come out.

The charger cable is connected with this too: vinyl chloride for PVC insulation is obtained by eliminating $\mathrm{HCl}$ from 1,2-dichloroethane.

## Preveri se

? Which statement about the $\mathrm{S_N2}$ reaction is correct?
- The nucleophile attacks the carbon from the same side as the leaving group.
~ There the way is blocked by bromine. The attack comes from behind, so the geometry is inverted.
+ It takes place in one step; the nucleophile attacks from behind and the geometry is inverted.
- The rate depends only on the concentration of the haloalkane.
~ That holds for $\mathrm{S_N1}$. In $\mathrm{S_N2}$ both particles are in the only step, so $v = k[\mathrm{RX}][\mathrm{Nu}]$.
- It is fastest with tertiary haloalkanes.
~ A tertiary carbon is shielded from behind by three alkyl groups; there $\mathrm{S_N1}$ and elimination predominate.
> $\mathrm{S_N2}$ is one concerted step with attack from behind (inversion), easiest for methyl and primary substrates.

? We heat the compound in the picture with $\mathrm{KOH}$ in ethanol. How many different alkenes (count stereoisomers too) can form by elimination of $\mathrm{HBr}$?
:::risba molekula
opis: Structural formula of 2-bromobutane: a chain of four carbon atoms, with bromine attached to the second carbon and hydrogen atoms in all the other free positions.
---
    H   Br  H   H
    |   |   |   |
H – C – C – C – C – H
    |   |   |   |
    H   H   H   H
:::
= 3
~ 2 | You forgot that but-2-ene has the isomers E and Z.
~ 1 | This is only the main product according to Zaitsev's rule; but-1-ene and the other isomer of but-2-ene also form.
> H can leave from carbon 1 (but-1-ene) or from carbon 3 (but-2-ene). But-2-ene has H and $\mathrm{CH_3}$ on each carbon of the double bond, so it exists as E and Z. Altogether $3$ alkenes.

? Nik solved a problem on the addition of $\mathrm{HBr}$ to 2-methylpropene. Which step is wrong?
(1) $\mathrm{H^+}$ attaches to the carbon that has more hydrogens. (2) The tertiary carbocation $(\mathrm{CH_3})_3\mathrm{C^+}$ forms. (3) $\mathrm{Br^-}$ attacks it from both sides of the plane. (4) A racemic mixture of (R)- and (S)-2-bromo-2-methylpropane forms.
- step (1)
~ This step is Markovnikov's rule and it is correct: this gives the more stable carbocation.
- step (2)
~ The positive carbon has three methyl groups, so the carbocation is indeed tertiary.
- step (3)
~ The carbocation is planar, so attack from both sides is possible; the mistake comes only in the conclusion.
+ step (4)
> The carbon with bromine carries three identical methyl groups, so it is not a stereocentre. A single, achiral compound forms.

? Which bromide reacts faster with water by the $\mathrm{S_N1}$ mechanism?
+ 2-bromo-2-methylpropane (tertiary)
- 1-bromobutane (primary)
~ A less shielded carbon helps in $\mathrm{S_N2}$. In $\mathrm{S_N1}$ what counts is the stability of the carbocation, and the primary one is the least stable.
- both equally fast, because they have the same formula $\mathrm{C_4H_9Br}$
~ The same formula does not mean the same structure. The rate is determined by how stable the carbocation that forms is.
> The tertiary carbocation is stabilised by three alkyl groups, so the first step of $\mathrm{S_N1}$ is much faster for the tertiary bromide.

? A manufacturer of an additive for screens needs (R)-octan-2-ol that is as pure as possible. What do they choose?
- (R)-2-bromooctane and $\mathrm{NaOH}$ in aqueous acetone at room temperature
~ $\mathrm{S_N2}$ inverts the geometry; from the (R)-bromide they get the (S)-alcohol, because OH takes the same place in the priorities as Br.
+ (S)-2-bromooctane and $\mathrm{NaOH}$ in aqueous acetone at room temperature
- (S)-2-bromooctane in warm water without $\mathrm{NaOH}$
~ In water with a weak nucleophile, $\mathrm{S_N1}$ takes place via a planar carbocation: an almost racemic mixture forms.
- (R)-2-bromooctane and $\mathrm{KOH}$ in hot ethanol
~ Heat and a strong base favour elimination: octenes form, not the alcohol.
> $\mathrm{S_N2}$ with inversion: the (S)-bromide gives the (R)-alcohol. A low temperature suppresses elimination.

<<RACUN
vrednost: 5.611/56.11 | 0.1000
vrednost: 0.1000*137.02 | 13.70
molska: C4H8 | 56.11
molska: C4H9Br | 137.02
kemija: C4H8 + HBr -> C4H9Br
vrednost: 2.0e-5/(0.10*0.10) | 2.0e-3
vrednost: 2.0e-3*0.050*0.30 | 3.0e-5
vrednost: 2.0e-5/0.10 | 2.0e-4
vrednost: 2.0e-4*0.050 | 1.0e-5
vrednost: 7.92/9.90 | 0.80
vrednost: (1+0.80)/2 | 0.90
vrednost: (1-0.80)/2 | 0.10
kemija: C8H17Br + NaOH -> C8H18O + NaBr
kemija: C4H9Br + KOH -> C4H8 + KBr + H2O
kemija: C2H4Cl2 -> C2H3Cl + HCl
kemija: C6H10 + Br2 -> C6H10Br2
>>

:::simboli
v_2 | rate of the $\mathrm{S_N2}$ reaction | v_2 = k_2 \cdot [\mathrm{RBr}] \cdot [\mathrm{OH^-}] | mol/(L\,s)
v_1 | rate of the $\mathrm{S_N1}$ reaction | v_1 = k_1 \cdot [\mathrm{RBr}] | mol/(L\,s)
k_2 | rate constant of $\mathrm{S_N2}$ | | L/(mol\,s)
k_1 | rate constant of $\mathrm{S_N1}$ | | s^{-1}
\mathrm{RBr} | haloalkane | | – | $[\mathrm{RBr}]$ is its concentration in mol/L
\mathrm{OH^-} | hydroxide ion (nucleophile) | | – | $[\mathrm{OH^-}]$ is its concentration in mol/L
\alpha | measured angle of rotation of the plane | | ° | sample of the product
\alpha_0 | angle of rotation of the pure (S)-enantiomer | | °
p | enantiomeric excess | p = \dfrac{\alpha}{\alpha_0} | – | $p = x_S - x_R$
x_S | fraction of the (S)-enantiomer | x_S = \dfrac{1 + p}{2} | –
x_R | fraction of the (R)-enantiomer | x_R = \dfrac{1 - p}{2} | –
n | amount of substance | n = \dfrac{m}{M} | mol
m | mass | | g
M | molar mass | | g/mol
:::
