---
izvirnik: fac3c695d7c4
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

“In the hydrogen atom the electron circles the proton at a distance of $53\,\mathrm{pm}$. That is how Bohr already calculated it, and he got $13.6\,\mathrm{eV}$, which agrees with measurement. So the picture is correct.”

The two numbers your classmate quotes are right, but the conclusion is not. A circling electron would have angular momentum, and the atom would be as flat as a plate. The calculation we are about to do predicts something else for the ground state: the angular momentum due to motion around the nucleus is *exactly zero*, and the atom is spherically symmetric. The same calculation also returns both of Bohr's numbers and tells us what $53\,\mathrm{pm}$ really means.

The hydrogen atom is the only neutral atom for which we can solve the Schrödinger equation in closed form. Its solutions are the source of the labels and angular shapes of the $\mathrm s$, $\mathrm p$ and $\mathrm d$ orbitals, which we also use in chemistry to describe other atoms.

## Razlaga

### Angular momentum does not have three definite components at once

Classical angular momentum is $\vec L = \vec r \times \vec p$. We turn it into an operator by taking $\hat p_x = -\mathrm i\hbar\frac{\partial}{\partial x}$ for momentum, and similarly for the other two axes:

$$\hat L_z = \hat x\hat p_y - \hat y\hat p_x$$

$\hat L_x$ and $\hat L_y$ are obtained by the cyclic permutation $x \to y \to z \to x$.

For operators, order matters. The difference $[\hat A, \hat B] = \hat A\hat B - \hat B\hat A$ is called the **commutator**; for position and momentum along the same axis it is $[\hat x, \hat p_x] = \mathrm i\hbar$, for different axes it is zero. If the commutator of two operators is zero, we say that they **commute**.

**Theorem.** The following commutators hold:

$$[\hat L_x, \hat L_y] = \mathrm i\hbar\hat L_z$$

and its cyclic permutations, and with $\hat L^2 = \hat L_x^2 + \hat L_y^2 + \hat L_z^2$ also

$$[\hat L^2, \hat L_z] = 0$$

**Proof.** In $[\hat y\hat p_z - \hat z\hat p_y,\; \hat z\hat p_x - \hat x\hat p_z]$ only the terms in which $\hat z$ and $\hat p_z$ appear together contribute:

$$\hat y\hat p_x[\hat p_z, \hat z] + \hat x\hat p_y[\hat z, \hat p_z] = \mathrm i\hbar(\hat x\hat p_y - \hat y\hat p_x) = \mathrm i\hbar\hat L_z$$

For the second part we use $[\hat A^2, \hat B] = \hat A[\hat A, \hat B] + [\hat A, \hat B]\hat A$. The term with $\hat L_x^2$ gives $-\mathrm i\hbar(\hat L_x\hat L_y + \hat L_y\hat L_x)$, and the term with $\hat L_y^2$ gives the same with the opposite sign. $\blacksquare$

The components do not commute with one another, so in general they do not have definite values at the same time. The exception is a state in which all three are zero. The magnitude and *one* component can be definite. By convention this is $\hat L_z$; we choose the $z$ axis ourselves.

### The ladder for angular momentum

For the oscillator we obtained the energies with two operators that move the state by one rung. Here it is similar:

$$\hat L_\pm = \hat L_x \pm \mathrm i\hat L_y$$

From the commutators it follows that $[\hat L_z, \hat L_\pm] = \pm\hbar\hat L_\pm$ and $[\hat L^2, \hat L_\pm] = 0$. The two operators are **adjoints** of each other: in an integral we may move one of them from the right-hand function to the left-hand one if we replace it with the other, $\int\varphi^*\hat L_+\psi\,\mathrm dV = \int(\hat L_-\varphi)^*\psi\,\mathrm dV$. Their products are

$$\hat L_\mp\hat L_\pm = \hat L^2 - \hat L_z^2 \mp \hbar\hat L_z$$

**Theorem.** Let three Hermitian operators satisfy the commutators above, and let $Y$ be a normalised common eigenfunction of $\hat L^2$ and $\hat L_z$. Then the eigenvalues are $\hbar^2l(l + 1)$ and $\hbar m$, where

- $l$ is one of the numbers $0, \frac{1}{2}, 1, \frac{3}{2}, \dots$ and
- $m$ is one of the $2l + 1$ numbers $-l, -l + 1, \dots, l$.

**Proof.** Let us write $\hat L^2Y = \hbar^2\lambda Y$ and $\hat L_zY = \hbar mY$.

