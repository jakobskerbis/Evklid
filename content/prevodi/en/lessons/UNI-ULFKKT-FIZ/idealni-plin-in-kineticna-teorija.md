---
izvirnik: 3a67982ea273
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

After a long drive on the motorway, the gauge shows a higher tyre pressure than it did in the morning outside the house. A sealed bag of crisps bought in the valley is as taut as a balloon at the top of the Vršič pass. In one case the gas warms up, in the other the external pressure drops, yet both phenomena are described by the same relation between pressure $p$, volume $V$ and temperature $T$: the **ideal gas equation** $pV = nRT$.

Kinetic theory shows **why** this equation holds: pressure is the impulses of an enormous number of molecules against the walls, and temperature measures how fast the molecules move. The same picture also gives the **internal energy** of a gas and its **heat capacities**, which you need in thermodynamics, chemical kinetics, diffusion and the physiology of breathing.

## Razlaga

### First the picture: molecules in a box

Draw a box with sparsely scattered dots that fly in all directions, bounce off the walls and only rarely hit one another. Each bounce is a tiny arrow of impulse on the wall. Everything that follows is a reading of this picture: how many dots there are (amount of substance), how often and how hard they strike (pressure) and how fast they are (temperature).

**1. The ideal gas model.** An ideal gas is a model in which:

- the molecules are very small compared with the distances between them (their own volume is negligible),
- there are no attractive or repulsive forces between the molecules, except during collisions,
- collisions between molecules and with the walls are elastic,
- the motion of the molecules is random and all directions are equivalent.

The model describes real gases well at pressures up to a few bar and at temperatures far above the boiling point.

**2. Amount of substance and temperature.** The amount of substance $n$ (unit $\mathrm{mol}$) is related to the number of molecules $N$ through the Avogadro constant: $N = nN_A$, $N_A = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$. The mass is $m = nM$, where $M$ is the molar mass. In gas equations the temperature is always **absolute**, in kelvins: $T/\mathrm{K} = t/{}^\circ\mathrm{C} + 273.15$.

### From the picture to the equations

**3. The ideal gas equation.** Let there be $n$ moles of an ideal gas in an equilibrium state (pressure and temperature are the same everywhere in the container) at absolute temperature $T$. Then the **ideal gas equation** holds:

$$pV = nRT = Nk_BT,$$

where $R = 8.314\,\mathrm{J/(mol\,K)}$ is the universal gas constant and $k_B = R/N_A = 1.381 \cdot 10^{-23}\,\mathrm{J/K}$ is the Boltzmann constant. For a fixed amount of gas that goes from state 1 to state 2, $\dfrac{p_1V_1}{T_1} = \dfrac{p_2V_2}{T_2}$.

*Derivation from the gas laws.* Starting from the state $(p_1, V_1, T_1)$, we first compress the gas at constant temperature to pressure $p_2$; by Boyle's law ($pV$ constant) $V' = p_1V_1/p_2$. Then we heat it at constant pressure $p_2$ to $T_2$; by Gay-Lussac's law ($V/T$ constant) $V_2 = V'T_2/T_1$. The two relations give $p_2V_2/T_2 = p_1V_1/T_1$, so $pV/T$ is constant for a given amount of gas. By Avogadro's law (equal volumes of gases at the same $p$ and $T$ contain equal numbers of molecules) this constant is proportional to $n$, which we write as $nR$. The special cases are:

| Process | Constant | Relation | Everyday example |
|---|---|---|---|
| **isothermal** | $T$ | $pV = \text{const.}$ (Boyle-Mariotte) | air in the lungs of an ascending diver |
| **isobaric** | $p$ | $V/T = \text{const.}$ (Gay-Lussac) | a soft plastic bag of air swells in the sun |
| **isochoric** | $V$ | $p/T = \text{const.}$ | a tyre warms up while driving |

At $0\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$, $1\,\mathrm{mol}$ of an ideal gas occupies $22.4\,\mathrm{L}$. The ideal gas equation also gives the density of a gas, $\rho = pM/(RT)$.

:::premisli
Why does a bag of crisps swell up on a mountain pass, although no gas has entered it?
---
The amount of gas in the bag is the same, and so, very nearly, is the temperature. The external pressure is lower at altitude, so the bag expands until the pressure inside equals the pressure outside; at constant $nT$ a smaller $p$ means a larger $V$.
:::

**4. Pressure from kinetic theory.** **Theorem.** Let a container of volume $V$ hold an ideal gas of $N$ identical molecules of mass $m_0$ that bounce elastically off the walls. Then

$$p = \frac{1}{3}\frac{N}{V}m_0\langle v^2\rangle = \frac{2}{3}\frac{N}{V}\langle W_k\rangle,$$

where the brackets $\langle\ \rangle$ denote the average over all molecules: $\langle v^2\rangle$ is the mean square speed and $\langle W_k\rangle = \tfrac{1}{2}m_0\langle v^2\rangle$ is the mean kinetic energy of the translational motion of one molecule.

*Derivation (the container is a cube of side $L$).* A molecule with velocity component $v_x$ rebounds from the wall with $-v_x$ and transfers momentum $2m_0v_x$ to the wall. It returns to the same wall after a time $2L/v_x$, so its average force on the wall is $2m_0v_x/(2L/v_x) = m_0v_x^2/L$. All $N$ molecules exert a force $Nm_0\langle v_x^2\rangle/L$ on the area $L^2$, so $p = Nm_0\langle v_x^2\rangle/V$. Since all directions are equivalent, $\langle v_x^2\rangle = \tfrac{1}{3}\langle v^2\rangle$. (The derivation for a container of arbitrary shape is in the section “More precisely”.)

