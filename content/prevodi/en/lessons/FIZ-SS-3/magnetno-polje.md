---
izvirnik: accade036704
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the checkout of a clothes shop, the shop assistant slides a jacket across a flat plate. The security tag in the jacket is “switched off” and the gates at the exit no longer beep. Nobody touched the tag, and there is no permanent magnet in the plate, only a coiled copper wire.

There is something here that seems wrong. Copper is not magnetic: a magnet does not attract a copper wire. How, then, can a copper wire demagnetise the tag?

The answer is one of the most important in physics: **an electric current creates a magnetic field**. Electromagnets, motors, loudspeakers, the magnetic resonance scanner in a hospital and the plate at the checkout all work on this principle. Once you can describe the field with a number, you can calculate how strong it is near a wire or in a coil and judge whether the card in your wallet is in any danger at all.

## Razlaga

**1. A tempting but wrong idea.** Most people think that only magnets and pieces of iron have a magnetic field. A copper wire is not a magnet, so there should be no field around it.

In 1820 this idea was disproved with a simple experiment. We stretch a straight copper wire above a compass, parallel to the needle. As long as no current flows, the needle is still. When we close the circuit, the needle turns almost perpendicular to the wire. When we interrupt the current, it returns.

The needle responds only to a magnetic field. Since it turns only when a current flows, the field was created by the current, not by the material of the wire. A permanent magnet is no exception: its field comes from the motion of electrons in atoms, so once again from tiny “currents”.

:::premisli
We reverse the current in the wire above the compass so that it flows the opposite way. What do you predict for the needle?
---
The needle turns to the other side. The direction of the field is tied to the direction of the current: a reversed current gives a reversed field.
:::

**2. Magnetic flux density.** At every point the field has a magnitude and a direction, so we describe it with a vector $\vec B$. It is called the **magnetic flux density**.

- The **direction** of $\vec B$ is the direction in which the north pole of a compass needle points at that place.
- The **magnitude** $B$ tells us how strongly the field acts on magnets and currents. We will link it precisely to force in the lesson Magnetic force.
- The **unit** is the **tesla**, $\mathrm{T}$. One tesla is a very strong field, so we often write $\mathrm{mT}$ (millitesla) and $\mu\mathrm{T}$ (microtesla).

| Source | Approximate flux density $B$ |
|---|---|
| the Earth (in Slovenia) | $50\,\mu\mathrm{T}$ |
| fridge magnet, at the surface | $5\,\mathrm{mT}$ |
| neodymium magnet, at the surface | $0.5\,\mathrm{T}$ |
| magnetic resonance scanner | $1.5$ to $3\,\mathrm{T}$ |

We draw the field with **field lines**. These are lines to which compass needles align themselves tangentially. Where the field lines are denser, $B$ is larger. Field lines are only a picture: there is a field between them too.

**3. A second tempting idea: the field of a wire points away from the wire.** Anyone who knows the electric field of a charge expects the field lines to come out of the wire like rays here too. Compasses around a vertical wire show something different. They line up in a **circle** around the wire. The field lines are **concentric circles** centred on the wire.

You find the direction with the **right-hand rule**: grip the wire with your right hand with the thumb pointing in the direction of the current; the curled fingers show the direction of the field lines.

Let us look at a vertical wire from above, with the current flowing towards you, out of the screen. The field lines are circles centred on the wire, and the arrows on them run anticlockwise. If the current flows into the screen, they reverse and run clockwise.

**4. How strong the field of a straight wire is.** A wire carrying a current is also called a **current-carrying conductor**. Measurements show two things. The field is directly proportional to the current $I$ and inversely proportional to the distance $r$ from the wire:

$$B = \frac{\mu_0\, I}{2\pi\, r}$$

The constant $\mu_0 = 4\pi \cdot 10^{-7}\,\dfrac{\mathrm{V\,s}}{\mathrm{A\,m}}$ is the **magnetic constant** (permeability of free space). Since $\dfrac{\mu_0}{2\pi} = 2 \cdot 10^{-7}$ in the same units, the calculation for a wire is short: $B = 2\cdot10^{-7}\,\dfrac{\mathrm{V\,s}}{\mathrm{A\,m}} \cdot \dfrac{I}{r}$.

