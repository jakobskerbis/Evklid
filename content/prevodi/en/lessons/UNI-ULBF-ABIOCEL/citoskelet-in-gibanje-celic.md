---
izvirnik: cbfebc6cfebd
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Until the early 1960s, the cytoplasm seen in the electron microscope looked like an almost empty “soup” between the organelles. The classic fixative, osmium tetroxide, destroyed most of the thin protein filaments. When microscopists began to fix cells with glutaraldehyde, long straight tubes appeared in them. In 1963 Myron Ledbetter and Keith Porter described them in plant cells and named them **microtubules**. Even thinner threads, actin and intermediate filaments, were soon found as well. The cytoplasm was not a soup but a dense network.

This network, the **cytoskeleton**, gives the cell its shape, moves chromosomes during division, transports vesicles along the axon, propels sperm and white blood cells, and holds the skin together when we stretch it. The cytoskeleton is the target of some of the most important anti-cancer drugs, and many hereditary diseases are defects in its proteins.

## Razlaga

### A tempting but wrong picture

The word “skeleton” invites the idea that the cytoskeleton is a rigid, permanent framework, rather like bones, which the cell builds once and then carries around. This picture is wrong in three respects.

1. **The cytoskeleton is dynamic.** A microtubule in the mitotic spindle lengthens, shortens and grows again within a few minutes. The actin network at the leading edge of a crawling cell is renewed every few tens of seconds.
2. **The cytoskeleton is also a track.** Along microtubules and actin filaments move **motor proteins**, which use ATP and carry cargo.
3. **The cytoskeleton is three different kinds of filament** with different building blocks and functions, not a single substance.

### Three kinds of filament

Diameters compared (the lengths in the sketch are not to scale):

:::risba skica
opis: Comparison of the diameters of three kinds of filament, drawn as three horizontal bands whose thickness is to scale with the diameter. The thinnest is actin, about 7 nm, the middle one is the intermediate filament, about 10 nm, and the thickest is the microtubule, about 25 nm.
območje: 0; 0 .. 32; 12
pravokotnik: 11,5; 10,16 .. 24; 11 | modra polno
napis: 0,3; 10,58 | actin | desno
napis: 24,8; 10,58 | ~7 nm | desno
pravokotnik: 11,5; 6,76 .. 24; 7,96 | modra polno
napis: 0,3; 7,36 | intermediate | desno
napis: 24,8; 7,36 | ~10 nm | desno
pravokotnik: 11,5; 1,56 .. 24; 4,56 | modra polno
napis: 0,3; 3,06 | microtubule | desno
napis: 24,8; 3,06 | ~25 nm | desno
:::

**Actin filaments** (microfilaments) are built from globular **G-actin**, which with bound ATP polymerises into helical **F-actin**. The filament is **polar**: monomers attach faster at the plus (“barbed”) end than at the minus end. After binding, ATP is hydrolysed to ADP. Actin is concentrated beneath the plasma membrane (the cell cortex) and builds microvilli and filopodia, and with **myosin** it forms a contractile apparatus (muscles, the contractile ring in cytokinesis).

**Microtubules** are hollow tubes made of heterodimers of **$\alpha$- and $\beta$-tubulin**. A dimer is about $8\,\mathrm{nm}$ long. The dimers line up into protofilaments, and $13$ protofilaments form the wall of a tube with an outer diameter of about $25\,\mathrm{nm}$. A microtubule is polar too: at the plus end $\beta$-tubulin, which binds GTP, is exposed. The minus end is usually anchored in a **microtubule-organising centre** (MTOC), which in animal cells is the **centrosome** with its pair of centrioles.

**Intermediate filaments** are rope-like threads of fibrous proteins. Two dimers join into a tetramer in an *antiparallel* arrangement, so the filament does not have two different ends and is **not polar**. They do not bind nucleotides, and they are very extensible and strong. Their proteins are tissue-specific: **keratins** in epithelia, **vimentin** in connective tissue cells, **desmin** in muscle, **neurofilaments** in neurons, and **lamins** in the nuclear lamina beneath the nuclear envelope.

:::premisli
Why does no motor travel along intermediate filaments, while motors do travel along actin and microtubules?
---
A motor must “know” which way it is going. The polarity of the track makes this possible: at every step it binds to a site with the same orientation. Because of their antiparallel tetramers, intermediate filaments are non-polar, so they have no direction by which a motor could orient itself.
:::

