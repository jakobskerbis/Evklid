---
izvirnik: 3ca8a450a342
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First, a puzzle from the kitchen. A microwave oven with a power of $800\,\mathrm{W}$ heats a cup of water to boiling in about two minutes. A small UV lamp for disinfecting a chopping board has a power of about $5\,\mathrm{W}$. And yet the UV lamp damages the DNA of the bacteria on the board, while the microwave oven does not break DNA, it only heats.

How can a source $160$ times weaker do something that a stronger one cannot? Before you read on, write down your explanation in one sentence.

Here is a second puzzle. You shine a powerful red spotlight on a zinc-coated tray: not a single electron flies out of the metal, not even after an hour. You shine a weak UV lamp on it and electrons start flying out immediately.

Both puzzles have the same answer. Once you understand it, you will also understand light sensors, solar cells, and why UV light is dangerous for your skin while the heat from an oven is not dangerous in the same way.

## Razlaga

We build the explanation in parts. Each part ends with a short check; the answer is at the start of the next part.

**1. Light delivers energy in portions.** When light hands energy over to matter, it does not do so continuously, the way water flows from a tap. It hands it over in portions, like sugar in cubes. One portion is called a **photon**. The energy of one photon depends only on the frequency $\nu$ of the light:

$$W_f = h\nu$$

Here $h = 6.63\cdot10^{-34}\,\mathrm{J\,s}$ is the **Planck constant**.

*Preizkus:* what happens to the photon energy if we triple the frequency?

**2. Energy and wavelength.** Answer: the photon energy triples. For light we also have $c = \lambda\nu$, where $c = 3.00\cdot10^{8}\,\mathrm{m/s}$. When we substitute $\nu = \dfrac{c}{\lambda}$ into $W_f = h\nu$, we get

$$W_f = \frac{hc}{\lambda}$$

A longer wavelength means a smaller photon energy.

Photon energies are tiny, so we often write them in **electronvolts**. One electronvolt is the energy an electron gains when it is accelerated by a voltage of $1\,\mathrm{V}$:

$$1\,\mathrm{eV} = 1.60\cdot10^{-19}\,\mathrm{J}$$

| Light in the kitchen | $\lambda$ | $W_f$ [eV] |
|---|---|---|
| microwaves in the oven | $12\,\mathrm{cm}$ | $0.00001$ |
| infrared light | $1000\,\mathrm{nm}$ | $\approx 1.2$ |
| red light on the cooker | $650\,\mathrm{nm}$ | $\approx 1.9$ |
| blue light on the kettle | $450\,\mathrm{nm}$ | $\approx 2.8$ |
| UV lamp for disinfection | $254\,\mathrm{nm}$ | $\approx 4.9$ |

*Preizkus:* does a photon of green light ($530\,\mathrm{nm}$) have more or less energy than a photon from the blue light?

**3. Work function.** Answer: less, because it has a longer wavelength. Now let us look at the metal. In a metal there are free electrons that move throughout the metal; that is why a metal conducts current. But they cannot simply leave the metal. The surface holds them back, much as the rim of a bowl keeps a marble at the bottom.

The smallest energy an electron must receive to leave the metal is called the **work function** $A_i$. It is different for every metal: sodium $2.28\,\mathrm{eV}$, zinc $4.3\,\mathrm{eV}$, copper $4.7\,\mathrm{eV}$.

*Preizkus:* from which of these metals is it easiest to eject an electron?

**4. One photon, one electron.** Answer: from sodium, because it has the smallest work function. When light falls on a metal, each photon hands over all its energy at once to **one** electron. Two photons do not join forces to eject one electron together.

If $W_f < A_i$, the electron does not fly out, no matter how many photons there are. If $W_f > A_i$, the electron flies out. It carries away what is left of the photon energy as kinetic energy:

$$W_k = h\nu - A_i$$

The ejection of electrons from a metal by light is called the **photoelectric effect**, and the equation is **Einstein's equation**. $W_k$ is the *maximum* kinetic energy of the ejected electrons; electrons from deeper layers of the metal lose some of their energy on the way to the surface.

The frequency at which $W_k = 0$ is called the **threshold frequency** $\nu_m = \dfrac{A_i}{h}$. Below it there is no photoelectric effect.

