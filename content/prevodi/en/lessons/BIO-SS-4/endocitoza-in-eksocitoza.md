---
izvirnik: facba11d7d95
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nejc has type 1 diabetes. On his upper arm he wears a sensor that sends his blood glucose level to his phone every five minutes. When glucose rises, the app tells the insulin pump to deliver a dose of insulin. The pump does the job that beta cells in the pancreas do in a healthy person.

During break his classmate Tina remarks: “It's simple, really. The beta cell makes insulin, and it trickles through the membrane into the blood, just like oxygen.”

It sounds sensible, but it is wrong. Insulin is a protein made of 51 amino acids, while oxygen is a small non-polar molecule. The lipid bilayer of the membrane does not let insulin through. So how does insulin get out of the cell? And how does a cell swallow a whole bacterium, which it cannot “let through” the membrane either? The answer lies in the system of internal membranes and in the small vesicles that bud off and fuse. Once you understand it, you understand the secretion of hormones, the transmission of signals between nerve cells and even how an mRNA vaccine gets into a cell.

## Razlaga

**Four examples.** First look at what four different cells are doing.

- A beta cell in the pancreas secretes insulin when blood glucose rises.
- A goblet cell in the intestine secretes mucus (glycoproteins), which protects the lining.
- A white blood cell (macrophage) swallows a bacterium and breaks it down.
- A liver cell takes up LDL particles, which contain cholesterol, from the blood.

What do they have in common? In none of these cases does the substance pass *through* the lipid bilayer. The substance is always enclosed in a small membrane bubble, a **vesicle**. In secretion, the vesicle fuses with the cell membrane and releases its contents to the outside. In uptake, the membrane folds inwards, surrounds the substance and pinches off into the interior.

We give these two processes names:

- **Exocytosis** is the secretion of substances from the cell by fusion of a vesicle with the cell membrane.
- **Endocytosis** is the uptake of substances into the cell by infolding of the membrane and formation of a vesicle.

**Where do the vesicles with insulin come from?** This question was answered by a classic experiment with pancreatic cells. For a few minutes the cells were supplied with radioactively labelled amino acids (the “pulse”), and then only with unlabelled ones (the “chase”). Only the proteins assembled in those few minutes were labelled. A microscope was then used to follow where the label was. The rough endoplasmic reticulum (ER) and the Golgi apparatus are compartments surrounded by a membrane; we describe them in more detail below the table.

| Time after the pulse | rough ER | Golgi apparatus | secretory vesicles |
|---|---|---|---|
| 3 min | 90 % | 8 % | 2 % |
| 20 min | 40 % | 50 % | 10 % |
| 40 min | 15 % | 45 % | 40 % |
| 120 min | 5 % | 10 % | 85 % |

*Share of the label in each compartment of the cell (simplified data).*

The label always moves in the same order: first the rough ER, then the Golgi apparatus, and finally the vesicles beneath the cell membrane. A protein destined for secretion therefore travels along a fixed route.

:::premisli
The substance brefeldin A stops the transport of vesicles from the ER to the Golgi apparatus. Where would the label be after 120 minutes if the experiment were repeated with it?
---
Mostly still in the rough ER. The protein has been assembled but cannot move on, so almost nothing reaches the Golgi apparatus and the secretory vesicles. The cell secretes no new insulin.
:::

**The endomembrane system.** The stations along this route are linked into the **endomembrane system**: the nuclear envelope, endoplasmic reticulum, Golgi apparatus, lysosomes, vesicles and cell membrane. They exchange membrane and contents with each other by means of vesicles.

