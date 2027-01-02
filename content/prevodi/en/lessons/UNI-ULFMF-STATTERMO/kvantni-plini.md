---
izvirnik: 31ec32928305
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two independent particles, three states with the same energy. What is the probability that both are in the *same* state? Guess before you read on.

If the particles are distinguishable, there are $3 \cdot 3 = 9$ arrangements and the answer is $\frac{1}{3}$. For two identical $\mathrm{^{87}Rb}$ atoms the answer is $\frac{1}{2}$. For two electrons with the same spin direction it is $0$. There is no force between the particles, and yet some “seek” each other and others “avoid” each other.

The effect is not small. Because of it a white dwarf, a star with the mass of the Sun and the size of the Earth, does not collapse, although there is no longer any nuclear fusion in it. In Example 3 we will calculate what holds it up.

## Razlaga

### Counting that changes everything

In the lesson on spin we met two kinds of identical particles. For **fermions** (half-integer spin: electrons, protons, neutrons, $\mathrm{^3He}$ atoms) at most one can occupy a given single-particle state. **Bosons** (integer spin: photons, $\mathrm{^4He}$ and $\mathrm{^{87}Rb}$ atoms) can be in the same state in any number. Here a single-particle state includes the spin.

Identical particles cannot be numbered. A microstate is therefore completely specified by the *list of occupation numbers*: how many particles are in each state. For two particles and three states:

| particles | microstates | both together |
|---|---|---|
| distinguishable | $9$ | $3/9$ |
| bosons | $6$ | $3/6$ |
| fermions | $3$ | $0$ |

*Preizkus:* two bosons and two states? The occupation numbers are $(2, 0)$, $(1, 1)$ and $(0, 2)$, so there are $3$ microstates.

### When the counting becomes noticeable

If there are far more states than particles, two particles almost never meet and the difference disappears. The number of accessible states is approximately $V/\lambda^3$, where $\lambda = h/\sqrt{2\pi mk_BT}$ is the thermal wavelength from the previous lesson. The deciding quantity is therefore $n\lambda^3$, where $n = N/V$ is the number density:

| gas | $n\lambda^3$ |
|---|---|
| argon, $298\,\mathrm K$, $1\,\mathrm{bar}$ | $10^{-7}$ |
| liquid $\mathrm{^4He}$, $2.18\,\mathrm K$ | $4.5$ |
| electrons in copper, $300\,\mathrm K$ | $6.8 \cdot 10^3$ |

A gas for which $n\lambda^3$ is not small compared with $1$ is **degenerate** (the word has nothing to do with the degeneracy of a level here). The electrons in a metal are therefore degenerate even at room temperature, because they have a small mass and a high density.

### One state as the system

A microstate is now a list of occupation numbers, not a list of particles. The sum $Z$ therefore does not factorise over particles, but we can factorise it over *states*. Let us take one single-particle state with energy $\varepsilon$ as the system; everything else is the reservoir. They exchange energy *and particles*.

When the reservoir gives up $N$ particles and energy $E$, the number of its microstates is multiplied by $\mathrm e^{-(E - \mu N)/(k_BT)}$. This follows from expanding the entropy, where we have used $\left(\frac{\partial S}{\partial N}\right)_{E, V} = -\frac{\mu}{T}$. The weight of a microstate is therefore $\mathrm e^{-\beta(E - \mu N)}$, and the sum of the weights is called the **grand partition function** $Z_{\mathrm v}$. In our system $E = N\varepsilon$.

**Theorem.** In equilibrium at temperature $T$ and chemical potential $\mu$, the average number of independent identical particles in one state with energy $\varepsilon$ is

$$\bar n = \frac{1}{\mathrm e^{(\varepsilon - \mu)/(k_BT)} \pm 1}$$

The sign $+$ applies to fermions (the **Fermi-Dirac distribution**), $-$ to bosons (the **Bose-Einstein distribution**). For bosons $\mu$ must lie below the energy of the lowest state.

**Derivation.** Let $q = \mathrm e^{-\beta(\varepsilon - \mu)}$. Fermions have $N = 0$ or $1$:

$$Z_{\mathrm v} = 1 + q, \qquad \bar n = \frac{q}{1 + q}$$

For bosons $N = 0, 1, 2, \dots$ The geometric series converges only for $q < 1$, that is, $\mu < \varepsilon$:

$$Z_{\mathrm v} = \frac{1}{1 - q}, \qquad \bar n = q\,\frac{\mathrm d\ln Z_{\mathrm v}}{\mathrm dq} = \frac{q}{1 - q}$$

We divide the numerator and the denominator by $q$. $\blacksquare$

When $\mathrm e^{(\varepsilon - \mu)/(k_BT)} \gg 1$, the one in the denominator is negligible and both distributions go over into the Boltzmann form $\bar n \approx \mathrm e^{-(\varepsilon - \mu)/(k_BT)}$.

:::risba graf
opis: The average occupation of a state as a function of energy, measured from the chemical potential in units of kT. The Fermi-Dirac curve falls from 1 towards 0 and has the value 0.5 at the chemical potential. The Bose-Einstein curve is defined only to the right of the chemical potential and grows without limit as it is approached. The Boltzmann curve, dashed, lies between them. At 3 kT all three almost merge.
x: -4 .. 4 | 1 | (ε − μ)/kT
y: 0 .. 3 | 0,5 | occupation
f: 1/(exp(x)+1) | modra debelo
f: 1/(exp(x)-1) | oranžna debelo | 0,29 .. 4
f: exp(-x) | siva črtkano | -1,09 .. 4
napis: -2,6; 1,15 | fermions | sredina
napis: 1,5; 2,3 | bosons | sredina
napis: -2,3; 2,3 | Boltzmann | sredina
podnapis: Three distributions; the difference is at low energies
:::

*Preizkus:* a fermion state with $\varepsilon = \mu$? $\bar n = \frac{1}{1 + 1} = \frac{1}{2}$ at every $T > 0$.

:::premisli
For the Fermi-Dirac distribution the occupation of a state is everywhere lower than for the Boltzmann distribution with the same chemical potential; for the Bose-Einstein distribution it is higher. How does this follow from which numbers of particles are allowed in a state?
---
The Boltzmann value is the weight $q$ of the state with one particle, relative to the empty state. For fermions we forbid $2, 3, \dots$ particles, whereas for bosons we allow them with the full weight $q^2, q^3, \dots$ So for fermions $q$ is divided by $1 + q$, and for bosons by $1 - q$. When $q$ is small, multiple occupation is rare in any case and the difference disappears.
:::

