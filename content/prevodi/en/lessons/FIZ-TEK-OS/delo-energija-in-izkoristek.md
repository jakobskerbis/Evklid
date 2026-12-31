---
izvirnik: 6e8ae664e7bc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a shelf in a shop there are two light bulbs that shine equally brightly. The traditional one says $60\,\mathrm{W}$, the LED only $9\,\mathrm{W}$. The LED is more expensive, yet it is still worth it. Why?

Because no device makes use of all the energy you pay for. A device takes in energy in one form and converts it into others. Only part of it is **useful**; most of the rest turns into heat that we did not want. A car uses only about a quarter of the energy of its fuel for the driving itself: of the €$100$ you leave at the petrol station, about €$75$ goes into heat. Once you can calculate this part, you know how much you pay for nothing, and you can solve most competition problems about energy.

## Razlaga

**First the picture.** What happens to the energy in one second in each of the bulbs from the shelf?

:::risba stolpci
opis: Bar chart of the energy in one second. The traditional bulb receives 60 J and gives out 3 J of light. The LED receives 9 J and also gives out 3 J of light.
os: energy in 1 s (J)
stolpec: traditional receives | 60
stolpec: traditional light | 3
stolpec: LED receives | 9
stolpec: LED light | 3
korak: 10
:::

Both give the same amount of light, but the traditional one receives almost seven times as much energy from the mains to do so. The table shows where the difference goes:

| bulb | receives in 1 s | light | heat |
|---|---|---|---|
| traditional | $60\,\mathrm{J}$ | $3\,\mathrm{J}$ | $57\,\mathrm{J}$ |
| LED | $9\,\mathrm{J}$ | $3\,\mathrm{J}$ | $6\,\mathrm{J}$ |

The energy that a device receives is the **input energy**. The part that does what we bought the device for is the **useful energy** (here light). The rest is **losses**. The energy is not destroyed: in each row the sum of the light and the heat is equal to the energy received. It is only converted into a form that we did not want.

The **efficiency** tells you what fraction of the input energy is useful. For the traditional bulb this is $3$ out of $60$, so $5\,\%$. For the LED it is $3$ out of $9$, about $33\,\%$.

:::premisli
A salesman claims that a new lamp has an efficiency of $120\,\%$. Why can this not be true?
---
An efficiency above $100\,\%$ would mean that the device gives out more energy than it receives. But energy does not come from nothing, it can only be converted. The useful energy is always only part of the input energy, so the efficiency is always less than $100\,\%$.
:::

**Power: energy per second.** The label $60\,\mathrm{W}$ does not tell you how much energy the bulb uses, but how fast it takes it in. One watt means one joule every second. How much energy passes through the bulb depends on how long it is on:

| time | energy at $60\,\mathrm{W}$ |
|---|---|
| $1\,\mathrm{s}$ | $60\,\mathrm{J}$ |
| $1\,\mathrm{min}$ | $3600\,\mathrm{J}$ |
| $1\,\mathrm{h}$ | $216\,000\,\mathrm{J}$ |

The number of joules soon gets large, so the electricity company calculates in **kilowatt-hours**. A kilowatt-hour is the energy that a device with a power of $1000\,\mathrm{W}$ uses in one hour: $1\,\mathrm{kWh} = 1000\,\mathrm{W} \cdot 3600\,\mathrm{s} = 3\,600\,000\,\mathrm{J}$. The bill shows the price per kilowatt-hour, and the box of the device shows the power.

**A chain of conversions.** Energy often passes through several devices one after another. A coal-fired power station converts about $40\,\%$ of the energy of the fuel into electrical energy, the power line delivers $90\,\%$ of that to the house, and the motor of a vacuum cleaner converts $80\,\%$ of that into motion. Let's follow $100\,\mathrm{J}$ of the energy of the coal:

| step | efficiency | left of $100\,\mathrm{J}$ |
|---|---|---|
| power station | $40\,\%$ | $40\,\mathrm{J}$ |
| power line | $90\,\%$ | $36\,\mathrm{J}$ |
| motor | $80\,\%$ | ? |

