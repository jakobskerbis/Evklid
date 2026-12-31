---
izvirnik: 2a8b1d9176fe
stanje: preverjeno
demo: ohm
avtor: AI
---

## Zakaj se tega učimo

Maja is travelling with her parents towards Piran. In the car her father has a cup heater, which he plugs into the car socket with a voltage of $12\,\text{V}$. In the middle of the Karst the heater stops heating. Her father finds the cause: a $0.25\,\text{A}$ fuse has blown in the plug of the cable, put there by the previous owner of the car. There are two spares in the glove compartment, one rated at $0.25\,\text{A}$ and one at $1\,\text{A}$. The heater is labelled as having a heating wire with a resistance of $20\,\Omega$.

Which fuse should they put in? One that is too weak will blow again, while one that is too strong would not protect the cable. The answer lies in the relationship between voltage, current and resistance described by **Ohm's law**. The same relationship tells you how much current flows through a hairdryer in a hotel room and how much through a map-reading light. All the electric circuits that come in the next lesson rest on it too.

## Razlaga

**First, Maja's example.** At home Maja connects the heater to an adjustable source. The circuit is shown in the picture: the ammeter is in the same branch as the heater, while the voltmeter is connected to its two ends.

:::risba skica
opis: A closed circuit. On the left is a source with voltage U, the positive terminal at the top. Along the top wire the current goes first through the ammeter (a circle with the letter A), then through the heating wire with resistance R = 20 ohms (a rectangle). The voltmeter (a circle with the letter V) is connected by two wires to both ends of the heating wire, in parallel with it. The arrow I below the bottom wire shows the direction of the current from plus through the load back to minus. The arrow e⁻ above the bottom wire shows that the electrons move in the opposite direction.
območje: -1; 0 .. 14; 9
črta: 1; 4,8 -> 1; 7 -> 13; 7 -> 13; 2 -> 1; 2 -> 1; 4,2
črta: 0,2; 4,8 -> 1,8; 4,8 | debelo
črta: 0,6; 4,2 -> 1,4; 4,2 | debelo
napis: 1,8; 5,2 | + | desno
napis: 1,8; 3,8 | − | desno
napis: 0; 4,5 | U | levo
krog: 4; 7 | 0,6 | ozadje
napis: 4; 7 | A | sredina
napis: 4; 7,6 | ammeter | nad
pravokotnik: 7,8; 6,5 .. 10,2; 7,5 | ozadje
napis: 9; 7,5 | R = 20 Ω | nad
črta: 7; 7 -> 7; 4,5 -> 11; 4,5 -> 11; 7
točka: 7; 7 | | nad | polno
točka: 11; 7 | | nad | polno
krog: 9; 4,5 | 0,6 | ozadje
napis: 9; 4,5 | V | sredina
napis: 9; 3,9 | voltmeter | pod
puščica: 9; 1,2 -> 5; 1,2 | I | pod
puščica: 3; 2,6 -> 6; 2,6 | e⁻ | nad
:::

Maja gradually increases the voltage and writes down the current. She takes each reading immediately after switching on, so that the wire has no time to heat up:

| $U$ [V] | $I$ [A] | $U/I$ [V/A] |
|---|---|---|
| 3 | 0,15 | 20 |
| 6 | 0,30 | 20 |
| 9 | 0,45 | 20 |
| 12 | 0,60 | 20 |

When the voltage doubles, the current doubles too. The quotient $U/I$ is the same in every row, $20$. So at $12\,\text{V}$ in the car $0.60\,\text{A}$ flows. The $0.25\,\text{A}$ fuse is too weak: the current of $0.60\,\text{A}$ is more than twice its rated current, so it blew and would blow again. They put in the $1\,\text{A}$ one. While driving, the voltage in the socket is slightly higher, approximately $14\,\text{V}$, while the resistance of the heating wire changes only slightly when it heats up. The current is then about $0.7\,\text{A}$, still below $1\,\text{A}$.

:::premisli
What current would flow if Maja increased the voltage to $15\,\text{V}$? Predict it without a calculator.
---
$0.75\,\text{A}$. Every $3\,\text{V}$ brings $0.15\,\text{A}$. The voltage $15\,\text{V}$ is five times $3\,\text{V}$, so the current is $5 \cdot 0.15\,\text{A}$.
:::

