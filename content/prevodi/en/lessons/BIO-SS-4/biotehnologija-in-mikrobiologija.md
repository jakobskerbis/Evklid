---
izvirnik: 788bceeb8fb9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Pour $200\,\mathrm{mL}$ of lukewarm water into a plastic bottle, add a teaspoon of dried yeast and two teaspoons of grape sugar (glucose). Fasten a balloon over the neck. Prepare two more bottles: one without sugar, and one with sugar that you put in the fridge. After half an hour only the balloon on the first bottle has inflated nicely.

Something in this bottle has been “eating” the sugar and giving off a gas.

In 1976 the Viking probe carried out a similar experiment on Mars. It poured a nutrient solution into a sample of Martian soil and measured whether a gas was released. A gas was indeed released, but most researchers think that it was given off not by living cells but by chemical reactions in the soil. The idea has remained, however: we look for life on other worlds by what microorganisms consume and what they give off.

Microorganisms are not just the cause of diseases. They make bread rise, ferment cabbage and produce medicines. The European Space Agency is developing a closed system in which bacteria and cyanobacteria turn astronauts' waste into oxygen and food.

## Razlaga

**1. Four very different groups.** Microorganisms are organisms that we can see only under a microscope. They do not form a single related group:

| Group | Structure | Genetic material | Example |
|---|---|---|---|
| bacteria | prokaryotic cell | DNA in the nucleoid, plasmids | *E. coli*, cyanobacteria |
| archaea | prokaryotic cell | DNA in the nucleoid | methanogenic archaea |
| protozoa | eukaryotic cell | DNA in the nucleus | amoeba, paramecium |
| viruses | are not cells | DNA or RNA | bacteriophage T4, HIV |

**Bacteria** are prokaryotes: they have no nucleus and no membrane-bound organelles. Their circular DNA lies in a part of the cytoplasm called the **nucleoid**. Many also have small circular DNA molecules, **plasmids**. The cell wall contains **peptidoglycan** (murein). Bacteria reproduce by **binary fission**.

**Archaea** look similar to bacteria, but they are a domain of their own. The lipids in their membrane are attached to glycerol by ether bonds (in bacteria and in us by ester bonds), and their wall has no peptidoglycan. In the transcription and translation of genes they are more similar to eukaryotes than to bacteria. Many live in extreme environments: in hot springs, very salty lakes and oxygen-free mud. We do not know of any archaea that cause disease.

**Protozoa** are single-celled eukaryotes with a nucleus and organelles. They feed on organic substances. An amoeba moves with pseudopodia, a paramecium with cilia. The protozoan *Plasmodium* (a sporozoan) causes malaria.

**Viruses** are not cells. A virus is genetic material (DNA or RNA) in a protein coat, the **capsid**. It has no ribosomes and no metabolism of its own, so it multiplies only in a host cell. Bacteriophage T4 injects its DNA into a bacterium. Following its instructions, the bacterium then assembles new phages and bursts. This is called the **lytic cycle**. HIV is a retrovirus: the enzyme reverse transcriptase transcribes its RNA into DNA, which is then inserted into the DNA of the human cell.

:::premisli
Penicillin hinders the building of peptidoglycan. Would it cure malaria? Would it harm the archaea in a cow's rumen?
---
No and no. *Plasmodium* is a protozoan, a eukaryotic cell without peptidoglycan, and archaea have a wall without it. Penicillin hits only what is characteristic of bacteria, so it also leaves our cells alone.
:::

**2. What microorganisms eat.** Compare five organisms:

| Organism | Carbon source | Energy source |
|---|---|---|
| yeast (a single-celled fungus) | sugar | breakdown of sugar |
| lactic acid bacterium | milk sugar | breakdown of sugar |
| cyanobacterium in a pond | $\mathrm{CO_2}$ | light |
| nitrifying bacterium | $\mathrm{CO_2}$ | oxidation of ammonia |
| methanogenic archaeon in the rumen | $\mathrm{CO_2}$ | reaction of $\mathrm{H_2}$ with $\mathrm{CO_2}$ |

You notice that the columns are not linked. Three organisms build their body from $\mathrm{CO_2}$, but each gets its energy differently. That is why we describe each one with two questions.

- Where does the carbon come from? From $\mathrm{CO_2}$: **autotroph**. From organic substances: **heterotroph**.
- Where does the energy come from? From light: **phototroph**. From chemical reactions: **chemotroph**.

