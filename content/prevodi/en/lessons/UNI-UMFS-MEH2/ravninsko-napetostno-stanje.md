---
izvirnik: 3b34832f7d03
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a piece of chalk and twist it between your fingers. It does not break straight across. It breaks along a slanting helix, at roughly $45^\circ$ to the axis.

The second picture comes from the emergency department. A skier falls, the binding does not release and the ski twists the leg. On the X-ray the fracture of the shin bone winds round the bone like the thread of a screw. Orthopaedic surgeons call it a **spiral fracture**.

Chalk and bone are completely different materials. The loading, however, is the same in both cases: torsion. From torsion you know how to calculate the shear stress on the cross-section. There are no normal stresses there that would tear the material apart. So why do both break as if someone were pulling them apart, and at a slant too?

The answer hides one and the same idea: the stress at a point depends on **how we orient the plane** on which we observe it. Once you master this, you can find the direction in which the material is loaded most. That is where you predict the fracture of a bone, an implant or a machine part.

## Razlaga

**1. A tempting idea.** For axial loading you calculated $\sigma = F/A$, for torsion $\tau = T r / I_p$. So it seems that there is one stress at every point, the one from the formula. This is not true. The formula gives the stress only on the *cross-section*. If we cut the same point at a slant, we get a different stress.

**2. A correction on a bar in tension.** We pull a tendon or a bar so that the stress on the cross-section is $\sigma = 100\,\mathrm{MPa}$. In our minds we cut it at an angle $\varphi$ to the cross-section. The force is resolved into a part perpendicular to the inclined plane and a part along it. The inclined plane is also larger, by a factor of $1/\cos\varphi$. We get $\sigma_\varphi = \sigma\cos^2\varphi$ and $\lvert\tau_\varphi\rvert = \sigma\sin\varphi\cos\varphi$:

| angle $\varphi$ | $\sigma_\varphi$ [MPa] | $\lvert\tau_\varphi\rvert$ [MPa] |
|---|---|---|
| $0^\circ$ | 100 | 0 |
| $30^\circ$ | 75 | 43.3 |
| $45^\circ$ | 50 | 50 |
| $60^\circ$ | 25 | 43.3 |
| $90^\circ$ | 0 | 0 |

A bar that we are “only pulling” also has shear stresses at the same point. They are largest on the planes at $45^\circ$.

:::premisli
A bone in torsion has only shear $\tau$ on its cross-section. Predict what acts on the plane at $45^\circ$: shear, tension or both?
---
Pure tension of magnitude $\tau$, with no shear there (and compression $-\tau$ on the perpendicular plane). The table shows that pure tension hides shear at $45^\circ$. Conversely, pure shear hides tension at $45^\circ$. That is why chalk and the shin bone break along a helix.
:::

**3. Plane stress.** From the body we cut out a small square element in the $xy$ plane. On the face with normal $x$ there act a normal stress $\sigma_x$ and a shear stress $\tau_{xy}$. On the face with normal $y$ there act $\sigma_y$ and the same $\tau_{xy}$. There is no stress in the $z$ direction. Such a state is called **plane stress**.

This is how the surface of a bone, a thin tube or a vessel is loaded, because the outer face is free. Sign convention: tension is positive. $\tau_{xy} > 0$ means that on the face with the positive normal $x$ the shear points in the $+y$ direction.

**4. Stress transformation.** We rotate the element by an angle $\varphi$ anticlockwise. From the equilibrium of a wedge-shaped piece of the element it follows that

$$\sigma_\varphi = \sigma_s + \frac{\sigma_x - \sigma_y}{2}\cos 2\varphi + \tau_{xy}\sin 2\varphi$$

$$\tau_\varphi = -\frac{\sigma_x - \sigma_y}{2}\sin 2\varphi + \tau_{xy}\cos 2\varphi$$

where $\sigma_s$ is the **mean stress**:

$$\sigma_s = \frac{\sigma_x + \sigma_y}{2}$$

The formulas contain $2\varphi$, not $\varphi$. A face rotated by $90^\circ$ is again a side of the element. In the formula $2\varphi$ then increases by $180^\circ$, so the terms with $\cos 2\varphi$ and $\sin 2\varphi$ change sign. In the sum they cancel: $\sigma_\varphi + \sigma_{\varphi + 90^\circ}$ always remains $\sigma_x + \sigma_y$.