### The chemical potential fixes the number of particles

$\mu$ is not arbitrary: in a closed container it is fixed by the requirement that the sum of the occupation numbers equals $N$. For a large container the sum is replaced by an integral with the **density of states** $g(\varepsilon)$. Each volume $h^3$ of phase space holds $2s + 1$ states ($s$ is the spin), so for particles with $\varepsilon = \frac{p^2}{2m}$

$$g(\varepsilon) = (2s + 1)\,\frac{V}{4\pi^2}\left(\frac{2m}{\hbar^2}\right)^{3/2}\sqrt\varepsilon$$

$$N = \int_0^\infty g(\varepsilon)\,\bar n(\varepsilon)\,\mathrm d\varepsilon$$

We derived the density of states for electrons ($s = \frac{1}{2}$) in the lesson on molecules and solids.

### The Fermi gas: pressure without heat

As $T \to 0$, the Fermi-Dirac distribution becomes a step. All states up to the **Fermi energy** $\varepsilon_F = \mu(T = 0)$ are full, and the higher ones are empty. For electrons, as we already know,

$$\varepsilon_F = \frac{\hbar^2}{2m}\left(3\pi^2n\right)^{2/3}$$

We obtain the energy from the same integral, only with an additional factor $\varepsilon$. Since $g \propto \sqrt\varepsilon$, the average is $\int\varepsilon^{3/2}\mathrm d\varepsilon \big/ \int\varepsilon^{1/2}\mathrm d\varepsilon = \frac{3}{5}\varepsilon_F$:

$$U = \frac{3}{5}N\varepsilon_F$$

$$p = -\frac{\partial U}{\partial V} = \frac{2}{5}n\varepsilon_F$$

The second line follows from $\varepsilon_F \propto V^{-2/3}$. This is the **degeneracy pressure**. It remains even at absolute zero, because the Pauli principle does not allow all the particles to occupy the lowest states.

The measure of “cold” is the **Fermi temperature** $T_F = \varepsilon_F/k_B$. In copper it is approximately $8 \cdot 10^4\,\mathrm K$, so even at its melting point the metal is almost at absolute zero.

**Heat capacity.** Classically, every conduction electron would contribute $\frac{3}{2}k_B$. In reality, heat is taken up only by those within about $k_BT$ of $\varepsilon_F$; those lying deeper have no empty states above them. The fraction of the former is of the order of $T/T_F$, each gains approximately $k_BT$, and so $U - U_0 \sim Nk_BT^2/T_F$. The exact calculation (“In more detail”) for $T \ll T_F$ gives

$$C_V = \frac{\pi^2}{2}\,Nk_B\,\frac{T}{T_F}$$

### The Bose gas: when the excited states run out

Let the bosons have spin $0$ and lowest energy $0$, so $\mu < 0$. First let us count the particles in excited states. With $\zeta = \mathrm e^{\mu/(k_BT)} < 1$ we expand the distribution in a geometric series:

$$\bar n = \sum_{j=1}^\infty\zeta^j\,\mathrm e^{-j\varepsilon/(k_BT)}$$

Each term is a Boltzmann factor at temperature $T/j$. We already know the integral of such a factor: it is $V/\lambda^3$, and at temperature $T/j$ therefore $V/(\lambda^3j^{3/2})$. The number of particles in excited states is thus

$$N_{\mathrm{exc}} = \frac{V}{\lambda^3}\sum_{j=1}^\infty\frac{\zeta^j}{j^{3/2}} \le 2.612\,\frac{V}{\lambda^3}$$

The largest value is reached as $\zeta \to 1$, since $\sum j^{-3/2} \approx 2.612$. The excited states can therefore take only a *limited* number of particles. Where do the others go?

**Theorem (Bose-Einstein condensation).** Let there be $N$ independent bosons with spin $0$ and mass $m$ in a large container of volume $V$ without an external field. Below the temperature

$$T_c = \frac{2\pi\hbar^2}{mk_B}\left(\frac{n}{2.612}\right)^{2/3}$$

there is a macroscopic number of particles in the ground state:

$$\frac{N_0}{N} = 1 - \left(\frac{T}{T_c}\right)^{3/2}$$

**Proof.** $T_c$ is the temperature at which $2.612\,V/\lambda^3 = N$, that is, $n\lambda^3 = 2.612$. Below it the limit for the excited states is $N(T/T_c)^{3/2}$, because $\lambda^{-3} \propto T^{3/2}$. The rest can only be in the ground state. The integral leaves this state out, because $g(0) = 0$. An individual excited state with energy $\varepsilon$ holds at most $k_BT/\varepsilon$ particles. For the lowest ones $\varepsilon \propto V^{-2/3}$, so this number grows only as $V^{2/3}$ and in a large container is negligible compared with $N \propto V$. The integral therefore describes the excited states correctly. For the ground state to take $N_0$ particles, it is enough that $\mu \approx -k_BT/N_0$, which is practically zero, and so $\zeta \approx 1$. $\blacksquare$

:::risba graf
opis: The fraction of bosons in the ground state as a function of temperature divided by the critical temperature. At temperature 0 the fraction is 1, at half the critical temperature 0.65, and at and above the critical temperature 0.
x: 0 .. 1,4 | 0,2 | T/T_c
y: 0 .. 1,1 | 0,2 | N₀/N
f: 1-x^1,5 | modra debelo | 0 .. 1
črta: 1; 0 -> 1,4; 0 | modra debelo
točka: 0,5; 0,646 | (0,5; 0,65) | desno
podnapis: Condensate fraction in an ideal gas in a container
:::

In a large container condensation begins when $k_BT$ is still much larger than the spacing to the first excited state, and it does so without attractive forces.

:::premisli
Liquid helium $\mathrm{^4He}$ becomes superfluid at $2.18\,\mathrm K$. The $\mathrm{^3He}$ atoms are lighter and at the same temperature have an even longer thermal wavelength, yet this liquid is not superfluid at $2\,\mathrm K$. Why?
---
The $\mathrm{^4He}$ atom has an even number of particles with spin $\frac{1}{2}$ (two protons, two neutrons, two electrons) and is a boson. $\mathrm{^3He}$ has five of them and is a fermion: there can be only one atom in any one state, so such a gas cannot condense. The liquid becomes superfluid only at a few thousandths of a kelvin, when the atoms bind into pairs that behave somewhat like bosons.
:::

### A ladder with 57 particles

