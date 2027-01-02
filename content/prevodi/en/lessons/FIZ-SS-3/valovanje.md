---
izvirnik: 3c9fe068c5ac
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 19th century, the English physician Thomas Young was investigating how the eye focuses an image. This made him wonder what light actually is. Most scholars of the time believed that light was a stream of tiny particles. Young claimed that it was a wave.

As proof he used a phenomenon known to anyone who has thrown two stones into calm water. Where the crests of two waves meet, the water jumps higher. Where a crest meets a trough, the water is almost still. Particles cannot do this: two streams of pebbles never “cancel out”. If light does the same as water, it must be a wave.

The same quantities that Young used to describe waves are used today by every ultrasound machine in a hospital. A probe sends waves that we cannot hear into the body and builds a picture of the heart, the kidneys or a foetus from the echoes. How fine the details the machine can see are, and where it directs the beam, is determined by wavelength, frequency, speed and the adding of waves.

## Razlaga

**1. First, one example from start to finish.** Let us put ourselves in Young's place with a shallow tank of water. A rod taps the surface 4 times per second. Crests travel away from it, and two neighbouring ones are always $5\,\mathrm{cm}$ apart. How fast do they travel?

A quarter of a second, $0.25\,\mathrm{s}$, passes between two taps. In this time the previous crest moves away just far enough to leave room for a new one behind it, that is $5\,\mathrm{cm}$. The speed of the crests is therefore $\dfrac{5\,\mathrm{cm}}{0.25\,\mathrm{s}} = 20\,\mathrm{cm/s}$.

**2. What actually travels.** A leaf on the water rises and falls with the wave but does not float away. Every particle of water oscillates about its equilibrium position, much like a mass on a spring. Only the disturbance travels forward, and energy with it. A disturbance that spreads through matter in this way is called a **wave**. The matter through which it spreads is the **medium**.

If the particles oscillate perpendicular to the direction of propagation, the wave is **transverse** (a taut rope, and approximately also a water surface). If they oscillate in the direction of propagation, it is **longitudinal**: this creates **compressions**, where the particles are squeezed together, and **rarefactions**, where they are further apart. Sound is like this, and so is ultrasound in the body.

In the simulation below, “Transverse and longitudinal waves”, switch between transverse and longitudinal waves and follow the red particle. Notice that it stays in its place while the crests or compressions run past it.

**3. Names for what we have measured.**

- The **wavelength** $\lambda$ is the distance between two neighbouring crests. The distance between any two neighbouring particles in the same state of oscillation is just as good: they have the same displacement and are moving in the same direction. In the tank $\lambda = 5\,\mathrm{cm}$.
- The **frequency** $\nu$ tells us how many times per second each particle oscillates. It is equal to the frequency of the source, in the tank $4\,\mathrm{Hz}$.
- The **period** $t_0 = \dfrac{1}{\nu}$ is the time of one oscillation, in the tank $0.25\,\mathrm{s}$.
- The **amplitude** is the greatest displacement of a particle from its equilibrium position.

:::risba graf
opis: A snapshot of a water wave at one moment. The horizontal axis is the distance from the rod in centimetres from 0 to 12, the vertical axis is the displacement of the surface in millimetres from −3 to 3. The curve is a sine with an amplitude of 2 mm. The crests are at 1.25 cm and 6.25 cm; the arrow between them marks the wavelength λ = 5 cm. A vertical arrow at 11.25 cm marks the amplitude of 2 mm.
x: 0 .. 12 | 1 | x [cm]
y: -3 .. 3 | 1 | displacement [mm]
f: 2*sin(2*pi*x/5) | modra
puščica: 1,25; 2,6 -> 6,25; 2,6 | λ = 5 cm | nad | oranžna
puščica: 11,25; 0 -> 11,25; 2 | amplitude | levo | oranžna
podnapis: A water wave at one moment: λ between two neighbouring crests, the amplitude from the equilibrium position to a crest
:::

