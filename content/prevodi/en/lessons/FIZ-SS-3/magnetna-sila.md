---
izvirnik: 93a98c662d43
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A hammer thrower pulls the wire towards himself all the time, with a force of several thousand newtons. Yet the hammer does not come closer to him but circles around him. The force pointing towards the centre does not pull the hammer “in”; it only bends its path.

A magnet can do something even more unusual. It does not attract a copper wire. But when a current flows through the wire, the magnet pushes it, and not towards itself or away from itself but **sideways**, perpendicular to its field. An electron that flies into a magnetic field feels a force, yet its speed does not increase in the slightest. It only turns.

Electric motors in electric bikes and slot cars, loudspeakers in stadiums and particle accelerators are all based on this force. From the previous lesson you know the magnetic flux density $\vec B$ and its unit, the tesla. Now you will find out how the field acts on a wire carrying a current and on a single charge.

## Razlaga

**1. One example from start to finish.** A slot car is driven by a small electric motor. In it, a straight piece of wire $3\,\mathrm{cm}$ long lies between the poles of a magnet with a field of $0.5\,\mathrm{T}$. The wire is perpendicular to the field and carries a current of $2\,\mathrm{A}$.

Experiments with current-carrying wires in a field (for example, a wire hung like a swing between the poles of a horseshoe magnet) show that the force is directly proportional to the current, to the length of the wire in the field and to the magnetic flux density. For our piece of wire:

$$F = I\, l\, B = 2\,\mathrm{A} \cdot 0.03\,\mathrm{m} \cdot 0.5\,\mathrm{T} = 0.03\,\mathrm{N}$$

This is a small force, so a motor has many turns of wire and the forces add up.

This also gives us the meaning of the tesla: $1\,\mathrm{T} = 1\,\dfrac{\mathrm{N}}{\mathrm{A\,m}}$. In a field of $1\,\mathrm{T}$, a force of $1\,\mathrm{N}$ acts on $1\,\mathrm{m}$ of wire that carries a current of $1\,\mathrm{A}$ and is perpendicular to the field.

**2. What if the wire is not perpendicular?** We rotate the wire so that it makes an angle $\alpha$ with the field. The force is greatest at $90^\circ$, smaller at a smaller angle and zero when the wire is parallel to the field. Only the part of the length of the wire that is perpendicular to the field counts, that is $l\sin\alpha$:

$$F = I\, l\, B\, \sin\alpha$$

| Angle $\alpha$ | $\sin\alpha$ | Force on our wire |
|---|---|---|
| $90^\circ$ | $1$ | $0.03\,\mathrm{N}$ |
| $30^\circ$ | $0.5$ | $0.015\,\mathrm{N}$ |
| $0^\circ$ | $0$ | $0$ |

:::premisli
We rotate the wire in the slot car further, so that it makes an angle of $150^\circ$ with the field. The current and the field stay the same. Is the force larger, smaller or the same as at $30^\circ$?
---
The same, $0.015\,\mathrm{N}$. Since $\sin 150^\circ = \sin 30^\circ = 0.5$, the part of the length perpendicular to the field is equally long in both positions. But when the wire lies along the field lines ($0^\circ$ or $180^\circ$), there is no such part and the force is zero.
:::

**3. Direction of the force.** The force is perpendicular to the wire and to the field at the same time. You find its direction with the **right-hand rule**: the outstretched fingers of your right hand point in the direction of the field $\vec B$, the thumb in the direction of the current, and the force points out of the palm, as if you were pushing with your palm.

The picture in words: the field points from left to right (from N to S), and the current flows upwards along the wire. Fingers to the right, thumb up: the palm faces away from you, so the force pushes the wire into the screen. If you reverse the current or the field, the force reverses.

**4. From a wire to a single charge.** A current in a wire is moving charges. If a charge $e$ passes through a piece of wire of length $l$ in time $t$, then $I\, l = \dfrac{e}{t}\, l = e\, v$. In the formula for the force we therefore replace $I\, l$ with $e\, v$ and get the force on a single charge, the **magnetic (Lorentz) force**:

$$F = e\, v\, B\, \sin\alpha$$

