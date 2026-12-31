---
izvirnik: bc2fe2e40fd7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a quiet room, a noise-measuring app on your phone shows $30\,\mathrm{dB}$. When you turn the music up to full, it shows $90\,\mathrm{dB}$. So is the music three times stronger? No: the sound that reaches your ear brings **a million times** more energy every second. By the end of the lesson you will be able to calculate this yourself.

One more question. In films, a spaceship explodes in space with a roar. Would an astronaut nearby really hear it? And how can astronomers tell from the light of a distant star that a planet they cannot see at all is orbiting it? The answer to the question about the planet lies in a phenomenon that you know from the street: the siren of an ambulance sounds higher when it approaches you and lower when it moves away.

## Razlaga

**What sounds.** Sound is a longitudinal wave: the source alternately compresses and rarefies the layer of air next to it, that layer does the same to the next, and so on. In this way **compressions** and **rarefactions** travel through the air. For this it needs matter. Where there is no matter, as in the space between the stars, there is no sound. In air it travels at about $340\,\mathrm{m/s}$. On Mars, where the atmosphere consists of carbon dioxide and is very thin, the speed of sound is only about $240\,\mathrm{m/s}$.

The pitch of a note is determined by the frequency. Humans hear from about $20\,\mathrm{Hz}$ to $20\,000\,\mathrm{Hz}$. In the simulation below, “Sound: frequency and loudness”, increase the frequency from $440\,\mathrm{Hz}$ to $880\,\mathrm{Hz}$. Notice that the distance between the compressions halves, but they run just as fast: the speed is determined by the air, and $\lambda = \dfrac{c}{\nu}$ adjusts.

**How quickly sound gets weaker.** A loudspeaker with a sound power of $1\,\mathrm{W}$ stands in the middle of a meadow and emits equally in all directions. The energy it emits per second spreads over the surface of a sphere with area $S = 4\pi r^2$. Look at how much power falls on each square metre at different distances:

| $r$ [m] | $S$ [m²] | power per m² [W/m²] | relative to $1\,\mathrm{m}$ |
|---|---|---|---|
| 1 | 12,6 | 0,080 | 1 |
| 2 | 50,3 | 0,020 | $\frac{1}{4}$ |
| 3 | 113 | 0,0088 | $\frac{1}{9}$ |
| 4 | 201 | 0,0050 | $\frac{1}{16}$ |

Do you see the pattern in the last column? Twice as far means four times less, three times as far nine times less. The power per square metre decreases with the square of the distance.

This quantity is called **sound intensity** $j$: the power that falls on a unit of area perpendicular to the direction of propagation. The unit is $\mathrm{W/m^2}$. For a source that radiates equally in all directions:

$$j = \frac{P}{4\pi r^2}$$

:::premisli
A friend is standing $10\,\mathrm{m}$ from a loudspeaker and wants the intensity where he is to be $100$ times greater. Where must he move?
---
To $1\,\mathrm{m}$ from the loudspeaker: ten times closer means $10^2 = 100$ times greater intensity. Not a hundred times closer: the distance is squared, since the energy spreads over the surface of a sphere.
:::

**How the ear hears intensity.** The ear already detects an intensity of $j_0 = 10^{-12}\,\mathrm{W/m^2}$, which is the **threshold of hearing**. At about $1\,\mathrm{W/m^2}$ sound starts to hurt. The range is a whole trillion to one, so we prefer to describe intensity by the **intensity level** $L$ in decibels (dB). Look at a few pairs:

| $\dfrac{j}{j_0}$ | $L$ [dB] |
|---|---|
| $1$ | $0$ |
| $10$ | $10$ |
| $100$ | $20$ |
| $1000$ | $30$ |
| $10^{6}$ | $60$ |

The pattern: every time we multiply the intensity by $10$, the level increases by $10\,\mathrm{dB}$. So decibels count how many times we have multiplied the intensity by ten. The logarithm to base ten expresses this:

$$L = 10\,\mathrm{dB} \cdot \log \frac{j}{j_0}$$

Now the answer to the question about the phone: $90\,\mathrm{dB} - 30\,\mathrm{dB} = 60\,\mathrm{dB}$, that is six times $10\,\mathrm{dB}$, so $10^{6}$ times greater intensity. The ear does not perceive such a jump as a millionfold one, since it perceives ratios, not differences. The threshold of pain is at about $120\,\mathrm{dB}$.

