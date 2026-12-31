---
izvirnik: 191f6b2ea402
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In February 1922, in Frankfurt, Otto Stern and Walther Gerlach were testing a bold prediction of Bohr's theory: that the angular momentum of an atom cannot point just anywhere in space. They sent a beam of silver atoms between the poles of a magnet with a strongly non-uniform field. Each atom is a small magnet, so such a field deflects it. Classically we would expect a smeared-out patch, because the magnets are oriented at random. On the glass they saw *two* separate traces.

They took the result as a confirmation of Bohr. In fact it does not agree with the angular momentum from the previous lesson: that one has $2l + 1$ projections, which is always an *odd* number. Two traces cannot be obtained from it. Only in 1925 did Uhlenbeck and Goudsmit assign the electron an angular momentum of its own, **spin**.

Today every magnetic resonance scan uses the same phenomenon. It is also used to search for groundwater, with the Earth itself serving as the magnet.

## Razlaga

### Two traces and what is in them

In a field that varies mainly in the $z$ direction, an atom with magnetic moment $\vec\mu$ experiences the force $F_z = \mu_z\,\frac{\partial B_z}{\partial z}$. The deflection therefore measures the projection $\mu_z$. Which outcome lands at the top depends on the sign of the gradient. Silver is a good choice: the atom is electrically neutral, the angular momentum due to the motion of the electrons around the nucleus is zero in the ground state, and what remains is the magnetic moment of one unpaired electron.

:::risba skica
opis: Diagram of the experiment. A horizontal beam of atoms comes from the oven on the left, passes between the poles of the magnet and splits into two equally strong beams. The upper one hits the screen higher up, the lower one lower down. There are no hits in the middle of the screen.
območje: 0; 0 .. 12; 6
enota: 24
pravokotnik: 0,3; 2,4 .. 1,7; 3,6 | siva
napis: 1; 1,9 | oven | sredina
pravokotnik: 3,6; 3,9 .. 7; 4,9 | modra ozadje
pravokotnik: 3,6; 1,1 .. 7; 2,1 | oranžna ozadje
napis: 5,3; 5,4 | magnet | sredina
črta: 1,7; 3 -> 4; 3 | debelo
črta: 4; 3 -> 7; 3,3 -> 10,4; 4,3 | modra debelo
črta: 4; 3 -> 7; 2,7 -> 10,4; 1,7 | oranžna debelo
črta: 10,4; 0,8 -> 10,4; 5,2 | siva debelo
napis: 11,2; 4,3 | +ħ/2 | sredina
napis: 11,2; 1,7 | −ħ/2 | sredina
napis: 10,4; 5,6 | screen | sredina
podnapis: The Stern–Gerlach experiment
:::

We can send the upper beam through another such magnet, rotated to a different direction. Before you read on, use the sketch to predict what the sequence $z$, $x$, $z$ shows. Then turn the last one to the direction $-z$ and predict what the magnet in between changes. Finally, build your own chain.

:::skica veriga-analizatorjev/veriga
opis: Interactive sketch. Atoms selected in the +z direction pass one by one through a chain of analysers that let through only the plus outcome along their own axis. Before each experiment the student predicts the outcome. In the sequence z, x, z the last analyser gives plus for about half of the atoms that reach it. No atom passes through a single analyser in the −z direction; with an x analyser in between, about a quarter do. Six analysers in steps of 30 degrees let through about 66 per cent, eighteen in steps of 10 degrees about 87. The calculated fraction is shown next to the measured one. The student can insert, remove and rotate analysers.
:::

Let us call a device that splits the beam along the $z$ direction a $z$ **analyser**. A sequence of analysers tells us even more. From the first one we take only the upper beam and send it into the next:

| sequence | fraction in the upper beam at the last one |
|---|---|
| $z$, then $z$ | $100\,\%$ |
| $z$, then $x$ | $50\,\%$ |
| $z$, then $x$, then $z$ | $50\,\%$ |

The first row shows that the outcome is repeatable. The third is surprising: the atoms had already been selected with respect to $z$, but after the $x$ measurement nothing is left of that selection. The projections onto $z$ and $x$ are not simultaneously determined.

### A space with two dimensions

The projection of the spin onto a given axis has two possible outcomes, $+\frac{\hbar}{2}$ and $-\frac{\hbar}{2}$. The state is therefore described by two complex numbers.

**Definition.** The spin state of a particle with spin $\frac{1}{2}$ is a **spinor**

$$\chi = \begin{pmatrix}a\\ b\end{pmatrix} = a\,\chi_\uparrow + b\,\chi_\downarrow$$

$$\lvert a\rvert^2 + \lvert b\rvert^2 = 1$$

In a measurement of $S_z$, $\lvert a\rvert^2$ is the probability of $+\frac{\hbar}{2}$ and $\lvert b\rvert^2$ that of $-\frac{\hbar}{2}$. Instead of the integral $\int\varphi^*\psi\,\mathrm dx$ we have the sum $\varphi^\dagger\chi$, where $\varphi^\dagger$ denotes the row with the conjugated components. The expectation value is $\langle A\rangle = \chi^\dagger\hat A\chi$. An overall phase factor changes nothing measurable on the particle by itself.

If we also include the motion, an electron has two wave functions, $\psi_\uparrow(\vec r)$ and $\psi_\downarrow(\vec r)$. Here we are interested only in the spin.

### The Pauli matrices

For spin we require the same commutators as for any angular momentum: $[\hat S_x, \hat S_y] = \mathrm i\hbar\hat S_z$ and cyclic permutations. The ladder theorem from the previous lesson used only these commutators, and it also allowed half-integers. Two projections mean $2s + 1 = 2$, so $s = \frac{1}{2}$. The magnitude is

$$\hat S^2 = \hbar^2s(s + 1) = \frac{3}{4}\hbar^2$$

The matrix $\hat S_z$ is diagonal with $\pm\frac{\hbar}{2}$. The ladder operators give $\hat S_+\chi_\downarrow = \hbar\chi_\uparrow$, $\hat S_-\chi_\uparrow = \hbar\chi_\downarrow$, and zero in the other two cases. From $\hat S_x = \frac{1}{2}(\hat S_+ + \hat S_-)$ and $\hat S_y = \frac{1}{2\mathrm i}(\hat S_+ - \hat S_-)$ it follows that $\hat S_j = \frac{\hbar}{2}\sigma_j$ with the **Pauli matrices**

$$\sigma_x = \begin{pmatrix}0 & 1\\ 1 & 0\end{pmatrix}$$

$$\sigma_y = \begin{pmatrix}0 & -\mathrm i\\ \mathrm i & 0\end{pmatrix}$$

$$\sigma_z = \begin{pmatrix}1 & 0\\ 0 & -1\end{pmatrix}$$

By multiplying them you can check their properties:

- they are Hermitian, the sum of the diagonal elements (the **trace**) is zero, and the eigenvalues are $\pm1$;
- $\sigma_x^2 = \sigma_y^2 = \sigma_z^2 = 1$ (the identity matrix);
- $\sigma_x\sigma_y = \mathrm i\sigma_z = -\sigma_y\sigma_x$ and cyclic permutations: two different matrices change sign when their order is swapped; we say that they **anticommute**.

