---
izvirnik: aea2fcb929a5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Jaka has built a computer with water cooling. Water circulates through the tubes: in the block on the processor it heats up, and in the reservoir it mixes with cooler water. Jaka is convinced:

“There is $0.6\,\mathrm{kg}$ of water at $20\,^\circ\mathrm{C}$ in the reservoir. When $0.2\,\mathrm{kg}$ of water at $60\,^\circ\mathrm{C}$ flows into it, the mixture will be at $40\,^\circ\mathrm{C}$. That is the midpoint between $20$ and $60$.”

Does that seem right to you? A thermometer would show considerably less. In this lesson you will find out who is right and how far off Jaka is. The same reasoning solves every competition problem about mixing water, melting ice or measuring specific heat capacity: **the heat given out by one substance is equal to the heat taken in by the other**.

## Razlaga

**1. Heat for warming.** From your regular lessons you know the relationship between heat and change in temperature:

$$Q = m \cdot c \cdot \Delta T$$

Here $Q$ is the heat (in J), $m$ is the mass, $c$ is the **specific heat capacity** of the substance and $\Delta T$ is the change in temperature. The specific heat capacity tells you how much heat $1\,\mathrm{kg}$ of the substance needs to warm up by $1\,\mathrm{K}$. For water, $c = 4200\,\mathrm{J/(kg\,K)}$. A change of $1\,\mathrm{K}$ is equal to a change of $1\,^\circ\mathrm{C}$, so you can calculate $\Delta T$ directly in degrees Celsius.

In the simulation “Heating and boiling”, heat water with the same heater power, first with a mass of $1\,\mathrm{kg}$, then with $2\,\mathrm{kg}$. Notice that in the same time, twice the mass warms up by only half as much.

*Hitri preizkus:* how much heat does $0.5\,\mathrm{kg}$ of water need to warm up by $10\,^\circ\mathrm{C}$? *(Odgovor: $Q = 0.5 \cdot 4200 \cdot 10\,\mathrm{J} = 21\,000\,\mathrm{J}$.)*

**2. Heat balance.** When you mix warm and cold water, the warm water cools down and the cold water warms up until they have the same temperature. We call this shared temperature the **final temperature** $T_z$. If the container and the surroundings take no heat, conservation of energy gives:

$$Q_\text{lost} = Q_\text{gained}$$

We call an equality like this a **heat balance**. In Jaka's reservoir the final temperature is $30\,^\circ\mathrm{C}$. Let us check this with a table:

| | cold | warm |
|---|---|---|
| $m$ | $0.6\,\mathrm{kg}$ | $0.2\,\mathrm{kg}$ |
| $\Delta T$ | $10\,\mathrm{K}$ | $30\,\mathrm{K}$ |
| $Q$ | $25\,200\,\mathrm{J}$ | $25\,200\,\mathrm{J}$ |

The cold water warms up from $20$ to $30\,^\circ\mathrm{C}$ and takes in heat, while the warm water cools from $60$ to $30\,^\circ\mathrm{C}$ and gives it out. The two amounts of heat are equal, so $30\,^\circ\mathrm{C}$ is the right answer. Jaka was wrong by $10\,^\circ\mathrm{C}$.

:::premisli
In the table the warm water changes by $30\,\mathrm{K}$ and the cold water by only $10\,\mathrm{K}$, although they exchange the same amount of heat. Why exactly three times as much? What does mass have to do with it?
---
Three times as much ($30\,\mathrm{K}$ against $10\,\mathrm{K}$). Both gain or lose the same amount of heat, but in the cold water it is shared among three times as many kilograms. That is why each kilogram of cold water warms up by only a third of the amount by which the warm water cools down.
:::

**3. The formula for mixing.** Let us write the balance with letters. The warm water (mass $m_1$, temperature $T_1$) gives out heat, and the cold water (mass $m_2$, temperature $T_2$) takes it in. The balance equation:

$$m_1 c \,(T_1 - T_z) = m_2 c \,(T_z - T_2)$$

