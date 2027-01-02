---
izvirnik: e61053703c02
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

We point an infrared spectrometer at skin with a temperature of $33\,^\circ\mathrm{C}$ and determine, at each wavelength $\lambda$, how much power a square metre emits per micrometre of the spectrum. The middle column shows values in $\mathrm{W/(m^2\,\mu m)}$, which skin reaches almost exactly. The right-hand column is the prediction of 19th-century physics, according to which every oscillation of the electromagnetic field has on average the energy $kT$.

| $\lambda$ [$\mu\mathrm{m}$] | skin | classical |
|---|---|---|
| $50$ | $0.77$ | $1.3$ |
| $20$ | $12$ | $50$ |
| $10$ | $34$ | $800$ |
| $5$ | $9.9$ | $13\,000$ |
| $3$ | $0.24$ | $98\,000$ |

At long wavelengths the two columns approach each other; at short ones the prediction breaks down completely. The measured spectrum has a peak and then falls, while the classical one grows without limit. If the classical prediction were true, every living being would radiate all its energy in an instant and glow blindingly in the dark.

The solution of the puzzle gave us quantum physics. Today the same laws tell us how a thermal imaging camera finds an inflammation, how much heat bread receives from the wall of an oven, why a solar collector has a special coating and how an astronomer measures the temperature of a star without touching it.

## Razlaga

### Step 1: every body radiates

Because of thermal motion, the charged particles in matter are constantly accelerating, so they emit electromagnetic waves. We call this **thermal radiation**. It needs no matter to transfer energy and works through a vacuum as well.

**Definition.** The *radiant exitance* (emitted flux density) $j$ is the power that a surface emits per unit area into the whole half-space in front of it:

$$j = \frac{P}{S}$$

The unit is $\mathrm{W/m^2}$. The *spectral density* $j_\lambda = \dfrac{\mathrm{d}j}{\mathrm{d}\lambda}$ tells us how this flux is distributed over wavelengths; the area under the graph of $j_\lambda(\lambda)$ is the whole of $j$.

*Quick check:* does a piece of ice radiate? Yes, since its temperature is above absolute zero. It simply emits less than your hand, which is why your hand cools down near it.

### Step 2: the black body

Radiation that falls on a surface is partly absorbed, partly reflected and partly transmitted. The fraction of the flux that is absorbed is the **absorptivity** $a$, a number between $0$ and $1$.

**Definition.** A *black body* is a body that absorbs all incident radiation, at every wavelength and from every direction: $a = 1$.

The best approximation is a small opening in a cavity at constant temperature. A ray that enters is reflected many times inside and is partly absorbed each time, so it almost never finds its way out. The radiation that comes out of the opening is *black-body radiation*. It depends **only on temperature**, not on the material or colour of the walls.

*Quick check:* is the pupil of the eye black because of a black pigment? No. It is an opening into a cavity: light enters it and is almost completely absorbed.

### Step 3: a good absorber is a good emitter

**Definition.** The *emissivity* $\varepsilon$ is the ratio of the flux density emitted by a body to the flux density of a black body at the same temperature. If we compare only the radiation at one wavelength, we write $\varepsilon_\lambda$; likewise $a_\lambda$ means the fraction absorbed at this wavelength.

**Theorem (Kirchhoff).** In thermal equilibrium the emissivity of a body at each wavelength is equal to its absorptivity:

$$\varepsilon_\lambda = a_\lambda$$

**Proof.** We place the body in a closed cavity at temperature $T$ and wait until it too has the temperature $T$. The black-body flux $j_\mathrm{b}$ falls on each unit of its surface. It absorbs $a j_\mathrm{b}$ and emits $\varepsilon j_\mathrm{b}$. If $\varepsilon < a$, the body would heat up at the expense of walls that are just as warm, which is forbidden by the second law of thermodynamics; if $\varepsilon > a$, it would cool down by itself. Therefore $\varepsilon = a$. If we place in front of the body a filter that transmits only a narrow band of wavelengths and reflects all the others, the same reasoning holds for each $\lambda$ separately.

Consequence: no body emits thermal radiation more strongly than a black body at the same temperature.

| Surface | $\varepsilon$ in the infrared |
|---|---|
| skin, water, leaf | $0.95$ to $0.98$ |
| oxidised steel | about $0.8$ |
| polished aluminium | about $0.05$ |

Skin of **all** shades is almost black in the infrared: its visible colour only tells us what is absorbed between $0.4$ and $0.7\,\mu\mathrm{m}$.

:::premisli
Two identical metal pots of hot soup have the same temperature; one is polished and the other is painted matt white. Which one loses more heat by radiation?
---
The painted one. White paint reflects visible light, but in the infrared at about $8\,\mu\mathrm{m}$ it absorbs almost everything ($a \approx 0.9$), so according to Kirchhoff it also emits well there. Polished metal reflects infrared and therefore emits poorly.
:::

### Step 4: how much it radiates – the Stefan-Boltzmann law

**Theorem (Stefan).** A black body at absolute temperature $T$ emits, over all wavelengths together,

$$j = \sigma T^4$$

