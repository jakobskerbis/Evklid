---
izvirnik: 2635470f0e32
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An exam question: *A short DNA strand folds back on itself into a hairpin. In the model it has one closed state with energy $0$ and $g = 1.0 \cdot 10^{19}$ open states with molar energy $120\,\mathrm{kJ/mol}$. At what temperature are half the strands open? What fraction is open at $310\,\mathrm K$? How high a peak does a calorimeter show?*

The Boltzmann distribution gives the ratio of the two forms. For the calorimeter, however, we need the heat capacity, that is, the average energy and its response to temperature. Will we have to start from scratch for every quantity?

No. One single sum is enough, the one we wrote down in the previous lesson only so that the probabilities summed to $1$. We will solve the question in Example 3.

## Razlaga

### First piece: a sum over states

**Definition.** The **partition function** (also called the sum over states) of a system with microstate energies $E_r$ in equilibrium with a reservoir at temperature $T$ is

$$Z = \sum_r \mathrm e^{-\beta E_r}, \qquad \beta = \frac{1}{k_BT}$$

The sum runs over *states*. If you sum over levels, multiply each term by the degeneracy $g_i$. For a single molecule we write $z$.

If we set the ground-state energy to $0$, every state with $E_r \ll k_BT$ contributes almost $1$, and a state with $E_r \gg k_BT$ contributes almost nothing. $Z$ therefore tells us approximately *how many states are accessible at this temperature*. As $T \to 0$, what remains is the degeneracy of the ground level.

*Preizkus:* states with energies $0$, $0$ and $10\,k_BT$? $Z = 2 + \mathrm e^{-10} \approx 2$.

### Second piece: energy and its fluctuations

The average energy is $U = \sum_r E_rP_r$. Differentiating the sum with respect to $\beta$ puts $-E_r$ in front of each term, so:

$$U = -\frac{\partial \ln Z}{\partial\beta} = k_BT^2\,\frac{\partial\ln Z}{\partial T}$$

During the differentiation the levels are fixed (constant $V$ and $N$). One more derivative gives the spread of the energy. Angle brackets denote an average, $\langle E\rangle = U$:

$$\frac{\partial^2\ln Z}{\partial\beta^2} = \langle E^2\rangle - \langle E\rangle^2$$

The left-hand side is $-\frac{\partial U}{\partial\beta}$. Since $C_V = \frac{\partial U}{\partial T}$ and $\frac{\partial\beta}{\partial T} = -\frac{1}{k_BT^2}$, it follows that

$$C_V = \frac{\langle E^2\rangle - \langle E\rangle^2}{k_BT^2}$$

The heat capacity therefore measures how strongly the energy of the system *fluctuates*. That is why it is never negative for a system in equilibrium with a reservoir. For $N$ independent particles the variance is proportional to $N$, and the relative fluctuation of the energy to $1/\sqrt N$.

*Preizkus:* what happens to $U$ if we add $E_0$ to all the energies? $Z$ is multiplied by $\mathrm e^{-\beta E_0}$, $U$ increases by $E_0$, $C_V$ stays the same.

### Third piece: the free energy gives everything else

For probabilities that are not equal, we write the entropy more generally: $S = -k_B\sum_r P_r\ln P_r$. If $\Omega$ states are equally probable, we obtain the familiar $k_B\ln\Omega$.

**Theorem.** For a system with a Boltzmann distribution, the Helmholtz free energy $F = U - TS$ equals

$$F = -k_BT\ln Z$$

From $F(T, V, N)$ we obtain the entropy, the pressure and the **chemical potential** $\mu$ (the increase in $F$ when a particle is added, that is, an energy per particle; the molar one is $N_A$ times larger):

$$S = -\left(\frac{\partial F}{\partial T}\right)_{V, N}$$

$$p = -\left(\frac{\partial F}{\partial V}\right)_{T, N}$$

$$\mu = \left(\frac{\partial F}{\partial N}\right)_{T, V}$$

**Proof.** From $\ln P_r = -\beta E_r - \ln Z$ it follows that $S = k_B\beta\sum_r P_rE_r + k_B\ln Z = \frac{U}{T} + k_B\ln Z$, so $F = -k_BT\ln Z$. Let us check that this really is the thermodynamic entropy. We write it as $S = k_B(\beta U + \ln Z)$. For fixed levels $\mathrm d(\ln Z) = -U\,\mathrm d\beta$, so

$$\mathrm dS = k_B\left(\beta\,\mathrm dU + U\,\mathrm d\beta - U\,\mathrm d\beta\right) = k_B\beta\,\mathrm dU$$

This is $\mathrm dS = \mathrm dU/T$. In general $\mathrm dU = T\,\mathrm dS - p\,\mathrm dV + \mu\,\mathrm dN$. This gives $\mathrm dF = -S\,\mathrm dT - p\,\mathrm dV + \mu\,\mathrm dN$ and all three relations. $\blacksquare$

*Preizkus:* a system has a single state with energy $0$. $Z = 1$, $F = 0$, $S = 0$.

:::premisli
A molecule has two forms. The first is one state with a lower energy; the second has a higher energy and many states. Why does the first prevail at low temperature and the second at high temperature, and which quantity decides this?
---
What decides is the free energy of the form. The sum over $g$ states with energy $\varepsilon$ is $g\,\mathrm e^{-\varepsilon/(k_BT)}$, so $F = \varepsilon - k_BT\ln g$. At low $T$ the energy matters, at high temperature the number of states, because the term $k_BT\ln g$ increases with temperature. The two forms are equally common when their free energies are equal, that is, at $\varepsilon = k_BT\ln g$. This is also the simplest model for the melting of a DNA hairpin.
:::

### Fourth piece: independent parts multiply

