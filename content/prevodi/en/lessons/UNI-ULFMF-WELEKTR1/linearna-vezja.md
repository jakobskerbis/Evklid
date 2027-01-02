---
izvirnik: 73b0a966d946
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the 1850s the first telegraph cable across the Atlantic worked for about three weeks. Queen Victoria's greeting to the American president, 98 words long, took almost a whole day to send. A sharp pulse at one end showed up at the other as a slow, smeared-out rise. William Thomson, later Lord Kelvin, followed the signals with a sensitive instrument. Another member of the project, a self-taught man, was convinced that the voltage was too low, and kept raising it. At $2000\,\mathrm V$ the cable failed.

Why does a higher voltage not make the pulse sharper? What decides how quickly a circuit responds at all? Today you meet the same question in the laboratory when you connect a sample with a large resistance to a meter through a metre of cable.

## Razlaga

### First an example: a sample on a cable

We measure the resistance of a thin film with a source $U_0 = 10\,\mathrm V$ and a known resistor $R_1 = 20\,\mathrm{M\Omega}$. The film has $R_2 = 30\,\mathrm{M\Omega}$, and the cable to the ideal voltmeter has the capacitance $C = 250\,\mathrm{pF}$ (made-up data). At $t = 0$ we close the switch; before that the cable is uncharged.

:::risba skica
opis: Circuit with the source U₀ on the left. From its plus a switch and the resistor R₁ lead to node A. Between A and the lower conductor the resistor R₂ (film) and the capacitor C (cable) are in parallel. We measure the voltage u across the capacitor.
območje: 0; 0 .. 16; 7,6
črta: 2; 4,2 -> 2; 6 -> 2,8; 6
črta: 2,8; 6 -> 4; 6,7
črta: 4,2; 6 -> 5; 6
črta: 7,4; 6 -> 13; 6 -> 13; 3,8
črta: 13; 3,2 -> 13; 1 -> 2; 1 -> 2; 2,8
črta: 9,5; 6 -> 9,5; 4,5
črta: 9,5; 2,5 -> 9,5; 1
krog: 2; 3,5 | 0,7
pravokotnik: 5; 5,6 .. 7,4; 6,4
pravokotnik: 9,1; 2,5 .. 9,9; 4,5
črta: 12,2; 3,8 -> 13,8; 3,8 | debelo
črta: 12,2; 3,2 -> 13,8; 3,2 | debelo
točka: 9,5; 6 | A | nad
točka: 9,5; 1
napis: 1,5; 4,6 | + | levo
napis: 2,9; 3,5 | U_0 | desno
napis: 6,2; 6,5 | R_1 | nad
napis: 8,9; 3,5 | R_2 | levo
napis: 14; 3,5 | C | desno
podnapis: The film R₂ and the cable capacitance C are in parallel.
:::

Through $R_1$ the current $\frac{U_0 - u}{R_1}$ flows into node A. Part of it flows away through the film, part charges the cable:

$$\frac{U_0 - u}{R_1} = \frac{u}{R_2} + C\,\frac{\mathrm du}{\mathrm dt}$$

We collect the terms with $u$ and divide the equation by $\frac{1}{R_1} + \frac{1}{R_2}$:

$$\frac{R_1R_2}{R_1 + R_2}\,C\,\frac{\mathrm du}{\mathrm dt} = \frac{R_2}{R_1 + R_2}\,U_0 - u$$

In front of the derivative we have $12\,\mathrm{M\Omega} \cdot 250\,\mathrm{pF} = 3.0\,\mathrm{ms}$, and on the right $6.0\,\mathrm V - u$. The cable does not “see” three separate elements. To the cable, everything together is one source of $6.0\,\mathrm V$ and one resistor of $12\,\mathrm{M\Omega}$. The voltage goes from $0$ towards $6.0\,\mathrm V$. The time $3.0\,\mathrm{ms}$ is called the **time constant** $\tau$: after this time $63\,\%$ of the way has been covered.

:::risba graf
opis: Voltage across the cable after the switch is closed, for a film with a resistance of {r} megaohms. The curve starts at 0 and approaches the final voltage {10*r/(20+r):.2} V, drawn dashed. The time constant is {5*r/(20+r):.2} ms.
x: 0 .. 20 | 5 | t [ms]
y: 0 .. 10 | 2 | u [V]
drsnik: r | 10 .. 60 | 10 | 30 | film resistance in megaohms
črta: 0; 10*r/(20+r) -> 20; 10*r/(20+r) | siva črtkano
f: 10*r/(20+r)*(1 - exp(-x*(20+r)/(5*r))) | modra debelo
točka: 5*r/(20+r); 10*r/(20+r)*0,632 | τ | desno | oranžna
podnapis: Film {r} MΩ: final voltage {10*r/(20+r):.2} V, τ = {5*r/(20+r):.2} ms
:::

In the app, increase the resistance of the film. What happens to the final voltage, and what to the time?

### Kirchhoff's laws and their limits

For every element we choose a direction of the current; we measure $u$ from the terminal where the current enters to the terminal where it leaves. Then

$$u_R = Ri, \qquad i_C = C\,\frac{\mathrm du_C}{\mathrm dt}, \qquad u_L = L\,\frac{\mathrm di_L}{\mathrm dt}$$

and $p = ui$ is the power *absorbed* by the element.

- **Current law:** the sum of the currents flowing into a node is zero.
- **Voltage law:** the sum of the voltages around a closed loop is zero.

