---
izvirnik: dbbb9dac3b9a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1619 Johannes Kepler published the book *Harmonices Mundi* (The Harmony of the World). He was searching for the “music of the spheres”: he believed that the motions of the planets are arranged like musical intervals. He found an interesting match. When the Earth is closest to the Sun, it moves around it faster than when it is farthest away. The ratio of the two angular velocities, seen from the Sun, is approximately $16 : 15$. In music this is a semitone step, from mi to fa.

In the same book he published another rule, which today we call Kepler's third law: a planet that is farther from the Sun needs much more time for one revolution. More precisely: the square of the period is proportional to the cube of the distance from the Sun, $t_0^2 \propto r^3$. Kepler could describe **how** the planets move, but he could not correctly explain **why**. He suspected that some force from the Sun drives the planets, but he described it wrongly. What actually keeps them in their orbits?

The answer was later given by Isaac Newton with the law of gravitation. With it we can now calculate how fast a space station must fly and at what altitude a satellite must orbit for us to watch television or listen to the radio from it.

## Razlaga

**Two bodies in a picture.** Let's start with a drawing of two spheres. Each pulls the other towards itself.

:::risba skica
opis: Two spheres, on the left a larger one with mass m₁, on the right a smaller one with mass m₂. On each acts an equally long arrow of the gravitational force towards the other sphere. Below, the distance r between the centres of the spheres is marked.
območje: 0; -2,4 .. 10; 2
krog: 2; 0 | 1,2 | modra
krog: 8; 0 | 0,7 | oranžna
točka: 2; 0 | m_1 | pod
točka: 8; 0 | m_2 | pod
puščica: 3,3; 0 -> 4,8; 0 | F_g | nad | puščica
puščica: 7,2; 0 -> 5,7; 0 | F_g | nad | puščica
črta: 2; -1,8 -> 8; -1,8 | siva
črta: 2; -1,5 -> 2; -2,1 | siva
črta: 8; -1,5 -> 8; -2,1 | siva
napis: 5; -1,8 | r (between the centres) | pod
podnapis: The bodies attract each other with equally large forces; we measure r from centre to centre.
:::

We read three things from the drawing. The forces are equally long and point in opposite directions, as Newton's third law requires. The force acts along the line joining the centres. We measure the distance $r$ between the **centres**, not between the surfaces.

**How does the force depend on distance?** Newton compared two bodies accelerated by the Earth: an apple at the surface and the Moon. The Moon is approximately $60$ Earth radii ($384\,000\,\mathrm{km}$) from the centre of the Earth and goes around it in $27.3$ days. We calculate its centripetal acceleration from uniform circular motion.

| Body | distance $r$ | acceleration |
|---|---|---|
| apple | $1\,R_Z$ | $9.81\,\mathrm{m/s^2}$ |
| Moon | $60\,R_Z$ | $0.00272\,\mathrm{m/s^2}$ |

The distance is $60$ times larger, and the acceleration $9.81 : 0.00272 \approx 3600$ times smaller. And $60^2 = 3600$. So the attraction of the Earth is **inversely proportional to the square of the distance**: at twice the distance it is four times smaller, at three times the distance nine times smaller.

**How does the force depend on the masses?** The Earth pulls a body with twice the mass with twice the force (the weight $mg$). Because the bodies act on each other equally, the force must also grow in the same way with the mass of the other body. If it were proportional only to $m_1$, the force of the apple on the Earth would be different from the force of the Earth on the apple, which violates Newton's third law. That is why it contains the product $m_1 m_2$. We write all this together as the **law of gravitation**:

$$F_g = G\,\frac{m_1 m_2}{r^2}$$

$G = 6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$ is the **gravitational constant**, the same for all bodies in the universe. The law holds exactly for spherically symmetric bodies (e.g. homogeneous spheres) and for bodies that are small compared with the distance between them. Because $G$ is so small, the attraction between objects in a room is negligible. It becomes noticeable when at least one body is gigantic, like a planet.

