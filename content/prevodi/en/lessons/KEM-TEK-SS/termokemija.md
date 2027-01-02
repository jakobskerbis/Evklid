---
izvirnik: 538021f5b83a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At break time your classmate Žan explains: “If the hydrogen in a rocket engine burned by a detour, first to hydrogen peroxide, which would then break down into water and oxygen, the rocket would get more heat. Two reactions mean twice the heat.”

It sounds convincing, since hydrogen peroxide really is used as a rocket propellant. But Žan is wrong. By the end of the explanation you will be able to prove it with numbers. You will also be able to calculate how much heat a kilogram of hydrogen gives in the engine, how much is given off when hydrazine decomposes in a satellite thruster, and how much heat has to be removed from the device that makes water from carbon dioxide on the space station.

Problems like these are a regular feature of competitions: three or four equations with their heats are given, and you are asked for the fifth.

## Razlaga

**What you already know and what is new.** Thermochemistry is stoichiometry that counts energy as well as substances. You already know the left column; the right one is new. Most of the rules are similar, but a few are different:

| | Stoichiometry | Thermochemistry |
|---|---|---|
| you count | $n$ in mol | $Q$ in kJ |
| coefficients | ratio of amounts | $Q$ increases with $\frac{n}{\nu}$ |
| conserved | mass | energy |
| state of the substance | unimportant | steam has more energy |
| direction | unimportant | reversal: opposite sign |

Here $Q$ is heat and $\nu$ is the coefficient of the substance in the equation. The last two rows are the biggest difference, so we will take them separately.

**1. Enthalpy of reaction.** Every substance has a certain internal store of energy. At constant pressure we call it **enthalpy** $H$. We cannot measure enthalpy itself, but we can measure its change. The **enthalpy of reaction** $\Delta H$ is the difference between the enthalpy of the products and the enthalpy of the reactants. At constant pressure it equals the heat that the reaction mixture absorbs.

If a reaction gives off heat, the products have less enthalpy than the reactants and $\Delta H < 0$. Such a reaction is **exothermic**. If it absorbs heat, $\Delta H > 0$ and it is **endothermic**.

**2. The thermochemical equation.** This is a balanced equation with the states of matter and the enthalpy of reaction:

$$2\,\mathrm{H_2(g)} + \mathrm{O_2(g)} \rightarrow 2\,\mathrm{H_2O(g)} \qquad \Delta H = -483.6\,\mathrm{kJ/mol}$$

The unit kJ/mol means “per mole of reaction as written”: when $2\,\mathrm{mol}$ of hydrogen and $1\,\mathrm{mol}$ of oxygen react, $483.6\,\mathrm{kJ}$ is released. Three rules:

- If you multiply the equation by a number, you multiply $\Delta H$ by the same number.
- If you reverse the equation, $\Delta H$ changes sign.
- The state of matter counts: for $2\,\mathrm{H_2O(l)}$ we have $\Delta H = -571.6\,\mathrm{kJ/mol}$, because the condensation of steam releases additional heat.

:::premisli
Predict $\Delta H$ for the decomposition of steam $\mathrm{H_2O(g)} \rightarrow \mathrm{H_2(g)} + \frac{1}{2}\,\mathrm{O_2(g)}$.
---
$+241.8\,\mathrm{kJ/mol}$. We halved the equation (half of $483.6$) and reversed it (plus sign). The decomposition of water is endothermic: you have to put in as much energy as the combustion of hydrogen gives in order to take water apart again.
:::

**3. Enthalpies of formation.** The **standard enthalpy of formation** $\Delta H_\mathrm{f}$ is the enthalpy of reaction for forming $1\,\mathrm{mol}$ of a compound from its elements in their most stable form at $25\,\mathrm{°C}$ and $100\,\mathrm{kPa}$. For elements in this form ($\mathrm{H_2(g)}$, $\mathrm{O_2(g)}$, $\mathrm{N_2(g)}$, $\mathrm{C(s)}$) it is zero by agreement. The values in kJ/mol that we need in this lesson:

| Substance | $\Delta H_\mathrm{f}$ | Substance | $\Delta H_\mathrm{f}$ |
|---|---|---|---|
| $\mathrm{H_2O(l)}$ | $-285.8$ | $\mathrm{CO_2(g)}$ | $-393.5$ |
| $\mathrm{H_2O(g)}$ | $-241.8$ | $\mathrm{CO(g)}$ | $-110.5$ |
| $\mathrm{H_2O_2(l)}$ | $-187.8$ | $\mathrm{CH_4(g)}$ | $-74.8$ |
| $\mathrm{NH_3(g)}$ | $-45.9$ | $\mathrm{N_2H_4(l)}$ | $+50.6$ |

From them you can calculate the enthalpy of any reaction between these substances:

$$\Delta H = \sum \nu\,\Delta H_\mathrm{f}(\mathrm{products}) - \sum \nu\,\Delta H_\mathrm{f}(\mathrm{reactants})$$

Here $\nu$ is the coefficient of the substance in the equation. The order is always “products minus reactants”, as with every change: final minus initial.

**4. Hess's law.** Enthalpy is a **state function**: it depends only on which substances you have and in what state, not on how they were formed. It is similar with a gas: $p$, $V$ and $T$ tell you everything about it, no matter how you compressed or heated it. That is why **Hess's law** holds: if you break a reaction down into several steps, the sum of their enthalpies of reaction equals the enthalpy of the direct reaction.

$$\Delta H = \Delta H_1 + \Delta H_2$$

Now we can judge Žan's claim. The route via peroxide has two steps. The first is the formation of peroxide $\mathrm{H_2 + O_2 \rightarrow H_2O_2(l)}$; its $\Delta H$ is in the table. The second is the decomposition $\mathrm{H_2O_2(l) \rightarrow H_2O(l) + \frac{1}{2}\,O_2}$ with $\Delta H = -98.0\,\mathrm{kJ/mol}$:

:::risba skica
opis: Enthalpy diagram. At the top is the level H₂ + O₂ at 0 kJ/mol. On the left an arrow straight down to the level H₂O(l) + ½ O₂ at −285.8 kJ/mol. On the right a route in two steps: first down to H₂O₂(l) at −187.8 kJ/mol, then by a further −98.0 kJ/mol to the same bottom level.
območje: 0; 0 .. 10; 8
enota: 30
črta: 0,5; 7 -> 5; 7 | modra debelo
črta: 3,5; 3,24 -> 9,5; 3,24 | oranžna debelo
črta: 0,5; 1,28 -> 9,5; 1,28 | zelena debelo
napis: 2,7; 7 | H_2 + O_2 | nad
napis: 7,5; 3,24 | H_2O_2(l) | nad
napis: 5; 1,28 | H_2O(l) + 1/2 O_2 | pod
puščica: 1,5; 7 -> 1,5; 1,28 | −285,8 | desno | modra
puščica: 4,2; 7 -> 4,2; 3,24 | −187,8 | desno | oranžna
puščica: 7; 3,24 -> 7; 1,28 | −98,0 | desno | zelena
podnapis: One route or two: the total drop in enthalpy is the same.
:::

$$\Delta H = -187.8 - 98.0 = -285.8\,\mathrm{kJ/mol}$$

Exactly as much as direct combustion to liquid water. The detour does not bring a single extra kilojoule, since the start and the end stay the same. Žan did not take into account that the first step releases less heat than the direct route.

In the simulation below, “Hess's law”, choose the formation of nitrogen dioxide. The first step is endothermic (the arrow goes up), the second exothermic. Notice that the overall arrow is still exactly the sum of the two, with the appropriate signs.

