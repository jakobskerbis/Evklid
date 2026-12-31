---
izvirnik: 277c1dcbaabe
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

It is January, and outside it has been $-10\,^\circ\mathrm{C}$ for a week. So every evening an electric heater labelled $2000\,\mathrm{W}$ is on in your room for five hours. Your phone charger has $10\,\mathrm{W}$ and is plugged in for two hours a day. Electricity costs €$0.20$ per kilowatt-hour. How much will the monthly bill be for the heater and how much for the charger? Guess: is the difference twofold, tenfold or even bigger?

The answer is in Example 1, below. The electricity bill does not show watts but kilowatt-hours. If you know how to get from the label on a device to the euros on the bill, you know which devices really matter. Competition problems add current, voltage and resistance, which you already know from circuits.

## Razlaga

**Pattern 1: power, current and voltage.** The voltage of the household mains is $230\,\mathrm{V}$. The **power** $P$ is the energy that a device receives in one second; it is given on the rating plate of the device. With an ammeter we measure the current through several devices and compare it with their power.

| device | $I$ [A] | $P$ [W] | $P : I$ |
|---|---|---|---|
| LED bulb | $0.04$ | $9.2$ | $230$ |
| fridge | $0.5$ | $115$ | $230$ |
| hairdryer | $5$ | $1150$ | $230$ |
| heater | $10$ | $2300$ | $230$ |

The last column is always $230$, the same as the voltage. So the power is the voltage multiplied by the current:

$$P = U \cdot I$$

One voltage for all devices means: more power, more current.

:::premisli
A microwave oven has a power of $690\,\mathrm{W}$. Predict the current before you calculate.
---
$I = \dfrac{690\,\mathrm{W}}{230\,\mathrm{V}} = 3\,\mathrm{A}$. The power is three times $230$, so the current is $3\,\mathrm{A}$.
:::

**Pattern 2: how much energy.** Below are four devices that run for different lengths of time:

| power $P$ | time $t$ | $P \cdot t$ |
|---|---|---|
| $1000\,\mathrm{W}$ | $1\,\mathrm{h}$ | $1000\,\mathrm{Wh}$ |
| $100\,\mathrm{W}$ | $10\,\mathrm{h}$ | $1000\,\mathrm{Wh}$ |
| $2000\,\mathrm{W}$ | $0.5\,\mathrm{h}$ | $1000\,\mathrm{Wh}$ |
| $10\,\mathrm{W}$ | $100\,\mathrm{h}$ | $1000\,\mathrm{Wh}$ |

All of them use the same energy, even though their powers are very different. What counts is the product of power and time:

$$W = P \cdot t$$

A watt multiplied by an hour is a **watt-hour** (Wh). If you put $P$ in kW and $t$ in hours, you get the energy in **kilowatt-hours** (kWh), $1\,\mathrm{kWh} = 1000\,\mathrm{Wh}$. Each row of the table is exactly $1\,\mathrm{kWh} = 3.6\,\mathrm{MJ}$. The electricity meter in a house counts kWh. The cost is the energy multiplied by the price $c$ per kWh:

$$C = W \cdot c$$

**Pattern 3: power and resistance.** If you substitute Ohm's law $I = \dfrac{U}{R}$ into $P = U \cdot I$, you get

$$P = \frac{U^2}{R}$$

At the same voltage, the device with the **smaller** resistance has the greater power. The heater $2300\,\mathrm{W}$ has $R = \dfrac{230^2}{2300} = 23\,\Omega$, while an LED bulb has several thousand ohms. With $U = R \cdot I$ you also get $P = I^2 R$.

:::premisli
You connect two heating elements labelled $230\,\mathrm{V}$, $1000\,\mathrm{W}$ in series to $230\,\mathrm{V}$. What is the total power? Predict, then think about why.
---
Only $500\,\mathrm{W}$, not $2000\,\mathrm{W}$. In series the resistances add up, so the total resistance is twice as large. At the same voltage, by $P = \dfrac{U^2}{R}$ the power is half. Each heating element gets only $115\,\mathrm{V}$ and has $250\,\mathrm{W}$.
:::

