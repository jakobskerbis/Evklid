---
izvirnik: c4e4e9bbf942
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 2010 the Japanese space agency sent the IKAROS probe towards Venus. It used no fuel to accelerate: it unfurled a thin sail with an area of about $200\,\mathrm{m^2}$ and **sunlight pushed it along**. Light, which has no mass, carries momentum and exerts pressure on a surface that reflects it. The pressure is tiny (at the Earth's distance from the Sun about $9\,\mathrm{\mu Pa}$ on a mirror surface), but in space, where there is no friction, it is enough to keep the probe accelerating for months.

This is a consequence of Maxwell's equations, which you already know: it follows from them that the electric and magnetic fields can propagate on their own, without charges and currents, as **electromagnetic waves**. The waves carry energy (described by the **Poynting vector**) and momentum. At the boundary between two substances they are partly reflected and partly refracted: that is why you see yourself in a shop window, why light stays trapped in an optical fibre and why polarising glasses remove the glare from a wet road. In the laboratory you measure all this with a laser, a polariser and a photodiode.

## Razlaga

### Picture of a plane wave

Imagine a wave travelling along the $z$ axis. At each point on the axis we draw two arrows:

:::risba skica
opis: A plane wave along the z axis, with two wavelengths λ drawn. The electric field E oscillates in the x direction (up and down), the magnetic field B in the y direction (out of the plane of the drawing towards the reader and back). Both sine curves have zeros at z = 0, λ/2, λ, 3λ/2 and 2λ and peaks at the same places, at z = λ/4 and 5λ/4: the fields oscillate in phase. The direction of propagation z is given by the vector product E × B. Below the z axis both wavelengths λ are marked with arrows.
območje: -2,2; -2,4 .. 10,6; 2,8
črta: -0,6; 0 -> 9,6; 0 | puščica
črta: 0; -2 -> 0; 2,3 | puščica
črta: 0,84; 0,7 -> -1,32; -1,1 | puščica
napis: 9,9; 0 | z | desno
napis: 0; 2,5 | x | nad
napis: -1,6; -1,3 | y | levo
črta: 0; 0 -> 0,17; 0,39 -> 0,33; 0,75 -> 0,5; 1,06 -> 0,67; 1,3 -> 0,83; 1,45 -> 1; 1,5 -> 1,17; 1,45 -> 1,33; 1,3 -> 1,5; 1,06 -> 1,67; 0,75 -> 1,83; 0,39 -> 2; 0 -> 2,17; -0,39 -> 2,33; -0,75 -> 2,5; -1,06 -> 2,67; -1,3 -> 2,83; -1,45 -> 3; -1,5 -> 3,17; -1,45 -> 3,33; -1,3 -> 3,5; -1,06 -> 3,67; -0,75 -> 3,83; -0,39 -> 4; 0 -> 4,17; 0,39 -> 4,33; 0,75 -> 4,5; 1,06 -> 4,67; 1,3 -> 4,83; 1,45 -> 5; 1,5 -> 5,17; 1,45 -> 5,33; 1,3 -> 5,5; 1,06 -> 5,67; 0,75 -> 5,83; 0,39 -> 6; 0 -> 6,17; -0,39 -> 6,33; -0,75 -> 6,5; -1,06 -> 6,67; -1,3 -> 6,83; -1,45 -> 7; -1,5 -> 7,17; -1,45 -> 7,33; -1,3 -> 7,5; -1,06 -> 7,67; -0,75 -> 7,83; -0,39 -> 8; 0 | modra debelo
črta: 0; 0 -> -0,07; -0,19 -> -0,12; -0,37 -> -0,14; -0,53 -> -0,11; -0,65 -> -0,04; -0,72 -> 0,1; -0,75 -> 0,3; -0,72 -> 0,55; -0,65 -> 0,86; -0,53 -> 1,22; -0,37 -> 1,6; -0,19 -> 2; 0 -> 2,4; 0,19 -> 2,78; 0,38 -> 3,14; 0,53 -> 3,45; 0,65 -> 3,7; 0,72 -> 3,9; 0,75 -> 4,04; 0,72 -> 4,11; 0,65 -> 4,14; 0,53 -> 4,12; 0,38 -> 4,07; 0,19 -> 4; 0 -> 3,93; -0,19 -> 3,88; -0,37 -> 3,86; -0,53 -> 3,89; -0,65 -> 3,96; -0,72 -> 4,1; -0,75 -> 4,3; -0,72 -> 4,55; -0,65 -> 4,86; -0,53 -> 5,22; -0,37 -> 5,6; -0,19 -> 6; 0 -> 6,4; 0,19 -> 6,78; 0,37 -> 7,14; 0,53 -> 7,45; 0,65 -> 7,7; 0,72 -> 7,9; 0,75 -> 8,04; 0,72 -> 8,11; 0,65 -> 8,14; 0,53 -> 8,12; 0,37 -> 8,07; 0,19 -> 8; 0 | oranžna črtkano debelo
puščica: 1; 0 -> 1; 1,5 |  | nad | modra
puščica: 1; 0 -> 0,1; -0,75 |  | levo | oranžna
napis: 1; 1,5 | E | nad | modra
napis: 0,1; -0,75 | B | pod desno | oranžna
puščica: 3; 0 -> 3; -1,5 |  | pod | modra
puščica: 3; 0 -> 3,9; 0,75 |  | levo | oranžna
puščica: 5; 0 -> 5; 1,5 |  | nad | modra
puščica: 5; 0 -> 4,1; -0,75 |  | levo | oranžna
puščica: 7; 0 -> 7; -1,5 |  | pod | modra
puščica: 7; 0 -> 7,9; 0,75 |  | levo | oranžna
črta: 4; -1,8 -> 4; -2,1
črta: 8; -1,8 -> 8; -2,1
puščica: 2; -1,95 -> 0; -1,95
puščica: 2; -1,95 -> 4; -1,95
puščica: 6; -1,95 -> 4; -1,95
puščica: 6; -1,95 -> 8; -1,95
napis: 2; -1,95 | λ | nad
napis: 6; -1,95 | λ | nad
podnapis: E (solid line) oscillates in the x direction, B (dashed line) in the y direction, out of the plane of the drawing; the fields are in phase and the wave travels in the z direction.
:::

- The electric field $\vec{E}$ oscillates in the $x$ direction, the magnetic field $\vec{B}$ in the $y$ direction, and the wave travels in the $z$ direction: all three directions are mutually perpendicular. The wave is **transverse**.
- $\vec{E}$ and $\vec{B}$ oscillate **in phase**: where one is largest, the other is largest too.
- The direction of propagation is given by $\vec{E}\times\vec{B}$.
- The ratio of the magnitudes is the same at every point, $B = E/c$.

The peaks of the wave are the places where $E$ and $B$ are largest. This picture is all you need to remember; now we derive it from Maxwell's equations.

### The wave equation

In empty space without charges and currents Maxwell's equations are

$$\nabla\cdot\vec{E} = 0, \quad \nabla\cdot\vec{B} = 0, \quad \nabla\times\vec{E} = -\frac{\partial\vec{B}}{\partial t}, \quad \nabla\times\vec{B} = \mu_0\varepsilon_0\frac{\partial\vec{E}}{\partial t}.$$

**Derivation.** We apply the curl to the third equation and use $\nabla\times(\nabla\times\vec{E}) = \nabla(\nabla\cdot\vec{E}) - \nabla^2\vec{E} = -\nabla^2\vec{E}$ (because $\nabla\cdot\vec{E} = 0$). On the right-hand side we swap the order of differentiation and substitute the fourth equation:

$$\nabla^2\vec{E} = \mu_0\varepsilon_0\frac{\partial^2\vec{E}}{\partial t^2}.$$

We obtain the same for $\vec{B}$. This is the **wave equation** with speed

$$c = \frac{1}{\sqrt{\mu_0\varepsilon_0}} \approx 2.998 \cdot 10^8\,\mathrm{m/s}.$$

The fact that the calculated speed equals the measured speed of light was the decisive proof that light is an electromagnetic wave. In a substance with relative permittivity $\varepsilon_r$ and relative permeability $\mu_r$ the speed is $v = c/n$ with the **refractive index** $n = \sqrt{\varepsilon_r\mu_r}$; for non-magnetic substances $n \approx \sqrt{\varepsilon_r}$ (at the frequency of light).

### Plane wave

**Definition.** A **plane harmonic wave** that travels in the $z$ direction and is linearly polarised in the $x$ direction is

$$\vec{E}(z, t) = E_0\cos(kz - \omega t)\,\vec{e}_x, \qquad \vec{B}(z, t) = B_0\cos(kz - \omega t)\,\vec{e}_y,$$

where $k = 2\pi/\lambda$ is the wavenumber and $\omega = 2\pi\nu$ the angular frequency. Substituting into the wave equation gives $\omega = ck$, so $c = \lambda\nu$.

**Theorem.** For a plane wave in empty space: $\vec{E} \perp \vec{k}$, $\vec{B} \perp \vec{k}$, $\vec{B} = \frac{1}{\omega}\vec{k}\times\vec{E}$ and therefore $B_0 = E_0/c$.

**Proof.** For $\vec{E} = \vec{E}_0\cos(\vec{k}\cdot\vec{r} - \omega t)$ we have $\nabla\cdot\vec{E} = -\vec{k}\cdot\vec{E}_0\sin(\dots) = 0$, so $\vec{k}\cdot\vec{E}_0 = 0$; the same holds for $\vec{B}$. From $\nabla\times\vec{E} = -\partial\vec{B}/\partial t$: on the left $-\vec{k}\times\vec{E}_0\sin(\dots)$, on the right $-\omega\vec{B}_0\sin(\dots)$, so $\vec{B}_0 = \vec{k}\times\vec{E}_0/\omega$. Since $\vec{k} \perp \vec{E}_0$, we have $B_0 = kE_0/\omega = E_0/c$. $\square$

The direction in which $\vec{E}$ oscillates is the **polarisation** of the wave. Natural light is a mixture of all directions (unpolarised); a polariser transmits only one.

:::premisli
Could there be an electromagnetic wave in empty space in which $\vec{E}$ oscillated in the direction of propagation (a longitudinal wave)? Which of Maxwell's equations would it contradict?
---
No. For $\vec{E} = E_0\cos(kz - \omega t)\,\vec{e}_z$ we would have $\nabla\cdot\vec{E} = -kE_0\sin(\dots) \neq 0$, which contradicts Gauss's law without charges ($\nabla\cdot\vec{E} = 0$). An electromagnetic wave in empty space is therefore always transverse.
:::

### Energy and the Poynting vector

The energy density of the electromagnetic field is

$$w = \frac{1}{2}\varepsilon_0E^2 + \frac{1}{2\mu_0}B^2.$$

For a plane wave $B = E/c$ and $1/(\mu_0c^2) = \varepsilon_0$, so the two parts are equal and $w = \varepsilon_0E^2$: half of the energy is in the electric field and half in the magnetic field.

**Definition.** The **Poynting vector**

$$\vec{S} = \frac{1}{\mu_0}\vec{E}\times\vec{B}$$

points in the direction of energy transfer, and its magnitude is the power flowing through a unit area perpendicular to it (unit $\mathrm{W/m^2}$).

**Theorem (Poynting's theorem).** For every region $V$ with boundary $\partial V$

$$-\frac{\mathrm{d}}{\mathrm{d}t}\int_V w\,\mathrm{d}V = \oint_{\partial V}\vec{S}\cdot\mathrm{d}\vec{A} + \int_V\vec{j}\cdot\vec{E}\,\mathrm{d}V:$$

the energy of the field in $V$ decreases by what flows out through the boundary and by the work of the field on the currents ($\vec{j}\cdot\vec{E}$ is the Joule power per unit volume). You derive it from Maxwell's equations and the identity $\nabla\cdot(\vec{E}\times\vec{B}) = \vec{B}\cdot(\nabla\times\vec{E}) - \vec{E}\cdot(\nabla\times\vec{B})$.

For a plane wave $S = \varepsilon_0cE_0^2\cos^2(kz - \omega t)$. Detectors measure the time average, the **energy flux density** (intensity):

$$I = \langle S\rangle = \frac{1}{2}\varepsilon_0cE_0^2 = \frac{E_0^2}{2\mu_0c},$$

because the average of $\cos^2$ is $1/2$. The intensity is proportional to the **square** of the amplitude.

**Momentum.** A wave with energy $W$ carries momentum $W/c$. A surface that absorbs it at normal incidence is therefore subject to a **radiation pressure** $p = I/c$, and a mirror that reflects it back to $p = 2I/c$.

| | Sun at the Earth | laser pointer |
|---|---|---|
| $I$ | $1361\,\mathrm{W/m^2}$ | about $1600\,\mathrm{W/m^2}$ |
| $E_0$ | about $1.0\,\mathrm{kV/m}$ | about $1.1\,\mathrm{kV/m}$ |
| pressure (absorbed) | $4.5\,\mathrm{\mu Pa}$ | $5.3\,\mathrm{\mu Pa}$ |

### Reflection and refraction

A wave falls from a substance with refractive index $n_1$ on a plane boundary with a substance $n_2$ at an angle of incidence $\alpha$ (measured from the normal). A reflected wave at angle $\alpha'$ and a refracted wave at angle $\beta$ arise.

**Theorem (laws of reflection and refraction).** We have $\alpha' = \alpha$ and

$$n_1\sin\alpha = n_2\sin\beta.$$

The incident, reflected and refracted rays and the normal lie in the same plane.

**Proof.** At the boundary the tangential components of $\vec{E}$ (and $\vec{H}$) must be continuous at every point of the boundary and at every time. This is possible only if all three waves have the same frequency at the boundary and the same phase $\vec{k}\cdot\vec{r}$ for all points of the boundary. The components of the wave vectors along the boundary are therefore equal: $k_1\sin\alpha = k_1\sin\alpha' = k_2\sin\beta$. Since $k = n\omega/c$, it follows that $\alpha' = \alpha$ and $n_1\sin\alpha = n_2\sin\beta$. $\square$

**How much is reflected.** The fraction of the intensity that is reflected (the reflectance $R$) is given by the Fresnel formula; at normal incidence it is

$$R = \left(\frac{n_1 - n_2}{n_1 + n_2}\right)^2.$$

For an air–glass boundary ($n = 1.50$) $R = 0.04$: glass reflects $4\,\%$ of the light at each surface.

**Total internal reflection.** On passing into an optically less dense substance ($n_1 > n_2$) the law of refraction has no solution when $\sin\beta > 1$ would hold. At angles of incidence above the **critical angle**

$$\sin\alpha_m = \frac{n_2}{n_1}$$

all the light is reflected.

**Brewster's angle.** At the angle of incidence $\tan\alpha_B = n_2/n_1$ the reflected and refracted rays are perpendicular, and only light polarised perpendicular to the plane of incidence is reflected. The reflected light is then completely polarised.

:::premisli
A ray passes from water ($n = 1.33$) into air. You gradually increase the angle of incidence. What happens to the refracted ray and to the reflected light as you approach $48.8^\circ$?
---
The angle of refraction increases faster than the angle of incidence and approaches $90^\circ$; the refracted ray gets weaker and weaker and skims along the water surface. The reflected light gets stronger and stronger. At $48.8^\circ$ ($\sin\alpha_m = 1/1.33$) there is no refracted ray any more: above the critical angle all the light is reflected back into the water.
:::

## Rešeni primeri

### Example 1 (easier)

A laser pointer with a power of $5.0\,\mathrm{mW}$ has a beam with a diameter of $2.0\,\mathrm{mm}$. Assume that the intensity is uniform over the cross-section. What are the intensity, the amplitudes of the electric and magnetic fields and the pressure the beam exerts on a black surface?

**Podatki:** $P = 5.0\,\mathrm{mW}$, $d = 2.0\,\mathrm{mm}$, $\varepsilon_0 = 8.854 \cdot 10^{-12}\,\mathrm{As/(Vm)}$, $c = 2.998 \cdot 10^8\,\mathrm{m/s}$
**Iščemo:** $I$, $E_0$, $B_0$, $p$

:::formula
$I = \dfrac{P}{\pi d^2/4}$; $I = \tfrac{1}{2}\varepsilon_0cE_0^2$; $B_0 = \dfrac{E_0}{c}$; $p = \dfrac{I}{c}$
:::

**Rešitev:**

1. Cross-section of the beam: $\pi(1.0 \cdot 10^{-3}\,\mathrm{m})^2 \approx 3.14 \cdot 10^{-6}\,\mathrm{m^2}$.
2. Intensity: $I = 5.0 \cdot 10^{-3}/3.14 \cdot 10^{-6}\,\mathrm{W/m^2} \approx 1590\,\mathrm{W/m^2}$, slightly more than that of sunlight.
3. Amplitude from $E_0 = \sqrt{2I/(\varepsilon_0c)}$: first $\varepsilon_0c \approx 8.854 \cdot 10^{-12} \cdot 2.998 \cdot 10^8 \approx 2.654 \cdot 10^{-3}\,\mathrm{A/V}$, then $E_0 \approx \sqrt{3180/2.654 \cdot 10^{-3}}\,\mathrm{V/m} \approx 1100\,\mathrm{V/m}$.
4. Magnetic field: $B_0 = 1100/2.998 \cdot 10^8\,\mathrm{T} \approx 3.7 \cdot 10^{-6}\,\mathrm{T}$, less than a tenth of the Earth's field (about $50\,\mathrm{\mu T}$).
5. Pressure on a black surface: $p = 1590/2.998 \cdot 10^8\,\mathrm{Pa} \approx 5.3 \cdot 10^{-6}\,\mathrm{Pa}$.
6. Answer: $I \approx 1.6\,\mathrm{kW/m^2}$, $E_0 \approx 1.1\,\mathrm{kV/m}$, $B_0 \approx 3.7\,\mathrm{\mu T}$, $p \approx 5.3\,\mathrm{\mu Pa}$. The pointer is dangerous to the eye because of its intensity, not its power: the lens focuses it into a much smaller spot still.

### Example 2

Above the atmosphere sunlight has an intensity of $1361\,\mathrm{W/m^2}$. A solar sail with an area of $200\,\mathrm{m^2}$ is perpendicular to the rays and reflects them completely. What are the amplitude of the electric field of the sunlight and the force on the sail? How long would it take the sail with the probe, $300\,\mathrm{kg}$ in total, to reach a speed of $1\,\mathrm{m/s}$ if the force were constant?

**Podatki:** $I = 1361\,\mathrm{W/m^2}$, $A = 200\,\mathrm{m^2}$, complete reflection at normal incidence, $m = 300\,\mathrm{kg}$, $\Delta v = 1\,\mathrm{m/s}$, $c = 2.998 \cdot 10^8\,\mathrm{m/s}$, $\varepsilon_0 = 8.854 \cdot 10^{-12}\,\mathrm{As/(Vm)}$
**Iščemo:** $E_0$, $F$, $t$

:::formula
$E_0 = \sqrt{\dfrac{2I}{\varepsilon_0c}}$; $p = \dfrac{2I}{c}$; $F = pA$; $t = \dfrac{m\,\Delta v}{F}$
:::

**Rešitev:**

1. With $\varepsilon_0c \approx 2.654 \cdot 10^{-3}\,\mathrm{A/V}$: $E_0 = \sqrt{2 \cdot 1361/2.654 \cdot 10^{-3}}\,\mathrm{V/m} \approx 1010\,\mathrm{V/m}$.
2. Reflection back reverses the momentum, so the pressure is twice as large as for absorption: $p = 2 \cdot 1361/2.998 \cdot 10^8\,\mathrm{Pa} \approx 9.08 \cdot 10^{-6}\,\mathrm{Pa}$.
3. Force: $F = 9.08 \cdot 10^{-6} \cdot 200\,\mathrm{N} \approx 1.82 \cdot 10^{-3}\,\mathrm{N}$.
4. Time: $t = 300 \cdot 1/1.82 \cdot 10^{-3}\,\mathrm{s} \approx 1.65 \cdot 10^5\,\mathrm{s}$, about two days.
5. Answer: $E_0 \approx 1.0\,\mathrm{kV/m}$, the force on the sail is about $1.8\,\mathrm{mN}$ (on the Earth, the weight of a body with a mass of about $0.2\,\mathrm{g}$), and the probe would speed up by $1\,\mathrm{m/s}$ in two days and by about $190\,\mathrm{m/s}$ in a year.

### Example 3 (harder)

An optical fibre has a core with $n_1 = 1.48$ and a cladding with $n_2 = 1.46$. (a) What is the critical angle for total internal reflection at the core–cladding boundary? (b) What is the largest angle to the fibre axis at which a ray may enter the end face from air and stay trapped in the core (numerical aperture)? (c) What fraction of the light is reflected at the end face at normal incidence?

**Podatki:** $n_1 = 1.48$, $n_2 = 1.46$, air outside $n_0 = 1.00$; end face perpendicular to the axis
**Iščemo:** $\alpha_m$, the largest angle of incidence $\theta_{max}$, the reflectance $R$

:::formula
$\sin\alpha_m = \dfrac{n_2}{n_1}$; the law of refraction at the end face $n_0\sin\theta = n_1\sin\theta_1$ with $\theta_1 = 90^\circ - \alpha_m$; $R = \left(\dfrac{n_1 - n_0}{n_1 + n_0}\right)^2$
:::

**Rešitev:**

1. (a) $\sin\alpha_m = 1.46/1.48 \approx 0.9865$, so $\alpha_m \approx 80.6^\circ$. The ray must strike the cladding at a very glancing angle.
2. (b) In the core the ray makes an angle $\theta_1$ with the axis, and $90^\circ - \theta_1$ with the normal to the cladding. It is trapped if $90^\circ - \theta_1 \geq \alpha_m$, so $\theta_1 \leq 9.43^\circ$.
3. The law of refraction at the end face: $\sin\theta_{max} = n_1\sin\theta_{1,max} = n_1\cos\alpha_m = \sqrt{n_1^2 - n_2^2}$.
4. $\sqrt{1.48^2 - 1.46^2} = \sqrt{2.1904 - 2.1316} = \sqrt{0.0588} \approx 0.2425$. This is the **numerical aperture**.
5. $\theta_{max} \approx \arcsin 0.2425 \approx 14.0^\circ$.
6. (c) $R = (0.48/2.48)^2 \approx 0.0375$; about $3.7\,\%$ of the light is lost at the end face (and the same again at the exit).
7. Answer: the critical angle is $80.6^\circ$; the fibre traps rays up to $14.0^\circ$ from the axis (numerical aperture $0.24$); about $3.7\,\%$ is reflected at each end face.

### Example 4: your turn

In a lab class you observe sunlight reflected from a water surface ($n = 1.33$) through a polariser. At what angle of incidence can the polariser extinguish the reflected light completely? What is the angle of refraction then?

**Podatki:** $n_1 = 1.00$ (air), $n_2 = 1.33$ (water)
**Iščemo:** Brewster's angle $\alpha_B$ and the angle of refraction $\beta$

:::formula
$\tan\alpha_B = \dfrac{n_2}{n_1}$; $n_1\sin\alpha = n_2\sin\beta$
:::

**Rešitev:**

1. The reflected light is completely polarised at Brewster's angle; a polariser turned perpendicular to this direction extinguishes it.
2. $\tan\alpha_B = 1.33$.
3. Your turn: calculate $\alpha_B$ and $\beta$ and check whether the reflected and refracted rays are perpendicular.

:::premisli
What are $\alpha_B$ and $\beta$?
---
$\alpha_B = \arctan 1.33 \approx 53.1^\circ$. From the law of refraction $\sin\beta = \sin 53.1^\circ/1.33 \approx 0.601$, so $\beta \approx 36.9^\circ$. The sum $53.1^\circ + 36.9^\circ = 90^\circ$: the reflected ray makes a right angle with the refracted one. ✓
:::

## Pogoste napake

- **Intensity proportional to amplitude.** $I \propto E_0^2$: twice the amplitude gives four times the intensity.
- **Forgotten factor $\tfrac12$.** $\varepsilon_0cE_0^2$ is the largest value of $S$; the average is half of it. With the effective (rms) value $E_{eff} = E_0/\sqrt2$, however, $I = \varepsilon_0cE_{eff}^2$.
- **Total internal reflection on passing into a denser substance.** Total internal reflection is possible only on passing into a substance with a **smaller** refractive index.
- **$B$ and $E$ as independent fields.** In a plane wave they are linked, $B_0 = E_0/c$, and oscillate in phase; you do not calculate the magnetic field separately.
- **Radiation pressure always $I/c$.** For complete reflection back it is twice as large, $2I/c$, because the momentum is reversed.

## Povzetek

- Maxwell's equations in empty space give the wave equation with speed $c = 1/\sqrt{\mu_0\varepsilon_0}$; in a substance $v = c/n$.
- Plane wave: $\vec{E} \perp \vec{B} \perp \vec{k}$, they oscillate in phase, $B_0 = E_0/c$, $\omega = ck$.
- Energy density $w = \varepsilon_0E^2$ (half electric, half magnetic); Poynting vector $\vec{S} = \vec{E}\times\vec{B}/\mu_0$; intensity $I = \tfrac12\varepsilon_0cE_0^2$.
- Radiation pressure $I/c$ (absorption), $2I/c$ (reflection).
- Reflection $\alpha' = \alpha$, refraction $n_1\sin\alpha = n_2\sin\beta$; at normal incidence $R = ((n_1 - n_2)/(n_1 + n_2))^2$.
- Total internal reflection above $\sin\alpha_m = n_2/n_1$; Brewster's angle $\tan\alpha_B = n_2/n_1$.

## Za izpit

You must be able to state:

- the derivation of the wave equation from Maxwell's equations in empty space and the expression for $c$;
- the proof that a plane wave is transverse and that $B_0 = E_0/c$;
- the definition of the Poynting vector, the meaning of Poynting's theorem and the derivation of $I = \tfrac12\varepsilon_0cE_0^2$;
- the derivation of the laws of reflection and refraction from the boundary conditions (phase matching);
- the conditions for total internal reflection and for Brewster's angle.

### Task 1

Derive precisely the wave equation for $\vec{E}$ from Maxwell's equations in empty space. Show that $\vec{E} = E_0\cos(kz - \omega t)\,\vec{e}_x$ solves the equation if and only if $\omega = ck$, and use Faraday's law to find the corresponding $\vec{B}$. Prove that the electric energy density equals the magnetic energy density at every point.

**Rešitev:**

1. $\nabla\times(\nabla\times\vec{E}) = -\frac{\partial}{\partial t}(\nabla\times\vec{B}) = -\mu_0\varepsilon_0\frac{\partial^2\vec{E}}{\partial t^2}$.
2. Left-hand side: $\nabla(\nabla\cdot\vec{E}) - \nabla^2\vec{E} = -\nabla^2\vec{E}$, because $\nabla\cdot\vec{E} = 0$. So $\nabla^2\vec{E} = \mu_0\varepsilon_0\,\partial^2\vec{E}/\partial t^2$.
3. Substitution: $\nabla^2\vec{E} = -k^2\vec{E}$, $\partial^2\vec{E}/\partial t^2 = -\omega^2\vec{E}$; the equation holds when $k^2 = \mu_0\varepsilon_0\omega^2$, so $\omega = ck$.
4. Faraday: $\nabla\times\vec{E} = \frac{\partial E_x}{\partial z}\vec{e}_y = -kE_0\sin(kz - \omega t)\,\vec{e}_y = -\partial\vec{B}/\partial t$.
5. We integrate over time: $\vec{B} = \frac{k}{\omega}E_0\cos(kz - \omega t)\,\vec{e}_y = \frac{E_0}{c}\cos(kz - \omega t)\,\vec{e}_y$ (we leave out the constant part, which is not a wave).
6. The densities: $\frac{B^2}{2\mu_0} = \frac{E^2}{2\mu_0c^2} = \frac{\varepsilon_0E^2}{2}$, because $\mu_0\varepsilon_0c^2 = 1$.

### Task 2

Sunlight falls on the Earth with an intensity of $1361\,\mathrm{W/m^2}$ (above the atmosphere). The Earth has radius $6.371 \cdot 10^6\,\mathrm{m}$ and mass $5.972 \cdot 10^{24}\,\mathrm{kg}$, the Sun has mass $1.989 \cdot 10^{30}\,\mathrm{kg}$, the distance between them is $1.496 \cdot 10^{11}\,\mathrm{m}$, and $G = 6.674 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$. Calculate the total power of the sunlight falling on the Earth, the force of the light on the Earth (assume that all of it is absorbed) and the ratio of this force to the gravitational force of the Sun. Justify why for small bodies (dust particles, a solar sail) the ratio can be close to $1$.

**Rešitev:**

1. The Earth intercepts light with the cross-section of a circle: $P = \pi R^2I = \pi \cdot (6.371 \cdot 10^6)^2 \cdot 1361\,\mathrm{W} \approx 1.74 \cdot 10^{17}\,\mathrm{W}$.
2. Force with absorption: $F_s = P/c \approx 1.74 \cdot 10^{17}/2.998 \cdot 10^8\,\mathrm{N} \approx 5.8 \cdot 10^8\,\mathrm{N}$.
3. Gravitational force: $F_g = GMm/r^2 \approx 6.674 \cdot 10^{-11} \cdot 1.989 \cdot 10^{30} \cdot 5.972 \cdot 10^{24}/(1.496 \cdot 10^{11})^2\,\mathrm{N} \approx 3.54 \cdot 10^{22}\,\mathrm{N}$.
4. Ratio: $F_s/F_g \approx 1.6 \cdot 10^{-14}$.
5. The force of the radiation pressure is proportional to the cross-section ($\propto R^2$), gravity to the mass ($\propto R^3$). The ratio is therefore $\propto 1/(\rho R)$: for very small or very thin bodies it becomes comparable with $1$. Both contributions fall as $1/r^2$, so the ratio does not depend on the distance from the Sun.
6. Answer: $P \approx 1.7 \cdot 10^{17}\,\mathrm{W}$, $F_s \approx 5.8 \cdot 10^8\,\mathrm{N}$, which is only $1.6 \cdot 10^{-14}$ of the gravitational force; the solar wind and light pressure, however, carry dust away and direct the tails of comets.

### Task 3

Derive from the boundary conditions the reflectance at normal incidence on the boundary between two non-magnetic dielectrics. Calculate it for an air–glass boundary ($n = 1.50$) and an air–water boundary ($n = 1.33$), and also the fraction of light that passes through a glass plate (two surfaces; neglect absorption and multiple reflections). What should a single-layer anti-reflection coating on glass be like for the wavelength $550\,\mathrm{nm}$?

**Rešitev:**

1. Incident wave $E_0$, reflected $E_r$, transmitted $E_t$; at normal incidence $\vec{E}$ and $\vec{H}$ are tangential.
2. Continuity of $E$: $E_0 + E_r = E_t$. Continuity of $H$ ($H = nE/(\mu_0c)$, the reflected wave has the opposite direction): $n_1(E_0 - E_r) = n_2E_t$.
3. From both: $r = E_r/E_0 = (n_1 - n_2)/(n_1 + n_2)$; reflectance $R = r^2$ (the two intensities are in the same substance, so it is just the square).
4. Air–glass: $R = (0.50/2.50)^2 = 0.040$; air–water: $R = (0.33/2.33)^2 \approx 0.020$.
5. Plate: $96\,\%$ passes through at each surface, in total $0.96^2 \approx 0.922$, so about $92\,\%$.
6. Coating: the reflections at the two boundaries of the coating cancel if they are equally strong and in antiphase. Equal strength requires $n_p = \sqrt{n_1n_2} = \sqrt{1.50} \approx 1.225$; antiphase requires (both reflections undergo the same phase jump $\pi$, because $n$ increases at both boundaries) an extra path $2d = \lambda/(2n_p)$, so $d = \lambda/(4n_p) \approx 550/(4 \cdot 1.225)\,\mathrm{nm} \approx 112\,\mathrm{nm}$.
7. Answer: $R = 4.0\,\%$ for glass, $2.0\,\%$ for water; the plate transmits about $92\,\%$; a coating with $n \approx 1.22$ and a thickness of about $112\,\mathrm{nm}$ (in practice $\mathrm{MgF_2}$ with $n = 1.38$, which reduces the reflection to about $1.4\,\%$).

## Drugače: Z analogijo

**A wave on a rope.** An electromagnetic wave is like a wave on a taut rope that you shake up and down: the disturbance travels along the rope, while the rope itself moves sideways to it. Polarisation is the direction of shaking: up–down or left–right. A polariser is like a narrow vertical slit in a fence, through which only a wave that oscillates vertically can pass.

**Refraction as soldiers in mud.** A line of soldiers marches at an angle from a road onto a field, where they walk more slowly. Whoever steps onto the field first slows down while the others are still walking fast, so the line turns towards the normal. This is the law of refraction: the direction changes because the speed changes. On returning to the road the line turns away from the normal; if the angle is too large, the soldiers “miss” the road: total internal reflection.

**Where the analogy fails.** A rope needs matter, an electromagnetic wave does not: it also propagates through empty space, because a changing electric field creates a magnetic one and vice versa.

## Drugače: Uporaba v stroki

**Optical communications.** Light in fibres stays trapped by total internal reflection; the numerical aperture from Example 3 determines how precisely we have to align the laser with the fibre. Fresnel losses at joints are reduced with a gel of the same refractive index.

**Optics and the laboratory.** Lenses and objectives have anti-reflection coatings, otherwise an objective with ten surfaces would lose a good third of the light ($1 - 0.96^{10} \approx 0.34$). Lasers with Brewster windows emit polarised light without losses at the windows. Photodiodes measure intensity, never $E_0$ directly.

**Space and measurement.** Radiation pressure disturbs the orbits of GPS satellites and has to be taken into account in orbit calculations. In optical tweezers a focused laser beam uses radiation pressure and refraction to hold micrometre-sized beads or cells and measures forces of the order of piconewtons.

## Drugače: Bolj natančno

**Fresnel equations.** At oblique incidence the reflection coefficients for polarisation perpendicular to the plane of incidence ($s$) and parallel to it ($p$) are different:

$$r_s = \frac{n_1\cos\alpha - n_2\cos\beta}{n_1\cos\alpha + n_2\cos\beta}, \qquad r_p = \frac{n_2\cos\alpha - n_1\cos\beta}{n_2\cos\alpha + n_1\cos\beta}.$$

The reflectance is $R = r^2$. At $\alpha = 0$ both give the formula from the Explanation. The coefficient $r_p$ is zero when $n_2\cos\alpha = n_1\cos\beta$; together with the law of refraction this gives $\alpha + \beta = 90^\circ$ and $\tan\alpha_B = n_2/n_1$, Brewster's angle. For incidence almost parallel to the surface, $R$ tends to $1$ for both polarisations, which is why even matt surfaces shine at a very glancing angle.

**Evanescent wave.** In total internal reflection the field beyond the boundary does not vanish completely: in the less dense substance there remains a wave that decays exponentially with the distance from the boundary over a depth of a few tenths of a wavelength and on average carries no energy. If we bring another denser substance to within this distance, some of the light gets through (frustrated total internal reflection). This is used in TIRF microscopy, which illuminates only a thin layer of the cell next to the glass, and in ATR spectroscopy.

**Waves in a conductor.** In a substance with electrical conductivity $\sigma_e$ the wave decays with depth; in good conductors the characteristic depth (skin effect) is $\delta = \sqrt{2/(\mu_0\sigma_e\omega)}$. For copper it is about $9\,\mathrm{mm}$ at $50\,\mathrm{Hz}$ and only about $2\,\mathrm{\mu m}$ at $1\,\mathrm{GHz}$; that is why a metal shield blocks microwaves and why metals reflect light well.

## Preveri se

? A laboratory report says: “The Poynting vector points towards the detector and has a magnitude of $20\,\mathrm{W/m^2}$.” What does this mean?
+ Energy flows towards the detector, and through every square metre perpendicular to the flow $20\,\mathrm{J}$ passes per second.
- The electric field points towards the detector and has a magnitude of $20\,\mathrm{V/m}$.
~ The electric field is perpendicular to the direction of propagation; the Poynting vector is not the field $\vec{E}$ but the energy flux density.
- The detector receives a total power of $20\,\mathrm{W}$.
~ The unit is $\mathrm{W/m^2}$; you get the total power only when you multiply by the area of the detector.
> $\vec{S} = \vec{E}\times\vec{B}/\mu_0$ points in the direction of energy transfer, and its magnitude is the power per unit area.

? Arrange the substances by their critical angle for total internal reflection against air, from smallest to largest: diamond ($n = 2.42$), glass ($n = 1.50$), water ($n = 1.33$).
- water, glass, diamond
~ A larger refractive index means a smaller $\sin\alpha_m = 1/n$, so a smaller critical angle; the order is reversed.
+ diamond, glass, water
- glass, diamond, water
~ The critical angle decreases with increasing $n$: diamond ($24.4^\circ$) has the smallest.
> $\alpha_m = \arcsin(1/n)$: diamond $24.4^\circ$, glass $41.8^\circ$, water $48.8^\circ$. The small critical angle is the reason why diamond “sparkles” so much.

? What happens to the intensity of a wave if the amplitude of the electric field doubles?
- It doubles.
~ Intensity is proportional to the square of the amplitude, $I = \tfrac12\varepsilon_0cE_0^2$.
- It stays the same, because the magnetic field halves.
~ The magnetic field also doubles, because $B_0 = E_0/c$.
+ It increases to four times its value.
> $I \propto E_0^2$, so $2^2 = 4$.

? A laser with a power of $1.0\,\mathrm{mW}$ has a beam with a diameter of $1.0\,\mathrm{mm}$. Approximately what is its intensity?
- $1.0\,\mathrm{W/m^2}$
~ You divided the power by $1\,\mathrm{m^2}$ instead of by the cross-section of the beam.
+ $1.3 \cdot 10^3\,\mathrm{W/m^2}$
- $3.2 \cdot 10^2\,\mathrm{W/m^2}$
~ You used the diameter instead of the radius in $\pi r^2$ ($\pi d^2$): the cross-section was four times too large.
> The cross-section is $\pi(0.5 \cdot 10^{-3})^2 \approx 7.85 \cdot 10^{-7}\,\mathrm{m^2}$, so $I \approx 10^{-3}/7.85 \cdot 10^{-7} \approx 1.27 \cdot 10^3\,\mathrm{W/m^2}$.

? Light falls at normal incidence from air on glass with $n = 1.50$. What fraction of the intensity is reflected?
- $20\,\%$
~ This is the amplitude reflection coefficient $r = 0.5/2.5$; the reflectance is its square.
- $50\,\%$
~ The difference between the refractive indices is not the fraction of light reflected; use the Fresnel formula.
+ $4\,\%$
> $R = ((1.50 - 1)/(1.50 + 1))^2 = 0.2^2 = 0.04$.

:::simboli
\vec{E} | electric field strength | | V/m
\vec{B} | magnetic flux density | | T
E | magnitude of the electric field | | V/m
B | magnitude of the magnetic field | B = \frac{E}{c} | T | in a plane wave
E_0 | amplitude of the electric field | | V/m
B_0 | amplitude of the magnetic field | B_0 = \frac{E_0}{c} | T
\mu_0 | magnetic constant (vacuum permeability) | | V\,s/(A\,m)
\varepsilon_0 | electric constant (vacuum permittivity) | | A\,s/(V\,m)
c | speed of light in empty space | c = \frac{1}{\sqrt{\mu_0\varepsilon_0}} | m/s
n | refractive index | n = \sqrt{\varepsilon_r\mu_r} | –
n_1, n_2 | refractive indices of the substances at the boundary | | –
n_0 | refractive index of air | | –
k | wavenumber | k = \frac{2\pi}{\lambda} | m^{-1}
\omega | angular frequency | \omega = ck | s^{-1}
z | position along the direction of propagation | | m
t | time | | s
\vec{e}_x, \vec{e}_y | unit vectors of the $x$ and $y$ axes | | –
\vec{k} | wave vector | | m^{-1}
w | energy density of the field | w = \frac{1}{2}\varepsilon_0E^2 + \frac{1}{2\mu_0}B^2 | J/m^3
\vec{S} | Poynting vector | \vec{S} = \frac{1}{\mu_0}\vec{E}\times\vec{B} | W/m^2
S | magnitude of the Poynting vector | | W/m^2
I | energy flux density (intensity) | I = \frac{1}{2}\varepsilon_0cE_0^2 | W/m^2
\vec{j} | electric current density | | A/m^2
V | region (volume) | | m^3
\vec{A} | surface (vector) | | m^2
p | radiation pressure | p = \frac{I}{c} | Pa | for reflection back $2I/c$
P | power | | W
d | beam diameter | | m
A | area of the sail | | m^2
F | force | F = pA | N
m | mass | | kg
\Delta v | change in speed | | m/s
\alpha | angle of incidence | | °
\alpha' | angle of reflection | | °
\beta | angle of refraction | | °
R | reflectance | R = \left(\frac{n_1 - n_2}{n_1 + n_2}\right)^2 | – | at normal incidence; in Task 2 $R$ is the radius of the body
\alpha_m | critical angle for total internal reflection | \sin\alpha_m = \frac{n_2}{n_1} | °
\alpha_B | Brewster's angle | \tan\alpha_B = \frac{n_2}{n_1} | °
\theta | angle of incidence on the end face of the fibre | | °
\theta_1 | angle between the ray and the axis in the core | | °
r_s, r_p | amplitude reflection coefficients for the s and p polarisations | | –
r | amplitude reflection coefficient | | – | $R = r^2$; in Task 2 $r$ is the distance to the Sun
\vec{H}, H | magnetic field strength | H = \frac{B}{\mu_0} | A/m | in a non-magnetic substance
\varepsilon_r | relative permittivity | | –
\mu_r | relative permeability | | –
:::
