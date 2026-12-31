---
izvirnik: fd751f964952
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Offshore wind farms send energy to land through submarine direct-current cables carrying a current of more than a thousand amperes. Biologists were worried that the magnetic field of the cables might confuse eels, sharks and turtles, which orient themselves by the Earth's field. The engineers' answer was surprising: the current does not flow through one cable but through two, close together and in opposite directions. The same current, two cables, yet the field above the seabed is **ten times** weaker, and a few metres higher even sixty times. Why do two conductors give less than a single one? The answer comes from two laws that tell us what field a current creates: the **Biot–Savart law** and **Ampère's law**.

## Razlaga

### A picture of the field around a conductor

Let us place a few compasses on a piece of cardboard through which a current flows vertically. The needles do not turn towards the conductor but set themselves **tangentially** to circles around it. Closer to the conductor the needles deflect more strongly when the current is switched on; far away the field of the current hardly moves them and they point almost along the Earth's field.

:::risba skica
opis: Cross-section perpendicular to the conductor. In the middle is the conductor, marked by a small circle with a dot: the current flows out of the page towards us. Around it are two concentric circular magnetic field lines. The arrows on the field lines show the direction of the field B: anticlockwise.
območje: -5; -4,8 .. 5; 3,8
krog: 0; 0 | 1,5 | modra
krog: 0; 0 | 3 | modra
krog: 0; 0 | 0,35 | debelo
točka: 0; 0
puščica: 1,5; -0,35 -> 1,5; 0,35 | | | modra
puščica: 0,35; 1,5 -> -0,35; 1,5 | | | modra
puščica: -1,5; 0,35 -> -1,5; -0,35 | | | modra
puščica: -0,35; -1,5 -> 0,35; -1,5 | | | modra
puščica: 3; -0,35 -> 3; 0,35 | B | desno | modra
puščica: 0,35; 3 -> -0,35; 3 | | | modra
puščica: -3; 0,35 -> -3; -0,35 | | | modra
puščica: -0,35; -3 -> 0,35; -3 | | | modra
napis: 0,5; 0,55 | I | desno
napis: 0; -4,2 | current I flows out of the page; the field lines are circles | sredina
:::

The direction of the field lines is given by the **right-hand rule**: the thumb points in the direction of the current, and the curled fingers show the direction of the field. In the figure above (current out of the page) the field lines run anticlockwise.

**Definition.** We describe the magnetic field by the **magnetic flux density** vector $\vec{B}$; the unit is the **tesla**, $1\,\mathrm{T} = 1\,\mathrm{V\,s/m^2}$. Magnetic field lines are always closed.

To get a feeling for how large flux densities are:

| Source | $B$ |
|---|---|
| Earth's field | about $50\,\mu\mathrm{T}$ |
| under a power line | up to $10\,\mu\mathrm{T}$ |
| fridge magnet | about $10\,\mathrm{mT}$ |
| MRI scanner | $1.5$ to $3\,\mathrm{T}$ |

### The Biot–Savart law: the contribution of a piece of conductor

Let us imagine the conductor cut into short pieces. Each piece $\mathrm{d}\vec{l}$ (a vector in the direction of the current) contributes a tiny part to the field at the point $P$. The total field is the vector sum of all the tiny parts. This is the **principle of superposition**.

**Theorem (Biot–Savart law).** Let the current $I$ be steady (constant in time) and let the surroundings be vacuum or air. A piece of conductor $\mathrm{d}\vec{l}$ contributes, at a point at a distance $r$,

$$\mathrm{d}\vec{B} = \frac{\mu_0 I}{4\pi}\,\frac{\mathrm{d}\vec{l} \times \hat{r}}{r^2},$$

where $\hat{r}$ is the unit vector from the piece towards the point and $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$ is the **permeability of free space**. The magnitude of the contribution is $\mathrm{d}B = \frac{\mu_0 I}{4\pi}\,\frac{\mathrm{d}l\,\sin\varphi}{r^2}$, where $\varphi$ is the angle between $\mathrm{d}\vec{l}$ and $\hat{r}$.

We can read three things from the law. The contribution falls with the square of the distance. A piece contributes nothing at points on its own line ($\sin\varphi = 0$). The contribution is perpendicular to the piece and to the direction towards the point.

**A straight segment of a conductor.** The point is at a distance $a$ from the line of the segment. We see the ends of the segment at the angles $\beta_1$ and $\beta_2$, measured from the perpendicular to the segment. All the contributions point in the same direction, so we simply add the magnitudes.

