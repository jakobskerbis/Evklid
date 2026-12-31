---
izvirnik: e92a7eb12c09
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

“Bzzzz.” A strong wind blows as you walk past a pasture, and the taut fence wire starts to hum. Your classmate Matic gives his explanation: “The wire can oscillate at any frequency, depending on the wind. The waves just run along it towards the posts and get lost there.”

Both claims are wrong. The waves are reflected at the posts and come back. The reflected and incident waves together form a **standing wave**, which is possible only at certain definite frequencies. The wind merely picks one of them. By the same rule, power lines hum, guitar strings sing and the water in a long lake sways. At the end of the lesson you will be able to correct Matic with numbers.

## Razlaga

You already know waves: $c = \lambda\nu$, interference, transverse and longitudinal waves. Now we send a wave to the end of a rope.

**1. Reflection at the end of a rope.** Let us send a single crest along a rope. When it reaches the end, it is reflected. How depends on the end:

- **fixed end** (the rope is tied to a wall): the crest returns as a **trough**. The rope pulls the wall upwards, and by Newton's third law the wall pulls the rope downwards. We say that the phase is reversed.
- **free end** (the rope ends in a ring that slides along a rod): the crest returns as a **crest**. Nothing holds it back, so it rises even higher, and then the rope pulls it back down and sends a crest back, without reversal.

:::risba skica
opis: Top, fixed end: a crest travels towards the wall on the right and after reflection returns to the left as a trough. Bottom, free end, the rope ends in a ring on a vertical rod: the crest returns to the left as a crest.
območje: 0; 0 .. 10; 7
enota: 30
napis: 0; 6,8 | fixed end | desno
pravokotnik: 9; 3,8 .. 9,5; 6,2 | siva polno
črta: 0; 5 -> 1,5; 5 -> 2,5; 6 -> 3,5; 5 -> 5,5; 5 -> 6,5; 4 -> 7,5; 5 -> 9; 5 | modra
puščica: 1,5; 6,3 -> 3,5; 6,3 | before | nad
puščica: 7,5; 3,6 -> 5,5; 3,6 | after | pod
napis: 0; 0,3 | free end | desno
črta: 9,2; 0,3 -> 9,2; 2,9 | siva debelo
krog: 9,2; 1,5 | 0,2 | modra
črta: 0; 1,5 -> 1,5; 1,5 -> 2,5; 2,5 -> 3,5; 1,5 -> 5,5; 1,5 -> 6,5; 2,5 -> 7,5; 1,5 -> 9; 1,5 | modra
puščica: 1,5; 2,8 -> 3,5; 2,8 | before | nad
puščica: 7,5; 2,8 -> 5,5; 2,8 | after | nad
podnapis: At a fixed end a crest returns as a trough, at a free end as a crest.
:::

**Preizkus:** waves on a lake hit a vertical rocky shore. Is this more like a fixed end or a free end? *(A free one: the surface at the wall can rise and fall freely, so a crest returns as a crest.)*

**2. Successive pictures of a travelling wave.** A photograph of a wave is a “snapshot” of its shape at one moment. A single picture does not show you which way a particular particle is moving at that moment. A second picture a little later helps: you shift the whole shape in the direction of propagation by $\Delta x = c\,\Delta t$ and see whether the particle at the same place is now higher or lower.

The rule that follows from this: a **particle ahead of a crest** (on the side the wave is travelling towards) is rising, a particle behind a crest is falling, and a particle at a crest or in a trough is momentarily at rest.

**Preizkus:** a wave travels to the left, and a particle is to the right of a crest. Is it rising or falling? *(Falling: the crest has already passed it.)*

**3. Standing wave.** Let a wave travel along the rope towards the fixed end all the time, and the reflected wave back. They have the same frequency and amplitude but travel in opposite directions. As in interference, their displacements add up. The result is a shape that does not travel anywhere:

- **nodes**: points that do not oscillate at all; two neighbouring nodes are $\frac{\lambda}{2}$ apart;
- **antinodes**: points midway between two nodes, which oscillate with the greatest amplitude;
- all the particles between two nodes oscillate together in the same direction, in the neighbouring section in the opposite direction;
- energy does not flow along the rope but stays trapped between the nodes.

Successive pictures of a standing wave show that the shape only “inflates” and “flattens”:

