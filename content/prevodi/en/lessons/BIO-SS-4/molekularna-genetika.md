---
izvirnik: 5909b1e92951
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First a puzzle. A phone records every photo and message with just two symbols, $0$ and $1$; each such symbol is one **bit**. Two bits give $4$ combinations (00, 01, 10, 11), eight bits as many as $256$.

DNA has four symbols: nucleotides with the bases A, T, G and C. Proteins are built from $20$ different amino acids. **How many nucleotides must a “word” in DNA have for every amino acid to get its own word?** Try to answer before you read on.

The puzzle is not just a game: researchers are already storing data in synthetic DNA, two bits per nucleotide. Along with it you will learn how a cell copies, reads and regulates its record, why one swapped letter causes sickle cell anaemia, and why a bacterium can make human insulin.

## Razlaga

**1. The code is a triplet code.** A word of one nucleotide gives $4$ possibilities, too few for $20$ amino acids. A word of two nucleotides gives $4 \cdot 4 = 16$, still too few. A word of three gives

$$N = 4^3 = 64$$

which is enough. In general: with words of length $n$ made of four symbols we get $N = 4^n$ different words. A triplet of nucleotides on mRNA (the transcript of a gene, see point 3) that specifies one amino acid is called a **codon**.

**Preveri:** How many words would the binary alphabet of a phone give with three bits? *($2^3 = 8$.)*

**2. Replication at the replication fork.** Before dividing, a cell copies all its DNA. Replication is **semiconservative**: each new molecule has one old and one new strand.

At the origin of replication the strands separate and two **replication forks** form, each moving in its own direction. At a fork the following work together:

- **helicase** separates the strands (breaks the hydrogen bonds between the bases);
- SSB proteins prevent the strands from pairing up again;
- **primase** makes a short RNA primer, because DNA polymerase cannot start from nothing;
- **DNA polymerase** adds nucleotides by the rule A–T, G–C, but *only to the 3′ end* of the growing strand. A new strand therefore always grows in the direction $5' \to 3'$;
- **ligase** joins the pieces into a complete strand.

The two DNA strands are antiparallel. Along one template the new strand grows towards the fork, continuously: this is the **leading strand**. Along the other, the polymerase works away from the fork and starts again whenever the fork has opened enough for a new piece. This **lagging strand** is made in pieces, **Okazaki fragments**. The primers are then replaced by DNA, and ligase joins the pieces.

A bacterium has circular DNA with one origin of replication; a eukaryotic chromosome has hundreds or thousands of them.

:::premisli
Imagine a DNA polymerase that could add nucleotides to both ends of a strand. Would Okazaki fragments still form? Explain.
---
No, both strands would grow continuously towards the fork. Fragments form because the template strands are antiparallel and the polymerase adds nucleotides only to the 3′ end. Along one template the direction $5' \to 3'$ points towards the fork, along the other away from it. There the polymerase can build only in short pieces, each time the fork opens further.
:::

**3. Transcription and types of RNA.** In **transcription** RNA polymerase reads the template strand of a gene and assembles a complementary RNA. RNA is single-stranded and has ribose and uracil (U) instead of thymine.

| Type of RNA | Task | Where it works |
|---|---|---|
| mRNA (messenger) | carries the gene's record to the ribosome | ribosome in the cytoplasm |
| tRNA (transfer) | brings an amino acid; pairs with the codon through its anticodon | ribosome |
| rRNA (ribosomal) | builds the ribosome and joins amino acids | ribosome |
| snRNA, miRNA (small RNAs) | splicing out introns; silencing mRNA | nucleus; cytoplasm |

**Preveri:** Which RNA has an anticodon? *(tRNA.)*

**4. The universal genetic code.** The ribosome reads mRNA from the start codon **AUG** (the amino acid methionine) onwards, three nucleotides at a time, with no gaps and no overlaps. Of the $64$ codons, $61$ specify amino acids, and three (UAA, UAG, UGA) are **stop codons**, which end translation. The code is:

