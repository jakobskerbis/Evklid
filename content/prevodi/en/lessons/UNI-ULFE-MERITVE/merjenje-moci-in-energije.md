---
izvirnik: 5b7320e74f63
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the end of the 19th century the first city companies began to sell electricity and ran into an unusual problem: how do you charge a customer for something you cannot see and cannot weigh? With his DC network Edison did weigh a substance after all. His meter was electrochemical: the current carried zinc between two electrodes, and every month an employee measured the change in mass. Since the voltage was constant, the mass of zinc was enough for the bill.

When networks switched to alternating current, this solution failed. In one half-period the current deposits zinc, in the other it returns it, so the change in mass is practically zero even though the lamps are alight. The companies needed a device that would *multiply* the current by the voltage at every moment and keep adding up the result. This is how the induction meter with its rotating disc came about, and it held its place on the walls of houses for more than a century.

Today we use the same measurement to find out how much electricity a heat pump consumes, how much a solar power plant delivers and how large the associated emissions are. To trust the number, you have to know what the instrument multiplies, where you connect it and when it misleads you.

## Razlaga

### Picture 1: power that pulsates

We connect to the grid a load in which the current lags behind the voltage by $\varphi = 60^\circ$. Let the product of the r.m.s. values $U$ and $I$ be $1000\,\mathrm{VA}$. At every moment we multiply the voltage by the current and plot the result:

:::risba graf
opis: Instantaneous power against time, from 0 to 20 milliseconds. The curve oscillates about a horizontal dashed line at 500 watts with an amplitude of 1000, that is from −500 to 1500 watts, and has two periods in 20 milliseconds. Part of the curve is below zero.
x: 0 .. 20 | 5 | t [ms]
y: -800 .. 1800 | 400 | p [W]
višina: 270
črta: 0; 500 -> 20; 500 | črtkano oranžna
f: 500 - 1000*cos(2*pi*x/10 - pi/3) | modra
napis: 9; 520 | mean 500 W | nad | oranžna
podnapis: Instantaneous power at a phase angle of 60 degrees
:::

The picture contains three things that determine all power measurement:

- the curve oscillates **twice as fast** as the voltage: in one period of $20\,\mathrm{ms}$ it has two peaks;
- for some of the time it is **negative**: the load is then returning energy to the grid;
- its **mean** ($500\,\mathrm{W}$) is half the product $UI = 1000\,\mathrm{VA}$.

A meter that simply multiplied the readings of a voltmeter and an ammeter would charge twice as much as it should here.

**Definition.** The **instantaneous power** is $p(t) = u(t)\,i(t)$. The **active power** $P$ is its mean over the period $T$:

$$P = \frac{1}{T}\int_0^T u(t)\,i(t)\,dt$$

The unit is the watt ($\mathrm{W}$). The **apparent power** is $S = UI$, where $U$ and $I$ are the r.m.s. values; the unit is the volt-ampere ($\mathrm{VA}$). The ratio $P/S$ is called the **power factor**.

**Derivation for sinusoidal quantities.** The voltage is $u = \sqrt{2}\,U\sin\omega t$ and the current $i = \sqrt{2}\,I\sin(\omega t - \varphi)$. A product of sines is half the difference of cosines (the cosine of the difference of the angles minus the cosine of their sum):

$$\begin{aligned}2\sin\omega t\,&\sin(\omega t - \varphi) \\ &= \cos\varphi - \cos(2\omega t - \varphi)\end{aligned}$$

So

$$p(t) = UI\cos\varphi - UI\cos(2\omega t - \varphi)$$

The second term oscillates at twice the frequency and has a mean of zero. What remains is

$$P = UI\cos\varphi$$

The **reactive power** $Q = UI\sin\varphi$ (unit $\mathrm{var}$) is the amplitude of that part of the instantaneous power which merely oscillates between source and load and has a mean of zero. For sinusoidal quantities $S^2 = P^2 + Q^2$ holds, and the power factor equals $\cos\varphi$.

### Picture 2: a table of samples

The rectifier that supplies a large network router in a data centre does not draw a sinusoidal current. The capacitor in it charges only near the peak of the voltage, so the current flows in short bursts. In one period a digital power meter reads eight pairs of samples:

| $k$ | $u_k$ [V] | $i_k$ [A] | $u_k i_k$ [W] |
|---|---|---|---|
| 1 | 124 | 0 | 0 |
| 2 | 300 | 2 | 600 |
| 3 | 300 | 2 | 600 |
| 4 | 124 | 0 | 0 |
| 5 | −124 | 0 | 0 |
| 6 | −300 | −2 | 600 |
| 7 | −300 | −2 | 600 |
| 8 | −124 | 0 | 0 |

The mean of the last column is $2400/8 = 300\,\mathrm{W}$. In general the meter calculates

$$P = \frac{1}{N}\sum_{k=1}^{N} u_k i_k$$

where the samples cover a **whole number of periods**. From the same samples it obtains the r.m.s. values $U = 229.5\,\mathrm{V}$ and $I = 1.414\,\mathrm{A}$. The apparent power is about $325\,\mathrm{VA}$ and the power factor $0.92$. And yet the current is not shifted at all: the power factor is spoilt by its **shape**. So the formula $P = UI\cos\varphi$ holds only for sinusoidal quantities, whereas the mean of the product always holds.

A narrow spike requires sufficiently fast sampling. Eight samples are enough for a table; a real meter takes hundreds of them per period.

### Picture 3: an instrument with four terminals

A **wattmeter** has two measuring parts. The **current circuit** has a low resistance and is connected in series with the load. The **voltage circuit** has a high resistance and is connected in parallel. One end of each circuit is marked with an asterisk.