Careful: the field decreases as $\dfrac{1}{r}$, not as $\dfrac{1}{r^2}$ as with a point charge. Twice as far from the wire, the field is half as strong, not a quarter.

In the simulation below, “Magnetic field of a magnet, a wire and a coil”, set the current in the wire to $10\,\mathrm{A}$. Drag the purple point from a distance of $1\,\mathrm{cm}$ to $2\,\mathrm{cm}$ and watch how many times smaller $B$ becomes. Then reverse the current and see how the arrows reverse.

**5. The coil.** We wind a wire into a helix with $N$ turns over a length $l$. The fields of the individual turns add up inside. Outside, the field is similar to that of a bar magnet. Inside a long coil it is almost **uniform** (of the same size and direction everywhere), and its flux density is:

$$B = \frac{\mu_0\, N\, I}{l}$$

What matters is the quotient $\dfrac{N}{l}$, that is, the number of turns per metre. A tightly wound coil with a large current gives a strong field. An iron core makes it much stronger still, so a coil with a core is an **electromagnet**.

:::premisli
We stretch a coil to twice its length, while the number of turns and the current stay the same. A classmate says: “The wire is the same and the current is the same, so the field does not change.” What do you predict, and why?
---
It halves. The number of turns is the same, but they are spread over twice the length, so $\dfrac{N}{l}$ is half as large. The same wire and the same current are not enough; what counts is how densely the coil is wound.
:::

**6. Permanent magnets, their field lines and the Earth.** Every magnet has two poles, a **north** (N) and a **south** (S) pole. You cannot separate the poles: if you break a magnet, each piece again has both poles. A simple rule applies to the forces between magnets: **like poles repel, unlike poles attract**. The closer the poles, the greater the force. A magnet also attracts unmagnetised iron. In the field, the iron itself becomes magnetised so that an unlike pole faces the magnet.

Outside a magnet, the field lines leave the north pole and enter the south pole. Inside the magnet they continue from S to N, so they are closed, without a beginning or an end.

- **Bar magnet:** the field lines run in arcs from N around the magnet to S (picture below). They are densest at the poles, where the field is strongest. A coil carrying a current has a similar field outside it (point 5).
- **Horseshoe magnet:** this is a bar magnet bent into a U shape, so its poles are close together and face each other. Between the arms, the field lines run almost parallel and equally densely from N to S. There the field is almost **uniform**, so we use a horseshoe magnet when we need a uniform field.
- **The Earth:** its field is similar to that of a large bar magnet inside it. The north pole of a compass needle points towards geographic north. Since unlike poles attract, there is a magnetic **south** pole near the geographic North Pole. Outside the Earth, the field lines run from south to north. In Slovenia they are not horizontal but slope into the ground at about $60^\circ$.