**5. Principal stresses.** During the rotation $\sigma_\varphi$ changes. Its largest and smallest values are called the **principal stresses** $\sigma_1 \ge \sigma_2$, and the corresponding directions the **principal directions**. The derivative of $\sigma_\varphi$ with respect to $\varphi$ is exactly $2\tau_\varphi$. The extremum is therefore where there is no shear: on the principal planes $\tau_\varphi = 0$.

$$\sigma_{1{,}2} = \sigma_s \pm R$$

$$R = \sqrt{\left(\frac{\sigma_x - \sigma_y}{2}\right)^2 + \tau_{xy}^2}$$

$$\tan 2\varphi_0 = \frac{2\tau_{xy}}{\sigma_x - \sigma_y}$$

The angle $\varphi_0$ tells you how far the principal direction is rotated from the $x$ axis. When $\sigma_x > \sigma_y$, this angle points to $\sigma_1$. The maximum shear stress in the $xy$ plane is $\tau_{\max} = R$. It acts on planes that are rotated by $45^\circ$ from the principal directions.

**6. Mohr's circle.** The two formulas from point 4 together describe a circle in the $(\sigma, \tau)$ plane. Draw it like this:

- the horizontal axis is $\sigma$, the vertical axis is $\tau$, positive **downwards**;
- the point $X(\sigma_x,\ \tau_{xy})$ represents the face with normal $x$, the point $Y(\sigma_y,\ -\tau_{xy})$ the face with normal $y$;
- the line segment $XY$ is a diameter; its midpoint is the centre $C$ at $\sigma_s$, the radius is $R$;
- the intersections of the circle with the $\sigma$ axis are $\sigma_1$ (right) and $\sigma_2$ (left); the lowest and the highest point are $\pm\tau_{\max}$;
- a rotation of the element by $\varphi$ is a rotation round the circle by $2\varphi$ in the same sense.

The circle is a map of all the planes through the point. You simply read the principal stresses and the maximum shear from it.

:::premisli
When twisted, chalk breaks along a helix. A ductile steel bar in the same torsion, however, shears off almost straight across. What on Mohr's circle explains the difference?
---
In pure shear Mohr's circle has its centre at the origin and radius $\tau$. The tension $\sigma_1 = \tau$ acts at $45^\circ$, while the maximum shear acts on the cross-section. Chalk and bone are brittle and weak in tension, so they break perpendicular to $\sigma_1$, along a helix. Ductile steel yields because of shear, so it shears off where the shear is largest.
:::

## Rešeni primeri

### Example 1: principal stresses in the wall of the shin bone

During walking, at a point on the front wall of the shin bone ($x$ axis along the bone) $\sigma_x = 40\,\mathrm{MPa}$, $\sigma_y = 0$ and $\tau_{xy} = 15\,\mathrm{MPa}$. Determine the principal stresses, the principal direction and the maximum shear stress.

**Podatki:** $\sigma_x = 40\,\mathrm{MPa}$, $\sigma_y = 0\,\mathrm{MPa}$, $\tau_{xy} = 15\,\mathrm{MPa}$
**Iščemo:** $\sigma_1$, $\sigma_2$, the angle $\varphi_0$ and $\tau_{\max}$

:::formula
$\sigma_{1{,}2} = \sigma_s \pm R$, $\sigma_s = \dfrac{\sigma_x + \sigma_y}{2}$

$R = \sqrt{\left(\dfrac{\sigma_x - \sigma_y}{2}\right)^2 + \tau_{xy}^2}$, $\tau_{\max} = R$

$\tan 2\varphi_0 = \dfrac{2\tau_{xy}}{\sigma_x - \sigma_y}$
:::

**Rešitev:**

1. Centre of the circle: $\sigma_s = \dfrac{40 + 0}{2} = 20\,\mathrm{MPa}$.
2. Radius: $R = \sqrt{20^2 + 15^2} = 25\,\mathrm{MPa}$, since $(40 - 0)/2 = 20$.
3. $\sigma_1 = 20 + 25 = 45\,\mathrm{MPa}$ and $\sigma_2 = 20 - 25 = -5\,\mathrm{MPa}$. The second principal stress is compressive, although neither of the given normal stresses is.
4. $\tan 2\varphi_0 = \dfrac{2 \cdot 15}{40} = 0.75$, so $2\varphi_0 \approx 36.9^\circ$ and $\varphi_0 \approx 18.4^\circ$. Because $\sigma_x > \sigma_y$, this direction belongs to $\sigma_1$.
5. $\tau_{\max} = R = 25\,\mathrm{MPa}$, on planes at $45^\circ$ to the principal directions.