:::risba skica
opis: Connection of a wattmeter in a single-phase circuit. From terminal L the upper conductor leads through the wattmeter's current circuit to the load, and the lower conductor N returns. The voltage circuit connects the upper conductor after the current circuit with the lower conductor. Asterisks mark the start of the current circuit on the grid side and the upper end of the voltage circuit.
območje: 0; 0 .. 9; 5
točka: 0,6; 4 | L | nad
točka: 0,6; 0,6 | N | nad
črta: 0,6; 4 -> 2; 4
pravokotnik: 2; 3,6 .. 3,8; 4,4 | modra
napis: 2,9; 4,45 | current circuit | nad | modra
napis: 1,75; 4,05 | * | nad | debelo
črta: 3,8; 4 -> 7,6; 4 -> 7,6; 3
pravokotnik: 7,2; 1,6 .. 8; 3
napis: 7,05; 2,3 | load | levo
črta: 7,6; 1,6 -> 7,6; 0,6 -> 0,6; 0,6
točka: 4,8; 4 | | nad
črta: 4,8; 4 -> 4,8; 3 | oranžna
pravokotnik: 4,4; 1,6 .. 5,2; 3 | oranžna
napis: 4,25; 2,3 | voltage circuit | levo | oranžna
napis: 5; 3,2 | * | desno | debelo
črta: 4,8; 1,6 -> 4,8; 0,6 | oranžna
točka: 4,8; 0,6 | | pod
podnapis: Current circuit in series, voltage circuit in parallel
:::

In an electrodynamic wattmeter the load current flows through the fixed coil, and a current proportional to the voltage through the moving coil. The torque is proportional to the product of the two, and the pointer is too slow to follow the pulsation, so it shows the mean. The wattmeter thus calculates the same as the table above.

The **wattmeter constant** tells us how many watts one division means. With the ranges $U_n$ and $I_n$ and a scale with $N_d$ divisions it is

$$k_W = \frac{U_n I_n}{N_d}$$

(if the instrument has a rated power factor less than $1$, we multiply the product by this as well). The power is the deflection times the constant: $P = k_W\,\alpha$.

Three rules follow from the picture:

- **You choose the ranges by $U$ and $I$, not by the power.** At a small $\cos\varphi$ the deflection is small even though the current circuit is already overloaded. So alongside the wattmeter you also connect an ammeter and a voltmeter.
- **Asterisks the right way round.** The asterisk of the current circuit faces the grid, and the asterisk of the voltage circuit is on the same conductor as the current circuit. If you reverse one of the circuits, the deflection changes sign.
- **The meter consumes power.** With the connection in the picture, the current of the voltage circuit also flows through the current circuit, so the instrument reads too high by $U^2/R_V$. If you connect the voltage circuit before the current circuit, it reads too high by $I^2 R_A$. Here $R_V$ is the resistance of the voltage circuit and $R_A$ the resistance of the current circuit. The correction is important at low powers, for example for the consumption of a device on standby.

:::premisli
To a wattmeter with ranges $300\,\mathrm{V}$ and $5\,\mathrm{A}$ you connect a coil with $\cos\varphi = 0.1$ that is at a voltage of $230\,\mathrm{V}$. The pointer shows barely a tenth of the scale. Estimate the current through the coil. May you switch to the $1\,\mathrm{A}$ current range to make the reading more accurate?
---
Look at the ammeter first. At $230\,\mathrm{V}$ and a tenth of the full-scale deflection ($150\,\mathrm{W}$) the current is $150/(230 \cdot 0.1) \approx 6.5\,\mathrm{A}$. The current circuit is already overloaded; on a lower range you would damage it. A small deflection does not mean a small current.
:::

### Picture 4: three phases, three doors

A three-phase system has the phase conductors L1, L2 and L3, and may also have a neutral conductor N. The voltage of a phase relative to N is the **phase voltage** $U_f$, and between two phases there is the **line voltage** $U_L$. In a balanced network $U_L = \sqrt{3}\,U_f$ (in the low-voltage network $230\,\mathrm{V}$ and $400\,\mathrm{V}$). The total power is the sum of the powers of all the phases. The table tells you how many wattmeters ($n_W$) you need for a given number of conductors:

| conductors, load | $n_W$ | power |
|---|---|---|
| 4, any | 3 | sum of three |
| 4, balanced | 1 | $3P_1$ |
| 3, any | 2 | sum of two |

A **balanced** load is one in which all the phase currents are equal in magnitude and equally shifted. Then for sinusoidal quantities $P = 3U_f I\cos\varphi$ holds, where $\varphi$ is the angle between the *phase* voltage and the current of the same phase, or

$$P = \sqrt{3}\,U_L I\cos\varphi$$

The last row of the table is surprising: three phases but only two wattmeters. The reason is a general one.

**Theorem (Blondel).** The power transmitted along $N$ conductors is measured with $N - 1$ wattmeters. Their current circuits are in $N - 1$ different conductors, and all their voltage circuits measure relative to the remaining conductor. The total power is the algebraic sum of the readings, regardless of the balance and the shape of the signals.

**Proof.** Let $v_k$ be the potentials of the conductors relative to an arbitrary reference point and $i_k$ the currents towards the load. The instantaneous power is $p = v_1 i_1 + \dots + v_N i_N$. By Kirchhoff's law $i_1 + \dots + i_N = 0$, since the load has only these $N$ terminals. So we may subtract $v_N(i_1 + \dots + i_N) = 0$ and get

$$\begin{aligned}p = {}&(v_1 - v_N)i_1 + \dots \\ &+ (v_{N-1} - v_N)i_{N-1}\end{aligned}$$

The term with $i_N$ has disappeared, because its voltage is $v_N - v_N = 0$. Each remaining term is a product averaged by one wattmeter. $\blacksquare$

### Picture 5: the Aron connection

In a system without N we connect the current circuits in L1 and L3, and both voltage circuits relative to L2. This is the **Aron connection**, or the two-wattmeter method.

:::risba skica
opis: The Aron connection. Three conductors L1, L2 and L3 lead from the left to a three-phase load on the right. Wattmeter W1 is in conductor L1, wattmeter W3 in conductor L3. From each a voltage circuit goes to conductor L2.
območje: 0; 0 .. 9; 6
točka: 0,6; 5 | L1 | nad
točka: 0,6; 3 | L2 | nad
točka: 0,6; 1 | L3 | nad
črta: 0,6; 5 -> 2,3; 5
črta: 3,7; 5 -> 6,8; 5
črta: 0,6; 3 -> 6,8; 3
črta: 0,6; 1 -> 2,3; 1
črta: 3,7; 1 -> 6,8; 1
krog: 3; 5 | 0,7 | modra
napis: 3; 5 | W1 | sredina | debelo
krog: 3; 1 | 0,7 | oranžna
napis: 3; 1 | W3 | sredina | debelo
črta: 3; 4,3 -> 3; 3 | modra
črta: 3; 1,7 -> 3; 3 | oranžna
točka: 3; 3 | | nad
napis: 3,15; 3,7 | u_12 | desno | modra
napis: 3,15; 2,3 | u_32 | desno | oranžna
pravokotnik: 6,8; 0,5 .. 8,6; 5,5
napis: 7,7; 3 | load | sredina
podnapis: Wattmeters in L1 and L3, the common point is L2
:::

