---
izvirnik: 9267165adf2f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a sunny day take a magnifying glass and a sheet of white paper. Hold the magnifying glass above the paper and slowly raise it. At a certain distance a small, sharp and very bright circle appears on the paper. This is not just a patch of light: it is an **image of the Sun**. Use a ruler to measure the distance from the magnifying glass to the paper. With an ordinary magnifying glass it is a few centimetres. Warning: never look at the Sun through a magnifying glass, and do not leave the circle on the paper for long, because it can catch fire.

Why does the image appear at exactly this distance? How large is it? In the same way, the objective of a telescope makes the image of the Moon that an astronomer photographs. Once you can draw the path of rays through a lens and to a mirror, you can solve such problems with a drawing, a ruler and a single ratio.

## Razlaga

**Plane mirror.** Light is reflected from a mirror so that the **angle of reflection** is equal to the **angle of incidence**; we measure both from the normal to the mirror. After reflection, rays from a point on the object spread out as if they came from a point behind the mirror. That is where we see the **image**. Because only the extensions of the rays cross there, not the rays themselves, the image is **virtual**: you cannot catch it on a screen.

The image in a plane mirror is the reflection of the object in the plane of the mirror: the same size, upright and as far **behind** the mirror as the object is in front of it.

*Vprašanje za sproti:* you stand $1.5\,\mathrm{m}$ in front of a mirror. How far from you is your image? *(Odgovor: $3\,\mathrm{m}$, because the image is another $1.5\,\mathrm{m}$ behind the mirror. If you walk towards the mirror at $1\,\mathrm{m/s}$, your image approaches you at $2\,\mathrm{m/s}$.)*

**How much mirror you need.** Because the two angles are equal, the ray from the top of your head that reaches your eyes is reflected from the mirror halfway between the top of your head and your eyes. The ray from your feet is reflected at half the height of your eyes. Between these two places lies half the distance from the top of your head to your eyes and half the distance from your eyes to your feet, together half your height. So the mirror in which you see all of yourself is half as tall as you are. An experiment for home: on the bathroom mirror, mark with sticky tape where you see the top of your head and your chin.

:::premisli
You take a step back from the mirror. Do you now see more of your body in it? Make a prediction, then check it with the marks on the mirror.
---
No. Both limits are set by halves of heights (top of the head and eyes, eyes and feet), and the distance does not come into the calculation at all. The marks stay in the same place, and the image of your face on the mirror is always half as tall as your face.
:::

**Converging lens.** A lens that is thicker in the middle than at the edge brings parallel rays together at one point. This point is the **focus** $F$. The distance from the lens to the focus is the **focal length** $f$. A lens has a focus on each side, at the same distance. The line through the centre of the lens, perpendicular to it, is the **optical axis**.

Rays from a very distant body, for example from the Sun, are almost parallel. That is why the image of the Sun forms at the focus. The distance you measured in the experiment with the magnifying glass is simply its focal length.

*Vprašanje za sproti:* where does the image of a star form if you catch it with a lens with $f = 20\,\mathrm{cm}$? *(Odgovor: $20\,\mathrm{cm}$ behind the lens, at the focus.)*

**Three principal rays.** To construct the image of a point, take two of these three rays:

1. a ray parallel to the optical axis passes through the focus on the other side after the lens;
2. a ray through the centre of the lens does not change direction;
3. a ray through the focus on the object's side travels parallel to the axis after the lens.

Where the rays cross after the lens is the image of that point. Such an image is **real**: you can catch it on a screen or a sheet of paper. Below, the object $P$ is $2\,\mathrm{cm}$ tall and stands $6\,\mathrm{cm}$ in front of a lens with a focal length of $2\,\mathrm{cm}$. All three rays cross $3\,\mathrm{cm}$ behind the lens, where the inverted image $S$ is, $1\,\mathrm{cm}$ tall.

