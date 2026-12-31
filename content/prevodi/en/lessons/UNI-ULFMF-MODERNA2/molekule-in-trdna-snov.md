---
izvirnik: db30662e12ae
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the chimney of a district heating plant, a gas analyser continuously measures carbon monoxide. Infrared light with a wavelength of $4.67\,\mathrm{\mu m}$ travels through the flue gases, passes through a window made of a transparent crystal and falls on a tiny piece of semiconductor. Copper wires carry the signal away from it.

Why exactly $4.67\,\mathrm{\mu m}$? Why does the nitrogen molecule, of which there is far more in the smoke, not intercept this light? Why does the window let it through while the semiconductor detects it? And why is the detector not simply made of copper?

All these questions share one answer: which energies are allowed for electrons and nuclei when atoms combine into a molecule or a crystal. In Example 4 we will choose the right detector.

## Razlaga

### Nuclei are slow, electrons are fast

A proton has $1836$ times the mass of an electron, and the nuclei of carbon and oxygen are far heavier still. The electrons therefore adjust almost instantly to every position of the nuclei.

**Definition.** **Born-Oppenheimer approximation:** at each separation $R$ we first find the energy of the electrons as if the nuclei were at rest. When we add the repulsion of the nuclei to it, we obtain the **potential energy curve** $E(R)$. The nuclei then move along this curve.

The approximation is good if the electronic levels at that separation are far enough apart. It leads to three very different energy scales, where $M$ is a typical mass of the nuclei:

| motion | ratio to electronic | order of magnitude |
|---|---|---|
| electrons | $1$ | $1$ to $10\,\mathrm{eV}$ |
| vibration of the nuclei | $\sqrt{m_e/M}$ | $0.02$ to $0.5\,\mathrm{eV}$ |
| rotation of the molecule | $m_e/M$ | $10^{-5}$ to $10^{-2}\,\mathrm{eV}$ |

### First example: two protons and one electron

The ion $\mathrm{H_2^+}$ is the simplest molecule. If the protons are far apart, the electron is at one of them, in a $1\mathrm s$ orbital. Let us call the two orbitals $\varphi_A$ and $\varphi_B$. Both possibilities have the same energy, $-13.6\,\mathrm{eV}$.

Now bring the protons closer together. As an approximation we take a **linear combination of atomic orbitals** (LCAO). The nuclei are identical, so the electron density must be the same on both sides. Two possibilities remain:

$$\psi_\pm = \frac{\varphi_A \pm \varphi_B}{\sqrt{2(1 \pm S)}}$$

$S = \int\varphi_A\varphi_B\,\mathrm dV$ is the **overlap integral**: zero if the orbitals are far apart, and $1$ if they coincide. The two energies are the expectation values of the energy operator $\hat H$ in these states:

$$E_\pm = \frac{H_{AA} \pm H_{AB}}{1 \pm S}$$

Here $H_{AA} = \int\varphi_A\hat H\varphi_A\,\mathrm dV$, while the element $H_{AB} = \int\varphi_A\hat H\varphi_B\,\mathrm dV$ tells us how strongly the two possibilities are coupled. All the integrals can be calculated in closed form here. The figure shows the result; the separation is measured in Bohr radii, and $1$ radius is $52.9\,\mathrm{pm}$.

:::risba graf
opis: Energy of the hydrogen molecular ion relative to a separated proton and atom, as a function of the distance between the nuclei. The lower curve has a minimum of −1.76 electronvolts at a separation of 2.5 Bohr radii and then approaches zero. The upper curve is always above zero and rises steeply as the separation decreases.
x: 0 .. 8 | 1 | R/a₀
y: -3 .. 10 | 1 | energy (eV)
f: 27,2114*(1/x-((1-(1+x)*exp(-2*x))/x+exp(-x)*(1+x))/(1+exp(-x)*(1+x+x*x/3))) | modra debelo | 1,1 .. 8
f: 27,2114*(1/x-((1-(1+x)*exp(-2*x))/x-exp(-x)*(1+x))/(1-exp(-x)*(1+x+x*x/3))) | oranžna debelo | 1,95 .. 8
napis: 4,3; 3 | antibonding | sredina
napis: 3,6; -2,3 | bonding | sredina
podnapis: Bonding and antibonding states of the H₂⁺ ion
:::

- The state $\psi_+$ is **bonding**: the curve has a minimum at $R \approx 132\,\mathrm{pm}$ with a depth of $1.76\,\mathrm{eV}$.
- The state $\psi_-$ is **antibonding**: in this approximation its energy is above the energy of the separated particles at every separation. Its wave function is zero midway between the nuclei.

Measurement gives $R = 105\,\mathrm{pm}$ and a depth of $2.79\,\mathrm{eV}$. The simple approximation therefore correctly *predicts* the bond, but makes it too weak and too long. It has to be so: the average energy in a trial state is never below the true ground-state energy.

Where is the electron? In the bonding state the density midway between the nuclei is $2/(1 + S)$ times what it would be if we merely averaged the two possibilities, so for $S = 0.46$ it is $37\,\%$ greater. The electron attracts both nuclei at once.

:::premisli
The upper and lower curves of the ion $\mathrm{H_2^+}$ are not equally far from the energy of the separated particles: the antibonding state is raised by more than the bonding state is lowered. What does this mean for two helium atoms, which have four electrons between them?
---
Each state takes two electrons with opposite spins. Two occupy the bonding state and two the antibonding state. Because the rise is greater than the lowering, the net effect is repulsion. That is why helium does not form covalently bonded molecules under ordinary conditions. Only a very weak van der Waals attraction remains, which this calculation does not capture.
:::

### Two electrons and more: which molecule survives

We fill molecular states in the same way as atomic ones: from the lowest upwards, with two electrons in each. In $\mathrm{H_2}$ both go into the bonding state, so they must have opposite spins. The bond is stronger and shorter than in the ion: splitting it into atoms takes $4.48\,\mathrm{eV}$, and the separation is $74\,\mathrm{pm}$.

**Definition.** **Bond order** is half the difference between the numbers of electrons in bonding and antibonding states:

$$p = \frac{N_{\mathrm v} - N_{\mathrm r}}{2}$$

For $\mathrm{H_2^+}$ it is $\frac{1}{2}$, for $\mathrm{H_2}$ it is $1$, for $\mathrm{He_2}$ it is $0$ and for $\mathrm{N_2}$ it is $3$. As a rule, a higher order means a shorter and stronger bond.

### Different substances, different bonds

When the atoms are different, the electron on average stays closer to one of them. The extreme case is the **ionic bond**. Let us calculate it for the $\mathrm{NaCl}$ molecule. Removing an electron from sodium costs $5.14\,\mathrm{eV}$ (ionisation energy), while chlorine gives back $3.61\,\mathrm{eV}$ on accepting it (electron affinity). The transfer therefore costs $5.14 - 3.61 = 1.53\,\mathrm{eV}$. The attraction energy between the ions is $e_0^2/(4\pi\varepsilon_0)$ divided by the separation; the first quantity is $1.44\,\mathrm{eV\,nm}$. At the measured separation $0.236\,\mathrm{nm}$ the attraction gives back $\frac{1.44\,\mathrm{eV\,nm}}{0.236\,\mathrm{nm}} = 6.10\,\mathrm{eV}$. The difference is $4.57\,\mathrm{eV}$; the measured value is $4.25\,\mathrm{eV}$. What is missing is mainly the repulsion of the electron clouds.

In a **metallic bond** the outer electrons are shared by all the atoms of the crystal. Weaker forces act between neutral molecules: the **hydrogen bond**, in which hydrogen is bound to $\mathrm N$, $\mathrm O$ or $\mathrm F$, and the **van der Waals** attraction, which acts between all of them.

| bond | example | energy (eV) |
|---|---|---|
| covalent | $\mathrm{N_2}$ | $9.80$ |
| covalent | diamond | $7.41$ |
| ionic | $\mathrm{NaCl}$, molecule | $4.25$ |
| metallic | copper | $3.50$ |
| hydrogen | ice | $0.53$ |
| van der Waals | $\mathrm{Ar_2}$ | $0.012$ |

The first four are the energies for separation into free atoms at $298\,\mathrm K$, for diamond and copper per atom. For ice it is the sublimation energy per molecule; there are approximately two hydrogen bonds for each molecule. For argon it is the depth of the curve $E(R)$. For comparison: $k_BT$ at room temperature is $0.026\,\mathrm{eV}$. That is why argon is a gas and copper a solid. The boundaries between the types are not sharp; in many substances they are mixed.

