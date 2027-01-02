---
izvirnik: f4305546f630
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

“Tadpoles excrete ammonia, adult frogs urea,” says a classmate beside a pond that has shrunk to a puddle in the summer drought. “In transamination an amino acid loses its amino group, so ammonia is released. The kidneys then convert it into urea.”

There are two mistakes in this claim, and both are important. Ammonia ($\mathrm{NH_3}$, in the cell mostly $\mathrm{NH_4^+}$) is toxic even at low concentrations, especially to the nervous system. A tadpole in water flushes it out through its gills without difficulty. A frog on land cannot, since diluting it would take too much water. In its liver it therefore converts it into urea, which is less toxic and can be excreted in more concentrated urine.

Once you understand where the amino group is released and where urea is made, you will be able to answer your classmate. You will also see why mammals pay with ATP to excrete nitrogen.

## Razlaga

Proteins in the body are constantly being broken down and renewed. We cannot store amino acids as a reserve in the way we store glucose in glycogen or fatty acids in triglycerides. We therefore break down surplus amino acids. The carbon skeleton is a useful fuel, but the nitrogen must be removed safely.

**1. Transamination: transfer, not removal.** Think of a kinase. Hexokinase transfers a phosphate group from ATP to glucose, but no free phosphate appears in the process. The phosphate merely changes its carrier.

Transamination does the same with an amino group. An **aminotransferase** (transaminase) transfers the amino group from an amino acid to an **α-keto acid**, most often to α-ketoglutarate:

$$\text{amino acid} + \alpha\text{-ketoglutarate} \rightleftharpoons \text{α-keto acid} + \text{glutamate}$$

The difference from hexokinase: hexokinase uses ATP and its reaction is practically irreversible. Transamination does not use ATP and is reversible, because one C–N bond is broken and an identical one is formed elsewhere.

During the transfer the amino group is held temporarily by the coenzyme **pyridoxal 5'-phosphate** (PLP), which is made from vitamin $\mathrm{B_6}$. PLP accepts the amino group and becomes pyridoxamine phosphate; this then passes it on to the α-keto acid.

:::premisli
A cell has 100 molecules of alanine and 100 molecules of α-ketoglutarate. How many amino groups are there in the cell after complete transamination?
---
Still 100. Transamination only moves the amino groups from alanine to glutamate. A second step is needed to remove the nitrogen.
:::

**2. Oxidative deamination: here ammonia really is released.** Glutamate collects the amino groups of almost all amino acids. In the mitochondria of liver cells **glutamate dehydrogenase** splits off the amino group as $\mathrm{NH_4^+}$:

$$\text{glutamate} + \mathrm{NAD^+} + \mathrm{H_2O} \to \alpha\text{-ketoglutarate} + \mathrm{NH_4^+} + \mathrm{NADH} + \mathrm{H^+}$$

A comparison of the two steps:

| Property | transamination | oxidative deamination |
|---|---|---|
| enzyme | aminotransferases, PLP | glutamate dehydrogenase |
| what happens to $\mathrm{NH_2}$ | it is transferred | it is split off as $\mathrm{NH_4^+}$ |
| oxidation | no | yes, NADH is formed |
| where | almost all tissues | mainly liver mitochondria |

Your classmate's first mistake is now clear: ammonia is not released in transamination but in the deamination of glutamate.

**3. The urea cycle alongside the citric acid cycle.** You already know the citric acid cycle: the carrier oxaloacetate accepts an acetyl group, and after a round of reactions oxaloacetate is regenerated. The urea cycle (Krebs and Henseleit, 1932) works on the same principle. Here the carrier is **ornithine**, which accepts a nitrogen-containing group and is regenerated at the end.

The steps take place in the liver, the first two in the mitochondrion and the others in the cytosol:

1. **Carbamoyl phosphate synthetase I:** $\mathrm{NH_4^+} + \mathrm{HCO_3^-} + 2\,\mathrm{ATP} \to$ carbamoyl phosphate $+ 2\,\mathrm{ADP} + \mathrm{P_i}$. The first nitrogen enters.
2. **Ornithine transcarbamoylase:** carbamoyl phosphate + ornithine → citrulline $+ \mathrm{P_i}$. Citrulline leaves the mitochondrion.
3. **Argininosuccinate synthetase:** citrulline + aspartate + ATP → argininosuccinate + AMP + $\mathrm{PP_i}$. The second nitrogen enters with **aspartate**.
4. **Argininosuccinate lyase:** argininosuccinate → arginine + fumarate.
5. **Arginase:** arginine + $\mathrm{H_2O}$ → **urea** + ornithine. Ornithine returns to the mitochondrion.

