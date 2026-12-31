---
izvirnik: 0a90387bc8c0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a calculator and add up $1 - x^2 + x^4 - x^6 + \dots$ For $|x| < 1$ this is a geometric series with the sum $\frac{1}{1 + x^2}$. At $x = 0.5$ the partial sums quickly settle at $0.8$. At $x = 2$, however, you get $1, -3, 13, -51, \dots$, although the value of the function there is a perfectly ordinary $0.2$.

Draw the graph of $\frac{1}{1 + x^2}$: a smooth hill without a hole, without a jump, without a pole. So what happens at $x = 1$ to make the series fail? Try to find the culprit before you read on.

You will not find it on the real axis. The denominator $1 + z^2$ is zero at $z = i$ and $z = -i$, which are exactly $1$ away from the origin. On the real axis the function feels points that do not lie on it.

This view pays off handsomely. The integral of the function $\frac{\cos x}{1 + x^2}$ over the whole real axis is $\frac{\pi}{e}$, although we cannot write its antiderivative with elementary functions. All the information about the integral is carried by one single number at the point $i$. With the same tool we calculate the lift on a wing, the vibration of a machine and the area of a spectral line.

## Razlaga

**1. The integral along a curve.** Let $C$ be a piecewise smooth curve given by $z(t)$, $\alpha \le t \le \beta$. Then
$$\int_C f(z)\,dz = \int_\alpha^\beta f(z(t))\,z'(t)\,dt.$$
For a closed curve we write $\oint$. A closed curve is **simple** if it does not intersect itself. The **positive** direction is the one in which the interior is on the left, that is, anticlockwise.

The most important integral is the one over the circle $z = a + re^{it}$, $0 \le t \le 2\pi$, for an integer $n$. Since $z' = ire^{it}$, we obtain
$$\oint (z - a)^n\,dz = i r^{n+1}\int_0^{2\pi} e^{i(n+1)t}\,dt.$$
For $n \ne -1$ the integral of the periodic function $e^{i(n+1)t}$ over whole periods is $0$. For $n = -1$ we integrate $1$ and obtain $2\pi i$:
$$\oint \frac{dz}{z - a} = 2\pi i.$$
Of all the integer powers only one survives, and the radius disappears.

*Hiter preizkus:* what is $\oint \frac{dz}{z^2}$ over the unit circle? ($0$, since $n = -2$.)

**2. Cauchy's theorem.** **Theorem.** If $f$ is holomorphic on a simple closed curve $C$ and everywhere in its interior, then
$$\oint_C f(z)\,dz = 0.$$

**Derivation** (for continuous $f'$). With $f = u + iv$ we have $f\,dz = (u\,dx - v\,dy) + i(v\,dx + u\,dy)$. Green's theorem gives surface integrals of the functions $-v_x - u_y$ and $u_x - v_y$. By the Cauchy–Riemann equations both are zero. $\square$

Consequence: we may move a closed curve continuously and the value of the integral does not change, as long as we do not cross a point where $f$ is not holomorphic while moving it.

*Hiter preizkus:* what is $\oint \frac{dz}{z - 3}$ over the circle $|z| = 2$? ($0$: the point $3$ lies outside.)

**3. The Laurent series.** Around a point where $f$ is not defined there is no Taylor series. Negative powers help.

**Theorem (Laurent).** Let $f$ be holomorphic on the annulus $r < |z - a| < R$, where $0 \le r < R \le \infty$. Then there
$$f(z) = \sum_{n=-\infty}^{\infty} c_n (z - a)^n.$$
The coefficients in this annulus are uniquely determined,
$$c_n = \frac{1}{2\pi i}\oint \frac{f(z)}{(z - a)^{n+1}}\,dz,$$
where we integrate over a circle around $a$ that lies in the annulus, in the positive direction. The terms with $n < 0$ are the **principal part**, the others the **regular part**.

In practice we almost never calculate the integrals for $c_n$. We use known series, most often the geometric series $\frac{1}{1 - q} = 1 + q + q^2 + \dots$ for $|q| < 1$.

Take $f(z) = \frac{1}{z(1 - z)}$ and $a = 0$. The bad points are $0$ and $1$, so we have two annuli. In the inner one, $0 < |z| < 1$, we have $q = z$:
$$f(z) = \frac1z + 1 + z + z^2 + \dots$$
In the outer one, $|z| > 1$, $|z|$ is too large, so we take out the factor $-z$ and take $q = \frac1z$:
$$f(z) = -\frac{1}{z^2}\cdot\frac{1}{1 - \frac1z} = -\frac{1}{z^2} - \frac{1}{z^3} - \dots$$
Here the same function has different series in different annuli. Always say in which one you are calculating.

:::risba skica
opis: The complex plane with the points 0 and 1, where the function is not defined. A circle of radius 1 passes through the point 1. In the inner annulus between 0 and the circle one series holds, outside the circle another.
območje: -2,3; -1,8 .. 2,5; 1,9
enota: 58
puščica: -2,2; 0 -> 2,4; 0
napis: 2,25; 0,25 | Re | sredina
puščica: 0; -1,7 -> 0; 1,8
napis: 0,3; 1,75 | Im | sredina
krog: 0; 0 | 1 | modra
točka: 0; 0 | 0 | desno pod | rdeča
točka: 1; 0 | 1 | desno pod | rdeča
napis: -0,5; 0,45 | A | sredina
napis: -1,5; 1,2 | B | sredina
podnapis: A: 0 < |z| < 1. B: |z| > 1. A different series holds in each.
:::

*Hiter preizkus:* on which annulus around $0$ that starts at $0$ does the Laurent series for $\frac{1}{z(z - 5)}$ hold? (On $0 < |z| < 5$.)

**4. Singularities.** **Definition.** A point $a$ is an **isolated singularity** if $f$ is holomorphic on $0 < |z - a| < R$ for some $R > 0$, but is not holomorphic or not defined at $a$. We read its type from the principal part of the Laurent series in this annulus right around $a$. The examples in the table have a singularity at $0$.

| type | principal part | example |
|---|---|---|
| removable | empty | $\frac{\sin z}{z}$ |
| pole of order $m$ | up to $(z-a)^{-m}$ | $\frac{\cos z}{z^2}$ |
| essential | infinite | $e^{1/z}$ |

For a pole of order $m$ we have $c_{-m} \ne 0$, and all the coefficients with a lower index are $0$. In the example $m = 2$.

We repair a removable singularity by assigning the function the value $c_0$ at $a$. At a pole $|f(z)| \to \infty$. At an essential singularity there is no limit, not even an infinite one: $e^{1/z}$ tends to $\infty$ if we approach zero along the positive real axis, and to $0$ if along the negative one.

:::premisli
A student says that $\frac{e^z - 1}{z^3}$ has a pole of order three at $0$, because there is $z^3$ in the denominator. What has he overlooked, and what is the order of the pole really?
---
The numerator is also zero at $0$: $e^z - 1 = z + \frac{z^2}{2} + \frac{z^3}{6} + \dots$ After division what remains is $\frac{1}{z^2} + \frac{1}{2z} + \frac16 + \dots$ The pole is of order two. The order of the zero in the numerator is subtracted from the order of the zero in the denominator.
:::

**5. The residue.** **Definition.** The residue of the function $f$ at an isolated singularity $a$ is the coefficient of $\frac{1}{z - a}$ in the Laurent series on $0 < |z - a| < R$:
$$\operatorname{Res}(f, a) = c_{-1}.$$
This is the only term that survives integration over a small circle around $a$. The integral is therefore $2\pi i\,c_{-1}$.

We calculate it according to the type of singularity.

- **Pole of order 1:** $\operatorname{Res}(f, a) = \lim_{z \to a}(z - a)f(z)$.
- **Quotient** $f = \frac{p}{q}$, where $p$ and $q$ are holomorphic at $a$, $q(a) = 0$ and $q'(a) \ne 0$: $\operatorname{Res}(f, a) = \frac{p(a)}{q'(a)}$.
- **Pole of order $m$:**
$$\operatorname{Res}(f, a) = \lim_{z \to a}\frac{g^{(m-1)}(z)}{(m-1)!}, \qquad g(z) = (z - a)^m f(z).$$
- **Essential singularity:** we expand into a series and read off $c_{-1}$.