**5. The meaning of temperature.** Comparing the expression for the pressure with the ideal gas equation $pV = Nk_BT$, we obtain

$$\langle W_k\rangle = \tfrac{3}{2}k_BT.$$

**Absolute temperature is a measure of the mean kinetic energy of the random motion of molecules.** At the same temperature the molecules of all gases have the same mean kinetic energy, so lighter molecules move faster. The root-mean-square speed is

$$v_{\text{eff}} = \sqrt{\langle v^2\rangle} = \sqrt{\frac{3k_BT}{m_0}} = \sqrt{\frac{3RT}{M}}.$$

:::premisli
Hydrogen molecules ($M = 2\,\mathrm{g/mol}$) and oxygen molecules ($M = 32\,\mathrm{g/mol}$) are in the same container. Which are faster, and by what factor?
---
At the same temperature they have the same $\langle W_k\rangle$, so $v_{\text{eff}} \propto 1/\sqrt{M}$. Hydrogen is faster by a factor of $\sqrt{32/2} = 4$.
:::

### The energy of a gas

**6. Internal energy and the equipartition theorem.** The internal energy $W_n$ (in chemistry and engineering $U$) of an ideal gas is the sum of the energies of all its molecules. Since there are no forces between the molecules, it depends only on temperature. A **degree of freedom** is one independent way in which a molecule stores energy, for example motion along one axis or rotation about one axis. **Equipartition theorem.** Let the system be in thermal equilibrium at temperature $T$ and let $k_BT$ be large compared with the spacings between the energy levels (classical behaviour). Then each degree of freedom that appears in the energy of the molecule as a quadratic term (for example $\tfrac{1}{2}m_0v_x^2$ or the kinetic energy of rotation about one axis) contributes on average $\tfrac{1}{2}k_BT$ per molecule:

- **monatomic gas** (He, Ne, Ar): 3 translational degrees of freedom, $W_n = \tfrac{3}{2}nRT$;
- **diatomic gas** ($\mathrm{N_2}$, $\mathrm{O_2}$, air) at room temperature: 3 translational and 2 rotational, $W_n = \tfrac{5}{2}nRT$;
- **polyatomic non-linear molecules** ($\mathrm{H_2O}$, $\mathrm{CH_4}$): 3 translational and 3 rotational, $W_n \approx 3nRT$.

In general $W_n = \tfrac{f}{2}nRT$, where $f$ is the number of degrees of freedom. At room temperature the vibration of bonds is mostly not yet excited (a quantum effect), but at high temperatures it makes an additional contribution.

**7. Heat capacities.** Heat capacity tells us how much heat we need to warm a body by $1\,\mathrm{K}$. The two molar heat capacities of a gas are defined as $C_V = \dfrac{1}{n}\left(\dfrac{\mathrm{d}Q}{\mathrm{d}T}\right)_V$ and $C_p = \dfrac{1}{n}\left(\dfrac{\mathrm{d}Q}{\mathrm{d}T}\right)_p$:

- at **constant volume** the gas does no work and all the heat goes into internal energy: $Q_V = nC_V\Delta T$, and since $W_n = \tfrac{f}{2}nRT$, we have $C_V = \tfrac{f}{2}R$;
- at **constant pressure** the gas expands and does work $p\Delta V = nR\Delta T$, so it needs more heat: $Q_p = nC_p\Delta T$.

For an ideal gas **Mayer's relation** holds:

$$C_p = C_V + R.$$

*Proof.* By the first law of thermodynamics $Q = \Delta W_n + p\Delta V$. The internal energy of an ideal gas depends only on $T$, so $\Delta W_n = nC_V\Delta T$ for every process. At constant pressure the ideal gas equation gives $p\Delta V = nR\Delta T$, so $nC_p\Delta T = nC_V\Delta T + nR\Delta T$ and $C_p - C_V = R$.

The ratio $\kappa = C_p/C_V$ (the adiabatic index) is $5/3 \approx 1.67$ for monatomic gases and $7/5 = 1.40$ for diatomic gases. Here $C_V$ and $C_p$ are the molar heat capacities in $\mathrm{J/(mol\,K)}$; the specific heat capacities (per kilogram) are obtained by dividing by the molar mass: $c = C/M$.

**8. Real gases (in brief).** At high pressures or low temperatures the molecules' own volume and the attraction between them become important. The van der Waals equation $\left(p + \dfrac{an^2}{V^2}\right)(V - nb) = nRT$ takes them into account through the constants $a$ and $b$, which are characteristic of the gas.

## Rešeni primeri

### Example 1 (easier)

A cylinder with a volume of $20\,\mathrm{L}$ is filled for the base camp of an expedition to an eight-thousander; it contains oxygen at a pressure of $150\,\mathrm{bar}$ and a temperature of $20\,^\circ\mathrm{C}$. What are the amount of substance and the mass of the oxygen? What volume would this oxygen occupy at $0\,^\circ\mathrm{C}$ and $101.325\,\mathrm{kPa}$? Treat oxygen as an ideal gas.

