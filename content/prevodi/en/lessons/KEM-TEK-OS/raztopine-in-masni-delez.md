---
izvirnik: 6b5da2e3e614
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take two identical glasses and kitchen scales. Tip $5\,\mathrm{g}$ of sugar into the first and add water until there is $100\,\mathrm{g}$ altogether. Put $10\,\mathrm{g}$ of sugar into the second and fill it up to $200\,\mathrm{g}$. Stir and taste. Both are equally sweet, although there is twice as much sugar in the second.

People on the International Space Station deal with the same concern. Astronauts drink beverages made from powder that they mix with water. In the medical kit they have physiological saline, which must contain exactly the right amount of salt. There is little water on the station, so every gram has to be thought through. How can we write down “how salty” or “how sweet” a solution is, so that the number is the same in a small glass and in a tank? And how much water should be added to make a drink weaker? In competitions, these are among the most common calculation problems.

## Razlaga

A **solution** is a mixture in which one substance is evenly spread through another. The substance we dissolve (sugar, salt) is the **solute**. The substance in which we dissolve it (usually water) is the **solvent**. The mass of the solution is the sum of the two masses:

$$m_{\mathrm{r}} = m_{\mathrm{t}} + m_{\mathrm{v}}$$

Here $m_{\mathrm{t}}$ is the mass of the solute, $m_{\mathrm{v}}$ the mass of the water and $m_{\mathrm{r}}$ the mass of the solution.

**Three glasses.** We prepare three sweet solutions:

| Glass | sugar | water | solution |
|---|---|---|---|
| A | $5\,\mathrm{g}$ | $95\,\mathrm{g}$ | $100\,\mathrm{g}$ |
| B | $10\,\mathrm{g}$ | $190\,\mathrm{g}$ | $200\,\mathrm{g}$ |
| C | $10\,\mathrm{g}$ | $90\,\mathrm{g}$ | $100\,\mathrm{g}$ |

:::premisli
Which two glasses are equally sweet? Which is the sweetest? Answer before you read on.
---
A and B are equally sweet: B has twice as much sugar, but also twice as much solution. C is the sweetest, because it has the same mass of sugar as B in half as much solution.
:::

Sweetness, then, does not depend on the mass of sugar alone, but on what part of the solution is sugar. For A this is $\dfrac{5}{100}$, for B $\dfrac{10}{200}$, both $0.05$. For C it is $\dfrac{10}{100} = 0.1$.

**Mass fraction.** We call this ratio the **mass fraction** of the solute $w$:

$$w = \frac{m_{\mathrm{t}}}{m_{\mathrm{r}}}$$

The mass fraction has no unit. We often write it in per cent: $0.05 = 5\,\%$. Solution A is therefore a $5$% solution. In the denominator there is always the mass of the **solution**, not the mass of the water.

**Dilution.** We add $100\,\mathrm{g}$ of water to glass A. There is still $5\,\mathrm{g}$ of sugar, and now there is $200\,\mathrm{g}$ of solution, so $w = \dfrac{5}{200} = 0.025$. The water changed only the denominator. When we dilute with water or evaporate water, the **mass of the solute does not change**:

$$w_1 \cdot m_1 = w_2 \cdot m_2$$

The subscript $1$ means the solution before dilution, the subscript $2$ after it. Both sides are the mass of the solute. From this equation you express whatever the problem asks for, for example $m_2$.

**Mixing.** And what if we mix two solutions of the same solute? The masses of the solute add up, and so do the masses of the solutions:

$$w_1 m_1 + w_2 m_2 = w\,(m_1 + m_2)$$

Example: $100\,\mathrm{g}$ of a solution with $10\,\%$ and $100\,\mathrm{g}$ of a solution with $30\,\%$ together have $10\,\mathrm{g} + 30\,\mathrm{g} = 40\,\mathrm{g}$ of solute in $200\,\mathrm{g}$, that is, $20\,\%$. For equal masses we get the average. For different masses and different fractions we do not.

:::premisli
You mix a $10$% and a $30$% solution in any ratio. Can you get $35\,\%$? Why? And which way does the fraction of the mixture move if you take more of the $30$% one?
---
No. The mass fraction of the mixture is always between the two initial ones, that is, between $10\,\%$ and $30\,\%$. It is closer to the solution of which there is more: with more of the $30$% one it moves towards $30\,\%$.
:::

