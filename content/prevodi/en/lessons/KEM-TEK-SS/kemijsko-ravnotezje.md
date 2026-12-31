---
izvirnik: 134d3a8d2ee0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You open a bottle of sparkling water and it hisses. While it was closed, there was not a single bubble in it.

A mountaineer reaches the summit of Triglav and breathes faster than in the valley. Their blood carries less oxygen, even though it has just as much haemoglobin.

At first sight these have nothing in common. In fact both are about the same thing: a process that runs in both directions at once, $\mathrm{CO_2(g) \rightleftharpoons CO_2(dissolved)}$ in the bottle and $\mathrm{Hb + O_2 \rightleftharpoons HbO_2}$ in the blood. When the pressure of the gas above the liquid or in the lungs drops, the composition of the mixture shifts so that less gas remains in the liquid: bubbles form in the bottle, and there is less $\mathrm{HbO_2}$ in the blood. This is a shift of **chemical equilibrium**.

With it you will be able to predict which way a reaction shifts, and calculate the composition of the mixture at the end. For example, what fraction of haemoglobin is taken up by carbon monoxide in a closed garage.

## Razlaga

**1. What the graph shows.** We put hydrogen and iodine vapour into a closed vessel at $430\,\mathrm{°C}$, each with a concentration of $1.00\,\mathrm{mol/L}$. Hydrogen iodide forms: $\mathrm{H_2(g) + I_2(g) \rightleftharpoons 2\,HI(g)}$. We measure the concentrations:

:::risba graf
opis: Concentrations as a function of time. The concentration of H₂ and I₂ falls from 1.00 mol/L and settles at 0.21 mol/L. The concentration of HI rises from 0 and settles at 1.57 mol/L. From the vertical dashed line at time 3 onwards both curves are horizontal.
x: 0 .. 5 | 1 | time
y: 0 .. 1,8 | 0,2 | c in mol/L
f: 0.2135 + 0.7865*exp(-1.5*x) | modra
f: 1.573*(1 - exp(-1.5*x)) | oranžna črtkano
črta: 3; 0 -> 3; 1,8 | siva črtkano
napis: 4; 0,21 | H_2 and I_2 | nad | modra
napis: 4; 1,57 | HI | pod | oranžna
napis: 3; 1,75 | equilibrium | desno
podnapis: At first the concentrations change quickly, then they stop changing.
:::

What matters is what the graph does not show. When the curves are horizontal, the reaction is not finished. HI molecules are still forming, but they are breaking down again just as fast. **Chemical equilibrium** is the state in which the rates of the reaction in both directions are equal, so the concentrations do not change. The equilibrium is **dynamic**.

:::premisli
Suppose we injected a little $\mathrm{I_2}$ containing a radioactive isotope of iodine into the equilibrium mixture. Would it after some time also appear in the HI molecules? Why?
---
Yes. Because the reaction runs forwards and backwards at equilibrium too, the labelled iodine is built into HI, even though the overall concentrations do not change. Experiments like this proved that equilibrium is dynamic.
:::

**2. What the table shows.** We repeat the same experiment with three different starting mixtures; the concentrations are in mol/L. In experiment A we put in $1.00$ $\mathrm{H_2}$ and $1.00$ $\mathrm{I_2}$, in experiment B $1.00$ $\mathrm{H_2}$ and $0.50$ $\mathrm{I_2}$, in experiment C only $1.00$ HI. The equilibrium mixture is written in the order $[\mathrm{H_2}]$; $[\mathrm{I_2}]$; $[\mathrm{HI}]$. The first quotient is $\frac{[\mathrm{HI}]}{[\mathrm{H_2}][\mathrm{I_2}]}$, the second $\frac{[\mathrm{HI}]^2}{[\mathrm{H_2}][\mathrm{I_2}]}$.

| Experiment | Equilibrium mixture | 1st quotient | 2nd quotient |
|---|---|---|---|
| A | $0.2135$; $0.2135$; $1.573$ | $35$ | $54$ |
| B | $0.531$; $0.0306$; $0.939$ | $58$ | $54$ |
| C | $0.107$; $0.107$; $0.787$ | $69$ | $54$ |

