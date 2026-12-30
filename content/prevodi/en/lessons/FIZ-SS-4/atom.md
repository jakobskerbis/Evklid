---
izvirnik: 8713f7a56070
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your phone works out your position from the signals of GPS satellites. The signal travels at the speed of light, $3.00\cdot10^{8}\,\mathrm{m/s}$. If the clock on the satellite is off by one millionth of a second, the position is wrong by $3.00\cdot10^{8}\,\mathrm{m/s} \cdot 10^{-6}\,\mathrm{s} = 300\,\mathrm{m}$. The map would put you a few streets away.

That is why satellites carry **atomic clocks**. Today the second is defined using the caesium atom. The radiation emitted by caesium makes exactly $9\,192\,631\,770$ oscillations in one second. Every caesium atom in the world radiates at exactly this frequency.

Why are all atoms identical to the last digit? And why does a sodium street lamp, seen through a spectroscope clipped to a phone camera, show almost only a single yellow line at $589\,\mathrm{nm}$, while the phone's torch shows a continuous rainbow? A spectroscope is a device that splits light by wavelength. The answer lies in the structure of the atom.

## Razlaga

Let us start with an experiment. We connect a tube of low-pressure hydrogen to a high voltage and it glows. Through the spectroscope we do not see a rainbow, only four coloured lines. We calculate the photon energy as in the photoelectric effect, $W_f = \dfrac{hc}{\lambda}$, where $hc \approx 1240\,\mathrm{eV\,nm}$.

| Colour of the line | $\lambda$ [nm] | $W_f$ [eV] |
|---|---|---|
| red | $656$ | $1.89$ |
| blue-green | $486$ | $2.55$ |
| blue | $434$ | $2.86$ |
| violet | $410$ | $3.02$ |

So hydrogen emits only photons of these energies and no others. A spectrum made of individual lines is called a **line spectrum**.

Now for a list of numbers proposed by Niels Bohr. According to his model, the electron in a hydrogen atom can only have the energies

$$E_n = -\frac{13.6\,\mathrm{eV}}{n^2}, \quad n = 1, 2, 3, \ldots$$

These are $E_1 = -13.6\,\mathrm{eV}$, $E_2 = -3.40\,\mathrm{eV}$, $E_3 \approx -1.51\,\mathrm{eV}$, $E_4 = -0.85\,\mathrm{eV}$, $E_5 \approx -0.54\,\mathrm{eV}$ and $E_6 \approx -0.38\,\mathrm{eV}$. We explain why they are negative a little further down.

Find the pattern yourself: calculate $E_3 - E_2$ and $E_4 - E_2$. You get $1.89\,\mathrm{eV}$ and $2.55\,\mathrm{eV}$, exactly the energies of the first two lines. $E_5 - E_2 \approx 2.86\,\mathrm{eV}$ and $E_6 - E_2 \approx 3.02\,\mathrm{eV}$ match as well. All four visible lines are differences between some higher level and the level $n = 2$.

Now we can name the rule. The allowed energies of the electron in an atom are **energy levels**. The electron cannot have an energy between them. When it **jumps** from a higher level $E_z$ to a lower level $E_k$, the atom emits one photon with an energy equal to the difference:

$$h\nu = E_z - E_k$$

Because the levels are the same for all atoms of the same element, the lines are the same too. That is why all caesium atoms radiate at the same frequency.

:::premisli
Predict: can any hydrogen line that ends at $n = 2$ have an energy greater than $3.40\,\mathrm{eV}$?
---
No. The highest level is close to $0$, so the largest possible difference down to $n = 2$ is exactly $0 - (-3.40\,\mathrm{eV}) = 3.40\,\mathrm{eV}$. The lines crowd together towards this limit; the limiting wavelength is approximately $365\,\mathrm{nm}$.
:::

Why are the energies negative? We choose zero to be where the electron is free, far from the nucleus. A bound electron has less energy, so its energy is negative, just as with the work function of a metal. The level $n = 1$ is the **ground state**; the higher levels are **excited states**. To remove the electron from the ground state we need $13.6\,\mathrm{eV}$; this is the **ionisation energy** of hydrogen.

Be careful when comparing: $-0.85\,\mathrm{eV}$ is *more* than $-3.40\,\mathrm{eV}$. A larger $n$ means a higher level.