**Gravitational acceleration at different distances.** For a body of mass $m$ on the surface of the Earth we substitute the mass of the Earth $M_Z = 5.97 \cdot 10^{24}\,\mathrm{kg}$ and $r = R_Z = 6370\,\mathrm{km}$. The force must be exactly the weight $mg$:

$$G\,\frac{M_Z\, m}{R_Z^2} = m g$$

$$g = \frac{G M_Z}{R_Z^2}$$

The numerator is $G M_Z = 6.67 \cdot 10^{-11} \cdot 5.97 \cdot 10^{24} \approx 3.98 \cdot 10^{14}\,\mathrm{m^3/s^2}$; we will need this product for satellites. From this we get $g \approx 9.81\,\mathrm{m/s^2}$. Higher above the Earth or on another planet the gravitational acceleration is different: $g = \dfrac{G M}{r^2}$.

:::premisli
A satellite orbits $6370\,\mathrm{km}$ above the surface of the Earth. What fraction of its weight on the ground does it have there? Make a prediction before you look at the graph below.
---
A quarter. The altitude is one Earth radius, so the satellite is $2\,R_Z$ from the centre. The distance from the centre has doubled, so the force is four times smaller. If you take only the altitude for $r$, you get a wrong result.
:::

:::risba graf
opis: Graph of the gravitational acceleration g against the distance r from the centre of the Earth, measured in Earth radii, from 1 to 8. The curve falls more and more slowly. In the app a slider selects the distance; the chosen value is r = {d} times the Earth's radius, where g = {9.81/(d*d):.2} m/s².
x: 0 .. 8 | 1 | r [R_Z]
y: 0 .. 12 | 2 | g [m/s^2]
drsnik: d | 1 .. 6 | 0,5 | 2 | distance from the centre in Earth radii
f: 9.81/x^2 | modra | 1 .. 8
črta: d; 0 -> d; 9.81/d^2 | siva črtkano
točka: d; 9.81/d^2 | {9.81/(d*d):.2} | nad desno | oranžna
podnapis: At r = {d} times the Earth's radius, g = {9.81/(d*d):.2} m/s²: the surface value divided by {d*d}.
:::

Check your prediction on the graph. In the app, move the slider from $1$ to $6$. Notice: at $r = 2\,R_Z$ we have $g \approx 2.45\,\mathrm{m/s^2}$, a quarter of the value on the ground, and at $3\,R_Z$ only a ninth, approximately $1.09\,\mathrm{m/s^2}$. The curve flattens quickly but never drops to zero.

:::premisli
An apple pulls the Earth with a force as large as that with which the Earth pulls the apple. Why, then, does the apple fall to the Earth and not the Earth to the apple?
---
Equal force does not mean equal acceleration. By Newton's second law $a = \dfrac{F}{m}$. The mass of the Earth is more than $10^{25}$ times larger than the mass of the apple, so its acceleration is immeasurably small.
:::

**Satellites and planets.** A stone on a string moves in a circle because the string provides the centripetal force. A satellite has no string; gravitation takes over its role.

