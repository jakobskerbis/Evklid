---
izvirnik: 45512da34d27
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a flat $4.5\,\mathrm{V}$ battery, two identical light bulbs and some wires. First connect one bulb and remember how brightly it glows. Then connect both bulbs one after the other in the same circuit. They glow more dimly. Now connect each bulb with its own pair of wires, both directly to the battery. Each one glows as brightly as a single bulb.

The same bulbs, the same battery, but a completely different result. All that matters is **how** the components are connected. The people who set up an automatic weather station on a mountain pasture deal with the same question: one battery supplies the rain gauge heater, the fan, the sensors and the transmitter. If they get the connections wrong, the heater does not melt the snow in winter, or the battery runs flat overnight.

In competitions, circuits are almost always made up of several parts. If you can break a circuit down into small pieces, you can solve it in a few lines.

## Razlaga

From Ohm's law you already know $I = \dfrac{U}{R}$. Now we will build up the circuit piece by piece. After each piece there is a short check with the answer in brackets.

**1. Series connection.** The components are one after another on the same wire, and the current has only one path. Every electron that passes through the first component also passes through the second. So **the current is the same everywhere**. The voltage of the source, however, is shared: part is across the first component and part across the second.

$$U = U_1 + U_2$$

Because $U_1 = R_1 I$ and $U_2 = R_2 I$, the resistances add up:

$$R = R_1 + R_2$$

Example: $10\,\Omega$ and $20\,\Omega$ across $12\,\mathrm{V}$ give $R = 30\,\Omega$ and a current $I = \dfrac{12}{30} = 0.4\,\mathrm{A}$. There is $4\,\mathrm{V}$ across the first and $8\,\mathrm{V}$ across the second. The larger resistance gets the larger share of the voltage.

*Preizkus:* $5\,\Omega$ and $15\,\Omega$ in series, what is the total resistance? *(Odgovor: $20\,\Omega$.)*

**2. Parallel connection.** Each component is in its own **branch**, that is, on its own path for the current, between two points called **junctions**. A junction is a point where the wire splits. Both ends of each branch are connected to the same two junctions, so **the voltage across all the branches is the same**. The current splits at one junction and joins again at the other:

$$I = I_1 + I_2$$

With $12\,\mathrm{V}$, a current of $1.2\,\mathrm{A}$ flows through $10\,\Omega$, and $0.6\,\mathrm{A}$ flows through $20\,\Omega$. A current of $1.8\,\mathrm{A}$ flows out of the battery. So the total resistance is $R = \dfrac{12}{1.8} \approx 6.67\,\Omega$, less than each individual resistance. If you write each current as $\dfrac{U}{R}$ and divide by $U$, you get:

$$\frac{1}{R} = \frac{1}{R_1} + \frac{1}{R_2}$$

For two resistors there is a quicker form, $R = \dfrac{R_1 R_2}{R_1 + R_2}$, and for $n$ equal resistances $R_0$ it is $R = \dfrac{R_0}{n}$.

*Preizkus:* two resistances of $8\,\Omega$ each in parallel? *(Odgovor: $4\,\Omega$.)*