Here $e = 1.6\cdot10^{-19}\,\mathrm{A\,s}$ is the charge of a proton (an electron has the opposite charge) and $\alpha$ is the angle between the velocity and the field. The right-hand rule holds if the thumb shows the direction of motion of a **positive** charge. The force on an electron acts in the opposite direction.

It follows from the formula that a charge at rest ($v = 0$) does not feel a magnetic force.

**5. Why the charge moves in a circle.** The force is always perpendicular to the velocity, so it cannot change its magnitude, only its direction. Exactly as with the hammer: the force towards the centre bends the path while the speed stays the same. If a charge enters a uniform field perpendicularly, it moves in a circle. The magnetic force plays the role of the centripetal force:

$$e\, v\, B = \frac{m\, v^2}{r} \quad\Rightarrow\quad r = \frac{m\, v}{e\, B}$$

A faster or heavier particle describes a larger circle; a stronger field bends it into a smaller one.

In the simulation below, “Charge in a magnetic field”, choose a proton, a speed of $2\cdot10^6\,\mathrm{m/s}$ and a field of $0.3\,\mathrm{T}$. Read off the radius of the circle. Then increase the field to $0.5\,\mathrm{T}$ and watch whether the circle gets larger or smaller. Also switch the direction of the field and see which way the particle now turns.

:::premisli
A proton and an electron enter the same field perpendicularly with the same speed. Which one describes the smaller circle, and which way does it turn?
---
The electron. Its charge is equally large, but its mass is about $1800$ times smaller, so $r = \dfrac{mv}{eB}$ is that much smaller. Since it is negative, it turns in the opposite direction to the proton.
:::

**6. A comparison: the path in an electric field.** Between the plates of a charged capacitor there is a uniform electric field $\vec E$. A force $F = e E$ acts on a charge in the direction of the field (on an electron in the opposite direction), regardless of its velocity. If the charge enters perpendicular to the field, it moves like a stone thrown horizontally:

- along the plates uniformly, $x = v_0 t$;
- in the direction of the field with uniform acceleration $a = \dfrac{e E}{m}$, so $y = \dfrac{a t^2}{2}$.

The path is a **parabola**. The electric force does work, so the speed increases. In a magnetic field, the path is a circle and the speed stays the same.

A **mass spectrometer** separates particles by mass. Ions with charge $e$ are first accelerated by a voltage $U$, so that $e U = \dfrac{m v^2}{2}$. Then they enter a uniform magnetic field perpendicularly, describe a semicircle of radius $r = \dfrac{m v}{e B}$ and hit a screen at a distance $2r$ from the entrance slit. Heavier ions describe a larger semicircle and land further away. This is how we separate isotopes, for example those of neon.

**7. Torque on a coil.** In a motor, a rectangular coil rotates with $N$ turns, sides $a$ and $b$ and a current $I$. The axis of rotation is parallel to the sides $a$ and perpendicular to the field. Two opposite forces $F = N I a B$ act on the sides $a$. They do not lie on the same line, so they do not move the coil along but rotate it. The forces on the sides $b$ point along the axis and cancel out.

Here we measure the angle $\alpha$ between the field and the **normal to the surface of the coil**. The arm of the couple is $b \sin\alpha$, and the area of the coil is $S = a b$. The torque $M = F\, b \sin\alpha$ is therefore (written as in the exam formula sheet):

$M = N I S B \sin\alpha$

- The torque is greatest when the surface of the coil lies along the field lines ($\alpha = 90^\circ$).
- The torque is zero when the surface is perpendicular to the field lines ($\alpha = 0^\circ$). In this position the coil comes to rest like a compass needle, since a coil carrying a current is a small magnet.
- To keep the motor turning, a **commutator** reverses the current in the coil every half-turn.

## Rešeni primeri

### Example 1 (easier): a wire between the poles

A straight wire $15\,\mathrm{cm}$ long is perpendicular to a uniform field of $0.2\,\mathrm{T}$. It carries a current of $4\,\mathrm{A}$. What force acts on it? The field points to the right, the current upwards; in which direction does the force point?

**Podatki:** $l = 15\,\mathrm{cm}$, $B = 0.2\,\mathrm{T}$, $I = 4\,\mathrm{A}$, $\alpha = 90^\circ$, field to the right, current upwards
**Iščemo:** the magnitude and direction of the force $F$

:::formula
$F = I\, l\, B\, \sin\alpha$, direction with the right-hand rule
:::

