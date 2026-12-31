---
izvirnik: e32eef7ba77e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a summer car journey, a splitter is plugged into the $12\,\text{V}$ socket. The socket is protected by a fuse, say one rated at $15\,\text{A}$. The satnav and the cool box are already plugged into the splitter. Maja plugs in a phone charger too and reassures her brother: “Every device has its own resistance. More devices, more resistance, so less current. The fuller the splitter, the safer it is.”

It sounds logical. But is it true? If it were, a fuse would never blow because of too many devices. Yet that is exactly what happens. The truth is just the opposite: every new device in the splitter *reduces* the total resistance and *increases* the current.

How is this possible? The answer comes from **Kirchhoff's laws** and the difference between **series and parallel connection**. And with **electric power** we calculate how much energy per second each device uses.

## Razlaga

**1. First an example: the satnav and the cool box.** In the splitter both devices are connected to the same two wires, which lead to the car battery. The satnav has a resistance of $24\,\Omega$, the cool box $3\,\Omega$.

:::risba skica
opis: A car battery with a voltage of 12 V and two loads connected in parallel between junctions A (top) and B (bottom): a satnav with a resistance of 24 Ω and a cool box with a resistance of 3 Ω. A current of 4.5 A flows from the battery into junction A. At A it splits into 0.5 A through the satnav and 4 A through the cool box. At B the currents join again.
območje: -3; -0,5 .. 24; 10,5
črta: 2; 5,5 -> 2; 9 -> 17; 9 -> 17; 6
črta: 17; 4 -> 17; 1 -> 2; 1 -> 2; 4,5
črta: 8; 9 -> 8; 6
črta: 8; 4 -> 8; 1
črta: 1; 5,5 -> 3; 5,5 | debelo
črta: 1,5; 4,5 -> 2,5; 4,5 | debelo
napis: 1; 5 | 12 V | levo
napis: 3,1; 5,9 | + | desno
pravokotnik: 7,4; 4 .. 8,6; 6 | ozadje
pravokotnik: 16,4; 4 .. 17,6; 6 | ozadje
napis: 8,8; 5,8 | satnav | desno
napis: 8,8; 4,2 | 24 Ω | desno
napis: 17,8; 5,8 | cool box | desno
napis: 17,8; 4,2 | 3 Ω | desno
puščica: 3,5; 9 -> 6,5; 9 | 4,5 A | nad
puščica: 10; 9 -> 14; 9 | 4 A | nad
puščica: 8; 8,6 -> 8; 6,6 | 0,5 A | desno
točka: 8; 9 | A | nad
točka: 8; 1 | B | pod
:::

Because both devices are connected directly to the battery, each has a voltage of $12\,\text{V}$. We get the current through each from Ohm's law:

$$I_N = \frac{12}{24} = 0.5\,\text{A}$$

$$I_T = \frac{12}{3} = 4\,\text{A}$$

Both currents come from the battery along the same wire to point A, so $0.5 + 4 = 4.5\,\text{A}$ flows along this wire. The battery “sees” a single device which draws $4.5\,\text{A}$ at $12\,\text{V}$. Its resistance is

$$R = \frac{12}{4.5} \approx 2.67\,\Omega$$

This is *less* than $3\,\Omega$, even though we added a device. The satnav has not blocked anything; it has opened an extra path for the current.

**2. Kirchhoff's first law (the junction rule).** Point A is a **junction**: a point where at least three conductors meet. The part of a circuit between two junctions is a **branch**. What would happen if more charge flowed into a junction than flowed out of it? Charge would accumulate there and repel new charge flowing in, so the currents quickly become equal. So charge does not build up in a junction and does not disappear:

$$\sum I_{\text{in}} = \sum I_{\text{out}}$$

$4.5\,\text{A}$ flows into A, and $0.5\,\text{A} + 4\,\text{A}$ flows out.

**3. Parallel connection.** Devices are connected in **parallel** when they are all connected to the same two junctions. We generalise the car example in three steps:

- The voltage is the same across all branches: $U = U_1 = U_2$.
- The currents add up: $I = I_1 + I_2$.
- Because $I_k = \dfrac{U}{R_k}$, it follows that $\dfrac{U}{R} = \dfrac{U}{R_1} + \dfrac{U}{R_2}$. We divide by $U$:

$$\frac{1}{R} = \frac{1}{R_1} + \frac{1}{R_2}$$

The resistance $R$ is the **equivalent resistance**: a single resistor that would draw the same current from the source as the whole combination. For two resistors we can also write $R = \dfrac{R_1 R_2}{R_1 + R_2}$; for the car $\dfrac{24 \cdot 3}{27} \approx 2.67\,\Omega$, as above.

:::premisli
Can the equivalent resistance of a parallel connection ever be larger than the smallest individual resistance? Give a reason without calculating.
---
No. The branch with the smallest resistance on its own already draws a current of $\dfrac{U}{R_{\min}}$. Every other branch *adds* something to this current, so the total current is larger and the equivalent resistance $\dfrac{U}{I}$ is smaller than $R_{\min}$. That is why Maja is wrong: the phone charger is a third branch, which increases the total current even more.
:::

**4. Series connection.** Resistors are connected in **series** when they come one after another with no junction between them. The charge has a single path.

- The current is the same everywhere: $I = I_1 = I_2$. Current is not “used up” in the resistors.
- The voltages add up: $U = U_1 + U_2$.
- Total resistance: $R = R_1 + R_2 + \dots$

If one element breaks the circuit, no current flows anywhere.

Why do the voltages add up? A **loop** is a closed path along the branches of a circuit. Every charge $e$ gains energy $eU$ at the source and gives it up on its way through the loads. When it returns to the start, it has given up everything it gained. This is **Kirchhoff's second law (the loop rule)**:

$$U_{\text{source}} = U_1 + U_2 + \dots$$

