---
izvirnik: b23b4eacd4df
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before a long jump competition an official digs over the sand in the pit with a spade and then levels it neatly with a rake. In spring a gardener first digs over a bed with a spade, then rakes it so that the soil is fine and level. Two quite different scenes, yet the same thing happens in both: **first a deep operation that loosens and mixes, then a shallow one that crumbles and levels the surface.**

In a field it is the same. We call the first, deep operation **primary tillage** and the second, shallow one **secondary tillage**. But there is also a third way, known to the people who maintain football pitches: they do not dig up the turf but only pierce it with holes so that the soil can breathe while the surface stays covered. In a field the closest thing to this is **conservation tillage**.

From the topic on growth factors you know that roots need water, air, warmth and nutrients. With tillage the farmer directly controls two of them: how much air and how much water stays in the soil. This is why tillage is one of the most expensive and most important decisions in growing field crops.

## Razlaga

**First a picture.** Imagine a vertical section through a field, as if you had cut out a wall with a spade:

:::risba skica
opis: A vertical section through a field with depths in centimetres. From the surface (0 cm) to 8 cm is the seedbed: fine crumbs, 3 to 8 cm thick. From 8 to 30 cm is the plough layer, the tilled layer that reaches down to 25–30 cm. At 30 cm, just below the plough layer, is the thin plough pan, a compacted layer. Below it is the subsoil, untilled soil.
območje: 0; -46 .. 40; 4
pravokotnik: 6; -8 .. 14; 0 | zelena
pravokotnik: 6; -30 .. 14; -8 | ozadje
pravokotnik: 6; -34 .. 14; -30 | rdeča polno
pravokotnik: 6; -44 .. 14; -34 | siva
črta: 6; 0 -> 14; 0 | debelo
napis: 5; 0 | 0 cm | levo
napis: 5; -30 | 30 cm | levo
napis: 15; -2,5 | seedbed: | desno
napis: 15; -5,5 | fine crumbs, 3–8 cm | desno
napis: 15; -17,5 | plough layer: | desno
napis: 15; -20,5 | tilled layer, to 25–30 cm | desno
napis: 15; -32 | plough pan: compacted layer | desno
napis: 15; -39 | subsoil: untilled soil | desno
:::

The **plough layer** is the upper layer that we till every year. The **seedbed** is its topmost, most crumbly part, into which the seed falls. Below the plough layer a **plough pan** often forms: a compacted layer pressed together by the tractor wheels in the furrow and by the base of the plough. Roots and water find it hard to get through.

**Primary tillage** works deep, usually $20$–$30\,\mathrm{cm}$. The most common is **ploughing** with a mouldboard plough: the share cuts off a strip of soil (the furrow slice), and the mouldboard lifts it and turns it over. This buries crop residues, farmyard manure and weed seeds, and loosens the soil. Primary tillage also includes **subsoiling** (loosening to $40$–$60\,\mathrm{cm}$ without turning), which breaks up the plough pan.

**Secondary tillage** is shallow, from a few centimetres to $10\,\mathrm{cm}$. It makes a seedbed out of rough, ploughed soil: it crumbles clods, levels the surface, seals moisture in the soil (a loosened top layer slows the evaporation of water from below) and destroys germinating weeds. The implements are harrows, cultivators, rollers and power harrows. When we combine them in one machine (e.g. a power harrow with a seed drill), we speak of a drill combination, which prepares the seedbed and sows in a single pass.

:::premisli
A farmer ploughed in autumn, but sowing will not be until April. Why does he leave the soil in rough furrows over the winter and not level it with a harrow straight away?
---
A rough surface retains more water and snow, and frost breaks up the clods by itself: the water in them freezes, expands and cracks them. In spring less work is needed for the seedbed. A smooth autumn surface would form a crust and become compacted by spring.
:::

**Overview by steps.** The traditional system begins right after the harvest, on the **stubble** (a field with the lower parts of the stems that remain after the harvest). You can draw it as a table:

| Step | Depth | What it does | Implement |
|---|---|---|---|
| shallow stubble tillage | $5$–$10\,\mathrm{cm}$ | mixes residues with the soil at a shallow depth, triggers weed germination | harrow, cultivator |
| primary (ploughing) | $20$–$30\,\mathrm{cm}$ | turns over and loosens the plough layer | plough |
| secondary | to $10\,\mathrm{cm}$ | makes the seedbed | harrow, roller |
| sowing | $2$–$6\,\mathrm{cm}$ | places the seed | seed drill |