- The **rough endoplasmic reticulum** is a network of membrane cisternae studded with ribosomes. The ribosomes on it assemble proteins for secretion, for the membrane and for lysosomes. As it forms, the chain slips into the interior of the ER, where it folds and receives its first sugar chains.
- The **smooth endoplasmic reticulum** has no ribosomes. Lipids and steroid hormones are made in it, in the liver it detoxifies drugs, and in muscles it stores $\mathrm{Ca^{2+}}$ ions.
- The **Golgi apparatus** is a stack of flattened cisternae. On the *cis* side (facing the ER) it receives vesicles from the ER, finishes the proteins (e.g. adds or modifies their sugars) and sorts them. On the *trans* side (facing the cell membrane) it packs them into vesicles with an “address”: for the cell membrane, for secretion or for a lysosome.
- **Lysosomes** are vesicles from the Golgi apparatus with enzymes that break down proteins, fats, nucleic acids and carbohydrates. The enzymes work at $\mathrm{pH} \approx 5$, which is maintained in the lysosome by a pump for $\mathrm{H^+}$.

**Two types of secretion.** In **constitutive (continuous) secretion** vesicles travel to the membrane all the time; in this way the cell renews its membrane and secretes, for example, the components of the extracellular matrix. In **regulated secretion** vesicles wait beneath the membrane and fuse only after a signal. This is how the beta cell stores its insulin granules. When glucose rises, $\mathrm{Ca^{2+}}$ ions rush into the cell and trigger fusion. A neurotransmitter is released from a nerve ending in the same way.

**Three types of endocytosis.**

- **Phagocytosis** (“cell eating”): extensions of the membrane surround a large particle, e.g. a bacterium. The resulting vesicle fuses with a lysosome, and the enzymes break the bacterium down.
- **Pinocytosis** (“cell drinking”): the membrane takes in a droplet of extracellular fluid with everything dissolved in it.
- **Receptor-mediated endocytosis**: receptors in the membrane bind one specific substance (e.g. LDL), gather in one place, and that place folds inwards. In this way the cell takes up a lot of the chosen substance but little of the remaining fluid.

All three, and exocytosis too, use energy from ATP. The movement of vesicles and the reshaping of the membrane are not spontaneous.

The answer to Tina is now clear: insulin never crosses the lipid bilayer. From the ER to the blood it is enclosed in a membrane the whole time, and exocytosis releases it from the cell.

In the simulation below (“Endocytosis or exocytosis?”) sort six examples. For each one, ask yourself whether the cell membrane has grown or shrunk. Notice that all the examples in which a substance goes out are also examples in which the membrane grows.

:::premisli
In half an hour a beta cell secretes hundreds of insulin granules, and each one brings its own piece of membrane to the cell membrane. Why does the cell not swell up all the same?
---
Because endocytosis is going on at the same time. With it the cell removes about as much membrane as it added by exocytosis, and returns it in vesicles to the interior, where it is used again. Endocytosis and exocytosis must be balanced.
:::

## Rešeni primeri

### Example 1 (easier): the membrane of one granule

An insulin granule in a beta cell is approximately a small sphere with diameter $300\,\mathrm{nm}$. How much membrane does it bring to the cell membrane when it fuses with it?

**Podatki:** granule diameter $d = 300\,\mathrm{nm} = 0.3\,\mu\mathrm{m}$, the granule is a small sphere
**Iščemo:** the surface area of the granule membrane $S$

:::formula
Surface area of a sphere: $S = 4\pi r^2$, radius $r = \dfrac{d}{2}$
:::

**Rešitev:**

1. Radius: $r = \dfrac{0.3\,\mu\mathrm{m}}{2} = 0.15\,\mu\mathrm{m}$.
2. Surface area, since the granule membrane is the surface of a small sphere: $S = 4\pi \cdot (0.15\,\mu\mathrm{m})^2 \approx 0.283\,\mu\mathrm{m}^2$.
3. In exocytosis the granule membrane fuses with the cell membrane and becomes part of it.

Answer: each granule brings approximately $0.283\,\mu\mathrm{m}^2$ of membrane to the cell membrane.

### Example 2: how much membrane secretion adds

A beta cell has a surface area of approximately $700\,\mu\mathrm{m}^2$. After a meal it secretes $600$ insulin granules in half an hour (each with surface area $0.283\,\mu\mathrm{m}^2$, from Example 1). By what percentage would its surface area increase if there were no endocytosis?

