---
izvirnik: ae54430abb22
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You already know how to balance a chemical equation and how to calculate the amount of substance from the mass: $n = \dfrac{m}{M}$. You also know that the coefficients in an equation tell us the ratio in which particles react.

Stoichiometry combines all three and answers practical questions:

- How much product forms from a given quantity of reactant?
- How much reactant do I have to weigh out to get the quantity of product I want?
- What if I do not take the reactants in the right ratio? Which one is used up first, and how much of the other is left?

Laboratories, pharmacy and the fertiliser industry cannot do without these calculations. You always need to know how much of what to measure out, so that expensive raw materials are not wasted.

## Razlaga

**1. What an equation tells us.** The coefficients in a balanced equation give the ratio of **amounts** (not masses!). For the equation

$$2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$$

this means: $2\,\text{mol}$ of hydrogen react with $1\,\text{mol}$ of oxygen and $2\,\text{mol}$ of water form. The ratio of amounts is $n(\mathrm{H_2}) : n(\mathrm{O_2}) : n(\mathrm{H_2O}) = 2 : 1 : 2$.

:::premisli
Does $2\,\text{g}$ of hydrogen react with exactly $1\,\text{g}$ of oxygen?
---
No. The ratio $2 : 1$ holds for moles. $2\,\text{g}$ of hydrogen is $1\,\text{mol}$ of $\mathrm{H_2}$, which needs $0.5\,\text{mol}$ of $\mathrm{O_2}$, and that is $0.5\,\text{mol} \cdot 32\,\text{g/mol} = 16\,\text{g}$ of oxygen.
:::

**2. The general rule.** The stoichiometric coefficient of a substance is denoted by the Greek letter $\nu$ (“nu”). For substance A (known) and substance B (wanted) with coefficients $\nu(\mathrm{A})$ and $\nu(\mathrm{B})$:

$$\frac{n(\mathrm{B})}{n(\mathrm{A})} = \frac{\nu(\mathrm{B})}{\nu(\mathrm{A})}$$

**3. The procedure for calculating from an equation** (always the same):

1. Write down the **balanced** equation.
2. Convert the given mass to an amount: $n = m / M$.
3. Use the ratio of the coefficients to calculate the amount of the substance you want.
4. Convert the amount to a mass: $m = n \cdot M$.

So you never convert the mass of one substance directly into the mass of another. The amount always comes in between.

**4. Excess reactant and limiting reactant.** Often we do not take the reactants in the exact stoichiometric ratio. The one that is used up completely is the **limiting reactant** (it limits how much product forms). The one that is left over is the **excess reactant**.

**How to find the limiting reactant:** for each reactant calculate $\dfrac{n}{\nu}$ (the amount divided by the coefficient). The reactant with the **smaller** quotient is the limiting one; if the quotients are equal, both are used up.

**5. You always calculate the quantity of product from the limiting reactant.** There is “too much” of the excess reactant, so you cannot use it for the calculation. To find how much of the excess reactant is left, subtract the amount used from the initial amount.

:::premisli
For $2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$ you have $3\,\text{mol}$ of hydrogen and $2\,\text{mol}$ of oxygen. There is more hydrogen. Which reactant is the limiting one?
---
Hydrogen. The quotients are $\dfrac{3}{2} = 1.5$ for $\mathrm{H_2}$ and $\dfrac{2}{1} = 2$ for $\mathrm{O_2}$. Hydrogen is used up first, because the reaction needs twice as much of it as of oxygen. $2 - 1.5 = 0.5\,\text{mol}$ of oxygen is left.
:::

**6. Simulation.** In the simulation below (“Limiting reactant”), choose the reaction of hydrogen with oxygen and set $6$ molecules of $\mathrm{H_2}$ and $4$ molecules of $\mathrm{O_2}$. First predict how many molecules of water form and which reactant is left over, then press **React** and check. Then find the number of oxygen molecules for which nothing is left over. In the second simulation (“Masses of substances in a reaction”), check example 1: with $4\,\text{g}$ of hydrogen, the mass of the reactants equals the mass of the products.

