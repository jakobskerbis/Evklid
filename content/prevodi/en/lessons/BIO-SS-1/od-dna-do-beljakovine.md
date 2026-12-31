---
izvirnik: 799c291007f5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At home, you can see DNA with the naked eye in ten minutes. Crush two strawberries in a bag. Add half a glass of water with a teaspoon of salt and a teaspoon of washing-up liquid, and strain everything through a coffee filter. Carefully pour the same amount of very cold alcohol (spirit from the fridge) down the side of the glass. Within a few minutes, white, slimy threads collect at the boundary between the layers. This is the DNA of millions of strawberry cells.

On its own, this white slime does nothing. It is a record, like an app stored in a phone's memory as a sequence of zeros and ones. The cell reads its record and builds proteins from it: enzymes, which you have already met, haemoglobin, the keratin in hair. In what follows we trace this path: from a sequence of “letters” in DNA to a finished protein.

## Razlaga

**1. The nucleotide, one letter of the record.** DNA (deoxyribonucleic acid) is a long chain of **nucleotides**. Each nucleotide has three parts: the sugar **deoxyribose**, a **phosphate group** and one of four **nitrogenous bases**: adenine (A), thymine (T), guanine (G) or cytosine (C). Sugar and phosphate alternate and form the backbone of the chain. The bases stick out to the side. Their sequence is the information.

*Hitri preizkus:* which part of the nucleotide carries the information? (The base.)

**2. The double helix.** A DNA molecule has two strands, wound into a **double helix**, like a twisted ladder. The rungs of the ladder are base pairs. The bases always pair in the same way: A with T and G with C. Such pairs are called **complementary pairs**. There are two hydrogen bonds between A and T, and three between G and C. Because of the pairing rule, the sequence of one strand exactly determines the other. It also follows that DNA contains as much adenine as thymine and as much guanine as cytosine.

*Hitri preizkus:* one strand reads AGGT. What is the opposite one? (TCCA.)

**3. RNA, the working copy.** RNA (ribonucleic acid) is the other kind of nucleic acid. It differs from DNA in three features:

| Feature | DNA | RNA |
|---|---|---|
| sugar | deoxyribose | ribose |
| bases | A, T, G, C | A, **U**, G, C |
| strands | two | one |

Instead of thymine, RNA has **uracil** (U), which pairs with A. Types of RNA: **messenger** RNA (mRNA) carries the transcript of a gene, **transfer** RNA (tRNA) brings amino acids, and **ribosomal** RNA (rRNA) builds ribosomes.

*Hitri preizkus:* which base does adenine pair with in RNA? (With uracil.)

**4. DNA replication.** When a cell divides, each daughter cell must get the whole record. That is why DNA is **replicated** before division. The enzyme helicase opens the double helix like a zip. Along each old strand, the enzyme **DNA polymerase** adds new nucleotides according to the pairing rule. The result is two identical molecules. Each has one old and one new strand, so we say that replication is **semi-conservative** (half-preserving).

:::premisli
A researcher labels the DNA of bacteria so that both strands “glow”. The DNA then replicates once in an unlabelled medium. A classmate predicts that one new molecule will glow completely and the other not at all. Is he right? How many molecules actually glow, and how?
---
Both, but each only by half: it has one old (glowing) strand and one new (dark) strand. The two old strands never join up again.
:::

**5. The gene and the genetic code.** A **gene** is a section of DNA that carries the instructions for one protein (or for one RNA molecule). Proteins are built from $20$ kinds of amino acids. One base cannot specify one amino acid, since there are only four bases. Two bases in a row give

$$4^2 = 16$$

combinations, which is still too few. Three bases give

$$4^3 = 64$$

combinations, which is enough. A triplet of bases on mRNA that specifies one amino acid is a **codon**. The rule for which codon means which amino acid is the **genetic code**. Since there are more codons than amino acids, most amino acids have several codons; the code is **degenerate**. The codon AUG means methionine and also the beginning (**start**). The codons UAA, UAG and UGA do not mean any amino acid, but the end (**stop**). The code is almost the same in bacteria, plants and humans, so we say that it is **universal**.

*Hitri preizkus:* how many mRNA bases specify a sequence of $10$ amino acids? ($30$, without the stop codon.)

:::premisli
Someone suggests that codons of two bases would be enough if we used absolutely every combination. How many amino acids would be left without a codon, and what else would the cell be missing?
---
Two bases give only $16$ different codons, but there are $20$ amino acids. At least four amino acids would have no codon of their own, and no codon would be left for stop.
:::