### How a molecule vibrates and rotates

Let us return to the nuclei on the curve $E(R)$. Near the minimum the curve is approximately a parabola, so the molecule vibrates as a harmonic oscillator with levels $\hbar\omega\left(v + \frac{1}{2}\right)$, $v = 0, 1, 2, \dots$ Here $\omega = \sqrt{k/\mu}$, where $k$ is the bond force constant and $\mu = \frac{m_1m_2}{m_1 + m_2}$ is the **reduced mass**.

The molecule also rotates at the same time. The classical rotational energy is $\frac{L^2}{2I}$ with the **moment of inertia** $I = \mu r^2$, where $r$ is the distance between the nuclei. In quantum mechanics the square of the angular momentum takes the values $\hbar^2J(J + 1)$, so

$$E_J = \frac{\hbar^2}{2I}\,J(J + 1) = hcB\,J(J + 1)$$

$$B = \frac{h}{8\pi^2cI}$$

$B$ is the **rotational constant**, which we quote in $\mathrm{cm^{-1}}$, just like the **wavenumber** $\tilde\nu = 1/\lambda$. The level $J = 0, 1, 2, \dots$ has $2J + 1$ states.

**Selection rules** for a diatomic molecule in the electronic ground state with all electrons paired: in absorption or emission via the electric dipole, $\Delta J = \pm1$, and for vibrational transitions in the harmonic approximation $\Delta v = \pm1$. For a pure rotational spectrum the molecule must *have* an electric dipole moment; for a vibrational one the moment must *change* during the vibration. $\mathrm{N_2}$ and $\mathrm{O_2}$ are symmetric: the moment is zero at every separation. That is why the nitrogen in the chimney absorbs practically no light at $4.67\,\mathrm{\mu m}$.

Pure rotational transitions $J \to J + 1$ give lines at $\tilde\nu = 2B(J + 1)$, that is, lines **equally spaced by $2B$**. A vibrational transition gives two branches: the **R branch** ($J \to J + 1$) above the centre $\tilde\nu_0$ and the **P branch** ($J \to J - 1$) below it. Between them is a gap, because there is no $\Delta J = 0$ transition.

:::risba graf
opis: Calculated infrared spectrum of carbon monoxide at 300 kelvin. The lines are spaced by approximately 4 reciprocal centimetres. In the middle, at 2143, there is a gap. The left-hand P branch is strongest around 2116, the right-hand R branch around 2173; both weaken towards the edges.
x: 2060 .. 2220 | 40 | 1/cm
y: 0 .. 1,2 | 0,2 | intensity
črta: 2068,7; 0 -> 2068,7; 0,16 | modra debelo
črta: 2073,1; 0 -> 2073,1; 0,21 | modra debelo
črta: 2077,5; 0 -> 2077,5; 0,27 | modra debelo
črta: 2081,9; 0 -> 2081,9; 0,34 | modra debelo
črta: 2086,2; 0 -> 2086,2; 0,42 | modra debelo
črta: 2090,5; 0 -> 2090,5; 0,51 | modra debelo
črta: 2094,8; 0 -> 2094,8; 0,60 | modra debelo
črta: 2099,0; 0 -> 2099,0; 0,68 | modra debelo
črta: 2103,2; 0 -> 2103,2; 0,76 | modra debelo
črta: 2107,4; 0 -> 2107,4; 0,82 | modra debelo
črta: 2111,5; 0 -> 2111,5; 0,86 | modra debelo
črta: 2115,6; 0 -> 2115,6; 0,88 | modra debelo
črta: 2119,6; 0 -> 2119,6; 0,85 | modra debelo
črta: 2123,7; 0 -> 2123,7; 0,79 | modra debelo
črta: 2127,6; 0 -> 2127,6; 0,70 | modra debelo
črta: 2131,6; 0 -> 2131,6; 0,56 | modra debelo
črta: 2135,5; 0 -> 2135,5; 0,40 | modra debelo
črta: 2139,4; 0 -> 2139,4; 0,21 | modra debelo
črta: 2147,0; 0 -> 2147,0; 0,21 | modra debelo
črta: 2150,8; 0 -> 2150,8; 0,41 | modra debelo
črta: 2154,6; 0 -> 2154,6; 0,59 | modra debelo
črta: 2158,3; 0 -> 2158,3; 0,75 | modra debelo
črta: 2161,9; 0 -> 2161,9; 0,87 | modra debelo
črta: 2165,6; 0 -> 2165,6; 0,95 | modra debelo
črta: 2169,2; 0 -> 2169,2; 1,00 | modra debelo
črta: 2172,7; 0 -> 2172,7; 1,00 | modra debelo
črta: 2176,3; 0 -> 2176,3; 0,97 | modra debelo
črta: 2179,8; 0 -> 2179,8; 0,91 | modra debelo
črta: 2183,2; 0 -> 2183,2; 0,84 | modra debelo
črta: 2186,6; 0 -> 2186,6; 0,74 | modra debelo
črta: 2190,0; 0 -> 2190,0; 0,65 | modra debelo
črta: 2193,4; 0 -> 2193,4; 0,55 | modra debelo
črta: 2196,7; 0 -> 2196,7; 0,45 | modra debelo
črta: 2200,0; 0 -> 2200,0; 0,37 | modra debelo
črta: 2203,2; 0 -> 2203,2; 0,29 | modra debelo
črta: 2206,5; 0 -> 2206,5; 0,22 | modra debelo
črta: 2209,6; 0 -> 2209,6; 0,17 | modra debelo
črta: 2143,2; 0 -> 2143,2; 1 | siva črtkano
napis: 2143; 1,1 | gap | sredina
napis: 2090; 0,9 | P branch | sredina
napis: 2201; 0,9 | R branch | sredina
podnapis: Carbon monoxide at 300 K, the strongest line has intensity 1
:::

The heights of the lines are determined by the populations of the levels and the strength of the transition. The number of molecules in level $J$ is proportional to $(2J + 1)\,\mathrm e^{-E_J/(k_BT)}$. It first rises because of the degeneracy, then falls because of the exponential function. The shape of the spectrum is therefore a thermometer: in hot flue gases the stronger lines lie further from the centre.

The spacings in the R branch decrease towards the end, while in the P branch they increase. In the vibrationally excited state the bond is on average slightly longer, so $B$ is slightly smaller there.

### From two atoms to a crystal

Two atoms: two equal levels turn into two different ones. What about three, four, ten?

Take a chain of $N$ identical atoms, each with one orbital. An electron on an atom has energy $E_a$ and is coupled to each neighbour by the element $\beta < 0$; we neglect the overlap $S$ and more distant atoms. The amplitudes $c_1, \dots, c_N$ on the atoms satisfy

$$E\,c_m = E_a\,c_m + \beta\,(c_{m-1} + c_{m+1})$$

There is no electron outside the chain, so $c_0 = c_{N+1} = 0$. The equation is solved by $c_m = \sin m\theta$, since $\sin(m - 1)\theta + \sin(m + 1)\theta = 2\cos\theta\sin m\theta$. The condition at the end requires $\theta = \frac{j\pi}{N + 1}$:

$$E_j = E_a + 2\beta\cos\frac{j\pi}{N + 1}$$

with $j = 1, \dots, N$.

Add atoms in the sketch, from two to sixty. First predict: does the span between the lowest and highest levels grow without limit? See where it is heading and look for the reason in the formula for $E_j$. Save the second part of the sketch, the electrons, for the next section.

:::skica atomi-v-verigo/pas
opis: Interactive sketch. The student adds atoms to a chain, from 2 to 60, and predicts the span of the levels. It is 2.00 units for two atoms, 2.83 for three, 3.24 for four and 3.995 for sixty; it always stays below the limit 4. Then the student chooses equal or alternating couplings (1.3 and 0.7 units) and the number of electrons per atom, and predicts whether the long chain is a metal or an insulator. With equal couplings and one electron per atom, the distance to the empty level for 60 atoms is 0.10 units and the spacing tends to zero with length, so this is a metal. With alternating couplings a gap of 1.2 units remains, so this is an insulator.
:::

