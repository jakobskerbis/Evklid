---
izvirnik: 9cce29a94eab
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On hearing news about the search for life on Mars, a classmate says: “The Martian atmosphere has almost no oxygen. At most, bacteria that ferment could survive there. Respiration without oxygen does not exist.”

It sounds logical, since a human cannot survive even a few minutes without oxygen. But microbes are far more inventive than we are at obtaining energy. Some “breathe” nitrate, sulfate or iron ions. Others eat hydrogen and rocks. Still others live on light. These are exactly the possibilities that astrobiologists study when they assess whether anything could be alive beneath the surface of Mars or in the ocean under the ice of Jupiter's moon Europa.

By the end of this lesson you will be able to answer your classmate with arguments and with numbers.

## Razlaga

**Starting point: aerobic respiration, which you already know.** In respiration the cell breaks glucose down to $\mathrm{CO_2}$. The electrons from glucose are first loaded onto the carrier $\mathrm{NAD^+}$, which becomes $\mathrm{NADH}$. $\mathrm{NADH}$ then passes them to the **electron transport chain** in the cell membrane. In prokaryotes this chain is in the cytoplasmic membrane, since they have no mitochondria. At the end of the chain the electrons are accepted by oxygen, which is reduced to water in the process.

As they travel along the chain, the electrons lose energy. The cell uses it to pump protons across the membrane. When the protons flow back through the enzyme ATP synthase, ATP is produced. This is called **oxidative phosphorylation**.

We will describe each type of metabolism with the same three questions and compare it with aerobic respiration:

1. Where does the energy come from (a chemical compound or light)?
2. What gives up the electrons (the **electron donor**)?
3. What accepts them in the end (the **terminal electron acceptor**)?

**Fermentation: no chain.** The first difference is a big one: in fermentation there is no external acceptor. Glucose is broken down to pyruvate in **glycolysis**. This produces 2 ATP, and it does so directly, by transferring a phosphate group from an organic molecule to ADP. This is called **substrate-level phosphorylation**. There is no electron transport chain and no proton gradient here.

$\mathrm{NADH}$ from glycolysis has to hand its electrons over to something. It gives them to pyruvate itself or to a product formed from it. This is how lactic acid, ethanol, acetic acid or other products that the microbe excretes are formed. The terminal electron acceptor is therefore an organic molecule from the cell itself.

:::premisli
The conversion of pyruvate into lactic acid yields no ATP at all. Why does the cell carry it out anyway?
---
Because in this way $\mathrm{NADH}$ gives up its electrons and $\mathrm{NAD^+}$ is formed again. Without $\mathrm{NAD^+}$ glycolysis would stop, and with it the only source of ATP in fermentation.
:::

**Anaerobic respiration: the same chain, a different acceptor.** Now the difference from aerobic respiration is smaller. The electron transport chain and ATP synthase work in the same way, only at the end it is not oxygen that accepts the electrons. They are accepted by nitrate ($\mathrm{NO_3^-}$), sulfate ($\mathrm{SO_4^{2-}}$), the iron ion $\mathrm{Fe^{3+}}$, fumarate or even $\mathrm{CO_2}$. So your classmate's claim is not true: respiration without oxygen does exist.

How much energy a particular acceptor gives is indicated by the **standard redox potential** $E_0'$. This is a measure of how strongly a compound pulls electrons towards itself (at pH 7). Electrons “fall” from a compound with a more negative $E_0'$ to a compound with a more positive one. The greater the height of the fall $\Delta E_0'$, the more energy is released:

$$\Delta G_0' = -n\,F\,\Delta E_0'$$

Here $n$ is the number of electrons transferred, $F = 96.485\,\mathrm{kJ/(V\cdot mol)}$ is the Faraday constant, and $\Delta E_0' = E_0'(\text{acceptor}) - E_0'(\text{donor})$.

The redox scale, from the most negative to the most positive $E_0'$:

| Couple (oxidised/reduced form) | $E_0'$ [V] | Role |
|---|---|---|
| $2\mathrm{H^+}/\mathrm{H_2}$ | $-0.42$ | strong donor |
| $\mathrm{NAD^+}/\mathrm{NADH}$ | $-0.32$ | donor in respiration |
| $\mathrm{SO_4^{2-}}/\mathrm{H_2S}$ | $-0.22$ | weak acceptor |
| $\mathrm{NO_3^-}/\mathrm{NO_2^-}$ | $+0.42$ | good acceptor |
| $\mathrm{O_2}/\mathrm{H_2O}$ | $+0.82$ | best acceptor |

