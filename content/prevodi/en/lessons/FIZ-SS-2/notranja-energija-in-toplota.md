---
izvirnik: 41d49ea4fd6a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

**Scene one: August by the sea.** At noon the sand on the beach burns the soles of your feet, while the sea is only pleasantly warm. The Sun has been heating both for the same length of time.

**Scene two: winter in a mountain hut.** You are melting snow for tea on a burner. The flame is burning, but for several minutes the thermometer in the pot shows $0\,^\circ\text{C}$. The temperature moves only when all the snow has melted.

The scenes seem far apart, but they hide the same insight: **the energy received does not on its own tell you by how much a substance heats up.** It depends on which substance it is, and on whether the substance is just melting or evaporating.

Guess before you read on: by how many degrees would the energy that melts $1\,\text{kg}$ of snow heat $1\,\text{kg}$ of water from $0\,^\circ\text{C}$? By $5$, by $20$ or by $80$? You will calculate the answer in the explanation.

The law of conservation of energy from the first year of secondary school will help.

## Razlaga

**1. First, one calculation.** We heat water at a campsite with an immersion heater. A measurement shows: $1\,\text{kg}$ of water heats up by $1\,\text{K}$ when it receives approximately $4200\,\text{J}$ of energy.

How much energy do $2\,\text{kg}$ of water need to heat up by $10\,\text{K}$? Each kilogram needs its own $4200\,\text{J}$ for every kelvin. There are $2$ kilograms and $10$ kelvins:

$$Q = 2 \cdot 10 \cdot 4200\,\text{J} = 84\,000\,\text{J}$$

Twice as much water needs twice as much energy, and so does twice the temperature rise. The energy is proportional to the mass and to the change of temperature.

**2. Heat and internal energy.** Energy that passes from one body to another **because of a temperature difference** is called **heat** $Q$. We measure it in joules. By itself it always flows from the warmer body to the colder one, here from the heater into the water.

Where does this energy go? Water is made of molecules that move all the time and act on each other with forces. **Internal energy** $W_n$ is the sum of the kinetic energies of all the particles and of the potential energies due to the forces between them. The heat that the water receives increases its internal energy. If there is no work (the body does none and the surroundings do none on the body either), then:

$$\Delta W_n = Q$$

So a body *has* internal energy, but it does not have heat. Heat is energy in transit. We can also increase internal energy by doing work, for example when we rub our palms together.

**3. Generalisation: specific heat capacity.** The calculation from section 1 holds for every substance, only the number $4200$ is different. This number is called the **specific heat capacity** $c$: it tells you how much heat $1\,\text{kg}$ of a substance needs to heat up by $1\,\text{K}$. For a mass $m$ and a change of temperature $\Delta T$:

$$Q = m\,c\,\Delta T$$

$$c = \frac{Q}{m\,\Delta T}$$

The unit of $c$ is $\text{J/(kg\,K)}$. The change of temperature is $\Delta T = t_2 - t_1$, final minus initial. In heating $Q > 0$, in cooling $Q < 0$: the body gives off heat. A difference of $1\,\text{K}$ is equal to a difference of $1\,^\circ\text{C}$, so for $\Delta T$ there is no need to convert degrees to kelvins.

:::risba stolpci
opis: A bar chart of the specific heat capacity of some substances in kJ/(kg K): water 4.2, ice 2.1, aluminium 0.9, dry sand 0.8, iron 0.45. Water has the largest, twice as large as ice and more than five times as large as sand.
podnapis: Specific heat capacity c in kJ/(kg K); 4.2 kJ/(kg K) = 4200 J/(kg K)
os: c [kJ/(kg K)]
korak: 1
stolpec: water | 4,2
stolpec: ice | 2,1
stolpec: aluminium | 0,9
stolpec: sand | 0,8
stolpec: iron | 0,45
:::

Among everyday substances water has an exceptionally large specific heat capacity. Now we understand the beach: for the same heat received, the same mass of sand heats up more than five times as much as water. This is the main reason, but not the only one: water also mixes and evaporates.

:::risba graf
opis: A graph of the change of temperature ΔT in kelvins against the heat received Q in kilojoules for m = {m} kg of water and m = {m} kg of dry sand. Both lines are straight and pass through the origin; the line for sand is more than five times steeper. At 40 kJ the water heats up by {40/(4.2*m):.1} K, the sand by {40/(0.8*m):.1} K.
x: 0 .. 60 | 10 | Q [kJ]
y: 0 .. 70 | 10 | ΔT [K]
drsnik: m | 1 .. 3 | 0,5 | 1 | mass of water and of sand in kg
f: 10*x/(42*m) | modra debelo | 0 .. 52
f: 10*x/(8*m) | oranžna črtkano | 0 .. 52
točka: 40; 400/(42*m) | water | nad levo
točka: 40; 50/m | sand | nad levo
podnapis: m = {m} kg; at 40 kJ: water {40/(4.2*m):.1} K, sand {40/(0.8*m):.1} K
:::

In the picture $m = 1\,\text{kg}$: at $40\,\text{kJ}$ the water heats up by $9.5\,\text{K}$, the sand by $50\,\text{K}$. In the app, move the slider $m$ towards $3\,\text{kg}$ and watch both lines. With three times the mass the temperature rise is three times smaller, but the ratio between sand and water stays the same, because it depends only on $c$.