:::risba skica
opis: Levels of a chain with 1, 2, 3, 4 and 8 atoms and with very many atoms. Two atoms have levels 2 units apart; between the lowest and the highest level there are 2.8 units for three atoms, 3.2 for four and 3.8 for eight. For very many atoms the figure shows a filled band 4 units wide.
območje: 0; -2,9 .. 7; 2,5
enota: 44
črta: 0,55; 0,00 -> 1,25; 0,00 | modra debelo
napis: 0,90; -2,5 | 1 | sredina
črta: 1,60; -1,00 -> 2,30; -1,00 | modra debelo
črta: 1,60; 1,00 -> 2,30; 1,00 | oranžna debelo
napis: 1,95; -2,5 | 2 | sredina
črta: 2,65; -1,41 -> 3,35; -1,41 | modra debelo
črta: 2,65; -0,00 -> 3,35; -0,00 | modra debelo
črta: 2,65; 1,41 -> 3,35; 1,41 | oranžna debelo
napis: 3,00; -2,5 | 3 | sredina
črta: 3,70; -1,62 -> 4,40; -1,62 | modra debelo
črta: 3,70; -0,62 -> 4,40; -0,62 | modra debelo
črta: 3,70; 0,62 -> 4,40; 0,62 | oranžna debelo
črta: 3,70; 1,62 -> 4,40; 1,62 | oranžna debelo
napis: 4,05; -2,5 | 4 | sredina
črta: 4,75; -1,88 -> 5,45; -1,88 | modra debelo
črta: 4,75; -1,53 -> 5,45; -1,53 | modra debelo
črta: 4,75; -1,00 -> 5,45; -1,00 | modra debelo
črta: 4,75; -0,35 -> 5,45; -0,35 | modra debelo
črta: 4,75; 0,35 -> 5,45; 0,35 | oranžna debelo
črta: 4,75; 1,00 -> 5,45; 1,00 | oranžna debelo
črta: 4,75; 1,53 -> 5,45; 1,53 | oranžna debelo
črta: 4,75; 1,88 -> 5,45; 1,88 | oranžna debelo
napis: 5,10; -2,5 | 8 | sredina
pravokotnik: 5,9; -2 .. 6,8; 2 | siva polno
napis: 6,35; -2,5 | 10²⁰ | sredina
puščica: 0,25; -1,9 -> 0,25; 1,9 | | desno | siva
napis: 0,9; 2,2 | energy | sredina
podnapis: Number of atoms in the chain; the unit of energy is the magnitude of the coupling β
:::

Two findings will matter throughout:

1. **There are as many levels as there were orbitals.** $N$ orbitals give $N$ states, which hold $2N$ electrons.
2. **The width stays finite.** It does not exceed $4\lvert\beta\rvert$, even with $10^{20}$ atoms. The spacings between the levels therefore become immeasurably small. Such a dense set of levels is an **energy band**.

Each atomic level gives its own band. Where two bands do not overlap, there is an **energy gap** $E_g$ between them: a region without allowed states. Inner orbitals hardly overlap with neighbouring ones, so their bands are very narrow.

:::premisli
Sodium has one electron per atom outside the filled shells. The crystal has $N$ atoms. What fraction of the band formed from the $3\mathrm s$ orbitals is occupied, and why does this matter for conduction?
---
The band has $N$ states and room for $2N$ electrons, and there are $N$ electrons: it is half full. Just above the highest occupied level there are empty levels. Even a small electric field can move electrons into them, and a current flows. Sodium is therefore a metal.
:::

### Metal, semiconductor, insulator

An electric field can increase an electron's velocity only if there is an empty state just above it. **A completely filled band carries no current**: for every state with some velocity there is an occupied state with the opposite one, and there are no free states into which the field could move electrons.

- **Metal:** the highest occupied band is only partly filled, or a filled band overlaps with an empty one. This is the case for magnesium: there are enough electrons per atom to fill the $3\mathrm s$ band, but it overlaps with the $3\mathrm p$ band.
- **Semiconductor and insulator:** at absolute zero the highest occupied band, the **valence band**, is full, and the next one, the **conduction band**, is empty. They are separated by a gap.

Go back to the sketch and fill the levels. A chain with one electron per atom has its band exactly half full. Is it a metal or an insulator? Answer first for equal couplings, then for alternating ones. What changes with $\frac{1}{2}$ electron per atom?

With equal couplings, the spacing to the empty level in a long chain is approximately inversely proportional to its length and tends to zero: in this model it is a metal. If the couplings alternate between $\beta_1$ and $\beta_2$, the band splits into two, with a gap of $2\lvert\beta_1 - \beta_2\rvert$ between them. One electron per atom fills exactly the lower one, and the long chain is an insulator. With $\frac{1}{2}$ electron per atom the lower band is only half full, so the alternating chain is a metal too. The model neglects the repulsion between electrons and the displacements of the atoms; in a real chain either of these can open a gap even at a seemingly metallic filling.

| substance | $E_g$ (eV) | absorption edge |
|---|---|---|
| $\mathrm{InSb}$ | $0.17$ | $7.3\,\mathrm{\mu m}$ |
| $\mathrm{Ge}$ | $0.66$ | $1.9\,\mathrm{\mu m}$ |
| $\mathrm{Si}$ | $1.12$ | $1.1\,\mathrm{\mu m}$ |
| $\mathrm{GaAs}$ | $1.42$ | $0.87\,\mathrm{\mu m}$ |
| diamond | $5.5$ | $0.23\,\mathrm{\mu m}$ |

The values are for room temperature. A photon can lift an electron across the gap only if $hc/\lambda \ge E_g$. The third column gives the longest such wavelength. Sapphire has a gap larger than $4\,\mathrm{eV}$, while photons of visible light have at most about $3.2\,\mathrm{eV}$. A pure crystal therefore lets visible light through, whereas silicon absorbs it. Photons at $4.67\,\mathrm{\mu m}$ are still far too weak for such a gap. (Sufficiently long waves can also be absorbed through the vibrations of the atoms in the crystal, so windows are not transparent at arbitrarily long wavelengths.)

The difference between a semiconductor and an insulator lies in the size of the gap and is not sharp. With a similar structure, diamond counts as an insulator and silicon as a semiconductor.

### Electrons in a metal: how many states and up to where

The **free-electron** model neglects the repulsion between electrons and the field of the ions. The electrons are in a box of volume $V = l^3$. The eigenstates are labelled by the wave vector $\vec k$, with energy $E = \frac{\hbar^2k^2}{2m_e}$. With periodic boundary conditions its components are multiples of $\frac{2\pi}{l}$, so in the space of vectors $\vec k$ each allowed value takes up a volume $\frac{(2\pi)^3}{V}$.

**Theorem.** At $T = 0$, $N_e$ free electrons in a volume $V$ occupy all states up to the **Fermi energy**

$$E_F = \frac{\hbar^2}{2m_e}\left(3\pi^2n\right)^{2/3}$$

where $n = N_e/V$. The **density of states** (the number of states per unit energy) is

$$g(E) = \frac{V}{2\pi^2}\left(\frac{2m_e}{\hbar^2}\right)^{3/2}\sqrt E$$

**Derivation.** In a sphere of radius $k$ there are, with a factor of $2$ for spin,

$$N(k) = 2\cdot\frac{4\pi k^3}{3}\cdot\frac{V}{(2\pi)^3} = \frac{Vk^3}{3\pi^2}$$

states. The equation $N(k_F) = N_e$ gives $k_F = (3\pi^2n)^{1/3}$ and hence $E_F$. Expressed in terms of energy, $N(E) = \frac{V}{3\pi^2}\left(\frac{2m_eE}{\hbar^2}\right)^{3/2}$; the derivative with respect to $E$ is $g(E)$. $\blacksquare$

Because of the Pauli principle, electrons in a metal have a large energy even at absolute zero. In copper $E_F \approx 7\,\mathrm{eV}$, which is almost three hundred times $k_BT$ at room temperature. Heating therefore affects only the electrons with energies close to the Fermi energy: the others have no empty states within reach of $k_BT$. The probability that a state with energy $E$ is occupied is the **Fermi-Dirac distribution**

$$f(E) = \frac{1}{\mathrm e^{(E - E_F)/(k_BT)} + 1}$$

(strictly, $E_F$ should be replaced by the chemical potential, which in a metal at ordinary temperatures is almost the same). It is derived in statistical physics. In the app, change the temperature and observe which electrons are affected at all.

