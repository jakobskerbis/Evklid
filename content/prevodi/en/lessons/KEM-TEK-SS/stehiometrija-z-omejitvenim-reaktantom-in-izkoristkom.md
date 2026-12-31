---
izvirnik: db2c51912600
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Luka coaches young climbers. From an online shop he bought the club a bag of cheap climbing chalk, the white powder climbers use to dry their palms. The bag says “pure $\mathrm{MgCO_3}$”. But the powder feels unusually greasy, so Luka suspects that talc has been mixed into it. Talc does not react with acid, but magnesium carbonate does:

$$\mathrm{MgCO_3} + 2\,\mathrm{HCl} \rightarrow \mathrm{MgCl_2} + \mathrm{H_2O} + \mathrm{CO_2}$$

Carbon dioxide escapes from the beaker, so the mass of the mixture decreases. Luka writes down three questions:

1. How much acid must I add so that the acid is not used up before the carbonate?
2. How much $\mathrm{CO_2}$ would the sample give off if it were really pure?
3. What does it tell me if it gives off less?

These are three ideas of this lesson: the **limiting reactant**, the **theoretical mass of the product** and the **purity of a sample**. The fourth, the **yield**, comes into play when a reaction in practice does not give everything the equation promises. In competitions all four are often hidden in the same problem. You will solve Luka's question yourself in Example 4.

## Razlaga

**1. Relay teams, without any chemistry.** For a $4 \times 100\,\mathrm{m}$ relay you need four runners and one baton. So the recipe is “4 runners + 1 baton → 1 relay team”. A coach has 18 runners and 6 batons. How many relay teams can the coach put together?

| | runners | batons |
|---|---|---|
| available | 18 | 6 |
| needed for 1 team | 4 | 1 |
| enough for this many teams | $4.5$ | 6 |

There are three times as many runners as batons, but it is the runners that run out: the coach can put together only 4 teams. That leaves 2 runners and 2 batons. What decides is not which there is more of, but **how many products each ingredient is enough for**. You get this by dividing the quantity by how much of it the recipe requires.

**2. The same with molecules.** The recipe in chemistry is a balanced equation. The number in front of a formula is the **stoichiometric coefficient** $\nu$ (the Greek letter “nu”). In the synthesis of ammonia

$$\mathrm{N_2} + 3\,\mathrm{H_2} \rightarrow 2\,\mathrm{NH_3}$$

let us take $0.30\,\mathrm{mol}$ of nitrogen and $0.60\,\mathrm{mol}$ of hydrogen. There is twice as much hydrogen, but each nitrogen molecule needs three hydrogen molecules. We divide the amount of each reactant by its coefficient. The resulting **quotient** $\frac{n}{\nu}$ tells us how many “recipes” the reactant is enough for, just like the last row for the relay teams:

:::risba stolpci
opis: The bars show the amount divided by the coefficient. Nitrogen 0.30 mol, hydrogen 0.60 mol divided by 3, so 0.20 mol. The hydrogen bar is lower.
stolpec: N_2 | 0,30
stolpec: H_2 | 0,20
os: n/ν in mol
korak: 0,1
:::

The lower bar belongs to the **limiting reactant**: it is used up first and stops the reaction. The other reactant is **in excess**. What happens during the reaction is easiest to see in an *initial – change – final* table:

| (mol) | $\mathrm{N_2}$ | $\mathrm{H_2}$ | $\mathrm{NH_3}$ |
|---|---|---|---|
| initial | $0.30$ | $0.60$ | $0$ |
| change | $-0.20$ | $-0.60$ | $+0.40$ |
| final | $0.10$ | $0$ | $0.40$ |

All the changes are in the ratio of the coefficients $1 : 3 : 2$. In a competition this table is the most reliable route: it shows you at the same time what is left and what forms.

In the simulation below (“Limiting reactant”), choose $\mathrm{N_2} + 3\,\mathrm{H_2} \rightarrow 2\,\mathrm{NH_3}$ and set 3 nitrogen molecules and 6 hydrogen molecules. Before you press the React button, predict which molecules will be left. Notice that hydrogen runs out, even though there were more of its molecules.

:::premisli
We mix $2\,\mathrm{mol}$ of hydrogen and $2\,\mathrm{mol}$ of oxygen for the reaction $2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$. The amounts are equal. Does that mean that both are used up?
---
No. The quotients are $\frac{2}{2} = 1$ for hydrogen and $\frac{2}{1} = 2$ for oxygen. Hydrogen is limiting: $2\,\mathrm{mol}$ of hydrogen uses up only $1\,\mathrm{mol}$ of oxygen, and $1\,\mathrm{mol}$ of oxygen is left. Equal amounts mean “no excess” only when the coefficients are equal too.
:::

