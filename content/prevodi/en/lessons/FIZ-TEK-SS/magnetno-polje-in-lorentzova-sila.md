---
izvirnik: e09302a0ebe3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1820 Hans Christian Ørsted noticed that a compass needle is deflected near a wire carrying a current. So a current acts on a magnet. Physicists immediately asked the reverse question: does a magnet act on a current? Soon afterwards André-Marie Ampère measured the forces between current-carrying conductors. At the end of the 19th century J. J. Thomson used a magnet to deflect cathode rays. From the curvature of their path he concluded that they were particles, much lighter than atoms. This is how the electron was discovered.

Today the same force helps with money. The precision balance in a goldsmith's shop has no spring. Beneath the pan is a coil in the gap of a magnet, and the electronics increase the current by just enough for the magnetic force to hold the pan in place. From the current the balance calculates the mass of a ring and thus its price. A laboratory that checks gold bars, on the other hand, turns a sample into ions and sends them through a magnetic field. Ions of gold and ions of tungsten, which forgers use to fill bars, bend along circles of different sizes.

How can a magnet separate real gold from a fake that a balance cannot detect? The answer lies in how a magnetic field bends a path.

## Razlaga

**A tempting wrong idea.** From electrostatics you know that the force on a charge points along the electric field lines: $\vec F = q\vec E$. So it is natural to think that a magnetic field pushes a charge along the magnetic field lines. Experiments show otherwise. A stationary charge in the field of a magnet feels nothing. Neither does a charge flying parallel to the field lines. The force appears only when the charge crosses the field lines, and it points **perpendicular** to both the field lines and the velocity.

**The correction: the Lorentz force.** We describe a magnetic field by the magnetic flux density $\vec B$; its unit is the tesla, $1\,\mathrm{T} = 1\,\mathrm{N/(A\,m)}$. A charge $q$ with velocity $\vec v$ is acted on by the **Lorentz force**

$$\vec F = q\,\vec v \times \vec B$$

The symbol $\times$ is the cross product: the result is perpendicular to both vectors. The size of the force is

$$F = |q| v B \sin\alpha$$

where $|q|$ is the size of the charge and $\alpha$ is the angle between $\vec v$ and $\vec B$. You find the direction with your right hand: point your outstretched fingers in the direction of $\vec v$ and curl them towards $\vec B$. Your thumb shows the force on a **positive** charge. On a negative charge, for example an electron, the force points in exactly the opposite direction.

| | Electric force | Magnetic force |
|---|---|---|
| stationary charge | acts | does not act |
| direction | along $\vec E$ | perpendicular to $\vec v$ and $\vec B$ |
| depends on speed | no | yes, $F \propto v\sin\alpha$ |

:::premisli
A proton in a vacuum is acted on only by the magnetic force. Can it move faster after a while than at the start? Why?
---
No. The force is always perpendicular to the velocity, so it does no work and the kinetic energy does not change. The field changes only the **direction** of the velocity; its size stays the same.
:::

**Circular motion.** A force that is always perpendicular to the velocity and of constant size is precisely the force towards the centre that you know from circular motion. If $\vec v \perp \vec B$, the charge moves uniformly in a circle.

:::risba skica
opis: A positive charge moves in a circle in a magnetic field pointing into the screen (× symbols). At the bottom of the circle it is moving to the right, and the arrow of the force F points up towards the centre of the circle S.
območje: 0; 0 .. 8; 5
enota: 38
napis: 1; 1 | × | sredina
napis: 1; 2,5 | × | sredina
napis: 1; 4 | × | sredina
napis: 7; 1 | × | sredina
napis: 7; 2,5 | × | sredina
napis: 7; 4 | × | sredina
krog: 4; 2,5 | 2 | modra črtkano
točka: 4; 2,5 | S | desno
točka: 4; 0,5 | + | pod levo | rdeča
puščica: 4; 0,5 -> 5,6; 0,5 | v | pod | debelo
puščica: 4; 0,5 -> 4; 1,8 | F | levo | oranžna
podnapis: Positive charge, field B into the screen: the force points towards the centre.
:::