:::risba skica
opis: A converging lens with a focal length of 2 cm. The object P, 2 cm tall, stands 6 cm in front of the lens. Ray 1 travels parallel to the axis to the lens and then through the focus behind the lens. Ray 2 goes straight through the centre of the lens. Ray 3 passes through the focus in front of the lens and then travels parallel to the axis. All three cross 3 cm behind the lens, where the inverted image S is, 1 cm tall.
območje: -7; -1,8 .. 4,5; 2,6
enota: 26
črta: -7; 0 -> 4,5; 0 | siva
črta: 0; -1,6 -> 0; 2,4 | modra debelo
točka: -2; 0 | F | pod
točka: 2; 0 | F | nad
puščica: -6; 0 -> -6; 2 | P | levo | zelena debelo
puščica: 3; 0 -> 3; -1 | S | desno | rdeča debelo
črta: -6; 2 -> 0; 2 -> 3; -1 | oranžna
črta: -6; 2 -> 3; -1 | oranžna
črta: -6; 2 -> 0; -1 -> 3; -1 | oranžna
napis: -3; 2 | 1 | nad
napis: -4,5; 1,5 | 2 | nad
napis: -1; -0,5 | 3 | pod
:::

What the image is like depends on where the object is. We denote the distance of the object from the lens by $a$ and the distance of the image by $b$:

| Object | Image | Size |
|---|---|---|
| $a > 2f$ | $f < b < 2f$ | diminished |
| $a = 2f$ | $b = 2f$ | same size |
| $f < a < 2f$ | $b > 2f$ | magnified |
| $a < f$ | in front of the lens | magnified |

In the first three rows the image is real and inverted: this is how a camera or a telescope (first row) and a projector (third row) work. In the last row it is virtual and upright; this is how a magnifying glass works.

In the simulation “Lenses and images” below, set the focal length to $4\,\mathrm{cm}$ and slowly move the object towards the lens from $12\,\mathrm{cm}$ to $4\,\mathrm{cm}$. Observe how the image grows and moves away from the lens.

:::premisli
What happens to the image just before the object reaches the focus, and when it passes it?
---
Just before the focus the image is enormous and very far behind the lens. At the focus the rays leave the lens parallel and there is no image (it is “at infinity”). When the object passes the focus, the rays spread out behind the lens: a virtual, upright image forms on the object's side, as with a magnifying glass.
:::

**Calculating instead of drawing.** The ray through the centre is a side of two similar right-angled triangles: one is formed by the object and the distance $a$, the other by the image and the distance $b$. So the ratio of the sizes is equal to the ratio of the distances:

$$\frac{S}{P} = \frac{b}{a}$$

We call the ratio $\dfrac{S}{P}$ the **magnification**. From the other pair of similar triangles (ray 1 through the focus) we also get the **lens equation**:

$$\frac{1}{a} + \frac{1}{b} = \frac{1}{f}$$

For a virtual image $b$ is negative, so in the magnification we take $|b|$. In the drawing above: $\dfrac{1}{6} + \dfrac{1}{3} = \dfrac{1}{6} + \dfrac{2}{6} = \dfrac{3}{6} = \dfrac{1}{2}$. Also, $\dfrac{S}{P} = \dfrac{3}{6} = \dfrac{1}{2}$.

*Vprašanje za sproti:* an object stands $4\,\mathrm{cm}$ in front of a lens with $f = 2\,\mathrm{cm}$. Where is the image? *(Odgovor: $\dfrac{1}{b} = \dfrac{1}{2} - \dfrac{1}{4} = \dfrac{1}{4}$, so $b = 4\,\mathrm{cm}$; the object is at $2f$ and the image is the same size.)*

## Rešeni primeri

### Example 1 (easier): a full-length mirror

Ana is $1.60\,\mathrm{m}$ tall and her eyes are $10\,\mathrm{cm}$ below the top of her head. How tall must a plane mirror on the wall be for her to see herself in it from head to foot? At what height above the floor are its lower and upper edges?

**Podatki:** height $H = 1.60\,\mathrm{m}$, eyes $10\,\mathrm{cm}$ below the top of the head, so $h_o = 1.50\,\mathrm{m}$
**Iščemo:** the height of the mirror and the heights of both edges

