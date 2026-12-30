---
izvirnik: dfd531678897
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the beginning of the 17th century, Johannes Kepler wanted to understand how a telescope made of two glass lenses brings the Moon closer. For this he had to know how much light is deflected from its path when it passes from air into glass. Ptolemy had already measured the angles of light entering water in antiquity and recorded them in tables, but he did not find a simple rule. Neither did Kepler: for small angles he assumed that the angle of refraction is simply a constant fraction of the angle of incidence. The correct rule was discovered soon afterwards by the Dutch mathematician Willebrord Snellius.

Anyone involved in water sports faces the same question. A spearfisher knows that the fish is not where they see it. A water polo player in the pool sees the bottom closer than it really is. A photographer beside the athletics track uses a lens to capture a runner on a sensor the size of a postage stamp. All of this is explained by **geometrical optics**: we describe light with **rays**, straight lines that show the direction in which light travels.

## Razlaga

**1. A tempting wrong idea.** When a ray passes from air into water, it bends towards the **normal**, that is, towards the line perpendicular to the boundary. The angle between the incident ray and the normal is the **angle of incidence** $\alpha$, and the angle between the refracted ray and the normal is the **angle of refraction** $\beta$. This phenomenon is the **refraction of light**.

At $\alpha = 10^\circ$ we measure $\beta = 7.5^\circ$, so the angle of refraction is $0.75$ of the angle of incidence. It is tempting to conclude that this holds for all angles. Let us check with measurements for the transition from air into water:

| $\alpha$ | $\beta$ guessed as $0.75\,\alpha$ | measured $\beta$ |
|---|---|---|
| $10^\circ$ | $7.5^\circ$ | $7.5^\circ$ |
| $30^\circ$ | $22.5^\circ$ | $22.1^\circ$ |
| $60^\circ$ | $45.0^\circ$ | $40.6^\circ$ |
| $80^\circ$ | $60.0^\circ$ | $47.8^\circ$ |

At small angles the guess agrees, but at large ones it does not: at $80^\circ$ it is off by more than $10^\circ$. Kepler's approximate rule therefore holds only for small angles.

**2. The correct rule: the law of refraction.** It is not the angles that have a constant ratio, but their sines. This ratio is determined by how fast light travels in the two substances. Light is slower in a substance than in a vacuum. The **refractive index** of a substance tells us how many times slower:

$$n = \frac{c_0}{c}$$