:::premisli
The bacterium *Escherichia coli* can respire with oxygen or with nitrate. What will it use if both are available? Predict, and justify your answer with the scale.
---
Oxygen. Its $E_0'$ is higher, so the fall of electrons from $\mathrm{NADH}$ is greater and more energy is released for ATP. *E. coli* therefore switches on the genes for nitrate respiration only when oxygen runs out.
:::

**Chemolithotrophy: a different donor.** Until now the electrons have come from organic substances; such organisms are called **chemoorganotrophs**. **Chemolithotrophs**, by contrast, take electrons from inorganic substances: hydrogen $\mathrm{H_2}$, hydrogen sulfide $\mathrm{H_2S}$, ammonia or $\mathrm{Fe^{2+}}$. The electron transport chain and ATP synthase remain. Most chemolithotrophs are also **autotrophic**: they get their carbon from $\mathrm{CO_2}$, not from organic substances. An example is the methanogenic archaea, which use hydrogen to reduce $\mathrm{CO_2}$ to methane. This is why astrobiologists are interested in every trace of methane in the Martian atmosphere.

**Photosynthesis: a different energy source.** In **phototrophs** the energy does not come from a chemical reaction but from light. Light excites an electron in chlorophyll or bacteriochlorophyll, the electron runs along an electron transport chain, and once again a proton gradient is formed. We distinguish two kinds:

- **Oxygenic photosynthesis** (cyanobacteria): the electron donor is water, so oxygen is produced.
- **Anoxygenic photosynthesis** (purple and green bacteria): the donor is for example $\mathrm{H_2S}$ or $\mathrm{H_2}$, and no oxygen is produced.

Cyanobacteria are therefore being tested as a source of oxygen for future bases on Mars.

## Rešeni primeri

### Example 1: how much glucose for the same work

Two strains are grown in a life-support bioreactor on a space station. The first ferments glucose and gets $2$ ATP per molecule of glucose. The second respires aerobically and gets up to $38$ ATP per molecule. How many molecules of glucose does each strain use to make $380$ molecules of ATP?

**Podatki:** fermentation $2$ ATP/glucose, aerobic respiration $38$ ATP/glucose, $380$ ATP needed
**Iščemo:** the number of glucose molecules for each strain and their ratio

:::formula
$\text{no. of glucose molecules} = \dfrac{\text{ATP needed}}{\text{ATP per glucose}}$
:::

**Rešitev:**

1. Fermentation: $\dfrac{380}{2} = 190$ molecules of glucose.
2. Aerobic respiration: $\dfrac{380}{38} = 10$ molecules of glucose.
3. Ratio: $\dfrac{38}{2} = 19$. Fermentation exploits only glycolysis, respiration also the electron transport chain.
4. Answer: the fermenting strain uses $190$ and the respiring strain $10$ molecules of glucose, that is, $19$ times fewer.

### Example 2: oxygen or nitrate

Calculate the standard free energy change when $\mathrm{NADH}$ passes $2$ electrons to oxygen and when it passes them to nitrate. How many times more energy does oxygen give?

**Podatki:** $E_0'(\mathrm{NAD^+/NADH}) = -0.32\,\mathrm{V}$, $E_0'(\mathrm{O_2/H_2O}) = +0.82\,\mathrm{V}$, $E_0'(\mathrm{NO_3^-/NO_2^-}) = +0.42\,\mathrm{V}$, $n = 2$, $F = 96.485\,\mathrm{kJ/(V\cdot mol)}$
**Iščemo:** $\Delta G_0'$ for both acceptors, and the ratio

:::formula
$\Delta E_0' = E_0'(\text{acceptor}) - E_0'(\text{donor})$

$\Delta G_0' = -n\,F\,\Delta E_0'$
:::

**Rešitev:**

