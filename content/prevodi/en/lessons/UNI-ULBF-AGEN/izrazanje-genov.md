---
izvirnik: ce662e7a77d8
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When the first version of the human genome was published in 2001, the small number of genes came as a surprise: by today's estimates only about $20\,000$ protein-coding genes, roughly as many as in a tiny worm. Another figure is even more surprising: the sequences that actually determine proteins take up only $1$–$2\,\%$ of the genome. The dystrophin gene is about $2.2$ million base pairs long, but its mature mRNA only about $14\,000$ nucleotides; transcribing this one gene alone takes approximately $16$ hours.

If a gene were simply a “recipe” that is read from beginning to end, we could not make sense of such figures. Gene expression is a multi-stage processing of information: **transcription**, processing of the transcript, and **translation** according to the **genetic code**. Every step can be measured: how many nucleotides, how many codons, how many amino acids and how much energy. These calculations are everyday work in the laboratory, from designing primers to searching for genes in sequences.

## Razlaga

**1. Where the simple picture fails.** “A gene is a stretch of DNA that is read like a text; each gene corresponds to one protein, and mRNA is a copy of the gene.” In eukaryotes every part of this sentence is wrong or incomplete. Only one strand is transcribed, and in the reverse direction; parts are cut out of the transcript; only the middle part of the mRNA is translated, and in triplets; and the same gene can give several proteins. Below we go through this step by step.

**2. The central dogma and the strands of a gene.** Information flows DNA → RNA → protein. A **gene** is a stretch of DNA that is transcribed into a functional RNA (mRNA, tRNA, rRNA and others); in protein-coding genes this mRNA then determines the sequence of amino acids.

The strands of DNA are antiparallel. The **template** (non-coding) strand is the one that RNA polymerase reads; the **coding** strand has the same sequence as the mRNA, except that the mRNA has uracil U instead of T. We write sequences from the $5'$ end to the $3'$ end.

| Strand | Sequence |
|---|---|
| coding | `5'-ATG AAA GCT-3'` |
| template | `3'-TAC TTT CGA-5'` |
| mRNA | `5'-AUG AAA GCU-3'` |

**3. Transcription.** **RNA polymerase** synthesises RNA in the $5' \to 3'$ direction, reading the template strand in the $3' \to 5'$ direction. It does not need a primer (unlike DNA polymerase).

- **Initiation:** the polymerase recognises the **promoter**. In bacteria this consists of the sequences around $-35$ and $-10$ before the start of transcription (recognised by the $\sigma$ subunit); in eukaryotes the general transcription factors first bind to the promoter (e.g. the TATA box).
- **Elongation:** the polymerase unwinds about $15$ base pairs of DNA and adds ribonucleotides complementary to the template; in bacteria about $40$–$80$ nucleotides per second.
- **Termination:** in bacteria a hairpin loop in the RNA or the protein Rho; in eukaryotes the transcript is cleaved after the polyadenylation signal.

Eukaryotes have three nuclear RNA polymerases: I (most rRNA), II (mRNA) and III (tRNA, 5S rRNA).

**4. Processing of eukaryotic pre-mRNA.** In the nucleus the transcript of a gene (pre-mRNA) is turned into mature mRNA:

- a **cap** (7-methylguanosine) is added to the $5'$ end; it protects against degradation and helps the ribosome find the mRNA;
- a **poly(A) tail** of approximately $200$ adenine nucleotides is added to the $3'$ end;
- **splicing**: the spliceosome removes the **introns** (which usually begin with GU and end with AG), and the **exons** are joined together.

Mature mRNA has three parts: the **5'-UTR** (untranslated region), the **coding sequence** from the start codon AUG to the stop codon, and the **3'-UTR**. In **alternative splicing** different exons are cut out of the transcript of the same gene, so different proteins are produced; in humans this is the case for most genes with several exons. In bacteria there are practically no introns in protein-coding genes and there is no nuclear envelope, so translation begins while transcription is still in progress.

**5. The genetic code.** A **codon** is a triplet of nucleotides in mRNA that specifies one amino acid or the end.

**Properties of the genetic code.**

