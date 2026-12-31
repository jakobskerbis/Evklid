---
izvirnik: 9a8243784e60
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The nearest star after the Sun, Proxima Centauri, is $4.24$ light years away from us. Light needs more than four years to reach it. And yet a passenger on a spaceship with a speed of $0.98\,c$ would read only a little over ten months on her own clock on arrival.

At first sight this is impossible. If you travel $4.24$ light years in $0.86$ years, you have gone almost five times faster than light. But nothing goes faster than light. So somewhere there is a mistake hidden in our everyday thinking about time and distance.

The mistake is in the assumption that all observers have the same time and the same map. In 1905 Einstein started from two principles: the laws of physics are the same in all inertial frames (these are frames of reference in which a body with no external forces is at rest or moves uniformly in a straight line), and the speed of light in a vacuum is the same for all observers, $c \approx 3.00 \cdot 10^8\,\mathrm{m/s}$. From them follow the Lorentz transformations, relativistic energy and momentum. Without them accelerators do not work, satellite navigation would not be accurate, and the next topics on photons and atoms would also remain incomprehensible.

## Razlaga

**1. The calculation from the Earth.** We first solve the journey to Proxima from the Earth's point of view. We measure distances in light years and time in years, so $c = 1$ light year per year. A spaceship with $v = 0.98\,c$ needs

$$t = \frac{4.24}{0.98} \approx 4.33$$

years. So the clocks on Earth show $4.33$ years.

**2. A light clock on the spaceship.** What does the clock on the spaceship show? Let us imagine the simplest clock: a flash of light travels between two mirrors a distance $d$ apart, perpendicular to the direction of motion. For the passenger the flash goes straight up and down. One “tick” lasts $\Delta\tau = 2d/c$.

Seen from the Earth, however, the mirrors move while the flash is on its way. The flash traces a zigzag, a slanting line that is longer than $2d$. Since the speed of light is $c$ for the observer on Earth too, the tick lasts longer for this observer. In the right-angled triangle with shorter sides $d$ and $v\Delta t/2$ and hypotenuse $c\Delta t/2$, Pythagoras' theorem holds. When we insert $d = c\Delta\tau/2$ and express $\Delta t$, we obtain

$$\Delta t = \gamma\,\Delta\tau$$

$$\gamma = \frac{1}{\sqrt{1 - v^2/c^2}}$$

The beginning and the end of a tick are two events that happen in the same place for the passenger. The time between them, shown by a clock present at both, is the **proper time** $\Delta\tau$. Every other observer measures a longer time. This is called **time dilation**. At everyday speeds the factor $\gamma$ is almost exactly $1$:

| $v/c$ | $\gamma$ | $1/\gamma$ |
|---|---|---|
| $0.1$ | $1.005$ | $0.995$ |
| $0.6$ | $1.25$ | $0.80$ |
| $0.8$ | $1.667$ | $0.60$ |
| $0.98$ | $5.03$ | $0.199$ |

At $0.98\,c$ we have $\gamma \approx 5.03$, so the passenger measures $\tau \approx 4.33 / 5.03 \approx 0.861$ years. These are the ten months.

:::premisli
The passenger on the spaceship considers herself to be at rest. The Earth and Proxima rush past her. How does she explain that the journey took only $0.86$ years without anything going faster than light?
---
For her the distance between the Earth and Proxima is not $4.24$ light years, but is contracted by the factor $\gamma$: about $0.84$ light years. This shorter distance passes in $0.86$ years at $0.98\,c$.
:::

**3. Length contraction.** The distance measured in the frame in which the beginning and the end are at rest is the **proper length** $L_0$. In a frame that moves along this distance it is shorter:

$$L = \frac{L_0}{\gamma}$$

For the passenger $L = 4.24 / 5.03 \approx 0.843$ light years. At $0.98\,c$ this does indeed pass in $0.843 / 0.98 \approx 0.86$ years. Both observers agree on what the passenger's clock shows on arrival. But they do not agree on the distance and on the time of the journey. Transverse dimensions do not contract.

