---
izvirnik: a27f25ccce4b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During a gastroscopy the doctor sees the wall of the stomach through a flexible tube, even though the tube bends several times; a diver who looks obliquely upwards sees the surface of the water as a silvery mirror. Behind both is **total internal reflection**: light that comes from a denser substance and hits the boundary with a rarer one at a sufficiently oblique angle is completely reflected.

The microscope, the refractometer and the optical fibre all work by the laws of optics. We treat optics in two ways:

- **Geometrical optics** describes light by rays that are reflected and refracted; it holds when obstacles and apertures are much larger than the wavelength.
- **Wave optics** takes into account that light is a wave, and explains **interference** and **diffraction**, which limits the resolution of the microscope.

## Razlaga

It is tempting to imagine that light is just a bundle of straight rays and that the resolution of a microscope is limited only by how well the lenses are ground: with sufficiently perfect glass we would see arbitrarily fine details. The first part of this picture is very useful, and with it we explain refraction, total internal reflection and lenses. The second part is wrong; only the wave nature of light corrects it.

### Rays: refraction, reflection and lenses

**1. Refractive index.** In empty space light has the speed $c_0 = 3.00 \cdot 10^8\,\mathrm{m/s}$, and in a substance a smaller speed $c$. The **refractive index** of the substance is

$$n = \frac{c_0}{c} \ge 1.$$

For air $n \approx 1.00$, for water $1.33$, for ordinary glass about $1.5$. On passing into another substance the frequency does not change, but the wavelength in the substance shortens to $\lambda = \lambda_0/n$, where $\lambda_0$ is the wavelength in empty space.

:::premisli
Red light with a wavelength of $650\,\mathrm{nm}$ passes from air into water. Is it still red in the water?
---
Yes. The colour is determined by the frequency, and that does not change at the boundary. The wavelength in water does shorten to $650/1.33 \approx 489\,\mathrm{nm}$, but this is not “blue” light, because it has the unchanged frequency of red light.
:::