The theorem holds for a very large gas. In the sketch there are only $57$ particles, so we can draw every one. They are in a cube with edge $L$, and the wave matches on opposite walls. The states have energies $\varepsilon_1(n_x^2 + n_y^2 + n_z^2)$ with integers $n_x$, $n_y$, $n_z$, where $\varepsilon_1 = \frac{h^2}{2mL^2}$. There is one state on the lowest rung, and on the next ones there are $6$, $12$, $8$, $6$ and $24$. For $T_c$ we take the value from the theorem, that is, for a very large gas with the same density.

Before you run each task, predict the result:

- Cool the bosons to half of $T_c$. How many will be in the lowest state? Compare with the equation in the theorem.
- Cool fermions with the same spin almost to absolute zero. Up to which rung do they reach?
- Compress the bosons at constant temperature. What happens to $T_c$?

:::skica lestvica-delcev/lestvica
opis: Interactive sketch. A ladder of states in a cube with 57 particles; the student chooses bosons or fermions, predicts the arrangement and cools or compresses them. At half the critical temperature there are on average 47.7 of the 57 bosons in the lowest state, which is 84%; a very large gas would have 65% of them there. With 57 particles the fraction grows gradually and is already 43% at the critical temperature, whereas in a very large gas the growth starts abruptly. At absolute zero the fermions fill all states up to an energy of 5 units, and the energy per particle is 3.47 units. During compression the rungs move apart and the point travels along the same curve as during cooling.
:::

### Photons: bosons without a fixed number

The walls of a cavity absorb and emit photons, so their number is not prescribed. Equilibrium chooses it so that the free energy is lowest: $\mu = \frac{\partial F}{\partial N} = 0$. The average energy of a mode with angular frequency $\omega$ is then $\hbar\omega\,\bar n$, without the zero-point energy:

$$\langle E\rangle = \frac{\hbar\omega}{\mathrm e^{\hbar\omega/(k_BT)} - 1}$$

This is the core of Planck's law from the lesson on radiation. When the cavity is cooled, these photons do not condense: there are simply fewer of them. With energy $\varepsilon = pc$ and two polarisations, the same series as before gives

$$n_\gamma = \frac{1}{\pi^2}\left(\frac{k_BT}{\hbar c}\right)^3\int_0^\infty\frac{x^2\,\mathrm dx}{\mathrm e^x - 1}$$

The integral is $\sum_j 2/j^3 \approx 2.404$.

## Rešeni primeri

The examples use $k_B = 1.380649 \cdot 10^{-23}\,\mathrm{J/K} = 8.61733 \cdot 10^{-5}\,\mathrm{eV/K}$, $\hbar = 1.054572 \cdot 10^{-34}\,\mathrm{J\,s}$, $m_e = 9.10938 \cdot 10^{-31}\,\mathrm{kg}$, $\mathrm u = 1.66054 \cdot 10^{-27}\,\mathrm{kg}$ and $c = 2.99792 \cdot 10^8\,\mathrm{m/s}$.

### Example 1 (easier): how sharp the Fermi edge is

What is the occupation of a state $0.10\,\mathrm{eV}$ above the chemical potential of the electrons in copper at $300\,\mathrm K$? Over how wide a band of energies does the occupation fall from $0.9$ to $0.1$, and what fraction of $\varepsilon_F = 7.04\,\mathrm{eV}$ is this?

**Podatki:** $\varepsilon - \mu = 0.10\,\mathrm{eV}$, $T = 300\,\mathrm K$, $\varepsilon_F = 7.04\,\mathrm{eV}$
**Iščemo:** $\bar n$, the width of the band

:::formula
$\bar n = \dfrac{1}{\mathrm e^{(\varepsilon - \mu)/(k_BT)} + 1}$
:::

**Rešitev:**

1. $k_BT = 8.61733 \cdot 10^{-5} \cdot 300 \approx 0.025852$ (in $\mathrm{eV}$).
2. $\bar n = \dfrac{1}{\mathrm e^{0.10/0.025852} + 1} = \dfrac{1}{\mathrm e^{3.868} + 1} \approx 0.0205$.
3. From $\bar n = 0.1$ it follows that $\mathrm e^{(\varepsilon - \mu)/(k_BT)} = 9$, and from $\bar n = 0.9$ we get $\frac{1}{9}$. The width is $2k_BT\ln 9 = 2 \cdot 0.025852 \cdot 2.1972 \approx 0.1136$ (in $\mathrm{eV}$).
4. Answer: the occupation is $2\,\%$ and the transition is $0.11\,\mathrm{eV}$ wide, which is $1.6\,\%$ of the Fermi energy. Almost all the electrons are unaffected by heating.

### Example 2: is liquid helium a condensate?

At the transition to the superfluid state at $2.177\,\mathrm K$, liquid $\mathrm{^4He}$ has a density of $146.0\,\mathrm{kg/m^3}$. Calculate $T_c$ for an ideal Bose gas with the same density and the condensate fraction in it at $2.00\,\mathrm K$.

**Podatki:** $\varrho = 146.0\,\mathrm{kg/m^3}$, $m = 4.0026\,\mathrm u$, $T = 2.00\,\mathrm K$
**Iščemo:** $T_c$, $N_0/N$

:::formula
$T_c = \dfrac{2\pi\hbar^2}{mk_B}\left(\dfrac{n}{2.612}\right)^{2/3}$, $\quad \dfrac{N_0}{N} = 1 - \left(\dfrac{T}{T_c}\right)^{3/2}$
:::

**Rešitev:**

1. $m = 4.0026 \cdot 1.66054 \cdot 10^{-27} \approx 6.6465 \cdot 10^{-27}$ (in $\mathrm{kg}$), $n = \dfrac{146.0}{6.6465 \cdot 10^{-27}} \approx 2.1966 \cdot 10^{28}$ (in $\mathrm{m^{-3}}$).
2. $\left(\dfrac{2.1966 \cdot 10^{28}}{2.612}\right)^{2/3} \approx 4.136 \cdot 10^{18}$ (in $\mathrm{m^{-2}}$).
3. The first factor: $2\pi\hbar^2 \approx 6.9877 \cdot 10^{-68}$ and $mk_B \approx 9.1765 \cdot 10^{-50}$ (in SI units), so
   $$T_c = \frac{6.9877 \cdot 10^{-68}}{9.1765 \cdot 10^{-50}} \cdot 4.136 \cdot 10^{18} \approx 3.15\,\mathrm{K}$$
4. $\dfrac{N_0}{N} = 1 - \left(\dfrac{2.00}{3.15}\right)^{3/2} \approx 0.49$.
5. Answer: $T_c \approx 3.15\,\mathrm K$, fraction $49\,\%$. The measured transition is at $2.18\,\mathrm K$: the order of magnitude is right, but we cannot expect exact agreement. The atoms in the liquid touch and strongly affect one another, whereas the model neglects forces.

