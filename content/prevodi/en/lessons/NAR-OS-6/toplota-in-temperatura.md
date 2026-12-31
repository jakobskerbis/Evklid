---
izvirnik: 88dd3d8d9a19
stanje: preverjeno
demo: delci
avtor: AI
---

## Zakaj se tega učimo

During break your classmate Tim explains: “On the Moon it is $-170\,^\circ\mathrm{C}$ at night. If an astronaut in a lunar base leaves a mug of tea on the table, the cold from outside will get into the tea and cool it down. And a thermometer in the tea will show how much heat is still left in it.”

It sounds convincing. But there are **two mistakes** hidden in Tim's words. Once you have worked through this lesson, you will be able to find and correct them.

The question is not just for the classroom. For every space probe, engineers have to know in advance when it will heat up and when it will cool down. If they get it wrong, the electronics freeze at night or overheat during the day.

## Razlaga

**Temperature and the thermometer.** When you pick up a mug, you feel whether it is warm or cold. But your hand is a poor measuring instrument. If you have just been holding a snowball, lukewarm water feels hot to you; if you have just got out of a hot bath, the same water feels cold.

That is why we use a **thermometer**. With it we measure **temperature**, which tells us how warm or cold a body is. Its symbol is $T$ and its unit is the **degree Celsius** ($^\circ\mathrm{C}$). At $0\,^\circ\mathrm{C}$ ice melts, at $100\,^\circ\mathrm{C}$ water boils. We write temperatures below zero with a minus sign: in a freezer it is about $-18\,^\circ\mathrm{C}$.

Measuring correctly takes three steps:

1. Put the bulb of the thermometer into the substance so that it does not touch the bottom or the sides of the container.
2. Wait until the column of liquid in the thermometer stops moving.
3. Take the reading with your eyes level with the top of the column, while the thermometer is still in the substance.

**What is going on in the substance.** You already know that every substance is made of tiny particles that are moving all the time. The higher the temperature, the faster they move. In the simulation below (“Motion of particles and temperature”) set the slider to $-170\,^\circ\mathrm{C}$, as it is at night on the Moon, then to $120\,^\circ\mathrm{C}$, as it is there during the day. Observe how the speed of the particles changes.

**Four objects in the lunar base.** The air in the base has a constant temperature of $20\,^\circ\mathrm{C}$. The astronauts put four objects on the table and measure their temperature:

| Object | Start | A few hours later |
|---|---|---|
| tea | $80\,^\circ\mathrm{C}$ | $20\,^\circ\mathrm{C}$ |
| ice cream | $-10\,^\circ\mathrm{C}$ | $20\,^\circ\mathrm{C}$ |
| moon rock | $-150\,^\circ\mathrm{C}$ | $20\,^\circ\mathrm{C}$ |
| water | $20\,^\circ\mathrm{C}$ | $20\,^\circ\mathrm{C}$ |

Before you read on, find what all the rows have in common. The warm tea cooled down. The cold ice cream and the even colder rock warmed up. The water, which was at the temperature of the air from the start, did not change. In the end all the objects have the same temperature as the air.

:::premisli
An astronaut brings into the base a metal tool that has been lying outside in the sun and is at $90\,^\circ\mathrm{C}$. He leaves it on the table, and outside night falls with $-170\,^\circ\mathrm{C}$. What temperature will the tool have after a few hours? Will it be heating up or cooling down in the meantime?
---
It will cool down until it is at $20\,^\circ\mathrm{C}$, the same as the air in the base. An object warmer than the air always cools to the temperature of the air, never below it. The cold outside the base does not matter, since the tool touches only the air inside the base.
:::

**The rule gets a name.** When two bodies at different temperatures touch, energy passes between them. We call this energy **heat**. By itself, heat always passes **from the warmer body to the colder one**.

A body that receives heat **heats up**: its temperature rises. A body that gives off heat **cools down**: its temperature falls. When the bodies have the same temperature, heat no longer passes between them. We say that they are in **thermal equilibrium**.

Now you can also see why you have to wait when measuring. The thermometer must receive or give off enough heat to have the same temperature as the substance. Only then does it show the right value.

**Cooling on a graph.** The astronaut measured the tea every $5$ minutes and plotted the measurements:

:::risba graf
opis: Graph of tea cooling in the base. The horizontal axis is time from 0 to 30 minutes, the vertical axis is temperature from 0 to 90 degrees Celsius. The tea is at 80 °C at 0 minutes, 57 °C at 5 minutes, 43 °C at 10 minutes, 34 °C at 15 minutes, 29 °C at 20 minutes, 26 °C at 25 minutes and 23 °C at 30 minutes. The dashed horizontal line at 20 °C is the temperature of the air in the base.
x: 0 .. 30 | 5 | t (min)
y: 0 .. 90 | 10 | T (°C)
črta: 0; 20 -> 30; 20 | črtkano siva
napis: 15; 14 | air in the base: 20 °C | sredina | siva
črta: 0; 80 -> 5; 57 -> 10; 43 -> 15; 34 -> 20; 29 -> 25; 26 -> 30; 23 | modra debelo
točka: 0; 80 | 80 °C | desno | modra
točka: 5; 57 | 57 °C | desno | modra
točka: 10; 43 | 43 °C | nad | modra
točka: 15; 34 | | | modra
točka: 20; 29 | | | modra
točka: 25; 26 | | | modra
točka: 30; 23 | 23 °C | nad | modra
:::

In the first $5$ minutes the tea cooled by $23\,^\circ\mathrm{C}$, in the last $5$ minutes by only $3\,^\circ\mathrm{C}$. As long as the difference between the tea and the air is large, heat leaves quickly. As the difference gets smaller, the cooling slows down. The tea never falls below $20\,^\circ\mathrm{C}$.

**By how many degrees?** When we want to know by how much the temperature has changed, we subtract the lower temperature from the higher one. We write the change in temperature as $\Delta T$ (read “delta T”):

$$\Delta T = T_\mathrm{v} - T_\mathrm{n}$$

Here $T_\mathrm{v}$ is the higher temperature and $T_\mathrm{n}$ the lower one. The formula holds for both heating and cooling.

**Heat is not the same as temperature.** A bath with $100$ litres of water and a mug with $0.2$ litres of water can have the same temperature, say $40\,^\circ\mathrm{C}$. But to heat the bath from $20\,^\circ\mathrm{C}$ to $40\,^\circ\mathrm{C}$, you need much more heat than for the mug. More water means more particles that have to be speeded up. Yet a thermometer shows $40\,^\circ\mathrm{C}$ in both: it measures temperature, not heat.

**Mixing water.** In the laboratory we mix two equal amounts of water: one at $60\,^\circ\mathrm{C}$ and one at $20\,^\circ\mathrm{C}$. The warm water gives off heat, the cold water receives it. The mixture is at $40\,^\circ\mathrm{C}$, exactly halfway. For equal amounts of water (if no heat escapes to the surroundings):

$$T_\mathrm{mixture} = \frac{T_1 + T_2}{2}$$

:::premisli
Why can a mixture of water at $60\,^\circ\mathrm{C}$ and water at $20\,^\circ\mathrm{C}$ never be at $80\,^\circ\mathrm{C}$?
---
Heat passes only from the warmer water to the colder water. The warm water loses heat and cools down, so it cannot become warmer than $60\,^\circ\mathrm{C}$. The cold water heats up, but it cannot overtake the warm water. The final temperature is always between the two initial temperatures.
:::

## Rešeni primeri

### Example 1: soup on the space station

An astronaut heats a pouch of soup in a food warmer. At the start the soup is at $20\,^\circ\mathrm{C}$, after heating it is at $75\,^\circ\mathrm{C}$. By how many degrees has the soup heated up?

**Podatki:** initial temperature $20\,^\circ\mathrm{C}$, final temperature $75\,^\circ\mathrm{C}$
**Iščemo:** the change in temperature $\Delta T$

:::formula
$\Delta T = T_\mathrm{v} - T_\mathrm{n}$
:::

**Rešitev:**

1. The higher temperature is the final one: $T_\mathrm{v} = 75\,^\circ\mathrm{C}$. The lower one is the initial one: $T_\mathrm{n} = 20\,^\circ\mathrm{C}$.
2. We subtract: $\Delta T = 75\,^\circ\mathrm{C} - 20\,^\circ\mathrm{C} = 55\,^\circ\mathrm{C}$.
3. Answer: the soup has heated up by $55\,^\circ\mathrm{C}$. It received heat from the warmer, which was hotter than the soup.

### Example 2: day and night on Mars

A thermometer on a rover on Mars showed $15\,^\circ\mathrm{C}$ in the afternoon and $-75\,^\circ\mathrm{C}$ at night. By how many degrees did the air around the rover cool overnight?

**Podatki:** temperature in the afternoon $15\,^\circ\mathrm{C}$, temperature at night $-75\,^\circ\mathrm{C}$
**Iščemo:** the change in temperature $\Delta T$