**4. From an example to a rule.** In the tank, we divided the wavelength by the period. This works for every wave: in one period, the wave moves by exactly one wavelength. For the **wave speed** $c$:

$$c = \frac{\lambda}{t_0}$$

Since $\dfrac{1}{t_0}$ is the frequency, we can also write:

$$c = \lambda \nu$$

A test on the tank: $5\,\mathrm{cm} \cdot 4\,\mathrm{Hz} = 20\,\mathrm{cm/s}$, the same as above.

:::premisli
The rod starts tapping 8 times per second, while the water in the tank stays the same. Predict the speed of the crests and the distance between them.
---
The speed stays $20\,\mathrm{cm/s}$, because it is determined by the water, not the rod. The distance halves: $\lambda = \dfrac{20\,\mathrm{cm/s}}{8\,\mathrm{Hz}} = 2.5\,\mathrm{cm}$.
:::

**5. What determines what.** The frequency is determined by the source: a rod, a hand, a probe. The speed is determined by the medium: the depth of the water, the tension of the rope, the type of tissue. The wavelength adjusts to both of them, $\lambda = \dfrac{c}{\nu}$.

When a wave passes into another medium, the frequency stays the same: the particles at the boundary belong to both media, so the other side oscillates in the same rhythm as the first. The speed and the wavelength change. Ultrasound travels through soft tissue at about $1540\,\mathrm{m/s}$, and considerably faster through bone.

**6. When two waves meet.** At a point that two waves reach at the same time, their displacements add up. This phenomenon is called **interference**. With two identical waves, a crest on a crest gives a crest twice as high; this is **constructive interference**. A crest on a trough gives zero displacement; this is **destructive interference**.

With two sources oscillating in step, the outcome at a point is decided by the **path difference** $\Delta s$: how much further the point is from one source than from the other.

:::risba graf
opis: Two identical waves and their sum. The horizontal axis is the position in wavelengths from 0 to 2, the vertical axis is the displacement from −2.5 to 2.5. The first wave is a solid blue curve with amplitude 1. The second wave is a dashed orange curve shifted by d wavelengths. The sum is a thick green curve. In the app you change the shift with a slider; d = {d} is selected. At d = 0 the thin curves coincide and the sum has amplitude 2.
x: 0 .. 2 | 0,5 | position [λ]
y: -2,5 .. 2,5 | 1 | displacement
drsnik: d | 0 .. 1 | 0,05 | 0 | shift of the second wave in wavelengths
f: sin(2*pi*x) | modra
f: sin(2*pi*(x - d)) | oranžna črtkano
f: sin(2*pi*x) + sin(2*pi*(x - d)) | zelena debelo
podnapis: The first wave (solid), the second wave (dashed) and their sum (thick) for a shift of d = {d} wavelengths
:::

Move the slider to $0.5$: the thin curves are opposite to each other and the thick one is a straight line. At $1$ they are the same again. The path difference acts like this shift: the wave from the more distant source lags behind by $\Delta s$ at the point. The rule:

| Path difference $\Delta s$ | What meets | Outcome |
|---|---|---|
| $0$, $\lambda$, $2\lambda$, … | crest and crest | constructive interference |
| $\frac{1}{2}\lambda$, $\frac{3}{2}\lambda$, … | crest and trough | destructive interference |

:::premisli
Where the interference is destructive, the water is still and there is no energy. Why does interference nevertheless not violate the conservation of energy?
---
The energy is only redistributed. Where the interference is constructive, the amplitude is doubled and the energy is four times larger, because it is proportional to the square of the amplitude (as with an oscillator, $W = \frac{1}{2} k x_0^2$). What is missing at the still points is the surplus at the reinforced ones.
:::

An ultrasound probe has many tiny transmitters in a row. The machine fires them with small delays so that the waves reinforce each other at a chosen point in the body and weaken each other elsewhere. In this way it steers the beam without moving the probe.

