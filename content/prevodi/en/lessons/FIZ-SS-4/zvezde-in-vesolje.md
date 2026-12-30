---
izvirnik: 2d125283b4a5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At noon in July, about $1000\,\mathrm{W}$ falls on every square metre of a rooftop solar power plant, as much as an iron uses. Above the atmosphere, where clouds and air hold nothing back, it is $1360\,\mathrm{W}$ per square metre. And that from a body $150$ million kilometres away.

How much power, then, does the whole Sun radiate? How do we know that its surface is at almost $6000\,\mathrm{K}$, if nobody has ever taken a thermometer there? And what has kept it hot for billions of years?

Light carries all the answers. From the colour of a star we read its temperature, from the temperature and size its power, and from the power how much hydrogen it processes in its core every second. The same physics is used by weather satellites, which measure the temperature of clouds and the sea from invisible infrared radiation.

## Razlaga

**1. Colour reveals temperature.** Every body radiates, including you and the ground beneath you. The hotter it is, the more it radiates, and the colour of its light is different too. For a few bodies the wavelength $\lambda_{\max}$ at which they radiate most strongly has been measured:

| body | $T$ [K] | $\lambda_{\max}$ [nm] | colour |
|---|---|---|---|
| ground on Earth | 288 | 10 100 | infrared |
| glowing hotplate | 1000 | 2900 | dark red |
| Sun | 5800 | 500 | yellowish white |
| Sirius | 9900 | 293 | bluish white |

In each row multiply $\lambda_{\max}$ by $T$. Every time you get roughly the same number, about $2.9\cdot10^{6}\,\mathrm{nm\,K}$. This pattern is called **Wien's law**:

$$\lambda_{\max} T = k_\mathrm{W}$$

Since $1\,\mathrm{nm} = 10^{-9}\,\mathrm{m}$, the constant in metres is $k_\mathrm{W} = 2.90\cdot10^{-3}\,\mathrm{m\,K}$. A hotter body radiates most strongly at a shorter wavelength. That is why red stars are the coolest and blue ones the hottest. The ground and clouds radiate at around $10\,\mu\mathrm{m}$ ($10\,000\,\mathrm{nm}$), in the infrared, which the eye cannot see but a satellite camera can detect.

:::premisli
You switch off a hotplate on the cooker. How does its colour change as it cools? Why can you no longer see it glow in the end, yet still feel with your palm that it gives off heat?
---
As it cools, $\lambda_{\max}$ increases: the colour goes from orange towards dark red and then into the infrared. The eye does not detect infrared radiation, but the skin feels it as heat. The hotplate still radiates, just no longer visibly.
:::

**2. How much a square metre radiates.** The power radiated by $1\,\mathrm{m^2}$ of surface is the **energy flux density** $j$, measured in $\mathrm{W/m^2}$. Look at the measurements for a body at three temperatures:

| $T$ [K] | $j$ [W/m²] |
|---|---|
| 300 | 459 |
| 600 | 7350 |
| 1200 | 118 000 |

When we double the temperature, $j$ does not grow twofold but $\dfrac{7350}{459} \approx 16$-fold. At the next doubling it is again $16$-fold. Since $16 = 2^4$, $j$ is proportional to the fourth power of the temperature. This is **Stefan's law**:

$$j = \sigma T^4$$

The **Stefan constant** is $\sigma = 5.67\cdot10^{-8}\,\mathrm{W/(m^2\,K^4)}$. The temperature is always in kelvins. The law holds for a “black body”, which absorbs all the light that falls on it; stars are very similar to one.

**3. The luminosity of a star.** The **luminosity** $L$ (also called radiant power) is the total power the star radiates in all directions, in watts. A star is a sphere with surface area $4\pi R^2$, and each square metre radiates $\sigma T^4$:

$$L = 4\pi R^2 \sigma T^4$$

Luminosity therefore depends on the temperature and on the radius. A large cool star can have a greater luminosity than a small hot one.