**Household wiring.** The sockets are connected in **parallel**, so each device has $230\,\mathrm{V}$, and the currents add up. A circuit is protected by a **fuse**, which cuts off the current when it exceeds the permitted value, e.g. $16\,\mathrm{A}$. On such a circuit you can connect at most $230\,\mathrm{V} \cdot 16\,\mathrm{A} = 3680\,\mathrm{W}$ at the same time.

**Standby.** A television that you switch off with the remote control still takes in a few watts. The power is small, but the time is long: all $365 \cdot 24 = 8760$ hours of the year.

In the simulation below (Electrical energy use), set the hours per day for the fridge and the cooker. Notice which device has the taller consumption bar even though it has less power.

## Rešeni primeri

### Example 1: a heater during a cold spell

This is the question from the beginning. The heater $2000\,\mathrm{W}$ runs for $5$ hours a day, for $30$ days. The price is $0.20$ €/kWh. How much does it cost? Compare it with the charger $10\,\mathrm{W}$, which is plugged in for $2$ hours a day.

**Podatki:** $P = 2000\,\mathrm{W}$, $5\,\mathrm{h}$ a day, $30$ days, $c = 0.20$ €/kWh; charger $P_p = 10\,\mathrm{W}$, $2\,\mathrm{h}$ a day
**Iščemo:** the cost $C$ for the heater and for the charger

:::formula
$W = P \cdot t$, $C = W \cdot c$
:::

**Rešitev:**

1. The power in kW, so that we get kWh: $P = 2\,\mathrm{kW}$.
2. Time: $t = 5 \cdot 30 = 150\,\mathrm{h}$.
3. Energy: $W = 2\,\mathrm{kW} \cdot 150\,\mathrm{h} = 300\,\mathrm{kWh}$.
4. Cost: $C = 300 \cdot 0.20 = 60$ euros.
5. The charger runs for $2 \cdot 30 = 60\,\mathrm{h}$: $W_p = 0.01\,\mathrm{kW} \cdot 60\,\mathrm{h} = 0.6\,\mathrm{kWh}$, which costs €$0.12$.
6. Answer: the heater costs €$60$ a month and the charger $12$ cents, which is $500$ times less.

### Example 2: a heating cable in a gutter

After snowfall, a heating cable in a gutter prevents icicles. At $230\,\mathrm{V}$ a current of $1.5\,\mathrm{A}$ flows through it. It is on for $8$ hours a day, for $20$ days. What is its power, and how much does heating the gutter cost at $0.20$ €/kWh?

**Podatki:** $U = 230\,\mathrm{V}$; $I = 1.5\,\mathrm{A}$; $8\,\mathrm{h}$ a day; $20$ days; $c = 0.20$ €/kWh
**Iščemo:** the power $P$ and the cost $C$

:::formula
$P = U \cdot I$, $W = P \cdot t$, $C = W \cdot c$
:::

**Rešitev:**

1. Power: $P = 230\,\mathrm{V} \cdot 1.5\,\mathrm{A} = 345\,\mathrm{W} = 0.345\,\mathrm{kW}$.
2. Time: $t = 8 \cdot 20 = 160\,\mathrm{h}$.
3. Energy: $W = 0.345\,\mathrm{kW} \cdot 160\,\mathrm{h} = 55.2\,\mathrm{kWh}$.
4. Cost: $C = 55.2 \cdot 0.20 = 11.04$ euros.
5. Answer: the cable has a power of $345\,\mathrm{W}$, and heating the gutter costs about €$11$.

### Example 3: a dehumidifier after a flood

After a flood, a dehumidifier runs in the cellar all day. In $24$ hours, when only the dehumidifier was on, the meter counted $4.8\,\mathrm{kWh}$. What is the power of the dehumidifier, and what current flows through it?