1. Oxygen: $\Delta E_0' = 0.82 + 0.32 = 1.14\,\mathrm{V}$ (the donor has a negative potential, so the values add up).
2. $\Delta G_0' = -2 \cdot 96.485 \cdot 1.14 \approx -220.0\,\mathrm{kJ/mol}$.
3. Nitrate: $\Delta E_0' = 0.42 + 0.32 = 0.74\,\mathrm{V}$.
4. $\Delta G_0' = -2 \cdot 96.485 \cdot 0.74 \approx -142.8\,\mathrm{kJ/mol}$.
5. Ratio: $\dfrac{220.0}{142.8} \approx 1.54$.
6. Answer: $220\,\mathrm{kJ/mol}$ is released with oxygen and $143\,\mathrm{kJ/mol}$ with nitrate, which is about $1.5$ times less. Nitrate respiration works, but it gives less ATP.

### Example 3: hydrogen under the ice of Europa

In the ocean under the ice of Europa, hydrogen could be produced by reactions of water with rocks, and sulfate could come from the surface. There is almost no oxygen. How much energy would a microbe get that uses $4\,\mathrm{H_2}$ to reduce one sulfate ($8$ electrons)? How many times more would it get from the same amount of hydrogen if it had oxygen?

**Podatki:** $E_0'(2\mathrm{H^+/H_2}) = -0.42\,\mathrm{V}$, $E_0'(\mathrm{SO_4^{2-}/H_2S}) = -0.22\,\mathrm{V}$, $E_0'(\mathrm{O_2/H_2O}) = +0.82\,\mathrm{V}$, $n = 8$, $F = 96.485\,\mathrm{kJ/(V\cdot mol)}$
**Iščemo:** $\Delta G_0'$ for sulfate, $\Delta G_0'$ for oxygen, and the ratio

:::formula
$\Delta G_0' = -n\,F\,\left(E_0'(\text{acceptor}) - E_0'(\text{donor})\right)$
:::

**Rešitev:**

1. The donor is $\mathrm{H_2}$, an inorganic substance: this is chemolithotrophy with anaerobic respiration.
2. Sulfate: $\Delta E_0' = -0.22 + 0.42 = 0.20\,\mathrm{V}$.
3. $\Delta G_0' = -8 \cdot 96.485 \cdot 0.20 \approx -154.4\,\mathrm{kJ}$ per mole of sulfate. This is not much energy, but it is enough for life.
4. Oxygen: calculate $\Delta E_0'$ and $\Delta G_0'$ for $8$ electrons yourself, and then the ratio.

:::premisli
What is $\Delta G_0'$ with oxygen, and how many times more is that?
---
$\Delta E_0' = 0.82 + 0.42 = 1.24\,\mathrm{V}$, $\Delta G_0' = -8 \cdot 96.485 \cdot 1.24 \approx -957.1\,\mathrm{kJ}$. This is $\dfrac{957.1}{154.4} \approx 6.2$ times more. A microbe on Europa would therefore grow slowly, but it could live.
:::

## Pogoste napake

- **“Anaerobic means fermentation.”** Without oxygen two very different pathways are possible. In anaerobic respiration the electron transport chain works with a different external acceptor. Fermentation has no chain. Ask yourself: does the cell have an external acceptor?
- **“Oxygen is the fuel.”** Oxygen does not bring energy, it only accepts electrons at the end of the chain. The energy is in the donor; the acceptor determines how far the electrons fall.
- **“Chemolithotrophs get their carbon from rocks.”** The prefix *litho-* only tells us that the electron donor is inorganic. Most chemolithotrophs get their carbon from $\mathrm{CO_2}$.
- **“All photosynthesis releases oxygen.”** Oxygen is produced only if the donor is water. Purple sulfur bacteria use $\mathrm{H_2S}$ and deposit sulfur.
- **The wrong sign for $\Delta E_0'$.** If you calculate donor minus acceptor, you get a positive $\Delta G_0'$ for a reaction that is in fact spontaneous. Always: acceptor minus donor.

## Povzetek

- We describe a metabolism with three questions: energy source, electron donor, terminal electron acceptor. In addition there is the carbon source (autotroph: $\mathrm{CO_2}$, heterotroph: organic substances).
- Fermentation: no external acceptor and no chain; ATP only by substrate-level phosphorylation (2 ATP/glucose); $\mathrm{NADH}$ gives its electrons to an organic product.
- Aerobic respiration: acceptor $\mathrm{O_2}$, oxidative phosphorylation, up to 38 ATP/glucose.
- Anaerobic respiration: the same chain, acceptor $\mathrm{NO_3^-}$, $\mathrm{SO_4^{2-}}$, $\mathrm{Fe^{3+}}$, $\mathrm{CO_2}$; less energy.
- Chemolithotrophy: an inorganic donor ($\mathrm{H_2}$, $\mathrm{H_2S}$, $\mathrm{NH_3}$, $\mathrm{Fe^{2+}}$).
- Photosynthesis: energy from light; oxygenic (water, $\mathrm{O_2}$ is produced) or anoxygenic.
- $\Delta G_0' = -nF\Delta E_0'$, $\Delta E_0' = E_0'(\text{acceptor}) - E_0'(\text{donor})$.