The law holds for every loop, including a loop with several sources and parallel branches. Choose a direction in which to go round. At a source that you cross from − to +, you add the voltage (a “rise”). At a load that you cross in the direction of the current, you subtract it (a “drop”). The sum is zero.

Because the current through both resistors is the same, we have $IR = IR_1 + IR_2$, and hence $R = R_1 + R_2$.

:::premisli
Two identical bulbs glow, connected in series to a battery. You bypass the second one with a wire that has almost zero resistance. Predict: what happens to the two bulbs?
---
The current goes along the wire past the second bulb, so that bulb goes out. The total resistance drops to almost the resistance of the first bulb, and the current increases. The first bulb now has the full voltage of the source instead of half of it, so it glows more brightly.
:::

:::risba skica
opis: Two circuits with the same battery U and two resistors; the longer plate of the battery is the positive terminal. On the left a series connection: R₁ and R₂ come one after another on the same wire, and the current I has a single path. On the right a parallel connection: R₁ and R₂ are in two branches between junctions A and B; the current I splits into I₁ and I₂ at A and joins again at B.
območje: 0; -2,8 .. 22; 10
črta: 1; 2 -> 1; 8 -> 10; 8 -> 10; 2 -> 6; 2
črta: 5; 2 -> 1; 2
pravokotnik: 2,5; 7,4 .. 4,5; 8,6 | ozadje
pravokotnik: 6,5; 7,4 .. 8,5; 8,6 | ozadje
napis: 3,5; 8,6 | R_1 | nad
napis: 7,5; 8,6 | R_2 | nad
črta: 5; 1,2 -> 5; 2,8 | debelo
črta: 6; 1,6 -> 6; 2,4 | debelo
napis: 5,5; 1 | U | pod
napis: 4,8; 3 | + | levo
puščica: 10; 6,5 -> 10; 3,5 | I | levo
napis: 5,5; -2 | series
črta: 14; 5 -> 14; 8 -> 19; 8 -> 19; 5
črta: 14; 5 -> 19; 5
črta: 14; 5 -> 12; 5 -> 12; 2 -> 15,5; 2
črta: 16,5; 2 -> 21; 2 -> 21; 5 -> 19; 5
pravokotnik: 15,5; 7,4 .. 17,5; 8,6 | ozadje
pravokotnik: 15,5; 4,4 .. 17,5; 5,6 | ozadje
napis: 16,5; 8,6 | R_1 | nad
napis: 16,5; 5,6 | R_2 | nad
točka: 14; 5 | A | pod levo
točka: 19; 5 | B | pod desno
črta: 15,5; 1,2 -> 15,5; 2,8 | debelo
črta: 16,5; 1,6 -> 16,5; 2,4 | debelo
napis: 16; 1 | U | pod
napis: 15,3; 3 | + | levo
puščica: 12; 2,4 -> 12; 4,6 | I | levo
puščica: 14; 5,6 -> 14; 7,6 | I_1 | levo
puščica: 17,7; 5 -> 18,6; 5 | I_2 | pod
napis: 16,5; -2 | parallel
:::

| Quantity | Series | Parallel |
|---|---|---|
| current | the same everywhere | $I = I_1 + I_2$ |
| voltage | $U = U_1 + U_2$ | the same everywhere |
| total resistance | larger than each one | smaller than each one |
| one element fails | all go out | the others keep working |

The graph below compares the two connections. The first resistor has $R_1 = 10\,\Omega$, and we vary the second one ($R_2$) along the axis. At $R_2 = 10\,\Omega$ the series resistance is $20\,\Omega$ and the parallel one $5\,\Omega$. In the app, move the $R_1$ slider from the smallest to the largest value and watch the lower curve: it always stays below both dashed lines, i.e. below $R_1$ and below $R_2$.

:::risba graf
opis: Total resistance of two resistors against R₂, when R₁ = {a} Ω. The upper line is the series connection, R₁ + R₂. The lower curve is the parallel connection. The dashed lines show the values of R₁ and R₂. At R₂ = 10 Ω the series resistance is {a+10} Ω, the parallel one {a*10/(a+10):.1} Ω.
x: 0 .. 40 | 5 | R_2 (Ω)
y: 0 .. 55 | 10 | R (Ω)
višina: 250
drsnik: a | 8 .. 20 | 1 | 10 | resistance of the first resistor in ohms
f: a + x | modra debelo | 0 .. 30
f: a*x/(a+x) | oranžna debelo | 0 .. 30
f: a | siva črtkano | 0 .. 30
f: x | siva črtkano | 0 .. 30
točka: 10; a + 10
točka: 10; a*10/(a+10)
napis: 30,5; a + 30 | series | desno
napis: 22; a*22/(a+22) | parallel | pod
napis: 30,5; a | R_1 | desno
napis: 30,5; 30 | R_2 | desno
podnapis: R₁ = {a} Ω. At R₂ = 10 Ω: series {a+10} Ω, parallel {a*10/(a+10):.1} Ω.
:::

**5. Electric power.** Power tells us how much electrical work is done (how much energy is converted) in one second. Voltage is work per unit of charge and current is charge per second, so their product is work per second:

$$P = U \cdot I$$

With Ohm's law ($U = IR$) we also get the forms

$$P = I^2 R \qquad P = \frac{U^2}{R}$$

The unit is the watt: $1\,\text{W} = 1\,\text{V} \cdot 1\,\text{A}$. The work done (energy used) is $A = P \cdot t$. The cool box from the car has a power of $P = 12 \cdot 4 = 48\,\text{W}$.

The form $P = \dfrac{U^2}{R}$ tells us what happens with two identical heaters on the same battery. The resistance of a heating wire is almost constant (for a filament bulb it would not be). In series the total resistance is $2R$, in parallel $\dfrac{R}{2}$, four times smaller. So the parallel power is four times larger. On the graph $R = 6\,\Omega$: at $12\,\text{V}$ the heaters give $12\,\text{W}$ in series and $48\,\text{W}$ in parallel. In the app, change the resistance of the heater and check that the ratio stays $4$.

