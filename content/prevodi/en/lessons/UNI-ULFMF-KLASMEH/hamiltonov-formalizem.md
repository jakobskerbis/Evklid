---
izvirnik: d2c251d224aa
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An exam question: at a proton therapy centre the beam at its narrowest point has a height of $\pm 2.0\,\mathrm{mm}$, and the directions of the protons differ by $\pm 5.0\,\mathrm{mrad}$. The doctor needs a spot of $\pm 0.5\,\mathrm{mm}$ on the tumour. A technician promises magnetic lenses that will give such a spot and at the same time keep $\pm 5.0\,\mathrm{mrad}$. Do you believe him? (The beam data are made up.)

We do not know the lenses, so we cannot solve the equations of motion. Nevertheless an answer exists, and it holds for every arrangement of magnets, however ingenious, that does not mix the vertical and horizontal motions and does not change the energy. We cannot reach it with velocities. We need a description in which position and **momentum** are on an equal footing.

## Razlaga

### The same information, a different variable

The Lagrangian $L(q, \dot q, t)$ describes the state by position and velocity. William Rowan Hamilton replaced the velocity by the generalised momentum $p_j = \frac{\partial L}{\partial\dot q_j}$.

| | Lagrange | Hamilton |
|---|---|---|
| state | $q_j,\ \dot q_j$ | $q_j,\ p_j$ |
| function | $L(q, \dot q, t)$ | $H(q, p, t)$ |
| equations | $n$, 2nd order | $2n$, 1st order |

Replacing a variable means more than substituting $\dot q$ into $L$. That way we would lose some information: $L_1 = \frac{1}{2}\dot q^2$ and $L_2 = \frac{1}{2}(\dot q + 3)^2$ would both become $\frac{1}{2}p^2$. The information is preserved by the **Legendre transformation**.

**Definition.** Suppose that the relation $p_j = \frac{\partial L}{\partial\dot q_j}$ can be solved uniquely for $\dot q_j = \dot q_j(q, p, t)$. The **Hamiltonian** is

$$H(q, p, t) = \sum_jp_j\dot q_j - L$$

where on the right-hand side **all the velocities are expressed in terms of the momenta**.

Locally it is sufficient that the determinant of the matrix $\frac{\partial^2L}{\partial\dot q_j\,\partial\dot q_k}$ is non-zero. In mechanical systems with $L = T - V$, where every motion of the coordinates moves some mass and $V$ is at most linear in the velocities, this matrix is positive definite and the solution exists everywhere. In the example above $H_1 = \frac{1}{2}p^2$ and $H_2 = \frac{1}{2}p^2 - 3p$. Now we can tell them apart.

In value $H$ is simply the energy function $h$. The difference lies in what it depends on, and it is precisely this difference that matters for the partial derivatives.

### The canonical equations