Everything below follows from this one example: what exactly current is, what drives it, what opposes it and why the ratio is constant.

**1. Electric current.** Electric current is the ordered motion of charged particles. In a metal conductor it is the free electrons that move. The electric current $I$ tells us how much charge flows through the cross-section of a conductor per unit of time. We divide the charge that flows through the cross-section by the time in which it flows:

$$I = \frac{e}{t}$$

Here $e$ is the charge that flows through the cross-section of the conductor in time $t$. The unit of charge is the ampere second ($\text{As}$), as in the lesson on charge; $1\,\text{As} = 1\,\text{C}$ (coulomb). The unit of current is the **ampere** ($\text{A}$): $1\,\text{A}$ means that $1\,\text{As}$ of charge flows every second.

**2. Direction of the current.** By convention the direction of the current is from the plus to the minus of the source. The electrons actually move in the opposite direction (the arrow e⁻ in Maja's picture), but this does not matter for calculations.

**3. Voltage.** For a current to flow, a source (a battery, a socket) must create an **electric voltage** $U$. You already know the voltage between two terminals: the work of the electric force per unit of charge, $U = A_e/e$. You can picture it as a “push” that drives charges around the circuit. The unit is the **volt** ($\text{V}$). We measure voltage with a voltmeter, which we connect in **parallel** with the load. We measure current with an ammeter, which we connect in **series**, i.e. in the same branch of the circuit. Both are already drawn in Maja's picture above.

**4. Electrical resistance.** A conductor opposes the current because the electrons collide with the ions of the crystal lattice on their way. This property is called **electrical resistance** $R$. The unit is the **ohm** ($\Omega$). The larger the resistance, the smaller the current at the same voltage.

**5. Ohm's law.** Why is the current proportional to the voltage? A voltage $U$ across a wire of length $l$ creates a field $E = U/l$ in it, just like $U = Ed$ between two plates. Because of collisions with the ions, the electrons do not accelerate without end but creep along at an average velocity proportional to $E$. It is similar with a small ball sinking in honey: the honey slows it down more, the faster it moves, so after a short time it sinks at a constant velocity, and twice the force gives it twice the final velocity. Twice the voltage gives a field twice as strong, a drift twice as fast and twice the current.

For metal conductors at constant temperature, therefore:

$$U = I \cdot R \qquad \Rightarrow \qquad I = \frac{U}{R}, \quad R = \frac{U}{I}$$

We have $1\,\Omega = 1\,\dfrac{\text{V}}{\text{A}}$. If we double the voltage at the same resistance, the current doubles too. If we double the resistance at the same voltage, the current halves.

The picture below shows the current against resistance at $U = 12\,\text{V}$. At $20\,\Omega$ a current of $0.60\,\text{A}$ flows, at $40\,\Omega$ only $0.30\,\text{A}$. Predict: what will the current be at $20\,\Omega$ when $U = 24\,\text{V}$? Then in the app move the slider to $24\,\text{V}$, check your prediction and also read the current at $40\,\Omega$. Is the ratio still $2 : 1$?

:::risba graf
opis: Current I in amperes against resistance R in ohms from 10 to 60 ohms at voltage U = {U} V. The curve falls: larger resistance, smaller current. At 20 ohms {U/20:.2} A flows, at 40 ohms {U/40:.2} A, which is exactly half.
x: 0 .. 70 | 10 | R [Ω]
y: 0 .. 2,5 | 0,5 | I [A]
drsnik: U | 4 .. 24 | 4 | 12 | voltage U in volts
f: U/x | modra | 10 .. 60
točka: 20; U/20 | {U/20:.2} A | nad desno
točka: 40; U/40 | {U/40:.2} A | nad desno
podnapis: At U = {U} V: twice the resistance, half the current.
:::

**6. Graphical representation.** If we draw the graph $I(U)$ for a metal resistor, we get a straight line through the origin. The steeper the line, the smaller the resistance.

:::risba graf
opis: Graph of the current I in amperes against the voltage U in volts from 0 to 12 V. The solid line is Maja's heater with a resistance of 20 ohms: at 12 V it reaches 0.6 A. The dashed line is a resistor with resistance R = {R} ohms: at 12 V it reaches {12/R:.2} A. Both pass through the origin; the line for the larger resistance is less steep.
x: 0 .. 12 | 3 | U [V]
y: 0 .. 0,7 | 0,1 | I [A]
drsnik: R | 25 .. 80 | 5 | 40 | resistance for the dashed line in ohms
f: x/20 | modra | 0 .. 12
f: x/R | oranžna črtkano | 0 .. 12
napis: 8; 0,45 | 20 Ω | levo
točka: 12; 0,6 | 0,60 A | nad levo
točka: 12; 12/R | | nad | polno
napis: 9; 9/R | {R} Ω | pod desno
podnapis: At 12 V: 20 Ω gives 0.60 A, {R} Ω gives {12/R:.2} A.
:::

The picture shows the initial state, $40\,\Omega$. In the app, move the slider to $80\,\Omega$: the dashed line becomes less and less steep, and at $12\,\text{V}$ it drops to $0.15\,\text{A}$.

In the simulation below (“Electric current and Ohm's law”) set the resistance to $20\,\Omega$ and increase the voltage from $0$ to $12\,\text{V}$. Watch the current grow in the same steps as in Maja's table. Then double the resistance and see by how much the current drops at the same voltage.

:::premisli
Why is the line for $40\,\Omega$ exactly half as steep as the line for $20\,\Omega$?
---
At every voltage half the current flows through twice the resistance, $I = \dfrac{U}{R}$. Every point on the dashed line is therefore at half the height, for example $0.3\,\text{A}$ instead of $0.6\,\text{A}$ at $12\,\text{V}$.
:::

**7. Resistance of a wire and resistivity.** The resistance of a wire depends on the substance and on the shape of the wire. A wire twice as long is like two identical wires connected one after the other: the electrons have to cross twice as much crystal lattice, so the resistance is twice as large. A wire with twice the cross-section $S$ is like two identical wires side by side: the current has twice as many paths available, so the resistance is half as large. So for a homogeneous wire of length $l$ and cross-section $S$:

$$R = \frac{\zeta\,l}{S}$$

The quantity $\zeta$ (the Greek letter zeta) is the **resistivity** of the substance. It tells us the resistance of a piece of the substance with a length of $1\,\text{m}$ and a cross-section of $1\,\text{m}^2$. The unit is $\Omega\,\text{m}$. This is the symbol used in the formula sheet at the Matura; in some places it is denoted by $\rho$, which you should not confuse with density. The cross-section of wires is usually given in $\text{mm}^2$; convert it before substituting: $1\,\text{mm}^2 = 10^{-6}\,\text{m}^2$.

| substance | $\zeta$ [$\Omega\,\text{m}$] |
|---|---|
| copper | $1.7 \cdot 10^{-8}$ |
| aluminium | $2.7 \cdot 10^{-8}$ |
| iron | $1.0 \cdot 10^{-7}$ |
| nichrome | $1.1 \cdot 10^{-6}$ |

That is why cables are made of copper, which has a very small resistivity. Heating wires, on the other hand, are made of alloys such as nichrome, which have a resistivity more than fifty times larger. The resistivity of metals increases with temperature, so the resistance of a bulb filament increases when it heats up.

## Rešeni primeri

### Example 1: current from charge and time

At a motorway service area Maja charges her phone. A charge of $60\,\text{As}$ flows through the charger cable in $20\,\text{s}$. What current flows along the cable?

**Podatki:** $t = 20\,\text{s}$, $e = 60\,\text{As}$
**Iščemo:** current $I$

:::formula
$I = \dfrac{e}{t}$
:::

**Rešitev:**

1. We use the definition of current: $I = \dfrac{e}{t}$. Why: current tells us how much charge flows in one second.
2. We substitute: $I = \dfrac{60\,\text{As}}{20\,\text{s}} = 3\,\text{A}$.
3. We check the units: $\dfrac{\text{As}}{\text{s}} = \text{A}$. ✓
4. Answer: a current of $3\,\text{A}$ flows along the cable.

### Example 2: Ohm's law

In a hotel room Maja plugs a hairdryer into a socket. The mains voltage in Slovenia and elsewhere in Europe is $U = 230\,\text{V}$, and the heating wire of the hairdryer has a resistance of $R = 46\,\Omega$. What current flows through the hairdryer?

**Podatki:** $R = 46\,\Omega$, $U = 230\,\text{V}$
**Iščemo:** current $I$

:::formula
Ohm's law in the form with $I$ on the left: $I = \dfrac{U}{R}$
:::

**Rešitev:**

1. Ohm's law links all three quantities, so we rearrange it for the current: $I = \dfrac{U}{R}$.
2. We substitute: $I = \dfrac{230\,\text{V}}{46\,\Omega} = 5\,\text{A}$.
3. We check that it makes sense: at $230\,\text{V}$ and $5\,\text{A}$ the resistance would indeed be $\dfrac{230}{5} = 46\,\Omega$. ✓
4. Answer: a current of $5\,\text{A}$ flows through the hairdryer. This is considerably less than the current at which a household circuit breaker trips (usually $10\,\text{A}$ or $16\,\text{A}$), so it is safe to plug in the hairdryer.

### Example 3: a fuse determines the smallest resistance (the reverse question)

Maja's father has a splitter for the car socket with a $1\,\text{A}$ fuse in its plug. a) What is the smallest resistance a heating device at $12\,\text{V}$ may have so that the current does not exceed $1\,\text{A}$? b) May Maja connect another heater with a resistance of $8\,\Omega$ through the splitter?

**Podatki:** $U = 12\,\text{V}$, $I_{\max} = 1\,\text{A}$, the other heater $R_2 = 8\,\Omega$
**Iščemo:** a) the smallest resistance $R_{\min}$, b) the current $I_2$ through the other heater

