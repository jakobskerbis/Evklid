---
izvirnik: 22807e75fffe
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You can warm yourself by a radiator all afternoon without it burning you, yet half an hour of midday sun can redden your skin. The radiator transfers a lot of energy to the skin, but in tiny portions. Ultraviolet light brings portions each of which is on its own large enough to damage a DNA molecule in a skin cell. What counts, then, is the size of one portion, not the total power. This portion is the **photon**.

Classical physics could not explain why light knocks electrons out of a metal only at a sufficiently short wavelength, why rarefied hydrogen glows only in a few colours and why atoms are stable. The answers led to **quantum physics**, without which we cannot understand spectroscopy, photosynthesis, the electron microscope or the structure of the periodic table.

The path leads from the **photon** and the **photoelectric effect** through the **de Broglie wavelength** of particles to the **energy levels** of the atom, using hydrogen as the example.

## Razlaga

### First, one photon: why UV burns and a radiator does not

Let us take ultraviolet UV-B light with a wavelength of $300\,\mathrm{nm}$. Its frequency is $\nu = c/\lambda = 3.00 \cdot 10^8/3.00 \cdot 10^{-7}\,\mathrm{Hz} = 1.00 \cdot 10^{15}\,\mathrm{Hz}$, and one portion of energy is the product of the frequency and the Planck constant $h$ (we introduce it more precisely below): $h\nu = 6.626 \cdot 10^{-34} \cdot 1.00 \cdot 10^{15}\,\mathrm{J} \approx 6.6 \cdot 10^{-19}\,\mathrm{J} \approx 4.1\,\mathrm{eV}$. This is enough to break or rearrange a chemical bond in DNA. The infrared radiation of a radiator has a wavelength of about $10\,\mu\mathrm{m}$, so its portion is more than thirty times smaller, about $0.12\,\mathrm{eV}$, and only heats the molecules. The general rule follows from this example.

**1. The photon.** Light of frequency $\nu$ exchanges energy with matter in portions, **photons**, with energy

$$W_f = h\nu = \frac{hc}{\lambda},$$

where $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$ is the **Planck constant**. A photon has no mass, but it does have momentum

$$p = \frac{h}{\lambda} = \frac{W_f}{c}.$$

*Derivation:* according to the special theory of relativity, $W^2 = p^2c^2 + m^2c^4$ holds for every particle; for a particle without mass $W = pc$, so $p = h\nu/c = h/\lambda$.

It is convenient to calculate in electronvolts: $hc \approx 1240\,\mathrm{eV\,nm}$, so a photon with wavelength $\lambda$ (in nanometres) has the energy $W_f \approx 1240/\lambda\,\mathrm{eV}$. Visible light ($400$ to $700\,\mathrm{nm}$) has photons with energies from approximately $3.1$ to $1.8\,\mathrm{eV}$, which is just the order of the energies of chemical bonds and electronic transitions in molecules. A beam of light with power $P$ delivers $P/W_f$ photons per second.

### The photoelectric effect: one photon, one electron

**2. The photoelectric effect.** When we shine light on a clean metal surface, the light can knock out electrons. Experiments show that:

- electrons emerge only if the frequency of the light is greater than the **threshold frequency** $\nu_0$, which is characteristic of the metal; below it there are none, whatever the intensity of the light;
- the maximum kinetic energy of the ejected electrons increases linearly with the frequency and **does not depend on the intensity** of the light;
- the intensity of the light determines only the **number** of electrons ejected per second (the current);
- the electrons emerge immediately, without delay.

The classical wave picture does not explain this: according to it, stronger light would give the electrons more energy, there would be no threshold frequency, and in weak light an electron would emerge only after a delay, once it had collected enough energy. Einstein proposed that one photon transfers all its energy to one electron. The **work function** $A_i$ is the least work needed to remove an electron from the metal. The electron uses it up in escaping, and the rest of the photon's energy is its kinetic energy; this is largest for the electrons that are most weakly bound:

$$W_{k,\max} = h\nu - A_i.$$

Since the kinetic energy cannot be negative, the photoelectric effect occurs exactly when $h\nu \ge A_i$, that is, above the **threshold frequency** $\nu_0 = A_i/h$ or below the threshold wavelength $\lambda_0 = hc/A_i$. For typical metals the work function is $2$ to $5\,\mathrm{eV}$. We measure the maximum kinetic energy with the **stopping voltage** $U_z$: this is the voltage at which even the fastest electrons do not reach the opposite electrode, $e_0U_z = W_{k,\max}$. From Einstein's equation it follows that $U_z = (h/e_0)\,\nu - A_i/e_0$: the graph of $U_z$ against $\nu$ is a straight line with gradient $h/e_0$ that intersects the vertical axis at $-A_i/e_0$, which was one of the first accurate ways of measuring the Planck constant.

:::premisli
We illuminate a metal with a threshold wavelength of $550\,\mathrm{nm}$ first with very weak blue light and then with very strong red light. In which case do electrons emerge?
---
Only with the weak blue light. One photon transfers its energy to one electron; a blue photon has enough energy, a red one does not. No number of red photons helps, because an electron does not add up the energies of several photons.
:::

### Particles as waves

**3. The de Broglie wavelength.** If light has the properties of particles, perhaps particles have the properties of waves. De Broglie proposed that a particle with momentum $p$ has an associated wavelength

