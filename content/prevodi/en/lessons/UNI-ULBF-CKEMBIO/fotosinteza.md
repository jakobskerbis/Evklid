---
izvirnik: 2429b352eaf7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a trial field wheat and maize are sown side by side. In a cold spring the wheat grows better. In a hot, dry July, however, the maize fixes considerably more carbon on the same area, although both plants use the same enzyme for fixing $\mathrm{CO_2}$ and the same light reactions. An agronomist planning a crop rotation and a biotechnologist who wants to build the properties of maize into rice both need to know why.

The answer lies in the chemistry. The enzyme RuBisCO, which fixes $\mathrm{CO_2}$, “makes mistakes” and sometimes binds oxygen; in hot weather more often. Maize has an additional mechanism that concentrates $\mathrm{CO_2}$ around RuBisCO, but it uses more ATP for this. The lesson shows where ATP and NADPH come from, how the Calvin cycle uses them and when the additional cost pays off for a C4 plant.

## Razlaga

### Picture 1: the chloroplast

Picture a chloroplast as an elongated capsule with a double envelope. The inside is a dense solution of enzymes, the **stroma**. In it are stacked flattened membrane sacs, the **thylakoids**; a stack of thylakoids is a **granum**. The space inside a thylakoid is the **lumen**.

- In the **thylakoid membrane** the **light reactions** take place: absorption of light, electron transfer, formation of ATP and NADPH.
- In the **stroma** the **Calvin cycle** takes place, which uses ATP and NADPH to reduce $\mathrm{CO_2}$ to sugar.

The overall equation, which you know from secondary school, hides two separate stages:

$$6\,\mathrm{CO_2} + 12\,\mathrm{H_2O} \rightarrow \mathrm{C_6H_{12}O_6} + 6\,\mathrm{O_2} + 6\,\mathrm{H_2O}$$

On the left there are $12$ molecules of water, because all the oxygen $\mathrm{O_2}$ comes from water (proved with the isotope $^{18}\mathrm O$), not from $\mathrm{CO_2}$. The standard Gibbs energy change is about $+2870\,\mathrm{kJ}$ per mole of glucose, that is about $478\,\mathrm{kJ}$ per mole of fixed $\mathrm{CO_2}$.

### Picture 2: pigments and light

**Chlorophyll a** and **chlorophyll b** strongly absorb blue light (around $430\,\mathrm{nm}$) and red light (around $660\,\mathrm{nm}$), but reflect green. **Carotenoids** absorb blue and green and protect against excess light. The pigments are embedded in protein complexes: **antennae** collect the light and pass the energy to the **reaction centre**, where a pair of chlorophyll a molecules gives up an electron.

The energy of one photon is

$$E = \frac{h c}{\lambda}$$

At $680\,\mathrm{nm}$ this is about $176\,\mathrm{kJ}$ per mole of photons. A blue photon has more energy, but the excess is lost as heat in the antenna: in the reaction centre every absorbed photon acts as a “red” one.

### Picture 3: the Z-scheme

We draw electron transfer as a letter Z lying on its side. The vertical direction is the energy of the electron (higher up is a stronger reductant), the horizontal one the sequence of carriers:

:::risba skica
opis: The Z-scheme. The vertical direction is the energy of the electron, the horizontal one the sequence of carriers. An electron goes from water (H₂O, left, slightly above P680) down to P680. A photon lifts it vertically to the excited P680*. From there it descends via PQ and cytochrome b₆f to PC and on to P700. A second photon lifts it vertically to the excited P700*, which is the highest. From there it descends via Fd to NADPH.
območje: -1; 1 .. 18; 12,5
puščica: 1; 3 -> 3; 2
puščica: 3; 2 -> 3; 9 | photon | levo | oranžna debelo
puščica: 3; 9 -> 5; 7,5
puščica: 5; 7,5 -> 7; 6
puščica: 7; 6 -> 9; 4,5
puščica: 9; 4,5 -> 11; 4
puščica: 11; 4 -> 11; 11 | photon | levo | oranžna debelo
puščica: 11; 11 -> 13; 8,7
puščica: 13; 8,7 -> 15; 8
točka: 1; 3 | H_2O | levo
točka: 3; 2 | P680 | desno
točka: 3; 9 | P680* | nad
točka: 5; 7,5 | PQ | nad desno
točka: 7; 6 | b_6f | nad desno
točka: 9; 4,5 | PC | pod
točka: 11; 4 | P700 | desno
točka: 11; 11 | P700* | nad
točka: 13; 8,7 | Fd | nad desno
točka: 15; 8 | NADPH | desno
podnapis: The Z-scheme: the vertical orange arrows are excitations by a photon, the other arrows are electron transfer.
:::

