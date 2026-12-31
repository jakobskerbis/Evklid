---
izvirnik: 54943a3a65ef
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Someone who is hard of hearing may have a cochlear implant. They wear a small round coil behind the ear, and a second coil is under the skin. There is no wire between them, and yet the inner part receives energy and a signal through the skin.

An electric toothbrush charges on a stand. There is no metal contact on the handle, so you can wash it under water.

At first glance these are two different devices. But the same thing happens in both: the current in one coil changes all the time, so a voltage appears in the other coil. This phenomenon is called **electromagnetic induction**. Generators in power stations, transformers in chargers and even magnetic stimulation of the brain in hospitals work on this principle.

## Razlaga

**1. A tempting idea.** From previous lessons you know that a current creates a magnetic field. It seems logical that the reverse should hold too: a strong magnet in a coil should drive a current. Most students predict that the stronger the magnet, the greater the current.

Let us check. We connect a coil to a sensitive ammeter with zero in the middle. The pointer deflects to the left or right, depending on the direction of the current.

| What we do with the magnet | Pointer |
|---|---|
| it rests in the coil | stays at $0$ |
| we push it in quickly | far to the right |
| we push it in slowly | slightly to the right |
| we pull it out quickly | far to the left |

A magnet at rest does not drive a current, however strong it is. A current flows only when the magnet moves. The direction of the current depends on whether the magnet is entering or leaving.

:::premisli
You hold the magnet and the coil together and carry them across the room at the same speed. What does the meter show?
---
Nothing. The magnet does not move relative to the coil, so the field in the coil does not change. Only the change of the field through the coil counts, not motion in itself.
:::

**2. What really changes.** As the magnet approaches, more and more field lines pass through the turns of the coil. We describe the amount of field passing through one loop by the **magnetic flux** $\Phi$. If the field is perpendicular to the surface of a loop with area $S$, then

$$\Phi = B S$$

The unit is $\mathrm{T\,m^2} = \mathrm{V\,s}$, called the **weber** ($\mathrm{Wb}$). Think of the flux as the number of field lines that pass through the loop.

If the field is not perpendicular to the surface, fewer field lines pass through the loop. We measure the angle $\alpha$ between the field and the **normal to the surface** of the loop (written as in the exam formula sheet):

$\Phi = B S \cos\alpha$

At $\alpha = 0^\circ$ the surface is perpendicular to the field and the flux is greatest, $\Phi = B S$ (the formula above). At $\alpha = 90^\circ$ the surface lies along the field lines, they pass by it and $\Phi = 0$. So the flux also changes if you simply rotate the loop.

**3. Induced voltage.** The voltage that appears in a coil because of a change in flux is the **induced voltage** $U_i$. It depends on how quickly the flux changes and on the number of turns $N$:

$$U_i = N \frac{\Delta \Phi}{\Delta t}$$

This is the **law of induction**. A large flux on its own means nothing. What counts is the change in flux $\Delta \Phi$ in time $\Delta t$. Each turn contributes the same voltage, so with $N$ turns the voltage is $N$ times greater.

Where does the voltage come from? There are free electrons in the wire. If the wire moves through the field, a magnetic force acts on them and pushes them along the wire. Charge thus builds up at the ends of the wire and a voltage arises. If the magnet moves and the wire is at rest, the electrons are driven by an electric field created by the changing magnetic field. The effect is the same.

In the simulation below, “Electromagnetic induction”, push the magnet into the coil slowly at first, then quickly. Watch how high the peak on the graph $U(t)$ is and what sign the voltage has when you pull the magnet out.

**4. Lenz's law.** A second common misconception is that the induced current always opposes the magnet. In reality it opposes the **change**.

The induced current creates its own magnetic field. This field is always directed so that it reduces the change in flux that caused it. This is **Lenz's law**.

When you push the north pole of a magnet into a coil, the flux increases. The end of the coil facing the magnet becomes a north pole and repels the magnet. When you pull the magnet out, the flux decreases. That end of the coil becomes a south pole and attracts the magnet. In both cases you have to work against a force.

:::premisli
Why can it not be the other way round? What would happen if the coil attracted the magnet you are pushing in?
---
The magnet would accelerate into the coil by itself, the current would get larger and larger and the attraction even stronger. We would get electrical energy and kinetic energy out of nothing. Lenz's law is a consequence of the conservation of energy: the electrical energy of the induced current comes from the work that you do.
:::

