---
izvirnik: 4654a1b7069a
---
## Stoichiometry and solutions

| | |
|---|---|
| Amount of substance | $n = \dfrac{m}{M} = \dfrac{N}{N_A} = \dfrac{V}{V_m}$ (gas) |
| Concentrations | $c = \dfrac{n}{V}$, $\; \gamma = \dfrac{m}{V}$, $\; w = \dfrac{m_t}{m_r}$, $\; x_i = \dfrac{n_i}{\sum n}$, molality $b = \dfrac{n_t}{m_{\text{solvent}}}$ |
| Conversion | $c = \dfrac{w \rho}{M}$ |
| Dilution, mixing | $c_1 V_1 = c_2 V_2$, $\; c = \dfrac{c_1 V_1 + c_2 V_2}{V_1 + V_2}$ |
| Yield | $\eta = \dfrac{n_{\text{actual}}}{n_{\text{theoretical}}}$ |

:::simboli
n | amount of substance | n = \dfrac{m}{M} | mol | $n_i$: amount of component $i$; $n_t$: amount of solute; $n_{\text{actual}}$, $n_{\text{theoretical}}$: amount of product actually obtained and theoretically expected
m | mass | | g | $m_t$: mass of the solute; $m_r$: mass of the solution; $m_{\text{solvent}}$: mass of the solvent
M | molar mass | | g/mol |
N | number of particles | | – |
N_A | Avogadro constant | | mol^{-1} |
V | volume (of the solution or gas) | | L | $V_1$, $V_2$: volumes before and after dilution, or of the two solutions when mixing
V_m | molar volume of a gas | | L/mol |
c | amount concentration | c = \dfrac{n}{V} | mol/L | $c_1$, $c_2$: concentrations before and after dilution, or of the two solutions when mixing
\gamma | mass concentration | \gamma = \dfrac{m}{V} | g/L |
w | mass fraction | w = \dfrac{m_t}{m_r} | – |
x_i | mole fraction of component $i$ | x_i = \dfrac{n_i}{\sum n} | – |
b | molality | b = \dfrac{n_t}{m_{\text{solvent}}} | mol/kg |
\rho | density of the solution | | g/L |
\eta | yield | \eta = \dfrac{n_{\text{actual}}}{n_{\text{theoretical}}} | – |
:::

## Gases

| | |
|---|---|
| Ideal gas equation | $p V = n R T$, $\; \rho = \dfrac{p M}{R T}$ |
| Dalton's law | $p = \sum p_i$, $\; p_i = x_i\,p$ |
| Van der Waals equation | $\left(p + \dfrac{a n^2}{V^2}\right)(V - n b) = n R T$ |
| Graham | $\dfrac{v_1}{v_2} = \sqrt{\dfrac{M_2}{M_1}}$ |

:::simboli
p | pressure | | Pa | $p_i$: partial pressure of component $i$
V | volume | | m^3 |
n | amount of gas | | mol |
R | universal gas constant | | J/(mol\,K) |
T | thermodynamic temperature | | K |
\rho | density of the gas | \rho = \dfrac{p M}{R T} | kg/m^3 |
M | molar mass | | kg/mol | $M_1$, $M_2$: molar masses of the gases being compared
x_i | mole fraction of component $i$ | | – |
a | van der Waals constant for the attraction between molecules | | Pa\,m^6/mol^2 |
b | van der Waals constant for the volume of the molecules themselves | | m^3/mol |
v_1, v_2 | rate of effusion (escape through a small opening) of gas 1 and gas 2 | | mol/s | only the ratio $v_1/v_2$ (relative rate) matters, and it has no unit
:::

## Thermochemistry and thermodynamics

