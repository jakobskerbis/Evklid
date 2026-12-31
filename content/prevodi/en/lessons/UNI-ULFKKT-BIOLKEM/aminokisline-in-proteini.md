---
izvirnik: 92998e6adf5d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

After training, the rower Maja fries some egg whites. The clear liquid in the pan turns white and firm. The same happens to the egg white in a glass into which her coach has dripped vinegar as a joke. The chemical composition hardly changes: the protein chains merely unfold and stick together. Maja would like to know what kept the chains folded before and why vinegar unfolds them.

The answer is the charges of the amino acids, which depend on pH. If you can predict the charge from the pH, you also understand why an enzyme works only in a narrow pH range, how proteins are separated by electrophoresis and why a single replaced amino acid causes sickle cell anaemia.

## Razlaga

### One amino acid, twenty versions

An **α-amino acid** is a carboxylic acid that has an amino group on the $\alpha$ carbon, i.e. on the carbon adjacent to the carboxyl group. Four parts are therefore bonded to the central carbon $\mathrm{C_\alpha}$: an amino group $-\mathrm{NH_2}$, a carboxyl group $-\mathrm{COOH}$, a hydrogen and a **side chain** $R$. Proteins contain 20 standard amino acids, which differ only in $R$. Except for glycine ($R = \mathrm{H}$) they all have a chiral $\mathrm{C_\alpha}$; in proteins they are all in the L form (in the Fischer projection with the carboxyl group at the top and the side chain at the bottom, the amino group is on the left).

They are classified by side chain into four groups:

| group | amino acids |
|---|---|
| non-polar | Gly, Ala, Val, Leu, Ile, Met, Phe, Trp, Pro |
| polar uncharged | Ser, Thr, Asn, Gln, Cys, Tyr |
| acidic | Asp, Glu |
| basic | Lys, Arg, His |

### Charge on the pH number line

First a picture. Glycine ($\mathrm{p}K_1 = 2.34$, $\mathrm{p}K_2 = 9.60$) on the pH number line:

:::risba premica
opis: A pH number line from 0 to 14 with boundaries at pK₁ = 2.34 and pK₂ = 9.60. To the left of 2.34 is the form H₃N⁺–CH₂–COOH with the charge +1, between 2.34 and 9.60 the zwitterion H₃N⁺–CH₂–COO⁻ with the charge 0, to the right of 9.60 the form H₂N–CH₂–COO⁻ with the charge −1.
od: 0
do: 14
oznake: ne
oznaka: 0 | 0
oznaka: 2,34 | 2,34
oznaka: 9,60 | 9,60
oznaka: 14 | 14
točka: 2,34 |
točka: 9,60 |
interval: 0 .. 2,34 | +1
interval: 2,34 .. 9,60 | 0 (zwitterion)
interval: 9,60 .. 14 | −1
podnapis: Forms of glycine from the left: H₃N⁺–CH₂–COOH (+1), H₃N⁺–CH₂–COO⁻ (0), H₂N–CH₂–COO⁻ (−1)
:::

Each $\mathrm{p}K$ is a boundary on the line. To the left of it (pH below $\mathrm{p}K_\mathrm{a}$) the group mostly *carries* the proton, to the right it has *given it up*. At each $\mathrm{p}K$ the average charge is exactly halfway between the neighbouring forms, e.g. $+0.5$ at $\mathrm{pH} = 2.34$.

The carboxyl group on $\mathrm{C_\alpha}$ has $\mathrm{p}K_\mathrm{a} \approx 2$, the amino group $\mathrm{p}K_\mathrm{a} \approx 9$ to $10$. At $\mathrm{pH}\ 7$, in the middle region of the line, $-\mathrm{COOH}$ has therefore given up its proton ($-\mathrm{COO^-}$), while $-\mathrm{NH_2}$ has accepted one ($-\mathrm{NH_3^+}$). The molecule has both charges, but the net charge is zero. Such a form is called a **zwitterion**.

### How sharp the boundary is: the Henderson–Hasselbalch equation

The acid $\mathrm{HA}$ gives up a proton and the conjugate base $\mathrm{A^-}$ is formed. At $\mathrm{pH} = \mathrm{p}K_\mathrm{a}$ the forms are in the ratio $1:1$. Each pH unit above $\mathrm{p}K_\mathrm{a}$ means ten times more of the deprotonated form. The exact ratio at a given pH is given by the **Henderson–Hasselbalch equation**:

$$\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\frac{[\mathrm{A^-}]}{[\mathrm{HA}]}$$

*Derivation.* The acid constant is $K_\mathrm{a} = \dfrac{[\mathrm{H^+}][\mathrm{A^-}]}{[\mathrm{HA}]}$. We take logarithms and multiply by $-1$: $-\log[\mathrm{H^+}] = -\log K_\mathrm{a} + \log\dfrac{[\mathrm{A^-}]}{[\mathrm{HA}]}$, which is the equation above with $\mathrm{pH} = -\log[\mathrm{H^+}]$ and $\mathrm{p}K_\mathrm{a} = -\log K_\mathrm{a}$. From it follows the fraction of the deprotonated form $\alpha = \dfrac{[\mathrm{A^-}]}{[\mathrm{HA}] + [\mathrm{A^-}]} = \dfrac{1}{1 + 10^{\,\mathrm{p}K_\mathrm{a} - \mathrm{pH}}}$. The **average charge** of a molecule is the sum of the contributions of all the groups: an acidic group contributes $-\alpha$, and a basic one (e.g. $-\mathrm{NH_3^+}$) $+(1 - \alpha)$.

### Isoelectric point

The **isoelectric point** $\mathrm{pI}$ is the pH at which the average net charge of the molecule is zero. On the line this is the middle of the region with the charge $0$, i.e. between the two $\mathrm{p}K$ values that surround the neutral form:

$$\mathrm{pI} = \frac{\mathrm{p}K_\text{before} + \mathrm{p}K_\text{after}}{2}$$

*Proof for glycine.* Let the forms be $\mathrm{H_2A^+}$, $\mathrm{HA}$ (zwitterion) and $\mathrm{A^-}$, with $K_1 = \dfrac{[\mathrm{HA}][\mathrm{H^+}]}{[\mathrm{H_2A^+}]}$ and $K_2 = \dfrac{[\mathrm{A^-}][\mathrm{H^+}]}{[\mathrm{HA}]}$. The net charge is zero if and only if $[\mathrm{H_2A^+}] = [\mathrm{A^-}]$, i.e. $\dfrac{[\mathrm{HA}][\mathrm{H^+}]}{K_1} = \dfrac{K_2[\mathrm{HA}]}{[\mathrm{H^+}]}$ and $[\mathrm{H^+}]^2 = K_1K_2$. Taking logarithms: $\mathrm{pI} = \tfrac12(\mathrm{p}K_1 + \mathrm{p}K_2)$.

For glycine these are $\mathrm{p}K_1$ and $\mathrm{p}K_2$. For amino acids with an ionisable side chain, however, you must first find out between which $\mathrm{p}K$ values the neutral form lies.

Electrophoresis is based on this: at $\mathrm{pH} < \mathrm{pI}$ the molecule is positive and moves towards the cathode ($-$) in an electric field, at $\mathrm{pH} > \mathrm{pI}$ it is negative and moves towards the anode ($+$), and at $\mathrm{pI}$ it stays in place.

:::premisli
Aspartate has another carboxyl group in its side chain ($\mathrm{p}K_R = 3.65$). Will its $\mathrm{pI}$ be higher or lower than that of glycine? Why?
---
Lower. At a $\mathrm{pH}$ above $3.65$ the additional acidic group brings another negative charge. The neutral form therefore exists only at low pH, between $\mathrm{p}K_1$ and $\mathrm{p}K_R$, and $\mathrm{pI}$ lies at about $2.8$.
:::

### The peptide bond

The carboxyl group of one amino acid and the amino group of another join with the elimination of water. A **peptide bond** $-\mathrm{CO-NH}-$ is formed. The chain has a direction: it begins with a free amino group (the **N-terminus**) and ends with a free carboxyl group (the **C-terminus**). The peptide bond is an amide bond. Because of resonance between $\mathrm{C{=}O}$ and the lone electron pair of nitrogen, the C–N bond has partial double-bond character (it is shorter than a single bond), so the $\mathrm{C_\alpha{-}CO{-}NH{-}C_\alpha}$ group is planar and almost always in the trans form. Rotation is possible only about the bonds to $\mathrm{C_\alpha}$; the angles of rotation are called $\varphi$ and $\psi$.

### Four levels of structure