**Relative atomic masses used** (rounded): $\mathrm{H} = 1$, $\mathrm{C} = 12$, $\mathrm{O} = 16$, $\mathrm{Na} = 23$, $\mathrm{Mg} = 24$, $\mathrm{Ca} = 40$, $\mathrm{Cl} = 35.5$.

## Rešeni primeri

### Example 1: mass of product from mass of reactant

How many grams of water form in the complete combustion of $4.0\,\text{g}$ of hydrogen?

$$2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$$

**Podatki:** $m(\mathrm{H_2}) = 4.0\,\text{g}$, equation $2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$, there is enough oxygen (combustion is complete); $A_\mathrm{r}(\mathrm{H}) = 1$, $A_\mathrm{r}(\mathrm{O}) = 16$
**Iščemo:** the mass of water $m(\mathrm{H_2O})$

:::formula
$n = \dfrac{m}{M}$

$\dfrac{n(\mathrm{B})}{n(\mathrm{A})} = \dfrac{\nu(\mathrm{B})}{\nu(\mathrm{A})}$

$m = n \cdot M$
:::

**Rešitev:**

1. The equation is already balanced. We check this first, because otherwise the ratio of the coefficients would not be correct.
2. We convert the mass of hydrogen to an amount, because the equation is about amounts: $M(\mathrm{H_2}) = 2\,\text{g/mol}$, so $n(\mathrm{H_2}) = \dfrac{4.0\,\text{g}}{2\,\text{g/mol}} = 2.0\,\text{mol}$.
3. The ratio of the coefficients is $\mathrm{H_2} : \mathrm{H_2O} = 2 : 2$, so $n(\mathrm{H_2O}) = 2.0\,\text{mol}$.
4. We convert the amount to a mass, because the mass is what we want: $M(\mathrm{H_2O}) = 2 \cdot 1 + 16 = 18\,\text{g/mol}$, so $m(\mathrm{H_2O}) = 2.0\,\text{mol} \cdot 18\,\text{g/mol} = 36\,\text{g}$.
5. **Odgovor:** $36\,\text{g}$ of water forms.

### Example 2: equal amounts, different masses

When limestone is heated, calcium carbonate decomposes:

$$\mathrm{CaCO_3} \rightarrow \mathrm{CaO} + \mathrm{CO_2}$$

How many grams of quicklime ($\mathrm{CaO}$) and how many grams of $\mathrm{CO_2}$ form from $50\,\text{g}$ of $\mathrm{CaCO_3}$?

**Podatki:** $m(\mathrm{CaCO_3}) = 50\,\text{g}$, equation $\mathrm{CaCO_3} \rightarrow \mathrm{CaO} + \mathrm{CO_2}$; $A_\mathrm{r}(\mathrm{Ca}) = 40$, $A_\mathrm{r}(\mathrm{C}) = 12$, $A_\mathrm{r}(\mathrm{O}) = 16$
**Iščemo:** $m(\mathrm{CaO})$ and $m(\mathrm{CO_2})$

:::formula
$n = \dfrac{m}{M}$

$n(\mathrm{CaO}) = n(\mathrm{CO_2}) = n(\mathrm{CaCO_3})$ (all the coefficients are $1$)

$m = n \cdot M$
:::

**Rešitev:**

1. The molar mass of the reactant (we count all three oxygen atoms): $M(\mathrm{CaCO_3}) = 40 + 12 + 3 \cdot 16 = 100\,\text{g/mol}$.
2. We convert the mass to an amount, because the coefficients hold for moles: $n(\mathrm{CaCO_3}) = \dfrac{50\,\text{g}}{100\,\text{g/mol}} = 0.50\,\text{mol}$.
3. All the coefficients are $1$, so $0.50\,\text{mol}$ of each product forms.
4. Masses: $M(\mathrm{CaO}) = 40 + 16 = 56\,\text{g/mol}$, so $m(\mathrm{CaO}) = 0.50\,\text{mol} \cdot 56\,\text{g/mol} = 28\,\text{g}$. $M(\mathrm{CO_2}) = 12 + 2 \cdot 16 = 44\,\text{g/mol}$, so $m(\mathrm{CO_2}) = 0.50\,\text{mol} \cdot 44\,\text{g/mol} = 22\,\text{g}$.
5. **We check with the law of conservation of mass:** $28\,\text{g} + 22\,\text{g} = 50\,\text{g}$, which equals the initial mass. The amounts of all three substances are equal ($0.50\,\text{mol}$), but the masses are not, because each substance has a different molar mass.
6. **Odgovor:** $28\,\text{g}$ of $\mathrm{CaO}$ and $22\,\text{g}$ of $\mathrm{CO_2}$ form.