A sketch of the cycle:

:::risba skica
opis: The urea cycle as a circle of four compounds. At the top, ammonium and hydrogencarbonate give carbamoyl phosphate, using 2 ATP. This enters between ornithine at the upper left and citrulline at the upper right. Citrulline with aspartate gives argininosuccinate at the lower right, using ATP. From this arginine is formed at the lower left, while fumarate leaves downwards. Urea leaves downwards from arginine, ornithine is regenerated and the circle closes.
območje: 0; 0 .. 10; 9
napis: 4,5; 8,4 | NH₄⁺ + HCO₃⁻ (2 ATP) | sredina
puščica: 4,5; 8,1 -> 4,5; 7,4
napis: 4,5; 7,1 | carbamoyl phosphate | sredina
puščica: 4,5; 6,8 -> 4,5; 5,6
napis: 2; 5,5 | ornithine | sredina
puščica: 2,9; 5,5 -> 6,1; 5,5 | | | modra
napis: 7,2; 5,5 | citrulline | sredina
puščica: 7,2; 5,2 -> 7,2; 2,8 | | | modra
napis: 7; 4 | + aspartate (ATP) | levo
napis: 7,2; 2,5 | argininosuccinate | sredina
puščica: 5,1; 2,5 -> 2,9; 2,5 | | | modra
napis: 2; 2,5 | arginine | sredina
puščica: 2; 2,8 -> 2; 5,2 | | | modra
puščica: 2; 2,2 -> 2; 1 | | | oranžna
napis: 2; 0,7 | urea | sredina
puščica: 7,2; 2,2 -> 7,2; 1
napis: 7,2; 0,7 | fumarate | sredina
:::

| Property | citric acid cycle | urea cycle |
|---|---|---|
| regenerated carrier | oxaloacetate | ornithine |
| what enters | acetyl-CoA | $\mathrm{NH_4^+}$, $\mathrm{HCO_3^-}$, aspartate |
| energy | produced (NADH, $\mathrm{FADH_2}$, GTP) | used (3 ATP) |
| where | mitochondrion | mitochondrion and cytosol |

For one molecule of urea the cell uses 3 molecules of ATP but as many as 4 high-energy bonds, because in step 3 ATP is broken down to AMP. Urea, $\mathrm{CO(NH_2)_2}$, carries **two** nitrogen atoms: one from $\mathrm{NH_4^+}$ and one from aspartate.

The two cycles are linked. Fumarate is converted into malate and oxaloacetate, and this by transamination back into aspartate. Your classmate's second mistake: urea is made in the **liver**, and the kidneys only excrete it.

:::premisli
Your classmate concludes: for 1000 molecules of urea the liver must receive 1000 molecules of ornithine from food. How much ornithine is actually used up, net?
---
None. Ornithine is regenerated in every turn, just like oxaloacetate in the citric acid cycle. That is why a small amount of it is enough.
:::

**4. Where the carbon skeleton goes.** After transamination an α-keto acid remains. Alanine gives pyruvate, aspartate gives oxaloacetate, and glutamate gives α-ketoglutarate. Such amino acids are called **glucogenic**, because glucose can be made from them. Leucine and lysine give only acetyl-CoA or acetoacetate. Ketone bodies can be made from them, but glucose cannot, so they are **ketogenic**.

## Rešeni primeri

### Example 1: transamination of alanine

In the liver alanine reacts with α-ketoglutarate in the presence of the enzyme alanine aminotransferase (ALT). Which products are formed?

**Podatki:** alanine (side chain $\mathrm{-CH_3}$), α-ketoglutarate, the enzyme ALT with the coenzyme PLP
**Iščemo:** both products

:::formula
amino acid$_1$ + α-keto acid$_2$ $\rightleftharpoons$ α-keto acid$_1$ + amino acid$_2$
:::

