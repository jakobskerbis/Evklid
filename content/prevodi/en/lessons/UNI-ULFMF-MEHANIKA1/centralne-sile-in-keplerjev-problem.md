---
izvirnik: 0d5a6c4812dc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You are piloting a capsule $400\,\mathrm{km}$ above the Earth. On the same circular orbit, $10\,\mathrm{km}$ ahead of you, flies a station. You fire the engine for a moment and increase your speed by $5\,\mathrm{m/s}$, straight towards it. Predict where you will be after one orbit.

The calculation gives an unpleasant answer: about $83\,\mathrm{km}$ **further behind** than before. In 1965 the crew of the Gemini 4 spacecraft had a similar problem. They tried to approach a rocket stage with thrusts towards it, but did not succeed; some of the trouble was also caused by the stage itself, which was venting fuel.

Another scene, a chemistry laboratory. In a mass spectrometer with an orbital trap, an ion circles around a thin electrode that attracts it all the time. It does not fall onto it, although nothing supports it.

The capsule and the ion have a common structure: the force points towards the centre and angular momentum is conserved. For the ion this is true of the motion perpendicular to the electrode; the oscillation along it is treated separately. This is enough to reduce motion in space to the motion of a single point along a line.

## Razlaga

### Two bodies, one motion

Two bodies with masses $m_1$ and $m_2$ act on each other with a force along the line joining them that depends only on the distance. There are no external forces. The potential energy is $V(r)$, where $\mathbf r = \mathbf r_1 - \mathbf r_2$. We replace the six coordinates by the position of the centre of mass $\mathbf R$ and by $\mathbf r$:

$$\mathbf r_1 = \mathbf R + \frac{m_2}{M}\mathbf r$$

$$\mathbf r_2 = \mathbf R - \frac{m_1}{M}\mathbf r$$

The total mass is $M = m_1 + m_2$. In the kinetic energy the two mixed terms with $\dot{\mathbf R}\cdot\dot{\mathbf r}$ cancel, and the coefficient of $\dot{\mathbf r}^2$ that remains is $\frac{1}{2}\cdot\frac{m_1m_2^2 + m_2m_1^2}{M^2} = \frac{1}{2}\cdot\frac{m_1m_2}{M}$. Therefore

$$L = \tfrac{1}{2}M\dot{\mathbf R}^2 + \tfrac{1}{2}\mu\dot{\mathbf r}^2 - V(r)$$

**Definition.** $\mu = \dfrac{m_1m_2}{m_1 + m_2}$ is the **reduced mass**.

The coordinates of the centre of mass are cyclic, so the centre of mass moves uniformly in a straight line. What remains is one “body” of mass $\mu$ in the field $V(r)$ around a centre at rest. If one body is much heavier, $\mu$ is almost equal to the mass of the lighter one and the centre almost coincides with the heavier body.

### Motion in a plane and areas

**Definition.** A force is **central** if it points along the line joining the body to the centre. Here it is described by $V(r)$, so its radial component is $F_r = -\frac{\mathrm dV}{\mathrm dr}$.

**Theorem.** In motion under a central force the angular momentum $\boldsymbol\Gamma = \mu\,\mathbf r\times\dot{\mathbf r}$ is conserved, the motion takes place in a plane (or on a line), and the line joining the body to the centre sweeps out equal areas in equal times.

**Proof.** $\dot{\boldsymbol\Gamma} = \mu\,\dot{\mathbf r}\times\dot{\mathbf r} + \mathbf r\times\mathbf F = \mathbf 0$, because $\mathbf F$ is parallel to $\mathbf r$. For $\boldsymbol\Gamma \neq \mathbf 0$, $\mathbf r$ is always perpendicular to the constant vector $\boldsymbol\Gamma$ and therefore lies in a fixed plane; for $\boldsymbol\Gamma = \mathbf 0$ the velocity is parallel to $\mathbf r$ and the motion is along a straight line. In polar coordinates the magnitude is $\Gamma = \mu r^2\dot\varphi$. In time $\mathrm dt$ the joining line sweeps out a triangle of area $\frac{1}{2}r^2\,\mathrm d\varphi$, so

$$\frac{\mathrm dA}{\mathrm dt} = \frac{\Gamma}{2\mu}$$

$\blacksquare$

This is **Kepler's second law**. It holds for every central force, not only for gravity.

### Effective potential energy

In the plane $L = \frac{1}{2}\mu(\dot r^2 + r^2\dot\varphi^2) - V(r)$. The angle $\varphi$ is cyclic, and its momentum is $\Gamma$. Energy is also conserved; in it we express $\dot\varphi$ in terms of $\Gamma$:

$$E = \tfrac{1}{2}\mu\dot r^2 + V_{\mathrm{eff}}(r)$$

$$V_{\mathrm{eff}}(r) = V(r) + \frac{\Gamma^2}{2\mu r^2}$$

This is the energy of a point that moves only along the line $r > 0$. The additional term is the **centrifugal barrier**: a small distance at a given $\Gamma$ requires a large transverse velocity and therefore a large energy.

For gravity $V = -\dfrac{k}{r}$ with $k = Gm_1m_2 = GM\mu$. The graph is in units in which $k = 1$ and $\Gamma_0^2/\mu = 1$ for a chosen angular momentum $\Gamma_0$.

:::risba graf
opis: Effective potential energy for an attractive 1/r² force at the ratio Γ²/Γ₀² = {p} and the horizontal energy line E = {h}. At small r the curve falls steeply from infinity, has one valley and approaches zero from below. At the initial values 1 and −0.3 the energy line crosses the curve at r of about 0.61 and 2.72; the body moves between these two distances.
x: 0,2 .. 6 | 1 | r
y: -1 .. 0,8 | 0,2 | energy
drsnik: p | 0,5 .. 2 | 0,1 | 1 | square of the angular momentum, Γ²/Γ₀²
drsnik: h | -0,6 .. 0,4 | 0,05 | -0,3 | energy E
f: p/(2*x^2) - 1/x | modra debelo
f: h | oranžna črtkano
podnapis: The body can be only where the curve is below the energy line
:::

The body can be only where $V_{\mathrm{eff}} \le E$. Where the line and the curve cross, $\dot r = 0$: the distance reaches an extreme value. In the app, raise the energy slider above zero and see where the outer turning point disappears to. The table applies for $\Gamma \neq 0$.

| energy | turning points | motion |
|---|---|---|
| bottom of the valley | $r$ constant | circle |
| between the bottom and $0$ | two | bound |
| $0$ or more | one | escapes |

