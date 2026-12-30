---
izvirnik: 39193864e259
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle before you calculate anything. Two astronauts are standing on the Moon a metre apart. One shouts, the other hears nothing. But when he speaks into the radio in his helmet, mission control on Earth, $384\,000\,\mathrm{km}$ away, hears him after just over a second. What carries his voice through empty space, where sound cannot travel? And why a second?

Think about it, then read on. The answer is the same as if you ask how the light of the Sun and the stars reaches us. All of this is **electromagnetic waves**. Without them there would be no radio, no mobile phones and no astronomy, since almost everything we learn about space comes from the waves that reach us.

## Razlaga

You already know sound: a loudspeaker vibrates, the air is compressed and rarefied, and the disturbance spreads from molecule to molecule. We will get to know electromagnetic waves by comparing them with sound and looking for the differences.

**What oscillates.** In sound, the particles of a substance oscillate. In an electromagnetic wave, no substance oscillates; what oscillates is the **electric field** $\vec E$ and the **magnetic field** $\vec B$. A field does not need a carrier, so such a wave also travels through a **vacuum**, the empty space between the Earth and the Moon.

**How the field carries “itself” forward.** From the lesson on induction you know that a changing magnetic field creates a voltage, and so an electric field. The reverse is also true: a changing electric field creates a magnetic field. A changing magnetic field thus creates an electric one, which in turn creates a magnetic one, and the disturbance spreads. No particle needs to be pushed.

**How it is produced.** A charge at rest has only a constant electric field. A charge moving uniformly also has a constant magnetic field. A wave is produced only when the charge **oscillates** (moves with acceleration). This is how a transmitting antenna works: electrons oscillate back and forth along it because they are driven by an oscillating circuit with natural frequency $\nu_0$. The antenna radiates waves with the same frequency. Light is radiated by oscillating electrons in atoms, for example in the hot surface of the Sun.

**Direction of oscillation.** Sound in air is a longitudinal wave: the particles oscillate in the direction of propagation. In an electromagnetic wave, $\vec E$ and $\vec B$ are perpendicular to each other and both are perpendicular to the direction of propagation. An electromagnetic wave is therefore **transverse**, like a wave on a rope.

:::premisli
Why can astronauts on the Moon see each other but not hear each other? Use the word “substance” in your answer.
---
Sound is the oscillation of a substance, and without air there is nothing to oscillate. Light is the oscillation of an electric and a magnetic field, which does not need a substance, so it gets from one to the other through a vacuum as well.
:::

**Speed.** Sound in air travels at about $340\,\mathrm{m/s}$. Every electromagnetic wave in a vacuum travels at the **speed of light**

$$c = 3.00\cdot10^{8}\,\mathrm{m/s}$$

This is $300\,000\,\mathrm{km}$ in a second, almost a million times faster than sound. It was first estimated by Ole Rømer in 1676: the eclipses of Jupiter's moon Io were late when Jupiter was further from the Earth, because the light needed more time for the longer path. The speed $c$ is the same for all colours and for all types of electromagnetic waves.

**The same relation as for sound.** Every wave advances by one **wavelength** $\lambda$ in one period; this is the distance between two neighbouring crests. For an electromagnetic wave in a vacuum, the speed is always $c$:

$$c = \lambda \nu$$

Here $\nu$ is the **frequency**, the number of oscillations per second.

:::premisli
A transmitter doubles its frequency. What happens to the wavelength and what happens to the speed of the waves in a vacuum?
---
The speed stays $c$, because it is the same for all electromagnetic waves. Since the product $\lambda \nu$ is constant, the wavelength halves. The crests are closer together but travel just as fast.
:::

The comparison with sound in one place:

| property | sound in air | electromagnetic waves |
|---|---|---|
| what oscillates | particles of a substance | the fields $\vec E$ and $\vec B$ |
| in a vacuum | does not travel | travel |
| type | longitudinal | transverse |
| speed | about $340\,\mathrm{m/s}$ | $3.00\cdot10^{8}\,\mathrm{m/s}$ |
| relation | $v = \lambda \nu$ | $c = \lambda \nu$ |

