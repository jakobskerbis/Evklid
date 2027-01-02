---
izvirnik: 3cfcbe77204b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Maja is travelling to the island of Hvar with her parents in a motorhome. At the motorway exit, in a tight loop, they are all pulled to one side, although her father keeps a steady speed. At the campsite Maja has to set up the satellite dish for the television by herself. The instructions are short: “Turn the dish to face south, tilt it approximately $40^\circ$ above the horizon and fasten it. Then do not move it again.”

Maja is puzzled. The navigation in her phone is constantly picking up GPS satellites, which move across the sky, and every few minutes it uses different ones. Why would a television satellite be standing still? And how high up must it be “parked”?

The answer begins with the loop at the motorway. The motorhome in the bend and the satellite around the Earth both move along a curve, and for this they both need a force towards the centre. Once you understand this, you can calculate in a few lines the height of any satellite, the speed of a space station and the shape of the planets' orbits. These are regular guests in competition problems.

## Razlaga

**1. A picture of the bend.** The motorhome drives around a circular loop at a constant speed. Draw it in two nearby positions A and B:

:::risba skica
opis: A circle with centre S. The car is moving anticlockwise. At point A at the upper right, the velocity arrow points up and to the left; at point B at the upper left, the velocity arrow points down and to the left. The arrows are equally long but have different directions. At the top of the circle, the arrow of the centripetal acceleration points vertically down towards the centre.
območje: 0; 0 .. 8; 6,5
enota: 38
krog: 4; 3,2 | 2,4 | siva
točka: 4; 3,2 | S | pod
točka: 5,2; 5,28 | A | desno
točka: 2,8; 5,28 | B | levo
puščica: 5,2; 5,28 -> 3,81; 6,08 | v_A | desno | modra
puščica: 2,8; 5,28 -> 1,41; 4,48 | v_B | levo | modra
puščica: 4; 5,6 -> 4; 4,2 | a_r | desno | oranžna
:::

The velocity arrows are equally long, but they point in different directions. So the velocity has changed, although the speedometer shows the same value. If you subtract $v_A$ from $v_B$, the difference points straight towards the centre S. So every circular motion has an acceleration towards the centre, the **centripetal acceleration** $a_r$.

When is it large? Speed counts twice: at a higher speed the direction turns faster, and in addition each turn changes a longer arrow. In a tighter bend (smaller $r$) the direction turns faster. All together this gives

$$a_r = \frac{v^2}{r}$$

where $r$ is the radius of the circular motion. For one revolution the body needs the **orbital period** $t_0$, so $v = \frac{2\pi r}{t_0}$ and

$$a_r = \frac{4\pi^2 r}{t_0^2}$$

Centripetal acceleration is not the result of a new, special force. It is caused by the resultant of forces you already know: on the road, static friction between the tyres and the tarmac; for a stone on a string, the tension of the string; for a satellite, its weight.

In the simulation “Circular motion” below, double the rate of rotation (halve $t_0$). Observe how many times the required force increases.

**2. What keeps a satellite in orbit.** Imagine a cannon on a very high mountain that fires horizontally. A slow cannonball falls nearby. A faster one falls farther away, because the ground beneath it already curves away slightly. At the right speed, the Earth curves away beneath the cannonball exactly as much as the cannonball falls. It is falling all the time, but it never hits the ground. That is a satellite.

The force towards the centre is provided by gravity. Between a satellite of mass $m$ and the Earth of mass $M$, at a distance $r$ between their centres, there acts

$$F_g = \frac{G m M}{r^2}$$

where $G = 6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$ is the gravitational constant. When you equate $F_g$ with $m a_r = m\frac{v^2}{r}$, the mass of the satellite cancels and you are left with

$$v = \sqrt{\frac{G M}{r}}$$

All bodies on the same circular orbit, light and heavy, orbit at the same speed. A lower satellite orbits faster.

:::premisli
The space station ISS orbits $420\,\mathrm{km}$ above the ground, where the gravitational acceleration is still about $8.6\,\mathrm{m/s^2}$. Why do the astronauts in it float?
---
Because the station and the astronauts are in free fall towards the Earth together with the same acceleration. The floor of the station does not press on them, so they do not feel weight. Gravity has not disappeared; it is precisely what keeps them in orbit.
:::

**3. A table of satellites.** Johannes Kepler found the laws of orbits from measurements, without Newton's law. Let us do the same with the Earth's companions:

| Orbit | $r$ [km] | $t_0$ [h] | $r^3/t_0^2$ |
|---|---|---|---|
| ISS | $6\,790$ | $1.548$ | $1.306$ |
| GPS | $26\,560$ | $11.97$ | $1.308$ |
| geostat. | $42\,160$ | $23.93$ | $1.309$ |
| Moon | $384\,400$ | $655.7$ | $1.321$ |

The last column is in units of $10^{11}\,\mathrm{km^3/h^2}$. The radii differ by a factor of $57$, but the quotient in the last column hardly at all. This is **Kepler's third law**: for all bodies around the same central body, $r^3/t_0^2$ is the same. From $F_g = m a_r$ you also get how large it is:

$$\frac{r^3}{t_0^2} = \frac{G M}{4\pi^2}$$

The Moon has a slightly larger quotient, because its mass is not negligible compared with the Earth's.

**4. The ellipse.** The orbits of the planets are not exactly circles. **Kepler's first law**: a planet moves along an ellipse, with the Sun at one of its foci. The foci are the two points on the longest diameter of the ellipse for which the sum of the distances to any point of the ellipse is the same. For an ellipse, $r$ in the third law is the semi-major axis, half of the longest diameter.

:::risba skica
opis: A strongly flattened ellipse. The Sun is at the focus near the right-hand end. Two shaded sectors of equal area extend from the Sun: A₁ at the nearest point is short and wide, A₂ at the farthest point is long and narrow. The arc of sector A₁ is about 5.4 units, the arc of sector A₂ less than 1.3 units.
območje: 0; 0 .. 9,2; 6,6
enota: 33
lik: 8,60; 3,30 -> 8,52; 3,89 -> 8,30; 4,45 -> 7,93; 4,97 -> 7,43; 5,42 -> 6,82; 5,79 -> 6,13; 6,07 -> 5,38; 6,24 -> 4,60; 6,30 -> 3,82; 6,24 -> 3,07; 6,07 -> 2,38; 5,79 -> 1,77; 5,42 -> 1,27; 4,97 -> 0,90; 4,45 -> 0,68; 3,89 -> 0,60; 3,30 -> 0,68; 2,71 -> 0,90; 2,15 -> 1,27; 1,63 -> 1,77; 1,18 -> 2,38; 0,81 -> 3,07; 0,53 -> 3,82; 0,36 -> 4,60; 0,30 -> 5,38; 0,36 -> 6,13; 0,53 -> 6,82; 0,81 -> 7,43; 1,18 -> 7,93; 1,63 -> 8,30; 2,15 -> 8,52; 2,71 | siva
lik: 7,25; 3,30 -> 7,26; 1,06 -> 7,87; 1,57 -> 8,38; 2,32 -> 8,60; 3,30 -> 8,38; 4,28 -> 7,87; 5,03 -> 7,26; 5,54 | oranžna ozadje
lik: 7,25; 3,30 -> 0,69; 3,93 -> 0,64; 3,72 -> 0,61; 3,51 -> 0,60; 3,30 -> 0,61; 3,09 -> 0,64; 2,88 -> 0,69; 2,67 | modra ozadje
točka: 7,25; 3,30 | Sun | pod
napis: 8,1; 4,1 | A₁ | levo
napis: 2,2; 3,3 | A₂ | nad
:::

**Kepler's second law**: the line joining the Sun and a planet sweeps out equal areas in equal times. Both shaded sectors have the same area, so the planet covers both paths in the same time. The arc near the Sun is much longer, so the planet is faster there.

How much faster? A narrow sector is almost a triangle with base $v\,\Delta t$ and height $r$. The area $\frac{1}{2} r v\,\Delta t$ must be the same at the nearest and the farthest point:

$$v_p r_p = v_a r_a$$

Here $r_p$ and $v_p$ are the distance and speed at **perihelion** (the nearest point), and $r_a$ and $v_a$ those at **aphelion**. The relation holds only at these two points, where the velocity is perpendicular to the line joining the planet and the Sun.

:::premisli
The Earth is closest to the Sun at the beginning of January ($147.1$ million km) and farthest at the beginning of July ($152.1$ million km). When does it move faster, and by what percentage?
---
In January. $\dfrac{v_p}{v_a} = \dfrac{r_a}{r_p} = \dfrac{152.1}{147.1} \approx 1.034$, so in January it is faster by approximately $3.4\,\%$. Winter in the northern hemisphere is not a result of the distance from the Sun.
:::

