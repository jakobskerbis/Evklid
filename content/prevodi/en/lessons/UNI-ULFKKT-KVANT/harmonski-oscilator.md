---
izvirnik: f870608ba881
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

“If you replace hydrogen with deuterium in the right places of a drug, it is chemically the same substance. The electrons are the same, the nuclear charge is the same, so the bond is just as strong and the body breaks it down just as fast.”

Your classmate is right in the first part: the potential energy curve of the bond is the same for $\mathrm{C{-}H}$ and $\mathrm{C{-}D}$ to a very good approximation. But the conclusion is wrong. Deutetrabenazine, a drug for movement disorders, is tetrabenazine with six deuterium atoms. Its active metabolites stay in the body longer, because the $\mathrm{C{-}D}$ bonds are cleaved more slowly in the enzyme.

Where does the difference come from if the spring is the same? A classical weight at the bottom of the spring's potential well is at rest, and its mass does not matter there. A quantum one cannot be at rest. We will calculate how much energy a bond has in its lowest state, and in Example 4 estimate how much deuterium is worth here.

## Razlaga

### From a bond to a dimensionless equation

The potential energy of two bonded atoms has a minimum at the equilibrium distance $r_0$. For a displacement $x = r - r_0$ we expand it in a Taylor series. There is no linear term at a minimum, so for small displacements

$$V(x) \approx \tfrac{1}{2}kx^2$$

where $k = V''(r_0) > 0$ is the **force constant of the bond**. The atoms, with masses $m_1$ and $m_2$, vibrate relative to each other; the relative motion is the motion of a single particle with the **reduced mass** $\mu = \frac{m_1m_2}{m_1 + m_2}$. The angular frequency is $\omega = \sqrt{k/\mu}$, just as in classical mechanics. We leave out the rotation of the molecule here.

With $\hbar$, $\mu$ and $\omega$, the stationary Schrödinger equation contains many constants. From them we can build one length, $b$, and one energy, $\hbar\omega$. We measure position in units of $b$ and energy in units of $\hbar\omega$:

$$b = \sqrt{\frac{\hbar}{\mu\omega}}$$

$$\varepsilon = \frac{E}{\hbar\omega}$$

With $\xi = x/b$ the equation becomes one without units:

$$-\frac{1}{2}\,\frac{\mathrm d^2\psi}{\mathrm d\xi^2} + \frac{1}{2}\,\xi^2\psi = \varepsilon\,\psi$$

Admissible solutions must be normalised, so for large $\lvert\xi\rvert$ they fall towards zero.

### Three trials and a pattern

Let us try $\psi = \mathrm e^{-\xi^2/2}$. The second derivative is $(\xi^2 - 1)\,\mathrm e^{-\xi^2/2}$, the terms with $\xi^2$ cancel and $\varepsilon = \frac{1}{2}$ remains. We repeat the same calculation with two polynomials in front of the exponential function:

| $\psi$ without normalisation | $\varepsilon$ | zeros |
|---|---|---|
| $\mathrm e^{-\xi^2/2}$ | $\frac{1}{2}$ | $0$ |
| $\xi\,\mathrm e^{-\xi^2/2}$ | $\frac{3}{2}$ | $1$ |
| $(2\xi^2 - 1)\,\mathrm e^{-\xi^2/2}$ | $\frac{5}{2}$ | $2$ |

Every step has a height of $1$. In the infinite well the spacings grew with $n$, but here they look equal. Three examples are not a proof. The proof will show even more: there is no other energy between these.

### Ladder operators

The expression $\xi^2 - \frac{\mathrm d^2}{\mathrm d\xi^2}$ resembles a difference of squares. Let us try to factorise it.

**Definition.** The **lowering operator** $\hat a$ and the **raising operator** $\hat a^\dagger$ are

$$\hat a = \frac{1}{\sqrt 2}\left(\xi + \frac{\mathrm d}{\mathrm d\xi}\right)$$

$$\hat a^\dagger = \frac{1}{\sqrt 2}\left(\xi - \frac{\mathrm d}{\mathrm d\xi}\right)$$

They are not Hermitian, but they are **adjoints** of each other: for functions that fall off fast enough at infinity, $\int\varphi^*\hat a\psi\,\mathrm d\xi = \int(\hat a^\dagger\varphi)^*\psi\,\mathrm d\xi$. This follows from integration by parts.

Because the derivative also acts on $\xi$, the order matters:

$$\hat a\hat a^\dagger = \frac{1}{2}\left(\xi^2 - \frac{\mathrm d^2}{\mathrm d\xi^2} + 1\right)$$

$$\hat a^\dagger\hat a = \frac{1}{2}\left(\xi^2 - \frac{\mathrm d^2}{\mathrm d\xi^2} - 1\right)$$

Subtracting gives the commutator, and the second line gives the Hamiltonian:

$$[\hat a, \hat a^\dagger] = \hat a\hat a^\dagger - \hat a^\dagger\hat a = 1$$

$$\hat H = \hbar\omega\left(\hat a^\dagger\hat a + \tfrac{1}{2}\right)$$

So for the energies we need the eigenvalues of the operator $\hat N = \hat a^\dagger\hat a$.

**Theorem.** The eigenvalues of the operator $\hat N$ are exactly the numbers $n = 0, 1, 2, \dots$, and to each belongs a single normalised eigenfunction, up to a constant phase. The energies of the harmonic oscillator are

$$E_n = \hbar\omega\left(n + \tfrac{1}{2}\right)$$

**Proof.** Let $\hat N\psi = \nu\psi$ with $\psi$ normalised.

1. *Lower bound.* $\nu = \int\psi^*\hat a^\dagger\hat a\psi\,\mathrm d\xi = \int\lvert\hat a\psi\rvert^2\,\mathrm d\xi \ge 0$. Equality holds exactly when $\hat a\psi = 0$.
2. *A step down.* From the commutator it follows that $\hat N\hat a = (\hat a\hat a^\dagger - 1)\hat a = \hat a(\hat N - 1)$, so $\hat N(\hat a\psi) = (\nu - 1)\,\hat a\psi$. If $\hat a\psi$ is not zero, it is therefore an eigenfunction with the value $\nu - 1$.
3. *The ladder stops.* The values $\nu, \nu - 1, \nu - 2, \dots$ would eventually become negative, which step 1 forbids. The sequence therefore ends with a function that $\hat a$ maps to zero. This function has the value $0$, so $\nu$ is a non-negative integer.
4. *The bottom exists.* The equation $\hat a\psi_0 = 0$ is $\psi_0' = -\xi\psi_0$. Its solution is unique up to a factor, $\psi_0 \propto \mathrm e^{-\xi^2/2}$, and can be normalised.
5. *A step up.* As in step 2, $\hat N(\hat a^\dagger\psi_n) = (n + 1)\,\hat a^\dagger\psi_n$. Since $\int\lvert\hat a^\dagger\psi_n\rvert^2\,\mathrm d\xi = \int\psi_n^*(\hat N + 1)\psi_n\,\mathrm d\xi = n + 1 \neq 0$, the ladder has no end in the upward direction.
6. *One function per level.* Suppose this holds for $n - 1$ and let $\hat N\psi = n\psi$, $n \ge 1$. Then $\hat a\psi = C\psi_{n-1}$ with some constant $C$ and $n\psi = \hat a^\dagger\hat a\psi = C\,\hat a^\dagger\psi_{n-1}$, so $\psi$ is determined up to a factor. $\blacksquare$

