---
izvirnik: 8380b6f470ad
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In chemistry, substances are often dissolved in water: physiological saline, vinegar, disinfectant, juice, blood plasma. From earlier lessons you already know how to calculate the amount of substance ($n = \dfrac{m}{M}$), and you know that the molar mass $M$ is in $\text{g/mol}$.

With solutions, however, we usually want to know not only *how much* of a substance we have, but *how concentrated* the solution is, that is, how much solute there is in a given quantity of solution. For this we use the **mass fraction** and the **amount concentration**. When we make a more dilute solution from a more concentrated one (with more solute in the same volume), the procedure is called **dilution**. It is done in the laboratory, in the pharmacy and at home, when you dilute squash.

## Razlaga

**1. Basic terms.**

- The **solute** is the substance that dissolves (e.g. salt).
- The **solvent** is the substance in which it dissolves (e.g. water).
- A **solution** is a mixture of solute and solvent.

The mass of a solution is the sum of the masses of the solute and the solvent:

$$m(\text{solution}) = m(\text{solute}) + m(\text{solvent})$$

**2. Mass fraction.** It tells us what part of the mass of the solution is solute:

$$w = \frac{m(\text{solute})}{m(\text{solution})}$$

The mass fraction has no unit. We can write it as a decimal number ($0.10$) or as a percentage ($10\,\%$). To convert it to a percentage, we multiply it by $100$.

:::premisli
You dissolve $10\,\text{g}$ of salt in $100\,\text{g}$ of water. Is this a $10$ per cent solution?
---
No. The mass of the solution is $110\,\text{g}$, so $w = \dfrac{10\,\text{g}}{110\,\text{g}} \approx 0.091 = 9.1\,\%$. You divide by the mass of the whole solution, not by the mass of the water.
:::

**3. Amount concentration.** It tells us how many moles of solute there are in one litre of *solution*:

$$c = \frac{n}{V}$$

The unit is $\text{mol/L}$. The volume $V$ is the volume of the **whole solution** and must be in litres. Since $n = \dfrac{m}{M}$, we can also write:

$$c = \frac{m}{M \cdot V}$$

**4. Dilution.** When we add water to a solution, the quantity of solute does not change; only the volume of the solution changes. The amount of solute before and after dilution is the same:

$$n_1 = n_2 \quad\Rightarrow\quad c_1 \cdot V_1 = c_2 \cdot V_2$$

The label $1$ means the initial (more concentrated) solution, the label $2$ the final (more dilute) one. The unit of $V$ is the same on both sides, so here you can also use $\text{mL}$, as long as both volumes are in the same units.

:::premisli
You top up $100\,\text{mL}$ of a solution with water to $400\,\text{mL}$. What happens to the amount of solute, and what happens to the concentration?
---
The amount of solute stays the same, because we added only water. The concentration falls to a quarter, because the volume is four times as large: $c_2 = c_1 \cdot \dfrac{100}{400}$.
:::

**5. Simulation.** In the simulation below (“Concentration of a solution”), set the amount of solute to $0.050\,\text{mol}$ and the volume to $250\,\text{mL}$. Predict the concentration, then check ($0.20\,\text{mol/L}$). Next, increase the volume to $500\,\text{mL}$ and watch: the amount stays the same, the concentration halves and the colour of the solution becomes paler.

## Rešeni primeri

### Example 1: mass fraction

We dissolve $20\,\text{g}$ of table salt in $180\,\text{g}$ of water. What is the mass fraction of salt in the solution?

**Podatki:** $m(\text{solute}) = 20\,\text{g}$ of salt, $m(\text{solvent}) = 180\,\text{g}$ of water
**Iščemo:** the mass fraction of salt $w$

:::formula
$m(\text{solution}) = m(\text{solute}) + m(\text{solvent})$

$w = \dfrac{m(\text{solute})}{m(\text{solution})}$
:::

**Rešitev:**

1. First we calculate the mass of the solution, because the denominator holds not the mass of the water but the mass of the *whole solution*: $m(\text{solution}) = 20\,\text{g} + 180\,\text{g} = 200\,\text{g}$.
2. We substitute into the equation: $w = \dfrac{20\,\text{g}}{200\,\text{g}} = 0.10$.
3. We convert to a percentage by multiplying by $100$: $w = 10\,\%$.
4. Does it make sense? The mass fraction must lie between $0$ and $1$, because the solute cannot be heavier than the whole solution. ✓
5. Answer: the mass fraction of salt is $0.10$, or $10\,\%$.