:::risba skica
opis: The Earth at the centre and a satellite in a circular orbit above it. The gravitational force on the satellite acts downwards towards the centre of the Earth, and the velocity v points horizontally along the tangent. On the right the distance from the centre to the orbit is divided into the Earth's radius and the altitude h; together this is r.
območje: -5,6; -6,6 .. 5,6; 6,4
enota: 26
črta: 5,00; 0,00 -> 4,94; 0,78 -> 4,76; 1,55 -> 4,46; 2,27 -> 4,05; 2,94 -> 3,54; 3,54 -> 2,94; 4,05 -> 2,27; 4,46 -> 1,55; 4,76 -> 0,78; 4,94 -> 0,00; 5,00 -> -0,78; 4,94 -> -1,55; 4,76 -> -2,27; 4,46 -> -2,94; 4,05 -> -3,54; 3,54 -> -4,05; 2,94 -> -4,46; 2,27 -> -4,76; 1,55 -> -4,94; 0,78 -> -5,00; 0,00 -> -4,94; -0,78 -> -4,76; -1,55 -> -4,46; -2,27 -> -4,05; -2,94 -> -3,54; -3,54 -> -2,94; -4,05 -> -2,27; -4,46 -> -1,55; -4,76 -> -0,78; -4,94 -> 0,00; -5,00 -> 0,78; -4,94 -> 1,55; -4,76 -> 2,27; -4,46 -> 2,94; -4,05 -> 3,54; -3,54 -> 4,05; -2,94 -> 4,46; -2,27 -> 4,76; -1,55 -> 4,94; -0,78 -> 5,00; 0,00 | siva črtkano
krog: 0; 0 | 2,5 | modra
točka: 0; 0 | | | modra
napis: -1,1; -1,2 | Earth | sredina
točka: 0; 5 | satellite | nad levo | oranžna
puščica: 0; 5 -> 2,4; 5 | v | nad | puščica
puščica: 0; 5 -> 0; 3,3 | F_g | levo | puščica debelo
črta: 0; 0 -> 5; 0 | siva
napis: 1,25; 0 | R_Z | nad
napis: 3,75; 0 | h | nad
točka: 2,5; 0 | | | siva
črta: 0; -5,9 -> 5; -5,9 | siva
črta: 0; -5,6 -> 0; -6,2 | siva
črta: 5; -5,6 -> 5; -6,2 | siva
napis: 2,5; -5,9 | r = R_Z + h | pod
podnapis: Gravitation points towards the centre, the velocity along the tangent.
:::

In the drawing the force $F_g$ points towards the centre and the velocity $v$ is perpendicular to it. The force does not slow the satellite down, it only bends its direction. For a circular orbit the gravitational force must be exactly equal to the required centripetal force:

$$G\,\frac{M m}{r^2} = \frac{m v^2}{r}$$

$$v = \sqrt{\frac{G M}{r}}$$

Here $M$ is the mass of the central body. The mass of the satellite $m$ cancels out: a small satellite and a large station in the same orbit fly equally fast.

Farther from the centre the speed is smaller and the path around is longer, so the period increases quickly. We substitute the speed into $t_0 = \dfrac{2\pi r}{v}$ and square it:

$$t_0^2 = \frac{4\pi^2}{G M}\, r^3$$

The fraction in front of $r^3$ depends only on the mass of the central body. The ratio $\dfrac{t_0^2}{r^3}$ is the same for all the planets around the Sun. This is Kepler's rule from 1619, which Newton had now also explained. For an elliptical orbit, instead of $r$ we use the **semi-major axis**, half of the longest diameter of the ellipse.

:::risba graf
opis: Speed of a satellite in a circular orbit around the Earth against the orbital radius r in thousands of kilometres, from 6.37 to 60. Marked are the ISS at 6.79 and 7.66 km/s, the GPS satellites at 26.6 and 3.87 km/s, and geostationary satellites at 42.2 and 3.07 km/s. In the app a slider selects the radius; the chosen value is r = {s} thousand km, where v = {sqrt(398.6/s):.2} km/s and the period is {2*pi*s/sqrt(398.6/s)/3.6:.1} h.
x: 0 .. 60 | 10 | r [1000 km]
y: 0 .. 9 | 1 | v [km/s]
drsnik: s | 6,8 .. 42,2 | 0,2 | 10 | orbital radius in thousands of km
f: sqrt(398.6/x) | modra | 6,37 .. 60
točka: 6,79; 7,66 | ISS | levo
točka: 26,6; 3,87 | GPS | nad
točka: 42,2; 3,07 | GEO | pod
črta: s; 0 -> s; sqrt(398.6/s) | oranžna črtkano
točka: s; sqrt(398.6/s) | {sqrt(398.6/s):.2} | nad desno | oranžna
podnapis: At r = {s} thousand km, v = {sqrt(398.6/s):.2} km/s and one revolution takes {2*pi*s/sqrt(398.6/s)/3.6:.1} h.
:::

The label GEO on the graph means a geostationary orbit (Example 3). In the app, move the slider from the ISS towards GEO. Notice two things: the speed falls, while the period increases much faster, from approximately $1.5\,\mathrm{h}$ to $24\,\mathrm{h}$. The radius increases by a factor of about $6$, and the period by a factor of about $16$, because $t_0$ grows as $r^{3/2}$.