## Rešeni primeri

### Example 1: ultrasound in an abdominal examination

A probe for examining the abdomen emits ultrasound with a frequency of $3\,\mathrm{MHz}$. In soft tissue it travels at a speed of $1540\,\mathrm{m/s}$. What is the wavelength?

**Podatki:** $\nu = 3\,\mathrm{MHz}$, $c = 1540\,\mathrm{m/s}$
**Iščemo:** the wavelength $\lambda$

:::formula
$\lambda = \dfrac{c}{\nu}$
:::

**Rešitev:**

1. We convert the prefix, because mega means a million: $3\,\mathrm{MHz} = 3 \cdot 10^{6}\,\mathrm{Hz}$.
2. $\lambda = \dfrac{1540\,\mathrm{m/s}}{3 \cdot 10^{6}\,\mathrm{Hz}} \approx 5.1 \cdot 10^{-4}\,\mathrm{m}$.
3. In millimetres, which are easier to imagine: $\lambda \approx 0.51\,\mathrm{mm}$.
4. Answer: the wavelength is about half a millimetre. The machine has difficulty resolving details smaller than about one wavelength, so a higher frequency is used for fine structures.

### Example 2: a therapy rope

During shoulder exercises, a patient swings a long thick rope whose other end is attached to a wall. In a time of $6\,\mathrm{s}$ they make $12$ swings. The crests on the rope are $1.5\,\mathrm{m}$ apart, and the rope is $9\,\mathrm{m}$ long from the hand to the wall. How fast do the waves travel and how long does a crest take to reach the wall?

**Podatki:** $12$ swings in time $t = 6\,\mathrm{s}$, $\lambda = 1.5\,\mathrm{m}$, $l = 9\,\mathrm{m}$
**Iščemo:** the speed $c$ and the time $t_1$ to the wall

:::formula
$\nu = \dfrac{\text{number of oscillations}}{t}$, $c = \lambda \nu$, $t_1 = \dfrac{l}{c}$
:::

**Rešitev:**

1. Each swing is one oscillation of the hand, so $\nu = \dfrac{12}{6\,\mathrm{s}} = 2\,\mathrm{Hz}$.
2. $c = 1.5\,\mathrm{m} \cdot 2\,\mathrm{Hz} = 3\,\mathrm{m/s}$.
3. A crest travels uniformly, so $t_1 = \dfrac{9\,\mathrm{m}}{3\,\mathrm{m/s}} = 3\,\mathrm{s}$.
4. Answer: the waves travel at a speed of $3\,\mathrm{m/s}$, and a crest reaches the wall in $3\,\mathrm{s}$.

### Example 3: a still point in front of the probe

Two transmitters in a probe, A and B, oscillate in step at a frequency of $2\,\mathrm{MHz}$. Ultrasound travels through the tissue at a speed of $1540\,\mathrm{m/s}$. Point T is $30.000\,\mathrm{mm}$ from transmitter A and $31.155\,\mathrm{mm}$ from transmitter B. Do the waves reinforce or weaken each other at point T?

**Podatki:** $\nu = 2\,\mathrm{MHz}$, $c = 1540\,\mathrm{m/s}$, $s_1 = 30.000\,\mathrm{mm}$, $s_2 = 31.155\,\mathrm{mm}$
**Iščemo:** whether the interference at T is constructive or destructive

:::formula
$\lambda = \dfrac{c}{\nu}$, $\Delta s = s_2 - s_1$

Constructive if $\Delta s = N\lambda$; destructive if $\Delta s = \left(N + \tfrac{1}{2}\right)\lambda$ ($N = 0, 1, 2, \ldots$).
:::

**Rešitev:**