The two vertical arrows are excitations by light.

1. **Photosystem II** (reaction centre **P680**): a photon excites P680, which gives up an electron. The resulting $\mathrm{P680^+}$ is the strongest known biological oxidant and, with the **manganese cluster**, takes electrons from water: $2\,\mathrm{H_2O} \rightarrow \mathrm{O_2} + 4\,\mathrm{H^+} + 4\,e^-$. The protons stay in the lumen.
2. The electron goes to **plastoquinone** (PQ), which moves within the membrane and carries electrons and protons to **cytochrome $b_6f$**. Through the Q cycle this pumps $2$ protons into the lumen for every electron.
3. **Plastocyanin** (PC), a small copper protein in the lumen, carries the electron to **photosystem I** (**P700**).
4. A second photon excites P700. Via **ferredoxin** (Fd) and the enzyme ferredoxin–NADP$^+$ reductase, the electron reduces $\mathrm{NADP^+}$ to **NADPH** on the stromal side.

For every electron from water to NADPH **two photons** are needed, one per photosystem.

**ATP synthase.** The lumen fills with protons (pH about $5$, stroma about $8$). Protons flow back into the stroma through ATP synthase, which makes ATP from ADP and phosphate (**photophosphorylation**, a chemiosmotic mechanism). In chloroplasts the rotating ring of the synthase has $14$ subunits and one revolution gives $3$ ATP, so about $14/3 \approx 4.67$ protons are needed per ATP.

**Cyclic electron flow.** Ferredoxin can return an electron to cytochrome $b_6f$ instead of to $\mathrm{NADP^+}$. Then only a proton gradient, and hence ATP, is formed, but no NADPH. In this way the plant regulates the ratio of ATP to NADPH.

:::premisli
The herbicide DCMU (diuron) blocks the binding site for plastoquinone in photosystem II. What happens to the release of oxygen and the formation of NADPH?
---
Both stop. Electrons from P680 cannot move on, so P680 is not reduced back and water is not oxidised: there is no oxygen. Photosystem I receives no electrons, so there is no NADPH. Cyclic flow around photosystem I can still make ATP for some time.
:::

### Picture 4: the Calvin cycle

Picture the cycle as a circular running track with three stations. One molecule of $\mathrm{CO_2}$ enters on every turn.

1. **Carboxylation.** The enzyme **RuBisCO** (ribulose-1,5-bisphosphate carboxylase/oxygenase) binds $\mathrm{CO_2}$ to ribulose 1,5-bisphosphate (RuBP, $5$ C). The resulting unstable $6$-C product splits into two molecules of **3-phosphoglycerate** ($3$ C). Plants with this first product are called **C3 plants**.
2. **Reduction.** 3-phosphoglycerate is phosphorylated by ATP to 1,3-bisphosphoglycerate, and NADPH reduces it to **glyceraldehyde 3-phosphate** (G3P, a triose phosphate). Per $\mathrm{CO_2}$: $2$ ATP and $2$ NADPH.
3. **Regeneration.** In a series of reactions three molecules of RuBP are regenerated from five triose phosphates, which requires another $1$ ATP per $\mathrm{CO_2}$.

Balance: $3$ ATP and $2$ NADPH per $\mathrm{CO_2}$ fixed. After three turns one triose phosphate is left over, which goes into the synthesis of sucrose (cytosol) or starch (stroma).

### Picture 5: photorespiration and C4 plants

RuBisCO is slow (a few reactions per second) and does not distinguish well between $\mathrm{CO_2}$ and $\mathrm{O_2}$. In **oxygenation** it binds oxygen: one 3-phosphoglycerate and one **2-phosphoglycolate** are formed, and the cell has to process the latter in the chloroplast, peroxisome and mitochondrion. In the process half a molecule of $\mathrm{CO_2}$ is released per oxygenation, and ATP and reducing equivalents are used up. This is **photorespiration**. The ratio of oxygenations to carboxylations $\varphi$ increases with temperature (the solubility of $\mathrm{CO_2}$ falls faster than that of $\mathrm{O_2}$) and when the stomata are closed.