:::risba graf
opis: Occupied states in copper as a function of energy at a temperature of {T} kelvin. The curve rises as the square root of the energy and falls steeply to zero at 7.04 electronvolts. At 300 kelvin the edge is almost vertical, at 3000 it is rounded over a band of approximately one electronvolt. The dashed line is the density of all states.
x: 0 .. 10 | 1 | energy (eV)
y: 0 .. 3,5 | 0,5 | states (rel. units)
drsnik: T | 300 .. 3000 | 300 | 300 | temperature in kelvin
f: sqrt(x) | siva črtkano
f: sqrt(x)/(exp((x-7,04)/(0,00008617*T))+1) | modra debelo
napis: 6,9; 3,1 | E_F | sredina
podnapis: Occupied states in copper at {T} K
:::

The **resistance of a metal** therefore *increases* with heating: the number of conduction electrons hardly changes, but they are scattered more often by the vibrations of the crystal. At $120\,\mathrm{^\circ C}$ copper has a resistance about $39\,\%$ higher than at $20\,\mathrm{^\circ C}$.

### Electrons in a semiconductor

In a pure semiconductor, heat lifts some electrons across the gap. They leave empty states behind in the valence band, **holes**, which behave as carriers with positive charge. There are equal numbers of electrons and holes: $n = p = n_i$. For a gap much larger than $k_BT$,

$$n_i = C\,T^{3/2}\,\mathrm e^{-E_g/(2k_BT)}$$

The constant $C$ depends on the substance. The exponent contains *half* the gap, because each transition creates two carriers and $np = n_i^2$ holds. In silicon at $300\,\mathrm K$, $n_i \approx 1.0 \cdot 10^{16}\,\mathrm{m^{-3}}$, while the number density of atoms is $5 \cdot 10^{28}\,\mathrm{m^{-3}}$.

The **conductivity** has contributions from both carriers, with **mobilities** $\mu_n$ and $\mu_p$ (velocity per unit field):

$$\sigma = e_0\,(n\mu_n + p\mu_p)$$

As the temperature rises the mobility decreases, but $n_i$ grows much faster. The resistance of a pure semiconductor therefore *decreases*.

**Doping.** We introduce into silicon a small number of atoms with five outer electrons, for example phosphorus. Four take part in the bonds; the fifth is only weakly bound (approximately $0.045\,\mathrm{eV}$) and is mostly free at room temperature. Such an atom is a **donor**, and the semiconductor is **n-type**. An atom with three outer electrons, such as boron, is an **acceptor** and creates a hole (**p-type**). The relation $np = n_i^2$ still holds in equilibrium, as long as the concentration of impurities is not very large. For $N_D \gg n_i$ we therefore have $n \approx N_D$, $p \approx n_i^2/N_D$.

Joining p-type and n-type material gives a diode. The diode, crystal structures, X-ray diffraction, crystal vibrations and the exact shape of the bands have their own lessons, as do quantum gases.

## Rešeni primeri

The examples use $h = 6.62607 \cdot 10^{-34}\,\mathrm{J\,s}$, $\hbar = 1.05457 \cdot 10^{-34}\,\mathrm{J\,s}$, $m_e = 9.10938 \cdot 10^{-31}\,\mathrm{kg}$, $e_0 = 1.60218 \cdot 10^{-19}\,\mathrm C$, $k_B = 8.61733 \cdot 10^{-5}\,\mathrm{eV/K}$, $hc = 1239.84\,\mathrm{eV\,nm}$.

### Example 1 (easier): bond length from a radio signal

The lowest rotational line of the $\mathrm{^{12}C^{16}O}$ molecule, $J = 0 \to 1$, is at $115.271\,\mathrm{GHz}$. Calculate the distance between the nuclei and predict the next line. The reduced mass is $1.13850 \cdot 10^{-26}\,\mathrm{kg}$.

**Podatki:** $\nu = 1.15271 \cdot 10^{11}\,\mathrm{s^{-1}}$, $\mu = 1.13850 \cdot 10^{-26}\,\mathrm{kg}$
**Iščemo:** $r$, $\nu'$

:::formula
$h\nu = \dfrac{\hbar^2}{I}(J + 1)$, $\quad I = \mu r^2$
:::

**Rešitev:**

1. For $J = 0$ we have $h\nu = \frac{\hbar^2}{I}$, so $I = \dfrac{h}{4\pi^2\nu} = \dfrac{6.62607 \cdot 10^{-34}}{4\pi^2 \cdot 1.15271 \cdot 10^{11}} \approx 1.4560 \cdot 10^{-46}$ (in $\mathrm{kg\,m^2}$).
2. $r^2 = \dfrac{I}{\mu} \approx 1.2789 \cdot 10^{-20}$ (in $\mathrm{m^2}$), and the square root is $1.131 \cdot 10^{-10}\,\mathrm m$.
3. The lines are proportional to $J + 1$, so the next one is at $2 \cdot 115.271 = 230.54$ (in $\mathrm{GHz}$).
4. Answer: $r \approx 113.1\,\mathrm{pm}$, the next line is at $230.5\,\mathrm{GHz}$. The measured separation at the minimum of the curve is $112.8\,\mathrm{pm}$; ours is slightly larger, because the molecule vibrates even in its lowest state.

### Example 2: electrons in a copper wire

Copper has a density of $8960\,\mathrm{kg/m^3}$, a molar mass of $63.546\,\mathrm{g/mol}$ and one conduction electron per atom. (a) Calculate $n$, $E_F$ and the speed of electrons at this energy. (b) At what average velocity do the electrons drift at a current density of $1.0\,\mathrm{A/mm^2}$?

**Podatki:** $\varrho = 8960\,\mathrm{kg/m^3}$, $M = 0.063546\,\mathrm{kg/mol}$, $N_A = 6.02214 \cdot 10^{23}\,\mathrm{mol^{-1}}$, $j_e = 1.0 \cdot 10^6\,\mathrm{A/m^2}$
**Iščemo:** $n$, $E_F$, $v_F$, $v_d$

:::formula
$n = \dfrac{\varrho N_A}{M}$, $\quad E_F = \dfrac{\hbar^2}{2m_e}(3\pi^2n)^{2/3}$, $\quad j_e = ne_0v_d$
:::

**Rešitev:**

1. (a) $n = \dfrac{8960 \cdot 6.02214 \cdot 10^{23}}{0.063546} \approx 8.491 \cdot 10^{28}$ (in $\mathrm{m^{-3}}$).
2. $k_F = (3\pi^2 \cdot 8.491 \cdot 10^{28})^{1/3} \approx 1.3598 \cdot 10^{10}$ (in $\mathrm{m^{-1}}$).
3. $\hbar k_F \approx 1.4340 \cdot 10^{-24}\,\mathrm{kg\,m/s}$, so $E_F = \dfrac{(1.4340 \cdot 10^{-24})^2}{2 \cdot 9.10938 \cdot 10^{-31}} \approx 1.129 \cdot 10^{-18}$ (in joules), that is $7.04\,\mathrm{eV}$.
4. $v_F = \hbar k_F/m_e \approx 1.57 \cdot 10^6$ (in $\mathrm{m/s}$).
5. (b) $v_d = \dfrac{1.0 \cdot 10^6}{8.491 \cdot 10^{28} \cdot 1.60218 \cdot 10^{-19}} \approx 7.35 \cdot 10^{-5}$ (in $\mathrm{m/s}$).
6. Answer: $n = 8.49 \cdot 10^{28}\,\mathrm{m^{-3}}$, $E_F = 7.04\,\mathrm{eV}$, $v_F = 1.57 \cdot 10^6\,\mathrm{m/s}$, whereas the drift velocity is only $0.07\,\mathrm{mm/s}$. The current is a tiny asymmetry in the fast motion of the electrons in all directions.

### Example 3 (exam level): why a chip dislikes heat

A wafer of pure silicon has $n_i = 1.0 \cdot 10^{16}\,\mathrm{m^{-3}}$ at $300\,\mathrm K$. A second one is doped with phosphorus, $N_D = 1.0 \cdot 10^{21}\,\mathrm{m^{-3}}$. The gap is $1.12\,\mathrm{eV}$, and the mobilities are $\mu_n = 0.14$ and $\mu_p = 0.045\,\mathrm{m^2/(V\,s)}$. Neglect the change of the gap with temperature. (a) Calculate the resistivities of both at $300\,\mathrm K$. (b) By what factor does $n_i$ increase between $20$ and $120\,\mathrm{^\circ C}$? (c) At what temperature does $n_i$ reach $N_D$? What does this mean for the chip?

