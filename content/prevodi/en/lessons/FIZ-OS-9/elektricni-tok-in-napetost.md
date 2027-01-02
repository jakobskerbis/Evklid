---
izvirnik: 8649f8506d32
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the bottom of a kettle it says $230\,\mathrm{V}$. In a kitchen scale there is a $3\,\mathrm{V}$ button cell. On the phone charger lying next to the toaster it says $5\,\mathrm{V}$ and $2\,\mathrm{A}$.

The kettle boils a litre of water in three minutes. The scale runs for several months on a single button cell. What is it that flows through the kettle's cable in so much greater amounts than through the scale? And what do the letters V and A mean?

Once you can measure current and voltage, you will understand the labels on appliances, choose the right battery and build a circuit safely in experiments.

## Razlaga

**The first pattern: how much charge per second.** From the previous lesson you know that $e$ is the amount of charge and that we measure it in $\mathrm{As}$. When a circuit is closed, charged particles move around it. In metal wires these are electrons. Suppose we could count how much charge flows through the cables of three kitchen appliances:

| Appliance | charge | time |
|---|---|---|
| kettle | $90\,\mathrm{As}$ | $10\,\mathrm{s}$ |
| microwave oven | $50\,\mathrm{As}$ | $10\,\mathrm{s}$ |
| LED light under a cupboard | $3\,\mathrm{As}$ | $20\,\mathrm{s}$ |

Through which appliance does “more flow”? You cannot compare the charges alone, because the times are different. Divide the charge by the time: the kettle $9\,\mathrm{As}$ every second, the oven $5\,\mathrm{As}$, the light only $0.15\,\mathrm{As}$.

This ratio is called the **electric current** $I$. It tells you how much charge flows through the cross-section of a conductor (an imaginary cut through the wire) in one second:

$$I = \frac{e}{t}$$

The unit is the **ampere** ($\mathrm{A}$): $1\,\mathrm{A} = 1\,\mathrm{As/s}$. This is where the name of the unit of charge comes from: $1\,\mathrm{As}$ is the charge that flows in $1\,\mathrm{s}$ at a current of $1\,\mathrm{A}$. We write smaller currents in milliamperes: $1\,\mathrm{A} = 1000\,\mathrm{mA}$.

Electrons flow from the negative terminal of the source to the positive one. The direction of current was agreed before electrons were known, so in circuit diagrams the arrow points from $+$ to $-$.

**The second pattern: where to measure current.** We measure current with an **ammeter**. We build a circuit from a battery, a switch and a bulb. We insert the ammeter once before the bulb and once after it:

| Where the ammeter is | it shows |
|---|---|
| between the battery and the bulb | $0.30\,\mathrm{A}$ |
| between the bulb and the switch | $0.30\,\mathrm{A}$ |

:::premisli
You now move the ammeter to between the switch and the battery. What does it show: more, less or the same as in the other two places?
---
The same, $0.30\,\mathrm{A}$. Electrons are not used up in the bulb, they circulate. As many leave the bulb as enter it.
:::

The rule that follows from this: in a circuit with one path the current is the same everywhere. So it does not matter where in the circuit you put the ammeter, as long as all of the current flows through it. That is why we break the circuit and insert the ammeter into the gap. We say that we connect it **in series**.

An ammeter offers almost no opposition to the current; to the current it is like a piece of wire. If you connected it directly to the ends of the battery or in parallel with the bulb, a very large current would flow through it. The fuse inside it would blow, or the meter would be destroyed. On an ammeter, first choose the largest **measuring range** (for example $10\,\mathrm{A}$) and reduce it only when you see that the current is small.

**The third pattern: what a voltmeter shows.** A **voltmeter** has two leads. You touch two points of the circuit with them without breaking the circuit. In the same circuit with a $4.5\,\mathrm{V}$ battery we get:

| Where the voltmeter leads are | switch | it shows |
|---|---|---|
| on the battery terminals | closed | $4.5\,\mathrm{V}$ |
| on the ends of the bulb | closed | $4.5\,\mathrm{V}$ |
| on the ends of a piece of wire | closed | $0\,\mathrm{V}$ |
| on the ends of the bulb | open | $0\,\mathrm{V}$ |

So a voltmeter does not measure something that flows through one point, but a difference between two points. This difference is called **voltage** $U$, and its unit is the **volt** ($\mathrm{V}$). A source drives charge around the circuit with its voltage, just as a pump drives water. A larger voltage means that each $\mathrm{As}$ of charge transfers more energy: at $1\,\mathrm{V}$ this is $1\,\mathrm{J}$.

