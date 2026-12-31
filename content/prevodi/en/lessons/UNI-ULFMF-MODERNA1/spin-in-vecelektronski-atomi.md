---
izvirnik: e5cda66fd333
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

“A sodium atom likes to give away an electron because it wants to have a full shell. That is why sodium is present in blood and in cells as the ion $\mathrm{Na^+}$.” This is how a classmate explained the material in biology.

Measurement says otherwise. To take an electron from an isolated sodium atom we have to supply $5.14\,\mathrm{eV}$. Chlorine returns only $3.61\,\mathrm{eV}$ when it accepts an electron. So two neutral atoms far apart are *more favourable* than a pair of ions, even though both ions would have a “full shell”. Ions form only when the energy is lowered somewhere else: by the attraction between them in a crystal, or by the water molecules around them.

Still, your classmate has noticed something real. The second electron of sodium is bound by as much as $47.3\,\mathrm{eV}$. Why such a jump? The same answer explains the periodic table, the yellow colour of a sodium flame and the splitting of lines in a magnetic field.

## Razlaga

### A pattern worth noticing

**The ionisation energy** $E_{\mathrm i}$ is the minimum energy needed to remove one electron from an isolated atom in the ground state. Look at the first twenty elements. Where are the peaks, where the drops and where the small dips?

:::risba graf
opis: The first ionisation energy of the elements from hydrogen to calcium in electronvolts. The peaks are at helium 24.6, neon 21.6 and argon 15.8. The deep drops are at lithium 5.4, sodium 5.1 and potassium 4.3. The smaller dips in the second period are at boron 8.3 and oxygen 13.6, and in the third at aluminium 6.0 and sulfur 10.4.
x: 0 .. 21 | 2 | Z
y: 0 .. 28 | 4 | ionisation energy (eV)
črta: 1; 13,60 -> 2; 24,59 -> 3; 5,39 -> 4; 9,32 -> 5; 8,30 -> 6; 11,26 -> 7; 14,53 -> 8; 13,62 -> 9; 17,42 -> 10; 21,56 -> 11; 5,14 -> 12; 7,65 -> 13; 5,99 -> 14; 8,15 -> 15; 10,49 -> 16; 10,36 -> 17; 12,97 -> 18; 15,76 -> 19; 4,34 -> 20; 6,11 | modra debelo
točka: 2; 24,59 | He | nad | modra
točka: 3; 5,39 | Li | pod | oranžna
točka: 5; 8,30 | B | pod | siva
točka: 8; 13,62 | O | pod | siva
točka: 10; 21,56 | Ne | nad | modra
točka: 11; 5,14 | Na | pod | oranžna
točka: 18; 15,76 | Ar | nad | modra
točka: 19; 4,34 | K | pod | oranžna
podnapis: Measured first ionisation energies as a function of Z
:::

The nuclear charge grows steadily, but the binding does not. After helium, neon and argon something happens that makes the next electron much more weakly bound. Let us first look for the cause of the drops, then of the dips.

### The Pauli principle at work

We describe an atom with several electrons in the **independent-electron** approximation: each electron moves in the average field of the nucleus and the other electrons, and has its own orbital with the quantum numbers $n$, $l$, $m$ and the spin $m_s$.

**The Pauli principle.** The total wave function of the electrons changes sign when any two of them are exchanged. In the independent-electron approximation, therefore, no two electrons have all four numbers $n$, $l$, $m$, $m_s$ the same.

So an orbital holds at most two electrons, with opposite spins. A **subshell** ($n$ and $l$) takes $2(2l + 1)$ of them: $\mathrm s$ two, $\mathrm p$ six, $\mathrm d$ ten, $\mathrm f$ fourteen.

Now lithium makes sense. The first two electrons occupy $1\mathrm s$, and there is no room there for the third. It has to go into the shell $n = 2$, where on average it is much farther from the nucleus. It is bound by $5.39\,\mathrm{eV}$, whereas the last remaining electron in $\mathrm{Li^{2+}}$ is bound to the nucleus by $122.5\,\mathrm{eV}$. Without the Pauli principle all the electrons would be in $1\mathrm s$, and there would be no such drops in the graph.

**The electron configuration** is a list of the occupied subshells, for example sodium $1\mathrm s^2\,2\mathrm s^2\,2\mathrm p^6\,3\mathrm s$ or, more briefly, $[\mathrm{Ne}]\,3\mathrm s$.

### Screening: how much charge an electron feels

The outer electron of sodium sees a nucleus with charge $+11e_0$, surrounded by ten other electrons. If it were outside them all the time, it would feel the charge $+e_0$. Let us compare it with hydrogen, which at $n = 3$ has the energy $-1.51\,\mathrm{eV}$.

:::risba skica
opis: The energies of the outer electron in sodium relative to the ionisation limit: 3s −5.14, 3p −3.04, 3d −1.52 electronvolts. On the right, for comparison, is the hydrogen level n = 3 at −1.51. The 3d level of sodium almost coincides with it; 3s is much lower.
območje: 0; -5,9 .. 7; 0,8
enota: 44
črta: 0,3; 0 -> 6,7; 0 | siva črtkano
napis: 3,5; 0,3 | free electron, 0 eV | sredina
črta: 0,3; -5,14 -> 1,7; -5,14 | modra debelo
črta: 2; -3,04 -> 3,4; -3,04 | oranžna debelo
črta: 3,7; -1,52 -> 5,1; -1,52 | zelena debelo
črta: 5,4; -1,51 -> 6,8; -1,51 | siva debelo
napis: 1; -4,85 | 3s | sredina
napis: 1; -5,5 | −5,14 | sredina
napis: 2,7; -2,75 | 3p | sredina
napis: 2,7; -3,4 | −3,04 | sredina
napis: 4,4; -1,23 | 3d | sredina
napis: 4,4; -1,88 | −1,52 | sredina
napis: 6,1; -1,22 | H, n = 3 | sredina
napis: 6,1; -1,88 | −1,51 | sredina
podnapis: The same n, different l: sodium and hydrogen
:::

An electron in $3\mathrm d$ hardly differs from the one in hydrogen. An electron in $3\mathrm s$ is bound three times more strongly. The reason is in the previous lesson: an orbital with a small $l$ also has peaks close to the nucleus. There the electron penetrates beneath the inner electrons and feels a larger part of the charge. In a $1/r$ potential the energies depend only on $n$; here the potential is no longer of this kind, so levels with the same $n$ separate:

$$E_{n\mathrm s} < E_{n\mathrm p} < E_{n\mathrm d}$$

How much charge the electron feels on average can be summed up in one number.

**Definition.** The **effective charge** $Z_{\mathrm{eff}}$ of an electron with binding energy $E_{\mathrm v}$ and principal quantum number $n$ is the charge with which the hydrogen formula would give the same energy:

$$Z_{\mathrm{eff}} = n\sqrt{\frac{E_{\mathrm v}}{hcR_\infty}}$$

