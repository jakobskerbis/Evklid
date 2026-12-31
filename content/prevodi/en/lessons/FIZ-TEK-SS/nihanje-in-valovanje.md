---
izvirnik: f20521d3928c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The label on the back of a microwave oven says $2450\,\mathrm{MHz}$. Take out the turntable, put a bar of chocolate inside and switch the oven on for about $20\,\mathrm{s}$. The chocolate does not soften equally everywhere but in spots that are approximately $6\,\mathrm{cm}$ apart.

From these two numbers, one from the label and one from a ruler, you can calculate the speed of light. You need only three ideas: what an oscillation is, how an oscillation travels as a wave, and why a wave in a closed box settles into a stationary pattern.

In competitions, problems with pendulums, springs and strings are a regular feature. You solve most of them with two formulas for the period, the relation between speed, wavelength and frequency, and one condition for a standing wave. The trick is almost always to recognise what is oscillating and what brings it back to equilibrium.

## Razlaga

**1. Oscillation, period, frequency.** A ladle hanging on a hook, once pushed, swings to and fro about its **equilibrium position**, where it would otherwise be at rest. One **oscillation** is the path from one extreme position to the other and back. The time of one oscillation is the **period** $t_0$. The **frequency** $\nu$ tells you how many oscillations happen in one second:

$$\nu = \frac{1}{t_0}$$

The unit of frequency is the hertz, $1\,\mathrm{Hz} = 1\,\mathrm{s^{-1}}$. The largest displacement from the equilibrium position is the **amplitude** $A$.

*Preizkus:* a metronome on a kitchen shelf makes $50$ oscillations in $40\,\mathrm{s}$. The period is $0.8\,\mathrm{s}$, the frequency $1.25\,\mathrm{Hz}$.

**2. The force that brings it back.** You displace a load on a spring by $x$. The spring pulls it back with a force

$$F = -k x$$

Here $k$ is the **spring constant** in $\mathrm{N/m}$: how many newtons you need for an extension of $1\,\mathrm{m}$. The minus says that the force points towards the equilibrium position. When the restoring force is proportional to the displacement, the oscillation is **harmonic**. That is why the period does not depend on the amplitude: twice the displacement gives twice the force, and the load covers twice the distance in the same time.

*Preizkus:* you displace a spring with $k = 200\,\mathrm{N/m}$ by $3\,\mathrm{cm}$. It pulls with a force of $6\,\mathrm{N}$ towards the equilibrium position.

**3. Oscillation is the shadow of circular motion.** A small ball moves uniformly in a circle of radius $A$. Its shadow on a wall moves to and fro along a line segment of length $2A$, exactly like a load on a spring. The angle described by the ball in one revolution is $2\pi$, so we introduce the **angular frequency**

$$\omega = \frac{2\pi}{t_0}$$

From the lesson on circular motion you know that the acceleration of the ball is $\frac{4\pi^2 A}{t_0^2}$, which is exactly $\omega^2 A$, and that it points towards the centre. The acceleration of the shadow is the projection of this acceleration onto the horizontal axis. The displacement of the shadow $x$ is the projection of the radius $A$, so the acceleration shrinks in the same ratio: $a = -\omega^2 x$, with a minus because it points towards the centre. Newton's law for the load gives $a = \frac{F}{m} = -\frac{k}{m}x$. The two relations agree if $\omega^2 = \frac{k}{m}$. From this:

$$t_0 = 2\pi\sqrt{\frac{m}{k}}$$

From circular motion you also get, with no extra work, the maximum speed $v_0 = \omega A$ (this is the speed of the ball, $\frac{2\pi A}{t_0}$; the shadow reaches it at the equilibrium position) and the maximum acceleration $a_0 = \omega^2 A$ (at an extreme position).

*Preizkus:* a load of $0.20\,\mathrm{kg}$ on a spring with $k = 20\,\mathrm{N/m}$ oscillates with a period of approximately $0.63\,\mathrm{s}$.