**Podatki:** surface area of the cell $S_\mathrm{c} = 700\,\mu\mathrm{m}^2$, number of granules $N = 600$, surface area of a granule $S_1 = 0.283\,\mu\mathrm{m}^2$
**Iščemo:** the added surface area $S_\mathrm{add}$ and its fraction of $S_\mathrm{c}$

:::formula
$S_\mathrm{add} = N \cdot S_1$, fraction $= \dfrac{S_\mathrm{add}}{S_\mathrm{c}}$
:::

**Rešitev:**

1. All the granules together, since each adds the same amount of membrane: $S_\mathrm{add} = 600 \cdot 0.283\,\mu\mathrm{m}^2 = 169.8\,\mu\mathrm{m}^2$.
2. Fraction of the total surface area: $\dfrac{169.8}{700} \approx 0.24$, which is $24\,\%$.

Answer: without endocytosis the surface area of the cell would increase by about a quarter ($24\,\%$) in half an hour. That is why the cell has to keep returning membrane to its interior.

### Example 3 (harder): how many vesicles must go back

A beta cell returns membrane by endocytosis in smaller vesicles with diameter $100\,\mathrm{nm}$. How many such vesicles must form for the cell to remove all the membrane added by $600$ granules with diameter $300\,\mathrm{nm}$?

**Podatki:** granule diameter $d_1 = 300\,\mathrm{nm}$, endocytic vesicle diameter $d_2 = 100\,\mathrm{nm}$, number of granules $N = 600$
**Iščemo:** the number of endocytic vesicles $N_\mathrm{endo}$

:::formula
The surface area of a sphere is proportional to the square of its diameter: $\dfrac{S_1}{S_2} = \left(\dfrac{d_1}{d_2}\right)^2$, then $N_\mathrm{endo} = N \cdot \dfrac{S_1}{S_2}$
:::

**Rešitev:**

1. Since $S = 4\pi r^2 = \pi d^2$, $\pi$ cancels in the ratio of surface areas, leaving the ratio of the squares of the diameters.
2. Ratio of diameters: $\dfrac{d_1}{d_2} = \dfrac{300}{100} = 3$.
3. Ratio of surface areas: $\dfrac{S_1}{S_2} = 3^2 = 9$. One granule has as much membrane as $9$ small vesicles.
4. Your turn: calculate how many small vesicles the cell needs for all $600$ granules.

:::premisli
What is $N_\mathrm{endo}$?
---
$N_\mathrm{endo} = 600 \cdot 9 = 5400$. The cell must pinch off approximately $5400$ small vesicles to stay the same size. It would be a mistake to calculate with the ratio of diameters ($600 \cdot 3 = 1800$), because membrane is an area, not a length.
:::

## Pogoste napake

- **“Large molecules cross the membrane by diffusion.”** This is what Tina thought. Diffusion through the lipid bilayer is possible only for small non-polar molecules ($\mathrm{O_2}$, $\mathrm{CO_2}$). A protein, a bacterium or a droplet of fluid travels enclosed in a vesicle and never crosses the bilayer.
- **“Proteins for secretion are made by the Golgi apparatus.”** The Golgi apparatus does not assemble proteins, as it has no ribosomes. The chain is assembled by ribosomes on the rough ER; the Golgi apparatus finishes, sorts and packages it.
- **“Exocytosis makes the cell smaller, since it gives something away.”** The opposite is true: the vesicle is built into the cell membrane, so the membrane grows. It is endocytosis that shrinks it. In secretion it is not the membrane that is lost but the contents of the vesicle.
- **“Secretion is passive, since the substance is leaving the cell.”** Both endocytosis and exocytosis use ATP: moving vesicles along the cytoskeleton and reshaping the membrane require energy.
- **“The lysosome secretes substances from the cell.”** The lysosome is a digestive compartment. A substance for secretion travels in secretory vesicles, which contain no digestive enzymes.

## Povzetek

