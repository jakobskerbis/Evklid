---
izvirnik: c8c72634ec76
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An exam question that you cannot solve yet:

*After a viral illness during which she ate almost nothing, a one-year-old girl is brought to the emergency department drowsy. Her blood glucose is $1.7\,\mathrm{mmol/L}$ (normally above $3.5$). Free fatty acids are high, ketone bodies unusually low. Octanoylcarnitine, a compound with eight carbons in its chain, is found in her blood. Which enzyme is not working, how much energy does the cell lose, and why has glucose of all things fallen?*

About one baby in fifteen thousand has a defect of this enzyme. The heel-prick screening test detects it within the first days of life; for such children the most dangerous thing is prolonged fasting. Treatment is led by specialists in metabolic diseases; here we are interested in the biochemistry. To be able to derive the answer, you need to know how the cell cuts up a fatty acid, what is made from the pieces and how it puts a fatty acid together again from the same pieces.

The same pathways decide about ketosis in dairy cows, the germination of sunflowers, the yield of microbial oil and the activity of sebaceous glands. In Example 4 we return to the girl.

## Razlaga

We build in small steps. After each one there is a short test; if you cannot answer it, read the step again.

**1. From the store into the blood.** Adipose tissue stores **triacylglycerols**: three fatty acids esterified with glycerol. A gram of fat gives about $37\,\mathrm{kJ}$, a gram of carbohydrate about $17$. This is because the carbons in fat are more reduced, and in addition fat is stored without water.

During fasting insulin falls, while adrenaline (in some animals markedly glucagon as well) triggers **lipolysis** via cAMP and protein kinase A: lipases split off the fatty acids. These travel through the blood bound to albumin. The glycerol goes to the liver, where glucose is made from it. Insulin inhibits lipolysis.

*Preizkus:* which part of a triacylglycerol can become glucose? (Glycerol.)

**2. Activation.** Acyl-CoA synthetase on the outer mitochondrial membrane attaches the fatty acid to coenzyme A on the cytosolic side:
$$\begin{gathered}\mathrm{R{-}COOH + CoA + ATP}\\ \mathrm{\to R{-}CO{-}CoA + AMP + PP_i}\end{gathered}$$
The pyrophosphate is split at once, so the step is irreversible. ATP is broken down to AMP. Turning AMP back into ADP takes one more ATP, so we count a **cost of two ATP**.

*Preizkus:* does the cost increase for a longer chain? (No, there is only one activation.)

**3. Across the membrane.** Long-chain acyl-CoA does not cross the inner mitochondrial membrane. The **carnitine shuttle** carries it across in three steps: carnitine palmitoyltransferase 1 (CPT1) in the outer mitochondrial membrane moves the acyl group from CoA to carnitine, a translocase exchanges acylcarnitine for free carnitine, and CPT2 in the matrix returns the acyl group to CoA.

CPT1 is the main control point of breakdown. It is inhibited by **malonyl-CoA**, the first intermediate of synthesis. Short- and medium-chain acids (up to about $12$ carbons) can also enter without the shuttle; they are attached to CoA only in the matrix.

*Preizkus:* what accumulates in the cytosol if carnitine is lacking? (Long-chain acyl-CoA, from which triacylglycerols are formed again.)

**4. One round of β-oxidation.**

**Definition.** **β-oxidation** is a repeating sequence of four reactions, in animals mainly in the mitochondrial matrix, that oxidises the β-carbon (C3) of acyl-CoA and splits off acetyl-CoA from the carboxyl end. With each round the chain becomes two carbons shorter.

| Step | Enzyme | Product |
|---|---|---|
| 1. oxidation | acyl-CoA dehydrogenase | *trans*-Δ²-enoyl-CoA, $\mathrm{FADH_2}$ |
| 2. addition of water | enoyl-CoA hydratase | L-3-hydroxyacyl-CoA |
| 3. oxidation | 3-hydroxyacyl-CoA dehydrogenase | 3-ketoacyl-CoA, NADH |
| 4. thiolysis | thiolase | acetyl-CoA and a shorter acyl-CoA |

The notation Δ² means that the double bond is between C2 and C3. The first three steps repeat the logic of the citric acid cycle from succinate to oxaloacetate: double bond, water, keto group. The new keto group weakens the bond between C2 and C3, so CoA can cut it in the fourth step.

The first step is carried out by different enzymes for chains of different lengths: for very long, medium (about $6$ to $10$ C) and short chains. Remember this for the girl.

*Preizkus:* which steps give electrons to the respiratory chain? (The first and the third.)

**5. How many cuts?** Palmitic acid has $16$ carbons.

