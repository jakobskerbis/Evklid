---
izvirnik: 0298027e8264
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a first-aid course Ana, a chemistry student, notices that a defibrillator charges for several seconds, while the pulse through the chest lasts only a fraction of a second. Why does the device not simply deliver the energy straight from the battery? The answer is an **RC circuit**: a capacitor charges slowly through a large resistance and then discharges quickly through the small resistance of the body, and the current changes exponentially with time as it does so. The same circuit of resistors and capacitors describes, to a first approximation, the cell membrane and the conduction of a nerve impulse. You know Ohm's law and resistors in series and in parallel from grammar school; here you link current to the motion of charge carriers and the properties of matter (resistivity, current density), and with **Kirchhoff's laws** you calculate currents in an arbitrarily branched circuit with several sources. You need the same tools for every device that converts a chemical or physical quantity to a voltage or current, from the pH meter, conductivity meter and thermocouple to the photodiode and the laboratory potentiostat.

## Razlaga

Four tempting ideas about current quickly take root. All of them are wrong or at least incomplete, but each has a core from which the right picture grows:

| Tempting idea | What is really true | Section |
|---|---|---|
| When the switch is pressed, electrons rush instantly from the source to the light bulb. | The electrons creep along at fractions of a millimetre per second; it is the electric field that spreads at almost the speed of light. | 1 |
| Every additional resistor increases the resistance of a circuit. | A resistor connected in parallel reduces it, because the current gets an additional path. | 5 |
| Current is “used up” on its way through resistors. | As much charge flows out of a junction of wires as flows in; it is energy that is used up, not charge. | 3, 6 |
| No current flows through a capacitor, so nothing flows in the circuit when it is connected. | Nothing does flow between the plates, but when an empty capacitor is connected the largest current starts to flow in the wires, and then it dies away. | 8 |

### Current, resistance and power

**1. Electric current.** Current is the charge that flows through the cross-section of a conductor per unit time:

$$I = \frac{\mathrm{d}Q}{\mathrm{d}t}, \qquad [I] = \mathrm{A} = \mathrm{C/s}.$$

We denote charge by $Q$ and the elementary charge by $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$. The conventional direction of the current is the direction of motion of positive carriers; in metals the electrons move in the opposite direction. The **current density** is the current per unit cross-section, $j = I/S$. If there are $n$ carriers of charge $e_0$ per unit volume, moving on average with the **drift velocity** $v$, then

$$I = n e_0 v S.$$

*Derivation.* In time $\mathrm{d}t$ the cross-section is crossed by all the carriers in a cylinder of cross-section $S$ and length $v\,\mathrm{d}t$, so $\mathrm{d}Q = ne_0Sv\,\mathrm{d}t$. The drift velocity is surprisingly small (fractions of a millimetre per second); yet the current starts to flow immediately, because the electric field spreads along the conductor at almost the speed of light.

**2. Ohm's law and resistance.** For many substances (ohmic conductors) at constant temperature the current is proportional to the voltage:

$$U = RI, \qquad [R] = \Omega = \mathrm{V/A}.$$

The resistance of a wire of length $l$ and cross-section $S$ is

$$R = \zeta\,\frac{l}{S},$$

where $\zeta$ is the **resistivity** of the substance (copper: $1.7 \cdot 10^{-8}\,\Omega\,\mathrm{m}$). Its reciprocal $\sigma = 1/\zeta$ is the **conductivity**. *Derivation.* In an ohmic substance Ohm's law holds at a point, $\vec{j} = \sigma\vec{E}$. In a uniform wire $E = U/l$ and $j = I/S$, so $I/S = \sigma U/l$, or $U = \dfrac{l}{\sigma S}\,I = \zeta\dfrac{l}{S}\,I$. In metals the resistance increases with temperature, approximately $R = R_0(1 + \alpha\,\Delta T)$, while in semiconductors and electrolytes it decreases. Ohm's law is not a law of nature for all substances: it does not hold for a diode, a filament lamp or a gas discharge.

**3. Power.** When charge $\mathrm{d}Q$ passes through a voltage $U$, the electric field does work $U\,\mathrm{d}Q$. The power is therefore

$$P = UI = I^2R = \frac{U^2}{R}.$$

In a resistor this power is converted to heat (Joule heat).

### Sources and connections

**4. A voltage source.** A battery or accumulator has an **electromotive force (e.m.f.)** $U_g$ and an **internal resistance** $R_n$. When a current $I$ flows from the source, the voltage across its terminals is

$$U = U_g - IR_n.$$

With an external resistance $R$ we have $U = RI$, so $I = U_g/(R + R_n)$.

In a short circuit ($R = 0$) the largest current $U_g/R_n$ flows, which heats the battery quickly.

**5. Series and parallel connection.** In a **series** connection the same current flows through all the resistors and the voltages add up, so $R = R_1 + R_2 + \dots$ In a **parallel** connection there is the same voltage across all the resistors and the currents add up, so $1/R = 1/R_1 + 1/R_2 + \dots$ The *proof* follows from Kirchhoff's laws (point 6): without junctions the current is the same everywhere by the junction rule and $U = \sum IR_k = I\sum R_k$; in a parallel connection the voltage across all the branches is the same by the loop rule and $I = \sum U/R_k = U\sum 1/R_k$. The equivalent resistance of a parallel connection is always smaller than the smallest individual resistance.

