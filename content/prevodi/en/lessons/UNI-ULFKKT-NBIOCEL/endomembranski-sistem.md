---
izvirnik: 740eb72bcf43
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An exam question that you cannot solve yet: *A biotechnology company wants to make a human monoclonal antibody, a glycoprotein that cells secrete into the blood. They insert the gene into the bacterium* E. coli *and obtain an inactive protein without sugars that stays in the cytoplasm. In yeast the protein is secreted, but it carries different sugars. Only in cells from the ovaries of the Chinese hamster (CHO cells) do they obtain the correct antibody. Explain why.*

The answer lies in the system of internal membranes of the eukaryotic cell: the route along which a protein acquires its correct shape, its sugars and its address. At the end of the explanation we return to the question.

## Razlaga

### Two proteins from the same ribosome

Let us compare two proteins of the same pancreatic cell: a glycolytic enzyme in the cytosol and a digestive enzyme that the cell secretes. Both are made on ribosomes from the same amino acids. Where do their paths diverge?

- **Cytosolic enzyme:** no signal at the start, completed on a free ribosome, without sugars, stays in the cytosol.
- **Secreted enzyme:** has a signal sequence at the start, is completed by a ribosome on the ER, receives sugars, ends up outside the cell.

The difference lies in the first twenty or thirty amino acids. Everything else follows from this small difference.

**Definition.** The **endomembrane system** consists of membrane-bound compartments that exchange membrane and contents directly or by means of **vesicles**: the nuclear envelope, the **endoplasmic reticulum** (ER), the **Golgi apparatus**, endosomes, lysosomes (the vacuole in plants), secretory vesicles and the plasma membrane as the final station. Mitochondria and chloroplasts do not belong to it: they import proteins directly from the cytosol and do not exchange vesicles.

**Topology.** The interior (lumen) of the ER and the Golgi is topologically equivalent to the outside of the cell. When a vesicle fuses with the plasma membrane, its lumen opens to the outside, and the inner leaflet of its membrane becomes the outer leaflet of the plasma membrane. So everything that faces the lumen in the ER faces outwards on the cell surface.

### Entry into the ER: the signal hypothesis

**Definition.** A **signal sequence** is a segment at the N-terminus of a nascent protein with a core of about $6$ to $15$ hydrophobic amino acids.

The course of import:

1. When the signal sequence emerges from the ribosome, it is bound by the **signal recognition particle** (SRP). Translation slows down.
2. SRP together with the ribosome binds to the **SRP receptor** on the ER membrane. The **translocon** (the Sec61 channel) takes over the ribosome; SRP is released.
3. Translation continues and the chain grows through the channel into the lumen. Import is **co-translational**: the protein enters while it is being made.
4. **Signal peptidase** in the lumen cuts off the signal sequence.

Proteins that remain in the membrane also have a **stop-transfer sequence**: a hydrophobic segment of about $20$ amino acids that moves sideways out of the channel into the lipid bilayer. A protein with a cleaved signal and one such segment has its N-terminus in the lumen and its C-terminus in the cytosol. Several hydrophobic segments give proteins that cross the membrane several times.

:::premisli
We move the signal sequence of an enzyme from the N-terminus to the C-terminus of the protein. Will the protein still enter the ER? Why?
---
No. SRP recognises the signal when it emerges from the ribosome; the C-terminus emerges only at the end of translation, when the protein is already free in the cytosol. Co-translational import needs a signal at the start of the chain (or an internal signal that emerges during translation).
:::

### What happens in the ER

The **rough ER** (with ribosomes) is the place where proteins are made and folded:

- **Folding:** chaperones (BiP) help, and **protein disulfide isomerase** forms disulfide bonds, which are absent in the cytosol (a reducing environment).
- **N-glycosylation:** the enzyme oligosaccharyltransferase transfers a preassembled oligosaccharide (made of $14$ sugar units and attached to the lipid dolichol) to the asparagine in the sequence **Asn–X–Ser/Thr**, where X is not proline. The transfer takes place during import.
- **Quality control:** calnexin and calreticulin retain partly folded glycoproteins. Permanently misfolded proteins are returned to the cytosol and degraded in the proteasome (ER-associated degradation, ERAD). If unfolded proteins accumulate, the cell triggers the **unfolded protein response**: less translation, more chaperones.

