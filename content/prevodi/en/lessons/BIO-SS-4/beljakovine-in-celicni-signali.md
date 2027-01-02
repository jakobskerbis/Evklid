---
izvirnik: 321c107fbd45
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before an oral exam your heart suddenly starts pounding and your palms sweat. Another time you skip breakfast, yet in the morning your blood sugar does not fall so low that you would faint. The first is fear, the second hunger. At first sight they have nothing in common.

In both cases liver cells receive a message from outside: adrenaline in fear, glucagon in hunger. Neither of these hormones enters the cell. It hands the message to a protein in the membrane, which passes it on, and in the end the liver breaks down glycogen into glucose. The path inside the cell is almost the same in both cases.

When you understand this path, you also understand why cholera causes severe diarrhoea, how the beta blockers taken by heart patients work, and why a single wrong amino acid causes sickle cell anaemia.

## Razlaga

### The shape of a protein determines its job

Signals in a cell are carried almost entirely by proteins. Each one is a chain of **amino acids** joined by **peptide bonds**. All amino acids have an identical part that builds the backbone of the chain, but they differ in the **side chain** that sticks out from the backbone. When each bond forms, a molecule of water is released. The chain then folds into a precisely determined shape, as if a piece of string tied itself into the same knot every time.

We describe the structure of a protein at four levels:

| Level | What it describes | What holds it together | Example |
|---|---|---|---|
| primary | sequence of amino acids | peptide bonds | insulin, 51 amino acids |
| secondary | α-helix, β-sheet | hydrogen bonds in the backbone | keratin in hair |
| tertiary | three-dimensional shape of one chain | bonds between side chains | myoglobin in muscle |
| quaternary | several chains together | the same weak bonds | haemoglobin, 4 chains |

The shape determines what binds to the protein. Haemoglobin has four chains, two α and two β, and each one binds oxygen. In sickle cell anaemia there is valine instead of glutamic acid at position 6 of the β chain. One replacement out of 146 amino acids changes the surface of the molecule: when there is little oxygen, the molecules stick together into fibres and the red blood cells bend into a sickle.

High temperature or a strong acid **denatures** a protein. They break the weak bonds that hold the shape, while the sequence of amino acids remains. Without the right shape the protein does not work.

:::premisli
Pepsin from the stomach works best at a pH of about 2, while blood has a pH of 7.4. What do you predict if pepsin gets into the blood?
---
Pepsin loses its activity. At a different pH the charge of the side chains changes, some ionic and hydrogen bonds break, and the active site changes shape. The sequence stays the same, but the shape does not.
:::

### Phosphorylation: a switch on a protein

A cell does not make a new protein every time it needs one. It switches a protein that is already made. The most common switch is **phosphorylation**: a phosphate group binds to the protein. It is transferred by an enzyme called a **kinase**, which takes the phosphate from ATP (ATP becomes ADP). The phosphate binds to the –OH group of the amino acid serine, threonine or tyrosine.

The phosphate group carries a strong negative charge. It repels negative and attracts positive side chains nearby, so the shape of the protein changes. In this way the enzyme is switched on or off. The phosphate is removed by another enzyme, a **phosphatase**. The kinase switches, the phosphatase resets.

### Receptors: who receives the message

A **receptor** is a protein to which a signalling molecule (ligand) binds and which changes shape when this happens. The ligand fits the receptor like a key fits a lock.

- Hydrophilic signals (adrenaline, glucagon, insulin) do not pass through the lipid bilayer. Their receptors are in the cell membrane.
- Lipophilic signals (cortisol, oestrogen, testosterone) pass through the membrane. Their receptors are in the cytoplasm or the nucleus.

### The adrenaline pathway: from the receptor to glucose

The pathway is easiest to understand from a picture. Read it from top to bottom.