**Spin is not the rotation of a little ball.** Motion in space cannot give half-integer projections, because there the wave function must be the same after a full turn. The numbers do not fit either: to have angular momentum $\frac{\hbar}{2}$, a uniform sphere with the mass of the electron and radius $2.8\,\mathrm{fm}$ would need an equatorial speed of about $170$ times the speed of light. Spin is nevertheless a genuine angular momentum. If we flip the spins in a freely suspended iron rod, the rod starts to rotate, because the *total* angular momentum is conserved.

### Measurement along an arbitrary axis

Let the axis be given by the unit vector $\vec n$ with the angles $\vartheta$ (from the $z$ axis) and $\varphi$ (around it). The projection of the spin onto it corresponds to $\frac{\hbar}{2}\sigma_n$, where

$$\sigma_n = n_x\sigma_x + n_y\sigma_y + n_z\sigma_z = \begin{pmatrix}\cos\vartheta & \mathrm e^{-\mathrm i\varphi}\sin\vartheta\\ \mathrm e^{\mathrm i\varphi}\sin\vartheta & -\cos\vartheta\end{pmatrix}$$

**Theorem.** The eigenvalues of $\sigma_n$ are $\pm1$ for every axis. The spinor belonging to the value $+1$ is

$$\chi_{\vec n} = \begin{pmatrix}\cos\frac{\vartheta}{2}\\ \mathrm e^{\mathrm i\varphi}\sin\frac{\vartheta}{2}\end{pmatrix}$$

and in this state $\langle\vec S\rangle = \frac{\hbar}{2}\vec n$.

**Proof.** In $\sigma_n^2$ the mixed terms cancel because the matrices anticommute, leaving $n_x^2 + n_y^2 + n_z^2 = 1$. The eigenvalues can therefore only be $\pm1$, and since their sum (the sum of the diagonal) is zero, both occur. The upper component of $\sigma_n\chi_{\vec n}$ is $\cos\vartheta\cos\frac{\vartheta}{2} + \sin\vartheta\sin\frac{\vartheta}{2} = \cos\frac{\vartheta}{2}$, and the lower one is similar. For the averages we calculate $\langle\sigma_z\rangle = \cos^2\frac{\vartheta}{2} - \sin^2\frac{\vartheta}{2} = \cos\vartheta$ and $\langle\sigma_x\rangle + \mathrm i\langle\sigma_y\rangle = 2a^*b = \mathrm e^{\mathrm i\varphi}\sin\vartheta$. $\blacksquare$

Up to an overall phase, every spinor can be written in this form. So for *every* spin $\frac{1}{2}$ state that is described by a single spinor, there is a direction in which the outcome is certain to be $+\frac{\hbar}{2}$. If the particle is prepared in the $z$ direction and we measure at an angle $\vartheta$, then

$$P_+ = \cos^2\frac{\vartheta}{2}$$

$$P_- = \sin^2\frac{\vartheta}{2}$$

:::risba graf
opis: Probability of the plus outcome as a function of the angle between the direction of preparation and the direction of measurement. The curve falls from 1 at 0 degrees through 0.5 at 90 to 0 at 180 degrees. The selected angle is {t}, the probability is {(1+cos(t*pi/180))/2:.3}.
x: 0 .. 180 | 30 | angle (°)
y: 0 .. 1,1 | 0,25 | probability
drsnik: t | 0 .. 180 | 5 | 60 | angle between the axes in degrees
f: (cos(x*pi/360))^2 | modra debelo
točka: t; (cos(t*pi/360))^2 | | desno | oranžna
podnapis: At an angle of {t}° the probability is {(1+cos(t*pi/180))/2:.3}
:::

:::premisli
A spin $\frac{1}{2}$ is prepared in the $+z$ direction. When its projection is measured onto an axis at an angle of $60^\circ$ to $z$, the average of the outcomes is $\frac{\hbar}{2}\cos60^\circ = \frac{\hbar}{4}$. What does a single measurement show, and with what probability?
---
A single measurement gives $+\frac{\hbar}{2}$ or $-\frac{\hbar}{2}$, never $\frac{\hbar}{4}$. The probabilities are $\cos^230^\circ = \frac{3}{4}$ and $\frac{1}{4}$. The average is $\frac{3}{4}\cdot\frac{\hbar}{2} - \frac{1}{4}\cdot\frac{\hbar}{2} = \frac{\hbar}{4}$, exactly the same as the classical projection. So it is the average that agrees with a classical magnet, not the individual outcome.
:::

### A rotation through a full turn

A rotation of the state through an angle $\alpha$ about the axis $\vec n$ is described by the matrix $\mathrm e^{-\mathrm i\alpha\sigma_n/2}$. Since $\sigma_n^2 = 1$, the exponential series splits into even and odd terms:

$$U = \cos\frac{\alpha}{2} - \mathrm i\,\sigma_n\sin\frac{\alpha}{2}$$

The vector $\langle\vec S\rangle$ rotates through $\alpha$, but the spinor contains *half* the angle. At $\alpha = 360^\circ$ we have $U = -1$: all averages are as they were at the start, but the spinor has the opposite sign. It is back to the original only after $720^\circ$.

On a single particle the sign is an unmeasurable overall phase. But if we rotate only one of two partial waves and recombine them, the interference is reversed. In 1975 this was measured with neutrons in an interferometer by two groups, those of Rauch and Werner.

### Magnetic moment and precession

Spin has a magnetic moment proportional to it: $\vec\mu = \gamma\vec S$. The factor $\gamma$ is the **gyromagnetic ratio**. For the electron we write it as

$$\gamma_e = -g_e\,\frac{e_0}{2m_e}$$

with the **g-factor** $g_e = 2.00232$. For orbital motion the corresponding factor is $1$; for the same angular momentum, spin is therefore about twice as strong a magnet. The projection of the electron's moment is almost exactly one **Bohr magneton** $\mu_B = \frac{e_0\hbar}{2m_e} = 9.27401 \cdot 10^{-24}\,\mathrm{J/T}$. For protons in water $\frac{\gamma}{2\pi} = 42.5764\,\mathrm{MHz/T}$.

In a field $B$ along the $z$ axis

$$\hat H = -\gamma B\hat S_z = -\frac{\hbar\omega_0}{2}\sigma_z$$

$$\omega_0 = \gamma B$$

The eigenstates are $\chi_\uparrow$ and $\chi_\downarrow$ with energies $\mp\frac{1}{2}\hbar\omega_0$. Other states change with time: each component acquires its own phase,

$$\chi(t) = \begin{pmatrix}a\,\mathrm e^{\mathrm i\omega_0t/2}\\ b\,\mathrm e^{-\mathrm i\omega_0t/2}\end{pmatrix}$$

The probabilities for $S_z$ do not change, but the product $a^*b$ acquires the factor $\mathrm e^{-\mathrm i\omega_0t}$. The vector $\langle\vec S\rangle$ therefore circles around the field at a constant angle $\vartheta$ with angular frequency $\lvert\omega_0\rvert$. This is **Larmor precession**. For positive $\gamma$ it circles in the negative sense with respect to the field, for the electron in the positive sense. The frequency does not depend on the angle.

### Resonance

A spin that is in the state $\chi_\uparrow$ at $t = 0$ stays there in a constant field. We flip it with a weak field $B_1$, perpendicular to $B$, which rotates in the direction of the precession with angular frequency $\omega$. Let $\omega_1 = \gamma B_1$ and $\gamma > 0$.

