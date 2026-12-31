---
izvirnik: 27e8104ff9cc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A guitarist has an effects pedal that runs on a 9-volt battery. On the battery alone a multimeter shows almost $9\,\mathrm{V}$, but when he switches the pedal on, the sound starts to crackle. Another scene: you start the engine of a car and the car radio goes silent for a moment, although the battery is full.

Neither battery is faulty. In both cases the culprit is the same: **every source has internal resistance.** When a source supplies a current, part of the voltage stays inside it and there is less at the terminals. The starter motor draws a very large current, so the voltage drops so low that the radio goes off. In an old battery the internal resistance is so large that even a pedal notices the drop.

To understand such circuits, and also circuits with several sources and branching wires, you need two rules written down by Gustav Kirchhoff. The first comes from the conservation of charge, the second from the conservation of energy. With them you can solve any direct-current circuit, no matter how complicated, and also find out why a worn-out battery connected next to a new one harms an amplifier.

## Razlaga

**An old battery in the pedal.** We describe a battery as an ideal source (a source with no resistance of its own) with an **electromotive force (emf)** $U_g = 9.0\,\mathrm{V}$ and an **internal resistance** $R_i$ connected in series with it. The emf is the voltage at the terminals when the source supplies no current. We treat the pedal as a resistor $R = 300\,\Omega$, and the old battery has $R_i = 60\,\Omega$.

There is only one loop, so the same current flows through both resistances. The total resistance is $360\,\Omega$:

$$I = \frac{9.0}{300 + 60}\,\mathrm{A} = 0.025\,\mathrm{A}$$

The voltage across the pedal, which is also the voltage at the battery terminals:

$$U = 0.025 \cdot 300\,\mathrm{V} = 7.5\,\mathrm{V}$$

The missing $1.5\,\mathrm{V}$ stayed on the internal resistance. Without a load there is no current and no drop, so a voltmeter on an unloaded battery shows the full $9.0\,\mathrm{V}$. You cannot recognise an old battery this way.

| battery | $R_i$ | $I$ | $U$ |
|---|---|---|---|
| no current | – | $0$ | $9.0\,\mathrm{V}$ |
| new | $2\,\Omega$ | $29.8\,\mathrm{mA}$ | $8.94\,\mathrm{V}$ |
| old | $60\,\Omega$ | $25.0\,\mathrm{mA}$ | $7.50\,\mathrm{V}$ |

In the table, $U$ is the voltage at the terminals; the values for the new battery are rounded. In general, the voltage at the terminals of a source is

$$U = U_g - I R_i$$

:::premisli
What happens if you connect the terminals of a new battery ($R_i = 2\,\Omega$) directly with a wire? How large a current flows, and where is the energy released?
---
A current $I = \frac{U_g}{R_i} = \frac{9.0\,\mathrm{V}}{2\,\Omega} = 4.5\,\mathrm{A}$ flows and the voltage at the terminals drops to zero. All the power, about $40\,\mathrm{W}$, is released in the battery, which heats up quickly. So do not make a short circuit.
:::

**The loop rule.** Go around the circuit above and follow the potential. Start at the negative terminal ($0\,\mathrm{V}$). Through the ideal source the potential rises by $9.0\,\mathrm{V}$, across the internal resistance it falls by $1.5\,\mathrm{V}$, across the pedal by $7.5\,\mathrm{V}$. When you return to the start, you are at $0\,\mathrm{V}$ again. From electrostatics you know that each point has a single potential, so this is true for every closed path. **The sum of the changes in potential around any closed loop is zero.** This is the conservation of energy: a charge that goes around the loop has the same energy at the end as at the start.

The signs are determined by the direction in which you go round, which you choose yourself:

| element | going round | change |
|---|---|---|
| resistor | with the current | $-IR$ |
| resistor | against the current | $+IR$ |
| source | from $-$ to $+$ | $+U_g$ |
| source | from $+$ to $-$ | $-U_g$ |

**The junction rule.** A junction is a point where at least three wires meet. The part of a circuit between two neighbouring junctions is a **branch**; the same current flows through all the elements of one branch. Charge does not build up or disappear at a junction, so the sum of the currents flowing into a junction is equal to the sum of the currents flowing out of it. This is the conservation of charge.

