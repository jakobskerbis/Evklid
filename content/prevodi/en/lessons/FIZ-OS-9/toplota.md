---
izvirnik: 89558fa8af46
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before a concert the singer Nika heats water in a kettle for tea with honey. The kettle hums for more than half a minute before the water is hot enough.

The trumpeter Jure is sitting in a cold church. A cold trumpet sounds flat, so before the performance he holds it in his hands and blows into it softly for a few minutes. When the metal and the air in the trumpet warm up, the pitch corrects itself.

The two scenes are different, but the idea is the same: both bodies have to be heated, and for this we have to supply them with energy. How much? Why is a warm breath enough for Jure, while Nika needs a kettle with a power of $2000\,\mathrm{W}$? The answer depends on how much of the substance we heat, what it is and by how many degrees we heat it.

## Razlaga

**1. One example from start to finish.** Nika heats $0.25\,\text{kg}$ of water from $20\,^\circ\text{C}$ to $80\,^\circ\text{C}$. A meter shows that the kettle supplied the water with $63\,000\,\text{J}$ of energy. The energy that passes from a warmer body (the hot heating plate) to a colder one (the water) because of a difference in temperature is called **heat** $Q$. We measure it in joules; $1\,\text{kJ} = 1000\,\text{J}$. When the water receives heat, its internal energy increases, and its temperature with it.

**2. We change one thing at a time.** What if Nika heated more water, or heated it less? Measurements with the same water:

| mass of water | rise in temperature | heat |
|---|---|---|
| $0.25\,\text{kg}$ | $60\,^\circ\text{C}$ | $63\,000\,\text{J}$ |
| $0.5\,\text{kg}$ | $60\,^\circ\text{C}$ | $126\,000\,\text{J}$ |
| $0.25\,\text{kg}$ | $30\,^\circ\text{C}$ | $31\,500\,\text{J}$ |
| $1\,\text{kg}$ | $1\,^\circ\text{C}$ | $4200\,\text{J}$ |

Twice as much water needs twice as much heat. Half the rise in temperature needs half the heat. Heat is proportional to the mass and to the rise in temperature.

:::premisli
How much heat would Nika need for $0.5\,\text{kg}$ of water that she heats by only $30\,^\circ\text{C}$? Predict from the table before you calculate.
---
Again $63\,000\,\text{J}$. The mass is twice as large (heat $\times 2$), while the rise in temperature is half as large (heat $: 2$). The two effects cancel out.
:::

**3. Per kilogram and per degree.** You get the last row of the table when you divide the heat from the first row by the mass and by the rise in temperature: $63\,000 : 0.25 : 60 = 4200$. This number is a property of water. We call it the **specific heat capacity** $c$: it tells you how much heat $1\,\text{kg}$ of a substance needs to warm up by $1\,^\circ\text{C}$. The unit is $\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$, which is the same as $\dfrac{\mathrm{J}}{\mathrm{kg}\cdot\mathrm{K}}$.

**4. Other substances.** Jure is not heating water but brass (an alloy of copper and zinc), which the trumpet is made of. Each substance has its own $c$ (rounded values):

| substance | $c$ in $\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$ |
|---|---|
| water | $4200$ |
| ice | $2100$ |
| aluminium | $900$ |
| iron | $450$ |
| copper | $390$ |
| brass | $380$ |

For every kilogram and every degree, brass needs less than a tenth of the heat that water needs. That is why a warm breath is enough for Jure, while Nika needs a kettle for the water.

:::premisli
$1\,\text{kg}$ of water and $1\,\text{kg}$ of iron each receive $4200\,\text{J}$ of heat. By how many degrees does each warm up? Why is the difference so large?
---
The water by $1\,^\circ\text{C}$, the iron by about $9\,^\circ\text{C}$ ($4200 : 450 \approx 9.3$). For every degree, iron needs about nine times less heat than water, so the same heat warms it more.
:::

**5. The equation.** We write all of this in one equation:

$$Q = m \cdot c \cdot \Delta T$$

Here $\Delta T = t_{\text{final}} - t_{\text{initial}}$ is the change in temperature, and $t_{\text{initial}}$ and $t_{\text{final}}$ are the initial and final temperatures in $^\circ\text{C}$. A temperature difference is the same in $^\circ\text{C}$ and in kelvins. In heating, $\Delta T > 0$ and the body receives heat. In cooling, $\Delta T < 0$, so $Q < 0$: the body gives off heat.

**6. Other forms.** When you are looking for another quantity, you rearrange the equation:

$$c = \frac{Q}{m \cdot \Delta T}$$

$$\Delta T = \frac{Q}{m \cdot c}$$

The mass must be in kilograms, because $c$ is given per kilogram: $500\,\text{g} = 0.5\,\text{kg}$.

In the simulation below (“Heat: heating and mixing water”), choose water, a mass of $1\,\text{kg}$ and a heater power of $1000\,\mathrm{W}$, and start heating. Then repeat the same with iron. Watch the graph: the line for iron is about nine times steeper, because iron has a value of $c$ about nine times smaller.

## Rešeni primeri

### Example 1: tea for the whole choir

Before choir practice Nika heats $2\,\text{kg}$ of water in a large pot from $15\,^\circ\text{C}$ to $95\,^\circ\text{C}$. How much heat does the water receive?

**Podatki:** $m = 2\,\text{kg}$, $t_{\text{initial}} = 15\,^\circ\text{C}$, $t_{\text{final}} = 95\,^\circ\text{C}$, $c = 4200\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$ (water, from the table)
**Iščemo:** the heat $Q$

:::formula
$Q = m \cdot c \cdot \Delta T$, where $\Delta T = t_{\text{final}} - t_{\text{initial}}$
:::

**Rešitev:**

1. Change in temperature, because the equation needs the difference: $\Delta T = 95 - 15 = 80\,^\circ\text{C}$.
2. Heat: $Q = 2 \cdot 4200 \cdot 80 = 672\,000\,\text{J}$.
3. Answer: the water receives $672\,000\,\text{J} = 672\,\text{kJ}$ of heat.

### Example 2: a trumpet in a cold car

After the concert Jure's trumpet, with a mass of $1100\,\text{g}$, has a temperature of $30\,^\circ\text{C}$. In the cold car it cools to $10\,^\circ\text{C}$. How much heat does it give off?

**Podatki:** $m = 1100\,\text{g}$, $t_{\text{initial}} = 30\,^\circ\text{C}$, $t_{\text{final}} = 10\,^\circ\text{C}$, $c = 380\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$ (brass, from the table)
**Iščemo:** the heat given off $Q$

:::formula
$Q = m \cdot c \cdot \Delta T$, where $\Delta T = t_{\text{final}} - t_{\text{initial}}$; mass in $\text{kg}$
:::

**Rešitev:**

1. Convert the mass to kilograms, because $c$ is given per kilogram: $1100\,\text{g} = 1.1\,\text{kg}$.
2. Change in temperature: $\Delta T = 10 - 30 = -20\,^\circ\text{C}$. It is negative because the trumpet is cooling.
3. Heat: $Q = 1.1 \cdot 380 \cdot (-20) = -8360\,\text{J}$.
4. Answer: the trumpet gives off $8360\,\text{J}$, about $8.4\,\text{kJ}$, of heat to the surroundings (the minus means heat given off).

### Example 3: what is the metallophone bar made of?

A metallophone bar with a mass of $200\,\text{g}$ is lying in the sun. It receives $1800\,\text{J}$ of heat and warms up from $20\,^\circ\text{C}$ to $30\,^\circ\text{C}$. Which metal is it made of?

**Podatki:** $m = 200\,\text{g}$, $Q = 1800\,\text{J}$, $t_{\text{initial}} = 20\,^\circ\text{C}$, $t_{\text{final}} = 30\,^\circ\text{C}$
**Iščemo:** the specific heat capacity $c$ and, from the table, the metal

:::formula
$c = \dfrac{Q}{m \cdot \Delta T}$
:::

**Rešitev:**

1. We are looking for $c$, so we take the form $c = \dfrac{Q}{m \cdot \Delta T}$.
2. Convert the mass: $200\,\text{g} = 0.2\,\text{kg}$.
3. Change in temperature: $\Delta T = 30 - 20 = 10\,^\circ\text{C}$.
4. Calculation: $c = \dfrac{1800}{0.2 \cdot 10} = 900\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$.
5. Compare with the table: aluminium has this value.
6. Answer: the bar is most likely made of aluminium.

### Example 4: your turn

Backstage there is a kettle with $1.5\,\text{kg}$ of water at an initial temperature of $20\,^\circ\text{C}$. The kettle supplies it with $126\,000\,\text{J}$ of heat. What is the final temperature of the water?

**Podatki:** $m = 1.5\,\text{kg}$, $t_{\text{initial}} = 20\,^\circ\text{C}$, $Q = 126\,000\,\text{J}$, $c = 4200\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$ (water, from the table)
**Iščemo:** the final temperature $t_{\text{final}}$