**6. Transcription.** DNA stays in the nucleus, but proteins are made in the cytoplasm. So the cell makes a working copy of the gene. At the gene, the enzyme **RNA polymerase** opens the DNA and builds mRNA along one strand, the **template** strand, according to the pairing rule: opposite A it places U, opposite T it places A, opposite G it places C, opposite C it places G. In eukaryotes the mRNA is then processed: sections that carry no instructions (introns) are cut out of it. The mature mRNA travels through the nuclear pores into the cytoplasm.

*Hitri preizkus:* the template strand is TAC. What is on the mRNA? (AUG.)

**7. Translation.** In the cytoplasm a **ribosome** attaches to the mRNA. It reads it codon by codon, from the start codon to a stop codon. Each tRNA has at one end an **anticodon**, three bases that pair with the codon, and at the other the matching amino acid. The ribosome joins neighbouring amino acids with a **peptide bond**. When it reaches a stop codon, the chain of amino acids is released and folds into a protein. Translation uses energy from ATP and from the related molecule GTP.

Check this in the simulation “Transcription and translation” below: start transcription and watch which base is placed on the mRNA opposite adenine. During translation, notice that when the ribosome moves by three bases, the chain grows by one amino acid.

*Hitri preizkus:* where in a eukaryotic cell does translation take place? (In the cytoplasm, on ribosomes.)

**8. Regulation of gene expression.** All the cells of your body have the same DNA. Yet a liver cell makes different proteins from a muscle cell. The reason is that each cell transcribes only some of its genes. A gene that is being transcribed is **expressed** (“switched on”). The cell switches genes on and off mainly at transcription: special proteins bind to the DNA in front of a gene and allow RNA polymerase to transcribe it or prevent it from doing so.

One example is the bacterium *E. coli*. It transcribes the gene for the enzyme that breaks down the milk sugar lactose only when there is lactose in its surroundings, and so does not waste energy. A phone also has many apps installed, but only the ones you need are open.

## Rešeni primeri

### Example 1: proportions of bases

A portable sequencer, a device the size of a phone, finds that a sample of double-stranded DNA contains $22\,\%$ adenine. What are the proportions of thymine, guanine and cytosine?

**Podatki:** proportion of adenine $A = 22\,\%$, the DNA is double-stranded
**Iščemo:** the proportions $T$, $G$ and $C$

:::formula
The pairing rule (the equations for double-stranded DNA): $A = T$ and $G = C$, together $A + T + G + C = 100\,\%$.
:::

**Rešitev:**

1. Every A is paired with a T, so there is just as much thymine: $T = 22\,\%$.
2. This leaves $100\,\% - 2 \cdot 22\,\% = 56\,\%$ for G and C together.
3. G and C are in pairs, so they share the remainder equally: $G = C = 56\,\% / 2 = 28\,\%$.
4. Answer: the sample contains $22\,\%$ thymine, $28\,\%$ guanine and $28\,\%$ cytosine.

### Example 2: from a gene to a chain of amino acids

A section of the DNA template strand reads TAC CAA GTT ACT. From the genetic code table you need: AUG = methionine, GUU = valine, CAA = glutamine, UGA = stop. Write down the mRNA, the tRNA anticodons and the sequence of amino acids.

**Podatki:** template strand TAC CAA GTT ACT; codons AUG, GUU, CAA, UGA from the table
**Iščemo:** mRNA, anticodons and amino acids

:::formula
Transcription: U goes opposite A, A opposite T, C opposite G, G opposite C. The anticodon is complementary to the codon. You translate the codon using the table.
:::

**Rešitev:**

1. Transcription, base by base: TAC → AUG, CAA → GUU, GTT → CAA, ACT → UGA. mRNA: AUG GUU CAA UGA. Opposite A we always write U, because RNA has no thymine.
2. The anticodons are complementary to the codons: UAC, CAA, GUU. There is no tRNA for UGA, because it is a stop codon.
3. Translation using the table: AUG = methionine (start), GUU = valine, CAA = glutamine, UGA = stop.
4. Answer: the mRNA is AUG GUU CAA UGA, and the chain methionine–valine–glutamine is made.

### Example 3: a genome in a phone's memory

The human genome (one set of chromosomes) has about $3.2 \cdot 10^9$ base pairs. How much space would it take up as a computer file if we write each base with two bits ($00$ = A, $01$ = C, $10$ = G, $11$ = T)? Would it fit on a phone with $128\,\text{GB}$ of memory?