:::premisli
Into a pot with $1\,\text{kg}$ of water at $80\,^\circ\text{C}$ you place $1\,\text{kg}$ of iron at $20\,^\circ\text{C}$. Assume that no heat escapes to the surroundings. Predict: will the common final temperature be closer to $80\,^\circ\text{C}$ or to $20\,^\circ\text{C}$? Why?
---
Closer to $80\,^\circ\text{C}$. The iron receives as much heat as the water gives off. Water has a $c$ approximately $9$ times larger, so for the same heat its temperature changes much less than the temperature of the iron.
:::

**4. Heat balance.** Let us check the prediction with a calculation: this time we put the iron into water in a **calorimeter**, a vessel with good thermal insulation. Heat flows from the water into the iron until they have the same final temperature $t_k$. Because no energy escapes, the water gives off exactly as much heat as the iron receives:

$$Q_{\text{given off}} = Q_{\text{received}}$$

$$m_{\text{water}}\,c_{\text{water}}\,(t_{\text{water}} - t_k) = m_{\text{Fe}}\,c_{\text{Fe}}\,(t_k - t_{\text{Fe}})$$

The heat on both sides is positive: we subtract the lower temperature from the higher one. With $c_{\text{water}} = 4200\,\text{J/(kg\,K)}$ and $c_{\text{Fe}} = 450\,\text{J/(kg\,K)}$, for $1\,\text{kg}$ of each substance we get $4200\,(80 - t_k) = 450\,(t_k - 20)$. We collect the terms with $t_k$ on one side:

$$t_k = \frac{4200 \cdot 80 + 450 \cdot 20}{4200 + 450}\,^\circ\text{C} \approx 74.2\,^\circ\text{C}$$

The water cools by only $5.8\,\text{K}$, the iron heats up by $54.2\,\text{K}$, and the heat is approximately $24\,\text{kJ}$ on both sides. In the simulation “Heat balance in mixing” below, set $m_1 = 1\,\text{kg}$ of water at $80\,^\circ\text{C}$ and, for the second substance, $1\,\text{kg}$ of iron at $20\,^\circ\text{C}$. Then replace the iron with water: the final temperature is $50\,^\circ\text{C}$, exactly in the middle, because $m$ and $c$ are the same on both sides.

**5. When the temperature stands still: phase transitions.** Let us return to the pot of snow. The burner supplies heat all the time, but the thermometer stays at $0\,^\circ\text{C}$. The substance is just changing its **state of matter** (solid, liquid, gas). Such changes are called **phase transitions**:

- melting (solid $\to$ liquid) and, in reverse, freezing,
- evaporation (liquid $\to$ gas) and, in reverse, condensation; evaporation takes place from the surface at any temperature (the sea, sweat), whereas boiling takes place throughout the volume at the boiling point,
- sublimation (solid $\to$ gas) and, in reverse, deposition.

:::risba skica
opis: Particles in the three states of matter, each in its own frame. Left, a solid: 9 particles in an ordered 3 by 3 lattice. Centre, a liquid: 9 particles almost as close together as in the solid, but disordered. Right, a gas: 4 particles far apart, each with an arrow in a different direction. Above the frames an arrow labelled melting leads from the solid to the liquid and an arrow labelled evaporation from the liquid to the gas.
območje: 0; -0,8 .. 12; 4,9
enota: 24
pravokotnik: 0; 0 .. 3,4; 3,4
pravokotnik: 4,3; 0 .. 7,7; 3,4
pravokotnik: 8,6; 0 .. 12; 3,4
krog: 1; 1 | 0,3 | modra polno
krog: 1,7; 1 | 0,3 | modra polno
krog: 2,4; 1 | 0,3 | modra polno
krog: 1; 1,7 | 0,3 | modra polno
krog: 1,7; 1,7 | 0,3 | modra polno
krog: 2,4; 1,7 | 0,3 | modra polno
krog: 1; 2,4 | 0,3 | modra polno
krog: 1,7; 2,4 | 0,3 | modra polno
krog: 2,4; 2,4 | 0,3 | modra polno
krog: 4,8; 0,5 | 0,3 | modra polno
krog: 5,6; 0,55 | 0,3 | modra polno
krog: 6,4; 0,5 | 0,3 | modra polno
krog: 7,2; 0,6 | 0,3 | modra polno
krog: 5,15; 1,25 | 0,3 | modra polno
krog: 6; 1,3 | 0,3 | modra polno
krog: 6,85; 1,3 | 0,3 | modra polno
krog: 5,55; 2,05 | 0,3 | modra polno
krog: 6,45; 2,1 | 0,3 | modra polno
krog: 9,3; 2,6 | 0,3 | modra polno
krog: 11,2; 2,5 | 0,3 | modra polno
krog: 9,9; 0,8 | 0,3 | modra polno
krog: 11,3; 1,1 | 0,3 | modra polno
puščica: 9,3; 2,6 -> 9,9; 3,1
puščica: 11,2; 2,5 -> 11,7; 1,9
puščica: 9,9; 0,8 -> 9,2; 0,4
puščica: 11,3; 1,1 -> 10,6; 1,6
puščica: 2,4; 3,8 -> 5,3; 3,8 | melting | nad
puščica: 6,7; 3,8 -> 9,9; 3,8 | evaporation | nad
napis: 1,7; -0,4 | solid | sredina
napis: 6; -0,4 | liquid | sredina
napis: 10,3; -0,4 | gas | sredina
:::

