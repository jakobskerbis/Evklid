---
izvirnik: 9a6ae7065485
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the 19th century Bunsen and Kirchhoff noticed that each element in a flame emits light at only a few characteristic wavelengths; from unknown lines in the spectrum they discovered caesium and rubidium. The method worked, but no one could say why the lines were exactly there. Bohr showed that the lines of hydrogen follow from the quantised energies of the electron, and quantum mechanics extended the explanation to all atoms. You see the same phenomenon above a stadium at the opening of a major competition: strontium gives the red colour of fireworks, barium the green, sodium the yellow. Atomic absorption spectrometry, which is used to determine metals in water and blood, is also based on it. The **arrangement of the electrons** further explains why sodium is reactive while neon hardly is, and why the oxygen atom is paramagnetic.

By the end you will know how to:

- say what **orbitals** are and what shapes they have,
- explain what the **quantum numbers** $n$, $l$, $m_l$ and $m_s$ mean and which combinations are allowed,
- write the **electron configuration** of atoms and ions using the Aufbau principle, the Pauli principle and Hund's rule,
- explain the exceptions (chromium, copper) and the configurations of transition metal ions.

## Razlaga

### First, one atom: oxygen

Oxygen has $Z = 8$, so $8$ electrons. Two go into $1s$, two into $2s$, and the remaining four into the three $2p$ orbitals: $1s^2\,2s^2\,2p^4$. In $2p$ three electrons first take an orbital each, and the fourth pairs with one of them, so two are left unpaired. This notation hides all the rules below: why the orbitals are precisely $1s$, $2s$, $2p$ (quantum numbers), why there are at most two electrons in an orbital (the Pauli principle), why this order (the Aufbau principle), and why the $2p$ electrons do not pair up straight away (Hund's rule). Sections 1–9 justify this in general.

### In general: from particles to rules

**1. Particles in the atom.** An atom has a positive **nucleus** of protons and neutrons (together: nucleons) and a negative electron cloud. The **atomic number** $Z$ is the number of protons, the **mass number** $A$ is the number of nucleons. Atoms with the same $Z$ and different $A$ are called **isotopes**, e.g. $^{12}\mathrm{C}$ and $^{14}\mathrm{C}$. The nucleus has a diameter from about $10^{-15}\,\mathrm{m}$ (hydrogen) to about $10^{-14}\,\mathrm{m}$ (heavy atoms), the atom about $10^{-10}\,\mathrm{m}$: almost all the mass is in the nucleus, while almost all the volume belongs to the electrons.

**2. Quantisation of energy.** Atoms emit and absorb light only at certain wavelengths (a line spectrum). The energy of an electron in an atom is therefore **quantised**. For the hydrogen atom

$$E_n = -\frac{2.179 \cdot 10^{-18}\,\mathrm{J}}{n^2}, \qquad n = 1, 2, 3, \dots$$

When an electron passes from a higher to a lower level, a photon is emitted with energy $\Delta E = h\nu = hc/\lambda$, where $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$ is the Planck constant.

**The Rydberg equation.** Let an electron in a hydrogen atom pass from level $n_2$ to level $n_1 < n_2$. Then for the emitted photon

$$\frac{1}{\lambda} = R_\mathrm{H}\left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right), \qquad R_\mathrm{H} = \frac{2.179 \cdot 10^{-18}\,\mathrm{J}}{hc} = 1.097 \cdot 10^{7}\,\mathrm{m^{-1}}.$$

*Derivation:* $\Delta E = E_{n_2} - E_{n_1} = 2.179 \cdot 10^{-18}\,\mathrm{J}\,(1/n_1^2 - 1/n_2^2)$, and from $\Delta E = hc/\lambda$ it follows that $1/\lambda = \Delta E/(hc)$. For absorption the relation is the same, except that the transition goes from $n_1$ to $n_2$. For $n_1 = 1$ and $n_2 \to \infty$ we get the **ionisation energy** $2.179 \cdot 10^{-18}\,\mathrm{J}$ per atom.

**3. The wave nature of the electron.** The electron also has wave properties (the de Broglie wavelength $\lambda = h/(mv)$). By **Heisenberg's uncertainty principle**, the uncertainties of position and momentum in the same direction satisfy $\Delta x\,\Delta p_x \ge \hbar/2$, where $\hbar = h/2\pi$: we cannot determine both precisely at the same time, so we cannot speak of orbits (as in Bohr's model). The state of the electron is described by a **wave function** $\psi$, a solution of the Schrödinger equation. The square $|\psi|^2$ is the **probability density** of finding the electron at a given place.

**4. An orbital** is the wave function of one electron in an atom; in practice we also use the word for the region of space where the electron is with a high probability (e.g. $90\,\%$). Each orbital is determined by three quantum numbers $n$, $l$, $m_l$.