In the simulation below (“The law of gravitation and orbits”) set the initial speed to $1.00$ times the circular speed: the orbit is a circle. Then reduce it to $0.80$. The orbit becomes an ellipse, and the planet is faster close to the star than far from it. This is the same phenomenon that Kepler wrote down as a semitone for the Earth. The Earth's orbit is almost a circle, so for the Earth the difference is only $16 : 15$.

## Rešeni primeri

### Example 1: two concert grand pianos

Two concert grand pianos stand on a large stage. Say each has a mass of approximately $480\,\mathrm{kg}$ and their centres of gravity are $5\,\mathrm{m}$ apart. With what force do they attract each other? Compare it with the weight of a piano. Treat the pianos as point bodies; because they are not spheres, you get only the order of magnitude.

**Podatki:** $m_1 = m_2 = 480\,\mathrm{kg}$, $r = 5\,\mathrm{m}$, $G = 6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the gravitational force $F_g$ between the pianos

:::formula
$F_g = G\,\dfrac{m_1 m_2}{r^2}$
:::

**Rešitev:**

1. Product of the masses: $480 \cdot 480 = 230\,400$, so $230\,400\,\mathrm{kg^2}$. Square of the distance: $5^2 = 25$, so $25\,\mathrm{m^2}$.
2. We substitute into the law: $F_g = 6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2} \cdot \dfrac{230\,400\,\mathrm{kg^2}}{25\,\mathrm{m^2}} \approx 6.1 \cdot 10^{-7}\,\mathrm{N}$.
3. The weight of a piano for comparison: $480 \cdot 9.81 = 4708.8$, so about $4710\,\mathrm{N}$, which is more than a billion times as much.
4. Answer: the pianos attract each other with a force of the order of $6 \cdot 10^{-7}\,\mathrm{N}$. Friction with the floor is incomparably larger, so they do not move.

### Example 2: a drum kit on the Moon

For a concert in a lunar base a band would bring a drum kit with a mass of $40\,\mathrm{kg}$. What is its weight on the Moon and how many times smaller is it than on Earth? The mass of the Moon is $7.35 \cdot 10^{22}\,\mathrm{kg}$, its radius $1740\,\mathrm{km}$.

**Podatki:** $m = 40\,\mathrm{kg}$, $M_L = 7.35 \cdot 10^{22}\,\mathrm{kg}$, $R_L = 1740\,\mathrm{km}$, $G = 6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$, on Earth $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the weight $F_L$ on the Moon and its ratio to the weight on Earth

:::formula
$g_L = \dfrac{G M_L}{R_L^2}$, then $F_L = m\, g_L$
:::

**Rešitev:**

1. The radius in metres, because $G$ is in metres: $R_L = 1.74 \cdot 10^6\,\mathrm{m}$, $R_L^2 \approx 3.03 \cdot 10^{12}\,\mathrm{m^2}$.
2. Numerator: $G M_L \approx 4.90 \cdot 10^{12}\,\mathrm{N\,m^2/kg}$.
3. Gravitational acceleration on the Moon: $g_L \approx \dfrac{4.90 \cdot 10^{12}}{3.03 \cdot 10^{12}}\,\mathrm{m/s^2} \approx 1.62\,\mathrm{m/s^2}$.
4. Weight on the Moon: $40 \cdot 1.62 = 64.8$, so $F_L \approx 65\,\mathrm{N}$. On Earth: $40 \cdot 9.81 = 392.4$, so about $392\,\mathrm{N}$.
5. Ratio: $9.81 : 1.62 \approx 6.1$.
6. Answer: on the Moon the drum kit weighs about $65\,\mathrm{N}$, approximately six times less than on Earth. Its mass stays $40\,\mathrm{kg}$, so it is just as hard to accelerate or stop.

### Example 3: a satellite for television and radio