**Theorem (Hamilton's or canonical equations).** If the velocities can be solved for and Lagrange's equations hold without additional forces $Q_j$, then

$$\dot q_j = \frac{\partial H}{\partial p_j}$$

$$\dot p_j = -\frac{\partial H}{\partial q_j}$$

**Derivation.** We write the total differential of $H$ from the definition:

$$\begin{aligned}\mathrm dH = {}&\sum_j\left(\dot q_j\,\mathrm dp_j + p_j\,\mathrm d\dot q_j\right)\\ &- \sum_j\left(\frac{\partial L}{\partial q_j}\,\mathrm dq_j + \frac{\partial L}{\partial\dot q_j}\,\mathrm d\dot q_j\right) - \frac{\partial L}{\partial t}\,\mathrm dt\end{aligned}$$

The second and fourth terms cancel, because $p_j = \frac{\partial L}{\partial\dot q_j}$. This is the point of the Legendre transformation. By Lagrange's equations $\frac{\partial L}{\partial q_j} = \dot p_j$, and what remains is

$$\mathrm dH = \sum_j\left(\dot q_j\,\mathrm dp_j - \dot p_j\,\mathrm dq_j\right) - \frac{\partial L}{\partial t}\,\mathrm dt$$

The coefficients of $\mathrm dp_j$, $\mathrm dq_j$ and $\mathrm dt$ are the partial derivatives of $H$. Besides the two equations we also read off $\frac{\partial H}{\partial t} = -\frac{\partial L}{\partial t}$. $\blacksquare$

For a mass on a spring $H = \frac{p^2}{2m} + \frac{1}{2}m\omega^2q^2$. The first equation gives $\dot q = \frac{p}{m}$, the second $\dot p = -m\omega^2q$. The first merely restores the definition of the momentum, the second is Newton's law.

### Phase space

**Definition.** The space of all pairs $(q_1, \dots, q_n, p_1, \dots, p_n)$ is **phase space**; it has $2n$ dimensions. A single point in it is the complete state of the system. The motion is a curve, a **phase trajectory**, and the family of these curves is the **phase portrait**.

Position alone does not determine the future: a pendulum passes through its lowest point slowly or fast, to the left or to the right. A point of phase space does determine it. If $H$ is sufficiently smooth and does not contain time, exactly one trajectory passes through each point, so different trajectories **do not intersect**.

For a small ball on a light rod of length $l$ we have

$$H = \frac{p^2}{2ml^2} - mgl\cos\theta$$

We draw the portrait without solving the equations, since the trajectories lie on the curves $H = E$.

:::risba graf
opis: Phase portrait of a pendulum. Horizontally there is the angle θ from −180 to 180 degrees, vertically the momentum in a dimensionless unit. The grey dashed curve is the separatrix at the energy mgl. The blue curve is the trajectory at the energy {k}·mgl. At energy 0 it is closed and reaches the angles −90 and 90 degrees; the largest momentum is approximately 1.41. For energies above 1 there are two curves, one above and one below, and they do not close.
x: -180 .. 180 | 60 | θ [°]
y: -3 .. 3 | 1 | momentum
drsnik: k | -0,9 .. 2,5 | 0,1 | 0 | energy E/(mgl)
f: 2*cos(0,00872665*x) | siva črtkano
f: -2*cos(0,00872665*x) | siva črtkano
f: sqrt(2*(k+cos(0,01745329*x))) | modra debelo
f: -sqrt(2*(k+cos(0,01745329*x))) | modra debelo
podnapis: Phase portrait of a pendulum at E = {k}·mgl; the separatrix is dashed
:::

At the top the point moves to the right, because there $p > 0$, at the bottom to the left. For $-mgl < E < mgl$ the curves are closed: the pendulum **oscillates**. For $E > mgl$ it **rotates**, and $p$ does not change sign. The boundary is the **separatrix** with $E = mgl$. In the app move the slider from $0.9$ to $1.1$ and watch how the curve breaks apart.

:::premisli
A pendulum on a light rod, without friction, is set in motion from its lowest position with exactly enough energy to come to rest at the top. How long does it take to reach the top?
---
It does not reach it in any finite time. The top with $p = 0$ is an equilibrium point and is a trajectory in itself. If the pendulum reached it in a finite time, two trajectories with the same state would meet there, which is impossible. It only approaches the top.
:::

### Two questions that are easily confused

**Theorem.** Along the motion $\frac{\mathrm dH}{\mathrm dt} = \frac{\partial H}{\partial t}$. If $H$ does not contain time explicitly, it is conserved.

**Proof.** We substitute the canonical equations into the chain rule:

$$\frac{\mathrm dH}{\mathrm dt} = \sum_j\left(\frac{\partial H}{\partial q_j}\frac{\partial H}{\partial p_j} - \frac{\partial H}{\partial p_j}\frac{\partial H}{\partial q_j}\right) + \frac{\partial H}{\partial t}$$

The bracket is zero. $\blacksquare$

The other question is whether $H$ equals the energy $T + V$. It is sufficient that the relations $\mathbf r_i(q)$ do not contain time and that $V$ does not depend on the velocities. All four combinations occur; the table tells us whether $H$ equals $T + V$ and whether it is constant:

| system | is it $T + V$? | constant? |
|---|---|---|
| pendulum | yes | yes |
| motor-driven hoop | no | yes |
| variable $g$ | yes | no |
| shaken pendulum | no | no |

The motor-driven hoop is a bead on a rotating hoop, and the shaken pendulum is a pendulum whose pivot is shaken up and down. The variable $g$ in the third row is realised by the charged ball of a pendulum in a vertical electric field whose voltage we vary.

### The Poisson bracket: a test for conservation

**Definition.** The **Poisson bracket** of the functions $f(q, p, t)$ and $g(q, p, t)$ is

$$\{f, g\} = \sum_j\left(\frac{\partial f}{\partial q_j}\frac{\partial g}{\partial p_j} - \frac{\partial f}{\partial p_j}\frac{\partial g}{\partial q_j}\right)$$

It changes sign when the functions are swapped, so $\{f, f\} = 0$. The fundamental brackets are $\{q_j, q_k\} = 0$, $\{p_j, p_k\} = 0$ and $\{q_j, p_k\} = \delta_{jk}$, where $\delta_{jk}$ equals $1$ for $j = k$ and $0$ otherwise.

**Theorem.** For every smooth $f(q, p, t)$, along the motion

$$\frac{\mathrm df}{\mathrm dt} = \{f, H\} + \frac{\partial f}{\partial t}$$

**Proof.** We substitute the canonical equations into $\frac{\mathrm df}{\mathrm dt} = \sum_j\left(\frac{\partial f}{\partial q_j}\dot q_j + \frac{\partial f}{\partial p_j}\dot p_j\right) + \frac{\partial f}{\partial t}$. $\blacksquare$

A quantity without explicit time is therefore conserved if and only if $\{f, H\} = 0$. We do not need to know the motion for this test. For $f = p_j$ we obtain $\dot p_j = -\frac{\partial H}{\partial q_j}$: the momentum of a **cyclic** coordinate is conserved, as we already know.

**Theorem (Poisson).** If $f$ and $g$ are conserved, then $\{f, g\}$ is also conserved. The **proof** for $f$ and $g$ without time follows from the **Jacobi identity**, which we verify by differentiation:

$$\{\{f, g\}, H\} + \{\{g, H\}, f\} + \{\{H, f\}, g\} = 0$$

The last two terms are zero, because their inner brackets are zero, so the first is zero as well. $\blacksquare$

An example is the angular momentum $\boldsymbol\Gamma = \mathbf r \times \mathbf p$, for which $\{\Gamma_x, \Gamma_y\} = \Gamma_z$. If two components are conserved, the third is conserved too. The new bracket may also give just a constant or an already known quantity.

### What happens to a cloud of states

Let us observe a cloud of points in phase space: many protons with slightly different positions and momenta.

Let us try it on a pendulum. Below, first predict the shape and area of the cloud after three oscillations, then release the pendulums. Move the cloud to the bottom and onto the separatrix and compare the shape and area. Finally predict what damping does.

:::skica oblak-stanj/nihalo
opis: Interactive sketch. On the left is the phase plane of a pendulum with a cloud of initial states, initially at an angle of 90 degrees and momentum 0, on the right thirteen pendulums from this cloud. The student predicts the shape and area after three oscillations. Without damping the cloud winds up into a thin ribbon, but the area remains 0.503; near the bottom it stays almost round, on the separatrix it stretches the most. With damping the area falls to 30 per cent of the initial value in three oscillations.
:::

**Theorem (Liouville).** Let $H(q, p, t)$ be smooth. The volume of a region in phase space that moves according to the canonical equations does not change with time.

**Proof.** The points flow with velocity $(\dot q_j, \dot p_j)$. The volume changes at a rate given by the integral of the divergence of this flow over the region, and the divergence is

$$\sum_j\left(\frac{\partial\dot q_j}{\partial q_j} + \frac{\partial\dot p_j}{\partial p_j}\right) = \sum_j\left(\frac{\partial^2H}{\partial q_j\,\partial p_j} - \frac{\partial^2H}{\partial p_j\,\partial q_j}\right) = 0 \quad\blacksquare$$

A time dependence of $H$ does not spoil the theorem, but damping does: the force $-\gamma p$ adds a divergence $-\gamma$ and the cloud shrinks.

:::risba skica
opis: Two shapes in the phase plane, horizontally the position x, vertically the momentum p. The blue square of side 2 around the origin is the cloud at the start. The orange slanted parallelogram is the same cloud after free flight: the upper side has moved to the right, the lower one to the left. The base and the height have remained 2, so the area is 4 both times.
območje: -3,2; -1,6 .. 3,4; 1,7
enota: 44
puščica: -3; 0 -> 3,1; 0
napis: 2,95; -0,3 | x | sredina
puščica: 0; -1,5 -> 0; 1,5
napis: -0,3; 1,4 | p | sredina
lik: -1; -1 -> 1; -1 -> 1; 1 -> -1; 1 | modra
lik: -2,5; -1 -> -0,5; -1 -> 2,5; 1 -> 0,5; 1 | oranžna debelo
podnapis: Free flight tilts the cloud, the area stays the same
:::

Now let us answer the technician. Let the motion in the $x$ direction, here vertical, be independent of the other two, and let all the protons have the same momentum $p_0$ along the beam. For small angles the transverse momentum is $p_x \approx p_0x'$, where $x'$ is the angle of the direction. At the narrowest point let the cloud be an upright ellipse of area $\pi p_0x_mx_m'$. Ordinary lenses deflect in proportion to the displacement and map an ellipse to an ellipse. The product $x_mx_m'$ is therefore the same at every narrowest point, $2.0 \cdot 5.0 = 10$ (in $\mathrm{mm\,mrad}$). At $0.5\,\mathrm{mm}$ the angle is $20\,\mathrm{mrad}$.

And what about other kinds of magnets, which distort the ellipse? The promised cloud would have to lie in the rectangle with $\lvert x\rvert \le 0.5\,\mathrm{mm}$ and $\lvert x'\rvert \le 5.0\,\mathrm{mrad}$. This has area $1.0 \cdot 10 = 10$, while the cloud has $10\pi \approx 31$ (both in $\mathrm{mm\,mrad}$). The technician's promise is impossible with any arrangement.

:::premisli
A proton beam with a half-width of $2.0\,\mathrm{mm}$ hits a screen with a hole of $\pm 0.5\,\mathrm{mm}$. Behind it the beam is narrower, but the spread of the proton directions hardly increases. Liouville's theorem says that the area of the cloud of states in the plane of position and momentum is conserved. Has the screen violated it?
---
No. The screen removes the protons outside the hole, so the region we observe is no longer the same. The theorem is about a cloud of the same points moving according to Hamilton's equations. We paid for the narrower beam with a smaller number of protons.
:::

### Canonical transformations

With Lagrange we may choose any new coordinates. Hamilton's description allows more: mixing positions and momenta, $Q_j(q, p, t)$ and $P_j(q, p, t)$. But not every such replacement preserves the form of the equations.

**Definition.** A transformation is **canonical** if it preserves the fundamental brackets, calculated with respect to the old variables: $\{Q_j, Q_k\} = 0$, $\{P_j, P_k\} = 0$, $\{Q_j, P_k\} = \delta_{jk}$. For one degree of freedom a single condition remains, $\{Q, P\} = 1$.

**Theorem (generating function).** Let the function $F(q, Q, t)$ determine a transformation by the relations

$$p_j = \frac{\partial F}{\partial q_j}, \quad P_j = -\frac{\partial F}{\partial Q_j}$$

If these can be solved uniquely, the transformation is canonical, and the new variables satisfy Hamilton's equations with the function

$$K = H + \frac{\partial F}{\partial t}$$

**Derivation of the form of the equations.** We take the expression $\Lambda = \sum_jp_j\dot q_j - H$ as a Lagrangian of the coordinates $q$ **and** $p$. Its Lagrange equations for $p_j$ and $q_j$ are precisely the canonical equations. Because of the relations in the theorem $\frac{\mathrm dF}{\mathrm dt} = \sum_j\left(p_j\dot q_j - P_j\dot Q_j\right) + \frac{\partial F}{\partial t}$, so

$$\sum_jp_j\dot q_j - H = \sum_jP_j\dot Q_j - K + \frac{\mathrm dF}{\mathrm dt}$$

Lagrange's equations are independent of the choice of coordinates, and a total time derivative does not change them. Therefore the same form appears in the new variables, with $K$. $\blacksquare$

Often the second type is more convenient, $F_2(q, P, t)$, with the relations $p_j = \frac{\partial F_2}{\partial q_j}$ and $Q_j = \frac{\partial F_2}{\partial P_j}$ and with $K = H + \frac{\partial F_2}{\partial t}$. For $F_2 = \sum_jq_jP_j$ we obtain the identity.

The aim is a choice for which the new coordinates are cyclic. Then all the $P_j$ are constant and we read off the solution.

### A charge in a field

For a particle with charge $e$ in fields with potentials $\phi$ and $\mathbf A$ we have $L = \frac{1}{2}m\mathbf v^2 - e\phi + e\,\mathbf v\cdot\mathbf A$, so $\mathbf p = m\mathbf v + e\mathbf A$. The Legendre transformation gives

$$H = \frac{(\mathbf p - e\mathbf A)^2}{2m} + e\phi$$

The first term is the kinetic energy expressed in terms of the generalised momentum. The magnetic field is hidden in the relation between $\mathbf p$ and $\mathbf v$. For constant $\mathbf B$ and $\phi = 0$, $H = \frac{1}{2}m\mathbf v^2$ is constant: a magnetic field does not change the magnitude of the velocity.

## Rešeni primeri

### Example 1 (easier): a particle in a centrifuge tube

In a laboratory centrifuge a tube rotates in a horizontal plane at $3000$ revolutions per minute. In the smooth empty tube there is a tiny grain of mass $m = 0.10\,\mathrm{g}$, which we release $r_0 = 5.0\,\mathrm{cm}$ from the axis, where it is at rest relative to the tube. Write down $H$ and the canonical equations. With what speed relative to the tube, and after what time, does it reach $r_1 = 10.0\,\mathrm{cm}$? How much work does the motor do?

**Podatki:** $\omega = 3000$ revolutions per minute, $m = 1.0 \cdot 10^{-4}\,\mathrm{kg}$, $r_0 = 0.050\,\mathrm{m}$, $r_1 = 0.100\,\mathrm{m}$
**Iščemo:** $H$, the speed $\dot r$, the time $t$, the work $A_m$

:::formula
$L = \frac{1}{2}m(\dot r^2 + \omega^2r^2)$
:::

**Rešitev:**

1. The angular velocity is $\omega = 3000 \cdot 2\pi/60 \approx 314.2\,\mathrm{s^{-1}}$. The rotation of the tube is prescribed, so the coordinate $r$ remains.
2. The momentum is $p = m\dot r$, so $\dot r = p/m$ and
   $$H = \frac{p^2}{2m} - \tfrac{1}{2}m\omega^2r^2$$
3. The canonical equations are $\dot r = p/m$ and $\dot p = m\omega^2r$, together $\ddot r = \omega^2r$. With the initial conditions $r = r_0\cosh\omega t$.
4. $H$ does not contain time and is conserved. From $\dot r^2 - \omega^2r^2 = -\omega^2r_0^2$ it follows that $\dot r = \omega\sqrt{r_1^2 - r_0^2} = 314.16 \cdot \sqrt{0.100^2 - 0.050^2} \approx 27.2\,\mathrm{m/s}$.
5. We obtain the time from $\cosh\omega t = 2$: $t = 1.317/314.16 \approx 0.00419\,\mathrm{s}$.
6. The kinetic energy is $T = H + m\omega^2r^2$, not $H$. From $r_0$ to $r_1$ it increases by $m\omega^2(r_1^2 - r_0^2) = 1.0 \cdot 10^{-4} \cdot 314.16^2 \cdot 0.0075 \approx 0.074$ (in $\mathrm{J}$).
7. Answer: the grain reaches $r_1$ after $4.2\,\mathrm{ms}$ with $27\,\mathrm{m/s}$ relative to the tube. The motor does $0.074\,\mathrm{J}$ of work, although $H$ is the same all the time.

### Example 2: an ion in a hospital cyclotron

A cyclotron for producing fluorine-18 accelerates negative hydrogen ions $\mathrm{H^-}$ to $11\,\mathrm{MeV}$ in a magnetic field with an average flux density of $B = 1.2\,\mathrm{T}$. The mass of the ion is $1.6744 \cdot 10^{-27}\,\mathrm{kg}$, its charge $e = -1.602 \cdot 10^{-19}\,\mathrm{A\,s}$. Take a constant field in the $z$ direction with the potential $\mathbf A = (0, Bx, 0)$ and motion in the $xy$ plane, non-relativistically. Show that $x(t)$ is a harmonic oscillation, and calculate the frequency of revolution and the radius of the orbit at the final energy.

**Podatki:** $m = 1.6744 \cdot 10^{-27}\,\mathrm{kg}$, $\lvert e\rvert = 1.602 \cdot 10^{-19}\,\mathrm{A\,s}$, $B = 1.2\,\mathrm{T}$, $T = 11\,\mathrm{MeV}$
**Iščemo:** the motion $x(t)$, the frequency $\nu$, the radius $R$

:::formula
$H = \dfrac{p_x^2 + (p_y - eBx)^2}{2m}$
:::

**Rešitev:**

1. $H$ does not contain $y$, so $p_y = m\dot y + eBx$ is conserved. The velocity $\dot y$ changes, because $x$ changes.
2. We introduce the constant $x_0 = p_y/(eB)$ and $\omega_c = \lvert e\rvert B/m$. Then
   $$H = \frac{p_x^2}{2m} + \tfrac{1}{2}m\omega_c^2(x - x_0)^2$$
3. This is the Hamiltonian of a harmonic oscillator about $x_0$. The circular motion has been reduced to an oscillation in one direction, and $x_0$ is the coordinate of the centre of the circle.
4. The angular velocity is $\omega_c = \dfrac{1.602 \cdot 10^{-19} \cdot 1.2}{1.6744 \cdot 10^{-27}} \approx 1.148 \cdot 10^8$ (in $\mathrm{s^{-1}}$), the frequency $\nu = \omega_c/(2\pi) \approx 18.3\,\mathrm{MHz}$. In the non-relativistic approximation it does not depend on the energy.
5. The energy is $T = 11 \cdot 10^6 \cdot 1.602 \cdot 10^{-19} \approx 1.762 \cdot 10^{-12}$ (in $\mathrm{J}$), so $mv = \sqrt{2mT} \approx 7.68 \cdot 10^{-20}$ (in $\mathrm{kg\,m/s}$). The amplitude of the oscillation is the radius of the orbit: $R = \dfrac{mv}{\lvert e\rvert B} = \dfrac{7.68 \cdot 10^{-20}}{1.602 \cdot 10^{-19} \cdot 1.2} \approx 0.40\,\mathrm{m}$.
6. Checking the assumption: the speed is approximately $0.15$ of the speed of light, the relativistic correction to the radius is below one per cent, and the frequency at the final energy is lower by approximately $1.2\,\%$.
7. Answer: the ions circulate with a frequency of $18.3\,\mathrm{MHz}$, the final radius is $0.40\,\mathrm{m}$. The magnetic field does not increase the energy; this is done by an alternating voltage synchronised with the circulation.

### Example 3 (exam level): an ion in the trap of a mass spectrometer

A caffeine ion with an added proton, $m = 3.24 \cdot 10^{-25}\,\mathrm{kg}$, oscillates in a trap in one direction as a harmonic oscillator with a frequency of $150\,\mathrm{kHz}$ (chosen value). Its oscillation energy is $E = k_BT_s$ at room temperature $T_s = 300\,\mathrm{K}$. We are given the transformation

$$q = \sqrt{\frac{2P}{m\omega}}\,\sin Q, \quad p = \sqrt{2m\omega P}\,\cos Q$$

(a) Show that it is canonical. (b) Find the generating function $F(q, Q)$. (c) Write down the new Hamiltonian and solve the motion. (d) Find the amplitude and the area enclosed by the phase trajectory; compare it with the Planck constant.

**Podatki:** $m = 3.24 \cdot 10^{-25}\,\mathrm{kg}$, $\nu = 150\,\mathrm{kHz}$, $T_s = 300\,\mathrm{K}$, $k_B = 1.381 \cdot 10^{-23}\,\mathrm{J/K}$, $h_P = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$
**Iščemo:** the proof, $F$, $K(Q, P)$, $q(t)$, the amplitude $q_m$, the area $S_f$

:::formula
$\{q, p\}$ with respect to $Q, P$ equal to $1$; $\quad p = \dfrac{\partial F}{\partial q}$, $\quad P = -\dfrac{\partial F}{\partial Q}$
:::

**Rešitev:**

1. (a) It is enough to check the inverse map, since its bracket is the reciprocal of the required one. We denote $q = \alpha\sqrt P\sin Q$, $p = \beta\sqrt P\cos Q$, where $\alpha\beta = \sqrt{\frac{2}{m\omega}}\sqrt{2m\omega} = 2$.
2. $\frac{\partial q}{\partial Q}\frac{\partial p}{\partial P} - \frac{\partial q}{\partial P}\frac{\partial p}{\partial Q} = \alpha\beta\left(\frac{1}{2}\cos^2Q + \frac{1}{2}\sin^2Q\right) = 1$. The transformation is canonical.
3. (b) We divide the equations: $p = m\omega q\cot Q$. Since $p = \frac{\partial F}{\partial q}$, we have $F = \frac{1}{2}m\omega q^2\cot Q$.
4. The second relation: $-\frac{\partial F}{\partial Q} = \frac{m\omega q^2}{2\sin^2Q}$, which is indeed $P$. The relations hold where $\sin Q$ is not zero.
5. (c) $F$ does not contain time, so $K = H$. We substitute: $\frac{p^2}{2m} + \frac{1}{2}m\omega^2q^2 = \omega P\cos^2Q + \omega P\sin^2Q$, so
   $$K = \omega P$$
6. $Q$ is cyclic: $P = E/\omega$ is constant, $\dot Q = \frac{\partial K}{\partial P} = \omega$. The solution is $q = \sqrt{\frac{2E}{m\omega^2}}\sin(\omega t + Q_0)$. We did not solve a second-order differential equation.
7. (d) $\omega = 2\pi \cdot 1.50 \cdot 10^5 \approx 9.425 \cdot 10^5$ (in $\mathrm{s^{-1}}$), $E = 1.381 \cdot 10^{-23} \cdot 300 \approx 4.14 \cdot 10^{-21}$ (in $\mathrm{J}$).
8. The maximum speed is $\sqrt{\dfrac{2E}{m}} = \sqrt{\dfrac{2 \cdot 4.143 \cdot 10^{-21}}{3.24 \cdot 10^{-25}}} \approx 160$ (in $\mathrm{m/s}$), and the amplitude is $q_m = \dfrac{160}{9.425 \cdot 10^5} \approx 1.7 \cdot 10^{-4}$ (in metres).
9. The trajectory is an ellipse with semi-axes $q_m$ and $p_m = m\omega q_m$, and its area is $S_f = \pi q_mp_m = 2\pi E/\omega = 2\pi P$. Numerically: $2\pi \cdot 4.143 \cdot 10^{-21}/(9.425 \cdot 10^5) \approx 2.76 \cdot 10^{-26}$ (in $\mathrm{J\,s}$).
10. Answer: the ion oscillates with an amplitude of $0.17\,\mathrm{mm}$. The enclosed area is approximately $4.2 \cdot 10^7$ times larger than the Planck constant, so the classical description is sufficient here.

### Example 4: your turn – the spot on the tumour and the way to it

The beam from the introduction has at its narrowest point an ellipse with semi-axes $2.0\,\mathrm{mm}$ and $5.0\,\mathrm{mrad}$. Lenses map it to an ellipse that at the new narrowest point has a semi-axis of $0.5\,\mathrm{mm}$ in the position direction. How wide is the beam $1.0\,\mathrm{m}$ after each of the two narrowest points if it flies freely there?

**Podatki:** $x_m = 2.0\,\mathrm{mm}$, $x_m' = 5.0\,\mathrm{mrad}$; new $x_m = 0.5\,\mathrm{mm}$; $d = 1.0\,\mathrm{m}$
**Iščemo:** the half-widths at a distance $d$

:::formula
free flight: $x_2 = x_1 + d\,x'$, $\quad x'$ stays the same
:::

**Rešitev:**

1. We write the points on the edge of the ellipse as $x = x_m\cos\beta$, $x' = x_m'\sin\beta$.
2. After free flight the position is $x_m\cos\beta + d\,x_m'\sin\beta$. The largest value of the expression $a\cos\beta + b\sin\beta$ is $\sqrt{a^2 + b^2}$.
3. Continue on your own: for the new narrowest point first find the angle from the conserved area.

:::premisli
A proton beam has at its narrowest point a half-width of $2.0\,\mathrm{mm}$ and a half-angle of $5.0\,\mathrm{mrad}$. In the phase plane it is an ellipse; lenses map it to an ellipse and create a second narrowest point with a half-width of $0.5\,\mathrm{mm}$. What is the half-width $1.0\,\mathrm{m}$ after each of them in free flight?
---
First point: $\sqrt{2.0^2 + 5.0^2} \approx 5.4\,\mathrm{mm}$, since $5.0\,\mathrm{mrad}$ over one metre means $5.0\,\mathrm{mm}$. The second point has the angle $2.0 \cdot 5.0/0.5 = 20\,\mathrm{mrad}$, so the width is $\sqrt{0.5^2 + 20^2} \approx 20\,\mathrm{mm}$. The sharper spot spreads four times faster beyond the target. We treated the beam without scattering in tissue.
:::

## Pogoste napake

- **Velocities left in $H$.** If for the pendulum you differentiate $\frac{1}{2}ml^2\dot\theta^2 - mgl\cos\theta$ with respect to $p$, you get zero. First express $\dot\theta = \frac{p}{ml^2}$ and only then differentiate.
- **“$H$ is the energy.”** This is a conclusion that comes with conditions. In the rotating tube $H = T - m\omega^2r^2$; there $H$ is conserved, not $T$.
- **“$H$ is conserved, so it is the energy.”** This direction is not true either. You check conservation with the derivative $\frac{\partial H}{\partial t}$, and equality with $T + V$ with the constraints.
- **Momentum is $m\mathbf v$.** In a magnetic field $\mathbf p = m\mathbf v + e\mathbf A$. A constant $p_y$ does not imply a constant $\dot y$.
- **“Liouville forbids a narrower beam.”** What is conserved is the area of the cloud, not its width. You may narrow the beam if you accept a larger spread of directions.

## Povzetek

- **The Hamiltonian** is the Legendre transformation of $L$, expressed in terms of the momenta:

$$H(q, p, t) = \sum_jp_j\dot q_j - L$$

- **Canonical equations:**

$$\dot q_j = \frac{\partial H}{\partial p_j}$$

$$\dot p_j = -\frac{\partial H}{\partial q_j}$$

- **Phase space:** a point is the complete state; for $H$ without time the trajectories do not intersect.
- **Conservation:** $H$ is constant if it does not contain time. Whether it equals $T + V$ is a different question.
- **The Poisson bracket** measures how a quantity changes:

$$\frac{\mathrm df}{\mathrm dt} = \{f, H\} + \frac{\partial f}{\partial t}$$

- **Liouville:** the volume of a cloud of states in phase space is conserved.
- **A canonical transformation** preserves the brackets; $K = H + \frac{\partial F}{\partial t}$.
- **A charge in a field:** $\mathbf p = m\mathbf v + e\mathbf A$.

## Za izpit

You must be able to state:

- the definition of the Hamiltonian and the derivation of the canonical equations with their conditions;
- when $H$ is conserved and when $H = T + V$, with counterexamples;
- the definition of the Poisson bracket, the equation for $\frac{\mathrm df}{\mathrm dt}$ with its proof, and Poisson's theorem;
- Liouville's theorem with its proof and an example where it does not hold;
- the definition of a canonical transformation, the role of the generating function and the equation for $K$;
- $H$ for a charge in an electromagnetic field and the difference between $\mathbf p$ and $m\mathbf v$.

### Task 1

A bead of mass $m = 0.020\,\mathrm{kg}$ slides without friction on a wire of shape $z = \frac{1}{2}bx^2$, $b = 5.0\,\mathrm{m^{-1}}$. A motor rotates the wire about the vertical axis $z$ with angular velocity $\omega = 5.0\,\mathrm{s^{-1}}$; $x$ is the signed distance from the axis. (a) Write down $H$ and the canonical equations. (b) At what angular velocity does the equilibrium at $x = 0$ lose its stability? (c) Calculate the period of small oscillations. (d) We release the bead at $x_0 = 0.20\,\mathrm{m}$, where it is at rest relative to the wire. With what speed does it pass through $x = 0$, and how much work does the motor do in the meantime? Take $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. (a) Since $\dot z = bx\dot x$, we have $T = \frac{1}{2}m(1 + b^2x^2)\dot x^2 + \frac{1}{2}m\omega^2x^2$ and $V = \frac{1}{2}mgbx^2$.
2. The momentum is $p = m(1 + b^2x^2)\dot x$. The Legendre transformation gives
   $$H = \frac{p^2}{2m(1 + b^2x^2)} + \tfrac{1}{2}m(gb - \omega^2)x^2$$
3. The canonical equations are $\dot x = \dfrac{p}{m(1 + b^2x^2)}$ and $\dot p = \dfrac{b^2xp^2}{m(1 + b^2x^2)^2} - m(gb - \omega^2)x$.
4. (b) The point $x = 0$, $p = 0$ is a minimum of $H$ as long as $\omega^2 < gb$. The limit is $\omega_k = \sqrt{9.81 \cdot 5.0} \approx 7.00\,\mathrm{s^{-1}}$. Above it there is a saddle at the point and the equilibrium is unstable.
5. (c) For small $x$ and $p$ we keep the quadratic terms: $H \approx \frac{p^2}{2m} + \frac{1}{2}m(gb - \omega^2)x^2$. The angular frequency is $\sqrt{49.05 - 25} = \sqrt{24.05} \approx 4.90\,\mathrm{s^{-1}}$, the period $2\pi/4.904 \approx 1.28\,\mathrm{s}$.
6. (d) $H$ does not contain time. At the start $p = 0$, so $\frac{1}{2}m\dot x^2 = \frac{1}{2}m(gb - \omega^2)x_0^2$ and $\dot x = 4.904 \cdot 0.20 \approx 0.98$ (in $\mathrm{m/s}$).
7. The energy is $T + V = H + m\omega^2x^2$. From $x_0$ to the axis it changes by $-m\omega^2x_0^2 = -0.020 \cdot 25 \cdot 0.20^2 = -0.020$ (in $\mathrm{J}$).
8. Answer: the limit is $7.0\,\mathrm{s^{-1}}$, the period $1.28\,\mathrm{s}$, the speed $0.98\,\mathrm{m/s}$. The work of the motor is $-0.020\,\mathrm{J}$: the bead drives the motor.

### Task 2

A blood pressure gauge connected to a tube responds as a damped oscillator $\ddot q + \gamma\dot q + \omega_0^2q = 0$ with $\omega_0 = 125.7\,\mathrm{s^{-1}}$ and $\gamma = 50.3\,\mathrm{s^{-1}}$ (chosen values). We are given the function

$$H = \frac{p^2}{2m}e^{-\gamma t} + \tfrac{1}{2}m\omega_0^2q^2e^{\gamma t}$$

(a) Show that it gives the correct equation of motion. (b) Is $H$ conserved? (c) Use the generating function $F_2 = qPe^{\gamma t/2}$ to find the new Hamiltonian and a conserved quantity. (d) Calculate the angular frequency of the damped oscillation. (e) In what time does the area of the cloud in the $(q, m\dot q)$ plane halve, and why does this not contradict Liouville's theorem?

**Rešitev:**

1. (a) $\dot q = \frac{p}{m}e^{-\gamma t}$, $\dot p = -m\omega_0^2qe^{\gamma t}$. We differentiate the first: $\ddot q = \frac{\dot p}{m}e^{-\gamma t} - \gamma\frac{p}{m}e^{-\gamma t} = -\omega_0^2q - \gamma\dot q$.
2. (b) In general no, because $H$ contains time. We have $H = e^{\gamma t}\left(\frac{1}{2}m\dot q^2 + \frac{1}{2}m\omega_0^2q^2\right)$, so it is not the energy of the oscillator either.
3. (c) $p = \frac{\partial F_2}{\partial q} = Pe^{\gamma t/2}$ and $Q = \frac{\partial F_2}{\partial P} = qe^{\gamma t/2}$. The additional term is $\frac{\partial F_2}{\partial t} = \frac{\gamma}{2}qPe^{\gamma t/2} = \frac{\gamma}{2}QP$.
4. We substitute $p = Pe^{\gamma t/2}$ and $q = Qe^{-\gamma t/2}$ into $H$. The exponential functions cancel:
   $$K = \frac{P^2}{2m} + \tfrac{1}{2}m\omega_0^2Q^2 + \frac{\gamma}{2}QP$$
5. $K$ does not contain time and is conserved.
6. (d) The equations are $\dot Q = \frac{P}{m} + \frac{\gamma}{2}Q$ and $\dot P = -m\omega_0^2Q - \frac{\gamma}{2}P$. We differentiate the first and substitute the second: $\ddot Q = -\left(\omega_0^2 - \frac{\gamma^2}{4}\right)Q$.
7. The angular frequency is $\sqrt{125.7^2 - 50.3^2/4} \approx 123$ (in $\mathrm{s^{-1}}$).
8. (e) Since $m\dot q = pe^{-\gamma t}$, the area in the $(q, m\dot q)$ plane equals the area in the $(q, p)$ plane multiplied by $e^{-\gamma t}$. It halves in $\ln 2/50.3 \approx 0.0138\,\mathrm{s}$.
9. Answer: Liouville's theorem holds for the canonical pairs $(q, p)$ and $(Q, P)$. The pair $(q, m\dot q)$ is not canonical here, since $\{q, m\dot q\} = e^{-\gamma t}$. The area halves in $14\,\mathrm{ms}$, and the oscillation has angular frequency $123\,\mathrm{s^{-1}}$.

### Task 3

a) From the definition of $H$ derive the canonical equations for one degree of freedom and state the condition you need. b) State precisely and prove Liouville's theorem for one degree of freedom. c) Calculate $\{\Gamma_x, \Gamma_y\}$ for $\boldsymbol\Gamma = \mathbf r \times \mathbf p$ and justify: if $\Gamma_x$ and $\Gamma_y$ are conserved, then $\Gamma_z$ is conserved. d) Justify whether this is true: “Every change of variables that preserves areas in the phase plane is canonical.”

