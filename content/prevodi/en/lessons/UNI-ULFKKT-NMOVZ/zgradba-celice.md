---
izvirnik: 8f9babca2a0b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A riddle before you read anything else. Each of these three “systems” has a covering that separates the inside from the surroundings, stored instructions, and workshops that make things according to those instructions:

- a smartphone,
- a bacterium in yoghurt,
- a cell in your liver.

First question: what do the phone and the liver cell have in common that the bacterium does not? A hint: open the phone's case. Second question: why does the bacterium not need it?

Try to answer on your own. The solution appears halfway through the explanation, once you have compared a few cells with each other. Cell structure is the starting point for everything that follows: you will always meet proteins, carbohydrates, lipids and nucleic acids at a particular place in the cell and in a particular membrane.

## Razlaga

**Four cells in one table.** Compare the gut bacterium *Escherichia coli*, baker's yeast, a liver cell and a leaf cell. A typical size is given for each:

| Cell | Size | Nucleus with an envelope | Internal membranes |
|---|---|---|---|
| *E. coli* | $\approx 1\text{–}2\,\mu\mathrm{m}$ | no | no |
| yeast cell | $\approx 5\text{–}10\,\mu\mathrm{m}$ | yes | yes |
| liver cell | $\approx 20\,\mu\mathrm{m}$ | yes | yes (many) |
| leaf cell | $\approx 30\text{–}50\,\mu\mathrm{m}$ | yes | yes |

All four, however, have something in common: a **cell membrane** around them, **cytoplasm** (the fluid interior), **DNA** with instructions, and **ribosomes**, which assemble proteins according to the instructions. This is summed up by **cell theory**: all organisms are made of one or more cells; the cell is the smallest structural and functional unit of life; every cell arises by division of an existing cell.

:::premisli
Before you read on: which properties in the table always occur together? And how is size related to this?
---
A nucleus with an envelope and internal membranes occur together: a cell has either both or neither. In this table, the cells that have them are from a few times to a few tens of times larger than the bacterium.
:::

**The rule.** We have noticed two groups. Cells without a nucleus and without internal membrane-bound compartments are called **prokaryotic** (bacteria and archaea). Cells with a nucleus and membrane-bound **organelles**, compartments with their own membrane and task, are called **eukaryotic** (fungi, plants, animals, protozoa). A prokaryotic cell is usually $0.5$ to $5\,\mu\mathrm{m}$ in size, a eukaryotic one $10$ to $100\,\mu\mathrm{m}$ (yeasts are among the smallest).

Prokaryotic DNA is usually one circular molecule that lies directly in the cytoplasm, in a region called the **nucleoid**. Besides it there are often small circular **plasmids**. The ribosomes are smaller, **70S**; eukaryotic ribosomes in the cytoplasm are **80S** (S, the svedberg, is a measure of the rate of sedimentation in a centrifuge; a larger number means a larger particle). Most bacteria have a cell wall made of **peptidoglycan** outside the membrane, and many also have flagella for swimming.

**The answer to the riddle.** The phone and the liver cell both have **compartments**. Under the phone's case there are separate chips, each with its own shield: processor, memory, modem, and the battery. The liver cell has a nucleus, mitochondria and an endoplasmic reticulum. A bacterium is like a simple wireless sensor: one chip, one task, everything in one space.

**Why size demands compartments.** The second part of the riddle, why the bacterium does not need compartments, is explained by its smallness. Everything a cell needs has to come in through its surface. Consumption, however, grows with volume. For a sphere of radius $r$, the surface area is $S = 4\pi r^2$, the volume is $V = \frac{4}{3}\pi r^3$, and their ratio is

$$\frac{S}{V} = \frac{3}{r}$$

Derivation: $\dfrac{S}{V} = \dfrac{4\pi r^2}{\frac{4}{3}\pi r^3} = \dfrac{3}{r}$. For a cube with edge $a$, similarly, $\dfrac{6a^2}{a^3} = \dfrac{6}{a}$.

