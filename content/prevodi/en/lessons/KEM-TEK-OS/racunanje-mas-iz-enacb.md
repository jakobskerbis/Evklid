---
izvirnik: 2279101960df
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment for your kitchen at home. On kitchen scales, measure out $84\,\mathrm{g}$ of baking soda, which is sodium hydrogencarbonate $\mathrm{NaHCO_3}$. Tip it in a thin layer into an ovenproof dish and bake it in the oven at $200\,\mathrm{^\circ C}$ for one hour. When it has cooled, weigh the powder again (without the dish). The scales now show only about $53\,\mathrm{g}$.

Where did $31\,\mathrm{g}$ go? On heating, baking soda breaks down:

$\mathrm{2\,NaHCO_3 \rightarrow Na_2CO_3 + H_2O + CO_2}$

The water vapour and the carbon dioxide escape into the air. The same gas raises the dough when you bake with baking soda. What remains is sodium carbonate, washing soda, which is not for eating.

The interesting thing is that you can predict the $53\,\mathrm{g}$ before you even switch the oven on. You need only a balanced equation and molar masses. Predictions like this are the core of calculation problems in competitions: how much product is formed, how much reactant you need, what is left over and how much you really get.

## Razlaga

A chemical equation is similar to a recipe. If you need $1$ egg for $4$ pancakes, you take $3$ eggs for $12$ pancakes. The same reasoning applies in chemistry, but with three important differences. The table shows what in the equation corresponds to the parts of the recipe; we explain the terms on the right below.

| Recipe | Equation |
|---|---|
| grams, pieces | moles |
| you run out of eggs | limiting reactant |
| flour is left over | reactant in excess |
| you bake less than planned | yield |

**The first difference: coefficients are not grams.** A recipe gives you pieces and grams that you can measure out straight away. The coefficients in an equation, however, count moles. In $\mathrm{CH_4 + 2\,O_2 \rightarrow CO_2 + 2\,H_2O}$ (methane burning in a gas cooker), one mole of methane gives one mole of $\mathrm{CO_2}$. But a gram of methane does not give a gram of $\mathrm{CO_2}$, because one mole of each substance has a different mass.

So we always first convert mass to amount of substance, then use the ratio of the coefficients, and finally convert the amount back to mass. For the reaction $a\,\mathrm{A} \rightarrow b\,\mathrm{B}$:

$$n_A = \frac{m_A}{M_A}$$

$$n_B = n_A \cdot \frac{b}{a}$$

$$m_B = n_B \cdot M_B$$

Here $a$ and $b$ are the coefficients of substances A and B in the balanced equation.

:::premisli
A classmate claims: “When $16\,\mathrm{g}$ of methane burns, $16\,\mathrm{g}$ of carbon dioxide is formed, because the ratio is $1 : 1$.” Is he right? Make a prediction, then check it with the molar masses $16\,\mathrm{g/mol}$ and $44\,\mathrm{g/mol}$.
---
No. $16\,\mathrm{g}$ of methane is $1\,\mathrm{mol}$, and $1\,\mathrm{mol}$ of $\mathrm{CO_2}$ is formed, which is $44\,\mathrm{g}$. More mass is formed because oxygen from the air is built into it as well.
:::

**The second difference: what runs out first.** You have $2$ eggs and enough flour for $12$ pancakes. You will make only $8$ pancakes, because you run out of eggs. The flour is in excess. In chemistry, the reactant that is used up first is called the **limiting reactant**. It determines how much product is formed. The other reactant is **in excess**: some of it is left over.

When comparing, we do not look at the masses but at the amounts divided by the coefficients. For $\mathrm{Fe + S \rightarrow FeS}$ the ratio is $1 : 1$. If you have $2\,\mathrm{mol}$ of iron and $3\,\mathrm{mol}$ of sulfur, all the iron is used up and $1\,\mathrm{mol}$ of sulfur is left. The reactant with the smaller quotient $\dfrac{n}{\text{coefficient}}$ is the limiting one.

