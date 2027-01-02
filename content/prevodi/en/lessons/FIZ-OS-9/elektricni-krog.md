---
izvirnik: a30f8fcc85fa
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a battery and two identical bulbs. Connect them one way and each shines as brightly as it would on its own. Connect them another way and both glow only dimly. The battery and the bulbs are the same. Only the path of the wires is different.

Even stranger: in the brighter connection, **twice as much** current flows from the battery as with a single bulb. There are more components, yet the current is not smaller but larger.

In a hospital this is no game. Above the operating table shines a lamp with several bulbs. If one burns out, the surgeon must not be left in the dark. The monitor that draws the heartbeat beside a bed must keep working even when the nurse turns off the reading light. That is why the **type of connection** matters: the way the components are connected to each other and to the source. You will learn about two, series and parallel.

## Razlaga

**1. First an experiment.** We have a battery with a voltage of $6\,\text{V}$ and two identical bulbs. A single bulb on this battery has a voltage of $6\,\text{V}$, and the ammeter shows $0.4\,\text{A}$.

*Bulbs one after the other.* We run a wire from the battery to the first bulb, from it to the second, and from the second back to the battery. We place the ammeter before the first bulb, then between the bulbs and then after the second. It shows the same value every time, but less than $0.4\,\text{A}$. The voltmeter shows $3\,\text{V}$ across each bulb. Both shine less brightly than a single one.

*Each bulb with its own wires to the battery.* Now we connect each bulb directly to both terminals of the battery. The voltmeter shows $6\,\text{V}$ across each one. A current of $0.4\,\text{A}$ flows through each bulb, and $0.8\,\text{A}$ through the battery. Both shine just like a single one.

| Connection | Voltage across a bulb | Current through the battery | Brightness |
|---|---|---|---|
| one bulb | $6\,\text{V}$ | $0.4\,\text{A}$ | normal |
| one after the other | $3\,\text{V}$ | less than $0.4\,\text{A}$ | dimmer |
| each with its own wires | $6\,\text{V}$ | $0.8\,\text{A}$ | normal |

We are not calculating the exact value of the current in the first connection here. For that we would need Ohm's law, which you will meet in the next lesson.

:::premisli
In both connections we unscrew one bulb. Predict what the other bulb does in the first connection and in the second.
---
When the bulbs are connected one after the other, the other bulb goes out: the current has only one path, and that is now broken. When each has its own wires, the other one goes on shining, because its path stays closed.
:::

**2. Electric circuit.** An electric circuit is a closed path along which electric current can flow. It is made up of:

- a voltage source (a battery, a rechargeable battery),
- components that use the current (a bulb, a resistor, a small motor),
- a switch,
- conductors that connect everything.

Current flows only if the circuit is **closed**. If we break it anywhere (open the switch, a bulb burns out), the current in that part of the circuit stops.

**3. Circuit diagram.** We draw a circuit with symbols: battery, bulb, switch, resistor, and lines for the conductors. In the diagram we draw the conductors as straight lines with right angles.

**4. Series connection.** The “one after the other” connection from the experiment is a **series connection**. The components are connected **one after another**, so the current has only one path. We denote the current through the source by $I$, and the currents through the first and second components by $I_1$ and $I_2$. $U$ is the voltage of the source, and $U_1$ and $U_2$ are the voltages across the components.

- The **same current** flows through all the components: $I = I_1 = I_2$.
- The voltage of the source is **shared** between the components: $U = U_1 + U_2$. In the experiment: $3\,\text{V} + 3\,\text{V} = 6\,\text{V}$.
- If one component fails (burns out or is disconnected), the **whole** circuit is broken and all the components stop working.
- The more identical bulbs there are, the smaller the current, so they shine less brightly.

**5. Parallel connection.** The “each with its own wires” connection is a **parallel connection**. A point where a wire splits or joins again is called a **junction**. The part of the circuit between two junctions is a **branch**. In a parallel connection each component is in its own branch, so the current has several paths.

- There is the **same voltage** across every component, equal to the voltage of the source: $U = U_1 = U_2$.
- The total current **splits** between the branches: $I = I_1 + I_2$. In the experiment: $0.4\,\text{A} + 0.4\,\text{A} = 0.8\,\text{A}$.
- If one component fails, the others **keep working**, because they have their own branches.
- Each component gets the voltage of the source, so it shines just as it would on its own. With a heavily loaded battery the voltage may be slightly lower.

