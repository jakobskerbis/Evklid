---
izvirnik: 0a6e220ebc8c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Maja is in a shop choosing a bulb for her desk lamp. On the shelf there are two that shine about equally brightly. The halogen one is marked $42\,\mathrm{W}$ and costs $1.50\,\text{€}$. The LED bulb is marked $6\,\mathrm{W}$ and costs $4.50\,\text{€}$.

The shop assistant says that the more expensive one quickly pays for itself. But Maja does not want to pay three times as much just because someone says so. The lamp will be on for about $3\,\mathrm{h}$ every evening, and one kilowatt-hour of electricity costs around $0.20\,\text{€}$.

What does the number in watts actually mean? And how do you get from it to the amount on the electricity bill? Two quantities give the answer: **electric power** and **electrical work**. Once you know how to use them, you can check for yourself with every purchase how much an appliance will cost you even after you have taken it home.

## Razlaga

**1. One evening with a halogen bulb.** The marking $42\,\mathrm{W}$ tells you that every second the bulb converts $42\,\mathrm{J}$ of electrical energy into light and heat. This quantity is **electric power** $P$. The unit is the watt: $1\,\mathrm{W} = 1\,\mathrm{J/s}$. Just as with mechanical power, it tells you how quickly energy is being converted.

One evening lasts $3\,\mathrm{h}$, which is $3 \cdot 3600\,\mathrm{s} = 10\,800\,\mathrm{s}$. The energy that the electric current transfers to the bulb in this time is called **electrical work** $A$:

$$A = 42\,\mathrm{W} \cdot 10\,800\,\mathrm{s} = 453\,600\,\mathrm{J}$$

We measure electrical work in joules ($\mathrm{J}$), like all energy.

The number is large and awkward. That is why the meter records consumption in **kilowatt-hours** ($\mathrm{kWh}$), and they are also what is written on the bill. We write the power in kilowatts, $42\,\mathrm{W} = 0.042\,\mathrm{kW}$, and the time in hours:

$$A = 0.042\,\mathrm{kW} \cdot 3\,\mathrm{h} = 0.126\,\mathrm{kWh}$$

One evening therefore costs $0.126 \cdot 0.20\,\text{€} \approx 0.025\,\text{€}$, which is two and a half cents. Not much, but the lamp is on every day.

:::premisli
Maja leaves the halogen bulb on for $6\,\mathrm{h}$ instead of $3\,\mathrm{h}$. Predict: what happens to the power of the bulb, and what happens to the work?
---
The power stays at $42\,\mathrm{W}$, since the bulb converts the same amount of energy every second. The work doubles to $0.252\,\mathrm{kWh}$, because the bulb is on for twice as long. The cost doubles too.
:::

**2. Work from power and time.** What we did with the bulb holds for every appliance. If it runs for a time $t$ with a power $P$, the electrical work is:

$$A = P \cdot t$$

The units must match:

- power in $\mathrm{W}$ and time in $\mathrm{s}$ give work in $\mathrm{J}$, since $1\,\mathrm{J} = 1\,\mathrm{W} \cdot 1\,\mathrm{s}$;
- power in $\mathrm{kW}$ and time in $\mathrm{h}$ give work in $\mathrm{kWh}$.

One kilowatt-hour is the work of an appliance with a power of $1\,\mathrm{kW}$ in one hour:

$$1\,\mathrm{kWh} = 1000\,\mathrm{W} \cdot 3600\,\mathrm{s} = 3\,600\,000\,\mathrm{J}$$

**3. Cost.** The bill shows the work used in $\mathrm{kWh}$, multiplied by the price of one kilowatt-hour:

$$\text{cost} = \text{work in kWh} \cdot \text{price per kWh}$$

**4. Power from voltage and current.** On a charger or in a problem you often know the voltage $U$ and the current $I$, but not the power. A larger voltage and a larger current mean that more energy is converted every second. Power is their product:

$$P = U \cdot I$$

The units agree: $1\,\mathrm{W} = 1\,\mathrm{V} \cdot 1\,\mathrm{A}$. Since $A = P \cdot t$, we also have $A = U \cdot I \cdot t$. For Maja's halogen bulb on the mains voltage of $230\,\mathrm{V}$ the current is $I = \dfrac{P}{U} = \dfrac{42\,\mathrm{W}}{230\,\mathrm{V}} \approx 0.18\,\mathrm{A}$.

**5. What uses the most at home?** The bill does not depend on power alone, but on power and time together.