:::premisli
We shine red light ($1.9\,\mathrm{eV}$) on sodium, then blue light ($2.8\,\mathrm{eV}$). Predict what happens in each case.
---
Red light does not eject electrons, because $1.9\,\mathrm{eV}$ is less than the work function $2.28\,\mathrm{eV}$. Blue light does; the maximum kinetic energy is approximately $2.8\,\mathrm{eV} - 2.28\,\mathrm{eV} \approx 0.5\,\mathrm{eV}$.
:::

*Preizkus:* what happens to $W_k$ if we replace the metal with one that has a larger work function?

**5. Intensity of light.** Answer: $W_k$ decreases, because more energy is used up in escaping. And what does stronger light mean? More photons per second, each with the same energy as before. So stronger light ejects **more** electrons, but not faster ones. Below the threshold frequency even the strongest light does not eject any.

In the simulation below, “Photoelectric effect”, choose sodium, set $650\,\mathrm{nm}$ and the intensity $100\,\%$. Then reduce the wavelength to $450\,\mathrm{nm}$ and vary the intensity. Watch: the number of electrons changes, but the point on the graph $W_k(\nu)$, which shows the maximum kinetic energy as a function of frequency, stays where it is.

:::premisli
Now solve the opening puzzle: why does a $5\,\mathrm{W}$ UV lamp damage DNA, while an $800\,\mathrm{W}$ microwave oven does not?
---
Breaking a bond in a molecule takes a few eV, and **one** photon has to deliver this. A photon from the UV lamp has about $4.9\,\mathrm{eV}$, a microwave photon only about $0.00001\,\mathrm{eV}$. There are an enormous number of microwave photons, so they shake the molecules strongly and heat the food, but they do not break individual bonds. The same is true of the red spotlight and the zinc-coated tray.
:::

**6. The photocell.** We make use of the photoelectric effect in a **photocell**. This is a glass tube without air and with two electrodes. The **cathode** is a metal plate on which the light falls. The **anode** is a wire or mesh opposite it. We connect the photocell in a circuit with a voltage source and an ammeter: the anode to the positive terminal, the cathode to the negative one.

In the dark there is no current, because the vacuum between the electrodes does not conduct. When light ejects electrons from the cathode, the positive anode attracts them. The electrons fly across the tube and a **photocurrent** $I$ flows in the circuit. At a sufficiently high voltage every ejected electron reaches the anode. A higher voltage then no longer increases the current: this is the **saturation current**. It is proportional to the number of photons, that is, to the intensity of the light. Light twice as strong gives a saturation current twice as large. Below the threshold frequency the current stays zero, regardless of the intensity.

Now we reverse the source: the anode is negative and repels the electrons. Only electrons that are fast enough reach it, so the current falls. The voltage at which it falls to zero is the **stopping voltage** $U_z$. At this voltage even the fastest electron stops before it reaches the anode; its kinetic energy is used up by the work of the electric force:

$$e_0 U_z = W_k$$

Here $e_0 = 1.60\cdot10^{-19}\,\mathrm{As}$ is the elementary charge. The stopping voltage depends on the frequency of the light and on the metal of the cathode, but not on the intensity. If $W_k = 1.5\,\mathrm{eV}$, then $U_z = 1.5\,\mathrm{V}$.

## Rešeni primeri

### Example 1: a photon from a UV lamp

A UV lamp for disinfecting a kitchen board emits light with a wavelength of $254\,\mathrm{nm}$. What is the energy of one photon in joules and in electronvolts?

**Podatki:** $\lambda = 254\,\mathrm{nm}$, $h = 6.63\cdot10^{-34}\,\mathrm{J\,s}$, $c = 3.00\cdot10^{8}\,\mathrm{m/s}$, $1\,\mathrm{eV} = 1.60\cdot10^{-19}\,\mathrm{J}$
**Iščemo:** the photon energy $W_f$

:::formula
$W_f = \dfrac{hc}{\lambda}$
:::

**Rešitev:**