### Example 3 (harder): excess reactant

We mix $12\,\text{g}$ of magnesium and $10\,\text{g}$ of oxygen, and the magnesium burns:

$$2\,\mathrm{Mg} + \mathrm{O_2} \rightarrow 2\,\mathrm{MgO}$$

How many grams of $\mathrm{MgO}$ form, and how much of which reactant is left over?

**Podatki:** $m(\mathrm{Mg}) = 12\,\text{g}$, $m(\mathrm{O_2}) = 10\,\text{g}$, equation $2\,\mathrm{Mg} + \mathrm{O_2} \rightarrow 2\,\mathrm{MgO}$; $A_\mathrm{r}(\mathrm{Mg}) = 24$, $A_\mathrm{r}(\mathrm{O}) = 16$
**Iščemo:** $m(\mathrm{MgO})$ and the mass of the excess reactant that is left over

:::formula
The limiting reactant has the smaller quotient $\dfrac{n}{\nu}$.

We calculate the product from the limiting reactant: $\dfrac{n(\mathrm{B})}{n(\mathrm{A})} = \dfrac{\nu(\mathrm{B})}{\nu(\mathrm{A})}$

$n(\text{left over}) = n(\text{initial}) - n(\text{used})$
:::

**Rešitev:**

1. **The amounts of the reactants**, because we can compare only moles, not grams. $n(\mathrm{Mg}) = \dfrac{12\,\text{g}}{24\,\text{g/mol}} = 0.50\,\text{mol}$. $M(\mathrm{O_2}) = 32\,\text{g/mol}$, so $n(\mathrm{O_2}) = \dfrac{10\,\text{g}}{32\,\text{g/mol}} = 0.3125\,\text{mol}$.
2. **The limiting reactant.** We compare $\dfrac{n}{\nu}$: for Mg it is $\dfrac{0.50}{2} = 0.25$, for $\mathrm{O_2}$ it is $\dfrac{0.3125}{1} = 0.3125$. Magnesium has the smaller quotient, so **magnesium is the limiting reactant** and oxygen is in excess.
3. **The product from the limiting reactant**, because the reaction stops when it runs out. $\mathrm{Mg} : \mathrm{MgO} = 2 : 2$, so $n(\mathrm{MgO}) = 0.50\,\text{mol}$. $M(\mathrm{MgO}) = 24 + 16 = 40\,\text{g/mol}$, so $m(\mathrm{MgO}) = 0.50 \cdot 40 = 20\,\text{g}$.
4. **The oxygen used.** $\mathrm{Mg} : \mathrm{O_2} = 2 : 1$, so $n(\mathrm{O_2}) = 0.25\,\text{mol}$ is used.
5. **The oxygen left over.** $0.3125 - 0.25 = 0.0625\,\text{mol}$, which is $m = 0.0625 \cdot 32 = 2.0\,\text{g}$.
6. **We check:** before the reaction $12 + 10 = 22\,\text{g}$, after the reaction $20\,\text{g}$ of $\mathrm{MgO}$ and $2\,\text{g}$ of $\mathrm{O_2}$, together $22\,\text{g}$.
7. **Odgovor:** $20\,\text{g}$ of $\mathrm{MgO}$ forms and $2.0\,\text{g}$ of oxygen is left over.

### Example 4: your turn

Sodium reacts with an excess of chlorine: $2\,\mathrm{Na} + \mathrm{Cl_2} \rightarrow 2\,\mathrm{NaCl}$. How many grams of sodium chloride form from $4.6\,\text{g}$ of sodium?