| Appliance | Power | Time per day | Work per day |
|---|---|---|---|
| phone charger | $10\,\mathrm{W}$ | $3\,\mathrm{h}$ | $0.03\,\mathrm{kWh}$ |
| hairdryer | $1800\,\mathrm{W}$ | $15\,\text{min}$ | $0.45\,\mathrm{kWh}$ |
| television | $100\,\mathrm{W}$ | $3\,\mathrm{h}$ | $0.3\,\mathrm{kWh}$ |

:::premisli
Which uses more in one day: an LED bulb of $10\,\mathrm{W}$ that is on for all $24\,\mathrm{h}$, or a hairdryer of $2000\,\mathrm{W}$ that runs for $5\,\text{min}$? Guess first, then calculate.
---
LED bulb: $0.01\,\mathrm{kW} \cdot 24\,\mathrm{h} = 0.24\,\mathrm{kWh}$. Hairdryer: $2\,\mathrm{kW} \cdot \dfrac{5}{60}\,\mathrm{h} \approx 0.17\,\mathrm{kWh}$. The weak bulb uses more, because it runs for much longer.
:::

In the simulation below, “Electrical energy use at home”, you will find these appliances with initial hours per day. Increase the running time of the hairdryer and watch how its bar in $\mathrm{kWh}$ grows. Then move the price slider and see what happens to the cost, while the consumption stays the same.

## Rešeni primeri

### Example 1 (easier): the power of an appliance

A bulb is connected to a voltage of $230\,\mathrm{V}$ and a current of $0.1\,\mathrm{A}$ flows through it. What is its power?

**Podatki:** $U = 230\,\mathrm{V}$, $I = 0.1\,\mathrm{A}$
**Iščemo:** the power $P$

:::formula
$P = U \cdot I$
:::

**Rešitev:**

1. We know the voltage and the current and are looking for the power, so we use $P = U \cdot I$.
2. Substitute: $P = 230\,\mathrm{V} \cdot 0.1\,\mathrm{A} = 23\,\mathrm{W}$.
3. Check that it makes sense: $23\,\mathrm{W}$ is the power of an energy-saving lamp, which is realistic.

**Odgovor:** the power of the bulb is $23\,\mathrm{W}$.

### Example 2: current from power, and consumption in one month

A kettle has a power of $1500\,\mathrm{W}$ and is connected to $230\,\mathrm{V}$. a) What current flows through it? b) How much energy does it use in $30$ days if it runs for $40\,\text{min}$ a day, and how much does that cost at a price of $0.20\,\text{€}$ for $1\,\mathrm{kWh}$?

**Podatki:** $P = 1500\,\mathrm{W}$, $U = 230\,\mathrm{V}$, $30$ days with $40\,\text{min}$ per day, price $0.20\,\text{€}$ for $1\,\mathrm{kWh}$
**Iščemo:** a) the current $I$; b) the electrical work $A$ in $\mathrm{kWh}$ and the cost

:::formula
a) From $P = U \cdot I$ it follows that $I = \dfrac{P}{U}$. b) $A = P \cdot t$ (power in $\mathrm{kW}$, time in $\mathrm{h}$), cost = $A$ $\cdot$ price per $\mathrm{kWh}$
:::

**Rešitev:**

**a)**

1. From $P = U \cdot I$ we express the current, because it is the unknown: $I = \dfrac{P}{U}$.
2. $I = \dfrac{1500\,\mathrm{W}}{230\,\mathrm{V}} \approx 6.5\,\mathrm{A}$.

**b)**

1. Total time: $30 \cdot 40\,\text{min} = 1200\,\text{min}$. That is $\dfrac{1200}{60}\,\mathrm{h} = 20\,\mathrm{h}$, because an hour has $60$ minutes.
2. Power in kilowatts, so that the work will be in $\mathrm{kWh}$: $1500\,\mathrm{W} = 1.5\,\mathrm{kW}$.
3. $A = P \cdot t = 1.5\,\mathrm{kW} \cdot 20\,\mathrm{h} = 30\,\mathrm{kWh}$.
4. At a price of $0.20\,\text{€}/\mathrm{kWh}$ the cost is $30 \cdot 0.20 = 6.00\,\text{€}$.

**Odgovor:** a) a current of about $6.5\,\mathrm{A}$ flows through the kettle; b) in $30$ days it uses $30\,\mathrm{kWh}$, which costs $6.00\,\text{€}$.

### Example 3 (harder): does the LED bulb pay for itself?

