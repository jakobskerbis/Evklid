---
izvirnik: cd0d9e7844b3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A radio telescope tuned to $5009\,\mathrm{MHz}$ detects, in clouds of hot gas between the stars, hydrogen atoms that are almost as large as bacteria. In them the electron is on average more than $0.6\,\mathrm{\mu m}$ away from the proton, several thousand times farther than in the ground state. In air such an atom could not exist: at room conditions a sphere of this radius contains more than twenty million molecules.

The same proton and the same electron also emit ultraviolet light at $122\,\mathrm{nm}$ and red light at $656\,\mathrm{nm}$. All these lines, from radio to ultraviolet, are described by a single formula with two integers. The same pattern lets a handheld X-ray analyser tell copper from zinc and find lead in electronic waste or in soil.

What do the integers mean, and what does the atom they describe look like?

## Razlaga

### A picture that tells almost everything: the energy level diagram

An atom has only certain energies. In a transition between two of them it emits or absorbs a photon with an energy equal to the difference. You can draw the energies of hydrogen as shelves: the height is the energy, and a downward arrow is an emitted photon.

:::risba skica
opis: The energy level diagram of hydrogen in electronvolts. The level n = 1 is at −13.60, n = 2 at −3.40, n = 3 at −1.51, n = 4 at −0.85, and the ionisation limit is at 0. Above 0 is the continuous range of the free electron. The three arrows of the Lyman series end at n = 1, the two arrows of the Balmer series at n = 2, and the one arrow of the Paschen series at n = 3.
območje: 0; -14,6 .. 13; 1,6
enota: 23
pravokotnik: 2,6; 0 .. 11,2; 0,9 | siva ozadje
napis: 6,9; 0,45 | free electron | sredina
črta: 2,6; 0 -> 11,2; 0 | siva črtkano
črta: 2,6; -0,85 -> 11,2; -0,85 | debelo
črta: 2,6; -1,51 -> 11,2; -1,51 | debelo
črta: 2,6; -3,4 -> 11,2; -3,4 | debelo
črta: 2,6; -13,6 -> 11,2; -13,6 | debelo
napis: 1,2; 0,25 | 0 eV | sredina
napis: 1,2; -0,65 | −0,85 | sredina
napis: 1,2; -1,6 | −1,51 | sredina
napis: 1,2; -3,4 | −3,40 | sredina
napis: 1,2; -13,6 | −13,60 | sredina
napis: 12,1; -0,65 | n = 4 | sredina
napis: 12,1; -1,6 | n = 3 | sredina
napis: 12,1; -3,4 | n = 2 | sredina
napis: 12,1; -13,6 | n = 1 | sredina
puščica: 3,4; -3,4 -> 3,4; -13,5 | | desno | modra
puščica: 4,4; -1,51 -> 4,4; -13,5 | | desno | modra
puščica: 5,4; -0,85 -> 5,4; -13,5 | | desno | modra
puščica: 7,3; -1,51 -> 7,3; -3,35 | | desno | oranžna
puščica: 8,3; -0,85 -> 8,3; -3,35 | | desno | oranžna
puščica: 10,2; -0,85 -> 10,2; -1,46 | | desno | zelena
napis: 7,3; -9 | Lyman | sredina
napis: 7,8; -4,3 | Balmer | sredina
napis: 10; -2,4 | Paschen | sredina
podnapis: The levels of hydrogen and the beginnings of three series
:::

Towards the top the shelves get closer together. Transitions with the same lower level form a **series**:

| series | first line | limit |
|---|---|---|
| Lyman, $n_1 = 1$ | $121.57$ | $91.18$ |
| Balmer, $n_1 = 2$ | $656.5$ | $364.71$ |
| Paschen, $n_1 = 3$ | $1875.6$ | $820.6$ |

These are wavelengths in vacuum, in nanometres; $n_1$ is the lower level. The first line belongs to the smallest jump, the limit to the transition from the edge, where the electron is only just bound. Four strong Balmer lines are in the visible part of the spectrum. In air we measure them at $656.279$, $486.135$, $434.047$ and $410.173\,\mathrm{nm}$.

Why mention air? Air slows light down slightly. The frequency stays the same, but in the visible range the wavelength is shorter by a factor of about $1.0003$. For visible light, atlases of spectra therefore often give the values in air.

### From lines to a formula

In 1885 Balmer wrote the visible lines in a single formula, and Rydberg generalised it. For a transition from level $n_2$ to $n_1 < n_2$ we have

$$\frac{1}{\lambda} = R_{\mathrm H}\left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right)$$

$$R_{\mathrm H} = 109\,677.58\,\mathrm{cm^{-1}}$$

The quantity $1/\lambda$ is the **wavenumber**. Spectroscopists measure it in $\mathrm{cm^{-1}}$ and use it directly as an energy, since $E = hc/\lambda$:

$$1\,\mathrm{eV} \;\leftrightarrow\; 8065.54\,\mathrm{cm^{-1}}$$

More important than the numbers themselves is the form: every line is a *difference of two terms* of the form $R_{\mathrm H}/n^2$. If you know the terms, you know all the lines. In 1913 Bohr recognised them as the energies of the atom.

### Bohr's model: what it gets right and where it fails

Bohr assumed that the electron circles only in orbits in which it does not radiate, and that its angular momentum in them is an integer multiple of $\hbar$.

**Derivation.** Let the nuclear charge be $Ze_0$ and let $\mu$ be the reduced mass: by using it instead of the electron mass $m_e$ we take into account that the nucleus also moves slightly. The centripetal force is provided by the electric attraction; the second condition is Bohr's:

$$\frac{\mu v^2}{r} = \frac{Ze_0^2}{4\pi\varepsilon_0r^2}$$

$$\mu vr = n\hbar$$

From the second equation we express $v$ and insert it into the first:

$$r_n = \frac{n^2}{Z}\,a$$

$$a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2}$$

The kinetic energy is half the magnitude of the potential energy, so the total energy is $-\frac{Ze_0^2}{8\pi\varepsilon_0r_n}$. $\blacksquare$

$$E_n = -hcR_\infty\,\frac{\mu}{m_e}\,\frac{Z^2}{n^2}$$

Here $hcR_\infty = 13.60569\,\mathrm{eV}$ and $\frac{\mu}{m_e} = \frac{1}{1 + m_e/M}$, where $M$ is the mass of the nucleus. For hydrogen $\frac{\mu}{m_e} = 0.999456$, and the ground state is at $-13.598\,\mathrm{eV}$. The length $a$ is $52.95\,\mathrm{pm}$; for an infinitely heavy nucleus it is the Bohr radius $a_0 = 52.918\,\mathrm{pm}$.

| what | Bohr | measurement |
|---|---|---|
| energies of $\mathrm H$, $\mathrm{He^+}$ | correct | the same |
| $L$ for $n = 1$ | $\hbar$ | $0$ |
| shape for $n = 1$ | ring | sphere |
| line intensities | not given | measurable |
| energy of $\mathrm{He}$ | wrong | $24.6\,\mathrm{eV}$ |

“The same” means up to tiny corrections; the last row gives the measured ionisation energy. Quantum mechanics agrees with measurement in the other rows too; for helium and heavier atoms it calculates with approximations.