1. *The step.* Since $\hat L_z\hat L_\pm Y = \hat L_\pm(\hat L_z \pm \hbar)Y$, $\hat L_\pm Y$ has the value $\hbar(m \pm 1)$ and the same $\lambda$, unless it is zero.
2. *The limit.* The square of the norm of the function $\hat L_\pm Y$, that is, the integral of the square of its absolute value, is, because the operators are adjoints, the average of the operator $\hat L_\mp\hat L_\pm$ in the state $Y$. This is $\hbar^2(\lambda - m^2 \mp m) \ge 0$. For a given $\lambda$, $m$ therefore cannot increase or decrease without end.
3. *The top.* At the largest $m$, which we denote by $l$, we have $\hat L_+Y = 0$ and $\lambda = l(l + 1)$.
4. *The bottom.* From the top we step down with $\hat L_-$ to the smallest value $m'$, where $\lambda = m'(m' - 1)$. The equation $m'(m' - 1) = l(l + 1)$ has the solutions $m' = -l$ and $m' = l + 1$; the second is above the top.
5. *The number of rungs.* We get from $l$ to $-l$ in whole steps, so $2l$ is a non-negative integer. $\blacksquare$

With the usual choice of phases, step 2 also gives

$$\hat L_\pm Y_{lm} = \hbar\sqrt{l(l + 1) - m(m \pm 1)}\;Y_{l,m\pm1}$$

The proof used only the commutators. The half-integer values are therefore not a computational mistake: we will need them for spin in the next lesson. For angular momentum due to motion in space, however, they drop out, as the next section shows.

:::risba graf
opis: A semicircle with radius the square root of 6, approximately 2.45. From the origin five arrows lead to the semicircle, with heights 2, 1, 0, minus 1 and minus 2. None of the arrows points vertically.
x: -0,6 .. 3,4 | 1 | ⊥ z
y: -2,8 .. 2,8 | 1 | L_z / ħ
enako: da
f: sqrt(6-x^2) | siva črtkano | 0 .. 2,449
f: -sqrt(6-x^2) | siva črtkano | 0 .. 2,449
puščica: 0; 0 -> 1,414; 2 | | desno | modra
puščica: 0; 0 -> 2,236; 1 | | desno | modra
puščica: 0; 0 -> 2,449; 0 | | desno | modra
puščica: 0; 0 -> 2,236; -1 | | desno | modra
puščica: 0; 0 -> 1,414; -2 | | desno | modra
napis: 2,1; 2,15 | m = 2 | sredina
napis: 2,85; 1,1 | m = 1 | sredina
napis: 1,75; 0,2 | m = 0 | sredina
napis: 2,9; -1,1 | m = −1 | sredina
napis: 2,15; -2,15 | m = −2 | sredina
podnapis: Magnitude and projections for l = 2
:::

The vertical direction shows the projection onto the $z$ axis, the horizontal one the part perpendicular to it. The length of the arrow is $\sqrt{l(l + 1)}$, its height is $m$. The picture shows only the magnitude and one component. The direction in the $xy$ plane is not hidden; in these states it is not determined.

:::premisli
For an angular momentum with $l = 2$ the largest projection onto the $z$ axis is $2\hbar$, while the magnitude is $\sqrt 6\,\hbar \approx 2.45\,\hbar$. Why can the angular momentum not point exactly along the $z$ axis?
---
Then $L_x$ and $L_y$ would be exactly zero and $L_z$ would be $\sqrt 6\,\hbar$. All three components would be definite at the same time, which the commutator $[\hat L_x, \hat L_y] = \mathrm i\hbar\hat L_z$ does not allow for non-zero $L_z$. In the state with $m = 2$ we have $\langle L_x^2 + L_y^2\rangle = (6 - 4)\hbar^2 = 2\hbar^2$. Because of this remainder, the magnitude $\sqrt 6\,\hbar$ is greater than the projection $2\hbar$.
:::

### Spherical harmonics

In spherical coordinates $\vartheta$ (the angle from the $z$ axis) and $\varphi$ (the angle around it)

$$\hat L_z = -\mathrm i\hbar\frac{\partial}{\partial\varphi}$$

$$\hat L_\pm = \hbar\,\mathrm e^{\pm\mathrm i\varphi}\left(\pm\frac{\partial}{\partial\vartheta} + \mathrm i\cot\vartheta\,\frac{\partial}{\partial\varphi}\right)$$

The eigenfunction of $\hat L_z$ is $\mathrm e^{\mathrm im\varphi}$. The points with the angles $\varphi$ and $\varphi + 2\pi$ are the same point in space, so the value of the function there must be the same. Hence $m$ is an **integer**, and with it also $l = 0, 1, 2, \dots$

The highest function is given by the condition $\hat L_+Y_{ll} = 0$. For $Y_{ll} = f(\vartheta)\,\mathrm e^{\mathrm il\varphi}$ it becomes $f' = l\cot\vartheta\,f$, with the solution $f \propto \sin^l\vartheta$. We obtain the others with $\hat L_-$. These are the **spherical harmonics** $Y_{lm}$, normalised over the solid angle:

$$\int_0^{2\pi}\!\!\int_0^\pi Y_{l'm'}^*\,Y_{lm}\sin\vartheta\,\mathrm d\vartheta\,\mathrm d\varphi = \delta_{ll'}\delta_{mm'}$$

The symbol on the right is $1$ if the pairs of indices are equal, and $0$ otherwise.

| $l, m$ | $Y_{lm}$ |
|---|---|
| $0, 0$ | $\sqrt{\frac{1}{4\pi}}$ |
| $1, 0$ | $\sqrt{\frac{3}{4\pi}}\cos\vartheta$ |
| $1, \pm1$ | $\mp\sqrt{\frac{3}{8\pi}}\sin\vartheta\,\mathrm e^{\pm\mathrm i\varphi}$ |
| $2, 0$ | $\sqrt{\frac{5}{16\pi}}(3\cos^2\vartheta - 1)$ |

On inversion through the origin $Y_{lm}$ is multiplied by $(-1)^l$; this is its **parity**.

### Motion in a central potential

Two particles that act on each other with a force depending only on the distance are described by the motion of the centre of mass and by the relative motion. The latter is the motion of a single particle with the reduced mass $\mu$ in the potential $V(r)$. The kinetic energy operator splits into a radial and an angular part:

$$\hat H = -\frac{\hbar^2}{2\mu}\,\frac{1}{r^2}\frac{\partial}{\partial r}\left(r^2\frac{\partial}{\partial r}\right) + \frac{\hat L^2}{2\mu r^2} + V(r)$$

The operators $\hat H$, $\hat L^2$ and $\hat L_z$ commute with one another, so we look for common eigenfunctions

$$\psi(r, \vartheta, \varphi) = R(r)\,Y_{lm}(\vartheta, \varphi)$$

We already know the angular part. The radial part is simplified by $u(r) = r\,R(r)$, because $\frac{1}{r^2}(r^2R')' = \frac{u''}{r}$. What remains is the **radial equation**

$$-\frac{\hbar^2}{2\mu}\,u'' + V_{\mathrm{eff}}(r)\,u = E\,u$$

$$V_{\mathrm{eff}}(r) = V(r) + \frac{\hbar^2l(l + 1)}{2\mu r^2}$$

This is a one-dimensional Schrödinger equation for $r > 0$ with the conditions $u(0) = 0$ and $\int_0^\infty\lvert u\rvert^2\,\mathrm dr = 1$. The second term of the effective potential, the **centrifugal barrier**, is the kinetic energy of the angular motion. The number $m$ does not appear in the equation, so in any central potential every level with a given $l$ has at least $2l + 1$ states.

For hydrogen $V = -\frac{e_0^2}{4\pi\varepsilon_0r}$. In the picture we measure distance in units of $a \approx 53\,\mathrm{pm}$; the length $a$ is introduced in the next section. Predict where the curve will have its minimum for $l = 1$ and what will happen to it for $l = 0$, then move the slider.

:::risba graf
opis: Effective potential of the hydrogen atom in atomic units for l = {l}. At the initial value 1 there is a high barrier at small distances, and the minimum is at distance 2 with the value minus 0.25. For l = 0 there is no barrier. For l = 2 the minimum is shallower and at distance 6. The dashed curve is the Coulomb potential alone.
x: 0 .. 12 | 2 | r/a
y: -1 .. 1 | 0,5 | energy (27.2 eV)
drsnik: l | 0 .. 3 | 1 | 1 | quantum number l
f: -1/x | siva črtkano | 1 .. 12
f: -1/x + l*(l+1)/(2*x^2) | modra debelo | 0,62 .. 12
podnapis: Effective potential for l = {l}
:::

### A pattern in a few cases

Let the charge of the nucleus be $Ze_0$; for hydrogen $Z = 1$. From the constants we construct the length

$$a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2}$$

The potential energy is then $V = -\frac{\hbar^2}{\mu}\,\frac{Z}{a\,r}$. If the mass of the nucleus were infinite, we would have $\mu = m_e$, and $a$ would equal the **Bohr radius** $a_0 = 52.918\,\mathrm{pm}$. For real hydrogen $a$ is larger by $0.05\,\%$.

Let us try $u = r^{l+1}\mathrm e^{-\kappa r}$. We differentiate twice:

$$u'' = \left[\frac{l(l + 1)}{r^2} - \frac{2\kappa(l + 1)}{r} + \kappa^2\right]u$$

The first term cancels with the centrifugal one in the radial equation. The terms with $\frac{1}{r}$ cancel if $\kappa = \frac{Z}{(l + 1)a}$. What remains is $E = -\frac{\hbar^2\kappa^2}{2\mu}$. In units of $\frac{\hbar^2Z^2}{2\mu a^2}$ we get:

| $l$ | $\kappa$ | $E$ |
|---|---|---|
| $0$ | $Z/a$ | $-1$ |
| $1$ | $Z/(2a)$ | $-\frac{1}{4}$ |
| $2$ | $Z/(3a)$ | $-\frac{1}{9}$ |

A sequence $-1/n^2$ is emerging. Are these all the energies? The general solution gives the answer.

### A series that must terminate

For a bound state $E < 0$. Let us introduce $\kappa = \frac{\sqrt{-2\mu E}}{\hbar}$, $\rho = \kappa r$ and $\rho_0 = \frac{2Z}{\kappa a}$. The radial equation becomes

$$\frac{\mathrm d^2u}{\mathrm d\rho^2} = \left[1 - \frac{\rho_0}{\rho} + \frac{l(l + 1)}{\rho^2}\right]u$$

A larger $\rho_0$ means a smaller $\kappa$ and hence a higher energy, closer to zero. But what about energies between the values in the table? In the sketch we solve the equation for $l = 0$ from the nucleus outwards. At $\rho_0 = 6$ the tail settles at zero. First predict what it does if we miss the energy by just a little, in one direction and in the other. Then find the other two values of $\rho_0$ between $1.5$ and $7$ at which the tail settles. Compare the curves just below and just above each of them: where does the tail go, and how many zeros does the curve have?

:::skica rep-krivulje/rep
opis: Interactive sketch. The function u for l = 0 as a function of the dimensionless distance, from 0 to 15, for the chosen energy parameter. At the value 6, which corresponds to the energy −1.51 eV, the tail settles at zero. The student predicts what happens at 5.9 and 6.1. At 5.9 the curve is similar up to distance 5 and then runs away upwards; at 6.1 it runs away downwards. The student then uses the slider to look for other values. Between 1.5 and 7 the tail settles only at 2, 4 and 6, with 0, 1 and 2 zeros, at the energies −13.6, −3.40 and −1.51 eV. On passing each of them the tail changes direction.
:::

**Theorem.** The energies of the bound states are exactly

$$E_n = -\frac{\hbar^2Z^2}{2\mu a^2}\,\frac{1}{n^2}$$

for $n = 1, 2, 3, \dots$ For a given $n$ the possible values are $l = 0, 1, \dots, n - 1$.

**Derivation.**

1. *Behaviour at the ends.* For large $\rho$ we have $u'' \approx u$, and only the decreasing part $\mathrm e^{-\rho}$ is admissible. For small values the term with $l(l + 1)$ dominates and the admissible solution is $\rho^{l+1}$.
2. *Trial solution.* $u = \rho^{l+1}\mathrm e^{-\rho}w(\rho)$ gives
   $$\rho w'' + 2(l + 1 - \rho)w' + (\rho_0 - 2l - 2)w = 0$$
3. *Series.* We substitute $w = \sum_kc_k\rho^k$ and equate the coefficients of $\rho^k$:
   $$c_{k+1} = \frac{2(k + l + 1) - \rho_0}{(k + 1)(k + 2l + 2)}\,c_k$$
4. *If it does not terminate.* For large $k$ the ratio is approximately $\frac{2}{k}$, just as in the series for $\mathrm e^{2\rho}$. From some term onwards all the coefficients have the same sign, so $\lvert w\rvert$ grows faster than, say, $\mathrm e^{3\rho/2}$. The function $u$ would grow at least as fast as $\mathrm e^{\rho/2}$ and could not be normalised.
5. *So the series terminates.* At some $k = N$ the numerator is zero: $\rho_0 = 2(N + l + 1) = 2n$. Hence $\kappa = \frac{Z}{na}$, and with it $E_n$. Since $N \ge 0$, we have $l \le n - 1$. $\blacksquare$

The number $n = N + l + 1$ is the **principal quantum number**. The polynomial $w$ has degree $N = n - l - 1$ and exactly that many positive zeros, that is, **radial nodes**.

The energy does not depend on $l$. The degeneracy of the level is

$$\sum_{l=0}^{n-1}(2l + 1) = n^2$$

The independence of $m$ follows from spherical symmetry, whereas the independence of $l$ is a special feature of the $1/r$ potential. That is why it no longer holds in atoms with several electrons. Because of spin, the number of states is doubled.

For $E > 0$ there are no bound states. There all energies are allowed: the electron is free, the atom is ionised.

### Where the electron is

The probability that the electron is between $r$ and $r + \mathrm dr$ in any direction is $P(r)\,\mathrm dr$. The integral over the angles gives $1$, and what remains is the **radial probability density**

$$P(r) = r^2\lvert R(r)\rvert^2 = \lvert u(r)\rvert^2$$

The first normalised radial functions are:

| state | $R_{nl}\cdot(a/Z)^{3/2}$, $s = Zr/a$ |
|---|---|
| $1\mathrm s$ | $2\,\mathrm e^{-s}$ |
| $2\mathrm s$ | $\frac{1}{\sqrt 2}\left(1 - \frac{s}{2}\right)\mathrm e^{-s/2}$ |
| $2\mathrm p$ | $\frac{1}{2\sqrt 6}\,s\,\mathrm e^{-s/2}$ |

:::risba graf
opis: Radial probability density for 1s, 2s and 2p in hydrogen. The 1s curve has one peak at 1 with height 0.54. The 2p curve has one peak at 4 with height 0.20. The 2s curve has a small peak at 0.76, a zero at 2 and a large peak at 5.24 with height 0.19.
x: 0 .. 14 | 2 | r/a
y: 0 .. 0,6 | 0,1 | P(r) · a
f: 4*x^2*exp(-2*x) | modra debelo
f: 0,5*x^2*(1-x/2)^2*exp(-x) | oranžna debelo
f: x^4*exp(-x)/24 | zelena črtkano
napis: 2,2; 0,5 | 1s | sredina
napis: 3,1; 0,23 | 2p | sredina
napis: 7; 0,19 | 2s | sredina
podnapis: How far the electron is from the nucleus
:::

The **most probable distance** in the ground state: the derivative of $r^2\mathrm e^{-2Zr/a}$ is zero at $r = a/Z$. This is your classmate's $53\,\mathrm{pm}$. It is not the radius of an orbit but the peak of a distribution that extends from zero to arbitrarily large distances. The average distance is larger:

$$\langle r\rangle = \frac{a}{2Z}\left[3n^2 - l(l + 1)\right]$$

For $1\mathrm s$ this is $\frac{3}{2}\,\frac{a}{Z}$. For all states $\left\langle\frac{1}{r}\right\rangle = \frac{Z}{n^2a}$ also holds, so the average potential energy is $\langle V\rangle = 2E_n$ and the average kinetic energy $\langle T\rangle = -E_n$. The electron in the ground state has no angular momentum, but it does have $13.6\,\mathrm{eV}$ of average kinetic energy. So it neither circles nor is at rest.

:::premisli
In the ground state of hydrogen the probability density $\lvert\psi\rvert^2$ is greatest right at the nucleus. The radial density $P(r)$, which tells us at what distance from the nucleus the electron is, is zero there. How do these two fit together?
---
They are two different questions. $\lvert\psi\rvert^2$ tells us the probability in *equally large* small volumes; right at the nucleus it is greatest. $P(r)$ tells us the probability in a *whole* spherical shell. The volume of the shell $4\pi r^2\,\mathrm dr$ tends to zero for small $r$. At $r = a$ the growth of the shell and the decrease of $\lvert\psi\rvert^2$ just balance.
:::

### Spectral lines, ions and the mass of the nucleus

Let us write the energy with the **Rydberg constant** $R_\infty = 1.0973732 \cdot 10^7\,\mathrm{m^{-1}}$, which holds for an infinitely heavy nucleus; $hcR_\infty = 13.60569\,\mathrm{eV}$. For a transition between the levels $n_2 > n_1$

$$\frac{1}{\lambda} = R_\infty\,\frac{\mu}{m_e}\,Z^2\left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right)$$

The formula holds for ions with one electron ($\mathrm{He^+}$, $\mathrm{Li^{2+}}$, …) if we neglect relativistic corrections. In light atoms these are small, but they grow approximately as $Z^4$.

The **reduced mass** $\mu = \frac{m_eM}{m_e + M}$ depends on the mass of the nucleus $M$. That is why two isotopes of the same element have slightly shifted lines even though the charge is the same.

### Selection rules

In electric dipole radiation the probability of a transition is proportional to the square of the absolute value of the integral $\int\psi_2^*\,\vec r\,\psi_1\,\mathrm dV$. It can be non-zero only for

$$\Delta l = \pm1$$

$$\Delta m = 0, \pm1$$

The reason lies in the angles. The coordinates $x$, $y$ and $z$ are $r$ times a sum of spherical harmonics with $l = 1$. The product $\cos\vartheta\,Y_{lm}$ contains only $Y_{l+1,m}$ and $Y_{l-1,m}$, while the product with $\sin\vartheta\,\mathrm e^{\pm\mathrm i\varphi}$ changes $m$ by $\pm1$. The integral with any other harmonic is zero by orthogonality. In the language of conservation: in such a transition the photon carries away angular momentum with quantum number $1$, and the parity of the atom is reversed, so $\Delta l = 0$ is ruled out. There is no restriction on $\Delta n$.

An atom in the $2\mathrm s$ state therefore cannot go to $1\mathrm s$ with a single dipole photon. If it is isolated, it emits two photons, which is much slower: the average time is about $0.12\,\mathrm s$ instead of $1.6\,\mathrm{ns}$ for $2\mathrm p$.

## Rešeni primeri

In the examples $a_0 = 52.9177\,\mathrm{pm}$, $hcR_\infty = 13.60569\,\mathrm{eV}$, $R_\infty = 1.0973732 \cdot 10^7\,\mathrm{m^{-1}}$, and the masses of the proton and the deuteron are $1836.153\,m_e$ and $3670.483\,m_e$.

### Example 1 (easier): the ground state in numbers

For the ground state of hydrogen, calculate the probability that the electron is closer to the nucleus than $a$, and the average distance. What is the most probable distance in the $\mathrm{He^+}$ ion?

**Podatki:** $u(r) = \frac{2}{a^{3/2}}\,r\,\mathrm e^{-r/a}$, $a \approx a_0 = 52.9177\,\mathrm{pm}$, for $\mathrm{He^+}$ $Z = 2$
**Iščemo:** $P(r < a)$, $\langle r\rangle$, $r_{\max}$

:::formula
$P(r < a) = \displaystyle\int_0^a\lvert u\rvert^2\,\mathrm dr$, $\quad \langle r\rangle = \displaystyle\int_0^\infty r\lvert u\rvert^2\,\mathrm dr$
:::

**Rešitev:**

1. With $s = r/a$ we have $P = \int_0^14s^2\mathrm e^{-2s}\,\mathrm ds$. We integrate by parts twice:
   $$P = \left[-(2s^2 + 2s + 1)\,\mathrm e^{-2s}\right]_0^1 = 1 - 5\,\mathrm e^{-2}$$
2. $1 - 5\,\mathrm e^{-2} \approx 0.323$.
3. Average: $\int_0^\infty4s^3\mathrm e^{-2s}\,\mathrm ds = 4 \cdot \frac{3!}{2^4} = \frac{3}{2}$, so $1.5 \cdot 52.92 \approx 79.4$ (in picometres).
4. In $\mathrm{He^+}$ all distances shrink by a factor of $Z = 2$: $r_{\max} = a/2 \approx 26.5\,\mathrm{pm}$.
5. Answer: the electron is within the most probable distance with a probability of only $32\,\%$; on average it is $79\,\mathrm{pm}$ away. The distribution has a long tail outwards, so the average and the peak are not equal.

### Example 2: the $2\mathrm p_x$ orbital

Chemists often draw real orbitals. The angular part of the $2\mathrm p_x$ orbital is $Y_x = \sqrt{\frac{3}{4\pi}}\sin\vartheta\cos\varphi$. (a) What values does a measurement of $L_z$ give, and with what probability? (b) What does a measurement of $L^2$ give, and what does a measurement of $L_x$? (c) What is the probability that the electron is in one of the cones with an angle of $45^\circ$ around the positive or negative $x$ axis?

**Podatki:** $Y_x = \sqrt{\frac{3}{4\pi}}\sin\vartheta\cos\varphi$, $Y_{1,\pm1} = \mp\sqrt{\frac{3}{8\pi}}\sin\vartheta\,\mathrm e^{\pm\mathrm i\varphi}$
**Iščemo:** the outcomes for $L_z$, $L^2$, $L_x$; the probability $P$

:::formula
$Y = \sum_mc_mY_{1m}$, the outcome $\hbar m$ has probability $\lvert c_m\rvert^2$
:::

**Rešitev:**

1. (a) We write the cosine in terms of exponential functions, $\cos\varphi = \frac{1}{2}(\mathrm e^{\mathrm i\varphi} + \mathrm e^{-\mathrm i\varphi})$, because these are eigenfunctions of $\hat L_z$. We get
   $$Y_x = \frac{1}{\sqrt 2}\left(Y_{1,-1} - Y_{11}\right)$$
2. The outcomes are $+\hbar$ and $-\hbar$, each with probability $\frac{1}{2}$. The average is zero, but the outcome $0$ never occurs.
3. (b) Both terms have $l = 1$, so $L^2$ is certainly $2\hbar^2$. The orbital has the form $x\,f(r)$. The operator $\hat L_x = \hat y\hat p_z - \hat z\hat p_y$ differentiates only with respect to $y$ and $z$, and rotation does not affect $f(r)$. Therefore $\hat L_xY_x = 0$, and the outcome is certainly $0$.
4. (c) We measure the angle $\beta$ from the $x$ axis; the density is $\frac{3}{4\pi}\cos^2\beta$. For both cones together:
   $$P = 2\cdot2\pi\cdot\frac{3}{4\pi}\int_0^{\pi/4}\cos^2\beta\sin\beta\,\mathrm d\beta = 1 - \cos^345^\circ \approx 0.646$$
5. Answer: $L_z$ is $\pm\hbar$ with equal probabilities, $L^2 = 2\hbar^2$, $L_x = 0$. The electron is in the cones with probability $65\,\%$, although they take up only $29\,\%$ of all directions. So the $2\mathrm p_x$ orbital has no definite $m$; the $2\mathrm p_z$ orbital, which is simply $m = 0$, does.

### Example 3 (exam level): the line that gave deuterium away

At the end of 1931 Urey and his co-workers discovered deuterium from weak lines right next to those of hydrogen. (a) Calculate the ionisation energies of $\mathrm H$ and $\mathrm D$. (b) Calculate the wavelengths of the $3 \to 2$ transition in vacuum and the separation between them. (c) The gas also contains $\mathrm{He^+}$; for the $6 \to 4$ transition the same formula gives $656.202\,\mathrm{nm}$ in vacuum. What resolving power $\lambda/\Delta\lambda$ does a spectrometer need to separate all three lines? (d) Between which subshells does the $3 \to 2$ transition take place?

**Podatki:** $m_p = 1836.153\,m_e$, $m_d = 3670.483\,m_e$, $R_\infty = 1.0973732 \cdot 10^7\,\mathrm{m^{-1}}$
**Iščemo:** $E_{\mathrm i}$, $\lambda_{\mathrm H}$, $\lambda_{\mathrm D}$, the resolving power, the allowed transitions

:::formula
$E_{\mathrm i} = hcR_\infty\,\dfrac{\mu}{m_e}$, $\quad \lambda = \dfrac{36}{5R_\infty}\,\dfrac{m_e}{\mu}$, $\quad \dfrac{\mu}{m_e} = \dfrac{1}{1 + m_e/M}$
:::

**Rešitev:**

1. The ratios are $\mu_{\mathrm H}/m_e = \dfrac{1836.153}{1837.153} \approx 0.9994557$ and $\mu_{\mathrm D}/m_e = \dfrac{3670.483}{3671.483} \approx 0.9997276$.
2. (a) $13.60569 \cdot 0.9994557 \approx 13.59828$ for $\mathrm H$ and $13.60569 \cdot 0.9997276 \approx 13.60198$ for $\mathrm D$ (in $\mathrm{eV}$). The difference is $3.7\,\mathrm{meV}$.
3. (b) Since $\frac{1}{4} - \frac{1}{9} = \frac{5}{36}$, the basic value is $\dfrac{36}{5R_\infty} \approx 656.1123\,\mathrm{nm}$.
4. We divide by the mass ratios: $\lambda_{\mathrm H} \approx 656.470\,\mathrm{nm}$ and $\lambda_{\mathrm D} \approx 656.291\,\mathrm{nm}$. The separation is $0.179\,\mathrm{nm}$, and the $\mathrm D$ line has the shorter wavelength.
5. (c) The closest pair is $\mathrm D$ and $\mathrm{He^+}$, which are $0.089\,\mathrm{nm}$ apart. The required resolving power is about $656/0.089 \approx 7.4 \cdot 10^3$.
6. (d) By the rule $\Delta l = \pm1$ the allowed transitions are $3\mathrm s \to 2\mathrm p$, $3\mathrm p \to 2\mathrm s$ and $3\mathrm d \to 2\mathrm p$.
7. Answer: the energies are $13.598$ and $13.602\,\mathrm{eV}$, the lines are at $656.470$ and $656.291\,\mathrm{nm}$, and the resolving power must be at least about $7400$. In air the measured values are $656.280$ and $656.101\,\mathrm{nm}$: the separation is the same, but both values are smaller, mainly because the wavelength in air is divided by the refractive index.

### Example 4: your turn – a heavier substitute for the electron

In muonic hydrogen the proton binds a negative muon of mass $206.768\,m_e$ instead of an electron. What is the most probable distance in the ground state, and what is the photon energy in the $2\mathrm p \to 1\mathrm s$ transition?

**Podatki:** $m_\mu = 206.768\,m_e$, $m_p = 1836.153\,m_e$, $a_0 = 52917.7\,\mathrm{fm}$, $hcR_\infty = 13.60569\,\mathrm{eV}$
**Iščemo:** $a$, $\Delta E$

:::formula
$a = a_0\,\dfrac{m_e}{\mu}$, $\quad \Delta E = \dfrac{3}{4}\,hcR_\infty\,\dfrac{\mu}{m_e}$
:::

**Rešitev:**

1. The mass of the muon is not negligible compared with the proton, so first the reduced mass: $\dfrac{\mu}{m_e} = \dfrac{206.768 \cdot 1836.153}{206.768 + 1836.153} \approx 185.84$.
2. Continue on your own: calculate $a$ and $\Delta E$, and compare $a$ with the radius of the proton, $0.84\,\mathrm{fm}$.

:::premisli
In muonic hydrogen the reduced mass is $185.84\,m_e$. What is the most probable distance of the muon from the proton in the ground state, and what is the photon energy in $2\mathrm p \to 1\mathrm s$, if for an infinitely heavy nucleus and an electron $a_0 = 52\,917.7\,\mathrm{fm}$ and the ionisation energy is $13.60569\,\mathrm{eV}$? Why is such an atom suitable for measuring the size of the proton?
---
$a = 52\,917.7/185.84 \approx 284.7$ (in $\mathrm{fm}$) and $\Delta E = 0.75 \cdot 13.60569 \cdot 185.84 \approx 1896$ (in $\mathrm{eV}$); the measured value is $1898\,\mathrm{eV}$. It is an X-ray photon. On average the muon is $186$ times closer to the proton, so the probability that it is inside it is about $186^3 \approx 6 \cdot 10^6$ times greater than for an electron. The finite size of the proton therefore shifts the $\mathrm s$ states more noticeably.
:::

## Pogoste napake

- **“The electron circles the nucleus like a planet.”** In the ground state $L^2 = 0$, and the density is spherically symmetric and does not change with time. There is no orbit in any stationary state.
- **“If $l = 0$, the electron falls into the nucleus.”** No centrifugal force is needed to prevent this. A more tightly squeezed wave function would have a higher kinetic energy; the sum of the kinetic and potential energies is smallest at a size of $a$.
- **The magnitude instead of the projection.** $\sqrt{l(l + 1)}\,\hbar$ is the magnitude, $\hbar m$ the projection. The largest projection is $l\hbar$, and for $l > 0$ it is smaller than the magnitude.
- **“The most probable distance is where $\lvert\psi\rvert^2$ is greatest.”** When the question is about distance, whole shells count, so we look for the maximum of $r^2\lvert R\rvert^2$.
- **“The $2\mathrm s$ and $2\mathrm p$ orbitals have the same energy in all atoms.”** This holds for the $1/r$ potential in this approximation. In an atom with several electrons the effective potential is not like that, and the energy also depends on $l$.

## Povzetek

- **Commutators:** $[\hat L_x, \hat L_y] = \mathrm i\hbar\hat L_z$, $[\hat L^2, \hat L_z] = 0$; the magnitude and one component are definite.
- **Eigenvalues:** $\hbar^2l(l + 1)$ and $\hbar m$, $m = -l, \dots, l$. The commutators also allow half-integer $l$, motion in space only integers.
- **Spherical harmonics** $Y_{lm}$ are the common eigenfunctions, with parity $(-1)^l$.
- **The radial equation** for $u = rR$ has an effective potential with the term $\frac{\hbar^2l(l + 1)}{2\mu r^2}$.
- **The energies** follow from the condition that the series terminates:

$$E_n = -hcR_\infty\,\frac{\mu}{m_e}\,\frac{Z^2}{n^2}$$

- **Quantum numbers:** $l = 0, \dots, n - 1$; the degeneracy is $n^2$, with spin $2n^2$.
- **Radial density** $P(r) = r^2\lvert R\rvert^2$; in $1\mathrm s$ the peak is at $a/Z$ and the average at $\frac{3}{2}\,\frac{a}{Z}$.
- **Isotopes** shift the lines through the reduced mass.
- **Selection rules:** $\Delta l = \pm1$, $\Delta m = 0, \pm1$, because $x$, $y$, $z$ are made up of harmonics with $l = 1$.

## Za izpit

You must be able to explain:

- the calculation of the commutator $[\hat L_x, \hat L_y]$ and its meaning;
- the complete proof with ladder operators for the spectrum of $\hat L^2$ and $\hat L_z$, and why $l$ is an integer for motion in space;
- the separation of variables in a central potential and the radial equation for $u$;
- the derivation of the hydrogen energies: behaviour at the ends, the recurrence relation, why the series terminates;
- the degeneracy, the most probable and the average distance, the effect of $Z$ and $\mu$;
- the two selection rules and the reason for them.

### Problem 1

A tritium atom is in the ground state. The nucleus undergoes $\beta^-$ decay into $\mathrm{^3He}$, and the emitted electron leaves the atom so quickly that the wave function of the remaining electron does not change in the meantime. Neglect the recoil and the mass of the nucleus. (a) With what probability is the resulting $\mathrm{He^+}$ ion in the ground state? (b) With what probability is it in $2\mathrm s$, and with what probability in $2\mathrm p$? (c) Calculate the expectation value of the electron energy just after the decay and compare it with the ground state of $\mathrm{He^+}$.

**Rešitev:**

1. (a) The charge of the nucleus changes from $Z = 1$ to $Z = 2$. We measure length in units of $a$. Before the decay $u = 2r\,\mathrm e^{-r}$, and the ground state of the ion is $u_1 = 2 \cdot 2^{3/2}\,r\,\mathrm e^{-2r}$.
2. The angular parts are the same, so the overlap is
   $$c_1 = 4 \cdot 2^{3/2}\int_0^\infty r^2\mathrm e^{-3r}\,\mathrm dr = 4 \cdot 2^{3/2} \cdot \frac{2}{27} = \frac{16\sqrt 2}{27}$$
3. The probability is $c_1^2 = \dfrac{512}{729} \approx 0.702$.
4. (b) For the $2\mathrm s$ state of the ion $u_2 = 2r(1 - r)\,\mathrm e^{-r}$. The overlap is
   $$c_2 = 4\int_0^\infty r^2(1 - r)\,\mathrm e^{-2r}\,\mathrm dr = 4\left(\frac{2}{8} - \frac{6}{16}\right) = -\frac{1}{2}$$
   and the probability is $\frac{1}{4}$.
5. The $2\mathrm p$ state has $l = 1$, the initial one $l = 0$. The spherical harmonics are orthogonal, so the probability is zero.
6. (c) The kinetic energy remains $+13.6\,\mathrm{eV}$. The potential energy was $-27.2\,\mathrm{eV}$; with twice the charge it is $-54.4\,\mathrm{eV}$. The sum is $-40.8\,\mathrm{eV}$.
7. Answer: $70.2\,\%$ of the ions are in the ground state, $25\,\%$ in $2\mathrm s$, none in $2\mathrm p$; the remaining $4.8\,\%$ are in higher $\mathrm s$ states or ionised. The average energy is $13.6\,\mathrm{eV}$ above the ground state of $\mathrm{He^+}$ ($-54.4\,\mathrm{eV}$).

### Problem 2

A hydrogen atom is in the $2\mathrm p$ state with $m = 1$. (a) Using the ladder operators, write down the matrix of $\hat L_x$ in the basis $Y_{11}, Y_{10}, Y_{1,-1}$ and find its eigenvalues. (b) With what probabilities do we obtain the individual outcomes when measuring $L_x$? (c) Check that the inequality $\sigma_{L_x}\sigma_{L_y} \ge \frac{\hbar}{2}\lvert\langle L_z\rangle\rvert$ holds. (d) A measurement of $L_x$ gave $0$. Immediately afterwards we measure $L_z$. What do we get?

**Rešitev:**

1. (a) $\hat L_x = \frac{1}{2}(\hat L_+ + \hat L_-)$. For $l = 1$ the square root in the formula is $\sqrt 2$ for each allowed step, so
   $$\hat L_x = \frac{\hbar}{\sqrt 2}\begin{pmatrix}0 & 1 & 0\\ 1 & 0 & 1\\ 0 & 1 & 0\end{pmatrix}$$
2. The characteristic equation for $\lambda$ in units of $\hbar$ is $-\lambda^3 + \lambda = 0$, so $\lambda = 1, 0, -1$. The outcomes are the same as for $L_z$, since there is nothing special about the $z$ axis.
3. The normalised eigenvectors are $\frac{1}{2}(1, \sqrt 2, 1)$ for $+\hbar$, $\frac{1}{\sqrt 2}(1, 0, -1)$ for $0$ and $\frac{1}{2}(1, -\sqrt 2, 1)$ for $-\hbar$.
4. (b) The state is $(1, 0, 0)$. The squares of the first components are the probabilities: $\frac{1}{4}$, $\frac{1}{2}$, $\frac{1}{4}$.
5. (c) $\langle L_x\rangle = 0$ and $\langle L_x^2\rangle = \left(\frac{1}{4} + \frac{1}{4}\right)\hbar^2 = \frac{1}{2}\hbar^2$; for $L_y$ it is the same because of the symmetry about the $z$ axis. The product of the deviations is $\frac{1}{2}\hbar^2$, and so is the right-hand side of the inequality. Equality holds.
6. (d) After the measurement the state is $\frac{1}{\sqrt 2}(1, 0, -1)$. A measurement of $L_z$ gives $+\hbar$ or $-\hbar$, each with probability $\frac{1}{2}$, but never the value $0$.
7. Answer: the outcomes for $L_x$ are $\hbar, 0, -\hbar$ with probabilities $\frac{1}{4}, \frac{1}{2}, \frac{1}{4}$. The original value $L_z = \hbar$ is lost after the measurement of $L_x$.

### Problem 3

a) From $[\hat x, \hat p_x] = \mathrm i\hbar$ derive $[\hat L_x, \hat L_y]$. b) Prove that for an eigenvalue $\hbar^2\lambda$ of the operator $\hat L^2$ the number $m$ is bounded and that $\lambda = l(l + 1)$, where $l$ is the largest $m$. c) Why must the power series in the radial equation of hydrogen terminate? d) Decide, with reasons, whether this is true: “In a central potential the energy depends only on $n$.”