*Derivation.* A piece at the position $x$ from the perpendicular has $r = \sqrt{x^2 + a^2}$ and $\sin\varphi = a/r$. We introduce $x = a\tan\beta$, so $\mathrm{d}x = a\,\mathrm{d}\beta/\cos^2\beta$ and $r = a/\cos\beta$. The contribution is then $\frac{\mu_0 I}{4\pi a}\cos\beta\,\mathrm{d}\beta$. The integral from $-\beta_1$ to $\beta_2$ gives

$$B = \frac{\mu_0 I}{4\pi a}\left(\sin\beta_1 + \sin\beta_2\right).$$

For an infinitely long conductor both angles are $90^\circ$, so

$$B = \frac{\mu_0 I}{2\pi a}.$$

**A circular loop, a point on the axis.** A loop of radius $R$, a point on the axis at a distance $z$ from the centre. Every piece is perpendicular to the direction towards the point, so $\mathrm{d}B = \frac{\mu_0 I\,\mathrm{d}l}{4\pi(R^2 + z^2)}$. The transverse components of opposite pieces cancel; what remains is the component along the axis, multiplied by $R/\sqrt{R^2 + z^2}$. The sum of all the $\mathrm{d}l$ is the circumference $2\pi R$:

$$B = \frac{\mu_0 I R^2}{2\left(R^2 + z^2\right)^{3/2}}.$$

At the centre ($z = 0$) we have $B = \mu_0 I/(2R)$. A coil with $N$ tightly wound turns has a field $N$ times larger.

:::premisli
Far from the loop ($z$ much greater than $R$), how quickly does the field on the axis fall: as $1/z$, $1/z^2$ or $1/z^3$? Why faster than for a straight conductor?
---
As $1/z^3$: $(z^2)^{3/2} = z^3$ remains in the denominator. The current in the loop flows in opposite directions on opposite sides, so from far away the contributions of opposite pieces almost cancel. For a straight conductor there is no such cancellation.
:::

### Ampère's law: going around a current

The Biot–Savart law can do everything, but the integrals quickly become difficult. When the current distribution has a lot of symmetry, another route is faster.