### Example 2: amount concentration

In a volumetric flask we dissolve $11.7\,\text{g}$ of NaCl and top up with water to $500\,\text{mL}$ of solution. What is the amount concentration?

**Podatki:** $m(\mathrm{NaCl}) = 11.7\,\text{g}$, $V = 500\,\text{mL}$ of solution; $A_\mathrm{r}(\mathrm{Na}) = 23$, $A_\mathrm{r}(\mathrm{Cl}) = 35.5$
**Iščemo:** the amount concentration $c$

:::formula
$n = \dfrac{m}{M}$

$c = \dfrac{n}{V}$
:::

**Rešitev:**

1. The molar mass is the sum of the relative atomic masses: $M(\mathrm{NaCl}) = 23 + 35.5 = 58.5\,\text{g/mol}$.
2. We convert the mass to an amount, because concentration counts moles: $n = \dfrac{11.7\,\text{g}}{58.5\,\text{g/mol}} = 0.20\,\text{mol}$.
3. We convert the volume to litres, because the concentration is in $\text{mol/L}$: $V = 500\,\text{mL} = 0.500\,\text{L}$.
4. Concentration: $c = \dfrac{0.20\,\text{mol}}{0.500\,\text{L}} = 0.40\,\text{mol/L}$.
5. We check: $1\,\text{L}$ would contain $0.40\,\text{mol}$ of NaCl, so half a litre contains half of that, $0.20\,\text{mol}$. ✓
6. Answer: the amount concentration of NaCl is $0.40\,\text{mol/L}$.

### Example 3: dilution

We have a solution with a concentration of $2.0\,\text{mol/L}$. We have to prepare $250\,\text{mL}$ of a solution with a concentration of $0.50\,\text{mol/L}$. How much of the initial solution do we need, and how do we prepare the new one?

**Podatki:** $c_1 = 2.0\,\text{mol/L}$, $c_2 = 0.50\,\text{mol/L}$, $V_2 = 250\,\text{mL}$
**Iščemo:** the volume of the initial solution $V_1$

:::formula
$c_1 \cdot V_1 = c_2 \cdot V_2$
:::

**Rešitev:**

1. The amount of solute does not change on dilution, so $c_1 V_1 = c_2 V_2$. We make the unknown the subject: $V_1 = \dfrac{c_2 \cdot V_2}{c_1}$.
2. We substitute (both volumes are in mL, so no conversion is needed): $V_1 = \dfrac{0.50\,\text{mol/L} \cdot 250\,\text{mL}}{2.0\,\text{mol/L}} = 62.5\,\text{mL}$.
3. **Procedure.** We measure $62.5\,\text{mL}$ of the initial solution into the flask and add water up to the $250\,\text{mL}$ mark. We do not add $250\,\text{mL}$ of water, because the concentration refers to the total volume of the solution.
4. We check: the initial solution is $4$ times as concentrated as the final one ($2.0 : 0.50 = 4$), so we must take $\dfrac{1}{4}$ of the final volume: $\dfrac{250\,\text{mL}}{4} = 62.5\,\text{mL}$. ✓
5. Answer: we need $62.5\,\text{mL}$ of the initial solution, which we top up with water to $250\,\text{mL}$.

### Example 4: your turn

You have to prepare $200\,\text{g}$ of a sugar solution with a mass fraction of $8\,\%$. How much sugar and how much water do you need?

**Podatki:** $m(\text{solution}) = 200\,\text{g}$, $w = 8\,\% = 0.08$
**Iščemo:** $m(\text{sugar})$ and $m(\text{water})$

:::formula
$m(\text{solute}) = w \cdot m(\text{solution})$

$m(\text{solvent}) = m(\text{solution}) - m(\text{solute})$
:::

**Rešitev:**