The **smooth ER** (without ribosomes) synthesises lipids (phospholipids in the cytosolic leaflet, which scramblases distribute between the two leaflets) and steroid hormones; in the liver it detoxifies drugs (cytochromes P450), and in muscles, as the **sarcoplasmic reticulum**, it stores $\mathrm{Ca^{2+}}$ ions.

### The Golgi apparatus: sorting and processing

The Golgi apparatus is a stack of flattened cisternae with a **cis** side facing the ER and a **trans** side with a network of tubules (the **trans-Golgi network**, TGN). Proteins travel from cis to trans and are modified on the way:

- mannose is removed from the oligosaccharides and other sugars are added (N-acetylglucosamine, galactose, sialic acid): this gives **complex** oligosaccharides;
- sugars are attached to serine and threonine (**O-glycosylation**); sulfate is added to proteoglycans;
- on the cis side, **mannose 6-phosphate** (M6P) is added to lysosomal enzymes.

In the TGN the routes diverge. M6P receptors collect the lysosomal enzymes into vesicles that go to endosomes; at the low pH of the endosome the enzyme dissociates and the receptor returns. The remaining proteins go continuously to the surface by **constitutive secretion** or are stored in secretory granules for **regulated secretion** (in response to a signal, for example insulin or digestive enzymes).

**Endo H** is an enzyme that removes only high-mannose oligosaccharides (from the ER and cis-Golgi), not complex ones. If a glycoprotein is resistant to Endo H, it has already passed through the medial cisternae of the Golgi. This is a common laboratory test of where along the route a protein is.

### Vesicular transport

A vesicle forms, buds off, travels and fuses with the correct target. Three types of **coat** determine the direction:

- **COPII:** from the ER to the Golgi (forwards);
- **COPI:** from the Golgi back to the ER and between cisternae (backwards);
- **clathrin** (with adaptors): from the TGN to endosomes and from the plasma membrane in endocytosis; the neck is pinched off by the GTPase **dynamin**.

The coat is recruited to the membrane by small GTPases (Sar1 for COPII, ARF for COPI). The correct target is chosen by the pair of **Rab** and tethering proteins, and fusion is carried out by **SNAREs**: the v-SNARE on the vesicle and the t-SNAREs on the target coil into a bundle and pull the membranes together. After fusion the ATPase NSF takes the bundle apart.

**Retrieval.** ER proteins that are carried forward by the flow have the signal **KDEL** (Lys–Asp–Glu–Leu) at their C-terminus. The KDEL receptor in the cis-Golgi captures them and returns them to the ER in COPI vesicles.

:::risba skica
opis: Diagram of the vesicle routes with boxes from top to bottom. At the top is the ER, below it the cis-Golgi. The downward arrow from the ER to the cis-Golgi is labelled COPII (forwards), the upward arrow from the cis-Golgi back to the ER is labelled COPI (backwards). From the cis-Golgi an arrow leads down to the trans-Golgi (TGN). Three arrows lead from the TGN: to the endosome, to a vesicle and to the plasma membrane.
območje: 0; 0 .. 14; 10,4
pravokotnik: 4,5; 8,6 .. 9,5; 9,8 | oranžna | ozadje
napis: 7; 9,2 | ER | sredina
puščica: 6; 8,6 -> 6; 7 | COPII (forwards) | levo
puščica: 8; 7 -> 8; 8,6 | COPI (backwards) | desno
pravokotnik: 4,5; 5,8 .. 9,5; 7 | zelena | ozadje
napis: 7; 6,4 | cis-Golgi | sredina
puščica: 7; 5,8 -> 7; 4,6
pravokotnik: 4,5; 3,4 .. 9,5; 4,6 | modra | ozadje
napis: 7; 4 | trans (TGN) | sredina
puščica: 5,5; 3,4 -> 2,5; 1,8
puščica: 7; 3,4 -> 7; 1,8
puščica: 8,5; 3,4 -> 11,5; 1,8
pravokotnik: 0,5; 0,6 .. 4,5; 1,8 | siva | ozadje
napis: 2,5; 1,2 | endosome | sredina
pravokotnik: 5; 0,6 .. 9; 1,8 | siva | ozadje
napis: 7; 1,2 | vesicle | sredina
pravokotnik: 9,5; 0,6 .. 13,5; 1,8 | siva | ozadje
napis: 11,5; 1,2 | plasma membrane | sredina
:::

