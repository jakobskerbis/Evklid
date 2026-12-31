---
izvirnik: 68653b34e339
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a vacuum chamber a thin metal layer is being deposited on a small quartz plate. The plate vibrates all the while, and its frequency slowly falls. The fall gives the mass of the layer, even if it is only a few atoms thick. The frequency tells us more if the metal lands on the middle of the plate, where the vibration is strong, and almost nothing if it lands near the edge, where the plate is at rest.

In another laboratory, atoms are used to measure time. The walls around them are at room temperature and radiate. The weak electric field of this radiation shifts the levels of the atom very slightly, so the clock has to be corrected.

At first sight the two experiments have little in common. In both, however, we know the solution *without* the perturbation: the vibration of the clean plate, the states of the isolated atom. We want to know how far a small perturbation shifts an eigenvalue. In both cases the answer has the same structure: we average the perturbation with the **square of the unperturbed function**.

This is more than a shortcut. Few problems in quantum mechanics can be solved exactly: the well, the oscillator, hydrogen and a few similar ones. Even helium, with its two electrons, is not among them.

## Razlaga

### The two-level picture

Let us start with the smallest example. A system has two states with energies $E_1 < E_2$, and their separation is $\Delta = E_2 - E_1$. The perturbation couples the two states with a real number $w$ but does not change the energies themselves directly:

$$H = \begin{pmatrix}E_1 & w\\ w & E_2\end{pmatrix}$$

Before we calculate, let us guess. In the sketch set $\Delta$ and $w$, predict the shift of the upper level and switch on the perturbation. Start with $\Delta = 8$ and $w = 3$. Then halve $w$: is the shift halved too? Then set $\Delta = 0$. Will the shift now be larger or smaller than $w$? Next to the exact shift the sketch shows two approximations: the first order is the contribution proportional to $w$, the second order the one proportional to $w^2$. Where they come from is derived in the following sections.

:::skica odriv-nivojev/odriv
opis: Interactive sketch. Two levels with separation Δ are coupled by the matrix element w; the energies are in meV. The student sets Δ from 0 to 8 and w from 0 to 4, drags the predicted shift and switches on the perturbation. At Δ = 8 and w = 3 the levels are pushed apart by 1.00 each, and the second order gives 1.13. With w half as large the shift is 0.27, slightly more than a quarter. At Δ = 6 and w = 4 the shift is 2.00, while the second order gives 2.67, which is too high by a third. For equal levels and w = 1.5 the shift is exactly 1.50, while the second order would divide by zero.
:::

We can calculate the eigenvalues of the matrix $H$ exactly:

$$E_\pm = \frac{E_1 + E_2}{2} \pm \sqrt{\frac{\Delta^2}{4} + w^2}$$

In the figure the zero of energy is midway between the two levels.

:::risba graf
opis: The energies of two coupled levels as functions of the size of the perturbation. Without the perturbation they are at −0.5 and 0.5. The solid curves move apart as the perturbation grows; at the value 1 they are at −1.12 and 1.12. The dashed parabolas are the approximation; up to a value of about 0.3 they almost coincide with the solid curves, but at 1 they are already at −1.5 and 1.5.
x: 0 .. 1,1 | 0,2 | w/Δ
y: -1,8 .. 1,8 | 0,5 | energy/Δ
f: sqrt(0,25+x^2) | modra debelo
f: -sqrt(0,25+x^2) | modra debelo
f: 0,5+x^2 | oranžna črtkano
f: -0,5-x^2 | oranžna črtkano
napis: 0,72; 0,62 | exact | sredina
napis: 0,62; 1,3 | approximation | sredina
podnapis: The levels repel each other
:::

It already contains almost all the ideas of this lesson.

- **The levels repel each other.** The lower one goes down, the upper one up.
- **A small perturbation acts quadratically.** If $\lvert w\rvert \ll \Delta$, we take the first two terms of the series for the square root and get the shift $\mp w^2/\Delta$. What matters is the ratio $w/\Delta$, not the size of $w$ alone.
- **For equal levels it acts linearly.** If $\Delta = 0$, the shift is $\pm w$. The eigenvectors are then $\frac{1}{\sqrt 2}(1, \pm1)$: the two states are completely mixed, no matter how small $w$ is.

The last two points call for different calculations. Let us first take a **non-degenerate** level: it has only one state and is separated from the others. A **degenerate** level, which has several states at the same energy, will have its turn later.

### Order by order: a non-degenerate level

We split the Hamiltonian into a part that we can solve and a **perturbation** $\hat W$. Both are Hermitian and independent of time. We keep track of the order with a dimensionless number $\lambda$, and at the end we set $\lambda = 1$:

$$\hat H = \hat H_0 + \lambda\hat W$$

$$\hat H_0\,\psi_n^{(0)} = E_n^{(0)}\psi_n^{(0)}$$

Let the unperturbed functions be orthonormal and complete. The perturbation is described by the **matrix elements**

$$W_{kn} = \int\psi_k^{(0)*}\,\hat W\,\psi_n^{(0)}\,\mathrm dV$$

**Theorem.** Let $E_n^{(0)}$ be a discrete and non-degenerate level. The first two corrections to the energy and the first correction to the function are

$$E_n^{(1)} = W_{nn}$$

$$\psi_n^{(1)} = \sum_{k\ne n}\frac{W_{kn}}{E_n^{(0)} - E_k^{(0)}}\,\psi_k^{(0)}$$

$$E_n^{(2)} = \sum_{k\ne n}\frac{\lvert W_{kn}\rvert^2}{E_n^{(0)} - E_k^{(0)}}$$

If $\hat H_0$ also has a continuous spectrum, the sum includes an integral over it as well.

**Derivation.** We write the energy and the function as power series in $\lambda$:

$$E_n = E_n^{(0)} + \lambda E_n^{(1)} + \lambda^2E_n^{(2)} + \dots$$

$$\psi_n = \psi_n^{(0)} + \lambda\psi_n^{(1)} + \dots$$

We choose the normalisation so that the corrections do not contain $\psi_n^{(0)}$, that is, they are orthogonal to it.

1. *We equate the terms in $\lambda$* in the equation $\hat H\psi_n = E_n\psi_n$:
   $$(\hat H_0 - E_n^{(0)})\,\psi_n^{(1)} = (E_n^{(1)} - \hat W)\,\psi_n^{(0)}$$
2. *We multiply by $\psi_n^{(0)*}$ and integrate.* The left-hand side is zero, because $\hat H_0$ is Hermitian and can be moved onto the left-hand function. What remains is $E_n^{(1)} = W_{nn}$.
3. *We multiply by $\psi_k^{(0)*}$, $k \ne n$.* We get $(E_k^{(0)} - E_n^{(0)})\,c_k = -W_{kn}$, where $c_k$ is the coefficient of $\psi_k^{(0)}$. We may divide because the level is non-degenerate. The formula for $\psi_n^{(1)}$ follows.
4. *The terms in $\lambda^2$*, multiplied by $\psi_n^{(0)*}$ and integrated, give
   $$E_n^{(2)} = \int\psi_n^{(0)*}\,\hat W\,\psi_n^{(1)}\,\mathrm dV = \sum_{k\ne n}W_{nk}\,c_k$$
   Since $W_{nk} = W_{kn}^*$, the derivation is complete. $\blacksquare$

So the first correction to the energy is the average of the perturbation in the *unperturbed* state. We do not need the change in the function for it. The second correction takes that change into account. Each state above $n$ pushes the level down, each state below it pushes it up. For the **ground state** all the denominators are negative, so $E_0^{(2)} \le 0$.

### When we may trust the calculation

The practical condition is that the admixture of other states is small:

$$\lvert W_{kn}\rvert \ll \lvert E_n^{(0)} - E_k^{(0)}\rvert$$

for all states that contribute noticeably. This is enough for an estimate, but it is not a mathematical guarantee of convergence. If $\hat W$ is a bounded operator, the series converges for sufficiently small $\lambda$. For unbounded perturbations it can fail, even though the first few terms are excellent. An example is the $x^4$ term in the oscillator: the series for the energy does not converge for any $\lambda > 0$, yet for small $\lambda$ the first terms still give a very good approximation. Such a series is **asymptotic**.

