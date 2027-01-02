---
izvirnik: 07de648dcc0c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1856 Wilhelm Weber and Rudolf Kohlrausch reported on an experiment in which they discharged a capacitor through a coil next to a magnetic needle. They determined the charge twice: from the electric force and from the deflection of the needle. The ratio of the two measurements gives a number with the unit of speed, approximately $3.11 \cdot 10^8\,\mathrm{m/s}$. The speed of light, which Fizeau had measured with a toothed wheel in 1849, was approximately $3.1 \cdot 10^8\,\mathrm{m/s}$.

How can a capacitor and a magnetic needle tell us how fast light travels? There was neither a beam nor a mirror in their experiment.

The answer was found by Maxwell when he extended Ampère's law with a single term. Without it the law is not consistent with the conservation of charge; with it the equations predict waves. With these waves we now measure the thickness of glaciers and, from satellites, the height of the sea and the moisture in the air.

## Razlaga

### The same loop, two answers

A wire carrying a current $I$ charges a parallel-plate capacitor. Around the wire we imagine a circular loop and calculate $\oint\vec B\cdot\mathrm d\vec l$. Over the loop we can stretch a flat disc pierced by the wire, or else a bag that passes between the plates.

:::risba skica
opis: Cross-section of a capacitor with vertical plates. From the left a current flows along a wire to the left plate, and from the right plate it flows away. Around the left wire there is a loop, drawn as a narrow ellipse. Surface 1 is a disc in the loop, pierced by the wire. Surface 2 is a bag with the same boundary, which encloses the left plate and passes through the gap where no current flows, while arrows show the electric field from the left plate towards the right.
območje: -3,3; -1,9 .. 3,3; 2,1
enota: 46
črta: -3,2; 0 -> -0,6; 0 | modra debelo
črta: 0,6; 0 -> 3,2; 0 | modra debelo
puščica: -3,1; 0,25 -> -2,5; 0,25 | I | nad | modra
puščica: 1,6; 0,25 -> 2,2; 0,25 | I | nad | modra
črta: -0,6; -1,1 -> -0,6; 1,1 | debelo
črta: 0,6; -1,1 -> 0,6; 1,1 | debelo
puščica: -0,55; 0,7 -> 0,5; 0,7 |  | nad | zelena
puščica: -0,55; 0 -> 0,5; 0 |  | nad | zelena
puščica: -0,55; -0,7 -> 0,5; -0,7 |  | nad | zelena
napis: 0,3; 0,33 | E | sredina | zelena
črta: -1,9; 0,8 -> -1,83; 0,69 -> -1,77; 0,4 -> -1,75; 0 -> -1,77; -0,4 -> -1,83; -0,69 -> -1,9; -0,8 -> -1,97; -0,69 -> -2,03; -0,4 -> -2,05; 0 -> -2,03; 0,4 -> -1,97; 0,69 -> -1,9; 0,8 | oranžna debelo
črta: -1,9; 0,8 -> -1,5; 1,1 -> -0,9; 1,35 -> -0,4; 1,35 -> -0,1; 1,1 -> 0; 0,6 -> 0; -0,6 -> -0,1; -1,1 -> -0,4; -1,35 -> -0,9; -1,35 -> -1,5; -1,1 -> -1,9; -0,8 | oranžna črtkano
napis: -2,2; 1,25 | surface 1 | sredina
napis: -0,4; 1,65 | surface 2 | sredina
podnapis: Both surfaces have the same boundary
:::

Through the first surface flows a current $I$, through the second nothing flows. The law $\oint\vec B\cdot\mathrm d\vec l = \mu_0I$ therefore gives two different answers for the same loop.

We look for the error with the divergence. From $\nabla\times\vec B = \mu_0\vec j$ it follows that $\nabla\cdot\vec j = 0$. But charge is conserved, which is expressed by the **continuity equation**

$$\nabla\cdot\vec j = -\frac{\partial\varrho}{\partial t}$$

where $\varrho$ is the charge density. So Ampère's law can hold only if the charge density does not change with time. On the plates of the capacitor it does.

**Deriving the correction.** We substitute Gauss's law $\varrho = \varepsilon_0\nabla\cdot\vec E$ into the continuity equation:

$$\nabla\cdot\left(\vec j + \varepsilon_0\frac{\partial\vec E}{\partial t}\right) = 0$$

The expression in brackets has no divergence even when charge accumulates. We put it in place of $\vec j$.

**Definition.** $\vec j_D = \varepsilon_0\dfrac{\partial\vec E}{\partial t}$ is the **displacement current density** in empty space.

This current is not a motion of charge, but it has the same magnetic effect. Between plates of area $S$ we have $E = Q/(\varepsilon_0S)$, so, neglecting the edge, the displacement current is $\varepsilon_0S\,\dot E = \dot Q = I$. The two surfaces agree again. Conservation of charge alone does not determine the correction uniquely; that this is precisely the right one is confirmed by experiments, first of all by the existence of waves.

You can also move the surface continuously from the wire into the gap. In the sketch below the loop is narrower than the plates, so the surface captures only part of the electric field, and its wall cuts through the left plate. First predict how much displacement current passes through it in the gap. Then drag the bottom of the surface back and forth and change the radius of the loop. What stays the same all the time, and why must it be so?

:::skica ploskev-v-rezo/tok
opis: Interactive sketch. A constant current of 1.00 mA flows along a wire and charges a capacitor with circular plates of radius 30 mm. The loop around the left wire is at rest, while the student moves the bottom of the surface stretched over it and changes the radius of the loop from 10 to 40 mm, initially 15 mm. The graph shows the conduction and displacement currents through the surface as a function of the position of the bottom. At the wire all the current is conduction current; in the gap, for a radius of 15 mm, there is 0.25 mA of displacement current and 0.75 mA of conduction current through the wall, and for 30 mm or more it is all displacement current. The sum is 1.00 mA everywhere.
:::

### Four equations

**Maxwell's equations** in differential form are

$$\nabla\cdot\vec E = \frac{\varrho}{\varepsilon_0}$$

$$\nabla\cdot\vec B = 0$$

$$\nabla\times\vec E = -\frac{\partial\vec B}{\partial t}$$

$$\nabla\times\vec B = \mu_0\vec j + \mu_0\varepsilon_0\frac{\partial\vec E}{\partial t}$$

With Gauss's theorem (the first two) and Stokes' theorem (the other two) we obtain the integral form for surfaces and loops at rest:

$$\oint\vec E\cdot\mathrm d\vec a = \frac{Q}{\varepsilon_0}$$

$$\oint\vec B\cdot\mathrm d\vec a = 0$$

$$\oint\vec E\cdot\mathrm d\vec l = -\frac{\mathrm d}{\mathrm dt}\int\vec B\cdot\mathrm d\vec a$$

$$\oint\vec B\cdot\mathrm d\vec l = \mu_0I + \mu_0\varepsilon_0\frac{\mathrm d}{\mathrm dt}\int\vec E\cdot\mathrm d\vec a$$

$Q$ is the charge in the closed surface, $I$ the current through the surface stretched over the loop, and $\mathrm d\vec a$ the surface element (we need the letter $\vec A$ for the potential).

| Equation | What it says |
|---|---|
| Gauss for $\vec E$ | field lines originate from charge |
| Gauss for $\vec B$ | there are no magnetic charges |
| Faraday | a changing $\vec B$ makes $\vec E$ swirl |
| Ampère–Maxwell | a current and a changing $\vec E$ make $\vec B$ swirl |

**Theorem.** If charge is conserved and the two divergence equations hold at the initial time, the two curl equations preserve them for all time.