Astronomers plot stars on an **HR diagram**: temperature horizontally (hot on the left), luminosity vertically. Most stars lie on a diagonal band, the **main sequence**; at the top right are the large cool **red giants**, at the bottom left the small hot **white dwarfs**. Try it in the simulation below (“Stars on the HR diagram”): set the temperature to $3500\,\mathrm{K}$ and increase the radius with the other slider. The star keeps its colour but climbs up the diagram.

:::premisli
Two stars have the same temperature, but one has a radius ten times larger. How many times greater is its luminosity? And a red giant with half the Sun's temperature but a hundred times its radius: does it radiate more or less than the Sun?
---
With a radius ten times larger, $100$ times, because luminosity is proportional to $R^2$. For the giant, the radius brings $100^2 = 10\,000$ times more, and the lower temperature $2^4 = 16$ times less. Altogether it radiates about $600$ times more than the Sun: size beats coolness.
:::

**4. Light spreads out.** Far from the star, the luminosity is distributed over a sphere of radius $d$, which is the distance to the star:

$$j = \frac{L}{4\pi d^2}$$

Twice as far away, the flux density is four times smaller. How bright a star appears in the sky therefore depends on its luminosity and on its distance.

**5. What heats the stars: fusion.** The Sun has been radiating almost $4\cdot10^{26}\,\mathrm{W}$ for $4.6$ billion years. Chemical burning would have exhausted it in a few thousand years. In the Sun's core it is about $15$ million kelvins. There, hydrogen nuclei (protons) are so fast that they overcome electrical repulsion and join together. We call this **nuclear fusion**, or simply **fusion**, the opposite of the fission in a nuclear power plant. In several steps, four hydrogen nuclei form one helium nucleus, together with two positrons ($\mathrm{e^+}$) and two neutrinos ($\nu$):

$$4\,{}^{1}\mathrm{H} \rightarrow {}^{4}\mathrm{He} + 2\,\mathrm{e^+} + 2\,\nu$$

The mass of four hydrogen atoms is $4.031\,30\,\mathrm{u}$, and that of a helium atom $4.002\,60\,\mathrm{u}$. The difference $0.028\,70\,\mathrm{u}$, which is $0.71\,\%$ of the mass, is released according to $E = m c^2$ as $26.7\,\mathrm{MeV}$ of energy. Main-sequence stars fuse hydrogen into helium in their cores. When it runs out, the Sun will swell into a red giant, and in the end a white dwarf will remain.

**6. Distances in the Universe.** Metres are too small for the Universe. We use:

| unit | in metres | what it means |
|---|---|---|
| a.e. | $1.50\cdot10^{11}$ | Earth–Sun distance |
| light year | $9.46\cdot10^{15}$ | the distance light travels in one year |
| parsec (pc) | $3.09\cdot10^{16}$ | approximately $3.26$ light years |

We measure the distance to nearby stars with **parallax**. Hold out your thumb and look at it alternately with your left and right eye: the thumb jumps relative to the background.

In half a year the Earth moves to the other side of its orbit, so a nearby star shifts slightly in the sky relative to very distant ones. Half of this shift is the parallax angle $p$. At $p = 1''$ (one arcsecond) the star is $1\,\mathrm{pc}$ away; the smaller the angle, the farther the star: $d = 1/p$ ($d$ in pc, $p$ in arcseconds).

The nearest star, Proxima Centauri, has a parallax of $0.768''$ and is $1.30\,\mathrm{pc}$, or $4.24$ light years, away. Our galaxy, the Milky Way, is about $100\,000$ light years across, and the neighbouring Andromeda galaxy is $2.5$ million light years away.