In the simulation “Path of a satellite and Kepler's laws” below, set the initial speed first to the circular-orbit speed ($1.00$), then to $1.20$ times the circular-orbit speed. Observe where on the ellipse the satellite speeds up. Then find the speed at which the satellite flies away and never returns.

## Rešeni primeri

### Example 1: the exit loop

A motorhome drives through a motorway exit loop with a radius of $50\,\mathrm{m}$ at a speed of $54\,\mathrm{km/h}$. What is its centripetal acceleration? What must the coefficient of static friction between the tyres and the road be at least, so that the motorhome does not skid? The road is horizontal.

**Podatki:** $r = 50\,\mathrm{m}$, $v = 54\,\mathrm{km/h}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** $a_r$ and the smallest $k_l$

:::formula
$a_r = \dfrac{v^2}{r}$, the static friction condition $m a_r \le k_l m g$, so $k_l \ge \dfrac{a_r}{g}$
:::

**Rešitev:**

1. We convert the speed: $v = \dfrac{54}{3.6} = 15\,\mathrm{m/s}$.
2. $a_r = \dfrac{(15\,\mathrm{m/s})^2}{50\,\mathrm{m}} = 4.5\,\mathrm{m/s^2}$.
3. The force towards the centre is provided only by static friction, at most $k_l m g$. The mass cancels: $k_l \ge \dfrac{4.5}{9.81} \approx 0.46$.
4. Answer: the acceleration is $4.5\,\mathrm{m/s^2}$, and the coefficient of static friction must be at least $0.46$. On a wet road static friction can be smaller, and on an icy one it certainly is, which is why there is a speed limit there.

### Example 2: a space station

The ISS orbits $420\,\mathrm{km}$ above the surface of the Earth. What are its speed and orbital period? The radius of the Earth is $6\,370\,\mathrm{km}$, its mass is $5.97 \cdot 10^{24}\,\mathrm{kg}$, $G = 6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$.

**Podatki:** $h = 420\,\mathrm{km}$, $R = 6\,370\,\mathrm{km}$, $M = 5.97 \cdot 10^{24}\,\mathrm{kg}$, $G = 6.67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$
**Iščemo:** the speed $v$ and the orbital period $t_0$

:::formula
$r = R + h$, $v = \sqrt{\dfrac{G M}{r}}$, $t_0 = \dfrac{2\pi r}{v}$
:::

**Rešitev:**

1. We measure the orbital radius from the centre of the Earth: $r = 6\,370\,\mathrm{km} + 420\,\mathrm{km} = 6\,790\,\mathrm{km} = 6.79 \cdot 10^6\,\mathrm{m}$.
2. $G M = 6.67 \cdot 10^{-11} \cdot 5.97 \cdot 10^{24} \approx 3.982 \cdot 10^{14}\,\mathrm{m^3/s^2}$.
3. $v = \sqrt{\dfrac{3.982 \cdot 10^{14}}{6.79 \cdot 10^{6}}} \approx 7\,658\,\mathrm{m/s} \approx 7.66\,\mathrm{km/s}$.
4. The circumference of the orbit divided by the speed: $t_0 = \dfrac{2\pi \cdot 6.79 \cdot 10^6}{7\,658} \approx 5\,571\,\mathrm{s} \approx 92.9\,\mathrm{min}$.
5. Answer: the ISS flies at a speed of $7.66\,\mathrm{km/s}$ and circles the Earth in $92.9$ minutes, which is approximately $15.5$ revolutions a day.

### Example 3: where to park a television satellite

Maja's television satellite is **geostationary**: it orbits above the equator in the direction of the Earth's rotation with an orbital period of one sidereal day, $23.93\,\mathrm{h}$. So it is above the same point all the time. What is the radius of its orbit, and how high above the ground is it? Instead of the Earth's mass, use the Moon: it orbits at a distance of $384\,400\,\mathrm{km}$ with an orbital period of $27.32$ days. The radius of the Earth is $6\,370\,\mathrm{km}$.

**Podatki:** $t_g = 23.93\,\mathrm{h}$, $r_L = 384\,400\,\mathrm{km}$, $t_L = 27.32\,\mathrm{d}$, $R = 6\,370\,\mathrm{km}$
**Iščemo:** the orbital radius $r_g$ and the height $h$

:::formula
Kepler's third law: $\dfrac{r_g^3}{t_g^2} = \dfrac{r_L^3}{t_L^2}$, so $r_g = r_L \left(\dfrac{t_g}{t_L}\right)^{2/3}$
:::

**Rešitev:**