**The third difference: how much you really get.** From a recipe for $12$ pancakes you sometimes make $11$, because some batter stays in the bowl. In the laboratory, too, we get less than the calculation predicts: some is lost in filtering, some of the reactant does not react. The mass from the calculation is the **theoretical mass** $m_{\mathrm{theor}}$, the measured one is the **actual mass** $m_{\mathrm{act}}$. Their ratio is the **yield** $\eta$:

$$\eta = \frac{m_{\mathrm{act}}}{m_{\mathrm{theor}}} \cdot 100\,\%$$

The yield is never greater than $100\,\%$. If your calculation gives more, you have probably swapped the numerator and the denominator, or the product is still damp.

:::premisli
Mass is conserved in a reaction. Why, then, does baking soda lose $31\,\mathrm{g}$ in the oven?
---
Because the dish is not closed. Water vapour and $\mathrm{CO_2}$ are products, but they escape into the air. If you add them to what is left, you get $84\,\mathrm{g}$ again.
:::

In the simulation below, “Masses in a reaction”, choose the burning of methane and set $16\,\mathrm{g}$. Notice that the sum of the masses of the reactants and the sum of the masses of the products are equal, although the individual bars are very different. In the simulation “Excess and limiting reactant”, set $6$ molecules of $\mathrm{H_2}$ and $4$ molecules of $\mathrm{O_2}$ and find out what is left over.

## Rešeni primeri

### Example 1 (easier): carbon dioxide from the cooker

In a gas cooker, $32\,\mathrm{g}$ of methane burns: $\mathrm{CH_4 + 2\,O_2 \rightarrow CO_2 + 2\,H_2O}$. How many grams of $\mathrm{CO_2}$ are formed?

**Podatki:** $m(\mathrm{CH_4}) = 32\,\mathrm{g}$, $M(\mathrm{CH_4}) = 16\,\mathrm{g/mol}$, $M(\mathrm{CO_2}) = 44\,\mathrm{g/mol}$, ratio $\mathrm{CH_4} : \mathrm{CO_2} = 1 : 1$
**Iščemo:** $m(\mathrm{CO_2})$

:::formula
$n = \dfrac{m}{M}$, ratio of the coefficients, $m = n \cdot M$
:::

**Rešitev:**

1. Mass to amount, because the coefficients count moles: $n(\mathrm{CH_4}) = \dfrac{32\,\mathrm{g}}{16\,\mathrm{g/mol}} = 2\,\mathrm{mol}$.
2. The ratio is $1 : 1$, so $n(\mathrm{CO_2}) = 2\,\mathrm{mol}$.
3. Amount to mass: $m(\mathrm{CO_2}) = 2\,\mathrm{mol} \cdot 44\,\mathrm{g/mol} = 88\,\mathrm{g}$.
4. Check with conservation of mass: $4\,\mathrm{mol}$ of oxygen is used up, which is $128\,\mathrm{g}$, and $4\,\mathrm{mol}$ of water is formed, which is $72\,\mathrm{g}$. On the left $32 + 128 = 160$, on the right $88 + 72 = 160$.
5. Answer: $88\,\mathrm{g}$ of carbon dioxide is formed.

### Example 2: how much baking soda for the bubbles

A pastry chef wants $2.2\,\mathrm{g}$ of carbon dioxide to form from the baking soda in the dough. How much baking soda must break down? Equation: $\mathrm{2\,NaHCO_3 \rightarrow Na_2CO_3 + H_2O + CO_2}$.

**Podatki:** $m(\mathrm{CO_2}) = 2.2\,\mathrm{g}$, $M(\mathrm{CO_2}) = 44\,\mathrm{g/mol}$, $M(\mathrm{NaHCO_3}) = 84\,\mathrm{g/mol}$, ratio $\mathrm{NaHCO_3} : \mathrm{CO_2} = 2 : 1$
**Iščemo:** $m(\mathrm{NaHCO_3})$

:::formula
The path backwards: from the product to the reactant, $n(\mathrm{NaHCO_3}) = 2 \cdot n(\mathrm{CO_2})$
:::

**Rešitev:**