Answer: $\sigma_1 = 45\,\mathrm{MPa}$ acts in the direction rotated by $18.4^\circ$ from the axis of the bone, $\sigma_2 = -5\,\mathrm{MPa}$ perpendicular to it, and the maximum shear is $25\,\mathrm{MPa}$.

### Example 2: stress on an inclined plane next to an implant

Next to a screw of a bone plate $\sigma_x = 50\,\mathrm{MPa}$, $\sigma_y = 10\,\mathrm{MPa}$ and $\tau_{xy} = -20\,\mathrm{MPa}$. What are the normal and the shear stress on the plane whose normal is rotated by $30^\circ$ anticlockwise from the $x$ axis?

**Podatki:** $\sigma_x = 50\,\mathrm{MPa}$, $\sigma_y = 10\,\mathrm{MPa}$, $\tau_{xy} = -20\,\mathrm{MPa}$, $\varphi = 30^\circ$
**Iščemo:** $\sigma_\varphi$ and $\tau_\varphi$

:::formula
$\sigma_\varphi = \sigma_s + \dfrac{\sigma_x - \sigma_y}{2}\cos 2\varphi + \tau_{xy}\sin 2\varphi$

$\tau_\varphi = -\dfrac{\sigma_x - \sigma_y}{2}\sin 2\varphi + \tau_{xy}\cos 2\varphi$
:::

**Rešitev:**

1. We prepare the parts: $\sigma_s = 30\,\mathrm{MPa}$, $\dfrac{\sigma_x - \sigma_y}{2} = 20\,\mathrm{MPa}$, $2\varphi = 60^\circ$. We double the angle because the formula requires it.
2. $\cos 60^\circ = 0.5$ and $\sin 60^\circ \approx 0.866$.
3. $\sigma_\varphi = 30 + 20 \cdot 0.5 - 20 \cdot 0.866 \approx 22.7\,\mathrm{MPa}$. The negative shear reduces the normal stress on this plane.
4. $\tau_\varphi = -20 \cdot 0.866 - 20 \cdot 0.5 \approx -27.3\,\mathrm{MPa}$.
5. Check with the sum: on the perpendicular plane $\sigma_{\varphi + 90^\circ} = 30 - 10 + 17.32 \approx 37.3\,\mathrm{MPa}$, the sum is $22.7 + 37.3 = 60\,\mathrm{MPa} = \sigma_x + \sigma_y$.

Answer: on the inclined plane the normal stress is approximately $22.7\,\mathrm{MPa}$ and the shear stress approximately $-27.3\,\mathrm{MPa}$.

### Example 3: how much twisting a compressed bone can take

The wall of the shin bone is compressed by the weight of the body: $\sigma_x = -20\,\mathrm{MPa}$, $\sigma_y = 0$. In a fall the twisting adds a shear $\tau_{xy}$. A weakened bone breaks when the principal tensile stress reaches $\sigma_1 = 50\,\mathrm{MPa}$. At what $\lvert\tau_{xy}\rvert$ does this happen? Does the compression speed up the fracture or hold it back?

**Podatki:** $\sigma_x = -20\,\mathrm{MPa}$, $\sigma_y = 0\,\mathrm{MPa}$, $\sigma_1 = 50\,\mathrm{MPa}$
**Iščemo:** $\lvert\tau_{xy}\rvert$ and a comparison with a bone without compression

:::formula
$\sigma_1 = \sigma_s + R$, $R^2 = \left(\dfrac{\sigma_x - \sigma_y}{2}\right)^2 + \tau_{xy}^2$
:::

**Rešitev:**

1. $\sigma_s = \dfrac{-20 + 0}{2} = -10\,\mathrm{MPa}$. The compression shifts the centre of the circle to the left.
2. From $\sigma_1 = \sigma_s + R$ we get $R = 50 + 10 = 60\,\mathrm{MPa}$.
3. $\tau_{xy}^2 = 60^2 - 10^2 = 3500$ (in $\mathrm{MPa}^2$), so $\lvert\tau_{xy}\rvert = \sqrt{3500} \approx 59.2\,\mathrm{MPa}$.
4. Without compression this would be pure shear with $\sigma_1 = \lvert\tau_{xy}\rvert$, and the bone would break already at $50\,\mathrm{MPa}$. The ratio is $59.2 / 50 \approx 1.18$.
5. The other principal stress and the maximum shear remain. Calculate them yourself.