**Proposition (similar bodies).** If all the lengths of a body are increased by a factor of $k$ ($k > 0$) and its shape stays the same, the surface area increases by a factor of $k^2$, the volume by a factor of $k^3$, and the ratio $S/V$ decreases by a factor of $k$. Proof: every small piece of surface is a product of two lengths, so it is multiplied by $k^2$; every small piece of volume is a product of three lengths, so by $k^3$. Hence $\dfrac{k^2 S}{k^3 V} = \dfrac{1}{k}\cdot\dfrac{S}{V}$.

When the radius doubles ($k = 2$), the surface area increases fourfold but the volume eightfold. Each cubic micrometre of the interior therefore has half as much surface available. A large cell solves the problem with internal membranes: it folds up a huge area inside itself, on which reactions take place, and divides the work among compartments. Something similar is done with the printed circuit boards in a phone: the board has ten or more thin layers, so that more connections fit into the same thickness.

:::premisli
Why is there no bacterium the size of a grain of rice with the same way of life as *E. coli*?
---
Because its $S/V$ ratio would be several thousand times smaller. Not enough food and oxygen would come through the membrane for the whole interior, and substances would take too long to reach the middle by diffusion. Without internal compartments and transport, a cell cannot be large. (The rare giant bacteria get round this with huge vacuoles or with many copies of DNA throughout the cell.)
:::

**What is in a eukaryotic cell.** The easiest way to sort organelles is by how many membranes surround them:

| Organelle | Membrane | Task |
|---|---|---|
| nucleus | double (nuclear envelope with pores) | stores DNA, transcription of instructions |
| mitochondrion | double, the inner one folded (cristae) | cellular respiration, ATP |
| chloroplast (plants, algae) | double, with thylakoids inside | photosynthesis |
| rough ER | single, with ribosomes | synthesis of proteins for membranes and secretion |
| smooth ER | single | lipid synthesis, detoxification |
| Golgi apparatus | single, a stack of cisternae | processing and dispatch of proteins |
| lysosomes, vacuoles, vesicles | single | breakdown, storage, transport |
| ribosomes, cytoskeleton | no membrane | protein synthesis, shape and movement |

The nuclear envelope, ER, Golgi apparatus, lysosomes and vesicles are linked into the **endomembrane system**: a protein is made on the rough ER, travels in a vesicle to the Golgi apparatus and from there to the membrane, to a lysosome or out of the cell.

Mitochondria and chloroplasts are an exception. They have a double membrane, their own circular DNA and ribosomes of the bacterial type. In chloroplasts these are 70S, in mammalian mitochondria 55S (less rRNA, more proteins), but in origin and in sensitivity to antibiotics they are still bacterial. The explanation is the **endosymbiotic theory**: they arose from bacteria that were once engulfed by a larger cell and not digested. The evidence: a double membrane, their own circular DNA without histones (the proteins around which the nuclear DNA of eukaryotes is wound), ribosomes of the bacterial type, formation by division of existing organelles (like bacteria), and DNA sequences that are most closely related to bacterial ones (mitochondria to alphaproteobacteria, chloroplasts to cyanobacteria).

**The membrane up close.** All membranes, both the outer one and those of the organelles, are built to the same plan. The basic molecule is the **phospholipid**: it has a polar “head” that likes to lie in water (it is **hydrophilic**) and two long non-polar “tails” that avoid water (they are **hydrophobic**). In water, phospholipids arrange themselves into a **bilayer**: heads outwards towards the water on both sides, tails inwards, hidden from the water. The bilayer is about $5\,\mathrm{nm}$ thick; including the proteins, $7$ to $10\,\mathrm{nm}$.

**Membrane proteins** float in the bilayer: channels, carriers, receptors. The molecules move within the plane of the membrane, so we speak of the **fluid mosaic model** (Singer and Nicolson, 1972): the membrane is a fluid lipid bilayer in which proteins are arranged like the pieces of a mosaic and can move sideways. The membrane is **selectively permeable**: small non-polar molecules ($\mathrm{O_2}$, $\mathrm{CO_2}$) cross it on their own, water crosses slowly, and ions and glucose only through protein channels and carriers.

## Rešeni primeri

### Example 1: cells on a phone screen