So a cyanobacterium is a photoautotroph, like plants. The nitrifying bacterium and the methanogenic archaeon are chemoautotrophs: they build from $\mathrm{CO_2}$ in complete darkness. Yeast and the lactic acid bacterium are chemoheterotrophs, just like protozoa and us.

The third question is oxygen. **Aerobic** organisms use oxygen to break glucose down to $\mathrm{CO_2}$ and water (cellular respiration). **Anaerobic** ones get energy without oxygen, for example by **fermentation**, which gives considerably less energy. Yeast can do both. Without oxygen it carries out alcoholic fermentation:

$$\mathrm{C_6H_{12}O_6 \rightarrow 2\,C_2H_5OH + 2\,CO_2}$$

Lactic acid bacteria turn glucose into lactic acid and no gas. That is why dough with yeast rises, while yoghurt does not foam.

:::premisli
A closed bottle of water containing only cyanobacteria is placed under a lamp. What happens to the $\mathrm{CO_2}$ and the oxygen in the water? What changes when we turn the lamp off?
---
In the light the cyanobacteria use $\mathrm{CO_2}$ in photosynthesis and give off oxygen. In the dark photosynthesis stops, but cellular respiration goes on: there is less and less oxygen and more and more $\mathrm{CO_2}$.
:::

**3. Growth of bacteria.** A bacterium divides into two, each of these into two, and so on. The time between two successive divisions is the **generation time** $g$. For *E. coli* in nutrient broth at $37\,°\mathrm{C}$ it is about $20\,\mathrm{min}$. Below is a culture that starts with $100$ cells:

:::risba stolpci
opis: Bar chart of the growth of an E. coli culture with a generation time of 20 minutes. Number of cells: at 0 min 100, at 20 min 200, at 40 min 400, at 60 min 800, at 80 min 1600, at 100 min 3200, at 120 min 6400.
podnapis: The number of cells doubles every 20 minutes
os: number of cells
korak: 1000
stolpec: 0 min | 100
stolpec: 20 min | 200
stolpec: 40 min | 400
stolpec: 60 min | 800
stolpec: 80 min | 1600
stolpec: 100 min | 3200
stolpec: 120 min | 6400
:::

The first bars are almost invisible, while the last is far higher than all the others. Each bar is exactly twice as high as the one before. So the number does not increase by the same amount each time, but **doubles**. After $n$ generations, from the initial $N_0$ cells we get

$$N = N_0 \cdot 2^{n}$$

The number of generations is the time divided by the generation time:

$$n = \frac{t}{g}$$

A culture grows like this only as long as it has enough food and space (**exponential phase**). When the food runs out and waste substances build up, growth stops (**stationary phase**).

**4. Microorganisms in the ecosystem.** Without them the cycling of matter would stop.

- **Decomposers.** Bacteria and fungi break down dead organisms to $\mathrm{CO_2}$, ammonia and phosphates, which plants take up again.
- **The nitrogen cycle.** Nitrogen fixers, for example *Rhizobium* in the root nodules of legumes, convert $\mathrm{N_2}$ from the air into ammonia. Nitrifying bacteria oxidise ammonia to nitrate. Denitrifying bacteria return nitrogen to the air.
- **Producers.** Cyanobacteria carry out a large part of the photosynthesis in the sea. More than two billion years ago they were the first to fill the atmosphere with oxygen.
- **Symbiosis.** In a cow's rumen bacteria break down cellulose, and methanogenic archaea make methane from $\mathrm{H_2}$ and $\mathrm{CO_2}$. Bacteria in our intestine produce vitamin K.

**5. Biotechnology.** Biotechnology is the use of organisms or their parts for products and services. Traditional biotechnology is thousands of years old: yeast for bread, wine and beer, lactic acid bacteria for yoghurt, cheese and sauerkraut, acetic acid bacteria for vinegar.

Modern biotechnology intervenes in genes:

- **Recombinant DNA.** We insert the human insulin gene into a plasmid, and the plasmid into the bacterium *E. coli*. In a bioreactor the bacteria produce human insulin for people with diabetes.
- **Enzymes.** Taq polymerase from the bacterium *Thermus aquaticus*, which lives in hot springs, withstands heating to $95\,°\mathrm{C}$. That is why we use it for PCR (the polymerase chain reaction), in which the DNA is heated in every cycle so that the strands separate.
- **Medicines.** Antibiotics are produced by the mould *Penicillium* and by bacteria of the genus *Streptomyces*.
- **Environment.** In sewage treatment plants bacteria break down organic substances from waste water. In biogas plants methanogenic archaea turn manure into methane for fuel.