**Proof.** The divergence of Faraday's law gives $\frac{\partial}{\partial t}(\nabla\cdot\vec B) = 0$. The divergence of the fourth equation together with the continuity equation gives $\frac{\partial}{\partial t}(\varepsilon_0\nabla\cdot\vec E - \varrho) = 0$. $\blacksquare$

The converse also holds: the continuity equation follows from the first and fourth equations. Conservation of charge is built into the theory.

:::premisli
A conducting ball with a charge stands alone in a poorly conducting liquid and discharges uniformly in all directions. The current flows radially outwards. What magnetic field does it create?
---
None. Because of the spherical symmetry $\vec B$ would have to be radial, but a radial field would have a flux through a sphere, which is forbidden by $\nabla\cdot\vec B = 0$. The Ampère–Maxwell law is also satisfied. The ball is losing charge, so the field $\vec E$ around it weakens with time. In a liquid with conductivity $\sigma$ and permittivity $\varepsilon$ the displacement current $\varepsilon\,\partial\vec E/\partial t$ is therefore exactly opposite to the conduction current $\sigma\vec E$.
:::

### The equations in matter

Matter contributes bound charge and bound current. Besides $\nabla\times\vec M$ from the magnetisation, a current also flows when the electric polarisation $\vec P$ changes:

$$\varrho = \varrho_{\mathrm{free}} - \nabla\cdot\vec P$$

$$\vec j = \vec j_{\mathrm{free}} + \nabla\times\vec M + \frac{\partial\vec P}{\partial t}$$

We introduce $\vec D = \varepsilon_0\vec E + \vec P$ and $\vec H = \vec B/\mu_0 - \vec M$. The two equations without sources stay the same, and the other two contain only the free sources:

$$\nabla\cdot\vec D = \varrho_{\mathrm{free}}$$

$$\nabla\times\vec H = \vec j_{\mathrm{free}} + \frac{\partial\vec D}{\partial t}$$

The properties of the substance are still missing. In a linear isotropic substance with no delay in its response $\vec D = \varepsilon\vec E$, $\vec B = \mu\vec H$ and $\vec j_{\mathrm{free}} = \sigma\vec E$. Here $\varepsilon = \varepsilon_r\varepsilon_0$, $\mu = \mu_r\mu_0$, and $\sigma$ is the **electrical conductivity**.

### Boundary conditions

We apply the integral equations to a small box and a loop that extend across the boundary, and shrink their thickness to zero. The fluxes of $\vec B$ and $\vec D$ through such a loop vanish, because the fields are bounded. The normal $\hat n$ points from substance 1 into substance 2:

$$\hat n\cdot(\vec D_2 - \vec D_1) = \sigma_q$$

$$\hat n\cdot(\vec B_2 - \vec B_1) = 0$$

$$\hat n\times(\vec E_2 - \vec E_1) = 0$$

$$\hat n\times(\vec H_2 - \vec H_1) = \vec K$$

$\sigma_q$ is the surface density of free charge, $\vec K$ the density of the free surface current. In an ideal conductor there are no time-varying fields. Therefore right next to it $\vec E$ is perpendicular to the surface, and the time-varying $\vec B$ is parallel to it.

### The wave equation

In a homogeneous non-conducting substance without free sources we apply the curl to Faraday's law:

$$\nabla\times(\nabla\times\vec E) = -\mu\frac{\partial}{\partial t}(\nabla\times\vec H) = -\mu\varepsilon\frac{\partial^2\vec E}{\partial t^2}$$

The left-hand side is $\nabla(\nabla\cdot\vec E) - \nabla^2\vec E = -\nabla^2\vec E$. We obtain the wave equation, and the same holds for $\vec B$:

$$\nabla^2\vec E = \mu\varepsilon\frac{\partial^2\vec E}{\partial t^2}$$

The speed of the waves is $v = \dfrac{1}{\sqrt{\mu\varepsilon}}$, in empty space

$$c = \frac{1}{\sqrt{\mu_0\varepsilon_0}} = 2.99792 \cdot 10^8\,\mathrm{m/s}$$

This is the solution to the puzzle from the introduction. We measure $\varepsilon_0$ through the force between charges, $\mu_0$ through the force between currents, and the speed of light is a combination of the two. (Today $c$ is exact by definition, so it fixes the relation between the constants.) Without the displacement current the right-hand side would be zero and there would be no waves.

### Plane wave and polarisation

The solution $\vec E = \vec E_0\cos(\vec k\cdot\vec r - \omega t)$ requires $\omega = vk$. The divergence equations tell us that $\vec E$ and $\vec B$ are perpendicular to $\vec k$. Faraday's law gives

$$\vec B = \frac{1}{\omega}\vec k\times\vec E$$

The ratio $E/H = Z = \sqrt{\mu/\varepsilon}$ is the **wave impedance**, in empty space $Z_0 = 376.73\,\Omega$.

There are two independent directions perpendicular to $\vec k$. The general wave in the $z$ direction therefore has components with different phases:

$$E_x = E_1\cos(kz - \omega t)$$

$$E_y = E_2\cos(kz - \omega t + \phi)$$

The tip of the vector $\vec E$ at a given place traces out an ellipse. For $\phi = 0$ or $180^\circ$ this is a line segment (**linear polarisation**), for $E_1 = E_2$ and $\phi = \pm90^\circ$ a circle (**circular polarisation**).

:::risba graf
opis: The curve traced out, for equal amplitudes, by the tip of the electric field as the wave travels towards the observer. In the app a slider changes the phase difference φ; the selected value is {f} degrees. At 0 the curve is a line segment along the rising diagonal, at 90 a circle, at 180 a line segment along the falling diagonal, and in between there are ellipses.
x: -1,5 .. 1,5 | 0,5 | E_x/E_1
y: -1,5 .. 1,5 | 0,5 | E_y/E_1
enako: da
drsnik: f | 0 .. 180 | 10 | 60 | phase difference φ in degrees
črta: cos(0*pi/180); cos((0 - f)*pi/180) -> cos(10*pi/180); cos((10 - f)*pi/180) -> cos(20*pi/180); cos((20 - f)*pi/180) -> cos(30*pi/180); cos((30 - f)*pi/180) -> cos(40*pi/180); cos((40 - f)*pi/180) -> cos(50*pi/180); cos((50 - f)*pi/180) -> cos(60*pi/180); cos((60 - f)*pi/180) -> cos(70*pi/180); cos((70 - f)*pi/180) -> cos(80*pi/180); cos((80 - f)*pi/180) -> cos(90*pi/180); cos((90 - f)*pi/180) -> cos(100*pi/180); cos((100 - f)*pi/180) -> cos(110*pi/180); cos((110 - f)*pi/180) -> cos(120*pi/180); cos((120 - f)*pi/180) -> cos(130*pi/180); cos((130 - f)*pi/180) -> cos(140*pi/180); cos((140 - f)*pi/180) -> cos(150*pi/180); cos((150 - f)*pi/180) -> cos(160*pi/180); cos((160 - f)*pi/180) -> cos(170*pi/180); cos((170 - f)*pi/180) -> cos(180*pi/180); cos((180 - f)*pi/180) -> cos(190*pi/180); cos((190 - f)*pi/180) -> cos(200*pi/180); cos((200 - f)*pi/180) -> cos(210*pi/180); cos((210 - f)*pi/180) -> cos(220*pi/180); cos((220 - f)*pi/180) -> cos(230*pi/180); cos((230 - f)*pi/180) -> cos(240*pi/180); cos((240 - f)*pi/180) -> cos(250*pi/180); cos((250 - f)*pi/180) -> cos(260*pi/180); cos((260 - f)*pi/180) -> cos(270*pi/180); cos((270 - f)*pi/180) -> cos(280*pi/180); cos((280 - f)*pi/180) -> cos(290*pi/180); cos((290 - f)*pi/180) -> cos(300*pi/180); cos((300 - f)*pi/180) -> cos(310*pi/180); cos((310 - f)*pi/180) -> cos(320*pi/180); cos((320 - f)*pi/180) -> cos(330*pi/180); cos((330 - f)*pi/180) -> cos(340*pi/180); cos((340 - f)*pi/180) -> cos(350*pi/180); cos((350 - f)*pi/180) -> cos(360*pi/180); cos((360 - f)*pi/180) | modra debelo
puščica: 0; 0 -> 1; cos(f*pi/180) |  | desno | oranžna
podnapis: Tip of the field for a phase difference of {f}° · the arrow shows the field at time 0
:::

