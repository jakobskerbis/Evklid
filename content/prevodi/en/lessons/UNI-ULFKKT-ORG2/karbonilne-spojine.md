---
izvirnik: fa9e4ea9578a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The C=O bond is stronger than the C=C bond: the average energy of a C=O double bond is around $745\,\text{kJ/mol}$, that of a C=C bond around $610\,\text{kJ/mol}$. You would expect this to make the carbonyl group more robust and less reactive. But it does not. Ethene does not react with water at room temperature, whereas methanal (formaldehyde) in water is converted almost entirely into its hydrate, methanediol.

This has consequences even in the music room. The cabinets of cheaper loudspeakers and many amplifiers are made of MDF boards glued with urea–formaldehyde adhesive. The adhesive forms because the nitrogen of urea attacks the carbon of formaldehyde all by itself. Formaldehyde reacts just as readily with the nitrogen in the proteins of our body, which is why it is harmful and why the regulations on its emission from furniture are strict. The carbonyl group reacts readily even at room temperature.

One word resolves the paradox: **polarity**. What matters is not how strong the bond is but where the electrons are shifted. Once you understand this, you can predict the reactions of aldehydes and ketones with water, alcohols, amines, hydrides and Grignard reagents, and understand the aldol reaction, which is used to build new C–C bonds.

## Razlaga

**First, one example all the way through.** We mix ethanal (acetaldehyde, CH$_3$CHO) with an aqueous solution of NaCN and a little acid. The product is 2-hydroxypropanenitrile, CH$_3$CH(OH)CN. How?

1. Oxygen is more electronegative than carbon, so it pulls the electrons of the C=O bond towards itself. The carbon has a partial positive charge ($\delta+$), the oxygen a partial negative one ($\delta-$).
2. The cyanide ion has a lone pair of electrons and a negative charge on carbon. This pair attacks the $\delta+$ carbonyl carbon. A **nucleophile** is a species with a lone pair of electrons (a Lewis base) that donates this pair to an electron-poor atom and forms a new covalent bond with it. An **electrophile** is an electron-poor atom or species (a Lewis acid) that accepts the pair.
3. At the same time the $\pi$ bond between C and O breaks, and its electron pair moves to the oxygen. This gives an **alkoxide ion**, CH$_3$CH(O$^-$)CN.
4. The alkoxide takes a proton from water or HCN. This gives a **cyanohydrin**: a compound with OH and CN groups on the same carbon.

Important: the $\sigma$ bond between C and O remains. Only the $\pi$ bond breaks: its electrons lie above and below the plane of the group and are already shifted towards the oxygen, so the nucleophile easily pushes them onto it. At the same time a new $\sigma$ bond to the carbon forms. This is the answer to the paradox in the introduction.

:::premisli
The carbonyl carbon in ethanal is planar (sp$^2$), while in the product it is tetrahedral. If we started with butanone, would we get a single enantiomer of the cyanohydrin?
---
No. The nucleophile attacks the planar group equally often from both sides, so a racemic mixture of the two enantiomers is formed.
:::

**Generalisation: nucleophilic addition.** The same steps apply to all aldehydes and ketones:

:::risba skica
opis: Scheme of nucleophilic addition in three structures. Left: the carbonyl compound, in which the carbon C with a partial positive charge is bonded by a double bond to the oxygen O and by single bonds to the groups R and R′; a negatively charged nucleophile Nu attacks the carbon, as shown by an arrow. Middle: the alkoxide, in which Nu, R, R′ and a negatively charged oxygen are bonded to the carbon by single bonds. Right, after protonation with H plus: the product, in which Nu, R, R′ and an OH group are bonded to the carbon.
območje: 0; 0,2 .. 18,5; 6
napis: 2; 3 | C
črta: 1,65; 3,3 -> 0,95; 3,9
napis: 0,65; 4,15 | R
črta: 1,65; 2,7 -> 0,95; 2,1
napis: 0,65; 1,85 | R'
črta: 2,4; 3,1 -> 3,5; 3,1
črta: 2,4; 2,9 -> 3,5; 2,9
napis: 3,8; 3 | O
napis: 2,75; 3,7 | δ+ | sredina | siva
napis: 1,2; 5,4 | Nu⁻ | sredina | modra
puščica: 1,4; 5 -> 2,05; 3,5 | | | modra
puščica: 5; 3 -> 6,2; 3
puščica: 11,8; 3 -> 13; 3 | H⁺ | nad
napis: 8,5; 3 | C
črta: 8,15; 3,3 -> 7,45; 3,9
napis: 7,15; 4,15 | R
črta: 8,15; 2,7 -> 7,45; 2,1
napis: 7,15; 1,85 | R'
črta: 8,9; 3 -> 10,0; 3
napis: 10,35; 3 | O⁻
črta: 8,5; 3,4 -> 8,5; 4,5
napis: 8,5; 4,9 | Nu
napis: 15; 3 | C
črta: 14,65; 3,3 -> 13,95; 3,9
napis: 13,65; 4,15 | R
črta: 14,65; 2,7 -> 13,95; 2,1
napis: 13,65; 1,85 | R'
črta: 15,4; 3 -> 16,5; 3
napis: 17; 3 | OH
črta: 15; 3,4 -> 15; 4,5
napis: 15; 4,9 | Nu
napis: 2,3; 0,8 | carbonyl | sredina | siva
napis: 8,8; 0,8 | alkoxide | sredina | siva
napis: 15,3; 0,8 | product | sredina | siva
podnapis: The nucleophile bonds to the carbonyl carbon, the π bond breaks, and after protonation the oxygen becomes OH.
:::

The nucleophile bonds to the carbon and the oxygen becomes OH. Only the nucleophile changes:

| nucleophile | product | note |
|---|---|---|
| H$_2$O | hydrate (geminal diol) | equilibrium |
| H$^-$ from NaBH$_4$ or LiAlH$_4$ | alcohol | aldehyde → primary, ketone → secondary |
| R–MgX (Grignard) | alcohol with a new C–C bond | followed by aqueous work-up |
| R–OH (with an acid catalyst) | hemiacetal, then acetal | an acetal protects the carbonyl |

**Nucleophilic addition** is a reaction in which a nucleophile bonds to the electrophilic carbon of a double bond, the $\pi$ bond breaks, and two species give one product. Nucleophiles that are also good leaving groups (H$_2$O, ROH, CN$^-$) add **reversibly**, so the outcome is an equilibrium. Hydride and the carbanion from a Grignard reagent add **irreversibly**, because H$^-$ and R$^-$ are very poor leaving groups. For hydration, $K_\text{hyd} = [\text{hydrate}]/[\text{aldehyde}]$ gives the fraction of hydrate $x = K_\text{hyd}/(1 + K_\text{hyd})$.

A Grignard reagent gives a primary alcohol with methanal, a secondary one with other aldehydes and a tertiary one with ketones: the carbonyl carbon keeps its two substituents and gains R as well, and the oxygen becomes OH.

A **hemiacetal** has an OH and an OR group on the same carbon, an **acetal** two OR groups. The mechanism of acetal formation with an acid as the catalyst:

1. protonation of the carbonyl oxygen increases $\delta+$ on the carbon, so that even the weak nucleophile ROH attacks it;
2. loss of a proton gives the hemiacetal;
3. protonation of the OH group of the hemiacetal turns it into a good leaving group, H$_2$O;
4. departure of water gives the resonance-stabilised oxonium ion R$_2$C=O$^+$R;
5. a second molecule of ROH attacks the carbon, and loss of a proton gives the acetal.

All the steps are reversible. We shift the equilibrium towards the acetal with an excess of alcohol and by removing water, whereas in aqueous acid the acetal is hydrolysed back. In basic conditions and towards nucleophiles an acetal is stable, so it **protects** the carbonyl group.

With amines ($\text{R–NH}_2$) the addition is followed by the departure of water: an **imine** with a C=N bond is formed. The amine adds to give a carbinolamine (OH and NHR groups on the same carbon), its protonated OH group leaves as water, and the iminium ion loses a proton. The reaction is fastest at a pH of around $4$–$5$: in more acidic conditions the amine is protonated (RNH$_3^+$) and is no longer a nucleophile, while in less acidic conditions OH is not protonated and does not leave. The reaction of urea in the adhesive starts in a similar way: addition to methanal gives hydroxymethylurea, which then links up into a network with loss of water.