- **Triplet:** $4^3 = 64$ codons; $61$ specify amino acids and $3$ (UAA, UAG, UGA) are **stop** codons.
- **Start:** AUG specifies methionine and marks the beginning of the reading frame.
- **Unambiguous:** each codon specifies exactly one amino acid.
- **Degenerate:** most amino acids have several codons (leucine, serine and arginine $6$ each, methionine and tryptophan $1$ each); synonymous codons usually differ in the third position.
- **Non-overlapping and without punctuation:** codons are read one after another from AUG onwards, and each nucleotide belongs to one codon.
- **Almost universal:** the same in bacteria, plants and animals, with rare exceptions (mitochondria).

The **reading frame** determines where the first triplet begins. The same sequence has three reading frames on each strand. The insertion or deletion of one nucleotide shifts the frame for all subsequent codons (a **frameshift**).

:::premisli
Why can the code not be a doublet code (two nucleotides per amino acid)? What does the difference between $64$ codons and $21$ meanings ($20$ amino acids and stop) tell us?
---
There are only $4^2 = 16$ doublets, which is fewer than $20$ amino acids. There are $64$ triplets, more than the $21$ needed, so the code is degenerate. The surplus is not wasted: thanks to it many point mutations in the third position do not change the protein.
:::

**6. Translation.** Translation takes place on the **ribosome** (bacteria $70\mathrm{S}$, made of the subunits $30\mathrm{S}$ and $50\mathrm{S}$; eukaryotes $80\mathrm{S}$, made of $40\mathrm{S}$ and $60\mathrm{S}$). A **tRNA** has an **anticodon** on one side, which pairs with the codon in an antiparallel way, and an attached amino acid on the other. The correct amino acid is attached to the tRNA by an **aminoacyl-tRNA synthetase**: there is usually one for each amino acid, so it is the synthetases that are the “translators” of the code.

- **Initiation:** in bacteria the small subunit binds to the **Shine-Dalgarno sequence** before AUG, and the first tRNA carries formylmethionine. In eukaryotes the small subunit binds to the cap and **scans** the mRNA to the first AUG in a favourable context. The initiator tRNA sits in the P site.
- **Elongation:** an aminoacyl-tRNA enters the **A** site; **peptidyl transferase** (the active site is rRNA, the ribosome is a ribozyme) transfers the growing chain to the amino acid in the A site; the ribosome moves on by one codon, and the empty tRNA passes to the **E** site and leaves. The chain grows from the N-terminus to the C-terminus.
- **Termination:** a stop codon is not recognised by any tRNA but by a **release factor**; the chain is released and the ribosome dissociates.

Energy: attaching an amino acid uses ATP down to AMP (two energy-rich bonds), and each elongation step uses two GTP. Each peptide bond therefore requires about $4$ energy-rich phosphate bonds.

:::premisli
In a coding sequence we substitute one nucleotide in one case and insert one in another. Which change is more likely to destroy the function of the protein, and why?
---
The insertion. A substitution changes at most one codon (and perhaps not the amino acid at all, if it is in the third position). An insertion shifts the reading frame for all subsequent codons: the amino acid sequence after that point is completely different, and sooner or later a premature stop codon appears.
:::

## Rešeni primeri

For the examples use the genetic code table in your textbook; the codons needed are listed in the formula blocks.

### Example 1 (easier)

A section of the template strand of DNA is $3'$-TAC TTT CGA ACC CTG ATT-$5'$. Write down the coding strand, the mRNA and the amino acid sequence.

**Podatki:** template strand $3'$-TAC TTT CGA ACC CTG ATT-$5'$
**Iščemo:** the coding strand, the mRNA, the amino acid sequence

:::formula
Pairs A–T (in RNA A–U) and G–C; mRNA is antiparallel to the template. Codons: AUG Met, AAA Lys, GCU Ala, UGG Trp, GAC Asp, UAA stop.
:::

**Rešitev:**

1. The mRNA is complementary to the template and antiparallel: $5'$-AUG AAA GCU UGG GAC UAA-$3'$.
2. The coding strand has the same sequence with T: $5'$-ATG AAA GCT TGG GAC TAA-$3'$.
3. Translation from AUG in triplets: AUG Met, AAA Lys, GCU Ala, UGG Trp, GAC Asp, UAA stop.
4. Answer: the peptide is Met–Lys–Ala–Trp–Asp (five amino acids; the stop codon does not add an amino acid).

### Example 2

A eukaryotic gene is $12\,000$ base pairs long from the start to the end of transcription. The mature mRNA without the poly(A) tail has $1500$ nucleotides, of which $60$ are in the 5'-UTR and $240$ in the 3'-UTR. How many amino acids does the protein have, and what is its approximate molecular mass (on average $110\,\mathrm{Da}$ per amino acid)? How long does transcription take at a rate of $40$ nucleotides per second, and translation at $5$ amino acids per second?