:::premisli
Before you calculate the last row: will the overall efficiency be close to the mean of the efficiencies ($70\,\%$), or even below the efficiency of the worst link ($40\,\%$)? How many joules end up as motion?
---
Below the worst link. Each next link takes a part of what was left, so the efficiencies are multiplied: $0.4 \cdot 0.9 \cdot 0.8 = 0.288$, which is $28.8\,\%$. Of $100\,\mathrm{J}$ from the coal, $28.8\,\mathrm{J}$ ends up as motion.
:::

**Work: how energy gets into an object.** When a force moves an object in its own direction, it does **work**. When you push a shopping trolley with a force of $20\,\mathrm{N}$ over a distance of $10\,\mathrm{m}$, you do $200\,\mathrm{J}$ of work.

The work done changes the energy of the object. When you lift a shopping bag onto a higher shelf, you do work against its weight and the bag gains **potential energy**. When an object is moving, it has **kinetic energy**, which increases with the square of the speed. On a scooter ramp, the potential energy at the top is converted into kinetic energy at the bottom, and part of it into heat because of friction.

In the simulation below (Efficiency of a device), set the load to $500\,\mathrm{kg}$, the height to $12\,\mathrm{m}$ and the power of the motor to $5000\,\mathrm{W}$. First set the efficiency to $80\,\%$, then to $40\,\%$. Notice that at half the efficiency raising the load takes twice as long: the motor takes in the same power, but there is only half as much useful power.

**Only now the symbols.** We write everything we have described with formulas. Work is force times distance, and the potential and kinetic energy are:

$$A = F \cdot s$$

$$W_p = m g h$$

$$W_k = \frac{m v^2}{2}$$

Power is the energy or work in the time $t$; in uniform motion it is also force times speed, because $\dfrac{F \cdot s}{t} = F \cdot v$:

$$P = \frac{W}{t}$$

$$P = F \cdot v$$

The efficiency $\eta$ (the Greek letter eta) is the ratio of the useful to the input energy or power:

$$\eta = \frac{W_\mathrm{useful}}{W_\mathrm{in}} = \frac{P_\mathrm{useful}}{P_\mathrm{in}}$$

For a chain of devices: $\eta = \eta_1 \cdot \eta_2 \cdot \eta_3$.

## Rešeni primeri

### Example 1: what a cup of tea costs

An electric kettle with a power of $2000\,\mathrm{W}$ heats water for $3$ minutes. How much energy does it receive from the mains, and how much does this cost at a price of €$0.20$ per kilowatt-hour?

**Podatki:** $P = 2000\,\mathrm{W}$, $t = 3\,\mathrm{min} = 180\,\mathrm{s}$, price $0.20\,\text{€/kWh}$
**Iščemo:** the energy $W$ and the cost

:::formula
$W = P \cdot t$; $1\,\mathrm{kWh} = 3\,600\,000\,\mathrm{J}$
:::

**Rešitev:**

1. Energy: $W = 2000 \cdot 180 = 360\,000\,\mathrm{J}$.
2. In kilowatt-hours, because the price is per kWh: $\dfrac{360\,000}{3\,600\,000} = 0.1\,\mathrm{kWh}$.
3. Cost: $0.1 \cdot 0.20 = 0.02$ euros.
4. Answer: the kettle receives $360\,\mathrm{kJ}$, or $0.1\,\mathrm{kWh}$, which costs $2$ cents.

### Example 2: a lift in a shopping centre

A goods lift raises $500\,\mathrm{kg}$ of goods by $12\,\mathrm{m}$ in $20\,\mathrm{s}$. All this time the motor receives a power of $5\,\mathrm{kW}$ from the mains. What is the efficiency of the lift ($g = 10\,\mathrm{N/kg}$)?

**Podatki:** $m = 500\,\mathrm{kg}$, $h = 12\,\mathrm{m}$, $t = 20\,\mathrm{s}$, $P_\mathrm{in} = 5\,\mathrm{kW} = 5000\,\mathrm{W}$, $g = 10\,\mathrm{N/kg}$
**Iščemo:** the efficiency $\eta$

:::formula
$P_\mathrm{useful} = \dfrac{m g h}{t}$, then $\eta = \dfrac{P_\mathrm{useful}}{P_\mathrm{in}}$
:::