A satellite from which we receive television and radio programmes must be above the same place on the equator all the time. So it goes around the Earth in the same time as the Earth turns on its axis: in $23\,\mathrm{h}\,56\,\mathrm{min}$. At what altitude above the surface does it orbit?

**Podatki:** $t_0 = 23\,\mathrm{h}\,56\,\mathrm{min}$, $G M_Z = 3.98 \cdot 10^{14}\,\mathrm{m^3/s^2}$, $R_Z = 6370\,\mathrm{km}$
**Iščemo:** orbital radius $r$ and altitude $h$ above the surface

:::formula
$t_0^2 = \dfrac{4\pi^2}{G M_Z}\, r^3$, so $r = \sqrt[3]{\dfrac{G M_Z\, t_0^2}{4\pi^2}}$; then $h = r - R_Z$
:::

**Rešitev:**

1. The time in seconds: $23 \cdot 3600 + 56 \cdot 60 = 86\,160$, so $t_0 = 86\,160\,\mathrm{s}$.
2. Square of the time: $t_0^2 \approx 7.42 \cdot 10^{9}\,\mathrm{s^2}$.
3. Under the root: $\dfrac{G M_Z\, t_0^2}{4\pi^2} \approx 7.48 \cdot 10^{22}\,\mathrm{m^3}$.
4. Cube root: $r \approx 4.214 \cdot 10^7\,\mathrm{m} = 42\,140\,\mathrm{km}$. This is the orbital radius, measured from the **centre**.
5. Altitude above the surface: $h = 42\,140\,\mathrm{km} - 6370\,\mathrm{km} \approx 35\,800\,\mathrm{km}$, because we subtract the Earth's radius.
6. Answer: the satellite orbits approximately $35\,800\,\mathrm{km}$ above the equator. We call such an orbit **geostationary**. That is why the satellite dish on a house looks at the same point in the sky all the time.

### Example 4: now it's your turn

In 2013 the astronaut Chris Hadfield recorded the song *Space Oddity* with a guitar on the International Space Station (ISS); the music video is often cited as the first one filmed in space. The station moves in a circle with a radius of $6790\,\mathrm{km}$ around the centre of the Earth. How fast does it fly and how long does one revolution take, i.e. one “verse” around the Earth?

**Podatki:** $r = 6790\,\mathrm{km}$, $G M_Z = 3.98 \cdot 10^{14}\,\mathrm{m^3/s^2}$
**Iščemo:** speed $v$ and period $t_0$

:::formula
$v = \sqrt{\dfrac{G M_Z}{r}}$, then $t_0 = \dfrac{2\pi r}{v}$
:::

**Rešitev:**

1. We convert: $r = 6.79 \cdot 10^6\,\mathrm{m}$.
2. $\dfrac{G M_Z}{r} \approx 5.86 \cdot 10^7\,\mathrm{m^2/s^2}$; circumference of the orbit $2\pi r \approx 4.27 \cdot 10^7\,\mathrm{m}$.
3. Calculate the square root and then the period yourself, then check:

:::premisli
Predict first: will the ISS be faster or slower than the geostationary satellite from Example 3? Then calculate $v$ and $t_0$.
---
Faster, because it is closer to the centre of the Earth. $v = \sqrt{5.86 \cdot 10^7}\,\mathrm{m/s} \approx 7660\,\mathrm{m/s}$ and $t_0 = \dfrac{4.27 \cdot 10^7\,\mathrm{m}}{7660\,\mathrm{m/s}} \approx 5570\,\mathrm{s}$, which is about $93\,\mathrm{min}$. Because $86\,400\,\mathrm{s} : 5570\,\mathrm{s} \approx 15.5$, Hadfield went around the Earth 15 to 16 times a day.
:::

## Pogoste napake