Every pass uses fuel and time, and every wheel compacts the soil. In addition, turned, bare soil is carried away by water during a downpour (**erosion**). Loosened soil also gets more air, so microbes break down organic matter faster.

**Conservation tillage** is the answer to these drawbacks. By convention, tillage is conservation tillage when after sowing **at least $30\,\%$ of the surface is still covered with plant residues**. We do not turn the soil over. From the most to the least intensive tillage we distinguish three levels:

- **reduced tillage**: loosening with a cultivator or chisel plough without turning,
- **strip tillage**: only a narrow strip where the row will go is tilled, the residue stays in between,
- **direct drilling (no-till)**: no tillage; a seed drill with cutting discs opens only a slot for the seed.

The advantages are less erosion, more organic matter and earthworms, more water in the soil and lower fuel consumption. There are also drawbacks: more weeds and greater dependence on herbicides, the soil under the residues warms up more slowly in spring, and pathogens (e.g. of Fusarium diseases in wheat after maize) and slugs can survive on the residues.

:::premisli
Two neighbours switch to direct drilling of maize: one on heavy, wet clay soil in a cold location, the other on light, well-drained soil. Who is likely to notice problems in May, and what kind?
---
Slower emergence. The residues shade the soil and retain water, so wet clay warms up later in spring, while maize needs a warm seedbed to germinate. Conservation tillage works best on lighter, well-drained soils.
:::

**When to till.** The soil must be **workable**: dry enough not to smear and moist enough not to break into hard clods. A simple test: a lump of soil squeezed in your palm shatters into crumbs when it falls to the ground.

**Finally the symbols.** We measure the effect of tillage by the **bulk density** $\rho_v$ (the mass of dry soil per unit volume, including pores) and the **porosity** $P$, the proportion of pores:

$$P = 1 - \frac{\rho_v}{\rho_t}$$

Here $\rho_t \approx 2.65\,\mathrm{g/cm^3}$ is the density of the solid particles (minerals). Loosened soil has a smaller $\rho_v$ and therefore a larger $P$. We measure the residue cover $D$ with a line transect: along a stretched rope with marks we count how many marks have residue under them and divide by the number of all the marks.

## Rešeni primeri

### Example 1: how much soil a plough turns over

A farmer ploughs a field of $1\,\mathrm{ha}$ to a depth of $25\,\mathrm{cm}$. The bulk density of the soil is $1.4\,\mathrm{t/m^3}$. How many cubic metres and how many tonnes of soil does he turn over?

**Podatki:** $A = 1\,\mathrm{ha} = 10\,000\,\mathrm{m^2}$, $h = 25\,\mathrm{cm} = 0.25\,\mathrm{m}$, $\rho_v = 1.4\,\mathrm{t/m^3}$
**Iščemo:** the volume $V$ and the mass $m$ of the plough layer

:::formula
$V = A \cdot h$, $m = \rho_v \cdot V$
:::

**Rešitev:**

1. We convert the depth to metres because the area is in $\mathrm{m^2}$: $25\,\mathrm{cm} = 0.25\,\mathrm{m}$.
2. $V = 10\,000\,\mathrm{m^2} \cdot 0.25\,\mathrm{m} = 2500\,\mathrm{m^3}$.
3. $m = 1.4\,\mathrm{t/m^3} \cdot 2500\,\mathrm{m^3} = 3500\,\mathrm{t}$.
4. Answer: on one hectare the plough lifts and turns over $2500\,\mathrm{m^3}$ or about $3500\,\mathrm{t}$ of soil. This is why ploughing is the most energy-intensive operation in arable farming.

### Example 2: compacted soil in the goalmouth

A groundskeeper of a football pitch measures a bulk density of $1.70\,\mathrm{g/cm^3}$ in the goalmouth, and $1.30\,\mathrm{g/cm^3}$ at the edge of the pitch, where nobody runs. What is the porosity at the two places?

**Podatki:** $\rho_{v,1} = 1.70\,\mathrm{g/cm^3}$ (goalmouth), $\rho_{v,2} = 1.30\,\mathrm{g/cm^3}$ (edge), $\rho_t = 2.65\,\mathrm{g/cm^3}$
**Iščemo:** the porosities $P_1$ and $P_2$