**Rešitev:**

1. Alanine gives up its amino group; a keto group remains in its place. The carbon skeleton with three C atoms is **pyruvate**.
2. α-ketoglutarate accepts the amino group and becomes **glutamate**.
3. Answer: alanine + α-ketoglutarate $\rightleftharpoons$ pyruvate + glutamate. No ammonia is formed.

### Example 2: the lungfish in a drought

During the dry season the African lungfish lies dormant, buried in dried mud. There is no water for flushing out ammonia, so it stores nitrogen as urea. Suppose that in one day it removes $0.84\,\mathrm{g}$ of nitrogen from amino acids. How much urea is formed, and how much ATP does it use?

**Podatki:** $m(\mathrm{N}) = 0.84\,\mathrm{g}$, $M(\mathrm{N}) = 14\,\mathrm{g/mol}$, $M(\text{urea}) = 60\,\mathrm{g/mol}$, 3 ATP per molecule of urea
**Iščemo:** the mass of urea and the amount of ATP

:::formula
$n(\mathrm{N}) = \dfrac{m(\mathrm{N})}{M(\mathrm{N})}$, $n(\text{urea}) = \dfrac{n(\mathrm{N})}{2}$, $n(\mathrm{ATP}) = 3 \cdot n(\text{urea})$
:::

**Rešitev:**

1. Amount of nitrogen: $\dfrac{0.84\,\mathrm{g}}{14\,\mathrm{g/mol}} = 0.06\,\mathrm{mol}$.
2. Each urea carries two nitrogens: $\dfrac{0.06\,\mathrm{mol}}{2} = 0.03\,\mathrm{mol}$ of urea.
3. Mass: $0.03\,\mathrm{mol} \cdot 60\,\mathrm{g/mol} = 1.8\,\mathrm{g}$.
4. ATP: $3 \cdot 0.03\,\mathrm{mol} = 0.09\,\mathrm{mol}$.
5. Answer: $1.8\,\mathrm{g}$ of urea is formed, and the lungfish uses $0.09\,\mathrm{mol}$ of ATP for it. This is the price of surviving without water.

### Example 3: from urea back to proteins

In 24 hours an adult excretes $30\,\mathrm{g}$ of urea. Proteins contain on average $16\,\%$ nitrogen. How much protein has been broken down if all the nitrogen comes from it?

**Podatki:** $m(\text{urea}) = 30\,\mathrm{g}$, $M(\text{urea}) = 60\,\mathrm{g/mol}$, $M(\mathrm{N}) = 14\,\mathrm{g/mol}$, fraction of N in proteins $16\,\%$
**Iščemo:** the mass of protein broken down

:::formula
$m(\mathrm{N}) = 2 \cdot \dfrac{m(\text{urea})}{M(\text{urea})} \cdot M(\mathrm{N})$, $m(\text{protein}) = \dfrac{m(\mathrm{N})}{0.16}$
:::

**Rešitev:**

1. Amount of urea: $\dfrac{30\,\mathrm{g}}{60\,\mathrm{g/mol}} = 0.5\,\mathrm{mol}$.
2. There is twice as much nitrogen, because urea has two N: $1\,\mathrm{mol}$, which is $14\,\mathrm{g}$.
3. Protein: $\dfrac{14\,\mathrm{g}}{0.16} = 87.5\,\mathrm{g}$ (dividing by $0.16$ is the same as multiplying by $6.25$).
4. Answer: approximately $88\,\mathrm{g}$ of protein was broken down (two significant figures, like the data).

### Example 4: now it's your turn

Researchers give a rat alanine with the heavy isotope $^{15}\mathrm{N}$ in its amino group. Can they find molecules in the urea that have $^{15}\mathrm{N}$ at both nitrogens?

**Podatki:** alanine with $^{15}\mathrm{N}$, the enzymes ALT, AST (aspartate aminotransferase), glutamate dehydrogenase and the urea cycle
**Iščemo:** the route of $^{15}\mathrm{N}$ to both nitrogens of urea

:::formula
ALT: alanine + α-ketoglutarate → pyruvate + glutamate; AST: glutamate + oxaloacetate → α-ketoglutarate + aspartate
:::

**Rešitev:**