**4. In general: the Lorentz transformations.** We now turn one example into a rule. An **event** is something that happens at a certain place at a certain time: we write it as a point on a map with a time stamp, $(x, t)$. The frame $S$ is the Earth, the frame $S'$ is the spaceship, which moves with velocity $v$ in the $+x$ direction. At $t = t' = 0$ the origins are at the same place. The coordinates of the same event in the two frames are related by the **Lorentz transformations**:

$$x' = \gamma\,(x - v t)$$

$$t' = \gamma\left(t - \frac{v x}{c^2}\right)$$

The transverse coordinates stay the same, $y' = y$ and $z' = z$. You obtain the inverse equations by replacing $v \to -v$.

Let us check this on our example. The event “the spaceship arrives” has coordinates $x = 4.24$ and $t = 4.3265$ in $S$. Then $x' = 5.025 \cdot (4.24 - 0.98 \cdot 4.3265) \approx 0$, as it must be, since the passenger sits at the origin of her own frame. And $t' = 5.025 \cdot (4.3265 - 0.98 \cdot 4.24) \approx 0.861$ years, the same value as above.

At low speeds $\gamma \approx 1$ and the term $vx/c^2$ is negligible. What remains is $x' = x - vt$ and $t' = t$, which is the Galilean transformation from classical mechanics.

**5. Simultaneity is relative.** The term $vx/c^2$ has an important consequence. Two events at different places that are simultaneous in $S$ ($\Delta t = 0$) are not simultaneous in $S'$: $\Delta t' = -\gamma\,v\,\Delta x / c^2$. The clocks on Earth and the clocks on Proxima are synchronised for the Earth, but not for the passenger.

**6. Momentum and energy.** In collisions of fast particles the classical momentum $mv$ is not conserved in all frames at once. What is conserved is the **relativistic momentum**

$$p = \gamma\,m\,v$$

and the **total energy**

$$E = \gamma\,m\,c^2$$

Here $m$ is the mass of the particle, the same in all frames. A particle at rest has the **rest energy** $E_0 = m c^2$. The **kinetic energy** is the excess over it:

$$E_k = (\gamma - 1)\,m\,c^2$$

For $v \ll c$ this expression becomes the familiar $\tfrac{1}{2} m v^2$. Energy, momentum and mass are related by an equation that does not contain the velocity:

$$E^2 = (p c)^2 + (m c^2)^2$$

For a particle without mass, for example a photon, it follows that $E = p c$. In particle physics we measure energy in $\mathrm{MeV}$ and momentum in $\mathrm{MeV}/c$; an electron has $m c^2 = 0.511\,\mathrm{MeV}$, a proton $938.3\,\mathrm{MeV}$.

:::premisli
Why can we never accelerate a particle with mass to the speed of light, even if we accelerate it for as long as we like?
---
As $v$ tends to $c$, $1 - v^2/c^2$ tends to zero and $\gamma$ grows without bound. The kinetic energy $(\gamma - 1)\,mc^2$ would have to become infinite, so each additional joule increases the speed only a little more.
:::

## Rešeni primeri

### Example 1: a fast electron

An electron moves with speed $0.8\,c$. Calculate its total energy, kinetic energy and momentum. Check using the relation between $E$ and $p$.

**Podatki:** $v = 0.8\,c$, $m c^2 = 0.511\,\mathrm{MeV}$
**Iščemo:** $E$, $E_k$ and $p$

:::formula
$\gamma = \dfrac{1}{\sqrt{1 - v^2/c^2}}$, $\quad E = \gamma m c^2$, $\quad E_k = (\gamma - 1) m c^2$, $\quad p c = \gamma m c^2 \cdot \dfrac{v}{c}$
:::

**Rešitev:**

1. $\gamma = 1 / \sqrt{1 - 0.64} = 1 / 0.6 \approx 1.667$.
2. Total energy: $E = 1.667 \cdot 0.511 \approx 0.852\,\mathrm{MeV}$.
3. Kinetic energy is the difference from the rest energy: $E_k = 0.852 - 0.511 = 0.341\,\mathrm{MeV}$.
4. Momentum: $p c = 0.8517 \cdot 0.8 \approx 0.681\,\mathrm{MeV}$, so $p \approx 0.681\,\mathrm{MeV}/c$.
5. Check: $\sqrt{0.681^2 + 0.511^2} \approx 0.851$, which agrees with $E$ to within rounding.
6. Answer: $E \approx 0.852\,\mathrm{MeV}$, $E_k \approx 0.341\,\mathrm{MeV}$, $p \approx 0.681\,\mathrm{MeV}/c$. The classical expression $\tfrac12 m v^2$ would give only $0.16\,\mathrm{MeV}$.