**C4 plants** (maize, sugar cane, millet) separate fixation in space:

- in the **mesophyll cells** the enzyme **PEP carboxylase**, which has no affinity for oxygen, binds $\mathrm{HCO_3^-}$ to phosphoenolpyruvate; oxaloacetate ($4$ C) is formed, and then malate;
- malate travels to the **bundle sheath cells** (wreath-like or Kranz leaf anatomy), where it is decarboxylated; there $\mathrm{CO_2}$ is about ten times more concentrated and RuBisCO hardly oxygenates at all;
- pyruvate returns to the mesophyll, where the enzyme pyruvate phosphate dikinase uses ATP to turn it back into PEP. This step uses $2$ ATP equivalents (ATP $\rightarrow$ AMP).

A C4 plant therefore uses $5$ ATP and $2$ NADPH per $\mathrm{CO_2}$ fixed, but has almost no photorespiration. **CAM plants** (pineapple, cacti) separate the same step in time: they fix $\mathrm{CO_2}$ at night, when the stomata are open, and release it for the Calvin cycle during the day.

:::premisli
Why does a C4 plant have an advantage in a hot and dry climate but not in a cold and wet one?
---
In hot weather $\varphi$ is large, so a C3 plant loses a lot of energy through photorespiration; the C4 mechanism prevents this and pays off despite the two additional ATP. At low temperature there is little photorespiration, but the additional ATP of the C4 plant remains a cost.
:::

## Rešeni primeri

### Example 1 (easier): the energy of photons

Calculate the energy of one photon and of one mole of photons at the wavelengths of the reaction centres, $680\,\mathrm{nm}$ and $700\,\mathrm{nm}$.

**Podatki:** $\lambda_1 = 680\,\mathrm{nm}$, $\lambda_2 = 700\,\mathrm{nm}$, $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$, $c = 2.998 \cdot 10^{8}\,\mathrm{m/s}$, $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$
**Iščemo:** $E$ per photon and $E_\mathrm{m}$ per mole of photons

:::formula
$E = \dfrac{h c}{\lambda}$, $E_\mathrm{m} = N_\mathrm{A} E$
:::

**Rešitev:**

1. At $680\,\mathrm{nm}$: $E = \dfrac{6.626 \cdot 10^{-34} \cdot 2.998 \cdot 10^{8}}{680 \cdot 10^{-9}} \approx 2.92 \cdot 10^{-19}\,\mathrm{J}$.
2. Per mole: $E_\mathrm{m} \approx 2.921 \cdot 10^{-19} \cdot 6.022 \cdot 10^{23} \approx 1.76 \cdot 10^{5}\,\mathrm{J/mol} = 176\,\mathrm{kJ/mol}$.
3. At $700\,\mathrm{nm}$: $E \approx 2.84 \cdot 10^{-19}\,\mathrm{J}$, $E_\mathrm{m} \approx 171\,\mathrm{kJ/mol}$.
4. Answer: a photon at $680\,\mathrm{nm}$ carries $2.92 \cdot 10^{-19}\,\mathrm{J}$ ($176\,\mathrm{kJ/mol}$), at $700\,\mathrm{nm}$ $2.84 \cdot 10^{-19}\,\mathrm{J}$ ($171\,\mathrm{kJ/mol}$). A longer wavelength means less energy, so P700 is excited by slightly weaker photons.

### Example 2: the balance for one molecule of glucose

How many ATP, NADPH, photons and molecules of water are used, and how much $\mathrm{O_2}$ is formed, when a C3 plant without photorespiration synthesises one molecule of glucose? For now consider only linear electron flow.

**Podatki:** Calvin cycle $3$ ATP and $2$ NADPH per $\mathrm{CO_2}$; $2$ electrons per NADPH; $2$ photons per electron; $4$ electrons from $2\,\mathrm{H_2O}$ per $\mathrm{O_2}$; glucose has $6$ C
**Iščemo:** the number of ATP, NADPH, photons, $\mathrm{O_2}$ and oxidised water molecules