:::formula
$R_{\min} = \dfrac{U}{I_{\max}}$, then $I_2 = \dfrac{U}{R_2}$
:::

**Rešitev:**

**a)**
1. At constant voltage a smaller resistance means a larger current. The largest permitted current therefore determines the smallest resistance: $R_{\min} = \dfrac{U}{I_{\max}}$.
2. $R_{\min} = \dfrac{12\,\text{V}}{1\,\text{A}} = 12\,\Omega$.

**b)**
1. Current through the other heater: $I_2 = \dfrac{U}{R_2} = \dfrac{12\,\text{V}}{8\,\Omega} = 1.5\,\text{A}$. Why: Ohm's law gives the current from the voltage and the resistance.
2. We compare: $1.5\,\text{A} > 1\,\text{A}$, because $8\,\Omega < 12\,\Omega$. The two views agree. ✓
3. Answer: the resistance must be at least $12\,\Omega$. Maja must not connect the $8\,\Omega$ heater, because sooner or later the fuse would blow.

### Example 4 – now it's your turn

At night Maja reads a paper map on the back seat by a small light connected to $12\,\text{V}$, which has a resistance of $48\,\Omega$ when lit. How much charge flows through the light in $10$ minutes of reading?

**Podatki:** $U = 12\,\text{V}$, $R = 48\,\Omega$, $t = 10\,\text{min}$
**Iščemo:** charge $e$