**When the source moves.** A siren emits a note of $500\,\mathrm{Hz}$, and the speed of sound is $340\,\mathrm{m/s}$. When the vehicle is standing still, two neighbouring crests are $\lambda = \dfrac{340\,\mathrm{m/s}}{500\,\mathrm{Hz}} = 0.68\,\mathrm{m}$ apart. Now let the vehicle drive towards you at a speed of $34\,\mathrm{m/s}$. The siren emits a new crest every $t_0 = 0.002\,\mathrm{s}$. In this time the first crest travels $0.68\,\mathrm{m}$, while the siren moves $0.068\,\mathrm{m}$ after it. It emits the next crest closer, so the crests in front of the vehicle are only $0.612\,\mathrm{m}$ apart. They reach your ear at the same speed of sound, but more often.

| $v$ [m/s] | distance between crests [m] | you hear [Hz] |
|---|---|---|
| 0 | 0,68 | 500 |
| 34 (towards you) | 0.612 | 556 |
| 68 (towards you) | 0.544 | 625 |
| 34 (away from you) | 0.748 | 455 |

The pattern: the distance in front of the vehicle is $(c - v)\,t_0$, behind the vehicle $(c + v)\,t_0$. The frequency heard is the speed of sound divided by this distance. This is the **Doppler effect**: if the source moves towards the observer or away from them, the observer hears a different frequency from the one the source emits.

:::risba skica
opis: Crests of sound from a source moving to the right at 0.4 of the speed of sound. Four circles with radii 4, 3, 2 and 1 have their centres at x = 0, 0.4, 0.8 and 1.2. The source is now at x = 1.6. On the right in front of the source, at observer A, the circles are 0.6 units apart; on the left behind it, at observer B, 1.4 units.
območje: -4,6; -4,6 .. 4,6; 4,6
enota: 30
krog: 0; 0 | 4 | modra
krog: 0,4; 0 | 3 | modra
krog: 0,8; 0 | 2 | modra
krog: 1,2; 0 | 1 | modra
puščica: 1,6; 0 -> 2,5; 0 | v | nad | oranžna
točka: 1,6; 0 | source | pod | oranžna polno
točka: 4,3; 0 | A | nad | zelena polno
točka: -4,3; 0 | B | nad | zelena polno
podnapis: In front of the source (A) the crests are closer together, behind it (B) they are further apart
:::

Since $t_0 = \dfrac{1}{\nu}$, for a source moving at speed $v$ it follows that:

$$\nu' = \nu\,\frac{c}{c - v} \quad \text{(the source is approaching, } v < c\text{)}$$

$$\nu' = \nu\,\frac{c}{c + v} \quad \text{(the source is moving away)}$$

A similar effect occurs if the observer moves at speed $u$ while the source is at rest. In that case the crests are not closer together, but an observer moving towards them meets them more often: $\nu' = \nu\,\dfrac{c + u}{c}$ (when moving away, $c - u$).

:::premisli
An ambulance drives past you at a constant speed. Predict: does the note slowly rise during the approach or does it stay the same? What happens as it passes?
---
During the approach the note is constant and higher, since $v$ and $c$ are constant. As the vehicle passes, the note quickly drops to a constant lower note. The frequency does not depend on how close the vehicle is but on the direction and speed of its motion.
:::

Light shows the same effect. The light of a star that is approaching us is shifted towards higher frequencies, to the blue. The light of a star that is moving away is shifted to the red. If a large planet orbits a star, its gravitational attraction makes the star wobble slightly back and forth. The star's light therefore shifts alternately to the blue and to the red. In this way astronomers have already found many planets around other stars.

**Faster than sound: the Mach cone.** When $v$ approaches $c$, the crests in front of the source pile up. If the source is faster than sound ($v > c$), it overtakes its own waves. The circles it sent out earlier are now behind it and touch a common surface. This surface is the **Mach cone**. On it the crests add up to a strong shock wave, which you hear on the ground as a bang. The wedge-shaped wave behind a boat that is faster than the waves on the water arises in the same way.

