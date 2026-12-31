---
izvirnik: 70da3c8df378
---
## Kinematics and dynamics

| | |
|---|---|
| Velocity, acceleration | $\vec{v} = \dfrac{\mathrm{d}\vec{r}}{\mathrm{d}t}$, $\; \vec{a} = \dfrac{\mathrm{d}\vec{v}}{\mathrm{d}t}$, $\; a_t = \dfrac{\mathrm{d}v}{\mathrm{d}t}$, $\; a_r = \dfrac{v^2}{r}$ |
| Newton's laws | $\sum \vec{F} = \dfrac{\mathrm{d}\vec{G}}{\mathrm{d}t} = m\vec{a}$, $\; \vec{G} = m\vec{v}$, $\; \vec{F}_{12} = -\vec{F}_{21}$ |
| Impulse | $\int \vec{F}\,\mathrm{d}t = \Delta\vec{G}$ |
| Work, power | $A = \int \vec{F} \cdot \mathrm{d}\vec{s}$, $\; P = \vec{F} \cdot \vec{v}$ |
| Energy | $W_k = \dfrac{m v^2}{2}$, $\; \vec{F} = -\nabla W_p$, $\; A_{\text{noncons}} = \Delta(W_k + W_p)$ |
| Centre of mass | $\vec{r}_T = \dfrac{\sum m_i \vec{r}_i}{\sum m_i}$, $\; m\vec{a}_T = \sum \vec{F}_{\text{ext}}$ |
| Collisions | elastic: $\vec{G}$ and $W_k$ are conserved; inelastic: only $\vec{G}$ |
| Gravitation | $F = \dfrac{G m_1 m_2}{r^2}$, $\; W_p = -\dfrac{G m_1 m_2}{r}$, $\; v_1 = \sqrt{\dfrac{G M}{R}}$, $\; v_2 = \sqrt{\dfrac{2 G M}{R}}$ |
| Kepler's third law | $\dfrac{T^2}{a^3} = \dfrac{4\pi^2}{G M}$ |

:::simboli
\vec{r} | position vector | | m | $\vec{r}_i$: position of the $i$-th particle; $\vec{r}_T$: position of the centre of mass
\vec{v}, v | velocity | \vec{v} = \dfrac{\mathrm{d}\vec{r}}{\mathrm{d}t} | m/s | $v$: magnitude of the velocity
\vec{a} | acceleration | \vec{a} = \dfrac{\mathrm{d}\vec{v}}{\mathrm{d}t} | m/s^2 | $\vec{a}_T$: acceleration of the centre of mass
a_t | tangential component of the acceleration | a_t = \dfrac{\mathrm{d}v}{\mathrm{d}t} | m/s^2 |
a_r | radial (centripetal) component of the acceleration | a_r = \dfrac{v^2}{r} | m/s^2 |
a | semi-major axis of the elliptical orbit | | m | in Kepler's third law
t | time | | s |
r | radius of curvature of the path (for gravitation: distance between the centres of the masses) | | m |
\vec{F}, F | force | | N | $\vec{F}_{12}$: force of body 1 on body 2; $\vec{F}_{\text{ext}}$: resultant of the external forces; $F$: magnitude of the gravitational force
\vec{G} | momentum | \vec{G} = m\vec{v} | kg\,m/s |
m | mass | | kg | $m_i$: mass of the $i$-th particle; $m_1$, $m_2$: masses of the two bodies that attract each other
A | work | A = \int \vec{F} \cdot \mathrm{d}\vec{s} | J | $A_{\text{noncons}}$: work of the non-conservative forces
\vec{s} | displacement | | m |
P | power | P = \vec{F} \cdot \vec{v} | W |
W_k | kinetic energy | | J |
W_p | potential energy | \vec{F} = -\nabla W_p | J |
G | gravitational constant | | N\,m^2/kg^2 |
M | mass of the central body | | kg |
R | radius of the central body | | m |
v_1 | first cosmic (circular orbital) velocity near the surface | v_1 = \sqrt{\dfrac{G M}{R}} | m/s |
v_2 | escape (second cosmic) velocity | v_2 = \sqrt{\dfrac{2 G M}{R}} | m/s |
T | orbital period | | s |
:::