**The mixing cross.** Competitions often ask the reverse question: how much of each solution to take to get the desired $w$. A quick way is the mixing cross. On the left you write the initial fractions, in the middle the desired one. On the right you write the differences that you get along the two diagonals:

:::risba skica
opis: A mixing cross. Top left 25 per cent, bottom left 5 per cent, in the middle 10 per cent. Top right 5 parts (10 minus 5) for the 25 per cent solution, bottom right 15 parts (25 minus 10) for the 5 per cent one.
območje: 0; 0 .. 8; 5
enota: 36
napis: 1; 4,2 | 25 % | sredina | debelo
napis: 1; 0,8 | 5 % | sredina | debelo
napis: 4; 2,5 | 10 % | sredina | debelo
napis: 7; 4,2 | 5 parts | sredina | modra
napis: 7; 0,8 | 15 parts | sredina | oranžna
črta: 1,8; 4 -> 6,2; 1 | siva
črta: 1,8; 1 -> 6,2; 4 | siva
:::

At the top right is the number of parts of the upper solution ($10 - 5 = 5$), at the bottom right of the lower one ($25 - 10 = 15$). The ratio of the masses is $5 : 15 = 1 : 3$. You always subtract the smaller number from the larger. You take more of the solution whose fraction is closer to the desired one: $5\,\%$ is $5$ away from $10\,\%$, while $25\,\%$ is $15$ away, so you take three times as much of the $5$% one.

The simulation below (“Mass fraction and dilution”) shows a beaker with a solution. Add water and notice that the number of solute grains stays the same, while the mass fraction falls.

## Rešeni primeri

### Example 1 (easier): physiological saline on the station

A doctor on the space station dissolves $4.5\,\mathrm{g}$ of sodium chloride in $495.5\,\mathrm{g}$ of water. What is the mass fraction of the salt?

**Podatki:** $m_{\mathrm{t}} = 4.5\,\mathrm{g}$, $m_{\mathrm{v}} = 495.5\,\mathrm{g}$
**Iščemo:** the mass fraction $w$

:::formula
$m_{\mathrm{r}} = m_{\mathrm{t}} + m_{\mathrm{v}}$, then $w = \dfrac{m_{\mathrm{t}}}{m_{\mathrm{r}}}$
:::

**Rešitev:**

1. The mass of the solution, because the whole solution belongs in the denominator: $m_{\mathrm{r}} = 4.5\,\mathrm{g} + 495.5\,\mathrm{g} = 500\,\mathrm{g}$.
2. $w = \dfrac{4.5\,\mathrm{g}}{500\,\mathrm{g}} = 0.009$.
3. In per cent: $0.009 = 0.9\,\%$.
4. Answer: the solution contains $0.9\,\%$ salt, which is exactly physiological saline.

### Example 2: diluting a drink

An astronaut has $200\,\mathrm{g}$ of a concentrated electrolyte drink with $6\,\%$ salt. For drinking, it must contain $1.5\,\%$ salt. How much water does she have to add?

**Podatki:** $m_1 = 200\,\mathrm{g}$, $w_1 = 6\,\% = 0.06$, $w_2 = 1.5\,\% = 0.015$
**Iščemo:** the mass of the added water

:::formula
$w_1 \cdot m_1 = w_2 \cdot m_2$; the added water is $m_2 - m_1$
:::

**Rešitev:**

1. The mass of the salt, which does not change on dilution: $0.06 \cdot 200\,\mathrm{g} = 12\,\mathrm{g}$.
2. This salt must be $1.5\,\%$ of the new solution: $m_2 = \dfrac{12\,\mathrm{g}}{0.015} = 800\,\mathrm{g}$.
3. She has to add the difference: $800\,\mathrm{g} - 200\,\mathrm{g} = 600\,\mathrm{g}$.
4. Answer: she has to add $600\,\mathrm{g}$ of water. The fraction has become four times smaller, so there is four times as much solution.

### Example 3 (harder): brine for the laboratory

Researchers in a laboratory are imitating the salt water that might flow beneath the ice of an icy moon. They need $300\,\mathrm{g}$ of a solution with $10\,\%$ salt. On the shelf they have only a $25$% and a $5$% solution. How many grams of each do they have to mix?

**Podatki:** $w_1 = 25\,\%$, $w_2 = 5\,\%$, $w = 10\,\%$, $m_1 + m_2 = 300\,\mathrm{g}$
**Iščemo:** the masses $m_1$ and $m_2$

:::formula
The mixing cross: $m_1 : m_2 = (w - w_2) : (w_1 - w)$
:::