**Podatki:** $n_i$, $N_D$, $E_g$, $\mu_n$, $\mu_p$ as given in the text; all impurities are ionised
**Iščemo:** $\varrho_e$ for both wafers, the ratio of $n_i$, $T$

:::formula
$\dfrac{1}{\varrho_e} = e_0(n\mu_n + p\mu_p)$, $\quad \dfrac{n_i(T)}{n_i(T_0)} = \left(\dfrac{T}{T_0}\right)^{3/2}\mathrm e^{-\frac{E_g}{2k_B}\left(\frac{1}{T} - \frac{1}{T_0}\right)}$
:::

**Rešitev:**

1. (a) Pure: $\sigma = 1.60218 \cdot 10^{-19} \cdot 10^{16} \cdot 0.185 \approx 2.96 \cdot 10^{-4}$ (in $\mathrm{S/m}$), so $\varrho_e \approx 3.4 \cdot 10^3\,\mathrm{\Omega\,m}$.
2. Doped: $n \approx 10^{21}\,\mathrm{m^{-3}}$, while $p \approx 10^{32}/10^{21} = 10^{11}\,\mathrm{m^{-3}}$ is negligible. $\sigma = 1.60218 \cdot 10^{-19} \cdot 10^{21} \cdot 0.14 \approx 22.4$ (in $\mathrm{S/m}$) and $\varrho_e \approx 0.045\,\mathrm{\Omega\,m}$.
3. (b) $\dfrac{E_g}{2k_B} = \dfrac{0.56}{8.61733 \cdot 10^{-5}} \approx 6498.5\,\mathrm K$. The exponent is $6498.5 \cdot \left(\frac{1}{293.15} - \frac{1}{393.15}\right) \approx 5.639$, so the ratio is $\left(\frac{393.15}{293.15}\right)^{3/2} \cdot \mathrm e^{5.639} \approx 1.553 \cdot 281 \approx 436$.
4. (c) We need a ratio of $10^5$ relative to $300\,\mathrm K$. We take logarithms of the equation and solve it by successive approximations:
   $$\frac{1}{T} = \frac{1}{300} - \frac{\ln10^5 - \frac{3}{2}\ln(T/300)}{6498.5}$$
   We start with $T = 300$ in the logarithm and obtain $640$, then $576$, $584$, $583$, $583$ (in $\mathrm K$).
5. Answer: one phosphorus atom for every $50$ million silicon atoms reduces the resistance by a factor of $75\,000$. Between $20$ and $120\,\mathrm{^\circ C}$, $n_i$ increases by a factor of approximately $440$. At around $580\,\mathrm K$ ($310\,\mathrm{^\circ C}$) there are as many thermal carriers as impurities, and the difference between n-type and p-type is being lost. The operation of the chip deteriorates well before that. In reality the gap narrows slightly with temperature, so the estimate is somewhat too high.

### Example 4: your turn – a detector for the chimney

The vibrational transition of $\mathrm{CO}$ is at $\tilde\nu_0 = 2143\,\mathrm{cm^{-1}}$. Photodiodes made of $\mathrm{Si}$ ($1.12\,\mathrm{eV}$), $\mathrm{Ge}$ ($0.66\,\mathrm{eV}$) and $\mathrm{InSb}$ ($0.17\,\mathrm{eV}$ at $300\,\mathrm K$, $0.23\,\mathrm{eV}$ at $77\,\mathrm K$) are available. Which one detects the light? Why is it cooled with liquid nitrogen?

**Podatki:** $\tilde\nu_0 = 2143\,\mathrm{cm^{-1}}$, the gaps given in the text, $1\,\mathrm{eV} \leftrightarrow 8065.5\,\mathrm{cm^{-1}}$
**Iščemo:** the photon energy, the suitable material, the effect of cooling

:::formula
$E_{\mathrm f} = hc\tilde\nu_0 \ge E_g$, $\quad n_i \propto T^{3/2}\,\mathrm e^{-E_g/(2k_BT)}$
:::

**Rešitev:**

1. $E_{\mathrm f} = \dfrac{2143}{8065.5} \approx 0.266$ (in $\mathrm{eV}$), and the wavelength is $\frac{10^4}{2143} \approx 4.67$ (in $\mathrm{\mu m}$).
2. For silicon and germanium the photon is too weak: the light passes through them without creating electron-hole pairs.
3. Continue on your own: check $\mathrm{InSb}$ at both temperatures and compare $n_i$.

:::premisli
A detector made of $\mathrm{InSb}$ has a gap of $0.17\,\mathrm{eV}$ at $300\,\mathrm K$ and $0.23\,\mathrm{eV}$ at $77\,\mathrm K$. Does it detect photons of $0.266\,\mathrm{eV}$ at both temperatures? Why is it cooled nevertheless? For the estimate, take $n_i$ to be proportional to $T^{3/2}\,\mathrm e^{-E_g/(2k_BT)}$.
---
At both temperatures the photon energy exceeds the gap, so the detector responds to it. The exponent $E_g/(2k_BT)$ is approximately $3.3$ at $300\,\mathrm K$ and $17.3$ at $77\,\mathrm K$. The ratio of the concentrations is $(300/77)^{3/2} \cdot \mathrm e^{17.3 - 3.3} \approx 10^7$. At room temperature there are so many thermal carriers that the handful created by the light disappears in the noise. Copper is not used in the detector because it has no gap: there is a huge number of conduction electrons even without light.
:::

## Pogoste napake

- **“An antibonding state means that there is no bond.”** There is no bond if the antibonding states cancel the bonding ones. In $\mathrm{N_2}$ and $\mathrm{O_2}$ both kinds are occupied, but there are more bonding electrons.
- **“A crystal band is one very broad level.”** A band is $N$ closely spaced states with limited room, for $2N$ electrons. It is precisely this limit that decides whether it is full.
- **“A metal conducts better when heated because the electrons gain energy.”** The number of conduction electrons hardly changes, while collisions are more frequent. The resistance increases. In a pure semiconductor it decreases because of the *number* of carriers.
- **An exponent without the half.** For $n_i$ the exponent contains $E_g/(2k_BT)$. Without the two, Example 3 would give an increase $280$ times too large.
- **“n-type is negatively charged.”** We add neutral atoms. For every free electron there is a positive impurity ion, and the crystal remains neutral.

## Povzetek

- **Born-Oppenheimer:** the nuclei move on the curve $E(R)$ created by the electrons.
- **LCAO:** two orbitals give a bonding and an antibonding state:

$$E_\pm = \frac{H_{AA} \pm H_{AB}}{1 \pm S}$$

- **Rotation:** $E_J = hcBJ(J + 1)$, rotational lines are spaced by $2B$; $B$ gives us the bond length.
- **A band** forms from $N$ orbitals, has $N$ states and accommodates $2N$ electrons.
- **A metal** has a partly filled band, **a semiconductor** and **an insulator** have a full valence band and a gap $E_g$.
- **Fermi energy** of free electrons:

$$E_F = \frac{\hbar^2}{2m_e}(3\pi^2n)^{2/3}$$

- **The density of states** increases as $\sqrt E$.
- **Pure semiconductor:** $n_i \propto T^{3/2}\,\mathrm e^{-E_g/(2k_BT)}$, the resistance decreases with temperature.
- **Doping:** donors provide electrons (n-type), acceptors holes (p-type); $np = n_i^2$.

## Za izpit

You should be able to state:

- the Born-Oppenheimer approximation and the three energy scales;
- the derivation of the energies of the bonding and antibonding states, and the explanation of why two helium atoms do not bond covalently;
- the types of bond with a typical energy, and the estimate of an ionic bond;
- the rotational levels, the selection rules, the P and R branches and the route to the bond length;
- how a band forms from $N$ orbitals, and the explanation of a metal, a semiconductor and an insulator;
- the derivation of $g(E)$ and $E_F$;
- the dependence of $n_i$ on temperature and the effect of doping.

### Task 1