1. ALT transfers $^{15}\mathrm{N}$ from alanine to glutamate.
2. The route to the first nitrogen: glutamate dehydrogenase releases $^{15}\mathrm{NH_4^+}$, which enters carbamoyl phosphate.
3. Now find the route to the second nitrogen yourself, then check:

:::premisli
How does $^{15}\mathrm{N}$ get to the second nitrogen of urea?
---
Through AST: labelled glutamate passes its amino group to oxaloacetate, forming aspartate with $^{15}\mathrm{N}$. In step 3 of the cycle this brings in the second nitrogen. Because both nitrogens come from glutamate, molecules with two $^{15}\mathrm{N}$ are possible.
:::

## Pogoste napake

- **“Ammonia is released in transamination.”** Transamination only transfers the amino group to an α-keto acid; the number of amino groups does not change. $\mathrm{NH_4^+}$ is released in the oxidative deamination of glutamate.
- **“Urea is made in the kidneys.”** Because we find it in urine, we attribute it to the kidneys. The urea cycle takes place in the liver; the blood then carries the urea to the kidneys.
- **“Both nitrogens of urea come from free ammonia.”** The first comes from $\mathrm{NH_4^+}$ through carbamoyl phosphate, the second from aspartate. What matters in calculations is that urea carries two N.
- **“The urea cycle provides energy like the citric acid cycle.”** Because both are cycles, we mix them up. The urea cycle uses 3 ATP (4 high-energy bonds) per molecule of urea.
- **“The whole amino acid is excreted along with the nitrogen.”** Only the nitrogen is excreted; the carbon skeleton becomes pyruvate, oxaloacetate, α-ketoglutarate or acetyl-CoA and is used for energy or glucose.

## Povzetek

- We do not store amino acids; we break down the surplus, excrete the nitrogen and use the carbon skeleton.
- Transamination (aminotransferases, coenzyme PLP from vitamin $\mathrm{B_6}$) transfers the amino group to α-ketoglutarate, forming glutamate; the reaction is reversible and does not release $\mathrm{NH_4^+}$.
- Glutamate dehydrogenase in liver mitochondria releases $\mathrm{NH_4^+}$ (oxidative deamination).
- The urea cycle in the liver: carbamoyl phosphate + ornithine → citrulline; + aspartate → argininosuccinate → arginine + fumarate; arginase → urea + ornithine. It uses 3 ATP (4 high-energy bonds).
- Urea has two N: from $\mathrm{NH_4^+}$ and from aspartate. Ornithine is regenerated like oxaloacetate in the citric acid cycle.
- Many aquatic animals (bony fish, tadpoles) excrete ammonia, land mammals and adult amphibians urea.

## Za izpit

You need to be able to state:
- the definition of transamination with its general equation, the role of PLP, and why the reaction is reversible and uses no ATP;
- the glutamate dehydrogenase reaction and the difference between transamination and oxidative deamination (enzyme, fate of the amino group, oxidation, location);
- all five steps of the urea cycle with their enzymes, substrates, products and location in the cell (mitochondrion or cytosol);
- the origin of both nitrogens of urea ($\mathrm{NH_4^+}$ and aspartate) and the origin of the carbon ($\mathrm{HCO_3^-}$);
- the energy balance: 3 ATP but 4 high-energy bonds per molecule of urea, with an explanation;
- the link with the citric acid cycle through fumarate and aspartate, and the division of amino acids into glucogenic and ketogenic.

### Task 1

A patient consumes $90\,\mathrm{g}$ of protein per day, containing $16\,\%$ nitrogen. In 24 hours he excretes in his urine $24\,\mathrm{g}$ of urea and a further $2.0\,\mathrm{g}$ of nitrogen in other compounds (ammonium, creatinine, uric acid), and loses $2.0\,\mathrm{g}$ of nitrogen in his faeces and through the skin. $M(\text{urea}) = 60\,\mathrm{g/mol}$, $M(\mathrm{N}) = 14\,\mathrm{g/mol}$. (a) Calculate the nitrogen balance (nitrogen intake minus nitrogen output) and state what its sign means. (b) How much body protein does the patient lose or gain, net, per day? (c) What fraction of the excreted nitrogen is in urea? (d) How many moles of ATP and how many moles of high-energy bonds does the liver use for the excreted urea?