:::risba skica
opis: The signalling pathway of adrenaline in a liver cell. At the top is the outside of the cell with adrenaline, which binds to a receptor in the membrane. The receptor switches on a G protein on the inner side of the membrane, which switches on adenylate cyclase, which makes cAMP from ATP. Below the membrane arrows lead downwards: cAMP switches on PKA, PKA phosphorylates enzymes, and in the end glycogen is broken down into glucose.
območje: 0; 0 .. 10; 12
enota: 30
napis: 0,3; 11,3 | outside the cell | desno
pravokotnik: 0; 8 .. 10; 8,8 | siva
točka: 1,5; 9,9 | adrenaline | desno | modra
pravokotnik: 1; 7,6 .. 2; 9,2 | modra
napis: 1,5; 7,2 | receptor | pod
krog: 4,5; 7,3 | 0,5 | oranžna
napis: 4,5; 7,3 | G | sredina
pravokotnik: 7; 7,6 .. 8,4; 9 | zelena
napis: 7,7; 7,2 | adenylate cyclase | pod
puščica: 2,1; 7,8 -> 3,9; 7,4
puščica: 5,1; 7,4 -> 6,9; 7,9
napis: 0,3; 5,6 | cytoplasm | desno
napis: 7,7; 5,6 | ATP → cAMP | sredina
puščica: 7,2; 5,1 -> 5,6; 4,4
napis: 5; 4 | PKA switches on | sredina
puščica: 5; 3,5 -> 5; 2,8
napis: 5; 2,4 | phosphorylation of enzymes | sredina
puščica: 5; 1,9 -> 5; 1,2
napis: 5; 0,7 | glycogen → glucose | sredina
:::

1. Outside the cell adrenaline binds to a β receptor (one of the types of adrenaline receptor) in the membrane of the liver cell.
2. The receptor changes shape and switches on a **G protein** on the inner side of the membrane. The G protein has three subunits. When switched off, the α subunit has GDP bound; when it is switched on, it exchanges it for GTP.
3. The α subunit with GTP switches on the enzyme **adenylate cyclase**, which makes **cyclic AMP (cAMP)** from ATP.
4. cAMP binds to **protein kinase A (PKA)** and switches it on.
5. PKA phosphorylates phosphorylase kinase, which phosphorylates glycogen phosphorylase. Glycogen phosphorylase splits glucose units off glycogen.

Adrenaline is the **first messenger**, because it brings the message to the cell. cAMP is a **second messenger**, because it carries the message around the inside of the cell.

Every switch also has a way of being turned off. The α subunit itself breaks down GTP into GDP and switches off. The enzyme phosphodiesterase breaks down cAMP into AMP. Phosphatases remove phosphates. When there is no more adrenaline, the liver calms down within a few minutes.

In the simulation below, “Adrenaline signalling pathway”, put the steps in order. Notice which steps still take place in the membrane and which already in the cytoplasm.

:::premisli
Why is a very small amount of adrenaline in the blood enough for the liver to release a huge amount of glucose?
---
Because the signal is multiplied at every stage. One receptor switches on several G proteins, each adenylate cyclase makes a lot of cAMP, each kinase phosphorylates many molecules. This is called signal amplification; we multiply the factors of the stages.
:::

### Calcium as a second messenger

Another important second messenger is **calcium ions** $\mathrm{Ca^{2+}}$. There are very few of them in the cytoplasm, but many in the extracellular fluid and in the endoplasmic reticulum (ER). Pumps constantly remove them from the cytoplasm.

When a signal opens calcium channels, the ions rush into the cytoplasm down their concentration gradient. With some receptors the G protein switches on an enzyme that makes inositol trisphosphate ($\mathrm{IP_3}$); this opens channels in the ER membrane.

In the cytoplasm $\mathrm{Ca^{2+}}$ binds to the protein **calmodulin** or directly to other proteins and changes their shape. In this way calcium triggers muscle contraction, the release of neurotransmitters at a synapse and the secretion of insulin.

How large the drop in concentration across the membrane is, is given by the ratio:

$$r = \frac{c_{\mathrm{outside}}}{c_{\mathrm{inside}}}$$

## Rešeni primeri

### Example 1 (easier): peptide bonds in insulin

The insulin given to people with diabetes has two chains: chain A has $21$ amino acids, chain B $30$. The chains are joined by two disulfide bridges. How many peptide bonds are there in insulin, and how many molecules of water were released when they formed?

**Podatki:** $n_A = 21$, $n_B = 30$, two disulfide bridges between the chains
**Iščemo:** the number of peptide bonds $N$ and the number of water molecules released

:::formula
A chain of $n$ amino acids has $N = n - 1$ peptide bonds; one molecule of water is released for each bond.
:::

**Rešitev:**

