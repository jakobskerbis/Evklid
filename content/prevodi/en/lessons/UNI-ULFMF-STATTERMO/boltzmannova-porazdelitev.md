---
izvirnik: 223552f49055
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tiny plastic beads are suspended in a thin layer of water. We focus the microscope at different heights and count them. There are most of them at the bottom, and every few tens of micrometres higher up there are half as many.

A cold interstellar cloud contains $\mathrm{CN}$ molecules. From the light of a star behind the cloud, an astronomer works out how many molecules are not rotating and how many are. For every hundred that are not rotating there are approximately $40$ rotating ones.

The two experiments share neither a scale nor a substance, and yet the same formula describes both. From the first we can obtain the Boltzmann constant, from the second the temperature of a cloud that no thermometer will ever reach. What do the beads and the molecules have in common?

## Razlaga

### A tempting but wrong idea

“In equilibrium the energy is distributed evenly, so every particle has the same amount.” Let us test this on the smallest possible example. Three oscillators together have three equal portions of energy (**quanta**). How can we distribute them?

| distribution | number of ways |
|---|---|
| $3, 0, 0$ | $3$ |
| $2, 1, 0$ | $6$ |
| $1, 1, 1$ | $1$ |

There are ten ways, and the equal distribution is *just one* of them. If all are equally probable, a chosen oscillator has $0$, $1$, $2$ or $3$ quanta with probabilities $0.4$; $0.3$; $0.2$ and $0.1$. Only the *average* is equal. For fifty oscillators with fifty quanta the pattern is even more pronounced:

:::risba stolpci
opis: Probability that a chosen one of fifty oscillators with fifty quanta in total has a given number of quanta: zero 0.495, one 0.253, two 0.128, three 0.064, four 0.032, five 0.015. Each column is approximately half as high as the previous one.
os: probability
korak: 0,1
stolpec: 0 | 0,495
stolpec: 1 | 0,253
stolpec: 2 | 0,128
stolpec: 3 | 0,064
stolpec: 4 | 0,032
stolpec: 5 | 0,015
podnapis: Number of quanta of the chosen oscillator, the average is 1
:::

Each additional quantum approximately halves the probability. Where does this constant ratio come from?

### Microstates and entropy

**Definition.** A **microstate** is a complete description of the system (the quantum state of the whole). A **macrostate** is specified by the quantities we measure, for example the energy $E$, the volume $V$ and the number of particles $N$. The number of microstates belonging to a macrostate is $\Omega(E, V, N)$.

**Fundamental postulate.** In an isolated system in equilibrium, all accessible microstates are equally probable.

Two systems that hardly affect each other have $\Omega_1\Omega_2$ microstates together. Entropy, however, is additive. The logarithm turns a product into a sum:

$$S = k_B\ln\Omega$$

You already know this equation from the second law of thermodynamics. Here it will be the starting point, not a side remark.

### What temperature is

Two bodies in thermal contact share the energy $E = E_1 + E_2$. The total number of microstates is $\Omega_1(E_1)\,\Omega_2(E - E_1)$. The most probable division is the one for which the sum $S_1 + S_2$ is greatest, so:

$$\frac{\partial S_1}{\partial E_1} = \frac{\partial S_2}{\partial E_2}$$

What is equal in equilibrium is therefore not the energy, but the *derivative of entropy with respect to energy*. The quantity that is equal in equilibrium is what we call temperature.

**Definition.** The **temperature** of a system with entropy $S(E, V, N)$ is

$$\frac{1}{T} = \left(\frac{\partial S}{\partial E}\right)_{V, N}$$

Let us check the direction. If body 1 receives $\mathrm dE$, the total entropy changes by $\left(\frac{1}{T_1} - \frac{1}{T_2}\right)\mathrm dE$. It can increase only if energy goes to the body with the lower (positive) temperature. At constant $V$ and $N$, $\mathrm dE$ is the heat supplied, and we obtain the familiar $\mathrm dS = \mathrm dQ/T$.

The definition also tells us what $k_BT$ is. When we add an energy $\varepsilon$ to a body at constant temperature, $\Omega$ is multiplied by $\mathrm e^{\varepsilon/(k_BT)}$. An energy $k_BT$ therefore increases the number of microstates by a factor of $\mathrm e$. In a cold body, less energy is enough for this.

:::premisli
Two isolated bodies in contact together have ten million billion ($10^{16}$) particles. The fundamental postulate also allows microstates in which almost all the energy is in one body. Why do we never observe this?
---
Each individual microstate is equally probable, but there are incomparably fewer of those that belong to a division far from the most probable one. The number of microstates grows exponentially with the number of particles. Relative deviations from the most probable division are of the order of $1/\sqrt N$, here approximately $10^{-8}$. The second law is therefore statistical, but for large bodies it is practically without exceptions.
:::

### Count for yourself

Two small bodies made of identical oscillators share nine quanta. Body A has three oscillators, body B six. First predict how many quanta will most probably be in A, then count the arrangements. Where is the peak of the product $\Omega_A\Omega_B$, and how much lower is the neighbouring column?

Then shrink body A to a single oscillator, so that body B has eight. There is still one quantum per oscillator on average. Where do you expect the peak now? Finally, let body B be large: $49$ oscillators, with $50$ quanta in total. Compare the ratios of neighbouring columns with the previous ones. The counting formula and the same numbers are in the section “Step by step with numbers”.