:::premisli
On the same spring you hang a load four times as heavy and displace it twice as far as before. By what factor does the period change?
---
It doubles. The mass is under the square root: $\sqrt{4} = 2$. The amplitude does not affect it, because a larger displacement also means a larger restoring force.
:::

**4. The pendulum.** A small bob hangs on a string of length $l$. When you displace it by an angle $\varphi$, the component of its weight $mg\sin\varphi$ pulls it along its path. At small angles (up to approximately $10°$), $\sin\varphi \approx \frac{x}{l}$, where $x$ is the displacement along the arc. The restoring force is then $-\frac{mg}{l}x$: the pendulum behaves like a spring with $k = \frac{mg}{l}$. When you put this into the formula for the spring, the mass cancels:

$$t_0 = 2\pi\sqrt{\frac{l}{g}}$$

*Preizkus:* you shorten a pendulum to a quarter of its length. The period halves.

| | spring | pendulum |
|---|---|---|
| force | $-kx$ | $-\frac{mg}{l}x$ |
| $t_0$ | $2\pi\sqrt{m/k}$ | $2\pi\sqrt{l/g}$ |
| effect of mass | yes | no |

**5. Waves.** When you dip a spoon up and down at the surface of a soup, the disturbance spreads across the pot. The particles of soup do not travel to the edge but only oscillate on the spot; it is the shape that travels, and energy with it. This is a **wave**. The **wavelength** $\lambda$ is the distance between neighbouring crests. In one period the wave moves by exactly $\lambda$, so the **wave speed** is

$$c = \lambda \nu$$

In a **transverse** wave the particles oscillate perpendicular to the direction of travel (a rope, a string), in a **longitudinal** wave along the direction of travel (sound in air).

*Preizkus:* waves on soup have $\nu = 8\,\mathrm{Hz}$ and $\lambda = 3\,\mathrm{cm}$. They travel at a speed of $24\,\mathrm{cm/s}$.

**6. Standing waves.** A wave that reaches the fixed end of a string is reflected and returns. Two identical waves then travel along the string in opposite directions. Their sum does not travel: some points of the string are at rest all the time, these are the **nodes**; between them are the **antinodes**, where the string oscillates the most. Neighbouring nodes are $\frac{\lambda}{2}$ apart, and so are neighbouring antinodes.

:::risba graf
opis: A string 1.2 m long, fixed at both ends, oscillates in its third normal mode. The horizontal axis is the position from 0 to 1.2 m, the vertical axis is the displacement. The solid and dashed curves are the extreme positions of the string. The nodes are at 0, 0.4, 0.8 and 1.2 m. The arrow from 0 to 0.4 m marks half a wavelength, the arrow from 0 to 0.8 m the wavelength of 0.8 m.
x: 0 .. 1,2 | 0,2 | x [m]
y: -1,8 .. 1,8 | 1 | displacement
oznake: ne
f: sin(pi*x/0.4) | modra
f: -sin(pi*x/0.4) | modra črtkano
točka: 0; 0 | node | pod
točka: 0,4; 0 | node | pod
točka: 0,8; 0 | node | pod
točka: 1,2; 0 | node | pod
puščica: 0; 1,25 -> 0,4; 1,25 | λ/2 | nad | oranžna
puščica: 0; -1,45 -> 0,8; -1,45 | λ = 0,8 m | pod | oranžna
podnapis: The third normal mode of a string: four nodes, three antinodes
:::

A string fixed at both ends has nodes at its ends. So its length $L$ must hold a whole number of half-wavelengths: $L = n\frac{\lambda}{2}$, where $n = 1, 2, 3, \ldots$ From this follow the wavelength and frequency of the $n$-th **normal mode**:

$$\lambda_n = \frac{2L}{n}$$

$$\nu_n = \frac{n c}{2L}$$

For $n = 1$ this is the **fundamental mode** (the fundamental tone); the higher ones are its multiples.