- **degenerate**: most amino acids have several codons, which often differ only in the third nucleotide (CCU, CCC, CCA and CCG are all proline);
- **unambiguous**: one codon always means the same amino acid;
- **universal**: bacteria, plants and humans read codons in the same way (rare exceptions occur in mitochondria).

Because the code is universal, we can insert the gene for human insulin into a bacterium, and it makes genuine human insulin.

**Preveri:** How many codons specify amino acids? *($64 - 3 = 61$.)*

**5. Mutations and proteins.** A **mutation** is a permanent change in the DNA sequence. What it does to the protein depends on its type:

- **substitution of one nucleotide**:
  - *silent mutation*: the new codon means the same amino acid (because the code is degenerate), and the protein stays the same;
  - *missense mutation*: a different amino acid results. In sickle cell anaemia the codon GAG in the mRNA for β-globin becomes GUG (valine instead of glutamic acid), haemoglobin clumps into fibres and the red blood cell becomes sickle-shaped;
  - *nonsense mutation*: a stop codon results, and the protein is too short and usually does not work;
- **insertion or deletion of nucleotides** (if their number is not a multiple of three) causes a **frameshift**: all codons after the site of the mutation are read differently.

In the simulation below (“Genetic code and mutations”) enter the template TACGGAAATCCGATT and press “Replace one base”, then “Insert a base”. Notice that a substitution changes at most one amino acid or brings a stop, while an insertion changes everything after it.

:::premisli
What happens to the protein if three consecutive nucleotides are inserted into a gene instead of one? Make a prediction.
---
The reading frame does not shift. The protein gets one extra amino acid (one more may change at the site of the insertion), and beyond that the sequence is the same. The consequence is usually milder, unless a stop codon results.
:::

**6. The operon in prokaryotes.** A bacterium does not make all its proteins all the time. In *E. coli* the three genes for using lactose are in the **lac operon**: they lie one after another and share a **promoter** (the site where RNA polymerase binds) and an **operator** (a switch just after the promoter).

- When there is no lactose, a **repressor** (a protein encoded by a separate regulatory gene) binds to the operator. RNA polymerase cannot get past, and the genes are switched off.
- When lactose enters the cell, some of it is converted into allolactose, which binds to the repressor. The repressor changes shape and falls off the operator. RNA polymerase transcribes all three genes into one mRNA.

Such an operon is **inducible**: it is switched on by the substance that the cell breaks down. The trp operon (genes for making the amino acid tryptophan) is **repressible**: when there is enough tryptophan, it helps the repressor to settle on the operator.

**Preveri:** Are the lac genes transcribed when there is no lactose? *(No, the repressor is sitting on the operator.)*

**7. Gene regulation in eukaryotes.** All your cells have the same DNA; a neuron and a liver cell express different genes. Eukaryotes regulate this at several levels:

- **chromatin**: DNA is wound around histones. Tightly coiled DNA is not transcribed, loosened DNA is;
- **transcription**: **transcription factors** bind to the promoter and to **enhancers** (distant sites on the DNA) and speed up or inhibit transcription; eukaryotes have almost no operons, and each gene has its own promoter;
- **mRNA processing** in the nucleus: the cap, the poly-A tail and the splicing out of **introns** (sections of a gene that do not code for protein). Through **alternative splicing** one gene gives rise to several proteins;
- **after transcription**: miRNAs silence or break down mRNA.

**Preveri:** Do a skin cell and a muscle cell have different genes? *(No, they only express them differently.)*

## Rešeni primeri

### Example 1 (easier): from DNA to protein

The template strand of a short gene is 3′-TAC GGA AAT CCG ATT-5′. Write down the mRNA and the amino acid sequence.

