---
izvirnik: 95fad9c5712e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Ana trains as a swimmer. A week before the national championships, the swimmers complain that the water in the pool stings their eyes. The coach knows that Ana takes part in chemistry competitions, so he gives her a box of indicator strips. Ana dips a strip into the water and compares it with the colour scale on the box: the pH is $8$. The instructions say that the pool water should be between $7.2$ and $7.6$.

Ana now has to work out two things. Is the water too acidic or too basic? And what needs to be added to bring the pH back into the right range? For the answer she needs three things: the pH scale, the indicators that show it, and the reaction in which an acid and a base “cancel” each other. In competitions, these same three things appear in puzzles with unlabelled test tubes and in calculations.

## Razlaga

**The pH scale.** First a picture. We measure how acidic or basic a solution is with the **pH** value on a scale from $0$ to $14$:

:::risba premica
opis: A pH scale from 0 to 14. To the left of 7 are acidic solutions, to the right of 7 basic ones, and exactly at 7 is neutral water. Lemon juice at 2, pool water at 7.4 and soapy water at 10 are marked.
od: 0
do: 14
korak: 1
interval: 0 .. 7 | acidic
interval: 7 .. 14 | basic
točka: 2 | lemon juice
točka: 7,4 | pool
točka: 10 | soapy water
:::

- Below $7$ the solution is **acidic**. The lower the pH, the more acidic it is.
- A **neutral** solution, such as pure water, has exactly $7$.
- Above $7$ the solution is **basic**. The higher the pH, the more basic it is.

The point “pool” at $7.4$ shows the desired value. Ana's pool with pH $8$ lies to the right of it: the water is slightly too basic.

**Indicators.** An indicator strip shows exactly this: where on the line the solution is. An **indicator** is a substance that shows a different colour in acidic and in basic surroundings. The most important ones are in the table:

| indicator | acidic | neutral | basic |
|---|---|---|---|
| litmus | red | purple | blue |
| phenolphthalein | colourless | colourless | pink |
| universal | red to yellow | green | blue to violet |
| red cabbage | red | violet | green to yellow |

Look at the phenolphthalein row. It is colourless in an acidic **and** in a neutral solution. It turns pink only in a basic one.

:::premisli
A test tube with phenolphthalein contains a colourless solution. Can you say for certain that it is an acid? Why?
---
No. Phenolphthalein is also colourless in a neutral solution, for example in water or in a solution of table salt. It only tells you whether the solution is basic or not.
:::

**What happens when they meet.** In water, acids give away hydrogen ions $\mathrm{H^+}$ (these attach to water to form oxonium ions $\mathrm{H_3O^+}$, but in equations we often write simply $\mathrm{H^+}$). Bases such as sodium hydroxide give hydroxide ions $\mathrm{OH^-}$ in water. When we mix an acid and a base, these two ions combine into water:

$$\mathrm{H^+ + OH^- \rightarrow H_2O}$$

We call this reaction **neutralisation**. The ions that did not combine into water stay in the solution: the cation of the base and the anion of the acid. When we evaporate the water, they join into a crystal of a **salt**. In chemistry, then, “salt” does not mean only table salt, but any ionic compound made of a metal cation and the anion of an acid.

**A table of pairs.** You put a salt together as with the formulas of ionic compounds: the cation from the base, the anion from the acid, and the sum of the charges is $0$.

| acid | base | salt | name of the salt |
|---|---|---|---|
| $\mathrm{HCl}$ | $\mathrm{NaOH}$ | $\mathrm{NaCl}$ | sodium chloride |
| $\mathrm{H_2SO_4}$ | $\mathrm{KOH}$ | $\mathrm{K_2SO_4}$ | potassium sulfate |
| $\mathrm{HNO_3}$ | $\mathrm{Ca(OH)_2}$ | $\mathrm{Ca(NO_3)_2}$ | calcium nitrate |
| $\mathrm{H_3PO_4}$ | $\mathrm{NaOH}$ | $\mathrm{Na_3PO_4}$ | sodium phosphate |