The picture shows where the energy goes. In melting the ordered lattice breaks down, in evaporation the particles move far apart. For this the forces between the particles have to be overcome, so their **potential** energy increases. Because the energy goes into potential energy, the average kinetic energy of the particles, and with it the temperature, does not change.

**6. Heat of fusion and heat of vaporisation.** The heat needed for melting is proportional to the mass that melts. The same is true of evaporation:

$$Q = m\,q_t$$

$$Q = m\,q_i$$

The **specific latent heat of fusion** $q_t$ tells you how much heat $1\,\text{kg}$ of a substance needs to melt at its melting point, and the **specific latent heat of vaporisation** $q_i$ tells you the same for evaporation. For water at normal atmospheric pressure $q_t \approx 334\,\text{kJ/kg}$ (at $0\,^\circ\text{C}$) and $q_i \approx 2260\,\text{kJ/kg}$ (at $100\,^\circ\text{C}$). In freezing and condensation the same heat is released. The boiling point depends on the air pressure: at lower pressure water boils at a lower temperature, at higher pressure at a higher one.

Now you can answer the puzzle. To melt $1\,\text{kg}$ of snow you need $334\,\text{kJ}$. To heat $1\,\text{kg}$ of water by $80\,\text{K}$ you need:

$$Q = 1 \cdot 4200 \cdot 80\,\text{J} = 336\,000\,\text{J}$$

This is almost exactly the same. The same energy would heat the water from $0$ to approximately $80\,^\circ\text{C}$.

The **heating curve** shows all of this together: the temperature of the ice against the heat supplied.

:::risba graf
opis: The heating curve for m = {m} kg of ice with an initial temperature of −40 °C at normal pressure; temperature in °C against the heat supplied in kJ. From 0 to {84*m:.1} kJ the temperature rises from −40 to 0 °C (the ice heats up). From {84*m:.1} to {418*m:.1} kJ it stays at 0 °C (melting); this section lies on the horizontal axis, so its start and end are marked with dots, the melting region is shaded with a dashed rectangle, and a label with an arrow points to it. From {418*m:.1} to {838*m:.1} kJ it rises to 100 °C (the water heats up). From {838*m:.1} kJ onwards it stays at 100 °C (boiling, which ends only at {3098*m:.1} kJ, off the picture to the right).
x: 0 .. 140 | 20 | Q [kJ]
y: -40 .. 120 | 20 | t [°C]
drsnik: m | 0,05 .. 0,14 | 0,01 | 0,1 | mass of ice in kg
pravokotnik: 84*m; -40 .. 418*m; 120 | siva črtkano
črta: 0; -40 -> 84*m; 0 -> 418*m; 0 -> 838*m; 100 -> 140; 100 | modra debelo
točka: 84*m; 0
točka: 418*m; 0
puščica: 50; -22 -> 300*m; -3
napis: 52; -24 | melting at 0 °C | desno
napis: 130; 100 | boiling | pod
podnapis: m = {m} kg: melting takes {334*m:.1} kJ, boiling {2260*m:.1} kJ
:::

For $m = 0.1\,\text{kg}$ the ice at $-40\,^\circ\text{C}$ heats up to the melting point after $8.4\,\text{kJ}$, melting lasts until $41.8\,\text{kJ}$, the water reaches $100\,^\circ\text{C}$ at $83.8\,\text{kJ}$, and boiling ends only at $309.8\,\text{kJ}$, far off the picture to the right. The two horizontal sections are phase transitions. The melting section at $0\,^\circ\text{C}$ lies on the horizontal axis itself; in the picture it is marked by two dots and a shaded dashed rectangle. In the app, change the mass $m$ and watch: all the sections stretch in the same ratio; the caption shows that boiling is always almost seven times as long as melting, because $q_i$ is that much larger than $q_t$. The two sloping sections have different gradients: ice has a smaller $c$ than water, so it heats up faster and its section is steeper.

:::premisli
What burns you more: $1\,\text{g}$ of water at $100\,^\circ\text{C}$ or $1\,\text{g}$ of steam at $100\,^\circ\text{C}$ that condenses on your skin? Make a prediction and justify it.
---
The steam. When it condenses, it gives off $0.001 \cdot 2\,260\,000\,\text{J} = 2260\,\text{J}$, and only then does it cool as water. If both cool to approximately $35\,^\circ\text{C}$, the water gives off $0.001 \cdot 4200 \cdot 65\,\text{J} = 273\,\text{J}$ and the steam $2260\,\text{J} + 273\,\text{J} = 2533\,\text{J}$, approximately nine times as much.
:::

**7. Calculating by sections.** If there is a phase transition during heating, we divide the calculation just like the curve: heating in one phase ($Q = mc\Delta T$, with $c$ of that phase), the phase transition ($Q = mq_t$ or $Q = mq_i$), heating again. We add up the heats of all the sections.

**8. Heat of combustion.** A camping burner gets the energy for all these calculations by burning gas. Burning releases energy that was stored in the chemical bonds of the fuel. The heat released is proportional to the mass of fuel that burns:

$$Q = q\,m$$

The **specific heat of combustion** $q$ (also called the calorific value) tells you how much heat is released when $1\,\text{kg}$ of fuel burns completely. The unit is $\text{J/kg}$, and we usually give it in $\text{MJ/kg}$. The formula sheet uses the form $Q = qm$ for the heat of fusion and the heat of vaporisation too; in this lesson we write these with $q_t$ and $q_i$ to tell them apart.

