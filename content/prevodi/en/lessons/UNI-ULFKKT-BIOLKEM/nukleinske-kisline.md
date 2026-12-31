---
izvirnik: 7465d713f45d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a bag, crush a few strawberries with a spoonful of washing-up liquid and a pinch of salt, strain the mixture and pour cold alcohol down the side of the glass. Within a few minutes white, slimy threads appear at the boundary between the liquids: DNA, visible to the naked eye. The bacterium *E. coli* has about $4.6$ million base pairs in its DNA. It has to copy them before every division, every $20$ to $40$ minutes, and almost without error.

It is the structure that makes an exact copy possible: the two strands fit together like a lock and key, so each one carries the instructions for the other.

## Razlaga

### Block 1: the nucleotide is the building block

A nucleic acid is a polymer. Its monomer unit is the **nucleotide**, which has three parts:

- a **pentose** (a sugar with five carbons): in RNA this is **ribose**, in DNA **2'-deoxyribose**, which lacks the $-\mathrm{OH}$ group on carbon C2';
- a **nitrogenous base**, attached to C1' of the sugar;
- a **phosphate group**, esterified to C5' of the sugar.

More precisely: a **nucleoside** is an N-glycoside in which the base is attached to C1' of the pentose by a β-N-glycosidic bond, a purine through N9, a pyrimidine through N1 (e.g. adenosine). A **nucleotide** is a phosphate ester of a nucleoside, in nucleic acids at C5'. The carbons of the sugar are labelled with a prime (1', 2' …) to distinguish them from the atoms of the base.

The **purines** are adenine (A) and guanine (G); they have two fused rings. The **pyrimidines** are cytosine (C), thymine (T) and uracil (U); they have one ring. DNA contains A, G, C, T. RNA contains A, G, C, U: uracil is thymine without the methyl group.

*Preveri:* what does adenosine lack to be a nucleotide? (A phosphate.)

### Block 2: the strand and its direction

Nucleotides are joined by a **phosphodiester bond**: a phosphate links carbon C3' of one sugar to C5' of the next. This gives a sugar–phosphate–sugar backbone from which the bases project. At $\mathrm{pH} \approx 7$ every phosphate carries a negative charge, so the backbone is a polyanion.

A strand has two different ends: one has a free 5'-phosphate, the other a free 3'-OH group. We therefore always write a sequence **from 5' to 3'**: 5'-ATGC-3' is not the same as 5'-CGTA-3'.