The laws are a model, not a universal truth. The first requires that no charge builds up at a node: we assign all accumulated charge to the capacitors. The second requires that the magnetic flux through a loop changes only inside the elements that we describe as coils. Both are good approximations if no changing external magnetic field passes through the loops, the circuit is small and the signal is slow: the time the signal needs to travel across the circuit must be much shorter than the time in which the signal changes. Even light in empty space needs $3.3\,\mathrm{ns}$ for one metre. For nanosecond pulses a metre of cable is no longer a single capacitor.

How to get the equations of a larger circuit from the laws is explained in the lesson *Methods of circuit analysis*.

### Thévenin's theorem

**Definition.** A circuit is **linear** if it consists of elements with a linear relation between $u$ and $i$ (resistor, capacitor, coil) and of independent sources. Here we first take only resistors and sources.

**Theorem (Thévenin).** Let a circuit of resistors with positive resistance and independent sources have two terminals and, for every current through them, exactly one solution. Then from the outside it behaves like one voltage source $U_\mathrm{Th}$ with a series resistor $R_\mathrm{Th}$:

$$U = U_\mathrm{Th} - R_\mathrm{Th}I$$

$I$ is the current that the load draws from the terminals. $U_\mathrm{Th}$ is the voltage across the open terminals, and $R_\mathrm{Th}$ is the resistance between the terminals with the sources switched off (voltage sources short-circuited, current sources open). The *load* may be anything, even nonlinear.

**Proof** for the usual case in which every voltage source has its own series resistor. We write such a source as a current source with a parallel resistor. The current law at all the nodes is the system $GV = s$. $V$ are the potentials relative to one of the terminals, $G$ contains the conductances, and $s$ the source currents. The sum

$$V^{\mathsf T}GV = \sum_{\text{resistors}}\frac{(\Delta V)^2}{R}$$

is positive as soon as any potential is not zero (let all the nodes be connected to that terminal through resistors). So $G$ is invertible and $V = G^{-1}s$. The potentials are linear in the source currents, and this is **superposition**. A load on the other terminal adds the term $-I$ to $s$. The voltage of the terminals is therefore a constant part without $I$ minus $I$ multiplied by a number that depends only on the resistors. At $I = 0$ we read off $U_\mathrm{Th}$, and with the sources switched off $R_\mathrm{Th}$. $\blacksquare$

The theorem says nothing about what happens *inside* the box; the heat produced in it is not the heat produced in $R_\mathrm{Th}$. Dependent sources, the Norton form and maximum power are in the lesson *Thévenin and Norton equivalent sources*. For the laboratory the most important thing is this: measure two points on the line $U(I)$ of an unknown box and you know the box.

:::premisli
We measure the sample with the cable using a voltmeter with an internal resistance of $10\,\mathrm{M\Omega}$. Before, the voltmeter was ideal and the box was $6.0\,\mathrm V$ and $12\,\mathrm{M\Omega}$. How do the final voltage and the response time change? Why do both quantities change by the same factor?
---
The voltmeter is in parallel with $R_\mathrm{Th}$, so the total resistance is $\frac{12 \cdot 10}{22} \approx 5.5\,\mathrm{M\Omega}$. The final voltage is $6.0 \cdot \frac{10}{22} \approx 2.7\,\mathrm V$ and the time constant $1.4\,\mathrm{ms}$. The short-circuit current of the box does not change, and the voltage is this current times the resistance. $\tau$ depends on the same resistance. The measurement is faster, but wrong.
:::

### What cannot change in an instant

If the currents and voltages are finite, the voltage across a capacitor and the current through a coil are continuous: a jump of $u_C$ would require an infinite current, and a jump of $i_L$ an infinite voltage. In other words, the energies $\frac{1}{2}Cu_C^2$ and $\frac{1}{2}Li_L^2$ need time. *Other* currents and voltages may jump.

The condition fails in a model without resistance. If we connect an ideal source directly to an uncharged capacitor, or join two capacitors charged to different voltages, the model predicts an infinite current and a jump of $u_C$. The current of a coil jumps if an ideal switch interrupts every path for it. In a real circuit such a jump is smoothed by the resistance of the wires, a spark or other small properties that the model left out.

| | Capacitor | Coil |
|---|---|---|
| continuous quantity | $u_C$ | $i_L$ |
| immediately after switching | voltage source $u_C(0)$ | current source $i_L(0)$ |
| steady state, constant sources | open circuit, $i_C = 0$ | short circuit, $u_L = 0$ |
| time constant | $R_\mathrm{Th}C$ | $L/R_\mathrm{Th}$ |

### The three-number rule

**Theorem.** Let a circuit contain resistors, sources that are constant for $t > 0$, and *a single* capacitor or a single coil, which sees $U_\mathrm{Th}$ and $0 < R_\mathrm{Th} < \infty$ in the rest of the circuit. Then every voltage and every current has the form

$$x(t) = x_\infty + (x_0 - x_\infty)\,\mathrm e^{-t/\tau}$$

with the same time constant

$$\tau = R_\mathrm{Th}C \quad\text{or}\quad \tau = \frac{L}{R_\mathrm{Th}}$$

$x_0$ is the value *immediately after* switching, $x_\infty$ the value after a long time.

**Proof.** We replace everything except the capacitor by its Thévenin equivalent: $U_\mathrm{Th} = R_\mathrm{Th}C\,\dot u_C + u_C$. The difference $y = u_C - U_\mathrm{Th}$ satisfies $\dot y = -y/\tau$, so $y = y(0)\,\mathrm e^{-t/\tau}$. For a coil $U_\mathrm{Th} = R_\mathrm{Th}i_L + L\,\dot i_L$, and the conclusion is the same. Now, in our minds, we replace the capacitor by a voltage source $u_C(t)$, or the coil by a current source $i_L(t)$. By superposition every other quantity has the form $a + b\,u_C$ or $a + b\,i_L$ respectively, so it has the same form and the same $\tau$. $\blacksquare$