**Derivation.** In a frame that rotates together with the field $B_1$, this field is at rest. In this frame the precession about $z$ has angular frequency $\omega_0 - \omega$ instead of $\omega_0$, so the Hamiltonian is

$$\hat H' = -\frac{\hbar}{2}\left[(\omega_0 - \omega)\sigma_z + \omega_1\sigma_x\right] = -\frac{\hbar\Omega}{2}\sigma_n$$

$$\Omega = \sqrt{(\omega_0 - \omega)^2 + \omega_1^2}$$

This is precession about a tilted axis with $n_x = \omega_1/\Omega$. From the rotation formula we read off the lower component, $\mathrm i\,n_x\sin\frac{\Omega t}{2}$, and obtain the **Rabi formula** for the probability of a flip:

$$P_\downarrow = \frac{\omega_1^2}{\Omega^2}\,\sin^2\frac{\Omega t}{2}$$

$\blacksquare$

At **resonance** $\omega = \omega_0$ the spin flips completely, however weak $B_1$ may be; it only needs enough time. This holds as long as we neglect the return to equilibrium (relaxation). A pulse with $\omega_1t = \pi$ is called a **$\pi$ pulse**, and a pulse with $\omega_1t = \frac{\pi}{2}$ a **$\frac{\pi}{2}$ pulse**; the latter rotates the spin into the $xy$ plane.

:::risba graf
opis: Probability of a flip as a function of the frequency offset, measured in units of omega 1, for a duration of {t} pi pulses. At the initial value 1 there is a peak of height 1 in the middle, the first zeros are at an offset of about 1.73 on each side, and the side peaks are low.
x: -6 .. 6 | 1 | (ω − ω₀)/ω₁
y: 0 .. 1,1 | 0,25 | probability of a flip
drsnik: t | 0,2 .. 3 | 0,2 | 1 | duration in units of the π pulse
f: (sin(pi*t*sqrt(1+x^2)/2))^2/(1+x^2) | modra debelo
podnapis: Duration: {t} π pulses
:::

Try out what happens in the middle and what happens at the sides when you double the duration. At twice the duration, the spin at resonance is back in its initial state.

After a $\frac{\pi}{2}$ pulse the average moment rotates in the $xy$ plane and induces a voltage with frequency $\omega_0$ in a coil next to the sample. This is the signal of **nuclear magnetic resonance** (NMR). With unpaired electrons we speak of **electron paramagnetic resonance** (EPR). The electrons in a molecule slightly shield the field at the nucleus, so identical nuclei in different positions have slightly different frequencies.

### Two spins

We describe two spins $\frac{1}{2}$ together in a space with four dimensions; the basis states are $\uparrow\uparrow$, $\uparrow\downarrow$, $\downarrow\uparrow$, $\downarrow\downarrow$, where the first arrow belongs to the first particle. The total spin is $\hat{\vec S} = \hat{\vec S}_1 + \hat{\vec S}_2$. Operators of different particles commute, so the sum obeys the same commutators and has the same ladder.

**Theorem.** The total spin of two spins $\frac{1}{2}$ is $S = 1$ (the **triplet**, three states) or $S = 0$ (the **singlet**, one state).

**Proof.** The state $\uparrow\uparrow$ has $M = 1$, the largest possible value, so it is the top of a ladder with $S = 1$. We act on it with $\hat S_- = \hat S_{1-} + \hat S_{2-}$; this gives $\hbar(\downarrow\uparrow + \uparrow\downarrow)$, and after normalisation

$$\chi_{1{,}0} = \frac{1}{\sqrt 2}(\uparrow\downarrow + \downarrow\uparrow)$$

The next step gives $\downarrow\downarrow$. One state remains, orthogonal to all three:

$$\chi_{0{,}0} = \frac{1}{\sqrt 2}(\uparrow\downarrow - \downarrow\uparrow)$$

It has $M = 0$, and $\hat S_+$ and $\hat S_-$ map it to zero, so $S = 0$. $\blacksquare$

| state | $S, M$ | under exchange |
|---|---|---|
| $\uparrow\uparrow$ | $1, 1$ | the same |
| $\chi_{1{,}0}$ | $1, 0$ | the same |
| $\downarrow\downarrow$ | $1, -1$ | the same |
| $\chi_{0{,}0}$ | $0, 0$ | opposite sign |

The states with $M = 0$ differ only in a sign, yet they are different: in the singlet the two outcomes are opposite *along any common axis*, whereas in $\chi_{1{,}0}$ they are always equal for the $x$ axis.

The energy of two spins is often proportional to the dot product $\hat{\vec S}_1\cdot\hat{\vec S}_2$. From $\hat S^2 = \hat S_1^2 + \hat S_2^2 + 2\hat{\vec S}_1\cdot\hat{\vec S}_2$ we obtain

$$\hat{\vec S}_1\cdot\hat{\vec S}_2 = \frac{\hbar^2}{2}\left[S(S + 1) - \frac{3}{2}\right]$$

that is, $+\frac{\hbar^2}{4}$ in the triplet and $-\frac{3\hbar^2}{4}$ in the singlet.

**General rule.** Angular momenta $j_1$ and $j_2$ combine to give $J = \lvert j_1 - j_2\rvert, \dots, j_1 + j_2$ in steps of $1$, each value occurring once. The number of states agrees: $\sum_J(2J + 1) = (2j_1 + 1)(2j_2 + 1)$. An electron with $l = 1$ and spin $\frac{1}{2}$ thus has $J = \frac{3}{2}$ or $J = \frac{1}{2}$, altogether $4 + 2 = 6$ states.

:::premisli
Two spins $\frac{1}{2}$ are in the state $\frac{1}{\sqrt 2}(\uparrow\downarrow + \downarrow\uparrow)$; the arrows show the projections of the first and the second onto the $z$ axis. Since in every measurement along $z$ one spin is up and the other down, it seems that the total spin is zero. Why is it not?
---
Only the projection onto the $z$ axis is zero. The total spin is $S = 1$ with magnitude $\sqrt 2\,\hbar$, just as for an angular momentum with $l = 1$ and $m = 0$. If we measure both spins along $x$, they are always equal: in this basis the state is, up to a phase, $\frac{1}{\sqrt 2}(\rightarrow\rightarrow - \leftarrow\leftarrow)$. In the singlet they would be opposite along $x$ as well.
:::

### Identical particles

We cannot label electrons and follow them. Exchanging two of them must therefore not change anything measurable: the wave function is multiplied by a phase factor. Exchanging twice restores the initial function, so the factor can only be $+1$ or $-1$.

**The Pauli principle.** The total wave function of identical particles with half-integer spin (**fermions**: electrons, protons, neutrons) changes sign when any two of them are exchanged. For particles with integer spin (**bosons**) it stays the same.

In non-relativistic quantum mechanics this is a postulate confirmed by experiments. A consequence: if two independent electrons were in the same state, including both position and spin, the antisymmetric function $\psi_a(1)\psi_b(2) - \psi_b(1)\psi_a(2)$ would be zero. One spatial state therefore accepts at most two electrons, and those in a singlet.

For two electrons, a function with definite total spin factorises into a spatial part and a spin part:

- the *singlet* (antisymmetric spin) requires a symmetric spatial part;
- the *triplet* (symmetric spin) requires an antisymmetric spatial part, which is zero at $\vec r_1 = \vec r_2$.

When the spatial functions overlap, the two electrons in the triplet are therefore as a rule further apart than in the singlet built from the same two functions. For a well of width $L$ and the states $n = 1$, $n = 2$ the calculation gives $\sqrt{\langle(x_1 - x_2)^2\rangle} \approx 0.41L$ in the triplet and $0.20L$ in the singlet. The difference does not come from a force between the spins but from symmetry. Because the electrons repel each other electrically, the two states have different energies. We call this **exchange coupling**.

## Rešeni primeri

In the examples $h = 6.62607 \cdot 10^{-34}\,\mathrm{J\,s}$, $k_B = 1.38065 \cdot 10^{-23}\,\mathrm{J/K}$, $c = 2.99792 \cdot 10^8\,\mathrm{m/s}$; for protons in water $\frac{\gamma}{2\pi} = 42.5764\,\mathrm{MHz/T}$.

### Example 1 (easier): where the spinor points

A spin is in the state $\chi = \frac{1}{5}\begin{pmatrix}3\\ 4\mathrm i\end{pmatrix}$. What are the probabilities of $+\frac{\hbar}{2}$ when measuring along the $z$, $x$ and $y$ axes? In which direction does $\langle\vec S\rangle$ point?

**Podatki:** $a = 0.6$, $b = 0.8\mathrm i$
**Iščemo:** $P_+$ for the three axes, the direction $\vec n$

:::formula
$\langle\sigma_x\rangle = 2\,\mathrm{Re}(a^*b)$, $\quad \langle\sigma_y\rangle = 2\,\mathrm{Im}(a^*b)$, $\quad \langle\sigma_z\rangle = \lvert a\rvert^2 - \lvert b\rvert^2$, $\quad P_+ = \dfrac{1 + \langle\sigma\rangle}{2}$
:::

**Rešitev:**

1. The sum of the squares is $0.36 + 0.64 = 1$, so the state is normalised.
2. For the $z$ axis $P_+ = 0.36$, because this is simply $\lvert a\rvert^2$.
3. $a^*b = 0.48\mathrm i$, so $\langle\sigma_x\rangle = 0$ and $\langle\sigma_y\rangle = 0.96$. The outcomes are $\pm1$, so from the average we obtain the probabilities $P_+ = 0.50$ for $x$ and $P_+ = 0.98$ for $y$.
4. The direction is $\vec n = (0, 0.96, -0.28)$. Its length is $\sqrt{0.96^2 + 0.28^2} = 1$, as it must be.
5. Answer: the probabilities are $36\,\%$ for $z$, $50\,\%$ for $x$ and $98\,\%$ for $y$. The spin points almost along the $y$ axis, $106^\circ$ from the $z$ axis.

### Example 2: protons underground and in an MRI scanner

When searching for groundwater, a loop is laid on the ground and a current in it excites the protons in the water, while the Earth provides the field $B$. (a) At a given place the field is $48.0\,\mathrm{\mu T}$ (a chosen value). At what frequency must the current oscillate? (b) What is the frequency in an MRI scanner with $1.50\,\mathrm T$? (c) In the scanner at $37\,\mathrm{^\circ C}$, how many more protons are in the lower state than in the upper one? Express this as a fraction of all protons.

**Podatki:** $B = 48.0\,\mathrm{\mu T}$ and $1.50\,\mathrm T$, $T = 310.15\,\mathrm K$, $\gamma/(2\pi) = 42.5764\,\mathrm{MHz/T}$
**Iščemo:** $\nu$, $p$

:::formula
$\nu = \dfrac{\gamma}{2\pi}B$, $\quad p = \dfrac{N_\uparrow - N_\downarrow}{N_\uparrow + N_\downarrow} = \tanh\dfrac{h\nu}{2k_BT}$
:::

**Rešitev:**

1. (a) $\nu = 42.5764 \cdot 10^6 \cdot 48.0 \cdot 10^{-6} \approx 2044$ (in $\mathrm{Hz}$), in the audible range.
2. (b) $\nu = 42.5764 \cdot 1.50 \approx 63.86$ (v $\mathrm{MHz}$).
3. (c) The populations are in the ratio $\mathrm e^{h\nu/(k_BT)}$, which leads to the formula with $\tanh$. The exponent is very small:
   $$\frac{h\nu}{k_BT} = \frac{6.62607 \cdot 10^{-34} \cdot 6.386 \cdot 10^7}{1.38065 \cdot 10^{-23} \cdot 310.15} \approx 9.88 \cdot 10^{-6}$$
4. For such a small argument $\tanh u \approx u$, so $p \approx 4.94 \cdot 10^{-6}$.
5. Answer: the frequencies are $2.04\,\mathrm{kHz}$ and $63.9\,\mathrm{MHz}$. The excess is only about $5$ per million protons. We detect the signal nevertheless, because there are so many protons: about $6.6 \cdot 10^{19}$ in a cubic millimetre of water. In the Earth's field the excess is about another $30\,000$ times smaller, so the loop covers large volumes.

### Example 3 (exam level): a pulse that selects water

In an MRI scanner with $\nu_0 = 63.86\,\mathrm{MHz}$, most of the protons in fat have a frequency $3.5\,\mathrm{ppm}$ lower than the protons in water. Using a rotating field of constant amplitude that is in resonance with water, we want to flip the protons in water with a $\pi$ pulse. All of them are initially in the state $\uparrow$, and we neglect relaxation. (a) What is the frequency separation $\Delta\nu$? (b) Let the pulse last $1.00\,\mathrm{ms}$ and let it be a $\frac{\pi}{2}$ pulse for water. What field $B_1$ do we need? (c) For a selective $\pi$ pulse we require the protons in fat to end up back in the state $\uparrow$. What are the shortest time and the corresponding $B_1$?

**Podatki:** $\nu_0 = 63.86\,\mathrm{MHz}$, shift $3.5 \cdot 10^{-6}$, $\gamma/(2\pi) = 42.5764\,\mathrm{MHz/T}$
**Iščemo:** $\Delta\nu$, $B_1$, $t$

:::formula
$P_\downarrow = \dfrac{\nu_1^2}{\nu_2^2}\,\sin^2(\pi\nu_2t)$, $\quad \nu_2 = \sqrt{\nu_1^2 + \Delta\nu^2}$, $\quad \nu_1 = \dfrac{\gamma B_1}{2\pi}$
:::

**Rešitev:**