The magnetic force is the force towards the centre, so the equation $|q| v B = \dfrac{m v^2}{r}$ holds. From it you get the radius of the circle:

$$r = \frac{m v}{|q| B}$$

The orbital period is $t_0 = \dfrac{2\pi r}{v}$. When you substitute the radius, the speed cancels:

$$t_0 = \frac{2\pi m}{|q| B}$$

The radius is proportional to the momentum $mv$, while the orbital period does not depend on the speed at all. A faster particle describes a larger circle in the same time. This is how a cyclotron works, an accelerator that speeds the particle up further on every revolution with an alternating voltage of constant frequency.

In the simulation “Charge in a magnetic field” below, choose a proton with a speed of $2 \cdot 10^6\,\mathrm{m/s}$, then double the speed. Observe the displayed radius of the path: it doubles. Then choose an antiproton (the same mass, the opposite charge) and see which way it bends.

:::premisli
A proton and an alpha particle (charge $2e$, mass approximately $4 m_p$) enter the same field at the same speed. Predict which one has the larger path and how many times larger.
---
The alpha particle. Its mass is four times as large but its charge only twice, so $r = \frac{mv}{qB}$ is twice as large as for the proton.
:::

**Entering at an angle: a helix.** If the velocity makes an angle $\alpha$ with the field lines, resolve it. The component $v_\perp = v\sin\alpha$ causes circular motion. The component $v_\parallel = v\cos\alpha$ stays unchanged, because there is no force along $\vec B$. The path is a helix of radius $r = \frac{m v_\perp}{|q|B}$. Its **pitch** $h$ is the distance the particle travels along the field lines in one revolution:

$$h = v_\parallel\, t_0$$

In this way particles from the Sun spiral along the Earth's field lines towards the poles and cause the polar lights.

**Velocity selector.** Suppose an ion is acted on at the same time by an electric field $E$ and a magnetic field $B$ perpendicular to it, so that the forces point in opposite directions. The forces are equal in size at only one speed: from the equation $qE = qvB$ it follows that $v = \frac{E}{B}$. Faster and slower ions are deflected onto a barrier. Such a selector is the entrance to a mass spectrometer, a device that separates ions by mass (Example 3).

**Force on a conductor.** An electric current is charges in motion. If we add up the forces on all the charge carriers in a straight piece of wire of length $l$, we get

$$F = I l B \sin\alpha$$

where $\alpha$ is the angle between the wire and $\vec B$. The right hand again shows the direction, with the fingers in the direction of the current.

A current itself also creates a magnetic field. A straight conductor with a current $I$ is surrounded by circular field lines with $B = \frac{\mu_0 I}{2\pi r}$, where $\mu_0 = 4\pi \cdot 10^{-7}\,\mathrm{T\,m/A}$ (simulation “Field of a straight conductor”). Each of two parallel conductors is in the field of the other. The right hand shows that for currents in the same direction the force on each points towards the other, so the conductors attract. For a long time the definition of the ampere was based on this force.

**A strategy for competition problems.** (1) First find the direction of the force with your right hand and mind the sign of the charge. (2) Resolve the velocity into a part along $\vec B$ and a part perpendicular to it. (3) Find which force is the force towards the centre and write the equation of circular motion. (4) For a particle accelerated by a voltage, you get the speed from the energy, because the magnetic field does no work. (5) If the field occupies only part of the space, draw the circle: its centre lies on the normal to the velocity at the point of entry, a radius $r$ away. From the sketch you then read off where and at what angle the particle leaves.

## Rešeni primeri

### Example 1: a balance in a goldsmith's shop

A precision balance balances weight with the force on a coil in the gap of a magnet. There is a total of $4.0\,\mathrm{m}$ of wire (all the turns) in the field, perpendicular to a field with flux density $0.50\,\mathrm{T}$. When the goldsmith places a ring on the pan, the balance must increase the current by $25\,\mathrm{mA}$ for the pan to stay in place. What is the mass of the ring? How much is the ring worth if the goldsmith buys gold at €$60$ per gram?