| level | what it describes | what holds it together |
|---|---|---|
| primary | the sequence of amino acids from the N- to the C-terminus | peptide (covalent) bonds |
| secondary | local folding of the backbone: α-helix, β-sheet | hydrogen bonds between $\mathrm{C{=}O}$ and $\mathrm{N{-}H}$ of the backbone |
| tertiary | the three-dimensional shape of the whole chain | hydrophobic effect, hydrogen and ionic bonds, disulfide bridges |
| quaternary | the association of several chains (subunits) | the same non-covalent interactions, sometimes disulfides |

In an **α-helix** the $\mathrm{C{=}O}$ of amino acid $n$ forms a hydrogen bond with the $\mathrm{N{-}H}$ of amino acid $n+4$. One turn comprises $3.6$ amino acids and is $0.54\,\mathrm{nm}$ high; each amino acid accounts for $0.15\,\mathrm{nm}$ of the length. The side chains point outwards. In a **β-sheet** extended segments of the chain lie side by side (parallel or antiparallel), and the hydrogen bonds are between neighbouring segments.

### The hydrophobic effect

In water the non-polar side chains gather in the interior of the protein, while the polar and charged ones remain on the surface. This is the main driving force of folding into the tertiary structure. Ionic bonds (e.g. Lys$^+$ with Asp$^-$) and disulfide bridges between two Cys strengthen the shape further.

:::premisli
Why does an extreme pH (e.g. vinegar in egg white) unfold protein chains even though it does not break the peptide bonds?
---
Because it changes the charges of the side chains. At low pH Asp and Glu accept a proton and lose their negative charge. The ionic bonds with Lys and Arg break, groups with like charges repel each other and the chain unfolds. The primary structure remains, the tertiary structure collapses.
:::

### Denaturation and folding

**Denaturation** is the loss of secondary, tertiary and quaternary structure without breaking the peptide bonds. It is caused by heat, extreme pH, urea or detergents. Because the sequence remains, some proteins fold correctly again by themselves once the denaturant is removed. From this we conclude that the primary structure determines the three-dimensional shape. The classic proof is **Anfinsen's experiment**: ribonuclease A is unfolded with urea and 2-mercaptoethanol, which reduces the four disulfide bridges. When both are removed by dialysis and the cysteines are left to oxidise slowly in air, the enzyme regains almost all its activity; out of $105$ possible pairings of the eight cysteines, the right one is formed again.

## Rešeni primeri

### Example 1 (easier): the isoelectric point of glycine

Glycine has $\mathrm{p}K_1 = 2.34$ (the $\alpha$-carboxyl group) and $\mathrm{p}K_2 = 9.60$ (the $\alpha$-amino group). Calculate $\mathrm{pI}$.

**Podatki:** $\mathrm{p}K_1 = 2.34$, $\mathrm{p}K_2 = 9.60$, the side chain does not ionise
**Iščemo:** the isoelectric point $\mathrm{pI}$

:::formula
$\mathrm{pI} = \dfrac{\mathrm{p}K_1 + \mathrm{p}K_2}{2}$
:::

**Rešitev:**

1. Forms from low pH to high: charge $+1$, then $0$, then $-1$. The neutral form lies between $\mathrm{p}K_1$ and $\mathrm{p}K_2$.
2. $\mathrm{pI} = \dfrac{2.34 + 9.60}{2} = 5.97$.
3. Answer: the isoelectric point of glycine is $5.97$.

### Example 2: fraction of the protonated form of histidine

Sprinters' muscles contain a lot of carnosine, a dipeptide with histidine, which captures protons during a sprint. The imidazole group in the side chain of free histidine has $\mathrm{p}K_R = 6.0$. What fraction of these groups is protonated (positively charged) at $\mathrm{pH} = 7.0$?

**Podatki:** $\mathrm{p}K_R = 6.0$, $\mathrm{pH} = 7.0$
**Iščemo:** the fraction of the protonated form $\mathrm{HA}$

:::formula
$\dfrac{[\mathrm{A}]}{[\mathrm{HA}]} = 10^{\,\mathrm{pH} - \mathrm{p}K_\mathrm{a}}$, $\quad$ fraction of $\mathrm{HA} = \dfrac{1}{1 + [\mathrm{A}]/[\mathrm{HA}]}$
:::

**Rešitev:**