:::skica delitev-kvantov/delitev
opis: Interactive sketch. Nine oscillators share nine quanta. The student predicts how many quanta are most probably in body A, then sees the number of arrangements for each division. With three oscillators in A and six in B the peak is at 2 quanta, 4752 out of 24310 arrangements; there are almost as many at 3, namely 4620. When A has a single oscillator, the peak is at 0 and the columns fall, with ratios of neighbours 0.56; 0.53; 0.50; 0.46. For fifty oscillators with fifty quanta the first ratios are 0.51; 0.51; 0.50, so almost constant.
:::

### The Boltzmann distribution

Now let the first body be small: one oscillator, one molecule or one bead. The second is a large **heat reservoir** with energy $E_R$.

**Theorem (Boltzmann distribution).** Let a system be in equilibrium with a reservoir at temperature $T$ and let it exchange only energy with it. Let the coupling be weak, and the reservoir so large that the exchanged energy does not change its temperature. Then the probability that the system is in a *microstate* $r$ with energy $E_r$ is

$$P_r = \frac{\mathrm e^{-E_r/(k_BT)}}{Z}$$

$$Z = \sum_r \mathrm e^{-E_r/(k_BT)}$$

**Derivation.** The system and the reservoir together are isolated and have energy $E_0$. When the system is in one single state $r$, the whole has as many microstates as the reservoir has:

$$P_r \propto \Omega_R(E_0 - E_r) = \mathrm e^{S_R(E_0 - E_r)/k_B}$$

We expand the entropy of the reservoir about $E_0$:

$$S_R(E_0 - E_r) \approx S_R(E_0) - \frac{E_r}{T}$$

The next term is $-\frac{E_r^2}{2T^2C_R}$, where $C_R$ is the heat capacity of the reservoir. For sufficiently large $C_R$ it is negligible. The first term is the same for all states, so what remains is $P_r \propto \mathrm e^{-E_r/(k_BT)}$. The probabilities must sum to $1$, which determines $Z$. $\blacksquare$

So a state with high energy is not rare because the system “avoids” it. It is rare because it takes energy from the reservoir and leaves it with fewer microstates.

The sum $Z$ is called the **partition function**. Here it merely ensures that the probabilities sum to $1$; the next lesson shows how much more it can do.

### A state is not the same as a level

Several states can belong to one energy. The number of states of a level is called its **degeneracy** $g_i$. The probability of a *level* is the sum over its states, so the population ratio is:

$$\frac{N_2}{N_1} = \frac{g_2}{g_1}\,\mathrm e^{-(E_2 - E_1)/(k_BT)}$$

The Maxwell speed distribution, which you know from the kinetic theory of gases, is a special case. In it the Boltzmann factor is $\mathrm e^{-mv^2/(2k_BT)}$, while the factor $v^2$ counts the states with a given speed.

The formula for the population ratio holds for the average numbers of identical particles that are independent of one another. If gases are so dense or cold that particles compete for the same quantum states, the symmetry of the wave function matters; this is the subject of the lesson on quantum gases.

For two levels with spacing $\varepsilon$ and $g_1 = 1$, $g_2 = g$, the fraction in the upper level is $\frac{g}{g + \mathrm e^{\varepsilon/(k_BT)}}$. In the app, vary $g$ and observe where the curve levels off.

:::risba graf
opis: Fraction of systems in the upper level as a function of temperature, given as kT divided by the level spacing. The degeneracy of the upper level is {g}. At low temperature the curve is almost zero, then it rises and approaches the dashed limit {g/(1+g):.2}.
x: 0 .. 5 | 1 | kT/ε
y: 0 .. 1 | 0,2 | upper fraction
drsnik: g | 1 .. 5 | 1 | 1 | degeneracy of the upper level
f: g/(1+g) | siva črtkano
f: g/(g+exp(1/x)) | modra debelo | 0,05 .. 5
podnapis: Fraction in the upper level for g = {g}, the limit is {g/(1+g):.2}
:::

For $g = 1$, heating does not bring more than half to the upper level. Very hot means that the *states* are equally populated, not that all the particles are at the top.

### Negative temperature

Take $N$ spins. Each has two states separated by $\varepsilon$, and $n$ spins are in the upper one. Then $E = n\varepsilon$ and $\Omega = \binom{N}{n}$. With Stirling's approximation $\ln N! \approx N\ln N - N$ we obtain

$$\frac{1}{T} = \frac{1}{\varepsilon}\frac{\partial S}{\partial n} = \frac{k_B}{\varepsilon}\ln\frac{N - n}{n}$$

This is the same distribution, $\frac{n}{N - n} = \mathrm e^{-\varepsilon/(k_BT)}$, derived by counting, without a reservoir. But what about $n > N/2$? When energy is added, $\Omega$ then *decreases* and $T$ is negative. Such a state, a **population inversion**, is not colder than absolute zero. In contact with an ordinary body it gives off energy, so it is “hotter” than any positive temperature. It is possible only if the system has a maximum energy and is isolated from its surroundings for long enough.

:::premisli
Could a gas in a container, whose molecules move freely, also reach an equilibrium state with a negative temperature?
---
No. Kinetic energy has no upper limit, so with more energy more states are accessible, and $\Omega$ always increases with energy. The derivative of entropy with respect to energy remains positive. For spins the increase stops because the highest energy belongs to one single arrangement: all of them in the upper state.
:::

