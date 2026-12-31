---
izvirnik: 76138c5cc3b9
stanje: preverjeno
demo: ohm
avtor: AI
---

## Zakaj se tega učimo

You already know that an **electric current** $I$ flows in a closed electric circuit (we measure it in amperes, A, with an ammeter) and that it is driven by the **voltage** $U$ of the source (in volts, V, measured with a voltmeter). You have also noticed that one bulb connected to a battery shines more brightly than two bulbs connected in series to the same battery.

Why? Because every component **opposes** the current. We call this property **resistance**. Ohm's law tells you how voltage, current and resistance are related. With it you can calculate how large a current will flow through a bulb, a heater or a charger, and choose the right fuse.

## Razlaga

**1. An experiment.** We connect a resistor to a source whose voltage we can change. We connect the ammeter in series and the voltmeter in parallel with the resistor. We measure:

| $U$ [V] | $I$ [A] |
|---|---|
| 0 | 0 |
| 2 | 0.1 |
| 4 | 0.2 |
| 6 | 0.3 |
| 8 | 0.4 |

When we double the voltage, the current doubles too. **The current is directly proportional to the voltage.** The graph $I(U)$ is a line through the origin.

:::premisli
What current would the ammeter show at a voltage of $10\,\text{V}$? Predict before you look.
---
$0.5\,\text{A}$. Every $2\,\text{V}$ adds $0.1\,\text{A}$, so $10\,\text{V}$ gives five times as much as $2\,\text{V}$.
:::

**2. Resistance.** For this resistor the quotient $\dfrac{U}{I}$ is always the same: $\dfrac{2\,\text{V}}{0.1\,\text{A}} = 20\,\dfrac{\text{V}}{\text{A}}$. We call this constant quotient the **electrical resistance**:

$$R = \frac{U}{I}$$

The unit is the **ohm** ($\Omega$): $1\,\Omega = \dfrac{1\,\text{V}}{1\,\text{A}}$. A resistor has a resistance of $1\,\Omega$ if a current of $1\,\text{A}$ flows through it at a voltage of $1\,\text{V}$.

**3. Ohm's law.** The current through a resistor is directly proportional to the voltage and inversely proportional to the resistance:

$$I = \frac{U}{R} \qquad U = R \cdot I \qquad R = \frac{U}{I}$$

These are three forms of the same law. You choose the one in which the unknown stands alone on the left.

**4. Greater resistance, smaller current.** At the same voltage, a smaller current flows through a greater resistance. On the graph $I(U)$, the line for a greater resistance is less steep.

In the simulation below, set the voltage to $6\,\text{V}$ and the resistance first to $10\,\Omega$, then to $20\,\Omega$. Watch how fast the electrons flow and how the line on the graph tilts.

:::premisli
You have two resistors, $10\,\Omega$ and $40\,\Omega$, at the same voltage. Which one carries the larger current, and how many times larger is it?
---
The $10\,\Omega$ one, and it is four times larger: the resistance is four times smaller, and $I = \dfrac{U}{R}$ is inversely proportional to the resistance.
:::

**5. What the resistance of a wire depends on.** A longer wire has a greater resistance, a thicker one a smaller resistance. It also depends on the substance (copper has a low resistance, which is why cables are made of it) and on the temperature. In a bulb the filament heats up, so its resistance increases during operation and Ohm's law holds for it only approximately.

## Rešeni primeri

### Example 1: current

We connect a battery with a voltage of $4.5\,\text{V}$ to a resistor with a resistance of $30\,\Omega$. How large a current flows?

**Podatki:** $R = 30\,\Omega$, $U = 4.5\,\text{V}$
**Iščemo:** the current $I$

:::formula
Ohm's law in the form with $I$ on the left: $I = \dfrac{U}{R}$
:::

**Rešitev:**

1. Substitute the data: $I = \dfrac{4.5\,\text{V}}{30\,\Omega} = 0.15\,\text{A}$.
2. Answer: a current of $0.15\,\text{A}$ ($150\,\text{mA}$) flows.

### Example 2: voltage

A current of $5\,\text{A}$ flows through a heater with a resistance of $46\,\Omega$. What is the voltage across the heater?

**Podatki:** $R = 46\,\Omega$, $I = 5\,\text{A}$
**Iščemo:** the voltage $U$

:::formula
$U = R \cdot I$
:::

**Rešitev:**

1. $U = 46\,\Omega \cdot 5\,\text{A} = 230\,\text{V}$.
2. Answer: the voltage is $230\,\text{V}$, which is the mains voltage in homes.

### Example 3: resistance from a measurement, with unit conversion