### Example 3 (exam level): what holds up a white dwarf

A model of a white dwarf has the mass of the Sun, $1.989 \cdot 10^{30}\,\mathrm{kg}$, and the radius of the Earth, $6.378 \cdot 10^6\,\mathrm m$. We calculate with the average density. The matter is fully ionised, there are two nucleons per electron, and the temperature in the interior is $10^7\,\mathrm K$. (a) Calculate $n$ and $\varepsilon_F$. (b) Is the electron gas degenerate? (c) Estimate the degeneracy pressure and compare it with the pressure of the $\mathrm{^4He}$ nuclei. (d) Check whether we may use the non-relativistic expression.

**Podatki:** $M = 1.989 \cdot 10^{30}\,\mathrm{kg}$, $r = 6.378 \cdot 10^6\,\mathrm m$, $T = 10^7\,\mathrm K$, $2\,\mathrm u$ per electron
**Iščemo:** $n$, $\varepsilon_F$, $p$, the ratio $p_F/(m_ec)$

:::formula
$n = \dfrac{\varrho}{2\,\mathrm u}$, $\quad p_F = \hbar(3\pi^2n)^{1/3}$, $\quad \varepsilon_F = \dfrac{p_F^2}{2m_e}$, $\quad p = \dfrac{2}{5}n\varepsilon_F$
:::

**Rešitev:**

1. (a) $V = \dfrac{4\pi}{3} \cdot (6.378 \cdot 10^6)^3 \approx 1.0868 \cdot 10^{21}$ (in $\mathrm{m^3}$), $\varrho = \dfrac{1.989 \cdot 10^{30}}{1.0868 \cdot 10^{21}} \approx 1.830 \cdot 10^9$ (in $\mathrm{kg/m^3}$).
2. $n = \dfrac{1.830 \cdot 10^9}{2 \cdot 1.66054 \cdot 10^{-27}} \approx 5.51 \cdot 10^{35}$ (in $\mathrm{m^{-3}}$).
3. $p_F = 1.054572 \cdot 10^{-34} \cdot (3\pi^2 \cdot 5.51 \cdot 10^{35})^{1/3} \approx 2.675 \cdot 10^{-22}$ (in $\mathrm{kg\,m/s}$).
4. $\varepsilon_F = \dfrac{(2.675 \cdot 10^{-22})^2}{2 \cdot 9.10938 \cdot 10^{-31}} \approx 3.93 \cdot 10^{-14}$ (in $\mathrm J$), so approximately $245\,\mathrm{keV}$.
5. (b) $k_BT \approx 0.86\,\mathrm{keV}$, almost three hundred times less. The gas is strongly degenerate: at ten million kelvins it is “cold”.
6. (c) Electrons: $p = \frac{2}{5} \cdot 5.51 \cdot 10^{35} \cdot 3.93 \cdot 10^{-14} \approx 8.7 \cdot 10^{21}$ (in $\mathrm{Pa}$). There are half as many $\mathrm{^4He}$ nuclei as electrons, and their classical pressure is $\dfrac{n}{2}k_BT \approx 3.8 \cdot 10^{19}\,\mathrm{Pa}$, less than one hundredth of that.
7. (d) $m_ec \approx 2.731 \cdot 10^{-22}\,\mathrm{kg\,m/s}$, so $\dfrac{p_F}{m_ec} = \dfrac{2.675}{2.731} \approx 0.98$. The electrons are already relativistic. The correct kinetic energy at the edge is $\sqrt{p_F^2c^2 + m_e^2c^4} - m_ec^2 \approx 204\,\mathrm{keV}$; our value is too large by one fifth. We have also overestimated the pressure, by almost a third. The nuclei are much heavier and remain non-relativistic.
8. Answer: the star is held up by the pressure of the electrons, which is determined by the density and not by the temperature. A white dwarf can therefore cool without collapsing. The non-relativistic calculation gives the right order of magnitude but is not good enough for an accurate model.

### Example 4: your turn – the photons of the cosmic microwave background

The cosmic microwave background has a black-body spectrum at $2.73\,\mathrm K$. How many of its photons are there in a cubic centimetre?

**Podatki:** $T = 2.73\,\mathrm K$, $\mu = 0$
**Iščemo:** $n_\gamma$

:::formula
$n_\gamma = \dfrac{2.404}{\pi^2}\left(\dfrac{k_BT}{\hbar c}\right)^3$
:::

**Rešitev:**

1. $k_BT \approx 3.7692 \cdot 10^{-23}\,\mathrm J$ and $\hbar c \approx 3.1615 \cdot 10^{-26}\,\mathrm{J\,m}$, so $\dfrac{k_BT}{\hbar c} = \dfrac{3.7692 \cdot 10^{-23}}{3.1615 \cdot 10^{-26}} \approx 1192$ (in $\mathrm{m^{-1}}$).
2. Continue on your own: the cube, the factor and the conversion to $\mathrm{cm^{-3}}$.

:::premisli
The cosmic microwave background at $2.73\,\mathrm K$ has $\frac{k_BT}{\hbar c} \approx 1192\,\mathrm{m^{-1}}$. How many photons are there in a cubic centimetre? How many would there be at twice the temperature?
---
$n_\gamma = \frac{2.404}{\pi^2} \cdot 1192^3 \approx 4.13 \cdot 10^8\,\mathrm{m^{-3}}$, so approximately $413$ in a cubic centimetre. The number grows as $T^3$, so there would be eight times as many, approximately $3300$.
:::

## Pogoste napake

- **“The Fermi-Dirac distribution tells us how many electrons have energy $\varepsilon$.”** It tells us the occupation of *one state*. You get the number of particles only after multiplying by the density of states.
- **“Fermions repel one another because of the pressure.”** In the model there is no force between them. The pressure is a consequence of their having to occupy states with large momentum.
- **$\varepsilon_F \propto n$.** In three dimensions, for non-relativistic particles, the relation is $n^{2/3}$; at eight times the density $\varepsilon_F$ is four times as large.
- **The condensate as a droplet.** In Bose-Einstein condensation in a container without a field, the particles do not gather in one place. They gather in the same state, that is, at the same momentum.
- **$\mu = 0$ for all bosons.** This holds for photons in a cavity. For atoms the number is fixed, $\mu$ is negative and comes practically to zero only below $T_c$.

## Povzetek