For the same substance, $c$ cancels. Expand the brackets, move the terms with $T_z$ to one side and divide by $m_1 + m_2$. This gives you the **weighted mean** of the temperatures:

$$T_z = \frac{m_1 T_1 + m_2 T_2}{m_1 + m_2}$$

Each temperature counts for as much as the mass that has it. The ordinary mean (the midpoint) is valid only for equal masses. For different substances, you also multiply each mass by its specific heat capacity:

$$T_z = \frac{m_1 c_1 T_1 + m_2 c_2 T_2}{m_1 c_1 + m_2 c_2}$$

In the simulation “Mixing water” below, set $m_1 = 1\,\mathrm{kg}$ of warm water at $T_1 = 60\,^\circ\mathrm{C}$ and $m_2 = 3\,\mathrm{kg}$ of water at $T_2 = 20\,^\circ\mathrm{C}$. Notice that the final temperature is $30\,^\circ\mathrm{C}$: closer to the temperature of the water there is more of.

*Hitri preizkus:* you mix $1\,\mathrm{kg}$ of water at $10\,^\circ\mathrm{C}$ and $1\,\mathrm{kg}$ of water at $50\,^\circ\mathrm{C}$. What is $T_z$? *(Odgovor: $30\,^\circ\mathrm{C}$; the masses are equal, so here the midpoint is valid.)*

**4. Melting.** When heat is supplied to ice at $0\,^\circ\mathrm{C}$, it first melts. During melting its temperature does not change; all the heat goes into breaking up the crystal. The heat needed for melting is

$$Q_t = m_l \cdot q_t$$

where $m_l$ is the mass of the ice and $q_t$ is the **specific latent heat of fusion**. For ice, $q_t = 336\,\mathrm{kJ/kg}$. The melted ice becomes water at $0\,^\circ\mathrm{C}$, which then warms up like any other water.

A useful trick: $336\,000 : 4200 = 80$. Melting a kilogram of ice takes as much heat as a kilogram of water needs to warm up by $80\,^\circ\mathrm{C}$.

:::premisli
A classmate claims: “An ice cube at $0\,^\circ\mathrm{C}$ and the same mass of water at $0\,^\circ\mathrm{C}$ cool juice equally, because they have the same temperature.” What do you predict?
---
The ice cools the juice much more. Before its water even begins to warm up, the ice must take in $336\,\mathrm{kJ}$ per kilogram as it melts. This heat comes from the juice. Temperature alone does not tell you how much heat a body can take in.
:::

In problems with ice, first check whether all the ice melts at all. Calculate how much heat the water gives out if it cools to $0\,^\circ\mathrm{C}$, and compare this with the heat needed to melt all the ice. If the water gives out less heat on cooling to zero than is needed for all the ice, only part of the ice melts and the final temperature is $0\,^\circ\mathrm{C}$.

*Hitri preizkus:* why does the temperature in a glass of iced water stay at $0\,^\circ\mathrm{C}$ as long as ice is floating in it? *(Odgovor: the heat from the surroundings goes into melting the ice, not into warming.)*

**5. Calorimeter.** We measure specific heat capacity in a **calorimeter**, an insulated container with water and a thermometer. The container itself also takes in heat. Because we do not always know its mass and material, we simply give its **heat capacity** $C$: how much heat the whole container needs for $1\,\mathrm{K}$. The heat taken in by the container is

$$Q_k = C \cdot \Delta T$$

The calorimeter always has the same temperature as the water in it, so it also has the same $\Delta T$.

*Hitri preizkus:* a calorimeter with $C = 200\,\mathrm{J/K}$ warms up by $5\,\mathrm{K}$. How much heat does it take in? *(Odgovor: $200 \cdot 5\,\mathrm{J} = 1000\,\mathrm{J}$.)*

## Rešeni primeri

### Example 1 (easier): tea with cold water