:::risba skica
opis: A zigzag chain of the 16 carbons of palmitoyl-CoA. On the right is C1, attached to CoA, on the left C16. Seven dashed vertical lines, numbered 1 to 7 from right to left, cut the chain into eight pieces of two carbons each.
območje: 0; 0 .. 330; 130
črta: 10; 60 -> 30; 75 -> 50; 60 -> 70; 75 -> 90; 60 -> 110; 75 -> 130; 60 -> 150; 75 -> 170; 60 -> 190; 75 -> 210; 60 -> 230; 75 -> 250; 60 -> 270; 75 -> 290; 60 -> 310; 75 | debelo
črta: 280; 45 -> 280; 92 | oranžna črtkano
črta: 240; 45 -> 240; 92 | oranžna črtkano
črta: 200; 45 -> 200; 92 | oranžna črtkano
črta: 160; 45 -> 160; 92 | oranžna črtkano
črta: 120; 45 -> 120; 92 | oranžna črtkano
črta: 80; 45 -> 80; 92 | oranžna črtkano
črta: 40; 45 -> 40; 92 | oranžna črtkano
napis: 280; 104 | 1
napis: 240; 104 | 2
napis: 200; 104 | 3
napis: 160; 104 | 4
napis: 120; 104 | 5
napis: 80; 104 | 6
napis: 40; 104 | 7
napis: 14; 38 | C16
napis: 296; 38 | C1 (CoA)
napis: 160; 14 | 7 cuts, 8 acetyl-CoA
:::

The last cut divides four carbons into two acetyl-CoA, so there is one cut fewer than there are pieces:
$$\begin{gathered}\mathrm{palmitoyl\text{-}CoA + 7\,CoA + 7\,FAD}\\ \mathrm{+\, 7\,NAD^+ + 7\,H_2O}\\ \mathrm{\to 8\,acetyl\text{-}CoA + 7\,FADH_2}\\ \mathrm{+\, 7\,NADH + 7\,H^+}\end{gathered}$$

**Rule (balance).** The complete oxidation of a free, saturated fatty acid with an even number of carbons $n$ gives
$$N_\text{ATP} = 7n - 6$$

**Derivation.** There are $\frac{n}{2} - 1$ rounds, each giving $1.5$ ATP from $\mathrm{FADH_2}$ and $2.5$ from NADH, $4$ in total. There are $\frac{n}{2}$ acetyl-CoA, each giving $10$ ATP in the citric acid cycle. We subtract $2$ for activation:
$$N_\text{ATP} = 4\left(\frac{n}{2} - 1\right) + 10 \cdot \frac{n}{2} - 2 = 7n - 6$$

The rule holds for P/O ratios of $2.5$ and $1.5$. Palmitate gives $7 \cdot 16 - 6 = 106$ ATP.

:::premisli
In every round a muscle uses up one molecule of water, yet the complete oxidation of fat releases water. Where does it come from?
---
From the respiratory chain. NADH and $\mathrm{FADH_2}$ pass their electrons to oxygen and water is formed. There are many more of these molecules than are used up in the addition step. A hibernating bear does not drink: it gets its water mainly from its own fat.
:::

**6. Double bonds and an odd number of carbons.** Natural double bonds are mostly *cis* and often in the wrong place, while the enzymes require *trans*-Δ².

- For a double bond at an **odd** carbon (Δ⁹ in oleic acid), enoyl-CoA isomerase moves the bond to *trans*-Δ². The first step of that round is skipped, and with it one $\mathrm{FADH_2}$: $-1.5$ ATP.
- For a double bond at an **even** carbon (Δ¹² in linoleic acid), 2,4-dienoyl-CoA reductase is also needed, and it uses one NADPH. We count it as NADH: $-2.5$ ATP.
- **An odd number** of carbons: at the end **propionyl-CoA** (3 C) is left. A carboxylase with biotin and ATP lengthens it, and a mutase with vitamin $\mathrm{B_{12}}$ converts it into succinyl-CoA. This enters the citric acid cycle and *can* become glucose.

*Preizkus:* how much ATP does oleic acid give (18 C, Δ⁹)? (Stearic $7 \cdot 18 - 6 = 120$, oleic $120 - 1.5 = 118.5$.)

**7. Ketone bodies.** During fasting the liver uses up oxaloacetate for gluconeogenesis. Acetyl-CoA from β-oxidation is formed faster than the citric acid cycle can accept it. Liver mitochondria therefore convert it into a soluble fuel for other organs.

**Definition.** **Ketone bodies** are acetoacetate, 3-hydroxybutyrate and acetone. The first two are fuels; acetone is formed by the spontaneous decarboxylation of acetoacetate and is partly exhaled.

Formation (**ketogenesis**, liver matrix):

1. two acetyl-CoA → acetoacetyl-CoA (thiolase);
2. + acetyl-CoA → 3-hydroxy-3-methylglutaryl-CoA, HMG-CoA for short (**HMG-CoA synthase**, the regulated step);
3. HMG-CoA → acetoacetate + acetyl-CoA (HMG-CoA lyase);
4. acetoacetate + NADH ⇌ 3-hydroxybutyrate + $\mathrm{NAD^+}$.

In net terms two acetyl-CoA are used for one acetoacetate, and two molecules of CoA are released. In this way the liver also solves its shortage of free CoA.

Use (muscle, heart, kidney, brain): 3-hydroxybutyrate is oxidised to acetoacetate, which receives CoA from succinyl-CoA (the enzyme **thiophorase**); thiolase then cuts it into two acetyl-CoA. Because this time succinyl-CoA does not give GTP, the price is one ATP. **The liver has no thiophorase**, so it can only export ketone bodies.

*Preizkus:* how much ATP does one 3-hydroxybutyrate give? ($2.5 + 2 \cdot 10 - 1 = 21.5$.)

