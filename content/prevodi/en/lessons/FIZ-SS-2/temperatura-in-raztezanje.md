---
izvirnik: 49763e3dba1a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 17th century the physician Santorio Santorio in Padua was looking for a way to measure a patient's fever instead of just feeling it with the palm of his hand. He used a thermoscope: a glass bulb with air and a long tube in which there was a liquid. When the patient warmed the bulb with their hands or mouth, the air in it expanded and the level in the tube moved. A warmer patient meant a larger movement.

Later the air was replaced by mercury or alcohol, and the tube was given a scale. The idea stayed the same: **we read temperature as a length**, because a substance expands when heated. That is why it is useful to be able to calculate by how much.

The same phenomenon concerns doctors and engineers elsewhere too. When you drink hot tea, a dental filling expands differently from the tooth. A metal implant in a bone is warmer in the body than in the operating theatre. How large are these changes and what do they depend on?

## Razlaga

**Temperature in kelvins.** In physics we often write temperature in kelvins: $T = t + 273\,\mathrm{K}$, where $t$ is the temperature in degrees Celsius. A temperature difference is the same on both scales: heating from $20\,^\circ\mathrm{C}$ to $37\,^\circ\mathrm{C}$ is a change of $\Delta T = 17\,\mathrm{K}$. In expansion only this change counts, not the temperature itself.

**First, an example.** A surgeon fixes a broken bone with a steel plate $12\,\mathrm{cm}$ long. Before the operation the plate is in the theatre at $20\,^\circ\mathrm{C}$, and in the body it warms up to $37\,^\circ\mathrm{C}$. From the laboratory we know: a rod of the same steel, $1\,\mathrm{m}$ long, gets longer by $0.012\,\mathrm{mm}$ when heated by $1\,\mathrm{K}$.

We reason in two steps. If one metre gets longer by $0.012\,\mathrm{mm}$ for $1\,\mathrm{K}$, then for $17\,\mathrm{K}$ it gets longer by $17$ times as much. The plate, however, is only $0.12$ metres long, so its extension is only $0.12$ times as large:

| length | heating | extension |
|---|---|---|
| $1\,\mathrm{m}$ | $1\,\mathrm{K}$ | $0.012\,\mathrm{mm}$ |
| $1\,\mathrm{m}$ | $17\,\mathrm{K}$ | $0.204\,\mathrm{mm}$ |
| $0.12\,\mathrm{m}$ | $17\,\mathrm{K}$ | $0.024\,\mathrm{mm}$ |

In the body the plate gets longer by approximately $0.024\,\mathrm{mm}$, which is less than the thickness of a hair.

**General rule.** The example shows three things. The extension is proportional to the initial length $L_0$ and to the change of temperature $\Delta T$. It also depends on the substance. The substance is described by the **coefficient of linear expansion** $\alpha$: the relative extension (the extension divided by the initial length) when heated by $1\,\mathrm{K}$. For our steel $\alpha = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$, because $0.012\,\mathrm{mm}$ is twelve millionths of a metre. The extension $\Delta L$ is then

$$\Delta L = \alpha L_0 \Delta T$$

The new length is the initial length together with the extension:

$$L = L_0 (1 + \alpha \Delta T)$$

The unit $\mathrm{K^{-1}}$ (“per kelvin”) tells you that $\alpha$ refers to a change of one kelvin. In cooling $\Delta T$ is negative and the body contracts.

| substance | $\alpha$ [$10^{-6}\,\mathrm{K^{-1}}$] | where |
|---|---|---|
| titanium | $8.6$ | bone implants |
| glass | $9$ | thermometers, ampoules |
| tooth enamel | $11$ | tooth |
| steel | $12$ | surgical instruments |
| aluminium | $23$ | crutches, wheelchairs |
| amalgam | $25$ | fillings |

:::premisli
Why should a dentist not choose a filling with an $\alpha$ much larger than that of enamel, even if it is otherwise strong and durable?
---
With hot tea the filling would expand more than the tooth and press on its wall. With ice cream it would contract more than the tooth, so a gap would form at the edge. Repeating these changes loosens the filling, and bacteria get into the gap.
:::