**Rešitev:**

1. Length in metres: $l = 0.15\,\mathrm{m}$.
2. The wire is perpendicular to the field, so $\sin 90^\circ = 1$.
3. $F = 4\,\mathrm{A} \cdot 0.15\,\mathrm{m} \cdot 0.2\,\mathrm{T} = 0.12\,\mathrm{N}$.
4. Direction: fingers to the right (field), thumb up (current), the palm faces into the screen.
5. Answer: a force of $0.12\,\mathrm{N}$ acts on the wire, directed into the screen, away from the observer.

### Example 2: a proton at an angle

A proton with charge $1.6\cdot10^{-19}\,\mathrm{A\,s}$ flies at a speed of $2\cdot10^6\,\mathrm{m/s}$ in a field of $0.3\,\mathrm{T}$. Its velocity makes an angle of $30^\circ$ with the field. What magnetic force acts on it?

**Podatki:** $e = 1.6\cdot10^{-19}\,\mathrm{A\,s}$, $v = 2\cdot10^6\,\mathrm{m/s}$, $B = 0.3\,\mathrm{T}$, $\alpha = 30^\circ$
**Iščemo:** the force $F$

:::formula
$F = e\, v\, B\, \sin\alpha$
:::

**Rešitev:**

1. $\sin 30^\circ = 0.5$, because only the perpendicular part of the velocity counts.
2. $F = 1.6\cdot10^{-19}\,\mathrm{A\,s} \cdot 2\cdot10^6\,\mathrm{m/s} \cdot 0.3\,\mathrm{T} \cdot 0.5$.
3. First the numbers without powers: $1.6 \cdot 2 \cdot 0.3 \cdot 0.5 = 0.48$; the powers: $10^{-19} \cdot 10^{6} = 10^{-13}$.
4. $F = 0.48\cdot10^{-13}\,\mathrm{N} = 4.8\cdot10^{-14}\,\mathrm{N}$.
5. Answer: a force of $4.8\cdot10^{-14}\,\mathrm{N}$ acts on the proton, half as large as when it enters perpendicularly.

### Example 3 (harder): the radius of the circle in two steps

The same proton (mass $1.67\cdot10^{-27}\,\mathrm{kg}$) enters a field of $0.3\,\mathrm{T}$ perpendicularly at a speed of $2\cdot10^6\,\mathrm{m/s}$. What is the magnetic force, and what is the radius of the circle in which it moves? What happens to the radius if we double the field?

**Podatki:** $m = 1.67\cdot10^{-27}\,\mathrm{kg}$, $e = 1.6\cdot10^{-19}\,\mathrm{A\,s}$, $v = 2\cdot10^6\,\mathrm{m/s}$, $B = 0.3\,\mathrm{T}$, $\alpha = 90^\circ$
**Iščemo:** the force $F$, the radius $r$ and the radius at $2B$

:::formula
$F = e\, v\, B$ and $F = \dfrac{m\, v^2}{r}$, so $r = \dfrac{m\, v}{e\, B}$
:::

**Rešitev:**

1. The force when entering perpendicularly: $F = 1.6\cdot10^{-19} \cdot 2\cdot10^6 \cdot 0.3\,\mathrm{N} = 9.6\cdot10^{-14}\,\mathrm{N}$.
2. This force is centripetal, because it is always perpendicular to the velocity: $r = \dfrac{m v^2}{F}$.
3. $r = \dfrac{1.67\cdot10^{-27}\,\mathrm{kg} \cdot (2\cdot10^6\,\mathrm{m/s})^2}{9.6\cdot10^{-14}\,\mathrm{N}} \approx 0.070\,\mathrm{m}$.
4. In a field twice as strong the force is twice as large, so $r$ is half as large: $r' \approx 0.035\,\mathrm{m}$.
5. Answer: the force is $9.6\cdot10^{-14}\,\mathrm{N}$ and the proton moves in a circle with a radius of about $7\,\mathrm{cm}$; at $0.6\,\mathrm{T}$ only about $3.5\,\mathrm{cm}$.

### Example 4: your turn

The motor of an electric bike has $40$ sections of wire in a field of $0.8\,\mathrm{T}$ at the same time. Each is $3\,\mathrm{cm}$ long and perpendicular to the field, and each carries $10\,\mathrm{A}$. The forces point in the same direction. What is the total force on the rotor?