**Aldehydes are more reactive than ketones.** There are two reasons. The alkyl groups of a ketone are electron-donating and reduce the partial positive charge on the carbon. They are also larger than hydrogen, so they block the nucleophile's path. Formaldehyde has two hydrogens and is the most reactive. This is easy to see from the hydrates: in water methanal is almost entirely hydrated, ethanal approximately half, and propanone (acetone) only to a few tenths of a per cent.

**The other face: the $\alpha$ atom.** The carbon right next to the carbonyl group is called the **$\alpha$ carbon**, and its hydrogens are the $\alpha$ hydrogens. These are unusually acidic: the $\text{p}K_\text{a}$ of propanone is around $19$, that of an alkane around $50$. When a base removes an $\alpha$ proton, the negative charge is shared between the $\alpha$ carbon and the oxygen. This resonance-stabilised anion is an **enolate**. An enolate is a nucleophile at the $\alpha$ carbon. If we protonate the enolate on oxygen, we get an **enol** (C=C–OH), a tautomer of the carbonyl compound; for simple aldehydes and ketones the keto–enol equilibrium lies strongly on the side of the carbonyl form.

:::premisli
What happens when an enolate meets another, still unchanged molecule of the same aldehyde? Which atom will attack which?
---
The $\alpha$ carbon of the enolate (the nucleophile) attacks the carbonyl carbon of the other molecule (the electrophile). This is a nucleophilic addition, except that the nucleophile is an enolate. A new C–C bond is formed.
:::

**Aldol reaction.** Two molecules of ethanal with dilute NaOH give 3-hydroxybutanal, CH$_3$CH(OH)CH$_2$CHO. The name “aldol” tells you that the product has both an **ald**ehyde group and an alcoh**ol** OH group. The OH group is on the $\beta$ carbon, two atoms away from the carbonyl. Because nothing is lost in an addition, the product has exactly the mass of the two molecules together. The mechanism with a base as the catalyst:

1. OH$^-$ removes an $\alpha$ proton and an enolate is formed (an equilibrium with little enolate);
2. the $\alpha$ carbon of the enolate attacks the carbonyl carbon of another molecule, giving an alkoxide with a new C–C bond;
3. the alkoxide takes a proton from water, the aldol is formed and OH$^-$ is regenerated.

On heating, the product loses water: OH from the $\beta$ carbon and H from the $\alpha$ carbon. This gives an **$\alpha,\beta$-unsaturated** carbonyl compound, but-2-enal from ethanal. We call this an **aldol condensation**. In basic conditions it proceeds by the E1cB mechanism: the base removes another $\alpha$ proton, and the enolate formed expels OH$^-$ from the $\beta$ carbon. The condition is therefore that the $\alpha$ carbon of the aldol still has a hydrogen. The reaction proceeds readily because the new C=C bond is conjugated with C=O.

In a **crossed aldol reaction** two different compounds take part. It proceeds cleanly only if one of them has no $\alpha$ hydrogens (e.g. benzaldehyde or methanal). That one can only be the electrophile, while the other provides the enolate.

## Rešeni primeri

### Example 1: adhesive for loudspeaker cabinets

The adhesive for the MDF boards from which loudspeaker cabinets are made uses formalin, an aqueous solution of methanal. The equilibrium constant for the hydration of methanal is $K_\text{hyd} = \dfrac{[\text{CH}_2(\text{OH})_2]}{[\text{HCHO}]} \approx 2.3 \cdot 10^3$. What fraction of the methanal in the solution is in the form of the hydrate?

**Podatki:** $K_\text{hyd} = 2.3 \cdot 10^3$ (water is the solvent and is included in $K$)
**Iščemo:** the fraction of hydrate $x$

:::formula
$x = \dfrac{[\text{hydrate}]}{[\text{hydrate}] + [\text{aldehyde}]} = \dfrac{K_\text{hyd}}{1 + K_\text{hyd}}$
:::

**Rešitev:**