For every $\mathrm{H^+}$ of the acid you need one $\mathrm{OH^-}$ of the base. So $\mathrm{H_2SO_4}$ needs two $\mathrm{KOH}$:

$$\mathrm{H_2SO_4 + 2\,KOH \rightarrow K_2SO_4 + 2\,H_2O}$$

:::premisli
How many $\mathrm{NaOH}$ does one $\mathrm{H_3PO_4}$ need, and how many molecules of water are formed? Predict it from the number of hydrogen atoms.
---
Three $\mathrm{NaOH}$ and three molecules of water. The acid has three hydrogens that are given away as $\mathrm{H^+}$; each combines with one $\mathrm{OH^-}$ into a molecule of water. The formula of the salt $\mathrm{Na_3PO_4}$ says the same: the three $\mathrm{Na}$ come from three $\mathrm{NaOH}$.
:::

**The general rule.** Only now let us write it in words:

$$\text{acid} + \text{base} \rightarrow \text{salt} + \text{water}$$

A salt is also formed in two other ways, which problems like to combine. A metal such as magnesium gives a salt and hydrogen with an acid ($\mathrm{Mg + 2\,HCl \rightarrow MgCl_2 + H_2}$). A carbonate gives a salt, water and carbon dioxide, which escapes as bubbles, with an acid ($\mathrm{CaCO_3 + 2\,HCl \rightarrow CaCl_2 + H_2O + CO_2}$).

Ana now knows what to do: a little acid has to be added to the pool to neutralise the excess $\mathrm{OH^-}$ ions. In the simulation below (“Neutralisation and indicators”), add a base drop by drop to an acid with an indicator. Watch at which drop the colour suddenly changes and what the pH is at that moment.

## Rešeni primeri

### Example 1 (easier): a heartburn tablet

Eva, a runner, has heartburn before a marathon: there is too much hydrochloric acid $\mathrm{HCl}$ in her stomach. She takes a tablet with magnesium hydroxide $\mathrm{Mg(OH)_2}$. Write the balanced neutralisation equation and name the salt that is formed.

**Podatki:** acid $\mathrm{HCl}$, base $\mathrm{Mg(OH)_2}$
**Iščemo:** the balanced equation and the name of the salt

:::formula
acid + base → salt + water; for every $\mathrm{OH^-}$ one $\mathrm{H^+}$
:::

**Rešitev:**

1. Ions: the base gives $\mathrm{Mg^{2+}}$ and two $\mathrm{OH^-}$, the acid gives $\mathrm{H^+}$ and $\mathrm{Cl^-}$.
2. Salt: $\mathrm{Mg^{2+}}$ needs two $\mathrm{Cl^-}$ for the sum of the charges to be $0$, so $\mathrm{MgCl_2}$.
3. Two $\mathrm{OH^-}$ need two $\mathrm{H^+}$, so in front of $\mathrm{HCl}$ and $\mathrm{H_2O}$ we write $2$.
4. Equation: $\mathrm{Mg(OH)_2 + 2\,HCl \rightarrow MgCl_2 + 2\,H_2O}$.
5. Answer: magnesium chloride is formed, the excess acid is used up and the heartburn eases.

### Example 2: a puzzle with three test tubes

In a competition you are given three unlabelled test tubes A, B and C. One contains dilute hydrochloric acid, another a solution of sodium hydroxide, the third a solution of sodium chloride. You have only phenolphthalein and droppers. How do you find out what is in which?

**Podatki:** test tubes A, B, C; substances $\mathrm{HCl}$, $\mathrm{NaOH}$, $\mathrm{NaCl}$ (all the solutions are colourless); indicator phenolphthalein
**Iščemo:** a procedure that tells all three apart

:::formula
Phenolphthalein is pink only in a basic solution. An acid neutralises $\mathrm{OH^-}$ ions.
:::

