---
izvirnik: d24c5526f3e4
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An exam question: *A solution of the dye pinacyanol absorbs most strongly at a wavelength of $605\,\mathrm{nm}$. In the chain between the nitrogen atoms there are $8$ electrons that are not bound to any individual atom. Estimate the length of the path along which they can move.*

It looks as if some data are missing. What does the colour of a solution have to do with the length of a molecule? According to classical mechanics, nothing: an electron in a box can have any energy, so the box does not select a colour. In quantum mechanics, however, the length of the box alone determines the energies and hence the colour. In Example 2, one line of calculation will be enough for the answer.

The same calculation is used to design the layers in semiconductor lasers, and its continuation explains the microscope that can feel individual atoms.

## Razlaga

### What the classical picture lacks

You already know two facts. In the **photoelectric effect** light delivers its energy in portions $h\nu$. And a particle with momentum $p$ has a **de Broglie wavelength** $\lambda = h/p$, which is why a beam of electrons forms a diffraction pattern on a crystal.

But what if we send electrons through two slits so rarely that there is only one in the apparatus at a time? Before you read on, use the sketch to predict what will be on the screen after one, after ten and after a thousand electrons. Then close one slit and see what happens in the places that were dark before.

:::skica pika-za-piko/rezi
opis: Interactive sketch. Electrons with a wavelength of 50 pm pass one by one through two slits 250 nm apart, and a screen at a distance of 1.0 m records the hits. The student predicts what will be on the screen after 1, 10 and 1000 electrons. One electron leaves one dot, ten electrons leave ten dots with no visible pattern, and after a thousand electrons fringes with a spacing of 0.20 mm are visible. Then one slit is closed: there are no fringes, and there are more hits in the places that were dark before. The student can choose which slits are open and repeat the experiment with other electrons.
:::

That individual dots and fringes really do go together is shown by an experiment with a very weak electron beam, in which there is mostly at most one electron in the apparatus at a time. It was carried out in Bologna in the 1970s and at Hitachi in 1989; there the beam was split not by slits but by a charged filament. The electrons pass it on both sides, so the filament plays the same role as two slits. Each electron leaves a single dot on the screen, never a smeared-out patch. But out of thousands of dots interference fringes slowly emerge.

So an electron is not a wave in the sense of smeared-out matter, nor is it a classical little ball whose path we simply do not know. What behaves like a wave is something else: the quantity that determines the *probability* of a dot.

| | classical | quantum |
|---|---|---|
| state | $x$, $p$ | $\psi$ |
| prediction | outcome | probabilities |
| law | Newton's | wave equation |

### The wave function

We consider one particle of mass $m$ moving along the $x$ axis.

**Definition.** The state of a particle is described by a complex **wave function** $\psi(x, t)$. The probability that a measurement of position finds it between $a$ and $b$ is (the **Born rule**)

$$P(a \le x \le b) = \int_a^b \lvert\psi\rvert^2\,\mathrm dx$$

The quantity $\lvert\psi\rvert^2 = \psi^*\psi$ is the **probability density**; the asterisk denotes the complex conjugate, in which $\mathrm i$ is replaced by $-\mathrm i$. The particle is somewhere, so we require **normalisation**:

$$\int_{-\infty}^{\infty} \lvert\psi\rvert^2\,\mathrm dx = 1$$

This gives the unit: in one dimension $\psi$ has the unit $\mathrm{m^{-1/2}}$. For real $\alpha$ the number $\mathrm e^{\mathrm i\alpha} = \cos\alpha + \mathrm i\sin\alpha$ has absolute value $1$. The functions $\psi$ and $\mathrm e^{\mathrm i\alpha}\psi$ with constant $\alpha$ therefore give the same predictions, so they describe the same state. But the phase difference between two *terms* of a sum is measurable. With two open slits, $\psi$ on the screen is the sum of the contributions of the two slits: where they are in phase there is a bright fringe, where they cancel a dark one.

The function $\psi$ must be continuous. Its derivative is also continuous, except where the potential energy jumps to infinity.

### Operators and observables

The plane wave $\mathrm e^{\mathrm ikx}$ has wavelength $2\pi/k$, and hence, according to de Broglie, momentum $p = \hbar k$, where $\hbar = h/(2\pi)$. We obtain this number from the function by differentiation: $-\mathrm i\hbar\frac{\mathrm d}{\mathrm dx}\mathrm e^{\mathrm ikx} = \hbar k\,\mathrm e^{\mathrm ikx}$. We therefore assign to momentum an **operator**, a rule that assigns a function to a function:

$$\hat p = -\mathrm i\hbar\frac{\partial}{\partial x}$$

Position corresponds to multiplication by $x$. Energy corresponds to the **Hamiltonian**, which we obtain from the classical energy $\frac{p^2}{2m} + V(x)$:

$$\hat H = -\frac{\hbar^2}{2m}\frac{\partial^2}{\partial x^2} + V(x)$$

**Definition.** An operator $\hat A$ is **Hermitian** if $\int \varphi^*\hat A\psi\,\mathrm dx = \int (\hat A\varphi)^*\psi\,\mathrm dx$ holds for all admissible functions $\varphi$ and $\psi$. Admissible functions are those that can be normalised, satisfy the boundary conditions of the problem, and to which $\hat A$ assigns a function that can also be normalised. A number $a$ and an admissible function $\psi \neq 0$ are its **eigenvalue** and **eigenfunction** if $\hat A\psi = a\psi$.

We describe measurable quantities (**observables**) by Hermitian operators. The reason is a theorem.

**Theorem.** The eigenvalues of a Hermitian operator are real. Normalised eigenfunctions belonging to two different eigenvalues are orthogonal: $\int \psi_1^*\psi_2\,\mathrm dx = 0$.

**Proof.** Let $\hat A\psi_1 = a_1\psi_1$ and $\hat A\psi_2 = a_2\psi_2$. Into the definition we substitute $\varphi = \psi_1$ and $\psi = \psi_2$: on the left we get $a_2\int\psi_1^*\psi_2\,\mathrm dx$, on the right $a_1^*\int\psi_1^*\psi_2\,\mathrm dx$. If $\psi_2 = \psi_1$, the integral equals $1$ and $a_1 = a_1^*$ follows. If the eigenvalues are different, $(a_2 - a_1)\int\psi_1^*\psi_2\,\mathrm dx = 0$, so the integral is zero. $\blacksquare$

**Rules of measurement.** Let each eigenvalue $a_n$ have, up to a factor, a single normalised eigenfunction $\psi_n$, and let it be possible to write the normalised state as $\psi = \sum_n c_n\psi_n$.