**5. Quantum numbers.**

| Quantum number | Symbol | Allowed values | What it determines |
|---|---|---|---|
| principal | $n$ | $1, 2, 3, \dots$ | the shell, the size and (mostly) the energy |
| azimuthal (orbital) | $l$ | $0, 1, \dots, n-1$ | the subshell and the shape of the orbital |
| magnetic | $m_l$ | $-l, \dots, 0, \dots, +l$ | the orientation of the orbital in space |
| spin | $m_s$ | $+\tfrac12$ or $-\tfrac12$ | the spin of the electron |

Subshells are denoted by letters: $l = 0$ is $s$, $l = 1$ is $p$, $l = 2$ is $d$, $l = 3$ is $f$. A subshell with a given $l$ has $2l + 1$ orbitals: one $s$, three $p$, five $d$, seven $f$. A shell with principal quantum number $n$ has $n^2$ orbitals and at most $2n^2$ electrons.

*Proof.* An orbital is determined by the triple $(n, l, m_l)$. For a given $l$, $m_l \in \{-l, \dots, +l\}$, which is $2l + 1$ values. For a given $n$, $l = 0, \dots, n-1$, so the number of orbitals is $\sum_{l=0}^{n-1}(2l+1) = 2 \cdot \dfrac{(n-1)n}{2} + n = n^2$. By the Pauli principle (section 7) there are at most two electrons in each orbital, so $2n^2$. $\square$

:::premisli
Before you look at the answer, calculate from the table: how many orbitals does the $n = 4$ shell have, and how many electrons does it take?
---
$l$ is $0$, $1$, $2$ or $3$ (the subshells $4s$, $4p$, $4d$, $4f$), so there are $1 + 3 + 5 + 7 = 16 = 4^2$ orbitals and at most $2 \cdot 16 = 32$ electrons.
:::

**6. Shapes of orbitals.** The $s$ orbitals are spherically symmetric. The $p$ orbitals ($p_x$, $p_y$, $p_z$) have the shape of a double balloon along one axis, with a nodal plane through the nucleus. The $d$ orbitals mostly have four “lobes” (a four-leaf clover), while $d_{z^2}$ has two lobes and a ring. The number of **nodes** (surfaces where $\psi = 0$) is $n - 1$: of these, $l$ are angular and $n - l - 1$ radial. The $2s$ orbital has one radial node, $3p$ has one radial and one angular.

**7. Rules for arranging electrons.**

- **The Pauli exclusion principle:** no two electrons in an atom have the same four quantum numbers $(n, l, m_l, m_s)$. *Consequence:* electrons in the same orbital have the same $n$, $l$, $m_l$ and can differ only in $m_s$, which has two values; so there are at most two electrons in one orbital, and with opposite spins.
- **The Aufbau principle:** electrons occupy orbitals from the lowest energy upwards. In a many-electron atom the energy of a subshell depends on $n$ and $l$; the order of filling is given by the approximate $n + l$ rule (lower $n + l$ first; for equal $n + l$, lower $n$ first):

$$1s < 2s < 2p < 3s < 3p < 4s < 3d < 4p < 5s < 4d < 5p < 6s < 4f < 5d < 6p$$

- **Hund's rule:** in the ground state of an atom, the electrons in a subshell with several degenerate orbitals (of equal energy) first occupy each orbital singly with parallel spins, and only then pair up; the ground state therefore has the largest possible number of unpaired electrons.

:::premisli
Carbon has $1s^2\,2s^2\,2p^2$. Hund's rule tells us where the two $2p$ electrons go, but not why. Why is it more favourable for them to be in two orbitals, and how many unpaired electrons does carbon have?
---
The $2p$ orbitals point along different axes, so electrons in separate orbitals are on average further apart and repel each other less; with parallel spins they meet even more rarely. Carbon therefore has $2$ unpaired electrons.
:::

**8. Writing the configuration.** For oxygen from the opening example ($Z = 8$): $1s^2\,2s^2\,2p^4$. In shortened form we write the core as the configuration of the preceding noble gas: iron is $[\mathrm{Ar}]\,3d^6\,4s^2$. With an orbital diagram (boxes with arrows) we also show the spins:

:::risba skica
opis: Orbital diagram of the oxygen atom. The 1s orbital: a pair of electrons with opposite spins (an arrow up and an arrow down). The 2s orbital: a pair of electrons. Three 2p orbitals: a pair of electrons in the first, one electron with spin up in the second, one electron with spin up in the third. There are 2 unpaired electrons.
območje: 0,5; 0,2 .. 8,5; 2,2
napis: 1,5; 1,5 | 1s | nad
pravokotnik: 1; 0,5 .. 2; 1,5
puščica: 1,35; 0,65 -> 1,35; 1,35 | | | modra
puščica: 1,65; 1,35 -> 1,65; 0,65 | | | oranžna
napis: 3,5; 1,5 | 2s | nad
pravokotnik: 3; 0,5 .. 4; 1,5
puščica: 3,35; 0,65 -> 3,35; 1,35 | | | modra
puščica: 3,65; 1,35 -> 3,65; 0,65 | | | oranžna
napis: 6,5; 1,5 | 2p | nad
pravokotnik: 5; 0,5 .. 6; 1,5
puščica: 5,35; 0,65 -> 5,35; 1,35 | | | modra
puščica: 5,65; 1,35 -> 5,65; 0,65 | | | oranžna
pravokotnik: 6; 0,5 .. 7; 1,5
puščica: 6,5; 0,65 -> 6,5; 1,35 | | | modra
pravokotnik: 7; 0,5 .. 8; 1,5
puščica: 7,5; 0,65 -> 7,5; 1,35 | | | modra
podnapis: Oxygen, 1s² 2s² 2p⁴: there are 2 unpaired electrons in the 2p orbitals
:::

**Valence electrons** are the electrons in the outer shell (for transition metals also the $(n-1)d$ electrons). An atom with unpaired electrons is **paramagnetic** (it is attracted by a magnetic field), an atom with all electrons paired is **diamagnetic**.

**9. Exceptions and ions.** A half-filled ($d^5$) and a completely filled ($d^{10}$) subshell are especially stable, so chromium has the configuration $[\mathrm{Ar}]\,3d^5\,4s^1$ (not $3d^4\,4s^2$) and copper $[\mathrm{Ar}]\,3d^{10}\,4s^1$. When transition metals form cations, the atom **loses the $4s$ electrons first** and only then $3d$, because in these elements $3d$ is already below $4s$ (the section “More precisely” explains why): $\mathrm{Fe^{2+}}$ is $[\mathrm{Ar}]\,3d^6$, not $[\mathrm{Ar}]\,3d^4\,4s^2$. For anions we add electrons to the lowest subshell that is not yet full: $\mathrm{Cl^-}$ is $[\mathrm{Ne}]\,3s^2\,3p^6$, isoelectronic with argon.

## Rešeni primeri

### Example 1 (easier)

Write the electron configuration of sulfur ($Z = 16$), draw the orbital diagram of the valence shell and determine the number of unpaired electrons. Is the sulfur atom paramagnetic?

**Podatki:** sulfur, $Z = 16$ (the atom has $16$ electrons)
**Iščemo:** the electron configuration, the number of unpaired electrons, the magnetic properties

:::formula
The Aufbau principle $1s < 2s < 2p < 3s < 3p$, the Pauli principle (at most $2$ electrons in an orbital), Hund's rule.
:::

**Rešitev:**

1. We arrange $16$ electrons from the lowest energy upwards, filling an $s$ subshell with $2$ and a $p$ subshell with $6$ electrons (the Pauli principle): $1s^2$ ($2$), $2s^2$ ($4$), $2p^6$ ($10$), $3s^2$ ($12$), $3p^4$ ($16$).
2. Configuration: $1s^2\,2s^2\,2p^6\,3s^2\,3p^4$, or $[\mathrm{Ne}]\,3s^2\,3p^4$.
3. By Hund's rule the first three $3p$ electrons each occupy their own orbital, and the fourth pairs with the first: $3p\ [\uparrow\downarrow][\uparrow\ ][\uparrow\ ]$.
4. There are $2$ unpaired electrons, so the atom is paramagnetic.
5. Answer: sulfur has the configuration $[\mathrm{Ne}]\,3s^2\,3p^4$, six valence electrons, two of them unpaired; the atom is paramagnetic.

### Example 2

For the shell with $n = 3$, list the allowed values of $l$ and $m_l$, the number of orbitals and the maximum number of electrons. Is the combination of quantum numbers $(n, l, m_l, m_s) = (3, 2, -3, +\tfrac12)$ allowed?

**Podatki:** $n = 3$; the combination $n = 3$, $l = 2$, $m_l = -3$, $m_s = +\tfrac12$
**Iščemo:** the allowed $l$ and $m_l$, the number of orbitals, the maximum number of electrons, whether the combination is allowed

:::formula
$l = 0, \dots, n-1$; $\quad m_l = -l, \dots, +l$ ($2l + 1$ values); $\quad$ number of orbitals $n^2$, at most $2n^2$ electrons
:::

**Rešitev:**