:::risba skica
opis: A bar magnet lies horizontally, with the north pole N on the right and the south pole S on the left. Above and below the magnet, three arcs each run from N to S, the largest up to a height of 5.5, the smallest up to 1.9. Along the axis, a field line runs from N to the right and from the left into S. The arrows point from N to S. The field lines are densest at the poles.
območje: -6; -6 .. 6; 6
enota: 24
pravokotnik: 0; -0,5 .. 2; 0,5 | rdeča ozadje
pravokotnik: -2; -0,5 .. 0; 0,5 | siva ozadje
napis: 1; 0 | N | sredina
napis: -1; 0 | S | sredina
črta: 1,8; 0,5 -> 2; 1 -> 2,1; 1,4 -> 2,2; 1,9 -> 2,3; 2,4 -> 2,3; 2,9 -> 2,2; 3,4 -> 2,1; 3,9 -> 1,9; 4,3 -> 1,6; 4,7 -> 1,2; 5,1 -> 0,8; 5,3 -> 0,3; 5,4 -> 0; 5,5 -> -0,3; 5,4 -> -0,8; 5,3 -> -1,2; 5,1 -> -1,6; 4,7 -> -1,9; 4,3 -> -2,1; 3,9 -> -2,2; 3,4 -> -2,3; 2,9 -> -2,3; 2,4 -> -2,2; 1,9 -> -2,1; 1,4 -> -2; 1 -> -1,8; 0,5 | modra
črta: 1,8; -0,5 -> 2; -1 -> 2,1; -1,4 -> 2,2; -1,9 -> 2,3; -2,4 -> 2,3; -2,9 -> 2,2; -3,4 -> 2,1; -3,9 -> 1,9; -4,3 -> 1,6; -4,7 -> 1,2; -5,1 -> 0,8; -5,3 -> 0,3; -5,4 -> 0; -5,5 -> -0,3; -5,4 -> -0,8; -5,3 -> -1,2; -5,1 -> -1,6; -4,7 -> -1,9; -4,3 -> -2,1; -3,9 -> -2,2; -3,4 -> -2,3; -2,9 -> -2,3; -2,4 -> -2,2; -1,9 -> -2,1; -1,4 -> -2; -1 -> -1,8; -0,5 | modra
črta: 1,6; 0,5 -> 1,6; 1 -> 1,6; 1,5 -> 1,5; 2 -> 1,3; 2,4 -> 1; 2,9 -> 0,6; 3,1 -> 0,2; 3,3 -> 0; 3,3 -> -0,2; 3,3 -> -0,6; 3,1 -> -1; 2,9 -> -1,3; 2,4 -> -1,5; 2 -> -1,6; 1,5 -> -1,6; 1 -> -1,6; 0,5 | modra
črta: 1,6; -0,5 -> 1,6; -1 -> 1,6; -1,5 -> 1,5; -2 -> 1,3; -2,4 -> 1; -2,9 -> 0,6; -3,1 -> 0,2; -3,3 -> 0; -3,3 -> -0,2; -3,3 -> -0,6; -3,1 -> -1; -2,9 -> -1,3; -2,4 -> -1,5; -2 -> -1,6; -1,5 -> -1,6; -1 -> -1,6; -0,5 | modra
črta: 1,4; 0,5 -> 1,2; 1 -> 0,9; 1,4 -> 0,5; 1,7 -> 0,1; 1,9 -> 0; 1,9 -> -0,1; 1,9 -> -0,5; 1,7 -> -0,9; 1,4 -> -1,2; 1 -> -1,4; 0,5 | modra
črta: 1,4; -0,5 -> 1,2; -1 -> 0,9; -1,4 -> 0,5; -1,7 -> 0,1; -1,9 -> 0; -1,9 -> -0,1; -1,9 -> -0,5; -1,7 -> -0,9; -1,4 -> -1,2; -1 -> -1,4; -0,5 | modra
črta: 2; 0 -> 5,8; 0 | modra
črta: -5,8; 0 -> -2; 0 | modra
puščica: 0,5; 5,5 -> -0,5; 5,5 | | | modra
puščica: 0,5; -5,5 -> -0,5; -5,5 | | | modra
puščica: 4; 0 -> 5; 0 | | | modra
puščica: -5; 0 -> -4; 0 | | | modra
podnapis: Outside a magnet, the field lines run from the north pole N to the south pole S.
:::

**7. The electromagnet and the relay.** An electromagnet is a coil with an iron core (point 5). You switch the field on and off with the current, make it stronger with a larger current, and swap the poles by reversing the current. That is why you find it in the lifting magnet at a scrapyard (when you switch the current off, the iron drops), in an electric lock, a bell and a relay.

A **relay** is a switch that is closed by an electromagnet. It has two separate circuits:

1. In the **control circuit**, a weak current, for example from a switch or a chip, flows through the coil of the electromagnet.
2. The electromagnet attracts a movable iron plate, the **armature**.
3. The armature presses the contacts of the **load circuit** together. A large current can then flow through it, for example into a car's starter motor.
4. When the control current stops, a spring moves the armature away and the load circuit is broken.

The circuits are not electrically connected. The weak current switches the strong one on only through the magnetic force.

## Rešeni primeri

### Example 1 (easier): a compass near a wire

In a school experiment, a current of $5\,\mathrm{A}$ flows through a straight wire. A compass is $4\,\mathrm{cm}$ from the wire. What is the magnetic flux density of the wire's field at the compass? Will the needle be noticeably deflected?

**Podatki:** $I = 5\,\mathrm{A}$, $r = 4\,\mathrm{cm}$, $\mu_0 = 4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}$, the Earth's field about $50\,\mu\mathrm{T}$
**Iščemo:** the flux density $B$

:::formula
$B = \dfrac{\mu_0\, I}{2\pi\, r}$
:::