**The spectrum.** Radio waves, microwaves, light and X-rays are the same thing with different wavelengths. Arranged by wavelength, they form the **electromagnetic spectrum**. Our eye detects only a narrow band from about $380\,\mathrm{nm}$ (violet) to $750\,\mathrm{nm}$ (red); $1\,\mathrm{nm} = 10^{-9}\,\mathrm{m}$. Astronomers observe the sky in all bands, because each shows different phenomena:

| region | wavelength | example from space |
|---|---|---|
| radio waves | above $30\,\mathrm{cm}$ | pulsars, radio galaxies |
| microwaves | $1\,\mathrm{mm}$ to $30\,\mathrm{cm}$ | background radiation from the young universe |
| infrared light | $750\,\mathrm{nm}$ to $1\,\mathrm{mm}$ | young stars in clouds of dust |
| visible light | $380$ to $750\,\mathrm{nm}$ | the Sun, stars, planets |
| ultraviolet light | $10$ to $380\,\mathrm{nm}$ | hot blue stars |
| X-rays | $0.01$ to $10\,\mathrm{nm}$ | hot gas around black holes |
| gamma rays | below $0.01\,\mathrm{nm}$ | explosions of stars |

Going down the table, the wavelength decreases and the frequency increases. A higher frequency also means more energy in each packet (photon) that the wave gives to matter: that is why UV light burns skin and radio waves do not. The Earth's atmosphere stops most of the UV light, X-rays and gamma rays, so telescopes for these regions are sent into space.

In the simulation below, “Electromagnetic spectrum”, move the slider from radio waves towards gamma rays. Watch how the waveform gets denser and how the frequency increases as the wavelength decreases. Find the wavelength at which visible light begins.

## Rešeni primeri

### Example 1 (easier): the hydrogen line

Cold hydrogen between the stars emits waves with a wavelength of $21.1\,\mathrm{cm}$. Astronomers pick them up with radio telescopes and so draw a map of our Galaxy. What is the frequency of these waves?

**Podatki:** $\lambda = 21.1\,\mathrm{cm} = 0.211\,\mathrm{m}$, $c = 3.00\cdot10^{8}\,\mathrm{m/s}$
**Iščemo:** the frequency $\nu$

:::formula
From $c = \lambda \nu$ it follows that $\nu = \dfrac{c}{\lambda}$.
:::

**Rešitev:**

1. We convert centimetres to metres so that the units match $c$: $21.1\,\mathrm{cm} = 0.211\,\mathrm{m}$.
2. $\nu = \dfrac{3.00\cdot10^{8}\,\mathrm{m/s}}{0.211\,\mathrm{m}} \approx 1.42\cdot10^{9}\,\mathrm{Hz}$.
3. Answer: the frequency is $1.42\,\mathrm{GHz}$. This is already in the microwave band, somewhat below the Wi-Fi frequency ($2.4\,\mathrm{GHz}$).

### Example 2: light that is eight minutes old

The Earth is $1.50\cdot10^{11}\,\mathrm{m}$ away from the Sun. How long does light take to travel from the Sun to us?

**Podatki:** $d = 1.50\cdot10^{11}\,\mathrm{m}$, $c = 3.00\cdot10^{8}\,\mathrm{m/s}$
**Iščemo:** the time $t$

:::formula
Light moves uniformly: $t = \dfrac{d}{c}$
:::

**Rešitev:**

1. $t = \dfrac{1.50\cdot10^{11}\,\mathrm{m}}{3.00\cdot10^{8}\,\mathrm{m/s}} = 500\,\mathrm{s}$.
2. We convert to minutes so that the time is easier to imagine: $500\,\mathrm{s} = 8\,\mathrm{min}\ 20\,\mathrm{s}$.
3. Answer: light takes $8$ minutes and $20$ seconds to reach us. We see the Sun as it was eight minutes ago.

### Example 3 (harder): a laser to the Moon

The astronauts of the Apollo missions left mirrors on the Moon. From an observatory on Earth we send a short laser flash towards a mirror; the reflected flash returns after $2.56\,\mathrm{s}$. How far away is the Moon?

**Podatki:** time there and back $t = 2.56\,\mathrm{s}$, $c = 3.00\cdot10^{8}\,\mathrm{m/s}$
**Iščemo:** the distance $d$ to the Moon

:::formula
The path there and back is $2d = c t$, so $d = \dfrac{c t}{2}$.
:::

**Rešitev:**