**Podatki:** $l = 4.0\,\mathrm{m}$, $B = 0.50\,\mathrm{T}$, $\Delta I = 25\,\mathrm{mA}$, $\alpha = 90^\circ$, price $60$ €/g, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the mass of the ring $m$ and its value

:::formula
Force on a conductor $F = \Delta I\, l B$, equilibrium $F = m g$
:::

**Rešitev:**

1. The additional magnetic force has to balance only the weight of the ring, so we count only the increase in the current: $\Delta I = 0.025\,\mathrm{A}$.
2. Force: $F = 0.025 \cdot 4.0 \cdot 0.50\,\mathrm{N} = 0.050\,\mathrm{N}$.
3. Mass: $m = \frac{F}{g} = \frac{0.050\,\mathrm{N}}{9.81\,\mathrm{m/s^2}} \approx 5.10 \cdot 10^{-3}\,\mathrm{kg} = 5.10\,\mathrm{g}$.
4. Value: $5.10 \cdot 60 = 306$ euros.
5. Answer: the ring has a mass of $5.10\,\mathrm{g}$ and is worth approximately €$306$.

### Example 2: Thomson's electron

We accelerate an electron from rest with a voltage of $2.0\,\mathrm{kV}$. It then enters a magnetic field with flux density $2.0\,\mathrm{mT}$ perpendicular to the field lines. What is the radius of its path?

**Podatki:** $U = 2.0\,\mathrm{kV} = 2000\,\mathrm{V}$, $B = 2.0\,\mathrm{mT} = 0.0020\,\mathrm{T}$, $\alpha = 90^\circ$, $e = 1.602 \cdot 10^{-19}\,\mathrm{As}$, $m_e = 9.109 \cdot 10^{-31}\,\mathrm{kg}$
**Iščemo:** the radius of the path $r$

:::formula
$e U = \frac{1}{2} m_e v^2$, then $r = \frac{m_e v}{e B}$
:::

**Rešitev:**

1. We get the speed from the energy, because only the electric field does work: $v = \sqrt{\frac{2eU}{m_e}} \approx 2.65 \cdot 10^7\,\mathrm{m/s}$.
2. The magnetic force is the force towards the centre: $r = \frac{m_e v}{e B} = \frac{9.109 \cdot 10^{-31} \cdot 2.65 \cdot 10^{7}}{1.602 \cdot 10^{-19} \cdot 0.0020}\,\mathrm{m} \approx 0.075\,\mathrm{m}$.
3. Answer: the electron moves in a circle with a radius of approximately $7.5\,\mathrm{cm}$.

### Example 3: a forged gold bar

Tungsten has almost the same density as gold, so you cannot detect a fake by weighing. A laboratory ionises a sample from the bar. Ions with charge $+e$ pass through a velocity selector with $E = 2.0 \cdot 10^4\,\mathrm{V/m}$ and $B_1 = 0.20\,\mathrm{T}$. Then they enter a field $B_2 = 0.50\,\mathrm{T}$ at right angles, describe a semicircle and hit a detector. A gold ion has a mass of $197\,\mathrm{u}$, a tungsten ion $184\,\mathrm{u}$. How far apart are the traces of gold and tungsten?

**Podatki:** $q = e = 1.602 \cdot 10^{-19}\,\mathrm{As}$, $E = 2.0 \cdot 10^4\,\mathrm{V/m}$, $B_1 = 0.20\,\mathrm{T}$, $B_2 = 0.50\,\mathrm{T}$, $m_\mathrm{Au} = 197\,\mathrm{u}$, $m_\mathrm{W} = 184\,\mathrm{u}$, $1\,\mathrm{u} = 1.661 \cdot 10^{-27}\,\mathrm{kg}$
**Iščemo:** the distance $\Delta d$ between the traces