**A procedure for every circuit.**

1. Choose a direction for the current in each branch (any direction) and label the current.
2. Write the junction rule for all the junctions except one (the last one gives nothing new).
3. Write the loop rule for enough loops to have as many equations as unknown currents. Each new loop should include at least one new branch.
4. Solve the system. A negative current is not a mistake: it simply flows in the direction opposite to the one you chose.

In the simulation “Kirchhoff's rules” below (the emfs are denoted by $E_1$ and $E_2$), set $E_1 = 9\,\mathrm{V}$, $R_1 = 1\,\Omega$, $E_2 = 6\,\mathrm{V}$, $R_2 = 2\,\Omega$, $R_3 = 6\,\Omega$. This is Example 2. Observe the arrow of the current $I_2$, then slowly increase $E_2$. Between $7\,\mathrm{V}$ and $8\,\mathrm{V}$ the current through the second battery changes direction.

**Power.** The power released in a resistor is $P = UI = I^2 R$. The source supplies power $U_g I$, of which $I^2 R_i$ stays in it as heat. If only one load is connected to the source, the current $I = \frac{U_g}{R + R_i}$ flows through both resistances, so the power in the load is $I^2 R$:

$$P = \frac{U_g^2 R}{(R + R_i)^2}$$

:::premisli
You connect loudspeakers with different resistances to the same source. At what resistance is the power in the loudspeaker greatest: a very small one, a very large one or somewhere in between? Why?
---
Somewhere in between, exactly at $R = R_i$. With a very small resistance a large current flows, but the voltage across the loudspeaker is almost zero. With a very large one the voltage is almost $U_g$, but the current is almost zero. The power is the product of the two, so it is greatest in between: $P_{max} = \frac{U_g^2}{4R_i}$. Then only half of the power of the source goes into the loudspeaker.
:::

## Rešeni primeri

### Example 1: the internal resistance of the pedal's battery

The unloaded battery of the pedal shows $9.0\,\mathrm{V}$. When the pedal is working, a voltmeter at the terminals reads $8.4\,\mathrm{V}$ and an ammeter $30\,\mathrm{mA}$. What is the internal resistance of the battery, and what is the resistance of the pedal?

**Podatki:** $U_g = 9.0\,\mathrm{V}$, $U = 8.4\,\mathrm{V}$, $I = 30\,\mathrm{mA} = 0.030\,\mathrm{A}$
**Iščemo:** the internal resistance $R_i$, the resistance of the pedal $R$

:::formula
$U = U_g - I R_i$, $R = \dfrac{U}{I}$
:::

**Rešitev:**

1. An unloaded battery supplies no current, so it shows the emf.
2. The drop across the internal resistance is the difference of the voltages: $R_i = \dfrac{9.0 - 8.4}{0.030}\,\Omega = 20\,\Omega$.
3. Across the pedal is the terminal voltage: $R = \dfrac{8.4}{0.030}\,\Omega = 280\,\Omega$.
4. Answer: the internal resistance of the battery is $20\,\Omega$, the resistance of the pedal $280\,\Omega$.

### Example 2: two batteries for a street amplifier

A street musician connects two batteries in parallel to an amplifier (treat it as a $6\,\Omega$ resistor): a new one with $U_{g1} = 9\,\mathrm{V}$ and $R_1 = 1\,\Omega$, and a worn-out one with $U_{g2} = 6\,\mathrm{V}$ and $R_2 = 2\,\Omega$. What are the currents through the batteries and the amplifier?