**7. From a star to a cluster of galaxies.** Stars rarely live alone. A group of stars that formed at the same time from the same cloud and are held together by gravity is a **star cluster**. An **open cluster**, for example the Pleiades, has a few hundred to a few thousand young stars. A **globular cluster** is a dense ball of a hundred thousand or more very old stars. Clusters are part of a galaxy. A **galaxy** is a much larger system: the Milky Way has about $10^{11}$ stars, plus gas and dust. Galaxies gather together too: in groups and in **galaxy clusters** with a hundred to several thousand galaxies. The Milky Way and Andromeda are in the Local Group; the nearest large cluster is the Virgo Cluster, about $50$ million light years away. In order of size: star, star cluster, galaxy, galaxy cluster.

## Rešeni primeri

### Example 1: the temperature of Betelgeuse

The reddish star Betelgeuse in Orion radiates most strongly at a wavelength of $830\,\mathrm{nm}$. What is the temperature of its surface?

**Podatki:** $\lambda_{\max} = 830\,\mathrm{nm} = 8.30\cdot10^{-7}\,\mathrm{m}$, $k_\mathrm{W} = 2.90\cdot10^{-3}\,\mathrm{m\,K}$
**Iščemo:** the temperature $T$

:::formula
Wien's law: $\lambda_{\max} T = k_\mathrm{W}$, so $T = \dfrac{k_\mathrm{W}}{\lambda_{\max}}$
:::

**Rešitev:**

1. Convert nanometres to metres, because $k_\mathrm{W}$ is in $\mathrm{m\,K}$: $830\,\mathrm{nm} = 8.30\cdot10^{-7}\,\mathrm{m}$.
2. $T = \dfrac{2.90\cdot10^{-3}}{8.30\cdot10^{-7}} \approx 3490\,\mathrm{K}$.
3. Answer: the surface of Betelgeuse is at about $3500\,\mathrm{K}$, much less than the Sun's $5800\,\mathrm{K}$; that is why it is reddish.

### Example 2: the Sun's luminosity from a measurement above the atmosphere

A satellite above the atmosphere measures that $1360\,\mathrm{W}$ falls on every square metre facing the Sun. The Sun is $1.50\cdot10^{11}\,\mathrm{m}$ away. What is the luminosity of the Sun?

**Podatki:** $j_0 = 1360\,\mathrm{W/m^2}$, $d = 1.50\cdot10^{11}\,\mathrm{m}$
**Iščemo:** the luminosity $L$

:::formula
$j_0 = \dfrac{L}{4\pi d^2}$, so $L = 4\pi d^2 j_0$
:::

**Rešitev:**

1. All the Sun's power passes through an imaginary sphere of radius $d$. Its surface area is $4\pi d^2 = 4\pi \cdot (1.50\cdot10^{11})^2 \approx 2.827\cdot10^{23}\,\mathrm{m^2}$.
2. Each square metre of this sphere receives $j_0$: $L = 2.827\cdot10^{23} \cdot 1360 \approx 3.845\cdot10^{26}\,\mathrm{W}$.
3. Answer: the luminosity of the Sun is approximately $3.85\cdot10^{26}\,\mathrm{W}$.

### Example 3: how we know how hot the Sun is

The luminosity of the Sun is $3.85\cdot10^{26}\,\mathrm{W}$ (example 2), and its radius is $6.96\cdot10^{8}\,\mathrm{m}$. What is the temperature of the Sun's surface? Does it agree with the colour of the Sun?

**Podatki:** $L = 3.85\cdot10^{26}\,\mathrm{W}$, $R = 6.96\cdot10^{8}\,\mathrm{m}$, $\sigma = 5.67\cdot10^{-8}\,\mathrm{W/(m^2\,K^4)}$, $k_\mathrm{W} = 2.90\cdot10^{-3}\,\mathrm{m\,K}$
**Iščemo:** the surface temperature $T$ and the wavelength $\lambda_{\max}$

:::formula
$j = \dfrac{L}{4\pi R^2}$, then from $j = \sigma T^4$ it follows that $T = \sqrt[4]{\dfrac{j}{\sigma}}$; as a check $\lambda_{\max} = \dfrac{k_\mathrm{W}}{T}$
:::

**Rešitev:**