1. First the wavelength, because we measure the path difference with it: $\lambda = \dfrac{1540\,\mathrm{m/s}}{2 \cdot 10^{6}\,\mathrm{Hz}} = 7.7 \cdot 10^{-4}\,\mathrm{m} = 0.77\,\mathrm{mm}$.
2. Path difference: $\Delta s = 31.155\,\mathrm{mm} - 30.000\,\mathrm{mm} = 1.155\,\mathrm{mm}$.
3. How many wavelengths this is: $\dfrac{1.155\,\mathrm{mm}}{0.77\,\mathrm{mm}} = 1.5$.
4. The wave from B lags behind by one whole wavelength and a half. A whole wavelength changes nothing, but a half swaps a crest for a trough: a trough from B arrives at T just when a crest arrives from A.
5. Answer: at point T the waves weaken each other, and the tissue there hardly oscillates.

### Example 4: your turn

Every heartbeat sends a pressure pulse along the aorta, the **pulse wave**. The speed of the pulse wave in the aorta is about $5\,\mathrm{m/s}$, and the heart beats $75$ times per minute. What is the distance between two successive pulses?

**Podatki:** $75$ beats in $60\,\mathrm{s}$, $c = 5\,\mathrm{m/s}$
**Iščemo:** the distance between the pulses, that is, the wavelength $\lambda$

:::formula
$\nu = \dfrac{\text{number of beats}}{t}$, $\lambda = \dfrac{c}{\nu}$
:::

**Rešitev:**

1. Frequency: $\nu = \dfrac{75}{60\,\mathrm{s}} = 1.25\,\mathrm{Hz}$.
2. The unknown is the wavelength, so we use $\lambda = \dfrac{c}{\nu}$.
3. Calculate it yourself and think about what the result tells you compared with the size of the body.

:::premisli
What is $\lambda$? Are there several pulses in the aorta at the same time, or less than one?
---
$\lambda = \dfrac{5\,\mathrm{m/s}}{1.25\,\mathrm{Hz}} = 4\,\mathrm{m}$. This is more than twice the height of a person, so there is only part of one pulse in the aorta at any time: a pulse reaches the feet before the heart beats again.
:::

## Pogoste napake

- **“Higher frequency, faster wave.”** A student thinks that shaking faster speeds the waves up. The speed is determined by the medium, not the source. At a higher frequency the wavelength gets shorter, $\lambda = \dfrac{c}{\nu}$, while the speed stays the same.
- **“A wave carries water with it.”** Since the crests travel, it seems that the water travels too. The particles only oscillate in place; a wave carries energy, not matter.
- **Wavelength from crest to trough.** This is only half a wavelength. Measure from a crest to the neighbouring crest.
- **“The frequency changes on entering bone.”** The frequency is determined by the source and does not change at a boundary. The speed changes, and the wavelength with it.
- **“Two waves are always stronger than one.”** This is true only where a crest meets a crest. Where a crest arrives at a trough, the displacement is smaller or even zero.

## Povzetek

- A wave is a disturbance that spreads through a medium; the particles oscillate in place and energy is transferred. Transverse: oscillation perpendicular to the direction of propagation; longitudinal: in the direction of propagation.
- The wavelength $\lambda$ is the distance between two neighbouring crests, the frequency $\nu$ is the frequency of the source, $t_0 = \dfrac{1}{\nu}$.
- Wave speed: $c = \dfrac{\lambda}{t_0} = \lambda \nu$. The speed is determined by the medium, the frequency by the source; on passing into another medium, $\nu$ does not change.
- Interference: the displacements of two waves add up. A path difference of $N\lambda$ gives constructive interference, $\left(N + \frac{1}{2}\right)\lambda$ destructive interference.
- Medicine: ultrasound ($1540\,\mathrm{m/s}$ in tissue, a few MHz, $\lambda$ below a millimetre), steering the beam by interference, the pulse wave in the aorta.

## Drugače: Z analogijo

Think of a **Mexican wave** in a stadium. Each spectator only stands up and sits down in their own seat: this is the oscillation of a particle. But a wave travels around the stadium: this is the disturbance. The spectators do not run around the pitch, just as water does not travel with a wave.