**Theorem (Ampère's law).** Let the currents be steady and the surroundings vacuum or air. Then for every closed path

$$\oint \vec{B} \cdot \mathrm{d}\vec{s} = \mu_0 I_{obj},$$

where $I_{obj}$ is the sum of the currents through the surface enclosed by the path. A current counts as positive if it has the direction of the thumb of the right hand when the fingers show the direction of travel. Currents outside the path contribute nothing, although they do create a field on the path itself.

*Proof for a straight conductor.* The field is $\mu_0 I/(2\pi r)$ and points along the tangent to the circle. For a piece of the path we therefore have $\vec{B} \cdot \mathrm{d}\vec{s} = \frac{\mu_0 I}{2\pi r}\,r\,\mathrm{d}\phi = \frac{\mu_0 I}{2\pi}\,\mathrm{d}\phi$, where $\mathrm{d}\phi$ is the angle at which the piece is seen from the conductor. A path that encloses the conductor makes a full turn ($2\pi$), so the integral is $\mu_0 I$. A path that does not enclose the conductor returns to the same angle, so the integral is zero.

In electrical engineering we often write the law with the **magnetic field strength** $\vec{H} = \vec{B}/\mu_0$ (in vacuum, unit $\mathrm{A/m}$): $\oint \vec{H} \cdot \mathrm{d}\vec{s} = I_{obj}$. What changes in iron is explained in the lesson on magnetic materials.

**How we use the law.** We choose a path on which, because of symmetry, $B$ has the same magnitude everywhere and is parallel to the path (or else perpendicular to it, so that the piece contributes nothing). The integral is then $B$ times the length of the path.

- **A thick round conductor** of radius $R$, with the current uniform over the cross-section. Outside ($r \ge R$) we have $B = \mu_0 I/(2\pi r)$, as if all the current were on the axis. Inside, a circle of radius $r$ encloses only the fraction $r^2/R^2$ of the current:
$$B = \frac{\mu_0 I r}{2\pi R^2}.$$
The field increases linearly up to the surface, where it is greatest, and then falls as $1/r$.
- **A toroid** with $N$ turns (a ring wound with wire). A circle of radius $r$ inside the ring encloses $N$ conductors, so $B \cdot 2\pi r = \mu_0 N I$ and
$$B = \frac{\mu_0 N I}{2\pi r}.$$
Outside the toroid the field is zero, because every outer circle encloses equal currents in both directions.
- **A long coil** with $N$ turns over a length $l$: inside, $B = \mu_0 N I/l$. This is the limit of the toroid when the radius becomes very large.

:::premisli
A coaxial cable has an inner conductor and around it a conductor in the form of a tube; the same current flows through them in opposite directions. What is the field outside the cable, and why does this matter for neighbouring devices?
---
Zero. A circle around the whole cable encloses the current $I - I = 0$, and because of symmetry the field is the same everywhere on the circle, so $B \cdot 2\pi r = 0$. The cable does not disturb neighbouring devices, and external fields do not disturb it.
:::

**When Ampère's law does not help.** The law always holds (for steady currents), but it is useful only when there is symmetry. For a finite segment, a circular loop or a square loop there is no path with a constant $B$; there we calculate with the Biot–Savart law.

## Rešeni primeri

### Example 1 (easier)

A direct-current submarine cable carrying a current of $1200\,\mathrm{A}$ is buried $1.0\,\mathrm{m}$ below the seabed. Treat the cable as a long straight conductor. What is the flux density of its field on the seabed directly above the cable, and what is it $5.0\,\mathrm{m}$ from the cable? Compare with the Earth's field of $50\,\mu\mathrm{T}$.

**Podatki:** $I = 1200\,\mathrm{A}$, $a_1 = 1.0\,\mathrm{m}$, $a_2 = 5.0\,\mathrm{m}$, $B_Z = 50\,\mu\mathrm{T}$, $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$
**Iščemo:** the flux densities $B_1$ and $B_2$, the ratio to $B_Z$

:::formula
$B = \dfrac{\mu_0 I}{2\pi a}$
:::

**Rešitev:**

1. The cable is much longer than the distance to the point, so the field of a long conductor applies. We make use of $\mu_0/(2\pi) = 2 \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$.
2. On the seabed: $B_1 = 2 \cdot 10^{-7} \cdot 1200/1.0\,\mathrm{T} = 2.4 \cdot 10^{-4}\,\mathrm{T} = 240\,\mu\mathrm{T}$.
3. At a distance of $5.0\,\mathrm{m}$: the field falls as $1/a$, so $B_2 = 240\,\mu\mathrm{T}/5 = 48\,\mu\mathrm{T}$.
4. Comparison: $240\,\mu\mathrm{T}/50\,\mu\mathrm{T} = 4.8$.
5. Answer: on the seabed the field is $240\,\mu\mathrm{T}$, almost five times stronger than the Earth's; at $5\,\mathrm{m}$ it is $48\,\mu\mathrm{T}$, comparable with the Earth's. A compass above the cable would point the wrong way.

### Example 2

For measurements in a laboratory that studies the magnetic orientation of animals, we want to create a field of $50\,\mu\mathrm{T}$ at the centre of a circular coil, opposite to the Earth's field, in order to cancel it. The coil has $40$ turns with a radius of $20\,\mathrm{cm}$. What current do we need? What is the field of the coil on the axis $10\,\mathrm{cm}$ from the centre?

**Podatki:** $B_0 = 50\,\mu\mathrm{T}$, $N = 40$, $R = 0.20\,\mathrm{m}$, $z = 0.10\,\mathrm{m}$, $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$
**Iščemo:** the current $I$, the flux density $B(z)$ on the axis

:::formula
$B(z) = \dfrac{\mu_0 N I R^2}{2\left(R^2 + z^2\right)^{3/2}}$, at the centre $B_0 = \dfrac{\mu_0 N I}{2R}$
:::

**Rešitev:**

1. From the field at the centre we express the current: $I = 2RB_0/(\mu_0 N)$.
2. $I = 2 \cdot 0.20 \cdot 5.0 \cdot 10^{-5}/(4\pi \cdot 10^{-7} \cdot 40)\,\mathrm{A} \approx 0.398\,\mathrm{A}$.
3. On the axis we divide $B(z)$ by $B_0$; the current and the number of turns cancel: $B(z)/B_0 = \left(R^2/(R^2 + z^2)\right)^{3/2}$.
4. $R^2/(R^2 + z^2) = 0.04/0.05 = 0.8$, and $0.8^{3/2} \approx 0.716$.
5. $B(z) \approx 0.716 \cdot 50\,\mu\mathrm{T} \approx 35.8\,\mu\mathrm{T}$.
6. Answer: we need a current of about $0.40\,\mathrm{A}$. But only $10\,\mathrm{cm}$ from the centre the field is already more than a quarter smaller, so a single coil does not cancel the field over a larger space.

### Example 3 (harder)

Two submarine cables lie horizontally side by side, with their axes $10\,\mathrm{cm}$ apart, $1.0\,\mathrm{m}$ below the seabed. Each carries $1200\,\mathrm{A}$, in opposite directions. a) What is the flux density on the seabed directly above the midpoint between the cables, and which way does it point? b) How large is this field compared with the field of one cable at the same distance? c) What is the field $5.0\,\mathrm{m}$ above the seabed (above the midpoint), and what is the ratio to the field of one cable?