:::premisli
What are $\sigma_2$ and $\tau_{\max}$ at the moment of fracture?
---
$\sigma_2 = \sigma_s - R = -10 - 60 = -70\,\mathrm{MPa}$ and $\tau_{\max} = R = 60\,\mathrm{MPa}$. So the compression holds back the tensile fracture (the bone withstands about $18\,\%$ more shear), but it increases the compressive stress and the maximum shear.
:::

## Pogoste napake

- **“The stress at a point is a single number.”** Anyone who thinks so takes $\sigma = F/A$ as the only stress. It holds only on the cross-section. On inclined planes there are other stresses, including shear. Correction: always ask on which plane.
- **“The largest normal stress is simply the larger of $\sigma_x$ and $\sigma_y$.”** When $\tau_{xy} \ne 0$, $\sigma_1$ is larger than both (in Example 1 $45 > 40$). Correction: calculate $\sigma_s + R$, do not pick the larger of the given ones.
- **The angle on the circle is the same as the angle on the element.** Anyone who measures off $\varphi$ instead of $2\varphi$ on Mohr's circle gets the wrong plane. Correction: every angle is doubled on the circle; the principal directions are perpendicular on the element, but opposite each other on the circle.
- **“The shear is largest on the principal planes.”** Exactly the opposite: the shear there is zero. The maximum shear $\tau_{\max} = R$ acts at $45^\circ$ to the principal directions.
- **“There is no normal stress in torsion.”** It is absent only on the cross-section. At $45^\circ$ the tension is equal to $\tau$, so a brittle bone breaks in a spiral.

## Povzetek

- The stress at a point depends on the plane; plane stress is described by $\sigma_x$, $\sigma_y$ and $\tau_{xy}$.
- Transformation: $\sigma_\varphi$ and $\tau_\varphi$ depend on $2\varphi$; the sum of the normal stresses on perpendicular planes is constant.
- Principal stresses: $\sigma_{1{,}2} = \sigma_s \pm R$, there is no shear on the principal planes, and the direction is given by $\tan 2\varphi_0 = 2\tau_{xy}/(\sigma_x - \sigma_y)$.
- Maximum shear: $\tau_{\max} = R$, at $45^\circ$ to the principal directions.
- Mohr's circle: centre $\sigma_s$, radius $R$, points $X(\sigma_x, \tau_{xy})$ and $Y(\sigma_y, -\tau_{xy})$; a rotation by $\varphi$ on the element is $2\varphi$ on the circle.
- Pure shear has $\sigma_1 = \tau$ at $45^\circ$: hence the spiral fracture of bone.

## Za izpit

You must be able to state:
- the definition of plane stress ($\sigma_x$, $\sigma_y$, $\tau_{xy}$, no stress in the $z$ direction) and the sign convention;
- the transformation equations for $\sigma_\varphi$ and $\tau_\varphi$, and why the sum of the normal stresses on perpendicular planes is constant;
- the definition of the principal stresses and principal directions, the formulas $\sigma_{1{,}2} = \sigma_s \pm R$ and $\tan 2\varphi_0$, and the proof that there is no shear on the principal planes;
- where the maximum in-plane shear stress $\tau_{\max} = R$ acts and what the normal stress is there;
- the construction of Mohr's circle ($\tau$ axis downwards, points $X$ and $Y$, centre, radius, the $2\varphi$ rule) and the derivation of its equation;
- the state of stress in pure tension and in pure shear, and the explanation of the spiral fracture of a brittle material.

### Task 1

At a point on the surface of a shaft $\sigma_x = 80\,\mathrm{MPa}$, $\sigma_y = -40\,\mathrm{MPa}$ and $\tau_{xy} = -45\,\mathrm{MPa}$. (a) Determine the principal stresses and the angle of the principal direction, and state which principal stress this direction belongs to. (b) Determine the maximum in-plane shear stress, the orientation of the planes on which it acts, and the normal stress on them. (c) Calculate $\sigma_\varphi$ and $\tau_\varphi$ on the plane with its normal at $\varphi = 60^\circ$ and check the result. (d) The normal stresses stay the same, but the shear changes. What is the largest permissible $\lvert\tau_{xy}\rvert$ for which $\sigma_1 \le 100\,\mathrm{MPa}$ and $\tau_{\max} \le 90\,\mathrm{MPa}$?