## Rešeni primeri

### Example 1 (easier): a culture in the laboratory

We inoculate fresh nutrient broth at $37\,°\mathrm{C}$ with $100$ *E. coli* cells. The generation time is $20\,\mathrm{min}$. How many cells are there in the broth after $2$ hours if the culture is in the exponential phase all the time?

**Podatki:** $N_0 = 100$, $g = 20\,\mathrm{min}$, $t = 2\,\mathrm{h}$
**Iščemo:** the number of cells $N$

:::formula
$n = \dfrac{t}{g}$, then $N = N_0 \cdot 2^{n}$
:::

**Rešitev:**

1. We express the time in the same units as $g$: $t = 2\,\mathrm{h} = 120\,\mathrm{min}$.
2. Number of generations: $n = \dfrac{120\,\mathrm{min}}{20\,\mathrm{min}} = 6$.
3. The number doubles in every generation, so we multiply by $2^{6}$: $N = 100 \cdot 2^{6} = 6400$.
4. Answer: after two hours there are $6400$ cells in the broth.

### Example 2: how much gas inflates the balloon

The bottle from the introduction contains $9\,\mathrm{g}$ of glucose. What is the maximum amount of carbon dioxide that forms if the yeast converts all the glucose by alcoholic fermentation? The molar mass of glucose is $180\,\mathrm{g/mol}$, and one mole of gas at room temperature occupies about $24\,\mathrm{L}$.

**Podatki:** $m = 9\,\mathrm{g}$, $M = 180\,\mathrm{g/mol}$, $V_m = 24\,\mathrm{L/mol}$
**Iščemo:** the volume $V$ of the $\mathrm{CO_2}$ formed

:::formula
Alcoholic fermentation: $\mathrm{C_6H_{12}O_6 \rightarrow 2\,C_2H_5OH + 2\,CO_2}$

$V = 2 \cdot \dfrac{m}{M} \cdot V_m$
:::

**Rešitev:**

1. Amount of glucose: $\dfrac{9\,\mathrm{g}}{180\,\mathrm{g/mol}} = 0.05\,\mathrm{mol}$.
2. One molecule of glucose gives two molecules of $\mathrm{CO_2}$, so there is twice as much $\mathrm{CO_2}$: $2 \cdot 0.05\,\mathrm{mol} = 0.1\,\mathrm{mol}$.
3. Volume: $V = 0.1\,\mathrm{mol} \cdot 24\,\mathrm{L/mol} = 2.4\,\mathrm{L}$.
4. Answer: at most $2.4\,\mathrm{L}$ of $\mathrm{CO_2}$ forms. In reality less, because the yeast uses some of the sugar for growth and because some of the gas dissolves in the water.

### Example 3 (harder): bacteria on the space station

An astronaut on the International Space Station is checking whether bacteria grow as fast in weightlessness as on Earth. At $9.00$ there are $500$ cells in the culture, and at $12.30$ there are $64\,000$. The culture is in the exponential phase all the time. What is the generation time?

**Podatki:** $N_0 = 500$, $N = 64\,000$, $t = 3.5\,\mathrm{h}$ (from $9.00$ to $12.30$)
**Iščemo:** the generation time $g$

:::formula
$2^{n} = \dfrac{N}{N_0}$, then $g = \dfrac{t}{n}$
:::

**Rešitev:**

1. By what factor the number has increased: $\dfrac{64000}{500} = 128$.
2. How many times must we double to get $128$? $2^{7} = 128$, so $n = 7$ generations have passed.
3. Time in minutes: $t = 3.5\,\mathrm{h} = 210\,\mathrm{min}$.
4. Generation time: $g = \dfrac{210\,\mathrm{min}}{7} = 30\,\mathrm{min}$.
5. Answer: the bacteria on the station divide every $30\,\mathrm{min}$.

### Example 4: your turn – phages in bacteria

One bacteriophage T4 infects a bacterium. After about $30\,\mathrm{min}$ the bacterium bursts and releases $150$ new phages. Each new phage infects its own bacterium, and there are enough bacteria. How many phages are there after two cycles?

**Podatki:** $N_0 = 1$ phage, $b = 150$ phages from one bacterium, $k = 2$ cycles
**Iščemo:** the number of phages $N$

:::formula
$N = N_0 \cdot b^{k}$
:::

**Rešitev:**

1. After the first cycle: $N = 1 \cdot 150 = 150$ phages.
2. In the second cycle each of these $150$ phages infects its own bacterium, which gives $150$ new ones.
3. Calculate it yourself, then check:

:::premisli
How many phages are there after the second cycle?
---
$N = 1 \cdot 150^{2} = 22500$ phages. We multiply, not add: each phage from the first cycle gives its own $150$.
:::

## Pogoste napake

- **“An antibiotic also cures a viral infection.”** An antibiotic hits the bacterial wall, ribosomes or enzymes. A virus has neither a wall nor ribosomes, so an antibiotic does not work on it.
- **“Archaea are just old bacteria.”** Both groups are prokaryotes, but archaea have a different membrane and wall, and in their genes they are closer to eukaryotes. They are a domain of their own.
- **Adding instead of doubling.** If after six generations you write $100 + 6 \cdot 100$ or $100 \cdot 2 \cdot 6$, you are calculating as if the same number of cells were added each time. The correct expression is $100 \cdot 2^{6}$: every new cell divides again too, so the increase is larger each time.
- **Dividing by the growth factor.** The generation time is $g = \dfrac{t}{n}$. We do not divide the time by the factor $\dfrac{N}{N_0}$, but by the number of doublings $n$.
- **“An autotroph needs light.”** Autotroph only tells us that it gets its carbon from $\mathrm{CO_2}$. Nitrifying bacteria are autotrophs, but they get their energy from ammonia, without light and without giving off oxygen.

## Povzetek

- Microorganisms: bacteria and archaea (prokaryotes, different domains), protozoa (single-celled eukaryotes), viruses (not cells; DNA or RNA in a capsid, multiply only in a host).
- Bacteria: nucleoid, plasmids, wall with peptidoglycan, binary fission. Archaea: different membrane lipids, often extreme environments.
- Metabolism: carbon source (autotroph from $\mathrm{CO_2}$, heterotroph from organic substances) and energy source (phototroph, chemotroph); aerobic respiration or anaerobic fermentation.
- Alcoholic fermentation: $\mathrm{C_6H_{12}O_6 \rightarrow 2\,C_2H_5OH + 2\,CO_2}$; lactic acid fermentation gives no gas.
- Growth: $N = N_0 \cdot 2^{n}$, $n = \dfrac{t}{g}$, only in the exponential phase.
- In the ecosystem: decomposers, the nitrogen cycle (fixers, nitrification, denitrification), cyanobacteria as producers, symbioses.
- Biotechnology: traditional (bread, yoghurt, vinegar) and modern (insulin from recombinant *E. coli*, Taq polymerase for PCR, antibiotics, sewage treatment plants, biogas).

## Drugače: Korak za korakom s številkami

You can answer the question “how many generations have passed?” without a logarithm, just by dividing by $2$. Take a case in which $300$ cells have become $4800$ in $2$ hours.

1. By what factor the number has increased: $\dfrac{4800}{300} = 16$.
2. Divide by $2$ until you reach $1$, and count the steps: $16 \to 8 \to 4 \to 2 \to 1$. That is four steps, so $n = 4$.
3. Check in the opposite direction: $300 \cdot 2^{4} = 4800$.
4. Generation time: $g = \dfrac{120\,\mathrm{min}}{4} = 30\,\mathrm{min}$.

## Drugače: Kot zgodba

A nitrogen atom had been floating in the air for a long time as part of an $\mathrm{N_2}$ molecule.

One day it got into the soil next to the roots of a pea plant. In a root nodule the bacterium *Rhizobium* tore it out of the $\mathrm{N_2}$ molecule and fixed it as ammonia. The atom became part of an amino acid and then of a protein in a pea.

The pea was eaten by a hare. When the hare died, decomposers set to work on it and the atom became ammonia again. In the darkness of the soil nitrifying bacteria oxidised it to nitrate and gained energy in the process. Rain washed the nitrate deeper, into waterlogged soil without oxygen.

There a denitrifying bacterium found it. It used the nitrate instead of oxygen and returned the atom to the air as part of an $\mathrm{N_2}$ molecule. Each step of the cycle was carried out by a different microorganism.

## Preveri se

? Which description fits a virus?
- A prokaryotic cell with a nucleoid and a peptidoglycan wall.
~ That is a bacterium. A virus is not a cell at all; it has neither a wall nor cytoplasm.
- A eukaryotic cell with a nucleus that moves with cilia.
~ That is a protozoan, for example a paramecium. A virus has no nucleus and no organelles for movement.
+ Genetic material (DNA or RNA) in a protein capsid, without ribosomes and without its own metabolism.
- A prokaryotic cell with a membrane made of lipids with ether bonds.
~ That is an archaeon. An archaeon is also a cell with its own metabolism, but a virus is not.
> A virus is not a cell: it is genetic material in a capsid. Because it has no ribosomes or metabolism, it multiplies only in a host cell.