The model was a decisive step, but it is not a scaled-down picture of the atom. It gets the energies right because $1/n^2$ is a special property of the $1/r$ attraction. With a second electron this special property disappears, and the agreement with it.

### Four numbers instead of an orbit

The Schrödinger equation knows no orbits. Its solutions for hydrogen are the wave functions $\psi_{nlm}$; the derivation is in the lesson *Angular momentum and the hydrogen atom*. Here we need the result.

**Definition.** An **orbital** is a wave function of one electron that depends on position. In hydrogen it is specified by three quantum numbers, together with spin by four:

| number | values | determines |
|---|---|---|
| principal $n$ | $1, 2, \dots$ | the energy |
| orbital $l$ | $0, \dots, n - 1$ | the magnitude $L$ |
| magnetic $m$ | $-l, \dots, l$ | $L_z = m\hbar$ |
| spin $m_s$ | $\pm\frac{1}{2}$ | $S_z = m_s\hbar$ |

$L_z$ and $S_z$ are the projections of the orbital angular momentum and of the spin onto a chosen axis. The magnitude of the orbital angular momentum is

$$L = \sqrt{l(l + 1)}\,\hbar$$

Instead of $l = 0, 1, 2, 3$ we write the letters $\mathrm s$, $\mathrm p$, $\mathrm d$, $\mathrm f$. So the label $3\mathrm d$ means $n = 3$, $l = 2$.

**Theorem.** The level $n$ has $2n^2$ states.

**Proof.** For a given $l$ there are $2l + 1$ values of $m$, so $\sum_{l=0}^{n-1}(2l + 1) = n^2$ (the sum of the first $n$ odd numbers). Spin doubles the number. $\blacksquare$

That all $2n^2$ states have the same energy is only approximately true. The spin–orbit coupling and relativistic corrections separate the levels in hydrogen by a few hundred-thousandths of an electronvolt or less. This is the **fine structure**.

### The shape of orbitals

An orbital is the product of a radial part and an angular part. The angular part tells us in which directions the wave function is large. In the figure the distance from the centre to the edge is proportional to its absolute value in that direction, and the signs $+$ and $-$ are the signs of the function.

:::risba skica
opis: Four polar diagrams of the angular part in a vertical plane. The s orbital is a circle with a plus sign. The p z orbital has a circle with a plus at the top and a circle with a minus at the bottom. The d z² orbital has two large lobes with a plus along the z axis and smaller lobes with a minus at the sides. The d xz orbital has four lobes between the axes with alternating signs.
območje: 0; 0 .. 12; 13
enota: 24
krog: 3,00; 10,00 | 1,2 | modra ozadje
puščica: 3,00; 7,90 -> 3,00; 12,40 | | desno | siva
napis: 3,45; 12,30 | z | sredina
napis: 3,50; 10,00 | + | sredina
napis: 3,00; 7,40 | s | sredina
krog: 9,00; 10,90 | 0,9 | modra ozadje
krog: 9,00; 9,10 | 0,9 | oranžna ozadje
puščica: 9,00; 7,90 -> 9,00; 12,40 | | desno | siva
napis: 9,45; 12,30 | z | sredina
napis: 9,40; 10,90 | + | sredina
napis: 9,40; 9,10 | − | sredina
napis: 9,00; 7,40 | p_z | sredina
lik: 3,00; 3,60 -> 2,75; 3,82 -> 2,56; 4,11 -> 2,44; 4,43 -> 2,40; 4,75 -> 2,46; 5,05 -> 2,59; 5,29 -> 2,78; 5,45 -> 3,00; 5,50 -> 3,22; 5,45 -> 3,41; 5,29 -> 3,54; 5,05 -> 3,60; 4,75 -> 3,56; 4,43 -> 3,44; 4,11 -> 3,25; 3,82 -> 3,00; 3,60 | modra ozadje
lik: 3,00; 3,60 -> 3,25; 3,38 -> 3,44; 3,09 -> 3,56; 2,77 -> 3,60; 2,45 -> 3,54; 2,15 -> 3,41; 1,91 -> 3,22; 1,75 -> 3,00; 1,70 -> 2,78; 1,75 -> 2,59; 1,91 -> 2,46; 2,15 -> 2,40; 2,45 -> 2,44; 2,77 -> 2,56; 3,09 -> 2,75; 3,38 -> 3,00; 3,60 | modra ozadje
lik: 3,00; 3,60 -> 3,17; 3,70 -> 3,34; 3,77 -> 3,51; 3,81 -> 3,66; 3,81 -> 3,78; 3,78 -> 3,87; 3,74 -> 3,93; 3,67 -> 3,95; 3,60 -> 3,93; 3,53 -> 3,87; 3,46 -> 3,78; 3,42 -> 3,66; 3,39 -> 3,51; 3,39 -> 3,34; 3,43 -> 3,17; 3,50 -> 3,00; 3,60 | oranžna ozadje
lik: 3,00; 3,60 -> 2,83; 3,50 -> 2,66; 3,43 -> 2,49; 3,39 -> 2,34; 3,39 -> 2,22; 3,42 -> 2,13; 3,46 -> 2,07; 3,53 -> 2,05; 3,60 -> 2,07; 3,67 -> 2,13; 3,74 -> 2,22; 3,78 -> 2,34; 3,81 -> 2,49; 3,81 -> 2,66; 3,77 -> 2,83; 3,70 -> 3,00; 3,60 | oranžna ozadje
puščica: 3,00; 1,50 -> 3,00; 6,00 | | desno | siva
napis: 3,45; 5,90 | z | sredina
napis: 3,30; 4,80 | + | sredina
napis: 3,30; 2,40 | + | sredina
napis: 3,60; 3,60 | − | sredina
napis: 2,40; 3,60 | − | sredina
napis: 3,00; 0,70 | d_{z²} | sredina
lik: 9,00; 3,60 -> 9,03; 3,95 -> 9,13; 4,28 -> 9,29; 4,56 -> 9,49; 4,78 -> 9,71; 4,92 -> 9,92; 4,98 -> 10,12; 4,96 -> 10,27; 4,87 -> 10,36; 4,72 -> 10,38; 4,52 -> 10,32; 4,31 -> 10,18; 4,09 -> 9,96; 3,89 -> 9,68; 3,73 -> 9,35; 3,63 -> 9,00; 3,60 | modra ozadje
lik: 9,00; 3,60 -> 9,35; 3,57 -> 9,68; 3,47 -> 9,96; 3,31 -> 10,18; 3,11 -> 10,32; 2,89 -> 10,38; 2,68 -> 10,36; 2,48 -> 10,27; 2,33 -> 10,12; 2,24 -> 9,92; 2,22 -> 9,71; 2,28 -> 9,49; 2,42 -> 9,29; 2,64 -> 9,13; 2,92 -> 9,03; 3,25 -> 9,00; 3,60 | oranžna ozadje
lik: 9,00; 3,60 -> 8,97; 3,25 -> 8,87; 2,92 -> 8,71; 2,64 -> 8,51; 2,42 -> 8,29; 2,28 -> 8,08; 2,22 -> 7,88; 2,24 -> 7,73; 2,33 -> 7,64; 2,48 -> 7,62; 2,68 -> 7,68; 2,89 -> 7,82; 3,11 -> 8,04; 3,31 -> 8,32; 3,47 -> 8,65; 3,57 -> 9,00; 3,60 | modra ozadje
lik: 9,00; 3,60 -> 8,65; 3,63 -> 8,32; 3,73 -> 8,04; 3,89 -> 7,82; 4,09 -> 7,68; 4,31 -> 7,62; 4,52 -> 7,64; 4,72 -> 7,73; 4,87 -> 7,88; 4,96 -> 8,08; 4,98 -> 8,29; 4,92 -> 8,51; 4,78 -> 8,71; 4,56 -> 8,87; 4,28 -> 8,97; 3,95 -> 9,00; 3,60 | oranžna ozadje
puščica: 9,00; 1,50 -> 9,00; 6,00 | | desno | siva
napis: 9,45; 5,90 | z | sredina
napis: 9,74; 4,34 | + | sredina
napis: 9,74; 2,86 | − | sredina
napis: 8,26; 2,86 | + | sredina
napis: 8,26; 4,34 | − | sredina
napis: 9,00; 0,70 | d_{xz} | sredina
podnapis: The angular part: dependence on direction, not the shape of the atom
:::