**Rešitev:**

1. Mean stress: $\sigma_s = \dfrac{80 - 40}{2} = 20\,\mathrm{MPa}$. Half the difference: $\dfrac{80 + 40}{2} = 60\,\mathrm{MPa}$.
2. Radius: $R = \sqrt{60^2 + 45^2} = 75\,\mathrm{MPa}$.
3. Principal stresses: $\sigma_1 = 20 + 75 = 95\,\mathrm{MPa}$, $\sigma_2 = 20 - 75 = -55\,\mathrm{MPa}$.
4. Principal direction: $\tan 2\varphi_0 = \dfrac{2 \cdot (-45)}{80 + 40} = -0.75$, so $2\varphi_0 \approx -36.9^\circ$ and $\varphi_0 \approx -18.4^\circ$ (clockwise). Because $\sigma_x > \sigma_y$, this direction belongs to $\sigma_1$; $\sigma_2$ acts perpendicular to it, at $71.6^\circ$.
5. Maximum shear: $\tau_{\max} = R = 75\,\mathrm{MPa}$, on planes with normals at $-18.4^\circ \pm 45^\circ$, that is at $26.6^\circ$ and $-63.4^\circ$. These planes correspond to the lowest and the highest point on the circle, so the normal stress on both is $\sigma_s = 20\,\mathrm{MPa}$.
6. The plane at $60^\circ$: $2\varphi = 120^\circ$, $\cos 120^\circ = -0.5$, $\sin 120^\circ \approx 0.866$.
7. $\sigma_\varphi = 20 + 60 \cdot (-0.5) - 45 \cdot 0.866 \approx -49.0\,\mathrm{MPa}$.
8. $\tau_\varphi = -60 \cdot 0.866 - 45 \cdot (-0.5) \approx -29.5\,\mathrm{MPa}$.
9. Check: the point must lie on the circle, $\sqrt{(-49.0 - 20)^2 + 29.5^2} \approx 75\,\mathrm{MPa} = R$.
10. Condition for $\sigma_1$: $20 + R \le 100$, so $R \le 80\,\mathrm{MPa}$. Condition for the shear: $R \le 90\,\mathrm{MPa}$. The stricter one governs, $R \le 80\,\mathrm{MPa}$.
11. $\lvert\tau_{xy}\rvert \le \sqrt{80^2 - 60^2} = \sqrt{2800} \approx 52.9\,\mathrm{MPa}$.
12. Answer: (a) $\sigma_1 = 95\,\mathrm{MPa}$ in the direction rotated by $18.4^\circ$ clockwise from the $x$ axis, $\sigma_2 = -55\,\mathrm{MPa}$; (b) $\tau_{\max} = 75\,\mathrm{MPa}$ at $45^\circ$ to the principal directions, where $\sigma = 20\,\mathrm{MPa}$; (c) $\sigma_\varphi \approx -49.0\,\mathrm{MPa}$, $\tau_\varphi \approx -29.5\,\mathrm{MPa}$; (d) $\lvert\tau_{xy}\rvert \le 52.9\,\mathrm{MPa}$, limited by the condition for $\sigma_1$.

### Task 2

Derive the equation of Mohr's circle from the transformation equations. Then justify (a) that the normal stress is extremal exactly on the planes without shear, and (b) that on the planes of maximum shear the normal stress is equal to $\sigma_s$.

**Rešitev:**