For $3\mathrm s$, $3\mathrm p$ and $3\mathrm d$ in sodium we get $1.84$, $1.42$ and $1.00$. The difference $\sigma = Z - Z_{\mathrm{eff}}$ is called the **screening**. The literature also uses other definitions (for example Slater's rules) with different numbers, so do not mix values from different sources.

:::premisli
The second electron of sodium (from the $2\mathrm p$ subshell of the ion $\mathrm{Na^+}$) is bound by $47.3\,\mathrm{eV}$, the first, from $3\mathrm s$, by $5.14\,\mathrm{eV}$. How much of the jump is due to the lower $n$ and how much to the larger effective charge?
---
The effective charges are $2\sqrt{47.3/13.6} \approx 3.7$ and $3\sqrt{5.14/13.6} \approx 1.8$. The larger charge gives a factor of $(3.73/1.84)^2 \approx 4.1$, the lower $n$ a factor of $\frac{9}{4} = 2.25$; the product is approximately $9.2$, which is equal to $47.3/5.14$. Electrons in the same shell screen each other poorly, so the effective charge for $2\mathrm p$ is large. A “full shell” is therefore not a goal of the atom but a description of the point after which removing the next electron is very costly.
:::

### The filling order and where the rule stops

Since the energy depends on $n$ and $l$, the order is not obvious. In neutral atoms the subshells are mostly filled according to the **Madelung rule**: first those with the smaller $n + l$, and for equal $n + l$ those with the smaller $n$:

$$1\mathrm s, 2\mathrm s, 2\mathrm p, 3\mathrm s, 3\mathrm p, 4\mathrm s, 3\mathrm d, 4\mathrm p, 5\mathrm s, \dots$$

The rule is empirical. It predicts the ground-state configurations of most neutral atoms, but it is not a ladder of energies valid for every atom and ion. Let us check it on three particles with the same $19$ electrons. The last electron is outside the filled $[\mathrm{Ar}]$ core:

| particle | ground state | $E_{3\mathrm d} - E_{4\mathrm s}$ |
|---|---|---|
| $\mathrm K$ | $[\mathrm{Ar}]\,4\mathrm s$ | $+2.67\,\mathrm{eV}$ |
| $\mathrm{Ca^+}$ | $[\mathrm{Ar}]\,4\mathrm s$ | $+1.69\,\mathrm{eV}$ |
| $\mathrm{Sc^{2+}}$ | $[\mathrm{Ar}]\,3\mathrm d$ | $-3.17\,\mathrm{eV}$ |

So the statement “$4\mathrm s$ is below $3\mathrm d$” is true for potassium but not for $\mathrm{Sc^{2+}}$. As the nuclear charge increases, the $3\mathrm d$ orbital quickly contracts and its energy falls. That is why, from scandium to zinc, the ground state of the ion $\mathrm M^{2+}$ has no $4\mathrm s$ electrons: iron is $[\mathrm{Ar}]\,3\mathrm d^6\,4\mathrm s^2$, but $\mathrm{Fe^{2+}}$ is $[\mathrm{Ar}]\,3\mathrm d^6$.

Then why does neutral iron have electrons in $4\mathrm s$ at all? Because it is the energy of the *whole* atom that decides. The $3\mathrm d$ orbital is small, and the electrons in it repel each other more strongly. A configuration with two electrons in the spread-out $4\mathrm s$ can have a lower total energy, even though an individual electron in $3\mathrm d$ is bound more strongly.

Where the two options are almost equal, the rule fails. Among the first $36$ elements there are two exceptions: chromium $[\mathrm{Ar}]\,3\mathrm d^5\,4\mathrm s$ and copper $[\mathrm{Ar}]\,3\mathrm d^{10}\,4\mathrm s$. Among the heavier ones there are more; palladium, for example, has no $5\mathrm s$ electrons at all.

### The periodic table

Properties repeat because the outer configuration repeats. Two trends follow directly from the effective charge.

| element | $E_{\mathrm i}$ (eV) | radius (pm) |
|---|---|---|
| Li | $5.39$ | $128$ |
| Na | $5.14$ | $166$ |
| K | $4.34$ | $203$ |
| Mg | $7.65$ | $141$ |
| Si | $8.15$ | $111$ |
| Cl | $12.97$ | $102$ |

The radii are **covalent**: they are determined from the measured distances between bonded atoms in crystals. Other definitions of the radius give different numbers, but the trend is similar.

- *Down a group* the $n$ of the outer electron increases. The effective charge grows more slowly, so as a rule the atom is larger and the electron more weakly bound.
- *Across a period to the right* charge is added to the nucleus, but the new electron in the same shell screens it poorly. $Z_{\mathrm{eff}}$ increases, the atom as a rule shrinks, and the ionisation energy as a rule increases.
- *The dips.* Boron starts the $2\mathrm p$ subshell, which is more weakly bound than $2\mathrm s$. In oxygen the fourth $2\mathrm p$ electron has to go into an already occupied orbital, where the repulsion is stronger. In the third period this is repeated at aluminium and sulfur.

### Hund's rules and terms

The configuration does not tell us everything. Carbon has $2\mathrm p^2$: two electrons can be placed into six states (orbital and spin) in $\binom{6}{2} = 15$ ways. Measurement shows that these fifteen do *not* all have the same energy:

| level | energy ($\mathrm{cm^{-1}}$) | number of states $2J + 1$ |
|---|---|---|
| $^3\mathrm P_0$ | $0$ | $1$ |
| $^3\mathrm P_1$ | $16.4$ | $3$ |
| $^3\mathrm P_2$ | $43.4$ | $5$ |
| $^1\mathrm D_2$ | $10\,192.7$ | $5$ |
| $^1\mathrm S_0$ | $21\,648.0$ | $1$ |

We see two scales: large separations between the groups and very small ones within the first group. The large ones come from the electric repulsion between the electrons, the small ones from the magnetic spin–orbit coupling.

**Definition.** In light atoms the orbital angular momenta of the electrons combine into a total with quantum number $L$, and the spins into the total spin $S$. A group of states with the same $L$ and $S$ is a **term**. $L$ and $S$ then combine into the total angular momentum $J = \lvert L - S\rvert, \dots, L + S$. The notation is

$$^{2S+1}L_J$$

For $L = 0, 1, 2, 3$ we write $\mathrm S$, $\mathrm P$, $\mathrm D$, $\mathrm F$. Filled subshells contribute $L = S = 0$: for every $m$ there is a $-m$, and for every spin up a spin down. Only the unfilled ones count.

**Hund's rules** for the lowest level of a configuration with one unfilled subshell:

1. the lowest term is the one with the largest $S$ that the Pauli principle allows;
2. among these, the one with the largest $L$;
3. if the subshell is less than half full, $J = \lvert L - S\rvert$ is lowest; if it is more than half full, $J = L + S$.

For an exactly half-full subshell the first two rules give $L = 0$, and $J = S$ is the only possibility.

In practice you draw boxes $m = l, \dots, -l$ and put electrons into them: first all those with spin up, from the largest $m$ downwards, then those with spin down. $S$ and $L$ are the sums. For $2\mathrm p^2$ we have $S = 1$ and $L = 1 + 0 = 1$, so $^3\mathrm P_0$. For oxygen ($2\mathrm p^4$) we get $S = 1$, $L = 1$, but $J = 2$; the measured levels are indeed inverted: $^3\mathrm P_2$ at $0$, $^3\mathrm P_1$ at $158.3$ and $^3\mathrm P_0$ at $227.0\,\mathrm{cm^{-1}}$.

Why parallel spins? There is no magnetic force between them worth mentioning that could cause this. Parallel spins mean a symmetric spin part, so the spatial part is antisymmetric and the two electrons are rarely in the same place. This changes the electric energy. The rules reliably predict the ground level, but not the order of all the higher ones.

### Spin–orbit coupling and the sodium lines

From the electron's point of view it is the nucleus that moves, and a moving charge creates a magnetic field. The spin magnetic moment orients itself in this field. The energy is proportional to the dot product:

$$\hat H_{LS} = \frac{A}{\hbar^2}\,\hat{\vec L}\cdot\hat{\vec S}$$

From $\hat J^2 = \hat L^2 + \hat S^2 + 2\hat{\vec L}\cdot\hat{\vec S}$ it follows that

$$E_{LS} = \frac{A}{2}\left[J(J + 1) - L(L + 1) - S(S + 1)\right]$$

The separation of adjacent levels is $E_J - E_{J-1} = AJ$. This is the **interval rule**. For carbon the ratio of the separations would be $2$; the measured ratio is $27.0/16.4 \approx 1.6$: the coupling is not the only small correction.

Sodium has one electron outside the filled shells, so $S = \frac{1}{2}$. The ground state is $^2\mathrm S_{1/2}$. The excited state $3\mathrm p$ splits into $^2\mathrm P_{1/2}$ at $16\,956.17\,\mathrm{cm^{-1}}$ and $^2\mathrm P_{3/2}$ at $16\,973.37\,\mathrm{cm^{-1}}$. This gives the two yellow lines:

- $\mathrm D_1$ ($^2\mathrm P_{1/2} \to {}^2\mathrm S_{1/2}$), in air $589.592\,\mathrm{nm}$;
- $\mathrm D_2$ ($^2\mathrm P_{3/2} \to {}^2\mathrm S_{1/2}$), in air $588.995\,\mathrm{nm}$.

The separation of the levels is $17.2\,\mathrm{cm^{-1}}$ or $2.1\,\mathrm{meV}$. It grows quickly as the nuclear charge increases: in potassium it is already $7.2\,\mathrm{meV}$ in $4\mathrm p$, and in the inner $2\mathrm p$ shell of copper it is about $20\,\mathrm{eV}$. That is why the $\mathrm K_\alpha$ line of copper is really double, at $8.05$ and $8.03\,\mathrm{keV}$. The doublet of X-ray lines and the doublet in the flame have the same cause.

### The magnetic moment of an atom

For the same angular momentum, spin is about twice as strong a magnet as orbital motion. The total moment of the atom is therefore in general not parallel to $\vec J$.

**Theorem (Landé).** In a weak field $B$ along the $z$ axis, a level with $L$, $S$ and $J > 0$ splits into $2J + 1$ sublevels:

$$\Delta E = g_J\,\mu_BB\,M_J$$

$$g_J = 1 + \frac{J(J + 1) + S(S + 1) - L(L + 1)}{2J(J + 1)}$$

Here $\mu_B$ is the Bohr magneton from the previous lesson, and $M_J = -J, \dots, J$ specifies the projection of the total angular momentum onto the direction of the field. The field is weak if $\mu_BB$ is much smaller than the fine-structure separation. For the g-factor of the spin we have taken $2$.

**Derivation.** The moment is $\vec\mu = -\frac{\mu_B}{\hbar}(\vec L + 2\vec S) = -\frac{\mu_B}{\hbar}(\vec J + \vec S)$. In a state with definite $J$, only the part of $\vec S$ parallel to $\vec J$ contributes to the average (the rigorous reason is in the section “More precisely”). Its fraction is $\frac{\vec S\cdot\vec J}{J^2}$. Squaring $\vec L = \vec J - \vec S$ gives

$$\vec S\cdot\vec J = \frac{1}{2}\left(J^2 + S^2 - L^2\right)$$

We insert the eigenvalues and get $g_J$. $\blacksquare$

A check: for $S = 0$ we have $g_J = 1$, for $L = 0$ we have $g_J = 2$. In the Stern–Gerlach experiment, where the field is non-uniform, a different force acts on each sublevel, so the beam of atoms splits into $2J + 1$ traces.

| level | $g_J$ |
|---|---|
| $^2\mathrm S_{1/2}$ | $2$ |
| $^2\mathrm P_{1/2}$ | $\frac{2}{3}$ |
| $^2\mathrm P_{3/2}$ | $\frac{4}{3}$ |

### The Zeeman effect in the spectrum

Electric dipole transitions obey $\Delta J = 0, \pm1$ (not $0 \to 0$) and $\Delta M_J = 0, \pm1$. If the two levels have different $g_J$, the shifts as a rule no longer coincide in three lines:

$$\frac{\Delta E}{\mu_BB} = g'M' - gM$$

The prime denotes the upper level. What you already know from the normal effect holds here too: transitions with $\Delta M_J = 0$ are not seen along the field.

Try it in the sketch. Choose the $\mathrm D_1$ line and, from $J$ and $g_J$ of the two levels, predict how many lines it splits into, then switch on the field. Next, predict how many of them we see if we look along the field. Repeat the same for $\mathrm D_2$, for cadmium and for iron. For which line are there more allowed transitions than visible lines, and why?

:::skica crte-v-polju/zeeman
opis: Interactive sketch. At the top are the two levels of the chosen line with their sublevels and allowed transitions, at the bottom the spectrum in gigahertz; the field goes from 0 to 1 T. The student chooses a line, predicts the number of lines and switches on the field. Perpendicular to the field D1 splits into four lines at ±9.3 and ±18.7 GHz, D2 into six, the cadmium line into three from nine transitions, and the iron line at 630.25 nm into three with a spacing 2.5 times larger. Along the field the transitions with no change in M are not visible, so two lines remain for D1, four for D2, and two each for cadmium and iron. The picture applies to a weak field.
:::

For sodium we get:

:::risba skica
opis: The splitting of three lines in a magnetic field, with shifts in units of mu B times B. In the normal effect there are three lines at −1, 0 and 1. The D1 line splits into four at ±2/3 and ±4/3. The D2 line splits into six at ±1/3, ±1 and ±5/3.
območje: -2,5; -0,8 .. 2,5; 4,9
enota: 60
črta: -2,3; 3,3 -> 2,3; 3,3 | siva
črta: -1; 3,3 -> -1; 4,1 | modra debelo
črta: 0; 3,3 -> 0; 4,1 | modra debelo
črta: 1; 3,3 -> 1; 4,1 | modra debelo
napis: 0; 4,5 | normal effect (S = 0) | sredina
črta: -2,3; 1,7 -> 2,3; 1,7 | siva
črta: -1,333; 1,7 -> -1,333; 2,5 | oranžna debelo
črta: -0,667; 1,7 -> -0,667; 2,5 | oranžna debelo
črta: 0,667; 1,7 -> 0,667; 2,5 | oranžna debelo
črta: 1,333; 1,7 -> 1,333; 2,5 | oranžna debelo
napis: 0; 2,85 | sodium D_1 | sredina
črta: -2,3; 0,1 -> 2,3; 0,1 | siva
črta: -1,667; 0,1 -> -1,667; 0,9 | zelena debelo
črta: -1; 0,1 -> -1; 0,9 | zelena debelo
črta: -0,333; 0,1 -> -0,333; 0,9 | zelena debelo
črta: 0,333; 0,1 -> 0,333; 0,9 | zelena debelo
črta: 1; 0,1 -> 1; 0,9 | zelena debelo
črta: 1,667; 0,1 -> 1,667; 0,9 | zelena debelo
napis: 0; 1,25 | sodium D_2 | sredina
napis: -1; -0,2 | −1 | sredina
napis: 0; -0,2 | 0 | sredina
napis: 1; -0,2 | 1 | sredina
napis: 0; -0,55 | shift in units of μB·B | sredina
podnapis: All the heights are equal: the picture shows positions, not intensities
:::

The figure shows all the components that we see perpendicular to the field. The splitting into more than three lines was called the **anomalous Zeeman effect**, because the old theory could not explain it. In fact it is anomalous only in name: the normal effect is a special case with $S = 0$ in both states.

:::premisli
In a very strong field, when $\mu_BB$ is much larger than the fine-structure separation, the sodium pattern simplifies into three groups of lines. Why does the spin then have almost no effect on the positions of the lines?
---
A strong field decouples the spin from the orbital motion: each orients itself in the field separately, and the energy is approximately $\mu_BB(m + 2m_s)$. An electric dipole transition does not flip the spin, so $m_s$ is the same before and after the transition, and the term $2m_s$ cancels in the difference. What remains is $\mu_BB\,\Delta m$ with $\Delta m = 0, \pm1$, that is, the normal triplet; the small differences within the groups are a remnant of the spin–orbit coupling.
:::

## Rešeni primeri

In the examples we use $hcR_\infty = 13.6057\,\mathrm{eV}$; $1\,\mathrm{eV} \leftrightarrow 8065.54\,\mathrm{cm^{-1}}$; $k_B = 8.61733 \cdot 10^{-5}\,\mathrm{eV/K}$; $\mu_B/(hc) = 0.466864\,\mathrm{cm^{-1}/T}$ and $\mu_B/h = 13.9962\,\mathrm{GHz/T}$.

### Example 1 (easier): why a cell contains $\mathrm{K^+}$ and not $\mathrm{K^{2+}}$

The first two ionisation energies of potassium are $4.341$ and $31.63\,\mathrm{eV}$. Write down the configurations of $\mathrm K$ and $\mathrm{K^+}$, calculate the effective charges for the removed electrons and explain the jump.

**Podatki:** $Z = 19$, $E_1 = 4.341\,\mathrm{eV}$, $E_2 = 31.63\,\mathrm{eV}$
**Iščemo:** the configurations, $Z_{\mathrm{eff}}$ for both electrons

:::formula
$Z_{\mathrm{eff}} = n\sqrt{\dfrac{E_{\mathrm v}}{hcR_\infty}}$
:::

**Rešitev:**

1. The subshells take, in order, $2 + 2 + 6 + 2 + 6 = 18$ electrons, and the nineteenth goes into $4\mathrm s$: $\mathrm K$ is $[\mathrm{Ar}]\,4\mathrm s$, $\mathrm{K^+}$ is $[\mathrm{Ar}]$, that is, $\dots3\mathrm s^2\,3\mathrm p^6$.
2. The first electron ($n = 4$): $4\sqrt{4.341/13.6057} \approx 2.26$.
3. The second electron ($n = 3$): $3\sqrt{31.63/13.6057} \approx 4.57$.
4. The ratio of the energies is $31.63/4.341 \approx 7.29$.
5. Answer: the second electron is from a lower shell and feels twice the effective charge, so it is bound seven times more strongly. The attraction of water or of neighbouring ions pays for the first removal, but in ordinary chemistry not for the second.

### Example 2: sodium and potassium in a flame

We spray a solution into a flame at a temperature of $2200\,\mathrm K$ (a chosen value) and measure the light of the atoms. (a) From the levels $16\,956.17$ and $16\,973.37\,\mathrm{cm^{-1}}$ calculate the wavelengths of the sodium lines in vacuum. (b) What is the equilibrium ratio of the numbers of atoms in $3\mathrm p$ and $3\mathrm s$? (c) The $4\mathrm p$ levels of potassium are at $12\,985.19$ and $13\,042.90\,\mathrm{cm^{-1}}$. What is the ratio for potassium?

**Podatki:** $T = 2200\,\mathrm K$, levels in the text, degeneracy $2J + 1$
**Iščemo:** $\lambda_1$, $\lambda_2$, $N^*/N$ for both elements

:::formula
$\lambda = \dfrac{1}{\tilde\nu}$, $\quad \dfrac{N^*}{N} = \dfrac{\sum_J(2J + 1)\,\mathrm e^{-E_J/(k_BT)}}{2}$
:::

**Rešitev:**

1. (a) $\dfrac{10^7}{16\,956.17} \approx 589.756$ and $\dfrac{10^7}{16\,973.37} \approx 589.158$ (in $\mathrm{nm}$). In air, because of the refractive index $1.000277$, the values are $589.592$ and $588.995\,\mathrm{nm}$.
2. (b) $k_BT = 8.61733 \cdot 10^{-5} \cdot 2200 \approx 0.18958$ (in $\mathrm{eV}$). The energies of the levels are $2.1023$ and $2.1044\,\mathrm{eV}$.
3. In equilibrium each state is occupied in proportion to $\mathrm e^{-E/(k_BT)}$. The lower level $^2\mathrm S_{1/2}$ has two states, the upper ones two and four:
   $$\frac{2\,\mathrm e^{-2.1023/0.18958} + 4\,\mathrm e^{-2.1044/0.18958}}{2} \approx 4.55 \cdot 10^{-5}$$
4. (c) For potassium the energies are $1.6099$ and $1.6171\,\mathrm{eV}$:
   $$\frac{2\,\mathrm e^{-1.6099/0.18958} + 4\,\mathrm e^{-1.6171/0.18958}}{2} \approx 6.00 \cdot 10^{-4}$$
5. Answer: the sodium lines are at $589.76$ and $589.16\,\mathrm{nm}$ in vacuum. Only one sodium atom in twenty-two thousand is excited; for potassium it is about one in one thousand seven hundred. Since almost all the atoms are in the ground state, measuring the *absorption* of light is less sensitive to the flame temperature than measuring the emitted light.

### Example 3 (exam level): the sodium lines in a magnet

We place a sodium lamp in a field of $0.500\,\mathrm T$. (a) Calculate $g_J$ for all three levels. (b) Find the shifts of all the components of the $\mathrm D_1$ and $\mathrm D_2$ lines in $\mathrm{GHz}$. (c) How wide, in nanometres, is the splitting of $\mathrm D_2$ compared with the separation of the lines, $0.597\,\mathrm{nm}$? (d) At what field would $\mu_BB$ and the fine-structure separation $17.20\,\mathrm{cm^{-1}}$ be equal? Neglect the hyperfine structure (the tiny splitting due to the spin of the nucleus).

**Podatki:** $B = 0.500\,\mathrm T$, $\lambda = 588.995\,\mathrm{nm}$, $c = 2.99792 \cdot 10^8\,\mathrm{m/s}$
**Iščemo:** $g_J$, shifts, $\Delta\lambda$, $B$

:::formula
$\Delta\nu = (g'M' - gM)\,\dfrac{\mu_BB}{h}$, $\quad \Delta M = 0, \pm1$, $\quad \Delta\lambda = \dfrac{\lambda^2}{c}\,\Delta\nu$
:::

**Rešitev:**

1. (a) For $^2\mathrm S_{1/2}$ we have $L = 0$ and $g = 2$. For $^2\mathrm P_{1/2}$ we have $g' = 1 + \dfrac{0.75 + 0.75 - 2}{2 \cdot 0.75} = \dfrac{2}{3}$, and for $^2\mathrm P_{3/2}$ we have $g' = 1 + \dfrac{3.75 + 0.75 - 2}{2 \cdot 3.75} = \dfrac{4}{3}$.
2. (b) The unit of the shift is $13.9962 \cdot 0.500 \approx 6.998$ (in $\mathrm{GHz}$).
3. $\mathrm D_1$: the upper shifts are $\pm\frac{1}{3}$, the lower ones $\pm1$. All four combinations are allowed and give $\pm\frac{2}{3}$, $\pm\frac{4}{3}$, that is, $\pm4.67$ and $\pm9.33\,\mathrm{GHz}$.
4. $\mathrm D_2$: the upper shifts are $\pm\frac{2}{3}$ and $\pm2$. Of the eight combinations two drop out, because they would have $\Delta M = \pm2$. What remains is $\pm\frac{1}{3}$, $\pm1$, $\pm\frac{5}{3}$, that is, $\pm2.33$, $\pm7.00$, $\pm11.66\,\mathrm{GHz}$.
5. (c) The outermost components of $\mathrm D_2$ are separated by $2 \cdot 11.66 \approx 23.3$ (in $\mathrm{GHz}$):
   $$\Delta\lambda = \frac{(588.995 \cdot 10^{-9})^2 \cdot 23.33 \cdot 10^9}{2.99792 \cdot 10^8} \approx 2.70 \cdot 10^{-11}\,\mathrm m$$
6. (d) $B = \dfrac{17.20}{0.466864} \approx 36.8$ (in teslas).
7. Answer: $\mathrm D_1$ has four components and $\mathrm D_2$ six, ten in total. The splitting $0.027\,\mathrm{nm}$ is twenty-two times smaller than the separation of the lines. The field is about $74$ times smaller than $37\,\mathrm T$, so the Landé formula is justified here.

### Example 4: your turn – the iron ion from haemoglobin

The free ion $\mathrm{Fe^{2+}}$ has the configuration $[\mathrm{Ar}]\,3\mathrm d^6$. Determine the ground level from Hund's rules, and calculate $g_J$ and the magnitude of the moment $\mu = g_J\sqrt{J(J + 1)}\,\mu_B$. Compare it with the moment of the spins alone, $2\sqrt{S(S + 1)}\,\mu_B$.

**Podatki:** the $3\mathrm d$ subshell ($l = 2$, five orbitals), six electrons
**Iščemo:** $S$, $L$, $J$, $g_J$, $\mu$

:::formula
$g_J = 1 + \dfrac{J(J + 1) + S(S + 1) - L(L + 1)}{2J(J + 1)}$
:::

**Rešitev:**

1. Five electrons with spin up occupy $m = 2, 1, 0, -1, -2$, and the sixth goes with spin down into $m = 2$. So $S = \frac{5}{2} - \frac{1}{2} = 2$ and $L = 0 + 2 = 2$.
2. The subshell is more than half full, so $J = L + S = 4$. The level is $^5\mathrm D_4$.
3. Continue on your own: calculate $g_J$ and both moments.

:::premisli
The free ion $\mathrm{Fe^{2+}}$ is in the ground level $^5\mathrm D_4$. What are $g_J$ and the moment $g_J\sqrt{J(J + 1)}$ in units of $\mu_B$? The measured moments of octahedral iron(II) compounds with four unpaired electrons are usually between $5.0$ and $5.6\,\mu_B$. What does this tell us?
---
$g_J = 1 + (20 + 6 - 6)/40 = 1.5$ and the moment is $1.5\sqrt{20} \approx 6.71\,\mu_B$. The spins alone give $2\sqrt 6 \approx 4.90\,\mu_B$. The measured values are closer to the spin value: in a compound the electric field of the neighbouring atoms splits the $\mathrm d$ orbitals and largely quenches the orbital contribution. So Hund's rules for a *free* ion do not apply unchanged in matter. In haemoglobin with bound oxygen the electrons are paired and the compound is not paramagnetic; this difference makes it possible to image brain activity with magnetic resonance.
:::

## Pogoste napake

- **“Atoms want a full shell.”** An atom has no goal. For $\mathrm{Na} \to \mathrm{Na^+}$ energy has to be supplied; the ion forms if the surroundings return it.
- **“$4\mathrm s$ is always below $3\mathrm d$.”** In potassium it is, in $\mathrm{Sc^{2+}}$ it is not. The Madelung rule describes the ground-state configurations of neutral atoms, not the order in which electrons are removed.
- **“Parallel spins attract each other, hence Hund's first rule.”** The magnetic force between the spins is too small. The energy difference is electric.
- **The third rule without its condition.** For a subshell that is more than half full, the *largest* $J$ is lowest. Oxygen is $^3\mathrm P_2$, carbon $^3\mathrm P_0$.
- **$g_J = 2$ for every electron.** This holds for $L = 0$. For $L \neq 0$ and $S \neq 0$ we use the Landé formula; $g_J$ can also be $\frac{2}{3}$.

## Povzetek

- **The Pauli principle:** no two electrons have the same $n$, $l$, $m$, $m_s$; a subshell takes $2(2l + 1)$ electrons.
- **The effective charge** tells us how much charge an electron feels; $\mathrm s$ penetrates deeper than $\mathrm p$ and $\mathrm d$:

$$Z_{\mathrm{eff}} = n\sqrt{\frac{E_{\mathrm v}}{hcR_\infty}}$$

- **Filling** by $n + l$ is a rule for neutral atoms, with exceptions; in the ground state the $\mathrm M^{2+}$ ions from scandium to zinc have no $4\mathrm s$ electrons.
- **Trends:** across a period $E_{\mathrm i}$ as a rule increases and the radius decreases; down a group it is the other way round.
- **Hund's rules:** the largest $S$, then the largest $L$, then $J$ according to how full the subshell is; the notation is $^{2S+1}L_J$.
- **Spin–orbit coupling** splits terms; the sodium lines are at $589.0$ and $589.6\,\mathrm{nm}$.
- **The Zeeman effect** in a weak field:

$$\Delta E = g_J\,\mu_BB\,M_J$$

- For $S = 0$ there are three lines; $\mathrm D_1$ gives four, $\mathrm D_2$ six.

## Za izpit

You must be able to explain:

- the Pauli principle in both forms and the number of electrons in a subshell;
- the definition of the effective charge and the reason why $E_{n\mathrm s} < E_{n\mathrm p} < E_{n\mathrm d}$;
- the filling order, its limits and an example of an exception;
- Hund's rules with their conditions, and how to determine the ground level;
- the energy of the spin–orbit coupling, the interval rule, the origin of the sodium doublet;
- the derivation of the Landé factor and of the pattern for $\mathrm D_1$ and $\mathrm D_2$.

### Task 1

Titanium has the ground-state configuration $[\mathrm{Ar}]\,3\mathrm d^2\,4\mathrm s^2$. (a) How many states does $3\mathrm d^2$ have? Check that the terms $^3\mathrm F$, $^3\mathrm P$, $^1\mathrm G$ ($L = 4$), $^1\mathrm D$ and $^1\mathrm S$ account for all of them. (b) Determine the ground level. (c) The measured levels of the ground term are $0$, $170.13$ and $386.87\,\mathrm{cm^{-1}}$. Check the interval rule. (d) Calculate $g_J$ for the ground level. How many traces would a beam of atoms in this level give in the Stern–Gerlach experiment, and what is the largest projection of the moment?

**Rešitev:**

1. (a) The $\mathrm d$ subshell has $10$ states, and two electrons can be arranged in $\binom{10}{2} = 45$ ways. A term has $(2S + 1)(2L + 1)$ states: $21 + 9 + 9 + 5 + 1 = 45$.
2. (b) The largest spin is $S = 1$. The two electrons with spin up occupy $m = 2$ and $m = 1$, so $L = 3$. The subshell is less than half full, $J = \lvert3 - 1\rvert = 2$. The level is $^3\mathrm F_2$.
3. (c) The separations are $E_3 - E_2 = 170.13$ and $E_4 - E_3 = 386.87 - 170.13 = 216.74$ (in $\mathrm{cm^{-1}}$). By the rule they are $3A$ and $4A$:
   $$A = \frac{170.13}{3} \approx 56.7\,\mathrm{cm^{-1}}$$
   $$A = \frac{216.74}{4} \approx 54.2\,\mathrm{cm^{-1}}$$
4. The values agree to within $5\,\%$. Coupling with one $L$ and one $S$ is a good approximation for titanium.
5. (d) $g_J = 1 + \dfrac{6 + 2 - 12}{12} = \dfrac{2}{3}$.
6. There are $2J + 1 = 5$ projections $M_J$, and the largest projection of the moment is $\frac{2}{3} \cdot 2\,\mu_B = \frac{4}{3}\,\mu_B$.
7. Answer: the ground level is $^3\mathrm F_2$ with $g_J = \frac{2}{3}$, and the beam would give five traces. Although the two spins are parallel, the moment is small, because the spin points opposite to the orbital angular momentum and their contributions partly cancel.

### Task 2

In the spectrum of a sunspot an iron line at $630.25\,\mathrm{nm}$ is observed, a transition between the level $^5\mathrm P_1$ (lower) and $^5\mathrm D_0$ (upper). (a) Determine the ground level of the iron atom, $[\mathrm{Ar}]\,3\mathrm d^6\,4\mathrm s^2$. (b) Calculate $g_J$ for the lower level of the line. (c) How many components does the line split into? Is this the normal Zeeman effect? (d) In the sunspot the outermost components are separated by $28.0\,\mathrm{pm}$ (an invented but typical value). What is the magnetic field? (e) The Doppler broadening of the line is a few picometres. Why is a line with $g_J = 1$ at $300\,\mathrm{nm}$ not chosen for such measurements?

**Rešitev:**

1. (a) The subshell $4\mathrm s^2$ is full, and $3\mathrm d^6$ gives $S = 2$, $L = 2$, $J = 4$, so $^5\mathrm D_4$.
2. (b) $S = 2$, $L = 1$, $J = 1$: $g_J = 1 + \dfrac{2 + 6 - 2}{4} = 2.5$.
3. (c) The upper level with $J = 0$ does not split, the lower one splits into three. All three transitions are allowed, so a triplet with a spacing of $2.5\,\mu_BB$ appears. It looks like the normal effect, but the spacing is not $\mu_BB$ and the spin is not zero.
4. (d) The outermost components are separated by $2g_J\frac{\mu_BB}{hc}$ in wavenumber, so $\Delta\lambda = 2g_J\lambda^2\frac{\mu_BB}{hc}$.
5. Per tesla this is, with lengths in $\mathrm{cm}$:
   $$2 \cdot 2.5 \cdot (6.3025 \cdot 10^{-5})^2 \cdot 0.466864 \approx 9.272 \cdot 10^{-9}$$
   or $92.7\,\mathrm{pm}$. The field is $B = \dfrac{28.0}{92.72} \approx 0.302$ (in teslas).
6. (e) The Zeeman separation in wavelength is proportional to $g_J\lambda^2$, the Doppler width to $\lambda$. The ratio is proportional to $g_J\lambda$ and for the other line would be $\frac{2.5 \cdot 630.25}{1 \cdot 300} \approx 5.3$ times smaller.
7. Answer: the ground level of iron is $^5\mathrm D_4$, the line gives a triplet with $g_J = 2.5$, and the field in the sunspot is $0.30\,\mathrm T$, about six thousand times stronger than the Earth's ($50\,\mathrm{\mu T}$).

### Task 3

a) State the Pauli principle precisely and derive from it how many electrons a subshell $l$ takes. b) Justify that a filled subshell has $L = S = 0$. c) Derive the Landé factor. d) Justify whether this is true: “Since $4\mathrm s$ fills before $3\mathrm d$, titanium loses the $3\mathrm d$ electrons first when it is ionised.”

