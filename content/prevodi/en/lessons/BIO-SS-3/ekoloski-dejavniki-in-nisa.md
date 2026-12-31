---
izvirnik: 0d620b92e97a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Petra is a nurse at a health centre. At two in the afternoon she takes two samples: urine from a patient with a bladder infection and a swab from a patient whom the doctor suspects of having gonorrhoea. The courier to the laboratory will not come for another three hours.

The laboratory instructions on the wall say two things. Urine goes straight into the fridge. A swab for gonococci never goes into the fridge; it stays at room temperature or in an incubator. Petra wonders: why is cold good for one sample but fatal for the other?

The answer is that every living thing, even a bacterium, lives only within a certain range of conditions. This range differs from species to species, both in how wide it is and in where it lies. If you know it, you know how to store samples, medicines and food, and you can explain why some species live almost everywhere and others in only one place.

## Razlaga

**A bacterium in an incubator.** In a laboratory the bacterium *Escherichia coli* (from the intestine, a common cause of bladder infections) was grown at different temperatures. The number of times a cell divides per hour was measured:

| Temperature | Divisions per hour | State |
|---|---|---|
| $4\,^\circ\mathrm{C}$ | $0$ | does not grow, but is alive |
| $10\,^\circ\mathrm{C}$ | $0.2$ | grows slowly |
| $20\,^\circ\mathrm{C}$ | $1$ | grows |
| $30\,^\circ\mathrm{C}$ | $2.2$ | grows fast |
| $37\,^\circ\mathrm{C}$ | $3$ | fastest |
| $42\,^\circ\mathrm{C}$ | $2.4$ | grows fast |
| $46\,^\circ\mathrm{C}$ | $0.5$ | grows slowly |
| $50\,^\circ\mathrm{C}$ | $0$ | cells die |

When we join the points, we get a hill-shaped curve:

:::risba graf
opis: Tolerance curve of the bacterium E. coli for temperature. Horizontal axis: temperature from 0 to 50 degrees Celsius; vertical axis: divisions per hour. The curve starts at 8 degrees (minimum), peaks at 3 divisions per hour at 37 degrees (optimum) and drops to zero at 48 degrees (maximum). It falls more steeply to the right of the peak than to the left.
x: 0 .. 50 | 10 | temperature (°C)
y: 0 .. 3,5 | 1 | divisions per hour
črta: 8; 0 -> 10; 0,2 -> 20; 1 -> 30; 2,2 -> 37; 3 -> 42; 2,4 -> 46; 0,5 -> 48; 0 | modra debelo
točka: 8; 0 | minimum 8 | nad levo | oranžna
točka: 37; 3 | optimum 37 | nad | oranžna
točka: 48; 0 | maximum 48 | nad desno | oranžna
podnapis: Tolerance curve of E. coli: minimum, optimum and maximum
:::

A graph like this is called a **tolerance curve**. We read three points from it. The **minimum** is the lowest value of the factor at which the species still grows (for *E. coli* about $8\,^\circ\mathrm{C}$; in the table it lies between $4$ and $10\,^\circ\mathrm{C}$, so we read it from the curve). The **optimum** is the value at which the species does best ($37\,^\circ\mathrm{C}$, which is exactly the temperature of the human body). The **maximum** is the highest value it can still tolerate (about $48\,^\circ\mathrm{C}$).

Everything between the minimum and the maximum is the **range of tolerance** (also called ecological valence). Near the edges the organism survives, but it is under stress and reproduces poorly. Outside the range it does not grow; if the deviation is large or lasts a long time, it dies.

:::premisli
We change the temperature from the optimum of $37\,^\circ\mathrm{C}$, once lowering it by $9\,^\circ\mathrm{C}$ and once raising it by $9\,^\circ\mathrm{C}$. Which change will affect growth more? Predict with the help of the curve.
---
Raising it. At $28\,^\circ\mathrm{C}$ the cell still divides about twice per hour, but at $46\,^\circ\mathrm{C}$ only $0.5$ times. To the right of the optimum the curve falls steeply, because heat quickly damages proteins (enzymes). That is why the optimum is not in the middle of the range.
:::