For $0 < \phi < 180^\circ$ the vector in the drawing rotates anticlockwise when we watch the wave coming towards us. The thumb of the right hand points in the direction of propagation, the fingers in the direction of rotation. In telecommunications such a circular wave is called right-handed; in optics the opposite usage is common, so check the convention.

### Energy: Poynting's theorem

**Theorem.** In a linear substance at rest with $\varepsilon$ and $\mu$ constant in time, which responds without delay, let $w = \frac{1}{2}\vec E\cdot\vec D + \frac{1}{2}\vec H\cdot\vec B$ and $\vec S = \vec E\times\vec H$. Then

$$\frac{\partial w}{\partial t} + \nabla\cdot\vec S = -\vec j_{\mathrm{free}}\cdot\vec E$$

**Proof.** For any fields we have $\nabla\cdot(\vec E\times\vec H) = \vec H\cdot(\nabla\times\vec E) - \vec E\cdot(\nabla\times\vec H)$. We substitute the curl equations: the right-hand side is $-\vec H\cdot\frac{\partial\vec B}{\partial t} - \vec E\cdot\frac{\partial\vec D}{\partial t} - \vec j_{\mathrm{free}}\cdot\vec E$. Because of linearity the first two terms together are $-\frac{\partial w}{\partial t}$. $\blacksquare$

The **Poynting vector** $\vec S$ is the energy flux density; in empty space $\vec S = \frac{1}{\mu_0}\vec E\times\vec B$. The integral of the theorem over a volume says: the power flowing in through the surface equals the rate of increase of the field energy plus the power that the field delivers to the free charges. In a resistor the latter is the Joule power $\sigma E^2$ per unit volume.

Let us return to the capacitor that is being charged. Before you switch on the current, use the rule for $\vec E\times\vec H$ to predict where the energy comes from into the space between the plates. Then reverse the current and predict once more.

:::skica ploskev-v-rezo/energija
opis: Interactive sketch. A capacitor with circular plates of radius 30 mm at a separation of 5.0 mm is charged by a current of 1.00 mA to 1 kV in 5 microseconds. The student predicts the direction of the energy flow and switches on the current. The Poynting vector points from the side towards the axis, the power through the lateral surface increases uniformly from 0 to 1 W, and the field energy to 2.50 microjoules. When the student reverses the current, the magnetic field and the Poynting vector are reversed, and the energy flows out through the lateral surface.
:::

### In a conductor: skin depth

In a substance with conductivity $\sigma$ the fourth equation also contains $\sigma\vec E$. For the wave $\mathrm e^{\mathrm i(kz - \omega t)}$ we obtain

$$k^2 = \mu\varepsilon\omega^2 + \mathrm i\mu\sigma\omega$$

The two terms are in the ratio of the displacement current to the conduction current. In a **good conductor** $\sigma \gg \omega\varepsilon$, so we neglect the first term. Since $\sqrt{\mathrm i} = (1 + \mathrm i)/\sqrt2$, it follows that $k = (1 + \mathrm i)/\delta$, where

$$\delta = \sqrt{\frac{2}{\mu\sigma\omega}}$$

The wave contains the factor $\mathrm e^{-z/\delta}$. The **skin depth** $\delta$ is therefore the distance over which the amplitude falls to $1/\mathrm e$ of its value. $\vec E$ leads $\vec H$ by $45^\circ$, and the ratio of the amplitudes is $\sqrt2R_s$ with the **surface resistance** $R_s = 1/(\sigma\delta)$.

| Substance | Frequency | $\delta$ |
|---|---|---|
| copper | $50\,\mathrm{Hz}$ | $9.2\,\mathrm{mm}$ |
| copper | $10\,\mathrm{GHz}$ | $0.65\,\mathrm{\mu m}$ |
| seawater | $100\,\mathrm{Hz}$ | $24\,\mathrm m$ |
| seawater | $1\,\mathrm{MHz}$ | $0.24\,\mathrm m$ |

The values hold for $\sigma^{-1} = 1.678 \cdot 10^{-8}\,\mathrm{\Omega\,m}$ (copper, $20\,^\circ\mathrm C$) and $\sigma = 4.29\,\mathrm{S/m}$ (practical salinity $35$, $15\,^\circ\mathrm C$).

:::premisli
Why is a radio signal with a frequency of a few megahertz lost within a few decimetres in salt water, while in cold glacier ice radar of the same frequency reaches deep, although both substances consist mostly of the same molecules?
---
What decides is the conductivity. In seawater the ions move freely, the field drives them and the energy of the wave turns into Joule heat. In ice the molecules and ions are bound in a lattice and the conductivity is several orders of magnitude smaller, so $\sigma \ll \omega\varepsilon$. There the good-conductor formula for $\delta$ does not hold at all; the wave travels more slowly than in air, but weakens only slowly.
:::

### The potentials and gauge

From $\nabla\cdot\vec B = 0$ it follows that $\vec B = \nabla\times\vec A$. Faraday's law becomes $\nabla\times\left(\vec E + \frac{\partial\vec A}{\partial t}\right) = 0$, so

$$\vec E = -\nabla\varphi - \frac{\partial\vec A}{\partial t}$$

The fields do not change under a gauge transformation with an arbitrary smooth $\chi(\vec r, t)$:

$$\vec A' = \vec A + \nabla\chi$$

$$\varphi' = \varphi - \frac{\partial\chi}{\partial t}$$

In the **Lorenz gauge** $\nabla\cdot\vec A + \dfrac{1}{c^2}\dfrac{\partial\varphi}{\partial t} = 0$ the equations in empty space with sources decouple into two wave equations with sources:

$$\nabla^2\varphi - \frac{1}{c^2}\frac{\partial^2\varphi}{\partial t^2} = -\frac{\varrho}{\varepsilon_0}$$

$$\nabla^2\vec A - \frac{1}{c^2}\frac{\partial^2\vec A}{\partial t^2} = -\mu_0\vec j$$

In the **Coulomb gauge** $\nabla\cdot\vec A = 0$ the potential $\varphi$ solves Poisson's equation as in electrostatics, while the equation for $\vec A$ has an additional term.

### When we may forget about waves

Let a device have size $\ell$ and operate at angular frequency $\omega$. If $\ell \ll c/\omega$, the field crosses the device before the sources change noticeably. This is the **quasi-static approximation**. What we neglect depends on the device:

- **current-type** (coils, transformers): we neglect the displacement current and keep the induction;
- **capacitive** (capacitors, sensors): we keep the displacement current and neglect $\partial\vec B/\partial t$ in Faraday's law.

The corrections are of order $(\omega\ell/c)^2$, as Task 2 shows. In matter we take the speed in the substance instead of $c$, and in a conductor $\ell$ must also be small compared with $\delta$ if the field is to be uniform over the cross-section.

## Rešeni primeri