Where the function changes sign, its value is zero. Such a surface is a **node**. For $\mathrm p_z$ it is the $xy$ plane, for $\mathrm d_{xz}$ it is two planes, for $\mathrm d_{z^2}$ two cones. The orbitals in the figure are real functions; orbitals of this kind have $l$ angular nodes. The radial part has a further $n - l - 1$ **radial nodes**, which are spheres around the nucleus. For every orbital the total is $n - 1$: more nodes, higher energy.

The table of quantum numbers uses $m$, but chemistry uses the labels $x$, $y$, $z$. The $\mathrm p_z$ orbital is the state with $m = 0$. The $\mathrm p_x$ and $\mathrm p_y$ orbitals are equivalent combinations of the states with $m = 1$ and $m = -1$ and have no definite $m$. Both sets are equally correct as long as no direction is special.

### How far from the nucleus

The probability that the electron is at a distance between $r$ and $r + \mathrm dr$ is $P(r)\,\mathrm dr$, where $P(r) = r^2\lvert R(r)\rvert^2$ is the **radial density** and $R$ is the radial part. Look at three orbitals with the same $n = 3$ and therefore the same energy:

:::risba graf
opis: The radial probability density for n = 3. The 3d curve has one peak at 9. The 3p curve has a smaller peak at 3, a zero at 6 and a large peak at 12. The 3s curve has small peaks at 0.74 and 4.2, zeros at 1.9 and 7.1, and a large peak at 13.1. The main peaks are approximately 0.10 to 0.11 high.
x: 0 .. 26 | 2 | r/a
y: 0 .. 0,12 | 0,02 | P(r) · a
f: 0,148148*x^2*(1-2*x/3+2*x^2/27)^2*exp(-2*x/3) | modra debelo
f: 0,014632*x^4*(1-x/6)^2*exp(-2*x/3) | oranžna debelo
f: 0,0000812883*x^6*exp(-2*x/3) | zelena črtkano
napis: 7; 0,107 | 3d | sredina
napis: 2,7; 0,05 | 3p | sredina
napis: 17,6; 0,085 | 3s | sredina
podnapis: Three orbitals with the same energy in hydrogen
:::

- There are $n - l$ peaks and $n - l - 1$ nodes between them.
- For the largest allowed $l = n - 1$ there is a single peak, at $n^2a/Z$. So Bohr's radii return, but only as the peaks of a distribution and only for these states.
- The average is $\langle r\rangle = \frac{a}{2Z}\left[3n^2 - l(l + 1)\right]$. As $n$ increases, the atom grows approximately as $n^2$.

:::premisli
The main peak of the $3\mathrm s$ orbital is at $13\,a$, the peak of the $3\mathrm d$ orbital at $9\,a$. Which electron are you more likely to find *very close* to the nucleus, say closer than $a \approx 53\,\mathrm{pm}$?
---
The electron in $3\mathrm s$. The $3\mathrm s$ orbital has a small inner peak at $0.74\,a$; the probability of $r < a$ is about $1\,\%$. For $3\mathrm p$ it is $0.13\,\%$, for $3\mathrm d$ less than $0.001\,\%$, because near the nucleus the function grows as $r^l$. In hydrogen this does not affect the energy (without the fine structure). In atoms with several electrons, however, it is decisive: whichever electron comes closer to the nucleus feels a larger part of its charge.
:::

### What a picture of an orbital shows and what it does not

We usually draw an orbital as a surface that encloses a chosen fraction of the probability. In the sketch choose $n$, $l$ and $m$, and predict how many nodes the orbital has and what kind they are. Start with $3\mathrm p_z$, then move the surface from $90$ to $99\,\%$. Finally, compare $3\mathrm s$, $3\mathrm p$ and $3\mathrm d$: where are the zeros of $P(r)$, and how many angular nodes are there?

:::skica vozli-orbitale/orbitala
opis: Interactive sketch. A cross-section of a hydrogen orbital through the nucleus and the radial density P(r), initially for 3p z with m = 0. The student chooses n from 1 to 4, l from 0 to 2 and m, and predicts the number of spherical and angular nodes. For 3p there is a spherical node at a distance of 6 a and an angular node in the xy plane. The surface enclosing 90 per cent of the probability reaches out to 20.7 a, the one enclosing 99 per cent to 26.5 a, but the average distance 12.5 a and the energy −1.51 eV stay the same.
:::

It **does show** in which directions and at which distances the probability is large, where the nodes are and what sign the function has. The signs decide whether the functions of neighbouring atoms reinforce or weaken each other when they overlap.

But it **does not show**:

- *The boundary of the atom.* An orbital extends arbitrarily far. The surface in the pictures is chosen, for example so that it encloses $90\,\%$ of the probability. A different choice gives a different size. The fraction is a drawing convention, not the definition of an orbital.
- *Motion.* The cloud is not the trail of a fast electron. In a stationary state $\lvert\psi\rvert^2$ is constant.
- *The orientation of each atom.* A free atom in a state with $l = 1$ does not by itself have a preferred $z$ axis. The sum of $\lvert\psi\rvert^2$ over all $m$ is spherically symmetric.

Then where does the light come from? During the transition the state is a superposition of the two stationary states. Their phases advance at different rates, so the density, and with it the dipole moment, oscillates with the frequency $(E_2 - E_1)/h$, exactly the frequency of the emitted light. The dipole moment can be different from zero only if the **selection rule** holds:

$$\Delta l = \pm1$$

$$\Delta m = 0, \pm1$$

That is why $2\mathrm p \to 1\mathrm s$ shines strongly and $2\mathrm s \to 1\mathrm s$ does not.

### Larger charge: ions and X-ray lines

In ions with one electron ($\mathrm{He^+}$, $\mathrm{Li^{2+}}$) the energies grow as $Z^2$ and the distances shrink as $1/Z$. The $2 \to 1$ line in $\mathrm{He^+}$ is therefore at $30.4\,\mathrm{nm}$ instead of $121.6\,\mathrm{nm}$.

What about a neutral heavy atom? If a fast electron or a photon knocks an electron with $n = 1$ out of it, the hole is filled by one of the outer electrons. This can produce a photon, which is an X-ray photon because the inner electron is bound much more strongly. (Instead of the photon, another electron can carry away the energy.) The transition from $n = 2$ to $n = 1$ is called the **$\mathrm K_\alpha$ line**. In 1913 Moseley found that the square root of its frequency increases almost linearly with the atomic number:

$$h\nu \approx \frac{3}{4}\,hcR_\infty\,(Z - 1)^2$$

:::risba graf
opis: A Moseley plot. The horizontal axis shows the atomic number, the vertical axis the square root of the energy of the K alpha line in kiloelectronvolts. The straight line crosses the horizontal axis at 1. The measured points are Al 13 at 1.22, Fe 26 at 2.53, Cu 29 at 2.84, Mo 42 at 4.18, Ag 47 at 4.71 and W 74 at 7.70. The point for tungsten is noticeably above the line, which gives 7.37.
x: 0 .. 80 | 10 | Z
y: 0 .. 8 | 1 | √(E / keV)
f: 0,101016*(x-1) | siva | 1 .. 80
točka: 13; 1,219 | Al | nad levo | modra
točka: 26; 2,531 | Fe | nad levo | modra
točka: 29; 2,837 | Cu | desno | modra
točka: 42; 4,181 | Mo | nad levo | modra
točka: 47; 4,708 | Ag | desno | modra
točka: 74; 7,702 | W | nad levo | modra
podnapis: The line is the formula, the points are measurements
:::

The factor $\frac{3}{4}$ is $\frac{1}{1^2} - \frac{1}{2^2}$, just as for hydrogen. The formula is an approximation. For copper it is off by $0.6\,\%$, for tungsten by $8\,\%$, because there the relativistic corrections are no longer small.

This was of great importance: the atomic number became a measurable quantity, the charge of the nucleus. Cobalt ($Z = 27$) stands before nickel ($Z = 28$) in the periodic table, although it has a larger average atomic mass. The X-ray lines showed that this order is correct.

:::premisli
Moseley's formula for $\mathrm K_\alpha$ contains $(Z - 1)^2$ and not $Z^2$. Which electron is to blame for the one?
---
The shell $n = 1$ takes two electrons. One has been knocked out, the other has stayed. The electron falling from $n = 2$ therefore feels the nuclear charge reduced by approximately one elementary charge. The explanation is simplified, and the one is not an exact constant: the repulsion from the other electrons and relativistic corrections change it slightly. For transitions to $n = 2$ there are more screening electrons, and the number subtracted is much larger.
:::

### Lines in a magnetic field

An electron with orbital angular momentum has a magnetic moment whose component along the field is $-\mu_Bm$. Here $\mu_B = \frac{e_0\hbar}{2m_e}$ is the Bohr magneton. In a field $B$ along the $z$ axis the energy changes by

$$\Delta E = \mu_BmB$$

The level $l$ splits into $2l + 1$ equally spaced sublevels. Hence the name *magnetic* quantum number.

:::risba skica
opis: The Zeeman splitting of a transition from a p level to an s level. Without the field there is one line. In the field the p level splits into three sublevels with m = 1, 0 and −1, while the s level stays single. The three transitions have three different energies.
območje: 0; 0 .. 12; 8
enota: 24
črta: 0,6; 6 -> 3,4; 6 | debelo
črta: 0,6; 1,2 -> 3,4; 1,2 | debelo
puščica: 2; 6 -> 2; 1,3 | | desno | siva
črta: 3,4; 6 -> 5; 7 | siva črtkano
črta: 3,4; 6 -> 5; 6 | siva črtkano
črta: 3,4; 6 -> 5; 5 | siva črtkano
črta: 3,4; 1,2 -> 5; 1,2 | siva črtkano
črta: 5; 7 -> 9,4; 7 | debelo
črta: 5; 6 -> 9,4; 6 | debelo
črta: 5; 5 -> 9,4; 5 | debelo
črta: 5; 1,2 -> 9,4; 1,2 | debelo
puščica: 6; 7 -> 6; 1,3 | | desno | modra
puščica: 7,2; 6 -> 7,2; 1,3 | | desno | oranžna
puščica: 8,4; 5 -> 8,4; 1,3 | | desno | zelena
napis: 10,8; 7 | m = 1 | sredina
napis: 10,8; 6 | m = 0 | sredina
napis: 10,8; 5 | m = −1 | sredina
napis: 10,8; 1,2 | m = 0 | sredina
napis: 2; 0,4 | no field | sredina
napis: 7,2; 0,4 | in a field B | sredina
podnapis: One line becomes a triplet
:::

Since only $\Delta m = 0, \pm1$ is allowed, **three lines** appear, with a spacing of

$$\Delta\nu = \frac{\mu_BB}{h}$$

This is $14.0\,\mathrm{GHz}$ per tesla, regardless of the colour of the line and of $l$. We see all three if we look perpendicular to the field; along the field the middle one is absent. This splitting is called the **normal Zeeman effect**. It occurs for transitions in which the total spin is zero in both states, for example for the red cadmium line. For hydrogen and sodium in ordinary fields the spin also plays a part, and the pattern is richer. This is the subject of the next lesson.

## Rešeni primeri

In the examples we use $hc = 1239.842\,\mathrm{eV\,nm}$, $R_{\mathrm H} = 109\,677.58\,\mathrm{cm^{-1}}$, $hcR_\infty = 13.60569\,\mathrm{eV}$, $a = 52.95\,\mathrm{pm}$, $\mu_B/h = 13.9962\,\mathrm{GHz/T}$, $c = 2.99792 \cdot 10^8\,\mathrm{m/s}$.

### Example 1 (easier): which line is this

In a hydrogen lamp we measure a line at $486.135\,\mathrm{nm}$ in air. The refractive index of air is $1.000279$. What is the energy of the photon, and between which levels does the transition take place if it ends at $n_1 = 2$?

**Podatki:** $\lambda_{\mathrm{air}} = 486.135\,\mathrm{nm}$, refractive index $1.000279$, $n_1 = 2$
**Iščemo:** $E$, $n_2$

:::formula
$\lambda = 1.000279\,\lambda_{\mathrm{air}}$, $\quad E = \dfrac{hc}{\lambda}$, $\quad \dfrac{R_{\mathrm H}}{n_2^2} = \dfrac{R_{\mathrm H}}{n_1^2} - \dfrac{1}{\lambda}$
:::

**Rešitev:**

1. The formula holds for vacuum, so we first convert: $1.000279 \cdot 486.135 \approx 486.271$ (in $\mathrm{nm}$).
2. Energy: $\dfrac{1239.842}{486.271} \approx 2.550$ (in $\mathrm{eV}$).
3. Wavenumber: $\dfrac{10^7}{486.271} \approx 20\,564.7$ (in $\mathrm{cm^{-1}}$).
4. The lower term is $\dfrac{109\,677.58}{4} \approx 27\,419.4$. The upper one is the difference: $27\,419.4 - 20\,564.7 = 6854.7$.
5. $n_2^2 = \dfrac{109\,677.58}{6854.7} \approx 16.00$, so $n_2 = 4$.
6. Answer: the photon has $2.55\,\mathrm{eV}$, and the transition is $4 \to 2$. That the result is almost exactly an integer is strong confirmation.

### Example 2: an atom as large as a bacterium