| fuel | $q$ [MJ/kg] |
|---|---|
| dry wood | $15$ |
| ethanol (methylated spirit) | $27$ |
| heating oil | $43$ |
| butane (gas cartridge) | $46$ |

Only part of the heat released goes into the water; the rest heats the pot, the burner and the air. The fraction that really passes into the water is the **efficiency** $\eta$.

## Rešeni primeri

### Example 1: washing-up water at the campsite (easier)

At a campsite we heat $2\,\text{kg}$ of water on a burner from $20\,^\circ\text{C}$ to $70\,^\circ\text{C}$. How much heat must the water receive? Use $c = 4200\,\text{J/(kg\,K)}$.

**Podatki:** $m = 2\,\text{kg}$, $t_1 = 20\,^\circ\text{C}$, $t_2 = 70\,^\circ\text{C}$, $c = 4200\,\text{J/(kg\,K)}$
**Iščemo:** heat $Q$

:::formula
$Q = m\,c\,\Delta T$, where $\Delta T = t_2 - t_1$
:::

**Rešitev:**

1. The water only heats up (it stays liquid), so we use $Q = mc\Delta T$.
2. Temperature difference: $\Delta T = 70\,^\circ\text{C} - 20\,^\circ\text{C} = 50\,\text{K}$. We can write the difference in kelvins, because differences in $^\circ\text{C}$ and in K are equal.
3. We substitute: $Q = 2\,\text{kg} \cdot 4200\,\text{J/(kg\,K)} \cdot 50\,\text{K} = 420\,000\,\text{J}$.
4. Answer: the water must receive $420\,\text{kJ}$ of heat. $Q$ is positive, which fits with heating.

### Example 2: what metal is the barbecue plate made of?

We heat the metal plate of a portable barbecue with a mass of $0.50\,\text{kg}$ from $20\,^\circ\text{C}$ to $60\,^\circ\text{C}$. In doing so it receives $9000\,\text{J}$ of heat. What is the specific heat capacity of the metal?

**Podatki:** $m = 0.50\,\text{kg}$, $t_1 = 20\,^\circ\text{C}$, $t_2 = 60\,^\circ\text{C}$, $Q = 9000\,\text{J}$
**Iščemo:** specific heat capacity $c$

:::formula
$c = \dfrac{Q}{m\,\Delta T}$, where $\Delta T = t_2 - t_1$
:::

**Rešitev:**

1. We are looking for $c$, so we divide the equation $Q = mc\Delta T$ by $m\,\Delta T$: $c = \dfrac{Q}{m\,\Delta T}$.
2. $\Delta T = 60\,^\circ\text{C} - 20\,^\circ\text{C} = 40\,\text{K}$.
3. We substitute: $c = \dfrac{9000\,\text{J}}{0.50\,\text{kg} \cdot 40\,\text{K}} = 450\,\text{J/(kg\,K)}$.
4. Answer: $c = 450\,\text{J/(kg\,K)}$, which matches iron. We cannot claim this with certainty from a single value, however, because other substances also have a similar $c$.

### Example 3: tea from snow on Kredarica (harder)

The mountain hut Triglavski dom on Kredarica stands at an altitude of approximately $2500\,\text{m}$. The air pressure there is lower, so water boils at only about $92\,^\circ\text{C}$. A mountaineer melts $1.0\,\text{kg}$ of snow with a temperature of $-10\,^\circ\text{C}$ and heats the water until it boils. How much heat must it receive? By how much is this less than it would be at sea level, where water boils at $100\,^\circ\text{C}$? Use $c_{\text{ice}} = 2100\,\text{J/(kg\,K)}$, $c_{\text{water}} = 4200\,\text{J/(kg\,K)}$, $q_t = 334\,000\,\text{J/kg}$.

**Podatki:** $m = 1.0\,\text{kg}$, $t_1 = -10\,^\circ\text{C}$, boiling point $t_2 = 92\,^\circ\text{C}$ (at sea level $100\,^\circ\text{C}$), melting point $0\,^\circ\text{C}$, $c_{\text{ice}} = 2100\,\text{J/(kg\,K)}$, $c_{\text{water}} = 4200\,\text{J/(kg\,K)}$, $q_t = 334\,000\,\text{J/kg}$
**Iščemo:** the total heat $Q$ and the difference compared with sea level

:::formula
$Q = m c_{\text{ice}} \Delta T_1 + m q_t + m c_{\text{water}} \Delta T_2$, where $\Delta T_1 = 0\,^\circ\text{C} - t_1$ and $\Delta T_2 = t_2 - 0\,^\circ\text{C}$
:::

**Rešitev:**

The process has three sections, because there is a phase transition at $0\,^\circ\text{C}$ in between.