1. Surface area of the Sun: $4\pi R^2 = 4\pi \cdot (6.96\cdot10^{8})^2 \approx 6.087\cdot10^{18}\,\mathrm{m^2}$.
2. Power per square metre of the surface: $j = \dfrac{3.85\cdot10^{26}}{6.087\cdot10^{18}} \approx 6.325\cdot10^{7}\,\mathrm{W/m^2}$.
3. Divide by $\sigma$: $\dfrac{j}{\sigma} = \dfrac{6.325\cdot10^{7}}{5.67\cdot10^{-8}} \approx 1.116\cdot10^{15}\,\mathrm{K^4}$.
4. Fourth root (the square root taken twice in a row): $T = \sqrt[4]{1.116\cdot10^{15}} \approx 5780\,\mathrm{K}$.
5. Check with Wien's law: $\lambda_{\max} = \dfrac{2.90\cdot10^{-3}}{5780} \approx 5.02\cdot10^{-7}\,\mathrm{m}$, that is $502\,\mathrm{nm}$, the middle of the visible spectrum.
6. Answer: the surface of the Sun is at about $5780\,\mathrm{K}$; its radiation is strongest at $502\,\mathrm{nm}$, which agrees with its yellowish-white light.

### Example 4 – now you: how much mass the Sun loses

The Sun radiates $3.85\cdot10^{26}\,\mathrm{W}$. By how much does its mass decrease every second? How much hydrogen must it fuse every second if $0.71\,\%$ of the mass of the hydrogen is converted into energy?

**Podatki:** $L = 3.85\cdot10^{26}\,\mathrm{W}$, $t = 1\,\mathrm{s}$, $c = 3.00\cdot10^{8}\,\mathrm{m/s}$, fraction $0.71\,\% = 0.0071$
**Iščemo:** the mass loss $\Delta m$ in one second and the mass of fused hydrogen $m_\mathrm{H}$

:::formula
$E = L t = \Delta m\, c^2$, so $\Delta m = \dfrac{L t}{c^2}$; then $m_\mathrm{H} = \dfrac{\Delta m}{0.0071}$
:::

**Rešitev:**

1. In one second the Sun radiates $E = L t = 3.85\cdot10^{26}\,\mathrm{J}$.
2. The square of the speed of light: $c^2 = (3.00\cdot10^{8})^2 = 9.00\cdot10^{16}\,\mathrm{m^2/s^2}$.
3. Do the division yourself: first $\Delta m$, and from it $m_\mathrm{H}$.

:::premisli
What are $\Delta m = \dfrac{3.85\cdot10^{26}\,\mathrm{J}}{9.00\cdot10^{16}\,\mathrm{m^2/s^2}}$ and $m_\mathrm{H} = \dfrac{\Delta m}{0.0071}$?
---
$\Delta m \approx 4.28\cdot10^{9}\,\mathrm{kg}$, more than four million tonnes per second. The fused hydrogen: $m_\mathrm{H} \approx 6.0\cdot10^{11}\,\mathrm{kg}$, about $600$ million tonnes per second. The Sun is so massive that it will still have enough for about another five billion years.
:::

## Pogoste napake

- **“Red is hot, blue is cold.”** That is how taps are marked. With stars it is the other way round: by Wien's law a hotter body radiates at a shorter wavelength, so blue stars are the hottest.
- **“A star twice as hot radiates twice as much.”** We think that radiation is proportional to temperature. By Stefan's law it is proportional to $T^4$: twice the temperature means $16$ times the flux density.
- **Degrees Celsius in the formula.** The temperature in these laws is absolute, in kelvins. If for a surface at $5500\,^\circ\mathrm{C}$ you put in $5500$ instead of $5773\,\mathrm{K}$, then with $T^4$ you get a luminosity about $18\,\%$ too small; for cool bodies the error is even larger.
- **“A brighter star has a greater luminosity.”** Brightness in the sky is the flux density $j = \dfrac{L}{4\pi d^2}$, which also depends on distance. A nearby faint star can be brighter in the sky than a distant powerful one.
- **“A light year is a time.”** The name is misleading because of the word “year”. A light year is the distance light travels in one year, $9.46\cdot10^{15}\,\mathrm{m}$.