**3. From masses to amounts of substance.** A balance measures mass in grams, but the equation speaks in moles. So first convert each mass into an amount of substance using the molar mass $M$:

$$n = \frac{m}{M}$$

Only the quotients $\frac{n}{\nu}$ may be compared. Comparing masses is a trap: the reactant with the larger mass does not necessarily have more particles.

**4. Yield.** The mass of the product that you calculate from the limiting reactant is the **theoretical mass** $m_\mathrm{theor}$. In the laboratory you get less: the reaction does not go to completion, side reactions take place, some of the substance stays on the filter paper. What you actually weigh is the **actual mass** $m_\mathrm{act}$. Their ratio is the **yield**:

$$\eta = \frac{m_\mathrm{act}}{m_\mathrm{theor}} \cdot 100\,\%$$

The same ratio holds for amounts of substance. If a substance is made in two successive stages, the yields are multiplied: with $80\,\%$ and $90\,\%$ the overall yield is $0.80 \cdot 0.90 = 0.72$, so $72\,\%$.

:::premisli
A student calculates a yield of $105\,\%$. What most likely went wrong?
---
More substance than the limiting reactant allows cannot form. Most often the product was not dried well (it contains water or solvent) or it is contaminated. Another possibility is a calculation error: the student calculated the theoretical mass from the reactant in excess instead of from the limiting one.
:::

**5. Purity of a sample.** Technical-grade substances are not pure. Calcium carbide for cavers' lamps also contains calcium oxide, and Luka's chalk perhaps talc. The fraction of the reactive substance in the sample is its **purity**, or mass fraction, $w$:

$$w = \frac{m_\mathrm{substance}}{m_\mathrm{sample}}$$

Only the pure part takes part in the reaction. Remember the direction of the calculation by its meaning:

- from the sample to the pure substance you **multiply** by $w$ (there is less pure substance than sample);
- from the pure substance required to the sample you **divide** by $w$ (you need more of the sample).

The same holds for the yield: when you calculate back from the desired actual mass to the reactants, you divide by $\eta$, because you have to take more to allow for the losses.

**6. Strategy for a competition problem.** Balance the equation. Convert all masses into amounts of substance (for samples, take the purity into account). Find the smallest quotient $\frac{n}{\nu}$. Calculate the product from the limiting reactant, and only at the end take the yield into account. As a check, add up the masses: the total mass before the reaction equals the total mass after it.

## Rešeni primeri

### Example 1: a self-heating meal for mountaineers

Mountaineers heat their food in a bag in which magnesium reacts with water and releases heat:
$\mathrm{Mg} + 2\,\mathrm{H_2O} \rightarrow \mathrm{Mg(OH)_2} + \mathrm{H_2}$.
The bag contains $2.43\,\mathrm{g}$ of magnesium, and a mountaineer adds $3.00\,\mathrm{g}$ of water. Which reactant is limiting, how much hydrogen forms and how much magnesium is left?

**Podatki:** $m(\mathrm{Mg}) = 2.43\,\mathrm{g}$; $m(\mathrm{H_2O}) = 3.00\,\mathrm{g}$; $M(\mathrm{Mg}) = 24.31\,\mathrm{g/mol}$; $M(\mathrm{H_2O}) = 18.02\,\mathrm{g/mol}$; $M(\mathrm{H_2}) = 2.016\,\mathrm{g/mol}$; balanced equation above
**Iščemo:** the limiting reactant, the mass of hydrogen $m(\mathrm{H_2})$, the mass of the remaining magnesium

:::formula
$n = \dfrac{m}{M}$, then compare the quotients $\dfrac{n}{\nu}$
:::

**Rešitev:**

