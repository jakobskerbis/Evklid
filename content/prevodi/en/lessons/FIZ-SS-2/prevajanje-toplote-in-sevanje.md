---
izvirnik: 18d896d2b4fd
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1879 in Vienna, Jožef Stefan was studying measurements by the Irish physicist John Tyndall. Tyndall heated a platinum wire and measured how much heat it radiated. At approximately $1200\,^\circ\mathrm{C}$ the wire radiated almost twelve times as much as at approximately $525\,^\circ\mathrm{C}$. The temperature in degrees Celsius had not even tripled. So where does the factor of twelve come from?

Stefan wrote the temperatures in kelvins: $798\,\mathrm{K}$ and $1473\,\mathrm{K}$. Their ratio is approximately $1.85$, and its fourth power is about $11.6$. This is how **Stefan's law** came about: the rate at which heat is radiated is proportional to the fourth power of the absolute temperature.

Today the same law is used by the contactless thermometer that measures a fever on your forehead in one second at the doctor's. But your body also gives off heat all the time by **conduction**: through skin, fat and clothing. How fast heat flows through a layer of a substance and how much heat a body radiates are described by two equations.

## Razlaga

**Rate of heat flow.** From the previous lesson you know that heat $Q$ is energy that passes from a warmer to a colder body. For health it often matters not only how much heat the body loses, but how fast. The heat that passes across in one second is the **rate of heat flow** $P$. We measure it in watts, $1\,\mathrm{W} = 1\,\mathrm{J/s}$:

$$P = \frac{Q}{t}$$

**Picturing conduction.** Imagine a layer of fat under the skin as a slab. On the left side is warm internal tissue, on the right the colder skin. Heat flows from left to right. The particles on the warm side vibrate more strongly, and collisions pass the energy on, particle by particle. The substance itself stays in place. This way of transferring heat is called **conduction**.

What happens to the heat flow through such a slab if we change one thing at a time:

| We change | Rate of heat flow |
|---|---|
| area $\times 2$ | $\times 2$ |
| temperature difference $\times 2$ | $\times 2$ |
| thickness $\times 2$ | $\div 2$ |
| copper instead of fat | much larger |

A wider slab is like several parallel paths for the heat. A larger temperature difference “drives” the heat more strongly. A thicker layer, on the other hand, makes the path longer.

:::premisli
Why does your body curl up into a ball by itself in the cold, with your arms close to your body?
---
This reduces the area of skin that is exposed to the cold. For the same temperature difference and thickness the rate of heat flow is proportional to the area, so the loss is smaller.
:::

**Thermal conductivity.** The last row of the table says that the heat flow also depends on the substance. This property is described by the **thermal conductivity** $\lambda$. Approximate values:

| Substance | $\lambda$ [W/(m K)] |
|---|---|
| copper | $400$ |
| glass | $1$ |
| water | $0.6$ |
| muscle | $0.5$ |
| fat | $0.2$ |
| air | $0.025$ |

Still air is an excellent insulator. That is why a woollen jumper keeps you warm: it traps a lot of air between its fibres. Wet clothing, however, loses its air and conducts almost like water.

We write all of this in one equation for a slab with area $S$, thickness $d$ and temperature difference $\Delta T$ between its sides:

$$P = \frac{\lambda S \Delta T}{d}$$

You can substitute the temperature difference in kelvins or in degrees Celsius, because the difference is the same in both. But always substitute the thickness in metres and the area in $\mathrm{m^2}$.

**Radiation.** Heat reaches the Earth from the Sun through empty space, where there is nothing to conduct it. It is carried by **radiation**: electromagnetic waves emitted by every body with a temperature above absolute zero. A glowing wire emits visible light, your skin invisible infrared light. This is exactly what a thermal camera captures.

The heat radiated per second by one square metre of surface is the **heat flux** $j$. For a body that absorbs all the radiation falling on it (a **black body**), Stefan's law holds:

$$j = \sigma T^4$$