| | |
|---|---|
| Enthalpy | $\Delta H = Q_p$, $\; \Delta_r H^\circ = \sum_{\text{prod.}} \nu\,\Delta_f H^\circ - \sum_{\text{react.}} \nu\,\Delta_f H^\circ$ |
| Hess's law | the enthalpy of reaction does not depend on the path |
| Heat, calorimetry | $Q = m c \Delta T = C \Delta T$ |
| Kirchhoff's law | $\Delta_r H(T_2) = \Delta_r H(T_1) + \Delta_r c_p\,(T_2 - T_1)$ |
| Entropy | $\Delta_r S^\circ = \sum_{\text{prod.}} \nu S^\circ - \sum_{\text{react.}} \nu S^\circ$, $\; \Delta S = \dfrac{Q_{\text{rev}}}{T}$ |
| Gibbs free energy | $\Delta G = \Delta H - T\Delta S$; $\Delta G < 0$ spontaneous reaction |
| Relation to equilibrium | $\Delta_r G = \Delta_r G^\circ + R T \ln Q$, $\; \Delta_r G^\circ = -R T \ln K$ |
| Van 't Hoff equation | $\ln\dfrac{K_2}{K_1} = -\dfrac{\Delta_r H^\circ}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$ |
| Clausius–Clapeyron | $\ln\dfrac{p_2}{p_1} = -\dfrac{\Delta_{\text{izp}} H}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$ |

:::simboli
H | enthalpy | | kJ/mol | $\Delta H = Q_p$: the change in enthalpy is the heat at constant pressure
\Delta_r, \Delta_f, \Delta_{\text{izp}} | change in a reaction, in formation from the elements, in vaporisation | | | $\Delta_r H^\circ$: standard enthalpy of reaction; $\Delta_f H^\circ$: standard enthalpy of formation; $\Delta_{\text{izp}} H$: enthalpy of vaporisation
Q | heat (in $\Delta_r G = \Delta_r G^\circ + R T \ln Q$: reaction quotient) | Q = m c \Delta T | J | $Q_p$: at constant pressure; $Q_{\text{rev}}$: in a reversible change; the reaction quotient has no unit
\nu | stoichiometric coefficient | | – |
m | mass | | g |
c | specific heat capacity | | J/(g\,K) |
C | heat capacity (e.g. of a calorimeter) | C = m c | J/K |
c_p | molar heat capacity at constant pressure | | J/(mol\,K) | $\Delta_r c_p$: difference between products and reactants
T | thermodynamic temperature | | K | $T_1$, $T_2$: initial and final temperature; $\Delta T$: change in temperature
S | entropy | | J/K | $S^\circ$: standard molar entropy in $\mathrm{J/(mol\,K)}$; $\Delta S$: change in entropy
G | Gibbs free energy | G = H - T S | kJ/mol | $\Delta G < 0$: the reaction is spontaneous
R | universal gas constant | | J/(mol\,K) |
K | equilibrium constant | | – | $K_1$, $K_2$: at temperatures $T_1$ and $T_2$
p | vapour pressure | | Pa | $p_1$, $p_2$: at temperatures $T_1$ and $T_2$
:::

## Chemical equilibrium

| | |
|---|---|
| Equilibrium constant | $a A + b B \rightleftharpoons c C + d D$: $\; K_c = \dfrac{[C]^c [D]^d}{[A]^a [B]^b}$ |
| Gases | $K_p = K_c (R T)^{\Delta n}$ |
| Solubility product | $\mathrm{A_m B_n} \rightleftharpoons m\,\mathrm{A}^{n+} + n\,\mathrm{B}^{m-}$: $\; K_{sp} = [\mathrm{A}]^m [\mathrm{B}]^n$, for $\mathrm{AB}$: $s = \sqrt{K_{sp}}$ |
| Le Chatelier | the system responds so as to reduce the effect of the disturbance |