where $\sigma = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$ is the **Stefan-Boltzmann constant** (the law is also simply called Stefan's law). A body with surface area $S$ and emissivity $\varepsilon$ therefore emits

$$P = \varepsilon\sigma S T^4$$

The fourth power means great sensitivity: twice the temperature in kelvins gives $2^4 = 16$ times the flux.

At the same time the body receives radiation from its surroundings. Take a body that has no hollows and is small compared with the room, whose walls are at temperature $T_o$. The flux $\sigma T_o^4$ falls on it, and it absorbs a fraction $a = \varepsilon$ of it. The **net power emitted** is the difference:

$$P_\mathrm{net} = \varepsilon\sigma S\,(T^4 - T_o^4)$$

The conditions for this expression are therefore a uniform wall temperature and equal $\varepsilon$ and $a$ for both kinds of radiation. If the body is in sunlight, we add the absorbed solar flux separately, since $a$ is different at short wavelengths (Example 3).

For a small difference $T - T_o$ we factorise the expression: $T^4 - T_o^4 = (T^2 + T_o^2)(T + T_o)(T - T_o)$. If $\bar T$ is the average of the two temperatures, we obtain a handy approximation

$$P_\mathrm{net} \approx 4\varepsilon\sigma S\bar T^3\,(T - T_o)$$

*Quick check:* how much does a body at the same temperature as the walls give out? It still emits $\varepsilon\sigma ST^4$, but it also receives just as much. The net flux is zero.

### Step 5: where the peak is – Wien's law

A cooler body not only radiates less but also radiates at longer wavelengths.

**Theorem (Wien).** The wavelength $\lambda_\mathrm{m}$ at which the spectral density $j_\lambda$ of a black body is greatest is inversely proportional to the absolute temperature:

$$\lambda_\mathrm{m} T = k_\mathrm{W}$$

**Wien's constant** is $k_\mathrm{W} = 2.898 \cdot 10^{-3}\,\mathrm{m\,K} = 2898\,\mu\mathrm{m\,K}$.

| Source | $T$ [K] | $\lambda_\mathrm{m}$ |
|---|---|---|
| skin | $306$ | $9.5\,\mu\mathrm{m}$ |
| glowing steel | $1000$ | $2.9\,\mu\mathrm{m}$ |
| light bulb filament | $3000$ | $0.97\,\mu\mathrm{m}$ |
| surface of the Sun | $5770$ | $0.50\,\mu\mathrm{m}$ |

Even a filament light bulb still has its peak in the infrared; we see only the short-wavelength edge of its spectrum. That is why it was mainly a heater that gives a little light.

### Step 6: the whole spectrum – Planck's law

Both laws are consequences of a single curve. Planck derived its correct form only by assuming that energy is exchanged between the walls of the cavity and waves of frequency $\nu$ in portions $h\nu = hc/\lambda$.

**Theorem (Planck).** The spectral flux density of a black body is

$$j_\lambda = \frac{2\pi hc^2}{\lambda^5}\cdot\frac{1}{e^{hc/(\lambda kT)} - 1}$$

Here $k = 1.38 \cdot 10^{-23}\,\mathrm{J/K}$ is the Boltzmann constant. In the app, change the temperature with the slider. Observe two things: the peak moves to the left, and the curve rises everywhere, even at long wavelengths.

:::risba graf
opis: The spectrum of a black body at a temperature of {T} K (solid curve) and at 280 K (dashed). The horizontal axis is the wavelength from 1 to 30 micrometres, the vertical axis the spectral flux density in watts per square metre and micrometre. The peak of the solid curve is at {2898/T:.2} micrometres. The curves do not intersect anywhere.
x: 0 .. 35 | 5 | λ [μm]
y: 0 .. 80 | 20 | j_λ
višina: 220
drsnik: T | 290 .. 360 | 10 | 340 | temperature of the body T in kelvins
f: 3,7418*10^8/(x^5*(exp(14388/(x*280))-1)) | siva črtkano | 1 .. 30
f: 3,7418*10^8/(x^5*(exp(14388/(x*T))-1)) | modra debelo | 1 .. 30
točka: 2898/T; 1,2867*10^-11*T^5
napis: 16; 48 | {T} K: peak {2898/T:.2} μm | desno
napis: 10,5; 10 | 280 K | sredina
podnapis: Spectrum of a black body at T = {T} K, in units of W/(m² μm)
:::

Why does the curve fall at short wavelengths? For $\lambda \ll hc/(kT)$ a single photon is much more expensive than the average thermal energy $kT$. Such a photon is created extremely rarely. Classical physics allowed arbitrarily small portions, so it had no such barrier. At long wavelengths the portions are tiny and the two pictures agree, which is why the two columns in the table at the beginning are closest at $50\,\mu\mathrm{m}$.

In the sketch, Planck's curve and the classical curve are drawn at the same temperature, while the grey one stays at $500\,\mathrm{K}$ for comparison. Change the temperature, then move the observed wavelength and pay attention to two things: how many $kT$ a photon costs and by what factor the classical prediction is too large.

:::skica planckov-spekter/spekter
opis: Interactive sketch. The student changes the temperature of the black body from 500 to 1000 K and the observed wavelength. Alongside Planck's curve is the classical one, which grows beyond all limits towards short wavelengths. It starts at 800 K with a peak at 3.6 micrometres; from 500 to 1000 K the peak moves from 5.8 to 2.9 micrometres, while the area under the whole curve increases 16-fold (the shaded part up to 20 micrometres approximately 17-fold). At the peak the classical prediction is always approximately 29 times too large.
:::

**Derivation of the Stefan-Boltzmann law.** The area under the curve is $j = \int_0^\infty j_\lambda\,\mathrm{d}\lambda$. We introduce the dimensionless variable $x = \dfrac{hc}{\lambda kT}$. Then $\lambda = \dfrac{hc}{xkT}$ and $|\mathrm{d}\lambda| = \dfrac{hc}{kT}\dfrac{\mathrm{d}x}{x^2}$, so

$$j = \frac{2\pi k^4T^4}{h^3c^2}\int_0^\infty \frac{x^3}{e^x - 1}\,\mathrm{d}x$$

The integral is just a number, $\pi^4/15$. All the temperature dependence is in $T^4$, and the constant is

$$\sigma = \frac{2\pi^5k^4}{15h^3c^2}$$

**Derivation of Wien's law.** With the same variable, $j_\lambda$ at constant $T$ is proportional to $\dfrac{x^5}{e^x - 1}$. At the peak the derivative is zero, which gives the equation

$$x = 5\left(1 - e^{-x}\right)$$

The non-zero solution is $x_\mathrm{m} \approx 4.965$. Since $x_\mathrm{m}$ is the same number at every temperature, $\lambda_\mathrm{m}T = \dfrac{hc}{x_\mathrm{m}k}$ is constant.

:::premisli
We heat a piece of steel. First it glows dark red, then orange and finally almost white. Why does it not pass through green, although on its way towards the ultraviolet the peak of the spectrum also crosses green?
---
The spectrum is broad. When the peak is in the green (at about $5500\,\mathrm{K}$), the body also radiates strongly in red and blue, and the eye sees the mixture as white. Moreover, steel melts much earlier, at about $1800\,\mathrm{K}$, when the peak is still deep in the infrared.
:::

## Rešeni primeri

### Example 1: the wall of a baker's oven

The wall of a baker's oven has a temperature of $250\,^\circ\mathrm{C}$ and an emissivity of $0.90$. At what wavelength does it radiate most strongly, and what power is emitted by $0.50\,\mathrm{m^2}$ of the wall?

**Podatki:** $T = 250\,^\circ\mathrm{C}$, $\varepsilon = 0.90$, $S = 0.50\,\mathrm{m^2}$, $\sigma = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$, $k_\mathrm{W} = 2898\,\mu\mathrm{m\,K}$
**Iščemo:** $\lambda_\mathrm{m}$ and $P$

:::formula
$\lambda_\mathrm{m} = \dfrac{k_\mathrm{W}}{T}$, $\quad P = \varepsilon\sigma S T^4$
:::

**Rešitev:**

1. Both laws require absolute temperature: $T = 250 + 273 = 523\,\mathrm{K}$.
2. The peak of the spectrum: $\lambda_\mathrm{m} = 2898/523\,\mu\mathrm{m} \approx 5.54\,\mu\mathrm{m}$, the mid-infrared region. The water in the dough absorbs this radiation strongly, so it is mainly a thin surface layer that is heated.
3. Flux density of a black body:

$$\begin{aligned}\sigma T^4 &= 5.67 \cdot 10^{-8} \cdot 523^4\,\mathrm{W/m^2} \\ &\approx 4242\,\mathrm{W/m^2}\end{aligned}$$

4. Power:

$$\begin{aligned}P &= 0.90 \cdot 0.50 \cdot 4242\,\mathrm{W} \\ &\approx 1909\,\mathrm{W}\end{aligned}$$

5. Answer: the wall radiates most strongly at $5.5\,\mu\mathrm{m}$ and emits approximately $1.9\,\mathrm{kW}$. The net power received by the bread is smaller, because the bread itself also radiates back.

### Example 2: a worker's thermal comfort

When assessing a workplace, a safety engineer calculates how much heat a person gives out by radiation. The surface that radiates into the room measures $1.5\,\mathrm{m^2}$ and has an average temperature of $33\,^\circ\mathrm{C}$ and an emissivity of $0.98$. The walls are at $22\,^\circ\mathrm{C}$. What is the net power given out? Compare it with the emitted power.

**Podatki:** $S = 1.5\,\mathrm{m^2}$, $T = 33\,^\circ\mathrm{C}$, $\varepsilon = 0.98$, $T_o = 22\,^\circ\mathrm{C}$, $\sigma = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$
**Iščemo:** $P_\mathrm{net}$ and the emitted power $P$

:::formula
$P_\mathrm{net} = \varepsilon\sigma S\,(T^4 - T_o^4)$
:::

**Rešitev:**

1. In kelvins: $T = 306\,\mathrm{K}$, $T_o = 295\,\mathrm{K}$.
2. Emitted power:

$$\begin{aligned}P &= 0.98 \cdot 5.67 \cdot 10^{-8} \cdot 1.5 \cdot 306^4\,\mathrm{W} \\ &\approx 731\,\mathrm{W}\end{aligned}$$

3. Power received from the walls:

$$\begin{aligned}&0.98 \cdot 5.67 \cdot 10^{-8} \cdot 1.5 \cdot 295^4\,\mathrm{W} \\ &\quad \approx 631\,\mathrm{W}\end{aligned}$$

4. Net: $P_\mathrm{net} = 730.8 - 631.2 = 99.6\,\mathrm{W}$, rounded $100\,\mathrm{W}$.
5. Check using the approximation, where $\bar T = 300.5\,\mathrm{K}$:

$$\begin{aligned}&4 \cdot 0.98 \cdot 5.67 \cdot 10^{-8} \cdot 1.5 \cdot 300.5^3 \cdot 11\,\mathrm{W} \\ &\quad \approx 99.5\,\mathrm{W}\end{aligned}$$

The agreement is excellent.

6. Answer: a person emits about $730\,\mathrm{W}$, but because of the radiation from the walls the net loss is only about $100\,\mathrm{W}$. This is of the order of the total metabolic power of a person at rest, which is why cold walls feel unpleasant even in warm air. The calculation holds for bare skin; the surface of clothing is cooler, so a clothed worker gives out less.

### Example 3: the temperature of the Sun and a solar collector

(a) Above the atmosphere the solar flux density is $1361\,\mathrm{W/m^2}$. The radius of the Sun is $6.96 \cdot 10^8\,\mathrm{m}$ and the distance to the Earth is $1.496 \cdot 10^{11}\,\mathrm{m}$. Determine the temperature of the Sun's surface and $\lambda_\mathrm{m}$. (b) The plate of an evacuated solar collector receives $800\,\mathrm{W/m^2}$ and absorbs a fraction $a = 0.95$. The rear side is insulated, there is no convection in the vacuum and the surroundings are at $293\,\mathrm{K}$. What temperature does it reach without heat being drawn off if its infrared emissivity is $\varepsilon = 0.95$ (black paint), and what temperature if it is $\varepsilon = 0.10$ (selective coating)?

**Podatki:** $j_0 = 1361\,\mathrm{W/m^2}$, $R = 6.96 \cdot 10^8\,\mathrm{m}$, $r = 1.496 \cdot 10^{11}\,\mathrm{m}$, $j_\mathrm{s} = 800\,\mathrm{W/m^2}$, $a = 0.95$, $T_o = 293\,\mathrm{K}$, $\varepsilon_1 = 0.95$, $\varepsilon_2 = 0.10$
**Iščemo:** $T_\odot$, $\lambda_\mathrm{m}$ and the two equilibrium temperatures of the plate

:::formula
$\sigma T_\odot^4 \cdot 4\pi R^2 = j_0 \cdot 4\pi r^2$, $\quad a j_\mathrm{s} = \varepsilon\sigma(T^4 - T_o^4)$
:::

**Rešitev:**

1. All the power that leaves the Sun passes through a sphere of radius $r$, so $\sigma T_\odot^4 = j_0\,(r/R)^2$. Numerically:

$$\begin{aligned}&1361 \cdot \left(\dfrac{1.496 \cdot 10^{11}}{6.96 \cdot 10^8}\right)^2\,\mathrm{W/m^2} \\ &\quad \approx 6.29 \cdot 10^7\,\mathrm{W/m^2}\end{aligned}$$

2. Temperature:

$$\begin{aligned}T_\odot &= \sqrt[4]{\dfrac{6.29 \cdot 10^7}{5.67 \cdot 10^{-8}}}\,\mathrm{K} \\ &\approx 5.77 \cdot 10^3\,\mathrm{K}\end{aligned}$$

3. Peak: $\lambda_\mathrm{m} = 2898/5770\,\mu\mathrm{m} \approx 0.502\,\mu\mathrm{m}$, in the middle of the visible region.
4. In equilibrium the plate gives out as much as it absorbs:

$$T^4 = T_o^4 + \dfrac{a j_\mathrm{s}}{\varepsilon\sigma}$$

Here $T_o^4 = 293^4\,\mathrm{K^4} \approx 7.37 \cdot 10^9\,\mathrm{K^4}$.

5. Black paint (in $\mathrm{K^4}$):

$$\begin{aligned}T^4 &= 7.37 \cdot 10^9 + \dfrac{0.95 \cdot 800}{0.95 \cdot 5.67 \cdot 10^{-8}} \\ &\approx 2.15 \cdot 10^{10}\end{aligned}$$

So $T \approx 383\,\mathrm{K} = 110\,^\circ\mathrm{C}$.

6. Selective coating (in $\mathrm{K^4}$):

$$\begin{aligned}T^4 &= 7.37 \cdot 10^9 + \dfrac{0.95 \cdot 800}{0.10 \cdot 5.67 \cdot 10^{-8}} \\ &\approx 1.41 \cdot 10^{11}\end{aligned}$$

So $T \approx 613\,\mathrm{K} = 340\,^\circ\mathrm{C}$.

7. This does not contradict Kirchhoff: $a = 0.95$ holds at wavelengths of about $0.5\,\mu\mathrm{m}$, while $\varepsilon = 0.10$ holds at several micrometres, where the plate radiates.
8. Answer: the Sun is at approximately $5770\,\mathrm{K}$ with its peak at $0.50\,\mu\mathrm{m}$. The black plate reaches about $110\,^\circ\mathrm{C}$ and the selective one about $340\,^\circ\mathrm{C}$; in reality slightly less, because the plate also loses heat by conduction through its supports.

### Example 4: your turn – a heating element for sintering

In sintering, a powder bonds together into a solid piece below its melting point. A silicon carbide heating element for such a furnace is tested before installation outside the furnace, in a room at room temperature. It gives out $1000\,\mathrm{W}$ by radiation and has a surface area of $0.020\,\mathrm{m^2}$ and an emissivity of $0.90$. Estimate the temperature of the element and $\lambda_\mathrm{m}$ if you neglect the radiation of the surroundings.

**Podatki:** $P = 1000\,\mathrm{W}$, $S = 0.020\,\mathrm{m^2}$, $\varepsilon = 0.90$, $\sigma = 5.67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$
**Iščemo:** $T$ and $\lambda_\mathrm{m}$

:::formula
$T = \sqrt[4]{\dfrac{P}{\varepsilon\sigma S}}$, $\quad \lambda_\mathrm{m} = \dfrac{k_\mathrm{W}}{T}$
:::

**Rešitev:**

1. From the Stefan-Boltzmann law:

$$\begin{aligned}T^4 &= \dfrac{1000}{0.90 \cdot 5.67 \cdot 10^{-8} \cdot 0.020}\,\mathrm{K^4} \\ &\approx 9.80 \cdot 10^{11}\,\mathrm{K^4}\end{aligned}$$

2. Calculate the fourth root and the peak of the spectrum yourself.

:::premisli
What are $T$ and $\lambda_\mathrm{m}$? May you neglect the radiation of surroundings at room temperature?
---
$T \approx 995\,\mathrm{K}$ and $\lambda_\mathrm{m} = 2898/995\,\mu\mathrm{m} \approx 2.91\,\mu\mathrm{m}$. Surroundings at $293\,\mathrm{K}$ would contribute $7.4 \cdot 10^9\,\mathrm{K^4}$ to $T^4$, less than one per cent, so neglecting them is justified. In a hot furnace this no longer holds.
:::

## Pogoste napake

- **Degrees Celsius to the fourth power.** A body at $40\,^\circ\mathrm{C}$ does not radiate sixteen times more strongly than at $20\,^\circ\mathrm{C}$. In kelvins the ratio is $313/293$, and its fourth power is only approximately $1.3$.
- **$(T - T_o)^4$ instead of $T^4 - T_o^4$.** The body and its surroundings each radiate on their own, so we subtract two fluxes, not the temperatures before raising to a power. In Example 2 the wrong expression would give approximately a thousandth of a watt.
- **“A black body is black.”** The name says that it absorbs everything. A sufficiently hot black body shines brightly; the Sun is a good approximation to a black body.
- **“Wien's peak tells us the colour.”** The peak is only the highest point of a broad spectrum. A body with its peak in the infrared can glow red, and a body with its peak in the green looks white.
- **“A light-coloured surface radiates poorly.”** The emissivity at wavelengths of about $10\,\mu\mathrm{m}$ cannot be read off from the visible colour. White paper is almost black in the infrared, polished metal is not.

## Povzetek

- A **black body** absorbs all incident radiation ($a = 1$); its spectrum depends only on temperature.
- **Kirchhoff's law:** at the same wavelength $\varepsilon_\lambda = a_\lambda$, a good absorber is a good emitter.
- **The Stefan-Boltzmann law** for a body with emissivity $\varepsilon$ ($T$ in kelvins):

$$P = \varepsilon\sigma S T^4$$

- **Net power emitted** by a small body in a room with walls at $T_o$:

$$P_\mathrm{net} = \varepsilon\sigma S\,(T^4 - T_o^4)$$

- **Wien's law:** as the temperature rises, the peak of the spectrum moves towards shorter wavelengths:

$$\lambda_\mathrm{m}T = 2898\,\mu\mathrm{m\,K}$$

- **Planck's law** describes the whole spectrum; it is based on portions $h\nu$. The Stefan-Boltzmann law (area) and Wien's law (peak) follow from it.

## Za izpit

You must be able to state:

- The definitions of a black body, absorptivity, emissivity, the radiant exitance $j$ and the spectral density $j_\lambda$.
- Kirchhoff's law and its proof using a cavity in thermal equilibrium.
- The Stefan-Boltzmann law and Wien's law with the units of their constants; the conditions for $P_\mathrm{net} = \varepsilon\sigma S(T^4 - T_o^4)$.
- Why the classical prediction fails at short wavelengths and what Planck's assumption changes.
- The derivation of the Stefan-Boltzmann law and Wien's law from Planck's law.

### Task 1

Before freeze-drying (lyophilisation, in which ice sublimes in a vacuum) we have to cool a small ball of frozen yeast suspension. The radius of the ball is $5.0\,\mathrm{mm}$, its density $920\,\mathrm{kg/m^3}$ and its specific heat capacity $1900\,\mathrm{J/(kg\,K)}$. In a thin, close-fitting wrapping of emissivity $0.95$, which prevents sublimation during cooling, it is suspended in a vacuum between walls cooled with liquid nitrogen ($77\,\mathrm{K}$). (a) How fast does it begin to cool at $260\,\mathrm{K}$? (b) How long does it take to cool from $260\,\mathrm{K}$ to $200\,\mathrm{K}$ if you neglect the radiation of the walls, the mass of the wrapping and temperature differences within the ball? (c) Justify neglecting the radiation of the walls.

**Rešitev:**

1. The internal energy decreases because of the emitted power:

$$mc\,\dfrac{\mathrm{d}T}{\mathrm{d}t} = -\varepsilon\sigma S T^4$$

Here $c$ is the specific heat capacity.

2. For a sphere $\dfrac{m}{S} = \dfrac{\rho \cdot \frac{4}{3}\pi r^3}{4\pi r^2} = \dfrac{\rho r}{3}$, so $\dfrac{\mathrm{d}T}{\mathrm{d}t} = -\dfrac{3\varepsilon\sigma}{\rho r c}\,T^4$.
3. (a) The denominator:

$$\begin{aligned}\rho r c &= 920 \cdot 0.0050 \cdot 1900 \\ &= 8740\,\mathrm{J/(m^2\,K)}\end{aligned}$$

The initial rate is approximately $5\,\mathrm{K}$ per minute:

$$\begin{aligned}&\dfrac{3 \cdot 0.95 \cdot 5.67 \cdot 10^{-8} \cdot 260^4}{8740}\,\mathrm{K/s} \\ &\quad \approx 0.0845\,\mathrm{K/s}\end{aligned}$$

4. (b) The rate decreases as the ball cools, so we may not simply divide; we separate the variables and integrate:

$$\int_{T_2}^{T_1}\frac{\mathrm{d}T}{T^4} = \frac{3\varepsilon\sigma}{\rho r c}\,t$$

5. The integral is $\dfrac{1}{3}\left(\dfrac{1}{T_2^3} - \dfrac{1}{T_1^3}\right)$, so $t = \dfrac{\rho r c}{9\varepsilon\sigma}\left(\dfrac{1}{T_2^3} - \dfrac{1}{T_1^3}\right)$.
6. The bracket: $\dfrac{1}{200^3} - \dfrac{1}{260^3} \approx 6.81 \cdot 10^{-8}$ (in $\mathrm{K^{-3}}$).
7. The time, approximately $20\,\mathrm{min}$:

$$\begin{aligned}t &= \dfrac{8740 \cdot 6.81 \cdot 10^{-8}}{9 \cdot 0.95 \cdot 5.67 \cdot 10^{-8}}\,\mathrm{s} \\ &\approx 1.23 \cdot 10^3\,\mathrm{s}\end{aligned}$$

8. (c) The ratio of the received flux to the emitted flux is $(77/T)^4$: at the beginning $0.8\,\%$, at the end $(77/200)^4 \approx 0.022$, that is, $2.2\,\%$. The time would lengthen by only one or two per cent.
9. Answer: the ball begins to cool at $0.085\,\mathrm{K/s}$ and needs approximately $20\,\mathrm{min}$ to reach $200\,\mathrm{K}$; the radiation of the walls is negligible.

### Task 2

Write down Planck's law for $j_\lambda$ and derive the Stefan-Boltzmann law and Wien's law from it. Take $\int_0^\infty \dfrac{x^3}{e^x-1}\,\mathrm{d}x = \dfrac{\pi^4}{15}$ as given. Show also that at long wavelengths we obtain the classical prediction $j_\lambda = 2\pi ckT/\lambda^4$.

**Rešitev:**

1. $j_\lambda = \dfrac{2\pi hc^2}{\lambda^5}\cdot\dfrac{1}{e^x - 1}$, where $x = \dfrac{hc}{\lambda kT}$.
2. From $\lambda = \dfrac{hc}{xkT}$ it follows that $\dfrac{1}{\lambda^5} = \left(\dfrac{xkT}{hc}\right)^5$ and $|\mathrm{d}\lambda| = \dfrac{hc}{kT}\dfrac{\mathrm{d}x}{x^2}$. The limits are swapped, which uses up the negative sign.
3. We substitute and take the constants outside:

$$\begin{aligned}j &= 2\pi hc^2\left(\dfrac{kT}{hc}\right)^4\int_0^\infty\dfrac{x^3}{e^x-1}\,\mathrm{d}x \\ &= \dfrac{2\pi^5k^4}{15h^3c^2}\,T^4\end{aligned}$$

This is the Stefan-Boltzmann law and at the same time an expression for $\sigma$.

4. At constant $T$ we look for the peak of the function $g(x) = \dfrac{x^5}{e^x-1}$. From $g'(x) = 0$ it follows that $5(e^x - 1) = xe^x$ or $x = 5(1 - e^{-x})$.
5. We start with $x = 5$ and iterate: $4.966$; $4.965$; the value settles at $x_\mathrm{m} \approx 4.965$. Since $g$ tends to zero as $x \to 0$ and as $x \to \infty$, this is a maximum.
6. We calculate the constant:

$$\begin{aligned}\lambda_\mathrm{m}T &= \dfrac{hc}{x_\mathrm{m}k} \\ &= \dfrac{6.626 \cdot 10^{-34} \cdot 2.998 \cdot 10^8}{4.965 \cdot 1.381 \cdot 10^{-23}}\,\mathrm{m\,K} \\ &\approx 2.90 \cdot 10^{-3}\,\mathrm{m\,K}\end{aligned}$$

7. Long wavelengths mean $x \ll 1$ and $e^x - 1 \approx x$. Then $j_\lambda \approx \dfrac{2\pi hc^2}{\lambda^5}\cdot\dfrac{\lambda kT}{hc} = \dfrac{2\pi ckT}{\lambda^4}$. The Planck constant cancels, which is why classical physics is successful here.
8. Answer: $j = \sigma T^4$ and $\lambda_\mathrm{m}T = 2.90 \cdot 10^{-3}\,\mathrm{m\,K}$ are consequences of Planck's law, and the classical prediction is its limit for $hc/\lambda \ll kT$.

### Task 3

In a vacuum furnace for the heat treatment of tool steels the hot wall is at $1200\,\mathrm{K}$ and the outer wall at $400\,\mathrm{K}$. Between the two large parallel plates we place $N$ thin radiation shields, without contact. Treat all surfaces as black. Prove that the shields reduce the net flux to $\dfrac{1}{N+1}$ of the original. Calculate the flux without shields, the flux with three shields and the temperature of the shield next to the hot wall.

**Rešitev:**

1. Between large parallel black plates all the radiation from one falls on the other, so the net flux density is $q = \sigma(T_\mathrm{a}^4 - T_\mathrm{b}^4)$.
2. In the steady state a shield does not accumulate energy. The same flux $q_N$ flows through all $N+1$ gaps.
3. For successive surfaces with temperatures $T_0, T_1, \dots, T_{N+1}$, $T_{i}^4 - T_{i+1}^4 = \dfrac{q_N}{\sigma}$ holds. When we add the equations, the intermediate temperatures cancel out: $T_0^4 - T_{N+1}^4 = (N+1)\dfrac{q_N}{\sigma}$.
4. This proves the statement:

$$q_N = \dfrac{\sigma(T_0^4 - T_{N+1}^4)}{N+1} = \dfrac{q_0}{N+1}$$

5. Without shields:

$$\begin{aligned}q_0 &= 5.67 \cdot 10^{-8} \cdot (1200^4 - 400^4)\,\mathrm{W/m^2} \\ &\approx 1.16 \cdot 10^5\,\mathrm{W/m^2}\end{aligned}$$

6. With three:

$$\begin{aligned}q_3 &= \dfrac{116.1}{4}\,\mathrm{kW/m^2} \\ &\approx 29.0\,\mathrm{kW/m^2}\end{aligned}$$

7. The first shield (in $\mathrm{K^4}$):

$$\begin{aligned}T_1^4 &= 1200^4 - \dfrac{1}{4}(1200^4 - 400^4) \\ &\approx 1.56 \cdot 10^{12}\end{aligned}$$

So $T_1 \approx 1118\,\mathrm{K}$.

8. Answer: the flux falls from $116$ to $29\,\mathrm{kW/m^2}$, and the first shield is at about $1120\,\mathrm{K}$. Shields made of polished metal would reduce the flux much further because of their low emissivity.

## Drugače: Na sliki

The graph for skin at $306\,\mathrm{K}$: the solid line is Planck's curve, the dashed one the classical prediction.

:::risba graf
opis: The spectrum of skin at 306 K. Planck's curve has a peak of 34.5 at 9.5 micrometres and then falls. The classical curve is four times higher at 20 micrometres, rises steeply towards shorter wavelengths and leaves the picture at about 17 micrometres. At 50 micrometres the curves are already close.
x: 0 .. 60 | 10 | λ [μm]
y: 0 .. 100 | 20 | j_λ
višina: 210
f: 3,7418*10^8/(x^5*(exp(14388/(x*306))-1)) | modra debelo | 1 .. 50
f: 26007*306/x^4 | oranžna črtkano | 16,8 .. 50
točka: 9,47; 34,5
napis: 19; 80 | classical | desno
napis: 9,47; 42 | Planck | sredina
:::

Read the picture from right to left. On the right the photons are tiny and the curves approach each other. As you move to the left, the classical curve escapes upwards. Planck's curve turns over, because there is not enough thermal energy for expensive photons. The area under the solid line is $497\,\mathrm{W/m^2}$, the same as $\sigma T^4$. The area under the dashed line would be infinite; historically this is called the **ultraviolet catastrophe**.

## Drugače: Uporaba v stroki

**Biochemistry and medicine.** A thermal imaging camera measures in the band from $8$ to $14\,\mu\mathrm{m}$. This is where the peak of the skin's radiation lies, and the atmosphere is highly transparent there. An area that is warmer by $1\,\mathrm{K}$ radiates about $1.3\,\%$ more, which the camera detects.

**Food technology.** An infrared thermometer monitors the cold chain without contact. Over shiny aluminium foil it fails, because it sees the reflection of the surroundings; you should measure a matt part of the packaging or a label.

**Materials and manufacturing.** A pyrometer, which measures temperature from radiation, monitors melts and rolled stock. A two-colour pyrometer measures the ratio of the fluxes at two neighbouring wavelengths. If the emissivity is approximately the same at both, it cancels and does not need to be known.

**Energy engineering and astrophysics.** Selective coatings, glass with a low-emissivity layer and the multilayer insulation of satellites make use of the same idea: a small $\varepsilon$ where the body emits thermal radiation. An astronomer reads the temperature of a star from its spectrum, and then obtains its radius from its luminosity.

## Drugače: Bolj natančno

**The peak depends on the variable.** If we plot the spectrum per unit frequency, the peak is at $x \approx 2.821$, not at $4.965$. That is why $\lambda_\mathrm{m}\nu_\mathrm{m} \ne c$. The peak of a density is not a special point in nature, but the area under a part of the spectrum is the same whichever variable we choose.

**Direction and geometry.** A black surface radiates according to Lambert's law: the power per solid angle is proportional to the cosine of the angle from the normal. This gives the factor $\pi$ in Planck's law for the half-space. When the surroundings do not completely enclose the body, the net flux also contains the *view factor*, the fraction of the emitted flux that hits the other surface.

**Grey bodies.** The equation for the net power assumes that $\varepsilon$ does not depend on wavelength; such a body is *grey*. Between two large parallel grey plates we multiply the flux between black ones by the factor $\dfrac{1}{1/\varepsilon_1 + 1/\varepsilon_2 - 1}$, because the radiation is reflected several times between them.

## Preveri se

? The graph shows the spectra of two black bodies. Each is drawn on its own scale, so that its peak is $1$. How many times greater is the flux density emitted by body A?
:::risba graf
opis: Two black-body spectra, each on its own scale with a peak of 1. The peak of curve A is at 5 micrometres and the peak of curve B is at 10 micrometres.
x: 0 .. 30 | 5 | λ [μm]
y: 0 .. 1,2 | 0,2 | fraction of the peak
f: (5/x)^5*142,3/(exp(24,825/x)-1) | modra debelo | 1 .. 25
f: (10/x)^5*142,3/(exp(49,65/x)-1) | oranžna črtkano | 1 .. 25
točka: 5; 1 | A | nad
točka: 10; 1 | B | nad
:::
- The same, because the peaks are equally high.
~ Each curve has its own scale, so you must not compare the heights. Compare the positions of the peaks.
- $2$ times.
~ This is the ratio of the temperatures. The flux density increases with the fourth power.
+ $16$ times.
- $32$ times.
~ The height of the peak increases with the fifth power of the temperature. The area, that is, the total flux, increases with the fourth.
> The peaks are at $5$ and $10\,\mu\mathrm{m}$, so by Wien's law $T_\mathrm{A} = 2T_\mathrm{B}$. By the Stefan-Boltzmann law the ratio of the fluxes is $2^4 = 16$.

? Estimate the wavelength (in micrometres) at which the surface of a body with a temperature of $37\,^\circ\mathrm{C}$ radiates most strongly.
= 9.35 μm | 0.15
~ 78.3 | You inserted degrees Celsius into Wien's law. You need kelvins: $37 + 273 = 310$.
~ 0.107 | You inverted the fraction: $\lambda_\mathrm{m} = k_\mathrm{W}/T$, not $T/k_\mathrm{W}$.
> $\lambda_\mathrm{m} = \dfrac{2898}{310}\,\mu\mathrm{m} \approx 9.35\,\mu\mathrm{m}$, the mid-infrared region. This is where thermal imaging cameras measure.

? Why do we humans not glow visibly in complete darkness, although we emit about $500\,\mathrm{W/m^2}$?
- Because a body stops radiating when the walls are at room temperature.
~ A body always radiates. In equilibrium with the walls only the net flux is zero.
- Because our emissivity in the infrared is too low.
~ On the contrary, it is about $0.98$. We radiate almost like a black body, just not in the visible region.
+ Because the energy of a visible photon is much greater than $kT$, so there are almost no such photons.
- Because the total emitted power is too small for the eye.
~ There is enough power; the eye would detect even a tiny fraction of it. What matters is the wavelengths at which it arrives.
> A visible photon has about $2\,\mathrm{eV}$, while $kT$ at $310\,\mathrm{K}$ is only about $0.027\,\mathrm{eV}$. Planck's factor $1/(e^x - 1)$ at $x \approx 75$ is immeasurably small.

? The surface of a hotplate at $300\,\mathrm{K}$ emits a certain flux. To what temperature (in kelvins) must it be heated to emit $81$ times that flux? The emissivity does not change.
= 900 K | 5
~ 24300 | The flux is not proportional to $T$ but to $T^4$. You must take the fourth root of $81$.
~ 2700 | You took the square root. You need the fourth root: $\sqrt[4]{81} = 3$.
> $\left(\dfrac{T}{300\,\mathrm{K}}\right)^4 = 81$, so $T = 3 \cdot 300\,\mathrm{K} = 900\,\mathrm{K}$.

? A pyrometer calculates temperature from the total radiation and assumes $\varepsilon = 1$. We point it at a melt with a temperature of $1200\,\mathrm{K}$ and an emissivity of $0.3$; the radiation of the surroundings is negligible. What does it show?
- $360\,\mathrm{K}$, because the melt radiates with $30\,\%$ of the power.
~ The flux is indeed $30\,\%$, but the temperature is proportional to the fourth root of the flux.
+ About $890\,\mathrm{K}$, so too low.
- About $1620\,\mathrm{K}$, so too high.
~ The direction is reversed: the melt radiates less than a black body, so the instrument takes it to be cooler.
- $1200\,\mathrm{K}$, because the peak of the spectrum depends only on temperature.
~ That holds for the position of the peak of a grey body. This instrument measures the total flux, which also depends on the emissivity.
> $\sigma T_\mathrm{p}^4 = 0.3\,\sigma T^4$ holds, so $T_\mathrm{p} = \sqrt[4]{0.3} \cdot 1200\,\mathrm{K} \approx 0.74 \cdot 1200\,\mathrm{K} \approx 888\,\mathrm{K}$. That is why the correct emissivity must be set on the instrument.

<<RACUN
vrednost: 2898/523 | 5.54
vrednost: 5.67*10^-8*523^4/1000 | 4.242
vrednost: 0.90*0.50*5.67*10^-8*523^4/1000 | 1.91
vrednost: 0.98*5.67*10^-8*1.5*(306^4-295^4) | 99.5
vrednost: 4*0.98*5.67*10^-8*1.5*300.5^3*11 | 99.5
vrednost: (1361*(1.496*10^11/(6.96*10^8))^2/(5.67*10^-8))^(1/4)/1000 | 5.77
vrednost: (293^4+800/(5.67*10^-8))^(1/4)/1000 | 0.383
vrednost: (293^4+0.95*800/(0.10*5.67*10^-8))^(1/4)/1000 | 0.613
vrednost: (1000/(0.90*5.67*10^-8*0.020))^(1/4)/1000 | 0.995
vrednost: 2898/5770 | 0.502
vrednost: 3*0.95*5.67*10^-8*260^4/8740 | 0.0845
vrednost: 8740*(1/200^3-1/260^3)/(9*0.95*5.67*10^-8)/1000 | 1.23
enako: 2*pi*h*c^2*(k*T/(h*c))^4*pi^4/15 | 2*pi^5*k^4*T^4/(15*h^3*c^2)
odvod: x^5/(e^x-1) | x | 5*x^4/(e^x-1)-x^5*e^x/(e^x-1)^2
integral: 1/T^4 | T | 200 | 260 | (1/200^3-1/260^3)/3
vrednost: 5.67*10^-8*(1200^4-400^4)/1000 | 116.1
vrednost: (1200^4-(1200^4-400^4)/4)^(1/4)/1000 | 1.118
vrednost: 2898/310 | 9.35
vrednost: 0.3^(1/4)*1200/1000 | 0.888
vrednost: 0.98*5.67*10^-8*1.5*306^4/1000 | 0.731
vrednost: 0.98*5.67*10^-8*1.5*295^4/1000 | 0.631
vrednost: 1361*(1.496*10^11/(6.96*10^8))^2/10^7 | 6.29
vrednost: 920*0.0050*1900/1000 | 8.74
vrednost: 6.626*2.998/(4.965*1.381) | 2.90
vrednost: 300*81^(1/4) | 900
>>

:::simboli
j | radiant exitance (emitted flux density) | j = \frac{P}{S} | W/m^2
j_\lambda | spectral flux density | j_\lambda = \frac{\mathrm{d}j}{\mathrm{d}\lambda} | W/m^3 | in the graphs, per micrometre
P | emitted power | P = \varepsilon\sigma S T^4 | W
P_\mathrm{net} | net power emitted | P_\mathrm{net} = \varepsilon\sigma S\,(T^4 - T_o^4) | W
S | surface area of the body | | m^2
T | absolute temperature of the surface | | K
T_o | temperature of the surroundings | | K
\bar T | average of the temperatures of the body and the surroundings | \bar T = \frac{T + T_o}{2} | K
T_\odot | temperature of the Sun's surface | | K
T_1, T_2 | initial and final temperature | | K | in Task 3, $T_1$ is the temperature of the shield
\sigma | Stefan-Boltzmann constant | \sigma = \frac{2\pi^5k^4}{15h^3c^2} | W/(m^2\,K^4) | $5.67 \cdot 10^{-8}$
\varepsilon | emissivity | \varepsilon = \frac{j}{\sigma T^4} | – | between 0 and 1
\varepsilon_\lambda | emissivity at wavelength $\lambda$ | | –
a | absorptivity | | – | fraction of the flux absorbed
a_\lambda | absorptivity at wavelength $\lambda$ | | –
\lambda | wavelength | | m
\nu | frequency of the waves | \nu = \frac{c}{\lambda} | Hz
\lambda_\mathrm{m} | wavelength of the peak of the spectrum | \lambda_\mathrm{m} = \frac{k_\mathrm{W}}{T} | m
k_\mathrm{W} | Wien's constant | k_\mathrm{W} = \lambda_\mathrm{m}T | m\,K | $2.898 \cdot 10^{-3}$
h | Planck constant | | J\,s | $6.626 \cdot 10^{-34}$
c | speed of light in a vacuum | | m/s | in Task 1, specific heat capacity
k | Boltzmann constant | | J/K | $1.38 \cdot 10^{-23}$
x | ratio of the photon energy to $kT$ | x = \frac{hc}{\lambda kT} | –
e | base of the natural logarithm | | –
R | radius of the Sun | | m
r | Sun–Earth distance | | m | in Task 1, radius of the ball
j_0 | solar flux density above the atmosphere | | W/m^2
j_\mathrm{s} | solar flux density on the plate | | W/m^2
\rho | density of the ball | | kg/m^3
m | mass of the ball | m = \frac{4}{3}\pi r^3\rho | kg
N | number of radiation shields | | –
t | cooling time | | s
q | net flux density between the plates | q = \sigma(T_\mathrm{a}^4 - T_\mathrm{b}^4) | W/m^2
:::