**Podatki:** $n = 3.2 \cdot 10^9$ base pairs, $2$ bits per base, $1\,\text{byte} = 8\,\text{bits}$, $1\,\text{GB} = 10^9\,\text{bytes}$, memory $128\,\text{GB}$
**Iščemo:** the size of the record $z$ and how many genomes fit on the phone

:::formula
$b = 2 \cdot n$ (bits), then $z = \dfrac{b}{8}$ (bytes)
:::

**Rešitev:**

1. We need to store only one strand. The other is exactly determined by the pairing rule, so it is redundant.
2. Each base needs $2$ bits, because $2$ bits give exactly $4$ combinations: $b = 2 \cdot 3.2 \cdot 10^9 = 6.4 \cdot 10^9$ bits.
3. Convert to bytes and compare with the phone. Work it out yourself, then check.

:::premisli
How many bytes is that, and how many times would the genome fit on a phone with $128\,\text{GB}$?
---
$z = 6.4 \cdot 10^9 / 8 = 8 \cdot 10^8$ bytes, which is $800\,\text{MB}$ or $0.8\,\text{GB}$. You could store it on the phone $128 / 0.8 = 160$ times. So the complete record for a human is smaller than a longer film in high definition.
:::

## Pogoste napake

- **T in mRNA.** In transcription some students write T opposite A. RNA has no thymine; it has uracil. Opposite an A in DNA there is always a U on the mRNA.
- **One base, one amino acid.** Anyone who thinks this expects $100$ bases for $100$ amino acids. An amino acid is specified by a codon of three bases, so there are three times as many bases, plus the stop codon.
- **Translation in the nucleus.** Since DNA is in the nucleus, it seems that proteins are made there too. Only transcription takes place in the nucleus. Translation takes place on ribosomes in the cytoplasm, which the mRNA reaches through the nuclear pores.
- **Codon and anticodon swapped.** The codon is on the mRNA, the anticodon on the tRNA. They are complementary, so the anticodon for the codon AUG is UAC, not AUG.
- **Different cells, different genes.** A muscle cell and a liver cell do not have different DNA. They have the same genes but express different ones.

## Povzetek

- DNA is a double helix made of nucleotides (deoxyribose, phosphate, base A, T, G or C); the bases pair A–T and G–C.
- RNA is single-stranded and has ribose, and uracil instead of thymine; mRNA, tRNA and rRNA have different roles.
- Before cell division, DNA is replicated semi-conservatively: each new molecule has one old and one new strand.
- A gene is a section of DNA with the instructions for a protein. A codon is three mRNA bases ($4^3 = 64$ codons for $20$ amino acids); AUG is start; UAA, UAG, UGA are stop. The code is degenerate and universal.
- Transcription: in the nucleus, RNA polymerase builds mRNA along the DNA template strand. Translation: in the cytoplasm, a ribosome reads the codons, and tRNAs with anticodons bring amino acids.
- All the cells of the body have the same DNA, but each expresses only some of the genes; expression is regulated mainly at transcription.

## Drugače: Na sliki

Information flows in one direction: DNA → mRNA → protein.

:::risba skica
opis: A cell with the nucleus on the left and the cytoplasm on the right. The DNA is in the nucleus, and the arrow “transcription” leads to mRNA. An arrow goes through a nuclear pore into the cytoplasm to a ribosome. The arrow “translation” leads from the ribosome to a chain of amino acids.
območje: 0; 0 .. 10; 5
enota: 30
pravokotnik: 0,3; 0,5 .. 4,5; 4,5 | modra
napis: 2,4; 4,1 | nucleus | sredina
napis: 1,3; 3 | DNA | sredina | debelo
puščica: 1,7; 3 -> 3,1; 3 | transcription | nad
napis: 3,6; 3 | mRNA | sredina | debelo
puščica: 3,6; 2,6 -> 5,6; 1,6 | through the pore | pod
napis: 7,5; 4,1 | cytoplasm | sredina
krog: 6,2; 1,6 | 0,5 | oranžna
napis: 6,2; 0,7 | ribosome | pod
puščica: 6,8; 1,6 -> 8,2; 2,8 | translation | desno
napis: 8,7; 3,3 | protein | sredina | debelo
:::

The nucleus is a library whose books you may not take out. Transcription is a photocopy of one page (a gene), which goes out through a pore. A ribosome reads it three letters at a time and adds the right building block for each triplet.

## Drugače: Bolj natančno

Each DNA strand has a direction. The ends are called $5'$ and $3'$ (after the carbon atoms of deoxyribose). The strands in the double helix are **antiparallel**: one runs from $5'$ to $3'$, the other the opposite way. Polymerases add nucleotides only to the $3'$ end, so during replication one new strand is built continuously and the other in short fragments, which are joined by the enzyme ligase.