**Why a substance expands.** The particles in a solid vibrate about their positions. At a higher temperature they vibrate more strongly and are on average slightly further apart. Each distance between neighbouring particles increases by only a tiny fraction, but a rod has an enormous number of particles in a row. That is why a longer rod gains more.

In the simulation below (“Thermal expansion”) set $L_0 = 1\,\mathrm{m}$ and $\Delta T = 100\,\mathrm{K}$, then replace aluminium with invar (an alloy of iron and nickel). Notice that invar hardly gets longer at all. That is why it is used to make precise measuring instruments.

**Volume expansion.** A body expands in all directions, not only in length. Take a steel cube and heat it by $100\,\mathrm{K}$. Each edge increases by a factor of $1 + \alpha \Delta T = 1.0012$. The volume of the cube is the edge cubed, so it increases by a factor of $1.0012^3 \approx 1.0036$. This is almost exactly $1 + 3 \cdot 0.0012$: the relative increase in volume is three times that of each edge. For the change of volume $\Delta V$ we write

$$\Delta V = \beta V_0 \Delta T$$

Here $V_0$ is the initial volume and $\beta$ is the **coefficient of volume expansion**. For solids $\beta \approx 3\alpha$. A hollow space in a body (a hole in a plate, the inside of a glass bulb) gets larger when heated, as if it were filled with the same substance.

Liquids have no shape of their own, so for them we give only $\beta$. For water at room temperature $\beta \approx 2.1 \cdot 10^{-4}\,\mathrm{K^{-1}}$, for mercury $1.8 \cdot 10^{-4}\,\mathrm{K^{-1}}$, for alcohol $1.1 \cdot 10^{-3}\,\mathrm{K^{-1}}$. So liquids expand considerably more than solids.

:::premisli
When a thermometer is heated, the glass bulb that holds the alcohol expands too. Estimate how many times more alcohol expands than glass. Will the column of alcohol in the tube therefore still rise?
---
It will. For glass $\beta \approx 3 \cdot 9 \cdot 10^{-6}\,\mathrm{K^{-1}} = 2.7 \cdot 10^{-5}\,\mathrm{K^{-1}}$, for alcohol $1.1 \cdot 10^{-3}\,\mathrm{K^{-1}}$, which is approximately $40$ times as much. The bulb gains a little space, but the alcohol gains much more volume, so it pushes the excess into the tube.
:::

## Rešeni primeri

### Example 1: a titanium implant

A titanium part of a hip prosthesis is $15\,\mathrm{cm}$ long at $20\,^\circ\mathrm{C}$. By how much does it get longer when it warms up to $37\,^\circ\mathrm{C}$ in the body?

**Podatki:** $L_0 = 15\,\mathrm{cm} = 0.15\,\mathrm{m}$, $t_1 = 20\,^\circ\mathrm{C}$, $t_2 = 37\,^\circ\mathrm{C}$, $\alpha = 8.6 \cdot 10^{-6}\,\mathrm{K^{-1}}$
**Iščemo:** extension $\Delta L$

:::formula
$\Delta L = \alpha L_0 \Delta T$
:::

**Rešitev:**

1. Change of temperature: $\Delta T = 37\,^\circ\mathrm{C} - 20\,^\circ\mathrm{C} = 17\,\mathrm{K}$, because the difference is the same in kelvins as in degrees.
2. We substitute: $\Delta L = 8.6 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 0.15\,\mathrm{m} \cdot 17\,\mathrm{K} \approx 2.2 \cdot 10^{-5}\,\mathrm{m}$.
3. In millimetres: $2.2 \cdot 10^{-5}\,\mathrm{m} = 0.022\,\mathrm{mm}$.
4. Answer: the implant gets longer by approximately $0.022\,\mathrm{mm}$, which the bone tolerates without any trouble.

### Example 2: a filling and hot tea

