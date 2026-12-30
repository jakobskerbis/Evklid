---
izvirnik: d75514429017
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The battery of your phone says $4000\,\mathrm{mAh}$ and $3.85\,\mathrm{V}$. That is about $55\,\mathrm{kJ}$ of energy, enough for a day of browsing and messaging. The main engines of the rockets that carried astronauts into space got their energy from the reaction of hydrogen with oxygen. How much hydrogen would such an engine have to burn to release as much energy as there is in your full battery? A kilogram? A gram?

The answer is surprisingly small, and you will calculate it yourself in the last example. For that you need to know how a chemist writes down how much heat a reaction gives out or takes in. Engineers use the same knowledge when choosing rocket fuel, in cold packs for sports injuries and in hand warmers.

## Razlaga

We build up the material in parts. After each part there is a short question for you to check whether you understand it.

**1. System and surroundings.** The substances that react are called the **system**. Everything else (the test tube, the air, your hand) is the **surroundings**. During a reaction, energy can pass between the system and the surroundings, most often as **heat**.

**Preveri:** When a match burns, what is the system? *Odgovor: the substances on the match head and the wood that are burning, and the oxygen that reacts with them.*

**2. Exothermic reactions.** A reaction in which the system **gives out** heat to the surroundings is **exothermic** (Greek *exo* = out). The surroundings warm up. Every fire is like this, and so are the neutralisation of an acid with a base and the reaction of hydrogen with oxygen in a rocket engine.

**Preveri:** During a reaction in a beaker the beaker warms up. Is the reaction exothermic? *Odgovor: yes, heat went from the system into the beaker.*

**3. Endothermic reactions.** A reaction in which the system **takes in** heat from the surroundings is **endothermic** (*endo* = in). If we do not supply it with energy, the surroundings cool down. A first-aid cold pack contains ammonium nitrate. When you squeeze the pack, the salt inside it dissolves in water and the pack becomes ice-cold. The decomposition of limestone, which has to be heated strongly, is also endothermic.

**Preveri:** What happens to the temperature of water in which an endothermic reaction is taking place? *Odgovor: it falls, because the water gives heat to the system.*

The most important endothermic reaction on Earth is **photosynthesis**. Plants make glucose and oxygen from carbon dioxide and water:

$$\begin{aligned} &\mathrm{6\,CO_2(g) + 6\,H_2O(l)} \\ &\rightarrow \mathrm{C_6H_{12}O_6(s) + 6\,O_2(g)} \end{aligned}$$

The energy the reaction needs comes from sunlight, which is absorbed by chlorophyll. The products have more stored energy than the reactants: the Sun's energy is stored in glucose. In cellular respiration in your cells the reverse, exothermic reaction takes place and this energy is released. You will calculate how much energy this is at the end, in “Check yourself”.

:::premisli
The burning of a match is exothermic. Why do you still have to strike it on the box before it lights?
---
The reaction must first be “started”: the particles have to get enough energy for the old bonds to begin breaking. This is the **activation energy**. Friction supplies it, and then the heat released keeps the burning going by itself. Whether a reaction is exothermic has nothing to do with whether it needs lighting.
:::

**4. Enthalpy.** Every substance has energy stored in it, which at constant pressure we call **enthalpy** $H$. We cannot measure the enthalpy itself, but we can measure its **change** during a reaction. This is the **enthalpy of reaction** $\Delta H$:

$$\Delta H = H(\text{products}) - H(\text{reactants})$$

In an exothermic reaction the products have less enthalpy than the reactants; the difference has gone into the surroundings. So $\Delta H < 0$. In an endothermic reaction the products have more enthalpy, so $\Delta H > 0$. The sign therefore describes the system: a minus means that the system has lost energy.

:::risba skica
opis: Two energy diagrams. Higher in the picture means greater enthalpy H. On the left an exothermic reaction: the reactants are at the top, the products at the bottom, the arrow ΔH points down, ΔH is less than zero. On the right an endothermic reaction: the reactants are at the bottom, the products at the top, the arrow ΔH points up, ΔH is greater than zero.
območje: 0; 0 .. 10; 6
enota: 30
napis: 2,5; 5,6 | exothermic | sredina | debelo
napis: 7,5; 5,6 | endothermic | sredina | debelo
črta: 0,5; 4,5 -> 2; 4,5 | modra
napis: 1,25; 4,5 | reactants | nad
črta: 2; 4,5 -> 3,75; 4,5 | črtkano
črta: 3; 1,5 -> 4,5; 1,5 | oranžna
napis: 3,75; 1,5 | products | pod
puščica: 3,75; 4,5 -> 3,75; 1,6 | ΔH < 0 | levo | rdeča
črta: 5,5; 1,5 -> 7; 1,5 | modra
napis: 6,25; 1,5 | reactants | pod
črta: 7; 1,5 -> 8,75; 1,5 | črtkano
črta: 8; 4,5 -> 9,5; 4,5 | oranžna
napis: 8,75; 4,5 | products | nad
puščica: 8,75; 1,5 -> 8,75; 4,4 | ΔH > 0 | levo | zelena
:::