A phone screen is $15\,\mathrm{cm}$ long. How many *E. coli* bacteria, each $2\,\mu\mathrm{m}$ long, would fit in a row along the length of the screen? And how many cells with a diameter of $20\,\mu\mathrm{m}$?

**Podatki:** $L = 15\,\mathrm{cm}$, $d_\mathrm{bact} = 2\,\mu\mathrm{m}$, $d_\mathrm{euk} = 20\,\mu\mathrm{m}$
**Iščemo:** the number of cells $N$ of each kind

:::formula
$N = \dfrac{L}{d}$ (both lengths in the same unit)
:::

**Rešitev:**

1. We convert to micrometres, because the diameters are in $\mu\mathrm{m}$: $15\,\mathrm{cm} = 150\,\mathrm{mm} = 150\,000\,\mu\mathrm{m}$.
2. Bacteria: $N = \dfrac{150\,000\,\mu\mathrm{m}}{2\,\mu\mathrm{m}} = 75\,000$.
3. Eukaryotic cells: $N = \dfrac{150\,000\,\mu\mathrm{m}}{20\,\mu\mathrm{m}} = 7\,500$.
4. Answer: $75\,000$ bacteria or $7\,500$ eukaryotic cells fit along the length of the screen, ten times fewer.

### Example 2: the surface area to volume ratio

Compare the ratio $S/V$ of a bacterium of radius $0.5\,\mu\mathrm{m}$ with that of a eukaryotic cell of radius $10\,\mu\mathrm{m}$. Treat both as spheres.

**Podatki:** $r_1 = 0.5\,\mu\mathrm{m}$, $r_2 = 10\,\mu\mathrm{m}$, spherical shapes
**Iščemo:** $S/V$ for both cells and the ratio between them

:::formula
for a sphere $\dfrac{S}{V} = \dfrac{3}{r}$
:::

**Rešitev:**

1. Bacterium: $\dfrac{S}{V} = \dfrac{3}{0.5\,\mu\mathrm{m}} = 6\,\mu\mathrm{m}^{-1}$.
2. Eukaryotic cell: $\dfrac{S}{V} = \dfrac{3}{10\,\mu\mathrm{m}} = 0.3\,\mu\mathrm{m}^{-1}$.
3. Ratio: $\dfrac{6}{0.3} = 20$, which equals the ratio of the radii, because $S/V$ is inversely proportional to $r$.
4. Answer: per unit volume, the bacterium has $20$ times more surface than the eukaryotic cell.

### Example 3 (harder): how much membrane a liver cell hides

Picture a liver cell as a cube with edge $20\,\mu\mathrm{m}$. Measurements show that the cell membrane is only about $2\,\%$ of all the membranes in this cell. What is the total area of all the membranes? How many times more internal membrane is there than outer membrane? What radius would a spherical cell without internal membranes need in order to have the same ratio of total membrane area to volume?

**Podatki:** edge of the cube $a = 20\,\mu\mathrm{m}$, share of the cell membrane $2\,\% = 0.02$
**Iščemo:** the total membrane area $S_\mathrm{total}$, the ratio $S_\mathrm{int} : S_\mathrm{ext}$ and the radius $r$ of a sphere with the same $S_\mathrm{total}/V$

:::formula
$S_\mathrm{ext} = 6 a^2$, $\quad S_\mathrm{total} = \dfrac{S_\mathrm{ext}}{0.02}$, $\quad V = a^3$, $\quad r = \dfrac{3}{S/V}$
:::

**Rešitev:**