:::premisli
We connect light bulbs with resistances $R$ and $2R$ in parallel to the same voltage. Which is brighter? And what if we connect them in series?
---
In parallel they have the same voltage, so $P = U^2/R$ is larger for the smaller resistance: the bulb with $R$ is brighter. In series the same current flows through both, so $P = I^2R$ is larger for the larger resistance: the bulb with $2R$ is brighter (here we take the resistance of the bulbs to be constant).
:::

### Kirchhoff's laws

**6. Kirchhoff's laws.** Circuits with several sources or interlinked branches cannot always be simplified into series and parallel parts. Then we use two general laws that hold for **steady** currents (constant or slowly varying in time) in circuits without coils (inductance).

- **First law (junction rule):** the sum of the currents flowing into a junction equals the sum of the currents flowing out of it, $\sum I_k = 0$ (we count incoming currents as positive, outgoing ones as negative). This is the conservation of charge: charge does not accumulate at a junction, so the charge that flows in during time $\mathrm{d}t$ equals the charge that flows out.
- **Second law (loop rule):** the sum of the e.m.f.s in a closed loop equals the sum of the voltage drops across the resistors, $\sum U_{g,k} = \sum R_kI_k$. This is the conservation of energy: for steady currents the electric field is conservative, $\oint\vec{E}\cdot\mathrm{d}\vec{s} = 0$, so a charge that goes round the loop returns to the same potential.

Procedure: (a) choose a direction of the current for each branch (if the choice is wrong, you get a negative current); (b) write the junction equations (for $N$ junctions, $N - 1$ are independent); (c) write loop equations for as many independent loops as you need to have as many equations as there are unknown currents; (d) solve the system of linear equations. In the loop rule we count an e.m.f. as positive if the direction of travel takes us through the source from $-$ to $+$, and a drop $RI$ as positive if we go through the resistor in the direction of the chosen current.

### The capacitor and the RC circuit

**7. A capacitor in a circuit.** A capacitor of capacitance $C$ has a charge $Q = CU$ on its plates. Direct current does not flow through it, but during charging or discharging charge flows along the wires to the plates and back.

**8. The RC circuit.** We connect a capacitor of capacitance $C$ through a resistor $R$ to a source of e.m.f. $U_g$ (we neglect the internal resistance of the source or include it in $R$). The loop rule gives $U_g = RI + Q/C$, where $I = \mathrm{d}Q/\mathrm{d}t$:

$$R\,\frac{\mathrm{d}Q}{\mathrm{d}t} + \frac{Q}{C} = U_g.$$

*Solution.* With the new variable $y = Q - CU_g$ we get $\dot{y} = -y/(RC)$, so $y = y_0e^{-t/RC}$. From the initial condition $Q(0) = 0$ it follows that $y_0 = -CU_g$ and

$$Q(t) = CU_g\left(1 - e^{-t/\tau}\right), \qquad I(t) = \frac{U_g}{R}\,e^{-t/\tau}, \qquad \tau = RC.$$

The quantity $\tau$ is the **time constant** (unit $\Omega \cdot \mathrm{F} = \mathrm{s}$). In time $\tau$ the capacitor charges to $1 - e^{-1} \approx 63\,\%$ of its final charge, and after $5\tau$ to more than $99\,\%$. When a capacitor with initial charge $Q_0$ is **discharged** through a resistor $R$, $Q(t) = Q_0\,e^{-t/\tau}$; the voltage and the current die away with the same time constant. The energy stored in a charged capacitor is $W = \tfrac{1}{2}CU^2$.

:::premisli
Just after an empty capacitor is connected: what is the voltage across the capacitor and what is it across the resistor? Why, then, does the largest current flow at that moment and not zero, even though charge cannot pass through the insulator between the plates?
---
The voltage across an empty capacitor is $Q/C = 0$, so at $t = 0$ the whole e.m.f. is across the resistor and a current $U_g/R$ flows; the charge flows along the wires to the plates, not through the insulator. As the capacitor charges, its voltage rises, while the voltage across the resistor and the current fall.
:::

Watch the notation: in the exponent $e$ is Euler's number, which is why we have denoted the elementary charge by $e_0$.

## Rešeni primeri

### Example 1 (easier)

An extension lead has a copper wire of length $20\,\mathrm{m}$ and cross-section $1.5\,\mathrm{mm^2}$. The resistivity of copper is $1.7 \cdot 10^{-8}\,\Omega\,\mathrm{m}$. What is the resistance of the wire, what is the voltage drop across it, and how much power is converted to heat in it when a current of $10\,\mathrm{A}$ flows through it? What is the drift velocity of the electrons if there are $8.5 \cdot 10^{28}$ free electrons per cubic metre in copper?