**Rešitev:**

1. a) Different coordinates and momenta commute. Of the four terms in $[\hat y\hat p_z - \hat z\hat p_y, \hat z\hat p_x - \hat x\hat p_z]$, $\hat y\hat p_x[\hat p_z, \hat z] = -\mathrm i\hbar\hat y\hat p_x$ and $\hat x\hat p_y[\hat z, \hat p_z] = \mathrm i\hbar\hat x\hat p_y$ remain. The sum is $\mathrm i\hbar\hat L_z$.
2. b) For normalised $Y$ the square of the norm of $\hat L_\pm Y$ is $\int Y^*\hat L_\mp\hat L_\pm Y\,\mathrm d\Omega = \hbar^2(\lambda - m^2 \mp m)$, where $\mathrm d\Omega = \sin\vartheta\,\mathrm d\vartheta\,\mathrm d\varphi$. The norm is not negative, so $m^2 + \lvert m\rvert \le \lambda$ and $m$ is bounded.
3. At the largest $m = l$ the function $\hat L_+Y$ cannot have the value $l + 1$, so it is zero. The statement follows from $\lambda - l^2 - l = 0$.
4. c) If it does not terminate, $c_{k+1}/c_k \approx 2/k$, so $w$ grows almost as fast as $\mathrm e^{2\rho}$ and $u = \rho^{l+1}\mathrm e^{-\rho}w$ grows without bound. Such a state cannot be normalised.
5. d) The statement is false for a general central potential. The effective potential contains $l$, so in general the energy also depends on it. It does not depend on $l$ for $1/r$ if we count the states with $n = N + l + 1$. In the sodium atom an outer electron in $3\mathrm s$ and an electron in $3\mathrm p$ have different energies; the transition between them is the yellow sodium light.