Acetoacetate and 3-hydroxybutyrate are the anions of acids. When insulin is lacking, lipolysis and ketogenesis do not stop, so the concentration of ketone bodies exceeds the capacity of the buffers and **ketoacidosis** develops. In a healthy person this does not normally happen during fasting: some insulin is still secreted and keeps lipolysis under control.

**8. Synthesis is not breakdown in reverse.** When there is enough glucose, the liver and adipose tissue build fatty acids in the cytosol. The building material, acetyl-CoA, is in the mitochondrion and cannot get out. It therefore travels as **citrate**: in the cytosol ATP-citrate lyase splits it into acetyl-CoA and oxaloacetate at the cost of one ATP.

The first real step of synthesis is also the main control point. **Acetyl-CoA carboxylase** (ACC, coenzyme biotin) carries out
$$\begin{gathered}\mathrm{acetyl\text{-}CoA + CO_2 + ATP}\\ \mathrm{\to malonyl\text{-}CoA + ADP + P_i}\end{gathered}$$
(the source of the carbon is hydrogencarbonate). Then a large enzyme complex, **fatty acid synthase**, adds two carbons to the chain in each round in four steps: condensation ($\mathrm{CO_2}$ is split off), reduction, removal of water, reduction. Both reductions use NADPH. It is precisely the loss of $\mathrm{CO_2}$ that drives the condensation; this is why spending ATP beforehand was worthwhile.

For palmitate (seven rounds; water and protons are omitted):
$$\begin{gathered}\mathrm{8\,acetyl\text{-}CoA + 7\,ATP + 14\,NADPH}\\ \mathrm{\to palmitate + 8\,CoA + 7\,ADP}\\ \mathrm{+\, 7\,P_i + 14\,NADP^+}\end{gathered}$$

*Preizkus:* why are there seven malonyl-CoA and not eight? (The first acetyl is the start of the chain and is not carboxylated.)

| | β-oxidation | Synthesis |
|---|---|---|
| Where (animals) | matrix | cytosol |
| Carrier of the chain | CoA | acyl carrier protein ACP |
| Electrons | FAD, $\mathrm{NAD^+}$ | NADPH |
| Piece | acetyl-CoA | malonyl-CoA |
| 3-hydroxy form | L | D |

Plants build fatty acids in plastids and break them down in peroxisomes, which in seeds are called glyoxysomes.

**9. One switch for both pathways.**

**Rule (reciprocal regulation).** When ACC is active, malonyl-CoA is formed, which is at once the building block of synthesis *and* the inhibitor of CPT1. In the same cell synthesis and breakdown therefore do not run at full speed at the same time.

- Insulin promotes the dephosphorylation of ACC: active, synthesis runs.
- Glucagon and AMP-activated protein kinase (a sensor of energy shortage) cause the phosphorylation of ACC: inactive, CPT1 is released.
- Citrate activates ACC, palmitoyl-CoA inhibits it.

In the sketch, move the hormones from a meal to fasting and follow the order: first ACC, then malonyl-CoA, and only then CPT1. Then, after a meal, switch the brake off and see what it is for.

:::skica malonil-stikalo/jetra
opis: Interactive sketch of a liver cell with 100 molecules of acyl-CoA in the cytosol. The learner moves the ratio between insulin and glucagon. After a meal ACC is fully active, malonyl-CoA inhibits CPT1 and 11 molecules out of 100 get through; no ketone bodies are formed. After two days without food ACC is idle, all 100 pass through CPT1, 800 acetyl-CoA are formed and the surplus gives 325 ketone bodies. If we switch the brake off after a meal, synthesis and breakdown run at the same time.
:::

:::premisli
Muscle makes hardly any fatty acids for storage, yet it still contains a form of ACC. What does it use malonyl-CoA for?
---
As a signal. After a meal malonyl-CoA inhibits CPT1 in muscle, so the muscle burns glucose and saves fat. During exertion AMP-activated protein kinase switches ACC off, malonyl-CoA falls and fatty acids enter the mitochondrion again.
:::

## Rešeni primeri

### Example 1: coconut oil on the label

A food technologist compares the fuels in an energy bar. The main fatty acid of coconut oil is lauric acid ($\mathrm{C_{12}H_{24}O_2}$). How much ATP does its complete oxidation give, and how many times more ATP does a gram of this acid give than a gram of glucose?

**Podatki:** $n = 12$, saturated; $M_\text{l} = 200.3\,\mathrm{g/mol}$; glucose $M_\text{g} = 180.2\,\mathrm{g/mol}$ and $32$ ATP per molecule; P/O $2.5$ and $1.5$, acetyl-CoA $10$ ATP
**Iščemo:** ATP per molecule and the ratio of ATP per gram

:::formula
$N_\text{ATP} = 4\left(\dfrac{n}{2} - 1\right) + 10 \cdot \dfrac{n}{2} - 2$
:::

**Rešitev:**

1. There are $\frac{12}{2} - 1 = 5$ rounds, because the last round gives two acetyl-CoA at once.
2. From the rounds: $5 \cdot 4 = 20$ ATP. From six acetyl-CoA: $6 \cdot 10 = 60$ ATP.
3. Subtract activation: $20 + 60 - 2 = 78$ ATP. Check with the rule: $7 \cdot 12 - 6 = 78$.
4. Per gram: lauric acid $78/200.3 \approx 0.389$, glucose $32/180.2 \approx 0.178\,\mathrm{mol}$ of ATP.
5. Ratio: $0.389/0.178 \approx 2.2$.
6. Answer: one molecule gives $78$ ATP; a gram of lauric acid gives about $2.2$ times as much ATP as a gram of glucose. This agrees with the ratio of the energy values on the label, $37 : 17 \approx 2.2$.