:::formula
$I = \dfrac{U}{R}$, then $e = I \cdot t$
:::

**Rešitev:**

1. Current through the light: $I = \dfrac{U}{R} = \dfrac{12\,\text{V}}{48\,\Omega} = 0.25\,\text{A}$. Why: we do not know the charge, but we get the current from Ohm's law.
2. Time in seconds: $t = 10 \cdot 60\,\text{s} = 600\,\text{s}$. Why: the current is in amperes, i.e. $\text{As}$ per second, so the time must be in seconds.
3. Now it's your turn: from $I = \dfrac{e}{t}$ express the charge and calculate.

:::premisli
How much charge flows through the light?
---
$e = I \cdot t = 0.25\,\text{A} \cdot 600\,\text{s} = 150\,\text{As}$. A charge of $150\,\text{As}$ flows through the light.
:::

### Example 5: how long is the heating wire?

The heating wire of Maja's cup heater has a resistance of $20\,\Omega$. It is made of nichrome wire with a cross-section of $0.10\,\text{mm}^2$. The resistivity of nichrome is $1.1 \cdot 10^{-6}\,\Omega\,\text{m}$. How long is the wire?

**Podatki:** $R = 20\,\Omega$, $S = 0.10\,\text{mm}^2$, $\zeta = 1.1 \cdot 10^{-6}\,\Omega\,\text{m}$
**Iščemo:** length of the wire $l$

:::formula
$R = \dfrac{\zeta\,l}{S}$, so $l = \dfrac{R\,S}{\zeta}$
:::

**Rešitev:**

