---
izvirnik: 7bdce9998f26
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

After a storm put a clean glass on the balcony and catch some rainwater in it. Fill another glass with tap water (in the Karst, a limestone region of Slovenia, or in any place where the water runs through limestone). Dip an indicator strip into both, or add a few drops of red cabbage juice.

The result is surprising: rainwater has a pH of around $5.6$, tap water around $7.5$. So water that falls from the sky is more acidic than water that has run through rocks. Why?

To answer this you need almost all the general chemistry you will need for the Matura: amount of substance, types of bond, acids and bases, equilibrium and redox reactions. Here we revise all of it in pairs. We set each concept beside the one it is most often confused with and build it up from the differences.

## Razlaga

**1. Mass or amount of substance.** On a balance you read the mass $m$ in grams. But reactions count particles, not grams. So we introduce the **amount of substance** $n$ with the unit **mole**: one mole is $6.02 \cdot 10^{23}$ particles (the Avogadro constant $N_\mathrm{A} = 6.02 \cdot 10^{23}\,\mathrm{mol^{-1}}$). The bridge between the two is the **molar mass** $M$ in $\mathrm{g/mol}$:

$$n = \frac{m}{M}$$

The coefficients in a balanced equation give the ratio of amounts, never the ratio of masses.

**2. Ionic or covalent bond.** Limestone ($\mathrm{CaCO_3}$) and sea salt ($\mathrm{NaCl}$) are built from ions. A metal atom gives up electrons, a non-metal atom accepts them, and the oppositely charged ions attract each other. This is an **ionic bond**. In the molecules $\mathrm{H_2O}$ and $\mathrm{CO_2}$, however, the non-metal atoms **share** electron pairs. This is a **covalent bond**. If the atoms differ in **electronegativity** (how strongly they attract the bonding electrons), the bond is polar, as in water.

The difference shows in the properties. Ionic substances have a high melting point and conduct electricity when molten or in solution. Substances made of small molecules are often gases or liquids.

**3. Acid or base.** According to Brønsted, an **acid** is a substance that **gives away** a proton ($\mathrm{H^+}$), and a **base** is one that **accepts** it. Carbon dioxide from the air dissolves in raindrops:

$$\mathrm{CO_2 + 2\,H_2O \rightleftharpoons HCO_3^- + H_3O^+}$$

**Oxonium ions** $\mathrm{H_3O^+}$ form, and these make the rain acidic. The measure for them is

$$\mathrm{pH} = -\log c(\mathrm{H_3O^+})$$

The scale is logarithmic. When the pH falls by $1$, there are **ten times** as many oxonium ions.

A number line with examples from nature:

:::risba skica
opis: A pH number line from 1 to 9 with examples: lemon pH 2, acid rain pH 4, clean rain pH 5.6, neutral pH 7, sea pH 8.1. Further left is more acidic.
območje: 0,3; -1,1 .. 9,9; 1,8
črta: 0,6; 0 -> 9,7; 0 | puščica
črta: 1; -0,12 -> 1; 0,12
črta: 2; -0,12 -> 2; 0,12
črta: 3; -0,12 -> 3; 0,12
črta: 4; -0,12 -> 4; 0,12
črta: 5; -0,12 -> 5; 0,12
črta: 6; -0,12 -> 6; 0,12
črta: 7; -0,12 -> 7; 0,12
črta: 8; -0,12 -> 8; 0,12
črta: 9; -0,12 -> 9; 0,12
napis: 2; -0,1 | 2 | pod
napis: 4; -0,1 | 4 | pod
napis: 5,6; -0,1 | 5,6 | pod
napis: 7; -0,1 | 7 | pod
napis: 8,1; -0,1 | 8,1 | pod
napis: 9,6; -0,1 | pH | pod
črta: 4; 0 -> 4; 1,05 | siva
črta: 7; 0 -> 7; 1,05 | siva
točka: 2; 0 | | | oranžna
točka: 4; 0 | | | oranžna
točka: 5,6; 0 | | | oranžna
točka: 7; 0 | | | zelena
točka: 8,1; 0 | | | modra
napis: 2; 0,55 | lemon
napis: 4; 1,35 | acid rain
napis: 5,6; 0,55 | clean rain
napis: 7; 1,35 | neutral
napis: 8,1; 0,55 | sea
:::