What each wattmeter shows for a balanced load can be read from the phasor diagram. All three phase voltages are shifted by $120^\circ$ relative to each other, and the two currents lag behind their voltages by $\varphi$ ($20^\circ$ in the picture).

:::risba skica
opis: Phasor diagram. The phase voltage U₁ points vertically upwards, U₂ down to the right, U₃ down to the left. The line voltage U₁₂ leads U₁ by 30 degrees, U₃₂ points horizontally to the left and lags behind U₃ by 30 degrees. The current I₁ lags behind U₁ by 20 degrees, the current I₃ behind U₃ by 20 degrees. The angle between U₁₂ and I₁ is 50 degrees, between U₃₂ and I₃ 10 degrees.
območje: -4,2; -2 .. 3; 3,8
puščica: 0; 0 -> 0; 2 | | | modra
napis: 0; 2,1 | U_1 | nad | modra
puščica: 0; 0 -> 1,732; -1 | | | modra
napis: 1,8; -1,05 | U_2 | pod | modra
puščica: 0; 0 -> -1,732; -1 | | | modra
napis: -1,8; -1,05 | U_3 | pod | modra
puščica: 0; 0 -> -1,732; 3 | | | siva
napis: -1,8; 3 | U_12 | levo
puščica: 0; 0 -> -3,464; 0 | | | siva
napis: -3,3; 0,08 | U_32 | nad
puščica: 0; 0 -> 0,513; 1,41 | | | oranžna debelo
napis: 0,58; 1,45 | I_1 | desno | oranžna
puščica: 0; 0 -> -1,477; -0,26 | | | oranžna debelo
napis: -1,6; -0,3 | I_3 | levo | oranžna
podnapis: The angles 30° + φ and 30° − φ at φ = 20°
:::

The phasor $U_{12}$ **leads** $U_1$ by $30^\circ$, so the angle to $I_1$ is $\varphi + 30^\circ$. The phasor $U_{32}$ **lags** behind $U_3$ by $30^\circ$, so the angle to $I_3$ is $\varphi - 30^\circ$. The readings are

$$P_1 = U_L I\cos(\varphi + 30^\circ)$$

$$P_3 = U_L I\cos(\varphi - 30^\circ)$$

The sum gives $2\cos\varphi\cos 30^\circ = \sqrt{3}\cos\varphi$, so indeed

$$P_1 + P_3 = \sqrt{3}\,U_L I\cos\varphi$$

The difference $P_3 - P_1 = U_L I\sin\varphi$, on the other hand, contains the reactive power. For a **balanced** load, sinusoidal quantities and the phase sequence L1, L2, L3

$$Q = \sqrt{3}\,(P_3 - P_1)$$

This is how the readings change with the phase angle (in units of $U_L I$):

| $\varphi$ | $P_1$ | $P_3$ | note |
|---|---|---|---|
| $0^\circ$ | 0.866 | 0.866 | equal |
| $30^\circ$ | 0.5 | 1 | 1 : 2 |
| $60^\circ$ | 0 | 0.866 | one is zero |
| $90^\circ$ | −0.5 | 0.5 | sum zero |

For $\varphi > 60^\circ$ one reading is negative. This is not a fault: the sum is algebraic, so you subtract it.

In the sketch rotate the current from $0^\circ$ to $90^\circ$ and watch the angle between $U_{12}$ and $I_1$. When it reaches $90^\circ$, the first wattmeter shows zero and then goes below zero, while the sum remains the true power.

:::skica aronova-vezava/vatmetra
opis: Interactive sketch. On the phasor diagram the student rotates the currents and changes the phase angle, and beside it the pointers of both wattmeters move (400 V, 5 A). At the start the angle is 20 degrees and the readings are 1286 W and 1970 W. At 60 degrees the first wattmeter shows 0, at 70 degrees −347 W and the second 1532 W. The signed sum always equals the true power, 1185 W at 70 degrees.
:::

:::premisli
You use the Aron connection in a network where N is also connected and carries a current. Why is the sum of the two wattmeters in general no longer the true power?
---
A current flows along N, so $i_1 + i_2 + i_3 \neq 0$ and the proof fails. There are four conductors, so the theorem requires three wattmeters. If the load is balanced and the currents are sinusoidal, the current in N is zero and the sum happens to be correct again.
:::

### Picture 6: from power to energy

**Electrical work**, or energy, is the area under the power graph:

$$W = \int_0^{t} P(\tau)\,d\tau$$

At constant power this is $W = Pt$. The commercial unit is the kilowatt-hour: $1\,\mathrm{kWh} = 1000\,\mathrm{W} \cdot 3600\,\mathrm{s} = 3.6\,\mathrm{MJ}$.

An **electricity meter** is a wattmeter that keeps adding up. In the induction type the speed of the disc is proportional to the power, so the number of revolutions tells us the energy. The electronic type multiplies samples and flashes a light for each fixed portion of energy. The figure on its casing is the **meter constant** $c$, for example $1000\,\mathrm{imp/kWh}$. If you count $n$ pulses in the time $t$, then

$$W = \frac{n}{c}$$

$$P = \frac{n}{c\,t}$$

The time must be in hours if you want kilowatts. In this way every meter in a house becomes a wattmeter.

At large currents we connect **instrument transformers** in front of the instrument; they reduce the current or voltage in a known ratio. We multiply the reading of power or energy by the ratios:

$$P = k_U k_I P_m$$

The transformer also shifts the current very slightly. This shift is called the **phase angle error** $\delta$. The wattmeter therefore sees $\varphi - \delta$ instead of the angle $\varphi$, which matters most at a small power factor (the derivation is in exam task 3).

## Rešeni primeri

### Example 1: a heat pump on a single-phase supply (power engineering)