The reverse is also true. White light contains photons of all energies. When it passes through a cooler gas, the atoms **absorb** only those photons whose energy is exactly equal to the difference between two levels; the electron jumps upwards as it does so. Dark lines remain in the spectrum on a rainbow background. With hydrogen you need to be careful: in cold hydrogen almost all atoms are in the ground state $n = 1$, so it absorbs only ultraviolet photons. The dark *visible* lines of hydrogen appear where many atoms are in the level $n = 2$, for example in the atmosphere of a hot star. This is an **absorption spectrum**. The bright lines of a glowing gas are an **emission spectrum**. The glowing filament of a light bulb, however, gives a **continuous spectrum**, a rainbow without gaps.

:::premisli
Why are the dark lines in the absorption spectrum of hydrogen in exactly the same places as the bright lines in the emission spectrum?
---
Because the same levels are involved in both cases. In emission the electron falls from $E_z$ to $E_k$ and gives off a photon $E_z - E_k$; in absorption the same photon lifts the electron from $E_k$ to $E_z$. The energy difference is the same, so the wavelength is too.
:::

In the simulation below, “Bohr model and the hydrogen spectrum”, set the initial level to 3 and the final level to 2 (in the simulation the levels are called shells) and emit a photon. Repeat for the initial levels 4, 5 and 6. Watch how the lines crowd together towards the violet end. Then try the transition from 2 to 1: there is no line in the visible region, because the photon is ultraviolet.

## Rešeni primeri

### Example 1: the blue-green line

We observe a hydrogen tube with a spectroscope on a phone. The electron jumps from the level $n = 4$ to $n = 2$. What is the energy of the emitted photon and what is its wavelength?

**Podatki:** $E_4 = -0.85\,\mathrm{eV}$, $E_2 = -3.40\,\mathrm{eV}$, $hc = 1240\,\mathrm{eV\,nm}$
**Iščemo:** the photon energy $W_f$ and the wavelength $\lambda$

:::formula
$W_f = E_z - E_k$, $\quad \lambda = \dfrac{hc}{W_f}$
:::

**Rešitev:**

1. The photon energy is the difference between the levels, because the photon carries away all the energy the electron loses: $W_f = -0.85\,\mathrm{eV} - (-3.40\,\mathrm{eV}) = 2.55\,\mathrm{eV}$.
2. Wavelength: $\lambda = \dfrac{1240}{2.55} \approx 486$, so $486\,\mathrm{nm}$.
3. Answer: the photon has an energy of $2.55\,\mathrm{eV}$ and a wavelength of $486\,\mathrm{nm}$; this is the blue-green line.

### Example 2: a sodium lamp

A spectroscope on a phone shows that a sodium street lamp shines at $589\,\mathrm{nm}$. What is the energy difference between the two sodium levels between which the electron jumps? Give the result in eV and J.

**Podatki:** $\lambda = 589\,\mathrm{nm}$, $hc = 1240\,\mathrm{eV\,nm}$, $1\,\mathrm{eV} = 1.60\cdot10^{-19}\,\mathrm{J}$
**Iščemo:** the difference between the levels $\Delta E$

:::formula
$\Delta E = W_f = \dfrac{hc}{\lambda}$
:::

**Rešitev:**

1. The difference between the levels is equal to the energy of the emitted photon: $\Delta E = \dfrac{1240}{589} \approx 2.11$, so $2.11\,\mathrm{eV}$.
2. In joules: $2.11 \cdot 1.60\cdot10^{-19} \approx 3.38\cdot10^{-19}$, so $3.38\cdot10^{-19}\,\mathrm{J}$.
3. Answer: the levels differ by $2.11\,\mathrm{eV}$ ($3.38\cdot10^{-19}\,\mathrm{J}$). Cold sodium vapour would absorb exactly this yellow colour from white light.

### Example 3: does a phone screen excite hydrogen?

A phone screen shines with wavelengths from $400$ to $700\,\mathrm{nm}$. Can this light excite a hydrogen atom that is in the ground state?

**Podatki:** $\lambda_{\min} = 400\,\mathrm{nm}$, $\lambda_{\max} = 700\,\mathrm{nm}$, $E_1 = -13.6\,\mathrm{eV}$, $E_2 = -3.40\,\mathrm{eV}$, $hc = 1240\,\mathrm{eV\,nm}$
**Iščemo:** whether any photon from the screen has enough energy for the transition from $n = 1$ to $n = 2$