**Rešitev:**

1. Nitrogen intake: $90\,\mathrm{g} \cdot 0.16 = 14.4\,\mathrm{g}$.
2. Amount of urea: $\dfrac{24\,\mathrm{g}}{60\,\mathrm{g/mol}} = 0.4\,\mathrm{mol}$.
3. Urea carries two N, so the amount of nitrogen is $2 \cdot 0.4\,\mathrm{mol} = 0.8\,\mathrm{mol}$, which is $0.8\,\mathrm{mol} \cdot 14\,\mathrm{g/mol} = 11.2\,\mathrm{g}$.
4. Total nitrogen output: $11.2\,\mathrm{g} + 2.0\,\mathrm{g} + 2.0\,\mathrm{g} = 15.2\,\mathrm{g}$.
5. Balance: $14.4\,\mathrm{g} - 15.2\,\mathrm{g} = -0.8\,\mathrm{g}$ of nitrogen per day. The balance is negative: the patient excretes more nitrogen than he consumes, so he is breaking down his own proteins.
6. Net loss of protein: $\dfrac{0.8\,\mathrm{g}}{0.16} = 5\,\mathrm{g}$ per day.
7. Fraction of nitrogen in urea: $\dfrac{11.2\,\mathrm{g}}{15.2\,\mathrm{g}} \approx 0.74$, that is, about $74\,\%$.
8. ATP: $3 \cdot 0.4\,\mathrm{mol} = 1.2\,\mathrm{mol}$. High-energy bonds: $4 \cdot 0.4\,\mathrm{mol} = 1.6\,\mathrm{mol}$.
9. Answer: (a) the balance is $-0.8\,\mathrm{g}$ N per day, negative; (b) the patient has a net loss of $5\,\mathrm{g}$ of protein per day; (c) urea contains about $74\,\%$ of the excreted nitrogen; (d) the liver uses $1.2\,\mathrm{mol}$ of ATP, or $1.6\,\mathrm{mol}$ of high-energy bonds.

### Task 2

Derive the overall equation of the urea cycle from the five steps. Use it to explain why the cycle uses 3 molecules of ATP but 4 high-energy bonds, and why ornithine does not appear in the overall equation.

**Rešitev:**

1. Step 1: $\mathrm{NH_4^+} + \mathrm{HCO_3^-} + 2\,\mathrm{ATP} \to$ carbamoyl phosphate $+ 2\,\mathrm{ADP} + \mathrm{P_i}$.
2. Step 2: carbamoyl phosphate + ornithine → citrulline $+ \mathrm{P_i}$. The phosphate carried by carbamoyl phosphate is released here.
3. Step 3: citrulline + aspartate + ATP → argininosuccinate + AMP $+ \mathrm{PP_i}$.
4. Step 4: argininosuccinate → arginine + fumarate.
5. Step 5: arginine $+ \mathrm{H_2O}$ → urea + ornithine.
6. Add up the equations. Carbamoyl phosphate, citrulline, argininosuccinate and arginine are formed in one step and used up in the next, so they cancel. Ornithine is used up in step 2 and formed in step 5, so it cancels too.
7. Overall equation: $\mathrm{NH_4^+} + \mathrm{HCO_3^-} + \text{aspartate} + 3\,\mathrm{ATP} + \mathrm{H_2O} \to \text{urea} + \text{fumarate} + 2\,\mathrm{ADP} + \mathrm{AMP} + 2\,\mathrm{P_i} + \mathrm{PP_i}$.
8. ATP: 2 molecules are used in step 1 and one in step 3, 3 altogether.
9. Bonds: two molecules of ATP are broken down to ADP (2 bonds). The third is broken down to AMP and $\mathrm{PP_i}$ (1 bond), and then $\mathrm{PP_i}$ is cleaved into $2\,\mathrm{P_i}$ (1 more bond). Altogether $2 + 1 + 1 = 4$ bonds. In other words: two phosphorylations are needed to turn AMP back into ATP.
10. Answer: ornithine is a carrier that is regenerated in every turn, so it does not appear in the overall equation. The cycle uses 3 ATP but 4 high-energy bonds, because one molecule of ATP is broken down to AMP.