- Exocytosis: a vesicle fuses with the cell membrane and releases its contents to the outside; the membrane grows.
- Endocytosis: the membrane folds inwards and pinches off a vesicle with the captured substance; the membrane shrinks. Types: phagocytosis, pinocytosis, receptor-mediated endocytosis (LDL).
- Both use ATP; the substance does not cross the lipid bilayer.
- The endomembrane system: nuclear envelope, ER, Golgi apparatus, lysosomes, vesicles, cell membrane.
- The route of a protein for secretion: ribosomes on the rough ER → Golgi apparatus (cis → trans) → secretory vesicle → exocytosis.
- Smooth ER: lipids, steroid hormones, detoxification, store of $\mathrm{Ca^{2+}}$. Lysosomes: enzymes at $\mathrm{pH} \approx 5$ break down the captured substance.
- Constitutive secretion goes on all the time; regulated secretion (insulin, neurotransmitters) only after a signal.
- The surface area of a vesicle is proportional to $d^2$: a granule with three times the diameter has nine times as much membrane.

## Drugače: Korak za korakom s številkami

Let us follow $100$ labelled insulin molecules from the pulse-chase experiment (the table in the explanation).

1. **After $3$ minutes** $90$ of them are in the rough ER: the ribosomes have only just assembled them.
2. **After $20$ minutes** $50$ of them are in the Golgi apparatus and $40$ are still in the ER. Some have already moved on to the Golgi apparatus, some are still waiting.
3. **After $40$ minutes** the number in vesicles has risen from $10$ to $40$. On its *trans* side the Golgi apparatus packs them into secretory granules.
4. **After $120$ minutes** $85$ of them are in granules beneath the membrane. There they wait for a signal.
5. **After a meal** glucose rises, $\mathrm{Ca^{2+}}$ rushes into the cell and the granules fuse with the membrane. Each adds $0.283\,\mu\mathrm{m}^2$ of membrane.
6. **If $100$ granules fuse**, that is $100 \cdot 0.283 = 28.3\,\mu\mathrm{m}^2$, which is $\dfrac{28.3}{700} \approx 0.04$, so $4\,\%$ of the cell's surface area.
7. **Endocytosis** returns this membrane. One granule corresponds to $9$ small vesicles (Example 3), so $100 \cdot 9 = 900$ small vesicles.

The numbers at each step show that the route is one-way (ER → Golgi → vesicles) and that the membrane is in balance at the end.

## Drugače: Kot zgodba

Imagine that an insulin molecule is a parcel from an online shop and that you are following it in a parcel-tracking app.

*“Parcel assembled.”* A ribosome on the rough ER joins amino acids together. The chain slips into the interior of the ER, where it folds into the right shape.

*“Parcel on its way to the sorting centre.”* A piece of ER membrane pinches off into a vesicle and carries the protein to the *cis* side of the Golgi apparatus.

*“Parcel at the sorting centre.”* The Golgi apparatus finishes the protein and attaches an address to it. On the *trans* side it packs it into a secretory granule.

*“Parcel in the warehouse, waiting for an order.”* The granule waits just beneath the cell membrane.

*“Order received.”* After lunch blood glucose rises, and $\mathrm{Ca^{2+}}$ ions rush into the cell.

*“Parcel delivered.”* The granule fuses with the cell membrane and the insulin floats away into the blood. The packaging, that is the granule membrane, returns to the cell by endocytosis and is used again.

The second story runs in the opposite direction: a macrophage surrounds a bacterium with its extensions, pinches it off into a vesicle, and the vesicle fuses with a lysosome. There the enzymes “dismantle” the bacterium into building blocks that the cell uses.

## Preveri se

? A macrophage has swallowed a bacterium, and the vesicle containing it has fused with a lysosome. Which statement about lysosomes is correct?
- Lysosomes assemble proteins for secretion.
~ Proteins are assembled by ribosomes on the rough ER. Lysosomes break proteins down.
+ Lysosomes form from the Golgi apparatus and contain enzymes that work in an acidic environment.
- Lysosomes secrete hormones into the blood by exocytosis.
~ Hormones leave in secretory vesicles. The lysosome is the cell's digestive compartment.
> The Golgi apparatus packs digestive enzymes into vesicles that become lysosomes. A pump for $\mathrm{H^+}$ maintains $\mathrm{pH} \approx 5$ in them, at which the enzymes work.