**Rešitev:**

1. a) The wave function of all the electrons, including both position and spin, changes sign when any two of them are exchanged. If two independent electrons were in the same state $n, l, m, m_s$, the function would be equal to its own negative, that is, zero. There are $2l + 1$ values of $m$ and $2$ values of $m_s$, in total $2(2l + 1)$.
2. b) In a filled subshell every state is occupied. Only one arrangement is possible, so the total projections $M_L$ and $M_S$ have only one value each, the sums $\sum m = 0$ and $\sum m_s = 0$. If $L > 0$, there would also have to be a state with $M_L = L \neq 0$, and there is none. Hence $L = 0$ and likewise $S = 0$.
3. c) $\vec\mu = -\frac{\mu_B}{\hbar}(\vec J + \vec S)$. The parallel part of $\vec S$ is $\frac{\vec S\cdot\vec J}{J^2}\vec J$, and $\vec S\cdot\vec J = \frac{1}{2}(J^2 + S^2 - L^2)$. With the eigenvalues $\hbar^2J(J + 1)$, and similarly for $S$ and $L$, we get $g_J = 1 + \frac{J(J + 1) + S(S + 1) - L(L + 1)}{2J(J + 1)}$ for $J > 0$.
4. d) False. $\mathrm{Ti^{2+}}$ has the ground-state configuration $[\mathrm{Ar}]\,3\mathrm d^2$, so it is the $4\mathrm s$ electrons that leave. The filling rule compares *different neutral atoms*, in which the nuclear charge changes together with the number of electrons. In ionisation the nuclear charge stays the same, there are fewer electrons, the screening is weaker and $3\mathrm d$ is lower.