1. **Heating the snow to $0\,^\circ\text{C}$**, with $c$ of ice: $\Delta T_1 = 10\,\text{K}$, $Q_1 = 1.0 \cdot 2100 \cdot 10\,\text{J} = 21\,000\,\text{J}$.
2. **Melting at $0\,^\circ\text{C}$**; the temperature stands still, so we use $q_t$: $Q_2 = 1.0 \cdot 334\,000\,\text{J} = 334\,000\,\text{J}$.
3. **Heating the water to the boiling point**, now with $c$ of water: $\Delta T_2 = 92\,\text{K}$, $Q_3 = 1.0 \cdot 4200 \cdot 92\,\text{J} = 386\,400\,\text{J}$.
4. **In total:** $Q = 21\,000 + 334\,000 + 386\,400 = 741\,400\,\text{J}$.
5. **At sea level** the water would have to be heated by another $8\,\text{K}$: $1.0 \cdot 4200 \cdot 8\,\text{J} = 33\,600\,\text{J}$ more.
6. Answer: the mountaineer needs approximately $740\,\text{kJ}$, which is $33.6\,\text{kJ}$ less than at sea level. Almost half of the energy is taken up by melting, even though the temperature does not change during it. If the burner transfers, say, $750\,\text{J}$ per second to the water, this takes $741\,400\,\text{J} / 750\,\text{W} \approx 990\,\text{s}$, approximately $16\,\text{min}$.

### Example 4: your turn – ice in a cool bag

On a trip there is $0.50\,\text{kg}$ of ice at $0\,^\circ\text{C}$ in a cool bag. By the evening it all melts and the resulting water warms up to $8\,^\circ\text{C}$. How much heat has the ice received from the food and the air in the bag? Use $q_t = 334\,000\,\text{J/kg}$ and $c = 4200\,\text{J/(kg\,K)}$.

**Podatki:** $m = 0.50\,\text{kg}$, initial temperature of the ice $0\,^\circ\text{C}$, final temperature of the water $8\,^\circ\text{C}$, $q_t = 334\,000\,\text{J/kg}$, $c = 4200\,\text{J/(kg\,K)}$
**Iščemo:** the heat received $Q$

:::formula
$Q = m\,q_t + m\,c\,\Delta T$
:::

**Rešitev:**

1. The ice is already at its melting point, so there is no section with heating of the ice.
2. Melting: $Q_1 = 0.50 \cdot 334\,000\,\text{J} = 167\,000\,\text{J}$.
3. Calculate the heat for heating the water from $0$ to $8\,^\circ\text{C}$ yourself and add the two heats.

:::premisli
How much heat has the ice received?
---
Heating the water: $0.50 \cdot 4200 \cdot 8\,\text{J} = 16\,800\,\text{J}$. In total $Q = 167\,000\,\text{J} + 16\,800\,\text{J} = 183\,800\,\text{J}$, approximately $1.8 \cdot 10^5\,\text{J}$. The ice received most of it for melting, which is why ice cools much better than the same mass of cold water.
:::

### Example 5: how much gas for a pot of water?

At a campsite you heat $2.0\,\text{kg}$ of water on a gas burner from $20\,^\circ\text{C}$ until it boils at $100\,^\circ\text{C}$. The burner burns butane with a specific heat of combustion of $46\,\text{MJ/kg}$. Only half of the heat released passes into the water. How much butane burns? Use $c = 4200\,\text{J/(kg\,K)}$.

**Podatki:** $m_{\text{water}} = 2.0\,\text{kg}$, $t_1 = 20\,^\circ\text{C}$, $t_2 = 100\,^\circ\text{C}$, $c = 4200\,\text{J/(kg\,K)}$, $q = 46\,\text{MJ/kg} = 4.6 \cdot 10^7\,\text{J/kg}$, efficiency $\eta = 0.50$
**Iščemo:** mass of butane $m_{\text{g}}$

:::formula
$Q_{\text{water}} = m_{\text{water}}\,c\,\Delta T$, $Q_{\text{g}} = \dfrac{Q_{\text{water}}}{\eta}$, from $Q_{\text{g}} = q\,m_{\text{g}}$ it follows that $m_{\text{g}} = \dfrac{Q_{\text{g}}}{q}$
:::

**Rešitev:**

1. Heat received by the water: $Q_{\text{water}} = 2.0\,\text{kg} \cdot 4200\,\text{J/(kg\,K)} \cdot 80\,\text{K} = 672\,000\,\text{J}$.
2. Only half goes into the water, so the fuel must release twice as much: $Q_{\text{g}} = \dfrac{672\,000\,\text{J}}{0.50} = 1\,344\,000\,\text{J}$.
3. Mass of the fuel: $m_{\text{g}} = \dfrac{1\,344\,000\,\text{J}}{46\,000\,000\,\text{J/kg}} \approx 0.029\,\text{kg}$.
4. Answer: approximately $29\,\text{g}$ of butane burns. A cartridge with $230\,\text{g}$ of butane is enough for approximately eight such pots.

## Pogoste napake

- **Confusing heat and temperature.** “Hot tea in a flask contains a lot of heat.” Heat is energy that is being *transferred*; the tea has a high temperature and a lot of internal energy. Correct: speak of heat only when energy passes from one body to another.
- **$Q = mc\Delta T$ during a phase transition.** “Ice melts at a constant $0\,^\circ\text{C}$, so $\Delta T = 0$ and $Q = 0$.” Melting still needs energy, because it is used to move the particles apart. Correct: during a phase transition use $Q = mq_t$ or $Q = mq_i$.
- **“A stronger flame, hotter boiling water.”** During boiling the extra heat goes into evaporation, and the temperature stays at the boiling point. Correct: a stronger flame means only faster evaporation.
- **A forgotten section or the wrong $c$.** “From snow at $-10\,^\circ\text{C}$ to water at $92\,^\circ\text{C}$ is $102\,\text{K}$, so $Q = 1.0 \cdot 4200 \cdot 102\,\text{J}$.” The melting is missing, and ice has a different $c$ from water. Correct: divide into sections as in Example 3.
- **Mass in grams.** “$Q = 250 \cdot 4200 \cdot 20$” for $250\,\text{g}$ of water gives a heat $1000$ times too large, because $c$ is given per kilogram. Correct: first $250\,\text{g} = 0.25\,\text{kg}$.