**Podatki:** $V = 20\,\mathrm{L} = 0.020\,\mathrm{m^3}$, $p = 150\,\mathrm{bar} = 1.50 \cdot 10^7\,\mathrm{Pa}$, $T = 293.15\,\mathrm{K}$, $M(\mathrm{O_2}) = 32\,\mathrm{g/mol}$, $R = 8.314\,\mathrm{J/(mol\,K)}$; standard conditions $T_0 = 273.15\,\mathrm{K}$, $p_0 = 101\,325\,\mathrm{Pa}$
**Iščemo:** the amount of substance $n$, the mass $m$, the volume $V_0$ at standard conditions

:::formula
$pV = nRT \Rightarrow n = \dfrac{pV}{RT}$, $m = nM$, $V_0 = \dfrac{nRT_0}{p_0}$
:::

**Rešitev:**

1. The amount of substance from the ideal gas equation (pressure in $\mathrm{Pa}$ and volume in $\mathrm{m^3}$, so that the units match those of $R$): $n = \dfrac{1.50 \cdot 10^7\,\mathrm{Pa} \cdot 0.020\,\mathrm{m^3}}{8.314\,\mathrm{J/(mol\,K)} \cdot 293.15\,\mathrm{K}} = \dfrac{3.00 \cdot 10^5\,\mathrm{J}}{2437\,\mathrm{J/mol}} \approx 123\,\mathrm{mol}$.
2. $m = 123.1\,\mathrm{mol} \cdot 32\,\mathrm{g/mol} \approx 3.94 \cdot 10^3\,\mathrm{g} = 3.94\,\mathrm{kg}$.
3. The same amount at a different $p$ and $T$, again from the ideal gas equation: $V_0 = \dfrac{123.1 \cdot 8.314 \cdot 273.15}{101\,325}\,\mathrm{m^3} \approx 2.76\,\mathrm{m^3}$.
4. Answer: the cylinder contains approximately $123\,\mathrm{mol}$ or $3.94\,\mathrm{kg}$ of oxygen, which would occupy approximately $2.76\,\mathrm{m^3}$ at standard conditions. (At $150\,\mathrm{bar}$ the ideal gas model is only an approximation; the error is a few per cent.)

### Example 2

What is the mean translational kinetic energy of a gas molecule at $300\,\mathrm{K}$? What is the root-mean-square speed $v_{\text{eff}}$ of nitrogen molecules and helium atoms at this temperature?

**Podatki:** $T = 300\,\mathrm{K}$, $k_B = 1.381 \cdot 10^{-23}\,\mathrm{J/K}$, $R = 8.314\,\mathrm{J/(mol\,K)}$, $M(\mathrm{N_2}) = 28\,\mathrm{g/mol}$, $M(\mathrm{He}) = 4.0\,\mathrm{g/mol}$
**Iščemo:** $\langle W_k\rangle$, $v_{\text{eff}}(\mathrm{N_2})$, $v_{\text{eff}}(\mathrm{He})$

:::formula
$\langle W_k\rangle = \tfrac{3}{2}k_BT$, $v_{\text{eff}} = \sqrt{\dfrac{3RT}{M}}$
:::

**Rešitev:**

1. $\langle W_k\rangle = 1.5 \cdot 1.381 \cdot 10^{-23}\,\mathrm{J/K} \cdot 300\,\mathrm{K} \approx 6.21 \cdot 10^{-21}\,\mathrm{J}$. This holds for all gases, because it depends only on temperature.
2. Nitrogen: $v_{\text{eff}} = \sqrt{\dfrac{3 \cdot 8.314 \cdot 300}{0.028}}\,\mathrm{m/s} \approx 517\,\mathrm{m/s}$ (molar mass in $\mathrm{kg/mol}$!).
3. Helium: $v_{\text{eff}} = \sqrt{\dfrac{3 \cdot 8.314 \cdot 300}{0.0040}}\,\mathrm{m/s} \approx 1.37 \cdot 10^3\,\mathrm{m/s}$.
4. Since $v_{\text{eff}} \propto 1/\sqrt{M}$, the ratio of the speeds is $\sqrt{28/4.0} = \sqrt{7} \approx 2.65$.
5. Answer: the mean kinetic energy is approximately $6.21 \cdot 10^{-21}\,\mathrm{J}$; nitrogen molecules have a root-mean-square speed of approximately $517\,\mathrm{m/s}$ and helium atoms approximately $1370\,\mathrm{m/s}$.

### Example 3 (harder)

$2.0\,\mathrm{mol}$ of nitrogen in a cylinder with a piston has a temperature of $300\,\mathrm{K}$ and a pressure of $1.00\,\mathrm{bar}$. We heat the gas to $400\,\mathrm{K}$, once at constant volume and once at constant pressure. How much heat do we need in each case? What is the change in internal energy, and how much work does the gas do at constant pressure? Then we turn the question round: by how much does the gas warm up and what is its final volume if, at a constant pressure of $1.00\,\mathrm{bar}$, we supply as much heat as it needs at constant volume to be heated to $400\,\mathrm{K}$? Treat nitrogen as an ideal diatomic gas.

**Podatki:** $n = 2.0\,\mathrm{mol}$, $T_1 = 300\,\mathrm{K}$, $T_2 = 400\,\mathrm{K}$, $p = 1.00\,\mathrm{bar} = 1.00 \cdot 10^5\,\mathrm{Pa}$, diatomic gas ($f = 5$), $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** $Q_V$, $Q_p$, $\Delta W_n$, the work done by the gas at constant pressure $A'$; and, for supplied heat $Q_V$ at constant pressure, also $\Delta T'$, the final temperature $T'$ and the final volume $V'$