:::premisli
In I-cell disease (mucolipidosis II) the cells lack the enzyme that adds M6P to lysosomal enzymes. Where will we find these enzymes, and what will the lysosomes be like?
---
Without M6P the receptors in the TGN do not recognise them, so they follow the default route, constitutive secretion, out of the cell: large amounts are found in the blood and the extracellular fluid. The lysosomes lack enzymes and fill up with undegraded material (“inclusions”, hence the name I-cells).
:::

### The answer to the opening question

A bacterium has neither an ER nor a Golgi: the protein does not enter an oxidising environment for disulfide bonds and does not receive sugars. Yeast glycosylates it, but in the Golgi it adds mostly mannose (high-mannose oligosaccharides), which the human immune system and the liver recognise as foreign. CHO cells are mammalian: they have Golgi enzymes similar to those of humans and make complex oligosaccharides with galactose and sialic acid.

## Rešeni primeri

### Example 1 (easier)

The LDL receptor has a cleavable signal sequence at its N-terminus, then a large part with the LDL-binding site and several sites for N-glycosylation, one hydrophobic segment of $22$ amino acids and a short C-terminus. How is the receptor oriented in the ER membrane, and how in the plasma membrane? Where are the sugars?

**Podatki:** cleavable signal at the N-terminus; one stop-transfer sequence ($22$ hydrophobic amino acids); N-glycosylation sites in the N-terminal part
**Iščemo:** the orientation of the N- and C-termini in the ER and in the plasma membrane, the location of the sugars

:::formula
Topology rule: ER lumen $\leftrightarrow$ outside of the cell; cleaved signal + stop-transfer sequence → N-terminus in the lumen, C-terminus in the cytosol.
:::

**Rešitev:**

1. The signal directs the ribosome to the ER; the N-terminus passes through the translocon into the lumen, and signal peptidase cuts off the signal.
2. When the hydrophobic segment enters the channel, it stops and moves into the membrane. The rest (the C-terminus) is made on the cytosolic side.
3. N-glycosylation takes place in the lumen, so the sugars are on the N-terminal part, which is in the lumen.
4. After transport the lumen of the vesicle opens to the outside: the N-terminus with the binding site and the sugars is outside the cell, the C-terminus is in the cytosol.
5. Answer: the receptor has its N-terminus and sugars in the ER lumen or, later, outside the cell, and its C-terminus in the cytosol, where it is recognised by the clathrin adaptor in endocytosis.

### Example 2

Estimate how many transport vesicles with a diameter of $50\,\mathrm{nm}$ bring as much membrane as there is on the surface of a spherical cell with a diameter of $20\,\mu\mathrm{m}$. In less than an hour a macrophage takes in by endocytosis as much membrane as it has on its surface; for the estimate let us take one hour. How many vesicles per second is this, and what follows from it?

**Podatki:** $d_c = 20\,\mu\mathrm{m}$, $d_v = 50\,\mathrm{nm} = 0.050\,\mu\mathrm{m}$, $t = 1\,\mathrm{h} = 3600\,\mathrm{s}$
**Iščemo:** the number of vesicles $n$, vesicles per second

:::formula
$A = 4\pi r^2$, $n = \dfrac{A_c}{A_v}$
:::

**Rešitev:**

1. Surface area of the cell: $A_c = 4\pi \cdot 10^2\,\mu\mathrm{m^2} \approx 1257\,\mu\mathrm{m^2}$.
2. Surface area of a vesicle: $A_v = 4\pi \cdot 0.025^2\,\mu\mathrm{m^2} \approx 0.00785\,\mu\mathrm{m^2}$.
3. Number: $n = 1257/0.00785 \approx 160\,000$ vesicles.
4. Per second: $160\,000/3600 \approx 44$ vesicles.
5. The cell does not shrink in the process, so it must return almost all the membrane to the surface: receptors and lipids are recycled from endosomes.
6. Answer: about $160\,000$ vesicles are needed, that is, about $44$ per second. Membrane traffic is very fast and almost entirely circular.