**Podatki:** $N = 40$, $l = 3\,\mathrm{cm}$, $I = 10\,\mathrm{A}$, $B = 0.8\,\mathrm{T}$, $\alpha = 90^\circ$
**Iščemo:** the total force $F_\mathrm{s}$

:::formula
$F_\mathrm{s} = N\, I\, l\, B$
:::

**Rešitev:**

1. Length: $l = 0.03\,\mathrm{m}$.
2. Force on one section: $F_1 = 10\,\mathrm{A} \cdot 0.03\,\mathrm{m} \cdot 0.8\,\mathrm{T} = 0.24\,\mathrm{N}$.
3. Add up the forces on all the sections yourself, then check:

:::premisli
What is $F_\mathrm{s} = 40 \cdot 0.24\,\mathrm{N}$?
---
$F_\mathrm{s} = 9.6\,\mathrm{N}$. A single wire gives only a quarter of a newton; it takes many turns together to drive the wheel.
:::

### Example 5: the torque on a motor coil

A rectangular coil with $50$ turns has sides of $4\,\mathrm{cm}$ and $5\,\mathrm{cm}$ and carries a current of $0.6\,\mathrm{A}$. It is in a uniform field of $0.2\,\mathrm{T}$, and the normal to its surface makes an angle of $30^\circ$ with the field. What torque acts on it? What is the greatest torque with the same current?

**Podatki:** $N = 50$, $a = 4\,\mathrm{cm}$, $b = 5\,\mathrm{cm}$, $I = 0.6\,\mathrm{A}$, $B = 0.2\,\mathrm{T}$, $\alpha = 30^\circ$
**Iščemo:** the torque $M$ and the greatest torque $M_\mathrm{max}$

:::formula
$M = N I S B \sin\alpha$, $S = a b$
:::

**Rešitev:**

1. $S = a b = 0.04 \cdot 0.05\,\mathrm{m^2}$, that is $0.002\,\mathrm{m^2}$.
2. $N I = 50 \cdot 0.6\,\mathrm{A} = 30\,\mathrm{A}$, $S B = 4\cdot10^{-4}\,\mathrm{T\,m^2}$, $M = 30 \cdot 4\cdot10^{-4} \cdot 0.5\,\mathrm{N\,m}$, that is $0.006\,\mathrm{N\,m}$.
3. Check with the force on side $a$: $F = 30 \cdot 0.04 \cdot 0.2\,\mathrm{N}$, that is $0.24\,\mathrm{N}$, which with the arm $b \sin 30^\circ = 0.025\,\mathrm{m}$ gives $0.006\,\mathrm{N\,m}$.
4. At $\sin\alpha = 1$: $M_\mathrm{max} = 2 M = 0.012\,\mathrm{N\,m}$.
5. Answer: a torque of $6.0\cdot10^{-3}\,\mathrm{N\,m}$ acts on the coil; the greatest torque, when the surface lies along the field lines, is $1.2\cdot10^{-2}\,\mathrm{N\,m}$.

## Pogoste napake

- **“A magnet pulls the wire towards itself.”** Because a magnet attracts iron, students expect it to pull a current-carrying wire towards a pole as well. But the magnetic force is perpendicular to the field and to the current. Correction: always find the direction with the right-hand rule; the force points out of the palm.
- **The forgotten angle.** A student always calculates $F = I l B$, even when the wire is not perpendicular. At an angle $\alpha$ the force is smaller, and for a parallel wire it is zero. Correction: always write $\sin\alpha$ and check what the angle is.
- **“The force speeds up the charge.”** Anyone who thinks “a force means a higher speed” expects the proton to get faster and faster in the field. Since the force is perpendicular to the velocity, it does no work. Correction: the magnetic force changes only the direction, the speed stays the same.
- **“If the force does no work, there is no force.”** The opposite trap: the work is zero, but the force is not. Without it the particle would fly straight on. Correction: the force is there and it bends the path.
- **An electron in the same direction as a proton.** The right-hand rule holds for a positive charge. Correction: for an electron, find the direction as for a proton and reverse it.
- **The angle of the surface instead of the angle of the normal.** In $M = N I S B \sin\alpha$, $\alpha$ is the angle between the field and the normal to the surface. Correction: subtract the angle between the surface and the field lines from $90^\circ$.