## Povzetek

- Internal energy is the sum of the kinetic and potential energies of the particles of a body.
- Heat $Q$ is energy that is transferred from a warmer to a colder body because of a temperature difference; we measure it in $\text{J}$.
- Heating and cooling: $Q = mc\Delta T$, $\Delta T = t_2 - t_1$; water has a large $c \approx 4200\,\text{J/(kg\,K)}$.
- During a phase transition the temperature stands still: $Q = mq_t$ (melting) or $Q = mq_i$ (evaporation); for water $334\,\text{kJ/kg}$ and $2260\,\text{kJ/kg}$.
- The boiling point depends on the pressure: on Kredarica water boils at approximately $92\,^\circ\text{C}$.
- We solve problems with transitions section by section along the heating curve and add up the heats.
- Combustion: $Q = q\,m$; $q$ is the specific heat of combustion (butane $46\,\text{MJ/kg}$).

## Drugače: Z analogijo

Think of the heating curve as the elevation profile of a hiking trail on a map. The distance walked is the heat supplied $Q$, the altitude is the temperature $t$.

- On the sloping sections you gain height with every step. The specific heat capacity is like the gentleness of the trail: for water the trail is gentle (a lot of walking for a little height), for sand it is steep.
- A phase transition is a flat plateau: you walk and make an effort, but the altitude stays the same. The plateau for boiling is almost seven times as long as the plateau for melting.
- A larger mass is like a longer trail at the same scale: all the sections get longer in the same ratio.

The analogy has a limit: on a real trail the altitude can fall even as you walk forwards. On the heating curve the temperature never falls while heat is being supplied; it falls only if the body gives off heat.

## Drugače: Bolj natančno

**Why does the temperature stand still during melting?** Temperature is linked to the average kinetic energy of the particles. In ice the water molecules are bound in an ordered crystal lattice. At the melting point the energy supplied does not speed the particles up but tears them out of the lattice; their potential energy increases. When all the ice has melted, the energy again increases the kinetic energy and the temperature begins to rise.

**When does $Q = mc\Delta T$ hold?** When $c$ is constant in the temperature range considered; in reality it changes somewhat with temperature.

**A calorimeter is not completely neutral.** In section 4 we assumed that only the water and the iron exchange heat. A real calorimeter heats up or cools down together with the water, so in a precise measurement we also take into account the heat of the vessel, $C\,\Delta T$, where $C$ is the heat capacity of the vessel in $\text{J/K}$.
## Preveri se

? In a mountain hut someone says: “A tub of lukewarm bath water contains more heat than a cup of boiling tea.” What is correct in terms of physics?
- They are right: there is more water in the tub, so there is more heat in it.
~ A body does not have heat, it has internal energy. Heat is only the energy that passes across because of a temperature difference.
- The tea has more heat, because it has a higher temperature.
~ Temperature is not energy. The tea is hotter, but it has much less water, so it has less internal energy than the tub.
+ The tub has more internal energy, the tea a higher temperature; heat is the energy that would flow from the tea to the lukewarm water if we brought them into contact.
- The tub and the tea have the same heat, because both are in the same room.
~ Being in the same room does not make the energies equal. The tea has a different temperature, and the tub a much larger mass.
> Every body has internal energy; the tub has more because of its large mass. Heat is not something that a body contains, but energy that flows from a warmer to a colder body.

? Arrange the processes from the one that needs the least heat to the one that needs the most. Everything applies to $1\,\text{kg}$ of the substance.
1. heating ice by $10\,\text{K}$
2. heating water by $10\,\text{K}$
3. melting ice at $0\,^\circ\text{C}$
4. heating water from $0$ to $100\,^\circ\text{C}$
5. evaporating water at $100\,^\circ\text{C}$
> Heats: $21\,\text{kJ}$; $42\,\text{kJ}$; $334\,\text{kJ}$; $420\,\text{kJ}$; $2260\,\text{kJ}$. Ice has half the $c$ of water, and evaporation needs the most.

? We close a pressure cooker tightly, so the pressure inside it is higher than outside. What happens to the boiling point of the water in it?
+ The boiling point rises above $100\,^\circ\text{C}$, so the food cooks faster.
- The boiling point stays $100\,^\circ\text{C}$, because this is the boiling point of water.
~ $100\,^\circ\text{C}$ applies only at normal atmospheric pressure. The boiling point depends on the pressure.
- The boiling point falls, as on Kredarica.
~ On Kredarica the pressure is lower, so the boiling point is lower too. In a pressure cooker the pressure is higher, so the boiling point is higher.
- The boiling point does not change; the water only evaporates faster, as with a stronger flame.
~ A stronger flame changes only the rate of evaporation. It is the pressure that changes the boiling point, not the power of the burner.
> At higher pressure water boils at a higher temperature. In a pressure cooker water boils above $100\,^\circ\text{C}$, so the food receives enough heat sooner.