:::risba graf
opis: Total power of two identical heaters with constant resistance R = {r} Ω against the battery voltage. Lower dashed curve: series connection, P = U²/(2R). Upper solid curve: parallel connection, P = 2U²/R. At 12 V the series power is {72/r} W, the parallel power {288/r} W, four times as much.
x: 0 .. 15 | 2 | U (V)
y: 0 .. 80 | 10 | P (W)
drsnik: r | 4 .. 12 | 2 | 6 | resistance of one heater in ohms
f: x^2/(2*r) | modra debelo črtkano | 0 .. 13
f: 2*x^2/r | oranžna debelo | 0 .. 13
točka: 12; 72/r | {72/r} W | nad levo
točka: 12; 288/r | {288/r} W | levo
podnapis: Solid line: parallel. Dashed line: series. Resistance of one heater R = {r} Ω.
:::

**6. A plan for solving.** Find the parts that are purely series or purely parallel and replace them with a single resistance. From the equivalent resistance calculate the total current, and then step by step the voltages and currents in the individual parts.

You cannot reduce a circuit with sources in several branches to a single resistance. In that case you calculate directly with Kirchhoff's laws:

1. Assign an unknown current to each branch and choose a direction for it (an arrow).
2. Write down the first law for the junction.
3. Write down the second law for as many loops as there are equations still missing. For two junctions and three branches this is two loops; the third loop around everything gives no new equation.
4. Solve the system of equations. If a current comes out negative, it flows in the direction opposite to the chosen arrow.

## Rešeni primeri

### Example 1 (easier): series connection

Resistors $R_1 = 20\,\Omega$ and $R_2 = 40\,\Omega$ are connected in series to a battery with a voltage of $12\,\text{V}$. What is the current and what are the voltages across the resistors?

**Podatki:** $R_1 = 20\,\Omega$, $R_2 = 40\,\Omega$ (series connection), $U = 12\,\text{V}$
**Iščemo:** current $I$ and voltages $U_1$ and $U_2$

:::formula
Series connection: $R = R_1 + R_2$, $I = \dfrac{U}{R}$, $U_1 = I R_1$, $U_2 = I R_2$
:::

**Rešitev:**

1. In a series connection the resistances add up: $R = 20 + 40 = 60\,\Omega$.
2. Total current: $I = \dfrac{U}{R} = \dfrac{12}{60} = 0.2\,\text{A}$. The current is the same throughout the circuit.
3. Voltages: $U_1 = I R_1 = 0.2 \cdot 20 = 4\,\text{V}$ and $U_2 = I R_2 = 0.2 \cdot 40 = 8\,\text{V}$.
4. We check with Kirchhoff's second law: $U_1 + U_2 = 4 + 8 = 12\,\text{V}$, which is equal to the voltage of the source. ✓
5. Answer: the current is $0.2\,\text{A}$, and the voltages across the resistors are $4\,\text{V}$ and $8\,\text{V}$. The larger resistor has the larger voltage drop, because at the same current $U_k = I R_k$ is proportional to the resistance.

:::risba skica
opis: The series connection from Example 1. A 12 V battery and resistors of 20 Ω and 40 Ω one after another. A current of 0.2 A flows through both. The voltage across the 20 Ω resistor is 4 V, across the 40 Ω resistor 8 V; 12 V together.
območje: -1; 1 .. 22; 10
črta: 2; 4,5 -> 2; 8 -> 20; 8 -> 20; 2 -> 2; 2 -> 2; 3,5
črta: 1; 4,5 -> 3; 4,5 | debelo
črta: 1,5; 3,5 -> 2,5; 3,5 | debelo
napis: 3,2; 4 | 12 V | desno
napis: 0,8; 4,9 | + | levo
pravokotnik: 6; 7,4 .. 9; 8,6 | ozadje
pravokotnik: 13; 7,4 .. 16; 8,6 | ozadje
napis: 7,5; 8,8 | 20 Ω | nad
napis: 14,5; 8,8 | 40 Ω | nad
napis: 7,5; 7,2 | 4 V | pod
napis: 14,5; 7,2 | 8 V | pod
puščica: 20; 6,5 -> 20; 3,5 | 0,2 A | levo
:::

### Example 2: a motorhome at a campsite

At a campsite a motorhome is connected to the mains voltage of $230\,\text{V}$. An electric kettle with a power of $2000\,\text{W}$ and a heater with a power of $1000\,\text{W}$, connected in parallel, are running at the same time. What current flows along the cable to the motorhome and what is the equivalent resistance?

**Podatki:** $U = 230\,\text{V}$ (parallel connection), $P_1 = 2000\,\text{W}$, $P_2 = 1000\,\text{W}$
**Iščemo:** total current $I$ and equivalent resistance $R$

:::formula
$I_k = \dfrac{P_k}{U}$, $I = I_1 + I_2$, $R = \dfrac{U}{I}$
:::

**Rešitev:**

1. In parallel each device has the full voltage of $230\,\text{V}$, so we get the current of each from $P = UI$: $I_1 = \dfrac{2000}{230} \approx 8.70\,\text{A}$ and $I_2 = \dfrac{1000}{230} \approx 4.35\,\text{A}$.
2. By Kirchhoff's first law the currents add up at the junction: $I \approx 8.70 + 4.35 = 13.05\,\text{A}$. More precisely: $I = \dfrac{3000}{230} \approx 13.04\,\text{A}$ (the difference is due only to rounding).
3. Equivalent resistance: $R = \dfrac{U}{I} = \dfrac{230^2}{3000} \approx 17.6\,\Omega$, because $\dfrac{U}{I} = \dfrac{U^2}{P}$.
4. We check: the kettle alone has $\dfrac{230^2}{2000} = 26.45\,\Omega$. The equivalent resistance is smaller, as it must be for a parallel connection. ✓
5. Say the connection at the campsite is protected by a $10\,\text{A}$ circuit breaker. The current of $13\,\text{A}$ is larger, so the breaker trips. The largest permitted power is $P = U I = 230 \cdot 10 = 2300\,\text{W}$. Each device on its own is below this limit, but both must not run at the same time.
6. Answer: approximately $13\,\text{A}$ flows along the cable, and the equivalent resistance is approximately $17.6\,\Omega$.