### Example 2: a dairy cow after calving

In the first weeks after calving a cow gives off more energy in her milk than she eats. She mobilises fat, and a vet measures $1.8\,\mathrm{mmol/L}$ of 3-hydroxybutyrate in her blood (above $1.2$ we speak of subclinical ketosis). Let us assume that the liver converts palmitate only into 3-hydroxybutyrate and that the muscles oxidise it completely. How much ATP per palmitate does the liver get and how much the muscles? What is the loss compared with direct oxidation?

**Podatki:** palmitate $n = 16$; round $4$ ATP; activation $2$ ATP; 3-hydroxybutyrate is formed from $2$ acetyl-CoA and $1$ NADH ($2.5$ ATP); its oxidation gives $21.5$ ATP; direct oxidation $106$ ATP
**Iščemo:** ATP in the liver, ATP in the muscles, the difference

:::formula
$N_\text{liver} = 7 \cdot 4 - 2 - 2.5 \cdot N_\text{HB}$, $\quad N_\text{muscle} = 21.5 \cdot N_\text{HB}$
:::

**Rešitev:**

1. Seven rounds give $8$ acetyl-CoA, that is $N_\text{HB} = 8 : 2 = 4$ molecules of 3-hydroxybutyrate.
2. Liver: $7 \cdot 4 - 2 = 26$ ATP from the rounds after activation. The reduction of four acetoacetates uses $4$ NADH: $4 \cdot 2.5 = 10$. This leaves $26 - 10 = 16$ ATP.
3. Muscles: $4 \cdot 21.5 = 86$ ATP.
4. In total $16 + 86 = 102$ ATP. The difference of $106 - 102 = 4$ ATP is the price of four activations by thiophorase.
5. Answer: the liver gets $16$ and the muscles $86$ ATP; the detour costs only $4$ ATP, less than $4\,\%$. This is why ketogenesis is a good way of exporting energy. It can become dangerous when formation strongly exceeds use for a longer time. In a cow some of the 3-hydroxybutyrate also comes from butyrate, which is formed in the rumen.

### Example 3: oil from yeast

In a bioreactor the yeast *Yarrowia lipolytica* makes oil for biofuels and animal feed from glucose. Calculate the maximum theoretical yield of palmitic acid per gram of glucose. Assume: acetyl-CoA is formed from glucose via pyruvate and is exported as citrate; all the NADPH is formed in the pentose phosphate pathway, which on complete oxidation of glucose gives $12$ NADPH and uses $1$ ATP; oxaloacetate returns to the mitochondrion as malate and in doing so carries the electrons of cytosolic NADH. Does the process need additional glucose for ATP?

**Podatki:** palmitate: $8$ acetyl-CoA, $7$ ATP (ACC), $14$ NADPH; export: $1$ ATP per citrate; glycolysis: $2$ ATP, $2$ NADH per glucose; pyruvate dehydrogenase: $2$ NADH per glucose; NADH $2.5$ ATP; $M_\text{p} = 256.4$, $M_\text{g} = 180.2\,\mathrm{g/mol}$
**Iščemo:** moles of glucose per mole of palmitate, the yield $Y$ in g/g, the ATP balance

:::formula
$n_\text{g} = n_\text{carbon} + n_\text{NADPH}$, $\quad Y = \dfrac{M_\text{p}}{n_\text{g} \cdot M_\text{g}}$
:::

**Rešitev:**

1. Carbon: one glucose gives two pyruvates and two acetyl-CoA (the other two carbons escape as $\mathrm{CO_2}$). For $8$ acetyl-CoA we need $8 : 2 = 4$ mol of glucose.
2. NADPH: $14 : 12 \approx 1.167$ mol of glucose.
3. In total $n_\text{g} = 4 + 1.167 = 5.167$ mol of glucose per mole of palmitate.
4. Yield:
   $$Y = \dfrac{256.4}{5.167 \cdot 180.2} \approx 0.275\,\mathrm{g/g}.$$
5. ATP use: $8$ (export) $+ 7$ (ACC) $+ 1.167$ (pentose phosphate pathway) $= 16.17$. Glycolysis gives $4 \cdot 2 = 8$.
6. NADH: $8$ from glycolysis (they enter the mitochondrion with malate) and $8$ from pyruvate dehydrogenase, that is $16 \cdot 2.5 = 40$ ATP. Balance: $8 + 40 - 16.17 \approx +31.8$ ATP.
7. Carbon check: in $5.167 \cdot 6 = 31$ C; out $16$ in palmitate, $8$ as $\mathrm{CO_2}$ from pyruvate dehydrogenase and $7$ from the pentose phosphate pathway, in total $31$.
8. Answer: under these assumptions at most about $0.275\,\mathrm{g}$ of palmitic acid per gram of glucose, that is, at least $363\,\mathrm{kg}$ of glucose for $100\,\mathrm{kg}$. ATP is not limiting, since a surplus is formed. The limits are carbon and NADPH, so biotechnologists are looking for a cheaper source of NADPH.