### Dynamics: polymerisation and hydrolysis

**Critical concentration.** Monomers attach to the end of a filament at a rate $k_\mathrm{on}c$ (proportional to the concentration of free monomers $c$) and fall off at a constant rate $k_\mathrm{off}$. The end grows when $c > c_\mathrm{k} = k_\mathrm{off}/k_\mathrm{on}$. For actin the critical concentration at the plus end is lower than at the minus end. At an intermediate concentration the plus end grows while the minus end shortens: the filament “moves” forward and monomers flow through it. This is called **treadmilling**.

**Dynamic instability** of microtubules. The growing plus end has a “cap” of GTP dimers. A little behind the end, GTP is hydrolysed to GDP. GDP-tubulin is curved and holds on to the wall less well. As long as the cap is there, the microtubule grows. If hydrolysis catches up with attachment, the cap disappears and the protofilaments splay outwards: the microtubule disassembles rapidly (**catastrophe**). When growth starts again, this is called **rescue**. In this way microtubules “feel out” the space until something catches them, for example the kinetochore of a chromosome.

### Motor proteins

- **Myosins** walk along actin, mostly towards the plus end. Myosin II in muscle pulls actin filaments past each other; myosin V carries vesicles.
- **Kinesins** walk along microtubules mostly towards the plus end, that is, from the centrosome towards the periphery of the cell. In the axon they carry cargo from the cell body of the neuron towards the synapse.
- **Dyneins** walk along microtubules towards the minus end. They carry cargo back towards the cell body of the neuron and drive cilia.

Kinesin has two heads and walks by moving them alternately past each other (“hand over hand”): with each ATP hydrolysis it takes a step of $8\,\mathrm{nm}$, the length of one tubulin dimer.

:::premisli
We treat a cell with a drug that prevents microtubules from disassembling, so that they can only grow. Would mitosis stop or speed up? Why?
---
It would stop. The mitotic spindle must dynamically shorten and lengthen its microtubules in order to capture the chromosomes and pull them apart. Without disassembly the chromosomes do not separate; the cell halts in metaphase. This is how paclitaxel works.
:::

### Cilia and flagella

At the centre of a cilium is the **axoneme**: nine pairs of microtubules around the edge and two in the middle, written $9 \times 2 + 2$. It grows from a **basal body**, which has the structure of a centriole, $9 \times 3$. The dynein arms on one doublet “walk” along the neighbouring doublet. Because the doublets are connected by elastic links (nexin), the sliding cannot develop freely, so the cilium *bends*.

### How a cell crawls

A fibroblast or a white blood cell moves over a surface in four steps:

1. **Protrusion.** At the leading edge actin polymerises and pushes the membrane forward. This produces a flat **lamellipodium** with a branched network (the Arp2/3 complex starts side branches) or a thin **filopodium** with parallel filaments.
2. **Attachment.** Integrins in the membrane bind to the extracellular matrix and, through adaptor proteins, to actin: **focal adhesions** form.
3. **Contraction.** Myosin II pulls on actin bundles and draws the cell body forward.
4. **Detachment.** The rear adhesions are broken down and the back of the cell comes loose.

## Rešeni primeri

### Example 1 (easier)

A microtubule in an axon is $1\,\mu\mathrm{m}$ long. How many tubulin dimers make it up? How many actin monomers are there in an actin filament of the same length if each monomer lengthens the filament by $2.75\,\mathrm{nm}$?

**Podatki:** $L = 1\,\mu\mathrm{m} = 1000\,\mathrm{nm}$, $13$ protofilaments, dimer length $8\,\mathrm{nm}$, extension per actin monomer $2.75\,\mathrm{nm}$
**Iščemo:** the number of dimers $N_\mathrm{t}$ and of monomers $N_\mathrm{a}$

:::formula
$N_\mathrm{t} = 13 \cdot \dfrac{L}{8\,\mathrm{nm}}$, $N_\mathrm{a} = \dfrac{L}{2.75\,\mathrm{nm}}$
:::

**Rešitev:**