:::formula
Lower edge at $\dfrac{h_o}{2}$, upper edge at $\dfrac{H + h_o}{2}$; height of the mirror $\dfrac{H}{2}$.
:::

**Rešitev:**

1. Light from the feet is reflected into the eyes at half the height of the eyes, because the angles of incidence and reflection are equal: the lower edge is at $1.50 : 2 = 0.75\,\mathrm{m}$.
2. Light from the top of the head is reflected halfway between the top of the head and the eyes: the upper edge is at $(1.60 + 1.50) : 2 = 1.55\,\mathrm{m}$.
3. Height of the mirror: $1.55 - 0.75 = 0.80\,\mathrm{m}$, which is exactly half of Ana's height.
4. Answer: the mirror is $0.80\,\mathrm{m}$ tall, its lower edge is at $0.75\,\mathrm{m}$ and its upper edge at $1.55\,\mathrm{m}$. Ana's distance from the wall does not matter.

### Example 2: an image through a converging lens

An object $2\,\mathrm{cm}$ tall stands $30\,\mathrm{cm}$ in front of a converging lens with a focal length of $10\,\mathrm{cm}$. Where does the image form, how large is it and what kind of image is it?

**Podatki:** $P = 2\,\mathrm{cm}$, $a = 30\,\mathrm{cm}$, $f = 10\,\mathrm{cm}$
**Iščemo:** the image distance $b$, the image size $S$, the type of image

:::formula
$\dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a}$ and $S = P \cdot \dfrac{b}{a}$
:::

**Rešitev:**

1. First we classify: $a = 30\,\mathrm{cm}$ is more than $2f = 20\,\mathrm{cm}$, so the image will be real, inverted and diminished.
2. From the lens equation: $\dfrac{1}{10} - \dfrac{1}{30} = \dfrac{1}{15}$, so $\dfrac{1}{b} = \dfrac{1}{15}\,\mathrm{cm}^{-1}$.
3. We turn the fraction upside down: $b = 15\,\mathrm{cm}$. This lies between $f$ and $2f$, as the table predicts.
4. Size: $S = 2 \cdot \dfrac{15}{30}\,\mathrm{cm} = 1\,\mathrm{cm}$.
5. Answer: the image forms $15\,\mathrm{cm}$ behind the lens, it is $1\,\mathrm{cm}$ tall, real and inverted.

### Example 3 (harder): how large is the image of the Moon in a telescope

The objective of a telescope is a converging lens with a focal length of $1.2\,\mathrm{m}$. The Moon has a diameter of $3470\,\mathrm{km}$ and is $384\,000\,\mathrm{km}$ away from us. How large is the image of the Moon made by the objective?

**Podatki:** $f = 1.2\,\mathrm{m}$, diameter of the Moon $P = 3470\,\mathrm{km}$, distance $a = 384\,000\,\mathrm{km}$
**Iščemo:** the image size $S$

:::formula
$\dfrac{S}{P} = \dfrac{b}{a}$; for a very distant object $b \approx f$
:::

**Rešitev:**

1. The Moon is incomparably farther away than $f$, so $\dfrac{1}{a}$ is almost zero and the lens equation gives $b \approx f = 1.2\,\mathrm{m}$. The image is at the focus, as with the Sun and the magnifying glass.
2. Magnification: $\dfrac{S}{P} = \dfrac{b}{a}$, so $S = P \cdot \dfrac{f}{a}$.
3. The units km cancel: $S = 1.2 \cdot \dfrac{3470}{384\,000}\,\mathrm{m} \approx 0.0108\,\mathrm{m}$.
4. Answer: the image of the Moon has a diameter of approximately $10.8\,\mathrm{mm}$, which is slightly more than a centimetre. A longer focal length would give a larger image.

### Example 4: your turn – a projector of the starry sky

