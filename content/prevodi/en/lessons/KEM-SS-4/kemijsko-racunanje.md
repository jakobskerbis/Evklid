---
izvirnik: 8edb67a580eb
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Blow up two identical balloons, each with $5\,\mathrm{L}$ of gas at room temperature. Put helium into the first and sulfur hexafluoride, $\mathrm{SF_6}$, into the second. The gas in the second is about $36$ times heavier, so this balloon drops to the floor like a stone. And yet both contain **exactly the same number of molecules**.

Does that sound wrong? Musicians and sound engineers know these two gases too. If you breathe in a little helium, you talk like a cartoon character, while with $\mathrm{SF_6}$ you get a deep, muffled voice. The vocal cords vibrate the same way, but the timbre of the voice changes: sound travels almost three times faster in helium than in air, so the resonances in the mouth and throat shift upwards. (Do not try it yourself: a gas in your lungs instead of air is dangerous.)

The balloon paradox is resolved by a single idea on which all chemical calculation rests: **chemistry counts particles, not grams and not litres.** In the Matura exam, calculation problems are mixed. Mass, volume of a gas, concentration of a solution and a reaction equation turn up in the same problem. If you can convert every quantity into an amount of substance and back, you can solve them all.

## Razlaga

**1. The first temptation: a mass fraction is a fraction of atoms.** Cymbals are made of bronze, an alloy of copper and tin. Typical cymbal bronze contains $20\,\%$ tin by mass. It is tempting to conclude that every fifth atom is then a tin atom.

Let us check. $100\,\mathrm{g}$ of bronze contains $80\,\mathrm{g}$ of copper and $20\,\mathrm{g}$ of tin. The **amount of substance** $n$ tells you how many particles there are in the sample (in moles), and the **molar mass** $M$ tells you how many grams one mole weighs:

$$n = \frac{m}{M}$$

$n(\mathrm{Cu}) = \dfrac{80\,\mathrm{g}}{63.55\,\mathrm{g/mol}} \approx 1.26\,\mathrm{mol}$, $n(\mathrm{Sn}) = \dfrac{20\,\mathrm{g}}{118.71\,\mathrm{g/mol}} \approx 0.168\,\mathrm{mol}$.

So tin atoms make up only about $12\,\%$, one in every eight to nine atoms. A tin atom is almost twice as heavy as a copper atom, so $20\,\%$ of the mass means less than $20\,\%$ of the particles. A mass fraction and a fraction of particles are two different things.

:::premisli
What if, instead of tin, $20\,\%$ by mass of aluminium ($M = 26.98\,\mathrm{g/mol}$) went into the alloy? Would the fraction of aluminium atoms be larger or smaller than $20\,\%$? Predict before you calculate.
---
Larger. An aluminium atom is lighter than a copper atom, so $20\,\mathrm{g}$ of aluminium contains $0.741\,\mathrm{mol}$ of atoms, which is about $37\,\%$ of all the atoms in the alloy. The lighter the atom, the more of them there are in the same number of grams.
:::

**2. The second temptation: heavier gas, more particles.** For gases the opposite of intuition holds. Gas molecules are far apart, so the volume is determined by their number, not by their size or mass. The relationship is described by the **ideal gas equation**:

$$p \cdot V = n \cdot R \cdot T$$

Here $p$ is the pressure, $V$ the volume, $T$ the temperature in kelvins and $R = 8.314\,\mathrm{J/(mol\,K)}$ the **molar gas constant**. Because $1\,\mathrm{J} = 1\,\mathrm{kPa \cdot L}$, you can write the pressure in kPa and the volume in litres. At the same $p$, $V$ and $T$, $n$ is the same for every gas. That is why the balloons from the introduction have the same number of molecules, while their masses differ as much as the molar masses do: $146.06$ against $4.003\,\mathrm{g/mol}$.

:::premisli
The balloons have the same number of molecules. Which contains more **atoms**, and how many times more?
---
The balloon with $\mathrm{SF_6}$, seven times more. Helium is monatomic, while each $\mathrm{SF_6}$ molecule has one sulfur atom and six fluorine atoms.
:::