**Podatki:** template strand of DNA 3′-TAC GGA AAT CCG ATT-5′; part of the codon table: AUG – Met (start), CCU – Pro, UUA – Leu, GGC – Gly, UAA – stop
**Iščemo:** the mRNA and the protein

:::formula
Complementarity rule in transcription: A → U, T → A, G → C, C → G. Translation: from AUG onwards, three nucleotides at a time, up to the stop codon.
:::

**Rešitev:**

1. Transcription, since the mRNA is complementary to the template: 5′-AUG CCU UUA GGC UAA-3′.
2. Translation, codon by codon: AUG – Met, CCU – Pro, UUA – Leu, GGC – Gly, UAA – stop.
3. The stop codon does not specify an amino acid.

Answer: the mRNA is AUG CCU UUA GGC UAA, and the protein Met–Pro–Leu–Gly has $4$ amino acids.

### Example 2: three mutations of the same gene

In the gene from Example 1 one of three mutations of the template occurs: (a) the third triplet AAT becomes AAC; (b) the third triplet AAT becomes ACT; (c) the first G in the second triplet is deleted. How does the protein change?

**Podatki:** original template 3′-TAC GGA AAT CCG ATT-5′; mutations (a), (b), (c) as in the text; part of the codon table: UUG – Leu, CUU – Leu, UGA – stop, UAG – stop and the codons from Example 1
**Iščemo:** the protein for each mutation and the type of mutation

:::formula
Substitution: look up the new codon in the table. Deletion or insertion of one nucleotide: read the codons anew from the site of the mutation onwards.
:::

**Rešitev:**

1. (a) AAC on the template gives UUG on the mRNA, which is again Leu. The protein Met–Pro–Leu–Gly is the same: a **silent mutation**.
2. (b) ACT on the template gives UGA, which is a stop. The protein is only Met–Pro, two amino acids instead of four: a **nonsense mutation**.
3. (c) The new template is TAC GAA ATC CGA TT, the mRNA AUG CUU UAG GCU AA. We read: AUG – Met, CUU – Leu, UAG – stop. The protein is Met–Leu: a **frameshift**.

Answer: (a) the protein does not change, (b) it is shortened to Met–Pro, (c) it becomes Met–Leu, because the reading frame shifts.

### Example 3 (harder): a photo in DNA

A photo from a phone with a size of $2\,\mathrm{MB}$ ($1\,\mathrm{MB} = 10^6$ bytes, $1$ byte $= 8$ bits) is written into a circular DNA molecule, $2$ bits per nucleotide, and introduced into a bacterium. The bacterium replicates it with two forks, each advancing $1000$ nucleotides per second. How many nucleotides do we need, and how long does replication of this molecule take?

**Podatki:** size $B = 2 \cdot 10^6$ bytes, $8$ bits per byte, $2$ bits per nucleotide, $2$ forks, fork speed $v = 1000$ nucleotides/s
**Iščemo:** the length of the record $L$ and the replication time $t$

:::formula
$L = \dfrac{8 \cdot B}{2}$, $t = \dfrac{L}{2v}$ (the two forks share the work)
:::

**Rešitev:**

1. Number of bits: $2 \cdot 10^6 \cdot 8 = 1.6 \cdot 10^7$ bits.
2. Number of nucleotides, since each carries $2$ bits: $L = \dfrac{1.6 \cdot 10^7}{2} = 8 \cdot 10^6$ nucleotides.
3. Each fork replicates half of the molecule, so we divide by $2v$.
4. Your turn: calculate $t$ in seconds and convert it into minutes.

:::premisli
What is $t$?
---
$t = \dfrac{8 \cdot 10^6}{2000} = 4000\,\mathrm{s}$, which is $\dfrac{4000}{60} \approx 67\,\mathrm{min}$. With only one fork it would take twice as long, $8000\,\mathrm{s}$.
:::

## Pogoste napake