**Podatki:** $W = 4.8\,\mathrm{kWh}$, $t = 24\,\mathrm{h}$, $U = 230\,\mathrm{V}$ (household mains)
**Iščemo:** the power $P$ and the current $I$

:::formula
$P = \dfrac{W}{t}$, $I = \dfrac{P}{U}$
:::

**Rešitev:**

1. The problem is reversed: the energy is known and we are looking for the power. Power is energy per time: $P = \dfrac{4.8\,\mathrm{kWh}}{24\,\mathrm{h}} = 0.2\,\mathrm{kW} = 200\,\mathrm{W}$.
2. The current from $P = U \cdot I$: $I = \dfrac{200\,\mathrm{W}}{230\,\mathrm{V}} \approx 0.87\,\mathrm{A}$.
3. Answer: the dehumidifier has a power of $200\,\mathrm{W}$, and a current of about $0.87\,\mathrm{A}$ flows through it.

### Example 4: now you

On cold evenings, when everyone is heating, the voltage in the village drops from $230\,\mathrm{V}$ to $207\,\mathrm{V}$. What is then the power of a heater labelled $230\,\mathrm{V}$, $2000\,\mathrm{W}$? Assume that the resistance stays the same.

**Podatki:** $U = 230\,\mathrm{V}$, $P = 2000\,\mathrm{W}$, lower voltage $U' = 207\,\mathrm{V}$
**Iščemo:** the power $P'$ at the lower voltage

:::formula
$R = \dfrac{U^2}{P}$, $P' = \dfrac{U'^2}{R}$
:::

**Rešitev:**

1. The resistance stays the same, so we calculate it from the label: $R = \dfrac{230^2}{2000} = 26.45\,\Omega$.
2. Calculate $P'$ and compare it with $2000\,\mathrm{W}$.

:::premisli
What is $P'$?
---
$P' = \dfrac{207^2}{26.45} = 1620\,\mathrm{W}$. The voltage dropped by $10\,\%$, but the power by $19\,\%$, because the power depends on the square of the voltage.
:::

## Pogoste napake

- **You confuse power with energy.** “A fridge uses $115\,\mathrm{W}$ per hour” is wrong. The watt is already energy per second. The fridge has a power of $115\,\mathrm{W}$; in one hour it uses $115\,\mathrm{Wh}$.
- **Watts instead of kilowatts.** If you calculate $2000 \cdot 150$ and write $300\,000\,\mathrm{kWh}$, you have $1000$ times too much. Convert W to kW before multiplying, or divide the Wh you get by $1000$.
- **Minutes as decimals.** $1\,\mathrm{h}\ 30\,\mathrm{min}$ is not $1.3\,\mathrm{h}$ but $1.5\,\mathrm{h}$. Divide the minutes by $60$.
- **Heating elements in series add their powers.** The rated power is valid only at the rated voltage. In series each heating element gets a lower voltage, the total resistance grows and the power falls, it does not rise.
- **“A small power means a small cost.”** You forget about the time. A device on standby with $5\,\mathrm{W}$ uses almost $44\,\mathrm{kWh}$ in a year.

## Povzetek

- Power of an electrical device: $P = U \cdot I$; with Ohm's law also $P = \dfrac{U^2}{R} = I^2 R$.
- Energy: $W = P \cdot t$; with $P$ in kW and $t$ in h you get kWh; $1\,\mathrm{kWh} = 3.6\,\mathrm{MJ}$.
- Cost: $C = W \cdot c$ (energy in kWh times the price per kWh).
- At home the devices are in parallel at $230\,\mathrm{V}$; the currents add up, and a fuse of $16\,\mathrm{A}$ allows at most $3680\,\mathrm{W}$.
- At the same voltage, the device with the smaller resistance has the greater power; connecting heating elements in series reduces the power.
- The cost depends on the power and the time: a small power all day can cost more than a large power for a few minutes.