:::formula
$W_f = E_2 - E_1$ (the smallest possible jump upwards), $\quad W_f = \dfrac{hc}{\lambda}$
:::

**Rešitev:**

1. The smallest energy that excites the atom is the jump to the nearest level: $E_2 - E_1 = -3.40\,\mathrm{eV} - (-13.6\,\mathrm{eV}) = 10.2\,\mathrm{eV}$.
2. The photon with the shortest wavelength has the greatest energy: $W_f = \dfrac{1240}{400} = 3.10$, so $3.10\,\mathrm{eV}$.
3. Your turn: compare the two energies and answer the question. Then calculate what wavelength a photon would need to have to excite the atom to $n = 2$.

:::premisli
What is the answer?
---
$3.10\,\mathrm{eV} < 10.2\,\mathrm{eV}$, so the light from the screen does not excite hydrogen in the ground state; photons with an even longer wavelength have even less energy. The photon needed has $\lambda = \dfrac{1240\,\mathrm{eV\,nm}}{10.2\,\mathrm{eV}} \approx 122\,\mathrm{nm}$, which is ultraviolet light.
:::

## Pogoste napake

- **“An atom absorbs every photon that has enough energy.”** You reach this conclusion if you carry over the rule from the photoelectric effect. In a transition between levels the photon energy must be *exactly* equal to the difference between the levels; a photon with $2.00\,\mathrm{eV}$ passes through hydrogen unhindered. The exception is ionisation: a photon with more than $13.6\,\mathrm{eV}$ removes the electron, and the electron carries away the excess as kinetic energy.
- **Wavelength from the energy of a single level.** Anyone who calculates $\lambda = \dfrac{1240}{3.40}$ for the transition $3 \to 2$ forgets that the photon carries away the *difference*. The correct calculation is $\dfrac{1240}{1.89} \approx 656\,\mathrm{nm}$.
- **“$-0.85$ is less than $-3.40$.”** Because the numbers are negative, $-0.85\,\mathrm{eV}$ is the greater energy. A higher $n$ means a higher level, closer to zero.
- **“A bigger jump gives a longer wavelength.”** A bigger jump gives more energy and therefore a *shorter* wavelength. The jump $2 \to 1$ ($10.2\,\mathrm{eV}$) is ultraviolet, while $3 \to 2$ ($1.89\,\mathrm{eV}$) is red.
- **“Absorption lines are in different places from emission lines.”** They are in the same places, because the same pairs of levels are involved; only the direction of the jump is reversed.

## Povzetek

- An electron in an atom can only have certain energies, the energy levels; for hydrogen $E_n = -\dfrac{13.6\,\mathrm{eV}}{n^2}$.
- In a jump downwards the atom emits a photon, in a jump upwards it absorbs one: $h\nu = E_z - E_k$.
- $n = 1$ is the ground state, the higher levels are excited states; the ionisation energy of hydrogen is $13.6\,\mathrm{eV}$.
- A gas emits a line emission spectrum; white light through a cold gas gives an absorption spectrum with dark lines in the same places.
- Every element has its own levels and therefore its own spectrum; we identify elements by it.
- The visible lines of hydrogen (the Balmer series) end at $n = 2$: $656$, $486$, $434$ and $410\,\mathrm{nm}$.

## Drugače: Korak za korakom s številkami

How many different lines can hydrogen emit when the electron is at $n = 4$?

1. List the levels: $E_4 = -0.85\,\mathrm{eV}$, $E_3 = -1.51\,\mathrm{eV}$, $E_2 = -3.40\,\mathrm{eV}$, $E_1 = -13.6\,\mathrm{eV}$.
2. List all the jumps downwards. The electron can jump directly or step by step: $4 \to 3$, $4 \to 2$, $4 \to 1$, $3 \to 2$, $3 \to 1$, $2 \to 1$. That makes six lines.
3. Calculate the differences: $0.66$; $2.55$; $12.75$; $1.89$; $12.09$ and $10.2\,\mathrm{eV}$.
4. Divide $1240\,\mathrm{eV\,nm}$ by each of them: approximately $1880$, $486$, $97$, $656$, $103$ and $122\,\mathrm{nm}$.
5. Sort them: only $486\,\mathrm{nm}$ and $656\,\mathrm{nm}$ are visible. The line at $1880\,\mathrm{nm}$ is infrared, the other three are ultraviolet.