A wattmeter has the ranges $300\,\mathrm{V}$ and $5\,\mathrm{A}$ selected, and its scale has $150$ divisions. With a heat pump for domestic hot water it shows $84$ divisions, the voltmeter $230\,\mathrm{V}$ and the ammeter $4.60\,\mathrm{A}$. Calculate the active, apparent and reactive power and the power factor. What is the greatest permissible error of the reading if the accuracy class is $0.5$ (the error limit is $0.5\,\%$ of the full-scale deflection)?

**Podatki:** $U_n = 300\,\mathrm{V}$, $I_n = 5\,\mathrm{A}$, $N_d = 150$, $\alpha = 84$, $U = 230\,\mathrm{V}$, $I = 4.60\,\mathrm{A}$, class $0.5$
**Iščemo:** $P$, $S$, $Q$, $\cos\varphi$, limiting error $\Delta P$

:::formula
$P = k_W\,\alpha$, $\quad k_W = \dfrac{U_n I_n}{N_d}$, $\quad S = UI$, $\quad Q = \sqrt{S^2 - P^2}$
:::

**Rešitev:**

1. Constant: $k_W = 300 \cdot 5/150 = 10$ watts per division.
2. Active power: $P = 10 \cdot 84 = 840$ watts.
3. Apparent power: $S = 230 \cdot 4.60 = 1058$ volt-amperes.
4. Power factor: $\cos\varphi = 840/1058 \approx 0.794$.
5. Reactive power for sinusoidal quantities: $Q = \sqrt{1058^2 - 840^2} \approx 643$ vars.
6. Full-scale deflection means $1500\,\mathrm{W}$, so $\Delta P = 0.005 \cdot 1500 = 7.5$ watts, which is $7.5/840 \approx 0.0089$ of the reading.
7. Answer: $P = 840\,\mathrm{W}$, $S = 1058\,\mathrm{VA}$, $Q \approx 643\,\mathrm{var}$, $\cos\varphi \approx 0.79$. The limiting error is $7.5\,\mathrm{W}$ or $0.9\,\%$ of the measured value; at a smaller deflection it would be relatively larger.

### Example 2: a solar power plant and a meter with a light (environment)

On a meter of delivered energy with the constant $1000\,\mathrm{imp/kWh}$ you measure that $60.0\,\mathrm{s}$ pass from the first to the twenty-sixth flash, that is in $25$ intervals. What power does the solar power plant deliver? How much energy does it deliver in $6\,\mathrm{h}$ at this power, and what $\mathrm{CO_2}$ emissions does this save if we reckon with $0.25\,\mathrm{kg}$ per kilowatt-hour? By how much can the power be wrong if you measure the time to within $0.3\,\mathrm{s}$?

**Podatki:** $c = 1000\,\mathrm{imp/kWh}$, $n = 25$, $t = 60.0\,\mathrm{s}$, $\Delta t = 0.3\,\mathrm{s}$, duration $6\,\mathrm{h}$; $0.25\,\mathrm{kg/kWh}$
**Iščemo:** power $P$, energy $W$, mass of $\mathrm{CO_2}$ saved, relative error

:::formula
$P = \dfrac{n}{c\,t}$, $\quad W = Pt$
:::

**Rešitev:**

1. Energy during the measurement: $25/1000 = 0.025$ kilowatt-hours.
2. Time in hours: $60/3600 = 1/60$ of an hour.
3. Power: $P = 0.025 \cdot 60 = 1.5$ kilowatts.
4. Energy in six hours: $W = 1.5 \cdot 6 = 9$ kilowatt-hours, which is $9 \cdot 3.6 = 32.4$ megajoules.
5. Saving: $9 \cdot 0.25 = 2.25$ kilograms.
6. $P$ is inversely proportional to the time, so its relative error is the same as that of the time: $0.3/60 = 0.005$.
7. Answer: the plant delivers $1.5\,\mathrm{kW}$ (to within $0.5\,\%$ because of the time measurement); in six hours it delivers $9\,\mathrm{kWh}$ and saves $2.25\,\mathrm{kg}$ of $\mathrm{CO_2}$. We count the intervals between flashes, not the flashes: there is one more of these.

### Example 3: a pump at a wastewater treatment plant (control engineering, exam level)

A pump at a wastewater treatment plant is driven by a balanced three-phase motor on a $400\,\mathrm{V}$ supply without a neutral conductor. In the Aron connection (current circuits in L1 and L3) the first wattmeter shows $1.20\,\mathrm{kW}$ and the second $4.80\,\mathrm{kW}$. (a) Calculate $P$, $Q$, $\cos\varphi$ and the current. (b) What reactive power must the capacitors supply for the power factor to be $0.95$, and what will the current be? (c) To what fraction do the losses in the supply cable decrease? (d) What will the wattmeters then show?

**Podatki:** $U_L = 400\,\mathrm{V}$, $P_1 = 1.20\,\mathrm{kW}$, $P_3 = 4.80\,\mathrm{kW}$, balanced load, target $\cos\varphi' = 0.95$
**Iščemo:** $P$, $Q$, $\cos\varphi$, $I$, $Q_C$, $I'$, the fraction of the losses, the new readings $P_1'$ and $P_3'$

:::formula
$P = P_1 + P_3$, $\quad Q = \sqrt{3}\,(P_3 - P_1)$, $\quad I = \dfrac{P}{\sqrt{3}\,U_L\cos\varphi}$
:::

**Rešitev:**