### Example 2: two lighthouses on a star map

On the star map of the Earth's frame there are two lighthouses: A on the Earth ($x = 0$) and B on a station $3$ light years away ($x = 3$). A flashes at $t = 0$, B at $t = 1$ year. At $t = 0$ a spaceship flies past the Earth towards the station with speed $0.6\,c$. When and where does B flash in the spaceship's frame?

**Podatki:** $x_A = 0$, $t_A = 0$, $x_B = 3$ light years, $t_B = 1$ year, $v = 0.6\,c$
**Iščemo:** $x'_B$ and $t'_B$

:::formula
$x' = \gamma\,(x - v t)$, $\quad t' = \gamma\left(t - \dfrac{v x}{c^2}\right)$
:::

**Rešitev:**

1. For $v = 0.6\,c$ we have $\gamma = 1 / \sqrt{1 - 0.36} = 1.25$.
2. In units in which $c = 1$: $x'_B = 1.25 \cdot (3 - 0.6 \cdot 1) = 3$ light years.
3. $t'_B = 1.25 \cdot (1 - 0.6 \cdot 3) = -1$ year.
4. In the spaceship's frame event A has $x'_A = 0$ and $t'_A = 0$, because the origins coincide.
5. For the spaceship, B flashes one year *before* A. The order has been reversed, because the distance $3$ light years is greater than the distance that light covers in $1$ year. A therefore cannot cause B, and no observer sees causality violated.
6. Answer: in the spaceship's frame B flashes at $t'_B = -1$ year at the position $x'_B = 3$ light years, that is, before A.

### Example 3: how fast to reach Proxima in one year?

A passenger wants to reach Proxima ($4.24$ light years) so that exactly $1$ year passes on her clock. At what constant speed must she fly? How much kinetic energy does each kilogram of the spaceship need?

**Podatki:** $L_0 = 4.24$ light years, $\tau = 1$ year, $c = 3.00 \cdot 10^8\,\mathrm{m/s}$, $m = 1\,\mathrm{kg}$
**Iščemo:** the speed $v$ and the kinetic energy $E_k$ per kilogram

:::formula
$\tau = \dfrac{L_0}{\gamma v}$, $\quad \gamma^2 = 1 + \left(\dfrac{\gamma v}{c}\right)^2$, $\quad E_k = (\gamma - 1)\,m c^2$
:::

**Rešitev:**

1. For the passenger the distance is contracted to $L_0/\gamma$, so $\tau = L_0 / (\gamma v)$. From this $\gamma v / c = 4.24$.
2. From the definition of $\gamma$ we have $\gamma^2 (1 - v^2/c^2) = 1$, so $\gamma^2 = 1 + (\gamma v/c)^2$. We obtain $\gamma = \sqrt{1 + 4.24^2} \approx 4.356$.
3. Speed: $v/c = 4.24 / 4.356 \approx 0.9733$. The spaceship must fly at $97.3\,\%$ of the speed of light.
4. For the energy use $\gamma - 1 \approx 3.356$ and $c^2 = 9.00 \cdot 10^{16}\,\mathrm{m^2/s^2}$. Calculate it yourself, then check:

:::premisli
What is $E_k = (\gamma - 1)\,m c^2$ for $m = 1\,\mathrm{kg}$?
---
$E_k \approx 3.356 \cdot 9.00 \cdot 10^{16}\,\mathrm{J} \approx 3.02 \cdot 10^{17}\,\mathrm{J}$ per kilogram. This is about as much electricity as the whole world uses in one day, and that is for a single kilogram.
:::

## Pogoste napake