- The **frequency** is how many times per second each spectator stands up.
- The **wavelength** is the distance between two waves if the fans start them one after the other.
- The **speed** depends on how quickly people react to their neighbour. This is a property of the “medium”, not of the person who started the wave.

Picture the relation $c = \lambda \nu$ with a train. If two carriages, each $20\,\mathrm{m}$ long, pass you every second, the train is moving at a speed of $40\,\mathrm{m/s}$. A carriage is the wavelength, and the number of carriages per second is the frequency.

The analogy reaches its limit with interference. If two Mexican waves meet, a spectator cannot stand up “twice as high”. But water can do this, so two waves on water really do add up.

## Drugače: Bolj natančno

A particle at a distance $x$ from the source repeats the oscillation of the source, only with a delay of $\dfrac{x}{c}$. If the source oscillates as $y = y_0 \sin(\omega t)$, where $\omega = 2\pi\nu$, the displacement of the particle at position $x$ is:

$$y = y_0 \sin\left(\omega t - \frac{2\pi x}{\lambda}\right)$$

For two particles a distance $\lambda$ apart, the values in the brackets differ by $2\pi$, so they oscillate in exactly the same way. This is the precise definition of the wavelength.

Why does the medium determine the speed? On a taut rope $c = \sqrt{\dfrac{F}{\mu}}$, where $F$ is the force with which the rope is stretched and $\mu$ is the mass of one metre of rope. A more tightly stretched rope pulls the particles back faster, a heavier one pulls them back more slowly. We saw the same pattern with a mass on a spring.

In interference, the rules with the path difference are exact only for two sources oscillating in step. If the waves have different amplitudes, the destructive interference is not complete: the difference of the amplitudes remains. And since interference requires a constant shift between the waves, for light we observe it only if both waves come from the same source, as Young arranged: he let the light of one source pass through two narrow slits.

## Preveri se

? Three of the distances are equal to the wavelength, one is not. Which one is the exception?
- the distance between two neighbouring crests
~ This is precisely the definition of the wavelength.
+ the distance between a crest and the neighbouring trough
- the distance the wave travels in one period
~ In time $t_0$ the wave moves by exactly $\lambda$, so this is also the wavelength.
- the distance between two neighbouring troughs
~ The distance between troughs is the same as between crests, so this is also the wavelength.
> From a crest to the neighbouring trough is only half a wavelength.

? A probe for examining the thyroid emits ultrasound with a frequency of $4\,\mathrm{MHz}$, and the speed in tissue is $1540\,\mathrm{m/s}$. What is the wavelength?
+ $0.385\,\mathrm{mm}$
- $385\,\mathrm{m}$
~ You get this if you forget the prefix mega and divide by $4$ instead of $4 \cdot 10^{6}$.
- $6.2 \cdot 10^{9}\,\mathrm{m}$
~ You multiplied the speed by the frequency. The wavelength is a quotient: $\lambda = \dfrac{c}{\nu}$.
> $\lambda = \dfrac{1540\,\mathrm{m/s}}{4 \cdot 10^{6}\,\mathrm{Hz}} = 3.85 \cdot 10^{-4}\,\mathrm{m} = 0.385\,\mathrm{mm}$.

? A patient with the same therapy rope starts swinging it twice as often. What happens to the waves on the rope?
- The speed doubles, the wavelength stays the same.
~ The speed is determined by the rope (tension and mass), not the hand. Faster swinging does not change the rope.
+ The speed stays the same, the wavelength halves.
- The speed stays the same, the wavelength doubles.
~ At the same speed and a higher frequency, $\lambda = \dfrac{c}{\nu}$ is smaller, not larger.
> The frequency doubles and the speed stays the same, so $\lambda = \dfrac{c}{\nu}$ is half as large.