1. We rearrange the Henderson–Hasselbalch equation: $\dfrac{[\mathrm{A}]}{[\mathrm{HA}]} = 10^{7.0 - 6.0} = 10$. For every protonated group there are ten deprotonated ones.
2. Of $11$ parts, $1$ is protonated: fraction $= \dfrac{1}{11} \approx 0.091$.
3. Answer: at $\mathrm{pH}\ 7.0$ approximately $9.1\,\%$ of the imidazole groups are protonated. Because $\mathrm{p}K_R$ is close to physiological pH, histidine in the active sites of enzymes readily accepts and gives up a proton.

### Example 3 (harder): the isoelectric point of an acidic amino acid

Aspartate has $\mathrm{p}K_1 = 1.88$ ($\alpha$-COOH), $\mathrm{p}K_R = 3.65$ (COOH in the side chain) and $\mathrm{p}K_2 = 9.60$ ($\alpha$-$\mathrm{NH_3^+}$). Calculate $\mathrm{pI}$ and predict the net charge at $\mathrm{pH}\ 7$. Then use the Henderson–Hasselbalch equation to calculate the average charge at $\mathrm{pH} = 3.00$ and check whether it agrees with $\mathrm{pI}$.

**Podatki:** $\mathrm{p}K_1 = 1.88$, $\mathrm{p}K_R = 3.65$, $\mathrm{p}K_2 = 9.60$, $\mathrm{pH} = 7$ and $\mathrm{pH} = 3.00$
**Iščemo:** $\mathrm{pI}$, the charge at $\mathrm{pH}\ 7$ and the average charge $z$ at $\mathrm{pH} = 3.00$

:::formula
$\mathrm{pI} = \dfrac{\mathrm{p}K_\text{before} + \mathrm{p}K_\text{after}}{2}$, where the $\mathrm{p}K$ values are those just below and just above the neutral form; $\alpha = \dfrac{1}{1 + 10^{\,\mathrm{p}K_\mathrm{a} - \mathrm{pH}}}$
:::

**Rešitev:**

1. We arrange the $\mathrm{p}K$ values in increasing order: $1.88 < 3.65 < 9.60$. At very low pH all the groups are protonated and the charge is $+1$ (only $-\mathrm{NH_3^+}$).
2. Above $1.88$ the $\alpha$-COOH gives up its proton: charge $0$. Above $3.65$ the side chain gives up its proton: charge $-1$. Above $9.60$ the amino group does so: charge $-2$.
3. The neutral form lies between $1.88$ and $3.65$. The third $\mathrm{p}K$ ($9.60$) is therefore not used.
4. $\mathrm{pI} = \dfrac{1.88 + 3.65}{2} = 2.765 \approx 2.77$.
5. $\mathrm{pH}\ 7$ lies between $3.65$ and $9.60$, where the charge is $-1$.
6. At $\mathrm{pH} = 3.00$ the fraction of the $\alpha$-COOH that is deprotonated is $\alpha_1 = \dfrac{1}{1 + 10^{1.88 - 3.00}} \approx 0.930$, and that of the side chain $\alpha_R = \dfrac{1}{1 + 10^{3.65 - 3.00}} \approx 0.183$; the amino group is practically completely protonated ($10^{3.00 - 9.60}$ is negligible).
7. Average charge: $z = +1 - 0.930 - 0.183 \approx -0.11$. It is small and negative, which agrees with $\mathrm{pH} = 3.00$ being slightly above $\mathrm{pI} = 2.77$.
8. Answer: the $\mathrm{pI}$ of aspartate is approximately $2.77$; at $\mathrm{pH}\ 7$ it has a charge of approximately $-1$, and at $\mathrm{pH} = 3.00$ $z \approx -0.11$.

### Example 4: your turn

Lysine has $\mathrm{p}K_1 = 2.18$ ($\alpha$-COOH), $\mathrm{p}K_2 = 8.95$ ($\alpha$-$\mathrm{NH_3^+}$) and $\mathrm{p}K_R = 10.53$ ($\varepsilon$-$\mathrm{NH_3^+}$ in the side chain). Calculate $\mathrm{pI}$.

**Podatki:** $\mathrm{p}K_1 = 2.18$, $\mathrm{p}K_2 = 8.95$, $\mathrm{p}K_R = 10.53$
**Iščemo:** the isoelectric point $\mathrm{pI}$

:::formula
$\mathrm{pI} = \dfrac{\mathrm{p}K_\text{before} + \mathrm{p}K_\text{after}}{2}$
:::

**Rešitev:**