## Povzetek

- Wien's law: $\lambda_{\max} T = k_\mathrm{W}$, $k_\mathrm{W} = 2.90\cdot10^{-3}\,\mathrm{m\,K}$; red stars are cool, blue ones hot, the Sun is at about $5800\,\mathrm{K}$.
- Stefan's law: $j = \sigma T^4$, $\sigma = 5.67\cdot10^{-8}\,\mathrm{W/(m^2\,K^4)}$; $T$ always in kelvins.
- Luminosity is the total radiated power: $L = 4\pi R^2 \sigma T^4$; for the Sun $3.85\cdot10^{26}\,\mathrm{W}$. At a distance $d$: $j = \dfrac{L}{4\pi d^2}$.
- HR diagram: luminosity against temperature; main sequence, red giants, white dwarfs.
- In order of size: star, **star cluster** (open or globular), **galaxy**, **galaxy cluster**.
- Stars are heated by fusion: $4\,{}^{1}\mathrm{H} \rightarrow {}^{4}\mathrm{He}$, releasing $0.71\,\%$ of the mass, $26.7\,\mathrm{MeV}$ per helium nucleus; the Sun loses $4.3\cdot10^{9}\,\mathrm{kg}$ of mass per second.
- Distances: $1\,\mathrm{a.e.} \approx 1.50\cdot10^{11}\,\mathrm{m}$, $1$ light year $\approx 9.46\cdot10^{15}\,\mathrm{m}$, $1\,\mathrm{pc} \approx 3.26$ light years; parallax $d = 1/p$.

## Drugače: Korak za korakom s številkami

How do astronomers use three measurements to find out how big a star is that nobody can visit? Let us take Sirius.

1. **Distance from parallax.** The measured parallax is $p = 0.379''$. So $d = 1/0.379 \approx 2.64\,\mathrm{pc}$, which is $2.64 \cdot 3.09\cdot10^{16} \approx 8.16\cdot10^{16}\,\mathrm{m}$ or about $8.6$ light years.
2. **Luminosity from brightness.** On Earth we measure $j = 1.15\cdot10^{-7}\,\mathrm{W/m^2}$ from Sirius. The luminosity is $L = 4\pi d^2 j \approx 8.37\cdot10^{34}\,\mathrm{m^2} \cdot 1.15\cdot10^{-7}\,\mathrm{W/m^2} \approx 9.6\cdot10^{27}\,\mathrm{W}$, about $25$ times that of the Sun.
3. **Temperature from colour.** Sirius radiates most strongly at $293\,\mathrm{nm}$, so $T = \dfrac{2.90\cdot10^{-3}}{2.93\cdot10^{-7}} \approx 9900\,\mathrm{K}$.
4. **Power per square metre.** $\sigma T^4 = 5.67\cdot10^{-8} \cdot 9900^4 \approx 5.45\cdot10^{8}\,\mathrm{W/m^2}$.
5. **Surface area and radius.** The surface area is $\dfrac{L}{\sigma T^4} = \dfrac{9.6\cdot10^{27}}{5.45\cdot10^{8}} \approx 1.76\cdot10^{19}\,\mathrm{m^2}$. From $4\pi R^2$ it follows that $R \approx 1.18\cdot10^{9}\,\mathrm{m}$, which is $1.7$ solar radii.

All this from light that travelled to us for eight and a half years.

## Drugače: Kot zgodba

$4.6$ billion years ago, a cold cloud of hydrogen and helium was floating in our galaxy. When it was disturbed, perhaps by the shock wave of a nearby explosion, it began to contract under its own weight. As it contracted it heated up, just as air heats up in a pump.