From the norms in steps 1 and 5, with the usual choice of signs, it follows that

$$\hat a\,\psi_n = \sqrt n\,\psi_{n-1}$$

$$\hat a^\dagger\psi_n = \sqrt{n + 1}\,\psi_{n+1}$$

:::premisli
The lowering operator $\hat a$ turns an eigenfunction of the harmonic oscillator into a function with an energy lower by $\hbar\omega$. Why does it not give us a state with energy $-\frac{1}{2}\hbar\omega$ from the ground state?
---
Because $\hat a\psi_0 = 0$. The zero function is not a state, since it cannot be normalised. A negative energy would also contradict the fact that the kinetic and potential contributions $\langle p^2\rangle/(2\mu)$ and $\frac{1}{2}k\langle x^2\rangle$ are both non-negative.
:::

### Wave functions

We obtain every state by raising from the ground state: $\psi_n = \frac{1}{\sqrt{n!}}(\hat a^\dagger)^n\psi_0$. In front of the exponential function this builds up a polynomial of degree $n$, the **Hermite polynomial** $H_n$. As functions of position the normalised solutions are

$$\psi_n(x) = \frac{1}{\sqrt{2^n\,n!\,\sqrt\pi\,b}}\;H_n(\xi)\,\mathrm e^{-\xi^2/2}$$

| $n$ | $H_n(\xi)$ |
|---|---|
| $0$ | $1$ |
| $1$ | $2\xi$ |
| $2$ | $4\xi^2 - 2$ |
| $3$ | $8\xi^3 - 12\xi$ |

We obtain the next ones from the relation

$$H_{n+1}(\xi) = 2\xi H_n(\xi) - 2n\,H_{n-1}(\xi)$$

Polynomials with even $n$ are even functions, those with odd $n$ are odd. The function $\psi_n$ has $n$ zeros. In the picture each one is drawn at its own level.

:::risba graf
opis: A parabola of potential energy and four equally spaced levels at 0.5, 1.5, 2.5 and 3.5 in units of ħω. At each level the wave function is drawn, with no, one, two and three zeros. All the functions extend beyond the points where the level crosses the parabola.
x: -4 .. 5,4 | 1 | ξ
y: 0 .. 4,4 | 1 | E/(ħω)
f: x^2/2 | siva debelo | -2,95 .. 2,95
črta: -4; 0,5 -> 4; 0,5 | siva črtkano
črta: -4; 1,5 -> 4; 1,5 | siva črtkano
črta: -4; 2,5 -> 4; 2,5 | siva črtkano
črta: -4; 3,5 -> 4; 3,5 | siva črtkano
f: 0,5 + 0,376*exp(-x^2/2) | modra debelo | -4 .. 4
f: 1,5 + 0,531*x*exp(-x^2/2) | oranžna debelo | -4 .. 4
f: 2,5 + 0,266*(2*x^2 - 1)*exp(-x^2/2) | modra debelo | -4 .. 4
f: 3,5 + 0,217*(2*x^3 - 3*x)*exp(-x^2/2) | oranžna debelo | -4 .. 4
napis: 4,6; 0,62 | n = 0 | sredina
napis: 4,7; 1,5 | n = 1 | sredina
napis: 4,7; 2,5 | n = 2 | sredina
napis: 4,7; 3,5 | n = 3 | sredina
podnapis: Levels and wave functions
:::

### What is special about this oscillator

**Position and momentum.** From the definitions we obtain $x = \frac{b}{\sqrt 2}(\hat a + \hat a^\dagger)$ and $\hat p = -\frac{\mathrm i\hbar}{\sqrt 2\,b}(\hat a - \hat a^\dagger)$. The mean values in the state $\psi_n$ are zero, because $\hat a$ and $\hat a^\dagger$ shift the state into another one, which is orthogonal to the first. In the square only the terms $\hat a\hat a^\dagger$ and $\hat a^\dagger\hat a$ contribute, together $2n + 1$:

$$\langle x^2\rangle = b^2\left(n + \tfrac{1}{2}\right)$$

$$\langle p^2\rangle = \frac{\hbar^2}{b^2}\left(n + \tfrac{1}{2}\right)$$

Hence $\sigma_x\sigma_p = \hbar\left(n + \frac{1}{2}\right)$. The ground state reaches the smallest value that the uncertainty principle allows. The mean kinetic and the mean potential energy are equal, each is $\frac{1}{2}E_n$.

**Zero-point energy.** The lowest energy is not zero but $E_0 = \frac{1}{2}\hbar\omega$. A particle at the bottom with zero energy would have to have $\sigma_x = 0$ and $\sigma_p = 0$ at the same time. The oscillator cannot give up this energy, because it has no lower state. But we do observe it when we compare oscillators with different $\omega$, for instance bonds with different isotopes.

**Beyond the turning point.** A classical particle with energy $E_n$ turns back at $\lvert x\rvert = b\sqrt{2n + 1}$, where $V = E_n$. A quantum particle still has a non-zero probability beyond this point:

| $n$ | probability outside |
|---|---|
| $0$ | $15.7\,\%$ |
| $1$ | $11.2\,\%$ |
| $2$ | $9.5\,\%$ |
| $10$ | $6.0\,\%$ |

The kinetic energy there is not negative. We can measure the position or the energy, but there is no state in which both are precisely defined.

:::premisli
The oscillator is in the ground state with energy $\frac{1}{2}\hbar\omega$. Where is the probability density for the position largest? And where would you most often find a classical oscillator with the same energy if you looked at it at many random times?
---
The quantum density of the ground state is largest in the middle, at $x = 0$. A classical oscillator passes through the middle fastest and stays longest near the turning points, so its time-averaged density is largest there. At $n = 0$ the two pictures are opposites. At large $n$ the dense peaks of the quantum density follow the classical curve on average.
:::

### Molecular vibration and the infrared spectrum

In spectroscopy the vibrational quantum number is written $v$, and instead of the energy we quote the **wavenumber** $\tilde\nu = \frac{1}{\lambda} = \frac{\Delta E}{hc}$, usually in $\mathrm{cm^{-1}}$. For a harmonic bond the difference between neighbouring levels is

$$\tilde\nu = \frac{1}{2\pi c}\sqrt{\frac{k}{\mu}}$$

**Selection rule.** Light transfers energy to a molecule through the electric dipole moment. If this changes linearly with the displacement, the probability of the transition $n \to m$ is proportional to the square of the integral $\int\psi_m^*\,x\,\psi_n\,\mathrm dx$. The expression $x\psi_n = \frac{b}{\sqrt 2}\left(\sqrt n\,\psi_{n-1} + \sqrt{n+1}\,\psi_{n+1}\right)$ contains only the neighbouring states, so only $\Delta v = \pm 1$ is allowed. At the same time, the dipole moment must change during the vibration. In $\mathrm N_2$ and $\mathrm O_2$ it is always zero because of symmetry, and in this approximation the vibration does not absorb in the infrared spectrum.

Because the spacings are equal, the harmonic model predicts *a single* line, no matter how many levels are occupied. At room temperature the ratio of the number of $\mathrm{CO}$ molecules in the first excited state to the number in the ground state is only approximately $3 \cdot 10^{-5}$, so we observe almost exclusively the transition $0 \to 1$.