## Drugače: Korak za korakom s številkami

Where do the three terms for $2\mathrm p^2$ come from? Let us count the states, without formulas.

**Step 1: both spins up.** The electrons must have different $m$. The possible pairs are $(1, 0)$, $(1, -1)$ and $(0, -1)$, and their sums $M_L$ are $1, 0, -1$. These are exactly the three values for $L = 1$. The sum of the spins is $M_S = 1$, so $S = 1$: the term $^3\mathrm P$. There are no pairs with $M_L = 2$, so there is no $^3\mathrm D$ term.

**Step 2: one spin up, one down.** Now the two values of $m$ are arbitrary, and there are $3 \cdot 3 = 9$ states:

| $M_L$ | states | after subtracting $^3\mathrm P$ |
|---|---|---|
| $2$ | $1$ | $1$ |
| $1$ | $2$ | $1$ |
| $0$ | $3$ | $2$ |
| $-1$ | $2$ | $1$ |
| $-2$ | $1$ | $1$ |

**Step 3: subtraction.** The term $^3\mathrm P$ also has states with $M_S = 0$, one each at $M_L = 1, 0, -1$. When we subtract them, the highest that remains is $M_L = 2$. This is $L = 2$ with spin $0$, the term $^1\mathrm D$, which uses up one state each from $2$ to $-2$.