- The possible outcomes are the eigenvalues $a_n$.
- The outcome $a_n$ is obtained with probability $\lvert c_n\rvert^2$, where $c_n = \int\psi_n^*\psi\,\mathrm dx$.
- Immediately after an ideal measurement with outcome $a_n$ the state is $\psi_n$.

The average of the outcomes over many identically prepared particles is the **expectation value**. In a normalised state it is

$$\langle A\rangle = \int \psi^*\hat A\psi\,\mathrm dx$$

The spread of the outcomes is measured by the standard deviation $\sigma_A = \sqrt{\langle A^2\rangle - \langle A\rangle^2}$. In an eigenstate $\sigma_A = 0$: every measurement gives the same result.

### The Schrödinger equation

How the state changes while we are not measuring is given by the **time-dependent Schrödinger equation**. It is a fundamental law that we do not derive; it is confirmed by experiments:

$$\mathrm i\hbar\frac{\partial\psi}{\partial t} = \hat H\psi$$

Let $V$ be independent of time. We try the product $\psi(x, t) = \psi(x)\,f(t)$ and divide by it:

$$\mathrm i\hbar\,\frac{f'(t)}{f(t)} = \frac{\hat H\psi(x)}{\psi(x)}$$

The left-hand side depends only on time, the right-hand side only on position. They can be equal only if both are the same constant $E$. The time part gives $f = \mathrm e^{-\mathrm iEt/\hbar}$, and the spatial part the **time-independent Schrödinger equation**

$$-\frac{\hbar^2}{2m}\frac{\mathrm d^2\psi}{\mathrm dx^2} + V(x)\,\psi = E\psi$$

This is an eigenvalue equation for the energy. In the state $\psi_n(x)\,\mathrm e^{-\mathrm iE_nt/\hbar}$, $\lvert\psi\rvert^2$ is independent of time, so we call it a **stationary state**. The equation is linear, so a sum of such states is also a solution. In an infinite well, and in other systems with only discrete energies, every state can be written in this way:

$$\psi(x, t) = \sum_n c_n\psi_n(x)\,\mathrm e^{-\mathrm iE_nt/\hbar}$$

The phases of terms with different energies drift apart, so the density can change with time, as Example 3 shows.

### A particle in an infinite potential well

Let $V = 0$ for $0 < x < L$ and $V = \infty$ elsewhere. Outside the well $\psi = 0$, and by continuity also $\psi(0) = \psi(L) = 0$. Inside,

$$\psi'' = -k^2\psi$$

$$k^2 = \frac{2mE}{\hbar^2}$$

**Derivation.**

1. *The energy is positive.* We multiply the time-independent equation by $\psi^*$ and integrate by parts. The boundary term vanishes, leaving $E = \frac{\hbar^2}{2m}\int_0^L\lvert\psi'\rvert^2\,\mathrm dx$. The integral would be zero only for constant $\psi$, but because of the edges that is equal to zero and does not describe a particle.
2. *The general solution* is $\psi = A\sin kx + B\cos kx$. From $\psi(0) = 0$ it follows that $B = 0$.
3. *The other edge:* $A\sin kL = 0$ with $A \neq 0$, so $kL = n\pi$, $n = 1, 2, 3, \dots$ A negative $n$ only changes the sign of $\psi$, so it does not give a new state.
4. *Normalisation:* $A^2\int_0^L\sin^2\frac{n\pi x}{L}\,\mathrm dx = A^2\frac{L}{2} = 1$.

$$\psi_n(x) = \sqrt{\frac{2}{L}}\,\sin\frac{n\pi x}{L}$$

$$E_n = \frac{\hbar^2\pi^2n^2}{2mL^2} = \frac{h^2n^2}{8mL^2}$$

$\blacksquare$

The energy is **quantised** because the wave function must fit *both* edges; a free particle has no such restriction. For an electron in a well with $L = 1\,\mathrm{nm}$ we have $E_1 = 0.376\,\mathrm{eV}$.

Compare the density with the classical one. A little ball bouncing between the walls without friction is, at a random moment, equally likely to be anywhere. Before you move the slider, predict how many zeros the density has between the walls for $n = 4$, and what happens for large $n$.

:::risba graf
opis: Probability density in the well between x = 0 and x = L for the state n = {n}, in units of 1/L. The curve has {n} equally high peaks of height 2 and is zero at the edges. The horizontal dashed line at 1 is the classical density. At the initial value n = 2 the peaks are at one quarter and three quarters of the well, with a zero in the middle.
x: 0 .. 1 | 0,25 | x/L
y: 0 .. 2,4 | 0,5 | density · L
drsnik: n | 1 .. 12 | 1 | 2 | quantum number n
f: 2*(sin(n*pi*x))^2 | modra debelo
f: 1 | oranžna črtkano
podnapis: Density for n = {n} and the classical value (dashed)
:::

For large $n$ the peaks are so close together that an instrument with a given resolution detects only the average, and that is the classical value.

:::premisli
An electron in an infinite well is in the state $n = 2$. In the middle of the well the probability density is zero. How does it get from the left half to the right if it is never in the middle?
---
The question assumes that the electron travels along a path from left to right. The state $n = 2$ contains no such path; it determines only the probabilities for the outcome of a position measurement. The function $\psi_2$ is non-zero on both halves at all times; the zero in the middle is the same phenomenon as a dark fringe in interference. A state in which the electron would certainly be in the left half is a different one: in the whole well it is not stationary, and it is made up of several eigenfunctions.
:::

### The uncertainty principle

**Theorem (Heisenberg).** For the standard deviations of position and momentum in the same state,

$$\sigma_x\sigma_p \ge \frac{\hbar}{2}$$

if both are finite and $\psi$ falls to zero at the edges of the region. The proof is in the section “More precisely”.

What does the statement say? We prepare many particles in the *same* state. On half of them we measure position, on the other half momentum, each particle being measured once. The widths of the two distributions are $\sigma_x$ and $\sigma_p$. No particle was measured twice, and the instruments can be arbitrarily good. The inequality is therefore a property of the *state*, not of clumsiness in measuring. It is true that a measurement in general changes the state, but that is a different statement.

Let us check it for the well. By symmetry $\langle x\rangle = L/2$ and $\langle p\rangle = 0$. Since $V = 0$ in the well, $\langle p^2\rangle = 2mE_n$, and so $\sigma_p = \frac{n\pi\hbar}{L}$. The integral with $x^2$ gives

$$\sigma_x = L\sqrt{\frac{1}{12} - \frac{1}{2n^2\pi^2}}$$

For $n = 1$ the product is $0.568\,\hbar$, and for $n = 2$ it is already $1.670\,\hbar$. This also explains the **zero-point energy** $E_1 > 0$: in the well $\sigma_x$ is limited, so $\sigma_p$, and with it $\langle p^2\rangle$, cannot be zero. A narrower well means a higher lowest energy.

### A barrier that leaks

At the point $x = 0$ a free particle meets a barrier of height $V_0$ and thickness $d$; in front of it and behind it $V = 0$. The particle has energy $E < V_0$. Classically it bounces back. In the barrier, however, the time-independent equation is $\psi'' = \kappa^2\psi$ with

$$\kappa = \frac{\sqrt{2m(V_0 - E)}}{\hbar}$$

The solutions are exponential functions, not zero. If the barrier has a finite thickness, the wave function on the other side is not zero. This phenomenon is **tunnelling**. From the continuity of $\psi$ and $\psi'$ at both edges we obtain the **transmission coefficient**, the fraction of the beam that gets across:

$$T = \left[1 + \frac{V_0^2\sinh^2\kappa d}{4E(V_0 - E)}\right]^{-1}$$

Here $\sinh u = \frac{1}{2}(\mathrm e^u - \mathrm e^{-u})$.

For a thick barrier ($\kappa d \gg 1$) we have $\sinh^2\kappa d \approx \frac{1}{4}\mathrm e^{2\kappa d}$, the 1 in the bracket is negligible, and

$$T \approx \frac{16E(V_0 - E)}{V_0^2}\,\mathrm e^{-2\kappa d}$$

The particle does not lose energy in this process, nor does it “borrow” any: the whole function belongs to a single energy $E$. Only the probability density falls.

:::premisli
An electron and a proton with the same energy $E$ arrive at identical barriers of height $V_0 > E$. The barrier is thick for both. Which is more likely to get through, and why?
---
The electron. The transmission coefficient of a thick barrier of thickness $d$ falls as $\mathrm e^{-2\kappa d}$, where $\kappa = \sqrt{2m(V_0 - E)}/\hbar$. The exponent $2\kappa d$ is therefore proportional to the square root of the mass, and since the proton's mass is about $1836$ times greater, its exponent is about $43$ times greater. For an electron with $2\kappa d = 5$ the exponential factor is about $7 \cdot 10^{-3}$, for a proton about $10^{-93}$. Even so, protons also tunnel if the barrier is thin and low enough, for example in hydrogen transfer in some enzymes.
:::

### The well in two and three dimensions

Let the particle be confined in a cuboid with sides $L_x$, $L_y$, $L_z$ and infinitely high walls. The potential energy inside is zero, so the trial solution $\psi = X(x)\,Y(y)\,Z(z)$ separates the equation into three one-dimensional ones. The wave function is a product of three sines, and the energies add up:

$$E = \frac{h^2}{8m}\left(\frac{n_x^2}{L_x^2} + \frac{n_y^2}{L_y^2} + \frac{n_z^2}{L_z^2}\right)$$

**Definition.** A level is $g$-fold **degenerate** if the largest number of linearly independent eigenfunctions belonging to it is $g$.

In a one-dimensional well there is no degeneracy. In a cube with side $L$ and $E_1 = \frac{h^2}{8mL^2}$, however, triples that differ only in order give the same energy:

| $(n_x, n_y, n_z)$ | $E/E_1$ | $g$ |
|---|---|---|
| $(1, 1, 1)$ | $3$ | $1$ |
| $(2, 1, 1)$ | $6$ | $3$ |
| $(2, 2, 1)$ | $9$ | $3$ |
| $(3, 1, 1)$ | $11$ | $3$ |
| $(2, 2, 2)$ | $12$ | $1$ |

The reason is symmetry: a cube rotated by $90^\circ$ cannot be distinguished from the original one. If we stretch one side, the $(2, 1, 1)$ level splits. More rarely, two different sums coincide by chance, for example $5^2 + 1^2 + 1^2 = 3^2 + 3^2 + 3^2 = 27$.

## Rešeni primeri

In the examples $h = 6.62607 \cdot 10^{-34}\,\mathrm{J\,s}$, $\hbar = 1.05457 \cdot 10^{-34}\,\mathrm{J\,s}$, the mass of the electron is $m_e = 9.10938 \cdot 10^{-31}\,\mathrm{kg}$, $c = 2.99792 \cdot 10^8\,\mathrm{m/s}$ and $1\,\mathrm{eV} = 1.60218 \cdot 10^{-19}\,\mathrm J$. From these follows a handy relation for the electron: $\dfrac{h^2}{8m_eL^2} = \dfrac{0.37603\,\mathrm{eV\,nm^2}}{L^2}$. For photons $hc = 1239.84\,\mathrm{eV\,nm}$.

### Example 1 (easier): where is the electron

An electron is in an infinite well of width $1.00\,\mathrm{nm}$. What is the probability that a measurement finds it in the left third of the well if it is in the state $n = 1$, $n = 2$ or $n = 3$? What is the corresponding energy?

**Podatki:** $L = 1.00\,\mathrm{nm}$, $n = 1, 2, 3$, region $0 \le x \le L/3$
**Iščemo:** $P_n$, $E_n$

:::formula
$P_n = \displaystyle\int_0^{L/3}\frac{2}{L}\sin^2\frac{n\pi x}{L}\,\mathrm dx$, $\quad E_n = \dfrac{h^2n^2}{8m_eL^2}$
:::

**Rešitev:**

1. We write the square of the sine as $\sin^2u = \frac{1}{2}(1 - \cos 2u)$, because we can integrate a cosine straight away.
2. We get $P_n = \dfrac{1}{3} - \dfrac{1}{2\pi n}\sin\dfrac{2\pi n}{3}$. The first term is the classical prediction, the second the quantum correction.
3. For $n = 1$: $P_1 = \frac{1}{3} - \frac{0.8660}{2\pi} \approx 0.196$, because the density is greatest in the middle.
4. For $n = 2$: $P_2 = \frac{1}{3} + \frac{0.8660}{4\pi} \approx 0.402$, because there is a peak at $L/4$.
5. For $n = 3$ we have $\sin 2\pi = 0$ and $P_3 = \frac{1}{3}$: there is exactly one peak in each third.
6. Energies: $E_1 \approx 0.376$, $E_2 = 4 \cdot 0.37603 \approx 1.504$ and $E_3 = 9 \cdot 0.37603 \approx 3.384$ (in $\mathrm{eV}$).
7. Answer: the probabilities are $19.6\,\%$; $40.2\,\%$ and $33.3\,\%$, and the energies are $0.376$; $1.504$ and $3.384\,\mathrm{eV}$.

### Example 2: the dye from the introduction

Pinacyanol in ethanol absorbs most strongly at about $605\,\mathrm{nm}$. The chain between the nitrogen atoms has $6$ bonds and $8$ delocalised electrons. Treat the electrons as independent particles in an infinite well, with at most two in each level. (a) What is the length of the well? (b) Compare it with the length of the chain, taking $0.139\,\mathrm{nm}$ for a bond, which is the length of a bond in benzene. (c) What happens to the wavelength if we lengthen the chain by two carbon atoms and two electrons?

**Podatki:** $\lambda = 605\,\mathrm{nm}$, $N = 8$, $6$ bonds of $0.139\,\mathrm{nm}$ each
**Iščemo:** $L$, the comparison, $\lambda'$

:::formula
$\dfrac{hc}{\lambda} = E_{N/2 + 1} - E_{N/2} = \dfrac{h^2}{8m_eL^2}(N + 1)$ $\;\Rightarrow\;$ $L = \sqrt{\dfrac{(N + 1)h\lambda}{8m_ec}}$
:::

**Rešitev:**

1. Eight electrons occupy the levels up to $n = 4$. The photon with the lowest energy raises an electron from the fourth to the fifth level, and the difference of the squares is $25 - 16 = 9$.
2. The photon energy is $hc/\lambda \approx 2.049\,\mathrm{eV}$.
3. (a) $L^2 = \dfrac{9 \cdot 0.37603}{2.0493} \approx 1.651$ (in $\mathrm{nm^2}$), so $L \approx 1.285\,\mathrm{nm}$.
4. (b) The chain measures $6 \cdot 0.139 = 0.834$ (in nanometres). The well is $0.45\,\mathrm{nm}$ longer: the ends of the molecule are not infinite walls, and the electrons also extend into the rings next to the nitrogens.
5. (c) The well lengthens by two bonds to $1.285 + 0.278 = 1.563$ (in nanometres), $N = 10$, and the difference of the squares is $36 - 25 = 11$. The energy is $\dfrac{11 \cdot 0.37603}{1.563^2} \approx 1.693$ (in $\mathrm{eV}$), which corresponds to about $732\,\mathrm{nm}$.
6. Answer: the electrons move along a path about $1.29\,\mathrm{nm}$ long. For a longer chain the model predicts a shift towards the red. The length $L$ is fitted here to a single value, so only the prediction in (c) is a test of the model.

### Example 3 (exam level): a state that oscillates

An electron in a well with $L = 1.00\,\mathrm{nm}$ is in the state $\psi = \frac{1}{\sqrt 2}(\psi_1 + \psi_2)$ at $t = 0$. (a) Which energies can we measure, with what probability, and what are $\langle E\rangle$ and $\sigma_E$? (b) Calculate $\langle x\rangle$ as a function of time and the period of oscillation. (c) What is the probability at $t = 0$ that the electron is in the left half?

**Podatki:** $c_1 = c_2 = \frac{1}{\sqrt 2}$, $E_1 = 0.37603\,\mathrm{eV}$, $E_2 = 4E_1$, $L = 1.00\,\mathrm{nm}$
**Iščemo:** $\langle E\rangle$, $\sigma_E$, $\langle x\rangle(t)$, $t_0$, $P$

:::formula
$\langle E\rangle = \sum_n\lvert c_n\rvert^2E_n$, $\quad \omega = \dfrac{E_2 - E_1}{\hbar}$, $\quad \displaystyle\int_0^Lx\,\psi_1\psi_2\,\mathrm dx = -\frac{16L}{9\pi^2}$
:::

**Rešitev:**

1. (a) The outcomes are $E_1$ and $E_2$, each with probability $\frac{1}{2}$. The average is $\langle E\rangle = 2.5E_1 \approx 0.940\,\mathrm{eV}$; no single measurement gives this value.
2. Both outcomes are $1.5E_1$ away from the average, so $\sigma_E = 1.5E_1 \approx 0.564\,\mathrm{eV}$.
3. (b) Each term acquires its own phase. In $\lvert\psi\rvert^2$ the overall phase drops out and the difference remains:
   $$\lvert\psi\rvert^2 = \tfrac{1}{2}\psi_1^2 + \tfrac{1}{2}\psi_2^2 + \psi_1\psi_2\cos\omega t$$
4. The first two terms are symmetric about the middle and together contribute $L/2$. The mixed term gives
   $$\langle x\rangle = \frac{L}{2} - \frac{16L}{9\pi^2}\cos\omega t$$
5. The amplitude is $\frac{16}{9\pi^2} \approx 0.180$ (in units of $L$), that is, $0.18\,\mathrm{nm}$.
6. The period of oscillation is $t_0 = \dfrac{h}{E_2 - E_1} = \dfrac{h}{3E_1} \approx 3.67 \cdot 10^{-15}\,\mathrm s$.
7. (c) The first two terms together give $\frac{1}{2}$. The mixed one: $\int_0^{L/2}\psi_1\psi_2\,\mathrm dx = \frac{4}{3\pi}$, so $P = \frac{1}{2} + \frac{4}{3\pi} \approx 0.924$.
8. Answer: the energy is $0.376$ or $1.504\,\mathrm{eV}$, the average is $0.940\,\mathrm{eV}$. The centroid of the density oscillates with amplitude $0.18\,\mathrm{nm}$ and period $3.67\,\mathrm{fs}$; at the start the electron is in the left half with probability $92\,\%$. In either of the two states on its own the density would be at rest.

### Example 4: your turn – a tip that feels atoms

In a scanning tunnelling microscope electrons tunnel through a vacuum gap between a metal tip and the sample. The barrier is $4.5\,\mathrm{eV}$ higher than the energy of the electrons (a chosen value, typical of metals). The current is proportional to $\mathrm e^{-2\kappa d}$. By what factor does it increase if the tip moves $0.100\,\mathrm{nm}$ closer? What change in distance corresponds to a $1$ per cent change in the current?

**Podatki:** $V_0 - E = 4.5\,\mathrm{eV}$, $\Delta d = 0.100\,\mathrm{nm}$, change in current $1\,\%$
**Iščemo:** the ratio of the currents, $\delta$

:::formula
$\kappa = \dfrac{\sqrt{2m_e(V_0 - E)}}{\hbar}$, $\quad \dfrac{I'}{I} = \mathrm e^{2\kappa\,\Delta d}$
:::

**Rešitev:**

1. The height of the barrier is $4.5 \cdot 1.60218 \cdot 10^{-19} \approx 7.2098 \cdot 10^{-19}$ (in joules). The numerator is $\sqrt{2 \cdot 9.10938 \cdot 10^{-31} \cdot 7.2098 \cdot 10^{-19}} \approx 1.1461 \cdot 10^{-24}$, so $\kappa \approx 1.087 \cdot 10^{10}\,\mathrm{m^{-1}} = 10.87\,\mathrm{nm^{-1}}$.
2. Continue on your own: calculate the ratio of the currents and the distance $\delta$ for which the current changes by $1\,\%$.

:::premisli
The current in a scanning tunnelling microscope is proportional to $\mathrm e^{-2\kappa d}$, where $\kappa = 10.87\,\mathrm{nm^{-1}}$ and $d$ is the width of the gap. By what factor does the current increase if the tip moves $0.100\,\mathrm{nm}$ closer, and what displacement increases it by $1\,\%$?
---
The ratio is $\mathrm e^{2 \cdot 10.87 \cdot 0.100} = \mathrm e^{2.174} \approx 8.8$. For $1\,\%$ we have $2\kappa\delta = \ln 1.01$, so $\delta \approx 4.6 \cdot 10^{-4}\,\mathrm{nm}$, slightly less than half a thousandth of a nanometre. The microscope is so sensitive because the current depends exponentially on the distance; with a sufficiently sharp tip, most of it flows through the atom closest to the sample.
:::

## Pogoste napake

- **“An electron is a wave smeared out over the well.”** When we measure position, we find the whole electron in one place, never half the charge. It is the probability that is smeared out. Each dot on the screen is one electron; the fringes arise from many.
- **“Uncertainty is the result of poor instruments or of the disturbance caused by measuring.”** There is no instrument in the inequality $\sigma_x\sigma_p \ge \hbar/2$. The standard deviations are properties of the state, and we obtain them even if we measure position and momentum on different, identically prepared particles.
- **“A measurement of energy gives the expectation value.”** A single measurement gives one of the eigenvalues. The expectation value is the average of many and can be a number that no measurement gives.
- **“The lowest state has $n = 0$ and zero energy.”** For $n = 0$, $\psi$ is zero everywhere and does not describe a particle. Being at rest in the classical sense would require $\sigma_x = 0$ and $\sigma_p = 0$ at the same time.
- **“To tunnel, a particle borrows energy, so it comes through slower.”** The energy is the same on both sides. What is smaller is the amplitude, and so the probability, not the speed.

## Povzetek

- **The Born rule:** $\lvert\psi\rvert^2$ is the probability density for position, $\int\lvert\psi\rvert^2\,\mathrm dx = 1$.
- **Observables** are Hermitian operators; the possible outcomes are their eigenvalues, and the outcome $a_n$ has probability $\lvert c_n\rvert^2$.
- **The expectation value** is the average of the outcomes: $\langle A\rangle = \int\psi^*\hat A\psi\,\mathrm dx$.
- **The Schrödinger equation:**

$$\mathrm i\hbar\frac{\partial\psi}{\partial t} = \hat H\psi$$

- **A stationary state** satisfies $\hat H\psi = E\psi$; its density does not change with time.
- **The infinite well:**

$$E_n = \frac{h^2n^2}{8mL^2}$$

- **Uncertainty** is a property of the state:

$$\sigma_x\sigma_p \ge \frac{\hbar}{2}$$

- **Tunnelling:** for a thick barrier the transmission coefficient is proportional to $\mathrm e^{-2\kappa d}$; the energy does not change.
- **Degeneracy:** in a cube the first excited level has three states, because the sides are equal.

## Za izpit

You must be able to explain:

- the Born rule, and the normalisation and continuity of the wave function;
- the definition of a Hermitian operator and the proof that its eigenvalues are real and that eigenfunctions belonging to different eigenvalues are orthogonal;
- how separation of variables leads from the time-dependent to the time-independent equation, and why the density of a stationary state is constant;
- the complete derivation of the energies and wave functions in an infinite well;
- the precise meaning of the uncertainty principle and what is *not* meant by it;
- how tunnelling depends on the mass and on the height and thickness of the barrier.

### Task 1

We describe a gallium arsenide quantum dot as a cube with side $10.0\,\mathrm{nm}$ and infinitely high walls. An electron in the crystal behaves as if it had the mass $m^* = 0.067\,m_e$. The dimensions are made up. (a) Calculate the energies of the first three levels, measured from the bottom of the well, and their degeneracies. (b) What wavelength does the electron absorb in the transition from the lowest level to the next? (c) We lengthen one side to $11.0\,\mathrm{nm}$. How does the second level split, and what is now the longest wavelength of a transition from the ground state?

**Rešitev:**

1. (a) The unit of energy is $\varepsilon = \dfrac{h^2}{8m^*L^2} = \dfrac{0.37603}{0.067 \cdot 100} \approx 0.05612$ (in $\mathrm{eV}$).
2. The levels are $3\varepsilon \approx 168.4\,\mathrm{meV}$ ($g = 1$), $6\varepsilon \approx 336.7\,\mathrm{meV}$ ($g = 3$) and $9\varepsilon \approx 505.1\,\mathrm{meV}$ ($g = 3$).
3. (b) The difference is $3\varepsilon \approx 168.4\,\mathrm{meV}$, so $\lambda = \dfrac{1239.84}{0.16837} \approx 7364$ (in nanometres), in the infrared.
4. (c) Let the lengthened side be $x$. Its term is multiplied by $r = 10^2/11^2 \approx 0.8264$.
5. Ground state: $(2 + r)\varepsilon \approx 158.6\,\mathrm{meV}$.
6. State $(2, 1, 1)$: $(2 + 4r)\varepsilon \approx 297.8\,\mathrm{meV}$. States $(1, 2, 1)$ and $(1, 1, 2)$: $(5 + r)\varepsilon \approx 327.0\,\mathrm{meV}$. The sides $y$ and $z$ are still equal, so this level remains doubly degenerate.
7. The smallest difference is $3r\varepsilon \approx 139.1\,\mathrm{meV}$, and the wavelength is about $8.91\,\mathrm{\mu m}$.
8. Answer: the triply degenerate level splits into a single one at $297.8\,\mathrm{meV}$ and a double one at $327.0\,\mathrm{meV}$; the first absorption shifts from $7.36$ to $8.91\,\mathrm{\mu m}$.

### Task 2

A particle in an infinite well is in the state $\psi(x) = Ax(L - x)$ for $0 \le x \le L$ at $t = 0$. (a) Determine the positive constant $A$. (b) Calculate $\langle E\rangle$ and compare it with $E_1$. (c) With what probability does a measurement of energy give $E_1$? (d) Check the uncertainty principle. (e) A student calculates $\hat H\hat H\psi = 0$ and concludes that $\langle E^2\rangle = 0$. What is wrong, and what is $\langle E^2\rangle$?

**Rešitev:**

1. (a) $\int_0^Lx^2(L - x)^2\,\mathrm dx = \dfrac{L^5}{30}$, so $A = \sqrt{30/L^5}$.
2. (b) The second derivative is $\psi'' = -2A$, so $\hat H\psi = \dfrac{\hbar^2A}{m}$. Hence
   $$\langle E\rangle = \frac{\hbar^2A^2}{m}\int_0^Lx(L - x)\,\mathrm dx = \frac{\hbar^2}{m}\cdot\frac{30}{L^5}\cdot\frac{L^3}{6} = \frac{5\hbar^2}{mL^2}$$
3. Since $E_1 = \dfrac{\pi^2\hbar^2}{2mL^2}$, $\langle E\rangle/E_1 = 10/\pi^2 \approx 1.013$. The average cannot be below the lowest eigenvalue.
4. (c) Integrating by parts twice we get $\int_0^Lx(L - x)\sin\frac{\pi x}{L}\,\mathrm dx = \dfrac{4L^3}{\pi^3}$. Therefore
   $$c_1 = \sqrt{\frac{2}{L}}\sqrt{\frac{30}{L^5}}\cdot\frac{4L^3}{\pi^3} = \frac{8\sqrt{15}}{\pi^3}$$
5. The probability is $c_1^2 = \dfrac{960}{\pi^6} \approx 0.9986$.
6. (d) $\langle x^2\rangle = \dfrac{30}{L^5}\int_0^Lx^4(L - x)^2\,\mathrm dx = \dfrac{2L^2}{7}$, so $\sigma_x^2 = \dfrac{2L^2}{7} - \dfrac{L^2}{4} = \dfrac{L^2}{28}$. The function is real, so $\langle p\rangle = 0$ and $\sigma_p^2 = 2m\langle E\rangle = \dfrac{10\hbar^2}{L^2}$.
7. The product is $\sigma_x\sigma_p = \hbar\sqrt{10/28} \approx 0.598\,\hbar$, more than $\hbar/2$.
8. (e) The function $\hat H\psi$ is constant in the well and is not zero at the edges. It is therefore not in the set of admissible functions, and we may not use Hermiticity with it; inside the well, $\hat H\hat H\psi$ overlooks the jumps at the walls. The correct calculation is
   $$\langle E^2\rangle = \int_0^L\lvert\hat H\psi\rvert^2\,\mathrm dx = \frac{\hbar^4A^2L}{m^2} = \frac{30\hbar^4}{m^2L^4}$$
9. Answer: $A = \sqrt{30/L^5}$, $\langle E\rangle = 1.013E_1$, the probability of $E_1$ is $99.86\,\%$, and the product of the deviations is $0.598\,\hbar$. From $\langle E^2\rangle$ and $\langle E\rangle^2 = 25\hbar^4/(m^2L^4)$ it follows that $\sigma_E = \sqrt 5\,\hbar^2/(mL^2)$: the state is similar to $\psi_1$, but it is not an eigenstate.

### Task 3

a) Write down the definition of a Hermitian operator and prove that its eigenvalues are real. b) Show that the operator $\hat p = -\mathrm i\hbar\frac{\mathrm d}{\mathrm dx}$ is Hermitian on differentiable functions that are equal to zero at the edges of the well. c) Decide, with reasons, whether this is true: “In the state $\psi_1$ in the well $\langle p\rangle = 0$ and the density does not change with time, so the particle is at rest.”

