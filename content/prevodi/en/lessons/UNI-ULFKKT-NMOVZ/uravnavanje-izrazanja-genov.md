---
izvirnik: 10ee6381acfa
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tina is a cross-country skier. Her coach sends her to a three-week training camp at an altitude of $2000\,\mathrm{m}$ and explains: “The air is thinner up there, so your kidneys will release more of the hormone erythropoietin (EPO), your bone marrow will make more red blood cells, and when you race in the valley you will have more oxygen in your muscles.”

Tina, who studies biology, stops at the very first step. Kidney cells have the same DNA as skin cells, and they already had the EPO gene down in the valley. How does a cell “find out” that oxygen is scarce and make more of one single protein without the gene changing?

The answer is the **regulation of gene expression**: a cell does not decide which genes it has, but which ones it **transcribes** and how much. The same logic explains why a bacterium starts breaking down lactose after a glass of milk.

## Razlaga

**A tempting wrong idea.** When we compare a neuron, a muscle cell and an erythroblast (the precursor of a red blood cell), the temptation is strong: “They are so different, so they must have different genes.” Experiments showed otherwise: the nucleus of a body cell, transferred into an egg cell without a nucleus, gave rise to a whole organism (Dolly the sheep). So the nucleus of an adult cell still carries the instructions for all cell types.

The corrected version is: **almost all cells of an organism have the same genome; they differ in which genes they express.** A gene is **expressed** when it is transcribed into RNA and (for most genes) translated into a protein. **Constitutive** (housekeeping) genes, e.g. those for ribosomal proteins, are transcribed all the time. **Regulated** genes are switched on only in a particular tissue or in response to a signal.

A cell can also regulate at later stages (mRNA degradation, translation, protein activity), but the main switch is **transcription**: a gene that is not transcribed uses up nothing, neither for mRNA nor for protein.

**A second tempting idea: the substance switches the gene on by itself.** *E. coli* breaks down lactose only when it has lactose. It looks as if lactose bound to the DNA and “unlocked” it. In reality, a **regulatory protein** that binds to a specific DNA sequence always stands between the substance and the gene. Lactose (more precisely, its isomer allolactose) only changes the shape of this protein.

**The operon.** In bacteria, the genes for enzymes of the same metabolic pathway are often arranged together and transcribed together. An **operon** is a unit of prokaryotic DNA consisting of a promoter, an operator and one or more **structural genes** (genes for proteins, here enzymes). The structural genes are transcribed from the same promoter into one mRNA, so they are switched on and off together. For the *lac* operon, draw the order on the DNA:

:::risba skica
opis: The order on the DNA from left to right. On the far left, separate from the rest, is the gene lacI, which encodes the repressor. To its right, with no gaps between them, come the promoter P, the operator O and the structural genes lacZ, lacY and lacA; these five parts together are the lac operon. The arrow from lacI to O shows that the repressor binds to the operator.
območje: 0; 0 .. 20; 6,6
črta: 0,5; 2,5 -> 19,5; 2,5 | siva
pravokotnik: 2,5; 2 .. 5; 3 | oranžna polno
pravokotnik: 7,5; 2 .. 8,5; 3 | zelena polno
pravokotnik: 8,5; 2 .. 9,5; 3 | rdeča polno
pravokotnik: 9,5; 2 .. 13; 3 | modra polno
pravokotnik: 13; 2 .. 16; 3 | modra polno
pravokotnik: 16; 2 .. 19; 3 | modra polno
črta: 13; 2 -> 13; 3
črta: 16; 2 -> 16; 3
napis: 3,75; 3,1 | lacI | nad
napis: 8; 3,1 | P | nad
napis: 9; 3,1 | O | nad
napis: 11,25; 3,1 | lacZ | nad
napis: 14,5; 3,1 | lacY | nad
napis: 17,5; 3,1 | lacA | nad
črta: 3,75; 4 -> 3,75; 5,4 -> 9; 5,4
puščica: 9; 5,4 -> 9; 4,4
napis: 6,4; 5,5 | repressor | nad
napis: 3,75; 1,8 | regulatory gene | pod
črta: 7,5; 1,7 -> 7,5; 1,4 -> 19; 1,4 -> 19; 1,7
napis: 13,25; 1,3 | lac operon | pod
:::