1. (a) Power: $P = 1.20 + 4.80 = 6.00$ kilowatts.
2. Reactive power: $Q = \sqrt{3} \cdot 3.60 \approx 6.235$ kilovars.
3. Apparent power: $S = \sqrt{P^2 + Q^2}$, so $\sqrt{6.00^2 + 6.235^2} \approx 8.653$ kilovolt-amperes, and therefore $\cos\varphi = 6.00/8.653 \approx 0.693$.
4. Current: $I = 8653/(\sqrt{3} \cdot 400) \approx 12.49$ amperes.
5. (b) At $\cos\varphi' = 0.95$ we have $\tan\varphi' \approx 0.3287$ and a permitted reactive power of $6.00 \cdot 0.3287 \approx 1.972$ kilovars.
6. The capacitors supply the difference: $Q_C = 6.235 - 1.972 = 4.263$ kilovars. The active power of the motor does not change.
7. New current: $I' = 6000/(\sqrt{3} \cdot 400 \cdot 0.95)$, which is $9.12$ amperes.
8. (c) The losses are proportional to the square of the current: $(9.12/12.49)^2 \approx 0.533$.
9. (d) The sum remains $6.00\,\mathrm{kW}$, while the difference becomes $1.972/\sqrt{3} \approx 1.139$ kilowatts. Half the sum and difference give $(6.00 + 1.139)/2 \approx 3.57$ for $P_3'$ and $(6.00 - 1.139)/2 \approx 2.43$ for $P_1'$ (in kilowatts).
10. Answer: the motor draws $6.00\,\mathrm{kW}$ and $6.24\,\mathrm{kvar}$ at $\cos\varphi \approx 0.69$ and $12.5\,\mathrm{A}$. With capacitors for $4.26\,\mathrm{kvar}$ the current falls to $9.1\,\mathrm{A}$ and the losses in the cable to $53\,\%$, while the wattmeters show $2.43\,\mathrm{kW}$ and $3.57\,\mathrm{kW}$.

### Example 4: an idling spindle, your turn (mechatronics)

The spindle motor of a machine tool turns without a workpiece. The line voltage is $400\,\mathrm{V}$, the current $5.0\,\mathrm{A}$ and the phase angle $70^\circ$; there is no neutral conductor. What do the wattmeters in the Aron connection show, and what is the power?

**Podatki:** $U_L = 400\,\mathrm{V}$, $I = 5.0\,\mathrm{A}$, $\varphi = 70^\circ$
**Iščemo:** $P_1$, $P_3$, $P$

:::formula
$P_1 = U_L I\cos(\varphi + 30^\circ)$, $\quad P_3 = U_L I\cos(\varphi - 30^\circ)$
:::

**Rešitev:**

1. Common factor: $U_L I = 400 \cdot 5.0 = 2000$ volt-amperes.
2. The angles are $70^\circ + 30^\circ = 100^\circ$ and $70^\circ - 30^\circ = 40^\circ$. The first is greater than $90^\circ$, so we expect a negative reading.
3. Calculate the readings and their sum, then check the result with the formula $\sqrt{3}\,U_L I\cos\varphi$.

:::premisli
What are $P_1$, $P_3$ and $P$?
---
$P_1 = 2000\cos 100^\circ$, which is $-347\,\mathrm{W}$, and $P_3 = 2000\cos 40^\circ$, which is $1532\,\mathrm{W}$. The power is $P \approx 1185\,\mathrm{W}$. Check: $\sqrt{3} \cdot 2000 \cdot \cos 70^\circ \approx 1185\,\mathrm{W}$. Anyone who overlooks the negative sign gets $1879\,\mathrm{W}$, almost $60\,\%$ too much.
:::

## Pogoste napake

- **“Power is simply $UI$.”** The readings of a voltmeter and an ammeter give the apparent power. The phase shift and the shape of the current remain hidden from them. The active power is shown only by an instrument that multiplies the instantaneous values.
- **Choosing the wattmeter range by the deflection.** A small deflection tempts you into a lower range. But the current circuit is heated by the current, not by the power, so always check $U$ and $I$ first.
- **Turning a negative reading into a positive one.** For $\varphi > 60^\circ$ one wattmeter in the Aron connection really does read backwards. You may reverse the terminals to read the magnitude, but you then *subtract* this value.
- **Reactive power from two wattmeters for every load.** The sum of the readings always holds when there are three conductors. The formula $Q = \sqrt{3}(P_3 - P_1)$, however, is derived from equal currents and equal angles, so it fails for an unbalanced load.
- **Confusing $\mathrm{kW}$ and $\mathrm{kWh}$.** “The pump uses $2\,\mathrm{kW}$ per day” has no meaning. The kilowatt tells us how fast energy flows, the kilowatt-hour how much of it accumulates.

## Povzetek

- The **active power** is the mean of the instantaneous power; for sinusoidal quantities

$$P = UI\cos\varphi$$

- A **wattmeter** has its current circuit in series and its voltage circuit in parallel. You choose the ranges by $U$ and $I$.
- **Blondel's theorem:** for $N$ conductors $N - 1$ wattmeters are enough.
- A **balanced** three-phase load:

$$P = \sqrt{3}\,U_L I\cos\varphi$$

- The **Aron connection** (three conductors): $P = P_1 + P_3$ algebraically, for any load. Only for a balanced one

$$Q = \sqrt{3}\,(P_3 - P_1)$$

- **Energy** is accumulated power: $1\,\mathrm{kWh} = 3.6\,\mathrm{MJ}$. From $n$ pulses of a meter with the constant $c$ you get

$$P = \frac{n}{c\,t}$$

- **Instrument transformers:** multiply the reading by the ratios $k_U k_I$.

## Za izpit

You must be able to state:

- the definitions of instantaneous, active, apparent and reactive power and the derivation of $P = UI\cos\varphi$;
- the construction and connection of a wattmeter, its constant, the meaning of the asterisks and the correction for its own consumption;
- Blondel's theorem with its conditions and proof;
- the derivation of the readings in the Aron connection with a phasor diagram, and the equations for $P$ and $Q$ with their conditions;
- the operation of an electricity meter, the meaning of its constant and the effect of the phase angle error of a current transformer.

### Task 1

In a workshop for the heat treatment of metals, a heater with a resistance of $80\,\Omega$ between L1 and L2 and a choke (a coil for limiting current) with a reactance of $100\,\Omega$ and negligible resistance between L2 and L3 are connected to a three-wire supply with a line voltage of $400\,\mathrm{V}$ and the phase sequence L1, L2, L3. The wattmeters have their current circuits in L1 and L2 and their voltage circuits relative to L3. (a) Calculate both readings and the total power. (b) Check the power directly at the loads and show that the formula with the difference of the readings would give the wrong reactive power. (c) After the wattmeters there is an electricity meter with the constant $500\,\mathrm{imp/kWh}$ that gives $50$ pulses in $178\,\mathrm{s}$. Its permissible error is $1\,\%$, while the wattmeters have a limiting error of $8\,\mathrm{W}$ each. May you claim that the meter does not meet the requirement?