Let us test the formulas where we know the exact answer. To an oscillator with mass $\mu$, angular frequency $\omega$ and length $b = \sqrt{\hbar/(\mu\omega)}$ we add two perturbations.

*A constant force $F$*, $\hat W = -Fx$. The first order is zero because $\langle x\rangle = 0$. In the second order $x$ couples only the neighbouring levels, with $\lvert x_{n\pm1,n}\rvert^2 = \frac{b^2}{2}(n + 1)$ and $\frac{b^2}{2}n$ respectively:

$$E_n^{(2)} = \frac{F^2b^2}{2\hbar\omega}\left[n - (n + 1)\right] = -\frac{F^2}{2\mu\omega^2}$$

Completing the square gives exactly the same result; there are no higher corrections.

*A change in the spring constant* $k \to k(1 + \varepsilon)$. The exact result is $E_n = \hbar\omega(n + \frac{1}{2})\sqrt{1 + \varepsilon}$. The first two corrections agree with the expansion of the square root, $\frac{\varepsilon}{2} - \frac{\varepsilon^2}{8}$. For $\varepsilon = 0.2$ the exact factor is $1.0954$, the first order gives $1.1$ and the second $1.095$.

:::premisli
The first correction to the ground-state energy is the average of the perturbation in the unperturbed state, which gives $E_0^{(0)} + W_{00}$. Why is this approximation never below the true ground-state energy, even if the perturbation is not small?
---
$E_0^{(0)} + W_{00}$ is the average of the *whole* operator $\hat H$ in the unperturbed ground state. The average energy in any state is made up of possible outcomes of a measurement, and the smallest of these is the true ground-state energy. An average cannot be smaller than the smallest outcome. For excited states this conclusion does not hold in general.
:::

### An anharmonic bond

A real bond is not exactly a parabola. Let us add the next two terms of the Taylor series, $\hat W = \gamma x^3 + \beta x^4$.

*The fourth power* contributes already in the first order. We express the position with the lowering and raising operators from the lesson on the harmonic oscillator, $x = \frac{b}{\sqrt 2}(\hat a + \hat a^\dagger)$. From this it follows that $\langle x^4\rangle = \int\lvert x^2\psi_n\rvert^2\,\mathrm dx = \frac{3b^4}{4}(2n^2 + 2n + 1)$, so

$$E_n^{(1)} = \frac{3\beta b^4}{4}\,(2n^2 + 2n + 1)$$

*The third power* is an odd function while $\psi_n^2$ is even, so its first order is zero. The second order is not zero, because $x^3$ couples $n$ with $n \pm 1$ and $n \pm 3$:

$$E_n^{(2)} = -\frac{\gamma^2b^6}{8\hbar\omega}\,(30n^2 + 30n + 11)$$

For $n = 0$ we can check this quickly: $x^3\psi_0 = \frac{b^3}{2\sqrt 2}(3\psi_1 + \sqrt 6\,\psi_3)$, so the sum is $-\frac{\gamma^2b^6}{8\hbar\omega}\left(9 + \frac{6}{3}\right)$.

The terms $\gamma x^3$ and $\beta x^4$ belong together. For a bond of depth $D_e$ *both* contributions are of order $(\hbar\omega)^2/D_e$, so we must not leave out the second order of $x^3$ if we include the first order of $x^4$. In Task 1 we combine them into the well-known Morse levels.

### A degenerate level: first choose the right basis

Let the level $E^{(0)}$ have several states, $\varphi_1, \dots, \varphi_g$. The formula with the denominators fails. But the starting point fails too: which of the equivalent states is the “unperturbed” one at all? Every linear combination is equally good. A small perturbation chooses between them.

**Theorem.** The first corrections to the energy of a degenerate level are the eigenvalues of the matrix

$$W_{ij} = \int\varphi_i^*\,\hat W\,\varphi_j\,\mathrm dV$$

with $i, j = 1, \dots, g$. Its eigenvectors tell us which combinations the perturbed states turn into as the perturbation goes to zero; if an eigenvalue is repeated, the choice within it remains open at this order.

**Derivation.** We take $\psi^{(0)} = \sum_ja_j\varphi_j$ with unknown $a_j$. We multiply the first-order equation by $\varphi_i^*$ and integrate. The left-hand side is again zero, and what remains is $\sum_jW_{ij}a_j = E^{(1)}a_i$. This is an eigenvalue equation. $\blacksquare$

**A shortcut.** If a Hermitian operator $\hat A$ commutes with $\hat H_0$ and $\hat W$, and the $\varphi_i$ have different eigenvalues of it, all the elements $W_{ij}$ with $i \ne j$ are zero. The basis is already the right one. An example is an atom in a magnetic field. In a weak field the spin–orbit coupling matters more (section Fine structure of hydrogen), so we start with states of definite total angular momentum, that is, with the quantum numbers $J$ and $M_J$. In a very strong field the field dominates, and the right basis is the states with definite $m$ and $m_s$ (the Paschen–Back effect). In between, we diagonalise both contributions together.

**Example: helium in $1\mathrm s\,2\mathrm s$.** The first electron is in $1\mathrm s$ and the second in $2\mathrm s$, or the other way round. Without the repulsion between the electrons the two arrangements have the same energy. In this approximation the $1\mathrm s\,2\mathrm p$ states are at the same energy, but they have a different angular momentum and the repulsion does not couple them to these two. The repulsion gives the matrix

$$W = \begin{pmatrix}J_c & K\\ K & J_c\end{pmatrix}$$

$J_c$ is the average repulsion of the two clouds, $K$ the **exchange integral**. The eigenvalues are $J_c \pm K$. The symmetric spatial combination gets $J_c + K$ and, because of the Pauli principle, has spin $0$ (singlet); the antisymmetric one gets $J_c - K$, with spin $1$ (triplet). Since $K > 0$, the triplet is lower. Measurement gives a separation of $0.796\,\mathrm{eV}$, while the calculation with unchanged $\mathrm{He^+}$ orbitals gives $2K \approx 2.39\,\mathrm{eV}$. The order is right, but the number is three times too large: the repulsion is not a small perturbation here.

### An atom in an electric field

A uniform field $\mathcal E$ in the $z$ direction contributes $\hat W = e_0\mathcal Ez$, where $e_0$ is the elementary charge and $z$ is the coordinate of the electron relative to the nucleus.

*The ground state of hydrogen.* $\lvert\psi_{1\mathrm s}\rvert^2$ is even and $z$ is odd, so the first order is zero. What remains is the second, the **quadratic Stark effect**:

$$\Delta E = -\frac{1}{2}\alpha\mathcal E^2$$

The number $\alpha$ is the **polarisability**. The field first shifts the cloud and creates a dipole moment $\alpha\mathcal E$, and only then acts on it; hence the square and the factor of one half. For hydrogen the second order can be calculated exactly (section “More precisely”):

$$\alpha = \frac{9}{2}\cdot4\pi\varepsilon_0a^3 \approx 7.42 \cdot 10^{-41}\,\mathrm{C\,m^2/V}$$

The quantity $\alpha/(4\pi\varepsilon_0)$ has the unit of volume and here is of the order of the volume of the atom. The polarisability determines the refractive index of gases and the attraction between neutral atoms.

*The first excited level.* The states $2\mathrm s$, $2\mathrm p_x$, $2\mathrm p_y$ and $2\mathrm p_z$ have the same energy in this approximation. Of all the matrix elements only those between $2\mathrm s$ and $2\mathrm p_z$ are non-zero, with the value $-3e_0\mathcal Ea$. The shifts are $\pm3e_0\mathcal Ea$ and, for two states, $0$: the **linear Stark effect**.