**Isotopes.** The curve $V(x)$ is determined by the electrons and the nuclear charges. Exchanging an isotope therefore leaves $k$ unchanged to a very good approximation, but changes $\mu$:

$$\frac{\tilde\nu'}{\tilde\nu} = \sqrt{\frac{\mu}{\mu'}}$$

Move the slider and watch what happens to the levels and what happens to the parabola.

:::risba graf
opis: The parabola of potential energy stays the same, while the levels depend on the reduced mass. At a mass ratio of {m} the lowest level is at {1/(2*sqrt(m)):.2} of a unit, and the spacing between the levels is {1/sqrt(m):.2} of a unit. At the initial value 1 the levels are at 0.5, 1.5, 2.5 and 3.5. At 2 they are all lowered by a factor of approximately 0.71.
x: -3 .. 3 | 1 | displacement
y: 0 .. 4 | 1 | energy
drsnik: m | 1 .. 3 | 0,1 | 1 | ratio of reduced masses, heavier to lighter
f: x^2/2 | siva debelo | -2,8 .. 2,8
črta: -sqrt(1/sqrt(m)); 1/(2*sqrt(m)) -> sqrt(1/sqrt(m)); 1/(2*sqrt(m)) | modra debelo
črta: -sqrt(3/sqrt(m)); 3/(2*sqrt(m)) -> sqrt(3/sqrt(m)); 3/(2*sqrt(m)) | oranžna
črta: -sqrt(5/sqrt(m)); 5/(2*sqrt(m)) -> sqrt(5/sqrt(m)); 5/(2*sqrt(m)) | oranžna
črta: -sqrt(7/sqrt(m)); 7/(2*sqrt(m)) -> sqrt(7/sqrt(m)); 7/(2*sqrt(m)) | oranžna
podnapis: Mass ratio {m} · lowest level at {1/(2*sqrt(m)):.2}
:::

The heavier isotope has its lowest level deeper in the same valley. It is further in energy from the edge of the valley, where the bond breaks.

### Where the model fails

A parabola rises to infinity, but a real bond breaks when stretched far enough. A better approximation is the **Morse curve** with depth $D_e$. Its levels, measured from the bottom and expressed as wavenumbers, are

$$G(v) = \tilde\nu_e\left(v + \tfrac{1}{2}\right) - \tilde\nu_ex_e\left(v + \tfrac{1}{2}\right)^2$$

The number $x_e > 0$ measures the **anharmonicity**. For the Morse curve $\frac{D_e}{hc} = \frac{\tilde\nu_e}{4x_e}$. The consequences in the spectrum are:

- the spacings between levels decrease with $v$, and the number of levels is finite;
- weak **overtones** appear, transitions with $\Delta v = 2, 3, \dots$, slightly below the multiples of the fundamental;
- the energy needed for dissociation from the lowest state is $D_0 = D_e - hcG(0)$, not $D_e$.

The harmonic approximation is good for the lowest state and the first transition, but poor near dissociation. If $V'' = 0$ at the minimum, it cannot be used even for small displacements.

The sketch contains both approximations for hydrogen chloride. First predict, for the parabola, what shifts when you replace hydrogen with deuterium, then replace the parabola with the Morse curve. Finally, also compare the replacement of the chlorine $\mathrm{^{35}Cl}$ with $\mathrm{^{37}Cl}$: why is the shift so small?

:::skica ista-krivulja/izotop
opis: Interactive sketch. The potential energy of the bond in hydrogen chloride with vibrational levels and the infrared line. The student predicts what changes when hydrogen is replaced with deuterium. The parabola stays the same, the lowest level falls from 1495 to 1072, the line shifts from 2990 to 2144 reciprocal centimetres. For the Morse curve with a depth of 42 981 the H-35-Cl line is at 2886, the D-35-Cl line at 2091; the energy for dissociation from the lowest level is 41 499 and 41 916 respectively. When chlorine-35 is replaced with chlorine-37, the line shifts by only approximately 2.
:::

So for the $\mathrm{D^{35}Cl}$ line you can get three numbers, depending on what you start with:

| start ($\mathrm{cm^{-1}}$) | calculation | $\mathrm{D^{35}Cl}$ |
|---|---|---|
| $2990$ (bottom) | parabola | $2144$ |
| $2886$ (measurement) | parabola | $2070$ |
| $2990$ and $x_e$ | Morse | $2091$ |

The measured line is at approximately $2091\,\mathrm{cm^{-1}}$. The value $2990\,\mathrm{cm^{-1}}$ corresponds to the curvature at the bottom of the curve, while the measured $2886\,\mathrm{cm^{-1}}$ already contains the anharmonic correction, which changes with mass differently from the harmonic part, so multiplying by $\sqrt{\mu/\mu'}$ gives only an approximation. In problems always check whether you are given the measured line or the harmonic wavenumber $\tilde\nu_e$.

## Rešeni primeri

In the examples $\hbar = 1.05457 \cdot 10^{-34}\,\mathrm{J\,s}$, $c = 2.99792 \cdot 10^{10}\,\mathrm{cm/s}$, the atomic mass unit is $u = 1.66054 \cdot 10^{-27}\,\mathrm{kg}$ and $1\,\mathrm{eV}$ corresponds to $8065.54\,\mathrm{cm^{-1}}$.

### Example 1 (easier): carbon monoxide

The fundamental vibrational transition of the molecule $\mathrm{^{12}C^{16}O}$ in the gas phase is at $2143.27\,\mathrm{cm^{-1}}$. In the harmonic approximation calculate the force constant of the bond and the zero-point energy, and predict the position of the same transition for $\mathrm{^{13}C^{16}O}$. The masses are $12.0000$; $13.0034$ and $15.9949\,u$.

**Podatki:** $\tilde\nu = 2143.27\,\mathrm{cm^{-1}}$, $m(\mathrm{^{12}C}) = 12.0000\,u$, $m(\mathrm{^{13}C}) = 13.0034\,u$, $m(\mathrm{^{16}O}) = 15.9949\,u$
**Iščemo:** $k$, $E_0$, $\tilde\nu'$

:::formula
$k = \mu(2\pi c\tilde\nu)^2$, $\quad E_0 = \frac{1}{2}hc\tilde\nu$, $\quad \tilde\nu' = \tilde\nu\sqrt{\dfrac{\mu}{\mu'}}$
:::

**Rešitev:**

1. The reduced masses are $\mu = \dfrac{12.0000 \cdot 15.9949}{27.9949} \approx 6.8562$ and $\mu' = \dfrac{13.0034 \cdot 15.9949}{28.9983} \approx 7.1724$ (in units of $u$).
2. The angular frequency is $\omega = 2\pi c\tilde\nu \approx 4.037 \cdot 10^{14}\,\mathrm{s^{-1}}$, so $k = 1.13850 \cdot 10^{-26} \cdot (4.0372 \cdot 10^{14})^2 \approx 1856$ (in $\mathrm{N/m}$).
3. The zero-point energy is half a quantum, $1071.6\,\mathrm{cm^{-1}}$ or $0.133\,\mathrm{eV}$.
4. Prediction: $\tilde\nu' = 2143.27 \cdot \sqrt{6.8562/7.1724} \approx 2095.5$ (in $\mathrm{cm^{-1}}$).
5. Answer: $k \approx 1.86 \cdot 10^3\,\mathrm{N/m}$, $E_0 \approx 0.133\,\mathrm{eV}$, shift to $2095.5\,\mathrm{cm^{-1}}$. The measured value is $2096.07\,\mathrm{cm^{-1}}$; the difference is mainly due to anharmonicity. Because of it, $k$ from the fundamental transition is also slightly too low: with the harmonic wavenumber $2169.8\,\mathrm{cm^{-1}}$ (section “Where the model fails”) we get approximately $1902\,\mathrm{N/m}$.