If the energy is a sum of independent contributions, $E = E_a + E_b$, and every state of the first part can occur with every state of the second, the sum factorises:

$$Z = Z_aZ_b, \qquad \ln Z = \ln Z_a + \ln Z_b$$

Free energies, energies and entropies therefore add up. For $N$ identical independent particles we distinguish two cases:

- **Distinguishable** (each at its own site in the crystal): $Z = z^N$.
- **Indistinguishable** (a gas): swapping two molecules does not give a new state. The product $z^N$ counts every arrangement over different states $N!$ times, so
$$Z \approx \frac{z^N}{N!}$$

The approximation holds if there are far more accessible single-particle states than particles, so that two are almost never in the same one. What happens when this is not the case is explained in the lesson on quantum gases.

*Preizkus:* a protein has two independent binding sites. An empty one has weight $1$, an occupied one $x$, so for each $z = 1 + x$. Together $Z = (1 + x)^2$; the term $2x$ counts both ways with one bound molecule.

### Two basic building blocks

**Two levels** with spacing $\varepsilon$ and upper-level degeneracy $g$: $z = 1 + g\,\mathrm e^{-\beta\varepsilon}$.

A **harmonic oscillator** with energies $\hbar\omega\left(n + \frac{1}{2}\right)$ gives a geometric series:

$$z = \frac{\mathrm e^{-x/2}}{1 - \mathrm e^{-x}}, \qquad x = \frac{\hbar\omega}{k_BT}$$

$$U = \frac{\hbar\omega}{2} + \frac{\hbar\omega}{\mathrm e^x - 1}$$

$$C = k_B\,\frac{x^2\,\mathrm e^x}{(\mathrm e^x - 1)^2}$$

:::risba graf
opis: Heat capacity in units of k as a function of kT divided by the level spacing. Oscillator, dashed: almost 0 at low temperature, then it rises and approaches 1. Two levels with upper-level degeneracy {g}, solid line: a peak at an intermediate temperature, then a fall towards 0. For g = 1 the peak is 0.44.
x: 0 .. 3 | 0,5 | kT/ε
y: 0 .. 1,6 | 0,2 | C/k
drsnik: g | 1 .. 5 | 1 | 1 | degeneracy of the upper level
f: (1/x)^2*exp(1/x)/(exp(1/x)-1)^2 | oranžna črtkano | 0,05 .. 3
f: g*(1/x)^2*exp(1/x)/(exp(1/x)+g)^2 | modra debelo | 0,05 .. 3
podnapis: Dashed: oscillator (ε = ħω); solid: two levels with g = {g}
:::

Both curves start at zero: when $k_BT$ is much smaller than the spacing, the system cannot be excited. For the oscillator there is always another level available, so $C$ approaches the classical value $k_B$. Two levels saturate and $C$ falls again; the peak is called the **Schottky anomaly**. In the app, increase $g$ and observe what happens to the height and position of the peak.

Two levels with a very large $g$ are also the model of the DNA hairpin from the start of the lesson. Before we calculate, let us guess. In the sketch each state has a column of height $\mathrm e^{-E/(RT)}$; the energy is per mole, so $R$ appears instead of $k_B$. At what temperature are half the strands open? Predict, then heat, watching both the total height of the columns $z$ and the peak of $C$. Then let there be ten times more open states: by how much does this temperature shift? The formula for $T_m$, with which you can also calculate the shift, is derived in Example 3.

:::skica taljenje-lasnice/lasnica
opis: Interactive sketch. A DNA hairpin has one closed state with energy 0 and g open ones with energy 120 kJ/mol; the data are made up. The student predicts at what temperature half the strands are open, and heats from 290 to 370 K. For g = 10 to the power 19 this is at 329.9 K: one open column has a height of 10 to the power minus 19, all of them together 1, so the total height is z = 2. The peak of the heat capacity, 3.98 kJ/(mol K), is almost there too. At 310 K, 5.7% of the strands are open. Ten times more open states lower the temperature to 313.4 K, ten times fewer raise it to 348.2 K.
:::

### Monatomic gas

Let the atom have a single ground state and too little thermal energy to reach the excited ones, like argon in a room. The states of its motion in a box are so dense that the sum is replaced by an integral over positions and momenta, divided by $h^3$ (one state per volume $h^3$ of phase space):

$$z = \frac{V}{h^3}\left(\int_{-\infty}^{\infty}\mathrm e^{-\beta p_x^2/(2m)}\,\mathrm dp_x\right)^3 = \frac{V}{\lambda^3}$$

$$\lambda = \frac{h}{\sqrt{2\pi mk_BT}}$$

Each of the three equal integrals is $\sqrt{2\pi mk_BT}$. $\lambda$ is the **thermal wavelength**. The condition for $Z = z^N/N!$ is $\frac{N}{V}\lambda^3 \ll 1$. For argon in a room the value is approximately $10^{-7}$.

Stirling's approximation $\ln N! \approx N\ln N - N$ gives $\ln Z \approx N\ln\frac{V}{N\lambda^3} + N$. From this and $\lambda \propto T^{-1/2}$ we obtain everything:

- $p = k_BT\,\frac{\partial\ln Z}{\partial V} = \frac{Nk_BT}{V}$, the ideal gas equation;
- $U = \frac{3}{2}Nk_BT$, which you already know from kinetic theory;
- the entropy (**Sackur-Tetrode equation**):

$$S = Nk_B\left(\ln\frac{V}{N\lambda^3} + \frac{5}{2}\right)$$

It contains the Planck constant. The entropy of a gas, measured with a calorimeter, therefore reveals the quantum nature of the states.

### Molecules

As long as rotation and vibration are almost independent, $z = z_{\mathrm{tr}}\,z_{\mathrm{rot}}\,z_{\mathrm{vib}}\,z_{\mathrm{el}}$ and their contributions add up. For a linear molecule at $T \gg \theta$