:::risba skica
opis: A source is moving to the right at twice the speed of sound and is now at x = 4. Circles with radii 2, 1 and 0.5 have their centres at x = 0, 2 and 3, where the source was earlier. Two lines touching all the circles run back from the source: this is the Mach cone with an angle α = 30° to the direction of motion. The radius ct from the centre x = 0 to the point of contact is perpendicular to the surface; the distance vt from this centre to the source is the hypotenuse.
območje: -2,6; -3 .. 5,2; 3
enota: 30
krog: 0; 0 | 2 | modra
krog: 2; 0 | 1 | modra
krog: 3; 0 | 0,5 | modra
črta: 4; 0 -> -0,5; 2,598 | oranžna debelo
črta: 4; 0 -> -0,5; -2,598 | oranžna debelo
črta: 0; 0 -> 1; 1,732 | zelena
črta: 0; 0 -> 4; 0 | zelena črtkano
pravikot: 1; 1,732 | 0; 0 | 4; 0
napis: 0,4; 1,1 | ct | levo | zelena
napis: 2; 0 | vt | pod | zelena
napis: 3,1; 0,3 | α | sredina
puščica: 4; 0 -> 5; 0 | v | nad | oranžna
točka: 4; 0 | source | pod | oranžna polno
podnapis: Mach cone: its surface touches all the waves
:::

In time $t$ the source travels a distance $vt$, while the wave it sent out at the start reaches the radius $ct$. The radius is perpendicular to the surface, so in the right-angled triangle (formula sheet):

$$\sin\alpha = \frac{c}{v}$$

Here $\alpha$ is the angle between the surface of the cone and the direction of motion, so half the opening angle of the cone. A faster source has a narrower cone. The bang does not occur only at the moment when a plane “breaks the sound barrier”: the plane drags the cone along with it, so the bang is heard by every observer over whom the surface passes.

## Rešeni primeri

### Example 1: a loudspeaker in a meadow

A loudspeaker outdoors emits a sound power of $0.2\,\mathrm{W}$ equally in all directions. What is the sound intensity $5\,\mathrm{m}$ from it?

**Podatki:** $P = 0.2\,\mathrm{W}$, $r = 5\,\mathrm{m}$
**Iščemo:** the sound intensity $j$

:::formula
$j = \dfrac{P}{4\pi r^2}$
:::

**Rešitev:**

1. The power spreads over a sphere with a surface area of $S = 4\pi \cdot (5\,\mathrm{m})^2 \approx 314\,\mathrm{m^2}$.
2. Each square metre receives $j = \dfrac{0.2\,\mathrm{W}}{314\,\mathrm{m^2}} \approx 6.4 \cdot 10^{-4}\,\mathrm{W/m^2}$.
3. Answer: the sound intensity is about $6.4 \cdot 10^{-4}\,\mathrm{W/m^2}$.

### Example 2: a classroom and a concert

A phone in a classroom measures an intensity level of $50\,\mathrm{dB}$, and at a concert $100\,\mathrm{dB}$. How many times greater is the intensity at the concert, and what is it?

**Podatki:** $L_1 = 50\,\mathrm{dB}$, $L_2 = 100\,\mathrm{dB}$, $j_0 = 10^{-12}\,\mathrm{W/m^2}$
**Iščemo:** the ratio $\dfrac{j_2}{j_1}$ and the intensity $j_2$

:::formula
Every $10\,\mathrm{dB}$ means $10$ times greater intensity; $L = 10\,\mathrm{dB} \cdot \log \dfrac{j}{j_0}$
:::

**Rešitev:**

1. The difference in levels is $100\,\mathrm{dB} - 50\,\mathrm{dB} = 50\,\mathrm{dB}$, that is five times $10\,\mathrm{dB}$.
2. The intensity has been multiplied by $10$ five times: $\dfrac{j_2}{j_1} = 10^{5}$.
3. A level of $100\,\mathrm{dB}$ is ten times $10\,\mathrm{dB}$ above the threshold, so $j_2 = 10^{10} \cdot 10^{-12}\,\mathrm{W/m^2} = 10^{-2}\,\mathrm{W/m^2}$.
4. Answer: the intensity at the concert is $100\,000$ times greater than in the classroom and amounts to $0.01\,\mathrm{W/m^2}$.

### Example 3: a helicopter on Mars

A rover on Mars uses a microphone to record a small helicopter whose rotor hums at a frequency of $84\,\mathrm{Hz}$. The helicopter first flies towards the rover, then away from it, both times at a speed of $10\,\mathrm{m/s}$. The speed of sound on Mars is $240\,\mathrm{m/s}$. What two frequencies does the microphone detect, and by how much does the note drop as the helicopter flies past? Would the jump on Earth ($c = 340\,\mathrm{m/s}$) be larger or smaller?