**Step 4: the remainder.** One state with $M_L = 0$ remains: $^1\mathrm S$.

**A check.** $9 + 5 + 1 = 15$. The five measured levels of carbon have $1 + 3 + 5 + 5 + 1 = 15$ states.

## Drugače: Bolj natančno

**What a configuration is.** The starting point is an average field created by the electrons themselves. We choose orbitals, calculate the field from them, find new orbitals in this field, and repeat until they settle down. The state obtained in this way is the best approximation with a single configuration, but not the exact state. The energy of an individual orbital depends on the occupation of the others, so there is no “ladder of orbitals” that would hold for all atoms.

**Exchange.** For an antisymmetric spatial function of two electrons the probability of small distances between them is smaller. Even in the first approximation this lowers the energy of the term with parallel spins by the exchange integral. More accurate calculations show that in a number of atoms the main part of the lowering comes about indirectly: the electrons screen each other less, move closer to the nucleus and are more strongly bound.

**Why we may keep only the parallel part.** In the space of states with the same $J$, the matrix elements of every vector operator are proportional to the matrix elements of $\hat{\vec J}$ (the projection theorem, a special case of the Wigner–Eckart theorem). The proportionality factor is $\langle\hat{\vec S}\cdot\hat{\vec J}\rangle/(\hbar^2J(J + 1))$. The field mixes states with different $J$, so the formula holds only as long as $\mu_BB$ is small compared with the separations between them.