1. $n(\mathrm{CO_2}) = \dfrac{2.2\,\mathrm{g}}{44\,\mathrm{g/mol}} = 0.05\,\mathrm{mol}$.
2. For every mole of $\mathrm{CO_2}$, two moles of baking soda break down: $n(\mathrm{NaHCO_3}) = 2 \cdot 0.05 = 0.1\,\mathrm{mol}$.
3. $m(\mathrm{NaHCO_3}) = 0.1\,\mathrm{mol} \cdot 84\,\mathrm{g/mol} = 8.4\,\mathrm{g}$.
4. Answer: $8.4\,\mathrm{g}$ of baking soda must break down.

### Example 3 (harder): iron and sulfur in excess

In a school experiment we heat a mixture of $7.0\,\mathrm{g}$ of iron and $6.0\,\mathrm{g}$ of sulfur: $\mathrm{Fe + S \rightarrow FeS}$. Which reactant is in excess, and how much of it is left? How much iron sulfide would form in theory? We weigh $9.9\,\mathrm{g}$ of product. What is the yield?

**Podatki:** $m(\mathrm{Fe}) = 7.0\,\mathrm{g}$, $m(\mathrm{S}) = 6.0\,\mathrm{g}$, $M(\mathrm{Fe}) = 56\,\mathrm{g/mol}$, $M(\mathrm{S}) = 32\,\mathrm{g/mol}$, $M(\mathrm{FeS}) = 88\,\mathrm{g/mol}$, $m_{\mathrm{act}} = 9.9\,\mathrm{g}$
**Iščemo:** the reactant in excess, what is left over, $m_{\mathrm{theor}}(\mathrm{FeS})$, $\eta$

:::formula
Compare $\dfrac{n}{\text{coefficient}}$; the smaller one is the limiting reactant. $\eta = \dfrac{m_{\mathrm{act}}}{m_{\mathrm{theor}}} \cdot 100\,\%$
:::

**Rešitev:**

1. $n(\mathrm{Fe}) = \dfrac{7.0}{56} = 0.125\,\mathrm{mol}$ and $n(\mathrm{S}) = \dfrac{6.0}{32} = 0.1875\,\mathrm{mol}$.
2. The coefficients are $1$ and $1$, so we simply compare the amounts. There is less iron: iron is the limiting reactant, sulfur is in excess. Careful: by mass there is more iron, but that is not what decides.
3. $0.125\,\mathrm{mol}$ of sulfur is used up, $0.1875 - 0.125 = 0.0625\,\mathrm{mol}$ is left, which is $0.0625 \cdot 32 = 2.0\,\mathrm{g}$.
4. $n(\mathrm{FeS}) = n(\mathrm{Fe}) = 0.125\,\mathrm{mol}$, so $m_{\mathrm{theor}} = 0.125 \cdot 88 = 11.0\,\mathrm{g}$. Check: $7.0 + 6.0 = 11.0 + 2.0$.
5. Yield: $\eta = \dfrac{9.9\,\mathrm{g}}{11.0\,\mathrm{g}} \cdot 100\,\% = 90\,\%$.
6. Answer: sulfur is in excess, $2.0\,\mathrm{g}$ of it is left. In theory $11.0\,\mathrm{g}$ of $\mathrm{FeS}$ is formed, and the yield is $90\,\%$.

### Example 4: your turn – a prediction for the oven

Predict the result of the experiment from the introduction. How much sodium carbonate is left when $84\,\mathrm{g}$ of baking soda breaks down completely? How much mass do the gases carry away?

**Podatki:** $m(\mathrm{NaHCO_3}) = 84\,\mathrm{g}$, $M(\mathrm{NaHCO_3}) = 84\,\mathrm{g/mol}$, $M(\mathrm{Na_2CO_3}) = 106\,\mathrm{g/mol}$, ratio $\mathrm{NaHCO_3} : \mathrm{Na_2CO_3} = 2 : 1$
**Iščemo:** $m(\mathrm{Na_2CO_3})$ and the mass of the gases

:::formula
$n(\mathrm{Na_2CO_3}) = \dfrac{1}{2} \cdot n(\mathrm{NaHCO_3})$, $m = n \cdot M$
:::

**Rešitev:**