:::risba skica
opis: A circuit with three parallel branches between the top and bottom wires. Left branch: a 9 V battery with its positive terminal at the top and above it an internal resistance of 1 Ω; the current I₁ flows upwards. Middle branch: the amplifier as a 6 Ω resistor; the current I flows downwards. Right branch: a 6 V battery with its positive terminal at the top and above it an internal resistance of 2 Ω; the current I₂ flows upwards.
območje: -2; 0 .. 14; 6
enota: 19
črta: 1; 5,5 -> 11; 5,5
črta: 1; 0,5 -> 11; 0,5
črta: 1; 0,5 -> 1; 1,8
črta: 0,6; 1,8 -> 1,4; 1,8 | debelo
črta: 0,3; 2,2 -> 1,7; 2,2
črta: 1; 2,2 -> 1; 3,2
pravokotnik: 0,6; 3,2 .. 1,4; 4,6
črta: 1; 4,6 -> 1; 5,5
črta: 6; 0,5 -> 6; 2,3
pravokotnik: 5,6; 2,3 .. 6,4; 3,7
črta: 6; 3,7 -> 6; 5,5
črta: 11; 0,5 -> 11; 1,8
črta: 10,6; 1,8 -> 11,4; 1,8 | debelo
črta: 10,3; 2,2 -> 11,7; 2,2
črta: 11; 2,2 -> 11; 3,2
pravokotnik: 10,6; 3,2 .. 11,4; 4,6
črta: 11; 4,6 -> 11; 5,5
napis: 0,1; 2 | 9 V | levo
napis: 0,3; 3,9 | 1 Ω | levo
napis: 5,4; 3 | 6 Ω | levo
napis: 11,9; 2 | 6 V | desno
napis: 11,7; 3,9 | 2 Ω | desno
napis: 1,9; 2,4 | + | desno
napis: 10,1; 2,4 | + | levo
puščica: 2,2; 3,2 -> 2,2; 4,8 | I_1 | desno | rdeča
puščica: 6,9; 4,6 -> 6,9; 3 | I | desno | rdeča
puščica: 9,8; 3,2 -> 9,8; 4,8 | I_2 | levo | rdeča
:::

**Podatki:** $U_{g1} = 9\,\mathrm{V}$, $R_1 = 1\,\Omega$, $U_{g2} = 6\,\mathrm{V}$, $R_2 = 2\,\Omega$, $R = 6\,\Omega$
**Iščemo:** the currents $I_1$, $I_2$, $I$

:::formula
junction: $I_1 + I_2 = I$; loop with the left battery: $U_{g1} - I_1 R_1 - I R = 0$; loop with the right battery: $U_{g2} - I_2 R_2 - I R = 0$
:::

**Rešitev:**

1. We choose the directions of the currents as in the picture: upwards from both batteries, downwards through the amplifier. The rule for the top junction: $I_1 + I_2 = I$.
2. The left loop (battery 1 and the amplifier), going upwards through the battery: $9 - 1 \cdot I_1 - 6 I = 0$, so $I_1 = 9 - 6I$ (in amperes).
3. The right loop (battery 2 and the amplifier): $6 - 2 I_2 - 6 I = 0$, so $I_2 = 3 - 3I$.
4. We substitute into the junction rule: $9 - 6I + 3 - 3I = I$, so $12 = 10 I$ and $I = 1.2\,\mathrm{A}$.
5. Back: $I_1 = 9 - 6 \cdot 1.2 = 1.8\,\mathrm{A}$ and $I_2 = 3 - 3 \cdot 1.2 = -0.6\,\mathrm{A}$.
6. The negative $I_2$ means that the current through the worn-out battery flows downwards: the new battery is charging it. The voltage across the amplifier is $6 \cdot 1.2 = 7.2\,\mathrm{V}$, which is more than the emf of the worn-out battery ($6\,\mathrm{V}$), so the current flows into it.
7. A check with energy: the first battery supplies $9 \cdot 1.8 = 16.2\,\mathrm{W}$. This is distributed as $1.8^2 \cdot 1 + 1.2^2 \cdot 6 + 0.6^2 \cdot 2 + 6 \cdot 0.6 = 16.2\,\mathrm{W}$ (both internal resistances, the amplifier and the charging of the second battery).
8. Answer: $1.8\,\mathrm{A}$ flows through the new battery, $1.2\,\mathrm{A}$ through the amplifier, and $0.6\,\mathrm{A}$ through the worn-out battery in the opposite direction. The worn-out battery does not help the amplifier but takes energy away.

### Example 3: which loudspeaker will be the loudest

In a simplified direct-current model, a practice amplifier works as a source with $U_g = 12\,\mathrm{V}$ and $R_i = 4\,\Omega$. Loudspeakers with resistances of $2\,\Omega$, $4\,\Omega$ and $8\,\Omega$ are available. In which one is the power greatest? The guitarist also has an old loudspeaker with $16\,\Omega$. With what other resistance would he get the same power as with this one?