**Abiotic and biotic factors.** Temperature is only one of the **ecological factors**, that is, the influences of the environment on an organism. **Abiotic** factors are non-living: temperature, light, water and humidity, oxygen, pH, salinity, nutrients in the soil. **Biotic** factors are the influences of other organisms: food, predators, parasites, competitors, pathogens. For a bacterium in the bladder, the pH and temperature of the urine are abiotic factors, even though the human body creates them; the white blood cells that attack it are a biotic factor.

For each factor a species has its own tolerance curve. Where it can live is decided by the factor that is closest to the edge of its range. This is the **limiting factor** (Shelford's law of tolerance; for a lack of nutrients this is already stated by Liebig's law of the minimum). The tetanus bacterium cannot tolerate oxygen, so it multiplies only in a deep, narrow wound that air does not reach. Oxygen is its limiting factor, even if temperature and food are ideal. So an excess can be limiting too, not just a shortage: too much salt stops most bacteria from growing, which is why we salt meat.

In the simulation “Abiotic and biotic factors” below, classify all seven factors. Notice that all biotic factors are *other organisms or relationships with them*, while all abiotic ones are physical or chemical properties of the environment.

**Generalists and specialists.** Let us compare two curves on the same axis:

:::risba graf
opis: Schematic tolerance curves for temperature. The generalist has a low, wide curve from 0 to 45 degrees Celsius. The specialist has a tall, narrow curve from 30 to 38 degrees.
x: 0 .. 50 | 10 | temperature (°C)
y: 0 .. 3,5 | 1 | performance
f: 1.5*(1-((x-22.5)/22.5)^2) | modra | 0 .. 45
f: 3*(1-((x-34)/4)^2) | oranžna črtkano | 30 .. 38
napis: 12; 1,6 | generalist | nad | modra
napis: 34; 3,1 | specialist | nad | oranžna
podnapis: Generalist: wide range. Specialist: narrow range.
:::

A **generalist** has a wide range of tolerance for many factors and usually a varied diet. The bacterium *Listeria* grows from about $0\,^\circ\mathrm{C}$ to $45\,^\circ\mathrm{C}$; we find it in soil, water, food and humans. Among animals, the rat and the fox are generalists.

A **specialist** has a narrow range (we also say that it is stenovalent, while a generalist is euryvalent). The gonococcus grows only between about $30\,^\circ\mathrm{C}$ and $38\,^\circ\mathrm{C}$ and only on human mucous membranes. The head louse lives only on the human head and dies within two days without its host. Among fish, the brown trout is a specialist that needs cold, oxygen-rich water.

Within its narrow range a specialist is often more successful than a generalist, but when the environment changes, it loses.

:::premisli
Why are lichens on trees and stonefly larvae in a stream good indicators of environmental pollution, but rats are not?
---
Lichens have a narrow range of tolerance for air pollution, and stoneflies for oxygen in the water. Even a slight deterioration drives them away or kills them, so their absence is a warning sign. The rat, as a generalist, tolerates very different conditions, so its presence tells us nothing.
:::

**Adaptations.** How can a gonococcus or a louse live in such a narrow range at all? Because they are adapted to it. An **adaptation** is an inherited trait that arose by natural selection over many generations and increases an individual's chance of surviving and reproducing in a given environment. Adaptations can be in structure (the claws of a louse for gripping hair, the thick fur of northern animals), in the way the body works (the highly concentrated urine of desert rodents, the darker skin of people near the equator as protection against UV light) or in behaviour (hibernation, bird migration).

We distinguish adaptation from **acclimatisation**. A mountaineer who lives at high altitude for three weeks has more red blood cells afterwards: the kidneys have released more of the hormone erythropoietin. This happens within the mountaineer's lifetime and is not inherited; the body merely makes use of part of the range of tolerance it already has. The people of Tibet, however, have inherited adaptations to thin air that arose over thousands of years.

**The niche, now more precisely.** From the previous lesson you know that the ecological niche tells us *how* a species lives. Now we can describe it with numbers: the niche is the set of all ranges of tolerance (for temperature, pH, oxygen, food …) and all relationships with other species. The niche a species would have on its own, without competitors and predators, is its **fundamental niche**. Competitors and predators push it out of part of this space, so the niche that the species actually occupies in nature is its **realised niche**, which is usually narrower.