1. $n(\mathrm{NaHCO_3}) = \dfrac{84\,\mathrm{g}}{84\,\mathrm{g/mol}} = 1\,\mathrm{mol}$.
2. Two moles of baking soda give one mole of sodium carbonate, so $n(\mathrm{Na_2CO_3}) = 0.5\,\mathrm{mol}$.
3. Calculate the mass of what is left and the mass of the gases yourself.

:::premisli
How many grams are left, and how many do the gases carry away?
---
$m(\mathrm{Na_2CO_3}) = 0.5 \cdot 106 = 53\,\mathrm{g}$. The gases carry away $84 - 53 = 31\,\mathrm{g}$: this is $0.5\,\mathrm{mol}$ of water ($9\,\mathrm{g}$) and $0.5\,\mathrm{mol}$ of $\mathrm{CO_2}$ ($22\,\mathrm{g}$).
:::

## Pogoste napake

- **Coefficients as a ratio of masses.** “From $\mathrm{2\,NaHCO_3 \rightarrow \ldots + CO_2}$ it follows that $2\,\mathrm{g}$ of baking soda gives $1\,\mathrm{g}$ of $\mathrm{CO_2}$.” Coefficients count moles. Correction: first $n = \dfrac{m}{M}$, only then the ratio.
- **The coefficient used twice.** For $\mathrm{2\,Mg}$ a pupil takes $M = 2 \cdot 24 = 48\,\mathrm{g/mol}$ and then multiplies the amount by $2$ as well. The molar mass is always for one mole of one substance; you use the coefficient only in the ratio of the amounts.
- **The limiting reactant by mass.** “There is $7\,\mathrm{g}$ of iron and $6\,\mathrm{g}$ of sulfur, so we run out of sulfur.” What decides is the amount divided by the coefficient, not the mass. Sulfur has a smaller molar mass, so there are more moles in $6\,\mathrm{g}$.
- **The product from the reactant in excess.** If you calculate the mass of the product from the reactant in excess, you get too much, because some of it does not react. Calculate from the limiting reactant.
- **An inverted yield.** $\dfrac{m_{\mathrm{theor}}}{m_{\mathrm{act}}}$ gives more than $100\,\%$, which is not possible. The actual mass is always in the numerator.

## Povzetek

- The path of the calculation: mass of A, amount of A ($n = \dfrac{m}{M}$), amount of B (ratio of the coefficients), mass of B ($m = n \cdot M$).
- The coefficients are a ratio of moles, not of grams.
- The total mass of the reactants that react equals the total mass of the products (watch out for gases that escape).
- The limiting reactant has the smallest ratio $\dfrac{n}{\text{coefficient}}$; you calculate the product from it. The other one is in excess; what is left over is the initial amount minus the amount used up.
- Yield $\eta = \dfrac{m_{\mathrm{act}}}{m_{\mathrm{theor}}} \cdot 100\,\%$, never above $100\,\%$.

## Drugače: Na sliki

Every calculation of masses from an equation is a journey through four stations. There is no direct route between the two masses; you always go through moles.

:::risba skica
opis: Four boxes in a row, connected by arrows: mass of A, mol of A, mol of B, mass of B. Below the first arrow it says divided by M(A), below the second times b/a, below the third times M(B). At the bottom it says: a and b are the coefficients from the equation.
območje: 0; 0 .. 12; 4
enota: 25
pravokotnik: 0,2; 2,2 .. 2,4; 3,4 | modra
pravokotnik: 3,3; 2,2 .. 5,5; 3,4 | oranžna
pravokotnik: 6,5; 2,2 .. 8,7; 3,4 | oranžna
pravokotnik: 9,6; 2,2 .. 11,8; 3,4 | modra
napis: 1,3; 2,8 | mass of A | sredina
napis: 4,4; 2,8 | mol of A | sredina
napis: 7,6; 2,8 | mol of B | sredina
napis: 10,7; 2,8 | mass of B | sredina
puščica: 2,5; 2,8 -> 3,2; 2,8
puščica: 5,6; 2,8 -> 6,4; 2,8
puščica: 8,8; 2,8 -> 9,5; 2,8
napis: 2,85; 1,6 | ÷ M(A) | sredina
napis: 6,0; 1,6 | · b/a | sredina
napis: 9,15; 1,6 | · M(B) | sredina
napis: 6,0; 0,6 | a, b: coefficients from the equation | sredina
:::