:::risba graf
opis: Successive pictures of a standing wave on a string 2 m long with a wavelength of 2 m. At t = 0 the string has a crest at 0.5 m and a trough at 1.5 m. After an eighth of the period both displacements are smaller, after a quarter the string is straight, after half the shape is inverted. The nodes are at 0 m, 1 m and 2 m.
x: 0 .. 2 | 0,5 | x [m]
y: -1,3 .. 1,3 | 0,5 | y
f: sin(pi*x) | modra
f: 0,71*sin(pi*x) | siva črtkano
f: -0,71*sin(pi*x) | siva črtkano
f: -sin(pi*x) | oranžna
točka: 0; 0 | V | nad
točka: 1; 0 | V | nad desno
točka: 2; 0 | V | nad levo
napis: 0,5; 1,15 | t = 0 | sredina
napis: 1,5; 1,15 | t = t_0/2 | sredina
podnapis: Solid blue: t = 0; dashed: t = t₀/8 and 3t₀/8; solid orange: t = t₀/2. At t = t₀/4 the string is straight.
:::

In time $\frac{t_0}{4}$ the string goes from its greatest displacement to the straight position, and in time $\frac{t_0}{2}$ to the inverted shape. The nodes are in the same place all the time.

**Preizkus:** the wavelength is $60\,\mathrm{cm}$. How far apart are two neighbouring nodes? *($30\,\mathrm{cm}$.)*

:::premisli
Why is there always a node at a fixed end and an antinode at a free end?
---
A fixed end cannot move, so there is no oscillation there: a node. At a free end, the incident and reflected waves meet without a phase reversal and their displacements add up to the greatest displacement: an antinode.
:::

**4. Natural oscillations of a string.** A string is fixed at both ends, so there must be a node at each end. This is possible only if the length of the string $L$ holds a whole number of half-wavelengths:

$$L = n\,\frac{\lambda}{2}$$

From $\nu = \frac{c}{\lambda}$ we get the frequencies at which the string can oscillate as a standing wave, its **natural frequencies**:

$$\nu_n = \frac{n\,c}{2L}$$

| $n$ | $\lambda_n$ | $\nu_n$ | nodes |
|---|---|---|---|
| 1 | $2L$ | $\nu_1$ | 2 |
| 2 | $L$ | $2\nu_1$ | 3 |
| 3 | $\frac{2L}{3}$ | $3\nu_1$ | 4 |

At $n = 1$ we have the **fundamental oscillation** (one antinode), and the higher ones (called **higher harmonics**) are multiples of $\nu_1$. The ends are also counted as nodes. A string is therefore an oscillator with many natural frequencies. If we drive it at any of them, resonance occurs, as in damped and forced oscillation. In the simulation below (“Standing wave on a string”) move the slider *harmonic n* from 1 to 3 and watch: each time there is one more node, and the frequency increases by $\nu_1$.

**Preizkus:** you shorten a string to half its length while the wave speed stays the same. What happens to $\nu_1$? *(It doubles.)*

**5. Wave speed and the tension of a string.** The speed of waves on a string depends on the force $F$ with which it is stretched and on its mass per unit length $\mu = \frac{m}{l}$:

$$c = \sqrt{\frac{F}{\mu}}$$

In the Matura formula sheet the same equation is written with the mass $m$ of a piece of string of length $l$:

$$c = \sqrt{\frac{F\,l}{m}}$$

A more tightly stretched string pulls the particles back faster, so $c$ is greater. A heavier string responds more slowly. This is why a guitarist raises a note by tightening the string, and why thick strings give low notes.

:::premisli
How many times must you increase the force in a string for its fundamental frequency to double?
---
Four times. $\nu_1 = \frac{c}{2L}$ is proportional to $c$, and that is proportional to $\sqrt{F}$. For twice the $c$ you need a force $2^2 = 4$ times larger.
:::

**Preizkus:** the force in a string increases by $21\,\%$. By how much does the note rise? *(By $10\,\%$, because $\sqrt{1.21} = 1.1$.)*

**6. Refraction of waves.** When a wave passes into a region with a different speed, its direction changes. We measure the angles from the **normal** to the boundary; $\alpha$ is the angle of incidence, $\beta$ the angle of refraction:

$$\frac{\sin \alpha}{\sin \beta} = \frac{c_1}{c_2}$$