## Rešeni primeri

The examples use $k_B = 1.380649 \cdot 10^{-23}\,\mathrm{J/K} = 8.61733 \cdot 10^{-5}\,\mathrm{eV/K}$, $h = 6.62607 \cdot 10^{-34}\,\mathrm{J\,s}$ and $c = 2.99792 \cdot 10^8\,\mathrm{m/s}$.

### Example 1 (easier): what one photon does

A black plate at $300\,\mathrm K$ absorbs one photon with a wavelength of $500\,\mathrm{nm}$. By what factor does the number of its microstates increase?

**Podatki:** $T = 300\,\mathrm K$, $\lambda = 500\,\mathrm{nm}$
**Iščemo:** $\Omega'/\Omega$

:::formula
$\Delta S = \dfrac{\varepsilon}{T}$, $\quad \dfrac{\Omega'}{\Omega} = \mathrm e^{\varepsilon/(k_BT)}$, $\quad \varepsilon = \dfrac{hc}{\lambda}$
:::

**Rešitev:**

1. The energy of the photon:
   $$\varepsilon = \frac{6.62607 \cdot 10^{-34} \cdot 2.99792 \cdot 10^8}{500 \cdot 10^{-9}} \approx 3.973 \cdot 10^{-19}\,\mathrm J$$
2. The plate is large, so $T$ does not change. The exponent is
   $$\frac{3.973 \cdot 10^{-19}}{1.380649 \cdot 10^{-23} \cdot 300} \approx 95.9$$
3. The factor is $\mathrm e^{95.9} \approx 10^{41.7}$, since $95.9/\ln 10 \approx 41.7$.
4. Answer: there are approximately $5 \cdot 10^{41}$ times more microstates. The probability that the same energy would spontaneously gather again in one particular state is therefore of the order of $10^{-42}$.

### Example 2: beads under the microscope

Beads with a radius of $0.200\,\mathrm{\mu m}$ are $200\,\mathrm{kg/m^3}$ denser than water (made-up data). The temperature is $293.15\,\mathrm K$. (a) At what height does their concentration halve? (b) At what height would the concentration of nitrogen ($28.0134\,\mathrm{u}$) halve in an atmosphere with the same temperature, uniform everywhere?

**Podatki:** $r = 2.00 \cdot 10^{-7}\,\mathrm m$, $\Delta\rho = 200\,\mathrm{kg/m^3}$, $g_0 = 9.80665\,\mathrm{m/s^2}$, $\mathrm u = 1.66054 \cdot 10^{-27}\,\mathrm{kg}$
**Iščemo:** $z_{1/2}$ for the beads and for nitrogen

:::formula
$n(z) = n(0)\,\mathrm e^{-m'g_0z/(k_BT)}$, $\quad z_{1/2} = \dfrac{k_BT\ln 2}{m'g_0}$, $\quad m' = \dfrac{4\pi r^3}{3}\,\Delta\rho$
:::

**Rešitev:**

1. (a) Layers of equal thickness offer a bead equally many positions, so $g_2/g_1 = 1$ and only the Boltzmann factor remains. Because water supports the bead with upthrust, it is the excess mass that counts:
   $$m' = \frac{4\pi \cdot (2.00 \cdot 10^{-7})^3}{3} \cdot 200 \approx 6.702 \cdot 10^{-18}\,\mathrm{kg}$$
2. $k_BT = 1.380649 \cdot 10^{-23} \cdot 293.15 \approx 4.047 \cdot 10^{-21}$ (in $\mathrm J$).
3. The halving height:
   $$z_{1/2} = \frac{4.047 \cdot 10^{-21} \cdot 0.69315}{6.702 \cdot 10^{-18} \cdot 9.80665} \approx 4.27 \cdot 10^{-5}\,\mathrm m$$
4. (b) For nitrogen $m = 28.0134 \cdot 1.66054 \cdot 10^{-27} \approx 4.652 \cdot 10^{-26}$ (in $\mathrm{kg}$):
   $$z_{1/2} = \frac{4.047 \cdot 10^{-21} \cdot 0.69315}{4.652 \cdot 10^{-26} \cdot 9.80665} \approx 6.15 \cdot 10^3\,\mathrm m$$
5. Answer: beads $43\,\mathrm{\mu m}$, nitrogen $6.1\,\mathrm{km}$. The law is the same; the excess mass of a bead is approximately $1.4 \cdot 10^8$ times greater than the mass of a molecule. In the real atmosphere the temperature is not constant with height, so (b) is only an estimate.

### Example 3 (exam level): a thermometer in an interstellar cloud

The rotational levels of the $\mathrm{CN}$ molecule are $E_J = hcB\,J(J + 1)$ with $B = 1.8910\,\mathrm{cm^{-1}}$ and degeneracy $2J + 1$. (We neglect the fine splitting due to spins: it contributes a factor that is the same for all $J$.) From the absorption lines at $388\,\mathrm{nm}$ we obtain the ratio $N_1/N_0 = 0.41 \pm 0.02$ (a made-up but realistic figure). (a) What is the temperature? (b) What is its uncertainty? (c) What fraction of the molecules is in $J = 2$?

**Podatki:** $B = 1.8910\,\mathrm{cm^{-1}}$, $N_1/N_0 = 0.41 \pm 0.02$, $k_B/(hc) = 0.695035\,\mathrm{cm^{-1}/K}$
**Iščemo:** $T$, $\Delta T$, the fraction $P_2$

:::formula
$\dfrac{N_J}{N_0} = (2J + 1)\,\mathrm e^{-J(J + 1)\,\theta/T}$, $\quad \theta = \dfrac{hcB}{k_B}$
:::

**Rešitev:**

1. (a) $\theta = \dfrac{1.8910}{0.695035} \approx 2.7207$ (in $\mathrm K$). From $0.41 = 3\,\mathrm e^{-2\theta/T}$ it follows that
   $$T = \frac{2\theta}{\ln(3/0.41)}$$
   $$T = \frac{5.4414}{1.9902} \approx 2.73\,\mathrm{K}$$
2. (b) Differentiating $\ln\frac{N_1}{N_0} = \ln 3 - \frac{2\theta}{T}$ gives $\Delta T = \frac{T^2}{2\theta} \cdot \frac{\Delta(N_1/N_0)}{N_1/N_0}$:
   $$\Delta T = \frac{2.734^2}{5.4414} \cdot \frac{0.02}{0.41} \approx 0.07\,\mathrm{K}$$
3. (c) $\dfrac{N_2}{N_0} = 5\,\mathrm e^{-6\theta/T} = 5\left(\dfrac{0.41}{3}\right)^3 \approx 0.0128$.
4. The level $J = 3$ contributes only $5 \cdot 10^{-5}$, so
   $$P_2 = \frac{0.0128}{1 + 0.41 + 0.0128} \approx 0.0090$$
5. Answer: $T = (2.73 \pm 0.07)\,\mathrm K$, and $0.9\,\%$ of the molecules are in $J = 2$. The temperature agrees with the microwave background radiation that fills the universe ($2.73\,\mathrm K$). The reservoir can therefore also be radiation, not only a gas.

### Example 4: your turn – hydrogen in a stellar atmosphere

The Balmer lines in the visible spectrum of a star are absorbed only by hydrogen atoms with $n = 2$. This level is $10.199\,\mathrm{eV}$ above the ground level, and the degeneracy is $2n^2$. Compare the ratio $N_2/N_1$ at $5800\,\mathrm K$ (the surface of the Sun) and at $10\,000\,\mathrm K$.

**Podatki:** $\varepsilon = 10.199\,\mathrm{eV}$, $g_1 = 2$, $g_2 = 8$
**Iščemo:** $N_2/N_1$ at both temperatures

:::formula
$\dfrac{N_2}{N_1} = \dfrac{g_2}{g_1}\,\mathrm e^{-\varepsilon/(k_BT)}$
:::

**Rešitev:**

1. $\dfrac{\varepsilon}{k_B} = \dfrac{10.199}{8.61733 \cdot 10^{-5}} \approx 1.1835 \cdot 10^5$ (in $\mathrm K$).
2. At $5800\,\mathrm K$ the ratio is $4\,\mathrm e^{-20.41} \approx 5.5 \cdot 10^{-9}$.
3. Continue on your own: calculate the ratio at $10\,000\,\mathrm K$ and the increase.

:::premisli
In an atmosphere at $5800\,\mathrm K$ the ratio of hydrogen atoms with $n = 2$ to those with $n = 1$ is $5.5 \cdot 10^{-9}$. How many times greater is it at $10\,000\,\mathrm K$, if $\varepsilon/k_B = 1.1835 \cdot 10^5\,\mathrm K$? Why are the Balmer lines nevertheless weaker again in stars that are considerably hotter still?
---
At $10\,000\,\mathrm K$ it is $4\,\mathrm e^{-11.835} \approx 2.9 \cdot 10^{-5}$, approximately $5300$ times more. The temperature increases by a factor of $1.7$, the ratio by a factor of several thousand, because $\varepsilon$ is much greater than $k_BT$. In considerably hotter atmospheres, however, almost all the hydrogen is ionised, so there are few neutral atoms left to absorb. The Boltzmann formula compares only levels of the same neutral atom.
:::

## Pogoste napake

- **“In equilibrium every particle has the same energy.”** It is the temperature that is the same. The energies of individual particles differ and change all the time.
- **Forgotten degeneracy.** $\mathrm e^{-E/(k_BT)}$ compares two *states*. For levels, add $g_2/g_1$; in Example 3 you would get $6.1\,\mathrm K$ without the factor of three.
- **“At a high enough temperature they are all at the top.”** For two levels with $g = 1$ in equilibrium at positive $T$, the upper one never holds more than half.
- **Degrees Celsius in the exponent.** $T$ is in kelvin, the energy and $k_BT$ in the same unit.
- **Using the formula outside equilibrium.** In an operating laser the populations are affected by pumping, so in general they are not Boltzmann populations. The “temperature” obtained from a ratio is then only a calculated number and can differ for different pairs of levels.

## Povzetek

- **Fundamental postulate:** in an isolated system in equilibrium, all accessible microstates are equally probable.
- **Entropy** counts microstates:

$$S = k_B\ln\Omega$$

- **Temperature** tells us how entropy increases with energy; in equilibrium it is equal:

$$\frac{1}{T} = \left(\frac{\partial S}{\partial E}\right)_{V, N}$$

- **The Boltzmann distribution** holds for the microstates of a system in contact with a large reservoir:

$$P_r = \frac{\mathrm e^{-E_r/(k_BT)}}{Z}$$

- **Levels** also get the degeneracy:

$$\frac{N_2}{N_1} = \frac{g_2}{g_1}\,\mathrm e^{-(E_2 - E_1)/(k_BT)}$$

- **Population inversion** ($T < 0$) is possible only in a system with a maximum energy.

## Za izpit

You should be able to state:

- the definitions of a microstate and a macrostate, and the fundamental postulate;
- why $S = k_B\ln\Omega$ is additive and how we define temperature from it;
- the Boltzmann distribution theorem with its conditions, and the derivation with a reservoir;
- the difference between a state and a level;
- the entropy and temperature of $N$ two-level systems, and the meaning of negative temperature.

### Task 1

A crystal contains $N = 6.0 \cdot 10^{20}$ independent electron spins in a field of $2.00\,\mathrm T$. The two states are separated by $\varepsilon = 2\mu_BB$, $\mu_B = 9.27401 \cdot 10^{-24}\,\mathrm{J/T}$. (a) By counting, derive $n(T)$ for the number of spins in the upper state. (b) Calculate $n/N$, the energy and the entropy of the spins at $1.00\,\mathrm K$. (c) A microwave pulse swaps the two states. What are the temperature and entropy of the spins now? (d) How much energy do the spins give off when they return to equilibrium with the crystal at $1.00\,\mathrm K$?

**Rešitev:**

1. (a) $\Omega = \binom{N}{n}$, so by Stirling's approximation
   $$\frac{S}{k_B} = N\ln N - n\ln n - (N - n)\ln(N - n)$$
   From $E = n\varepsilon$ and $\frac{1}{T} = \frac{\partial S}{\partial E}$ it follows that $\frac{1}{T} = \frac{k_B}{\varepsilon}\ln\frac{N - n}{n}$, so $n = \frac{N}{\mathrm e^{\varepsilon/(k_BT)} + 1}$.
2. (b) $\varepsilon = 2 \cdot 9.27401 \cdot 10^{-24} \cdot 2.00 \approx 3.7096 \cdot 10^{-23}$ (in $\mathrm J$) and $\varepsilon/k_B \approx 2.6869\,\mathrm K$.
3. The upper fraction is $x = \dfrac{1}{\mathrm e^{2.6869} + 1} \approx 0.0638$. The energy, measured from the lower state, is
   $$E = 6.0 \cdot 10^{20} \cdot 0.06375 \cdot 3.7096 \cdot 10^{-23} \approx 1.42 \cdot 10^{-3}\,\mathrm J$$
4. We substitute $n = xN$ into the expression for $S/k_B$ and divide by $N$. The entropy per spin is $-k_B\left[x\ln x + (1 - x)\ln(1 - x)\right] \approx 0.237\,k_B$, in total
   $$S = 6.0 \cdot 10^{20} \cdot 0.2372 \cdot 1.380649 \cdot 10^{-23} \approx 1.96 \cdot 10^{-3}\,\mathrm{J/K}$$
5. (c) The upper fraction is now $1 - x$. The logarithm $\ln\frac{N - n}{n}$ changes sign, so $T = -1.00\,\mathrm K$. The entropy is the same, because $\binom{N}{n} = \binom{N}{N - n}$.
6. (d) The number of spins in the upper state decreases from $(1 - x)N$ to $xN$:
   $$\Delta E = 6.0 \cdot 10^{20} \cdot (1 - 2 \cdot 0.06375) \cdot 3.7096 \cdot 10^{-23} \approx 0.0194\,\mathrm J$$
7. Answer: at $1.00\,\mathrm K$, $6.4\,\%$ of the spins are in the upper state, $E = 1.42\,\mathrm{mJ}$ and $S = 1.96\,\mathrm{mJ/K}$. After the pulse $T = -1.00\,\mathrm K$ with the same entropy. $19.4\,\mathrm{mJ}$ flows into the crystal.

### Task 2

With the beads from Example 2 ($m' = 6.702 \cdot 10^{-18}\,\mathrm{kg}$, $T = 293.15\,\mathrm K$) a student determines the Boltzmann constant. In layers of equal thickness at heights $0$, $30$, $60$ and $90\,\mathrm{\mu m}$ the student counts $200$, $122$, $76$ and $46$ beads (a made-up measurement). (a) What must be plotted to obtain a straight line? (b) Use the method of least squares to determine the gradient and $k_B$. (c) From $R = 8.31446\,\mathrm{J/(mol\,K)}$ calculate the Avogadro constant. (d) The radius of the beads is known to $1\,\%$. What relative error does this introduce into $k_B$?

**Rešitev:**

1. (a) $\ln N = \ln N(0) - \frac{m'g_0}{k_BT}z$, so $\ln N$ must be plotted against $z$.
2. (b) The logarithms are $5.2983$; $4.8040$; $4.3307$; $3.8286$. The average height is $45\,\mathrm{\mu m}$, the deviations are $-45$; $-15$; $15$; $45$.
3. The sum of the squared deviations is $2 \cdot 45^2 + 2 \cdot 15^2 = 4500$, and the sum of the products of the deviations and the logarithms is $45 \cdot (3.8286 - 5.2983) + 15 \cdot (4.3307 - 4.8040) \approx -73.236$. The gradient per micrometre is
   $$a = \frac{-73.236}{4500} \approx -0.016275$$
   Per metre it is a million times larger, $-1.6275 \cdot 10^4\,\mathrm{m^{-1}}$.
4. From $\lvert a\rvert = \frac{m'g_0}{k_BT}$ it follows that
   $$k_B = \frac{6.702 \cdot 10^{-18} \cdot 9.80665}{1.6275 \cdot 10^4 \cdot 293.15} \approx 1.378 \cdot 10^{-23}\,\mathrm{J/K}$$
5. (c) $N_A = \dfrac{8.31446}{1.378 \cdot 10^{-23}} \approx 6.03 \cdot 10^{23}$ (per mole).
6. (d) $m' \propto r^3$, so the error due to the radius is $3\,\%$.
7. Answer: $k_B \approx 1.38 \cdot 10^{-23}\,\mathrm{J/K}$ and $N_A \approx 6.03 \cdot 10^{23}\,\mathrm{mol^{-1}}$. The good agreement is partly luck: the radius alone allows $3\,\%$, while the random fluctuation in counting $46$ beads is approximately $\sqrt{46}/46 \approx 15\,\%$.

### Task 3

a) State the Boltzmann distribution theorem precisely and derive it. b) Show that $\left(\frac{\partial^2S}{\partial E^2}\right)_{V, N} = -\frac{1}{T^2C_V}$, and explain why this allows us to drop the quadratic term of the expansion. c) Decide, with justification, whether this is true: “If there are more particles in the higher level than in the lower one, the temperature is negative.”

**Rešitev:**

1. a) Conditions: equilibrium with a reservoir at temperature $T$, weak coupling, exchange of energy only, a reservoir so large that its $T$ does not change. Then $P_r = \mathrm e^{-E_r/(k_BT)}/Z$ for every microstate $r$.
2. The whole is isolated, so $P_r$ is proportional to the number of microstates of the reservoir $\Omega_R(E_0 - E_r) = \mathrm e^{S_R(E_0 - E_r)/k_B}$. The expansion $S_R(E_0 - E_r) \approx S_R(E_0) - E_r/T$ gives $P_r \propto \mathrm e^{-E_r/(k_BT)}$, and normalisation gives $Z$.
3. b) $\frac{\partial^2S}{\partial E^2} = \frac{\partial}{\partial E}\frac{1}{T} = -\frac{1}{T^2}\frac{\partial T}{\partial E} = -\frac{1}{T^2C_V}$, because $\frac{\partial E}{\partial T} = C_V$. The quadratic term in the exponent is $\frac{E_r^2}{2k_BT^2C_R}$ and tends to zero as $C_R$ increases, whereas the linear term does not depend on the size of the reservoir.
4. c) Not true in general. In equilibrium with $T > 0$ we have $N_2/N_1 = \frac{g_2}{g_1}\mathrm e^{-\varepsilon/(k_BT)}$, which for $g_2 > g_1$ and a high enough temperature is more than $1$. Example: $g_2 = 3g_1$ and $\varepsilon = k_BT$ give $1.10$. Only $\frac{N_2}{g_2} > \frac{N_1}{g_1}$ indicates a negative temperature.