1. In time $t$ light travels a distance of $c t = 3.00\cdot10^{8}\,\mathrm{m/s} \cdot 2.56\,\mathrm{s} = 7.68\cdot10^{8}\,\mathrm{m}$.
2. This is the path to the Moon and back, so we halve it: $d = 3.84\cdot10^{8}\,\mathrm{m}$.
3. Answer: the Moon is $3.84\cdot10^{8}\,\mathrm{m}$ or $384\,000\,\mathrm{km}$ away. A signal from the Moon therefore reaches the Earth after $1.28\,\mathrm{s}$; this is the “just over a second” from the opening puzzle.

### Example 4: your turn

A rover on Mars sends data to Earth using radio waves with a frequency of $8.4\,\mathrm{GHz}$. At that moment Mars is $2.25\cdot10^{11}\,\mathrm{m}$ away. What is the wavelength of the signal and how long does the signal travel?

**Podatki:** $\nu = 8.4\,\mathrm{GHz} = 8.4\cdot10^{9}\,\mathrm{Hz}$, $d = 2.25\cdot10^{11}\,\mathrm{m}$, $c = 3.00\cdot10^{8}\,\mathrm{m/s}$
**Iščemo:** the wavelength $\lambda$ and the travel time $t$

:::formula
$\lambda = \dfrac{c}{\nu}$ and $t = \dfrac{d}{c}$
:::

**Rešitev:**

1. $\lambda = \dfrac{3.00\cdot10^{8}\,\mathrm{m/s}}{8.4\cdot10^{9}\,\mathrm{Hz}} \approx 0.036\,\mathrm{m} = 3.6\,\mathrm{cm}$, so these are microwaves.
2. Calculate the time yourself and convert it to minutes, then check:

:::premisli
How long does the signal from Mars travel?
---
$t = \dfrac{2.25\cdot10^{11}\,\mathrm{m}}{3.00\cdot10^{8}\,\mathrm{m/s}} = 750\,\mathrm{s} = 12.5\,\mathrm{min}$. This is why the rover cannot be driven “live”: a command from Earth reaches Mars only after twelve and a half minutes.
:::

## Pogoste napake

Most mistakes come from treating electromagnetic waves like sound even where they differ from it.

- **“A wave needs a substance to travel through.”** This is what you think if you reason from sound; people once searched for an invisible “ether” for this reason. An electromagnetic wave is the oscillation of two fields that create each other, so it travels through a vacuum as well. The proof is every star you see.
- **Higher frequency, higher speed.** A student thinks that a wave that oscillates faster also travels faster. In a vacuum, all electromagnetic waves have speed $c$. A higher frequency only means a shorter wavelength.
- **Radio waves are not light.** Because we cannot see them, they seem to be something else. They are the same electromagnetic waves as light, only with a longer wavelength, and they also travel at speed $c$.
- **Longer wavelength, more energy.** A longer wave seems “bigger” and therefore stronger. The opposite is true: waves with a higher frequency, and so a shorter wavelength, have more energy in each packet (photon). That is why UV light, X-rays and gamma rays are dangerous and radio waves are not.
- **An inverted formula or a forgotten prefix.** $\lambda = \dfrac{\nu}{c}$ is not valid; check the unit: $\dfrac{\mathrm{m/s}}{\mathrm{Hz}} = \mathrm{m}$. Before calculating, convert $\mathrm{nm}$, $\mathrm{cm}$, $\mathrm{MHz}$ and $\mathrm{GHz}$ to base units.

## Povzetek

- An electromagnetic wave is a wave of the electric and magnetic fields; a changing magnetic field creates an electric one and vice versa.
- It is produced when charges oscillate: in an antenna driven by an oscillating circuit, or in atoms.
- It is transverse: $\vec E$ and $\vec B$ are perpendicular to each other and to the direction of propagation.
- It also travels through a vacuum; there every electromagnetic wave has the speed $c = 3.00\cdot10^{8}\,\mathrm{m/s}$.
- The relation $c = \lambda \nu$ holds: a higher frequency means a shorter wavelength.
- The spectrum starting from the longest waves: radio waves, microwaves, infrared, visible ($380$–$750\,\mathrm{nm}$), ultraviolet, X-rays, gamma rays. A higher frequency means more energy in each photon.
- Travel time of a signal: $t = \dfrac{d}{c}$; for a reflection, the path is doubled.

## Drugače: Na sliki