? At a rest stop you add $0.20\,\text{kg}$ of water at $15\,^\circ\text{C}$ to a flask with $0.30\,\text{kg}$ of tea at $90\,^\circ\text{C}$. What is the final temperature in $^\circ\text{C}$? Tea has the same $c$ as water; neglect heat losses.
= 60 °C | 0.5
~ 52.5 | This is the simple average of the two temperatures. There is more tea than water, so the final temperature is closer to $90\,^\circ\text{C}$.
~ 45 | You swapped the masses. There is more of the hot tea ($0.30\,\text{kg}$), so the final temperature is closer to the temperature of the tea.
> $Q_{\text{given off}} = Q_{\text{received}}$: $0.30 \cdot c\,(90 - t_k) = 0.20 \cdot c\,(t_k - 15)$. $c$ cancels: $t_k = \dfrac{0.30 \cdot 90 + 0.20 \cdot 15}{0.50}\,^\circ\text{C} = 60\,^\circ\text{C}$.

? The graph shows how the temperature of $0.50\,\text{kg}$ of an unknown solid changes as we supply heat to it. Read the data you need from the graph and calculate the specific latent heat of fusion of the substance in $\text{kJ/kg}$.
:::risba graf
opis: A graph of temperature in °C against the heat supplied in kJ for 0.50 kg of an unknown substance. From 0 to 20 kJ the temperature rises from 20 to 80 °C. From 20 to 70 kJ it stays at 80 °C. From 70 to 100 kJ it rises from 80 to 120 °C.
x: 0 .. 100 | 10 | Q [kJ]
y: 0 .. 140 | 20 | t [°C]
črta: 0; 20 -> 20; 80 -> 70; 80 -> 100; 120 | modra debelo
:::
= 100 kJ/kg | 2
~ 50 | This is the heat needed to melt all of the substance. You still have to divide it by the mass $0.50\,\text{kg}$.
~ 140 | You took the heat at the end of the horizontal section ($70\,\text{kJ}$). Only the difference $70 - 20 = 50\,\text{kJ}$ counts for melting.
~ 160 | You took the temperature of the melting point ($80$) instead of the heat. Read the start and the end of the horizontal section on the horizontal axis.
> Melting is the horizontal section at $80\,^\circ\text{C}$, from $20$ to $70\,\text{kJ}$, so $Q = 50\,\text{kJ}$. Therefore $q_t = \dfrac{50\,\text{kJ}}{0.50\,\text{kg}} = 100\,\text{kJ/kg}$.

? In a cool bag there are $200\,\text{g}$ of ice at $-5\,^\circ\text{C}$. How much heat does it receive to become water at $20\,^\circ\text{C}$? Give the answer in $\text{kJ}$. Use $c_{\text{ice}} = 2100\,\text{J/(kg\,K)}$, $c_{\text{water}} = 4200\,\text{J/(kg\,K)}$, $q_t = 334\,000\,\text{J/kg}$.
= 85.7 kJ | 0.5
~ 18.9 | You forgot the melting. At $0\,^\circ\text{C}$ the ice receives another $0.20 \cdot 334\,000\,\text{J} = 66\,800\,\text{J}$, even though the temperature does not change.
~ 21 | You calculated only $0.20 \cdot 4200 \cdot 25\,\text{J}$: without melting and with $c$ of water for the ice too.
~ 87.8 | You have the melting, but you also heated the ice with $c$ of water. Ice has $c = 2100\,\text{J/(kg\,K)}$.
~ 85700 | If you calculated correctly in J, divide by 1000: $85\,700\,\text{J} = 85.7\,\text{kJ}$. If, however, you substituted the mass in grams, you got 1000 times too much: $200\,\text{g} = 0.20\,\text{kg}$.
> Section by section: ice to $0\,^\circ\text{C}$: $0.20 \cdot 2100 \cdot 5\,\text{J} = 2100\,\text{J}$; melting: $0.20 \cdot 334\,000\,\text{J} = 66\,800\,\text{J}$; water to $20\,^\circ\text{C}$: $0.20 \cdot 4200 \cdot 20\,\text{J} = 16\,800\,\text{J}$. In total $85\,700\,\text{J} = 85.7\,\text{kJ}$.

? In a mountain hut they heat $10\,\text{kg}$ of water on a wood-burning stove from $15\,^\circ\text{C}$ to $75\,^\circ\text{C}$. Dry firewood has a specific heat of combustion of $15\,\text{MJ/kg}$, and $30\,\%$ of the heat released passes into the water. How many kilograms of firewood must they burn? Use $c = 4200\,\text{J/(kg\,K)}$.
= 0.56 kg | 0.01
~ 0.17 | This would be the case if all the heat went into the water. Only $30\,\%$ goes into the water, so the fuel must release more: divide by $0.30$.
~ 0.05 | You multiplied by the efficiency instead of dividing. The heat released must be greater than the heat received by the water.
~ 560 | This is the mass in grams. The question asks for kilograms.
> The water receives $Q_{\text{water}} = 10 \cdot 4200 \cdot 60\,\text{J} = 2\,520\,000\,\text{J}$. The firewood must release $Q_{\text{g}} = \dfrac{2\,520\,000\,\text{J}}{0.30} = 8\,400\,000\,\text{J}$, so $m_{\text{g}} = \dfrac{8.4 \cdot 10^6\,\text{J}}{1.5 \cdot 10^7\,\text{J/kg}} = 0.56\,\text{kg}$.