? Vesicle A has diameter $200\,\mathrm{nm}$, vesicle B $100\,\mathrm{nm}$. How many times as much membrane does vesicle A have?
- $2$ times
~ The diameter is indeed twice as large, but membrane is an area, and area grows with the square of the diameter.
+ $4$ times
- $8$ times
~ It is the volume that is eight times as large (the cube of the diameter). The membrane is the surface of the vesicle.
> $\dfrac{S_A}{S_B} = \left(\dfrac{200}{100}\right)^2 = 4$. The surface area of a sphere is proportional to the square of its diameter.

? A student wrote down the route of insulin: (1) ribosomes on the rough ER assemble the chain; (2) a vesicle carries it to the Golgi apparatus; (3) the Golgi apparatus packs it into a lysosome; (4) the lysosome fuses with the cell membrane. Where is the mistake?
- In step 1.
~ This step is correct: proteins for secretion are made on the ribosomes of the rough ER.
- In step 2.
~ This step is correct: vesicles carry proteins from the ER to the *cis* side of the Golgi apparatus.
+ In step 3 (and therefore also in 4).
> Insulin is packed into a secretory granule, which fuses with the membrane when a signal arrives. In a lysosome the enzymes would break it down.

? How do endocytosis and exocytosis compare?
- Both make the cell membrane smaller.
~ Only endocytosis makes the membrane smaller. In exocytosis the vesicle is built into the membrane, so the membrane grows.
- Exocytosis uses no energy, because the substance is leaving the cell.
~ The direction does not matter: moving vesicles and fusing membranes always use ATP.
+ Exocytosis enlarges the membrane, endocytosis shrinks it; both use ATP.
> In exocytosis the vesicle membrane is built into the cell membrane; in endocytosis it is pinched off from it. The cell uses ATP for both.

? Lipid nanoparticles with mRNA from a vaccine enter the cell by endocytosis. What must happen for the cell to make the protein encoded by the mRNA?
- The mRNA must pass from the vesicle into the nucleus.
~ mRNA does not need the nucleus: the ribosomes that read it are in the cytoplasm.
- The nanoparticle must cross the lipid bilayer by diffusion.
~ Such a large particle does not cross the bilayer by diffusion; it enters the cell by endocytosis.
+ The mRNA must escape from the vesicle into the cytosol before the vesicle fuses with a lysosome.
> A vesicle from endocytosis fuses with a lysosome, where enzymes would break the mRNA down. That is why the nanoparticles are made so that in the acidic vesicle they loosen its membrane and release the mRNA into the cytosol.

<<RACUN
vrednost: 0.3/2 | 0.15
vrednost: 4*pi*0.15^2 | 0.283
vrednost: 600*0.283 | 169.8
vrednost: 169.8/700 | 0.24
vrednost: (300/100)^2 | 9
vrednost: 600*9 | 5400
vrednost: (200/100)^2 | 4
vrednost: 100*0.283 | 28.3
vrednost: 28.3/700 | 0.04
vrednost: 100*9 | 900
>>

:::simboli
S | surface area of the vesicle membrane | S = 4\pi r^2 | \mu m^2 | the membrane is the surface of a small sphere
r | radius of the vesicle | r = \dfrac{d}{2} | \mu m
d | diameter of the vesicle | | nm
\pi | the number pi | | – | approximately $3.14$
S_\mathrm{add} | added surface area of the cell membrane | S_\mathrm{add} = N \cdot S_1 | \mu m^2
S_\mathrm{c} | surface area of the cell | | \mu m^2
S_1 | surface area of the membrane of one granule | S_1 = \pi d_1^2 | \mu m^2
S_2 | surface area of the membrane of a small vesicle | S_2 = \pi d_2^2 | \mu m^2
d_1 | diameter of an insulin granule | | nm
d_2 | diameter of an endocytic vesicle | | nm
N | number of granules secreted | | –
N_\mathrm{endo} | number of endocytic vesicles | N_\mathrm{endo} = N \cdot \dfrac{S_1}{S_2} | –
:::