The equilibrium mixtures are very different from one another. The first quotient varies. But when we square $[\mathrm{HI}]$, because its coefficient in the equation is 2, we always get the same number. In experiment C we even started with the product alone and still arrived at the same ratio.

**3. The equilibrium constant.** For a general reaction $a\,\mathrm{A} + b\,\mathrm{B} \rightleftharpoons c\,\mathrm{C} + d\,\mathrm{D}$ the **equilibrium constant** is

$$K = \frac{[\mathrm{C}]^c\,[\mathrm{D}]^d}{[\mathrm{A}]^a\,[\mathrm{B}]^b}$$

Square brackets mean equilibrium concentrations in mol/L, and the powers are the coefficients from the equation. For HI at $430\,\mathrm{°C}$ we have $K = 54.3$. A few rules:

- $K$ depends only on temperature, not on the starting mixture.
- We do not write solids, or water as the solvent, in the expression, because their “concentration” practically does not change.
- A large $K$ (for example $10^5$) means that at equilibrium there is almost only product; a small one ($10^{-5}$) means that the reaction barely proceeds.
- The reversed equation has the constant $\frac{1}{K}$, the doubled one $K^2$. When equations are added, the constants are multiplied. Remember thermochemistry: there we added $\Delta H$, here we multiply the constants.

**4. Which way the reaction will go.** The same expression, calculated with the current concentrations, is called the **reaction quotient** $Q$ (do not confuse it with the heat $Q$ from thermochemistry). Comparing it with $K$ gives the direction:

:::risba premica
opis: A number line from 0 to 120 for a reaction with K = 54. The arrow from Q = 10 points right towards K: the reaction runs towards the products. The arrow from Q = 110 points left towards K: the reaction runs towards the reactants.
od: 0
do: 120
korak: 10
oznake: 20
točka: 54 | K | polno
skok: 10 -> 54 | Q less than K: to the right
skok: 110 -> 54 | Q greater than K: to the left
:::

The reaction always runs so that $Q$ approaches $K$. When $Q = K$, the mixture is at equilibrium.

:::premisli
We add some more HI to an equilibrium mixture of $\mathrm{H_2}$, $\mathrm{I_2}$ and HI. What happens to $Q$ and in which direction will the reaction run?
---
The numerator increases, so $Q > K$. The reaction runs to the left: some of the HI breaks down until $Q$ is $54.3$ again. The constant has not changed, only the composition has.
:::

**5. Le Chatelier's principle.** If we disturb an equilibrium, the mixture shifts so as to partly cancel the disturbance. What this means in practice:

- **You add a reactant or remove a product:** shift to the right, $K$ stays the same.
- **You reduce the volume (higher pressure):** shift to the side with fewer gas molecules, $K$ stays the same.
- **You heat it:** shift in the direction of the endothermic reaction, $K$ changes.
- **You add a catalyst:** no shift, equilibrium is just reached sooner.

Your body uses this principle every moment. In the lungs the partial pressure of oxygen is high, so $\mathrm{Hb + O_2 \rightleftharpoons HbO_2}$ shifts to the right and the blood becomes saturated with oxygen. In the tissues oxygen is scarce, so the equilibrium shifts to the left and $\mathrm{HbO_2}$ releases its oxygen. On Triglav the partial pressure of oxygen is lower already in the lungs, so there is less $\mathrm{HbO_2}$.

With temperature, thermochemistry helps. If the reaction to the right is exothermic, the one to the left is endothermic, so heating shifts the equilibrium to the left and $K$ decreases.

In the simulation below, “Equilibrium and Le Chatelier's principle”, reduce the volume of the vessel. Notice that the mixture shifts towards $\mathrm{N_2O_4}$, because two molecules of $\mathrm{NO_2}$ form one molecule of $\mathrm{N_2O_4}$.

**6. Calculating the composition.** We use the initial – change – equilibrium table that you know from stoichiometry. The difference is in the last row: the reactant is not used up completely. We write the change with an unknown $x$ in the ratio of the coefficients, substitute the equilibrium values into the expression for $K$ and solve the equation for $x$.