**2. The laws of reflection and refraction.** We measure angles from the **normal** (the perpendicular to the boundary surface). Let light fall on a smooth boundary between homogeneous isotropic substances with refractive indices $n_1$ and $n_2$. Then the incident, reflected and refracted rays lie in the same plane as the normal, the angle of reflection equals the angle of incidence, and the angle of refraction obeys the **law of refraction** (Snell's law):

$$n_1\sin\alpha = n_2\sin\beta.$$

*Derivation* (Huygens' principle): a plane wavefront hits the boundary obliquely. In the time $t$ in which one of its edges still travels $c_1t$ in the first substance to the boundary, the elementary wave from the other edge, which has already reached the boundary, spreads to $c_2t$ in the second substance. The two distances are shorter sides of right-angled triangles with a common hypotenuse $l$ on the boundary, so $c_1t = l\sin\alpha$ and $c_2t = l\sin\beta$. The quotient gives $\sin\alpha/\sin\beta = c_1/c_2 = n_2/n_1$.

On passing into an optically denser substance ($n_2 > n_1$) the ray is refracted **towards the normal**, and on passing into a rarer one **away from it**.

**3. Total internal reflection.** On passing from a denser into a rarer substance the angle of refraction reaches $90^\circ$ at the **critical angle**

$$\sin\alpha_m = \frac{n_2}{n_1}.$$

*Derivation:* for $n_1 > n_2$ we have $\sin\beta = (n_1/n_2)\sin\alpha > \sin\alpha$, so the angle of refraction reaches $90^\circ$ already at $\sin\alpha = n_2/n_1$. At larger angles of incidence we would need $\sin\beta > 1$; there is no refracted ray and the light is completely reflected. Total internal reflection is not reflection from a particularly smooth or mirror-like surface: it happens at a completely transparent boundary, but only on passing from an optically denser into an optically rarer substance. Optical fibres, the prisms in binoculars and refractometers work on this basis.

**4. Dispersion.** The refractive index depends on the wavelength; in glass it is larger for blue light than for red. This is why a prism splits white light into a spectrum and why a rainbow forms.

**5. Thin lenses.** A converging lens collects parallel rays at the **focus** at a distance $f$ (the **focal length**) behind the lens; a diverging lens spreads them as if they came from a virtual focus in front of it, so we assign it $f < 0$. Let the lens be thin (its thickness is negligible compared with $a$, $b$ and $f$), let there be the same substance on both sides of the lens, and let the rays make small angles with the axis (**paraxial rays**). If the object is at a distance $a$ in front of the lens, the image forms at a distance $b$ behind it, and the **lens equation** holds

$$\frac{1}{a} + \frac{1}{b} = \frac{1}{f}.$$

*Derivation* (converging lens, $a > f$): the ray through the centre of the lens goes straight on, so the similar triangles give $|y'|/y = b/a$. The ray parallel to the axis passes through the focus behind the lens; the triangles with their vertex at the focus give $|y'|/y = (b - f)/f$. From $b/a = (b - f)/f$ it follows that $bf = ab - af$, and dividing by $abf$ gives the lens equation.

If we get $b > 0$, the image is **real** (we can catch it on a screen) and inverted; if $b < 0$, the image is **virtual**, upright and on the same side as the object. The **magnification** is

$$M = \frac{y'}{y} = -\frac{b}{a},$$

a negative sign means an inverted image. The **power** of a lens is $1/f$, and its unit is the **dioptre**, $1\,\mathrm{dpt} = 1\,\mathrm{m^{-1}}$. The powers of thin lenses placed close together add up. The focal length is determined by the radii of curvature of the surfaces and the refractive index: $1/f = (n - 1)(1/r_1 + 1/r_2)$ for convex surfaces in air (we take a concave surface with a negative radius).

### Where rays are not enough: light as a wave

The ray picture does not tell us why a soap bubble becomes coloured or why two beams of light together can give darkness. For this we need waves.

**6. Light as a wave: interference.** When two **coherent** waves meet (with the same frequency and a constant phase difference, not polarised at right angles to each other), their fields add up. If the sources oscillate in phase, then where the path difference $\Delta$ is an integer multiple of the wavelength there is **constructive interference**, and where it is an odd number of half wavelengths there is **destructive interference**:

$$\Delta = m\lambda \;\;(\text{constructive}), \qquad \Delta = \left(m + \tfrac{1}{2}\right)\lambda \;\;(\text{destructive}), \qquad m = 0, \pm1, \pm2, \dots$$

**7. Two slits (Young's experiment).** We illuminate slits a distance $d$ apart with monochromatic light. At an angle $\theta$ the path difference is $d\sin\theta$, so the bright fringes are at

$$d\sin\theta = m\lambda.$$

*Derivation:* the screen is at a distance $L$; for $L \gg d$ the rays from the slits to the same point of the screen are almost parallel, so the path difference is the shorter side $d\sin\theta$ of a right-angled triangle with hypotenuse $d$. At small angles $y_m = L\tan\theta_m \approx L\sin\theta_m = m\lambda L/d$, so the fringes are evenly spaced at intervals of $\Delta y = \lambda L/d$.

**8. The diffraction grating.** A grating has many equally spaced slits with a **grating spacing** $d$ (e.g. $600$ slits per millimetre means $d = 1.67\,\mu\mathrm{m}$). The maxima are at the same angles as for two slits, $d\sin\theta = m\lambda$, but they are very narrow and bright. Since the angle of a maximum depends on $\lambda$, the grating splits light into a spectrum, which is why it is the heart of many spectrometers. The highest order is $m \le d/\lambda$, because $\sin\theta \le 1$.

**9. Interference in thin films.** Light reflected at the upper and lower surfaces of a thin film of thickness $h$ and refractive index $n$ interferes. At normal incidence the path difference is $2nh$, and on reflection from an optically denser substance the phase changes by an additional $\pi$, which corresponds to half a wavelength. For a film in air (a soap film) only one reflection has this jump, so the reflected light is strengthened at $2nh = (m + \tfrac{1}{2})\lambda_0$. For an anti-reflection coating on glass ($n_\mathrm{air} < n < n_\mathrm{glass}$) both reflections have it, so the reflected light is weakened at $2nh = (m + \tfrac{1}{2})\lambda_0$, and the thinnest coating has $h = \lambda_0/(4n)$. This is the origin of the colours of soap bubbles and oil slicks and of the anti-reflection coatings on lenses.

### Diffraction: a limit that no lens removes

Now we can correct the tempting picture from the beginning. Even a perfect lens has a finite aperture, and light is diffracted at every aperture.

**10. Diffraction.** Behind an obstacle or an aperture a wave is diffracted, that is, it also enters the geometrical shadow. For a slit of width $D$ the dark fringes are at $D\sin\theta = m\lambda$ ($m = \pm1, \pm2, \dots$); the central bright fringe has the angular half-width $\sin\theta \approx \lambda/D$. *Justification* of the first minimum: we divide the slit into two halves; at $D\sin\theta = \lambda$ every ray from the upper half has a partner in the lower half with a path difference of $\lambda/2$, so they cancel in pairs. For a circular aperture of diameter $D$ the first dark ring is at $\sin\theta \approx 1.22\,\lambda/D$. This angle is the **limit of resolution** (**Rayleigh criterion**: two points are still resolved when the central maximum of one lies at the first minimum of the other); two points that we see at a smaller angle cannot be resolved with the instrument.

:::premisli
Does a microscope resolve finer details with blue or with red light? Why?
---
With blue. The limiting angle is proportional to $\lambda/D$, so a shorter wavelength means a smaller limiting angle and the resolution of closer points. For the same reason an electron microscope, with its much shorter wavelength, resolves far finer details still.
:::

## Rešeni primeri

### Example 1 (easier)

A laser beam falls from air onto a water surface at an angle of $40^\circ$ to the normal. At what angle is it refracted? What is the critical angle for total internal reflection when light passes from water into air? The refractive index of water is $1.33$, that of air $1.00$.

**Podatki:** $\alpha = 40^\circ$, $n_1 = 1.00$ (air), $n_2 = 1.33$ (water)
**Iščemo:** the angle of refraction $\beta$ and the critical angle $\alpha_m$ on passing from water into air

:::formula
$n_1\sin\alpha = n_2\sin\beta$, $\sin\alpha_m = n_\mathrm{air}/n_\mathrm{water}$
:::

**Rešitev:**

1. From the law of refraction: $\sin\beta = 1.00 \cdot \sin 40^\circ/1.33 = 0.643/1.33 \approx 0.483$.
2. $\beta = \arcsin 0.483 \approx 28.9^\circ$. The angle is smaller than the angle of incidence because the ray is refracted towards the normal.
3. Critical angle: $\sin\alpha_m = 1.00/1.33 \approx 0.752$, so $\alpha_m \approx 48.8^\circ$; at this angle of incidence the angle of refraction is $90^\circ$, $\sin 90^\circ = 1$.
4. Answer: the beam is refracted in the water at an angle of approximately $28.9^\circ$; on passing from water into air total internal reflection occurs at angles of incidence above approximately $48.8^\circ$.

### Example 2

On an optical bench in the laboratory class we place an object $2.0\,\mathrm{cm}$ high $15\,\mathrm{cm}$ in front of a converging lens. The lens has a focal length of $10\,\mathrm{cm}$. Where does the image form, what is the magnification and what kind of image is it? What changes if we move the object to a distance of $6.0\,\mathrm{cm}$ in front of the lens?

**Podatki:** $y = 2.0\,\mathrm{cm}$, $a_1 = 15\,\mathrm{cm}$, $a_2 = 6.0\,\mathrm{cm}$, $f = 10\,\mathrm{cm}$ (converging lens)
**Iščemo:** the image distance $b$, the magnification $M$, the image height $y'$ and the kind of image for both positions of the object

:::formula
$\dfrac{1}{a} + \dfrac{1}{b} = \dfrac{1}{f}$, $M = -\dfrac{b}{a}$, $y' = My$
:::

**Rešitev:**

1. First position, from the lens equation: $1/b = 1/10 - 1/15 = 1/30\,\mathrm{cm^{-1}}$, so $b = 30\,\mathrm{cm}$; the image is behind the lens because the object is farther away than the focus.
2. $M = -30/15 = -2.0$, $y' = -2.0 \cdot 2.0\,\mathrm{cm} = -4.0\,\mathrm{cm}$. The image is real, inverted (negative magnification) and magnified twice.
3. Second position: $1/b = 1/10 - 1/6.0 = -1/15\,\mathrm{cm^{-1}}$, so $b = -15\,\mathrm{cm}$; $b$ is negative because the object is within the focal length.
4. $M = -(-15)/6.0 = 2.5$, $y' = 5.0\,\mathrm{cm}$. The image is virtual, upright, magnified $2.5$ times and lies $15\,\mathrm{cm}$ in front of the lens, on the side of the object. This is how a magnifying glass works.
5. Answer: in the first case a real inverted image forms $30\,\mathrm{cm}$ behind the lens and is $4.0\,\mathrm{cm}$ high; in the second a virtual upright image forms $15\,\mathrm{cm}$ in front of the lens and is $5.0\,\mathrm{cm}$ high.

### Example 3 (harder)

A green laser with a wavelength of $532\,\mathrm{nm}$ illuminates a diffraction grating with $600$ slits per millimetre at normal incidence. The screen is $1.00\,\mathrm{m}$ behind the grating and parallel to it. At what angles are the first-order and second-order maxima, and how far from the central spot are they on the screen? How many orders can we observe at most on each side? Then we replace the green laser with a red one, and the first-order maximum on the screen is $0.410\,\mathrm{m}$ from the central spot. What is the wavelength of the red laser, and how many orders of the red light do we see?

**Podatki:** $\lambda = 532\,\mathrm{nm} = 5.32 \cdot 10^{-7}\,\mathrm{m}$, $600$ slits per $\mathrm{mm}$, $L = 1.00\,\mathrm{m}$, normal incidence, red light: $y_1' = 0.410\,\mathrm{m}$
**Iščemo:** the angles $\theta_1$, $\theta_2$, the distances $y_1$, $y_2$ on the screen, the highest order $m_{\max}$; the wavelength $\lambda'$ of the red light and its highest order

:::formula
$d\sin\theta_m = m\lambda$, $y_m = L\tan\theta_m$, $m_{\max} \le d/\lambda$
:::

**Rešitev:**

1. Grating spacing: $d = 1\,\mathrm{mm}/600 \approx 1.667 \cdot 10^{-6}\,\mathrm{m}$, because there are $600$ equally spaced slits per millimetre.
2. First order: $\sin\theta_1 = 5.32 \cdot 10^{-7}/1.667 \cdot 10^{-6} \approx 0.319$, $\theta_1 \approx 18.6^\circ$.
3. Second order: $\sin\theta_2 = 0.638$, $\theta_2 \approx 39.7^\circ$; the sine is twice as large because $m = 2$, but the angle itself is not twice as large.
4. Distances: $y_1 = 1.00\,\mathrm{m} \cdot \tan 18.6^\circ \approx 0.337\,\mathrm{m}$, $y_2 = 1.00\,\mathrm{m} \cdot \tan 39.67^\circ \approx 0.829\,\mathrm{m}$. Since the angle is not small, we must not use the approximation $y = m\lambda L/d$ here.
5. Highest order: $d/\lambda = 1.667 \cdot 10^{-6}/5.32 \cdot 10^{-7} \approx 3.13$, so $m_{\max} = 3$ (angle $\theta_3 \approx 73.3^\circ$).
6. The reverse problem for the red light: from the distance first the angle, $\tan\theta_1' = 0.410/1.00$, $\theta_1' \approx 22.3^\circ$, because the screen is perpendicular to the direction of the central spot.
7. $\lambda' = d\sin\theta_1' = 1.667 \cdot 10^{-6} \cdot 0.3794\,\mathrm{m} \approx 6.32 \cdot 10^{-7}\,\mathrm{m} = 632\,\mathrm{nm}$, because $m = 1$.
8. $d/\lambda' = 1.667 \cdot 10^{-6}/6.32 \cdot 10^{-7} \approx 2.64$, so the red light gives only two orders on each side; a third would require $\sin\theta > 1$.
9. Answer: the first-order and second-order maxima of the green light are at angles of approximately $18.6^\circ$ and $39.7^\circ$, on the screen $33.7\,\mathrm{cm}$ and $82.9\,\mathrm{cm}$ from the central spot; on each side we observe at most three orders (on a sufficiently large screen). The red laser has a wavelength of about $632\,\mathrm{nm}$ and gives only two orders.

### Example 4: your turn

In daylight the pupil of the eye has a diameter of $3.0\,\mathrm{mm}$. The eye is most sensitive to light with a wavelength of $550\,\mathrm{nm}$. What is the diffraction limit of resolution of the eye, and from what greatest distance can we still resolve two points that are $1.0\,\mathrm{mm}$ apart?

**Podatki:** $D = 3.0\,\mathrm{mm} = 3.0 \cdot 10^{-3}\,\mathrm{m}$, $\lambda = 550\,\mathrm{nm} = 5.50 \cdot 10^{-7}\,\mathrm{m}$, separation of the points $s = 1.0\,\mathrm{mm} = 1.0 \cdot 10^{-3}\,\mathrm{m}$
**Iščemo:** the limiting angle $\theta$, the greatest distance $L$

:::formula
$\sin\theta \approx 1.22\,\lambda/D$, at small angles $s \approx L\theta$
:::

**Rešitev:**

1. Limiting angle: $\theta \approx 1.22 \cdot 5.50 \cdot 10^{-7}/3.0 \cdot 10^{-3} \approx 2.24 \cdot 10^{-4}\,\mathrm{rad}$, because diffraction at the circular aperture of the pupil smears every point into a small disc.
2. The angle is so small that $\sin\theta \approx \tan\theta \approx \theta$ in radians, so $s \approx L\theta$ holds.
3. Now calculate the greatest distance $L$ yourself.

:::premisli
From what distance can you still resolve points that are $1.0\,\mathrm{mm}$ apart?
---
$L = s/\theta = 1.0 \cdot 10^{-3}/2.24 \cdot 10^{-4}\,\mathrm{m} \approx 4.5\,\mathrm{m}$. From a greater distance the small discs of the two points overlap and we see just one point. In reality the eye is somewhat worse because of the defects of the lens and the density of the cones.
:::

## Pogoste napake

- **The angle from the surface instead of from the normal.** First subtract the angle between the ray and the surface from $90^\circ$.
- **Total internal reflection in the wrong direction.** It is possible only on passing into an optically rarer substance.
- **Signs for lenses.** A diverging lens has $f < 0$, a virtual image $b < 0$.
- **Dioptres and centimetres.** $f$ must be in **metres**: $f = 25\,\mathrm{cm}$ means $4\,\mathrm{dpt}$.
- **The small-angle approximation for a grating.** $\Delta y = \lambda L/d$ holds only at small angles; for a grating calculate with $\sin$ and $\tan$.
- **Diffraction maxima for a single slit.** For a single slit $D\sin\theta = m\lambda$ gives the **dark** fringes, for a grating $d\sin\theta = m\lambda$ gives the **bright** ones.

## Povzetek

- $n = c_0/c$, $\lambda = \lambda_0/n$; law of refraction $n_1\sin\alpha = n_2\sin\beta$; critical angle $\sin\alpha_m = n_2/n_1$ ($n_1 > n_2$).
- Lens: $1/a + 1/b = 1/f$, $M = -b/a$; $b < 0$ virtual image, $f < 0$ diverging lens; power $1/f$ in dioptres.
- Interference: constructive at a path difference of $m\lambda$, destructive at $(m + \tfrac{1}{2})\lambda$.
- Two slits and a grating: $d\sin\theta = m\lambda$; two slits at small angles $\Delta y = \lambda L/d$.
- Diffraction at a slit: dark fringes at $D\sin\theta = m\lambda$; circular aperture: limit of resolution $\sin\theta \approx 1.22\lambda/D$.

## Za izpit

You must be able to state:

- the law of refraction with all its conditions and its derivation from Huygens' principle (or from Fermat's principle in the section “More precisely”);
- the condition for total internal reflection ($n_1 > n_2$) and the derivation of the critical angle;
- the thin lens equation with its conditions and sign convention, its derivation from two characteristic rays, and the magnification $M = -b/a$;
- the conditions for interference, the derivation of $d\sin\theta = m\lambda$, $\Delta y = \lambda L/d$ and $m_{\max} \le d/\lambda$, and the condition for a thin film with a phase jump;
- diffraction at a slit (the first minimum) and the Rayleigh criterion $\sin\theta \approx 1.22\,\lambda/D$.

### Problem 1

An optical fibre has a core with a refractive index of $1.48$ and a cladding with a refractive index of $1.46$. What is the critical angle at the core–cladding boundary? What is the largest angle to the axis at which a ray from air may fall on the flat end face of the fibre and remain trapped in the core? In a fibre $1.00\,\mathrm{km}$ long, how much later than a ray along the axis does the most oblique trapped ray arrive? $c_0 = 3.00 \cdot 10^8\,\mathrm{m/s}$.

**Rešitev:**

1. Critical angle: $\sin\alpha_m = 1.46/1.48 \approx 0.9865$, $\alpha_m \approx 80.6^\circ$; total internal reflection is possible because the core is optically denser.
2. The normal to the cladding is perpendicular to the axis, so a trapped ray makes an angle of at most $\gamma = 90^\circ - \alpha_m \approx 9.4^\circ$ with the axis.
3. Refraction at the end face: $1.00 \cdot \sin\theta_0 = n_1\sin\gamma = n_1\cos\alpha_m = n_1\sqrt{1 - (n_2/n_1)^2} = \sqrt{n_1^2 - n_2^2}$.
4. $\sin\theta_0 = \sqrt{1.48^2 - 1.46^2} = \sqrt{0.0588} \approx 0.242$, so $\theta_0 \approx 14.0^\circ$.
5. The axial ray travels with the speed $c_0/n_1$: $t_0 = Ln_1/c_0 = 1000 \cdot 1.48/3.00 \cdot 10^8\,\mathrm{s} \approx 4.93 \cdot 10^{-6}\,\mathrm{s}$.
6. The most oblique ray travels the path $L/\cos\gamma = L/\sin\alpha_m = Ln_1/n_2$, so $t_1 = t_0n_1/n_2 = 4.933 \cdot 10^{-6} \cdot 1.48/1.46\,\mathrm{s} \approx 5.00 \cdot 10^{-6}\,\mathrm{s}$.
7. Delay: $\Delta t = t_0(n_1/n_2 - 1) = 4.933 \cdot 10^{-6} \cdot 0.0137\,\mathrm{s} \approx 6.8 \cdot 10^{-8}\,\mathrm{s}$.
8. Answer: the critical angle is about $80.6^\circ$, the ray must fall at an angle of at most about $14.0^\circ$ to the axis, and after $1\,\mathrm{km}$ the most oblique trapped ray lags by about $68\,\mathrm{ns}$; this is why a short pulse spreads out along the fibre.

### Problem 2

State the thin lens equation precisely with all its conditions and sign convention, and derive it for a converging lens and a real image. Derive the magnification. Justify whether a diverging lens can give a real image of a real object.

**Rešitev:**

1. Conditions: the lens is thin, the rays are paraxial, and there is the same substance on both sides. Signs: $a > 0$ for an object in front of the lens; $b > 0$ for a real image behind the lens, $b < 0$ for a virtual image in front of it; $f > 0$ for a converging lens, $f < 0$ for a diverging one.
2. An object of height $y$ stands at a distance $a > f$, and an image of height $|y'|$ forms at a distance $b$. The ray through the centre is not refracted, so the similar triangles give $|y'|/y = b/a$.
3. The ray parallel to the axis hits the lens at height $y$ and passes through the focus behind the lens; the similar right-angled triangles with shorter sides $f$, $y$ and $b - f$, $|y'|$ give $|y'|/y = (b - f)/f$.
4. We equate: $b/a = (b - f)/f$, so $bf = ab - af$; dividing by $abf$ gives $1/a + 1/b = 1/f$.
5. Magnification: a real image is inverted, so $y'$ is negative and $M = y'/y = -b/a$; for virtual images and diverging lenses the same procedure with the sign convention gives the same equations.
6. Diverging lens: $f < 0$ and $a > 0$, so $1/b = 1/f - 1/a < 0$ and $b < 0$ for every $a$. Since $1/|b| = 1/|f| + 1/a > 1/a$, we have $|b| < a$ and $0 < M < 1$.
7. Answer: no; a diverging lens always gives a virtual, upright and diminished image of a real object, between the object and the lens.

## Drugače: Na sliki

Refraction at the air–water boundary (the normal is the vertical line):

:::risba skica
opis: A horizontal water surface separates air with a refractive index of 1.00 above from water with a refractive index of 1.33 below. A ray falls from the air from the left at an angle of 40° to the vertical normal and is refracted in the water towards the normal, at an angle of 28.9°.
območje: -4; -3,4 .. 4; 3,2
pravokotnik: -4; -3,4 .. 4; 0 | ozadje
črta: -4; 0 -> 4; 0 | debelo
črta: 0; -3,2 -> 0; 3 | črtkano siva
puščica: -1,93; 2,3 -> 0; 0 | | | oranžna
puščica: 0; 0 -> 1,45; -2,63 | | | oranžna
napis: -0,55; 1,6 | 40° | nad
napis: 0,7; -3 | 28,9°
napis: 2,4; 1,8 | air, n = 1.00
napis: 2,6; -1 | water, n = 1.33
napis: -2,9; 0,3 | surface | nad
napis: 0,2; 2,8 | normal | desno | siva
:::

The image formed by a lens is at the intersection of the ray parallel to the axis and the ray through the centre; for $a < f$ only their backward extensions intersect.

## Drugače: Uporaba v stroki

**Refractometry.** A refractometer measures the critical angle of total internal reflection between a prism and the sample; since the refractive index increases with concentration, it shows the mass fraction of sugar directly.

**Optical fibres.** Total internal reflection guides light for kilometres and carries the image in endoscopes; the delay from Problem 1 limits the transmission speed.

**Anti-reflection coatings.** A coating of $\mathrm{MgF_2}$ ($n = 1.38$) with a thickness of $h = \lambda_0/(4n) \approx 550\,\mathrm{nm}/(4 \cdot 1.38) \approx 100\,\mathrm{nm}$ on lenses almost eliminates the reflection of green light.

**The resolution of a microscope.** Because of diffraction a light microscope does not resolve details below about $0.2\,\mu\mathrm{m}$; we can see viruses only with an electron microscope.

## Drugače: Bolj natančno

**The law of refraction from Fermat's principle.** Light chooses the path with a stationary time. A ray goes from point $A$ at height $h_1$ above the boundary to point $B$ at depth $h_2$, a horizontal distance $D$ away; if it crosses the boundary at $x$, the time is

$$t(x) = \frac{n_1\sqrt{h_1^2 + x^2}}{c_0} + \frac{n_2\sqrt{h_2^2 + (D - x)^2}}{c_0}.$$

The condition $t'(x) = 0$ gives $n_1\,x/\sqrt{h_1^2 + x^2} = n_2\,(D - x)/\sqrt{h_2^2 + (D - x)^2}$, which is exactly $n_1\sin\alpha = n_2\sin\beta$.

**Intensity for two slits.** Fields with a phase difference $\delta = 2\pi d\sin\theta/\lambda$ give the amplitude $2E_0\cos(\delta/2)$, and the intensity is proportional to the square of the amplitude:

$$j(\theta) = 4j_1\cos^2\!\left(\frac{\pi d\sin\theta}{\lambda}\right).$$

For a grating with $N$ slits the principal maxima are $N^2$ times brighter and only about $\lambda/(Nd)$ wide, so the grating has a **resolving power** $\lambda/\Delta\lambda = mN$.

## Preveri se

? What is the critical angle for total internal reflection when light passes from glass with a refractive index of $1.50$ into air?
- $48.8^\circ$
~ This is $\arcsin 0.752$, the critical angle for water with $n = 1.33$; you took the refractive index of water instead of that of glass.
+ $41.8^\circ$
- $56.3^\circ$
~ This is $\arctan 1.50$; at the critical angle $\sin\alpha_m = n_2/n_1$ holds, not the tangent.
> $\sin\alpha_m = 1.00/1.50 = 0.667$, so $\alpha_m \approx 41.8^\circ$.

? An object is $40\,\mathrm{cm}$ in front of a converging lens with a focal length of $20\,\mathrm{cm}$. What is the image like?
+ Real, inverted, the same size, $40\,\mathrm{cm}$ behind the lens.
- Virtual, upright, magnified twice, $20\,\mathrm{cm}$ in front of the lens.
~ A virtual image forms only when the object is within the focal length ($a < f$); here $a = 2f$.
- Real, inverted, half the size, $20\,\mathrm{cm}$ behind the lens.
~ You are assuming that the image forms at the focus; only the image of a very distant object forms there. The lens equation gives $b = 40\,\mathrm{cm}$.
> $1/b = 1/20 - 1/40 = 1/40$, so $b = 40\,\mathrm{cm}$ and $M = -40/40 = -1$.

? In a two-slit experiment we double the distance between the slits. What happens to the spacing of the bright fringes on the screen?
- It doubles.
~ You mixed up the proportionality: with a larger slit separation the same path difference $\lambda$ is reached at a smaller angle, so the fringes are closer together.
- It stays the same.
~ The path difference $d\sin\theta$ depends on the slit separation, so the angles of the maxima also change.
+ It is halved.
> $\Delta y = \lambda L/d$ is inversely proportional to $d$.

? What is the power of a converging lens with a focal length of $25\,\mathrm{cm}$?
- $0.04\,\mathrm{dpt}$
~ This is $1/25$ with centimetres; a dioptre is $\mathrm{m^{-1}}$, so $f$ must be in metres.
- $25\,\mathrm{dpt}$
~ The power is not the focal length but its reciprocal in metres.
+ $4\,\mathrm{dpt}$
> The power is $1/f$ with $f$ in metres: $1/0.25\,\mathrm{m} = 4\,\mathrm{m^{-1}} = 4\,\mathrm{dpt}$.

? For which passage of light is total internal reflection possible?
- From air into glass
~ On passing into an optically denser substance the ray is refracted towards the normal, so the angle of refraction is always smaller than $90^\circ$ and a refracted ray always exists.
+ From water into air
- For every passage, if the angle of incidence is large enough
~ You are assuming that a large enough angle of incidence is always sufficient; the critical angle exists only if $n_2/n_1 < 1$; on passing into a denser substance the equation $\sin\alpha_m = n_2/n_1$ has no solution.
> Total internal reflection is possible only on passing from an optically denser into a rarer substance, here at angles of incidence above $48.8^\circ$.

:::simboli
n | refractive index of the substance | n = \frac{c_0}{c} | – | air 1.00, water 1.33, glass about 1.5
n_1 | refractive index of the substance from which the light comes | | –
n_2 | refractive index of the substance into which the light passes | | –
n_\mathrm{air} | refractive index of air | | – | 1{,}00
n_\mathrm{water} | refractive index of water | | – | 1{,}33
c_0 | speed of light in empty space | | m/s | 3{,}00 · 10⁸ m/s
c | speed of light in the substance | c = \frac{c_0}{n} | m/s
\alpha | angle of incidence | | ° | measured from the normal to the boundary
\beta | angle of refraction | | ° | measured from the normal to the boundary
\alpha_m | critical angle of total internal reflection | \sin\alpha_m = \frac{n_2}{n_1} | ° | only on passing into an optically rarer substance
a | distance of the object from the lens | | m
b | distance of the image from the lens | | m | b < 0: virtual image
f | focal length of the lens | | m | diverging lens: f < 0
M | magnification of the image | M = \frac{y'}{y} = -\frac{b}{a} | – | negative: the image is inverted
y | height of the object | | m
y' | height of the image | y' = My | m | negative: the image is inverted
m | order of the maximum (interference order) | | – | m = 0, ±1, ±2, …
m_{\max} | highest order of the maximum | m_{\max} \le \frac{d}{\lambda} | –
\lambda | wavelength of the light | \lambda = \frac{\lambda_0}{n} | m | shorter in a substance than in empty space
\lambda_0 | wavelength of the light in empty space | | m
d | distance between the slits (grating spacing) | | m
\theta | diffraction angle (direction towards the fringe) | | °
\theta_m | angle of the maximum of order m | d\sin\theta_m = m\lambda | °
y_m | distance of the m-th fringe from the centre of the screen | y_m = L\tan\theta_m | m
L | distance to the screen | | m
t | travel time of the light | | s
x | place where the ray crosses the boundary | | m
h_1 | height of point A above the boundary | | m
h_2 | depth of point B below the boundary | | m
D | horizontal distance between points A and B | | m | in diffraction, the width of the slit or the diameter of the aperture
j | intensity of the light | | W/m^2
j_1 | intensity of the light from one slit | | W/m^2
s | distance between the points that we resolve | s \approx L\theta | m
h | thickness of the thin film | | m
:::