**Rešitev:**

1. a) Condition: the relation $p = \frac{\partial L}{\partial\dot q}$ can be solved for $\dot q$. From $H = p\dot q - L$ we have $\mathrm dH = \dot q\,\mathrm dp + p\,\mathrm d\dot q - \frac{\partial L}{\partial q}\mathrm dq - p\,\mathrm d\dot q - \frac{\partial L}{\partial t}\mathrm dt$.
2. The terms with $\mathrm d\dot q$ drop out, and Lagrange's equation gives $\frac{\partial L}{\partial q} = \dot p$. Comparison with $\mathrm dH = \frac{\partial H}{\partial q}\mathrm dq + \frac{\partial H}{\partial p}\mathrm dp + \frac{\partial H}{\partial t}\mathrm dt$ gives $\dot q = \frac{\partial H}{\partial p}$ and $\dot p = -\frac{\partial H}{\partial q}$.
3. b) Let $H(q, p, t)$ be twice continuously differentiable and $D(t)$ a bounded region with a smooth boundary whose points move according to the canonical equations. Then its area is constant. The derivative of the area is the flux of the velocity through the boundary, which by Gauss's theorem equals $\iint_{D}\left(\frac{\partial\dot q}{\partial q} + \frac{\partial\dot p}{\partial p}\right)\mathrm dq\,\mathrm dp$. The integrand is a difference of mixed derivatives of $H$, so it is zero.
4. c) $\Gamma_x = yp_z - zp_y$ and $\Gamma_y = zp_x - xp_z$. The only common conjugate pair of variables is $(z, p_z)$: $\frac{\partial\Gamma_x}{\partial z}\frac{\partial\Gamma_y}{\partial p_z} - \frac{\partial\Gamma_x}{\partial p_z}\frac{\partial\Gamma_y}{\partial z} = (-p_y)(-x) - yp_x = \Gamma_z$.
5. By Poisson's theorem the bracket of conserved quantities is conserved, so $\Gamma_z$ is conserved.
6. d) Not true. The change $Q = q$, $P = -p$ preserves areas, but $\{Q, P\} = -1$. Preservation of orientation is also needed. For one degree of freedom the condition $\{Q, P\} = 1$ means both at once.