Here $c_0 = 3.00\cdot10^{8}\,\mathrm{m/s}$ is the speed of light in a vacuum and $c$ the speed in the substance. For air $n \approx 1.00$, for water $1.33$, for glass about $1.5$. The law of refraction (Snell's law) is the equation:

$$n_1 \sin\alpha = n_2 \sin\beta$$

The subscript $1$ denotes the substance the light comes from, the subscript $2$ the substance it goes into. If $n_2 > n_1$, then $\beta < \alpha$: the ray is refracted **towards the normal**. In the opposite direction it is refracted **away from the normal**. A substance with a higher refractive index is called **optically denser**.

:::premisli
For glass, Kepler used the rule “the angle of refraction is a constant fraction of the angle of incidence”. Why did he still describe the telescope well with this rule?
---
In a telescope, rays hit the lenses almost perpendicularly, so at small angles. There $\sin\alpha$ is almost proportional to $\alpha$, so the approximation and the law of refraction almost agree.
:::

**3. Reflection.** At every boundary, some of the light is also reflected. Reflection obeys the **law of reflection**: the angle of reflection $\alpha'$ is equal to the angle of incidence, $\alpha' = \alpha$, and both rays lie in the same plane as the normal. A billiard ball without spin bounces off the cushion in the same way. This is why smooth water in a pool mirrors the stands.

**4. Total internal reflection.** Now let us go from water into air. The ray is refracted away from the normal, so $\beta$ is greater than $\alpha$. As the angle of incidence increases, the angle of refraction reaches $90^\circ$ and the refracted ray skims along the surface. The angle of incidence at which this happens is the **critical angle** $\alpha_m$. From the law of refraction with $\sin 90^\circ = 1$ we get the equation:

$$\sin\alpha_m = \frac{n_2}{n_1}$$

At an angle of incidence greater than the critical one there is no refracted ray: all the light is reflected back. This is **total internal reflection**. It happens only when light passes into a substance with a **lower** refractive index. It is what guides light along **optical fibres** and gives cut diamonds their sparkle.

In the simulation below, “Refraction and total internal reflection”, place the ray in the water and slowly increase the angle of incidence. Watch how the refracted ray gets weaker and how it disappears at about $49^\circ$.

**5. Lenses.** A **converging lens** is thicker in the middle than at the edge. It gathers rays parallel to the **optical axis** (the line through the centre of the lens, perpendicular to the lens) at the **focus** $F$, which is one **focal length** $f$ away from the lens. A **diverging lens** is thicker at the edge; it spreads parallel rays as if they came from a focus in front of the lens, so we assign it a negative $f$.

A second tempting idea: “a converging lens always magnifies”. This is not true. We find the image with three characteristic rays from the top of the object: the parallel ray passes through the focus behind the lens, the ray through the centre of the lens goes straight on, and the ray through the focus in front of the lens leaves the lens parallel to the axis.

:::risba skica
opis: A converging lens with a focal length of 2 units. An object 1.5 units tall stands 3 units in front of the lens. Three characteristic rays from the top of the object cross 6 units behind the lens, where an inverted image 3 units tall is formed.
območje: -4; -3,5 .. 7; 2,5
enota: 28
črta: -4; 0 -> 7; 0 | siva
črta: 0; -3,3 -> 0; 2,3 | modra debelo
točka: -2; 0 | F | pod
točka: 2; 0 | F | nad
puščica: -3; 0 -> -3; 1,5 | P | levo | zelena debelo
puščica: 6; 0 -> 6; -3 | S | desno | rdeča debelo
črta: -3; 1,5 -> 0; 1,5 -> 6; -3 | oranžna
črta: -3; 1,5 -> 6; -3 | oranžna črtkano
črta: -3; 1,5 -> 0; -3 -> 6; -3 | oranžna
:::

We denote the distance of the object from the lens by $a$, the distance of the image by $b$, the height of the object by $P$ and the height of the image by $S$. The relation between them is given by the **lens equation**:

$$\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$$

The **magnification** tells us how many times larger the image is than the object:

$$\frac{S}{P} = \frac{b}{a}$$

In the drawing, $a = 3$ and $b = 6$, so the image is twice as large. But if the object is further away than $2f$, the image is smaller than the object. An image with $b > 0$ is **real**: it is formed behind the lens and you can catch it on a screen. If the object is closer than $f$, we get $b < 0$: the image is **virtual**, upright and on the same side as the object. This is how a magnifying glass works.

:::premisli
You move an object from far away towards the focus of a converging lens. What happens to the image?
---
The image moves away from the lens and grows. When the object is at $2f$, the image is the same size; closer to the focus it becomes larger and larger and further and further away. When the object reaches the focus, the rays behind the lens are parallel and there is no image.
:::

## Rešeni primeri

### Example 1 (easier): a laser in the pool

At underwater hockey training, the coach shines a laser pointer into the water at an angle of incidence of $50^\circ$. At what angle to the normal does the ray travel in the water?

**Podatki:** $\alpha = 50^\circ$, $n_1 = 1.00$ (air), $n_2 = 1.33$ (water)
**Iščemo:** the angle of refraction $\beta$

:::formula
$n_1 \sin\alpha = n_2 \sin\beta$, so $\sin\beta = \dfrac{n_1 \sin\alpha}{n_2}$
:::

**Rešitev:**

1. The sine of the angle of incidence: $\sin 50^\circ \approx 0.766$.
2. We express the sine of the angle of refraction: $\sin\beta = \dfrac{1.00 \cdot 0.766}{1.33} \approx 0.576$.
3. We find the angle with the inverse function: $\beta \approx 35.2^\circ$.
4. Answer: the ray travels in the water at an angle of $35.2^\circ$ to the normal, so closer to the normal, because water is optically denser.

### Example 2: the diver's window

A diver is $2.0\,\mathrm{m}$ below a calm water surface and looks vertically upwards. They see the sky only in a bright circle above them; outside the circle they see the reflection of the bottom. What is the critical angle for the water–air boundary and what is the radius of the bright circle on the surface?

**Podatki:** $n_1 = 1.33$ (water), $n_2 = 1.00$ (air), depth $h = 2.0\,\mathrm{m}$
**Iščemo:** the critical angle $\alpha_m$ and the radius of the circle $r$

:::formula
$\sin\alpha_m = \dfrac{n_2}{n_1}$, then $r = h \tan\alpha_m$
:::

**Rešitev:**

1. Light from the sky is refracted towards the normal as it enters the water. Even a ray that arrives just along the surface ($90^\circ$) has an angle of refraction of only $\alpha_m$ in the water, since this is the reversed path of the critical ray. The edge of the circle is therefore where the ray to the diver makes an angle of exactly $\alpha_m$ with the normal.
2. $\sin\alpha_m = \dfrac{1.00}{1.33} \approx 0.752$, so $\alpha_m \approx 48.8^\circ$.
3. The edge of the circle, the diver and the point above them form a right-angled triangle with the angle $\alpha_m$ at the diver: $\tan 48.8^\circ \approx 1.14$.
4. $r = 2.0\,\mathrm{m} \cdot 1.14 \approx 2.3\,\mathrm{m}$.
5. Answer: the critical angle is $48.8^\circ$; the diver sees the sky in a circle with a radius of about $2.3\,\mathrm{m}$.

### Example 3 (harder): a photograph from the competition

A photographer at an athletics meeting takes a picture of a runner $1.80\,\mathrm{m}$ tall who is $25\,\mathrm{m}$ from the camera lens. The camera lens acts as a converging lens with a focal length of $200\,\mathrm{mm}$. How far behind the lens must the sensor be, and how tall is the runner's image on it?

**Podatki:** $P = 1.80\,\mathrm{m}$, $a = 25\,\mathrm{m}$, $f = 200\,\mathrm{mm} = 0.200\,\mathrm{m}$
**Iščemo:** the image distance $b$ and the image height $S$

:::formula
$\dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a}$, then $S = P \cdot \dfrac{b}{a}$
:::