We use $\varepsilon_0 = 8.8542 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$, $\mu_0 = 1.25664 \cdot 10^{-6}\,\mathrm{V\,s/(A\,m)}$ and $c = 2.99792 \cdot 10^8\,\mathrm{m/s}$.

### Example 1 (easier): a plate under a thundercloud

A horizontal metal plate of area $0.25\,\mathrm{m^2}$ lies level with the ground and is earthed through an ammeter. During a lightning flash the vertical electric field above it changes uniformly by $6.0\,\mathrm{kV/m}$ in $0.30\,\mathrm{ms}$ (made-up values). What are the displacement current density just above the plate and the current through the meter? How much charge flows? Neglect the conductivity of the air.

**Podatki:** $S = 0.25\,\mathrm{m^2}$, $\Delta E = 6.0\,\mathrm{kV/m}$, $\Delta t = 0.30\,\mathrm{ms}$
**Iščemo:** $j_D$, $I$, $\Delta Q$

:::formula
$j_D = \varepsilon_0\,\dfrac{\Delta E}{\Delta t}$, $\quad I = j_DS$, $\quad \Delta Q = I\,\Delta t$
:::

**Rešitev:**

1. Rate of change: $6000/(0.30 \cdot 10^{-3}) = 2.0 \cdot 10^7$ (in $\mathrm{V/(m\,s)}$).
2. Displacement current density: $8.8542 \cdot 10^{-12} \cdot 2.0 \cdot 10^7 \approx 1.77 \cdot 10^{-4}$ (in $\mathrm{A/m^2}$).
3. In the air only a displacement current flows, in the metal only a conduction current. The sum of the two has no sources, so the current in the lead is $I = 1.77 \cdot 10^{-4} \cdot 0.25 \approx 4.4 \cdot 10^{-5}$ (in $\mathrm A$).
4. The charge is $\Delta Q = 4.43 \cdot 10^{-5} \cdot 3.0 \cdot 10^{-4} \approx 1.3 \cdot 10^{-8}$ (in $\mathrm{A\,s}$). The boundary condition gives the same: $\sigma_q = \varepsilon_0E$ on the surface of a conductor.
5. Answer: $j_D \approx 0.18\,\mathrm{mA/m^2}$, the meter shows $44\,\mathrm{\mu A}$, and $13\,\mathrm{nAs}$ flows. Such flat-plate antennas really are used to detect changes of the field during lightning strikes, although no charge from the cloud touches the plate.

### Example 2: the signal of a navigation satellite

A satellite transmits a circularly polarised wave at $1575.42\,\mathrm{MHz}$. At the ground let the average energy flux density be $1.0 \cdot 10^{-13}\,\mathrm{W/m^2}$ (rounded, made-up value). (a) Calculate the wavelength and the amplitude of the components of the electric field. (b) Write down the field of a right-handed wave in the $z$ direction. (c) What fraction of the power is received by an antenna sensitive to only one linear polarisation?

**Podatki:** $\nu = 1575.42\,\mathrm{MHz}$, $\langle S\rangle = 1.0 \cdot 10^{-13}\,\mathrm{W/m^2}$, $Z_0 = 376.73\,\Omega$
**Iščemo:** $\lambda$, $E_0$, $\vec E(z, t)$, fraction of the power

:::formula
$\lambda = \dfrac{c}{\nu}$, $\quad \langle S\rangle = \dfrac{E_1^2 + E_2^2}{2Z_0}$
:::

**Rešitev:**

1. (a) Wavelength: $\lambda = 2.99792 \cdot 10^8/(1575.42 \cdot 10^6) \approx 0.1903$ (in metres).
2. The instantaneous value is $S = E^2/Z_0$. The components are perpendicular, so their squares add, and each contributes on average half of the square of its amplitude.
3. For circular polarisation $E_1 = E_2 = E_0$, so $\langle S\rangle = E_0^2/Z_0$ and $E_0 = \sqrt{1.0 \cdot 10^{-13} \cdot 376.73} \approx 6.14 \cdot 10^{-6}$ (in $\mathrm{V/m}$).
4. (b) At $z = 0$ let the vector rotate from the $x$ axis towards the $y$ axis: $E_x = E_0\cos\omega t$, $E_y = E_0\sin\omega t$. This is given by the phase difference $\phi = 90^\circ$:
   $$E_x = E_0\cos(kz - \omega t)$$
   $$E_y = -E_0\sin(kz - \omega t)$$
5. (c) Each linear component carries half of the power, regardless of how the antenna is turned.
6. Answer: $\lambda \approx 19.0\,\mathrm{cm}$, $E_0 \approx 6.1\,\mathrm{\mu V/m}$; a linear antenna receives half. Circular polarisation ensures that reception does not depend on how the device is turned about the direction of the beam. On reflection from a water surface the direction of rotation relative to the direction of propagation can be reversed; this is used by instruments that determine the height of the water from the reflected signal.

### Example 3 (exam level): where the energy goes in a moisture sensor

A capacitive soil moisture sensor has parallel circular plates of radius $R = 30\,\mathrm{mm}$ at a separation of $d = 5.0\,\mathrm{mm}$. Between them is wet soil with $\varepsilon_r = 20$ and $\sigma = 0.020\,\mathrm{S/m}$. The voltage is $u = U_0\cos\omega t$, $U_0 = 2.0\,\mathrm V$, the frequency $10\,\mathrm{MHz}$. The data on the sensor and the soil are made up. Neglect edge effects. (a) Find the amplitudes of the conduction and displacement currents and the magnetic field strength at the edge. (b) Write down the energy balance. (c) Check whether we may neglect the magnetic energy.

**Podatki:** $R = 30\,\mathrm{mm}$, $d = 5.0\,\mathrm{mm}$, $\varepsilon_r = 20$, $\sigma = 0.020\,\mathrm{S/m}$, $U_0 = 2.0\,\mathrm V$, $\nu = 10\,\mathrm{MHz}$
**Iščemo:** the current amplitudes, $H(R)$, the power through the lateral surface, the ratio of the energies

:::formula
$H(s) = \dfrac{s}{2}\left(\sigma E + \varepsilon\dfrac{\partial E}{\partial t}\right)$, $\quad P = \oint\vec S\cdot\mathrm d\vec a$
:::

**Rešitev:**

1. (a) The field is $E = u/d$ with amplitude $E_0 = 2.0/0.0050 = 400$ (in $\mathrm{V/m}$), the area $\pi R^2 \approx 2.827 \cdot 10^{-3}\,\mathrm{m^2}$.
2. The conduction current has density $0.020 \cdot 400 = 8.0$ (in $\mathrm{A/m^2}$) and amplitude $22.6\,\mathrm{mA}$.
3. For the displacement current $\omega\varepsilon = 2\pi \cdot 10^7 \cdot 20 \cdot 8.8542 \cdot 10^{-12} \approx 0.01113$ (in $\mathrm{S/m}$). The density is $4.45\,\mathrm{A/m^2}$, the amplitude $12.6\,\mathrm{mA}$. The displacement current leads the conduction current by a quarter of a period.
4. The amplitude of the total current is $\sqrt{22.6^2 + 12.6^2} \approx 25.9$ (in $\mathrm{mA}$). The integral equation for a circle of radius $R$ gives $H(R) = 0.0259/(2\pi \cdot 0.030) \approx 0.137$ (in $\mathrm{A/m}$).
5. (b) $\vec E$ points along the axis, $\vec H$ circles the axis, so $\vec S$ is **radial**. The energy does not flow in through the plates but through the lateral surface. The inward flow through the lateral surface is $E\,H(R)\cdot2\pi Rd$.
6. We substitute $H(R)$: the power is $\pi R^2d\left(\sigma E^2 + \varepsilon E\dfrac{\partial E}{\partial t}\right)$. The first term is the Joule power in the volume $\pi R^2d$, the second is $\dfrac{\mathrm d}{\mathrm dt}\left(\frac{1}{2}\varepsilon E^2\cdot\pi R^2d\right)$. This is Poynting's theorem without the magnetic energy.
7. On average over a period the second term vanishes. The power entering is $\frac{1}{2} \cdot 2.0 \cdot 22.62 \approx 22.6$ (in $\mathrm{mW}$), and all of it is turned into heat.
8. (c) The largest electric energy is $\frac{1}{2}\varepsilon E_0^2\pi R^2d \approx 2.00 \cdot 10^{-10}\,\mathrm J$. Between the plates $H = I_0s/(2\pi R^2)$; the integral of the density $\frac{1}{2}\mu_0H^2$ over the volume gives the largest magnetic energy $\dfrac{\mu_0I_0^2d}{16\pi} \approx 8.4 \cdot 10^{-14}\,\mathrm J$, where $I_0 = 25.9\,\mathrm{mA}$.
9. Answer: on average $22.6\,\mathrm{mW}$ flows in through the lateral surface, which equals the Joule power. The magnetic energy is approximately $4 \cdot 10^{-4}$ of the electric energy, so the quasi-static calculation is sufficient. Moisture mainly affects the displacement current, salinity the conduction current.