:::risba skica
opis: Cross-section perpendicular to the cables (not to scale). At the bottom the cables lie side by side, and the distance between their axes is d = 10 cm. In the left one the current flows out of the page (a small circle with a dot), in the right one into the page (a small circle with a cross). The point P lies on the seabed, h = 1.0 m vertically above the midpoint between the cables.
območje: -6,5; -2 .. 6,5; 6,4
črta: -5; 5 -> 5; 5 | siva debelo
črta: -1,6; 0 -> 1,6; 0
črta: 0; 0 -> 0; 5 | črtkano
krog: -2; 0 | 0,4 | debelo
točka: -2; 0
krog: 2; 0 | 0,4 | debelo
črta: 1,72; -0,28 -> 2,28; 0,28
črta: 1,72; 0,28 -> 2,28; -0,28
točka: 0; 5 | P | nad
napis: 5; 5,5 | seabed | levo | siva
napis: 0,3; 2,5 | h = 1,0 m | desno
črta: -2; -1,2 -> 2; -1,2 | siva
črta: -2; -0,9 -> -2; -1,5 | siva
črta: 2; -0,9 -> 2; -1,5 | siva
napis: 0; -1,3 | d = 10 cm | pod
napis: -2,6; 0 | I out of the page | levo
napis: 2,6; 0 | I into the page | desno
:::

**Podatki:** $d = 0.10\,\mathrm{m}$, $h = 1.0\,\mathrm{m}$, $I = 1200\,\mathrm{A}$ (opposite directions), height $5.0\,\mathrm{m}$ above the seabed, so $h_2 = 6.0\,\mathrm{m}$ above the cables, $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$
**Iščemo:** $B_P$ and its direction, the ratio to one cable, $B$ at $h_2$

:::formula
$B_1 = \dfrac{\mu_0 I}{2\pi r}$ for each cable; vector sum; from far away $B \approx \dfrac{\mu_0 I d}{2\pi h^2}$
:::

**Rešitev:**

1. Distance from each cable to $P$: $r = \sqrt{h^2 + (d/2)^2} = \sqrt{1.0025}\,\mathrm{m} \approx 1.0012\,\mathrm{m}$.
2. Magnitude of the field of each cable at $P$: $B_1 = \mu_0 I/(2\pi r) \approx 2.397 \cdot 10^{-4}\,\mathrm{T}$. The magnitudes are equal, but the directions are not.
3. Each vector is perpendicular to the line joining the cable and $P$. Because the currents are opposite, the **horizontal** components cancel and the **vertical** ones add. The vertical component of each field is $B_1 \cdot (d/2)/r$.
4. Together: $B_P = 2B_1 \cdot \dfrac{d/2}{r} = \dfrac{\mu_0 I d}{2\pi r^2}$.
5. $B_P = 2 \cdot 10^{-7} \cdot 1200 \cdot 0.10/1.0025\,\mathrm{T} \approx 2.39 \cdot 10^{-5}\,\mathrm{T} = 23.9\,\mu\mathrm{T}$, vertically upwards (for the current directions in the figure).
6. b) One cable at a distance of $1.0\,\mathrm{m}$ (Example 1) gives $240\,\mu\mathrm{T}$; the ratio is $240/23.9 \approx 10$.
7. c) At $h_2 = 6.0\,\mathrm{m}$ the term $d/2$ is negligible: $B \approx 2 \cdot 10^{-7} \cdot 1200 \cdot 0.10/36\,\mathrm{T} \approx 6.7 \cdot 10^{-7}\,\mathrm{T} = 0.67\,\mu\mathrm{T}$.
8. One cable: $2 \cdot 10^{-7} \cdot 1200/6.0\,\mathrm{T} = 4.0 \cdot 10^{-5}\,\mathrm{T} = 40\,\mu\mathrm{T}$; the ratio is $40/0.67 \approx 60$.
9. Answer: on the seabed the pair of cables gives a vertical field of about $24\,\mu\mathrm{T}$, ten times less than one cable. The field of the pair falls as $1/h^2$, the field of one cable as $1/h$, so $5\,\mathrm{m}$ above the seabed the difference is already sixtyfold, and the field of the pair is about $75$ times weaker than the Earth's.

### Example 4 – your turn