:::risba skica
opis: Two circuits with a 12 V battery and resistors of 10 Ω and 20 Ω; the longer plate of the battery is the positive terminal. On the left, in series: the resistors are one after the other, 0.4 A flows everywhere, there is 4 V across 10 Ω and 8 V across 20 Ω. On the right, in parallel: the resistors are in two branches between the junctions A and B. A current of 1.8 A flows out of the battery and splits at A into 1.2 A through 10 Ω and 0.6 A through 20 Ω.
območje: 0; -2,8 .. 22; 10
črta: 1; 2 -> 1; 8 -> 10; 8 -> 10; 2 -> 6; 2
črta: 5; 2 -> 1; 2
pravokotnik: 2,5; 7,4 .. 4,5; 8,6 | ozadje
pravokotnik: 6,5; 7,4 .. 8,5; 8,6 | ozadje
napis: 3,5; 8,6 | 10 Ω | nad
napis: 7,5; 8,6 | 20 Ω | nad
napis: 3,5; 7,2 | 4 V | pod
napis: 7,5; 7,2 | 8 V | pod
črta: 5; 1,2 -> 5; 2,8 | debelo
črta: 6; 1,6 -> 6; 2,4 | debelo
napis: 5,5; 1 | 12 V | pod
napis: 4,8; 3 | + | levo
puščica: 10; 6,5 -> 10; 3,5 | 0,4 A | levo
napis: 5,5; -2 | in series
črta: 14; 5 -> 14; 8 -> 19; 8 -> 19; 5
črta: 14; 5 -> 19; 5
črta: 14; 5 -> 12; 5 -> 12; 2 -> 15,5; 2
črta: 16,5; 2 -> 21; 2 -> 21; 5 -> 19; 5
pravokotnik: 15,5; 7,4 .. 17,5; 8,6 | ozadje
pravokotnik: 15,5; 4,4 .. 17,5; 5,6 | ozadje
napis: 16,5; 8,6 | 10 Ω | nad
napis: 16,5; 5,6 | 20 Ω | nad
točka: 14; 5 | A | pod levo
točka: 19; 5 | B | pod desno
črta: 15,5; 1,2 -> 15,5; 2,8 | debelo
črta: 16,5; 1,6 -> 16,5; 2,4 | debelo
napis: 16; 1 | 12 V | pod
napis: 15,3; 3 | + | levo
puščica: 12; 2,4 -> 12; 4,6 | 1,8 A | levo
puščica: 14; 5,6 -> 14; 7,6 | 1,2 A | levo
puščica: 17,7; 5 -> 18,6; 5 | 0,6 A | pod
napis: 16,5; -2 | in parallel
:::

| | in series | in parallel |
|---|---|---|
| $I$ | the same | $I_1 + I_2$ |
| $U$ | $U_1 + U_2$ | the same |
| $R$ | larger than all | smaller than all |

:::premisli
You have two bulbs connected in parallel to a battery and you add a third one in parallel. What happens to the brightness of the first two and to the current from the battery? Assume the battery has a constant voltage.
---
The first two glow as before, because they still have the full battery voltage. The current from the battery increases, however, because the current of the third branch joins it. The total resistance has decreased.
:::

**3. Mixed connection.** You solve the circuit from the inside out. Find a group that is purely in series or purely in parallel and replace it with one resistor. Repeat until only a single resistor is left. Then go back: calculate the current from the source and split it among the branches.

*Preizkus:* $6\,\Omega$ in series with $12\,\Omega$ and $4\,\Omega$ connected in parallel? *(Odgovor: $3\,\Omega + 6\,\Omega = 9\,\Omega$.)*

**4. Measuring.** An **ammeter** measures the current flowing through it, so we connect it **in series** in the branch we are interested in. It must have a very small resistance so that it does not reduce the current. A **voltmeter** measures the voltage between two points, so we connect it **in parallel** with the component. It must have a very large resistance so that almost nothing flows through it.

*Preizkus:* where do you connect an ammeter to measure the current through the second resistor of a parallel connection? *(Odgovor: in series in the branch of the second resistor.)*

:::premisli
What happens if you connect an ammeter in parallel with a bulb by mistake?
---
The ammeter has almost no resistance, so the current flows through it and bypasses the bulb. The bulb goes out, the current in the circuit increases greatly and the ammeter's fuse may blow. We call such a path around a component a short circuit.
:::

In the simulation below (Series and parallel connection), set the two resistors to $10\,\Omega$ and $20\,\Omega$ and switch between series and parallel connection. Observe which connection gives the larger current from the source and how it splits between the resistors.

## Rešeni primeri

### Example 1: a heated rain gauge

In winter the heater in the rain gauge melts snow so that the station also measures precipitation in the form of snow. A heater with resistance $16\,\Omega$ is connected in series with a protective resistor of $8\,\Omega$ to a $12\,\mathrm{V}$ battery. What current flows, and what is the voltage across the heater?

**Podatki:** $U = 12\,\mathrm{V}$, $R_1 = 16\,\Omega$ (heater), $R_2 = 8\,\Omega$, series connection
**Iščemo:** the current $I$ and the voltage $U_1$ across the heater

:::formula
$R = R_1 + R_2$, $I = \dfrac{U}{R}$, $U_1 = R_1 I$
:::

