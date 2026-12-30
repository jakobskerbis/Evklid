---
izvirnik: aa4f4611bd5d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When you open a map on your phone, the phone picks up signals from at least four GPS satellites. Each of them orbits the Earth in about $12$ hours at an altitude of around $20\,200\,\mathrm{km}$. A satellite that broadcasts satellite television needs a whole day for one orbit and circles at an altitude of almost $36\,000\,\mathrm{km}$. The International Space Station (ISS) is only $400\,\mathrm{km}$ above the ground and completes an orbit in $92$ minutes.

Nobody picked these times at will. Anyone who knows the altitude also knows the orbital period. The same rule holds for Mars, Jupiter and every comet around the Sun. Four hundred years ago Johannes Kepler worked it out from measurements of the planets, and Isaac Newton explained it with gravity. With it you can calculate where to place a satellite and explain why a year on Mars lasts almost two Earth years.

## Razlaga

**1. Bodies in the Solar System.** At the centre is the **Sun**, which has $99.86\,\%$ of all the mass of the Solar System. Eight **planets** orbit it. The inner four (Mercury, Venus, Earth, Mars) are small and rocky. The outer four (Jupiter, Saturn, Uranus, Neptune) are gas and ice giants.

Between Mars and Jupiter is the **asteroid belt** with a huge number of rocky bodies. Beyond Neptune are the **dwarf planets**, such as Pluto, and icy bodies from which **comets** come. Most planets are orbited by **moons** (natural satellites).

Small rocky or metallic bodies, from a grain of dust to a few metres in size, also fly through the Solar System. We call them **meteoroids**; many are fragments of asteroids or dust left behind by a comet. When a meteoroid enters the atmosphere at high speed, the air in front of it is strongly compressed and heats up. The body glows and mostly vaporises. The bright trail in the sky is called a **meteor** or shooting star. A piece that survives the journey through the atmosphere and falls to the ground is a **meteorite**. In short: a meteoroid is a body in space, a meteor is light in the atmosphere, a meteorite is a stone on the ground.

We measure distances in the Solar System in **astronomical units**. One astronomical unit is the average distance between the Earth and the Sun: $1\,\mathrm{a.e.} \approx 1.50\cdot10^{11}\,\mathrm{m}$.

**2. Circular motion you already know.** A stone on a string moves in a circle because the string pulls it towards the centre. The force towards the centre is the **centripetal force** $F_\mathrm{c} = \dfrac{m v^2}{r}$. The stone's speed is constant, its path is a circle, and you choose the period yourself: the faster you whirl it, the shorter it is.

A planet orbiting the Sun is similar to the stone, but differs from it in three ways:

| | stone on a string | planet around the Sun |
|---|---|---|
| what pulls | the string | the Sun's gravity |
| path | circle | ellipse |
| speed | constant | greater closer to the Sun |
| period | any you like | determined by the distance |

Kepler's three laws grew out of these differences.

**3. First law: the ellipse.** Planets move in **ellipses**. The Sun is at one of the two **foci** of the ellipse, not at its centre. You can draw an ellipse with a string attached to two pins, keeping it taut as you guide it with a pencil; the pins are the foci. Half of the longest diameter of the ellipse is the **semi-major axis** $a$. For a planet this is the average of its smallest and greatest distance from the Sun.

The orbits of the planets are almost circles. At its closest the Earth is $147.1$ million kilometres from the Sun, at its farthest $152.1$ million kilometres. Comets, however, have very elongated ellipses.

**4. Second law: equal areas.** The line segment from the Sun to a planet sweeps out equal areas in equal times. Near the Sun this line segment is short. To sweep out an equal area, the planet must travel a longer arc in the same time, so it moves faster.

The Earth is closest to the Sun, at **perihelion**, in early January; it then travels at $30.3\,\mathrm{km/s}$. In early July it is at **aphelion** and travels at $29.3\,\mathrm{km/s}$.