1. A cube has $6$ faces: $S_\mathrm{ext} = 6 \cdot (20\,\mu\mathrm{m})^2 = 2400\,\mu\mathrm{m}^2$.
2. The cell membrane is $2\,\%$ of the total, so the total area is $50$ times larger: $S_\mathrm{total} = \dfrac{2400\,\mu\mathrm{m}^2}{0.02} = 120\,000\,\mu\mathrm{m}^2$.
3. Internal membranes: $S_\mathrm{int} = 120\,000 - 2400 = 117\,600\,\mu\mathrm{m}^2$.
4. Ratio: $\dfrac{117\,600}{2400} = 49$.
5. Volume: $V = (20\,\mu\mathrm{m})^3 = 8000\,\mu\mathrm{m}^3$. The outer membrane alone gives $\dfrac{2400}{8000} = 0.3\,\mu\mathrm{m}^{-1}$ (which is $\dfrac{6}{a}$).
6. All membranes: $\dfrac{S_\mathrm{total}}{V} = \dfrac{120\,000}{8000} = 15\,\mu\mathrm{m}^{-1}$, $50$ times more.
7. The reverse problem: from $\dfrac{3}{r} = 15\,\mu\mathrm{m}^{-1}$ it follows that $r = \dfrac{3}{15}\,\mu\mathrm{m} = 0.2\,\mu\mathrm{m}$.
8. Answer: the cell has about $120\,000\,\mu\mathrm{m}^2$ of membrane, and there is $49$ times more internal membrane than outer membrane. Most of it is in the ER and the inner membrane of the mitochondria. With these, a liver cell has as much membrane per unit volume as a sphere of radius $0.2\,\mu\mathrm{m}$, which is smaller than a bacterium.

### Example 4: your turn – screen protector

A glass screen protector is $0.3\,\mathrm{mm}$ thick. A membrane with its proteins is about $7.5\,\mathrm{nm}$ thick. How many membranes would we have to stack on top of each other to reach the thickness of the glass?

**Podatki:** $D = 0.3\,\mathrm{mm}$, $d = 7.5\,\mathrm{nm}$
**Iščemo:** the number of membranes $N$

:::formula
$N = \dfrac{D}{d}$ (both thicknesses in nanometres)
:::

**Rešitev:**

1. $1\,\mathrm{mm} = 10^6\,\mathrm{nm}$, so $D = 0.3\,\mathrm{mm} = 300\,000\,\mathrm{nm}$.
2. Now divide and write down the answer.

:::premisli
What is $N$?
---
$N = \dfrac{300\,000\,\mathrm{nm}}{7.5\,\mathrm{nm}} = 40\,000$. It takes forty thousand membranes stacked together to be as thick as a thin screen protector.
:::

## Pogoste napake

- **A bacterium “has no organelles”, so it has no ribosomes.** A bacterium has no *membrane-bound* organelles. It does have ribosomes, since without them it could not make proteins; they are just smaller (70S).
- **Plant cells have no mitochondria because they have chloroplasts.** Plants have both. Chloroplasts make sugar by photosynthesis, and mitochondria convert it into ATP by cellular respiration, also at night and in the roots, where there is no light.
- **In $S/V$ you substitute the diameter instead of the radius.** The formula $\dfrac{S}{V} = \dfrac{3}{r}$ requires the radius. For a cell with a diameter of $4\,\mu\mathrm{m}$ we have $r = 2\,\mu\mathrm{m}$ and $S/V = 1.5\,\mu\mathrm{m}^{-1}$, not $0.75$.
- **A larger cell has “more room”, so it does better.** It does have more volume, but less surface per unit volume. Without internal membranes and transport it would starve.
- **A membrane is a solid wall with holes.** A membrane is a fluid layer in which lipids and proteins move about. Permeability is determined by chemistry: small non-polar molecules get through on their own, ions do not.

## Povzetek

- Every cell has a cell membrane, cytoplasm, DNA and ribosomes.
- Prokaryotes (bacteria, archaea): $0.5$–$5\,\mu\mathrm{m}$, no nucleus or membrane-bound organelles, circular DNA in the nucleoid, plasmids, 70S ribosomes, often a peptidoglycan wall.
- Eukaryotes: $10$–$100\,\mu\mathrm{m}$, a nucleus with a double envelope, membrane-bound organelles, 80S ribosomes, a cytoskeleton.
- For a sphere $S/V = 3/r$; a larger cell has less surface per unit volume, so it needs internal membranes and compartments.
- Endomembrane system: nuclear envelope, ER, Golgi apparatus, lysosomes, vesicles. Mitochondria and chloroplasts have a double membrane, their own DNA and ribosomes of the bacterial type (chloroplasts 70S, mammalian mitochondria 55S; endosymbiosis).
- Membrane: a phospholipid bilayer (hydrophilic heads outwards, hydrophobic tails inwards) with proteins, the fluid mosaic model, selective permeability.