## Rešeni primeri

### Example 1 (easier): a step of glycolysis

In cells glucose-6-phosphate (G6P) is converted into fructose-6-phosphate (F6P): $\mathrm{G6P \rightleftharpoons F6P}$. In a test tube with the enzyme at $37\,\mathrm{°C}$, the equilibrium values are $[\mathrm{G6P}] = 2.0\,\mathrm{mmol/L}$ and $[\mathrm{F6P}] = 0.84\,\mathrm{mmol/L}$. Calculate $K$. In a working muscle cell, $[\mathrm{G6P}] = 1.0\,\mathrm{mmol/L}$ and $[\mathrm{F6P}] = 0.10\,\mathrm{mmol/L}$ are measured. In which direction does the reaction run in the cell?

**Podatki:** at equilibrium $[\mathrm{G6P}] = 2.0\,\mathrm{mmol/L}$, $[\mathrm{F6P}] = 0.84\,\mathrm{mmol/L}$; in the cell $[\mathrm{G6P}] = 1.0\,\mathrm{mmol/L}$, $[\mathrm{F6P}] = 0.10\,\mathrm{mmol/L}$
**Iščemo:** $K$ and the direction of the reaction in the cell

:::formula
$K = \dfrac{[\mathrm{F6P}]}{[\mathrm{G6P}]}$, for the cell the same expression $Q$ with the current concentrations
:::

**Rešitev:**

1. $K = \dfrac{0.84}{2.0} = 0.42$. The units cancel because the coefficients are equal.
2. $K < 1$, so at equilibrium there is more G6P than F6P.
3. In the cell: $Q = \dfrac{0.10}{1.0} = 0.10$.
4. $Q < K$, so the reaction runs to the right, towards F6P.
5. Answer: $K = 0.42$. F6P forms in the cell, because the next step of glycolysis uses it up as it is made and equilibrium is never reached.

### Example 2: more ethanol, more ester

Ethanoic acid (acetic acid) and ethanol form the ester ethyl ethanoate and water: $\mathrm{CH_3COOH + C_2H_5OH \rightleftharpoons CH_3COOC_2H_5 + H_2O}$, $K = 4.00$. We mix $1.00\,\mathrm{mol}$ of the acid and $2.00\,\mathrm{mol}$ of ethanol. How much ester is there at equilibrium?

**Podatki:** $n_0(\mathrm{acid}) = 1.00\,\mathrm{mol}$, $n_0(\mathrm{ethanol}) = 2.00\,\mathrm{mol}$, no ester or water at the start, $K = 4.00$
**Iščemo:** the amount of ester at equilibrium

:::formula
$K = \dfrac{[\mathrm{ester}]\,[\mathrm{H_2O}]}{[\mathrm{acid}]\,[\mathrm{ethanol}]}$
:::

**Rešitev:**

1. The table in mol (ester and water form in equal amounts):

| | acid | ethanol | ester, water |
|---|---|---|---|
| initial | $1.00$ | $2.00$ | $0$ |
| change | $-x$ | $-x$ | $+x$ |
| equilibrium | $1.00 - x$ | $2.00 - x$ | $x$ |

2. We get each concentration as $\frac{n}{V}$. There are two $V$ on the top and two on the bottom, so the volume cancels and we can calculate directly with the amounts of substance.
3. The equation:

$$\frac{x^2}{(1.00 - x)(2.00 - x)} = 4.00$$

4. We clear the fraction and rearrange: $x^2 = 4(2 - 3x + x^2)$, so

$$3x^2 - 12x + 8 = 0$$

5. The solutions are $x = \frac{12 \pm \sqrt{48}}{6}$: $x_1 \approx 0.845$ and $x_2 \approx 3.15$. The second is impossible, because we would use up more acid than we have.
6. Answer: at equilibrium there is $0.845\,\mathrm{mol}$ of ester. With equal amounts of both reactants we would get only $\frac{2}{3}\,\mathrm{mol}$; the excess of ethanol has shifted the equilibrium to the right, as Le Chatelier's principle predicts.