**Rešitev:**

1. The useful work is the lifting of the goods: $A = 500 \cdot 10 \cdot 12 = 60\,000\,\mathrm{J}$.
2. The useful power, because the work is done in $20\,\mathrm{s}$: $P_\mathrm{useful} = \dfrac{60\,000}{20} = 3000\,\mathrm{W}$.
3. Efficiency: $\eta = \dfrac{3000}{5000} = 0.6$.
4. Answer: the efficiency of the lift is $60\,\%$; $2000\,\mathrm{W}$ is lost as heat in the motor, the steel cables and the guide rails.

### Example 3: is an LED worth it?

A traditional bulb with a power of $60\,\mathrm{W}$ has an efficiency of $5\,\%$. An LED with an efficiency of $30\,\%$ gives the same amount of light. What is the power of the LED? How many euros a year do you save by changing the bulb if it is on for $4$ hours a day and a kilowatt-hour costs €$0.20$?

**Podatki:** $P_1 = 60\,\mathrm{W}$; $\eta_1 = 0.05$; $\eta_2 = 0.30$; $4\,\mathrm{h}$ a day; $365$ days; price $0.20\,\text{€/kWh}$
**Iščemo:** the power of the LED $P_2$ and the yearly saving

:::formula
The same amount of light: $\eta_1 P_1 = \eta_2 P_2$; energy $W = P \cdot t$
:::

**Rešitev:**

1. The power of the light of the traditional bulb: $0.05 \cdot 60 = 3\,\mathrm{W}$.
2. The LED must give the same amount of light, so $P_2 = \dfrac{3}{0.30} = 10\,\mathrm{W}$.
3. The difference in power is $60 - 10 = 50\,\mathrm{W}$. In a year the bulb is on for $4 \cdot 365 = 1460\,\mathrm{h}$.
4. Energy saved: $50 \cdot 1460 = 73\,000\,\mathrm{Wh}$, which is $73\,\mathrm{kWh}$.
5. Saving: $73 \cdot 0.20 = 14.6$ euros.
6. Answer: the LED has a power of $10\,\mathrm{W}$; by changing the bulb you save €$14.60$ a year.

### Example 4: now you (a scooter on a ramp)

A child with a scooter, together $50\,\mathrm{kg}$, rolls down from rest from the top of a ramp $2\,\mathrm{m}$ high. Because of friction, $20\,\%$ of the energy is converted into heat. What is the speed at the bottom ($g = 10\,\mathrm{N/kg}$)?

**Podatki:** $m = 50\,\mathrm{kg}$, $h = 2\,\mathrm{m}$, losses $20\,\%$, $g = 10\,\mathrm{N/kg}$
**Iščemo:** the speed $v$ at the bottom

:::formula
$W_k = 0.8 \cdot m g h$ and $W_k = \dfrac{m v^2}{2}$
:::

**Rešitev:**

1. Potential energy at the top: $W_p = 50 \cdot 10 \cdot 2 = 1000\,\mathrm{J}$.
2. $80\,\%$ is converted into kinetic energy: $W_k = 0.8 \cdot 1000 = 800\,\mathrm{J}$.
3. From $W_k = \dfrac{m v^2}{2}$ calculate the speed yourself.

:::premisli
What is the speed at the bottom?
---
$v^2 = \dfrac{2 \cdot 800}{50} = 32\,\mathrm{m^2/s^2}$, so $v \approx 5.7\,\mathrm{m/s}$. Without friction it would be $v = \sqrt{40} \approx 6.3\,\mathrm{m/s}$.
:::

## Pogoste napake