1. One protofilament of length $1000\,\mathrm{nm}$ has $1000 / 8 = 125$ dimers.
2. There are $13$ protofilaments, so $N_\mathrm{t} = 13 \cdot 125 = 1625$.
3. An actin filament has two helically wound strands; the figure $2.75\,\mathrm{nm}$ already takes both into account, so $N_\mathrm{a} = 1000 / 2.75 \approx 364$.
4. Answer: a microtubule of length $1\,\mu\mathrm{m}$ has $1625$ tubulin dimers, and an actin filament about $364$ monomers.

### Example 2: motor or diffusion?

A motor neuron supplying a foot muscle has an axon about $1\,\mathrm{m}$ long. In an in vitro experiment kinesin takes $100$ steps of $8\,\mathrm{nm}$ per second. How long would a vesicle take to reach the synapse? Compare this with diffusion, for which the time is $t \approx L^2/(2D)$; for a vesicle in the cytoplasm take $D = 0.1\,\mu\mathrm{m}^2/\mathrm{s}$.

**Podatki:** $L = 1\,\mathrm{m} = 10^6\,\mu\mathrm{m}$, $100$ steps per second, step $8\,\mathrm{nm}$, $D = 0.1\,\mu\mathrm{m}^2/\mathrm{s}$
**Iščemo:** the travel time with a motor $t_\mathrm{m}$ and by diffusion $t_\mathrm{d}$

:::formula
$v = (\text{steps per second}) \cdot (\text{step length})$, $t_\mathrm{m} = \dfrac{L}{v}$, $t_\mathrm{d} \approx \dfrac{L^2}{2D}$
:::

**Rešitev:**

1. Speed: $v = 100 \cdot 8\,\mathrm{nm/s} = 800\,\mathrm{nm/s} = 0.8\,\mu\mathrm{m}/\mathrm{s}$.
2. Time with the motor: $t_\mathrm{m} = 10^6 / 0.8 = 1.25 \cdot 10^6\,\mathrm{s}$, which is $1.25 \cdot 10^6 / 86\,400 \approx 14.5$ days.
3. Time by diffusion: $t_\mathrm{d} = (10^6)^2 / (2 \cdot 0.1) = 5 \cdot 10^{12}\,\mathrm{s}$, which is about $158\,000$ years.
4. Why there is such a difference: in diffusion the time grows with the *square* of the distance, in directed movement only linearly.
5. Answer: kinesin would deliver the vesicle in about two weeks, diffusion never within the life of the organism. In a living neuron fast axonal transport is even faster, about $200$ to $400\,\mathrm{mm}$ per day (several motors, more favourable conditions), so it takes a few days.

### Example 3 (harder): kinesin in optical tweezers

In an experiment with optical tweezers a bead is attached to a single kinesin. The trap acts as a spring with a stiffness of $0.05\,\mathrm{pN/nm}$. The kinesin pulls the bead away from the centre of the trap until it stalls at a displacement of $120\,\mathrm{nm}$. (a) What is the stall force? (b) How much work does kinesin do in one step of $8\,\mathrm{nm}$ just before stalling? (c) What is the efficiency if the hydrolysis of one ATP in the cell releases $50\,\mathrm{kJ/mol}$ of Gibbs free energy? (d) How much is this in units of $k_\mathrm{B} T$ at $37\,^\circ\mathrm{C}$?

**Podatki:** $k = 0.05\,\mathrm{pN/nm}$, $x = 120\,\mathrm{nm}$, $d = 8\,\mathrm{nm}$, $\Delta G = 50\,\mathrm{kJ/mol}$, $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$, $k_\mathrm{B} = 1.381 \cdot 10^{-23}\,\mathrm{J/K}$, $T = 310.15\,\mathrm{K}$
**Iščemo:** the force $F$, the work $W$, the efficiency $\eta$, and $\Delta G$ per molecule in $k_\mathrm{B} T$

:::formula
$F = k x$, $W = F d$, $\Delta G_1 = \dfrac{\Delta G}{N_\mathrm{A}}$, $\eta = \dfrac{W}{\Delta G_1}$
:::

**Rešitev:**