In the Matura formula sheet, the law of induction is written for one turn and with a minus sign: $U_i = -\dfrac{\Delta \Phi}{\Delta t}$. The minus is Lenz's law in the formula: the induced voltage opposes the change in flux. With $N$ turns the voltage is $N$ times greater (point 3). When you calculate the size of the voltage, you leave out the minus and find the direction with Lenz's law.

**5. The transformer.** We wind two coils on a common iron core. We connect an alternating voltage $U_1$ to the first, **primary** coil with $N_1$ turns. This is the kind of voltage in a wall socket: it changes all the time and reverses direction. The alternating current in this coil creates a constantly changing flux in the core. The iron also guides this flux through the second, **secondary** coil with $N_2$ turns.

:::risba skica
opis: A transformer. A grey rectangular iron frame with a hole in the middle. On the left side is the primary coil with six turns, on the right the secondary coil with three turns.
območje: 0; 0 .. 10; 6
enota: 30
pravokotnik: 1; 1 .. 9; 5 | siva | debelo
pravokotnik: 3; 2 .. 7; 4 | siva | debelo
črta: 0,5; 1,5 -> 3,5; 1,5 | modra | debelo
črta: 0,5; 2 -> 3,5; 2 | modra | debelo
črta: 0,5; 2,5 -> 3,5; 2,5 | modra | debelo
črta: 0,5; 3 -> 3,5; 3 | modra | debelo
črta: 0,5; 3,5 -> 3,5; 3,5 | modra | debelo
črta: 0,5; 4 -> 3,5; 4 | modra | debelo
črta: 6,5; 2 -> 9,5; 2 | oranžna | debelo
črta: 6,5; 3 -> 9,5; 3 | oranžna | debelo
črta: 6,5; 4 -> 9,5; 4 | oranžna | debelo
napis: 2; 5,5 | primary, N_1 | sredina
napis: 8; 5,5 | secondary, N_2 | sredina
napis: 5; 0,5 | iron core | sredina
:::

The same change in flux passes through every turn of both coils, so every turn has the same induced voltage. The voltages are in the ratio of the numbers of turns:

$$\frac{U_2}{U_1} = \frac{N_2}{N_1}$$

More turns on the secondary side mean a higher voltage, fewer turns a lower one. A transformer does not create energy. If we treat it as ideal (without losses), the power on both sides is the same:

$$U_1 I_1 = U_2 I_2$$

Where the voltage is higher, the current is smaller. A transformer does not work with a direct voltage, because the flux does not change.

**6. A rod on rails.** Two parallel horizontal rails are connected at one end by a resistor. Across them lies a metal rod of length $l$, which we pull at constant speed $v$. Everything is in a uniform field $B$ perpendicular to the plane of the rails. The rod, the rails and the resistor form a closed loop.

- **Force on the electrons:** a magnetic force $e v B$ acts on every electron in the rod, directed along the rod (lesson Magnetic force). The electrons collect at one end, and a voltage arises between the ends of the rod.
- **Flux:** in time $\Delta t$ the rod travels $v\,\Delta t$, so the area of the loop increases by $\Delta S = l\, v\, \Delta t$ and the flux by $\Delta \Phi = B\, l\, v\, \Delta t$. Dividing this by $\Delta t$, we get (written as in the exam formula sheet):

$U_i = l v B$

The formula holds when the rod, the velocity and the field are perpendicular to one another. The induced current also flows through the rod, so a magnetic force $I l B$ acts on it. By Lenz's law, this force slows the motion down. To keep the rod from slowing down you have to pull it, and your work is converted into heat in the resistor.

## Rešeni primeri

### Example 1: a magnet in a coil

A coil has $500$ turns with a cross-sectional area of $4\,\mathrm{cm^2}$. We push a magnet into it in $0.2\,\mathrm{s}$. In doing so, the magnetic flux density in the coil increases from $0$ to $0.6\,\mathrm{T}$. What is the average induced voltage?

**Podatki:** $N = 500$, $S = 4\,\mathrm{cm^2}$, $\Delta B = 0.6\,\mathrm{T}$, $\Delta t = 0.2\,\mathrm{s}$
**Iščemo:** the induced voltage $U_i$