A telescope observes the hydrogen transition $110 \to 109$. (a) What are the frequency and the wavelength? (b) What is the radius $n^2a$ for $n = 110$, and how much energy is enough for ionisation? (c) The same cloud contains helium in which one electron circles far outside the $\mathrm{He^+}$ ion. Why is its line at almost the same frequency, and by how much is it shifted?

**Podatki:** $n_1 = 109$, $n_2 = 110$, $\mu/m_e = 0.9994557$ for $\mathrm H$ and $0.9998629$ for $\mathrm{He}$
**Iščemo:** $\nu$, $\lambda$, $r$, $E_{\mathrm i}$, $\Delta\nu$

:::formula
$\nu = cR_{\mathrm H}\left(\dfrac{1}{n_1^2} - \dfrac{1}{n_2^2}\right)$, $\quad r = n^2a$, $\quad E_{\mathrm i} = \dfrac{13.598\,\mathrm{eV}}{n^2}$
:::

**Rešitev:**

1. (a) The difference of the terms is $\dfrac{1}{109^2} - \dfrac{1}{110^2} = \dfrac{219}{11881 \cdot 12100} \approx 1.52337 \cdot 10^{-6}$.
2. $cR_{\mathrm H} = 2.99792 \cdot 10^{10} \cdot 109\,677.58 \approx 3.28805 \cdot 10^{15}$ (in $\mathrm{Hz}$), so $\nu \approx 5.0089 \cdot 10^9\,\mathrm{Hz}$ and $\lambda \approx 5.985\,\mathrm{cm}$.
3. (b) $r = 12100 \cdot 52.95\,\mathrm{pm} \approx 0.641\,\mathrm{\mu m}$, so the diameter is $1.3\,\mathrm{\mu m}$.
4. $E_{\mathrm i} = \dfrac{13.598}{12100} \approx 1.12 \cdot 10^{-3}$ (in $\mathrm{eV}$).
5. (c) The distant electron feels the nucleus with charge $2e_0$ and the inner electron together, that is, a charge of $+e_0$, as in hydrogen. A difference remains in the reduced mass: $\dfrac{0.9998629}{0.9994557} \approx 1.000407$.
6. The shift is $4.07 \cdot 10^{-4} \cdot 5008.9 \approx 2.04$ (in $\mathrm{MHz}$); the helium line is higher.
7. Answer: the frequency is $5009\,\mathrm{MHz}$, the atom measures about $1.3\,\mathrm{\mu m}$, and a thousandth of an electronvolt is enough for ionisation. That is why such an atom survives only in a very dilute gas. The helium line is $2.04\,\mathrm{MHz}$ higher; the fraction of helium is estimated from the ratio of the intensities.

### Example 3 (exam level): what is in the electronic waste

An X-ray analyser illuminates a contact from electronic waste and detects $\mathrm K_\alpha$ lines at $7.48$, $8.05$ and $8.64\,\mathrm{keV}$. (a) Which elements are these? (b) What is the wavelength of the second line? (c) In these elements the $1\mathrm s$ electron is bound by $8.33$, $8.98$ and $9.66\,\mathrm{keV}$. Which of the lines do we get with an X-ray tube voltage of $9.2\,\mathrm{kV}$? (d) The solder gives a line at $25.27\,\mathrm{keV}$. Moseley's formula predicts antimony ($Z = 51$), but it is actually tin ($Z = 50$). Where does the error come from, and how do you avoid it?

**Podatki:** line energies and binding energies in the text, $\frac{3}{4}hcR_\infty = 10.2043\,\mathrm{eV}$
**Iščemo:** $Z$, $\lambda$, the lines that appear, the cause of the error

:::formula
$Z \approx 1 + \sqrt{\dfrac{h\nu}{10.2043\,\mathrm{eV}}}$, $\quad \lambda = \dfrac{hc}{h\nu}$
:::

**Rešitev:**

1. (a) $\sqrt{7480/10.2043} \approx 27.07$, $\sqrt{8050/10.2043} \approx 28.09$, $\sqrt{8640/10.2043} \approx 29.10$. We add $1$ and round: $Z = 28$, $29$, $30$. These are nickel, copper and zinc.
2. (b) $\lambda = \dfrac{1239.842}{8050} \approx 0.1540$ (in $\mathrm{nm}$).
3. (c) For the line to appear, a hole must first be made in $n = 1$. The energy of the line itself is not enough: we have to get the $1\mathrm s$ electron *out of the atom*, not just up to $n = 2$, which is occupied. The photons from the tube have at most $9.2\,\mathrm{keV}$, which is enough for nickel and copper but not for zinc.
4. (d) $\sqrt{25\,270/10.2043} \approx 49.76$, so $Z \approx 50.8$. For $Z = 50$ the formula gives $10.2043 \cdot 49^2 \approx 24\,501$ (in $\mathrm{eV}$), which is $3\,\%$ less than the measurement. The relativistic corrections grow with $Z$ and increase the energy.
5. Answer: the contact contains nickel, copper and zinc (for example nickel-plated brass), and at $9.2\,\mathrm{kV}$ there is no zinc line. For heavier elements we compare the lines with *measured* tables or calibrate on a known line; the formula explains the pattern, but it is not accurate enough to identify the element.

### Example 4: your turn – the red cadmium line in a magnet

The cadmium line at $643.847\,\mathrm{nm}$ shows the normal Zeeman effect. The lamp is in a field of $1.20\,\mathrm T$. What is the spacing of adjacent lines in frequency and in wavelength? What resolving power $\lambda/\Delta\lambda$ does the spectrometer need?

**Podatki:** $\lambda = 643.847\,\mathrm{nm}$, $B = 1.20\,\mathrm T$
**Iščemo:** $\Delta\nu$, $\Delta\lambda$, $\lambda/\Delta\lambda$

:::formula
$\Delta\nu = \dfrac{\mu_BB}{h}$, $\quad \dfrac{\Delta\lambda}{\lambda} = \dfrac{\Delta\nu}{\nu}$, $\quad \nu = \dfrac{c}{\lambda}$
:::

**Rešitev:**

1. $\Delta\nu = 13.9962 \cdot 1.20 \approx 16.80$ (in $\mathrm{GHz}$).
2. Continue on your own: calculate $\nu$, the ratio and $\Delta\lambda$.

:::premisli
The cadmium line at $643.847\,\mathrm{nm}$ splits in a field of $1.20\,\mathrm T$ into three lines with a spacing of $16.80\,\mathrm{GHz}$. What are the spacing in wavelength and the resolving power needed?
---
$\nu = 2.99792 \cdot 10^8/(643.847 \cdot 10^{-9}) \approx 4.656 \cdot 10^{14}$ (in $\mathrm{Hz}$). The resolving power is $4.656 \cdot 10^{14}/(1.680 \cdot 10^{10}) \approx 2.77 \cdot 10^4$, and the spacing is $643.847/27\,700 \approx 0.0232$ (in $\mathrm{nm}$). This is beyond simple school spectrometers, so an interferometer is used in laboratory courses.
:::

## Pogoste napake