### Example 3 (harder): carbon monoxide in a garage

Carbon monoxide displaces oxygen from haemoglobin: $\mathrm{HbO_2 + CO \rightleftharpoons HbCO + O_2}$. For this equilibrium in the blood the following holds (we write the gases with partial pressures and haemoglobin with concentrations)

$$K = \frac{[\mathrm{HbCO}]\,p(\mathrm{O_2})}{[\mathrm{HbO_2}]\,p(\mathrm{CO})} = 230$$

A person breathes air for a long time that gives $p(\mathrm{O_2}) = 14\,\mathrm{kPa}$ and $p(\mathrm{CO}) = 0.010\,\mathrm{kPa}$ in the alveoli of the lungs. What fraction of the haemoglobin that carries gas is bound to CO?

**Podatki:** $K = 230$, $p(\mathrm{O_2}) = 14\,\mathrm{kPa}$, $p(\mathrm{CO}) = 0.010\,\mathrm{kPa}$; haemoglobin is bound either to $\mathrm{O_2}$ or to CO
**Iščemo:** the fraction $\dfrac{[\mathrm{HbCO}]}{[\mathrm{HbCO}] + [\mathrm{HbO_2}]}$

:::formula
$\dfrac{[\mathrm{HbCO}]}{[\mathrm{HbO_2}]} = K\,\dfrac{p(\mathrm{CO})}{p(\mathrm{O_2})}$
:::

**Rešitev:**

1. From the expression for $K$ we find the ratio of the two forms of haemoglobin, because this is the only unknown.
2. $\dfrac{[\mathrm{HbCO}]}{[\mathrm{HbO_2}]} = 230 \cdot \dfrac{0.010}{14} \approx 0.164$.
3. So for every $1000$ molecules of $\mathrm{HbO_2}$ there are $164$ molecules of HbCO. Calculate the fraction yourself.

:::premisli
What is the fraction of HbCO? And, according to Le Chatelier, how could the patient be helped most quickly?
---
The fraction is $\dfrac{0.164}{1 + 0.164} \approx 0.141$, that is, about $14\,\%$, even though CO makes up only a hundredth of a per cent of the air. The patient is given pure oxygen, sometimes in a chamber at increased pressure. A high $p(\mathrm{O_2})$ shifts the equilibrium to the left and CO is released from haemoglobin.
:::

## Pogoste napake

- **“At equilibrium the concentrations are equal.”** The rates are equal, not the concentrations. For HI there is seven times as much product at equilibrium as of each reactant. For a reaction of the type $\mathrm{A \rightleftharpoons B}$, equal concentrations would mean $K = 1$.
- **“At equilibrium the reaction stops.”** It looks that way on the graph, but the molecules keep converting in both directions. That is why an equilibrium responds immediately to every disturbance.
- **“Adding a substance or a catalyst changes $K$.”** Adding a substance changes $Q$, not $K$; the mixture shifts back to the same $K$. A catalyst speeds up both directions equally. Only temperature changes the constant.
- **The wrong values in the expression for $K$.** You must substitute the equilibrium concentrations, not the initial ones, with the coefficients as powers. In the initial – change – equilibrium table the changes are in the ratio of the coefficients: for $\mathrm{2\,HI}$ the change is $2x$, not $x$.
- **Amounts of substance instead of concentrations.** The volume cancels only if the total powers in the numerator and the denominator are equal. For $\mathrm{N_2O_4 \rightleftharpoons 2\,NO_2}$ it does not, so calculate the concentrations first.

## Povzetek

- Equilibrium is dynamic: the rates in both directions are equal, the concentrations do not change.
- $K$ is the quotient of the equilibrium concentrations of products and reactants with the coefficients as powers; it depends only on temperature.
- The reversed equation has $\frac{1}{K}$, the doubled one $K^2$, a sum of equations the product of the constants.
- $Q$ with the current concentrations: $Q < K$ runs to the right, $Q > K$ to the left.
- Le Chatelier: adding a substance, pressure and temperature shift the equilibrium; only temperature changes $K$, and a catalyst shifts nothing.
- You calculate the composition with the initial – change – equilibrium table and an equation for $x$; discard the root that makes no sense.