**Podatki:** $U_g = 12\,\mathrm{V}$, $R_i = 4\,\Omega$, loudspeaker resistances $2\,\Omega$, $4\,\Omega$, $8\,\Omega$ and $16\,\Omega$
**Iščemo:** the power $P$ in each loudspeaker; the resistance that gives the same power as $16\,\Omega$

:::formula
$P = \dfrac{U_g^2 R}{(R + R_i)^2}$
:::

**Rešitev:**

1. The $2\,\Omega$ loudspeaker: $P = \dfrac{12^2 \cdot 2}{(2 + 4)^2}\,\mathrm{W} = 8\,\mathrm{W}$.
2. The $4\,\Omega$ loudspeaker: $P = \dfrac{12^2 \cdot 4}{(4 + 4)^2}\,\mathrm{W} = 9\,\mathrm{W}$. This is the maximum, because $R = R_i$.
3. The $8\,\Omega$ loudspeaker: $P = \dfrac{12^2 \cdot 8}{(8 + 4)^2}\,\mathrm{W} = 8\,\mathrm{W}$. The same as for $2\,\Omega$, but with better efficiency: $\frac{8}{12}$ of the power of the source goes into the loudspeaker instead of $\frac{2}{6}$.
4. Notice: $2 \cdot 8 = 16 = R_i^2$. Two different resistances with the same power have the product $R_i^2$.
5. Now you: calculate the power in the $16\,\Omega$ loudspeaker, find the other resistance using the rule from step 4, and check it.

:::premisli
What is the power in the $16\,\Omega$ loudspeaker, and which other resistance gives the same power?
---
$P = \frac{12^2 \cdot 16}{(16 + 4)^2}\,\mathrm{W} = 5.76\,\mathrm{W}$. The other resistance is $\frac{R_i^2}{16\,\Omega} = \frac{16}{16}\,\Omega = 1\,\Omega$. Check: $\frac{12^2 \cdot 1}{(1 + 4)^2}\,\mathrm{W} = 5.76\,\mathrm{W}$.
:::

## Pogoste napake

- **“A source always has the voltage written on it.”** The terminals have $U_g$ only when the source supplies no current. With a current $I$ the voltage is $U_g - IR_i$. If you forget this, you get too high a voltage at larger currents, and when measuring you cannot tell an old battery from a new one.
- **The voltages of sources always add up.** In a loop the sign depends on the direction in which you go round: a source that you cross from $+$ to $-$ contributes $-U_g$. Sources that face each other are subtracted.
- **A negative current means a wrong calculation.** No: you chose the direction of the current yourself. The minus only says that the current flows the other way. Do not correct the result, just interpret it properly.
- **The smallest load resistance gives the greatest power.** The current is indeed the largest, but the voltage across the load is almost zero. The power is greatest at $R = R_i$, and the efficiency then is only $50\,\%$.
- **Too many junction equations.** With $n$ junctions, only $n - 1$ equations are independent. You get the missing equations from the loops.

## Povzetek

- A real source: emf $U_g$ and internal resistance $R_i$; terminal voltage $U = U_g - IR_i$. The short-circuit current is $\frac{U_g}{R_i}$.
- Junction rule (conservation of charge): the sum of the currents into a junction is equal to the sum of the currents out of it.
- Loop rule (conservation of energy): the sum of the changes in potential around a closed loop is zero. A resistor in the direction of the current $-IR$, a source from $-$ to $+$ $+U_g$.
- Procedure: label the currents, $n - 1$ junction equations, the rest from loops, solve the system. A negative current flows in the opposite direction.
- Power: $P = UI = I^2 R$; in the load $P = \frac{U_g^2 R}{(R + R_i)^2}$, greatest at $R = R_i$, $P_{max} = \frac{U_g^2}{4R_i}$, efficiency then $50\,\%$.
- Two resistances with the product $R_i^2$ receive the same power.

## Drugače: Z analogijo

Imagine a mountain hiking trail with forks. The potential is the altitude, and the current is the number of hikers per minute.