- **The wrong clock is taken as the proper one.** If you get the passenger's travel time as $\gamma t$, you have swapped the roles. Proper time is measured by a clock at which both events happen in the same place, and it is always the *shortest*: $\tau = t/\gamma$.
- **Contraction in all directions or of the wrong length.** Only the dimension along the motion contracts, and only in a frame in which the object is moving. The proper length $L_0$ is always the longest.
- **Thinking that simultaneity is the same for everyone.** If you leave out the term $vx/c^2$ in $t' = \gamma(t - vx/c^2)$, you get $t' = \gamma t$ and never notice a reversed order as in Example 2.
- **Classical kinetic energy at high speed.** For $v$ close to $c$, $\tfrac12 mv^2$ and $\tfrac12 \gamma m v^2$ are wrong. The correct expression is $E_k = (\gamma - 1)mc^2$; likewise, $p = \gamma mv$ instead of $mv$.

## Povzetek

- The two principles: the laws of physics are the same in all inertial frames, and the speed of light is the same for everyone.
- $\gamma = 1/\sqrt{1 - v^2/c^2}$; time dilation $\Delta t = \gamma\,\Delta\tau$, length contraction $L = L_0/\gamma$.
- Lorentz transformations: $x' = \gamma(x - vt)$, $t' = \gamma(t - vx/c^2)$; for $v \ll c$ they become the Galilean transformation.
- Simultaneity is relative; for events that cannot be causally connected, the order can be reversed.
- $p = \gamma m v$, $E = \gamma m c^2$, $E_0 = mc^2$, $E_k = (\gamma - 1)mc^2$, $E^2 = (pc)^2 + (mc^2)^2$; for a photon $E = pc$.

## Za izpit

You must be able to state:
- both of Einstein's principles and the definitions of an inertial frame, an event, proper time and proper length;
- the Lorentz transformations for a frame $S'$ that moves with velocity $v$ in the $+x$ direction, the inverse transformations and the limit $v \ll c$;
- the derivation of time dilation with a light clock, and the derivation of $\gamma$ from the requirement that the speed of light is $c$ in both frames;
- the derivation of length contraction and of the relativity of simultaneity from the Lorentz transformations, stating which events are simultaneous in which frame;
- the expressions for $p$, $E$, $E_0$ and $E_k$, the relation $E^2 = (pc)^2 + (mc^2)^2$, its limit for a particle without mass and the classical limit $E_k \approx \tfrac12 mv^2$;
- the invariants $c^2\Delta t^2 - \Delta x^2$ and $E^2 - (pc)^2$, and the transformation of the pair $(E/c,\,p)$.

### Task 1

A charged pion at rest ($m_\pi c^2 = 139.57\,\mathrm{MeV}$) decays into a muon ($m_\mu c^2 = 105.66\,\mathrm{MeV}$) and a neutrino, whose mass we neglect. The mean proper lifetime of the muon is $\tau_\mu = 2.197\,\mathrm{\mu s}$, $c = 3.00 \cdot 10^8\,\mathrm{m/s}$. (a) Calculate the momentum, the total and kinetic energy and the speed of the muon. (b) What distance does such a muon travel on average before it decays? (c) Now let the pion move with speed $0.9\,c$ relative to the laboratory before it decays. What energy does the muon have in the laboratory if it flies off forwards in the pion's frame, and what energy if it flies off backwards? What is the mean distance travelled by the muon that flies off forwards?

**Rešitev:**

