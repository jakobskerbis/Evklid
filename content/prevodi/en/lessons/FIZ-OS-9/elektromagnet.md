---
izvirnik: f6a29e6e4864
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A litre of water on an induction hob with a power of $2000\,\mathrm{W}$ boils in about three minutes. You put an aluminium pan with the same amount of water on the same hob, and the hob does not heat, it only flashes. The hob's instructions even advise: “Before buying a pot, check its base with a magnet.”

Why would a hob need a pan that a magnet sticks to? Because hidden under the glass is a flat **coil**: a copper wire wound into many loops. When current flows through it, it behaves like a magnet. We call such a device an **electromagnet**. You will find one in a dishwasher, a doorbell, a loudspeaker, an electric lock and in the crane at a scrapyard. Today you will discover how an electromagnet works and how to make it stronger.

## Razlaga

**1. A wire and a compass.** Place a compass under a straight wire so that the wire is parallel to the needle. Connect the wire to a battery through a switch. Write down what you notice:

- switch closed, current flows: the needle is deflected;
- switch open: the needle returns to point north;
- you swap the battery terminals: the needle is deflected the other way.

A rule follows from the three observations: **electric current creates a magnetic field.** The direction of the field depends on the direction of the current. If we pass the wire through a piece of card and sprinkle iron filings on it, they arrange themselves in circles around the wire. So the field lines of a straight wire are circles with the wire at their centre.

**2. A wire wound into a coil.** The field of a single straight wire is weak. That is why you wind the wire into a helix, like a spring. Each loop is one **turn**, and we denote the number of turns by $N$. The fields of all the turns add up inside the coil.

A description of the picture of a coil's field:

- inside the coil the field lines are straight, parallel and close together, and the field is strongest there;
- outside, the field lines curve from one end to the other, just as with a bar magnet;
- one end of the coil is the north pole, the other the south pole.

You find out which end is north with the **right-hand rule**: grip the coil with your right hand so that your fingers point in the direction of the current along the turns. Your outstretched thumb shows the north pole.

:::premisli
A coil has its north pole at the right-hand end. What happens to the poles if you swap the battery connections? Make a prediction, then think back to the first experiment with the wire.
---
The poles swap: the north pole is now at the left-hand end. The current flows around the turns in the opposite direction, so the field also points in the opposite direction, just as the needle was deflected to the other side with the wire.
:::

**3. How strong an electromagnet is.** Push an iron nail into the coil; we call it the **core**. Then count how many paper clips the coil lifts. Students measured:

| Turns $N$ | Current $I$ [A] | Core | Paper clips |
|---|---|---|---|
| $50$ | $0.5$ | nail | $4$ |
| $50$ | $1.0$ | nail | $8$ |
| $100$ | $0.5$ | nail | $8$ |
| $100$ | $1.0$ | nail | $16$ |
| $100$ | $1.0$ | none | $0$ |

Compare the first two rows. When the current doubles, the number of paper clips doubles. The same happens when the number of turns doubles (first and third rows). So it is the product of the two that counts: in the second and third rows $N \cdot I$ is the same ($50$), so the number of paper clips is also the same.

:::premisli
Approximately how many paper clips would a coil with $200$ turns lift at a current of $0.5\,\mathrm{A}$ with the same nail? First calculate $N \cdot I$.
---
About $16$ paper clips. We have $200 \cdot 0.5 = 100$, which is the same as in the fourth row ($100 \cdot 1.0 = 100$).
:::

**4. The rule.** An electromagnet is a coil, usually with an iron core added. Its field is stronger:

- if we increase the current $I$,
- if we increase the number of turns $N$,
- if we insert an iron core.

For the same size of coil and the same core, the field is approximately proportional to the product $N \cdot I$. Since $N$ is just a number, $N \cdot I$ has the unit ampere, $\mathrm{A}$. Two coils with the same product have equally strong fields:

$$N_1 \cdot I_1 = N_2 \cdot I_2$$