## Drugače: Korak za korakom s številkami

Let us build the radial function of the $3\mathrm s$ state from the recurrence relation. For $l = 0$

$$c_{k+1} = \frac{2(k + 1) - \rho_0}{(k + 1)(k + 2)}\,c_k$$

For $n = 3$ we have $\rho_0 = 6$ and $\rho = \frac{r}{3a}$. We start with $c_0 = 1$.

1. $c_1 = \dfrac{2 - 6}{1 \cdot 2} = -2$.
2. $c_2 = \dfrac{4 - 6}{2 \cdot 3} \cdot (-2) = \dfrac{2}{3}$.
3. $c_3 = \dfrac{6 - 6}{3 \cdot 4} \cdot \dfrac{2}{3} = 0$; from here on all are zero.

The polynomial is $w = 1 - 2\rho + \frac{2}{3}\rho^2$. The zeros are at $\rho = \frac{3 \pm \sqrt 3}{2}$, that is, at $r \approx 1.90\,a$ and $r \approx 7.10\,a$. Two radial nodes, as $n - l - 1 = 2$ tells us.

But what if we miss the energy by just a little? Let us take $\rho_0 = 5.9$. The coefficients are $1$; $-1.95$; $0.6175$; $0.00515$; $0.00054$; … The fourth is not zero, and infinitely many follow it. Let us compare $u = \rho\,\mathrm e^{-\rho}w$:

| $\rho$ | $u$ for $\rho_0 = 6$ | $u$ for $\rho_0 = 5.9$ |
|---|---|---|
| $2$ | $-0.090$ | $-0.102$ |
| $5$ | $0.258$ | $0.284$ |
| $10$ | $0.022$ | $0.354$ |
| $15$ | $0.0006$ | $10.8$ |

Up to $\rho = 5$ the functions are similar, then the second one runs away. This is also how a numerical search for energies works: we keep correcting the energy until the tail settles.

## Drugače: Bolj natančno

**Why $\Delta l = \pm1$.** For spherical harmonics

$$\cos\vartheta\,Y_{lm} = A_{l+1,m}Y_{l+1,m} + A_{lm}Y_{l-1,m}$$

$$A_{lm} = \sqrt{\frac{l^2 - m^2}{4l^2 - 1}}$$

For $l = 0$ there is no second term. Check: $\cos\vartheta\,Y_{00} = \frac{1}{\sqrt{4\pi}}\cos\vartheta = \frac{1}{\sqrt 3}Y_{10}$ and $A_{10} = \frac{1}{\sqrt 3}$. For $z = r\cos\vartheta$ the integral with $Y_{l'm'}^*$ is therefore non-zero only for $l' = l \pm 1$ and $m' = m$. That $\Delta l$ cannot be even already follows from parity: $\vec r$ changes sign on inversion, so the two states must have opposite parity.