**Rešitev:**

1. Put a drop of phenolphthalein into each test tube. Suppose that B turns pink: only $\mathrm{NaOH}$ is basic, so the base is in B.
2. A and C stay colourless. These are the acid and the neutral salt, and phenolphthalein does not tell them apart.
3. Add the solution from B to A drop by drop. If A turns pink at the very first drop, there is nothing in A that would use up $\mathrm{OH^-}$: it is $\mathrm{NaCl}$.
4. If A stays colourless for several drops, the acid is neutralising the added $\mathrm{OH^-}$ as they arrive: it is $\mathrm{HCl}$.
5. Answer: the base reveals itself, while the acid is revealed by the base, which colours the phenolphthalein in it only after several drops. The third test tube is the salt.

### Example 3 (harder): neutralisation with solutions

How many grams of a sodium hydroxide solution with $4\,\%$ $\mathrm{NaOH}$ do you need to neutralise $50\,\mathrm{g}$ of hydrochloric acid with $3.65\,\%$ $\mathrm{HCl}$? What is the mass fraction of the salt in the resulting solution? $M(\mathrm{HCl}) = 36.5\,\mathrm{g/mol}$, $M(\mathrm{NaOH}) = 40\,\mathrm{g/mol}$, $M(\mathrm{NaCl}) = 58.5\,\mathrm{g/mol}$.

**Podatki:** $m_{\mathrm{r}}(\text{acid}) = 50\,\mathrm{g}$, $w(\mathrm{HCl}) = 3.65\,\%$, $w(\mathrm{NaOH}) = 4\,\%$, molar masses above
**Iščemo:** the mass of the base solution and $w(\mathrm{NaCl})$

:::formula
$\mathrm{HCl + NaOH \rightarrow NaCl + H_2O}$; $n = \dfrac{m}{M}$; $m_{\mathrm{t}} = w \cdot m_{\mathrm{r}}$
:::

**Rešitev:**

1. Mass of the acid in the solution: $0.0365 \cdot 50\,\mathrm{g} = 1.825\,\mathrm{g}$.
2. Amount: $n(\mathrm{HCl}) = \dfrac{1.825\,\mathrm{g}}{36.5\,\mathrm{g/mol}} = 0.05\,\mathrm{mol}$.
3. The ratio of the coefficients is $1 : 1$, so $n(\mathrm{NaOH}) = 0.05\,\mathrm{mol}$ and $m(\mathrm{NaOH}) = 0.05\,\mathrm{mol} \cdot 40\,\mathrm{g/mol} = 2\,\mathrm{g}$.
4. This base is $4\,\%$ of the solution: $m_{\mathrm{r}} = \dfrac{2\,\mathrm{g}}{0.04} = 50\,\mathrm{g}$.
5. The amount of salt formed is $0.05\,\mathrm{mol}$: $m(\mathrm{NaCl}) = 0.05\,\mathrm{mol} \cdot 58.5\,\mathrm{g/mol} = 2.925\,\mathrm{g}$.
6. No gas is formed in this reaction, so nothing escapes, and the whole solution is $50\,\mathrm{g} + 50\,\mathrm{g} = 100\,\mathrm{g}$ and $w(\mathrm{NaCl}) = \dfrac{2.925\,\mathrm{g}}{100\,\mathrm{g}} \approx 2.9\,\%$.
7. Answer: you need $50\,\mathrm{g}$ of the base solution; the resulting solution contains approximately $2.9\,\%$ sodium chloride.

### Example 4: now you – spilt battery acid

In the club garage, sulfuric acid has leaked from the battery of the van that takes the team to matches. The puddle contains $4.9\,\mathrm{g}$ of $\mathrm{H_2SO_4}$. The caretaker sprinkles it with baking soda $\mathrm{NaHCO_3}$. What is the minimum amount of baking soda he needs? $M(\mathrm{H_2SO_4}) = 98\,\mathrm{g/mol}$, $M(\mathrm{NaHCO_3}) = 84\,\mathrm{g/mol}$.