- **Average occupation** of one state, $+$ fermions, $-$ bosons:

$$\bar n = \frac{1}{\mathrm e^{(\varepsilon - \mu)/(k_BT)} \pm 1}$$

- **Classical limit:** for $n\lambda^3 \ll 1$ both go over into the Boltzmann distribution.
- **The chemical potential** is fixed by the condition that the sum of the occupation numbers equals $N$.
- **The Fermi gas** has energy and pressure even at $T = 0$:

$$p = \frac{2}{5}n\varepsilon_F$$

- **The heat capacity** of a cold Fermi gas increases linearly:

$$C_V = \frac{\pi^2}{2}Nk_B\frac{T}{T_F}$$

- **Bose-Einstein condensation** sets in at $n\lambda^3 = 2.612$; below $T_c$

$$\frac{N_0}{N} = 1 - \left(\frac{T}{T_c}\right)^{3/2}$$

- **Photons** in a cavity have $\mu = 0$, so their number grows as $T^3$.

## Za izpit

You should be able to state:

- the derivation of both distributions from the grand partition function of one state, and the condition on $\mu$ for bosons;
- the condition for the classical limit and the meaning of $n\lambda^3$;
- the derivation of $U = \frac{3}{5}N\varepsilon_F$ and $p = \frac{2}{5}n\varepsilon_F$;
- why $C_V$ of the electrons is proportional to $T$ and much smaller than the classical value;
- the derivation of $T_c$ and of the condensate fraction, with the assumptions;
- why $\mu = 0$ for photons.

### Task 1

Potassium has a density of $862\,\mathrm{kg/m^3}$, a molar mass of $39.098\,\mathrm{g/mol}$ and one conduction electron per atom. (a) Calculate $\varepsilon_F$ and $T_F$. (b) Predict the coefficient $\gamma$ in the molar heat capacity of the electrons $C = \gamma T$ and compare it with the measured $1.97\,\mathrm{mJ/(mol\,K^2)}$. (c) What fraction of the classical value $\frac{3}{2}R$ do the electrons contribute at $300\,\mathrm K$? $R = 8.31446\,\mathrm{J/(mol\,K)}$, $N_A = 6.02214 \cdot 10^{23}\,\mathrm{mol^{-1}}$.

**Rešitev:**

1. (a) $n = \dfrac{862 \cdot 6.02214 \cdot 10^{23}}{0.039098} \approx 1.3277 \cdot 10^{28}$ (in $\mathrm{m^{-3}}$).
2. $k_F = (3\pi^2 \cdot 1.3277 \cdot 10^{28})^{1/3} \approx 7.325 \cdot 10^9$ (in $\mathrm{m^{-1}}$), $\hbar k_F \approx 7.725 \cdot 10^{-25}\,\mathrm{kg\,m/s}$ and $\varepsilon_F = \dfrac{(7.725 \cdot 10^{-25})^2}{2 \cdot 9.10938 \cdot 10^{-31}} \approx 3.275 \cdot 10^{-19}$ (in $\mathrm J$).
3. This is $2.04\,\mathrm{eV}$, $T_F = \dfrac{3.275 \cdot 10^{-19}}{1.380649 \cdot 10^{-23}} \approx 2.37 \cdot 10^4$ (in $\mathrm K$).
4. (b) $\gamma = \dfrac{\pi^2R}{2T_F} = \dfrac{\pi^2 \cdot 8.31446}{2 \cdot 2.37 \cdot 10^4} \approx 1.73 \cdot 10^{-3}$ (in $\mathrm{J/(mol\,K^2)}$). The measured value is approximately $14\,\%$ larger: the electrons in a crystal are not completely free.
5. (c) $C = 1.73 \cdot 10^{-3} \cdot 300 \approx 0.52$ (in $\mathrm{J/(mol\,K)}$), whereas classically it is $12.47\,\mathrm{J/(mol\,K)}$. The ratio is $4.2\,\%$.
6. Answer: $\varepsilon_F = 2.04\,\mathrm{eV}$, $T_F = 2.37 \cdot 10^4\,\mathrm K$, $\gamma = 1.73\,\mathrm{mJ/(mol\,K^2)}$, fraction $4.2\,\%$. That is why at room temperature we hardly notice the contribution of the electrons to the heat capacity of a metal.

### Task 2

Particles of mass $m$ move freely in a plane of area $A$. (a) Show that the density of states for spin $\frac{1}{2}$ is constant. (b) Derive the exact $\mu(T)$ for fermions with $n_2$ particles per unit area. (c) Calculate $\varepsilon_F$ and $\mu$ at $300\,\mathrm K$ for $m = 0.070\,m_e$ and $n_2 = 3.0 \cdot 10^{15}\,\mathrm{m^{-2}}$ (made-up data for a layer in a transistor). (d) Show that bosons with spin $0$ do not condense in such a plane at $T > 0$.

**Rešitev:**

1. (a) The number of states with momentum up to $p$ is $2 \cdot \frac{A\pi p^2}{h^2}$. Since $p^2 = 2m\varepsilon$, this is $\frac{Am\varepsilon}{\pi\hbar^2}$, and its derivative with respect to $\varepsilon$ is $g = \frac{Am}{\pi\hbar^2}$.
2. (b) At $T = 0$ we have $n_2 = \frac{m\varepsilon_F}{\pi\hbar^2}$. At $T > 0$ we have $\int_0^\infty\frac{\mathrm d\varepsilon}{\mathrm e^{\beta(\varepsilon - \mu)} + 1} = k_BT\ln\left(1 + \mathrm e^{\mu/(k_BT)}\right)$. We equate the two:
   $$\mu = k_BT\ln\left(\mathrm e^{\varepsilon_F/(k_BT)} - 1\right)$$
3. (c) $m \approx 6.377 \cdot 10^{-32}\,\mathrm{kg}$ and $\pi\hbar^2 \approx 3.4938 \cdot 10^{-68}\,\mathrm{J^2\,s^2}$, so $\varepsilon_F = \dfrac{3.4938 \cdot 10^{-68} \cdot 3.0 \cdot 10^{15}}{6.377 \cdot 10^{-32}} \approx 1.644 \cdot 10^{-21}$ (in $\mathrm J$), that is, $10.26\,\mathrm{meV}$.
4. $k_BT = 25.85\,\mathrm{meV}$, the ratio is $\dfrac{10.26}{25.85} \approx 0.3969$ and $\mu = 25.85 \cdot \ln(\mathrm e^{0.3969} - 1) \approx -18.6$ (in $\mathrm{meV}$).
5. (d) For bosons $g$ is half as large. The number in excited states is proportional to $-\ln\left(1 - \mathrm e^{\mu/(k_BT)}\right)$, and the factor in front of the logarithm is $\frac{A}{\lambda^2}$. As $\mu \to 0$, it grows without limit. At a constant number per unit area it follows that $1 - \mathrm e^{\mu/(k_BT)} = \mathrm e^{-n_2\lambda^2}$. The ground state therefore holds $\mathrm e^{n_2\lambda^2} - 1$ particles. This number does not depend on $A$, so in a large plane the fraction tends to zero.
6. Answer: $\varepsilon_F = 10.3\,\mathrm{meV}$, $\mu(300\,\mathrm K) = -18.6\,\mathrm{meV}$. The negative $\mu$ tells us that at room temperature the gas is already close to classical; at a few kelvins $\mu \approx \varepsilon_F$.