:::formula
$C_V = \tfrac{5}{2}R$, $C_p = C_V + R = \tfrac{7}{2}R$; $Q_V = nC_V\Delta T$, $Q_p = nC_p\Delta T$, $\Delta W_n = nC_V\Delta T$, $A' = p\Delta V = nR\Delta T$, $V = nRT/p$
:::

**Rešitev:**

1. $\Delta T = 100\,\mathrm{K}$, $C_V = 2.5 \cdot 8.314 \approx 20.8\,\mathrm{J/(mol\,K)}$, $C_p \approx 29.1\,\mathrm{J/(mol\,K)}$.
2. At constant volume: $Q_V = 2.0 \cdot 20.785 \cdot 100\,\mathrm{J} \approx 4.16\,\mathrm{kJ}$.
3. At constant pressure: $Q_p = 2.0 \cdot 29.10 \cdot 100\,\mathrm{J} \approx 5.82\,\mathrm{kJ}$.
4. The internal energy of an ideal gas depends only on temperature, so in both cases $\Delta W_n = nC_V\Delta T \approx 4.16\,\mathrm{kJ}$.
5. The work done by the gas at constant pressure: $A' = nR\Delta T = 2.0 \cdot 8.314 \cdot 100\,\mathrm{J} \approx 1.66\,\mathrm{kJ}$. Check: $Q_p - \Delta W_n = 5.82 - 4.16 = 1.66\,\mathrm{kJ}$. ✓
6. The reverse question: at constant pressure we supply $Q_V$, so $\Delta T' = \dfrac{Q_V}{nC_p} = \dfrac{nC_V\Delta T}{nC_p} = \dfrac{\Delta T}{\kappa} = \dfrac{100\,\mathrm{K}}{1.40} \approx 71.4\,\mathrm{K}$ and $T' \approx 371.4\,\mathrm{K}$. The temperature rise is smaller because part of the heat goes into work.
7. The initial volume from the ideal gas equation: $V_1 = \dfrac{2.0 \cdot 8.314 \cdot 300}{1.00 \cdot 10^5}\,\mathrm{m^3} \approx 0.0499\,\mathrm{m^3} = 49.9\,\mathrm{L}$. At constant pressure $V \propto T$: $V' = V_1T'/T_1 = 49.9\,\mathrm{L} \cdot 371.4/300 \approx 61.8\,\mathrm{L}$.
8. Answer: at constant volume we need approximately $4.16\,\mathrm{kJ}$ of heat, and at constant pressure approximately $5.82\,\mathrm{kJ}$. The internal energy increases by $4.16\,\mathrm{kJ}$ in both cases; at constant pressure the difference, $1.66\,\mathrm{kJ}$, goes into the work the gas does as it expands. If we supply only $4.16\,\mathrm{kJ}$ at constant pressure, the gas warms up by about $71\,\mathrm{K}$ (to $371\,\mathrm{K}$), and its volume increases from $49.9\,\mathrm{L}$ to about $61.8\,\mathrm{L}$.

### Example 4: your turn

Before setting off for the seaside, the absolute pressure of the air in a tyre at $15\,^\circ\mathrm{C}$ is $3.20\,\mathrm{bar}$. After two hours of driving, the air in the tyre warms up to $45\,^\circ\mathrm{C}$. What is the absolute pressure then, and what gauge pressure does the gauge show if the external pressure is $1.00\,\mathrm{bar}$? The volume of the tyre hardly changes.

**Podatki:** $p_1 = 3.20\,\mathrm{bar}$, $t_1 = 15\,^\circ\mathrm{C}$, $t_2 = 45\,^\circ\mathrm{C}$, $V$ constant, external pressure $p_z = 1.00\,\mathrm{bar}$
**Iščemo:** the absolute pressure $p_2$ and the gauge pressure $p_2 - p_z$

:::formula
$\dfrac{p_1}{T_1} = \dfrac{p_2}{T_2}$ (isochoric process), $T/\mathrm{K} = t/{}^\circ\mathrm{C} + 273.15$
:::

**Rešitev:**

1. The ideal gas equation requires absolute temperature: $T_1 = 288.15\,\mathrm{K}$, $T_2 = 318.15\,\mathrm{K}$.
2. The amount of gas and the volume are constant, so $p \propto T$: $p_2 = p_1 \cdot T_2/T_1$.
3. Insert the temperatures in kelvins, calculate $p_2$ and subtract the external pressure from it; compare your result below:

:::premisli
What are $p_2$ and the gauge pressure? By what percentage has the gauge pressure shown by the gauge increased?
---
$p_2 = 3.20\,\mathrm{bar} \cdot 318.15/288.15 \approx 3.53\,\mathrm{bar}$, the gauge pressure is $3.53 - 1.00 \approx 2.53\,\mathrm{bar}$ (in the morning $2.20\,\mathrm{bar}$). The absolute pressure has increased by about $10\,\%$ and the gauge pressure by about $15\,\%$, because the same external pressure $1.00\,\mathrm{bar}$ is subtracted from both values.
:::

## Pogoste napake