A cup contains $0.15\,\mathrm{kg}$ of tea at $90\,^\circ\mathrm{C}$. You add $0.05\,\mathrm{kg}$ of water at $10\,^\circ\mathrm{C}$. What is the final temperature? Tea has the same specific heat capacity as water; ignore the cup and the surroundings.

**Podatki:** $m_1 = 0.15\,\mathrm{kg}$, $T_1 = 90\,^\circ\mathrm{C}$, $m_2 = 0.05\,\mathrm{kg}$, $T_2 = 10\,^\circ\mathrm{C}$, same substance
**Iščemo:** the final temperature $T_z$

:::formula
$T_z = \dfrac{m_1 T_1 + m_2 T_2}{m_1 + m_2}$
:::

**Rešitev:**

1. The substance is the same, so $c$ drops out and we use the weighted mean.
2. Numerator: $0.15 \cdot 90 + 0.05 \cdot 10 = 14$ (in $\mathrm{kg} \cdot {}^\circ\mathrm{C}$).
3. Denominator: $0.15 + 0.05 = 0.2$ (in kg).
4. $T_z = 14 : 0.2 = 70$, so $70\,^\circ\mathrm{C}$.
5. Check with the balance: the tea gives out $0.15 \cdot 4200 \cdot 20\,\mathrm{J} = 12\,600\,\mathrm{J}$, the water takes in $0.05 \cdot 4200 \cdot 60\,\mathrm{J} = 12\,600\,\mathrm{J}$. They agree.
6. Answer: the final temperature is $70\,^\circ\mathrm{C}$.

### Example 2: how much hot water

How much water at $80\,^\circ\mathrm{C}$ must you add to $3\,\mathrm{kg}$ of water at $15\,^\circ\mathrm{C}$ to get $35\,^\circ\mathrm{C}$?

**Podatki:** $T_1 = 80\,^\circ\mathrm{C}$, $m_2 = 3\,\mathrm{kg}$, $T_2 = 15\,^\circ\mathrm{C}$, $T_z = 35\,^\circ\mathrm{C}$
**Iščemo:** the mass of hot water $m_1$

:::formula
Balance equation: $m_1 c\,(T_1 - T_z) = m_2 c\,(T_z - T_2)$
:::

**Rešitev:**

1. Here the unknown is a mass, so the mean is not convenient. We write the balance, and $c$ cancels.
2. The cold water warms up by $35 - 15 = 20\,\mathrm{K}$, the hot water cools down by $80 - 35 = 45\,\mathrm{K}$.
3. The equation: $m_1 \cdot 45 = 3 \cdot 20$, so $m_1 = 60 : 45$.
4. $m_1 = \dfrac{4}{3}\,\mathrm{kg} \approx 1.33\,\mathrm{kg}$.
5. Does it make sense? The hot water changes more than the cold, so there must be less hot water than cold.
6. Answer: you must add approximately $1.33\,\mathrm{kg}$ of hot water.

### Example 3 (harder): which metal is the processor heat sink made of

A finned heat sink for a processor has a mass of $0.2\,\mathrm{kg}$. We heat it in boiling water to $100\,^\circ\mathrm{C}$ and quickly transfer it to a calorimeter with $0.25\,\mathrm{kg}$ of water at $20\,^\circ\mathrm{C}$. The heat capacity of the calorimeter is $210\,\mathrm{J/K}$. The final temperature is $30\,^\circ\mathrm{C}$. What is the specific heat capacity of the metal, and which metal could it be?

**Podatki:** $m_1 = 0.2\,\mathrm{kg}$ (metal), $T_1 = 100\,^\circ\mathrm{C}$, $m_2 = 0.25\,\mathrm{kg}$ (water), $T_2 = 20\,^\circ\mathrm{C}$, $C = 210\,\mathrm{J/K}$, $T_z = 30\,^\circ\mathrm{C}$, $c_2 = 4200\,\mathrm{J/(kg\,K)}$
**Iščemo:** the specific heat capacity of the metal $c_1$