The boxes with mass are at the ends, because you measure mass with a balance. The boxes with moles are in the middle, because only there does the ratio of the coefficients apply. Anyone who jumps straight from the mass of A to the mass of B skips both middle boxes and gets the wrong result.

## Drugače: Iz vsakdanjega življenja

You are making sandwiches. For one sandwich you need $2$ slices of bread and $1$ slice of cheese: “$2$ bread $+ 1$ cheese $\rightarrow 1$ sandwich”. This is a balanced equation in the kitchen.

- You have $10$ slices of bread and $4$ slices of cheese. There is enough bread for $5$ sandwiches and enough cheese for $4$. Cheese is the limiting reactant, $4$ sandwiches are made and $2$ slices of bread are left over (the excess).
- There are more slices of bread, but that alone tells you nothing: you have to divide by the coefficient, as with moles.
- You drop one sandwich on the floor. In theory you would have $4$, in fact you have $3$: the yield is $75\,\%$.

The only difference from chemistry: you can count slices, while molecules you first weigh and then convert to moles with the molar mass.

## Preveri se

? When calculating masses from an equation, why do we first convert mass to amount of substance?
- Because the masses of the reactants are always equal to the masses of the products.
~ The total mass is indeed conserved, but the individual mass of a product is not equal to the mass of a reactant. The ratio from the equation applies to moles.
+ Because the coefficients in the equation give the ratio of amounts (particles), not of masses.
- Because grams are too large a unit for chemical calculations.
~ The size of the unit is not the reason. Even in kilograms, the ratio of the masses would differ from the ratio of the coefficients.
> Coefficients count particles. Because particles of different substances have different masses, we have to convert the mass to moles and only then use the ratio.

? The bars show the amounts of hydrogen and oxygen before the reaction $\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$. Which reactant is in excess, and how much of it is left?
:::risba stolpci
opis: A bar chart of the amounts before the reaction. Hydrogen H₂ has 3 mol, oxygen O₂ has 2 mol.
os: amount (mol)
korak: 1
stolpec: H_2 | 3
stolpec: O_2 | 2
:::
- Hydrogen, $1\,\mathrm{mol}$ is left.
~ There is indeed more hydrogen, but for every mole of oxygen you need two of it, not one. Divide the amount by the coefficient: $\tfrac{3}{2}$ against $\tfrac{2}{1}$.
+ Oxygen, $0.5\,\mathrm{mol}$ is left.
- Oxygen, $1\,\mathrm{mol}$ is left.
~ You read the oxygen used up straight from the coefficient ($1\,\mathrm{mol}$). For $3\,\mathrm{mol}$ of hydrogen, half as much oxygen is used up, $1.5\,\mathrm{mol}$.
> $3\,\mathrm{mol}$ of $\mathrm{H_2}$ uses up $\tfrac{3}{2} = 1.5\,\mathrm{mol}$ of $\mathrm{O_2}$. There is $2\,\mathrm{mol}$ of oxygen, so $0.5\,\mathrm{mol}$ is left. Hydrogen is the limiting reactant.

? Estimate: approximately how many grams of $\mathrm{CO_2}$ are formed when $100\,\mathrm{g}$ of methane burns on a cooker ($\mathrm{CH_4 + 2\,O_2 \rightarrow CO_2 + 2\,H_2O}$; $M(\mathrm{CH_4}) = 16\,\mathrm{g/mol}$, $M(\mathrm{CO_2}) = 44\,\mathrm{g/mol}$)?
= 275 g | 15
~ 100 | Mass is not carried over from the reactant to the product. The ratio $1 : 1$ applies to moles, and $\mathrm{CO_2}$ is almost three times as heavy as methane.
~ 36 | You swapped the molar masses. The amount of methane is $\tfrac{100}{16}$, not $\tfrac{100}{44}$.
> $n(\mathrm{CH_4}) = \dfrac{100}{16} = 6.25\,\mathrm{mol}$, and the amount of $\mathrm{CO_2}$ is the same: $m = 6.25 \cdot 44 = 275\,\mathrm{g}$. A quick estimate: $100 \cdot \tfrac{44}{16} = 100 \cdot 2.75$.