**Derivation** of the last formula for a pole: $(z-a)^m f(z) = c_{-m} + c_{-m+1}(z-a) + \dots + c_{-1}(z-a)^{m-1} + \dots$ After $m - 1$ differentiations the first terms disappear, $c_{-1}$ gets the factor $(m-1)!$, and the higher terms tend to $0$ in the limit. The formula for a quotient follows from $\frac{(z-a)\,p(z)}{q(z) - q(a)} \to \frac{p(a)}{q'(a)}$.

*Hiter preizkus:* what is the residue of $\frac{1}{z^2 + 1}$ at $i$? ($\frac{1}{2i} = -\frac{i}{2}$.)

**6. The residue theorem.** **Theorem.** Let $C$ be a simple closed piecewise smooth curve traversed in the positive direction. Let $f$ be holomorphic on $C$ and in its interior, except at finitely many singularities $a_1, \dots, a_N$ in the interior. Then
$$\oint_C f(z)\,dz = 2\pi i\sum_{k=1}^{N}\operatorname{Res}(f, a_k).$$

**Proof.** Around each $a_k$ we draw a circle $C_k$ so small that all of them lie in the interior of $C$ and their discs do not intersect. Between $C$ and the circles $f$ is holomorphic. We divide this region by cuts into parts without holes and apply Cauchy's theorem to each. We go along each cut twice in opposite directions, so the contributions cancel. What remains is
$$\oint_C f\,dz = \sum_{k=1}^{N}\oint_{C_k} f\,dz.$$
On $C_k$ we integrate the Laurent series term by term, which is allowed because it converges uniformly on the circle. By point 1, what remains is $2\pi i\operatorname{Res}(f, a_k)$. $\square$

Test the theorem on the picture. The function $w(z) = \frac{5z - 7}{i(z - 1)(z - 2)}$ has the poles $1$ and $2$ with the residues $\frac2i$ and $\frac3i$ (the calculation is in Example 1). The path is a rubber band, the poles are nails. First predict what will happen to the integral, then stretch the band upwards and downwards without crossing a nail. Then predict what the integral around both poles will be, and pull the right handle past the pole $2$. Finally press “Only around 2” and stretch the band upwards again.

:::skica gumica-in-poli/gumica
opis: Interactive sketch. The closed path is a rubber band around nails, the poles 1 and 2 with residues 2/i and 3/i. At the start it is a circle of radius 1.5 around 0: it encloses only pole 1 and the integral is 4π. The student drags four handles on the band or moves the whole band. The shape and the length change, but the integral stays the same until the band crosses a pole: around both poles it is 10π, around pole 2 alone 6π, without poles 0. A graph shows how the integral accumulates along the path.
:::

The shape of the band affects only where along the path the integral accumulates, not the final value. When it encloses the pole $2$ as well, the value increases by $2\pi i\cdot\frac3i = 6\pi$.

:::premisli
The integral $\oint \frac{dz}{z^2 + 1}$ over the circle $|z| = 2$ is $0$. Does it follow that the function is holomorphic in the disc? Calculate the residues at both poles.
---
It does not. In the disc there are the poles $i$ and $-i$ with the residues $\frac{1}{2i}$ and $-\frac{1}{2i}$. Their sum is $0$, so the contributions cancel. Cauchy's theorem does not hold in the opposite direction if you check only one curve. Over a circle that encloses only $i$ you would get $\pi$.
:::

**7. Real integrals.** We complete a real integral to a closed path in the complex plane. For an integral over the whole axis we take the line segment $[-M, M]$ and above it the semicircle $z = Me^{it}$, $0 \le t \le \pi$, which we call the **arc**.

:::risba skica
opis: A closed path in the upper half-plane. From the point −M to M it runs along the real axis, then along a semicircle back to −M. In the interior is the pole i, below the axis is the pole −i, which the path does not enclose.
območje: -2,6; -1,5 .. 2,6; 2,6
enota: 58
puščica: -2,5; 0 -> 2,5; 0
puščica: 0; -1,4 -> 0; 2,5
črta: -2; 0 -> 2; 0 | modra debelo
črta: 2; 0 -> 1,989; 0,209 -> 1,956; 0,416 -> 1,902; 0,618 -> 1,827; 0,813 -> 1,732; 1 -> 1,618; 1,176 -> 1,486; 1,338 -> 1,338; 1,486 -> 1,176; 1,618 -> 1; 1,732 -> 0,813; 1,827 -> 0,618; 1,902 -> 0,416; 1,956 -> 0,209; 1,989 -> 0; 2 -> -0,209; 1,989 -> -0,416; 1,956 -> -0,618; 1,902 -> -0,813; 1,827 -> -1; 1,732 -> -1,176; 1,618 -> -1,338; 1,486 -> -1,486; 1,338 -> -1,618; 1,176 -> -1,732; 1 -> -1,827; 0,813 -> -1,902; 0,618 -> -1,956; 0,416 -> -1,989; 0,209 -> -2; 0 | modra debelo
puščica: 1,486; 1,338 -> 1,338; 1,486 | | desno | modra
puščica: -1,3; 0 -> -0,8; 0 | | nad | modra
točka: 0; 1 | i | desno | rdeča
točka: 0; -1 | −i | desno | rdeča
napis: -2; -0,3 | −M | sredina
napis: 2; -0,3 | M | sredina
podnapis: The path encloses only the poles in the upper half-plane.
:::

**Theorem.** Let $P$ and $Q$ be polynomials without common zeros, $\deg Q \ge \deg P + 2$, and let $Q$ have no real zeros. Then
$$\int_{-\infty}^{\infty}\frac{P(x)}{Q(x)}\,dx = 2\pi i\sum_{\operatorname{Im} a_k > 0}\operatorname{Res}\left(\frac{P}{Q}, a_k\right).$$

**Proof.** For sufficiently large $M$ the path encloses all the poles of the upper half-plane. On the arc $\left|\frac{P}{Q}\right| \le \frac{K}{M^2}$ for some constant $K$, and the length of the arc is $\pi M$. The contribution of the arc is therefore at most $\frac{\pi K}{M}$ in absolute value, which tends to $0$. $\square$

**An integral with oscillation.** Let $Q$ again have no real zeros and let $\omega > 0$. If $\deg Q \ge \deg P + 1$, the integral
$$\int_{-\infty}^{\infty}\frac{P(x)}{Q(x)}\,e^{i\omega x}\,dx$$
is also calculated with the residues in the upper half-plane, except that they belong to the function $\frac{P}{Q}\,e^{i\omega z}$. If the difference of the degrees is at least $2$, the arc vanishes by the same estimate, because in the upper half-plane $|e^{i\omega z}| = e^{-\omega \operatorname{Im} z} \le 1$. If the difference of the degrees is $1$, a more precise estimate is needed, Jordan's lemma (“More precisely”). We obtain the integral with a cosine as the real part, provided that $P$ and $Q$ have real coefficients.

In this way we obtain the integral from the introduction. The function $\frac{e^{iz}}{1 + z^2}$ has the residue $\frac{e^{-1}}{2i}$ at $i$, so
$$\int_{-\infty}^{\infty}\frac{\cos x}{1 + x^2}\,dx = 2\pi i\cdot\frac{e^{-1}}{2i} = \frac{\pi}{e}.$$

**An integral from $0$ to $2\pi$.** With the substitution $z = e^{i\theta}$ we turn a rational function of cosine and sine into an integral over the unit circle:
$$\cos\theta = \frac12\left(z + \frac1z\right), \quad \sin\theta = \frac{1}{2i}\left(z - \frac1z\right), \quad d\theta = \frac{dz}{iz}.$$
The poles with $|z| < 1$ count, and there must be no poles on the circle itself.

*Hiter preizkus:* calculate $\int_{-\infty}^{\infty}\frac{dx}{1 + x^2}$ with the residue at $i$. ($2\pi i\cdot\frac{1}{2i} = \pi$, the same as with the arctangent.)

## Rešeni primeri

### Example 1 (easier): two vortices

In a plane flow model the complex velocity $w = v_x - i\,v_y$ (in m/s, $z$ in metres) has the form
$$w(z) = \frac{5z - 7}{i(z - 1)(z - 2)}.$$
There are vortices at the points $1$ and $2$. Calculate the circulation $\Gamma = \operatorname{Re}\oint w\,dz$ over the circles $|z| = 1.5$ and $|z| = 3$.

**Podatki:** $w(z) = \frac{5z - 7}{i(z - 1)(z - 2)}$, the circles $|z| = 1.5$ and $|z| = 3$ in the positive direction
**Iščemo:** the circulations $\Gamma_1$ and $\Gamma_2$

:::formula
$\oint_C w\,dz = 2\pi i\sum\operatorname{Res}(w, a_k)$, $\quad \operatorname{Res}(w, a) = \lim_{z \to a}(z - a)\,w(z)$
:::

**Rešitev:**

1. The poles of order one are $1$ and $2$, since the numerator is not $0$ there.
2. $\operatorname{Res}(w, 1) = \frac{5 - 7}{i(1 - 2)} = \frac{2}{i}$ and $\operatorname{Res}(w, 2) = \frac{10 - 7}{i(2 - 1)} = \frac{3}{i}$.
3. The circle $|z| = 1.5$ encloses only the pole $1$: the integral is $2\pi i\cdot\frac{2}{i} = 4\pi$.
4. The circle $|z| = 3$ encloses both: the integral is $2\pi i\cdot\frac{5}{i} = 10\pi$.
5. Answer: $\Gamma_1 = 4\pi \approx 12.6\,\mathrm{m^2/s}$ and $\Gamma_2 = 10\pi \approx 31.4\,\mathrm{m^2/s}$. The imaginary part is $0$, so there is no net flow through the circles.

### Example 2: the average distance of a comet

A comet moves along an ellipse with semi-major axis $a = 10\,\mathrm{au}$ and eccentricity $e = 0.6$. Its distance from the Sun is $r = \frac{p}{1 + e\cos\theta}$, where $p = a(1 - e^2)$ and $\theta$ is the angle from perihelion. Calculate the average of $r$ over the angle.

**Podatki:** $a = 10\,\mathrm{au}$, $e = 0.6$, $r = \frac{p}{1 + e\cos\theta}$, $p = a(1 - e^2)$
**Iščemo:** $\bar r = \frac{1}{2\pi}\int_0^{2\pi} r\,d\theta$

:::formula
$z = e^{i\theta}$, $\quad \cos\theta = \frac12\left(z + \frac1z\right)$, $\quad d\theta = \frac{dz}{iz}$
:::

**Rešitev:**

1. $p = 10 \cdot (1 - 0.36) = 6.4\,\mathrm{au}$. We need $I = \int_0^{2\pi}\frac{d\theta}{1 + 0.6\cos\theta}$.
2. After the substitution the $z$ in the denominator cancels with the $\frac1z$ from the cosine:
$$I = \oint_{|z|=1}\frac{dz}{i\,(0.3z^2 + z + 0.3)}.$$
3. The zeros of the denominator: $z = \frac{-1 \pm \sqrt{1 - 0.36}}{0.6} = \frac{-1 \pm 0.8}{0.6}$, that is $-\frac13$ and $-3$. Only $-\frac13$ is in the unit disc.
4. The residue of the function $\frac{1}{0.3z^2 + z + 0.3}$ by the formula for a quotient: the derivative of the denominator $0.6z + 1$ equals $0.8$ at $-\frac13$, so the residue is $\frac{1}{0.8} = 1.25$.
5. $I = \frac{1}{i}\cdot 2\pi i\cdot 1.25 = 2.5\pi$.
6. $\bar r = \frac{6.4 \cdot 2.5\pi}{2\pi} = 8\,\mathrm{au}$.
7. Answer: the average over the angle is $8\,\mathrm{au}$, equal to the semi-minor axis $a\sqrt{1 - e^2}$. The average over time is larger, because the comet is slower far from the Sun and spends more time there.

### Example 3 (harder): vibration of a machine

A machine on a suspension responds according to the equation $\ddot x + 2\dot x + 5x = a(t)$ (SI units). Here $x$ is the displacement of the machine relative to the base and $a$ is the acceleration of the base, which vibrates randomly; the sign of the acceleration does not affect $\sigma$. In the model the spectral density of the acceleration of the base is constant for all angular frequencies $\omega \in \mathbb{R}$, $S_0 = 4 \cdot 10^{-5}\,\mathrm{m^2/s^3}$. The mean square of the displacement is
$$\sigma^2 = S_0\int_{-\infty}^{\infty}\frac{d\omega}{(\omega^2 - 5)^2 + 4\omega^2}.$$
Calculate the root mean square displacement $\sigma$.

**Podatki:** $S_0 = 4 \cdot 10^{-5}\,\mathrm{m^2/s^3}$, denominator $Q(\omega) = (\omega^2 - 5)^2 + 4\omega^2$
**Iščemo:** the integral $I$ and $\sigma = \sqrt{S_0 I}$

:::formula
$I = 2\pi i\sum_{\operatorname{Im} a_k > 0}\operatorname{Res}\left(\frac1Q, a_k\right)$, $\quad \operatorname{Res}\left(\frac1Q, a\right) = \frac{1}{Q'(a)}$
:::

**Rešitev:**

1. We factorise: $Q = (\omega^2 - 5 - 2i\omega)(\omega^2 - 5 + 2i\omega)$. The first factor is $0$ at $\omega = i \pm 2$, the second at $\omega = -i \pm 2$.
2. There are no real zeros, the degree of the denominator is $4$ and that of the numerator $0$. The conditions of the theorem are satisfied.
3. In the upper half-plane are $2 + i$ and $-2 + i$, both poles of order one.
4. $Q = \omega^4 - 6\omega^2 + 25$, so $Q' = 4\omega(\omega^2 - 3)$.
5. At $\omega = 2 + i$ we have $\omega^2 = 3 + 4i$, so $Q' = 4(2 + i)\cdot 4i = 16(-1 + 2i)$. The residue is $\frac{1}{16(-1 + 2i)} = \frac{-1 - 2i}{80}$.
6. At $\omega = -2 + i$ we have $\omega^2 = 3 - 4i$, so $Q' = 4(-2 + i)\cdot(-4i) = 16(1 + 2i)$. The residue is $\frac{1 - 2i}{80}$.
7. The sum of the residues is $-\frac{4i}{80} = -\frac{i}{20}$. The real parts have cancelled. Do the last two steps yourself.

:::premisli
Let $I = \int_{-\infty}^{\infty}\frac{d\omega}{(\omega^2 - 5)^2 + 4\omega^2}$. The sum of the residues of the integrand in the upper half-plane is $-\frac{i}{20}$. First say whether $I$ can be negative or complex. Then calculate $I$ and the root mean square displacement of the machine $\sigma = \sqrt{S_0 I}$ at $S_0 = 4 \cdot 10^{-5}\,\mathrm{m^2/s^3}$.
---
$I = 2\pi i\cdot\left(-\frac{i}{20}\right) = \frac{\pi}{10} \approx 0.314$. It must be real and positive, because the integrand is real and positive on the real axis. Then $\sigma^2 = 4 \cdot 10^{-5}\cdot 0.314 \approx 1.26 \cdot 10^{-5}\,\mathrm{m^2}$ and $\sigma \approx 3.5 \cdot 10^{-3}\,\mathrm{m} = 3.5\,\mathrm{mm}$.
:::

## Pogoste napake

- **Counting poles that the curve does not enclose.** For $\frac{1}{1 + x^2}$ the sum of the residues over both poles gives $0$, which is impossible for a positive function. Remedy: first draw the path and mark the poles in its interior.
- **The order of a pole from the denominator alone.** $\frac{\sin z}{z}$ has no pole at $0$, because the numerator is also $0$. Remedy: expand the numerator or compare the orders of the zeros.
- **A residue from the wrong annulus.** In the series for $\frac{1}{z(1-z)}$ on $|z| > 1$ there is no term $\frac1z$, but the residue at $0$ is $1$. Remedy: for the residue at $a$, the series right around $a$ applies.
- **A cosine in the upper half-plane.** There $\cos z$ grows as $e^{\operatorname{Im} z}$, so the arc does not vanish. Remedy: calculate with $e^{iz}$ and take the real part at the end.
- **A forgotten factor or direction.** The sum of the residues is not yet the integral, $2\pi i$ is missing. If the curve is traversed clockwise, the sign changes as well.

## Povzetek

- A **Laurent series** on an annulus has negative powers too; in another annulus it can be different.
- An **isolated singularity** is removable (no principal part), a pole of order $m$ or essential (an infinite principal part).
- The **residue** is the coefficient $c_{-1}$ in the series right around the singularity.
- At a pole of order one of $f = \frac pq$ with $q'(a) \ne 0$,

$$\operatorname{Res}(f, a) = \frac{p(a)}{q'(a)}$$

- **Residue theorem** (positive direction, singularities only in the interior):

$$\oint_C f(z)\,dz = 2\pi i\sum_{k=1}^{N}\operatorname{Res}(f, a_k)$$

- **An integral over the real axis** of a rational function without real poles: a semicircle and the upper poles, if $\deg Q \ge \deg P + 2$.
- **With a cosine** calculate via $e^{i\omega z}$, $\omega > 0$; **from $0$ to $2\pi$** use $z = e^{i\theta}$.

## Za izpit

You must be able to give:
- the calculation of $\oint (z - a)^n\,dz$ and why only $n = -1$ remains;
- the theorem on the Laurent series: annulus, uniqueness, the formula for $c_n$;
- the definitions of an isolated singularity, of its three types and of the order of a pole, with examples;
- the definition of the residue and the derivation of the formula for a pole of order $m$;
- the residue theorem with all its assumptions and its proof;
- the estimate on the semicircle that justifies the calculation of the integral of a rational function.

### Task 1

A rotating vertical cylinder (a Flettner rotor) propels a ship using a crosswind. In a model of incompressible flow without viscosity, the complex velocity outside a cylinder of radius $R$ has the form
$$w(z) = U - \frac{UR^2}{z^2} + \frac{\Gamma}{2\pi i\,z}.$$
By the Blasius formula the force per metre of height is $F_x - i\,F_y = \frac{i\rho}{2}\oint w^2\,dz$, over the circle $|z| = R$ in the positive direction. (a) Determine the type of singularity of $w^2$ at $0$ and the residue. (b) Derive the force. (c) Calculate it for $U = 10\,\mathrm{m/s}$, $\rho = 1.2\,\mathrm{kg/m^3}$, $\Gamma = -150\,\mathrm{m^2/s}$ (clockwise rotation) and a height of $20\,\mathrm{m}$.

**Rešitev:**

1. (a) Let us denote $B = \frac{\Gamma}{2\pi i}$. Then $w = U + \frac{B}{z} - \frac{UR^2}{z^2}$.
2. We square: the lowest power is $\frac{U^2R^4}{z^4}$, so for $U \ne 0$ the function $w^2$ has a pole of order four at $0$.
3. The expression is already a finite Laurent series. The term $\frac1z$ arises only from the product of $U$ and $\frac Bz$, twice. The residue is $2UB = \frac{U\Gamma}{\pi i}$. The formula with the third derivative would give the same, but with more work.
4. (b) $\oint w^2\,dz = 2\pi i\cdot\frac{U\Gamma}{\pi i} = 2U\Gamma$.
5. $F_x - iF_y = \frac{i\rho}{2}\cdot 2U\Gamma = i\rho U\Gamma$. Comparing the parts: $F_x = 0$ and $F_y = -\rho U\Gamma$.
6. There is no radius in the result, and in this model there is no drag in the direction of the wind either.
7. (c) $F_y = -1.2 \cdot 10 \cdot (-150) = 1800\,\mathrm{N/m}$.
8. For a height of $20\,\mathrm{m}$: $1800 \cdot 20 = 36000\,\mathrm{N} = 36\,\mathrm{kN}$, perpendicular to the wind.
9. Answer: the ideal model predicts $36\,\mathrm{kN}$. It neglects viscosity and the flow over the ends of the cylinder, so this is only an estimate, and the actual force is usually smaller.

### Task 2

(a) State the residue theorem precisely and prove it with the help of Cauchy's theorem. (b) On $|z| > 1$ a fellow student expands $\frac{1}{z(1 - z)} = -\frac{1}{z^2} - \frac{1}{z^3} - \dots$ and concludes: “There is no term $\frac1z$, so $\operatorname{Res}(f, 0) = 0$.” Justify what is wrong and what his series really tells him. (c) Calculate $\oint_{|z|=1} z^2 e^{1/z}\,dz$ and explain why the formula for a pole fails here.

**Rešitev:**

1. (a) Theorem: $C$ is a simple closed piecewise smooth curve in the positive direction; $f$ is holomorphic on $C$ and in the interior, except at finitely many points $a_1, \dots, a_N$ of the interior. Then $\oint_C f\,dz = 2\pi i\sum\operatorname{Res}(f, a_k)$.
2. Proof: around $a_k$ we choose small separate circles $C_k$ inside $C$. We divide the region between them and $C$ by cuts into parts without holes, and on each the integral is $0$. The contributions of the cuts cancel, so $\oint_C f\,dz = \sum\oint_{C_k} f\,dz$.
3. On $C_k$ we have $f = \sum c_n(z - a_k)^n$, the convergence is uniform, so we integrate term by term. Since $\oint(z - a_k)^n dz = 0$ for $n \ne -1$ and $2\pi i$ for $n = -1$, we have $\oint_{C_k} f\,dz = 2\pi i\operatorname{Res}(f, a_k)$. $\square$
4. (b) The residue at $0$ is a coefficient of the series on $0 < |z| < 1$. There $f = \frac1z + 1 + z + \dots$, so $\operatorname{Res}(f, 0) = 1$.
5. The absent term on $|z| > 1$ tells us that $\oint f\,dz = 0$ over circles with radius greater than $1$. These enclose both poles: $\operatorname{Res}(f, 0) + \operatorname{Res}(f, 1) = 1 + (-1) = 0$. The second residue is $\frac{1}{1 - 2z}$ at $z = 1$, that is $-1$.
6. (c) $z^2 e^{1/z} = z^2 + z + \frac{1}{2!} + \frac{1}{3!\,z} + \frac{1}{4!\,z^2} + \dots$ The residue is $\frac{1}{3!} = \frac16$.
7. The integral is $2\pi i\cdot\frac16 = \frac{\pi i}{3}$.
8. The principal part is infinite, so the singularity is essential. No power $z^m$ removes it, so the order $m$ required by the formula for a pole does not exist.

### Task 3

For a wind farm we describe the fluctuation of the power around its average with a simplified spectrum $S(\omega) = \frac{S_0}{(1 + \omega^2)^2}$, where $\omega$ is the angular frequency in units of $\mathrm{rad/s}$, $S_0 > 0$. The autocorrelation at a lag $t$ (in seconds) is
$$R(t) = \int_{-\infty}^{\infty} S(\omega)\cos(\omega t)\,d\omega.$$
(a) Calculate $R(t)$ for $t \ge 0$ and justify why the arc does not contribute. (b) By what percentage is $R(2)$ smaller than $R(0)$? (c) What is $R(t)$ for $t < 0$?

**Rešitev:**

1. (a) Since $S$ is real, $R(t) = \operatorname{Re}\int S(\omega)e^{i\omega t}\,d\omega$. In the upper half-plane $f(z) = \frac{e^{izt}}{(1 + z^2)^2}$ has a single pole, $z = i$, of order two.
2. An arc of radius $M > 1$: for $t \ge 0$ we have $|e^{izt}| = e^{-t\operatorname{Im} z} \le 1$ and $|1 + z^2| \ge M^2 - 1$. The contribution is at most $\frac{\pi M}{(M^2 - 1)^2} \to 0$.
3. The residue: $(z - i)^2 f(z) = \frac{e^{izt}}{(z + i)^2}$. The derivative with respect to $z$ is
$$\frac{it\,e^{izt}}{(z + i)^2} - \frac{2e^{izt}}{(z + i)^3}.$$
4. We substitute $z = i$: $(2i)^2 = -4$ and $(2i)^3 = -8i$. We obtain $e^{-t}\left(-\frac{it}{4} + \frac{1}{4i}\right) = -\frac{i}{4}(1 + t)e^{-t}$.
5. The integral is $2\pi i\cdot\left(-\frac i4\right)(1 + t)e^{-t} = \frac{\pi}{2}(1 + t)e^{-t}$, so
$$R(t) = \frac{\pi S_0}{2}(1 + t)e^{-t}.$$
6. (b) $\frac{R(2)}{R(0)} = 3e^{-2} \approx 0.406$. Answer: it is smaller by approximately $59\,\%$.
7. (c) Cosine is even, so $R(-t) = R(t)$. For $t < 0$ we have $R(t) = \frac{\pi S_0}{2}(1 + |t|)e^{-|t|}$. With the exponential function and the upper arc this would not work here, because for $t < 0$ the value $|e^{izt}|$ grows in the upper half-plane.

## Drugače: Na sliki

The complex plane is a wooden board, the singularities are nails, the curve is a rubber band. You can stretch and move the band as you like, the integral stays the same until the band jumps over a nail.

A band without nails shrinks to a point: the integral is $0$. If it encloses nails, you tighten it until small loops remain around the individual nails, connected by double threads. You go there and back along a thread, so a thread contributes nothing. Each loop reads the number on its nail, the residue, multiplied by $2\pi i$.

The puzzle from the beginning is in this picture too. The series for $\frac{1}{1 + z^2}$ around $0$ converges in a disc that grows until it hits the nearest nails $i$ and $-i$. The radius of convergence is therefore $1$ in all directions, along the real axis too.

## Drugače: Uporaba v stroki

**Physics.** The refractive index and the absorption of a substance are not independent: they are linked by integrals derived with residues (the Kramers–Kronig relations). For a damped pendulum the position of the pole of the response function gives the natural frequency and the damping.

**Mechanical engineering and control.** The inverse Laplace transform of a rational transfer function $H(s)$ in which the degree of the denominator is greater than the degree of the numerator is, for $t > 0$, the sum of the residues of $H(s)e^{st}$. Each pole $s_k$ contributes a term with $e^{s_k t}$. If all the poles have a negative real part, the impulse response dies out.

**Energy engineering.** For an isolated wind turbine blade profile in a plane ideal model, at a given air density and speed, the lift force depends only on the circulation, that is, on a residue, and not on the details of the shape. The shape and the angle of attack have an indirect effect, through the circulation.

**Astrophysics.** A spectral line broadened by collisions between atoms is, in the model, a Lorentzian curve. By the residue theorem its area is proportional to its height and to its width.

**Computer science.** The Fibonacci numbers are the coefficients of the Taylor series for $\frac{1}{1 - z - z^2}$ around $0$. The pole closest to the origin lies at $\frac{\sqrt5 - 1}{2} \approx 0.618$. The numbers therefore grow approximately as powers of its reciprocal $1.618$. The growth of the number of steps of an algorithm is estimated in the same way.

## Drugače: Bolj natančno

**Jordan's lemma.** Let $\omega > 0$ and let the largest value of $|g|$ on the semicircle of radius $M$ in the upper half-plane be $\mu_M$, with $\mu_M \to 0$. Then the integral of $g(z)e^{i\omega z}$ over the semicircle tends to $0$. Reason: on $[0, \frac\pi2]$ we have $\sin t \ge \frac{2t}{\pi}$, so
$$\int_0^{\pi} e^{-\omega M\sin t}\,M\,dt \le \frac{\pi}{\omega}.$$
The contribution of the arc is at most $\frac{\pi\mu_M}{\omega}$. With the exponential function $\deg Q \ge \deg P + 1$ is therefore already sufficient. If the difference of the degrees is exactly $1$, the integral converges, but not absolutely.

**A pole of order one on the real axis.** The integral does not exist in the ordinary sense, but the Cauchy principal value may exist. We go around the pole along a small semicircle. When passing above the pole, clockwise, the semicircle contributes $-\pi i\operatorname{Res}(f, a)$ in the limit, that is, half of the full circle with a negative sign. In this way we obtain $\int_{-\infty}^{\infty}\frac{\sin x}{x}\,dx = \pi$.

**The residue at infinity.** If $f$ has only finitely many singularities in $\mathbb{C}$, we introduce $\operatorname{Res}(f, \infty) = -c_{-1}$, where $c_{-1}$ is the coefficient of the series on $|z| > \varrho$ outside all the singularities. The sum of all the residues, including this one, is $0$. This saves work when a curve encloses many poles.

**Non-isolated singularities.** $\frac{1}{\sin(1/z)}$ has poles at $\frac{1}{k\pi}$, $k \ne 0$, which accumulate at $0$. The point $0$ is therefore not isolated, and we do not define a residue at it.

## Preveri se

? What is the residue of the function $f$ at an isolated singularity $a$?
- the value of the integral of $f$ over a small circle around $a$
~ This integral is $2\pi i\operatorname{Res}(f, a)$. The residue is without the factor $2\pi i$.
- the limit $\lim_{z \to a}(z - a)f(z)$ for every type of singularity
~ This holds for a pole of order one (and gives $0$ for a removable singularity). For a pole of higher order this limit is not finite.
+ the coefficient of $\frac{1}{z - a}$ in the Laurent series on the annulus $0 < |z - a| < R$
- the coefficient of $\frac{1}{z - a}$ in the Laurent series on any annulus around $a$
~ A more distant annulus has other singularities inside it, and the coefficient can be different, as for $\frac{1}{z(1-z)}$.
> The definition uses the series right around $a$. The residue is therefore a property of this one point.

? The picture shows the circle $|z| = 2$ in the positive direction and the only three singularities of the function $f$ with their residues. We write the integral over the circle as $\oint f(z)\,dz = k\pi i$. What is $k$?
:::risba skica
opis: A circle with centre 0 and radius 2. The singularity P at 1 has residue 3, the singularity Q at −1 + i has residue −0.5, the singularity S at 3 has residue 4.
območje: -2,4; -2,3 .. 4; 2,5
enota: 48
puščica: -2,3; 0 -> 3,9; 0
puščica: 0; -2,2 -> 0; 2,4
krog: 0; 0 | 2 | modra debelo
puščica: 1,5; 1,323 -> 1,323; 1,5 | | desno | modra
točka: 1; 0 | P | pod | rdeča
točka: -1; 1 | Q | levo | rdeča
točka: 3; 0 | S | pod | rdeča
napis: 1; 0,35 | 3 | sredina
napis: -1; 0,6 | −0,5 | sredina
napis: 3; 0,35 | 4 | sredina
podnapis: The number next to a point is its residue.
:::
= 5 | 0.01
~ 2.5 | This is the sum of the residues in the disc. You still have to multiply it by $2\pi i$.
~ 13 | You also added the singularity S, which lies outside the circle.
~ 7 | You overlooked the negative sign at Q.
> P and Q are inside, because $|-1 + i| = \sqrt2 < 2$. The sum is $3 - 0.5 = 2.5$, and the integral is $2\pi i\cdot 2.5 = 5\pi i$.

? A student calculates $\int_{-\infty}^{\infty}\frac{\cos x}{x^2 + 4}\,dx$: “(1) $f(z) = \frac{\cos z}{z^2 + 4}$ has the pole $2i$ in the upper half-plane. (2) The residue is $\frac{\cos 2i}{4i}$. (3) The arc vanishes, because there is $z^2$ in the denominator. (4) The integral is $\frac{\pi}{2}\cosh 2 \approx 5.9$.” Where is the mistake?
- in step 1
~ The zeros of the denominator are $\pm 2i$, and in the upper half-plane there really is only $2i$.
- in step 2
~ The formula $\frac{p(a)}{q'(a)}$ is used correctly: $q'(2i) = 4i$.
+ in step 3
> On the arc $|\cos z|$ grows approximately as $\frac12 e^{\operatorname{Im} z}$, so the arc does not vanish. With $e^{iz}$ we obtain $\frac{\pi}{2}e^{-2} \approx 0.21$. The result $5.9$ is impossible already because the integral is at most $\int\frac{dx}{x^2 + 4} = \frac\pi2$.

? Order the functions by their singularity at the point $0$: first removable, then poles of increasing order, and essential at the end.
1. $\frac{\sin z}{z}$
2. $\frac{e^z - 1}{z^2}$
3. $\frac{\cos z}{z^2}$
4. $\frac{e^z}{z^3}$
5. $e^{1/z}$
> In the second one, one zero of the numerator cancels and a pole of order one remains. The cosine and the exponential function are not $0$ at $0$, so there are poles of order two and three there. $e^{1/z}$ has an infinite principal part.

? A physicist uses the same spectrometer to measure the light of the same atomic transition from two gas samples, A and B. The gas hardly absorbs its own light, so the area of the line is proportional to the number of excited atoms. The lines have the form $L(x) = \frac{h w^2}{x^2 + w^2}$, where $x$ is the frequency offset in GHz. For A $h = 10$ and $w = 1\,\mathrm{GHz}$, for B $h = 5$ and $w = 3\,\mathrm{GHz}$. Which sample has more excited atoms?
- A, because its line is twice as high.
~ The height is not the area. Line B is three times wider.
+ B, because the area is $\pi h w$, so $15\pi$ compared with $10\pi$.
- B, and in fact $4.5$ times more, because the area is proportional to $h w^2$.
~ There is indeed $w^2$ in the numerator, but the residue at $iw$ has $2iw$ in the denominator, so one $w$ cancels.
- Both the same, because the integral over the whole axis is $\pi$ in each case.
~ You know the value $\pi$ from $\frac{1}{1 + x^2}$, where $h = w = 1$. In general it depends on the product $hw$.
> $\operatorname{Res}(L, iw) = \frac{hw^2}{2iw} = \frac{hw}{2i}$, so the area is $2\pi i\cdot\frac{hw}{2i} = \pi h w$.

<<RACUN
vrednost: 1-4+16-64 | -51
vrednost: 1/(1+0.5^2) | 0.8
integral: 1/(1+x^2) | x | -oo | oo | pi
integral: cos(x)/(1+x^2) | x | -oo | oo | pi*exp(-1)
vrednost: 4*pi | 12.6
vrednost: 10*pi | 31.4
resi: 0.3*x^2+x+0.3=0 | x | -1/3, -3
vrednost: 6.4*2.5/2 | 8
enako: (x^2-5)^2+4*x^2 | x^4-6*x^2+25
odvod: x^4-6*x^2+25 | x | 4*x*(x^2-3)
integral: 1/((x^2-5)^2+4*x^2) | x | -oo | oo | pi/10
vrednost: 1000*sqrt(4*10^-5*pi/10) | 3.5
vrednost: 1.2*10*150*20 | 36000
integral: 1/(1+x^2)^2 | x | -oo | oo | pi/2
vrednost: 3*e^(-2) | 0.406
resi: 1-x-x^2=0 | x | (-1-sqrt(5))/2, (sqrt(5)-1)/2
vrednost: 2/(sqrt(5)-1) | 1.618
vrednost: pi/2*e^(-2) | 0.21
integral: 5*9/(x^2+9) | x | -oo | oo | 15*pi
>>

:::simboli
z | complex variable | z = x + iy
i | imaginary unit | i^2 = -1
f | complex function
C | closed curve of integration | | | in the positive direction
C_k | small circle around $a_k$
\alpha, \beta | initial and final value of the parameter
t | parameter of the curve | | | in Task 3 the time lag in seconds
z' | derivative of the parametrisation
a | singularity or centre of the expansion | | | in Example 2 the semi-major axis, in Example 3 the acceleration of the base
a_k | individual singularity
r | radius of the circle | | | in the theorem the inner radius, in Example 2 the distance from the Sun
R | outer radius of the annulus | | | in Task 1 the radius of the cylinder, in Task 3 the autocorrelation
n | integer exponent
c_n | coefficient of the Laurent series | c_n = \frac{1}{2\pi i}\oint \frac{f(z)}{(z-a)^{n+1}}\,dz
c_{-1} | coefficient of $\frac{1}{z-a}$, the residue
m | order of the pole
N | number of singularities in the interior
k | index of the singularity
p | numerator of the quotient | | | in Example 2 the parameter of the ellipse
q | denominator of the quotient
P | polynomial in the numerator
Q | polynomial in the denominator
x | real variable
\omega | angular frequency | | rad/s
\theta | polar angle
e | base of the natural logarithm | | | in Example 2 the eccentricity of the ellipse
w | complex velocity | w = v_x - i\,v_y | m/s
\Gamma | circulation | | m^2/s | positive anticlockwise
U | wind speed | | m/s
\sigma | root mean square displacement | \sigma = \sqrt{S_0 I} | m
S_0 | spectral density | | m^2/s^3 | in Task 3 the factor of the power spectrum
S | spectrum of the power fluctuation
I | value of the integral
M | radius of the semicircle
g | auxiliary function | g(z) = (z - a)^m f(z) | | in Jordan's lemma the function under the integral
d | differential
:::