A hot ball formed at the centre. When the temperature inside it reached about $15$ million kelvins, protons collided hard enough for the first time to fuse into helium. The Sun began to shine. Ever since, every second it has processed about $600$ million tonnes of hydrogen and lost four million tonnes of mass, which flies away as light.

A photon born in the core struggles through the dense interior for tens of thousands of years, being scattered and absorbed. When it finally escapes from the surface at a temperature of $5800\,\mathrm{K}$, it flies off into space and a little over eight minutes later lands on your cheek as warmth.

In about five billion years the hydrogen in the core will run out. The Sun will swell into a red giant, and its surface will cool, so it will be red. In the end it will blow away its outer layers, leaving a hot, small core: a white dwarf that will slowly cool.

## Preveri se

? Which row correctly matches the colour of a star with the temperature of its surface?
- red $12\,000\,\mathrm{K}$, yellow $5800\,\mathrm{K}$, blue $3500\,\mathrm{K}$
~ That is the colour marking on a tap. By Wien's law a hotter body has a shorter $\lambda_{\max}$, so it is blue.
+ red $3500\,\mathrm{K}$, yellow $5800\,\mathrm{K}$, blue $12\,000\,\mathrm{K}$
- all are at about $5800\,\mathrm{K}$, the colour depends on the distance
~ Distance affects how bright a star is, not its colour. The colour is determined by the temperature.
> Wien's law: $\lambda_{\max} T = k_\mathrm{W}$. A higher temperature means a shorter wavelength, from red towards blue.

? Rigel's luminosity is several thousand times greater than that of Sirius, yet Sirius is brighter in the sky. Why?
- Because Rigel is cooler and so radiates more weakly.
~ Rigel is in fact hotter than Sirius, and its luminosity is greater. What decides is the distance.
+ Because Sirius is about a hundred times closer and the flux density falls with the square of the distance.
- Because Sirius is larger and so has a greater luminosity.
~ The luminosity of Sirius is smaller, not greater. Brightness in the sky is not the same as luminosity.
> $j = \dfrac{L}{4\pi d^2}$: a hundred times farther means a flux density $10\,000$ times smaller, which outweighs Rigel's luminosity being several thousand times greater.

? Proxima Centauri is $4.2$ light years away. Today you see an eruption on it. When did it happen?
- Today, because light travels instantly.
~ Light has a finite speed, $3.00\cdot10^{8}\,\mathrm{m/s}$. Even from the Sun it takes eight minutes.
- $4.2$ days ago.
~ A light year is not a day and not a time, but the distance light travels in one year.
+ About $4.2$ years ago.
> A light year is the distance light travels in a year. To cover $4.2$ light years it needs $4.2$ years, so we see what happened back then.

? A star has the same radius as the Sun but twice its surface temperature. Estimate its luminosity.
- about $2$ times that of the Sun
~ That would be true if luminosity were proportional to $T$. By Stefan's law it is proportional to $T^4$.
- about $4$ times that of the Sun
~ That is $2^2$. The square belongs to the radius; for the temperature it is the fourth power.
+ about $16$ times that of the Sun
> $L = 4\pi R^2 \sigma T^4$; for the same $R$ the ratio is $2^4 = 16$.

? A star radiates most strongly at $\lambda_{\max} = 290\,\mathrm{nm}$. What is the temperature of its surface?
- $1000\,\mathrm{K}$
~ You get this if you write $290\,\mathrm{nm}$ as $2.9\cdot10^{-6}\,\mathrm{m}$. The correct value is $2.9\cdot10^{-7}\,\mathrm{m}$.
+ $10\,000\,\mathrm{K}$
- $8.4\cdot10^{-10}\,\mathrm{K}$
~ That is the product $k_\mathrm{W} \cdot \lambda_{\max}$. You get the temperature by dividing, $T = k_\mathrm{W}/\lambda_{\max}$.
> $T = \dfrac{2.90\cdot10^{-3}\,\mathrm{m\,K}}{2.90\cdot10^{-7}\,\mathrm{m}} = 10\,000\,\mathrm{K}$; the star is bluish white.