At sea, waves are slower in shallow water, so they turn towards the normal and reach the beach almost parallel to the shore. Something similar happens with sound: on a calm evening the air near the ground is colder than higher up. Sound is slower in cold air, so it bends back towards the ground and can be heard far away.

## Rešeni primeri

### Example 1: a duck on the waves

Waves on a lake travel to the right at a speed of $2.5\,\mathrm{m/s}$. The picture shows the surface at a certain moment (solid line). Which way is the duck at point A moving at this moment, which way the buoy B and which way the leaf C? What is the displacement of each of them a quarter of a period later?

:::risba graf
opis: A snapshot of a wave on a lake: wavelength 4 m, amplitude 0.3 m, the wave travels to the right. The crests are at 1 m and 5 m, the troughs at 3 m and 7 m. Point A is at 2 m at the undisturbed level, B at 5 m on a crest, C at 4 m at the undisturbed level. The dashed line is the shape a quarter of a period later, shifted 1 m to the right.
x: 0 .. 8 | 1 | x [m]
y: -0,4 .. 0,5 | 0,2 | y [m]
f: 0,3*sin(pi*x/2) | modra
f: 0,3*sin(pi*(x-1)/2) | oranžna črtkano
točka: 2; 0 | A | pod levo
točka: 5; 0,3 | B | nad
točka: 4; 0 | C | pod
puščica: 6; 0,45 -> 7,5; 0,45 | c | nad
:::

**Podatki:** $c = 2.5\,\mathrm{m/s}$, from the graph $\lambda = 4.0\,\mathrm{m}$ and amplitude $0.3\,\mathrm{m}$, the wave travels to the right
**Iščemo:** the direction of the velocity of A, B and C and their displacements after $\frac{t_0}{4}$

:::formula
$t_0 = \frac{\lambda}{c}$, shift of the shape $\Delta x = c\,\Delta t$
:::

**Rešitev:**

1. Period: $t_0 = \frac{4.0\,\mathrm{m}}{2.5\,\mathrm{m/s}} = 1.6\,\mathrm{s}$; a quarter of it is $0.4\,\mathrm{s}$.
2. In this time the shape shifts by $\Delta x = 2.5\,\mathrm{m/s} \cdot 0.4\,\mathrm{s} = 1.0\,\mathrm{m}$, that is $\frac{\lambda}{4}$ (dashed line).
3. The crest at $1\,\mathrm{m}$ is to the left of A, so A is ahead of the crest and is rising; on the dashed line there is a crest at $x = 2\,\mathrm{m}$, displacement $+0.3\,\mathrm{m}$.
4. B is at a crest, so it is momentarily at rest; $0.4\,\mathrm{s}$ later it is at the equilibrium position and falling.
5. The crest at $5\,\mathrm{m}$ is to the right of C, so C is behind the crest and is falling; $0.4\,\mathrm{s}$ later it is in a trough, displacement $-0.3\,\mathrm{m}$.
6. Answer: A is rising, B is at rest, C is falling; after $0.4\,\mathrm{s}$ the displacements are $+0.3\,\mathrm{m}$, $0$ and $-0.3\,\mathrm{m}$.

### Example 2: the steel cable of a weather tower

The tower of a weather station is held by a taut steel cable $12\,\mathrm{m}$ long with a mass of $2.4\,\mathrm{kg}$ and a force of $2000\,\mathrm{N}$ in it. The wind drives it into its third natural oscillation ($n = 3$). What are the wave speed, the fundamental frequency and the frequency of this oscillation? Where are the nodes, and how long does the cable take to go from its greatest displacement to the straight position?

**Podatki:** $l = L = 12\,\mathrm{m}$, $m = 2.4\,\mathrm{kg}$, $F = 2000\,\mathrm{N}$, $n = 3$
**Iščemo:** $c$, $\nu_1$, $\nu_3$, the positions of the nodes, the time $\frac{t_0}{4}$

:::formula
$c = \sqrt{\frac{F\,l}{m}}$, $\nu_n = \frac{n\,c}{2L}$
:::

**Rešitev:**

1. Speed; the mass and the length refer to the same piece, so we may use the whole cable:

   $$c = \sqrt{\frac{2000\,\mathrm{N} \cdot 12\,\mathrm{m}}{2.4\,\mathrm{kg}}}$$

   so $c = \sqrt{10\,000}\,\mathrm{m/s} = 100\,\mathrm{m/s}$.