1. We divide the numerator and the denominator by $[\text{aldehyde}]$, so only $K_\text{hyd}$ remains in the expression.
2. $x = \dfrac{2300}{1 + 2300} = \dfrac{2300}{2301} \approx 0.9996$.
3. Free methanal makes up only around $0.04\,\%$, but as it is consumed it is continuously replenished from the hydrate.
4. Answer: around $99.96\,\%$ of the methanal in formalin is in the form of methanediol.

### Example 2: reduction with NaBH$_4$

We have $3.61\,\text{g}$ of butanone ($M = 72.11\,\text{g/mol}$). Which product is formed with NaBH$_4$, and what is the minimum amount of NaBH$_4$ ($M = 37.83\,\text{g/mol}$) needed if each BH$_4^-$ ion donates four hydride ions?

**Podatki:** $m(\text{butanone}) = 3.61\,\text{g}$; $M(\text{butanone}) = 72.11\,\text{g/mol}$; $M(\text{NaBH}_4) = 37.83\,\text{g/mol}$; $1\,\text{mol BH}_4^- \to 4\,\text{mol H}^-$
**Iščemo:** the product and the minimum mass of NaBH$_4$

:::formula
$n = \dfrac{m}{M}$; $n(\text{NaBH}_4) = \dfrac{n(\text{ketone})}{4}$; $m = n \cdot M$
:::

**Rešitev:**

1. Hydride attacks the carbonyl carbon and the oxygen is protonated. The ketone gives a secondary alcohol: butan-2-ol.
2. $n(\text{butanone}) = \dfrac{3.61\,\text{g}}{72.11\,\text{g/mol}} \approx 0.0500\,\text{mol}$.
3. One BH$_4^-$ ion reduces four molecules of the ketone: $n(\text{NaBH}_4) = \dfrac{0.0500\,\text{mol}}{4} = 0.0125\,\text{mol}$.
4. $m(\text{NaBH}_4) = 0.0125\,\text{mol} \cdot 37.83\,\text{g/mol} \approx 0.473\,\text{g}$.
5. Answer: butan-2-ol is formed; we need at least $0.473\,\text{g}$ of NaBH$_4$ (in practice a slight excess).

### Example 3: aldol reaction of propanal

Propanal ($5.81\,\text{g}$, $M = 58.08\,\text{g/mol}$) is treated with dilute NaOH. Which aldol is formed, and what is the maximum amount we can obtain ($M = 116.16\,\text{g/mol}$)? What is the maximum amount of product if the mixture is heated and condensation takes place ($M = 98.15\,\text{g/mol}$)? After purification we isolate $3.93\,\text{g}$ of the enal; what is the yield? Would the same procedure with a mixture of propanal and ethanal give a single product?

**Podatki:** $m(\text{propanal}) = 5.81\,\text{g}$, $M(\text{propanal}) = 58.08\,\text{g/mol}$, $M(\text{aldol}) = 116.16\,\text{g/mol}$, $M(\text{enal}) = 98.15\,\text{g/mol}$, isolated $3.93\,\text{g}$ of the enal
**Iščemo:** the structures of the products, their maximum masses, the yield and the products of the crossed reaction with ethanal

:::formula
$2\,\text{propanal} \to \text{aldol}$; $\text{aldol} \to \text{enal} + \text{H}_2\text{O}$; $n(\text{aldol}) = \tfrac{1}{2}\,n(\text{propanal})$; yield $= \dfrac{m(\text{isolated})}{m(\text{maximum})}$
:::

**Rešitev:**