**Preveri:** For the decomposition of limestone $\Delta H = +178\,\mathrm{kJ}$. Are the products higher or lower than the reactants on the diagram? *Odgovor: higher, because $\Delta H$ is positive.*

**5. Thermochemical equation.** A balanced equation with state symbols and with $\Delta H$ is called a **thermochemical equation**. For example, the combustion of hydrogen in a rocket engine, where water vapour forms:

$$\mathrm{2\,H_2(g) + O_2(g) \rightarrow 2\,H_2O(g)}$$

with $\Delta H = -484\,\mathrm{kJ}$. This value holds for the **amounts shown by the coefficients**: when $2\,\mathrm{mol}$ of hydrogen burn with $1\,\mathrm{mol}$ of oxygen, $484\,\mathrm{kJ}$ is released. If twice as much burns, twice as much heat is released. You get the heat $Q$ for any amount $n$ of a substance that has the coefficient $\nu$ (the Greek letter “nu”) in the equation like this:

$$Q = \frac{n}{\nu} \cdot |\Delta H|$$

You already know the quotient $\frac{n}{\nu}$ from stoichiometry. It tells you “how many times” the reaction has taken place compared with the equation.

**Preveri:** How much heat is released when $4\,\mathrm{mol}$ of hydrogen burn? *Odgovor: $Q = \frac{4}{2} \cdot 484\,\mathrm{kJ} = 968\,\mathrm{kJ}$.*

:::premisli
On the International Space Station oxygen for breathing is obtained from liquid water by electrolysis: $\mathrm{2\,H_2O(l) \rightarrow 2\,H_2(g) + O_2(g)}$. For the formation of **liquid** water from hydrogen and oxygen $\Delta H = -572\,\mathrm{kJ}$ (more than for vapour, because the heat of condensation is released as well). Predict $\Delta H$ for the electrolysis and explain.
---
$\Delta H = +572\,\mathrm{kJ}$. The reverse reaction has $\Delta H$ of the same size with the opposite sign. If the decomposition of water needed less energy than was released when it formed, the cycle “decompose, then burn” would give us energy out of nothing.
:::

**6. Where the energy comes from: bonds.** In a reaction, bonds in the reactants break and new ones form in the products. To **break** bonds, energy has to be **supplied**; when bonds **form**, energy is **released**. If the new bonds together release more than it cost to break the old ones, the reaction is exothermic. If they release less, it is endothermic.

**Preveri:** Is energy released when bonds break? *Odgovor: no, it is used up. It is released when bonds form.*

In the simulation below, “Enthalpy of reaction and activation energy”, choose first the combustion of methane, then the decomposition of limestone. Watch which way the arrow $\Delta H$ points and what sign it has. Then switch on a catalyst (a substance that speeds up the reaction): the “hill” of the activation energy (the energy needed to start, as with the match) becomes lower, but $\Delta H$ stays the same.

**7. Standard enthalpy of formation.** $\Delta H$ depends somewhat on pressure and temperature, so tables give values at **standard conditions**: $100\,\mathrm{kPa}$ and usually $25\,^\circ\mathrm{C}$. The sign $^\circ$ on $\Delta H$ means “standard”. The **standard state** of a substance is its pure, most stable form at these conditions: oxygen as $\mathrm{O_2(g)}$, carbon as graphite $\mathrm{C(s)}$, bromine as $\mathrm{Br_2(l)}$, water as $\mathrm{H_2O(l)}$.

The **standard enthalpy of formation** $\Delta H_\mathrm{tv}^\circ$ is the enthalpy of reaction for the formation of **$1\,\mathrm{mol}$ of a compound from its elements** in their standard states (in international sources $\Delta H_\mathrm{f}^\circ$). The unit is $\mathrm{kJ/mol}$, per mole of the compound formed. The thermochemical equation for the formation of water is:

$$\mathrm{H_2(g) + \tfrac{1}{2}\,O_2(g) \rightarrow H_2O(l)}$$

with $\Delta H_\mathrm{tv}^\circ(\mathrm{H_2O, l}) = -285.8\,\mathrm{kJ/mol}$. The fractional coefficient is correct here: there must be exactly $1\,\mathrm{mol}$ of the product, and the reactants must be only elements in their standard states.

For an **element in its standard state** $\Delta H_\mathrm{tv}^\circ = 0$: $\mathrm{O_2(g)}$ forms from $\mathrm{O_2(g)}$, so nothing changes. Other forms of the same element have a value different from zero, for example ozone $\mathrm{O_3(g)}$ or diamond.

**Preveri:** What is $\Delta H_\mathrm{tv}^\circ$ for $\mathrm{N_2(g)}$? *Odgovor: $0$, because nitrogen is an element in its standard state.*

The **standard enthalpy of reaction** $\Delta H_\mathrm{r}^\circ$ applies to any reaction at standard conditions, exactly as it is written, with all the coefficients. The enthalpy of formation is a special case of it: a single product, $1\,\mathrm{mol}$, from elements. The equation $\mathrm{2\,H_2(g) + O_2(g) \rightarrow 2\,H_2O(l)}$ is therefore not a formation equation, because $2\,\mathrm{mol}$ of water form. Its enthalpy of reaction is twice the enthalpy of formation: $2 \cdot (-285.8) = -571.6$, so $-571.6\,\mathrm{kJ}$, rounded to $-572\,\mathrm{kJ}$ as above. The combustion of methane is not a formation reaction either, because methane is among the reactants, and these may only be elements.

The enthalpies of formation of all substances are measured from the same starting point, from the elements with the value $0$. So you can calculate the enthalpy of any reaction from a table: the sum for the products minus the sum for the reactants, with each value multiplied by the coefficient $\nu$ from the equation.

$$\begin{aligned} \Delta H_\mathrm{r}^\circ = {} & \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{products}) \\ & - \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{reactants}) \end{aligned}$$

This is the same idea as the formula for $\Delta H$ in point 4: the enthalpy of formation is the “height” of a substance on the energy diagram, measured from the elements. Read the coefficient as an amount in moles, so the result is in $\mathrm{kJ}$.

## Rešeni primeri

### Example 1: a cold pack

A cold pack contains $40\,\mathrm{g}$ of ammonium nitrate. When it dissolves, the following takes place:

$$\mathrm{NH_4NO_3(s) \rightarrow NH_4^+(aq) + NO_3^-(aq)}$$

with $\Delta H = +26\,\mathrm{kJ}$. Is the process exothermic or endothermic, and how much heat does it take in from the surroundings?

**Podatki:** $m(\mathrm{NH_4NO_3}) = 40\,\mathrm{g}$, $M(\mathrm{NH_4NO_3}) = 80\,\mathrm{g/mol}$, $\Delta H = +26\,\mathrm{kJ}$, $\nu = 1$
**Iščemo:** type of process and heat $Q$

:::formula
$n = \dfrac{m}{M}$, then $Q = \dfrac{n}{\nu} \cdot |\Delta H|$
:::

**Rešitev:**

1. $\Delta H$ is positive, so the process is endothermic: the system takes in heat.
2. Amount: $n = \dfrac{40\,\mathrm{g}}{80\,\mathrm{g/mol}} = 0.5\,\mathrm{mol}$.
3. Heat: $Q = \dfrac{0.5}{1} \cdot 26\,\mathrm{kJ} = 13\,\mathrm{kJ}$.
4. Answer: the dissolving is endothermic. The pack takes $13\,\mathrm{kJ}$ of heat from its surroundings, and so from the injured ankle too, which is why it cools.

### Example 2: a kilogram of rocket fuel

A rocket engine burns $1\,\mathrm{kg}$ of hydrogen. How much heat is released?

$$\mathrm{2\,H_2(g) + O_2(g) \rightarrow 2\,H_2O(g)}$$

**Podatki:** $m(\mathrm{H_2}) = 1\,\mathrm{kg} = 1000\,\mathrm{g}$, $M(\mathrm{H_2}) = 2.0\,\mathrm{g/mol}$, $\Delta H = -484\,\mathrm{kJ}$, $\nu(\mathrm{H_2}) = 2$
**Iščemo:** heat released $Q$

:::formula
$n = \dfrac{m}{M}$, then $Q = \dfrac{n}{\nu} \cdot |\Delta H|$
:::