- **“An orbital is the space in which the electron is found with a probability of $90\,\%$.”** An orbital is a wave function. A surface enclosing a chosen fraction is only a way of drawing it.
- **“A line in the spectrum is a level.”** A line is the *difference* between two levels. The level at $-3.40\,\mathrm{eV}$ has no line with $3.40\,\mathrm{eV}$, except for the limit of the Balmer series.
- **Levels drawn farther apart towards the top.** The formula contains $1/n^2$, so the separations decrease towards the top. The longest wavelengths come from transitions between neighbouring high levels.
- **“For $\mathrm K_\alpha$ the energy of the line is enough.”** In a heavy atom the $n = 2$ level is occupied. The $1\mathrm s$ electron has to leave the atom, which requires more.
- **Bohr's orbit for $n = 1$ as proof that $L = \hbar$.** The agreement of the energies does not confirm the assumption. In the ground state $l = 0$ and $L = 0$.

## Povzetek

- **A spectral line** is the difference between two levels:

$$\frac{1}{\lambda} = R_{\mathrm H}\left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right)$$

- **Series:** Lyman ($n_1 = 1$, UV), Balmer ($2$, visible and UV), Paschen ($3$, IR).
- **Bohr's model** gives the energies of ions with one electron correctly, but not the angular momentum and the shape.
- **Quantum numbers:** $n$ energy, $l$ magnitude of $L$, $m$ projection, $m_s$ spin; a level has $2n^2$ states.
- **An orbital** is a wave function; it has $l$ angular and $n - l - 1$ radial nodes.
- **The size** grows as $n^2/Z$, the energy as $Z^2/n^2$.
- **Moseley:** $h\nu \approx \frac{3}{4}hcR_\infty(Z - 1)^2$ for $\mathrm K_\alpha$.
- **The normal Zeeman effect:** three lines with a spacing of $\mu_BB/h$, that is, $14.0\,\mathrm{GHz/T}$.

## Za izpit

You must be able to explain:

- the derivation of Bohr's radii and energies, and at least three places where the model fails;
- the energy level diagram of hydrogen with three series and their limits;
- the meaning and the allowed values of $n$, $l$, $m$, $m_s$, and the proof that there are $2n^2$ states;
- the definition of an orbital, and the number of angular and radial nodes;
- Moseley's formula, the origin of the factor $\frac{3}{4}$ and of the subtracted $1$;
- how the triplet arises in a magnetic field, and the condition under which this holds.

### Task 1

A beam of electrons with a kinetic energy of $12.5\,\mathrm{eV}$ passes through dilute atomic hydrogen in the ground state. (a) Which lines does the hydrogen emit? Calculate the wavelengths in vacuum. (b) An atom is excited to $3\mathrm d$. Which photons does it emit if we consider only electric dipole transitions? What about an atom in $3\mathrm p$? (c) In hot stars a line of the $\mathrm{He^+}$ ion is observed for the transition $4 \to 3$. What is its wavelength, and what is the minimum energy that $\mathrm{He^+}$ in the ground state must receive to be able to emit it? For $\mathrm H$ we have $E_1 = -13.5983\,\mathrm{eV}$, for $\mathrm{He^+}$ we have $E_1 = -54.415\,\mathrm{eV}$. Neglect the recoil of the atoms.

**Rešitev:**

1. (a) Excitation from $n = 1$ requires $13.5983 \cdot \frac{3}{4} \approx 10.199$ to reach $n = 2$, $13.5983 \cdot \frac{8}{9} \approx 12.087$ to reach $n = 3$ and $13.5983 \cdot \frac{15}{16} \approx 12.748$ to reach $n = 4$ (in $\mathrm{eV}$). An electron may give up part of its energy, so $n = 2$ and $n = 3$ can be reached.
2. From $n = 3$ and $n = 2$ the possible transitions are $3 \to 1$, $2 \to 1$, $3 \to 2$:
   $$\lambda_{31} = \frac{1239.842}{12.0874} \approx 102.57\,\mathrm{nm}$$
   $$\lambda_{21} = \frac{1239.842}{10.1987} \approx 121.57\,\mathrm{nm}$$
   $$\lambda_{32} = \frac{1239.842}{1.8887} \approx 656.5\,\mathrm{nm}$$
3. (b) From $3\mathrm d$ ($l = 2$) the rule $\Delta l = \pm1$ allows only the state $2\mathrm p$, and from there $1\mathrm s$. The atom emits exactly two photons, at $656.5$ and $121.57\,\mathrm{nm}$.
4. From $3\mathrm p$ it goes to $1\mathrm s$ (one photon, $102.57\,\mathrm{nm}$) or to $2\mathrm s$ ($656.5\,\mathrm{nm}$). In $2\mathrm s$ it stops, because there is no $\mathrm p$ state appreciably lower. There it waits for a collision or for the much slower two-photon transition.
5. (c) $\Delta E = 54.415\left(\frac{1}{9} - \frac{1}{16}\right) \approx 2.6452$ (in $\mathrm{eV}$) and $\lambda = \dfrac{1239.842}{2.6452} \approx 468.7$ (in $\mathrm{nm}$).
6. First it has to reach $n = 4$: $54.415 \cdot \frac{15}{16} \approx 51.01$ (in $\mathrm{eV}$).
7. Answer: hydrogen emits lines at $102.57$, $121.57$ and $656.5\,\mathrm{nm}$. The blue $\mathrm{He^+}$ line at $468.7\,\mathrm{nm}$ requires excitation with $51\,\mathrm{eV}$ or the capture of an electron by $\mathrm{He^{2+}}$. That is why it is associated with very hot gas.

### Task 2

A state with $l = n - 1$ in hydrogen has the radial density $P(r) = Cr^{2n}\mathrm e^{-2r/(na)}$. (a) Find the peak. (b) Calculate $\langle r\rangle$ and the standard deviation $\sigma_r$. (c) What is the ratio $\sigma_r/\langle r\rangle$ for $n = 1$ and $n = 110$? (d) Compare the frequency of the transition $110 \to 109$ ($5.009\,\mathrm{GHz}$) with the frequency of revolution in Bohr's orbit, $\nu_{\mathrm{rev}} = 2cR_{\mathrm H}/n^3$, for $n = 110$ and $n = 109$. Take $cR_{\mathrm H} = 3.28805 \cdot 10^{15}\,\mathrm{Hz}$ and $\int_0^\infty x^k\mathrm e^{-x}\,\mathrm dx = k!$

**Rešitev:**

1. (a) $\frac{P'}{P} = \frac{2n}{r} - \frac{2}{na}$ is zero at $r = n^2a$, which is the radius of the Bohr orbit.
2. (b) With $x = \frac{2r}{na}$ the density is proportional to $x^{2n}\mathrm e^{-x}$. The averages are $\langle x\rangle = \frac{(2n + 1)!}{(2n)!} = 2n + 1$ and $\langle x^2\rangle = (2n + 2)(2n + 1)$.
3. It follows that $\langle r\rangle = \frac{na}{2}(2n + 1)$. The variance of $x$ is $(2n + 1)(2n + 2 - 2n - 1) = 2n + 1$, so
   $$\sigma_r = \frac{na}{2}\sqrt{2n + 1}$$
4. (c) The ratio is $\frac{1}{\sqrt{2n + 1}}$: for $n = 1$ it is $\frac{1}{\sqrt 3} \approx 0.577$, for $n = 110$ it is $\frac{1}{\sqrt{221}} \approx 0.0673$.
5. (d) $\dfrac{2 \cdot 3.28805 \cdot 10^{15}}{110^3} \approx 4.941 \cdot 10^9$ and $\dfrac{2 \cdot 3.28805 \cdot 10^{15}}{109^3} \approx 5.078 \cdot 10^9$ (in $\mathrm{Hz}$). The transition frequency lies between them.
6. Answer: for large $n$ the electron in such a state is in a thin shell around the radius of the Bohr orbit, and the radiation has approximately the frequency of revolution. For $n = 1$ the distribution is broad and the picture of an orbit makes no sense. The fact that for large quantum numbers the results approach the classical ones is called the **correspondence principle**.

### Task 3

a) Derive Bohr's energies for an ion with nuclear charge $Ze_0$ and one electron. State the assumptions precisely. b) Prove that the level $n$ has $2n^2$ states in total. c) List the quantum numbers of all the $3\mathrm p$ states and state how many angular and radial nodes the orbital has. d) Justify whether this is true: “A model that correctly predicts all the energies of hydrogen also correctly describes the motion of the electron.”