1. The $\alpha$ carbon of propanal is C2 (CH$_2$ next to CHO). The enolate CH$_3$CH$^-$–CHO attacks the carbonyl carbon of another molecule.
2. The new C–C bond connects C2 of the first molecule with C1 of the second. The product is CH$_3$CH$_2$CH(OH)–CH(CH$_3$)–CHO, 3-hydroxy-2-methylpentanal.
3. $n(\text{propanal}) = \dfrac{5.81\,\text{g}}{58.08\,\text{g/mol}} \approx 0.1000\,\text{mol}$, so $n(\text{aldol}) = 0.0500\,\text{mol}$.
4. $m(\text{aldol}) = 0.0500\,\text{mol} \cdot 116.16\,\text{g/mol} \approx 5.81\,\text{g}$; the mass is conserved because this is an addition.
5. On heating, water leaves (OH from C3, H from C2): 2-methylpent-2-enal is formed. The condensation is possible because C2 of the aldol still has one hydrogen. $m = 0.0500\,\text{mol} \cdot 98.15\,\text{g/mol} \approx 4.91\,\text{g}$.
6. Yield: $\dfrac{3.93\,\text{g}}{4.91\,\text{g}} \approx 0.800$, that is $80.0\,\%$.
7. The mixture with ethanal: both compounds have $\alpha$ hydrogens and both are electrophiles, so four aldols are formed: 3-hydroxybutanal (ethanal + ethanal), 3-hydroxy-2-methylpentanal (propanal + propanal), 3-hydroxypentanal (enolate of ethanal + propanal) and 3-hydroxy-2-methylbutanal (enolate of propanal + ethanal).
8. Answer: the aldol is 3-hydroxy-2-methylpentanal (at most $5.81\,\text{g}$), and after condensation 2-methylpent-2-enal (at most $4.91\,\text{g}$, yield $80.0\,\%$). A mixture with ethanal would give four products, so a clean crossed aldol reaction needs a partner without $\alpha$ hydrogens.

### Example 4: your turn

Benzaldehyde ($2.12\,\text{g}$, $M = 106.12\,\text{g/mol}$) is mixed with excess propanone and NaOH. 4-phenylbut-3-en-2-one ($M = 146.19\,\text{g/mol}$) is formed. What is the maximum amount of product we can obtain?

**Podatki:** $m(\text{benzaldehyde}) = 2.12\,\text{g}$, $M(\text{benzaldehyde}) = 106.12\,\text{g/mol}$, $M(\text{product}) = 146.19\,\text{g/mol}$, propanone in excess
**Iščemo:** the maximum mass of the product

:::formula
$n = \dfrac{m}{M}$; $n(\text{product}) = n(\text{benzaldehyde})$; $m = n \cdot M$
:::

**Rešitev:**

1. Benzaldehyde has no $\alpha$ hydrogens, so it is only an electrophile. The enolate is formed by propanone, which is in excess, so benzaldehyde limits the reaction. The aldol loses water here even without strong heating, because the new C=C bond is conjugated with the ring and with C=O.
2. $n(\text{benzaldehyde}) = \dfrac{2.12\,\text{g}}{106.12\,\text{g/mol}} \approx 0.0200\,\text{mol}$.
3. Calculate the mass of the product yourself, then check:

:::premisli
What is $m = 0.0200\,\text{mol} \cdot 146.19\,\text{g/mol}$? Why do you not divide the amount by $2$ here as in Example 3?
---
$m \approx 2.92\,\text{g}$. One molecule of benzaldehyde combines with one molecule of propanone into one molecule of product (after loss of water), so there is no division by $2$.
:::

## Pogoste napake

- **The nucleophile attacks the oxygen.** It seems that a negative particle looks for the “reactive” oxygen. But the oxygen is $\delta-$ and repels the nucleophile. It is the $\delta+$ carbon that is attacked, and the oxygen then accepts a proton.
- **A stronger bond means lower reactivity.** This is true only if the bond breaks completely. In an addition only the $\pi$ bond breaks, and what decides is the polarity, not the total energy of the double bond.
- **Ketones are more reactive because they have more alkyl groups.** Alkyl groups donate electrons and block the path. That is why ketones are *less* reactive than aldehydes.
- **In an aldol reaction the two carbonyl carbons join.** No: the $\alpha$ carbon of one molecule joins to the carbonyl carbon of the other. That is why the OH group is on the $\beta$ carbon.
- **Every aldehyde gives an aldol.** Benzaldehyde and methanal have no $\alpha$ hydrogens, so on their own they do not form an enolate.
- **One mole of NaBH$_4$ per mole of ketone.** The BH$_4^-$ ion donates four hydride ions, so a quarter of the amount is enough.

## Povzetek