- **Distance from the surface.** You put the distance between the centres into the law. For the ISS, which is $420\,\mathrm{km}$ above the ground, $r = 6370\,\mathrm{km} + 420\,\mathrm{km} = 6790\,\mathrm{km}$, not $420\,\mathrm{km}$. If you put in $420\,\mathrm{km}$, you get a gravitational acceleration of a few thousand $\mathrm{m/s^2}$, which cannot be true.
- **“Twice as far, half the force.”** The distance is squared in the denominator. Twice the distance means a force four times smaller, three times the distance a force nine times smaller.
- **“The Earth pulls the apple more strongly than the apple pulls the Earth.”** The forces are equal in size and point in opposite directions. Only the accelerations differ, because the masses are very different.
- **“There is no gravity on the ISS.”** At the altitude of the station ($420\,\mathrm{km}$) the gravitational acceleration is still about $8.6\,\mathrm{m/s^2}$. The astronauts and Hadfield's guitar float because, together with the station, they are in free fall around the Earth.
- **“A higher satellite must fly faster” or “a heavier satellite must fly faster”.** From $v = \sqrt{\dfrac{G M}{r}}$ it follows that the speed is smaller in a higher orbit, while the mass of the satellite does not appear at all.

## Povzetek

- Law of gravitation: $F_g = G\,\dfrac{m_1 m_2}{r^2}$, $G = 6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$; $r$ is the distance between the centres.
- The two bodies attract each other with equally large forces; the force is inversely proportional to the square of the distance (Newton's comparison of the apple and the Moon).
- Gravitational acceleration: $g = \dfrac{G M}{r^2}$; on the surface of the Earth $9.81\,\mathrm{m/s^2}$, on the Moon $1.62\,\mathrm{m/s^2}$.
- For satellites and planets, gravitation is the centripetal force: $v = \sqrt{\dfrac{G M}{r}}$, independent of the mass of the satellite.
- Higher up the speed is smaller and the period longer; $\dfrac{t_0^2}{r^3}$ is the same for all bodies around the same centre (Kepler's third law; for an ellipse the semi-major axis instead of $r$). A geostationary satellite orbits about $35\,800\,\mathrm{km}$ above the equator.

## Drugače: Z analogijo

Gravitation “thins out” with distance in a similar way to sound from a loudspeaker in the open air. The loudspeaker emits the same energy every second, and this spreads over a sphere around it. The surface area of a sphere is $4\pi r^2$. Twice as far away the same energy is spread over a surface four times larger, so the sound intensity there is four times smaller.

| distance | surface area | intensity |
|---|---|---|
| $1\,\mathrm{m}$ | $4\pi\,\mathrm{m^2}$ | $I$ |
| $2\,\mathrm{m}$ | $16\pi\,\mathrm{m^2}$ | $I/4$ |
| $3\,\mathrm{m}$ | $36\pi\,\mathrm{m^2}$ | $I/9$ |

If we picture gravitation as “field lines” that thin out over ever larger spheres around the Earth, we get the same $1/r^2$. This is a picture, not a proof: Newton obtained the law from the Moon (above). There is one difference: sound can be stopped by a wall, but nothing stops gravitation.

## Drugače: Iz vsakdanjega življenja

A drummer stands at the top of a high tower and throws a drumstick horizontally. With a slow throw it lands close to the tower, with a faster one farther away. The Earth is round, so the ground beneath the drumstick keeps “retreating” downwards a little.

Imagine a throw at a speed of almost $8\,\mathrm{km/s}$ without air resistance. The drumstick would be falling all the time, but the ground would retreat just as fast. It would never land but would go around the Earth. This is a satellite: a body that falls but keeps missing the ground.

That is why Hadfield's guitar floated on the ISS. Gravity acted on it, but it was falling together with the station and the astronaut. You have a similar feeling for a moment in a lift that suddenly starts moving down.

## Preveri se

? Which statement about the gravitational force between two bodies is **not** true?
- It acts between all bodies, including between two pianos.
~ This is true: the law holds for all bodies, the force is just very small when both masses are small.
- At three times the distance between the centres it is nine times smaller.
~ This is true: the distance is squared in the denominator, $3^2 = 9$.
+ The heavier body pulls the lighter one more strongly than the lighter one pulls the heavier.
- We measure the distance between the centres of the bodies.
~ This is true: for a satellite it is the orbital radius, not the altitude above the ground.
> By Newton's third law the forces are equal in size; you can swap $m_1$ and $m_2$ in the formula and the force does not change. Only the accelerations differ.

? The graph shows the force of the Earth on a probe against the distance from the centre of the Earth. Read the force at the surface from the graph and calculate the force when the probe is $2\,R_Z$ **above the surface**.
:::risba graf
opis: Graph of the force F in newtons against the distance r from the centre of the Earth, measured in Earth radii from 1 to 4.2. At the surface, at r = 1, the force is 900 N, then the curve falls.
x: 0 .. 5 | 1 | r [R_Z]
y: 0 .. 1000 | 100 | F [N]
f: 900/x^2 | modra | 1 .. 4,2
črta: 0; 900 -> 1; 900 | siva črtkano
točka: 1; 900 | 900 N | desno
:::
= 100 N | 2
~ 225 | This is the force at $r = 2\,R_Z$. You still have to add the Earth's radius to the altitude $2\,R_Z$: $r = 3\,R_Z$.
~ 300 | The force does not fall in simple inverse proportion to the distance but with its square: at three times the distance it is nine times smaller.
~ 450 | You took the altitude as the distance and also divided by $2$ instead of $2^2$.
> At the surface it is $900\,\mathrm{N}$. The distance from the centre is $R_Z + 2\,R_Z = 3\,R_Z$, so the force is $\dfrac{900\,\mathrm{N}}{3^2} = 100\,\mathrm{N}$. Check on the graph: at $r = 2$ the curve shows about $225\,\mathrm{N}$ (a quarter), and at $r = 3$ it shows $100\,\mathrm{N}$ (a ninth).

? We use the engine to move a satellite from a lower to a higher circular orbit. What happens to its speed and period once it is again in uniform circular motion?
+ The speed decreases, the period gets longer.
- The speed increases, the period gets longer.
~ Higher up gravitation is weaker, so circular motion requires a smaller centripetal force and a smaller speed: $v = \sqrt{\dfrac{G M}{r}}$.
- The speed stays the same, because the mass of the satellite has not changed.
~ The mass of the satellite indeed has no effect, but the orbital radius $r$ does.
- The speed decreases, the period gets shorter.
~ The period gets longer for two reasons: the path around is longer and the speed is smaller.
> From $v = \sqrt{\dfrac{G M}{r}}$ and $t_0 = \dfrac{2\pi r}{v}$ it follows: larger $r$, smaller $v$, longer $t_0$ (ISS $93\,\mathrm{min}$, a geostationary satellite one day).

? A pupil calculates the gravitational acceleration on the ISS, $420\,\mathrm{km}$ above the surface. In which step is the mistake?
1) $g = \dfrac{G M_Z}{r^2}$
2) $r = 420\,\mathrm{km} = 4.2 \cdot 10^5\,\mathrm{m}$
3) $r^2 \approx 1.76 \cdot 10^{11}\,\mathrm{m^2}$
4) $g = \dfrac{3.98 \cdot 10^{14}}{1.76 \cdot 10^{11}}\,\mathrm{m/s^2} \approx 2260\,\mathrm{m/s^2}$
- In step 1.
~ The formula is correct: the gravitational acceleration at distance $r$ from the centre is $\dfrac{G M}{r^2}$.
+ In step 2.
- In step 3.
~ The squaring is done correctly; it is the value of $r$ being squared that is wrong.
- In step 4.
~ The division is correct; the result makes no sense (more than on the ground) because $r$ is wrong.
> $r$ is the distance from the centre: $r = 6370\,\mathrm{km} + 420\,\mathrm{km} = 6790\,\mathrm{km}$. Then $g \approx 8.6\,\mathrm{m/s^2}$.