1. In the pion's frame the total momentum is zero, so the muon and the neutrino have momenta of equal magnitude $p$ and opposite direction. The massless neutrino has energy $E_\nu = pc$.
2. Conservation of energy: $m_\pi c^2 = E_\mu + pc$, so $E_\mu = m_\pi c^2 - pc$. We insert this into $E_\mu^2 = (pc)^2 + (m_\mu c^2)^2$. The term $(pc)^2$ cancels and $pc = \dfrac{(m_\pi c^2)^2 - (m_\mu c^2)^2}{2\,m_\pi c^2}$ remains.
3. $pc = \dfrac{139.57^2 - 105.66^2}{2 \cdot 139.57} \approx 29.79\,\mathrm{MeV}$, so $p \approx 29.79\,\mathrm{MeV}/c$.
4. $E_\mu = 139.57 - 29.79 = 109.78\,\mathrm{MeV}$ and $E_k = 109.78 - 105.66 = 4.12\,\mathrm{MeV}$.
5. From $p = \gamma m v$ and $E = \gamma m c^2$ it follows that $v/c = pc/E$. For the muon $v/c = 29.79 / 109.78 \approx 0.271$ and $\gamma = 109.78 / 105.66 \approx 1.039$.
6. In the laboratory the muon lives for $\gamma\tau_\mu$, and in this time it travels $s = \gamma v \tau_\mu = \dfrac{pc}{m_\mu c^2}\,c\,\tau_\mu$. Since $c\,\tau_\mu = 3.00 \cdot 10^8 \cdot 2.197 \cdot 10^{-6} \approx 659.1\,\mathrm{m}$, we have $s = \dfrac{29.79}{105.66} \cdot 659.1 \approx 185.8\,\mathrm{m}$.
7. For (c) the pion's frame is $S'$, which moves with $v = 0.9\,c$, $\gamma = 1/\sqrt{1 - 0.81} \approx 2.294$. From the inverse transformation of the pair $(E/c,\,p)$ we obtain $E = \gamma\,(E' + v p')$, where $v p' = 0.9 \cdot 29.79 \approx 26.81\,\mathrm{MeV}$.
8. Muon forwards ($p' = +p$): $E \approx 2.294 \cdot (109.78 + 26.81) \approx 313.3\,\mathrm{MeV}$. Muon backwards ($p' = -p$): $E \approx 2.294 \cdot (109.78 - 26.81) \approx 190.3\,\mathrm{MeV}$.
9. Momentum of the muon that flies off forwards: $pc = \gamma\,(p'c + \tfrac{v}{c} E') \approx 2.294 \cdot (29.79 + 0.9 \cdot 109.78) \approx 295.0\,\mathrm{MeV}$. Check: $\sqrt{313.3^2 - 295.0^2} \approx 105.5\,\mathrm{MeV}$, which agrees with $m_\mu c^2$ to within rounding.
10. Mean distance: $s = \dfrac{295.0}{105.66} \cdot 659.1 \approx 1840\,\mathrm{m}$.
11. Answer: (a) $p \approx 29.79\,\mathrm{MeV}/c$, $E_\mu \approx 109.78\,\mathrm{MeV}$, $E_k \approx 4.12\,\mathrm{MeV}$, $v \approx 0.271\,c$; (b) $s \approx 186\,\mathrm{m}$; (c) the energy of the muon is between $190\,\mathrm{MeV}$ (backwards) and $313\,\mathrm{MeV}$ (forwards); the forward muon travels about $1.84\,\mathrm{km}$ on average.

### Task 2

A spaceship of proper length $L_0 = 600\,\mathrm{m}$ flies past a station with speed $0.8\,c$ in the $+x$ direction. When the tail of the spaceship is at the origin of the station ($x = x' = 0$, $t = t' = 0$), a flash of light leaves the tail towards the nose, is reflected at the nose and returns to the tail. Take $c = 3.00 \cdot 10^8\,\mathrm{m/s}$. (a) Write down the coordinates of the events “reflection at the nose” and “return to the tail” in the spaceship's frame. (b) Use the Lorentz transformations to calculate the coordinates of both events in the station's frame. (c) Check the result by a direct calculation in the station's frame. (d) Justify for which time interval $\Delta t = \gamma\,\Delta t'$ holds and for which it does not.

**Rešitev:**