:::formula
$v = \frac{E}{B_1}$; the trace is one diameter from the entrance: $d = 2r = \frac{2 m v}{e B_2}$
:::

**Rešitev:**

1. The selector lets through only ions with $v = \frac{E}{B_1} = \frac{2.0 \cdot 10^4}{0.20}\,\mathrm{m/s} = 1.0 \cdot 10^5\,\mathrm{m/s}$. The speed is the same for both ions.
2. Gold: $d_\mathrm{Au} = \frac{2 \cdot 197 \cdot 1.661 \cdot 10^{-27} \cdot 1.0 \cdot 10^5}{1.602 \cdot 10^{-19} \cdot 0.50}\,\mathrm{m} \approx 0.817\,\mathrm{m}$.
3. Because $d$ is proportional to the mass, the difference is $\Delta d = \frac{2\,\Delta m\, v}{e B_2}$ with $\Delta m = 13\,\mathrm{u}$.
4. $\Delta d = \frac{2 \cdot 13 \cdot 1.661 \cdot 10^{-27} \cdot 1.0 \cdot 10^5}{1.602 \cdot 10^{-19} \cdot 0.50}\,\mathrm{m} \approx 0.054\,\mathrm{m}$.
5. Answer: the traces are approximately $5.4\,\mathrm{cm}$ apart (gold at $81.7\,\mathrm{cm}$, tungsten at $76.3\,\mathrm{cm}$). The second trace reveals the fake.

### Example 4: now you – a particle from the Sun

A proton with a speed of $1.0 \cdot 10^6\,\mathrm{m/s}$ enters a field with flux density $0.10\,\mathrm{T}$ at an angle of $30^\circ$ to the field lines. What are the radius and the pitch of its helix?

**Podatki:** $v = 1.0 \cdot 10^6\,\mathrm{m/s}$, $B = 0.10\,\mathrm{T}$, $\alpha = 30^\circ$, $e = 1.602 \cdot 10^{-19}\,\mathrm{As}$, $m_p = 1.673 \cdot 10^{-27}\,\mathrm{kg}$
**Iščemo:** the radius $r$ and the pitch $h$

:::formula
$r = \frac{m_p v_\perp}{e B}$, $t_0 = \frac{2\pi m_p}{e B}$, $h = v_\parallel t_0$
:::

**Rešitev:**

1. We resolve the velocity: $v_\perp = v \sin 30^\circ = 5.0 \cdot 10^5\,\mathrm{m/s}$ and $v_\parallel = v \cos 30^\circ \approx 8.66 \cdot 10^5\,\mathrm{m/s}$.
2. Only $v_\perp$ causes the circular motion: $r = \frac{1.673 \cdot 10^{-27} \cdot 5.0 \cdot 10^{5}}{1.602 \cdot 10^{-19} \cdot 0.10}\,\mathrm{m} \approx 0.052\,\mathrm{m}$.
3. Calculate the orbital period $t_0$ and the pitch $h$ yourself, then check:

:::premisli
What are $t_0$ and $h$?
---
$t_0 = \frac{2\pi \cdot 1.673 \cdot 10^{-27}}{1.602 \cdot 10^{-19} \cdot 0.10}\,\mathrm{s} \approx 6.56 \cdot 10^{-7}\,\mathrm{s}$, then $h = v_\parallel t_0 = 8.66 \cdot 10^5 \cdot 6.56 \cdot 10^{-7}\,\mathrm{m} \approx 0.57\,\mathrm{m}$. The helix has a radius of $5.2\,\mathrm{cm}$ and a pitch of $57\,\mathrm{cm}$.
:::

## Pogoste napake