1. We convert the percentage to a decimal number, because the formula works with fractions: $w = 0.08$.
2. From $w = \dfrac{m(\text{solute})}{m(\text{solution})}$ we find the mass of the solute (we multiply both sides by $m(\text{solution})$).
3. Calculate it yourself, then check:

:::premisli
How much sugar and how much water do you need?
---
$m(\text{sugar}) = 0.08 \cdot 200\,\text{g} = 16\,\text{g}$, $m(\text{water}) = 200\,\text{g} - 16\,\text{g} = 184\,\text{g}$. The mass of water is not $200\,\text{g}$, because $200\,\text{g}$ is the mass of the whole solution.
:::

## Pogoste napake

- **Mass of water instead of mass of solution.** “$30\,\text{g}$ of salt in $120\,\text{g}$ of water: $w = \dfrac{30}{120} = 25\,\%$.” This is wrong, because the mass fraction compares the solute with the *whole* solution. Correct: $m(\text{solution}) = 150\,\text{g}$, $w = 20\,\%$.
- **Millilitres instead of litres.** “$c = \dfrac{0.5\,\text{mol}}{250} = 0.002\,\text{mol/L}$.” The unit $\text{mol/L}$ requires litres, so the result is a thousand times too small. Correct: $V = 0.250\,\text{L}$, $c = 2\,\text{mol/L}$. It is equally wrong to multiply $0.5 \cdot 250$.
- **Added water instead of final volume.** “For $250\,\text{mL}$ of solution I add $250\,\text{mL}$ of water.” The concentration refers to the volume of the *whole solution*, so the solution would be too dilute. Correct: you top up the solution in the flask to the mark.
- **Ratio upside down when diluting.** “I dilute $100\,\text{mL}$ of a solution with a concentration of $1.0\,\text{mol/L}$ to $500\,\text{mL}$. The volume increases five times, so the concentration increases too: $c_2 = 5.0\,\text{mol/L}$.” Adding water does not add solute, so the concentration *decreases*. Correct: $c_2 = \dfrac{c_1 V_1}{V_2} = \dfrac{1.0\,\text{mol/L} \cdot 100\,\text{mL}}{500\,\text{mL}} = 0.20\,\text{mol/L}$.
- **Forgotten percentage.** The mass fractions $0.10$ and $10\,\%$ are the same thing. If you put $10$ instead of $0.10$ into $m = w \cdot m(\text{solution})$, you get a mass larger than the mass of the solution. Divide the percentage by $100$ before calculating.

## Povzetek

- Solution = solute + solvent; $m(\text{solution}) = m(\text{solute}) + m(\text{solvent})$.
- Mass fraction: $w = \dfrac{m(\text{solute})}{m(\text{solution})}$, no unit; for a percentage we multiply by $100$.
- Amount concentration: $c = \dfrac{n}{V}$ in $\text{mol/L}$, where $V$ is the volume of the solution in litres.
- The amount of solute does not change on dilution: $c_1 V_1 = c_2 V_2$.
- In problems, first write down the known data, check the units and only then calculate.

## Drugače: Na sliki

Imagine a flask of water with blue dots floating in it. Each dot is a particle of solute.

- If you add more dots to the same volume, the solution is **more concentrated** (the concentration increases).
- If you leave the dots alone and add water, they spread out over a larger volume. There are as many dots as before, but they are further apart (the concentration decreases).

You can see this in the simulation below (“Concentration of a solution”): change the amount of solute and the volume of the solution and watch the concentration shown. When you double the volume, the concentration halves. When you double the quantity of solute at the same volume, the concentration doubles too.

## Drugače: Iz vsakdanjega življenja

Think about fruit squash. The label says: *1 part squash and 4 parts water*.

- Altogether you get $1 + 4 = 5$ parts of drink.
- The squash, which was on its own in the bottle, is now only one part in five. The concentration of squash in the drink is therefore five times lower than in the bottle.
- If you took only $1$ part squash and $2$ parts water, the drink would be sweeter, because the squash is one part in three.

The quantity of sugar from the squash did not change on dilution; it only spread out over a larger volume. The same holds in the laboratory: $n_1 = n_2$.

## Drugače: Korak za korakom s številkami

Example: we have to prepare $250\,\text{mL}$ of a NaOH solution with a concentration of $0.10\,\text{mol/L}$. How much solid NaOH must we weigh out?