## Za izpit

You must be able to state:

- cell theory, and the definitions of a prokaryotic and a eukaryotic cell with their differences (nucleus, organelles, DNA, 70S/80S ribosomes, size);
- the derivation of $S/V = 3/r$ for a sphere and $6/a$ for a cube, and the proposition about similar bodies with its proof; why a large cell needs internal membranes;
- the organelles with one, two or no membranes and their tasks; the path of a protein through the endomembrane system;
- the endosymbiotic theory and the evidence for it;
- the fluid mosaic model and the selective permeability of the membrane.

### Problem 1

In a simplified model, a cell uses $q = 1.2 \cdot 10^5$ molecules of oxygen per $\mu\mathrm{m}^3$ of cytoplasm per second, and through its membrane it takes up at most $j = 2 \cdot 10^5$ molecules per $\mu\mathrm{m}^2$ per second. (a) Derive the condition for the cell to be supplied through its surface alone, and calculate the largest radius of a spherical cell. (b) What is the largest edge of a cubic cell, and what are the volumes of the two limiting cells? (c) A cell whose membrane is folded into microvilli (finger-like projections) has $20$ times the surface area of a smooth sphere of the same radius and practically the same volume. What is the largest radius for it?

**Rešitev:**

1. The uptake is $j \cdot S$, the consumption $q \cdot V$. The uptake is sufficient if $j S \ge q V$, that is, $\dfrac{S}{V} \ge \dfrac{q}{j} = \dfrac{1.2 \cdot 10^5}{2 \cdot 10^5} = 0.6\,\mu\mathrm{m}^{-1}$.
2. Sphere: $\dfrac{3}{r} \ge 0.6\,\mu\mathrm{m}^{-1}$, so $r \le \dfrac{3}{0.6}\,\mu\mathrm{m} = 5\,\mu\mathrm{m}$.
3. Cube: $\dfrac{6}{a} \ge 0.6\,\mu\mathrm{m}^{-1}$, so $a \le 10\,\mu\mathrm{m}$.
4. Volumes: sphere $\frac{4}{3}\pi \cdot 5^3 \approx 524\,\mu\mathrm{m}^3$, cube $10^3 = 1000\,\mu\mathrm{m}^3$.
5. Microvilli: $S = 20 \cdot 4\pi r^2$, the volume is almost the same, so $\dfrac{S}{V} = \dfrac{60}{r} \ge 0.6\,\mu\mathrm{m}^{-1}$ and $r \le 100\,\mu\mathrm{m}$.
6. Answer: (a) $S/V \ge q/j$, $r_\mathrm{max} = 5\,\mu\mathrm{m}$; (b) $a_\mathrm{max} = 10\,\mu\mathrm{m}$, volumes $\approx 524\,\mu\mathrm{m}^3$ and $1000\,\mu\mathrm{m}^3$; (c) $r_\mathrm{max} = 100\,\mu\mathrm{m}$, $20$ times more: increasing the surface area pushes back the size limit.

### Problem 2

Derive the ratio $S/V$ for a sphere of radius $r$. State precisely and prove how $S/V$ changes when all the lengths of a body are increased by a factor of $k$. Justify whether a bacterium without internal membranes and with a radius of $1\,\mu\mathrm{m}$ could grow to a radius of $25\,\mu\mathrm{m}$ and live the same way as before.

**Rešitev:**

1. $\dfrac{S}{V} = \dfrac{4\pi r^2}{\frac{4}{3}\pi r^3} = \dfrac{3}{r}$.
2. Proposition: for the same shape and lengths increased by a factor of $k$, we have $S' = k^2 S$, $V' = k^3 V$ and therefore $\dfrac{S'}{V'} = \dfrac{1}{k} \cdot \dfrac{S}{V}$.
3. Proof: the area of every small piece of surface is a product of two lengths, the volume of every small piece a product of three; for a sphere directly, $4\pi (kr)^2 = k^2 \cdot 4\pi r^2$ and $\frac{4}{3}\pi (kr)^3 = k^3 \cdot \frac{4}{3}\pi r^3$.
4. Bacterium: $k = 25$, $S/V$ falls from $3\,\mu\mathrm{m}^{-1}$ to $0.12\,\mu\mathrm{m}^{-1}$, while the volume increases by a factor of $25^3 = 15\,625$.
5. A bacterium has no mitochondria; the respiratory chain and the nutrient transporters are in the cell membrane. Uptake and ATP production grow with the surface area (by a factor of $625$), needs with the volume (by a factor of $15\,625$).
6. Answer: no; per unit volume it would have $25$ times less membrane and would starve, and substances would take too long to reach the middle by diffusion. Large cells solve the problem with internal membranes and compartments.