**Rešitev:**

1. a) Assumptions: the electron circles under the influence of the electric force and does not radiate in the allowed orbits; the angular momentum is $\mu vr = n\hbar$. From $\mu v^2r = \frac{Ze_0^2}{4\pi\varepsilon_0}$ and $\mu vr = n\hbar$ we get $v = \frac{Ze_0^2}{4\pi\varepsilon_0n\hbar}$ by division.
2. The total energy is $\frac{1}{2}\mu v^2 - \mu v^2 = -\frac{1}{2}\mu v^2$, so
   $$E_n = -\frac{\mu Z^2e_0^4}{2(4\pi\varepsilon_0)^2\hbar^2}\,\frac{1}{n^2}$$
3. b) For $l = 0, \dots, n - 1$ the sum is $\sum(2l + 1) = n(n - 1) + n = n^2$, and spin gives the factor $2$.
4. c) $n = 3$, $l = 1$, $m \in \{-1, 0, 1\}$, $m_s = \pm\frac{1}{2}$: six states. There is one angular node, and the number of radial nodes is $3 - 1 - 1 = 1$.
5. d) False. Bohr's model gives $L = \hbar$ in the ground state, whereas in fact $L = 0$; it predicts a flat atom, but the measured distribution is spherically symmetric. The same set of energies can follow from different assumptions. We judge a model by all its predictions, not by just one.

## Drugače: Z analogijo

A drumhead can vibrate in many ways. In the fundamental one the whole of it rises and falls. In the higher ones, lines that stay at rest appear on it: some are diameters, others circles. Each mode has its own frequency and is labelled by two integers, the number of diameters and the number of circles.

Orbitals are the three-dimensional version of the same thing:

| drum | atom |
|---|---|
| diameter at rest | angular node |
| circle at rest | radial node |
| the edge of the drumhead is at rest | the function falls to zero at infinity |
| frequency of the mode | energy of the state |

So the integers do not come from some special command to the electron but from the boundary conditions: only certain patterns “fit”.

Where does the analogy fail? The drumhead really moves, and we can see its displacement at every point. We cannot see the wave function; what can be measured is $\lvert\psi\rvert^2$ as a probability. Nor are the frequencies of a drum in the ratios $1/n^2$, and two modes with the same total number of diameters and circles have different frequencies. That equality is a special property of the $1/r$ attraction.

## Drugače: Uporaba v stroki

**Checking electronics.** European Directive 2011/65/EU on electrical and electronic equipment allows at most $0.1\,\%$ of lead (mass fraction) in a homogeneous material, with listed exemptions. For a quick check X-ray fluorescence is used, as in Example 3. For lead the lines at $10.55$ and $12.61\,\mathrm{keV}$ are observed, which arise from transitions to $n = 2$. The first almost coincides with the $\mathrm K_\alpha$ line of arsenic at $10.54\,\mathrm{keV}$, so if arsenic may be present, lead is determined from the second.

**Contaminated soil.** The same handheld instrument shows in the field where there is too much lead or zinc in the soil. Samples close to the limit value are also checked in the laboratory.

**Radio astronomy.** Radio waves pass through the interstellar dust that hides visible light. Lines such as $110 \to 109$ are used to determine the velocities and temperatures of clouds of ionised hydrogen in distant parts of the Galaxy.

**Field sensors.** Rubidium or caesium atoms with one electron at a large $n$ are extremely sensitive to an electric field, because their charge is spread far apart. They are prepared with lasers in a glass cell, and microwave fields are measured from the splitting or shift of the lines.

**Semiconductors.** An electron bound to a phosphorus impurity atom in silicon has levels similar to those of hydrogen. The crystal screens the attraction and the effective mass is smaller, so the binding energy is only a few tens of millielectronvolts. At room temperature and moderate concentration such impurities are therefore mostly ionised.

## Preveri se

? What is the $2\mathrm p_z$ orbital of the hydrogen atom?
- A figure-of-eight orbit in which the electron circles the nucleus.
~ There are no orbits in stationary states. The shape shows the magnitude of the function, not a path.
- The region in which, by definition, the electron is found with a probability of 90%.
~ The fraction 90% is a convention for drawing the surface. The function extends beyond it too.
+ The wave function of an electron with $n = 2$, $l = 1$, $m = 0$.
- The distribution obtained by adding up all three states with $l = 1$.
~ The sum of the densities over all three m is spherically symmetric and does not have the shape of a p orbital.
> An orbital is a function of position. The square of its absolute value is the probability density.

? Arrange the transitions from the longest to the shortest wavelength.
1. hydrogen, $110 \to 109$
2. hydrogen, $4 \to 3$
3. hydrogen, $3 \to 2$
4. hydrogen, $2 \to 1$
5. copper, $\mathrm K_\alpha$
> Approximately $6\,\mathrm{cm}$, $1.9\,\mathrm{\mu m}$, $656\,\mathrm{nm}$, $122\,\mathrm{nm}$ and $0.15\,\mathrm{nm}$.

? What happens to the $\mathrm K_\alpha$ line of copper ($8.05\,\mathrm{keV}$) if we lower the X-ray tube voltage from $20\,\mathrm{kV}$ to $8.5\,\mathrm{kV}$? In copper the $1\mathrm s$ electron is bound by $8.98\,\mathrm{keV}$.
- It shifts to a lower energy.
~ The position of the line is determined by the levels of copper, not by the tube voltage.
- It stays, because $8.5\,\mathrm{keV}$ is more than the energy of the line.
~ A hole is made only when the 1s electron leaves the atom. This takes 8.98 keV.
+ It disappears, because holes can no longer be made in the shell $n = 1$.
- It splits into three lines.
~ A triplet appears in a magnetic field, not because of a lower voltage.
> The $n = 2$ level is occupied, so the $1\mathrm s$ electron cannot simply be raised to it.