? Put in order the steps with which you calculate the period of a satellite in minutes from its altitude above the surface.
1. You add the Earth's radius to the altitude and get $r$ (in metres).
2. From $r$ you calculate the speed $v = \sqrt{\dfrac{G M_Z}{r}}$.
3. From $r$ and $v$ you calculate $t_0 = \dfrac{2\pi r}{v}$.
4. You convert $t_0$ from seconds to minutes.
> Each step needs the result of the previous one: without $r$ from the centre there is no speed, without the speed there is no period, and that comes out in seconds, so you convert it at the end.

? GPS satellites orbit approximately $20\,200\,\mathrm{km}$ above the surface of the Earth. What is their speed in $\mathrm{km/s}$? Use $G M_Z = 3.98 \cdot 10^{14}\,\mathrm{m^3/s^2}$ and $R_Z = 6370\,\mathrm{km}$.
= 3.87 km/s | 0.05
~ 4.44 | You took the altitude for $r$. Add the Earth's radius: $r = 26\,570\,\mathrm{km}$.
~ 122 | You put in the radius in kilometres, but $G M_Z$ is in metres. First convert $r$ to metres.
> $r = 20\,200\,\mathrm{km} + 6370\,\mathrm{km} = 2.657 \cdot 10^7\,\mathrm{m}$, so $v = \sqrt{\dfrac{3.98 \cdot 10^{14}}{2.657 \cdot 10^7}}\,\mathrm{m/s} \approx 3870\,\mathrm{m/s} = 3.87\,\mathrm{km/s}$. The point GPS on the speed graph in the explanation shows the same.