**Podatki:** $l = 20\,\mathrm{m}$, $S = 1.5\,\mathrm{mm^2} = 1.5 \cdot 10^{-6}\,\mathrm{m^2}$, $\zeta = 1.7 \cdot 10^{-8}\,\Omega\,\mathrm{m}$, $I = 10\,\mathrm{A}$, $n = 8.5 \cdot 10^{28}\,\mathrm{m^{-3}}$, $e_0 = 1.6 \cdot 10^{-19}\,\mathrm{C}$
**Iščemo:** the resistance $R$, the voltage drop $U$, the power $P$, the drift velocity $v$

:::formula
$R = \zeta l/S$, $U = RI$, $P = I^2R$, $I = ne_0vS$
:::

**Rešitev:**

1. $R = 1.7 \cdot 10^{-8}\,\Omega\,\mathrm{m} \cdot 20\,\mathrm{m} / 1.5 \cdot 10^{-6}\,\mathrm{m^2} \approx 0.227\,\Omega$.
2. By Ohm's law for the wire: $U = 0.227\,\Omega \cdot 10\,\mathrm{A} \approx 2.27\,\mathrm{V}$.
3. All the electric power in the wire is converted to heat, so $P = (10\,\mathrm{A})^2 \cdot 0.227\,\Omega \approx 22.7\,\mathrm{W}$.
4. From $I = ne_0vS$ we find the velocity: $v = I/(ne_0S) = 10\,\mathrm{A} / (8.5 \cdot 10^{28}\,\mathrm{m^{-3}} \cdot 1.6 \cdot 10^{-19}\,\mathrm{C} \cdot 1.5 \cdot 10^{-6}\,\mathrm{m^2}) \approx 4.9 \cdot 10^{-4}\,\mathrm{m/s}$.
5. Answer: the resistance of the wire is approximately $0.23\,\Omega$, the voltage drop $2.3\,\mathrm{V}$, and about $23\,\mathrm{W}$ of heat is released in the wire; the electrons drift at only about $0.5\,\mathrm{mm/s}$.

### Example 2

A circuit has three parallel branches between junctions $A$ (top) and $B$ (bottom). The left branch contains a source with an e.m.f. of $12\,\mathrm{V}$ and a resistor of $2.0\,\Omega$, the right branch a source with an e.m.f. of $6.0\,\mathrm{V}$ and a resistor of $4.0\,\Omega$, and the middle branch only a resistor of $6.0\,\Omega$. The positive terminals of both sources face junction $A$, and the internal resistances of the sources are negligible. Calculate the currents in all three branches.

**Podatki:** $U_1 = 12\,\mathrm{V}$, $R_1 = 2.0\,\Omega$, $U_2 = 6.0\,\mathrm{V}$, $R_2 = 4.0\,\Omega$, $R_3 = 6.0\,\Omega$, positive terminals towards $A$, $R_n = 0$
**Iščemo:** the currents $I_1$, $I_2$, $I_3$

:::formula
Junction: $I_1 + I_2 = I_3$. Loops: $U_1 = R_1I_1 + R_3I_3$, $U_2 = R_2I_2 + R_3I_3$.
:::

**Rešitev:**

1. We choose the directions: $I_1$ and $I_2$ flow through the sources upwards towards $A$, $I_3$ through the middle resistor downwards. Junction $A$: $I_1 + I_2 = I_3$.
2. Left loop: $12 = 2I_1 + 6I_3$. Right loop: $6 = 4I_2 + 6I_3$ (currents in A, voltages in V).
3. From the loops: $I_1 = 6 - 3I_3$ and $I_2 = 1.5 - 1.5\,I_3$. We substitute into the junction equation: $7.5 - 4.5\,I_3 = I_3$, so $I_3 = 7.5/5.5 = 15/11 \approx 1.36\,\mathrm{A}$.
4. $I_1 = 6 - 3 \cdot 15/11 = 21/11 \approx 1.91\,\mathrm{A}$, $I_2 = 1.5 - 1.5 \cdot 15/11 = -6/11 \approx -0.55\,\mathrm{A}$.
5. Check: $1.91 - 0.55 = 1.36$ ✓. The voltage between $A$ and $B$ is $R_3I_3 \approx 8.18\,\mathrm{V}$.
6. Answer: in the left branch $1.91\,\mathrm{A}$ flows towards $A$, in the middle one $1.36\,\mathrm{A}$ downwards, and in the right one $0.55\,\mathrm{A}$ in the opposite direction to the one we chose, that is, through the weaker source from $+$ to $-$: the stronger source is charging the weaker one.

### Example 3 (harder)

In a laboratory class Ana builds a slow model of a cell membrane so that she can follow the voltage with a voltmeter. She connects a capacitor of capacitance $47\,\mu\mathrm{F}$, initially empty, through a resistor of $100\,\mathrm{k}\Omega$ to a battery with an e.m.f. of $9.0\,\mathrm{V}$ (we neglect the internal resistance). What is the time constant? After what time is the voltage across the capacitor $5.0\,\mathrm{V}$, and what current flows at that moment? How much energy is in the capacitor when it is fully charged? What resistance would she have to choose for the voltage to reach $5.0\,\mathrm{V}$ only after $10\,\mathrm{s}$?