:::premisli
An attractive force with $V = -k/r$ cannot pull a body with angular momentum $\Gamma \neq 0$ into a point-like centre. Is this also true of an attractive force with $V = -C/r^3$, $C > 0$?
---
No. The centrifugal term grows as $1/r^2$. With $-k/r$ it dominates near the centre and blocks the way. But at sufficiently small $r$ the term $-C/r^3$ is stronger than it, so $V_{\mathrm{eff}}$ has a hill instead of a barrier. A body that is already inside the hill and moving inwards, or that has enough energy to get over it, falls into the centre.
:::

### What is the shape of the orbit

We get rid of time. We introduce $u = 1/r$ and calculate $u(\varphi)$. From $\dot\varphi = \Gamma u^2/\mu$ it follows that

$$\dot r = -\frac{1}{u^2}\frac{\mathrm du}{\mathrm d\varphi}\dot\varphi = -\frac{\Gamma}{\mu}\frac{\mathrm du}{\mathrm d\varphi}$$

$$\ddot r = -\frac{\Gamma^2u^2}{\mu^2}\frac{\mathrm d^2u}{\mathrm d\varphi^2}$$

We insert this into Lagrange's equation $\mu\ddot r - \mu r\dot\varphi^2 = F_r$ and obtain the **orbit equation** (Binet's equation), which holds for every central force with $\Gamma \neq 0$:

$$\frac{\mathrm d^2u}{\mathrm d\varphi^2} + u = -\frac{\mu F_r}{\Gamma^2u^2}$$

For gravity $F_r = -ku^2$. The right-hand side becomes the constant $\mu k/\Gamma^2$, and the equation is that of an oscillator with a shifted equilibrium. The solution is $u = \frac{\mu k}{\Gamma^2} + B\cos(\varphi - \varphi_0)$ with $B \ge 0$.

We measure the angle from the point closest to the centre (the **pericentre**), so $\varphi_0 = 0$. Let us also denote $p = \frac{\Gamma^2}{\mu k}$ and $\varepsilon = Bp$. Then $u = \frac{1}{p}(1 + \varepsilon\cos\varphi)$, or

$$r = \frac{p}{1 + \varepsilon\cos\varphi}$$

This is a **conic section** with a focus at the centre of force; $\varepsilon \ge 0$ is its **eccentricity**. We recognise it in Cartesian coordinates: since $x = r\cos\varphi$, we have $r = p - \varepsilon x$ and therefore $x^2 + y^2 = (p - \varepsilon x)^2$. For $\varepsilon < 1$ we complete the square in the terms with $x$ and obtain an ellipse with the semi-axes

$$a = \frac{p}{1 - \varepsilon^2}$$

$$b = a\sqrt{1 - \varepsilon^2} = \sqrt{ap}$$

**Kepler's first law:** a bound body moves along an ellipse with the attracting centre at one of the foci. The extreme distances are $r_p = a(1 - \varepsilon)$ at the pericentre and $r_a = a(1 + \varepsilon)$ at the **apocentre**.

### Energy determines the type of conic

At the pericentre $\dot r = 0$ and $r = p/(1 + \varepsilon)$, so $E = V_{\mathrm{eff}}(r) = \frac{\Gamma^2}{2\mu r^2} - \frac{k}{r}$. We also insert $\Gamma^2/\mu = kp$:

$$E = \frac{kp}{2}\cdot\frac{(1 + \varepsilon)^2}{p^2} - \frac{k(1 + \varepsilon)}{p}$$

$$E = -\frac{k}{2p}(1 - \varepsilon^2)$$

From this we obtain the eccentricity and, for an ellipse, also the relation with the semi-major axis:

$$\varepsilon = \sqrt{1 + \frac{2E\Gamma^2}{\mu k^2}}$$

$$E = -\frac{k}{2a}$$

| eccentricity | energy | orbit |
|---|---|---|
| $\varepsilon = 0$ | $E = -\frac{\mu k^2}{2\Gamma^2}$ | circle |
| $0 < \varepsilon < 1$ | $E < 0$ | ellipse |
| $\varepsilon = 1$ | $E = 0$ | parabola |
| $\varepsilon > 1$ | $E > 0$ | hyperbola |

The energy of an ellipse depends **only on the semi-major axis**, not on how flattened it is. On the graph we launch a body at the point $(1, 0)$ perpendicular to the joining line with a speed that is $s$ times the circular orbital speed $v_k = \sqrt{GM/r}$. Predict at which $s$ the orbit opens, then move the slider.

:::risba graf
opis: The orbit of a body that we launch vertically at the point (1, 0) with a speed equal to {s} times the circular orbital speed. The centre of force is at the origin. At 1 the orbit is a circle, at the initial value 1.2 an ellipse that reaches to about −2.57 on the left. At 0.8 the ellipse is smaller than the circle; from the square root of 2, about 1.41, onwards the orbit is open.
x: -4 .. 2 | 1 | x
y: -3 .. 3 | 1 | y
enako: da
drsnik: s | 0,8 .. 1,6 | 0,05 | 1,2 | speed in units of the circular orbital speed
f: sqrt((s^2 - (s^2 - 1)*x)^2 - x^2) | modra debelo
f: -sqrt((s^2 - (s^2 - 1)*x)^2 - x^2) | modra debelo
črta: -s^2/(2 - s^2) + 0,1; s*sqrt(0,1*(2 - 0,1*(2 - s^2))) -> -s^2/(2 - s^2) + 0,05; s*sqrt(0,05*(2 - 0,05*(2 - s^2))) -> -s^2/(2 - s^2) + 0,015; s*sqrt(0,015*(2 - 0,015*(2 - s^2))) -> -s^2/(2 - s^2); 0 -> -s^2/(2 - s^2) + 0,015; -s*sqrt(0,015*(2 - 0,015*(2 - s^2))) -> -s^2/(2 - s^2) + 0,05; -s*sqrt(0,05*(2 - 0,05*(2 - s^2))) -> -s^2/(2 - s^2) + 0,1; -s*sqrt(0,1*(2 - 0,1*(2 - s^2))) | modra debelo
točka: 0; 0 | centre | pod
točka: 1; 0 | start | nad desno | oranžna
podnapis: Orbit with initial speed {s} · circular orbital speed
:::

The limit is $s = \sqrt 2$: the escape speed is $\sqrt 2$ times the circular orbital speed at the same distance.

### Speed and orbital period

We write the energy in terms of the relative velocity $v$ and divide by $\mu$. Since $k/\mu = GM$, we obtain the relation between speed and distance:

$$v^2 = GM\left(\frac{2}{r} - \frac{1}{a}\right)$$

For a parabola the term with $a$ drops out; for a hyperbola $-1/a$ is replaced by $+1/a_h$, where $a_h = k/(2E)$.