### Example 2: over the edge

(a) Calculate the probability that an oscillator in the state $n = 1$ is outside the classical turning points. The value of the integral $I = \frac{2}{\sqrt\pi}\int_{\sqrt 3}^\infty\mathrm e^{-\xi^2}\,\mathrm d\xi \approx 0.01431$ is given. (b) How far from the equilibrium position are the turning points of the ground state of the molecule $\mathrm{^1H^{35}Cl}$ with $\mu = 0.97959\,u$ and $\tilde\nu = 2886\,\mathrm{cm^{-1}}$? The distance between the nuclei is approximately $0.127\,\mathrm{nm}$.

**Podatki:** $n = 1$, $I = 0.01431$, $\mu = 0.97959\,u$, $\tilde\nu = 2886\,\mathrm{cm^{-1}}$
**Iščemo:** $P$, $b$

:::formula
$P = 2\displaystyle\int_{\sqrt 3}^{\infty}\frac{2}{\sqrt\pi}\,\xi^2\mathrm e^{-\xi^2}\,\mathrm d\xi$, $\quad b = \sqrt{\dfrac{\hbar}{\mu\omega}}$
:::

**Rešitev:**

1. (a) The turning points are where $\frac{1}{2}\xi^2 = \frac{3}{2}$, so $\xi = \pm\sqrt 3$. The density is $\psi_1^2 = \frac{2}{\sqrt\pi}\xi^2\mathrm e^{-\xi^2}$ (per unit of $\xi$), and the factor $2$ in the formula counts both sides.
2. We integrate by parts with $\int\xi \cdot \xi\mathrm e^{-\xi^2}\,\mathrm d\xi$, because we know how to integrate the second factor:
   $$P = \frac{2\sqrt 3}{\sqrt\pi}\,\mathrm e^{-3} + I$$
3. The first term is $1.9544 \cdot 0.049787 \approx 0.0973$, in total $P \approx 0.1116$.
4. (b) In the ground state the turning points are at $\xi = \pm 1$, that is at $x = \pm b$. With $\omega \approx 5.436 \cdot 10^{14}\,\mathrm{s^{-1}}$ we have $b \approx 1.092 \cdot 10^{-11}\,\mathrm m$.
5. Answer: the probability is $11.2\,\%$. The turning points are $10.9\,\mathrm{pm}$ from the equilibrium position, approximately $9\,\%$ of the bond length. So even at absolute zero a bond does not have one single length.

### Example 3 (exam level): the spectrum tells us when the bond breaks

In the spectrum of $\mathrm{^1H^{35}Cl}$ the vibrational transitions from the ground state are at $2886$; $5668$ and $8347\,\mathrm{cm^{-1}}$. (a) From the first two find $\tilde\nu_e$ and $\tilde\nu_ex_e$. (b) Predict the third. (c) Estimate the dissociation energy $D_0$ and compare it with the measured one, $35\,748\,\mathrm{cm^{-1}}$. (d) Predict the fundamental transition for $\mathrm{^2H^{35}Cl}$; $\mu/\mu' = 0.51438$.

**Podatki:** $\tilde\nu_{0\to1} = 2886\,\mathrm{cm^{-1}}$, $\tilde\nu_{0\to2} = 5668\,\mathrm{cm^{-1}}$, $\tilde\nu_{0\to3} = 8347\,\mathrm{cm^{-1}}$, $\mu/\mu' = 0.51438$
**Iščemo:** $\tilde\nu_e$, $\tilde\nu_ex_e$, $D_0$, the transition in $\mathrm{DCl}$

:::formula
$\tilde\nu_{0\to v} = G(v) - G(0) = \tilde\nu_ev - \tilde\nu_ex_e\,v(v + 1)$
:::

**Rešitev:**

1. (a) The equations are $\tilde\nu_e - 2\tilde\nu_ex_e = 2886$ and $2\tilde\nu_e - 6\tilde\nu_ex_e = 5668$. Twice the first minus the second gives $2\tilde\nu_ex_e = 104$, so $\tilde\nu_ex_e = 52$ and $\tilde\nu_e = 2990$ (all in $\mathrm{cm^{-1}}$).
2. (b) $3 \cdot 2990 - 12 \cdot 52 = 8346$. The agreement with the measured $8347\,\mathrm{cm^{-1}}$ confirms the form of the levels; the harmonic model would give $3 \cdot 2886 = 8658$.
3. (c) The depth of the curve is $\dfrac{2990^2}{4 \cdot 52} \approx 42\,981$, and the lowest level lies at $G(0) = 1495 - 13 = 1482$ (both in $\mathrm{cm^{-1}}$). The difference is $41\,499\,\mathrm{cm^{-1}}$ or $5.15\,\mathrm{eV}$.
4. The measured value is $4.43\,\mathrm{eV}$, so the estimate is $16\,\%$ too high. From the three lowest levels we are extrapolating far upwards, and at large distances the real curve is not a Morse curve.
5. (d) Since $\tilde\nu_e \propto \mu^{-1/2}$ and $\tilde\nu_ex_e \propto \mu^{-1}$, the new constants are $2990 \cdot 0.71720 \approx 2144.4$ and $52 \cdot 0.51438 \approx 26.75$.
6. The transition is at $2144.4 - 53.5 = 2090.9$ (in $\mathrm{cm^{-1}}$).
7. Answer: $\tilde\nu_e = 2990\,\mathrm{cm^{-1}}$, $\tilde\nu_ex_e = 52\,\mathrm{cm^{-1}}$, the estimate $D_0 \approx 5.15\,\mathrm{eV}$ is $16\,\%$ too high, $\mathrm{DCl}$ absorbs at approximately $2091\,\mathrm{cm^{-1}}$. From the published constants $2145.16$ and $27.18\,\mathrm{cm^{-1}}$ for $\mathrm{DCl}$ we get $2090.8\,\mathrm{cm^{-1}}$.

### Example 4: your turn – how much deuterium is worth

The $\mathrm{C{-}H}$ stretching vibration in a drug is at approximately $2900\,\mathrm{cm^{-1}}$ (a typical value). Treat the bond as a diatomic molecule with reduced masses $0.9297\,u$ for $\mathrm{C{-}H}$ and $1.7246\,u$ for $\mathrm{C{-}D}$. Predict the position of the $\mathrm{C{-}D}$ vibration and the difference of the zero-point energies in $\mathrm{kJ/mol}$. How many times more slowly would the cleavage proceed at $37\,\mathrm{^\circ C}$ if the difference between the isotopes disappeared completely in the transition state? Consider only this vibration and neglect tunnelling.