**Rešitev:**

1. We convert the distance to metres, because $\mu_0$ is given with metres: $r = 0.04\,\mathrm{m}$.
2. We substitute: $B = \dfrac{4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)} \cdot 5\,\mathrm{A}}{2\pi \cdot 0.04\,\mathrm{m}}$.
3. We cancel $2\pi$: $B = \dfrac{2\cdot10^{-7} \cdot 5}{0.04}\,\mathrm{T} = 2.5\cdot10^{-5}\,\mathrm{T}$.
4. This is $25\,\mu\mathrm{T}$, half the Earth's field. The two fields are comparable, so the needle turns noticeably.
5. Answer: the field of the wire at the compass is $25\,\mu\mathrm{T}$, and the needle is deflected.

### Example 2: the plate at the checkout

In a simplified model, the plate for deactivating security tags contains a coil with $200$ turns, $5\,\mathrm{cm}$ long. When a button is pressed, a current of $4\,\mathrm{A}$ flows. What is the magnetic flux density in the coil? How many times larger is it than the field of a fridge magnet ($5\,\mathrm{mT}$)?

**Podatki:** $N = 200$, $l = 5\,\mathrm{cm}$, $I = 4\,\mathrm{A}$, $B_\mathrm{fridge} = 5\,\mathrm{mT}$, $\mu_0 = 4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}$
**Iščemo:** $B$ in the coil and the ratio $B / B_\mathrm{fridge}$

:::formula
$B = \dfrac{\mu_0\, N\, I}{l}$
:::

**Rešitev:**

1. Length in metres: $l = 0.05\,\mathrm{m}$.
2. Number of turns per metre: $\dfrac{N}{l} = \dfrac{200}{0.05\,\mathrm{m}} = 4000\,\mathrm{m^{-1}}$.
3. $B = 4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)} \cdot 4000\,\mathrm{m^{-1}} \cdot 4\,\mathrm{A} \approx 0.020\,\mathrm{T} = 20\,\mathrm{mT}$.
4. Ratio: $\dfrac{20\,\mathrm{mT}}{5\,\mathrm{mT}} = 4$.
5. Answer: the field in the coil is about $20\,\mathrm{mT}$, four times stronger than a fridge magnet, and that without a piece of iron.

### Example 3 (harder): does a cable erase a bank card?

The magnetic stripe of an older bank card can be erased in a field of around $30\,\mathrm{mT}$. While paying, a customer puts their wallet on a counter with a cable underneath. What current would have to flow through a straight wire for the field $1\,\mathrm{cm}$ away from it to be $30\,\mathrm{mT}$? Is this dangerous if the current in household cables is at most about $16\,\mathrm{A}$?

**Podatki:** $B = 30\,\mathrm{mT}$, $r = 1\,\mathrm{cm}$, $\mu_0 = 4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}$, the largest current in household wiring $16\,\mathrm{A}$
**Iščemo:** the required current $I$

:::formula
From $B = \dfrac{\mu_0\, I}{2\pi\, r}$ we express $I = \dfrac{2\pi\, r\, B}{\mu_0}$.
:::

**Rešitev:**

1. Units: $B = 0.03\,\mathrm{T}$, $r = 0.01\,\mathrm{m}$.
2. We solve for the current, because this time the unknown is $I$ and the field is given.
3. $I = \dfrac{2\pi \cdot 0.01\,\mathrm{m} \cdot 0.03\,\mathrm{T}}{4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}}$; we cancel $2\pi$: $I = \dfrac{0.01 \cdot 0.03}{2\cdot10^{-7}}\,\mathrm{A} = 1500\,\mathrm{A}$.
4. Comparison: $\dfrac{1500\,\mathrm{A}}{16\,\mathrm{A}} \approx 94$, so almost a hundred times more current would be needed.
5. Answer: a current of $1500\,\mathrm{A}$ would be needed, so the cable is no threat to the card. A strong neodymium magnet ($0.5\,\mathrm{T}$), however, can be.

### Example 4: your turn

In a hiking shop you are trying out a compass that costs $12\,\mathrm{€}$. At what distance from a straight wire carrying a current of $10\,\mathrm{A}$ is the field of the wire equal to the Earth's, $50\,\mu\mathrm{T}$?