**Theorem (Kepler's third law).** For an elliptical orbit of two bodies with total mass $M$

$$T^2 = \frac{4\pi^2a^3}{GM}$$

**Proof.** The area of the ellipse is $\pi ab$ and the areal velocity is $\Gamma/(2\mu)$, so $T = 2\pi\mu ab/\Gamma$. We insert $b^2 = ap$ and $\Gamma^2 = \mu kp$: $T^2 = 4\pi^2\mu a^3/k$. We also use $k = GM\mu$. $\blacksquare$

Here $a$ is the semi-major axis of the *relative* orbit. The ratio $a^3/T^2$ is only approximately the same for all planets, because $M$ contains the mass of the planet as well as that of the Sun; for Jupiter this is a little less than a thousandth.

Test the law on the chase from the introduction: the capsule is $10\,\mathrm{km}$ behind the station. Choose a forward thrust or braking and first predict where it will be relative to the station after one orbit. Then also find the change in speed with which it catches the station.

:::skica lov-na-postajo/obhod
opis: Interactive diagram. The capsule and the station are on the same circular orbit 400 km above the Earth, the capsule 10 km behind. You choose a change in speed from −6 to 6 m/s, initially +3 m/s, predict the distance after one orbit and fire the engine. On the left is a picture of the new orbit, on which the effect is magnified 100 times; on the right is the path of the capsule as seen from the station, to scale. At +5 m/s the capsule falls behind by an additional 83.47 km; when braking by 5 m/s it gains 83.14 km; when braking by 0.6 m/s it is next to the station after one orbit.
:::

:::premisli
A capsule orbits the Earth and increases its speed with a short forward thrust. Why does it nevertheless return to the place of the thrust later than it would without the thrust?
---
At the place of the thrust the speed is greater but the distance is the same, so the energy is greater and the semi-major axis longer. The orbital period grows as $a^{3/2}$. The capsule is faster only near the pericentre, where it fired. Then it rises above the circular orbit, where it travels more slowly and along a longer path.
:::

### Does a circular orbit survive a disturbance

Let $f(r) = -F_r = \frac{\mathrm dV}{\mathrm dr}$ be the magnitude of the attractive force. A circular orbit of radius $r_0$ requires $V_{\mathrm{eff}}'(r_0) = 0$, that is,

$$f(r_0) = \frac{\Gamma^2}{\mu r_0^3}$$

The second derivative is $V_{\mathrm{eff}}'' = f' + \frac{3\Gamma^2}{\mu r^4}$. With the condition above we obtain

$$V_{\mathrm{eff}}''(r_0) = f'(r_0) + \frac{3f(r_0)}{r_0}$$

**Theorem.** If $f'(r_0) + \frac{3f(r_0)}{r_0} > 0$, the circular orbit is **stable**: after a small disturbance the distance oscillates about its equilibrium value with angular frequency $\omega_r$, where $\mu\omega_r^2 = V_{\mathrm{eff}}''(r_0)$. If the expression is negative, the circular orbit is unstable.

**Proof.** Differentiating the energy with respect to time gives the equation $\mu\ddot r = -V_{\mathrm{eff}}'(r)$. Near $r_0$ we have $V_{\mathrm{eff}}'(r) \approx V_{\mathrm{eff}}''(r_0)\,(r - r_0)$, because $V_{\mathrm{eff}}'(r_0) = 0$. For the displacement $r - r_0$ this is the equation of oscillation when $V_{\mathrm{eff}}''(r_0)$ is positive, while when it is negative the displacement in general grows exponentially. $\blacksquare$

The orbital angular frequency satisfies $\mu\omega_\varphi^2 = f(r_0)/r_0$. For a power-law force $f = Cr^n$, $C > 0$, we have $f' = nf/r$ and

$$\omega_r^2 = (3 + n)\,\omega_\varphi^2$$

Circular orbits are stable for $n > -3$. For gravity ($n = -2$) the two frequencies are equal: the distance oscillates exactly once per revolution and the orbit closes. For $n = 1$ (a spring) it oscillates twice. For $n = -1$ the ratio is $\sqrt 2$ and a slightly disturbed orbit does not in general close.

## Rešeni primeri

In the examples we use $GM_S = 1.32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$ for the Sun, $GM_Z = 3.98600 \cdot 10^{14}\,\mathrm{m^3/s^2}$ for the Earth and the astronomical unit $1\,\mathrm{au} = 149\,597\,870\,700\,\mathrm m$, which has been exact by convention since 2012.

### Example 1 (easier): Halley's Comet

The orbit of Halley's Comet has semi-major axis $a = 17.93\,\mathrm{au}$ and eccentricity $\varepsilon = 0.9679$. Calculate the extreme distances from the Sun, the speeds there and the orbital period. The mass of the comet is negligible compared with that of the Sun.

**Podatki:** $a = 17.93\,\mathrm{au}$, $\varepsilon = 0.9679$, $GM_S = 1.32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$
**Iščemo:** $r_p$, $r_a$, $v_p$, $v_a$, $T$

:::formula
$v_p = \sqrt{\dfrac{GM}{a}\cdot\dfrac{1 + \varepsilon}{1 - \varepsilon}}$, $\quad v_a = v_p\,\dfrac{1 - \varepsilon}{1 + \varepsilon}$
:::

**Rešitev:**

1. Distances: $r_p = 17.93 \cdot 0.0321 \approx 0.576$ and $r_a = 17.93 \cdot 1.9679 \approx 35.28$ (in $\mathrm{au}$). The comet comes closer to the Sun than Venus and reaches further than Neptune.
2. We obtain the formula for $v_p$ by inserting $r = a(1 - \varepsilon)$ into $v^2 = GM(2/r - 1/a)$.
3. The semi-major axis is $17.93 \cdot 1.49598 \cdot 10^{11} \approx 2.6823 \cdot 10^{12}$ (in metres), so $\sqrt{GM_S/a} \approx 7.034\,\mathrm{km/s}$.
4. Speed at the pericentre: $7.034 \cdot \sqrt{1.9679/0.0321} \approx 55.1$ (in $\mathrm{km/s}$).
5. At the extreme positions the velocity is perpendicular to the joining line, so conservation of $\Gamma$ gives $r_pv_p = r_av_a$ and $v_a \approx 0.898\,\mathrm{km/s}$.
6. The orbital period in years: for the Earth $a = 1\,\mathrm{au}$ and $T = 1$ year, so $T = 17.93^{3/2} \approx 75.9$.
7. Answer: the comet's distance from the Sun ranges from $0.576$ to $35.28$ astronomical units, its speed is between $55.1$ and $0.90\,\mathrm{km/s}$, and one orbit takes about $75.9$ years. The actual intervals between passages differ from this by a few years, because the planets disturb the comet.

### Example 2: how to catch the station

A station and a capsule are on the same circular orbit $400\,\mathrm{km}$ above the Earth, the capsule $10\,\mathrm{km}$ behind. The radius of the Earth is $6378.1\,\mathrm{km}$. (a) With a short forward thrust the capsule increases its speed by $5.0\,\mathrm{m/s}$. How much further has it fallen behind after one orbit of its own? (b) What must it do to be next to the station after one orbit?

**Podatki:** $r_0 = 6778.1\,\mathrm{km}$, $GM_Z = 3.98600 \cdot 10^{14}\,\mathrm{m^3/s^2}$, $\Delta v = 5.0\,\mathrm{m/s}$, distance behind $D = 10\,\mathrm{km}$
**Iščemo:** the additional distance behind $D'$, the required change in speed

:::formula
$v_k = \sqrt{\dfrac{GM}{r_0}}$, $\quad \dfrac{\Delta T}{T} \approx \dfrac{3\Delta v}{v_k}$ for $\Delta v \ll v_k$
:::

**Rešitev:**

1. The circular orbital speed is $v_k \approx 7.669\,\mathrm{km/s}$, the orbital period $T = 2\pi r_0/v_k \approx 5554\,\mathrm{s}$.
2. The relation for the change in time: the distance does not change during the thrust, so differentiating $v^2 = GM(2/r - 1/a)$ gives $2v\,\mathrm dv = GM\,\mathrm da/a^2$. For a circular orbit $GM = v_k^2a$, so $\frac{\mathrm da}{a} = \frac{2\,\mathrm dv}{v_k}$. From $T \propto a^{3/2}$ it follows that $\frac{\mathrm dT}{T} = \frac{3}{2}\cdot\frac{\mathrm da}{a}$.
3. (a) $\Delta T = 3 \cdot 5554 \cdot 5.0/7669 \approx 10.9$ (in seconds). An exact calculation with the new semi-major axis gives the same to a tenth of a second.
4. The capsule returns to the place of the thrust $10.9\,\mathrm{s}$ later. In the meantime the station covers an additional $7.669 \cdot 10.88 \approx 83$ (in kilometres).
5. (b) The station is $10\,\mathrm{km}$ ahead, so it arrives at the place of the thrust slightly before the time $T$ has passed. The capsule's orbit must be *shorter* by $10/7.669 \approx 1.304$ (in seconds). The required change is $\Delta v = -\dfrac{7669 \cdot 1.304}{3 \cdot 5554} \approx -0.60$ (in $\mathrm{m/s}$).
6. Answer: after the forward thrust the capsule is another $83\,\mathrm{km}$ further behind, $93\,\mathrm{km}$ in total. To catch the station it must **brake** by $0.60\,\mathrm{m/s}$; it descends to a lower, shorter orbit. When they meet it must increase its speed again by $0.60\,\mathrm{m/s}$, otherwise it will overtake the station.

### Example 3 (exam level): a star that weighs a black hole

The star S2 orbits the black hole at the centre of the Galaxy with an orbital period of $16.05$ years. Its orbit has eccentricity $0.8844$, and from a distance of $8277$ parsecs its semi-major axis is seen at an angle of $0.1250''$. (a) Determine the mass of the black hole in solar masses. (b) How close does the star come to it, and at what speed? (c) In 2018 researchers published a speed at the pericentre of about $7650\,\mathrm{km/s}$; the distance estimated at that time was $8122$ parsecs. Do the results agree? The mass of the star is negligible.

**Podatki:** $T = 16.05$ years, $\varepsilon = 0.8844$, angle $\alpha = 0.1250''$, distance $R_0 = 8277\,\mathrm{pc}$
**Iščemo:** $M$, $r_p$, $v_p$

:::formula
$\dfrac{M}{M_S} = \dfrac{a^3}{T^2}$ ($a$ in $\mathrm{au}$, $T$ in years), $\quad v_p = \dfrac{2\pi a}{T}\sqrt{\dfrac{1 + \varepsilon}{1 - \varepsilon}}$
:::

**Rešitev:**

1. A parsec is the distance from which an astronomical unit is seen at an angle of $1''$. Therefore $a = 0.1250 \cdot 8277 \approx 1034.6$ (in $\mathrm{au}$).
2. (a) We divide Kepler's third law by the equation for the Earth and the Sun. The mass is $\dfrac{1034.6^3}{16.05^2} \approx 4.30 \cdot 10^6$ solar masses.
3. (b) Pericentre: $r_p = 1034.6 \cdot (1 - 0.8844) \approx 120$ (in $\mathrm{au}$), about four times further than Neptune is from the Sun.
4. We obtain the formula for $v_p$ from the one in Example 1 by writing $\sqrt{GM/a}$ as $2\pi a/T$. A year has $3.15576 \cdot 10^7\,\mathrm{s}$, so $\dfrac{2\pi a}{T} \approx 1.920 \cdot 10^3\,\mathrm{km/s}$.
5. The square root is $\sqrt{1.8844/0.1156} \approx 4.037$. The speed at the pericentre is $v_p \approx 7.75 \cdot 10^3\,\mathrm{km/s}$, which is $2.6\,\%$ of the speed of light.
6. (c) From observations we directly obtain the angle and the time, so the calculated speed is proportional to the distance $R_0$. With the estimate at that time it is $7.752 \cdot 8122/8277 \approx 7.61$ (in $10^3\,\mathrm{km/s}$).
7. Answer: the mass is $4.30 \cdot 10^6$ solar masses; the star comes to within $120$ astronomical units and has a speed of about $7750\,\mathrm{km/s}$ there. This differs from the published value mainly because of the newer, larger estimate of the distance; the rest is below $1\,\%$.

### Example 4: your turn – a visitor from elsewhere

In 2017 the object 'Oumuamua arrived from interstellar space. Far from the Sun it had a speed of $v_\infty = 26.33\,\mathrm{km/s}$, and at perihelion (the pericentre when orbiting the Sun) it was at a distance of $0.2559\,\mathrm{au}$. Determine the eccentricity, the speed at perihelion and the angle through which the Sun turned its direction of motion. Neglect non-gravitational effects.

**Podatki:** $v_\infty = 26.33\,\mathrm{km/s}$, $r_p = 0.2559\,\mathrm{au} = 3.8282 \cdot 10^{10}\,\mathrm{m}$, $GM_S = 1.32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$
**Iščemo:** $\varepsilon$, $v_p$, deflection angle $\delta$

:::formula
$\varepsilon = 1 + \dfrac{r_pv_\infty^2}{GM}$, $\quad v_p^2 = v_\infty^2 + \dfrac{2GM}{r_p}$, $\quad \sin\dfrac{\delta}{2} = \dfrac{1}{\varepsilon}$
:::

**Rešitev:**

1. Far from the Sun $V = 0$, so $E = \frac{1}{2}\mu v_\infty^2 > 0$: the orbit is a hyperbola. From $E = \frac{k}{2p}(\varepsilon^2 - 1)$ and $r_p = p/(1 + \varepsilon)$ it follows that $E = \frac{k(\varepsilon - 1)}{2r_p}$, and from this the first formula.
2. The second is conservation of energy between infinity and perihelion.
3. The orbit opens in the direction where $1 + \varepsilon\cos\varphi = 0$. The angle between the asymptote and the direction of perihelion is $\varphi_\infty$ with $\cos\varphi_\infty = -1/\varepsilon$, and the deflection is $\delta = 2\varphi_\infty - 180^\circ$. Therefore $\sin\frac{\delta}{2} = -\cos\varphi_\infty = \frac{1}{\varepsilon}$, the third formula.
4. Carry on by yourself: insert the numbers and judge whether the object is faster at perihelion than Halley's Comet.

:::premisli
The object 'Oumuamua arrived from interstellar space. Far from the Sun it had a speed of $v_\infty = 26.33\,\mathrm{km/s}$, and it passed the Sun at a minimum distance of $3.8282 \cdot 10^{10}\,\mathrm m$; for the Sun $GM = 1.32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$. What are the eccentricity of the orbit, the speed at perihelion and the deflection angle?
---
The fraction $r_pv_\infty^2/(GM)$ is $\dfrac{2.654 \cdot 10^{19}}{1.32712 \cdot 10^{20}} \approx 0.200$, so $\varepsilon \approx 1.200$; the published value is $1.2011$. The speed is $v_p = \sqrt{26.33^2 + 83.27^2} \approx 87.3\,\mathrm{km/s}$, where $83.27\,\mathrm{km/s}$ is the escape speed at that distance. The deflection is $\delta = 2\arcsin(1/1.200) \approx 112.9^\circ$. It is faster than Halley's Comet ($55.1\,\mathrm{km/s}$ at perihelion); the main reason is the smaller distance from the Sun.
:::

## Pogoste napake

- **$\dot\varphi$ inserted into $L$.** If you replace $\dot\varphi$ in $L$ by $\Gamma/(\mu r^2)$, you get the term $-\frac{\Gamma^2}{2\mu r^2}$ in the “effective potential energy” with the wrong sign. In the derivative $\frac{\partial L}{\partial r}$ it is $\dot\varphi$ that must be held constant, not $\Gamma$. Insert it into the *equation of motion* or into the *energy*.
- **“A forward thrust means that I arrive sooner.”** On a level road this is indeed so. In orbit a forward thrust increases the energy, and with it the semi-major axis and the orbital period. To catch up on the same circular orbit you must first brake.
- **“At the pericentre $\mu v^2/r = f$, because the velocity is perpendicular to the joining line.”** This condition holds on a circular orbit, where $\ddot r = 0$. At the pericentre of an ellipse the speed is greater than the circular orbital speed, so from there on the body moves away.
- **Distance instead of the semi-major axis.** Kepler's third law needs $a$, the mean of the extreme distances $\frac{1}{2}(r_p + r_a)$, not the instantaneous distance and not the pericentre distance.
- **“Every bound orbit is an ellipse.”** An ellipse with a focus at the centre is a consequence of a $1/r^2$ force. For other central forces a bound orbit does not in general close.

## Povzetek

- **Reduction:** the relative motion of two bodies is the motion of one point with the reduced mass $\mu = \frac{m_1m_2}{m_1 + m_2}$.
- **Angular momentum** is conserved for a central force: the motion is planar and the areal velocity is $\Gamma/(2\mu)$.
- **Effective potential energy** determines the turning points:

$$V_{\mathrm{eff}} = V + \frac{\Gamma^2}{2\mu r^2}$$

- The **orbit** for $V = -k/r$ is a conic section with a focus at the centre:

$$r = \frac{p}{1 + \varepsilon\cos\varphi}$$

- The **energy** of an ellipse depends only on the semi-major axis, $E = -\frac{k}{2a}$.
- **Kepler's third law:**

$$T^2 = \frac{4\pi^2a^3}{GM}$$

- A **circular orbit is stable** if $f'(r_0) + \frac{3f(r_0)}{r_0} > 0$; for $f = Cr^n$ this means $n > -3$.

## Za izpit

You must be able to explain:

- the reduction of the two-body problem and the meaning of the reduced mass;
- why motion in a central field is planar and where Kepler's second law comes from;
- the definition of the effective potential energy and how to read the type of motion from the graph;
- the derivation of the orbit equation and its solution for a $1/r^2$ force;
- the relations between $E$, $\Gamma$, $\varepsilon$ and $a$, and the derivation of Kepler's third law;
- the condition for the stability of a circular orbit, with its derivation.

### Task 1

To a first approximation, the general theory of relativity describes the motion of a planet around the Sun by adding the term $-\dfrac{GM\Gamma^2}{c^2\mu r^3}$ to the potential energy $-k/r$. (a) Write down the orbit equation. (b) Using the trial solution $u = \frac{1}{p}\left[1 + \varepsilon\cos\big((1 - \sigma)\varphi\big)\right]$, $\sigma \ll 1$, find the rotation of the perihelion per orbit. (c) Calculate the rotation for Mercury in arcseconds per century: $a = 57.909 \cdot 10^6\,\mathrm{km}$, $\varepsilon = 0.2056$, orbital period $87.969$ days, $GM = 1.32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$, $c = 2.99792 \cdot 10^8\,\mathrm{m/s}$; a century has $36\,525$ days.

**Rešitev:**

1. (a) The radial force is $F_r = -\dfrac{\mathrm dV}{\mathrm dr} = -ku^2 - \dfrac{3GM\Gamma^2}{c^2\mu}u^4$. In Binet's equation we obtain
   $$\frac{\mathrm d^2u}{\mathrm d\varphi^2} + u = \frac{\mu k}{\Gamma^2} + \frac{3GM}{c^2}u^2$$
2. (b) The last term is small, so we insert the Newtonian solution $u = \frac{1}{p}(1 + \varepsilon\cos\varphi)$ into it. The square gives a constant, a term with $2\varepsilon\cos\varphi$ and a term with $\varepsilon^2\cos^2\varphi$. The first and the last only distort the orbit slightly, because they are not in resonance with it. The middle one is resonant and accumulates from orbit to orbit.
3. On the left-hand side the trial solution gives the coefficient $\frac{\varepsilon}{p}\left[1 - (1 - \sigma)^2\right] \approx \frac{2\sigma\varepsilon}{p}$ of $\cos$. We equate it with $\frac{3GM}{c^2}\cdot\frac{2\varepsilon}{p^2}$ and obtain $\sigma = \dfrac{3GM}{c^2p}$.
4. Consecutive perihelia are separated by the angle $\dfrac{2\pi}{1 - \sigma} \approx 2\pi + 2\pi\sigma$. The rotation per orbit is
   $$\Delta\varphi = \frac{6\pi GM}{c^2a(1 - \varepsilon^2)}$$
5. (c) The parameter is $p = 5.7909 \cdot 10^{10} \cdot (1 - 0.2056^2) \approx 5.546 \cdot 10^{10}$ (in metres), $GM/c^2 \approx 1477\,\mathrm m$.
6. The rotation per orbit is $\Delta\varphi \approx 5.02 \cdot 10^{-7}\,\mathrm{rad}$, which is $0.1035''$.
7. In a century there are $36\,525/87.969 \approx 415.2$ orbits, giving $415.2 \cdot 0.10351 \approx 42.98$ in total (in arcseconds).
8. Answer: because of this term the perihelion rotates by about $43''$ per century, in the direction of orbiting. This is how much remains unexplained when the influences of the other planets are subtracted from the measured rotation.

### Task 2

A particle of mass $\mu$ moves in a screened attractive field $V(r) = -\dfrac{k}{r}\,\mathrm e^{-r/\lambda}$, $k > 0$, $\lambda > 0$. (a) At which radii are circular orbits stable? (b) We slightly disturb a circular orbit of radius $r_0 = \lambda/2$. What angle separates consecutive pericentres? (c) Does the pericentre move in the direction of orbiting or in the opposite direction?

**Rešitev:**

1. (a) The magnitude of the force is $f = \dfrac{\mathrm dV}{\mathrm dr} = \dfrac{k}{r^2}\left(1 + \dfrac{r}{\lambda}\right)\mathrm e^{-r/\lambda}$. It is positive, so a circular orbit exists at every radius.
2. Let us denote $z = r/\lambda$. With the logarithmic derivative, $\dfrac{rf'}{f} = -2 + \dfrac{z}{1 + z} - z = -2 - \dfrac{z^2}{1 + z}$.
3. We divide the stability condition by the positive $f/r$: $3 + \dfrac{rf'}{f} = \dfrac{1 + z - z^2}{1 + z} > 0$.
4. The numerator is positive for $z < \dfrac{1 + \sqrt 5}{2} \approx 1.618$.
5. (b) The left-hand expression is also the ratio $\omega_r^2/\omega_\varphi^2$. For $z = 0.5$ it is $1.25/1.5 \approx 0.8333$.
6. The time $2\pi/\omega_r$ passes between consecutive pericentres, and in it the particle turns through $360^\circ\cdot\omega_\varphi/\omega_r = 360^\circ/\sqrt{0.8333} \approx 394.4^\circ$.
7. (c) The angle is greater than $360^\circ$, so each time the pericentre moves by $34.4^\circ$ in the direction of orbiting.
8. Answer: circular orbits are stable for $r_0 < 1.618\lambda$; for $r_0 = \lambda/2$ the pericentres are $394.4^\circ$ apart. For $r_0 \ll \lambda$ we return to $360^\circ$, the Kepler case.

### Task 3

a) Derive the orbit equation for a central force and solve it for $F_r = -k/r^2$. b) From the areal velocity derive Kepler's third law and say which mass appears in it. c) Justify whether the following is true: “Two bodies with the same semi-major axis around the same star have the same energy per unit mass and the same orbital period, even if one orbit is a circle and the other a very flattened ellipse.” The masses of the bodies are negligible.

**Rešitev:**

1. a) From $\Gamma = \mu r^2\dot\varphi$ and $u = 1/r$ it follows that $\dot r = -\frac{\Gamma}{\mu}u'$ and $\ddot r = -\frac{\Gamma^2}{\mu^2}u^2u''$, where the prime means the derivative with respect to $\varphi$.
2. The equation $\mu\ddot r - \mu r\dot\varphi^2 = F_r$ becomes $-\frac{\Gamma^2}{\mu}u^2(u'' + u) = F_r$. For $F_r = -ku^2$ we have $u'' + u = \mu k/\Gamma^2$.
3. The particular solution is a constant, the homogeneous one is $B\cos(\varphi - \varphi_0)$. With $p = \Gamma^2/(\mu k)$ and $\varepsilon = Bp$ we have $r = p/(1 + \varepsilon\cos(\varphi - \varphi_0))$.
4. b) $\pi ab = \frac{\Gamma}{2\mu}T$. With $b^2 = ap$ and $\Gamma^2 = \mu kp$ we have $T^2 = 4\pi^2\mu a^3/k$. For $k = Gm_1m_2$ and $\mu = m_1m_2/(m_1 + m_2)$ we have $k/\mu = G(m_1 + m_2)$: the sum of both masses appears.
5. c) The statement is true. The energy per unit mass is $-GM/(2a)$, the orbital period is $2\pi\sqrt{a^3/(GM)}$; the eccentricity appears in neither. They differ in angular momentum: for a given semi-major axis and mass, $\Gamma = \mu\sqrt{GMa(1 - \varepsilon^2)}$ is greatest for a circle.