1. We convert the wavelength into metres so that the units match: $254\,\mathrm{nm} = 2.54\cdot10^{-7}\,\mathrm{m}$.
2. The product $hc = 6.63\cdot10^{-34} \cdot 3.00\cdot10^{8} \approx 1.99\cdot10^{-25}$, in units of $\mathrm{J\,m}$.
3. We divide by the wavelength: $W_f = \dfrac{1.99\cdot10^{-25}\,\mathrm{J\,m}}{2.54\cdot10^{-7}\,\mathrm{m}} \approx 7.83\cdot10^{-19}\,\mathrm{J}$.
4. In electronvolts, because these are more convenient: $\dfrac{7.83\cdot10^{-19}\,\mathrm{J}}{1.60\cdot10^{-19}\,\mathrm{J/eV}} \approx 4.89\,\mathrm{eV}$.
5. Answer: one photon has an energy of $7.83\cdot10^{-19}\,\mathrm{J}$, or $4.89\,\mathrm{eV}$.

### Example 2: photons from a microwave oven

A microwave oven emits microwaves with a frequency of $2.45\,\mathrm{GHz}$ and a power of $800\,\mathrm{W}$. What is the energy of one photon and how many photons does the oven emit per second? Can they eject electrons from the metal wall of the oven, which has a work function of about $4.5\,\mathrm{eV}$?

**Podatki:** $\nu = 2.45\,\mathrm{GHz}$, $P = 800\,\mathrm{W}$, $t = 1\,\mathrm{s}$, $A_i \approx 4.5\,\mathrm{eV}$, $h = 6.63\cdot10^{-34}\,\mathrm{J\,s}$, $1\,\mathrm{eV} = 1.60\cdot10^{-19}\,\mathrm{J}$
**Iščemo:** the photon energy $W_f$, the number of photons $N$ in one second

:::formula
$W_f = h\nu$, $\quad N = \dfrac{P\,t}{W_f}$
:::

**Rešitev:**

1. We convert the frequency: $2.45\,\mathrm{GHz} = 2.45\cdot10^{9}\,\mathrm{Hz}$.
2. Photon energy: $W_f = 6.63\cdot10^{-34} \cdot 2.45\cdot10^{9} \approx 1.62\cdot10^{-24}$, so $1.62\cdot10^{-24}\,\mathrm{J}$.
3. In electronvolts: $\dfrac{1.62\cdot10^{-24}}{1.60\cdot10^{-19}} \approx 1.01\cdot10^{-5}$, so about $0.00001\,\mathrm{eV}$.
4. In one second the oven emits $800\,\mathrm{J}$ of energy, so the number of photons is $N = \dfrac{800}{1.62\cdot10^{-24}} \approx 4.94\cdot10^{26}$.
5. We compare with the work function: $0.00001\,\mathrm{eV}$ is more than $400\,000$ times too small. Because each photon acts alone, the energies do not add up.
6. Answer: a photon has $1.62\cdot10^{-24}\,\mathrm{J}$, the oven emits about $4.9\cdot10^{26}$ of them per second, and yet not one of them ejects an electron from the wall.

### Example 3: a zinc-coated tray

A tray is coated with zinc, which has a work function of $4.3\,\mathrm{eV}$. What is the longest wavelength of light that still ejects electrons? What is the maximum kinetic energy of the electrons ejected by the UV lamp from Example 1?

**Podatki:** $A_i = 4.3\,\mathrm{eV}$, $\lambda = 254\,\mathrm{nm}$ and $W_f = 4.89\,\mathrm{eV}$ (from Example 1), $hc = 1.99\cdot10^{-25}\,\mathrm{J\,m}$, $1\,\mathrm{eV} = 1.60\cdot10^{-19}\,\mathrm{J}$
**Iščemo:** the threshold wavelength $\lambda_m$ and the maximum kinetic energy $W_k$

:::formula
At the threshold $W_f = A_i$, so $\lambda_m = \dfrac{hc}{A_i}$; above the threshold $W_k = W_f - A_i$
:::

**Rešitev:**

1. The work function in joules: $A_i = 4.3 \cdot 1.60\cdot10^{-19} = 6.88\cdot10^{-19}$, so $6.88\cdot10^{-19}\,\mathrm{J}$.
2. Threshold wavelength: $\lambda_m = \dfrac{1.99\cdot10^{-25}}{6.88\cdot10^{-19}} \approx 2.89\cdot10^{-7}$, so $289\,\mathrm{nm}$.
3. All visible light ($400$ to $700\,\mathrm{nm}$) has a longer wavelength, so it does not cause the photoelectric effect on zinc. UV light is needed.
4. Your turn: the lamp has $254\,\mathrm{nm}$, which is less than $289\,\mathrm{nm}$, so it does eject electrons. Calculate their maximum kinetic energy in eV and in J.