| Step | What we do | Calculation |
|---|---|---|
| 1 | Volume to litres | $250\,\text{mL} = 0.250\,\text{L}$ |
| 2 | Amount from concentration | $n = c \cdot V = 0.10\,\text{mol/L} \cdot 0.250\,\text{L} = 0.025\,\text{mol}$ |
| 3 | Molar mass | $M(\mathrm{NaOH}) = 23 + 16 + 1 = 40\,\text{g/mol}$ |
| 4 | Mass from amount | $m = n \cdot M = 0.025\,\text{mol} \cdot 40\,\text{g/mol} = 1.0\,\text{g}$ |
| 5 | Check | $\dfrac{1.0\,\text{g}}{40\,\text{g/mol} \cdot 0.250\,\text{L}} = 0.10\,\text{mol/L}$ ✓ |

So we weigh out $1.0\,\text{g}$ of NaOH, dissolve it and top up with water to $250\,\text{mL}$.

One more example, for the mass fraction: what is the mass of salt in $250\,\text{g}$ of a solution with a mass fraction of $5\,\%$?

$$m(\text{solute}) = w \cdot m(\text{solution}) = 0.05 \cdot 250\,\text{g} = 12.5\,\text{g}$$

## Drugače: Bolj natančno

**Deriving the dilution equation.** The amount of solute in a solution is $n = c \cdot V$. Before dilution, $n_1 = c_1 V_1$. On dilution we add only solvent (water); we neither add nor remove solute, so after dilution the amount of solute is the same: $n_2 = n_1$. After dilution, $n_2 = c_2 V_2$. From $n_1 = n_2$ it follows that:

$$c_1 V_1 = c_2 V_2$$

**Volumes do not always add up exactly.** When diluting dilute aqueous solutions, $V_2 \approx V_1 + V(\text{added water})$. For highly concentrated solutions, or when mixing different liquids, this approximation is not good. That is why in the laboratory we always set the final volume with the mark on the volumetric flask, not by calculation.

**Mass fraction and mass.** Mass is always additive (masses add up), so for the mass fraction $m(\text{solution}) = m(\text{solute}) + m(\text{solvent})$. This is not always so for volume, which is why problems with the mass fraction and with concentration are different kinds of calculation.

## Preveri se

? What does $V$ mean in the equation $c = \dfrac{n}{V}$?
- The volume of the added water (solvent).
~ The concentration refers to the whole solution. That is why we top up the solution to the mark and do not add a fixed volume of water.
+ The volume of the whole solution, expressed in litres.
- The volume of the solute before dissolving.
~ The volume of the solid solute does not matter. What counts is the volume of solution over which the solute particles are spread.
> $c$ tells us how many moles of solute there are in $1\,\text{L}$ of solution, so $V$ is the volume of the whole solution in litres.

? We dissolve $30\,\text{g}$ of salt in $120\,\text{g}$ of water. What is the mass fraction of salt in the solution?
- $25\,\%$
~ This is $\dfrac{30}{120}$: you divided by the mass of the water. The denominator should be the mass of the whole solution, $150\,\text{g}$.
+ $20\,\%$
- $30\,\%$
~ This is the mass of salt in grams, written as a percentage. You get the percentage only when you divide the mass of the salt by the mass of the solution.
> The mass of the solution is $30\,\text{g} + 120\,\text{g} = 150\,\text{g}$, so $w = \dfrac{30}{150} = 0.20 = 20\,\%$. You get the answer $25\,\%$ if you divide by the mass of the water ($\dfrac{30}{120}$).

? You add water to a sugar solution. Which is true?
- The amount and the concentration of sugar both stay the same.
~ The amount does stay the same, but it spreads out over a larger volume, so $c = \dfrac{n}{V}$ is smaller.
- The concentration increases, because there is more liquid.
~ More liquid does not mean more solute. You added only water, so there is less sugar in each litre.
+ The amount of sugar stays the same and the concentration decreases.
- The amount of sugar decreases.
~ You did not remove any sugar, you only added water. The volume changes, not the amount of solute.
> On dilution $n$ stays the same and $V$ increases, so $c = \dfrac{n}{V}$ decreases. That is why $c_1 V_1 = c_2 V_2$.