## Drugače: Na sliki

Imagine phase space as a river seen from a bridge. Each point of the surface is one possible state, and the current tells you where that state is moving. A Hamiltonian without time is like a map of heights: the current flows **along** the contour lines, not down the slope. That is why $H$ does not change during the motion.

We throw a handful of leaves on the water. The current stretches it, turns it and twists it into long strands. The area it covers stays the same, because water is not compressible. This is Liouville's theorem.

:::risba graf
opis: Contour lines of the Hamiltonian of a harmonic oscillator in the phase plane, drawn with scales for which they are circles. Three circles of radii 1, 2 and 3 around the origin correspond to energies in the ratio 1 to 4 to 9. Arrows show that the states move clockwise.
x: -4 .. 4 | 1 | position
y: -4 .. 4 | 1 | momentum
enako: da
krog: 0; 0 | 1 | modra
krog: 0; 0 | 2 | modra
krog: 0; 0 | 3 | modra debelo
puščica: -0,7; 3,3 -> 0,9; 3,3
puščica: 0,7; -3,3 -> -0,9; -3,3
podnapis: For a mass on a spring the states circulate along the contour lines
:::

For a mass on a spring the contour lines are ellipses, which we turn into circles by the choice of scales. All the states go round the centre in the same time, so the period does not depend on the amplitude. For a pendulum on a rod, orbits further from the centre need more time, and right next to the separatrix arbitrarily long. That is why the leaves there wind up into a spiral.