? A student is thinking about $2\,\mathrm{MHz}$ ultrasound that passes from tissue ($1540\,\mathrm{m/s}$) into bone ($4000\,\mathrm{m/s}$): (1) the frequency in bone stays $2\,\mathrm{MHz}$; (2) the speed in bone is greater; (3) since the speed is greater, the wavelength gets shorter. Which step is wrong?
- step (1)
~ The frequency is determined by the source; the particles at the boundary oscillate together, so the frequency does not change.
- step (2)
~ The speed is given in the problem: $4000\,\mathrm{m/s}$ is more than $1540\,\mathrm{m/s}$.
+ step (3)
> At the same frequency, $\lambda = \dfrac{c}{\nu}$ is proportional to the speed, so it gets longer: from $0.77\,\mathrm{mm}$ to $2\,\mathrm{mm}$.

? Noise-cancelling headphones have a microphone that detects the hum of a plane and a loudspeaker that emits its own wave. What kind of wave must it emit for the hum to almost disappear in your ear?
- an identical wave, in step with the hum
~ A crest would meet a crest, which is constructive interference: the hum would be even louder.
- a wave with twice the frequency
~ Waves with different frequencies cannot cancel each other out all the time, since the shift between them keeps changing.
+ a wave with the same frequency and amplitude, shifted by half a wavelength
> When a trough arrives at a crest, the displacements subtract: this is destructive interference. The same amplitude gives almost complete silence.

? An angler notices that $15$ wave crests pass his float in $30\,\mathrm{s}$. The distance between two neighbouring crests is $1.2\,\mathrm{m}$. What is the speed of the waves?
= 0.6 m/s | 0.01
~ 2.4 | You divided the wavelength by the frequency. The relation is $c = \lambda \nu$.
~ 18 | You multiplied the wavelength by the number of crests, not by the frequency. The frequency is the number of crests in one second.
> $\nu = \dfrac{15}{30\,\mathrm{s}} = 0.5\,\mathrm{Hz}$, $c = \lambda \nu = 1.2\,\mathrm{m} \cdot 0.5\,\mathrm{Hz} = 0.6\,\mathrm{m/s}$.

? Two transmitters in a probe oscillate in phase at a frequency of $2\,\mathrm{MHz}$, and the speed of ultrasound in tissue is $1540\,\mathrm{m/s}$. What is the smallest path difference from the two transmitters to a point at which the interference at that point is destructive? Enter the result in millimetres.
= 0.385 mm | 0.005
~ 0.77 | This is a whole wavelength; a path difference of $\lambda$ gives constructive interference. Destructive interference needs half of that.
~ 0.000385 | This is the result in metres. Convert it to millimetres.
> $\lambda = \dfrac{c}{\nu} = \dfrac{1540\,\mathrm{m/s}}{2 \cdot 10^{6}\,\mathrm{Hz}} = 0.77\,\mathrm{mm}$. The first destructive interference is at a path difference of $\dfrac{\lambda}{2} = 0.385\,\mathrm{mm}$.

:::simboli
c | wave speed | c = \lambda \nu | m/s | determined by the medium
\lambda | wavelength | \lambda = \dfrac{c}{\nu} | m | distance between two neighbouring crests
\nu | frequency | \nu = \dfrac{1}{t_0} | Hz | determined by the source
t_0 | period | t_0 = \dfrac{1}{\nu} | s
\Delta s | path difference | \Delta s = s_2 - s_1 | m
s_1 | distance of the point from transmitter A | | m
s_2 | distance of the point from transmitter B | | m
N | integer | | – | $N = 0, 1, 2, \ldots$
t | time during which we count the oscillations | | s
t_1 | time for a crest to reach the wall | t_1 = \dfrac{l}{c} | s
l | length of the rope | | m
y | displacement of a particle | | m
y_0 | amplitude | | m
\omega | angular frequency | \omega = 2\pi\nu | s^{-1}
x | distance from the source | | m
F | force with which the rope is stretched | | N
\mu | mass of one metre of rope | | kg/m
:::