:::premisli
Acid rain has a pH of $4.0$, clean rain $5.6$. Predict: does acid rain contain $1.4$ times, around $16$ times or around $40$ times as many oxonium ions?
---
Around $40$ times: the difference is $1.6$ pH units, so the ratio is $10^{1.6} \approx 40$. You get the answer $1.4$ if you divide the two pH values as if the scale were linear.
:::

**4. A reaction to completion or an equilibrium.** When a fuel burns, the reaction goes on until the fuel runs out. But many reactions in nature are **reversible**: they run in both directions at once. When the rates are equal, the concentrations no longer change. This is **chemical equilibrium**. The reaction does not stop: both directions go on, only equally fast.

This is how karst caves and dripstones form:

$$\mathrm{CaCO_3(s) + CO_2 + H_2O \rightleftharpoons Ca^{2+} + 2\,HCO_3^-}$$

According to **Le Chatelier's principle**, when something changes the equilibrium shifts so as to cancel part of the change. There is a lot of $\mathrm{CO_2}$ in the soil. The extra $\mathrm{CO_2}$ is used up, so the equilibrium shifts to the right and the water dissolves limestone.

This is the answer to the opening riddle: on its way through the ground, tap water has dissolved limestone, the carbonate ions act as a base and bind protons, and the pH rises. When a drop runs into a cave, $\mathrm{CO_2}$ escapes from it.

:::premisli
According to this principle, what happens to the drop when $\mathrm{CO_2}$ escapes from it? What would you see on the cave ceiling after many years?
---
The equilibrium shifts to the left, so solid $\mathrm{CaCO_3}$ separates out of the solution. A thin layer builds up drop by drop, and after thousands of years a stalactite has grown from it.
:::

In the simulation below (Simulation collection: general chemistry, Equilibrium tab) increase the concentration of one of the reactants. Notice that after a short time a new equilibrium is set up with more product.

**5. Oxidation or reduction.** **Oxidation** is the loss of electrons, **reduction** is the gain. The two always happen together, so we speak of **redox** reactions. We follow the change with the **oxidation number**: it rises in oxidation and falls in reduction. When a nail rusts in the rain, iron goes from $0$ to $+3$ and is oxidised, while oxygen goes from $0$ to $-2$ and is reduced. The substance that is reduced is the **oxidising agent**. The substance that is oxidised is the **reducing agent**.

An overview of all the pairs:

| Concept | What happens | Example from nature |
|---|---|---|
| amount of substance / mass | we count particles / we weigh | $1\,\mathrm{mol}$ of $\mathrm{CO_2}$ has $44\,\mathrm{g}$ |
| ionic / covalent bond | transfer / sharing of electrons | limestone / carbon dioxide |
| acid / base | gives away / accepts a proton | $\mathrm{H_3O^+}$ in rain / carbonate |
| to completion / equilibrium | in one direction / in both directions | burning / dripstones |
| oxidation / reduction | loses / gains electrons | iron / oxygen in rusting |

## Rešeni primeri

### Example 1: the pH of rainwater

In a sample of rainwater the measured concentration of oxonium ions is $2.5 \cdot 10^{-6}\,\mathrm{mol/L}$. What is the pH? Is the rain acidic?

**Podatki:** $c(\mathrm{H_3O^+}) = 2.5 \cdot 10^{-6}\,\mathrm{mol/L}$
**Iščemo:** $\mathrm{pH}$

:::formula
$\mathrm{pH} = -\log c(\mathrm{H_3O^+})$
:::