$$z_{\mathrm{rot}} \approx \frac{T}{\sigma\theta}, \qquad \theta = \frac{hcB}{k_B}$$

$B$ is the rotational constant, and $\sigma$ tells us how many rotations map the molecule onto itself: $2$ for $\mathrm{N_2}$, $1$ for $\mathrm{CO}$. Since $\ln z_{\mathrm{rot}} = \ln T + \text{const.}$, rotation contributes $k_B$ per molecule to $C_V$.

:::premisli
Why are the heat capacities $C_V$ of nitrogen, oxygen and similar light diatomic gases at room temperature close to $\frac{5}{2}k_B$ per molecule and not $\frac{7}{2}k_B$, the value given by the classical calculation including vibration?
---
Rotational spacings are usually much smaller than $k_BT$, so rotation contributes its full $k_B$ in addition to the $\frac{3}{2}k_B$ of translational motion. The vibrational quantum of light diatomic molecules at room temperature is much larger than $k_BT$. Almost all the molecules are in the lowest vibrational state, and heat hardly changes that. In heavy molecules with a weak bond, for example $\mathrm{I_2}$, where the vibrational quantum corresponds to approximately $310\,\mathrm K$, vibration contributes even at room temperature.
:::

## Rešeni primeri

The examples use $k_B = 1.380649 \cdot 10^{-23}\,\mathrm{J/K}$, $h = 6.62607 \cdot 10^{-34}\,\mathrm{J\,s}$, $R = 8.31446\,\mathrm{J/(mol\,K)}$ and $\mathrm u = 1.66054 \cdot 10^{-27}\,\mathrm{kg}$.

### Example 1 (easier): a channel in a cell membrane

A model of an ion channel has three non-degenerate states: closed with energy $0$, open with $2.0\,k_BT$ and blocked with $-1.0\,k_BT$ (made-up data). Calculate $Z$, the probabilities, $U$, $F$ and $S$.

**Podatki:** $E/(k_BT) = 0$; $2.0$; $-1.0$
**Iščemo:** $Z$, $P_r$, $U$, $F$, $S$

:::formula
$Z = \sum_r \mathrm e^{-\beta E_r}$, $\quad U = \sum_r E_rP_r$, $\quad F = -k_BT\ln Z$, $\quad S = \dfrac{U - F}{T}$
:::

**Rešitev:**

1. $Z = 1 + \mathrm e^{-2} + \mathrm e^{1} \approx 3.854$.
2. We divide each term by $Z$: closed $\dfrac{1}{3.854} \approx 0.259$, open $\dfrac{0.1353}{3.854} \approx 0.035$, blocked $\dfrac{2.7183}{3.854} \approx 0.705$.
3. $\dfrac{U}{k_BT} = 2 \cdot 0.0351 - 0.7054 \approx -0.635$.
4. $\dfrac{F}{k_BT} = -\ln 3.854 \approx -1.349$.
5. $\dfrac{S}{k_B} = -0.635 + 1.349 = 0.714$.
6. Answer: the channel is open $3.5\,\%$ of the time. The entropy is less than $\ln 3 \approx 1.10$ (in units of $k_B$), because the states are not equally probable.

### Example 2: vibration of nitrogen

The vibrational transition of the $\mathrm{N_2}$ molecule has a wavenumber of $2329.9\,\mathrm{cm^{-1}}$. Calculate the molar heat capacity $C_p$ at $300$ and $1000\,\mathrm K$. The tabulated value at $1000\,\mathrm K$ is $32.69\,\mathrm{J/(mol\,K)}$.

**Podatki:** $\tilde\nu = 2329.9\,\mathrm{cm^{-1}}$, $k_B/(hc) = 0.695035\,\mathrm{cm^{-1}/K}$
**Iščemo:** $C_p(300\,\mathrm K)$, $C_p(1000\,\mathrm K)$

:::formula
$\dfrac{C_p}{R} = \dfrac{7}{2} + \dfrac{x^2\,\mathrm e^x}{(\mathrm e^x - 1)^2}$, $\quad x = \dfrac{hc\tilde\nu}{k_BT}$
:::

**Rešitev:**

1. Translational motion contributes $\frac{3}{2}R$, rotation $R$, and the work at constant pressure another $R$: together $\frac{7}{2}R$. We add the vibration.
2. $\dfrac{hc\tilde\nu}{k_B} = \dfrac{2329.9}{0.695035} \approx 3352$ (in $\mathrm K$).
3. At $300\,\mathrm K$ we have $x \approx 11.17$, and the vibrational term is $11.17^2 \cdot \mathrm e^{-11.17} \approx 0.0018$. Therefore $C_p \approx 3.502 \cdot 8.31446 \approx 29.1$ (in $\mathrm{J/(mol\,K)}$).
4. At $1000\,\mathrm K$ we have $x = 3.352$, and the vibrational term is
   $$\frac{3.352^2 \cdot \mathrm e^{3.352}}{(\mathrm e^{3.352} - 1)^2} \approx 0.4225$$
   $$C_p = 3.9225 \cdot 8.31446 \approx 32.61\,\mathrm{J/(mol\,K)}$$
5. Answer: $29.1$ and $32.6\,\mathrm{J/(mol\,K)}$. We differ from the table at $1000\,\mathrm K$ by $0.2\,\%$. A real molecule is not exactly harmonic and stretches as it rotates.

### Example 3 (exam level): a DNA hairpin

Let us solve the question from the start: one closed state with energy $0$ and $g = 1.0 \cdot 10^{19}$ open ones with molar energy $\varepsilon = 120\,\mathrm{kJ/mol}$ (made-up data; they also include the effect of water). (a) Find the melting temperature $T_m$ at which half are open. (b) What fraction is open at $310\,\mathrm K$? (c) Derive the excess molar heat capacity and its value at $T_m$. (d) Estimate the width of the transition.