:::formula
$P = 1 - \dfrac{\rho_v}{\rho_t}$
:::

**Rešitev:**

1. Goalmouth: $P_1 = 1 - \dfrac{1.70}{2.65} \approx 0.358$, that is about $36\,\%$ pores.
2. Edge: $P_2 = 1 - \dfrac{1.30}{2.65} \approx 0.509$, that is about $51\,\%$ pores.
3. The difference is approximately $15$ percentage points, and these are mostly large pores through which air and water move.
4. Answer: in the goalmouth there are only about $36\,\%$ pores, at the edge about $51\,\%$. In a field such a compacted layer appears as a plough pan or in wheel tracks, which is why the groundskeeper pierces it and the farmer subsoils it.

### Example 3: is the tillage really conservation tillage, and what does it save

A farm with $35\,\mathrm{ha}$ switches from ploughing to loosening with a cultivator. After sowing they measure the cover three times with a line of $100$ marks each and count $27$, $36$ and $33$ hits. Before, the farm used $22\,\mathrm{L}$ of fuel per hectare for ploughing, $10\,\mathrm{L}$ for the power harrow and $5\,\mathrm{L}$ for sowing; now it uses $9\,\mathrm{L}$ for the cultivator and $5\,\mathrm{L}$ for sowing. Does the tillage meet the criterion for conservation tillage, and how much fuel do they save in one year?

**Podatki:** $A = 35\,\mathrm{ha}$; hits $27$, $36$, $33$ out of $100$ marks each; before $22 + 10 + 5\,\mathrm{L/ha}$; now $9 + 5\,\mathrm{L/ha}$; limit $30\,\%$
**Iščemo:** the average cover $D$ and the annual fuel saving $\Delta G$

:::formula
$D = \dfrac{\text{hits}}{\text{all marks}}$, $\Delta G = (g_\text{before} - g_\text{now}) \cdot A$
:::

**Rešitev:**

1. Average number of hits: $\dfrac{27 + 36 + 33}{3} = 32$, which for $100$ marks means $D = 32\,\%$. A single measurement ($27$) would be below the limit, so we measure several times.
2. $32\,\% \geq 30\,\%$, so it is conservation tillage.
3. Consumption before: $22 + 10 + 5 = 37\,\mathrm{L/ha}$; now: $9 + 5 = 14\,\mathrm{L/ha}$.
4. On the whole farm $37 \cdot 35 = 1295\,\mathrm{L}$ before, $14 \cdot 35 = 490\,\mathrm{L}$ now.
5. Saving: $1295 - 490 = 805\,\mathrm{L}$.
6. Answer: with $32\,\%$ cover the tillage meets the criterion, and the farm saves about $805\,\mathrm{L}$ of fuel per year.

### Example 4: your turn

A four-furrow plough with $35\,\mathrm{cm}$ per furrow has a working width of $1.4\,\mathrm{m}$, the tractor travels at a speed of $7\,\mathrm{km/h}$, and because of turning at the end of the field the time efficiency is $0.8$. How many hours will it take to plough $12\,\mathrm{ha}$?

**Podatki:** $b = 1.4\,\mathrm{m}$, $v = 7\,\mathrm{km/h} = 7000\,\mathrm{m/h}$, $\eta = 0.8$, $A = 12\,\mathrm{ha}$
**Iščemo:** the time $t$

:::formula
$U = b \cdot v \cdot \eta$ (work rate in $\mathrm{m^2/h}$), $t = \dfrac{A}{U}$
:::

**Rešitev:**

1. Theoretical work rate: $1.4 \cdot 7000 = 9800\,\mathrm{m^2/h}$, which is $0.98\,\mathrm{ha/h}$.
2. We take the efficiency into account: $9800 \cdot 0.8 = 7840\,\mathrm{m^2/h} = 0.784\,\mathrm{ha/h}$.
3. Calculate the time yourself, then check:

:::premisli
What is $t = \dfrac{12\,\mathrm{ha}}{0.784\,\mathrm{ha/h}}$?
---
$t \approx 15.3\,\mathrm{h}$, so two long working days for ploughing alone. Sowing with a direct drill would take only a few hours.
:::