:::formula
$\Delta T = \dfrac{Q}{m \cdot c}$, then $t_{\text{final}} = t_{\text{initial}} + \Delta T$
:::

**Rešitev:**

1. First we look for the change in temperature, so we take the form $\Delta T = \dfrac{Q}{m \cdot c}$.
2. The units are already right (kg, J), no conversion is needed.
3. Calculate it yourself, then check:

:::premisli
What is $\Delta T$ and what is the final temperature?
---
$\Delta T = \dfrac{126\,000}{1.5 \cdot 4200} = \dfrac{126\,000}{6300} = 20\,^\circ\text{C}$, so $t_{\text{final}} = 20\,^\circ\text{C} + 20\,^\circ\text{C} = 40\,^\circ\text{C}$. Be careful: $20\,^\circ\text{C}$ is not the final temperature, only the rise.
:::

## Pogoste napake

- **Mass in grams.** If you substitute $1100$ instead of $1.1$, the result is a thousand times too large, because $c$ is given per kilogram. First convert the mass to $\text{kg}$.
- **One temperature instead of the difference.** What goes into the equation is not $95\,^\circ\text{C}$ but $\Delta T = 95 - 15$. Heat depends on *by how much* the body warms up.
- **Difference the wrong way round.** $\Delta T$ is always final minus initial. If you swap them, you get the wrong sign and confuse heat received with heat given off.
- **“A larger $c$ means stronger heating.”** Exactly the opposite. $c$ tells you how much heat a substance needs for each degree. For the same heat and mass, the substance with the smaller $c$ warms up more.
- **Heat and temperature are the same thing.** Temperature tells you how warm a body is ($^\circ\text{C}$). Heat is transferred energy ($\text{J}$). A large pot and a cup can cool by the same number of degrees, but the pot gives off much more heat.

## Povzetek

- Heat $Q$ is energy that passes from a warmer body to a colder one because of a temperature difference; the unit is $\mathrm{J}$.
- The specific heat capacity $c$ tells you how much heat $1\,\text{kg}$ of a substance needs to warm up by $1\,^\circ\text{C}$; it is a property of the substance.
- $Q = m \cdot c \cdot \Delta T$, where $\Delta T = t_{\text{final}} - t_{\text{initial}}$; in cooling, $Q$ is negative.
- Water has a very large $c$ ($4200\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$), metals a small one, so for the same heat metals warm up more.
- Always convert the mass to kilograms.

## Drugače: Z analogijo

Imagine glasses of different widths into which you pour water.

- The water poured in is the **heat** $Q$.
- The height of the water level is the **temperature**.
- The width of the bottom of the glass is the product $m \cdot c$.

You pour a decilitre into a narrow glass and the level rises a lot. You pour the same decilitre into a wide glass and the level barely moves. It is the same with the same heat for iron (narrow glass) and water (wide glass). A larger mass means a wider glass, and so does a larger $c$.

For the same rise in level, a wide glass needs more water. This is exactly what $Q = m \cdot c \cdot \Delta T$ says.

Where the comparison fails: heat is not a substance that a body could “contain”. It is energy that is transferred when there is a difference in temperature between bodies.

## Drugače: Bolj natančno

The specific heat capacity is **defined** as a quotient:

$$c = \frac{Q}{m \cdot \Delta T}$$

The unit $\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$ follows from the definition. When we multiply the equation by $m \cdot \Delta T$, we get $Q = m \cdot c \cdot \Delta T$.

The product $C = m \cdot c$ is called the **heat capacity** of the body. It tells you how much heat the whole body needs to warm up by $1\,^\circ\text{C}$. The equation is then $Q = C \cdot \Delta T$. Jure's trumpet has $C = 1.1 \cdot 380 = 418\,\mathrm{J/{}^\circ C}$, while the tea in a cup ($0.25\,\text{kg}$) has $C = 0.25 \cdot 4200 = 1050\,\mathrm{J/{}^\circ C}$.

The equation holds as long as the substance does not change its state and $c$ is approximately constant. When a substance melts or boils, it receives heat but its temperature stays the same. In the simulation you can see this for water at $100\,^\circ\text{C}$: the graph becomes horizontal.

## Preveri se