1. Both times in the same unit: $t_g = \dfrac{23.93}{24}\,\mathrm{d} \approx 0.9971\,\mathrm{d}$.
2. The ratio of the times: $\dfrac{0.9971}{27.32} \approx 0.03650$.
3. From $r^3 \propto t_0^2$ it follows that $r \propto t_0^{2/3}$: $0.03650^{2/3} \approx 0.1100$.
4. $r_g = 384\,400\,\mathrm{km} \cdot 0.1100 \approx 42\,300\,\mathrm{km}$.
5. Height above the ground: $h = 42\,300\,\mathrm{km} - 6\,370\,\mathrm{km} \approx 35\,900\,\mathrm{km}$.
6. Answer: the satellite orbits approximately $42\,300\,\mathrm{km}$ from the centre of the Earth, $35\,900\,\mathrm{km}$ above the equator. The exact value is $42\,160\,\mathrm{km}$; the small difference is caused by the Moon's mass. Because the equator is south of Croatia, Maja turns the dish to face south and never moves it again.

### Example 4: your turn – GPS satellites

GPS satellites circle the Earth in half a sidereal day. How high above the ground do they orbit? The geostationary orbit has a radius of $42\,160\,\mathrm{km}$, and the radius of the Earth is $6\,370\,\mathrm{km}$.

**Podatki:** $t_{GPS} = \frac{1}{2} t_g$, $r_g = 42\,160\,\mathrm{km}$, $R = 6\,370\,\mathrm{km}$
**Iščemo:** the height $h$

:::formula
$r_{GPS} = r_g \left(\dfrac{t_{GPS}}{t_g}\right)^{2/3}$, $h = r_{GPS} - R$
:::

**Rešitev:**

1. The ratio of the orbital periods is $\frac{1}{2}$.
2. $\left(\frac{1}{2}\right)^{2/3} \approx 0.630$.
3. Now calculate the orbital radius and the height yourself. Compare your result below:

:::premisli
What are $r_{GPS}$ and $h$?
---
$r_{GPS} = 42\,160\,\mathrm{km} \cdot 0.630 \approx 26\,560\,\mathrm{km}$, $h = 26\,560\,\mathrm{km} - 6\,370\,\mathrm{km} = 20\,190\,\mathrm{km}$. A GPS satellite circles the Earth twice a day, so it moves across Maja's sky.
:::

## Pogoste napake

- **“The centrifugal force pushes it outwards.”** Nothing pulls you outwards from a motorhome in a bend: your body would like to continue straight on, but the motorhome turns. The resultant on a body in circular motion acts **towards the centre**. It is not an additional force but weight, static friction or the tension of a string.
- **“There is no gravity in a space station.”** At the height of the ISS the gravitational acceleration is about $8.6\,\mathrm{m/s^2}$. The astronauts float because they are in free fall together with the station.
- **“A heavier satellite must orbit faster.”** The mass of the satellite cancels in $F_g = m a_r$. The speed and orbital period depend only on $r$ and the mass of the central body.
- **Height instead of radius.** In $v = \sqrt{GM/r}$ and in Kepler's third law you use the distance from the **centre** of the Earth, not the height above the ground.
- **The wrong power in Kepler's third law.** From $r^3 \propto t_0^2$ it follows that $r \propto t_0^{2/3}$, not $t_0^{3/2}$ and not $t_0^2$. An orbital period twice as long means a radius only $1.59$ times as large.

## Povzetek

- In circular motion the acceleration is directed towards the centre: $a_r = \frac{v^2}{r} = \frac{4\pi^2 r}{t_0^2}$. It is caused by the resultant of known forces.
- For a satellite, the force towards the centre is provided by gravity $F_g = \frac{G m M}{r^2}$; the speed on a circular orbit is $v = \sqrt{GM/r}$, independent of the mass of the satellite.
- Kepler's first law: the orbit is an ellipse, with the central body at a focus.
- Kepler's second law: equal areas in equal times; $v_p r_p = v_a r_a$.
- Kepler's third law: $r^3/t_0^2 = GM/(4\pi^2)$, the same for all bodies around the same central body.
- Geostationary satellite: $t_0 = 23.93\,\mathrm{h}$, $r = 42\,160\,\mathrm{km}$, above the equator.

## Drugače: Z analogijo

Circular motion is like a stone on a string. The string pulls it towards your hand all the time and turns its direction. If you cut the string, the stone flies off straight along the tangent, not outwards. For a satellite the string is invisible: gravity. A longer string with the same force means a longer orbital period. A distant satellite has an even longer one, because gravity pulls it more weakly.