1. Amount of magnesium: $\dfrac{2.43}{24.31} \approx 0.1000$, so $n(\mathrm{Mg}) \approx 0.1000\,\mathrm{mol}$.
2. Amount of water: $\dfrac{3.00}{18.02} \approx 0.1665$, so $n(\mathrm{H_2O}) \approx 0.1665\,\mathrm{mol}$.
3. The quotients: for magnesium $0.1000\,\mathrm{mol}$ (coefficient 1), for water half the amount, $0.0832\,\mathrm{mol}$ (coefficient 2). The smaller one is that of water, so **water is the limiting reactant**, even though it has the larger mass.
4. Half as many moles of hydrogen form as moles of water react: $n(\mathrm{H_2}) \approx 0.0832\,\mathrm{mol}$. Mass: $0.0832 \cdot 2.016 \approx 0.168$, so $0.168\,\mathrm{g}$.
5. $0.0832\,\mathrm{mol}$ of magnesium reacts, which is $0.0832 \cdot 24.31 \approx 2.02$ grams. What is left is $2.43 - 2.02 = 0.41$ grams of magnesium.
6. Answer: the limiting reactant is water; $0.168\,\mathrm{g}$ of hydrogen forms and $0.41\,\mathrm{g}$ of magnesium is left.

### Example 2: cooling spray for injuries

The cooling spray that a doctor uses on the pitch to cool a bruise used to contain chloroethane in some cases. We make it by addition:
$\mathrm{C_2H_4} + \mathrm{HCl} \rightarrow \mathrm{C_2H_5Cl}$.
From $14.0\,\mathrm{g}$ of ethene and $20.0\,\mathrm{g}$ of hydrogen chloride we get $25.8\,\mathrm{g}$ of chloroethane. What is the yield?

**Podatki:** $m(\mathrm{C_2H_4}) = 14.0\,\mathrm{g}$; $m(\mathrm{HCl}) = 20.0\,\mathrm{g}$; $m_\mathrm{act} = 25.8\,\mathrm{g}$; $M(\mathrm{C_2H_4}) = 28.05\,\mathrm{g/mol}$; $M(\mathrm{HCl}) = 36.46\,\mathrm{g/mol}$; $M(\mathrm{C_2H_5Cl}) = 64.51\,\mathrm{g/mol}$
**Iščemo:** the yield $\eta$

:::formula
$\eta = \dfrac{m_\mathrm{act}}{m_\mathrm{theor}} \cdot 100\,\%$, where you calculate $m_\mathrm{theor}$ from the limiting reactant
:::

**Rešitev:**

1. $\dfrac{14.0}{28.05} \approx 0.4991$, so $n(\mathrm{C_2H_4}) \approx 0.4991\,\mathrm{mol}$.
2. $\dfrac{20.0}{36.46} \approx 0.5485$, so $n(\mathrm{HCl}) \approx 0.5485\,\mathrm{mol}$.
3. All the coefficients are 1, so we simply compare the amounts. There is less ethene: **ethene is the limiting reactant**.
4. In theory $0.4991\,\mathrm{mol}$ of chloroethane forms: $0.4991 \cdot 64.51 \approx 32.20$, so $m_\mathrm{theor} \approx 32.20\,\mathrm{g}$.
5. Yield: $\dfrac{25.8}{32.20} \cdot 100 \approx 80.1$, so $\eta \approx 80.1\,\%$.
6. Answer: the yield is $80.1\,\%$.

### Example 3: carbide for cavers (a reverse problem)

Cavers used carbide lamps for light. In them calcium carbide reacts with water and flammable ethyne forms:
$\mathrm{CaC_2} + 2\,\mathrm{H_2O} \rightarrow \mathrm{C_2H_2} + \mathrm{Ca(OH)_2}$.
For one day in a cave a lamp needs $13.0\,\mathrm{g}$ of ethyne. Technical-grade carbide contains $80.0\,\%$ $\mathrm{CaC_2}$, and some of the gas is lost, so the yield is $95.0\,\%$. Water is in excess. How much technical-grade carbide must the caver take along?

**Podatki:** $m_\mathrm{act}(\mathrm{C_2H_2}) = 13.0\,\mathrm{g}$; $w = 0.800$; $\eta = 95.0\,\%$; $M(\mathrm{C_2H_2}) = 26.04\,\mathrm{g/mol}$; $M(\mathrm{CaC_2}) = 64.10\,\mathrm{g/mol}$; water in excess
**Iščemo:** the mass of technical-grade carbide $m_\mathrm{sample}$

:::formula
$n = \dfrac{m}{M}$; going back to the reactant you divide by $\eta$, from the pure substance to the sample you divide by $w$
:::

**Rešitev:**