:::formula
per $\mathrm{CO_2}$: $3$ ATP, $2$ NADPH, $4\,e^-$, $8$ photons; $2\,\mathrm{H_2O} \rightarrow \mathrm{O_2} + 4\,\mathrm{H^+} + 4\,e^-$
:::

**Rešitev:**

1. Glucose needs $6$ turns of the cycle: $6 \cdot 3 = 18$ ATP and $6 \cdot 2 = 12$ NADPH.
2. Electrons: $12$ NADPH $\cdot\, 2 = 24$ electrons.
3. Photons: $24 \cdot 2 = 48$ photons.
4. Water: $24$ electrons from $12$ molecules of water, $24 / 4 = 6$ molecules of $\mathrm{O_2}$ are formed, which agrees with the overall equation.
5. Answer: $18$ ATP, $12$ NADPH, at least $48$ photons, $12$ molecules of water oxidised and $6$ molecules of $\mathrm{O_2}$. Whether linear flow really gives $18$ ATP we check in the next example.

### Example 3 (harder): the ratio of ATP to NADPH and the efficiency

Linear electron flow pumps $3$ protons per electron into the lumen ($1$ from water, $2$ in cytochrome $b_6f$). ATP synthase needs $14/3$ protons per ATP. Cyclic flow pumps $2$ protons per electron and uses $1$ photon per electron. (a) How many ATP does linear flow give per $\mathrm{CO_2}$ fixed? (b) How many electrons have to go through cyclic flow for there to be enough ATP? (c) How many photons does a C3 plant need per $\mathrm{CO_2}$, and what is the efficiency of converting the energy of photons at $680\,\mathrm{nm}$ into the energy of fixed carbon?

**Podatki:** $3$ H$^+$ per electron (linear), $2$ H$^+$ per electron (cyclic), $14/3$ H$^+$ per ATP, requirement $3$ ATP and $2$ NADPH per $\mathrm{CO_2}$, $1$ photon per cyclic electron, $E_\mathrm{m} = 175.9\,\mathrm{kJ/mol}$, $\Delta G = 478\,\mathrm{kJ}$ per mole of $\mathrm{CO_2}$
**Iščemo:** ATP from linear flow, cyclic electrons, number of photons, efficiency $\eta$

:::formula
$n_\mathrm{ATP} = \dfrac{n_\mathrm{H}}{14/3}$, $\eta = \dfrac{\Delta G}{n_\mathrm{f}\, E_\mathrm{m}}$
:::

**Rešitev:**

1. For $2$ NADPH, $4$ electrons are needed through linear flow, and they pump $4 \cdot 3 = 12$ protons.
2. (a) $n_\mathrm{ATP} = \dfrac{12}{14/3} = \dfrac{18}{7} \approx 2.57$ ATP. This is less than the required $3$.
3. (b) Shortfall: $3 - \dfrac{18}{7} = \dfrac{3}{7} \approx 0.43$ ATP, which requires $\dfrac{3}{7} \cdot \dfrac{14}{3} = 2$ protons. Cyclic flow gives $2$ protons per electron, so $1$ cyclic electron is needed.
4. (c) Photons: linear flow $4 \cdot 2 = 8$, cyclic flow $1$, in total $9$ photons per $\mathrm{CO_2}$.
5. Efficiency: $\eta = \dfrac{478}{9 \cdot 175.9} \approx 0.302$.
6. Answer: linear flow gives only about $2.57$ ATP per $\mathrm{CO_2}$, so one electron per $\mathrm{CO_2}$ has to go through cyclic flow; the plant needs about $9$ photons per $\mathrm{CO_2}$ and converts about $30\,\%$ of the energy of red light into chemical energy. In the field the efficiency relative to all sunlight is only about $1$ to $2\,\%$, because most of the spectrum is not absorbed, part is reflected and the plant uses energy for respiration.

### Example 4: your turn – a photobioreactor with algae

In a tubular photobioreactor a green alga is grown to obtain protein. The measured rate of oxygen release is $2.4\,\mathrm{mmol}$ per litre per hour. Assume that one $\mathrm{CO_2}$ is fixed for every $\mathrm{O_2}$ and that the algae do not photorespire. How much $\mathrm{CO_2}$ is fixed and how much glucose (as a biomass equivalent) is formed per litre per hour? What is the minimum number of photons of red light needed?