:::premisli
The same current flows through the bulb and through the piece of wire. Why does the voltmeter show $4.5\,\mathrm{V}$ across the bulb but $0\,\mathrm{V}$ across the wire?
---
In the bulb the charge gives up energy, which is converted into light and heat. In the short copper wire it gives up almost none. A voltmeter measures how much energy per $1\,\mathrm{As}$ is lost between its two points.
:::

We connect a voltmeter to the two ends of a component, alongside it. We say that we connect it **in parallel**. The voltmeter itself lets almost no current through. If you inserted it in series in the circuit, the current would almost stop and the bulb would not shine.

In the simulation below, “Lab: measure current and voltage”, connect the ammeter in series and the voltmeter in parallel, and write down the measurement. Then set the ammeter to “parallel”. Watch what happens to the fuse in the ammeter.

**Typical values in the kitchen.** Use them to check whether a result makes sense:

| Appliance | voltage | current |
|---|---|---|
| kitchen scale | $3\,\mathrm{V}$ | $4\,\mathrm{mA}$ |
| LED light | $4.5\,\mathrm{V}$ | $150\,\mathrm{mA}$ |
| phone charger | $5\,\mathrm{V}$ | $2\,\mathrm{A}$ |
| kettle | $230\,\mathrm{V}$ | $9\,\mathrm{A}$ |

Never measure at a kitchen socket yourself. A voltage of $230\,\mathrm{V}$ is deadly. At school you measure only on batteries and school power supplies.

## Rešeni primeri

### Example 1: a kettle

In $60\,\mathrm{s}$ a charge of $540\,\mathrm{As}$ flows through the heating element of a kettle. What current flows through the heating element?

**Podatki:** $e = 540\,\mathrm{As}$, $t = 60\,\mathrm{s}$
**Iščemo:** the current $I$

:::formula
$I = \dfrac{e}{t}$
:::

**Rešitev:**

1. The units are already basic ($\mathrm{As}$ and $\mathrm{s}$), so we can substitute straight away.
2. $I = \dfrac{540\,\mathrm{As}}{60\,\mathrm{s}} = 9\,\mathrm{A}$.
3. Answer: a current of $9\,\mathrm{A}$ flows through the heating element, which agrees with the table of kitchen appliances.

### Example 2: a measurement on a hand blender

A hand blender has a $7.2\,\mathrm{V}$ battery. You expect a current of around $0.8\,\mathrm{A}$. The ammeter has the ranges $200\,\mathrm{mA}$ and $10\,\mathrm{A}$. How do you connect the ammeter and the voltmeter, and which ammeter range do you choose? The ammeter then shows $0.75\,\mathrm{A}$. How much charge flows through the motor in $1\,\mathrm{min}$?

**Podatki:** $U = 7.2\,\mathrm{V}$, expected current $0.8\,\mathrm{A}$, ranges $200\,\mathrm{mA}$ and $10\,\mathrm{A}$, measured current $I = 0.75\,\mathrm{A}$, $t = 1\,\mathrm{min}$
**Iščemo:** how to connect the meters, the ammeter range, the charge $e$

:::formula
Ammeter in series, voltmeter in parallel; $e = I \cdot t$
:::

**Rešitev:**

1. We insert the ammeter into the circuit in series with the motor, and connect the voltmeter to the ends of the motor.
2. $0.8\,\mathrm{A} = 800\,\mathrm{mA}$, which is more than $200\,\mathrm{mA}$. So we choose the $10\,\mathrm{A}$ range, otherwise the fuse would blow.
3. We convert the time to seconds: $1\,\mathrm{min} = 60\,\mathrm{s}$.
4. $e = 0.75\,\mathrm{A} \cdot 60\,\mathrm{s} = 45\,\mathrm{As}$.
5. Answer: the ammeter in series on the $10\,\mathrm{A}$ range, the voltmeter in parallel; in one minute $45\,\mathrm{As}$ flows through the motor.

### Example 3: how long does the battery in a scale last?

On the battery of a kitchen scale it says $220\,\mathrm{mAh}$. This is the charge that the battery can drive through a circuit: the current in milliamperes multiplied by the time in hours. While it is on, the scale draws a current of $4\,\mathrm{mA}$. For how many hours can it weigh? How many $\mathrm{As}$ is that?

**Podatki:** $e = 220\,\mathrm{mAh}$, $I = 4\,\mathrm{mA}$, $1\,\mathrm{h} = 3600\,\mathrm{s}$
**Iščemo:** the time $t$ and the charge $e$ in $\mathrm{As}$

:::formula
$t = \dfrac{e}{I}$, then $e = I \cdot t$ in basic units
:::

**Rešitev:**