## Pogoste napake

- **“Deeper and more often is better.”** Tempting, because loosened soil seems “healthy”. But every pass compacts the soil under the wheels, speeds up the breakdown of humus and exposes the soil to erosion. Till only as deep and as often as the crop and the state of the soil require.
- **“Conservation means that we do not till the soil at all.”** That is only direct drilling. The criterion is the residue cover (at least $30\,\%$), not the absence of machines; loosening without turning is also conservation tillage.
- **“Secondary tillage is just shallower ploughing.”** No: it does not turn the soil over, but crumbles, levels and seals in moisture. The aim is a seedbed, not burying residues.
- **“The finer the seedbed, the better.”** After the first downpour dust sticks together into a **crust** that the seedling cannot break through and water cannot seep through. A good seedbed has crumbs a few millimetres in size.
- **“We till when we have time.”** Soil that is too wet smears and compacts under the plough, soil that is too dry breaks into hard clods. What decides is the workability of the soil, not the calendar.

## Povzetek

- Primary tillage ($20$–$30\,\mathrm{cm}$): ploughing (turns over and loosens the plough layer, buries residues) and subsoiling (breaks up the plough pan).
- Secondary tillage (to $10\,\mathrm{cm}$): harrows, cultivators, rollers; makes a fine-crumbed, level seedbed and seals in moisture.
- Conservation tillage: after sowing at least $30\,\%$ of the surface is covered with residues; reduced tillage, strip tillage, direct drilling.
- Advantages of conservation tillage: less erosion and fuel, more organic matter and water. Drawbacks: weeds, cooler soil in spring, diseases on residues.
- Porosity $P = 1 - \rho_v/\rho_t$, $\rho_t \approx 2.65\,\mathrm{g/cm^3}$; compacted soil has a larger $\rho_v$ and fewer pores.
- Till only workable soil.

## Za izpit

You should be able to state:
- the definitions of plough layer, seedbed, plough pan and stubble, and how a plough pan forms;
- the difference between primary and secondary tillage: depth, purpose, implements, the order of operations in the traditional system;
- the criterion for conservation tillage (after sowing at least $30\,\%$ of the surface covered with residues) and its three levels with the differences;
- the advantages and drawbacks of conservation tillage compared with ploughing, and on which soils it works more easily;
- what soil workability is and what happens when soil that is too wet or too dry is tilled;
- the derivation of $P = 1 - \dfrac{\rho_v}{\rho_t}$ and the calculation of the bulk density, the cover $D$ and the work rate of a machine $U = b \cdot v \cdot \eta$.

### Task 1

In a field you take two undisturbed soil samples with a cylinder of volume $100\,\mathrm{cm^3}$. After drying, the sample from the plough layer has a mass of $135.0\,\mathrm{g}$ and the sample from the plough pan $164.3\,\mathrm{g}$. The plough pan is $6\,\mathrm{cm}$ thick, and the density of the solid particles is $2.65\,\mathrm{g/cm^3}$. (a) Calculate the bulk density and porosity of both layers. (b) How many tonnes of dry soil and how many cubic metres of pores are there in the plough pan on $1\,\mathrm{ha}$? (c) Subsoiling reduces the bulk density of this layer to $1.45\,\mathrm{g/cm^3}$. How thick is the layer after loosening, and how many cubic metres of pores per hectare does it gain?

**Rešitev:**