**Rešitev:**

1. We put only the number, without the unit, into the logarithm: $\log(2.5 \cdot 10^{-6}) \approx -5.60$.
2. There is a minus sign in front of the logarithm, so $\mathrm{pH} \approx 5.60$.
3. The value is below $7$ but above $5$, which fits clean rain containing dissolved $\mathrm{CO_2}$.
4. Answer: the pH of the rainwater is $5.6$. The rain is slightly acidic, but it is not acid rain.

### Example 2: sulfur dioxide from coal

A thermal power station burns $1.0\,\mathrm{t}$ of coal containing $2.0\,\%$ sulfur (mass fraction). How many kilograms of $\mathrm{SO_2}$ form if all the sulfur burns?

**Podatki:** $m(\text{coal}) = 1.0\,\mathrm{t}$, $w(\mathrm{S}) = 2.0\,\%$, $M(\mathrm{S}) = 32.1\,\mathrm{g/mol}$, $M(\mathrm{SO_2}) = 64.1\,\mathrm{g/mol}$, equation $\mathrm{S + O_2 \rightarrow SO_2}$
**Iščemo:** the mass $m(\mathrm{SO_2})$

:::formula
$m(\mathrm{S}) = w \cdot m(\text{coal})$, $n = \dfrac{m}{M}$, $n(\mathrm{SO_2}) = n(\mathrm{S})$, $m = n \cdot M$
:::

**Rešitev:**

1. Mass of sulfur: $0.020 \cdot 1000\,\mathrm{kg} = 20\,\mathrm{kg} = 20\,000\,\mathrm{g}$.
2. Amount of sulfur: $n(\mathrm{S}) = \dfrac{20\,000\,\mathrm{g}}{32.1\,\mathrm{g/mol}} \approx 623\,\mathrm{mol}$.
3. According to the equation one mole of $\mathrm{S}$ gives one mole of $\mathrm{SO_2}$, so $n(\mathrm{SO_2}) \approx 623\,\mathrm{mol}$.
4. Mass: $m(\mathrm{SO_2}) = 623\,\mathrm{mol} \cdot 64.1\,\mathrm{g/mol} \approx 39\,900\,\mathrm{g}$.
5. Answer: about $40\,\mathrm{kg}$ of $\mathrm{SO_2}$ forms, twice the mass of the sulfur, because two oxygen atoms ($2 \cdot 16\,\mathrm{g/mol}$) weigh almost as much as one sulfur atom.

### Example 3: acid rain on a marble statue

$2.0\,\mathrm{L}$ of acid rain with a pH of $4.0$ falls on a marble statue ($\mathrm{CaCO_3}$). How many milligrams of marble can it dissolve if the acid reacts completely?

**Podatki:** $V = 2.0\,\mathrm{L}$, $\mathrm{pH} = 4.0$, $M(\mathrm{CaCO_3}) = 100.1\,\mathrm{g/mol}$, equation $\mathrm{CaCO_3 + 2\,H_3O^+} \rightarrow \mathrm{Ca^{2+} + CO_2 + 3\,H_2O}$
**Iščemo:** the mass of dissolved $\mathrm{CaCO_3}$

:::formula
$c(\mathrm{H_3O^+}) = 10^{-\mathrm{pH}}$, $n = c \cdot V$, $n(\mathrm{CaCO_3}) = \dfrac{1}{2}\,n(\mathrm{H_3O^+})$, $m = n \cdot M$
:::

**Rešitev:**