1. The desired amount of ethyne: $\dfrac{13.0}{26.04} \approx 0.4992$, so $0.4992\,\mathrm{mol}$.
2. Because of the losses, more must form in theory. Because the ratio carbide : ethyne is $1 : 1$, we need $\dfrac{0.4992}{0.950} \approx 0.5255$ moles of $\mathrm{CaC_2}$.
3. The mass of pure carbide: $0.5255 \cdot 64.10 \approx 33.68$, so $33.68\,\mathrm{g}$.
4. Pure carbide is only part of the sample, so we need more of the sample: $\dfrac{33.68}{0.800} = 42.1$, so $m_\mathrm{sample} = 42.1\,\mathrm{g}$.
5. Answer: the caver needs $42.1\,\mathrm{g}$ of technical-grade carbide. Checking that it makes sense: the result is larger than the mass of pure carbide, as it must be.

### Example 4: your turn – Luka's chalk

Luka tips $5.00\,\mathrm{g}$ of the chalk into a beaker and pours in a solution containing $6.0\,\mathrm{g}$ of $\mathrm{HCl}$. When the bubbling stops, the mass of the contents of the beaker has decreased by $2.30\,\mathrm{g}$. Talc does not react. What is the mass fraction of $\mathrm{MgCO_3}$ in the chalk?

**Podatki:** $m_\mathrm{sample} = 5.00\,\mathrm{g}$; $m(\mathrm{HCl}) = 6.0\,\mathrm{g}$; decrease in mass $2.30\,\mathrm{g}$; $M(\mathrm{MgCO_3}) = 84.32\,\mathrm{g/mol}$; $M(\mathrm{HCl}) = 36.46\,\mathrm{g/mol}$; $M(\mathrm{CO_2}) = 44.01\,\mathrm{g/mol}$
**Iščemo:** the purity $w$

:::formula
$w = \dfrac{m_\mathrm{substance}}{m_\mathrm{sample}}$
:::

**Rešitev:**

1. Is the acid really in excess? Even if the sample were pure, there would be $\dfrac{5.00}{84.32} \approx 0.05930$ moles of carbonate, and it would need twice as much, $0.1186\,\mathrm{mol}$ of $\mathrm{HCl}$. There are $\dfrac{6.0}{36.46} \approx 0.1646$ moles available. The acid is in excess and the carbonate is limiting.
2. The decrease in mass is the $\mathrm{CO_2}$ that escaped: $\dfrac{2.30}{44.01} \approx 0.05226$, so $n(\mathrm{CO_2}) \approx 0.05226\,\mathrm{mol}$.
3. The ratio is $\mathrm{MgCO_3} : \mathrm{CO_2} = 1 : 1$, so $0.05226\,\mathrm{mol}$ of carbonate has reacted.
4. Calculate the mass of the carbonate and the purity yourself, then check:

:::premisli
What is the mass of $\mathrm{MgCO_3}$ in the sample and what is its mass fraction?
---
$m(\mathrm{MgCO_3}) = 0.05226 \cdot 84.32 \approx 4.407$, so $4.407\,\mathrm{g}$. Purity: $\dfrac{4.407}{5.00} \approx 0.881$, so $w \approx 88.1\,\%$. Luka was right: almost an eighth of the bag is talc.
:::

## Pogoste napake

- **Comparing masses.** “There is $3.00\,\mathrm{g}$ of water and only $2.43\,\mathrm{g}$ of magnesium, so magnesium is limiting.” The mass does not tell you the number of particles, because substances have different molar masses. Correct: convert to moles and compare $\frac{n}{\nu}$ (Example 1: water is limiting).
- **A forgotten coefficient.** “There is $2\,\mathrm{mol}$ each of hydrogen and oxygen, so both are used up.” The recipe requires two hydrogens for one oxygen. Correct: divide each amount by its own coefficient.
- **The theoretical mass from the wrong reactant.** Anyone who calculates from the reactant in excess gets a theoretical mass that is too large and a yield that is too small. Anyone who divides the actual mass by the total mass of the reactants does not get the yield either. Correct: $m_\mathrm{theor}$ always comes from the limiting reactant.
- **Purity or yield in the wrong direction.** In a reverse problem a student multiplies: $33.68 \cdot 0.800 \approx 26.9$ grams of carbide. This is less than the pure carbide we need, which cannot be right. Correct: you calculate towards the sample and towards the reactants by dividing, because you need more.
- **An impure sample treated as pure.** Anyone who counts all $5.00\,\mathrm{g}$ of the chalk as $\mathrm{MgCO_3}$ expects $2.61\,\mathrm{g}$ of $\mathrm{CO_2}$ and is surprised that there is less. Correct: only $w \cdot m_\mathrm{sample}$ takes part in the reaction.