1. Stall force (Hooke's law for the trap): $F = 0.05 \cdot 120 = 6\,\mathrm{pN}$.
2. Work in one step against this force: $W = 6\,\mathrm{pN} \cdot 8\,\mathrm{nm} = 48\,\mathrm{pN\,nm}$. Since $1\,\mathrm{pN\,nm} = 10^{-21}\,\mathrm{J}$, we have $W = 4.8 \cdot 10^{-20}\,\mathrm{J}$.
3. Gibbs free energy per *single* ATP molecule: $\Delta G_1 = 50\,000 / (6.022 \cdot 10^{23}) \approx 8.30 \cdot 10^{-20}\,\mathrm{J}$.
4. Efficiency: $\eta = 4.8 / 8.30 \approx 0.578$, that is, about $58\,\%$.
5. Thermal energy: $k_\mathrm{B} T = 1.381 \cdot 10^{-23} \cdot 310.15 \approx 4.28 \cdot 10^{-21}\,\mathrm{J}$, so $\Delta G_1 \approx 19\,k_\mathrm{B} T$.
6. Meaning: one step uses an energy that is only about twenty times greater than the random thermal kicks; the motor therefore works in a very noisy environment, and hydrolysis “locks in” each step.
7. Answer: (a) $6\,\mathrm{pN}$; (b) $4.8 \cdot 10^{-20}\,\mathrm{J}$; (c) about $58\,\%$; (d) about $19\,k_\mathrm{B} T$.

### Example 4 – now it's your turn

The leading edge of a lamellipodium moves at a speed of $0.2\,\mu\mathrm{m}/\mathrm{s}$ because monomers are being added at the plus ends of the actin filaments, which face the membrane. Each monomer lengthens the filament by $2.75\,\mathrm{nm}$. The rate constants at the plus end are $k_\mathrm{on} = 11.6\,\mu\mathrm{M}^{-1}\mathrm{s}^{-1}$ and $k_\mathrm{off} = 1.4\,\mathrm{s}^{-1}$. What must the concentration of free G-actin be at least?

**Podatki:** $v = 0.2\,\mu\mathrm{m}/\mathrm{s} = 200\,\mathrm{nm/s}$, $\Delta l = 2.75\,\mathrm{nm}$, $k_\mathrm{on} = 11.6\,\mu\mathrm{M}^{-1}\mathrm{s}^{-1}$, $k_\mathrm{off} = 1.4\,\mathrm{s}^{-1}$
**Iščemo:** the concentration $c$

:::formula
net attachment rate $= k_\mathrm{on} c - k_\mathrm{off}$, $v = (k_\mathrm{on} c - k_\mathrm{off})\,\Delta l$
:::

**Rešitev:**

1. Net attachment rate required: $200 / 2.75 \approx 72.7$ monomers per second.
2. Write down the equation $k_\mathrm{on} c - k_\mathrm{off} = 72.7\,\mathrm{s}^{-1}$ and solve it yourself.

:::premisli
What is $c$, and what does a comparison with the critical concentration $k_\mathrm{off}/k_\mathrm{on}$ tell you?
---
$c = (72.7 + 1.4) / 11.6 \approx 6.4\,\mu\mathrm{M}$. The critical concentration is only $1.4 / 11.6 \approx 0.12\,\mu\mathrm{M}$; for rapid movement the cell must have about fifty times more free actin than is needed for growth alone.
:::

## Pogoste napake

- **“The cytoskeleton is a permanent framework.”** Microtubules and actin are constantly being built up and broken down; it is precisely these dynamics that make division and movement possible.
- **Intermediate filaments as a track for motors.** They are non-polar and do not bind nucleotides, so they have no motors; their function is mechanical strength.
- **Mixed-up motors and directions.** Kinesin moves mostly towards the plus end (towards the periphery), dynein towards the minus end (towards the centrosome), and myosin along actin, not along microtubules.
- **GTP hydrolysis drives growth.** Hydrolysis is not needed for a dimer to attach; bound GTP keeps the dimer straight. Hydrolysis after attachment makes disassembly (catastrophe) possible.
- **ATP energy per mole instead of per molecule.** $50\,\mathrm{kJ/mol}$ must be divided by the Avogadro constant before you compare it with the work of one step.

## Povzetek

- The cytoskeleton consists of actin filaments (about $7\,\mathrm{nm}$, G-actin with ATP, polar), microtubules (about $25\,\mathrm{nm}$, $13$ protofilaments made of $\alpha\beta$-tubulin dimers with GTP, polar) and intermediate filaments (about $10\,\mathrm{nm}$, non-polar, tissue-specific: keratins, vimentin, desmin, neurofilaments, lamins).
- An end grows above the critical concentration; actin shows treadmilling, microtubules dynamic instability (GTP cap, catastrophe, rescue).
- Motors: myosin on actin, kinesin towards the plus end and dynein towards the minus end of microtubules; kinesin moves $8\,\mathrm{nm}$ per ATP.
- Cilia: axoneme $9 \times 2 + 2$, basal body $9 \times 3$, bending by dynein.
- Cell crawling: protrusion (actin), attachment (integrins), contraction (myosin II), detachment.

## Za izpit

You need to be able to state:

- a comparison of the three kinds of filament: building block, diameter, polarity, nucleotide, motors, functions and examples of proteins;
- what the critical concentration is and how treadmilling arises;
- the mechanism of dynamic instability with the GTP cap;
- the motor proteins and their directions, and an example of transport in the axon;
- the structure of the axoneme and how sliding becomes bending;
- the four steps of cell crawling.

### Task 1

In an experiment a microtubule grows at a rate of $1.2\,\mu\mathrm{m}/\mathrm{min}$ for four minutes, then undergoes catastrophe and disassembles at a rate of $15\,\mu\mathrm{m}/\mathrm{min}$ until it disappears. (a) What is its maximum length, and how long does the disassembly last? (b) How many dimers attach per second on average during growth? (c) How many GTP molecules are hydrolysed during the growth and disassembly of this microtubule if each attached dimer hydrolyses one GTP? (d) At what rate are dimers released during disassembly?

**Rešitev:**

1. (a) Length: $L = 1.2 \cdot 4 = 4.8\,\mu\mathrm{m}$. Disassembly: $4.8 / 15 = 0.32\,\mathrm{min} = 19.2\,\mathrm{s}$.
2. (b) Growth rate in nanometres: $1.2\,\mu\mathrm{m}/\mathrm{min} = 1200 / 60 = 20\,\mathrm{nm/s}$. For one protofilament this is $20 / 8 = 2.5$ dimers per second, and for $13$ protofilaments $2.5 \cdot 13 = 32.5$ dimers per second.
3. (c) A microtubule has $1625$ dimers per micrometre (Example 1), so $4.8 \cdot 1625 = 7800$ dimers. $7800$ GTP molecules are hydrolysed.
4. (d) Release: $7800 / 19.2 \approx 406$ dimers per second, $12.5$ times faster than attachment.
5. Meaning: rapid disassembly allows the spindle to rearrange within seconds; the microtubule “stored” the energy for this in the strain of the GDP-tubulin.
6. Answer: (a) $4.8\,\mu\mathrm{m}$, $19.2\,\mathrm{s}$; (b) $32.5$ dimers per second; (c) $7800$; (d) about $406$ per second.

### Task 2

Explain why actin filaments and microtubules are polar whereas intermediate filaments are not, and what consequences this has for their functions. Describe precisely the mechanism of the dynamic instability of microtubules.

**Rešitev:**

1. The building blocks of actin (G-actin) and of microtubules (the $\alpha\beta$ dimer) are asymmetric and are always incorporated in the same orientation. That is why the two ends of the filament are different (plus and minus).
2. In intermediate filaments two dimers join into a tetramer in an antiparallel arrangement; the ends of the tetramer are the same, so the filament has no direction either.
3. Consequence: along polar filaments motors can walk in a particular direction (directed transport, contraction, movement of chromosomes). The non-polar intermediate filaments serve as mechanical support (keratins in the epidermis, lamins in the nucleus).
4. Dynamic instability: dimers with GTP on $\beta$-tubulin attach to the plus end. After attachment, with a delay, the GTP is hydrolysed to GDP.
5. As long as there is a cap of GTP dimers at the end, the end is stable and grows. GDP-tubulin is curved; when the cap disappears, the protofilaments curl outwards and fall off (catastrophe).
6. If GTP dimers are again incorporated at the disassembling end, a new cap forms and growth continues (rescue). In this way individual microtubules in the same cell are growing and disassembling at the same time.

## Drugače: Uporaba v stroki

- **Anti-cancer drugs.** Paclitaxel stabilises microtubules, while the vinca alkaloids (vincristine, vinblastine) prevent polymerisation. Both stop mitosis, so they affect rapidly dividing cells more. Colchicine, which binds tubulin, is used in gout because it inhibits the movement of neutrophils.
- **Fluorescent staining.** Phalloidin from the death cap mushroom binds to F-actin; phalloidin labelled with a dye reveals the actin network in a fluorescence microscope. Antibodies against tubulin reveal microtubules.
- **Tumour diagnosis.** Tumour cells keep the intermediate filaments of their tissue. Immunohistochemical staining for cytokeratins reveals a carcinoma (epithelial origin), for vimentin a sarcoma, and for desmin a muscle origin.
- **Hereditary diseases.** Primary ciliary dyskinesia (in some patients with situs inversus, known as Kartagener syndrome): missing dynein arms, immotile cilia, chronic inflammation of the airways and infertility. Mutations in keratins 5 and 14 cause fragile, blistering skin (epidermolysis bullosa simplex).

## Drugače: Korak za korakom s številkami

Let us calculate treadmilling with data for ATP-actin: plus end $k_\mathrm{on} = 11.6\,\mu\mathrm{M}^{-1}\mathrm{s}^{-1}$, $k_\mathrm{off} = 1.4\,\mathrm{s}^{-1}$; minus end $k_\mathrm{on} = 1.3\,\mu\mathrm{M}^{-1}\mathrm{s}^{-1}$, $k_\mathrm{off} = 0.8\,\mathrm{s}^{-1}$.

1. Critical concentrations: plus end $1.4 / 11.6 \approx 0.12\,\mu\mathrm{M}$, minus end $0.8 / 1.3 \approx 0.62\,\mu\mathrm{M}$.
2. At $c = 0.3\,\mu\mathrm{M}$, at the plus end: $11.6 \cdot 0.3 - 1.4 = 2.08$ monomers attached per second.
3. At the minus end: $1.3 \cdot 0.3 - 0.8 = -0.41$, so $0.41$ monomers fall off per second.
4. The filament has a net growth of $2.08 - 0.41 = 1.67$ monomers per second, while at the same time it “flows” forward.
5. The steady state (constant length) gives the equation $11.6c - 1.4 = 0.8 - 1.3c$, so $12.9c = 2.2$ and $c \approx 0.171\,\mu\mathrm{M}$.
6. Then $0.578$ monomers per second attach at the plus end and the same number fall off at the minus end; the filament moves at a speed of $0.578 \cdot 2.75 \approx 1.6\,\mathrm{nm/s}$ without any change in its length.

In the cell treadmilling is much faster, because proteins (profilin, cofilin) speed up attachment and disassembly.

## Drugače: Na sliki

Imagine the cross-section of a cilium as a clock. On the dial there are nine pairs of beads, each pair being a double microtubule. From each pair hang two short arms pointing the same way around the circle: these are the dyneins. In the middle of the clock are two separate beads. Between the pairs there are thin links (nexin), and from the pairs to the middle run “spokes”.

The basal body at the bottom of the cilium is the same kind of clock, except that at each number there is a triplet of beads and the middle is empty. A centriole is built in the same way; in the centrosome there are two of them, at right angles to each other.

## Preveri se

? Which protein does NOT belong with microtubules?
- kinesin
~ Kinesin is a motor that walks along microtubules towards the plus end.
- dynein
~ Dynein walks along microtubules towards the minus end and drives cilia.
- $\gamma$-tubulin in the centrosome
~ $\gamma$-tubulin in the centrosome starts the growth of microtubules at the minus end.
+ myosin II
> Myosin II walks along actin filaments (muscle contraction, cytokinesis), not along microtubules.

? A microtubule has $13$ protofilaments, and a dimer is $8\,\mathrm{nm}$ long. By how much does it lengthen when $650$ dimers attach to it?
- $5.2\,\mu\mathrm{m}$
~ This is $650 \cdot 8\,\mathrm{nm}$: the dimers are distributed over $13$ protofilaments, not in a single one.
+ $0.4\,\mu\mathrm{m}$
- $67.6\,\mu\mathrm{m}$
~ This is $650 \cdot 13 \cdot 8\,\mathrm{nm}$: it has been multiplied by $13$ instead of divided. The protofilaments grow in parallel, so the $650$ dimers are shared among $13$ protofilaments.
- $4\,\mu\mathrm{m}$
~ The unit conversion is wrong: $400\,\mathrm{nm}$ has been divided by $100$. Since $1\,\mu\mathrm{m} = 1000\,\mathrm{nm}$, we have $400\,\mathrm{nm} = 0.4\,\mu\mathrm{m}$.
> $650 / 13 = 50$ dimers per protofilament, $50 \cdot 8\,\mathrm{nm} = 400\,\mathrm{nm} = 0.4\,\mu\mathrm{m}$.

? Paclitaxel stabilises microtubules so that they do not disassemble. What is the consequence in cancer cells?
- The cells divide faster because they have more microtubules.
~ More stable microtubules do not mean a better spindle; the spindle needs disassembly.
+ The mitotic spindle cannot separate the chromosomes, mitosis halts and the cells die.
- The cell loses its shape because the intermediate filaments disassemble.
~ Paclitaxel does not act on intermediate filaments.
- Muscle contraction stops because myosin cannot walk.
~ Myosin walks along actin; paclitaxel targets tubulin.
> Without dynamic instability the spindle neither captures nor pulls the chromosomes; the cell halts in metaphase.

? A student calculates the efficiency of kinesin: “1. $F = 0.05 \cdot 120 = 6\,\mathrm{pN}$. 2. $W = 6\,\mathrm{pN} \cdot 8\,\mathrm{nm} = 4.8 \cdot 10^{-20}\,\mathrm{J}$. 3. ATP gives $50\,\mathrm{kJ} = 5 \cdot 10^4\,\mathrm{J}$. 4. $\eta \approx 10^{-24}$, so kinesin is almost useless.” Which step is wrong?
- step 1
~ The force of the trap really is $kx = 6\,\mathrm{pN}$.
- step 2
~ The work $48\,\mathrm{pN\,nm} = 4.8 \cdot 10^{-20}\,\mathrm{J}$ has been calculated correctly.
+ step 3
- step 4
~ Step 4 is only a consequence of the earlier mistake; with the correct $\Delta G$ it gives about $58\,\%$.
> $50\,\mathrm{kJ}$ applies to a mole of ATP; one molecule gives $8.3 \cdot 10^{-20}\,\mathrm{J}$, and the efficiency is about $58\,\%$.

? Since childhood a patient has had chronic sinusitis and bronchitis, his heart is on the right side, and his sperm do not move. Where is the defect most likely to be?
+ in the dynein arms of the axoneme of cilia and flagella
- in the keratins of epithelial cells
~ A keratin defect causes fragile, blistering skin, not immotile cilia.
- in the lamins of the nuclear lamina
~ Lamin defects cause other diseases (for example progeria), not disorders of ciliary movement.
- in myosin II of skeletal muscle
~ Myosin II does not drive cilia; dynein does.
> The cilia of the airways and the flagella of sperm have the same axoneme; without dynein arms they do not move. The position of the organs in the embryo also depends on the movement of cilia.

:::simboli
N_\mathrm{t} | number of tubulin dimers | N_\mathrm{t} = 13 \cdot \frac{L}{8\,\mathrm{nm}} | –
N_\mathrm{a} | number of actin monomers | N_\mathrm{a} = \frac{L}{2.75\,\mathrm{nm}} | –
L | length of the filament or axon | | m
v | speed | | m/s
t_\mathrm{m} | travel time with a motor | t_\mathrm{m} = \frac{L}{v} | s
t_\mathrm{d} | travel time by diffusion | t_\mathrm{d} = \frac{L^2}{2D} | s | rough estimate
D | diffusion constant | | \mu m^2/s
F | stall force | F = k x | pN
k | stiffness of the optical trap | | pN/nm
x | displacement of the bead | | nm
d | step length | | nm | $8\,\mathrm{nm}$ for kinesin
W | work of one step | W = F d | J
\Delta G | Gibbs free energy of ATP hydrolysis | | kJ/mol
\Delta G_1 | Gibbs free energy per molecule | \Delta G_1 = \frac{\Delta G}{N_\mathrm{A}} | J
N_\mathrm{A} | Avogadro constant | | mol^{-1}
\eta | efficiency | \eta = \frac{W}{\Delta G_1} | –
k_\mathrm{B} | Boltzmann constant | | J/K
T | temperature | | K
c | concentration of free monomers | | \mu M
k_\mathrm{on} | attachment rate constant | | \mu M^{-1}\,s^{-1}
k_\mathrm{off} | detachment rate constant | | s^{-1}
c_\mathrm{k} | critical concentration | c_\mathrm{k} = \frac{k_\mathrm{off}}{k_\mathrm{on}} | \mu M
\Delta l | extension per monomer | | nm
:::