**Podatki:** $g = 1.0 \cdot 10^{19}$, $\varepsilon = 120\,\mathrm{kJ/mol}$, $T = 310\,\mathrm K$
**Iščemo:** $T_m$, the fraction $f$, $C(T_m)$, the width

:::formula
$z = 1 + K$, $\quad K = g\,\mathrm e^{-\varepsilon/(RT)}$, $\quad f = \dfrac{K}{1 + K}$
:::

**Rešitev:**

1. (a) Half means $K = 1$, so $\varepsilon = RT_m\ln g$. Since $\ln g \approx 43.749$,
   $$T_m = \frac{120\,000}{8.31446 \cdot 43.749} \approx 329.9\,\mathrm K$$
2. (b) $\ln K = 43.749 - \dfrac{120\,000}{8.31446 \cdot 310} \approx -2.808$, so $K \approx 0.0603$ and $f = \dfrac{0.0603}{1.0603} \approx 0.057$.
3. (c) The average molar energy is $U = \varepsilon f$. From $\frac{\mathrm d\ln K}{\mathrm dT} = \frac{\varepsilon}{RT^2}$ it follows that $\frac{\mathrm df}{\mathrm dT} = f(1 - f)\frac{\varepsilon}{RT^2}$ and
   $$C = \frac{\varepsilon^2}{RT^2}\,f(1 - f)$$
4. The peak is almost exactly at $T_m$, where $f(1 - f) = \frac{1}{4}$:
   $$C = \frac{120\,000^2}{4 \cdot 8.31446 \cdot 329.9^2} \approx 3.98 \cdot 10^3\,\mathrm{J/(mol\,K)}$$