**Where the degeneracy in $l$ comes from.** In the Kepler problem a vector pointing towards the pericentre is conserved, which is why the orbit does not precess. In hydrogen the corresponding operator commutes with $\hat H$ and connects states with different $l$ at the same $n$. A small correction to the potential breaks this symmetry, while the spherical symmetry remains.

**What this model does not contain.** The relativistic correction to the kinetic energy and the coupling of the spin to the orbital angular momentum split the levels into the **fine structure**, in hydrogen at $n = 2$ by a few times $10^{-5}\,\mathrm{eV}$. The coupling to the spin of the proton gives the even smaller **hyperfine structure**. This is why the calculated $\lambda_{\mathrm H}$ from Example 3 differs from the measured one by about $0.01\,\mathrm{nm}$, whereas the separation between $\mathrm H$ and $\mathrm D$ is almost exact: the correction is almost the same for both isotopes.

**The condition $u(0) = 0$.** For $l = 0$ the equation for $r > 0$ would also be solved by a function with $u(0) \neq 0$, which can even be normalised. Then $\psi \propto 1/r$, and its Laplacian contains an additional point term at the origin that nothing in the Schrödinger equation balances. It is therefore not a solution in the whole of space.

## Drugače: Uporaba v stroki

**Astronomy.** The $3 \to 2$ transition gives the red light of nebulae in which stars ionise hydrogen. From the shift of the line, the velocity of the gas along the line of sight is determined. The amount of deuterium is measured mainly with ultraviolet lines, which $\mathrm H$ and $\mathrm D$ in cold gas absorb from the $n = 1$ state.