? Why does a doctor not prescribe penicillin for flu?
- Because viruses are too small for the antibiotic to reach them.
~ Size is not the reason. Penicillin hinders the building of the peptidoglycan wall, and a virus has no wall.
- Because flu viruses have become resistant through plasmids.
~ Bacteria have plasmids, not viruses. Penicillin has never worked on viruses.
+ Because a virus has no cell wall and no metabolism of its own that penicillin could hinder.
> Penicillin hinders the building of the bacterial wall. The flu virus is genetic material in a capsid, without a wall, so penicillin does not affect it.

? A bacterium divides every $20\,\mathrm{min}$. Approximately how many cells form from one cell in $10$ hours if it has enough food all the time?
- $30$
~ That is the number of generations ($600 : 20$), not the number of cells. There are $2^{30}$ cells.
- $60$
~ That is $2 \cdot 30$: you multiplied two by the number of generations. The number doubles in every generation, so there are $2^{30}$ cells.
+ about a billion ($10^{9}$)
- $10^{30}$
~ We multiply by $2$, not by $10$: $2^{30}$ is much less than $10^{30}$.
> $n = \dfrac{600\,\mathrm{min}}{20\,\mathrm{min}} = 30$, $N = 1 \cdot 2^{30} \approx 1.07 \cdot 10^{9}$, so about a billion cells.

? In $2$ hours a culture grew from $200$ to $3200$ cells. What is the generation time?
- $7.5\,\mathrm{min}$
~ That is $\dfrac{120}{16}$: you divided the time by the growth factor. First work out how many times the number doubled.
- $60\,\mathrm{min}$
~ In that case there would be only two doublings in $2$ hours, and $200$ cells would become $800$.
+ $30\,\mathrm{min}$
- $120\,\mathrm{min}$
~ That is the whole duration of the experiment. During it the number doubled four times, not once.
> $\dfrac{3200}{200} = 16 = 2^{4}$, so $n = 4$, $g = \dfrac{120\,\mathrm{min}}{4} = 30\,\mathrm{min}$.

? You are planning a base on Mars. You are looking for a microorganism that would make oxygen and food from $\mathrm{CO_2}$ in containers in the light. Which one is suitable?
- Yeast.
~ Yeasts are heterotrophs: they consume sugar and give off $\mathrm{CO_2}$, they do not consume it.
- Nitrifying bacteria.
~ They are autotrophs, but they get their energy from ammonia, not from light, and they consume oxygen.
+ Cyanobacteria.
- Methanogenic archaea.
~ They use $\mathrm{CO_2}$, but live without oxygen and turn $\mathrm{CO_2}$ into methane, not oxygen.
> Cyanobacteria are photoautotrophs: using light they make organic substances from $\mathrm{CO_2}$ and water and give off oxygen, like plants.

<<RACUN
enote: 2*h | 120*min
vrednost: 120/20 | 6
vrednost: 100*2^6 | 6400
kemija: C6H12O6 -> 2 C2H5OH + 2 CO2
molska: C6H12O6 | 180.16
vrednost: 9/180 | 0.05
vrednost: 2*0.05 | 0.1
vrednost: 0.1*24 | 2.4
vrednost: 64000/500 | 128
vrednost: 2^7 | 128
enote: 3.5*h | 210*min
vrednost: 210/7 | 30
vrednost: 1*150^2 | 22500
vrednost: 4800/300 | 16
vrednost: 300*2^4 | 4800
vrednost: 600/20 | 30
vrednost: 2^30 | 1073741824
vrednost: 3200/200 | 16
vrednost: 120/4 | 30
>>

:::simboli
N | number of cells (or phages) | N = N_0 \cdot 2^{n} | – | in the exponential phase
N_0 | initial number of cells (or phages) | | –
n | number of generations (doublings) | n = \frac{t}{g} | –
t | growth time | | min
g | generation time | g = \frac{t}{n} | min | time between two divisions
V | volume of the $\mathrm{CO_2}$ formed | V = 2 \cdot \frac{m}{M} \cdot V_m | L
m | mass of glucose | | g
M | molar mass of glucose | | g/mol
V_m | molar volume of a gas | | L/mol | at room temperature about $24\,\mathrm{L/mol}$
b | number of new phages from one bacterium | | –
k | number of infection cycles | | –
:::