## Drugače: Na sliki

Instead of the position, let us draw the **velocity**. We draw all the velocity vectors from the same point and observe what their tip traces out (the **hodograph**).

The radial velocity is $\dot r = \frac{k\varepsilon}{\Gamma}\sin\varphi$, the transverse velocity is $r\dot\varphi = \frac{k}{\Gamma}(1 + \varepsilon\cos\varphi)$. In Cartesian components we obtain

$$v_x = -\frac{k}{\Gamma}\sin\varphi$$

$$v_y = \frac{k}{\Gamma}(\cos\varphi + \varepsilon)$$

This is a **circle** of radius $k/\Gamma$ whose centre is displaced from the origin by $\varepsilon k/\Gamma$. The orbit is flattened, but the hodograph is perfectly round.

:::risba skica
opis: Hodograph for eccentricity 0.5. The circle of radius 1 (in units of k/Γ) has its centre C half a unit above the origin O. The arrow from O upwards to the top of the circle, of length 1.5, is the velocity at the pericentre; the arrow from O downwards, of length 0.5, is the velocity at the apocentre. The third arrow points to the left and is the velocity at an angle of 90 degrees.
območje: -1,9; -1 .. 1,9; 1,95
enota: 80
krog: 0; 0,5 | 1 | modra debelo
puščica: 0; 0 -> 0; 1,5 | pericentre | desno | oranžna
puščica: 0; 0 -> 0; -0,5 | apocentre | desno | zelena
puščica: 0; 0 -> -1; 0,5 |  | sredina | rdeča
napis: -1,45; 0,5 | φ = 90° | sredina
točka: 0; 0 | O | desno
točka: 0; 0,5 | C | desno
podnapis: The tip of the velocity vector travels along a circle
:::