**3. The bridge across the amount of substance.** Every quantity in a problem is converted into an amount of substance, and every result is calculated from it:

| What you have | Conversion to $n$ | Units |
|---|---|---|
| mass of a substance | $n = \dfrac{m}{M}$ | g, g/mol |
| gas | $n = \dfrac{pV}{RT}$ | kPa, L, K |
| solution | $n = c \cdot V$ | mol/L, L |
| number of particles | $n = \dfrac{N}{N_\mathrm{A}}$ | $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$ |

Here $c$ is the **amount concentration**: the amount of solute in a litre of solution.

**4. The third temptation: coefficients are grams.** In the reaction $\mathrm{Zn} + 2\,\mathrm{HCl} \rightarrow \mathrm{ZnCl_2} + \mathrm{H_2}$, for $3.27\,\mathrm{g}$ of zinc you do **not** need twice as many grams of acid, $6.54\,\mathrm{g}$. The coefficients give the mole ratio. There is $\dfrac{3.27}{65.38} \approx 0.0500\,\mathrm{mol}$ of zinc, which uses up $0.100\,\mathrm{mol}$ of $\mathrm{HCl}$ ($M = 36.46\,\mathrm{g/mol}$), and that is $3.65\,\mathrm{g}$. Between the substances in an equation you always move in moles.

**5. Which one runs out first.** If both reactants are given, one is used up sooner and some of the other is left. The first is called the **limiting reactant**, the second the **reactant in excess**. You calculate the product only from the limiting one. Which one that is depends not on the smaller mass and not on the smaller number of moles, but on a comparison with the ratio of the coefficients.

In the simulation below (Simulation collection: chemical calculations) open “Stoichiometry” and add only one reactant. Notice that after a certain point no more product forms: at that moment the other reactant has become the limiting one.

## Rešeni primeri

### Example 1 (easier): a solution for cleaning a trumpet

A brass trumpet tarnishes. A musician cleans it with a solution of citric acid. They want to prepare $500\,\mathrm{mL}$ of a solution with a concentration of $0.200\,\mathrm{mol/L}$. How many grams of citric acid, $\mathrm{C_6H_8O_7}$, must they weigh out?

**Podatki:** $V = 500\,\mathrm{mL}$, $c = 0.200\,\mathrm{mol/L}$, $M(\mathrm{C_6H_8O_7}) = 192.12\,\mathrm{g/mol}$
**Iščemo:** the mass $m$ of citric acid

:::formula
$n = c \cdot V$, then $m = n \cdot M$
:::

**Rešitev:**

1. We convert the volume to litres because the concentration is in mol/L: $500\,\mathrm{mL} = 0.500\,\mathrm{L}$.
2. Amount of acid: $n = 0.200 \cdot 0.500 = 0.100\,\mathrm{mol}$.
3. Mass: $m = 0.100 \cdot 192.12 \approx 19.2\,\mathrm{g}$.
4. Answer: they must weigh out $19.2\,\mathrm{g}$ of citric acid and dissolve it in water, making it up to $500\,\mathrm{mL}$.

### Example 2: two balloons for a concert

For a performance they prepare a balloon with $5.00\,\mathrm{L}$ of helium and an identical balloon with $\mathrm{SF_6}$, both at $20\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$. What is the mass of the gas in each balloon?

**Podatki:** $V = 5.00\,\mathrm{L}$, $t = 20\,\mathrm{°C}$, $p = 101.3\,\mathrm{kPa}$, $M(\mathrm{He}) = 4.003\,\mathrm{g/mol}$, $M(\mathrm{SF_6}) = 146.1\,\mathrm{g/mol}$, $R = 8.314\,\mathrm{kPa\,L/(mol\,K)}$
**Iščemo:** the mass of helium and the mass of $\mathrm{SF_6}$

:::formula
$n = \dfrac{p \cdot V}{R \cdot T}$, then $m = n \cdot M$
:::

**Rešitev:**

1. We convert the temperature to kelvins, because the gas equation requires absolute temperature: $T = 20 + 273 = 293\,\mathrm{K}$.
2. The amount is the same for both gases, since $p$, $V$ and $T$ are equal:

$$n = \frac{101.3 \cdot 5.00}{8.314 \cdot 293} \approx 0.208\,\mathrm{mol}$$

3. Mass of helium: $m = 0.208 \cdot 4.003 \approx 0.833\,\mathrm{g}$.
4. Mass of $\mathrm{SF_6}$: $m = 0.208 \cdot 146.1 \approx 30.4\,\mathrm{g}$.
5. Answer: the balloons contain $0.833\,\mathrm{g}$ of helium and $30.4\,\mathrm{g}$ of $\mathrm{SF_6}$. Both have the same number of molecules, while the masses are in the ratio of the molar masses, about $36 : 1$.

### Example 3 (harder): which one runs out first

We put a piece of zinc with a mass of $3.27\,\mathrm{g}$ into $40\,\mathrm{mL}$ of hydrochloric acid with a concentration of $2.0\,\mathrm{mol/L}$. How many litres of hydrogen form at $25\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$? Reaction: $\mathrm{Zn} + 2\,\mathrm{HCl} \rightarrow \mathrm{ZnCl_2} + \mathrm{H_2}$.

**Podatki:** $m(\mathrm{Zn}) = 3.27\,\mathrm{g}$, $M(\mathrm{Zn}) = 65.38\,\mathrm{g/mol}$, $V(\mathrm{HCl}) = 40\,\mathrm{mL}$, $c(\mathrm{HCl}) = 2.0\,\mathrm{mol/L}$, $t = 25\,\mathrm{°C}$, $p = 101.3\,\mathrm{kPa}$, $R = 8.314\,\mathrm{kPa\,L/(mol\,K)}$
**Iščemo:** the volume of hydrogen $V(\mathrm{H_2})$

:::formula
$n(\mathrm{Zn}) = \dfrac{m}{M}$, $n(\mathrm{HCl}) = c \cdot V$; ratio $n(\mathrm{Zn}) : n(\mathrm{HCl}) = 1 : 2$; $V(\mathrm{H_2}) = \dfrac{n \cdot R \cdot T}{p}$
:::

**Rešitev:**

1. Amount of zinc: $n(\mathrm{Zn}) = \dfrac{3.27}{65.38} \approx 0.0500\,\mathrm{mol}$.
2. Amount of acid: $n(\mathrm{HCl}) = 2.0 \cdot 0.040 = 0.080\,\mathrm{mol}$.
3. For all the zinc we would need twice as much acid: $2 \cdot 0.0500 = 0.100\,\mathrm{mol}$. We have only $0.080\,\mathrm{mol}$, so the acid is used up first and is the limiting reactant, even though there are more moles of acid than of zinc.
4. From the limiting reactant: $2$ moles of $\mathrm{HCl}$ give $1$ mole of hydrogen, so $n(\mathrm{H_2}) = \dfrac{0.080}{2} = 0.040\,\mathrm{mol}$.
5. Volume at $T = 298\,\mathrm{K}$:

$$V = \frac{0.040 \cdot 8.314 \cdot 298}{101.3} \approx 0.978\,\mathrm{L}$$

6. Answer: about $0.98\,\mathrm{L}$ of hydrogen forms; some of the zinc is left undissolved.

### Example 4: your turn

Violinists rub their bow with rosin, which is mostly abietic acid, $\mathrm{C_{20}H_{30}O_2}$. How many grams of $\mathrm{CO_2}$ form when $0.605\,\mathrm{g}$ of this acid burns completely?

**Podatki:** $m = 0.605\,\mathrm{g}$, $M(\mathrm{C_{20}H_{30}O_2}) = 302.4\,\mathrm{g/mol}$, $M(\mathrm{CO_2}) = 44.01\,\mathrm{g/mol}$
**Iščemo:** the mass of $\mathrm{CO_2}$

:::formula
$n = \dfrac{m}{M}$; each C atom gives one $\mathrm{CO_2}$ molecule; $m = n \cdot M$
:::

**Rešitev:**