**Podatki:** $m(\mathrm{Na}) = 4.6\,\text{g}$, chlorine is in excess, equation $2\,\mathrm{Na} + \mathrm{Cl_2} \rightarrow 2\,\mathrm{NaCl}$; $A_\mathrm{r}(\mathrm{Na}) = 23$, $A_\mathrm{r}(\mathrm{Cl}) = 35.5$
**Iščemo:** $m(\mathrm{NaCl})$

:::formula
$n = \dfrac{m}{M}$, $\dfrac{n(\mathrm{NaCl})}{n(\mathrm{Na})} = \dfrac{2}{2}$, $m = n \cdot M$
:::

**Rešitev:**

1. Chlorine is in excess, so sodium is the limiting reactant and we calculate from it.
2. We convert the mass to an amount: $n(\mathrm{Na}) = \dfrac{4.6\,\text{g}}{23\,\text{g/mol}} = 0.20\,\text{mol}$.
3. The ratio is $\mathrm{Na} : \mathrm{NaCl} = 2 : 2$, so $n(\mathrm{NaCl}) = 0.20\,\text{mol}$.
4. Calculate it yourself, then check:

:::premisli
What is the mass of the NaCl formed?
---
$M(\mathrm{NaCl}) = 23 + 35.5 = 58.5\,\text{g/mol}$, so $m(\mathrm{NaCl}) = 0.20\,\text{mol} \cdot 58.5\,\text{g/mol} = 11.7\,\text{g}$. Check: $0.10\,\text{mol}$ of $\mathrm{Cl_2}$ ($7.1\,\text{g}$) is used, and $4.6\,\text{g} + 7.1\,\text{g} = 11.7\,\text{g}$.
:::

## Pogoste napake

- **Calculating with masses instead of amounts.** “From $200\,\text{g}$ of $\mathrm{CaCO_3}$, $200\,\text{g}$ of $\mathrm{CaO}$ forms, because the ratio is $1 : 1$.” The ratio holds for moles, and one mole of $\mathrm{CaO}$ is lighter than a mole of $\mathrm{CaCO_3}$. Correction: always convert the mass to an amount first.
- **Coefficients used wrongly.** “$3\,\text{mol}$ of $\mathrm{H_2}$, the coefficient of water is $2$, so $6\,\text{mol}$ of water form.” What counts is the *ratio* of the coefficients of the wanted and the known substance, not a single coefficient. Correction: multiply by $\dfrac{\nu(\mathrm{B})}{\nu(\mathrm{A})} = \dfrac{2}{2}$; $3\,\text{mol}$ form.
- **Choosing the limiting reactant by the smaller mass or amount.** “There is less chlorine ($3\,\text{mol}$) than sodium ($4\,\text{mol}$), so chlorine is the limiting reactant.” Because we need twice as much sodium, it is used up first. Correction: compare the quotients $\dfrac{n}{\nu}$, not the masses or amounts themselves.
- **Product from the excess reactant.** If in example 3 you calculate $\mathrm{MgO}$ from oxygen, you get $0.625\,\text{mol}$ of $\mathrm{MgO}$ ($25\,\text{g}$), although there is not enough magnesium for that. Correction: the limiting reactant determines the quantity of product.
- **Wrong molar mass.** For $\mathrm{O_2}$ it is $32\,\text{g/mol}$, not $16\,\text{g/mol}$, because the molecule has two atoms. For $\mathrm{H_2}$ it is $2\,\text{g/mol}$.

## Povzetek

- The coefficients in an equation are the ratio of the **amounts** of the substances.
- Procedure: balanced equation, $m \to n$, ratio of coefficients, $n \to m$.
- The limiting reactant has the smallest quotient $n/\nu$ and determines the quantity of product.
- The excess reactant is not used up completely. What is left over is the initial amount minus the amount used.
- Check with conservation of mass: the mass of the reactants (used and left over) equals the mass of the products (and what is left over).

## Drugače: Na sliki

Imagine the molecules as little balls. For $2\,\mathrm{Mg} + \mathrm{O_2} \rightarrow 2\,\mathrm{MgO}$ you draw:

- on the left: 4 Mg atoms and 4 $\mathrm{O_2}$ molecules,
- each $\mathrm{O_2}$ molecule “eats” two Mg atoms and makes two units of MgO.