1. Convert the cross-section to square metres, because $\zeta$ is in $\Omega\,\text{m}$: $S = 0.10 \cdot 10^{-6}\,\text{m}^2 = 1.0 \cdot 10^{-7}\,\text{m}^2$.
2. From $R = \dfrac{\zeta\,l}{S}$ express the length: multiply by $S$ and divide by $\zeta$, $l = \dfrac{R\,S}{\zeta}$.
3. Substitute: $l = \dfrac{20\,\Omega \cdot 1.0 \cdot 10^{-7}\,\text{m}^2}{1.1 \cdot 10^{-6}\,\Omega\,\text{m}} \approx 1.8\,\text{m}$.
4. Units: $\dfrac{\Omega \cdot \text{m}^2}{\Omega\,\text{m}} = \text{m}$. ✓
5. Answer: the wire is approximately $1.8\,\text{m}$ long. That is why it is wound into a tight coil in the heater. A copper wire with the same cross-section would have to be more than $100\,\text{m}$ long for the same resistance.

## Pogoste napake

- **Swapping the formulas.** “$I = \dfrac{R}{U} = \dfrac{20}{10} = 2\,\text{A}$.” A larger resistance would then give a larger current, which contradicts everything resistance means. Use the triangle to help you: $U$ is at the top, $I$ and $R$ at the bottom; cover the quantity you are looking for. Check at the end: larger resistance, smaller current.
- **Multiplying instead of dividing.** “The current is $U \cdot R$, because both affect it.” At $12\,\text{V}$ and $3\,\Omega$ this gives you as much as $36\,\text{A}$. The unit $\text{V} \cdot \Omega$ is not the ampere, which warns you. The current is $\dfrac{U}{R}$; we multiply only in $U = I \cdot R$.
- **“Larger voltage, larger resistance.”** Because the current changes at a larger voltage, it seems that the resistance changes too. Resistance is a property of the resistor (substance, length, cross-section), not of the voltage. For a metal resistor the current doubles when the voltage is doubled, but $U/I$ stays the same.
- **Swapped measurements.** “I connect the ammeter in parallel so that it measures the current next to the resistor.” An ammeter has a very small resistance, so a large current would flow through it in parallel. We connect an ammeter in series and a voltmeter in parallel.
- **Forgotten conversion.** “$I = \dfrac{6\,\text{V}}{2\,\text{k}\Omega} = 3\,\text{A}$.” Kilo means a thousand, so $2\,\text{k}\Omega = 2000\,\Omega$ and $I = 0.003\,\text{A} = 3\,\text{mA}$. Before substituting, convert everything to $\text{V}$, $\text{A}$, $\Omega$ and $\text{s}$.

## Povzetek

- Electric current is the ordered motion of charges: $I = \dfrac{e}{t}$, unit ampere ($\text{A}$).
- Voltage ($\text{V}$) drives the current, resistance ($\Omega$) opposes it.
- Ohm's law: $U = I \cdot R$, so $I = \dfrac{U}{R}$ and $R = \dfrac{U}{I}$.
- For metal resistors at constant temperature the current is proportional to the voltage, and the graph $I(U)$ is a straight line through the origin.
- We connect an ammeter in series and a voltmeter in parallel.
- Resistance of a wire: $R = \dfrac{\zeta\,l}{S}$; $\zeta$ is the resistivity of the substance in $\Omega\,\text{m}$.

## Drugače: Z analogijo

**A water circuit.** A pump raises water to the top of a hill, and from there the water flows down a pipe and back to the pump. The pump is the source, the height difference is the voltage, and a narrow section of the pipe is the resistance. The current is how much water flows past a chosen place per second.

- Twice the height difference with the same pipe: twice as much water flows per second. This is $I \sim U$ at constant $R$.
- A narrow section of pipe twice as long (twice the resistance) at the same height: the flow drops to half. This is $I \sim \dfrac{1}{R}$ at constant $U$.
- Water is not “used up” in the pipe: as much flows out of the narrow section as flows into it. The current is also the same before and after the load.

The analogy has a limit. Water flows quickly, while the electrons in a wire creep along very slowly. The current nevertheless starts almost immediately around the whole circuit, because when it is switched on, the electrons in the entire wire start moving at the same time.

## Drugače: Bolj natančno

**Resistance of a wire.** Resistance depends on the substance (copper conducts better than iron), on the temperature and on the shape of the wire. For a homogeneous wire of length $l$ and cross-section $S$