:::simboli
\Delta W_n | change of internal energy | \Delta W_n = Q | J | when there is no work
W_n | internal energy | | J | kinetic and potential energies of the particles
Q | heat | Q = m\,c\,\Delta T | J | in heating $Q > 0$, in cooling $Q < 0$
m | mass | | kg
c | specific heat capacity | c = \frac{Q}{m\,\Delta T} | J/(kg\,K) | water 4200 J/(kg K)
\Delta T | change of temperature | \Delta T = t_2 - t_1 | K | a difference of 1 K is equal to a difference of 1 °C
t | temperature | | ^\circ C | axis of the heating curve
t_1 | initial temperature | | ^\circ C | at the start of heating or cooling
t_2 | final temperature | | ^\circ C | at the end of heating or cooling
\Delta T_1 | change of temperature of the snow up to the melting point | \Delta T_1 = 0\,^\circ\text{C} - t_1 | K
\Delta T_2 | change of temperature of the water from the melting point | \Delta T_2 = t_2 - 0\,^\circ\text{C} | K
q_t | specific latent heat of fusion | q_t = \frac{Q}{m} | J/kg | water 334 kJ/kg
q_i | specific latent heat of vaporisation | q_i = \frac{Q}{m} | J/kg | water 2260 kJ/kg
Q_{\text{given off}} | heat given off by the warmer body | | J
Q_{\text{received}} | heat received by the colder body | | J | in a calorimeter $Q_{\text{given off}} = Q_{\text{received}}$
t_k | common final temperature | | ^\circ C | once the temperatures have become equal
m_{\text{water}} | mass of the water | | kg
t_{\text{water}} | initial temperature of the water | | ^\circ C | in section 4: 80 °C
m_{\text{Fe}} | mass of the iron | | kg
c_{\text{Fe}} | specific heat capacity of iron | | J/(kg\,K) | 450 J/(kg K)
t_{\text{Fe}} | initial temperature of the iron | | ^\circ C | in section 4: 20 °C
Q_1 | heat of the first section | | J | Example 3: heating the snow; Example 4: melting
Q_2 | heat of melting in Example 3 | Q_2 = m\,q_t | J
Q_3 | heat for heating the water to the boiling point | Q_3 = m\,c_{\text{water}}\,\Delta T_2 | J
c_{\text{ice}} | specific heat capacity of ice | | J/(kg\,K) | 2100 J/(kg K)
c_{\text{water}} | specific heat capacity of water | | J/(kg\,K) | 4200 J/(kg K)
C | heat capacity of the vessel | C = \frac{Q}{\Delta T} | J/K | calorimeter
q | specific heat of combustion (calorific value) | q = \frac{Q}{m} | J/kg | butane 46 MJ/kg; on the formula sheet $Q = qm$
Q_{\text{g}} | heat released in burning | Q_{\text{g}} = q\,m_{\text{g}} | J
m_{\text{g}} | mass of the fuel | m_{\text{g}} = \frac{Q_{\text{g}}}{q} | kg
Q_{\text{water}} | heat received by the water | Q_{\text{water}} = m_{\text{water}}\,c\,\Delta T | J
\eta | efficiency | \eta = \frac{Q_{\text{water}}}{Q_{\text{g}}} | – | fraction of the heat released that passes into the water
:::

<<RACUN
vrednost: 2*10*4200 | 84000
vrednost: 1*4200*80 | 336000
vrednost: (4200*80+450*20)/(4200+450) | 74.19
vrednost: 40/4.2 | 9.52
vrednost: 40/0.8 | 50
vrednost: 2*4200*50 | 420000
vrednost: 9000/(0.50*40) | 450
vrednost: 1.0*2100*10 + 1.0*334000 + 1.0*4200*92 | 741400
vrednost: 1.0*4200*8 | 33600
vrednost: 0.50*334000 + 0.50*4200*8 | 183800
vrednost: 0.001*2260000 + 0.001*4200*65 | 2533
vrednost: 0.25*4200*20 | 21000
vrednost: (70-20)/0.50 | 100
vrednost: 0.20*2100*5 + 0.20*334000 + 0.20*4200*20 | 85700
vrednost: 0.20*2100*5 + 0.20*4200*20 | 18900
vrednost: 0.20*4200*25 | 21000
vrednost: 0.20*4200*25 + 0.20*334000 | 87800
vrednost: 741400/750 | 988.5
vrednost: 3098*0.1 | 309.8
vrednost: (0.30*90 + 0.20*15)/0.50 | 60
vrednost: 4200*(80-74.19) | 24402
vrednost: 450*(74.19-20) | 24386
vrednost: 84*0.1 | 8.4
vrednost: 418*0.1 | 41.8
vrednost: 838*0.1 | 83.8
vrednost: 2.0*4200*80 | 672000
vrednost: 672000/0.50 | 1344000
vrednost: 1344000/46000000 | 0.02922
vrednost: 230/29.2 | 7.88
vrednost: 10*4200*60 | 2520000
vrednost: 2520000/0.30 | 8400000
vrednost: 8400000/15000000 | 0.56
vrednost: 2520000/15000000 | 0.168
vrednost: 2520000*0.30/15000000 | 0.0504
>>