? A transition is drawn on the energy level diagram of hydrogen. What is the wavelength of the emitted light in vacuum, in nanometres? Take $hc = 1239.8\,\mathrm{eV\,nm}$.
:::risba skica
opis: The energy level diagram of hydrogen in electronvolts with the levels −3.40, −1.51 and −0.54. The arrow points from the level −0.54 to the level −3.40.
območje: 0; -5 .. 12; 0,6
enota: 24
črta: 2,8; -0,54 -> 10; -0,54 | debelo
črta: 2,8; -1,51 -> 10; -1,51 | debelo
črta: 2,8; -3,4 -> 10; -3,4 | debelo
napis: 1,3; -0,54 | −0,544 | sredina
napis: 1,3; -1,51 | −1,511 | sredina
napis: 1,3; -3,4 | −3,400 | sredina
napis: 11; -0,54 | n = 5 | sredina
napis: 11; -1,51 | n = 3 | sredina
napis: 11; -3,4 | n = 2 | sredina
puščica: 6,4; -0,54 -> 6,4; -3,3 | | desno | modra
napis: 6,4; -4,5 | energies in eV | sredina
:::
= 434 | 1.5
~ 365 | You used the energy of the lower level, 3.40 eV. The photon gets the difference between the levels.
~ 2279 | You used the energy of the upper level. You need the difference.
~ 656 | This is the transition 3 → 2; the arrow starts at n = 5.
> $\Delta E = 3.400 - 0.544 = 2.856$ (in $\mathrm{eV}$) and $\lambda = 1239.8/2.856 \approx 434$ (in $\mathrm{nm}$), a violet line.

? An analyser measures a $\mathrm K_\alpha$ line at $17.48\,\mathrm{keV}$. According to Moseley's formula, what is the atomic number of the element, rounded to an integer? Take $hcR_\infty = 13.606\,\mathrm{eV}$.
= 42
~ 41 | The square root gives Z − 1. You still have to add the screening by the other 1s electron.
~ 37 | You left out the factor 3/4 for the transition from n = 2 to n = 1.
~ 36 | You left out the factor 3/4 and the subtracted 1.
> $\sqrt{17\,480/10.2045} \approx 41.4$, so $Z \approx 42.4$. The element is molybdenum.

:::simboli
\lambda | wavelength in vacuum | \lambda = \frac{c}{\nu} | m
\lambda_{\mathrm{air}} | wavelength in air | | m
\lambda_{31}, \lambda_{21}, \lambda_{32} | wavelengths of the transitions between the levels in the subscript | | m
R_{\mathrm H} | Rydberg constant for hydrogen | R_{\mathrm H} = R_\infty\frac{\mu}{m_e} | cm^{-1}
R_\infty | Rydberg constant for an infinitely heavy nucleus | | m^{-1}
n | principal quantum number | | –
n_1, n_2 | principal quantum numbers of the lower and upper levels | | –
l | orbital quantum number | | –
m | magnetic quantum number | | –
m_s | spin quantum number | | –
\Delta l | change in the orbital quantum number | | –
\Delta m | change in the magnetic quantum number | | –
E | energy of the photon | E = \frac{hc}{\lambda} | eV
E_n | energy of the n-th level | E_n = -hcR_\infty\frac{\mu}{m_e}\frac{Z^2}{n^2} | eV
E_{\mathrm i} | ionisation energy | | eV
\Delta E | change or difference in energy | | eV
L | magnitude of the orbital angular momentum | L = \sqrt{l(l + 1)}\,\hbar | J\,s
\mu | reduced mass | \mu = \frac{m_eM}{m_e + M} | kg
m_e | mass of the electron | | kg
M | mass of the nucleus | | kg
v | speed in Bohr's orbit | | m/s
r | distance from the nucleus | | m
r_n | radius of the n-th Bohr orbit | r_n = \frac{n^2}{Z}a | m
a | length used as the unit for the atom | a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2} | m
Z | atomic number | | –
e_0 | elementary charge | | C
\varepsilon_0 | vacuum permittivity | | A\,s\,V^{-1}\,m^{-1}
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
h | Planck constant | | J\,s
c | speed of light | | m/s
\nu | frequency | \nu = \frac{c}{\lambda} | s^{-1}
\Delta\nu | frequency spacing | \Delta\nu = \frac{\mu_BB}{h} | s^{-1}
\Delta\lambda | wavelength spacing | | m
\mu_B | Bohr magneton | \mu_B = \frac{e_0\hbar}{2m_e} | J/T
B | magnetic flux density | | T
P | radial probability density | P = r^2\lvert R\rvert^2 | m^{-1}
R | radial part of the wave function | | m^{-3/2}
\sigma_r | standard deviation of the distance | | m
:::

<<RACUN
vrednost: 4/3*pi*0.6287^3*25 | 26.0
vrednost: 1.000279*486.135 | 486.271
vrednost: 1239.842/486.271 | 2.5497
vrednost: 10^7/486.271 | 20564.7
vrednost: 109677.58/4 | 27419.4
vrednost: 109677.58/6854.7 | 16.0
vrednost: 10^7/109677.58 | 91.176
vrednost: 4*10^7/109677.58 | 364.705
vrednost: 9*10^7/109677.58 | 820.59
vrednost: 4*10^7/(3*109677.58) | 121.568
vrednost: 36*10^7/(5*109677.58) | 656.470
vrednost: 144*10^7/(7*109677.58) | 1875.63
vrednost: 121.568/4 | 30.39
enako: 1/109^2-1/110^2 | 219/(11881*12100)
vrednost: 219/(11881*12100)*10^6 | 1.52337
vrednost: 2.99792458*1.0967758 | 3.288051
vrednost: 3.288051*1.52337 | 5.00892
vrednost: 29.9792/5.00892 | 5.985
vrednost: 12100*52.95/10^6 | 0.6407
vrednost: 13.598/12.100 | 1.1238
vrednost: 0.9998629/0.9994557 | 1.000407
vrednost: 0.000407*5008.9 | 2.039
vrednost: sqrt(7480/10.2043) | 27.07
vrednost: sqrt(8050/10.2043) | 28.09
vrednost: sqrt(8640/10.2043) | 29.10
vrednost: sqrt(25270/10.2043) | 49.76
vrednost: 10.2043*49^2 | 24500.5
vrednost: 1239.842/8050 | 0.15402
vrednost: 13.9962*1.2 | 16.795
vrednost: 299792.458/643.847 | 465.627
vrednost: 465627/16.795 | 27724
vrednost: 643.847/27724 | 0.02322
vrednost: 13.5983*3/4 | 10.1987
vrednost: 13.5983*8/9 | 12.0874
vrednost: 13.5983*15/16 | 12.7484
vrednost: 1239.842/12.0874 | 102.573
vrednost: 1239.842/10.1987 | 121.569
vrednost: 1239.842/(13.5983*5/36) | 656.47
vrednost: 54.415*(1/9-1/16) | 2.64517
vrednost: 1239.842/2.64517 | 468.72
vrednost: 54.415*15/16 | 51.014
odvod: x^(2*3)*exp(-2*x/3) | x | (6/x-2/3)*x^6*exp(-2*x/3)
enako: (2*n+2)*(2*n+1)-(2*n+1)^2 | 2*n+1
vrednost: 1/sqrt(221) | 0.06727
vrednost: 2*3.28805*10^6/110^3 | 4.9407
vrednost: 2*3.28805*10^6/109^3 | 5.0780
vrednost: 1239.8/2.856 | 434.1
vrednost: 1+sqrt(17480/(0.75*13.606)) | 42.39
vrednost: 10.2043*28^2/8047.82 | 0.9941
vrednost: 10.2043*73^2/59318 | 0.9167
vrednost: sqrt(10.2043/1000) | 0.101016
integral: 4*x^2*exp(-2*x) | x | 0 | oo | 1
>>