The last row of the table shows how important the core is: without it, the same current does not lift a single paper clip. In the field of the coil the iron becomes magnetised and makes the field much stronger. When you switch the current off, a soft iron core loses almost all of its magnetism, so the paper clips fall off. A steel core would stay magnetised, so it is not suitable for an electromagnet.

Test the rule in the “Electromagnet” simulation below: first increase the number of turns, then the current. Finally, reverse the direction of the current and see at which end the north pole is now.

**5. In the kitchen.** The coil in an induction hob gets a current that changes direction tens of thousands of times per second. So the poles of the coil keep swapping places too. A field changing this fast heats a base made of iron, but hardly heats aluminium or glass. In a dishwasher, when an electromagnet is switched on, it pulls an iron pin and opens the water valve.

## Rešeni primeri

### Example 1: whose lock holds more strongly

In the school kitchen Ana and Tim are building a model of a lock for the biscuit cupboard. Both use the same kind of iron nail. Ana's coil has $100$ turns and a current of $0.6\,\mathrm{A}$, Tim's has $250$ turns and a current of $0.2\,\mathrm{A}$. Whose electromagnet is stronger?

**Podatki:** $N_\mathrm{A} = 100$, $I_\mathrm{A} = 0.6\,\mathrm{A}$, $N_\mathrm{T} = 250$, $I_\mathrm{T} = 0.2\,\mathrm{A}$, the same core
**Iščemo:** which product $N \cdot I$ is larger

:::formula
With the same core, the electromagnet with the larger $N \cdot I$ is stronger.
:::

**Rešitev:**

1. Ana: $N_\mathrm{A} \cdot I_\mathrm{A} = 100 \cdot 0.6\,\mathrm{A} = 60\,\mathrm{A}$.
2. Tim: $N_\mathrm{T} \cdot I_\mathrm{T} = 250 \cdot 0.2\,\mathrm{A} = 50\,\mathrm{A}$.
3. Tim has more turns, but Ana's current is so much larger that her product is larger.
4. Answer: Ana's electromagnet is slightly stronger.

### Example 2: fewer turns, the same field

A coil with $200$ turns at a current of $0.3\,\mathrm{A}$ can only just hold an iron lid. We run out of wire, so we wind a new coil with only $120$ turns on the same core. What current must flow for it to hold the lid equally strongly?

**Podatki:** $N_1 = 200$, $I_1 = 0.3\,\mathrm{A}$, $N_2 = 120$, the same core
**Iščemo:** the current $I_2$

:::formula
$N_1 \cdot I_1 = N_2 \cdot I_2$, so $I_2 = \dfrac{N_1 \cdot I_1}{N_2}$
:::

**Rešitev:**

1. The first coil: $N_1 \cdot I_1 = 200 \cdot 0.3\,\mathrm{A} = 60\,\mathrm{A}$.
2. The new coil must have the same product, so we divide by the new number of turns.
3. $I_2 = \dfrac{60\,\mathrm{A}}{120} = 0.5\,\mathrm{A}$.
4. Check: there are fewer turns, so the current must be larger, which agrees.
5. Answer: a current of $0.5\,\mathrm{A}$ must flow through the new coil.

### Example 3: does the valve open?

A model of a solenoid valve like the one in a dishwasher opens when $N \cdot I$ is at least $150\,\mathrm{A}$. The coil has $600$ turns and a resistance of $40\,\Omega$, and it is connected to a voltage of $12\,\mathrm{V}$. Does the valve open?

**Podatki:** $N = 600$, $R = 40\,\Omega$, $U = 12\,\mathrm{V}$, condition $N \cdot I \geq 150\,\mathrm{A}$
**Iščemo:** the current $I$, the product $N \cdot I$ and whether the valve opens

:::formula
Ohm's law $I = \dfrac{U}{R}$, then the product $N \cdot I$
:::

**Rešitev:**