:::premisli
What is $W_k$?
---
$W_k = 4.89\,\mathrm{eV} - 4.3\,\mathrm{eV} = 0.59\,\mathrm{eV}$, which is $0.59 \cdot 1.60\cdot10^{-19}\,\mathrm{J} \approx 9.4\cdot10^{-20}\,\mathrm{J}$. Answer: the threshold wavelength is $289\,\mathrm{nm}$, and the ejected electrons have at most $0.59\,\mathrm{eV}$ of kinetic energy.
:::

## Pogoste napake

- **“Stronger light ejects faster electrons.”** You would think this if you imagined light as a jet that hits harder when it has more power. Greater intensity only means more photons, each with the same energy. More photons eject more electrons, but $W_k$ stays the same.
- **“If I shine the light long enough, the energy builds up.”** An electron gets its energy from one photon only. If $h\nu < A_i$, neither time nor intensity helps.
- **“Longer wavelength, more energy.”** The opposite is true: $W_f = \dfrac{hc}{\lambda}$, so red light has weaker photons than blue light, and microwaves have much weaker ones still.
- **Wrong sign or units.** Anyone who writes $W_k = h\nu + A_i$ forgets that the electron *uses up* the work function. Before subtracting, both energies must be in the same units, both in eV or both in J.
- **“All electrons have the energy $h\nu - A_i$.”** This is the *maximum* kinetic energy. Many electrons fly out more slowly.

## Povzetek

- Light delivers energy in photons: $W_f = h\nu = \dfrac{hc}{\lambda}$, $h = 6.63\cdot10^{-34}\,\mathrm{J\,s}$.
- $1\,\mathrm{eV} = 1.60\cdot10^{-19}\,\mathrm{J}$; visible photons have from approximately $1.8$ to $3.1\,\mathrm{eV}$.
- The work function $A_i$ is the smallest energy for an electron to escape from a metal; it depends on the metal.
- One photon ejects at most one electron: $W_k = h\nu - A_i$ is the maximum kinetic energy.
- Threshold frequency $\nu_m = A_i/h$, threshold wavelength $\lambda_m = hc/A_i$; below the threshold there is no photoelectric effect.
- The intensity of the light determines the number of ejected electrons, and the frequency determines their energy.
- **Photocell**: light ejects electrons from the cathode, the anode collects them, a photocurrent flows; the saturation current is proportional to the intensity, while the stopping voltage $e_0 U_z = W_k$ does not depend on it.

## Drugače: Na sliki

Draw an energy ladder. At the bottom is an electron in the metal, like a marble at the bottom of a bowl. The rim of the bowl is higher by $A_i$. Above the rim the electron is free.

Energy increases upwards. The bottom horizontal line is the electron in the metal; higher by $A_i$ is the second line, the rim of the metal. Another $W_k$ above the rim is the free electron.

A photon is one arrow pointing up, and its length is $h\nu$. If the arrow does not reach the rim, the marble falls back and the energy turns into heat. If it reaches beyond the rim, the part above the rim is $W_k$. More photons mean more arrows, but each is equally long; you cannot stack the arrows on top of each other.

## Drugače: Bolj natančno

Before 1905 light was described only as a wave. According to this description, stronger light should always eject electrons; you would only have to wait long enough for the energy to build up. Experiments showed otherwise: below the threshold frequency there are no electrons, above it they fly out immediately. Einstein explained this with photons and received the 1921 Nobel Prize for it.

We measure the maximum kinetic energy with the **stopping voltage** $U_z$: we connect a reverse voltage between the metal and the collecting electrode and increase it until the current falls to zero. Then $e_0 U_z = W_k$, where $e_0 = 1.60\cdot10^{-19}\,\mathrm{As}$ is the elementary charge. So a stopping voltage of $0.59\,\mathrm{V}$ means $W_k = 0.59\,\mathrm{eV}$.