**Rešitev:**

1. (a) We choose the zero angle at $\underline U_{12} = 400\,\mathrm{V}\angle 0^\circ$. Then $\underline U_{23} = 400\,\mathrm{V}\angle{-120^\circ}$ and $\underline U_{31} = 400\,\mathrm{V}\angle 120^\circ$, so $\underline U_{13} = 400\,\mathrm{V}\angle{-60^\circ}$.
2. The heater current is in phase with $\underline U_{12}$ and has a magnitude of $400/80 = 5$ amperes. This is the current in L1: $\underline I_1 = 5\,\mathrm{A}\angle 0^\circ$.
3. The choke current has a magnitude of $400/100 = 4$ amperes and lags behind $\underline U_{23}$ by $90^\circ$: $\underline I_{23} = 4\,\mathrm{A}\angle{-210^\circ}$.
4. First wattmeter: the angle between $\underline U_{13}$ and $\underline I_1$ is $60^\circ$, so $P_1 = 400 \cdot 5 \cdot 0.5 = 1000$ watts.
5. The second wattmeter measures $\underline U_{23}$ and the current $\underline I_2 = \underline I_{23} - \underline I_1$. The contribution of the choke is zero (angle $90^\circ$). The contribution of the heater is $-400 \cdot 5 \cdot \cos 120^\circ = 1000$ watts.
6. Total power: $P = 1000 + 1000 = 2000$ watts.
7. (b) Only the heater consumes power: $400^2/80 = 2000$ watts. This agrees.
8. The difference of the readings is zero, so the formula for a balanced load would give $Q = 0$. The actual reactive power of the choke is $400^2/100 = 1600$ vars. The formula does not hold here, because the load is not balanced.
9. (c) The meter measures $50/500 = 0.1$ kilowatt-hours in $178\,\mathrm{s}$, which corresponds to a power of $0.1 \cdot 3600/178 \approx 2.022$ kilowatts. The deviation is approximately $22\,\mathrm{W}$ or $1.1\,\%$.
10. Because of the wattmeters the true power is known only to within $\pm 16\,\mathrm{W}$, so it is between $1984\,\mathrm{W}$ and $2016\,\mathrm{W}$. Relative to $2016\,\mathrm{W}$ the error of the meter is only about $0.3\,\%$.
11. Answer: the wattmeters show $1000\,\mathrm{W}$ each, the total power is $2000\,\mathrm{W}$, and the reactive power is $1600\,\mathrm{var}$ and not zero. You cannot prove with this measurement that the meter fails the requirement, although the measured deviation exceeds $1\,\%$; you need a more accurate reference meter.

### Task 2

State Blondel's theorem precisely and prove it for three conductors. Then, for a balanced load, derive the readings in the Aron connection and the equation for $\tan\varphi$ from the two readings. Justify whether the theorem also holds when a three-phase frequency converter (an electronic device for changing the speed of a motor) draws non-sinusoidal currents from the grid along three conductors (without N).

**Rešitev:**

1. Theorem: the power supplied to a load along $N$ conductors is the algebraic sum of the readings of $N - 1$ wattmeters if the current circuits are in $N - 1$ conductors and the voltage circuits are all relative to the remaining conductor.
2. Proof for three conductors: $p = v_1 i_1 + v_2 i_2 + v_3 i_3$. Since $i_2 = -i_1 - i_3$, we get $p = (v_1 - v_2)i_1 + (v_3 - v_2)i_3$.
3. We average over a period. The first term gives the reading of the wattmeter in L1, the second the reading of the wattmeter in L3.
4. For a balanced load $\underline U_{12}$ leads $\underline U_1$ by $30^\circ$, while the current $\underline I_1$ lags by $\varphi$. The angle between them is $\varphi + 30^\circ$, so $P_1 = U_L I\cos(\varphi + 30^\circ)$.
5. Similarly $\underline U_{32}$ lags behind $\underline U_3$ by $30^\circ$, so $P_3 = U_L I\cos(\varphi - 30^\circ)$.
6. The addition formulas give the sum $P_3 + P_1 = \sqrt{3}\,U_L I\cos\varphi$. The difference contains the factor $2\sin 30^\circ = 1$, so $P_3 - P_1 = U_L I\sin\varphi$.
7. We divide: $\tan\varphi = \sqrt{3}\,\dfrac{P_3 - P_1}{P_3 + P_1}$.
8. Answer about the converter: the theorem holds, because the proof uses only Kirchhoff's law for instantaneous values and nowhere a sinusoidal shape. The equation for $\tan\varphi$ does not hold, however, because it is derived from phasors, that is for sinusoidal quantities and a balanced load. The wattmeters must also have a sufficiently wide frequency range.

### Task 3

An induction melting furnace (the metal is melted by currents induced by a coil) draws a large current, so we measure the power of one phase through a current transformer with the ratio $200/5$. Because of the magnetising current of the core, the secondary current **leads** the true current by the phase angle error $\delta = 0.50^\circ$; the ratio is exact. (a) Derive an approximation for the relative error of the measured power. (b) The voltage is $230\,\mathrm{V}$, the secondary current $4.00\,\mathrm{A}$ and the true power factor $0.50$. Calculate the true and the measured power and the relative error. (c) What would the error be at a power factor of $0.10$, and what at $0.95$? What follows for the place of measurement?

**Rešitev:**

