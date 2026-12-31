---
izvirnik: 66bbf06d53f1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tim has a blocked nose. The doctor advises his mum Maja to rinse his nose with salt water that is just as salty as body fluids: $100\,\text{g}$ of the solution should contain $0.9\,\text{g}$ of salt. They have no spray from the pharmacy at home. But they do have kitchen scales, salt and boiled water.

Maja gets stuck at the very first step. How much salt should she weigh out for $500\,\text{g}$ of solution? Pure water stings in the nose, and so does water that is too salty. “A pinch of salt” is therefore not precise enough.

That is why we describe the composition of a solution with a number. Chemists use two: the **mass fraction** and the **mass concentration**. You meet both in pharmacies and hospitals too. You will solve Maja's problem in Example 3.

## Razlaga

**1. A solution as a strip.** Imagine $100\,\text{g}$ of salt water divided into $100$ equal squares of $1\,\text{g}$ each. Arrange them in a strip. Colour the first $10$ squares: that is the salt. Leave the other $90$ white: that is the water. The salt makes up one tenth of the strip.

The salt is the **solute**: the substance that dissolves. The water is the **solvent**: the substance in which the solute dissolves. Together they form a **solution**. The masses add up: $10\,\text{g} + 90\,\text{g} = 100\,\text{g}$.

**2. Adding water.** The salt stays at $10\,\text{g}$ while we add water. The strip gets longer, but there are still $10$ coloured squares:

| salt | water | solution | fraction of salt |
|---|---|---|---|
| $10\,\text{g}$ | $90\,\text{g}$ | $100\,\text{g}$ | $0.10 = 10\,\%$ |
| $10\,\text{g}$ | $190\,\text{g}$ | $200\,\text{g}$ | $0.05 = 5\,\%$ |
| $10\,\text{g}$ | $390\,\text{g}$ | $400\,\text{g}$ | $0.025 = 2.5\,\%$ |

When the mass of the solution doubles, the fraction of salt halves. There is no less salt; it is just spread over a larger mass. This is called **dilution**.

:::premisli
From a glass with $100\,\text{g}$ of the solution from the first row you pour away half. How much salt is left in the glass and what is its fraction? Why?
---
$5\,\text{g}$ of salt is left in $50\,\text{g}$ of solution, and the fraction is still $10\,\%$. The solution is homogeneous (it has the same composition everywhere), so when you pour some away you remove salt and water in the same ratio.
:::

**3. Mass fraction.** The number in the last column of the table is the **mass fraction** $w$. It tells you what part of the mass of the solution is solute:

$$w = \frac{m(\text{solute})}{m(\text{solution})}$$

$$m(\text{solution}) = m(\text{solute}) + m(\text{solvent})$$

Both masses in the fraction are in the same units, so the unit cancels. The mass fraction has **no unit** and is always between $0$ and $1$. You convert it to a percentage by multiplying by $100$: $w = 0.025$ is $2.5\,\%$. If you are looking for the mass of the solute, you rearrange the formula: $m(\text{solute}) = w \cdot m(\text{solution})$.

**4. Mass concentration.** In hospitals liquids are not weighed; their volume is measured. That is why infusion bags often say how many grams of the substance there are in one litre of solution. This is the **mass concentration** $\gamma$ (the Greek letter gamma):

$$\gamma = \frac{m(\text{solute})}{V(\text{solution})}$$

The unit is $\text{g/L}$. First convert a volume in millilitres to litres: $250\,\text{mL} = 0.250\,\text{L}$. The rearranged form is $m(\text{solute}) = \gamma \cdot V(\text{solution})$.

Be careful with the bags: “NaCl $0.9\,\%$” (NaCl is table salt) means $0.9\,\text{g}$ of salt in $100\,\text{mL}$ of solution, so $\gamma = 9\,\text{g/L}$. Because $1\,\text{mL}$ of this solution has a mass of almost exactly $1\,\text{g}$, its mass fraction is also about $0.9\,\%$. Such a solution is called **physiological saline**.

:::premisli
A pharmacist dissolves $9\,\text{g}$ of salt in $1000\,\text{mL}$ of water. Is the mass concentration exactly $9\,\text{g/L}$? Why?
---
Not quite. $\gamma$ uses the volume of the *solution*, and after dissolving this is slightly larger than $1000\,\text{mL}$ (about $1003\,\text{mL}$). So $\gamma$ is slightly smaller than $9\,\text{g/L}$. You prepare the solution accurately in a volumetric flask: dissolve the salt in some of the water and add water up to the $1\,\text{L}$ mark.
:::