Damping is a drain in the middle of the river. The leaves gather around it and the area gets smaller.

## Drugače: Uporaba v stroki

**Medicine and accelerators.** The area that a beam occupies in the plane of position and angle is called the **emittance** (it is often divided by $\pi$). It is quoted as a specification of a machine, because lenses that do not mix the transverse directions and do not change the energy cannot reduce it. During acceleration the angle decreases, because the longitudinal momentum increases; what is conserved is the product with it.

**Astronomy.** The motion of the planets is calculated with methods that perform a canonical transformation in every step (**symplectic** methods). With them the energy oscillates around the correct value and usually does not drift in one direction even in very long calculations.

**Statistics.** In determining drug doses, distributions with many parameters have to be explored. The Hamiltonian Monte Carlo method adds made-up momenta to the parameters and takes long steps according to the canonical equations; because $H$ is almost conserved, a large share of these steps is accepted.

**Statistical physics.** Liouville's theorem is the reason why we take the volume in the space of positions and momenta as the measure of states, not that of positions and velocities in arbitrary coordinates.

## Drugače: Bolj natančno

**A slow change.** Let $\omega$ in Example 3 change with time. The generating function now contains time, so

$$K = \omega P + \frac{\dot\omega}{2\omega}P\sin 2Q$$

$$\dot P = -\frac{\dot\omega}{\omega}P\cos 2Q$$