1. (a) $\Delta\nu = 3.5 \cdot 10^{-6} \cdot 63.86 \cdot 10^6 \approx 223.5$ (v $\mathrm{Hz}$).
2. (b) A $\frac{\pi}{2}$ pulse means $2\pi\nu_1t = \frac{\pi}{2}$, so $\nu_1 = \dfrac{1}{4t} = 250\,\mathrm{Hz}$ and $B_1 = \dfrac{250}{42.5764 \cdot 10^6} \approx 5.87 \cdot 10^{-6}$ (in teslas). This is about two hundred and fifty thousand times less than the main field.
3. (c) For water $\nu_1t = \frac{1}{2}$, so that the sine equals $1$. For fat $\nu_2t$ must be an integer. The first one greater than $\frac{1}{2}$ is $1$.
4. We divide the two conditions: $\nu_2 = \sqrt{\nu_1^2 + \Delta\nu^2} = 2\nu_1$, so $\nu_1 = \dfrac{\Delta\nu}{\sqrt 3} \approx 129.0\,\mathrm{Hz}$.
5. The time is $t = \dfrac{1}{2 \cdot 129.0} \approx 3.87 \cdot 10^{-3}$ (in seconds) and the field is $B_1 = \dfrac{129.0}{42.5764 \cdot 10^6} \approx 3.03 \cdot 10^{-6}$ (in teslas).
6. Answer: the separation is $224\,\mathrm{Hz}$, and for a $\frac{\pi}{2}$ pulse in one millisecond we need $5.87\,\mathrm{\mu T}$. A selective $\pi$ pulse lasts at least $3.87\,\mathrm{ms}$ at $3.03\,\mathrm{\mu T}$. A shorter and stronger $\pi$ pulse of this kind would also partly flip the protons in fat.

### Example 4: your turn – hydrogen in an interstellar cloud

In the ground state of hydrogen the spins of the electron and the proton are coupled with the energy $\frac{A}{\hbar^2}\,\hat{\vec S}_1\cdot\hat{\vec S}_2$, $A > 0$. The transition between the triplet and the singlet has the frequency $1420.406\,\mathrm{MHz}$. What is the wavelength? At $100\,\mathrm K$ in thermal equilibrium, what is the ratio of the number of atoms in the triplet to the number in the singlet?

**Podatki:** $\nu = 1420.406\,\mathrm{MHz}$, $T = 100\,\mathrm K$
**Iščemo:** $\lambda$, $N_1/N_0$

:::formula
$\Delta E = A = h\nu$, $\quad \lambda = \dfrac{c}{\nu}$, $\quad \dfrac{N_1}{N_0} = 3\,\mathrm e^{-h\nu/(k_BT)}$
:::

**Rešitev:**

1. The energies are $\frac{A}{4}$ in the triplet and $-\frac{3A}{4}$ in the singlet, and the difference is exactly $A$. The triplet is higher.
2. The triplet has three states, the singlet one. Hence the factor $3$ in front of the Boltzmann factor.
3. Continue on your own: calculate $\lambda$ and the ratio.

:::premisli
The triplet of the hydrogen ground state lies above the singlet by $h\nu$ with $\nu = 1420.406\,\mathrm{MHz}$; $h/k_B = 4.7992 \cdot 10^{-11}\,\mathrm{K\,s}$. What is the wavelength of the transition, and what is the ratio of the number of atoms in the triplet to the number in the singlet at $100\,\mathrm K$ in equilibrium?
---
$\lambda = 2.99792 \cdot 10^8/(1.420406 \cdot 10^9) \approx 0.2111$ (in metres), that is, $21\,\mathrm{cm}$. The exponent is $4.7992 \cdot 10^{-11} \cdot 1.420406 \cdot 10^9/100 \approx 6.8 \cdot 10^{-4}$, so the ratio is $3 \cdot 0.99932 \approx 2.998$. Almost three quarters of the atoms are in the upper state even in a cold cloud, which is why the cloud emits. With this line radio telescopes measure the distribution and motion of hydrogen in the galaxy.
:::

## Pogoste napake

- **“An electron is a little ball spinning about its own axis.”** Rotation in space does not give a half-integer angular momentum. Spin is a property of the particle, like mass and charge; its magnitude $\sqrt{3}\,\hbar/2$ cannot change, only the state, which tells us the direction, does.
- **The angle instead of half the angle.** The probability is $\cos^2\frac{\vartheta}{2}$, not $\cos^2\vartheta$. Check: for the opposite direction, $\vartheta = 180^\circ$, it must be zero.
- **“Spin $x$ up and spin $z$ up are independent properties.”** The state $x$ up is a superposition of the two $z$ states. It is not a mixture of atoms of which half have $z$ up: along $x$ such a mixture gives $50\,\%$, whereas the superposition gives $100\,\%$.
- **“The state $\frac{1}{\sqrt 2}(\uparrow\downarrow + \downarrow\uparrow)$ has $S = 0$.”** It is $M$ that is zero. The singlet has the minus sign.
- **“The Pauli principle is a force that pushes electrons apart.”** It is a requirement on the symmetry of the wave function. The energy difference between the singlet and the triplet comes from the electric repulsion for different spatial distributions.

## Povzetek

- **Spin $\frac{1}{2}$:** the state is a spinor with two components, and the projections onto any axis are $\pm\frac{\hbar}{2}$.
- **Pauli matrices:** $\hat S_j = \frac{\hbar}{2}\sigma_j$, $\sigma_j^2 = 1$, $\sigma_x\sigma_y = \mathrm i\sigma_z$.
- **Measurement at an angle $\vartheta$:**

$$P_+ = \cos^2\frac{\vartheta}{2}$$

- **A rotation** through $360^\circ$ changes the sign of the spinor, but not the averages.
- **Magnetic moment** $\vec\mu = \gamma\vec S$; the electron spin has $g_e \approx 2$.
- **Precession** has the angular frequency $\omega_0 = \gamma B$ (in magnitude), independent of the angle.
- **Resonance:** at $\omega = \omega_0$ a pulse with $\omega_1t = \pi$ flips the spin completely.
- **Two spins** give a triplet ($S = 1$, symmetric) and a singlet ($S = 0$, antisymmetric).
- **The Pauli principle:** the wave function of identical fermions is antisymmetric.

## Za izpit

You must be able to explain:

- what the two traces in the Stern–Gerlach experiment mean and what the sequence $z$, $x$, $z$ shows;
- the Pauli matrices, their derivation from the ladder operators, and their properties;
- the eigenvalues and the spinor for an arbitrary axis, and the probability at an angle $\vartheta$;
- the derivation of Larmor precession and of the Rabi formula;
- the derivation of the triplet and the singlet and of the values of $\hat{\vec S}_1\cdot\hat{\vec S}_2$;
- the Pauli principle and its consequence for two electrons.

### Problem 1

In copper(II) acetate monohydrate there are two copper ions in the same molecule, each with one unpaired electron. The spins are coupled with the energy $\frac{\mathcal J}{\hbar^2}\,\hat{\vec S}_1\cdot\hat{\vec S}_2$, where $\mathcal J/(hc) = 293\,\mathrm{cm^{-1}}$ (a value from measurements of the magnetic susceptibility). Use $k_B/(hc) = 0.695035\,\mathrm{cm^{-1}/K}$. (a) Find the levels and their degeneracies. (b) What fraction of the molecules is in the triplet at $298.15\,\mathrm K$, and what fraction at $77\,\mathrm K$? (c) We add a uniform field $B$ in the $z$ direction. How do the levels change? (d) At what field would the lowest state of the triplet be as low as the singlet? For the estimate take $g = 2.00$ and $\mu_B/(hc) = 0.466864\,\mathrm{cm^{-1}/T}$.

**Rešitev:**