**Rešitev:**

1. Parts of the $25$% solution: $10 - 5 = 5$. Parts of the $5$% one: $25 - 10 = 15$.
2. The ratio is $5 : 15 = 1 : 3$, altogether $4$ parts.
3. One part is $\dfrac{300\,\mathrm{g}}{4} = 75\,\mathrm{g}$, so $m_1 = 75\,\mathrm{g}$ and $m_2 = 3 \cdot 75\,\mathrm{g} = 225\,\mathrm{g}$.
4. Check with the salt: $0.25 \cdot 75\,\mathrm{g} + 0.05 \cdot 225\,\mathrm{g} = 30\,\mathrm{g}$, and $0.1 \cdot 300\,\mathrm{g} = 30\,\mathrm{g}$. They match.
5. Answer: they have to mix $75\,\mathrm{g}$ of the $25$% and $225\,\mathrm{g}$ of the $5$% solution.

Without the cross: if $x$ is the mass of the $25$% solution, the equation $0.25x + 0.05\,(300 - x) = 30$ holds, which gives $x = 75$.

### Example 4: your turn – blue vitriol

Crystal growth in weightlessness has been tested on the station. For such an experiment you dissolve $25\,\mathrm{g}$ of blue vitriol $\mathrm{CuSO_4 \cdot 5H_2O}$ in $75\,\mathrm{g}$ of water. What is the mass fraction of copper(II) sulfate $\mathrm{CuSO_4}$? Use $A_r$: Cu $64$, S $32$, O $16$, H $1$.

**Podatki:** $m(\mathrm{CuSO_4 \cdot 5H_2O}) = 25\,\mathrm{g}$, $m_{\mathrm{v}} = 75\,\mathrm{g}$, $A_r$ as above
**Iščemo:** $w(\mathrm{CuSO_4})$

:::formula
$m(\mathrm{CuSO_4}) = m(\text{vitriol}) \cdot \dfrac{M(\mathrm{CuSO_4})}{M(\mathrm{CuSO_4 \cdot 5H_2O})}$, then $w = \dfrac{m_{\mathrm{t}}}{m_{\mathrm{r}}}$
:::

**Rešitev:**

1. $M(\mathrm{CuSO_4}) = 64 + 32 + 4 \cdot 16 = 160\,\mathrm{g/mol}$, $M(\mathrm{CuSO_4 \cdot 5H_2O}) = 160 + 5 \cdot 18 = 250\,\mathrm{g/mol}$.
2. Blue vitriol is a **hydrate**: in its crystal, five molecules of water are bound to each $\mathrm{CuSO_4}$ unit (water of crystallisation). In the solution this water joins the solvent. The solute is only $\mathrm{CuSO_4}$: $m_{\mathrm{t}} = 25\,\mathrm{g} \cdot \dfrac{160}{250} = 16\,\mathrm{g}$.
3. The mass of the solution is the sum of everything in the beaker: $25\,\mathrm{g} + 75\,\mathrm{g} = 100\,\mathrm{g}$.
4. Calculate $w$ yourself, then check:

:::premisli
What is $w(\mathrm{CuSO_4})$?
---
$w = \dfrac{16\,\mathrm{g}}{100\,\mathrm{g}} = 0.16 = 16\,\%$. Anyone who takes all $25\,\mathrm{g}$ of the vitriol as the solute gets the wrong answer $25\,\%$.
:::

## Pogoste napake

- **Dividing by the mass of the water.** $12\,\mathrm{g}$ of salt in $228\,\mathrm{g}$ of water is not $\dfrac{12}{228}$. The solution belongs in the denominator: $\dfrac{12}{240} = 5\,\%$. First add the solute and the solvent.
- **Averaging the percentages when mixing.** $100\,\mathrm{g}$ of a solution with $20\,\%$ and $300\,\mathrm{g}$ with $4\,\%$ do not give $12\,\%$. For different fractions, the average holds only if the masses are equal. Add the masses of the solute ($20\,\mathrm{g} + 12\,\mathrm{g}$) and divide by the total mass ($400\,\mathrm{g}$): $8\,\%$.
- **The final mass instead of the added water.** In dilution from $6\,\%$ to $1.5\,\%$, $800\,\mathrm{g}$ is the mass of the *final* solution. Only $600\,\mathrm{g}$ has to be added. Always read what the problem asks for.
- **A wrongly converted percentage.** $3.5\,\%$ is $0.035$, not $0.35$. Before multiplying, divide by $100$.
- **A hydrate as the solute.** With blue vitriol, the solute is not the whole crystal. The water of crystallisation becomes part of the solvent, so $w(\mathrm{CuSO_4})$ is smaller than it would be from the mass of the vitriol.