$$\lambda = \frac{h}{p} = \frac{h}{mv}.$$

For a non-relativistic particle ($W_k \ll mc^2$; for the electron $mc^2 = 511\,\mathrm{keV}$) with kinetic energy $W_k$ we have $W_k = p^2/(2m)$, so $p = \sqrt{2mW_k}$. An electron accelerated from rest through a voltage $U$ receives work $e_0U$ from the field, so $W_k = e_0U$ and

$$\lambda = \frac{h}{\sqrt{2m_ee_0U}} \approx \frac{1.23\,\mathrm{nm}}{\sqrt{U/\mathrm{V}}}.$$

At $U = 100\,\mathrm{V}$ we have $\lambda \approx 0.12\,\mathrm{nm}$, which is comparable with the distances between atoms in a crystal. Davisson and Germer confirmed this by the diffraction of electrons on a nickel crystal. For everyday objects the wavelength is immeasurably small, so we do not notice wave properties.

:::premisli
A proton and an electron have the same kinetic energy. Which has the longer de Broglie wavelength?
---
The electron. At the same kinetic energy $p = \sqrt{2mW_k}$ is smaller for a smaller mass, so $\lambda = h/p$ is longer. The proton is about $1836$ times heavier, so its wavelength is about $\sqrt{1836} \approx 43$ times shorter.
:::

### From lines in the spectrum to the levels of the atom

**4. The energy levels of the atom.** When an electric current passes through rarefied hydrogen in a glass tube, the gas does not glow in a rainbow of colours but only in a few sharp lines; the strongest visible one is red at $656\,\mathrm{nm}$. All the atoms of a gas behave in this way: they emit and absorb light only at particular wavelengths, so the spectrum is a **line spectrum**. The explanation is that an electron in an atom can have only certain energies, the **energy levels** $W_1 < W_2 < W_3 < \dots$ When an electron passes from a higher level $W_m$ to a lower one $W_n$, the atom emits a photon with energy

$$h\nu = W_m - W_n.$$