5. (d) The tangent at $T_m$ goes from $f = 0$ to $1$ over a width of $\dfrac{1}{f'} = \dfrac{4RT_m^2}{\varepsilon} = \dfrac{4 \cdot 8.31446 \cdot 329.9^2}{120\,000} \approx 30.2$ (in $\mathrm K$).
6. Answer: $T_m \approx 330\,\mathrm K$ ($57\,^\circ\mathrm C$), at $310\,\mathrm K$ the open fraction is $5.7\,\%$, the peak is $4.0\,\mathrm{kJ/(mol\,K)}$, and the transition is approximately $30\,\mathrm K$ wide. One short strand does not have a true phase transition; for the same $T_m$ the transition is sharper if $\varepsilon$ is larger. *Preizkus:* in the hairpin sketch in the Explanation, after heating, drag the handle to $310\,\mathrm K$ and compare the fraction with (b).

### Example 4: your turn – the entropy of argon

Calculate the molar entropy of argon ($39.948\,\mathrm u$) at $298.15\,\mathrm K$ and $1\,\mathrm{bar}$, and compare it with the tabulated value $154.846\,\mathrm{J/(mol\,K)}$.

**Podatki:** $m = 39.948\,\mathrm u$, $T = 298.15\,\mathrm K$, $p = 1.00000 \cdot 10^5\,\mathrm{Pa}$
**Iščemo:** the molar entropy $S$

:::formula
$S = R\left(\ln\dfrac{v}{\lambda^3} + \dfrac{5}{2}\right)$, $\quad v = \dfrac{V}{N} = \dfrac{k_BT}{p}$, $\quad \lambda = \dfrac{h}{\sqrt{2\pi mk_BT}}$
:::

**Rešitev:**

1. $m = 39.948 \cdot 1.66054 \cdot 10^{-27} \approx 6.6335 \cdot 10^{-26}$ (in $\mathrm{kg}$) and $k_BT \approx 4.1164 \cdot 10^{-21}\,\mathrm J$.
2. The thermal wavelength:
   $$2\pi mk_BT = 2\pi \cdot 6.6335 \cdot 10^{-26} \cdot 4.1164 \cdot 10^{-21} \approx 1.7157 \cdot 10^{-45}$$
   $$\lambda = \frac{6.62607 \cdot 10^{-34}}{\sqrt{1.7157 \cdot 10^{-45}}} \approx 1.5997 \cdot 10^{-11}\,\mathrm m$$
3. The volume per atom is $v = \dfrac{4.1164 \cdot 10^{-21}}{10^5} = 4.1164 \cdot 10^{-26}$ (in $\mathrm{m^3}$).
4. Continue on your own: calculate $\ln(v/\lambda^3)$ and the entropy.

:::premisli
Argon at $298.15\,\mathrm K$ and $1\,\mathrm{bar}$ has a thermal wavelength of $1.5997 \cdot 10^{-11}\,\mathrm m$ and a volume of $4.1164 \cdot 10^{-26}\,\mathrm{m^3}$ per atom. What is its molar entropy? What would you get without dividing by $N!$?
---
$v/\lambda^3 \approx 1.0055 \cdot 10^7$, and the logarithm is $16.124$. The entropy is $8.31446 \cdot 18.624 \approx 154.85\,\mathrm{J/(mol\,K)}$, the same as in the table. Without $N!$ the logarithm would contain the whole volume $V$ instead of $V/N$. The entropy per mole would depend on the size of the container: two equal moles together would have more than twice the entropy of one.
:::

## Pogoste napake

- **Summing over levels without the degeneracy.** $Z$ is a sum over states. In Example 3, without $g$ the closed form would prevail at every temperature.
- **“$Z$ is a probability.”** A probability is a term divided by $Z$. $Z$ itself can be enormous, and its value depends on the choice of the zero of energy.
- **$Z = Nz$ instead of $z^N$.** The states of independent parts multiply; it is the logarithms that add up.
- **$N!$ everywhere or nowhere.** You need it for a gas, but not for atoms at fixed sites in a crystal.
- **Deriving $U$ from $F$.** $U$ is not $-\frac{\partial F}{\partial T}$; that is the entropy. The correct relation is $U = F + TS$.

## Povzetek

- **The partition function** is a sum over all states; with the zero of energy in the ground state it is approximately the number of accessible states:

$$Z = \sum_r \mathrm e^{-E_r/(k_BT)}$$

- **Energy and its fluctuations:**

$$U = -\frac{\partial\ln Z}{\partial\beta}$$

$$C_V = \frac{\langle E^2\rangle - \langle E\rangle^2}{k_BT^2}$$

- **The free energy** gives $S$, $p$ and $\mu$ through derivatives with respect to $T$, $V$ and $N$:

$$F = -k_BT\ln Z$$

- **Independent parts:** $Z = Z_aZ_b$; distinguishable particles $z^N$, dilute gas $z^N/N!$.
- **The oscillator** approaches $C = k_B$ at high $T$; **two levels** have a peak and then a fall.
- **Monatomic gas:** $z = V/\lambda^3$, which gives $pV = Nk_BT$, $U = \frac{3}{2}Nk_BT$ and the absolute entropy.

## Za izpit

You should be able to state:

- the definition of $Z$, its meaning and its limit at low temperature;
- the derivation of $U$ and of the relation between $C_V$ and the energy fluctuations;
- the proof of $F = -k_BT\ln Z$ and the derivatives that give $S$, $p$, $\mu$;
- when $z^N$ holds, when $z^N/N!$ holds, and the condition $\frac{N}{V}\lambda^3 \ll 1$;
- the derivation for two levels, the oscillator and the monatomic gas.

### Task 1

A surface has $M$ identical sites. Each can bind at most one argon atom with binding energy $\varepsilon_0 = 0.10\,\mathrm{eV}$ (a made-up value); the bound atoms do not affect one another, and we neglect their vibration. (a) Write down $Z$ for $N$ bound atoms and derive their chemical potential. (b) Derive the chemical potential of a monatomic gas. (c) Derive the coverage $\Theta = N/M$ in equilibrium with the gas at pressure $p$. (d) Calculate $\Theta$ at $10\,\mathrm{kPa}$ and temperatures of $80$ and $300\,\mathrm K$; $m = 6.6335 \cdot 10^{-26}\,\mathrm{kg}$, $1\,\mathrm{eV} = 1.602177 \cdot 10^{-19}\,\mathrm J$.

**Rešitev:**

1. (a) $N$ occupied sites can be chosen in $\binom{M}{N}$ ways, all with energy $-N\varepsilon_0$:
   $$Z = \binom{M}{N}\,\mathrm e^{\beta N\varepsilon_0}$$
2. By Stirling's approximation $\frac{\partial}{\partial N}\ln\binom{M}{N} = \ln\frac{M - N}{N}$, so $\mu_{\mathrm{bound}} = -\varepsilon_0 + k_BT\ln\frac{\Theta}{1 - \Theta}$.
3. (b) $F = -k_BT\left(N\ln\frac{V}{N\lambda^3} + N\right)$, so $\mu_{\mathrm{gas}} = k_BT\ln\frac{N\lambda^3}{V} = k_BT\ln\frac{p\lambda^3}{k_BT}$. Here $N$ counts the gas atoms.
4. (c) The exchange of atoms equalises the chemical potentials. This gives $\frac{\Theta}{1 - \Theta} = \frac{p}{p_0}$ and
   $$\Theta = \frac{p}{p + p_0}, \qquad p_0 = \frac{k_BT}{\lambda^3}\,\mathrm e^{-\varepsilon_0/(k_BT)}$$
   This is the Langmuir isotherm. At $p = p_0$ half the sites are occupied.
5. (d) At $80\,\mathrm K$ we have $\lambda \approx 3.088 \cdot 10^{-11}\,\mathrm m$, $\dfrac{k_BT}{\lambda^3} \approx 3.75 \cdot 10^{10}\,\mathrm{Pa}$ and $\dfrac{\varepsilon_0}{k_BT} \approx 14.51$. This gives $p_0 \approx 1.88 \cdot 10^4\,\mathrm{Pa}$ and $\Theta = \dfrac{10}{10 + 18.8} \approx 0.35$.
6. At $300\,\mathrm K$ we have $\lambda \approx 1.595 \cdot 10^{-11}\,\mathrm m$, $\dfrac{\varepsilon_0}{k_BT} \approx 3.868$ and $p_0 \approx 2.13 \cdot 10^{10}\,\mathrm{Pa}$. Therefore $\Theta \approx 4.7 \cdot 10^{-7}$.
7. Answer: at $80\,\mathrm K$, $35\,\%$ of the sites are occupied, at $300\,\mathrm K$ less than one millionth. Heating cleans the surface; the gas “wins” because of its enormous number of states, not because of energy.

### Task 2

A mole of independent spins $\frac{1}{2}$ in a crystal has two states with energies $\mp\mu_BB$, $\mu_B/k_B = 0.671714\,\mathrm{K/T}$. (a) Derive $Z$, $F$, the entropy and the magnetic moment $p_m = -\frac{\partial F}{\partial B}$. (b) What is the entropy at $1.00\,\mathrm K$ in a field of $2.00\,\mathrm T$? (c) How much heat do the spins give off when the field is slowly increased from a very small value to $2.00\,\mathrm T$ at a constant temperature of $1.00\,\mathrm K$? (d) We then insulate them thermally and slowly reduce the field to $0.100\,\mathrm T$. What is the final temperature? Why do we not reach absolute zero as $B$ tends to $0$?

**Rešitev:**

1. (a) $z = \mathrm e^y + \mathrm e^{-y} = 2\cosh y$, where $y = \frac{\mu_BB}{k_BT}$. The spins are at fixed sites, so $Z = z^N$ and $F = -Nk_BT\ln(2\cosh y)$.
2. Differentiation gives
   $$p_m = N\mu_B\tanh y$$
   $$S = Nk_B\left[\ln(2\cosh y) - y\tanh y\right]$$
3. (b) $y = 0.671714 \cdot 2.00 \approx 1.3434$, so $\ln(2\cosh y) - y\tanh y \approx 0.2372$ and $S = 8.31446 \cdot 0.2372 \approx 1.97$ (in $\mathrm{J/K}$).
4. (c) In a very small field $S = R\ln 2 \approx 5.76\,\mathrm{J/K}$. The change is reversible, so the heat given off is $1.00 \cdot (5.763 - 1.972) \approx 3.79$ (in $\mathrm J$).
5. (d) In a slow change with thermal insulation $S$ is constant. It depends only on $y$, and hence on $B/T$:
   $$T_2 = 1.00 \cdot \frac{0.100}{2.00} = 0.0500\,\mathrm K$$
6. Answer: $S = 1.97\,\mathrm{J/K}$, heat given off $3.79\,\mathrm J$, final temperature $50\,\mathrm{mK}$ (if we neglect the heat capacity of the crystal lattice). At very small $B$ the model fails: the spins feel the weak field of their neighbours, which we cannot switch off, so the level spacing does not tend to zero. This is **adiabatic demagnetisation**.

### Task 3

a) Define $Z$ and derive $U = -\frac{\partial\ln Z}{\partial\beta}$ and $C_V = \frac{\langle E^2\rangle - \langle E\rangle^2}{k_BT^2}$. b) Prove $F = -k_BT\ln Z$. c) Decide, with justification, whether this is true: “Two systems with the same heat capacity $C_V(T)$ at all temperatures have the same partition function.”