**Podatki:** $\tilde\nu_{\mathrm H} = 2900\,\mathrm{cm^{-1}}$, $\mu_{\mathrm H} = 0.9297\,u$, $\mu_{\mathrm D} = 1.7246\,u$, $T = 310.15\,\mathrm K$; $1\,\mathrm{cm^{-1}}$ corresponds to $0.0119627\,\mathrm{kJ/mol}$
**Iščemo:** $\tilde\nu_{\mathrm D}$, $\Delta E_0$, the ratio of the rates

:::formula
$\tilde\nu_{\mathrm D} = \tilde\nu_{\mathrm H}\sqrt{\dfrac{\mu_{\mathrm H}}{\mu_{\mathrm D}}}$, $\quad \Delta E_0 = \frac{1}{2}hc(\tilde\nu_{\mathrm H} - \tilde\nu_{\mathrm D})$, $\quad \dfrac{k_{\mathrm H}}{k_{\mathrm D}} \approx \mathrm e^{\Delta E_0/(RT)}$
:::

**Rešitev:**

1. $\tilde\nu_{\mathrm D} = 2900 \cdot \sqrt{0.9297/1.7246} \approx 2129$ (v $\mathrm{cm^{-1}}$).
2. Both bonds have the same curve and the same top of the barrier. $\mathrm{C{-}D}$ starts lower, so it has to get over a higher barrier; the difference is $\Delta E_0$.
3. Continue on your own: calculate $\Delta E_0$ and the ratio, with $RT = 2.579\,\mathrm{kJ/mol}$.

:::premisli
The $\mathrm{C{-}H}$ vibration is at $2900\,\mathrm{cm^{-1}}$, the $\mathrm{C{-}D}$ vibration at $2129\,\mathrm{cm^{-1}}$; $1\,\mathrm{cm^{-1}}$ corresponds to $0.0119627\,\mathrm{kJ/mol}$, and $RT$ at body temperature is $2.579\,\mathrm{kJ/mol}$. What is the difference of the zero-point energies, and what factor in the rate of cleavage corresponds to it if the difference disappears in the transition state? Neglect tunnelling and other vibrations.
---
$\Delta E_0 = \frac{1}{2} \cdot 771 \cdot 0.0119627 \approx 4.61$ (in $\mathrm{kJ/mol}$). The factor is $\mathrm e^{4.61/2.579} \approx 6.0$. So the conclusion that both bonds are cleaved equally fast because the curve is the same is not true: the curve is the same, but the lowest level in it is not. This is the answer to the classmate from the introduction. In the body the effect is often smaller, because part of the difference remains in the transition state and because the cleavage of the bond is not necessarily the slowest step. Hydrogen tunnelling can also make it larger.
:::

## Pogoste napake

- **“A bond with deuterium is cleaved more slowly because it is stiffer.”** The constant $k$ is almost the same. What changes is $\mu$, and with it $\omega$ and the position of the levels. A stiffer bond would *raise* the frequency.
- **Mass instead of reduced mass.** When going from $\mathrm{HCl}$ to $\mathrm{DCl}$ the factor is not $1/\sqrt 2$, nor is it the square root of the ratio of the molar masses. What belongs in the formula is $\mu/\mu'$, which gives $0.717$.
- **“At absolute zero atoms are at rest.”** In the ground state $\langle p^2\rangle = \hbar^2/(2b^2)$, so the kinetic energy is not zero. The oscillator cannot give up this energy.
- **“The first level is $\hbar\omega$, because $E = n\hbar\omega$.”** The lowest level is at $\frac{1}{2}\hbar\omega$. For differences between the levels of *the same* oscillator the half cancels, but for comparing isotopes it is essential.
- **“Outside the turning points the particle has negative kinetic energy.”** This would follow if it had a precisely defined position and energy at the same time. In the state $\psi_n$ only the energy is defined.

## Povzetek

- **Harmonic approximation:** near the minimum $V \approx \frac{1}{2}kx^2$, and the relative motion of two atoms has the reduced mass $\mu$ and $\omega = \sqrt{k/\mu}$.
- **The ladder operators** shift a state by one step, $[\hat a, \hat a^\dagger] = 1$.
- **The energies** are equally spaced, the levels are non-degenerate:

$$E_n = \hbar\omega\left(n + \tfrac{1}{2}\right)$$

- **The wave functions** are a Hermite polynomial times a Gaussian function; $\psi_n$ has $n$ zeros.
- **The zero-point energy** $\frac{1}{2}\hbar\omega$ is a consequence of the uncertainty principle.
- **The turning points** are at $\pm b\sqrt{2n + 1}$; in the ground state the probability outside them is $15.7\,\%$.
- **Selection rule:** $\Delta v = \pm 1$, and the dipole moment must change.
- **Isotopes** change $\mu$, not $k$:

$$\frac{\tilde\nu'}{\tilde\nu} = \sqrt{\frac{\mu}{\mu'}}$$

- **Anharmonicity** reduces the spacings and allows overtones.

## Za izpit

You must be able to state:

- the transition to the dimensionless equation and the meaning of $b$ and $\hbar\omega$;
- the definition of the ladder operators, the calculation of the commutator and the factorisation of the Hamiltonian;
- the complete proof that the energies are exactly $\hbar\omega(n + \frac{1}{2})$;
- the ground-state wave function from the condition $\hat a\psi_0 = 0$ and the form of the higher ones;
- $\langle x^2\rangle$, $\langle p^2\rangle$ and the uncertainty product in the state $\psi_n$;
- the selection rule, the isotope shift and three signs of anharmonicity.

### Problem 1

A $\mathrm{^{40}Ca^+}$ ion with mass $6.636 \cdot 10^{-26}\,\mathrm{kg}$ and charge $q = 1.602 \cdot 10^{-19}\,\mathrm C$ is in the ground state of a trap which along the $x$ axis is a harmonic oscillator with frequency $1.000\,\mathrm{MHz}$. We suddenly switch on a weak uniform electric field $\mathcal E = 0.100\,\mathrm{V/m}$ in the direction of the axis (the data for the trap are invented). (a) Find the new energy levels. (b) With what probability is the ion in the *new* ground state immediately after the field is switched on? (c) What is the expectation value of the energy above the new ground state?

**Rešitev:**

1. (a) The new potential energy is $\frac{1}{2}m\omega^2x^2 - q\mathcal Ex$. We complete the square:
   $$V = \tfrac{1}{2}m\omega^2(x - d)^2 - \tfrac{1}{2}m\omega^2d^2$$
   with $d = \dfrac{q\mathcal E}{m\omega^2}$.
2. This is the same oscillator, shifted by $d$. The levels are $E_n' = \hbar\omega(n + \frac{1}{2}) - \frac{1}{2}m\omega^2d^2$: they are all lowered equally, the spacings remain.
3. With $\omega = 6.2832 \cdot 10^6\,\mathrm{s^{-1}}$ we have $d = \dfrac{1.602 \cdot 10^{-20}}{6.636 \cdot 10^{-26} \cdot 3.9478 \cdot 10^{13}} \approx 6.115 \cdot 10^{-9}$ (in metres).
4. The oscillator length is $b = \sqrt{\hbar/(m\omega)} \approx 15.90\,\mathrm{nm}$.
5. (b) When the field is switched on suddenly, the wave function stays as it was. The probability is the square of the overlap of two identical Gaussian functions a distance $d$ apart:
   $$c_0 = \frac{1}{\sqrt\pi\,b}\int_{-\infty}^{\infty}\mathrm e^{-\frac{x^2 + (x - d)^2}{2b^2}}\,\mathrm dx = \mathrm e^{-\frac{d^2}{4b^2}}$$
   Here we used $x^2 + (x - d)^2 = 2(x - \frac{d}{2})^2 + \frac{d^2}{2}$.