1. Amount of acid: $n = \dfrac{0.605}{302.4} \approx 0.00200\,\mathrm{mol}$.
2. The molecule has $20$ carbon atoms, so $n(\mathrm{CO_2}) = 20 \cdot n$.
3. Calculate $n(\mathrm{CO_2})$ and the mass yourself. Before you calculate, predict: will the mass of $\mathrm{CO_2}$ be larger or smaller than the mass of the acid burned?

:::premisli
How many grams of $\mathrm{CO_2}$ form, and why is its mass greater than that of the acid burned?
---
$n(\mathrm{CO_2}) = 20 \cdot 0.00200\,\mathrm{mol} = 0.0400\,\mathrm{mol}$, $m = 0.0400\,\mathrm{mol} \cdot 44.01\,\mathrm{g/mol} \approx 1.76\,\mathrm{g}$. The mass formed is almost three times that of the acid burned, because the carbon bonds with oxygen from the air.
:::

## Pogoste napake

- **Coefficients as grams.** “Two HCl for one Zn, so twice as many grams of acid.” Coefficients count particles, and particles have different masses. Correct: convert the mass to moles, use the ratio of the coefficients, convert the result back to grams.
- **A mass fraction is a fraction of atoms.** “In bronze with $20\,\%$ tin every fifth atom is a tin atom.” For the same mass, there are fewer of the heavier atoms. For the fraction of particles, first calculate the amounts.
- **Celsius in the gas equation.** If you put in $20$ instead of $293\,\mathrm{K}$, you get an amount almost $15$ times too large. The temperature in the equation is absolute: $T = t + 273$.
- **The limiting one is the one with fewer moles.** In Example 3 there are more moles of acid than of zinc, and yet the acid is used up first. Compare the amounts divided by the coefficients, not the bare amounts or masses.
- **Millilitres in $c = \dfrac{n}{V}$.** The volume must be in litres, otherwise the concentration is $1000$ times too small.

## Povzetek

- Chemical calculations always go through the amount of substance: $n = \dfrac{m}{M}$, $n = c \cdot V$, $n = \dfrac{pV}{RT}$, $n = \dfrac{N}{N_\mathrm{A}}$.
- The coefficients in an equation give the ratio of amounts, never of masses or of volumes of solutions.
- At the same $p$, $V$ and $T$ all gases contain the same number of molecules, whatever their mass.
- A mass fraction is not a fraction of particles; for the fraction of atoms calculate the amounts.
- Calculate the product from the limiting reactant: the one that runs out first in terms of the coefficients.
- Units: $T$ in kelvins, $V$ in litres (with kPa and mol/L), mass in grams.

## Drugače: Kot zgodba

A band goes on tour through three countries. Each has its own currency: in the first you pay with grams, in the second with litres of gas, in the third with millilitres of solution. There is no direct exchange between them. The only exchange office that accepts everything is the central bank, with the currency **mole**.

The drummer has $3.27\,\mathrm{g}$ of zinc in their pocket. At the bank they get $0.0500\,\mathrm{mol}$. The recipe of the reaction is like an exchange rate between the performers: one zinc asks for two acids and gives back one hydrogen. At the end the drummer changes the moles back into litres of hydrogen, because the second country pays in litres of gas.

Anyone who tries to change grams directly into litres is turned away at the border. The way always goes through the bank.

## Drugače: Korak za korakom s številkami

A new example: $1.2\,\mathrm{g}$ of magnesium ($M = 24.31\,\mathrm{g/mol}$) in $50\,\mathrm{mL}$ of $\mathrm{HCl}$ acid with $c = 1.0\,\mathrm{mol/L}$; reaction $\mathrm{Mg} + 2\,\mathrm{HCl} \rightarrow \mathrm{MgCl_2} + \mathrm{H_2}$, conditions $25\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$.