We can read almost everything from the picture. For $\varepsilon < 1$ the origin is inside the circle, so during one orbit the velocity points successively in all directions: the body goes around the centre and returns. The ratio of the speeds at the pericentre and the apocentre is $(1 + \varepsilon) : (1 - \varepsilon)$, so for $\varepsilon = 0.5$ it is $3 : 1$. For $\varepsilon = 1$ the origin lies on the circle: the body comes to rest at infinity. For $\varepsilon > 1$ the origin is outside, and the body covers only the arc between the tangents from the origin. The length of a tangent is $v_\infty = \frac{k}{\Gamma}\sqrt{\varepsilon^2 - 1}$, and the angle between them determines the deflection.

## Drugače: Uporaba v stroki

**Mass spectrometry.** In an orbital trap an ion is acted on by a force towards the axis that is proportional to $\frac{R_m^2}{r} - r$, where $R_m$ is a constant of the device. The condition $f' + 3f/r > 0$ gives $\frac{2R_m^2}{r^2} - 4 > 0$, so circular orbits are stable for $r < R_m/\sqrt 2$. That is why the ions orbit sufficiently close to the central electrode. The mass is worked out from the oscillation along the axis, whose frequency depends on the ratio of charge to mass.

**Astronomy.** Example 3 is a model of weighing: the orbit and the orbital period give the sum of the masses. Binary stars, planets with moons and stars with planets are weighed in the same way.