$\sigma = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$ is the Stefan constant, and $T$ is the temperature of the surface **in kelvins**. Skin is very close to a black body. A whole body with surface area $S$ radiates:

$$P = \sigma S T^4$$

The fourth power is strong. At twice the absolute temperature a body radiates $2^4 = 16$ times as much, at three times the absolute temperature $81$ times as much.

In the simulation “Stefan's law: radiation of a hot body” below, set the temperature to $5800\,\mathrm{K}$ and the radius to $1\,R_\odot$ (this is the Sun). First predict by what factor the radiated power increases if you double the temperature. Then double it to $11\,600\,\mathrm{K}$, leave the radius as it is, and check your prediction.

**A body also receives.** The walls of a room radiate back towards you. If the surroundings have a temperature $T_o$, the body really loses only the difference between the radiated and the received heat flow:

$$P = \sigma S\,(T^4 - T_o^4)$$

:::premisli
A patient with a normal skin temperature is lying in a room where the walls have exactly the same temperature as their skin. What is their rate of heat flow due to radiation? Does the skin stop radiating in this room?
---
The rate of heat flow is zero, because $T^4 - T_o^4 = 0$. But the skin keeps radiating: every second it radiates exactly as much as it receives from the walls.
:::

The third way of transferring heat is **convection**: warm air or water moves and carries heat with it. In convection the substance moves, in conduction it does not.

## Rešeni primeri

### Example 1: a cold compress

We put an ice pack on a swollen knee, with a cotton towel between the skin and the ice. The towel is $3\,\mathrm{mm}$ thick, and the contact with the skin has an area of $150\,\mathrm{cm^2}$. The skin is at $32\,^\circ\mathrm{C}$, the ice at $0\,^\circ\mathrm{C}$. The thermal conductivity of the towel is $0.06\,\mathrm{W/(m\,K)}$. What is the rate of heat flow out of the knee at the start?

**Podatki:** $\lambda = 0.06\,\mathrm{W/(m\,K)}$, $d = 3\,\mathrm{mm}$, $S = 150\,\mathrm{cm^2}$, $T_1 = 32\,^\circ\mathrm{C}$, $T_2 = 0\,^\circ\mathrm{C}$
**Iščemo:** rate of heat flow $P$

:::formula
$P = \dfrac{\lambda S \Delta T}{d}$
:::

**Rešitev:**

1. We convert the units to metres, because $\lambda$ is given per metre: $d = 0.003\,\mathrm{m}$, $S = 0.015\,\mathrm{m^2}$.
2. Temperature difference: $\Delta T = 32 - 0 = 32\,\mathrm{K}$ (the difference is the same in °C and K).
3. $P = \dfrac{0.06 \cdot 0.015 \cdot 32}{0.003} = 9.6\,\mathrm{W}$.
4. Answer: at the start approximately $9.6\,\mathrm{W}$ flows out of the knee. As the skin cools, the rate of heat flow decreases.

### Example 2: how much skin radiates

An adult has a skin area of $1.8\,\mathrm{m^2}$, and the skin temperature is $33\,^\circ\mathrm{C}$. We treat the skin as a black body. At what rate does it radiate heat?

**Podatki:** $S = 1.8\,\mathrm{m^2}$, $T = 33\,^\circ\mathrm{C}$, $\sigma = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$
**Iščemo:** radiated heat flow $P$

:::formula
$j = \sigma T^4$, then $P = j S$
:::

**Rešitev:**

1. We convert the temperature to kelvins, because Stefan's law holds only for absolute temperature: $T = 33 + 273 = 306\,\mathrm{K}$.
2. Heat flux: $j = 5.67 \cdot 10^{-8} \cdot 306^4 \approx 497\,\mathrm{W/m^2}$.
3. Total rate of heat flow: $P = 497 \cdot 1.8 \approx 895\,\mathrm{W}$.
4. Answer: the skin radiates approximately $895\,\mathrm{W}$. This is much more than the body produces at rest (approximately $100\,\mathrm{W}$). Even so, the body does not become too cold, because at the same time it receives radiation from the walls (Example 4).