This is the law of conservation of energy for the atom and the photon (**Bohr's frequency condition**). In absorption it is the other way round: the atom absorbs only a photon whose energy is exactly equal to the difference between two levels.

**5. The hydrogen atom.** For hydrogen the levels are

$$W_n = -\frac{13.6\,\mathrm{eV}}{n^2}, \qquad n = 1, 2, 3, \dots$$

The number $n$ is the **principal quantum number**. For ions with one electron (e.g. $\mathrm{He^+}$) and atomic number $Z$ the energy of the levels is $Z^2$ times larger in absolute value. The level $n = 1$ is the **ground state**; the energy $13.6\,\mathrm{eV}$ is the **ionisation energy** of hydrogen from the ground state. The wavelengths of the lines are given by the Rydberg formula

$$\frac{1}{\lambda} = R_\infty\left(\frac{1}{n^2} - \frac{1}{m^2}\right), \qquad R_\infty = 1.097 \cdot 10^7\,\mathrm{m^{-1}}, \qquad m > n.$$

*Derivation:* from $hc/\lambda = W_m - W_n = 13.6\,\mathrm{eV}\,(1/n^2 - 1/m^2)$ it follows that $R_\infty = 13.6\,\mathrm{eV}/(hc) = 13.6/1240\,\mathrm{nm^{-1}} \approx 1.097 \cdot 10^{-2}\,\mathrm{nm^{-1}}$.

Transitions to $n = 1$ form the **Lyman series** (ultraviolet), to $n = 2$ the **Balmer series** (visible: the red line at $656\,\mathrm{nm}$, the blue-green one at $486\,\mathrm{nm}$, the violet ones at $434$ and $410\,\mathrm{nm}$), and to $n = 3$ the **Paschen series** (infrared).

**6. The Bohr model and what is correct in it.** *Bohr's postulates:* (1) the electron moves around the nucleus only in stationary circular orbits in which the angular momentum is $m_evr = n\hbar$ ($\hbar = h/2\pi$; equivalently: $n$ de Broglie wavelengths fit on the circumference), and it does not radiate while doing so; (2) in a transition between stationary states the atom emits or absorbs a photon with $h\nu = W_m - W_n$. *Derivation* (the nucleus is at rest because $m_p \gg m_e$): the Coulomb force is the centripetal force, $\frac{e_0^2}{4\pi\varepsilon_0r^2} = \frac{m_ev^2}{r}$. With $v = n\hbar/(m_er)$ we get $r_n = \frac{4\pi\varepsilon_0\hbar^2}{m_ee_0^2}\,n^2$. From the force, $W_k = \frac{1}{2}m_ev^2 = \frac{e_0^2}{8\pi\varepsilon_0r}$, and with $W_p = -\frac{e_0^2}{4\pi\varepsilon_0r}$ we get $W_n = -\frac{e_0^2}{8\pi\varepsilon_0r_n} = -\frac{m_ee_0^4}{8\varepsilon_0^2h^2}\,\frac{1}{n^2}$. These are the correct energies and radii $r_n = n^2r_1$ with $r_1 = 0.0529\,\mathrm{nm}$. Modern quantum mechanics (the Schrödinger equation) gives the same energies, but it describes the electron not by an orbit but by an **orbital**, which tells us the probability of where we will find it. In atoms with several electrons the levels also depend on other quantum numbers, which explains the structure of the periodic table.

## Rešeni primeri

### Example 1 (easier)

The laser pointer that a lecturer uses to point at structural formulas on a slide emits green light with a wavelength of $500\,\mathrm{nm}$ and a power of $1.0\,\mathrm{mW}$. What are the energy and the momentum of one photon? How many photons does the laser emit in one second?

**Podatki:** $\lambda = 500\,\mathrm{nm} = 5.00 \cdot 10^{-7}\,\mathrm{m}$, $P = 1.0\,\mathrm{mW} = 1.0 \cdot 10^{-3}\,\mathrm{W}$, $t = 1.0\,\mathrm{s}$, $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$, $c = 3.00 \cdot 10^8\,\mathrm{m/s}$, $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$
**Iščemo:** the energy of a photon $W_f$, the momentum $p$, the number of photons $N$ in one second

:::formula
$W_f = hc/\lambda$, $p = h/\lambda$, $N = Pt/W_f$
:::

**Rešitev:**

1. $W_f = 6.626 \cdot 10^{-34} \cdot 3.00 \cdot 10^8/5.00 \cdot 10^{-7}\,\mathrm{J} \approx 3.98 \cdot 10^{-19}\,\mathrm{J}$; this is the energy of one portion of light of the given wavelength.
2. In electronvolts: $W_f = 3.98 \cdot 10^{-19}/1.602 \cdot 10^{-19}\,\mathrm{eV} \approx 2.48\,\mathrm{eV}$ (check: $1240/500 = 2.48$ ✓).
3. $p = 6.626 \cdot 10^{-34}/5.00 \cdot 10^{-7}\,\mathrm{kg\,m/s} \approx 1.33 \cdot 10^{-27}\,\mathrm{kg\,m/s}$.
4. $N = 1.0 \cdot 10^{-3}\,\mathrm{J}/3.98 \cdot 10^{-19}\,\mathrm{J} \approx 2.5 \cdot 10^{15}$, because in one second the laser emits the energy $Pt$ in portions of $W_f$.
5. Answer: a photon has an energy of about $2.5\,\mathrm{eV}$ ($4.0 \cdot 10^{-19}\,\mathrm{J}$) and a momentum of $1.3 \cdot 10^{-27}\,\mathrm{kg\,m/s}$; the laser emits about $2.5 \cdot 10^{15}$ photons per second.

### Example 2

We illuminate a sodium surface with violet light of wavelength $400\,\mathrm{nm}$. The work function of sodium is $2.28\,\mathrm{eV}$. What are the maximum kinetic energy of the ejected electrons, the stopping voltage, the maximum speed of the electrons and their de Broglie wavelength? What is the threshold wavelength for sodium?

**Podatki:** $\lambda = 400\,\mathrm{nm}$, $A_i = 2.28\,\mathrm{eV}$, $hc = 1240\,\mathrm{eV\,nm}$, $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$, $m_e = 9.11 \cdot 10^{-31}\,\mathrm{kg}$, $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$
**Iščemo:** $W_{k,\max}$, $U_z$, $v_{\max}$, the wavelength of the electron $\lambda_e$, the threshold wavelength $\lambda_0$

:::formula
$W_{k,\max} = \dfrac{hc}{\lambda} - A_i$, $e_0U_z = W_{k,\max}$, $v = \sqrt{2W_k/m_e}$, $\lambda_e = \dfrac{h}{m_ev}$, $\lambda_0 = \dfrac{hc}{A_i}$
:::

**Rešitev:**

1. Photon energy: $W_f = 1240\,\mathrm{eV\,nm}/400\,\mathrm{nm} = 3.10\,\mathrm{eV}$.
2. $W_{k,\max} = 3.10 - 2.28 = 0.82\,\mathrm{eV} = 0.82 \cdot 1.602 \cdot 10^{-19}\,\mathrm{J} \approx 1.31 \cdot 10^{-19}\,\mathrm{J}$; the electron uses part of the photon's energy to escape from the metal.
3. Stopping voltage: $U_z = W_{k,\max}/e_0 = 0.82\,\mathrm{V}$, because it must stop just the fastest electrons.
4. $v_{\max} = \sqrt{2 \cdot 1.31 \cdot 10^{-19}/9.11 \cdot 10^{-31}}\,\mathrm{m/s} \approx 5.4 \cdot 10^5\,\mathrm{m/s}$; we insert the energy in joules because the mass is in kilograms.
5. $\lambda_e = 6.626 \cdot 10^{-34}/(9.11 \cdot 10^{-31} \cdot 5.37 \cdot 10^5)\,\mathrm{m} \approx 1.35 \cdot 10^{-9}\,\mathrm{m} = 1.35\,\mathrm{nm}$; the non-relativistic formula is sufficient because $v \ll c$.
6. Threshold wavelength: $\lambda_0 = 1240/2.28\,\mathrm{nm} \approx 544\,\mathrm{nm}$; light with a longer wavelength (yellow, red) does not eject electrons from sodium.
7. Answer: the fastest electrons have a kinetic energy of $0.82\,\mathrm{eV}$, the stopping voltage is $0.82\,\mathrm{V}$, the speed is about $5.4 \cdot 10^5\,\mathrm{m/s}$ and the de Broglie wavelength about $1.35\,\mathrm{nm}$; the threshold wavelength of sodium is about $544\,\mathrm{nm}$.

### Example 3 (harder)

In a tube of rarefied hydrogen all the atoms are in the ground state. We bombard the atoms with electrons accelerated from rest through a voltage of $12.5\,\mathrm{V}$ (as in the Franck–Hertz experiment). To which level do the collisions excite the atoms? Which lines does the gas emit and which of them is visible? Check the wavelength of the visible line with the Rydberg formula. What is the smallest voltage at which the blue-green line at $486\,\mathrm{nm}$ also appears?

**Podatki:** $U = 12.5\,\mathrm{V}$, initial state $n = 1$, $W_n = -13.6\,\mathrm{eV}/n^2$, $hc = 1240\,\mathrm{eV\,nm}$, $R_\infty = 1.097 \cdot 10^7\,\mathrm{m^{-1}}$
**Iščemo:** the highest excited level, the wavelengths of the emitted lines, the smallest voltage $U_4$ for the line at $486\,\mathrm{nm}$

:::formula
$W_k = e_0U$, $h\nu = W_m - W_n = 13.6\,\mathrm{eV}\left(\dfrac{1}{n^2} - \dfrac{1}{m^2}\right)$, $\lambda = \dfrac{hc}{h\nu}$
:::

**Rešitev:**

1. The electron brings a kinetic energy of $W_k = e_0U = 12.5\,\mathrm{eV}$; in a collision it transfers only the difference between two levels to the atom and keeps the rest.
2. Excitation energies from $n = 1$: $W_2 - W_1 = 13.6\,(1 - 1/4)\,\mathrm{eV} = 10.2\,\mathrm{eV}$, $W_3 - W_1 = 13.6\,(1 - 1/9)\,\mathrm{eV} \approx 12.09\,\mathrm{eV}$, $W_4 - W_1 = 13.6\,(1 - 1/16)\,\mathrm{eV} = 12.75\,\mathrm{eV}$.
3. Since $12.75\,\mathrm{eV} > 12.5\,\mathrm{eV}$, the highest accessible level is $n = 3$.
4. From $n = 3$ the atom passes to the ground state directly or via $n = 2$: the transitions $3 \to 1$, $3 \to 2$ and $2 \to 1$ give three lines.
5. $\lambda_{31} = 1240/12.09\,\mathrm{nm} \approx 103\,\mathrm{nm}$ and $\lambda_{21} = 1240/10.2\,\mathrm{nm} \approx 122\,\mathrm{nm}$ are in the Lyman series (UV).
6. $W_3 - W_2 = 13.6\,(1/4 - 1/9)\,\mathrm{eV} \approx 1.89\,\mathrm{eV}$, so $\lambda_{32} = 1240/1.889\,\mathrm{nm} \approx 656\,\mathrm{nm}$: the red line of the Balmer series (final state $n = 2$), the only visible one.
7. Check: $1/\lambda = 1.097 \cdot 10^7 \cdot (1/4 - 1/9)\,\mathrm{m^{-1}}$, $\lambda \approx 6.56 \cdot 10^{-7}\,\mathrm{m}$ ✓.
8. The line at $486\,\mathrm{nm}$ has the energy $1240/486\,\mathrm{eV} \approx 2.55\,\mathrm{eV} = 13.6\,(1/4 - 1/16)\,\mathrm{eV}$, so it is the transition $4 \to 2$. We must excite $n = 4$, so $e_0U_4 \ge 12.75\,\mathrm{eV}$ and $U_4 = 12.75\,\mathrm{V}$.
9. Answer: the electrons excite the atoms at most to $n = 3$; the gas emits three lines, $103\,\mathrm{nm}$ and $122\,\mathrm{nm}$ in the UV and the visible red one at $656\,\mathrm{nm}$. For the blue-green line the voltage must be at least $12.75\,\mathrm{V}$.

### Example 4: your turn

We illuminate an unknown metal with ultraviolet light of wavelength $300\,\mathrm{nm}$. The current of ejected electrons ceases at a stopping voltage of $2.00\,\mathrm{V}$. What are the work function of the metal and its threshold wavelength? Would red light with a wavelength of $650\,\mathrm{nm}$ also eject electrons?

**Podatki:** $\lambda = 300\,\mathrm{nm}$, $U_z = 2.00\,\mathrm{V}$, $hc = 1240\,\mathrm{eV\,nm}$, red light $\lambda_r = 650\,\mathrm{nm}$
**Iščemo:** the work function $A_i$, the threshold wavelength $\lambda_0$, whether red light ejects electrons

:::formula
$W_{k,\max} = \dfrac{hc}{\lambda} - A_i$, $e_0U_z = W_{k,\max}$, $\lambda_0 = \dfrac{hc}{A_i}$
:::

**Rešitev:**

1. Photon energy: $W_f = 1240\,\mathrm{eV\,nm}/300\,\mathrm{nm} \approx 4.13\,\mathrm{eV}$; we leave the wavelength in nanometres because $hc$ is in $\mathrm{eV\,nm}$.
2. Maximum kinetic energy: $W_{k,\max} = e_0U_z = 2.00\,\mathrm{eV}$, because the stopping voltage just stops the fastest electrons (a charge $e_0$ at a voltage of $2.00\,\mathrm{V}$ gives $2.00\,\mathrm{eV}$).
3. Now calculate the work function and the threshold wavelength yourself and compare the latter with $650\,\mathrm{nm}$.

:::premisli
What are $A_i$ and $\lambda_0$, and does red light eject electrons?
---
$A_i = W_f - W_{k,\max} \approx 4.13 - 2.00 = 2.13\,\mathrm{eV}$, $\lambda_0 = 1240/2.133\,\mathrm{nm} \approx 581\,\mathrm{nm}$. Red light has a longer wavelength than the threshold one and its photons have too little energy ($1240/650 \approx 1.9\,\mathrm{eV}$), so it does not eject electrons, whatever its intensity.
:::

## Pogoste napake

- **Intensity and the energy of the electrons.** Stronger light of the same colour ejects **more** electrons, not faster ones.
- **Kinetic energy and the work function.** Subtract the work function; if $h\nu < A_i$ there is no photoelectric effect, and the kinetic energy cannot be negative.
- **Mixing the units eV and J.** In $v = \sqrt{2W_k/m}$ and $\lambda = h/p$ the energy must be in joules.
- **De Broglie with the speed of light.** For a particle with mass, $\lambda = h/(mv)$ holds, not $\lambda = c/\nu$. The formula $W = hc/\lambda$ holds only for photons.
- **The sign of energy levels.** The energy of a free electron at rest is zero, so the levels are negative; a larger $n$ means a larger energy.
- **The absorption spectrum is the same as the emission spectrum.** In a cold gas almost all the atoms are in the ground state, so they absorb only photons with energy $W_m - W_1$ (for hydrogen, the Lyman series). A hot gas also emits the Balmer series.

## Povzetek

- Photon: $W_f = h\nu = hc/\lambda$, $p = h/\lambda$; $hc \approx 1240\,\mathrm{eV\,nm}$.
- Photoelectric effect: $W_{k,\max} = h\nu - A_i$, threshold frequency $\nu_0 = A_i/h$, stopping voltage $e_0U_z = W_{k,\max}$; the intensity of the light affects only the number of electrons.
- De Broglie wavelength: $\lambda = h/p = h/\sqrt{2mW_k}$; electron at a voltage $U$: $\lambda \approx 1.23\,\mathrm{nm}/\sqrt{U/\mathrm{V}}$.
- Energy levels: an atom emits or absorbs a photon with $h\nu = W_m - W_n$; the spectrum is a line spectrum.
- Hydrogen: $W_n = -13.6\,\mathrm{eV}/n^2$; Lyman series ($n = 1$, UV), Balmer series ($n = 2$, visible), Paschen series ($n = 3$, IR).

## Za izpit

You must be able to state:

- the definition of the photon, $W_f = h\nu$, $p = h/\lambda$ and the derivation of the momentum from $W = pc$;
- the experimental facts of the photoelectric effect, why the wave picture does not explain them, Einstein's equation with the threshold frequency, and how we obtain $h$ and $A_i$ from the straight line $U_z(\nu)$;
- the de Broglie hypothesis and the derivation of $\lambda = h/\sqrt{2m_ee_0U}$ with the condition $W_k \ll mc^2$;
- Bohr's postulates, the derivation of $r_n$ and $W_n$ for hydrogen and of the Rydberg formula;
- why the spectrum of atoms is a line spectrum and why cold hydrogen absorbs only the Lyman series.

### Problem 1

Light from a hydrogen spectral lamp falls on a potassium photocathode with a work function of $2.30\,\mathrm{eV}$. The lamp emits the Balmer lines from the transitions from $m = 3, 4, 5, 6$ to $n = 2$. Which lines eject electrons, what is the measured stopping voltage, and what is the de Broglie wavelength of the fastest electrons? What would the stopping voltage be if the lamp emitted all the way to the limit of the Balmer series? $hc = 1240\,\mathrm{eV\,nm}$, $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$, $m_e = 9.11 \cdot 10^{-31}\,\mathrm{kg}$, $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$.

**Rešitev:**

1. The photon energies are $W_m - W_2 = 13.6\,(1/4 - 1/m^2)\,\mathrm{eV}$: for $m = 3$ $1.89\,\mathrm{eV}$ ($656\,\mathrm{nm}$), for $m = 4$ $2.55\,\mathrm{eV}$ ($486\,\mathrm{nm}$), for $m = 5$ $2.86\,\mathrm{eV}$ ($434\,\mathrm{nm}$), for $m = 6$ $3.02\,\mathrm{eV}$ ($410\,\mathrm{nm}$).
2. The threshold wavelength of potassium: $\lambda_0 = 1240/2.30\,\mathrm{nm} \approx 539\,\mathrm{nm}$. Electrons are ejected by the lines at $486$, $434$ and $410\,\mathrm{nm}$; the red one at $656\,\mathrm{nm}$ does not eject them, whatever its intensity, because one photon transfers its energy to one electron.
3. The stopping voltage is determined by the fastest electrons, that is, by the photons with the largest energy ($410\,\mathrm{nm}$): $W_{k,\max} = 3.02 - 2.30 = 0.72\,\mathrm{eV}$, $U_z = 0.72\,\mathrm{V}$.
4. Momentum: $p = \sqrt{2m_eW_{k,\max}} = \sqrt{2 \cdot 9.11 \cdot 10^{-31} \cdot 0.72 \cdot 1.602 \cdot 10^{-19}}\,\mathrm{kg\,m/s} \approx 4.58 \cdot 10^{-25}\,\mathrm{kg\,m/s}$; we have converted the energy to joules.
5. $\lambda_e = h/p = 6.626 \cdot 10^{-34}/4.58 \cdot 10^{-25}\,\mathrm{m} \approx 1.45 \cdot 10^{-9}\,\mathrm{m}$ (check: $1.23/\sqrt{0.72}\,\mathrm{nm} \approx 1.45\,\mathrm{nm}$ ✓).
6. The limit of the Balmer series is the transition from $m \to \infty$ to $n = 2$; the photon carries $3.40\,\mathrm{eV}$, which is also the ionisation energy from $n = 2$, and has $\lambda_{\infty 2} = 1240/3.40\,\mathrm{nm} \approx 365\,\mathrm{nm}$ (near UV).
7. Then we would have $W_{k,\max} = 3.40 - 2.30 = 1.10\,\mathrm{eV}$ and $U_z = 1.10\,\mathrm{V}$.
8. Answer: electrons are ejected by the lines at $486$, $434$ and $410\,\mathrm{nm}$; the stopping voltage is $0.72\,\mathrm{V}$ and the wavelength of the fastest electrons about $1.45\,\mathrm{nm}$. With all the lines up to the series limit at $365\,\mathrm{nm}$ the stopping voltage would be $1.10\,\mathrm{V}$.

### Problem 2

State Bohr's postulates precisely. From them derive the radii of the orbits and the energies of the levels of the hydrogen atom, calculate the energy of the ground state from the constants and derive the Rydberg formula. Justify why the ionisation energy of hydrogen from the ground state is $13.6\,\mathrm{eV}$. Use $m_e = 9.11 \cdot 10^{-31}\,\mathrm{kg}$, $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{C}$, $\varepsilon_0 = 8.85 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$, $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$.

**Rešitev:**

1. The postulates: (1) the electron moves only in stationary circular orbits with angular momentum $m_evr = n\hbar$, $n = 1, 2, \dots$, and does not radiate in them; (2) in a transition from a state with energy $W_m$ to a state with $W_n$ it emits a photon with $h\nu = W_m - W_n$, and in absorption the reverse.
2. The nucleus is at rest ($m_p \gg m_e$) and the Coulomb force is the centripetal force: $\dfrac{e_0^2}{4\pi\varepsilon_0r^2} = \dfrac{m_ev^2}{r}$.
3. From postulate (1), $v = n\hbar/(m_er)$; we substitute and get $\dfrac{e_0^2}{4\pi\varepsilon_0} = \dfrac{n^2\hbar^2}{m_er}$, so $r_n = \dfrac{4\pi\varepsilon_0\hbar^2}{m_ee_0^2}\,n^2 = n^2 \cdot 0.0529\,\mathrm{nm}$.
4. From step 2, $W_k = \tfrac{1}{2}m_ev^2 = \dfrac{e_0^2}{8\pi\varepsilon_0r}$, and the potential energy is $W_p = -\dfrac{e_0^2}{4\pi\varepsilon_0r}$; together $W_n = -\dfrac{e_0^2}{8\pi\varepsilon_0r_n} = -\dfrac{m_ee_0^4}{8\varepsilon_0^2h^2}\,\dfrac{1}{n^2}$.
5. Numerically: $\dfrac{m_ee_0^4}{8\varepsilon_0^2h^2} = \dfrac{9.11 \cdot 10^{-31} \cdot (1.602 \cdot 10^{-19})^4}{8 \cdot (8.85 \cdot 10^{-12})^2 \cdot (6.626 \cdot 10^{-34})^2}\,\mathrm{J} \approx 2.18 \cdot 10^{-18}\,\mathrm{J} \approx 13.6\,\mathrm{eV}$.
6. By postulate (2), $hc/\lambda = W_m - W_n = 13.6\,\mathrm{eV}\,(1/n^2 - 1/m^2)$ for $m > n$, which is the Rydberg formula with $R_\infty = 13.6\,\mathrm{eV}/(hc) \approx 1.097 \cdot 10^7\,\mathrm{m^{-1}}$.
7. Ionisation from the ground state is the transition from $W_1 = -13.6\,\mathrm{eV}$ to $W_\infty = 0$ (a free electron at rest), so an energy of $13.6\,\mathrm{eV}$ is needed.
8. Answer: $r_n = n^2 \cdot 0.0529\,\mathrm{nm}$, $W_n = -13.6\,\mathrm{eV}/n^2$, $1/\lambda = R_\infty(1/n^2 - 1/m^2)$ with $R_\infty \approx 1.097 \cdot 10^7\,\mathrm{m^{-1}}$; the ionisation energy is $-W_1 = 13.6\,\mathrm{eV}$.

## Drugače: Na sliki

The energy levels of hydrogen (not to scale):

:::risba skica
opis: The energy levels of hydrogen as horizontal lines, from bottom to top: n = 1 at −13.6 eV (ground state), n = 2 at −3.40 eV, n = 3 at −1.51 eV, n = 4 at −0.85 eV and n = ∞ at 0 eV (ionisation). Downward arrows show the transitions: from 3 to 2 it emits 656 nm, from 4 to 2 it emits 486 nm (both Balmer series), from 2 to 1 it emits 122 nm (Lyman alpha). The spacings are not to scale.
območje: 0; -4,6 .. 12; 8,8
črta: 2,9; 7,6 -> 7,6; 7,6 | črtkano
črta: 2,9; 6,6 -> 7,6; 6,6
črta: 2,9; 5,6 -> 7,6; 5,6
črta: 2,9; 3,6 -> 7,6; 3,6
črta: 2,9; -3,4 -> 7,6; -3,4 | debelo
napis: 2,7; 7,6 | 0.00 eV | levo
napis: 2,7; 6,6 | −0.85 eV | levo
napis: 2,7; 5,6 | −1.51 eV | levo
napis: 2,7; 3,6 | −3.40 eV | levo
napis: 2,7; -3,4 | −13.6 eV | levo
napis: 7,8; 7,6 | n = ∞ | desno
napis: 7,8; 6,6 | n = 4 | desno
napis: 7,8; 5,6 | n = 3 | desno
napis: 7,8; 3,6 | n = 2 | desno
napis: 7,8; -3,4 | n = 1 | desno
napis: 5,25; 7,6 | ionisation | nad
napis: 5,25; -3,4 | ground state | pod
puščica: 4; 5,6 -> 4; 3,6 | 656 nm | levo | rdeča
puščica: 6,4; 6,6 -> 6,4; 3,6 | | | modra
napis: 6,6; 4,5 | 486 nm | desno | modra
puščica: 5,2; 3,6 -> 5,2; -3,4 | 122 nm (Lyman α) | desno
podnapis: The transitions to n = 2 (656 nm and 486 nm) belong to the Balmer series
:::

As $n$ increases, the levels crowd together towards zero; the length of an arrow is the energy of the emitted photon.

The photoelectric effect on a graph: $W_{k,\max}(\nu)$ is a straight line with gradient $h$ that intersects the horizontal axis at $\nu_0$ and the vertical one at $-A_i$; different metals give parallel lines.

## Drugače: Uporaba v stroki

**UV–VIS spectrophotometry.** A solution absorbs only photons that correspond to transitions in its molecules (a solution of copper(II) sulfate absorbs red light, which is why it is blue). Each absorbed photon is one transition in one molecule, so the absorbance is proportional to the concentration.

**Atomic spectrometry.** Atoms in a flame or plasma absorb and, when excited, emit characteristic lines (sodium $589\,\mathrm{nm}$): AAS measures the absorption and ICP-OES the emission, and in this way they determine traces of metals.

**Electron microscopy.** Electrons accelerated through $100\,\mathrm{kV}$ have a wavelength of a few thousandths of a nanometre (with the relativistic correction), so an electron microscope resolves details below a nanometre.

**Detectors.** A photomultiplier uses the external photoelectric effect, a silicon photodiode the internal one (the photon only frees an electron within the substance so that it conducts current, and does not eject it from the substance): silicon needs photons above about $1.1\,\mathrm{eV}$, that is, below about $1100\,\mathrm{nm}$.

## Drugače: Bolj natančno

**The Bohr levels numerically.** With the constants inserted, the expressions from point 6 of the explanation give

$$r_n = \frac{4\pi\varepsilon_0\hbar^2}{m_ee_0^2}\,n^2 = n^2 \cdot 0.0529\,\mathrm{nm}, \qquad W_n = -\frac{m_ee_0^4}{8\varepsilon_0^2h^2}\,\frac{1}{n^2} = -\frac{13.6\,\mathrm{eV}}{n^2}.$$

Check for $n = 2$: the circumference is $2\pi \cdot 0.212\,\mathrm{nm} \approx 1.33\,\mathrm{nm}$ and the de Broglie wavelength of an electron with a kinetic energy of $3.40\,\mathrm{eV}$ is $0.665\,\mathrm{nm}$: exactly two fit on the circumference.

**Uncertainty.** A consequence of the wave nature of particles is **Heisenberg's uncertainty principle**: $\Delta x\,\Delta p_x \ge \hbar/2$. An electron confined to $\Delta x \approx 0.1\,\mathrm{nm}$ has $\Delta p \approx 5 \cdot 10^{-25}\,\mathrm{kg\,m/s}$ and a kinetic energy of the order of an electronvolt, so it does not fall into the nucleus.

**A particle in a box.** The simplest quantum model of energy levels: a particle of mass $m$ in a one-dimensional box of length $L$ has a standing wave with $L = n\lambda/2$. From $p = h/\lambda$ we get $W_n = \frac{p^2}{2m} = \frac{n^2h^2}{8mL^2}$. The model describes conjugated dyes: a longer chain means a smaller difference between the levels and absorption at a longer wavelength.

**The Compton effect.** When X-rays are scattered by electrons, their wavelength increases by $\Delta\lambda = \frac{h}{m_ec}(1 - \cos\vartheta)$. We obtain this from the conservation of energy and of the **momentum** of the photon $p = h/\lambda$, which proves that a photon has momentum.

## Preveri se

? What is the energy of a photon with a wavelength of $620\,\mathrm{nm}$?
- $0.50\,\mathrm{eV}$
~ You inverted the ratio: you calculated $\lambda/(hc)$; the energy of a photon is $hc/\lambda$, so it is larger at a shorter wavelength.
+ $2.0\,\mathrm{eV}$
- $1.24\,\mathrm{eV}$
~ This is $hc = 1.24\,\mathrm{eV\,\mu m}$ without dividing by the wavelength $0.62\,\mu\mathrm{m}$; a photon with a wavelength of $1000\,\mathrm{nm}$ has this energy.
> $W_f = 1240\,\mathrm{eV\,nm}/620\,\mathrm{nm} = 2.0\,\mathrm{eV}$.

? In the photoelectric effect we increase the intensity of the light while the frequency stays the same. What happens?
- The ejected electrons are faster.
~ This is the classical wave picture. Each electron receives the energy of one photon, and that depends only on the frequency.
+ There are more ejected electrons, but their maximum kinetic energy is the same.
- The threshold frequency decreases.
~ The threshold frequency $\nu_0 = A_i/h$ is a property of the metal (of the work function), not of the light.
> One photon ejects one electron, and the energy of the electron is determined by $h\nu - A_i$. A greater intensity means more photons and therefore more electrons.

? We double the speed of an electron (non-relativistically). How does its de Broglie wavelength change?
+ It is halved.
- It doubles.
~ You mixed up the proportionality: $\lambda = h/(mv)$ is inversely proportional to the speed, so a faster particle has a shorter wavelength.
- It decreases to a quarter.
~ The kinetic energy does quadruple, but the wavelength is inversely proportional to the momentum, not to the energy.
> $\lambda = h/(mv)$ is inversely proportional to the speed. It would decrease to a quarter only at four times the speed (sixteen times the kinetic energy).

? What is the energy of the photon emitted by a hydrogen atom in the transition from $n = 2$ to $n = 1$?
- $13.6\,\mathrm{eV}$
~ This is the ionisation energy, the transition from $n = 1$ to $n = \infty$; the photon carries the difference between levels $2$ and $1$.
- $3.4\,\mathrm{eV}$
~ This is the absolute value of the energy of the level $n = 2$, not the difference between the levels.
+ $10.2\,\mathrm{eV}$
> $W_2 - W_1 = -3.4\,\mathrm{eV} - (-13.6\,\mathrm{eV}) = 10.2\,\mathrm{eV}$, which corresponds to the ultraviolet line with a wavelength of about $122\,\mathrm{nm}$.

? Which series of lines in the hydrogen spectrum lies in the visible part of the spectrum?
- The Lyman series (transitions to $n = 1$)
~ You are assuming that the best-known series is also visible; transitions to the ground state have a large energy (at least $10.2\,\mathrm{eV}$), so their lines are in the ultraviolet part.
+ The Balmer series (transitions to $n = 2$)
- The Paschen series (transitions to $n = 3$)
~ You are assuming that a smaller photon energy still means visible light; transitions to $n = 3$ give photons below $1.6\,\mathrm{eV}$, which are already in the infrared part.
> The Balmer series has lines at $656$, $486$, $434$ and $410\,\mathrm{nm}$, that is, in the visible part.

:::simboli
W_f | energy of a photon | W_f = h\nu = \frac{hc}{\lambda} | J | often in eV
h | Planck constant | | J\,s | 6{,}626 · 10⁻³⁴ J s
\nu | frequency of the light | \nu = \frac{c}{\lambda} | Hz
\nu_0 | threshold frequency | \nu_0 = \frac{A_i}{h} | Hz
c | speed of light | | m/s | 3{,}00 · 10⁸ m/s
\lambda | wavelength | \lambda = \frac{h}{p} | m | hc ≈ 1240 eV nm
\lambda_e | wavelength of the electron | \lambda_e = \frac{h}{m_e v} | m
\lambda_0 | threshold wavelength | \lambda_0 = \frac{hc}{A_i} | m
p | momentum | p = \frac{h}{\lambda} | kg\,m/s
W_{k,\max} | maximum kinetic energy of the ejected electrons | W_{k,\max} = h\nu - A_i | J
W_k | kinetic energy of the particle | W_k = \frac{m v^2}{2} | J | electron accelerated through a voltage U: W_k = e₀U
A_i | work function | | J | usually in eV
m | mass of the particle | | kg | in the Rydberg formula, the quantum number of the higher level
m_e | mass of the electron | | kg | 9.11 · 10⁻³¹ kg
v | speed of the particle | v = \sqrt{\frac{2W_k}{m}} | m/s
e_0 | elementary charge | | C | 1{,}602 · 10⁻¹⁹ C
U | accelerating voltage | | V
U_z | stopping voltage | e_0U_z = W_{k,\max} | V
W_m | energy of the higher level | | J | the initial state in emission
W_n | energy of the n-th level of the hydrogen atom | W_n = -\frac{13.6\,\mathrm{eV}}{n^2} | J | usually in eV
n | principal quantum number | | – | n = 1, 2, 3, …
R_\infty | Rydberg constant | | m^{-1} | 1{,}097 · 10⁷ m⁻¹
r_n | radius of the n-th Bohr orbit | r_n = n^2 \cdot 0.0529\,\mathrm{nm} | m
\varepsilon_0 | electric constant (permittivity of free space) | | A\,s/(V\,m)
N | number of photons | N = \frac{Pt}{W_f} | –
P | power of the light beam | | W
t | time | | s
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s | ≈ 1{,}055 · 10⁻³⁴ J s
:::