**Podatki:** rate of $\mathrm{O_2}$ $2.4\,\mathrm{mmol/(L\,h)}$, ratio $\mathrm{O_2} : \mathrm{CO_2} = 1 : 1$, $M(\mathrm{C_6H_{12}O_6}) = 180\,\mathrm{g/mol}$, $9$ photons per $\mathrm{CO_2}$
**Iščemo:** the rate of $\mathrm{CO_2}$ fixation, the formation of glucose, the photons needed

:::formula
glucose $= \dfrac{n(\mathrm{CO_2})}{6}$, $m = n M$, photons $= 9\,n(\mathrm{CO_2})$
:::

**Rešitev:**

1. Fixed $\mathrm{CO_2}$: $2.4\,\mathrm{mmol/(L\,h)}$.
2. Glucose: $\dfrac{2.4}{6} = 0.4\,\mathrm{mmol/(L\,h)}$, which is $0.4 \cdot 180 = 72\,\mathrm{mg/(L\,h)}$.
3. Now calculate the minimum amount of photons needed and think about why the reactor is made of thin tubes.

:::premisli
How many photons, and why thin tubes?
---
$9 \cdot 2.4 = 21.6\,\mathrm{mmol}$ of photons per litre per hour. In a dense culture light weakens quickly, so the tubes are thin (a few centimetres): all the cells must get enough light, otherwise the dark cells only respire and use up the sugar that has been formed.
:::

## Pogoste napake

- **“The oxygen comes from $\mathrm{CO_2}$.”** All the $\mathrm{O_2}$ is formed by the oxidation of water in photosystem II; the carbon and oxygen from $\mathrm{CO_2}$ stay in the sugar (and in the water on the right-hand side of the equation).
- **“The Calvin cycle is a dark reaction and runs at night.”** The cycle needs ATP and NADPH as they are being formed, and in addition light activates several of its enzymes (via thioredoxin and the pH of the stroma). At night it stops.
- **“One electron, one photon.”** In linear flow two photons are needed per electron, one in each photosystem.
- **“C4 plants do not use RuBisCO.”** They use it in the bundle sheath cells; PEP carboxylase only fixes $\mathrm{CO_2}$ beforehand and concentrates it.
- **“Linear flow gives just enough ATP.”** It gives about $2.57$ ATP per $2$ NADPH, while the Calvin cycle needs $3$; the difference is covered by cyclic flow.

## Povzetek

- Light reactions in the thylakoid membrane: PSII (P680) oxidises water and releases $\mathrm{O_2}$, PQ, cytochrome $b_6f$, PC, PSI (P700), Fd, NADPH; two photons per electron.
- The proton gradient (acidic lumen) drives ATP synthase, about $14/3$ H$^+$ per ATP; cyclic flow around PSI gives only ATP.
- The Calvin cycle in the stroma: carboxylation by RuBisCO, reduction to G3P, regeneration of RuBP; $3$ ATP and $2$ NADPH per $\mathrm{CO_2}$.
- Photorespiration: oxygenation of RuBP, loss of $\mathrm{CO_2}$ and energy, increases with temperature.
- C4: PEP carboxylase in the mesophyll, decarboxylation in the bundle sheath, $5$ ATP and $2$ NADPH per $\mathrm{CO_2}$, almost no photorespiration; CAM separates the steps in time.
- At least about $9$ photons per $\mathrm{CO_2}$ in C3, efficiency in red light about $30\,\%$.

## Za izpit

You should be able to describe:

- the sequence of carriers in the Z-scheme, where $\mathrm{O_2}$, protons and NADPH are formed and where the lumen is acidic;
- the chemiosmotic formation of ATP and the role of cyclic electron flow;
- the three phases of the Calvin cycle with the enzyme RuBisCO, the products and the balance of ATP and NADPH;
- what photorespiration is, why it increases with temperature and why it is wasteful;
- the C4 mechanism (enzymes, cells, cost) and how it differs from CAM;
- the calculation of the energy of a photon and of the number of photons per $\mathrm{CO_2}$ fixed.

### Task 1