1. (a) The triplet has energy $+\frac{\mathcal J}{4}$ and degeneracy $3$, the singlet $-\frac{3\mathcal J}{4}$ and degeneracy $1$. The separation is $\mathcal J$, and the ground state is the singlet.
2. (b) With $x = \mathcal J/(k_BT)$ the fraction in the triplet is $\dfrac{3\,\mathrm e^{-x}}{1 + 3\,\mathrm e^{-x}}$.
3. At $298.15\,\mathrm K$ we have $x = \dfrac{293}{0.695035 \cdot 298.15} \approx 1.414$, and the fraction is $\dfrac{0.7296}{1.7296} \approx 0.422$.
4. At $77\,\mathrm K$ we have $x \approx 5.475$, and the fraction is about $0.0124$.
5. (c) The field acts on the total spin with the energy $g\mu_BBM$; this term commutes with $\hat S^2$ and $\hat S_z$, so the eigenstates remain the same. The singlet and the $M = 0$ state do not shift, while the $M = \pm1$ states shift by $\pm g\mu_BB$.
6. (d) The condition is $g\mu_BB = \mathcal J$, so $B = \dfrac{293}{2.00 \cdot 0.466864} \approx 314\,\mathrm T$.
7. Answer: at room temperature $42\,\%$ of the molecules are in the triplet, at $77\,\mathrm K$ only $1.2\,\%$. On cooling the substance becomes almost non-magnetic, although it has unpaired electrons. The field $314\,\mathrm T$ is far beyond laboratory magnets with a constant field.

### Problem 2

(a) A beam of atoms with spin $\frac{1}{2}$ leaves a $z$ analyser in the state $\uparrow$. It is followed by $N$ analysers, each rotated by $180^\circ/N$ relative to the previous one, so that the last one points in the direction $-z$. From each we let through only the upper beam. What fraction gets through for $N = 1$, $2$, $6$ and $18$, and for very large $N$? (b) An electron is in the state $\uparrow$ at $t = 0$. A field of $1.00\,\mathrm{mT}$ lies in the $xz$ plane at an angle of $45^\circ$ to the axes. What is the greatest probability of finding it in the state $\downarrow$, and when is it first reached? Use $\lvert\gamma_e\rvert/(2\pi) = 28.025\,\mathrm{GHz/T}$.

**Rešitev:**

1. (a) At each analyser the angle between the direction of the state and the axis is $\frac{\pi}{N}$, and the probability of passing is $\cos^2\frac{\pi}{2N}$. The events follow one another, so the probabilities multiply:
   $$P = \left(\cos\frac{\pi}{2N}\right)^{2N}$$
2. The values are $0$; $0.250$; $0.660$ and $0.872$.
3. For large $N$ we have $\cos u \approx 1 - \frac{u^2}{2}$, so $P \approx 1 - \dfrac{\pi^2}{4N}$, which tends to $1$.
4. (b) The spin precesses about the axis $\vec n = \frac{1}{\sqrt 2}(1, 0, 1)$. From the rotation formula, the magnitude of the lower component is $n_x\sin\frac{\omega_0t}{2}$, so
   $$P_\downarrow = \frac{1}{2}\sin^2\frac{\omega_0t}{2}$$
5. The frequency is $28.025\,\mathrm{MHz}$, the period $35.68\,\mathrm{ns}$. The greatest value $\frac{1}{2}$ is reached after half a period, at $17.8\,\mathrm{ns}$.
6. A check with a picture: a rotation through $180^\circ$ about the axis midway between $z$ and $x$ maps $z$ to $x$. For a spin in the $x$ direction the probability of $\downarrow$ is indeed $\frac{1}{2}$.
7. Answer: with a single analyser nothing gets through, with eighteen $87\,\%$ does. So a measurement does not just read the state, it also changes it: with sufficiently fine steps and selection of the outcome we rotate it from $+z$ to $-z$. In part (b) the greatest probability is $50\,\%$, first reached after $17.8\,\mathrm{ns}$.

### Problem 3

a) Prove that $\sigma_n^2 = 1$ holds for any unit vector $\vec n$, and from this derive the eigenvalues of the spin projection. b) Derive the values of $\hat{\vec S}_1\cdot\hat{\vec S}_2$ in the triplet and the singlet. c) State the Pauli principle precisely and use it to show that two electrons in the same spatial state are in a singlet. d) Decide, with reasons, whether this is true: “A rotation through $360^\circ$ does not change the spin, so the negative sign has no measurable consequences.”

**Rešitev:**

1. a) $\sigma_n^2 = \sum_jn_j^2\sigma_j^2 + \sum_{j<k}n_jn_k(\sigma_j\sigma_k + \sigma_k\sigma_j)$. The first sum is $1$, the second is zero, because different matrices anticommute.
2. From $\sigma_n\chi = \lambda\chi$ it follows that $\lambda^2 = 1$. The trace of the matrix is zero and is the sum of the eigenvalues, so these are $+1$ and $-1$. The projections are $\pm\frac{\hbar}{2}$.
3. b) We square the total spin: $\hat S^2 = \hat S_1^2 + \hat S_2^2 + 2\hat{\vec S}_1\cdot\hat{\vec S}_2$, where the first two terms are $\frac{3}{4}\hbar^2$ each. For $S = 1$ we get $\frac{1}{2}\left(2 - \frac{3}{2}\right)\hbar^2 = \frac{1}{4}\hbar^2$, and for $S = 0$ we get $-\frac{3}{4}\hbar^2$.
4. c) The total wave function of identical fermions changes sign when two particles are exchanged, including both position and spin. The spatial part $\psi_a(\vec r_1)\psi_a(\vec r_2)$ is symmetric, so the spin part must be antisymmetric. Of the four states of two spins, only the singlet is.
5. d) The first part is true for averages on the rotated particle. The conclusion, however, is false: if we rotate only one partial wave, the sum $\chi_1 + \chi_2$ becomes $\chi_1 - \chi_2$ after the rotation. The mixed term in the probability changes sign, which the interferometer shows.

## Drugače: Z analogijo

If you know polarised light, you already know almost the whole calculation. A polariser transmits a fraction $\cos^2\delta$ of light polarised at an angle $\delta$. Three properties recur; “zero at” means the angle at which nothing gets through:

| | light | spin $\frac{1}{2}$ |
|---|---|---|
| fraction | $\cos^2\delta$ | $\cos^2\frac{\vartheta}{2}$ |
| zero at | $90^\circ$ | $180^\circ$ |
| filter in between | opens the way | opens the way |

Insert a third polariser at an angle of $45^\circ$ between two crossed polarisers. Of the light transmitted by the first, $\frac{1}{2} \cdot \frac{1}{2} = \frac{1}{4}$ gets through both of the others. Exactly the same fraction of atoms gets through an $x$ analyser between two opposite $z$ analysers.

Where does the half angle come from? The linear polarisations *up* and *down* are the same polarisation, since the wave oscillates both ways in any case. For spin, up and down are the two most different states. The set of linear polarisations is therefore contained in half a circle, whereas the spin directions in one plane take up the full circle.

Where the analogy breaks down: a photon is a boson with spin $1$ and no mass, and a polariser can absorb it. An analyser splits the atoms into two beams and absorbs none of them. In an ordinary measurement of light we count many photons at once, so we see $\cos^2\delta$ as a smooth decrease in brightness, whereas for atoms we see it as a probability for each one separately.

## Drugače: Uporaba v stroki