- **“DNA polymerase can build in both directions.”** It builds only in the direction $5' \to 3'$, because it adds nucleotides only to the 3′ end. That is why the lagging strand is made in Okazaki fragments, although it too grows $5' \to 3'$.
- **“Every mutation changes the protein.”** Because the code is degenerate, a substitution, especially at the third position of a codon, can be silent. But if a stop codon results, the protein is shortened.
- **“Inserting a nucleotide changes only one amino acid.”** Inserting or deleting one nucleotide shifts the reading frame, so all codons after the site of the mutation change.
- **“Lactose binds to the operator and switches the genes on.”** It is the repressor that binds to the operator. Allolactose binds to the repressor, which falls off, and RNA polymerase transcribes.

## Povzetek

- A codon is three nucleotides of mRNA; $4^3 = 64$ codons: $61$ for amino acids, $3$ stop (UAA, UAG, UGA); AUG is the start codon (Met).
- The genetic code is degenerate, unambiguous and universal; that is why a bacterium can make human insulin.
- Replication is semiconservative: helicase, primase, DNA polymerase (only $5' \to 3'$), ligase. The leading strand continuously, the lagging strand in Okazaki fragments.
- RNA: mRNA (record), tRNA (anticodon, amino acid), rRNA (ribosome), small RNAs.
- Mutations: silent, missense (sickle cell anaemia), nonsense (stop), frameshift (an insertion or deletion that is not a multiple of $3$).
- The lac operon: promoter, operator, repressor; lactose inactivates the repressor and the genes are transcribed (inducible). The trp operon is repressible.
- Eukaryotes regulate expression with chromatin, transcription factors and enhancers, alternative splicing of introns and miRNA.

## Drugače: Na sliki

:::risba skica
opis: A replication fork. On the right is closed DNA being separated by helicase; the fork moves to the right. The upper new strand, the leading strand, grows continuously towards the fork. The lower one, the lagging strand, consists of three short Okazaki fragments that point away from the fork.
območje: 0; 0 .. 10; 6
enota: 30
črta: 6,5; 3,3 -> 10; 3,3 | siva | debelo
črta: 6,5; 2,7 -> 10; 2,7 | siva | debelo
črta: 6,5; 3,3 -> 0,5; 5,3 | siva | debelo
črta: 6,5; 2,7 -> 0,5; 0,7 | siva | debelo
puščica: 0,5; 4,9 -> 5,6; 3,2 | leading | nad | modra
puščica: 5,6; 2,8 -> 4,1; 2,3 | | | oranžna
puščica: 3,8; 2,2 -> 2,3; 1,7 | | | oranžna
puščica: 2; 1,6 -> 0,6; 1,13 | | | oranžna
napis: 3; 0,4 | lagging (fragments) | sredina
napis: 6,7; 3,9 | helicase | desno
puščica: 7,5; 1,6 -> 9,5; 1,6 | direction of the fork | pod
:::

On the right is the parental DNA being separated by helicase. On the left each old strand is already a template for a new one.

- The upper new strand (long arrow) grows towards the fork. When the fork moves, the polymerase simply carries on.
- The lower new strand consists of pieces (short arrows) that grow away from the fork. When the fork opens further, a new piece begins.

All the arrows point in the direction $5' \to 3'$. The strands differ only in whether this direction points towards the fork or away from it.

## Drugače: Bolj natančno

**Speed of replication.** The *E. coli* chromosome has about $4.6 \cdot 10^6$ base pairs. With two forks at $1000$ nucleotides/s each, replication takes

$$t = \frac{4.6 \cdot 10^6}{2 \cdot 1000} = 2300\,\mathrm{s}$$

which is approximately $38\,\mathrm{min}$. Eukaryotic polymerases are slower (about $50$ nucleotides/s) and the human genome is approximately $700$ times larger, so it needs thousands of origins.

**The ends of chromosomes.** At the end of the lagging strand the last primer cannot be replaced, so the chromosome gets shorter at every division. The ends are protected by **telomeres**, which contain no genes.