For a C3 plant assume that there are $\varphi$ oxygenations per carboxylation, that each oxygenation uses as much ATP and NADPH as a carboxylation and that it releases $0.5$ of a molecule of $\mathrm{CO_2}$. Without photorespiration it needs $9$ photons per $\mathrm{CO_2}$. A C4 plant has no photorespiration but uses $5$ ATP and $2$ NADPH per $\mathrm{CO_2}$; the proton balance is as in Example 3. (a) How many photons does a C4 plant need per $\mathrm{CO_2}$? (b) How many photons does a C3 plant need per net $\mathrm{CO_2}$ fixed at $\varphi = 0.15$ (cold) and $\varphi = 0.4$ (hot)? (c) At what $\varphi$ are the two types equally efficient?

**Rešitev:**

1. (a) Linear flow for $2$ NADPH: $8$ photons and $\dfrac{18}{7}$ ATP. ATP shortfall: $5 - \dfrac{18}{7} = \dfrac{17}{7} \approx 2.43$.
2. Protons for the shortfall: $\dfrac{17}{7} \cdot \dfrac{14}{3} = \dfrac{34}{3} \approx 11.33$; cyclic electrons: $\dfrac{34}{3} / 2 = \dfrac{17}{3} \approx 5.67$, and the same number of photons.
3. C4 plant: $8 + \dfrac{17}{3} = \dfrac{41}{3} \approx 13.67$ photons per $\mathrm{CO_2}$.
4. (b) C3 plant: for $1 + \varphi$ RuBisCO reactions it uses $9\,(1 + \varphi)$ photons, and in net terms it fixes $1 - \dfrac{\varphi}{2}$ molecules of $\mathrm{CO_2}$. Photons per net $\mathrm{CO_2}$: $n = \dfrac{9\,(1 + \varphi)}{1 - \varphi/2}$.
5. At $\varphi = 0.15$: $n = \dfrac{9 \cdot 1.15}{0.925} \approx 11.19$, less than C4.
6. At $\varphi = 0.4$: $n = \dfrac{9 \cdot 1.4}{0.8} = 15.75$, more than C4.
7. (c) The equation $\dfrac{9\,(1 + \varphi)}{1 - \varphi/2} = \dfrac{41}{3}$ gives $9 + 9\varphi = \dfrac{41}{3} - \dfrac{41}{6}\varphi$, so $\varphi \left(9 + \dfrac{41}{6}\right) = \dfrac{14}{3}$ and $\varphi = \dfrac{28}{95} \approx 0.295$.
8. Answer: a C4 plant needs about $13.7$ photons per $\mathrm{CO_2}$; a C3 plant about $11.2$ in the cold and $15.75$ in the heat; the break-even point is at $\varphi \approx 0.29$, which roughly corresponds to leaf temperatures of about $25$ to $30\,^\circ\mathrm{C}$. This is why wheat does better in a cold spring and maize in a hot summer.

### Task 2

Describe in detail the path of an electron from water to NADPH and explain how the proton gradient is formed. Justify why the plant needs cyclic electron flow, and explain what happens to the ratio of ATP to NADPH if the consumption of NADPH stops.

**Rešitev:**

1. A photon excites P680 in photosystem II; the electron goes to pheophytin and the plastoquinones $\mathrm{Q_A}$ and $\mathrm{Q_B}$. $\mathrm{P680^+}$ receives an electron from a tyrosine, and the tyrosine from the manganese cluster, which after four steps oxidises two molecules of water to $\mathrm{O_2}$ and releases $4$ H$^+$ into the lumen.
2. The reduced plastoquinol passes its electrons to cytochrome $b_6f$ and releases its protons into the lumen; altogether the Q cycle pumps $2$ H$^+$ per electron. Plastocyanin carries the electron to $\mathrm{P700^+}$.
3. A photon excites P700; the electron goes via iron–sulfur centres to ferredoxin and via the reductase to $\mathrm{NADP^+}$; this uses up a proton from the stroma, which increases the gradient further.
4. Gradient: the lumen gains protons from water and from the Q cycle, while the stroma loses them; the pH difference is about $3$ units. The protons return through ATP synthase.
5. Cyclic flow: linear flow gives $18/7$ ATP per $2$ NADPH, while the Calvin cycle needs $3$ ATP. Electrons from ferredoxin return to cytochrome $b_6f$; only additional protons and ATP are formed.
6. If the consumption of NADPH stops (e.g. closed stomata, no $\mathrm{CO_2}$), $\mathrm{NADP^+}$ is used up, ferredoxin stays reduced and electrons accumulate. The plant switches to cyclic flow and releases the excess energy as heat (non-photochemical quenching); otherwise reactive oxygen species form and damage photosystem II.