The graph $W_k(\nu)$ is a straight line. Its gradient is $h$, the same for all metals, and its intersection with the $\nu$ axis is the threshold frequency $\nu_m$ of the particular metal. This is the graph on the right in the simulation. Millikan used it in 1916 to measure the Planck constant.

For quick calculations in eV, remember $hc \approx 1240\,\mathrm{eV\,nm}$. Then $W_f \approx \dfrac{1240\,\mathrm{eV\,nm}}{\lambda}$, if $\lambda$ is in nanometres.

## Preveri se

? Which statement about photons is correct?
- Stronger light has photons with greater energy.
~ The intensity tells you how many photons arrive per second. The energy of an individual photon depends only on the frequency.
+ A photon of blue light has more energy than a photon of red light.
- A photon with a longer wavelength has more energy.
~ The opposite is true: $W_f = \dfrac{hc}{\lambda}$, a longer wavelength means less energy.
- The photon energy depends on the metal it falls on.
~ It is the work function $A_i$ that depends on the metal, not the photon energy.
> Blue light has a shorter wavelength and a higher frequency than red light, so $W_f = h\nu$ is greater.

? The blue light on a kettle shines with a wavelength of $450\,\mathrm{nm}$. What is the energy of one photon?
- $0.36\,\mathrm{eV}$
~ You get this if you turn the fraction upside down and calculate $\dfrac{\lambda}{hc}$. The wavelength is in the denominator.
+ $2.76\,\mathrm{eV}$
- $4.42\cdot10^{-19}\,\mathrm{eV}$
~ This is the energy in joules, not in eV. Also divide by $1.60\cdot10^{-19}\,\mathrm{J/eV}$.
> $W_f = \dfrac{hc}{\lambda} = \dfrac{1.99\cdot10^{-25}\,\mathrm{J\,m}}{4.50\cdot10^{-7}\,\mathrm{m}} \approx 4.42\cdot10^{-19}\,\mathrm{J} \approx 2.76\,\mathrm{eV}$.

? Ana calculated what happens when she shines UV light of $254\,\mathrm{nm}$, twice as strong as before, on sodium ($A_i = 2.28\,\mathrm{eV}$). Step 1: $W_f = 4.89\,\mathrm{eV}$. Step 2: the light is twice as strong, so $W_f = 9.78\,\mathrm{eV}$. Step 3: $W_k = 9.78\,\mathrm{eV} - 2.28\,\mathrm{eV} = 7.50\,\mathrm{eV}$. Where is the mistake?
- In step 1.
~ Step 1 is correct: this is the energy of a photon with $254\,\mathrm{nm}$ from Example 1.
+ In step 2.
- In step 3.
~ The subtraction is written correctly, but it uses the wrong value from step 2.
- There is no mistake.
~ There is a mistake: intensity does not change the energy of a single photon.
> Light twice as strong has twice as many photons, each still with $4.89\,\mathrm{eV}$. The correct result is $W_k = 4.89\,\mathrm{eV} - 2.28\,\mathrm{eV} = 2.61\,\mathrm{eV}$; there are just twice as many ejected electrons.

? We point the same UV lamp ($254\,\mathrm{nm}$) at a zinc-coated tray ($A_i = 4.3\,\mathrm{eV}$) and at a copper pan ($A_i = 4.7\,\mathrm{eV}$). Where do the ejected electrons have the greater maximum kinetic energy?
+ From zinc.
- From copper.
~ A larger work function means that the electron uses up more energy to escape, so it has less left over.
- The same from both, because the light is the same.
~ The photon energy is indeed the same, but $W_k = W_f - A_i$ also depends on the metal.
- From neither, UV light does not eject electrons from metals.
~ It does when $W_f > A_i$; here $4.89\,\mathrm{eV}$ is more than both work functions.
> Zinc: $4.89 - 4.3 = 0.59\,\mathrm{eV}$; copper: $4.89 - 4.7 = 0.19\,\mathrm{eV}$. A smaller work function leaves more energy.