### Example 3 (harder): a mixed connection

Resistor $R_1 = 10\,\Omega$ is connected in series with a parallel combination of resistors $R_2 = 30\,\Omega$ and $R_3 = 60\,\Omega$. The source has a voltage of $24\,\text{V}$. Calculate the current through each resistor and the power at $R_1$.

**Podatki:** $R_1 = 10\,\Omega$ (in series with the parallel combination), $R_2 = 30\,\Omega$, $R_3 = 60\,\Omega$ (parallel), $U = 24\,\text{V}$
**Iščemo:** currents $I_1$, $I_2$, $I_3$ and power $P_1$ at $R_1$

:::formula
Parallel part: $R_{23} = \dfrac{R_2 R_3}{R_2 + R_3}$; total resistance $R = R_1 + R_{23}$; $I = \dfrac{U}{R}$; $U_1 = I R_1$, $U_{23} = U - U_1$; $I_2 = \dfrac{U_{23}}{R_2}$, $I_3 = \dfrac{U_{23}}{R_3}$; $P_1 = I^2 R_1$
:::

**Rešitev:**

1. **Parallel part.** $R_{23} = \dfrac{30 \cdot 60}{30 + 60} = 20\,\Omega$.
2. **Total resistance.** This part is in series with $R_1$: $R = 10 + 20 = 30\,\Omega$.
3. **Total current.** $I = \dfrac{24}{30} = 0.8\,\text{A}$. This current flows through $R_1$, because it is in series with the rest.
4. **Voltage across $R_1$.** $U_1 = 0.8 \cdot 10 = 8\,\text{V}$.
5. **Voltage across the parallel part.** By Kirchhoff's second law: $U_{23} = 24 - 8 = 16\,\text{V}$. We check: $0.8 \cdot 20 = 16\,\text{V}$. ✓
6. **Currents in the branches.** $I_2 = \dfrac{16}{30} \approx 0.53\,\text{A}$ and $I_3 = \dfrac{16}{60} \approx 0.27\,\text{A}$. The sum is $0.8\,\text{A}$, which agrees with Kirchhoff's first law. ✓
7. **Power at $R_1$.** $P_1 = I^2 R_1 = 0.8^2 \cdot 10 = 0.64 \cdot 10 = 6.4\,\text{W}$.
8. **Answer.** The current through $R_1$ is $0.8\,\text{A}$, through $R_2$ approximately $0.53\,\text{A}$, and through $R_3$ approximately $0.27\,\text{A}$. The power at $R_1$ is $6.4\,\text{W}$.

:::risba skica
opis: The mixed connection from Example 3. A 24 V source, resistor R₁ = 10 Ω in series, then junction A, where the current of 0.8 A splits into two branches: R₂ = 30 Ω with a current of 0.53 A and R₃ = 60 Ω with a current of 0.27 A. At junction B (bottom right, where the branch with R₃ joins the right-hand wire) the currents join. Across R₁ there are 8 V, between A and B 16 V.
območje: -1; -1 .. 30; 13
črta: 1; 6 -> 1; 11 -> 22; 11 -> 22; 0 -> 1; 0 -> 1; 5
črta: 12; 11 -> 12; 3,5 -> 22; 3,5
črta: 0; 6 -> 2; 6 | debelo
črta: 0,5; 5 -> 1,5; 5 | debelo
napis: 2,2; 5,5 | 24 V | desno
pravokotnik: 3,5; 10,4 .. 6,5; 11,6 | ozadje
napis: 5; 11,8 | R_1 = 10 Ω | nad
napis: 5; 10,2 | 8 V | pod
puščica: 7; 11 -> 10,5; 11 | 0,8 A | pod
pravokotnik: 15,5; 10,4 .. 18,5; 11,6 | ozadje
pravokotnik: 15,5; 2,9 .. 18,5; 4,1 | ozadje
napis: 17; 11,8 | R_2 = 30 Ω | nad
puščica: 13; 11 -> 15,2; 11 | 0,53 A | pod
napis: 17; 4,3 | R_3 = 60 Ω | nad
puščica: 13; 3,5 -> 15,2; 3,5 | 0,27 A | pod
točka: 12; 11 | A | nad
točka: 22; 3,5 | B | desno
napis: 23; 7 | U_{AB} = 16 V | desno
napis: 2,2; 6,6 | + | desno
:::

### Example 4 – now it's your turn

On a bus there is a charging station next to the seat with a $5\,\text{V}$ output. Two phones are connected to it in parallel: a phone with navigation switched on, which draws $2\,\text{A}$, and your sister's phone, which charges at $1\,\text{A}$. How much energy does the station supply in one hour of travel?

**Podatki:** $U = 5\,\text{V}$ (parallel connection), $I_1 = 2\,\text{A}$, $I_2 = 1\,\text{A}$, $t = 1\,\text{h} = 3600\,\text{s}$
**Iščemo:** energy (work) $A$

:::formula
$I = I_1 + I_2$, $P = U \cdot I$, $A = P \cdot t$
:::

**Rešitev:**

1. The devices are connected in parallel, so both have a voltage of $5\,\text{V}$.
2. Total current by Kirchhoff's first law: $I = 2\,\text{A} + 1\,\text{A} = 3\,\text{A}$. Why: the currents of the two branches join at the junction of the station.
3. Now it's your turn: calculate the total power and then the energy in one hour.