**Podatki:** $I = 10\,\mathrm{A}$, $B = 50\,\mu\mathrm{T}$, $\mu_0 = 4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}$, price of the compass $12\,\mathrm{€}$ (not needed for the calculation)
**Iščemo:** the distance $r$

:::formula
$r = \dfrac{\mu_0\, I}{2\pi\, B}$
:::

**Rešitev:**

1. Convert the field: $B = 50\,\mu\mathrm{T} = 5\cdot10^{-5}\,\mathrm{T}$.
2. Use $\dfrac{\mu_0}{2\pi} = 2\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}$.
3. Calculate it yourself, then check:

:::premisli
What is $r = \dfrac{2\cdot10^{-7} \cdot 10}{5\cdot10^{-5}}\,\mathrm{m}$?
---
$r = 0.04\,\mathrm{m} = 4\,\mathrm{cm}$. Closer than $4\,\mathrm{cm}$, the field of the wire overpowers the Earth's, and the needle follows the circular field lines of the wire rather than pointing north.
:::

## Pogoste napake

- **“Only magnets and iron have a field.”** This makes it seem that a copper wire cannot affect a compass. Wrong: every electric current creates a field, and the material of the wire does not matter. Correction: for every current-carrying wire, think of the field around it.
- **Field lines of a wire like rays.** Anyone who carries over the picture from a charge draws the field lines outwards from the wire. But compasses line up in a circle. Correction: around a straight wire the field lines are circles, with the direction given by the right-hand rule.
- **It decreases with the square of the distance.** The field of a point charge decreases as $\dfrac{1}{r^2}$, so students expect the same for a wire. A wire is long, not a point, and its field decreases only as $\dfrac{1}{r}$. Correction: twice as far means half the field.
- **“A longer coil has more wire, so a stronger field.”** With the same $N$, the turns are only spread more thinly. Correction: in a coil $\dfrac{N}{l}$ is what counts, so a stretched coil is weaker.
- **Centimetres in the formula.** If you enter $r = 4$ instead of $0.04\,\mathrm{m}$, you get a field that is $100$ times too small. Correction: $\mu_0$ is given with metres, so convert cm to m before calculating.

## Povzetek

- An electric current creates a magnetic field; the field of a permanent magnet also comes from the motion of electrons.
- The magnetic flux density $\vec B$ is a vector; its direction is shown by the north pole of a compass needle. Unit: tesla, $\mathrm{T}$. The Earth: about $50\,\mu\mathrm{T}$.
- Around a straight wire, the field lines are concentric circles (right-hand rule): $B = \dfrac{\mu_0 I}{2\pi r}$, decreasing as $\dfrac{1}{r}$.
- In a long coil the field is uniform: $B = \dfrac{\mu_0 N I}{l}$; what counts is the density of the winding $\dfrac{N}{l}$.
- $\mu_0 = 4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}$; enter distances and lengths in metres.
- **Magnets:** like poles repel, unlike poles attract; outside a magnet the field lines run from N to S. Near geographic north is the Earth's magnetic south pole.
- You switch an **electromagnet** (a coil with an iron core) on with a current; in a relay, a weak current closes a strong load circuit by means of the armature.

## Drugače: Kot zgodba

Spring 1820, Copenhagen. Professor Hans Christian Ørsted is lecturing on electricity. On the table he has a battery, a wire and, by chance or on purpose, a compass. When he closes the circuit, the compass needle moves. According to tradition, nobody in the audience was particularly impressed, but Ørsted repeated the experiment for months.

He found three things. The needle responds only when a current flows. It reverses when the current is reversed. And it does not point towards the wire but sideways, as if something were turning it around the wire.

The news reached Paris within weeks. André-Marie Ampère showed that two current-carrying wires attract or repel each other and that a coiled wire, a coil, is like a magnet. Electricity and magnetism, until then two separate chapters, became one.

Today every checkout repeats the same story: a coil, a button, a pulse of current. The tag “finds out” about the field although nobody touches it.

## Drugače: Korak za korakom s številkami

Let us take a straight wire carrying a current of $10\,\mathrm{A}$ and calculate the field at three distances with $B = 2\cdot10^{-7} \cdot \dfrac{I}{r}$:

| $r$ | $r$ in metres | $B$ |
|---|---|---|
| $1\,\mathrm{cm}$ | $0.01\,\mathrm{m}$ | $200\,\mu\mathrm{T}$ |
| $2\,\mathrm{cm}$ | $0.02\,\mathrm{m}$ | $100\,\mu\mathrm{T}$ |
| $4\,\mathrm{cm}$ | $0.04\,\mathrm{m}$ | $50\,\mu\mathrm{T}$ |

1. Every time you double the distance, the field halves. This is the meaning of $\dfrac{1}{r}$.
2. If you doubled the current to $20\,\mathrm{A}$, every $B$ in the table would double.
3. At $4\,\mathrm{cm}$ the field is equal to the Earth's. Closer in the wire dominates, further away the Earth.

For a coil, repeat the procedure in three steps:

1. Calculate $\dfrac{N}{l}$ in turns per metre.
2. Multiply by $\mu_0$ and by the current.
3. Check that the result makes sense: school coils give from a few tenths to a few tens of milliteslas.

## Preveri se

? For a neodymium magnet costing $9\,\mathrm{€}$, the seller writes “$0.5\,\mathrm{T}$ at the surface”. What does this tell you?
- The force in newtons with which the magnet attracts iron.
~ Force is measured in newtons and also depends on the object. The tesla is a unit of magnetic flux density, not of force.
+ The magnetic flux density right next to the magnet.
- How much iron there is in the magnet.
~ The field does not tell you the composition. A copper wire carrying a current also has a field, without any iron.
> The tesla is the unit of magnetic flux density $B$; $0.5\,\mathrm{T}$ is about ten thousand times more than the Earth's field.

? Put these in order from weakest to strongest: the Earth's field, the field $1\,\mathrm{cm}$ from a wire carrying a current of $10\,\mathrm{A}$, the field near a fridge magnet.
- wire, Earth, fridge magnet
~ The wire is not the weakest: $10\,\mathrm{A}$ at $1\,\mathrm{cm}$ gives $200\,\mu\mathrm{T}$, which is more than the Earth's $50\,\mu\mathrm{T}$.
+ Earth, wire, fridge magnet
- Earth, fridge magnet, wire
~ The wire is not above the magnet: $200\,\mu\mathrm{T} = 0.2\,\mathrm{mT}$, while a fridge magnet has about $5\,\mathrm{mT}$.
> $50\,\mu\mathrm{T} < 200\,\mu\mathrm{T} < 5\,\mathrm{mT}$. Watch the prefixes: $1\,\mathrm{mT} = 1000\,\mu\mathrm{T}$.

? A compass is $2\,\mathrm{cm}$ from a straight wire. What happens to the field of the wire at the compass if we double the current and at the same time move the compass to $4\,\mathrm{cm}$?
- It doubles.
~ You are considering only the current. A larger distance reduces the field.
- It halves.
~ This would be the case if the field decreased as $\dfrac{1}{r^2}$. For a wire it decreases as $\dfrac{1}{r}$.
+ It stays the same.
> $B \propto \dfrac{I}{r}$: twice the current doubles the field, twice the distance halves it.

? A current of $15\,\mathrm{A}$ flows through a straight wire. What is the magnetic flux density $5\,\mathrm{cm}$ from it?
- $0.6\,\mu\mathrm{T}$
~ You entered $r = 5$ instead of $0.05\,\mathrm{m}$. First convert to metres.
- $1.2\,\mathrm{mT}$
~ You divided by $r^2$. The field of a wire decreases as $\dfrac{1}{r}$.
+ $60\,\mu\mathrm{T}$
- $377\,\mu\mathrm{T}$
~ You forgot to divide by $2\pi$. The formula for a wire is $B = \dfrac{\mu_0 I}{2\pi r}$.
> $B = \dfrac{2\cdot10^{-7} \cdot 15}{0.05}\,\mathrm{T} = 6\cdot10^{-5}\,\mathrm{T} = 60\,\mu\mathrm{T}$.