? How many grams of magnesium do you need to form $10\,\mathrm{g}$ of magnesium oxide? ($\mathrm{2\,Mg + O_2 \rightarrow 2\,MgO}$; $M(\mathrm{Mg}) = 24\,\mathrm{g/mol}$, $M(\mathrm{MgO}) = 40\,\mathrm{g/mol}$)
= 6.0 g | 0.1
~ 12 | You used the coefficient $2$ twice. The ratio is $\mathrm{Mg} : \mathrm{MgO} = 2 : 2 = 1 : 1$.
~ 10 | The mass of the reactant is not equal to the mass of the product: $\mathrm{MgO}$ also contains oxygen.
~ 3 | You took the ratio as $1 : 2$. The coefficients are equal, so the amount of magnesium equals the amount of the oxide.
> $n(\mathrm{MgO}) = \dfrac{10}{40} = 0.25\,\mathrm{mol}$, $n(\mathrm{Mg}) = 0.25\,\mathrm{mol}$, $m(\mathrm{Mg}) = 0.25 \cdot 24 = 6.0\,\mathrm{g}$.

? When limestone is roasted, $\mathrm{CaCO_3 \rightarrow CaO + CO_2}$, we get $25.2\,\mathrm{g}$ of quicklime $\mathrm{CaO}$ from $50\,\mathrm{g}$ of $\mathrm{CaCO_3}$. What is the yield in per cent? ($M(\mathrm{CaCO_3}) = 100\,\mathrm{g/mol}$, $M(\mathrm{CaO}) = 56\,\mathrm{g/mol}$)
= 90 % | 1
~ 50.4 | You divided the actual mass by the mass of the reactant. You have to divide by the theoretical mass of the product, $28\,\mathrm{g}$.
~ 111 | The fraction is upside down. The yield cannot be above $100\,\%$: the actual mass is in the numerator.
> $n(\mathrm{CaCO_3}) = \dfrac{50}{100} = 0.5\,\mathrm{mol}$, $m_{\mathrm{theor}}(\mathrm{CaO}) = 0.5 \cdot 56 = 28\,\mathrm{g}$, $\eta = \dfrac{25.2}{28} \cdot 100\,\% = 90\,\%$.

<<RACUN
kemija: 2 NaHCO3 -> Na2CO3 + H2O + CO2
kemija: CH4 + 2 O2 -> CO2 + 2 H2O
molska: NaHCO3 | 84
molska: Na2CO3 | 106
molska: FeS | 88
vrednost: 32/16*44 | 88
vrednost: 32+4*32 | 88+2*2*18
vrednost: 2.2/44*2*84 | 8.4
vrednost: 7/56 | 0.125
vrednost: 6/32 | 0.1875
vrednost: (6/32-7/56)*32 | 2
vrednost: 7/56*88 | 11
vrednost: 9.9/11*100 | 90
vrednost: 84/84/2*106 | 53
vrednost: 84-53 | 0.5*18+0.5*44
vrednost: 100/16*44 | 275
vrednost: 10/40*24 | 6
vrednost: 25.2/(50/100*56)*100 | 90
>>

:::simboli
n, n_A, n_B | amount of substance of A or B | n_A = \frac{m_A}{M_A} | mol
m, m_A, m_B | mass of substance A or B | m_B = n_B \cdot M_B | g
M, M_A, M_B | molar mass of substance A or B | | g/mol
a, b | coefficients of substances A and B in the balanced equation | | – | whole numbers in front of the formulas
\eta | yield | \eta = \frac{m_{\mathrm{act}}}{m_{\mathrm{theor}}} \cdot 100\,\% | \% | never above $100\,\%$
m_{\mathrm{act}} | actual (measured) mass of the product | | g
m_{\mathrm{theor}} | theoretical mass of the product | | g | calculated from the limiting reactant
:::