To get the time at which $x$ reaches a given value, we invert the expression:

$$t = \tau\ln\frac{x_0 - x_\infty}{x - x_\infty}$$

*Preizkus:* half of the way takes $\tau\ln 2 \approx 0.69\,\tau$, and the time until only $1\,\%$ of the difference is left is $\tau\ln 100 \approx 4.6\,\tau$.

Test the rule on the film from the first example ($6.0\,\mathrm V$, $3.0\,\mathrm{ms}$). Let the cable have $100\,\mathrm{pF}$ per metre, so $250\,\mathrm{pF}$ means $2.5\,\mathrm m$. Each time we change just one thing. Before you close the switch, predict the final voltage and $\tau$, the time to $63\,\%$ of the final value:

- The source voltage is $20\,\mathrm V$ instead of $10\,\mathrm V$.
- The film has $80\,\mathrm{M\Omega}$ instead of $30\,\mathrm{M\Omega}$.
- The cable is $5.0\,\mathrm m$ long instead of $2.5\,\mathrm m$.

:::skica film-na-kablu/kabel
opis: Interactive sketch. A source, a 20 megaohm resistor, a film and a cable with 100 pF per metre; the graph shows the voltage across the cable after the switch is closed. The starting point is 10 V, a film of 30 megaohms and 2.5 m of cable: final voltage 6.0 V, time constant 3.0 ms. The student predicts both numbers. With a 20 V source we get 12 V and again 3.0 ms, with a film of 80 megaohms 8.0 V and 4.0 ms, with 5 m of cable 6.0 V and 6.0 ms. The cable is one capacitor without wire resistance, so the time constant is directly proportional to the length.
:::

**Back to the Atlantic cable.** In the sketch the resistance of the wire in the cable is negligible next to the megaohms. In a telegraph cable it is exactly this resistance that counts. Let us model it as roughly as possible, with one resistor $R$ and one capacitor $C$. There is no source voltage in $\tau = RC$. Twice the voltage doubles all the values but does not change the *shape* of the response. In a cable twice as long both $R$ and $C$ are twice as large, so $\tau$ is four times as large. What helps is a thicker wire with equally thick insulation, thicker insulation or a shorter cable.

:::premisli
Why does a large resistance slow down the response of a capacitor but speed up the response of a coil?
---
A capacitor is discharged when its charge has flowed away. At a given voltage a large resistor allows only a small current, so this takes a long time. A coil has to give up the energy $\frac{1}{2}Li^2$. At a given current the power in the resistor is $Ri^2$, so a large resistor uses up the energy faster. In the first case the voltage is given at the start, in the second the current.
:::

## Rešeni primeri

All the data in the examples are made up but plausible.

### Example 1 (easier): an unknown box

A measuring module for strain in a steel beam has two output terminals. An ideal voltmeter across the open terminals shows $4.50\,\mathrm V$. With a load of $1.00\,\mathrm{k\Omega}$ the voltage drops to $3.60\,\mathrm V$. What is the voltage with a load of $500\,\Omega$? With what time constant does a capacitor of $2.0\,\mathrm{\mu F}$ respond at the output without any other load?

**Podatki:** $U_\mathrm{Th} = 4.50\,\mathrm V$, $U = 3.60\,\mathrm V$ at $R = 1.00\,\mathrm{k\Omega}$, $C = 2.0\,\mathrm{\mu F}$
**Iščemo:** $R_\mathrm{Th}$, $U$ at $500\,\Omega$, $\tau$

:::formula
$R_\mathrm{Th} = \dfrac{U_\mathrm{Th} - U}{I}$, $\quad \tau = R_\mathrm{Th}C$
:::

**Rešitev:**

1. Current in the measurement with the load: $I = \dfrac{3.60}{1.00} = 3.60$ (in $\mathrm{mA}$).
2. The difference between the two voltages drops across the internal resistance: $R_\mathrm{Th} = \dfrac{4.50 - 3.60}{3.60} = 0.250$ (in $\mathrm{k\Omega}$).
3. With the load $500\,\Omega$ we get a voltage divider: $U = 4.50 \cdot \dfrac{500}{750} = 3.00$ (in $\mathrm V$).
4. $\tau = 250 \cdot 2.0 \cdot 10^{-6} = 5.0 \cdot 10^{-4}$ (in $\mathrm s$).
5. Answer: the box is $4.50\,\mathrm V$ with $250\,\Omega$; the voltage with the load is $3.00\,\mathrm V$, $\tau = 0.50\,\mathrm{ms}$. We did not have to open the box.

### Example 2: a fast shutdown of a magnet

A superconducting magnet for measurements on materials has $L = 2.0\,\mathrm H$ and a current of $100\,\mathrm A$. An external resistor $R = 0.50\,\Omega$ is connected across its terminals. The protection system detects a fault and disconnects the power supply. We neglect the resistance of the winding. What are the initial voltage across the resistor and the energy it has to take up? When does the current fall below $5.0\,\mathrm A$? What changes with $R = 2.0\,\Omega$?

**Podatki:** $L = 2.0\,\mathrm H$, $i_0 = 100\,\mathrm A$, $R = 0.50\,\Omega$ or $2.0\,\Omega$
**Iščemo:** $U_0$, $W$, $t$ to $5.0\,\mathrm A$