1. $l$ can be $0$, $1$ or $2$ (the subshells $3s$, $3p$, $3d$).
2. For $l = 0$: $m_l = 0$ (one orbital). For $l = 1$: $m_l = -1, 0, +1$ (three orbitals). For $l = 2$: $m_l = -2, -1, 0, +1, +2$ (five orbitals).
3. Number of orbitals: $1 + 3 + 5 = 9 = 3^2$.
4. The number of electrons is at most $2 \cdot 9 = 18 = 2 \cdot 3^2$.
5. For $l = 2$ we have $|m_l| \le 2$, so $m_l = -3$ is not allowed.
6. Answer: the $n = 3$ shell has the subshells $3s$, $3p$ and $3d$ with nine orbitals and room for $18$ electrons; the combination $(3, 2, -3, +\tfrac12)$ is not allowed.

### Example 3 (harder)

The ion $\mathrm{M^{3+}}$ of a metal from period 4 has the ground-state configuration $[\mathrm{Ar}]\,3d^5$. Which element is M? Write the electron configurations of the atom M and of the ions $\mathrm{M^{2+}}$ and $\mathrm{M^{3+}}$, and the number of unpaired electrons in each particle. Give one allowed set of four quantum numbers $(n, l, m_l, m_s)$ for the electron that is removed in the step $\mathrm{M^{2+} \to M^{3+}}$, and explain why $\mathrm{M^{2+}}$ is readily oxidised to $\mathrm{M^{3+}}$ in air.

**Podatki:** $\mathrm{M^{3+}}$: $[\mathrm{Ar}]\,3d^5$, argon has $18$ electrons; M is in period 4
**Iščemo:** the element M, the three configurations, the number of unpaired electrons, the quantum numbers of the electron removed, an explanation of the stability of $\mathrm{M^{3+}}$

:::formula
The Aufbau principle: $\dots\,3p < 4s < 3d$. Transition metal cations lose the $4s$ electrons first. Hund's rule for the $5$ $3d$ orbitals; the Pauli principle.
:::

**Rešitev:**

1. The ion has $18 + 5 = 23$ electrons; since its charge is $3+$, the atom has $23 + 3 = 26$ electrons, so $Z = 26$: M is **iron**.
2. Atom: $1s^2\,2s^2\,2p^6\,3s^2\,3p^6\,4s^2\,3d^6$, in short $[\mathrm{Ar}]\,3d^6\,4s^2$ ($18 + 2 + 6 = 26$); iron is not an exception like chromium or copper.
3. $\mathrm{Fe^{2+}}$: we remove both $4s$ electrons, because in transition metals $4s$ is above $3d$ and is emptied first: $[\mathrm{Ar}]\,3d^6$.
4. $\mathrm{Fe^{3+}}$: we remove one more $3d$ electron: $[\mathrm{Ar}]\,3d^5$, which agrees with the given configuration.
5. Unpaired electrons ($3d$ has $5$ orbitals): for $d^6$ the occupation is $[\uparrow\downarrow][\uparrow][\uparrow][\uparrow][\uparrow]$, so $4$ unpaired (in Fe and $\mathrm{Fe^{2+}}$); for $d^5$ each orbital is occupied by one electron, so $5$ unpaired.
6. The sixth $3d$ electron is removed, the one in the paired orbital: $n = 3$, $l = 2$, $m_l$ is one of the values $-2, \dots, +2$ (e.g. $+2$, depending on which orbital we write the pair in), and $m_s$ is opposite to the spin of the other five, e.g. $(3, 2, +2, -\tfrac12)$.
7. This electron shares an orbital with another electron, so the repulsion between them destabilises it; its loss leaves a half-filled, especially stable subshell $d^5$.
8. Answer: M is iron; Fe $[\mathrm{Ar}]\,3d^6\,4s^2$ ($4$ unpaired), $\mathrm{Fe^{2+}}$ $[\mathrm{Ar}]\,3d^6$ ($4$), $\mathrm{Fe^{3+}}$ $[\mathrm{Ar}]\,3d^5$ ($5$); the electron removed is, for example, $(3, 2, +2, -\tfrac12)$, and the step $\mathrm{Fe^{2+}} \to \mathrm{Fe^{3+}}$ is favourable because it gives the half-filled subshell $3d^5$.

### Example 4: your turn

At the opening of a competition a red firework lights up the stadium; the red colour comes from strontium salts, in which strontium is present as the ion $\mathrm{Sr^{2+}}$. Write the electron configuration of the strontium atom ($Z = 38$) and of the ion $\mathrm{Sr^{2+}}$. How many unpaired electrons does the atom have?

**Podatki:** strontium, $Z = 38$ (the atom has $38$ electrons); the ion $\mathrm{Sr^{2+}}$ ($36$ electrons)
**Iščemo:** the configurations of the atom and the ion, the number of unpaired electrons in the atom

:::formula
The Aufbau principle $\dots\,3d < 4p < 5s < 4d$ (the $n + l$ rule); krypton has $36$ electrons; the Pauli principle.
:::