**Rešitev:**

1. a) $Z = \sum_r\mathrm e^{-\beta E_r}$. The first derivative is $\frac{\partial Z}{\partial\beta} = -\sum_rE_r\mathrm e^{-\beta E_r} = -Z\langle E\rangle$, so $U = -\frac{\partial\ln Z}{\partial\beta}$.
2. The second derivative is $\frac{\partial^2Z}{\partial\beta^2} = Z\langle E^2\rangle$. Therefore $\frac{\partial^2\ln Z}{\partial\beta^2} = \langle E^2\rangle - \langle E\rangle^2 = -\frac{\partial U}{\partial\beta}$. With $\frac{\partial\beta}{\partial T} = -\frac{1}{k_BT^2}$ we obtain $C_V = \frac{\langle E^2\rangle - \langle E\rangle^2}{k_BT^2}$.
3. b) We substitute $\ln P_r = -\beta E_r - \ln Z$ into $S = -k_B\sum_rP_r\ln P_r$. We obtain $S = \frac{U}{T} + k_B\ln Z$, so $U - TS = -k_BT\ln Z$.
4. c) Not true. $C_V$ determines the second derivative of $\ln Z$ with respect to $\beta$, so it determines $\ln Z$ only up to a term $a - \beta E_0$ with arbitrary constants $a$ and $E_0$. The constant $E_0$ shifts the zero of energy, while $a = \ln g_0$ multiplies the number of all states. Example: an independent spin with no field doubles $Z$ but does not change $C_V$.

## Drugače: Na sliki

Draw the ladder of states of an oscillator and above each state place a column of height $\mathrm e^{-E/(k_BT)}$, with the energy measured from the ground state. $z$ is the *total height of all the columns*. Cold, $k_BT = \hbar\omega$:

:::risba stolpci
opis: Boltzmann factors of the oscillator states for kT equal to the level spacing: 1; 0.368; 0.135; 0.050; 0.018; 0.007. They fall quickly, and the sum of all of them is 1.58.
os: Boltzmann factor
korak: 0,2
stolpec: 0 | 1
stolpec: 1 | 0,368
stolpec: 2 | 0,135
stolpec: 3 | 0,050
stolpec: 4 | 0,018
stolpec: 5 | 0,007
podnapis: Cold: the sum of all the columns is 1.58
:::

Three times hotter, $k_BT = 3\hbar\omega$:

:::risba stolpci
opis: Boltzmann factors of the oscillator states for kT equal to three level spacings: 1; 0.717; 0.513; 0.368; 0.264; 0.189; 0.135; 0.097. They fall slowly, and the sum of all of them, including those not drawn, is 3.53.
os: Boltzmann factor
korak: 0,2
stolpec: 0 | 1
stolpec: 1 | 0,717
stolpec: 2 | 0,513
stolpec: 3 | 0,368
stolpec: 4 | 0,264
stolpec: 5 | 0,189
stolpec: 6 | 0,135
stolpec: 7 | 0,097
podnapis: Hot: the sum of all the columns, including those not drawn, is 3.53
:::

You can read everything from the picture. The probability of a state is the share of its column in the total height: the ground state has $1/1.58 \approx 0.63$ when cold and $1/3.53 \approx 0.28$ when hot. The energy $U$ is the centre of mass of the columns. The heat capacity is related to how widely they are spread out.

## Drugače: Bolj natančno

**Equipartition from the integral.** Let the energy of a classical system be $E = aq^2 + E'$, where $E'$ does not depend on $q$, and $a > 0$. The contribution of this variable is

$$\int_{-\infty}^{\infty}\mathrm e^{-\beta aq^2}\,\mathrm dq = \sqrt{\frac{\pi}{a\beta}}$$

The logarithm contains $-\frac{1}{2}\ln\beta$, so every quadratic term contributes $U = \frac{1}{2}k_BT$ regardless of $a$. The condition is that we may replace the sum with an integral, that is, that the level spacings are much smaller than $k_BT$.