## Povzetek

- A force $F = I\, l\, B\, \sin\alpha$ acts on a current-carrying wire in a magnetic field, where $\alpha$ is the angle between the wire and the field.
- A magnetic (Lorentz) force $F = e\, v\, B\, \sin\alpha$ acts on a moving charge; it does not act on a charge at rest.
- The force is perpendicular to the field and to the current (velocity); its direction is given by the right-hand rule: fingers in the direction of $\vec B$, thumb in the direction of the current, force out of the palm. For a negative charge it is reversed.
- The magnetic force does not change the magnitude of the velocity, only its direction; when entering perpendicularly, the charge moves in a circle of radius $r = \dfrac{m v}{e B}$.
- $1\,\mathrm{T} = 1\,\mathrm{N/(A\,m)}$.
- In a uniform electric field, the path of a charge is a parabola; a mass spectrometer separates ions by the radius $r = \dfrac{m v}{e B}$.
- Torque on a coil: $M = N I S B \sin\alpha$, with $\alpha$ between the field and the normal to the surface.

## Drugače: Z analogijo

The hammer from the introduction already contains the essence: the pulling force is always perpendicular to the direction of flight, so it does not speed the hammer up, it only turns it.

A proton in a magnetic field is the hammer, and the magnetic force plays the role of the taut hammer wire. The difference is in who “pulls”. For the hammer it is the athlete in the centre, while for the proton there is nothing in the centre of the circle. The force arises by itself, from the motion of the charge in the field, and always points perpendicular to the velocity.

Another analogy is a skater turning on ice. The edge of the skate pushes them sideways, not forwards, so they turn without speeding up. If they stopped, the sideways force would disappear. The magnetic force also disappears when the charge stops.

Limits of the analogy: for the hammer and the skater, the force is not necessarily exactly perpendicular, and the athlete can also speed the hammer up. For the magnetic force, perpendicularity is exact, so the speed stays completely unchanged.

## Drugače: Bolj natančno

We write the force with the vector product:

$$\vec F = I\, \vec l \times \vec B$$

$$\vec F = q\, \vec v \times \vec B$$

The vector $\vec l$ points in the direction of the current, and $q$ is the charge with its sign. The magnitude of the vector product is $|\vec a||\vec b|\sin\alpha$, and its direction is perpendicular to both vectors according to the right-hand screw rule. This is where $\sin\alpha$ and the reversal of the force for negative $q$ come from.

Since $\vec F \perp \vec v$, the power of the force is $P = \vec F \cdot \vec v = 0$. The magnetic force does no work and the kinetic energy of the particle stays the same.

In circular motion, the orbital period is

$$t_0 = \frac{2\pi r}{v} = \frac{2\pi m}{q B}$$

independent of the speed. A faster particle describes a larger circle in the same time. This is used by the **cyclotron**, an accelerator that speeds particles up with an electric field while a magnetic field guides them in a circle.

If both fields are present, the total force is $\vec F = q(\vec E + \vec v \times \vec B)$. If the velocity also has a component along $\vec B$, that component does not change and the particle moves along a helix.

## Preveri se

? While watching footage of an accelerator, a classmate says that “the magnetic force made the electron go faster”. What correctly describes the magnetic force on a moving charge?
- It points in the direction of the field and speeds the charge up.
~ The magnetic force does not point in the direction of the field but perpendicular to it and to the velocity.
+ It is perpendicular to the velocity and to the field; it changes the direction of motion, not the speed.
- It acts on a charge even when the charge is at rest.
~ At $v = 0$ we have $F = e v B \sin\alpha = 0$. A magnetic field does not push a charge at rest.
> $F = e v B \sin\alpha$ and the force is perpendicular to $\vec v$, so it does no work: the speed stays the same, only the direction changes.

? The field points from left to right, and the current in a vertical wire flows downwards. In which direction does the force on the wire point?
- To the right, in the direction of the field.
~ The magnetic force is not along the field but perpendicular to it.
- Into the screen, away from you.
~ This would be the case for an upward current. When the current reverses, so does the force.
- Downwards, in the direction of the current.
~ The force is also perpendicular to the wire; it does not push it along its length.
+ Out of the screen, towards you.
> Fingers to the right (field), thumb down (current): the palm faces you, so the force points out of the screen, perpendicular to the field and to the wire.