**Heavy atoms.** The spin–orbit coupling grows rapidly with the charge. In heavy atoms it is comparable with the electric repulsion between the electrons, so $L$ and $S$ are no longer good quantum numbers. We then first combine the spin and the orbital angular momentum of each electron into $j$, and only then the $j$ of all the electrons into $J$ (**jj coupling**). $J$ remains definite in both cases.

**The spin of the nucleus.** The moment of the nucleus splits the levels much more finely still. The ground state of sodium thus has two hyperfine levels, separated by $1.77\,\mathrm{GHz}$. In very weak fields the Zeeman calculation must therefore be done with the total angular momentum of the atom including the nucleus.

## Drugače: Uporaba v stroki

**Clinical and food laboratories.** Sodium and potassium in solutions are measured from the light in a flame (Example 2) or from the absorption at their lines. The potassium lines are at $766.49$ and $769.90\,\mathrm{nm}$, so a filter easily separates them from the sodium lines. In blood, sodium and potassium are nowadays mostly measured with electrodes.

**Atomic magnetometers.** Rubidium or caesium vapour has one electron in $\mathrm s$ outside the filled shells. A laser aligns the spins, and the field is then determined from their precession. The best ones detect the fields of brain activity without cooling to low temperatures.

**Surface inspection in microelectronics.** X-ray photoelectron spectroscopy measures the binding energies of inner electrons. The $2\mathrm p$ peak of silicon is a doublet with a separation of $0.6\,\mathrm{eV}$ and an area ratio of about $2 : 1$, because the levels $J = \frac{3}{2}$ and $\frac{1}{2}$ have four and two states. The chemical shift of the peak distinguishes silicon from its oxide.