**Space technology.** An orbital rendezvous is planned using differences in orbital periods, as in Example 2. A transfer between two circular orbits along half of an ellipse that touches both (a Hohmann transfer) requires two thrusts; we calculate both from the relation for $v^2$.

**Nuclear physics.** For a repulsive force $k$ has the opposite sign; all orbits with $\Gamma \neq 0$ are hyperbolas. Rutherford used the relation between the deflection of an alpha particle and the distance at which it would pass the nucleus if there were no force, and from the distribution of deflections concluded that the positive charge of the atom is concentrated in a small nucleus.

## Drugače: Bolj natančno

**A hidden conserved quantity.** Besides $E$ and $\boldsymbol\Gamma$, for a $1/r^2$ force another vector is conserved (the **Laplace–Runge–Lenz vector**)

$$\mathbf K = \mu\dot{\mathbf r}\times\boldsymbol\Gamma - \mu k\frac{\mathbf r}{r}$$

The derivative of the first term is $\mathbf F\times\boldsymbol\Gamma = -\frac{k}{r^3}\,\mathbf r\times\left(\mu\mathbf r\times\dot{\mathbf r}\right)$. By the rule for the vector triple product this is $\mu k\left(\frac{\dot{\mathbf r}}{r} - \frac{\dot r\,\mathbf r}{r^2}\right)$, which is exactly the derivative of the second term without its sign. The difference is zero.