:::premisli
What is the energy?
---
$P = U \cdot I = 5\,\text{V} \cdot 3\,\text{A} = 15\,\text{W}$, then $A = P \cdot t = 15\,\text{W} \cdot 3600\,\text{s} = 54\,000\,\text{J}$. In one hour the station supplies $54\,000\,\text{J}$ of energy.
:::

### Example 5 (harder): a circuit with two sources

There are three branches between junctions A and B. In the left one there is a source with a voltage of $U_{\text{v1}} = 12\,\text{V}$ and a resistor $R_1 = 3\,\Omega$, in the middle one a resistor $R_3 = 6\,\Omega$, in the right one a source with a voltage of $U_{\text{v2}} = 10\,\text{V}$ and a resistor $R_2 = 2\,\Omega$. The positive terminals of both sources face junction A. Calculate the current in each branch.

:::risba skica
opis: A circuit with three branches between junctions A (top centre) and B (bottom centre). Left branch: at the bottom a 12 V source with its positive terminal at the top, above it resistor R₁ = 3 Ω; current I₁ flows along the top wire towards A. Middle branch: resistor R₃ = 6 Ω, current I₃ flows down from A to B. Right branch: at the bottom a 10 V source with its positive terminal at the top, above it resistor R₂ = 2 Ω; current I₂ flows along the top wire towards A.
območje: -8; -1,5 .. 34; 11,5
črta: 2; 10 -> 26; 10
črta: 2; 0 -> 26; 0
črta: 2; 10 -> 2; 8,5
pravokotnik: 1,4; 6,5 .. 2,6; 8,5 | ozadje
črta: 2; 6,5 -> 2; 4,5
črta: 1; 4,5 -> 3; 4,5 | debelo
črta: 1,5; 3,5 -> 2,5; 3,5 | debelo
črta: 2; 3,5 -> 2; 0
napis: 2,8; 7,5 | R_1 = 3 Ω | desno
napis: 0,8; 4 | 12 V | levo
napis: 3,1; 4,9 | + | desno
črta: 14; 10 -> 14; 6
pravokotnik: 13,4; 4 .. 14,6; 6 | ozadje
črta: 14; 4 -> 14; 0
napis: 14,8; 5 | R_3 = 6 Ω | desno
puščica: 14; 9,5 -> 14; 7 | I_3 | desno
črta: 26; 10 -> 26; 8,5
pravokotnik: 25,4; 6,5 .. 26,6; 8,5 | ozadje
črta: 26; 6,5 -> 26; 4,5
črta: 25; 4,5 -> 27; 4,5 | debelo
črta: 25,5; 3,5 -> 26,5; 3,5 | debelo
črta: 26; 3,5 -> 26; 0
napis: 25,2; 7,5 | R_2 = 2 Ω | levo
napis: 27,2; 4 | 10 V | desno
napis: 24,9; 4,9 | + | levo
puščica: 5; 10 -> 9; 10 | I_1 | nad
puščica: 23; 10 -> 19; 10 | I_2 | nad
točka: 14; 10 | A | nad
točka: 14; 0 | B | pod
:::

**Podatki:** $U_{\text{v1}} = 12\,\text{V}$, $R_1 = 3\,\Omega$ (left branch), $R_3 = 6\,\Omega$ (middle branch), $U_{\text{v2}} = 10\,\text{V}$, $R_2 = 2\,\Omega$ (right branch), positive terminals of the sources facing A
**Iščemo:** currents $I_1$, $I_2$ and $I_3$

:::formula
First law for junction A: $I_1 + I_2 = I_3$. Second law for each loop: the sum of the rises at the sources is equal to the sum of the drops $IR$ across the resistors.
:::

**Rešitev:**

1. We choose the current directions as in the picture: $I_1$ and $I_2$ flow through the sources from − to + towards A, $I_3$ from A down towards B. Three unknowns need three equations.
2. Junction A, equation: $I_1 + I_2 = I_3$.
3. Left loop ($U_{\text{v1}}$, $R_1$, $R_3$), going up the left branch and down the middle one; we add the voltage at the source and subtract it across the resistors in the direction of the current. Equation: $12\,\text{V} - 3\,\Omega \cdot I_1 - 6\,\Omega \cdot I_3 = 0$.
4. Right loop ($U_{\text{v2}}$, $R_2$, $R_3$), going up the right branch and down the middle one. Equation: $10\,\text{V} - 2\,\Omega \cdot I_2 - 6\,\Omega \cdot I_3 = 0$.
5. From the loop equations we express (currents in amperes): $I_1 = 4 - 2\,I_3$ and $I_2 = 5 - 3\,I_3$. We substitute into the junction equation and get the equation $4 - 2\,I_3 + 5 - 3\,I_3 = I_3$, so $6\,I_3 = 9$ and $I_3 = 1.5\,\text{A}$.
6. Going back: $I_1 = 4\,\text{A} - 2 \cdot 1.5\,\text{A} = 1\,\text{A}$ and $I_2 = 5\,\text{A} - 3 \cdot 1.5\,\text{A} = 0.5\,\text{A}$. All the currents are positive, so they flow in the chosen directions.
7. Check with the voltage between A and B: along the middle branch $U_{AB} = 1.5\,\text{A} \cdot 6\,\Omega = 9\,\text{V}$; along the left $12\,\text{V} - 1\,\text{A} \cdot 3\,\Omega = 9\,\text{V}$; along the right $10\,\text{V} - 0.5\,\text{A} \cdot 2\,\Omega = 9\,\text{V}$. ✓
8. Answer: $I_1 = 1\,\text{A}$, $I_2 = 0.5\,\text{A}$, and $I_3 = 1.5\,\text{A}$ flows through $R_3$. Both sources supply energy, the stronger one more.

## Pogoste napake