- A **source** is a chairlift: it raises the hikers by $U_g$ metres of height. The internal resistance is the crowding on the chairlift, which “eats up” part of the climb when there is a big rush.
- A **resistor** is a steep descent: the hikers lose height.
- **Loop:** anyone who walks round a circular trail and returns to the starting point has gone down exactly as much as they have climbed.
- **Junction:** at a fork in the trail nobody disappears and nobody appears. As many hikers leave as arrive.

A negative current means that the hikers are walking in the direction opposite to the arrow you drew. In Example 2 the weaker “chairlift” does not raise the hikers: the stronger one drives them down it, in the opposite direction.

## Drugače: Bolj natančno

- **The number of equations.** A circuit with $n$ junctions and $m$ branches has $m$ unknown currents. There are $n - 1$ independent junction equations and $m - n + 1$ independent loops. Together there are exactly $m$ equations.
- **The junction voltage.** In circuits with two junctions it is quicker to look for the voltage $U$ between them. In Example 2 you get $U = 7.2\,\mathrm{V}$ from the equation $\frac{9 - U}{1} + \frac{6 - U}{2} = \frac{U}{6}$, and then each of the currents separately.
- **Why the power is the same when $R \cdot R' = R_i^2$.** If you put $R = \frac{R_i^2}{R'}$ into the expression for the power and multiply the numerator and the denominator by $R'^2$, you get the same expression as for $R'$. The maximum power is where the pair merges into a single resistance: $R = R_i$.
- **Replacement by a single source.** Between two terminals, any circuit of sources and resistances behaves like a single source with some emf and internal resistance. The emf is the voltage of the open terminals, and the internal resistance is the quotient of this voltage and the short-circuit current. This often shortens competition problems.

## Preveri se

? The battery for a wireless microphone is labelled $1.5\,\mathrm{V}$. When is there really this voltage at its terminals?
- At any current.
~ With a current there is less at the terminals, $U = U_g - IR_i$, because part of the voltage stays on the internal resistance.
+ Only when the battery supplies no current.
- When it supplies the maximum power to the load.
~ The maximum power is at $R = R_i$. Then there is only half of the emf at the terminals; the other half stays on the internal resistance.
> The label gives the emf $U_g$. At the terminals of a loaded battery the voltage is lower.

? One load is connected to a battery. We connect another one in parallel with it. What happens to the voltage at the battery terminals?
- It stays the same, because loads connected in parallel have the same voltage.
~ The two loads do have the same voltage as each other, but it depends on the total current from the battery. You forgot about the internal resistance.
+ It decreases.
- It increases, because the total resistance is smaller.
~ A smaller total resistance means a larger current, and this means a larger drop $IR_i$ in the battery, so a lower voltage at the terminals.
> The total resistance decreases and the current from the battery increases, so $U = U_g - IR_i$ falls.

? We connect loudspeakers one at a time to a source with $U_g = 12\,\mathrm{V}$ and $R_i = 3\,\Omega$. Put the loudspeakers in order from the greatest to the smallest power in the loudspeaker.
1. $4\,\Omega$
2. $2\,\Omega$
3. $8\,\Omega$
4. $1\,\Omega$
> $P = \frac{U_g^2 R}{(R + R_i)^2}$ gives $11.76\,\mathrm{W}$ ($4\,\Omega$), $11.52\,\mathrm{W}$ ($2\,\Omega$), $9.52\,\mathrm{W}$ ($8\,\Omega$) and $9\,\mathrm{W}$ ($1\,\Omega$). The power is greatest near $R = R_i = 3\,\Omega$; the smallest resistance does not give the most.