A round copper busbar in a substation has a radius of $1.5\,\mathrm{cm}$; it carries a direct current of $900\,\mathrm{A}$, uniform over the cross-section. What is the flux density $0.50\,\mathrm{cm}$ from the axis, at the surface and $3.0\,\mathrm{cm}$ from the axis?

**Podatki:** $R = 0.015\,\mathrm{m}$, $I = 900\,\mathrm{A}$ (uniform over the cross-section), $r_1 = 0.0050\,\mathrm{m}$, $r_2 = R$, $r_3 = 0.030\,\mathrm{m}$, $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$
**Iščemo:** $B(r_1)$, $B(R)$, $B(r_3)$

:::formula
inside $B = \dfrac{\mu_0 I r}{2\pi R^2}$, outside $B = \dfrac{\mu_0 I}{2\pi r}$
:::

**Rešitev:**

1. The symmetry is axial, so we take circles around the axis; on them $B$ is the same everywhere and tangential.
2. At the surface: $B(R) = 2 \cdot 10^{-7} \cdot 900/0.015\,\mathrm{T} = 0.012\,\mathrm{T} = 12\,\mathrm{mT}$.
3. Calculate the other two points yourself: which formula holds for $r_1$ and which for $r_3$?

:::premisli
What are $B(r_1)$ and $B(r_3)$?
---
$r_1$ is inside; the circle has a third of the radius, so it encloses $1/9$ of the current: $B(r_1) = 2 \cdot 10^{-7} \cdot 900 \cdot 0.0050/0.015^2\,\mathrm{T} = 4.0\,\mathrm{mT}$ (a third of the value at the surface, because the field inside grows linearly). $r_3$ is outside, twice as far from the axis as the surface ($r_3 = 2R$), so the field is half that at the surface: $B(r_3) = 12\,\mathrm{mT}/2 = 6.0\,\mathrm{mT}$.
:::

## Pogoste napake

- **Mixing up the formulas for the loop and the conductor.** Writing $\mu_0 I/(2\pi R)$ for the centre of a loop is wrong: there it is $\mu_0 I/(2R)$, larger by a factor of $\pi$. The straight conductor has $2\pi$ because the length of the circle is $2\pi r$; the loop does not have this circle in the denominator.
- **Ampère's law without symmetry.** “A circle through the centre of the loop encloses the current $I$, so $B \cdot 2\pi r = \mu_0 I$” is wrong: on such a path $B$ is not the same everywhere and parallel to the path. The law holds, but we cannot take $B$ out of the integral.
- **The whole current inside a thick conductor.** A path inside the conductor encloses only the fraction $r^2/R^2$ of the current. Anyone who takes the whole current gets a field that grows to infinity towards the axis, whereas in reality it is zero on the axis.
- **Adding magnitudes instead of vectors.** For two cables with opposite currents “$2 \cdot 240\,\mu\mathrm{T}$” is not correct; we add vectors that are almost opposite. Draw the direction of each field before adding.
- **The field of a conductor as $1/r^2$.** What falls with the square of the distance is the contribution of a short piece (Biot–Savart); the field of a long conductor falls as $1/r$.

## Povzetek

- A current creates a magnetic field; the field lines of a straight conductor are circles, and the direction is given by the right-hand rule.
- Biot–Savart: $\mathrm{d}\vec{B} = \frac{\mu_0 I}{4\pi}\,\frac{\mathrm{d}\vec{l} \times \hat{r}}{r^2}$; the total field is the vector sum of the contributions.
- Segment: $B = \frac{\mu_0 I}{4\pi a}(\sin\beta_1 + \sin\beta_2)$; long conductor $\mu_0 I/(2\pi a)$; loop, on the axis $\mu_0 I R^2/(2(R^2 + z^2)^{3/2})$, at the centre $\mu_0 I/(2R)$.
- Ampère: $\oint \vec{B} \cdot \mathrm{d}\vec{s} = \mu_0 I_{obj}$ for steady currents; useful when there is symmetry.
- Thick conductor: inside $\mu_0 I r/(2\pi R^2)$; toroid $\mu_0 N I/(2\pi r)$; coaxial cable zero outside.
- A pair of opposite currents: from far away $B \approx \mu_0 I d/(2\pi h^2)$.

## Za izpit

You must be able to state:

- the Biot–Savart law with its conditions, the meaning of all the quantities and the direction of the contribution;
- the derivation of the field of a finite straight segment and the limit for a long conductor;
- the derivation of the field on the axis of a circular loop and the behaviour far from the loop;
- Ampère's law with its conditions, the sign rule for the enclosed current and the proof for a straight conductor;
- the derivations of the field of a thick conductor (inside and outside), a toroid and a long coil, and an explanation of when Ampère's law is not enough.