1. Let $a = \dfrac{\sigma_x - \sigma_y}{2}$. The transformation equations are $\sigma_\varphi - \sigma_s = a\cos 2\varphi + \tau_{xy}\sin 2\varphi$ and $\tau_\varphi = -a\sin 2\varphi + \tau_{xy}\cos 2\varphi$.
2. We square both and add them. The cross terms $\pm 2 a\,\tau_{xy}\sin 2\varphi\cos 2\varphi$ cancel, while $a^2$ and $\tau_{xy}^2$ are left multiplied by $\cos^2 2\varphi + \sin^2 2\varphi = 1$.
3. We get $\left(\sigma_\varphi - \sigma_s\right)^2 + \tau_\varphi^2 = a^2 + \tau_{xy}^2 = R^2$. The angle has dropped out: all the planes through the point lie on a circle with centre $(\sigma_s, 0)$ and radius $R$.
4. (a) We differentiate: $\dfrac{\mathrm{d}\sigma_\varphi}{\mathrm{d}\varphi} = -2a\sin 2\varphi + 2\tau_{xy}\cos 2\varphi = 2\tau_\varphi$. The derivative is zero exactly where $\tau_\varphi = 0$.
5. From $\tau_\varphi = 0$ it follows that $\tan 2\varphi_0 = \dfrac{\tau_{xy}}{a} = \dfrac{2\tau_{xy}}{\sigma_x - \sigma_y}$. There the equation of the circle gives $\sigma_\varphi - \sigma_s = \pm R$, so $\sigma_{1{,}2} = \sigma_s \pm R$. The two solutions for $2\varphi_0$ differ by $180^\circ$, so the principal directions are perpendicular.
6. (b) From the equation of the circle $\tau_\varphi^2 = R^2 - \left(\sigma_\varphi - \sigma_s\right)^2 \le R^2$. Equality holds only when $\sigma_\varphi = \sigma_s$, so $\tau_{\max} = R$ and the normal stress there is $\sigma_s$.
7. On the circle these two points are $90^\circ$ away from $\sigma_1$ and $\sigma_2$, so on the element they are $45^\circ$ away from the principal directions.

### Task 3

From a measurement we know the principal stresses $\sigma_1 = 120\,\mathrm{MPa}$ and $\sigma_2 = -40\,\mathrm{MPa}$. The direction of $\sigma_1$ is rotated from the $x$ axis by $30^\circ$ anticlockwise. Determine $\sigma_x$, $\sigma_y$ and $\tau_{xy}$. Justify whether this state could have arisen in a bar loaded only by an axial force and torsion.

**Rešitev:**

1. Centre and radius of the circle: $\sigma_s = \dfrac{120 - 40}{2} = 40\,\mathrm{MPa}$, $R = \dfrac{120 + 40}{2} = 80\,\mathrm{MPa}$.
2. On the circle the point $X$ is $2\varphi_0 = 60^\circ$ away from the point $\sigma_1$. Its coordinates relative to the centre are $R\cos 2\varphi_0$ and $R\sin 2\varphi_0$.
3. $\sigma_x = 40 + 80 \cdot 0.5 = 80\,\mathrm{MPa}$.
4. $\sigma_y = 40 - 80 \cdot 0.5 = 0\,\mathrm{MPa}$.
5. $\tau_{xy} = 80 \cdot 0.866 \approx 69.3\,\mathrm{MPa}$. The sign is positive because $\varphi_0 > 0$ and $\sigma_x > \sigma_y$.
6. Check: $\tan 2\varphi_0 = \dfrac{2 \cdot 69.3}{80 - 0} \approx 1.73$, which is $\tan 60^\circ$; the sum $80 + 0 = 80\,\mathrm{MPa} = \sigma_1 + \sigma_2$.
7. Answer: $\sigma_x = 80\,\mathrm{MPa}$, $\sigma_y = 0$, $\tau_{xy} \approx 69.3\,\mathrm{MPa}$. The state could have arisen in such a bar: the axial force gives only $\sigma_x$, the torsion only $\tau_{xy}$, and there is no stress $\sigma_y$ if the $x$ axis points along the bar.

## Drugače: Kot zgodba

In the wall of the shin bone lives a tiny square of bone. All day long the weight of the body squeezes it, and walking bends it a little. It describes how it feels with three numbers: how much it is pulled or pushed left and right, how much up and down, and how much it is sheared.

One day a biomechanist takes a look at it and rotates it in her mind. At every angle the square tells her different numbers. But when she plots them on a diagram, she notices that they all lie on the same circle. The square has not really changed; only the point of view has.

At two places on the circle the square says: “Now nothing is shearing me, I am only being pulled or pushed.” These are the principal directions. In a skiing fall the circle grows around zero. In one of the principal directions, at a slant to the bone, the square starts being pulled so hard that it breaks. The crack continues from square to square, always at a slant, and goes round the bone like a helix.

## Drugače: Korak za korakom s številkami

We solve the state $\sigma_x = 50\,\mathrm{MPa}$, $\sigma_y = -30\,\mathrm{MPa}$, $\tau_{xy} = 30\,\mathrm{MPa}$ using only Mohr's circle.