:::formula
$i(t) = i_0\,\mathrm e^{-t/\tau}$, $\quad \tau = \dfrac{L}{R}$, $\quad W = \dfrac{1}{2}Li_0^2$
:::

**Rešitev:**

1. The current of the coil is continuous. When the power supply is disconnected, all of the $100\,\mathrm A$ flows through the resistor: $U_0 = 0.50 \cdot 100 = 50$ (in $\mathrm V$).
2. Energy of the field: $W = \dfrac{1}{2} \cdot 2.0 \cdot 100^2 = 1.0 \cdot 10^4$ (in $\mathrm J$).
3. $\tau = \dfrac{2.0}{0.50} = 4.0$ (in $\mathrm s$), so $t = 4.0 \cdot \ln 20 \approx 12.0$ (in $\mathrm s$).
4. With $2.0\,\Omega$ the initial voltage is $200\,\mathrm V$, $\tau = 1.0\,\mathrm s$ and the time is $3.0\,\mathrm s$. The energy is the same.
5. Answer: $50\,\mathrm V$, $10\,\mathrm{kJ}$, $12\,\mathrm s$. A faster shutdown costs a higher voltage: the product $U_0\tau = Li_0$ is constant, here $200\,\mathrm{V\,s}$.

### Example 3 (exam level): switching twice

A source $U_0 = 12\,\mathrm V$ is connected to node A through a switch and $R_1 = 6.0\,\mathrm{k\Omega}$. Between A and ground there is $R_2 = 12\,\mathrm{k\Omega}$. From A, $R_3 = 4.0\,\mathrm{k\Omega}$ also leads to an uncharged capacitor $C = 0.50\,\mathrm{\mu F}$ connected to ground. We close the switch at $t = 0$ and open it at $t_1 = 4.0\,\mathrm{ms}$. (a) What is $u_C$ at $t_1$? (b) What is the current through $R_2$ immediately before the switch opens and immediately after? (c) When does $u_C$ fall to $1.0\,\mathrm V$? (d) How much heat is produced in $R_2$ after the switch opens?

**Podatki:** $U_0 = 12\,\mathrm V$, $R_1 = 6.0\,\mathrm{k\Omega}$, $R_2 = 12\,\mathrm{k\Omega}$, $R_3 = 4.0\,\mathrm{k\Omega}$, $C = 0.50\,\mathrm{\mu F}$, $t_1 = 4.0\,\mathrm{ms}$
**Iščemo:** $u_C(t_1)$, the current $i_2$ before and after switching, the time, the heat $W_2$

:::formula
$U_\mathrm{Th} = U_0\,\dfrac{R_2}{R_1 + R_2}$, $\quad R_\mathrm{Th} = R_3 + \dfrac{R_1R_2}{R_1 + R_2}$, $\quad x(t) = x_\infty + (x_0 - x_\infty)\,\mathrm e^{-t/\tau}$
:::

**Rešitev:**

1. (a) The capacitor sees $U_\mathrm{Th} = 12 \cdot \dfrac{12}{18} = 8.0$ (in $\mathrm V$) and $R_\mathrm{Th} = 4.0 + \dfrac{6.0 \cdot 12}{18} = 8.0$ (in $\mathrm{k\Omega}$).
2. $\tau_1 = 8.0 \cdot 0.50 = 4.0$ (in $\mathrm{ms}$), which is exactly $t_1$: $u_C(t_1) = 8.0\,(1 - \mathrm e^{-1}) \approx 5.06$ (in $\mathrm V$).
3. (b) Immediately before the switch opens, $\dfrac{8.0 - 5.057}{8.0} \approx 0.368$ (in $\mathrm{mA}$) flows into the capacitor. The potential of A is higher than $u_C$ by the voltage drop across $R_3$: $5.057 + 4.0 \cdot 0.368 \approx 6.53$ (in $\mathrm V$). So $i_2 = \dfrac{6.53}{12} \approx 0.544$ (in $\mathrm{mA}$).
4. Immediately after the switch opens $u_C$ is the same, but the source is disconnected. The capacitor drives a current through $R_3$ and $R_2$ in series: $i_2 = \dfrac{5.057}{16} \approx 0.316$ (in $\mathrm{mA}$). The current through the resistor *jumps*, the capacitor voltage does not.
5. (c) The new time constant is $\tau_2 = 16 \cdot 0.50 = 8.0$ (in $\mathrm{ms}$). The capacitor discharges towards $0$, and the ratio of the initial voltage to the required one is $5.057$. So from $t_1$ on a time of $8.0 \cdot \ln 5.057 \approx 13.0$ (in $\mathrm{ms}$) passes, which means $t \approx 17.0\,\mathrm{ms}$.
6. (d) The capacitor gives up $\dfrac{1}{2} \cdot 0.50 \cdot 5.057^2 \approx 6.39$ (in $\mathrm{\mu J}$). The same current flows through $R_2$ and $R_3$, so the share of $R_2$ is $\dfrac{12}{16}$: $W_2 = 6.39 \cdot 0.75 \approx 4.8$ (in $\mathrm{\mu J}$).
7. Answer: $5.06\,\mathrm V$; $0.544\,\mathrm{mA}$ and $0.316\,\mathrm{mA}$; $17.0\,\mathrm{ms}$; $4.8\,\mathrm{\mu J}$.

### Example 4: your turn – a very large resistance

The resistance of an insulating film is so large that we cannot measure the current directly. In parallel with the film we connect a good capacitor $C = 1.00\,\mathrm{nF}$ and a voltmeter with an internal resistance $R_V = 10.0\,\mathrm{G\Omega}$, charge everything to $5.0\,\mathrm V$ and disconnect the source. After $8.0\,\mathrm s$, $2.0\,\mathrm V$ remains. What is the resistance of the film $R_x$?