1. **Everything into moles.** $n(\mathrm{Mg}) = \dfrac{1.2}{24.31} \approx 0.0494\,\mathrm{mol}$; $n(\mathrm{HCl}) = 1.0 \cdot 0.050 = 0.050\,\mathrm{mol}$.
2. **Divide by the coefficients.** For magnesium $\dfrac{0.0494}{1} = 0.0494$, for the acid $\dfrac{0.050}{2} = 0.025$. The acid has the smaller quotient, so it is the limiting reactant.
3. **Carry over to the product.** $n(\mathrm{H_2}) = 0.025\,\mathrm{mol}$.
4. **From moles to the unit you want.** $V = \dfrac{0.025 \cdot 8.314 \cdot 298}{101.3} \approx 0.61\,\mathrm{L}$.
5. **Check that it makes sense.** One mole of gas at room conditions takes up about $24\,\mathrm{L}$ (this follows from $pV = nRT$ for $n = 1\,\mathrm{mol}$); a quarter of a tenth of a mole is just over $0.6\,\mathrm{L}$. It fits.

## Preveri se

? In the problem with zinc and hydrochloric acid, the acid is the **limiting reactant**. What does this mean?
- There is less acid than zinc by mass.
~ Mass does not decide: what decides is the amount in relation to the coefficients in the equation.
- There are fewer moles of acid than of zinc.
~ In Example 3 there are more moles of acid than of zinc, yet it runs out sooner, because one zinc needs twice the amount of acid.
+ The acid is used up first, so we calculate the amount of product from its amount.
- The acid is the reactant that is left after the reaction.
~ The reactant that is left is in excess. The limiting one is used up completely.
> The limiting reactant runs out first in terms of the ratio of the coefficients; the product forms only while there is some of it left.

? You have $10\,\mathrm{g}$ each of helium, oxygen $\mathrm{O_2}$ and $\mathrm{SF_6}$. Order the samples by the number of molecules from the most to the fewest.
- $\mathrm{SF_6}$, $\mathrm{O_2}$, $\mathrm{He}$
~ A heavier molecule does not mean more molecules. For the same mass there are fewer heavy molecules.
- They all have the same number of molecules.
~ Gases have the same number of molecules at equal volume, pressure and temperature, not at equal mass.
+ $\mathrm{He}$, $\mathrm{O_2}$, $\mathrm{SF_6}$
> $n = \dfrac{m}{M}$: for the same mass, the substance with the smallest molar mass has the most moles: $2.50\,\mathrm{mol}$ of helium, $0.313\,\mathrm{mol}$ of oxygen, $0.0685\,\mathrm{mol}$ of $\mathrm{SF_6}$.

? We take a closed balloon of helium from a hall ($20\,\mathrm{°C}$) out into the cold ($-10\,\mathrm{°C}$); the pressure stays the same. What happens?
- The amount of helium decreases, because the gas contracts in the cold.
~ The balloon is closed, so the particles cannot go anywhere. It is the volume that changes, not the amount.
- The volume falls to half or less, because the temperature drops from $20$ to $-10$ degrees.
~ That is calculating with degrees Celsius. In kelvins the temperature falls only from $293$ to $263\,\mathrm{K}$, by about a tenth.
+ The amount stays the same, and the volume decreases by about $10\,\%$.
- Nothing changes, since the same gas is still in the balloon.
~ According to the gas equation, at constant $n$ and $p$ the volume is proportional to the temperature in kelvins.
> At constant $n$ and $p$ we have $V \propto T$: $\dfrac{263}{293} \approx 0.898$, so a balloon of $5.0\,\mathrm{L}$ shrinks to about $4.5\,\mathrm{L}$.

? $4.0\,\mathrm{g}$ of $\mathrm{NaOH}$ ($M = 40.00\,\mathrm{g/mol}$) is dissolved in $250\,\mathrm{mL}$ of solution. What is the amount concentration?
- $16\,\mathrm{mol/L}$
~ This is $\dfrac{4.0\,\mathrm{g}}{0.25\,\mathrm{L}}$, mass instead of amount. First calculate $n = \dfrac{m}{M}$.
- $0.0004\,\mathrm{mol/L}$
~ The volume was left in millilitres. Put in $0.250\,\mathrm{L}$.
+ $0.40\,\mathrm{mol/L}$
- $0.10\,\mathrm{mol/L}$
~ That is the amount $n$ in moles, not the concentration. You still have to divide it by the volume.
> $n = \dfrac{4.0}{40.00} = 0.10\,\mathrm{mol}$, $c = \dfrac{0.10\,\mathrm{mol}}{0.250\,\mathrm{L}} = 0.40\,\mathrm{mol/L}$.