$$R = \zeta \cdot \frac{l}{S},$$

where $\zeta$ is the **resistivity** of the substance. A wire twice as long has twice the resistance, while twice the cross-section gives half the resistance.

**The limits of Ohm's law.** Ohm's law does not hold for all substances and devices. For a diode or a light-emitting diode (LED) the graph $I(U)$ is not a straight line: the quotient $U/I$ changes with voltage. In a filament bulb the resistance increases when the filament heats up, so the graph $I(U)$ is not a straight line. Resistors for which Ohm's law holds are called ohmic. It is important to distinguish between the law ($I \sim U$ at constant temperature) and the definition of resistance ($R = U/I$), which we can calculate for any load.

## Preveri se

? Three statements about a metal resistor at constant temperature are true, one is not. Which is the odd one out?
- The graph $I(U)$ is a straight line through the origin.
~ This statement is true: the current is directly proportional to the voltage, so the graph is a straight line through the origin.
- The quotient $\dfrac{U}{I}$ is the same at all voltages.
~ This statement is true: this constant quotient is precisely the resistance; in Maja's case it was always $20\,\Omega$.
- If we double the voltage, the current doubles.
~ This statement is true, it is Ohm's law. The statement you are looking for is the one that claims the resistance changes with voltage.
+ If we double the voltage, the resistance doubles.
> Resistance is a property of the resistor (substance, length, cross-section, temperature). When we double the voltage, the current doubles, but the resistance $\dfrac{U}{I}$ stays the same.

? An extension lead has a copper wire with a length of $25\,\text{m}$ and a cross-section of $1.5\,\text{mm}^2$. The resistivity of copper is $1.7 \cdot 10^{-8}\,\Omega\,\text{m}$. What is the resistance of the wire?
= 0.28 Ω | 0.01
~ 2.8·10^-7 | You did not convert the cross-section to $\text{m}^2$: $1.5\,\text{mm}^2 = 1.5 \cdot 10^{-6}\,\text{m}^2$.
~ 6.4·10^-13 | You multiplied by the cross-section. A larger cross-section means a smaller resistance, so we divide by the cross-section.
> $R = \dfrac{\zeta\,l}{S} = \dfrac{1.7 \cdot 10^{-8}\,\Omega\,\text{m} \cdot 25\,\text{m}}{1.5 \cdot 10^{-6}\,\text{m}^2} \approx 0.28\,\Omega$. A small resistance is desirable in a cable, because little voltage is lost across it.

? A charge of $10\,\text{As}$ flows through a bulb in $5\,\text{s}$. What is the current?
= 2 A | 0.05
~ 50 | You multiplied the charge and the time. Current is charge *per* second, so we divide the charge by the time.
~ 0.5 | You divided the time by the charge. The unit would be $\text{s}/\text{As}$, not the ampere.
~ 15 | You added the charge and the time. We cannot add quantities with different units.
> Current is charge per unit of time: $I = \dfrac{10\,\text{As}}{5\,\text{s}} = 2\,\text{A}$.

? A heater at $12\,\text{V}$ with a resistance of $20\,\Omega$ is replaced by a heater with a resistance of $60\,\Omega$. The voltage stays the same. What happens to the current?
- The current triples.
~ A larger resistance opposes the current more, so the current cannot increase. At constant voltage $I \sim \dfrac{1}{R}$.
- The current stays the same, because the voltage is the same.
~ Perhaps you think that only the voltage determines the current. The current depends on both, $I = \dfrac{U}{R}$.
+ The current drops to a third.
- The current drops to a half.
~ The resistance has not doubled but tripled: $60\,\Omega$ is three times $20\,\Omega$, so the current is three times smaller.
> At constant voltage the current is inversely proportional to the resistance. Three times the resistance gives a current three times smaller: $0.60\,\text{A}$ drops to $\dfrac{12\,\text{V}}{60\,\Omega} = 0.20\,\text{A}$.