### Task 1

A coaxial cable has an inner conductor of radius $a = 1.0\,\mathrm{mm}$ and an outer conductor in the form of a tube with inner radius $b = 3.5\,\mathrm{mm}$ and outer radius $c = 4.0\,\mathrm{mm}$. The inner one carries $10\,\mathrm{A}$ and the outer one the same current back; in both the current is uniformly distributed over the cross-section. Derive $B(r)$ in all four regions and calculate the field at $r = 0.50\,\mathrm{mm}$, $2.0\,\mathrm{mm}$, $3.8\,\mathrm{mm}$ and $5.0\,\mathrm{mm}$. Where is the field greatest?

**Rešitev:**

1. The symmetry is axial: the path is a circle of radius $r$, $\oint \vec{B} \cdot \mathrm{d}\vec{s} = B \cdot 2\pi r = \mu_0 I_{obj}(r)$.
2. $r \le a$: $I_{obj} = I r^2/a^2$, so $B = \mu_0 I r/(2\pi a^2)$. At $0.50\,\mathrm{mm}$: $B = 2 \cdot 10^{-7} \cdot 10 \cdot 0.0005/0.001^2\,\mathrm{T} = 1.0\,\mathrm{mT}$.
3. $a \le r \le b$: $I_{obj} = I$, $B = \mu_0 I/(2\pi r)$. At $2.0\,\mathrm{mm}$: $B = 2 \cdot 10^{-7} \cdot 10/0.002\,\mathrm{T} = 1.0\,\mathrm{mT}$.
4. $b \le r \le c$: in the tube the fraction $(r^2 - b^2)/(c^2 - b^2)$ of the return current is enclosed, so $I_{obj} = I\left(1 - \frac{r^2 - b^2}{c^2 - b^2}\right) = I\,\frac{c^2 - r^2}{c^2 - b^2}$ and $B = \frac{\mu_0 I}{2\pi r} \cdot \frac{c^2 - r^2}{c^2 - b^2}$.
5. At $3.8\,\mathrm{mm}$: $\frac{16 - 14.44}{16 - 12.25} = 0.416$, so $I_{obj} = 4.16\,\mathrm{A}$ and $B = 2 \cdot 10^{-7} \cdot 4.16/0.0038\,\mathrm{T} \approx 0.219\,\mathrm{mT}$.
6. $r \ge c$: $I_{obj} = I - I = 0$, so $B = 0$; also at $5.0\,\mathrm{mm}$.
7. The field increases inside and decreases for $r > a$. It is greatest at the surface of the inner conductor: $B(a) = 2 \cdot 10^{-7} \cdot 10/0.001\,\mathrm{T} = 2.0\,\mathrm{mT}$.
8. Answer: $B$ is $1.0\,\mathrm{mT}$, $1.0\,\mathrm{mT}$, $0.22\,\mathrm{mT}$ and $0$. The greatest field, $2.0\,\mathrm{mT}$, is at the surface of the inner conductor; there is no field outside the cable.

### Task 2

From the Biot–Savart law derive the flux density on the axis of a circular loop of radius $R$ carrying a current $I$. Show that far from the loop $B \approx \mu_0 m/(2\pi z^3)$, where $m = I\pi R^2$ is the magnetic moment of the loop. Explain why this field cannot be calculated with Ampère's law.

**Rešitev:**

1. Each piece $\mathrm{d}\vec{l}$ is perpendicular to the line joining it to the point on the axis, so $\sin\varphi = 1$ and $\mathrm{d}B = \frac{\mu_0 I\,\mathrm{d}l}{4\pi(R^2 + z^2)}$.
2. The contribution is perpendicular to the joining line. We resolve it into a component along the axis and a transverse one. The opposite piece of the loop has the opposite transverse component, so the transverse components cancel.
3. The axial component is $\mathrm{d}B \cdot \frac{R}{\sqrt{R^2 + z^2}}$; all the pieces have the same distance and the same angle.
4. We add up around the circumference, $\oint \mathrm{d}l = 2\pi R$: $B = \frac{\mu_0 I}{4\pi(R^2 + z^2)} \cdot \frac{R}{\sqrt{R^2 + z^2}} \cdot 2\pi R = \frac{\mu_0 I R^2}{2(R^2 + z^2)^{3/2}}$.
5. For $z \gg R$ we have $(R^2 + z^2)^{3/2} \approx z^3$, so $B \approx \frac{\mu_0 I R^2}{2z^3} = \frac{\mu_0 I\pi R^2}{2\pi z^3} = \frac{\mu_0 m}{2\pi z^3}$.
6. Ampère's law holds here too, but there is no path on which $B$ would have the same magnitude everywhere and be parallel to the path: the field of the loop has no axial symmetry about any straight line in the direction of the current. We cannot write the integral as $B$ times the length.
7. Answer: $B = \mu_0 I R^2/(2(R^2 + z^2)^{3/2})$; far from the loop it falls as $1/z^3$, like the field of a dipole; Ampère's law gives no solution here, because the symmetry is missing.