Imagine you are standing on a long straight street and a wave is travelling along it directly away from you.

- The electric field oscillates **up and down**, like a wave on a rope that you are shaking.
- The magnetic field oscillates **left and right**, horizontally and perpendicular to the direction of the street.
- The two oscillations are in step: where $\vec E$ is greatest, $\vec B$ is greatest too; where one is zero, so is the other.
- The whole pattern slides along the street at speed $c$.

Draw the spectrum as a single wavelength axis reaching from a tiny part of an atom to kilometres. The axis should be logarithmic: each division means waves ten times longer. The whole spectrum takes up more than sixteen divisions, while visible light takes up not even half of one. On the right are long radio waves with a low frequency, on the left short gamma rays with a high one.

## Drugače: Iz vsakdanjega življenja

Electromagnetic waves surround you all day, just with different wavelengths:

- **A car radio** tuned to a station at $100\,\mathrm{MHz}$ picks up waves $3\,\mathrm{m}$ long. That is why a car antenna is about a metre long: comparable with the wavelength.
- **A microwave oven** heats at $2.45\,\mathrm{GHz}$, with waves about $12\,\mathrm{cm}$ long. The mesh on the door has holes much smaller than that, so it does not let microwaves through, but it does let light (a few hundred nanometres) through.
- **A remote control** shines with infrared light. The eye cannot see it, but a phone camera shows it as flickering.
- **Lightning and thunder** occur at the same time. You see the lightning almost at once, but you hear the thunder only after a few seconds, because sound travels almost a million times more slowly than light. For every $3$ seconds of delay, the lightning is about a kilometre away.

## Preveri se

? What is true of electromagnetic waves?
- They travel only through matter, just like sound.
~ This is a property of sound. An electromagnetic wave is an oscillation of fields, so it also travels through a vacuum; this is how starlight reaches us.
+ In a vacuum, all electromagnetic waves have the same speed, from radio waves to gamma rays.
- Radio waves are faster than light because they have a longer wavelength.
~ The wavelength does not affect the speed in a vacuum: $c = 3.00\cdot10^{8}\,\mathrm{m/s}$ holds for all of them.
- The electric and magnetic fields oscillate in the direction of propagation.
~ This is how particles oscillate in sound (a longitudinal wave). An electromagnetic wave is transverse.
> The speed $c$ is common to all electromagnetic waves in a vacuum; they differ only in wavelength and frequency.

? A radio station broadcasts at a frequency of $100\,\mathrm{MHz}$. What is the wavelength?
- $0.33\,\mathrm{m}$
~ This is $\dfrac{\nu}{c}$, the inverted formula. Check the unit: $\dfrac{\mathrm{Hz}}{\mathrm{m/s}}$ is not a metre.
+ $3\,\mathrm{m}$
- $3\,\mathrm{km}$
~ Wrong prefix: mega means $10^{6}$, not $10^{3}$. This is what you get for $100\,\mathrm{kHz}$.
- $3\cdot10^{16}\,\mathrm{m}$
~ This is $c \cdot \nu$. You get the wavelength by dividing: $\lambda = \dfrac{c}{\nu}$.
> $\lambda = \dfrac{c}{\nu} = \dfrac{3.00\cdot10^{8}\,\mathrm{m/s}}{1.00\cdot10^{8}\,\mathrm{Hz}} = 3.0\,\mathrm{m}$.

? For green light with a frequency of $6.0\cdot10^{14}\,\mathrm{Hz}$, a student wrote: $\lambda = \dfrac{\nu}{c} = 2.0\cdot10^{6}\,\mathrm{m}$. Where is the mistake?
- The mistake is in the speed: for green light he should have used a speed lower than $c$.
~ In a vacuum, all colours have the same speed $c$. The mistake is elsewhere.
+ The formula is inverted: the correct one is $\lambda = \dfrac{c}{\nu}$, which gives $5.0\cdot10^{-7}\,\mathrm{m} = 500\,\mathrm{nm}$.
- There is no mistake, light really does have such long waves.
~ $2000\,\mathrm{km}$ is far outside the visible range ($380$–$750\,\mathrm{nm}$). The result itself already shows that something is wrong.
- He should first have converted the frequency to $\mathrm{MHz}$.
~ We put base units into the formula, so Hz. Converting to MHz would only spoil the result.
> From $c = \lambda \nu$ it follows that $\lambda = \dfrac{c}{\nu} = \dfrac{3.0\cdot10^{8}}{6.0\cdot10^{14}}\,\mathrm{m} = 5.0\cdot10^{-7}\,\mathrm{m}$, which really is in the visible range.

