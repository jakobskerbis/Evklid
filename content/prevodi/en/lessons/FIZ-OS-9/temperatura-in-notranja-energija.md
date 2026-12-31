---
izvirnik: 0c6f9ccb8211
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nika and her parents are planning a summer trip around the USA. An online map with the weather forecast says $86$ next to New York, $64$ next to San Francisco and $41$ at the top of Mount Washington. Is it scorching in New York or just a mildly warm day? Should she pack shorts or a winter jacket?

The number alone does not tell you enough. You need to know which **temperature scale** it is written on. In the USA temperature is measured in degrees Fahrenheit, in Slovenia in degrees Celsius, and in science often in kelvins. Once you understand how a thermometer works and how the scales match up, you can solve Nika's problem in a minute.

Along the way you will learn something even more important: what temperature actually tells us about a substance.

## Razlaga

**1. What happens in a substance.** Every substance is made of tiny particles (atoms and molecules) that move all the time. In a gas they fly to and fro, in a liquid they slide past one another, in a solid they vibrate about their positions.

In the simulation below (“Motion of particles and temperature”), first cool the substance to $-200\,^\circ\mathrm{C}$, then heat it to $200\,^\circ\mathrm{C}$. Watch the dots: at the higher temperature they move noticeably faster, while at $-200\,^\circ\mathrm{C}$ they slow down but still do not stop.

This is the heart of the idea. **Temperature** tells you how fast the particles of a substance move on average. More precisely: a higher temperature means a higher average kinetic energy of one particle.

**2. Internal energy.** Particles have kinetic energy because they move. Because they attract one another, they also have potential energy. The sum of all these energies of all the particles in a body is called **internal energy** $W_n$. We measure it in joules.

When we heat a body, the particles move faster and the internal energy increases. Think of braking on a bicycle: friction heats up the brakes, and part of the kinetic energy of the bicycle is converted into the internal energy of the brakes.

:::premisli
A cup holds tea at a temperature of $80\,^\circ\mathrm{C}$, and a bathtub holds $150$ litres of water at a temperature of $40\,^\circ\mathrm{C}$. Which has more internal energy? Predict before you look.
---
The bathtub. The particles of the tea do move faster, but there are many hundreds of times more particles in the bathtub. Internal energy is the sum of the energies of **all** the particles, while temperature tells you only the average per particle.
:::

**3. How a thermometer works.** The best known is the liquid thermometer. A glass bulb contains coloured alcohol (mercury in older ones), and a thin tube leads out of it.

When you dip the bulb into warm water, the particles of the water collide with the glass, and the glass passes the energy on to the alcohol. The particles of the alcohol start to move faster and on average move further apart. The alcohol therefore **expands** and the column rises up the tube. Because the tube is thin, even a small change in volume moves the column by a noticeable amount.

A thermometer always shows **its own** temperature. It shows the temperature of the substance only once the thermometer and the substance are equally warm and the column stops. We call this state **thermal equilibrium**.

:::premisli
You push a thermometer from the room ($20\,^\circ\mathrm{C}$) into tea at $70\,^\circ\mathrm{C}$ and read it after only two seconds. Will it show more or less than $70\,^\circ\mathrm{C}$? And what would it show if you read it just as quickly in ice water?
---
Less. The alcohol in the bulb has not yet received enough energy to warm up to the temperature of the tea. The column is still creeping upwards; you take the reading only when it stops. In ice water it is the other way round: the alcohol has not yet given off enough energy, so the thermometer would show too much, and the column would still be creeping downwards.
:::

Besides liquid thermometers there are others. A **digital** one has an electronic sensor whose properties change with temperature. An **infrared** one (for example, held to the forehead) measures the invisible light given off by a surface and does not touch the body at all. A **bimetallic** one has two strips of different metals bonded together; when heated they expand by different amounts, so they bend and move a pointer.

**4. Three scales side by side.** Imagine three thermometers placed next to each other. Each has its own scale, but all three show the same events at the same height:

| Event | Celsius [$^\circ\mathrm{C}$] | Kelvin [$\mathrm{K}$] | Fahrenheit [$^\circ\mathrm{F}$] |
|---|---|---|---|
| absolute zero | $-273$ | $0$ | $-460$ |
| water freezes | $0$ | $273$ | $32$ |
| healthy body | $37$ | $310$ | $98.6$ |
| water boils | $100$ | $373$ | $212$ |

Read the table column by column:

- The **Celsius scale** has two agreed points: ice melts at $0\,^\circ\mathrm{C}$, water boils at $100\,^\circ\mathrm{C}$ (at normal air pressure). The distance between them is divided into $100$ equal parts.
- The **Kelvin scale** has steps of the same size as the Celsius scale, only its zero is elsewhere. It is placed at **absolute zero**, approximately $-273\,^\circ\mathrm{C}$. This is the lowest possible temperature, at which the motion of the particles would be at its smallest. You cannot go lower, so kelvins are never negative. The unit is the kelvin, $\mathrm{K}$ (without “degrees”).
- The **Fahrenheit scale** has $212 - 32 = 180$ parts between the freezing point and the boiling point of water, which is $1.8$ times as many as the Celsius scale. One degree Celsius is therefore $1.8$ degrees Fahrenheit.

**5. Only now the symbols.** We denote the temperature in degrees Celsius by $t$, in kelvins by $T$ and in degrees Fahrenheit by $t_\mathrm{F}$.

Between Celsius and kelvin only the zero shifts:

$$T = t + 273 \qquad t = T - 273$$

Between Celsius and Fahrenheit both the size of the step and the zero change:

$$t_\mathrm{F} = 1.8 \cdot t + 32 \qquad t = \frac{t_\mathrm{F} - 32}{1.8}$$

Because the kelvin and the degree Celsius are steps of the same size, a **temperature difference** is the same in both units: heating by $5\,^\circ\mathrm{C}$ is heating by $5\,\mathrm{K}$.

## Rešeni primeri

### Example 1: the coldest place on the map

A map of the lowest temperatures ever measured marks the Russian station Vostok in Antarctica: $-89\,^\circ\mathrm{C}$. How much is this in kelvins?

**Podatki:** $t = -89\,^\circ\mathrm{C}$
**Iščemo:** the temperature $T$ in kelvins

:::formula
$T = t + 273$
:::

**Rešitev:**

1. We convert Celsius into kelvins by adding, because the zero of the Kelvin scale is $273$ steps below the Celsius zero.
2. $-89 + 273 = 184$
3. Answer: $184\,\mathrm{K}$ was measured at Vostok station. The result is positive, as it must be in kelvins.

### Example 2: Nika's forecast for New York

The weather forecast for New York shows $86\,^\circ\mathrm{F}$. How much is this in degrees Celsius, and what should Nika wear?

**Podatki:** $t_\mathrm{F} = 86\,^\circ\mathrm{F}$
**Iščemo:** the temperature $t$ in $^\circ\mathrm{C}$

:::formula
$t = \dfrac{t_\mathrm{F} - 32}{1.8}$
:::

**Rešitev:**

1. First we subtract $32$, because the freezing point of water on the Fahrenheit scale is at $32$, not at $0$: $86 - 32 = 54$.
2. Then we divide by $1.8$, because a degree Fahrenheit is smaller than a degree Celsius: $\dfrac{54}{1.8} = 30$.
3. Answer: it will be $30\,^\circ\mathrm{C}$ in New York. Shorts, a hat and a bottle of water.

### Example 3: a flight from Ljubljana to Chicago

In the morning Jure flies out of Ljubljana, where it is $12\,^\circ\mathrm{C}$. When he lands in Chicago, a screen at the airport shows $23\,^\circ\mathrm{F}$. By how many degrees Celsius is it colder in Chicago than in Ljubljana? What is this difference in kelvins?

**Podatki:** $t_1 = 12\,^\circ\mathrm{C}$ (Ljubljana), $t_\mathrm{F} = 23\,^\circ\mathrm{F}$ (Chicago)
**Iščemo:** the temperature difference $\Delta t$ in $^\circ\mathrm{C}$ and in $\mathrm{K}$

:::formula
$t_2 = \dfrac{t_\mathrm{F} - 32}{1.8}$, then $\Delta t = t_1 - t_2$
:::

**Rešitev:**

1. Both temperatures must be on the same scale, so we convert Chicago to Celsius: $23 - 32 = -9$.
2. $\dfrac{-9}{1.8} = -5$, so in Chicago it is $t_2 = -5\,^\circ\mathrm{C}$.
3. The difference: $12 - (-5) = 17$, so $\Delta t = 17\,^\circ\mathrm{C}$. Watch out for the double minus: we subtract a negative temperature from a positive one, so the difference gets larger.
4. The kelvin and the degree Celsius are steps of the same size, so the difference is also $17\,\mathrm{K}$.
5. Answer: it is colder in Chicago by $17\,^\circ\mathrm{C}$, or $17\,\mathrm{K}$. (In degrees Fahrenheit the difference would be larger, $1.8 \cdot 17 = 30.6$, because the steps there are smaller.)

### Example 4: your turn

A satellite takes an image showing a map of the surface temperatures of the Julian Alps. On the colour scale beside the map, the summit of Triglav is marked with $268\,\mathrm{K}$. How much is this in degrees Celsius? Can the snow at the summit melt?