:::formula
Balance equation with the calorimeter: $m_1 c_1 (T_1 - T_z) = (m_2 c_2 + C)(T_z - T_2)$
:::

**Rešitev:**

1. The metal gives out heat. The water **and** the calorimeter take it in, and both warm up by $30 - 20 = 10\,\mathrm{K}$.
2. For each kelvin, the water and the container together need $0.25 \cdot 4200 + 210 = 1260$ joules.
3. Heat taken in: $1260 \cdot 10\,\mathrm{J} = 12\,600\,\mathrm{J}$.
4. The metal cools down by $100 - 30 = 70\,\mathrm{K}$, so it gives out $0.2 \cdot c_1 \cdot 70 = 14\,c_1$ (an equation for the heat given out, in J).
5. Balance equation: $14\,c_1 = 12\,600$, so $c_1 = 900\,\mathrm{J/(kg\,K)}$.
6. Answer: the specific heat capacity is $900\,\mathrm{J/(kg\,K)}$, which matches aluminium. Heat sinks are indeed often made of it, because it is light and conducts heat well.

### Example 4: your turn – ice in juice

A glass contains $0.2\,\mathrm{kg}$ of juice at $25\,^\circ\mathrm{C}$ ($c$ as for water). You add $0.05\,\mathrm{kg}$ of ice at $0\,^\circ\mathrm{C}$. What is the final temperature? Ignore the glass and the surroundings.

**Podatki:** $m_v = 0.2\,\mathrm{kg}$, $T_v = 25\,^\circ\mathrm{C}$, $m_l = 0.05\,\mathrm{kg}$, ice at $0\,^\circ\mathrm{C}$, $c = 4200\,\mathrm{J/(kg\,K)}$, $q_t = 336\,\mathrm{kJ/kg}$
**Iščemo:** the final temperature $T_z$

:::formula
Balance equation: $m_v c\,(T_v - T_z) = m_l q_t + m_l c\,T_z$ (temperatures in $^\circ\mathrm{C}$)
:::

**Rešitev:**

1. Does all the ice melt? If the juice cools to $0\,^\circ\mathrm{C}$, it gives out $0.2 \cdot 4200 \cdot 25\,\mathrm{J} = 21\,000\,\mathrm{J}$.
2. Melting all the ice takes $0.05 \cdot 336\,000\,\mathrm{J} = 16\,800\,\mathrm{J}$. This is less than $21\,000\,\mathrm{J}$, so all the ice melts and $T_z$ is above zero.
3. Put the numbers into the balance ($0.2 \cdot 4200 = 840$; $0.05 \cdot 4200 = 210$): on the left is $840 \cdot (25 - T_z)$, on the right $16\,800 + 210\,T_z$.
4. Solve the equation yourself, then check:

:::premisli
What is the final temperature?
---
The equation: $21\,000 - 840\,T_z = 16\,800 + 210\,T_z$, so $1050\,T_z = 4200$ and $T_z = 4\,^\circ\mathrm{C}$. Just $50\,\mathrm{g}$ of ice cools the juice by $21\,^\circ\mathrm{C}$.
:::

## Pogoste napake

- **The ordinary mean of the temperatures.** Jaka calculated $\dfrac{20 + 60}{2} = 40$. This is valid only for equal masses of the same substance. Otherwise take the weighted mean, where each temperature counts with its own mass: the correct value is $30\,^\circ\mathrm{C}$.
- **The same temperature difference for both bodies.** Anyone who puts $T_1 - T_2$ into the balance for both forgets that each body changes from its own initial temperature to the **final** one. For the warm water this is $T_1 - T_z$, for the cold water $T_z - T_2$.
- **Ice treated as cold water.** Ice at $0\,^\circ\mathrm{C}$ must first take in $m_l q_t$ to melt. If you leave this out, you get a final temperature that is too high: in Example 4, $20\,^\circ\mathrm{C}$ instead of $4\,^\circ\mathrm{C}$. If you forget that the melted water then also warms up, you get $5\,^\circ\mathrm{C}$, which is also too high.
- **Forgetting the calorimeter.** If you leave out $C$ in Example 3, you get $c_1 = 750\,\mathrm{J/(kg\,K)}$, which is too low. The container took in part of the heat that the metal gave out.
- **Not checking whether all the ice melts.** If there is too much ice, the equation gives you a temperature below $0\,^\circ\mathrm{C}$. Water with ice cannot be like that: the final temperature is then $0\,^\circ\mathrm{C}$ and some of the ice remains.