## Povzetek

- Mass fraction: $w = \dfrac{m_{\mathrm{t}}}{m_{\mathrm{r}}}$, where $m_{\mathrm{r}} = m_{\mathrm{t}} + m_{\mathrm{v}}$. No unit, often in per cent.
- Dilution and evaporation: the mass of the solute stays the same, $w_1 m_1 = w_2 m_2$. The added water is $m_2 - m_1$.
- Mixing: the masses of the solute and the masses of the solutions add up. The mixture has $w$ between the two initial ones; the average only for equal masses.
- The mixing cross: the ratio of the masses $m_1 : m_2 = (w - w_2) : (w_1 - w)$.
- Hydrate: the solute is only the anhydrous salt, the water of crystallisation goes to the solvent.

## Drugače: Korak za korakom s številkami

You can solve most problems with a table with three rows: solute, water, solution. Let us take $200\,\mathrm{g}$ of a solution with $6\,\%$, to which we add $600\,\mathrm{g}$ of water.

| | before | added | after |
|---|---|---|---|
| solute | $12\,\mathrm{g}$ | $0\,\mathrm{g}$ | $12\,\mathrm{g}$ |
| water | $188\,\mathrm{g}$ | $600\,\mathrm{g}$ | $788\,\mathrm{g}$ |
| solution | $200\,\mathrm{g}$ | $600\,\mathrm{g}$ | $800\,\mathrm{g}$ |

1. Fill in what you know. Solute before: $0.06 \cdot 200\,\mathrm{g} = 12\,\mathrm{g}$.
2. The “after” column is the sum of the first two.
3. Finally, divide in the “after” column: $\dfrac{12}{800} = 0.015 = 1.5\,\%$.

When mixing two solutions, the “added” column holds the second solution, which also brings its own solute. In evaporation, the added water is negative.

## Drugače: Kot zgodba

A lunar base, some time in the future. Maja, the cook, has $1000\,\mathrm{g}$ of soup with $2\,\%$ salt in the tank, that is, $20\,\mathrm{g}$ of salt. The crew complains that the soup is too salty.

Maja thinks: she cannot take the salt out, but she can add water. Those $20\,\mathrm{g}$ of salt stay in the soup whatever she does. If she wants $1\,\%$, then $20\,\mathrm{g}$ must be one hundredth of the soup, so $2000\,\mathrm{g}$ of soup. She adds $1000\,\mathrm{g}$ of water.

The next day the soup is too thin. Maja still has $500\,\mathrm{g}$ of thick soup with $4\,\%$ salt. She mixes the two: there is $20\,\mathrm{g} + 20\,\mathrm{g} = 40\,\mathrm{g}$ of salt in $2500\,\mathrm{g}$, which is $1.6\,\%$. Not $2.5\,\%$, as the average would give, because there is much more of the thin soup. Maja's rule: “Count the grams of salt, not the percentages.”

## Preveri se

? The bars show how much salt and water there is in a beaker. What is the mass fraction of the salt?
:::risba stolpci
opis: Two bars. Salt has 12 grams, water has 228 grams.
stolpec: salt | 12
stolpec: water | 228
os: mass in g
korak: 40
:::
- $5.3\,\%$
~ You divided by the mass of the water ($\frac{12}{228}$). The whole solution belongs in the denominator, $12 + 228 = 240\,\mathrm{g}$.
+ $5\,\%$
- $12\,\%$
~ $12$ is the mass of the salt in grams, not the fraction. You have to divide it by the mass of the solution.
> $m_{\mathrm{r}} = 12\,\mathrm{g} + 228\,\mathrm{g} = 240\,\mathrm{g}$, $w = \dfrac{12}{240} = 0.05 = 5\,\%$.

? Sea water contains approximately $3.5\,\%$ salt. All the water evaporates from $2\,\mathrm{kg}$ of sea water. Estimate how many grams of salt are left.
= 70 g | 5
~ 700 | You took the percentage as $0.35$. $3.5\,\%$ is $0.035$.
~ 35 | You calculated with $1\,\mathrm{kg}$. There is $2\,\mathrm{kg} = 2000\,\mathrm{g}$ of water.
> $2000\,\mathrm{g} \cdot 0.035 = 70\,\mathrm{g}$ of salt.