**Podatki:** $T = 268\,\mathrm{K}$
**Iščemo:** the temperature $t$ in $^\circ\mathrm{C}$

:::formula
$t = T - 273$
:::

**Rešitev:**

1. We go from kelvins to Celsius by subtracting $273$.
2. Calculate it yourself and decide whether the snow melts, then check:

:::premisli
What is $268 - 273$ and what does it mean for the snow?
---
$t = -5\,^\circ\mathrm{C}$. This is below the freezing point of water, so the snow at the summit does not melt.
:::

## Pogoste napake

- **“A hotter body always has more internal energy.”** The student looks only at the temperature. But internal energy is the sum of the energies of all the particles, so it also depends on the amount of the substance. An iceberg has more internal energy than a cup of boiling tea, because it has incomparably more particles. Temperature tells you the average per particle, not the sum.
- **Subtracting $273$ when converting to kelvins.** The student remembers only the number $273$, but not the direction. Because absolute zero is *below* the Celsius zero, the number of kelvins is always larger: $T = t + 273$. A test: a negative result in kelvins is always wrong.
- **With Fahrenheit, dividing first and only then subtracting.** This turns $50\,^\circ\mathrm{F}$ into $\dfrac{50}{1.8} - 32 \approx -4.2\,^\circ\mathrm{C}$, which is freezing cold instead of a cool morning. Correct: first subtract $32$ (shift of the zero), then divide by $1.8$ (size of the step): $\dfrac{50 - 32}{1.8} = 10\,^\circ\mathrm{C}$.
- **Reading the thermometer immediately.** A thermometer shows its own temperature, not the temperature of the substance. Only when the column stops are the two in thermal equilibrium.
- **“At $0\,^\circ\mathrm{C}$ the particles are at rest.”** The zero of the Celsius scale is only a convention (the freezing point of water). The particles move even at $-200\,^\circ\mathrm{C}$; their motion is at its smallest only at $0\,\mathrm{K}$.

## Povzetek

- A substance is made of particles that move constantly; temperature tells you the average kinetic energy of one particle.
- Internal energy $W_n$ is the sum of the kinetic and potential energies of all the particles; it depends on the temperature and on the amount of the substance.
- A liquid thermometer works because a liquid expands when heated. You read it when it is in thermal equilibrium with the substance.
- Celsius: $0\,^\circ\mathrm{C}$ freezing point, $100\,^\circ\mathrm{C}$ boiling point of water. Kelvin: its zero is at absolute zero, $T = t + 273$, never negative.
- Fahrenheit: $t_\mathrm{F} = 1.8 \cdot t + 32$; to go back, first subtract $32$, then divide by $1.8$.
- A temperature difference is the same in $^\circ\mathrm{C}$ and in $\mathrm{K}$.

## Drugače: Z analogijo

**Temperature and internal energy as motorway traffic.** Imagine the particles as cars on a motorway. Temperature is like the **average speed** of the cars. Internal energy is like the **total energy of all the cars** together.

A short section with ten fast cars has a high average speed but little total energy. A long, full motorway with equally fast cars has the same average but much more total energy. It is the same with the cup and the bathtub: the average (temperature) is not the same as the sum (internal energy).

**Scales as altitude.** On a map we measure height from sea level, which is an agreed zero. Below it there can be negative heights (the Dead Sea lies at about $-430\,\mathrm{m}$). The Celsius scale works like this: the zero is a convention, and below it there are negative temperatures.

The Kelvin scale is as if we measured height from the deepest possible bottom, below which there is nothing more. No point is below it, so there are no negative values. The steps (metres or degrees) are the same size in both cases.

The Fahrenheit scale is like a map that measures in feet instead of metres and has its zero elsewhere: both the size of the step *and* the starting point change.

## Drugače: Iz vsakdanjega življenja

You meet thermometers everywhere, you just do not always notice them:

- **Clinical thermometer.** A digital one under the armpit beeps when it has reached equilibrium with the body. That is why you do not take it out earlier.
- **Infrared forehead thermometer.** It takes the reading in a second because it does not need to warm up: it measures the invisible light given off by the skin.
- **Outside thermometer in a car.** On the way into the hills it switches on the ice warning already at $3\,^\circ\mathrm{C}$: the air is still above zero, but the road surface, especially on a bridge, can be colder, and ice forms there first.
- A **thermometer in a fridge** should show about $4\,^\circ\mathrm{C}$, and in a freezer about $-18\,^\circ\mathrm{C}$.

