---
izvirnik: dd8ee4b88116
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

From the same aluminium strip you can make a phone stand that bends, or one that hardly gives at all. The only thing that decides is which way you turn the strip. You can see the same with a ruler on a table: lying flat, you can bend it with a finger; standing on edge, you almost cannot.

The area of the cross-section is the same in both cases. The difference lies in **how far from the bending axis the material is**. This distance is captured by the second moment of area. With it you can calculate the bending stresses in a phone housing, in a monitor bracket or in the frame of a server rack, and choose a profile that carries a lot with little material. At the end of the lesson you will calculate how many times stiffer a phone is when bent about its edge than across its flat side.

## Razlaga

**1. The starting point: the first moment of area.** The cross-section lies in the $y$–$z$ plane, and the $x$ axis runs along the beam. From the lesson on the centroid you know the **first moment** of an area about the $y$ axis:

$$S_y = \int_A z \, \mathrm{d}A$$

We multiply each small piece of area $\mathrm{d}A$ by its distance $z$ from the axis. Pieces above the axis count as positive, those below it as negative. About a centroidal axis they cancel, so $S_y = 0$ there.

**2. A new quantity: the square of the distance.** We get the **second moment of area** (also called the area moment of inertia) about the $y$ axis if we square the distance:

$$I_y = \int_A z^2 \, \mathrm{d}A$$

A square is always positive. The pieces below the axis therefore do not subtract but add, and $I_y$ is never zero. The unit is $\mathrm{mm^4}$ or $\mathrm{cm^4}$. In the same way $I_z = \int_A y^2 \, \mathrm{d}A$ about the vertical axis $z$.

For a rectangle of width $b$ (along the axis) and height $h$ (perpendicular to the axis), about the centroidal axis:

$$I_y = \frac{b h^3}{12}$$

The height appears to the third power, the width only to the first. This asymmetry is the whole secret of the ruler.

:::premisli
A ruler has a cross-section of $30\,\mathrm{mm} \times 3\,\mathrm{mm}$. How many times larger is $I$ when you stand it on edge? Predict before you calculate.
---
$100$ times. Flat: $b = 30$, $h = 3$; on edge: $b = 3$, $h = 30$. The ratio is $\dfrac{3 \cdot 30^3}{30 \cdot 3^3} = \left(\dfrac{30}{3}\right)^2 = 100$. The area is $90\,\mathrm{mm^2}$ in both cases.
:::

**3. The contrast in a table.** Both quantities are “moments of an area”, but they behave differently:

| property | first moment $S_y$ | second moment $I_y$ |
|---|---|---|
| distance | $z$ (1st power) | $z^2$ (2nd power) |
| sign | $+$, $-$ or $0$ | always $> 0$ |
| centroidal axis | $S_y = 0$ | $I_y$ smallest (step 4) |
| unit | $\mathrm{mm^3}$ | $\mathrm{mm^4}$ |

**4. Steiner's theorem (the parallel axis theorem).** For the first moment, shifting the axis by $a$ brings in the term $a \cdot A$. For the second moment the distance is squared, so the shift brings in $a^2 A$:

$$I_y = I_{y_T} + a^2 A$$

Here $I_{y_T}$ is the second moment of area about the parallel axis through the centroid of the area, $a$ the distance between the axes and $A$ the area. The term $a^2 A$ is always positive, so among all parallel axes the centroidal axis is the one about which $I$ is smallest.

For a composite cross-section (T, I, L, U) we apply the theorem to each part separately. First we find the overall centroid, then transfer each part to it and add up.

:::premisli
The **flange** is the horizontal part of an I-section, the **web** the vertical part that connects the flanges. A flange is thin (small $h$), so its own $I_{y_T}$ is negligible. Why do engineers nevertheless put most of the material precisely into the flanges?
---
Because the flange is far from the centroidal axis. Its contribution $a^2 A$ grows with the square of the distance and far exceeds its own term. The web only keeps the flanges apart.
:::

**5. The product moment of area and the principal axes.** The third quantity mixes the two coordinates:

$$I_{yz} = \int_A y z \, \mathrm{d}A$$

This is the **product moment of area** (the deviation or centrifugal moment). It can be positive, negative or zero. If one of the axes is an axis of symmetry of the cross-section, $I_{yz} = 0$, since the pieces on the two sides of the axis of symmetry cancel. Steiner's theorem holds for it too, $I_{yz} = I_{y_T z_T} + y_a z_a A$, where $y_a$ and $z_a$ are the signed offsets of the centroid of the part from the overall centroid.

If we rotate the axes about the centroid, $I_y$, $I_z$ and $I_{yz}$ change, but the sum $I_y + I_z$ stays the same (this is the polar moment $I_p$ from torsion). At a certain angle $\varphi_0$ we get $I_{yz} = 0$. Those axes are the **principal centroidal axes**, and the second moments of area about them are the **principal second moments of area** $I_1$ (the largest) and $I_2$ (the smallest):

$$I_s = \frac{I_y + I_z}{2}$$

$$R = \sqrt{\left(\frac{I_y - I_z}{2}\right)^2 + I_{yz}^2}$$

$$I_{1{,}2} = I_s \pm R$$

We measure the angle from the $y$ axis towards the $z$ axis:

$$\tan 2\varphi_0 = \frac{2 I_{yz}}{I_z - I_y}$$

This equation has two solutions, which differ by $90^\circ$. To find out which axis has $I_1$, substitute $\varphi_0$ into

$$I_{y'} = I_s + \frac{I_y - I_z}{2}\cos 2\varphi_0 - I_{yz}\sin 2\varphi_0$$

Textbooks differ in the sign of $I_{yz}$ and in the direction of the angle, so always make this check. For symmetrical cross-sections (rectangle, T, I) the principal axes are simply the axis of symmetry and the axis perpendicular to it.

**6. The section modulus.** In bending, the stress is greatest in the fibre that is farthest from the neutral axis. We denote the distance to it by $e_{\max}$. The **section modulus** is

$$W_y = \frac{I_y}{e_{\max}}$$

and the maximum bending stress is simply

$$\sigma_{\max} = \frac{M}{W_y}$$

For a rectangle $e_{\max} = \dfrac{h}{2}$, so $W_y = \dfrac{b h^2}{6}$. The unit is $\mathrm{mm^3}$. In a cross-section that is not symmetrical about the neutral axis (e.g. a T), the top and bottom edges have different $e$, so you get two section moduli. For the maximum stress the smaller one governs.

## Rešeni primeri

### Example 1 (easier): the strip of a phone stand

The aluminium strip of a phone stand has a rectangular cross-section $30\,\mathrm{mm} \times 6\,\mathrm{mm}$. Calculate the second moment of area and the section modulus when the strip lies flat ($h = 6\,\mathrm{mm}$) and when it stands on edge ($h = 30\,\mathrm{mm}$).

**Podatki:** sides of the cross-section $30\,\mathrm{mm}$ and $6\,\mathrm{mm}$; flat $b = 30\,\mathrm{mm}$, $h = 6\,\mathrm{mm}$; on edge $b = 6\,\mathrm{mm}$, $h = 30\,\mathrm{mm}$
**Iščemo:** $I$ and $W$ in both positions

:::formula
$I = \dfrac{b h^3}{12}$, $\quad W = \dfrac{b h^2}{6}$
:::

**Rešitev:**

1. Flat: $I = \dfrac{30 \cdot 6^3}{12} = 540\,\mathrm{mm^4}$, because the height $6\,\mathrm{mm}$ appears to the third power.
2. Flat: $W = \dfrac{30 \cdot 6^2}{6} = 180\,\mathrm{mm^3}$.
3. On edge: $I = \dfrac{6 \cdot 30^3}{12} = 13500\,\mathrm{mm^4}$.
4. On edge: $W = \dfrac{6 \cdot 30^2}{6} = 900\,\mathrm{mm^3}$.
5. Ratios: $I$ is $25$ times larger, but $W$ is $5$ times larger, because $W$ contains the height only squared.
6. Answer: the strip lying flat has $I = 540\,\mathrm{mm^4}$ and $W = 180\,\mathrm{mm^3}$, the strip on edge $I = 13500\,\mathrm{mm^4}$ and $W = 900\,\mathrm{mm^3}$. For the same moment the strip on edge has a maximum stress five times smaller.

### Example 2: a T-bracket for a monitor (Steiner's theorem)

A monitor bracket has a T-shaped cross-section: a horizontal flange $8\,\mathrm{cm} \times 1\,\mathrm{cm}$ at the top and a vertical web $1\,\mathrm{cm} \times 6\,\mathrm{cm}$ below it. The total height is $7\,\mathrm{cm}$. Find the centroid, $I_y$ about the horizontal centroidal axis, and the smaller section modulus.

**Podatki:** flange $b_2 = 8\,\mathrm{cm}$, $h_2 = 1\,\mathrm{cm}$; web $b_1 = 1\,\mathrm{cm}$, $h_1 = 6\,\mathrm{cm}$; total height $7\,\mathrm{cm}$
**Iščemo:** the position of the centroid $z_T$ (from the bottom edge), $I_y$, $W_{\min}$

:::formula
$z_T = \dfrac{\sum A_i z_i}{\sum A_i}$, $\quad I_y = \sum \left(I_{y_T,i} + a_i^2 A_i\right)$, $\quad W = \dfrac{I_y}{e_{\max}}$
:::

**Rešitev:**

1. Areas and centroids of the parts (from the bottom edge): web $A_1 = 6\,\mathrm{cm^2}$, $z_1 = 3\,\mathrm{cm}$; flange $A_2 = 8\,\mathrm{cm^2}$, $z_2 = 6.5\,\mathrm{cm}$.
2. Overall centroid: $z_T = \dfrac{6 \cdot 3 + 8 \cdot 6.5}{14} = 5\,\mathrm{cm}$ from the bottom edge.
3. Web, its own part: $\dfrac{1 \cdot 6^3}{12} = 18\,\mathrm{cm^4}$; Steiner with $a_1 = 2\,\mathrm{cm}$: $2^2 \cdot 6 = 24\,\mathrm{cm^4}$.
4. Flange, its own part: $\dfrac{8 \cdot 1^3}{12} \approx 0.67\,\mathrm{cm^4}$; Steiner with $a_2 = 1.5\,\mathrm{cm}$: $1.5^2 \cdot 8 = 18\,\mathrm{cm^4}$.
5. Sum: $I_y = 18 + 24 + 0.67 + 18 \approx 60.67\,\mathrm{cm^4}$. Without Steiner's terms we would get only $18.67\,\mathrm{cm^4}$, which is more than three times too small.
6. The bottom edge is $5\,\mathrm{cm}$ from the centroid, the top edge $2\,\mathrm{cm}$, so $e_{\max} = 5\,\mathrm{cm}$.
7. $W_{\min} = \dfrac{60.67}{5} \approx 12.13\,\mathrm{cm^3}$.
8. Answer: the centroid is $5\,\mathrm{cm}$ above the bottom edge, $I_y \approx 60.7\,\mathrm{cm^4}$, and the governing section modulus is $W_{\min} \approx 12.1\,\mathrm{cm^3}$ (bottom edge).

### Example 3 (harder): an angle bracket for a wall-mounted router (principal axes)

A router hangs on the wall on an L-shaped bracket. The vertical leg is a rectangle $1\,\mathrm{cm} \times 6\,\mathrm{cm}$ ($0 \le y \le 1$, $0 \le z \le 6$), the horizontal leg $4\,\mathrm{cm} \times 1\,\mathrm{cm}$ ($1 \le y \le 5$, $0 \le z \le 1$). The cross-section has no axis of symmetry. Find the principal second moments of area and the angle of the principal axis.

**Podatki:** leg 1: $A_1 = 6\,\mathrm{cm^2}$, centroid $(0.5,\ 3)\,\mathrm{cm}$; leg 2: $A_2 = 4\,\mathrm{cm^2}$, centroid $(3,\ 0.5)\,\mathrm{cm}$; the rectangles' own product moments are $0$
**Iščemo:** $I_1$, $I_2$, $\varphi_0$

:::formula
Steiner for $I_y$, $I_z$, $I_{yz}$, then $I_{1{,}2} = I_s \pm R$ and $\tan 2\varphi_0 = \dfrac{2 I_{yz}}{I_z - I_y}$
:::

**Rešitev:**

1. Centroid: $y_T = \dfrac{6 \cdot 0.5 + 4 \cdot 3}{10} = 1.5\,\mathrm{cm}$ and $z_T = \dfrac{6 \cdot 3 + 4 \cdot 0.5}{10} = 2\,\mathrm{cm}$.
2. Offsets of the centroids of the legs from the overall centroid: leg 1 $(-1,\ 1)\,\mathrm{cm}$, leg 2 $(1.5,\ -1.5)\,\mathrm{cm}$. The legs' own moments from $\dfrac{b h^3}{12}$: for $I_y$ they are $18$ and $0.33\,\mathrm{cm^4}$, for $I_z$ they are $0.5$ and $5.33\,\mathrm{cm^4}$.
3. $I_y = 18 + 1^2 \cdot 6 + 0.33 + 1.5^2 \cdot 4 \approx 33.33\,\mathrm{cm^4}$.
4. $I_z = 0.5 + 1^2 \cdot 6 + 5.33 + 1.5^2 \cdot 4 \approx 20.83\,\mathrm{cm^4}$.
5. $I_{yz} = (-1) \cdot 1 \cdot 6 + 1.5 \cdot (-1.5) \cdot 4 = -15\,\mathrm{cm^4}$. The legs lie in the “second” and “fourth” quadrants around the centroid, so the sign is negative.
6. $I_s = \dfrac{33.33 + 20.83}{2} \approx 27.08\,\mathrm{cm^4}$ and $R = \sqrt{6.25^2 + 15^2} = 16.25\,\mathrm{cm^4}$.
7. $I_1 = 27.08 + 16.25 \approx 43.33\,\mathrm{cm^4}$, $I_2 = 27.08 - 16.25 \approx 10.83\,\mathrm{cm^4}$.
8. $\tan 2\varphi_0 = \dfrac{2 \cdot (-15)}{20.83 - 33.33} = 2.4$, so $2\varphi_0 \approx 67.4^\circ$ and $\varphi_0 \approx 33.7^\circ$.
9. Check: $I_{y'} = 27.08 + 6.25 \cdot 0.385 + 15 \cdot 0.923 \approx 43.33\,\mathrm{cm^4}$. The axis rotated by $33.7^\circ$ from $y$ towards $z$ has $I_1$.
10. Answer: $I_1 \approx 43.3\,\mathrm{cm^4}$ about the axis at $33.7^\circ$, $I_2 \approx 10.8\,\mathrm{cm^4}$ about the axis perpendicular to it. The sum $I_1 + I_2 = I_y + I_z = 54.17\,\mathrm{cm^4}$ stays the same.

### Example 4: your turn – how thick should the strip be?

The strip of a phone stand is $b = 20\,\mathrm{mm}$ wide and is bent by a moment $M = 2\,\mathrm{N\,m}$. The allowable stress is $\sigma_{\mathrm{allow}} = 100\,\mathrm{MPa}$. What is the minimum height $h$? Round up to the nearest $0.5\,\mathrm{mm}$.

**Podatki:** $b = 20\,\mathrm{mm}$, $M = 2\,\mathrm{N\,m} = 2000\,\mathrm{N\,mm}$, $\sigma_{\mathrm{allow}} = 100\,\mathrm{MPa} = 100\,\mathrm{N/mm^2}$
**Iščemo:** the minimum height $h$

:::formula
$W \ge \dfrac{M}{\sigma_{\mathrm{allow}}}$, $\quad W = \dfrac{b h^2}{6}$
:::

**Rešitev:**

1. Required section modulus: $W = \dfrac{2000}{100} = 20\,\mathrm{mm^3}$.
2. From $\dfrac{b h^2}{6} = 20$ express $h$ and calculate it yourself.

:::premisli
What is $h$, and which thickness do you choose?
---
$h^2 = \dfrac{6 \cdot 20}{20} = 6\,\mathrm{mm^2}$, $h \approx 2.45\,\mathrm{mm}$. We choose $h = 2.5\,\mathrm{mm}$. Check: $W = \dfrac{20 \cdot 2.5^2}{6} \approx 20.8\,\mathrm{mm^3}$, stress $\approx 96\,\mathrm{MPa}$, which is below the allowable stress.
:::

## Pogoste napake

- **Adding without Steiner.** “The second moment of area of a T-section is the sum of $\dfrac{b h^3}{12}$ for the two parts.” This holds only if all the parts lie on the same centroidal axis. For the T-section in Example 2 you would get $18.67$ instead of $60.67\,\mathrm{cm^4}$. Transfer each part to the *overall* centroid with the term $a^2 A$.
- **Steiner between two non-centroidal axes.** The theorem connects an axis through the centroid and an axis parallel to it. If you have $I$ about an edge and want $I$ about another axis, first subtract $a^2 A$ to get to the centroid, and only then add the new term.
- **The wrong distance in $W$.** $W = \dfrac{I}{h}$, or $W = \dfrac{I}{z_T}$ from the wrong edge. The correct distance is $e_{\max}$, from the *neutral axis* to the farthest fibre. For a T-section this is the longer of the two distances.
- **Swapping $I_y$ and $I_z$.** $I_y$ contains $z^2$, not $y^2$: it counts the distance *from* the $y$ axis. For a rectangle, the dimension to the third power in $b h^3$ is always the one perpendicular to the axis.
- **The sign of $I_{yz}$ and the angle.** “Like $I_y$, $I_{yz}$ is always positive” is not true. For the angle bracket it was $-15\,\mathrm{cm^4}$. Because textbooks use different signs, substitute $\varphi_0$ into $I_{y'}$ and check whether you get $I_1$ or $I_2$.

## Povzetek

- $I_y = \int_A z^2\,\mathrm{d}A$: distance squared, always positive, unit $\mathrm{mm^4}$. Rectangle: $\dfrac{b h^3}{12}$.
- Steiner's theorem: $I_y = I_{y_T} + a^2 A$. The centroidal axis gives the smallest $I$. For composite cross-sections, first the overall centroid, then each part with its own $a^2 A$.
- The product moment of area $I_{yz} = \int_A y z\,\mathrm{d}A$ can be negative; with an axis of symmetry it is $0$.
- Principal axes: $I_{yz} = 0$; $I_{1{,}2} = I_s \pm R$, the angle from $\tan 2\varphi_0 = \dfrac{2 I_{yz}}{I_z - I_y}$, with a check of which axis has $I_1$.
- Section modulus $W = \dfrac{I}{e_{\max}}$, $\sigma_{\max} = \dfrac{M}{W}$. Rectangle: $\dfrac{b h^2}{6}$; if the cross-section is not symmetrical about the neutral axis, the smaller $W$ governs.

## Za izpit

You need to be able to explain:
- the definitions $I_y = \int_A z^2\,\mathrm{d}A$, $I_z = \int_A y^2\,\mathrm{d}A$ and $I_{yz} = \int_A y z\,\mathrm{d}A$, their units and signs, and the difference from the first moment of area;
- Steiner's theorem $I_y = I_{y_T} + a^2 A$ with its proof and with the condition that one of the parallel axes is centroidal; the form of the theorem for $I_{yz}$;
- the procedure for a composite cross-section: overall centroid, the parts' own moments, Steiner's terms, sum;
- what the principal centroidal axes are ($I_{yz} = 0$), the formulas $I_{1{,}2} = I_s \pm R$ and $\tan 2\varphi_0 = \dfrac{2 I_{yz}}{I_z - I_y}$, and the check of which axis has $I_1$;
- why $I_y + I_z$ is constant when the axes are rotated, and why an axis of symmetry is always a principal axis;
- the definition of the section modulus $W = \dfrac{I}{e_{\max}}$, the relation $\sigma_{\max} = \dfrac{M}{W}$, and which $W$ governs for an asymmetrical cross-section.

### Task 1

A Z-section consists of three rectangles. The origin of the coordinate system is at the middle of the web. Web: $-0.5 \le y \le 0.5$; $-5 \le z \le 5$ (in cm). The top flange is on the left: $-4.5 \le y \le -0.5$; $4 \le z \le 5$. The bottom flange is on the right: $0.5 \le y \le 4.5$; $-5 \le z \le -4$. (a) Calculate $I_y$, $I_z$ and $I_{yz}$ about the centroidal axes. (b) Find the principal second moments of area and the angle of the principal axis that has $I_1$. (c) The beam is bent about this principal axis. Calculate the section modulus $W_1$ and the greatest allowable bending moment for $\sigma_{\mathrm{allow}} = 120\,\mathrm{MPa}$.

**Rešitev:**

1. Centroid: the cross-section has point symmetry about the origin (to every point $(y,\ z)$ there corresponds a point $(-y,\ -z)$), so the centroid is at the origin. Areas: web $10\,\mathrm{cm^2}$, each flange $4\,\mathrm{cm^2}$, in total $18\,\mathrm{cm^2}$.
2. Centroids of the flanges: top $(-2.5,\ 4.5)\,\mathrm{cm}$, bottom $(2.5,\ -4.5)\,\mathrm{cm}$. The centroid of the web is at the origin, so the web has no Steiner's terms.
3. $I_y = \dfrac{1 \cdot 10^3}{12} + 2 \cdot \left(\dfrac{4 \cdot 1^3}{12} + 4.5^2 \cdot 4\right) = 246\,\mathrm{cm^4}$.
4. $I_z = \dfrac{10 \cdot 1^3}{12} + 2 \cdot \left(\dfrac{1 \cdot 4^3}{12} + 2.5^2 \cdot 4\right) = 61.5\,\mathrm{cm^4}$.
5. The rectangles' own product moments are $0$, and only Steiner's terms of the flanges remain: $I_{yz} = (-2.5) \cdot 4.5 \cdot 4 + 2.5 \cdot (-4.5) \cdot 4 = -90\,\mathrm{cm^4}$.
6. $I_s = \dfrac{246 + 61.5}{2} = 153.75\,\mathrm{cm^4}$, half the difference $\dfrac{246 - 61.5}{2} = 92.25\,\mathrm{cm^4}$.
7. $R = \sqrt{92.25^2 + 90^2} \approx 128.88\,\mathrm{cm^4}$.
8. $I_1 = 153.75 + 128.88 \approx 282.63\,\mathrm{cm^4}$, $I_2 = 153.75 - 128.88 \approx 24.87\,\mathrm{cm^4}$.
9. $\tan 2\varphi_0 = \dfrac{2 \cdot (-90)}{61.5 - 246} \approx 0.9756$, so $2\varphi_0 \approx 44.29^\circ$ and $\varphi_0 \approx 22.15^\circ$.
10. Check: $\cos 44.29^\circ \approx 0.7158$, $\sin 44.29^\circ \approx 0.6983$, so $I_{y'} = 153.75 + 92.25 \cdot 0.7158 + 90 \cdot 0.6983 \approx 282.63\,\mathrm{cm^4}$. The axis rotated by $22.15^\circ$ from $y$ towards $z$ has $I_1$.
11. The farthest fibre: the distance of a point from the $y'$ axis is $z' = -y\sin\varphi_0 + z\cos\varphi_0$, with $\sin 22.15^\circ \approx 0.3770$ and $\cos 22.15^\circ \approx 0.9262$. It is greatest at the outer corner of the top flange $(-4.5,\ 5)$: $e_{\max} = 4.5 \cdot 0.3770 + 5 \cdot 0.9262 \approx 6.328\,\mathrm{cm}$. Because of the point symmetry the corner $(4.5,\ -5)$ is equally far away.
12. $W_1 = \dfrac{282.63}{6.328} \approx 44.66\,\mathrm{cm^3} = 44660\,\mathrm{mm^3}$.
13. $M_{\mathrm{allow}} = \sigma_{\mathrm{allow}} W_1 = 120 \cdot 44660 \approx 5.36 \cdot 10^6\,\mathrm{N\,mm}$.
14. Answer: $I_y = 246\,\mathrm{cm^4}$, $I_z = 61.5\,\mathrm{cm^4}$, $I_{yz} = -90\,\mathrm{cm^4}$; $I_1 \approx 282.6\,\mathrm{cm^4}$ about the axis at $22.15^\circ$, $I_2 \approx 24.9\,\mathrm{cm^4}$; $W_1 \approx 44.7\,\mathrm{cm^3}$ and $M_{\mathrm{allow}} \approx 5.36\,\mathrm{kN\,m}$. Check: $I_1 + I_2 = I_y + I_z = 307.5\,\mathrm{cm^4}$.

### Task 2

Derive Steiner's theorem for the second moment of area and state precisely the condition under which it holds. Then, using a rectangle with $b = 6\,\mathrm{cm}$, $h = 12\,\mathrm{cm}$, show that the theorem does not hold between two non-centroidal axes: calculate $I$ about the bottom edge and about a parallel axis that is $2\,\mathrm{cm}$ above the bottom edge.

**Rešitev:**

1. Let $\zeta$ be the distance of a small piece $\mathrm{d}A$ from the centroidal axis $y_T$, and let the $y$ axis be parallel to it and offset by $a$. Then $z = \zeta + a$.
2. $I_y = \int_A (\zeta + a)^2\,\mathrm{d}A = \int_A \zeta^2\,\mathrm{d}A + 2a\int_A \zeta\,\mathrm{d}A + a^2\int_A \mathrm{d}A$.
3. The first integral is $I_{y_T}$, the third is the area $A$. The middle one is the first moment about the centroidal axis, which is $0$. It follows that $I_y = I_{y_T} + a^2 A$.
4. The condition: the axes are parallel, and one of them passes through the centroid of the area. Only then does the middle term vanish. Consequence: among all parallel axes, $I$ is smallest about the centroidal one.
5. Rectangle, centroidal axis: $I_T = \dfrac{6 \cdot 12^3}{12} = 864\,\mathrm{cm^4}$, area $A = 6 \cdot 12 = 72\,\mathrm{cm^2}$.
6. The bottom edge is $6\,\mathrm{cm}$ from the centroid: $I_{\mathrm{edge}} = 864 + 6^2 \cdot 72 = 3456\,\mathrm{cm^4}$ (this is $\dfrac{b h^3}{3}$).
7. The axis $2\,\mathrm{cm}$ above the edge is $4\,\mathrm{cm}$ from the centroid: $I = 864 + 4^2 \cdot 72 = 2016\,\mathrm{cm^4}$.
8. The wrong way, directly from the edge to this axis with the offset $2\,\mathrm{cm}$: $3456 + 2^2 \cdot 72 = 3744\,\mathrm{cm^4}$ or $3456 - 2^2 \cdot 72 = 3168\,\mathrm{cm^4}$. Neither value is $2016\,\mathrm{cm^4}$.
9. Answer: the theorem holds only between a centroidal axis and an axis parallel to it. Between two non-centroidal axes you always go via the centroid: first you subtract $6^2 \cdot 72$, then you add $4^2 \cdot 72$.

### Task 3

A square cross-section with side $a = 6\,\mathrm{cm}$ is bent once about the centroidal axis parallel to a side and once about a diagonal. Justify whether the second moments of area in the two positions are equal, and find in which position the beam carries the greater bending moment for the same allowable stress.

**Rešitev:**

1. About the axes parallel to the sides: $I_y = I_z = \dfrac{6 \cdot 6^3}{12} = 108\,\mathrm{cm^4}$. Both axes are axes of symmetry, so $I_{yz} = 0$.
2. Then $I_s = 108\,\mathrm{cm^4}$ and $R = \sqrt{0^2 + 0^2} = 0$. It follows that $I_1 = I_2 = 108\,\mathrm{cm^4}$.
3. The rotation formula gives $I_{y'} = I_s + 0 \cdot \cos 2\varphi - 0 \cdot \sin 2\varphi = 108\,\mathrm{cm^4}$ for every angle $\varphi$. Every centroidal axis of a square is therefore a principal axis, and the second moment of area about a diagonal is the same as about an axis parallel to a side.
4. The section modulus also depends on $e_{\max}$. Axis parallel to a side: $e_{\max} = 3\,\mathrm{cm}$, $W = \dfrac{108}{3} = 36\,\mathrm{cm^3}$.
5. Diagonal: the farthest point is a corner, $e_{\max} = \dfrac{6}{\sqrt{2}} \approx 4.243\,\mathrm{cm}$, $W = \dfrac{108}{6/\sqrt{2}} = 18\sqrt{2} \approx 25.46\,\mathrm{cm^3}$.
6. Ratio: $\dfrac{36}{25.46} \approx 1.41$, that is $\sqrt{2}$.
7. Answer: the second moments of area are equal ($108\,\mathrm{cm^4}$), because for a square $I_y = I_z$ and $I_{yz} = 0$. The load capacity is not equal, however: in the position with a side parallel to the axis $W = 36\,\mathrm{cm^3}$, on its corner only $25.5\,\mathrm{cm^3}$, so a square standing on its corner carries a moment $\sqrt{2}$ times smaller.

## Drugače: Na sliki

Imagine the cross-section as a stack of horizontal strips. Each strip gets a “vote” proportional to its area multiplied by the square of its distance from the axis:

:::risba skica
opis: Seven horizontal strips of a cross-section, all equally wide, at distances z = +3, +2, +1, 0, −1, −2, −3 from the axis. Next to each is a horizontal bar z² units long: 9, 4, 1, 0, 1, 4, 9. The strip on the axis contributes nothing, the outermost strips the most.
območje: 0; -4 .. 19; 5
črta: 3; 0 -> 8,2; 0 | črtkano
črta: 11,6; 0 -> 18,7; 0 | črtkano
pravokotnik: 3; 2,6 .. 6; 3,4 | siva
pravokotnik: 8; 2,7 .. 17; 3,3 | modra
napis: 1,5; 3 | +3
napis: 17,3; 3 | 9 | desno
pravokotnik: 3; 1,6 .. 6; 2,4 | siva
pravokotnik: 8; 1,7 .. 12; 2,3 | modra
napis: 1,5; 2 | +2
napis: 12,3; 2 | 4 | desno
pravokotnik: 3; 0,6 .. 6; 1,4 | siva
pravokotnik: 8; 0,7 .. 9; 1,3 | modra
napis: 1,5; 1 | +1
napis: 9,3; 1 | 1 | desno
pravokotnik: 3; -0,4 .. 6; 0,4 | siva
napis: 1,5; 0 | 0 (axis)
napis: 8,3; 0 | 0 (nothing) | desno
pravokotnik: 3; -1,4 .. 6; -0,6 | siva
pravokotnik: 8; -1,3 .. 9; -0,7 | modra
napis: 1,5; -1 | −1
napis: 9,3; -1 | 1 | desno
pravokotnik: 3; -2,4 .. 6; -1,6 | siva
pravokotnik: 8; -2,3 .. 12; -1,7 | modra
napis: 1,5; -2 | −2
napis: 12,3; -2 | 4 | desno
pravokotnik: 3; -3,4 .. 6; -2,6 | siva
pravokotnik: 8; -3,3 .. 17; -2,7 | modra
napis: 1,5; -3 | −3
napis: 17,3; -3 | 9 | desno
napis: 1,5; 4,3 | z
napis: 4,5; 4,3 | strip dA
napis: 11; 4,3 | contribution z^2·dA
podnapis: The contribution of a strip grows with the square of its distance from the axis.
:::

The outermost strips contribute nine times as much as the strips next to the axis, although they are all equally wide. This is why an I-section “cuts away” the middle and moves it to the edge.

Imagine the principal axes as a pointer that you turn about the centroid. When you turn it by $\varphi$, $I_{y'}$ changes like a point on a circle with centre $I_s$ and radius $R$. The far right point of the circle is $I_1$, the far left $I_2$. You will meet the same circle with stresses (Mohr's circle).

## Drugače: Uporaba v stroki

- **The ruler and the phone.** A phone with a cross-section of $75\,\mathrm{mm} \times 8\,\mathrm{mm}$ has $I = 3200\,\mathrm{mm^4}$ when bent across its flat side, and $2.81 \cdot 10^5\,\mathrm{mm^4}$ when bent about its edge, almost $88$ times more. This is why phones in a back pocket bend “flat”, never about the edge.
- **Ribs on a housing.** The plastic housing of a charger or a router has thin ribs on the inside. They move material away from the axis and increase $I$ with little added mass.
- **Folded sheet metal.** A shelf in a server rack has folded edges. A flat sheet $1\,\mathrm{mm}$ thick is flexible; with edges $15\,\mathrm{mm}$ high it is as stiff as a thick plate.
- **A cardboard box.** A sheet of card bends by itself, but corrugated cardboard, with two layers held apart, does not. It is the same principle as the flanges of an I-beam.

## Drugače: Bolj natančno

**Proof of Steiner's theorem.** Let $\zeta$ be the distance of a small piece from the centroidal axis $y_T$, and let the $y$ axis be parallel to it and offset by $a$, so that $z = \zeta + a$. Then

$$I_y = \int_A (\zeta + a)^2\,\mathrm{d}A = \int_A \zeta^2\,\mathrm{d}A + 2a\int_A \zeta\,\mathrm{d}A + a^2\int_A \mathrm{d}A = I_{y_T} + 0 + a^2 A$$

The middle term is $2a$ times the first moment about the centroidal axis, which is $0$. The theorem therefore holds only if one of the axes is centroidal: with two non-centroidal axes the middle term does not vanish.

**Rotation of the axes.** We rotate the axes through an angle $\varphi$ from $y$ towards $z$. The new coordinates of a small piece are $y' = y\cos\varphi + z\sin\varphi$ and $z' = -y\sin\varphi + z\cos\varphi$. From $I_{y'} = \int_A z'^2\,\mathrm{d}A$ we get $I_y\cos^2\varphi + I_z\sin^2\varphi - 2I_{yz}\sin\varphi\cos\varphi$, which with double angles is the formula from the explanation. Likewise from $\int_A y' z'\,\mathrm{d}A$:

$$I_{y'z'} = \frac{I_y - I_z}{2}\sin 2\varphi + I_{yz}\cos 2\varphi$$

The condition $I_{y'z'} = 0$ gives $\tan 2\varphi_0 = \dfrac{2 I_{yz}}{I_z - I_y}$. We get the same condition from $\dfrac{\mathrm{d}I_{y'}}{\mathrm{d}\varphi} = 0$, so the principal moments are at the same time extremal. Because $I_{y'} - I_s$ is a sum of the cosine and the sine of the angle $2\varphi$ with amplitudes $\dfrac{I_y - I_z}{2}$ and $I_{yz}$, its greatest deviation is $\sqrt{\left(\dfrac{I_y - I_z}{2}\right)^2 + I_{yz}^2} = R$. Hence $I_{1{,}2} = I_s \pm R$.

## Preveri se

? Which statement about the product moment of area $I_{yz}$ is correct?
- Like $I_y$ and $I_z$, it is always positive.
~ Under the integral is the product $y z$, which is negative when the coordinates of the piece have opposite signs.
+ About the principal axes it is equal to zero.
- Steiner's theorem does not hold for it.
~ It does, with the product of the signed offsets $y_a z_a A$, as for the angle bracket in Example 3.
> The principal axes are defined precisely by the condition $I_{yz} = 0$. For a symmetrical cross-section the axis of symmetry is one of them.

? A rectangular cross-section $b = 40\,\mathrm{mm}$, $h = 10\,\mathrm{mm}$ is bent about its horizontal centroidal axis. What is the section modulus $W$?
- $3333\,\mathrm{mm^3}$
~ This is $I = \dfrac{b h^3}{12}$ (in $\mathrm{mm^4}$). You get $W$ only after dividing by $e_{\max} = 5\,\mathrm{mm}$.
- $2667\,\mathrm{mm^3}$
~ You swapped $b$ and $h$: $\dfrac{10 \cdot 40^2}{6}$ holds for the position on edge.
+ $667\,\mathrm{mm^3}$
- $333\,\mathrm{mm^3}$
~ You are dividing by the height $h$ instead of by $e_{\max} = \dfrac{h}{2}$.
> $W = \dfrac{b h^2}{6} = \dfrac{40 \cdot 10^2}{6} \approx 667\,\mathrm{mm^3}$, or $\dfrac{I}{h/2} = \dfrac{3333}{5}$.

? For a T-section a student wrote: “$I_y = \dfrac{1 \cdot 6^3}{12} + \dfrac{8 \cdot 1^3}{12} = 18.67\,\mathrm{cm^4}$.” Where is the mistake?
- For the flange they should have taken $\dfrac{1 \cdot 8^3}{12}$.
~ The flange is horizontal; its height $1\,\mathrm{cm}$, perpendicular to the axis, appears to the third power, so $\dfrac{8 \cdot 1^3}{12}$ is correct.
+ Steiner's terms $a^2 A$ are missing, because the centroids of the parts are not on the overall centroidal axis.
- The parts' own moments should have been subtracted, not added.
~ Second moments of area are always positive and are added when parts are combined.
> The correct value is $60.67\,\mathrm{cm^4}$: to the parts' own moments we add $2^2 \cdot 6 = 24$ and $1.5^2 \cdot 8 = 18\,\mathrm{cm^4}$.

? A rectangle $20\,\mathrm{mm} \times 60\,\mathrm{mm}$ is placed once on edge and once flat. How many times larger is $I$ in the position on edge?
- It is the same, because the area is the same.
~ $I$ depends not only on the area but on the square of the distance of the material from the axis.
- $3$ times.
~ This is the ratio of the section moduli $W$, which contain $h^2$, not $h^3$.
+ $9$ times.
- $27$ times.
~ You took into account only $h^3$; the width $b$ also changes when the rectangle is turned and takes away one factor of $3$.
> $\dfrac{20 \cdot 60^3}{12} = 360000$ against $\dfrac{60 \cdot 20^3}{12} = 40000\,\mathrm{mm^4}$. The ratio is $\left(\dfrac{60}{20}\right)^2 = 9$.

? A server rack shelf made of sheet metal $1\,\mathrm{mm}$ thick sagged too much. The manufacturer folded the edges downwards. Why is the shelf now much stiffer, although it has almost the same mass?
- Because folding the sheet hardens the material and increases the elastic modulus.
~ The elastic modulus is a property of the material and practically does not change with shaping.
- Because the area of the cross-section has increased.
~ The area hardly changes, since the sheet is the same. What changes is the distribution.
+ Because part of the material is now far from the neutral axis, and this part contributes with the square of the distance.
> The folded edges act as webs: by Steiner's theorem they contribute $a^2 A$, and their own height appears to the third power. $I$ and $W$ therefore increase by a large factor.

:::simboli
S_y | first moment of area about the $y$ axis | S_y = \int_A z\,\mathrm{d}A | mm^3
I_y | second moment of area about the $y$ axis | I_y = \int_A z^2\,\mathrm{d}A | mm^4
I_z | second moment of area about the $z$ axis | I_z = \int_A y^2\,\mathrm{d}A | mm^4
I_{yz} | product moment of area (deviation moment) | I_{yz} = \int_A y z\,\mathrm{d}A | mm^4 | can be negative
I_{y_T} | second moment of area about the parallel centroidal axis | | mm^4
I_{y_T,i} | own second moment of area of part $i$ | | mm^4 | about the centroid of the part
I_{y'} | second moment of area about the rotated axis $y'$ | | mm^4
A | area of the cross-section | | mm^2
A_i | area of part $i$ | | mm^2
\mathrm{d}A | small piece of area | | mm^2
y | horizontal coordinate in the cross-section | | mm
z | vertical coordinate in the cross-section | | mm
z_i | position of the centroid of part $i$ | | mm
z_T | position of the overall centroid | z_T = \frac{\sum A_i z_i}{\sum A_i} | mm
a | distance between the parallel axes | | mm
a_i | distance of the centroid of the part from the overall centroid | | mm
b | width of the cross-section along the axis | | mm
h | height of the cross-section perpendicular to the axis | | mm
I_s | mean value of the second moments of area | I_s = \frac{I_y + I_z}{2} | mm^4
R | radius of the circle of second moments of area | | mm^4 | auxiliary quantity
I_1, I_2, I_{1,2} | principal second moments of area | I_{1{,}2} = I_s \pm R | mm^4 | $I_1$ the largest, $I_2$ the smallest
I | second moment of area of a rectangle about its centroidal axis | I = \frac{b h^3}{12} | mm^4
\varphi_0 | angle of the principal axis from the $y$ axis | | ° | measured from $y$ towards $z$
\varphi | angle of rotation of the axes | | ° | measured from $y$ towards $z$
y', z' | coordinates in the rotated system | | mm
I_{y'z'} | product moment of area about the rotated axes | | mm^4
\zeta | distance from the centroidal axis | | mm
W, W_y | section modulus | W_y = \frac{I_y}{e_{\max}} | mm^3
e_{\max} | distance to the farthest fibre | | mm | from the neutral axis
\sigma_{\max} | maximum bending stress | \sigma_{\max} = \frac{M}{W_y} | MPa
\sigma_{\mathrm{allow}} | allowable stress | | MPa
M | bending moment | | N\,mm
:::