:::premisli
Steam, not liquid water, escapes from the nozzles of a rocket engine. Why does the rocket therefore get $241.8\,\mathrm{kJ}$ per mole of hydrogen and not $285.8\,\mathrm{kJ}$?
---
The difference of $44.0\,\mathrm{kJ/mol}$ is released only when the steam condenses. This happens far behind the rocket, when the exhaust has already gone, so the engine cannot use this heat. The final state is different, so $\Delta H$ is different too.
:::

**Strategy for Hess's law problems.** (1) Find each substance from the required equation in the given equations and check which side it is on. (2) Reverse and multiply the equation as needed so that the substance is on the correct side with the correct coefficient. (3) Add the equations: the intermediate substances cancel. (4) Do the same with their $\Delta H$ as with the equations.

**5. Calorimetry.** We measure the enthalpy of reaction in a **calorimeter**, a thermally insulated vessel in which the reaction heats water. The heat absorbed by the water is

$$Q = m\,c\,\Delta T$$

where $c = 4.18\,\mathrm{J/(g \cdot K)}$ is the specific heat capacity of water. If $100\,\mathrm{g}$ of water warms by $5.0\,\mathrm{K}$, it absorbs $Q = 100 \cdot 4.18 \cdot 5.0 = 2090\,\mathrm{J}$. The reaction gave off this heat, so its enthalpy has the opposite sign. We also divide by the amount $n$ of substance that reacted to get the value per mole:

$$\Delta H = -\frac{Q}{n}$$

In a **bomb calorimeter** the fuel burns in a steel vessel with oxygen that is immersed in water. The whole calorimeter (water and steel) has a **heat capacity** $C_\mathrm{cal}$, which is determined beforehand with a substance of known heat of combustion. Then $Q = C_\mathrm{cal}\,\Delta T$.

## Rešeni primeri

### Example 1 (easier): the main engines of the Space Shuttle

The main engines of the Space Shuttle burned liquid hydrogen with liquid oxygen. How much heat is released when $1.000\,\mathrm{kg}$ of hydrogen burns to steam? Calculate with the thermochemical equation for gaseous reactants; the heat needed to vaporise the liquid hydrogen and oxygen is small compared with the heat of combustion.

**Podatki:** $m(\mathrm{H_2}) = 1.000\,\mathrm{kg} = 1000\,\mathrm{g}$; $M(\mathrm{H_2}) = 2.016\,\mathrm{g/mol}$; $2\,\mathrm{H_2(g)} + \mathrm{O_2(g)} \rightarrow 2\,\mathrm{H_2O(g)}$; $\Delta H = -483.6\,\mathrm{kJ/mol}$; $\nu(\mathrm{H_2}) = 2$
**Iščemo:** the heat released $Q$

:::formula
$n = \dfrac{m}{M}$, then $Q = \dfrac{n}{\nu}\,|\Delta H|$
:::

**Rešitev:**

1. Amount of hydrogen: $n = \dfrac{1000\,\mathrm{g}}{2.016\,\mathrm{g/mol}} \approx 496.0\,\mathrm{mol}$.
2. We divide by the coefficient, because $\Delta H$ applies to $2\,\mathrm{mol}$ of hydrogen: $\dfrac{n}{\nu} = \dfrac{496.0}{2} = 248.0\,\mathrm{mol}$.
3. $Q = 248.0 \cdot 483.6 = 119\,932.8$, so $Q \approx 1.20 \cdot 10^5\,\mathrm{kJ}$.
4. Answer: the combustion of a kilogram of hydrogen releases approximately $120\,\mathrm{MJ}$ of heat.

### Example 2: a satellite thruster

Small satellite thrusters use hydrazine. On a catalyst it decomposes without oxygen: $3\,\mathrm{N_2H_4(l)} \rightarrow 4\,\mathrm{NH_3(g)} + \mathrm{N_2(g)}$. Calculate the enthalpy of reaction and the heat per mole of hydrazine.