- The C=O bond is polar: the carbon is $\delta+$ (an electrophile), the oxygen $\delta-$.
- Nucleophilic addition: the nucleophile attacks the carbonyl carbon, an alkoxide is formed, and protonation gives OH. Water gives a hydrate, hydride an alcohol, a Grignard reagent an alcohol with a new C–C bond, alcohols a hemiacetal and an acetal, amines an imine.
- Reactivity: methanal > other aldehydes > ketones (electronic and steric reasons).
- The $\alpha$ hydrogens are acidic ($\text{p}K_\text{a} \approx 19$–$20$); a base gives an enolate, a nucleophile at the $\alpha$ carbon.
- Aldol addition: enolate + carbonyl → $\beta$-hydroxy carbonyl compound. On heating, water leaves: $\alpha,\beta$-unsaturated carbonyl compound (condensation).

## Za izpit

You must be able to state:

- the definitions of a nucleophile, electrophile, nucleophilic addition, hydrate, hemiacetal, acetal, imine, enol, enolate and $\alpha$ hydrogens;
- the mechanism of nucleophilic addition and the difference between reversible (H$_2$O, ROH, CN$^-$) and irreversible addition (H$^-$, R$^-$);
- the explanation of why aldehydes are more reactive than ketones (an electronic and a steric reason), and the fraction of hydrate from $K_\text{hyd}$;
- the mechanism of acid-catalysed acetal formation and of imine formation, with the role of pH;
- the mechanism of aldol addition and condensation (E1cB), and the condition for a clean crossed aldol reaction;
- which alcohol a Grignard reagent gives with methanal, with other aldehydes and with ketones.

### Task 1

2-ethylhexan-1-ol, a raw material for plasticisers in PVC, is prepared industrially from butanal: an aldol condensation gives 2-ethylhex-2-enal, which is converted into the alcohol by catalytic hydrogenation (H$_2$, Ni). (a) Write the structures of the intermediates and explain why the ethyl group is on C2. (b) From $14.42\,\text{g}$ of butanal ($M = 72.11\,\text{g/mol}$), with a yield of $85.0\,\%$ for the condensation and $90.0\,\%$ for the hydrogenation: how many grams of 2-ethylhexan-1-ol ($M = 130.23\,\text{g/mol}$) do we obtain? (c) How many litres of hydrogen at $0\,°\text{C}$ and $101.3\,\text{kPa}$ ($V_\text{m} = 22.41\,\text{L/mol}$) do we need at least for the complete hydrogenation of all the enal formed?

**Rešitev:**

1. (a) The $\alpha$ carbon of butanal (CH$_3$CH$_2$CH$_2$CHO) is C2. OH$^-$ removes a proton from it, and the enolate CH$_3$CH$_2$CH$^-$–CHO attacks C1 of another molecule.
2. The aldol: CH$_3$CH$_2$CH$_2$CH(OH)–CH(CH$_2$CH$_3$)–CHO, 2-ethyl-3-hydroxyhexanal. The CHO group of the enolate becomes C1 of the aldol, and its $\alpha$ carbon becomes C2. This carbon keeps the rest of the enolate chain (C3 and C4 of butanal), which is an ethyl group, so the ethyl group is on C2.
3. C2 still has a hydrogen, so on heating water leaves by E1cB: CH$_3$CH$_2$CH$_2$CH=C(CH$_2$CH$_3$)–CHO, 2-ethylhex-2-enal.
4. The hydrogenation saturates the C=C bond and reduces C=O: CH$_3$(CH$_2$)$_3$CH(CH$_2$CH$_3$)CH$_2$OH, 2-ethylhexan-1-ol.
5. (b) $n(\text{butanal}) = \dfrac{14.42\,\text{g}}{72.11\,\text{g/mol}} \approx 0.2000\,\text{mol}$; two molecules give one, so at most $0.1000\,\text{mol}$ of the enal.
6. With a yield of $85.0\,\%$: $n(\text{enal}) = 0.1000 \cdot 0.850 = 0.0850\,\text{mol}$; after the hydrogenation $n(\text{alcohol}) = 0.0850 \cdot 0.900 = 0.0765\,\text{mol}$.
7. $m(\text{alcohol}) = 0.0765\,\text{mol} \cdot 130.23\,\text{g/mol} \approx 9.96\,\text{g}$.
8. (c) Each molecule of the enal takes two molecules of H$_2$ (C=C and C=O): $n(\text{H}_2) = 2 \cdot 0.0850 = 0.170\,\text{mol}$, $V = 0.170\,\text{mol} \cdot 22.41\,\text{L/mol} \approx 3.81\,\text{L}$.
9. Answer: butanal → 2-ethyl-3-hydroxyhexanal → 2-ethylhex-2-enal → 2-ethylhexan-1-ol; we obtain around $9.96\,\text{g}$ of the alcohol, and the hydrogenation needs at least $3.81\,\text{L}$ of hydrogen.