**Permanent magnets.** In the alloy of neodymium, iron and boron used for motors, iron contributes most of the moment, while the neodymium ions, with their non-zero $L$ and strong spin–orbit coupling, hold the direction of the magnetisation.

## Preveri se

? Which statement is correct?
- A sodium atom gives away an electron spontaneously, because the ion has a full shell and therefore a lower energy.
~ Removing it requires 5.14 eV. The energy is returned only by the surroundings of the ion.
+ In the potassium atom $4\mathrm s$ is lower than $3\mathrm d$, but in the ion $\mathrm{Sc^{2+}}$ it is the other way round.
- The $4\mathrm s$ orbital is lower than $3\mathrm d$ in every atom and ion, because it has a smaller $n + l$.
~ The n + l rule describes the filling of neutral atoms, not the energies in every particle.
- When iron forms $\mathrm{Fe^{2+}}$ it loses two $3\mathrm d$ electrons, because they were added last.
~ The ion Fe²⁺ is [Ar] 3d⁶: the 4s electrons leave.
> Both particles have one electron outside $[\mathrm{Ar}]$. The larger nuclear charge lowers $3\mathrm d$ more than $4\mathrm s$.

? The bars show the first five successive ionisation energies of an unknown element. How many electrons does it have in its outer shell?
:::risba stolpci
opis: Successive ionisation energies in electronvolts. The first is 7.6, the second 15.0, the third 80.1, the fourth 109.3 and the fifth 141.3.
os: energy (eV)
korak: 20
stolpec: 1. | 7,6
stolpec: 2. | 15,0
stolpec: 3. | 80,1
stolpec: 4. | 109,3
stolpec: 5. | 141,3
:::
= 2
~ 3 | The big jump comes before the third removal: the third electron is already from a lower shell.
~ 1 | The second electron is bound only twice as strongly as the first. The real jump comes after it.
~ 5 | The number of bars only tells us how many energies are in the picture.
> The jump from $15.0$ to $80.1\,\mathrm{eV}$ means that the third electron comes from a lower shell. The element is magnesium.

? A student determines the ground level of oxygen ($2\mathrm p^4$): “(1) Three electrons go with spin up into $m = 1, 0, -1$, the fourth with spin down into $m = 1$. (2) So $S = 1$. (3) $L = 1$. (4) The smallest $J$ is lowest, so $J = 0$ and $^3\mathrm P_0$.” Where is the mistake?
- In step (1): the fourth electron must have spin up.
~ All three places with spin up are occupied; the Pauli principle does not allow a fourth.
- In step (2): four electrons give $S = 2$.
~ Three spins up and one down give 3/2 − 1/2 = 1.
- In step (3): the sum is $L = 2$.
~ The sum of m is 1 + 0 − 1 + 1 = 1.
+ In step (4): the subshell is more than half full, so $J = L + S = 2$.
> The ground level is $^3\mathrm P_2$; the level $^3\mathrm P_0$ is $227\,\mathrm{cm^{-1}}$ higher.

? Compare the electron of a sodium atom when it is in $3\mathrm s$ and when it is excited to $3\mathrm d$. Which is true?
- They are bound equally strongly, because they have the same $n$.
~ This holds in hydrogen. In sodium the potential is not 1/r because of the inner electrons.
- The electron in $3\mathrm d$ is bound more strongly, because its main peak is closer to the nucleus.
~ What decides is the part near the nucleus, beneath the inner electrons. 3d has very little of this.
+ The electron in $3\mathrm s$ is bound more strongly, because it penetrates among the inner electrons and feels a larger charge.
- The electron in $3\mathrm s$ is bound more strongly, because it has a larger angular momentum.
~ In an s state l = 0; it has no orbital angular momentum.
> The binding energies are $5.14$ and $1.52\,\mathrm{eV}$; the second is almost that of hydrogen.