For Kepler's second law, imagine a skipping rope that you are swinging round. When you shorten it, the end of the rope whips round faster. A planet close to the Sun is on a “short rope” and hurries; far from the Sun it is on a “long” one and crawls along.

For the third law, think of the lanes of an athletics track, except that here each outer lane is also slower. The outer runner has to cover a longer distance and also runs more slowly, so a lap takes disproportionately longer: the radius $4$ times, the time $8$ times.

## Drugače: Iz vsakdanjega življenja

- **The navigation in your phone** calculates its position from the signals of at least four GPS satellites. They orbit $20\,190\,\mathrm{km}$ up and each circles the Earth twice a day, so the phone keeps switching between them.
- **Satellite dishes** in Slovenia and Croatia face south and upwards. They all point at the same belt above the equator, where the geostationary satellites stand.
- **Motorway exits** have a speed limit and are often banked inwards. On a banked road the force of the surface also contributes to the force towards the centre, so the bend is safer.
- **The ISS in the night sky** is a bright dot that crosses the sky in a few minutes. It moves quickly because it is low and circles the Earth in just over an hour and a half.

## Preveri se

? Put in order the steps by which you calculate a satellite's height above the ground from its orbital period.
1. Write down the orbital period from the problem and convert it into seconds.
2. Equate the gravitational force with $m a_r$, where $a_r = \frac{4\pi^2 r}{t_0^2}$.
3. Express the cube of the radius: $r^3 = \frac{G M t_0^2}{4\pi^2}$.
4. Calculate the cube root to get $r$.
5. Subtract the radius of the Earth from $r$.
> First the units, then the physics equation, then the algebra. The last step is often forgotten: $r$ is the distance from the centre of the Earth, while the height is $h = r - R$.

? All satellites on the same circular orbit around the Earth have some quantities in common. Which quantity is the **odd one out**, because it differs from satellite to satellite?
- speed
~ The speed $v = \sqrt{GM/r}$ depends only on $r$; the mass of the satellite cancels.
- orbital period
~ The orbital period follows from Kepler's third law and does not depend on the mass of the satellite.
- centripetal acceleration
~ $a_r = \frac{GM}{r^2}$ is the same for all satellites at the same distance, just as the gravitational acceleration is the same for all bodies.
+ the gravitational force on the satellite
> $F_g = \frac{G m M}{r^2}$ is proportional to the mass of the satellite $m$. The acceleration, speed and orbital period, however, are the same for light and heavy satellites.

? A comet orbits the Sun along the ellipse in the drawing. At perihelion it is $0.8\,\mathrm{AU}$ from the Sun and has a speed of $45\,\mathrm{km/s}$. Aphelion is $7.2\,\mathrm{AU}$ from the Sun. What is the speed of the comet at aphelion (in km/s)?
:::risba skica
opis: An ellipse, with the Sun at the focus near the right-hand end. The nearest point of the ellipse, perihelion, is 0.8 AU to the right of the Sun. The farthest point, aphelion, is 7.2 AU to the left of the Sun.
območje: 0; 0 .. 11; 6,6
enota: 28
lik: 10,50; 3,30 -> 10,40; 3,89 -> 10,12; 4,45 -> 9,66; 4,97 -> 9,04; 5,42 -> 8,28; 5,79 -> 7,41; 6,07 -> 6,48; 6,24 -> 5,50; 6,30 -> 4,52; 6,24 -> 3,59; 6,07 -> 2,72; 5,79 -> 1,96; 5,42 -> 1,34; 4,97 -> 0,88; 4,45 -> 0,60; 3,89 -> 0,50; 3,30 -> 0,60; 2,71 -> 0,88; 2,15 -> 1,34; 1,63 -> 1,96; 1,18 -> 2,72; 0,81 -> 3,59; 0,53 -> 4,52; 0,36 -> 5,50; 0,30 -> 6,48; 0,36 -> 7,41; 0,53 -> 8,28; 0,81 -> 9,04; 1,18 -> 9,66; 1,63 -> 10,12; 2,15 -> 10,40; 2,71 | siva
točka: 9,5; 3,3 | Sun | pod
točka: 10,5; 3,3 | perihelion | nad levo
točka: 0,5; 3,3 | aphelion | nad desno
črta: 0,5; 3,3 -> 9,5; 3,3 | črtkano
napis: 5; 3,3 | 7.2 AU | pod
:::
= 5 km/s | 0.1
~ 405 | You multiplied the speed by the ratio of the distances. Far from the Sun the comet is slower, not faster.
~ 15 | You used the square root of the ratio of the distances. From equal areas it follows that $v_p r_p = v_a r_a$, without a root.
~ 45 | The speed changes along the ellipse: Kepler's second law requires a smaller speed at aphelion.
> $v_a = \dfrac{v_p r_p}{r_a} = \dfrac{45 \cdot 0.8}{7.2} = 5\,\mathrm{km/s}$.