Let us return to Maja. The halogen bulb has a power of $42\,\mathrm{W}$ and costs $1.50\,\text{€}$; the LED bulb has a power of $6\,\mathrm{W}$ and costs $4.50\,\text{€}$. The lamp is on for $3\,\mathrm{h}$ a day, and electricity costs $0.20\,\text{€}$ for $1\,\mathrm{kWh}$. After how many days does the LED bulb, with its lower electricity use, make up for the higher purchase price?

**Podatki:** $P_1 = 42\,\mathrm{W}$, price $1.50\,\text{€}$; $P_2 = 6\,\mathrm{W}$, price $4.50\,\text{€}$; $t = 3\,\mathrm{h}$ per day; $0.20\,\text{€}$ for $1\,\mathrm{kWh}$
**Iščemo:** the number of days $n$ after which the LED bulb pays for itself

:::formula
$A = P \cdot t$, cost = $A$ $\cdot$ price per $\mathrm{kWh}$, $n = \dfrac{\text{difference in purchase price}}{\text{savings per day}}$
:::

**Rešitev:**

1. The LED bulb is more expensive by $4.50\,\text{€} - 1.50\,\text{€} = 3.00\,\text{€}$. That is how much it has to save on electricity.
2. Its power is smaller by $42\,\mathrm{W} - 6\,\mathrm{W} = 36\,\mathrm{W}$, which is $0.036\,\mathrm{kW}$. We calculate directly with the difference, because we are interested only in the savings.
3. Energy saved per day: $0.036\,\mathrm{kW} \cdot 3\,\mathrm{h} = 0.108\,\mathrm{kWh}$.
4. Money saved per day: $0.108 \cdot 0.20\,\text{€} = 0.0216\,\text{€}$.
5. Now calculate for yourself after how many days the savings reach $3.00\,\text{€}$.

:::premisli
What is $n$? Was the shop assistant right?
---
$n = 3.00 : 0.0216 \approx 139$ days, which is less than half a year. An LED bulb lasts for several years, so the shop assistant is right: after about $139$ days Maja starts saving with it.
:::

## Pogoste napake

- **“The kilowatt-hour is a unit of power.”** A student sees the word “kilowatt” and thinks that $\mathrm{kWh}$ tells you how powerful an appliance is. But a kilowatt-hour is power multiplied by time, so it is a unit of **work** (energy used), just like $\mathrm{J}$ and $\mathrm{Ws}$. We write power in $\mathrm{W}$ or $\mathrm{kW}$, and the consumption on the bill in $\mathrm{kWh}$.
- **Watts multiplied by hours.** A student calculates that a computer of $200\,\mathrm{W}$ running for $3\,\mathrm{h}$ uses $600\,\mathrm{kWh}$. The product $\mathrm{W} \cdot \mathrm{h}$ is a watt-hour, which is $1000$ times smaller than a $\mathrm{kWh}$. Before multiplying by hours, divide the power by $1000$: $0.2\,\mathrm{kW} \cdot 3\,\mathrm{h} = 0.6\,\mathrm{kWh}$.
- **Minutes written as decimals of an hour.** A student writes $45\,\text{min} = 0.45\,\mathrm{h}$ or $20\,\text{min} = 0.2\,\mathrm{h}$, as if an hour had $100$ minutes. An hour has $60$ minutes, so divide the minutes by $60$: $45\,\text{min} = 0.75\,\mathrm{h}$; $20\,\text{min} \approx 0.33\,\mathrm{h}$.
- **“Running for longer increases the power.”** A student thinks that an appliance that runs for longer “works harder”. The power $P = U \cdot I$ does not contain time: it tells you how much energy is converted every second. A longer time increases the **work** $A = P \cdot t$ and with it the cost, but the power stays the same.
- **“Only power counts for the bill.”** A student thinks that the appliance with the largest power has the largest bill. The cost depends on the work, that is, on power **and** time. A weak bulb that is on all day can use more than a hairdryer that runs for five minutes.

## Povzetek

- Electric power tells you how quickly electrical energy is being converted: $P = U \cdot I$, unit $\mathrm{W}$.
- Electrical work: $A = P \cdot t = U \cdot I \cdot t$, unit $\mathrm{J}$.
- $1\,\mathrm{kWh} = 3\,600\,000\,\mathrm{J}$; this is the work done with a power of $1\,\mathrm{kW}$ in one hour.
- Cost = consumption in $\mathrm{kWh}$ $\cdot$ price per $\mathrm{kWh}$.
- Watch the units when calculating: $\mathrm{W}$ and $\mathrm{s}$ give $\mathrm{J}$; $\mathrm{kW}$ and $\mathrm{h}$ give $\mathrm{kWh}$; divide minutes by $60$.
- The bill depends on power and time together: a weak appliance that runs for a long time can use more than a powerful one that runs briefly.