1. The current is not among the data, so we first get it from Ohm's law: $I = \dfrac{12\,\mathrm{V}}{40\,\Omega} = 0.3\,\mathrm{A}$.
2. The product: $N \cdot I = 600 \cdot 0.3\,\mathrm{A} = 180\,\mathrm{A}$.
3. We compare with the condition: $180\,\mathrm{A}$ is more than $150\,\mathrm{A}$.
4. Answer: a current of $0.3\,\mathrm{A}$ flows through the coil, the product is $180\,\mathrm{A}$, so the valve opens.

### Example 4: your turn

We connect the same valve to a voltage of $9\,\mathrm{V}$. Does it still open?

**Podatki:** $N = 600$, $R = 40\,\Omega$, $U = 9\,\mathrm{V}$, condition $N \cdot I \geq 150\,\mathrm{A}$
**Iščemo:** whether the valve opens

:::formula
$I = \dfrac{U}{R}$, then $N \cdot I$
:::

**Rešitev:**

1. The current: $I = \dfrac{9\,\mathrm{V}}{40\,\Omega} = 0.225\,\mathrm{A}$.
2. Calculate the product $N \cdot I$ and compare it with the condition.

:::premisli
What is $N \cdot I$, and does the valve open?
---
$N \cdot I = 600 \cdot 0.225\,\mathrm{A} = 135\,\mathrm{A}$. That is less than $150\,\mathrm{A}$, so the valve does not open.
:::

## Pogoste napake

- **“An electromagnet is a magnet even without current.”** A student confuses it with a permanent magnet. But it is the current that creates the field: when you switch it off, a soft iron core loses almost all of its magnetism. That is exactly why we can switch an electromagnet on and off.
- **“Any core makes the field stronger.”** It seems that all that matters is having metal in the coil. Aluminium or copper hardly change the field, because a magnet does not attract them. The core must be made of iron.
- **“More turns on the same battery always mean a stronger magnet.”** More turns mean a longer wire, and that has a larger resistance, so at the same voltage the current is smaller. Calculate the current with Ohm's law and then check $N \cdot I$.
- **“The poles of a coil are fixed forever.”** The poles depend on the direction of the current. When you swap the connections, the poles swap too.
- **“The field is strongest at the side of the coil.”** The field lines are closest together inside, and that is where the field is strongest.

## Povzetek

- Electric current creates a magnetic field; the field lines of a straight wire are circles around the wire.
- A coil carrying a current behaves like a bar magnet: the field is strongest inside, and the poles are at the ends.
- Right-hand rule: fingers in the direction of the current along the turns, thumb shows the north pole. Reversing the current swaps the poles.
- An electromagnet is a coil with an iron core. It is stronger with a larger current, more turns and a core.
- For the same core and size, the field is approximately proportional to $N \cdot I$ (unit $\mathrm{A}$); equal fields: $N_1 \cdot I_1 = N_2 \cdot I_2$.
- If the voltage is given, first calculate the current with Ohm's law $I = \dfrac{U}{R}$.

## Drugače: Korak za korakom s številkami

When you have to assess or compare electromagnets:

1. Write down $N$, and $I$ or $U$ and $R$, and check whether the core is the same.
2. If the current is not among the data, calculate it: $I = \dfrac{U}{R}$. Convert milliamperes to amperes.
3. Calculate the product $N \cdot I$ and add the unit $\mathrm{A}$.
4. Compare: a larger product means a stronger field; an equal product means an equal field.
5. Check that it makes sense: fewer turns need a larger current, and vice versa.

Example: $80$ turns and $0.5\,\mathrm{A}$ give $40\,\mathrm{A}$, exactly as much as $40$ turns and $1\,\mathrm{A}$. On the same core both coils lift about the same number of paper clips.

## Drugače: Kot zgodba

In 1820 the Danish physicist Hans Christian Ørsted noticed something unusual during a lecture. When he closed an electric circuit, the needle of a compass next to the wire moved. When he broke the current, it returned. For the first time someone had shown that electricity and magnetism are connected.