A voltmeter across a bulb shows $6\,\text{V}$, an ammeter $250\,\text{mA}$. What is the resistance of the bulb? What current would flow if we lowered the voltage to $3\,\text{V}$ and the resistance stayed the same?

**Podatki:** $U_1 = 6\,\text{V}$, $I_1 = 250\,\text{mA}$, $U_2 = 3\,\text{V}$, the resistance $R$ stays the same
**Iščemo:** the resistance $R$ and the current $I_2$ at the lower voltage

:::formula
$R = \dfrac{U_1}{I_1}$, then $I_2 = \dfrac{U_2}{R}$
:::

**Rešitev:**

1. Convert the units: $250\,\text{mA} = 0.25\,\text{A}$ (we divide by $1000$).
2. $R = \dfrac{U_1}{I_1} = \dfrac{6\,\text{V}}{0.25\,\text{A}} = 24\,\Omega$.
3. At $3\,\text{V}$: $I_2 = \dfrac{3\,\text{V}}{24\,\Omega} = 0.125\,\text{A}$.
4. We halved the voltage and the current halved, which agrees with direct proportion.
5. Answer: the resistance of the bulb is $24\,\Omega$; at $3\,\text{V}$ a current of $0.125\,\text{A}$ ($125\,\text{mA}$) flows through it.

### Example 4: your turn

A phone charger has an output voltage of $5\,\text{V}$, and a current of $1.2\,\text{A}$ flows through the cable and the phone. What is the total resistance of the cable and the phone? Round the result to one decimal place.

**Podatki:** $U = 5\,\text{V}$, $I = 1.2\,\text{A}$
**Iščemo:** the resistance $R$

:::formula
$R = \dfrac{U}{I}$
:::

**Rešitev:**

1. The unknown is the resistance, so we take the form $R = \dfrac{U}{I}$.
2. The units are already right (V and A), no conversion is needed.
3. Calculate it yourself, then check:

:::premisli
What is $R = \dfrac{5\,\text{V}}{1.2\,\text{A}}$?
---
$R \approx 4.2\,\Omega$ (more precisely $4.166\ldots\,\Omega$, rounded to one decimal place $4.2\,\Omega$).
:::

## Pogoste napake

- **Milliamperes in the formula.** If you substitute $250$ instead of $0.25\,\text{A}$, you get a resistance that is $1000$ times too small. Always convert to A, V and $\Omega$ first.
- **Wrong form of the law.** $I = R \cdot U$ is not true. Use the triangle: $U$ at the top, $R$ and $I$ at the bottom. Cover the unknown and read what is left.
- **“Current gets used up.”** The current through a resistor is no smaller where it leaves than where it enters. In a series circuit the current is the same everywhere. A resistor reduces the current in the *whole* circuit.
- **Resistance depends on voltage.** Not for an ordinary resistor: if you increase the voltage, the current increases, but the resistance stays the same.

## Povzetek

- Resistance $R$ tells you how strongly a component opposes the current. Unit: ohm, $\Omega$.
- Ohm's law: $I = \dfrac{U}{R}$, or $U = R \cdot I$ and $R = \dfrac{U}{I}$.
- At constant resistance, the current is directly proportional to the voltage; the graph $I(U)$ is a line through the origin.
- At the same voltage, a greater resistance means a smaller current.
- Before calculating, convert $\mathrm{mA}$ to $\mathrm{A}$, $\mathrm{kV}$ to $\mathrm{V}$, $\mathrm{k\Omega}$ to $\Omega$.

## Drugače: From everyday life (water in pipes)

Think of an electric circuit as a water supply system:

- **Voltage** is like a difference in height or a pump that pushes the water. The greater it is, the harder it pushes.
- **Current** is like the amount of water that flows through the pipe per second.
- **Resistance** is like a narrowing in the pipe or sand in it. The narrower the pipe, the less water flows.

If the pump pushes twice as hard, twice as much water flows. If you narrow the pipe, less water flows, even though the pump works just the same. This is exactly what $I = \dfrac{U}{R}$ says.

The comparison has its limits: electrons in a wire are not “used up” and do not “run out”, they circulate.

## Drugače: Na sliki

In this lesson's simulation the dots are electrons. Watch:

- When you increase the voltage, the dots flow faster and the resistor heats up more (it glows more strongly). On the graph on the right, the point moves up along the line.
- When you increase the resistance, the dots slow down and the line on the graph becomes less steep.

The graph $I(U)$ is the “fingerprint” of a resistor: a steeper line means a smaller resistance.

## Drugače: Korak za korakom s številkami

The triangle for Ohm's law:

:::risba skica
opis: The triangle for Ohm's law. A horizontal line divides it into two parts: U at the top, R · I at the bottom.
območje: 0; 0 .. 6; 4
enota: 40
lik: 0,5; 0,3 -> 5,5; 0,3 -> 3; 3,8 | modra
črta: 1,5; 1,7 -> 4,5; 1,7 | modra
napis: 3; 2,5 | U | sredina | debelo
napis: 3; 1 | R · I | sredina | debelo
:::

1. Write down the data with units.
2. Convert to units without prefixes (A, V, Ω).
3. Cover the unknown on the triangle:
   - I cover $I$: what remains is $\dfrac{U}{R}$,
   - I cover $U$: what remains is $R \cdot I$,
   - I cover $R$: what remains is $\dfrac{U}{I}$.
4. Substitute the numbers with units and calculate.
5. Check that it makes sense: ordinary school resistors have from a few to a few hundred ohms, and currents range from a few milliamperes to a few amperes.

## Drugače: Bolj natančno

Ohm's law is not a law of nature like the law of conservation of energy but a **property of certain substances**. For metal resistors at a constant temperature the ratio $U/I$ is constant; we call such components *ohmic*.

For a filament bulb this is not exactly true: when the current grows, the filament heats up and its resistance increases, so the graph $I(U)$ is not a straight line but curves downwards. For a diode it is even less true: in one direction it lets through almost no current, in the other it conducts very well.

The resistance of a wire: $R = \zeta \dfrac{l}{S}$, where $l$ is the length, $S$ the cross-sectional area and $\zeta$ the resistivity of the substance. You will learn more about this in secondary school.

## Preveri se

? Voltage $12\,\text{V}$, resistance $40\,\Omega$. What is the current?
- $480\,\text{A}$
~ This is $U \cdot R$. You get the current by dividing: $I = \dfrac{U}{R}$.
+ $0.3\,\text{A}$
- $3.3\,\text{A}$
~ This is $\dfrac{R}{U}$, division the wrong way round. The voltage is at the top: $I = \dfrac{U}{R}$.
> $I = \dfrac{U}{R} = \dfrac{12\,\text{V}}{40\,\Omega} = 0.3\,\text{A}$.

? We double the voltage across a resistor and the resistance stays the same. What happens to the current?
- It stays the same.
~ It is the resistance that stays the same, not the current. At a higher voltage the source drives the electrons harder.
- It halves.
~ The current halves if we double the resistance. Here it is the voltage that changed.
+ It doubles.
> At constant resistance, the current is directly proportional to the voltage.

? A current of $20\,\text{mA}$ flows through a resistor at a voltage of $5\,\text{V}$. What is its resistance?
- $0.25\,\Omega$
~ You get this if you substitute mA as amperes ($20$ instead of $0.02$). First convert to A.
- $100\,\Omega$
~ This is $5 \cdot 20$. Resistance is the quotient $\dfrac{U}{I}$, not the product.
+ $250\,\Omega$
> $20\,\text{mA} = 0.02\,\text{A}$, $R = \dfrac{5\,\text{V}}{0.02\,\text{A}} = 250\,\Omega$. You get the answer $0.25\,\Omega$ if you forget to convert mA to A.

? What does the unit ohm ($\Omega$) measure?
- How fast the electrons flow.
~ The speed of electrons is not a unit of resistance. The ohm tells you the ratio of voltage to current.
+ How much voltage is needed for a current of $1\,\text{A}$ through a component.
- How much charge a component stores.
~ We measure stored charge in coulombs (in capacitors), not in ohms.
> $1\,\Omega = \dfrac{1\,\text{V}}{1\,\text{A}}$: resistance $R$ tells you how many volts you need for every ampere of current.

? We connect two bulbs in series to the same battery as one bulb before. Why do they shine less brightly?
- Because the first bulb uses up current and less is left for the second.
~ Current is not used up: in a series circuit it is the same everywhere. It is smaller in the whole circuit.
+ Because the total resistance is greater, so at the same voltage the current in the whole circuit is smaller.
- Because the voltage of the battery drops to half.
~ The voltage of the battery stays the same. It is shared between the bulbs, and the current decreases because of the greater total resistance.
> A greater total resistance at the same voltage means a smaller current ($I = \dfrac{U}{R}$), so both bulbs shine less brightly.

:::simboli
R | electrical resistance | R = \dfrac{U}{I} | Ω
U | voltage | U = R \cdot I | V
I | electric current | I = \dfrac{U}{R} | A
U_1 | voltage in the first measurement | | V
I_1 | current in the first measurement | | A
U_2 | lower voltage (second measurement) | | V
I_2 | current at the lower voltage | I_2 = \dfrac{U_2}{R} | A
:::