- **Temperature in degrees Celsius.** In $pV = nRT$, $\tfrac{3}{2}k_BT$ and $v_{\text{eff}}$, $T$ must be in kelvins. Heating a closed container from $27\,^\circ\mathrm{C}$ to $127\,^\circ\mathrm{C}$ increases the pressure by a factor of $400/300$, not $127/27$.
- **Molar mass in g/mol.** In $\sqrt{3RT/M}$ insert $M$ in $\mathrm{kg/mol}$, otherwise you get a speed that is $\sqrt{1000} \approx 32$ times too small.
- **Mixing units of pressure and volume.** With $R = 8.314\,\mathrm{J/(mol\,K)}$ use $\mathrm{Pa}$ and $\mathrm{m^3}$ (or, consistently, $\mathrm{kPa}$ and $\mathrm{L}$). $1\,\mathrm{bar} = 10^5\,\mathrm{Pa}$, $1\,\mathrm{L} = 10^{-3}\,\mathrm{m^3}$.
- **A single heat capacity for a gas.** A gas has different heat capacities at constant pressure and at constant volume; $C_p > C_V$, because at constant pressure the gas does work.
- **$\tfrac{3}{2}nRT$ for all gases.** This expression is only the translational part. At room temperature diatomic gases have $W_n = \tfrac{5}{2}nRT$.
- **Mean speed and root-mean-square speed.** $v_{\text{eff}} = \sqrt{\langle v^2\rangle}$ is not equal to the mean speed $\langle v\rangle$; they differ by a few per cent.

## Povzetek

- Ideal gas: $pV = nRT = Nk_BT$, $R = 8.314\,\mathrm{J/(mol\,K)}$, $k_B = 1.381 \cdot 10^{-23}\,\mathrm{J/K}$; $T$ in kelvins.
- Kinetic theory: $p = \tfrac{1}{3}\tfrac{N}{V}m_0\langle v^2\rangle$, $\langle W_k\rangle = \tfrac{3}{2}k_BT$, $v_{\text{eff}} = \sqrt{3RT/M}$.
- The internal energy of an ideal gas depends only on $T$: $W_n = \tfrac{f}{2}nRT$ ($f = 3$ monatomic, $f = 5$ diatomic).
- $C_V = \tfrac{f}{2}R$, $C_p = C_V + R$, $\kappa = C_p/C_V$ ($1.67$ and $1.40$ respectively).

## Za izpit

You must be able to state:

- the assumptions of the ideal gas model and the ideal gas equation with its conditions (equilibrium state, absolute temperature, fixed amount of gas for $p_1V_1/T_1 = p_2V_2/T_2$), together with its derivation from Boyle's, Gay-Lussac's and Avogadro's laws;
- the derivation of $p = \tfrac{1}{3}\tfrac{N}{V}m_0\langle v^2\rangle$ and, from it, $\langle W_k\rangle = \tfrac{3}{2}k_BT$ and $v_{\text{eff}} = \sqrt{3RT/M}$;
- the equipartition theorem with its conditions and $W_n = \tfrac{f}{2}nRT$ for monatomic, diatomic and non-linear molecules;
- the definitions of $C_V$ and $C_p$, the proof of Mayer's relation and the justification of why $\Delta W_n = nC_V\Delta T$ for every process of an ideal gas.

### Problem 1

Rigid containers A ($V_A = 2.0\,\mathrm{L}$) and B ($V_B = 3.0\,\mathrm{L}$) are connected by a thin tube with a closed valve; both are thermally insulated from the surroundings. A contains helium at $300\,\mathrm{K}$ and $2.0\,\mathrm{bar}$, and B contains helium at $450\,\mathrm{K}$ and $1.0\,\mathrm{bar}$. We open the valve and wait for equilibrium to be established. Calculate the final pressure, the final temperature and the final root-mean-square speed of the helium atoms. Justify whether the final pressure would change if both containers held nitrogen instead of helium. $R = 8.314\,\mathrm{J/(mol\,K)}$, $M(\mathrm{He}) = 4.0\,\mathrm{g/mol}$; neglect the volume of the tube.

**Rešitev:**

1. The amounts of substance from the ideal gas equation: $n_A = \dfrac{2.0 \cdot 10^5 \cdot 2.0 \cdot 10^{-3}}{8.314 \cdot 300}\,\mathrm{mol} \approx 0.160\,\mathrm{mol}$, $n_B = \dfrac{1.0 \cdot 10^5 \cdot 3.0 \cdot 10^{-3}}{8.314 \cdot 450}\,\mathrm{mol} \approx 0.0802\,\mathrm{mol}$, in total $n \approx 0.241\,\mathrm{mol}$.
2. The containers are rigid and insulated, so the gas receives no heat and does no work: the total internal energy is conserved.
3. For a monatomic gas $W_n = \tfrac{3}{2}nRT = \tfrac{3}{2}pV$. Conservation of energy gives $\tfrac{3}{2}(p_AV_A + p_BV_B) = \tfrac{3}{2}p(V_A + V_B)$, so $p = \dfrac{2.0 \cdot 2.0 + 1.0 \cdot 3.0}{5.0}\,\mathrm{bar} = 1.4\,\mathrm{bar}$.
4. The final temperature: $T = \dfrac{p(V_A + V_B)}{nR} = \dfrac{1.4 \cdot 10^5 \cdot 5.0 \cdot 10^{-3}}{0.2406 \cdot 8.314}\,\mathrm{K} \approx 350\,\mathrm{K}$. Check using conservation of energy: $T = (n_AT_A + n_BT_B)/n = (0.1604 \cdot 300 + 0.0802 \cdot 450)/0.2406\,\mathrm{K} \approx 350\,\mathrm{K}$. ✓
5. The root-mean-square speed: $v_{\text{eff}} = \sqrt{3 \cdot 8.314 \cdot 350/0.0040}\,\mathrm{m/s} \approx 1.48 \cdot 10^3\,\mathrm{m/s}$.
6. For nitrogen $W_n = \tfrac{5}{2}pV$; the factor $\tfrac{f}{2}$ cancels in the equation from step 3, so the final pressure is again $1.4\,\mathrm{bar}$ (and $T$ is also the same), as long as the gas in both containers is the same.
7. Answer: the final pressure is $1.4\,\mathrm{bar}$, the final temperature about $350\,\mathrm{K}$ and the root-mean-square speed of the helium atoms about $1480\,\mathrm{m/s}$; with nitrogen the pressure would be the same.

