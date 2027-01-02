---
izvirnik: c35b04bd3214
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Luka injured his knee playing basketball. After six weeks of exercises, his physiotherapist Ana tests him on the stairs: Luka has to run up to the first floor, $3\,\text{m}$ higher, as fast as he can. Before the injury he could do it in $2.5\,\text{s}$, today he needs $4\,\text{s}$.

Ana has to record in his file how much weaker Luka still is. Work alone does not help here: in both cases Luka lifts the same body to the same height, so the work is the same. The difference is in *how quickly* he does the work. This is what **power** tells us. A second quantity, **efficiency**, tells us what fraction of the energy used goes into useful work. With these two we describe the body in training, the heart, lifts and every device with a label in watts.

## Razlaga

**1. Luka's case first.** Luka has a mass of $50\,\text{kg}$. Running up the stairs, he lifts his body by $h = 3\,\text{m}$, so he does work $A = m g h = 50 \cdot 10 \cdot 3 = 1500\,\text{J}$ (with $g = 10\,\frac{\text{N}}{\text{kg}}$). Let us divide the work into seconds:

| | $A$ | $t$ | in $1\,\text{s}$ |
|---|---|---|---|
| before | $1500\,\text{J}$ | $2.5\,\text{s}$ | $600\,\text{J}$ |
| today | $1500\,\text{J}$ | $4\,\text{s}$ | $375\,\text{J}$ |

Column $A$ shows the work, column $t$ the time, and the last column the work done in one second.

The work is the same, but the work done in one second is not. Today, in every second Luka does only $\frac{375}{600} = 0.625 = 62.5\,\%$ of the work he did before the injury.

**2. Generalising: power.** The last column of the table is **power** $P$: the work done in one second.

$$P = \frac{A}{t}$$

Here $A$ is the work done and $t$ is the time in which it was done. Power tells us *how quickly* work is being done, not how much of it there is.

**3. The unit.** The unit of power is the **watt** ($\mathrm{W}$):

$$1\,\mathrm{W} = 1\,\frac{\mathrm{J}}{\mathrm{s}}$$

Before the injury Luka had a power of $600\,\mathrm{W}$, today $375\,\mathrm{W}$. Larger units: $1\,\mathrm{kW} = 1000\,\mathrm{W}$ and $1\,\mathrm{MW} = 1\,000\,000\,\mathrm{W}$. The time must be in seconds, otherwise the result is not in watts.

**4. Two more forms.** From $P = \dfrac{A}{t}$ it follows that $A = P \cdot t$ (how much work we do with a known power in a given time) and $t = \dfrac{A}{P}$ (how much time we need). Because energy changes when work is done, power also tells us how much energy is converted in one second.

:::premisli
The following week Luka runs with a rucksack with a mass of $10\,\text{kg}$ and again needs $4\,\text{s}$. Is his power now greater than, less than or the same as without the rucksack?
---
Greater. He lifts $60\,\text{kg}$, so he does $A = 60 \cdot 10 \cdot 3 = 1800\,\text{J}$ of work in the same time. The power is $\frac{1800\,\text{J}}{4\,\text{s}} = 450\,\mathrm{W}$ instead of $375\,\mathrm{W}$.
:::

**5. Efficiency.** To do work, Luka's muscles use energy from food. Not all of it turns into work: most of it turns into heat, which is why he gets hot and sweats when he runs. The energy flow in muscles:

**energy from food $100\,\text{J}$ → muscles → useful work $20\,\text{J}$ + heat $80\,\text{J}$**

The fraction of the energy supplied that turns into useful work is the **efficiency** $\eta$ (the Greek letter eta):

$$\eta = \frac{A_\text{useful}}{A_\text{input}}$$

For muscles $\eta = \frac{20}{100} = 0.2 = 20\,\%$; measured values are roughly from $20\,\%$ to $25\,\%$. Efficiency has no unit, because we divide one energy by another. We write it as a decimal number or as a percentage.

**6. Efficiency never exceeds 1.** There cannot be more useful work than the energy supplied, because energy does not come from nothing. In real devices part of the energy is always converted into heat (friction, heating of wires), so $\eta$ is less than $1$ (less than $100\,\%$). The same ratio holds for powers: $\eta = \dfrac{P_\text{useful}}{P_\text{input}}$.

:::premisli
Why does your body warm up more when you run quickly up the stairs than when you walk slowly, even though you lift the same body to the same height?
---
The work is the same, but you do it in a shorter time, so the power is greater. At an efficiency of about $20\,\%$, four times as much energy turns into heat as the work done. At a greater power, more heat is therefore produced every second than the body can give off to the surroundings as it goes.
:::