In the simulation below, “Standing wave on a string”, set the harmonic $n = 3$, then vary the length of the string. Observe that there are always four nodes, the wavelength is always $\frac{2}{3}$ of the length of the string, and the frequency rises as you shorten the string. (The simulation writes the frequency as $f$, we write it as $\nu$.)

*Preizkus:* the second normal mode has three nodes, one of them exactly at the middle of the string.

:::premisli
A guitarist tightens a string, so waves travel along it faster. What happens to the wavelength of the fundamental mode, and what to the frequency?
---
The wavelength stays $2L$, because it is determined only by the fixed ends. Because $c$ is larger, $\nu_1 = \frac{c}{2L}$ is larger: the tone is higher.
:::

In a microwave oven a standing wave also forms, between the metal walls. At the antinodes the electric field oscillates strongly and heats the food, at the nodes hardly at all. That is why the plate rotates; without it, chocolate melts in spots that are $\frac{\lambda}{2}$ apart.

## Rešeni primeri

### Example 1 (easier): a hanging balance in the pantry

When you hang a bag of flour with a mass of $1.0\,\mathrm{kg}$ on a kitchen spring balance, the spring stretches by $2.5\,\mathrm{cm}$. You pull the bag down a little and let go. What is the period?

**Podatki:** $m = 1.0\,\mathrm{kg}$, $\Delta x = 2.5\,\mathrm{cm} = 0.025\,\mathrm{m}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the period $t_0$

:::formula
$k = \dfrac{mg}{\Delta x}$, $t_0 = 2\pi\sqrt{\dfrac{m}{k}}$
:::

**Rešitev:**

1. In equilibrium the spring supports the weight, so $k\,\Delta x = mg$: $k = \dfrac{1.0 \cdot 9.81}{0.025}\,\mathrm{N/m} = 392.4\,\mathrm{N/m}$.
2. $t_0 = 2\pi\sqrt{\dfrac{1.0}{392.4}}\,\mathrm{s} \approx 0.317\,\mathrm{s}$.
3. A shortcut for competitions: because $\frac{m}{k} = \frac{\Delta x}{g}$, we have $t_0 = 2\pi\sqrt{\frac{\Delta x}{g}}$. You do not need the mass at all, only the extension at equilibrium.
4. Answer: the bag oscillates with a period of approximately $0.32\,\mathrm{s}$, that is, about three oscillations per second.

### Example 2: the speed of light from chocolate

A microwave oven works at a frequency of $2450\,\mathrm{MHz}$. The distance between neighbouring melted spots on the chocolate is $6.1\,\mathrm{cm}$. What is the speed of microwaves?

**Podatki:** $\nu = 2450\,\mathrm{MHz} = 2.45 \cdot 10^9\,\mathrm{Hz}$, $d = 6.1\,\mathrm{cm} = 0.061\,\mathrm{m}$
**Iščemo:** the wave speed $c$

:::formula
$\lambda = 2d$, $c = \lambda \nu$
:::

**Rešitev:**

1. The spots are at the antinodes of the standing wave, and neighbouring antinodes are $\frac{\lambda}{2}$ apart. So $\lambda = 2 \cdot 0.061\,\mathrm{m} = 0.122\,\mathrm{m}$.
2. $c = 0.122\,\mathrm{m} \cdot 2.45 \cdot 10^9\,\mathrm{Hz} \approx 2.99 \cdot 10^8\,\mathrm{m/s}$.
3. Answer: microwaves travel at approximately $3.0 \cdot 10^8\,\mathrm{m/s}$, which is the speed of light; microwaves are electromagnetic waves, like light.

### Example 3 (harder): where to press the string

An open guitar string is $0.65\,\mathrm{m}$ long and in its fundamental mode sounds at a frequency of $110\,\mathrm{Hz}$. Where must you press it against the fingerboard for the fundamental tone to be $165\,\mathrm{Hz}$? What is the frequency of the third normal mode of the open string, and how many nodes does it have?