1. Draw the $\sigma$ axis horizontally and the $\tau$ axis downwards.
2. Plot $X(50,\ 30)$ and $Y(-30,\ -30)$.
3. The centre is the midpoint: $\sigma_s = \dfrac{50 - 30}{2} = 10\,\mathrm{MPa}$.
4. The radius is the distance from $C$ to $X$: $R = \sqrt{40^2 + 30^2} = 50\,\mathrm{MPa}$.
5. Read off the intersections: $\sigma_1 = 10 + 50 = 60\,\mathrm{MPa}$, $\sigma_2 = 10 - 50 = -40\,\mathrm{MPa}$.
6. The angle from $X$ to $\sigma_1$ on the circle: $\tan 2\varphi_0 = \dfrac{30}{40} = 0.75$, so $2\varphi_0 \approx 36.9^\circ$. On the element the principal direction is rotated by $18.4^\circ$ in the same sense.
7. The lowest point of the circle: $\tau_{\max} = 50\,\mathrm{MPa}$.
8. Check: $\sigma_1 + \sigma_2 = 20\,\mathrm{MPa} = \sigma_x + \sigma_y$.

## Drugače: Bolj natančno

We cut a wedge from the element. The inclined face has area $A$ and its normal is at an angle $\varphi$ to the $x$ axis, the face with normal $x$ has area $A\cos\varphi$, and the face with normal $y$ has area $A\sin\varphi$. Equilibrium of forces in the direction of the normal of the inclined face gives

$$\sigma_\varphi A = \sigma_x A\cos^2\varphi + \sigma_y A\sin^2\varphi + 2\tau_{xy} A\sin\varphi\cos\varphi$$

With $\cos^2\varphi = \tfrac{1}{2}(1 + \cos 2\varphi)$, $\sin^2\varphi = \tfrac{1}{2}(1 - \cos 2\varphi)$ and $2\sin\varphi\cos\varphi = \sin 2\varphi$ we get the formula for $\sigma_\varphi$ from point 4. Equilibrium in the direction of the inclined face gives $\tau_\varphi$ in the same way.

We square both formulas and add them, and the angle is eliminated:

$$\left(\sigma_\varphi - \sigma_s\right)^2 + \tau_\varphi^2 = R^2$$

This is a circle with centre $(\sigma_s, 0)$ and radius $R$: Mohr's circle. The derivative

$$\frac{\mathrm{d}\sigma_\varphi}{\mathrm{d}\varphi} = -(\sigma_x - \sigma_y)\sin 2\varphi + 2\tau_{xy}\cos 2\varphi = 2\tau_\varphi$$

shows that $\sigma_\varphi$ has an extremum exactly where $\tau_\varphi = 0$.

## Preveri se

? On the wall of the thigh bone a biomechanist looks for the directions in which there is no shear stress on the face of the element. What do we call the normal stresses in these directions?
- Maximum shear stresses
~ On these planes the shear is not largest but zero. The maximum shear acts at $45^\circ$ to them.
+ Principal stresses
- Mean stresses
~ The mean stress $\sigma_s$ is the centre of Mohr's circle, not an intersection with the axis.
- Stresses on the cross-section
~ The cross-section is only one of the planes; in a general state the shear on it is not zero.
> On the principal planes $\tau_\varphi = 0$, and the normal stress reaches its largest ($\sigma_1$) or smallest ($\sigma_2$) value.

? For $\sigma_x = 30\,\mathrm{MPa}$, $\sigma_y = -10\,\mathrm{MPa}$, $\tau_{xy} = 15\,\mathrm{MPa}$ put $\sigma_1$, $\sigma_x$ and $\tau_{\max}$ in order of size.
- $\sigma_x > \sigma_1 > \tau_{\max}$
~ If $\tau_{xy} \ne 0$, then $\sigma_1$ is always larger than $\sigma_x$; $\sigma_x$ is not the largest normal stress.
- $\tau_{\max} > \sigma_1 > \sigma_x$
~ $\tau_{\max} = R$, $\sigma_1 = \sigma_s + R$; when $\sigma_s$ is positive, $\sigma_1$ is larger than $R$.
+ $\sigma_1 > \sigma_x > \tau_{\max}$
> $\sigma_s = 10\,\mathrm{MPa}$, $R = \sqrt{20^2 + 15^2} = 25\,\mathrm{MPa}$, so $\sigma_1 = 35\,\mathrm{MPa} > \sigma_x = 30\,\mathrm{MPa} > \tau_{\max} = 25\,\mathrm{MPa}$.