## Povzetek

- The limiting reactant has the smallest quotient $\frac{n}{\nu}$; it is used up completely and determines how much product forms. We do not compare masses.
- An initial – change – final table shows both the product and the excess; the changes are in the ratio of the coefficients.
- The theoretical mass of the product follows from the limiting reactant; the yield is $\eta = \frac{m_\mathrm{act}}{m_\mathrm{theor}} \cdot 100\,\%$. The yields of successive stages are multiplied.
- Purity $w = \frac{m_\mathrm{substance}}{m_\mathrm{sample}}$; only the pure part takes part in the reaction.
- From the sample to the product you multiply by $w$ and $\eta$; in the reverse direction you divide by them.

## Drugače: Z analogijo

Imagine a bicycle workshop. The recipe is “2 rims + 1 frame → 1 bicycle”.

- **Limiting reactant.** There are 50 rims and 30 frames in the store. The rims are enough for 25 bicycles, the frames for 30. The rims are limiting, and 5 frames are left.
- **Yield.** At the inspection two bicycles fail the test. Instead of 25, they sell 23; the yield is $\frac{23}{25} = 92\,\%$.
- **Purity.** A box labelled “60 rims” contains only 50 rims, the rest are inner tubes. The “purity” of the box is $\frac{50}{60}$, approximately $83\,\%$. Anyone who calculated with 60 rims would predict too many bicycles.

## Drugače: Iz vsakdanjega življenja

A pancake recipe: 2 eggs, $250\,\mathrm{g}$ of flour and half a litre of milk make 10 pancakes. At home you have 3 eggs, a kilogram of flour and two litres of milk. There is enough flour and milk for four recipes, but eggs for only one and a half. The eggs are limiting: you make 15 pancakes, and flour and milk are left over.

The first pancake almost always sticks to the pan. Of the 15, 14 reach the plate; the yield is $\frac{14}{15}$, approximately $93\,\%$.

You know purity from the shops: an “orange drink” may contain only half juice. If you need a litre of real juice, you buy two litres of the drink. Here too you divide by the fraction to get from the pure substance to the “sample”.

## Preveri se

? Three statements about the limiting reactant are true, one does not belong. Which one?
- It is used up completely.
~ This statement is true: the reaction stops precisely because the limiting reactant runs out.
- We calculate the theoretical mass of the product from its amount.
~ This statement is true: no more product can form than is allowed by the reactant that is used up first.
+ It is always the reactant with the smaller mass.
- Some of the other reactant is left after the reaction, unless the reactants are in the exact ratio.
~ This statement is true: the reactant in excess is not used up completely.
> What decides is the amount of substance and the coefficient, not the mass. In Example 1 water is limiting, even though it has a larger mass than magnesium.

? The bars show the quotient $\frac{n}{\nu}$ for the reactants of the reaction $2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$. What happens to the amount of water formed if we double the amount of hydrogen?
:::risba stolpci
opis: The bars show the amount divided by the coefficient. Hydrogen 0.30 mol, oxygen 0.50 mol.
stolpec: H_2 | 0,30
stolpec: O_2 | 0,50
os: n/ν in mol
korak: 0,1
:::
- It doubles, from $0.60\,\mathrm{mol}$ to $1.20\,\mathrm{mol}$.
~ After doubling, the quotient of hydrogen is $0.60$, which is more than $0.50$ for oxygen. Hydrogen is no longer limiting; now oxygen runs out.
+ It rises from $0.60\,\mathrm{mol}$ to $1.00\,\mathrm{mol}$, because oxygen becomes limiting.
- It stays the same, because hydrogen is in excess.
~ Hydrogen has the lower bar, so it is the limiting one. More of the limiting reactant gives more product.
> Before the doubling hydrogen is limiting: $2 \cdot 0.30 = 0.60\,\mathrm{mol}$ of water forms. After it oxygen has the lower quotient, $0.50$, so $2 \cdot 0.50 = 1.00\,\mathrm{mol}$ of water forms.