**Podatki:** $\Delta H_\mathrm{f}(\mathrm{N_2H_4, l}) = +50.6\,\mathrm{kJ/mol}$, $\Delta H_\mathrm{f}(\mathrm{NH_3, g}) = -45.9\,\mathrm{kJ/mol}$, $\Delta H_\mathrm{f}(\mathrm{N_2, g}) = 0$
**Iščemo:** $\Delta H$ and the heat per mole of $\mathrm{N_2H_4}$

:::formula
$\Delta H = \sum \nu\,\Delta H_\mathrm{f}(\mathrm{products}) - \sum \nu\,\Delta H_\mathrm{f}(\mathrm{reactants})$
:::

**Rešitev:**

1. Products: $4 \cdot (-45.9) + 0 = -183.6\,\mathrm{kJ/mol}$. Nitrogen is an element, so it contributes zero.
2. Reactants: $3 \cdot 50.6 = 151.8\,\mathrm{kJ/mol}$.
3. Products minus reactants: $\Delta H = -183.6 - 151.8 = -335.4\,\mathrm{kJ/mol}$.
4. This value applies to $3\,\mathrm{mol}$ of hydrazine: $\dfrac{-335.4}{3} = -111.8\,\mathrm{kJ}$ per mole.
5. Answer: the decomposition is exothermic, $\Delta H = -335.4\,\mathrm{kJ/mol}$, which is $111.8\,\mathrm{kJ}$ of heat per mole of hydrazine. Hydrazine has a positive enthalpy of formation, so its decomposition alone already releases energy.

### Example 3 (harder): water from exhaled air

On the International Space Station a Sabatier reactor makes methane and water from the $\mathrm{CO_2}$ that the astronauts breathe out and hydrogen: $\mathrm{CO_2(g)} + 4\,\mathrm{H_2(g)} \rightarrow \mathrm{CH_4(g)} + 2\,\mathrm{H_2O(g)}$. From the given equations calculate $\Delta H$. How much heat must the cooling system remove if the reactor processes $1.000\,\mathrm{kg}$ of $\mathrm{CO_2}$?

**Podatki:**
(1) $\mathrm{H_2(g)} + \frac{1}{2}\,\mathrm{O_2(g)} \rightarrow \mathrm{H_2O(g)}$, $\Delta H_1 = -241.8\,\mathrm{kJ/mol}$
(2) $\mathrm{CH_4(g)} + 2\,\mathrm{O_2(g)} \rightarrow \mathrm{CO_2(g)} + 2\,\mathrm{H_2O(g)}$, $\Delta H_2 = -802.3\,\mathrm{kJ/mol}$
$m(\mathrm{CO_2}) = 1000\,\mathrm{g}$, $M(\mathrm{CO_2}) = 44.01\,\mathrm{g/mol}$
**Iščemo:** $\Delta H$ of the Sabatier reaction and the heat removed $Q$

:::formula
Hess's law: $\Delta H = 4\,\Delta H_1 - \Delta H_2$, then $Q = n\,|\Delta H|$
:::

**Rešitev:**

1. $\mathrm{CO_2}$ must be on the left, but in (2) it is on the right. So we reverse equation (2): $+802.3\,\mathrm{kJ/mol}$.
2. We need $4\,\mathrm{H_2}$ on the left, so we multiply (1) by 4: $4 \cdot (-241.8) = -967.2\,\mathrm{kJ/mol}$.
3. We add: $4\,\mathrm{H_2} + 2\,\mathrm{O_2} + \mathrm{CO_2} + 2\,\mathrm{H_2O} \rightarrow 4\,\mathrm{H_2O} + \mathrm{CH_4} + 2\,\mathrm{O_2}$. The oxygen and two molecules of water cancel, and the required equation is left.
4. $\Delta H = -967.2 + 802.3 = -164.9\,\mathrm{kJ/mol}$.
5. Amount of substance: $n(\mathrm{CO_2}) = \dfrac{1000}{44.01} \approx 22.72\,\mathrm{mol}$. The coefficient of $\mathrm{CO_2}$ is 1, so this is also the amount of reaction.
6. $Q = 22.72 \cdot 164.9 \approx 3746.5\,\mathrm{kJ}$.
7. Answer: the reaction is exothermic, $\Delta H = -164.9\,\mathrm{kJ/mol}$; for a kilogram of $\mathrm{CO_2}$ the cooling system must remove approximately $3.75\,\mathrm{MJ}$.