If $\omega$ hardly changes during one oscillation, the right-hand side of the second equation almost cancels on average. The quantity $P = E/\omega$ is an **adiabatic invariant**: if we slowly double the frequency, the energy doubles too.

**A bridge to quantum mechanics.** Three things from this lesson return there.

- The Hamiltonian becomes an operator that determines the time evolution of the state.
- The role of the Poisson bracket is taken over by the commutator: the relation $\{x, p_x\} = 1$ corresponds to $[\hat x, \hat p_x] = i\hbar$.
- A state is no longer a point. In the phase plane it is approximately allotted an area the size of the Planck constant $h_P$. In Example 3 there are $4.2 \cdot 10^7$ such cells, which is approximately the number of quantum states with lower energy.

**Where the conditions fail.** If $p = \frac{\partial L}{\partial\dot q}$ cannot be solved, for example for an $L$ linear in the velocity, the usual Legendre transformation does not exist; Dirac's procedure for systems with constraints is needed.

## Preveri se

? The graph shows the phase trajectory of a weight of mass $0.050\,\mathrm{kg}$ on a spring. Horizontally there is the position in centimetres, vertically the momentum in $10^{-3}\,\mathrm{kg\,m/s}$. Read off the semi-axes from the graph and calculate the angular frequency in $\mathrm{s^{-1}}$.
:::risba graf
opis: The phase trajectory is an ellipse centred at the origin. It crosses the horizontal position axis at −4 and 4 centimetres, and the vertical momentum axis at −12 and 12 thousandths of a kilogram metre per second.
x: -6 .. 6 | 2 | position [cm]
y: -16 .. 16 | 4 | momentum
f: 12*sqrt(1-(x/4)^2) | modra debelo | -4 .. 4
f: -12*sqrt(1-(x/4)^2) | modra debelo | -4 .. 4
:::
= 6.0 | 0.1
~ 0.06 | You left the position in centimetres; convert it to metres.
~ 3 | You only divided the numbers from the axes and forgot the mass and the units.
~ 0.3 | You calculated $p_m/q_m$, which is $m\omega$; divide by the mass as well.
> On the ellipse $p_m = m\omega q_m$, so $\omega = \dfrac{0.012}{0.050 \cdot 0.040} = 6.0\,\mathrm{s^{-1}}$.