### Example 4: your turn – a link under the sea

A sensor on the seabed, $100\,\mathrm m$ below the surface, is to receive a radio signal. The amplitude at the sensor must be at least one hundredth of the value just below the surface. What is the highest permitted frequency? Take $\sigma = 4.29\,\mathrm{S/m}$, $\varepsilon_r = 74$, $\mu = \mu_0$, and check whether water is a good conductor at this frequency.

**Podatki:** depth $h = 100\,\mathrm m$, permitted ratio of amplitudes $1/100$, $\sigma = 4.29\,\mathrm{S/m}$, $\varepsilon_r = 74$
**Iščemo:** the highest frequency $\nu$, the ratio $\omega\varepsilon/\sigma$

:::formula
$\dfrac{E(h)}{E(0)} = \mathrm e^{-h/\delta}$, $\quad \nu = \dfrac{1}{\pi\mu_0\sigma\delta^2}$
:::

**Rešitev:**

1. From $\mathrm e^{-h/\delta} = 1/100$ it follows that $\delta = h/\ln 100 = 100/4.605 \approx 21.7$ (in metres).
2. The second formula is $\delta = \sqrt{2/(\mu_0\sigma\omega)}$, solved for $\nu = \omega/(2\pi)$. It holds only if $\omega\varepsilon \ll \sigma$.
3. Continue on your own: calculate the frequency, then check the condition.

:::premisli
A radio wave travels through $100\,\mathrm m$ of seawater ($\sigma = 4.29\,\mathrm{S/m}$, $\varepsilon_r = 74$, $\mu = \mu_0$). At the end of the path its amplitude must be at least one hundredth of the initial one. What is the highest permitted frequency, and is the water a good conductor at it?
---
The skin depth must be at least $21.71\,\mathrm m$. From $\nu = \dfrac{1}{\pi\mu_0\sigma\delta^2}$ it follows that $\nu \approx 125\,\mathrm{Hz}$. The ratio $\omega\varepsilon/\sigma$ is approximately $1.2 \cdot 10^{-7}$; the approximation is excellent. At such a low frequency we can transmit only very little data per second, so for a faster link under water sound or a cable is used.
:::

## Pogoste napake

- **“The displacement current consists of electrons that jump across the gap.”** In empty space nothing moves. $\varepsilon_0\,\partial\vec E/\partial t$ is a change of the field that has the same magnetic effect as a current. It causes no Joule heat in empty space.
- **“Between the plates $B$ is zero, because there is no current there.”** At the edge of circular plates $B$ is the same as at the same distance from a long lead wire, since the displacement current between the plates equals $I$.
- **“$\oint\vec E\cdot\mathrm d\vec l = 0$, because $\vec E$ has a potential.”** This holds in statics. When $\vec B$ is changing, $\vec E = -\nabla\varphi - \partial\vec A/\partial t$ and the voltage between two points depends on the path.
- **“A wave penetrates into a substance exactly to the depth $\delta$.”** At the depth $\delta$ the amplitude is still $37\,\%$ of that at the surface, and the energy flux density $\mathrm e^{-2} \approx 13.5\,\%$.
- **Using the formula for $\delta$ at every frequency.** It holds for $\sigma \gg \omega\varepsilon$. Seawater is a good conductor at $1\,\mathrm{MHz}$, but at a few gigahertz the condition is no longer satisfied.

## Povzetek

- **The displacement current** $\varepsilon_0\,\partial\vec E/\partial t$ reconciles Ampère's law with the conservation of charge.
- **Maxwell's curl equations** in matter:

$$\nabla\times\vec E = -\frac{\partial\vec B}{\partial t}$$

$$\nabla\times\vec H = \vec j_{\mathrm{free}} + \frac{\partial\vec D}{\partial t}$$

- **The divergence equations:** $\nabla\cdot\vec D = \varrho_{\mathrm{free}}$, $\nabla\cdot\vec B = 0$.
- **Boundary:** the tangential $\vec E$ and the normal $\vec B$ are continuous; $\vec D$ and $\vec H$ jump by the surface charge and the surface current.
- **Waves** have the speed $\dfrac{1}{\sqrt{\mu\varepsilon}}$, in empty space $c$.
- **Polarisation** is determined by the amplitudes and the phase difference of the transverse components.
- **Energy** flows with the density $\vec S = \vec E\times\vec H$:

$$\frac{\partial w}{\partial t} + \nabla\cdot\vec S = -\vec j_{\mathrm{free}}\cdot\vec E$$

- **Good conductor:** $\delta = \sqrt{\dfrac{2}{\mu\sigma\omega}}$.
- **The potentials** are not unique; a gauge transformation does not change the fields.

## Za izpit

You must be able to state:

- how the displacement current follows from the conservation of charge;
- all four equations in differential and integral form and in matter, with the meaning of the quantities;
- the derivation of the boundary conditions and of the wave equation;
- what linear and circular polarisation are;
- Poynting's theorem with its proof;
- the derivation of the skin depth and the condition for a good conductor;
- the potentials, the gauge transformation, the Lorenz and Coulomb gauges and the condition for the quasi-static approximation.

### Task 1

A plane wave with a frequency of $10\,\mathrm{GHz}$ and an average energy flux density of $1.0\,\mathrm{kW/m^2}$ falls from empty space at normal incidence on a thick copper plate, $\sigma^{-1} = 1.678 \cdot 10^{-8}\,\mathrm{\Omega\,m}$. (a) From the boundary conditions find the amplitude of $H$ at the surface to a first approximation. (b) Derive the current density in the copper and the Joule power per unit area. (c) Check the result with the Poynting vector and calculate what fraction of the power the plate absorbs.

**Rešitev:**

1. (a) To a first approximation copper is an ideal conductor, so at the surface we must have $E = 0$: the reflected wave has the opposite $\vec E$. The direction of propagation is reversed, so the $\vec H$ of the incident wave and that of the reflected wave have **the same** direction and add up to $2H_0$.
2. Amplitude of the incident wave: from $\langle S\rangle = \frac{1}{2}Z_0H_0^2$ we have $H_0 = \sqrt{2000/376.73} \approx 2.304$ (in $\mathrm{A/m}$). At the surface it is $2H_0 \approx 4.61\,\mathrm{A/m}$; the tangential $H$ is continuous, so this also holds in the copper just below the surface.
3. (b) In the copper $H_y = 2H_0\,\mathrm e^{-z/\delta}\cos\left(\frac{z}{\delta} - \omega t\right)$. We neglect the displacement current and from $\vec j = \nabla\times\vec H$ we obtain $j_x = -\partial H_y/\partial z$. With the amplitude at the surface $j_0 = \dfrac{2\sqrt2H_0}{\delta}$ we have
   $$j_x = j_0\,\mathrm e^{-z/\delta}\cos\left(\frac{z}{\delta} - \omega t - \frac{\pi}{4}\right)$$