2. Fundamental frequency: $\nu_1 = \frac{100\,\mathrm{m/s}}{2 \cdot 12\,\mathrm{m}} \approx 4.17\,\mathrm{Hz}$.
3. Third natural oscillation: $\nu_3 = 3\nu_1 = 12.5\,\mathrm{Hz}$.
4. Wavelength: $\lambda_3 = \frac{2 \cdot 12\,\mathrm{m}}{3} = 8\,\mathrm{m}$, so the nodes are $4\,\mathrm{m}$ apart: at $0$, $4$, $8$ and $12\,\mathrm{m}$. The antinodes are at $2$, $6$ and $10\,\mathrm{m}$.
5. Period $t_0 = \frac{1}{12.5\,\mathrm{Hz}} = 0.08\,\mathrm{s}$; a quarter of it is $0.02\,\mathrm{s}$.
6. Answer: $c = 100\,\mathrm{m/s}$, $\nu_1 \approx 4.2\,\mathrm{Hz}$, $\nu_3 = 12.5\,\mathrm{Hz}$; four nodes, from the extreme to the straight position in $0.02\,\mathrm{s}$.

### Example 3: a wire in the wind

A wire between two poles is $30\,\mathrm{m}$ long and has a mass of $1.2\,\mathrm{kg}$ per metre. In a strong wind we notice a standing wave with three antinodes on it, oscillating at a frequency of $2.0\,\mathrm{Hz}$. What is the force with which the wire is stretched?

**Podatki:** $L = 30\,\mathrm{m}$, $\mu = 1.2\,\mathrm{kg/m}$, three antinodes, $\nu = 2.0\,\mathrm{Hz}$
**Iščemo:** the force $F$

:::formula
$L = n\,\frac{\lambda}{2}$, $c = \lambda\nu$, $c = \sqrt{\frac{F}{\mu}}$
:::

**Rešitev:**

1. Three antinodes mean $n = 3$ (there are three half-wavelengths between four nodes).
2. $\lambda = \frac{2L}{n} = \frac{2 \cdot 30\,\mathrm{m}}{3} = 20\,\mathrm{m}$.
3. $c = \lambda\nu$, so $c = 20\,\mathrm{m} \cdot 2.0\,\mathrm{Hz} = 40\,\mathrm{m/s}$.
4. Express the force from the equation for the speed on a string and calculate it yourself, then check:

:::premisli
What is the force in the wire?
---
We square: $F = \mu c^2$. We substitute: $F = 1.2\,\mathrm{kg/m} \cdot (40\,\mathrm{m/s})^2$, so $F = 1920\,\mathrm{N} \approx 1.9\,\mathrm{kN}$.
:::

## Pogoste napake

- **“At a fixed end a wave is reflected just as it arrived.”** This is true only at a free end. The wall pulls the rope the opposite way, so a crest returns as a trough.
- **“The distance between neighbouring nodes is $\lambda$.”** One wavelength contains two sections that oscillate in opposite directions. The nodes are $\frac{\lambda}{2}$ apart, so $L = n\frac{\lambda}{2}$, not $L = n\lambda$.
- **“A particle at a crest has the greatest speed and moves in the direction of the wave.”** A particle at a crest is momentarily at rest. The particles move only up and down; you find the direction by shifting the picture in the direction of propagation.
- **“Twice the force gives a note twice as high.”** The frequency goes with $\sqrt{F}$. Twice the force raises the note only by a factor of $\sqrt{2} \approx 1.41$.
- **Grams and the wrong length in $c = \sqrt{F\,l/m}$.** The mass must be in kilograms and belong to the same piece of string as the length $l$. A mass in grams gives a speed $\sqrt{1000} \approx 32$ times too small.

## Povzetek

- **Reflection**: at a fixed end a crest returns as a trough, at a free end as a crest.
- **Direction of motion of a particle** in a travelling wave: shift the picture in the direction of propagation; a particle ahead of a crest rises, one behind a crest falls.
- A **standing wave** is formed from two identical waves travelling in opposite directions. **Nodes** do not oscillate, **antinodes** oscillate most strongly; two neighbouring nodes are $\frac{\lambda}{2}$ apart.
- **Natural oscillations of a string** fixed at both ends:
$$\nu_n = \frac{n\,c}{2L}$$
- **Speed on a string**:
$$c = \sqrt{\frac{F\,l}{m}} = \sqrt{\frac{F}{\mu}}$$
- **Refraction**: $\frac{\sin\alpha}{\sin\beta} = \frac{c_1}{c_2}$; waves in shallow water turn towards the shore.