**Rešitev:**

1. The mass in grams, because the molar mass is in g/mol: $n(\mathrm{H_2}) = \dfrac{1000\,\mathrm{g}}{2.0\,\mathrm{g/mol}} = 500\,\mathrm{mol}$.
2. Hydrogen has the coefficient $2$ in the equation, so the reaction takes place $\dfrac{500}{2} = 250$ times.
3. $Q = 250 \cdot 484\,\mathrm{kJ} = 121\,000\,\mathrm{kJ}$.
4. Answer: $121\,000\,\mathrm{kJ}$ ($121\,\mathrm{MJ}$) of heat is released. The negative $\Delta H$ means that this energy is released. It first heats the water vapour formed to a very high temperature, and the vapour then flows out of the nozzle at high speed and pushes the rocket.

### Example 3: oxygen for an astronaut

An astronaut on the space station uses $840\,\mathrm{g}$ of oxygen per day. The oxygen is obtained by the electrolysis of water. For the formation of liquid water $\mathrm{2\,H_2(g) + O_2(g) \rightarrow 2\,H_2O(l)}$ the enthalpy of reaction is $\Delta H = -572\,\mathrm{kJ}$. What is the minimum energy that must be supplied per day for one astronaut's oxygen?

**Podatki:** $m(\mathrm{O_2}) = 840\,\mathrm{g}$, $M(\mathrm{O_2}) = 32\,\mathrm{g/mol}$, for the formation of water $\Delta H = -572\,\mathrm{kJ}$
**Iščemo:** energy supplied $Q$ for the electrolysis

:::formula
The reversed equation has the opposite sign of $\Delta H$, then $n = \dfrac{m}{M}$ and $Q = \dfrac{n}{\nu} \cdot |\Delta H|$
:::

**Rešitev:**

1. Electrolysis is the reverse reaction: $\mathrm{2\,H_2O(l) \rightarrow 2\,H_2(g) + O_2(g)}$, so $\Delta H = +572\,\mathrm{kJ}$. The reaction is endothermic; it gets its energy from the station's solar cells.
2. Amount of oxygen: $n(\mathrm{O_2}) = \dfrac{840\,\mathrm{g}}{32\,\mathrm{g/mol}} = 26.25\,\mathrm{mol}$.
3. Oxygen has the coefficient $1$ in this equation: $Q = 26.25 \cdot 572\,\mathrm{kJ} = 15\,015\,\mathrm{kJ}$.
4. Answer: at least about $15\,000\,\mathrm{kJ}$ ($15\,\mathrm{MJ}$) must be supplied per day. In reality more, because the device loses some of the energy as heat.

### Example 4: your turn

Let us return to the question from the introduction. How many grams of hydrogen must burn in a rocket engine to release $55\,\mathrm{kJ}$, as much energy as there is in a phone battery?

**Podatki:** $Q = 55\,\mathrm{kJ}$, $\Delta H = -484\,\mathrm{kJ}$ for $\mathrm{2\,H_2(g) + O_2(g) \rightarrow 2\,H_2O(g)}$, $\nu(\mathrm{H_2}) = 2$, $M(\mathrm{H_2}) = 2.0\,\mathrm{g/mol}$
**Iščemo:** mass $m(\mathrm{H_2})$

:::formula
$n = \dfrac{\nu \cdot Q}{|\Delta H|}$, then $m = n \cdot M$
:::

**Rešitev:**

1. From $Q = \dfrac{n}{\nu} \cdot |\Delta H|$ we express the amount: $n = \dfrac{\nu \cdot Q}{|\Delta H|}$.
2. Substitute the data, calculate $n$, then the mass. Check:

:::premisli
What is $n(\mathrm{H_2})$ and what is $m(\mathrm{H_2})$?
---
$n = \dfrac{2 \cdot 55}{484}\,\mathrm{mol} \approx 0.227\,\mathrm{mol}$ and $m = 0.227\,\mathrm{mol} \cdot 2.0\,\mathrm{g/mol} \approx 0.45\,\mathrm{g}$. Less than half a gram of hydrogen releases as much energy as a full phone battery.
:::

### Example 5: combustion of methane from a table

From the standard enthalpies of formation, calculate the standard enthalpy of reaction for the combustion of methane in which liquid water forms:

$$\begin{aligned} &\mathrm{CH_4(g) + 2\,O_2(g)} \\ &\rightarrow \mathrm{CO_2(g) + 2\,H_2O(l)} \end{aligned}$$