1. The bulk density is the mass of dry soil per volume of the cylinder: plough layer $\rho_{v,1} = \dfrac{135.0}{100} = 1.35\,\mathrm{g/cm^3}$, plough pan $\rho_{v,2} = \dfrac{164.3}{100} = 1.643\,\mathrm{g/cm^3}$.
2. Porosity of the plough layer: $P_1 = 1 - \dfrac{1.35}{2.65} \approx 0.491$, that is about $49\,\%$.
3. Porosity of the plough pan: $P_2 = 1 - \dfrac{1.643}{2.65} = 0.38$, that is $38\,\%$.
4. Volume of the plough pan per hectare: $V = 10\,000\,\mathrm{m^2} \cdot 0.06\,\mathrm{m} = 600\,\mathrm{m^3}$.
5. Mass of dry soil ($1.643\,\mathrm{g/cm^3} = 1.643\,\mathrm{t/m^3}$): $m = 1.643 \cdot 600 = 985.8\,\mathrm{t}$.
6. Volume of pores before loosening: $0.38 \cdot 600 = 228\,\mathrm{m^3}$.
7. Loosening does not change the mass of solid soil, so $\rho_{v,2} \cdot h = \rho_{v,3} \cdot h'$. The new thickness is $h' = 6 \cdot \dfrac{1.643}{1.45} \approx 6.8\,\mathrm{cm}$.
8. New porosity: $P_3 = 1 - \dfrac{1.45}{2.65} \approx 0.453$.
9. The new volume of the layer is $10\,000 \cdot 0.068 = 680\,\mathrm{m^3}$, and it contains $0.453 \cdot 680 \approx 308\,\mathrm{m^3}$ of pores.
10. Pores gained: $308 - 228 = 80\,\mathrm{m^3}$. Check: the volume of the solid particles does not change, so all the additional pores are equal to the increase in the volume of the layer, $680 - 600 = 80\,\mathrm{m^3}$.
11. Answer: the plough layer has $1.35\,\mathrm{g/cm^3}$ and about $49\,\%$ pores, the plough pan $1.643\,\mathrm{g/cm^3}$ and $38\,\%$ pores. The pan contains $985.8\,\mathrm{t}$ of dry soil and $228\,\mathrm{m^3}$ of pores per hectare. After subsoiling the layer is about $6.8\,\mathrm{cm}$ thick and has about $80\,\mathrm{m^3}$ more pores per hectare.

### Task 2

In spring a farm has to till and sow $48\,\mathrm{ha}$, and the soil is expected to be workable for $6$ working days of $9\,\mathrm{h}$ each. It has one tractor available. System A: ploughing with a plough of working width $2.0\,\mathrm{m}$ at $7\,\mathrm{km/h}$ and a time efficiency of $0.8$ (consumption $24\,\mathrm{L/ha}$), then a drill combination of width $3\,\mathrm{m}$ at $8\,\mathrm{km/h}$ and an efficiency of $0.75$ (consumption $14\,\mathrm{L/ha}$). System B: instead of ploughing, loosening with a cultivator of width $4\,\mathrm{m}$ at $10\,\mathrm{km/h}$ and an efficiency of $0.8$ (consumption $10\,\mathrm{L/ha}$), then the same drill combination. After sowing in system B they measure the cover four times with a line of $60$ marks each and count $17$, $21$, $19$ and $23$ hits. (a) How many hours of work does each system require, and which one can be completed while the soil is workable? (b) How much fuel does system B save? (c) Is system B conservation tillage?

**Rešitev:**

1. Work rate of the plough: $U = 2.0 \cdot 7000 \cdot 0.8 = 11\,200\,\mathrm{m^2/h} = 1.12\,\mathrm{ha/h}$; time $\dfrac{48}{1.12} \approx 42.86\,\mathrm{h}$.
2. Work rate of the drill combination: $U = 3 \cdot 8000 \cdot 0.75 = 18\,000\,\mathrm{m^2/h} = 1.8\,\mathrm{ha/h}$; time $\dfrac{48}{1.8} \approx 26.67\,\mathrm{h}$.
3. Work rate of the cultivator: $U = 4 \cdot 10\,000 \cdot 0.8 = 32\,000\,\mathrm{m^2/h} = 3.2\,\mathrm{ha/h}$; time $\dfrac{48}{3.2} = 15\,\mathrm{h}$.
4. System A: $42.86 + 26.67 = 69.53\,\mathrm{h}$. System B: $15 + 26.67 = 41.67\,\mathrm{h}$.
5. The time available is $6 \cdot 9 = 54\,\mathrm{h}$. System A exceeds the available time by about $15.5\,\mathrm{h}$; system B can be completed with about $12.3\,\mathrm{h}$ to spare.
6. Fuel consumption: A $24 + 14 = 38\,\mathrm{L/ha}$, B $10 + 14 = 24\,\mathrm{L/ha}$. Saving: $(38 - 24) \cdot 48 = 672\,\mathrm{L}$.
7. Cover: the total number of hits is $17 + 21 + 19 + 23 = 80$, the total number of marks $4 \cdot 60 = 240$, so $D = \dfrac{80}{240} \approx 0.333$.
8. $33.3\,\% \geq 30\,\%$, the criterion is met. The first measurement alone ($\dfrac{17}{60} \approx 28.3\,\%$) would be below the limit, so the average of several measurements decides.
9. Answer: system A requires about $69.5\,\mathrm{h}$ and cannot be completed in the $54\,\mathrm{h}$ of workable soil; system B requires about $41.7\,\mathrm{h}$ and can be. System B saves $672\,\mathrm{L}$ of fuel and, with a cover of about $33\,\%$, is conservation tillage (reduced tillage, because we loosen the soil without turning it).