1. At low pH both amino groups are protonated and the carboxyl group is uncharged: charge $+2$.
2. Above $2.18$: $+1$. Above $8.95$: $0$. Above $10.53$: $-1$. The neutral form is between $8.95$ and $10.53$.
3. Calculate it yourself, then check:

:::premisli
What is $\mathrm{pI} = \dfrac{8.95 + 10.53}{2}$?
---
$\mathrm{pI} = 9.74$. Lysine is a basic amino acid, so its $\mathrm{pI}$ is well above $7$; at physiological pH it is positively charged.
:::

## Pogoste napake

- **The average of all three $\mathrm{p}K$ values.** For aspartate $\dfrac{1.88 + 3.65 + 9.60}{3}$ would give $5.04$, which is wrong. Take only the two $\mathrm{p}K$ values that surround the neutral form. Always write down the charges in order first.
- **“At $\mathrm{pI}$ an amino acid has no charged groups.”** At $\mathrm{pI}$ the *net* charge is zero, but the molecule is mostly a zwitterion with $-\mathrm{COO^-}$ and $-\mathrm{NH_3^+}$.
- **Reversed direction of pH.** At a pH *above* $\mathrm{p}K_\mathrm{a}$ the group is deprotonated, not protonated. As the pH is lowered, the molecule gains protons and positive charge.
- **“The helix is held together by bonds between side chains.”** Secondary structure is held together by hydrogen bonds between $\mathrm{C{=}O}$ and $\mathrm{N{-}H}$ of the backbone. The side chains point outwards and mainly determine the tertiary structure.
- **“Denaturation breaks the peptide bonds.”** Denaturation destroys only the three-dimensional structure; the primary structure remains. Peptide bonds are broken by hydrolysis (acids at high temperature or proteases).

## Povzetek

- Amino acid: $\mathrm{C_\alpha}$ with $-\mathrm{NH_2}$, $-\mathrm{COOH}$, H and a side chain $R$; 20 standard ones, the L form in proteins.
- Henderson–Hasselbalch: $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log([\mathrm{A^-}]/[\mathrm{HA}])$; below $\mathrm{p}K_\mathrm{a}$ the group carries the proton, above it it does not.
- At $\mathrm{pH}\ 7$ amino acids are zwitterions ($-\mathrm{COO^-}$, $-\mathrm{NH_3^+}$).
- $\mathrm{pI}$ is the average of the two $\mathrm{p}K$ values that surround the neutral form (Gly $5.97$, Asp $2.77$, Lys $9.74$). At $\mathrm{pH} < \mathrm{pI}$ the molecule is positive, at $\mathrm{pH} > \mathrm{pI}$ negative.
- The peptide bond is planar and trans; the chain has an N- and a C-terminus.
- Primary (sequence), secondary (α-helix, β-sheet; H-bonds of the backbone), tertiary (hydrophobic effect, ionic bonds, disulfides), quaternary (several subunits).
- Denaturation destroys the three-dimensional structure, the sequence remains; the sequence determines the shape.

## Za izpit

You must be able to state:

- the definitions of an α-amino acid and the isoelectric point, and the classification of the 20 amino acids by side chain;
- the derivation of the Henderson–Hasselbalch equation from $K_\mathrm{a}$ and the calculation of the fractions of the forms and the average charge at a given pH;
- the proof of $\mathrm{pI} = \tfrac12(\mathrm{p}K_1 + \mathrm{p}K_2)$ and the rule for which two $\mathrm{p}K$ values to take when the side chain is ionisable;
- the structure of the peptide bond (resonance, planar, trans) and the four levels of structure with the bonds that hold them together;
- the definition of denaturation and Anfinsen's experiment as proof that the sequence determines the shape.

### Task 1

The tetrapeptide Ala–His–Asp–Lys has ionisable groups with the following $\mathrm{p}K$ values: C-terminus $3.1$, Asp side chain $3.9$, His side chain $6.0$, N-terminus $8.0$, Lys side chain $10.5$. (a) Determine $\mathrm{pI}$. (b) Calculate the average charge at $\mathrm{pH} = 7.40$ to two decimal places. (c) In which direction does the peptide move in electrophoresis with a buffer of $\mathrm{pH} = 7.40$?

**Rešitev:**