**Podatki:** $C = 1.00\,\mathrm{nF}$, $R_V = 10.0\,\mathrm{G\Omega}$, $u_0 = 5.0\,\mathrm V$, $u = 2.0\,\mathrm V$, $t = 8.0\,\mathrm s$
**Iščemo:** $R_x$

:::formula
$\tau = \dfrac{t}{\ln(u_0/u)}$, $\quad \dfrac{1}{R} = \dfrac{1}{R_x} + \dfrac{1}{R_V}$
:::

**Rešitev:**

1. $\tau = \dfrac{8.0}{\ln 2.5} \approx 8.73$ (in $\mathrm s$).
2. Total resistance through which the capacitor discharges: $R = \dfrac{\tau}{C} \approx 8.73\,\mathrm{G\Omega}$.
3. Continue on your own: take out the contribution of the voltmeter's resistance. Also think about whether the measurement is reliable.

:::premisli
The film and a voltmeter of $10.0\,\mathrm{G\Omega}$ are connected in parallel and together have $8.73\,\mathrm{G\Omega}$. What is the resistance of the film? Why is this result sensitive to a small error in the time?
---
$\frac{1}{R_x} = \frac{1}{8.73} - \frac{1}{10.0} \approx 0.0145\,\mathrm{(G\Omega)^{-1}}$, so $R_x \approx 69\,\mathrm{G\Omega}$. We are subtracting two almost equal numbers. If the total resistance were $1\,\%$ larger, we would get $75\,\mathrm{G\Omega}$, almost a tenth more. Most of the charge flows away through the voltmeter; for such a film we need a meter with a much larger resistance.
:::

## Pogoste napake

- **For $\tau$ I just take the resistor next to the source.** What matters is what the *capacitor* sees with the sources switched off. In the first example $R_1$ and $R_2$ are in parallel for it, although $R_1$ is drawn in series with the source.
- **All quantities are continuous at switching.** Only $u_C$ and $i_L$ are continuous. The current through a resistor can jump, as in Example 3; so take $x_0$ *after* switching.
- **“A higher voltage speeds up the circuit.”** The rate in volts per second is indeed higher, but the time to a given fraction of the final value is the same.
- **For a coil $\tau = RL$.** The unit $\mathrm{\Omega\,H}$ is not the second. The right one is $\mathrm H/\Omega = \mathrm s$.
- **When a coil is disconnected the current vanishes at once.** The current has to find a path. Without a parallel resistor or another element the voltage rises until the switch breaks down.

## Povzetek

- **Kirchhoff's laws** hold in the model of circuit elements: charge builds up only in capacitors, flux changes only in coils, and the signal is slow compared with the time it takes to travel across the circuit.
- **Thévenin:** at its terminals a resistive circuit with sources obeys $U = U_\mathrm{Th} - R_\mathrm{Th}I$.
- $u_C$ and $i_L$ are **continuous**.
- **Three-number rule** (initial value, final value, $\tau$) for one capacitor or one coil:

$$x(t) = x_\infty + (x_0 - x_\infty)\,\mathrm e^{-t/\tau}$$

- $\tau = R_\mathrm{Th}C$ or $\tau = L/R_\mathrm{Th}$; it does not depend on the source voltage.
- Steady state with constant sources: a capacitor is an open circuit, a coil a short circuit.

## Za izpit

You must be able to state:

- both of Kirchhoff's laws and the conditions under which they hold;
- superposition and Thévenin's theorem with its proof, and the meaning of $U_\mathrm{Th}$ and $R_\mathrm{Th}$;
- which two quantities are continuous and why;
- the derivation of the three-number rule for RC and RL;
- where the energy of the capacitor or the coil goes after switching.

### Task 1

A generator without internal resistance supplies a periodic voltage: for half of the period, $t_h$, it is $10\,\mathrm V$, for the other half $0$ (it then acts as a short circuit). It is connected to a voltage divider $R_1 = R_2 = 20\,\mathrm{k\Omega}$, and $C = 0.10\,\mathrm{\mu F}$ is in parallel with $R_2$. (a) What voltage and resistance does the capacitor see? (b) Derive the highest and the lowest $u_C$ in the steady oscillation and calculate them for $t_h = 1.0\,\mathrm{ms}$. (c) What are the average and the range of $u_C$ for $t_h = 20\,\mathrm{\mu s}$? What does the circuit do in this case?

**Rešitev:**

1. (a) $U_\mathrm{Th}$ is alternately $5.0\,\mathrm V$ and $0$, and $R_\mathrm{Th} = 10\,\mathrm{k\Omega}$ in both halves. So $\tau = 10^4 \cdot 10^{-7} = 1.0 \cdot 10^{-3}$ (in $\mathrm s$).
2. (b) In the steady oscillation every period starts at the same lowest value $u_-$. With the notation $q = \mathrm e^{-t_h/\tau}$ we have $u_+ = U_\mathrm{Th} + (u_- - U_\mathrm{Th})\,q$ at the end of charging and $u_- = u_+q$ at the end of discharging.
3. We substitute the second into the first: $u_+(1 - q^2) = U_\mathrm{Th}(1 - q)$, so
   $$u_+ = \frac{U_\mathrm{Th}}{1 + q}, \qquad u_- = \frac{U_\mathrm{Th}\,q}{1 + q}$$