## Drugače: Z analogijo

**A taximeter.** Power is like a taxi fare rate, for example $1\,\text{€}$ per minute: it tells you how quickly the amount grows. Work is like the amount at the end of the ride. A longer ride at the same rate means a larger amount, but the rate stays the same. In the same way, running an appliance for longer increases the work and the bill, but its power does not change.

**Water in a pipe.** Voltage is like a height difference (how high up the water reservoir is), current is like the amount of water that flows every second. If the height difference is large and a lot of water flows, the power of the water flow is large. It is the same with electricity: a larger voltage $U$ and a larger current $I$ mean a larger power $P = U \cdot I$.

**A glass.** Work is the amount of water in the glass, and power is how quickly the glass is filling. In the same hour a powerful heater (large $P$) “pours in” more energy than a weak one.

## Drugače: Iz vsakdanjega življenja

Take an electricity bill. It shows the consumption in $\mathrm{kWh}$. This is the work done by all the appliances in your home during the billing period. The amount on the bill is this consumption multiplied by the price.

Part of this consumption happens when you are not watching anything. A television on standby (only the little red light is on) has a power of around $1\,\mathrm{W}$. If it is like that for $20\,\mathrm{h}$ a day, in one year it uses $0.001\,\mathrm{kW} \cdot 20\,\mathrm{h} \cdot 365 = 7.3\,\mathrm{kWh}$. This costs about $1.46\,\text{€}$. Not much for one appliance, but homes often have ten or more on standby.

## Drugače: Korak za korakom s številkami

A recipe for a problem about energy use:

1. Write down the data and units: $P$, $t$, price.
2. Convert the power to $\mathrm{kW}$: divide by $1000$.
3. Convert the time to $\mathrm{h}$: divide minutes by $60$.
4. Calculate $A = P \cdot t$.
5. Multiply by the price.

Example: a family watches a television with a power of $120\,\mathrm{W}$ for $4\,\mathrm{h}$ a day. How much does this cost in $30$ days at a price of $0.20\,\text{€}/\mathrm{kWh}$?

| Step | Calculation | Result |
|---|---|---|
| Power in kW | $120 : 1000$ | $0.12\,\mathrm{kW}$ |
| Daily work | $0.12 \cdot 4$ | $0.48\,\mathrm{kWh}$ |
| Work in 30 days | $0.48 \cdot 30$ | $14.4\,\mathrm{kWh}$ |
| Cost | $14.4 \cdot 0.20$ | $2.88\,\text{€}$ |

## Drugače: Bolj natančno

**Why is $P = U \cdot I$?** The voltage across an appliance tells you how much electrical work is done in it for every $1\,\mathrm{As}$ of charge that passes through it: $U = \dfrac{A}{e}$. From this the work is $A = U \cdot e$. From the lesson on current you know that the charge is $e = I \cdot t$. Substitute:

$$A = U \cdot I \cdot t$$

Power is work divided by time:

$$P = \frac{A}{t} = U \cdot I$$

The units agree: $1\,\mathrm{V} = 1\,\mathrm{J/As}$ and $1\,\mathrm{A} = 1\,\mathrm{As/s}$, so $1\,\mathrm{V} \cdot 1\,\mathrm{A} = 1\,\mathrm{J/s} = 1\,\mathrm{W}$.

**Where does the work go?** In a heater and a kettle all of the electrical work is converted into heat, so $Q = A = P \cdot t$. This is the same relation $Q = P \cdot t$ that you used to calculate heating. In a bulb part of the work is converted into light and the rest into heat. A halogen bulb converts most of the work into heat, which is why it is hot. An LED bulb has a much higher efficiency: it converts a larger share of the work into light than a halogen bulb. That is why it needs only $6\,\mathrm{W}$ instead of $42\,\mathrm{W}$ for the same light.

## Preveri se

? Three of these units measure the same quantity. Which one does not belong?
- $\mathrm{J}$
~ The joule is a unit of work, or energy, just like $\mathrm{kWh}$ and $\mathrm{Ws}$.
- $\mathrm{kWh}$
~ Despite the word “kilowatt”, the kilowatt-hour is a unit of work: power multiplied by time.
+ $\mathrm{kW}$
- $\mathrm{Ws}$
~ The watt-second is power multiplied by time and is equal to $1\,\mathrm{J}$. It is a unit of work.
> $\mathrm{J}$, $\mathrm{Ws}$ and $\mathrm{kWh}$ are units of work (energy). $\mathrm{kW}$ is a unit of power: it tells you how quickly energy is being converted.