### Example 4: your turn (the girl from the introduction)

The enzyme that oxidises medium-length chains is not working. Assume that palmitate is shortened normally until octanoyl-CoA (8 C) is left, and then breakdown stops. How much ATP per palmitate does the cell get and what fraction is this? Why are both glucose and the level of ketone bodies low?

**Podatki:** palmitate 16 C, stop at 8 C; round $4$ ATP, acetyl-CoA $10$ ATP, activation $2$ ATP; complete oxidation $106$ ATP
**Iščemo:** ATP up to the stop, the fraction, an explanation of the test results

:::formula
$N = 4 \cdot (\text{number of rounds}) + 10 \cdot (\text{number of acetyl-CoA}) - 2$
:::

**Rešitev:**

1. From $16$ to $8$ carbons there are four rounds, each splitting off one acetyl-CoA. There is no last “double” cut here, so there are four acetyl-CoA and not five.
2. Octanoyl-CoA accumulates. The cell moves the acyl group to carnitine to release CoA, and octanoylcarnitine escapes into the blood. This result points to **medium-chain acyl-CoA dehydrogenase** (the defect is known by the abbreviation MCAD).
3. Finish it yourself: calculate the ATP and explain the glucose and the ketones.

:::premisli
How much ATP is formed, and why are glucose and ketone bodies low?
---
$4 \cdot 4 + 4 \cdot 10 - 2 = 54$ ATP, that is $54/106 \approx 51\,\%$. In reality it is even less, because the trapped CoA also inhibits other steps. Acetyl-CoA is lacking, so few ketone bodies are formed. Gluconeogenesis lacks ATP, NADH and acetyl-CoA, which activates pyruvate carboxylase; at the same time, tissues without fats and ketones use more glucose. This is also the logic of hospital care: the glucose supplied replaces the missing fuel and, through insulin, inhibits lipolysis, so octanoyl-CoA stops forming. The diet plan is set by a specialist.
:::

## Pogoste napake

- **Eight rounds for eight acetyl-CoA.** The last cut gives two pieces at once, so there are $\frac{n}{2} - 1$ rounds. Anyone who counts eight rounds gets $4$ ATP too many for palmitate.
- **Activation costs one ATP.** Only one molecule is indeed used, but it goes down to AMP. Turning AMP back into ADP uses one more, so subtract $2$.
- **“Fat turns into glucose.”** For every acetyl that enters the citric acid cycle, two $\mathrm{CO_2}$ are released before oxaloacetate is regenerated. There is therefore no additional oxaloacetate for glucose. The exceptions are glycerol, propionyl-CoA and organisms with the glyoxylate cycle.
- **“Synthesis is β-oxidation in reverse.”** The location, the carrier, the electron carrier and the building block are all different. This is exactly why the cell can regulate the two separately.
- **Ketosis and ketoacidosis are the same thing.** During fasting there are a few $\mathrm{mmol/L}$ of ketone bodies and the pH stays close to normal. In ketoacidosis the insulin brake is too weak, concentrations are usually much higher and the pH falls.

## Povzetek

- **Activation** of a fatty acid costs $2$ ATP; carnitine (CPT1) gets it into the mitochondrion.
- **β-oxidation**: oxidation (FAD), water, oxidation ($\mathrm{NAD^+}$), thiolysis; a round gives $4$ ATP and acetyl-CoA.
- A saturated acid with even $n$ gives:

$$N_\text{ATP} = 7n - 6$$

- A **double bond** reduces the yield; an odd chain gives propionyl-CoA and with it the possibility of glucose.
- **Ketone bodies** are formed in the liver and used by other organs; the liver has no thiophorase.
- **Synthesis** takes place in the cytosol with malonyl-CoA and NADPH. Palmitate uses $8$ acetyl-CoA, $7$ ATP and $14$ NADPH.
- **Malonyl-CoA** is the switch: it builds fat and inhibits CPT1.
- Insulin switches ACC on; glucagon and AMP-activated protein kinase switch it off.

## Za izpit

You should be able to state:

- the definition of β-oxidation, its four steps with enzymes and products, and the role of the carnitine shuttle;
- the derivation of the balance $N_\text{ATP} = 7n - 6$ with its conditions, and the corrections for double bonds and an odd chain;
- how ketone bodies are formed and used, and why the liver does not use them;
- the path of acetyl-CoA into the cytosol, the ACC reaction, the four steps of the synthase and the consumption for palmitate;
- the reciprocal regulation by malonyl-CoA and hormones.

### Task 1

In a clinical study of fasting under constant medical supervision, a participant has not eaten for two weeks. Every day the participant's liver releases $150\,\mathrm{g}$ of 3-hydroxybutyrate ($M = 104.1\,\mathrm{g/mol}$), which the brain and muscles oxidise completely. (a) How many grams of palmitic acid ($256.4\,\mathrm{g/mol}$) does the liver use for this per day? (b) How many moles of ATP does the liver get from this and how many the other tissues? (c) How much glucose ($32$ ATP, $180.2\,\mathrm{g/mol}$) would the other tissues otherwise have to oxidise? (d) How much body protein does this save, if about $1.75\,\mathrm{g}$ of protein is needed for $1\,\mathrm{g}$ of glucose?

**Rešitev:**