### Example 4: your turn

The first large rockets used ethanol as fuel. In a bomb calorimeter with heat capacity $C_\mathrm{cal} = 10.00\,\mathrm{kJ/K}$, $1.000\,\mathrm{g}$ of ethanol $\mathrm{C_2H_5OH}$ burns and the temperature rises by $2.970\,\mathrm{K}$. What is the enthalpy of combustion of ethanol? Neglect here the difference between the heat at constant volume and at constant pressure.

**Podatki:** $C_\mathrm{cal} = 10.00\,\mathrm{kJ/K}$, $m = 1.000\,\mathrm{g}$, $\Delta T = 2.970\,\mathrm{K}$, $M(\mathrm{C_2H_5OH}) = 46.07\,\mathrm{g/mol}$
**Iščemo:** the enthalpy of combustion $\Delta H$ per mole of ethanol

:::formula
$Q = C_\mathrm{cal}\,\Delta T$, $n = \dfrac{m}{M}$, $\Delta H = -\dfrac{Q}{n}$
:::

**Rešitev:**

1. The calorimeter absorbed $Q = 10.00 \cdot 2.970 = 29.70\,\mathrm{kJ}$.
2. Amount of ethanol: $n = \dfrac{1.000}{46.07} \approx 0.02171\,\mathrm{mol}$.
3. Now calculate $\Delta H$ yourself and watch the sign.

:::premisli
What is $\Delta H$?
---
$\Delta H = -\dfrac{29.70\,\mathrm{kJ}}{0.02171\,\mathrm{mol}} \approx -1368\,\mathrm{kJ/mol}$. The sign is minus because the calorimeter warmed up: the reaction gave off heat.
:::

## Pogoste napake

- **Reversed equation, same sign.** Anyone who reverses the equation and leaves $\Delta H$ negative is claiming that the decomposition of water releases heat too. That would be a source of energy from nothing. Always change the sign when you reverse.
- **A forgotten coefficient.** With enthalpies of formation a student adds up the $\Delta H_\mathrm{f}$ without multiplying by $\nu$, because the values in the table are “per mole”. The table applies to $1\,\mathrm{mol}$ of the substance, but the equation may contain more. Multiply each value by its coefficient.
- **Reactants minus products, or adding everything.** A change is always “final minus initial”, that is, products minus reactants. Elements in their standard form ($\mathrm{O_2}$, $\mathrm{N_2}$) have $\Delta H_\mathrm{f} = 0$, so there is no need to look for them in the table.
- **“The state of matter does not matter.”** $\mathrm{H_2O(l)}$ and $\mathrm{H_2O(g)}$ differ by $44.0\,\mathrm{kJ/mol}$. Before you take a value from the table, check the label (l) or (g).
- **The sign in calorimetry, and J instead of kJ.** The water warms up, so the reaction gave off heat and $\Delta H < 0$. $Q = m\,c\,\Delta T$ gives the result in J, but enthalpies are in kJ/mol: divide by 1000.

## Povzetek