? A proton moves in a circle in a magnetic field. What happens to the radius of the circle if we double the magnetic flux density while the speed stays the same?
- It doubles, because a stronger force pushes the particle further.
~ The force points towards the centre, not outwards. A larger force bends the path more.
+ It halves.
- It stays the same, because the magnetic force does no work.
~ It is true that it does no work, so the speed stays the same. But it changes the direction faster, so the circle is smaller.
> $r = \dfrac{mv}{eB}$: twice the $B$ gives half the $r$.

? A wire $40\,\mathrm{cm}$ long carrying a current of $3\,\mathrm{A}$ is in a field of $0.25\,\mathrm{T}$ at an angle of $30^\circ$ to the field. What force acts on it?
- $0.30\,\mathrm{N}$
~ You forgot $\sin 30^\circ = 0.5$; this would be the answer only for a perpendicular wire.
- $0.26\,\mathrm{N}$
~ You used $\cos 30^\circ$. The formula contains the sine of the angle between the wire and the field.
- $15\,\mathrm{N}$
~ You entered the length in centimetres. Convert it: $l = 0.4\,\mathrm{m}$.
+ $0.15\,\mathrm{N}$
> $F = 3 \cdot 0.4 \cdot 0.25 \cdot 0.5\,\mathrm{N} = 0.15\,\mathrm{N}$.

? An electron flies at a speed of $3\cdot10^6\,\mathrm{m/s}$ perpendicular to a field of $0.2\,\mathrm{T}$. What magnetic force acts on it?
- $0\,\mathrm{N}$, because the magnetic force does no work.
~ The work is zero because the force is perpendicular to the velocity. But the force itself is not zero, otherwise the electron would not turn.
- $6\cdot10^5\,\mathrm{N}$
~ You forgot to multiply by the charge $e = 1.6\cdot10^{-19}\,\mathrm{A\,s}$.
+ $9.6\cdot10^{-14}\,\mathrm{N}$
> $F = e v B = 1.6\cdot10^{-19} \cdot 3\cdot10^6 \cdot 0.2\,\mathrm{N} = 9.6\cdot10^{-14}\,\mathrm{N}$.

? A proton ($m = 1.67\cdot10^{-27}\,\mathrm{kg}$, $e = 1.6\cdot10^{-19}\,\mathrm{A\,s}$) enters a magnetic field with a flux density of $0.50\,\mathrm{T}$ perpendicularly at a speed of $3.0\cdot10^6\,\mathrm{m/s}$. What is the radius of its circle? Enter the result in centimetres to one decimal place.
= 6.3 cm | 0.1
~ 0.063 | This is the radius in metres. Convert it to centimetres.
~ 16.0 | You inverted the fraction: $r = \dfrac{m v}{e B}$.
> $r = \dfrac{m v}{e B} = \dfrac{1.67\cdot10^{-27}\,\mathrm{kg} \cdot 3.0\cdot10^6\,\mathrm{m/s}}{1.6\cdot10^{-19}\,\mathrm{A\,s} \cdot 0.50\,\mathrm{T}} \approx 0.063\,\mathrm{m} = 6.3\,\mathrm{cm}$.

? A horizontal wire with a length of $20\,\mathrm{cm}$ and a mass of $6.0\,\mathrm{g}$ is in a horizontal magnetic field of $0.15\,\mathrm{T}$ perpendicular to the wire. What current must flow through the wire for the magnetic force to just balance its weight? Take $g = 9.81\,\mathrm{m/s^2}$. (To the nearest hundredth of an ampere.)
= 1.96 A | 0.02
~ 1962 | You must enter the mass in kilograms: $6.0\,\mathrm{g} = 0.0060\,\mathrm{kg}$.
~ 0.0196 | You must enter the length in metres: $20\,\mathrm{cm} = 0.20\,\mathrm{m}$.
> Equilibrium: $I l B = m g$, so $I = \dfrac{m g}{l B} = \dfrac{0.0060\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2}}{0.20\,\mathrm{m} \cdot 0.15\,\mathrm{T}} \approx 1.96\,\mathrm{A}$.