Rule: the biggest jump gives the shortest wavelength.

## Drugače: Kot zgodba

In 1885 the Swiss teacher Johann Balmer was looking at four measured wavelengths of hydrogen: $656$, $486$, $434$ and $410\,\mathrm{nm}$. He could not explain the physics, but he looked for a pattern, just as you look for one in a sequence of numbers. He found it:

$$\lambda = 364.6\,\mathrm{nm} \cdot \frac{n^2}{n^2 - 4}$$

For $n = 3$ it gives $656\,\mathrm{nm}$, and for $n = 4$ it gives $486\,\mathrm{nm}$. Why exactly this, nobody knew.

Almost thirty years later, in 1913, Niels Bohr proposed a bold idea: an electron in an atom cannot have just any energy, only certain ones, as if it were standing on a staircase rather than a ramp. When it jumps from a higher step to a lower one, it gives off a photon that carries away the difference. From this idea he obtained $E_n = -\dfrac{13.6\,\mathrm{eV}}{n^2}$, and Balmer's formula followed from it by itself. The number $364.6\,\mathrm{nm}$ is exactly the wavelength of the photon with approximately $3.40\,\mathrm{eV}$ emitted when an electron falls from infinity to $n = 2$.

Today the same idea is at work in your phone: the atomic clocks in satellites count the oscillations of the radiation that caesium gives off when it jumps between two of its levels.

## Preveri se

? White light passes through thin hydrogen in the atmosphere of a hot star, where many atoms are in the level $n = 2$, and then through a spectroscope. Which description of the spectrum is correct?
+ A rainbow with dark lines at $656$, $486$, $434$ and $410\,\mathrm{nm}$.
- A dark background with bright coloured lines at $656$, $486$, $434$ and $410\,\mathrm{nm}$.
~ This is the emission spectrum of a glowing gas. When white light passes through a gas, the rainbow remains but the absorbed colours are missing from it.
- A continuous rainbow without lines.
~ Hydrogen atoms absorb photons with energies that match the differences between levels, so these colours are missing.
- A rainbow with dark lines in different places from the emission lines of hydrogen.
~ Absorption and emission take place between the same pairs of levels, so the lines are in the same places.
> Absorption spectrum: the atoms take from the white light only photons with an energy that is exactly the difference between levels, so dark lines appear in the places of the emission lines.

? A phone screen shines green at $530\,\mathrm{nm}$. By approximately how much do the two levels differ between which an electron jumps when it emits such a photon?
- By approximately $0.2\,\mathrm{eV}$.
~ Too small by a factor of ten: $\dfrac{1240}{530}$ is a little more than $2$, not $0.2$.
+ By approximately $2\,\mathrm{eV}$.
- By approximately $20\,\mathrm{eV}$.
~ Too large by a factor of ten. Such photons would already be far into the ultraviolet.
- By approximately $530\,\mathrm{eV}$.
~ The wavelength in nm is not the energy in eV. You get the energy by dividing $hc$ by $\lambda$.
> $W_f \approx \dfrac{1240\,\mathrm{eV\,nm}}{530\,\mathrm{nm}} \approx 2.3\,\mathrm{eV}$, so approximately $2\,\mathrm{eV}$; visible photons have from about $1.7$ to $3.3\,\mathrm{eV}$.

? Why does every element have its own characteristic line spectrum?
- Because every element has atoms of a different colour.
~ Atoms have no colour. The colour of light is determined by the photon energy, and that by the difference between levels.
+ Because every element has its own energy levels, and the photons carry the differences between them.
- Because every element emits light of only one wavelength.
~ Most elements have many lines; hydrogen has four in the visible region. It is the whole set of lines that is characteristic.
> The levels depend on the structure of the atom (the charge of the nucleus and the number of electrons). Different levels mean different differences and therefore different lines, so we can identify an element by its spectrum, for example in stars.