## Drugače: Z analogijo

From electrostatics you already know a pair of laws that behaves in the same way:

- **Coulomb's law ↔ Biot–Savart law.** Both give the field of a small source, which falls as $1/r^2$; we obtain the total field by adding up (integrating) the contributions.
- **Gauss's law ↔ Ampère's law.** Gauss counts the charge **inside a closed surface**, Ampère the current **through a closed path**. Both are always correct, but useful only when there is symmetry: Gauss for a sphere, a cylinder and a plane, Ampère for a conductor, a toroid and a coil.
- **The difference.** Electric field lines begin and end on charges; magnetic field lines are closed around currents. That is why Gauss “encloses” the source with a surface, whereas Ampère “goes around” it with a path.

Anyone who can calculate the field of a charged cylinder with Gauss's law can calculate the field of a thick conductor with Ampère's: step by step it is the same route, only $\varepsilon_0$ and charge are replaced by $\mu_0$ and current.

## Drugače: Uporaba v stroki

**Current clamps and the Rogowski coil.** An electrician measures the current in a cable without breaking the circuit: the ring of the clamp encloses the conductor, a sensor measures the field, and by Ampère's law $\oint \vec{B} \cdot \mathrm{d}\vec{s}$ is proportional to the current regardless of where in the ring the conductor lies.

**Laying cables.** In submarine and underground cables, conductors with opposite currents are laid close together or as a coaxial cable, so that their fields cancel (Example 3). In this way they disturb marine animals and ships' navigation less.

**Radiation protection.** For power lines and transformer stations the field is calculated by superposition of the contributions of all the conductors. The international commission ICNIRP recommends a limit of $200\,\mu\mathrm{T}$ for the general public at $50\,\mathrm{Hz}$; Slovenian regulations are stricter for homes, schools and nurseries.

**Compensating the Earth's field.** Laboratories for magnetometry and biology use pairs of coils (a Helmholtz pair: two coils one radius apart), because a single coil gives a field that is too non-uniform (Example 2).

## Drugače: Korak za korakom s številkami

A square loop with a side of $0.20\,\mathrm{m}$, current $5.0\,\mathrm{A}$. What is the field at the centre?

1. Each side is a segment; the centre is at a distance of $a = 0.10\,\mathrm{m}$ from it.
2. From the centre we see the ends of a side at the angles $\beta_1 = \beta_2 = 45^\circ$.
3. One side: $B_s = 10^{-7} \cdot 5.0/0.10 \cdot 2\sin 45^\circ\,\mathrm{T} \approx 7.07\,\mu\mathrm{T}$.
4. All four sides give a field in the same direction: $B = 4B_s \approx 28.3\,\mu\mathrm{T}$.
5. For comparison, the inscribed circular loop with a radius of $0.10\,\mathrm{m}$: $\mu_0 I/(2R) \approx 31.4\,\mu\mathrm{T}$. In the square the current is on average farther from the centre, so the field is somewhat smaller.

## Preveri se

? Around a bundle of three conductors with currents $+5\,\mathrm{A}$, $+3\,\mathrm{A}$ and $-2\,\mathrm{A}$ (sign relative to the direction of travel) we lay a closed path; a fourth conductor with a current of $10\,\mathrm{A}$ lies outside the path. What is $\oint \vec{B} \cdot \mathrm{d}\vec{s}$?
- $\mu_0 \cdot 20\,\mathrm{A}$
~ You also added the outer conductor and took all the currents with a positive sign; only the enclosed current counts, with its sign.
- $\mu_0 \cdot 10\,\mathrm{A}$
~ You took all three enclosed currents with a positive sign; the current $-2\,\mathrm{A}$ flows in the opposite direction and is subtracted.
+ $\mu_0 \cdot 6\,\mathrm{A}$
> The enclosed current is $5 + 3 - 2 = 6\,\mathrm{A}$. The outer conductor changes the field on the path, but not the integral.