:::formula
$\Delta T = T_\mathrm{v} - T_\mathrm{n}$; when the temperature passes through zero, we count the degrees in parts: up to $0\,^\circ\mathrm{C}$ and from $0\,^\circ\mathrm{C}$ onwards.
:::

**Rešitev:**

Think of the thermometer as a number line:

:::risba premica
opis: Thermometer scale from minus 80 to 20 degrees Celsius. The night temperature of minus 75 °C and the afternoon temperature of 15 °C are marked. The first jump goes from minus 75 to 0 and measures 75 degrees, the second goes from 0 to 15 and measures 15 degrees.
od: -80
do: 20
korak: 10
točka: -75 | −75 °C
točka: 15 | 15 °C
skok: -75 -> 0 | 75
skok: 0 -> 15 | 15
:::

1. From $-75\,^\circ\mathrm{C}$ to $0\,^\circ\mathrm{C}$ there are $75$ degrees, because the minus sign tells us how far below zero we are.
2. From $0\,^\circ\mathrm{C}$ to $15\,^\circ\mathrm{C}$ there are another $15$ degrees.
3. Altogether: $\Delta T = 75\,^\circ\mathrm{C} + 15\,^\circ\mathrm{C} = 90\,^\circ\mathrm{C}$.
4. Answer: overnight the air around the rover cooled by $90\,^\circ\mathrm{C}$. That is why rovers on Mars must have heaters for their batteries.

### Example 3: how cold must the other water be?

An astronaut has a glass of water at $70\,^\circ\mathrm{C}$. She wants to drink water at $40\,^\circ\mathrm{C}$, so she will add an **equal amount** of colder water. What temperature must the added water have? Assume that no heat escapes to the surroundings.

**Podatki:** $T_1 = 70\,^\circ\mathrm{C}$, $T_\mathrm{mixture} = 40\,^\circ\mathrm{C}$, the amounts of water are equal
**Iščemo:** the temperature of the added water $T_2$

:::formula
$T_\mathrm{mixture} = \dfrac{T_1 + T_2}{2}$, so $T_1 + T_2 = 2 \cdot T_\mathrm{mixture}$
:::

**Rešitev:**

1. The mixture is exactly halfway between $T_1$ and $T_2$, because the amounts are equal.
2. The sum of the two temperatures is twice the temperature of the mixture: $2 \cdot 40\,^\circ\mathrm{C} = 80\,^\circ\mathrm{C}$.
3. From the sum we subtract the known temperature: $T_2 = 80\,^\circ\mathrm{C} - 70\,^\circ\mathrm{C} = 10\,^\circ\mathrm{C}$.
4. We check: $40\,^\circ\mathrm{C}$ is $30$ degrees away from $70\,^\circ\mathrm{C}$, and also $30$ degrees away from $10\,^\circ\mathrm{C}$.
5. Answer: she must add water at $10\,^\circ\mathrm{C}$.

### Example 4: your turn

The air in the lunar base is at $21\,^\circ\mathrm{C}$. An astronaut pours tea at $85\,^\circ\mathrm{C}$. After $10$ minutes a thermometer in the tea shows $65\,^\circ\mathrm{C}$. By how many degrees has the tea already cooled? By how many more degrees at most can it still cool if he leaves it on the table?

**Podatki:** initial temperature of the tea $85\,^\circ\mathrm{C}$, temperature after $10$ minutes $65\,^\circ\mathrm{C}$, air temperature $21\,^\circ\mathrm{C}$
**Iščemo:** the change in temperature so far and the largest further change

:::formula
$\Delta T = T_\mathrm{v} - T_\mathrm{n}$; the tea cools only to the temperature of the air.
:::

**Rešitev:**

1. Cooling so far: the higher temperature is $85\,^\circ\mathrm{C}$, the lower $65\,^\circ\mathrm{C}$.
2. Further cooling stops at the temperature of the air, so the lower temperature is $21\,^\circ\mathrm{C}$.
3. Work out both changes yourself, then check:

:::premisli
By how many degrees has the tea already cooled, and by how many can it still cool?
---
It has already cooled by $85\,^\circ\mathrm{C} - 65\,^\circ\mathrm{C} = 20\,^\circ\mathrm{C}$. It can still cool by $65\,^\circ\mathrm{C} - 21\,^\circ\mathrm{C} = 44\,^\circ\mathrm{C}$, because it stops at the temperature of the air.
:::

## Pogoste napake