The dot product with $\mathbf r$ gives $Kr\cos\varphi = \Gamma^2 - \mu kr$, that is, the orbit equation without solving a differential equation. The vector points towards the pericentre and has magnitude $K = \mu k\varepsilon$. Since it does not rotate, neither does the ellipse. A small addition to the force usually makes it rotate slowly; this is the rotation of the perihelion from Task 1.

**Bertrand's theorem.** Among central forces with potential energy $V(r)$, *all* bound orbits are closed for only two: $V = -k/r$ and $V = \frac{1}{2}Kr^2$ with positive constants. We already know the first step of the proof. The ratio $\omega_r/\omega_\varphi$ must be rational and, because of continuity, the same at all radii, so $rf'/f$ is constant and the force is a power law, $3 + n = q^2$ with rational $q$. Only a calculation for larger displacements rules out everything except $n = -2$ and $n = 1$. For the spring it is the centre of the ellipse, not a focus, that is at the origin.

**Position at a given time.** The orbit equation tells us where the body goes, not when. For an ellipse we introduce an auxiliary angle $\psi$ by $r = a(1 - \varepsilon\cos\psi)$. The time from the pericentre is determined by **Kepler's equation**

$$\frac{2\pi t}{T} = \psi - \varepsilon\sin\psi$$

which, for $0 < \varepsilon < 1$, we cannot solve for $\psi$ in terms of elementary functions, so we solve it numerically.

## Preveri se

? A student says: “A body with angular momentum $\Gamma \neq 0$ moves in a central field $V(r)$.” Which of the following is true for it regardless of the form of $V(r)$?
- A bound orbit is an ellipse.
~ This is guaranteed, for example, by a $1/r^2$ force; for other forces a bound orbit does not in general even close.
- The angular velocity is constant.
~ It is the product $r^2\dot\varphi$ that is constant. The angular velocity changes if the distance changes.
+ The line joining it to the centre sweeps out equal areas in equal times.
- It cannot fall into the centre.
~ With a sufficiently strong attraction near the centre, for example $V = -C/r^3$, the centrifugal term is not enough.
> The areal velocity is $\Gamma/(2\mu)$, and angular momentum is conserved for every central force.

? Bodies with the same mass and the same angular momentum move around the same star. Sort the orbits from the lowest to the highest energy.
1. circle
2. ellipse with $\varepsilon = 0.3$
3. ellipse with $\varepsilon = 0.9$
4. parabola
5. hyperbola
> For a given $\Gamma$ we have $E = -\frac{\mu k^2}{2\Gamma^2}(1 - \varepsilon^2)$, so the energy increases with eccentricity. The circle is at the bottom of the valley.

? A satellite orbits low above the atmosphere. Then a very weak drag from thin air begins to act, so the orbit slowly shrinks and stays almost circular. What happens to the speed of the satellite?
- It decreases, because the drag slows it down.
~ The drag does take away energy. But the satellite descends in the process, and gravity does twice as much work as the drag takes away.
- It stays the same, because the orbit is circular all the time.
~ The circular orbital speed is $\sqrt{GM/r}$ and depends on the radius.
+ It increases, because at a smaller radius the circular orbital speed is greater.
> The total energy is $E = -\frac{k}{2r}$, and the kinetic energy is $+\frac{k}{2r}$. As $r$ decreases, the total energy decreases and the kinetic energy increases.

? The graph shows the effective potential energy for a $1/r^2$ force and the energy of a body. Read the extreme distances from the graph and calculate the eccentricity of the orbit.
:::risba graf
opis: Effective potential energy as a function of the distance r. The curve falls steeply, has a valley at r = 1.6 and then rises slowly towards zero. The horizontal energy line at −0.2 crosses it exactly at r = 1 and r = 4.
x: 0 .. 6 | 1 | r
y: -0,4 .. 0,4 | 0,1 | energy
f: 0,8/x^2 - 1/x | modra debelo | 0,5 .. 6
f: -0,2 | oranžna črtkano
:::
= 0.60 | 0.01
~ 0.75 | You calculated $1 - r_p/r_a$; the denominator must be the sum of the extreme distances.
~ 0.25 | This is the ratio $r_p/r_a$, not the eccentricity.
~ 4 | This is the ratio of the extreme distances; the eccentricity of an ellipse is less than 1.
> $\varepsilon = \dfrac{r_a - r_p}{r_a + r_p} = \dfrac{4 - 1}{4 + 1} = 0.60$.