**Rešitev:**

1. Up to krypton ($[\mathrm{Kr}] = 1s^2 \dots 4p^6$), $36$ electrons are arranged, leaving $38 - 36 = 2$.
2. After $4p$ comes $5s$, because it has $n + l = 5$, whereas the $4d$ subshell has $n + l = 6$: the atom is $[\mathrm{Kr}]\,5s^2$.
3. Determine the number of unpaired electrons and the configuration of the ion yourself, then check:

:::premisli
How many unpaired electrons does the Sr atom have, and what is the configuration of $\mathrm{Sr^{2+}}$?
---
Both $5s$ electrons are in the same orbital with opposite spins, so the atom has no unpaired electrons (it is diamagnetic). When the ion $\mathrm{Sr^{2+}}$ forms, the atom loses precisely these two outer electrons, so the ion is $[\mathrm{Kr}]$, isoelectronic with krypton.
:::

## Pogoste napake

- **Ions of transition metals.** $\mathrm{Fe^{2+}}$ is not $[\mathrm{Ar}]\,3d^4\,4s^2$. The $4s$ orbital is filled before $3d$, but on ionisation it is also emptied first.
- **Hund's rule.** For nitrogen, $2p^3$ is not $[\uparrow\downarrow][\uparrow][\ ]$ but $[\uparrow][\uparrow][\uparrow]$ with three unpaired electrons.
- **Limits of the quantum numbers.** $l$ is at most $n - 1$ (there is no $2d$ or $1p$ orbital), and $m_l$ is between $-l$ and $+l$. The spin number is not $\pm 1$ but $\pm\tfrac12$.
- **An orbital is not an orbit.** The electron does not move along the “figure of eight” of a $p$ orbital. The shape of the orbital tells us where the probability of finding it is high.
- **Number of orbitals and electrons.** A $d$ subshell has $5$ orbitals and at most $10$ electrons, an $f$ subshell has $7$ orbitals and $14$ electrons. Do not confuse the number of orbitals with the number of electrons.
- **Exceptions without a reason.** Chromium and copper have one $4s$ electron, because $d^5$ and $d^{10}$ respectively are more stable. Do not generalise these exceptions to all elements; for most of them the $n + l$ rule holds.

## Povzetek

- Atom: nucleus (protons, neutrons) and electrons; $Z$ = number of protons, $A$ = number of nucleons; isotopes have the same $Z$.
- The energy of the electron is quantised; for H, $E_n = -2.179 \cdot 10^{-18}\,\mathrm{J}/n^2$, and the photon has $\Delta E = hc/\lambda$.
- An orbital is a wave function; $|\psi|^2$ is the probability density.
- Quantum numbers: $n \ge 1$, $0 \le l \le n-1$, $-l \le m_l \le l$, $m_s = \pm\tfrac12$; a subshell has $2l + 1$ orbitals, a shell has $n^2$ orbitals and $2n^2$ electrons.
- Configuration: Aufbau principle ($n + l$), Pauli principle, Hund's rule; the exceptions are Cr $3d^5\,4s^1$ and Cu $3d^{10}\,4s^1$.
- Transition metal cations lose the $4s$ electrons first.

## Za izpit

You must be able to state:

- the quantum numbers with their allowed values, and the proof that a subshell has $2l + 1$ orbitals and a shell has $n^2$ orbitals and at most $2n^2$ electrons;
- the Pauli exclusion principle, the Aufbau principle (the $n + l$ rule) and Hund's rule precisely, with the exceptions Cr and Cu and the rule for transition metal cations;
- the derivation of the Rydberg equation and of the ionisation energy of hydrogen from $E_n$;
- the uncertainty principle, the meaning of $|\psi|^2$ and why an orbital is not an orbit;
- the number of nodes of an orbital: $n - 1$ in total, of which $l$ are angular and $n - l - 1$ radial.

### Task 1

A hydrogen atom in its ground state absorbs a photon with a wavelength of $97.25\,\mathrm{nm}$. (a) To which level does the electron pass? (b) How many different spectral lines can the atom emit on returning to the ground state, and which of them are in the visible part of the spectrum ($400$–$700\,\mathrm{nm}$)? Calculate their wavelengths. (c) What is the longest wavelength of light that can still ionise the atom from the excited state in (a)? $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$, $c = 2.998 \cdot 10^8\,\mathrm{m/s}$, $E_n = -2.179 \cdot 10^{-18}\,\mathrm{J}/n^2$.

**Rešitev:**