**Podatki:** $\Delta H_\mathrm{tv}^\circ(\mathrm{CH_4, g}) = -74.8\,\mathrm{kJ/mol}$, $\Delta H_\mathrm{tv}^\circ(\mathrm{CO_2, g}) = -393.5\,\mathrm{kJ/mol}$, $\Delta H_\mathrm{tv}^\circ(\mathrm{H_2O, l}) = -285.8\,\mathrm{kJ/mol}$, $\Delta H_\mathrm{tv}^\circ(\mathrm{O_2, g}) = 0$ (element in its standard state)
**Iščemo:** standard enthalpy of reaction $\Delta H_\mathrm{r}^\circ$

:::formula
$$\begin{aligned} \Delta H_\mathrm{r}^\circ = {} & \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{products}) \\ & - \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{reactants}) \end{aligned}$$
:::

**Rešitev:**

1. Products, each with its own coefficient. Water: $2 \cdot (-285.8) = -571.6$. Together with $\mathrm{CO_2}$: $-393.5 - 571.6 = -965.1$, so $-965.1\,\mathrm{kJ}$.
2. Reactants: $1 \cdot (-74.8) + 2 \cdot 0 = -74.8$, so $-74.8\,\mathrm{kJ}$. Oxygen is an element, so it contributes nothing.
3. Difference: $-965.1 - (-74.8) = -890.3$, so $\Delta H_\mathrm{r}^\circ = -890.3\,\mathrm{kJ}$. Watch the double minus: subtracting a negative number means adding.
4. Answer: $\Delta H_\mathrm{r}^\circ = -890.3\,\mathrm{kJ}$. The reaction is exothermic; the combustion of $1\,\mathrm{mol}$ of methane releases about $890\,\mathrm{kJ}$. Methane is the main component of natural gas.

## Pogoste napake

- **“Heat is released, so $\Delta H$ is positive.”** The sign describes the system, not the surroundings. The system has lost energy, so in an exothermic reaction $\Delta H < 0$. A minus means “gone from the system”.
- **“An endothermic reaction gives out cold.”** Cold is not a substance that can flow. The surroundings cool down because the reaction **takes** heat from them. Correct: in an endothermic reaction heat flows from the surroundings into the system.
- **$\Delta H$ regardless of the amount.** $\Delta H = -484\,\mathrm{kJ}$ is for $2\,\mathrm{mol}$ of hydrogen, as the coefficient shows. If you take $484\,\mathrm{kJ}$ for each mole of hydrogen, you get twice too much heat. Always take $\dfrac{n}{\nu}$ into account.
- **“An exothermic reaction starts by itself.”** Methane on a hob does not catch fire without a spark, even though its combustion is exothermic. Lighting it supplies the activation energy. $\Delta H$ tells you how much energy is released in the end, not whether the reaction starts at all.
- **“When a bond breaks, energy is released.”** Just the opposite: breaking bonds uses energy. The energy of a fuel is released because new, stronger bonds form in $\mathrm{CO_2}$ and $\mathrm{H_2O}$.

## Povzetek

- The system is the substances that react; the surroundings are everything else. Energy passes between them as heat.
- An exothermic reaction gives out heat, the surroundings warm up, $\Delta H < 0$. An endothermic one takes in heat, the surroundings cool down, $\Delta H > 0$.
- Enthalpy of reaction: $\Delta H = H(\text{products}) - H(\text{reactants})$.
- $\Delta H$ in a thermochemical equation holds for the amounts shown by the coefficients. Heat for the amount $n$: $Q = \dfrac{n}{\nu} \cdot |\Delta H|$.
- The reverse reaction has the opposite sign of $\Delta H$.
- Breaking bonds uses energy, forming bonds releases it; the sign of $\Delta H$ depends on the difference.
- The activation energy is needed to start a reaction and is not the same as $\Delta H$.
- The **standard enthalpy of formation** $\Delta H_\mathrm{tv}^\circ$ is for the formation of $1\,\mathrm{mol}$ of a compound from its elements in their standard states; for an element in its standard state it is $0$. From a table:

$$\begin{aligned} \Delta H_\mathrm{r}^\circ = {} & \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{products}) \\ & - \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{reactants}) \end{aligned}$$

## Drugače: Na sliki

Think of the reaction of hydrogen with oxygen as an energy account in two steps. First, all the bonds in $2\,\mathrm{mol}$ of $\mathrm{H_2}$ and in $1\,\mathrm{mol}$ of $\mathrm{O_2}$ have to be broken. Then $\mathrm{O{-}H}$ bonds form in $2\,\mathrm{mol}$ of water, two in each molecule.