**5. Which one to choose.** If a problem is about the *mass* of the solution, you calculate $w$. If it is about the *volume* of the solution, you calculate $\gamma$. The result confirms this: $w$ has no unit, $\gamma$ has one ($\text{g/L}$).

In the simulation below (“Mass fraction of a solution”), choose copper(II) sulfate, set $20\,\text{g}$ of solute and $100\,\text{g}$ of water, then increase the water to $150\,\text{g}$. Observe: the blue colour gets paler, the mass fraction drops from $16.7\,\%$ to $11.8\,\%$, but there is still $20\,\text{g}$ of solute.

## Rešeni primeri

### Example 1: water for gargling

Luka has a sore throat and gargles with salt water. He dissolves $5\,\text{g}$ of salt in $245\,\text{g}$ of water. What is the mass fraction of salt?

**Podatki:** $m(\text{solute}) = 5\,\text{g}$, $m(\text{solvent}) = 245\,\text{g}$
**Iščemo:** mass fraction of salt $w$

:::formula
$m(\text{solution}) = m(\text{solute}) + m(\text{solvent})$, then $w = \dfrac{m(\text{solute})}{m(\text{solution})}$
:::

**Rešitev:**

1. The mass of the solution, because the fraction is a comparison with *all* of the solution: $m(\text{solution}) = 5\,\text{g} + 245\,\text{g} = 250\,\text{g}$.
2. Mass fraction: $w = \dfrac{5\,\text{g}}{250\,\text{g}} = 0.02$.
3. As a percentage: $0.02 \cdot 100 = 2\,\%$.
4. Answer: the mass fraction of salt in the water for gargling is $0.02$, or $2\,\%$.

### Example 2: a glucose infusion

A bag contains $250\,\text{mL}$ of an infusion solution in which $12.5\,\text{g}$ of glucose is dissolved. What is the mass concentration of glucose?

**Podatki:** $m(\text{solute}) = 12.5\,\text{g}$, $V(\text{solution}) = 250\,\text{mL}$
**Iščemo:** mass concentration of glucose $\gamma$

:::formula
$\gamma = \dfrac{m(\text{solute})}{V(\text{solution})}$
:::

**Rešitev:**

1. We convert the volume to litres because we want the unit $\text{g/L}$: $250\,\text{mL} = 0.250\,\text{L}$.
2. We substitute: $\gamma = \dfrac{12.5\,\text{g}}{0.250\,\text{L}} = 50\,\text{g/L}$.
3. We check: a litre is four times $250\,\text{mL}$, so it would contain $4 \cdot 12.5 = 50$ grams of glucose.
4. Answer: the mass concentration of glucose is $50\,\text{g/L}$.

### Example 3: Maja's nasal solution

Maja wants to prepare $500\,\text{g}$ of a salt solution with a mass fraction of $0.9\,\%$. How much salt and how much water should she weigh out?

**Podatki:** $m(\text{solution}) = 500\,\text{g}$, $w = 0.9\,\%$
**Iščemo:** mass of salt $m(\text{solute})$ and mass of water $m(\text{solvent})$

:::formula
$m(\text{solute}) = w \cdot m(\text{solution})$, then $m(\text{solvent}) = m(\text{solution}) - m(\text{solute})$
:::

**Rešitev:**

1. We write the percentage as a decimal, because the formula does not know the $\%$ sign: $0.9 : 100 = 0.009$.
2. Mass of salt: $m(\text{solute}) = 0.009 \cdot 500\,\text{g} = 4.5\,\text{g}$.
3. The mass of water is the difference, because the solution is the sum of the two: $m(\text{solvent}) = 500\,\text{g} - 4.5\,\text{g} = 495.5\,\text{g}$.
4. We check: $4.5 : 500 = 0.009$, which is $0.9\,\%$.
5. Answer: Maja weighs out $4.5\,\text{g}$ of salt and $495.5\,\text{g}$ of water.

### Example 4: your turn

A pharmacist has $100\,\text{g}$ of a salt solution with a mass fraction of $10\,\%$. For a nasal spray she needs a solution with $2\,\%$ salt. How much water must she add?

**Podatki:** $m_1(\text{solution}) = 100\,\text{g}$, $w_1 = 10\,\%$, $w_2 = 2\,\%$
**Iščemo:** mass of water she adds

:::formula
$m(\text{solute}) = w \cdot m(\text{solution})$, then $m(\text{solution}) = \dfrac{m(\text{solute})}{w}$
:::

**Rešitev:**

1. Salt in the initial solution: $m(\text{solute}) = 0.10 \cdot 100\,\text{g} = 10\,\text{g}$.
2. When we add water we neither add nor remove salt, so there is $10\,\text{g}$ of salt in the new solution too.
3. Calculate the mass of the new solution and the mass of water yourself, then check:

:::premisli
What must the mass of the new solution be, and how much water does the pharmacist add?
---
$m_2(\text{solution}) = \dfrac{10\,\text{g}}{0.02} = 500\,\text{g}$. There was $100\,\text{g}$ of solution, so she adds $500\,\text{g} - 100\,\text{g} = 400\,\text{g}$ of water.
:::

## Pogoste napake

- **Dividing by the mass of the solvent.** “I divide the salt by the water.” But the mass fraction compares the solute with the whole solution. For $15\,\text{g}$ of salt in $135\,\text{g}$ of water you get the wrong value $11.1\,\%$ instead of $10\,\%$. First add the masses of the solute and the solvent.
- **Millilitres in the formula for $\gamma$.** If you substitute $250$ instead of $0.250\,\text{L}$, the result is a thousand times too small. Convert to litres before dividing.
- **A percentage as a whole number.** In $m(\text{solute}) = w \cdot m(\text{solution})$ you substitute $8$ instead of $0.08$ and get a hundred times too much. First divide the percentage by $100$.
- **“Water dilutes the salt, so there is less salt.”** The mass of the solute does not change when water is added. Only the fraction decreases, because the mass of the solution increases.
- **The volume of the solvent instead of the volume of the solution.** $\gamma$ uses the volume of the whole solution. Volumes do not always add up exactly on mixing, so take it from the data or measure it in a volumetric flask.

## Povzetek

- A solution is the solute and the solvent together; their masses add up.
- Mass fraction: $w = \dfrac{m(\text{solute})}{m(\text{solution})}$, no unit, between $0$ and $1$, often in $\%$.
- Mass concentration: $\gamma = \dfrac{m(\text{solute})}{V(\text{solution})}$, unit $\text{g/L}$; convert the volume to litres.
- You get the mass of the solute as $w \cdot m(\text{solution})$ or $\gamma \cdot V(\text{solution})$.
- In dilution the mass of the solute stays the same, while the mass fraction and the concentration decrease.
- Physiological saline: $\gamma = 9\,\text{g/L}$, mass fraction about $0.9\,\%$.

## Drugače: Z analogijo

The mass fraction is like the fraction of chocolate chips in cookie dough.

- If you mix $100\,\text{g}$ of dough with $10\,\text{g}$ of chips in it, the chips are one tenth of the mass.
- If you divide the dough into cookies, every cookie has the same fraction of chips, even though there are few chips in one cookie. It is the same with solution that you pour off.
- If you mix another $100\,\text{g}$ of dough without chips into the dough, there is still $10\,\text{g}$ of chips, but their fraction drops to half. It is the same with adding water.

The comparison has its limits: you can see the chips in the dough, but the solute in a solution is dispersed into individual particles and you cannot see it.

## Drugače: Iz vsakdanjega življenja

You are making syrup for a drink. You put $100\,\text{g}$ of sugar in a container and add water until the total mass is $500\,\text{g}$. The mass fraction of sugar is $\dfrac{100}{500} = 0.20$, that is $20\,\%$.

Then you dilute the syrup with another $500\,\text{g}$ of water. The total mass is $1000\,\text{g}$, and there is still $100\,\text{g}$ of sugar. The mass fraction is now $\dfrac{100}{1000} = 0.10$, that is $10\,\%$. There is twice as much solution and the same amount of sugar, so the fraction has halved.

You find similar information on packaging: milk, juices, cleaning products and creams state how much of a substance there is in $100\,\text{g}$ or $100\,\text{mL}$ of the product.

## Drugače: Bolj natančno

The mass fraction and the mass concentration are linked by the density of the solution $\rho = \dfrac{m(\text{solution})}{V(\text{solution})}$. We multiply the top and bottom of the fraction for $\gamma$ by $m(\text{solution})$:

$$\gamma = \frac{m(\text{solute})}{m(\text{solution})} \cdot \frac{m(\text{solution})}{V(\text{solution})}$$

$$\gamma = w \cdot \rho$$

Example: physiological saline has $\gamma = 9\,\text{g/L}$ and a density of about $1005\,\text{g/L}$. Its mass fraction is $w = \dfrac{9}{1005} \approx 0.009$, that is about $0.9\,\%$.

So you cannot calculate one from the other unless you know the density. For dilute aqueous solutions the density is close to $1000\,\text{g/L}$, so the mass fraction as a percentage is almost equal to the number of grams of solute in $100\,\text{mL}$ of solution.

## Preveri se