**Rešitev:**

1. a) $\int\varphi^*\hat A\psi\,\mathrm dx = \int(\hat A\varphi)^*\psi\,\mathrm dx$ for all admissible $\varphi$, $\psi$. For a normalised eigenfunction with $\hat A\psi = a\psi$ we substitute $\varphi = \psi$: the left-hand side is $a$, the right-hand side $a^*$, so $a$ is real.
2. b) We integrate by parts: $\int_0^L\varphi^*(-\mathrm i\hbar\psi')\,\mathrm dx = -\mathrm i\hbar\left[\varphi^*\psi\right]_0^L + \mathrm i\hbar\int_0^L(\varphi^*)'\psi\,\mathrm dx$.
3. The boundary term is zero. The remainder is $\int_0^L(-\mathrm i\hbar\varphi')^*\psi\,\mathrm dx$, because conjugation reverses the sign of $\mathrm i$. This is the definition of Hermiticity. Without the condition at the edges the conclusion does not hold in general.
4. c) The statement is false. The average $\langle p\rangle$ is zero because the two directions are equally likely. The kinetic energy, however, is $\langle p^2\rangle/(2m) = E_1 > 0$, and $\sigma_p = \pi\hbar/L$. To be at rest, the particle would need $\langle p^2\rangle = 0$.

## Drugače: Na sliki

The graph shows the probability density for tunnelling through a barrier twice as high as the energy of the particle. We measure length in units of $1/\kappa$, and the barrier extends from $0$ to $1.5$. The beam comes from the left.

:::risba graf
opis: Probability density in tunnelling. To the left of the barrier the curve oscillates strongly between almost 0 and 3.6. In the barrier, between x = 0 and x = 1.5, it falls smoothly from 1.8 to 0.18. To the right of the barrier there is a straight line at 0.18, without oscillation.
x: -6 .. 6 | 1 | x · κ
y: 0 .. 4 | 1 | density
črta: 0; 0 -> 0; 3,3 -> 1,5; 3,3 -> 1,5; 0 | siva črtkano
f: 0,1807*(10,068 - 10,018*sin(2*x)) | modra debelo | -6 .. 0
f: 0,1807*(exp(2*(x-1,5)) + exp(-2*(x-1,5)))/2 | modra debelo | 0 .. 1,5
f: 0,1807 | modra debelo | 1,5 .. 5,4
napis: 1,9; 3,65 | barrier | sredina
napis: 3; 0,55 | transmitted | sredina
podnapis: Density (the incident wave has density 1)
:::

Read the picture part by part:

- **On the left** the incident and reflected waves add up to an almost perfect standing wave. The minima are not exactly zero, because the reflected wave is slightly weaker.
- **In the barrier** the density falls, and at the first edge it is non-zero. With an infinite wall it would be zero there.
- **On the right** there is a single wave travelling away. Its *function* still oscillates with the same wavelength as on the left, but the density is flat. The height of the line is simply the transmission coefficient, $T \approx 0.18$.

The same wavelength on both sides means the same momentum and energy. Fewer particles get through, not weaker particles.

## Drugače: Uporaba v stroki

**Dye chemistry.** A longer conjugated chain means a longer well and absorption at longer wavelengths. Example 2 is a rough version of the model that chemists use to estimate the direction of the shift before they embark on a more accurate calculation. Dyes of this type are used to stain biological samples.

**Semiconductor lasers.** A layer of semiconductor a few nanometres thick between layers with a larger energy gap is a well in one direction. The thickness of the layer is used to set the energies of the levels and hence the wavelength. In reality the walls are only a few tenths of an electronvolt high, so the levels are lower than the infinite well predicts.

**Electronics.** In NAND flash memory, during writing, electrons tunnel through a thin oxide into an isolated layer. When there is no voltage, the barrier is thick for them, so the charge stays stored long after the power is switched off. In the smallest transistors, on the other hand, tunnelling through the insulator is a source of unwanted current.

**Microscopy.** A scanning tunnelling microscope moves its tip so that the current is constant and records its height. The image is not a photograph of atoms: the current depends on the height of the surface and on how many electron states are available there at the chosen voltage.

## Drugače: Bolj natančno

**Proof of the uncertainty principle.** Let $\psi$ be normalised, $a = \langle x\rangle$ and $b = \langle p\rangle$. For every real $\lambda$

$$I(\lambda) = \int\left\lvert(x - a)\psi + \lambda(\hbar\psi' - \mathrm ib\psi)\right\rvert^2\mathrm dx \ge 0$$

The expression in brackets is $\mathrm i(\hat p - b)\psi$, so the integral of the square of the second term gives $\lambda^2\sigma_p^2$, and that of the first $\sigma_x^2$. In the mixed term the part with $\mathrm ib$ drops out because it is purely imaginary. What remains is

$$\lambda\hbar\int(x - a)\left(\psi^*\psi' + \psi\,\psi^{*\prime}\right)\mathrm dx = \lambda\hbar\int(x - a)\frac{\mathrm d\lvert\psi\rvert^2}{\mathrm dx}\,\mathrm dx = -\lambda\hbar$$

In the last step we integrated by parts; here we need $(x - a)\lvert\psi\rvert^2$ to fall to zero at the edges. So $I(\lambda) = \sigma_x^2 - \hbar\lambda + \sigma_p^2\lambda^2 \ge 0$ for every $\lambda$. The discriminant must not be positive: $\hbar^2 - 4\sigma_x^2\sigma_p^2 \le 0$. $\blacksquare$

Equality holds exactly when the expression under the integral is zero for some $\lambda$. This is a linear first-order differential equation. On the whole axis its normalised solutions are, up to a constant phase, Gaussian functions

$$\psi(x) = \frac{1}{(2\pi\sigma_x^2)^{1/4}}\,\exp\left(-\frac{(x - a)^2}{4\sigma_x^2} + \frac{\mathrm ibx}{\hbar}\right)$$

**Where this $\hbar$ comes from.** Behind it is the **commutator**. For every differentiable $\psi$

$$[\hat x, \hat p]\,\psi = \hat x\hat p\,\psi - \hat p\hat x\,\psi = -\mathrm i\hbar x\psi' + \mathrm i\hbar(x\psi)' = \mathrm i\hbar\psi$$

So the order of the operations matters. For general observables $\sigma_A\sigma_B \ge \frac{1}{2}\lvert\langle[\hat A, \hat B]\rangle\rvert$ holds if all the expressions are defined. The condition is not a formality: for a particle on a ring, the angle and the angular momentum do not satisfy this inequality in its usual form, because the angle jumps at $2\pi$.

**Energy and time.** The relation $\Delta E\,\Delta t \ge \hbar/2$ is of a different kind, because in this theory time is not an operator. In it $\Delta t$ means the time in which the average of some quantity changes by one of its standard deviations. In Example 3 the range of energies is indeed connected with the rate of oscillation: a larger difference $E_2 - E_1$ means a shorter period.

## Preveri se

? What does the inequality $\sigma_x\sigma_p \ge \hbar/2$ say?
- A position-measuring instrument always kicks the particle and changes its momentum.
~ It is true that a measurement in general changes the state, but the inequality also holds if we measure position and momentum on different particles in the same state.
- The particle has an exact position and momentum, but our instruments are unable to read them.
~ There is nothing about instruments in the inequality; it holds however precise they are.
+ In no state are the distribution of outcomes for position and the distribution of outcomes for momentum both arbitrarily narrow.
- The product of the errors in a single measurement is exactly $\hbar/2$.
~ The quantities are standard deviations of many outcomes; equality holds only for Gaussian functions.
> The deviations describe the spread of the outcomes over many identically prepared particles.

? A beam of electrons with energy $1\,\mathrm{eV}$ arrives at a barrier $5\,\mathrm{eV}$ high and $0.5\,\mathrm{nm}$ thick. On both sides $V = 0$. Why do the electrons that get through still have energy $1\,\mathrm{eV}$?
- Because in the barrier they borrowed $4\,\mathrm{eV}$ and gave it back on the other side.
~ There is no borrowing in the calculation: the whole wave function belongs to the energy 1 eV, in the barrier too.
+ Because the beam is in a state with energy $1\,\mathrm{eV}$ on both sides; the barrier reduces only the amplitude.
- Because only those with energy above $5\,\mathrm{eV}$ got through, and they lost $4\,\mathrm{eV}$.
~ There are no such electrons in the beam; they all have 1 eV.
- In fact they do not have it; the energy falls exponentially in the barrier.
~ It is the probability density that falls exponentially, not the energy.
> The potential energy does not depend on time, so the energy is definite and the same everywhere. About $9 \cdot 10^{-5}$ of the electrons get through.

? The graph shows the probability density of an electron in an infinite well of width $2\,\mathrm{nm}$. In a well of width $1\,\mathrm{nm}$ the lowest energy would be $0.376\,\mathrm{eV}$. What is the energy of the electron in the graph, in electronvolts?
:::risba graf
opis: Probability density in a well between 0 and 2 nm. The curve has three equally high peaks with two zeros between them, and it is also zero at both edges.
x: 0 .. 2 | 0,5 | x (nm)
y: 0 .. 1,2 | 0,5 | density (1/nm)
f: (sin(1,5*pi*x))^2 | modra debelo
:::
= 0.846 | 0.006
~ 3.384 | The quantum number is right, but you forgot the width: a well twice as wide has energies four times smaller.
~ 1.504 | You counted all the zeros including the edges and got 4; the quantum number is the number of peaks, 3.
~ 0.282 | The energy grows with the square of the quantum number, not linearly.
> Three peaks mean $n = 3$, so $E = 0.376 \cdot 9/2^2 = 0.846\,\mathrm{eV}$.

? In the transition from the ground state to the first excited state, an electron in an infinite well absorbs light of wavelength $1500\,\mathrm{nm}$. Estimate the width of the well in nanometres, to two decimal places. For the electron $8m_ec/h = 3.297 \cdot 10^{12}\,\mathrm{m^{-1}}$.
= 1.17 | 0.02
~ 1.35 | You used the energy of the second level, not the difference between the levels: the squares are subtracted, 4 − 1 = 3.
~ 0.67 | You used the energy of the lowest level; the photon brings the difference, which is three times greater.
> $L = \sqrt{\dfrac{3h\lambda}{8m_ec}} = \sqrt{\dfrac{3 \cdot 1.5 \cdot 10^{-6}}{3.297 \cdot 10^{12}}} \approx 1.17 \cdot 10^{-9}$ (in metres).

? A particle is in a rectangular two-dimensional well that is twice as long in the $x$ direction as in the $y$ direction. Put the states $(n_x, n_y)$ in order from the lowest to the highest energy.
1. $(1, 1)$
2. $(2, 1)$
3. $(3, 1)$
4. $(1, 2)$
5. $(2, 2)$
> The energy is proportional to $n_x^2 + 4n_y^2$, that is, $5$, $8$, $13$, $17$ and $20$. Excitation in the longer direction costs less.

:::simboli
\psi | wave function | | m^{-1/2} | in one dimension
\psi' | derivative of the wave function with respect to position | | m^{-3/2}
\psi'' | second derivative of the wave function with respect to position | | m^{-5/2}
\psi_n | eigenfunction of the nth state | | m^{-1/2}
\psi_1, \psi_2 | eigenfunctions of the first two states | | m^{-1/2}
P | probability | P = \int_a^b\lvert\psi\rvert^2\,\mathrm dx | –
P_n | probability in the nth state | | –
a, b | limits of the region | | m | in the proof of the uncertainty principle: averages of position and momentum
x | position | | m
t | time | | s
L | width of the well | | m
L_x, L_y, L_z | sides of the cuboid | | m
n | quantum number | | –
n_x, n_y, n_z | quantum numbers in the three directions | | –
N | number of electrons in the chain | | –
h | Planck constant | | J\,s
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
m | mass of the particle | | kg
m_e | mass of the electron | | kg
\hat p | momentum operator | \hat p = -\mathrm i\hbar\frac{\partial}{\partial x} | kg\,m/s
\hat x | position operator | | m
\hat H | Hamiltonian (energy operator) | | J
\hat A | operator of the observable A | |
A | normalisation constant or observable | |
V | potential energy | | J
V_0 | height of the barrier | | J
E | energy | | J
E_n | energy of the nth state | E_n = \frac{h^2n^2}{8mL^2} | J
E_1, E_2 | energies of the first two states | | J
E_{N/2} | highest occupied level | | J
f | time part of the solution | f = \mathrm e^{-\mathrm iEt/\hbar} | –
c_n | coefficient in the expansion in eigenfunctions | c_n = \int\psi_n^*\psi\,\mathrm dx | –
c_1 | coefficient of the first eigenfunction | | –
k | wavenumber | k = \frac{\sqrt{2mE}}{\hbar} | m^{-1}
\kappa | decay constant in the barrier | \kappa = \frac{\sqrt{2m(V_0 - E)}}{\hbar} | m^{-1}
d | thickness of the barrier | | m
\Delta d | distance by which the tip moves closer | | m
T | transmission coefficient of the barrier | | –
I, I' | tunnelling current before and after the displacement | | A | in the proof of the uncertainty principle: auxiliary integral
\sigma_x | standard deviation of position | \sigma_x = \sqrt{\langle x^2\rangle - \langle x\rangle^2} | m
\sigma_p | standard deviation of momentum | | kg\,m/s
\lambda | wavelength | | m | in the proof of the uncertainty principle: real parameter
c | speed of light | | m/s
\omega | angular frequency of the oscillation of the density | \omega = \frac{E_2 - E_1}{\hbar} | s^{-1}
i | imaginary unit | | –
e | base of natural logarithms | | –
d | symbol for differentiation or integration | |
:::

<<RACUN
vrednost: (6.62607015*10^(-34))^2/(8*9.1093837*10^(-31)*10^(-18)*1.602176634*10^(-19)) | 0.37603
vrednost: 1/3-sin(2*pi/3)/(2*pi) | 0.1955
vrednost: 1/3-sin(4*pi/3)/(4*pi) | 0.4022
vrednost: 4*0.37603 | 1.504
vrednost: 9*0.37603 | 3.384
vrednost: 1239.84/605 | 2.0493
vrednost: sqrt(9*0.37603/2.0493) | 1.285
vrednost: 11*0.37603/1.563^2 | 1.693
vrednost: 1239.84/1.6931 | 732.3
vrednost: 2.5*0.37603 | 0.940
vrednost: 1.5*0.37603 | 0.564
vrednost: 16/(9*pi^2) | 0.1801
vrednost: 6.62607*10^(-34)/(3*0.37603*1.602177*10^(-19))*10^15 | 3.666
vrednost: 1/2+4/(3*pi) | 0.9244
vrednost: sqrt(2*9.10938*10^(-31)*4.5*1.602177*10^(-19))/(1.054572*10^(-34))*10^(-9) | 10.868
vrednost: exp(2*10.868*0.1) | 8.79
vrednost: ln(1.01)/(2*10.868) | 0.000458
vrednost: pi*sqrt(1/12-1/(2*pi^2)) | 0.568
vrednost: 2*pi*sqrt(1/12-1/(8*pi^2)) | 1.670
vrednost: 0.37603/(0.067*100)*1000 | 56.12
vrednost: 3*56.124 | 168.37
vrednost: 6*56.124 | 336.74
vrednost: 9*56.124 | 505.1
vrednost: 1239.84/0.16837 | 7364
vrednost: (2+100/121)*56.124 | 158.6
vrednost: (2+4*100/121)*56.124 | 297.8
vrednost: (5+100/121)*56.124 | 327.0
vrednost: 1239.84/(3*100/121*0.056124)/1000 | 8.91
vrednost: 960/pi^6 | 0.998555
vrednost: 10/pi^2 | 1.0132
enako: 30*(1/5-2/6+1/7)-1/4 | 1/28
vrednost: sqrt(10/28) | 0.598
enako: 1/3-2/4+1/5 | 1/30
vrednost: 1/(1+25*sinh(sqrt(2*9.10938*10^(-31)*4*1.602177*10^(-19))/(1.054572*10^(-34))*5*10^(-10))^2/16)*10^5 | 9.08
vrednost: 1/cosh(1.5)^2 | 0.1807
vrednost: 0.37603*9/4 | 0.846
vrednost: sqrt(3*1.5*10^(-6)/(3.297*10^12))*10^9 | 1.168
odvod: x/2-sin(2*pi*x)/(4*pi) | x | sin(pi*x)^2
>>