? Nik is calculating the current through a resistor in a satnav with a resistance of $4\,\text{k}\Omega$ at a voltage of $12\,\text{V}$. 1) $I = \dfrac{U}{R}$. 2) $I = \dfrac{12\,\text{V}}{4\,\Omega} = 3\,\text{A}$. 3) The current through the resistor is $3\,\text{A}$. Which step is wrong?
- Step 1
~ The formula is correct: current is voltage divided by resistance.
+ Step 2
- Step 3
~ Step 3 only copies the result from step 2; the mistake was made earlier.
- None
~ The resistance is several thousand ohms and the voltage only $12\,\text{V}$, so much less than $1\,\text{A}$ must flow. The result $3\,\text{A}$ is a thousand times too large.
> In step 2 Nik forgot to convert the kilohms: $4\,\text{k}\Omega = 4000\,\Omega$. The correct result is $I = \dfrac{12\,\text{V}}{4000\,\Omega} = 0.003\,\text{A} = 3\,\text{mA}$.

? Luka measured the current through an unknown resistor at several voltages and drew a graph. Read off the marked point from the graph and calculate the resistance.
:::risba graf
opis: Graph of the current I in amperes against the voltage U in volts. The line passes through the origin. The marked point lies at a voltage of 8 V and a current of 0.2 A.
x: 0 .. 10 | 2 | U [V]
y: 0 .. 0,3 | 0,05 | I [A]
f: x/40 | modra | 0 .. 10
točka: 8; 0,2 | | nad | polno
:::
= 40 Ω | 1
~ 0.025 | You divided the current by the voltage. Resistance is $\dfrac{U}{I}$, not $\dfrac{I}{U}$.
~ 4 | You took the current as $2$ instead of $0.2\,\text{A}$. Look at the decimal point on the $I$ axis.
~ 1.6 | You multiplied the voltage and the current. The unit $\text{V} \cdot \text{A}$ is not the ohm; resistance is $\dfrac{U}{I}$.
> The point lies at $8\,\text{V}$ and $0.2\,\text{A}$, so $R = \dfrac{8\,\text{V}}{0.2\,\text{A}} = 40\,\Omega$. Because the graph is a straight line through the origin, every point gives the same resistance.

? Put in order the steps for measuring resistance with an ammeter and a voltmeter.
1. With the source switched off, assemble the source–resistor–ammeter circuit (with the ammeter on a range larger than the expected current), and connect the voltmeter to both ends of the resistor.
2. Switch on the source.
3. Read the voltage and the current.
4. Calculate the resistance as the quotient $\dfrac{U}{I}$.
> We assemble the circuit without voltage, and set the ammeter to a large enough range before current flows through it, otherwise we could damage it. Only when the source is switched on can we read $U$ and $I$; we calculate the resistance from the measured values.

:::simboli
I | electric current | I = \dfrac{e}{t} | A
e | electric charge | | A\,s | 1 A s = 1 C
t | time | | s
U | electric voltage | U = I \cdot R | V
R | electrical resistance | R = \dfrac{U}{I} | Ω | for a wire also $R = \zeta l/S$; for a metal at constant temperature it is constant
E | electric field strength in the wire | E = \dfrac{U}{l} | V/m
A_e | work of the electric force | U = \dfrac{A_e}{e} | J
\zeta | resistivity of the substance | R = \dfrac{\zeta\,l}{S} | Ω\,m | $\zeta$ on the formula sheet, in some places $\rho$
l | length of the wire | | m
S | cross-section of the wire | | m^2
R_{\min} | smallest permitted resistance | R_{\min} = \dfrac{U}{I_{\max}} | Ω
I_{\max} | rated current of the fuse | | A
R_2 | resistance of the other heater | | Ω
I_2 | current through the other heater | I_2 = \dfrac{U}{R_2} | A
:::

<<RACUN
vrednost: 12/20 | 0.6
vrednost: 15/20 | 0.75
vrednost: 12/40 | 0.3
vrednost: 12/80 | 0.15
vrednost: 60/20 | 3
vrednost: 230/46 | 5
vrednost: 12/1 | 12
vrednost: 12/8 | 1.5
vrednost: 12/60 | 0.2
vrednost: 8/2 | 4
vrednost: 14/20 | 0.7
vrednost: 12/4000 | 0.003
vrednost: 12/48 | 0.25
vrednost: 0.25*600 | 150
vrednost: 10/5 | 2
vrednost: 10/20 | 0.5
vrednost: 8/0.2 | 40
vrednost: 20*0.10*10^-6/(1.1*10^-6) | 1.818
vrednost: 20*0.10*10^-6/(1.7*10^-8) | 117.6
vrednost: 1.7*10^-8*25/(1.5*10^-6) | 0.2833
>>