- **“The force points along the field lines.”** That is true for an electric field, not a magnetic one. The magnetic force is perpendicular to $\vec B$ and to $\vec v$. If you draw the force along the field lines, you get the wrong direction of deflection.
- **“A magnetic field speeds a particle up.”** Because the force is perpendicular to the velocity, it does no work. The direction of the velocity changes, its size does not. In a problem you always get the speed from the voltage, or it is given.
- **Forgetting the sign of the charge.** The right hand gives the direction of the force on a positive charge. An electron bends to the other side. So you can deduce the sign of the charge from the direction of bending.
- **“A faster particle completes a revolution faster.”** A higher speed means a larger circle, but the orbital period $t_0 = \frac{2\pi m}{|q|B}$ stays the same.
- **The whole velocity instead of a component.** For entry at an angle, put $v_\perp = v\sin\alpha$ into the radius, where $\alpha$ is the angle to the field lines. The cosine gives the component along the field, which contributes nothing to the circular motion.

## Povzetek

- The Lorentz force $\vec F = q\,\vec v \times \vec B$, size $F = |q|vB\sin\alpha$; it is perpendicular to $\vec v$ and $\vec B$. Direction with the right hand, opposite for a negative charge.
- The magnetic force does no work: the size of the velocity does not change.
- For $\vec v \perp \vec B$ the charge moves in a circle: $r = \frac{mv}{|q|B}$, $t_0 = \frac{2\pi m}{|q|B}$ (independent of the speed).
- At an angle: a helix, $r = \frac{m v\sin\alpha}{|q|B}$, pitch $h = v\cos\alpha \cdot t_0$.
- Velocity selector: $v = \frac{E}{B}$; a mass spectrometer separates ions by $r \propto m$.
- Force on a conductor $F = IlB\sin\alpha$; field of a straight conductor $B = \frac{\mu_0 I}{2\pi r}$.

## Drugače: Kot zgodba

Two ions, one of gold and one of tungsten, leave the same atomised grain of a forged bar. A voltage drives them forward together with a crowd of other ions, each with a slightly different speed. At the entrance to the spectrometer a velocity selector is waiting for them. The electric field pulls the ions to one side, the magnetic field to the other. Only an ion for which the two pulls are equal gets through the slit, that is, an ion with the speed $v = \frac{E}{B_1}$. Our two ions have exactly this speed and get through. Faster and slower ions end up on the barrier.

Beyond the slit there is only a magnetic field. Neither ion speeds up or slows down, but both begin to bend. The force is the same for both, $evB_2$, because they have the same charge and the same speed. Gold is heavier, so it resists the change of direction more and describes a wider semicircle. Tungsten bends more sharply. After half a circle both hit the detector, but $5.4\,\mathrm{cm}$ apart. The laboratory technician sees two traces instead of one and knows that the bar is not made of pure gold.

## Drugače: Korak za korakom s številkami

A proton with a speed of $v = 2.0 \cdot 10^6\,\mathrm{m/s}$ enters a field $B = 0.50\,\mathrm{T}$ at right angles.

1. Force: $F = e v B = 1.602 \cdot 10^{-19} \cdot 2.0 \cdot 10^{6} \cdot 0.50\,\mathrm{N} = 1.602 \cdot 10^{-13}\,\mathrm{N}$.
2. Radius: $r = \frac{m_p v}{eB} = \frac{1.673 \cdot 10^{-27} \cdot 2.0 \cdot 10^{6}}{1.602 \cdot 10^{-19} \cdot 0.50}\,\mathrm{m} \approx 0.0418\,\mathrm{m}$, so $4.2\,\mathrm{cm}$.
3. Orbital period: $t_0 = \frac{2\pi r}{v} = \frac{2\pi \cdot 0.0418}{2.0 \cdot 10^{6}}\,\mathrm{s} \approx 1.31 \cdot 10^{-7}\,\mathrm{s}$.
4. We double the speed to $4.0 \cdot 10^6\,\mathrm{m/s}$: the force doubles, and the radius doubles to $8.4\,\mathrm{cm}$.
5. Orbital period: the circumference is twice as long and the speed twice as high, so it stays $1.31 \cdot 10^{-7}\,\mathrm{s}$.

## Preveri se