*Preveri:* where on the strand is the free $-\mathrm{OH}$ group, at the 5' or the 3' end? (At the 3' end.)

### Block 3: the DNA double helix

In the cell, DNA forms two strands wound around each other in a right-handed helix (the B form). Three rules matter:

- The strands are **antiparallel**: one runs $5' \to 3'$, the other alongside it $3' \to 5'$.
- The bases pair in a **complementary** way: A with T through two hydrogen bonds, G with C through three.
- The backbone is on the outside, in contact with water; the bases are on the inside, stacked like steps.

A purine always pairs with a pyrimidine. The helix has the same width everywhere, about $2\,\text{nm}$.

:::premisli
Why can two purines, e.g. A and G, not pair in a double helix?
---
Two purines together have four rings and are too wide for the distance between the backbones. Two pyrimidines would be too narrow. Only a purine–pyrimidine pair keeps the diameter of the helix constant, and the hydrogen bonds also match only for A–T and G–C.
:::

**Chargaff's rules.** Let the DNA be double-stranded and fully paired (every base of one strand has its complementary partner in the other). Then $\%A = \%T$, $\%G = \%C$ and $\%A + \%G = \%T + \%C = 50\,\%$: there are as many purines as pyrimidines.

*Proof.* Let strand 1 have $A_1, T_1, G_1, C_1$ bases of each kind, and strand 2 $A_2, T_2, G_2, C_2$. Every A of one strand stands opposite a T of the other, so $A_2 = T_1$ and $T_2 = A_1$; likewise $G_2 = C_1$, $C_2 = G_1$. In total there are $A_1 + A_2 = A_1 + T_1$ adenines and $T_1 + T_2 = T_1 + A_1$ thymines, so the numbers are equal. The same holds for G and C. The number of purines is therefore $A + G = T + C$, which is half of all the bases. $\square$

The proof also shows that the fraction of adenine in the double helix is the mean of the fractions of A and T in one strand, $\%A = \tfrac12(\%A_1 + \%T_1)$. For a single strand or for RNA the rules do not hold, because there is no partner to link the counts.

**Dimensions of the helix.** Adjacent base pairs are $0.34\,\text{nm}$ apart. One turn of the helix contains about $10.5$ base pairs. On the surface there are a major and a minor groove, where proteins bind.

The helix is held together mainly by **base stacking** (attraction between the faces of adjacent base pairs), while the hydrogen bonds determine which pair is the right one. DNA with more G–C pairs is more stable: separating its strands, **denaturation**, requires a higher temperature.

*Preveri:* how many base pairs do $10$ turns of the helix contain? (About $105$.)

### Block 4: RNA

RNA is usually a single strand. It folds back on itself: complementary parts form short double-stranded sections, hairpins. This gives different shapes for different jobs:

- **mRNA** carries the gene's message to the ribosome;
- **tRNA** brings amino acids;
- **rRNA** is part of the ribosome and catalyses the formation of the peptide bond.

The additional 2'-OH group makes RNA chemically less stable. In basic solution it attacks the neighbouring phosphodiester bond, so RNA is hydrolysed, whereas DNA is not.

| Property | DNA | RNA |
|---|---|---|
| sugar | 2'-deoxyribose | ribose |
| bases | A, G, C, T | A, G, C, U |
| shape | double helix | single strand, folded |
| stability | high | lower (2'-OH) |

*Preveri:* why does RNA break down in basic solution, but DNA does not? (Because of the 2'-OH group.)

### Block 5: replication is semiconservative

During replication the strands separate and each serves as a **template** for a new strand. Each daughter molecule has one old and one new strand. This was shown in 1958 by the experiment of Meselson and Stahl with heavy nitrogen $\mathrm{^{15}N}$ and centrifugation in a CsCl gradient.

**Prediction of the experiment.** Let a molecule with two heavy strands ($\mathrm{^{15}N}$) replicate semiconservatively in a medium with $\mathrm{^{14}N}$. Then after $n \ge 1$ generations, exactly $2$ of the $2^n$ molecules are hybrid (heavy + light) and all the others are light; the fraction of hybrid molecules is $2/2^n = 2^{1-n}$.

*Derivation.* The old strands are never broken down, and at every replication each gets a new, light partner. Since they are already separated after the first generation, they are always in two different molecules. All other strands were made in $\mathrm{^{14}N}$, so molecules without an old strand are light. In the conservative model, on the other hand, one heavy molecule would remain together with $2^n - 1$ light ones, and never any hybrid ones.

### Block 6: the replication fork

Replication begins at the **origin of replication** (ori). From there two forks move in opposite directions. In each fork several enzymes and proteins are at work:

- **helicase** opens up the strands (it consumes ATP);
- **SSB proteins** protect the separated single strands;
- **topoisomerase** (gyrase in bacteria) relieves the torsional strain ahead of the fork;
- **primase** makes a short starting section of RNA, the **primer** (a starter oligonucleotide);
- **DNA polymerase** extends the new strand.

DNA polymerase has two limitations. First, it can add a nucleotide only to a free 3'-OH group, so it needs a primer. Second, the strand grows only in the $5' \to 3'$ direction.

The reason is this: the 3'-OH group at the end of the growing strand makes a nucleophilic attack on the α-phosphate of the incoming dNTP; a new 3'–5' phosphodiester bond forms and pyrophosphate is released. To work, the polymerase therefore needs a template, a primer with a free 3'-OH, all four dNTPs and $\mathrm{Mg^{2+}}$ ions. The new nucleotide is always at the 3' end, so the strand grows $5' \to 3'$, while the template is read $3' \to 5'$.

The building blocks are deoxynucleoside triphosphates (dATP, dGTP, dCTP, dTTP). The released pyrophosphate is hydrolysed by pyrophosphatase. This makes the reaction strongly exergonic, as in the coupled reactions of bioenergetics.

*Preveri:* which enzyme makes the RNA primer? (Primase.)

### Block 7: the leading and lagging strands

Because the templates are antiparallel, one new strand can be extended continuously in the direction in which the fork moves. This is the **leading strand**. The other has to grow away from the fork, so it is made in pieces, **Okazaki fragments** (in bacteria $1000$ to $2000$ nucleotides). This is the **lagging strand**.

In the picture:

:::risba skica
opis: A replication fork in the shape of a letter Y lying on its side. On the right is the part of the double helix that is not yet unwound; the fork moves to the right. The upper old strand has its 3' end on the left and its 5' end on the right; along it the leading strand grows as one unbroken arrow to the right, towards the fork. The lower old strand has its 5' end on the left and its 3' end on the right; along it the lagging strand is made from three short arrows pointing left, away from the fork. All new strands grow in the direction from 5' to 3'.
območje: 0; 0 .. 14; 8
črta: 1; 7 -> 8; 4,3 -> 12,5; 4,3 | siva debelo
črta: 1; 1 -> 8; 3,7 -> 12,5; 3,7 | siva debelo
napis: 0,5; 7 | 3'
napis: 13; 4,3 | 5' | nad
napis: 0,5; 1 | 5'
napis: 13; 3,7 | 3' | pod
napis: 8; 7,2 | old strand
napis: 8; 0,7 | old strand
puščica: 1; 6,4 -> 6,5; 4,28 | | | modra debelo
puščica: 2,6; 2,22 -> 1; 1,6 | | | oranžna
puščica: 4,6; 2,99 -> 3; 2,37 | | | oranžna
puščica: 6,5; 3,72 -> 5; 3,14 | | | oranžna
napis: 2,2; 4,5 | leading
napis: 2,2; 3,5 | lagging
puščica: 9; 5,6 -> 11,5; 5,6 | fork | nad
napis: 10; 2,6 | not yet unwound
podnapis: The leading strand grows continuously towards the fork, the lagging strand in pieces away from it
:::

:::premisli
What would happen to the lagging strand if DNA polymerase could also build in the $3' \to 5'$ direction?
---
It would be made continuously, just like the leading strand. Okazaki fragments are needed only because the polymerase builds only $5' \to 3'$ while the strands are antiparallel.
:::

At the end, DNA polymerase I in bacteria removes the RNA primers and fills the gaps with DNA. **DNA ligase** then joins the neighbouring fragments with a phosphodiester bond.

### Block 8: accuracy

The polymerase also has $3' \to 5'$ exonuclease activity. It immediately cuts out a wrongly inserted nucleotide and replaces it with the right one (**proofreading**). Together with later repairs, fewer than one error per $10^9$ nucleotides remains.

## Rešeni primeri

### Example 1 (easier): Chargaff's rules

In the double-stranded DNA of an organism, $22\,\%$ of the bases are guanine. What are the fractions of cytosine, adenine and thymine?

**Podatki:** double-stranded DNA, $\%G = 22\,\%$
**Iščemo:** $\%C$, $\%A$, $\%T$

:::formula
$\%G = \%C$, $\%A = \%T$, $\%A + \%T + \%G + \%C = 100\,\%$
:::

**Rešitev:**

1. Every G is paired with a C, so $\%C = \%G = 22\,\%$.
2. G and C together: $22 + 22 = 44$, that is, $44\,\%$.
3. This leaves $100 - 44 = 56$ for A and T, that is, $56\,\%$.
4. A and T are equally represented: $56 / 2 = 28$, that is, $28\,\%$ each.
5. Answer: there is $22\,\%$ cytosine, and $28\,\%$ each of adenine and thymine.

### Example 2: complementary strand and hydrogen bonds

One strand of a DNA segment has the sequence 5'-ATGCGTAC-3'. Write the complementary strand in the $5' \to 3'$ direction and calculate how many hydrogen bonds hold the segment together.

**Podatki:** strand 5'-ATGCGTAC-3' ($8$ nucleotides); A–T: $2$ hydrogen bonds, G–C: $3$ hydrogen bonds
**Iščemo:** the complementary strand (5'→3') and the total number of hydrogen bonds

:::formula
Pairs A–T and G–C; the strands are antiparallel. Number of bonds $= 2 \cdot n_{AT} + 3 \cdot n_{GC}$
:::

**Rešitev:**

1. Under each base we write its partner: under 5'-ATGCGTAC-3' comes 3'-TACGCATG-5'.
2. We reverse the new strand, because a sequence is always written from the 5' end: 5'-GTACGCAT-3'.
3. The A–T pairs are at positions 1, 2, 6 and 7, so $n_{AT} = 4$; the G–C pairs are at positions 3, 4, 5 and 8, so $n_{GC} = 4$.
4. Bonds: $2 \cdot 4 + 3 \cdot 4 = 20$.
5. Answer: the complementary strand is 5'-GTACGCAT-3', and the segment is held together by $20$ hydrogen bonds.

### Example 3 (harder): replication time and Okazaki fragments

The *E. coli* chromosome is circular and has $4.6 \cdot 10^6$ base pairs. Replication starts at a single origin and proceeds in both directions; each fork advances at a rate of $1000$ nucleotides per second, and the Okazaki fragments are on average $1500$ nucleotides long. (a) How long does it take to replicate the whole chromosome? (b) How many Okazaki fragments are made in one round, and how many primers must primase make? (c) How fast would the forks have to advance for replication from one origin to finish in $20\,\text{min}$?

**Podatki:** $N = 4.6 \cdot 10^6\,\text{bp}$, one origin, $2$ forks, $v = 1000\,\text{bp/s}$ per fork, fragment length $l = 1500\,\text{nt}$, $t' = 20\,\text{min}$
**Iščemo:** the replication time $t$, the number of fragments $n_\mathrm{F}$ and of primers, the required rate $v'$

:::formula
Each fork replicates half of the chromosome: $t = \dfrac{N/2}{v}$, $\quad n_\mathrm{F} = \dfrac{2 \cdot N/2}{l}$, $\quad v' = \dfrac{N/2}{t'}$
:::

**Rešitev:**

1. The forks set off in opposite directions and meet on the other side of the circle, so each replicates half: $\dfrac{4.6 \cdot 10^6\,\text{bp}}{2} = 2.3 \cdot 10^6\,\text{bp}$.
2. Time: $t = \dfrac{2.3 \cdot 10^6\,\text{bp}}{1000\,\text{bp/s}} = 2300\,\text{s}$.
3. In minutes: $2300 / 60 \approx 38.3$, so about $38\,\text{min}$.
4. In each fork one of the new strands is the lagging strand, because the templates are antiparallel; it is as long as the path of the fork, $2.3 \cdot 10^6\,\text{nt}$.
5. Fragments in one fork: $\dfrac{2.3 \cdot 10^6}{1500} \approx 1533$; in both forks $\dfrac{4.6 \cdot 10^6}{1500} \approx 3067$.
6. Each fragment needs its own primer, and the leading strand in each fork needs one at the start: $3067 + 2 = 3069$, so around $3100$ primers.
7. Required rate: $t' = 20 \cdot 60 = 1200\,\text{s}$, $v' = \dfrac{2.3 \cdot 10^6\,\text{bp}}{1200\,\text{s}} \approx 1917\,\text{bp/s}$.
8. Answer: replication takes about $38$ minutes, and around $3100$ Okazaki fragments and just as many primers are made; for $20$ minutes the forks would have to run at about $1900\,\text{bp/s}$. The bacterium cannot manage this, so during fast growth it starts a new round before the previous one has finished.

### Example 4: your turn

Human chromosome 1 has about $2.5 \cdot 10^8$ base pairs. In eukaryotes the fork advances more slowly, at about $50$ nucleotides per second. S phase, in which the DNA is replicated, lasts $8\,\text{h}$. What is the minimum number of origins of replication the chromosome needs if the origins are evenly spaced and all start at the same time?

**Podatki:** $N = 2.5 \cdot 10^8\,\text{bp}$, $v = 50\,\text{bp/s}$ per fork, $t = 8\,\text{h}$, $2$ forks per origin
**Iščemo:** the minimum number of origins $n$

:::formula
In time $t$ each origin replicates $2 \cdot v \cdot t$ base pairs: $n = \dfrac{N}{2 \cdot v \cdot t}$
:::

**Rešitev:**

1. Time in seconds: $8 \cdot 3600 = 28800$, so $t = 28\,800\,\text{s}$.
2. One origin with two forks replicates $2 \cdot 50 \cdot 28800 = 2880000$, that is, $2.88 \cdot 10^6\,\text{bp}$.
3. Calculate $n$ yourself and think about how to round it.

:::premisli
What is $n = \dfrac{2.5 \cdot 10^8}{2.88 \cdot 10^6}$, and how do you round it?
---
$n \approx 86.8$, which we round **up** to $87$ origins: with $86$ origins replication would not be finished in $8\,\text{h}$. With a single origin it would take about $29$ days. Real cells have many more origins still, because not all of them start at the same time.
:::

## Pogoste napake

- **Chargaff for every strand.** “RNA has $20\,\%$ A, so it has $20\,\%$ U.” This holds only for a double-stranded molecule, where every A is paired. Single-stranded RNA and an individual DNA strand do not satisfy it.
- **Complementary strand without reversing.** Under 5'-ATGC-3' you write TACG and read it as 5'-TACG-3'. The strands are antiparallel, so it is really 3'-TACG-5'. Correct: 5'-GCAT-3'. Always label both ends.
- **Polymerase builds in both directions.** “On the other template the polymerase simply builds $3' \to 5'$.” It cannot: it attaches a nucleotide only to a 3'-OH. That is why one strand is made in Okazaki fragments.
- **Conservative replication.** “The old helix stays whole.” After one round in $\mathrm{^{14}N}$ all the molecules had an intermediate density, so each had one old and one new strand.
- **“DNA is held together only by hydrogen bonds.”** The hydrogen bonds determine the correct pairing, but the largest contribution to stability comes from base stacking.

## Povzetek

- Nucleotide = pentose (ribose in RNA, 2'-deoxyribose in DNA) + base + phosphate; a nucleoside has no phosphate.
- Purines A, G; pyrimidines C, T (DNA), U (RNA).
- 3'–5' phosphodiester bonds form a negatively charged backbone; the sequence is written $5' \to 3'$.
- DNA: two antiparallel strands, right-handed helix, pairs A–T ($2$ hydrogen bonds) and G–C ($3$), $0.34\,\text{nm}$ per base pair, about $10.5$ bp per turn; in double-stranded DNA $\%A = \%T$, $\%G = \%C$.
- RNA: single-stranded, folded into hairpins; mRNA, tRNA, rRNA; the 2'-OH makes it less stable.
- Replication is semiconservative; it starts at an origin and is bidirectional; helicase, SSB, topoisomerase, primase, DNA polymerase, ligase.
- The polymerase builds only $5' \to 3'$ on the 3'-OH of a primer: the leading strand continuously, the lagging strand in Okazaki fragments; proofreading with a $3' \to 5'$ exonuclease.

## Za izpit

You must be able to state:

- the definitions of a nucleoside and a nucleotide (β-N-glycosidic bond at C1', purine through N9, pyrimidine through N1, phosphate at C5'); the differences between DNA and RNA;
- the structure of B-DNA: antiparallel strands, complementarity, hydrogen bonds, dimensions, base stacking;
- Chargaff's rules with their condition (double-stranded, fully paired DNA) and the proof;
- the prediction for the Meselson–Stahl experiment after $n$ generations for both models;
- the requirements of DNA polymerase (template, primer with a 3'-OH, dNTPs, $\mathrm{Mg^{2+}}$), why the strand grows only $5' \to 3'$, the leading and lagging strands, and the roles of the enzymes in the fork.

### Problem 1

A linear double-stranded DNA fragment has $1200$ base pairs. One of its strands contains $18\,\%$ A, $26\,\%$ T, $34\,\%$ G and $22\,\%$ C. (a) What is the composition of the complementary strand? (b) What is the composition of the whole double-stranded fragment? (c) How many hydrogen bonds hold the strands together? (d) What is the length of the fragment in the B form and how many turns does it have? (e) How many molecules of each dNTP does the cell use to replicate the fragment completely once?

**Rešitev:**

1. Complementarity: opposite A is T, opposite G is C. The complementary strand therefore has $26\,\%$ A, $18\,\%$ T, $22\,\%$ G and $34\,\%$ C.
2. In the individual strand the purines make up $18 + 34 = 52\,\%$, which is not $50\,\%$: Chargaff's rule does not hold for one strand.
3. Double helix: $\%A = \%T = \tfrac12(18 + 26) = 22\,\%$, $\%G = \%C = \tfrac12(34 + 22) = 28\,\%$.
4. There are as many G–C pairs as there are G and C together in one strand: $0.56 \cdot 1200 = 672$; the number of A–T pairs is $1200 - 672 = 528$.
5. Hydrogen bonds: $2 \cdot 528 + 3 \cdot 672 = 1056 + 2016 = 3072$.
6. Length: $1200 \cdot 0.34\,\text{nm} = 408\,\text{nm}$; turns $1200 / 10.5 \approx 114$.
7. Replication is semiconservative: two new strands are made (a copy of each old one), together $2400$ nucleotides with the composition of the whole fragment.
8. dATP and dTTP: $0.22 \cdot 2400 = 528$ each; dGTP and dCTP: $0.28 \cdot 2400 = 672$ each. In the process $2400$ pyrophosphates are released.
9. Answer: (a) $26\,\%$ A, $18\,\%$ T, $22\,\%$ G, $34\,\%$ C; (b) $22\,\%$ each of A and T, $28\,\%$ each of G and C; (c) $3072$ hydrogen bonds; (d) $408\,\text{nm}$, about $114$ turns; (e) $528$ each of dATP and dTTP, $672$ each of dGTP and dCTP.

### Problem 2

State Chargaff's rules precisely and prove them from complementary pairing. Justify whether they hold for single-stranded RNA. Then derive what bands are obtained after $1$, $2$ and $3$ generations in a medium with $\mathrm{^{14}N}$ when DNA that was initially fully labelled with $\mathrm{^{15}N}$ is ultracentrifuged, for the semiconservative and for the conservative model.

**Rešitev:**

1. Statement: in double-stranded, fully paired DNA $\%A = \%T$, $\%G = \%C$, and the purines make up $50\,\%$.
2. Proof: because of pairing, $A_2 = T_1$, $T_2 = A_1$, $G_2 = C_1$, $C_2 = G_1$. The total number of A is therefore $A_1 + T_1$ and of T $T_1 + A_1$; the same holds for G and C. The number of purines is $A + G = T + C$, that is, half.
3. RNA: a single-stranded molecule does not have a partner for every base (hairpins include only some of the bases), so the rules do not hold; the fractions of A and U are in general different.
4. Semiconservative: after $n$ generations there are $2^n$ molecules; the old heavy strands are in two different molecules, and all other strands are light.
5. $n = 1$: both molecules hybrid, one intermediate band. $n = 2$: $2$ hybrid and $2$ light, $50\,\%$ each. $n = 3$: $2$ hybrid ($25\,\%$) and $6$ light ($75\,\%$).
6. Conservative: the heavy molecule stays whole and all the new ones are light: the heavy ones make up $50\,\%$, $25\,\%$ and $12.5\,\%$, and there is never an intermediate band.
7. Answer: Chargaff's rules hold only for double-stranded DNA. After the first generation Meselson and Stahl observed only an intermediate band, after the second an intermediate and a light one in the ratio $1 : 1$: the conservative model is refuted, the semiconservative one confirmed.

## Drugače: Uporaba v stroki

- **PCR** imitates replication: the strands are separated at $94$–$98\,^\circ\mathrm{C}$, at $50$–$65\,^\circ\mathrm{C}$ DNA primers anneal to the template (without a 3'-OH the polymerase does not start), and at $72\,^\circ\mathrm{C}$ the thermostable Taq DNA polymerase extends $5' \to 3'$. After $30$ cycles there are ideally $2^{30} \approx 1.07 \cdot 10^9$ copies.
- **Sanger sequencing:** a dideoxynucleotide has no 3'-OH, so the strand stops after it.
- **Spectrophotometry:** $A_{260} = 1$ corresponds to about $50\,\mu\text{g/mL}$ of double-stranded DNA, $A_{260}/A_{280} \approx 1.8$ indicates pure DNA; the hyperchromic effect (the increase in $A_{260}$ on denaturation) gives the melting temperature.

## Drugače: Bolj natančno

**The ends of linear chromosomes.** The polymerase cannot fill the gap left by the last primer of the lagging strand (there is no 3'-OH), so the chromosome would get shorter with every division. Telomerase, a reverse transcriptase with its own RNA template, extends the repeating sequence of the telomeres.

**Instability of RNA.** The deprotonated 2'-OH attacks the neighbouring phosphorus; a cyclic 2',3'-phosphate forms and the strand breaks.

## Preveri se

? Which base is found in RNA but not in DNA?
- thymine
~ Thymine is in DNA. In RNA it is replaced by uracil.
- adenine
~ Adenine is in both nucleic acids.
+ uracil
- cytosine
~ Cytosine is in both nucleic acids.
> RNA contains A, G, C and U; uracil is thymine without the methyl group.

? Why is the lagging strand made in Okazaki fragments?
- Because helicase opens up this template more slowly.
~ Helicase opens up both strands at once. The reason lies in the direction of synthesis, not in the rate of unwinding.
+ Because the polymerase builds only in the $5' \to 3'$ direction, while the templates are antiparallel.
- Because on this template the polymerase builds in the $3' \to 5'$ direction.
~ The polymerase never builds $3' \to 5'$; it attaches a nucleotide only to a free 3'-OH group.
> On one template the $5' \to 3'$ direction coincides with the direction of the fork, on the other it is opposite, so the polymerase has to keep starting again at a new primer.

? Bacteria with DNA made of $\mathrm{^{15}N}$ divide once in a medium with $\mathrm{^{14}N}$. What DNA do we get?
- Half heavy and half light DNA.
~ That would be the case with conservative replication, where the old helix stays whole.
+ Only DNA of intermediate density.
- Only light DNA.
~ The old strands are not broken down; each stays in one of the daughter molecules.
> Replication is semiconservative: every new molecule has one heavy (old) and one light (new) strand.

? A double-stranded DNA contains $35\,\%$ thymine. How much guanine is there?
+ $15\,\%$
- $35\,\%$
~ That is how much adenine there is, which pairs with thymine. Guanine pairs with cytosine.
- $30\,\%$
~ This is $100 - 2 \cdot 35$, which is the sum of G and C together. Guanine is half of that.
> $\%A = \%T = 35\,\%$, which leaves $30\,\%$ for G and C, so $\%G = \%C = 15\,\%$.

? Which strand is complementary to the strand 5'-GATTC-3', written in the $5' \to 3'$ direction?
- 5'-CTAAG-3'
~ These are the right pairs, but in the wrong direction: CTAAG is written from the 3' end.
+ 5'-GAATC-3'
- 5'-CUAAG-3'
~ Uracil is in RNA, not in DNA; besides, the strand has not been reversed.
> Under GATTC we get 3'-CTAAG-5'; when we reverse it, it is 5'-GAATC-3'.

:::simboli
G | guanine | | | %G: fraction of guanine among the bases
C | cytosine | | | %C: fraction of cytosine; %C = %G
A | adenine | | | %A: fraction of adenine; %A = %T
T | thymine | | | %T: fraction of thymine
A_{260}, A_{280} | absorbance at 260 nm and 280 nm respectively | | –
n_{AT} | number of A–T base pairs | | – | each pair has 2 hydrogen bonds
n_{GC} | number of G–C base pairs | | – | each pair has 3 hydrogen bonds
t | DNA replication time | t = \dfrac{N/2}{v} | s
n_\mathrm{F} | number of Okazaki fragments in one round | n_\mathrm{F} = \dfrac{N}{l} | – | both forks together
l | average length of an Okazaki fragment | | nt
N | genome length | | bp | in base pairs
v | rate of one replication fork | | bp/s
n | minimum number of origins of replication | n = \dfrac{N}{2 \cdot v \cdot t} | – | each origin has two forks; in the Meselson–Stahl experiment $n$ is the number of generations
:::