### Example 3: a contactless thermometer

A thermometer measures that an eardrum radiates a heat flux of $537\,\mathrm{W/m^2}$. We treat the eardrum as a black body. What is its temperature in degrees Celsius? Does the child have a fever (above $38\,^\circ\mathrm{C}$)?

**Podatki:** $j = 537\,\mathrm{W/m^2}$, $\sigma = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$, fever threshold $38\,^\circ\mathrm{C}$
**Iščemo:** temperature $T$

:::formula
From $j = \sigma T^4$ we express $T = \sqrt[4]{\dfrac{j}{\sigma}}$
:::

**Rešitev:**

1. This time the unknown is the temperature, so we rearrange Stefan's law.
2. $T^4 = \dfrac{537}{5.67 \cdot 10^{-8}} \approx 9.47 \cdot 10^{9}\,\mathrm{K^4}$.
3. Fourth root: $T \approx 312\,\mathrm{K}$ (on a calculator, take the square root twice in a row).
4. In degrees Celsius: $312 - 273 = 39\,^\circ\mathrm{C}$.
5. Answer: the eardrum is at approximately $39\,^\circ\mathrm{C}$, so the child has a fever. For comparison: at $37\,^\circ\mathrm{C}$ the thermometer would measure about $524\,\mathrm{W/m^2}$, only a little over $2\,\%$ less.

### Example 4: now it's your turn

A newborn with a skin area of $0.20\,\mathrm{m^2}$ and a skin temperature of $35\,^\circ\mathrm{C}$ is lying in a room where the walls are at $23\,^\circ\mathrm{C}$. At what rate does it lose heat by radiation?

**Podatki:** $S = 0.20\,\mathrm{m^2}$, $T = 35\,^\circ\mathrm{C}$, $T_o = 23\,^\circ\mathrm{C}$, $\sigma = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$
**Iščemo:** rate of heat flow $P$ due to radiation

:::formula
$P = \sigma S\,(T^4 - T_o^4)$
:::

**Rešitev:**

1. In kelvins: $T = 308\,\mathrm{K}$, $T_o = 296\,\mathrm{K}$.
2. The skin radiates $\sigma T^4 \approx 510.3\,\mathrm{W/m^2}$ and receives $\sigma T_o^4 \approx 435.3\,\mathrm{W/m^2}$ from the walls.
3. Calculate the difference per square metre and multiply it by the surface area.

:::premisli
What is the rate of heat flow?
---
The difference is $75.0\,\mathrm{W/m^2}$, and the rate of heat flow is $P = 75.0 \cdot 0.20 = 15.0\,\mathrm{W}$. For a small body this is a lot, which is why incubators have warm walls.
:::

## Pogoste napake

- **Degrees Celsius in Stefan's law.** If you substitute $33^4$ instead of $306^4$, you get a heat flow that is several thousand times too small. Stefan's law holds for absolute temperature, because at $0\,^\circ\mathrm{C}$ a body still radiates. Always add $273$ before you calculate.
- **“Twice as warm radiates twice as much.”** Radiation is proportional not to the temperature but to $T^4$. At twice the absolute temperature the heat flow is $16$ times larger.
- **“Metal is colder than wood.”** In the same room they have the same temperature. Metal has a much higher conductivity, so it draws a larger heat flow from your hand and your hand cools faster. Skin senses the heat flow, not the temperature of the object.
- **“Only hot, glowing bodies radiate.”** Every body radiates, even ice and you. What matters is the difference between the radiation emitted and the radiation received, $T^4 - T_o^4$.
- **Centimetres in the conduction formula.** If you substitute $d = 1\,\mathrm{cm}$ as $1$, you get a heat flow that is a hundred times too small. First convert the thickness and the area to $\mathrm{m}$ and $\mathrm{m^2}$.

## Povzetek