An amalgam filling has a volume of $20\,\mathrm{mm^3}$. When you drink hot tea, the tooth warms up from $37\,^\circ\mathrm{C}$ to $57\,^\circ\mathrm{C}$. By how much does the volume of the filling increase, and by how much does the same volume of enamel increase? For amalgam $\alpha = 25 \cdot 10^{-6}\,\mathrm{K^{-1}}$, for enamel $\alpha = 11 \cdot 10^{-6}\,\mathrm{K^{-1}}$.

**Podatki:** $V_0 = 20\,\mathrm{mm^3}$, $t_1 = 37\,^\circ\mathrm{C}$, $t_2 = 57\,^\circ\mathrm{C}$, amalgam $\alpha = 25 \cdot 10^{-6}\,\mathrm{K^{-1}}$, enamel $\alpha = 11 \cdot 10^{-6}\,\mathrm{K^{-1}}$
**Iščemo:** the increase in volume $\Delta V$ for both substances and the difference

:::formula
$\Delta V = \beta V_0 \Delta T$, for solids $\beta \approx 3\alpha$
:::

**Rešitev:**

1. $\Delta T = 57\,^\circ\mathrm{C} - 37\,^\circ\mathrm{C} = 20\,\mathrm{K}$.
2. Both substances are solids, so $\beta \approx 3\alpha$: amalgam $\beta = 75 \cdot 10^{-6}\,\mathrm{K^{-1}}$, enamel $\beta = 33 \cdot 10^{-6}\,\mathrm{K^{-1}}$.
3. Amalgam: $\Delta V = 75 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 20\,\mathrm{mm^3} \cdot 20\,\mathrm{K} = 0.03\,\mathrm{mm^3}$.
4. Enamel: $\Delta V = 33 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 20\,\mathrm{mm^3} \cdot 20\,\mathrm{K} = 0.0132\,\mathrm{mm^3}$.
5. Difference: $0.03\,\mathrm{mm^3} - 0.0132\,\mathrm{mm^3} = 0.0168\,\mathrm{mm^3}$.
6. Answer: the filling increases by $0.03\,\mathrm{mm^3}$, the enamel by only $0.013\,\mathrm{mm^3}$. With every hot sip the filling has about $0.017\,\mathrm{mm^3}$ of volume “too much” and presses on the tooth.

### Example 3: how big should the bulb of a thermometer be?

An alcohol thermometer for measuring body temperature has a capillary (a thin tube) with a cross-sectional area of $0.02\,\mathrm{mm^2}$. When heated by $1\,\mathrm{K}$, the column should rise by $15\,\mathrm{mm}$, so that the scale is easy to read. What must the volume of the alcohol in the bulb be? Neglect the expansion of the glass.

**Podatki:** $S = 0.02\,\mathrm{mm^2}$, $\Delta h = 15\,\mathrm{mm}$, $\Delta T = 1\,\mathrm{K}$, $\beta = 1.1 \cdot 10^{-3}\,\mathrm{K^{-1}}$ (alcohol)
**Iščemo:** initial volume of the alcohol $V_0$

:::formula
$\Delta V = S \, \Delta h$, then from $\Delta V = \beta V_0 \Delta T$ we express $V_0 = \dfrac{\Delta V}{\beta \, \Delta T}$
:::

**Rešitev:**

1. The excess alcohol fills part of the capillary, which is a cylinder with base area $S$ and height $\Delta h$: $\Delta V = 0.02\,\mathrm{mm^2} \cdot 15\,\mathrm{mm} = 0.3\,\mathrm{mm^3}$.
2. This excess comes from the expansion of the alcohol in the bulb, so $V_0 = \dfrac{0.3\,\mathrm{mm^3}}{1.1 \cdot 10^{-3}\,\mathrm{K^{-1}} \cdot 1\,\mathrm{K}} \approx 273\,\mathrm{mm^3}$.
3. We check that the result makes sense: $273\,\mathrm{mm^3}$ is approximately $0.27\,\mathrm{cm^3}$, which is a few drops that fit into a small bulb.
4. Answer: there must be about $0.27\,\mathrm{cm^3}$ of alcohol in the bulb. We may neglect the glass, because it expands $40$ times less.