? An electron flies between the plates of a charged capacitor perpendicular to the electric field. What is its path between the plates and what happens to its speed?
- A circle, the speed stays the same.
~ This is true in a magnetic field, where the force is perpendicular to the velocity. The electric force always has the direction of the field.
- A parabola, the speed stays the same.
~ The electric force is not perpendicular to the velocity: the electron also moves in the direction of the force, so the force does work and the speed increases.
+ A parabola, the speed increases.
> The force $F = eE$ is constant and along the direction of the field: the motion is uniform along the plates and uniformly accelerated across the field, as in a horizontal throw. The force does work, so the speed increases.

? In a mass spectrometer, a voltage of $500\,\mathrm{V}$ accelerates a neon ion with a mass of $3.32\cdot10^{-26}\,\mathrm{kg}$ and a charge of $1.6\cdot10^{-19}\,\mathrm{A\,s}$ from rest. The ion then enters a magnetic field with a flux density of $0.10\,\mathrm{T}$ perpendicularly. What is the radius of its semicircle? Enter the result in centimetres.
= 14.4 cm | 0.2
~ 28.8 | This is the distance $2r$ from the slit to the point of impact on the screen, not the radius.
~ 10.2 | You forgot $\dfrac{1}{2}$ in the speed: from $e U = \dfrac{m v^2}{2}$ we get $v = \sqrt{\dfrac{2 e U}{m}}$.
> $v = \sqrt{\dfrac{2 e U}{m}} = \sqrt{\dfrac{2 \cdot 1.6\cdot10^{-19} \cdot 500}{3.32\cdot10^{-26}}}\,\mathrm{m/s} \approx 6.94\cdot10^4\,\mathrm{m/s}$, then $r = \dfrac{m v}{e B} \approx 0.144\,\mathrm{m} = 14.4\,\mathrm{cm}$.

? A square coil with $200$ turns and a side of $2.0\,\mathrm{cm}$ is in a uniform field of $0.30\,\mathrm{T}$ and carries a current of $50\,\mathrm{mA}$. The surface of the coil makes an angle of $30^\circ$ with the field lines. What torque acts on it? Enter the result in $\mathrm{mN\,m}$.
= 1.04 mN m | 0.02
~ 0.60 | You took $\sin 30^\circ$. The angle $\alpha$ in $M = N I S B \sin\alpha$ is between the field and the normal to the surface, here $60^\circ$.
~ 1.2 | This is the greatest torque, when the surface lies along the field lines. At $\alpha = 60^\circ$ it is smaller.
> $S = (0.020\,\mathrm{m})^2 = 4.0\cdot10^{-4}\,\mathrm{m^2}$, $\alpha = 90^\circ - 30^\circ = 60^\circ$; $M = 200 \cdot 0.050\,\mathrm{A} \cdot 4.0\cdot10^{-4}\,\mathrm{m^2} \cdot 0.30\,\mathrm{T} \cdot \sin 60^\circ \approx 1.04\cdot10^{-3}\,\mathrm{N\,m}$.

:::simboli
F | magnetic force | F = I\, l\, B\, \sin\alpha | N | on a charge F = e v B sin α
I | electric current | | A
l | length of the wire in the field | | m
B | magnetic flux density | | T | 1 T = 1 N/(A m)
\alpha | angle between the wire (velocity) and the field | | ^\circ | for the torque, the angle between the normal to the surface of the coil and the field
e | charge of the particle | | A\,s | elementary charge 1.6 · 10⁻¹⁹ A s
v | speed of the particle | | m/s
m | mass of the particle | | kg
r | radius of the particle's circle | r = \dfrac{m\, v}{e\, B} | m
q | charge of the particle with its sign | | A\,s | for negative q the force points the opposite way
t_0 | orbital period of the particle | t_0 = \frac{2\pi m}{q B} | s | does not depend on the speed
F_{\mathrm{s}} | total force on all the sections of wire | F_\mathrm{s} = N\, I\, l\, B | N
N | number of sections of wire (turns of the coil) | | –
M | torque on the coil | M = N I S B \sin\alpha | N\,m
S | area of the coil | S = a\, b | m^2
a, b | sides of the coil | | m
E | electric field strength | | V/m
U | accelerating voltage | | V
:::
