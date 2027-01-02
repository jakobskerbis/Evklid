---
izvirnik: e666ddad25d6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At a concert, optics surrounds you on all sides. Sound travels from the player to the amplifier along an optical cable as flashes of light that do not escape from the fibre. A photographer in the back row captures the singer's face with a telephoto lens. A projector throws the lyrics onto a screen so that the whole hall can sing along. You can design all of this with a ray diagram and a few angles.

This way of drawing is four centuries old. At the beginning of the 17th century, Dutch spectacle makers put two lenses into a tube and obtained a telescope. Galileo Galilei heard about the device, made his own and used it to observe the Moon and Jupiter's moons. At that point a serious question arose: does the image in a telescope tell the truth, or does the glass distort it? This is why Johannes Kepler used rays to explain how a lens makes an image. He used only straight lines and angles. We call this kind of physics geometrical optics.

## Razlaga

**1. What a ray does at a boundary.** In the drawing below, a ray from air falls on glass. The dashed line is the **normal**: it is perpendicular to the boundary at the point where the ray hits the glass. We always measure angles from it, not from the surface.

:::risba skica
opis: The boundary between air (above) and glass (below) is horizontal. The vertical dashed line is the normal. The ray comes from the air at the top left at an angle α = 50° and continues in the glass to the bottom right at a smaller angle β = 30.7°, closer to the normal.
območje: -4; -3 .. 4; 3
enota: 38
pravokotnik: -4; -3 .. 4; 0 | siva ozadje
črta: 0; 3 -> 0; -3 | siva črtkano
črta: -1,92; 1,61 -> 0; 0 -> 1,28; -2,15 | modra debelo
napis: -0,6; 1,7 | α | sredina
napis: 0,5; -1,5 | β | sredina
napis: -3,8; 2,5 | air | desno
napis: -3,8; -2,5 | glass | desno
:::

In the glass the ray bends **towards** the normal. If we vary the angle in air, we measure:

| Angle in air $\alpha$ | Angle in glass $\beta$ | $\sin\alpha : \sin\beta$ |
|---|---|---|
| $0^\circ$ | $0^\circ$ | – |
| $30^\circ$ | $19.5^\circ$ | $1.50$ |
| $50^\circ$ | $30.7^\circ$ | $1.50$ |
| $80^\circ$ | $41.0^\circ$ | $1.50$ |

The angles are not proportional, but the ratio of their sines is constant. This number is the **refractive index** of glass, $n = 1.50$. It tells you how many times slower light is in the substance than in a vacuum: $n = \frac{c_0}{c}$. Air has $n \approx 1.00$, water $1.33$. For the boundary between any two substances the law of refraction applies, the equation $n_1 \sin\alpha = n_2 \sin\beta$. Here $n_1$ is the refractive index of the substance the light comes from, and $n_2$ that of the substance it enters.

:::premisli
Read off from the table: what is the largest angle in glass that you can reach at all if the light comes from air? What then happens to a ray that travels in glass towards the boundary at an even larger angle?
---
Approximately $41.8^\circ$, when $\alpha$ approaches $90^\circ$. The path of light is reversible, so a ray from the glass at $41.8^\circ$ emerges exactly along the boundary. At a larger angle there is no longer any direction for it in the air: all of it is reflected back into the glass.
:::

**2. The way back: total internal reflection.** Let us reverse the table and send a ray from glass towards air:

| Angle in glass | Angle in air | What happens |
|---|---|---|
| $20^\circ$ | $30.9^\circ$ | refraction |
| $40^\circ$ | $74.6^\circ$ | refraction, almost along the boundary |
| $41.8^\circ$ | $90^\circ$ | the ray skims along the boundary |
| $50^\circ$ | – | total internal reflection |

The angle at which the refracted ray lies along the boundary is the **critical angle** $\alpha_m$. From the law of refraction with $\beta = 90^\circ$:

$$\sin\alpha_m = \frac{n_2}{n_1}$$

Total internal reflection is possible only when passing into a substance with a **smaller** refractive index ($n_2 < n_1$). All the light is reflected, so optical fibres carry a signal over several kilometres.

**3. A lens in a drawing.** A converging lens brings parallel rays together at the **focus** $F$; the distance from the lens to the focus is the **focal length** $f$. A lens has two foci, one on each side: $F$ on the object's side and $F'$ on the other side. You find the image of the top of the object with two of these three special rays:

:::risba skica
opis: A converging lens with foci F and F' two units to the left and right of the lens. The object P (an upward arrow, 1.5 units tall) stands 3 units to the left of the lens. Ray 1 travels parallel to the axis and passes through F' behind the lens. Ray 2 passes through the centre of the lens without refraction. Ray 3 passes through F and travels parallel to the axis behind the lens. All three cross 6 units to the right of the lens, where the inverted image S is, 3 units tall.
območje: -4; -3,5 .. 8; 2,5
enota: 25
črta: -4; 0 -> 8; 0 | siva
črta: 0; -3,3 -> 0; 2,3 | modra debelo
točka: -2; 0 | F | pod
točka: 2; 0 | F' | nad
puščica: -3; 0 -> -3; 1,5 | P | levo | zelena debelo
puščica: 6; 0 -> 6; -3 | S | desno | zelena debelo
črta: -3; 1,5 -> 0; 1,5 -> 6; -3 | oranžna
črta: -3; 1,5 -> 6; -3 | modra
črta: -3; 1,5 -> 0; -3 -> 6; -3 | rdeča črtkano
napis: -1; 1,5 | 1 | nad
napis: -1; 0,5 | 2 | nad
napis: -1; -1,5 | 3 | levo
:::

1. A ray parallel to the axis passes through the focus $F'$ behind the lens.
2. A ray through the centre of the lens goes straight on.
3. A ray through the focus $F$ travels parallel to the axis behind the lens.

The top of the image is where the rays cross. If the rays really do cross behind the lens, you can catch the image on a screen; such an image is **real**. If the rays spread out behind the lens, only their backward extensions cross; the image is **virtual** and you can see it only through the lens. The distance $a$ from the object to the lens determines what the image is like (at $a = f$ the rays are parallel after the lens and there is no image):

| Object | Image | Use |
|---|---|---|
| $a > 2f$ | real, inverted, diminished | camera |
| $a = 2f$ | real, inverted, same size | copying |
| $f < a < 2f$ | real, inverted, magnified | projector |
| $a < f$ | virtual, upright, magnified | magnifying glass |

In the simulation “Lenses” below, slowly decrease the object distance $a$ from its largest value towards $f$. Observe how the image grows and runs away from the lens. When $a$ falls below $f$, the image jumps to the object's side.

Now for the calculation. The object distance $a$, the image distance $b$ (from the lens to the image) and the focal length $f$ are related by the lens equation

$$\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$$

The magnification is the ratio of the size of the image $S$ to the size of the object $P$: $M = \frac{S}{P} = \frac{b}{a}$. A virtual image has $b < 0$. A **diverging lens** spreads parallel rays out as if they came from a focus in front of it, and it has $f < 0$.

:::premisli
In the drawing of the lens, cover the lower half of the lens with paper. Predict: what is left of the image on the screen?
---
The whole image is left, only dimmer. Each point of the object sends rays through the whole lens. Ray 3 does hit the lower half, but ray 1 passes through the upper half and still reaches the top of the image. Only part of the light is lost.
:::

**4. Mirrors.** A concave mirror gathers light like a converging lens, except that the rays are reflected back. For rays close to the axis, the focus is at half the radius of curvature, $f = \frac{r}{2}$, and the equation $\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$ stays the same. A convex mirror has $f < 0$ and always gives a diminished virtual image, which is why such mirrors are used in shops and on road bends.

**5. Optical instruments.** Each is one of the rows of the table above or a combination of two.

- **Camera:** $a \gg f$, so $b$ is only slightly larger than $f$.
- **Projector:** $a$ slightly larger than $f$; the image is far away and strongly magnified.
- **Magnifying glass:** the object is just inside the focus. The magnification is approximately $\frac{25\,\mathrm{cm}}{f}$, where $25\,\mathrm{cm}$ is the normal viewing distance: the smallest distance at which the eye can still focus without strain.
- **Keplerian telescope:** an objective with a large $f_\mathrm{obj}$ makes a real image of a distant object, and an eyepiece with a small $f_\mathrm{eye}$ views it like a magnifying glass. The lenses are $f_\mathrm{obj} + f_\mathrm{eye}$ apart. The **angular magnification** tells you how many times larger the angle is at which you see the object through the telescope than without it:

$$M = \frac{f_\mathrm{obj}}{f_\mathrm{eye}}$$