### Task 3

A student claims: “Both nitrogens of urea are released as ammonia in transamination, and the kidneys then make the urea.” State precisely all the mistakes in the claim and explain where each of the two nitrogens comes from if we start from alanine. Write down the corresponding reactions.

**Rešitev:**

1. First mistake: ammonia is not released in transamination. An aminotransferase with the coenzyme PLP only transfers the amino group to an α-keto acid; the number of amino groups does not change.
2. Second mistake: only one nitrogen enters the cycle as free $\mathrm{NH_4^+}$, while the other enters bound in aspartate.
3. Third mistake: urea is made in the liver (the mitochondrion and cytosol of the liver cell), and the kidneys only excrete it.
4. Collecting nitrogen: alanine + α-ketoglutarate $\rightleftharpoons$ pyruvate + glutamate (ALT).
5. First nitrogen: glutamate $+ \mathrm{NAD^+} + \mathrm{H_2O} \to$ α-ketoglutarate $+ \mathrm{NH_4^+} + \mathrm{NADH} + \mathrm{H^+}$ (glutamate dehydrogenase, mitochondrion). The $\mathrm{NH_4^+}$ formed, together with $\mathrm{HCO_3^-}$ and 2 ATP, gives carbamoyl phosphate.
6. Second nitrogen: glutamate + oxaloacetate $\rightleftharpoons$ α-ketoglutarate + aspartate (AST). In step 3 aspartate reacts with citrulline to form argininosuccinate.
7. The carbon skeleton of aspartate leaves the cycle as fumarate, while its nitrogen stays in arginine and then in urea.
8. Answer: both nitrogens go through glutamate but by different routes: the first by oxidative deamination as $\mathrm{NH_4^+}$, the second by transamination into aspartate. Ammonia is released only in deamination, and urea is made in the liver.

## Drugače: Na sliki

Draw two touching wheels, like a pair of meshing cogwheels.

- **The left wheel** is the urea cycle. Ornithine is at the top. At the right edge two arrows point inwards: carbamoyl phosphate at the top (the first N), aspartate at the bottom (the second N). At the bottom an arrow points outwards: **urea**.
- **The right wheel** is the citric acid cycle. At the point where the wheels touch, fumarate leaves the left wheel and enters the right one. The right wheel turns it into oxaloacetate.
- By transamination oxaloacetate becomes aspartate and returns to the left wheel.

The picture shows why the two cycles are also called the “Krebs bicycle”: carbon circulates between them, while nitrogen enters only the left wheel and leaves it as urea.

## Drugače: Uporaba v stroki

**The clinical laboratory.** The aminotransferases ALT and AST are found in liver cells. When these are damaged, the enzymes leak into the blood. A healthy adult has a serum ALT below approximately $0.7\,\mathrm{\mu kat/L}$ (about $40\,\mathrm{U/L}$); in acute inflammation of the liver the value rises more than tenfold. Because urea is excreted by the kidneys, a raised concentration of it in the blood points to impaired kidney function.

**Animal science.** Microbes in a cow's rumen break down feed proteins to ammonia. The liver converts the surplus into urea, which also passes into the milk. A farmer therefore uses the urea in milk to assess the ration: approximately $15$ to $30\,\mathrm{mg}$ per $100\,\mathrm{mL}$ is appropriate. A higher value means too much protein relative to energy; the cow pays for the surplus nitrogen with ATP.

**Biotechnology.** Animal cells in a bioreactor break down glutamine and release ammonium into the medium. Even a few $\mathrm{mmol/L}$ inhibit growth and impair the quality of the product, so ammonium is monitored continuously. Industry uses modified PLP aminotransferases for the synthesis of chiral amines, for example for the drug sitagliptin.

**Agronomy.** Urea is a fertiliser with $46\,\%$ nitrogen. The urease of soil bacteria breaks it down to ammonia, which can escape into the air, so urease inhibitors are added to the fertiliser.

## Preveri se