4. The average Joule power per unit volume is $\dfrac{1}{2\sigma}\cdot\dfrac{8H_0^2}{\delta^2}\,\mathrm e^{-2z/\delta}$. The integral over depth gives a factor $\delta/2$, so the power per unit area is $\dfrac{2H_0^2}{\sigma\delta} = 2R_sH_0^2$.
5. The product $\pi\mu_0\nu$ is approximately $3.948 \cdot 10^4$ (in base units). Skin depth: $\delta = \sqrt{1.678 \cdot 10^{-8}/(3.948 \cdot 10^4)} \approx 6.52 \cdot 10^{-7}$ (in metres). Surface resistance: $R_s = 1.678 \cdot 10^{-8}/(6.52 \cdot 10^{-7}) \approx 0.0257$ (in $\Omega$).
6. Power: $2 \cdot 0.02574 \cdot 2.304^2 \approx 0.273$ (in $\mathrm{W/m^2}$).
7. (c) At the surface $E_x = j_x/\sigma$ has the amplitude $2\sqrt2H_0R_s$ and leads $H_y$ by $45^\circ$. The average is $\langle S\rangle = \frac{1}{2}\cdot2\sqrt2H_0R_s\cdot2H_0\cos45^\circ = 2R_sH_0^2$, the same as the Joule power.
8. The absorbed fraction is $\dfrac{2R_sH_0^2}{\frac{1}{2}Z_0H_0^2} = \dfrac{4R_s}{Z_0} \approx 2.7 \cdot 10^{-4}$.
9. Answer: at the surface $4.61\,\mathrm{A/m}$, the plate absorbs $0.27\,\mathrm{W/m^2}$, which is $0.027\,\%$. Practically all the heat is produced within a few micrometres. Since $R_s \ll Z_0$, the first approximation was justified.

### Task 2

In a cylindrical region of empty space around the $z$ axis there is, to a first approximation, a uniform field $\vec B = (0,\,0,\,B(t))$ created by a long solenoid outside the region. (a) Show that $\vec A = \frac{1}{2}B(t)\,(-y,\,x,\,0)$, $\varphi = 0$ describes this field, and find $\vec E$. (b) Find the gauge function that transforms $\vec A$ into $(0,\,Bx,\,0)$, and check that $\vec E$ does not change. (c) Are all of Maxwell's equations satisfied? Estimate the correction for $B = B_0\cos\omega t$ at a distance of $0.30\,\mathrm m$ from the axis at $50\,\mathrm{Hz}$ and at $64\,\mathrm{MHz}$ (magnetic resonance imaging in a field of $1.5\,\mathrm T$).

**Rešitev:**

1. (a) Curl: $\partial_xA_y - \partial_yA_x = \frac{B}{2} + \frac{B}{2} = B$. The electric field is $\vec E = -\dfrac{\partial\vec A}{\partial t} = \frac{1}{2}\dot B\,(y,\,-x,\,0)$. The field lines are circles and the magnitude is $\frac{1}{2}\lvert\dot B\rvert s$, where $s$ is the distance from the axis.
2. (b) We must have $\nabla\chi = \frac{1}{2}B\,(y,\,x,\,0)$, so $\chi = \frac{1}{2}Bxy$ and $\varphi' = -\frac{1}{2}\dot Bxy$.
3. Check: $-\nabla\varphi' = \frac{1}{2}\dot B\,(y,\,x,\,0)$, $-\partial\vec A'/\partial t = (0,\,-\dot Bx,\,0)$. The sum is $\frac{1}{2}\dot B\,(y,\,-x,\,0)$, the same as before.
4. (c) The first three equations are satisfied. In the fourth $\nabla\times\vec B = 0$, but the displacement current has magnitude $\frac{1}{2}\varepsilon_0\lvert\ddot B\rvert s$. It is satisfied exactly only if $\ddot B = 0$.
5. We obtain the correction $B_1(s)$ from the fourth equation. For a field along the axis the azimuthal component of the curl is $-\dfrac{\mathrm dB_1}{\mathrm ds}$, and the displacement current has the azimuthal component $-\frac{1}{2}\varepsilon_0\ddot Bs$. It follows that $\dfrac{\mathrm dB_1}{\mathrm ds} = \dfrac{\ddot Bs}{2c^2}$ and, if $B_1 = 0$ on the axis, $B_1 = \dfrac{\ddot Bs^2}{4c^2}$.
6. For a harmonic field $\dfrac{\lvert B_1\rvert}{\lvert B\rvert} = \left(\dfrac{\omega s}{2c}\right)^2$.
7. At $50\,\mathrm{Hz}$ the ratio is $\left(\dfrac{100\pi \cdot 0.30}{2 \cdot 2.99792 \cdot 10^8}\right)^2 \approx 2.5 \cdot 10^{-14}$.
8. At $64\,\mathrm{MHz}$ it is $\left(\dfrac{2\pi \cdot 6.4 \cdot 10^7 \cdot 0.30}{2 \cdot 2.99792 \cdot 10^8}\right)^2 \approx 0.040$.
9. Answer: a uniform time-varying field is a quasi-static approximation. At the mains frequency it is excellent, at $64\,\mathrm{MHz}$ in empty space it is already off by $4\,\%$. In tissue with its large permittivity the wavelength is shorter and the discrepancy larger still.

### Task 3

a) Write down Maxwell's equations in empty space with sources and derive the continuity equation from them. b) Derive Poynting's theorem for empty space with sources. c) Justify whether this is true: “If in some region $\vec B = 0$ at every time, then in that region $\vec E$ is an electrostatic field that does not change with time.”

**Rešitev:**

1. a) The divergence of the fourth equation: $0 = \mu_0\nabla\cdot\vec j + \mu_0\varepsilon_0\frac{\partial}{\partial t}\nabla\cdot\vec E$. With the first equation this is $\nabla\cdot\vec j + \frac{\partial\varrho}{\partial t} = 0$.
2. b) The power of the field on the charges is $\vec j\cdot\vec E$; the magnetic force does no work. From the fourth equation $\vec j = \frac{1}{\mu_0}\nabla\times\vec B - \varepsilon_0\frac{\partial\vec E}{\partial t}$.
3. We use $\vec E\cdot(\nabla\times\vec B) = \vec B\cdot(\nabla\times\vec E) - \nabla\cdot(\vec E\times\vec B)$ and Faraday's law. We obtain $\vec j\cdot\vec E = -\frac{\partial}{\partial t}\left(\frac{\varepsilon_0E^2}{2} + \frac{B^2}{2\mu_0}\right) - \nabla\cdot\frac{\vec E\times\vec B}{\mu_0}$.
4. c) The first part is partly true: from $\vec B = 0$ it follows that $\nabla\times\vec E = 0$, so locally a potential exists. But constancy in time does not follow: the fourth equation gives $\varepsilon_0\,\partial\vec E/\partial t = -\vec j$.
5. A counterexample is a spherically symmetric discharge in a conducting liquid: $\vec B = 0$, but $\vec E$ decays with time. In a region without currents $\vec E$ really is constant in time. The statement as a whole is not true.

## Drugače: Z analogijo