1. In the spaceship's frame $S'$ the spaceship is at rest, the tail is at $x' = 0$, the nose at $x' = 600\,\mathrm{m}$. The flash needs $t'_1 = \dfrac{600}{3.00 \cdot 10^8}\,\mathrm{s} = 2.00\,\mathrm{\mu s}$ to reach the nose, and just as long to return. Reflection: $(x'_1, t'_1) = (600\,\mathrm{m},\ 2.00\,\mathrm{\mu s})$. Return: $(x'_2, t'_2) = (0,\ 4.00\,\mathrm{\mu s})$.
2. For $v = 0.8\,c$ we have $\gamma = 1/\sqrt{1 - 0.64} = 1/0.6 \approx 1.667$. The inverse transformations are $x = \gamma\,(x' + v t')$ and $t = \gamma\,(t' + v x'/c^2)$.
3. Reflection: $v t'_1 = 0.8 \cdot 600 = 480\,\mathrm{m}$, so $x_1 = \dfrac{600 + 480}{0.6} = 1800\,\mathrm{m}$. The term $v x'_1/c^2 = 0.8 \cdot 2.00 = 1.60\,\mathrm{\mu s}$, so $t_1 = \dfrac{2.00 + 1.60}{0.6} = 6.00\,\mathrm{\mu s}$.
4. Return: $v t'_2 = 0.8 \cdot 1200 = 960\,\mathrm{m}$, so $x_2 = \dfrac{0 + 960}{0.6} = 1600\,\mathrm{m}$ and $t_2 = \dfrac{4.00 + 0}{0.6} \approx 6.67\,\mathrm{\mu s}$.
5. Directly in the station's frame: the spaceship is contracted to $L = 600 \cdot 0.6 = 360\,\mathrm{m}$. The flash catches up with the nose at a relative speed $c - v = 0.2\,c$: $t_1 = \dfrac{360}{0.2 \cdot 3.00 \cdot 10^8}\,\mathrm{s} = 6.00\,\mathrm{\mu s}$. On the way back the flash and the tail approach each other at $c + v = 1.8\,c$: $\dfrac{360}{1.8 \cdot 3.00 \cdot 10^8}\,\mathrm{s} \approx 0.67\,\mathrm{\mu s}$. In total $6.67\,\mathrm{\mu s}$, the same as in step 4.
6. We also check the positions: the reflection is at $x_1 = c\,t_1 = 3.00 \cdot 10^8 \cdot 6.00 \cdot 10^{-6} = 1800\,\mathrm{m}$, and at $t_2$ the tail is at $x_2 = v\,t_2 = 0.8 \cdot 3.00 \cdot 10^8 \cdot 6.67 \cdot 10^{-6} \approx 1600\,\mathrm{m}$. Both agree.
7. The departure and return of the flash happen at the same place in $S'$ (at the tail), so $4.00\,\mathrm{\mu s}$ is a proper time and $t_2 = \gamma\,t'_2 = 1.667 \cdot 4.00 \approx 6.67\,\mathrm{\mu s}$ holds. The departure and the reflection, however, are at different places in $S'$ ($\Delta x' = 600\,\mathrm{m}$). Here the term $v\,\Delta x'/c^2$ also contributes and we obtain $6.00\,\mathrm{\mu s}$ instead of $\gamma \cdot 2.00 \approx 3.33\,\mathrm{\mu s}$.
8. Answer: in the station's frame the reflection is at $x_1 = 1800\,\mathrm{m}$ at $t_1 = 6.00\,\mathrm{\mu s}$, the return at $x_2 = 1600\,\mathrm{m}$ at $t_2 \approx 6.67\,\mathrm{\mu s}$. The relation $\Delta t = \gamma\,\Delta t'$ holds only for two events that are at the same place in $S'$.

### Task 3

From the Lorentz transformations derive time dilation and length contraction. In each derivation state precisely which two events you are comparing and what condition holds for them, and justify why a clock “slows down” by the factor $\gamma$ while a rod “shortens” by the same factor, although you use the same equations in both cases.

**Rešitev:**