**When the sum does not exist.** A free hydrogen atom in infinite space has infinitely many bound levels with energy less than $13.6\,\mathrm{eV}$ above the ground level and with degeneracy $2n^2$. The sum therefore diverges at every $T > 0$. In a gas, atoms have a finite space available and very extended states disappear. That is why the sum is cut off for stellar atmospheres.

**General form.** In quantum mechanics $Z = \mathrm{Tr}\,\mathrm e^{-\beta\hat H}$, the trace over the whole state space. It is independent of the chosen basis. For indistinguishable particles the trace includes only symmetric or only antisymmetric states. This is where $1/N!$ comes from, as an approximation for a dilute gas.

**Exchange of particles.** If the system also exchanges particles with the reservoir, the weight becomes $\mathrm e^{-\beta(E_r - \mu N_r)}$. We will use this **grand canonical** sum to treat quantum gases.

## Drugače: Uporaba v stroki

**Biophysics.** A calorimeter can measure $C(T)$ of a DNA solution as in Example 3. The area under the peak, divided by the amount of strands in moles, is the molar energy of the transition. From the shape of the peak, the two-state model gives us $\varepsilon$ a second time. If the values differ by more than the measurement error allows, the two-state model is not suitable for this sample.

**Astrophysics.** An absorption line tells us how many atoms are in its lower level. In thermal equilibrium we obtain the number of all atoms in the same ionisation stage by multiplying this population by $\frac{z}{g_i}\,\mathrm e^{E_i/(k_BT)}$. For this we need the temperature and the atomic partition function $z$.

**Low-temperature physics.** The Schottky peak in the heat capacity reveals the spacing $\varepsilon$ between two levels. For two non-degenerate levels the peak is at $T \approx 0.42\,\varepsilon/k_B$. A peak at $1\,\mathrm K$ therefore means a spacing of approximately $0.2\,\mathrm{meV}$.

## Preveri se

? A molecule has four non-degenerate states. The figure shows their Boltzmann factors (made-up data). What is the probability of state B?
:::risba stolpci
opis: Boltzmann factors of four states: A 1.0; B 0.6; C 0.3 and D 0.1.
os: Boltzmann factor
korak: 0,2
stolpec: A | 1
stolpec: B | 0,6
stolpec: C | 0,3
stolpec: D | 0,1
:::
= 0.30 | 0.01
~ 0.6 | This is the Boltzmann factor, not the probability. It must be divided by the sum of all of them.
~ 0.25 | The states are not equally probable, because they have different energies.
~ 0.375 | You divided by 1.6. The sum must include all four states.
> $Z = 1 + 0.6 + 0.3 + 0.1 = 2$, so $P_B = \frac{0.6}{2} = 0.30$.

? Approximately how many rotational states are accessible to a $\mathrm{N_2}$ molecule ($\sigma = 2$, $\theta = 2.86\,\mathrm K$) at $300\,\mathrm K$? Estimate $z_{\mathrm{rot}}$.
= 52 | 3
~ 105 | You left out the symmetry number 2. A rotation by half a turn maps N₂ onto itself.
~ 210 | You multiplied by the symmetry number instead of dividing.
> $z_{\mathrm{rot}} \approx \frac{T}{\sigma\theta} = \frac{300}{2 \cdot 2.86} \approx 52$.

? Why does the heat capacity of an oscillator tend to zero at low temperature?
- The oscillator stops and no longer has any energy.
~ In the ground state it has energy ½ħω. This does not change with temperature, so it does not contribute to C.
+ The first quantum is much larger than $k_BT$, so the probability of excitation, and with it $U$, hardly changes.
- $Z$ tends to zero, so there are no states left.
~ The ground state remains. With the zero of energy there, z tends to 1.
- The equipartition theorem gives $k_BT$, and this tends to zero.
~ By equipartition, C would be k at every temperature. The theorem does not hold at low temperature.
> The probability of excitation is approximately $\mathrm e^{-\hbar\omega/(k_BT)}$ and tends to zero faster than any power of $T$.

? A measurement of the magnetic contribution to the heat capacity of a crystal shows a single peak: it tends to zero at very low *and* at high temperatures. What can you conclude about the levels?
- The levels are equally spaced and there are infinitely many of them.
~ That is an oscillator; its C approaches k and does not fall.
- The levels are continuous, as for a free particle.
~ Free motion gives a constant C, also at high temperature.
+ The energy of the contribution is bounded above: there are finitely many levels, and they saturate at high $T$.
- The system has a single level.
~ One level has constant energy, so C is zero everywhere and there is no peak.
> When all the states are almost equally populated, heating hardly increases the energy any more. This is the Schottky anomaly.

? An antibody has two identical, independent binding sites. At a given concentration the weight of an occupied site is $x = 2$ (a made-up value) and that of an empty one $1$. What is the probability that both are occupied?
= 0.44 | 0.01
~ 0.67 | This is the probability that one particular site is occupied. For both, square it.
~ 0.57 | In the sum you counted the state with one occupied site once. It is possible in two ways.
~ 0.33 | The options of zero, one and two occupied sites are not equally probable.
> $Z = (1 + 2)^2 = 9$, the weight of both occupied is $2^2 = 4$, so $\frac{4}{9} \approx 0.44$.