## Povzetek

- Heat for warming: $Q = m c \Delta T$; for water $c = 4200\,\mathrm{J/(kg\,K)}$.
- Balance: the heat given out is equal to the heat taken in. Each body changes from its own initial temperature to the shared final temperature.
- Mixing the same substance: $T_z$ is the weighted mean, $T_z = \dfrac{m_1 T_1 + m_2 T_2}{m_1 + m_2}$; it is closer to the temperature of the larger mass.
- Melting ice at $0\,^\circ\mathrm{C}$: $Q_t = m_l q_t$, $q_t = 336\,\mathrm{kJ/kg}$, which is as much as warming the same mass of water by $80\,^\circ\mathrm{C}$. First check whether all the ice melts.
- The calorimeter takes in $C \Delta T$; add this to the heat taken in by the water.

## Drugače: Na sliki

Draw the temperatures on a number line and imagine a lever. The final temperature is the pivot; you hang the mass of the cold water at $20\,^\circ\mathrm{C}$ and the mass of the warm water at $60\,^\circ\mathrm{C}$:

:::risba premica
opis: A temperature line from 20 to 60 degrees Celsius. Cold water with a mass of 0.6 kg is at 20 °C, warm water with a mass of 0.2 kg is at 60 °C, and the mixture is at 30 °C. The distance from 20 to 30 is 10 K, and from 30 to 60 it is 30 K.
od: 20
do: 60
korak: 5
oznake: 10
točka: 20 | 0.6 kg | polno
točka: 60 | 0.2 kg | polno
točka: 30 | mixture | rdeča
interval: 20 .. 30 | 10 K
interval: 30 .. 60 | 30 K
:::

As with a lever, “mass times arm” applies: $0.6 \cdot 10 = 0.2 \cdot 30$. The heavier side has the shorter arm, so the pivot is closer to the cold water. For equal masses the pivot is exactly in the middle. This lets you quickly estimate, without calculating, where the final temperature falls.

## Drugače: Bolj natančno

**Ice below zero.** Ice at $-10\,^\circ\mathrm{C}$ must first warm up to $0\,^\circ\mathrm{C}$. The specific heat capacity of ice is approximately $2100\,\mathrm{J/(kg\,K)}$, half that of water. For $0.05\,\mathrm{kg}$ of ice this is $0.05 \cdot 2100 \cdot 10\,\mathrm{J} = 1050\,\mathrm{J}$, and only then does melting begin. So on the side of the heat taken in, the balance can have three items: warming the ice, melting it and warming the melted water.

**When not all the ice melts.** You drop $0.1\,\mathrm{kg}$ of ice at $0\,^\circ\mathrm{C}$ into $0.1\,\mathrm{kg}$ of water at $20\,^\circ\mathrm{C}$. On cooling to zero the water can give out $0.1 \cdot 4200 \cdot 20\,\mathrm{J} = 8400\,\mathrm{J}$, but melting all the ice would need $33\,600\,\mathrm{J}$. Only $8400 : 336\,000 = 0.025\,\mathrm{kg}$ of ice melts, and the final temperature is $0\,^\circ\mathrm{C}$.

**Losses.** In a real experiment some heat escapes into the air, and the metal cools a little while it is being transferred. That is why the measured specific heat capacity differs from the value in tables. A competition problem sometimes asks about this: losses mean that the water took in less than the metal gave out.

## Preveri se