4. For $t_h = \tau$ we have $q = \mathrm e^{-1}$: $u_+ = \dfrac{5.0}{1 + 0.3679} \approx 3.66$ (in $\mathrm V$) and $u_- = 3.655 \cdot 0.3679 \approx 1.34$ (in $\mathrm V$).
5. (c) The average of $u_C$ in the steady oscillation is the average of $U_\mathrm{Th}$, that is $2.5\,\mathrm V$: the average current into the capacitor is zero, otherwise charge would build up. For $t_h \ll \tau$ we have $q \approx 1 - \frac{t_h}{\tau}$, so the range is
   $$u_+ - u_- = U_\mathrm{Th}\,\frac{1 - q}{1 + q} \approx U_\mathrm{Th}\,\frac{t_h}{2\tau} = 5.0 \cdot \frac{0.020}{2 \cdot 1.0} = 0.050\,\mathrm V$$
6. Answer: $3.66$ and $1.34\,\mathrm V$; with fast switching $2.5\,\mathrm V$ with a ripple of $50\,\mathrm{mV}$. The circuit *averages* a signal that is shorter than $\tau$.

### Task 2

An electromagnet ($L = 0.40\,\mathrm H$, winding resistance $R_L = 4.0\,\Omega$) is supplied through a switch by a source of $20\,\mathrm V$ with an internal resistance of $1.0\,\Omega$. A protective resistor $R_p = 36\,\Omega$ is connected in parallel with the winding. (a) What is the steady current of the winding? (b) With what time constant is it established? (c) We open the switch. What is the highest voltage across $R_p$, and what is its sign compared with the previous one? (d) When is the current $1\,\%$ of its initial value? (e) How much of the field energy is released in $R_p$? (f) What would happen in part (c) if we left out $R_p$?

**Rešitev:**

1. (a) In the steady state the coil is a short circuit, and $R_L$ remains. Parallel resistance: $\dfrac{36 \cdot 4.0}{40} = 3.6$ (in $\Omega$), the voltage across it $20 \cdot \dfrac{3.6}{4.6} \approx 15.65$ (in $\mathrm V$). Winding current: $i_0 = \dfrac{15.65}{4.0} \approx 3.91$ (in $\mathrm A$).
2. (b) The coil sees $R_L$ in series with the parallel combination of the internal resistance and $R_p$: $R_\mathrm{Th} = 4.0 + \dfrac{1.0 \cdot 36}{37} \approx 4.97$ (in $\Omega$), $\tau_1 = \dfrac{0.40}{4.97} \approx 0.080$ (in $\mathrm s$).
3. (c) The current of the coil is continuous and now flows back through $R_p$: $3.913 \cdot 36 \approx 141$ (in $\mathrm V$). It flows through $R_p$ in the *opposite* direction to before, so the sign is opposite.
4. (d) $\tau_2 = \dfrac{0.40}{40} = 0.010$ (in $\mathrm s$), $t = 0.010 \cdot \ln 100 \approx 0.046$ (in $\mathrm s$).
5. (e) $W = \dfrac{1}{2} \cdot 0.40 \cdot 3.913^2 \approx 3.06$ (in $\mathrm J$). The current through $R_p$ and $R_L$ is the same, so $3.06 \cdot \dfrac{36}{40} \approx 2.76$ (in $\mathrm J$) is released in $R_p$.
6. (f) Without $R_p$ the model predicts an unlimited voltage. In reality the current continues through a spark in the switch or through the capacitance between the turns.
7. Answer: $3.91\,\mathrm A$; $80\,\mathrm{ms}$; $141\,\mathrm V$ with the opposite sign, seven times the source voltage; $46\,\mathrm{ms}$; $2.76\,\mathrm J$.

### Task 3

a) State Thévenin's theorem with its conditions and prove it. b) Prove the three-number rule for a coil. c) Decide, with reasons, whether this is true: “An uncharged capacitor in a circuit with a resistive divider and one constant source reaches $90\,\%$ of the final voltage sooner if we double the source voltage.” d) Does the theorem on the three-number rule hold for a circuit with two capacitors?

**Rešitev:**

1. a) The theorem and its conditions are in the Explanation. The core of the proof: $GV = s$, $V^{\mathsf T}GV > 0$ for $V \ne 0$, so $V = G^{-1}s$. The dependence on the load current is linear: $U = U_\mathrm{Th} - R_\mathrm{Th}I$.
2. b) $U_\mathrm{Th} = R_\mathrm{Th}i + L\dot i$. With $i_\infty = U_\mathrm{Th}/R_\mathrm{Th}$ and $y = i - i_\infty$ we have $\dot y = -\frac{R_\mathrm{Th}}{L}y$, so $i = i_\infty + (i_0 - i_\infty)\,\mathrm e^{-t/\tau}$, $\tau = L/R_\mathrm{Th}$. Other quantities have the form $a + bi$.
3. c) Not true. The time to the fraction $0.9$ is $\tau\ln 10$, and $\tau = R_\mathrm{Th}C$ does not contain the source voltage. The voltage at every moment and the final voltage both double, so the fraction stays the same. But the circuit does reach a given voltage *in volts* sooner.
4. d) Not in general. Two independent capacitors give a system of two equations and usually a sum of two exponential terms. An exception is, for example, two capacitors in parallel, which to the circuit are a single one.

## Drugače: Z analogijo

Imagine two vessels of water. A tall tank with a constant water level is the source. Through a pipe packed with sand it fills a narrow cylinder.