? A current $I$ flows through a circular loop of radius $R$, through a long straight conductor and through a coaxial cable. Order the flux densities from the largest to the smallest: at the centre of the loop, at a distance $R$ from the straight conductor, at a distance $R$ from the axis of the cable (outside the cable).
+ loop, straight conductor, cable
- straight conductor, loop, cable
~ In the loop all the current is at a distance $R$ and all the contributions point in the same direction; $\mu_0 I/(2R)$ is $\pi$ times more than $\mu_0 I/(2\pi R)$.
- cable, loop, straight conductor
~ The cable has two conductors, but with opposite currents: the enclosed current outside is zero, so the field is zero.
> $\mu_0 I/(2R) > \mu_0 I/(2\pi R) > 0$.

? What happens to the field above the midpoint of a pair of cables with opposite currents, far away (Example 3), if we double the distance to the cables?
- It falls to a half.
~ This is how the field of one long conductor falls; for a pair the contributions almost cancel and what remains is $1/h^2$.
+ It falls to a quarter.
- It stays the same, because the currents are equal.
~ The field always decreases with distance; equal currents only tell us that the contributions are equally large.
> From far away $B \approx \mu_0 I d/(2\pi h^2)$, so doubling $h$ gives a quarter of the field.

? A toroid has $1000$ turns and the current is $0.50\,\mathrm{A}$. What is the flux density in the ring at a distance of $10\,\mathrm{cm}$ from the axis of the toroid?
+ $1.0\,\mathrm{mT}$
- $6.3\,\mathrm{mT}$
~ You used the formula for a coil with a length of $l = 0.10\,\mathrm{m}$; the length of a field line in the toroid is the circumference $2\pi r$.
- $0$
~ It is outside the toroid that the field is zero; in the ring the circle encloses all $1000$ turns.
> $B = \mu_0 N I/(2\pi r) = 2 \cdot 10^{-7} \cdot 1000 \cdot 0.50/0.10\,\mathrm{T} = 1.0\,\mathrm{mT}$.

? A circular loop with a radius of $5.0\,\mathrm{cm}$ carries a current of $10\,\mathrm{A}$. What is the flux density at its centre?
- $40\,\mu\mathrm{T}$
~ This is the field of a straight conductor at a distance of $5\,\mathrm{cm}$, $\mu_0 I/(2\pi R)$; for a loop there is no factor $\pi$ in the denominator.
- $63\,\mu\mathrm{T}$
~ You substituted the diameter instead of the radius; in the formula $\mu_0 I/(2R)$, $R$ is the radius.
+ $126\,\mu\mathrm{T}$
> $B = \mu_0 I/(2R) = 4\pi \cdot 10^{-7} \cdot 10/0.10\,\mathrm{T} \approx 1.26 \cdot 10^{-4}\,\mathrm{T}$.

:::simboli
\vec{B} | magnetic flux density vector | | T
B | magnetic flux density | | T
B_0 | flux density at the centre of the coil | B_0 = \frac{\mu_0 N I}{2R} | T
B_1, B_2 | flux density at two points or of one cable | | T
B_P | flux density of the pair of cables at the point P | | T
B_Z | flux density of the Earth's field | | T | about 50 µT
B_s | contribution of one side of the square | | T
\mathrm{d}B | magnitude of the contribution of a piece of conductor | | T
\vec{l} | vector of a piece of conductor in the direction of the current | | m | the piece $\mathrm{d}\vec{l}$ appears in the law
\vec{s} | vector along a closed path | | m | in Ampère's law the piece $\mathrm{d}\vec{s}$
\mathrm{d}l | length of a piece of conductor | | m
\hat{r} | unit vector from the piece towards the point | | –
r | distance from the piece or the axis to the point | | m
\varphi | angle between the piece of conductor and the direction towards the point | | °
I | electric current | | A
I_{obj} | enclosed current (with its sign) | | A
\mu_0 | permeability of free space | | V\,s/(A\,m) | 4π · 10⁻⁷ V s/(A m)
a | distance of the point from the line of the conductor | | m | for a coaxial cable the radius of the inner conductor
a_1, a_2 | distances from the cable | | m
\beta_1, \beta_2 | angles at which we see the ends of the segment | | ° | measured from the perpendicular
R | radius of the loop or of the thick conductor | | m
z | distance of the point on the axis from the centre of the loop | | m
N | number of turns | | –
\vec{H} | magnetic field strength | \vec{H} = \frac{\vec{B}}{\mu_0} | A/m | in vacuum
l | length of the coil | | m
d | distance between the axes of the cables | | m
h | distance from the cables to the point | | m
h_2 | height of the point above the cables | | m
m | magnetic moment of the loop | m = I\pi R^2 | A\,m^2
b, c | inner and outer radius of the outer conductor | | m
r_1, r_2, r_3 | distances from the axis of the busbar | | m
:::