1. From pH back to concentration: $c(\mathrm{H_3O^+}) = 10^{-4.0} = 1.0 \cdot 10^{-4}\,\mathrm{mol/L}$.
2. Amount of the ions in the rain: $n(\mathrm{H_3O^+}) = 1.0 \cdot 10^{-4}\,\mathrm{mol/L} \cdot 2.0\,\mathrm{L} = 2.0 \cdot 10^{-4}\,\mathrm{mol}$.
3. One $\mathrm{CaCO_3}$ uses up two $\mathrm{H_3O^+}$, so there is half as much carbonate: $n(\mathrm{CaCO_3}) = 1.0 \cdot 10^{-4}\,\mathrm{mol}$.
4. Mass: $m = 1.0 \cdot 10^{-4}\,\mathrm{mol} \cdot 100.1\,\mathrm{g/mol} \approx 0.010\,\mathrm{g}$.
5. Answer: about $10\,\mathrm{mg}$ of marble dissolves. Not much for one rainfall, but over decades statues lose their faces.

### Example 4: your turn

In the atmosphere $\mathrm{SO_2}$ reacts further: $\mathrm{2\,SO_2 + O_2 \rightarrow 2\,SO_3}$, and $\mathrm{SO_3}$ and water give sulfuric(VI) acid. Which substance is the oxidising agent and which is the reducing agent?

**Podatki:** equation $\mathrm{2\,SO_2 + O_2 \rightarrow 2\,SO_3}$; oxygen has the oxidation number $-2$ in compounds and $0$ in the element
**Iščemo:** the oxidising agent and the reducing agent

:::formula
The sum of the oxidation numbers in a neutral molecule is $0$. Oxidation: the oxidation number rises. Reduction: it falls.
:::

**Rešitev:**

1. In $\mathrm{SO_2}$: two oxygens contribute $-4$, so sulfur has $+4$.
2. In $\mathrm{SO_3}$: three oxygens contribute $-6$, so sulfur has $+6$.
3. Oxygen has $0$ in $\mathrm{O_2}$ and $-2$ in $\mathrm{SO_3}$.
4. Decide for yourself which element is oxidised and which is reduced, and from this name the oxidising agent and the reducing agent.

:::premisli
Which is the oxidising agent and which is the reducing agent?
---
Sulfur goes from $+4$ to $+6$ and is oxidised, so $\mathrm{SO_2}$ is the **reducing agent**. Oxygen goes from $0$ to $-2$ and is reduced, so $\mathrm{O_2}$ is the **oxidising agent**.
:::

## Pogoste napake

- **“pH 4 is only a little more acidic than pH 5.”** The scale is not linear. Each pH unit means a tenfold difference in $c(\mathrm{H_3O^+})$. Calculate the ratio as $10^{\Delta \mathrm{pH}}$, not as the quotient of the pH values.
- **Coefficients as a ratio of masses.** It does not follow from $\mathrm{S + O_2 \rightarrow SO_2}$ that $20\,\mathrm{kg}$ of sulfur gives $20\,\mathrm{kg}$ of $\mathrm{SO_2}$. The coefficients apply to moles: always convert the mass first with $n = \dfrac{m}{M}$. Watch the form too: $n = \dfrac{M}{m}$ and $n = m \cdot M$ are both wrong.
- **“At equilibrium the reaction stops.”** Both reactions go on, equally fast. That is why the equilibrium can shift when we change a concentration, as with dripstones.
- **“Whatever takes up oxygen is reduced.”** Exactly the opposite: a substance that bonds with oxygen as a rule loses electrons and is oxidised. Decide by the change in the oxidation number, not by feel.
- **“Whatever conducts in water is an ionic compound.”** Hydrogen chloride is made of molecules with a covalent bond, but in water it gives a proton to the water (protolysis) and in this way ions form. Judge the type of bond from the pure substance.

## Povzetek

- Reactions count particles: $n = \dfrac{m}{M}$, and the coefficients give the ratio of amounts.
- Ionic bond: transfer of electrons (metal + non-metal). Covalent bond: shared electron pairs (non-metals).
- An acid gives away a proton, a base accepts it. $\mathrm{pH} = -\log c(\mathrm{H_3O^+})$; one pH unit is a tenfold difference.
- At equilibrium both reactions go equally fast; when something changes, the equilibrium shifts according to Le Chatelier's principle.
- Oxidation: loss of electrons, the oxidation number rises. Reduction: the reverse. The oxidising agent is reduced, the reducing agent is oxidised.
- Rainwater is acidic because of $\mathrm{CO_2}$, acid rain because of $\mathrm{SO_2}$ and nitrogen oxides; limestone neutralises the acid.

