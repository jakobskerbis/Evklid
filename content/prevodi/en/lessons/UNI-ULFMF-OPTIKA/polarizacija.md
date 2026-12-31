---
izvirnik: adb8384d3716
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take two polarising films (or two pairs of polarising sunglasses) and rotate them so that you see nothing through the pair. Now slip a third film between them, rotated by $45^\circ$. Will it be brighter or darker behind the trio than behind the pair?

Most people guess “even darker”, since every filter takes away some light. In fact it **gets brighter** behind the trio: one eighth of the incident light passes through, where before there was none. A filter that on its own only weakens light has opened the way for it. This puzzle is the heart of the lesson: a polariser does not “cut” light but **projects** its electric field onto its own direction. Once you understand this, you can calculate how much light a chain of filters transmits, at what angle to look at a water surface to avoid glare, and how to choose the number of filters for the greatest efficiency, a typical optimisation question in optics exams.

## Razlaga

We build it up part by part. After each part there is a **Check** line: a short question with an answer that tells you whether you have understood the part.

### 1. Polarisation is the direction of the electric field

Light is a transverse electromagnetic wave: the electric field $\vec{E}$ oscillates perpendicular to the direction of propagation, and the magnetic field perpendicular to both. To describe polarisation, $\vec{E}$ is enough.

**Definition.** Light is **linearly polarised** if $\vec{E}$ at a given point oscillates along the same line all the time. The plane containing the direction of $\vec{E}$ and the direction of propagation is called the **plane of polarisation** (some older textbooks tie it to the direction of $\vec{B}$, so check the convention in your source).

**Definition.** **Unpolarised** (natural) light is a mixture of wave packets with random and rapidly changing directions of $\vec{E}$; no direction perpendicular to the ray is preferred. The light of the Sun, a light bulb and a candle is like this.

In between is **partially polarised** light: a mixture of unpolarised and linearly polarised light. We define its **degree of polarisation** as

$$P = \frac{I_{max} - I_{min}}{I_{max} + I_{min}},$$

where $I_{max}$ and $I_{min}$ are the largest and the smallest intensity behind a rotating polariser. For unpolarised light $P = 0$, for linearly polarised light $P = 1$.

The intensity $I$ (the energy flux density of the light) is proportional to the square of the field amplitude: $I \propto E_0^2$. This is the key to everything that follows.

**Check.** Does sound in air have polarisation too? No. Sound in a gas is a longitudinal wave: the matter oscillates in the direction of propagation, so there is no perpendicular direction that we could select.

### 2. The polariser and Malus's law

**Definition.** A **linear polariser** is a device that transmits the component of $\vec{E}$ along its **transmission axis** and suppresses the perpendicular component. A dichroic film achieves this with long molecules in which electrons can oscillate in only one direction and absorb that component of the field.

