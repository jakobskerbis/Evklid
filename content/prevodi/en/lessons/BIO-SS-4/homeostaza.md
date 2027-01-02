---
izvirnik: c4e1496d80f1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Scene one: a tennis match in July, two hours in the sun. The player drinks several bottles of water, but hardly goes to the toilet until evening. When she does, her urine is dark.

Scene two: a winter chess tournament, five hours of sitting in a warm hall. During the game the chess player drinks two litres of tea and has to go to the toilet every hour. His urine is almost colourless.

Two very different days, one full of movement, the other almost without it. Yet the same idea lies behind both: the body measures how much water it has in its blood and constantly corrects this amount. It does the same with body temperature, blood glucose and pH. We call this maintaining of a constant internal environment **homeostasis**. Once you understand its pattern, you can use it to explain diabetes, heat stroke, dehydration in sport and many a question in the Matura.

## Razlaga

**First misconception: the body responds to its surroundings.** The idea suggests itself: a player in a sports hall sweats because the air is hot, while a skier on a drag lift shivers because the air is cold. The body would thus respond directly to its surroundings.

This explanation does not hold up. A runner at $5\,^\circ\mathrm{C}$ is just as sweaty after half an hour of running. The air is cold, and yet he sweats. Why? Muscles convert only about a quarter of the energy from nutrients into movement; the rest is heat. The body does not respond to the air but to the **deviation of its own internal value** from the desired one. The runner's blood temperature rose, and so sweating began.

**Second misconception: “constant” means “unchanging”.** Body temperature is not exactly $37.0\,^\circ\mathrm{C}$ all day long. It is lower in the morning and higher in the afternoon, and during a marathon it can reach $39\,^\circ\mathrm{C}$. Homeostasis does not mean standing still but constant correction: the value fluctuates around the **set point** within a narrow range. The correction uses energy all the time.

**Who measures, who decides, who corrects.** Every such system has three parts:

- a **receptor** detects the change (thermoreceptors in the skin and in the hypothalamus, osmoreceptors that measure the concentration of solutes in the blood);
- a **control centre** compares the measured value with the set point and decides on the response (for temperature and water this is the **hypothalamus**);
- an **effector** carries out the response (sweat glands, blood vessels in the skin, muscles, kidneys, glands).

The control centre and the effector are connected by nerves (fast) or hormones (slower, but longer lasting).

:::risba skica
opis: A negative feedback loop in four boxes. At the bottom left is the variable, for example temperature. An arrow goes up to the receptor, from the receptor right to the control centre, from the control centre down to the effector, and from the effector left back to the variable. Below the two lower boxes it says: the response reduces the deviation.
območje: 0; 0 .. 12; 8
enota: 25
pravokotnik: 0,5; 5 .. 4,5; 7 | modra
pravokotnik: 7,5; 5 .. 11,5; 7 | modra
pravokotnik: 7,5; 1,5 .. 11,5; 3,5 | modra
pravokotnik: 0,5; 1,5 .. 4,5; 3,5 | oranžna
napis: 2,5; 6 | receptor | sredina
napis: 9,5; 6 | centre | sredina
napis: 9,5; 2,5 | effector | sredina
napis: 2,5; 2,5 | temperature | sredina
puščica: 2,5; 3,5 -> 2,5; 5 | detects | desno
puščica: 4,5; 6 -> 7,5; 6 | signal | nad
puščica: 9,5; 5 -> 9,5; 3,5 | command | levo
puščica: 7,5; 2,5 -> 4,5; 2,5
napis: 6; 0,7 | the response reduces the deviation | sredina
podnapis: Negative feedback loop: the effector's response acts against the deviation.
:::

**Negative feedback loop.** The effector's response acts **against** the change that triggered it. If the temperature is too high, the response lowers it; when it returns close to the set point, the receptor no longer reports a deviation and the response eases off. The loop thus switches itself off. The thermostat in a flat works in a similar way.

:::premisli
When the skin temperature of a skier on a drag lift falls, the body **increases** heat production. Why is this still a negative feedback loop, even though something is increasing?
---
“Negative” does not mean “to reduce” but “opposite to the deviation”. The deviation was downwards (too cold), the response is upwards (more heat). So the value returns towards the set point.
:::

A rare exception is the **positive feedback loop**, in which the response increases the deviation even further, for example contractions during childbirth or blood clotting. Such a loop stops only when the event is over, so it does not maintain constancy.