? Hydrogen emits a photon with an energy of $12.09\,\mathrm{eV}$. Between which two levels did the electron jump?
- From $n = 2$ to $n = 1$.
~ This jump gives $-3.40 - (-13.6) = 10.2\,\mathrm{eV}$.
+ From $n = 3$ to $n = 1$.
- From $n = 3$ to $n = 2$.
~ This jump gives only $1.89\,\mathrm{eV}$, the red line.
- From $n = 1$ to $n = 3$.
~ A jump upwards absorbs a photon, it does not emit one. An emitted photon means a jump downwards.
> $E_3 - E_1 \approx -1.51\,\mathrm{eV} - (-13.6\,\mathrm{eV}) = 12.09\,\mathrm{eV}$.

? An imaginary atom has only three levels: $-10\,\mathrm{eV}$, $-4\,\mathrm{eV}$ and $-1\,\mathrm{eV}$. The electron is in the highest one. Photons of which energies can the atom emit as the electron returns to the ground state?
- Only $9\,\mathrm{eV}$.
~ The electron can also jump step by step, first to $-4\,\mathrm{eV}$ and then to $-10\,\mathrm{eV}$.
- $1\,\mathrm{eV}$, $4\,\mathrm{eV}$ and $10\,\mathrm{eV}$.
~ These are the sizes of the levels. The photon carries away the difference between two levels, not the energy of one level.
+ $3\,\mathrm{eV}$, $6\,\mathrm{eV}$ and $9\,\mathrm{eV}$.
- Only $3\,\mathrm{eV}$ and $6\,\mathrm{eV}$.
~ You forgot the direct jump from $-1\,\mathrm{eV}$ to $-10\,\mathrm{eV}$, which gives $9\,\mathrm{eV}$.
> Differences: $-1 - (-4) = 3\,\mathrm{eV}$, $-4 - (-10) = 6\,\mathrm{eV}$, $-1 - (-10) = 9\,\mathrm{eV}$. Every pair of levels gives its own line.

? The electron in a hydrogen atom jumps from the level $n = 3$ to $n = 2$. What is the wavelength of the emitted photon? Take $hc = 1240\,\mathrm{eV\,nm}$ and enter the result in nanometres.
= 656 nm | 4
~ 1.89 | This is the photon energy in eV. You get the wavelength from $\lambda = \dfrac{hc}{W_f}$.
~ 365 | You used only the energy of the level $n = 2$. The photon carries the difference $E_3 - E_2$.
> $E_3 = -\dfrac{13.6}{9}\,\mathrm{eV} \approx -1.51\,\mathrm{eV}$, $E_2 = -3.40\,\mathrm{eV}$, $W_f \approx 1.89\,\mathrm{eV}$. $\lambda = \dfrac{1240\,\mathrm{eV\,nm}}{1.89\,\mathrm{eV}} \approx 656\,\mathrm{nm}$: the red Balmer line.

? How much energy is needed to remove an electron from the level $n = 2$ completely from a hydrogen atom? Enter the result in eV.
= 3.40 eV | 0.01
~ 13.6 | This is the ionisation energy from the ground state $n = 1$. An electron at $n = 2$ is bound more weakly.
~ 10.2 | This is the energy for the transition from $n = 1$ to $n = 2$, not for removal.
> A removed electron has the energy $0$. We need $0 - E_2 = \dfrac{13.6\,\mathrm{eV}}{4} = 3.40\,\mathrm{eV}$.

:::simboli
E_n | energy of the n-th level of hydrogen | E_n = -\frac{13.6\,\mathrm{eV}}{n^2} | eV
n | number of the energy level | | – | n = 1, 2, 3, …
h | Planck constant | | J\,s | in calculations hc ≈ 1240 eV nm
\nu | frequency of the emitted photon | | Hz
E_z | initial (higher) energy level | | eV | in absorption this is the final level
E_k | final (lower) energy level | | eV | not kinetic energy
W_f | photon energy | W_f = \dfrac{hc}{\lambda} | eV
\lambda | wavelength of light | \lambda = \dfrac{hc}{W_f} | nm
c | speed of light | | m/s | 3{,}00 · 10⁸ m/s
\Delta E | difference between energy levels | \Delta E = W_f = \dfrac{hc}{\lambda} | eV
E_1, E_2 | energies of the first and second levels | | eV | E₁ = −13.6 eV, E₂ = −3.40 eV
:::