## Drugače: Na sliki

A string with $n = 3$ is like three swings in a row, swinging alternately: the middle one goes down when the outer two go up. The places where the sections meet are nodes and do not move.

:::risba graf
opis: A string 3 m long in its third natural oscillation. The envelope has three antinodes at 0.5 m, 1.5 m and 2.5 m and four nodes at 0, 1, 2 and 3 m. The solid line shows the instantaneous shape: the outer sections are up, the middle one down.
x: 0 .. 3 | 0,5 | x [m]
y: -1,3 .. 1,3 | 0,5 | y
f: sin(pi*x) | siva črtkano
f: -sin(pi*x) | siva črtkano
f: 0,8*sin(pi*x) | modra
točka: 0; 0 | V | nad desno
točka: 1; 0 | V | nad
točka: 2; 0 | V | nad
točka: 3; 0 | V | nad levo
napis: 1,5; 1,15 | H | sredina
:::

The dashed envelopes are the “limits” that each particle reaches. The distance from the axis to the envelope is the amplitude of the particle: zero at the nodes, greatest at the antinodes.

## Drugače: Bolj natančno

Why are only some frequencies allowed? A wave goes from one end to the other and back, a path of $2L$, and is reflected twice with a phase reversal, which cancels out. If after this path it matches itself, that is, if $2L = n\lambda$, the reflections add up and the oscillation grows stronger. At other frequencies the reflections cancel each other out. The condition $2L = n\lambda$ is the same as $L = n\frac{\lambda}{2}$.

If one end is free (a pipe open at one end, or a ring on a rod), there is an antinode there and a node at the fixed end. The length then holds an odd number of quarter-wavelengths, $L = (2n-1)\frac{\lambda}{4}$, and the even harmonic frequencies are missing. You will meet this in the lesson on sound.

## Preveri se

? Which statement about a standing wave on a string is correct?
- Energy travels from one end of the string to the other.
~ In a standing wave, the energy stays trapped between the nodes. Each of the two component waves does carry it, but in opposite directions, so the transfers cancel out.
+ Two neighbouring nodes are half a wavelength apart.
- All the particles of the string oscillate with the same amplitude.
~ This is the case in a travelling wave. In a standing wave, the amplitude is zero at the nodes and greatest at the antinodes.
> Between two nodes there is a section that oscillates in one direction, while the neighbouring one oscillates in the opposite direction; the two sections together are $\lambda$.

? A string is $0.80\,\mathrm{m}$ long, and the wave speed on it is $320\,\mathrm{m/s}$. What is the frequency of its second natural oscillation ($n = 2$)?
= 400 Hz | 1
~ 200 | This is the fundamental frequency $\nu_1$. The second natural oscillation has $\nu_2 = 2\nu_1$.
~ 800 | You took $\lambda = \frac{L}{2}$. At $n = 2$ we have $\lambda = L = 0.80\,\mathrm{m}$.
> $\nu_2 = \frac{2 \cdot 320\,\mathrm{m/s}}{2 \cdot 0.80\,\mathrm{m}} = 400\,\mathrm{Hz}$.

? Ana calculated the wave speed on a string with a force of $50\,\mathrm{N}$, a length of $0.5\,\mathrm{m}$ and a mass of $2\,\mathrm{g}$: $c = \sqrt{\frac{F\,l}{m}} = \sqrt{\frac{50 \cdot 0.5}{2}} \approx 3.5\,\mathrm{m/s}$. Where is the mistake?
- The formula is wrong, the correct one is $c = \sqrt{\frac{F\,m}{l}}$.
~ The formula is right: more mass per length means a slower wave, so $m$ is in the denominator.
+ She entered the mass in grams; in kilograms it is $0.002\,\mathrm{kg}$ and $c \approx 112\,\mathrm{m/s}$.
- There is no mistake, $3.5\,\mathrm{m/s}$ is a usual speed on a string.
~ On taut strings, speeds range from tens to hundreds of metres per second. $3.5\,\mathrm{m/s}$ is the speed of an easy run.
> $c = \sqrt{\frac{50\,\mathrm{N} \cdot 0.5\,\mathrm{m}}{0.002\,\mathrm{kg}}} = \sqrt{12\,500}\,\mathrm{m/s} \approx 112\,\mathrm{m/s}$.