:::formula
$\Delta \Phi = S\,\Delta B$, then $U_i = N \dfrac{\Delta \Phi}{\Delta t}$
:::

**Rešitev:**

1. We convert the area to square metres, because the tesla is defined with metres: $4\,\mathrm{cm^2} = 4\cdot10^{-4}\,\mathrm{m^2}$.
2. The change in flux through one turn: $\Delta \Phi = 4\cdot10^{-4}\,\mathrm{m^2} \cdot 0.6\,\mathrm{T} = 2.4\cdot10^{-4}\,\mathrm{V\,s}$.
3. Voltage: $U_i = 500 \cdot \dfrac{2.4\cdot10^{-4}\,\mathrm{V\,s}}{0.2\,\mathrm{s}} = 0.6\,\mathrm{V}$.
4. Answer: an average voltage of $0.6\,\mathrm{V}$ is induced in the coil.

### Example 2: magnetic stimulation of the brain

In transcranial magnetic stimulation, a doctor places a coil on the patient's head. A short pulse of current in the coil increases the magnetic flux density in the brain from $0$ to $1\,\mathrm{T}$ in $0.1\,\mathrm{ms}$. Imagine a circular loop of brain tissue with a radius of $2\,\mathrm{cm}$, perpendicular to the field. What voltage is induced in the loop? How does the induced current flow relative to the current in the coil?

**Podatki:** $\Delta B = 1\,\mathrm{T}$, $\Delta t = 0.1\,\mathrm{ms}$, $r = 2\,\mathrm{cm}$, $N = 1$
**Iščemo:** the induced voltage $U_i$ and the direction of the induced current

:::formula
$S = \pi r^2$, $\Delta \Phi = S\,\Delta B$, $U_i = N \dfrac{\Delta \Phi}{\Delta t}$; the direction from Lenz's law
:::

**Rešitev:**

1. Area of the loop: $S = \pi \cdot (0.02\,\mathrm{m})^2 \approx 1.26\cdot10^{-3}\,\mathrm{m^2}$.
2. Change in flux: $\Delta \Phi = 1.26\cdot10^{-3}\,\mathrm{m^2} \cdot 1\,\mathrm{T} = 1.26\cdot10^{-3}\,\mathrm{V\,s}$.
3. Time in seconds: $0.1\,\mathrm{ms} = 10^{-4}\,\mathrm{s}$. The very short time is the reason for the large voltage.
4. Voltage: $U_i = \dfrac{1.26\cdot10^{-3}\,\mathrm{V\,s}}{10^{-4}\,\mathrm{s}} = 12.6\,\mathrm{V}$.
5. Direction: the flux is increasing, so the field of the induced current points opposite to the field of the coil. The current in the tissue flows in the opposite direction to the current in the coil.
6. Answer: about $12.6\,\mathrm{V}$ is induced in the loop, and the current in the tissue flows opposite to the current in the coil. Such a current can excite nerve cells, which is why the patient's finger may twitch, for example.

### Example 3: a transformer for the dentist's X-ray machine

The X-ray tube at the dentist's needs a voltage of $69\,\mathrm{kV}$ and a current of $7\,\mathrm{mA}$. It gets the high voltage from a transformer connected to the mains with a voltage of $230\,\mathrm{V}$. The primary coil has $200$ turns. How many turns must the secondary coil have? What current flows through the primary coil if the transformer has no losses?

**Podatki:** $U_1 = 230\,\mathrm{V}$, $N_1 = 200$, $U_2 = 69\,\mathrm{kV}$, $I_2 = 7\,\mathrm{mA}$
**Iščemo:** the number of turns $N_2$ and the current $I_1$

:::formula
$N_2 = N_1 \dfrac{U_2}{U_1}$, then $P = U_2 I_2$ and $I_1 = \dfrac{P}{U_1}$
:::

**Rešitev:**

1. We convert the units: $U_2 = 69\,000\,\mathrm{V}$, $I_2 = 0.007\,\mathrm{A}$.
2. The voltage must increase $300$ times, so there must also be that many times more turns: $N_2 = 200 \cdot \dfrac{69\,000\,\mathrm{V}}{230\,\mathrm{V}} = 60\,000$.
3. Power on the secondary side: $P = 69\,000\,\mathrm{V} \cdot 0.007\,\mathrm{A} = 483\,\mathrm{W}$.
4. In an ideal transformer, the power on the primary side is the same. Calculate the current $I_1$ yourself, then check:

:::premisli
What is the current $I_1$ in the primary coil? Is it larger or smaller than $I_2$?
---
$I_1 = \dfrac{483\,\mathrm{W}}{230\,\mathrm{V}} = 2.1\,\mathrm{A}$. It is $300$ times larger than $I_2$: the voltage on the primary side is $300$ times lower, but the power is the same.
:::

### Example 4: a rod on rails

A metal rod of length $40\,\mathrm{cm}$ slides along horizontal rails at a speed of $2.5\,\mathrm{m/s}$. The vertical field has a magnetic flux density of $0.50\,\mathrm{T}$. The rails are connected by a resistor of $0.25\,\Omega$; we neglect the resistance of the rod and the rails. What voltage is induced, what current flows, and with what force must you pull the rod for it to move uniformly (without friction)?

**Podatki:** $l = 40\,\mathrm{cm}$, $v = 2.5\,\mathrm{m/s}$, $B = 0.50\,\mathrm{T}$, $R = 0.25\,\Omega$
**Iščemo:** the voltage $U_i$, the current $I$ and the force $F$

:::formula
$U_i = l v B$, $I = \dfrac{U_i}{R}$, $F = I l B$
:::

**Rešitev:**

1. Length in metres: $l = 0.40\,\mathrm{m}$.
2. Voltage: $U_i = 0.40 \cdot 2.5 \cdot 0.50\,\mathrm{V}$, that is $0.50\,\mathrm{V}$.
3. Check with the flux: in $1\,\mathrm{s}$ the loop grows by $0.40\,\mathrm{m} \cdot 2.5\,\mathrm{m} = 1.0\,\mathrm{m^2}$ and the flux by $0.50\,\mathrm{T} \cdot 1.0\,\mathrm{m^2} = 0.50\,\mathrm{V\,s}$, which gives $0.50\,\mathrm{V}$.
4. Current: $I = \dfrac{0.50\,\mathrm{V}}{0.25\,\Omega} = 2.0\,\mathrm{A}$.
5. Braking force on the rod: $F = 2.0 \cdot 0.40 \cdot 0.50\,\mathrm{N}$, that is $0.40\,\mathrm{N}$. You must supply a force of the same size.
6. Answer: $0.50\,\mathrm{V}$ is induced, $2.0\,\mathrm{A}$ flows, and you pull the rod with a force of $0.40\,\mathrm{N}$.

### Example 5: a rotated loop

A square loop with a side of $20\,\mathrm{cm}$ is in a uniform field of $0.40\,\mathrm{T}$. The normal to its surface makes an angle of $60^\circ$ with the field. In $0.05\,\mathrm{s}$ we rotate the loop so that its surface is perpendicular to the field. What is the average induced voltage?

**Podatki:** $a = 20\,\mathrm{cm}$, $B = 0.40\,\mathrm{T}$, $\alpha_1 = 60^\circ$, $\alpha_2 = 0^\circ$, $\Delta t = 0.05\,\mathrm{s}$
**Iščemo:** the induced voltage $U_i$

:::formula
$\Phi = B S \cos\alpha$, $U_i = -\dfrac{\Delta \Phi}{\Delta t}$
:::

**Rešitev:**

1. Area: $S = (0.20\,\mathrm{m})^2 = 0.04\,\mathrm{m^2}$.
2. Greatest flux: $B S = 0.40 \cdot 0.04\,\mathrm{V\,s}$, that is $0.016\,\mathrm{V\,s}$.
3. At the start $\cos 60^\circ = 0.5$, so $\Phi_1 = 0.008\,\mathrm{V\,s}$. At the end $\cos 0^\circ = 1$, so $\Phi_2 = 0.016\,\mathrm{V\,s}$.
4. Change in flux: $\Delta \Phi = \Phi_2 - \Phi_1 = 0.008\,\mathrm{V\,s}$.
5. Size of the voltage: $U_i = \dfrac{0.008\,\mathrm{V\,s}}{0.05\,\mathrm{s}} = 0.16\,\mathrm{V}$. The minus only tells us that the induced current opposes the increase in flux.
6. Answer: the average induced voltage is $0.16\,\mathrm{V}$.

## Pogoste napake