That is why appliances at home and in hospital are connected in parallel: each has the full voltage and works whether or not the others are switched on.

:::premisli
A classmate claims: “The second parallel bulb takes part of the current from the first, so the battery supplies the same current as before.” Where is he wrong?
---
Each branch has the full voltage of the source, so the same current flows through each bulb as through a bulb on its own. At the junction the currents of the two branches join, so the battery has to supply their sum. The second bulb does not take current away from the first; it adds its own path.
:::

**6. Comparison.**

| | Series connection | Parallel connection |
|---|---|---|
| Current | the same everywhere | splits between the branches |
| Voltage | is shared | the same across every branch |
| If one component fails | all go out | the others work |

**7. The two meters.** We measure current with an ammeter; we connect it **in series** with the component (the current has to flow through it). We measure voltage with a voltmeter; we connect it **in parallel** with the component (it measures the voltage between two points).

**8. Try it yourself.** In the simulation below, “Series and parallel connection of bulbs”, first choose the series connection and unscrew one bulb. Then do the same with the parallel connection. Watch: in series both go out and the ammeter shows $0\,\text{A}$. In parallel the other bulb shines just as before, but the ammeter next to the battery shows a smaller current.

## Rešeni primeri

### Example 1 (easier): series connection

A doctor wears a headlamp during an examination. It contains two different bulbs connected in series to a battery with a voltage of $6\,\text{V}$. The ammeter shows $0.2\,\text{A}$. We measure $2\,\text{V}$ across the first bulb. What is the current through the second bulb, and what is the voltage across it?

**Podatki:** two bulbs in series, $U = 6\,\text{V}$, $I = 0.2\,\text{A}$ (shown by the ammeter), $U_1 = 2\,\text{V}$
**Iščemo:** the current $I_2$ through the second bulb and the voltage $U_2$ across it

:::formula
Series connection: $I = I_1 = I_2$, $U = U_1 + U_2$
:::

**Rešitev:**

1. The connection is in series, so the current is the same everywhere: $I_2 = I = 0.2\,\text{A}$.
2. The voltages add up: $U = U_1 + U_2$.
3. Rearrange: $U_2 = U - U_1 = 6\,\text{V} - 2\,\text{V} = 4\,\text{V}$.
4. Check: $2\,\text{V} + 4\,\text{V} = 6\,\text{V}$, which is equal to the voltage of the battery.

**Odgovor:** a current of $0.2\,\text{A}$ flows through the second bulb, and the voltage across it is $4\,\text{V}$.

### Example 2: parallel connection

Two bulbs are connected in parallel to a battery with a voltage of $4.5\,\text{V}$. A current of $0.3\,\text{A}$ flows through the first and $0.2\,\text{A}$ through the second. What is the voltage across each bulb, and what current flows through the battery?

**Podatki:** two bulbs in parallel, $U = 4.5\,\text{V}$, $I_1 = 0.3\,\text{A}$, $I_2 = 0.2\,\text{A}$
**Iščemo:** the voltages $U_1$ and $U_2$ across the bulbs and the current $I$ through the battery

:::formula
Parallel connection: $U = U_1 = U_2$, $I = I_1 + I_2$
:::

**Rešitev:**

1. The connection is in parallel, so the voltage across each branch is the same as across the source: $U_1 = U_2 = 4.5\,\text{V}$.
2. The current splits at the junction, and the sum of the branch currents flows through the battery: $I = I_1 + I_2$.
3. Substitute: $I = 0.3\,\text{A} + 0.2\,\text{A} = 0.5\,\text{A}$.

**Odgovor:** the voltage across each bulb is $4.5\,\text{V}$, and $0.5\,\text{A}$ flows through the battery.

### Example 3 (harder): devices in an ambulance

In an ambulance, a light above the stretcher ($3\,\text{A}$), a heart rate monitor ($1.5\,\text{A}$) and a suction unit that removes mucus from the airways ($4\,\text{A}$) are connected in parallel to a battery with a voltage of $12\,\text{V}$. In the main wire there is a fuse that can take at most $10\,\text{A}$. What is the voltage across the suction unit? May the crew also switch on a heating pad that needs $2.5\,\text{A}$?