? The table says that brass has $c = 380\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$. What does this tell you about a brass trumpet?
+ Every kilogram of the trumpet needs $380\,\text{J}$ of heat to warm up by $1\,^\circ\text{C}$.
- The whole trumpet needs $380\,\text{J}$ for $1\,^\circ\text{C}$, no matter how heavy it is.
~ The value is for $1\,\text{kg}$ of the substance. A heavier trumpet needs proportionally more heat.
- A kilogram of brass warms up by $380\,^\circ\text{C}$ if we supply it with $1\,\text{J}$.
~ The relationship is the wrong way round: $380\,\text{J}$ is the heat for one degree, not the rise in temperature.
- The trumpet contains $380\,\text{J}$ of heat.
~ Heat is not something a body contains but energy that is transferred. $c$ is a property of the substance.
> The specific heat capacity tells you how much heat $1\,\text{kg}$ of a substance needs to warm up by $1\,^\circ\text{C}$.

? We put equal masses of water, aluminium and copper in the sun so that each receives the same heat. Order them from the smallest to the largest rise in temperature.
- copper, aluminium, water
~ You think that a larger $c$ means stronger heating. The opposite is true: a substance with a larger $c$ needs more heat for every degree.
- They all warm up equally, because the mass and the heat are the same.
~ The mass and the heat are the same, but the substance is not. A different $c$ means a different $\Delta T$.
+ water, aluminium, copper
> From $\Delta T = \dfrac{Q}{m \cdot c}$: for the same $Q$ and $m$, the smaller $c$ is, the larger the rise. Water ($4200$) warms up the least, copper ($390$) the most.

? A cup of tea ($0.2\,\text{kg}$) cools from $80\,^\circ\text{C}$ to $20\,^\circ\text{C}$. What happens to the heat given off if a pot of soup with a mass of $2\,\text{kg}$ cools in the same way ($c$ as for water)?
- It stays the same, because it cools by the same number of degrees.
~ Only the change in temperature is the same. Heat also depends on the mass: $Q = m \cdot c \cdot \Delta T$.
- It is smaller, because the pot cools more slowly.
~ The rate of cooling does not tell you how much heat a body gives off. More of the substance means more heat given off.
+ It is ten times larger.
> $\Delta T$ and $c$ are the same, but the mass of the pot is ten times larger. The pot gives off $504\,000\,\text{J}$, the cup $50\,400\,\text{J}$.

? How much heat does $3\,\text{kg}$ of water need to warm up from $10\,^\circ\text{C}$ to $30\,^\circ\text{C}$? ($c = 4200\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$)
- $126\,000\,\text{J}$
~ This is $3 \cdot 4200 \cdot 10$: you substituted the initial temperature. What goes into the equation is $\Delta T = 30 - 10 = 20\,^\circ\text{C}$.
+ $252\,000\,\text{J}$
- $378\,000\,\text{J}$
~ This is $3 \cdot 4200 \cdot 30$: you substituted the final temperature instead of the change.
- $12\,600\,\text{J}$
~ This is only $3 \cdot 4200$: you forgot to multiply by the change in temperature.
> $\Delta T = 30 - 10 = 20\,^\circ\text{C}$, so $Q = 3 \cdot 4200 \cdot 20 = 252\,000\,\text{J}$.

? A piece of copper with a mass of $200\,\text{g}$ warms up by $50\,^\circ\text{C}$. How much heat does it receive? ($c = 390\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$)
- $3\,900\,000\,\text{J}$
~ You substituted the mass in grams. Because $c$ is given per kilogram, substitute $0.2\,\text{kg}$; your result is a thousand times too large.
+ $3900\,\text{J}$
- $19\,500\,\text{J}$
~ This is $390 \cdot 50$: you forgot to multiply by the mass. That is how much $1\,\text{kg}$ of copper would receive.
> $200\,\text{g} = 0.2\,\text{kg}$, so $Q = 0.2 \cdot 390 \cdot 50 = 3900\,\text{J}$.

:::simboli
Q | heat | Q = m \cdot c \cdot \Delta T | J | negative when the body gives off heat
m | mass | m = \frac{Q}{c \cdot \Delta T} | kg
c | specific heat capacity | c = \frac{Q}{m \cdot \Delta T} | J/(kg\cdot{}^\circ C) | water: $4200\,\mathrm{J/(kg\cdot{}^\circ C)}$
\Delta T | change in temperature | \Delta T = t_{\text{final}} - t_{\text{initial}} | ^\circ C | the same in $^\circ\mathrm{C}$ and in K
t_{\text{initial}} | initial temperature | | ^\circ C
t_{\text{final}} | final temperature | t_{\text{final}} = t_{\text{initial}} + \Delta T | ^\circ C
C | heat capacity of the body | C = m \cdot c | J/{}^\circ C
:::