### Example 4: now it's your turn

An aluminium crutch is $1.2\,\mathrm{m}$ long. It was left in a car overnight at $-10\,^\circ\mathrm{C}$, then the patient brings it into the hospital, where it is $22\,^\circ\mathrm{C}$. By how much does it get longer?

**Podatki:** $L_0 = 1.2\,\mathrm{m}$, $t_1 = -10\,^\circ\mathrm{C}$, $t_2 = 22\,^\circ\mathrm{C}$, $\alpha = 23 \cdot 10^{-6}\,\mathrm{K^{-1}}$
**Iščemo:** extension $\Delta L$

:::formula
$\Delta L = \alpha L_0 \Delta T$
:::

**Rešitev:**

1. Change of temperature: $\Delta T = 22\,^\circ\mathrm{C} - (-10\,^\circ\mathrm{C}) = 32\,\mathrm{K}$. Watch the minus sign: subtracting a negative temperature is adding.
2. Substitute the data into the formula and convert the result to millimetres.

:::premisli
What is $\Delta L$?
---
$\Delta L = 23 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 1.2\,\mathrm{m} \cdot 32\,\mathrm{K} \approx 8.8 \cdot 10^{-4}\,\mathrm{m}$, which is approximately $0.88\,\mathrm{mm}$.
:::

## Pogoste napake

- **You add $273$ to the change of temperature.** A pupil thinks “in physics always kelvins” and substitutes $290\,\mathrm{K}$ instead of $\Delta T = 17\,\mathrm{K}$. This is wrong, because the $273$ cancels when temperatures are subtracted: the difference is the same on both scales. For expansion, substitute the difference, not the temperature itself.
- **You take $\alpha$ for volume.** Because the table gives only $\alpha$, a pupil substitutes it into $\Delta V = \beta V_0 \Delta T$. But a body grows in three directions, so for solids $\beta \approx 3\alpha$. Without the factor $3$ you get a change of volume that is three times too small.
- **A hole gets narrower when heated.** It seems that a substance that expands “fills in” the hole. In reality the distances between all the particles increase, around the hole too, so the hole gets larger, as if it were made of the same substance. That is why the metal lid of a bottle is easier to unscrew under warm water.
- **You confuse $\Delta L$ with the new length $L$.** A pupil calculates $\alpha L_0 \Delta T$ and writes this down as the length of the rod. This is only the extension, which is tiny compared with $L_0$. The new length is $L = L_0 + \Delta L$.
- **You forget the $10^{-6}$.** If you substitute $\alpha = 12$ instead of $12 \cdot 10^{-6}\,\mathrm{K^{-1}}$, you get an extension longer than the rod itself. Always compare the result with $L_0$: the extension of a solid is almost always below one per cent.

## Povzetek

- When heated, the particles move further apart, so a body expands; when cooled, it contracts.
- Linear expansion: $\Delta L = \alpha L_0 \Delta T$, new length $L = L_0 (1 + \alpha \Delta T)$; $\alpha$ in $\mathrm{K^{-1}}$, for solids of the order of $10^{-5}\,\mathrm{K^{-1}}$.
- Volume expansion: $\Delta V = \beta V_0 \Delta T$; for solids $\beta \approx 3\alpha$, liquids have only $\beta$ and expand more.
- $\Delta T$ is a temperature difference; it is the same in kelvins and in degrees Celsius ($T = t + 273\,\mathrm{K}$).
- Holes and cavities get larger when heated. Substances with different $\alpha$ (a filling and a tooth) expand differently.

## Drugače: Z analogijo

Imagine a row of people standing shoulder to shoulder. At a signal each of them starts swinging their arms left and right. To avoid hitting each other, everyone moves a few centimetres away from their neighbour.