:::risba stolpci
opis: A bar chart of the energy in the reaction of 2 H₂ + O₂ to 2 H₂O. The bar “breaking bonds” is 1370 kJ high, the bar “forming bonds” 1852 kJ.
podnapis: Bond energy in the combustion of hydrogen (water vapour)
os: energy in kJ
korak: 400
stolpec: breaking bonds | 1370
stolpec: forming bonds | 1852
:::

The right-hand bar is higher: the new bonds release about $480\,\mathrm{kJ}$ more than the old ones cost. This surplus goes into the surroundings, so the reaction is exothermic. In an endothermic reaction the left-hand bar would be higher, and the surroundings would have to supply the difference.

The energy diagram from the explanation says the same thing in a different way: the reactants are “on the shelf”, the products “on the floor”. When a stone falls off the shelf, it gives out energy. But for it to fall at all, you first have to lift it slightly over the edge. That is the activation energy.

## Drugače: Bolj natančno

Enthalpy is defined so that at **constant pressure** $\Delta H$ is exactly equal to the heat the system exchanges with the surroundings. Most reactions in open containers and in the atmosphere take place at constant pressure, so $\Delta H$ is a practical measure.

The state of matter counts. For the formation of **liquid** water $\Delta H = -572\,\mathrm{kJ}$, for the formation of **water vapour** $-484\,\mathrm{kJ}$. The difference of $88\,\mathrm{kJ}$ is the heat released when $2\,\mathrm{mol}$ of vapour condense. That is why we always write $\mathrm{(s)}$, $\mathrm{(l)}$, $\mathrm{(g)}$ or $\mathrm{(aq)}$ in a thermochemical equation.

From average bond energies ($\mathrm{H{-}H}$ $436\,\mathrm{kJ/mol}$, $\mathrm{O{=}O}$ $498\,\mathrm{kJ/mol}$, $\mathrm{O{-}H}$ $463\,\mathrm{kJ/mol}$) you can estimate $\Delta H \approx 1370\,\mathrm{kJ} - 1852\,\mathrm{kJ} = -482\,\mathrm{kJ}$, which agrees well with the measured value for vapour. The estimate is only approximate, because bond energies are averages from different molecules.

In tables the enthalpy of reaction is often given in $\mathrm{kJ/mol}$, which means “per mole of reaction”, that is, for the amounts in the equation. It is also often written as $\Delta H^\circ$ or $\Delta H_\mathrm{r}^\circ$ (standard enthalpy of reaction, point 7) when it applies at standard conditions.

## Preveri se

? Limestone decomposes only if we heat it strongly: $\mathrm{CaCO_3(s) \rightarrow CaO(s) + CO_2(g)}$, $\Delta H = +178\,\mathrm{kJ}$. Which description of the energy diagram fits this reaction?
- The products are lower than the reactants, the arrow $\Delta H$ points down.
~ An exothermic reaction with a negative $\Delta H$ has a diagram like this. Here $\Delta H$ is positive.
+ The products are higher than the reactants, the arrow $\Delta H$ points up.
- The products and reactants are at the same height, because mass is conserved in a reaction.
~ Mass is conserved, but the enthalpy changes. It is exactly this change that is $\Delta H$.
> A positive $\Delta H$ means that the products have more enthalpy than the reactants. They are higher on the diagram, and the arrow points up.

? The combustion of $1\,\mathrm{mol}$ of methane releases $890\,\mathrm{kJ}$. About how much heat does $1\,\mathrm{kg}$ of methane ($M = 16\,\mathrm{g/mol}$) give?
- About $900\,\mathrm{kJ}$.
~ $890\,\mathrm{kJ}$ is for one mole, not for any mass. A kilogram of methane is many moles.
- About $14\,000\,\mathrm{kJ}$.
~ Here $890$ has been multiplied by the molar mass $16$. You get the amount by dividing: $1000 : 16$.
- About $890\,000\,\mathrm{kJ}$.
~ Here each gram counts as one mole. A mole of methane is $16\,\mathrm{g}$, so there are $16$ times fewer moles.
+ About $56\,000\,\mathrm{kJ}$.
> $n = \dfrac{1000\,\mathrm{g}}{16\,\mathrm{g/mol}} = 62.5\,\mathrm{mol}$, $Q = 62.5 \cdot 890\,\mathrm{kJ} \approx 56\,000\,\mathrm{kJ}$.