**A strategy for competition problems.** First draw a sketch of the rays, and only then calculate. The sketch shows whether the image is real or virtual and catches a wrong sign. With two lenses, the image of the first lens is the object for the second. The path of light is reversible: if the image is sharp at the distances $a$ and $b$, it is also sharp when you swap them.

## Rešeni primeri

### Example 1: an optical cable for sound

An optical cable between a player and an amplifier has a plastic core with refractive index $1.49$, surrounded by cladding with refractive index $1.40$. What is the critical angle at the core–cladding boundary? Does the light escape into the cladding if it hits the boundary at an angle of $75^\circ$ to the normal?

**Podatki:** $n_1 = 1.49$ (core), $n_2 = 1.40$ (cladding), angle of incidence $75^\circ$
**Iščemo:** the critical angle $\alpha_m$ and whether total internal reflection occurs

:::formula
$\sin\alpha_m = \frac{n_2}{n_1}$
:::

**Rešitev:**

1. The light passes into a substance with a smaller refractive index, so total internal reflection is possible.
2. $\sin\alpha_m = \frac{1.40}{1.49} \approx 0.940$, so $\alpha_m \approx 70.0^\circ$.
3. Because $75^\circ > 70.0^\circ$, the light is totally reflected.
4. Answer: the critical angle is approximately $70.0^\circ$; a ray at $75^\circ$ stays in the core. If you bend the cable too much, it hits the boundary at a smaller angle and some of the light escapes.

### Example 2: a photographer at a concert

A photographer is photographing a singer $1.8\,\mathrm{m}$ tall who is standing $20\,\mathrm{m}$ away. The objective lens has a focal length of $200\,\mathrm{mm}$. How far behind the objective does the image form, and how tall is it? Does the whole singer fit on a sensor $24\,\mathrm{mm}$ tall?

**Podatki:** $P = 1.8\,\mathrm{m}$, $a = 20\,\mathrm{m}$, $f = 200\,\mathrm{mm} = 0.200\,\mathrm{m}$, height of the sensor $24\,\mathrm{mm}$
**Iščemo:** the image distance $b$ and the image size $S$

:::formula
$\frac{1}{b} = \frac{1}{f} - \frac{1}{a}$, $S = P\,\frac{b}{a}$
:::

**Rešitev:**

1. From the lens equation: $\frac{1}{b} = \frac{1}{0.200\,\mathrm{m}} - \frac{1}{20\,\mathrm{m}} = 4.95\,\mathrm{m^{-1}}$.
2. $b \approx 0.2020\,\mathrm{m} = 202.0\,\mathrm{mm}$. The object is far away, so the image is just behind the focus.
3. $S = 1.8\,\mathrm{m} \cdot \frac{0.2020\,\mathrm{m}}{20\,\mathrm{m}} \approx 0.0182\,\mathrm{m} = 18.2\,\mathrm{mm}$.
4. Answer: the image forms $202\,\mathrm{mm}$ behind the objective, it is approximately $18.2\,\mathrm{mm}$ tall and so all of it fits on the sensor.

### Example 3 (harder): a projector for the lyrics

At a concert a projector throws the lyrics onto a screen $6.0\,\mathrm{m}$ from the objective. The picture on the projector's display is $4.0\,\mathrm{cm}$ wide, and on the screen it must be $2.0\,\mathrm{m}$ wide. What must the focal length of the objective be? A technician then moves the objective between the projector's display and the screen, which both stay in place. At which other position of the objective is the image on the screen sharp again, and how wide is it then?

**Podatki:** $P = 4.0\,\mathrm{cm} = 0.040\,\mathrm{m}$, $S = 2.0\,\mathrm{m}$, $b = 6.0\,\mathrm{m}$
**Iščemo:** the focal length $f$; the other position of the objective with a sharp image and the width of the image in that position

:::formula
$M = \frac{S}{P} = \frac{b}{a}$, then $\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$
:::

**Rešitev:**