- The more they swing (higher temperature), the further apart they move. This is $\Delta T$.
- A longer row gets longer by more, because each person adds their own little bit. This is $L_0$.
- Some need more space than others (a different substance). This is $\alpha$.

If people are standing in a crowd in a square, they move apart in two directions, not just one. The square gets cramped faster than the row. The particles in a body move apart in all three directions: this is volume expansion, with a coefficient approximately three times larger. The comparison has a limit: the particles in a solid do not move about freely but vibrate about fixed positions.

## Drugače: Bolj natančno

From $L = L_0 (1 + \alpha \Delta T)$ for each edge of a cube we get $V = V_0 (1 + \alpha \Delta T)^3$. When we expand the power:

$$V = V_0 \left(1 + 3\alpha \Delta T + 3\alpha^2 \Delta T^2 + \alpha^3 \Delta T^3\right)$$

Because $\alpha \Delta T$ is typically about $10^{-3}$, $\alpha^2 \Delta T^2$ is of the order of $10^{-6}$ and we neglect it. What remains is $\beta \approx 3\alpha$.

The coefficients are not completely constant: they change slightly as the temperature increases, so the values in tables are given for room temperature. Water stands out most: between $0\,^\circ\mathrm{C}$ and $4\,^\circ\mathrm{C}$ it contracts when heated ($\beta$ is negative there), and it has its greatest density at $4\,^\circ\mathrm{C}$. That is why lakes freeze from the top down.

If we prevent a body from expanding (a clamped rail, a filling in the rigid wall of a tooth), a large force appears. That is why bridges have expansion gaps, and dentists look for materials with an $\alpha$ as close as possible to that of enamel. More precisely, $T = t + 273.15\,\mathrm{K}$, but for calculations $273$ is good enough.

## Preveri se

? Three phenomena are a consequence of thermal expansion, one is not. Which one does not belong?
- There are narrow gaps between the concrete parts of a bridge.
~ The gaps are there precisely because of expansion: in summer the parts of the bridge get longer, and without gaps they would buckle.
- The column of alcohol in a thermometer rises in the heat.
~ A thermometer works by expansion: the alcohol expands more than the glass bulb.
+ An ice cube in a glass of juice melts.
- After years of hot and cold drinks, a filling can come away from the tooth.
~ It comes away because the filling and the enamel expand differently, so this one does belong.
> Melting is a change of state, not expansion. The other three phenomena are caused by a change of length or volume when the temperature changes.

? A steel rod ($\alpha = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$) is $2\,\mathrm{m}$ long. By how much does it get longer when heated from $20\,^\circ\mathrm{C}$ to $70\,^\circ\mathrm{C}$?
- $7.8\,\mathrm{mm}$
~ Here $273$ has been added to the change of temperature. The difference is the same in kelvins as in degrees: $\Delta T = 50\,\mathrm{K}$.
+ $1.2\,\mathrm{mm}$
- $1200\,\mathrm{m}$
~ The factor $10^{-6}$ has been forgotten. An extension longer than the rod is obviously impossible.
> $\Delta L = 12 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 2\,\mathrm{m} \cdot 50\,\mathrm{K} = 1.2 \cdot 10^{-3}\,\mathrm{m} = 1.2\,\mathrm{mm}$.

? A filling has a larger $\alpha$ than enamel. What happens when you eat ice cream?
- The filling and the tooth contract equally, because they have the same temperature.
~ The same change of temperature does not yet mean the same contraction: that also depends on $\alpha$.
+ The filling contracts more than the tooth, so a tiny gap forms at the edge.
- The filling expands, because the cold squeezes the tooth around it.
~ In cooling both substances contract; neither expands. The only difference is by how much.
> In cooling $\Delta T$ is negative. A larger $\alpha$ means a larger contraction, so the filling comes away from the wall of the tooth.