**Isotope analysis.** In fusion devices the composition of the plasma is estimated from the intensities of the $\mathrm H$, $\mathrm D$ and $\mathrm T$ lines around $656\,\mathrm{nm}$. This requires a spectrometer with the resolving power from Example 3 or better.

**Computational chemistry.** The angular parts of the basis functions with which programs calculate molecules are usually real combinations of spherical harmonics. The radial part is most often built from Gaussian functions, because integrals between different nuclei are much easier with them.

**Semiconductors.** An electron and a hole can bind into an **exciton**, which in a simple model has $1/n^2$ levels. In many semiconductors the effective masses are small and the crystal screens the attraction, so the radius is often several nanometres instead of $0.05\,\mathrm{nm}$, and the binding energy only a few to a few tens of millielectronvolts.

## Preveri se

? Which statement about the hydrogen atom in the approximation of this lesson is correct?
- In the ground state the magnitude of the angular momentum due to motion around the nucleus is $\hbar$.
~ This is Bohr's assumption. The calculation gives l = 0, that is, zero.
- For $n = 3$, $l$ can take the values $1$, $2$ and $3$.
~ The smallest l is 0 and the largest n − 1, so 0, 1 and 2.
+ For $n = 3$ the atom, without taking spin into account, has nine linearly independent states with the same energy.
- A state with $l = 2$ and $m = 2$ has all three components of angular momentum exactly determined.
~ The magnitude and the z component are determined. The other two are not, because the components do not commute.
> $1 + 3 + 5 = 9 = 3^2$.

? The graph shows the radial probability density of the electron in a hydrogen atom in a state with $l = 1$. What energy is needed to ionise the atom from this state, in electronvolts? For the ground state it is $13.60\,\mathrm{eV}$.
:::risba graf
opis: Radial probability density as a function of distance. The curve has a smaller peak at 3, a zero at 6 and a larger peak at 12, and then falls.
x: 0 .. 26 | 2 | r/a
y: 0 .. 0,12 | 0,02 | P(r) · a
f: 0,014632*x^4*(1-x/6)^2*exp(-2*x/3) | modra debelo
:::
= 1.51 | 0.02
~ 3.40 | From one node you concluded that n = 2. For l = 1 we have n = 1 + 1 + 1 = 3.
~ 4.53 | You divided by n; the energy falls with the square of the principal quantum number.
~ 0.85 | You took n = 4. The zero at r = 0 is not a radial node.
> One node means $n - l - 1 = 1$, so $n = 3$ and $13.60/9 \approx 1.51\,\mathrm{eV}$.

? A student is looking for the most probable distance of the electron from the nucleus in the ground state of hydrogen: “(1) The wave function is proportional to $\mathrm e^{-r/a}$. (2) The probability density for the distance is therefore proportional to $\mathrm e^{-2r/a}$. (3) This function is decreasing, so it is greatest at the smallest $r$. (4) The most probable distance is $0$.” Where is the mistake?
- In step (1): in the ground state the exponent is $-r/(2a)$.
~ That is the exponent of a state with n = 2.
+ In step (2): the factor $r^2$ due to the volume of the spherical shell is missing.
- In step (3): the function $\mathrm e^{-2r/a}$ has a peak at $r = a$.
~ The exponential function on its own has no peak; the peak arises only with r².
- There is no mistake; the electron is most probably in the nucleus.
~ What is greatest at the nucleus is the density per unit volume, not the probability for the distance.
> The correct expression is $P(r) \propto r^2\mathrm e^{-2r/a}$, with a peak at $r = a$.

? Put the transitions in order from the shortest to the longest wavelength of the emitted light.
1. $\mathrm{He^+}$, $2 \to 1$
2. $\mathrm H$, $2 \to 1$
3. $\mathrm{He^+}$, $3 \to 2$
4. $\mathrm H$, $3 \to 2$
5. $\mathrm H$, $4 \to 3$
> The energies in units of $13.6\,\mathrm{eV}$ are $3$; $0.75$; $0.556$; $0.139$ and $0.049$. The charge $Z = 2$ increases the energy by a factor of four.