With 4 Mg atoms we can make only 2 pairs, so only 2 $\mathrm{O_2}$ molecules react. 4 units of MgO form and 2 $\mathrm{O_2}$ molecules are left over. Here magnesium is the limiting reactant and oxygen is in excess, although we started with the same number of particles of each.

In the simulation below (“Limiting reactant”), try the same with hydrogen and oxygen. Change the numbers of reactant molecules and watch which one is used up first, how much product forms and what is left over. Try to find a case where nothing is left over.

## Drugače: Iz vsakdanjega življenja

We make a sandwich from 2 slices of bread and 1 slice of cheese. Let us call the recipe an “equation”:

$$2\,\text{bread} + 1\,\text{cheese} \rightarrow 1\,\text{sandwich}$$

You have 7 slices of bread and 5 slices of cheese. How many sandwiches can you make?

- From the bread: $7 / 2 = 3.5$, so 3 whole sandwiches.
- From the cheese: $5 / 1 = 5$ sandwiches.

The smaller number decides the result. Bread is the limiting “reactant”, so we make 3 sandwiches. We use 6 slices of bread and 3 slices of cheese. 1 slice of bread and 2 slices of cheese are left over. Cheese is therefore the excess “reactant”.

It is the same in chemistry, except that we count moles instead of slices.

## Drugače: Korak za korakom s številkami

Example: $\mathrm{N_2} + 3\,\mathrm{H_2} \rightarrow 2\,\mathrm{NH_3}$. We have $2\,\text{mol}$ of $\mathrm{N_2}$ and $3\,\text{mol}$ of $\mathrm{H_2}$.

**Step 1.** We calculate $n/\nu$:

| Substance | $n$ (mol) | $\nu$ | $n/\nu$ |
|---|---|---|---|
| $\mathrm{N_2}$ | 2 | 1 | 2 |
| $\mathrm{H_2}$ | 3 | 3 | 1 |

**Step 2.** $\mathrm{H_2}$ has the smaller quotient, so it is the limiting reactant.

**Step 3.** We calculate the product from it: $n(\mathrm{NH_3}) = 3 \cdot \dfrac{2}{3} = 2\,\text{mol}$.

**Step 4.** $\mathrm{N_2}$ used: $3 \cdot \dfrac{1}{3} = 1\,\text{mol}$. $2 - 1 = 1\,\text{mol}$ of $\mathrm{N_2}$ is left over.

**Step 5.** The final state (a “before and after” table):

| | $\mathrm{N_2}$ | $\mathrm{H_2}$ | $\mathrm{NH_3}$ |
|---|---|---|---|
| before | 2 | 3 | 0 |
| change | $-1$ | $-3$ | $+2$ |
| after | 1 | 0 | 2 |

## Drugače: Bolj natančno

Why can we calculate with the ratio of the coefficients? Because the amount of substance is proportional to the number of particles: $N = n \cdot N_\mathrm{A}$. The equation says that for every $\nu(\mathrm{A})$ particles of substance A, $\nu(\mathrm{B})$ particles of substance B form. If the ratio of particles is preserved, so is the ratio of amounts:

$$\frac{N(\mathrm{B})}{N(\mathrm{A})} = \frac{\nu(\mathrm{B})}{\nu(\mathrm{A})} \;\Rightarrow\; \frac{n(\mathrm{B})}{n(\mathrm{A})} = \frac{\nu(\mathrm{B})}{\nu(\mathrm{A})}$$

If we combine everything into one formula for the mass:

$$m(\mathrm{B}) = \frac{m(\mathrm{A})}{M(\mathrm{A})} \cdot \frac{\nu(\mathrm{B})}{\nu(\mathrm{A})} \cdot M(\mathrm{B})$$

A test on example 1: $m(\mathrm{H_2O}) = \dfrac{4.0}{2} \cdot \dfrac{2}{2} \cdot 18 = 36\,\text{g}$, which agrees.

Because atoms are neither created nor destroyed in a reaction, the sum of the masses of all the substances before the reaction (including what is left over) equals the sum after it. This is the law of conservation of mass, which we use to check calculations.

## Preveri se