- **“The kettle uses $2000\,\mathrm{W}$.”** The watt is a unit of power, not of energy. Anyone who confuses power and energy thinks that a more powerful device always costs more. The bill depends on the power and the time: $W = P \cdot t$. Correction: always calculate the energy using the time.
- **Efficiency upside down.** If you divide the input by the useful energy, you get a number above $1$, for example $133\,\%$. The efficiency is always useful divided by input and is less than $100\,\%$; a larger result is a warning that the division is upside down.
- **Adding or averaging efficiencies.** For the chain $40\,\%$, $90\,\%$, $80\,\%$ the mean $70\,\%$ is not correct. Each link gets only what was left by the previous one, so the efficiencies are multiplied.
- **“A more powerful motor uses more energy for the same lift.”** At the same efficiency, a weaker and a more powerful motor do the same work and receive the same energy; the more powerful one is only faster. Power tells you how fast, work tells you how much.
- **$1\,\mathrm{kWh} = 1000\,\mathrm{J}$.** Kilo means $1000$ watts, and the hour means another $3600$ seconds. Correction: $1\,\mathrm{kWh} = 3\,600\,000\,\mathrm{J}$.

## Povzetek

- A device receives the input energy; only part of it is useful, the rest is losses, mostly heat. Energy is not destroyed.
- Efficiency: $\eta = \dfrac{W_\mathrm{useful}}{W_\mathrm{in}} = \dfrac{P_\mathrm{useful}}{P_\mathrm{in}}$, always below $100\,\%$.
- Power is energy per second: $P = \dfrac{W}{t}$, in uniform motion $P = F \cdot v$; a watt is a joule per second.
- Work $A = F \cdot s$; lifting gives potential energy $m g h$, motion gives kinetic energy $\dfrac{m v^2}{2}$.
- $1\,\mathrm{kWh} = 3.6\,\mathrm{MJ}$; cost = energy in kWh times the price per kWh.
- For a chain of devices the efficiencies are multiplied.
- Strategy: first write down what is input and what is useful, both in the same units, and only then divide.

## Drugače: Z analogijo

Think of a currency exchange office. You hand over €$100$ (input energy), you get foreign currency worth €$95$ (useful energy), and the office keeps €$5$ as its commission (losses). The “efficiency” of the exchange office is $95\,\%$. The money has not disappeared, you just do not have it any more.

If you exchange money several times in a row, each office takes its commission from what you had left. That is why the fractions are multiplied, exactly as in a chain of devices.

In this picture, power is how fast you spend: how many euros per hour flow away. Someone who spends slowly but for a long time can use up more than someone who spends fast, but only for a short time.

## Drugače: Iz vsakdanjega življenja

- The **energy label** on a fridge gives the consumption in kWh per year. This lets you compare the costs, not just the power.
- A **phone charger** is warm while charging: this heat is the losses, which you pay for but the phone does not get.
- A **cyclist** turns about a quarter of the energy of food into work on the pedals; the body gives out the rest as heat. That is why cyclists get so hot riding uphill.
- A **petrol car** has an efficiency of about $25\,\%$, an electric motor more than $80\,\%$. That is why the energy per kilometre is cheaper in an electric car, even though you pay for the electricity.

## Preveri se

? The box of a vacuum cleaner says $1500\,\mathrm{W}$. What does this figure tell you?
- In one hour the vacuum cleaner uses $1500\,\mathrm{J}$.
~ The watt is not energy per hour. $1500\,\mathrm{W}$ means $1500\,\mathrm{J}$ every second, so $1.5\,\mathrm{kWh}$ in an hour.
+ Every second the vacuum cleaner receives $1500\,\mathrm{J}$ of energy from the mains.
- Every second the vacuum cleaner does $1500\,\mathrm{J}$ of useful work.
~ The label on the box is the input power. The useful power is smaller, because a vacuum cleaner has losses too.
> Power is energy per second; the power on the label is the power that the device receives from the mains.

? The bar chart shows the energy of an e-scooter in one minute. What is its efficiency in per cent?
:::risba stolpci
opis: Bar chart of the energy of an e-scooter in one minute: electrical energy received 18 kJ, useful work 13.5 kJ, heat 4.5 kJ.
os: energy in 1 min (kJ)
stolpec: received | 18
stolpec: useful work | 13,5
stolpec: heat | 4,5
korak: 2
:::
= 75 % | 0.5
~ 133 | The division is upside down: you divided the energy received by the useful energy. The efficiency cannot be above $100\,\%$.
~ 25 | This is the fraction of the losses (heat), not of the useful work.
> $\eta = \dfrac{13.5\,\mathrm{kJ}}{18\,\mathrm{kJ}} = 0.75 = 75\,\%$.