? Between a star and a telescope there is a cold cloud of atomic hydrogen. Its absorption spectrum has strong lines in the ultraviolet, but almost no line at $656\,\mathrm{nm}$. Why?
- Because the $2 \to 3$ transition is forbidden by the selection rules.
~ It is allowed, for example from 2p to 3d. In the hot atmospheres of stars we see it in absorption.
- Because a photon at $656\,\mathrm{nm}$ has too little energy to be absorbed by any hydrogen atom.
~ An atom in the n = 2 state absorbs it. The question is how many such atoms there are.
+ Because in a cold cloud almost all the atoms are in $n = 1$, from which absorption requires an ultraviolet photon.
- Because the cloud immediately re-emits the light at $656\,\mathrm{nm}$ in the same direction.
~ Without absorption there is nothing to emit, and the radiation would go in all directions.
> The $n = 2$ level is $10.2\,\mathrm{eV}$ above the ground level, which is almost unreachable at a low temperature.

:::simboli
\vec L | angular momentum vector | \vec L = \vec r \times \vec p | J\,s
\hat L_x, \hat L_y, \hat L_z | operators of the angular momentum components | \hat L_z = \hat x\hat p_y - \hat y\hat p_x | J\,s
\hat L | angular momentum operator | \hat L^2 = \hat L_x^2 + \hat L_y^2 + \hat L_z^2 | J\,s
\hat L_\pm, \hat L_\mp, \hat L_+, \hat L_- | raising and lowering operators | \hat L_\pm = \hat L_x \pm \mathrm i\hat L_y | J\,s
L_x, L_y, L_z | components of the angular momentum | | J\,s
\hat x, \hat y, \hat z | operators of the coordinates | | m
\hat p_x, \hat p_y, \hat p_z | operators of the momentum components | \hat p_x = -\mathrm i\hbar\frac{\partial}{\partial x} | kg\,m/s
\hat H | Hamiltonian | | J
Y_{lm} | spherical harmonic | | –
Y_{l,m\pm1}, Y_{l+1,m}, Y_{l-1,m}, Y_{l'm'} | neighbouring spherical harmonics | | –
Y_{1,-1}, Y_{11}, Y_{1m} | spherical harmonics with $l = 1$ | | –
Y_x | angular part of the $p_x$ orbital | | –
Y | angular part of the wave function | | –
l | orbital quantum number | | –
m | magnetic quantum number | | –
n | principal quantum number | n = N + l + 1 | –
n_1, n_2 | principal quantum numbers of the lower and the upper level | | –
k | index of a term of the series | | –
\vartheta | angle from the z axis | | –
\varphi | angle around the z axis | | –
\beta | angle from the x axis | | –
\delta_{ll'}, \delta_{mm'} | 1 for equal indices, otherwise 0 | | –
r | distance between the particles | | m
\psi | wave function | \psi = R\,Y_{lm} | m^{-3/2}
R | radial part of the wave function | | m^{-3/2}
u | auxiliary radial function | u = r\,R | m^{-1/2}
V | potential energy | V = -\frac{Ze_0^2}{4\pi\varepsilon_0r} | J
V_{\mathrm{eff}} | effective potential | V_{\mathrm{eff}} = V + \frac{\hbar^2l(l + 1)}{2\mu r^2} | J
E | energy | | J
E_n | energy of the nth level | E_n = -hcR_\infty\frac{\mu}{m_e}\frac{Z^2}{n^2} | J
E_{\mathrm i} | ionisation energy | | eV
\Delta E | photon energy | | eV
\mu | reduced mass | \mu = \frac{m_eM}{m_e + M} | kg
m_e | mass of the electron | | kg
M | mass of the nucleus | | kg
Z | atomic number of the nucleus | | –
a | length unit in which we measure the atom | a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2} | m
a_0 | Bohr radius | a_0 = \frac{4\pi\varepsilon_0\hbar^2}{m_ee_0^2} | m
e_0 | elementary charge | | C
\varepsilon_0 | vacuum permittivity | | A\,s\,V^{-1}\,m^{-1}
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
h | Planck constant | | J\,s
c | speed of light | | m/s
R_\infty | Rydberg constant | | m^{-1}
\lambda | wavelength | | m | in the ladder proof: eigenvalue without a unit
\kappa | decay constant | \kappa = \frac{\sqrt{-2\mu E}}{\hbar} | m^{-1}
\rho | dimensionless distance | \rho = \kappa r | –
\rho_0 | energy parameter | \rho_0 = \frac{2Z}{\kappa a} | –
w | polynomial part of the radial function | w = \sum_kc_k\rho^k | –
c_k, c_{k+1} | coefficients of the series | | –
c_m | coefficient in the expansion in harmonics | | –
c_1, c_2 | overlaps with the states of the ion | | –
s | distance in units of a | s = \frac{Zr}{a} | –
P | probability or radial probability density | P(r) = r^2\lvert R\rvert^2 | | the density has the unit $\mathrm{m^{-1}}$
A_{lm}, A_{l+1,m} | coefficients in multiplication by the cosine | A_{lm} = \sqrt{\frac{l^2 - m^2}{4l^2 - 1}} | –
\sigma_{L_x}, \sigma_{L_y} | standard deviations of the components | | J\,s
i | imaginary unit | | –
e | base of natural logarithms | | –
d | symbol for differentiation or integration | |
:::

<<RACUN
odvod: -(2*x^2+2*x+1)*exp(-2*x) | x | 4*x^2*exp(-2*x)
odvod: (1-2*x)*exp(-2*x)/exp(-x) | x | (2*x-3)*exp(-x)
vrednost: 1-5*exp(-2) | 0.3233
vrednost: 1.5*52.9177 | 79.4
vrednost: 52.9177/2 | 26.46
vrednost: 1-(sqrt(2)/2)^3 | 0.6464
vrednost: 1-sqrt(2)/2 | 0.2929
vrednost: 1836.15267/1837.15267 | 0.9994557
vrednost: 3670.48297/3671.48297 | 0.9997276
vrednost: 13.605693*0.9994557 | 13.59829
vrednost: 13.605693*0.9997276 | 13.60199
vrednost: 36/(5*1.0973732)*100 | 656.112
vrednost: 656.1123/0.9994557 | 656.470
vrednost: 656.1123/0.9997276 | 656.291
vrednost: 1/(4*1.0973732*0.99986293*(1/16-1/36))*100 | 656.202
vrednost: 656.4696-656.2910 | 0.1786
vrednost: 656.2/(656.2910-656.2022) | 7390
vrednost: 206.76828*1836.15267/(206.76828+1836.15267) | 185.84
vrednost: 52917.72/185.8408 | 284.7
vrednost: 0.75*13.605693*185.8408 | 1896
vrednost: 185.84^3/10^6 | 6.42
vrednost: (16*sqrt(2)/27)^2 | 0.7023
enako: 4*(2/8-6/16) | -1/2
vrednost: 1-512/729-1/4 | 0.0477
vrednost: 13.6-54.4 | -40.8
enako: 4*6/16 | 3/2
vrednost: 3*(3+sqrt(3))/2 | 7.098
vrednost: 3*(3-sqrt(3))/2 | 1.902
vrednost: (4-5.9)/6*(2-5.9)/2 | 0.6175
vrednost: (6-5.9)/12*0.6175 | 0.005146
vrednost: 2*exp(-2)*(1-4+8/3) | -0.0902
vrednost: 5*exp(-5)*(1-10+50/3) | 0.2583
vrednost: 13.6/9 | 1.511
vrednost: 64/(729*6) | 0.014632
enako: 4*(1/4-1/9) | 5/9
odvod: x^2*exp(-x) | x | (2*x-x^2)*exp(-x)
>>