### Task 3

a) Derive the average occupation for fermions and bosons. b) Show that for a dilute gas with spin $0$, $\mathrm e^{\mu/(k_BT)} \approx n\lambda^3$. c) Explain whether the following is true: “At a sufficiently low temperature, in every gas all the particles go into the lowest single-particle state.”

**Rešitev:**

1. a) The weight of the occupation number $N$ is $q^N$, $q = \mathrm e^{-\beta(\varepsilon - \mu)}$. Fermions: $\bar n = \frac{0 \cdot 1 + 1 \cdot q}{1 + q}$. Bosons: $Z_{\mathrm v} = \sum q^N = \frac{1}{1 - q}$ for $q < 1$, $\bar n = \frac{\sum Nq^N}{Z_{\mathrm v}} = \frac{q/(1 - q)^2}{1/(1 - q)} = \frac{q}{1 - q}$. We divide by $q$ and obtain $\frac{1}{q^{-1} \pm 1}$.
2. b) For a dilute gas $\bar n \approx \mathrm e^{\mu/(k_BT)}\,\mathrm e^{-\varepsilon/(k_BT)}$. The sum over states gives $N \approx \mathrm e^{\mu/(k_BT)}\,\frac{V}{\lambda^3}$, from which the statement follows. The approximation is justified if $n\lambda^3 \ll 1$; then $\mu < 0$.
3. c) Not true. There is at most one fermion in each state, so as $T \to 0$ they occupy the $N$ lowest states up to $\varepsilon_F$. For photons the number falls towards zero on cooling. The statement is true for an ideal gas of bosons with a fixed number and a single lowest state, as $T \to 0$.

## Drugače: Na sliki

Six particles and a ladder of equally spaced states, with the lowest total energy. On the left are bosons, on the right fermions with the same spin:

:::risba skica
opis: Two ladders with states at energies from 0 to 6 units. On the left all six bosons are in the lowest state with energy 0. On the right there is one fermion in each state from 0 to 5, and state 6 is empty. The dashed Fermi edge lies between states 5 and 6.
območje: -0,8; -1,3 .. 8,4; 6,7
enota: 33
črta: 0; 0 -> 3,2; 0 | siva
črta: 0; 1 -> 3,2; 1 | siva
črta: 0; 2 -> 3,2; 2 | siva
črta: 0; 3 -> 3,2; 3 | siva
črta: 0; 4 -> 3,2; 4 | siva
črta: 0; 5 -> 3,2; 5 | siva
črta: 0; 6 -> 3,2; 6 | siva
črta: 4,6; 0 -> 7,8; 0 | siva
črta: 4,6; 1 -> 7,8; 1 | siva
črta: 4,6; 2 -> 7,8; 2 | siva
črta: 4,6; 3 -> 7,8; 3 | siva
črta: 4,6; 4 -> 7,8; 4 | siva
črta: 4,6; 5 -> 7,8; 5 | siva
črta: 4,6; 6 -> 7,8; 6 | siva
krog: 0,35; 0 | 0,2 | oranžna polno
krog: 0,85; 0 | 0,2 | oranžna polno
krog: 1,35; 0 | 0,2 | oranžna polno
krog: 1,85; 0 | 0,2 | oranžna polno
krog: 2,35; 0 | 0,2 | oranžna polno
krog: 2,85; 0 | 0,2 | oranžna polno
krog: 6,2; 0 | 0,2 | modra polno
krog: 6,2; 1 | 0,2 | modra polno
krog: 6,2; 2 | 0,2 | modra polno
krog: 6,2; 3 | 0,2 | modra polno
krog: 6,2; 4 | 0,2 | modra polno
krog: 6,2; 5 | 0,2 | modra polno
črta: 4,4; 5,5 -> 8; 5,5 | modra črtkano
napis: 1,6; -0,9 | bosons | sredina
napis: 6,2; -0,9 | fermions | sredina
podnapis: Ground state: energy 0 on the left, 15 on the right
:::

The bosons have a total energy of $0$. The fermions have $0 + 1 + 2 + 3 + 4 + 5 = 15$ units, although there is neither heat nor force. When you compress the container, the rungs move apart and the energy grows: this is degeneracy pressure. Now add a little heat to the ladder on the right, less than two units. Only the particles near the top can move; all the others have an occupied rung above them.

## Drugače: Bolj natančno

**The Sommerfeld expansion.** Let $T \ll T_F$ and let $\phi(\varepsilon)$ be smooth near $\mu$. The derivative $-\bar n'(\varepsilon)$ is a narrow symmetric peak with area $1$ and mean $\langle(\varepsilon - \mu)^2\rangle = \frac{\pi^2}{3}(k_BT)^2$. Integration by parts therefore gives

$$\int_0^\infty\phi\,\bar n\,\mathrm d\varepsilon \approx \int_0^\mu\phi\,\mathrm d\varepsilon + \frac{\pi^2}{6}(k_BT)^2\phi'(\mu)$$

With $\phi = g$ and constant $N$ we obtain $\mu \approx \varepsilon_F\left[1 - \frac{\pi^2}{12}\left(\frac{T}{T_F}\right)^2\right]$. With $\phi = \varepsilon g$ and this shift, what remains is $U - U_0 = \frac{\pi^2}{6}(k_BT)^2g(\varepsilon_F)$. Since $g(\varepsilon_F) = \frac{3N}{2\varepsilon_F}$, we have $C_V = \frac{\pi^2}{2}Nk_B\frac{T}{T_F}$.

**Energy and pressure of the condensate.** With the same series as for $N_{\mathrm{exc}}$ we obtain below $T_c$ the energy $U = \frac{3}{2}k_BT\,\frac{V}{\lambda^3}\sum j^{-5/2}$, where the sum is $1.341$. The pressure $p = \frac{2U}{3V}$ depends only on the temperature. Compression at constant $T$ does not increase it; it only pushes more particles into the ground state.