Now to a present-day kitchen. Mojca switches on the dishwasher, but it does not take in any water. A repairman unscrews the valve on the hose and shows her the coil: “When the machine sends a current, the coil becomes a magnet and pulls the iron pin, and the water flows.” He takes a measurement: one wire is broken, so the circuit is not closed. Without current there is no field, and the pin stays where it is.

When he replaces the coil, the machine starts to hum and the water flows. Mojca smiles: “The same thing happens under my induction hob, except that there the current keeps changing direction.”

## Preveri se

? Mojca is buying a pot for an induction hob. Which one will work?
- An aluminium one, because it conducts heat well.
~ Good thermal conductivity is not enough. An induction hob needs a base that is attracted by a magnet, and aluminium is not.
+ A pot with an iron or steel base that a magnet sticks to.
- A glass one, because the hob is also made of glass.
~ Only the cover plate is made of glass. The changing field of the coil heats a base made of iron, but not glass.
> The field of the coil in the hob heats a ferromagnetic base, which is why you check the pan with a magnet.

? A coil has $100$ turns and the same core, and we change only the current. Which measurement agrees with the rule?
- $0.2\,\mathrm{A}$: $5$ paper clips, $0.4\,\mathrm{A}$: $5$ paper clips
~ This measurement would mean that the current does not affect the field. But a larger current gives a stronger field.
- $0.2\,\mathrm{A}$: $10$ paper clips, $0.4\,\mathrm{A}$: $5$ paper clips
~ The field does not weaken with a larger current. With a larger current the coil lifts more paper clips.
+ $0.2\,\mathrm{A}$: $5$ paper clips, $0.4\,\mathrm{A}$: $10$ paper clips
> When the current doubles, $N \cdot I$ doubles, so the coil lifts about twice as many paper clips.

? Why does the crane at a scrapyard use an electromagnet and not a permanent magnet?
- Because an electromagnet is always lighter than a permanent magnet.
~ Mass is not the point. What matters is that you can switch an electromagnet off.
- Because a permanent magnet does not attract iron at all.
~ A permanent magnet does attract iron. The problem is that it then does not let go of it.
+ Because you can switch it off and so release the load where you want.
> The field of an electromagnet is created by the current. Without current, a soft iron core loses almost all of its magnetism and the iron falls off.

? An electromagnet with $150$ turns at a current of $0.4\,\mathrm{A}$ lifts $9$ paper clips. Approximately how many paper clips does it lift on the same core with $300$ turns at a current of $0.2\,\mathrm{A}$?
- $18$
~ You took into account only that the turns double. But the current has halved.
+ $9$
- $4$
~ You took into account only that the current halves. But there are twice as many turns.
> $150 \cdot 0.4 = 60$ and $300 \cdot 0.2 = 60$. The product $N \cdot I$ is the same, so the field is approximately the same.

? An electromagnet needs $N \cdot I = 90\,\mathrm{A}$, and the current is $0.3\,\mathrm{A}$. How many turns must it have?
- $27$
~ That is $90 \cdot 0.3$. You get the number of turns by dividing: $N = \dfrac{90\,\mathrm{A}}{0.3\,\mathrm{A}}$.
- $30$
~ You get this if you treat $0.3$ as $3$. Watch the decimal point.
+ $300$
> $N = \dfrac{90\,\mathrm{A}}{0.3\,\mathrm{A}} = 300$ turns.

:::simboli
N | number of turns | | – | a pure number
I | electric current | I = \dfrac{U}{R} | A
N_1 | number of turns of the first coil | | –
I_1 | current through the first coil | | A
N_2 | number of turns of the second coil | | –
I_2 | current through the second coil | I_2 = \dfrac{N_1 \cdot I_1}{N_2} | A
U | voltage | U = R \cdot I | V
R | electrical resistance of the coil | R = \dfrac{U}{I} | Ω
:::