### Problem 2

State the equipartition theorem precisely, with its conditions. Derive the molar heat capacities $C_V$ and $C_p$ for a monatomic and a diatomic ideal gas at room temperature, prove Mayer's relation and justify whether the adiabatic index of water vapour (a non-linear molecule) at moderate temperatures is greater or less than $1.40$.

**Rešitev:**

1. Theorem: in thermal equilibrium at temperature $T$, when $k_BT$ is large compared with the spacings of the energy levels, each degree of freedom that appears in the energy as a quadratic term contributes on average $\tfrac{1}{2}k_BT$ per molecule.
2. Since there are no forces between the molecules of an ideal gas, $W_n = N\tfrac{f}{2}k_BT = \tfrac{f}{2}nRT$. At constant volume $Q = \Delta W_n$, so $C_V = \tfrac{1}{n}\tfrac{\mathrm{d}W_n}{\mathrm{d}T} = \tfrac{f}{2}R$.
3. Mayer's relation: $Q = \Delta W_n + p\Delta V$, $\Delta W_n = nC_V\Delta T$ (depends only on $T$), at constant pressure $p\Delta V = nR\Delta T$, so $C_p = C_V + R$.
4. Monatomic gas ($f = 3$, translation only): $C_V = \tfrac{3}{2}R \approx 12.5\,\mathrm{J/(mol\,K)}$, $C_p = \tfrac{5}{2}R \approx 20.8\,\mathrm{J/(mol\,K)}$, $\kappa = 5/3$.
5. Diatomic gas ($f = 5$: three translational and two rotational degrees of freedom; rotation about the axis of the molecule and vibration are not excited): $C_V = \tfrac{5}{2}R \approx 20.8\,\mathrm{J/(mol\,K)}$, $C_p = \tfrac{7}{2}R \approx 29.1\,\mathrm{J/(mol\,K)}$, $\kappa = 1.40$.
6. The non-linear molecule $\mathrm{H_2O}$ has three rotational degrees of freedom, $f = 6$: $C_V = 3R$, $C_p = 4R$, $\kappa = 4/3 \approx 1.33$.
7. Answer: more degrees of freedom mean a larger $C_V$ for the same difference $C_p - C_V = R$, so $\kappa = 1 + R/C_V$ is smaller; for water vapour $\kappa \approx 1.33 < 1.40$ (bond vibrations would lower it slightly further).

## Drugače: Na sliki

The balls in the box fly in all directions; billions of tiny impacts on the wall every second merge into a steady pressure.

:::risba skica
opis: A rectangular box with eight molecules drawn as small circles. The arrows beside them point in different directions: the motion is random. One molecule is flying towards the right-hand wall; at each rebound it transfers momentum 2 m₀ vₓ to the wall.
območje: 0; -1,2 .. 16; 6,5
pravokotnik: 1; 1 .. 11; 5,5 | debelo
krog: 2; 4,6 | 0,15 | polno modra
puščica: 2,15; 4,6 -> 3,15; 4,6
krog: 6; 4,6 | 0,15 | polno modra
puščica: 5,85; 4,6 -> 4,85; 4,6
krog: 8; 4,4 | 0,15 | polno modra
puščica: 8; 4,25 -> 8; 3,25
krog: 3; 3,6 | 0,15 | polno modra
puščica: 3,11; 3,71 -> 3,81; 4,41
krog: 2,2; 2 | 0,15 | polno modra
puščica: 2,2; 1,85 -> 2,2; 1,25
krog: 4,5; 2,6 | 0,15 | polno modra
puščica: 4,65; 2,6 -> 5,65; 2,6
krog: 7; 1,8 | 0,15 | polno modra
puščica: 6,89; 1,91 -> 6,19; 2,61
krog: 9,4; 3 | 0,15 | polno oranžna
puščica: 9,55; 3 -> 10,85; 3 | v_x | nad | oranžna
puščica: 12,8; 0,8 -> 11,15; 2,8
napis: 12,4; 0,2 | rebound from the wall | sredina
napis: 12,4; -0,7 | transfers 2 m_0 v_x | sredina
:::

- A box half the size (same $T$): impacts twice as frequent, twice the pressure.
- A hotter gas: the impacts are harder **and** more frequent, so $p \propto \langle v^2\rangle \propto T$.

In the $p(V)$ diagram the isotherms are hyperbolas $p = nRT/V$; the isotherm for a higher temperature lies higher and further to the right.

## Drugače: Uporaba v stroki

**Molar mass from vapour density.** From $\rho = pM/(RT)$ it follows that $M = \rho RT/p$: a container of known volume is filled with the vapour of the substance at known $T$ and $p$, and the vapour is weighed (the Dumas method). For air ($M \approx 29\,\mathrm{g/mol}$) at $20\,^\circ\mathrm{C}$ and $101\,\mathrm{kPa}$ you get $\rho \approx 1.20\,\mathrm{kg/m^3}$.