## Drugače: Korak za korakom s številkami

The same path leads from the label on a device to the euros. Let's take a hairdryer of $1150\,\mathrm{W}$ that you use for $12$ minutes a day, for $30$ days, at $0.20$ €/kWh.

1. Power in kW: $1150\,\mathrm{W} = 1.15\,\mathrm{kW}$.
2. Time in hours: $12\,\mathrm{min} = 0.2\,\mathrm{h}$, in a month $0.2 \cdot 30 = 6\,\mathrm{h}$.
3. Energy: $W = 1.15 \cdot 6 = 6.9\,\mathrm{kWh}$.
4. Cost: $C = 6.9 \cdot 0.20 = 1.38$ euros.
5. Does it make sense? A device with a large power but a short time costs less than a heater that runs for hours.

If you have to get the current from the power, you add the step $I = \dfrac{P}{U}$: the hairdryer has $\dfrac{1150}{230} = 5\,\mathrm{A}$.

## Drugače: Kot zgodba

During a snowy week Ana noticed that the kWh meter in the hall was running unusually fast. She read the meter in the morning and again in the evening: $18\,\mathrm{kWh}$ in twelve hours. Before that it had been about $6\,\mathrm{kWh}$ a day.

She went from device to device and read the rating plates. The fridge: $115\,\mathrm{W}$; it is plugged in all the time, but the power is small. The heater in the living room: $2000\,\mathrm{W}$, on all day. She multiplied $2\,\mathrm{kW}$ by $12\,\mathrm{h}$ and got $24\,\mathrm{kWh}$. More than the meter had shown! Then she remembered that the heater has a thermostat: when the room is warm, it switches off. So it had been running only part of the time.

In this way Ana discovered two things. What counts for consumption is the power multiplied by the time during which the device is really running. And the devices that heat have the biggest effect on the bill.

## Preveri se

? All the devices are connected to $230\,\mathrm{V}$. Put them in order from the smallest to the largest power.
1. a phone charger with a power of $10\,\mathrm{W}$
2. a fridge through which $0.5\,\mathrm{A}$ flows
3. a hairdryer through which $5\,\mathrm{A}$ flows
4. a heater with a power of $2\,\mathrm{kW}$
> From $P = U \cdot I$: fridge $230 \cdot 0.5 = 115\,\mathrm{W}$, hairdryer $230 \cdot 5 = 1150\,\mathrm{W}$. The heater has $2\,\mathrm{kW} = 2000\,\mathrm{W}$. The devices that heat have the most power.

? On the same circuit with a fuse of $16\,\mathrm{A}$ you switch on a heater of $2300\,\mathrm{W}$ and a kettle of $2000\,\mathrm{W}$ at the same time. The fuse cuts off the current. Why?
- Because the voltages add up to $460\,\mathrm{V}$.
~ The sockets are connected in parallel, so each device has $230\,\mathrm{V}$. It is the currents that add up, not the voltages.
+ Because the currents add up: $10\,\mathrm{A} + 8.7\,\mathrm{A} \approx 18.7\,\mathrm{A}$, more than $16\,\mathrm{A}$.
- Because the heater uses up the current that the kettle would need.
~ Current is not used up. Each device has its own branch, and the current from the wiring is the sum of the currents in the two branches.
> The total power is $4300\,\mathrm{W}$, and the fuse allows at most $230 \cdot 16 = 3680\,\mathrm{W}$.

? A phone charger has a power of about $10\,\mathrm{W}$ and charges for $2$ hours a day, all year ($365$ days). Estimate the energy use in kWh per year.
= 7.3 kWh | 0.5
~ 7300 | These are watt-hours. For kWh, divide by $1000$.
~ 0.02 | This is the consumption for one day. Multiply it by $365$ as well.
> $W = 0.01\,\mathrm{kW} \cdot 2\,\mathrm{h} \cdot 365 = 7.3\,\mathrm{kWh}$ per year, which costs about €$1.5$.