## Drugače: Z analogijo

Imagine two halls connected by a door. In the left one there is a boring lecture, in the right one a concert. People walk in both directions, because some find the concert too loud.

After a while, as many people go through the door to the right each minute as to the left. The number of people in the halls no longer changes, although people are still walking. This is dynamic equilibrium. There are more people in the concert hall because it is more attractive: this is $K > 1$.

If you bring another busload of people to the left hall, more of them will leave to the right until the ratio is restored. This is Le Chatelier. The ratio changes only if the attractiveness of the halls changes. In a reaction it is temperature that does this.

## Drugače: Iz vsakdanjega življenja

- **A fizzy drink in the fridge.** Dissolving $\mathrm{CO_2}$ in water is exothermic. At a lower temperature the equilibrium shifts towards the dissolved gas, so a cold drink stays fizzy longer than a warm one.
- **Acclimatisation in the mountains.** When a mountaineer lives at altitude for a few weeks, the body makes more haemoglobin. More of the reactant $\mathrm{Hb}$ shifts $\mathrm{Hb + O_2 \rightleftharpoons HbO_2}$ to the right, so the blood again carries enough oxygen even though $p(\mathrm{O_2})$ is low.
- **A closed bottle.** $\mathrm{CO_2}$ collects above the liquid until equilibrium is reached. That is why a closed drink does not lose gas, while an open one keeps losing it until it evens out with the air, which contains very little $\mathrm{CO_2}$.

## Preveri se

? A doctor says that in the lung capillaries haemoglobin and oxygen are “in equilibrium” with $\mathrm{HbO_2}$. What does this mean?
- The concentrations of $\mathrm{Hb}$ and $\mathrm{HbO_2}$ are equal.
~ Equilibrium does not mean equal concentrations, but equal rates in both directions. In the lungs there is much more $\mathrm{HbO_2}$.
- Oxygen no longer binds and is no longer released.
~ Binding and release continue, only at the same rate. The equilibrium is dynamic.
+ Oxygen binds and is released at the same rate, so the composition of the blood does not change.
- All the haemoglobin is bound to oxygen.
~ That would mean that the reaction had gone to completion. At equilibrium there is always some of both forms.
> Equilibrium is the state in which the rates of the reaction in both directions are equal.

? Put the reactions in order from the one with the smallest fraction of product at equilibrium to the one with the largest. All are of the type $\mathrm{A \rightleftharpoons B}$.
1. dihydroxyacetone phosphate $\rightleftharpoons$ glyceraldehyde-3-phosphate, $K \approx 0.05$
2. G6P $\rightleftharpoons$ F6P, $K = 0.42$
3. F6P $\rightleftharpoons$ G6P, the reverse of the previous reaction
4. fumarate $\rightleftharpoons$ malate, $K \approx 4$
> The fraction of product increases with $K$. The reverse reaction has $K = \frac{1}{0.42} \approx 2.4$, so it is between $0.42$ and $4$.

? The binding of oxygen to haemoglobin is exothermic. What happens in a muscle that warms up during a run?
- Haemoglobin binds more oxygen because it reacts faster.
~ A higher temperature does speed up the reaction, but in both directions. The position of equilibrium is decided by the sign of $\Delta H$.
+ The equilibrium shifts to the left and $\mathrm{HbO_2}$ releases more oxygen.
- Only the rate changes, $K$ stays the same.
~ Temperature is the only intervention that changes $K$. For an exothermic reaction $K$ decreases on heating.
- Nothing, because haemoglobin is a catalyst.
~ Haemoglobin is not a catalyst but a reactant that binds oxygen.
> Heating shifts the equilibrium in the direction of the endothermic reaction, which is the breakdown of $\mathrm{HbO_2}$. In this way a warmer muscle gets more oxygen.