## Drugače: Korak za korakom s številkami

Nine identical oscillators share nine quanta. $q$ quanta can be distributed over $a$ oscillators in $\binom{q + a - 1}{a - 1}$ ways.

**Step 1: two bodies.** Let body $A$ be three oscillators and body $B$ six. If $A$ has $q_A$ quanta, $B$ has $9 - q_A$:

| $q_A$ | $\Omega_A \cdot \Omega_B$ | product |
|---|---|---|
| $0$ | $1 \cdot 2002$ | $2002$ |
| $1$ | $3 \cdot 1287$ | $3861$ |
| $2$ | $6 \cdot 792$ | $4752$ |
| $3$ | $10 \cdot 462$ | $4620$ |
| $4$ | $15 \cdot 252$ | $3780$ |
| $9$ | $55 \cdot 1$ | $55$ |

We have left out the rows from $5$ to $8$; the total number of ways is $\binom{17}{8} = 24\,310$.

**Step 2: where the peak is.** Between $q_A = 2$ and $3$ the product hardly changes. One quantum more increases $\Omega_A$ by a factor of $10/6 \approx 1.67$, one quantum less reduces $\Omega_B$ by a factor of $792/462 \approx 1.71$. Equal factors mean equal temperatures, since $\ln(\Omega'/\Omega) = \varepsilon/(k_BT)$.

**Step 3: body A is one oscillator.** The other eight are the reservoir; if the chosen one has $n$ quanta, $9 - n$ are left for the reservoir. The probability that the chosen one has $n$ quanta is proportional to $\binom{16 - n}{7}$:

| $n$ | $\Omega_R$ | ratio to the previous one |
|---|---|---|
| $0$ | $11\,440$ | |
| $1$ | $6435$ | $0.56$ |
| $2$ | $3432$ | $0.53$ |
| $3$ | $1716$ | $0.50$ |
| $4$ | $792$ | $0.46$ |

**Step 4: what we see.** The population falls, but the ratio is not quite constant. Eight oscillators are too small a reservoir: each quantum taken away cools it slightly. For fifty oscillators the first few ratios are already $0.51$; $0.51$; $0.50$. In the limit of a large reservoir the ratio becomes constant, namely $\mathrm e^{-\varepsilon/(k_BT)}$.

## Drugače: Uporaba v stroki

**Astrophysics.** The strengths of the lines of the same atom or ion can be used to estimate the temperature of a stellar atmosphere. The logarithm of the population per state, $\ln(N_i/g_i)$, is plotted against $E_i$. A straight line means a Boltzmann distribution, and its gradient is $-1/(k_BT)$. If the points do not lie on a straight line, a possible reason is a departure from equilibrium, or else saturation of strong lines, which leads to an incorrect value for the population.

**Optical measurement.** In Raman scattering, light gives a quantum to a vibration of the material or takes one from it. It can take one only from vibrations that are already excited, and according to Boltzmann there are more of these the higher the temperature. The ratio of the two lines therefore lets us determine the temperature without contact, provided we also take into account that the scattering strength and the sensitivity of the detector are not the same for both lines.

**Lasers.** Amplification requires more particles per state in the upper laser level than in the lower one. In thermal equilibrium at a positive temperature this is impossible. Even continuous optical pumping of just the two levels does not achieve population inversion, so with optical pumping a third or fourth level is used as well.

**Biophysics.** A bead jiggles in a trap made of laser light. According to Boltzmann its potential energy is $U(x) = -k_BT\ln P(x) + \text{const.}$ If $U = \frac{1}{2}\alpha x^2$, we obtain the stiffness of the trap from the spread of positions: $\alpha = k_BT/\langle x^2\rangle$. A calibrated trap is used to measure forces of a few piconewtons, for example when pulling apart the DNA double helix.

## Preveri se

? A small and a large body are in thermal contact and in equilibrium. What is certainly the same for both?
- The internal energy.
~ The larger body generally has more energy. Equilibrium does not equalise the energies.
- The entropy.
~ Entropy increases with the size of the body. In equilibrium the sum is greatest; the two bodies do not have equal entropies.
+ The derivative of entropy with respect to energy at constant $V$ and $N$.
- The number of microstates.
~ Ω of the larger body is generally incomparably larger. What is equal is the relative increase in Ω when energy is added.
> $\left(\frac{\partial S}{\partial E}\right)_{V, N} = \frac{1}{T}$. It is precisely this equality that defines equal temperature.

? A system has two levels with spacing $\varepsilon$ and degeneracies $g_1 = 1$ and $g_2$. Arrange the cases from the smallest to the largest ratio $N_2/N_1$.
1. $\varepsilon = 3k_BT$, $g_2 = 1$
2. $\varepsilon = 3k_BT$, $g_2 = 3$
3. $\varepsilon = k_BT$, $g_2 = 1$
4. $\varepsilon = k_BT$, $g_2 = 3$
> The ratios are $0.05$; $0.15$; $0.37$ and $1.10$. In the last case there are more particles in the upper level, although the temperature is positive.

? We heat a substance with two non-degenerate levels, and the temperature rises without limit. What happens to the populations?
- All the particles move to the upper level.
~ That would require a population inversion, which cannot be reached by heating.
+ The populations of the levels each approach one half.
- The upper fraction increases in proportion to the temperature.
~ The fraction is limited. At high temperature it increases more and more slowly.
- Nothing, because the energies of the levels do not depend on temperature.
~ The energies are indeed constant, but the Boltzmann factor changes.
> $\mathrm e^{-\varepsilon/(k_BT)} \to 1$, so both states are equally probable.

? The graph (made-up data) shows the logarithm of the number of beads in a layer as a function of height. Over what height difference does the number decrease by a factor of $\mathrm e$? Answer in micrometres.
:::risba graf
opis: A falling straight line. At height 0 the logarithm of the number is 5, at 40 micrometres 4, at 80 micrometres 3 and at 120 micrometres 2.
x: 0 .. 130 | 20 | height (μm)
y: 0 .. 6 | 1 | ln N
črta: 0; 5 -> 120; 2 | modra debelo
točka: 0; 5
točka: 40; 4
točka: 80; 3
točka: 120; 2
:::
= 40 μm | 2
~ 27.7 | This is the halving height, 40 · ln 2. The question asks about a factor of e.
~ 120 | Over 120 μm the logarithm decreases by 3, so the number decreases by a factor of e³.
~ 0.025 | This is the magnitude of the gradient. The height we want is its reciprocal.
> A decrease by a factor of $\mathrm e$ means that $\ln N$ decreases by $1$. This height is $k_BT/(m'g_0)$.

? A defect in a crystal has two non-degenerate states with spacing $10.0\,\mathrm{meV}$. The population ratio $N_2/N_1$ is $0.10$ (made-up data). What is the temperature? ($k_B = 8.617 \cdot 10^{-5}\,\mathrm{eV/K}$)
= 50.4 K | 0.5
~ 116 | You used the base-10 logarithm. The base in the exponent is e, so ln 10 ≈ 2.30.
~ -50.4 | You lost a minus sign: ln 0.10 is negative, and the formula already has one minus sign.
~ 1160 | You left out the logarithm and simply divided by 0.10.
> $T = \frac{\varepsilon}{k_B\ln(N_1/N_2)} = \frac{0.0100}{8.617 \cdot 10^{-5} \cdot 2.303} \approx 50.4\,\mathrm K$.

:::simboli
\Omega, \Omega_1, \Omega' | number of microstates | | –
\Omega_R | number of microstates of the reservoir | | –
\Omega_A, \Omega_B | numbers of microstates of bodies A and B | | –
S, S_1, S_2, S_R | entropy | S = k_B\ln\Omega | J/K
\Delta S | change in entropy | \Delta S = \frac{\varepsilon}{T} | J/K
E, E_1, E_2 | energy of a body or level | | J
E_0 | total energy of the system and the reservoir | | J
E_r | energy of microstate r | | J
E_R | energy of the reservoir | | J
E_J | energy of a rotational level | E_J = hcBJ(J + 1) | J
\Delta E | change in energy | | J
\varepsilon | level spacing or added energy | | J
T | temperature | \frac{1}{T} = \left(\frac{\partial S}{\partial E}\right)_{V, N} | K
\Delta T | uncertainty in temperature | | K
V | volume | | m^3
N | number of particles | | –
N_1, N_2, N_0, N_J | number of particles in a level | | –
n | number of systems in the upper state; in Example 2 the concentration; for hydrogen the principal quantum number | | –
P_r | probability of microstate r | P_r = \frac{\mathrm e^{-E_r/(k_BT)}}{Z} | –
P_2 | fraction of molecules in the level $J = 2$ | | –
Z | partition function | Z = \sum_r \mathrm e^{-E_r/(k_BT)} | –
r | label of a microstate; for beads the radius | | –
g, g_1, g_2, g_i | degeneracy of a level | | –
C_R, C_V | heat capacity | | J/K
k_B | Boltzmann constant | | J/K
N_A | Avogadro constant | N_A = \frac{R}{k_B} | mol^{-1}
R | universal gas constant | | J/(mol\,K)
h | Planck constant | | J\,s
c | speed of light | | m/s
\lambda | wavelength | | m
z | height | | m
v | speed of a molecule | | m/s
z_{1/2} | halving height | z_{1/2} = \frac{k_BT\ln 2}{m'g_0} | m
m' | excess mass of a bead in water | m' = \frac{4\pi r^3}{3}\,\Delta\rho | kg
m | mass of a molecule | | kg
\Delta\rho | difference between the densities of the bead and water | | kg/m^3
g_0 | acceleration due to gravity | | m/s^2
B | rotational constant; in Task 1 the magnetic field | | cm^{-1}
J | rotational quantum number | | –
\theta | rotational temperature | \theta = \frac{hcB}{k_B} | K
\mu_B | Bohr magneton | | J/T
x | fraction of spins in the upper state; for the optical trap the displacement of the bead | x = \frac{n}{N} | –
U | potential energy of the bead in the trap | U = \frac{1}{2}\alpha x^2 | J
\alpha | stiffness of the optical trap | \alpha = \frac{k_BT}{\langle x^2\rangle} | N/m
a | gradient of the straight line | a = -\frac{m'g_0}{k_BT} | m^{-1}
q_A | number of quanta of body A | | –
e | base of natural logarithms | | –
:::

<<RACUN
enako: 3+6+1 | 10
vrednost: 6.62607*10^(-34)*2.99792*10^8/(500*10^(-9))*10^19 | 3.973
vrednost: 3.973*10^(-19)/(1.380649*10^(-23)*300) | 95.92
vrednost: 95.92/ln(10) | 41.66
vrednost: 4*pi*0.2^3/3*200 | 6.702
vrednost: 1.380649*293.15/100 | 4.0474
vrednost: 4.0474*ln(2)/(6.702*9.80665)*1000 | 42.68
vrednost: 28.0134*1.66054/10 | 4.6517
vrednost: 4.0474*ln(2)/(4.6517*9.80665)*100 | 6.150
vrednost: 1.8910/0.695035 | 2.7207
vrednost: 5.4414/ln(3/0.41) | 2.734
vrednost: 5.4414/ln(1/0.41) | 6.103
vrednost: 2.734^2/5.4414*0.02/0.41 | 0.0670
vrednost: 5*(0.41/3)^3 | 0.01276
vrednost: 0.01276/(1+0.41+0.01276) | 0.00897
vrednost: 10.199/(8.61733*10^(-5)) | 118354
vrednost: 4*exp(-118354/5800)*10^9 | 5.494
vrednost: 4*exp(-118354/10000)*10^5 | 2.897
vrednost: 2.897*10^(-5)/(5.495*10^(-9)) | 5272
vrednost: 2*9.27401*2/1.380649/10 | 2.6869
vrednost: 1/(exp(2.6869)+1) | 0.06375
vrednost: 6*0.06375*3.7096 | 1.419
vrednost: -(0.06375*ln(0.06375)+0.93625*ln(0.93625)) | 0.2372
vrednost: 6*0.2372*1.380649/1 | 1.965
vrednost: 6*(1-2*0.06375)*3.7096/1000 | 0.01942
vrednost: (45*(ln(46)-ln(200))+15*(ln(76)-ln(122)))/4500 | -0.016274
vrednost: 6.702*9.80665/(1.6275*293.15)*10 | 1.3776
vrednost: 8.31446/1.378 | 6.034
vrednost: sqrt(46)/46 | 0.1474
vrednost: 3*exp(-1) | 1.1036
vrednost: 3*exp(-3) | 0.1494
enako: 17!/(8!*9!) | 24310
enako: 16!/(7!*9!) | 11440
vrednost: 0.01/(0.00008617*ln(10)) | 50.40
>>