1. Amount of 3-hydroxybutyrate: $150/104.1 \approx 1.441\,\mathrm{mol}$.
2. One palmitate gives $8$ acetyl-CoA and hence $4$ molecules of 3-hydroxybutyrate, so $1.441/4 \approx 0.360\,\mathrm{mol}$ of palmitate is needed.
3. (a) Mass: $0.3602 \cdot 256.4 \approx 92.4\,\mathrm{g}$.
4. (b) Liver: per palmitate $7 \cdot 4 - 2 - 4 \cdot 2.5 = 16$ ATP, that is $0.3602 \cdot 16 \approx 5.8\,\mathrm{mol}$. Other tissues: $1.441 \cdot 21.5 \approx 31.0\,\mathrm{mol}$.
5. (c) Glucose: $31.0/32 \approx 0.968\,\mathrm{mol}$, which is $0.968 \cdot 180.2 \approx 174\,\mathrm{g}$.
6. (d) Protein: $174 \cdot 1.75 \approx 305\,\mathrm{g}$ per day.
7. Answer: the liver uses about $92\,\mathrm{g}$ of palmitic acid, gets $5.8\,\mathrm{mol}$ of ATP itself and gives $31\,\mathrm{mol}$ to other tissues. This replaces about $174\,\mathrm{g}$ of glucose and up to $305\,\mathrm{g}$ of protein. The estimate is an upper limit, because muscles can also oxidise fatty acids. But it tells us why a person without ketone bodies would not survive fasting for long: they would break down their own muscles.

### Task 2

Describe in detail the acetyl-CoA carboxylase reaction and its regulation. Justify why synthesis and β-oxidation do not run at the same time in a liver cell. Then predict the effects of a drug that inhibits ACC in the liver (such drugs are being tested for fatty liver).

**Rešitev:**

1. Reaction: acetyl-CoA + hydrogencarbonate + ATP → malonyl-CoA + ADP + $\mathrm{P_i}$. Biotin first accepts a carboxyl group at the cost of ATP and then transfers it to acetyl-CoA. The step is irreversible and is the first one dedicated solely to the synthesis of fatty acids.
2. It is activated by citrate (a sign of plentiful acetyl-CoA) and by insulin through dephosphorylation. It is inhibited by palmitoyl-CoA (the end product) and by phosphorylation, which is promoted by glucagon and AMP-activated protein kinase.
3. The product, malonyl-CoA, inhibits CPT1. When synthesis is running, new chains cannot enter the mitochondrion, so the cell does not break them down as they are made.
4. In the opposite direction: at low malonyl-CoA synthesis has no building block, while CPT1 is released. The same metabolite therefore switches the two pathways in opposite directions. Without this, a futile cycle would simply consume ATP.
5. The drug: malonyl-CoA falls, so synthesis decreases and β-oxidation increases at the same time. Fat in the liver can therefore decrease by both routes. Because more acetyl-CoA is formed, ketone bodies may also rise.
6. A possible side effect: malonyl-CoA is also needed for the elongation of polyunsaturated acids. When these are lacking, the liver releases more triacylglycerols into the blood.

### Task 3

During germination a sunflower seed has no green leaves yet and builds the seedling from oil. The main acid is linoleic acid (18 C, *cis*-Δ⁹,Δ¹², $M = 280.4\,\mathrm{g/mol}$). (a) How much ATP does the complete oxidation of linoleic acid give in a human muscle during a long walk? (b) In the seed, acetyl-CoA is converted into sugar via the glyoxylate cycle: four acetyl-CoA give one glucose. How many grams of glucose does $1\,\mathrm{g}$ of linoleic acid give? (c) Why can a human not do this, while a cow can nevertheless obtain glucose from fatty acids with $17$ carbons (about one per cent of the acids in her fat)?

**Rešitev:**

1. (a) A saturated acid with $18$ C: $7 \cdot 18 - 6 = 120$ ATP.
2. After three rounds Δ⁹ becomes *cis*-Δ³. The isomerase moves it to *trans*-Δ² and the first step is skipped: $-1.5$ ATP.
3. After the next round Δ¹² becomes *cis*-Δ⁴. The dehydrogenase also makes *trans*-Δ² (this $\mathrm{FADH_2}$ is formed), and dienoyl-CoA reductase uses NADPH: $-2.5$ ATP. The isomerase then moves the bond to the right place.
4. In total $120 - 1.5 - 2.5 = 116$ ATP.
5. (b) $18$ C give $9$ acetyl-CoA, that is $9/4 = 2.25$ mol of glucose per mole of acid.
6. Mass:
   $$\dfrac{2.25 \cdot 180.2}{280.4} \approx 1.45\,\mathrm{g}$$
   of glucose per gram. The mass increases because oxygen is incorporated into the molecule; the dry matter of a germinating seed can therefore temporarily increase.
7. (c) The glyoxylate cycle, with isocitrate lyase and malate synthase, bypasses the steps in which $\mathrm{CO_2}$ is released. Humans do not have this cycle. For every two carbons that enter as acetyl, two leave as $\mathrm{CO_2}$, so no additional oxaloacetate is formed.
8. An acid with $17$ C gives seven acetyl-CoA and one propionyl-CoA ($7 \cdot 2 + 3 = 17$). Propionyl-CoA becomes succinyl-CoA and then oxaloacetate; two of these give one glucose. The cow uses the same pathway for propionate from the rumen, which is her main source of glucose.
9. Answer: $116$ ATP; about $1.45\,\mathrm{g}$ of glucose; humans have no glyoxylate cycle, but an odd chain enters the cycle as succinyl-CoA.