A waste incineration plant monitors hydrogen chloride. Four lines near the centre of the infrared band of $\mathrm{H^{35}Cl}$ are at $2843.68$; $2865.16$; $2906.30$ and $2925.94\,\mathrm{cm^{-1}}$ (calculated from NIST constants). (a) Assign transitions to them. (b) Determine the rotational constants $B_0$ and $B_1$ in the states $v = 0$ and $v = 1$, and the centre of the band. (c) Calculate the bond lengths in both states; $\mu = 1.62665 \cdot 10^{-27}\,\mathrm{kg}$. (d) Which level $J$ is the most populated at $300\,\mathrm K$? $k_BT/(hc) = 208.5\,\mathrm{cm^{-1}}$.

**Rešitev:**

1. (a) The largest gap, $41.14\,\mathrm{cm^{-1}}$, is between the second and the third. Below it is the P branch: $\mathrm P(2)$ at $2843.68$ and $\mathrm P(1)$ at $2865.16$. Above it is the R branch: $\mathrm R(0)$ at $2906.30$ and $\mathrm R(1)$ at $2925.94$. The initial $J$ is in brackets.
2. (b) $\mathrm R(0)$ and $\mathrm P(2)$ end in the same level $J = 1$. The difference is the difference between the initial levels, $6B_0$:
   $$B_0 = \frac{2906.30 - 2843.68}{6} \approx 10.44\,\mathrm{cm^{-1}}$$
3. $\mathrm R(1)$ and $\mathrm P(1)$ start in the same level $J = 1$ and end at $J = 2$ and $J = 0$. The difference is the difference between the final levels, $6B_1$:
   $$B_1 = \frac{2925.94 - 2865.16}{6} \approx 10.13\,\mathrm{cm^{-1}}$$
4. The centre is an imaginary transition between the $J = 0$ levels. $\mathrm R(0)$ ends at $J = 1$, that is $2B_1$ higher: $\tilde\nu_0 = \mathrm R(0) - 2B_1 = 2906.30 - 20.26 = 2886.04$ (in $\mathrm{cm^{-1}}$).
5. (c) $r = \sqrt{\dfrac{h}{8\pi^2cB\mu}}$. For $B_0 = 1043.7\,\mathrm{m^{-1}}$ we obtain $128.4\,\mathrm{pm}$, and for $B_1 = 1013\,\mathrm{m^{-1}}$ we obtain $130.3\,\mathrm{pm}$.
6. (d) The maximum of $(2J + 1)\,\mathrm e^{-hcBJ(J+1)/(k_BT)}$, treated as a continuous function, is at $J = \sqrt{\dfrac{k_BT}{2hcB}} - \dfrac{1}{2} = \sqrt{\dfrac{208.5}{20.88}} - 0.5 \approx 2.66$. We check $J = 2$ and $J = 3$: the values are $3.70$ and $3.84$.
7. Answer: the lines are $\mathrm P(2)$, $\mathrm P(1)$, $\mathrm R(0)$, $\mathrm R(1)$; $B_0 = 10.44$, $B_1 = 10.13$, the centre is $2886.0\,\mathrm{cm^{-1}}$; the bond is $128.4$ and $130.3\,\mathrm{pm}$ long; the most populated level is $J = 3$. The isotope $\mathrm{^{37}Cl}$ has its own set of lines, approximately $2\,\mathrm{cm^{-1}}$ lower.

### Task 2

(a) Derive the density of states of free electrons and show that the average energy of an electron at $T = 0$ equals $\frac{3}{5}E_F$. (b) Calculate $E_F$ for aluminium: density $2699\,\mathrm{kg/m^3}$, molar mass $26.982\,\mathrm{g/mol}$, three conduction electrons per atom. (c) Show that $g(E_F) = \frac{3N_e}{2E_F}$, and estimate what fraction of the electrons lies in a band of width $k_BT$ at the Fermi energy at $300\,\mathrm K$. (d) Why do electrons contribute little to the heat capacity of aluminium at room temperature, although there are three times as many of them as atoms?

**Rešitev:**

1. (a) The number of states with a wave vector up to $k$ is $N(k) = \frac{Vk^3}{3\pi^2}$. With $k = \sqrt{2m_eE}/\hbar$ we have $N(E) = \frac{V}{3\pi^2}\left(\frac{2m_eE}{\hbar^2}\right)^{3/2}$ and $g(E) = \frac{\mathrm dN}{\mathrm dE} = \frac{V}{2\pi^2}\left(\frac{2m_e}{\hbar^2}\right)^{3/2}\sqrt E$.
2. The average:
   $$\langle E\rangle = \frac{\int_0^{E_F}E\sqrt E\,\mathrm dE}{\int_0^{E_F}\sqrt E\,\mathrm dE} = \frac{\frac{2}{5}E_F^{5/2}}{\frac{2}{3}E_F^{3/2}} = \frac{3}{5}E_F$$
3. (b) $n = \dfrac{3 \cdot 2699 \cdot 6.02214 \cdot 10^{23}}{0.026982} \approx 1.807 \cdot 10^{29}$ (in $\mathrm{m^{-3}}$), $k_F \approx 1.749 \cdot 10^{10}\,\mathrm{m^{-1}}$, $E_F \approx 11.66\,\mathrm{eV}$.
4. (c) Since $N(E) \propto E^{3/2}$, we have $g = \frac{3N(E)}{2E}$, and at $E_F$ this is $\frac{3N_e}{2E_F}$. The fraction is
   $$\frac{g(E_F)\,k_BT}{N_e} = \frac{3}{2} \cdot \frac{0.02585}{11.66} \approx 0.0033$$
5. (d) Heat can be taken up only by electrons that have empty states within reach of $k_BT$, that is, a few thousandths of them. Each receives an energy of the order of $k_BT$, so their contribution is of the order of $\frac{k_BT}{E_F}$ of the classical one. Most of the heat capacity comes from the vibrations of the atoms.
6. Answer: $E_F(\mathrm{Al}) = 11.7\,\mathrm{eV}$, approximately $0.3\,\%$ of the electrons take part.

### Task 3

a) In the LCAO approximation, derive the energies $E_\pm$ for two identical nuclei. b) Let $H_{AB} < S H_{AA}$ and $0 < S < 1$, and let the energy of an electron in a separated atom not exceed $H_{AA}$. Prove that four electrons in both states (disregarding the changes due to their repulsion) do not have a lower energy than in the separated atoms. c) Decide, with justification, whether this is true: “A substance with an even number of electrons per atom is an insulator, because all the bands are full.” d) Decide, with justification, whether this is true: “Doped n-type silicon has fewer holes than pure silicon at the same temperature.”

**Rešitev:**

1. a) $\psi_\pm = N_\pm(\varphi_A \pm \varphi_B)$. Normalisation: $1 = N_\pm^2(2 \pm 2S)$. Expectation value: $E_\pm = N_\pm^2(H_{AA} + H_{BB} \pm 2H_{AB})$, where $H_{BB} = H_{AA}$ by symmetry and $H_{BA} = H_{AB}$ because the functions are real and $\hat H$ is Hermitian. It follows that $E_\pm = \frac{H_{AA} \pm H_{AB}}{1 \pm S}$.
2. b) The total energy is
   $$2E_+ + 2E_- = \frac{4(H_{AA} - SH_{AB})}{1 - S^2}$$
3. The difference from four electrons with energy $H_{AA}$ is
   $$\frac{4(H_{AA} - SH_{AB})}{1 - S^2} - 4H_{AA} = \frac{4S(SH_{AA} - H_{AB})}{1 - S^2} > 0$$
   In the separated atoms the energy is at most $4H_{AA}$, so the difference from them is at least this large. The net effect is repulsion.
4. c) Not true. In the independent-electron model, an even number of electrons in the primitive cell of the crystal is a necessary condition for having only full bands, but not a sufficient one: bands can overlap. Magnesium and zinc are metals.
5. d) True in equilibrium, as long as $np = n_i^2$ holds. Since $n > n_i$, we have $p = n_i^2/n < n_i$. The additional electrons fill some of the holes. The total number of carriers nevertheless increases.

## Drugače: Z analogijo

Imagine a multi-storey car park with two floors. The lower one is occupied down to the last space, the upper one is empty. There is no traffic: on the lower floor nobody can move, on the upper floor there is nobody. This is an **insulator**.

A lift takes one car up. That car can now drive around the upper floor. At the same time a space has been freed below: the neighbouring car moves into it, then the next one follows, and the *empty space* travels in the opposite direction. One lift has made two motions possible: an **electron** and a **hole**. The stronger the lift compared with the height of the floor, the more traffic there is. This is a **pure semiconductor**.