To present the constellations, you use a converging lens to project a slide onto a screen that is $1.2\,\mathrm{m}$ from the lens. The image on the screen is $3$ times as large as the slide. How far from the lens is the slide, and what is the focal length of the lens?

**Podatki:** $b = 1.2\,\mathrm{m}$, magnification $\dfrac{S}{P} = 3$
**Iščemo:** the distance of the slide $a$ and the focal length $f$

:::formula
$\dfrac{S}{P} = \dfrac{b}{a}$ and $\dfrac{1}{f} = \dfrac{1}{a} + \dfrac{1}{b}$
:::

**Rešitev:**

1. The image is $3$ times as large, so it is also $3$ times as far from the lens as the slide: $a = 1.2 : 3 = 0.4\,\mathrm{m}$.
2. Put $a$ and $b$ into the lens equation and calculate $f$ yourself. Then check:

:::premisli
What is the focal length?
---
$\dfrac{1}{0.4} + \dfrac{1}{1.2} = \dfrac{10}{3}$, so $\dfrac{1}{f} = \dfrac{10}{3}\,\mathrm{m}^{-1}$ and $f = 0.3\,\mathrm{m} = 30\,\mathrm{cm}$. Check: $a = 40\,\mathrm{cm}$ lies between $f$ and $2f$, so the image really is magnified and real.
:::

## Pogoste napake

- **“If I step farther from the mirror, I see more of myself.”** No: the height of mirror you need is always half your height, regardless of the distance. The distance changes only how much of the space behind you you can see.
- **“The image is on the surface of the mirror.”** The image is behind the mirror, as far away as the object is in front of it. So the distance from you to the image is twice the distance to the mirror.
- **Swapping two principal rays.** The parallel ray passes through the focus *after* the lens. The ray that passes through the focus *before* the lens travels parallel after the lens. A wrongly drawn ray gives the image in the wrong place.
- **“If I cover half of the lens, half of the image disappears.”** Each point of the object sends rays across the whole lens, and each part of the lens directs them to the same point of the image. When you cover half of the lens, the image is still complete, only dimmer.
- **Forgetting to invert the fraction.** From $\dfrac{1}{b} = \dfrac{1}{15}\,\mathrm{cm}^{-1}$ it follows that $b = 15\,\mathrm{cm}$, not $b = \dfrac{1}{15}\,\mathrm{cm}$. Likewise, it is not true that $f = a + b$: the lens equation adds reciprocals.

## Povzetek

- Plane mirror: the angle of reflection is equal to the angle of incidence; the image is virtual, upright, the same size and as far behind the mirror as the object is in front.
- To see your full length you need a mirror half your height, regardless of the distance.
- A converging lens brings parallel rays together at the focus $F$ at a distance $f$; the image of a very distant body forms at the focus.
- Principal rays: the parallel ray passes through the focus after the lens, the ray through the centre goes straight on, the ray through the focus travels parallel after the lens.
- Lens equation $\dfrac{1}{a} + \dfrac{1}{b} = \dfrac{1}{f}$ and magnification $\dfrac{S}{P} = \dfrac{|b|}{a}$. For $a > f$ the image is real and inverted, for $a < f$ virtual and upright ($b < 0$).

## Drugače: Na sliki

You get the image in a plane mirror by reflection in a line, which you know from maths. Ana ($1.60\,\mathrm{m}$ tall, eyes at $1.50\,\mathrm{m}$) stands $1\,\mathrm{m}$ in front of the mirror, and her image is $1\,\mathrm{m}$ behind it. You draw the rays into her eyes as straight lines from the eyes to the image of the top of her head and to the image of her feet; where they cross the wall are the edges of the mirror:

:::risba skica
opis: Ana, 1.60 m tall, stands 1 m in front of a vertical mirror, and her image stands 1 m behind the mirror. The lines from Ana's eyes at a height of 1.50 m to the image of the top of her head and to the image of her feet cross the mirror at heights of 1.55 m and 0.75 m. Between these heights is the mirror, 0.80 m tall.
območje: -1,6; -0,1 .. 1,9; 1,9
enota: 85
črta: -1,6; 0 -> 1,9; 0 | siva
črta: 0; 0 -> 0; 1,85 | siva črtkano
črta: 0; 0,75 -> 0; 1,55 | modra debelo
puščica: 1; 0 -> 1; 1,6 | Ana | desno | zelena debelo
puščica: -1; 0 -> -1; 1,6 | image | levo | zelena črtkano
točka: 1; 1,5 | eyes | desno
črta: 1; 1,5 -> -1; 1,6 | oranžna
črta: 1; 1,5 -> -1; 0 | oranžna
napis: 0; 1,55 | 1,55 m | levo
napis: 0; 0,75 | 0,75 m | levo
:::

The thick line on the wall is the part of the mirror that is needed. If you move Ana farther away, the image moves too, and both lines still cross the wall at the same heights.

## Drugače: Bolj natančno

**Where the lens equation comes from.** The ray through the centre gives $\dfrac{S}{P} = \dfrac{b}{a}$. Ray 1, passing through the focus after the lens, forms a triangle with height $P$ at the lens and a triangle with height $S$ at the image. The first has base $f$, the second $b - f$, so $\dfrac{S}{P} = \dfrac{b - f}{f}$. When you equate the two ratios, you get $b f = a b - a f$. If you divide everything by $a b f$, you are left with $\dfrac{1}{a} = \dfrac{1}{f} - \dfrac{1}{b}$, which is the lens equation.

**Two mirrors at an angle.** Two mirrors that form an angle $\alpha$ give multiple images, because the image in one mirror becomes the object for the other. If $360^\circ : \alpha$ is an even whole number, the number of images is $360^\circ : \alpha - 1$. At $90^\circ$ there are $3$ images, at $60^\circ$ there are $5$.

**Rotating a mirror.** If you rotate a mirror through an angle $\varphi$, the normal rotates through $\varphi$. The angle of incidence changes by $\varphi$ and so does the angle of reflection, so the reflected ray rotates through $2\varphi$. This is the basis of instruments that measure small rotations, where a “pointer” of light travels a long way on a distant wall.

**Where the equation is valid.** The lens equation is valid for thin lenses and rays close to the optical axis. Rays near the edge of a thick lens come together slightly closer to the lens, so the image is not perfectly sharp. In telescopes this is corrected with compound objectives.

## Preveri se

? The drawing shows three rays from the top of an object through a converging lens; the points $F$ are the two foci. Which ray is drawn **incorrectly**?
:::risba skica
opis: A converging lens with foci 2 units to the left and right of the lens. The object is 6 units in front of the lens and 2 units tall. Ray A travels parallel to the axis to the lens and then through the right-hand focus. Ray B goes straight through the centre of the lens. Ray C passes through the left-hand focus to the lens and then at an angle through the right-hand focus.
območje: -7; -2,2 .. 4,5; 2,6
enota: 26
črta: -7; 0 -> 4,5; 0 | siva
črta: 0; -2 -> 0; 2,4 | modra debelo
točka: -2; 0 | F | nad
točka: 2; 0 | F | nad
puščica: -6; 0 -> -6; 2 | P | levo | zelena debelo
črta: -6; 2 -> 0; 2 -> 4; -2 | oranžna
črta: -6; 2 -> 3; -1 | oranžna
črta: -6; 2 -> 0; -1 -> 4; 1 | oranžna
napis: -3; 2 | A | nad
napis: -4,5; 1,5 | B | nad
napis: 4; 1 | C | desno
:::
- ray A
~ Ray A is parallel to the axis, so it passes through the focus after the lens. That is how it is drawn.
- ray B
~ A ray through the centre of the lens does not change direction. That is how it is drawn.
+ ray C
- They are all drawn correctly.
~ Ray C passes through the focus in front of the lens. Such a ray travels parallel to the axis after the lens, not through the other focus.
> A ray through the focus in front of the lens emerges parallel to the axis. Ray C should continue horizontally from the lens.