**Podatki:** $\nu = 84\,\mathrm{Hz}$, $v = 10\,\mathrm{m/s}$, $c_\mathrm{M} = 240\,\mathrm{m/s}$, $c_\mathrm{Z} = 340\,\mathrm{m/s}$
**Iščemo:** the frequencies $\nu'_1$ (approaching) and $\nu'_2$ (moving away), the difference $\Delta\nu$

:::formula
$\nu'_1 = \nu\,\dfrac{c}{c - v}$, $\nu'_2 = \nu\,\dfrac{c}{c + v}$, $\Delta\nu = \nu'_1 - \nu'_2$
:::

**Rešitev:**

1. Approaching: $\nu'_1 = 84\,\mathrm{Hz} \cdot \dfrac{240}{230} \approx 87.65\,\mathrm{Hz}$. The denominator is smaller because the crests are closer together.
2. Moving away: $\nu'_2 = 84\,\mathrm{Hz} \cdot \dfrac{240}{250} = 80.64\,\mathrm{Hz}$.
3. Jump as it flies past: $\Delta\nu \approx 87.65\,\mathrm{Hz} - 80.64\,\mathrm{Hz} \approx 7.0\,\mathrm{Hz}$.
4. On Earth: $84 \cdot \dfrac{340}{330} \approx 86.5\,\mathrm{Hz}$ and $84 \cdot \dfrac{340}{350} = 81.6\,\mathrm{Hz}$, a jump of only about $4.9\,\mathrm{Hz}$.
5. Answer: the microphone detects about $87.7\,\mathrm{Hz}$ and then $80.6\,\mathrm{Hz}$, so the note drops by about $7\,\mathrm{Hz}$. On Earth the jump would be smaller, because there $v$ is a smaller fraction of the speed of sound.

### Example 4: your turn

The siren of an ambulance emits a note of $700\,\mathrm{Hz}$. When the ambulance drives towards you, you hear $750\,\mathrm{Hz}$. The speed of sound is $340\,\mathrm{m/s}$. How fast is the ambulance going?

**Podatki:** $\nu = 700\,\mathrm{Hz}$, $\nu' = 750\,\mathrm{Hz}$, $c = 340\,\mathrm{m/s}$
**Iščemo:** the speed of the vehicle $v$

:::formula
$\nu' = \nu\,\dfrac{c}{c - v}$ (for $v < c$), hence $v = c\left(1 - \dfrac{\nu}{\nu'}\right)$
:::

**Rešitev:**

1. The frequency heard is higher, so the vehicle is approaching; the equation with $c - v$ applies.
2. We rearrange: $c - v = c\,\dfrac{\nu}{\nu'}$, so $v = c\left(1 - \dfrac{\nu}{\nu'}\right)$.
3. Substitute the data and calculate it yourself, then convert to $\mathrm{km/h}$.

:::premisli
What is $v$?
---
$v = 340\,\mathrm{m/s} \cdot \left(1 - \dfrac{700}{750}\right) \approx 22.7\,\mathrm{m/s}$, which is about $82\,\mathrm{km/h}$.
:::

### Example 5: the bang of a supersonic plane

A supersonic plane flies horizontally at a height of $6.0\,\mathrm{km}$ at a speed of $500\,\mathrm{m/s}$. The speed of sound is $340\,\mathrm{m/s}$. What is the angle of the Mach cone? How far behind the plane (horizontally) is an observer on the ground when they hear the bang?

**Podatki:** $v = 500\,\mathrm{m/s}$, $c = 340\,\mathrm{m/s}$, $h = 6.0\,\mathrm{km}$
**Iščemo:** the angle $\alpha$ and the horizontal distance $d$ between the plane and the observer

:::formula
$\sin\alpha = \dfrac{c}{v}$, then $\tan\alpha = \dfrac{h}{d}$
:::

**Rešitev:**