A eukaryotic gene has **exons**, which remain in the mature mRNA, and **introns**, which are cut out. One mRNA is translated by several ribosomes at the same time.

Prokaryotes have no nucleus, so transcription and translation take place at the same time in the cytoplasm. They often have the genes of one metabolic pathway next to each other, with a single switch in front of them: an **operon**, for example the lactose (*lac*) operon in *E. coli*.

## Preveri se

? Which line correctly describes RNA?
- deoxyribose; bases A, T, G, C; two strands
~ This describes DNA. RNA has ribose, uracil and one strand.
+ ribose; bases A, U, G, C; one strand
- ribose; bases A, T, G, C; two strands
~ Ribose is correct, but RNA has uracil rather than thymine, and it is single-stranded.
- deoxyribose; bases A, U, G, C; one strand
~ Uracil and one strand are correct, but the sugar is not: RNA contains ribose.
> RNA has ribose, uracil (U) instead of thymine, and is a single strand.

? A protein has $300$ amino acids. How many nucleotides are there in the part of the mRNA from the start codon up to and including the stop codon?
- $300$
~ This would be true if one base specified one amino acid. An amino acid is specified by a codon of three bases.
- $600$
~ This would be the case for codons of two bases, which give only $16$ combinations, too few for $20$ amino acids.
+ $903$
- $100$
~ You divided the number of amino acids by three instead of multiplying. Each amino acid needs three bases.
> $300 \cdot 3 = 900$ nucleotides for the amino acids (the first is methionine from the start codon) and another $3$ for the stop codon, $903$ in total.

? Why does a muscle cell make different proteins from a liver cell, although both are from the same person?
- Because a muscle cell has different genes from a liver cell.
~ All body cells have the same DNA. The difference is not in the genes but in which ones are transcribed.
+ Because each cell transcribes only some of the genes; different ones are switched on in each.
- Because in a muscle cell mRNA is translated in the nucleus, and in a liver cell in the cytoplasm.
~ In both cells translation takes place on ribosomes in the cytoplasm.
- Because the genetic code is read differently in different cells.
~ The code is the same in all the cells of the body and almost the same in all organisms. The same codon means the same amino acid in a muscle cell and in a liver cell.
> This is the regulation of gene expression: the cells have the same DNA, but each expresses only the genes it needs.

? The anticodon on a tRNA is UAC. What is the corresponding triplet on the DNA template strand?
- AUG
~ AUG is the codon on the mRNA. DNA has no uracil.
- ATG
~ ATG is on the non-template strand, which is complementary to the template strand. The template strand is complementary to the mRNA.
+ TAC
- UAC
~ The sequence is right, but DNA has no uracil; it has T instead of U.
> The anticodon UAC pairs with the codon AUG. The codon AUG is made by transcribing the template triplet TAC. The anticodon and the template strand differ only in U and T.

? The human gene for insulin is inserted into bacteria, and the bacteria make human insulin. What does this show?
+ The genetic code is universal: the bacterium reads human codons just as a human cell does.
- Bacteria already have a gene for insulin of their own.
~ Bacteria do not have the gene for human insulin; that is why it was inserted.
- Insulin replicates in the bacterium like DNA.
~ It is DNA that replicates, not a protein. Insulin is made by transcription and translation of the inserted gene.
- Bacteria make proteins in the nucleus, just as humans do.
~ Bacteria have no nucleus, and in humans too translation takes place not in the nucleus but in the cytoplasm.
> Since the same codons mean the same amino acids in all organisms, the bacterium builds the same protein from the human gene. This is how insulin for treating diabetes is made today.

<<RACUN
vrednost: 100-2*22 | 56
vrednost: (100-2*22)/2 | 28
vrednost: 4^2 | 16
vrednost: 4^3 | 64
vrednost: 2*3.2*10^9 | 6.4*10^9
vrednost: 6.4*10^9/8 | 8*10^8
vrednost: 128/0.8 | 160
vrednost: 300*3+3 | 903
vrednost: 10*3 | 30
>>

:::simboli
A | proportion of adenine in DNA | A = T | \% | applies to double-stranded DNA
T | proportion of thymine in DNA | T = A | \% |
G | proportion of guanine in DNA | G = C | \% |
C | proportion of cytosine in DNA | C = G | \% |
n | number of base pairs in the genome | | – |
b | number of bits in the record | b = 2 \cdot n | bit | two bits per base
z | size of the record in bytes | z = \dfrac{b}{8} | B | $1\,\text{B} = 8$ bits
:::