1. (a) The wattmeter sees the angle $\varphi - \delta$ instead of $\varphi$, so the measured power is $P' = UI\cos(\varphi - \delta)$.
2. The cosine of the difference is $\cos\varphi\cos\delta + \sin\varphi\sin\delta$. We divide by $\cos\varphi$: $\dfrac{P'}{P} = \cos\delta + \tan\varphi\sin\delta$.
3. For a small $\delta$ in radians $\cos\delta \approx 1$ and $\sin\delta \approx \delta$. The relative error is $e \approx \delta\tan\varphi$.
4. (b) The ratio is $k_I = 200/5 = 40$, the true current $40 \cdot 4.00 = 160$ amperes.
5. True power: $P = 230 \cdot 160 \cdot 0.50 = 18400$ watts.
6. The true angle is $60^\circ$, the measured one $59.5^\circ$. Measured power: $P' = 36800\cos 59.5^\circ$, which is $18677$ watts.
7. The wattmeter reads $18677 - 18400 = 277$ watts too high, in relative terms $277/18400 \approx 0.0151$. The approximation gives the same: $\delta = 0.008727$ and $0.008727 \cdot \sqrt{3} \approx 0.0151$.
8. (c) At a power factor of $0.10$ we have $\tan\varphi \approx 9.95$ and an error of $0.008727 \cdot 9.95 \approx 0.0868$. At $0.95$ we have $\tan\varphi \approx 0.3287$ and an error of $0.008727 \cdot 0.3287 \approx 0.0029$.
9. Answer: the measured power is $18.68\,\mathrm{kW}$ instead of $18.40\,\mathrm{kW}$ ($+1.5\,\%$). At a power factor of $0.10$ the same transformer would give $+8.7\,\%$, at $0.95$ only $+0.3\,\%$. We therefore prefer to measure power at a place where the reactive power has already been compensated, or we use a transformer with a smaller phase angle error.

## Drugače: Z analogijo

**A boat on a rope.** A person walks along the bank and pulls a boat along a canal with a rope. The rope is at an angle, so only the part of the force in the direction of the canal contributes to the motion. The force on the rope is like the current, the speed of the boat like the voltage, and the angle of the rope like $\varphi$:

- force times speed without taking the angle into account is the *apparent* power;
- the part of the force in the direction of motion times the speed is the *active* power;
- the transverse part tightens the rope but does not drive the boat, just as *reactive* power loads the conductors.

A force meter on the rope and a speed meter alone do not tell you how much work the pulling force does. They lack the angle, and that is exactly what a wattmeter takes into account.

**A hall with three doors.** The hall is full and nobody can stay in the corridor: as many people as enter must also leave. If at two doors you count how many people go in and how many go out, there is no need to watch the third, since you get their number from the fact that the sum is zero. It is the same with the conductors L1, L2 and L3: the third current is not a new piece of information. When you open a fourth door (the neutral conductor), two counters are no longer enough.

Both comparisons have their limits. The angle of the rope is spatial, whereas $\varphi$ is a time shift; and people do not go alternately in and out $50$ times per second.

## Drugače: Uporaba v stroki

**Electrical power engineering.** At a customer connected to medium voltage (for example $20\,\mathrm{kV}$) the meter never sees the true quantities. It receives a current of at most a few amperes from a current transformer and $100\,\mathrm{V}$ from a voltage transformer. The bill is correct only if the ratios, the phase sequence and the directions of the currents are entered correctly. Swapped terminals on one transformer cause one phase to be subtracted instead of added.

**Control engineering and mechatronics.** A frequency converter calculates the motor's power from samples and sends it to the controller. A sudden drop in a pump's power often means that it is running dry, while a slow increase means wear of the bearings. Power measurement is thus a cheap way of monitoring the condition of a machine.

**Electronics.** The consumption of a device on standby may be less than $0.5\,\mathrm{W}$, while the current flows in narrow spikes. Here the connection is decisive: a voltage circuit with a resistance of $1\,\mathrm{M\Omega}$ at $230\,\mathrm{V}$ consumes $0.053\,\mathrm{W}$, which is already a tenth of the measured value. So it is connected before the current circuit, or its consumption is subtracted.

**Communications and data centres.** The efficiency of a data centre is described by the ratio between the total energy consumed and the energy received by the computing equipment. This one number requires simultaneous measurements on hundreds of branches, so power strips have built-in meters.

## Preveri se

? Three of the measurements listed give the correct total active power; one in general does not. Which is the odd one out?
- Three wattmeters in a four-wire system, unbalanced load.
~ For four conductors the theorem requires exactly three wattmeters. The measurement is correct.
- Two wattmeters in a three-wire system, unbalanced load.
~ With three conductors two are enough; balance is not a condition. Correct.
+ Two wattmeters in a four-wire system, unbalanced load.
- One wattmeter in a four-wire system, balanced load, reading times three.
~ With a balanced load all the phases have equal power, so multiplying by three is correct.
> In a four-wire system a current flows along N, so the sum of the phase currents is not zero. Two wattmeters miss part of the power.

? An oscilloscope with channel multiplication shows the instantaneous power of a load. What is the active power in watts?
:::risba graf
opis: Instantaneous power against time, from 0 to 20 milliseconds. The curve oscillates sinusoidally between a minimum value of −200 watts and a maximum of 1000 watts, twice in 20 milliseconds.
x: 0 .. 20 | 5 | t [ms]
y: -400 .. 1200 | 200 | p [W]
višina: 260
f: 400 - 600*cos(2*pi*x/10 - 0,841) | modra
črta: 0; 1000 -> 20; 1000 | črtkano siva
črta: 0; -200 -> 20; -200 | črtkano siva
:::
= 400 W | 10
~ 1000 | This is the greatest instantaneous power. The active power is the mean of the curve.
~ 600 | This is the amplitude of the oscillation, that is the apparent power $UI$ (in $\mathrm{VA}$).
~ 500 | This is half the greatest value. You also have to take into account that the curve drops below zero.
> A sinusoidal curve oscillates symmetrically about its mean: $P = \dfrac{1000 + (-200)}{2} = 400\,\mathrm{W}$.

? Next to a balanced pump motor we switch on capacitors that cancel most of the reactive power. The current in the supply line falls. What happens to the readings in the Aron connection on the supply line?
- Both decrease, because the current is smaller.
~ The smaller current is accompanied by a smaller phase angle. The active power of the motor is the same, so the sum cannot fall.
+ The sum stays the same, but the readings move closer together.
- The sum decreases, the difference stays the same.
~ Exactly the reverse: the difference is proportional to the reactive power, and the sum to the active power.
- Nothing, because the wattmeters do not detect reactive power.
~ The sum is indeed independent of $Q$, but each individual reading is not: it contains the angle $\varphi \pm 30^\circ$.
> $P_1 + P_3 = P$ does not change, whereas $P_3 - P_1 = Q/\sqrt{3}$ decreases.

? From a meter with the constant $800\,\mathrm{imp/kWh}$ a student calculates the power of a heater that gives $40$ pulses in $90\,\mathrm{s}$. (1) $W = 40/800 = 0.05\,\mathrm{kWh}$. (2) $t = 90/3600 = 0.025\,\mathrm{h}$. (3) $P = W \cdot t = 0.00125\,\mathrm{kW}$. (4) So the heater has $1.25\,\mathrm{W}$. Which step is wrong?
- Step 1: the energy is $800/40 = 20\,\mathrm{kWh}$.
~ The constant tells us how many pulses there are in one kilowatt-hour, so we divide the pulses by it.
- Step 2: the time does not need to be converted.
~ The energy is in kilowatt-hours, so the time must be in hours. The conversion is correct.
+ Step 3: the energy must be divided by the time.
- Step 4: $0.00125\,\mathrm{kW}$ is $12.5\,\mathrm{W}$.
~ The conversion $0.00125 \cdot 1000 = 1.25$ is correct; the error arose earlier.
> $P = W/t = 0.05/0.025 = 2\,\mathrm{kW}$, which is a sensible value for a heater.

? You have to connect a wattmeter with a pointer to an unknown motor. Put the steps in the correct order.
1. Switch off the supply and check that there is no voltage.
2. Choose the ranges by the greatest expected voltage and current.
3. Connect the current circuit in series and the voltage circuit in parallel; turn the asterisks according to the rule.
4. Switch on the supply and check with a voltmeter and an ammeter that the ranges are not exceeded.
5. Read the deflection and multiply it by the wattmeter constant.
> You always make connections with the voltage off. The ranges are determined by $U$ and $I$; you cannot see an overload from the wattmeter's deflection itself, so you check for it with the two additional meters before you read the power.

<<RACUN
vrednost: 1000*cos(pi/3) | 500
vrednost: 2400/8 | 300
vrednost: sqrt((2*124^2+2*300^2)/4) | 229.5
vrednost: sqrt(4*2^2/8) | 1.414
vrednost: 229.5*1.414 | 324.5
vrednost: 300/324.5 | 0.92
vrednost: 150/(230*0.1) | 6.5
vrednost: cos(pi/6) | 0.866
enako: cos(x+pi/6)+cos(x-pi/6) | sqrt(3)*cos(x)
enako: cos(x-pi/6)-cos(x+pi/6) | sin(x)
enote: 1*kW*h | 3.6*MJ
vrednost: 300*5/150 | 10
vrednost: 230*4.6 | 1058
vrednost: 840/1058 | 0.794
vrednost: sqrt(1058^2-840^2) | 643.2
vrednost: 7.5/840 | 0.0089
vrednost: 25/1000*60 | 1.5
vrednost: 1.5*6*3.6 | 32.4
vrednost: 9*0.25 | 2.25
vrednost: sqrt(3)*3.6 | 6.235
vrednost: sqrt(36+6.235^2) | 8.653
vrednost: 6/8.653 | 0.693
vrednost: 8653/(sqrt(3)*400) | 12.49
vrednost: 6*0.3287 | 1.972
vrednost: 6.235-1.972 | 4.263
vrednost: 6000/(sqrt(3)*400*0.95) | 9.12
vrednost: (9.12/12.49)^2 | 0.533
vrednost: 1.972/sqrt(3) | 1.139
vrednost: (6+1.139)/2 | 3.57
vrednost: (6-1.139)/2 | 2.43
vrednost: 2000*cos(100*pi/180) | -347.3
vrednost: 2000*cos(40*pi/180) | 1532.1
vrednost: sqrt(3)*2000*cos(70*pi/180) | 1184.8
vrednost: 400*5*cos(pi/3) | 1000
vrednost: 400^2/80 | 2000
vrednost: 400^2/100 | 1600
vrednost: 0.1*3600/178 | 2.022
vrednost: 230*160*cos(59.5*pi/180) | 18677.4
vrednost: 0.5*pi/180*sqrt(3) | 0.0151
vrednost: 0.008727*9.95 | 0.0868
vrednost: 0.008727*0.3287 | 0.0029
vrednost: 230^2/10^6 | 0.053
vrednost: 0.05/0.025 | 2
>>

:::simboli
u | instantaneous voltage | u = \sqrt{2}\,U\sin\omega t | V
i | instantaneous current | i = \sqrt{2}\,I\sin(\omega t - \varphi) | A
p | instantaneous power | p = u\,i | W
P | active power | P = UI\cos\varphi | W | the formula holds for a single-phase sinusoidal load
S | apparent power | S = UI | VA
Q | reactive power | Q = UI\sin\varphi | var | the formula holds for a single-phase sinusoidal load
U | r.m.s. voltage | | V
I | r.m.s. current | | A
T | period | T = \frac{2\pi}{\omega} | s
t | time | | s
d | sign of the differential (a small change) | | –
\tau | variable of integration (time) | | s
\varphi | phase angle between voltage and current | | ^\circ
\omega | angular frequency | \omega = \frac{2\pi}{T} | rad/s
N | number of samples or number of conductors | | –
u_k | voltage sample | | V
i_k | current sample, or the current of conductor number $k$ | | A
k | index | | –
k_W | wattmeter constant | k_W = \frac{U_n I_n}{N_d} | W | per division
U_n | voltage range | | V
I_n | current range | | A
N_d | number of scale divisions | | –
\alpha | deflection in divisions | \alpha = \frac{P}{k_W} | –
U_L | line voltage | U_L = \sqrt{3}\,U_f | V
U_f | phase voltage | | V
R_V | resistance of the wattmeter's voltage circuit | | \Omega
R_A | resistance of the wattmeter's current circuit | | \Omega
v_1, v_{N-1}, v_N | potentials of the conductors | | V
i_1, i_{N-1} | instantaneous currents of the conductors | | A
P_1 | reading of the wattmeter in L1 | P_1 = U_L I\cos(\varphi + 30^\circ) | W
P_3 | reading of the wattmeter in L3 | P_3 = U_L I\cos(\varphi - 30^\circ) | W
W | electrical energy (work) | W = \frac{n}{c} | kWh
n | number of pulses | | –
c | meter constant | | imp/kWh
k_U | ratio of the voltage transformer | | –
k_I | ratio of the current transformer | | –
\delta | phase angle error of the current transformer | | ^\circ
e | relative error of the measured power | e \approx \delta\tan\varphi | –
n_W | required number of wattmeters | | –
P_m | power read on the secondary side | | W
:::