- **“Cold passes into a body.”** Tim thought that the cold from the Moon gets into the tea. Cold is neither a substance nor energy, so it cannot travel. The tea cools down because heat **leaves it** for the colder surroundings.
- **“A thermometer measures heat.”** A thermometer measures temperature. A bath and a mug can have the same temperature, but for the same rise in temperature the bath needs much more heat.
- **“When you mix, the temperatures add up.”** Anyone who calculates $20 + 60 = 80$ forgets that the warm water gives off heat when it is mixed. The final temperature is always between the two initial ones; for equal amounts it is halfway.
- **Counting wrongly through zero.** Between $-75\,^\circ\mathrm{C}$ and $15\,^\circ\mathrm{C}$ there are not $60$ degrees (that would be $75 - 15$), but $90$. Count in parts: up to zero and from zero onwards.
- **Reading too early.** If you take the thermometer out of the substance or read it before the column stops moving, the thermometer is not yet in thermal equilibrium with the substance and shows the wrong value.

## Povzetek

- Temperature $T$ tells us how warm or cold a body is. We measure it with a thermometer in degrees Celsius ($^\circ\mathrm{C}$).
- When measuring, the bulb is in the substance, we wait until the column stops moving, and we take the reading at eye level.
- A higher temperature means that the particles move faster.
- Heat is energy that by itself passes from a warmer body to a colder one. A body that receives it heats up; a body that gives it off cools down.
- When bodies have the same temperature, they are in thermal equilibrium and heat no longer passes between them.
- Change in temperature: $\Delta T = T_\mathrm{v} - T_\mathrm{n}$. Through zero we count in parts.
- Two equal amounts of water mixed: $T_\mathrm{mixture} = \dfrac{T_1 + T_2}{2}$. Cold does not pass from body to body; heat is not temperature.

## Drugače: Korak za korakom s številkami

You can solve every problem about heating, cooling or mixing in four steps.

1. **Write down the temperatures.** For example: water $A$ is at $50\,^\circ\mathrm{C}$, water $B$ at $10\,^\circ\mathrm{C}$, the amounts are equal.
2. **Find the direction of the heat.** Heat goes from $A$ to $B$, because $A$ is warmer. $A$ will cool down, $B$ will heat up.
3. **Calculate.** Mixture: $T_\mathrm{mixture} = \dfrac{50 + 10}{2} = 30$, that is $30\,^\circ\mathrm{C}$. Water $A$ cools by $50 - 30 = 20$ degrees, water $B$ heats up by $30 - 10 = 20$ degrees.
4. **Check that it makes sense.** Is the result between the two initial temperatures? $30\,^\circ\mathrm{C}$ is between $10\,^\circ\mathrm{C}$ and $50\,^\circ\mathrm{C}$, so yes.

With equal amounts of water, the warm water cools by as many degrees as the cold water heats up. The heat that one gives off is equal to the heat that the other receives.

## Drugače: Kot zgodba

A mug of tea lives on the International Space Station. Its particles are hot and impatient: they whirl about and crash into each other with all their might. Around the mug is air, whose particles move more slowly.

Where the tea touches the side of the mug and the air, the fast particles of the tea bump into slower ones and pass on some of their energy. This energy, travelling from the faster ones to the slower ones, is heat. The particles of the tea calm down, and the air around the mug warms up a little.

Nobody is sending “cold” into the tea. The story always goes one way: from hot to cold. When the particles of the tea and the particles of the air have, on average, the same energy of motion, the passing on stops. The tea and the air now have the same temperature, and the astronaut has to pour a fresh mug.

## Preveri se

? Which statement about heat is correct?
- Cold passes from the colder body to the warmer one.
~ Cold is neither a substance nor energy, so it does not travel. The warmer body cools down because heat leaves it.
+ By itself, heat passes from the warmer body to the colder one.
- A thermometer shows how much heat there is in a body.
~ A thermometer measures temperature. A bath and a mug can have the same temperature, yet they need very different amounts of heat to warm up.
- Heat also passes between bodies with the same temperature.
~ At the same temperature the bodies are in thermal equilibrium and heat no longer passes between them.
> Heat is energy that passes from a warmer body to a colder one until their temperatures are equal.

? On the Moon it is up to $120\,^\circ\mathrm{C}$ during the day and down to $-170\,^\circ\mathrm{C}$ at night. By how many degrees does the ground cool from day to night?
= 290 °C
~ 50 | You calculated $170 - 120$. Through zero, count in parts: from $120$ to $0$ there are $120$ degrees, and from $0$ to $-170$ another $170$.
~ -50 | The change in temperature is the difference between the higher and the lower temperature, so it is positive. Count in parts through zero.
> $120 + 170 = 290$, so the ground cools by $290\,^\circ\mathrm{C}$.