1. Photon energy: $\Delta E = hc/\lambda = 6.626 \cdot 10^{-34} \cdot 2.998 \cdot 10^8/(97.25 \cdot 10^{-9})\,\mathrm{J} = 2.043 \cdot 10^{-18}\,\mathrm{J}$.
2. From $\Delta E = 2.179 \cdot 10^{-18}\,\mathrm{J}\,(1 - 1/n^2)$: $1/n^2 = 1 - 2.043/2.179 = 0.062$, $n^2 \approx 16$, so $n = 4$.
3. From level $4$, transitions between every pair of levels $1$–$4$ are possible: $\binom{4}{2} = 6$ lines ($4\to3$, $4\to2$, $4\to1$, $3\to2$, $3\to1$, $2\to1$).
4. Transitions to $n = 1$ have $\Delta E \ge 1.634 \cdot 10^{-18}\,\mathrm{J}$ ($\lambda \le 122\,\mathrm{nm}$, ultraviolet), while $4 \to 3$ has $\lambda = 1875\,\mathrm{nm}$ (infrared); only the two lines to $n = 2$ are visible.
5. $4 \to 2$: $\Delta E = 2.179 \cdot 10^{-18}\,(\tfrac14 - \tfrac1{16})\,\mathrm{J} = 4.086 \cdot 10^{-19}\,\mathrm{J}$, $\lambda = 1.986 \cdot 10^{-25}/4.086 \cdot 10^{-19}\,\mathrm{m} = 486\,\mathrm{nm}$ (blue-green).
6. $3 \to 2$: $\Delta E = 3.026 \cdot 10^{-19}\,\mathrm{J}$, $\lambda = 656\,\mathrm{nm}$ (red).
7. Ionisation from $n = 4$: $\Delta E = 2.179 \cdot 10^{-18}/16\,\mathrm{J} = 1.3619 \cdot 10^{-19}\,\mathrm{J}$, $\lambda_\mathrm{max} = 1.9865 \cdot 10^{-25}/1.3619 \cdot 10^{-19}\,\mathrm{m} = 1.459 \cdot 10^{-6}\,\mathrm{m}$; a longer wavelength has too little energy.
8. Answer: the electron passes to $n = 4$; $6$ lines are possible, the visible ones are $486\,\mathrm{nm}$ and $656\,\mathrm{nm}$; light with $\lambda \le 1459\,\mathrm{nm}$ can still ionise the atom.

### Task 2

State the Pauli exclusion principle precisely and, from it and the allowed values of the quantum numbers, prove that a shell with principal quantum number $n$ takes at most $2n^2$ electrons. Discuss, with reasons, whether a $3f$ orbital exists, and how many electrons in an atom can have both $n = 4$ and $m_l = -2$.

**Rešitev:**

1. The principle: no two electrons in an atom have the same four quantum numbers $(n, l, m_l, m_s)$.
2. For a given $l$, $m_l = -l, \dots, +l$, which is $2l + 1$ orbitals; for a given $n$, $l = 0, \dots, n-1$.
3. Orbitals in the shell: $\sum_{l=0}^{n-1}(2l + 1) = n(n-1) + n = n^2$.
4. In each orbital $n$, $l$, $m_l$ are fixed and $m_s = \pm\tfrac12$ has two values, so by the Pauli principle there are at most $2$ electrons; the shell takes $2n^2$ electrons.
5. For $f$, $l = 3$, but for $n = 3$ we have $l \le 2$, so a $3f$ orbital does not exist.
6. $m_l = -2$ requires $l \ge 2$; for $n = 4$ these are $l = 2$ ($4d$) and $l = 3$ ($4f$): two orbitals, each with at most two electrons.
7. Answer: the shell takes $2n^2$ electrons; $3f$ does not exist; there can be at most $4$ electrons with $n = 4$ and $m_l = -2$.

## Drugače: Na sliki

You can remember the order in which subshells are filled with a diagonal diagram: read the subshells, arranged in rows by $n$, along the diagonals from top right to bottom left.