? An oven with a power of $2\,\mathrm{kW}$ runs for $45\,\text{min}$. How much electrical work does it do?
- $90\,\mathrm{kWh}$
~ Here the minutes have been put in as hours. Convert first: $45\,\text{min} = \dfrac{45}{60}\,\mathrm{h}$.
- $0.9\,\mathrm{kWh}$
~ Here $45\,\text{min}$ has been written as $0.45\,\mathrm{h}$. An hour has $60$ minutes, not $100$.
+ $1.5\,\mathrm{kWh}$
- $0.75\,\mathrm{kWh}$
~ That is only the time in hours. You still have to multiply it by the power.
> $45\,\text{min} = 0.75\,\mathrm{h}$, so $A = 2\,\mathrm{kW} \cdot 0.75\,\mathrm{h} = 1.5\,\mathrm{kWh}$.

? A heater on the same setting runs for $2\,\mathrm{h}$ instead of $1\,\mathrm{h}$. What is the consequence?
- The power doubles, the work stays the same.
~ Power does not contain time: the heater converts the same amount of energy every second. A longer time changes the work.
+ The power stays the same, the work and the cost double.
- The power and the work double.
~ The work does double, but the power does not. The heater does not work “harder”, only for longer.
- The work stays the same because the power is the same.
~ Work is $A = P \cdot t$. At the same power, twice the time means twice the work.
> The power depends on the voltage and the current, which have not changed. The work $A = P \cdot t$ is proportional to time, so it doubles, and the cost doubles with it.

? Tim is calculating how much $20\,\text{min}$ of boiling with a $1500\,\mathrm{W}$ kettle costs at a price of $0.20\,\text{€}/\mathrm{kWh}$. (1) $P = 1.5\,\mathrm{kW}$; (2) $t = 0.2\,\mathrm{h}$; (3) $A = 1.5 \cdot 0.2 = 0.3\,\mathrm{kWh}$; (4) cost $0.3 \cdot 0.20 = 0.06\,\text{€}$. Which step is wrong?
- step (1)
~ The conversion is correct: $1500\,\mathrm{W} : 1000 = 1.5\,\mathrm{kW}$.
+ step (2)
- step (3)
~ The multiplication is done correctly. It is the time Tim put in that is wrong.
- none, the calculation is correct
~ $20\,\text{min}$ is not $0.2\,\mathrm{h}$, since an hour has $60$ minutes.
> $20\,\text{min} = \dfrac{20}{60}\,\mathrm{h} \approx 0.33\,\mathrm{h}$. The correct work is $A = 1.5\,\mathrm{kW} \cdot \dfrac{1}{3}\,\mathrm{h} = 0.5\,\mathrm{kWh}$ and the cost is $0.10\,\text{€}$.

? Your computer has a power of $200\,\mathrm{W}$ and you use it for $3\,\mathrm{h}$ a day. How much does one month ($30$ days) cost at a price of $0.20\,\text{€}/\mathrm{kWh}$?
- $3600\,\text{€}$
~ The power was left in watts. $200\,\mathrm{W} \cdot 3\,\mathrm{h}$ is $600\,\mathrm{Wh}$, which is $0.6\,\mathrm{kWh}$, not $600\,\mathrm{kWh}$.
- $0.12\,\text{€}$
~ That is the cost of one day. You still have to multiply it by $30$ days.
- $18\,\text{€}$
~ $18\,\mathrm{kWh}$ is the consumption, not the cost. You still have to multiply it by the price.
+ $3.60\,\text{€}$
> $0.2\,\mathrm{kW} \cdot 3\,\mathrm{h} = 0.6\,\mathrm{kWh}$ per day, in $30$ days $18\,\mathrm{kWh}$, which costs $18 \cdot 0.20\,\text{€} = 3.60\,\text{€}$.

:::simboli
P | electric power | P = U \cdot I | W | also in kW
U | voltage | | V
I | electric current | I = \dfrac{P}{U} | A
A | electrical work | A = P \cdot t | J | in kWh on the electricity bill
t | running time of the appliance | | s | in h for use at home
P_1 | power of the halogen bulb | | W
P_2 | power of the LED bulb | | W
n | number of days after which the LED bulb pays for itself | | –
e | charge | e = I \cdot t | As
:::