**Rešitev:**

1. The total resistance, because they are in series: $R = 16\,\Omega + 8\,\Omega = 24\,\Omega$.
2. The current, which is the same everywhere: $I = \dfrac{12\,\mathrm{V}}{24\,\Omega} = 0.5\,\mathrm{A}$.
3. The voltage across the heater: $U_1 = 16\,\Omega \cdot 0.5\,\mathrm{A} = 8\,\mathrm{V}$.
4. Check: $8\,\Omega \cdot 0.5\,\mathrm{A} = 4\,\mathrm{V}$ is left for the resistor, $12\,\mathrm{V}$ in total.
5. Answer: a current of $0.5\,\mathrm{A}$ flows, and there is $8\,\mathrm{V}$ across the heater.

### Example 2: three devices on one battery

A heater ($12\,\Omega$), a fan ($24\,\Omega$) and a transmitter ($48\,\Omega$) are connected in parallel to a $12\,\mathrm{V}$ battery. What current flows out of the battery, and what is the total resistance?

**Podatki:** $U = 12\,\mathrm{V}$, $R_1 = 12\,\Omega$, $R_2 = 24\,\Omega$, $R_3 = 48\,\Omega$, parallel connection
**Iščemo:** the current $I$ from the battery and the total resistance $R$

:::formula
$I_k = \dfrac{U}{R_k}$, $I = I_1 + I_2 + I_3$, $R = \dfrac{U}{I}$
:::

**Rešitev:**

1. Each device has the full voltage of $12\,\mathrm{V}$, because they are in parallel.
2. The currents: $I_1 = \dfrac{12}{12} = 1\,\mathrm{A}$, $I_2 = \dfrac{12}{24} = 0.5\,\mathrm{A}$, $I_3 = \dfrac{12}{48} = 0.25\,\mathrm{A}$.
3. The current from the battery is the sum: $I = 1 + 0.5 + 0.25 = 1.75\,\mathrm{A}$.
4. Total resistance: $R = \dfrac{12}{1.75} \approx 6.86\,\Omega$. Check: $\dfrac{1}{12} + \dfrac{1}{24} + \dfrac{1}{48} = \dfrac{7}{48}$, so $R = \dfrac{48}{7} \approx 6.86\,\Omega$, less than the smallest resistance.
5. Answer: $1.75\,\mathrm{A}$ flows out of the battery, and the total resistance is approximately $6.86\,\Omega$.

### Example 3: from a reading back to the source

A resistor $R_1 = 6\,\Omega$ is connected in series with a pair of parallel resistors $R_2 = 12\,\Omega$ and $R_3 = 4\,\Omega$. An ammeter in the branch with $R_2$ reads $0.25\,\mathrm{A}$. What is the voltage of the source, and what does a voltmeter connected in parallel with $R_1$ read?

**Podatki:** $R_1 = 6\,\Omega$, $R_2 = 12\,\Omega$, $R_3 = 4\,\Omega$, $I_2 = 0.25\,\mathrm{A}$
**Iščemo:** the source voltage $U$ and the voltage $U_1$ across $R_1$

:::formula
$U_2 = R_2 I_2$, $I_3 = \dfrac{U_2}{R_3}$, $I = I_2 + I_3$, $U = U_1 + U_2$
:::

**Rešitev:**

1. The voltage across the parallel pair: $U_2 = 12\,\Omega \cdot 0.25\,\mathrm{A} = 3\,\mathrm{V}$. It is the same across both branches.
2. The current through $R_3$: $I_3 = \dfrac{3\,\mathrm{V}}{4\,\Omega} = 0.75\,\mathrm{A}$.
3. The current through $R_1$ is the sum of both branches: $I = 0.25 + 0.75 = 1\,\mathrm{A}$.
4. The voltmeter across $R_1$: $U_1 = 6\,\Omega \cdot 1\,\mathrm{A} = 6\,\mathrm{V}$.
5. The source voltage: $U = 6\,\mathrm{V} + 3\,\mathrm{V} = 9\,\mathrm{V}$. Check with the total resistance: $12\,\Omega$ and $4\,\Omega$ in parallel give $3\,\Omega$, so $R = 6 + 3 = 9\,\Omega$ and $9\,\Omega \cdot 1\,\mathrm{A} = 9\,\mathrm{V}$.
6. Answer: the source has $9\,\mathrm{V}$, and the voltmeter reads $6\,\mathrm{V}$.