## Drugače: Korak za korakom s številkami

What happens to the ratio $S/V$ as a cell grows? Take a sphere and calculate $3/r$:

| $r$ [$\mu\mathrm{m}$] | $S/V$ [$\mu\mathrm{m}^{-1}$] | What kind of cell this would be |
|---|---|---|
| $1$ | $3$ | a large bacterium |
| $2$ | $1.5$ | a small yeast cell |
| $5$ | $0.6$ | a small eukaryotic cell |
| $10$ | $0.3$ | a liver cell |
| $50$ | $0.06$ | a human egg cell |

1. From row $1$ to row $2$ the radius has doubled.
2. Surface area: $4\pi \cdot 2^2 = 16\pi$ instead of $4\pi$, so four times more.
3. Volume: $\frac{4}{3}\pi \cdot 2^3$ instead of $\frac{4}{3}\pi$, so eight times more.
4. Ratio: $4 : 8$, so $S/V$ is halved, from $3$ to $1.5$.
5. Rule: $S/V$ decreases by the same factor by which the radius increases. From the bacterium to the egg cell this is a $50$-fold decrease.

## Drugače: Kot zgodba

About two billion years ago a larger cell, an archaeon, engulfed a bacterium that could use oxygen to obtain energy efficiently, and did not digest it. The host provided shelter and food, the guest plenty of ATP. The guest divided together with its host, handed over some of its genes to the host's DNA and could no longer live outside on its own. It had become the **mitochondrion**.

A cell with its own power station could afford to be larger and to have more internal membranes. Later, one of these cells also engulfed a cyanobacterium; this became the **chloroplast**, and the cell became the ancestor of algae and plants.

## Drugače: Uporaba v stroki

- **Cell fractionation.** A liver homogenate is centrifuged at higher and higher accelerations: first the nuclei settle (at about $1000\,g$), then the mitochondria (at about $10\,000$–$20\,000\,g$), and at about $100\,000\,g$ small pieces of ER (microsomes). In this way organelles are separated for biochemical measurements.
- **Antibiotics.** Tetracyclines, aminoglycosides and macrolides inhibit 70S ribosomes, penicillins the synthesis of the peptidoglycan wall. Human cells have no cell wall, and their cytoplasmic ribosomes are 80S; since mitochondrial ribosomes are of the bacterial type, they too are affected at high doses (e.g. aminoglycosides can damage hearing).
- **Liposomes.** In water, phospholipids form closed bilayer vesicles by themselves. In pharmacy, drugs are enclosed in them, e.g. the cytostatic doxorubicin, so that they do less harm to healthy tissues.

## Preveri se

? Which statement about a prokaryotic cell is correct?
- It has no DNA because it has no nucleus.
~ All cells have DNA. In prokaryotes it lies in the cytoplasm, in the nucleoid, without an envelope.
+ It has ribosomes, which are smaller than eukaryotic ones in the cytoplasm.
- It has mitochondria but no chloroplasts.
~ Mitochondria are membrane-bound organelles, and prokaryotes do not have these. Their cellular respiration takes place on their cell membrane.
- It has a nucleus surrounded by a single membrane.
~ A prokaryotic cell has no nucleus; a separate nuclear envelope is exactly what characterises eukaryotes.
> Prokaryotes have 70S ribosomes, eukaryotes have 80S ones in the cytoplasm. Prokaryotes have no nucleus and no membrane-bound organelles.