1. $\sin\alpha = \dfrac{340\,\mathrm{m/s}}{500\,\mathrm{m/s}} = 0.68$, so $\alpha \approx 42.8°$.
2. The surface runs back and down from the plane at an angle $\alpha$ to the direction of flight. The height $h$ and the distance $d$ are the two shorter sides of a right-angled triangle, so $\tan\alpha = \dfrac{h}{d}$.
3. $d = \dfrac{h}{\tan\alpha}$, that is $d = \dfrac{6.0\,\mathrm{km}}{\tan 42.8°} \approx 6.5\,\mathrm{km}$.
4. Answer: the angle of the cone is $42.8°$. When the observer hears the bang, they are already $6.5\,\mathrm{km}$ (horizontally) behind the plane: it has already flown over them.

## Pogoste napake

- **Decibels as ordinary numbers.** “$60\,\mathrm{dB}$ is twice as much as $30\,\mathrm{dB}$.” Decibels count multiplications by ten: a difference of $30\,\mathrm{dB}$ means $1000$ times greater intensity. Twice the intensity adds only about $3\,\mathrm{dB}$.
- **Twice as far, half the intensity.** The energy spreads over the surface of a sphere, which grows with the square of the radius. Twice as far away the intensity is four times smaller.
- **“The note is higher because the vehicle is close.”** The frequency depends on the direction and speed of motion, not on the distance. A vehicle standing right next to you sounds with its true frequency.
- **“Sound from a moving vehicle travels faster.”** The speed of sound is determined by the air. The motion of the source changes the distance between crests, and so the frequency, not the speed.
- **“In space, sound is just very quiet.”** Without matter there is nothing to be compressed and rarefied. There is no sound at all in empty space.

## Povzetek

- Without matter there is no sound: sound is a longitudinal wave in matter, about $340\,\mathrm{m/s}$ in air, about $240\,\mathrm{m/s}$ on Mars. We hear from $20\,\mathrm{Hz}$ to $20\,\mathrm{kHz}$.
- Sound intensity is power per unit area, $j = \dfrac{P}{S}$, unit $\mathrm{W/m^2}$. For a point source $j = \dfrac{P}{4\pi r^2}$: twice as far, four times less.
- Intensity level $L = 10\,\mathrm{dB} \cdot \log \dfrac{j}{j_0}$, $j_0 = 10^{-12}\,\mathrm{W/m^2}$. $+10\,\mathrm{dB}$ means ten times the intensity, $+3\,\mathrm{dB}$ twice the intensity. Pain at about $120\,\mathrm{dB}$.
- Doppler effect: source approaching, $\nu' = \nu\,\dfrac{c}{c - v}$ (for $v < c$, higher note); moving away, $c + v$ (lower note). Moving observer: $\nu' = \nu\,\dfrac{c \pm u}{c}$.
- A supersonic source ($v > c$) drags a Mach cone behind it: $\sin\alpha = \dfrac{c}{v}$; we hear the shock wave as a bang.
- Astronomy: the shift of starlight to the blue or red tells us whether stars are approaching or moving away; an alternating shift reveals planets.

## Drugače: Korak za korakom s številkami

**From intensity to decibels.** How many decibels does a sound with an intensity of $3.2 \cdot 10^{-5}\,\mathrm{W/m^2}$ have?

1. Divide by the threshold: $\dfrac{j}{j_0} = \dfrac{3.2 \cdot 10^{-5}}{10^{-12}} = 3.2 \cdot 10^{7}$.
2. The logarithm tells us which power of ten this is: $\log(3.2 \cdot 10^{7}) \approx 7.5$.
3. Multiply by $10\,\mathrm{dB}$: $L \approx 75\,\mathrm{dB}$.
4. Check that it makes sense: the ratio is between $10^{7}$ ($70\,\mathrm{dB}$) and $10^{8}$ ($80\,\mathrm{dB}$), so the level must be between $70\,\mathrm{dB}$ and $80\,\mathrm{dB}$.

**Two identical loudspeakers.** The first on its own gives $70\,\mathrm{dB}$. When you switch on the second one too, the intensity doubles. The level increases by $10\,\mathrm{dB} \cdot \log 2 \approx 3\,\mathrm{dB}$, so to about $73\,\mathrm{dB}$, not to $140\,\mathrm{dB}$.

**Doppler step by step.**

1. Find out whether the source is approaching (higher note, $c - v$) or moving away (lower note, $c + v$).
2. Calculate the ratio $\dfrac{c}{c \mp v}$; at a speed small compared with $c$ it is close to $1$.
3. Multiply by the frequency of the source.
4. Check: when approaching, the result must be greater than $\nu$, when moving away smaller.