- **“More loads, more resistance.”** Maja's idea: every load adds resistance, so the resistances add up. This holds only in series. In parallel every load adds a new path, so the total resistance is smaller than the smallest one. Check: if you get a result larger than the smallest resistance for a parallel connection, you have made a mistake.
- **Forgetting to invert.** “$\dfrac{1}{20} + \dfrac{1}{30} = \dfrac{5}{60}$, so $R = \dfrac{5}{60}\,\Omega$.” You have calculated $\dfrac{1}{R}$, not $R$. Invert the fraction at the end: $R = \dfrac{60}{5} = 12\,\Omega$.
- **The same current in a parallel connection.** “Both branches are on the same source, so the same current flows through both.” It is the *voltage* that is the same; by Ohm's law the current is $\dfrac{U}{R_k}$, so more flows along the branch with the smaller resistance. The current is the same in a series connection, where the voltage is divided.
- **The wrong sign at a junction.** “$2\,\text{A}$ flows into the junction, $0.5\,\text{A}$ and $0.7\,\text{A}$ flow out, so $3.2\,\text{A}$ flows along the third wire.” You added all the currents regardless of direction. Those flowing in go on one side of the equation, those flowing out on the other: $2 = 0.5 + 0.7 + I_3$.
- **Mixing up power and energy.** “A $2000\,\text{W}$ heater uses $2000\,\text{J}$ in one hour.” The watt tells us the energy *per second*; the energy used is $A = P \cdot t$ in joules ($1\,\text{J} = 1\,\text{W}\cdot\text{s}$). When doing this, convert the time to seconds: $2000\,\text{W} \cdot 1\,\text{h}$ is not $2000\,\text{J}$ but $2000 \cdot 3600\,\text{J}$.

## Povzetek

- Kirchhoff's first law: the sum of the currents flowing into a junction is equal to the sum of those flowing out.
- Kirchhoff's second law: in a closed loop the voltage of the source is equal to the sum of the voltage drops.
- Series: same current, $U = U_1 + U_2$, $R = R_1 + R_2$.
- Parallel: same voltage, $I = I_1 + I_2$, $\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$; every new branch reduces the total resistance.
- Power: $P = UI = I^2 R = \dfrac{U^2}{R}$, work $A = Pt$.
- Mixed connection: first simplify to the equivalent resistance, then work back towards the individual parts.
- A circuit with several sources: choose the current directions, write down the first law for the junction and the second law for enough loops; a negative current flows in the opposite direction.

## Drugače: Z analogijo

Picture a ski area on the map of a ski resort. The skiers are charges, and the number of skiers passing by per minute is the current. Altitude is like electric potential, and a difference in altitude is like voltage.

**The ski lift is the source.** It raises every skier by the same height, just as a source gives every charge the same energy per unit of charge.

**A fork in the piste is a junction.** As many skiers per minute as arrive at the fork leave along the two pistes together. Nobody disappears. This is Kirchhoff's first law.

**Two pistes from the top to the valley are a parallel connection.** Both cover the same difference in altitude, just as parallel branches have the same voltage. If the lift keeps taking everyone up, more skiers per minute reach the valley with two pistes than with one, even if the second piste is narrow: a new path reduces the total resistance.

**The circuit lift–piste–lift is a loop.** Anyone who returns to the same place has descended in total as much height as the lift raised them, no matter which piste they took. If a piste leads down two steep sections one after another, the height drops add up. This is Kirchhoff's second law.

**The limits of the analogy.** For voltage (height) the analogy holds exactly, for resistance only approximately. In a ski area the flow through two narrow places in series is determined mainly by the narrower one. With resistors, however, each contributes its share, so the resistances add up. One more difference: in a ski area the flow is also limited by the lift, which takes up only so many skiers per minute, so a second piste to the valley does not bring down more people than the lift can manage. A source in a circuit has almost no such limit, so a new branch really does increase the total current.

## Drugače: Bolj natančno

**Several identical resistors.** For $n$ identical resistors of resistance $R_0$ a series connection gives $n R_0$. In parallel $\dfrac{1}{R} = \dfrac{n}{R_0}$, so $R = \dfrac{R_0}{n}$. Three resistors of $10\,\Omega$ each in parallel give $\dfrac{10}{3} \approx 3.33\,\Omega$.

**Voltage divider.** In a series connection the current is $I = \dfrac{U}{R_1 + R_2}$, so the voltage across the first resistor is

$$U_1 = U \cdot \frac{R_1}{R_1 + R_2}$$

The voltage of the source is divided in the ratio of the resistances. In Example 1: $U_1 = 12 \cdot \dfrac{20}{60} = 4\,\text{V}$, without calculating the current.

**Where the power formula comes from.** Electric voltage is work per unit of charge: $U = \dfrac{A}{e}$ (here $e$ denotes the charge that flows). Current is $I = \dfrac{e}{t}$. Power is work per unit of time: $P = \dfrac{A}{t} = \dfrac{U e}{t} = U I$.

**Conservation of energy.** The power supplied by the source is the sum of the powers of all the loads. For a series connection: $UI = U_1 I + U_2 I$, which is exactly Kirchhoff's second law multiplied by the current. For a parallel one: $UI = UI_1 + UI_2$, which is the first law multiplied by the voltage. In the car example: $12 \cdot 4.5 = 54\,\text{W}$, which is $6\,\text{W}$ for the satnav and $48\,\text{W}$ for the cool box. A $15\,\text{A}$ fuse allows at most $12 \cdot 15 = 180\,\text{W}$. The satnav and the cool box are below the limit, but with three extra cool boxes it would be $54 + 3 \cdot 48 = 198\,\text{W}$ and the fuse would blow. So Maja's splitter is not “safer” when she fills it up.

## Preveri se