1. The acidic groups (C-terminus, Asp) are neutral or negative, the basic ones (His, N-terminus, Lys) positive or neutral. At very low pH the charge is $+3$.
2. In order of increasing $\mathrm{p}K$: above $3.1$ the charge is $+2$, above $3.9$ $+1$, above $6.0$ $0$, above $8.0$ $-1$, above $10.5$ $-2$.
3. The neutral form is between $6.0$ and $8.0$, so $\mathrm{pI} = \dfrac{6.0 + 8.0}{2} = 7.0$.
4. Basic groups at $\mathrm{pH} = 7.40$, protonated fraction $1/(1 + 10^{\,\mathrm{pH} - \mathrm{p}K})$: His $\dfrac{1}{1 + 10^{1.4}} \approx 0.038$, N-terminus $\dfrac{1}{1 + 10^{-0.6}} \approx 0.799$, Lys $\dfrac{1}{1 + 10^{-3.1}} \approx 0.999$.
5. The two acidic groups: deprotonated fractions $\dfrac{1}{1 + 10^{-4.3}} \approx 1.000$ and $\dfrac{1}{1 + 10^{-3.5}} \approx 1.000$; together they contribute $-2.00$.
6. Average charge: $z = 0.038 + 0.799 + 0.999 - 2.000 \approx -0.16$.
7. Because $\mathrm{pH} > \mathrm{pI}$, the charge is negative and the peptide moves slowly towards the anode ($+$).
8. Answer: $\mathrm{pI} = 7.0$; at $\mathrm{pH} = 7.40$, $z \approx -0.16$ and the peptide moves towards the anode.

### Task 2

Derive the Henderson–Hasselbalch equation from the definition of the acid constant. Then state precisely the condition for the isoelectric point and prove that $\mathrm{pI} = \tfrac12(\mathrm{p}K_1 + \mathrm{p}K_2)$ holds for an amino acid with a non-ionisable side chain. Justify whether a student may take the average of all three $\mathrm{p}K$ values for aspartate.

**Rešitev:**

1. For $\mathrm{HA \rightleftharpoons H^+ + A^-}$, $K_\mathrm{a} = \dfrac{[\mathrm{H^+}][\mathrm{A^-}]}{[\mathrm{HA}]}$; we take logarithms and multiply by $-1$, which gives $\mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\dfrac{[\mathrm{A^-}]}{[\mathrm{HA}]}$.
2. Condition: $\mathrm{pI}$ is the pH at which the average net charge of the molecule is zero.
3. With the forms $\mathrm{H_2A^+}$, $\mathrm{HA}$, $\mathrm{A^-}$ the charge is $([\mathrm{H_2A^+}] - [\mathrm{A^-}])/c$, where $c$ is the total concentration of the amino acid; it is therefore zero exactly when $[\mathrm{H_2A^+}] = [\mathrm{A^-}]$.
4. From $K_1$ and $K_2$: $[\mathrm{H_2A^+}] = [\mathrm{HA}][\mathrm{H^+}]/K_1$ and $[\mathrm{A^-}] = K_2[\mathrm{HA}]/[\mathrm{H^+}]$. We equate them: $[\mathrm{H^+}]^2 = K_1K_2$.
5. Applying $-\log$: $2\,\mathrm{pI} = \mathrm{p}K_1 + \mathrm{p}K_2$, which was to be proved.
6. Aspartate: the neutral form exists only between $\mathrm{p}K_1 = 1.88$ and $\mathrm{p}K_R = 3.65$. At a pH of about $3$ the form with the charge $-2$ is negligible because of $\mathrm{p}K_2 = 9.60$, so the condition reduces to $[\mathrm{H^+}]^2 = K_1K_R$.
7. Answer: no; the average of all three ($5.04$) lies in the region with the charge $-1$, and the correct result is $\mathrm{pI} = \tfrac12(1.88 + 3.65) \approx 2.77$.

## Drugače: Na sliki

Draw a graph of charge against pH for aspartate: on the $x$ axis pH from $0$ to $14$, on the $y$ axis charge from $+1$ to $-2$.

- The curve has three downward “steps”, each at one $\mathrm{p}K$: at $1.88$ from $+1$ to $0$, at $3.65$ from $0$ to $-1$, at $9.60$ from $-1$ to $-2$.
- In the middle of each step the charge is approximately halfway (e.g. $-0.5$ at $\mathrm{pH} = 3.65$).
- $\mathrm{pI}$ is the point where the curve crosses the horizontal axis with the charge $0$: halfway between the first and second steps, at $2.77$.