? Three statements about the mass fraction are true, one is not. Which one?
- The mass fraction has no unit.
~ This statement is true: the mass of the solute and the mass of the solution are both in grams, so the unit cancels.
- The mass fraction compares the mass of the solute with the mass of the whole solution.
~ This statement is true, it is the definition. If you thought that we divide by the mass of the solvent, check the denominator.
+ The mass fraction can be greater than $1$ (more than $100\,\%$).
- The mass fraction can be written as a percentage.
~ This statement is true: we multiply $w$ by $100$ and get a percentage.
> The solute is only part of the solution, so its mass is less than the mass of the solution and $w$ cannot be greater than $1$.

? We dissolve $15\,\text{g}$ of salt in $135\,\text{g}$ of water. What is the mass fraction of salt?
- $11.1\,\%$
~ You divided by the mass of the water ($\frac{15}{135}$). The mass fraction is calculated with the mass of the whole solution.
- $15\,\%$
~ $15\,\text{g}$ is not $15\,\%$. You must divide the mass of the salt by the mass of the solution.
+ $10\,\%$
- $90\,\%$
~ This is the fraction of water, not of salt: $\frac{135}{150} = 0.90$.
> The mass of the solution is $15\,\text{g} + 135\,\text{g} = 150\,\text{g}$, so $w = \dfrac{15}{150} = 0.10 = 10\,\%$.

? Maja adds another $200\,\text{g}$ of water to $200\,\text{g}$ of a solution with $2\,\%$ salt. What happens?
- The mass of the salt decreases, because the water has diluted it.
~ The added water does not take any salt away. There is still $4\,\text{g}$ of salt; it is just spread over a larger mass.
- The mass fraction stays $2\,\%$, because only water was added.
~ The mass of the solution has doubled but the mass of the salt has not, so the fraction changes.
+ There is still $4\,\text{g}$ of salt, and the mass fraction drops to $1\,\%$.
- The mass fraction rises to $4\,\%$.
~ You confused the mass of the salt ($4\,\text{g}$) with the fraction. More water means a smaller fraction, not a larger one.
> There is $0.02 \cdot 200\,\text{g} = 4\,\text{g}$ of salt. The new solution has $400\,\text{g}$, so $w = \dfrac{4}{400} = 0.01 = 1\,\%$.

? Tim is calculating a mass concentration: $400\,\text{mL}$ of solution contains $12\,\text{g}$ of solute. Step 1: $\gamma = \dfrac{m(\text{solute})}{V(\text{solution})}$. Step 2: $400\,\text{mL} = 4\,\text{L}$. Step 3: $\gamma = \dfrac{12\,\text{g}}{4\,\text{L}} = 3\,\text{g/L}$. Which step is wrong?
- Step 1
~ The formula is right: the mass of the solute divided by the volume of the solution.
+ Step 2
- Step 3
~ The division is done correctly, but with the wrong volume from step 2.
- No step is wrong.
~ The result $3\,\text{g/L}$ is ten times too small, because the unit conversion is wrong.
> $1\,\text{L} = 1000\,\text{mL}$, so $400\,\text{mL} = 0.4\,\text{L}$ and $\gamma = \dfrac{12\,\text{g}}{0.4\,\text{L}} = 30\,\text{g/L}$.

? An infusion bag says: glucose $50\,\text{g/L}$, $500\,\text{mL}$. How much glucose does the patient receive when the whole bag has run in?
- $100\,\text{g}$
~ You divided $50 : 0.5$. You get the mass by multiplying: $m = \gamma \cdot V$.
+ $25\,\text{g}$
- $25\,000\,\text{g}$
~ You forgot to convert millilitres to litres. $500\,\text{mL} = 0.5\,\text{L}$.
- $50\,\text{g}$
~ $50\,\text{g}$ is in one litre, but the bag holds only half a litre.
> $m(\text{solute}) = \gamma \cdot V(\text{solution}) = 50\,\text{g/L} \cdot 0.5\,\text{L} = 25\,\text{g}$.

:::simboli
m | mass (of the solute, the solvent or the solution) | | g | the mass of the solution is the sum of the masses of the solute and the solvent
m_1, m_2 | mass of the solution before and after dilution | | g
w | mass fraction of the solute | w = \frac{m(\text{solute})}{m(\text{solution})} | – | as a percentage: multiply by $100$
w_1, w_2 | mass fraction before and after dilution | | –
\gamma | mass concentration | \gamma = \frac{m(\text{solute})}{V(\text{solution})} | g/L | $\gamma = w \cdot \rho$
V | volume of the solution | | L
\rho | density of the solution | \rho = \frac{m(\text{solution})}{V(\text{solution})} | g/L | in the same units as $\gamma$
:::