**Determining the structure of molecules.** The shielding of nuclei by electrons shifts the resonances by a few parts per million. For protons in organic molecules the range is mostly up to about $12\,\mathrm{ppm}$; from the positions of the lines a chemist reads off the kind of environment the hydrogen atoms are in. Neighbouring spins split the line further, because they can be up or down.

**Medical imaging.** A gradient is added to the field, so the Larmor frequency depends on position. The image is calculated from the frequencies and phases of the signal. The contrast arises not only from the amount of water but also from the rate at which the spins in different tissues return to equilibrium.

**Groundwater and climate.** The measurement from Example 2 detects water down to a depth of several tens of metres, and in good conditions even over a hundred metres, without drilling. The signal comes directly from hydrogen nuclei, so it distinguishes water from dry rock. It has also been used to search for water in glaciers and in unfrozen layers within permafrost.

**Radicals.** EPR detects molecules with an unpaired electron. At a frequency of $9.5\,\mathrm{GHz}$ the resonance of a free electron is at $0.339\,\mathrm T$. In this way the radiation dose received by tooth enamel or fossils is determined, and radicals are followed in chemical reactions.

**Oxygen in the atmosphere.** In the ground state the $\mathrm{O_2}$ molecule has two unpaired electrons in a triplet, so it is paramagnetic. The spin of the triplet is coupled to the rotation of the molecule; transitions between the resulting sublevels at about $60\,\mathrm{GHz}$ allow satellites to measure the air temperature at different altitudes.

## Drugače: Bolj natančno

**The general product.** For vectors $\vec a$ and $\vec b$ made of numbers

$$(\vec a\cdot\vec\sigma)(\vec b\cdot\vec\sigma) = \vec a\cdot\vec b + \mathrm i\,\vec\sigma\cdot(\vec a \times \vec b)$$

This single relation contains all the properties of the Pauli matrices. Together with the identity matrix they form a basis: every Hermitian $2 \times 2$ matrix can be written as $q + \vec w\cdot\vec\sigma$ with real numbers. Every two-state system can therefore be treated as a spin in a fictitious field.

**Transition to the rotating frame.** The field $B_1$, rotating in the negative sense, gives

$$\hat H = -\frac{\hbar}{2}\left[\omega_0\sigma_z + \omega_1(\sigma_x\cos\omega t - \sigma_y\sin\omega t)\right]$$

We substitute $\chi = \mathrm e^{\mathrm i\omega t\sigma_z/2}\eta$. The derivative of the factor contributes the term $+\frac{\hbar\omega}{2}\sigma_z$, and the rotation about $z$ turns the bracket into $\sigma_x$. For $\eta$ what remains is $\hat H'$ from the explanation. The Rabi formula is exact for a rotating field. In practice $B_1$ oscillates along one direction; we decompose it into two fields rotating in opposite senses with half the amplitude. The one that rotates the wrong way is far from resonance, and we neglect it when $\omega_1 \ll \omega_0$.

**Average distance between identical particles.** For normalised orthogonal real functions $\psi_a$ and $\psi_b$

$$\langle(x_1 - x_2)^2\rangle_\pm = \langle x^2\rangle_a + \langle x^2\rangle_b - 2\langle x\rangle_a\langle x\rangle_b \mp 2x_{ab}^2$$

where $x_{ab} = \int\psi_ax\psi_b\,\mathrm dx$, and the upper sign holds for the symmetric spatial part. For the well $x_{ab} = -\frac{16L}{9\pi^2}$, known from the introductory lesson. If the functions do not overlap anywhere, $x_{ab} = 0$ and there is no difference: we may treat electrons in distant atoms as separate.

**Where the connection between spin and symmetry comes from.** In relativistic quantum field theory it follows from general requirements, among them that influences do not travel faster than light and that the energy has a lower bound.

## Preveri se

? Three of the listed states of two spins $\frac{1}{2}$ belong to the same total spin. Which one does not belong?
- $\uparrow\uparrow$
~ This is the top of the triplet, S = 1 and M = 1.
- $\frac{1}{\sqrt 2}(\uparrow\downarrow + \downarrow\uparrow)$
~ The projection is zero, but the total spin is 1: we get it from the top with one step down.
+ $\frac{1}{\sqrt 2}(\uparrow\downarrow - \downarrow\uparrow)$
- $\downarrow\downarrow$
~ This is the bottom of the triplet, S = 1 and M = −1.
> The state with the minus sign is the singlet, $S = 0$. It is the only one that changes sign when the particles are exchanged.

? Protons in water are in a constant magnetic field, and the rotating field $B_1$ is at resonance. The graph shows the probability that a proton is flipped. What is $B_1$ in microteslas? For protons $\gamma/(2\pi) = 42.58\,\mathrm{MHz/T}$.
:::risba graf
opis: Probability of a flip as a function of time in milliseconds. The curve starts at zero, reaches 1 at 2 milliseconds, zero again at 4, 1 at 6 and zero at 8 milliseconds.
x: 0 .. 9 | 1 | t (ms)
y: 0 .. 1,1 | 0,25 | probability of a flip
f: (sin(pi*x/4))^2 | modra debelo
:::
= 5.87 | 0.06
~ 11.7 | The time to the first flip is half a period; the full period is 4 ms.
~ 36.9 | You divided the angular frequency by γ/(2π). With this value the calculation needs the frequency 250 Hz.
~ 2.94 | You took the period to be 8 ms. The spin is back in its initial state after just 4 ms.
> The period is $4\,\mathrm{ms}$, so $\nu_1 = 250\,\mathrm{Hz}$ and $B_1 = 250/(42.58 \cdot 10^6) \approx 5.87 \cdot 10^{-6}$ (in teslas).

? Silver atoms in the ground state give two traces in the Stern–Gerlach experiment. What is the cause?
- Half of the atoms have a positive charge and half a negative one.
~ The atoms are neutral; a magnetic field would deflect ions even without a gradient.
- The electrons circle the nucleus in two senses, positive and negative.
~ The orbital angular momentum is zero in the ground state; otherwise it would give an odd number of traces.
- The magnet rotates the atoms at random until they are all parallel or opposite to the field.
~ A classical magnet would precess in the field at a constant angle and give a continuous distribution of deflections.
+ The projection of the spin of the unpaired electron onto the direction of the gradient has only two possible outcomes.
> Two traces mean $2s + 1 = 2$, so $s = \frac{1}{2}$.

? A spin is prepared in the $+z$ direction. A student calculates the probability of $+\frac{\hbar}{2}$ along an axis at an angle of $60^\circ$: “(1) The state in the direction of the axis is $\left(\cos\frac{\vartheta}{2}, \sin\frac{\vartheta}{2}\right)$. (2) The initial state is $(1, 0)$. (3) The overlap is $\cos\vartheta = 0.5$. (4) The probability is the square, $0.25$.” Which step is wrong?
- Step (1): the spinor must contain the full angle $\vartheta$.
~ The half angle is correct; at 180° it must give the state (0, 1).
- Step (2): the state in the $+z$ direction is $(0, 1)$.
~ (1, 0) is spin up, (0, 1) is spin down.
+ Step (3): the overlap is $\cos\frac{\vartheta}{2}$.
- Step (4): we do not square the overlap.
~ The probability is the square of the absolute value of the overlap.
> The correct result is $\cos^230^\circ = 0.75$. The value $0.5$ is the average $\langle\sigma_n\rangle$, not the overlap.