## Drugače: Z analogijo

The light reactions are like a hydroelectric power station with two pumps. Water (electrons) is lifted up a hill by the first pump (PSII), runs down a channel through a turbine (cytochrome $b_6f$), which in doing so lifts water into a storage basin (protons into the lumen), and then the second pump (PSI) lifts it even higher, from where it runs into the NADPH reservoir. The storage basin with the water flowing back through a second turbine is ATP synthase. Cyclic flow is a bypass back to a point before the turbine: there is no new NADPH, but there are more protons and ATP.

The Calvin cycle is a conveyor belt in a factory that loads one carbon atom each time. The belt must not run empty, so five out of six products are returned to the start as new belt (regeneration of RuBP). RuBisCO is a slow worker who occasionally grabs the wrong part (oxygen); C4 puts another worker in front of him who hands him only the right part, but for a payment of two ATP.

## Drugače: Uporaba v stroki

- **Agriculture and plant breeding.** The choice between wheat (C3) and maize or sorghum (C4) according to the climate; research projects are trying to introduce Kranz leaf anatomy and C4 enzymes into rice.
- **Herbicides.** Diuron and atrazine block the $\mathrm{Q_B}$ site in photosystem II; paraquat intercepts electrons from photosystem I and forms reactive oxygen species. Weed resistance is often a point mutation of the D1 protein.
- **Measuring chlorophyll fluorescence.** Within a few seconds portable fluorometers estimate the maximum quantum yield of photosystem II ($F_\mathrm{v}/F_\mathrm{m}$, about $0.8$ in a healthy leaf). In this way stress due to drought, cold or pollution is detected before it is visible.
- **Algal biotechnology.** Photobioreactors for obtaining protein, pigments (astaxanthin, carotenoids) and fats; the design of the reactor (thin tubes, plates) is adapted to the penetration of light and the supply of $\mathrm{CO_2}$.

## Drugače: Bolj natančno

**Redox potentials.** The Z-scheme is drawn on the scale of redox potentials: the couple $\mathrm{O_2/H_2O}$ has about $+0.82\,\mathrm{V}$, $\mathrm{NADP^+/NADPH}$ about $-0.32\,\mathrm{V}$. The difference of $1.14\,\mathrm{V}$ for two electrons means $\Delta G = -n F \Delta E$, about $220\,\mathrm{kJ}$ per mole of NADPH. Per mole of electrons this is about $110\,\mathrm{kJ}$, while a photon at $680\,\mathrm{nm}$ brings $176\,\mathrm{kJ/mol}$. Thermodynamically one photon would be enough, but charge separation has to be fast and irreversible, which uses up a large part of the energy. One reaction centre cannot create at the same time an oxidant as strong as $\mathrm{P680^+}$ and a reductant as strong as excited P700. That is why there are two.

**Regulation of the Calvin cycle.** In the light the pH of the stroma (about $8$) and the concentration of $\mathrm{Mg^{2+}}$ increase, which activates RuBisCO. Thioredoxin, reduced by ferredoxin, activates several enzymes of the cycle (e.g. phosphoribulokinase). The cycle therefore runs only when the light reactions supply ATP and NADPH.

## Preveri se

? Which of these carriers does not belong in the Z-scheme of linear electron flow?
- plastocyanin
~ Plastocyanin carries electrons from cytochrome $b_6f$ to PSI.
- ferredoxin
~ Ferredoxin accepts an electron from PSI and gives it to the reductase.
+ cytochrome c oxidase
- plastoquinone
~ Plastoquinone carries electrons from PSII to cytochrome $b_6f$.
> Cytochrome c oxidase is the last complex of the respiratory chain in the mitochondrion, not part of photosynthesis.