**Antagonistic control.** For the same value the body often has two effectors or two hormones with opposite effects. For temperature:

| Effector | Too hot | Too cold |
|---|---|---|
| sweat glands | sweat | inactive |
| skin blood vessels | widen | narrow |
| muscles | inactive | shiver |

For blood glucose the pair consists of two hormones of the pancreas. **Insulin** lowers it: muscle and fat cells take up glucose, and the liver stores it as glycogen. **Glucagon** raises it: the liver breaks down glycogen. Two opposing levers work like an accelerator and a brake: the correction is faster and more precise than if the body merely switched one lever off.

**Body temperature in more detail.** The hypothalamus receives data from thermoreceptors in the skin and from the blood flowing through it. Sweat cools only when it **evaporates**: for every gram of water evaporated the skin loses about $2.4\,\mathrm{kJ}$ of heat. Sweat that drips on the floor hardly cools the body at all.

:::premisli
The same match, the same speed, but in a hall with very humid air. Predict what happens to the player's body temperature and to the amount of sweat.
---
Body temperature will be higher, and there will be even more sweat. Humid air can take up little extra moisture, so the sweat evaporates poorly and carries away less heat. The hypothalamus detects that it is still too hot and orders even more sweating. The sweat drips, and the body does not cool enough.
:::

**Water in the body.** About $60\,\%$ of body mass is water. When we lose it by sweating, the blood becomes more concentrated. This is detected by **osmoreceptors** in the hypothalamus. The hypothalamus triggers thirst and orders the posterior lobe of the **pituitary gland** to release **antidiuretic hormone (ADH)**. ADH travels in the blood to the kidneys, to the **collecting ducts** (tubes through which the forming urine drains). In their cells, vesicles with water channels (aquaporins) fuse with the membrane by exocytosis. Through the additional channels more water returns from the urine to the blood. There is little urine and it is dark, as in the tennis player.

In the chess player it is the other way round. A lot of tea dilutes the blood, the release of ADH decreases, and the kidneys return less water. There is a lot of urine and it is pale. In one day the kidneys filter about $180\,\mathrm{L}$ of fluid from the blood and return most of it; ADH determines what fraction stays in the urine.

Now test the role of each part yourself: in the simulation “Receptor, centre, effector” below, sort the parts of temperature control. Pay attention to the thermoreceptors in the hypothalamus: the hypothalamus is both the site of the receptors and the control centre, but the two roles are different.

## Rešeni primeri

### Example 1: who is who during a handball match

During a handball match a player's blood temperature rises to $37.8\,^\circ\mathrm{C}$; the set point is $37\,^\circ\mathrm{C}$. Thermoreceptors in the hypothalamus detect this, and through nerves the hypothalamus triggers sweating and widening of the blood vessels in the skin. After a few minutes the temperature falls back towards $37\,^\circ\mathrm{C}$. Name the parts of the loop and explain why the loop is negative.

**Podatki:** measured temperature $T = 37.8\,^\circ\mathrm{C}$, set point $T_0 = 37\,^\circ\mathrm{C}$, response: sweating and widening of the blood vessels in the skin
**Iščemo:** the receptor, the control centre, the effectors, the size of the deviation and the type of loop

:::formula
Deviation $\Delta T = T - T_0$; receptor detects → control centre compares → effector responds against the deviation.
:::

**Rešitev:**

1. Deviation: $\Delta T = 37.8\,^\circ\mathrm{C} - 37\,^\circ\mathrm{C} = 0.8\,^\circ\mathrm{C}$ upwards.
2. Receptor: thermoreceptors in the hypothalamus, because they measure the temperature of the blood.
3. Control centre: the hypothalamus, because it compares $37.8\,^\circ\mathrm{C}$ with $37\,^\circ\mathrm{C}$ and issues the command.
4. Effectors: the sweat glands and the smooth muscles in the walls of the blood vessels in the skin, because they carry out the response.
5. The deviation was upwards; the response lowers the temperature. When it returns close to $37\,^\circ\mathrm{C}$, the response eases off.
6. Answer: the receptor is the thermoreceptors, the control centre is the hypothalamus, and the effectors are the sweat glands and the blood vessels in the skin; the loop is negative because the response removes the deviation.

### Example 2: weighing before and after the match