**Podatki:** $m(\mathrm{H_2SO_4}) = 4.9\,\mathrm{g}$, molar masses above
**Iščemo:** $m(\mathrm{NaHCO_3})$

:::formula
$\mathrm{2\,NaHCO_3 + H_2SO_4 \rightarrow Na_2SO_4 + 2\,H_2O + 2\,CO_2}$; $n = \dfrac{m}{M}$
:::

**Rešitev:**

1. Baking soda is sodium hydrogencarbonate. It reacts with an acid like a carbonate: it gives a salt (sodium sulfate), water and carbon dioxide; the equation is above.
2. $n(\mathrm{H_2SO_4}) = \dfrac{4.9\,\mathrm{g}}{98\,\mathrm{g/mol}} = 0.05\,\mathrm{mol}$.
3. The ratio of the coefficients is $2 : 1$, so $n(\mathrm{NaHCO_3}) = 2 \cdot 0.05\,\mathrm{mol} = 0.1\,\mathrm{mol}$.
4. Calculate the mass yourself, then check:

:::premisli
How many grams of baking soda does the caretaker need?
---
$m = 0.1\,\mathrm{mol} \cdot 84\,\mathrm{g/mol} = 8.4\,\mathrm{g}$. If you forget the coefficient $2$, you get the wrong answer $4.2\,\mathrm{g}$.
:::

## Pogoste napake

- *“Colourless phenolphthalein means an acid.”* Phenolphthalein is also colourless in a neutral solution. The lack of colour only tells you that the solution is not basic. You tell an acid from a salt by adding a base, as in Example 2.
- *The formula of a salt without the charges.* $\mathrm{Ca(OH)_2}$ and $\mathrm{HNO_3}$ give $\mathrm{Ca(NO_3)_2}$, not $\mathrm{CaNO_3}$. Calcium has a charge of $2+$, nitrate $1-$, so you need two nitrates.
- *Equal masses of acid and base.* To neutralise $1.825\,\mathrm{g}$ of $\mathrm{HCl}$ you do not need $1.825\,\mathrm{g}$ of $\mathrm{NaOH}$, but $2\,\mathrm{g}$. It is the amounts of $\mathrm{H^+}$ and $\mathrm{OH^-}$ that must be equal, not the masses.
- *A forgotten coefficient.* $\mathrm{H_2SO_4}$ gives away two $\mathrm{H^+}$, so it needs twice the amount of $\mathrm{NaOH}$. Without the coefficient $2$ the result is half of what it should be.
- *“Salt is table salt.”* In chemistry a salt is any ionic compound made of a metal cation (or $\mathrm{NH_4^+}$) and the anion of an acid: $\mathrm{K_2SO_4}$, $\mathrm{CaCl_2}$, $\mathrm{Na_3PO_4}$.

## Povzetek

- pH below $7$: acidic, $7$: neutral, above $7$: basic.
- Indicators: litmus red/blue; phenolphthalein colourless in acidic and neutral, pink in basic; universal from red through green to violet.
- Neutralisation: $\mathrm{H^+ + OH^- \rightarrow H_2O}$; acid + base → salt + water.
- Salt: cation of the base + anion of the acid, sum of the charges $0$. For every $\mathrm{H^+}$ one $\mathrm{OH^-}$, which gives the coefficients.
- A salt is also formed from a metal and an acid (+ hydrogen) and from a carbonate and an acid (+ water + $\mathrm{CO_2}$).
- Calculation: mass of the acid, amount of the acid, ratio of the coefficients, amount of the base, mass of the base; for solutions also $m_{\mathrm{t}} = w \cdot m_{\mathrm{r}}$.

## Drugače: Z analogijo

Imagine a school dance attended by two teams. The acid team brings the dancers $\mathrm{H^+}$ and its supporters, for example $\mathrm{Cl^-}$. The base team brings the dancers $\mathrm{OH^-}$ and the supporters $\mathrm{Na^+}$.