? The graph shows the temperature of ice heated from $-20\,^\circ\mathrm{C}$ upwards by a heater with the same power all the time. Which statement is true?
:::risba graf
opis: A graph of temperature against time. From 0 to 0.5 minutes the temperature rises from minus 20 to 0 °C. From 0.5 to 4.5 minutes it stays at 0 °C. From 4.5 to 6.5 minutes it rises from 0 to 40 °C.
x: 0 .. 7 | 1 | t [min]
y: -20 .. 40 | 10 | T [°C]
črta: 0; -20 -> 0,5; 0 -> 4,5; 0 -> 6,5; 40 | modra debelo
:::
- Between $0.5$ and $4.5\,\mathrm{min}$ the heater is not heating, so the temperature stands still.
~ The heater heats with the same power all the time. During this time the heat goes into melting the ice, not into raising the temperature.
+ Between $0.5$ and $4.5\,\mathrm{min}$ the substance takes in heat, but the temperature stays at $0\,^\circ\mathrm{C}$.
- The ice warms up more slowly than the water.
~ Look at the gradient: the ice warms up by $20\,^\circ\mathrm{C}$ in half a minute, the water by $40\,^\circ\mathrm{C}$ in two minutes. The ice warms up faster because it has a lower specific heat capacity.
- At $4.5\,\mathrm{min}$ all the ice is still in the container.
~ At $4.5\,\mathrm{min}$ the melting ends. At that moment there is only water at $0\,^\circ\mathrm{C}$ in the container, which then warms up.
> On the horizontal part the ice is melting. Heat arrives all the time, but it is used for melting, so the temperature stays at $0\,^\circ\mathrm{C}$.

? You mix $0.4\,\mathrm{kg}$ of water at $15\,^\circ\mathrm{C}$ and $0.1\,\mathrm{kg}$ of water at $90\,^\circ\mathrm{C}$. What is the final temperature in $^\circ\mathrm{C}$?
= 30 °C | 0.5
~ 52.5 | This is the ordinary mean. The masses are not equal, so take the weighted mean.
~ 75 | You matched the mass with the wrong temperature: $0.4\,\mathrm{kg}$ is at $15\,^\circ\mathrm{C}$, not $90\,^\circ\mathrm{C}$.
> $T_z = \dfrac{0.4 \cdot 15 + 0.1 \cdot 90}{0.5} = \dfrac{15}{0.5} = 30\,^\circ\mathrm{C}$.

? A metal weight with a mass of $0.2\,\mathrm{kg}$ at $100\,^\circ\mathrm{C}$ falls into $0.25\,\mathrm{kg}$ of water at $20\,^\circ\mathrm{C}$; we ignore the calorimeter. The final temperature is $30\,^\circ\mathrm{C}$. Ana wrote an equation with a mistake: $0.2 \cdot c \cdot (100 - 20) = 0.25 \cdot 4200 \cdot (30 - 20)$ and got $c \approx 656\,\mathrm{J/(kg\,K)}$. Where is the mistake?
- The sides are swapped, because the water gives out the heat.
~ The water warmed up from $20$ to $30\,^\circ\mathrm{C}$, so it took in heat. The sides are correct.
+ The weight cools down by $100 - 30 = 70\,\mathrm{K}$, not by $80\,\mathrm{K}$.
- The heat for melting is missing.
~ Nothing melts: there is no ice, and all the temperatures are above zero.
> Each body changes from its own initial temperature to the final temperature. Correct: $0.2 \cdot c \cdot 70 = 10\,500$, so $c = 750\,\mathrm{J/(kg\,K)}$.

? Each glass contains $0.2\,\mathrm{kg}$ of juice at $30\,^\circ\mathrm{C}$. We add different cold additions. Put the glasses in order from the lowest to the highest final temperature.
1. $50\,\mathrm{g}$ of ice at $0\,^\circ\mathrm{C}$
2. $25\,\mathrm{g}$ of ice at $0\,^\circ\mathrm{C}$
3. $50\,\mathrm{g}$ of water at $0\,^\circ\mathrm{C}$
4. $25\,\mathrm{g}$ of water at $0\,^\circ\mathrm{C}$
> The final temperatures are approximately $8\,^\circ\mathrm{C}$; $17.8\,^\circ\mathrm{C}$; $24\,^\circ\mathrm{C}$ and $26.7\,^\circ\mathrm{C}$. Just $25\,\mathrm{g}$ of ice cools the drink more than double that mass of water does, because it takes a lot of heat as it melts.