- $\Delta H$ is the difference between the enthalpies of the products and the reactants; an exothermic reaction has $\Delta H < 0$, an endothermic one $\Delta H > 0$.
- A thermochemical equation applies to the amounts as written: multiplying the equation multiplies $\Delta H$, reversing it changes the sign, and the state of matter counts.
- The heat for a given amount of substance: $Q = \frac{n}{\nu}\,|\Delta H|$.
- $\Delta H = \sum \nu\,\Delta H_\mathrm{f}$ of the products minus that of the reactants; elements in their standard form have zero.
- Hess's law: enthalpy is a state function, so the $\Delta H$ of the overall reaction is the sum of the $\Delta H$ of the steps.
- Calorimetry: $Q = m\,c\,\Delta T$ or $Q = C_\mathrm{cal}\,\Delta T$, then $\Delta H = -\frac{Q}{n}$.

## Drugače: Na sliki

Think of enthalpy as the height of a floor in a building. Each substance lives on its own floor: the elements on the ground floor (zero), $\mathrm{CO_2}$ deep in the basement ($-393.5$), hydrazine on the first floor ($+50.6$).

- A reaction is a lift ride from the reactants' floor to the products' floor. $\Delta H$ is the difference in height.
- A ride down is exothermic, a ride up endothermic.
- Hess's law: if you stop on the way, the total difference in height is the same.
- Enthalpies of formation: any route can be taken via the ground floor. From the reactants' floor you ride to the ground floor ($-\sum \nu\,\Delta H_\mathrm{f}$ of the reactants), and from there to the products' floor ($+\sum \nu\,\Delta H_\mathrm{f}$ of the products).

## Drugače: Iz vsakdanjega življenja

Food packaging states the energy value, for example $1500\,\mathrm{kJ}$ per $100\,\mathrm{g}$. It is calculated from the composition of the food. The basis is measurements in a bomb calorimeter (the food is burned in oxygen and the rise in the temperature of the water is measured), corrected for the part that the body does not use.

The body does not burn food with a flame, but in a long chain of steps in the cells. Even so, it gets the same energy from glucose as glucose would give in a calorimeter, since the initial substances (glucose and oxygen) and the final ones ($\mathrm{CO_2}$ and water) are the same. This is Hess's law in your body. That is exactly why calorimeter measurements are the basis for the figure on the packaging.

## Preveri se