**Theorem (Malus's law).** Linearly polarised light with intensity $I_0$ is incident on an ideal polariser, and its direction of polarisation makes an angle $\theta$ with the transmission axis. Then the intensity of the transmitted light is

$$I = I_0\cos^2\theta,$$

and the transmitted light is polarised along the transmission axis.

**Derivation.** We resolve the amplitude $E_0$ into the component along the axis, $E_0\cos\theta$, and the perpendicular one, $E_0\sin\theta$. The polariser transmits only the first. Since $I \propto E^2$, we have $I/I_0 = (E_0\cos\theta)^2/E_0^2 = \cos^2\theta$.

**Corollary (unpolarised light).** For unpolarised light with intensity $I_0$, an ideal polariser transmits $I_0/2$ in every position. This is because the angle $\theta$ is random and uniformly distributed, and the average of $\cos^2\theta$ over the whole circle is $\tfrac{1}{2}$, since $\cos^2\theta = \tfrac12(1 + \cos 2\theta)$ and the term $\cos 2\theta$ averages out to zero.

**Check.** Linearly polarised light falls on a polariser at an angle $\theta = 90^\circ$. How much is transmitted? Nothing, because $\cos 90^\circ = 0$; we then speak of **crossed** polarisers.

Now the puzzle from the introduction is solved. The first polariser transmits $I_0/2$. The middle one, rotated by $45^\circ$, transmits $\tfrac12 I_0\cos^2 45^\circ = I_0/4$, and the light is now polarised at $45^\circ$. The last one is again rotated by $45^\circ$ relative to this direction and transmits $I_0/8$. The middle filter did not add light; it changed its direction of polarisation.

:::premisli
Between crossed polarisers you insert a third one, but with its axis parallel to the first. Does it get brighter behind the trio?
---
No. The middle polariser is parallel to the first, so it transmits all the light and does not change its direction ($\cos^2 0^\circ = 1$). The last one is still perpendicular to this direction and transmits nothing. It gets brighter only if the middle one is parallel neither to the first nor to the last.
:::

### 3. Polarisation by reflection and Brewster's angle

The glare from a water surface is partially polarised. Why?

For reflection we resolve $\vec{E}$ into two components: **s** (perpendicular to the plane of incidence, parallel to the surface) and **p** (in the plane of incidence). These two components are reflected with different strengths. For a boundary at which light from a medium with refractive index $n_1$ is incident on a medium with $n_2$ (angle of incidence $\theta_1$, angle of refraction $\theta_2$, $n_1\sin\theta_1 = n_2\sin\theta_2$), the Fresnel equations give the amplitude ratios

$$r_s = -\frac{\sin(\theta_1 - \theta_2)}{\sin(\theta_1 + \theta_2)},$$

$$r_p = \frac{\tan(\theta_1 - \theta_2)}{\tan(\theta_1 + \theta_2)}.$$

The sign depends on the convention for the field directions; the reflectance (the fraction of the intensity that is reflected) is $R_s = r_s^2$ and $R_p = r_p^2$ respectively.

**Theorem (Brewster's angle).** When light from a medium with $n_1$ is incident on a medium with $n_2$ at the angle $\theta_B$ for which

$$\tan\theta_B = \frac{n_2}{n_1},$$

the p-component is not reflected at all; the reflected light is completely s-polarised. At this angle the reflected and refracted rays are perpendicular: $\theta_B + \theta_2 = 90^\circ$.

**Proof.** The denominator $\tan(\theta_1 + \theta_2)$ in $r_p$ becomes infinite when $\theta_1 + \theta_2 = 90^\circ$; then $r_p = 0$, while the numerator is not zero, because $\theta_1 \ne \theta_2$. From $\theta_2 = 90^\circ - \theta_1$ we get $\sin\theta_2 = \cos\theta_1$, so the law of refraction gives $n_1\sin\theta_1 = n_2\cos\theta_1$, that is $\tan\theta_1 = n_2/n_1$.

The physical picture without the Fresnel equations: the refracted light sets electrons in the second medium oscillating; these are tiny dipoles and radiate the reflected light. A dipole does not radiate along its own axis. For p-polarisation the electrons oscillate perpendicular to the refracted ray, in the plane of incidence; if the reflected ray is perpendicular to the refracted one, it points exactly along the axis of these dipoles and there is no p-light.

**Check.** Does Brewster's angle also exist for light passing from glass into air? Yes: $\tan\theta_B = 1/n$, which is less than the critical angle for total internal reflection, so the angle exists (for $n = 1.5$ about $33.7^\circ$).

:::premisli
You are looking at a calm lake through polarising glasses whose transmission axis is vertical. Why does the reflection of the Sun almost disappear when the Sun is low, but much less at midday in summer?
---
The reflected light is s-polarised, that is horizontally, and the vertical polariser suppresses it. But it is completely s-polarised only near Brewster's angle (for water about $53^\circ$ from the vertical, with the Sun about $37^\circ$ above the horizon). When the Sun is high, the angle of incidence is small, both components are reflected almost equally and the reflection is almost unpolarised. Right at the horizon (very oblique incidence) too, both components are reflected almost completely, so the glasses weaken the reflection most around Brewster's angle, not when the Sun is at its lowest.
:::

### 4. Two more ways to polarised light

**Scattering.** Air molecules scatter sunlight like dipoles. Light scattered perpendicular to the incident ray is almost linearly polarised, so the blue sky $90^\circ$ away from the Sun is noticeably darker through a polariser in one position of the filter.

**Birefringence.** In some crystals (calcite, quartz) the refractive index depends on the direction of polarisation: the ray splits into two with perpendicular polarisations. This is the basis of wave plates, which change linear polarisation into circular polarisation (more in the section “More precisely”).

## Rešeni primeri

### Example 1 (easier)

Unpolarised light with intensity $400\,\mathrm{W/m^2}$ is incident on two ideal polarisers. The transmission axes make an angle of $30^\circ$. What is the intensity behind the second polariser? What would it be at an angle of $60^\circ$?

**Podatki:** $I_0 = 400\,\mathrm{W/m^2}$ (unpolarised), $\theta = 30^\circ$, then $\theta' = 60^\circ$
**Iščemo:** $I_2$ and $I_2'$

:::formula
First polariser: $I_1 = I_0/2$. Second: $I_2 = I_1\cos^2\theta$.
:::

**Rešitev:**

1. The incident light is unpolarised, so no angle appears for the first polariser: $I_1 = 400/2\,\mathrm{W/m^2} = 200\,\mathrm{W/m^2}$.
2. Behind the first polariser the light is linearly polarised, so Malus's law holds for the second: $I_2 = 200\,\mathrm{W/m^2} \cdot \cos^2 30^\circ = 200 \cdot 0.75\,\mathrm{W/m^2} = 150\,\mathrm{W/m^2}$.
3. At $60^\circ$: $I_2' = 200 \cdot 0.25\,\mathrm{W/m^2} = 50\,\mathrm{W/m^2}$. The angle has doubled, but the transmitted light has fallen to one third, because the law is not linear in the angle.
4. Answer: behind the pair the intensity is $150\,\mathrm{W/m^2}$, and at an angle of $60^\circ$ it is $50\,\mathrm{W/m^2}$.

### Example 2

A photographer wants to remove the reflection from a water surface ($n_v = 1.33$) and from shop-window glass ($n_s = 1.52$). At what angle of incidence is the reflected light completely polarised in each case, and what is the angle of refraction then? How must the transmission axis of the polarising filter be oriented?

**Podatki:** $n_1 = 1.00$ (air), $n_v = 1.33$, $n_s = 1.52$
**Iščemo:** Brewster's angles $\theta_B$, the angles of refraction $\theta_2$, the direction of the transmission axis

:::formula
$\tan\theta_B = \dfrac{n_2}{n_1}$, $\theta_2 = 90^\circ - \theta_B$
:::

**Rešitev:**

1. Water: $\tan\theta_B = 1.33$, so $\theta_B \approx 53.1^\circ$.
2. At Brewster's angle the reflected and refracted rays are perpendicular, so $\theta_2 = 90^\circ - 53.1^\circ = 36.9^\circ$. Check with the law of refraction: $\sin 53.1^\circ/\sin 36.9^\circ \approx 0.800/0.600 \approx 1.33$. ✓
3. Glass: $\tan\theta_B = 1.52$, so $\theta_B \approx 56.7^\circ$ and $\theta_2 \approx 33.3^\circ$. A larger refractive index gives a larger Brewster's angle.
4. The reflected light is s-polarised (parallel to the water surface or the glass), so the transmission axis of the filter must be perpendicular to it, that is in the plane of incidence.
5. Answer: water $\theta_B \approx 53.1^\circ$ ($\theta_2 \approx 36.9^\circ$), glass $\theta_B \approx 56.7^\circ$ ($\theta_2 \approx 33.3^\circ$); the transmission axis of the filter must lie in the plane of incidence, so vertically for a horizontal surface.

### Example 3 (harder)

Unpolarised light with $I_0 = 600\,\mathrm{W/m^2}$ is incident on two crossed ideal polarisers. (a) Between them you insert one polariser rotated by an angle $\theta$ relative to the first. For which $\theta$ is the transmitted intensity largest, and what is it? What is it at $\theta = 30^\circ$? (b) Instead of one, you insert $N - 1$ polarisers so that the direction of the axis changes from the first to the last in $N$ equal steps. What is the smallest $N$ for which you get at least $40\,\%$ of the incident intensity behind the last polariser? What does the transmitted fraction approach when $N$ becomes very large?

**Podatki:** $I_0 = 600\,\mathrm{W/m^2}$ (unpolarised), the first and last polarisers perpendicular ($90^\circ$), ideal polarisers, target $I \ge 0.40\,I_0 = 240\,\mathrm{W/m^2}$
**Iščemo:** the optimal $\theta$ and $I_{max}$; $I(30^\circ)$; the smallest $N$; the limit as $N \to \infty$

:::formula
One in between: $I(\theta) = \dfrac{I_0}{2}\cos^2\theta\,\sin^2\theta = \dfrac{I_0}{8}\sin^2 2\theta$. $N$ steps of $90^\circ/N$: $I_N = \dfrac{I_0}{2}\cos^{2N}\dfrac{90^\circ}{N}$.
:::

**Rešitev:**

1. Behind the first polariser the intensity is $I_0/2 = 300\,\mathrm{W/m^2}$. The one in between is rotated by $\theta$, and the last is rotated by $90^\circ - \theta$ relative to it, so $I(\theta) = \tfrac{I_0}{2}\cos^2\theta\cos^2(90^\circ - \theta) = \tfrac{I_0}{2}\cos^2\theta\sin^2\theta$.
2. With $\sin\theta\cos\theta = \tfrac12\sin 2\theta$ we get $I(\theta) = \tfrac{I_0}{8}\sin^2 2\theta$. This expression is largest when $\sin 2\theta = \pm 1$, that is at $\theta = 45^\circ$ (or $135^\circ$): $I_{max} = 600/8\,\mathrm{W/m^2} = 75\,\mathrm{W/m^2}$.
3. At $\theta = 30^\circ$: $\sin^2 60^\circ = 0.75$, so $I = 75 \cdot 0.75\,\mathrm{W/m^2} \approx 56.3\,\mathrm{W/m^2}$, which is noticeably less than the optimum.
4. With $N$ equal steps each rotation is $90^\circ/N$; each of the $N$ polarisers after the first transmits the fraction $\cos^2(90^\circ/N)$, so $I_N = \tfrac{I_0}{2}\cos^{2N}(90^\circ/N)$. Equal steps are optimal, which generalises the result from (a).
5. The condition $I_N \ge 0.40\,I_0$ is $\cos^{2N}(90^\circ/N) \ge 0.80$. For $N = 11$: $\cos^2(8.18^\circ) \approx 0.97975$ and $0.97975^{11} \approx 0.7985$, so $I_{11} \approx 239.5\,\mathrm{W/m^2}$, slightly too little.
6. For $N = 12$: $\cos^2 7.5^\circ \approx 0.98296$ and $0.98296^{12} \approx 0.8137$, so $I_{12} \approx 244.1\,\mathrm{W/m^2}$. ✓
7. For large $N$ we have $\cos^2 x \approx 1 - x^2$ (the angle $x$ in radians), so $\cos^{2N}\tfrac{\pi}{2N} \approx \left(1 - \tfrac{\pi^2}{4N^2}\right)^N \approx 1 - \tfrac{\pi^2}{4N}$, which tends to $1$. The transmitted intensity tends to $\tfrac{I_0}{2}$: a chain of ideal polarisers rotates the polarisation almost without losses.
8. Answer: one polariser in between is best at $45^\circ$ and transmits $75\,\mathrm{W/m^2}$ (at $30^\circ$ only $56.3\,\mathrm{W/m^2}$); for at least $40\,\%$ you need $N = 12$ steps, that is $11$ polarisers in between; as $N \to \infty$ the transmitted intensity tends to $300\,\mathrm{W/m^2}$.

### Example 4: your turn

We measure light from the sky with a detector behind a polariser that we rotate. The largest measured intensity is $50\,\mathrm{W/m^2}$, the smallest $20\,\mathrm{W/m^2}$. Describe the light as a mixture of unpolarised ($I_n$) and linearly polarised ($I_p$) light. What is the degree of polarisation, and what are $I_n$ and $I_p$?

**Podatki:** $I_{max} = 50\,\mathrm{W/m^2}$, $I_{min} = 20\,\mathrm{W/m^2}$, ideal polariser
**Iščemo:** $P$, $I_n$, $I_p$

:::formula
$P = \dfrac{I_{max} - I_{min}}{I_{max} + I_{min}}$, $I_{min} = \dfrac{I_n}{2}$, $I_{max} = \dfrac{I_n}{2} + I_p$
:::

**Rešitev:**

1. Half of the unpolarised part is always transmitted, and between $0$ and all of the polarised part, depending on the position. So $I_{min} = I_n/2$ and $I_{max} = I_n/2 + I_p$.
2. Degree of polarisation: $P = \dfrac{50 - 20}{50 + 20} = \dfrac{30}{70} \approx 0.43$.
3. Your turn: from the relations in step 1 calculate $I_n$ and $I_p$ and check that $P = I_p/(I_n + I_p)$.

:::premisli
What are $I_n$ and $I_p$?
---
$I_n = 2I_{min} = 40\,\mathrm{W/m^2}$, $I_p = I_{max} - I_{min} = 30\,\mathrm{W/m^2}$. The total intensity is $70\,\mathrm{W/m^2} = I_{max} + I_{min}$, and the polarised part is $30/70 \approx 0.43$ of it, which is exactly $P$.
:::

## Pogoste napake

- **Malus's law for unpolarised light.** “Unpolarised light falls on a polariser at $30^\circ$, so $I = I_0\cos^2 30^\circ$.” Unpolarised light has no direction from which we could measure the angle. The first polariser always transmits $I_0/2$; Malus's law holds only for each subsequent one.
- **$\cos\theta$ instead of $\cos^2\theta$.** A polariser projects the amplitude, but the intensity is proportional to the square of the amplitude. At $60^\circ$ it transmits $25\,\%$, not $50\,\%$.
- **Every filter only weakens light, so an extra one cannot help.** Between crossed polarisers, an extra oblique polariser increases the transmitted light from nothing to as much as $I_0/8$, because it changes the direction of polarisation.
- **Brewster's angle from $\sin\theta_B = n_2/n_1$.** This relation resembles the critical angle for total internal reflection. The correct one is $\tan\theta_B = n_2/n_1$; for water $53.1^\circ$, not $\sin^{-1}$ of anything.
- **At Brewster's angle nothing is reflected.** Only the p-component is not reflected; the s-component is (for glass about $15\,\%$ of its intensity). The reflected light is therefore weak, but completely polarised.

## Povzetek

- Polarisation describes the direction in which $\vec{E}$ oscillates; only a transverse wave has it.
- Ideal polariser: unpolarised light $\to I_0/2$; linearly polarised light $\to I_0\cos^2\theta$ (Malus's law).
- Between crossed polarisers, one in between at $45^\circ$ transmits $I_0/8$; $N$ equal steps give $\tfrac{I_0}{2}\cos^{2N}(90^\circ/N) \to I_0/2$.
- In reflection at Brewster's angle, $\tan\theta_B = n_2/n_1$, the reflected light is completely s-polarised, and the reflected and refracted rays are perpendicular.
- Degree of polarisation $P = (I_{max} - I_{min})/(I_{max} + I_{min})$.
- Scattering (the sky) and birefringent crystals also give polarised light.

## Za izpit

You should be able to state:

- the definitions of linearly polarised, unpolarised and partially polarised light and of the degree of polarisation;
- Malus's law with its conditions (linearly polarised incident light, ideal polariser) and its derivation from the projection of the amplitude;
- why an ideal polariser transmits half of unpolarised light (the average of $\cos^2\theta$);
- Brewster's law, its proof from the condition $\theta_1 + \theta_2 = 90^\circ$ and the law of refraction, and its explanation with dipole radiation;
- the Fresnel ratios $r_s$ and $r_p$, and when $r_p = 0$.

### Task 1

Real polarisers are not ideal: each transmits only $90\,\%$ of the intensity of the component along the transmission axis (and nothing of the perpendicular component). Unpolarised light is incident on two crossed polarisers, between which you insert $N - 1$ more so that the direction of the axis changes in $N$ equal steps (there are $N + 1$ polarisers altogether). Write the transmitted fraction $I/I_0$ as a function of $N$, justify why it has an optimum, and find the $N$ for which the transmitted fraction is largest.

**Rešitev:**

1. The first polariser transmits $0.90 \cdot I_0/2$, and each of the remaining $N$ transmits the fraction $0.90\cos^2(90^\circ/N)$.
2. So $\dfrac{I}{I_0} = \dfrac12 \cdot 0.90^{N+1}\cos^{2N}\dfrac{90^\circ}{N}$.
3. The factor $0.90^{N+1}$ decreases with $N$ (losses), while the factor $\cos^{2N}(90^\circ/N)$ increases towards $1$ (smaller rotations). For $N = 1$ the product is zero ($\cos 90^\circ = 0$), and for large $N$ it again tends to zero because of the losses, so it has its largest value in between.
4. Values: $N = 3$: $0.5 \cdot 0.6561 \cdot 0.4219 \approx 0.138$; $N = 4$: $0.5 \cdot 0.5905 \cdot 0.5308 \approx 0.157$; $N = 5$: $0.5 \cdot 0.5314 \cdot 0.6054 \approx 0.161$; $N = 6$: $0.5 \cdot 0.4783 \cdot 0.6597 \approx 0.158$.
5. For $N \ge 6$ the values keep falling (for $N = 10$ only $0.122$), because the losses grow faster than the rotations shrink.
6. Answer: $I/I_0 = \tfrac12 \cdot 0.9^{N+1}\cos^{2N}(90^\circ/N)$; the most, about $16.1\,\%$, is transmitted by a chain with $N = 5$ steps of $18^\circ$, that is with four polarisers in between. With ideal ones it would be $30.3\,\%$.

### Task 2

State precisely and derive Malus's law. Then prove Brewster's law $\tan\theta_B = n_2/n_1$ and show that at this angle the reflected and refracted rays are perpendicular. Justify whether Brewster's angle exists for the water–glass boundary ($n_1 = 1.33$, $n_2 = 1.52$), and calculate it.

**Rešitev:**

1. Malus's law: for linearly polarised light with intensity $I_0$ whose direction of polarisation makes an angle $\theta$ with the transmission axis of an ideal polariser, $I = I_0\cos^2\theta$. Derivation: the component $E_0\cos\theta$ is transmitted, $I \propto E^2$.
2. Brewster: $r_p = \tan(\theta_1 - \theta_2)/\tan(\theta_1 + \theta_2)$ is zero when $\theta_1 + \theta_2 = 90^\circ$ (and $\theta_1 \ne \theta_2$, that is $n_1 \ne n_2$).
3. The law of refraction with $\sin\theta_2 = \sin(90^\circ - \theta_1) = \cos\theta_1$ gives $n_1\sin\theta_B = n_2\cos\theta_B$, so $\tan\theta_B = n_2/n_1$.
4. Perpendicularity: the reflected ray makes an angle $90^\circ - \theta_B$ with the boundary surface, the refracted ray (on the other side of the normal) an angle $90^\circ - \theta_2$. The angle between the rays is therefore $(90^\circ - \theta_B) + (90^\circ - \theta_2) = 180^\circ - (\theta_B + \theta_2) = 90^\circ$.
5. Water–glass: $\tan\theta_B = 1.52/1.33 \approx 1.143$, so $\theta_B \approx 48.8^\circ$. The angle exists for every pair $n_1 \ne n_2$, since $\tan$ takes all positive values; since $n_2 > n_1$, there is no total internal reflection.
6. Answer: $\theta_B \approx 48.8^\circ$; at this angle the light reflected at the water–glass boundary is completely s-polarised.

### Task 3

Unpolarised light is incident at Brewster's angle on a stack of thin glass plates ($n = 1.50$) in air. Neglect multiple reflections; there is no absorption. (a) What fraction of the s-component is reflected at one surface? (b) What is the degree of polarisation of the transmitted light for one plate? (c) What is the smallest number of plates you need for the degree of polarisation of the transmitted light to be at least $0.50$?

**Rešitev:**

1. $\theta_B = \arctan 1.50 \approx 56.31^\circ$, $\theta_2 = 90^\circ - \theta_B \approx 33.69^\circ$, so $\theta_B - \theta_2 \approx 22.62^\circ$ and $\theta_B + \theta_2 = 90^\circ$.
2. $r_s = -\sin 22.62^\circ/\sin 90^\circ \approx -0.3846$, $R_s = r_s^2 \approx 0.148$. $T_s = 1 - R_s \approx 0.852$ of the s-component is transmitted, and all of the p-component.
3. In the glass the ray hits the second surface at the angle $\theta_2$, which is Brewster's angle for the glass–air boundary ($\tan\theta_2 = 1/n$), so there again $R_p = 0$ and $R_s$ is the same. One plate has two surfaces.
4. The incident light is half s and half p. Behind $k$ plates: $I_p = \tfrac12 I_0$, $I_s = \tfrac12 I_0 T_s^{2k}$, so $P = \dfrac{1 - T_s^{2k}}{1 + T_s^{2k}}$.
5. (b) $k = 1$: $T_s^2 \approx 0.726$, $P \approx 0.274/1.726 \approx 0.159$.
6. (c) $P \ge 0.50$ means $T_s^{2k} \le \tfrac13$, so $2k \ge \dfrac{\ln 3}{-\ln 0.852} \approx 6.86$, $k \ge 3.43$. Check: $k = 3$ gives $P \approx 0.446$, while $k = 4$ gives $P \approx 0.565$.
7. Answer: at one surface $14.8\,\%$ of the s-component is reflected; one plate gives $P \approx 0.16$; for $P \ge 0.50$ you need $4$ plates.

## Drugače: Na sliki

View along the ray (the ray comes out of the screen towards you):

:::risba skica
opis: Four small pictures in a row, viewed along the ray. Incident unpolarised light with intensity I₀: lines of the electric field in all directions. Behind the first polariser a vertical line, I₀/2. Behind the second a line at an angle of 45°, I₀/4. Behind the third a horizontal line, I₀/8.
območje: 0; -2,4 .. 16; 2,6
napis: 2; 1,9 | incident
napis: 6; 1,9 | after 1st
napis: 10; 1,9 | after 2nd
napis: 14; 1,9 | after 3rd
črta: 2; -1 -> 2; 1
črta: 1; 0 -> 3; 0
črta: 1,29; -0,71 -> 2,71; 0,71
črta: 1,29; 0,71 -> 2,71; -0,71
črta: 6; -1 -> 6; 1 | debelo
črta: 9,29; -0,71 -> 10,71; 0,71 | debelo
črta: 13; 0 -> 15; 0 | debelo
napis: 2; -1,9 | I_0
napis: 6; -1,9 | I_0 / 2
napis: 10; -1,9 | I_0 / 4
napis: 14; -1,9 | I_0 / 8
:::

Axes of the polarisers: the first vertical, the second at $45^\circ$, the third horizontal. The line shows the direction of $\vec{E}$ behind each one.

Each polariser keeps only the shadow of the arrow $\vec{E}$ on its own axis. The shadow of an arrow of length $1$ on an axis rotated by $45^\circ$ has length $\cos 45^\circ \approx 0.71$, and the intensity follows the square: $0.5$. Twice by $45^\circ$ gives $\tfrac12 \cdot \tfrac12 \cdot \tfrac12 = \tfrac18$. Directly by $90^\circ$, however, the shadow is zero.

Reflection at Brewster's angle in the plane of incidence:

:::risba skica
opis: A horizontal surface and a vertical normal. The incident ray comes from the upper left at Brewster's angle B to the normal. The reflected ray goes to the upper right at the same angle B and has only the s-component. The refracted ray goes to the lower right, closer to the normal, and is perpendicular to the reflected one.
območje: -5; -3,6 .. 5; 3,2
črta: -5; 0 -> 5; 0 | debelo
črta: 0; -3,4 -> 0; 2,9 | črtkano
puščica: -3,33; 2,22 -> 0; 0
puščica: 0; 0 -> 3,33; 2,22
puščica: 0; 0 -> 1,66; -2,5
pravikot: 0; 0 | 3,33; 2,22 | 1,66; -2,5
napis: -0,6; 1,7 | B
napis: 0,6; 1,7 | B
napis: -3,4; 2,6 | incident
napis: 3,2; 2,6 | reflected (s only)
napis: 3,2; -1,6 | refracted
napis: -3,6; -0,5 | surface
:::

The vertical line is the normal, $B$ is Brewster's angle. The refracted ray is closer to the normal ($\theta_2 = 90^\circ - \theta_B$).

## Drugače: Uporaba v stroki

**LCD screens.** Each pixel is a liquid crystal between crossed polarisers. Without a voltage, the twisted molecules rotate the polarisation by $90^\circ$ and light passes through; with a voltage, the molecules align, there is no rotation and the pixel is dark. This is why a laptop screen seen through polarising glasses goes dark at a certain position of your head.

**Photoelasticity.** A transparent model of a machine part (made of epoxy, for example) becomes birefringent under load; between crossed polarisers coloured bands appear, which crowd together where the stress changes rapidly (stress concentrations at holes and notches). This is how engineers find the critical points before the metal part is made.

**Optical activity and saccharimetry.** Solutions of chiral molecules (sugar) rotate the plane of polarisation by an angle proportional to the concentration and the length of the cuvette. In the food and pharmaceutical industries, the concentration is determined from the rotation between polarisers.

**Lasers and Brewster windows.** The windows of gas lasers are tilted at Brewster's angle: p-light passes through without reflection losses, while s-light is partly reflected out of the resonator at every pass. The laser therefore emits linearly polarised light.

## Drugače: Bolj natančno

**General (elliptical) polarisation.** For a wave propagating in the $z$ direction, $\vec{E} = (E_x\cos(\omega t - kz), E_y\cos(\omega t - kz + \delta))$. For $\delta = 0$ or $\pi$ the light is linearly polarised, for $E_x = E_y$ and $\delta = \pm\pi/2$ circularly, otherwise elliptically. Behind any linear polariser, circularly polarised light gives $I_0/2$, just like unpolarised light; you can tell them apart only with a quarter-wave plate.

**Wave plates.** A birefringent plate of thickness $d$ has the refractive indices $n_o$ and $n_e$ for polarisations along the fast and slow axes, so a phase difference $\delta = \tfrac{2\pi}{\lambda}|n_e - n_o|d$ arises between them. A quarter-wave plate ($\delta = \pi/2$) on which linearly polarised light falls at $45^\circ$ to the axis gives circularly polarised light.

**Jones vectors.** We write the polarisation as a column $(E_x, E_y)$ with complex components, and each element (polariser, plate) as a $2 \times 2$ matrix. A chain of elements is a product of matrices; Malus's law and the result of Example 3 are special cases.

## Preveri se

? Which statement about polarisation is correct?
- Sound in air can be polarised too.
~ Sound in a gas is a longitudinal wave; it has no perpendicular direction of oscillation that we could select.
+ An ideal polariser transmits half the intensity of unpolarised light, regardless of its position.
- At Brewster's angle light is not reflected at all.
~ Only the p-component is not reflected; the s-component is, so the reflected light is polarised.
> The directions of $\vec{E}$ in unpolarised light are random and the average of $\cos^2\theta$ is $\tfrac12$, so the polariser transmits $I_0/2$ in every position.

? Unpolarised light with intensity $120\,\mathrm{W/m^2}$ passes through two ideal polarisers whose axes make an angle of $60^\circ$. What is the intensity behind the second?
- $30\,\mathrm{W/m^2}$
~ You forgot that the first polariser transmits only half of unpolarised light: $120 \cdot \cos^2 60^\circ = 30$.
+ $15\,\mathrm{W/m^2}$
- $45\,\mathrm{W/m^2}$
~ You took the angle between the axis and the perpendicular, $\cos^2 30^\circ = 0.75$. The angle in Malus's law is the angle between the two transmission axes, $60^\circ$.
> The first transmits $60\,\mathrm{W/m^2}$, the second $60 \cdot \cos^2 60^\circ = 60 \cdot 0.25 = 15\,\mathrm{W/m^2}$.

? A student calculates Brewster's angle for glass with $n = 1.50$: “1. The condition is $\sin\theta_B = 1/n$. 2. $\sin\theta_B = 0.667$. 3. $\theta_B = 41.8^\circ$.” Where is the error?
- In step 3: $\arcsin 0.667$ is $48.2^\circ$.
~ $\arcsin 0.667$ really is $41.8^\circ$; the calculation is correct, it is the relation itself that is wrong.
+ In step 1: the correct relation is $\tan\theta_B = n$, so $\theta_B \approx 56.3^\circ$.
- There is no error; this is Brewster's angle for light leaving the glass.
~ $41.8^\circ$ is the critical angle for total internal reflection for light leaving the glass. Brewster's angle for light leaving it is $\arctan(1/1.5) \approx 33.7^\circ$.
> At Brewster's angle the reflected and refracted rays are perpendicular, which with the law of refraction gives $\tan\theta_B = n_2/n_1 = 1.50$ and $\theta_B \approx 56.3^\circ$. The relation with the sine is the critical angle for total internal reflection.

? Between crossed polarisers you insert (A) one polariser at $45^\circ$ or (B) two at $30^\circ$ and $60^\circ$. All are ideal. What is true of the transmitted light?
- A transmits more, because it has fewer filters.
~ With ideal polarisers the number of filters does not cause losses; only the size of the rotations matters.
+ B transmits more: $\tfrac12\cos^6 30^\circ \approx 0.21\,I_0$ versus $\tfrac18 I_0 = 0.125\,I_0$.
- Both arrangements transmit the same, because the total rotation in both is $90^\circ$.
~ The transmitted fraction does not depend only on the total rotation: several smaller steps lose less, because $\cos^2$ is close to $1$ at small angles.
> Three steps of $30^\circ$: $\tfrac12(\cos^2 30^\circ)^3 = \tfrac12 \cdot 0.75^3 \approx 0.211$; two steps of $45^\circ$: $\tfrac12 \cdot 0.5^2 = 0.125$.

? A fisherman at sea wears polarising glasses. Why is their transmission axis vertical?
- Because sunlight is vertically polarised.
~ Direct sunlight is unpolarised; it becomes polarised only on reflection or scattering.
- Because a vertical polariser transmits more of all light.
~ For unpolarised light every position transmits half. The vertical direction is chosen because of the reflected light.
+ Because light reflected from a horizontal surface is mostly horizontally (s) polarised, and a vertical polariser suppresses it.
> On reflection, the s-component (parallel to the surface) is reflected more strongly; near Brewster's angle the reflected light is almost completely horizontally polarised. The vertical axis suppresses it, and the fisherman can see below the surface.

:::simboli
\vec{E} | electric field strength | | V/m | its direction is the direction of polarisation
E_0 | amplitude of the electric field | | V/m
I | intensity behind the polariser | | W/m^2 | proportional to $E_0^2$
I_0 | incident intensity | | W/m^2
I_1, I_2 | intensity behind the first and second polarisers | | W/m^2
I_2' | intensity behind the second polariser at an angle of $60^\circ$ | | W/m^2
I_N | intensity behind a chain with $N$ steps | I_N = \frac{I_0}{2}\cos^{2N}\frac{90^\circ}{N} | W/m^2
I_{max}, I_{min} | largest and smallest intensity behind a rotating polariser | | W/m^2
I_n | unpolarised part of the intensity | I_n = 2I_{min} | W/m^2
I_p | linearly polarised part of the intensity | I_p = I_{max} - I_{min} | W/m^2
P | degree of polarisation | P = \frac{I_{max} - I_{min}}{I_{max} + I_{min}} | – | from $0$ to $1$
\theta | angle between the direction of polarisation and the transmission axis | | ° | in Example 3 the angle of the polariser in between
\theta' | second angle between the axes in Example 1 | | °
N | number of equal rotation steps | | –
\theta_1 | angle of incidence | | ° | measured from the normal
\theta_2 | angle of refraction | | ° | $n_1\sin\theta_1 = n_2\sin\theta_2$
\theta_B | Brewster's angle | \tan\theta_B = \frac{n_2}{n_1} | °
n_1 | refractive index of the medium from which the light is incident | | –
n_2 | refractive index of the medium on which the light is incident | | –
n_v | refractive index of water | | –
n_s | refractive index of glass | | –
r_s | ratio of the amplitudes of the reflected and incident s-components | r_s = -\frac{\sin(\theta_1 - \theta_2)}{\sin(\theta_1 + \theta_2)} | –
r_p | ratio of the amplitudes of the reflected and incident p-components | r_p = \frac{\tan(\theta_1 - \theta_2)}{\tan(\theta_1 + \theta_2)} | – | zero at Brewster's angle
R_s, R_p | reflectance for the s- and p-components | R_s = r_s^2 | –
:::