? Which statement about transamination is correct?
- $\mathrm{NH_4^+}$ is released in transamination.
~ The amino group is only transferred to an α-keto acid; $\mathrm{NH_4^+}$ is released only in the deamination of glutamate.
- Transamination uses ATP, so it is irreversible.
~ This is true of hexokinase, not of transaminases: one C–N bond is broken and an identical one is formed, so the reaction is reversible.
+ The coenzyme is pyridoxal 5'-phosphate, which temporarily accepts the amino group.
- Transamination takes place only in the kidneys.
~ Aminotransferases are present in almost all tissues, most of all in the liver and muscles.
> PLP from vitamin $\mathrm{B_6}$ takes over the amino group (it becomes pyridoxamine phosphate) and passes it on to an α-keto acid.

? How many moles of ATP does the liver use when it converts $4\,\mathrm{mol}$ of nitrogen into urea?
- $12\,\mathrm{mol}$
~ This is 3 ATP per nitrogen. One urea carries two N, so there is only $2\,\mathrm{mol}$ of urea.
+ $6\,\mathrm{mol}$
- $3\,\mathrm{mol}$
~ You get this if you count only one urea. $4\,\mathrm{mol}$ of N gives $2\,\mathrm{mol}$ of urea.
- $4\,\mathrm{mol}$
~ The number of ATP is not equal to the number of nitrogens; each urea costs 3 ATP.
> $4\,\mathrm{mol}$ of N gives $2\,\mathrm{mol}$ of urea, and each uses 3 ATP: $2 \cdot 3 = 6\,\mathrm{mol}$ of ATP.

? A student calculates protein from $24\,\mathrm{g}$ of urea: (1) $n = \dfrac{24\,\mathrm{g}}{60\,\mathrm{g/mol}} = 0.4\,\mathrm{mol}$. (2) There is $0.4\,\mathrm{mol}$ of nitrogen, that is $5.6\,\mathrm{g}$. (3) The mass of protein is $\dfrac{5.6\,\mathrm{g}}{0.16} = 35\,\mathrm{g}$. Where is the mistake?
- In step 1: the molar mass of urea is not $60\,\mathrm{g/mol}$.
~ $M(\mathrm{CO(NH_2)_2}) = 12 + 16 + 2 \cdot (14 + 2) = 60\,\mathrm{g/mol}$; the step is correct.
+ In step 2: urea has two nitrogens, so there is $0.8\,\mathrm{mol}$ of N.
- In step 3: she should have divided by $16$, not by $0.16$.
~ The fraction $16\,\%$ is $0.16$; dividing by $16$ would give a hundred times too little.
> Correctly: $0.8\,\mathrm{mol}$ of N $= 11.2\,\mathrm{g}$, protein $\dfrac{11.2\,\mathrm{g}}{0.16} = 70\,\mathrm{g}$.

? What do the citric acid cycle and the urea cycle have in common?
- Both produce ATP.
~ The citric acid cycle gives NADH, $\mathrm{FADH_2}$ and GTP; the urea cycle uses ATP.
- Both take place entirely in the mitochondrion.
~ The citric acid cycle does, the urea cycle only partly; three steps are in the cytosol.
+ In both, the carrier molecule is regenerated at the end.
- Both take in nitrogen.
~ Only the urea cycle takes in nitrogen; acetyl-CoA enters the citric acid cycle.
> Oxaloacetate and ornithine respectively are regenerated in every turn, so a small amount of the carrier is enough.

? A tadpole excretes ammonia, an adult frog on land urea. Why does excretion change?
- Because a tadpole does not have a liver yet.
~ A tadpole does have a liver; what changes is the expression of the urea cycle enzymes.
+ Because ammonia is toxic and has to be strongly diluted with water, which is in short supply on land.
- Because an adult frog eats less protein.
~ The amount of protein affects the amount of nitrogen, not the form in which it is excreted.
- Because the frog gets energy from urea.
~ Conversion into urea uses energy (3 ATP per molecule), it does not provide it.
> Urea is less toxic and can be excreted with less water. The frog pays for this with ATP but saves water.

:::simboli
n | amount of substance | n(\mathrm{N}) = \dfrac{m(\mathrm{N})}{M(\mathrm{N})} | mol
m | mass | | g
M | molar mass | | g/mol | M(N) = 14 g/mol
\alpha | position next to the carboxyl group (the α-carbon) | | | part of the name, e.g. α-ketoglutarate; not a quantity
:::