## Drugače: Kot zgodba

The Austrian physicist Christian Doppler was thinking about the light of double stars that orbit each other. He concluded that the light of a star approaching us must have a different colour from the light of a star moving away. At that time he could not yet check this with light.

The experiment was therefore carried out with sound by the Dutch scientist Buys Ballot. He put trumpeters on an open railway wagon, and they played the same note all the time. Beside the track he placed musicians with perfect pitch, who recognised the pitch of the note. When the train passed, the musicians heard first a higher and then a lower note than the one the trumpeters were playing. The greater the speed of the train, the greater the difference.

Today astronomers do the same with huge telescopes. Instead of trumpeters there is a star, instead of musicians a spectrometer, which measures the colour of light very precisely. When the colour of a star shifts at regular intervals to the blue and back to the red, they know that an invisible planet is pulling it. Doppler was right: his effect really does reveal the motion of stars.

## Preveri se

? Which row correctly shows the sound intensity (in arbitrary units) at distances of $1\,\mathrm{m}$, $2\,\mathrm{m}$ and $3\,\mathrm{m}$ from a small loudspeaker outdoors?
+ $36$, $9$, $4$
- $36$, $18$, $12$
~ This would be the case if the intensity decreased in proportion to $\frac{1}{r}$. But the surface of a sphere grows as $r^2$.
- $36$, $24$, $12$
~ The intensity does not decrease by the same amount for every metre. It depends on the surface area of the sphere, $4\pi r^2$.
> $j = \dfrac{P}{4\pi r^2}$: at $2\,\mathrm{m}$ the intensity is $\frac{1}{4}$ and at $3\,\mathrm{m}$ it is $\frac{1}{9}$ of the intensity at $1\,\mathrm{m}$.

? At a concert you measure $100\,\mathrm{dB}$ at a distance of $10\,\mathrm{m}$ from a loudspeaker. Approximately how much do you measure $100\,\mathrm{m}$ from the loudspeaker (without reflections)?
- $10\,\mathrm{dB}$
~ You do not divide decibels by the distance. Ten times the distance reduces the intensity by a factor of $100$, that is $-20\,\mathrm{dB}$.
- $90\,\mathrm{dB}$
~ This would be true if the intensity decreased only ten times. But it decreases with the square of the distance, so a hundred times.
+ $80\,\mathrm{dB}$
> Ten times as far means $10^2 = 100$ times smaller intensity, that is twice $10\,\mathrm{dB}$: $100\,\mathrm{dB} - 20\,\mathrm{dB} = 80\,\mathrm{dB}$.

? Why would an astronaut not hear the explosion of a spaceship that he sees $1\,\mathrm{km}$ away in space?
- Because sound travels too slowly and has not reached him yet.
~ The sound would never arrive, no matter how long he waited: there is no matter in space for it to travel through.
+ Because sound needs matter, and there is almost none in space.
- Because at $1\,\mathrm{km}$ the intensity has already fallen below the threshold of hearing.
~ The intensity does decrease with distance, but here there is no sound at all, because there is no air to be compressed and rarefied.
> Sound is a wave in matter. Light also travels through empty space, so we see the explosion but do not hear it.