The dancers $\mathrm{H^+}$ and $\mathrm{OH^-}$ immediately pair up, and the pair leaves the dance floor as a molecule of water. The supporters stay in the hall. When the hall empties (the water evaporates), the supporters of both teams sit down together in the stand: this is a crystal of the salt $\mathrm{NaCl}$.

If one team brings more dancers, some of them are left without a partner. The solution is then not neutral: excess $\mathrm{H^+}$ make it acidic, excess $\mathrm{OH^-}$ basic. The $\mathrm{H_2SO_4}$ team brings two dancers for each supporter $\mathrm{SO_4^{2-}}$, so it needs twice as many $\mathrm{OH^-}$ dancers.

## Drugače: Iz vsakdanjega življenja

- **An indicator from the kitchen.** The juice of boiled red cabbage is purple. With vinegar it turns red, with a solution of washing powder greenish. This is how you can check at home whether a cleaning product is acidic or basic.
- **Heartburn.** Heartburn tablets contain a base, for example magnesium hydroxide or calcium carbonate. They neutralise some of the stomach acid.
- **Limescale.** You remove calcium carbonate from a kettle with vinegar or citric acid. The bubbles are carbon dioxide, and a soluble salt is formed.
- **Swimming pool.** The maintenance staff measure the pH every day. If it is too high, they add an acid, if it is too low, a basic substance such as washing soda.

## Preveri se

? Four substances are marked on the pH scale: A cola, B vinegar, C tomato juice, D soapy water. Which one is the odd one out?
:::risba premica
opis: A pH scale from 0 to 14. Point A cola is at 2.5, point B vinegar at 3, point C tomato juice at 4, point D soapy water at 10.
od: 0
do: 14
korak: 1
točka: 2,5 | A
točka: 3 | B
točka: 4 | C
točka: 10 | D
:::
- cola, because it is the only fizzy one
~ Bubbles are not a measure of acidity. On the scale cola is at $2.5$, so it is acidic like B and C.
- tomato juice, because it has the highest pH of the first three
~ It does have a higher pH than A and B, but $4$ is still below $7$, so it is acidic.
+ soapy water, because it is the only basic one
- vinegar, because it is the only one we use in cooking
~ The question is about acidity. Vinegar is at $3$, acidic like A and C.
> A, B and C lie below $7$ and are acidic. Soapy water is at $10$, above $7$, so it is the only basic one.

? How many grams of $\mathrm{NaOH}$ do you need for the complete neutralisation of $9.8\,\mathrm{g}$ of $\mathrm{H_2SO_4}$? $M(\mathrm{H_2SO_4}) = 98\,\mathrm{g/mol}$, $M(\mathrm{NaOH}) = 40\,\mathrm{g/mol}$.
= 8 g | 0.1
~ 4 | You forgot that $\mathrm{H_2SO_4}$ gives away two $\mathrm{H^+}$. For $1\,\mathrm{mol}$ of the acid you need $2\,\mathrm{mol}$ of $\mathrm{NaOH}$.
~ 9.8 | You took the same mass of base as of acid. It is the amounts of $\mathrm{H^+}$ and $\mathrm{OH^-}$ that must be equal, not the masses.
> $\mathrm{H_2SO_4 + 2\,NaOH \rightarrow Na_2SO_4 + 2\,H_2O}$. $n(\mathrm{H_2SO_4}) = 0.1\,\mathrm{mol}$, $n(\mathrm{NaOH}) = 0.2\,\mathrm{mol}$, $m = 0.2 \cdot 40 = 8\,\mathrm{g}$.