? Which statement about the enthalpy of reaction is correct?
- $\Delta H$ depends on the route by which we get from the reactants to the products.
~ Quite the opposite: enthalpy is a state function, so the route does not matter (Hess's law).
+ If we reverse the equation, $\Delta H$ keeps its absolute value but changes sign.
- The enthalpy of formation is the same for $\mathrm{H_2O(l)}$ and $\mathrm{H_2O(g)}$, because they are the same substance.
~ Steam has more enthalpy than the liquid; the difference is $44.0\,\mathrm{kJ/mol}$.
- If we multiply the equation by 2, $\Delta H$ stays the same, because the unit is kJ/mol.
~ kJ/mol means “per mole of reaction as written”. The doubled equation describes twice as much substance, so $\Delta H$ is twice as large.
> The reversed reaction is the way back between the same two states: the same difference in enthalpy, the opposite sign.

? Combustion to steam: $\Delta H(\mathrm{H_2}) = -241.8\,\mathrm{kJ/mol}$ for $\mathrm{H_2 + \frac{1}{2}O_2 \rightarrow H_2O}$, $\Delta H(\mathrm{CH_4}) = -802.3\,\mathrm{kJ/mol}$ for $\mathrm{CH_4 + 2\,O_2 \rightarrow CO_2 + 2\,H_2O}$. $M(\mathrm{H_2}) = 2.016\,\mathrm{g/mol}$, $M(\mathrm{CH_4}) = 16.04\,\mathrm{g/mol}$. Compare the fuels.
- Methane gives more heat per mole and per gram.
~ To get the value per gram you have to divide by the molar mass: hydrogen is very light, so there are many moles of it in a gram.
- Hydrogen gives more heat per mole and per gram.
~ Per mole methane gives more ($802.3$ versus $241.8\,\mathrm{kJ}$), since it burns to more products.
+ Methane gives more heat per mole, but hydrogen gives more per gram.
- Per gram they give the same, because both burn to water.
~ The carbon in methane adds mass; per gram you get $50.0\,\mathrm{kJ}$ from methane and $119.9\,\mathrm{kJ}$ from hydrogen.
> Per gram: hydrogen $\frac{241.8}{2.016} \approx 119.9\,\mathrm{kJ/g}$, methane $\frac{802.3}{16.04} \approx 50.0\,\mathrm{kJ/g}$. That is why rockets, where every kilogram counts, often use hydrogen.

? The solution for the combustion of hydrazine $\mathrm{N_2H_4(l) + O_2(g) \rightarrow N_2(g) + 2\,H_2O(g)}$ contains a mistake. In which step? Data: $\Delta H_\mathrm{f}(\mathrm{N_2H_4}) = +50.6$, $\Delta H_\mathrm{f}(\mathrm{H_2O, g}) = -241.8\,\mathrm{kJ/mol}$.
Step 1: products $2 \cdot (-241.8) + 0 = -483.6$. Step 2: reactants $50.6 + 0 = 50.6$. Step 3: $\Delta H = -483.6 + 50.6 = -433.0\,\mathrm{kJ/mol}$.
- In step 1: $\mathrm{N_2}$ does not contribute zero.
~ Nitrogen is an element in its standard form, so its enthalpy of formation really is zero. The step is correct.
- In step 2: oxygen should have an enthalpy of formation.
~ $\mathrm{O_2}$ is also an element in its standard form, so its contribution is zero.
+ In step 3: the reactants must be subtracted, not added.
- The solution is correct.
~ Adding the products and the reactants is a mistake: a change is final minus initial.
> The correct result is $\Delta H = -483.6 - 50.6 = -534.2\,\mathrm{kJ/mol}$.

? The MOXIE device on a Mars rover makes oxygen from carbon dioxide: $2\,\mathrm{CO_2(g)} \rightarrow 2\,\mathrm{CO(g)} + \mathrm{O_2(g)}$. From the diagram read off $\Delta H$ of this reaction in kJ/mol.
:::risba skica
opis: Enthalpy diagram with three levels. At the top C(s) + O₂ at 0 kJ/mol, in the middle CO(g) + ½ O₂ at −110.5 kJ/mol, at the bottom CO₂(g) at −393.5 kJ/mol. All values apply to 1 mol of carbon.
območje: 0; 0 .. 10; 8,5
enota: 30
črta: 3; 7,5 -> 8; 7,5 | siva debelo
črta: 3; 5,66 -> 8; 5,66 | oranžna debelo
črta: 3; 0,94 -> 8; 0,94 | modra debelo
napis: 5,5; 7,5 | C(s) + O_2 | nad
napis: 5,5; 5,66 | CO(g) + 1/2 O_2 | nad
napis: 5,5; 0,94 | CO_2(g) | nad
napis: 2,8; 7,5 | 0 | levo
napis: 2,8; 5,66 | −110,5 | levo
napis: 2,8; 0,94 | −393,5 | levo
napis: 0,3; 8,2 | H in kJ/mol | desno
:::
= 566 kJ/mol | 1
~ -566 | The reaction goes upwards from the bottom level ($\mathrm{CO_2}$), so it is endothermic and has a positive sign.
~ 283 | This is the difference for 1 mol of $\mathrm{CO_2}$. There are 2 mol in the equation, so double the value.
~ -283 | You forgot to double the value and reverse the sign: the way up is endothermic.
~ 393.5 | This is the difference to the elements, not to $\mathrm{CO}$.
> For 1 mol: $-110.5 - (-393.5) = +283.0\,\mathrm{kJ/mol}$. For 2 mol of $\mathrm{CO_2}$: $+566\,\mathrm{kJ/mol}$. That is why MOXIE needs a lot of electrical energy.

? A self-heating meal contains magnesium, which reacts with water: $\mathrm{Mg(s) + 2\,H_2O(l) \rightarrow Mg(OH)_2(s) + H_2(g)}$, $\Delta H = -352.9\,\mathrm{kJ/mol}$. How many grams of magnesium ($M = 24.31\,\mathrm{g/mol}$) do you need to warm $250\,\mathrm{g}$ of food by $60\,\mathrm{K}$? The food has $c = 4.18\,\mathrm{J/(g \cdot K)}$; neglect the losses.
= 4.32 g | 0.05
~ 0.178 | This is the amount of magnesium in mol. Multiply it by the molar mass as well.
~ 4319 | $Q$ was in J, but the enthalpy is in kJ/mol. Before dividing, convert $62\,700\,\mathrm{J} = 62.7\,\mathrm{kJ}$.
> $Q = 250 \cdot 4.18 \cdot 60 = 62\,700\,\mathrm{J} = 62.7\,\mathrm{kJ}$; $n = \frac{62.7}{352.9} \approx 0.1777\,\mathrm{mol}$; $m = 0.1777 \cdot 24.31 \approx 4.32\,\mathrm{g}$.

<<RACUN
kemija: 2 H2 + O2 -> 2 H2O
kemija: H2 + O2 -> H2O2
kemija: 2 H2O2 -> 2 H2O + O2
kemija: 3 N2H4 -> 4 NH3 + N2
kemija: CH4 + 2 O2 -> CO2 + 2 H2O
kemija: CO2 + 4 H2 -> CH4 + 2 H2O
kemija: C2H5OH + 3 O2 -> 2 CO2 + 3 H2O
kemija: N2H4 + O2 -> N2 + 2 H2O
kemija: 2 CO2 -> 2 CO + O2
kemija: Mg + 2 H2O -> Mg(OH)2 + H2
molska: H2 | 2.016
molska: CO2 | 44.01
molska: C2H5OH | 46.07
molska: CH4 | 16.04
vrednost: -187.8-98.0 | -285.8
vrednost: -285.8-(-241.8) | -44.0
vrednost: 1000/2.016 | 496.0
vrednost: 1000/2.016/2*483.6 | 1.20e5
vrednost: 4*(-45.9)-3*50.6 | -335.4
vrednost: (4*(-45.9)-3*50.6)/3 | -111.8
vrednost: 4*(-241.8)+802.3 | -164.9
vrednost: -74.8+2*(-241.8)-(-393.5) | -164.9
vrednost: 1000/44.01*164.9 | ≈3747
vrednost: 100*4.18*5.0 | 2090
vrednost: 10.00*2.970 | 29.70
vrednost: -29.70/(1.000/46.07) | ≈-1368
vrednost: 241.8/2.016 | 119.9
vrednost: 802.3/16.04 | 50.0
vrednost: 2*(-241.8)-50.6 | -534.2
vrednost: 2*(-110.5)-2*(-393.5) | 566
vrednost: 250*4.18*60/1000/352.9*24.31 | 4.32
>>

:::simboli
\Delta H | enthalpy of reaction | \Delta H = -\frac{Q}{n} | kJ/mol | per mole of reaction as written
\Delta H_\mathrm{f} | standard enthalpy of formation | | kJ/mol | zero for elements in their standard form
\nu | coefficient of the substance in the equation | | – |
\Delta H_1, \Delta H_2 | enthalpies of reaction of the individual steps | | kJ/mol |
Q | heat | Q = m\,c\,\Delta T | kJ | or J with $Q = m\,c\,\Delta T$
m | mass | m = n\,M | g |
c | specific heat capacity | | J/(g\cdot K) | for water $4.18$
\Delta T | change in temperature | | K | the same in K and °C
n | amount of substance | n = \frac{m}{M} | mol |
M | molar mass | | g/mol |
C_\mathrm{cal} | heat capacity of the calorimeter | C_\mathrm{cal} = \frac{Q}{\Delta T} | kJ/K |
:::