? A siren emits $600\,\mathrm{Hz}$, but you hear $640\,\mathrm{Hz}$. The speed of sound is $340\,\mathrm{m/s}$. What is the vehicle doing?
- moving away at a speed of about $21\,\mathrm{m/s}$
~ The frequency heard is higher than the one emitted, so the crests are closer together: the vehicle is approaching.
+ approaching at a speed of about $21\,\mathrm{m/s}$
- approaching at a speed of about $23\,\mathrm{m/s}$
~ This is the formula for a moving observer, $\nu' = \nu\,\frac{c + u}{c}$. Here it is the source that moves, so $\nu' = \nu\,\frac{c}{c - v}$ applies.
> $v = c\left(1 - \dfrac{\nu}{\nu'}\right) = 340\,\mathrm{m/s} \cdot \left(1 - \dfrac{600}{640}\right) \approx 21\,\mathrm{m/s}$.

? Astronomers notice that every $4$ days the light of a star shifts alternately to the blue and back to the red. What do they conclude?
- The star heats up and cools down every $4$ days.
~ Colour does show temperature too, but a regular shift back and forth is a sign of motion: the Doppler effect.
- The star is approaching us at a constant speed.
~ A steady approach would give a constant shift to the blue, not an alternating one.
+ The star is being made to wobble by a planet that orbits it in $4$ days.
> When the star moves towards us, its light is shifted to the blue, when it moves away, to the red. A regular alternation means circular motion caused by an invisible companion.

? The sound intensity of a vacuum cleaner is $1.0\cdot10^{-5}\,\mathrm{W/m^2}$. What is the intensity level in decibels?
= 70 dB | 0.5
~ 7 | You forgot to multiply by $10\,\mathrm{dB}$: $L = 10\,\mathrm{dB} \cdot \log \dfrac{j}{j_0}$.
~ -50 | You have to divide the intensity by $j_0 = 10^{-12}\,\mathrm{W/m^2}$ before taking the logarithm.
> $L = 10\,\mathrm{dB} \cdot \log \dfrac{1.0\cdot10^{-5}}{10^{-12}} = 10\,\mathrm{dB} \cdot \log 10^{7} = 70\,\mathrm{dB}$.

? An ambulance with an $800\,\mathrm{Hz}$ siren is moving away from you at a speed of $20\,\mathrm{m/s}$. The speed of sound is $340\,\mathrm{m/s}$. What frequency do you hear? (To the nearest hertz.)
= 756 Hz | 1
~ 850 | This is what you would hear if the ambulance were approaching. When it is moving away, the denominator is $c + v$.
~ 753 | This is the equation for a moving observer. Here it is the source that moves: $\nu' = \nu\,\dfrac{c}{c + v}$.
> $\nu' = \nu\,\dfrac{c}{c + v} = 800\,\mathrm{Hz} \cdot \dfrac{340}{360} \approx 756\,\mathrm{Hz}$. The note is lower because the source is moving away.

? A projectile flies at a speed of $850\,\mathrm{m/s}$, and the speed of sound is $340\,\mathrm{m/s}$. What is the angle $\alpha$ between the surface of the Mach cone and the direction of motion? (In degrees to one decimal place.)
= 23.6 ° | 0.3
~ 66.4 | This is the angle whose cosine is $\dfrac{c}{v}$. The formula sheet gives $\sin\alpha = \dfrac{c}{v}$.
~ 21.8 | The relation is a sine, not a tangent: $\sin\alpha = \dfrac{c}{v}$.
~ 47.2 | This is the full opening angle of the cone. You measure the angle $\alpha$ from the direction of motion to the surface.
> $\sin\alpha = \dfrac{340}{850} = 0.40$, so $\alpha \approx 23.6°$. A faster source has a narrower cone.

:::simboli
j | sound intensity | j = \dfrac{P}{S} | W/m^2 | power per unit area
P | sound power of the source | | W
S | surface area of the sphere | S = 4\pi r^2 | m^2
r | distance from the source | | m
L | intensity level | L = 10\,\mathrm{dB} \cdot \log \dfrac{j}{j_0} | dB
j_0 | threshold of hearing | | W/m^2 | $10^{-12}\,\mathrm{W/m^2}$
L_1 | level in the classroom | | dB
L_2 | level at the concert | | dB
j_1 | intensity in the classroom | | W/m^2
j_2 | intensity at the concert | | W/m^2
\nu | frequency of the source | | Hz
\nu' | frequency heard | | Hz
\nu'_1 | frequency heard when approaching | | Hz
\nu'_2 | frequency heard when moving away | | Hz
\Delta\nu | drop of the note as the helicopter flies past | \Delta\nu = \nu'_1 - \nu'_2 | Hz
c | speed of sound | | m/s | determined by the substance
c_\mathrm{M} | speed of sound on Mars | | m/s
c_\mathrm{Z} | speed of sound on Earth | | m/s
v | speed of the source | | m/s
u | speed of the observer | | m/s
\lambda | wavelength | \lambda = \dfrac{c}{\nu} | m | distance between neighbouring crests
t_0 | period | t_0 = \dfrac{1}{\nu} | s | time between two crests
\alpha | angle of the Mach cone | \sin\alpha = \dfrac{c}{v} | ^\circ | between its surface and the direction of motion
h | height of the plane | | m
d | horizontal distance from the plane to the observer | d = \dfrac{h}{\tan\alpha} | m
:::