? In the car Maja plugs two devices into the splitter, so she connects them in parallel. Which statement about a parallel connection is correct?
- The same current flows through all the devices.
~ The current is the same in a series connection. In parallel the current splits, and more of it flows along the branch with the smaller resistance.
+ The voltage across all the devices is the same.
- The total resistance is the sum of the individual resistances.
~ Adding resistances holds for a series connection. In parallel the total resistance is smaller than the smallest one.
- If one device fails, all of them stop working.
~ This happens in a series connection with a single path. In parallel the other branches keep working.
> All the devices are connected to the same two junctions, so there is the same voltage between their ends.

? From the drawing of the junction read off the known currents and calculate the current $I_3$ in amperes.
:::risba skica
opis: A junction where four conductors meet. A current of 2 A flows into the junction from the left. 0.5 A flows out upwards, 0.7 A flows out to the right. An unknown current I₃ flows out downwards.
območje: 0; 0 .. 10; 10
črta: 1; 5 -> 9; 5
črta: 5; 1 -> 5; 9
krog: 5; 5 | 0,25 | polno
puščica: 1,5; 5 -> 4; 5 | 2 A | nad
puščica: 5; 6 -> 5; 8,5 | 0,5 A | desno
puščica: 6; 5 -> 8,5; 5 | 0,7 A | nad
puščica: 5; 4 -> 5; 1,5 | I_3 | desno
:::
= 0.8 A | 0.01
~ 3.2 | You added all the currents. The currents flowing in go on one side of the equation, those flowing out on the other.
~ 1.2 | You added only the two currents flowing out. $I_3$ is what is left of $2\,\text{A}$.
> $2\,\text{A} = 0.5\,\text{A} + 0.7\,\text{A} + I_3$, so $I_3 = 0.8\,\text{A}$.

? Three identical resistors are $10\,\Omega$ each. Order the connections (a single resistor is added for comparison) from the smallest to the largest equivalent resistance.
1. all three in parallel
2. two in series, the third in parallel with them
3. a single resistor
4. two in parallel, the third in series with them
5. all three in series
> The values are $3.33\,\Omega$; $6.67\,\Omega$; $10\,\Omega$; $15\,\Omega$; $30\,\Omega$. More parallel paths mean a smaller resistance, more in series a larger one.

? What happens to the total power if two identical heaters with constant resistance on the same battery are rewired from a series to a parallel connection?
- It stays the same, because the heaters are the same.
~ The heaters are the same, but the total resistance is not: in series it is $2R$, in parallel $\dfrac{R}{2}$.
- It decreases, because the current is divided between two branches.
~ The current is indeed divided, but more flows through each branch than before, because each heater now has the full voltage.
+ It increases fourfold.
- It doubles.
~ The resistance does not change just by a factor of two: it falls from $2R$ to $\dfrac{R}{2}$, i.e. by a factor of four.
> $P = \dfrac{U^2}{R}$: in series $\dfrac{U^2}{2R}$, in parallel $\dfrac{2U^2}{R}$. The ratio is $4$, as shown by the power graph in the explanation.

? A tablet in a car charges at a voltage of $9\,\text{V}$ and a current of $2\,\text{A}$. How many joules of energy does it receive in $1.5\,\text{h}$?
= 97200 J | 100
~ 18 | This is the power in watts. You forgot to multiply by the time: $A = P \cdot t$.
~ 27 | You left the time in hours. $1.5\,\text{h} = 5400\,\text{s}$; only then do you get joules.
> $P = U I = 9\,\text{V} \cdot 2\,\text{A} = 18\,\text{W}$, $t = 1.5 \cdot 3600\,\text{s} = 5400\,\text{s}$, $A = P t = 18 \cdot 5400 = 97\,200\,\text{J}$.

? Ana is calculating the equivalent resistance of resistors $20\,\Omega$ and $30\,\Omega$ in parallel and gets $\dfrac{1}{R} = \dfrac{5}{60}\,\Omega^{-1}$. How many ohms is $R$?
= 12 Ω | 0.01
~ 0.083 | This is $\dfrac{5}{60}$, i.e. $\dfrac{1}{R}$. You have to invert the fraction at the end.
~ 50 | You added the resistances as in a series connection.
> $R = \dfrac{60}{5} = 12\,\Omega$. This is less than $20\,\Omega$, as it must be for a parallel connection.

? The drawing shows a mixed connection. What current in amperes flows through the $12\,\Omega$ resistor?
:::risba skica
opis: A 12 V source, a 4 Ω resistor on the top wire, then junction A. Between junctions A and B there are two branches: a 6 Ω resistor at the top, a 12 Ω resistor at the bottom. From B the wire returns to the source.
območje: -1; 0 .. 26; 13
črta: 1; 6 -> 1; 11 -> 22; 11 -> 22; 1 -> 1; 1 -> 1; 5
črta: 12; 11 -> 12; 5 -> 22; 5
črta: 0; 6 -> 2; 6 | debelo
črta: 0,5; 5 -> 1,5; 5 | debelo
napis: 2,2; 5,5 | 12 V | desno
napis: 2,2; 6,6 | + | desno
pravokotnik: 3,5; 10,4 .. 6,5; 11,6 | ozadje
napis: 5; 11,8 | 4 Ω | nad
pravokotnik: 15,5; 10,4 .. 18,5; 11,6 | ozadje
napis: 17; 11,8 | 6 Ω | nad
pravokotnik: 15,5; 4,4 .. 18,5; 5,6 | ozadje
napis: 17; 5,8 | 12 Ω | nad
točka: 12; 11 | A | nad
točka: 22; 5 | B | desno
:::
= 0.5 A | 0.01
~ 1.5 | This is the total current through $4\,\Omega$. At junction A it splits into two branches.
~ 0.75 | You split the current in half. More of it flows along the branch with the smaller resistance.
~ 1 | You calculated $\dfrac{12\,\text{V}}{12\,\Omega}$. Part of the source voltage is dropped across $4\,\Omega$.
~ 0.55 | You added all three resistors as if they were in series. The $6\,\Omega$ and $12\,\Omega$ resistors are between the same two junctions, so they are in parallel.
> Parallel part: $\dfrac{6 \cdot 12}{18} = 4\,\Omega$, $8\,\Omega$ in total. Total current $\dfrac{12}{8} = 1.5\,\text{A}$, $U_{AB} = 1.5 \cdot 4 = 6\,\text{V}$, and the current through $12\,\Omega$ is $\dfrac{6}{12} = 0.5\,\text{A}$.