? Why does a cold pack with ammonium nitrate become cold?
- Because cold is released on dissolving.
~ Cold is not a substance or an energy that could be released. Cooling means that heat has flowed away.
- Because dissolving is exothermic.
~ In an exothermic process the pack would warm up, like a hand warmer.
+ Because dissolving takes in heat from the surroundings, which therefore cool down.
- Because bonds break on dissolving and this releases energy.
~ Breaking bonds uses energy, it does not release it.
> The dissolving of ammonium nitrate is endothermic ($\Delta H > 0$). Heat flows from the water and the skin into the system, so the pack is cold.

? For $\mathrm{2\,H_2(g) + O_2(g) \rightarrow 2\,H_2O(g)}$ the enthalpy of reaction is $\Delta H = -484\,\mathrm{kJ}$. In a test of a rocket engine $121\,\mathrm{kJ}$ was released. How many moles of hydrogen burned?
- $0.25\,\mathrm{mol}$
~ Here $484\,\mathrm{kJ}$ has been taken for one mole of hydrogen. But it is for $2\,\mathrm{mol}$, as the coefficient shows.
- $4\,\mathrm{mol}$
~ This is $484 : 121$, the quotient is upside down. Less than $484\,\mathrm{kJ}$ was released, so less than $2\,\mathrm{mol}$ burned.
+ $0.5\,\mathrm{mol}$
> $n = \dfrac{\nu \cdot Q}{|\Delta H|} = \dfrac{2 \cdot 121}{484}\,\mathrm{mol} = 0.5\,\mathrm{mol}$.

? A self-heating can for mountaineers heats by the reaction $\mathrm{CaO(s) + H_2O(l) \rightarrow Ca(OH)_2(s)}$, $\Delta H = -65\,\mathrm{kJ}$. How many grams of calcium oxide ($M = 56\,\mathrm{g/mol}$) do you need for $130\,\mathrm{kJ}$ of heat?
- $56\,\mathrm{g}$
~ This is one mole, which gives only $65\,\mathrm{kJ}$. For twice as much heat you need two moles.
- $28\,\mathrm{g}$
~ Here the ratio is the wrong way round ($65 : 130$). More heat requires more substance, not less.
- $2\,\mathrm{g}$
~ $2$ is the amount in moles, not the mass. You have to multiply it by the molar mass.
+ $112\,\mathrm{g}$
> $n = \dfrac{130}{65}\,\mathrm{mol} = 2\,\mathrm{mol}$, $m = 2\,\mathrm{mol} \cdot 56\,\mathrm{g/mol} = 112\,\mathrm{g}$.

? A gas burner burns propane: $\mathrm{C_3H_8(g) + 5\,O_2(g) \rightarrow 3\,CO_2(g) + 4\,H_2O(l)}$, $\Delta H = -2220\,\mathrm{kJ}$. How much heat is released when $22\,\mathrm{g}$ of propane ($M = 44\,\mathrm{g/mol}$) burns? Enter the result in kJ.
= 1110 kJ | 5
~ 48840 | You do not multiply the enthalpy by the mass. $\Delta H$ is for the amount in the equation, so first calculate $n = \dfrac{m}{M}$.
~ 4440 | You calculated the amount the wrong way round. It is $n = \dfrac{m}{M} = \dfrac{22}{44}\,\mathrm{mol}$, not $\dfrac{M}{m}$.
> $n = \dfrac{22\,\mathrm{g}}{44\,\mathrm{g/mol}} = 0.50\,\mathrm{mol}$, $Q = \dfrac{n}{\nu} \cdot |\Delta H| = \dfrac{0.50}{1} \cdot 2220\,\mathrm{kJ} = 1110\,\mathrm{kJ}$.

? For the synthesis of ammonia $\mathrm{N_2(g) + 3\,H_2(g) \rightarrow 2\,NH_3(g)}$, $\Delta H = -92\,\mathrm{kJ}$. How much heat must we supply for $6.8\,\mathrm{g}$ of ammonia ($M = 17\,\mathrm{g/mol}$) to decompose into nitrogen and hydrogen? Enter the result in kJ.
= 18.4 kJ | 0.1
~ 36.8 | You forgot to divide by the coefficient: $\Delta H$ is for $2\,\mathrm{mol}$ of ammonia.
~ -18.4 | In the decomposition we supply heat; the reverse reaction has $\Delta H = +92\,\mathrm{kJ}$, so the heat supplied is positive.
> Decomposition is the reverse reaction with $\Delta H = +92\,\mathrm{kJ}$ for $2\,\mathrm{mol}$ of $\mathrm{NH_3}$. $n = \dfrac{6.8\,\mathrm{g}}{17\,\mathrm{g/mol}} = 0.40\,\mathrm{mol}$, $Q = \dfrac{0.40}{2} \cdot 92\,\mathrm{kJ} = 18.4\,\mathrm{kJ}$.