If half the spaces on the lower floor are empty from the start, no lift is needed. This is a **metal**. If you bring a few extra cars to the upper floor from the street, you get **n-type**; if you empty a few spaces below, **p-type**.

Where the analogy fails: cars stay in their places, whereas electrons have wave functions extending across the whole crystal. A “space” in a band is not a place in the crystal, but a state with a certain energy and velocity. For the same reason, the cars in the car park do not explain why a metal resists more when heated.

## Drugače: Uporaba v stroki

**Combustion and emissions.** Analysers for $\mathrm{CO}$, $\mathrm{CO_2}$, $\mathrm{NO}$ and $\mathrm{HCl}$ in chimneys and on engine test benches measure absorption in vibrational bands. Water vapour absorbs nearby, so a narrow-line laser picks out just a single rotational line. The ratio of two lines also gives the temperature of the gas.

**Measuring temperature and strain.** A platinum resistance thermometer uses the increase in the resistance of a metal. A silicon strain gauge measures deformation: this changes the bands and the mobility, so the resistance changes several tens of times more than in a metal gauge under the same strain, but it is also more sensitive to temperature.

**Power electronics.** Converters in electric vehicles use silicon carbide. Because its gap is almost three times larger, it withstands a higher temperature and a stronger electric field than silicon; Example 3 shows why the gap is decisive in the heat.

**Choosing a material.** The strength of the bonds shows in the properties: diamond cuts stone and glass, whereas a strip of lead, with a much weaker bond, can be bent by hand. In metals, strength is also determined by defects in the crystal, so the bond energy alone is not enough to predict it.

## Drugače: Bolj natančno

**Where the bond in $\mathrm{H_2^+}$ comes from.** The explanation “an electron between the nuclei has a lower potential energy” is incomplete. If we allow the orbital to contract (the electron feels an adjustable charge $\zeta$ instead of $1$), the best value is $\zeta = 1.24$ at $R = 106\,\mathrm{pm}$ and the depth is $2.35\,\mathrm{eV}$, closer to the measured $2.79\,\mathrm{eV}$. A large part of the bond arises because the electron's motion between the nuclei is less confined, while at the same time the orbital wraps more tightly around both nuclei.

**The limit of molecular orbitals.** For $\mathrm{H_2}$ the simple picture assumes that in the bonding state each electron is independently at one nucleus or the other. Even at large separations it therefore predicts $\mathrm{H^+}$ and $\mathrm{H^-}$ in half the cases, which is wrong. This is corrected by mixing in the configuration in which both electrons are in the antibonding state.

**A crystal as an infinite chain.** In a ring with $N$ atoms and spacing $d$ the solutions are $c_m \propto \mathrm e^{\mathrm ikmd}$ and the energy is

$$E(k) = E_a + 2\beta\cos kd$$

Near the bottom of the band $E \approx E_a + 2\beta + \lvert\beta\rvert d^2k^2$, as for a free particle with **effective mass** $m^* = \frac{\hbar^2}{2\lvert\beta\rvert d^2}$. Stronger coupling means a wider band and a lighter electron.

**Why half the gap.** In equilibrium $n = N_c\,\mathrm e^{-(E_c - \mu_F)/(k_BT)}$ and $p = N_v\,\mathrm e^{-(\mu_F - E_v)/(k_BT)}$, where $E_c$ and $E_v$ are the band edges and $N_c$ and $N_v$ are proportional to $T^{3/2}$. In the product the chemical potential $\mu_F$ cancels, leaving $np = N_cN_v\,\mathrm e^{-E_g/(k_BT)}$. For $n = p$ we take the square root and obtain the half.

**A donor as a large hydrogen atom.** The fifth electron of phosphorus is bound in a material with relative permittivity $\varepsilon_r \approx 11.7$ and with effective mass $m^* \approx 0.26\,m_e$. The hydrogen formula gives $13.6\,\mathrm{eV} \cdot 0.26/11.7^2 \approx 0.026\,\mathrm{eV}$ and a radius of approximately $2.4\,\mathrm{nm}$. The order of magnitude is right, but the measured value is larger because screening is weaker close to the ion.

**Where the band picture fails.** In some oxides, such as $\mathrm{NiO}$, independent electrons would give a partly filled band, yet the substance is an insulator. There the repulsion between electrons on the same atom is larger than the width of the band.

## Preveri se

? At absolute zero, three of the four substances have a partly filled band or overlapping bands. Which one is the odd one out?
- magnesium
~ Two electrons per atom would fill the 3s band, but it overlaps with the 3p band. Magnesium is a metal.
- aluminium
~ Three outer electrons do not completely fill the bands. Aluminium is a metal.
+ germanium
- sodium
~ One outer electron per atom fills half the 3s band. Sodium is a metal.
> Germanium has a full valence band and an empty conduction band with a gap ($0.66\,\mathrm{eV}$ at room temperature), so it is a semiconductor.

? The graph (made-up data) shows part of the pure rotational spectrum of a diatomic molecule. What is its rotational constant $B$ in $\mathrm{cm^{-1}}$?
:::risba graf
opis: Rotational spectrum with five equally spaced lines at 12, 16, 20, 24 and 28 reciprocal centimetres. The lines have different heights.
x: 8 .. 32 | 4 | 1/cm
y: 0 .. 1,1 | 0,2 | intensity
črta: 12; 0 -> 12; 0,62 | modra debelo
črta: 16; 0 -> 16; 0,8 | modra debelo
črta: 20; 0 -> 20; 0,94 | modra debelo
črta: 24; 0 -> 24; 1 | modra debelo
črta: 28; 0 -> 28; 0,97 | modra debelo
:::
= 2.0 | 0.05
~ 4 | This is the spacing between the lines, which is 2B.
~ 6 | You took the first line drawn to be the transition from J = 0. The figure shows only part of the spectrum; the spacing is what you can rely on.
~ 12 | This is the position of one line, not the rotational constant.
> Neighbouring lines are spaced by $2B = 4\,\mathrm{cm^{-1}}$. The line at $12\,\mathrm{cm^{-1}}$ is the transition $J = 2 \to 3$.

? We heat pure silicon from $20$ to $120\,\mathrm{^\circ C}$ and its resistance drops sharply. What is the main cause?
- Electrons move faster at a higher temperature, so the current is larger.
~ The mobility decreases with heating because collisions are more frequent. That would increase the resistance.
+ Many more electrons cross the gap, so the number of carriers increases by a factor of several hundred.
- The gap disappears and silicon becomes a metal.
~ The gap narrows only slightly, from 1.12 eV to a little less. Silicon remains a semiconductor.
- The crystal expands and the electrons have more room.
~ The expansion is a few ten-thousandths and does not explain a hundredfold change.
> $n_i$ increases by a factor of approximately $440$; the decrease in mobility is much smaller.

? A student is calculating the Fermi energy of magnesium: “(1) The number density of atoms is $\varrho N_A/M$. (2) Magnesium has two outer electrons, so $n$ is twice as large. (3) $k_F = (3\pi^2n)^{1/3}$. (4) Because each state holds one electron of each spin, I divide $E_F$ by $2$ at the end.” Which step is wrong?
- Step (1): the student should have divided by the atomic number.
~ The number density of atoms is the mass per unit volume divided by the mass of an atom. The atomic number plays no role here.
- Step (2): since the 3s band is full, there are no conduction electrons.
~ The 3s and 3p bands overlap, so both electrons take part in conduction.
- Step (3): the exponent must be 2/3.
~ The exponent 2/3 belongs to the energy; the wave vector has 1/3.
+ Step (4): spin is already included in the factor $3\pi^2$.
> Without spin the factor would be $6\pi^2$. The extra division would count spin twice, and in the wrong place at that.

? You are determining a bond length from a rotational spectrum. Put the steps in the correct order.
1. Measure the spacing between neighbouring lines.
2. Divide the spacing by 2 to get $B$.
3. Calculate the moment of inertia from $B$.
4. Divide the moment of inertia by the reduced mass.
5. Take the square root to get the distance between the nuclei.
> $2B \to B \to I = \frac{h}{8\pi^2cB} \to r^2 = \frac{I}{\mu} \to r$.