:::simboli
A, B, C, D | reactants A, B and products C, D | | | $[A]$: equilibrium amount concentration of substance A
a, b, c, d | stoichiometric coefficients of substances A, B, C, D | | – |
K_c | equilibrium constant in terms of concentrations | | – |
K_p | equilibrium constant in terms of partial pressures | K_p = K_c (R T)^{\Delta n} | – |
R | universal gas constant | | J/(mol\,K) | the units of $R$ must match the units of pressure and concentration
T | thermodynamic temperature | | K |
n | number of anions in the formula $\mathrm{A_m B_n}$ (and the charge of the cation) | | – | $\Delta n$: change in the amount of gases (products minus reactants) in the balanced equation
m | number of cations in the formula $\mathrm{A_m B_n}$ (and the charge of the anion) | | – |
K_{sp} | solubility product | | – |
s | molar solubility | s = \sqrt{K_{sp}} | mol/L |
:::

## Acids and bases

| | |
|---|---|
| pH | $\mathrm{pH} = -\log[\mathrm{H_3O^+}]$, $\; \mathrm{pH} + \mathrm{pOH} = 14$ ($25\,^\circ\mathrm{C}$), $\; K_w = [\mathrm{H_3O^+}][\mathrm{OH^-}] = 10^{-14}$ |
| Weak acid | $K_a = \dfrac{[\mathrm{H_3O^+}][\mathrm{A^-}]}{[\mathrm{HA}]}$, $\; [\mathrm{H_3O^+}] \approx \sqrt{K_a c}$, $\; K_a K_b = K_w$ |
| Degree of protolysis | $\alpha = \dfrac{[\mathrm{A^-}]}{c}$, Ostwald $K_a = \dfrac{\alpha^2 c}{1 - \alpha}$ |
| Buffer (Henderson–Hasselbalch) | $\mathrm{pH} = \mathrm{p}K_a + \log\dfrac{[\mathrm{A^-}]}{[\mathrm{HA}]}$ |
| Titration | equivalence point $n(\mathrm{H^+}) = n(\mathrm{OH^-})$; at half-neutralisation of a weak acid $\mathrm{pH} = \mathrm{p}K_a$ |

:::simboli
\mathrm{pH} | pH | \mathrm{pH} = -\log[\mathrm{H_3O^+}] | – |
\mathrm{pOH} | pOH | \mathrm{pOH} = -\log[\mathrm{OH^-}] | – |
K_w | ionic product of water | | – | $10^{-14}$ at $25\,^\circ\mathrm{C}$
K_a | acid dissociation constant | | – | $\mathrm{p}K_a = -\log K_a$
K_b | base dissociation constant | | – |
c | initial (analytical) concentration of the acid | | mol/L |
\alpha | degree of protolysis | \alpha = \dfrac{[\mathrm{A^-}]}{c} | – | fraction of molecules that have undergone protolysis, between 0 and 1
n | amount of substance | | mol |
:::

## Kinetics

| | |
|---|---|
| Rate of reaction | $v = -\dfrac{1}{a}\dfrac{\mathrm{d}[A]}{\mathrm{d}t} = k [A]^m [B]^n$ |
| Zero order | $[A] = [A]_0 - k t$, $\; t_{1/2} = \dfrac{[A]_0}{2k}$ |
| First order | $\ln[A] = \ln[A]_0 - k t$, $\; t_{1/2} = \dfrac{\ln 2}{k}$ |
| Second order | $\dfrac{1}{[A]} = \dfrac{1}{[A]_0} + k t$, $\; t_{1/2} = \dfrac{1}{k[A]_0}$ |
| Arrhenius | $k = A e^{-E_a/(R T)}$, $\; \ln\dfrac{k_2}{k_1} = -\dfrac{E_a}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$ |