? Which thermochemical equation represents the standard enthalpy of formation of ethanol $\mathrm{C_2H_5OH(l)}$?
- $\mathrm{4\,C(s) + 6\,H_2(g) + O_2(g) \rightarrow 2\,C_2H_5OH(l)}$
~ $2\,\mathrm{mol}$ of ethanol form. The enthalpy of formation is for exactly $1\,\mathrm{mol}$ of product.
- $\mathrm{2\,C(s) + 6\,H(g) + O(g) \rightarrow C_2H_5OH(l)}$
~ Free H and O atoms are not the standard state. At $25\,^\circ\mathrm{C}$ hydrogen and oxygen are the diatomic gases $\mathrm{H_2(g)}$ and $\mathrm{O_2(g)}$.
+ $\mathrm{2\,C(s) + 3\,H_2(g) + \tfrac{1}{2}\,O_2(g) \rightarrow C_2H_5OH(l)}$
- $\mathrm{C_2H_5OH(l) + 3\,O_2(g) \rightarrow 2\,CO_2(g) + 3\,H_2O(l)}$
~ This is the combustion of ethanol. In a formation reaction ethanol is the product, and the reactants are only elements.
> Formation reaction: $1\,\mathrm{mol}$ of the compound forms from the elements in their standard states, carbon as graphite $\mathrm{C(s)}$, hydrogen $\mathrm{H_2(g)}$ and oxygen $\mathrm{O_2(g)}$. A fractional coefficient is therefore allowed.

? Calculate the standard enthalpy of reaction for photosynthesis $\mathrm{6\,CO_2(g) + 6\,H_2O(l) \rightarrow C_6H_{12}O_6(s) + 6\,O_2(g)}$. Standard enthalpies of formation: $\mathrm{CO_2(g)}$ $-393.5\,\mathrm{kJ/mol}$, $\mathrm{H_2O(l)}$ $-285.8\,\mathrm{kJ/mol}$, $\mathrm{C_6H_{12}O_6(s)}$ $-1273.3\,\mathrm{kJ/mol}$. Enter the result in kJ.
= 2802.5 kJ | 2
~ -2802.5 | You subtracted in the wrong order. It is “products minus reactants”; photosynthesis is endothermic, so $\Delta H_\mathrm{r}^\circ$ is positive.
~ -594 | You forgot the coefficients. Carbon dioxide and water have the coefficient $6$ in the equation.
~ -5349.1 | You added the sum for the reactants instead of subtracting it.
> Reactants: $6 \cdot (-393.5) + 6 \cdot (-285.8) = -4075.8$, so $-4075.8\,\mathrm{kJ}$. Products: $-1273.3\,\mathrm{kJ}$, oxygen contributes $0$. $\Delta H_\mathrm{r}^\circ = -1273.3 - (-4075.8) = 2802.5$, so $+2802.5\,\mathrm{kJ}$. Photosynthesis is endothermic; it gets its energy from sunlight.

:::simboli
\Delta H | enthalpy of reaction | \Delta H = H(\text{products}) - H(\text{reactants}) | kJ | for the amounts in the equation; $< 0$ exothermic
H | enthalpy (energy stored in a substance) | | kJ
Q | heat that the reaction gives out or takes in | Q = \frac{n}{\nu} \cdot \lvert \Delta H \rvert | kJ
n | amount of substance | n = \frac{m}{M} | mol
\nu | coefficient of a substance in the equation | | – | e.g. $2$ for $\mathrm{2\,H_2}$
m | mass | m = n \cdot M | g
M | molar mass | M = \frac{m}{n} | g/mol
\Delta H_\mathrm{tv} | standard enthalpy of formation $\Delta H_\mathrm{tv}^\circ$ | | kJ/mol | formation of $1\,\mathrm{mol}$ of a compound from its elements; for an element in its standard state $0$
\Delta H_\mathrm{r} | standard enthalpy of reaction $\Delta H_\mathrm{r}^\circ$ | \Delta H_\mathrm{r}^\circ = \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{products}) - \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{reactants}) | kJ | for the equation as written
:::