### Example 4: your turn

The station measures temperature with a thermistor, a resistor whose resistance changes with temperature. At night it has $60\,\Omega$. It is connected in series with a $30\,\Omega$ resistor to a $9\,\mathrm{V}$ battery. What does a voltmeter connected in parallel with the thermistor read?

**Podatki:** $U = 9\,\mathrm{V}$, $R_T = 60\,\Omega$, $R_1 = 30\,\Omega$, series connection
**Iščemo:** the voltage $U_T$ across the thermistor

:::formula
$R = R_1 + R_T$, $I = \dfrac{U}{R}$, $U_T = R_T I$
:::

**Rešitev:**

1. Total resistance: $R = 30\,\Omega + 60\,\Omega = 90\,\Omega$.
2. Current: $I = \dfrac{9\,\mathrm{V}}{90\,\Omega} = 0.1\,\mathrm{A}$.
3. Calculate the voltage across the thermistor and check whether the voltages add up to $9\,\mathrm{V}$.

:::premisli
What is $U_T$?
---
$U_T = 60\,\Omega \cdot 0.1\,\mathrm{A} = 6\,\mathrm{V}$. That leaves $3\,\mathrm{V}$ across the $30\,\Omega$ resistor, $9\,\mathrm{V}$ in total. Twice the resistance gets twice the voltage.
:::

## Pogoste napake

- **“The first bulb uses up the current.”** Faulty reasoning: the current goes through the first bulb first, so there is less left for the last one. Current is not used up; in a series connection it is the same everywhere. What is used is energy, not charge.
- **Adding the resistances in a parallel connection.** If you add $10\,\Omega + 20\,\Omega$, you get $30\,\Omega$, but in parallel the current is larger and the resistance smaller. A rule for checking: the total parallel resistance is smaller than the smallest one.
- **Forgetting to invert.** From $\dfrac{1}{R} = \dfrac{1}{12} + \dfrac{1}{24} + \dfrac{1}{48} = \dfrac{7}{48}$ it does not follow that $R = \dfrac{7}{48}\,\Omega$. At the end, turn the fraction upside down: $R = \dfrac{48}{7}\,\Omega$.
- **The voltage is shared in a parallel connection.** Each branch has the full voltage between the junctions. It is the current that is shared, not the voltage.
- **Ammeter in parallel, voltmeter in series.** An ammeter in parallel makes a short circuit; a voltmeter in series almost stops the current, because it has a large resistance. The ammeter goes into the branch, the voltmeter across the ends of the component.

## Povzetek

- In series: the current is the same everywhere, $U = U_1 + U_2$, $R = R_1 + R_2$; the larger resistance gets the larger voltage.
- In parallel: the voltage across all the branches is the same, $I = I_1 + I_2$, $\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$; the total resistance is smaller than the smallest one.
- Two in parallel: $R = \dfrac{R_1 R_2}{R_1 + R_2}$; $n$ equal ones: $\dfrac{R_0}{n}$.
- You simplify a mixed circuit from the inside out, then split the current back among the branches.
- Ammeter in series (small resistance), voltmeter in parallel (large resistance).

## Drugače: Na sliki

Imagine a river. Voltage is the height difference through which the water drops, and current is the amount of water per second.

:::risba skica
opis: A river with a flow of 30 cubic metres per second splits into two channels in front of an island: the wider one carries 20 and the narrower one 10 cubic metres per second. Beyond the island the channels join again into 30 cubic metres per second.
območje: 0; 0 .. 20; 8
puščica: 0,5; 4 -> 4; 4 | 30 m³/s | nad
črta: 4; 4 -> 6; 6,5 -> 14; 6,5 -> 16; 4 | modra
črta: 4; 4 -> 6; 1,5 -> 14; 1,5 -> 16; 4 | modra
pravokotnik: 6,5; 2,5 .. 13,5; 5,5 | ozadje
napis: 10; 4 | island | sredina
napis: 10; 6,5 | wider channel: 20 m³/s | nad
napis: 10; 1,5 | narrower channel: 10 m³/s | pod
puščica: 16; 4 -> 19,5; 4 | 30 m³/s | nad
:::