When travelling, a quick check in your head helps: in the USA $32\,^\circ\mathrm{F}$ is cold (freezing point), $50\,^\circ\mathrm{F}$ cool ($10\,^\circ\mathrm{C}$), $68\,^\circ\mathrm{F}$ pleasant ($20\,^\circ\mathrm{C}$), $86\,^\circ\mathrm{F}$ hot ($30\,^\circ\mathrm{C}$). Every $10\,^\circ\mathrm{C}$ is $18\,^\circ\mathrm{F}$.

## Preveri se

? Three of the units listed measure temperature, one does not. Which is the odd one out?
- kelvin ($\mathrm{K}$)
~ The kelvin is the unit of the Kelvin scale, which starts at absolute zero.
+ joule ($\mathrm{J}$)
- degree Fahrenheit ($^\circ\mathrm{F}$)
~ This is the unit of temperature used in the USA.
- degree Celsius ($^\circ\mathrm{C}$)
~ This is the unit of temperature used in Slovenia.
> In joules we measure energy, including internal energy. Temperature is not energy; it tells you the average kinetic energy of one particle.

? A healthy person has a body temperature of $37\,^\circ\mathrm{C}$. How much is this in kelvins?
- $236\,\mathrm{K}$
~ This is $273 - 37$. You get kelvins by adding, because absolute zero is below the Celsius zero.
- $37\,\mathrm{K}$
~ The step is the same size, but the zero is not. Without adding $273$, a person would be colder than liquid nitrogen.
+ $310\,\mathrm{K}$
- $98.6\,\mathrm{K}$
~ $98.6$ is body temperature in degrees Fahrenheit, not in kelvins.
> $T = t + 273 = 37 + 273 = 310\,\mathrm{K}$.

? We dip an alcohol thermometer into warm water and the column rises. What is the cause?
- Heat flows into the tube as a substance and fills it.
~ Heat is not a substance that could flow into the tube. The tube still contains the same alcohol, it has only expanded.
+ The particles of the alcohol move faster and get further apart, so the alcohol expands.
- The alcohol starts to boil and the bubbles push it upwards.
~ The alcohol in a thermometer does not boil; the column rises steadily even at moderate temperatures.
> A higher temperature means faster motion of the particles, which are on average further apart. The liquid expands, and the thin tube shows this small expansion as a noticeable movement of the column.

? Luka converts $50\,^\circ\mathrm{F}$ into degrees Celsius. Step 1: $\dfrac{50}{1.8} \approx 27.8$. Step 2: $27.8 - 32 = -4.2$. Result: $-4.2\,^\circ\mathrm{C}$. Where is the mistake?
+ Already in step 1: he should first have subtracted $32$ and only then divided by $1.8$.
- In step 2: instead of subtracting he should have added $32$.
~ Adding $32$ is a step in the conversion from Celsius to Fahrenheit, not the other way round. The problem here is the order.
- There is no mistake, $50\,^\circ\mathrm{F}$ really is below freezing.
~ The freezing point is at $32\,^\circ\mathrm{F}$, and $50$ is above it, so the result must not be negative.
> $t = \dfrac{50 - 32}{1.8} = \dfrac{18}{1.8} = 10\,^\circ\mathrm{C}$. First you shift the zero (subtract $32$), then you take into account the size of the step (divide by $1.8$).

? After a bath, Sara leaves $150\,\mathrm{L}$ of water at $40\,^\circ\mathrm{C}$ in the bathtub and a cup of tea at $80\,^\circ\mathrm{C}$ on the shelf. Which is true?
- The tea has more internal energy because it is hotter.
~ A higher temperature means faster particles, but there are far fewer of them in the cup. Internal energy is the sum over all the particles.
- Both have the same internal energy because both are made of water.
~ The same substance does not mean the same energy. What matters is the amount of the substance and the temperature.
+ The particles of the tea move faster, but the water in the bathtub has more internal energy.
> Temperature tells you the average energy of one particle, internal energy the total energy of all the particles. There are many hundreds of times more particles in the bathtub, so the sum is larger.

:::simboli
t | temperature in degrees Celsius | t = T - 273 | ^\circ C
T | temperature in kelvins (absolute temperature) | T = t + 273 | K
t_{\mathrm{F}} | temperature in degrees Fahrenheit | t_\mathrm{F} = 1.8 \cdot t + 32 | ^\circ F
t_1 | temperature in Ljubljana | | ^\circ C
t_2 | temperature in Chicago | t_2 = \dfrac{t_\mathrm{F} - 32}{1.8} | ^\circ C
\Delta t | temperature difference | \Delta t = t_1 - t_2 | ^\circ C | the difference in kelvins is the same
W_n | internal energy (sum of the energies of all the particles) | | J
:::