**Vacuum technology.** At constant temperature the mean free path of a molecule is inversely proportional to the pressure. At atmospheric pressure it is about $70\,\mathrm{nm}$ (which is why diffusion is slow), while at $10^{-4}\,\mathrm{Pa}$ in a mass spectrometer it is tens of metres: the ions fly through the chamber without collisions.

**Osmotic pressure.** For dilute solutions the van 't Hoff equation $\Pi = cRT$ holds (a form of the ideal gas equation $p = \frac{n}{V}RT$); osmometry is used to determine the molar masses of polymers and proteins.

**Isotope separation and diffusion.** The rate of effusion of a gas through tiny pores is proportional to $v_{\text{eff}} \propto 1/\sqrt{M}$. For gaseous $\mathrm{UF_6}$ the speeds of the molecules containing the two uranium isotopes differ only by a factor of $\sqrt{352/349} \approx 1.004$, which is why gaseous diffusion enrichment plants needed more than a thousand successive stages.

## Drugače: Korak za korakom s številkami

How many molecules are there in $1\,\mathrm{cm^3}$ of air at $20\,^\circ\mathrm{C}$ and $101\,325\,\mathrm{Pa}$?

1. **Units:** $V = 1\,\mathrm{cm^3} = 1.0 \cdot 10^{-6}\,\mathrm{m^3}$, $T = 293.15\,\mathrm{K}$.
2. **The ideal gas equation in terms of molecules:** $N = \dfrac{pV}{k_BT}$.
3. **Numerator and denominator:** $pV = 101\,325 \cdot 1.0 \cdot 10^{-6}\,\mathrm{J} \approx 0.101\,\mathrm{J}$, $k_BT = 1.381 \cdot 10^{-23} \cdot 293.15\,\mathrm{J} \approx 4.05 \cdot 10^{-21}\,\mathrm{J}$.
4. **Result:** $N \approx 0.101 / 4.05 \cdot 10^{-21} \approx 2.5 \cdot 10^{19}$ molecules.
5. **Preizkus:** at $20\,^\circ\mathrm{C}$ the molar volume is $24.1\,\mathrm{L}$; $N_A/(24.1 \cdot 10^{3}\,\mathrm{cm^3}) \approx 2.5 \cdot 10^{19}\,\mathrm{cm^{-3}}$. ✓

## Drugače: Bolj natančno

**Derivation of the pressure.** Consider a wall of area $S$ perpendicular to the $x$ axis. In a time $\Delta t$ the wall is hit by those molecules with velocity component $v_x > 0$ that are less than $v_x\Delta t$ away from it; there are $\tfrac{N}{V}Sv_x\Delta t$ of them (counting only molecules with this $v_x$). Each transfers momentum $2m_0v_x$. We average over all molecules, taking into account that only half of them are moving towards the wall:

$$p = \frac{F}{S} = \frac{1}{S\Delta t}\cdot\frac{1}{2}\frac{N}{V}S\Delta t\cdot 2m_0\langle v_x^2\rangle = \frac{N}{V}m_0\langle v_x^2\rangle.$$

Since all directions are equivalent, $\langle v_x^2\rangle = \langle v_y^2\rangle = \langle v_z^2\rangle = \tfrac{1}{3}\langle v^2\rangle$ and we obtain $p = \tfrac{1}{3}\tfrac{N}{V}m_0\langle v^2\rangle$. Collisions between molecules do not change the result, because momentum and energy are conserved in them.

**The Maxwell distribution.** The speeds of the molecules are not all equal but are distributed according to the Maxwell distribution

$$f(v) = 4\pi\left(\frac{m_0}{2\pi k_BT}\right)^{3/2}v^2\,e^{-m_0v^2/(2k_BT)}.$$

It gives the most probable speed $\sqrt{2k_BT/m_0}$, the mean speed $\sqrt{8k_BT/(\pi m_0)}$ and the root-mean-square speed $\sqrt{3k_BT/m_0}$, in a ratio of approximately $1 : 1.13 : 1.22$. The fraction of molecules with energy above the threshold $E_a$ is proportional to the Boltzmann factor $e^{-E_a/(k_BT)}$, which explains the Arrhenius dependence of the rate of chemical reactions on temperature.

**The limits of equipartition.** For the rotation of $\mathrm{N_2}$ the condition of the theorem is satisfied even at low temperatures, but for vibration only at several thousand kelvins; hence $C_V(\mathrm{N_2}) \approx \tfrac{5}{2}R$ at room temperature, and it increases at very high temperatures.

## Preveri se

? We reduce the volume of an ideal gas to one half at constant temperature. What happens to the pressure?
- It decreases to one half.
~ The proportionality is the wrong way round: at constant temperature $p$ and $V$ are inversely proportional, because in a smaller container the molecules hit the walls more often.
+ It doubles.
- It stays the same.
~ The speed of the molecules indeed does not change, but in half the volume each part of the wall is hit by twice as many molecules per second.
> In an isothermal process $pV = \text{const.}$, so when the volume is halved the pressure rises to twice its value.

? We double the absolute temperature of a gas. How does the root-mean-square speed of the molecules change?
- It doubles.
~ What doubles is the mean kinetic energy, which is proportional to $v^2$; the speed increases only as $\sqrt{T}$.
- It increases fourfold.
~ The speed is not proportional to $T^2$; in $v_{\text{eff}} = \sqrt{3RT/M}$ the temperature is under the square root.
+ It increases by a factor of $\sqrt{2}$.
> $v_{\text{eff}} = \sqrt{3RT/M} \propto \sqrt{T}$, so at twice the temperature the speed increases by a factor of $\sqrt{2} \approx 1.41$. It is the mean kinetic energy that doubles.