A tennis player has a mass of $64\,\mathrm{kg}$ before a two-hour match and $62.4\,\mathrm{kg}$ after it. During the match she drank $0.8\,\mathrm{L}$ of water and did not go to the toilet. How much sweat did she lose, what percentage of her body mass is missing, and how much sweat did she lose per hour? Assume that $1\,\mathrm{L}$ of water or sweat weighs $1\,\mathrm{kg}$.

**Podatki:** $m_1 = 64\,\mathrm{kg}$, $m_2 = 62.4\,\mathrm{kg}$, $m_p = 0.8\,\mathrm{kg}$, $t = 2\,\mathrm{h}$
**Iščemo:** the mass of sweat $m_z$, the fraction lost $d$, the loss per hour

:::formula
$m_z = (m_1 - m_2) + m_p$, $\quad d = \dfrac{m_1 - m_2}{m_1} \cdot 100\,\%$
:::

**Rešitev:**

1. Difference in mass: $m_1 - m_2 = 64\,\mathrm{kg} - 62.4\,\mathrm{kg} = 1.6\,\mathrm{kg}$.
2. Sweat: the water she drank also left as sweat during the match, so we add it: $m_z = 1.6\,\mathrm{kg} + 0.8\,\mathrm{kg} = 2.4\,\mathrm{kg}$, so about $2.4\,\mathrm{L}$.
3. Fraction: $d = \dfrac{1.6}{64} \cdot 100\,\% = 2.5\,\%$.
4. Per hour: $\dfrac{2.4\,\mathrm{L}}{2\,\mathrm{h}} = 1.2\,\mathrm{L/h}$.
5. Answer: she lost $2.4\,\mathrm{L}$ of sweat ($1.2\,\mathrm{L}$ per hour), and her mass fell by $2.5\,\%$. At losses above about $2\,\%$ performance drops noticeably; by then ADH is already hard at work.

### Example 3 (harder): how much sweat does a cyclist need

A cyclist with a mass of $70\,\mathrm{kg}$ is riding uphill. His muscles produce so much excess heat that his body has to give it off at a power of $800\,\mathrm{W}$. All this heat leaves through the evaporation of sweat. How much sweat must evaporate in one hour? By how much would his temperature rise in $10$ minutes if the sweat did not evaporate at all?

**Podatki:** $m = 70\,\mathrm{kg}$, $P = 800\,\mathrm{W}$, $t = 1\,\mathrm{h} = 3600\,\mathrm{s}$, heat of vaporisation of sweat $q_i = 2400\,\mathrm{kJ/kg}$, specific heat capacity of the body $c = 3.5\,\mathrm{kJ/(kg \cdot {}^\circ C)}$, second time $10\,\mathrm{min} = 600\,\mathrm{s}$
**Iščemo:** the mass of sweat $m_z$ and the rise in temperature $\Delta T$

:::formula
$Q = P \cdot t$, $\quad m_z = \dfrac{Q}{q_i}$, $\quad \Delta T = \dfrac{Q}{m \cdot c}$
:::

**Rešitev:**

1. Heat in one hour: $Q = 800\,\mathrm{W} \cdot 3600\,\mathrm{s} = 2\,880\,000\,\mathrm{J} = 2880\,\mathrm{kJ}$.
2. Sweat: $m_z = \dfrac{2880\,\mathrm{kJ}}{2400\,\mathrm{kJ/kg}} = 1.2\,\mathrm{kg}$, so about $1.2\,\mathrm{L}$ per hour, which really has to evaporate.
3. Without evaporation the heat stays in the body. In $10$ minutes: $Q = 800\,\mathrm{W} \cdot 600\,\mathrm{s} = 480\,000\,\mathrm{J} = 480\,\mathrm{kJ}$.
4. Calculate the rise in temperature yourself.

:::premisli
What is $\Delta T$, and what does this mean for the cyclist?
---
$\Delta T = \dfrac{480\,\mathrm{kJ}}{70\,\mathrm{kg} \cdot 3.5\,\mathrm{kJ/(kg \cdot {}^\circ C)}} \approx 2.0\,^\circ\mathrm{C}$. From $37$ to about $39\,^\circ\mathrm{C}$ in ten minutes; after half an hour he would be in danger of heat stroke. That is why the evaporation of sweat is essential.
:::

## Pogoste napake