? We add $\mathrm{HCl}$ drop by drop to a solution of $\mathrm{NaOH}$ with phenolphthalein. At a certain drop the pink colour disappears. What is the reason?
- Hydrochloric acid breaks down the phenolphthalein.
~ The phenolphthalein stays intact. When you add a base, it is pink again.
+ The last $\mathrm{OH^-}$ ions have combined with $\mathrm{H^+}$ into water, so the solution is no longer basic.
- The salt $\mathrm{NaCl}$ that is formed is white and covers the pink colour.
~ $\mathrm{NaCl}$ is dissolved in the water and colourless. It does not cover the colour.
- The solution has become strongly acidic.
~ The colour disappears as soon as the solution is no longer basic. Phenolphthalein is also colourless in a neutral solution.
> Phenolphthalein is pink only as long as there are excess $\mathrm{OH^-}$ in the solution. When the acid neutralises them, it becomes colourless.

? A pupil is writing the equation for the reaction of calcium hydroxide with nitric acid. In which step is the **first** mistake?
Step 1: the ions are $\mathrm{Ca^{2+}}$, $\mathrm{OH^-}$, $\mathrm{H^+}$ and $\mathrm{NO_3^-}$.
Step 2: the salt is $\mathrm{CaNO_3}$.
Step 3: $\mathrm{Ca(OH)_2 + HNO_3 \rightarrow CaNO_3 + H_2O}$.
- Step 1
~ The ions are correct: calcium has a charge of $2+$, nitrate $1-$.
+ Step 2
- Step 3
~ Step 3 is indeed wrong, but the mistake comes from step 2. The question asks about the first mistake.
- All the steps are correct.
~ $\mathrm{CaNO_3}$ has a sum of charges of $2 - 1 = +1$, not $0$.
> The salt is $\mathrm{Ca(NO_3)_2}$. The correct equation: $\mathrm{Ca(OH)_2 + 2\,HNO_3 \rightarrow Ca(NO_3)_2 + 2\,H_2O}$.

? Put in order the steps for neutralising an acid with a base using an indicator.
1. Measure a known mass of the acid solution into a conical flask.
2. Add two drops of phenolphthalein.
3. Add the base solution drop by drop and stir.
4. Stop when the pink colour remains even after stirring.
5. Calculate the amount of the acid from the mass of the base used.
> The indicator must be in the acid before you start adding the base. The end of the neutralisation is shown by the first lasting pink colour; only then do you calculate.

<<RACUN
kemija: Mg(OH)2 + 2 HCl -> MgCl2 + 2 H2O
kemija: HCl + NaOH -> NaCl + H2O
kemija: H2SO4 + 2 KOH -> K2SO4 + 2 H2O
kemija: 2 HNO3 + Ca(OH)2 -> Ca(NO3)2 + 2 H2O
kemija: H3PO4 + 3 NaOH -> Na3PO4 + 3 H2O
kemija: Mg + 2 HCl -> MgCl2 + H2
kemija: CaCO3 + 2 HCl -> CaCl2 + H2O + CO2
kemija: 2 NaHCO3 + H2SO4 -> Na2SO4 + 2 H2O + 2 CO2
kemija: H2SO4 + 2 NaOH -> Na2SO4 + 2 H2O
molska: HCl | 36.5
molska: NaOH | 40
molska: NaCl | 58.5
molska: H2SO4 | 98
molska: NaHCO3 | 84
vrednost: 0.0365*50/36.5 | 0.05
vrednost: 0.05*40/0.04 | 50
vrednost: 0.05*58.5/(50+50) | 0.02925
vrednost: 4.9/98*2*84 | 8.4
vrednost: 9.8/98*2*40 | 8
>>

:::simboli
n | amount of substance | n = \frac{m}{M} | mol
m | mass of a substance | m = n \cdot M | g
M | molar mass | | g/mol
m_{\mathrm{t}} | mass of the solute (the acid or base in the solution) | m_{\mathrm{t}} = w \cdot m_{\mathrm{r}} | g
m_{\mathrm{r}} | mass of the solution | | g
w | mass fraction | w = \frac{m_{\mathrm{t}}}{m_{\mathrm{r}}} | –
:::