**The lac operon and glucose.** The lac genes are strongly transcribed only when lactose is present (the repressor falls off) *and* there is little glucose: the CAP–cAMP complex then helps RNA polymerase to attach to the promoter.

## Preveri se

? Which statement about the genetic code is correct?
- Every amino acid has exactly one codon.
~ The code is degenerate: most amino acids have several codons, e.g. proline has four.
+ The same codon means the same amino acid in a bacterium and in a human.
- The codon UAA specifies the amino acid that completes the protein.
~ UAA is a stop codon: it specifies no amino acid, it only ends translation.
> The code is universal (with rare exceptions in mitochondria).

? A protein has $250$ amino acids. What is the minimum number of nucleotides in the section of mRNA from the start codon up to and including the stop codon?
- $250$
~ One nucleotide cannot specify an amino acid; each is specified by a codon of three nucleotides.
- $750$
~ This is enough for $250$ amino acids, but the stop codon at the end is missing.
+ $753$
> $250 \cdot 3 + 3 = 753$: three nucleotides for each amino acid (including the initial Met) and another three for the stop codon.

? A student solves the problem “What happens to the lac operon when a bacterium gets lactose?” like this: (1) lactose binds to the operator; (2) the operator becomes free; (3) RNA polymerase transcribes the lac genes. Where is the mistake?
+ In step 1: lactose binds to the repressor, not to the operator.
- In step 3: RNA polymerase transcribes each gene separately.
~ The genes of an operon share a promoter and are transcribed into one mRNA, so step 3 is correct.
- There is no mistake.
~ The operator is a site on the DNA to which the repressor binds. Lactose does not settle on the operator.
> Allolactose binds to the repressor, which falls off the operator, and RNA polymerase transcribes all three genes.

? How do the leading and lagging strands differ in replication?
- The leading strand grows in the direction $5' \to 3'$, the lagging strand in the direction $3' \to 5'$.
~ DNA polymerase always builds $5' \to 3'$. The only difference is whether this direction points towards the fork or away from it.
+ Both grow $5' \to 3'$; the leading strand continuously towards the fork, the lagging strand in fragments away from the fork.
- The leading strand is built by DNA polymerase, the lagging strand by ligase.
~ Both are built by DNA polymerase; ligase only joins the Okazaki fragments.
> Because the templates are antiparallel, one new strand grows towards the fork (leading), the other in pieces away from it (lagging).

? A genetic test ordered through an app shows a substitution of the codon GAA by GAG. Both specify glutamic acid. What does this mean for the protein?
- The protein is too short.
~ It would be too short only if a stop codon resulted (a nonsense mutation).
- All the amino acids after this site change.
~ This happens with a frameshift caused by an insertion or deletion. Here one base has been substituted.
+ The protein stays the same, because the mutation is silent.
> The code is degenerate: GAA and GAG mean the same amino acid, so the protein sequence is unchanged.

<<RACUN
vrednost: 4^1 | 4
vrednost: 4*4 | 16
vrednost: 4^3 | 64
vrednost: 2^3 | 8
vrednost: 64-3 | 61
vrednost: 2*10^6*8 | 1.6*10^7
vrednost: 1.6*10^7/2 | 8*10^6
vrednost: 8*10^6/2000 | 4000
vrednost: 4000/60 | 200/3
vrednost: 8*10^6/1000 | 8000
vrednost: 4.6*10^6/(2*1000) | 2300
vrednost: 2300/60 | 115/3
vrednost: 250*3+3 | 753
>>

:::simboli
N | number of different words (codons) | N = 4^n | –
n | length of a word in nucleotides | | –
L | length of the record in nucleotides | L = \dfrac{8 \cdot B}{2} | – | $2$ bits per nucleotide
B | file size in bytes | | byte | $1$ byte $= 8$ bits
t | replication time | t = \dfrac{L}{2v} | s
v | speed of one replication fork | | nucleotides/s
:::