**Width of the range.** We calculate the width of the range of tolerance for temperature as the difference between the maximum and the minimum:

$$\Delta T = T_{\max} - T_{\min}$$

For *E. coli*: $\Delta T = 48 - 8 = 40$ degrees. A greater width means a more pronounced generalist for this factor.

## Rešeni primeri

### Example 1 (easier): reading the curve

From the table and the tolerance curve of *E. coli* above, read the minimum, optimum and maximum, and calculate the width of the range of tolerance for temperature.

**Podatki:** growth starts at $T_{\min} = 8\,^\circ\mathrm{C}$, the peak is at $37\,^\circ\mathrm{C}$ with $3$ divisions per hour, growth stops at $T_{\max} = 48\,^\circ\mathrm{C}$
**Iščemo:** the minimum, optimum, maximum and width $\Delta T$

:::formula
The optimum is the peak of the curve; the minimum and maximum are its intersections with the axis; $\Delta T = T_{\max} - T_{\min}$
:::

**Rešitev:**

1. The minimum is where the curve leaves the axis on the left: $8\,^\circ\mathrm{C}$.
2. The optimum is at the peak: $37\,^\circ\mathrm{C}$, because that is where there are the most divisions.
3. The maximum is the right-hand intersection with the axis: $48\,^\circ\mathrm{C}$.
4. Width: $\Delta T = 48 - 8 = 40$, that is $40\,^\circ\mathrm{C}$.
5. Answer: *E. coli* grows between $8\,^\circ\mathrm{C}$ and $48\,^\circ\mathrm{C}$, best at $37\,^\circ\mathrm{C}$; the range is $40\,^\circ\mathrm{C}$ wide.

### Example 2: Petra's urine sample

When it is taken, Petra's urine sample contains $1000$ *E. coli* bacteria per millilitre. How many would there be after $3$ hours if the sample stood on the table at $20\,^\circ\mathrm{C}$, and how many if it were in the fridge at $4\,^\circ\mathrm{C}$? Use the table from the explanation.

**Podatki:** $N_0 = 1000$ bacteria/mL, $t = 3\,\mathrm{h}$; at $20\,^\circ\mathrm{C}$ we have $k = 1$ division per hour, at $4\,^\circ\mathrm{C}$ we have $k = 0$
**Iščemo:** the number of bacteria $N$ after $3$ hours in both cases

:::formula
Number of divisions $n = k \cdot t$; at each division the number doubles: $N = N_0 \cdot 2^{n}$
:::

**Rešitev:**

1. On the table: $n = 1 \cdot 3 = 3$ divisions.
2. $N = 1000 \cdot 2^{3} = 8000$ bacteria per millilitre, because the number doubles three times.
3. In the fridge: $4\,^\circ\mathrm{C}$ is below the minimum of $8\,^\circ\mathrm{C}$, so $n = 0$ and $N = 1000 \cdot 2^{0} = 1000$.
4. Answer: on the table there would be $8000$ bacteria/mL, while in the fridge there are still $1000$. From the warm sample the laboratory would wrongly conclude that there was a severe infection, which is why urine goes into the fridge.

### Example 3 (harder): where should the swab go?

Petra compares the temperature ranges of tolerance of two bacteria: *Listeria* (common in food) from about $0\,^\circ\mathrm{C}$ to $45\,^\circ\mathrm{C}$, and the gonococcus from about $30\,^\circ\mathrm{C}$ to $38\,^\circ\mathrm{C}$. Which bacterium is a generalist for temperature, and how many times wider is its range? May the swab for gonococci go into the fridge ($4\,^\circ\mathrm{C}$)?

**Podatki:** *Listeria*: $T_{\min} = 0\,^\circ\mathrm{C}$, $T_{\max} = 45\,^\circ\mathrm{C}$; gonococcus: $T_{\min} = 30\,^\circ\mathrm{C}$, $T_{\max} = 38\,^\circ\mathrm{C}$; fridge $4\,^\circ\mathrm{C}$
**Iščemo:** the widths of the ranges, their ratio and a decision on how to store the swab

:::formula
$\Delta T = T_{\max} - T_{\min}$, the ratio of the widths is the quotient of the two $\Delta T$
:::