? How much technical-grade carbide with a purity of $80\,\%$ do you need for $0.50\,\mathrm{mol}$ of ethyne if the yield is $100\,\%$? The solution contains a mistake. In which step?
**1.** $n(\mathrm{CaC_2}) = n(\mathrm{C_2H_2}) = 0.50\,\mathrm{mol}$
**2.** $m(\mathrm{CaC_2}) = 0.50 \cdot 64.10 = 32.05\,\mathrm{g}$
**3.** $m_\mathrm{sample} = 32.05 \cdot 0.80 \approx 25.6\,\mathrm{g}$
- In step 1.
~ The ratio carbide : ethyne is $1 : 1$. The coefficient 2 in front of water does not affect it.
- In step 2.
~ Here we calculate the mass of pure $\mathrm{CaC_2}$, so the correct molar mass is $64.10\,\mathrm{g/mol}$.
+ In step 3.
- The solution is correct.
~ There would be less sample than pure carbide in it, which is impossible.
> From the pure substance to the sample you divide by the purity: $\frac{32.05}{0.80} \approx 40.1\,\mathrm{g}$.

? From $4.00\,\mathrm{g}$ of hydrogen and $16.0\,\mathrm{g}$ of oxygen, $16.2\,\mathrm{g}$ of water forms. What is the yield in per cent? ($M(\mathrm{H_2}) = 2.016\,\mathrm{g/mol}$, $M(\mathrm{O_2}) = 32.00\,\mathrm{g/mol}$, $M(\mathrm{H_2O}) = 18.02\,\mathrm{g/mol}$)
= 89.9 % | 0.2
~ 45.3 | You calculated the theoretical mass from hydrogen, which is in excess. The quotient of oxygen ($0.500$) is smaller than that of hydrogen ($0.992$).
~ 81 | You divided the actual mass by the total mass of the reactants ($20.0\,\mathrm{g}$). Not all of this mass can become water, because some of the hydrogen is left in excess.
> Oxygen is limiting: $0.500\,\mathrm{mol}$ of $\mathrm{O_2}$ gives $1.000\,\mathrm{mol}$ of water, which is $18.02\,\mathrm{g}$. Yield: $\frac{16.2}{18.02} \cdot 100\,\% \approx 89.9\,\%$.

? Put the steps for solving a problem with a limiting reactant and a yield in order.
1. Balance the reaction equation.
2. Convert the masses of the reactants into amounts of substance.
3. Divide each amount by its coefficient and find the smallest quotient.
4. Calculate the theoretical mass of the product from the limiting reactant.
5. Divide the actual mass by the theoretical one.
> Without a balanced equation you do not know the coefficients, and without the amounts of substance you cannot use them. The yield is the last step because it needs the theoretical mass.

<<RACUN
kemija: MgCO3 + 2 HCl -> MgCl2 + H2O + CO2
kemija: N2 + 3 H2 -> 2 NH3
kemija: Mg + 2 H2O -> Mg(OH)2 + H2
kemija: C2H4 + HCl -> C2H5Cl
kemija: CaC2 + 2 H2O -> C2H2 + Ca(OH)2
kemija: 2 H2 + O2 -> 2 H2O
molska: MgCO3 | 84.32
molska: C2H5Cl | 64.51
molska: CaC2 | 64.10
molska: C2H2 | 26.04
vrednost: 3.00/18.02/2 | 0.0832
vrednost: 3.00/18.02/2*2.016 | 0.168
vrednost: 2.43-3.00/18.02/2*24.31 | 0.41
vrednost: 14.0/28.05*64.51 | 32.20
vrednost: 25.8/(14.0/28.05*64.51)*100 | 80.1
vrednost: 13.0/26.04/0.950*64.10/0.800 | 42.1
vrednost: 2.30/44.01*84.32/5.00*100 | 88.1
vrednost: 16.2/(16.0/32.00*2*18.02)*100 | 89.9
vrednost: 0.50*64.10/0.80 | 40.1
vrednost: 5.00/84.32*44.01 | 2.61
>>

:::simboli
n | amount of substance | n = \dfrac{m}{M} | mol
m | mass | | g
M | molar mass | | g/mol
\nu | stoichiometric coefficient | | – | the number in front of a formula in the equation
\eta | yield | \eta = \dfrac{m_\mathrm{act}}{m_\mathrm{theor}} \cdot 100\,\% | \% | at most $100\,\%$
m_\mathrm{act} | actual mass of the product | | g | what you really weigh
m_\mathrm{theor} | theoretical mass of the product | | g | from the limiting reactant
w | purity (mass fraction of the substance in the sample) | w = \dfrac{m_\mathrm{substance}}{m_\mathrm{sample}} | – | between 0 and 1
m_\mathrm{substance} | mass of the pure substance in the sample | | g
m_\mathrm{sample} | mass of the whole sample | | g
:::