6. $c_0^2 = \mathrm e^{-d^2/(2b^2)}$ with $\dfrac{d^2}{2b^2} = \dfrac{6.115^2}{2 \cdot 15.90^2} \approx 0.0740$, so $c_0^2 \approx 0.929$.
7. (c) The kinetic part does not change, and the new potential part $\frac{1}{2}m\omega^2\langle(x - d)^2\rangle$ is larger by $\frac{1}{2}m\omega^2d^2$. The excess is $\frac{1}{2}m\omega^2d^2 = \hbar\omega\,\dfrac{d^2}{2b^2} \approx 0.074\,\hbar\omega$.
8. Answer: all the levels are lowered by $0.074\,\hbar\omega$, the ion is in the new ground state with probability $92.9\,\%$, and on average it is $0.074\,\hbar\omega$ above it.

### Problem 2

(a) A particle of mass $m$ experiences $V = \frac{1}{2}m\omega^2x^2$ for $x > 0$ and an infinite wall at $x = 0$. Find the energies and $\langle x\rangle$ in the ground state. (b) A particle moves in a plane with $V = \frac{1}{2}m\omega^2(x^2 + y^2)$. Find the energies and the degeneracies. (c) In the $y$ direction we increase the spring constant to four times its value. What happens to the degeneracies?

**Rešitev:**

1. (a) For $x > 0$ the equation is the same as before, with the additional condition $\psi(0) = 0$. Every solution can be continued as an odd function to $x < 0$ and is there a solution of the full oscillator. So exactly the odd $n = 2j + 1$ fit:
   $$E_j = \hbar\omega\left(2j + \tfrac{3}{2}\right)$$
   for $j = 0, 1, 2, \dots$ The spacing is $2\hbar\omega$.
2. The probability is now on half of the axis, so we multiply the function by $\sqrt 2$ and the density by $2$. The ground state has the density $\frac{4}{\sqrt\pi}\xi^2\mathrm e^{-\xi^2}$ per unit of $\xi$.
3. $\langle x\rangle = b \cdot \dfrac{4}{\sqrt\pi}\displaystyle\int_0^\infty\xi^3\mathrm e^{-\xi^2}\,\mathrm d\xi = b \cdot \frac{4}{\sqrt\pi} \cdot \frac{1}{2} = \frac{2b}{\sqrt\pi} \approx 1.128\,b$.
4. (b) We separate the variables, and the energies add up: $E = \hbar\omega(n_x + n_y + 1)$. With $n = n_x + n_y$, $n_x = 0, 1, \dots, n$ are possible, so the degeneracy is $n + 1$.
5. (c) The frequency in the $y$ direction doubles: $E = \hbar\omega\left(n_x + 2n_y + \frac{3}{2}\right)$. For $n = n_x + 2n_y$, $n_y = 0, 1, \dots$ up to $n/2$, rounded down, are possible.
6. Answer: the degeneracies are $1, 1, 2, 2, 3, 3, \dots$ instead of $1, 2, 3, 4, \dots$ They do not disappear completely, because the ratio of the frequencies is an integer; with an irrational ratio all the levels would be non-degenerate.

### Problem 3

a) From the definitions of $\hat a$ and $\hat a^\dagger$ calculate the commutator and prove that the operator $\hat a^\dagger\hat a$ has no non-integer and no negative eigenvalues. b) Derive $\sigma_x\sigma_p$ in the state $\psi_n$. c) Justify whether this is true: “A molecule in the vibrational ground state cannot absorb infrared light, because its zero-point energy cannot be used up.”

**Rešitev:**

1. a) For any differentiable $\psi$ we have $(\xi + \frac{\mathrm d}{\mathrm d\xi})(\xi - \frac{\mathrm d}{\mathrm d\xi})\psi = \xi^2\psi - \psi'' + \psi$, and in the reverse order $\xi^2\psi - \psi'' - \psi$. Half the difference is $\psi$, so $[\hat a, \hat a^\dagger] = 1$.
2. For $\hat a^\dagger\hat a\psi = \nu\psi$ we have $\nu = \int\lvert\hat a\psi\rvert^2\,\mathrm d\xi \ge 0$ for normalised $\psi$, so there are no negative values.
3. The function $\hat a\psi$ is either zero or belongs to the value $\nu - 1$. If $\nu$ were not an integer, by lowering we would reach a value between $-1$ and $0$ without ever obtaining the zero function (this occurs only at $\nu = 0$). This is a contradiction.
4. b) $\langle x\rangle = \langle p\rangle = 0$. From $x = \frac{b}{\sqrt 2}(\hat a + \hat a^\dagger)$ we get $\langle x^2\rangle = \frac{b^2}{2}\langle\hat a\hat a^\dagger + \hat a^\dagger\hat a\rangle = \frac{b^2}{2}(2n + 1)$. In the same way $\langle p^2\rangle = \frac{\hbar^2}{2b^2}(2n + 1)$. The product of the deviations is $\hbar(n + \frac{1}{2})$.
5. c) The statement is not true. An oscillator in the ground state cannot *give up* energy, but it can take it in. On absorbing a photon with energy $\hbar\omega$ it passes to $v = 1$, if the dipole moment changes during the vibration. It is precisely this transition that gives the strongest line.

## Drugače: Korak za korakom s številkami

We can calculate the wave functions without polynomials, using only the ladder. From $\xi\psi_n = \frac{1}{\sqrt 2}(\sqrt n\,\psi_{n-1} + \sqrt{n + 1}\,\psi_{n+1})$ we express the next function:

$$\psi_{n+1} = \sqrt{\frac{2}{n + 1}}\,\xi\,\psi_n - \sqrt{\frac{n}{n + 1}}\,\psi_{n-1}$$

Let us choose the point $\xi = 1$, the turning point of the ground state. The values are in units of $b^{-1/2}$.

1. Ground state: $\pi^{-1/4}\,\mathrm e^{-1/2} \approx 0.7511 \cdot 0.6065 \approx 0.4556$.
2. $n = 1$: $\sqrt 2 \cdot 1 \cdot 0.4556 \approx 0.6443$.
3. $n = 2$: $1 \cdot 0.6443 - 0.7071 \cdot 0.4556 \approx 0.3221$.
4. $n = 3$: $0.8165 \cdot 0.3221 - 0.8165 \cdot 0.6443 \approx -0.2631$.

Check with the polynomial: $H_3(1) = 8 - 12 = -4$, so $\psi_3 = \dfrac{-4 \cdot 0.4556}{\sqrt{8 \cdot 6}} \approx -0.2630$. It agrees to within rounding.

The squares tell us how probable the neighbourhood of this point is:

| $n$ | $\psi_n(1)$ | $\psi_n^2(1)$ |
|---|---|---|
| $0$ | $0.456$ | $0.208$ |
| $1$ | $0.644$ | $0.415$ |
| $2$ | $0.322$ | $0.104$ |
| $3$ | $-0.263$ | $0.069$ |

For HCl $b = 10.9\,\mathrm{pm}$. The probability that in the ground state the bond is stretched by $10.9$ to $11.9\,\mathrm{pm}$ is approximately $0.208 \cdot 1/10.9 \approx 0.019$. In reality it is slightly smaller, because the density falls over this interval.