- **promoter (P)**: the site where RNA polymerase binds,
- **operator (O)**: a short sequence that overlaps the promoter; the repressor can bind to it,
- **structural genes**: *lacZ* (β-galactosidase, cleaves lactose into glucose and galactose), *lacY* (permease, transports lactose into the cell) and *lacA* (transacetylase).

All three genes are transcribed into a single, **polycistronic** mRNA. The *lacI* gene (the **regulatory gene**) lies outside the operon, has its own promoter and is transcribed all the time. It encodes the **repressor**, a protein that binds to the operator.

**Negative control.** Without lactose, the repressor sits on the operator and RNA polymerase cannot transcribe. When lactose arrives, allolactose binds to the repressor as an **inducer**. The repressor changes shape (an allosteric change), falls off the operator, and transcription starts. More permease lets more lactose into the cell, which opens the operon even further. When lactose runs out, the repressor returns to the operator; bacterial mRNA breaks down within a few minutes, so production of the enzymes stops quickly.

Precisely: under **negative control**, transcription runs if the regulatory protein (repressor) is *not* bound to the DNA; under **positive control**, it runs (strongly) only if the regulatory protein (activator) is bound. An operon is **inducible** if it is off without the signal molecule and is switched on when that molecule (the **inducer**) binds to the repressor; it is **repressible** if it is on without the signal molecule and is switched off when that molecule (the **corepressor**) binds to the repressor. Operons for breaking down a nutrient (*lac*) are typically inducible, those for synthesis (*trp*) repressible.

:::premisli
A mutation in the *lacI* gene means that the repressor can no longer bind to the operator. Predict when this bacterium will make β-galactosidase.
---
Always, with or without lactose. Since nothing closes the operator, the operon is permanently on. We call such a mutant constitutive.
:::

**Cis and trans: evidence from a partial diploid.** Jacob and Monod introduced a plasmid F' carrying a second copy of the *lac* region into a bacterium (a **partial diploid**). A protein that diffuses (the repressor) acts on all copies of the DNA (in **trans**); a DNA sequence (operator, promoter) acts only on genes on the same molecule (in **cis**). In genotype notation, $^+$ means a functional wild-type allele, $^-$ a defective allele, and the slash separates the chromosome from the plasmid. Therefore:

- $lacI^-\,O^+\,lacZ^+ / \mathrm{F'}\,lacI^+$: the repressor from the plasmid also binds to the chromosomal operator, so the operon is inducible again. The mutation $lacI^-$ is **recessive**.
- $lacI^+\,O^c\,lacZ^+ / \mathrm{F'}\,lacI^+\,O^+\,lacZ^+$: the operator $O^c$ does not bind the repressor, so *lacZ* on the same molecule is transcribed all the time, while *lacZ* on the plasmid remains regulated. The mutation $O^c$ is **cis-dominant**.
- $lacI^s$ (a repressor that does not bind the inducer) is **dominant**: such a repressor occupies both operators and lactose cannot remove it.

**Positive control and glucose.** A bacterium prefers to use glucose. When glucose runs out, the concentration of **cAMP** rises in the cell (cyclic AMP, a small signal molecule that reports “no glucose”). cAMP binds to the activator protein **CAP**; the CAP–cAMP complex binds just upstream of the promoter and helps RNA polymerase to bind more tightly. The phenomenon in which glucose inhibits transcription of the operons for other sugars is called **catabolite repression**; besides low cAMP, another contribution is that glucose inhibits the entry of lactose. Together the two switches give this table:

| Glucose | Lactose | Repressor / CAP–cAMP | *lac* transcription |
|---|---|---|---|
| yes | no | on the operator / not bound | almost none |
| no | no | on the operator / bound | almost none |
| yes | yes | released / not bound | weak |
| no | yes | released / bound | strong |

Lactose opens the door, the lack of glucose turns on the light.

**A repressible operon.** The *trp* operon carries the genes for synthesising the amino acid tryptophan. Here the logic is reversed: the repressor on its own is inactive. When there is plenty of tryptophan, tryptophan binds to the repressor as a **corepressor**; the repressor becomes active, sits on the operator and stops transcription. The *trp* operon is therefore repressible. The cell does not synthesise what it already has enough of.

**Eukaryotes: transcription factors.** Tina's kidney cells have no operons: each gene has its own promoter and its own mRNA. RNA polymerase II, which transcribes protein-coding genes, does not bind to the promoter by itself; it needs **general transcription factors**, one of which recognises the TATA sequence in the promoter. Without them no gene is transcribed.

Which genes the cell transcribes is decided by **specific transcription factors**. These are proteins with two parts: a **DNA-binding domain** (which recognises a short sequence, often $6$–$10$ base pairs) and an **activation domain**, which recruits parts of the transcription complex. They bind to regulatory DNA sequences: activators to **enhancers**, repressors to **silencers**. These sequences can be thousands of base pairs away from the gene. The DNA folds into a loop so that the bound factor touches the complex on the promoter.

A gene has several binding sites and is transcribed only with the right combination of factors, which only a particular tissue has in response to a particular signal (**combinatorial control**).

Now we can answer Tina. Kidney cells make the transcription factor **HIF**. When there is enough oxygen, an oxygen-consuming enzyme marks it for degradation. When oxygen is scarce, HIF accumulates, enters the nucleus and binds to the enhancer of the EPO gene, which is therefore transcribed more.

:::premisli
Drugs that inhibit HIF degradation are intended for patients with anaemia, but they are on the list of substances banned in sport. Why?
---
Because they mimic altitude training without the altitude. HIF accumulates even at a normal oxygen level, the EPO gene is transcribed more, more red blood cells are made and the athlete gains an advantage in endurance.
:::

## Rešeni primeri

### Example 1: cocoa after the race

After a race, Luka, who digests lactose poorly, drinks cocoa made with milk. In his large intestine there is a lot of lactose for *E. coli*, but other bacteria have already used up the glucose. What state are the repressor and CAP in, and how strongly is *lac* transcribed?

**Podatki:** lactose is present, glucose is not
**Iščemo:** state of the repressor, state of CAP and strength of transcription

:::formula
The repressor falls off the operator when the inducer is bound to it. CAP–cAMP binds when there is no glucose.
:::

**Rešitev:**

1. Lactose enters the cell and part of it is converted into allolactose, which binds to the repressor; the repressor falls off the operator.
2. Since there is no glucose, there is a lot of cAMP; CAP–cAMP binds upstream of the promoter and recruits RNA polymerase.
3. Both switches are in the “transcribe” position, so this is the last row of the table.
4. Answer: the repressor is not bound, CAP–cAMP is bound, and the *lac* operon is transcribed strongly.

### Example 2: what does β-galactosidase cost?

The *lacZ* gene has $3075$ base pairs from the start codon up to and including the stop codon. Each amino acid molecule added to the chain costs the cell about $4$ molecules of ATP (or GTP). With the operon fully on, the cell has about $3000$ molecules of β-galactosidase. How many amino acids are there in one chain, and how much ATP does the cell use for these chains alone?

**Podatki:** length of *lacZ* $= 3075\,\mathrm{bp}$ (with the stop codon), $4$ ATP per amino acid, $3000$ molecules
**Iščemo:** the number of amino acids $n$ and the total ATP use

:::formula
$n = \dfrac{\text{length} - 3}{3}$, ATP use $= n \cdot 4 \cdot 3000$
:::

**Rešitev:**

1. The stop codon does not code for an amino acid, so we subtract it: $\dfrac{3075 - 3}{3} = 1024$ amino acids.
2. One chain: $1024 \cdot 4 = 4096$ ATP.
3. All the molecules: $4096 \cdot 3000 = 12288000$, so about $1.2 \cdot 10^7$ ATP.
4. Answer: the chain has $1024$ amino acids, and the cell uses about $12$ million ATP for all the molecules. Without lactose this would be pure waste, so the cell keeps the operon closed.

### Example 3: what is broken?

A researcher has two *E. coli* mutants, both grown without glucose. Mutant A makes β-galactosidase with and without lactose. Mutant B does not make it even with lactose. (a) Which part of the system could be damaged in each? (b) She introduces a plasmid F' with $lacI^+\,O^+\,lacZ^-$ into mutant A (the plasmid *lacZ* does not give a functional enzyme). Without lactose, only very little β-galactosidase is now made; with lactose, a lot. Where is the mutation in A, and what would she see if it were elsewhere?

**Podatki:** no glucose (CAP–cAMP is bound); A: enzyme always; B: enzyme never; A + F' $lacI^+\,O^+\,lacZ^-$: enzyme only with lactose
**Iščemo:** the parts that could be damaged in A and B; the site of the mutation in A

:::formula
Transcription runs when the operator is not closed and RNA polymerase can bind to the promoter. The repressor acts in trans (on all copies), the operator only in cis (on genes on the same molecule).
:::

**Rešitev:**

1. In A the operon stays open even without the inducer. So the repressor is not sitting on the operator.
2. Either the repressor is not made or does not bind DNA (mutation $lacI^-$), or the operator has changed so that the repressor does not recognise it ($O^c$).
3. In B the operon does not open even with the inducer. One possibility is a repressor that no longer binds allolactose ($lacI^s$) and therefore never falls off.
4. Another possibility for B is a damaged promoter or a defect in *lacZ* itself.
5. (b) The plasmid *lacZ* is defective, so all the β-galactosidase comes from the chromosome.
6. If A is $lacI^-$: the plasmid repressor diffuses (trans) and binds to the chromosomal $O^+$; the enzyme is made only with lactose, as observed.
7. If A were $O^c$: no repressor recognises the chromosomal operator (cis), so the enzyme would be made even without lactose.
8. Answer: (a) in A, *lacI* or the operator is damaged; in B, it is a repressor that does not bind the inducer, the promoter or *lacZ* itself. (b) A is a recessive $lacI^-$ mutant; with $O^c$ the cell carrying the plasmid would remain constitutive.

### Example 4: your turn

A specific transcription factor recognises a sequence of $6$ base pairs. The human genome has about $3.1 \cdot 10^9$ base pairs. How many sites would the factor find by chance (looking at one strand)? How many would there be if the gene were transcribed only when two such factors, which together recognise $12$ base pairs, sit next to it?

**Podatki:** length of the site $6\,\mathrm{bp}$ or $12\,\mathrm{bp}$, $4$ possible bases, genome $3.1 \cdot 10^9\,\mathrm{bp}$
**Iščemo:** the number of chance sites for $6\,\mathrm{bp}$ and for $12\,\mathrm{bp}$

:::formula
the probability of a sequence of length $k$ is $\dfrac{1}{4^k}$, number of sites $\approx \dfrac{3.1 \cdot 10^9}{4^k}$
:::

**Rešitev:**

1. $4^6 = 4096$, so the sequence occurs once every $4096$ base pairs.
2. $\dfrac{3.1 \cdot 10^9}{4096} \approx 7.6 \cdot 10^5$ sites for one factor.
3. Work out the result for two factors yourself, then check:

:::premisli
What is $\dfrac{3.1 \cdot 10^9}{4^{12}}$, and what does it tell us about combinatorial control?
---
$4^{12} = 16\,777\,216$, so there are about $185$ sites. One factor alone would find hundreds of thousands of sites, a pair only a handful: the combination gives precision.
:::

## Pogoste napake

- **“Different cells have different genes.”** The genome is the same; it is the set of expressed genes that differs.
- **“Lactose binds to DNA.”** The inducer binds to the repressor, not to the operator. Only proteins recognise the DNA.
- **“Lactose is enough for full *lac* transcription.”** When glucose is present, cAMP is low, CAP does not bind and transcription stays weak.
- **“Tryptophan is the inducer of the *trp* operon.”** Tryptophan is a corepressor: it activates the repressor and closes the operon. *trp* is repressible, *lac* is inducible.
- **“Eukaryotes have operons.”** Every eukaryotic gene has its own promoter, and enhancers can be far from the gene.

## Povzetek

- The cells of an organism have the same genome; they differ in which genes they express. Constitutive (housekeeping) genes are transcribed all the time, regulated genes only in response to a signal.
- Operon (prokaryotes): promoter, operator and structural genes transcribed together (one polycistronic mRNA). The regulatory gene lies outside the operon.
- *lac* (inducible): repressor on the operator; allolactose removes it. When glucose is lacking, CAP–cAMP boosts transcription. Strong transcription: lactose yes, glucose no.
- *trp* (repressible): tryptophan is a corepressor that activates the repressor.
- Eukaryotes: general transcription factors (e.g. binding to TATA) are needed for all transcription; specific factors (DNA-binding and activation domains) bind to enhancers or silencers. The combination of factors determines where and when a gene is transcribed.
- Example: when oxygen is scarce, HIF accumulates and increases transcription of the EPO gene.

## Za izpit

You must be able to state:

- definitions: gene expression, constitutive and regulated gene, operon (promoter, operator, structural genes, polycistronic mRNA), regulatory gene;
- negative and positive control, inducible (*lac*) and repressible operon (*trp*);
- all four combinations of glucose and lactose for *lac*, with a justification in terms of the repressor and CAP–cAMP;
- reasoning with a partial diploid: why $lacI^-$ is recessive and acts in trans, $O^c$ is cis-dominant and $lacI^s$ is dominant;
- eukaryotic control: general and specific transcription factors, enhancers and silencers, combinatorial control.

### Problem 1

In a model, full transcription of one *lac* copy is $1$, a bound repressor reduces it $1000$-fold, the absence of CAP–cAMP $50$-fold, and the effects multiply. A partial diploid has $lacI^-\,O^+\,lacZ^+$ on the chromosome and $lacI^+\,O^c\,lacZ^+$ on the plasmid F' (each copy is present once in the cell). (a) Calculate the total *lacZ* transcription for all four combinations of glucose and lactose. (b) What is the induction ratio (with lactose versus without it, both without glucose) for this diploid and for the wild type? (c) At full induction the wild type has $3000$ molecules of β-galactosidase. How many does the diploid have without glucose and without lactose, if the number of molecules is proportional to transcription?

**Rešitev:**

1. The repressor is made only from the plasmid ($lacI^+$) and acts in trans: it binds to the chromosomal $O^+$ but not to the plasmid $O^c$.
2. The chromosomal copy is therefore regulated as in the wild type, while the plasmid copy senses only CAP–cAMP.
3. Lactose yes, glucose no: $1 + 1 = 2$.
4. Lactose yes, glucose yes: $\dfrac{1}{50} + \dfrac{1}{50} = 0.04$.
5. Lactose no, glucose no: $\dfrac{1}{1000} + 1 = 1.001$.
6. Lactose no, glucose yes: $\dfrac{1}{50\,000} + \dfrac{1}{50} = 0.02002$.
7. Induction ratio: diploid $\dfrac{2}{1.001} \approx 2.0$; wild type $\dfrac{1}{0.001} = 1000$.
8. Molecules without lactose: $3000 \cdot 1.001 = 3003$.
9. Answer: (a) $2$; $0.04$; $1.001$; $0.02002$. (b) The diploid is induced only about $2$-fold, the wild type $1000$-fold: because of the cis-dominant $O^c$ the diploid is practically constitutive. (c) $3003$ molecules, practically as many as the wild type at full induction.

### Problem 2

Define precisely negative control and the inducible and repressible operon. Justify why the mutation $O^c$ is cis-dominant while the mutation $lacI^-$ is recessive. Then derive the phenotype, without glucose and both with and without lactose, of the partial diploid $lacI^s\,O^+\,lacZ^+ / \mathrm{F'}\,lacI^+\,O^+\,lacZ^+$, where the repressor $lacI^s$ does not bind the inducer.

**Rešitev:**

1. Negative control: transcription runs if the repressor is not bound to the operator.
2. An inducible operon is off without the signal molecule, and the inducer switches it on via the repressor (*lac*); a repressible operon is on without it, and the corepressor switches it off via the repressor (*trp*).
3. $lacI^-$: the repressor diffuses through the cell; if the other copy ($lacI^+$) makes it, it binds to all $O^+$ operators and the phenotype is wild-type. The mutation is recessive; a functional allele corrects it in trans.
4. $O^c$: the operator is a DNA sequence and controls only the genes on the same molecule. *lacZ* next to $O^c$ is transcribed regardless of the repressor, while the other copy remains regulated: cis-dominance.
5. The partial diploid with $lacI^s$: without lactose, the two repressors occupy both operators and there is no transcription.
6. With lactose, allolactose removes the normal repressor, but the $lacI^s$ repressor does not bind it, stays active and diffuses, so it also occupies the operator that the normal repressor has left.
7. Answer: the partial diploid makes no β-galactosidase, either without lactose or with it; $lacI^s$ is dominant over $lacI^+$ (a non-inducible phenotype).

## Drugače: Korak za korakom s številkami

A simplified model: full *lac* transcription is $1$, a bound repressor reduces it $1000$-fold, the absence of CAP–cAMP $50$-fold.

1. Lactose yes, glucose no: $1$.
2. Lactose yes, glucose yes (CAP missing): $\dfrac{1}{50} = 0.02$.
3. Lactose no, glucose no (repressor): $\dfrac{1}{1000} = 0.001$.
4. Lactose no, glucose yes (both obstacles): $\dfrac{1}{1000 \cdot 50} = 0.00002$.

The two extreme states differ $50\,000$-fold: the repressor is a switch, CAP a dimmer. The real values vary between strains; the order does not.

## Drugače: Uporaba v stroki

The *lac* system is the most common switch for producing recombinant proteins in *E. coli*. The gene is inserted into a plasmid behind a promoter with a *lac* operator, the bacteria are grown to the desired density, and then **IPTG** is added: an inducer that binds to the repressor like allolactose but is not broken down by the cell.

In the **blue-white screen** used in cloning, the inserted DNA interrupts the plasmid part of *lacZ*: on a medium with IPTG and X-gal (a colourless substrate that β-galactosidase cleaves to give a blue dye), colonies without the insert are blue and those with the insert are white.

## Preveri se

? Which of the following is not part of the *lac* operon?
- the promoter
~ The promoter is part of the operon: the joint transcription starts from it.
- the operator
~ The operator is part of the operon; the repressor binds to it.
- the *lacY* gene
~ *lacY* is one of the three structural genes of the operon; it encodes the permease.
+ the *lacI* gene
> *lacI* encodes the repressor, but it lies outside the operon and has its own promoter. It is transcribed separately and all the time.

? The *lacY* gene has $1254$ base pairs, including the stop codon. How many amino acids does the permease have?
- $418$
~ That is $\dfrac{1254}{3}$: you counted the stop codon as an amino acid. It does not code for one.
+ $417$
- $1254$
~ Each amino acid is encoded by three nucleotides, so you need to divide by $3$.
> $\dfrac{1254 - 3}{3} = 417$ amino acids.

? A bacterium has lactose and plenty of glucose available. Why is the *lac* operon transcribed only weakly?
- Because glucose binds the repressor to the operator.
~ Glucose does not affect the repressor; in the presence of lactose the repressor has been removed from the operator.
+ Because cAMP is low, CAP does not bind and RNA polymerase binds poorly to the promoter.
- Because lactose cannot enter the cell when glucose is present.
~ Glucose inhibits the entry of lactose but does not prevent it: some lactose gets in and removes the repressor. The weak transcription comes from the missing activation.
> The repressor has been removed, but positive control is missing: without CAP–cAMP the binding of RNA polymerase is weak.

? Which step in this description of *lac* induction is wrong? (1) Lactose enters the cell and allolactose is formed. (2) Allolactose binds to the operator and displaces the repressor. (3) The operator is free, RNA polymerase transcribes. (4) One mRNA for three enzymes is made.
- step 1
~ This step is correct: lactose enters through the permease and part of it becomes allolactose.
+ step 2
- step 3
~ Without the repressor, RNA polymerase can transcribe.
- step 4
~ *lac* mRNA is polycistronic and carries the code for all three proteins.
> Allolactose does not bind to DNA but to the repressor, which changes shape and falls off the operator.

? After three weeks of altitude training Tina has more red blood cells. Which explanation is correct?
- At altitude her kidney cells acquired the EPO gene.
~ The EPO gene has been in the kidneys from the start; only how strongly it is transcribed changes.
- The lack of oxygen caused a mutation that strengthened the EPO gene.
~ The adaptation is reversible and involves all the kidney cells; a mutation would be random and rare.
+ When oxygen is scarce, HIF is not degraded, binds to the enhancer of the EPO gene and increases its transcription.
- The EPO gene is part of an operon that is switched off by oxygen.
~ Human genes are not organised into operons; they are regulated by transcription factors.
> When oxygen is scarce, HIF is not degraded and increases transcription of the EPO gene.

:::simboli
n | number of amino acids in the protein | n = \dfrac{\text{length} - 3}{3} | – | length of the coding sequence in nucleotides, with the stop codon
k | length of the sequence (number of nucleotides) | | – | a random sequence has probability 1/4ᵏ
:::