### Task 3

Derive the relationship $P = 1 - \dfrac{\rho_v}{\rho_t}$ from the definitions of porosity and the two densities. Then justify whether this statement is true: “A field that we have not ploughed is under conservation tillage, and a field that we have tilled with a machine is not.”

**Rešitev:**

1. A sample of dry soil has mass $m$ and volume $V$, which is the sum of the volume of the solid particles $V_t$ and the volume of the pores $V_p$: $V = V_t + V_p$.
2. Porosity is the proportion of pores in the total volume: $P = \dfrac{V_p}{V} = \dfrac{V - V_t}{V} = 1 - \dfrac{V_t}{V}$.
3. The bulk density is $\rho_v = \dfrac{m}{V}$, the density of the solid particles $\rho_t = \dfrac{m}{V_t}$. The mass is the same in both, because the air in the pores of a dry sample has no mass worth mentioning.
4. Hence $V = \dfrac{m}{\rho_v}$ and $V_t = \dfrac{m}{\rho_t}$, so $\dfrac{V_t}{V} = \dfrac{\rho_v}{\rho_t}$.
5. We substitute into step 2: $P = 1 - \dfrac{\rho_v}{\rho_t}$. Since $\rho_t$ is almost constant for mineral soils ($\approx 2.65\,\mathrm{g/cm^3}$), a larger $\rho_v$ always means a smaller porosity.
6. The statement is not true in either direction. The criterion for conservation tillage is the cover: after sowing at least $30\,\%$ of the surface must be covered with plant residues, and we do not turn the soil over.
7. First part: giving up ploughing is not enough. If few residues are left after the previous crop, or if we remove them or mix them into the soil by repeated loosening and harrowing, the cover is below $30\,\%$ and the tillage is not conservation tillage, although there was no plough.
8. Second part: a machine does not rule out meeting the criterion. Reduced tillage (a cultivator or chisel plough without turning) and strip tillage do till the soil, but they are conservation tillage if at least $30\,\%$ cover remains. Only direct drilling is without tillage.
9. Conclusion: whether tillage is conservation tillage is decided by the measured residue cover after sowing, not by whether there was a plough or any machine at all in the field.

## Drugače: Z analogijo

Tillage is like preparing a clay tennis court. At the start of the season workers loosen and mix the hard, compacted base: this is primary tillage. Then they smooth the surface with a drag net and roll it so that the ball bounces evenly: this is secondary tillage. During the season, however, they do not dig up the court every week but only sweep and water it; the top layer stays as it is. This is the spirit of conservation tillage: intervene as little as possible, protect the surface.

The analogy has a limit: a court must be level and hard, while a field must stay loose and full of pores. A roller in a field therefore only presses the seedbed lightly, so that the seed makes contact with moist soil.

## Drugače: Uporaba v stroki

An agronomist adviser does not decide about tillage by eye but with measurements. They check compaction with a penetrometer, a rod with a tip that they push into the soil while reading off the resistance: if the resistance rises sharply at a depth of about $30\,\mathrm{cm}$, there is a plough pan there. To confirm this they take an undisturbed sample with a cylinder of volume $100\,\mathrm{cm^3}$, dry it at $105\,°\mathrm{C}$ and weigh it. A sample with a mass of $159\,\mathrm{g}$ means $\rho_v = 1.59\,\mathrm{g/cm^3}$ and only $40\,\%$ pores, so they advise subsoiling, and only to just below the compacted layer, because every centimetre of depth costs fuel. After sowing they measure the residue cover using a rope with $100$ marks; whether it exceeds $30\,\%$ determines whether the farm can claim the tillage as conservation tillage. When planning machinery, they calculate the work rate from the working width, speed and time efficiency and check whether the farm can till all its land in the few days when the soil is workable.