? An ion beam has at its narrowest point a half-width of $4.0\,\mathrm{mm}$ and a half-angle of $3.0\,\mathrm{mrad}$. The next device accepts angles up to $15\,\mathrm{mrad}$. What is the smallest half-width in millimetres you can obtain with lenses without losing ions? In the phase plane the beam is an ellipse, and lenses map it to an ellipse. They do not change the energy and do not mix the motions in the two transverse directions.
= 0.8 | 0.02
~ 20 | You inverted the ratio of the angles: a larger angle allows a narrower beam.
~ 4 | What is conserved is the area in the phase plane, not the width of the beam.
~ 12 | This is the conserved product of the width and the angle; divide it by the largest angle as well.
> The product is $4.0 \cdot 3.0 = 12\,\mathrm{mm\,mrad}$, so the smallest half-width is $12/15 = 0.8\,\mathrm{mm}$.

? The Hamiltonian of a system does not contain time and is smooth. Why can two different phase trajectories not intersect?
- Because they have different energies.
~ Two trajectories can have the same energy, for example a pendulum rotating to the left and to the right, and still they do not intersect.
- Because the area of the cloud of states is conserved.
~ This is Liouville's theorem. It does not decide whether individual trajectories cross.
+ Because a point determines the complete state, and from one state the motion continues in only one way.
- Because the momentum is a single-valued function of position.
~ At the same position the momentum can be positive or negative: a pendulum passes through its lowest point to the left and to the right.
> The canonical equations are first order, so the initial point determines the solution. At an intersection we would have two different solutions with the same start.