In the simulation below (“Power and efficiency of a lift”), leave the mass, height and motor power unchanged and reduce the efficiency from $60\,\%$ to $30\,\%$. Press “Lift” and watch: the useful work stays the same, the red band of losses widens and the lift takes twice as long.

## Rešeni primeri

### Example 1: the power of the heart

In one beat the heart does about $1\,\text{J}$ of work as it pushes blood into the blood vessels. At rest it beats $72$ times a minute. What is the average power of the heart?

**Podatki:** work in one beat $1\,\text{J}$, $72$ beats, $t = 1\,\text{min}$
**Iščemo:** the average power $P$

:::formula
$P = \dfrac{A}{t}$
:::

**Rešitev:**

1. Work in one minute: $A = 72 \cdot 1\,\text{J} = 72\,\text{J}$.
2. Time in seconds, because a watt is a joule per second: $t = 60\,\text{s}$.
3. $P = \dfrac{72\,\text{J}}{60\,\text{s}} = 1.2\,\mathrm{W}$.
4. Answer: the average power of the heart is about $1.2\,\mathrm{W}$, less than the power of the LED bulb in a desk lamp.

### Example 2: a stress test

In a stress test on an ergometer (an exercise bike that measures power), the cardiologist asks Mrs Marija to pedal for $3\,\text{min}$ at a constant power of $150\,\mathrm{W}$. How much work does she do?

**Podatki:** $P = 150\,\mathrm{W}$, $t = 3\,\text{min}$
**Iščemo:** the work $A$

:::formula
$A = P \cdot t$ (time in seconds)
:::

**Rešitev:**

1. We are looking for work, so from $P = \dfrac{A}{t}$ we take the form $A = P \cdot t$.
2. Convert the time: $t = 3 \cdot 60\,\text{s} = 180\,\text{s}$.
3. $A = 150\,\mathrm{W} \cdot 180\,\text{s} = 27\,000\,\text{J}$.
4. Does it make sense? $150\,\text{J}$ in every second, and $180$ times as much in $180$ seconds.
5. Answer: Mrs Marija does $27\,000\,\text{J}$ ($27\,\text{kJ}$) of work.

### Example 3: how much energy the body uses

The muscles of Mrs Marija from Example 2 have an efficiency of $20\,\%$. How much energy from food does she use during the test to drive the bike? How much of this energy turns into heat?

**Podatki:** $A_\text{useful} = 27\,000\,\text{J}$, $\eta = 20\,\% = 0.2$
**Iščemo:** the energy supplied $A_\text{input}$ and the heat

:::formula
$\eta = \dfrac{A_\text{useful}}{A_\text{input}}$, so $A_\text{input} = \dfrac{A_\text{useful}}{\eta}$
:::

**Rešitev:**

1. We are looking for the denominator, so we rearrange the equation: $A_\text{input} = \dfrac{A_\text{useful}}{\eta}$.
2. $A_\text{input} = \dfrac{27\,000\,\text{J}}{0.2} = 135\,000\,\text{J}$.
3. Does it make sense? The energy supplied must be greater than the useful work, and $135\,000 > 27\,000$.
4. The heat is what remains: $135\,000\,\text{J} - 27\,000\,\text{J} = 108\,000\,\text{J}$.
5. Answer: the body uses $135\,\text{kJ}$ of energy from food, of which $108\,\text{kJ}$ turns into heat, which is why Mrs Marija sweats.

### Example 4: your turn

A hospital lift raises a bed with a patient ($300\,\text{kg}$ in total) by $12\,\text{m}$ in $20\,\text{s}$. The motor receives a power of $3\,\mathrm{kW}$ from the mains. What is the useful power and what is the efficiency of the motor? $g = 10\,\frac{\text{N}}{\text{kg}}$.

**Podatki:** $m = 300\,\text{kg}$, $h = 12\,\text{m}$, $t = 20\,\text{s}$, $P_\text{input} = 3\,\mathrm{kW}$, $g = 10\,\frac{\text{N}}{\text{kg}}$
**Iščemo:** the useful power $P_\text{useful}$ and the efficiency $\eta$

:::formula
$A = m g h$, $P_\text{useful} = \dfrac{A}{t}$, $\eta = \dfrac{P_\text{useful}}{P_\text{input}}$
:::

**Rešitev:**