**Why a white dwarf has a maximum mass.** The pressure that balances gravity is of the order of $GM^2/r^4$. The non-relativistic degeneracy pressure is proportional to $n^{5/3} \propto M^{5/3}/r^5$; equating them gives $r \propto M^{-1/3}$: a heavier star is *smaller*. At a very high density the electrons move at almost the speed of light, $\varepsilon \approx pc$, and the pressure is proportional to $n^{4/3} \propto M^{4/3}/r^4$. The radius cancels, and equilibrium is possible at only one mass. An exact calculation for a non-rotating star with two nucleons per electron gives approximately $1.4$ solar masses.

## Drugače: Uporaba v stroki

**Astrophysics.** The relation between mass and radius from the previous section is a test of the model. In binary stars we determine the mass from the motion, and the radius from the luminosity and the temperature. According to this model, non-rotating white dwarfs with a mass above approximately $1.4$ solar masses cannot exist.

**Low-temperature physics.** Below a few kelvins the contribution of the crystal vibrations dies out faster than the linear contribution of the electrons. The ratio $C/T$, extrapolated to $T = 0$, gives $\gamma$ and hence an estimate of the density of states at the Fermi energy.

**Cold atoms.** In 1995 a condensate was observed for the first time, in dilute vapours of $\mathrm{^{87}Rb}$ and $\mathrm{^{23}Na}$. In a dilute gas the atoms are far apart and the forces between them are less important, so the simple theory agrees with the measurements much better than for liquid helium. In a trap, however, the exponent is not $\frac{3}{2}$. In a harmonic trap in three dimensions $\varepsilon$ is the sum of three vibrational energies, so the number of states with energy up to $\varepsilon$ is proportional to $\varepsilon^3$, and $g \propto \varepsilon^2$. The integral for $N_{\mathrm{exc}}$ then grows as $T^3$ and the condensate fraction is $1 - (T/T_c)^3$.

## Preveri se

? Which statement about the chemical potential is correct?
- For fermions it must lie below the energy of the lowest state, otherwise the sum diverges.
~ This is the condition for bosons. The sum for fermions has only two terms and cannot diverge.
+ For an ideal gas of atoms with a fixed number, it is determined by the requirement that the sum of the occupation numbers equals $N$.
- For all bosons it is exactly zero.
~ This holds for photons in a cavity, whose number is not fixed. For atoms µ is negative.
- For fermions it is the energy above which there are no particles.
~ This is so only at T = 0. At T > 0 some states above µ are occupied too, and at ε = µ the occupation is ½.
> $N = \sum\bar n(\varepsilon)$ is an equation for $\mu$. Its solution changes with the temperature and the density.

? The graph shows the occupation of states in a metal at some temperature (made-up data). What is the energy $k_BT$ in electronvolts?
:::risba graf
opis: The Fermi-Dirac distribution as a function of energy in electronvolts. At 3.0 the occupation is 0.5, at 4.0 it is 0.12. The dashed lines mark the point at 4.0.
x: 0 .. 6 | 1 | energy (eV)
y: 0 .. 1,1 | 0,1 | occupation
f: 1/(exp((x-3)/0,5)+1) | modra debelo
točka: 3; 0,5 | (3,0; 0,50) | desno
točka: 4; 0,12 | (4,0; 0,12) | desno nad
črta: 4; 0 -> 4; 0,12 | siva črtkano
:::
= 0.50 eV | 0.02
~ 1 | This is the distance of the point from µ. From 0.12 it follows that this distance is 2kT.
~ 0.47 | You used the Boltzmann factor. At an occupation of 0.12 the one in the denominator already makes a difference.
~ 3 | This is the chemical potential, where the occupation is ½.
> $\mu = 3.0\,\mathrm{eV}$. From $\frac{1}{0.12} - 1 \approx 7.33$ it follows that $\frac{1.0\,\mathrm{eV}}{k_BT} = \ln 7.33 \approx 1.99$, so $k_BT \approx 0.50\,\mathrm{eV}$.

? A student writes: “We compress a cold non-relativistic electron gas to one eighth of its volume. (1) The density increases by a factor of $8$. (2) $\varepsilon_F$ increases by a factor of $4$. (3) The pressure $\frac{2}{5}n\varepsilon_F$ increases by a factor of $4$.” Where is the mistake?
- In step 1: the number of electrons decreases on compression.
~ The electrons stay in the container and N is constant, so n really does increase by a factor of 8.
- In step 2: the energy is proportional to the density, so it increases by a factor of $8$.
~ The relation is n to the power 2/3, and 8 to the power 2/3 is 4. The step is correct.
+ In step 3: $n$ increases too, so the pressure increases by a factor of $32$.
- There is no mistake.
~ The expression for the pressure contains not only ε_F but also n, which the student left out in the last step.
> $p \propto n\varepsilon_F \propto n^{5/3}$ and $8^{5/3} = 32$.

? Arrange the gases by $n\lambda^3$, from the most classical to the most degenerate.
1. argon at $298\,\mathrm K$ and $1\,\mathrm{bar}$
2. a cloud of $\mathrm{^{87}Rb}$ with $n = 10^{19}\,\mathrm{m^{-3}}$ at $1\,\mathrm{\mu K}$ (made-up data), $\lambda = 0.19\,\mathrm{\mu m}$
3. liquid $\mathrm{^4He}$ at $2.18\,\mathrm K$, $n = 2.2 \cdot 10^{28}\,\mathrm{m^{-3}}$, $\lambda = 0.59\,\mathrm{nm}$
4. electrons in copper at $300\,\mathrm K$, $n = 8.5 \cdot 10^{28}\,\mathrm{m^{-3}}$, $\lambda = 4.3\,\mathrm{nm}$
> The values are approximately $10^{-7}$; $0.07$; $4.5$ and $7 \cdot 10^3$. A low temperature alone is not enough; the density counts too.

? A uniform optical box contains a dilute gas of bosons at $T = 0.25\,T_c$ (made-up value). What fraction of the atoms is in the ground state if we describe it as an ideal gas?
= 0.875 | 0.005
~ 0.125 | This is the fraction in excited states. The condensate is the rest.
~ 0.75 | You subtracted T/Tc without the exponent 3/2.
~ 0.984 | You used the exponent 3. In a box in three dimensions it is 3/2.
> $\frac{N_0}{N} = 1 - 0.25^{3/2} = 1 - 0.125 = 0.875$.