**Rešitev:**

1. We convert all the units to metres so that the fractions can be subtracted.
2. $\dfrac{1}{b} = \dfrac{1}{0.200\,\mathrm{m}} - \dfrac{1}{25\,\mathrm{m}} = 4.96\,\mathrm{m^{-1}}$.
3. $b \approx 0.2016\,\mathrm{m} \approx 202\,\mathrm{mm}$. The sensor is only slightly further away than the focus, because the runner is very far away.
4. Calculate the height of the image yourself using the magnification, then check:

:::premisli
What is the height of the image $S$? How many times smaller is the image than the runner?
---
$S = 1.80\,\mathrm{m} \cdot \dfrac{0.2016\,\mathrm{m}}{25\,\mathrm{m}} \approx 0.0145\,\mathrm{m} = 14.5\,\mathrm{mm}$. The image is real, inverted and about $124$ times smaller than the runner, so the whole runner fits on a sensor $24\,\mathrm{mm}$ tall.
:::

## Pogoste napake

- **“The angle of refraction is a constant fraction of the angle of incidence.”** At small angles this is almost true, at large ones it is not: at $80^\circ$ the guess is off by $12^\circ$. It is the ratio of the sines that is constant, so always calculate with $n_1 \sin\alpha = n_2 \sin\beta$.
- **An angle measured from the surface.** If you measure the angle from the boundary instead of from the normal, you get the wrong sine. We always measure the angles of incidence, reflection and refraction from the normal.
- **Total internal reflection in both directions.** There is no total internal reflection from air into water, because the ray is refracted towards the normal and a refracted ray always exists. Total internal reflection is possible only when light passes into a substance with a lower refractive index.
- **“A converging lens always magnifies.”** If the object is further away than $2f$, the image is smaller; if it is closer than $f$, it is virtual. What decides is the position of the object relative to $f$ and $2f$.
- **Inverted magnification.** $\dfrac{S}{P} = \dfrac{a}{b}$ is wrong. The image is larger when it is further from the lens than the object, so $b$ is in the numerator.

## Povzetek

- Law of reflection: the angle of reflection is equal to the angle of incidence, $\alpha' = \alpha$. We measure the angles from the normal.
- Refractive index $n = \dfrac{c_0}{c}$: air $1.00$, water $1.33$, glass about $1.5$.
- Law of refraction $n_1 \sin\alpha = n_2 \sin\beta$; on entering an optically denser substance (higher $n$), the ray is refracted towards the normal. The angle of refraction is not proportional to the angle of incidence.
- Total internal reflection occurs when light passes into a substance with a lower $n$ and the angle of incidence is greater than the critical angle: $\sin\alpha_m = \dfrac{n_2}{n_1}$ (water–air $48.8^\circ$). Use: optical fibres.
- Lens equation $\dfrac{1}{f} = \dfrac{1}{a} + \dfrac{1}{b}$, magnification $\dfrac{S}{P} = \dfrac{b}{a}$. Object further away than $2f$: a smaller real image; between $f$ and $2f$: a larger real one; closer than $f$: virtual, upright (magnifying glass).

## Drugače: Kot zgodba

A diver at the bottom of a pool switches on a torch and points it vertically upwards. The light goes straight through the surface, since at an angle of incidence of $0^\circ$ there is no refraction, and lights up the ceiling of the hall.