:::simboli
Z, Z_a, Z_b | partition function of the system | Z = \sum_r \mathrm e^{-\beta E_r} | –
z | partition function of one particle | | –
z_{\mathrm{tr}}, z_{\mathrm{rot}}, z_{\mathrm{vib}}, z_{\mathrm{el}} | contributions of translational motion, rotation, vibration and electrons | | –
r | label of a microstate | | –
E_r | energy of microstate r | | J
E_0 | shift of the zero of energy | | J
E, E_a, E_b | energy of the system | | J
P_r | probability of microstate r | P_r = \frac{\mathrm e^{-\beta E_r}}{Z} | –
\beta | inverse temperature | \beta = \frac{1}{k_BT} | J^{-1}
T, T_2 | temperature | | K
T_m | temperature at which half are open | T_m = \frac{\varepsilon}{R\ln g} | K
U | average (internal) energy | U = -\frac{\partial\ln Z}{\partial\beta} | J
C_V, C | heat capacity | C_V = \frac{\partial U}{\partial T} | J/K
C_p | molar heat capacity at constant pressure | | J/(mol\,K)
F | Helmholtz free energy | F = -k_BT\ln Z | J
S | entropy | S = \frac{U - F}{T} | J/K
p | pressure | p = -\left(\frac{\partial F}{\partial V}\right)_{T, N} | Pa
p_0 | pressure at half coverage | p_0 = \frac{k_BT}{\lambda^3}\,\mathrm e^{-\varepsilon_0/(k_BT)} | Pa
p_x | component of momentum | | kg\,m/s
\mu, \mu_{\mathrm{bound}}, \mu_{\mathrm{gas}} | chemical potential | \mu = \left(\frac{\partial F}{\partial N}\right)_{T, V} | J
V | volume | | m^3
v | volume per atom | v = \frac{V}{N} | m^3
N | number of particles | | –
M | number of binding sites | | –
\Theta | surface coverage | \Theta = \frac{N}{M} | –
g, g_i | degeneracy of a level | | –
\varepsilon | level spacing, in Example 3 per mole | | J
\varepsilon_0 | binding energy of an atom on the surface | | J
K | ratio of the open to the closed form | K = g\,\mathrm e^{-\varepsilon/(RT)} | –
f | fraction of open strands | f = \frac{K}{1 + K} | –
x | ratio of the quantum to the thermal energy; for binding, the weight of an occupied site | x = \frac{\hbar\omega}{k_BT} | –
y | ratio of the magnetic to the thermal energy | y = \frac{\mu_BB}{k_BT} | –
\omega | angular frequency of the oscillator | | s^{-1}
\hbar | reduced Planck constant | \hbar = \frac{h}{2\pi} | J\,s
h | Planck constant | | J\,s
c | speed of light | | m/s
\tilde\nu | wavenumber of the vibrational transition | | cm^{-1}
\lambda | thermal wavelength | \lambda = \frac{h}{\sqrt{2\pi mk_BT}} | m
m | mass of an atom | | kg
\theta | rotational temperature | \theta = \frac{hcB}{k_B} | K
B | rotational constant; in Task 2 the magnetic field | | cm^{-1}
\sigma | symmetry number of the molecule | | –
p_m | magnetic moment | p_m = -\frac{\partial F}{\partial B} | J/T
\mu_B | Bohr magneton | | J/T
k_B | Boltzmann constant | | J/K
R | universal gas constant | R = N_Ak_B | J/(mol\,K)
N_A | Avogadro constant | | mol^{-1}
q | classical variable in the quadratic term | |
a | positive constant of the quadratic term | |
e | base of natural logarithms | | –
d | differential sign | |
:::

<<RACUN
vrednost: 1+exp(-2)+exp(1) | 3.8536
vrednost: exp(1)/3.8536 | 0.7054
vrednost: 2*0.0351-0.7054 | -0.6352
vrednost: -ln(3.8536) | -1.3490
vrednost: 2329.9/0.695035 | 3352.2
vrednost: 11.17^2*exp(-11.17) | 0.00176
vrednost: 3.352^2*exp(3.352)/(exp(3.352)-1)^2 | 0.4225
vrednost: 3.9225*8.31446 | 32.61
vrednost: ln(10^19) | 43.749
vrednost: 120000/(8.31446*43.749) | 329.90
vrednost: 43.749-120000/(8.31446*310) | -2.808
vrednost: exp(-2.808)/(1+exp(-2.808)) | 0.05689
vrednost: 120000^2/(4*8.31446*329.9^2) | 3978.4
vrednost: 4*8.31446*329.9^2/120000 | 30.16
vrednost: 39.948*1.66054 | 66.335
vrednost: 6.62607*10^(-34)/sqrt(2*pi*6.6335*10^(-26)*4.1164*10^(-21))*10^11 | 1.5997
vrednost: 4.1164*10^(-26)/(1.5997*10^(-11))^3/10^7 | 1.0055
vrednost: 8.31446*(ln(1.0055*10^7)+5/2) | 154.845
vrednost: 1.602177*10^(-20)/(1.380649*10^(-23)*80) | 14.506
vrednost: 1.380649*10^(-23)*80/(3.0882*10^(-11))^3*exp(-14.506)/10^4 | 1.880
vrednost: 10/(10+18.8) | 0.3472
vrednost: 1.602177*10^(-20)/(1.380649*10^(-23)*300) | 3.868
vrednost: 10^4/(2.13*10^10)*10^7 | 4.695
vrednost: 0.671714*2 | 1.34343
vrednost: ln(2*cosh(1.34343))-1.34343*tanh(1.34343) | 0.23717
vrednost: 8.31446*(ln(2)-0.23717) | 3.791
odvod: ln(1+g*exp(-b*w)) | b | -g*w*exp(-b*w)/(1+g*exp(-b*w))
enako: exp(-t/2)/(1-exp(-t)) | 1/(2*sinh(t/2))
vrednost: 1/(1-exp(-1)) | 1.58198
vrednost: 1/(1-exp(-1/3)) | 3.52773
vrednost: 0.6/2 | 0.3
vrednost: 300/(2*2.86) | 52.45
vrednost: 4/9 | 0.4444
vrednost: 4/7 | 0.5714
>>