? The graph shows the energy use in a house on one cold winter day. The heater ran for $4$ hours. What is its power in watts?
:::risba stolpci
opis: Bar chart of the energy use in kWh in one day: heater 8, water heater 4, fridge 1, other 2.
os: energy [kWh]
korak: 2
stolpec: heater | 8
stolpec: water heater | 4
stolpec: fridge | 1
stolpec: other | 2
:::
= 2000 W | 1
~ 2 | This is the power in kW. The question asks for watts: $2\,\mathrm{kW} = 2000\,\mathrm{W}$.
~ 32 | You multiplied the energy by the time. Power is energy divided by time.
~ 0.5 | You divided the time by the energy. Power is $\dfrac{W}{t}$, not $\dfrac{t}{W}$.
> From the graph: heater $8\,\mathrm{kWh}$. $P = \dfrac{8\,\mathrm{kWh}}{4\,\mathrm{h}} = 2\,\mathrm{kW} = 2000\,\mathrm{W}$.

? You connect heating elements labelled $230\,\mathrm{V}$, $1000\,\mathrm{W}$ and $230\,\mathrm{V}$, $500\,\mathrm{W}$ in series to $230\,\mathrm{V}$. What is the total power?
- $1500\,\mathrm{W}$
~ The powers would add up only if each heating element were at $230\,\mathrm{V}$, that is, in parallel.
- $500\,\mathrm{W}$
~ This is the rated power of the weaker heating element. In series the total resistance is larger than its own, so the total power is less than $500\,\mathrm{W}$.
+ about $333\,\mathrm{W}$
- $375\,\mathrm{W}$
~ The voltage is shared equally only between identical heating elements. The $500\,\mathrm{W}$ heating element has twice the resistance, so it gets twice the voltage.
> The resistances of the heating elements are $\dfrac{230^2}{1000} = 52.9\,\Omega$ and $\dfrac{230^2}{500} = 105.8\,\Omega$, in series $158.7\,\Omega$. $P = \dfrac{230^2}{158.7} \approx 333\,\mathrm{W}$.

<<RACUN
vrednost: 230*0.04 | 9.2
vrednost: 230*5 | 1150
vrednost: 690/230 | 3
vrednost: 230^2/2300 | 23
vrednost: 230^2/(2*230^2/1000) | 500
vrednost: 230*16 | 3680
vrednost: 230*1.5 | 345
vrednost: 230^2/2000 | 26.45
vrednost: 230^2/(230^2/1000+230^2/500) | 333.33
vrednost: 2*5*30 | 300
vrednost: 300*0.20 | 60
vrednost: 0.01*2*30*0.20 | 0.12
vrednost: 0.345*8*20 | 55.2
vrednost: 55.2*0.20 | 11.04
vrednost: 4.8/24*1000 | 200
vrednost: 200/230 | 0.87
vrednost: 207^2/(230^2/2000) | 1620
vrednost: 1.15*0.2*30*0.20 | 1.38
vrednost: 0.01*2*365 | 7.3
vrednost: 8/4*1000 | 2000
enote: 1*kW*h | 3.6*MJ
>>

:::simboli
P | power of the device | P = U \cdot I | W | the rated power is valid at $230\,\mathrm{V}$
P' | power at the lower voltage | P' = \dfrac{U'^2}{R} | W
U | voltage | | V | at home $230\,\mathrm{V}$
U' | reduced voltage | | V
I | electric current | I = \dfrac{P}{U} | A
R | electrical resistance of the device | R = \dfrac{U^2}{P} | Ω
W | electrical energy | W = P \cdot t | kWh | $1\,\mathrm{kWh} = 3.6\,\mathrm{MJ}$
t | running time | | h
C | cost | C = W \cdot c | €
c | price per kilowatt-hour | | €/kWh
:::