- **The body responds to its surroundings.** Anyone who thinks so cannot explain why a runner sweats in the cold. The effector responds to a deviation of an internal value measured by a receptor. The surroundings have an effect only through this value.
- **A negative loop reduces something or is harmful.** The word “negative” is misleading. It means that the response is opposite to the deviation; in the cold, heat production increases.
- **Sweat cools because it is wet or cold.** Heat is carried away only by evaporation. Dripping sweat in a humid hall hardly cools at all, but the loss of water is the same.
- **ADH increases the excretion of water.** “Antidiuretic” means “against the excretion of urine”. More ADH, less and more concentrated urine.
- **The receptor and the control centre are always in different places.** In the hypothalamus the thermoreceptors and the temperature control centre are together. We tell the roles apart by what the part does: measures or decides.

## Povzetek

- Homeostasis is maintaining a constant internal environment (temperature, water, glucose, pH); values fluctuate in a narrow range around the set point.
- The loop: receptor detects → control centre (often the hypothalamus) compares and decides → effector responds; the link is by nerves or hormones.
- Negative feedback loop: the response is opposite to the deviation and switches off when the value is close to the set point again.
- Antagonistic control: two opposing effectors or hormones (sweating and shivering, insulin and glucagon) for a fast and precise correction.
- Temperature: thermoreceptors, hypothalamus, sweat glands, blood vessels in the skin, shivering; sweat cools only by evaporating (about $2.4\,\mathrm{kJ}$ per gram).
- Water: osmoreceptors → hypothalamus → ADH from the pituitary gland → aquaporins in the collecting ducts of the kidneys → less urine; with too much water, less ADH and more urine.

## Drugače: Kot zgodba

Maja is doing a $10\,\mathrm{km}$ cross-country ski race. At the start she stands in the cold and shivers: thermoreceptors in her skin have told the hypothalamus that the skin is cooling, and the hypothalamus has ordered the muscles to shiver and the blood vessels in the skin to narrow.

After the first kilometre the shivering disappears. The muscles are working and producing heat, and the blood in the hypothalamus warms up. The same control centre now turns the lever the other way: the blood vessels in the skin widen, Maja's face turns red, and she begins to sweat under her clothes.

At the finish she is thirsty, and the scales show a kilogram less. The osmoreceptors have detected more concentrated blood, the pituitary gland has released ADH, and the kidneys are holding back water. When Maja drinks two cups of tea and changes her clothes, everything slowly returns: less ADH, normal temperature, no more thirst. All day long a single control centre regulated two values with opposing levers.

## Drugače: Korak za korakom s številkami

The water balance of an adult on a quiet day (approximate values):

| Intake | L/day | Loss | L/day |
|---|---|---|---|
| drinks | $1.5$ | urine | $1.5$ |
| food | $0.7$ | skin and lungs | $0.9$ |
| cellular respiration | $0.3$ | faeces | $0.1$ |

1. Add up the intake: $1.5 + 0.7 + 0.3 = 2.5$ litres per day.
2. Add up the loss: $1.5 + 0.9 + 0.1 = 2.5$ litres per day. The budget is balanced.
3. Add the match from Example 2: $2.4\,\mathrm{L}$ of sweat. If the player drinks only $0.8\,\mathrm{L}$, she is short of $1.6\,\mathrm{L}$.
4. The body makes corrections on the side it can control: ADH reduces urine, thirst increases drinking.
5. The kidneys filter about $180\,\mathrm{L}$ per day. If they return $99\,\%$, $180 \cdot 0.01 = 1.8\,\mathrm{L}$ of urine remains. Even a small change in the percentage, which is controlled by ADH, greatly changes the amount of urine.

## Preveri se

? During a football match osmoreceptors in the hypothalamus detect that the blood is more concentrated. What role do the osmoreceptors play in this loop?
+ receptor
- control centre
~ The control centre compares and decides. Osmoreceptors only measure the concentration, even though they are in the hypothalamus.
- effector
~ An effector carries out the response; here these are the kidneys, which hold back water.
- hormone that carries the message
~ The hormone is ADH. Osmoreceptors are cells that detect.
> Osmoreceptors detect the deviation, so they are the receptor. The hypothalamus is the control centre, the kidneys are the effector.