:::simboli
v | rate of reaction | v = -\dfrac{1}{a}\dfrac{\mathrm{d}[A]}{\mathrm{d}t} | mol/(L\,s) |
a | stoichiometric coefficient of substance A | | – |
A | reactant A (in the Arrhenius equation: pre-exponential factor) | | | $[A]$: concentration of A at time $t$; $[A]_0$: initial concentration; the factor $A$ has the same unit as $k$
B | reactant B | | | $[B]$: concentration of B
t | time | | s |
k | rate constant of the reaction | | | the unit depends on the order: zero order $\mathrm{mol/(L\,s)}$, first order $\mathrm{s^{-1}}$, second order $\mathrm{L/(mol\,s)}$; $k_1$, $k_2$: at $T_1$ and $T_2$
m, n | order of the reaction with respect to A, with respect to B | | – | determined by experiment, not from the reaction equation
t_{1/2} | half-life | | s |
e | Euler's number | | – |
E_a | activation energy | | J/mol |
R | universal gas constant | | J/(mol\,K) |
T | thermodynamic temperature | | K | $T_1$, $T_2$: temperatures at which we measure $k_1$ and $k_2$
:::

## Electrochemistry

| | |
|---|---|
| Cell voltage | $E^\circ = E^\circ_{\text{cathode}} - E^\circ_{\text{anode}}$, $\; \Delta G^\circ = -z F E^\circ$ |
| Nernst equation | $E = E^\circ - \dfrac{R T}{z F}\ln Q = E^\circ - \dfrac{0.0592\,\mathrm{V}}{z}\log Q$ ($25\,^\circ\mathrm{C}$) |
| Relation to equilibrium | $\ln K = \dfrac{z F E^\circ}{R T}$ |
| Faraday's law | $m = \dfrac{M I t}{z F}$, $\; Q = I t = n z F$ |