1. Since the transformations are linear, they also hold for the differences of the coordinates of two events: $\Delta x' = \gamma\,(\Delta x - v\,\Delta t)$, $\Delta t' = \gamma\,(\Delta t - v\,\Delta x/c^2)$, and conversely $\Delta x = \gamma\,(\Delta x' + v\,\Delta t')$ and $\Delta t = \gamma\,(\Delta t' + v\,\Delta x'/c^2)$.
2. Time dilation. The clock is at rest in $S'$. The events are two consecutive ticks of this clock. Condition: they happen at the same place in $S'$, $\Delta x' = 0$, and $\Delta t' = \Delta\tau$ is the proper time.
3. From the inverse equation for time it follows that $\Delta t = \gamma\,(\Delta\tau + 0) = \gamma\,\Delta\tau$. In $S$ the ticks happen at different places, $\Delta x = \gamma v\,\Delta\tau$, so $S$ measures them with two of its own synchronised clocks.
4. Length contraction. The rod is at rest in $S'$ along the $x'$ axis; its proper length is $L_0 = \Delta x'$. We determine the length of the moving rod in $S$ by reading the positions of both ends at the same time in $S$. So the events are “reading of the left end” and “reading of the right end”. Condition: $\Delta t = 0$, and $L = \Delta x$.
5. From $\Delta x' = \gamma\,(\Delta x - v\,\Delta t)$ it follows that $L_0 = \gamma\,L$, so $L = L_0/\gamma$. Since the rod is at rest in $S'$, it does not matter that the readings are not simultaneous in $S'$: $\Delta t' = -\gamma\,v\,L/c^2 \neq 0$.
6. Justification of the difference. The equations are the same, but the conditions are different. For the clock, the separation between the events is zero in the space of the frame in which the clock is at rest ($\Delta x' = 0$). For the rod, the separation is zero in the time of the frame in which the rod is moving ($\Delta t = 0$). That is why in the first case the quantity from the rest frame ($\Delta\tau$) is the smallest, and in the second ($L_0$) the largest.
7. Check with the invariant: for the ticks of the clock $c^2\Delta t^2 - \Delta x^2 = \gamma^2 (c^2 - v^2)\,\Delta\tau^2 = c^2\Delta\tau^2$, the same as in $S'$.
8. Conclusion: $\Delta t = \gamma\,\Delta\tau$ holds for events at the same place in the rest frame of the clock; $L = L_0/\gamma$ holds for simultaneous readings of the ends in the frame in which the rod is moving. In length contraction the relativity of simultaneity (the term $v x/c^2$) is crucial, whereas in time dilation this term drops out, because the events are at the same place ($\Delta x' = 0$).

## Drugače: Z analogijo

Take two maps of the same town. On the first the $y$ axis points north, the second is rotated by $30°$. The same street corner has different coordinates on the two maps, but the distance between two corners $\sqrt{\Delta x^2 + \Delta y^2}$ is the same on both. A rotation mixes $x$ and $y$ but preserves the distance.

A Lorentz transformation is a similar “rotation” between space and time. It mixes $x$ and $t$ but preserves the **interval** $c^2\Delta t^2 - \Delta x^2$. For the journey to Proxima in the Earth's frame $4.3265^2 - 4.24^2 \approx 0.741$, and the square root is $0.861$: exactly the proper time of the passenger, who has $\Delta x' = 0$ in her own frame.

The analogy has a limit: in the interval there is a minus, not a plus. That is why the “rotation” is hyperbolic. The time axis of the spaceship tilts towards the light line $x = ct$, but never goes beyond it.

## Drugače: Bolj natančno

**Derivation.** We require a linear relation $x' = \gamma(x - vt)$, since the origin of $S'$ ($x' = 0$) must correspond to $x = vt$. By the principle of relativity the inverse relation must have the same form: $x = \gamma(x' + vt')$. A flash of light from the common origin has speed $c$ in both frames: $x = ct$ and $x' = ct'$. We insert:

$$c\,t' = \gamma\,(c - v)\,t$$

$$c\,t = \gamma\,(c + v)\,t'$$

The product of the two equations gives $c^2 = \gamma^2 (c^2 - v^2)$, so $\gamma = 1/\sqrt{1 - v^2/c^2}$. When we eliminate $x'$ from the two linear relations, we obtain $t' = \gamma(t - vx/c^2)$.

**Four-vectors.** The pair $(ct, x)$ is a four-vector. The pair $(E/c,\,p)$ transforms in the same way:

$$E' = \gamma\,(E - v p)$$

$$p' = \gamma\left(p - \frac{v E}{c^2}\right)$$

The invariant is $E^2 - (pc)^2 = (mc^2)^2$, the analogue of the interval. That is why the mass of a particle is the same in all frames.

**The classical limit.** For $v \ll c$ we expand $\gamma \approx 1 + \tfrac12 v^2/c^2$. Then $E_k = (\gamma - 1)mc^2 \approx \tfrac12 mv^2$ and $p \approx mv$.

## Preveri se

? A passenger measures the time from departure from the Earth to arrival at Proxima with her own clock. Why is this the proper time?
- Because it is measured with a clock that is at rest relative to the Earth and Proxima.
~ The Earth's frame measures the departure with a clock on the Earth and the arrival with another clock on Proxima; only the passenger's clock shows the proper time.
+ Because the departure and the arrival happen at the same place relative to her clock.
- Because it is the longest time measured by any observer.
~ The other way round: proper time is the shortest; other observers measure a time $\gamma$ times longer.
> Proper time is measured by a clock at which both events happen; the passenger is present at both.

? Sort by the factor $\gamma$ from the largest to the smallest: an electron at $0.9\,c$, a proton at $0.5\,c$, a muon at $0.99\,c$.
- proton, muon, electron
~ $\gamma$ does not depend on mass, only on speed. Being heavier does not give the proton a larger $\gamma$.
+ muon, electron, proton
- electron, muon, proton
~ The lightest particle does not necessarily have the largest $\gamma$; speed decides, and the muon is the fastest.
> $\gamma$ depends only on $v$: $7.09$ (muon), $2.29$ (electron), $1.15$ (proton).

? What happens to the momentum of a particle if we increase its speed from $0.4\,c$ to $0.8\,c$?
- It doubles.
~ This would be true for the classical $p = mv$. Relativistically, $\gamma$ increases too.
- It increases by a factor of less than two, because the particle resists acceleration.
~ The resistance shows up as growth of $\gamma$, which increases $p$ even more, not less.
+ It increases by a factor of about three.
> $p = \gamma m v$: $\gamma$ grows from $1.09$ to $1.67$, $v$ doubles, giving a factor of $\approx 3.06$ in total.

? A proton ($m c^2 = 938.3\,\mathrm{MeV}$) moves with speed $0.6\,c$. What is its kinetic energy?
- $168.9\,\mathrm{MeV}$
~ This is the classical $\tfrac12 m v^2$, which at $0.6\,c$ is no longer a good approximation.
+ $234.6\,\mathrm{MeV}$
- $1172.9\,\mathrm{MeV}$
~ This is the total energy $\gamma m c^2$; you did not subtract the rest energy.
> $\gamma = 1.25$, $E_k = (\gamma - 1)\,mc^2 = 0.25 \cdot 938.3\,\mathrm{MeV} \approx 234.6\,\mathrm{MeV}$.

? A spaceship flies past the Earth at $0.8\,c$. In the Earth's frame an event has $x = 2$ light years and $t = 5$ years. At what time $t'$ does it happen in the spaceship's frame?
- $8.33$ years
~ This is $\gamma t$: you left out the term $v x / c^2$, as if simultaneity were absolute.
- $3.00$ years
~ This is $t/\gamma$, the formula for proper time, but the event is not at the position of the spaceship.
+ $5.67$ years
> $t' = \gamma\,(t - v x/c^2) = 1.667 \cdot (5 - 0.8 \cdot 2) \approx 5.67$ years.

:::simboli
x, x' | coordinate of the event in the frame of the Earth or the spaceship | x' = \gamma (x - v t) | m or sv. year |
t, t' | time of the event in the frame of the Earth or the spaceship | t' = \gamma \left(t - \frac{v x}{c^2}\right) | s or year |
v | speed of the spaceship or the particle | | m/s | often as a fraction of $c$
c | speed of light in a vacuum | | m/s | $3.00 \cdot 10^8\,\mathrm{m/s}$, the same for everyone
\gamma | Lorentz factor | \gamma = \frac{1}{\sqrt{1 - v^2/c^2}} | – | always at least 1
\Delta\tau | proper time (a clock at which both events happen) | | s | the shortest measured time
\tau | proper time of the passenger | \tau = \frac{t}{\gamma} | year |
\Delta t | dilated time in the other frame | \Delta t = \gamma \Delta\tau | s |
L_0 | proper length | | m or sv. year | the longest measured length
L | contracted length | L = \frac{L_0}{\gamma} | m or sv. year |
m | mass of the particle | | kg | the same in all frames
p, p' | relativistic momentum | p = \gamma m v | kg\,m/s or MeV/c |
E, E' | total energy | E = \gamma m c^2 | J or MeV |
E_0 | rest energy | E_0 = m c^2 | J or MeV |
E_k | kinetic energy | E_k = (\gamma - 1) m c^2 | J or MeV |
:::