## Drugače: Uporaba v stroki

**Breath test.** The patient swallows urea labelled with $\mathrm{^{13}C}$. If the bacterium *Helicobacter pylori* is present in the stomach, it breaks the urea down and the proportion of $\mathrm{^{13}CO_2}$ in the exhaled air increases. Some analysers distinguish it from $\mathrm{^{12}CO_2}$ precisely by the isotope shift of the infrared lines.

**Drug development.** Deuterium is built in at the places where an enzyme cleaves a $\mathrm{C{-}H}$ bond. Example 4 shows why this can help and why the factor is not unlimited. Where the exchange is useful has to be shown by experiment.

**Identifying bonds.** The $\mathrm{C{-}D}$ band at approximately $2100$ to $2200\,\mathrm{cm^{-1}}$ falls in a part of the spectrum where most biological molecules have few bands. A deuterium-labelled substance is therefore located in cells with Raman microscopy.

**Anaesthesia.** A meter for $\mathrm{CO_2}$ in exhaled air measures the absorption at $4.3\,\mathrm{\mu m}$. Oxygen and nitrogen themselves hardly absorb in this region. But a high proportion of oxygen broadens the $\mathrm{CO_2}$ lines through collisions and lowers the reading slightly, so it has to be corrected.

## Drugače: Bolj natančno

**The lowest energy without a differential equation.** Let $\psi$ be any normalised state with finite energy. Since $\langle x^2\rangle \ge \sigma_x^2$ and $\langle p^2\rangle \ge \sigma_p^2$,

$$\langle E\rangle = \frac{\langle p^2\rangle}{2\mu} + \frac{\mu\omega^2\langle x^2\rangle}{2} \ge \omega\,\sigma_x\sigma_p \ge \frac{\hbar\omega}{2}$$

The first step is the inequality of the arithmetic and geometric means, the second is the uncertainty principle. Equality requires a Gaussian function with zero mean values, that is, exactly $\psi_0$.

**Why the reduced mass.** The kinetic energy of two particles in the coordinates of the centre of mass $X$ and the distance $r$ is $-\frac{\hbar^2}{2M}\frac{\partial^2}{\partial X^2} - \frac{\hbar^2}{2\mu}\frac{\partial^2}{\partial r^2}$, where $M = m_1 + m_2$. The potential energy depends only on $r$, so the wave function splits into the motion of the centre of mass and the relative motion. The calculation is exact, not an approximation for $m_1 \ll m_2$.

**Mean values move classically.** For every state of the oscillator with a wave function that falls off fast enough

$$\frac{\mathrm d\langle x\rangle}{\mathrm dt} = \frac{\langle p\rangle}{\mu}$$

$$\frac{\mathrm d\langle p\rangle}{\mathrm dt} = -k\langle x\rangle$$

so $\langle x\rangle$ either oscillates with exactly the angular frequency $\omega$ or is at rest. In stationary states it is at rest. The shifted ground state from Problem 1 oscillates as a whole without changing its width; such states are called **coherent**.

**Completeness.** The functions $\psi_n$ form a complete orthonormal system: every square-integrable function can be expanded in them, with the series converging in the mean square. The ladder therefore covers all the states of the oscillator, not only the stationary ones.

## Preveri se

? Which statement about a harmonic oscillator with angular frequency $\omega$ is correct?
- The spacings between neighbouring levels grow with $n$.
~ This is true for the infinite well, where the energy is proportional to n². For the oscillator the spacings are equal.
- In the ground state the kinetic energy is zero, all the energy is potential.
~ The mean kinetic and potential energies are equal, each is ħω/4.
+ The spacing between neighbouring levels is $\hbar\omega$, and the lowest level lies $\frac{1}{2}\hbar\omega$ above the bottom.
- At a sufficiently low temperature the oscillator also gives up its zero-point energy.
~ There is no lower state, so it cannot give up its zero-point energy.
> $E_n = \hbar\omega(n + \frac{1}{2})$.

? The graph shows the probability density for the position of a harmonic oscillator in a stationary state. The spacing between neighbouring levels is $0.20\,\mathrm{eV}$. What is the energy of this state above the bottom of the potential energy, in electronvolts?
:::risba graf
opis: Probability density against dimensionless displacement. The curve is symmetric and has four peaks, the outer two are the highest. Between the peaks there are three zeros, the middle one at zero displacement.
x: -4 .. 4 | 1 | ξ
y: 0 .. 0,4 | 0,1 | density
f: 0,18806*(2*x^3 - 3*x)^2*exp(-x^2) | modra debelo
:::
= 0.70 | 0.01
~ 0.60 | You forgot the zero-point energy: add another half to the three quanta.
~ 0.90 | You counted the peaks; the quantum number of the oscillator is the number of zeros, 3.
~ 0.80 | You raised every level by a whole quantum; the bottom of the ladder is at half a quantum.
> Three zeros mean $n = 3$, so $E = 0.20 \cdot 3.5 = 0.70\,\mathrm{eV}$.

? A student predicts the vibration of $\mathrm{^2H^{35}Cl}$ from $2886\,\mathrm{cm^{-1}}$ for $\mathrm{^1H^{35}Cl}$ in the harmonic approximation: “(1) The force constant of the bond stays the same. (2) The wavenumber is proportional to $\sqrt{k/\mu}$. (3) The mass of the hydrogen doubles, so $\mu' = 2\mu$. (4) The result is $2886/\sqrt 2 \approx 2041\,\mathrm{cm^{-1}}$.” Where is the mistake?
- In step (1): deuterium has an additional neutron, so the bond is stiffer.
~ A neutron has no charge; the potential energy curve stays the same to a very good approximation.
- In step (2): the wavenumber is proportional to $\sqrt{\mu/k}$.
~ That is proportional to the period of vibration, not to the frequency.
+ In step (3): when the mass of the hydrogen doubles, the reduced mass increases by a factor of less than two.
- In step (4): the division should be by $2$.
~ The square root is correct, because the frequency is proportional to the square root of the reciprocal of the reduced mass.
> $\mu$ grows from $0.980$ to $1.904\,u$, by a factor of $1.944$. The correct prediction in this approximation is $2886 \cdot 0.717 \approx 2070\,\mathrm{cm^{-1}}$. The measured line is at approximately $2091\,\mathrm{cm^{-1}}$; the difference is due to anharmonicity. In the sketch the line for the parabola was at $2144\,\mathrm{cm^{-1}}$, because there we started with the harmonic wavenumber $2990\,\mathrm{cm^{-1}}$ and not with the measured line.

? Put the molecules of hydrogen chloride with different isotopes in order from the smallest to the largest zero-point energy of vibration. $\mathrm T$ is tritium, $\mathrm{^3H}$.
1. $\mathrm{T^{35}Cl}$
2. $\mathrm{D^{37}Cl}$
3. $\mathrm{D^{35}Cl}$
4. $\mathrm{H^{37}Cl}$
5. $\mathrm{H^{35}Cl}$
> The force constant is common to all, so a smaller reduced mass means a larger zero-point energy. The lighter atom has a strong effect, replacing the chlorine only a small one.