:::risba skica
opis: Diagonal diagram of subshell filling. In rows from top to bottom are the subshells by principal quantum number: 1s; 2s 2p; 3s 3p 3d; 4s 4p 4d 4f; 5s 5p 5d 5f; 6s 6p 6d; 7s 7p. Slanting arrows run from top right to bottom left and connect in order: 1s; 2s; 2p 3s; 3p 4s; 3d 4p 5s; 4d 5p 6s; 4f 5d 6p 7s; 5f 6d 7p.
območje: 0,5; 0 .. 9,5; 8
puščica: 2,9; 7,45 -> 1,1; 6,55 | | | siva
puščica: 2,9; 6,45 -> 1,1; 5,55 | | | siva
puščica: 4,9; 6,45 -> 1,1; 4,55 | | | siva
puščica: 4,9; 5,45 -> 1,1; 3,55 | | | siva
puščica: 6,9; 5,45 -> 1,1; 2,55 | | | siva
puščica: 6,9; 4,45 -> 1,1; 1,55 | | | siva
puščica: 8,9; 4,45 -> 1,1; 0,55 | | | siva
puščica: 8,9; 3,45 -> 3,1; 0,55 | | | siva
napis: 2; 7 | 1s | sredina
napis: 2; 6 | 2s | sredina
napis: 4; 6 | 2p | sredina
napis: 2; 5 | 3s | sredina
napis: 4; 5 | 3p | sredina
napis: 6; 5 | 3d | sredina
napis: 2; 4 | 4s | sredina
napis: 4; 4 | 4p | sredina
napis: 6; 4 | 4d | sredina
napis: 8; 4 | 4f | sredina
napis: 2; 3 | 5s | sredina
napis: 4; 3 | 5p | sredina
napis: 6; 3 | 5d | sredina
napis: 8; 3 | 5f | sredina
napis: 2; 2 | 6s | sredina
napis: 4; 2 | 6p | sredina
napis: 6; 2 | 6d | sredina
napis: 2; 1 | 7s | sredina
napis: 4; 1 | 7p | sredina
podnapis: Order: 1s, 2s, 2p 3s, 3p 4s, 3d 4p 5s, 4d 5p 6s, 4f 5d 6p 7s, 5f 6d 7p
:::

## Drugače: Uporaba v stroki

**Atomic spectrometry.** Analytical laboratories use **atomic absorption spectrometry** (AAS) to determine, for example, lead in drinking water. A hollow-cathode lamp made of the element sought emits its lines, which only atoms of that element absorb; the measurement is therefore selective.

**Magnetic properties.** The number of unpaired electrons ($\mathrm{Fe^{2+}}$ $4$, $\mathrm{Fe^{3+}}$ $5$) is determined by measuring the magnetic susceptibility or by **EPR**.

## Drugače: Korak za korakom s številkami

Calculate the ionisation energy of hydrogen in $\mathrm{kJ/mol}$. Use $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$.

1. **Ionisation** means the transition from $n = 1$ to $n = \infty$: $\Delta E = 0 - E_1 = 2.179 \cdot 10^{-18}\,\mathrm{J}$ per atom.
2. **Per mole:** $2.179 \cdot 10^{-18}\,\mathrm{J} \cdot 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}} = 1.312 \cdot 10^{6}\,\mathrm{J/mol} = 1312\,\mathrm{kJ/mol}$, equal to the measured value.

## Drugače: Bolj natančno

**The Schrödinger equation.** For an electron in the potential of the nucleus we solve the stationary equation $\hat H\psi = E\psi$, where

$$\hat H = -\frac{\hbar^2}{2m_e}\nabla^2 - \frac{Ze^2}{4\pi\varepsilon_0 r}.$$

Since the potential depends only on $r$, we separate the solution in spherical coordinates: $\psi_{nlm_l}(r, \theta, \varphi) = R_{nl}(r)\,Y_{l}^{m_l}(\theta, \varphi)$. The quantum numbers follow from the boundary conditions that $\psi$ is finite, single-valued and normalised ($\int |\psi|^2\,\mathrm{d}V = 1$). The angular part gives the conditions $l = 0, 1, 2, \dots$ and $|m_l| \le l$, and the radial part gives $n \ge l + 1$. The energy of a hydrogen-like atom is

$$E_n = -\frac{m_e e^4 Z^2}{8\varepsilon_0^2 h^2 n^2},$$

which for $Z = 1$ gives $-2.179 \cdot 10^{-18}\,\mathrm{J}/n^2$. In hydrogen the energy depends only on $n$ (the $2s$ and $2p$ orbitals are degenerate).

**Many-electron atoms.** With several electrons, to an approximation each electron feels an **effective nuclear charge** $Z_\mathrm{eff} = Z - S$, where $S$ describes the shielding by the inner electrons. An $s$ electron penetrates closer to the nucleus than $p$ or $d$ with the same $n$, so it feels a larger $Z_\mathrm{eff}$ and has a lower energy. Hence the splitting $2s < 2p$ and the $n + l$ rule. In potassium $4s$ is below $3d$; but as $Z$ increases along the transition metal series, $3d$ drops below $4s$, so the cations lose the $4s$ electrons first.

**Spin and the Pauli principle.** The Pauli principle is a consequence of the more general requirement that the wave function of a system of electrons is **antisymmetric** under the exchange of two electrons. Hund's rule comes from the exchange energy: electrons with parallel spins are close together less often and repel each other less.

## Preveri se

? What is the maximum number of electrons that the $4f$ subshell can take?
- $7$
~ Seven is the number of $f$ orbitals; two electrons go into each.
+ $14$
- $10$
~ Ten electrons is the capacity of a $d$ subshell ($l = 2$); for $f$, $l = 3$.
> For $f$, $l = 3$, so there are $2l + 1 = 7$ orbitals with two electrons in each: $14$. Seven is the number of orbitals, and ten applies to a $d$ subshell.