? What do the coefficients in a balanced chemical equation tell us?
- The ratio of the masses of the substances that react and form.
~ The coefficients hold for particles, or moles. $2\,\text{g}$ of hydrogen does not react with $1\,\text{g}$ of oxygen, because moles of different substances have different masses.
+ The ratio of the amounts (moles) of the substances that react and form.
- How many grams of a substance we must weigh out.
~ The coefficients are only a ratio, not a specific quantity. For grams you also need the molar mass: $m = n \cdot M$.
> The coefficients give the ratio of the numbers of particles, and therefore also the ratio of amounts: for $2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$ this is $2 : 1 : 2$.

? In the reaction $2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$, $3\,\text{mol}$ of hydrogen react completely (there is enough oxygen). How many moles of water form?
- $1.5\,\text{mol}$
~ This is the amount of oxygen used (ratio $2 : 1$). For water the ratio is $\mathrm{H_2} : \mathrm{H_2O} = 2 : 2$.
+ $3\,\text{mol}$
- $6\,\text{mol}$
~ You multiplied by the coefficient of water, $2$. You must use the ratio $\dfrac{\nu(\mathrm{H_2O})}{\nu(\mathrm{H_2})} = \dfrac{2}{2} = 1$.
- $2\,\text{mol}$
~ This is just the coefficient of water from the equation. A coefficient is a ratio, not the amount that forms.
> The ratio $\mathrm{H_2} : \mathrm{H_2O}$ is $2 : 2$, that is $1 : 1$, so an equal number of moles of water forms, $3\,\text{mol}$. The answer $1.5\,\text{mol}$ comes from the ratio with $\mathrm{O_2}$, not with water.

? For the reaction $2\,\mathrm{Na} + \mathrm{Cl_2} \rightarrow 2\,\mathrm{NaCl}$ we have $4\,\text{mol}$ of sodium and $3\,\text{mol}$ of chlorine. Which is the limiting reactant, and how much of the excess reactant is left over?
- $\mathrm{Cl_2}$; $1\,\text{mol}$ of Na is left over
~ You chose the reactant with the smaller amount. But the reaction needs twice as much sodium, so compare $\dfrac{n}{\nu}$: $\dfrac{4}{2} = 2$ and $\dfrac{3}{1} = 3$.
+ Na; $1\,\text{mol}$ of $\mathrm{Cl_2}$ is left over
- Na; $2\,\text{mol}$ of $\mathrm{Cl_2}$ are left over
~ You assumed that $4\,\text{mol}$ of Na use up $1\,\text{mol}$ of $\mathrm{Cl_2}$. By the ratio $2 : 1$ they use up $2\,\text{mol}$ of $\mathrm{Cl_2}$, so $1\,\text{mol}$ is left over.
> $n/\nu$: for Na $4/2 = 2$, for $\mathrm{Cl_2}$ $3/1 = 3$. Na has the smaller quotient and is the limiting reactant. $2\,\text{mol}$ of $\mathrm{Cl_2}$ are used, and $3 - 2 = 1\,\text{mol}$ is left over.

? For the reaction $2\,\mathrm{Mg} + \mathrm{O_2} \rightarrow 2\,\mathrm{MgO}$ we mix $10\,\text{g}$ of magnesium and $10\,\text{g}$ of oxygen. Which is true?
- Nothing is left over, because the masses of the reactants are equal.
~ Equal masses are not equal amounts. The ratio $2 : 1$ holds for moles, not for grams.
- Magnesium is left over, because its coefficient in the equation is larger.
~ A larger coefficient means that the reaction *uses* more magnesium, so it runs out sooner.
+ Oxygen is left over; magnesium is the limiting reactant.
> $n(\mathrm{Mg}) = \dfrac{10}{24} \approx 0.42\,\text{mol}$, $\dfrac{n}{\nu} \approx 0.21$. $n(\mathrm{O_2}) = \dfrac{10}{32} \approx 0.31\,\text{mol}$, $\dfrac{n}{\nu} \approx 0.31$. Magnesium has the smaller quotient and is the limiting reactant; approximately $0.10\,\text{mol}$ ($3.3\,\text{g}$) of oxygen is left over.