? Put the devices in order from the smallest to the largest amount of electrical energy used.
1. phone charger, $10\,\mathrm{W}$, $2$ hours
2. LED lamp, $9\,\mathrm{W}$, $5$ hours
3. kettle, $2000\,\mathrm{W}$, $3$ minutes
4. vacuum cleaner, $1500\,\mathrm{W}$, $6$ minutes
> The energies are $20$, $45$, $100$ and $150\,\mathrm{Wh}$. By power the order would be different: energy is power times time.

? A solar cell converts $20\,\%$ of the energy of light into electrical energy, a battery gives back $90\,\%$ of the stored energy, and the motor of a toy converts $75\,\%$ of the electrical energy into motion. What is the overall efficiency in per cent?
= 13.5 % | 0.1
~ 61.7 | This is the mean of the efficiencies. Each link gets only what is left by the previous one, so you multiply them.
~ 185 | We do not add efficiencies; a sum above $100\,\%$ is impossible.
> $\eta = 0.2 \cdot 0.9 \cdot 0.75 = 0.135 = 13.5\,\%$.

? We replace the motor of a lift with one that is twice as powerful and has the same efficiency. What happens when it raises the same load to the same height?
- It receives twice as much energy.
~ The work needed to raise the load is the same, and so is the efficiency, so the input energy is the same too. The more powerful motor only receives it faster.
+ Raising the load takes half the time, and the energy received is the same.
- It does twice as much work.
~ The work is $m g h$ and depends only on the load and the height, not on the motor.
> For the same work and efficiency the input energy is the same; twice the power means half the time.

:::simboli
A | work | A = F \cdot s | J
F | force | | N
s | distance in the direction of the force | | m
W_p | potential energy | W_p = m g h | J
W_k | kinetic energy | W_k = \frac{m v^2}{2} | J
m | mass | | kg
g | acceleration due to gravity | | N/kg | in competitions $10\,\mathrm{N/kg}$
h | height | | m
v | speed | | m/s
P | power | P = \frac{W}{t} | W | $1\,\mathrm{W} = 1\,\mathrm{J/s}$
W | energy | W = P \cdot t | J | also in kWh
t | time | | s
\eta | efficiency | \eta = \frac{W_\mathrm{useful}}{W_\mathrm{in}} | – | less than $1$, or $100\,\%$
W_\mathrm{useful} | useful energy | | J
W_\mathrm{in} | input energy | | J
P_\mathrm{useful} | useful power | P_\mathrm{useful} = \eta P_\mathrm{in} | W
P_\mathrm{in} | input power (power received) | | W
\eta_1, \eta_2, \eta_3 | efficiencies of successive devices or of the bulbs | | –
P_1, P_2 | power of the traditional bulb and of the LED | | W
:::

<<RACUN
vrednost: 0.05*60 | 3
vrednost: 60-3 | 57
vrednost: 3/9 | 0.33
vrednost: 60*3600 | 216000
vrednost: 1000*3600 | 3600000
vrednost: 0.4*0.9*0.8 | 0.288
vrednost: 20*10 | 200
vrednost: 500*10*12/(0.8*5000) | 15
vrednost: 500*10*12/(0.4*5000) | 30
vrednost: 2000*180 | 360000
vrednost: 360000/3600000 | 0.1
vrednost: 0.1*0.2 | 0.02
vrednost: 500*10*12 | 60000
vrednost: 60000/20 | 3000
vrednost: 3000/5000 | 0.6
vrednost: 3/0.3 | 10
vrednost: (60-10)*4*365 | 73000
vrednost: 73*0.2 | 14.6
vrednost: 50*10*2 | 1000
vrednost: sqrt(2*800/50) | 5.7
vrednost: sqrt(2*10*2) | 6.3
vrednost: 10*2+0 | 20
vrednost: 2000*3/60 | 100
vrednost: 1500*6/60 | 150
vrednost: 13.5/18 | 0.75
vrednost: 0.2*0.9*0.75 | 0.135
vrednost: 0.8*1000 | 800
vrednost: 4*365 | 1460
vrednost: 5000-3000 | 2000
vrednost: 9*5 | 45
vrednost: 0.9*40 | 36
>>