### Example 3 (harder)

In CHO cells we express three variants of a secreted glycoprotein (the chain without sugars is $50\,\mathrm{kDa}$, there are two N-glycosylation sites, each oligosaccharide is about $2\,\mathrm{kDa}$): A) wild type; B) without the signal sequence; C) with the sequence KDEL added at the C-terminus. We label the cells with radioactive methionine for $5\,\mathrm{min}$ and then culture them without the label for $2\,\mathrm{h}$. Results of electrophoresis after $2\,\mathrm{h}$:

- A: $56\,\mathrm{kDa}$ in the medium, still $56\,\mathrm{kDa}$ after Endo H;
- B: $50\,\mathrm{kDa}$ in the cells, Endo H changes nothing, nothing in the medium;
- C: $54\,\mathrm{kDa}$ in the cells, about $50\,\mathrm{kDa}$ after Endo H, almost nothing in the medium.

Where is each variant, and why?

**Podatki:** chain $50\,\mathrm{kDa}$; $2$ N-glycosylation sites of about $2\,\mathrm{kDa}$ each; label $5\,\mathrm{min}$, chase $2\,\mathrm{h}$; results A, B, C above
**Iščemo:** the compartment and an explanation for A, B, C

:::formula
Endo H removes high-mannose oligosaccharides (ER, cis-Golgi), but not complex ones (from the medial Golgi cisternae onwards). KDEL signal → retrieval from the cis-Golgi to the ER.
:::

**Rešitev:**

1. Mass with two oligosaccharides: $50 + 2 \cdot 2 = 54\,\mathrm{kDa}$. Variant C has this mass, while A has more.
2. A: it is in the medium, so it has travelled the whole route. A mass of $56\,\mathrm{kDa}$ means that sugars were added to the oligosaccharides in the Golgi (complex oligosaccharides are larger). Resistance to Endo H confirms passage through the medial cisternae.
3. B: without a signal there is no entry into the ER; the protein is made on a free ribosome and stays in the cytosol. The mass of $50\,\mathrm{kDa}$ and insensitivity to Endo H mean that there are no sugars.
4. C: it entered the ER and received both oligosaccharides ($54\,\mathrm{kDa}$). Since Endo H removes them, they are still of the high-mannose type: the protein did not reach the medial cisternae.
5. Explanation for C: it went to the cis-Golgi with COPII, where the KDEL receptor captured it and returned it to the ER with COPI. It stays in the ER like BiP and other resident proteins.
6. Answer: A is secreted and has complex sugars; B is in the cytosol without sugars; C is retained in the ER (KDEL retrieval) with ER-type sugars.

### Example 4: your turn

Part of the sequence of a receptor domain that lies in the ER lumen is (from the N- to the C-terminus): G–N–A–S–L–N–P–T–Q–N–V–T–A–N–G–E. Which asparagine (N) positions can receive an N-linked oligosaccharide, and by how much does the mass increase if all the possible sites are occupied (about $2\,\mathrm{kDa}$ per oligosaccharide)?

**Podatki:** sequence G–N–A–S–L–N–P–T–Q–N–V–T–A–N–G–E (positions $1$ to $16$); the domain is in the ER lumen; about $2\,\mathrm{kDa}$ per oligosaccharide
**Iščemo:** the positions that satisfy the rule; the increase in mass

:::formula
Sequon for N-glycosylation: Asn–X–Ser/Thr, X is not proline; the protein must be in the ER lumen.
:::

**Rešitev:**

1. Asparagine is at positions $2$, $6$, $10$ and $14$.
2. Position $2$: N–A–S, X is alanine, the third is serine: suitable.
3. Position $6$: N–P–T, X is proline: not suitable.
4. Assess the remaining two positions yourself.

:::premisli
What about positions $10$ and $14$, and how large is the increase in mass?
---
Position $10$: N–V–T is suitable. Position $14$: N–G–E, the third residue is glutamate, not serine or threonine: not suitable. Two sites are possible ($2$ and $10$), and the mass increases by about $2 \cdot 2 = 4\,\mathrm{kDa}$. Whether they are actually occupied also depends on whether the site is accessible during folding.
:::

## Pogoste napake