? Nika solved this problem: “I mix equal amounts of water at $20\,^\circ\mathrm{C}$ and at $60\,^\circ\mathrm{C}$. The mixture is at $20 + 60 = 80\,^\circ\mathrm{C}$.” Where is the mistake?
- There is no mistake, temperatures add up when you mix.
~ If they added up, the mixture would be warmer than the warm water. But the warm water gives off heat, so it cools down.
+ The warm water gives off heat and the cold water receives it, so the mixture is between them: $40\,^\circ\mathrm{C}$.
- The correct way would be $60 - 20 = 40$, because we subtract the temperatures.
~ The result happens to match, but the method is wrong. The difference tells us by how much the two waters differed, not the temperature of the mixture. With water at $30\,^\circ\mathrm{C}$ and $50\,^\circ\mathrm{C}$ you would get $20\,^\circ\mathrm{C}$ instead of $40\,^\circ\mathrm{C}$.
> With equal amounts the mixture is halfway: $\dfrac{20 + 60}{2} = 40$, that is $40\,^\circ\mathrm{C}$.

? In the same base an astronaut let two containers of tea cool from the same initial temperature. One was a small mug, the other a large jug. Which graph belongs to the jug?
:::risba graf
opis: Two graphs of cooling from 80 °C. Graph A falls slowly: 80, 71, 63, 56, 51, 46 and 42 °C at 0, 5, 10, 15, 20, 25 and 30 minutes. Graph B falls quickly: 80, 57, 43, 34, 29, 26 and 23 °C at the same times. The dashed line at 20 °C is the air temperature.
x: 0 .. 30 | 5 | t (min)
y: 0 .. 90 | 10 | T (°C)
črta: 0; 20 -> 30; 20 | črtkano siva
črta: 0; 80 -> 5; 71 -> 10; 63 -> 15; 56 -> 20; 51 -> 25; 46 -> 30; 42 | modra debelo
napis: 30; 46 | A | levo | modra
črta: 0; 80 -> 5; 57 -> 10; 43 -> 15; 34 -> 20; 29 -> 25; 26 -> 30; 23 | oranžna črtkano
napis: 30; 27 | B | levo | oranžna
:::
- Graph B, because the jug contains more heat and gives it off faster.
~ More water has to give off more heat for the same drop in temperature, so it takes longer, not less time.
+ Graph A, because for the same drop in temperature the jug has to give off more heat than the mug.
- Both graphs suit the jug equally well, since the initial temperature is the same.
~ The same initial temperature does not mean the same heat: the amount of water matters.
> The jug has more water. To cool by the same number of degrees it has to give off more heat, so it cools more slowly (graph A).

? In the morning you leave a can of juice from the fridge ($5\,^\circ\mathrm{C}$) on the kitchen table, where it is $22\,^\circ\mathrm{C}$ all day. What temperature is the juice in the afternoon?
= 22 °C | 0.5
~ 5 | The juice does not hold on to the cold. It receives heat from the warmer air until it has the same temperature as the air.
~ 13.5 | You get the halfway point only when you mix equal amounts. There is a huge amount of air in the kitchen, so the juice reaches the temperature of the air.
~ 17 | That is by how much the juice has heated up ($22 - 5$), not its final temperature.
> The juice heats up until it is in thermal equilibrium with the air: $22\,^\circ\mathrm{C}$.

<<RACUN
vrednost: 75-20 | 55
vrednost: 75+15 | 90
vrednost: 2*40 | 80
resi: (70+x)/2=40 | x | 10
vrednost: 85-65 | 20
vrednost: 65-21 | 44
vrednost: 80-57 | 23
vrednost: 26-23 | 3
vrednost: (20+60)/2 | 40
vrednost: (50+10)/2 | 30
vrednost: 120+170 | 290
vrednost: 22-5 | 17
>>

:::simboli
T | temperature | | ^\circ\mathrm{C}
\Delta T | change in temperature | \Delta T = T_\mathrm{v} - T_\mathrm{n} | ^\circ\mathrm{C} | always the higher minus the lower
T_\mathrm{v} | higher temperature | | ^\circ\mathrm{C}
T_\mathrm{n} | lower temperature | | ^\circ\mathrm{C}
T_1 | temperature of the first water before mixing | | ^\circ\mathrm{C}
T_2 | temperature of the second water before mixing | | ^\circ\mathrm{C}
T_\mathrm{mixture} | temperature of the mixture | T_\mathrm{mixture} = \dfrac{T_1 + T_2}{2} | ^\circ\mathrm{C} | holds for equal amounts of water
:::