- **In parallel** is like a river around an island. Both channels drop by the same height, from the split to the confluence (the same voltage). Together there is as much water as flowed in the single channel before (the currents add up). The wider channel (smaller resistance) carries more water.
- **In series** is like two rapids one after the other. The same water flows through both (the same current), and the height is shared: where the rapid is steeper (larger resistance), the water loses more height.
- Each new channel makes the river's way easier, so more water flows. In the same way, each new component in parallel reduces the total resistance.

## Drugače: Bolj natančno

**The formula for a parallel connection.** From $I = I_1 + I_2$ and $I_k = \dfrac{U}{R_k}$ you get $\dfrac{U}{R} = \dfrac{U}{R_1} + \dfrac{U}{R_2}$. Divide by $U$ and you have $\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$. If $R_2$ is very large, $\dfrac{1}{R_2}$ is almost zero and $R$ is almost equal to $R_1$.

**Voltage divider.** For two resistances in series, $U_1 = U \dfrac{R_1}{R_1 + R_2}$. The voltages are in the same ratio as the resistances. This is the basis of the thermometer from Example 4: when the thermistor warms up in the morning and its resistance falls, its voltage falls too.

**Real meters.** A voltmeter has a finite resistance, e.g. $10\,\mathrm{M\Omega}$. A component together with the voltmeter beside it therefore has a slightly smaller resistance than the component alone. With small resistances the difference is not noticeable, but with resistances of the order of megaohms it is.

**A bird on a wire.** A bird sits on a single wire of a power line. Its body is connected in parallel with the short piece of wire between its feet. This piece has a very small resistance, so the voltage between its feet is only a few millivolts and almost nothing flows through the bird. It becomes dangerous when it touches two wires at once.

## Preveri se

? Why do we connect an ammeter in series with a component?
- Because it must have the same voltage as the component.
~ Elements connected in parallel have the same voltage. That applies to a voltmeter, not an ammeter.
+ Because the same current must flow through it as through the component.
- Because it has a large resistance and would spoil the measurement in parallel.
~ It is the voltmeter that has a large resistance. An ammeter has a small resistance and would make a short circuit in parallel.
> In a series connection the current is the same everywhere, so an ammeter in the same branch shows the current through the component.

? We connect three identical resistors of $6\,\Omega$ each in four ways. Put the connections in order from the smallest to the largest total resistance.
1. all three in parallel
2. two in series, the third in parallel with this pair
3. two in parallel, the third in series with this pair
4. all three in series
> The total resistances: $\dfrac{6}{3} = 2\,\Omega$; $\dfrac{12 \cdot 6}{12 + 6} = 4\,\Omega$; $3 + 6 = 9\,\Omega$; $3 \cdot 6 = 18\,\Omega$. More parallel paths mean a smaller resistance.

? Resistors of $100\,\Omega$ and $1\,\Omega$ are connected in parallel. Calculate the total resistance to two decimal places.
= 0.99 Ω | 0.005
~ 101 | You added the resistances. That applies to a series connection; the parallel resistance is smaller than the smallest one.
~ 50.5 | This is the mean. The parallel resistance is not the mean; it is smaller than $1\,\Omega$.
~ 1.01 | This is $\dfrac{1}{R}$. At the end you must turn the fraction upside down: $R = \dfrac{1}{1.01}$.
> $R = \dfrac{100 \cdot 1}{100 + 1} \approx 0.99\,\Omega$. Almost all the current flows through $1\,\Omega$; the large resistance beside it reduces the total resistance only a little.