## Rigid bodies

| | |
|---|---|
| Angular quantities | $\omega = \dfrac{\mathrm{d}\varphi}{\mathrm{d}t}$, $\; \alpha = \dfrac{\mathrm{d}\omega}{\mathrm{d}t}$, $\; v = \omega r$, $\; a_t = \alpha r$ |
| Torque, angular momentum | $\vec{M} = \vec{r} \times \vec{F}$, $\; \vec{\Gamma} = \vec{r} \times \vec{G} = J\vec{\omega}$, $\; \vec{M} = \dfrac{\mathrm{d}\vec{\Gamma}}{\mathrm{d}t} = J\vec{\alpha}$ |
| Moment of inertia | $J = \sum m_i r_i^2 = \int r^2\,\mathrm{d}m$; parallel axis theorem (Steiner) $J = J_T + m d^2$ |
| Typical $J$ | rod (centre) $\dfrac{m l^2}{12}$, rod (end) $\dfrac{m l^2}{3}$, cylinder $\dfrac{m r^2}{2}$, ring $m r^2$, sphere $\dfrac{2 m r^2}{5}$ |
| Rotational energy | $W_{\text{rot}} = \dfrac{J \omega^2}{2}$, $\; P = M \omega$ |
| Rolling | $v_T = \omega r$, $\; W_k = \dfrac{m v_T^2}{2} + \dfrac{J_T \omega^2}{2}$ |

:::simboli
\varphi | angle of rotation | | rad |
\omega, \vec{\omega} | angular velocity | \omega = \dfrac{\mathrm{d}\varphi}{\mathrm{d}t} | s^{-1} |
\alpha, \vec{\alpha} | angular acceleration | \alpha = \dfrac{\mathrm{d}\omega}{\mathrm{d}t} | s^{-2} |
d | distance between the axes (parallel axis theorem) | | m | distance between the given axis and the parallel axis through the centre of mass
t | time | | s |
v | tangential speed | v = \omega r | m/s |
r | distance from the axis (for a cylinder, ring, sphere: radius) | | m | $r_i$: distance of the $i$-th particle from the axis
a_t | tangential acceleration | a_t = \alpha r | m/s^2 |
\vec{M}, M | torque | \vec{M} = \vec{r} \times \vec{F} | N\,m |
\vec{r} | position vector of the point of application relative to an origin on the axis | | m |
\vec{F} | force | | N |
\vec{\Gamma} | angular momentum | \vec{\Gamma} = J\vec{\omega} | kg\,m^2/s |
\vec{G} | momentum | | kg\,m/s |
J | moment of inertia | J = \sum m_i r_i^2 | kg\,m^2 | $J_T$: about the axis through the centre of mass
m | mass of the body | | kg | $m_i$: mass of the $i$-th particle
l | length of the rod | | m |
W_{\text{rot}} | rotational kinetic energy | W_{\text{rot}} = \dfrac{J \omega^2}{2} | J |
P | power | P = M \omega | W |
v_T | velocity of the centre of mass | v_T = \omega r | m/s | for rolling without slipping
W_k | total kinetic energy of the rolling body | | J |
:::

## Oscillations and waves