:::simboli
F_g | gravitational force | F_g = G\,\dfrac{m_1 m_2}{r^2} | N
G | gravitational constant | | N\,m^2/kg^2 | $6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$
m_1, m_2 | masses of the bodies | | kg
r | distance between the centres of the bodies | | m | for a satellite the orbital radius
m | mass of the body (satellite) | | kg
M_Z | mass of the Earth | | kg | $5.97 \cdot 10^{24}\,\mathrm{kg}$
R_Z | radius of the Earth | | m | $6370\,\mathrm{km}$
M | mass of the central body | | kg
g | gravitational acceleration | g = \frac{G M}{r^2} | m/s^2 | on the surface of the Earth $9.81\,\mathrm{m/s^2}$
v | orbital speed of the satellite | v = \sqrt{\dfrac{G M}{r}} | m/s
t_0 | period | t_0 = \dfrac{2\pi r}{v} | s
a | acceleration | a = \dfrac{F}{m} | m/s^2
h | altitude above the surface | h = r - R_Z | m
g_L | gravitational acceleration on the Moon | g_L = \dfrac{G M_L}{R_L^2} | m/s^2 | approximately $1.62\,\mathrm{m/s^2}$
M_L | mass of the Moon | | kg | $7.35 \cdot 10^{22}\,\mathrm{kg}$
R_L | radius of the Moon | | m | $1740\,\mathrm{km}$
F_L | weight on the Moon | F_L = m\, g_L | N
:::

<<RACUN
vrednost: 4*pi**2*3.84*10**(8)/(27.3*86400)**2 | 0.00272
vrednost: 9.81/0.00272 | 3606.6
vrednost: 6.67*10**(-11)*5.97*10**(24)/(6.37*10**(6))**2 | 9.81
vrednost: 6.67*10**(-11)*480*480/5**2 | 6.15*10**(-7)
vrednost: 6.67*10**(-11)*7.35*10**(22)/(1.74*10**(6))**2 | 1.62
vrednost: 9.81/1.62 | 6.06
vrednost: (3.98*10**(14)*(23*3600+56*60)**2/(4*pi**2))**(1/3)/10**7 | 4.214
vrednost: 42140-6370 | 35770
vrednost: 3.98*10**(14)/(6.79*10**(6))/10**7 | 5.86
vrednost: sqrt(3.98*10**(14)/(6.79*10**(6)))/1000 | 7.66
vrednost: 2*pi*6.79*10**(6)/sqrt(3.98*10**(14)/(6.79*10**(6)))/1000 | 5.57
vrednost: 86400/5570 | 15.5
vrednost: 900/3**2 | 100
vrednost: 3.98*10**(14)/(6.79*10**(6))**2 | 8.63
vrednost: 3.98*10**(14)/(4.2*10**(5))**2/1000 | 2.256
vrednost: sqrt(3.98*10**(14)/(2.657*10**(7)))/1000 | 3.87
>>