? Which combination of quantum numbers $(n, l, m_l, m_s)$ is **not** allowed?
- $(2, 1, -1, +\tfrac12)$
~ This one is allowed: $l = 1 \le n - 1$ and $m_l = -1$ is between $-1$ and $+1$ (a $2p$ orbital).
- $(3, 2, 2, -\tfrac12)$
~ This one is allowed: for $l = 2$, $m_l$ may go up to $+2$ (a $3d$ orbital); the limit for $m_l$ is $l$, not $l - 1$.
+ $(2, 2, 0, +\tfrac12)$
> The azimuthal quantum number is at most $n - 1$. For $n = 2$, $l$ can only be $0$ or $1$, so there is no $2d$ orbital.

? What is the electron configuration of chromium ($Z = 24$) in the ground state?
- $[\mathrm{Ar}]\,3d^4\,4s^2$
~ This is what the $n + l$ rule gives, but chromium is an exception: one electron moves from $4s$ to $3d$, because the half-filled subshell $3d^5$ is more stable.
+ $[\mathrm{Ar}]\,3d^5\,4s^1$
- $[\mathrm{Ar}]\,3d^6$
~ The number of electrons is right, but $4s$ in the atom is not empty; a configuration without $4s$ applies to ions, not to a neutral atom.
> Chromium is an exception: the configuration with a half-filled subshell $3d^5$ and six unpaired electrons has a lower energy than $3d^4\,4s^2$.

? How many unpaired electrons does a nitrogen atom ($1s^2\,2s^2\,2p^3$) have?
- $1$
~ That is the result if we pair the first two $2p$ electrons in one orbital ($[\uparrow\downarrow][\uparrow][\ ]$); by Hund's rule one electron first goes into each orbital.
- $2$
~ Oxygen ($2p^4$) has two unpaired electrons; in $2p^3$ there are three orbitals and three electrons, so there is no pair.
+ $3$
> By Hund's rule the three $2p$ electrons each occupy their own orbital with parallel spins, so all three are unpaired.

? A student determines the configuration of the ion $\mathrm{Mn^{2+}}$ ($Z = 25$): (1) the ion has $25 - 2 = 23$ electrons; (2) the atom is $[\mathrm{Ar}]\,3d^5\,4s^2$; (3) the ion is $[\mathrm{Ar}]\,3d^3\,4s^2$; (4) the ion has $3$ unpaired electrons. In which step is the first mistake?
- step (1)
~ This one is correct: a cation with charge $2+$ has two electrons fewer than the atom.
- step (2)
~ This one is correct: manganese is not an exception like chromium, and the $n + l$ rule gives $3d^5\,4s^2$.
+ step (3)
- step (4)
~ From $3d^3$ there really are $3$ unpaired electrons; the mistake is earlier, in the wrong configuration of the ion.
> A transition metal cation loses the $4s$ electrons first, so $\mathrm{Mn^{2+}}$ is $[\mathrm{Ar}]\,3d^5$ with five unpaired electrons. Step (4) calculates correctly but from the wrong configuration, so its result is wrong too.

:::simboli
E_n | energy of the electron at the n-th level | E_n = -\frac{2.179 \cdot 10^{-18}\,\mathrm{J}}{n^2} | J | for the hydrogen atom
n | principal quantum number | | – | n = 1, 2, 3, …
l | azimuthal (orbital) quantum number | | – | l = 0, …, n − 1
m_l | magnetic quantum number | | – | m_l = −l, …, +l
s | s subshell | | | l = 0, one orbital
p | p subshell | | | l = 1, three orbitals
d | d subshell | | | l = 2, five orbitals
f | f subshell | | | l = 3, seven orbitals
\hat H | Hamiltonian operator (energy operator) | | J | in the Schrödinger equation Ĥψ = Eψ
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J s
h | Planck constant | | J s | 6{,}626 · 10⁻³⁴ J s
c | speed of light in vacuum | | m/s | 2{,}998 · 10⁸ m/s
\lambda | wavelength of the photon | \lambda = \frac{hc}{\Delta E} | m
R_\mathrm{H} | Rydberg constant for hydrogen | R_\mathrm{H} = \frac{2.179 \cdot 10^{-18}\,\mathrm{J}}{hc} | m⁻¹ | 1{,}097 · 10⁷ m⁻¹
m_e | mass of the electron | | kg | 9.109 · 10⁻³¹ kg
Z | atomic number (number of protons) | | –
e | elementary charge | | C | 1{,}602 · 10⁻¹⁹ C
\varepsilon_0 | vacuum permittivity | | F/m | 8{,}854 · 10⁻¹² F/m
r | distance of the electron from the nucleus | | m
:::