? At $430\,\mathrm{°C}$ the constant for $\mathrm{H_2 + I_2 \rightleftharpoons 2\,HI}$ is $K = 54.3$. We put $\mathrm{H_2}$ and $\mathrm{I_2}$ into a vessel, each with a concentration of $0.500\,\mathrm{mol/L}$. What is the equilibrium concentration of HI?
= 0.787 mol/L | 0.005
~ 0.393 | This is $x$. HI forms with a coefficient of two, so $[\mathrm{HI}] = 2x$.
~ 0.107 | This is the equilibrium concentration of $\mathrm{H_2}$ or $\mathrm{I_2}$, not HI.
> From $\frac{(2x)^2}{(0.500 - x)^2} = 54.3$ it follows that $\frac{2x}{0.500 - x} \approx 7.37$, so $x \approx 0.393\,\mathrm{mol/L}$ and $[\mathrm{HI}] = 2x \approx 0.787\,\mathrm{mol/L}$.

? The graph shows the course of the reaction $\mathrm{N_2O_4(g) \rightleftharpoons 2\,NO_2(g)}$ at $100\,\mathrm{°C}$. Read off the equilibrium concentrations and calculate $K$ in mol/L.
:::risba graf
opis: Concentrations as a function of time. The concentration of N₂O₄ falls from 0.100 mol/L and settles at 0.040 mol/L. The concentration of NO₂ rises from 0 and settles at 0.120 mol/L.
x: 0 .. 5 | 1 | time
y: 0 .. 0,14 | 0,02 | c in mol/L
f: 0.04 + 0.06*exp(-1.5*x) | modra
f: 0.12*(1 - exp(-1.5*x)) | oranžna črtkano
oznakay: 0,04 | 0,040
oznakay: 0,12 | 0,120
napis: 4; 0,04 | N_2O_4 | nad | modra
napis: 4; 0,12 | NO_2 | pod | oranžna
:::
= 0.36 mol/L | 0.005
~ 3 | You forgot to square $[\mathrm{NO_2}]$: the coefficient 2 is a power.
~ 2.78 | You turned the fraction upside down: the product is in the numerator.
~ 0.144 | You substituted the initial concentration of $\mathrm{N_2O_4}$ instead of the equilibrium one.
> $K = \frac{[\mathrm{NO_2}]^2}{[\mathrm{N_2O_4}]} = \frac{0.120^2}{0.040} = 0.36\,\mathrm{mol/L}$.

<<RACUN
kemija: H2 + I2 -> 2 HI
kemija: N2O4 -> 2 NO2
kemija: CH3COOH + C2H5OH -> CH3COOC2H5 + H2O
vrednost: 1.573^2/(0.2135*0.2135) | 54.3
vrednost: 0.939^2/(0.531*0.0306) | 54.3
vrednost: 0.787^2/(0.107*0.107) | 54.1
vrednost: 0.84/2.0 | 0.42
vrednost: 0.10/1.0 | 0.10
resi: 3*x^2-12*x+8=0 | x | 2-2*sqrt(3)/3, 2+2*sqrt(3)/3
vrednost: (12-sqrt(48))/6 | 0.845
vrednost: (12+sqrt(48))/6 | 3.15
vrednost: 230*0.010/14 | 0.164
vrednost: 0.1643/(1+0.1643) | 0.141
vrednost: 0.5*sqrt(54.3)/(2+sqrt(54.3)) | 0.393
vrednost: sqrt(54.3)/(2+sqrt(54.3)) | 0.787
vrednost: 0.5-0.5*sqrt(54.3)/(2+sqrt(54.3)) | 0.107
vrednost: 0.120^2/0.040 | 0.36
vrednost: 1/0.42 | 2.4
>>

:::simboli
K | equilibrium constant | K = \frac{[\mathrm{C}]^c\,[\mathrm{D}]^d}{[\mathrm{A}]^a\,[\mathrm{B}]^b} | | the unit depends on the reaction; depends only on temperature
Q | reaction quotient | | | the same expression as $K$, with the current concentrations
a, b, c, d | coefficients in the balanced equation | | – |
x | change in amount or concentration (the unknown in the table) | | mol or mol/L |
p | partial pressure of a gas | | kPa | $p(\mathrm{O_2})$ for oxygen, $p(\mathrm{CO})$ for carbon monoxide
:::