- The rate of heat flow is heat per unit time: $P = \dfrac{Q}{t}$, unit $\mathrm{W}$.
- Conduction through a layer: $P = \dfrac{\lambda S \Delta T}{d}$; $\lambda$ is the thermal conductivity in $\mathrm{W/(m\,K)}$. Metals conduct well, still air and fat poorly.
- Every body radiates. Stefan's law for a black body: $j = \sigma T^4$, $P = \sigma S T^4$, $\sigma = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$, $T$ in kelvins.
- Twice the absolute temperature means $16$ times as much radiation.
- A body loses the difference between what it radiates and what it receives: $P = \sigma S\,(T^4 - T_o^4)$.

## Drugače: Z analogijo

Conduction is very similar to electric current through a resistor, which you know from primary school (Ohm's law):

| Electricity | Heat |
|---|---|
| voltage $U$ | difference $\Delta T$ |
| current $I$ | rate of heat flow $P$ |
| resistance $R$ | $\dfrac{d}{\lambda S}$ |

A longer and thinner wire has a larger resistance; a thicker and narrower layer has a larger “thermal resistance”. In both cases the current is the “driving force” divided by the resistance. Layers that lie on top of each other (skin, fat, T-shirt, jacket) are like resistors connected in series: the resistances add up, which is why several thin layers of clothing keep you warm.

Radiation does not have this analogy: its heat flow is proportional not to the difference of the temperatures but to the difference of their fourth powers.

## Drugače: Iz vsakdanjega življenja

- **Barefoot on tiles.** Tiles and a carpet have the same temperature, but tiles conduct better. They draw more heat from your feet, so they feel colder.
- **A cap for a baby.** A baby's head has a large surface area relative to its body. A cap with trapped air reduces conduction and radiation through this surface.
- **Cold by the window.** In a warm room you feel cold next to a large cold window, even though there is no draught. The window has a low $T_o$, so your body loses more towards it by radiation.
- **The rescuers' gold foil.** An injured person is wrapped in a thin shiny foil. The shiny inner side reflects the infrared radiation of the skin back to the body, and the outer side radiates little, so the body loses less heat by radiation.

## Preveri se

? Three examples are conduction, one is radiation. Which is the odd one out?
- Your hand cools on a metal railing.
~ When you touch metal, heat passes through the substance by collisions of particles; this is conduction.
- A cold compress cools a knee through a towel.
~ Heat passes through the towel from particle to particle. This is conduction.
+ Your face feels the heat of a fireplace from two metres away.
- A spoon in hot tea heats up all the way to the handle.
~ Energy travels along the metal from particle to particle. This is conduction.
> Between the fireplace and your face there is air, which conducts poorly; the heat is carried by infrared radiation.

? A layer of fat has $\lambda = 0.2\,\mathrm{W/(m\,K)}$, area $0.5\,\mathrm{m^2}$ and thickness $1\,\mathrm{cm}$. The temperature difference is $2\,\mathrm{K}$. What is the rate of heat flow?
- $0.2\,\mathrm{W}$
~ You substituted the thickness as $1$ instead of $0.01\,\mathrm{m}$.
- $0.002\,\mathrm{W}$
~ You multiplied by the thickness. A thicker layer reduces the heat flow, so the thickness is in the denominator.
+ $20\,\mathrm{W}$
> $P = \dfrac{0.2 \cdot 0.5 \cdot 2}{0.01} = 20\,\mathrm{W}$.

? A metal door handle and a wooden door are in the same room. Why does the handle feel colder to the touch?
- Because metal has a lower temperature than wood.
~ In the same room they have the same temperature. They differ in conductivity.
+ Because metal conducts better and draws a larger heat flow from your hand.
- Because metal radiates cold towards your hand.
~ Cold is not something that can be radiated. Your hand loses heat, and metal draws it away faster.
> Skin senses how fast it is losing heat. With a larger $\lambda$ the rate of heat flow is larger, so the handle “cools” more.

? Ana is calculating how much $1\,\mathrm{m^2}$ of skin at $33\,^\circ\mathrm{C}$ radiates. Which step is wrong? (1) $j = \sigma T^4$; (2) $j = 5.67 \cdot 10^{-8} \cdot 33^4\,\mathrm{W/m^2}$; (3) $j \approx 0.067\,\mathrm{W/m^2}$.
- Step (1): the correct form would be $j = \sigma T$.
~ The heat flux is not directly proportional to the temperature. Stefan showed that it increases with $T^4$.
+ Step (2): the temperature must be in kelvins, $306\,\mathrm{K}$.
- Step (3): the calculation $5.67 \cdot 10^{-8} \cdot 33^4$ is wrong.
~ This calculation is correct. The mistake comes earlier: the wrong temperature was substituted.
> Stefan's law holds for absolute temperature. With $306\,\mathrm{K}$ we get $j \approx 497\,\mathrm{W/m^2}$.

? A nurse has to protect a patient with hypothermia from losing heat by radiation. What helps most?
- Moving the patient closer to a cold window, where there is more fresh air.
~ A cold window has a low $T_o$, so the difference $T^4 - T_o^4$ would be even larger.
- Nothing, because a hypothermic body with a temperature below $37\,^\circ\mathrm{C}$ does not radiate.
~ Every body above absolute zero radiates, even a hypothermic one.
+ Wrapping the patient in shiny rescue foil and placing them in a room with warm walls.
> The foil reflects the radiation of the skin back to the body, and warm walls (a higher $T_o$) reduce the difference $T^4 - T_o^4$.

? A window pane has an area of $1.2\,\mathrm{m^2}$ and a thickness of $4\,\mathrm{mm}$; the glass has $\lambda = 0.8\,\mathrm{W/(m\,K)}$. The inner surface of the pane is at $15\,^\circ\mathrm{C}$, the outer at $5\,^\circ\mathrm{C}$. What is the rate of heat flow through the pane?
= 2400 W | 10
~ 2.4 | You have to convert the thickness to metres: $4\,\mathrm{mm} = 0.004\,\mathrm{m}$.
~ 9.6 | You forgot to divide by the thickness: $P = \dfrac{\lambda S \Delta T}{d}$.
> $P = \dfrac{\lambda S \Delta T}{d} = \dfrac{0.8\,\mathrm{W/(m\,K)} \cdot 1.2\,\mathrm{m^2} \cdot 10\,\mathrm{K}}{0.004\,\mathrm{m}} = 2400\,\mathrm{W}$. A thin layer of glass insulates poorly, which is why windows have double panes with air between them.

? A metal plate with a surface area of $0.010\,\mathrm{m^2}$ has a temperature of $227\,^\circ\mathrm{C}$ and radiates as a black body. At what rate does it radiate heat? (To a tenth of a watt.)
= 35.4 W | 0.2
~ 1.5 | The temperature must be in kelvins: $T = 227 + 273 = 500\,\mathrm{K}$.
~ 3544 | You forgot to multiply by the surface area $S = 0.010\,\mathrm{m^2}$: this is the heat flux $j$ in $\mathrm{W/m^2}$.
> $T = 500\,\mathrm{K}$, $P = \sigma S T^4 = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)} \cdot 0.010\,\mathrm{m^2} \cdot (500\,\mathrm{K})^4 \approx 35.4\,\mathrm{W}$.

:::simboli
P | rate of heat flow | P = \frac{Q}{t} | W | for radiation $P = \sigma S T^4$
Q | heat | | J
t | time | | s
\lambda | thermal conductivity | | W/(m\,K) | a property of the substance
S | area (surface area of the body) | | m^2
\Delta T | temperature difference between the sides of the layer | | K | the same in K and °C
d | thickness of the layer | | m
j | heat flux | j = \sigma T^4 | W/m^2 | heat flow through $1\,\mathrm{m^2}$ of surface
\sigma | Stefan constant | | W/(m^2\,K^4) | $5.67 \cdot 10^{-8}$
T | absolute temperature of the surface of the body | | K
T_o | absolute temperature of the surroundings (walls) | | K
:::