? With a magnifying glass with a focal length of $5\,\mathrm{cm}$ you catch an image of the Sun. The Sun has a diameter of approximately $1.4$ million km and is approximately $150$ million km away. Estimate the diameter of the image in millimetres.
= 0.47 mm | 0.05
~ 0.047 | This is the result in centimetres. $0.047\,\mathrm{cm} = 0.47\,\mathrm{mm}$.
~ 5357 | You inverted the ratio: the image is much smaller than the focal length, not larger.
> The image is at the focus, $b \approx 50\,\mathrm{mm}$. $S = 50\,\mathrm{mm} \cdot \dfrac{1.4}{150} \approx 0.47\,\mathrm{mm}$.

? You cover the upper half of the lens with dark paper. What happens to the image on the screen, and why?
- The upper half of the image disappears, because it was made by the upper half of the lens.
~ Every part of the lens contributes to all the points of the image. There is no part of the lens that makes only one part of the image.
- The lower half of the image disappears, because the image is inverted.
~ Even with an inverted image, no part disappears: every point of the image still receives rays through the lower half of the lens.
+ The image stays complete, but it is dimmer.
- The image moves to a different place.
~ The position of the image is determined by $a$ and $f$, which do not change. The rays that still pass through the lens come together at the same points.
> From every point of the object, rays travel across the whole lens and come together at the same point of the image. Without half of the lens, half as much light reaches each point.

? A converging lens with a focal length of $20\,\mathrm{cm}$ makes an image on a screen that is $4$ times as large as the object. How far from the lens is the object, in cm?
= 25 cm | 0.5
~ 100 | This is the image distance $b = 4a$. The question asks about the object.
~ 5 | You do not divide the focal length by the magnification. Use $b = 4a$ in the lens equation.
> $b = 4a$, so $\dfrac{1}{a} + \dfrac{1}{4a} = \dfrac{5}{4a} = \dfrac{1}{20}$ and $a = 25\,\mathrm{cm}$ (the image is $100\,\mathrm{cm}$ behind the lens).

? On the Moon, astronauts left reflectors made of mirrors that are perpendicular to each other. A laser beam from Earth is reflected from both. Where does the beam go after the second reflection (in a plane perpendicular to both mirrors)?
- Perpendicular to the incident beam.
~ It would go perpendicular only after reflection from one mirror at an angle of $45^\circ$. After the second reflection it turns once more.
- It depends on the angle at which it hits the first mirror.
~ This is exactly the trick: the direction of the returned beam does not depend on the angle of incidence.
+ Back, parallel to the incident beam, whatever the angle of incidence.
> Each mirror reverses one direction of the beam's motion: the first left-right, the second up-down. When both are reversed, the beam goes exactly backwards, so it returns to the laser on Earth.

<<RACUN
vrednost: 2*1.5 | 3
vrednost: 2*1 | 2
vrednost: 1.5/2 | 0.75
vrednost: (1.6+1.5)/2 | 1.55
vrednost: 1.55-0.75 | 0.8
resi: 1/6+1/b=1/2 | b | 3
resi: 1/4+1/b=1/2 | b | 4
resi: 1/30+1/b=1/10 | b | 15
vrednost: 2*15/30 | 1
vrednost: 1.2*3470/384000 | 0.0108
vrednost: 1.2/3 | 0.4
resi: 1/0.4+1/1.2=1/f | f | 0.3
vrednost: 50*1.4/150 | 0.47
resi: 1/a+1/(4*a)=1/20 | a | 25
>>

:::simboli
F | focus | | | the point where parallel rays come together
f | focal length | \dfrac{1}{f} = \dfrac{1}{a} + \dfrac{1}{b} | m
a | distance of the object from the lens | | m
b | distance of the image from the lens | \dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a} | m | for a very distant object $b \approx f$
P | size of the object | | m
S | size of the image | S = P \cdot \dfrac{\lvert b \rvert}{a} | m
H | height of the person | | m
h_o | height of the eyes above the floor | | m
:::