In electrophoresis this means: below $\mathrm{pI}$ the molecule moves towards the cathode ($-$), above $\mathrm{pI}$ towards the anode ($+$), and at $\mathrm{pI}$ it stays in place.

## Drugače: Uporaba v stroki

- **Ion-exchange chromatography:** the buffer is chosen according to $\mathrm{pI}$. At $\mathrm{pH} > \mathrm{pI}$ the protein is negative and binds to an anion exchanger (e.g. DEAE); it is eluted with an increasing salt concentration.
- **Isoelectric focusing:** in a gel with a pH gradient a protein moves until it reaches its $\mathrm{pI}$; in combination with SDS-PAGE (two-dimensional electrophoresis) thousands of proteins of a cell can be separated.
- **Isoelectric precipitation:** proteins are least soluble at $\mathrm{pI}$. Casein precipitates at a pH of about $4.6$; the acid curdling of milk in the production of curd cheese and fresh cheeses is based on this.
- **Biopharmaceuticals:** recombinant proteins from the bacterium *E. coli* are often in insoluble inclusion bodies. They are dissolved in urea and refolded by gradual removal of the denaturant, as in Anfinsen's experiment. A drug formulation is buffered away from $\mathrm{pI}$ so that the protein does not aggregate.

## Drugače: Bolj natančno

**Derivation of $\mathrm{pI}$ for three groups.** For aspartate the forms are $\mathrm{H_3A^+}$, $\mathrm{H_2A}$, $\mathrm{HA^-}$ and $\mathrm{A^{2-}}$. The charge is zero when $[\mathrm{H_3A^+}] = [\mathrm{HA^-}] + 2[\mathrm{A^{2-}}]$. Because $[\mathrm{A^{2-}}]/[\mathrm{HA^-}] = 10^{\,\mathrm{pH} - 9.60}$ is of the order of magnitude of $10^{-7}$ at a pH of about $3$, we neglect this term and obtain

$$\frac{[\mathrm{H_2A}][\mathrm{H^+}]}{K_1} = \frac{K_R[\mathrm{H_2A}]}{[\mathrm{H^+}]} \;\Rightarrow\; [\mathrm{H^+}]^2 = K_1K_R$$

The rule “two neighbouring $\mathrm{p}K$ values” is therefore an approximation, which is good when the other $\mathrm{p}K$ values are far away.

**Buffer capacity.** An amino acid buffers best in the region $\mathrm{p}K \pm 1$, not at $\mathrm{pI}$. Among the proteins in blood it is mainly haemoglobin that acts as a buffer, with its histidines, because their $\mathrm{p}K_R$ is close to $7$.

**$\mathrm{p}K$ in a protein.** Tabulated values apply to free amino acids. In a protein the surroundings shift them: in a hydrophobic pocket or next to a like charge, the charged form of a group is less favourable. For example, Lys in the active site of acetoacetate decarboxylase has a $\mathrm{p}K$ of about $6$.

**The Ramachandran plot.** Because of steric clashes only some combinations of the angles $\varphi$ and $\psi$ are allowed. The right-handed α-helix lies at $\varphi \approx -57^\circ$, $\psi \approx -47^\circ$, the β-sheet in the region of $\varphi \approx -120^\circ$, $\psi \approx +130^\circ$. Proline has a ring that locks $\varphi$ and has no $\mathrm{N{-}H}$ for a hydrogen bond, so it interrupts an α-helix. Glycine is very flexible because of its small side chain.

**Thermodynamics of folding.** The native form is more stable than the unfolded one by only about $20$ to $60\,\mathrm{kJ/mol}$. This is a small difference between large contributions: the enthalpy of hydrogen bonds and van der Waals contacts and the entropy of the water released from hydrophobic surfaces, against the loss of conformational entropy of the chain.

## Preveri se

? What is the isoelectric point $\mathrm{pI}$?
- The pH at which all the groups of an amino acid are uncharged.
~ At $\mathrm{pI}$ the molecule has charged groups (zwitterion); only the net charge is zero.
+ The pH at which the average net charge of the molecule is zero.
- The pH that is equal to the $\mathrm{p}K_\mathrm{a}$ of the amino group.
~ At $\mathrm{p}K_\mathrm{a}$ the group is half protonated, but the net charge is not zero. $\mathrm{pI}$ lies between two $\mathrm{p}K$ values.
> $\mathrm{pI}$ is the pH with no net charge; there the molecule stays in place in an electric field.