1. Magnification: $M = \frac{2.0}{0.040} = 50$.
2. Object distance: $a = \frac{b}{M} = \frac{6.0\,\mathrm{m}}{50} = 0.12\,\mathrm{m}$. The projector's display is close to the objective, because the image must be greatly magnified.
3. $\frac{1}{f} = \frac{1}{0.12\,\mathrm{m}} + \frac{1}{6.0\,\mathrm{m}} = 8.5\,\mathrm{m^{-1}}$.
4. $f = \frac{1}{8.5}\,\mathrm{m} \approx 0.118\,\mathrm{m}$.
5. The other position: the lens equation still holds if you swap the distances $a$ and $b$, because the path of light is reversible. The display and the screen are $0.12\,\mathrm{m} + 6.0\,\mathrm{m} = 6.12\,\mathrm{m}$ apart. So the image is also sharp when the objective is $6.0\,\mathrm{m}$ from the display and $0.12\,\mathrm{m}$ in front of the screen.
6. In this position the magnification is inverted, $\frac{0.12\,\mathrm{m}}{6.0\,\mathrm{m}} = \frac{1}{50}$. The image is $\frac{4.0\,\mathrm{cm}}{50} = 0.080\,\mathrm{cm}$ wide.
7. Answer: the objective must have a focal length of approximately $11.8\,\mathrm{cm}$ (an optical power of $8.5$ dioptres). The other sharp position is $12\,\mathrm{cm}$ in front of the screen, where the image is only $0.80\,\mathrm{mm}$ wide.

### Example 4: your turn – a telescope at the opera

From the last balcony of the opera house you watch a violinist $50\,\mathrm{m}$ away. The violin is $0.60\,\mathrm{m}$ long. Your Keplerian telescope has an objective with a focal length of $60\,\mathrm{cm}$ and an eyepiece with $2.0\,\mathrm{cm}$. At what angle do you see the violin through the telescope, and how long is the tube?

**Podatki:** distance $50\,\mathrm{m}$, length of the violin $0.60\,\mathrm{m}$, $f_\mathrm{obj} = 60\,\mathrm{cm}$, $f_\mathrm{eye} = 2.0\,\mathrm{cm}$
**Iščemo:** the angle $\varepsilon$ through the telescope, the length of the tube $L$

:::formula
$M = \frac{f_\mathrm{obj}}{f_\mathrm{eye}}$, $\varepsilon = M \varepsilon_0$, $L = f_\mathrm{obj} + f_\mathrm{eye}$
:::

**Rešitev:**

1. Angular magnification: $M = \frac{60\,\mathrm{cm}}{2.0\,\mathrm{cm}} = 30$.
2. Without the telescope you see the violin at an angle $\varepsilon_0 = \frac{0.60\,\mathrm{m}}{50\,\mathrm{m}} = 0.012$ (in radians), which is approximately $0.69^\circ$.
3. Calculate the angle $\varepsilon$ and the length of the tube $L$ yourself, then check:

:::premisli
What are $\varepsilon$ and $L$?
---
$\varepsilon = 30 \cdot 0.012 = 0.36$ radians (the small-angle approximation), which is approximately $20.6^\circ$. The tube is $L = 60\,\mathrm{cm} + 2.0\,\mathrm{cm} = 62\,\mathrm{cm}$ long.
:::

## Pogoste napake

- **In a denser substance the ray bends away from the normal.** Wrong: in a substance with a larger $n$ light is slower and bends **towards** the normal. Use a sketch to help: larger $n$, smaller angle.
- **Total internal reflection when passing from air into glass.** The law of refraction would give you $\sin\alpha_m > 1$, which has no solution. Total internal reflection occurs only from a substance with a larger $n$ into one with a smaller one, and only at angles **larger** than the critical angle.
- **The image is always at the focus.** This is true only for a very distant object. For a closer object ($a > f$), $b > f$, which you should always calculate from the lens equation.
- **Covering half of the lens cuts off half of the image.** Every part of the lens makes the whole image. Covering reduces only the brightness.
- **Reciprocals added incorrectly.** From $\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$ it does not follow that $f = a + b$, nor that $b = a - f$. First calculate $\frac{1}{b}$, then invert.

## Povzetek

- We measure angles from the normal. The law of refraction: $n_1\sin\alpha = n_2\sin\beta$; in a substance with a larger $n$ the ray bends towards the normal.
- Total internal reflection: from a substance with a larger $n$ into one with a smaller one, at an angle above the critical angle, $\sin\alpha_m = \frac{n_2}{n_1}$.
- You construct an image with the parallel ray, the ray through the centre and the ray through the focus.
- The lens and mirror equation: $\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$; magnification $\frac{S}{P} = \frac{b}{a}$; for a mirror $f = \frac{r}{2}$.
- $a > 2f$: diminished real image; $f < a < 2f$: magnified real; $a < f$: virtual upright.
- Keplerian telescope: $M = \frac{f_\mathrm{obj}}{f_\mathrm{eye}}$, length $f_\mathrm{obj} + f_\mathrm{eye}$.