? We mix $4.0\,\mathrm{g}$ of hydrogen and $16\,\mathrm{g}$ of oxygen, which react according to the equation $2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$. How many grams of water form?
- $20\,\mathrm{g}$
~ Mass is conserved only for the substances that react. Hydrogen is in excess and some of it is left.
- $36\,\mathrm{g}$
~ You get this if you calculate from hydrogen. For $1.98\,\mathrm{mol}$ of hydrogen we would need $0.99\,\mathrm{mol}$ of oxygen, but we have only $0.50\,\mathrm{mol}$.
+ $18\,\mathrm{g}$
- $9.0\,\mathrm{g}$
~ You get this if you take $n(\mathrm{H_2O}) = n(\mathrm{O_2})$. According to the equation one mole of oxygen gives two moles of water.
> $n(\mathrm{O_2}) = \dfrac{16}{32.00} = 0.50\,\mathrm{mol}$ is the limiting reactant; $n(\mathrm{H_2O}) = 2 \cdot 0.50 = 1.0\,\mathrm{mol}$, $m = 1.0 \cdot 18.02 \approx 18\,\mathrm{g}$.

? What is the mass of $2.00\,\mathrm{L}$ of carbon dioxide ($M = 44.01\,\mathrm{g/mol}$) at $25\,\mathrm{°C}$ and $101.3\,\mathrm{kPa}$? ($R = 8.314\,\mathrm{kPa\,L/(mol\,K)}$) Enter the result to a hundredth of a gram.
= 3.60 g | 0.02
~ 42.9 | The temperature must be in kelvins: $T = 25 + 273 = 298\,\mathrm{K}$.
~ 0.082 | That is the amount in moles. Multiply it by the molar mass as well.
> $n = \dfrac{pV}{RT} = \dfrac{101.3 \cdot 2.00}{8.314 \cdot 298}\,\mathrm{mol} \approx 0.0818\,\mathrm{mol}$, $m = 0.0818\,\mathrm{mol} \cdot 44.01\,\mathrm{g/mol} \approx 3.60\,\mathrm{g}$.

? How many millilitres of hydrochloric acid with a concentration of $0.50\,\mathrm{mol/L}$ do you need to dissolve $1.31\,\mathrm{g}$ of zinc ($M = 65.38\,\mathrm{g/mol}$) completely? $\mathrm{Zn + 2\,HCl \rightarrow ZnCl_2 + H_2}$
= 80 mL | 1
~ 40 | You forgot the coefficient $2$: one mole of zinc uses up two moles of $\mathrm{HCl}$.
~ 0.08 | That is the volume in litres. Convert it to millilitres.
> $n(\mathrm{Zn}) = \dfrac{1.31}{65.38}\,\mathrm{mol} \approx 0.0200\,\mathrm{mol}$, $n(\mathrm{HCl}) \approx 0.0400\,\mathrm{mol}$, $V = \dfrac{0.0400\,\mathrm{mol}}{0.50\,\mathrm{mol/L}} = 0.080\,\mathrm{L} = 80\,\mathrm{mL}$.

:::simboli
n | amount of substance | n = \dfrac{m}{M} | mol | number of particles expressed in moles
m | mass | m = n \cdot M | g
M | molar mass | M = \dfrac{m}{n} | g/mol
V | volume (of a gas or solution) | | L | for $c$ and gases in litres
c | amount concentration | c = \dfrac{n}{V} | mol/L
p | pressure | | kPa
R | molar gas constant | | J/(mol\,K) | $8.314$; the same as kPa·L/(mol·K)
T | temperature (absolute) | T = t + 273 | K
t | temperature in degrees Celsius | | °C
N | number of particles | N = n \cdot N_\mathrm{A} | –
N_\mathrm{A} | Avogadro constant | | mol^{-1} | $6.022 \cdot 10^{23}$
:::