- **Lysosomal and membrane proteins are made in the cytosol.** No: almost all proteins of the endomembrane system and the plasma membrane, as well as secreted proteins, start on ribosomes that SRP attaches to the ER (the exception is a few proteins with a hydrophobic anchor at the C-terminus, which enter the ER membrane after translation). “Free” and “bound” ribosomes are the same ribosomes; the signal on the protein decides.
- **The sugars are on the cytosolic side.** Glycosylation takes place in the lumen of the ER and the Golgi, so the sugars of glycoproteins and glycolipids are on the outer side of the cell. The cytosolic part of a membrane protein has no N-linked or complex oligosaccharides (in the cytosol a protein can only receive a single N-acetylglucosamine, the O-GlcNAc modification).
- **Mitochondria are part of the endomembrane system.** They have membranes, but they import proteins post-translationally from the cytosol and do not exchange vesicles with the other compartments.
- **ER proteins simply stay in the ER.** Many escape to the cis-Golgi and return with COPI thanks to the KDEL signal. Without the signal the flow would carry them out of the cell.
- **COPI and COPII are interchangeable.** COPII leads forwards from the ER, COPI backwards and between cisternae; clathrin leads from the TGN and the plasma membrane.

## Povzetek

- Endomembrane system: nuclear envelope, ER, Golgi apparatus, endosomes, lysosomes, vesicles and plasma membrane; they are connected by vesicle traffic. The lumen is topologically the outside of the cell.
- Signal hypothesis: signal at the N-terminus → SRP → SRP receptor → translocon; co-translational import, signal peptidase. Stop-transfer sequences determine the position of membrane proteins.
- Rough ER: folding (chaperones, disulfide bonds), N-glycosylation at Asn–X–Ser/Thr, quality control, ERAD. Smooth ER: lipids, steroids, detoxification, $\mathrm{Ca^{2+}}$.
- Golgi (cis → trans → TGN): complex oligosaccharides, O-glycosylation, M6P for lysosomal enzymes; sorting in the TGN to lysosomes, constitutive or regulated secretion.
- Vesicles: COPII (ER → Golgi), COPI (backwards, KDEL), clathrin (TGN, endocytosis); Rab chooses the target, SNAREs carry out fusion.
- Endo H: sensitivity means ER or cis-Golgi, resistance means passage through the medial cisternae.

## Za izpit

You should be able to state:

- the definition of the endomembrane system, which compartments belong to it and why mitochondria do not;
- the signal hypothesis step by step, with the roles of SRP, the SRP receptor, the translocon and signal peptidase;
- how the signal and stop-transfer sequences determine the topology of a membrane protein, and why the sugars are outside the cell;
- the functions of the rough and smooth ER and the Golgi apparatus, and the route of lysosomal enzymes with M6P;
- the types of coat and the directions of transport, the roles of Rab and SNAREs, and retrieval with the KDEL signal.

### Task 1

In a pulse-chase experiment we measure the proportion of a labelled glycoprotein that is still in the ER: $100\,\%$ at $0\,\mathrm{min}$; $71\,\%$ after $10\,\mathrm{min}$; $50\,\%$ after $20\,\mathrm{min}$; $36\,\%$ after $30\,\mathrm{min}$; $25\,\%$ after $40\,\mathrm{min}$. After $30\,\mathrm{min}$, $55\,\%$ of the protein is resistant to Endo H. a) Show that exit from the ER follows first-order kinetics, and determine the rate constant and the half-life. b) How much protein will be in the ER after $60\,\mathrm{min}$, and when will only $5\,\%$ of it remain? c) Compare the proportion that has left the ER with the proportion resistant to Endo H after $30\,\mathrm{min}$, and explain the difference.

**Rešitev:**