? A certain system has the Hamiltonian $H = \dfrac{p^2}{2m} + up$, where $u$ is a constant velocity. What is $p$ expressed in terms of the velocity $\dot q$?
- $p = m\dot q$
~ This is true if $H = \frac{p^2}{2m} + V(q)$. Calculate the velocity from $\dot q = \frac{\partial H}{\partial p}$.
+ $p = m(\dot q - u)$
- $p = m(\dot q + u)$
~ From $\dot q = \frac{p}{m} + u$ you moved $u$ across with the wrong sign.
- $p = -m\dot q$
~ The minus appears in the equation for $\dot p$, not in the equation for $\dot q$.
> The first canonical equation gives $\dot q = \frac{p}{m} + u$. The generalised momentum here is the ordinary momentum relative to an observer moving with velocity $u$.

? For which of these systems does the area of the cloud of states in the $(q, m\dot q)$ plane decrease with time?
- For weights on springs whose stiffness an observer slowly changes.
~ Here $H$ contains time and the energy changes, but Liouville's theorem does not forbid time.
- For protons flying straight ahead in empty space.
~ The cloud tilts and lengthens, but its area stays the same.
+ For headphone membranes that die away after the same impulse because of air resistance.
- For pendulums that rotate over the top.
~ The trajectories are not closed, but the forces have a potential; the area is conserved.
> Resistance proportional to velocity makes the divergence of the flow negative. All the states approach rest, and the cloud shrinks towards a single point.

:::simboli
H | Hamiltonian | H = \sum_jp_j\dot q_j - L | J | expressed in terms of positions and momenta
L | Lagrangian | L = T - V | J
T | kinetic energy | | J
V | potential energy | | J
E | energy, the value of $H$ on the trajectory | | J
K | new Hamiltonian | K = H + \frac{\partial F}{\partial t} | J
n | number of degrees of freedom | | –
j, k | index numbers of the coordinates | | –
q, q_j | generalised coordinate | | | a length, an angle or something else
p, p_j | generalised momentum | p_j = \frac{\partial L}{\partial\dot q_j} |
\dot q, \dot q_j | generalised velocity | \dot q_j = \frac{\partial H}{\partial p_j} |
\dot p_j | time derivative of the momentum | \dot p_j = -\frac{\partial H}{\partial q_j} |
Q, Q_j | new coordinate | |
P, P_j | new momentum | |
\dot Q_j | time derivative of the new coordinate | \dot Q_j = \frac{\partial K}{\partial P_j} |
\dot P | time derivative of the new momentum | |
F | generating function of the old and new coordinates | | J\,s
F_2 | generating function of the old coordinates and new momenta | | J\,s
f, g | quantities that depend on the state and time | | | for the pendulum $g$ is the acceleration due to gravity
t | time | | s
m | mass | | kg
l | length of the pendulum | | m
\theta | angle from the vertical | | rad
\omega | angular frequency or angular velocity | | s^{-1}
\dot\omega | rate of change of the angular frequency | | s^{-2}
\omega_c | angular velocity of circulation in the magnetic field | \omega_c = \frac{\lvert e\rvert B}{m} | s^{-1}
\omega_0 | angular frequency without damping | | s^{-1}
\nu | frequency | \nu = \frac{\omega}{2\pi} | Hz
\gamma | damping coefficient | | s^{-1}
r | distance from the axis | | m
\dot r | velocity relative to the tube | | m/s
r_i | position vector of body $i$ | | m
\Gamma | angular momentum | \boldsymbol\Gamma = \mathbf r \times \mathbf p | kg\,m^2/s
e | charge of the particle | | A\,s | it can be negative
\phi | electric potential | | V
A | vector potential | | V\,s/m
B | magnetic flux density | | T
v | velocity of the particle | | m/s
x | position of the particle transverse to the beam, in Task 1 the distance from the axis | | m
x_0 | coordinate of the centre of the circle | x_0 = \frac{p_y}{eB} | m
p_x, p_y | components of the generalised momentum | | kg\,m/s
x' | angle of the direction relative to the beam axis | | rad
x_1, x_2 | positions before and after free flight | | m
d | distance of free flight | | m | in $\mathrm dt$: the symbol for differentiation
b | curvature of the wire | | m^{-1}
:::

<<RACUN
vrednost: 3000*2*pi/60 | 314.16
vrednost: 100*pi*sqrt(0.1^2-0.05^2) | 27.207
vrednost: acosh(2)/(100*pi) | 0.004192
vrednost: 0.0001*(100*pi)^2*0.0075 | 0.07402
vrednost: 1.602*1.2/1.6744 | 1.1481
vrednost: 1.602*1.2*10^8/1.6744/(2*pi)/10^6 | 18.273
vrednost: sqrt(2*1.6744*1.762*10) | 7.6815
vrednost: sqrt(2*1.6744*1.7622*0.1)/(1.602*1.2) | 0.39960
odvod: m*w*q^2*cot(Q)/2 | q | m*w*q*cot(Q)
odvod: m*w*q^2*cot(Q)/2 | Q | -m*w*q^2/(2*sin(Q)^2)
vrednost: 2*pi*0.15 | 0.94248
vrednost: 1.381*300/100 | 4.143
vrednost: sqrt(2*4.143*10^4/3.24) | 159.92
vrednost: sqrt(2*4.143/3.24)/0.9425 | 1.6967
vrednost: 2*pi*4.143/0.9425 | 27.62
vrednost: 2.762*10/6.626 | 4.168
enako: 2*5/0.5 | 20
enako: 2*0.5*2*5 | 10
vrednost: 10*pi | 31.416
vrednost: 100*11/938.8 | 1.172
vrednost: sqrt(2^2+5^2) | 5.385
vrednost: sqrt(0.5^2+20^2) | 20.006
vrednost: sqrt(9.81*5) | 7.0036
vrednost: sqrt(9.81*5-25) | 4.9041
vrednost: 2*pi/sqrt(9.81*5-25) | 1.2812
vrednost: 0.2*sqrt(9.81*5-25) | 0.98082
enako: 0.02*25*0.2^2 | 0.02
vrednost: sqrt(125.7^2-50.3^2/4) | 123.16
vrednost: log(2)/50.3 | 0.01378
enako: 0.012/(0.05*0.04) | 6
enako: 4*3/15 | 0.8
>>