:::risba skica
opis: The first excited level of hydrogen in an electric field. On the left, without the field, there is one line with four states. On the right, in the field, there are three: the upper one is raised by 3eEa, two states remain on the middle one, and the lower one is lowered by 3eEa.
območje: 0; -1,9 .. 7; 2,1
enota: 43
črta: 0,4; 0 -> 2,4; 0 | modra debelo
črta: 4; 1,2 -> 5,4; 1,2 | oranžna debelo
črta: 4; 0 -> 5,4; 0 | modra debelo
črta: 4; -1,2 -> 5,4; -1,2 | oranžna debelo
črta: 2,4; 0 -> 4; 1,2 | siva črtkano
črta: 2,4; 0 -> 4; 0 | siva črtkano
črta: 2,4; 0 -> 4; -1,2 | siva črtkano
napis: 1,4; 0,35 | 4 states | sredina
napis: 4,7; 1,55 | 1 state | sredina
napis: 4,7; 0,35 | 2 states | sredina
napis: 4,7; -0,85 | 1 state | sredina
napis: 6,2; 1,2 | +3eℰa | sredina
napis: 6,2; 0 | 0 | sredina
napis: 6,2; -1,2 | −3eℰa | sredina
napis: 1,4; -0,45 | no field | sredina
napis: 4,7; -1,65 | in the field | sredina
podnapis: Hydrogen, n = 2
:::

The states $\frac{1}{\sqrt 2}(\psi_{2\mathrm s} \mp \psi_{2\mathrm p_z})$ have their cloud on one side of the nucleus all the time. These combinations exist without the field too; the field only selects them. In other atoms $\mathrm s$ and $\mathrm p$ do not have the same energy, so in a weak field the shift is quadratic.

Strictly speaking, an atom in a uniform field has no bound states: far enough away the potential energy is lower, and the electron can escape by tunnelling. For fields much smaller than $5 \cdot 10^{11}\,\mathrm{V/m}$, the time to escape from the ground state is extremely long.

### Fine structure of hydrogen

The Schrödinger equation neglects relativity. The measure of this is the fine-structure constant $\alpha_{\mathrm{fs}} = \frac{e_0^2}{4\pi\varepsilon_0\hbar c} \approx \frac{1}{137.036}$, roughly the ratio of the speed of the electron to the speed of light. There are three corrections of order $\alpha_{\mathrm{fs}}^2$:

- the kinetic energy is not exactly $\frac{p^2}{2m_e}$; the next term is $-\frac{p^4}{8m_e^3c^2}$;
- the spin couples to the orbital motion, $\hat W_{LS} = \frac{e_0^2}{8\pi\varepsilon_0m_e^2c^2}\,\frac{1}{r^3}\,\hat{\vec L}\cdot\hat{\vec S}$;
- the **Darwin term** shifts only the $\mathrm s$ states, which have a non-zero density at the nucleus.

The level is degenerate, so the first step is to choose the basis. $\hat{\vec L}\cdot\hat{\vec S}$ does not commute with $\hat L_z$ and $\hat S_z$, but it does commute with the total angular momentum. The right states are those with definite $l$, $j$ and $m_j$. The sum of all three first-order corrections is

$$\Delta E_{nj} = -hcR_\infty\,\frac{\alpha_{\mathrm{fs}}^2}{n^4}\left(\frac{n}{j + \frac{1}{2}} - \frac{3}{4}\right)$$

The correction depends only on $n$ and $j$. Let us check it for $2\mathrm p$, where the difference between $j = \frac{3}{2}$ and $j = \frac{1}{2}$ comes entirely from the coupling to the spin. The dot product has the values $\frac{\hbar^2}{2}$ and $-\hbar^2$, and the average $\left\langle\frac{1}{r^3}\right\rangle$ is $\frac{1}{24a^3}$, from which it follows that

$$E_{2{,}3/2} - E_{2{,}1/2} = \frac{\alpha_{\mathrm{fs}}^2}{16}\,hcR_\infty \approx 4.53 \cdot 10^{-5}\,\mathrm{eV}$$

This is $0.3652\,\mathrm{cm^{-1}}$; the measured value is $0.3659\,\mathrm{cm^{-1}}$. Measurement also shows that $2\mathrm s_{1/2}$ and $2\mathrm p_{1/2}$ are not quite equal: the separation of $1058\,\mathrm{MHz}$ (the **Lamb shift**) is explained only by quantum electrodynamics. The spin of the proton adds an even finer **hyperfine** structure.

### When the perturbation is not small: the variational method

**Theorem.** For every normalised admissible function $\phi$ we have

$$\int\phi^*\hat H\phi\,\mathrm dV \ge E_0$$

where $E_0$ is the energy of the ground state.

**Proof.** We expand $\phi = \sum_kc_k\psi_k$ in the eigenfunctions of the *whole* operator $\hat H$. The integral is $\sum_k\lvert c_k\rvert^2E_k \ge E_0\sum_k\lvert c_k\rvert^2 = E_0$. For the continuous part of the spectrum the sum is replaced by an integral. $\blacksquare$

The theorem does not need a small perturbation. We choose a family of functions with a parameter and look for the lowest average. Whatever the choice, the result is not below the true energy.

**Helium.** The nuclear charge is $Z = 2$. For $\hat H_0$ we take two electrons that do not feel each other, and for the perturbation their repulsion. In units of $hcR_\infty = 13.606\,\mathrm{eV}$ we have

$$E_0^{(0)} + W_{00} = -2Z^2 + \frac{5}{4}Z$$

The first term is the two electrons, each with energy $-Z^2$, the second is the average repulsion (calculated in the section “More precisely”). For helium this is $-5.5$ units or $-74.83\,\mathrm{eV}$. The measured energy needed to remove both electrons is $79.01\,\mathrm{eV}$. The error is only $5\,\%$, although the repulsion ($34\,\mathrm{eV}$) is certainly not small.

Each electron screens part of the nuclear charge from the other. So let us try $1\mathrm s$ orbitals that have an adjustable charge $\zeta$ instead of $Z$. Each electron contributes the kinetic energy $\zeta^2$ and the attraction of the nucleus $-2Z\zeta$, and the repulsion between them is $\frac{5}{4}\zeta$. Altogether:

$$E(\zeta) = 2\zeta^2 - 4Z\zeta + \frac{5}{4}\zeta$$

The derivative is zero at $\zeta = Z - \frac{5}{16}$, and the minimum is

$$E_{\min} = -2\left(Z - \tfrac{5}{16}\right)^2$$

Move the slider and find the bottom. What does it mean that it lies to the left of $2$?

:::risba graf
opis: The energy of helium as a function of the trial charge. The curve is a parabola with its bottom at 1.69 and an energy of −77.5 electronvolts. At charge 2 the curve is at −74.8. Below the bottom, the dashed line shows the measured value −79.0. In the app you move the point with the slider; the chosen charge {z} gives {27,2114*z*z-91,8385*z:.1} electronvolts.
x: 1 .. 2,4 | 0,2 | ζ
y: -82 .. -62 | 4 | energy (eV)
drsnik: z | 1,2 .. 2,2 | 0,05 | 2 | trial charge
f: 13,6057*(2*x^2-6,75*x) | modra debelo
črta: 1; -79,005 -> 2,4; -79,005 | siva črtkano
točka: z; 13,6057*(2*z^2-6,75*z) | | nad | oranžna
napis: 1,7; -66 | {27,2114*z*z-91,8385*z:.1} eV | sredina | oranžna
napis: 1,4; -80,5 | measured −79.0 | sredina
podnapis: Trial charge {z:.2}
:::

The best charge is $\frac{27}{16} \approx 1.69$. The energy is $-77.49\,\mathrm{eV}$, and the error falls to $1.9\,\%$. The remainder is **correlation**: the electrons avoid each other, which a product of two orbitals cannot fully describe.

:::premisli
For the ion $\mathrm{H^-}$ ($Z = 1$, two electrons) the variational calculation with a single charge $\zeta$ gives $-12.86\,\mathrm{eV}$. A hydrogen atom and a free electron together have $-13.60\,\mathrm{eV}$. Have we proved that $\mathrm{H^-}$ does not exist?
---
We have not. The variational method gives only an *upper* bound: the true energy may be lower than $-12.86\,\mathrm{eV}$, and also lower than $-13.60\,\mathrm{eV}$. In fact it is $-14.35\,\mathrm{eV}$; the ion exists and is bound by $0.75\,\mathrm{eV}$. The simple trial function is not good enough for this conclusion. If the calculation had given an energy *below* $-13.60\,\mathrm{eV}$, the existence would have been proved.
:::

### A time-dependent perturbation