:::simboli
R | distance between the nuclei | | m
E | energy | | J
\psi_\pm, \psi_+, \psi_- | bonding (+) and antibonding (−) state | \psi_\pm = \frac{\varphi_A \pm \varphi_B}{\sqrt{2(1 \pm S)}} | m^{-3/2}
\varphi_A, \varphi_B | atomic orbitals | | m^{-3/2}
S | overlap integral | S = \int\varphi_A\varphi_B\,\mathrm dV | –
H_{AA}, H_{BB} | average energy in an atomic orbital | | J
H_{AB}, H_{BA} | coupling between the orbitals | | J
\hat H | energy operator | | J
E_\pm, E_+, E_- | energy of the bonding and antibonding states | E_\pm = \frac{H_{AA} \pm H_{AB}}{1 \pm S} | J
p | bond order or hole concentration | | – | the concentration is in $\mathrm{m^{-3}}$
N_{\mathrm v} | number of electrons in bonding states | | –
N_{\mathrm r} | number of electrons in antibonding states | | –
E_J | rotational energy | E_J = hcB\,J(J + 1) | J
J | rotational quantum number | | –
B | rotational constant | B = \frac{h}{8\pi^2cI} | cm^{-1}
B_0, B_1 | rotational constants in two vibrational states | | cm^{-1}
I | moment of inertia | I = \mu r^2 | kg\,m^2
\mu | reduced mass | \mu = \frac{m_1m_2}{m_1 + m_2} | kg
r | distance between the nuclei in the state of the molecule | | m
\nu | frequency | | s^{-1}
\tilde\nu_0 | centre of the vibrational band | | cm^{-1}
E_{\mathrm f} | photon energy | E_{\mathrm f} = hc\tilde\nu_0 | J
E_a | energy of an electron on an atom | | J
\beta | coupling between neighbouring atoms | | J
\beta_1, \beta_2 | couplings in the alternating chain | | J
c | speed of light | | m/s
c_m, c_{m-1}, c_{m+1}, c_0, c_{N+1} | amplitude on an atom | | –
E_j | level of the chain | E_j = E_a + 2\beta\cos\frac{j\pi}{N + 1} | J
N | number of atoms or states | | –
j | index of the level | | –
j_e | electric current density | j_e = ne_0v_d | A/m^2
m | index of the atom | | –
\theta | phase step between atoms | \theta = \frac{j\pi}{N + 1} | –
E_g | energy gap | | J
E_F | Fermi energy | E_F = \frac{\hbar^2}{2m_e}(3\pi^2n)^{2/3} | J
k_F | Fermi wave vector (magnitude) | k_F = (3\pi^2n)^{1/3} | m^{-1}
v_F | speed at the Fermi energy | v_F = \frac{\hbar k_F}{m_e} | m/s
v_d | average drift velocity | | m/s
n | electron concentration | n = \frac{N_e}{V} | m^{-3}
N_e | number of electrons | | –
N_A | Avogadro constant | | mol^{-1}
g | density of states | g(E) = \frac{\mathrm dN}{\mathrm dE} | J^{-1}
f | probability that a state is occupied | | –
V | volume | | m^3
k | magnitude of the wave vector | | m^{-1} | for vibration: the bond force constant in $\mathrm{N/m}$
m_e | electron mass | | kg
M | molar mass | | kg/mol
n_i | carrier concentration in a pure semiconductor | n_i = C\,T^{3/2}\,\mathrm e^{-E_g/(2k_BT)} | m^{-3}
C | constant of the substance | | m^{-3}\,K^{-3/2}
T, T_0 | temperature | | K
k_B | Boltzmann constant | | J/K
\sigma | electrical conductivity | \sigma = e_0(n\mu_n + p\mu_p) | S/m
\varrho | density of the substance | | kg/m^3
\varrho_e | electrical resistivity | \varrho_e = \frac{1}{\sigma} | \Omega\,m
\mu_n, \mu_p | mobility of electrons and holes | | m^2/(V\,s)
N_D | donor concentration | | m^{-3}
e_0 | elementary charge | | C
\varepsilon_0 | permittivity of free space | | A\,s/(V\,m)
h | Planck constant | | J\,s
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
d | spacing between atoms | | m | upright: the differentiation sign
e | base of natural logarithms | | –
:::

<<RACUN
vrednost: 27.2114*(1/2.4928-((1-3.4928*exp(-4.9856))/2.4928+exp(-2.4928)*3.4928)/(1+exp(-2.4928)*(3.4928+2.4928^2/3))) | -1.764
vrednost: 2.4928*52.9177 | 131.9
vrednost: 2/(1+0.460) | 1.370
vrednost: 2.65073+(2321.7/2-66.2/4)/8065.54 | 2.793
vrednost: 36118/8065.54 | 4.478
vrednost: 5.14-3.61 | 1.53
vrednost: 1.44/0.236 | 6.10
vrednost: 1.43996/0.23608-1.53 | 4.57
vrednost: (181.42+107.30+121.30)/96.4853 | 4.250
vrednost: 2*472.68/96.4853 | 9.798
vrednost: (716.68-1.89)/96.4853 | 7.408
vrednost: 337.4/96.4853 | 3.497
vrednost: 51.06/96.4853 | 0.529
vrednost: 99.5/8065.54 | 0.01234
vrednost: 1.23984/0.17 | 7.293
vrednost: 1.23984/0.66 | 1.879
vrednost: 1.23984/1.12 | 1.107
vrednost: 1.23984/1.42 | 0.873
vrednost: 1.23984/5.5 | 0.2254
vrednost: 4*cos(pi/9) | 3.76
vrednost: 6.62607*10^(-34)/(4*pi^2*1.15271*10^11)*10^46 | 1.4560
vrednost: sqrt(1.4560*10^(-46)/(1.13850*10^(-26)))*10^12 | 113.1
vrednost: 8960*6.02214*10^23/0.063546/10^28 | 8.491
vrednost: (3*pi^2*8.4912*10^28)^(1/3)/10^10 | 1.3598
vrednost: (1.05457*10^(-34)*1.35977*10^10)^2/(2*9.10938*10^(-31)*1.60218*10^(-19)) | 7.044
vrednost: 1.05457*10^(-34)*1.35977*10^10/(9.10938*10^(-31))/10^6 | 1.574
vrednost: 10^6/(8.4912*10^28*1.60218*10^(-19))*10^5 | 7.35
vrednost: 1/(1.60218*10^(-19)*10^16*0.185) | 3374
vrednost: 1/(1.60218*10^(-19)*10^21*0.14) | 0.0446
vrednost: 10^5*0.14/0.185/1000 | 75.68
vrednost: (393.15/293.15)^1.5*exp(6498.5*(1/293.15-1/393.15)) | 436
vrednost: exp(6498.5*(1/293.15-1/393.15)) | 281
vrednost: 1/(1/300-(ln(10^5)-1.5*ln(583.06/300))/6498.5) | 583
vrednost: 1/(1/300-ln(10^5)/6498.5) | 640
vrednost: 2143/8065.5 | 0.2657
vrednost: 0.17/(2*8.61733*10^(-5)*300) | 3.29
vrednost: 0.23/(2*8.61733*10^(-5)*77) | 17.33
vrednost: (300/77)^1.5*exp(17.331-3.288)/10^7 | 0.965
vrednost: (2906.30-2843.68)/6 | 10.437
vrednost: (2925.94-2865.16)/6 | 10.130
vrednost: 2906.30-2*10.13 | 2886.04
vrednost: sqrt(6.62607*10^(-34)/(8*pi^2*2.99792*10^8*1043.7*1.62665*10^(-27)))*10^12 | 128.4
vrednost: sqrt(6.62607*10^(-34)/(8*pi^2*2.99792*10^8*1013*1.62665*10^(-27)))*10^12 | 130.3
vrednost: sqrt(208.5/20.88)-0.5 | 2.66
vrednost: 5*exp(-10.44*6/208.5) | 3.70
vrednost: 7*exp(-10.44*12/208.5) | 3.84
vrednost: 3*2699*6.02214*10^23/0.026982/10^29 | 1.807
vrednost: (3*pi^2*1.80717*10^29)^(1/3)/10^10 | 1.749
vrednost: (1.05457*10^(-34)*1.74907*10^10)^2/(2*9.10938*10^(-31)*1.60218*10^(-19)) | 11.66
vrednost: 1.5*0.02585/11.66 | 0.00333
enako: (2/5)/(2/3) | 3/5
vrednost: 13.6*0.26/11.7^2 | 0.0258
vrednost: 11.7/0.26*0.052918 | 2.38
>>
