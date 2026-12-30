---
izvirnik: 2a9b90da5344
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A classmate is holding a phone with its light on and claims: “Light is a ray and travels in a straight line. If I shine it through a narrow slit, I get a narrow bright line on the wall. The narrower the slit, the narrower the line. After all, in geometrical optics we drew nothing but straight lines.”

It sounds logical, but an experiment with a laser pointer shows something different. When we make the slit narrower, the bright patch on the wall **widens**, and dark and bright fringes appear beside it. Rays cannot explain this. But waves can, and you already know them from sound and water.

The same idea is hidden in the technology around you: in the rainbow colours on a CD, in a phone screen that goes dark through polarised sunglasses when you turn it, and in how fine the details are that a phone camera can still resolve. This lesson decides who is right.

## Razlaga

**1. Rays or waves?** Light is an electromagnetic wave with a wavelength from $380$ to $750\,\mathrm{nm}$. Geometrical optics with rays works well when obstacles and openings are **much larger** than the wavelength: a window, a lens, a pool. The closer the width of the opening is to the wavelength, the more the wave nature shows; with a laser you notice it already at a slit narrower than a millimetre. Compare the predictions:

| experiment | prediction of rays | what we really see |
|---|---|---|
| light through a window | sharp shadow of the frame | sharp shadow of the frame |
| laser through a narrow slit | narrow line | wide band, a narrower slit gives a wider one |
| laser through two narrow slits | two bright lines | a row of equally spaced fringes |
| two polarisers rotated by $90^\circ$ | nothing changes | almost dark |

In the first row the predictions agree, in the others they do not. These are the three phenomena of wave optics: **diffraction**, **interference** and **polarisation**.

**2. Diffraction.** You can hear sound from behind an open door even though you cannot see the speaker. Sound has a wavelength of about a metre, similar to the width of the door, so it spreads out in all directions behind the door. This is called **diffraction**: behind an edge or an opening, a wave also spreads into the region that would be in shadow according to straight lines. The wavelength of light is about a million times shorter, so it is noticeably diffracted only at a slit less than a millimetre wide.

We measure the angle $\varphi$ from the original direction of the light. For a slit of width $b$, the first dark fringe beside the central bright band is in the direction $\varphi_1$. For $\lambda \le b$ the equation is:

$$\sin\varphi_1 = \frac{\lambda}{b}$$

Let us check our classmate's claim with a red laser, $\lambda = 650\,\mathrm{nm}$, and a slit of $b = 0.1\,\mathrm{mm}$:

$$\sin\varphi_1 = \frac{650\cdot10^{-9}\,\mathrm{m}}{0.1\cdot10^{-3}\,\mathrm{m}} = 0.0065$$

On a wall $L = 2\,\mathrm{m}$ away, the first dark fringe is $x_1 \approx L \sin\varphi_1 = 13\,\mathrm{mm}$ from the centre. The central bright band is therefore about $26\,\mathrm{mm}$ wide, which is $260$ times wider than the slit.

:::premisli
We narrow the slit to half its width, to $0.05\,\mathrm{mm}$. How wide will the central bright band be now? Make a prediction before you look.
---
The band widens to twice its width, about $52\,\mathrm{mm}$, because $\sin\varphi_1$ is inversely proportional to $b$. Our classmate had it exactly the wrong way round: a narrower slit gives a wider band.
:::

**3. Interference at two slits.** From waves on water you learned that when two waves meet, their displacements add up. This is **interference**. It is the same with light, except that we need two sources oscillating in step. We get them by shining a single laser beam on two narrow slits a distance $d$ apart. Each slit spreads the light by diffraction, and behind the slits the two waves overlap.

To reach a point on the screen in the direction $\varphi$, the wave from one slit travels a longer path. The path difference is $d\sin\varphi$. If this difference is a whole multiple of the wavelength, the waves arrive crest to crest and reinforce each other. We get a bright fringe (a maximum) when the following equation holds:

$$d \sin\varphi = N\lambda$$

Here $N = 0, 1, 2, \ldots$ is the order of the maximum. In between, where the paths differ by a further half wavelength, the waves cancel each other out and it is dark. For small angles, the fringes on a screen at a distance $L$ are equally spaced. The fringe spacing is:

$$\Delta x = \frac{\lambda L}{d}$$

At the beginning of the 19th century, Thomas Young was the first to measure the wavelength of light with such an experiment. In the simulation below, “Double-slit interference”, increase the distance between the slits. Watch how the fringes get closer together; then replace the red light with blue and compare.

**4. Diffraction grating.** If there are hundreds of slits, we get a **diffraction grating**. The same equation $d \sin\varphi = N\lambda$ holds for the directions of the maxima, except that the bright fringes are now narrow and very bright, while in between it is almost completely dark. A grating sends different colours in different directions, so white light splits into a rainbow. A sine cannot be greater than $1$, so the number of orders is limited.

**5. Polarisation.** This is where light differs from sound. Sound is a longitudinal wave, light is transverse: the electric field $\vec E$ oscillates perpendicular to the direction of propagation. The ordinary light of a bulb or the Sun is **unpolarised**: $\vec E$ oscillates in all directions perpendicular to the direction of propagation. A **polariser** lets through only the oscillation in one direction, and the transmitted light is **polarised**. It lets through half the intensity of unpolarised light, no matter how we rotate it.

If we place a second polariser in polarised light of intensity $j_0$, rotated by an angle $\theta$ relative to the direction of polarisation of the light, it transmits the intensity $j$ (Malus's law):

$$j = j_0 \cos^2\theta$$

At $\theta = 90^\circ$ we have $\cos\theta = 0$ and no light gets through. You cannot polarise sound: a longitudinal oscillation has no direction that a polariser could select. It is polarisation that proves that light is a transverse wave.

:::premisli
A phone screen already emits polarised light. Why does it look normal through polarised sunglasses when you hold the phone upright, but almost dark when you turn the phone by $90^\circ$?
---
The direction of polarisation of the screen turns together with the phone. In one position it is parallel to the transmission direction of the glasses ($\cos^2 0^\circ = 1$), and after a turn of $90^\circ$ it is perpendicular to it ($\cos^2 90^\circ = 0$).
:::

## Rešeni primeri

### Example 1 (easier): fringe spacing

A red laser pointer with a wavelength of $650\,\mathrm{nm}$ shines on two slits $0.25\,\mathrm{mm}$ apart. The screen is $2.0\,\mathrm{m}$ behind the slits. What is the distance between two neighbouring bright fringes?

**Podatki:** $\lambda = 650\,\mathrm{nm} = 650\cdot10^{-9}\,\mathrm{m}$, $d = 0.25\,\mathrm{mm} = 0.25\cdot10^{-3}\,\mathrm{m}$, $L = 2.0\,\mathrm{m}$
**Iščemo:** the fringe spacing $\Delta x$

:::formula
$\Delta x = \dfrac{\lambda L}{d}$
:::

**Rešitev:**

1. We convert all the lengths to metres, because otherwise the units do not cancel.
2. $\Delta x = \dfrac{650\cdot10^{-9}\,\mathrm{m} \cdot 2.0\,\mathrm{m}}{0.25\cdot10^{-3}\,\mathrm{m}} = 0.0052\,\mathrm{m}$.
3. Answer: the bright fringes are $5.2\,\mathrm{mm}$ apart, which we can easily measure on the screen with a ruler.

### Example 2: a CD as a grating

The tracks on a CD are $1.6\,\mathrm{\mu m}$ apart and act as a diffraction grating. We shine a red laser ($650\,\mathrm{nm}$) on it. At what angles do we see the maxima, and how many are there on each side of the central one?

**Podatki:** $d = 1.6\,\mathrm{\mu m} = 1.6\cdot10^{-6}\,\mathrm{m}$, $\lambda = 650\cdot10^{-9}\,\mathrm{m}$
**Iščemo:** the angles $\varphi_N$ and the highest order $N$

:::formula
$d \sin\varphi = N\lambda$, so $\sin\varphi_N = \dfrac{N\lambda}{d}$
:::

**Rešitev:**

1. For $N = 1$: $\sin\varphi_1 = \dfrac{0.65\,\mathrm{\mu m}}{1.6\,\mathrm{\mu m}} \approx 0.406$, so $\varphi_1 \approx 24.0^\circ$.
2. For $N = 2$: $\sin\varphi_2 = \dfrac{1.30\,\mathrm{\mu m}}{1.6\,\mathrm{\mu m}} = 0.8125$, so $\varphi_2 \approx 54.3^\circ$.
3. For $N = 3$ we would have $\sin\varphi_3 \approx 1.22$. A sine cannot be greater than $1$, so there is no third order.
4. Answer: the maxima are at $24.0^\circ$ and $54.3^\circ$; we see two on each side of the central one.

### Example 3 (harder): a phone and sunglasses

A phone screen emits polarised light. Through polarised sunglasses it is brightest when the phone is upright. By what angle must you turn the phone to see only a quarter of this intensity through the glasses?

**Podatki:** $\dfrac{j}{j_0} = 0.25$, the intensity is greatest at $\theta = 0^\circ$
**Iščemo:** the angle of rotation $\theta$

:::formula
$j = j_0 \cos^2\theta$, so $\cos^2\theta = \dfrac{j}{j_0}$
:::

**Rešitev:**

1. The light from the screen is already polarised, so we do not lose half of it: Malus's law applies directly, with the intensity $j_0$ for an upright phone.
2. We divide by $j_0$: $\cos^2\theta = 0.25$.
3. Do the last two steps yourself: first take the square root, then find the angle.

:::premisli
What is $\cos\theta$ and what is the angle $\theta$?
---
$\cos\theta = \sqrt{0.25} = 0.5$, so $\theta = 60^\circ$. At a turn of $60^\circ$ you see a quarter of the intensity, at $90^\circ$ almost nothing.
:::

## Pogoste napake

- **“Narrower slit, narrower image.”** This is true for rays, while for waves it is exactly the opposite: $\sin\varphi_1 = \dfrac{\lambda}{b}$, so a smaller $b$ means a wider central band.
- **“Light is destroyed in the dark fringes.”** Energy is not lost, only redistributed: what is missing in the dark fringes is the extra in the bright ones.
- **The slit separation and the fringe spacing grow together.** Wrong: $\Delta x = \dfrac{\lambda L}{d}$, so slits closer together give fringes that are **further apart**.
- **An order for which $\sin\varphi > 1$.** Anyone who simply keeps calculating “finds” maxima that do not exist. Check every order: $\dfrac{N\lambda}{d}$ must be at most $1$.
- **“Rotating a polariser in front of a bulb changes the brightness.”** Unpolarised light has no preferred direction, so a single polariser lets half of it through in any position. The angle $\theta$ in $j = j_0 \cos^2\theta$ only matters for the second polariser.

## Povzetek

- Rays are sufficient when openings are much larger than $\lambda$; at narrow slits (below a millimetre) the wave nature of light shows.
- Diffraction: a wave spreads out behind an opening. First dark fringe of a slit: $\sin\varphi_1 = \dfrac{\lambda}{b}$; a narrower slit gives a wider band.
- Interference at two slits or a grating: maxima at $d\sin\varphi = N\lambda$; fringe spacing $\Delta x = \dfrac{\lambda L}{d}$. Red light gives fringes further apart than blue.
- The number of orders is limited by the condition $\dfrac{N\lambda}{d} \le 1$.
- Polarisation proves that light is a transverse wave. A polariser lets through half of unpolarised light; for polarised light $j = j_0 \cos^2\theta$. A phone screen emits polarised light.

## Drugače: Na sliki

:::risba skica
opis: Two slits in a barrier are a distance d apart. A line runs from each slit to the same point on the screen; the paths are r₁ and r₂. On the screen there are bright fringes at order N = 0 in the middle, N = 1 above and below it and N = 2 further out. The picture is not to scale.
območje: -1; -4,5 .. 10; 4,5
enota: 28
črta: 0; -4 -> 0; -1 | siva debelo
črta: 0; -0,6 -> 0; 0,6 | siva debelo
črta: 0; 1 -> 0; 4 | siva debelo
črta: 8; -4,2 -> 8; 4,2 | modra debelo
črta: 0; 0,8 -> 8; 2 | oranžna
črta: 0; -0,8 -> 8; 2 | oranžna črtkano
napis: 0,3; 0 | d | desno
napis: 4; 1,6 | r_1 | nad
napis: 4; 0,4 | r_2 | pod
točka: 8; 0 | N = 0 | desno
točka: 8; 2 | N = 1 | desno
točka: 8; -2 | N = 1 | desno
točka: 8; 4 | N = 2 | desno
točka: 8; -4 | N = 2 | desno
:::

The solid and dashed lines lead from each slit to the same bright fringe. The dashed path is longer by exactly one wavelength, so the waves arrive there crest to crest. In the middle the paths are equal ($N = 0$), and at the fringe $N = 2$ they differ by two wavelengths. Where they differ by half a wavelength, a crest and a trough cancel out and it is dark.

## Drugače: Iz vsakdanjega življenja

- **CD and DVD.** The rainbow colours on the back are not produced by refraction as in a prism but by diffraction at the closely spaced tracks. A DVD has tracks closer together, so it spreads the colours at larger angles.
- **Phone and car screens.** LCD screens emit polarised light. Through polarised glasses they look dark when turned. This is why the navigation screen in a car sometimes “disappears” when you put your glasses on.
- **Sunglasses on the water.** Light reflected from water is partly polarised. Polarised glasses let through the other direction, so they suppress the glare, and anglers can see below the surface.
- **A soap bubble and an oil stain.** The colours are produced by the interference of light reflected at the upper and lower surfaces of a thin layer.
- **A phone camera.** The opening of the lens is small, so diffraction limits how fine the details it can still resolve are. Several million pixels on the sensor do not remove this limit.

## Preveri se

? Which statement about light and sound is correct?
- The narrower the slit, the narrower the bright band on the screen.
~ This would be true for rays. For waves $\sin\varphi_1 = \dfrac{\lambda}{b}$, so a narrower slit gives a wider band.
+ We cannot polarise sound because it is a longitudinal wave.
- In the dark fringes of interference, light energy is destroyed.
~ The energy is only redistributed: there is more of it in the bright fringes and less in the dark ones.
> A polariser selects one direction of transverse oscillation. A longitudinal wave has no such direction, so polarisation is proof that light is a transverse wave.

? Green light ($520\,\mathrm{nm}$) falls on two slits $0.20\,\mathrm{mm}$ apart, and the screen is $1.5\,\mathrm{m}$ away. What is the spacing of the bright fringes?
- $3.9\,\mathrm{\mu m}$
~ You get this result if you enter the slit separation in millimetres and the wavelength in metres. Convert all the lengths to metres.
- $1.95\,\mathrm{mm}$
~ This is the distance from a bright fringe to the neighbouring dark one. Between two bright fringes there is twice as much.
+ $3.9\,\mathrm{mm}$
> $\Delta x = \dfrac{\lambda L}{d} = \dfrac{520\cdot10^{-9}\,\mathrm{m} \cdot 1.5\,\mathrm{m}}{0.20\cdot10^{-3}\,\mathrm{m}} = 3.9\,\mathrm{mm}$.

? A student calculates the maxima for a grating with $500$ slits per millimetre and light of $600\,\mathrm{nm}$. (1) $d = \dfrac{1\,\mathrm{mm}}{500} = 2.0\,\mathrm{\mu m}$. (2) $\sin\varphi_1 = \dfrac{\lambda}{d} = 0.30$. (3) $\varphi_1 \approx 17.5^\circ$. (4) For $N = 4$ we have $\sin\varphi_4 = 1.2$, so we see four maxima on each side. Where is the mistake?
- in step (1)
~ With $500$ slits per millimetre, the separation really is $\dfrac{1}{500}\,\mathrm{mm} = 2.0\,\mathrm{\mu m}$.
- in step (2)
~ $\dfrac{0.6\,\mathrm{\mu m}}{2.0\,\mathrm{\mu m}} = 0.30$ is correct.
+ in step (4)
- nowhere, the solution is correct
~ The sine of an angle cannot be $1.2$; an order that gives $\sin\varphi > 1$ does not exist.
> Since $\sin\varphi_4 = 1.2 > 1$, there is no fourth order. At $N = 3$ we have $\sin\varphi_3 = 0.90$, so we see three maxima on each side.

? We illuminate the same two slits first with a red laser and then with a blue one. How do the patterns differ?
+ With red light the fringes are further apart.
- With blue light the fringes are further apart, because blue light has more energy.
~ The energy of a photon does not determine the spacing. The spacing is proportional to the wavelength, and blue light has a shorter one.
- The spacing is the same because the slits are the same.
~ The slits are the same, but the wavelength is not. $\lambda$ also appears in $\Delta x = \dfrac{\lambda L}{d}$.
> Red light has a longer wavelength, so $\Delta x = \dfrac{\lambda L}{d}$ is larger.

? You are looking at a phone screen through polarised sunglasses. When you turn the phone by $90^\circ$, the screen goes almost dark. Why?
- The glasses absorb the blue light of the screen.
~ The glasses do not select a colour but a direction of oscillation. The colour does not change on turning.
- The phone's sensor detects the turn and dims the screen.
~ The screen shines just the same; without the glasses you can see that it is no darker.
+ The light from the screen is polarised, and after the turn its direction is perpendicular to the transmission direction of the glasses.
- Every polariser lets through half the light, two together none.
~ It lets through half only of unpolarised light. What gets through the second polariser depends on the angle: $j = j_0 \cos^2\theta$.
> At $\theta = 90^\circ$ we have $\cos^2\theta = 0$, so almost no light gets through the glasses.

? A grating has $400$ slits per millimetre, and red light with a wavelength of $650\,\mathrm{nm}$ falls on it. What is the highest order of maximum $N$ that we can still see?
= 3
~ 3.85 | The order of a maximum is a whole number. Take the largest whole $N$ for which $\dfrac{N\lambda}{d} \le 1$.
~ 4 | At $N = 4$ we would have $\sin\varphi = 1.04 > 1$, so there is no fourth order.
> $d = \dfrac{1\,\mathrm{mm}}{400} = 2.5\,\mathrm{\mu m}$. From $\dfrac{N\lambda}{d} \le 1$ it follows that $N \le \dfrac{2.5\cdot10^{-6}\,\mathrm{m}}{6.5\cdot10^{-7}\,\mathrm{m}} \approx 3.85$, so the highest order is $N = 3$.

? Unpolarised light with an intensity of $80\,\mathrm{W/m^2}$ passes through two polarisers. Their transmission directions make an angle of $60^\circ$. What intensity gets through both?
= 10 W/m² | 0.1
~ 20 | You have to take both into account: the first polariser lets through half of the unpolarised light, the second the fraction $\cos^2\theta$ (not $\cos\theta$).
~ 30 | You used $\sin^2\theta$. For polarised light $j = j_0 \cos^2\theta$.
> After the first polariser: $j_0 = \dfrac{80\,\mathrm{W/m^2}}{2} = 40\,\mathrm{W/m^2}$. After the second: $j = j_0 \cos^2 60^\circ = 40\,\mathrm{W/m^2} \cdot 0.25 = 10\,\mathrm{W/m^2}$.

:::simboli
\lambda | wavelength of the light | | m | visible: $380$–$750\,\mathrm{nm}$
b | width of the slit | | m
\varphi_1 | direction of the first dark fringe of a slit | \sin\varphi_1 = \frac{\lambda}{b} | ° | for a grating (Example 2), the direction of the 1st-order maximum
\varphi | direction from the slit to a point on the screen | | °
x_1 | distance of the first dark fringe from the centre | x_1 \approx L \sin\varphi_1 | m
L | distance from the slits to the screen | | m
d | distance between the slits (grating constant) | | m
N | order of the maximum | d \sin\varphi = N\lambda | – | $0, 1, 2, \ldots$
\Delta x | spacing of neighbouring bright fringes | \Delta x = \frac{\lambda L}{d} | m | valid for small angles
\varphi_N | direction of the maximum of order $N$ | \sin\varphi_N = \frac{N\lambda}{d} | °
j_0 | intensity of the polarised light in front of the polariser | | W/m^2
j | transmitted intensity | j = j_0 \cos^2\theta | W/m^2
\theta | angle between the direction of polarisation and the transmission direction of the polariser | | °
\vec E | electric field | | V/m
:::