**Podatki:** $L = 0.65\,\mathrm{m}$, $\nu_1 = 110\,\mathrm{Hz}$, desired frequency $\nu' = 165\,\mathrm{Hz}$, $n = 3$
**Iščemo:** the oscillating length $L'$, the place to press, $\nu_3$ and the number of nodes

:::formula
$\nu_n = \dfrac{n c}{2L}$; for the fundamental mode $c = 2L\nu_1$
:::

**Rešitev:**

1. The wave speed is determined by the tension of the string, which does not change when you press it: $c = 2 \cdot 0.65 \cdot 110\,\mathrm{m/s} = 143\,\mathrm{m/s}$.
2. When the string is pressed, only the part $L'$ oscillates: $L' = \dfrac{c}{2\nu'} = \dfrac{143}{2 \cdot 165}\,\mathrm{m} \approx 0.433\,\mathrm{m}$.
3. You must press it $0.65\,\mathrm{m} - 0.433\,\mathrm{m} = 0.217\,\mathrm{m}$ from the upper end of the string, that is, at a third of its length.
4. The third normal mode: $\nu_3 = 3\nu_1 = 330\,\mathrm{Hz}$. The string holds three half-wavelengths, so it has $3 + 1 = 4$ nodes, including the ends.
5. Answer: you press the string $21.7\,\mathrm{cm}$ from the upper end; the third normal mode has $330\,\mathrm{Hz}$ and $4$ nodes.

A twist worth noticing: the frequency is inversely proportional to the length, so the ratio $\frac{165}{110} = \frac{3}{2}$ immediately tells you that $L' = \frac{2}{3}L$.

### Example 4: now you – a kitchen clock in the summer heat

A wall clock in the kitchen has a pendulum with a period of exactly $2.00\,\mathrm{s}$. In summer the rod of the pendulum lengthens by $1.0\,\mathrm{mm}$. How many seconds does the clock lose in one day?

**Podatki:** $t_0 = 2.00\,\mathrm{s}$, $\Delta l = 1.0\,\mathrm{mm} = 0.0010\,\mathrm{m}$, $g = 9.81\,\mathrm{m/s^2}$, one day $= 86\,400\,\mathrm{s}$
**Iščemo:** the time the clock loses per day

:::formula
$l = \dfrac{g t_0^2}{4\pi^2}$; for a small change: the relative change in $t_0$ is half the relative change in $l$
:::

**Rešitev:**

1. Length of the pendulum: $l = \dfrac{9.81 \cdot 2.00^2}{4\pi^2}\,\mathrm{m} \approx 0.994\,\mathrm{m}$.
2. Relative extension: $\dfrac{\Delta l}{l} = \dfrac{0.0010}{0.994} \approx 1.0 \cdot 10^{-3}$. Because $t_0$ is proportional to $\sqrt{l}$, the period lengthens by half this fraction (check: $\sqrt{1.001} \approx 1.0005$).
3. Calculate it yourself, then check:

:::premisli
By how much does the period lengthen, and how much does the clock lose in $86\,400\,\mathrm{s}$?
---
In relative terms $t_0$ lengthens by $\frac{1}{2} \cdot \frac{0.0010}{0.994} \approx 5.03 \cdot 10^{-4}$. The clock counts oscillations and each one lasts slightly longer, so in a day it loses approximately $86\,400\,\mathrm{s} \cdot 5.03 \cdot 10^{-4} \approx 43\,\mathrm{s}$, almost three quarters of a minute.
:::

## Pogoste napake

- **“A heavier bob on a pendulum oscillates more slowly.”** A heavier bob does feel a greater weight, but it also has greater inertia; the mass cancels in $t_0 = 2\pi\sqrt{l/g}$. For a spring it is different: there the restoring force is determined by $k$, not by the weight, so $t_0$ depends on the mass.
- **The square root forgotten or inverted.** If you think that a load four times as heavy on a spring oscillates four times as slowly, you have forgotten the square root. If you calculate $2\pi\sqrt{k/m}$ or $2\pi\sqrt{g/l}$, you have inverted the fraction. Check the unit: $\sqrt{\mathrm{kg}/(\mathrm{N/m})}$ and $\sqrt{\mathrm{m}/(\mathrm{m/s^2})}$ give seconds.
- **The distance between nodes is $\lambda$.** It is not: neighbouring nodes (or neighbouring antinodes) are $\frac{\lambda}{2}$ apart. So for the microwave oven you double the spacing of the spots, and for a string it is $\lambda_n = \frac{2L}{n}$ and not $\frac{L}{n}$.
- **The tension of a string changes the wavelength.** For a fixed string, $\lambda$ is determined only by the ends. The tension changes the speed $c$ and with it the frequency.
- **Larger amplitude, longer period.** In harmonic oscillation $t_0$ is independent of the amplitude; for a pendulum this holds at small angles.

## Povzetek

- Frequency $\nu = \frac{1}{t_0}$, angular frequency $\omega = \frac{2\pi}{t_0}$.
- Harmonic oscillation: restoring force $F = -kx$. It is the projection of uniform circular motion: $v_0 = \omega A$, $a_0 = \omega^2 A$.
- Load on a spring: $t_0 = 2\pi\sqrt{m/k}$; for a vertical spring also $t_0 = 2\pi\sqrt{\Delta x/g}$.
- Simple pendulum at small angles: $t_0 = 2\pi\sqrt{l/g}$, independent of mass and amplitude.
- Waves: $c = \lambda\nu$.
- Standing wave: nodes and antinodes, neighbouring nodes $\frac{\lambda}{2}$ apart. String fixed at both ends: $\lambda_n = \frac{2L}{n}$, $\nu_n = \frac{nc}{2L}$.

## Drugače: Na sliki

Oscillation is the shadow of circular motion. The ball moves in a circle with angular frequency $\omega$, and its shadow on the horizontal axis oscillates between $-A$ and $A$.

:::risba skica
opis: A circle of radius A with its centre at the origin. The ball on the circle is at an angle of 60 degrees. A dashed vertical line connects it to its shadow on the horizontal axis at x = A/2. The arrow from the ball towards the centre marks the radial acceleration.
območje: -3; -3 .. 3; 3
enota: 40
krog: 0; 0 | 2 | modra
črta: -2,8; 0 -> 2,8; 0 | siva
črta: 1; 1,73 -> 1; 0 | črtkano
točka: 1; 1,73 | ball | desno | polno
točka: 1; 0 | shadow | pod | oranžna polno
puščica: 1; 1,73 -> 0,4; 0,69 | a | levo | rdeča
napis: 2; -0,3 | A | pod
napis: -2; -0,3 | −A | pod
:::

- When the ball is at the far left or far right, the shadow is at rest (turning point), but the acceleration of the shadow is at its maximum, $\omega^2 A$.
- When the ball is at the top, the shadow passes through the equilibrium position at the maximum speed $\omega A$ but has no acceleration.
- One revolution of the ball is one oscillation of the shadow. So the period of both is the same.

From the picture of the standing wave in the explanation, read off the rule that also applies to the spots in the microwave oven: between neighbouring nodes there is half a wave, and a whole wave covers two neighbouring antinodes.

## Drugače: Bolj natančno

- **The wave speed on a string** is $c = \sqrt{F/\mu}$, where $F$ is the force stretching the string and $\mu$ is the mass per unit length. A force four times as large doubles $c$ and with it the frequency of the tone.
- **Physical pendulum.** A rigid body oscillating about an axis at a distance $d$ from its centre of mass has a period of $t_0 = 2\pi\sqrt{J/(mgd)}$, where $J$ is the moment of inertia about the axis. For a point mass, $J = ml^2$, $d = l$, and you get the familiar formula. A ladle on a hook is a physical pendulum.
- **Two springs.** Springs connected in parallel act as $k_1 + k_2$; connected in series as $\frac{k_1 k_2}{k_1 + k_2}$, because the extensions add up while the force is the same in both.
- **A test tube that whistles.** When you blow across the edge of a test tube, the air in it is a pipe closed at one end: there is a node at the bottom and an antinode at the opening. The length holds an odd multiple of a quarter-wavelength, $L = (2n - 1)\frac{\lambda}{4}$. The fuller the test tube, the shorter the air column and the higher the tone. (A bottle with a narrow neck sounds in a different way: there the air in the neck oscillates like a load on a spring.)
- **Energy.** In oscillation on a spring, elastic energy $\frac{1}{2}kx^2$ flows back and forth into kinetic energy. At an extreme position it is all elastic, $\frac{1}{2}kA^2 = \frac{1}{2}mv_0^2$, which again gives $v_0 = \omega A$.

## Preveri se

? Read off the wavelength of the standing wave on the string from the drawing.
:::risba graf
opis: A string 0.9 m long, fixed at both ends. The solid and dashed curves are the extreme positions of the string. There are five nodes on the string, at 0, 0.225, 0.45, 0.675 and 0.9 m, and four antinodes.
x: 0 .. 0,9 | 0,15 | x [m]
y: -1,5 .. 1,5 | 1 | displacement
oznake: ne
oznakax: 0 | 0
oznakax: 0,45 | 0,45
oznakax: 0,9 | 0,9
f: sin(pi*x/0.225) | modra
f: -sin(pi*x/0.225) | modra črtkano
točka: 0; 0 | | pod
točka: 0,225; 0 | | pod
točka: 0,45; 0 | | pod
točka: 0,675; 0 | | pod
točka: 0,9; 0 | | pod
:::
= 0.45 m | 0.01
~ 0.9 | This is the length of the string. The wavelength is equal to the length of the string only in the second normal mode.
~ 0.225 | This is the distance between neighbouring nodes, that is, half a wavelength.
~ 1.8 | This is $2L$, the wavelength of the fundamental mode. The drawing shows four antinodes, so $n = 4$.
> Four antinodes mean $n = 4$: $\lambda = \frac{2L}{n} = \frac{2 \cdot 0.9\,\mathrm{m}}{4} = 0.45\,\mathrm{m}$, which is two neighbouring gaps between nodes.

? Why is the period of a simple pendulum independent of the mass of the bob?
- Because the same weight acts on a light and a heavy bob.
~ The weight is not the same: a heavier bob feels a greater weight. The key is that it also has proportionally greater inertia.
+ Because the restoring force and the inertia are both proportional to the mass, so the mass cancels.
- Because it is not true: a heavier bob oscillates more slowly, but the difference is small.
~ This is a mistaken everyday idea. There is no mass in $t_0 = 2\pi\sqrt{l/g}$, and experiment confirms this.
- Because a pendulum has no spring constant.
~ A pendulum behaves like a spring with $k = \frac{mg}{l}$. This $k$ depends on the mass, but you divide it by the mass.
> The restoring force is $-\frac{mg}{l}x$, and the acceleration is $\frac{F}{m} = -\frac{g}{l}x$. The mass cancels, so $t_0 = 2\pi\sqrt{l/g}$.

? By what factor must you increase the mass of the load on the same spring for the period to double?
- by a factor of $2$
~ You forgot the square root: $t_0$ is proportional to $\sqrt{m}$, so twice the mass lengthens $t_0$ only by a factor of $\sqrt{2}$.
- by a factor of $\sqrt{2}$
~ You used the square root in the wrong direction. For $\sqrt{m}$ to double, $m$ must be four times as large.
+ by a factor of $4$
- The period is independent of the mass.
~ This is true for a pendulum, not for a spring: for a spring the restoring force is determined by $k$, not by the weight.
> $t_0 = 2\pi\sqrt{m/k}$: $2 = \sqrt{4}$, so you need four times the mass.

? A pot hangs from a hook on a string $40\,\mathrm{cm}$ long and swings slightly. Estimate the period in seconds (treat the pot as a point mass).
= 1.27 s | 0.05
~ 0.20 | You forgot the factor $2\pi$: $\sqrt{l/g} \approx 0.20\,\mathrm{s}$ is only part of the formula.
~ 31 | You inverted the fraction under the square root. The correct form is $\sqrt{l/g}$, which gives seconds.
> $t_0 = 2\pi\sqrt{\frac{0.40\,\mathrm{m}}{9.81\,\mathrm{m/s^2}}} \approx 1.27\,\mathrm{s}$.

? Put the oscillators in order from the shortest to the longest period ($g_\mathrm{Moon} = 1.62\,\mathrm{m/s^2}$).
1. a load of $1\,\mathrm{kg}$ on a spring with $k = 100\,\mathrm{N/m}$
2. a pendulum of length $0.25\,\mathrm{m}$ on the Earth
3. a pendulum of length $1.0\,\mathrm{m}$ on the Earth
4. a load of $1\,\mathrm{kg}$ on a spring with $k = 4\,\mathrm{N/m}$
5. a pendulum of length $1.0\,\mathrm{m}$ on the Moon
> The periods are, in order, $0.63\,\mathrm{s}$; $1.00\,\mathrm{s}$; $2.01\,\mathrm{s}$; $3.14\,\mathrm{s}$ and $4.94\,\mathrm{s}$. On the Moon $g$ is smaller, so the pendulum oscillates more slowly.

<<RACUN
vrednost: 40/50 | 0.8
vrednost: 50/40 | 1.25
vrednost: 200*0.03 | 6
vrednost: 2*pi*sqrt(0.2/20) | 0.63
vrednost: 8*3 | 24
vrednost: 1.0*9.81/0.025 | 392.4
vrednost: 2*pi*sqrt(1.0/392.4) | 0.317
vrednost: 2*0.061 | 0.122
vrednost: 0.122*2.45*10^9 | 2.99*10^8
vrednost: 2*0.65*110 | 143
vrednost: 143/(2*165) | 0.433
vrednost: 0.65-0.433 | 0.217
vrednost: 3*110 | 330
vrednost: 9.81*2^2/(4*pi^2) | 0.994
vrednost: 0.5*0.0010/0.994 | 5.03*10^-4
vrednost: 86400*5.03*10^-4 | 43.5
vrednost: 2*0.9/4 | 0.45
vrednost: 2*pi*sqrt(0.40/9.81) | 1.27
vrednost: 2*pi*sqrt(1/1.62) | 4.94
>>

:::simboli
t_0 | period | t_0 = \frac{1}{\nu} | s
\nu | frequency | \nu = \frac{1}{t_0} | Hz
\nu_n | frequency of the $n$-th normal mode of the string | \nu_n = \frac{n c}{2L} | Hz
\nu_1 | frequency of the fundamental mode | \nu_1 = \frac{c}{2L} | Hz
\nu' | desired frequency of the fundamental tone | | Hz
A | amplitude | | m | the largest displacement from the equilibrium position
F | restoring force of the spring | F = -kx | N
k | spring constant | k = \frac{mg}{\Delta x} | N/m
x | displacement from the equilibrium position | | m
\Delta x | extension of the spring at equilibrium | | m
m | mass of the load | | kg
\omega | angular frequency | \omega = \frac{2\pi}{t_0} | s^{-1}
l | length of the pendulum | l = \frac{g t_0^2}{4\pi^2} | m
g | gravitational acceleration | | m/s^2
\lambda | wavelength | \lambda = \frac{c}{\nu} | m
\lambda_n | wavelength of the $n$-th normal mode | \lambda_n = \frac{2L}{n} | m
c | wave speed | c = \lambda \nu | m/s
L | length of the string | | m
L' | length of the oscillating part of the pressed string | L' = \frac{c}{2\nu'} | m
n | number of the normal mode | | – | $n = 1, 2, 3, \ldots$
d | distance between neighbouring spots | d = \frac{\lambda}{2} | m
:::