- **Voltage** is the height of the water level, **charge** the volume of water in the cylinder, **capacitance** the cross-section of the cylinder.
- **The resistor** is the pipe with sand: the flow is proportional to the difference in levels.
- **Time constant:** a wide cylinder and a tightly packed pipe mean slow filling. The closer the two levels are, the slower the flow. This is where the exponential ending comes from.
- **A tank twice as high** drives twice the flow, but it has to fill the cylinder to twice the height, so the time to a given fraction is the same.
- **A coil** is a long pipe without sand in which water is flowing. Water has inertia. If you suddenly close the valve at the end, the pressure rises, like the voltage when an electromagnet is disconnected.

Where the comparison fails: charge comes with two signs, so a capacitor has no “bottom”, and sand is a good model of a resistor only for slow flow, when the flow is proportional to the pressure difference.

## Drugače: Bolj natančno

**An arbitrary input.** Let the source have a changing voltage $U_\mathrm{Th}(t)$. Every short interval $\mathrm dt'$ leaves a contribution on the capacitor, which then decays. By superposition, after a long time

$$u_C(t) = \int_{-\infty}^{t}U_\mathrm{Th}(t')\,\mathrm e^{-(t - t')/\tau}\,\frac{\mathrm dt'}{\tau}$$

So the capacitor remembers the last few $\tau$. If the signal is slow, $u_C$ follows it. If it is fast, we get the average, as in Task 1. The difference remains across the resistor; for a slow signal it is approximately $\tau\,\frac{\mathrm dU_\mathrm{Th}}{\mathrm dt}$, so the circuit *differentiates*. What this means for sinusoidal signals is explained in the next lesson.

**A real cable.** Resistance and capacitance are distributed along the length. Let them be $R'$ and $C'$ per metre; we neglect inductance and leakage. On a section $\mathrm dx$ we have $\frac{\partial u}{\partial x} = -R'i$ and $\frac{\partial i}{\partial x} = -C'\frac{\partial u}{\partial t}$, together

$$\frac{\partial u}{\partial t} = \frac{1}{R'C'}\,\frac{\partial^2u}{\partial x^2}$$

This is the diffusion equation, the same as for heat conduction. The characteristic time at a distance $\ell$ is $R'C'\ell^2$, so the pulse does not travel but spreads out. The square of the length, which we got with one resistor and one capacitor, remains.

## Drugače: Uporaba v stroki

**Superconducting magnets.** If a part of the winding loses its superconductivity, heat is released there. Large magnets therefore often use “detect and dump” protection: an external resistor connected across the terminals takes up most of the field energy. The calculation is Example 2: the current decays with the time constant $L/R$, the hot spot heats up only for a short time, and the limit is the voltage across the terminals.

**Measuring the Boltzmann constant.** From the tiny noise voltage of a resistor we can determine $k_B$. In a student version of the experiment the measurement has to take into account the capacitance of the switch box, the cables and the preamplifier input; the input alone contributes $25\,\mathrm{pF}$. Together with the resistor it forms an RC circuit, like our film on a cable, and reduces the measured voltage. The students measure it separately, in the same arrangement as in the experiment.

## Preveri se

? We measure the terminal voltage of four boxes at load currents of $0$, $1$ and $2\,\mathrm{mA}$ (made-up data). Which one *cannot* be made of resistors and constant independent sources alone?
- $6.0$; $5.0$; $4.0\,\mathrm V$
~ The voltage falls steadily, 1 V per milliamp. This is a 6 V source with 1 kΩ.
- $9.0$; $6.0$; $3.0\,\mathrm V$
~ A steep but steady fall only means a larger internal resistance, 3 kΩ.
+ $5.0$; $4.5$; $3.5\,\mathrm V$
- $2.0$; $2.0$; $2.0\,\mathrm V$
~ A horizontal line is also a straight line: an ideal source with zero internal resistance.
> A linear box gives the straight line $U = U_\mathrm{Th} - R_\mathrm{Th}I$. For the third box the first drop is $0.5\,\mathrm V$ and the second $1.0\,\mathrm V$, so it contains a nonlinear element.

? The graph shows the voltage across a capacitor after switching (made-up data). It starts at $2\,\mathrm V$ and approaches $10\,\mathrm V$. Read off the time constant in milliseconds.
:::risba graf
opis: Voltage across a capacitor against time. At time 0 it is 2 V, at 2 ms about 5.9 V, at 4 ms about 7.9 V, at 8 ms about 9.4 V, and then it approaches 10 V.
x: 0 .. 16 | 2 | t [ms]
y: 0 .. 11 | 1 | u [V]
črta: 0; 10 -> 16; 10 | siva črtkano
f: 10 - 8*exp(-x/3) | modra debelo
:::
= 3 ms | 2.7 do 3.3
~ 2.1 | This is the time to half of the way (6 V). The time constant is a little longer: after τ, 63% of the way has been covered.
~ 2.3 | Here the voltage is 6.3 V, which is 63% of the final value. But the curve starts at 2 V: after τ, 63% of the way has been covered and the voltage is 2 + 0.63 · 8 V.
~ 4 | Here the voltage is already almost 8 V and 74% of the way has been covered. After τ the voltage is 2 + 0.63 · 8 V, about 7 V.
> After the time $\tau$, $63\,\%$ of the way from $2$ to $10\,\mathrm V$ has been covered: $2 + 0.632 \cdot 8 \approx 7.06\,\mathrm V$. The curve reaches this value at $3\,\mathrm{ms}$.

? We discharge a superconducting magnet through an external resistor. We double the resistance of this resistor; the initial current stays the same. What happens?
- The initial voltage stays the same and the discharge takes twice as long.
~ That would be the case for a capacitor with a given voltage. For a coil the current is given.
+ The initial voltage doubles, the time constant halves and the energy released stays the same.
- The initial voltage doubles and twice as much energy is released.
~ The energy was stored in the field, ½Li², and does not depend on the resistor.
- The initial current through the resistor halves because the resistance is larger.
~ The current of a coil is continuous: immediately after switching, the whole initial current flows through the resistor.
> $U_0 = Ri_0$ and $\tau = L/R$. Their product $Li_0$ is constant.

? A source $U_0$ is connected through $R_1$ to the parallel combination of $R_2$ and $C$. A student is looking for $u_C(t)$ after the switch is closed. Which step is wrong?
- The capacitor was uncharged, so $u_C(0) = 0$.
~ This is correct: the voltage across a capacitor is continuous.
- After a long time no current flows through $C$, so $u_C(\infty) = U_0\frac{R_2}{R_1 + R_2}$.
~ This is correct: an ordinary voltage divider remains.
+ The charge arrives through $R_1$ and $R_2$, so $\tau = (R_1 + R_2)C$.
- The voltage has the form $u_C(\infty)\,(1 - \mathrm e^{-t/\tau})$.
~ The form is right. What is wrong is the value of τ from another step.
> With the source switched off, $R_1$ and $R_2$ are in parallel for the capacitor: $\tau = \frac{R_1R_2}{R_1 + R_2}\,C$.

? Put in order the steps for finding the current through a resistor after switching in a circuit with one capacitor.
1. From the conditions before switching, find the voltage across the capacitor.
2. Replace the capacitor by a source of this voltage and calculate the current through the resistor immediately after switching.
3. Besides this initial current, also find the current after a long time (capacitor open) and the time constant (sources switched off).
4. Substitute all three numbers into the exponential expression.
5. From the resulting expression calculate the current at the required time.
> $u_C$ is continuous, so you have to start with it. The current through a resistor can jump at switching; you get its initial value only from $u_C$.

:::simboli
U_0 | source voltage; for a coil the initial voltage across the resistor | | V
U_\mathrm{Th} | Thévenin voltage (open terminals) | | V
R_\mathrm{Th} | Thévenin resistance (sources switched off) | | \Omega
U | voltage at the terminals | U = U_\mathrm{Th} - R_\mathrm{Th}I | V
I | load current | | A
u, u_C | instantaneous voltage across the capacitor | | V
u_R, u_L | voltage across the resistor, across the coil | | V
u_0 | initial voltage | | V
u_+, u_- | highest and lowest voltage in the steady oscillation | | V
i, i_L | instantaneous current (through the coil) | | A
p | power absorbed by the element | p = ui | W
i_C | current into the capacitor | i_C = C\,\frac{\mathrm du_C}{\mathrm dt} | A
i_0 | initial current | | A
R, R_1, R_2, R_3 | resistance | | \Omega
R_x, R_V | resistance of the film, of the voltmeter | | \Omega
C | capacitance | | F
L | inductance | | H
\tau | time constant | \tau = R_\mathrm{Th}C | s | for a coil $L/R_\mathrm{Th}$
t, t' | time | | s
t_h | duration of half a period | | s
q | decay factor over half a period | q = \mathrm e^{-t_h/\tau} | –
x, x_0, x_\infty | any current or voltage: at time $t$, immediately after switching, after a long time | | | for the cable $x$ is the position
W | energy of the field | W = \frac{1}{2}Li_0^2 | J
G | node conductance matrix | | \Omega^{-1}
V | node potentials | V = G^{-1}s | V
\Delta V | potential difference across a resistor | | V
s | source currents into the nodes | | A
T | symbol for the transpose | |
R', C' | resistance and capacitance per metre of cable | | | $\Omega/\mathrm m$ and $\mathrm{F/m}$
e | base of natural logarithms | | –
d | symbol for the differential | |
:::

<<RACUN
vrednost: 20*30/50*0.25 | 3
vrednost: 12*10/22 | 5.4545
vrednost: 6*10/22 | 2.727
vrednost: 12*10/22*0.25 | 1.3636
vrednost: 4.5*500/750 | 3
vrednost: (4.5-3.6)/3.6 | 0.25
vrednost: 4*ln(20) | 11.98
vrednost: 2*100^2/2 | 10000
vrednost: 8*(1-exp(-1)) | 5.057
vrednost: (5.057+4*0.3679)/12 | 0.544
vrednost: 5.057/16 | 0.316
vrednost: 4+8*ln(5.057) | 16.97
vrednost: 0.25*5.057^2*0.75 | 4.795
vrednost: 8/ln(2.5) | 8.731
vrednost: 1/(1/8.7309-1/10) | 68.8
vrednost: 1/(1/(8.7309*1.01)-1/10) | 74.62
vrednost: 5/(1+exp(-1)) | 3.655
vrednost: 5*exp(-1)/(1+exp(-1)) | 1.345
vrednost: 5*(1-exp(-0.02))/(1+exp(-0.02)) | 0.05
vrednost: 20*3.6/4.6/4 | 3.913
vrednost: 0.4/(4+36/37) | 0.0804
vrednost: 3.913*36 | 140.9
vrednost: 0.01*ln(100) | 0.0461
vrednost: 0.2*3.913^2*36/40 | 2.756
vrednost: 2+8*(1-exp(-1)) | 7.057
enako: 5*(1-q^2)/(1+q) | 5*(1-q)
odvod: a+(b-a)*exp(-t/k) | t | -(b-a)*exp(-t/k)/k
integral: exp(-(t-s)/k)/k | s | 0 | t | 1-exp(-t/k)
>>