1. Chain A: $N_A = 21 - 1 = 20$, because the last amino acid has no next one to bond with.
2. Chain B: $N_B = 30 - 1 = 29$.
3. Total: $N = 20 + 29 = 49$. The disulfide bridges are not peptide bonds, so we do not count them.
4. One molecule of water is released for each peptide bond, so $49$ molecules.
5. Answer: insulin has $49$ peptide bonds; when they formed, $49$ molecules of water were released.

### Example 2: calcium in a muscle cell

In the extracellular fluid the concentration of $\mathrm{Ca^{2+}}$ is $1.2\,\mathrm{mmol/L}$, and in the cytoplasm of a resting muscle cell it is $0.1\,\mu\mathrm{mol/L}$. After a nerve signal the concentration in the cytoplasm rises to $1\,\mu\mathrm{mol/L}$. How many times greater is the concentration outside before the signal, and how many times after it? By what factor has the concentration in the cytoplasm increased?

**Podatki:** $c_{\mathrm{outside}} = 1.2\,\mathrm{mmol/L}$, $c_1 = 0.1\,\mu\mathrm{mol/L}$ (before the signal), $c_2 = 1\,\mu\mathrm{mol/L}$ (after the signal)
**Iščemo:** the ratios $r_1$ and $r_2$ and the increase in the cytoplasm

:::formula
$r = \dfrac{c_{\mathrm{outside}}}{c_{\mathrm{inside}}}$, both concentrations in the same unit; $1\,\mu\mathrm{mol/L} = 0.001\,\mathrm{mmol/L}$
:::

**Rešitev:**

1. We convert to $\mathrm{mmol/L}$ so that the units are the same: $c_1 = 0.0001\,\mathrm{mmol/L}$, $c_2 = 0.001\,\mathrm{mmol/L}$.
2. Before the signal: $r_1 = \dfrac{1.2}{0.0001} = 12000$.
3. After the signal: $r_2 = \dfrac{1.2}{0.001} = 1200$.
4. Increase in the cytoplasm: $\dfrac{c_2}{c_1} = \dfrac{1}{0.1} = 10$.
5. Answer: before the signal there is $12\,000$ times more calcium outside, and after the signal still $1200$ times more. The concentration in the cytoplasm has increased tenfold, which is a clear signal for the proteins that bind calcium.

### Example 3 (harder): how many receptors for a lot of glucose

A simplified model of a liver cell: one receptor with adrenaline switches on $10$ G proteins. Each switches on an adenylate cyclase, which makes $100$ molecules of cAMP. cAMP binds to the inhibitory part of PKA: four molecules of cAMP release two active PKA subunits, so there is one active subunit for every $2$ cAMP. Each PKA subunit phosphorylates $10$ molecules of phosphorylase kinase, and each of these $10$ molecules of glycogen phosphorylase. Each glycogen phosphorylase splits off $1000$ glucose units.

a) How many glucose units does one switched-on receptor release?
b) How many receptors must bind adrenaline for the cell to release $1.5 \cdot 10^9$ glucose units?

**Podatki:** $f_1 = 10$ (G proteins per receptor), $f_2 = 100$ (cAMP per G protein), $f_3 = \frac{1}{2}$ (PKA subunits per cAMP), $f_4 = 10$, $f_5 = 10$, $f_6 = 1000$; $N_{\mathrm{glc}} = 1.5 \cdot 10^9$
**Iščemo:** the amplification $O$ (glucose units per receptor) and the number of receptors $n_R$

:::formula
$O = f_1 \cdot f_2 \cdot f_3 \cdot f_4 \cdot f_5 \cdot f_6$, then $n_R = \dfrac{N_{\mathrm{glc}}}{O}$
:::

**Rešitev:**

1. G proteins: $1 \cdot 10 = 10$.
2. cAMP: $10 \cdot 100 = 1000$.
3. Active PKA subunits: $\dfrac{1000}{2} = 500$, because two molecules of cAMP are needed for one subunit.
4. Phosphorylase kinase: $500 \cdot 10 = 5000$; glycogen phosphorylase: $5000 \cdot 10 = 50000$.
5. Glucose: $50000 \cdot 1000 = 50000000$, which is $5 \cdot 10^7$ glucose units per receptor. This is the answer to a).
6. For b), divide the required number of glucose units by the amplification of one receptor. Calculate it yourself and check:

:::premisli
What is $n_R = \dfrac{1.5 \cdot 10^9}{5 \cdot 10^7}$?
---
$n_R = 30$. Adrenaline has to bind to only $30$ receptors, and the cell releases one and a half billion glucose units.
:::

## Pogoste napake

- **“Adrenaline enters the cell and breaks down glycogen itself.”** Adrenaline is hydrophilic and does not pass through the membrane. It stays outside and only changes the shape of the receptor. The work in the cell is done by the G protein, cAMP and kinases.
- **“Phosphorylation always switches an enzyme on.”** Through phosphorylation PKA switches glycogen phosphorylase on, but glycogen synthase off. The phosphate only changes the shape; whether the enzyme is then active depends on the enzyme. That is why, in response to adrenaline, the liver breaks down glycogen and at the same time stops building it.
- **“One amino acid more or less changes nothing.”** A single replacement in the β chain of haemoglobin causes sickle cell anaemia. The sequence determines the shape, and the shape determines the function.
- **“For $n$ amino acids there are $n$ peptide bonds.”** A bond is always between two neighbours, and the first and last amino acids have one neighbour each. The correct number is $n - 1$.
- **“The amplifications of the stages are added.”** Each molecule at one stage switches on several molecules at the next, so we multiply the factors. Adding gives a ridiculously small number.

## Povzetek

- A protein is a chain of amino acids with peptide bonds; $n$ amino acids have $n - 1$ bonds.
- Levels of structure: primary (sequence), secondary (α-helix, β-sheet), tertiary (shape of the chain), quaternary (several chains). The shape determines the function; denaturation destroys the shape, the sequence remains.
- A kinase transfers a phosphate from ATP to a protein and switches it on or off; a phosphatase removes the phosphate.
- Hydrophilic hormones bind to receptors in the membrane, lipophilic ones to receptors in the cytoplasm or nucleus.
- Adrenaline pathway: receptor → G protein (exchanges GDP for GTP) → adenylate cyclase (ATP → cAMP) → PKA → phosphorylation of enzymes → breakdown of glycogen.
- $\mathrm{Ca^{2+}}$ is a second messenger: there is little of it in the cytoplasm, a signal lets it in from the surroundings or the ER, and it binds to calmodulin.
- The signal is amplified at every stage; we multiply the factors.

## Drugače: Z analogijo

The adrenaline pathway is like a fire alarm in a big school. Smoke (adrenaline) touches a detector on the ceiling (receptor) and does not enter any classroom. The detector alerts the control panel (G protein), and the panel switches on the bells in all the corridors (cAMP spreads through the cell). In every classroom the teacher leads the class out when the bell rings (kinases phosphorylate enzymes). A single detector gets a thousand people moving: that is amplification.

The alarm must also be switched off. After a few minutes the control panel resets itself (the α subunit breaks down GTP) and the bells fall silent (phosphodiesterase breaks down cAMP). Cholera toxin is like a broken off button: the alarm rings without end.

## Drugače: Iz vsakdanjega življenja

The bus is pulling away right in front of you and you run after it. In a few seconds the following happens:

- The adrenal glands release adrenaline into the blood.
- In the heart adrenaline binds to β receptors. Through the G protein, cAMP and PKA, more calcium channels open in the heart muscle cells. More $\mathrm{Ca^{2+}}$ means a stronger and faster heartbeat.
- In the liver the same pathway (receptor, G protein, cAMP, PKA) releases glucose into the blood so that the muscles have fuel.

Beta blockers occupy the β receptors, so adrenaline cannot bind to them. The heart does not speed up as much under stress. That is why doctors prescribe them for high blood pressure or certain heart rhythm disorders.

## Preveri se

? A doctor explains that in a liver cell cAMP acts as a “second messenger”. What does this mean?
- cAMP is a hormone that the blood brings to the liver.
~ That is the first messenger (adrenaline or glucagon). cAMP is formed only inside the cell.
+ cAMP forms in the cell after the hormone binds to the receptor, and carries the message to enzymes in the cell.
- cAMP is a receptor in the membrane to which adrenaline binds.
~ A receptor is a protein. cAMP is a small molecule made from ATP by adenylate cyclase.
> The first messenger (hormone) stays outside, while the second messenger (cAMP or $\mathrm{Ca^{2+}}$) spreads the message through the cell.