## Za izpit

You need to be able to state:
- the three questions with which you describe any metabolism (energy source, electron donor, terminal electron acceptor), and the meaning of the labels chemo-/photo-, organo-/litho-, auto-/heterotroph;
- the difference between substrate-level phosphorylation and oxidative phosphorylation, and where the electron transport chain is located in prokaryotes;
- the definition of fermentation: no external acceptor and no chain, $\mathrm{NADH}$ gives its electrons to an organic product so that $\mathrm{NAD^+}$ is regenerated;
- the difference between fermentation and anaerobic respiration, and examples of acceptors in anaerobic respiration;
- the equation $\Delta G_0' = -n\,F\,\Delta E_0'$ with the meaning of all the quantities, and the rule $\Delta E_0' = E_0'(\text{acceptor}) - E_0'(\text{donor})$;
- the difference between oxygenic and anoxygenic photosynthesis (electron donor, product).

### Task 1

A chemolithotrophic bacterium from marine sediment oxidises hydrogen ($E_0'(2\mathrm{H^+/H_2}) = -0.42\,\mathrm{V}$, $n = 2$ per molecule of $\mathrm{H_2}$). It may have three acceptors available: $\mathrm{O_2}$ ($+0.82\,\mathrm{V}$), $\mathrm{NO_3^-}$ ($+0.42\,\mathrm{V}$) and $\mathrm{SO_4^{2-}}$ ($-0.22\,\mathrm{V}$). Take $F = 96.485\,\mathrm{kJ/(V\cdot mol)}$. (a) Calculate $\Delta G_0'$ per mole of $\mathrm{H_2}$ for each acceptor. (b) How many moles of $\mathrm{H_2}$ must the bacterium oxidise with sulfate to release as much energy as with $1\,\mathrm{mol}$ of $\mathrm{H_2}$ and oxygen? (c) In an experiment the oxidation of $0.50\,\mathrm{mol}$ of $\mathrm{H_2}$ releases $81.0\,\mathrm{kJ}$. Which acceptor did the bacterium use? (d) In what order will the bacterium use up the acceptors if all three are available at the start?

**Rešitev:**

1. Oxygen: $\Delta E_0' = 0.82 + 0.42 = 1.24\,\mathrm{V}$, $\Delta G_0' = -2 \cdot 96.485 \cdot 1.24 \approx -239.3\,\mathrm{kJ/mol}$.
2. Nitrate: $\Delta E_0' = 0.42 + 0.42 = 0.84\,\mathrm{V}$, $\Delta G_0' = -2 \cdot 96.485 \cdot 0.84 \approx -162.1\,\mathrm{kJ/mol}$.
3. Sulfate: $\Delta E_0' = -0.22 + 0.42 = 0.20\,\mathrm{V}$, $\Delta G_0' = -2 \cdot 96.485 \cdot 0.20 \approx -38.6\,\mathrm{kJ/mol}$.
4. Equal energy: $\dfrac{239.3}{38.6} \approx 6.2$. With sulfate it must oxidise $6.2\,\mathrm{mol}$ of $\mathrm{H_2}$. Since $n$ and $F$ are the same, this is simply the ratio of the potential differences: $\dfrac{1.24}{0.20} = 6.2$.
5. Unknown acceptor: per mole of $\mathrm{H_2}$ the energy released is $\dfrac{81.0}{0.50} = 162\,\mathrm{kJ}$, so $\Delta G_0' = -162\,\mathrm{kJ/mol}$.
6. $\Delta E_0' = \dfrac{162}{2 \cdot 96.485} \approx 0.84\,\mathrm{V}$.
7. $E_0'(\text{acceptor}) = \Delta E_0' + E_0'(\text{donor}) = 0.84 - 0.42 = 0.42\,\mathrm{V}$. This is the couple $\mathrm{NO_3^-/NO_2^-}$.
8. Order: first $\mathrm{O_2}$, then $\mathrm{NO_3^-}$, and finally $\mathrm{SO_4^{2-}}$, that is, from the highest $E_0'$ to the lowest, because a greater fall of electrons gives more energy for ATP.
9. Answer: (a) $-239.3$; $-162.1$ and $-38.6\,\mathrm{kJ/mol}$; (b) $6.2\,\mathrm{mol}$; (c) nitrate, this is anaerobic respiration; (d) oxygen, nitrate, sulfate.

### Task 2

State precisely the differences between fermentation and anaerobic respiration, and explain why fermentation gives much less ATP from the same glucose. Why is the claim “without oxygen a cell always ferments” not true?

**Rešitev:**

1. Terminal electron acceptor: in fermentation it is an organic molecule from the cell itself (pyruvate or a product formed from it). In anaerobic respiration there is an external acceptor other than oxygen: $\mathrm{NO_3^-}$, $\mathrm{SO_4^{2-}}$, $\mathrm{Fe^{3+}}$, fumarate or $\mathrm{CO_2}$.
2. Electron transport chain: fermentation does not have one and does not create a proton gradient. In anaerobic respiration the chain in the cytoplasmic membrane and ATP synthase work in the same way as in aerobic respiration.
3. Production of ATP: in fermentation only substrate-level phosphorylation in glycolysis ($2$ ATP per glucose). In anaerobic respiration oxidative phosphorylation takes place as well.
4. Fate of $\mathrm{NADH}$: in fermentation it gives its electrons to an organic product only so that $\mathrm{NAD^+}$ is regenerated and glycolysis can continue; this step gives no ATP. In respiration $\mathrm{NADH}$ gives its electrons to the chain, and their fall towards the acceptor drives the pumping of protons.
5. Products: fermentation excretes partly oxidised organic substances (lactic acid, ethanol, acetic acid), in which most of the energy of glucose remains. Respiration breaks glucose down to $\mathrm{CO_2}$.
6. Explanation of the yield: in fermentation the electrons stay at almost the same “height” on the redox scale, since the acceptor is made from the glucose itself. In respiration they fall by $\Delta E_0'$ to the external acceptor and $\Delta G_0' = -n\,F\,\Delta E_0'$ is released, for example about $-143\,\mathrm{kJ}$ per mole of $\mathrm{NADH}$ with nitrate.
7. The claim is not true, because two pathways are possible without oxygen. What decides is whether the cell has an external acceptor and a chain. Without oxygen but with nitrate, *E. coli* respires anaerobically; it ferments only when there is no external acceptor.

### Task 3

Use the redox scale to explain whether electron transfer can take place spontaneously: (a) from $\mathrm{NADH}$ to sulfate ($2$ electrons), (b) from $\mathrm{H_2S}$ to $\mathrm{NAD^+}$ ($2$ electrons). (c) A bacterium oxidises $\mathrm{H_2S}$ to sulfate with oxygen ($8$ electrons) and gets its carbon from $\mathrm{CO_2}$. Calculate $\Delta G_0'$ per mole of $\mathrm{H_2S}$ and describe the bacterium with the three questions. (d) Where does a purple sulfur bacterium get the energy for step (b)? Data: $E_0'(\mathrm{NAD^+/NADH}) = -0.32\,\mathrm{V}$, $E_0'(\mathrm{SO_4^{2-}/H_2S}) = -0.22\,\mathrm{V}$, $E_0'(\mathrm{O_2/H_2O}) = +0.82\,\mathrm{V}$, $F = 96.485\,\mathrm{kJ/(V\cdot mol)}$.

**Rešitev:**

1. (a) The donor is $\mathrm{NADH}$, the acceptor sulfate: $\Delta E_0' = -0.22 + 0.32 = 0.10\,\mathrm{V}$.
2. $\Delta G_0' = -2 \cdot 96.485 \cdot 0.10 \approx -19.3\,\mathrm{kJ/mol}$. The value is negative, so the transfer takes place spontaneously, but it releases little energy.
3. (b) Now the donor is $\mathrm{H_2S}$ and the acceptor $\mathrm{NAD^+}$: $\Delta E_0' = -0.32 + 0.22 = -0.10\,\mathrm{V}$.
4. $\Delta G_0' = -2 \cdot 96.485 \cdot (-0.10) \approx +19.3\,\mathrm{kJ/mol}$. The value is positive: the electrons would have to go “uphill”, so the transfer does not take place spontaneously.
5. (c) Donor $\mathrm{H_2S}$, acceptor oxygen: $\Delta E_0' = 0.82 + 0.22 = 1.04\,\mathrm{V}$.
6. $\Delta G_0' = -8 \cdot 96.485 \cdot 1.04 \approx -802.8\,\mathrm{kJ}$ per mole of $\mathrm{H_2S}$.
7. The three questions: energy from a chemical reaction (chemotroph), the donor is the inorganic $\mathrm{H_2S}$ (lithotroph), the terminal acceptor is $\mathrm{O_2}$ (aerobic respiration). Carbon from $\mathrm{CO_2}$ means autotroph. The bacterium is a chemolithoautotroph.
8. (d) A purple sulfur bacterium is a phototroph with anoxygenic photosynthesis. The energy is supplied by light, which excites an electron in bacteriochlorophyll; the electron donor is $\mathrm{H_2S}$, and no oxygen is produced.
9. Answer: (a) takes place, $-19.3\,\mathrm{kJ/mol}$; (b) does not take place, $+19.3\,\mathrm{kJ/mol}$; (c) $-802.8\,\mathrm{kJ}$ per mole of $\mathrm{H_2S}$, a chemolithoautotroph with aerobic respiration; (d) from light.

## Drugače: Na sliki

Imagine a vertical scale of altitude. At the top, at $-0.42\,\mathrm{V}$, is hydrogen. A little lower, at $-0.32\,\mathrm{V}$, is $\mathrm{NADH}$. At the bottom, at $+0.82\,\mathrm{V}$, is oxygen.

:::risba skica
opis: A vertical scale of redox potential with the most negative value at the top. From top to bottom: −0.42 V hydrogen H₂ (top, the strongest donor), −0.32 V NADH, −0.22 V sulfate SO₄²⁻, +0.42 V nitrate NO₃⁻, +0.82 V oxygen O₂ (bottom, the greatest fall).
območje: 0; 0 .. 308; 310
enota: 1
črta: 70; 304 -> 70; 6 | debelo
črta: 64; 295 -> 76; 295
črta: 64; 272,5 -> 76; 272,5
črta: 64; 250 -> 76; 250
črta: 64; 106 -> 76; 106
črta: 64; 16 -> 76; 16
napis: 62; 295 | −0,42 V | levo
napis: 62; 272,5 | −0,32 V | levo
napis: 62; 250 | −0,22 V | levo
napis: 62; 106 | +0,42 V | levo
napis: 62; 16 | +0,82 V | levo
napis: 78; 295 | H_2 (top: strongest donor) | desno
napis: 78; 272,5 | NADH | desno
napis: 78; 250 | SO_4^{2−} | desno
napis: 78; 106 | NO_3^− | desno
napis: 78; 16 | O_2 (bottom: greatest fall) | desno
:::

An electron is like a stone that you drop from the donor to the acceptor. The more metres of height there are between them, the more energy is released. In this picture you can see all the forms of metabolism:

- aerobic respiration: from $\mathrm{NADH}$ to the bottom,
- anaerobic respiration: from $\mathrm{NADH}$ to an intermediate station,
- chemolithotrophy: you drop the stone from a different place, for example from hydrogen,
- fermentation: the stone stays at almost the same height, because the acceptor is made from the glucose itself,
- photosynthesis: light first lifts the stone, and then it falls.

## Drugače: Uporaba v stroki

- **Bread, wine and yoghurt** are products of fermentation. Yeasts convert glucose into ethanol and $\mathrm{CO_2}$, lactic acid bacteria into lactic acid.
- **A wastewater treatment plant** removes nitrate by denitrification: bacteria respire with nitrate and convert it into the gas $\mathrm{N_2}$.
- **The smell of rotten eggs** in the mud at the bottom of a pond is $\mathrm{H_2S}$, given off by bacteria that respire with sulfate.
- **A biogas plant** produces methane with the help of methanogenic archaea.
- **Brown water from old mines** is the work of chemolithotrophs that oxidise $\mathrm{Fe^{2+}}$.
- **A green pond** in summer is coloured by cyanobacteria, which release oxygen by photosynthesis.

## Preveri se

? Which statement about fermentation is true?
- The terminal electron acceptor is oxygen, but there is only a little of it.
~ This confuses fermentation with respiration. In fermentation there is no external acceptor, neither oxygen nor any other.
+ ATP is produced only by substrate-level phosphorylation, and the electrons are accepted by an organic product.
- ATP is produced in ATP synthase by a proton gradient, only without oxygen.
~ This is how anaerobic respiration works. Fermentation has no electron transport chain and no proton gradient.
> In fermentation $\mathrm{NADH}$ gives its electrons to pyruvate or to a product formed from it, and ATP is produced only in glycolysis.

? $\mathrm{NADH}$ ($E_0' = -0.32\,\mathrm{V}$) passes $2$ electrons to fumarate ($E_0' = +0.03\,\mathrm{V}$). What is $\Delta G_0'$? ($F = 96.485\,\mathrm{kJ/(V\cdot mol)}$)
- $+56.0\,\mathrm{kJ/mol}$
~ You left out the sign of the potential of $\mathrm{NADH}$ and calculated $0.03 - 0.32$. The correct way is acceptor minus donor: $0.03 - (-0.32)$.
- $-33.8\,\mathrm{kJ/mol}$
~ You took only one electron into account. $\mathrm{NADH}$ gives up two, so $n = 2$.
+ $-67.5\,\mathrm{kJ/mol}$
> $\Delta E_0' = 0.03 + 0.32 = 0.35\,\mathrm{V}$, $\Delta G_0' = -2 \cdot 96.485 \cdot 0.35 \approx -67.5\,\mathrm{kJ/mol}$.

? A student solved a problem: “A bacterium oxidises $\mathrm{H_2S}$ with oxygen and gets its carbon from $\mathrm{CO_2}$. (1) It gets its energy from a chemical reaction, so it is a chemotroph. (2) The donor is inorganic, so it is a lithotroph. (3) The acceptor is oxygen, so this is fermentation.” Where is the mistake?
- In step 1.
~ Step 1 is correct: it does not use light, and gets its energy from a chemical reaction.
- In step 2.
~ $\mathrm{H_2S}$ is an inorganic donor, so the label lithotroph is correct.
+ In step 3.
- There is no mistake.
~ If there is an external acceptor (oxygen), this is not fermentation.
> Because the electrons are accepted by oxygen, this is the aerobic respiration of a chemolithoautotroph, not fermentation.

? Why does anaerobic respiration with sulfate give less ATP than aerobic respiration with the same organic substance?
- Because anaerobic respiration has no electron transport chain.
~ There is a chain; without it, this would be fermentation.
- Because sulfate brings less energy than oxygen.
~ The energy is not brought by the acceptor but by the donor. The acceptor only determines how far the electrons fall.
+ Because sulfate has a much lower $E_0'$ than oxygen, so the fall of the electrons is smaller.
> $\Delta G_0'$ is proportional to the difference in potentials. $\mathrm{SO_4^{2-}/H_2S}$ has $-0.22\,\mathrm{V}$, while $\mathrm{O_2/H_2O}$ has $+0.82\,\mathrm{V}$.

? In a closed water tank without oxygen the gas $\mathrm{N_2}$ is accumulating, and there is less and less nitrate in the water. Which metabolism is taking place?
- Fermentation.
~ Fermentation does not use up an external acceptor, but here nitrate is disappearing.
+ Anaerobic respiration with nitrate (denitrification).
- Oxygenic photosynthesis.
~ Oxygenic photosynthesis would release oxygen, not nitrogen, and it does not use nitrate as an electron acceptor.
> Nitrate is the terminal electron acceptor and is reduced to $\mathrm{N_2}$. This is denitrification, a form of anaerobic respiration.

:::simboli
\Delta G_0' | standard free energy change (Gibbs free energy) | \Delta G_0' = -n\,F\,\Delta E_0' | kJ/mol | negative: the reaction releases energy
n | number of electrons transferred | | –
F | Faraday constant | | kJ/(V mol) | 96.485 kJ/(V mol)
\Delta E_0' | difference in standard redox potentials | \Delta E_0' = E_0'(\text{acceptor}) - E_0'(\text{donor}) | V | greater difference, more energy
E_0' | standard redox potential at pH 7 | | V
:::