? A charge is moving in a uniform magnetic field. Which statement about the magnetic force on it is not true?
- The force is perpendicular to the velocity of the charge.
~ This is true: the Lorentz force is a cross product, so it is perpendicular to $\vec v$.
- The force is perpendicular to the field lines.
~ This is true: the magnetic force never points along the field lines; that is the difference from the electric force.
+ The force increases the kinetic energy of the charge.
- The orbital period does not depend on the speed.
~ This is true: $t_0 = \frac{2\pi m}{|q|B}$ does not contain $v$. A faster particle describes a larger circle in the same time.
> The magnetic force is always perpendicular to the velocity, so it does no work and the kinetic energy stays the same.

? A particle enters from the left into a magnetic field pointing into the screen. Read off from the drawing which way its path bends. What follows from this?
:::risba skica
opis: A particle enters from the left into a region where the magnetic field points into the screen (× symbols). On entry it is moving to the right, then its path bends downwards.
območje: 0; 0 .. 8; 5
enota: 38
napis: 3; 0,5 | × | sredina
napis: 5; 0,5 | × | sredina
napis: 7; 0,5 | × | sredina
napis: 3; 2,5 | × | sredina
napis: 5; 2,5 | × | sredina
napis: 7; 2,5 | × | sredina
napis: 3; 4,5 | × | sredina
napis: 5; 4,5 | × | sredina
napis: 7; 4,5 | × | sredina
črta: 2; 0 -> 2; 5 | siva črtkano
črta: 0; 4 -> 2; 4 -> 2,65; 3,91 -> 3,25; 3,67 -> 3,77; 3,27 -> 4,17; 2,75 -> 4,41; 2,15 -> 4,5; 1,5 | modra debelo
puščica: 0,3; 4,6 -> 1,5; 4,6 | v | nad
:::
- The particle is positive.
~ For a positive charge the right hand (fingers to the right, curled into the screen) gives a force upwards. The path goes down, so the charge has the opposite sign.
+ The particle is negative.
- The particle is neutral.
~ A magnetic field does not act on a neutral particle, so it would fly straight on.
- We cannot tell from the drawing, because we do not know the speed.
~ The size of the velocity affects only the radius. The direction of bending is determined by the direction of the velocity and the sign of the charge.
> The force on a positive charge would point upwards. The path bends downwards, so the charge is negative, for example an electron.

? Put in order the steps by which a mass spectrometer determines the mass of an ion.
1. You accelerate the ions with an electric voltage.
2. The velocity selector lets through only ions with the speed $v = \frac{E}{B_1}$.
3. In the field $B_2$ the ions describe a semicircle and hit the detector.
4. You measure the distance $d$ from the entrance to the trace.
5. You calculate the mass $m = \frac{e B_2 d}{2 v}$.
> Without the selector the ions would have different speeds and the distance $d$ would not depend only on the mass. The mass follows from $d = 2r = \frac{2mv}{eB_2}$.

? The balance in a spice shop has $3.0\,\mathrm{m}$ of wire in the gap of a magnet, perpendicular to a field of $0.40\,\mathrm{T}$. When saffron is tipped onto the pan, the current increases by $50\,\mathrm{mA}$. How many grams of saffron are on the balance? ($g = 9.81\,\mathrm{m/s^2}$)
= 6.1 g | 0.1
~ 6116 | You did not convert milliamperes to amperes: $50\,\mathrm{mA} = 0.050\,\mathrm{A}$.
~ 0.06 | This is the force in newtons. You get the mass from $m = \frac{F}{g}$ and convert it to grams.
~ 60 | You wrote the force $0.060\,\mathrm{N}$ as $0.060\,\mathrm{kg}$. You still have to divide by $g$.
> $F = \Delta I\, l B = 0.050 \cdot 3.0 \cdot 0.40\,\mathrm{N} = 0.060\,\mathrm{N}$, $m = \frac{F}{g} \approx 6.1 \cdot 10^{-3}\,\mathrm{kg} = 6.1\,\mathrm{g}$.

? An electron with a speed of $4.0 \cdot 10^6\,\mathrm{m/s}$ enters a field of $1.0\,\mathrm{mT}$ at an angle of $30^\circ$ to the field lines. A student calculates the radius of the helix. Which step is wrong?