- **“A strong magnet drives a current.”** A magnet at rest in a coil induces nothing, even if it is very strong. The voltage is proportional to the rate of change of flux $\dfrac{\Delta \Phi}{\Delta t}$, not to the flux $\Phi$.
- **“Longer time, more voltage.”** If you push the magnet slowly, the change is the same but spread over a longer time. The voltage is smaller, since $\Delta t$ is in the denominator.
- **“The induced current always opposes the magnet.”** It opposes the change in flux. When you pull the magnet out, the coil attracts it, because it tries to maintain the flux.
- **“A transformer works on a battery too.”** A direct current creates a constant flux, so a voltage appears in the secondary coil only when it is switched on and off. A transformer needs an alternating voltage.
- **“A transformer increases power.”** A higher voltage on the secondary side means a smaller current. For an ideal transformer $U_1 I_1 = U_2 I_2$ holds, so we gain no energy.

## Povzetek

- Magnetic flux through a loop: $\Phi = B S$ (field perpendicular to the surface); unit $\mathrm{Wb} = \mathrm{V\,s}$.
- At any angle: $\Phi = B S \cos\alpha$, with $\alpha$ between the field and the normal to the surface.
- Law of induction: $U_i = N \dfrac{\Delta \Phi}{\Delta t}$. A voltage arises only when the flux changes; a faster change and more turns mean a larger voltage.
- Lenz's law: the field of the induced current opposes the change in flux that caused it. It is a consequence of the conservation of energy. The exam formula sheet includes it with a minus sign: $U_i = -\dfrac{\Delta \Phi}{\Delta t}$.
- A rod moving perpendicular to the field: $U_i = l v B$.
- Transformer: $\dfrac{U_2}{U_1} = \dfrac{N_2}{N_1}$; an ideal one has $U_1 I_1 = U_2 I_2$. It works only with an alternating voltage.
- Examples from medicine: a cochlear implant and charging implants through the skin, magnetic stimulation of the brain, the transformer of an X-ray machine.

## Drugače: Kot zgodba

Michael Faraday knew that a current creates a magnetic field. In 1831 he wanted to show the reverse as well: that a magnetic field creates a current.

He wound two separate coils on an iron ring. He connected the first to a battery and the second to an ammeter. He expected a steady current to flow in the second coil for as long as the first was connected to the battery.

But the pointer stayed still. Only at the moment when he connected the battery did it twitch briefly. When he disconnected it, it twitched once more, but in the opposite direction.

Faraday understood what he was seeing. The current is not produced by the field but by a **change** in the field. When the battery was connected the flux increased, when it was disconnected the flux decreased, and in between it was constant.

His ring with two coils was in fact the first transformer. If he had connected an alternating voltage instead of a battery, the flux would have changed all the time and the pointer would have swung back and forth without stopping.

## Drugače: Korak za korakom s številkami

A search coil has $N = 100$ turns with an area of $S = 0.01\,\mathrm{m^2}$. The field through it changes in three time intervals of $0.1\,\mathrm{s}$ each.

| Interval | $\Delta B$ | $\Delta \Phi$ | $U_i$ |
|---|---|---|---|
| 1. field increases | $+0.2\,\mathrm{T}$ | $+0.002\,\mathrm{V\,s}$ | $2\,\mathrm{V}$ |
| 2. field constant | $0$ | $0$ | $0$ |
| 3. field decreases | $-0.2\,\mathrm{T}$ | $-0.002\,\mathrm{V\,s}$ | $2\,\mathrm{V}$, reversed |

The procedure for each interval:

1. Change in flux density: final value minus initial value.
2. Change in flux: $\Delta \Phi = S\,\Delta B$, e.g. $0.01 \cdot 0.2 = 0.002$.
3. Voltage: $U_i = N \dfrac{\Delta \Phi}{\Delta t}$, e.g. $100 \cdot \dfrac{0.002}{0.1} = 2$.
4. The sign of the change tells us the direction of the current: when the field decreases, the current flows in the opposite direction to when it increases.

In the second interval the field is greatest, but there is no voltage. Here too, only the change counts.

## Preveri se