**Charge bookkeeping.** Imagine a warehouse with an entrance and an exit. As long as there is neither more nor less stock in it, it is enough to count lorries: as many leave as arrive. This is the old Ampère's law. When the stock is building up, the two counts no longer agree unless you also enter the *increase in stock* in the books. The displacement current is this entry. The sum “traffic + increase in stock” is the same everywhere, even where no lorry is driving.

**Two gears.** Faraday's law and the fourth equation are like two gears that drive each other. A change of $\vec B$ makes $\vec E$ swirl, a change of $\vec E$ makes $\vec B$ swirl. In statics neither turns and the fields are separate. If you remove the displacement current term, you remove one of the gears, and a disturbance is no longer passed on through empty space.

**Limit of the analogy.** Gears turn one after the other: the first drives the second. In a wave in empty space $\vec E$ does not arise before $\vec B$: the fields change at the same time, and both originate from the same charges and currents.

## Drugače: Uporaba v stroki

**Research on ice and ground.** A radar sends a short wave into the ice and measures the delay of the echo from the bedrock. With $\varepsilon_r \approx 3.17$ for ice the wave travels at a speed of $c/\sqrt{3.17} \approx 1.68 \cdot 10^8\,\mathrm{m/s}$; an echo after $10\,\mathrm{\mu s}$ means approximately $840\,\mathrm m$ of ice. In moist clay with conducting solutions the same radar reaches much less deep.

**Electrical engineering.** At $50\,\mathrm{Hz}$ the skin depth in copper is $9.2\,\mathrm{mm}$, so the core of a very thick conductor contributes little to conduction. At higher frequencies conductors are divided into thin insulated wires. An induction furnace makes use of the same effect: it heats a thin layer at the surface of the workpiece.

**Telecommunications.** At microwave frequencies the current flows along the surface, so even a plastic waveguide with a metal coating a few skin depths thick conducts well. If a device is large compared with the wavelength, the voltage and current are no longer the same along the whole length of the line, and we have to calculate with waves.

**Physics laboratory.** A metal enclosure blocks rapidly varying external fields, but slow magnetic fields pass through it. That is why sensitive measurements, to protect them against mains hum, need not only a copper box but also a shield made of a substance with a large $\mu_r$.

## Drugače: Bolj natančno

**How fast a conductor loses its space charge.** In a homogeneous substance with constant $\varepsilon$ and $\sigma$ the continuity equation gives $\frac{\partial\varrho_{\mathrm{free}}}{\partial t} = -\frac{\sigma}{\varepsilon}\varrho_{\mathrm{free}}$, so

$$\varrho_{\mathrm{free}}(t) = \varrho_{\mathrm{free}}(0)\,\mathrm e^{-\sigma t/\varepsilon}$$

For seawater $\varepsilon/\sigma \approx 1.5 \cdot 10^{-10}\,\mathrm s$. For metals the calculation would give a time of about $10^{-19}\,\mathrm s$, which has no meaning, however: it is shorter than the time between electron collisions, so the relation $\vec j = \sigma\vec E$ with a constant $\sigma$ does not hold there.

**Is the Poynting vector unique?** The theorem determines $\nabla\cdot\vec S$, so we could add the curl of any field to $\vec S$. The flux through a *closed* surface would not change. The local interpretation is supported by the fact that $\vec E\times\vec B/(\mu_0c^2)$ is the momentum density of the field.

**Instantaneous potential in the Coulomb gauge.** In this gauge the potential $\varphi$ follows the instantaneous distribution of charge throughout space. This does not contradict the finite speed of light: the potentials are not measurable, and the term $-\partial\vec A/\partial t$ ensures that the *fields* $\vec E$ and $\vec B$ change in response to a change of the source only with a delay of $r/c$.

## Preveri se

? Between the plates of a capacitor in empty space there is a field $\vec E$ that increases during charging. A student writes $\varepsilon_0\,\partial\vec E/\partial t$. What does this expression describe?
- The current density of the electrons flowing through the gap.
~ In the empty space between the plates there are no charges that could flow.
+ The displacement current density, which creates a magnetic field just as a conduction current does.
- The current density of the bound charges in the substance between the plates.
~ That is $\partial\vec P/\partial t$, and in empty space it is zero.
- The density of the power turned into heat between the plates.
~ The unit of the expression is $\mathrm{A/m^2}$; no heat is produced in empty space.
> There are no charges between the plates, but the changing field appears in Maxwell's fourth equation in the same place as $\vec j$.

? Arrange the cases from the smallest to the largest skin depth.
1. copper at $10\,\mathrm{GHz}$
2. copper at $1\,\mathrm{MHz}$
3. copper at $50\,\mathrm{Hz}$
4. seawater at $1\,\mathrm{MHz}$
5. seawater at $100\,\mathrm{Hz}$
> $\delta \propto 1/\sqrt{\sigma\omega}$. In order the depths are $0.65\,\mathrm{\mu m}$; $65\,\mathrm{\mu m}$; $9.2\,\mathrm{mm}$; $0.24\,\mathrm m$ and $24\,\mathrm m$. The conductivity of copper is more than ten million times that of seawater.

? Microwaves fall at normal incidence on a thick metal wall. We replace the wall by a metal with four times the conductivity, and the frequency stays the same. What happens to the skin depth and to the power absorbed by the wall? Both metals are good conductors with $\mu_r = 1$.
- The depth halves, the absorbed power doubles.
~ A higher conductivity reduces the $E$ needed at the surface. For a given surface current there are fewer losses, not more.
+ Both halve.
- The depth falls to a quarter, the absorbed power does not change.
~ The formula for $\delta$ contains a square root, so the factor is $2$; the absorbed power is proportional to $R_s$ and does change.
- The depth doubles, the absorbed power halves.
~ A wave penetrates less deeply into a better conductor.
> $\delta \propto \sigma^{-1/2}$ and $R_s = \dfrac{1}{\sigma\delta} \propto \sigma^{-1/2}$; the absorbed fraction is $4R_s/Z_0$.

? The graph shows the electric field between the plates of a capacitor in empty space. The area of a plate is $0.010\,\mathrm{m^2}$, $\varepsilon_0 = 8.854 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$. What current flows in the lead wire at time $2\,\mathrm{ms}$, in microamperes?
:::risba graf
opis: Electric field as a function of time. Up to 1 ms it is constant at 1, between 1 and 3 ms it increases uniformly to 5, then it is constant at 5. The unit on the vertical axis is one hundred thousand volts per metre.
x: 0 .. 5 | 1 | t (ms)
y: 0 .. 6 | 1 | E (10^5 V/m)
črta: 0; 1 -> 1; 1 -> 3; 5 -> 5; 5 | modra debelo
:::
= 17.7 | 0.3
~ 13.3 | You divided the field by the time: $3 \cdot 10^5/2\,\mathrm{ms}$. You need the gradient of the graph.
~ 0 | The current is zero on the horizontal parts of the graph; at $2\,\mathrm{ms}$ the field is increasing.
~ 22.1 | You took the final value $5 \cdot 10^5$ instead of the change $4 \cdot 10^5$.
> The gradient is $4 \cdot 10^5/(2 \cdot 10^{-3}) = 2 \cdot 10^8$ (in $\mathrm{V/(m\,s)}$), the current $8.854 \cdot 10^{-12} \cdot 0.010 \cdot 2 \cdot 10^8 \approx 1.77 \cdot 10^{-5}$ (in $\mathrm A$).

? The skin depth in copper at $50\,\mathrm{Hz}$ is $9.2\,\mathrm{mm}$. What is it at $5\,\mathrm{kHz}$, in millimetres?
= 0.92 mm | 0.01
~ 0.092 | You forgot the square root: $\delta \propto 1/\sqrt\nu$, not $1/\nu$.
~ 92 | You inverted the relation. At a higher frequency the skin depth is smaller.
~ 9.2 | The skin depth depends on the frequency.
> The frequency is $100$ times higher, the square root is $10$, so $\delta = 9.2/10 = 0.92$ (in $\mathrm{mm}$).