:::simboli
E | electrode potential or cell voltage | | V | $E^\circ$: standard value; $E^\circ_{\text{cathode}}$, $E^\circ_{\text{anode}}$: standard reduction potentials of the cathode and the anode
G | Gibbs free energy | | J/mol | $\Delta G^\circ$: standard Gibbs free energy of reaction
z | number of electrons exchanged (per formula unit of the reaction) | | – |
F | Faraday constant | | C/mol |
R | universal gas constant | | J/(mol\,K) |
T | thermodynamic temperature | | K |
Q | reaction quotient (in Faraday's law: electric charge) | | – | the charge $Q = I t$ is measured in $\mathrm{C}$
K | equilibrium constant | | – |
m | mass of the deposited substance | m = \dfrac{M I t}{z F} | g |
M | molar mass | | g/mol |
I | electric current | | A |
t | time | | s |
n | amount of the deposited substance | | mol |
:::

## Colligative properties

| | |
|---|---|
| Raoult's law | $p = x_{\text{solvent}}\,p^\circ$ |
| Boiling point elevation, freezing point depression | $\Delta T_v = i K_e b$ (water: $K_e = 0.512\,\mathrm{K\,kg/mol}$); $\Delta T_t = i K_k b$ (water: $K_k = 1.86\,\mathrm{K\,kg/mol}$) |
| Osmotic pressure | $\Pi = i c R T$ |

:::simboli
p | vapour pressure above the solution | p = x_{\text{solvent}}\,p^\circ | Pa | $p^\circ$: vapour pressure of the pure solvent
x_{\text{solvent}} | mole fraction of the solvent | | – |
T | temperature | | K | $\Delta T_v$: boiling point elevation; $\Delta T_t$: freezing point depression
i | van 't Hoff factor | | – | number of particles formed from one formula unit (for non-electrolytes $1$)
K_e | ebullioscopic constant of the solvent | | K\,kg/mol |
K_k | cryoscopic constant of the solvent | | K\,kg/mol |
b | molality of the solute | | mol/kg |
\Pi | osmotic pressure | \Pi = i c R T | Pa |
c | amount concentration of the solute | | mol/m^3 | with $c$ in $\mathrm{mol/L}$ and $R = 8.314\,\mathrm{kPa\,L/(mol\,K)}$ we get $\Pi$ in kPa
R | universal gas constant | | J/(mol\,K) |
:::

## Atomic structure and bonding

| | |
|---|---|
| Photon energy | $E = h\nu = \dfrac{h c}{\lambda}$ |
| Hydrogen atom | $E_n = -\dfrac{2.18 \cdot 10^{-18}\,\mathrm{J}}{n^2}$ |
| Quantum numbers | $n = 1, 2, \dots$; $\; l = 0, \dots, n-1$; $\; m_l = -l, \dots, l$; $\; m_s = \pm\tfrac{1}{2}$ |
| Formal charge | $\mathrm{FN} = \text{valence } e^- - \text{non-bonding } e^- - \tfrac{1}{2}\,\text{bonding } e^-$ |
| Bond order (MO) | $\dfrac{1}{2}(\text{bonding } e^- - \text{antibonding } e^-)$ |
| Dipole moment | $\mu = q\,d$ |
| Beer–Lambert | $A = \log\dfrac{I_0}{I} = \varepsilon\,l\,c$ |

:::simboli
E | photon energy | E = h\nu | J | $E_n$: energy of the electron in the $n$-th state of the hydrogen atom
h | Planck constant | | J\,s |
\nu | frequency | | Hz |
c | speed of light (in the Beer–Lambert law: amount concentration) | | m/s | concentration is measured in $\mathrm{mol/L}$
\lambda | wavelength | | m |
n | principal quantum number | | – | $n = 1, 2, 3, \dots$
l | azimuthal (orbital) quantum number (in the Beer–Lambert law: path length of the light through the sample) | | – | the path length is measured in cm
m_l | magnetic quantum number | | – |
m_s | spin quantum number | | – |
\mathrm{FN} | formal charge of an atom in a molecule or ion | \mathrm{FN} = \text{valence } e^- - \text{non-bonding } e^- - \tfrac{1}{2}\,\text{bonding } e^- | – | an integer; the sum of the formal charges equals the charge of the particle
e | electron (in $e^-$) | | |
\mu | dipole moment | \mu = q\,d | C\,m | often in debyes (D)
q | partial charge at the ends of the dipole | | C |
d | distance between the charges | | m |
A | absorbance | A = \log\dfrac{I_0}{I} | – |
I | intensity of the transmitted light | | | $I_0$: intensity of the incident light
\varepsilon | molar absorption coefficient | | L/(mol\,cm) |
:::

## Constants

| | |
|---|---|
| Avogadro's number | $N_A = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$ |
| Universal gas constant | $R = 8.314\,\mathrm{J/(mol\,K)} = 0.08206\,\mathrm{L\,atm/(mol\,K)}$ |
| Faraday constant | $F = 96\,485\,\mathrm{C/mol}$ |
| Planck constant, speed of light | $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$, $\; c = 2.998 \cdot 10^{8}\,\mathrm{m/s}$ |
| Boltzmann constant | $k_B = 1.381 \cdot 10^{-23}\,\mathrm{J/K}$ |
| Molar volume | $V_m = 22.41\,\mathrm{L/mol}$ ($0\,^\circ\mathrm{C}$; $101.325\,\mathrm{kPa}$); $\; 24.79\,\mathrm{L/mol}$ ($25\,^\circ\mathrm{C}$; $100\,\mathrm{kPa}$) |
| Ionic product of water | $K_w = 1.0 \cdot 10^{-14}$ ($25\,^\circ\mathrm{C}$) |
| Standard conditions | $p^\circ = 100\,\mathrm{kPa}$, $\; T = 298.15\,\mathrm{K}$ |

:::simboli
N_A | Avogadro constant | | mol^{-1} |
R | universal gas constant | | J/(mol\,K) |
F | Faraday constant | | C/mol | the charge of one mole of electrons
h | Planck constant | | J\,s |
c | speed of light in a vacuum | | m/s |
k_B | Boltzmann constant | | J/K |
V_m | molar volume of an ideal gas | | L/mol |
K_w | ionic product of water | | – |
p | standard pressure (symbol $p^\circ$) | | kPa |
T | standard temperature | | K |
:::