### Task 2

Define a hemiacetal and an acetal exactly. Write the mechanism of the acid-catalysed reaction of ethanal with excess methanol to the acetal and explain: (a) why the acid is needed, (b) how we shift the equilibrium towards the product, (c) why we protect an aldehyde group as an acetal when we want to reduce an ester group in the same molecule with LiAlH$_4$.

**Rešitev:**

1. The two definitions: a hemiacetal has an OH and an OR group on the same carbon, an acetal two OR groups. The product is 1,1-dimethoxyethane, CH$_3$CH(OCH$_3$)$_2$.
2. Protonation of the C=O oxygen of ethanal gives CH$_3$CH=O$^+$H; the carbon becomes more electrophilic.
3. Methanol attacks the carbon, and loss of a proton gives the hemiacetal CH$_3$CH(OH)OCH$_3$.
4. Protonation of the OH group and departure of water give the oxonium ion CH$_3$CH=O$^+$CH$_3$, stabilised by a lone pair of oxygen.
5. A second molecule of methanol attacks the carbon, and loss of a proton gives the acetal; H$^+$ is regenerated.
6. (a) Methanol is a weak nucleophile; without protonation the carbonyl is not electrophilic enough, and the OH group of the hemiacetal does not leave as OH$^-$ but only as H$_2$O.
7. (b) All the steps are reversible. By Le Chatelier's principle we shift the equilibrium with an excess of methanol and by removing water (a drying agent or azeotropic distillation).
8. (c) An acetal has no electrophilic C=O bond and is stable in basic conditions and towards hydride, so LiAlH$_4$ reduces only the ester. After the reduction we hydrolyse the acetal back to the aldehyde with aqueous acid.
9. Answer: the acetal is formed in five steps with an acid as the catalyst, we shift the equilibrium with an excess of alcohol and by removing water, and it works as a protecting group because it is stable in basic conditions and breaks down only in acidic ones.

## Drugače: Z analogijo

Think of a guitar. You do not easily snap a taut string, but it sounds at the slightest touch of a finger. The carbonyl group is similar: the C=O bond is strong, but it has a “sensitive spot”, the carbon from which oxygen has pulled the electrons away. The nucleophile is the finger that strikes exactly there.

The aldol reaction is a duet with two different roles: the enolate “leads” (attacks), the carbonyl “responds” (accepts the attack). Benzaldehyde, with no $\alpha$ hydrogen, can only respond, so a crossed reaction with it gives a single main product.

## Drugače: Bolj natančno

**Orbitals.** The lowest unoccupied molecular orbital (LUMO) of the carbonyl group is $\pi^*$, with a larger coefficient on carbon. The nucleophile transfers electrons into it at an angle of around $107°$ to the C=O bond (the Bürgi–Dunitz angle), not perpendicularly. In the process the carbon rehybridises from sp$^2$ to sp$^3$.

**Thermodynamics of hydration.** For ethanal $K_\text{hyd} \approx 1.06$, for propanone $K_\text{hyd} \approx 1.4 \cdot 10^{-3}$. The fractions of hydrate are $\dfrac{1.06}{2.06} \approx 51\,\%$ and around $0.14\,\%$; the ratio of the constants is around $760$. The equilibrium is shifted by the stabilisation of the carbonyl by donor groups and by steric strain in the tetrahedral product.