**Podatki:** parallel connection, $U = 12\,\text{V}$, $I_1 = 3\,\text{A}$, $I_2 = 1.5\,\text{A}$, $I_3 = 4\,\text{A}$, fuse at most $10\,\text{A}$, heating pad $2.5\,\text{A}$
**Iščemo:** the voltage $U_3$ across the suction unit, the current $I$ through the fuse, and whether there is enough room for the pad

:::formula
Parallel connection: $U = U_1 = U_2 = U_3$, $I = I_1 + I_2 + I_3$
:::

**Rešitev:**

1. Each device is in its own branch, so it has the full voltage: $U_3 = U = 12\,\text{V}$.
2. The fuse is in the main wire, through which the sum of the currents of all the branches flows: $I = 3\,\text{A} + 1.5\,\text{A} + 4\,\text{A} = 8.5\,\text{A}$.
3. What is left before the fuse's limit: $10\,\text{A} - 8.5\,\text{A} = 1.5\,\text{A}$.
4. The pad would be a new branch with $2.5\,\text{A}$. Now decide for yourself whether the fuse can still take it.

:::premisli
May they switch on the pad? What would happen to the other devices?
---
They may not: $2.5\,\text{A}$ is more than the remaining $1.5\,\text{A}$. The total current would be $8.5\,\text{A} + 2.5\,\text{A} = 11\,\text{A}$, the fuse would blow and **all** the devices would go off, including the monitor.
:::

**Odgovor:** the voltage across the suction unit is $12\,\text{V}$, $8.5\,\text{A}$ flows through the fuse and only $1.5\,\text{A}$ is left before the limit, so they may not switch on the pad.

## Pogoste napake

- **“Current is used up as it goes through the bulbs.”** A student thinks that less current flows through the second bulb in series because the first one “took” some, or that the current is split in half. Current is not used up: in a series connection it has only one path, so it is the same everywhere. An ammeter before the first bulb and after the second shows the same.
- **“In a parallel connection the voltage is shared.”** A student carries over the rule for the series connection and gives each of the two branches half the voltage. But each branch is connected to the same two terminals of the source, so each has the full voltage. It is the current that is shared, not the voltage.
- **“More components, less current from the source.”** A student thinks that an added parallel light “obstructs” the current, so less flows from the source, or that it stays the same. In a parallel connection every new branch adds its own current, so the current from the source **increases**. That is why too many appliances connected in parallel blow the fuse.
- **Connecting the meters wrongly.** We connect an ammeter in series and a voltmeter in parallel. An ammeter connected in parallel creates an almost unobstructed path past the component, so a very large current flows, which can damage the meter.

## Povzetek

- An electric circuit is a closed path for current: source, components, switch, conductors.
- **Series connection:** one path for the current, $I = I_1 = I_2$, $U = U_1 + U_2$. If one component fails, all go out.
- **Parallel connection:** several branches, $U = U_1 = U_2$, $I = I_1 + I_2$. If one component fails, the others keep working.
- We connect an ammeter in series and a voltmeter in parallel.
- In a parallel connection every added component increases the current through the source.
- We connect household appliances in parallel.

## Drugače: Z analogijo

Imagine the circuit as a closed ring road.

A **series connection** is a single road with several toll stations (components) one after another. All the cars (charges) have to go through all the stations, so at any moment the same number of cars per second passes through each station. That is the same current. If one station is closed, the traffic stops everywhere.

A **parallel connection** is a road that splits into two lanes and later joins again. The cars divide between the lanes, and the total number of cars is the sum over both lanes. If one lane is closed, traffic flows on along the other.

The places where the road splits and joins again are the junctions: at the first the current splits, at the second it joins. Between them the voltage across both branches is the same.

The paradox from the beginning also becomes clear: when you open a second lane, more cars drive along the road before the split, not fewer. In the same way, a new parallel branch increases the current through the battery.

## Drugače: Bolj natančno

Why do the currents add up in a parallel connection, but the voltages in a series connection?

**Conservation of charge.** Charge is neither lost nor created in the circuit. Every second, as much charge must flow into a junction as flows out of it:

$$I = I_1 + I_2$$

In a series connection there is no split, so the current is the same everywhere.

**Conservation of energy.** Voltage tells you how much energy per unit of charge a charge receives when passing through the source, or gives up when passing through a component. In a series connection the charge has to travel through all the components, so the energy it received at the source is shared between them:

$$U = U_1 + U_2$$

In a parallel connection the charge goes through only one branch. Every branch connects the same two points of the circuit, so the voltage between them is the same for all branches:

$$U = U_1 = U_2$$

## Preveri se

? A nurse says that the lights in a hospital room are connected **in parallel**. What does this mean?
- The lights are in the same branch, one after the other, so the same current flows through all of them.
~ That describes a series connection. In a parallel connection each light has its own branch.
+ Each light is in its own branch and has the voltage of the source; if we switch one off, the others go on shining.
- The voltage of the source is shared between the lights, so each gets only part of the voltage.
~ Voltage is shared in a series connection. In a parallel connection all the branches are on the same two terminals of the source.
> A parallel connection means separate branches between two junctions. Each light has the voltage of the source and works independently of the others.

? Two bulbs are connected in series. A current of $0.5\,\text{A}$ flows through the first. What is the current through the second?
- $0.25\,\text{A}$
~ Current is not shared between bulbs in series. It is the voltage that is shared.
- $1\,\text{A}$
~ We do not add currents in a series connection: there is only one path and only one current.
+ $0.5\,\text{A}$
- We cannot find out, because we do not know the voltage.
~ We do not need the voltage. In a series connection the current is the same everywhere, whatever the voltage.
> In a series connection the charges have only one path, so the current through all the components is the same: $0.5\,\text{A}$.

? We connect identical bulbs to the same battery in three ways: A) a single bulb, B) two in series, C) two in parallel. Order them by the current through the battery from smallest to largest.
- A, B, C
~ With two bulbs in series the current is not larger than with one: each gets only part of the voltage, so the current is smaller.
+ B, A, C
- C, A, B
~ It is the other way round. In a parallel connection the branch currents add up, so the current through the battery is the largest.
- A, C, B
~ In a parallel connection the sum of the currents of both branches flows through the battery, so more than with one bulb.
> Bulbs in series each get only part of the voltage, so the current is smaller than with one. In parallel each bulb has the full voltage and its own current, and their sum flows through the battery, which is twice as much as with one.

? In a hospital room the lights are connected in parallel. What happens if we switch on one more light?
- The current through the main fuse decreases, because it has to be split between more lights.
~ A new branch does not take current from the other branches; it adds its own. The current from the source increases.
- The other lights shine less brightly, because the voltage is shared.
~ In a parallel connection the voltage is not shared: every branch has the voltage of the source.
+ The current through the main fuse increases, and the other lights shine the same.
- Nothing changes, because current is not used up.
~ It is true that current is not used up, but a new branch is a new path. The sum of the currents of all the branches flows along the main wire, so the current is larger.
> Each branch has the voltage of the source and its own current. In the main wire the currents of all the branches add up, so a new light increases the current through the fuse, while the other lights stay the same.

? Two components are connected in parallel to a source. The ammeter next to the source shows $1.2\,\text{A}$, and $0.5\,\text{A}$ flows through the first component. What current flows through the second?
- $1.7\,\text{A}$
~ Here you added the total current and the branch current. The total current is already the sum, so you get the current of the second branch by subtracting.
- $0.6\,\text{A}$
~ That is half of the total current. The current splits in half only with identical components, but here there is $0.5\,\text{A}$ in the first branch.
+ $0.7\,\text{A}$
- $1.2\,\text{A}$
~ The same current everywhere applies to a series connection. In a parallel connection the current splits between the branches.
> We have $I = I_1 + I_2$, so $I_2 = I - I_1 = 1.2\,\text{A} - 0.5\,\text{A} = 0.7\,\text{A}$.

:::simboli
I | total electric current (through the source) | | A | in series the same everywhere, in parallel the sum of the branch currents
I_1, I_2, I_3 | current through an individual component | | A
U | voltage of the source | | V
U_1, U_2, U_3 | voltage across an individual component | | V
:::