? Read off the data from the circuit in the picture. The internal resistance of the left battery is $1\,\Omega$, of the right one $0.5\,\Omega$. What current flows in the loop?
:::risba skica
opis: A closed loop. On the left vertical side is a 12 V battery, on the right a 3 V battery, and on the top side a 3 Ω resistor. Both batteries have their positive terminal (the longer line) at the top, so in the loop they act against each other.
območje: -2; 0 .. 14; 7
enota: 19
črta: 2; 1 -> 10; 1
črta: 2; 1 -> 2; 3,3
črta: 1,6; 3,3 -> 2,4; 3,3 | debelo
črta: 1,2; 3,7 -> 2,8; 3,7
črta: 2; 3,7 -> 2; 6
črta: 2; 6 -> 5; 6
pravokotnik: 5; 5,6 .. 7; 6,4
črta: 7; 6 -> 10; 6
črta: 10; 1 -> 10; 3,3
črta: 9,6; 3,3 -> 10,4; 3,3 | debelo
črta: 9,2; 3,7 -> 10,8; 3,7
črta: 10; 3,7 -> 10; 6
napis: 1; 3,5 | 12 V | levo
napis: 11; 3,5 | 3 V | desno
napis: 6; 6,5 | 3 Ω | nad
napis: 2,9; 4 | + | desno
napis: 9,1; 4 | + | levo
:::
= 2 A | 0.01
~ 3.33 | You added the voltages as if the sources acted in the same direction. The sources face each other, so $12 - 3$.
~ 3 | You forgot the internal resistances: the current is limited by all three resistances.
> Going round clockwise: $12 - 3 - I(1 + 0.5 + 3) = 0$, so $I = \frac{9}{4.5}\,\mathrm{A} = 2\,\mathrm{A}$. The right battery is being charged.

? When we connect a $4\,\Omega$ resistor to a battery, $0.5\,\mathrm{A}$ flows; with a $9\,\Omega$ resistor, $0.25\,\mathrm{A}$ flows. What is the emf of the battery in volts?
= 2.5 V | 0.01
~ 2 | This is only the voltage across the $4\,\Omega$ resistor ($0.5 \cdot 4$). You forgot the drop across the internal resistance.
~ 2.25 | This is the voltage across the $9\,\Omega$ resistor. Because it does not match $2.0\,\mathrm{V}$, it is clear that you must not ignore the internal resistance.
> From $U_g = I(R + R_i)$ you get the equation $0.5(4 + R_i) = 0.25(9 + R_i)$, so $R_i = 1\,\Omega$ and $U_g = 0.5 \cdot 5\,\mathrm{V} = 2.5\,\mathrm{V}$.

<<RACUN
vrednost: 9/(300+60) | 0.025
vrednost: 0.025*300 | 7.5
vrednost: 9/302*300 | 8.94
vrednost: 9/2 | 4.5
vrednost: (9-8.4)/0.03 | 20
vrednost: 8.4/0.03 | 280
resi: a+b=c, 9-a-6*c=0, 6-2*b-6*c=0 | a, b, c | a=1.8, b=-0.6, c=1.2
vrednost: 9*1.8 | 16.2
vrednost: 1.8^2*1+1.2^2*6+0.6^2*2+6*0.6 | 16.2
vrednost: 12^2*2/(2+4)^2 | 8
vrednost: 12^2*4/(4+4)^2 | 9
vrednost: 12^2*8/(8+4)^2 | 8
vrednost: 12^2*16/(16+4)^2 | 5.76
vrednost: 12^2*1/(1+4)^2 | 5.76
vrednost: 12^2*4/(4+3)^2 | 11.76
vrednost: 12^2*8/(8+3)^2 | 9.52
vrednost: 12^2*2/(2+3)^2 | 11.52
vrednost: 12^2*1/(1+3)^2 | 9
vrednost: 6*1.2 | 7.2
resi: (9-x)/1+(6-x)/2=x/6 | x | 7.2
vrednost: (12+3)/(1+0.5+3) | 3.33
vrednost: 0.5*(4+1) | 2.5
vrednost: (12-3)/(1+0.5+3) | 2
resi: 0.5*(4+x)=0.25*(9+x) | x | 1
>>

:::simboli
U_g | emf | | V | the voltage of an unloaded source
R_i | internal resistance of the source | R_i = \frac{U_g - U}{I} | \Omega
I | electric current (through the load) | I = \frac{U_g}{R + R_i} | A | the formula holds for one source and one load
U | voltage at the terminals of the source | U = U_g - I R_i | V
R | resistance of the load (pedal, loudspeaker, amplifier) | R = \frac{U}{I} | \Omega
P | power in the load | P = I^2 R | W
P_{max} | maximum power in the load | P_{max} = \frac{U_g^2}{4R_i} | W | at $R = R_i$
U_{g1}, U_{g2} | emfs of the first and second battery | | V
R_1, R_2 | internal resistances of the first and second battery | | \Omega
I_1, I_2 | currents through the first and second battery | | A
:::