## Preveri se

? After the wheat harvest a farmer leaves the straw on the field, and in autumn only loosens the soil with a cultivator to $15\,\mathrm{cm}$ without turning it. After sowing $40\,\%$ of the surface is covered. What do we call this kind of tillage?
- Direct drilling.
~ In direct drilling we do not till the soil at all; here the farmer loosened it with a cultivator.
+ Conservation tillage.
- Primary tillage by ploughing.
~ Ploughing turns the soil over and buries the residues, so the cover would be almost zero.
- Secondary tillage.
~ Secondary tillage prepares the seedbed after ploughing; here there was no ploughing, and the cover criterion is met.
> The soil is not turned over and after sowing there is more than $30\,\%$ cover, so this is conservation tillage, more precisely reduced tillage.

? Which order of operations is correct in the traditional system for spring barley?
- ploughing in spring → shallow stubble tillage → harrowing → sowing
~ We till the stubble right after the harvest of the preceding crop, in summer, so before ploughing.
- harrowing → ploughing → sowing → shallow stubble tillage
~ A harrow makes a seedbed out of ploughed soil; before ploughing its work would be wasted.
+ shallow stubble tillage → autumn ploughing → spring harrowing → sowing
> First, in summer, we till the stubble at a shallow depth, in autumn we plough, in spring we make the seedbed with a harrow and then sow.

? What happens if a farmer ploughs heavy clay soil when it is too wet?
- Nothing special, the soil just loosens faster.
~ Wet clay does not crumble but smears; it does not loosen.
- The soil breaks into fine crumbs and the seedbed is ready straight away.
~ Crumbs form when the soil is workable. Wet soil sticks together into layers.
+ The furrow slices smear, the soil becomes compacted, and after drying hard clods form.
> Soil that is too wet is not workable: the plough and the wheels knead it, the pores close, and after drying hard clods and a compacted layer remain.

? The bulk density of the soil in a wheel track is $1.59\,\mathrm{g/cm^3}$, the density of the solid particles $2.65\,\mathrm{g/cm^3}$. What is the porosity?
- $60\,\%$
~ This is $\dfrac{\rho_v}{\rho_t}$, the proportion of solid matter. The porosity is the remainder up to $1$.
+ $40\,\%$
- $1.67$
~ This is $\dfrac{\rho_t}{\rho_v}$, the inverted ratio, which is not a proportion at all.
> $P = 1 - \dfrac{1.59}{2.65} = 1 - 0.6 = 0.4$, that is $40\,\%$ pores.

? On a line with $120$ marks there is residue under $42$ marks. Does the tillage meet the criterion for conservation tillage?
- No, because $42$ is less than half of the marks.
~ The criterion is not half but $30\,\%$ cover.
- No, because the cover is $42\,\%$, which is too little.
~ $42$ hits is a percentage only with $100$ marks; here there are $120$. Besides, even $42\,\%$ would be enough.
+ Yes, because the cover is $35\,\%$.
> $D = \dfrac{42}{120} = 0.35 = 35\,\%$, which is more than the limit of $30\,\%$.

:::simboli
P | porosity of the soil | P = 1 - \dfrac{\rho_v}{\rho_t} | – | loosened soil has a higher porosity
\rho_v | bulk density of the soil (with pores) | | g/cm^3 | mass of dry soil per volume including pores
\rho_t | density of the solid particles | | g/cm^3 | about 2.65 g/cm³
V | volume of the plough layer | V = A \cdot h | m^3
A | area of the field | | m^2 | 1 ha = 10 000 m²
h | depth of the plough layer | | m
m | mass of the plough layer | m = \rho_v \cdot V | t
D | residue cover of the soil | D = \dfrac{\text{hits}}{\text{all marks}} | – | conservation tillage: at least 30%
\Delta G | annual fuel saving | \Delta G = (g_\text{before} - g_\text{now}) \cdot A | L
g_\text{before} | fuel consumption per hectare before the change | | L/ha
g_\text{now} | fuel consumption per hectare now | | L/ha
U | work rate of the machine | U = b \cdot v \cdot \eta | m^2/h
b | working width of the machine | | m
v | travel speed | | m/h
\eta | time efficiency | | – | less than 1 because of turning
t | time to till the field | t = \dfrac{A}{U} | h
:::