? What is the molar heat capacity at constant volume of a monatomic ideal gas?
+ $12.5\,\mathrm{J/(mol\,K)}$
- $20.8\,\mathrm{J/(mol\,K)}$
~ This is $\tfrac{5}{2}R$: it holds for $C_V$ of a diatomic gas or for $C_p$ of a monatomic one; a monatomic gas has only $3$ degrees of freedom.
- $8.31\,\mathrm{J/(mol\,K)}$
~ This is $R$, the difference $C_p - C_V$ according to Mayer's relation, not $C_V$ itself.
> $C_V = \tfrac{3}{2}R = 1.5 \cdot 8.314\,\mathrm{J/(mol\,K)} \approx 12.5\,\mathrm{J/(mol\,K)}$. $20.8$ holds for $C_p$ of a monatomic gas or $C_V$ of a diatomic gas.

? We heat a closed gas cylinder from $27\,^\circ\mathrm{C}$ to $127\,^\circ\mathrm{C}$. By what factor does the pressure increase?
- $4.7$
~ This is $127/27$: temperatures in degrees Celsius; the ideal gas equation requires kelvins.
+ $1.33$
- $1.15$
~ This is $\sqrt{T_2/T_1}$, the factor by which the root-mean-square speed of the molecules increases; the pressure is proportional to $\langle v^2\rangle$, that is, to $T$.
> At constant volume $p \propto T$ with the temperature in kelvins: $400.15/300.15 \approx 1.33$. You get a factor of $4.7$ if you mistakenly divide the temperatures in degrees Celsius.

? The air in an aircraft cabin has a temperature of $22\,^\circ\mathrm{C}$. According to kinetic theory, what does this temperature tell us about the air molecules?
- All the molecules move at the same speed, which is determined by the temperature.
~ The speeds of the molecules are distributed (the Maxwell distribution); temperature determines only the average, and individual molecules are faster or slower.
+ What the mean kinetic energy of the random motion of one molecule is.
- What the total internal energy of the air in the cabin is.
~ The internal energy $W_n = \tfrac{f}{2}nRT$ also depends on the amount of gas and the degrees of freedom; temperature is a measure per molecule.
> $\langle W_k\rangle = \tfrac{3}{2}k_BT$: absolute temperature is a measure of the mean translational kinetic energy of one molecule, no matter how much gas there is.

:::simboli
p | pressure of the gas | pV = nRT | Pa
p_1, p_2 | pressure of the gas in states 1 and 2 | | Pa
p_0 | standard atmospheric pressure | | Pa | 1.013 · 10⁵ Pa
p_z | external (atmospheric) pressure | | Pa | the gauge pressure is p − p_z
V | volume of the gas | | m^3
V_0 | volume of the gas at standard conditions | V_0 = \frac{nRT_0}{p_0} | m^3
n | amount of substance | n = \frac{N}{N_A} | mol | from the ideal gas equation n = pV/(RT)
N | number of molecules | N = nN_A | –
N_A | Avogadro constant | | mol^{-1} | 6.022 · 10²³ mol⁻¹
R | universal gas constant | | J/(mol K) | 8.314 J/(mol K)
k_B | Boltzmann constant | k_B = \frac{R}{N_A} | J/K | 1{,}381 · 10⁻²³ J/K
T | absolute temperature | | K
T_0 | temperature at standard conditions | | K | 273{,}15 K
T_1, T_2 | temperature of the gas in states 1 and 2 | | K
t | temperature in degrees Celsius | T/\mathrm{K} = t/{}^\circ\mathrm{C} + 273.15 | °C
m_0 | mass of one molecule | | kg
m | mass of the gas | m = nM | kg
M | molar mass | | kg/mol | in problems often in g/mol
v | speed of a molecule | | m/s
v_x | component of the molecule's velocity in the x direction | | m/s
v_{\text{eff}} | root-mean-square speed of the molecules | v_{\text{eff}} = \sqrt{\langle v^2\rangle} = \sqrt{\frac{3RT}{M}} | m/s | slightly greater than the mean speed
W_k | kinetic energy of a molecule | \langle W_k\rangle = \tfrac{3}{2}k_BT | J | ⟨ ⟩ denotes the average
W_n | internal energy of the gas | W_n = \tfrac{f}{2}nRT | J | f is the number of degrees of freedom
\Delta W_n | change in the internal energy of the gas | \Delta W_n = nC_V\Delta T | J | holds for every process
C_V | molar heat capacity at constant volume | C_V = \tfrac{f}{2}R | J/(mol K)
C_p | molar heat capacity at constant pressure | C_p = C_V + R | J/(mol K)
Q_V | heat at constant volume | Q_V = nC_V\Delta T | J
Q_p | heat at constant pressure | Q_p = nC_p\Delta T | J
A' | work done by the gas at constant pressure | A' = p\Delta V = nR\Delta T | J
F | force of the molecules on the wall | | N
\Delta t | time during which we count collisions with the wall | | s
S | area of the wall | | m^2
f | number of degrees of freedom | | – | f(v) is the Maxwell speed distribution (unit s/m)
e | base of the natural logarithm | | – | e ≈ 2{,}718
:::