? A spherical cell has a diameter of $4\,\mu\mathrm{m}$. What is its ratio $S/V$?
- $0.75\,\mu\mathrm{m}^{-1}$
~ You substituted the diameter into the formula. $\dfrac{S}{V} = \dfrac{3}{r}$ needs the radius, $r = 2\,\mu\mathrm{m}$.
+ $1.5\,\mu\mathrm{m}^{-1}$
- $6\,\mu\mathrm{m}^{-1}$
~ That is $3 \cdot r$. The ratio is inversely proportional to the radius, so you divide by the radius.
- $0.67\,\mu\mathrm{m}^{-1}$
~ That is $\dfrac{r}{3}$, the fraction turned upside down. The surface area goes with the square, the volume with the cube, so $\dfrac{3}{r}$ remains.
> $r = 2\,\mu\mathrm{m}$, $\dfrac{S}{V} = \dfrac{3}{2\,\mu\mathrm{m}} = 1.5\,\mu\mathrm{m}^{-1}$.

? A student wrote: “(1) Plant cells have chloroplasts. (2) Chloroplasts have a double membrane and their own DNA. (3) Therefore plant cells do not need mitochondria, because they get their energy from photosynthesis.” Which step of the reasoning does not hold?
- Step (1), because only algae have chloroplasts.
~ The green cells of plants and algae have chloroplasts; step (1) holds.
- Step (2), because chloroplasts have a single membrane.
~ Chloroplasts have a double envelope and their own DNA, just like mitochondria. Step (2) holds.
+ Step (3), because plant cells also have mitochondria.
> Photosynthesis makes sugar, but the ATP for most of the cell's work comes from cellular respiration in the mitochondria. Plants have them in all living cells, also in the roots and at night.

? Compare a mitochondrion and the bacterium *E. coli*. What do they have in common?
- Both have their own nucleus.
~ Neither a bacterium nor a mitochondrion has a nucleus; in both, the DNA is circular and lies free.
+ Circular DNA and ribosomes of the bacterial type.
- Both are surrounded by a single membrane.
~ A mitochondrion has a double membrane; this is also one of the clues that it arose when a bacterium was taken into another cell.
- Both can live independently outside a cell.
~ The mitochondrion has handed over most of its genes to the nucleus, so it does not survive outside the cell.
> Circular DNA and ribosomes of the bacterial type are the main evidence for the endosymbiotic theory: mitochondria are descendants of bacteria. In mammals, mitochondrial ribosomes are in fact 55S (less rRNA, more proteins), but bacterial in origin.

? A doctor prescribes an antibiotic that binds to 70S ribosomes and stops protein synthesis. Why does it kill bacteria but mostly not human cells?
- Because human cells have no ribosomes.
~ All cells have ribosomes, since they all make proteins.
- Because human cells are protected by a cell wall.
~ Animal cells have no cell wall. The bacterium has a wall, but this antibiotic acts on the ribosomes.
+ Because the ribosomes in the cytoplasm of human cells are 80S and the antibiotic does not bind to them well.
- Because the antibiotic cannot pass through any membrane.
~ If it could not pass through a membrane, it would not reach the bacterial ribosomes either.
> The 70S/80S difference is the target of many antibiotics. Mitochondrial ribosomes are of the bacterial type (55S in mammals), so at high doses they can be affected too.

:::simboli
S | surface area of the cell | S = 4\pi r^2 | µm^2 | for a sphere
V | volume of the cell | V = \frac{4}{3}\pi r^3 | µm^3 | for a sphere
r | radius of the cell | | µm |
N | number of cells or membranes in a row | N = \dfrac{L}{d} | – | both lengths in the same unit
L | length of the screen | | cm |
d | size of one cell (length or diameter) | | µm | in the example with the glass, the thickness of the membrane, 7.5 nm
S_\mathrm{ext} | outer surface area of the cell (cube) | S_\mathrm{ext} = 6 a^2 | µm^2 |
a | edge of the cubic cell | | µm |
S_\mathrm{total} | total area of all the membranes in the cell | S_\mathrm{total} = \dfrac{S_\mathrm{ext}}{0{,}02} | µm^2 | the cell membrane is only 2 % of all the membranes
D | thickness of the screen protector | | mm |
:::