? Water at $60\,^\circ\mathrm{C}$ flows from a boiler. There is already $20\,\mathrm{kg}$ of water at $15\,^\circ\mathrm{C}$ in the bath. How many kilograms of hot water must you add for a bath at $36\,^\circ\mathrm{C}$? Ignore the bathtub and the air.
= 17.5 kg | 0.1
~ 22.9 | You swapped the temperature differences. The cold water warms up by $21\,\mathrm{K}$, the hot water cools down by $24\,\mathrm{K}$.
~ 9.3 | For the hot water you took $60 - 15$. It cools down only to the final temperature: $60 - 36 = 24\,\mathrm{K}$.
> Balance: $20 \cdot 21 = m \cdot 24$, so $m = 420 : 24 = 17.5\,\mathrm{kg}$ (approximately $17.5$ litres).

<<RACUN
vrednost: (0.6*20+0.2*60)/0.8 | 30
vrednost: 0.6*4200*10 | 25200
vrednost: 0.5*4200*10 | 21000
vrednost: 336000/4200 | 80
vrednost: (0.15*90+0.05*10)/0.2 | 70
resi: 3*(35-15)=m*(80-35) | m | 4/3
resi: 0.2*c*(100-30)=(0.25*4200+210)*(30-20) | c | 900
resi: 0.2*c*(100-30)=0.25*4200*(30-20) | c | 750
resi: 0.2*4200*(25-T)=0.05*336000+0.05*4200*T | T | 4
resi: 0.2*4200*(25-T)=0.05*4200*T | T | 20
resi: 0.2*4200*(25-T)=0.05*336000 | T | 5
vrednost: (0.4*15+0.1*90)/0.5 | 30
resi: 0.2*4200*(30-T)=0.05*336000+0.05*4200*T | T | 8
resi: 0.2*4200*(30-T)=0.025*336000+0.025*4200*T | T | 160/9
vrednost: 0.2*30/0.25 | 24
vrednost: 0.2*30/0.225 | 80/3
resi: 20*(36-15)=m*(60-36) | m | 17.5
vrednost: 0.1*4200*20/336000 | 0.025
>>

:::simboli
Q | heat | Q = m c \Delta T | J
m | mass | | kg
c | specific heat capacity | c = \dfrac{Q}{m \Delta T} | J/(kg\,K) | for water $4200\,\mathrm{J/(kg\,K)}$
\Delta T | change in temperature | | K | the same in K and $^\circ\mathrm{C}$
Q_\text{lost} | heat given out | | J | the hotter body
Q_\text{gained} | heat taken in | | J | the colder body
m_1, m_2 | masses of the bodies in the balance | | kg
T_1, T_2 | initial temperatures of the bodies | | ^\circ C
c_1, c_2 | specific heat capacities of the bodies | | J/(kg\,K)
T_z | final temperature | T_z = \dfrac{m_1 T_1 + m_2 T_2}{m_1 + m_2} | ^\circ C | valid for the same substance
Q_t | heat for melting | Q_t = m_l q_t | J
m_l | mass of the ice | | kg
q_t | specific latent heat of fusion | q_t = \dfrac{Q_t}{m_l} | J/kg | for ice $336\,\mathrm{kJ/kg}$
m_v | mass of the water (juice) | | kg
T_v | initial temperature of the water (juice) | | ^\circ C
C | heat capacity of the calorimeter | C = \dfrac{Q_k}{\Delta T} | J/K
Q_k | heat taken in by the calorimeter | Q_k = C \Delta T | J
:::