? In what form is glycine predominantly present at $\mathrm{pH}\ 7$?
- $\mathrm{H_3N^+{-}CH_2{-}COOH}$, charge $+1$.
~ The carboxyl group has $\mathrm{p}K \approx 2.3$. At $\mathrm{pH}\ 7$, far above this, it has already given up its proton.
+ $\mathrm{H_3N^+{-}CH_2{-}COO^-}$, zwitterion.
- $\mathrm{H_2N{-}CH_2{-}COOH}$, uncharged molecule.
~ This form is negligible in water: at $\mathrm{pH}\ 7$ the carboxyl group is deprotonated and the amino group protonated.
> $\mathrm{pH}\ 7$ is above $\mathrm{p}K_1 = 2.34$ (COOH gives up its proton) and below $\mathrm{p}K_2 = 9.60$ (the amino group keeps it).

? What directly stabilises the α-helix?
- Ionic bonds between the side chains of neighbouring amino acids.
~ In a helix the side chains point outwards. Ionic bonds can help, but they are not the basis of secondary structure.
- Disulfide bridges between cysteines.
~ Disulfides strengthen the tertiary or quaternary structure, but a helix also forms without cysteine.
+ Hydrogen bonds between the $\mathrm{C{=}O}$ of amino acid $n$ and the $\mathrm{N{-}H}$ of amino acid $n+4$ in the backbone.
> Secondary structure is held together by hydrogen bonds of the peptide backbone; in the α-helix they connect residues $n$ and $n+4$.

? Glutamate has $\mathrm{p}K_1 = 2.19$, $\mathrm{p}K_R = 4.25$ and $\mathrm{p}K_2 = 9.67$. What is its $\mathrm{pI}$?
- $5.37$
~ This is the average of all three $\mathrm{p}K$ values. Take only the two that surround the neutral form.
- $5.93$
~ This is the average of $\mathrm{p}K_1$ and $\mathrm{p}K_2$, as for glycine. Glutamate has an acidic side chain, so the neutral form lies between $\mathrm{p}K_1$ and $\mathrm{p}K_R$.
+ $3.22$
> Charges: $+1$, above $2.19$ $0$, above $4.25$ $-1$. $\mathrm{pI} = \dfrac{2.19 + 4.25}{2} = 3.22$.

? A protein with $\mathrm{pI} = 5.0$ is applied to a gel with $\mathrm{pH} = 8.0$ and the electric field is switched on. Where does it move?
- Towards the cathode ($-$), because it is positively charged.
~ It would be positive at a pH below $\mathrm{pI}$. Here the pH is higher, so the protein has given up protons and is negative.
+ Towards the anode ($+$), because it is negatively charged.
- It stays in place, because it is neutral.
~ It is neutral only at $\mathrm{pH} = \mathrm{pI} = 5.0$, not at $8.0$.
> At $\mathrm{pH} > \mathrm{pI}$ the deprotonated, negative groups predominate, so the protein moves towards the positive electrode, the anode.

:::simboli
\mathrm{pH} | pH of the solution | \mathrm{pH} = \mathrm{p}K_\mathrm{a} + \log\frac{[\mathrm{A^-}]}{[\mathrm{HA}]} | – | Henderson–Hasselbalch equation
\mathrm{pI} | isoelectric point | \mathrm{pI} = \frac{\mathrm{p}K_\text{before} + \mathrm{p}K_\text{after}}{2} | – | pH at which the average charge is zero
K_\mathrm{a} | acid constant | | mol/L | pKₐ = −log Kₐ
K | acid constant of a group | | mol/L | each pK is a boundary on the pH line
K_\text{before} | constant of the group just below the neutral form | | mol/L
K_\text{after} | constant of the group just above the neutral form | | mol/L
K_1 | constant of the carboxyl group | | mol/L | glycine: pK₁ = 2.34
K_2 | constant of the amino group | | mol/L | glycine: pK₂ = 9.60
K_R | constant of the group in the side chain | | mol/L | aspartate: pK_R = 3.65
\alpha | fraction of the deprotonated form | \alpha = \frac{1}{1 + 10^{\mathrm{p}K_\mathrm{a} - \mathrm{pH}}} | – |
z | average charge of the molecule | | – | sum of the contributions of the groups
c | total concentration of the amino acid | | mol/L |
:::