Now we switch the perturbation on at $t = 0$. The question is no longer how far a level shifts, but with what probability the system *passes* from the initial state $i$ to the final state $f$. We expand the solution in the unperturbed stationary states:

$$\psi(t) = \sum_kc_k(t)\,\mathrm e^{-\mathrm iE_kt/\hbar}\,\psi_k^{(0)}$$

We insert it into the time-dependent Schrödinger equation and project onto $\psi_f^{(0)}$. We obtain an exact system of equations

$$\mathrm i\hbar\,\frac{\mathrm dc_f}{\mathrm dt} = \sum_kW_{fk}(t)\,\mathrm e^{\mathrm i\omega_{fk}t}\,c_k$$

with $\omega_{fk} = \frac{E_f - E_k}{\hbar}$. To first order we set $c_i = 1$ on the right-hand side and all the others to zero. This is justified as long as the transition probability is much smaller than $1$.

For a perturbation that is constant after it is switched on, we integrate and square:

$$P_{i\to f} = \frac{\lvert W_{fi}\rvert^2}{\hbar^2}\,\frac{\sin^2(\omega_{fi}t/2)}{(\omega_{fi}/2)^2}$$

In the app, increase the time and watch the height and the width of the peak.

:::risba graf
opis: The transition probability as a function of the energy difference at time {t} in arbitrary units. The central peak has height {t*t} and zeros at ±{1/t:.2}. As time increases, the peak grows with the square of the time and narrows in inverse proportion to the time.
x: -2 .. 2 | 0,5 | energy difference
y: 0 .. 10 | 2 | probability
drsnik: t | 1 .. 3 | 0,5 | 1 | time
f: (sin(pi*x*t)/(pi*x))^2 | modra debelo | -2 .. -0,003
f: (sin(pi*x*t)/(pi*x))^2 | modra debelo | 0,003 .. 2
podnapis: Time {t}, peak height {t*t}
:::

The height grows as $t^2$ and the width falls as $1/t$, so the area grows as $t$. If the final states are closely spaced and there are $\rho(E)$ of them per unit energy, we add up the probabilities. We use $\int_{-\infty}^{\infty}\frac{\sin^2(\omega t/2)}{(\omega/2)^2}\,\mathrm d\omega = 2\pi t$ and obtain the transition probability per unit time.

**Fermi's golden rule.**

$$\Gamma = \frac{2\pi}{\hbar}\,\lvert W_{fi}\rvert^2\,\rho(E_f)$$

with $E_f = E_i$. The conditions are:

1. the final states are **continuous or very closely spaced**: there are many of them within the width of the peak, approximately $h/t$;
2. the time is long enough that $\lvert W_{fi}\rvert^2\rho$ hardly changes within this width;
3. the time is short enough that $\Gamma t \ll 1$.

For the perturbation $2\hat W\cos\omega t$ the same holds with $E_f = E_i + \hbar\omega$ (absorption) and $E_f = E_i - \hbar\omega$ (stimulated emission). Between just *two* sharp levels the rule does not hold: there, at resonance, the probability oscillates, as we saw in the lesson on spin.

If we count the states of a photon in empty space, the golden rule gives the rate of spontaneous dipole emission:

$$A = \frac{e_0^2\,\omega^3}{3\pi\varepsilon_0\hbar c^3}\,\lvert\vec r_{fi}\rvert^2$$

This is the origin of the selection rules from the previous lessons: if $\vec r_{fi} = 0$, there is no such emission in first order. An excited state decays as $\mathrm e^{-At}$; this law also holds when $At$ is no longer small, but it needs a more careful derivation.

## Rešeni primeri

In the examples we use $hcR_\infty = 13.6057\,\mathrm{eV}$, $a = 0.052918\,\mathrm{nm}$ and $1\,\mathrm{eV} \leftrightarrow 8065.54\,\mathrm{cm^{-1}}$.

### Example 1 (easier): a thin layer in a quantum well

We treat an electron in a semiconductor layer $10.0\,\mathrm{nm}$ thick as a particle in an infinite well with $E_1 = 56.12\,\mathrm{meV}$. During the growth of the crystal a layer of different composition, $0.50\,\mathrm{nm}$ thick, forms exactly in the middle, and in it the potential energy is higher by $40\,\mathrm{meV}$ (invented data). To first order, by how much do $E_1$ and $E_2$ shift, and by how much does the energy of the transition between them change? Is the first order justified?

**Podatki:** $L = 10.0\,\mathrm{nm}$, $d = 0.50\,\mathrm{nm}$, $V_0 = 40\,\mathrm{meV}$, $E_1 = 56.12\,\mathrm{meV}$, $E_n = n^2E_1$
**Iščemo:** $E_1^{(1)}$, $E_2^{(1)}$, change in the transition

:::formula
$E_n^{(1)} = V_0\displaystyle\int_{(L-d)/2}^{(L+d)/2}\frac{2}{L}\sin^2\frac{n\pi x}{L}\,\mathrm dx = V_0\left[\frac{d}{L} - \frac{(-1)^n}{n\pi}\sin\frac{n\pi d}{L}\right]$
:::

**Rešitev:**

1. The ratio is $d/L = 0.050$. For $n = 1$ the bracket is $0.050 + \frac{1}{\pi}\sin(0.050\pi) \approx 0.050 + 0.0498 = 0.0998$ and the shift is $3.99\,\mathrm{meV}$.
2. For $n = 2$ the bracket is $0.050 - \frac{1}{2\pi}\sin(0.100\pi) \approx 0.00082$ and the shift is $0.033\,\mathrm{meV}$. The density has a zero in the middle, so the electron hardly notices the layer.
3. The transition was $3 \cdot 56.12 = 168.4\,\mathrm{meV}$. It decreases by $3.99 - 0.03 = 3.96\,\mathrm{meV}$.
4. The condition: because of symmetry the state $n = 1$ is coupled to $n = 3, 5, \dots$ The matrix element with $n = 3$ has magnitude $3.96\,\mathrm{meV}$, the separation is $8E_1 = 449\,\mathrm{meV}$. The ratio is $0.009$.
5. Answer: the levels rise by $3.99$ and $0.03\,\mathrm{meV}$, and the transition moves to $164.4\,\mathrm{meV}$. The first order is good: the second would lower $E_1$ by only a further $0.06\,\mathrm{meV}$. As with the quartz plate, what counts is the square of the function *at the position* of the perturbation.

### Example 2: hydrogen between plates

Hydrogen atoms are in a uniform field of $1.00 \cdot 10^7\,\mathrm{V/m}$. (a) How does the $n = 2$ level split? (b) By how much does the ground state shift? (c) May we neglect the fine structure ($0.37\,\mathrm{cm^{-1}}$) and leave out the levels with other $n$?

**Podatki:** $\mathcal E = 1.00 \cdot 10^7\,\mathrm{V/m}$, $a = 5.2918 \cdot 10^{-11}\,\mathrm m$, $\alpha = 7.42 \cdot 10^{-41}\,\mathrm{C\,m^2/V}$, $e_0 = 1.6022 \cdot 10^{-19}\,\mathrm C$
**Iščemo:** shifts

:::formula
$\Delta E_{n=2} = 0,\ \pm3e_0\mathcal Ea$, $\quad \Delta E_{1\mathrm s} = -\frac{1}{2}\alpha\mathcal E^2$
:::

**Rešitev:**

1. (a) In electronvolts the charge drops out: $3 \cdot 10^7 \cdot 5.2918 \cdot 10^{-11} \approx 1.588 \cdot 10^{-3}$, that is, $\pm1.59\,\mathrm{meV}$ or $\pm12.8\,\mathrm{cm^{-1}}$.
2. (b) $\frac{1}{2} \cdot 7.42 \cdot 10^{-41} \cdot 10^{14} = 3.71 \cdot 10^{-27}$ (in joules), which is $2.3 \cdot 10^{-8}\,\mathrm{eV}$.
3. (c) The linear shift is $35$ times larger than the fine structure and about a thousand times smaller than the separation from $n = 3$, which is $1.89\,\mathrm{eV}$. Both conditions are met.
4. Answer: the $n = 2$ level splits into three, spaced $12.8\,\mathrm{cm^{-1}}$ apart; the ground state is lowered by $2.3 \cdot 10^{-8}\,\mathrm{eV}$, about $70\,000$ times less. Degeneracy makes the linear response possible. At about $3 \cdot 10^5\,\mathrm{V/m}$ the linear shift is as large as the fine structure; in such a field or a weaker one we would have to treat $2\mathrm s_{1/2}$, $2\mathrm p_{1/2}$ and $2\mathrm p_{3/2}$ together with the fine structure.