Then she slowly tilts the torch. In the water the ray makes an angle of $20^\circ$ with the normal, but in the air already about $27^\circ$: on leaving the water it bends away from the normal. At $40^\circ$ in the water it already travels at almost $59^\circ$ in the air and lights up the stands far away.

When the tilt in the water reaches $48.8^\circ$, the ray in the air skims right along the surface. The diver tilts the torch by another hair's breadth. There is no longer any bright spot on the ceiling. The whole beam is reflected from the surface back into the water, as if the surface were a mirror, and shines on the other end of the pool. The light is trapped in the water.

It is trapped in the same way in the optical fibre that carries the broadcast of a match to your home: it is totally reflected from wall to wall of the fibre, for kilometres.

## Drugače: Korak za korakom s številkami

A converging lens has $f = 10\,\mathrm{cm}$. We place the object at different distances. Each time we calculate $\dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a}$ and the magnification $\dfrac{b}{a}$:

| $a$ | $b$ | magnification | image |
|---|---|---|---|
| $30\,\mathrm{cm}$ | $15\,\mathrm{cm}$ | $0.5$ | real, smaller |
| $20\,\mathrm{cm}$ | $20\,\mathrm{cm}$ | $1$ | real, same size |
| $15\,\mathrm{cm}$ | $30\,\mathrm{cm}$ | $2$ | real, larger |
| $5\,\mathrm{cm}$ | $-10\,\mathrm{cm}$ | $2$ | virtual, upright |

1. At $a = 30\,\mathrm{cm}$: $\dfrac{1}{b} = \dfrac{1}{10} - \dfrac{1}{30} = \dfrac{2}{30}$, so $b = 15\,\mathrm{cm}$.
2. At $a = 20\,\mathrm{cm} = 2f$ the object and the image are equally far away and equally large.
3. At $a = 15\,\mathrm{cm}$ we have $\dfrac{1}{b} = \dfrac{1}{10} - \dfrac{1}{15} = \dfrac{1}{30}$, so $b = 30\,\mathrm{cm}$.
4. At $a = 5\,\mathrm{cm}$ we have $\dfrac{1}{b} = \dfrac{1}{10} - \dfrac{1}{5} = -\dfrac{1}{10}$. A negative $b$ means a virtual image in front of the lens; we take the magnification as $\dfrac{|b|}{a} = 2$.

You see: the same lens gives a smaller, equal, larger or virtual image. The only thing that decides is where the object stands.

## Preveri se

? Three of the four devices work because of total internal reflection. Which one is the odd one out?
- the optical fibre that carries the television broadcast of a match
~ Light in the fibre is totally reflected from wall to wall, so it is an example of total internal reflection.
- the cut diamond sparkling on a trophy
~ The sparkle of a cut diamond arises because light is totally reflected inside it several times; diamond has a high $n$ and a small critical angle.
+ the magnifying glass with which the referee examines the photo finish
- the prism in binoculars that turns the image the right way up
~ The prism in binoculars acts as a mirror precisely because of total internal reflection at its face.
> A magnifying glass is a converging lens: it creates the image by refracting light, not by total internal reflection.

? What is the critical angle for light passing from glass ($n = 1.50$) into air?
- $48.2^\circ$
~ You get this angle if you measure the angle from the boundary instead of from the normal (using the cosine). We measure angles from the normal.
+ $41.8^\circ$
- $33.7^\circ$
~ This is $\arctan\dfrac{1}{1.50}$. The critical angle is given by the sine: $\sin\alpha_m = \dfrac{n_2}{n_1}$.
- There is no critical angle; total internal reflection happens only from air into glass.
~ Just the opposite: total internal reflection is possible only when light passes into a substance with a lower refractive index, so from glass into air.
> $\sin\alpha_m = \dfrac{1.00}{1.50} \approx 0.667$, so $\alpha_m \approx 41.8^\circ$.

? A ray passes from air into water and is refracted towards the normal. What is the cause?
- Water is denser than air and pushes the ray downwards.
~ Mass density does not decide: oil is less dense than water, yet it has a higher refractive index. What decides is the speed of light.
+ Light is slower in water than in air, so water has a higher refractive index.
- The angle of refraction is always $0.75$ of the angle of incidence, so it is smaller.
~ A constant ratio of the angles holds only approximately, for small angles. The law of refraction is about sines.
> A higher $n$ means a lower speed of light; from $n_1 \sin\alpha = n_2 \sin\beta$ it follows that at $n_2 > n_1$ the angle $\beta$ is smaller.