## Drugače: Z analogijo

Imagine a brass band marching across tarmac in straight rows. The rows cross the edge of a lawn at an angle. The musician who is the first to step onto the soft grass slows down, while the neighbours still on the tarmac keep moving fast. So the row turns and the band continues in a new direction, **closer** to the normal to the edge of the lawn. Light in glass behaves in the same way: a slower substance means turning towards the normal.

Now the band marches back from the lawn onto the tarmac, at a very slanting angle. The musician who reaches the tarmac first would have to speed up so much that the row would turn parallel to the edge or even beyond it. Then the row cannot cross onto the tarmac and turns back onto the lawn. This is total internal reflection.

## Drugače: Iz vsakdanjega življenja

- **A spoon in a glass of water** looks bent, because at the boundary with air the rays from the water are refracted away from the normal.
- **The sparkle of a diamond**: diamond has $n = 2.42$ and a critical angle of only about $24^\circ$. Light is totally reflected inside it several times before it emerges.
- **The camera in a phone** has an objective with a focal length of a few millimetres. Everything farther than half a metre is “very far away” for it, so the image is almost at the focus.
- **A mirror on a road bend** is convex: it shows a diminished image but a wider view.
- **A stage spotlight** has its bulb at the focus of a concave mirror, so the reflected light travels in a parallel beam towards the musician.

## Preveri se

? Three of the devices listed work by total internal reflection. Which is the odd one out?
- an optical cable for sound
~ The cable works precisely by total internal reflection: light is reflected at the cladding with a smaller refractive index.
- the prism in prism binoculars
~ The prism inverts the image by total internal reflection at its faces; the angle is larger than the critical angle of $41.8^\circ$.
+ a magnifying glass for reading sheet music
- the sparkle of a cut diamond
~ Diamond has a very small critical angle, so light is totally reflected inside it several times.
> A magnifying glass is a converging lens: light is only refracted at its surfaces and forms a virtual magnified image.

? We move an object in front of a converging lens from position A to position B. Read off from the drawing where the positions are relative to the focus F and the point 2F. What happens to the image?
:::risba skica
opis: An optical axis with a converging lens in the middle. The foci F are 2 units to the left and right of the lens, and the points 2F are 4 units to the left and right. Object A stands 6 units to the left of the lens, and object B 3 units to the left of the lens, that is, between 2F and F.
območje: -7; -1 .. 7; 2,5
enota: 21
črta: -7; 0 -> 7; 0 | siva
črta: 0; -0,8 -> 0; 2,3 | modra debelo
točka: -2; 0 | F | pod
točka: 2; 0 | F | pod
točka: -4; 0 | 2F | pod
točka: 4; 0 | 2F | pod
puščica: -6; 0 -> -6; 1,5 | A | nad | zelena debelo
puščica: -3; 0 -> -3; 1,5 | B | nad | zelena debelo
:::
+ The image moves away from the lens and becomes larger.
- The image moves closer to the lens and becomes larger.
~ When the object moves closer to the focus, the rays cross farther behind the lens. The image moves away from the lens, not towards it.
- The image becomes virtual and upright.
~ This happens only when the object is closer than the focus. Position B is still beyond F, between F and 2F.
- The image stays the same size, because the lens has not changed.
~ The focal length is indeed the same, but the size of the image depends on the position of the object: $\frac{S}{P} = \frac{b}{a}$.
> At A, $a = 3f$ and the image is diminished at $b = 1.5f$. At B, $a = 1.5f$ and the image is magnified at $b = 3f$. The image has moved away and become larger.

? Put the substances in order from the smallest to the largest critical angle at the boundary with air.
1. diamond, $n = 2.42$
2. sapphire, $n = 1.77$
3. glass, $n = 1.50$
4. water, $n = 1.33$
> From $\sin\alpha_m = \frac{1}{n}$ it follows: the larger the refractive index, the smaller the critical angle. The critical angles are, in order, $24.4^\circ$; $34.4^\circ$; $41.8^\circ$ and $48.8^\circ$.