### Example 3 (exam level): two electrons, three approximations

For $\mathrm{He}$ and $\mathrm{Li^+}$ calculate the ground-state energy (a) without the repulsion, (b) to first order, (c) variationally. (d) From (c) predict the first ionisation energy of helium. (e) For which ion is the calculation better, and why? The measured energies are $-79.005$ and $-198.094\,\mathrm{eV}$, and the first ionisation energy of helium is $24.587\,\mathrm{eV}$.

**Podatki:** $Z = 2$ and $Z = 3$, $hcR_\infty = 13.6057\,\mathrm{eV}$
**Iščemo:** energies, $E_{\mathrm i}$, relative errors

:::formula
$E = \left(-2Z^2 + \frac{5}{4}Z\right)hcR_\infty$, $\quad E_{\min} = -2\left(Z - \frac{5}{16}\right)^2hcR_\infty$
:::

**Rešitev:**

1. (a) $-2 \cdot 4 \cdot 13.6057 \approx -108.85$ and $-2 \cdot 9 \cdot 13.6057 \approx -244.90$ (in $\mathrm{eV}$).
2. (b) $-5.5 \cdot 13.6057 \approx -74.83$ and $-14.25 \cdot 13.6057 \approx -193.88$ (in $\mathrm{eV}$).
3. (c) $-2 \cdot 1.6875^2 \cdot 13.6057 \approx -77.49$ and $-2 \cdot 2.6875^2 \cdot 13.6057 \approx -196.54$ (in $\mathrm{eV}$).
4. (d) $\mathrm{He^+}$ has the exact energy $-4 \cdot 13.6057 \approx -54.42\,\mathrm{eV}$. The prediction is $77.49 - 54.42 = 23.07$ (in $\mathrm{eV}$), the measured value $24.59\,\mathrm{eV}$. For the total energy the error is $1.9\,\%$, but for this difference it is $6\,\%$.
5. (e) The first-order errors are $5.3\,\%$ and $2.1\,\%$, the variational ones $1.9\,\%$ and $0.8\,\%$:

   | approximation (eV) | $\mathrm{He}$ | $\mathrm{Li^+}$ |
   |---|---|---|
   | without repulsion | $-108.85$ | $-244.90$ |
   | first order | $-74.83$ | $-193.88$ |
   | variational | $-77.49$ | $-196.54$ |
   | measured | $-79.01$ | $-198.09$ |

6. Answer: the calculation is better for $\mathrm{Li^+}$. The repulsion grows in proportion to $Z$ and the attraction of the nucleus in proportion to $Z^2$, so the perturbation is relatively smaller. For both, approximations (b) and (c) are above the measured value, as the variational theorem requires. Approximation (a) is not an average of the true $\hat H$, so the theorem does not apply to it and it can be below the measured value.

### Example 4: your turn – how long $2\mathrm p$ glows

Calculate the mean lifetime of the $2\mathrm p_z$ state in hydrogen. The matrix element with the ground state is $\lvert z_{fi}\rvert^2 = \frac{2^{15}}{3^{10}}\,a^2$; the elements for $x$ and $y$ are zero.

**Podatki:** $\lvert z_{fi}\rvert^2 = 0.5549\,a^2$, $\Delta E = \frac{3}{4} \cdot 13.6057\,\mathrm{eV}$, $\hbar = 6.5821 \cdot 10^{-16}\,\mathrm{eV\,s}$, $c = 2.99792 \cdot 10^8\,\mathrm{m/s}$, $\frac{e_0^2}{4\pi\varepsilon_0\hbar c} = 0.0072974$
**Iščemo:** $\tau = 1/A$

:::formula
$A = \dfrac{4\alpha_{\mathrm{fs}}\,\omega^3}{3c^2}\,\lvert z_{fi}\rvert^2$
:::

**Rešitev:**

1. The formula is the expression for $A$ above, in which we have replaced $e_0^2/(\varepsilon_0\hbar c)$ by $4\pi\alpha_{\mathrm{fs}}$.
2. $\omega = \dfrac{10.2043}{6.5821 \cdot 10^{-16}} \approx 1.5503 \cdot 10^{16}$ (in $\mathrm{s^{-1}}$).
3. $\lvert z_{fi}\rvert^2 = 0.5549 \cdot (5.2918 \cdot 10^{-11})^2 \approx 1.554 \cdot 10^{-21}$ (in $\mathrm{m^2}$).
4. Continue on your own: calculate $A$ and $\tau$. Also check whether the decay is slow compared with the oscillation of the light.

:::premisli
The transition $2\mathrm p \to 1\mathrm s$ in hydrogen has $\omega = 1.5503 \cdot 10^{16}\,\mathrm{s^{-1}}$ and $\lvert z_{fi}\rvert^2 = 1.554 \cdot 10^{-21}\,\mathrm{m^2}$. What are the emission rate $A = \frac{4\alpha_{\mathrm{fs}}\omega^3}{3c^2}\lvert z_{fi}\rvert^2$ and the lifetime? How many oscillations of the light fit into this time?
---
$A \approx 6.27 \cdot 10^8\,\mathrm{s^{-1}}$ and $\tau \approx 1.60\,\mathrm{ns}$. In this time the light oscillates $\omega\tau/(2\pi) \approx 3.9 \cdot 10^6$ times. So the coupling of the atom to the radiation really is a weak perturbation, and the use of the golden rule is justified. All three $2\mathrm p$ states have the same lifetime, since the direction of the axis has no special meaning.
:::

## Pogoste napake

- **“The perturbation is small because its value in joules is small.”** We compare it with the separation of the levels that it couples. For a degenerate level the separation is zero, and even an arbitrarily weak perturbation mixes the states completely.
- **The formula with denominators in the case of degeneracy.** If $E_n^{(0)}$ and $E_k^{(0)}$ are equal and $W_{kn} \ne 0$, we get division by zero. First we diagonalise the matrix of the perturbation within the level.
- **“The first order is zero, so the energy does not change.”** For $x^3$ and for the ground state in an electric field the first order is zero because of parity, but the second is not.
- **“The second order lowers every level.”** This is certain only for the ground state. States *below* a level push it up.
- **“The variational result is below the measured one, so it is even better.”** With the true $\hat H$ this is not possible. Such a result means an error in the calculation, an inaccurate $\hat H$ or a function that does not satisfy the conditions (for example the Pauli principle).
- **The golden rule for two sharp levels.** Without a density of final states there is no constant rate; the probability oscillates.

## Povzetek

- **A perturbation** is small if $\lvert W_{kn}\rvert \ll \lvert E_n^{(0)} - E_k^{(0)}\rvert$.
- **A non-degenerate level:**

$$E_n^{(1)} = W_{nn}$$

$$E_n^{(2)} = \sum_{k\ne n}\frac{\lvert W_{kn}\rvert^2}{E_n^{(0)} - E_k^{(0)}}$$

- **The ground state** is lowered or left unchanged by the second order.
- **A degenerate level:** the corrections are the eigenvalues of the matrix $W_{ij}$ within the level.
- **Stark:** $1\mathrm s$ responds quadratically, $n = 2$ in hydrogen linearly.
- **The fine structure** of hydrogen depends on $n$ and $j$, and is of order $\alpha_{\mathrm{fs}}^2$.
- **The variational theorem:** the average of $\hat H$ is not below $E_0$. Helium: $-77.5\,\mathrm{eV}$, measured $-79.0\,\mathrm{eV}$.
- **The golden rule** for closely spaced final levels and $\Gamma t \ll 1$:

$$\Gamma = \frac{2\pi}{\hbar}\lvert W_{fi}\rvert^2\rho(E_f)$$

## Za izpit

You must be able to explain:

- the derivation of the first two orders for a non-degenerate level, and the point at which non-degeneracy is used;
- the condition of applicability and the difference between a convergent and an asymptotic series;
- the theorem for a degenerate level with its derivation, the choice of the right basis and the linear Stark effect;
- why $x^3$ contributes only in the second order;
- the three contributions to the fine structure and their order of magnitude;
- the variational theorem with its proof, and the calculation for helium;
- the path to the golden rule and its three conditions.

### Task 1

The Morse curve is $V = D_e(1 - \mathrm e^{-ux})^2$ with $u > 0$. (a) Expand it up to $x^4$ and determine $k$, $\gamma$ and $\beta$. (b) In the lowest non-zero order calculate the corrections to the levels and show that their sum is $-\frac{(\hbar\omega)^2}{4D_e}(n + \frac{1}{2})^2$. (c) For hydrogen chloride with $\hbar\omega/(hc) = 2990\,\mathrm{cm^{-1}}$ and $D_e/(hc) = 42\,981\,\mathrm{cm^{-1}}$ (the value is fitted to the spacings of the lowest vibrational levels; the true depth of the curve is smaller) calculate the fundamental transition. (d) What would the correction to the $n = 0$ level be if you forgot the $x^3$ term?

**Rešitev:**

1. (a) Using $\mathrm e^{-ux} = 1 - ux + \frac{u^2x^2}{2} - \frac{u^3x^3}{6} + \dots$ and squaring, we get
   $$\frac{V}{D_e} = u^2x^2 - u^3x^3 + \tfrac{7}{12}u^4x^4 - \dots$$
   Hence $k = 2D_eu^2$, $\gamma = -D_eu^3$, $\beta = \frac{7}{12}D_eu^4$.
2. The oscillator length: $b^2 = \dfrac{\hbar\omega}{k} = \dfrac{\hbar\omega}{2D_eu^2}$.
3. (b) The first order of the $x^4$ term:
   $$\frac{3}{4} \cdot \frac{7}{12}\,D_eu^4 \cdot \frac{(\hbar\omega)^2}{4D_e^2u^4}\,(2n^2 + 2n + 1) = \frac{(\hbar\omega)^2}{64D_e}\,(14n^2 + 14n + 7)$$
4. The second order of the $x^3$ term:
   $$-\frac{D_e^2u^6}{8\hbar\omega} \cdot \frac{(\hbar\omega)^3}{8D_e^3u^6}\,(30n^2 + 30n + 11) = -\frac{(\hbar\omega)^2}{64D_e}\,(30n^2 + 30n + 11)$$
5. The sum is $-\frac{(\hbar\omega)^2}{64D_e}(16n^2 + 16n + 4)$. Since $16n^2 + 16n + 4 = 16(n + \frac{1}{2})^2$, the claim is proved. This is in fact the exact result for the Morse curve: the higher orders cancel.
6. (c) $\dfrac{2990^2}{4 \cdot 42\,981} \approx 52.0$. The transition $0 \to 1$ is $2990 - 52.0 \cdot (2.25 - 0.25) = 2886$ (in $\mathrm{cm^{-1}}$), which agrees with the measured line.
7. (d) What would remain is $+\frac{7(\hbar\omega)^2}{64D_e} \approx +22.8\,\mathrm{cm^{-1}}$ instead of the correct $-13.0\,\mathrm{cm^{-1}}$. Even the sign would be wrong.
8. Answer: the $x^3$ and $x^4$ corrections are of the same order and must be counted together; the fundamental transition is at $2886\,\mathrm{cm^{-1}}$.

### Task 2

Estimate the polarisability of hydrogen in the ground state without summing an infinite series. (a) Write down the second correction to the energy in a field $\mathcal E$. (b) Using only the $2\mathrm p_z$ term, find a lower bound for $\alpha$. (c) From the completeness of the unperturbed states derive $\sum_{k\ne1}\lvert z_{k1}\rvert^2 = a^2$ and find an upper bound. (d) Compare with the exact value $4.5 \cdot 4\pi\varepsilon_0a^3$. Use $\frac{e_0^2}{4\pi\varepsilon_0a} = 2hcR_\infty$, $\lvert z_{2\mathrm p,1\mathrm s}\rvert^2 = 0.5549\,a^2$ and $\langle r^2\rangle = 3a^2$ in $1\mathrm s$.

**Rešitev:**

1. (a) $\Delta E = -e_0^2\mathcal E^2\displaystyle\sum_{k\ne1}\frac{\lvert z_{k1}\rvert^2}{E_k - E_1}$. Comparison with $-\frac{1}{2}\alpha\mathcal E^2$ gives
   $$\alpha = 2e_0^2\sum_{k\ne1}\frac{\lvert z_{k1}\rvert^2}{E_k - E_1}$$
2. All the terms are positive, including those from the continuous spectrum. Every partial sum is therefore a lower bound.
3. (b) $E_2 - E_1 = \frac{3}{4}hcR_\infty = \frac{3}{8} \cdot \frac{e_0^2}{4\pi\varepsilon_0a}$, so
   $$\alpha \ge \frac{2 \cdot 0.5549}{3/8} \cdot 4\pi\varepsilon_0a^3 \approx 2.96 \cdot 4\pi\varepsilon_0a^3$$
4. (c) We expand $z\psi_{1\mathrm s}$ in the complete set; the integral of its square is $\sum_k\lvert z_{k1}\rvert^2 = \langle z^2\rangle$. The $k = 1$ term is $\langle z\rangle^2 = 0$. Because of spherical symmetry $\langle z^2\rangle = \frac{1}{3}\langle r^2\rangle = a^2$.
5. All the denominators are at least $E_2 - E_1$. If we replace them by the smallest one, we can only increase the sum:
   $$\alpha \le \frac{2}{3/8} \cdot 4\pi\varepsilon_0a^3 \approx 5.33 \cdot 4\pi\varepsilon_0a^3$$
6. Answer: $2.96 < \alpha/(4\pi\varepsilon_0a^3) < 5.33$, and the exact value $4.5$ lies in between. The $2\mathrm p$ state alone gives $66\,\%$ of the polarisability; the higher states and the ionised part are not negligible.

### Task 3

a) State precisely the theorem on the first and second corrections to the energy, and derive it. b) Prove that the ground-state energy to first order is an upper bound. c) Justify whether this is true: “Since a hydrogen atom in the $2\mathrm s$ state is spherically symmetric, its energy in a weak electric field does not change to first order.” Neglect the fine structure. d) Justify whether this is true: “Fermi's golden rule holds for arbitrarily long times, since the rate does not depend on time.”

**Rešitev:**

1. a) Conditions: $\hat H_0$ and $\hat W$ are Hermitian and independent of time, the level $n$ is discrete and non-degenerate, and the unperturbed functions are orthonormal and complete. The corrections are $W_{nn}$ and $\sum_{k\ne n}\lvert W_{kn}\rvert^2/(E_n^{(0)} - E_k^{(0)})$. Derivation: series in $\lambda$, equating the coefficients, projection of the first order onto $\psi_n^{(0)}$ and $\psi_k^{(0)}$, projection of the second order onto $\psi_n^{(0)}$.
2. b) $E_0^{(0)} + W_{00} = \int\psi_0^{(0)*}(\hat H_0 + \hat W)\psi_0^{(0)}\,\mathrm dV$ is the average of $\hat H$ in a normalised state. By the variational theorem it is not smaller than the true energy $E_0$.
3. c) False. The diagonal element is indeed zero, but the $n = 2$ level is degenerate. The element between $2\mathrm s$ and $2\mathrm p_z$ is $-3e_0\mathcal Ea \ne 0$. The first corrections are the eigenvalues of the matrix, that is, $\pm3e_0\mathcal Ea$, and $2\mathrm s$ is not the right starting state at all.
4. d) False. The rule is derived to first order, which requires $\Gamma t \ll 1$; otherwise the probability would exceed $1$. Too short a time is no good either, because the peak then covers energies at which the matrix element and the density of states are already different. At longer times an exponential law with the same $\Gamma$ holds in many cases, but this needs an additional derivation.

## Drugače: Z analogijo