1. The useful work is lifting: $A = 300 \cdot 10 \cdot 12 = 36\,000\,\text{J}$.
2. Useful power: $P_\text{useful} = \dfrac{36\,000\,\text{J}}{20\,\text{s}} = 1800\,\mathrm{W}$.
3. Convert $3\,\mathrm{kW}$ into watts and calculate the efficiency.

:::premisli
What is the efficiency of the motor?
---
$P_\text{input} = 3000\,\mathrm{W}$, so $\eta = \dfrac{1800\,\mathrm{W}}{3000\,\mathrm{W}} = 0.6 = 60\,\%$. The remaining $1200\,\mathrm{W}$ turns into heat.
:::

## Pogoste napake

- **The time is not in seconds.** Anyone who divides the work by $3$ (minutes) instead of by $180\,\text{s}$ gets the power in “joules per minute”, not in watts. $1\,\text{min} = 60\,\text{s}$, $1\,\text{h} = 3600\,\text{s}$.
- **“Faster means more work.”** Luka does the same work whether he runs quickly or slowly. A shorter time increases the power, not the work.
- **Confusing power and energy.** The watt is a unit of power, the joule a unit of work and energy. The kilowatt-hour ($\mathrm{kWh}$) on an electricity bill is energy: $1\,\mathrm{kWh} = 1000\,\mathrm{W} \cdot 3600\,\text{s} = 3\,600\,000\,\text{J}$.
- **Efficiency upside down.** We divide useful by input. An efficiency above $100\,\%$ is a sign that you have swapped the numerator and the denominator.
- **Mass instead of weight.** In lifting, the work is $m g h$. Anyone who forgets $g$ gets work and power ten times too small.

## Povzetek

- Power tells us how quickly work is being done: $P = \dfrac{A}{t}$; rearranged $A = P \cdot t$ and $t = \dfrac{A}{P}$.
- The unit is the watt: $1\,\mathrm{W} = 1\,\dfrac{\mathrm{J}}{\mathrm{s}}$; $1\,\mathrm{kW} = 1000\,\mathrm{W}$. Time is always in seconds.
- The same work in a shorter time means greater power.
- Efficiency: $\eta = \dfrac{A_\text{useful}}{A_\text{input}} = \dfrac{P_\text{useful}}{P_\text{input}}$, no unit; in real devices less than $1$ ($100\,\%$).
- Muscles have an efficiency of about $20\,\%$ to $25\,\%$, the rest of the energy turns into heat.

## Drugače: Z analogijo

Power is to work what speed is to distance:

| Motion | Work |
|---|---|
| distance travelled $s$ | work done $A$ |
| speed $v = \frac{s}{t}$ | power $P = \frac{A}{t}$ |
| $\frac{\text{m}}{\text{s}}$ | $\frac{\text{J}}{\text{s}} = \mathrm{W}$ |

A cyclist and a pedestrian can cover the same distance, but the cyclist is faster. In the same way, Luka before the injury and Luka today do the same work, but before the injury with greater power.

Think of efficiency as a watering can with a hole. You pour $10\,\text{L}$ of water into it (input), $6\,\text{L}$ reaches the flowers (useful), and the rest leaks out through the hole (heat). The efficiency of the watering can is $\frac{6}{10} = 60\,\%$. No more can reach the flowers than you pour in.

## Drugače: Bolj natančno

Since $1\,\text{J} = 1\,\text{N} \cdot \text{m}$, we have

$$1\,\mathrm{W} = 1\,\frac{\mathrm{J}}{\mathrm{s}} = 1\,\frac{\mathrm{N \cdot m}}{\mathrm{s}}.$$

If a constant force $F$ pulls a body in the direction of motion at a constant speed $v = \dfrac{s}{t}$, the power is

$$P = \frac{A}{t} = \frac{F \cdot s}{t} = F \cdot v.$$

That is why a car with the same engine power goes more slowly up a steep hill: a greater force leaves a lower speed.

The formula $P = \dfrac{A}{t}$ gives the **average power** in the time $t$. Luka's power during the run changes from step to step; $375\,\mathrm{W}$ is the average. An efficiency of $\eta = 1$ would mean a device without losses; there is no such device, so for real devices $0 < \eta < 1$.

## Preveri se

? Which unit is not a unit of power?
- $\mathrm{kW}$
~ A kilowatt is $1000$ watts, so it is a unit of power.
- $\frac{\mathrm{J}}{\mathrm{s}}$
~ A joule per second is exactly the definition of a watt.
+ $\mathrm{kWh}$
- $\mathrm{W}$
~ The watt is a unit of power.
> A kilowatt-hour is power multiplied by time, so it is energy: $1\,\mathrm{kWh} = 3\,600\,000\,\text{J}$.