1. From $I = \dfrac{e}{t}$ we express the time: $t = \dfrac{e}{I}$, because we are looking for the time, not the current.
2. The units match ($\mathrm{mAh}$ and $\mathrm{mA}$), so: $t = \dfrac{220\,\mathrm{mAh}}{4\,\mathrm{mA}} = 55\,\mathrm{h}$.
3. To get $\mathrm{As}$ we convert: $220\,\mathrm{mA} = 0.22\,\mathrm{A}$ and $1\,\mathrm{h} = 3600\,\mathrm{s}$.
4. $e = 0.22\,\mathrm{A} \cdot 3600\,\mathrm{s} = 792\,\mathrm{As}$.
5. Answer: the scale can weigh for $55\,\mathrm{h}$; in that time the battery drives $792\,\mathrm{As}$ of charge. If you weigh for a few minutes a day, it lasts for several months.

### Example 4: your turn

An LED light under a kitchen cupboard is connected to a $4.5\,\mathrm{V}$ battery. The ammeter in the circuit shows $150\,\mathrm{mA}$. What does a voltmeter on the ends of the light show? How much charge flows through the light in $10\,\mathrm{min}$?

**Podatki:** $U = 4.5\,\mathrm{V}$ (battery), $I = 150\,\mathrm{mA}$, $t = 10\,\mathrm{min}$
**Iščemo:** the voltage across the light and the charge $e$

:::formula
$e = I \cdot t$
:::

**Rešitev:**

1. The light is the only component, so the voltmeter across it shows the same as across the battery: $4.5\,\mathrm{V}$.
2. Convert: $150\,\mathrm{mA} = 0.15\,\mathrm{A}$ and $10\,\mathrm{min} = 600\,\mathrm{s}$.
3. Calculate the charge yourself, then check:

:::premisli
What is $e = 0.15\,\mathrm{A} \cdot 600\,\mathrm{s}$?
---
$e = 90\,\mathrm{As}$. If you forgot to convert, you would get $1500$, which is wrong.
:::

## Pogoste napake

- **“A bulb uses up current.”** A student expects the ammeter after the bulb to show less than before it. Electrons are not used up, they only deliver energy. In a circuit with one path the current is the same everywhere.
- **Ammeter in parallel.** It seems that it does not matter how you connect it, since you connect a voltmeter in parallel. An ammeter offers almost no opposition to the current, so in parallel too large a current would flow through it. Always insert it in series.
- **“Voltage flows through a wire.”** You are mixing up current and voltage. Current flows through a point, voltage is between two points. That is why you connect a voltmeter in parallel, to two points.
- **Charge instead of current.** Anyone who says that with $30\,\mathrm{As}$ the current is $30\,\mathrm{A}$ is forgetting about time. Current is the charge **in one second**: divide by the time.
- **Putting minutes and milliamperes into the formula.** $150\,\mathrm{mA}$ multiplied by $10\,\mathrm{min}$ does not give $\mathrm{As}$. First convert to $\mathrm{A}$ and $\mathrm{s}$ (except with $\mathrm{mAh}$, where the units match).

## Povzetek

- Electric current $I$ tells you how much charge flows through the cross-section of a conductor in one second: $I = \dfrac{e}{t}$, unit ampere ($\mathrm{A}$), $1\,\mathrm{A} = 1000\,\mathrm{mA}$.
- From this: $e = I \cdot t$ and $t = \dfrac{e}{I}$; $\mathrm{As}$ is the unit of charge.
- In a circuit with one path the current is the same everywhere; current is not used up.
- We connect an ammeter in series (we break the circuit) and start with the largest range.
- Voltage $U$ is between two points, unit volt ($\mathrm{V}$); a source drives charge with its voltage. We connect a voltmeter in parallel.
- Across a component that is the only one in the circuit, the voltage is equal to the voltage of the source; across a piece of wire it is almost $0\,\mathrm{V}$.

## Drugače: Korak za korakom s številkami

A recipe for every measurement and calculation with current:

1. **Draw the circuit** and mark where the component is.
2. **Ammeter:** open the circuit and insert the ammeter into the gap. Start on the $10\,\mathrm{A}$ range.
3. **Voltmeter:** place its leads on the ends of the component.
4. **Write down** the reading with its unit, for example $I = 150\,\mathrm{mA}$, $U = 4.5\,\mathrm{V}$.
5. **Convert** to basic units: $150\,\mathrm{mA} = 0.15\,\mathrm{A}$; $2\,\mathrm{min} = 120\,\mathrm{s}$.
6. **Choose the form:** if you want the current, divide the charge by the time; if you want the charge, multiply the current by the time; if you want the time, divide the charge by the current.
7. **Calculate:** $e = 0.15\,\mathrm{A} \cdot 120\,\mathrm{s} = 18\,\mathrm{As}$.
8. **Check that it makes sense** using the table of kitchen appliances: a small light with a current of $9\,\mathrm{A}$ or a kettle with a current of $9\,\mathrm{mA}$ means that you made a mistake with the units.