? What happens to Mohr's circle if we increase $\tau_{xy}$ while $\sigma_x$ and $\sigma_y$ stay unchanged (and different from each other)?
- The centre moves to the right.
~ The centre is $\sigma_s = (\sigma_x + \sigma_y)/2$ and does not depend on the shear.
- The radius increases by exactly as much as $\tau_{xy}$ has increased.
~ $R$ is a hypotenuse, $\sqrt{(\ldots)^2 + \tau_{xy}^2}$, so it does not grow by the same amount as $\tau_{xy}$.
+ The centre stays, the radius increases.
- The circle stays the same, only the point $X$ rotates.
~ The point $X$ moves away from the axis, so its distance from the centre, that is the radius, increases.
> $\sigma_s$ depends only on the normal stresses, while $R$ grows with $\tau_{xy}$. So $\sigma_1$ increases and $\sigma_2$ decreases.

? At a point $\sigma_x = 60\,\mathrm{MPa}$, $\sigma_y = 20\,\mathrm{MPa}$, $\tau_{xy} = 15\,\mathrm{MPa}$. What is $\sigma_1$?
- $60\,\mathrm{MPa}$
~ This is the largest given stress. Because of the shear $\sigma_1$ is larger.
- $75\,\mathrm{MPa}$
~ The shear is not simply added to $\sigma_x$; it contributes to the radius of the circle.
+ $65\,\mathrm{MPa}$
- $55\,\mathrm{MPa}$
~ This is $\sigma_s + \tau_{xy}$. You must add the radius $R$, not just the shear.
> $\sigma_s = 40\,\mathrm{MPa}$, $R = \sqrt{20^2 + 15^2} = 25\,\mathrm{MPa}$, $\sigma_1 = 40 + 25 = 65\,\mathrm{MPa}$.

? In a skiing fall there is pure shear $\tau_{xy} = 35\,\mathrm{MPa}$ in the wall of the shin bone. What is the largest tensile stress and where does it act?
- $0$, because there is no normal stress in torsion
~ There is no normal stress only on the cross-section. On inclined planes there is.
- $17.5\,\mathrm{MPa}$ at $45^\circ$
~ The half applies to the shear in a bar in tension. In pure shear the radius of the circle is simply $\tau_{xy}$.
+ $35\,\mathrm{MPa}$ at $45^\circ$ to the axis of the bone
- $35\,\mathrm{MPa}$ on the cross-section
~ Shear acts on the cross-section, not tension. The principal direction is rotated by $45^\circ$.
> In pure shear $\sigma_s = 0$ and $R = \tau_{xy}$, so $\sigma_1 = 35\,\mathrm{MPa}$, $\tan 2\varphi_0 \to \infty$, $\varphi_0 = 45^\circ$. That is why a brittle bone breaks in a spiral.

:::simboli
\sigma_\varphi | normal stress on the rotated plane | | MPa | plane rotated by $\varphi$
\tau_\varphi | shear stress on the rotated plane | | MPa |
\sigma_x | normal stress in the $x$ direction | | MPa | tension positive
\sigma_y | normal stress in the $y$ direction | | MPa | tension positive
\tau_{xy} | shear stress in the $xy$ plane | | MPa | positive in the $+y$ direction on the $+x$ face
\varphi | angle of rotation of the plane | | ° | anticlockwise
\sigma_s | mean stress (centre of Mohr's circle) | \sigma_s = \frac{\sigma_x + \sigma_y}{2} | MPa |
R | radius of Mohr's circle | R = \sqrt{\left(\frac{\sigma_x - \sigma_y}{2}\right)^2 + \tau_{xy}^2} | MPa |
\sigma_1, \sigma_2, \sigma_{1,2} | principal stresses | \sigma_{1{,}2} = \sigma_s \pm R | MPa | $\sigma_1 \ge \sigma_2$
\varphi_0 | angle of the principal direction from the $x$ axis | \tan 2\varphi_0 = \frac{2\tau_{xy}}{\sigma_x - \sigma_y} | ° |
\tau_{\max} | maximum shear stress | \tau_{\max} = R | MPa | at $45^\circ$ to the principal directions
A | area of the inclined face of the wedge | | m^2 |
:::