1. a) In first-order kinetics the ratio of consecutive values at equal intervals is constant. The ratios are $0.71$; $0.70$; $0.72$; $0.69$: almost constant.
2. The rate constant from the first and last points: $k = \ln(100/25)/40\,\mathrm{min} \approx 0.0347\,\mathrm{min^{-1}}$.
3. Half-life: $t_{1/2} = \ln 2/k \approx 20\,\mathrm{min}$, which agrees with $50\,\%$ after $20\,\mathrm{min}$.
4. b) After $60\,\mathrm{min}$: $100\,\% \cdot \mathrm{e}^{-0.0347 \cdot 60} \approx 12.5\,\%$ (three half-lives).
5. Down to $5\,\%$: $t = \ln 20/k \approx 86\,\mathrm{min}$.
6. c) After $30\,\mathrm{min}$, $100 - 36 = 64\,\%$ has left the ER, but only $55\,\%$ is resistant.
7. The difference of $9\,\%$ is protein that has left the ER but has not yet reached the medial Golgi cisternae: it is in vesicles, in the intermediate compartment between the ER and the Golgi, or in the cis cisterna. Resistance to Endo H appears only with the enzyme mannosidase II in the medial cisternae.
8. Answer: exit is first-order with $k \approx 0.035\,\mathrm{min^{-1}}$ and $t_{1/2} \approx 20\,\mathrm{min}$; after $60\,\mathrm{min}$ about $12.5\,\%$ of the protein remains, and it falls to $5\,\%$ after about $86\,\mathrm{min}$; after $30\,\mathrm{min}$, $9\,\%$ of the protein is on its way between the ER and the medial cisternae.

### Task 2

Describe the signal hypothesis precisely and justify why a plasma membrane glycoprotein with one transmembrane segment and a cleaved signal is oriented with its N-terminus and sugars facing outwards. Predict the orientation of a protein without a cleavable signal whose only hydrophobic segment acts as an internal signal and is inserted into the channel with its N-terminus towards the cytosol.

**Rešitev:**

1. The signal sequence at the N-terminus emerges from the ribosome; SRP binds it and slows down translation, so that the protein is not completed in the cytosol.
2. The SRP–ribosome complex binds to the SRP receptor on the ER; on GTP hydrolysis SRP is released and the ribosome docks onto the Sec61 translocon.
3. The chain grows through the channel into the lumen; signal peptidase cleaves off the signal. Proteins destined for secretion pass entirely into the lumen.
4. In a membrane protein with a stop-transfer sequence the channel opens sideways and the hydrophobic segment passes into the bilayer; the N-terminus is already in the lumen, and the rest is made in the cytosol.
5. N-glycosylation takes place in the lumen, so the sugars are on the part in the lumen.
6. Vesicles preserve the orientation of the membrane: the lumenal side continues to face the lumen of each subsequent compartment. On fusion with the plasma membrane the lumen opens to the outside, so the N-terminus and the sugars are outside.
7. A protein with an internal signal inserted with its N-terminus towards the cytosol: the signal is not cleaved off, the segment stays in the membrane as an anchor, and the C-terminal part enters the lumen. In the plasma membrane the C-terminus (and any sugars) is therefore outside and the N-terminus in the cytosol, the opposite of the case above.
8. Answer: the topology is determined by the direction in which the first hydrophobic segment is inserted and by the topological equivalence of the lumen and the outside; the sugars are always on the side that was in the lumen.

## Drugače: Na sliki

Imagine the cell as a **factory with a post office**:

- the rough ER is the production hall, where the product is made and checked; faulty products go for recycling (ERAD);
- the Golgi apparatus is the packing department: the product gets its final packaging (sugars) and an address label (M6P for the lysosome);
- the TGN is the distribution centre, vesicles are delivery vehicles, coats are types of vehicle for different directions (COPII forwards, COPI backwards, clathrin from the distribution centre and from the surface);
- Rab is the address on the vehicle, SNARE is a lock that opens only with the right key.

A package with the KDEL label (an ER protein) is sent back from the packing department to the hall.

## Drugače: Uporaba v stroki

- **Biopharmaceutical production.** Monoclonal antibodies, erythropoietin and blood clotting factors are made in CHO cells in bioreactors of thousands of litres. Sialic acid at the ends of the oligosaccharides prolongs the time a drug stays in the blood, so manufacturers routinely measure the sugar pattern as an indicator of quality.
- **Glycoengineering.** By altering the Golgi enzymes, antibodies without fucose are obtained, which activate immune cells more strongly.
- **Laboratory tools.** Brefeldin A stops transport from the ER to the Golgi (it prevents the formation of the COPI coat), and tunicamycin inhibits N-glycosylation. With these and with Endo H researchers find out where along the route a protein stops.
- **Enzyme replacement therapy.** Patients with lysosomal diseases (for example Gaucher disease) are given an enzyme that cells take up via mannose or M6P receptors on the surface and deliver to the lysosomes by endocytosis.