? $250\,\text{mL}$ of solution contains $0.5\,\text{mol}$ of dissolved solute. What is the amount concentration?
- $125\,\text{mol/L}$
~ This is $0.5 \cdot 250$. You get the concentration by dividing, $c = \dfrac{n}{V}$, and the volume must be in litres.
- $0.002\,\text{mol/L}$
~ This is $\dfrac{0.5}{250}$: you divided by millilitres. Convert to litres: $250\,\text{mL} = 0.25\,\text{L}$.
+ $2\,\text{mol/L}$
> We must convert the volume to litres: $250\,\text{mL} = 0.25\,\text{L}$. Then $c = \dfrac{0.5\,\text{mol}}{0.25\,\text{L}} = 2\,\text{mol/L}$. The answers $125$ and $0.002$ come from wrongly multiplying or dividing by $250$ instead of by $0.25$.

? We dilute $100\,\text{mL}$ of a solution with a concentration of $1.0\,\text{mol/L}$ with water to a total volume of $500\,\text{mL}$. What is the new concentration?
- $5.0\,\text{mol/L}$
~ You turned the ratio upside down ($\dfrac{1.0 \cdot 500}{100}$). Adding water decreases the concentration, it does not increase it.
- $0.17\,\text{mol/L}$
~ You get this if you *add* $500\,\text{mL}$ of water ($V_2 = 600\,\text{mL}$). But the problem says that the *final* volume is $500\,\text{mL}$.
+ $0.20\,\text{mol/L}$
> From $c_1 V_1 = c_2 V_2$ it follows that $c_2 = \dfrac{1.0 \cdot 100}{500} = 0.20\,\text{mol/L}$. You would get the answer $0.17\,\text{mol/L}$ if you *added* $500\,\text{mL}$ of water ($V_2 = 600\,\text{mL}$), but the problem says that the final volume is $500\,\text{mL}$.

? How many grams of sodium hydroxide ($M = 40\,\text{g/mol}$) do you need for $250\,\text{mL}$ of a solution with a concentration of $0.20\,\text{mol/L}$?
= 2.0 g | 0.02
~ 2000 | You must convert the volume to litres: $250\,\text{mL} = 0.250\,\text{L}$.
~ 0.05 | This is the amount in moles. You still have to multiply it by the molar mass.
> $n = c \cdot V = 0.20\,\text{mol/L} \cdot 0.250\,\text{L} = 0.050\,\text{mol}$, $m = n \cdot M = 0.050\,\text{mol} \cdot 40\,\text{g/mol} = 2.0\,\text{g}$.

? Physiological saline has a mass fraction of sodium chloride of $0.90\,\%$. How many grams of salt are there in $250\,\text{g}$ of this solution?
= 2.25 g | 0.01
~ 225 | $0.90\,\%$ is $0.0090$, not $0.90$. Divide the percentage by $100$ before calculating.
~ 277.8 | You divided the mass of the solution by $0.90$. The correct relation is $m(\text{solute}) = w \cdot m(\text{solution})$, where $w = 0.0090$.
> $m(\mathrm{NaCl}) = w \cdot m(\text{solution}) = 0.0090 \cdot 250\,\text{g} = 2.25\,\text{g}$.

:::simboli
m | mass (of solute, solvent or solution) | | g | m(solution) = m(solute) + m(solvent)
w | mass fraction of the solute | w = \frac{m(\text{solute})}{m(\text{solution})} | – | for a percentage: multiply by 100
c | amount concentration | c = \frac{n}{V} | mol/L | also c = m : (M · V)
n | amount of solute | n = \dfrac{m}{M} | mol
V | volume of the whole solution | | L
M | molar mass of the solute | | g/mol
n_1, n_2 | amount of solute before and after dilution | | mol | on dilution n₁ = n₂
c_1 | concentration before dilution | | mol/L
c_2 | concentration after dilution | c_2 = c_1 \cdot \dfrac{V_1}{V_2} | mol/L
V_1 | volume of the solution before dilution | V_1 = \dfrac{c_2 \cdot V_2}{c_1} | L | V₁ and V₂ can both be in mL
V_2 | volume of the solution after dilution | | L
:::