? An X-ray telescope in space and a radio telescope on Earth are observing the same galaxy. How do the waves they detect compare?
+ X-rays have a shorter wavelength and a higher frequency; the speed of both is the same.
- X-rays have a higher frequency and therefore a higher speed.
~ The frequency does not affect the speed in a vacuum. A higher frequency only means a shorter wavelength.
- Radio waves have a longer wavelength and also a higher frequency.
~ Since $\lambda \nu = c$ is constant, a longer wavelength means a lower frequency, not a higher one.
- Radio waves are not electromagnetic waves, so they travel more slowly.
~ Radio waves are electromagnetic waves like light, only with a longer wavelength.
> Both waves travel at speed $c$. X-rays are on the short-wavelength, high-frequency side of the spectrum, radio waves on the opposite side.

? Lightning strikes $1\,\mathrm{km}$ away from you. After what time do you see the flash and after what time do you hear the thunder? The speed of sound is $340\,\mathrm{m/s}$.
- Both at the same time, because they occur at the same time.
~ They do occur at the same time, but they travel at very different speeds.
- The thunder first, because the sound is loud and strong.
~ Loudness does not affect speed. Sound is almost a million times slower than light.
+ The flash after about $3\,\mu\mathrm{s}$, the thunder after about $3\,\mathrm{s}$.
- The flash after about $3\,\mathrm{s}$, the thunder after about $3\,\mu\mathrm{s}$.
~ You swapped the speeds. Light covers a kilometre in millionths of a second.
> Light: $t = \dfrac{1000\,\mathrm{m}}{3.00\cdot10^{8}\,\mathrm{m/s}} \approx 3.3\cdot10^{-6}\,\mathrm{s}$. Sound: $t = \dfrac{1000\,\mathrm{m}}{340\,\mathrm{m/s}} \approx 2.9\,\mathrm{s}$. We see the flash practically at once.

? A microwave oven operates at a frequency of $2.45\,\mathrm{GHz}$. What is the wavelength of the microwaves? Enter the result in centimetres to one decimal place.
= 12.2 cm | 0.1
~ 0.122 | This is the result in metres. Convert it to centimetres.
~ 8.17 | You inverted the formula: $\lambda = \dfrac{c}{\nu}$, not $\dfrac{\nu}{c}$.
> $\lambda = \dfrac{c}{\nu} = \dfrac{3.00\cdot10^{8}\,\mathrm{m/s}}{2.45\cdot10^{9}\,\mathrm{Hz}} \approx 0.122\,\mathrm{m} = 12.2\,\mathrm{cm}$.

? A radar at an airport sends out a short pulse of waves. The reflection from a plane returns after $0.20\,\mathrm{ms}$. How far away is the plane? Enter the result in kilometres.
= 30 km | 0.1
~ 60 | This is the path there and back. The distance to the plane is only half of it.
~ 30000 | This is the distance in metres. Convert it to kilometres.
> The waves travel $c t = 3.00\cdot10^{8}\,\mathrm{m/s} \cdot 2.0\cdot10^{-4}\,\mathrm{s} = 6.0\cdot10^{4}\,\mathrm{m}$ there and back, so $d = \dfrac{c t}{2} = 3.0\cdot10^{4}\,\mathrm{m} = 30\,\mathrm{km}$.

:::simboli
c | speed of light in a vacuum | c = \lambda \nu | m/s | $3.00\cdot10^{8}\,\mathrm{m/s}$ for all EM waves
\lambda | wavelength | \lambda = \frac{c}{\nu} | m | distance between two neighbouring crests
\nu | frequency | \nu = \frac{c}{\lambda} | Hz | number of oscillations per second
\nu_0 | natural frequency of the oscillating circuit | | Hz | the antenna radiates with this frequency
v | speed of sound | v = \lambda \nu | m/s | about $340\,\mathrm{m/s}$ in air
t | travel time of the signal | t = \frac{d}{c} | s
d | distance | | m | for a reflection, the path is $2d$
\vec E | electric field strength | | V/m
\vec B | magnetic flux density | | T
:::