## Drugače: Na sliki

Follow one drop of water on its journey, and at each stop think of one pair of concepts:

```
CLOUD: CO2 dissolves
  → acidic drop, pH 5.6
  │
  ▼
SOIL: lots of CO2, limestone
  → equilibrium to the right
  → limestone dissolves
  │
  ▼
CAVE: CO2 escapes
  → equilibrium to the left
  → a stalactite forms
```

At every stop there is the same equation; only the amount of $\mathrm{CO_2}$ around changes. More $\mathrm{CO_2}$ pushes the equilibrium to the right, less $\mathrm{CO_2}$ pulls it to the left.

Picture redox as passing a ball. The electron is the ball. Whoever passes it is oxidised; whoever catches it is reduced. Without a pass there is no catch, so one reaction cannot happen without the other.

## Drugače: Iz vsakdanjega življenja

- **Sparkling water** is like rainwater: $\mathrm{CO_2}$ under pressure gives it a slightly sour taste. When you open the bottle, $\mathrm{CO_2}$ escapes and the water becomes less acidic. This is an equilibrium shifting before your eyes.
- **Limescale** in a kettle is the same $\mathrm{CaCO_3}$ as in dripstones. On heating, $\mathrm{CO_2}$ escapes and the carbonate separates out. You remove it with vinegar, because the acid dissolves the carbonate just as acid rain dissolves marble.
- **Rust on a bicycle** is redox: iron gives electrons to oxygen. With sea salt or, in winter, road salt it rusts faster, because ions in the water make it easier for charge to move.
- **Salt on the road and sugar in tea** both dissolve, but the salt solution conducts electricity and the sugar solution does not. Salt is ionic; sugar is made of molecules with covalent bonds.

## Preveri se

? Which order on the pH line is correct for acid rain (pH $4.2$), clean rainwater and sea water?
- sea water < rainwater < acid rain
~ On the line, acidic solutions are on the left, at a low pH. Acid rain has the lowest pH, not the highest.
+ acid rain < rainwater < $7$ < sea water
- acid rain < $7$ < rainwater < sea water
~ Clean rainwater is not neutral: dissolved $\mathrm{CO_2}$ lowers its pH to about $5.6$, below $7$.
> Acid rain ($4.2$) is the most acidic, rainwater ($5.6$) is slightly acidic, sea water ($8.1$) is slightly basic.

? A lake had a pH of $6$; after acid rainfall its pH is $5$. About how many times as many oxonium ions are there in the water now?
- About $1.2$ times
~ That is the quotient $6 : 5$. pH is a logarithm, so a difference of one unit means a factor of $10$.
+ About $10$ times
- About $100$ times
~ A factor of $100$ corresponds to a difference of two pH units, but here the pH changed by only one.
> $\dfrac{10^{-5}}{10^{-6}} = 10$: one pH unit is a tenfold difference in concentration.

? Why do stalactites grow on the ceiling of a karst cave?
- Because the reaction that dissolves limestone is finished and cannot run backwards.
~ The reaction is reversible. It is precisely because it can run backwards that limestone separates out again in the cave.
+ Because $\mathrm{CO_2}$ escapes from the drop, the equilibrium shifts to the left and $\mathrm{CaCO_3}$ separates out.
- Because calcium ions are reduced to calcium metal in the cave.
~ There is no redox reaction here: calcium stays $\mathrm{Ca^{2+}}$, and the ions simply join again into solid carbonate.
> According to Le Chatelier's principle, less $\mathrm{CO_2}$ means a shift to the left, towards solid $\mathrm{CaCO_3}$.