? The picture shows a circuit with a $12\,\mathrm{V}$ battery. What does the ammeter A read?
:::risba skica
opis: A 12 V battery; the longer plate is the positive terminal. The ammeter A is in the left-hand wire. A 4 Ω resistor is in the top wire. After it the circuit splits into two parallel branches: one has a 6 Ω resistor, the other a 3 Ω resistor. The branches join at the bottom and lead back to the battery.
območje: -1; -1,5 .. 17; 10
črta: 6; 1 -> 1; 1 -> 1; 8 -> 13; 8 -> 13; 1 -> 7; 1
črta: 8; 8 -> 8; 1
krog: 1; 4,5 | 0,8 | ozadje
napis: 1; 4,5 | A | sredina | debelo
pravokotnik: 2,5; 7,4 .. 4,5; 8,6 | ozadje
napis: 3,5; 8,6 | 4 Ω | nad
pravokotnik: 7,4; 3,5 .. 8,6; 5,5 | ozadje
napis: 8,8; 4,5 | 6 Ω | desno
pravokotnik: 12,4; 3,5 .. 13,6; 5,5 | ozadje
napis: 13,8; 4,5 | 3 Ω | desno
črta: 6; 0,2 -> 6; 1,8 | debelo
črta: 7; 0,6 -> 7; 1,4 | debelo
napis: 6,5; 0 | 12 V | pod
napis: 5,8; 2 | + | levo
:::
= 2 A | 0.01
~ 0.92 | You added all three resistances. The resistances $6\,\Omega$ and $3\,\Omega$ are in parallel: together they have $2\,\Omega$.
~ 2.67 | For the parallel pair you took $\dfrac{1}{R} = 0.5$ as the resistance. Invert it: the pair has $2\,\Omega$.
> The parallel pair: $\dfrac{6 \cdot 3}{6 + 3} = 2\,\Omega$. In total $4 + 2 = 6\,\Omega$, and the current is $I = \dfrac{12}{6} = 2\,\mathrm{A}$.

? A $20\,\Omega$ resistor and an unknown resistor $R_x$ are in series on a $12\,\mathrm{V}$ battery. A voltmeter across $20\,\Omega$ reads $4\,\mathrm{V}$. What is $R_x$?
= 40 Ω | 0.5
~ 60 | This is the total resistance of the circuit, $\dfrac{12\,\mathrm{V}}{0.2\,\mathrm{A}}$. You still have to subtract $20\,\Omega$.
~ 10 | You inverted the ratio. The larger resistance gets the larger voltage: there is $8\,\mathrm{V}$ across $R_x$, twice as much as across $20\,\Omega$.
> The current: $I = \dfrac{4\,\mathrm{V}}{20\,\Omega} = 0.2\,\mathrm{A}$. There is $12 - 4 = 8\,\mathrm{V}$ across $R_x$, so $R_x = \dfrac{8\,\mathrm{V}}{0.2\,\mathrm{A}} = 40\,\Omega$.

<<RACUN
vrednost: 12/(10+20) | 0.4
vrednost: 12/10+12/20 | 1.8
vrednost: 10*20/(10+20) | 6.67
vrednost: 12/(16+8) | 0.5
vrednost: 16*0.5 | 8
vrednost: 12/12+12/24+12/48 | 1.75
vrednost: 1/(1/12+1/24+1/48) | 6.86
vrednost: 12*0.25 | 3
vrednost: 3/4 | 0.75
vrednost: 6*(0.25+0.75) | 6
vrednost: 6+12*4/(12+4) | 9
vrednost: 60*9/(30+60) | 6
vrednost: 12*6/(12+6) | 4
vrednost: 100*1/(100+1) | 0.99
vrednost: 12/(4+6*3/(6+3)) | 2
vrednost: (12-4)/(4/20) | 40
>>

:::simboli
U | source voltage | U = R \cdot I | V
U_1, U_2 | voltage across an individual resistance | U_1 = R_1 I | V
U_T | voltage across the thermistor | U_T = R_T I | V
I | current from the source | I = \dfrac{U}{R} | A
I_1, I_2, I_3 | current in an individual branch | I_k = \dfrac{U}{R_k} | A
I_k | current in the $k$-th branch | I_k = \dfrac{U}{R_k} | A
R | total (equivalent) resistance | R = \dfrac{U}{I} | Ω
R_1, R_2, R_3 | resistance of an individual component | | Ω
R_k | resistance of the $k$-th component | | Ω
R_T | resistance of the thermistor | | Ω | depends on temperature
R_0 | resistance of one of $n$ identical resistors | | Ω
n | number of identical parallel resistors | | –
:::