On the table there is a toy: two identical pendulums connected by a weak spring. If you displace one of them, the energy slowly moves to the other and back, no matter how weak the spring is. The system's true “own” oscillations are not “the left one swings” and “the right one swings”, but “both together” and “in opposite directions”. For a weak spring the separation of their frequencies is proportional to the strength of the spring. This is the **degenerate** case.

Now shorten one pendulum so that it has a considerably higher frequency. The same weak spring now transfers almost nothing. The left pendulum swings almost alone, the right one barely moves. The frequencies shift only slightly, the lower one a little down and the upper one a little up. This is the **non-degenerate** case.

| pendulums | states |
|---|---|
| difference in frequency | separation $\Delta$ |
| strength of the spring | coupling $w$ |
| “together”, “opposite” | the right combinations |

The comparison has a limit. With real pendulums the spring also slightly changes each frequency separately (the diagonal element), which is missing from the table. For a pendulum the square of the amplitude is a measure of the energy, in quantum mechanics of the probability.

## Drugače: Uporaba v stroki

**Optical clocks.** The radiation from walls at $300\,\mathrm K$ has an average field of about $830\,\mathrm{V/m}$. The Stark shift of the clock transition is proportional to the difference between the polarisabilities of the two states. The mean square of the field grows as the fourth power of the temperature. To correct the clock we therefore need to know the temperature of the walls; if we halve the absolute temperature, the shift becomes about $16$ times smaller.

**Computational chemistry.** The starting point of many programs is a variational calculation with a single arrangement of the electrons in orbitals (the Hartree–Fock method). The correlation is then added with second-order perturbation theory; the method is called MP2. Its prediction is not an average of $\hat H$ in a trial state, so it is not necessarily an upper bound. When occupied and empty orbitals have almost the same energy, it can fail for a reason you know: the denominators are too small.

**Near-infrared spectroscopy.** Moisture in grain, tablets and soil is measured with the overtones and combination bands of the $\mathrm{O{-}H}$ vibrations. In the harmonic approximation and with a linear dipole moment they would be forbidden; we see them because of anharmonicity and a non-linear dipole.

**Attraction between molecules.** Two neutral atoms at a distance $R$ are linked by the second order: the instantaneous dipole of one induces a dipole in the other. The energy is proportional to $-1/R^6$ and approximately to the product of the polarisabilities. This explains the boiling points of the noble gases, which rise from helium to xenon.

**Semiconductor lasers and detectors.** The absorption of light in the layers is calculated with the golden rule. The thickness of the layer determines the levels and the density of states, and small growth errors are treated as in Example 1.

## Drugače: Bolj natančno

**The second order without a sum.** We can avoid the series if we solve the first-order equation directly. We measure in lengths $a$, energies $\frac{e_0^2}{4\pi\varepsilon_0a}$ and fields $\frac{e_0}{4\pi\varepsilon_0a^2}$. For $\hat W = \mathcal Ez$ the equation

$$\left(\hat H_0 + \tfrac{1}{2}\right)\psi^{(1)} = -\mathcal Ez\,\psi_{1\mathrm s}$$

is solved by the function

$$\psi^{(1)} = -\mathcal E\,z\left(1 + \tfrac{r}{2}\right)\psi_{1\mathrm s}$$

We can check this by substitution. The second order is then

$$E^{(2)} = -\mathcal E^2\left\langle z^2\left(1 + \tfrac{r}{2}\right)\right\rangle$$

Because of symmetry $\langle z^2\rangle = \frac{1}{3}\langle r^2\rangle = 1$ and $\langle z^2r\rangle = \frac{1}{3}\langle r^3\rangle = \frac{5}{2}$, so $E^{(2)} = -\frac{9}{4}\mathcal E^2$ and $\alpha = \frac{9}{2}$.

**The repulsion in helium.** At a distance $r$ the cloud of an electron in $1\mathrm s$ with charge $\zeta$ creates the potential energy $\frac{1}{r}\left[1 - (1 + \zeta r)\,\mathrm e^{-2\zeta r}\right]$ of the other electron. We average it over the other cloud:

$$W_{00} = 4\zeta^3\int_0^\infty r\left[1 - (1 + \zeta r)\,\mathrm e^{-2\zeta r}\right]\mathrm e^{-2\zeta r}\,\mathrm dr$$

$$W_{00} = 4\zeta\left(\frac{1}{4} - \frac{1}{16} - \frac{1}{32}\right) = \frac{5}{8}\zeta$$

The unit here is $2hcR_\infty$, so in units of $hcR_\infty$ we have $\frac{5}{4}\zeta$.

**A condition on the level, not on the operator.** We also need the procedure for a degenerate level when the energies are not exactly equal. It is already required by a group of levels that are closer to each other than the size of the perturbation: we diagonalise the matrix $\hat H_0 + \hat W$ within the group and add the distant levels in the second order.

**What $\hbar/\tau$ tells us.** A state with decay rate $\Gamma$ does not have a sharp energy: the line has a Lorentzian shape with a full width $\hbar\Gamma$ at half maximum, if the lower state is stable. For $2\mathrm p$ in hydrogen this is $4.1 \cdot 10^{-7}\,\mathrm{eV}$, considerably less than the fine structure.

**What comes next.** More accurate calculations for helium, the Auger effect, the intensities and polarisation of individual lines, and scattering are dealt with in further courses; the tool is the same.

## Preveri se

? In a two-dimensional square box the first excited level has two states with the same energy. We add a weak perturbation $\hat W$. What is the first correction to the energy?
- $W_{11}$ and $W_{22}$ in an arbitrarily chosen basis of the two states.
~ This is right only if the element between the states is zero. In an arbitrary basis it generally is not.
+ The eigenvalues of the $2 \times 2$ matrix with the elements of the perturbation between the two states.
- $\lvert W_{12}\rvert^2$ divided by the difference between the energies of the two states.
~ The energy difference is zero; the second-order formula does not apply here.
- Zero, because the shifts cancel owing to the equal energies.
~ The shifts may add up to zero, but each of them need not be zero.
> The perturbation itself selects the right combinations of the states. In *this* basis the first order is again the average of the perturbation.

? The graph (invented data) shows the energies of two levels that we vary with an external field. Without the coupling between them the straight lines would cross. What is the absolute value of the matrix element between the states, in $\mathrm{meV}$?
:::risba graf
opis: Two levels as functions of the field. The curves approach each other and then move apart again. They are closest at field 5: the lower one is at 7, the upper one at 13 millielectronvolts. The dashed straight lines cross there at 10.
x: 0 .. 10 | 1 | field
y: 0 .. 20 | 2 | energy (meV)
f: 10+sqrt((x-5)^2+9) | modra debelo
f: 10-sqrt((x-5)^2+9) | oranžna debelo
f: x+5 | siva črtkano
f: 15-x | siva črtkano
:::
= 3 | 0.1
~ 6 | This is the smallest separation between the levels; each one moves away from the crossing by half of it.
~ 7 | You read off the energy of the lower level, not its distance from the crossing.
~ 9 | For equal levels the shift equals w, not its square.
> At the crossing the unperturbed levels are equal, so the exact ones are at $10 \pm w$. The separation $6\,\mathrm{meV}$ is $2w$.

? Arrange four values for the energy of the helium ground state from the highest to the lowest.
1. the repulsion between the electrons to first order
2. the variational calculation with one adjustable charge
3. the measured value
4. the calculation without the repulsion between the electrons
> $-74.8$, $-77.5$, $-79.0$ and $-108.8\,\mathrm{eV}$. The first two values are averages of the true Hamiltonian and therefore lie above the measured one. The last is not.

? A hydrogen atom in the ground state is in a weak uniform electric field. What happens to the shift of its energy if we double the field?
- It doubles.
~ The shift is linear for the level n = 2, where the states are degenerate. For the ground state the first order is zero.
+ It becomes four times as large and stays negative.
- It stays zero, because the cloud is spherically symmetric.
~ The first order is zero, but the field deforms the cloud. The second order takes this into account.
- It becomes four times as large, but the energy rises.
~ For the ground state all the denominators of the second order are negative, so the energy falls.
> $\Delta E = -\frac{1}{2}\alpha\mathcal E^2$.