## Drugače: Bolj natančno

**Cisternal maturation.** How do proteins travel through the Golgi? According to the cisternal maturation model, the cis cisterna itself moves towards the trans side and matures as it does so, while the Golgi enzymes return to younger cisternae in COPI vesicles. In this way even structures too large for vesicles (procollagen) can travel through the Golgi.

**The energetics of fusion.** The coiling of four SNARE helices into a bundle releases enough energy to overcome the repulsion between two hydrated membranes. Botulinum toxin and tetanus toxin are proteases that cleave SNAREs in nerve endings and so prevent the release of neurotransmitters.

## Preveri se

? Which row in the table correctly describes the COPI coat?

| | direction | feature |
|---|---|---|
| a | ER → Golgi | Sar1 |
| b | Golgi → ER | retrieves KDEL |
| c | plasma membrane → endosome | dynamin |

- row a
~ That is COPII; the coat with the GTPase Sar1 carries cargo forwards from the ER.
+ row b
- row c
~ That is clathrin, whose vesicles are pinched off by dynamin in endocytosis.
> COPI carries cargo backwards from the Golgi to the ER and between cisternae; proteins with the KDEL signal return with it.

? A lysosomal enzyme has a mass of $60\,\mathrm{kDa}$ without sugars and three N-glycosylation sites. Approximately what mass do you expect on the gel if all the sites are occupied (about $2\,\mathrm{kDa}$ per oligosaccharide)?
- $60\,\mathrm{kDa}$
~ This is the mass of the chain without sugars; the enzyme passes through the ER and receives oligosaccharides.
+ about $66\,\mathrm{kDa}$
- about $62\,\mathrm{kDa}$
~ You counted only one oligosaccharide ($60 + 2$); all three sites are occupied.
> $60 + 3 \cdot 2 = 66\,\mathrm{kDa}$.

? Why are there many disulfide bonds in secreted proteins but almost none in cytosolic ones?
+ The ER lumen is an oxidising environment with protein disulfide isomerase, while the cytosol is a reducing one.
- Cytosolic proteins do not contain cysteine.
~ They do; but in the reducing environment of the cytosol it stays in the reduced form (–SH).
- Disulfide bonds form only outside the cell.
~ They form in the ER during folding; that is why the folding of secreted proteins depends on the ER.
> The ER lumen has a different environment from the cytosol, so disulfide bonds, which stabilise extracellular proteins, form there.

? A protein in a cell is resistant to Endo H and has its sugars outside the cell. Which statement about its past does **not** have to be true?
- It had a signal for entry into the ER.
~ Without entering the ER it would not have received N-linked oligosaccharides; this must be true.
- It has passed through the medial cisternae of the Golgi.
~ Resistance to Endo H means exactly this; it must be true.
+ It had the KDEL signal.
> KDEL keeps a protein in the ER; a protein that has passed through the Golgi and is on the surface did not have it. The other two statements are necessarily true.

? A drug inhibits the GTPase Sar1 (it prevents the formation of the COPII coat). What happens to the secretion of albumin in liver cells?
- Albumin is secreted faster because it is not held up in the Golgi.
~ Albumin must first reach the Golgi; without COPII it does not leave the ER.
+ Albumin accumulates in the ER and secretion stops.
- Albumin stays in the cytosol.
~ Entry into the ER with SRP does not depend on Sar1; albumin is already in the ER lumen.
> Sar1 is needed for vesicles from the ER; without them secreted proteins build up in the ER.

:::simboli
A | surface area | A = 4\pi r^2 | µm^2
A_c | surface area of the cell | | µm^2
A_v | surface area of a vesicle | | µm^2
r | radius | | µm
d_c | diameter of the cell | | µm
d_v | diameter of a vesicle | | nm
n | number of vesicles | n = \frac{A_c}{A_v} | –
t | time | | s | in the kinetics task, in min
k | rate constant of exit from the ER | | 1/min | first-order kinetics
t_{1/2} | half-life | t_{1/2} = \frac{\ln 2}{k} | min
:::