## Drugače: Na sliki

Draw both pathways in the same cell and find the place where one affects the other. The two mitochondrial membranes are drawn as a single band; CPT1 is in fact in the outer one.

:::risba skica
opis: Diagram of a liver cell. A horizontal band combines the outer and inner mitochondrial membranes in simplified form, with the cytosol above and the matrix below. On the left acyl-CoA passes from the cytosol through CPT1 into the matrix, where β-oxidation makes acetyl-CoA. On the right citrate passes from the matrix into the cytosol, where malonyl-CoA is formed and from it palmitate. The dashed arrow from malonyl-CoA to CPT1 means inhibition.
območje: 0; 0 .. 330; 240
pravokotnik: 0; 98 .. 330; 118 | siva
napis: 60; 214 | acyl-CoA
puščica: 60; 202 -> 60; 124 | | | modra
pravokotnik: 35; 94 .. 85; 122 | ozadje
napis: 60; 108 | CPT1
puščica: 60; 92 -> 60; 74 | | | modra
napis: 60; 62 | β-oxidation
puščica: 60; 50 -> 60; 32 | | | modra
napis: 60; 20 | acetyl-CoA
puščica: 102; 20 -> 194; 20
napis: 225; 20 | citrate
puščica: 225; 32 -> 225; 130 | | | zelena
napis: 225; 140 | citrate
puščica: 225; 151 -> 225; 166 | | | zelena
napis: 225; 177 | malonyl-CoA
puščica: 225; 188 -> 225; 203 | | | zelena
napis: 225; 214 | palmitate
puščica: 184; 172 -> 88; 126 | | | rdeča črtkano
napis: 128; 166 | inhibits
napis: 292; 156 | cytosol
napis: 292; 62 | matrix
:::

Follow three scenes with your eyes:

1. **After a meal.** There is plenty of citrate and the right-hand flow runs upwards into palmitate. Through the dashed arrow malonyl-CoA almost closes CPT1; the left side barely runs.
2. **At night.** Glucagon inhibits ACC. The dashed arrow fades, CPT1 opens and the left-hand flow runs into acetyl-CoA.
3. **After two days without food.** The left-hand flow is so strong that acetyl-CoA exceeds the capacity of the cycle. Little citrate is formed because oxaloacetate is lacking. The surplus goes into ketone bodies.

## Drugače: Uporaba v stroki

- **Newborn screening.** From a drop of blood from the heel a mass spectrometer measures acylcarnitines of different lengths. The length that accumulates shows which enzyme is not working.
- **Livestock farming.** Free fatty acids and 3-hydroxybutyrate in the blood reveal an energy deficit in a herd even before the milk yield falls. A vet can prescribe propylene glycol, from which glucose is made in the liver.
- **Pharmacy.** Inhibitors of the SGLT2 transporter remove glucose in the urine and lower insulin. Rarely, they trigger ketoacidosis at almost normal glucose, so the pharmacist teaches the patient that nausea, vomiting or rapid breathing require immediate contact with a doctor.
- **Skin care.** Sebaceous glands synthesise fatty acids for sebum themselves. Inhibition of ACC in the skin was tested as an approach to treating acne, but large clinical trials did not confirm an effect.
- **Plants.** Some herbicides inhibit the plastid ACC of grasses. Broadleaved plants mostly have a different form of the enzyme and survive the spraying.

## Drugače: Bolj natančno

**Why breakdown uses FAD and not $\mathrm{NAD^+}$ in the first step.** Removing hydrogens from a saturated chain ($\mathrm{CH_2{-}CH_2}$ to $\mathrm{CH{=}CH}$) releases too little energy to reduce $\mathrm{NAD^+}$. Bound FAD has a more positive potential and accepts the electrons. It passes them to the carrier ETF, and this to ubiquinone, thus bypassing complex I. Hence $1.5$ instead of $2.5$ ATP.

**Peroxisomes.** Chains with more than $20$ carbons start to be shortened in peroxisomes. There acyl-CoA oxidase transfers the electrons directly to oxygen, $\mathrm{H_2O_2}$ is formed, and the energy of the first step is lost as heat. β-oxidation in plants works in the same way, so our balance $7n - 6$ does not hold for them.

**Ketogenesis and cholesterol.** HMG-CoA is formed in two places. In the liver matrix it leads to ketone bodies, while in the cytosol HMG-CoA reductase converts it into mevalonate for cholesterol. Statins inhibit only the reductase, so they do not directly stop ketogenesis.

**The source of NADPH in animals.** When oxaloacetate in the cytosol is converted via malate into pyruvate, malic enzyme gives one NADPH per exported citrate. Eight citrates cover eight of the fourteen NADPH; six are contributed by the pentose phosphate pathway. Returning pyruvate to oxaloacetate, however, costs one ATP per molecule.

## Preveri se