**Step 1:** The force is perpendicular to the velocity, so the size of the velocity does not change.
**Step 2:** The circular motion is caused by the component $v_\perp = v\cos 30^\circ$.
**Step 3:** The radius is $r = \frac{m_e v_\perp}{e B}$.
- Step 1
~ Step 1 is correct: the magnetic force does no work, so the size of the velocity is constant.
+ Step 2
- Step 3
~ Step 3 is correct: the magnetic force $e v_\perp B$ is the force towards the centre, and this radius follows from it.
> The angle is measured from the field lines, so the perpendicular component is $v_\perp = v\sin 30^\circ = 2.0 \cdot 10^6\,\mathrm{m/s}$. With the cosine the student would get the component along the field. The correct radius is $1.1\,\mathrm{cm}$.

<<RACUN
vrednost: 0.025*4.0*0.50 | 0.05
vrednost: 0.050/9.81*1000 | 5.10
vrednost: 5.10*60 | 306
vrednost: sqrt(2*1.602e-19*2000/9.109e-31) | 2.65e7
vrednost: 9.109e-31*2.65e7/(1.602e-19*0.0020) | 0.075
vrednost: 2.0e4/0.20 | 1.0e5
vrednost: 2*197*1.661e-27*1.0e5/(1.602e-19*0.50) | 0.817
vrednost: 2*13*1.661e-27*1.0e5/(1.602e-19*0.50) | 0.054
vrednost: 0.817-0.054 | 0.763
vrednost: 1.0e6*cos(30°) | 8.66e5
vrednost: 1.673e-27*5.0e5/(1.602e-19*0.10) | 0.052
vrednost: 2*pi*1.673e-27/(1.602e-19*0.10) | 6.56e-7
vrednost: 8.66e5*6.56e-7 | 0.57
vrednost: 1.602e-19*2.0e6*0.50 | 1.602e-13
vrednost: 1.673e-27*2.0e6/(1.602e-19*0.50) | 0.0418
vrednost: 2*pi*0.0418/2.0e6 | 1.31e-7
vrednost: 0.050*3.0*0.40/9.81*1000 | 6.1
vrednost: 9.109e-31*2.0e6/(1.602e-19*1.0e-3) | 0.011
>>

:::simboli
\vec F | Lorentz force (vector) | \vec F = q\,\vec v \times \vec B | N
F | size of the magnetic force | F = \lvert q \rvert v B \sin\alpha | N
q | electric charge of the particle | | As
\vec v, v | velocity of the particle | | m/s
\vec B, B | magnetic flux density | | T
\alpha | angle between the velocity (or the wire) and the field lines | | °
r | radius of the circular motion | r = \frac{m v}{\lvert q \rvert B} | m | for a conductor: distance from the wire
m | mass of the particle | | kg
t_0 | orbital period | t_0 = \frac{2\pi m}{\lvert q \rvert B} | s | independent of the speed
v_\perp | component of the velocity perpendicular to the field lines | v_\perp = v\sin\alpha | m/s
v_\parallel | component of the velocity along the field lines | v_\parallel = v\cos\alpha | m/s
h | pitch of the helix | h = v_\parallel t_0 | m
I | electric current | | A
\Delta I | increase in the current of the balance | | A
l | length of wire in the field | | m
\mu_0 | permeability of free space | | T\,m/A | $4\pi \cdot 10^{-7}$
g | gravitational acceleration | | m/s^2
U | accelerating voltage | | V
e | elementary charge | | As
m_e | mass of the electron | | kg
m_p | mass of the proton | | kg
E | electric field strength | | V/m
B_1 | flux density in the velocity selector | | T
B_2 | flux density in the spectrometer | | T
d | distance from the entrance to the trace | d = 2r | m
\Delta d | distance between the traces | \Delta d = \frac{2\,\Delta m\, v}{e B_2} | m
\Delta m | difference in the masses of the ions | | kg
:::