? What is the minimum number of photons that a C3 plant without photorespiration needs to synthesise one molecule of glucose if you count cyclic flow as well ($9$ photons per $\mathrm{CO_2}$)?
- $9$
~ This is the number for one $\mathrm{CO_2}$; glucose has $6$ carbon atoms.
- $48$
~ This holds only for linear flow, which does not give enough ATP.
+ $54$
- $24$
~ $24$ is the number of electrons, not of photons.
> $6 \cdot 9 = 54$ photons.

? On a hot and dry day a plant closes its stomata. What is the direct consequence in a C3 plant?
- Photorespiration decreases because there is less oxygen.
~ Oxygen is formed in the leaf by photosynthesis; with closed stomata it accumulates, while $\mathrm{CO_2}$ is used up.
+ The ratio of $\mathrm{CO_2}$ to $\mathrm{O_2}$ in the leaf falls, so photorespiration increases.
- The Calvin cycle speeds up because there is more ATP.
~ Without $\mathrm{CO_2}$ the cycle slows down; ATP accumulates but does not help.
- Photosystem II starts to fix $\mathrm{CO_2}$.
~ Photosystem II oxidises water; $\mathrm{CO_2}$ is fixed only by RuBisCO (in C4 also by PEP carboxylase).
> Closed stomata prevent the supply of $\mathrm{CO_2}$, the oxygen from photosynthesis stays in the leaf, and RuBisCO oxygenates more often.

? A student calculated the ATP per $\mathrm{CO_2}$ from linear flow: (1) $2$ NADPH need $4$ electrons; (2) each electron pumps $3$ protons, in total $12$; (3) ATP synthase needs $3$ protons per ATP; (4) $4$ ATP are formed, more than enough. Which step is wrong?
- step 1
~ Each NADPH needs $2$ electrons: correct.
- step 2
~ $1$ proton from water and $2$ from the Q cycle: correct.
+ step 3
- step 4
~ Step 4 is only the consequence of the mistake before it.
> The ring of the chloroplast ATP synthase has $14$ subunits, so $14/3 \approx 4.67$ protons are needed per ATP and only about $2.57$ ATP are formed.

? A photobioreactor with algae is illuminated with red LEDs ($680\,\mathrm{nm}$) that emit $1.0\,\mathrm{mol}$ of photons per hour, and the culture absorbs $60\,\%$ of them. What is the maximum amount of $\mathrm{CO_2}$ that it fixes in one hour at $9$ photons per $\mathrm{CO_2}$?
- about $0.11\,\mathrm{mol}$
~ You have to take into account that the culture absorbs only $60\,\%$ of the photons.
+ about $0.067\,\mathrm{mol}$
- about $0.6\,\mathrm{mol}$
~ This is the number of photons absorbed, not of $\mathrm{CO_2}$ molecules; you have to divide by $9$.
- about $5.4\,\mathrm{mol}$
~ You divide by the number of photons per $\mathrm{CO_2}$, not multiply.
> $1.0 \cdot 0.6 / 9 \approx 0.067\,\mathrm{mol}$ of $\mathrm{CO_2}$ per hour.

:::simboli
E | energy of a photon | E = \frac{h c}{\lambda} | J
E_\mathrm{m} | energy of a mole of photons | E_\mathrm{m} = N_\mathrm{A} E | kJ/mol
h | Planck constant | | J\,s
c | speed of light | | m/s
\lambda | wavelength | | nm
\lambda_1, \lambda_2 | wavelengths of the reaction centres | | nm
N_\mathrm{A} | Avogadro constant | | mol^{-1}
n_\mathrm{ATP} | number of ATP | n_\mathrm{ATP} = \frac{n_\mathrm{H}}{14/3} | –
n_\mathrm{H} | number of protons pumped | | –
n_\mathrm{f} | number of photons per $\mathrm{CO_2}$ | | –
\eta | energy conversion efficiency | \eta = \frac{\Delta G}{n_\mathrm{f} E_\mathrm{m}} | –
\Delta G | Gibbs energy change per mole of $\mathrm{CO_2}$ | | kJ/mol | about 478
\varphi | ratio of oxygenations to carboxylations | | –
n | amount of molecules or photons | | mol | in Task 1 the number of photons per net $\mathrm{CO_2}$
m | mass | m = n M | g
M | molar mass | | g/mol
e | electron | | | in the notation $e^-$
:::