| | |
|---|---|
| Harmonic oscillation | $x = x_0 \sin(\omega t + \delta)$, $\; \ddot{x} + \omega_0^2 x = 0$ |
| Natural frequencies | spring $\omega_0 = \sqrt{\dfrac{k}{m}}$, simple pendulum $\omega_0 = \sqrt{\dfrac{g}{l}}$, physical pendulum $\omega_0 = \sqrt{\dfrac{m g d}{J}}$, $LC$: $\omega_0 = \dfrac{1}{\sqrt{L C}}$ |
| Damped | $\ddot{x} + 2\beta\dot{x} + \omega_0^2 x = 0$, $\; x = x_0 e^{-\beta t}\sin(\omega t + \delta)$, $\; \omega = \sqrt{\omega_0^2 - \beta^2}$ |
| Forced | $x_0 = \dfrac{F_0 / m}{\sqrt{(\omega_0^2 - \omega^2)^2 + 4\beta^2\omega^2}}$ |
| Waves | $u = u_0 \sin(k x - \omega t)$, $\; k = \dfrac{2\pi}{\lambda}$, $\; c = \lambda\nu = \dfrac{\omega}{k}$ |
| Wave equation | $\dfrac{\partial^2 u}{\partial t^2} = c^2 \dfrac{\partial^2 u}{\partial x^2}$ |
| Wave speed | string $c = \sqrt{\dfrac{F}{\mu}}$, rod $c = \sqrt{\dfrac{E}{\rho}}$, gas $c = \sqrt{\dfrac{\kappa R T}{M}}$ |
| Standing waves | string $l = n\dfrac{\lambda}{2}$, $\; \nu_n = \dfrac{n c}{2 l}$ |
| Doppler effect | $\nu' = \nu\,\dfrac{c \pm v_{\text{obs}}}{c \mp v_{\text{source}}}$ (upper signs: approaching) |
| Sound intensity | $j = \dfrac{P}{S}$, $\; L = 10 \log\dfrac{j}{j_0}\,\mathrm{dB}$, $\; j_0 = 10^{-12}\,\mathrm{W/m^2}$ |