In the simulation below (“Kepler's laws”), reduce the initial speed so that the orbit becomes an elongated ellipse, and turn on “show areas in equal times”. Notice: the areas near the Sun are short and wide, those far from the Sun long and narrow, but all are equally large.

:::premisli
Halley's Comet comes closer to the Sun than Venus and goes farther away than Neptune. Where in its orbit is it fast and where slow? Where does it spend most of its $76$ years?
---
It is fast near the Sun, where the Sun–comet line segment is short and the comet must travel a long arc to sweep out an equal area. Far out it is slow, so it spends most of its orbital period there. That is why we can see it from the Earth for only a few months.
:::

**5. Third law: distance determines the year.** Compare the data for a few planets. The semi-major axis $a$ is in astronomical units, the orbital period $T$ in Earth years.

| planet | $a$ [a.e.] | $T$ [years] | $T^2/a^3$ |
|---|---|---|---|
| Mercury | 0.387 | 0.241 | 1.00 |
| Earth | 1 | 1 | 1 |
| Mars | 1.524 | 1.88 | 1.00 |
| Jupiter | 5.20 | 11.86 | 1.00 |
| Neptune | 30.1 | 165 | 1.00 |

The farther away a planet is, the longer its year, but not proportionally. Jupiter is $5.2$ times farther away than the Earth, yet its year is almost $12$ times longer. Only the ratio $T^2/a^3$ is constant. This is **Kepler's third law**: for all bodies orbiting the same central body, the ratio $T^2/a^3$ is the same.

:::premisli
Suppose a planet were four times farther from the Sun than the Earth. How many years would its year last? Predict before you calculate.
---
$8$ years. In years and a.e. we have $T^2 = a^3$, so $T^2 = 4^3 = 64$ and $T = 8$ years. Four times farther means a year eight times longer.
:::

**6. Where the laws come from: gravity instead of a string.** Newton showed that the Sun, of mass $M$, attracts a planet of mass $m$ at a distance $r$ with the gravitational force

$$F_\mathrm{g} = \frac{G m M}{r^2}$$

Here $G = 6.67\cdot10^{-11}\,\mathrm{N\,m^2/kg^2}$ is the gravitational constant. In orbital motion gravity takes over the role of the string: it is the centripetal force. When we set $\dfrac{G m M}{r^2} = \dfrac{m v^2}{r}$, the mass of the planet $m$ cancels. The orbital speed is

$$v = \sqrt{\frac{G M}{r}}$$

A closer planet orbits faster. We also substitute $v = \dfrac{2\pi r}{T}$ (the circumference of the circle divided by the period) and square: $\dfrac{4\pi^2 r^2}{T^2} = \dfrac{G M}{r}$. Rearranging gives Kepler's third law with its constant:

$$\frac{T^2}{r^3} = \frac{4\pi^2}{G M}$$

For an ellipse we write the semi-major axis $a$ instead of $r$. On the right there is only the mass of the central body $M$. That is why all planets around the Sun have one ratio and all satellites around the Earth another. The mass of the planet or satellite does not affect the orbital period.

## Rešeni primeri

### Example 1: a year on Mars

The average distance of Mars from the Sun is $1.52\,\mathrm{a.e.}$ How long does a year on Mars last in Earth years and in days?

**Podatki:** $a_\mathrm{M} = 1.52\,\mathrm{a.e.}$; for the Earth $a_\mathrm{Z} = 1\,\mathrm{a.e.}$ and $T_\mathrm{Z} = 1\,\text{year} = 365.25\,\text{days}$
**Iščemo:** the orbital period of Mars $T_\mathrm{M}$

:::formula
Kepler's third law for two bodies around the Sun: $\dfrac{T_\mathrm{M}^2}{a_\mathrm{M}^3} = \dfrac{T_\mathrm{Z}^2}{a_\mathrm{Z}^3}$
:::

**Rešitev:**

1. For the Earth $T_\mathrm{Z} = 1$ year and $a_\mathrm{Z} = 1\,\mathrm{a.e.}$, so the right-hand side equals $1$. In years and a.e. we simply have $T_\mathrm{M}^2 = a_\mathrm{M}^3$.
2. $a_\mathrm{M}^3 = 1.52^3 \approx 3.512$.
3. We are looking for $T$, not $T^2$, so we take the square root: $T_\mathrm{M} = \sqrt{3.512} \approx 1.874$ years.
4. In days: $1.874 \cdot 365.25 \approx 684$ days.
5. Answer: a year on Mars lasts about $1.87$ Earth years, or $684$ days. With the more precise value $a_\mathrm{M} = 1.524\,\mathrm{a.e.}$ you get the measured $687$ days.

### Example 2: how fast we travel around the Sun

The mass of the Sun is $1.99\cdot10^{30}\,\mathrm{kg}$, and the Earth orbits it at a distance of $1.50\cdot10^{11}\,\mathrm{m}$. At what speed does the Earth move along its orbit?

**Podatki:** $M = 1.99\cdot10^{30}\,\mathrm{kg}$, $r = 1.50\cdot10^{11}\,\mathrm{m}$, $G = 6.67\cdot10^{-11}\,\mathrm{N\,m^2/kg^2}$
**Iščemo:** the speed $v$

:::formula
Gravity is the centripetal force: $\dfrac{G m M}{r^2} = \dfrac{m v^2}{r}$, so $v = \sqrt{\dfrac{G M}{r}}$
:::

**Rešitev:**

1. Numerator: $G M = 6.67\cdot10^{-11} \cdot 1.99\cdot10^{30} \approx 1.327\cdot10^{20}\,\mathrm{m^3/s^2}$.
2. Divide by the distance: $\dfrac{G M}{r} = \dfrac{1.327\cdot10^{20}}{1.50\cdot10^{11}} \approx 8.85\cdot10^{8}\,\mathrm{m^2/s^2}$.
3. Take the square root: $v = \sqrt{8.85\cdot10^{8}} \approx 2.97\cdot10^{4}\,\mathrm{m/s}$.
4. Check by another route: the circumference of the orbit $2\pi r$ divided by one year ($3.156\cdot10^{7}\,\mathrm{s}$) gives $2.99\cdot10^{4}\,\mathrm{m/s}$. The agreement confirms that gravity really does keep the Earth in its orbit.
5. Answer: the Earth travels around the Sun at about $30\,\mathrm{km/s}$, which is more than $100\,000\,\mathrm{km/h}$.

### Example 3: where to place a television satellite

The satellite dish on a balcony always points at the same spot in the sky. The satellite must therefore orbit the Earth in the same time as the Earth rotates once, in $24\,\mathrm{h}$. At what height above the surface must it orbit?

**Podatki:** $T = 24\,\mathrm{h} = 86\,400\,\mathrm{s}$, $M_\mathrm{Z} = 5.97\cdot10^{24}\,\mathrm{kg}$, $R_\mathrm{Z} = 6370\,\mathrm{km}$, $G = 6.67\cdot10^{-11}\,\mathrm{N\,m^2/kg^2}$
**Iščemo:** the height $h$ above the surface

:::formula
$\dfrac{T^2}{r^3} = \dfrac{4\pi^2}{G M_\mathrm{Z}}$, so $r^3 = \dfrac{G M_\mathrm{Z} T^2}{4\pi^2}$; the height is $h = r - R_\mathrm{Z}$
:::

**Rešitev:**

1. The central body is now the Earth, so we use the mass of the Earth, not of the Sun: $G M_\mathrm{Z} \approx 3.982\cdot10^{14}\,\mathrm{m^3/s^2}$.
2. $T^2 = 86\,400^2 \approx 7.465\cdot10^{9}\,\mathrm{s^2}$.
3. The denominator is $4\pi^2 \approx 39.48$, so $r^3 = \dfrac{3.982\cdot10^{14} \cdot 7.465\cdot10^{9}}{39.48} \approx 7.53\cdot10^{22}\,\mathrm{m^3}$.
4. Cube root: $r = \sqrt[3]{7.53\cdot10^{22}} \approx 4.223\cdot10^{7}\,\mathrm{m}$, that is $42\,230\,\mathrm{km}$. This is the distance from the **centre** of the Earth.
5. Subtract the radius of the Earth: $h = 42\,230 - 6370 = 35\,860\,\mathrm{km}$.
6. Answer: the satellite must orbit about $36\,000\,\mathrm{km}$ above the equator. The actual height is around $35\,790\,\mathrm{km}$, because relative to the stars the Earth rotates once in $23\,\mathrm{h}\;56\,\mathrm{min}$, not in $24\,\mathrm{h}$.

### Example 4 – now you: the height of GPS satellites

A GPS satellite orbits the Earth in $12\,\mathrm{h}$, half the time of the satellite in example 3. At what height does it orbit?

**Podatki:** $T_\mathrm{GPS} = 12\,\mathrm{h}$, $T = 24\,\mathrm{h}$, $r = 42\,230\,\mathrm{km}$ (from example 3), $R_\mathrm{Z} = 6370\,\mathrm{km}$
**Iščemo:** the height $h_\mathrm{GPS}$

:::formula
Both orbit the Earth: $\dfrac{T_\mathrm{GPS}^2}{r_\mathrm{GPS}^3} = \dfrac{T^2}{r^3}$, so $r_\mathrm{GPS} = r \cdot \left(\dfrac{T_\mathrm{GPS}}{T}\right)^{2/3}$
:::

**Rešitev:**

1. Ratio of the periods: $\dfrac{12\,\mathrm{h}}{24\,\mathrm{h}} = 0.5$. The hours cancel, so there is no need to convert to seconds.
2. $(0.5)^{2/3} \approx 0.630$.
3. Calculate the orbital radius and the height yourself, then check:

:::premisli
What are $r_\mathrm{GPS} = 42\,230\,\mathrm{km} \cdot 0.630$ and $h_\mathrm{GPS} = r_\mathrm{GPS} - R_\mathrm{Z}$?
---
$r_\mathrm{GPS} \approx 26\,600\,\mathrm{km}$ and $h_\mathrm{GPS} \approx 26\,600\,\mathrm{km} - 6370\,\mathrm{km} \approx 20\,200\,\mathrm{km}$, exactly what the introduction says.
:::

## Pogoste napake

- **“We are closer to the Sun in summer.”** It is tempting to explain the seasons with the elliptical orbit. But the Earth is closest to the Sun in early January, when it is winter here, and the distance changes by only about $3\,\%$ over the year. The seasons are caused by the tilt of the Earth's axis: in summer the Sun's rays fall more steeply and for longer each day.
- **“The Sun is at the centre of the ellipse.”** When drawing, it seems natural to put the Sun in the middle. The Sun is at a focus, so the planet is closer on one side of its orbit and farther away on the other, where it is also slower.
- **“Twice as far, twice as long a year.”** From everyday motion we are used to time being proportional to distance. For planets $T^2 \propto a^3$ holds: twice as far means a year $\sqrt{8} \approx 2.8$ times longer, because the path is longer and the speed is lower.
- **“A heavier satellite orbits differently.”** It seems that a heavier satellite is harder to keep in orbit. A larger gravitational force does act on it, but it also has a larger mass; $m$ cancels. The orbital period is determined only by the mass of the central body and the distance.
- **“The same constant for everything.”** The ratio $T^2/a^3$ is the same only for bodies around the same central body. For satellites around the Earth the constant contains the mass of the Earth; “$T^2 = a^3$ in years and a.e.” does not apply to them.

## Povzetek

- The Solar System: the Sun ($99.86\,\%$ of the mass), eight planets (four rocky, four giants), dwarf planets, moons, asteroids and comets; $1\,\mathrm{a.e.} \approx 1.50\cdot10^{11}\,\mathrm{m}$.
- A **meteoroid** is a small body in space, a **meteor** its bright trail in the atmosphere, a **meteorite** a piece that falls to the ground.
- Kepler's 1st law: planets move in ellipses, with the Sun at one focus.
- Kepler's 2nd law: the Sun–planet line segment sweeps out equal areas in equal times; near the Sun the planet is faster.
- Kepler's 3rd law: $\dfrac{T^2}{a^3} = \dfrac{4\pi^2}{G M}$ is the same for all bodies around the same central body; for planets, in years and a.e., $T^2 = a^3$.
- Gravity $F_\mathrm{g} = \dfrac{G m M}{r^2}$ is the centripetal force: $v = \sqrt{\dfrac{G M}{r}}$; the mass of the orbiting body affects neither the speed nor the orbital period.

## Drugače: Na sliki

Draw an elongated ellipse in your mind. Mark two points on its long axis, the foci. Put the Sun at the right focus and leave the left one empty.

From the Sun, draw two “pizza slices” out to the orbit. The first reaches the right, nearby part of the orbit: it is short and wide, and its arc on the orbit is long. The second reaches the left, distant part: it is long and narrow, and its arc is short. The areas are equal and the planet travels both arcs in equal times, so it is faster on the long arc on the right.

Now a picture of the sizes. If we shrank the Sun to a ball with a diameter of $30\,\mathrm{cm}$, the Earth would be a $3\,\mathrm{mm}$ bead $32\,\mathrm{m}$ away, Jupiter a $3\,\mathrm{cm}$ marble $170\,\mathrm{m}$ away, and Neptune almost a kilometre away. The Solar System is almost completely empty. In the 3D simulation “The Solar System to true scale” you can see this for yourself.

## Drugače: Iz vsakdanjega življenja

You know the second law from the ice rink. A skater spinning with outstretched arms spins faster when she pulls her arms in towards her body. A planet does the same: when it comes closer to the Sun, it moves faster.

The third law you can see in your phone, which uses satellites at different heights:

| body around the Earth | distance from the centre | orbital period |
|---|---|---|
| ISS | $6770\,\mathrm{km}$ | $92\,\mathrm{min}$ |
| GPS satellite | $26\,600\,\mathrm{km}$ | $12\,\mathrm{h}$ |
| television satellite | $42\,200\,\mathrm{km}$ | $24\,\mathrm{h}$ |
| Moon | $384\,000\,\mathrm{km}$ | $27.3$ days |

A higher orbit is longer, and the satellite also moves along it more slowly. So the orbital period grows faster than the distance. For all four the ratio $T^2/r^3$ is approximately the same, because the same Earth holds them all.

## Preveri se

? You are drawing the elliptical orbit of a planet. Where in the picture must you put the Sun?
- At the centre of the ellipse.
~ That would be right for a circle. For an ellipse the Sun is at one of the foci, so the planet is sometimes closer and sometimes farther away.
+ At one of the two foci of the ellipse.
- On the orbit, at the point where the planet is fastest.
~ The planet does not touch the Sun. It is fastest at perihelion, which is still far from the Sun.
> Kepler's first law: the Sun is at one focus, the other focus is empty.

? You are watching the sky on an August night. A bright trail crosses the sky in a second and goes out. What is this phenomenon called?
- meteoroid
~ A meteoroid is a body flying through space. You see the trail only when it glows in the atmosphere.
+ meteor
- meteorite
~ A meteorite is a piece that falls to the ground. Most shooting stars vaporise high up in the atmosphere.
- comet
~ A comet is an icy body that you can see with its tail for several weeks, not just for a second.
> A meteor is the light produced when a meteoroid glows in the atmosphere. In August the Earth crosses a comet's dust trail, so there are many shooting stars.

? In January the Earth moves at $30.3\,\mathrm{km/s}$, in July at $29.3\,\mathrm{km/s}$. Why?
- Because it is winter here in January, so the Earth is farther from the Sun.
~ The seasons are caused not by distance but by the tilted axis. In January the Earth is closest to the Sun.
+ Because in January it is closest to the Sun and must sweep out the same area in the same time as in July.
- Because the Earth slows down over the year due to friction in space.
~ In empty space there is no friction to slow the planet down. The speed repeats every year.
> Kepler's second law: near the Sun the Sun–Earth line segment is shorter, so the Earth must travel a longer arc in the same time.

? Two satellites orbit at the same height above the Earth. The first has a mass of $500\,\mathrm{kg}$, the second $5000\,\mathrm{kg}$. How do their orbital periods differ?
- The heavier one has a period ten times shorter.
~ The force on it is indeed ten times larger, but its mass is also ten times larger. The acceleration is the same.
- The heavier one has a longer period, because it is harder to accelerate.
~ It is indeed harder to accelerate, but a larger force also acts on it. The two effects cancel exactly.
+ The orbital periods are equal.
> In $\dfrac{T^2}{r^3} = \dfrac{4\pi^2}{G M}$ only the mass of the Earth $M$ appears; the mass of the satellite cancels.

? The distance of Jupiter from the Sun is about $5.2\,\mathrm{a.e.}$ Approximately how many Earth years does its year last?
- about $5$ years
~ That would be true if the orbital period were proportional to the distance. In fact $T^2 = a^3$.
- about $27$ years
~ That is $a^2$. The law is $T^2 = a^3$, not $T = a^2$.
+ about $12$ years
- about $140$ years
~ That is $a^3$, i.e. $T^2$. You forgot to take the square root.
> $T = \sqrt{5.2^3} \approx \sqrt{140.6} \approx 11.9$ years, so around $12$ years.

? An asteroid orbits the Sun in $8$ years. What is the semi-major axis of its orbit?
- $2\,\mathrm{a.e.}$
~ That is the cube root of $T = 8$. You must take the root of $T^2 = 64$.
+ $4\,\mathrm{a.e.}$
- $8\,\mathrm{a.e.}$
~ That would be true if the distance were proportional to the time. From $a^3 = T^2$ you get a smaller value.
- $22.6\,\mathrm{a.e.}$
~ That is $\sqrt{8^3}$: you swapped the roles of $T$ and $a$.
> $a^3 = T^2 = 64$, so $a = \sqrt[3]{64} = 4\,\mathrm{a.e.}$ The asteroid orbits between the orbits of Mars and Jupiter.

? Saturn orbits the Sun in $29.5$ years. What is the semi-major axis of its orbit in astronomical units? (To two decimal places.)
= 9.55 a.e. | 0.03
~ 160 | You swapped the exponents. From $a^3 = T^2$ it follows that $a = T^{2/3}$, not $T^{3/2}$.
~ 5.43 | You took the square root of the orbital period. The law is $a^3 = T^2$, so $a = \sqrt[3]{T^2}$.
> $a = \sqrt[3]{T^2} = \sqrt[3]{29.5^2} \approx \sqrt[3]{870} \approx 9.55\,\mathrm{a.e.}$

? The International Space Station orbits $400\,\mathrm{km}$ above the Earth's surface. What is its speed? Data: $M_\mathrm{Z} = 5.97\cdot10^{24}\,\mathrm{kg}$, $R_\mathrm{Z} = 6370\,\mathrm{km}$, $G = 6.67\cdot10^{-11}\,\mathrm{N\,m^2/kg^2}$. Enter the result in km/s.
= 7.67 km/s | 0.02
~ 31.6 | For $r$ you used only the height. The law of gravitation measures distance from the centre of the Earth: $r = R_\mathrm{Z} + h$.
~ 7.91 | For $r$ you used only the radius of the Earth. You must also add the height $400\,\mathrm{km}$.
> $r = 6370\,\mathrm{km} + 400\,\mathrm{km} = 6.77\cdot10^{6}\,\mathrm{m}$, $v = \sqrt{\dfrac{G M}{r}} = \sqrt{\dfrac{6.67\cdot10^{-11} \cdot 5.97\cdot10^{24}}{6.77\cdot10^{6}}}\,\mathrm{m/s} \approx 7670\,\mathrm{m/s} = 7.67\,\mathrm{km/s}$.

:::simboli
F_\mathrm{g} | gravitational force | F_\mathrm{g} = \frac{G m M}{r^2} | N
F_\mathrm{c} | centripetal force | F_\mathrm{c} = \frac{m v^2}{r} | N
G | gravitational constant | | N\,m^2/kg^2 | $6.67\cdot10^{-11}$
m | mass of the orbiting body (planet, satellite) | | kg | cancels
M | mass of the central body (the Sun or the Earth) | | kg
r | distance from the centre of the central body (orbital radius) | | m
v | orbital speed | v = \sqrt{\frac{G M}{r}} | m/s
T | orbital period | T^2 = \frac{4\pi^2 r^3}{G M} | s | in example 3 also the time of one rotation of the Earth
a | semi-major axis of the ellipse | | m | for planets often in a.e.
a_\mathrm{M} | semi-major axis of the orbit of Mars | | a.e.
T_\mathrm{M} | orbital period of Mars | T_\mathrm{M} = \sqrt{a_\mathrm{M}^3} | leto | $a$ v a.e.
a_\mathrm{Z} | semi-major axis of the Earth's orbit | | a.e. | $1\,\mathrm{a.e.}$
T_\mathrm{Z} | orbital period of the Earth | | leto | $1$ year
M_\mathrm{Z} | mass of the Earth | | kg
R_\mathrm{Z} | radius of the Earth | | km
h | height of the satellite above the surface | h = r - R_\mathrm{Z} | km
T_\mathrm{GPS} | orbital period of a GPS satellite | | h
r_\mathrm{GPS} | orbital radius of a GPS satellite | r_\mathrm{GPS} = r \left(\frac{T_\mathrm{GPS}}{T}\right)^{2/3} | km
h_\mathrm{GPS} | height of a GPS satellite above the surface | h_\mathrm{GPS} = r_\mathrm{GPS} - R_\mathrm{Z} | km
:::