? A variational calculation for the ion $\mathrm{Be^{2+}}$ ($Z = 4$, two electrons) uses one adjustable charge $\zeta$. What is the predicted energy in electronvolts? Take $hcR_\infty = 13.6057\,\mathrm{eV}$ and round to one decimal place.
= -370.0 | 0.3
~ -367.4 | This is the first order with charge 4. The adjustable charge lowers the energy further.
~ -435.4 | You left out the repulsion between the electrons.
~ -185.0 | You took only one electron into account; the energy is −2(Z − 5/16)² units.
> $\zeta = 4 - 0.3125 = 3.6875$, so $E = -2 \cdot 3.6875^2 \cdot 13.6057 \approx -370.0\,\mathrm{eV}$.

:::simboli
\hat H | Hamiltonian | \hat H = \hat H_0 + \lambda\hat W | J
H | matrix of the Hamiltonian | | J
\hat H_0 | unperturbed Hamiltonian | | J
\hat W | perturbation | | J
W | matrix of the perturbation | | J
W_{kn}, W_{nk}, W_{fi}, W_{fk}, W_{ij}, W_{nn} | matrix element of the perturbation | W_{kn} = \int\psi_k^{(0)*}\hat W\psi_n^{(0)}\,\mathrm dV | J
W_{00} | average of the perturbation in the ground state | | J
\lambda | dimensionless order-counting parameter | | –
w | matrix element between two levels | | J
E_1, E_2 | energies of the two levels | | J
E_\pm | exact energies of the two levels | | J
E_n | energy of the n-th level | | J | superscript (0): unperturbed; (1), (2): corrections
E_0 | energy of the ground state | | J
E_k | energy of the k-th state | | J | superscript (0): unperturbed
E_i, E_f | energies of the initial and final states | | J
E_{\min} | lowest value in the chosen family of functions | | J
E_{2,3/2}, E_{2,1/2} | 2p levels with different j | | J
E | energy | | J | script $\mathcal E$: electric field strength
\psi_n | eigenfunction | | m^{-3/2} | superscript (0): unperturbed; (1): first correction
\psi_{1\mathrm s} | ground state of hydrogen | | m^{-3/2}
\psi | wave function | | m^{-3/2}
\varphi_i, \varphi_j | states of the degenerate level | | m^{-3/2}
\phi | trial function | | m^{-3/2}
c_k, c_f | coefficient in the expansion in states | | –
b | oscillator length | b = \sqrt{\frac{\hbar}{\mu\omega}} | m
\omega | angular frequency | | s^{-1}
\omega_{fi}, \omega_{fk} | angular frequency of the transition | \omega_{fi} = \frac{E_f - E_i}{\hbar} | s^{-1}
\mu | reduced mass | | kg
F | constant force | | N
\gamma | coefficient of $x^3$ | | J/m^3
\beta | coefficient of $x^4$ | | J/m^4
D_e | depth of the Morse curve | | J
u | parameter of the Morse curve | | m^{-1}
J_c | average repulsion of the two clouds | | J
K | exchange integral | | J
\alpha | polarisability | \alpha = 18\pi\varepsilon_0a^3 | C\,m^2/V
\alpha_{\mathrm{fs}} | fine-structure constant | \alpha_{\mathrm{fs}} = \frac{e_0^2}{4\pi\varepsilon_0\hbar c} | –
\Delta E | energy shift | | J
\Delta E_{1\mathrm s}, \Delta E_{n=2} | Stark shift of the level | | J
\Delta E_{nj} | fine-structure correction | | J
a | Bohr radius (for hydrogen) | a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2} | m
R_\infty | Rydberg constant | | m^{-1}
e_0 | elementary charge | | C
\varepsilon_0 | vacuum permittivity | | A\,s/(V\,m)
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
h | Planck constant | | J\,s
c | speed of light | | m/s
n | quantum number of the level | | –
j | total angular momentum quantum number | | –
Z | atomic number of the nucleus | | –
\zeta | trial charge | \zeta = Z - \frac{5}{16} | –
P_{i\to f} | transition probability | | –
\Gamma | transition probability per unit time | \Gamma = \frac{2\pi}{\hbar}\lvert W_{fi}\rvert^2\rho(E_f) | s^{-1}
\rho | density of final states | | J^{-1}
A | spontaneous emission rate | A = \frac{1}{\tau} | s^{-1}
\vec r_{fi}, z_{fi} | matrix element of the position | | m
z_{k1} | matrix element of the coordinate z | | m
z | coordinate in the direction of the field | | m
r | distance from the nucleus | | m
x | position | | m
t | time | | s
L | width of the well | | m
d | thickness of the layer | | m | upright: the differentiation sign
V_0 | height of the perturbation | | J
V | potential energy or volume | |
e | base of natural logarithms | | –
i | imaginary unit | | – | italic: initial state
k | index of the state | | –
:::

<<RACUN
vrednost: sqrt(1.2) | 1.0954
vrednost: 1.1-0.2^2/8 | 1.095
vrednost: 40*(0.05+sin(pi*0.05)/pi) | 3.99
vrednost: 40*(0.05-sin(2*pi*0.05)/(2*pi)) | 0.0327
vrednost: 3*56.12-3.9918+0.0327 | 164.4
vrednost: 3.96/(8*56.12) | 0.0088
vrednost: 3*10^7*5.29177*10^(-11)*1000 | 1.5875
vrednost: 1.58753*8.06554 | 12.80
vrednost: 4.5*4*pi*8.8541878*10^(-12)*(5.29177*10^(-11))^3*10^41 | 7.42
vrednost: 0.5*7.42*10^(-41)*10^14/(1.602177*10^(-19))*10^8 | 2.316
vrednost: 1.5875*10^(-3)/(2.3154*10^(-8)) | 68563
vrednost: 5/36*13.6057 | 1.890
vrednost: 0.3652/8065.544/(3*5.29177*10^(-11))/10^5 | 2.85
vrednost: sqrt(4*5.67037*10^(-8)*300^4/(2.99792*10^8*8.8541878*10^(-12))) | 832
vrednost: 13.605693/(16*137.035999^2)*10^5 | 4.528
vrednost: 13.605693/(16*137.035999^2)*8065.544 | 0.3652
vrednost: 82259.2850-82258.9191 | 0.3659
vrednost: -5.5*13.6057 | -74.83
vrednost: -14.25*13.6057 | -193.88
vrednost: -2*1.6875^2*13.6057 | -77.49
vrednost: -2*2.6875^2*13.6057 | -196.54
vrednost: -2*0.6875^2*13.6057 | -12.86
vrednost: 24.587389+54.417766 | 79.005
vrednost: 75.640097+122.454359 | 198.094
vrednost: 77.4887-54.4228 | 23.07
vrednost: (79.005-74.831)/79.005*100 | 5.28
vrednost: (79.005-77.489)/79.005*100 | 1.92
vrednost: 2*64/729*13.6057 | 2.389
vrednost: (166277.4376-159855.9718)/8065.544 | 0.796
vrednost: 2^15/3^10 | 0.5549
vrednost: 0.75*13.6057/(6.5821*10^(-16))/10^16 | 1.5503
vrednost: 4*0.0072974*(1.5503*10^16)^3/(3*(2.99792*10^8)^2)*1.554*10^(-21)/10^8 | 6.27
vrednost: 10/6.268 | 1.595
vrednost: 1.5503*10^16*1.595*10^(-9)/(2*pi)/10^6 | 3.94
vrednost: 6.5821*10^(-16)*6.268*10^8*10^7 | 4.126
vrednost: 2990^2/(4*42981) | 52.0
vrednost: 7*2990^2/(64*42981) | 22.75
vrednost: 2990-2*52 | 2886
enako: (14*n^2+14*n+7)-(30*n^2+30*n+11) | -16*(n+1/2)^2
vrednost: 2*0.5549/(3/8) | 2.96
vrednost: 2/(3/8) | 5.333
vrednost: 2.96/4.5 | 0.658
enako: 4*(1/4-1/16-1/32) | 5/8
vrednost: -2*3.6875^2*13.6057 | -370.0
vrednost: (-2*16+5)*13.6057 | -367.35
>>