:::simboli
x | displacement from the equilibrium position (for waves: position along the direction of propagation) | | m |
x_0 | amplitude | | m | in $x_0 = \dfrac{F_0/m}{\dots}$ the amplitude of the forced oscillation
\dot{x} | velocity | \dot{x} = \dfrac{\mathrm{d}x}{\mathrm{d}t} | m/s |
\ddot{x} | acceleration | \ddot{x} = \dfrac{\mathrm{d}\dot{x}}{\mathrm{d}t} | m/s^2 |
\omega | angular frequency | | s^{-1} | for damped oscillation the angular frequency of the damped oscillation; for forced oscillation the angular frequency of the driving force
\omega_0 | natural angular frequency | | s^{-1} |
t | time | | s |
\delta | phase shift | | rad |
k | spring constant (for waves: wavenumber) | | N/m | the wavenumber $k = \dfrac{2\pi}{\lambda}$ has the unit $\mathrm{m^{-1}}$
m | mass | | kg |
g | acceleration due to gravity | | m/s^2 |
l | length of the pendulum (for standing waves: length of the string) | | m |
d | distance from the axis of rotation to the centre of mass of the physical pendulum | | m |
J | moment of inertia about the axis of rotation | | kg\,m^2 |
L | inductance (in $L = 10 \log\dfrac{j}{j_0}$: sound intensity level) | | H | the intensity level is measured in dB
C | capacitance | | F |
\beta | damping coefficient | | s^{-1} |
e | Euler's number | | – | $e \approx 2.718$
F_0 | amplitude of the driving force | | N |
u | displacement of a particle of the medium | | m | $u_0$: wave amplitude
\lambda | wavelength | | m |
c | wave speed | c = \lambda\nu | m/s |
\nu | frequency | | Hz | $\nu_n$: frequency of the $n$-th normal mode of the string; $\nu'$: frequency detected by the observer
F | force stretching the string | | N |
\mu | linear density of the string | | kg/m |
E | elastic (Young's) modulus | | Pa |
\rho | density of the material of the rod | | kg/m^3 |
\kappa | ratio of the specific heats $c_p/c_V$ | | – |
R | universal gas constant | | J/(mol\,K) |
T | temperature of the gas | | K |
M | molar mass of the gas | | kg/mol |
n | order of the normal mode (number of half-wavelengths on the string) | | – | $n = 1, 2, 3, \dots$
v_{\text{obs}}, v_{\text{source}} | speed of the observer, speed of the source | | m/s | relative to the medium
j | energy flux density (intensity) of the sound | j = \dfrac{P}{S} | W/m^2 | $j_0$: threshold of hearing
P | power carried by the wave through the surface | | W |
S | area of the surface | | m^2 |
:::

## Thermodynamics

| | |
|---|---|
| Gas equation | $p V = n R T = N k_B T$ |
| First law | $\Delta W_n = Q - A$, $\; A = \int p\,\mathrm{d}V$ |
| Internal energy of an ideal gas | $W_n = n c_V T$; monatomic $c_V = \dfrac{3}{2}R$, diatomic $c_V = \dfrac{5}{2}R$; $\; c_p - c_V = R$, $\; \kappa = \dfrac{c_p}{c_V}$ |
| Processes | isothermal $A = n R T \ln\dfrac{V_2}{V_1}$; adiabatic $p V^\kappa = \text{const.}$ or $T V^{\kappa - 1} = \text{const.}$ |
| Entropy | $\mathrm{d}S = \dfrac{\mathrm{d}Q}{T}$, $\; \Delta S = n c_V \ln\dfrac{T_2}{T_1} + n R \ln\dfrac{V_2}{V_1}$ |
| Efficiency | $\eta = \dfrac{A}{Q_{\text{in}}}$, Carnot $\eta_C = 1 - \dfrac{T_2}{T_1}$ |
| Kinetic theory | $\dfrac{m_0 \overline{v^2}}{2} = \dfrac{3}{2} k_B T$, $\; v_{\text{eff}} = \sqrt{\dfrac{3 R T}{M}}$ |
| Heat conduction | $P = \lambda S \dfrac{\Delta T}{d}$, $\; j = -\lambda \dfrac{\mathrm{d}T}{\mathrm{d}x}$ |
| Radiation | $j = \sigma T^4$, Wien $\lambda_{\max} T = 2.898 \cdot 10^{-3}\,\mathrm{m\,K}$ |

:::simboli
p | pressure | | Pa |
V | volume | | m^3 | $V_1$, $V_2$: initial and final volume
n | amount of substance | | mol |
R | universal gas constant | | J/(mol\,K) |
T | absolute temperature | | K | $T_1$, $T_2$: initial and final temperature; for efficiency the temperature of the hot and the cold reservoir
N | number of molecules | | – |
k_B | Boltzmann constant | | J/K |
W_n | internal energy | W_n = n c_V T | J |
\Delta W_n | change in internal energy | \Delta W_n = Q - A | J |
Q | heat supplied | | J | $\mathrm{d}Q$: a small amount of heat supplied; $Q_{\text{in}}$: heat supplied to the engine in one cycle
A | work done by the gas | A = \int p\,\mathrm{d}V | J |
d | thickness of the layer | | m |
c_V, c_p | molar heat capacity at constant volume, at constant pressure | | J/(mol\,K) |
\kappa | ratio of the heat capacities | \kappa = \dfrac{c_p}{c_V} | – |
S | entropy (in $P = \lambda S \dfrac{\Delta T}{d}$: area of the layer) | | J/K | the area is measured in $\mathrm{m^2}$; $\Delta S$: change in entropy
\eta | efficiency | \eta = \dfrac{A}{Q_{\text{in}}} | – | $\eta_C$: efficiency of the Carnot engine
m_0 | mass of one molecule | | kg |
v | speed of a molecule | | m/s | $\overline{v^2}$: mean of the square of the speed; $v_{\text{eff}}$: root-mean-square speed
M | molar mass | | kg/mol |
P | rate of heat flow | P = \lambda S \dfrac{\Delta T}{d} | W |
\lambda | thermal conductivity | | W/(m\,K) |
\lambda_{\max} | wavelength at which a black body radiates most strongly | \lambda_{\max} = \dfrac{2.898 \cdot 10^{-3}\,\mathrm{m\,K}}{T} | m |
j | heat flux density (for radiation: emitted energy flux density) | | W/m^2 |
x | position along the direction of conduction | | m |
\sigma | Stefan constant | | W/(m^2\,K^4) |
:::

## Electricity and magnetism

| | |
|---|---|
| Coulomb | $F = \dfrac{e_1 e_2}{4\pi\varepsilon_0 r^2}$, $\; \vec{E} = \dfrac{\vec{F}}{e}$ |
| Gauss | $\oint \vec{E} \cdot \mathrm{d}\vec{S} = \dfrac{e_{\text{int}}}{\varepsilon_0}$ |
| Potential | $U = -\int \vec{E} \cdot \mathrm{d}\vec{s}$, $\; \vec{E} = -\nabla U$, point charge $U = \dfrac{e}{4\pi\varepsilon_0 r}$ |
| Capacitor | $C = \dfrac{e}{U}$, parallel-plate $C = \dfrac{\varepsilon\varepsilon_0 S}{d}$, $\; W = \dfrac{C U^2}{2}$, $\; w = \dfrac{\varepsilon_0 E^2}{2}$ |
| Current, resistance | $I = \dfrac{\mathrm{d}e}{\mathrm{d}t}$, $\; U = R I$, $\; R = \zeta\dfrac{l}{S}$, $\; P = U I$ |
| Kirchhoff's laws | $\sum I = 0$ at a junction, $\; \sum U = 0$ around a loop |
| $RC$ circuit | $U_C = U_0\left(1 - e^{-t/RC}\right)$, $\; \tau = R C$ |
| Lorentz force | $\vec{F} = e(\vec{E} + \vec{v} \times \vec{B})$, on a wire $\vec{F} = I\vec{l} \times \vec{B}$ |
| Biot–Savart | $\mathrm{d}\vec{B} = \dfrac{\mu_0 I}{4\pi}\dfrac{\mathrm{d}\vec{l} \times \vec{r}}{r^3}$; straight wire $B = \dfrac{\mu_0 I}{2\pi r}$, coil $B = \dfrac{\mu_0 N I}{l}$ |
| Ampère's law | $\oint \vec{B} \cdot \mathrm{d}\vec{s} = \mu_0 I$ |
| Induction | $U_i = -\dfrac{\mathrm{d}\Phi_m}{\mathrm{d}t}$, $\; \Phi_m = \int \vec{B} \cdot \mathrm{d}\vec{S}$, $\; U_i = -L\dfrac{\mathrm{d}I}{\mathrm{d}t}$, $\; W = \dfrac{L I^2}{2}$ |
| Alternating current | $X_L = \omega L$, $\; X_C = \dfrac{1}{\omega C}$, $\; Z = \sqrt{R^2 + (X_L - X_C)^2}$, $\; I_{\text{eff}} = \dfrac{I_0}{\sqrt{2}}$, $\; P = U_{\text{eff}} I_{\text{eff}} \cos\varphi$ |
| Maxwell's equations | $\nabla \cdot \vec{E} = \dfrac{\rho}{\varepsilon_0}$, $\; \nabla \cdot \vec{B} = 0$, $\; \nabla \times \vec{E} = -\dfrac{\partial\vec{B}}{\partial t}$, $\; \nabla \times \vec{B} = \mu_0\vec{j} + \mu_0\varepsilon_0\dfrac{\partial\vec{E}}{\partial t}$ |
| EM waves | $c = \dfrac{1}{\sqrt{\varepsilon_0\mu_0}}$, $\; E = c B$, $\; j = \dfrac{\varepsilon_0 c E_0^2}{2}$ |

:::simboli
F, \vec{F} | force | | N |
e | charge (in $e^{-t/RC}$: Euler's number) | | A\,s | $e_1$, $e_2$: charges; $e_{\text{int}}$: charge inside the closed surface; $\mathrm{d}e$: charge that flows in time $\mathrm{d}t$
\varepsilon_0 | permittivity of free space | | A\,s/(V\,m) |
\varepsilon | relative permittivity | | – |
r | distance from the charge or the wire | | m |
\vec{r} | vector from the wire element to the point considered | | m |
\vec{E}, E | electric field strength | \vec{E} = \dfrac{\vec{F}}{e} | V/m | $E_0$: amplitude of the electric field of the wave
d | separation of the capacitor plates | | m |
\vec{S}, S | area vector (perpendicular to the surface); area of the plate or of the cross-section | | m^2 |
\vec{s} | displacement along the path | | m |
U | potential or voltage | U = R I | V | $U_0$: source voltage or amplitude; $U_C$: voltage across the capacitor; $U_{\text{eff}}$: rms voltage
C | capacitance | C = \dfrac{e}{U} | F |
W | energy of the capacitor or the coil | | J |
w | energy density of the electric field | w = \dfrac{\varepsilon_0 E^2}{2} | J/m^3 |
I | electric current | I = \dfrac{\mathrm{d}e}{\mathrm{d}t} | A | $I_0$: current amplitude; $I_{\text{eff}}$: rms current
t | time | | s |
R | resistance | | \Omega |
\zeta | resistivity | | \Omega\,m |
l, \vec{l} | length of the wire or coil (vector in the direction of the current) | | m |
P | power | P = U I | W |
\tau | time constant | \tau = R C | s |
\vec{v} | velocity of the charge | | m/s |
\vec{B}, B | magnetic flux density | | T |
\mu_0 | permeability of free space | | V\,s/(A\,m) |
N | number of turns of the coil | | – |
\Phi_m | magnetic flux | \Phi_m = \int \vec{B} \cdot \mathrm{d}\vec{S} | Wb |
U_i | induced voltage | U_i = -\dfrac{\mathrm{d}\Phi_m}{\mathrm{d}t} | V |
L | inductance | | H |
\omega | angular frequency of the alternating voltage | | s^{-1} |
X_L, X_C | inductive, capacitive reactance | X_L = \omega L | \Omega |
Z | impedance | Z = \sqrt{R^2 + (X_L - X_C)^2} | \Omega |
\varphi | phase shift between the current and the voltage | | rad | $\cos\varphi$: power factor
\rho | volume charge density | | A\,s/m^3 |
\vec{j} | electric current density | | A/m^2 |
c | speed of light | c = \dfrac{1}{\sqrt{\varepsilon_0\mu_0}} | m/s |
j | energy flux density of the wave | j = \dfrac{\varepsilon_0 c E_0^2}{2} | W/m^2 |
:::

## Optics

| | |
|---|---|
| Law of refraction | $n_1 \sin\alpha_1 = n_2 \sin\alpha_2$, $\; n = \dfrac{c_0}{c}$, total internal reflection $\sin\alpha_m = \dfrac{n_2}{n_1}$ |
| Lenses, mirrors | $\dfrac{1}{f} = \dfrac{1}{a} + \dfrac{1}{b}$, magnification $M = -\dfrac{b}{a}$, mirror $f = \dfrac{r}{2}$, optical power $\omega = \dfrac{1}{f}$ |
| Interference | double slit or diffraction grating $d \sin\vartheta = N\lambda$ (maximum), single slit $b \sin\vartheta = N\lambda$ (minimum) |
| Thin film | $2 n d \cos\beta = \left(N + \tfrac{1}{2}\right)\lambda$ maximum (with one reflection from an optically denser medium) |
| Resolution | $\sin\vartheta_{\min} = 1.22\,\dfrac{\lambda}{D}$ |
| Polarisation | Malus $j = j_0 \cos^2\varphi$, Brewster $\tan\alpha_B = \dfrac{n_2}{n_1}$ |

:::simboli
n | refractive index | n = \dfrac{c_0}{c} | – | $n_1$, $n_2$: refractive indices of the first and the second medium
\alpha | angle relative to the normal | | ^\circ | $\alpha_1$: angle of incidence, $\alpha_2$: angle of refraction; $\alpha_m$: critical angle for total internal reflection; $\alpha_B$: Brewster's angle
c_0 | speed of light in a vacuum | | m/s |
c | speed of light in the medium | | m/s |
f | focal length | | m |
a | object distance | | m |
b | image distance (for a single slit: slit width) | | m |
M | magnification | M = -\dfrac{b}{a} | – | negative for an inverted image
r | radius of curvature of the mirror | | m |
\omega | optical power | \omega = \dfrac{1}{f} | m^{-1} | $1\,\mathrm{dpt} = 1\,\mathrm{m^{-1}}$
d | separation of the two slits or of the grating slits (for a thin film: film thickness) | | m |
\vartheta | angle relative to the incident direction | | ^\circ | $\vartheta_{\min}$: smallest resolvable angle
N | order of the maximum or minimum | | – | an integer
\lambda | wavelength of light in a vacuum | | m |
\beta | angle of refraction in the film | | ^\circ |
D | diameter of the aperture (objective) | | m |
j | light intensity after the polariser | j = j_0 \cos^2\varphi | W/m^2 | $j_0$: before the polariser
\varphi | angle between the polarisation direction of the light and the transmission direction of the polariser | | ^\circ |
:::

## Modern physics

| | |
|---|---|
| Photon | $W = h\nu = \dfrac{h c}{\lambda}$, $\; p = \dfrac{h}{\lambda}$, photoelectric effect $h\nu = A_i + W_{k,\max}$ |
| De Broglie | $\lambda = \dfrac{h}{p}$ |
| Uncertainty | $\Delta x\,\Delta p_x \ge \dfrac{\hbar}{2}$, $\; \hbar = \dfrac{h}{2\pi}$ |
| Compton effect | $\Delta\lambda = \dfrac{h}{m_e c}(1 - \cos\vartheta)$ |
| Hydrogen atom | $W_n = -\dfrac{13.6\,\mathrm{eV}}{n^2}$, $\; \dfrac{1}{\lambda} = R_\infty\left(\dfrac{1}{n_1^2} - \dfrac{1}{n_2^2}\right)$ |
| Schrödinger equation | $-\dfrac{\hbar^2}{2m}\dfrac{\mathrm{d}^2\psi}{\mathrm{d}x^2} + V\psi = W\psi$; infinite well $W_n = \dfrac{n^2 h^2}{8 m L^2}$ |
| Relativity | $\gamma = \dfrac{1}{\sqrt{1 - v^2/c^2}}$, $\; t = \gamma t_0$, $\; l = \dfrac{l_0}{\gamma}$, $\; W = \gamma m c^2$, $\; W^2 = (p c)^2 + (m c^2)^2$ |
| Radioactivity | $N = N_0 e^{-\lambda t} = N_0\, 2^{-t/t_{1/2}}$, $\; t_{1/2} = \dfrac{\ln 2}{\lambda}$, $\; A = \lambda N$ |
| Binding energy | $W_v = (Z m_p + N m_n - m_j)\,c^2$ |

:::simboli
W | energy (of a photon; in the Schrödinger equation the energy eigenvalue; in relativity the total energy) | W = h\nu | J |
h | Planck constant | | J\,s |
\hbar | reduced Planck constant | \hbar = \dfrac{h}{2\pi} | J\,s |
\nu | frequency | | Hz |
c | speed of light in a vacuum | | m/s |
\lambda | wavelength (for radioactivity: decay constant) | \lambda = \dfrac{h}{p} | m | the decay constant has the unit $\mathrm{s^{-1}}$; $\Delta\lambda$: Compton shift
p | momentum | | kg\,m/s | $\Delta p_x$: uncertainty of the $x$ component
A_i | work function | | J |
W_k | kinetic energy of the electron | | J | $W_{k,\max}$: maximum kinetic energy in the photoelectric effect
x | position | | m | $\Delta x$: uncertainty of the position
m_e | mass of the electron | | kg |
\vartheta | scattering angle of the photon | | ^\circ |
n | principal quantum number (in the well: quantum number of the state) | | – | $n = 1, 2, 3, \dots$; $n_1 < n_2$: quantum numbers of the lower and the upper state
W_n | energy of the $n$-th state | | J | for the hydrogen atom in eV
R_\infty | Rydberg constant | | m^{-1} |
m | mass of the particle (in relativity: rest mass) | | kg |
\psi | wave function | | m^{-1/2} | in one dimension
V | potential energy | | J |
L | width of the potential well | | m |
\gamma | Lorentz factor | \gamma = \dfrac{1}{\sqrt{1 - v^2/c^2}} | – |
v | speed of the body relative to the observer | | m/s |
t | time (in relativity: time measured by an observer relative to whom the clock is moving) | | s | $t_0$: proper time
l | length measured in the frame in which the body is moving | | m | $l_0$: proper length
N | number of undecayed nuclei (for binding energy: number of neutrons) | | – | $N_0$: initial number of nuclei
e | Euler's number | | – |
t_{1/2} | half-life | t_{1/2} = \dfrac{\ln 2}{\lambda} | s |
A | activity | A = \lambda N | Bq |
W_v | binding energy of the nucleus | | J |
Z | atomic number (number of protons) | | – |
m_p, m_n | mass of the proton, mass of the neutron | | kg |
m_j | mass of the nucleus | | kg |
:::

## Constants

| | |
|---|---|
| Speed of light | $c = 2.998 \cdot 10^{8}\,\mathrm{m/s}$ |
| Gravitational constant | $G = 6.674 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$ |
| Elementary charge | $e_0 = 1.602 \cdot 10^{-19}\,\mathrm{A\,s}$ |
| Masses of the electron and proton | $m_e = 9.109 \cdot 10^{-31}\,\mathrm{kg}$, $\; m_p = 1.673 \cdot 10^{-27}\,\mathrm{kg}$ |
| Planck constant | $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$, $\; \hbar = 1.055 \cdot 10^{-34}\,\mathrm{J\,s}$ |
| Permittivity, permeability of free space | $\varepsilon_0 = 8.854 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$, $\; \mu_0 = 1.257 \cdot 10^{-6}\,\mathrm{V\,s/(A\,m)}$ |
| Boltzmann constant, gas constant | $k_B = 1.381 \cdot 10^{-23}\,\mathrm{J/K}$, $\; R = 8.314\,\mathrm{J/(mol\,K)}$, $\; N_A = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$ |
| Stefan constant | $\sigma = 5.670 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$ |
| Rydberg constant | $R_\infty = 1.097 \cdot 10^{7}\,\mathrm{m^{-1}}$ |
| Atomic mass unit | $u = 1.661 \cdot 10^{-27}\,\mathrm{kg} = 931.5\,\mathrm{MeV}/c^2$ |

:::simboli
c | speed of light in a vacuum | | m/s |
G | gravitational constant | | N\,m^2/kg^2 |
e_0 | elementary charge | | A\,s |
m_e, m_p | mass of the electron, mass of the proton | | kg |
h | Planck constant | | J\,s |
\hbar | reduced Planck constant | \hbar = \dfrac{h}{2\pi} | J\,s |
\varepsilon_0 | permittivity of free space | | A\,s/(V\,m) |
\mu_0 | permeability of free space | | V\,s/(A\,m) |
k_B | Boltzmann constant | | J/K |
R | universal gas constant | R = N_A k_B | J/(mol\,K) |
N_A | Avogadro constant | | mol^{-1} |
\sigma | Stefan constant | | W/(m^2\,K^4) |
R_\infty | Rydberg constant | | m^{-1} |
u | atomic mass unit | | kg | $\tfrac{1}{12}$ of the mass of a $^{12}\mathrm{C}$ atom
:::