? The surface of the star Arcturus has a temperature of about $4300\,\mathrm{K}$. At what wavelength does it radiate most strongly? Enter the result in nanometres, rounded to a whole number.
= 674 nm | 2
~ 1.48·10^6 | You turned the formula upside down: $\lambda_{\max} = \dfrac{k_\mathrm{W}}{T}$.
~ 6.74·10^-7 | That is the wavelength in metres. Convert it to nanometres: $1\,\mathrm{m} = 10^{9}\,\mathrm{nm}$.
> $\lambda_{\max} = \dfrac{k_\mathrm{W}}{T} = \dfrac{2.90\cdot10^{-3}\,\mathrm{m\,K}}{4300\,\mathrm{K}} \approx 6.74\cdot10^{-7}\,\mathrm{m} = 674\,\mathrm{nm}$. Arcturus is cooler than the Sun, so its peak is at a longer wavelength.

? A star has a parallax of $0.25''$. How many light years away is it? (To one decimal place.)
= 13.0 sv. let | 0.1
~ 4 | That is the distance in parsecs. Convert it: $1\,\mathrm{pc} = 3.26$ light years.
~ 0.815 | You multiplied the parallax by $3.26$. First calculate the distance $d = 1/p$ in parsecs.
~ 1.23 | You divided the parsecs by $3.26$. One parsec is more than one light year, so you multiply.
> $d = \dfrac{1}{0.25} = 4\,\mathrm{pc}$, which is $4 \cdot 3.26 \approx 13.0$ light years.

? A telescope shows several hundred thousand old stars gathered in a dense ball. They are all in our galaxy and are held together by gravity. What is it?
- a galaxy cluster
~ A galaxy cluster is a group of galaxies, each with billions of stars. Here the stars are in a single galaxy.
+ a globular star cluster
- a galaxy
~ A galaxy has about a hundred billion stars, and clusters are parts of it. This group is inside our galaxy.
- a constellation
~ A constellation is only a pattern in the sky. Its stars are at different distances and gravity does not hold them together.
> Stars that formed together and are held by gravity make up a star cluster. A dense ball of a hundred thousand old stars is a globular cluster.

:::simboli
\lambda_{\max} | wavelength at which a body radiates most strongly | \lambda_{\max} = \frac{k_\mathrm{W}}{T} | m
T | surface temperature | T = \sqrt[4]{\frac{j}{\sigma}} | K | always in kelvins
k_\mathrm{W} | Wien constant | | m\,K | $2.90\cdot10^{-3}\,\mathrm{m\,K}$
j | energy flux density | j = \sigma T^4 | W/m^2 | power per square metre
\sigma | Stefan constant | | W/(m^2\,K^4) | $5.67\cdot10^{-8}$
L | luminosity (radiant power) | L = 4\pi R^2 \sigma T^4 | W | total radiated power
R | radius of the star | | m
d | distance from the star | d = \frac{1}{p} | m | in pc for parallax
p | parallax angle | | ″ | in arcseconds
j_0 | energy flux density of the Sun above the atmosphere | j_0 = \frac{L}{4\pi d^2} | W/m^2 | $1360\,\mathrm{W/m^2}$
E | radiated energy | E = L t | J
t | time | | s
\Delta m | decrease in mass | \Delta m = \frac{L t}{c^2} | kg
c | speed of light | | m/s | $3.00\cdot10^{8}\,\mathrm{m/s}$
m | mass | | kg | v $E = m c^2$
m_\mathrm{H} | mass of fused hydrogen | m_\mathrm{H} = \frac{\Delta m}{0.0071} | kg
\mathrm{H}, \mathrm{He} | hydrogen, helium | | | ${}^{1}\mathrm{H}$ proton, ${}^{4}\mathrm{He}$ helium nucleus
\mathrm{e^+} | positron | | |
\nu | neutrino | | |
:::