? A meter in an operating theatre uses infrared light to measure $\mathrm{CO_2}$ in exhaled air. Why can it not measure oxygen $\mathrm{O_2}$ in this way?
- Because the $\mathrm{O_2}$ molecule does not vibrate.
~ It does vibrate, even in the ground state. Its vibrations are detected by Raman spectroscopy.
- Because its force constant is too small.
~ The bond is in fact strong; the stiffness determines the position of the transition, not whether it absorbs light.
+ Because its electric dipole moment does not change during the vibration.
- Because all the oxygen molecules are in an excited vibrational state.
~ At body temperature almost all of them are in the ground state, from which absorption could take place.
> Because of symmetry the dipole moment of $\mathrm{O_2}$ is zero at every bond length. In $\mathrm{CO_2}$ it changes during the asymmetric stretch, although at equilibrium it is also zero.

:::simboli
\psi | wave function | | m^{-1/2}
\psi_n | normalised eigenfunction of the n-th level | | m^{-1/2}
\psi_{n-1}, \psi_{n+1} | eigenfunctions of the neighbouring levels | | m^{-1/2}
\psi_0 | ground state | \psi_0 \propto \mathrm e^{-\xi^2/2} | m^{-1/2}
V | potential energy | V = \frac{1}{2}kx^2 | J
k | force constant of the bond | k = \mu\omega^2 | N/m
k_{\mathrm H}, k_{\mathrm D} | rate constants for hydrogen and deuterium | |
x | displacement from the equilibrium position | x = r - r_0 | m
r | distance between the atoms | | m
\mu | reduced mass | \mu = \frac{m_1m_2}{m_1 + m_2} | kg
\mu' | reduced mass with the other isotope | | kg
\mu_{\mathrm H}, \mu_{\mathrm D} | reduced masses for hydrogen and deuterium | | kg
M | total mass | M = m_1 + m_2 | kg
m | mass of the particle | | kg
\omega | angular frequency | \omega = \sqrt{\frac{k}{\mu}} | s^{-1}
b | oscillator length | b = \sqrt{\frac{\hbar}{\mu\omega}} | m
\xi | dimensionless displacement | \xi = \frac{x}{b} | –
\varepsilon | dimensionless energy | \varepsilon = \frac{E}{\hbar\omega} | –
E | energy | | J
E_n | energy of the n-th level | E_n = \hbar\omega\left(n + \frac{1}{2}\right) | J
E_0 | zero-point energy | E_0 = \frac{1}{2}\hbar\omega | J
E_j | energy of the oscillator with a wall | | J
\Delta E_0 | difference of the zero-point energies | | J
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
h | Planck constant | | J\,s
\hat a | lowering operator | | –
\hat H | Hamiltonian | | J
n | quantum number | | –
j | index of the level next to the wall | | –
H_n | Hermite polynomial | | –
H_{n+1}, H_{n-1} | neighbouring Hermite polynomials | | –
p | momentum | | kg\,m/s
\sigma_x | standard deviation of position | | m
\sigma_p | standard deviation of momentum | | kg\,m/s
\tilde\nu | wavenumber | \tilde\nu = \frac{\Delta E}{hc} | cm^{-1}
\tilde\nu_e | harmonic wavenumber | | cm^{-1}
\tilde\nu_{\mathrm H}, \tilde\nu_{\mathrm D} | wavenumbers for hydrogen and deuterium | | cm^{-1}
\tilde\nu_{0\to v} | wavenumber of the transition from the ground state | | cm^{-1}
x_e | anharmonicity | | –
G | vibrational term (energy in wavenumbers) | | cm^{-1}
v | vibrational quantum number | | –
c | speed of light | | m/s
c_0 | overlap with the shifted ground state | c_0 = \mathrm e^{-d^2/(4b^2)} | –
d | shift of the equilibrium position | d = \frac{q\mathcal E}{m\omega^2} | m | upright: the sign for differentiation
I | given integral of the Gaussian function | | –
P | probability outside the turning points | | –
R | gas constant | | J\,mol^{-1}\,K^{-1}
T | temperature | | K
t | time | | s
e | base of natural logarithms | | –
:::

<<RACUN
odvod: -x*exp(-x^2/2) | x | (x^2-1)*exp(-x^2/2)
odvod: (1-x^2)*exp(-x^2/2) | x | (x^3-3*x)*exp(-x^2/2)
enako: -4+2*x*4*x+(2*x^2-1) | 5*(2*x^2-1)
enako: 2*x*(4*x^2-2)-4*(2*x) | 8*x^3-12*x
vrednost: 12*15.994915/(12+15.994915) | 6.8562
vrednost: 13.003355*15.994915/(13.003355+15.994915) | 7.1724
vrednost: 6.8562*1.660539*10^(-27)*(2*pi*2.99792458*10^10*2143.27)^2 | 1855.6
vrednost: 2143.27/2 | 1071.6
vrednost: 2143.27/(2*8065.54) | 0.13287
vrednost: 2143.27*sqrt(6.85621/7.17241) | 2095.5
vrednost: 2*pi*2.99792458*10^10*2143.27/10^14 | 4.0372
vrednost: exp(-1.4387769*2143.27/298.15)*10^5 | 3.22
vrednost: 2*sqrt(3)/sqrt(pi)*exp(-3)+0.01431 | 0.1116
vrednost: 2*pi*2.99792458*10^10*2886/10^14 | 5.436
vrednost: sqrt(1.0545718*10^(-34)/(0.97959*1.660539*10^(-27)*5.43623*10^14))*10^12 | 10.92
vrednost: 10.92/127*100 | 8.6
vrednost: (2*2886-5668)/2 | 52
vrednost: 2886+2*52 | 2990
vrednost: 3*2990-12*52 | 8346
vrednost: 2990^2/(4*52)/1000 | 42.981
vrednost: 2990/2-52/4 | 1482
vrednost: 42981.25-1482 | 41499
vrednost: 41499/8065.54 | 5.145
vrednost: 35748/8065.54 | 4.432
vrednost: 41499/35748 | 1.161
vrednost: 2990*sqrt(0.51438)-2*52*0.51438 | 2090.9
vrednost: 2145.16-2*27.18 | 2090.8
vrednost: 2900*sqrt(0.9297/1.7246) | 2129
vrednost: (2900-2129.3)/2*0.0119627 | 4.61
vrednost: exp(4.61/2.579) | 5.97
vrednost: 1.602*10^(-20)/(6.636*10^(-26)*(2*pi*10^6)^2)*10^9 | 6.115
vrednost: sqrt(1.0545718*10^(-34)/(6.636*10^(-26)*2*pi*10^6))*10^9 | 15.90
vrednost: 6.115^2/(2*15.90^2) | 0.0740
vrednost: 1855.6*(2169.8/2143.27)^2 | 1902
vrednost: exp(-0.0740) | 0.929
vrednost: 2/sqrt(pi) | 1.128
vrednost: pi^(-1/4)*exp(-1/2) | 0.4556
vrednost: sqrt(2)*0.45558 | 0.6443
vrednost: 0.64429-sqrt(1/2)*0.45558 | 0.3221
vrednost: sqrt(2/3)*(0.32214-0.64429) | -0.2630
vrednost: 0.2076/10.92 | 0.0190
vrednost: 0.20*3.5 | 0.70
vrednost: 2886*0.7172 | 2070
vrednost: 2990*sqrt(0.51438) | 2144
vrednost: 1.90441/0.97959 | 1.944
>>