? Why can you not get a $40$% solution by mixing a $10$% and a $30$% solution?
- Because mass fractions add up in mixing, but you would get $10\,\% + 30\,\% = 40\,\%$ only for equal masses.
~ Fractions do not add up. The masses of the solute and the masses of the solutions add up.
+ Because the weaker solution always dilutes the stronger one a little, the fraction of the mixture is between $10\,\%$ and $30\,\%$.
- Because some of the solute comes out of the solution on mixing.
~ No solute is lost on mixing. Its mass is the sum of the two.
> For different fractions, $w = \dfrac{w_1 m_1 + w_2 m_2}{m_1 + m_2}$ is always between $w_1$ and $w_2$, closer to the one with the larger mass.

? How many grams of water do you have to evaporate from $300\,\mathrm{g}$ of a solution with $4\,\%$ to get a solution with $10\,\%$?
= 180 g | 1
~ 120 | This is the mass of the final solution. You have to evaporate the difference $300 - 120$.
~ 750 | You swapped the fractions. In evaporation the mass of the solution decreases, it does not increase.
~ 450 | You swapped the fractions ($300 \cdot \frac{10}{4} = 750$) and subtracted $300$. In evaporation there cannot be more solution than before.
> There is $0.04 \cdot 300\,\mathrm{g} = 12\,\mathrm{g}$ of solute. This should be $10\,\%$: $m_2 = 120\,\mathrm{g}$. $300\,\mathrm{g} - 120\,\mathrm{g} = 180\,\mathrm{g}$ evaporates.

? In a greenhouse at a Mars base, $100\,\mathrm{g}$ of a nutrient solution with $20\,\%$ fertiliser is mixed with $300\,\mathrm{g}$ of a solution with $4\,\%$ fertiliser. What is the mass fraction of fertiliser in the mixture?
- $12\,\%$
~ This is the average $\frac{20 + 4}{2}$. It holds only for equal masses, and here there is three times as much of the second solution.
+ $8\,\%$
- $24\,\%$
~ You do not add fractions. Add the masses of the fertiliser and divide them by the total mass.
- $6\,\%$
~ From the second solution you took only $4\,\mathrm{g}$ of fertiliser, as if there were $100\,\mathrm{g}$ of it. In $300\,\mathrm{g}$ there is $12\,\mathrm{g}$, so $32\,\mathrm{g}$ altogether.
> There is $20\,\mathrm{g} + 12\,\mathrm{g} = 32\,\mathrm{g}$ of fertiliser in $400\,\mathrm{g}$, $w = \dfrac{32}{400} = 8\,\%$.

<<RACUN
vrednost: 5/100 | 0.05
vrednost: 10/200 | 0.05
vrednost: 10/100 | 0.1
vrednost: 5/200 | 0.025
vrednost: (10+30)/200 | 0.2
vrednost: 4.5/(4.5+495.5) | 0.009
vrednost: 0.06*200 | 12
vrednost: 12/0.015 | 800
vrednost: 800-200 | 600
resi: 0.25*x+0.05*(300-x)=30 | x | 75
vrednost: 0.25*75+0.05*225 | 0.1*300
molska: CuSO4 | 160
vrednost: 160+5*18 | 250
vrednost: 25*160/250 | 16
vrednost: 16/(25+75) | 0.16
vrednost: 12/(12+228) | 0.05
vrednost: 2000*0.035 | 70
vrednost: 300-0.04*300/0.1 | 180
vrednost: (0.2*100+0.04*300)/400 | 0.08
vrednost: (20+20)/2500 | 0.016
>>

:::simboli
m_{\mathrm{r}} | mass of the solution | m_{\mathrm{r}} = m_{\mathrm{t}} + m_{\mathrm{v}} | g
m_{\mathrm{t}} | mass of the solute | m_{\mathrm{t}} = w \cdot m_{\mathrm{r}} | g
m_{\mathrm{v}} | mass of the water (solvent) | | g
w | mass fraction of the solute | w = \frac{m_{\mathrm{t}}}{m_{\mathrm{r}}} | – | often in per cent
w_1, w_2 | mass fraction of the first and second solution (before and after dilution) | | – |
m_1, m_2 | mass of the first and second solution (before and after dilution) | | g |
m | mass of a substance (for the hydrate) | | g |
M | molar mass | | g/mol |
:::