**Podatki:** $C = 47\,\mu\mathrm{F} = 4.7 \cdot 10^{-5}\,\mathrm{F}$, $R = 100\,\mathrm{k}\Omega = 1.0 \cdot 10^{5}\,\Omega$, $U_g = 9.0\,\mathrm{V}$, $Q(0) = 0$, $U_C = 5.0\,\mathrm{V}$
**Iščemo:** $\tau$, the time $t_1$ when $U_C = 5.0\,\mathrm{V}$, the current $I(t_1)$, the energy $W$ of the fully charged capacitor, the resistance $R'$ for which $t_1 = 10\,\mathrm{s}$

:::formula
$\tau = RC$, $U_C(t) = U_g(1 - e^{-t/\tau})$, $I(t) = \dfrac{U_g}{R}e^{-t/\tau}$, $W = \tfrac{1}{2}CU_g^2$
:::

**Rešitev:**

1. $\tau = 1.0 \cdot 10^5\,\Omega \cdot 4.7 \cdot 10^{-5}\,\mathrm{F} = 4.7\,\mathrm{s}$.
2. The voltage across the capacitor is $Q/C$, so it rises like the charge. From $5.0 = 9.0\,(1 - e^{-t_1/\tau})$ it follows that $e^{-t_1/\tau} = 4/9$, so $t_1 = \tau\ln(9/4) = 4.7\,\mathrm{s} \cdot 0.811 \approx 3.8\,\mathrm{s}$.
3. The current dies away with the same factor $e^{-t/\tau}$ as the voltage across the resistor. The initial current is $U_g/R = 9.0\,\mathrm{V}/1.0 \cdot 10^5\,\Omega = 90\,\mu\mathrm{A}$. At $t_1$: $I = 90\,\mu\mathrm{A} \cdot 4/9 = 40\,\mu\mathrm{A}$.
4. Check with the loop rule: $RI + U_C = 10^5\,\Omega \cdot 40 \cdot 10^{-6}\,\mathrm{A} + 5.0\,\mathrm{V} = 4.0\,\mathrm{V} + 5.0\,\mathrm{V} = 9.0\,\mathrm{V}$ ✓.
5. The reverse question: $t_1 = RC\ln(9/4)$ is proportional to $R$, so for $t_1' = 10\,\mathrm{s}$ we need $R' = \dfrac{t_1'}{C\ln(9/4)} = \dfrac{10\,\mathrm{s}}{4.7 \cdot 10^{-5}\,\mathrm{F} \cdot 0.811} \approx 2.6 \cdot 10^5\,\Omega$.
6. $W = \tfrac{1}{2} \cdot 4.7 \cdot 10^{-5}\,\mathrm{F} \cdot (9.0\,\mathrm{V})^2 \approx 1.9 \cdot 10^{-3}\,\mathrm{J}$.
7. Answer: the time constant is $4.7\,\mathrm{s}$; the voltage reaches $5.0\,\mathrm{V}$ after approximately $3.8\,\mathrm{s}$, when a current of $40\,\mu\mathrm{A}$ is flowing; the charged capacitor stores approximately $1.9\,\mathrm{mJ}$ of energy. For $10\,\mathrm{s}$ she would need a resistance of about $260\,\mathrm{k}\Omega$.

### Example 4: your turn

A capacitor of capacitance $10\,\mu\mathrm{F}$, charged to $12\,\mathrm{V}$, is disconnected from the source and discharged through a resistor of $220\,\mathrm{k}\Omega$. What is the voltage across the capacitor after $3.0\,\mathrm{s}$?

**Podatki:** $C = 10\,\mu\mathrm{F} = 1.0 \cdot 10^{-5}\,\mathrm{F}$, $R = 220\,\mathrm{k}\Omega = 2.2 \cdot 10^{5}\,\Omega$, $U_0 = 12\,\mathrm{V}$, $t = 3.0\,\mathrm{s}$
**Iščemo:** the voltage $U_C$ at time $t$

:::formula
$\tau = RC$, $U_C(t) = U_0\,e^{-t/\tau}$
:::

**Rešitev:**

1. We convert the units to $\Omega$ and $\mathrm{F}$ to get the time in seconds: $\tau = 2.2 \cdot 10^5\,\Omega \cdot 1.0 \cdot 10^{-5}\,\mathrm{F} = 2.2\,\mathrm{s}$.
2. The discharge current $I = U_C/R$ is proportional to the voltage, so the voltage dies away exponentially. The ratio in the exponent: $t/\tau = 3.0/2.2 \approx 1.36$.
3. Now you: calculate $e^{-1.36}$ and multiply by the initial voltage.

:::premisli
What is the voltage across the capacitor after $3.0\,\mathrm{s}$?
---
$U_C = 12\,\mathrm{V} \cdot e^{-1.36} \approx 12\,\mathrm{V} \cdot 0.257 \approx 3.1\,\mathrm{V}$. Since $3.0\,\mathrm{s}$ is somewhat more than $\tau$, less than $37\,\%$ of the initial voltage is left, about $26\,\%$.
:::

## Pogoste napake

- **Resistances in parallel add up.** It is the reciprocals that add up. Resistors of $4\,\Omega$ and $12\,\Omega$ in parallel give $3\,\Omega$, not $16\,\Omega$.
- **Fear of a negative current.** With Kirchhoff's laws a negative result only tells you that the current flows in the opposite direction to the chosen one. Do not change the direction in the middle of the calculation, or you will mix up the signs.
- **Signs in the loop rule.** For every resistor and source check separately whether you are going in the direction of the current and whether you cross the source from $-$ to $+$. One wrong sign spoils all the currents.
- **Too many junction equations.** For $N$ junctions only $N - 1$ equations are independent; the last one is a consequence of the others and gives no new information.
- **How full it is after time $\tau$.** After time $\tau$ the capacitor is charged to $63\,\%$, not to half and not completely. It reaches half after $\tau\ln 2 \approx 0.69\,\tau$.
- **Units in $\tau = RC$.** First convert $\mathrm{k}\Omega$ and $\mu\mathrm{F}$ to $\Omega$ and $\mathrm{F}$; $1\,\mathrm{k}\Omega \cdot 1\,\mu\mathrm{F} = 1\,\mathrm{ms}$.

## Povzetek

- Current $I = \mathrm{d}Q/\mathrm{d}t$, microscopically $I = ne_0vS$; current density $j = I/S$.
- Ohm's law $U = RI$, resistance of a wire $R = \zeta l/S$, power $P = UI = I^2R$.
- Real source: $U = U_g - IR_n$.
- Series: $R = \sum R_k$; parallel: $1/R = \sum 1/R_k$.
- Kirchhoff: at a junction $\sum I = 0$ (conservation of charge), in a loop $\sum U_g = \sum RI$ (conservation of energy).
- RC circuit: $\tau = RC$; charging $U_C = U_g(1 - e^{-t/\tau})$, discharging $U_C = U_0e^{-t/\tau}$, current $I \propto e^{-t/\tau}$; energy $W = \tfrac{1}{2}CU^2$.

## Za izpit

You must be able to state:

- the definition of current and current density and the derivation of $I = ne_0vS$;
- Ohm's law with its condition of validity and the derivation of $R = \zeta l/S$ from $\vec{j} = \sigma\vec{E}$;
- Kirchhoff's laws with their condition (steady currents), their justification by the conservation of charge and energy, and the derivation of series and parallel connections from them;
- the differential equation of the RC circuit, its solution for charging and discharging, and the meaning of the time constant;
- the energy balance of charging a capacitor.

### Problem 1

A source with an e.m.f. of $12\,\mathrm{V}$ and negligible internal resistance is connected through a resistor $R_1 = 10\,\mathrm{k}\Omega$ to a parallel combination of a resistor $R_2 = 20\,\mathrm{k}\Omega$ and an empty capacitor of capacitance $100\,\mu\mathrm{F}$. At $t = 0$ we close the switch. Write the differential equation for the voltage $U_C$ across the capacitor and solve it. What are the final voltage and the time constant, what current flows through $R_1$ immediately after switching on and after a long time, and after what time does $U_C$ reach $90\,\%$ of its final value?

**Rešitev:**

1. Currents: $I_1$ through $R_1$, $I_2$ through $R_2$, $I_C = C\,\mathrm{d}U_C/\mathrm{d}t$ into the capacitor. Junction: $I_1 = I_2 + I_C$. Loop source–$R_1$–$C$: $U_g = R_1I_1 + U_C$. Loop $C$–$R_2$: $U_C = R_2I_2$.
2. We substitute $I_1 = (U_g - U_C)/R_1$ and $I_2 = U_C/R_2$ into the junction equation: $C\,\dfrac{\mathrm{d}U_C}{\mathrm{d}t} = \dfrac{U_g - U_C}{R_1} - \dfrac{U_C}{R_2}$. We multiply by $R_p = \dfrac{R_1R_2}{R_1 + R_2}$: $R_pC\,\dfrac{\mathrm{d}U_C}{\mathrm{d}t} + U_C = U_g\dfrac{R_2}{R_1 + R_2}$.
3. This is the equation of an RC circuit with an e.m.f. $U_\infty = 12 \cdot 20/30\,\mathrm{V} = 8.0\,\mathrm{V}$ and a resistance $R_p = 10 \cdot 20/30\,\mathrm{k}\Omega \approx 6.67\,\mathrm{k}\Omega$, so $U_C(t) = U_\infty(1 - e^{-t/\tau})$ with $\tau = R_pC = 6.67 \cdot 10^3\,\Omega \cdot 1.0 \cdot 10^{-4}\,\mathrm{F} \approx 0.667\,\mathrm{s}$.
4. At $t = 0$ we have $U_C = 0$, so $I_2 = 0$ and $I_1 = U_g/R_1 = 12\,\mathrm{V}/10^4\,\Omega = 1.2\,\mathrm{mA}$. After a long time $I_C = 0$ and $I_1 = I_2 = U_g/(R_1 + R_2) = 12\,\mathrm{V}/(3.0 \cdot 10^4\,\Omega) = 0.40\,\mathrm{mA}$.
5. $90\,\%$: $e^{-t/\tau} = 0.10$, so $t = \tau\ln 10 = 0.667\,\mathrm{s} \cdot 2.303 \approx 1.54\,\mathrm{s}$.
6. Answer: $U_C(t) = 8.0\,\mathrm{V}\,(1 - e^{-t/0.667\,\mathrm{s}})$; the final voltage is $8.0\,\mathrm{V}$, $\tau \approx 0.67\,\mathrm{s}$; the current through $R_1$ falls from $1.2\,\mathrm{mA}$ to $0.40\,\mathrm{mA}$; $90\,\%$ of the final voltage is reached after approximately $1.5\,\mathrm{s}$.

### Problem 2

Derive the differential equation for charging an empty capacitor of capacitance $C$ through a resistor $R$ from a source of e.m.f. $U_g$ and solve it. Prove that during charging exactly as much energy is converted to heat in the resistor as remains in the capacitor at the end, regardless of $R$.

**Rešitev:**

1. Loop rule: $U_g = RI + Q/C$, so with $I = \mathrm{d}Q/\mathrm{d}t$ we have $R\,\dfrac{\mathrm{d}Q}{\mathrm{d}t} + \dfrac{Q}{C} = U_g$.
2. With $y = Q - CU_g$ we get $\mathrm{d}y/\mathrm{d}t = -y/(RC)$ and $y = y_0e^{-t/\tau}$, $\tau = RC$. From $Q(0) = 0$ it follows that $y_0 = -CU_g$, so $Q(t) = CU_g(1 - e^{-t/\tau})$ and $I(t) = \dfrac{U_g}{R}e^{-t/\tau}$.
3. At constant voltage $U_g$ the source transfers the charge $CU_g$ and does the work $A = U_g \cdot CU_g = CU_g^2$.
4. Energy in the capacitor: $W = \int_0^{CU_g}\dfrac{Q}{C}\,\mathrm{d}Q = \tfrac{1}{2}CU_g^2$.
5. Heat in the resistor: $\int_0^\infty I^2R\,\mathrm{d}t = \dfrac{U_g^2}{R}\int_0^\infty e^{-2t/\tau}\,\mathrm{d}t = \dfrac{U_g^2}{R} \cdot \dfrac{\tau}{2} = \tfrac{1}{2}CU_g^2$.
6. Balance: $CU_g^2 = \tfrac{1}{2}CU_g^2 + \tfrac{1}{2}CU_g^2$. The resistance $R$ has cancelled: a smaller resistance gives a larger current for a shorter time, but the loss stays the same.
7. Answer: $Q(t) = CU_g(1 - e^{-t/RC})$; half of the work of the source, $\tfrac{1}{2}CU_g^2$, is always converted to heat in the resistor, regardless of $R$.

## Drugače: Na sliki

The circuit from Example 2 (junction $A$ at the top, $B$ at the bottom):

:::risba skica
opis: The circuit from Example 2 with three vertical branches between junctions A (upper wire) and B (lower wire). Left branch: resistor R₁ = 2.0 Ω and below it source U₁ = 12 V, with the positive terminal (the longer plate) facing A. Middle branch: only resistor R₃ = 6.0 Ω. Right branch: resistor R₂ = 4.0 Ω and below it source U₂ = 6.0 V, with the positive terminal facing A. Chosen directions of the currents: I₁ and I₂ upwards towards A, I₃ downwards through the middle resistor.
območje: -3,5; -1,5 .. 23; 11,5
črta: 2; 10 -> 18; 10
črta: 2; 0 -> 18; 0
črta: 2; 10 -> 2; 8
črta: 2; 6 -> 2; 3,5
črta: 2; 2,5 -> 2; 0
črta: 10; 10 -> 10; 6
črta: 10; 4 -> 10; 0
črta: 18; 10 -> 18; 8
črta: 18; 6 -> 18; 3,5
črta: 18; 2,5 -> 18; 0
pravokotnik: 1,4; 6 .. 2,6; 8 | ozadje
pravokotnik: 9,4; 4 .. 10,6; 6 | ozadje
pravokotnik: 17,4; 6 .. 18,6; 8 | ozadje
črta: 1; 3,5 -> 3; 3,5 | debelo
črta: 1,5; 2,5 -> 2,5; 2,5 | debelo
črta: 17; 3,5 -> 19; 3,5 | debelo
črta: 17,5; 2,5 -> 18,5; 2,5 | debelo
napis: 1,2; 7 | R_1 | levo
napis: 10,8; 5 | R_3 | desno
napis: 18,8; 7 | R_2 | desno
napis: 0,8; 3 | U_1 | levo
napis: 19,2; 3 | U_2 | desno
napis: 3,2; 3,9 | + | desno
napis: 16,8; 3,9 | + | levo
puščica: 3,2; 4,6 -> 3,2; 6,6 | I_1 | desno
puščica: 11,6; 9,2 -> 11,6; 7,2 | I_3 | desno
puščica: 16,8; 4,6 -> 16,8; 6,6 | I_2 | levo
točka: 10; 10 | A | nad
točka: 10; 0 | B | pod
:::

Each vertical line is a branch with a single current. The loop “left + middle” contains $U_1$, $R_1$ and $R_3$, and the loop “right + middle” contains $U_2$, $R_2$ and $R_3$.

The charging of a capacitor is a curve that rises fastest at $t = 0$ and then approaches the horizontal asymptote $U_g$ more and more slowly:

| $t/\tau$ | $U_C/U_g$ | $I/I_0$ |
|---|---|---|
| $0$ | $0$ | $1$ |
| $1$ | $0.63$ | $0.37$ |
| $2$ | $0.86$ | $0.14$ |
| $3$ | $0.95$ | $0.05$ |
| $5$ | $0.99$ | $0.01$ |

The tangent to the curve $U_C(t)$ at the origin meets the asymptote exactly at $t = \tau$: if the current stayed at its initial value throughout, the capacitor would be charged in time $\tau$.

## Drugače: Uporaba v stroki

**The cell membrane as an RC circuit.** The lipid bilayer is a thin insulator between two conducting solutions, that is, a capacitor with a specific capacitance of about $1\,\mu\mathrm{F/cm^2}$. The ion channels are resistors in parallel with it (membrane at rest: of the order of $1\,\mathrm{k}\Omega\,\mathrm{cm^2}$), so $\tau \approx 1\,\mathrm{ms}$. The e.m.f.s are the Nernst potentials, and we obtain the resting potential from Kirchhoff's laws for the branches with the channels for $\mathrm{K^+}$, $\mathrm{Na^+}$ and $\mathrm{Cl^-}$.

**Conductometry.** The conductivity of a solution is proportional to the concentration and mobility of the ions. In the titration of a strong acid with a base it falls at first (the fast $\mathrm{H_3O^+}$ ions are replaced by the slower cations of the base), and after the equivalence point it rises again. The meter uses an alternating voltage so that the electrodes do not become polarised.

**Measuring instruments.** A voltmeter with an internal resistance of $10\,\mathrm{M}\Omega$ across a resistor of $1\,\mathrm{M}\Omega$ forms a parallel connection of $0.91\,\mathrm{M}\Omega$ and distorts the measurement; for a pH electrode with a glass resistance of the order of $100\,\mathrm{M}\Omega$ we therefore need a meter with an input resistance above $10^{12}\,\Omega$.

## Drugače: Korak za korakom s številkami

Resistors $R_1 = 6.0\,\Omega$ and $R_2 = 3.0\,\Omega$ are connected in parallel, and a resistor $R_3 = 4.0\,\Omega$ is in series with them. The whole circuit is connected to a voltage of $12\,\mathrm{V}$.

1. **Parallel part:** $1/R_{12} = 1/6 + 1/3 = 1/2$, so $R_{12} = 2.0\,\Omega$.
2. **Total resistance:** $R = R_{12} + R_3 = 2.0 + 4.0 = 6.0\,\Omega$.
3. **Total current:** $I = 12\,\mathrm{V}/6.0\,\Omega = 2.0\,\mathrm{A}$; this current flows through $R_3$.
4. **Voltages:** $U_3 = 4.0\,\Omega \cdot 2.0\,\mathrm{A} = 8.0\,\mathrm{V}$, across the parallel part $U_{12} = 2.0\,\Omega \cdot 2.0\,\mathrm{A} = 4.0\,\mathrm{V}$. The sum is $12\,\mathrm{V}$ ✓.
5. **Currents in the branches:** $I_1 = 4.0/6.0 \approx 0.67\,\mathrm{A}$, $I_2 = 4.0/3.0 \approx 1.33\,\mathrm{A}$. The sum is $2.0\,\mathrm{A}$ ✓ (junction rule).
6. **Power:** $P = UI = 12\,\mathrm{V} \cdot 2.0\,\mathrm{A} = 24\,\mathrm{W}$; in $R_3$ it is $16\,\mathrm{W}$, in $R_1$ $2.7\,\mathrm{W}$, in $R_2$ $5.3\,\mathrm{W}$.

## Drugače: Bolj natančno

**The Drude model.** Why does $\vec{j} = \sigma\vec{E}$ hold? Between collisions an electron is accelerated in the field, the mean time between collisions is $t_\mathrm{c}$, so the drift velocity is $v = e_0Et_\mathrm{c}/m$ and $\sigma = ne_0^2t_\mathrm{c}/m$ ($m$ is the mass of the electron).

**The number of equations.** A circuit with $N$ junctions and $B$ branches has $B$ unknown currents, $N - 1$ independent junction equations and $B - N + 1$ independent loops. In Example 2 $N = 2$ and $B = 3$: one junction equation and two loop equations.

## Preveri se

? Resistors of $4\,\Omega$ and $12\,\Omega$ are connected in parallel. What is the equivalent resistance?
- $16\,\Omega$
~ This is the series connection; in parallel the reciprocals of the resistances add up.
+ $3\,\Omega$
- $8\,\Omega$
~ The average is not the equivalent resistance: a parallel connection has a resistance smaller than the smallest individual one ($4\,\Omega$), because the current gets an additional path.
> $1/R = 1/4 + 1/12 = 4/12$, so $R = 3\,\Omega$. $16\,\Omega$ is the series connection, and $8\,\Omega$ the average.

? What is the time constant of an RC circuit with a resistor of $2.0\,\mathrm{k}\Omega$ and a capacitor of $50\,\mu\mathrm{F}$?
- $100\,\mathrm{s}$
~ You multiplied $2.0 \cdot 50$ without the prefixes; $\mathrm{k} = 10^3$ and $\mu = 10^{-6}$ together give a factor of $10^{-3}$.
- $0.01\,\mathrm{s}$
~ You made a mistake of an order of magnitude in a prefix, for example by writing $50\,\mu\mathrm{F}$ as $5 \cdot 10^{-6}\,\mathrm{F}$.
+ $0.10\,\mathrm{s}$
> $\tau = RC = 2.0 \cdot 10^3\,\Omega \cdot 50 \cdot 10^{-6}\,\mathrm{F} = 0.10\,\mathrm{s}$. You get $100\,\mathrm{s}$ if you do not convert the prefixes.

? To what fraction of its final charge does an empty capacitor charge in one time constant?
- $37\,\%$
~ This is $e^{-1}$: the fraction of the charge left on discharging, or the fraction of the initial current; on charging, the charge is $1 - e^{-1}$ of the final value.
- $50\,\%$
~ It reaches half of the charge earlier, after $\tau\ln 2 \approx 0.69\,\tau$; charging is not linear.
+ $63\,\%$
> $Q(\tau)/Q_\infty = 1 - e^{-1} \approx 0.63$. $37\,\%$ is the fraction of the charge left after time $\tau$ on discharging.

? A battery with an e.m.f. of $9.0\,\mathrm{V}$ and an internal resistance of $0.50\,\Omega$ drives a current through a resistor of $4.0\,\Omega$. What is the voltage across the terminals of the battery?
+ $8.0\,\mathrm{V}$
- $9.0\,\mathrm{V}$
~ This is the e.m.f., which you measure when no current flows; when a current flows, part of the voltage drops across the internal resistance.
- $1.0\,\mathrm{V}$
~ This is the drop $IR_n$ across the internal resistance, not the terminal voltage; the terminal voltage is the e.m.f. reduced by this drop.
> $I = 9.0/(4.0 + 0.50) = 2.0\,\mathrm{A}$, $U = U_g - IR_n = 9.0 - 1.0 = 8.0\,\mathrm{V}$. $1.0\,\mathrm{V}$ is the drop across the internal resistance.

? When solving a circuit with Kirchhoff's laws you get $I_2 = -0.55\,\mathrm{A}$ for the current in one branch. What does this mean?
- There is a mistake in the calculation, because a current cannot be negative.
~ We choose the direction of the current ourselves before we know it; a negative result only tells us that the choice of direction was wrong, while the calculation may be correct.
+ In this branch a current of $0.55\,\mathrm{A}$ flows in the opposite direction to the chosen one.
- The direction of the current in this branch must be reversed and the whole calculation repeated.
~ There is no need to repeat it: the solution is already correct; we just read the sign as a direction. Changing directions in the middle of a calculation only mixes up the signs.
> The sign of a current is relative to the chosen direction. In Example 2, for instance, the source on the right was receiving current: the stronger source was charging the weaker one.

:::simboli
I | electric current | I = \frac{\mathrm{d}Q}{\mathrm{d}t} | A
I_1, I_2, I_3 | currents in the branches of the circuit | | A | in the example I₁ + I₂ = I₃
Q | electric charge | | C | on a capacitor Q = CU
t | time | | s
n | number of charge carriers per unit volume | | m^{-3}
e_0 | elementary charge | | C | 1{,}602 · 10⁻¹⁹ C
v | drift velocity of the charge carriers | v = \frac{I}{n e_0 S} | m/s | very small, of the order of 0.1 mm/s
S | cross-section of the conductor | | m^2
j | electric current density | j = \frac{I}{S} | A/m^2
\sigma | conductivity of the substance | \sigma = \frac{1}{\zeta} | 1/(Ω m)
U | voltage | U = RI | V
U_1, U_2 | e.m.f.s of the sources in the circuit | | V
U_C | voltage across the capacitor | U_C = \frac{Q}{C} | V | on charging $U_C = U_g(1 - e^{-t/\tau})$
U_0 | initial voltage across the capacitor | | V | on discharging
R | electrical resistance | R = \frac{U}{I} | Ω | wire: R = ζ l/S
R_1, R_2, R_3 | resistances in the branches of the circuit | | Ω
\Omega | ohm, the unit of resistance | | | 1 Ω = 1 V/A
\zeta | resistivity of the substance | | Ω m | copper: 1.7 · 10⁻⁸ Ω m
l | length of the wire | | m
P | electric power | P = UI = I^2R = \frac{U^2}{R} | W
U_g | e.m.f. of the source | | V
R_n | internal resistance of the source | | Ω
C | capacitance of the capacitor | C = \frac{Q}{U} | F
e | base of the natural logarithm | | – | e ≈ 2{,}718
\tau | time constant of the RC circuit | \tau = RC | s | after 5τ the capacitor is almost full
W | energy in the capacitor | W = \tfrac{1}{2}CU^2 | J
:::