**How much enolate is formed.** With NaOH in water the equilibrium $\text{CH}_3\text{COCH}_3 + \text{OH}^- \rightleftharpoons \text{enolate} + \text{H}_2\text{O}$ is established, with $K = 10^{\text{p}K_\text{a}(\text{H}_2\text{O}) - \text{p}K_\text{a}(\text{ketone})} \approx 10^{15.7 - 19.2} \approx 3 \cdot 10^{-4}$. There is little enolate and a lot of carbonyl compound, which is exactly the condition for an aldol. With the strong, sterically hindered base LDA, however, we convert ketones almost completely into the enolate at $-78\,°\text{C}$, so that in crossed reactions the order of addition can be controlled precisely.

**Stereochemistry.** Because the two sides of the carbonyl are equivalent (the *Re* and *Si* faces), an aldol from achiral reactants is formed as a racemate. With propanal two stereocentres are formed, so we get a mixture of *syn* and *anti* diastereomers.

## Preveri se

? In making the adhesive for loudspeaker cabinets, urea attacks methanal. What do we call the role of methanal in this step?
- Nucleophile
~ The nucleophile is urea, which brings the lone pair of electrons of nitrogen.
+ Electrophile
- Enolate
~ Methanal has no $\alpha$ hydrogens, so it cannot form an enolate.
- Base
~ Here methanal does not accept a proton but an electron pair on its carbon.
> The carbonyl carbon of methanal is $\delta+$ and accepts the electron pair of nitrogen, so methanal is an electrophile.

? Arrange the compounds by their reactivity in nucleophilic addition from the highest to the lowest: methanal, propanone, ethanal.
- propanone > ethanal > methanal
~ Alkyl groups do not increase the reactivity: they donate electrons and block the nucleophile's path.
+ methanal > ethanal > propanone
- ethanal > methanal > propanone
~ The methyl group of ethanal reduces the partial positive charge; methanal, with no alkyl groups, is more reactive.
> Each alkyl group reduces $\delta+$ on the carbon and increases the steric hindrance.

? A student heats benzaldehyde alone with dilute NaOH and expects an aldol. What will the student actually find?
- An aldol is formed from two molecules of benzaldehyde.
~ An enolate requires $\alpha$ hydrogens, which benzaldehyde does not have.
+ The aldol reaction does not take place, because benzaldehyde cannot form an enolate.
- An enolate is formed on oxygen and attacks another molecule.
~ An enolate is formed by removing an $\alpha$ proton, not by an attack on oxygen; here there is no $\alpha$ proton.
> Benzaldehyde can only be an electrophile; for an aldol it needs a partner with $\alpha$ hydrogens.

? For a certain aldehyde $K_\text{hyd} = 1.0$. What fraction of it is hydrated in water?
- $100\,\%$
~ $K = 1$ does not mean complete conversion but equal concentrations of the two forms.
+ $50\,\%$
- $0\,\%$
~ At $K = 1$ as much hydrate is formed as aldehyde remains, not none.
- $1\,\%$
~ $K$ is not a fraction in per cent; the fraction is $\dfrac{K}{1 + K}$.
> $x = \dfrac{1.0}{1 + 1.0} = 0.50$, that is $50\,\%$.

? From $8.81\,\text{g}$ of ethanal ($M = 44.05\,\text{g/mol}$) we obtain but-2-enal ($M = 70.09\,\text{g/mol}$) by aldol condensation. What is the maximum mass of the product?
- $14.0\,\text{g}$
~ This would be true if one molecule of ethanal gave one molecule of product; but two are needed.
- $8.81\,\text{g}$
~ This is the mass of the aldol (an addition conserves mass); in the condensation water leaves.
+ $7.01\,\text{g}$
> $n(\text{ethanal}) = 0.200\,\text{mol}$, $n(\text{but-2-enal}) = 0.100\,\text{mol}$, $m = 0.100 \cdot 70.09 \approx 7.01\,\text{g}$.

:::simboli
x | fraction of hydrate at equilibrium | x = \dfrac{K_\text{hyd}}{1 + K_\text{hyd}} | – |
K_\text{hyd} | equilibrium constant of hydration | | – | water is included in K
n | amount of substance | n = \dfrac{m}{M} | mol |
m | mass | m = n \cdot M | g |
M | molar mass | | g/mol |
:::