? A patient has a metal ring on their finger. During a magnetic resonance scan, the field of the machine changes rapidly and a current flows in the ring. What does Lenz's law say about this current?
- It always flows so that its field is opposite to the field of the machine.
~ It opposes the change, not the field itself. When the field of the machine decreases, the field of the induced current has the same direction as the field of the machine.
+ Its magnetic field opposes the change in flux through the ring.
- It flows as long as the field of the machine is strong, whether or not it is changing.
~ With a constant field there is no change in flux and no current, even if the field is very strong.
> Lenz's law: the induced current creates a field that reduces the change in flux that caused it. This is why the patient must take the ring off before the scan.

? We use the same magnet in four experiments. A: the magnet rests in a coil with $500$ turns. B: we push it into a coil with $500$ turns in $0.5\,\mathrm{s}$. C: we push it into a coil with $500$ turns in $0.1\,\mathrm{s}$. D: we push it into a coil with $1000$ turns in $0.1\,\mathrm{s}$. Order them by induced voltage from smallest to largest.
- B, C, D, A
~ A magnet at rest does not change the flux, so the voltage in A is zero, that is, the smallest.
- A, C, B, D
~ A longer time does not bring more voltage. In B the change is the same as in C but slower, so the voltage is smaller.
+ A, B, C, D
> $U_i = N \dfrac{\Delta \Phi}{\Delta t}$: A has no change ($0$), B has a larger $\Delta t$ than C, D has twice as many turns as C.

? We connect the primary coil of a transformer to a battery with a voltage of $12\,\mathrm{V}$. What happens on the secondary side once the battery has been connected for some time?
- We get a voltage of $12\,\mathrm{V} \cdot \dfrac{N_2}{N_1}$, as with an alternating voltage.
~ The ratio holds only if the flux changes all the time. A direct current gives a constant flux.
+ There is no voltage; it appears only briefly when switching on and off.
- We get a direct voltage, only slightly lower because of losses.
~ Losses are not the reason. Without a change in flux nothing is induced, regardless of losses.
> Induction needs a change in flux. A steady current in the primary coil gives a constant flux, so $U_2 = 0$.

? A coil has $1000$ turns. The flux through one turn changes by $2\cdot10^{-4}\,\mathrm{V\,s}$ in $0.05\,\mathrm{s}$. What is the induced voltage?
- $0.004\,\mathrm{V}$
~ This is the voltage of a single turn. You still have to multiply by the number of turns $N$.
- $0.01\,\mathrm{V}$
~ You multiplied by the time instead of dividing. What counts is the rate of change; $\Delta t$ is in the denominator.
+ $4\,\mathrm{V}$
> $U_i = N \dfrac{\Delta \Phi}{\Delta t} = 1000 \cdot \dfrac{2\cdot10^{-4}\,\mathrm{V\,s}}{0.05\,\mathrm{s}} = 4\,\mathrm{V}$.

? The charger of an electric toothbrush has a transformer with $2300$ turns on the primary and $60$ turns on the secondary side. It is connected to $230\,\mathrm{V}$. What is the voltage on the secondary side?
- $8817\,\mathrm{V}$
~ You inverted the ratio. The voltage is lower on the side with fewer turns: $U_2 = U_1 \dfrac{N_2}{N_1}$.
- $60\,\mathrm{V}$
~ The number of turns is not a voltage. What counts is the ratio of turns multiplied by the input voltage.
+ $6\,\mathrm{V}$
> $U_2 = 230\,\mathrm{V} \cdot \dfrac{60}{2300} = 6\,\mathrm{V}$.

? A square loop with a side of $10\,\mathrm{cm}$ lies perpendicular to a magnetic field of $0.50\,\mathrm{T}$. The field falls uniformly to zero in $0.020\,\mathrm{s}$. What voltage is induced in the loop?
= 0.25 V | 0.005
~ 2.5 | The area of a square is the side squared: $S = (0.10\,\mathrm{m})^2 = 0.010\,\mathrm{m^2}$.
~ 2500 | You must enter the area in $\mathrm{m^2}$: $100\,\mathrm{cm^2} = 0.010\,\mathrm{m^2}$.
> $\Delta\Phi = S\,\Delta B = 0.010\,\mathrm{m^2} \cdot 0.50\,\mathrm{T} = 5.0\cdot10^{-3}\,\mathrm{V\,s}$, $U_i = \dfrac{\Delta\Phi}{\Delta t} = \dfrac{5.0\cdot10^{-3}\,\mathrm{V\,s}}{0.020\,\mathrm{s}} = 0.25\,\mathrm{V}$.