:::simboli
\bar n | average occupation of one state | \bar n = \frac{1}{\mathrm e^{(\varepsilon - \mu)/(k_BT)} \pm 1} | –
Z_{\mathrm v} | grand partition function of one state | Z_{\mathrm v} = \sum_N q^N | –
q | weight of the state with one particle | q = \mathrm e^{-\beta(\varepsilon - \mu)} | –
\varepsilon | energy of a single-particle state | | J
\mu | chemical potential | \mu = \left(\frac{\partial F}{\partial N}\right)_{T, V} | J
\varepsilon_F | Fermi energy | \varepsilon_F = \frac{\hbar^2}{2m}(3\pi^2n)^{2/3} | J
T_F | Fermi temperature | T_F = \frac{\varepsilon_F}{k_B} | K
p_F | momentum at the Fermi edge | p_F = \hbar(3\pi^2n)^{1/3} | kg\,m/s
k_F | wavenumber at the Fermi edge | k_F = (3\pi^2n)^{1/3} | m^{-1}
g | density of states | g = \frac{\mathrm dN}{\mathrm d\varepsilon} | J^{-1} | number of states per unit energy
s | spin of a particle | | –
N | number of particles | | –
N_{\mathrm{exc}} | number of particles in excited states | | –
N_0 | number of particles in the ground state | | –
n | number density | n = \frac{N}{V} | m^{-3}
n_2 | number of particles per unit area | | m^{-2}
n_\gamma | number density of photons | n_\gamma = \frac{2.404}{\pi^2}\left(\frac{k_BT}{\hbar c}\right)^3 | m^{-3}
\lambda | thermal wavelength | \lambda = \frac{h}{\sqrt{2\pi mk_BT}} | m
\zeta | the chemical potential written as a weight: a power with exponent $\mu/(k_BT)$ | \zeta = \mathrm e^{\mu/(k_BT)} | –
j | index of a term in the series | | –
T_c | condensation temperature | T_c = \frac{2\pi\hbar^2}{mk_B}\left(\frac{n}{2.612}\right)^{2/3} | K
T | temperature | | K
\beta | inverse temperature | \beta = \frac{1}{k_BT} | J^{-1}
U, U_0 | internal energy, its value at absolute zero | | J
C_V, C | heat capacity | C_V = \frac{\partial U}{\partial T} | J/K
\gamma | coefficient of the electronic heat capacity | \gamma = \frac{\pi^2R}{2T_F} | J/(mol\,K^2)
p | pressure; in integrals and in the density of states, momentum | p = \frac{2}{5}n\varepsilon_F | Pa
V | volume | | m^3
A | area of the plane | | m^2
m, m_e | mass of a particle, mass of the electron | | kg
u | atomic mass unit | | kg
M | mass of the star | | kg
r | radius of the star | | m
\varrho | density of the substance | | kg/m^3
E | energy of the system | | J
\omega | angular frequency of a mode | | s^{-1}
d | differential sign | |
x | dimensionless energy | x = \frac{\varepsilon}{k_BT} | –
\phi | smooth function of energy | |
c | speed of light | | m/s
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
h | Planck constant | | J\,s
k_B | Boltzmann constant | | J/K
R | molar gas constant | R = N_Ak_B | J/(mol\,K)
N_A | Avogadro constant | | mol^{-1}
G | gravitational constant | | N\,m^2/kg^2
e | base of natural logarithms | | –
:::

<<RACUN
vrednost: 8.61733*10^(-5)*300 | 0.025852
vrednost: 1/(exp(0.10/0.025852)+1) | 0.02047
vrednost: 2*0.025852*ln(9) | 0.11361
vrednost: 0.1136/7.04 | 0.01614
vrednost: 146/(4.0026*1.66054)/10 | 2.1966
vrednost: (2.1966*10^28/2.612)^(2/3)/10^18 | 4.1358
vrednost: 2*pi*(1.054572*10^(-34))^2*4.136*10^18/(6.6465*10^(-27)*1.380649*10^(-23)) | 3.149
vrednost: 1-(2/3.149)^(3/2) | 0.4938
vrednost: 4*pi/3*6.378^3/1000 | 1.08678
vrednost: 1.830*10^9/(2*1.66054*10^(-27))/10^35 | 5.510
vrednost: 1.054572*10^(-34)*(3*pi^2*5.51*10^35)^(1/3)*10^22 | 2.6746
vrednost: (2.675*10^(-22))^2/(2*9.10938*10^(-31))*10^14 | 3.9276
vrednost: 3.9276*10^(-14)/(1.602177*10^(-16)) | 245.14
vrednost: 0.4*5.51*3.93 | 8.662
vrednost: 0.47*4.184 | 1.9665
vrednost: 1.97/1.73 | 1.1387
vrednost: 5.51*10^35/2*1.380649*10^(-23)*10^7/10^19 | 3.804
vrednost: 2.675*10^(-22)/(9.10938*10^(-31)*2.99792*10^8) | 0.9795
vrednost: 511*(sqrt(1+0.9795^2)-1) | 204.3
vrednost: 1.380649*2.73/(1.054572*2.99792)*1000 | 1192.2
vrednost: 2.404/pi^2*1192.2^3/10^6 | 412.7
vrednost: 862*6.02214/0.039098/10^5 | 1.3277
vrednost: (3*pi^2*1.3277*10^28)^(1/3)/10^9 | 7.325
vrednost: (1.054572*0.7325)^2/(2*0.910938) | 0.32752
vrednost: 3.275/1.380649 | 2.3721
vrednost: pi^2*8.31446/(2*23721)*1000 | 1.7297
vrednost: 1.73*0.3/12.47 | 0.04162
vrednost: pi*1.054572^2*3/(0.070*9.10938)/10 | 1.6438
vrednost: 25.852*ln(exp(10.26/25.852)-1) | -18.59
vrednost: 1-0.5^1.5 | 0.64645
vrednost: 1-0.25^1.5 | 0.875
vrednost: ln(1/0.12-1) | 1.9924
vrednost: 2*pi*1.054572^2 | 6.9877
vrednost: 6.6465*1.380649 | 9.1765
vrednost: 9.10938*2.99792/10 | 2.7309
vrednost: 1.054572*2.99792 | 3.1615
vrednost: 1.054572*7.325 | 7.7247
vrednost: 8^(5/3) | 32
enako: q/(1+q) | 1/(1/q+1)
enako: q/(1-q) | 1/(1/q-1)
odvod: -ln(1-q) | q | 1/(1-q)
>>