? A student calculates the image for a converging lens with $f = 10\,\mathrm{cm}$ and an object at $a = 15\,\mathrm{cm}$. (1) $\dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a}$. (2) $\dfrac{1}{b} = \dfrac{1}{10} - \dfrac{1}{15} = \dfrac{1}{30}$. (3) $b = 30\,\mathrm{cm}$. (4) Magnification $\dfrac{a}{b} = 0.5$, the image is smaller. Which step is wrong?
- step (1)
~ Step (1) is correct: we express $\dfrac{1}{b}$ from the lens equation.
- step (2)
~ The subtraction is correct: $\dfrac{3}{30} - \dfrac{2}{30} = \dfrac{1}{30}$.
- step (3)
~ From $\dfrac{1}{b} = \dfrac{1}{30}$ it does follow that $b = 30\,\mathrm{cm}$.
+ step (4)
> The magnification is $\dfrac{b}{a} = \dfrac{30}{15} = 2$: the image is twice as large. The fraction was inverted.

? A spearfisher stands on a rock and aims a harpoon at a fish that they see in the water at an angle in front of them. Where must they aim?
- Exactly where they see the fish.
~ The ray from the fish is refracted at the surface, so the eye places the fish somewhere other than where it really is.
- Above the fish, because the fish is really closer to the surface.
~ Just the opposite: it is the image we see that is shallower; the real fish is deeper.
+ Below the fish, because the fish is deeper than it seems.
> Light from the fish is refracted away from the normal as it leaves the water. The eye extends the ray straight back and sees the fish higher than it is, so the spearfisher must aim below its image.

? A ray falls from air onto glass ($n = 1.50$) at an angle of incidence of $30^\circ$. What is the angle of refraction? Enter the result in degrees to one decimal place.
= 19.5 ° | 0.1
~ 20.0 | The angle of refraction is not proportional to the angle of incidence: you divide the sine of the angle by $n$, not the angle.
~ 48.6 | You swapped the refractive indices: on entering glass the ray is refracted towards the normal, so $\beta < \alpha$.
> $\sin\beta = \dfrac{n_1 \sin\alpha}{n_2} = \dfrac{1.00 \cdot 0.500}{1.50} \approx 0.333$, so $\beta \approx 19.5^\circ$.

? A slide with a height of $4.0\,\mathrm{cm}$ is $10.2\,\mathrm{cm}$ in front of the lens of a projector with a focal length of $10\,\mathrm{cm}$. How tall is the image on the screen? Enter the result in centimetres.
= 200 cm | 5
~ 510 | This is the image distance $b$. You get the height of the image from the magnification $\dfrac{S}{P} = \dfrac{b}{a}$.
~ 0.08 | You inverted the magnification: $\dfrac{S}{P} = \dfrac{b}{a}$, not $\dfrac{a}{b}$.
~ 1.98 | The sign: $\dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a}$, not $\dfrac{1}{f} + \dfrac{1}{a}$. The object is beyond the focus, so the image is real and far behind the lens.
> $\dfrac{1}{b} = \dfrac{1}{10\,\mathrm{cm}} - \dfrac{1}{10.2\,\mathrm{cm}}$, $b = 510\,\mathrm{cm}$. $S = P \dfrac{b}{a} = 4.0\,\mathrm{cm} \cdot \dfrac{510}{10.2} = 200\,\mathrm{cm}$. Without intermediate rounding: $b = \dfrac{a f}{a - f} = 510\,\mathrm{cm}$, $\dfrac{S}{P} = \dfrac{f}{a - f} = 50$. The object is slightly further away than $f$, so the image is far away and greatly magnified.

:::simboli
\alpha | angle of incidence | | ° | measured from the normal
\alpha' | angle of reflection | \alpha' = \alpha | °
\beta | angle of refraction | n_1 \sin\alpha = n_2 \sin\beta | °
n | refractive index | n = \frac{c_0}{c} | –
n_1 | refractive index of the substance the light comes from | | –
n_2 | refractive index of the substance the light goes into | | –
c_0 | speed of light in a vacuum | | m/s | $3.00\cdot10^{8}\,\mathrm{m/s}$
c | speed of light in a substance | c = \frac{c_0}{n} | m/s
\alpha_m | critical angle | \sin\alpha_m = \frac{n_2}{n_1} | ° | only when $n_2 < n_1$
h | depth of the diver | | m
r | radius of the bright circle | r = h \tan\alpha_m | m
f | focal length | \frac{1}{f} = \frac{1}{a} + \frac{1}{b} | m | negative for a diverging lens
a | distance of the object from the lens | | m
b | distance of the image from the lens | \frac{1}{b} = \frac{1}{f} - \frac{1}{a} | m | negative for a virtual image
P | height of the object | | m
S | height of the image | S = P \cdot \frac{b}{a} | m
:::