? An ideal transformer lowers the mains voltage of $230\,\mathrm{V}$ to $11.5\,\mathrm{V}$ for a halogen lamp with a power of $46\,\mathrm{W}$. What current flows through the primary coil?
= 0.20 A | 0.005
~ 4 | This is the current in the secondary coil, $\dfrac{46\,\mathrm{W}}{11.5\,\mathrm{V}}$. The primary side has a higher voltage and therefore a smaller current.
~ 80 | You inverted the ratio of the currents: $\dfrac{I_1}{I_2} = \dfrac{U_2}{U_1}$, so the primary current is smaller than the secondary one: $I_1 = \dfrac{P}{U_1}$.
> An ideal transformer loses no power: $U_1 I_1 = P$, so $I_1 = \dfrac{46\,\mathrm{W}}{230\,\mathrm{V}} = 0.20\,\mathrm{A}$.

? A loop with an area of $50\,\mathrm{cm^2}$ is in a uniform field of $0.20\,\mathrm{T}$. The surface of the loop makes an angle of $30^\circ$ with the field lines. What is the magnetic flux through the loop? Enter the result in $\mathrm{mWb}$.
= 0.50 mWb | 0.01
~ 0.87 | You took $\cos 30^\circ$. The angle $\alpha$ in $\Phi = B S \cos\alpha$ is between the field and the normal to the surface, here $60^\circ$.
~ 1.0 | This is the greatest flux, when the surface is perpendicular to the field. At $\alpha = 60^\circ$ it is smaller.
> $S = 5.0\cdot10^{-3}\,\mathrm{m^2}$, $\alpha = 90^\circ - 30^\circ = 60^\circ$; $\Phi = 0.20\,\mathrm{T} \cdot 5.0\cdot10^{-3}\,\mathrm{m^2} \cdot \cos 60^\circ = 5.0\cdot10^{-4}\,\mathrm{V\,s} = 0.50\,\mathrm{mWb}$.

? A plane with a wingspan of $36\,\mathrm{m}$ flies horizontally at a speed of $250\,\mathrm{m/s}$. The vertical component of the Earth's magnetic field is $45\,\mu\mathrm{T}$. What voltage is induced between the wing tips?
= 0.41 V | 0.01
~ 405000 | You must enter the magnetic flux density in teslas: $45\,\mu\mathrm{T} = 4.5\cdot10^{-5}\,\mathrm{T}$.
~ 0.20 | The wings are a whole rod of length $36\,\mathrm{m}$, not half the wingspan.
> The wings are a rod that cuts vertical field lines: $U_i = l v B = 36\,\mathrm{m} \cdot 250\,\mathrm{m/s} \cdot 4.5\cdot10^{-5}\,\mathrm{T} \approx 0.41\,\mathrm{V}$.

:::simboli
\Phi | magnetic flux | \Phi = B S | V\,s | unit weber, Wb
B | magnetic flux density | | T
S | area of the loop (turn) | S = \pi r^2 | m^2 | for a circular loop
r | radius of the loop | | m
U_i | induced voltage | U_i = N \frac{\Delta \Phi}{\Delta t} | V | with a minus sign in the exam formula sheet (Lenz's law); for a rod on rails $U_i = lvB$
N | number of turns | | –
\Delta \Phi | change in flux through one turn | \Delta \Phi = S\,\Delta B | V\,s
\Delta B | change in magnetic flux density | | T
\Delta t | time of the change | | s
U_1 | voltage across the primary coil | | V
U_2 | voltage across the secondary coil | U_2 = U_1 \frac{N_2}{N_1} | V
N_1 | number of turns of the primary coil | | –
N_2 | number of turns of the secondary coil | N_2 = N_1 \frac{U_2}{U_1} | –
I_1 | current in the primary coil | I_1 = \frac{P}{U_1} | A
I_2 | current in the secondary coil | | A
P | power of the transformer | P = U_2 I_2 | W | the same on both sides
\alpha | angle between the field and the normal to the surface of the loop | | ^\circ
l | length of the rod | | m
v | speed of the rod | | m/s
R | resistance of the resistor | | \Omega
I | induced current | I = \frac{U_i}{R} | A
F | braking magnetic force on the rod | F = I l B | N
a | side of the square loop | | m
\Phi_1, \Phi_2 | flux at the start and at the end | \Phi = B S \cos\alpha | V\,s
:::