? A satellite moves from one circular orbit to a lower one. What is the result?
- The speed decreases, the orbital period becomes longer.
~ On a lower orbit gravity is stronger. To stay in orbit, the satellite must move faster: $v = \sqrt{GM/r}$.
+ The speed increases, the orbital period becomes shorter.
- The speed stays the same, the orbital period becomes shorter only because of the shorter path.
~ The speed is not the same for all orbits. It depends on $r$, so both quantities change.
> From $v = \sqrt{GM/r}$ it follows that the speed is greater for a smaller $r$, and from $r^3/t_0^2 = \text{const.}$ that the orbital period is shorter.

? Jure is calculating how many times larger the orbital radius of satellite B is than that of satellite A, if its orbital period is $8$ times as long. In which step did he make a mistake?
1. $t_B / t_A = 8$.
2. From Kepler's third law $r_B / r_A = 8^{3/2}$.
3. $8^{3/2} \approx 22.6$.
4. The orbital radius of B is $22.6$ times as large.
- in step 1
~ The ratio of the orbital periods is indeed $8$, as the problem says.
+ in step 2
- in step 3
~ The calculation $8^{3/2} = \sqrt{512} \approx 22.6$ is correct; the mistake is earlier, in the power.
- nowhere, the solution is correct
~ From $r^3 \propto t_0^2$ it follows that $r \propto t_0^{2/3}$, but Jure inverted the power.
> The correct result is $r_B / r_A = 8^{2/3} = 4$. The orbital radius of B is $4$ times as large: $4^3 = 64 = 8^2$.

<<RACUN
enote: 54*km/h | 15*m/s
vrednost: 15^2/50 | 4.5
vrednost: 4.5/9.81 | 0.46
vrednost: 6.67*10^(-11)*5.97*10^24 | 3.982*10^14
vrednost: sqrt(6.67*10^(-11)*5.97*10^24/(6.79*10^6)) | ≈7658
vrednost: 2*pi*6.79*10^6/7658 | ≈5571
vrednost: 5571/60 | 92.9
vrednost: 23.93/24 | 0.9971
vrednost: 0.9971/27.32 | 0.03650
vrednost: 0.0365^(2/3) | 0.1100
vrednost: 384400*0.1100 | 42284
vrednost: 42300-6370 | 35930
vrednost: (1/2)^(2/3) | 0.630
vrednost: 42160*0.630 | ≈26561
vrednost: 26560-6370 | 20190
vrednost: 152.1/147.1 | 1.034
vrednost: 45*0.8/7.2 | 5
vrednost: 8^(2/3) | 4
>>

:::simboli
a_r | centripetal acceleration | a_r = \frac{v^2}{r} | m/s^2 | directed towards the centre
v | speed (orbital) | v = \frac{2\pi r}{t_0} | m/s
r | orbital radius (from the centre of the central body) | | m | for an ellipse, the semi-major axis
t_0 | orbital period | | s
F_g | gravitational force | F_g = \frac{G m M}{r^2} | N
G | gravitational constant | | N\,m^2/kg^2 | $6.67 \cdot 10^{-11}$
m | mass of the orbiting body | | kg
M | mass of the central body (the Earth, the Sun) | | kg
v_p | speed at perihelion | v_p = \frac{v_a r_a}{r_p} | m/s
r_p | distance at perihelion | | m
v_a | speed at aphelion | | m/s
r_a | distance at aphelion | | m
k_l | coefficient of static friction | | –
g | gravitational acceleration | | m/s^2 | $9.81\,\mathrm{m/s^2}$
R | radius of the Earth | | m | $6\,370\,\mathrm{km}$
h | height above the ground | h = r - R | m
r_g | radius of the geostationary orbit | | m
t_g | orbital period of a geostationary satellite | | s | one sidereal day
r_L | radius of the Moon's orbit | | m
t_L | orbital period of the Moon | | s
r_{GPS} | orbital radius of a GPS satellite | r_{GPS} = r_g \left(\frac{t_{GPS}}{t_g}\right)^{2/3} | m
t_{GPS} | orbital period of a GPS satellite | | s
:::