? A hiker with a rucksack has a mass of $60\,\text{kg}$. In $1\,\text{h}$ they climb $600\,\text{m}$ higher. What is their average power in lifting? ($g = 10\,\frac{\text{N}}{\text{kg}}$)
- $6000\,\mathrm{W}$
~ You used the time in minutes ($60$). For watts it must be in seconds: $3600\,\text{s}$.
- $10\,\mathrm{W}$
~ You forgot $g$: the work is $m g h$, not $m h$.
+ $100\,\mathrm{W}$
- $0.01\,\mathrm{W}$
~ You divided the time by the work. Power is work divided by time.
> $A = 60 \cdot 10 \cdot 600 = 360\,000\,\text{J}$, $t = 3600\,\text{s}$, $P = \dfrac{360\,000\,\text{J}}{3600\,\text{s}} = 100\,\mathrm{W}$.

? Luka goes up to the same floor once slowly, and once running. What happens to the work and the power when he runs?
- The work is greater, the power the same.
~ The work depends on the weight and the height, not on the speed. The power changes.
+ The work is the same, the power is greater.
- The work and the power are the same.
~ The work is indeed the same, but in a shorter time, so the work done in one second is greater.
> He lifts his body to the same height, so $A = m g h$ is the same. The time is shorter, so $P = \dfrac{A}{t}$ is greater.

? On an ergometer Nina pedals for $2\,\text{min}$ at a power of $100\,\mathrm{W}$ and uses $60\,000\,\text{J}$ of energy from food. Nik calculates the efficiency: (1) $t = 2\,\text{min} = 120\,\text{s}$; (2) $A = 100\,\mathrm{W} \cdot 120\,\text{s} = 12\,000\,\text{J}$; (3) $\eta = \frac{60\,000\,\text{J}}{12\,000\,\text{J}} = 5 = 500\,\%$. Which step is wrong?
- step (1)
~ $2\,\text{min}$ is indeed $120\,\text{s}$; the conversion is correct.
- step (2)
~ $A = P \cdot t$ is the correct form and $100 \cdot 120 = 12\,000$.
+ step (3)
- none, the result is correct
~ An efficiency above $100\,\%$ is not possible: a body cannot do more work than the energy it receives.
> The useful work must be in the numerator and the energy supplied in the denominator: $\eta = \dfrac{12\,000\,\text{J}}{60\,000\,\text{J}} = 0.2 = 20\,\%$.

? Grandad has a mass of $80\,\text{kg}$. After heart surgery his doctor allows him an exertion of at most $80\,\mathrm{W}$. What is the least time he should take to climb stairs to a height of $3\,\text{m}$? ($g = 10\,\frac{\text{N}}{\text{kg}}$)
- $3\,\text{s}$
~ You calculated with mass instead of weight: the work is $m g h = 2400\,\text{J}$, not $240\,\text{J}$.
+ $30\,\text{s}$
- $0.03\,\text{s}$
~ You divided the power by the work. The time is $t = \dfrac{A}{P}$.
- $192\,000\,\text{s}$
~ You multiplied the work and the power. From $P = \dfrac{A}{t}$ it follows that $t = \dfrac{A}{P}$.
> $A = 80 \cdot 10 \cdot 3 = 2400\,\text{J}$, $t = \dfrac{A}{P} = \dfrac{2400\,\text{J}}{80\,\mathrm{W}} = 30\,\text{s}$. If he goes more slowly, his power is less than $80\,\mathrm{W}$.

:::simboli
P | power | P = \dfrac{A}{t} | W | at constant speed $P = F \cdot v$
A | work done | A = P \cdot t | J | in lifting $A = m g h$
t | time | | s
\eta | efficiency | \eta = \dfrac{A_\text{useful}}{A_\text{input}} | – | less than 1 in real devices
A_\text{useful} | useful work | | J
A_\text{input} | energy (work) supplied | A_\text{input} = \dfrac{A_\text{useful}}{\eta} | J
P_\text{useful} | useful power | P_\text{useful} = \dfrac{A}{t} | W
P_\text{input} | input power | | W
F | force in the direction of motion | | N
s | distance | | m
v | speed | v = \dfrac{s}{t} | m/s
m | mass | | kg
g | gravitational acceleration | | N/kg | approximately $10\,\mathrm{N/kg}$
h | height of the lift | | m
:::