? A pupil is calculating by how much the volume of a steel ball ($V_0 = 10\,\mathrm{cm^3}$, $\alpha = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$) increases when heated by $100\,\mathrm{K}$. (1) They take $\alpha$ from the table. (2) They write $\beta = \alpha = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$. (3) They calculate $\Delta V = \beta V_0 \Delta T$. Which step is wrong?
- step (1)
~ The value of $\alpha$ for steel is correct; the problem is what they do with it.
+ step (2)
- step (3)
~ The formula $\Delta V = \beta V_0 \Delta T$ is correct; they only substitute the wrong $\beta$ into it.
- None, the calculation is correct.
~ The ball expands in all three directions, so the volume coefficient is not equal to the linear one.
> For solids $\beta \approx 3\alpha = 36 \cdot 10^{-6}\,\mathrm{K^{-1}}$. The correct result is $\Delta V = 36 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 10\,\mathrm{cm^3} \cdot 100\,\mathrm{K} = 0.036\,\mathrm{cm^3}$.

? You cannot unscrew the metal cap of a medicine bottle. What helps you most?
- Putting the bottle in the fridge for a few minutes.
~ In cooling the metal contracts more than the glass, so the cap grips the neck even more tightly.
- Cooling only the cap with an ice cube for a moment, because its opening expands when cooled.
~ The opening behaves as if it were made of the same metal: it contracts when cooled and gets larger when heated.
+ Holding the cap under warm water for a short time.
> Steel and aluminium have a larger $\alpha$ than glass. The cap warms up first and expands more, its opening gets larger, so it fits the neck more loosely.

? Steel rails ($\alpha = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$) are $25\,\mathrm{m}$ long at $0\,^\circ\mathrm{C}$. How large must the gap between two rails be for them to just touch at $40\,^\circ\mathrm{C}$? Enter the result in millimetres.
= 12 mm | 0.1
~ 0.012 | This is the result in metres. Convert it to millimetres: $1\,\mathrm{m} = 1000\,\mathrm{mm}$.
~ 36 | For length, the linear coefficient $\alpha$ applies; $3\alpha$ is only for volume.
> $\Delta L = \alpha L_0 \Delta T = 12 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 25\,\mathrm{m} \cdot 40\,\mathrm{K} = 0.012\,\mathrm{m} = 12\,\mathrm{mm}$.

? We fill the tank of a car to the top with $50\,\mathrm{L}$ of petrol at a temperature of $10\,^\circ\mathrm{C}$ ($\beta = 1.0 \cdot 10^{-3}\,\mathrm{K^{-1}}$). By how many litres does the volume of the petrol increase when it warms up to $30\,^\circ\mathrm{C}$? Neglect the expansion of the tank.
= 1.0 L | 0.01
~ 3.0 | Liquids have only the volume coefficient $\beta$, so you do not multiply it by $3$.
~ 1.5 | $\Delta T$ is the temperature difference, $30 - 10 = 20\,\mathrm{K}$, not the final temperature.
> $\Delta V = \beta V_0 \Delta T = 1.0 \cdot 10^{-3}\,\mathrm{K^{-1}} \cdot 50\,\mathrm{L} \cdot 20\,\mathrm{K} = 1.0\,\mathrm{L}$. This litre would spill out of a full tank.

:::simboli
\Delta L | extension | \Delta L = \alpha L_0 \Delta T | m
\alpha | coefficient of linear expansion | \alpha = \frac{\Delta L}{L_0 \Delta T} | K^{-1} | for solids of the order of $10^{-5}\,\mathrm{K^{-1}}$
L_0 | initial length | | m
\Delta T | change of temperature | | K | the same in K and °C
L | new length | L = L_0 (1 + \alpha \Delta T) | m
\Delta V | change of volume | \Delta V = \beta V_0 \Delta T | m^3
\beta | coefficient of volume expansion | \beta = \frac{\Delta V}{V_0 \Delta T} | K^{-1} | for solids $\beta \approx 3\alpha$
V_0 | initial volume | | m^3
V | new volume | V = V_0 + \Delta V | m^3
S | cross-sectional area of the capillary | | m^2
\Delta h | rise of the column in the capillary | \Delta h = \frac{\Delta V}{S} | m
:::