## Drugače: Kot zgodba

Eli the electron lives in the copper wire of an LED light under a kitchen cupboard. As long as the switch is open, he only jostles back and forth at random with billions of neighbours.

When someone presses the switch, the battery starts to push. The push spreads along the wire almost instantly, so the whole line of electrons starts moving slowly towards the positive terminal at once. The light comes on in an instant, even though Eli himself crawls along at less than a millimetre per second.

On his way Eli passes through the ammeter. It does not count individual electrons, but it shows how much charge goes past every second: $0.15\,\mathrm{As}$. After it comes the light. There Eli gives up the energy the battery gave him, and the light shines. As many electrons come out of the light as went in, only with less energy.

The voltmeter stands next to the light like an observer at the two ends of a bridge. It does not cross the bridge, it only compares: how much energy each $\mathrm{As}$ has before the light and how much after it. The difference is $4.5\,\mathrm{V}$. When Eli reaches the battery again, he gets new energy and the journey repeats.

## Preveri se

? In $1\,\mathrm{min}$ about $30\,\mathrm{As}$ flows through a wire. What is the approximate current?
- $30\,\mathrm{A}$
~ That is the charge, not the current. Current is the charge in one second, so divide by the time.
+ $0.5\,\mathrm{A}$
- $1800\,\mathrm{A}$
~ You get this if you multiply the charge by the time. For the current we divide the charge by the time.
> $1\,\mathrm{min} = 60\,\mathrm{s}$, $I = \dfrac{30\,\mathrm{As}}{60\,\mathrm{s}} = 0.5\,\mathrm{A}$.

? Why must you not connect an ammeter in parallel with a bulb?
- Because it would show the voltage instead of the current.
~ An ammeter always measures current. The problem is how large a current would flow through it.
+ Because an ammeter offers almost no opposition to the current, so too large a current would flow through it and the fuse would blow.
- Because the bulb would use up all the current and the ammeter would show nothing.
~ Current is not used up in a bulb. To the current, an ammeter connected in parallel is almost like a short wire.
> An ammeter is almost like a piece of wire. In parallel with a bulb it would be a shortcut through which a very large current flows.

? Which row of the table tells you how to connect the two meters to a bulb correctly?

| Row | ammeter | voltmeter |
|---|---|---|
| A | in series | in parallel |
| B | in parallel | in series |
| C | in series | in series |

+ A
- B
~ The other way round: an ammeter in parallel sends a large current through the meter, while a voltmeter in series almost stops the current.
- C
~ A voltmeter measures the difference between two points, so it must be connected alongside the bulb, not in a gap in the circuit.
> The ammeter must measure all of the current, so it is in series in the circuit. The voltmeter compares two points, so it is in parallel with the bulb.

? An ammeter shows $0.4\,\mathrm{A}$. For how long must the current flow for $12\,\mathrm{As}$ of charge to pass?
- $4.8\,\mathrm{s}$
~ That is the product $0.4 \cdot 12$. You get the time by dividing the charge by the current.
+ $30\,\mathrm{s}$
- $0.03\,\mathrm{s}$
~ Here the division is the wrong way round ($\frac{0.4}{12}$). The charge goes on top: $t = \dfrac{e}{I}$.
> $t = \dfrac{e}{I} = \dfrac{12\,\mathrm{As}}{0.4\,\mathrm{A}} = 30\,\mathrm{s}$.

? A bulb is shining in a circuit with a $4.5\,\mathrm{V}$ battery. You connect a voltmeter to the ends of a short copper wire in this circuit. What does it show?
- $4.5\,\mathrm{V}$, because the voltage is the same everywhere in the circuit.
~ It is the current that is the same everywhere, not the voltage. The voltage depends on which two points you measure between.
- $2.25\,\mathrm{V}$, because the wire and the bulb share the voltage equally.
~ The wire gives up almost no energy, so almost all of the voltage is left for the bulb.
+ Almost $0\,\mathrm{V}$.
> In a copper wire the charge loses almost no energy, so there is almost no voltage between the ends of the wire. Almost all of the $4.5\,\mathrm{V}$ is across the bulb.

:::simboli
I | electric current | I = \dfrac{e}{t} | A | $1\,\mathrm{A} = 1000\,\mathrm{mA}$
e | charge | e = I \cdot t | As | on a battery also in mAh
t | time | t = \dfrac{e}{I} | s | with mAh in hours
U | voltage | | V | we measure it between two points
:::