? Put the steps of a simple nuclear magnetic resonance experiment in order from first to last.
1. You place the sample in a strong constant field; the lower state becomes slightly more populated.
2. With the sample in the field, you find the Larmor frequency of the protons and tune the transmitter to it.
3. A short $\frac{\pi}{2}$ pulse rotates the average magnetic moment into the plane perpendicular to the field.
4. After the pulse ends, the rotating moment induces a decaying voltage in the coil.
5. With a Fourier transform you obtain the spectrum from the voltage.
> Without the population difference from the first step the average moment would be zero and the pulse would have nothing to rotate.

:::simboli
\vec S | spin vector | | J\,s
\hat S_x, \hat S_y, \hat S_z, \hat S_j | operators of the spin components | \hat S_j = \frac{\hbar}{2}\sigma_j | J\,s
\hat S | spin operator | \hat S^2 = \hat S_x^2 + \hat S_y^2 + \hat S_z^2 | J\,s
\hat S_+, \hat S_- | raising and lowering operators | \hat S_\pm = \hat S_x \pm \mathrm i\hat S_y | J\,s
s | spin quantum number of one particle | | –
S | total spin quantum number | | –
M | quantum number of the projection of the total spin | | –
\chi | spinor | | –
\chi_\uparrow, \chi_\downarrow | spin up and spin down along the z axis | | –
\chi_{\vec n} | spin up along the axis n | | –
\chi_{1,0} | triplet state with $M = 0$ | | –
\chi_{0,0} | singlet | | –
a, b | components of the spinor | | –
\sigma_x, \sigma_y, \sigma_z | Pauli matrices | | –
\sigma_n | Pauli matrix for the direction n | \sigma_n = n_x\sigma_x + n_y\sigma_y + n_z\sigma_z | –
\sigma | one of the Pauli matrices | | –
\vec\sigma | vector of Pauli matrices | | –
\vec n | unit vector of the axis | | –
n_x, n_y, n_z | components of the unit vector | | –
\vartheta | angle from the z axis | | –
\varphi | angle around the z axis | | –
\alpha | angle of rotation | | –
U | rotation matrix | U = \mathrm e^{-\mathrm i\alpha\sigma_n/2} | –
P, P_+, P_-, P_\downarrow | probability | | –
\vec\mu | magnetic moment | \vec\mu = \gamma\vec S | J/T
\mu_B | Bohr magneton | \mu_B = \frac{e_0\hbar}{2m_e} | J/T
\gamma | gyromagnetic ratio | | s^{-1}\,T^{-1}
\gamma_e | gyromagnetic ratio of the electron | \gamma_e = -g_e\frac{e_0}{2m_e} | s^{-1}\,T^{-1}
g_e | g-factor of the electron | | –
e_0 | elementary charge | | C
m_e | mass of the electron | | kg
B | magnetic flux density | | T
B_1 | amplitude of the rotating field | | T
\omega_0 | Larmor angular frequency | \omega_0 = \gamma B | s^{-1}
\omega | angular frequency of the rotating field | | s^{-1}
\omega_1 | flipping rate at resonance | \omega_1 = \gamma B_1 | s^{-1}
\Omega | angular frequency in the rotating frame | \Omega = \sqrt{(\omega_0 - \omega)^2 + \omega_1^2} | s^{-1}
\nu | frequency | \nu = \frac{\gamma B}{2\pi} | s^{-1}
\nu_1 | flipping frequency at resonance | \nu_1 = \frac{\gamma B_1}{2\pi} | s^{-1}
\nu_2 | flipping frequency off resonance | \nu_2 = \sqrt{\nu_1^2 + \Delta\nu^2} | s^{-1}
\Delta\nu | frequency separation | | s^{-1}
\hat H | Hamiltonian | | J | with a prime: in the rotating frame
\Delta E | energy difference | | J
A | coupling constant of the electron and proton spins | | J
p | excess population of the lower state | | –
N_\uparrow, N_\downarrow | numbers of nuclei in the two states | | –
N_1, N_0 | numbers of atoms in the triplet and the singlet | | –
N | number of analysers | | –
T | temperature | | K
k_B | Boltzmann constant | | J/K
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
h | Planck constant | | J\,s
c | speed of light | | m/s
\lambda | wavelength | \lambda = \frac{c}{\nu} | m
t | time | | s
x | position | | m
x_1, x_2 | positions of the particles | | m
x_{ab} | mixed position integral | x_{ab} = \int\psi_ax\psi_b\,\mathrm dx | m
L | width of the well | | m
\vec a, \vec b | arbitrary vectors | |
i | imaginary unit | | –
e | base of natural logarithms | | –
:::

<<RACUN
vrednost: 1.25*137.035999 | 171.3
vrednost: cos(pi/6)^2 | 0.75
enako: cos(x/2)^2-sin(x/2)^2 | cos(x)
enako: cos(x)*cos(x/2)+sin(x)*sin(x/2) | cos(x/2)
vrednost: 2*0.6*0.8 | 0.96
vrednost: 0.36-0.64 | -0.28
enako: (1+0.96)/2 | 0.98
vrednost: acos(-0.28)*180/pi | 106.26
vrednost: 42.576385*48 | 2043.7
vrednost: 42.576385*1.5 | 63.8646
vrednost: 6.62607*6.38646/(1.380649*310.15)*10^2 | 9.88
vrednost: 9.8824/2 | 4.94
vrednost: 1.5/(48*10^(-6)) | 31250
vrednost: 2*0.99333/18.0153*6.02214/10 | 0.0664
vrednost: 3.5*63.8646 | 223.5
vrednost: 250/42.576385 | 5.872
vrednost: 1.5/(5.8718*10^(-6)) | 255458
vrednost: 223.526/sqrt(3) | 129.05
vrednost: 1000/(2*129.053) | 3.874
vrednost: 129.053/42.576385 | 3.031
vrednost: 299.792458/1420.40575 | 0.21106
vrednost: 4.7992*1.420406/100*10^(-2)*10^4 | 6.8168
vrednost: 3*exp(-6.8169*10^(-4)) | 2.99796
vrednost: 293/(0.695035*298.15) | 1.4139
vrednost: 3*exp(-1.4139)/(1+3*exp(-1.4139)) | 0.4218
vrednost: 293/(0.695035*77) | 5.4748
vrednost: 3*exp(-5.4748)/(1+3*exp(-5.4748)) | 0.01242
vrednost: 293/(2*0.466864) | 313.8
vrednost: cos(pi/4)^4 | 0.25
vrednost: cos(pi/12)^12 | 0.6597
vrednost: cos(pi/36)^36 | 0.8718
vrednost: 1000/28.02495 | 35.68
vrednost: 1000/28.02495/2 | 17.84
vrednost: 6.62607015*9.5/(2.0023193*9.2740101) | 3.38984
vrednost: sqrt(2/3-5/(8*pi^2)-1/2-2*(16/(9*pi^2))^2) | 0.196
vrednost: sqrt(2/3-5/(8*pi^2)-1/2+2*(16/(9*pi^2))^2) | 0.410
enako: (2-3/2)/2 | 1/4
>>