? The graph shows schematically the blood concentrations of an adult during complete fasting. After how many days does 3-hydroxybutyrate first exceed glucose?
:::risba graf
opis: Two curves in mmol/L against days of fasting. Solid line, glucose: 5 at the start, 4.2 on day one, 3.6 from day three onwards. Dashed line, 3-hydroxybutyrate: 0.1 at the start, 0.4 on day one, 1.6 on day two, 3.6 on day four, 5 on day eight. The lines cross on day four.
x: 0 .. 8 | 1 | time [days]
y: 0 .. 6 | 1 | c [mmol/L]
črta: 0; 5 -> 1; 4,2 -> 3; 3,6 -> 8; 3,6 | modra
črta: 0; 0,1 -> 1; 0,4 -> 2; 1,6 -> 4; 3,6 -> 8; 5 | oranžna črtkano
napis: 6,8; 3,2 | glucose
napis: 5,6; 5,1 | 3-hydroxybutyrate
:::
= 4 | 0.3
~ 3 | On day three glucose levels off, but the ketone bodies are still below it.
~ 3.6 | This is the concentration at the crossing point (vertical axis). The time is read on the horizontal axis.
~ 8 | On day eight 3-hydroxybutyrate is highest on the graph. It exceeded glucose earlier.
> The lines cross at $4$ days and $3.6\,\mathrm{mmol/L}$. Glucose levels off because the liver keeps making it, while the brain partly replaces it with ketone bodies.

? Work out how much ATP the complete oxidation of arachidic acid from peanut oil gives ($20$ C, saturated).
= 134 | 1
~ 138 | You counted ten rounds. There are $20/2 - 1 = 9$ rounds, because the last cut gives two acetyl-CoA.
~ 136 | You forgot to subtract activation, which costs two ATP.
~ 98 | This is only the ATP from ten acetyl-CoA after activation. The NADH and $\mathrm{FADH_2}$ from nine rounds are missing.
> $9 \cdot 4 + 10 \cdot 10 - 2 = 134$, the same as $7 \cdot 20 - 6$.

? Why does the liver not use the ketone bodies that it makes for its own energy?
- Because ketone bodies cannot enter mitochondria.
~ They are even formed in liver mitochondria, and they enter the mitochondria of other tissues without difficulty.
+ Because it has no thiophorase to activate acetoacetate with CoA again.
- Because the liver does not need energy during fasting.
~ It needs a lot, mainly for gluconeogenesis. It gets it from β-oxidation.
> Without the transfer of CoA from succinyl-CoA, acetoacetate does not become acetoacetyl-CoA. The liver therefore exports it and no futile cycle arises.

? Isolated mitochondria completely break down a saturated fatty acid with an even number of carbons. In the rounds of β-oxidation alone, exactly $6$ molecules of $\mathrm{FADH_2}$ are formed. How many carbons does the acid have?
= 14
~ 12 | You multiplied six rounds by two. The last round gives two acetyl-CoA, so there are seven pieces.
~ 6 | This is the number of rounds, not of carbons.
> One $\mathrm{FADH_2}$ per round means $6$ rounds and $7$ acetyl-CoA, that is $7 \cdot 2 = 14$ carbons (myristic acid).

? An experimental cream inhibits acetyl-CoA carboxylase in the cells of sebaceous glands. What do you expect in these cells?
- Less synthesis and less β-oxidation, because the pathways are linked.
~ They are linked in opposite ways: malonyl-CoA enables one and inhibits the other.
- More synthesis, because acetyl-CoA is not used up for malonyl-CoA.
~ Acetyl-CoA can be built into the chain only as malonyl-CoA. Without it synthesis stalls.
+ Less synthesis of fatty acids and easier entry of acyl groups into the mitochondria.
> Malonyl-CoA falls. The synthase is left without its building block and CPT1 without its inhibitor, so less sebum is made.

:::simboli
N | number of ATP molecules per molecule of fuel (subscript HB: number of 3-hydroxybutyrates) | N_\text{ATP} = 7n - 6 | – | saturated chain with even $n$
n | number of carbons in the chain (with a subscript: amount of substance) | | – | $n_\text{g}$ is glucose per mole of palmitate
M | molar mass | | g/mol
Y | yield of product per mass of glucose | Y = \frac{M_\text{p}}{n_\text{g} \cdot M_\text{g}} | g/g
:::

<<RACUN
enako: 4*(n/2-1)+10*n/2-2 | 7*n-6
vrednost: 7*16-6 | 106
vrednost: 120-1.5-2.5 | 116
vrednost: 5*4+6*10-2 | 78
vrednost: 78/200.3/(32/180.2) | 2.19
vrednost: 2.5+2*10-1 | 21.5
vrednost: 7*4-2-4*2.5 | 16
vrednost: 16+4*21.5 | 102
vrednost: 4+14/12 | 5.167
vrednost: 256.4/(5.1667*180.2) | 0.275
vrednost: 100/0.27539 | 363
vrednost: 8+40-(8+7+14/12) | 31.8
vrednost: 4*4+4*10-2 | 54
vrednost: 150/104.1/4*256.4 | 92.4
vrednost: 150/104.1*21.5 | 31.0
vrednost: 150/104.1*21.5/32*180.2 | 174
vrednost: 2.25*180.2/280.4 | 1.45
vrednost: 9*4+10*10-2 | 134
molska: C12H24O2 | 200.3
molska: C16H32O2 | 256.4
molska: C18H32O2 | 280.4
molska: C4H8O3 | 104.1
>>