? Which order of events after adrenaline binds to a liver cell is correct?
- receptor → cAMP → G protein → adenylate cyclase → PKA → phosphorylation of enzymes
~ cAMP is made by adenylate cyclase, which is switched on by the G protein. cAMP cannot form before them.
+ receptor → G protein with GTP → adenylate cyclase → cAMP → PKA → phosphorylation of enzymes
- adrenaline enters the cell → PKA → G protein → cAMP → phosphorylation of enzymes
~ Adrenaline is hydrophilic and stays outside the cell; it hands the message to a receptor in the membrane.
> Each link switches on the next one: receptor → G protein → adenylate cyclase (ATP → cAMP) → PKA → phosphorylation.

? In intestinal cells, cholera toxin prevents the α subunit of the G protein from breaking down GTP into GDP. What happens?
- The G protein cannot switch on, so no cAMP is made.
~ Switching on means binding GTP. The toxin prevents switching off, not switching on.
+ The G protein stays switched on, cAMP builds up and the cells endlessly secrete ions and water into the intestine.
- Nothing special, because the signal goes out when the hormone is gone.
~ The signal goes out only if all the links are switched off. The α subunit with GTP stays switched on even without the hormone.
> Without the breakdown of GTP the α subunit keeps switching on adenylate cyclase. High cAMP opens chloride channels through PKA, and water follows the ions into the intestine: severe diarrhoea.

? The β chain of haemoglobin has $146$ amino acids. How many peptide bonds are there in it?
- $146$
~ A bond is between two neighbouring amino acids. The first and last have only one neighbour each, so there is one bond fewer.
+ $145$
- $73$
~ Dividing by $2$ would be right if each amino acid had only one bond. The inner amino acids have two.
- $147$
~ There are never more bonds than amino acids. A chain always has $n - 1$ bonds.
> $N = n - 1 = 146 - 1 = 145$. The same number of water molecules was released when the chain formed.

? One receptor with adrenaline switches on $20$ G proteins. Each of them switches on one adenylate cyclase, which makes $50$ molecules of cAMP. How much cAMP forms when adrenaline binds to $3$ receptors?
- $73$
~ You get this if you add the factors. Each G protein makes its own $50$ cAMP, so we multiply.
- $1000$
~ That is the cAMP for a single receptor. There are three receptors.
+ $3000$
- $150$
~ You left out the G protein stage: each receptor switches on $20$ G proteins, not one.
> $3 \cdot 20 \cdot 50 = 3000$ molecules of cAMP. The amplifications of successive stages multiply.

<<RACUN
vrednost: 21-1 | 20
vrednost: 30-1 | 29
vrednost: 20+29 | 49
vrednost: (12/10)/(1/10000) | 12000
vrednost: 1.2/0.001 | 1200
vrednost: 1/0.1 | 10
vrednost: 10*100/2*10*10*1000 | 50000000
vrednost: 1.5*10^9/(5*10^7) | 30
vrednost: 146-1 | 145
vrednost: 3*20*50 | 3000
enote: 0.000001*mol/L | 0.001*mmol/L
>>

:::simboli
N | number of peptide bonds in the chain | N = n - 1 | – | $N_A$, $N_B$ for chains A and B
n | number of amino acids in the chain | | – | $n_A$, $n_B$ for chains A and B
r | ratio of the $\mathrm{Ca^{2+}}$ concentrations outside and in the cytoplasm | r = \dfrac{c_{\mathrm{outside}}}{c_{\mathrm{inside}}} | – | $r_1$ before the signal, $r_2$ after it
c_{\mathrm{outside}} | concentration of $\mathrm{Ca^{2+}}$ outside the cell | | mmol/L
c_{\mathrm{inside}} | concentration of $\mathrm{Ca^{2+}}$ in the cytoplasm | | mmol/L | $c_1$ before the signal, $c_2$ after it
O | signal amplification | O = f_1 \cdot f_2 \cdot f_3 \cdot f_4 \cdot f_5 \cdot f_6 | – | glucose units per receptor
f_1, f_2, f_3, f_4, f_5, f_6 | amplification factor of an individual stage | | – | how many molecules one molecule switches on
n_R | number of receptors with adrenaline bound | n_R = \dfrac{N_{\mathrm{glc}}}{O} | –
N_{\mathrm{glc}} | number of glucose units released | | –
:::