:::simboli
\vec E | electric field strength | \vec E = -\nabla\varphi - \frac{\partial\vec A}{\partial t} | V/m
E | magnitude of the electric field strength | | V/m
\vec B | magnetic flux density | \vec B = \nabla\times\vec A | T
\vec D | electric flux density (displacement field) | \vec D = \varepsilon_0\vec E + \vec P | A\,s/m^2
\vec H | magnetic field strength | \vec H = \frac{\vec B}{\mu_0} - \vec M | A/m
H | magnitude of the magnetic field strength | | A/m
\vec P | electric polarisation of the substance | | A\,s/m^2
\vec M | magnetisation | | A/m
\vec E_1, \vec E_2 | electric field strengths on the two sides of the boundary | | V/m
\vec B_1, \vec B_2 | magnetic flux densities on the two sides of the boundary | | T
\vec D_1, \vec D_2 | electric flux densities on the two sides of the boundary | | A\,s/m^2
\vec H_1, \vec H_2 | magnetic field strengths on the two sides of the boundary | | A/m
\varrho | charge density | | A\,s/m^3
\varrho_{\mathrm{free}} | free charge density | | A\,s/m^3
\vec j | current density | | A/m^2
\vec j_{\mathrm{free}} | free current density | \vec j_{\mathrm{free}} = \sigma\vec E | A/m^2
j_D | displacement current density | j_D = \varepsilon_0\frac{\partial E}{\partial t} | A/m^2
j_x | current density in the metal | | A/m^2
j_0 | amplitude of the current density at the surface of the metal | j_0 = \frac{2\sqrt2H_0}{\delta} | A/m^2
\sigma_q | surface density of free charge | | A\,s/m^2
\vec K | density of the free surface current | | A/m
\hat n | unit normal from substance 1 into substance 2 | | –
Q | charge in the closed surface | | A\,s
\Delta Q | charge that flows through the meter | | A\,s
I | current | | A
S | area of the plate | | m^2 | for energy the magnitude of the Poynting vector
\vec S | Poynting vector | \vec S = \vec E\times\vec H | W/m^2
w | energy density of the field | w = \frac{1}{2}\vec E\cdot\vec D + \frac{1}{2}\vec H\cdot\vec B | J/m^3
P | power through the surface | | W
\varepsilon_0 | electric constant (vacuum permittivity) | | A\,s/(V\,m)
\mu_0 | magnetic constant (vacuum permeability) | | V\,s/(A\,m)
\varepsilon | permittivity of the substance | \varepsilon = \varepsilon_r\varepsilon_0 | A\,s/(V\,m)
\mu | permeability of the substance | \mu = \mu_r\mu_0 | V\,s/(A\,m)
\sigma | electrical conductivity | | S/m
c | speed of light in empty space | c = \frac{1}{\sqrt{\mu_0\varepsilon_0}} | m/s
\vec k | wave vector | | m^{-1}
k | wavenumber | k = \frac{\omega}{v} | m^{-1} | complex in a conductor
\omega | angular frequency | \omega = 2\pi\nu | s^{-1}
\nu | frequency | | Hz
\lambda | wavelength | \lambda = \frac{c}{\nu} | m
Z_0 | wave impedance of empty space | Z_0 = \sqrt{\frac{\mu_0}{\varepsilon_0}} | \Omega
E_x, E_y | transverse components of the electric field | | V/m
E_1, E_2 | amplitudes of the transverse components | | V/m
E_0 | amplitude of the components of a circularly polarised wave | | V/m
H_0 | amplitude of the magnetic field strength of the incident wave | | A/m
H_y | magnetic field strength in the metal | | A/m
\phi | phase difference of the components | | °
\delta | skin depth | \delta = \sqrt{\frac{2}{\mu\sigma\omega}} | m
\vec A | vector potential | \vec B = \nabla\times\vec A | T\,m
\varphi | electric potential | | V
\chi | gauge function | | T\,m^2
\vec a | surface element $\mathrm d\vec a$ | | m^2
\vec l | path element $\mathrm d\vec l$ | | m
s | distance from the axis | | m
z | position in the direction of propagation | | m
h | depth below the surface | | m
t | time | | s
\Delta E | change in the electric field | | V/m
\Delta t | duration of the change | | s
d | symbol for a differential | | | in Example 3 the separation of the plates
e | base of natural logarithms | | –
i | imaginary unit | | –
:::

<<RACUN
vrednost: 1/sqrt(8.8541878188*10^(-12)*1.25663706127*10^(-6))/10^8 | 2.99792
vrednost: sqrt(1.25663706127*10^(-6)/(8.8541878188*10^(-12))) | 376.73
vrednost: 6000/(0.3*10^(-3))/10^7 | 2
vrednost: 8.8542*2*0.25 | 4.427
vrednost: 4.427*3/10 | 1.328
vrednost: 299.792/1575.42 | 0.19029
vrednost: sqrt(1.0*10^(-13)*376.73)*10^6 | 6.138
vrednost: pi*0.03^2*1000 | 2.8274
vrednost: 8*2.8274 | 22.62
vrednost: 2*pi*10^7*20*8.8542*10^(-12) | 0.011127
vrednost: 0.0111265*400*2.8274 | 12.584
vrednost: sqrt(22.619^2+12.584^2) | 25.884
vrednost: 0.025884/(2*pi*0.03) | 0.13732
vrednost: 1/2*20*8.8542*10^(-12)*400^2*pi*0.03^2*0.005*10^10 | 2.0028
vrednost: 1.25664*10^(-6)*0.025884^2*0.005/(16*pi)*10^14 | 8.375
vrednost: 8.375*10^(-14)/(2.0028*10^(-10))*10^4 | 4.182
vrednost: 100/ln(100) | 21.715
vrednost: 1/(pi*1.25664*10^(-6)*4.29*21.715^2) | 125.2
vrednost: 2*pi*125.2*74*8.8542*10^(-12)/4.29*10^7 | 1.2015
vrednost: sqrt(1.678*10^(-8)/(pi*50*1.25664*10^(-6)))*1000 | 9.220
vrednost: sqrt(1.678*10^(-8)/(pi*10^10*1.25664*10^(-6)))*10^7 | 6.5195
vrednost: sqrt(1/(pi*100*1.25664*10^(-6)*4.29)) | 24.30
vrednost: sqrt(1/(pi*10^6*1.25664*10^(-6)*4.29)) | 0.2430
vrednost: sqrt(2000/376.73) | 2.3041
vrednost: 1.678*10^(-8)/(6.5195*10^(-7)) | 0.025738
vrednost: 2*0.025738*2.3041^2 | 0.27328
vrednost: 4*0.025738/376.73*10^4 | 2.7328
integral: exp(-2*z) | z | 0 | oo | 1/2
odvod: B*x*y/2 | x | B*y/2
vrednost: (100*pi*0.3/(2*2.99792*10^8))^2*10^14 | 2.4708
vrednost: (2*pi*6.4*10^7*0.3/(2*2.99792*10^8))^2 | 0.04048
vrednost: 2.99792/sqrt(3.17) | 1.6838
vrednost: 1.6838*10^8*10*10^(-6)/2 | 841.9
vrednost: 74*8.8542*10^(-12)/4.29*10^10 | 1.527
vrednost: 8.854*0.01*2 | 0.17708
vrednost: exp(-2) | 0.1353
vrednost: 9.2/sqrt(5000/50) | 0.92
>>