? Strings A and B are equally long and oscillate at the same frequency, as the picture shows. How do the wave speeds on them compare?
:::risba graf
opis: Two equally long strings with standing waves. String A at the top has two antinodes and three nodes, string B at the bottom three antinodes and four nodes.
x: 0 .. 3 | 0,5 | x
y: -2,6 .. 2,8 | 1 | y
oznake: ne
f: 1,4 + 0,8*sin(2*pi*x/3) | modra
f: 1,4 - 0,8*sin(2*pi*x/3) | modra črtkano
f: -1,4 + 0,8*sin(pi*x) | oranžna
f: -1,4 - 0,8*sin(pi*x) | oranžna črtkano
napis: 0; 2,5 | A | desno
napis: 0; -0,3 | B | desno
:::
- The speeds are equal because the frequency is the same.
~ The frequency is the same, but the wavelength is not. The speed is $c = \lambda\nu$.
- On B the speed is $1.5$ times greater because it has more antinodes.
~ More antinodes on the same length mean a shorter wavelength, so a lower speed.
+ On A the speed is $1.5$ times greater.
> A: $\lambda_A = L$; B: $\lambda_B = \frac{2L}{3}$. With the same $\nu$ we have $\frac{c_A}{c_B} = \frac{\lambda_A}{\lambda_B} = 1.5$.

? Sea waves in deep water travel at a speed of $6.0\,\mathrm{m/s}$ and arrive at an angle of $40^\circ$ to the normal to the edge of the shallows. In the shallows the speed is $3.0\,\mathrm{m/s}$. What is the angle of refraction in degrees?
= 18.7 ° | 0.3
~ 20 | You divided the angle instead of the sine. The law of refraction holds for $\sin\alpha$ and $\sin\beta$.
~ 80 | You multiplied the angle by the inverted ratio of the speeds. In slower water a wave turns *towards* the normal, so the angle decreases.
> $\sin\beta = \sin 40^\circ \cdot \frac{3.0}{6.0} \approx 0.321$, $\beta \approx 18.7^\circ$. The waves turn towards the shore.

:::simboli
\lambda | wavelength | \lambda = \frac{c}{\nu} | m
\lambda_n | wavelength of the $n$-th natural oscillation | \lambda_n = \frac{2L}{n} | m
\nu | frequency | | Hz
\nu_n | $n$-th natural frequency of the string | \nu_n = \frac{n\,c}{2L} | Hz
\nu_1 | fundamental frequency | \nu_1 = \frac{c}{2L} | Hz
n | number of the natural oscillation (number of antinodes) | | – | $1, 2, 3, \dots$
c | wave speed | c = \sqrt{\frac{F}{\mu}} | m/s
L | length of the string between its fixed ends | | m
F | force with which the string is stretched | F = \mu c^2 | N
\mu | mass per unit length | \mu = \frac{m}{l} | kg/m
m | mass of a piece of string | | kg
l | length of the piece of string with mass $m$ | | m
t_0 | period | t_0 = \frac{1}{\nu} | s
\Delta x | shift of the shape of the wave | \Delta x = c\,\Delta t | m
\Delta t | time between the pictures | | s
\alpha | angle of incidence | | ° | measured from the normal
\beta | angle of refraction | | ° | measured from the normal
c_1 | speed in the first medium | | m/s
c_2 | speed in the second medium | | m/s
:::

<<RACUN
vrednost: 4.0/2.5 | 1.6
vrednost: 2.5*0.4 | 1
vrednost: sqrt(2000*12/2.4) | 100
vrednost: 100/(2*12) | 4.17
vrednost: 3*100/(2*12) | 12.5
vrednost: 2*12/3 | 8
vrednost: 1/12.5/4 | 0.02
vrednost: 2*30/3 | 20
vrednost: 20*2.0 | 40
vrednost: 1.2*40^2 | 1920
vrednost: 2*320/(2*0.80) | 400
vrednost: sqrt(50*0.5/0.002) | 111.8
vrednost: asin(sin(40*pi/180)*3/6)*180/pi | 18.75
vrednost: sqrt(1.21) | 1.1
>>