? A particle orbits in a field where the attractive force is proportional to $1/r$. We slightly disturb the circular orbit. What angle, in degrees, does the particle turn through between consecutive pericentres?
= 254.6 | 0.6
~ 360 | This holds for a $1/r^2$ force, where the two frequencies are equal.
~ 509.1 | You inverted the ratio of the frequencies: the distance oscillates faster than the particle orbits, so the angle is smaller than 360°.
~ 180 | The frequencies are in the ratio $\sqrt 2$, not $2$; you forgot the square root.
> $n = -1$, so $\omega_r = \sqrt 2\,\omega_\varphi$ and the angle is $360^\circ/\sqrt 2 \approx 254.6^\circ$.

:::simboli
m_1, m_2 | masses of the bodies | | kg
M | total mass of the bodies | M = m_1 + m_2 | kg
M_S | mass of the Sun | | kg
\mu | reduced mass | \mu = \frac{m_1m_2}{m_1 + m_2} | kg
G | gravitational constant | | N\,m^2/kg^2
r_1, r_2 | position vectors of the bodies | | m
r | distance between the bodies | | m | bold: vector from the second body to the first
R | position of the centre of mass | | m
\dot r | radial velocity | | m/s | bold: relative velocity vector
\ddot r | second time derivative of the distance | | m/s^2
L | Lagrangian | L = T - V | J
V | potential energy | | J
V_{\mathrm{eff}} | effective potential energy | V_{\mathrm{eff}} = V + \frac{\Gamma^2}{2\mu r^2} | J
V_{\mathrm{eff}}'' | second derivative of the effective potential energy with respect to $r$ | | N/m
E | total energy of the relative motion | | J
\Gamma | angular momentum | \Gamma = \mu r^2\dot\varphi | kg\,m^2/s
k | constant of the attractive force | k = Gm_1m_2 | J\,m
A | area swept out by the joining line | | m^2
t | time | | s
\varphi | polar angle measured from the pericentre | | rad
\dot\varphi | angular velocity | | rad/s
\varphi_\infty | angle between the pericentre and the asymptote | \cos\varphi_\infty = -\frac{1}{\varepsilon} | rad
u | reciprocal of the distance | u = \frac{1}{r} | m^{-1}
F_r | radial component of the force | | N | negative for attraction
F | central force | | N
f | magnitude of the attractive force | f = -F_r | N
f' | derivative of the force with respect to distance | | N/m
p | parameter of the conic section | p = \frac{\Gamma^2}{\mu k} | m
\varepsilon | eccentricity | | –
a | semi-major axis | a = \frac{p}{1 - \varepsilon^2} | m
b | semi-minor axis | b = \sqrt{ap} | m
x, y | coordinates in the plane of the orbit | | m
r_p | distance at the pericentre | r_p = a(1 - \varepsilon) | m
r_a | distance at the apocentre | r_a = a(1 + \varepsilon) | m
r_0 | radius of the circular orbit | | m
v | relative velocity | | m/s
v_k | circular orbital speed | v_k = \sqrt{\frac{GM}{r}} | m/s
v_p | speed at the pericentre | | m/s
v_a | speed at the apocentre | | m/s
v_\infty | speed far from the centre | | m/s
v_x, v_y | velocity components | | m/s
\Delta v | change in speed due to the thrust | | m/s
T | orbital period | T = 2\pi\sqrt{\frac{a^3}{GM}} | s
\Delta T | change in orbital period | | s
\delta | deflection angle | | rad
\omega_r | angular frequency of the oscillation of the distance | | s^{-1}
\omega_\varphi | angular frequency of orbiting | | s^{-1}
n | exponent in the power-law force | | –
C | constant of the power-law force | |
c | speed of light | | m/s
\Delta\varphi | rotation of the perihelion per orbit | | rad
K | Laplace–Runge–Lenz vector | | kg^2\,m^3/s^2 | in Bertrand's theorem, the spring constant
\psi | auxiliary angle in Kepler's equation | | rad
d | symbol for differentiation | | | $\frac{\mathrm d}{\mathrm dt}$: time derivative
:::

<<RACUN
vrednost: 17.93*(1-0.9679) | 0.5756
vrednost: 17.93*(1+0.9679) | 35.284
vrednost: sqrt(1.32712*10^20/(17.93*1.49597870700*10^11))/1000 | 7.034
vrednost: 7.034*sqrt(1.9679/0.0321) | 55.07
vrednost: 7.034*sqrt(0.0321/1.9679) | 0.8984
vrednost: 17.93^1.5 | 75.92
vrednost: sqrt(3.986*10^14/6778100)/1000 | 7.6686
vrednost: 2*pi*6778.1/7.6686 | 5553.6
vrednost: 3*5553.6*5/7668.6 | 10.86
vrednost: 7.6686*10.884 | 83.47
vrednost: 7668.6*(10/7.6686)/(3*5553.6) | 0.6002
vrednost: 0.125*8277 | 1034.6
vrednost: 1034.6^3/16.05^2/10^6 | 4.299
vrednost: 1034.6*(1-0.8844) | 119.6
vrednost: 2*pi*1034.6*1.495978707*10^8/(16.05*3.15576*10^7) | 1920.0
vrednost: sqrt(1.8844/0.1156) | 4.037
vrednost: 1920.0*4.0375 | 7752
vrednost: 7.752*8122/8277 | 7.607
vrednost: 1+3.8282*10^10*26330^2/(1.32712*10^20) | 1.200
vrednost: sqrt(2*1.32712*10^20/(3.8282*10^10))/1000 | 83.27
vrednost: sqrt(26.33^2+83.27^2) | 87.33
vrednost: 2*asin(1/1.2)*180/pi | 112.9
vrednost: 57.909*(1-0.2056^2) | 55.461
vrednost: 1.32712*10^20/(2.99792*10^8)^2 | 1476.6
vrednost: 6*pi*1476.6/(5.5461*10^10)*10^7 | 5.0185
vrednost: 5.0186*10^(-7)*180*3600/pi | 0.10352
vrednost: 36525/87.969 | 415.2
vrednost: 415.2*0.10351 | 42.98
resi: 1+z-z^2=0 | z | (1+sqrt(5))/2, (1-sqrt(5))/2
vrednost: (1+0.5-0.25)/1.5 | 0.8333
vrednost: 360/sqrt(1.25/1.5) | 394.4
odvod: -exp(-x/2)/x | x | exp(-x/2)*(1/x^2+1/(2*x))
resi: 0.8/r^2-1/r=-0.2 | r | 1, 4
enako: (4-1)/(4+1) | 0.6
vrednost: 360/sqrt(2) | 254.6
resi: 1/(2*r^2)-1/r=-0.3 | r | (1-sqrt(0.4))/0.6, (1+sqrt(0.4))/0.6
>>