**Podatki:** gene length $12\,000\,\mathrm{bp}$; mature mRNA $1500\,\mathrm{nt}$; 5'-UTR $60\,\mathrm{nt}$; 3'-UTR $240\,\mathrm{nt}$; $110\,\mathrm{Da}$ per amino acid; transcription $40\,\mathrm{nt/s}$; translation $5$ amino acids per second
**Iščemo:** the number of amino acids, the molecular mass, the times for transcription and translation

:::formula
coding sequence $= L_\mathrm{mRNA} - L_5 - L_3$; codons $= \frac{\text{coding}}{3}$; amino acids $=$ codons $- 1$ (stop)
:::

**Rešitev:**

1. Coding sequence: $1500 - 60 - 240 = 1200\,\mathrm{nt}$, including the stop codon.
2. There are $\frac{1200}{3} = 400$ codons; there are $400 - 1 = 399$ amino acids.
3. Molecular mass: $399 \cdot 110 = 43\,890\,\mathrm{Da}$, approximately $44\,\mathrm{kDa}$.
4. Transcription covers the whole gene, including the introns: $\frac{12\,000}{40} = 300\,\mathrm{s}$, that is $5$ minutes.
5. Translation: $\frac{399}{5} = 79.8\,\mathrm{s}$, about $80$ seconds.
6. Introns altogether: $12\,000 - 1500 = 10\,500\,\mathrm{nt}$, so $87.5\,\%$ of the transcript is cut out.
7. Answer: the protein has $399$ amino acids and about $44\,\mathrm{kDa}$; transcription takes about $5$ minutes, translation about $80$ seconds. Most of the transcription time is spent on introns.

### Example 3 (harder)

A mature mRNA has at its beginning the sequence $5'$-CUGCC AUG GCU CAA UGG AAA UGC UAA GG-$3'$ (the spaces are only for clarity). (a) Determine the reading frame and the peptide. (b) Predict the effect of these mutations: (i) GCU → GCC; (ii) C in CAA → U; (iii) G in the third position of UGG → U; (iv) insertion of G immediately after AUG. Classify them as silent, missense, nonsense or frameshift. (c) The sequence contains two more AUGs (in “CAA UGG” and “AAA UGC”). Why does the ribosome not start there?

**Podatki:** mRNA $5'$-CUGCC AUG GCU CAA UGG AAA UGC UAA GG-$3'$; mutations (i)–(iv)
**Iščemo:** the peptide, the type and effect of each mutation, the reason for the choice of AUG

:::formula
Codons: GCU and GCC Ala, CAA Gln, UAA stop, UGG Trp, UGU Cys, AAA Lys, UGC Cys, GGC Gly, UCA Ser, GAA Glu, CUA Leu, AGG Arg.
:::

**Rešitev:**

1. (a) The first AUG comes after CUGCC; from there in triplets: AUG Met, GCU Ala, CAA Gln, UGG Trp, AAA Lys, UGC Cys, UAA stop.
2. Peptide: Met–Ala–Gln–Trp–Lys–Cys (six amino acids).
3. (b)(i) GCC is also Ala: a **silent** mutation, the peptide is the same.
4. (ii) CAA → UAA: the third codon becomes a stop codon, a **nonsense** mutation; the peptide ends with Met–Ala.
5. (iii) UGG → UGU: Trp → Cys, a **missense** mutation (one amino acid is different).
6. (iv) New frame: AUG GGC UCA AUG GAA AUG CUA AGG …: Met–Gly–Ser–Met–Glu–Met–Leu–Arg …; the original stop UAA is no longer in frame, and reading continues to the first stop codon in the new frame. A **frameshift**: everything after the insertion site is different.
7. (c) The internal AUGs (the second and third, CA**AUG**G and AA**AUG**C) lie in a different reading frame, shifted by one nucleotide; that is why they became Met in (iv). A eukaryotic ribosome scans from the cap and starts at the first suitable AUG; from there the frame is fixed.
8. Answer: peptide Met–Ala–Gln–Trp–Lys–Cys; (i) silent, (ii) nonsense (Met–Ala), (iii) missense (Trp → Cys), (iv) frameshift, the most severe consequence. The internal AUGs are out of frame and are not used.

### Example 4 – now it's your turn