**Rešitev:**

1. *Listeria*: $\Delta T = 45 - 0 = 45$, that is $45\,^\circ\mathrm{C}$.
2. Gonococcus: $\Delta T = 38 - 30 = 8$, that is $8\,^\circ\mathrm{C}$.
3. Ratio: $\dfrac{45}{8} \approx 5.6$. *Listeria* has a range more than five times wider, so it is a generalist, and the gonococcus is a specialist.
4. Your turn: compare the temperature of the fridge with the range of the gonococcus and decide.

:::premisli
May the swab for gonococci go into the fridge? Is food in the fridge safe from *Listeria*?
---
No, it may not. $4\,^\circ\mathrm{C}$ is far below the minimum of $30\,^\circ\mathrm{C}$; the sensitive gonococci would die and the result would be a false negative. That is why the swab stays at room temperature or in an incubator. *Listeria*, however, has a minimum of about $0\,^\circ\mathrm{C}$, so it still multiplies slowly in the fridge: a fridge does not fully protect food from it.
:::

## Pogoste napake

- **“The optimum is in the middle of the range.”** The curve is often asymmetrical. For *E. coli* the optimum of $37\,^\circ\mathrm{C}$ is only $11$ degrees below the maximum but $29$ degrees above the minimum, because heat damages proteins faster than cold does. Always read the optimum from the peak of the curve.
- **“Whatever is in the body is a biotic factor.”** For a bacterium, body temperature or the pH of the skin are abiotic factors, even though a living organism creates them: they are a physical and a chemical property. Only other organisms and relationships with them are biotic.
- **“An individual adapts because it has to.”** An adaptation is inherited and arises over generations by natural selection. An individual can only acclimatise, and only within the range of tolerance it already has.
- **“Cold kills bacteria.”** Below the minimum, the growth of most bacteria merely stops (only very sensitive species, such as the gonococcus, die); when the sample or food warms up, it continues. Some species, such as *Listeria*, even grow in the fridge. They are killed by heat above the maximum, which is why we cook food and sterilise instruments.

## Povzetek

- Ecological factors are abiotic (temperature, light, water, oxygen, pH, salinity) and biotic (other organisms: food, predators, parasites, competitors).
- A tolerance curve has a minimum, an optimum and a maximum; between the minimum and the maximum lies the range of tolerance, with width $\Delta T = T_{\max} - T_{\min}$. The optimum is not necessarily in the middle.
- The limiting factor is the one closest to the edge of its range (a shortage or an excess).
- Generalists have wide ranges (*Listeria*, rat), specialists narrow ones (gonococcus, louse, trout); specialists are good environmental indicators.
- An adaptation is an inherited trait that arose by natural selection; acclimatisation is a change within an individual's lifetime.
- The niche is the set of all ranges of tolerance and relationships; the realised niche is narrower than the fundamental one.

## Drugače: Z analogijo

Imagine the temperature of the water in the shower. At $20\,^\circ\mathrm{C}$ you can bear it only briefly, at about $38\,^\circ\mathrm{C}$ it feels best, and at $45\,^\circ\mathrm{C}$ you are already pulling away. Your “comfort curve” has a minimum, an optimum and a maximum, and above the optimum it falls faster than below it: a few degrees too many hurt more than a few degrees too few.

A generalist is like a person who showers in any water, from a cold stream to a hot pool. A specialist is like someone who showers only if the water is exactly right. In a bathroom at home with a good boiler, the specialist feels great. At a camp with cold water, however, the specialist stays unwashed.

## Drugače: Iz vsakdanjega življenja

We use the limits of microbial tolerance all the time without thinking about it:

- A **fridge** ($4\,^\circ\mathrm{C}$) is below the minimum of most bacteria, so food keeps longer. It does not kill the bacteria.
- **Cooking** and the **pasteurisation of milk** exceed the maximum, so most bacteria die.
- An **autoclave** in a hospital ($121\,^\circ\mathrm{C}$ and steam under pressure) destroys even the most resistant microbes on instruments.
- **Vinegar** used for pickling cucumbers shifts the pH below the minimum for bacteria that cause rotting.
- **Salt** in dried meat and **sugar** in jam take water away from bacteria: the solution is too concentrated for them, much like water that is too salty.