? An automatic light above a kitchen counter has a light sensor that works by the photoelectric effect and has a work function of $2.0\,\mathrm{eV}$. Is it triggered by the infrared light of a remote control with a wavelength of $940\,\mathrm{nm}$, if the light is very strong?
- Yes, if the light is strong enough.
~ Intensity only adds photons. Each photon has only about $1.3\,\mathrm{eV}$, which is too little.
- Yes, because infrared light carries heat.
~ Heating is not the photoelectric effect. To eject an electron, a single photon must have at least $2.0\,\mathrm{eV}$.
+ No, because a single photon has too little energy.
> $W_f \approx \dfrac{1240\,\mathrm{eV\,nm}}{940\,\mathrm{nm}} \approx 1.3\,\mathrm{eV} < 2.0\,\mathrm{eV}$. There is no photoelectric effect at any intensity.

? We shine UV light with a wavelength of $310\,\mathrm{nm}$ on potassium, which has a work function of $2.3\,\mathrm{eV}$. What is the maximum kinetic energy of the ejected electrons? Take $hc = 1240\,\mathrm{eV\,nm}$ and enter the result in eV.
= 1.7 eV | 0.05
~ 4 | This is the photon energy. The electron uses up part of it to escape: you must subtract the work function.
~ 6.3 | You added the work function. The electron uses it up, so we subtract it.
> $W_f = \dfrac{1240\,\mathrm{eV\,nm}}{310\,\mathrm{nm}} = 4.0\,\mathrm{eV}$, $W_k = W_f - A_i = 4.0\,\mathrm{eV} - 2.3\,\mathrm{eV} = 1.7\,\mathrm{eV}$.

? A metal has a work function of $2.48\,\mathrm{eV}$. What is the threshold wavelength for the photoelectric effect? Take $hc = 1240\,\mathrm{eV\,nm}$ and enter the result in nanometres.
= 500 nm | 1
~ 0.002 | You turned the fraction upside down: $\lambda_m = \dfrac{hc}{A_i}$.
> $\lambda_m = \dfrac{hc}{A_i} = \dfrac{1240\,\mathrm{eV\,nm}}{2.48\,\mathrm{eV}} = 500\,\mathrm{nm}$. Light with a longer wavelength (yellow, red) does not eject electrons.

? You illuminate the cathode of a photocell with UV light. You double the intensity of the light and the wavelength stays the same. What happens to the saturation photocurrent and to the stopping voltage?
+ The saturation current doubles, the stopping voltage stays the same.
- Both double.
~ Intensity adds photons, not energy to an individual photon. The stopping voltage measures $W_k$, and that stays the same.
- The saturation current stays the same, the stopping voltage doubles.
~ Just the opposite: more photons eject more electrons, so the current is larger; $W_k$, and with it $U_z$, does not change.
- Both stay the same, because the frequency does not change.
~ The frequency determines $W_k$ and therefore $U_z$. But the number of ejected electrons, and therefore the current, is determined by the intensity.
> Twice as many photons eject twice as many electrons, so the saturation current is twice as large. Each photon has the same energy as before, so $W_k = h\nu - A_i$ and $U_z = W_k/e_0$ are the same.

:::simboli
W_f | photon energy | W_f = h\nu = \frac{hc}{\lambda} | J | often in eV; 1 eV = 1.60 · 10⁻¹⁹ J
h | Planck constant | | J\,s | h = 6{,}63 · 10⁻³⁴ J s
\nu | frequency of light | \nu = \frac{c}{\lambda} | Hz
\nu_m | threshold frequency | \nu_m = \frac{A_i}{h} | Hz | below it electrons do not fly out
c | speed of light | c = \lambda\nu | m/s | c = 3{,}00 · 10⁸ m/s
\lambda | wavelength of light | \lambda = \frac{c}{\nu} | m
\lambda_m | threshold wavelength | \lambda_m = \frac{hc}{A_i} | m | at longer wavelengths there is no photoelectric effect
W_k | maximum kinetic energy of the ejected electrons | W_k = h\nu - A_i | J | often in eV
A_i | work function of the metal | | J | a property of the metal; often in eV
N | number of photons | N = \frac{P\,t}{W_f} | – |
P | power of the radiation source | | W |
t | time | | s
I | photocurrent | | A | the saturation current is proportional to the intensity of the light
U_z | stopping voltage | U_z = \frac{W_k}{e_0} | V | at this voltage the photocurrent falls to zero
e_0 | elementary charge | | As | $1.60\cdot10^{-19}\,\mathrm{As}$
:::