? Calcium carbonate decomposes according to the equation $\mathrm{CaCO_3} \rightarrow \mathrm{CaO} + \mathrm{CO_2}$. How many grams of $\mathrm{CaO}$ form from $200\,\text{g}$ of $\mathrm{CaCO_3}$? ($M(\mathrm{CaCO_3}) = 100\,\text{g/mol}$, $M(\mathrm{CaO}) = 56\,\text{g/mol}$.)
- $200\,\text{g}$
~ The ratio $1 : 1$ holds for moles, not for grams. A mole of $\mathrm{CaO}$ has a smaller mass than a mole of $\mathrm{CaCO_3}$; part of the mass is carried away by $\mathrm{CO_2}$.
- $56\,\text{g}$
~ This is the mass of $1\,\text{mol}$ of $\mathrm{CaO}$. From $200\,\text{g}$ of $\mathrm{CaCO_3}$ you get $2.0\,\text{mol}$, so multiply by $2.0$.
- $88\,\text{g}$
~ This is the mass of the $\mathrm{CO_2}$ formed ($2.0 \cdot 44\,\text{g}$), not of $\mathrm{CaO}$.
+ $112\,\text{g}$
> $n(\mathrm{CaCO_3}) = 200/100 = 2.0\,\text{mol}$, $2.0\,\text{mol}$ of $\mathrm{CaO}$ form, so $m = 2.0 \cdot 56 = 112\,\text{g}$. The answer $56\,\text{g}$ would hold for $1\,\text{mol}$, and $88\,\text{g}$ is the mass of the $\mathrm{CO_2}$ formed.

? Methane burns according to the equation $\mathrm{CH_4} + 2\,\mathrm{O_2} \rightarrow \mathrm{CO_2} + 2\,\mathrm{H_2O}$. How many grams of water form in the complete combustion of $8.0\,\text{g}$ of methane? ($A_\mathrm{r}(\mathrm{C}) = 12$, $A_\mathrm{r}(\mathrm{H}) = 1$, $A_\mathrm{r}(\mathrm{O}) = 16$)
= 18 g | 0.1
~ 9 | You forgot the coefficient $2$ in front of water: from $1\,\text{mol}$ of methane, $2\,\text{mol}$ of water form.
~ 8 | Mass is conserved for all the substances together, not between two individual substances. Calculate via amounts.
> $n(\mathrm{CH_4}) = \dfrac{8.0\,\text{g}}{16\,\text{g/mol}} = 0.50\,\text{mol}$, $n(\mathrm{H_2O}) = 2 \cdot 0.50\,\text{mol} = 1.0\,\text{mol}$, $m = 1.0\,\text{mol} \cdot 18\,\text{g/mol} = 18\,\text{g}$.

? For the reaction $2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$ we mix $4.0\,\text{g}$ of hydrogen and $16\,\text{g}$ of oxygen. How many grams of water form? ($A_\mathrm{r}(\mathrm{H}) = 1$, $A_\mathrm{r}(\mathrm{O}) = 16$)
= 18 g | 0.1
~ 36 | This would form if hydrogen were the limiting reactant. Compare the quotients $n/\nu$: there is too little oxygen.
~ 20 | You added the masses of both reactants, but not all the hydrogen reacts: $2.0\,\text{g}$ of it is left over.
> $n(\mathrm{H_2}) = 2.0\,\text{mol}$, $\dfrac{n}{\nu} = 1.0$; $n(\mathrm{O_2}) = 0.50\,\text{mol}$, $\dfrac{n}{\nu} = 0.50$. Oxygen is the limiting reactant: $2 \cdot 0.50 = 1.0\,\text{mol}$ of water forms, which is $18\,\text{g}$.

:::simboli
n | amount of substance | n = \dfrac{m}{M} | mol
m | mass of the substance | m = n \cdot M | g
M | molar mass | | g/mol
\nu | stoichiometric coefficient | | – | the number in front of the formula in a balanced equation
N | number of particles | N = n \cdot N_\mathrm{A} | –
N_{\mathrm{A}} | Avogadro constant | | mol^{-1} | N_A = 6.022 · 10²³ mol⁻¹
:::