? A drummer is sitting $2.5\,\mathrm{m}$ in front of a photographer whose objective has a focal length of $50\,\mathrm{mm}$. How many millimetres behind the objective does a sharp image form?
= 51.02 mm | 0.05
~ 49.02 | You added the reciprocals. The correct relation is $\frac{1}{b} = \frac{1}{f} - \frac{1}{a}$.
~ 50 | The image is at the focus only for a very distant object. At $2.5\,\mathrm{m}$ it is slightly farther away.
~ 2450 | You subtracted the distances, $b = a - f$. The lens equation relates the reciprocals.
> $\frac{1}{b} = \frac{1}{50\,\mathrm{mm}} - \frac{1}{2500\,\mathrm{mm}}$, so $b \approx 51.02\,\mathrm{mm}$.

? A ray in glass ($n = 1.50$) hits the boundary with air at an angle of $30^\circ$ to the normal. A student reasons as follows. Which step is wrong?

**Step 1:** Total internal reflection is possible because the light goes from glass into air.
**Step 2:** $\sin\alpha_m = \frac{1.00}{1.50}$, so $\alpha_m \approx 41.8^\circ$.
**Step 3:** Because $30^\circ$ is less than the critical angle, the ray is totally reflected.
- Step 1
~ Step 1 is correct: total internal reflection occurs only when passing into a substance with a smaller refractive index, which air is.
- Step 2
~ Step 2 is correct: the smaller refractive index is in the numerator, so the sine is less than 1.
+ Step 3
> Total internal reflection occurs at angles **larger** than the critical angle. At $30^\circ$ the ray is refracted into the air at an angle of $48.6^\circ$.

<<RACUN
vrednost: asin(1.40/1.49)*180/pi | 70.0
vrednost: 1/0.200-1/20 | 4.95
vrednost: 1/(1/0.200-1/20) | 0.2020
vrednost: 1.8*0.2020/20 | 0.0182
vrednost: 2.0/0.040 | 50
vrednost: 6.0/50 | 0.12
vrednost: 1/0.12+1/6.0 | 8.5
vrednost: 1/8.5 | 0.118
vrednost: 0.12+6.0 | 6.12
vrednost: 4.0/50 | 0.080
vrednost: 60/2.0 | 30
vrednost: 0.60/50 | 0.012
vrednost: 0.012*180/pi | 0.69
vrednost: 30*0.012 | 0.36
vrednost: 0.36*180/pi | 20.6
vrednost: 1/(1/50-1/2500) | 51.02
vrednost: asin(1/1.5)*180/pi | 41.8
vrednost: asin(1.5*sin(30*pi/180))*180/pi | 48.6
vrednost: asin(sin(50*pi/180)/1.5)*180/pi | 30.7
vrednost: asin(sin(30°)/1.5)*180/pi | 19.5
vrednost: asin(sin(80°)/1.5)*180/pi | 41.0
vrednost: asin(1.5*sin(20°))*180/pi | 30.9
vrednost: asin(1.5*sin(40°))*180/pi | 74.6
vrednost: asin(1/2.42)*180/pi | 24.4
vrednost: asin(1/1.77)*180/pi | 34.4
vrednost: asin(1/1.33)*180/pi | 48.8
>>

:::simboli
n | refractive index | n = \frac{c_0}{c} | – | air $1.00$, glass $1.50$
c_0 | speed of light in a vacuum | | m/s
c | speed of light in the substance | | m/s
n_1 | refractive index of the substance the light comes from | | –
n_2 | refractive index of the substance the light enters | | –
\alpha | angle of incidence | | ° | measured from the normal
\beta | angle of refraction | | ° | measured from the normal
\alpha_m | critical angle | \sin\alpha_m = \frac{n_2}{n_1} | °
f | focal length | | m | diverging lens: $f < 0$
a | object distance | | m
b | image distance | | m | virtual image: $b < 0$
P | size of the object | | m
S | size of the image | S = P\,\frac{b}{a} | m
M | magnification | | – | for a telescope, the angular magnification
r | radius of curvature of the mirror | r = 2f | m
f_\mathrm{obj} | focal length of the objective | | m
f_\mathrm{eye} | focal length of the eyepiece | | m
\varepsilon_0 | angle at which you see the object without the telescope | | rad
\varepsilon | angle at which you see the object through the telescope | \varepsilon = M\varepsilon_0 | rad
L | length of the telescope tube | L = f_\mathrm{obj} + f_\mathrm{eye} | m
:::