? $0.25\,\mathrm{mol}$ of $\mathrm{CaCO_3}$ ($M = 100.1\,\mathrm{g/mol}$) has been deposited on a stalactite. How many grams heavier is the stalactite now?
- $0.0025\,\mathrm{g}$
~ That is $\dfrac{n}{M}$. You get the mass by multiplying: $m = n \cdot M$.
- $400\,\mathrm{g}$
~ That is $\dfrac{M}{n}$, the division the wrong way round. From $n = \dfrac{m}{M}$ it follows that $m = n \cdot M$.
+ about $25\,\mathrm{g}$
> $m = n \cdot M = 0.25\,\mathrm{mol} \cdot 100.1\,\mathrm{g/mol} \approx 25\,\mathrm{g}$.

? Lightning sets off the reaction $\mathrm{N_2 + O_2 \rightarrow 2\,NO}$ in air. What happens to the nitrogen?
- It is reduced, because it bonds with oxygen.
~ Bonding with oxygen is not reduction. Nitrogen loses electrons here, and its oxidation number rises.
+ It is oxidised: its oxidation number rises from $0$ to $+2$.
- Nothing, because $\mathrm{NO}$ has covalent bonds and there are no ions.
~ We assign oxidation numbers in molecules with covalent bonds too. A change from $0$ to $+2$ is oxidation.
> In $\mathrm{NO}$ oxygen has $-2$, so nitrogen has $+2$. Nitrogen is oxidised and oxygen is reduced; $\mathrm{NO}$ then contributes to acid rain.

? Acid rain has a pH of $4.6$. What is the amount concentration of oxonium ions in mol/L?
= 2.5·10^-5 | 0.1·10^-5
~ 4.6 | That is the pH. The concentration is $10^{-\mathrm{pH}}$.
~ 3.98·10^4 | You forgot the minus sign in the exponent: $c(\mathrm{H_3O^+}) = 10^{-4.6}$.
> $c(\mathrm{H_3O^+}) = 10^{-\mathrm{pH}} = 10^{-4.6}\,\mathrm{mol/L} \approx 2.5 \cdot 10^{-5}\,\mathrm{mol/L}$.

? One litre of acid rain with a pH of $3.0$ runs down a marble statue and all the oxonium ions react: $\mathrm{CaCO_3 + 2\,H_3O^+} \rightarrow \mathrm{Ca^{2+} + CO_2 + 3\,H_2O}$. How many milligrams of $\mathrm{CaCO_3}$ ($M = 100.1\,\mathrm{g/mol}$) dissolve?
= 50 mg | 0.5
~ 100 | You forgot the ratio: one mole of $\mathrm{CaCO_3}$ uses up two moles of $\mathrm{H_3O^+}$.
~ 0.05 | That is the mass in grams. Convert it to milligrams.
> $n(\mathrm{H_3O^+}) = 10^{-3}\,\mathrm{mol/L} \cdot 1.0\,\mathrm{L} = 1.0 \cdot 10^{-3}\,\mathrm{mol}$, $n(\mathrm{CaCO_3}) = 5.0 \cdot 10^{-4}\,\mathrm{mol}$, $m = 5.0 \cdot 10^{-4} \cdot 100.1\,\mathrm{g} \approx 0.050\,\mathrm{g} = 50\,\mathrm{mg}$.

:::simboli
n | amount of substance | n = \frac{m}{M} | mol | in a solution also n = c · V
m | mass of substance | m = n \cdot M | g
M | molar mass | | g/mol
w | mass fraction | | – | m(S) = w · m(coal); 2.0% = 0.020
c | amount concentration | c(\mathrm{H_3O^+}) = 10^{-\mathrm{pH}} | mol/L
V | volume of the solution | | L
\mathrm{pH} | pH value | \mathrm{pH} = -\log c(\mathrm{H_3O^+}) | – | below 7 acidic, above 7 basic
:::