How many different mRNA sequences (from AUG up to and including the stop codon) encode the peptide Met–Lys–Phe–Gly?

**Podatki:** peptide Met–Lys–Phe–Gly; number of codons: Met $1$, Lys $2$, Phe $2$, Gly $4$, stop $3$
**Iščemo:** the number of possible coding sequences of the mRNA

:::formula
Independent choices multiply: number $=$ product of the numbers of codons for each position.
:::

**Rešitev:**

1. For each position the choice of codon is independent of the others.
2. Multiply the numbers of codons for all five positions (four amino acids and stop).

:::premisli
How many sequences are there?
---
$1 \cdot 2 \cdot 2 \cdot 4 \cdot 3 = 48$. This is why we cannot uniquely reconstruct the gene from the sequence of a protein; conversely, an mRNA in a given reading frame uniquely determines the amino acid sequence (the code is unambiguous).
:::

## Pogoste napake

- **mRNA is identical to the template strand.** mRNA is complementary to the template strand and has the sequence of the **coding** strand (with U). When transcribing from the template, do not forget to reverse the direction so that you write $5' \to 3'$.
- **Translating from the beginning of the mRNA.** Codons are counted from AUG, not from the $5'$ end. The part before AUG (5'-UTR) and the part after the stop codon (3'-UTR) are not translated.
- **The stop codon as an amino acid.** $400$ codons give $399$ amino acids. A stop codon is not recognised by a tRNA but by a release factor.
- **Introns are translated.** The length of the gene is not the length of the mRNA. The protein is determined only by exons, and not even by all of them (UTR).
- **“One mutation, one changed amino acid.”** A substitution in the third position is often silent, a nonsense mutation shortens the protein, and an insertion or deletion shifts the frame for all subsequent codons.
- **One gene, one protein.** Alternative splicing produces different mRNAs and proteins from the same gene.

## Povzetek

- DNA → RNA → protein; RNA polymerase reads the template strand $3' \to 5'$ and synthesises RNA $5' \to 3'$; mRNA has the sequence of the coding strand with U.
- Transcription: promoter, initiation, elongation, termination; eukaryotes have three nuclear RNA polymerases.
- Processing of pre-mRNA: cap at $5'$, poly(A) tail at $3'$, removal of introns; alternative splicing.
- Genetic code: triplet, $64$ codons, $61$ sense codons, $3$ stop codons, AUG start; unambiguous, degenerate, non-overlapping, almost universal.
- Translation: ribosome, tRNA with an anticodon, aminoacyl-tRNA synthetases; A, P and E sites; about $4$ energy-rich bonds per peptide bond.
- The number of amino acids is (coding nucleotides $\div 3$) $- 1$.

## Za izpit

You need to be able to state:

- the definitions of a gene, the template and coding strands, a codon and a reading frame,
- the course of transcription in bacteria and the differences in eukaryotes,
- the three steps of pre-mRNA processing and the importance of alternative splicing,
- the properties of the genetic code, with an explanation of why it is a triplet code and degenerate,
- the course of translation (initiation, elongation with the A, P and E sites, termination) and the differences between bacteria and eukaryotes,
- the types of point mutation and their effect on the protein.

### Task 1

A eukaryotic gene has three exons: exon 1 has $210\,\mathrm{nt}$, of which the first $50$ are in the 5'-UTR; exon 2 has $145\,\mathrm{nt}$; in exon 3 the first $301\,\mathrm{nt}$ are coding (including the stop codon) and the rest is 3'-UTR. (a) How many amino acids does the protein from the mRNA with all three exons have? (b) In a certain tissue exon 2 is cut out together with the introns. Explain whether the frame for exon 3 stays the same. (c) What would happen on skipping exon 2 if exon 2 had $144$ nucleotides instead of $145$ and the coding part of exon 3 had $302$ (again with the stop codon at the end)?

**Rešitev:**

1. (a) Coding part: $(210 - 50) + 145 + 301 = 606\,\mathrm{nt}$.
2. There are $\frac{606}{3} = 202$ codons and $201$ amino acids.
3. (b) Without exon 2, $145$ nucleotides are missing. Since $145 = 3 \cdot 48 + 1$, the remainder on division by $3$ is not zero.
4. Exon 3 is therefore read in a shifted frame: from the junction of exons 1 and 3 onwards the codons are different, and the original stop codon is not in frame. Only the first $53$ or so amino acids of the protein, from exon 1, are the same ($160 = 3 \cdot 53 + 1$), followed by a different sequence up to a chance stop codon.
5. (c) The whole mRNA then has $160 + 144 + 302 = 606\,\mathrm{nt}$, again for $201$ amino acids. Since $144 = 3 \cdot 48$, skipping exon 2 preserves the frame: $160 + 302 = 462\,\mathrm{nt}$ remain, that is $154$ codons and $153$ amino acids, $48$ fewer. The C-terminus is the same; only the amino acid at the junction of exons 1 and 3 may change (the codon at the junction consists of one nucleotide from exon 1 and two nucleotides from exon 3).
6. Answer: (a) $201$ amino acids; (b) skipping an exon of $145\,\mathrm{nt}$ shifts the frame for exon 3, because $145$ is not divisible by $3$; (c) with $144\,\mathrm{nt}$ a shorter protein with a preserved C-terminus would be produced. That is why the lengths of alternatively spliced exons are often multiples of $3$.

### Task 2

Describe translation in bacteria from the binding of the ribosome to the release of the chain, and give three differences in eukaryotes. Then calculate how many energy-rich phosphate bonds a cell uses for elongation and for attaching the amino acids of a protein with $400$ amino acids.

**Rešitev:**

1. Initiation: the small subunit $30\mathrm{S}$ pairs through its rRNA with the Shine-Dalgarno sequence; the initiator tRNA with formylmethionine pairs with AUG in the P site; the large subunit $50\mathrm{S}$ joins (GTP is used).
2. Elongation: an aminoacyl-tRNA with the matching anticodon enters the A site; peptidyl transferase (rRNA of the large subunit) makes the peptide bond and transfers the chain to the tRNA in the A site.
3. Translocation: the ribosome moves one codon in the $3'$ direction; the tRNA with the chain is in P, the empty one in E, from which it leaves; the A site is free for the next codon.
4. Termination: when a stop codon is in the A site, a release factor binds; the chain is released by hydrolysis and the ribosome dissociates into its subunits.
5. Differences in eukaryotes: the ribosome is $80\mathrm{S}$; the small subunit binds to the cap and scans to AUG (there is no Shine-Dalgarno sequence); the first amino acid is methionine, not formylmethionine; translation is separated from transcription (nucleus, cytoplasm).
6. Energy: each amino acid is attached by a synthetase using ATP down to AMP, which is $2$ bonds: $400 \cdot 2 = 800$.
7. Elongation: $399$ peptide bonds at $2$ GTP each: $399 \cdot 2 = 798$.
8. Answer: altogether about $800 + 798 = 1598$ energy-rich bonds (initiation and termination add a few more). Protein synthesis is therefore one of the largest consumers of energy in the cell.

## Drugače: Uporaba v stroki

- **Bioinformatics.** Programs search for genes by looking in all six reading frames (three on each strand) for long open reading frames from AUG to a stop codon. A random sequence has a stop codon on average every $\frac{64}{3} \approx 21$ codons, so a frame with hundreds of codons without a stop is almost certainly a gene.
- **Biotechnology.** To produce human proteins in bacteria (e.g. insulin), cDNA without introns is used, since bacteria do not splice. Because organisms use synonymous codons with different frequencies, the sequence is “optimised” to codons that the host translates quickly.
- **Medicine.** The antibiotics streptomycin, tetracycline and chloramphenicol inhibit the bacterial ribosome $70\mathrm{S}$, but the human $80\mathrm{S}$ one much less. mRNA vaccines contain a cap, a 5'-UTR, a coding sequence, a 3'-UTR and a poly(A) tail, just like natural mRNA.
- **Measuring expression.** RT-qPCR and RNA sequencing are used to measure how much mRNA of a particular gene there is in a tissue; different isoforms from alternative splicing are distinguished by their exon junctions.

## Drugače: Korak za korakom s številkami

From gene to protein in Example 2, the numbers in order:

1. DNA of the gene: $12\,000\,\mathrm{bp}$.
2. Pre-mRNA: $12\,000\,\mathrm{nt}$ (everything is transcribed, including the introns).
3. After splicing: $1500\,\mathrm{nt}$ ($10\,500\,\mathrm{nt}$ are cut out).
4. With the poly(A) tail added: about $1700\,\mathrm{nt}$.
5. Translated part: $1200\,\mathrm{nt} = 400$ codons.
6. Protein: $399$ amino acids, about $44\,\mathrm{kDa}$.
7. Energy: about $4 \cdot 399 \approx 1600$ energy-rich bonds.

The sequence gets shorter along the way (the exception is the added tail, which carries no protein-coding information), except at the last step, where a sequence of nucleotides is turned into a sequence of a different kind of building block.

## Drugače: Bolj natančno

**Wobble pairing.** The third position of the codon pairs more loosely with the anticodon: G in the anticodon pairs with U or C, inosine (I) with U, C or A. A cell therefore needs fewer tRNAs for the $61$ codons (bacteria slightly more than $40$).

**Exceptions to the genetic code.** In vertebrate mitochondria UGA means tryptophan, while AGA and AGG are stop codons. In a special context (the SECIS loop) UGA can specify selenocysteine, the “21st amino acid”, and in some archaea UAG specifies pyrrolysine.

**Processing and quality control.** Protein complexes remain at the exon junctions; if the ribosome meets a stop codon before such a junction, the mRNA is degraded by **nonsense-mediated decay** (NMD). In this way the cell gets rid of mRNAs with premature stop codons. The regulation of expression (operons, transcription factors) is the next topic.

## Preveri se

? In a database a researcher finds the sequence $5'$-ATGGCC…-$3'$, which is the same as the mRNA sequence (with T instead of U). Which strand of DNA is this?
- the template strand
~ The template strand is complementary to the mRNA; the mRNA would be $5'$-…GGCCAU-$3'$.
+ the coding strand
- an anticodon
~ An anticodon is a triplet on a tRNA, not a strand of DNA.
- an intron
~ An intron is cut out of the mRNA, so it does not contain the sequence of the mature mRNA.
> The coding strand has the same sequence as the mRNA, only with T instead of U; that is why databases usually list this strand.

? Put the events in the expression of a eukaryotic gene in chronological order.
- translation, removal of introns, transcription, export from the nucleus
~ Translation comes last; there is no splicing in the cytoplasm.
+ transcription and addition of the cap, removal of introns and polyadenylation, export from the nucleus, translation
- transcription, translation, removal of introns, export from the nucleus
~ In bacteria these are partly simultaneous, but in eukaryotes the mRNA is processed in the nucleus before translation.
- export from the nucleus, transcription, removal of introns, translation
~ DNA does not leave the nucleus; it is the mature mRNA that is exported.
> The cap is added during transcription, then the introns are cut out and the tail is added, the mature mRNA passes through the nuclear pores, and translation takes place in the cytoplasm.

? What happens if three consecutive nucleotides that form one codon are deleted from the coding sequence in the middle of a gene?
- The frame shifts for all subsequent codons.
~ A shift is caused by deleting a number of nucleotides that is not divisible by $3$.
+ The protein loses one amino acid, and the rest of the sequence stays the same.
- A stop codon arises and the protein is cut short.
~ Deleting a whole codon preserves the frame; a stop arises only if the junction happens to create one.
- Nothing, because the code is degenerate.
~ Degeneracy means several codons for the same amino acid, not that a codon may be missing.
> Deleting $3$ nucleotides removes one codon and preserves the reading frame (this is the case in the most common mutation in cystic fibrosis, the deletion of phenylalanine 508).

? A mature mRNA has $2100$ nucleotides; the 5'-UTR is $90$ and the 3'-UTR $510$ nucleotides long. How many amino acids does the protein have?
- $700$
~ This is $\frac{2100}{3}$: the UTRs have been counted in.
- $500$
~ This is the number of codons; the stop codon does not add an amino acid.
+ $499$
- $1500$
~ This is the number of coding nucleotides, not of amino acids.
> There are $2100 - 90 - 510 = 1500$ coding nucleotides, which is $500$ codons, one of them a stop: $499$ amino acids.

? How many different coding sequences (without the stop codon) are there for the peptide Trp–Leu–Ser?
- $13$
~ This is the sum $1 + 6 + 6$; choices are multiplied, not added.
+ $36$
- $3$
~ Only one codon per amino acid has been counted; leucine and serine have $6$ codons each.
- $64$
~ $64$ is the number of all codons, not of the sequences for this peptide.
> Tryptophan has $1$ codon, leucine and serine $6$ each: $1 \cdot 6 \cdot 6 = 36$.

:::simboli
L_\mathrm{mRNA} | length of the mature mRNA without the poly(A) tail | | nt
L_5 | length of the 5'-UTR | | nt
L_3 | length of the 3'-UTR | | nt
:::