? Which order is correct when a runner loses a lot of water?
- ADH is released → osmoreceptors detect more concentrated blood → the kidneys hold back water
~ The hormone is not released by itself; a receptor must first detect the deviation.
+ osmoreceptors detect more concentrated blood → the pituitary gland releases ADH → the kidneys return more water to the blood
- osmoreceptors detect more concentrated blood → the kidneys excrete more urine → the pituitary gland releases ADH
~ Here ADH works the wrong way round. ADH reduces the amount of urine, it does not increase it.
> The order is always receptor → control centre (hypothalamus and pituitary gland with ADH) → effector (kidneys).

? What happens if a basketball player plays in a very humid hall where sweat hardly evaporates?
- Because he sweats more, he also cools more and his temperature falls.
~ It is evaporation that cools, not just sweat on the skin. Dripping sweat does not carry away much heat.
- Nothing special, because the body responds only to the temperature of the air.
~ The body does not respond to the air but to the temperature of its own blood.
+ His body temperature rises even though he is sweating heavily.
- The hypothalamus stops the sweating because it does not help.
~ The control centre does not judge whether the response helps; as long as there is a deviation, it orders sweating.
> Without evaporation sweat carries away little heat. The temperature rises and the hypothalamus orders even more sweating, so water is lost quickly too.

? A runner is dehydrated, so there is a lot of ADH in his blood. In one day the kidneys filter $180\,\mathrm{L}$ of fluid and return $99.5\,\%$ of this water to the blood. How much urine is produced?
- $179.1\,\mathrm{L}$
~ This is the amount returned. Urine is the remainder that is not returned.
+ $0.9\,\mathrm{L}$
- $9\,\mathrm{L}$
~ A mistake with the percentage: $0.5\,\%$ is $0.005$, not $0.05$.
> What remains is $0.5\,\%$: $180\,\mathrm{L} \cdot 0.005 = 0.9\,\mathrm{L}$ of urine per day, half as much as at $99\,\%$.

? A runner with a mass of $75\,\mathrm{kg}$ loses $1.5\,\mathrm{kg}$ of body mass during a run. What percentage of his mass has he lost?
- $1.5\,\%$
~ This is the mass lost in kilograms, not the fraction. You have to divide it by the mass of the body.
+ $2\,\%$
- $20\,\%$
~ The decimal point when converting to a percentage: $\dfrac{1.5}{75} = 0.02$, which is $2\,\%$, not $20\,\%$.
- $50\,\%$
~ This is the inverted quotient $\dfrac{75}{1.5}$. The loss belongs in the numerator.
> $d = \dfrac{1.5}{75} \cdot 100\,\% = 2\,\%$. At this loss performance already drops noticeably.

<<RACUN
vrednost: 37.8-37 | 0.8
vrednost: 64-62.4 | 1.6
vrednost: 1.6+0.8 | 2.4
vrednost: 1.6/64*100 | 2.5
vrednost: 2.4/2 | 1.2
vrednost: 800*3600 | 2880000
vrednost: 2880/2400 | 1.2
vrednost: 800*600 | 480000
vrednost: 480/(70*3.5) | 2.0
vrednost: 1.5+0.7+0.3 | 2.5
vrednost: 1.5+0.9+0.1 | 2.5
vrednost: 2.4-0.8 | 1.6
vrednost: 180*0.01 | 1.8
vrednost: 180*0.005 | 0.9
vrednost: 180*0.995 | 179.1
vrednost: 1.5/75*100 | 2
>>

:::simboli
T | measured body temperature | | °C
T_0 | temperature set point | | °C
\Delta T | deviation or rise in temperature | \Delta T = \frac{Q}{m \cdot c} | °C | in Example 1 also $T - T_0$
m_1 | mass before the match | | kg
m_2 | mass after the match | | kg
m_p | water drunk | | kg
m_z | mass of sweat | m_z = \frac{Q}{q_i} | kg | in Example 2 $m_z = (m_1 - m_2) + m_p$
d | fraction of mass lost | d = \frac{m_1 - m_2}{m_1} | \% | expressed as a percentage
t | time | | s | in Example 2 in hours
Q | heat | Q = P \cdot t | kJ
P | power of heat loss | | W
q_i | heat of vaporisation of sweat | | kJ/kg | about $2400\,\mathrm{kJ/kg}$
m | mass of the body | | kg
c | specific heat capacity of the body | | kJ/(kg\cdot °C) | about $3.5$
:::