Each of these methods picks one abiotic factor and pushes it outside the range of tolerance of the unwanted organisms.

## Preveri se

? Which factor does not belong with the other three?
- the pH of the skin
~ pH is a chemical property, so it is an abiotic factor, even though the skin creates it.
- the temperature of the scalp
~ Temperature is a physical, abiotic factor, like pH and humidity.
+ a louse from the neighbour's child
- the humidity of the air
~ Humidity is a non-living factor, just like temperature and pH.
> A louse is another organism, so it is a biotic factor (a parasite of humans). The other three are abiotic.

? Why does *Listeria* in food from the fridge ($4\,^\circ\mathrm{C}$) still multiply, while *E. coli* does not?
- Because the fridge kills *E. coli* but not *Listeria*.
~ Cold below the minimum only stops growth; it does not kill. *E. coli* survives in the fridge.
+ Because the minimum of *Listeria* is about $0\,^\circ\mathrm{C}$ and the minimum of *E. coli* about $8\,^\circ\mathrm{C}$.
- Because *Listeria* is a cold specialist.
~ *Listeria* has a wide range from about $0\,^\circ\mathrm{C}$ to $45\,^\circ\mathrm{C}$, so it is a generalist.
> $4\,^\circ\mathrm{C}$ is within the range of tolerance of *Listeria* and below the minimum of *E. coli*.

? At its optimum temperature a bacterium divides every $30$ minutes. How many bacteria are formed from one cell in $2$ hours?
- $4$
~ This is the number of divisions, not the number of bacteria. At each division the number doubles.
- $8$
~ This is $2 \cdot 4$. The number doubles four times in a row: $2^{4}$.
+ $16$
- $32$
~ That would be after five divisions. In $2$ hours there are only four.
> In $2$ hours there are $n = 4$ divisions, so $N = 1 \cdot 2^{4} = 16$.

? Žan reasons: (1) Trout live only in cold, oxygen-rich water. (2) They therefore have a narrow range of tolerance. (3) So they are specialists. (4) When the river warms up, an individual trout adapts and tolerates warmer water the following summer. Which step is wrong?
- step (2)
~ If a species tolerates only cold water, its range for temperature really is narrow.
- step (3)
~ A species with a narrow range of tolerance is a specialist by definition.
+ step (4)
> An adaptation is inherited and arises over many generations. An individual trout can only acclimatise within the limits of its range, move away or die; the limits of the range do not shift during its lifetime.

? Before an expedition to $6000\,\mathrm{m}$, the mountaineer Ana lives at $3500\,\mathrm{m}$ for three weeks. What happens in her body?
- She develops a new adaptation, which her child inherits.
~ Changes during an individual's lifetime are not inherited; adaptations arise over generations.
+ Her body makes more red blood cells; this is acclimatisation, which is not inherited.
- Nothing, because the range of tolerance in humans is always the same.
~ The body can respond to new conditions within the limits of its range; that is the case with red blood cells.
> The kidneys release more erythropoietin, more red blood cells are formed and the blood carries more oxygen. The change is temporary and is not passed on to offspring.

:::simboli
\Delta T | width of the range of tolerance for temperature | \Delta T = T_{\max} - T_{\min} | °C
T_{\max} | maximum (the highest temperature still tolerated) | | °C
T_{\min} | minimum (the lowest temperature at which the species still grows) | | °C
N_0 | number of bacteria at the start | | mL^{-1} | per millilitre of sample
N | number of bacteria after time $t$ | N = N_0 \cdot 2^{n} | mL^{-1} | per millilitre of sample
n | number of divisions | n = k \cdot t | –
k | divisions per hour | | h^{-1} | read from the table
t | time | | h
:::

<<RACUN
vrednost: 48-8 | 40
vrednost: 46-37 | 9
vrednost: 37-8 | 29
vrednost: 48-37 | 11
vrednost: 1*3 | 3
vrednost: 1000*2^3 | 8000
vrednost: 1000*2^0 | 1000
vrednost: 45-0 | 45
vrednost: 38-30 | 8
vrednost: 45/8 | 5.6
vrednost: 2*60/30 | 4
vrednost: 2^4 | 16
>>