? A laboratory technician tests a potassium salt in a flame; it should colour the flame violet. The flame is yellow. What is the most likely cause?
- In the hot flame potassium gives away its second electron and starts to glow yellow.
~ This would take 31.6 eV. At the temperature of the flame kT is only about 0.2 eV.
+ The sample contains a little sodium, whose lines at $589\,\mathrm{nm}$ the eye detects well.
- Spin–orbit coupling shifts the potassium lines into the yellow.
~ The splitting is only 3.4 nm; the lines stay at 766 and 770 nm.
- The flame is too hot, so the wavelengths of the potassium lines become shorter.
~ The positions of the lines are determined by the levels of the atom. Temperature mainly changes the intensities.
> The potassium lines at $766$ and $770\,\mathrm{nm}$ are at the edge of the visible range, whereas the eye is very sensitive to sodium at $589\,\mathrm{nm}$. That is why the flame is viewed through blue glass, which stops the yellow light.

:::simboli
n | principal quantum number | | –
l | orbital quantum number of one electron | | –
m | magnetic quantum number | | –
m_s | spin quantum number | | –
E_{\mathrm i} | first ionisation energy | | eV
E_1, E_2 | first and second ionisation energies | | eV
E_{\mathrm v} | binding energy of the electron | | eV
E_{n\mathrm s}, E_{n\mathrm p}, E_{n\mathrm d} | energies of the orbitals with the same $n$ | | eV
Z | atomic number | | –
Z_{\mathrm{eff}} | effective charge in units of the elementary charge | Z_{\mathrm{eff}} = n\sqrt{\frac{E_{\mathrm v}}{hcR_\infty}} | –
\sigma | screening | \sigma = Z - Z_{\mathrm{eff}} | –
R_\infty | Rydberg constant | | m^{-1}
h | Planck constant | | J\,s
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
c | speed of light | | m/s
L | total orbital angular momentum quantum number | | –
S | total spin quantum number | | –
J | total angular momentum quantum number | J = \lvert L - S\rvert, \dots, L + S | –
M_J, M, M' | projection of the total angular momentum | | –
\vec L, \vec S, \vec J | vectors of the orbital, spin and total angular momentum | \vec J = \vec L + \vec S | J\,s
\hat L, \hat S, \hat J | angular momentum operators | \hat J^2 = \hat L^2 + \hat S^2 + 2\hat{\vec L}\cdot\hat{\vec S} | J\,s
\hat H_{LS} | spin–orbit coupling operator | | eV
A | spin–orbit coupling constant | | cm^{-1} | an energy, given as a wavenumber
E_{LS} | spin–orbit coupling energy | | cm^{-1}
E_J, E_{J-1} | energies of adjacent levels of a term | E_J - E_{J-1} = AJ | cm^{-1}
\Delta E | change in energy in a magnetic field | \Delta E = g_J\mu_BBM_J | eV
g_J, g, g' | Landé factor of the level | g_J = 1 + \frac{J(J + 1) + S(S + 1) - L(L + 1)}{2J(J + 1)} | – | prime: the upper level
\vec\mu | magnetic moment | \vec\mu = -\frac{\mu_B}{\hbar}(\vec L + 2\vec S) | J/T
\mu_B | Bohr magneton | \mu_B = \frac{e_0\hbar}{2m_e} | J/T
B | magnetic flux density | | T
\lambda | wavelength | \lambda = \frac{1}{\tilde\nu} | m
\tilde\nu | wavenumber | \tilde\nu = \frac{1}{\lambda} | cm^{-1}
\Delta\nu | frequency shift | | s^{-1}
\Delta\lambda | wavelength spacing | \Delta\lambda = \frac{\lambda^2}{c}\Delta\nu | m
\Delta M | change in the projection in a transition | | –
N | number of atoms in the ground state or (with an asterisk) the excited state | | –
s, p, d | labels for $l = 0$, $1$ and $2$ | | –
k_B | Boltzmann constant | | eV/K
T | temperature | | K
e | base of natural logarithms | | –
:::

<<RACUN
vrednost: 5.139-3.613 | 1.526
vrednost: 3*sqrt(5.13908/13.60569) | 1.8438
vrednost: 5.13908-16956.172/8065.544 | 3.0368
vrednost: 5.13908-29172.89/8065.544 | 1.5221
vrednost: 3*sqrt(3.0368/13.60569) | 1.4173
vrednost: 3*sqrt(1.5221/13.60569) | 1.0034
vrednost: 13.5983/9 | 1.5109
vrednost: 2*sqrt(47.3/13.6) | 3.730
vrednost: (2*sqrt(47.3/13.6)/(3*sqrt(5.14/13.6)))^2 | 4.090
vrednost: 47.3/5.14 | 9.202
vrednost: 21534.7/8065.544 | 2.670
vrednost: 13650.2/8065.544 | 1.6924
vrednost: 25539.32/8065.544 | 3.166
enako: 6*5/2 | 15
enako: 1+3+5+5+1 | 15
vrednost: 27.0/16.4 | 1.646
enako: (x*(x+1)-(x-1)*x)/2 | x
vrednost: (16973.37-16956.17)/8.065544 | 2.1325
vrednost: (13042.90-12985.19)/8.065544 | 7.155
enako: 1+(3/4+3/4-2)/(2*3/4) | 2/3
enako: 1+(15/4+3/4-2)/(2*15/4) | 4/3
enako: 1+(3/4+3/4-0)/(2*3/4) | 2
enako: 2/3*1/2-2*1/2 | -2/3
enako: 2/3*1/2+2*1/2 | 4/3
enako: 4/3*3/2-2*1/2 | 1
enako: 4/3*1/2-2*1/2 | -1/3
enako: 4/3*1/2+2*1/2 | 5/3
vrednost: 4*sqrt(4.341/13.6057) | 2.259
vrednost: 3*sqrt(31.63/13.6057) | 4.574
vrednost: 31.63/4.341 | 7.286
vrednost: 10^7/16956.17 | 589.756
vrednost: 10^7/16973.37 | 589.158
vrednost: 589.756/1.000277 | 589.593
vrednost: 0.0000861733*2200 | 0.18958
vrednost: (2*exp(-2.1023/0.18958)+4*exp(-2.1044/0.18958))/2*10^5 | 4.549
vrednost: (2*exp(-1.6099/0.18958)+4*exp(-1.6171/0.18958))/2*10^4 | 6.001
vrednost: 13.9962*0.5 | 6.998
vrednost: 6.9981*5/3 | 11.6635
vrednost: 588.995^2*23.327/299792.458/10^3 | 0.02699
vrednost: 17.20/0.466864 | 36.84
enako: 1+(20+6-6)/40 | 3/2
vrednost: 1.5*sqrt(20) | 6.708
vrednost: 2*sqrt(6) | 4.899
enako: 10*9/2 | 45
enako: 21+9+9+5+1 | 45
vrednost: 170.13/3 | 56.71
vrednost: (386.87-170.13)/4 | 54.185
enako: 1+(6+2-12)/12 | 2/3
enako: 1+(2+6-2)/4 | 5/2
vrednost: 5*6.3025^2*0.466864 | 92.72
vrednost: 28.0/92.72 | 0.3020
vrednost: 2.5*630.25/300 | 5.252
>>