? A circuit is drawn as in Example 5, only with different values: in the left branch there is a $9\,\text{V}$ source and a $1\,\Omega$ resistor, in the middle one a $3\,\Omega$ resistor, in the right one a $4\,\text{V}$ source and a $2\,\Omega$ resistor. The positive terminals of both sources face junction A. What current in amperes flows through the $3\,\Omega$ resistor?
= 2 A | 0.05
~ 2.25 | You considered only the left loop, as if the right branch were not there: $\dfrac{9}{1 + 3}$. The right source and the $2\,\Omega$ resistor also affect the current; write down the equations for the junction and both loops.
~ 1.67 | This is the current around the outer loop, as if the middle branch were not there: $\dfrac{9 - 4}{1 + 2}$. The middle branch opens another path, so you need three equations.
> Equations: junction A $I_1 + I_2 = I_3$, left loop $9 - 1 \cdot I_1 - 3\,I_3 = 0$, right loop $4 - 2\,I_2 - 3\,I_3 = 0$. Hence $I_1 = 9 - 3\,I_3$, $I_2 = 2 - 1.5\,I_3$ and the equation $5.5\,I_3 = 11$, so $I_3 = 2\,\text{A}$. Then $I_1 = 3\,\text{A}$ and $I_2 = -1\,\text{A}$: the current through the $4\,\text{V}$ source flows in the direction opposite to the arrow, so this source receives energy (it is being charged).

:::simboli
I_{\text{in}} | current flowing into a junction | | A | the sum of those flowing in is equal to the sum of those flowing out
I_{\text{out}} | current flowing out of a junction | | A
U_{\text{source}} | voltage of the source | | V | in series it is divided among the loads
I_N | current through the satnav | I_N = \dfrac{U}{24\,\Omega} | A
I_T | current through the cool box | I_T = \dfrac{U}{3\,\Omega} | A
R_{\min} | smallest resistance among the branches | | Ω
e | charge (that flows) | e = I t | As
R_0 | resistance of one of $n$ identical resistors | | Ω
n | number of identical resistors | | –
U | voltage | U = I \cdot R | V
I | (total) electric current | I = \dfrac{U}{R} | A
R | (equivalent) resistance | R = \dfrac{U}{I} | Ω
P | electric power | P = U \cdot I | W | also $P = I^2 R = U^2/R$
U_1, U_2 | voltage across an individual resistor | | V
I_1, I_2, I_3 | current through an individual resistor or device | | A
R_1, R_2, R_3 | resistance of an individual resistor | | Ω
I_k | current through the k-th branch | I_k = \dfrac{U}{R_k} | A
R_k | resistance of the k-th branch | | Ω
P_k | power of the k-th device | P_k = U I_k | W
R_{23} | equivalent resistance of R₂ and R₃ connected in parallel | R_{23} = \dfrac{R_2 R_3}{R_2 + R_3} | Ω
U_{23} | voltage across the parallel part | | V
P_1, P_2 | power of an individual device or resistor | | W
A | work done (energy used) | A = P \cdot t | J | $1\,\text{J} = 1\,\text{W}\cdot\text{s}$
t | time | | s
U_{\text{v1}}, U_{\text{v2}} | voltages of the sources in the circuit with two sources | | V | Example 5
U_{AB} | voltage between junctions A and B | U_{AB} = I_3 R_3 | V
:::

<<RACUN
vrednost: 12/24 | 0.5
vrednost: 12/3 | 4
vrednost: 12/4.5 | 2.67
vrednost: 24*3/27 | 2.67
vrednost: 12*4 | 48
vrednost: 12/60 | 0.2
vrednost: 0.2*40 | 8
vrednost: 2000/230 | 8.70
vrednost: 1000/230 | 4.35
vrednost: 3000/230 | 13.04
vrednost: 230^2/3000 | 17.6
vrednost: 230^2/2000 | 26.45
vrednost: 30*60/90 | 20
vrednost: 16/30 | 0.53
vrednost: 16/60 | 0.27
vrednost: 0.8^2*10 | 6.4
vrednost: 5*3*3600 | 54000
vrednost: 2-0.5-0.7 | 0.8
vrednost: 1/(3/10) | 3.33
vrednost: 20*10/30 | 6.67
vrednost: 18/9 | 2
vrednost: 60/5 | 12
vrednost: 230*10 | 2300
vrednost: 9*2*1.5*3600 | 97200
vrednost: 12*20/60 | 4
vrednost: 10/3 | 3.33
vrednost: 12*15 | 180
vrednost: 54+3*48 | 198
vrednost: 6*12/18 | 4
vrednost: 12/8 | 1.5
vrednost: 1.5*4/12 | 0.5
vrednost: 12/22 | 0.55
resi: (12-6*x)/3+(10-6*x)/2=x | x | 1.5
vrednost: 4-2*1.5 | 1
vrednost: 5-3*1.5 | 0.5
vrednost: 12-3*1-6*1.5 | 0
vrednost: 10-2*0.5-6*1.5 | 0
vrednost: 1.5*6 | 9
resi: 9-3*x+2-1.5*x=x | x | 2
vrednost: 9-3*2 | 3
vrednost: 2-1.5*2 | -1
vrednost: 4-2*(-1)-3*2 | 0
vrednost: 9/(1+3) | 2.25
vrednost: (9-4)/(1+2) | 1.67
>>