? A coil has $500$ turns and is $25\,\mathrm{cm}$ long, and the current is $2\,\mathrm{A}$. What is the magnetic flux density inside it?
- $50\,\mu\mathrm{T}$
~ You entered the length in centimetres. In metres it is $l = 0.25\,\mathrm{m}$.
- $0.31\,\mathrm{mT}$
~ You multiplied by the length, as if a longer coil gave a stronger field. What counts is $\dfrac{N}{l}$, so you divide by $l$.
+ $5.0\,\mathrm{mT}$
> $B = \dfrac{4\pi\cdot10^{-7} \cdot 500 \cdot 2}{0.25}\,\mathrm{T} \approx 5.0\cdot10^{-3}\,\mathrm{T} = 5.0\,\mathrm{mT}$.

? What current flows through a straight wire if the magnetic flux density $2.0\,\mathrm{cm}$ from it is $100\,\mu\mathrm{T}$?
= 10 A | 0.1
~ 1000 | You must enter the distance in metres: $2.0\,\mathrm{cm} = 0.020\,\mathrm{m}$.
~ 1.6 | You forgot $2\pi$: $I = \dfrac{2\pi r B}{\mu_0}$.
> $I = \dfrac{2\pi r B}{\mu_0} = \dfrac{2\pi \cdot 0.020\,\mathrm{m} \cdot 1.0\cdot10^{-4}\,\mathrm{T}}{4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}} = 10\,\mathrm{A}$.

? A coil has $1000$ turns and is $31.4\,\mathrm{cm}$ long. What current must flow through it for the magnetic flux density inside it to be $8.0\,\mathrm{mT}$?
= 2.0 A | 0.02
~ 200 | You must enter the length of the coil in metres: $31.4\,\mathrm{cm} = 0.314\,\mathrm{m}$.
~ 2.0·10^3 | You must enter the magnetic flux density in teslas: $8.0\,\mathrm{mT} = 8.0\cdot10^{-3}\,\mathrm{T}$.
> $I = \dfrac{B l}{\mu_0 N} = \dfrac{8.0\cdot10^{-3}\,\mathrm{T} \cdot 0.314\,\mathrm{m}}{4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)} \cdot 1000} \approx 2.0\,\mathrm{A}$.

? You break a bar magnet in half. You leave the pieces facing the same way as before and bring the broken ends together again. What do you notice?
- The ends repel each other, because both are “a piece of the north pole”.
~ You cannot separate the poles. Each piece gets a new pole at the break, and these two are unlike.
+ The ends attract each other.
- The ends do not act on each other, because there is no pole at the break.
~ Each piece is again a whole magnet with N and S, so there is a pole at the broken end too.
> The piece with the original N gets an S at the break, and the piece with the original S gets an N at the break. Unlike poles attract.

? The north pole of a compass needle points towards geographic north. So which magnetic pole of the Earth is near the geographic North Pole?
- The north magnetic pole, since geographic north is there.
~ A north magnetic pole would repel the north pole of the needle. The needle points to where the unlike pole is.
+ The south magnetic pole.
- Neither, the poles of the Earth's field are at the equator.
~ The Earth's field is similar to that of a bar magnet lying roughly along the axis of rotation, so its poles are near the geographic poles.
> Unlike poles attract. Since the north pole of the needle points north, there is a magnetic south pole there; outside the Earth, the field lines run from south to north.

? A weak current from a switch on the steering wheel has to switch on a strong current for a car's starter motor. How does a relay do this?
- The weak current flows through the relay on into the starter motor and is amplified there.
~ The circuits of a relay are not electrically connected. The current of the control circuit stays in the coil.
+ The current in the coil makes an electromagnet, which attracts an iron armature, and this closes the contacts of the load circuit.
- The current heats the coil, which expands and presses the contacts together.
~ That is a thermal switch. A relay works by the magnetic force of an electromagnet on an iron armature.
> The control circuit carries the current through a coil with an iron core; the electromagnet attracts the armature, which closes the load circuit. When the current stops, a spring moves the armature away.

:::simboli
B | magnetic flux density | B = \dfrac{\mu_0\, I}{2\pi\, r} | T | in a coil B = μ₀ N I / l
\mu_0 | magnetic constant | | V\,s/(A\,m) | 4π · 10⁻⁷ V s/(A m)
I | electric current | I = \dfrac{2\pi\, r\, B}{\mu_0} | A
r | distance from the wire | r = \dfrac{\mu_0\, I}{2\pi\, B} | m
N | number of turns of the coil | | –
l | length of the coil | | m
:::
