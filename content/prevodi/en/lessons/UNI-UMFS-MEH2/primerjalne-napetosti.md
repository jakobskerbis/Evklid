---
izvirnik: 6ea073e56551
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a stick of dry spaghetti, hold it at both ends and twist it until it breaks. Look at the fracture: it is not a straight cross-section but an oblique helix, at approximately $45^\circ$ to the axis. Then just bend another stick. It breaks almost straight across.

In twisting, only a shear stress $\tau$ acts in the cross-section, yet the spaghetti broke along a surface where the shear stress is not the greatest. The shaft of a food processor is bent and twisted at the same time, and the wall of a cream whipper is stressed in two directions. From a tensile test, however, we know only a single number, the yield strength. How do we compare such a complicated state with a single number? The answer is given by **failure theories** and **equivalent stresses**.

## Razlaga

**Step 1: a single number from the test.** In a tensile test only one stress $\sigma$ acts. Ductile steel starts to yield permanently at the **yield strength** $R_e$, while a brittle material (glass, cast iron, ceramics, dry pasta) breaks at the **tensile strength** $R_m$. The allowable stress is $\sigma_{\mathrm{allow}} = \dfrac{R_e}{\nu}$, where $\nu$ is the safety factor.

*Preveri:* $R_e = 240\,\mathrm{MPa}$ and $\nu = 2$. What is $\sigma_{\mathrm{allow}}$? (Odgovor: $120\,\mathrm{MPa}$.)

**Step 2: the idea of the equivalent stress.** In a machine the stress state is multiaxial. The **equivalent stress** $\sigma_{\mathrm{eq}}$ is the uniaxial stress that is *equally dangerous* for the material as the given multiaxial state. The strength condition is then simple:

$$\sigma_{\mathrm{eq}} \le \sigma_{\mathrm{allow}}$$

How to calculate $\sigma_{\mathrm{eq}}$ from the state is given by a failure theory. Each theory chooses one quantity that is supposed to decide the failure.

*Preveri:* what is $\sigma_{\mathrm{eq}}$ in pure tension with $\sigma = 90\,\mathrm{MPa}$? (Odgovor: $90\,\mathrm{MPa}$, since this is already a uniaxial state.)

**Step 3: the principal stresses in order.** From the lesson on plane stress you know how to calculate the principal stresses in the plane (there $\sigma_1$ and $\sigma_2$); here we denote them by $\sigma'$ and $\sigma''$, because we need the indices for ordering all three. The third principal stress, perpendicular to the plane, is $0$. We order all three by size: $\sigma_1 \ge \sigma_2 \ge \sigma_3$. The zero gets its place in the order like any other value.

*Preveri:* $\sigma' = 80\,\mathrm{MPa}$, $\sigma'' = -20\,\mathrm{MPa}$. What are $\sigma_1$, $\sigma_2$, $\sigma_3$? (Odgovor: $80$, $0$ and $-20\,\mathrm{MPa}$.)

**Step 4: brittle materials, maximum normal stress.** A brittle material breaks when the greatest tensile stress reaches $R_m$. This theory (Rankine) is the simplest:

$$\sigma_{\mathrm{eq}} = \sigma_1$$

In pure twisting the principal stresses are $\sigma_1 = \tau$ and $\sigma_3 = -\tau$.

:::premisli
On which surface does $\sigma_1 = \tau$ act in pure twisting (remember Mohr's circle)? Why did the spaghetti therefore break along a helix at $45^\circ$ and not along the cross-section, where the shear stress is greatest?
---
Because it is brittle. It does not care about shear but about tensile stress. In pure twisting the greatest tensile stress $\sigma_1 = \tau$ acts perpendicular to the surfaces at $45^\circ$, so the crack follows them and winds into a helix.
:::

**Step 5: ductile materials, Tresca.** Steel yields because crystal planes slip over one another. Slip is caused by shear. Tresca therefore states: yielding begins when the maximum shear stress reaches the value from the tensile test. In any state $\tau_{\max} = \dfrac{\sigma_1 - \sigma_3}{2}$, and in the test $\tau_{\max} = \dfrac{R_e}{2}$. When we equate the two halves:

$$\sigma_{\mathrm{eq}} = \sigma_1 - \sigma_3$$

*Preveri:* the state $80$, $0$, $-20\,\mathrm{MPa}$. (Odgovor: $\sigma_{\mathrm{eq}} = 100\,\mathrm{MPa}$.)

**Step 6: ductile materials, von Mises.** Tresca takes into account only the greatest and the smallest stress, but not the middle one $\sigma_2$. The von Mises theory (also called the distortion energy theory) takes all three differences into account:

$$\sigma_{\mathrm{eq}} = \sqrt{\tfrac{1}{2}\left[(\sigma_1 - \sigma_2)^2 + (\sigma_2 - \sigma_3)^2 + (\sigma_3 - \sigma_1)^2\right]}$$

It agrees with measurements on ductile metals better than Tresca. Hydrostatic pressure (all three stresses equal) gives $\sigma_{\mathrm{eq}} = 0$: uniform compression from all sides does not change the shape, and the metal does not yield.

*Preveri:* uniaxial tension $\sigma_1 = \sigma$, $\sigma_2 = \sigma_3 = 0$. What does the formula give? (Odgovor: $\sqrt{\tfrac12 (\sigma^2 + \sigma^2)} = \sigma$, as it must.)

**Step 7: bending and torsion together.** In a shaft a normal stress $\sigma$ (bending) and a shear stress $\tau$ (torsion) act in the same fibre, while the other normal stress is $0$. The principal stresses need not be calculated separately, because the general formulas simplify (the derivation is in the section “More precisely”):

$$\sigma_{\mathrm{eq,M}} = \sqrt{\sigma^2 + 3\tau^2}$$

$$\sigma_{\mathrm{eq,T}} = \sqrt{\sigma^2 + 4\tau^2}$$

:::premisli
For pure shear ($\sigma = 0$), predict: what is $\sigma_{\mathrm{eq}}$ according to each theory, and which one is stricter?
---
Tresca gives $2\tau$, von Mises $\sqrt{3}\,\tau \approx 1.73\,\tau$. Tresca is stricter, by a factor of $\dfrac{2}{\sqrt3} \approx 1.155$, that is by $15.5\,\%$. This is the greatest difference between the theories in any state.
:::

**Step 8: a comparison in a table.** For some typical states ($\sigma_3 = 0$, except in shear):

| state | Tresca | von Mises |
|---|---|---|
| tension $\sigma$ | $\sigma$ | $\sigma$ |
| biaxial $\sigma,\ \sigma$ | $\sigma$ | $\sigma$ |
| biaxial $\sigma,\ \sigma/2$ | $\sigma$ | $0.866\,\sigma$ |
| shear $\tau$ ($\tau,\ 0,\ -\tau$) | $2\tau$ | $1.73\,\tau$ |

Tresca is always equal to or greater than von Mises, so it is on the safe side. For ductile metals designers mostly use von Mises, and Tresca for a quick, conservative estimate. For brittle materials the maximum normal stress theory applies.

## Rešeni primeri

### Example 1 (easier): the shaft of a stand mixer

In a surface fibre of the shaft of a dough stand mixer, a bending stress of $60\,\mathrm{MPa}$ and a shear stress due to torsion of $40\,\mathrm{MPa}$ act. The allowable stress is $120\,\mathrm{MPa}$. Calculate the equivalent stress according to both theories for ductile materials and find out whether the shaft is strong enough.

**Podatki:** $\sigma = 60\,\mathrm{MPa}$, $\tau = 40\,\mathrm{MPa}$, $\sigma_{\mathrm{allow}} = 120\,\mathrm{MPa}$
**Iščemo:** $\sigma_{\mathrm{eq,M}}$, $\sigma_{\mathrm{eq,T}}$ and whether $\sigma_{\mathrm{eq}} \le \sigma_{\mathrm{allow}}$ holds

:::formula
$\sigma_{\mathrm{eq,M}} = \sqrt{\sigma^2 + 3\tau^2}$, $\quad \sigma_{\mathrm{eq,T}} = \sqrt{\sigma^2 + 4\tau^2}$
:::

**Rešitev:**

1. Von Mises: $\sigma_{\mathrm{eq,M}} = \sqrt{60^2 + 3 \cdot 40^2} \approx 91.65\,\mathrm{MPa}$.
2. Tresca: $\sigma_{\mathrm{eq,T}} = \sqrt{60^2 + 4 \cdot 40^2} = 100\,\mathrm{MPa}$.
3. Both values are below $120\,\mathrm{MPa}$. Tresca is greater, as always.
4. Answer: $\sigma_{\mathrm{eq,M}} \approx 91.7\,\mathrm{MPa}$, $\sigma_{\mathrm{eq,T}} = 100\,\mathrm{MPa}$; the shaft is strong enough according to both theories.

### Example 2: the wall of a cream whipper

A whipped-cream siphon is a steel pressure vessel. In its wall the principal stresses in the plane are $\sigma_t = 45\,\mathrm{MPa}$ (hoop) and $\sigma_a = 22.5\,\mathrm{MPa}$ (axial), and the stress perpendicular to the wall is negligible. The yield strength of the steel is $R_e = 300\,\mathrm{MPa}$. What is the safety factor according to Tresca and according to von Mises?

**Podatki:** $\sigma_t = 45\,\mathrm{MPa}$, $\sigma_a = 22.5\,\mathrm{MPa}$, $\sigma_r \approx 0$, $R_e = 300\,\mathrm{MPa}$
**Iščemo:** $\nu_{\mathrm{T}}$ and $\nu_{\mathrm{M}}$

:::formula
$\sigma_{\mathrm{eq,T}} = \sigma_1 - \sigma_3$, $\quad \sigma_{\mathrm{eq,M}} = \sqrt{\tfrac{1}{2}\left[(\sigma_1 - \sigma_2)^2 + (\sigma_2 - \sigma_3)^2 + (\sigma_3 - \sigma_1)^2\right]}$, $\quad \nu = \dfrac{R_e}{\sigma_{\mathrm{eq}}}$
:::

**Rešitev:**

1. Ordering: $\sigma_1 = 45$, $\sigma_2 = 22.5$, $\sigma_3 = 0\,\mathrm{MPa}$. The zero is the smallest here, so it is $\sigma_3$.
2. Tresca: $\sigma_{\mathrm{eq,T}} = 45 - 0 = 45\,\mathrm{MPa}$. The difference $45 - 22.5$ would be wrong because it leaves out the third direction.
3. Von Mises: $\sigma_{\mathrm{eq,M}} = \sqrt{\tfrac{1}{2}\left[22.5^2 + 22.5^2 + 45^2\right]} \approx 38.97\,\mathrm{MPa}$.
4. Safety according to Tresca: $\nu_{\mathrm{T}} = \dfrac{300}{45} \approx 6.67$.
5. Safety according to von Mises: $\nu_{\mathrm{M}} = \dfrac{300}{38.97} \approx 7.70$.
6. Answer: $\nu_{\mathrm{T}} \approx 6.7$ and $\nu_{\mathrm{M}} \approx 7.7$. The siphon is safe with a large margin. Anyone who took $\sigma_1 - \sigma_2$ in Tresca would get a safety factor twice as large as it should be.

### Example 3 (harder): how much torque the shaft of a food processor can carry

The shaft of a food processor has a diameter of $d = 10\,\mathrm{mm}$ and is bent by a moment $M = 5\,\mathrm{N\,m}$. The steel has $R_e = 300\,\mathrm{MPa}$, and the required safety factor is $\nu = 2$. What is the greatest torque $T$ the shaft may carry according to von Mises? Then make the same estimate according to Tresca.

**Podatki:** $d = 10\,\mathrm{mm}$, $M = 5\,\mathrm{N\,m} = 5000\,\mathrm{N\,mm}$, $R_e = 300\,\mathrm{MPa}$, $\nu = 2$
**Iščemo:** the greatest $T$ according to von Mises and according to Tresca

:::formula
$\sigma = \dfrac{M}{W}$, $W = \dfrac{\pi d^3}{32}$; $\quad \tau = \dfrac{T}{W_p}$, $W_p = \dfrac{\pi d^3}{16}$; $\quad \sqrt{\sigma^2 + 3\tau^2} \le \sigma_{\mathrm{allow}}$
:::

**Rešitev:**

1. Allowable stress: $\sigma_{\mathrm{allow}} = \dfrac{300}{2} = 150\,\mathrm{MPa}$.
2. Section moduli: $W \approx 98.17\,\mathrm{mm^3}$ and $W_p \approx 196.35\,\mathrm{mm^3}$ (the polar one is twice as large).
3. Bending stress: $\sigma = \dfrac{5000}{98.17} \approx 50.93\,\mathrm{MPa}$.
4. From the condition we express $\tau$: $\tau_{\max} = \sqrt{\dfrac{150^2 - 50.93^2}{3}} \approx 81.46\,\mathrm{MPa}$. Bending already uses up part of the allowable stress, and only the rest is left for torsion.
5. Torque: $T = 81.46 \cdot 196.35 \approx 15994\,\mathrm{N\,mm}$, that is $T \approx 16.0\,\mathrm{N\,m}$.
6. With Tresca only the factor in front of $\tau^2$ changes. Calculate it yourself.

:::premisli
What is the greatest $T$ according to Tresca?
---
$\tau_{\max} = \sqrt{\dfrac{150^2 - 50.93^2}{4}} \approx 70.54\,\mathrm{MPa}$, then $T = 70.54 \cdot 196.35 \approx 13850\,\mathrm{N\,mm} \approx 13.9\,\mathrm{N\,m}$. Tresca allows less because it is stricter.
:::

## Pogoste napake

- **The zero forgotten in Tresca.** When both principal stresses in the plane are positive, the smallest is $\sigma_3 = 0$. Anyone who takes $\sigma' - \sigma''$ considers only the shear in the plane, not the maximum shear, which acts on surfaces outside it. For the siphon this would give $22.5$ instead of $45\,\mathrm{MPa}$.
- **$\sqrt{\sigma^2 + 3\tau^2}$ for every state.** This form holds when one normal stress is $0$ (bending with torsion), but not for an arbitrary state. For the state $\sigma_x$, $\sigma_y$, $\tau_{xy}$ first calculate the principal stresses and use the general formula.
- **“Von Mises is safer because it is newer.”** Quite the opposite: von Mises gives a smaller or equal $\sigma_{\mathrm{eq}}$. Tresca is more conservative, von Mises more accurate for ductile metals.
- **A ductile theory for a brittle material.** For a glass lid or a ceramic dish von Mises can overestimate the load capacity. Brittle materials fail because of tension, so use $\sigma_{\mathrm{eq}} = \sigma_1$ and compare with $R_m$.
- **Comparing with $\tau_{\mathrm{allow}}$.** $\sigma_{\mathrm{eq}}$ is a normal stress, and you compare it with $\sigma_{\mathrm{allow}}$ from the tensile test, not with the allowable shear stress.

## Povzetek

- The equivalent stress $\sigma_{\mathrm{eq}}$ is the uniaxial stress that is equally dangerous as the given state; the condition is $\sigma_{\mathrm{eq}} \le \sigma_{\mathrm{allow}}$.
- Always order the principal stresses $\sigma_1 \ge \sigma_2 \ge \sigma_3$, including the zero from the third direction.
- Brittle materials: $\sigma_{\mathrm{eq}} = \sigma_1$ (compare with $R_m$).
- Tresca: $\sigma_{\mathrm{eq}} = \sigma_1 - \sigma_3$; von Mises: the square root of half the sum of the squared differences.
- Bending with torsion: $\sqrt{\sigma^2 + 4\tau^2}$ (Tresca), $\sqrt{\sigma^2 + 3\tau^2}$ (von Mises).
- Tresca $\ge$ von Mises, by at most $15.5\,\%$ (pure shear).

## Za izpit

You need to be able to explain:
- the definition of the equivalent stress and the strength condition $\sigma_{\mathrm{eq}} \le \sigma_{\mathrm{allow}} = \dfrac{R_e}{\nu}$;
- how to order the principal stresses $\sigma_1 \ge \sigma_2 \ge \sigma_3$ in plane stress (with the zero from the third direction);
- the maximum normal stress theory (Rankine), for which materials it holds and with which strength you compare;
- the Tresca theory with its justification through $\tau_{\max} = \dfrac{\sigma_1 - \sigma_3}{2}$, and the von Mises theory with the general formula and its physical meaning (distortion energy, a hydrostatic state gives $0$);
- the derivation of the forms $\sqrt{\sigma^2 + 4\tau^2}$ and $\sqrt{\sigma^2 + 3\tau^2}$ for bending with torsion, and the condition for when they hold;
- the comparison of the theories: Tresca $\ge$ von Mises, the greatest difference $15.5\,\%$ in pure shear.

### Task 1

A steel shaft with a solid circular cross-section is loaded at its critical cross-section with a bending moment $M = 120\,\mathrm{N\,m}$ and a torque $T = 200\,\mathrm{N\,m}$. The yield strength is $R_e = 360\,\mathrm{MPa}$, the required safety factor $\nu = 2.4$. (a) Find the smallest shaft diameter according to von Mises and according to Tresca. (b) Diameters of $24$, $25$, $26$ and $28\,\mathrm{mm}$ are available. Which do you choose according to each theory? (c) For $d = 25\,\mathrm{mm}$ calculate the actual safety factor according to both theories.

**Rešitev:**

1. Allowable stress: $\sigma_{\mathrm{allow}} = \dfrac{360}{2.4} = 150\,\mathrm{MPa}$. Moments: $M = 120000\,\mathrm{N\,mm}$, $T = 200000\,\mathrm{N\,mm}$.
2. For a circular cross-section $W_p = 2W$, so $\sigma = \dfrac{M}{W}$ and $\tau = \dfrac{T}{2W}$. Von Mises: $\sigma_{\mathrm{eq,M}} = \sqrt{\dfrac{M^2}{W^2} + 3\,\dfrac{T^2}{4W^2}} = \dfrac{\sqrt{M^2 + 0.75\,T^2}}{W}$. Tresca: $\sigma_{\mathrm{eq,T}} = \dfrac{\sqrt{M^2 + T^2}}{W}$.
3. Numerator according to von Mises: $\sqrt{120000^2 + 0.75 \cdot 200000^2} \approx 210713\,\mathrm{N\,mm}$.
4. Numerator according to Tresca: $\sqrt{120000^2 + 200000^2} \approx 233238\,\mathrm{N\,mm}$.
5. Required section modulus according to von Mises: $W \ge \dfrac{210713}{150} \approx 1404.8\,\mathrm{mm^3}$. From $W = \dfrac{\pi d^3}{32}$ it follows that $d \ge \sqrt[3]{\dfrac{32 \cdot 1404.8}{\pi}} \approx 24.28\,\mathrm{mm}$.
6. According to Tresca: $W \ge \dfrac{233238}{150} \approx 1554.9\,\mathrm{mm^3}$ and $d \ge \sqrt[3]{\dfrac{32 \cdot 1554.9}{\pi}} \approx 25.11\,\mathrm{mm}$.
7. Choice: according to von Mises $d = 25\,\mathrm{mm}$ (a diameter of $24\,\mathrm{mm}$ is too small), according to Tresca $d = 26\,\mathrm{mm}$ (a diameter of $25\,\mathrm{mm}$ is very slightly too small).
8. For $d = 25\,\mathrm{mm}$: $W = \dfrac{\pi \cdot 25^3}{32} \approx 1534.0\,\mathrm{mm^3}$ and $W_p \approx 3068.0\,\mathrm{mm^3}$.
9. Stresses: $\sigma = \dfrac{120000}{1534.0} \approx 78.23\,\mathrm{MPa}$, $\tau = \dfrac{200000}{3068.0} \approx 65.19\,\mathrm{MPa}$.
10. $\sigma_{\mathrm{eq,M}} = \sqrt{78.23^2 + 3 \cdot 65.19^2} \approx 137.36\,\mathrm{MPa}$, $\sigma_{\mathrm{eq,T}} = \sqrt{78.23^2 + 4 \cdot 65.19^2} \approx 152.05\,\mathrm{MPa}$.
11. Safety factors: $\nu_{\mathrm{M}} = \dfrac{360}{137.36} \approx 2.62$, $\nu_{\mathrm{T}} = \dfrac{360}{152.05} \approx 2.37$.
12. Answer: the smallest diameter is $24.28\,\mathrm{mm}$ according to von Mises and $25.11\,\mathrm{mm}$ according to Tresca; you choose $25\,\mathrm{mm}$ and $26\,\mathrm{mm}$ respectively. A shaft with a diameter of $25\,\mathrm{mm}$ has $\nu_{\mathrm{M}} \approx 2.62$ (acceptable) and $\nu_{\mathrm{T}} \approx 2.37$ (just below the required $2.4$).

### Task 2

At a point on the surface of a machine part there is a plane stress state $\sigma_x = 120\,\mathrm{MPa}$, $\sigma_y = 60\,\mathrm{MPa}$, $\tau_{xy} = 40\,\mathrm{MPa}$. (a) Calculate the principal stresses and order them. (b) The part is made of steel with $R_e = 280\,\mathrm{MPa}$. Calculate the safety factor according to Tresca and according to von Mises. (c) An identical part is made of grey cast iron with a tensile strength of $R_m = 250\,\mathrm{MPa}$. Which theory do you use, and what is the safety against fracture?

**Rešitev:**

1. Principal stresses in the plane (from the lesson on plane stress): centre $\dfrac{120 + 60}{2} = 90\,\mathrm{MPa}$, radius $\sqrt{\left(\dfrac{120 - 60}{2}\right)^2 + 40^2} = 50\,\mathrm{MPa}$.
2. $\sigma' = 90 + 50 = 140\,\mathrm{MPa}$, $\sigma'' = 90 - 50 = 40\,\mathrm{MPa}$.
3. The third principal stress is $0$. Ordering: $\sigma_1 = 140$, $\sigma_2 = 40$, $\sigma_3 = 0\,\mathrm{MPa}$.
4. Tresca: $\sigma_{\mathrm{eq,T}} = 140 - 0 = 140\,\mathrm{MPa}$. The difference $140 - 40$ would be wrong, because the smallest stress is the zero.
5. Von Mises: $\sigma_{\mathrm{eq,M}} = \sqrt{\tfrac{1}{2}\left[100^2 + 40^2 + 140^2\right]} \approx 124.90\,\mathrm{MPa}$.
6. Steel: $\nu_{\mathrm{T}} = \dfrac{280}{140} = 2$ and $\nu_{\mathrm{M}} = \dfrac{280}{124.90} \approx 2.24$.
7. Grey cast iron is brittle, so the maximum normal stress theory applies: $\sigma_{\mathrm{eq}} = \sigma_1 = 140\,\mathrm{MPa}$. Safety against fracture: $\dfrac{250}{140} \approx 1.79$.
8. Answer: $\sigma_1 = 140$, $\sigma_2 = 40$, $\sigma_3 = 0\,\mathrm{MPa}$; for steel $\nu_{\mathrm{T}} = 2$ and $\nu_{\mathrm{M}} \approx 2.24$; for grey cast iron you use $\sigma_{\mathrm{eq}} = \sigma_1$ and get a safety factor of $\approx 1.79$ with respect to $R_m$.

### Task 3

Derive the equivalent stress according to Tresca and according to von Mises for a fibre in which a bending stress $\sigma$ and a torsional stress $\tau$ act. Then justify at what ratio $\dfrac{\tau}{\sigma}$ the theories differ most, and by how much.

**Rešitev:**

1. The state is $\sigma_x = \sigma$, $\sigma_y = 0$, $\tau_{xy} = \tau$. The principal stresses in the plane are $\dfrac{\sigma}{2} \pm \sqrt{\dfrac{\sigma^2}{4} + \tau^2}$.
2. The root is greater than $\dfrac{|\sigma|}{2}$ (if $\tau \ne 0$), so one principal stress is positive and the other negative. The zero from the third direction is in between: $\sigma_2 = 0$.
3. Tresca: $\sigma_{\mathrm{eq,T}} = \sigma_1 - \sigma_3 = 2\sqrt{\dfrac{\sigma^2}{4} + \tau^2} = \sqrt{\sigma^2 + 4\tau^2}$.
4. Von Mises with $\sigma_2 = 0$: $\sigma_{\mathrm{eq}}^2 = \tfrac{1}{2}\left[\sigma_1^2 + \sigma_3^2 + (\sigma_3 - \sigma_1)^2\right] = \sigma_1^2 - \sigma_1\sigma_3 + \sigma_3^2 = (\sigma_1 + \sigma_3)^2 - 3\sigma_1\sigma_3$.
5. The sum is $\sigma_1 + \sigma_3 = \sigma$, the product $\sigma_1\sigma_3 = \dfrac{\sigma^2}{4} - \left(\dfrac{\sigma^2}{4} + \tau^2\right) = -\tau^2$. It follows that $\sigma_{\mathrm{eq,M}} = \sqrt{\sigma^2 + 3\tau^2}$.
6. Ratio of the theories: $\dfrac{\sigma_{\mathrm{eq,T}}}{\sigma_{\mathrm{eq,M}}} = \sqrt{\dfrac{\sigma^2 + 4\tau^2}{\sigma^2 + 3\tau^2}} = \sqrt{1 + \dfrac{\tau^2}{\sigma^2 + 3\tau^2}}$. At $\tau = 0$ it is $1$ (pure bending, the theories agree).
7. The fraction $\dfrac{\tau^2}{\sigma^2 + 3\tau^2}$ increases as $\dfrac{\tau}{\sigma}$ increases, and is at most $\dfrac{1}{3}$ at $\sigma = 0$. The greatest ratio is therefore $\sqrt{\dfrac{4}{3}} = \dfrac{2}{\sqrt{3}} \approx 1.155$.
8. Answer: $\sigma_{\mathrm{eq,T}} = \sqrt{\sigma^2 + 4\tau^2}$, $\sigma_{\mathrm{eq,M}} = \sqrt{\sigma^2 + 3\tau^2}$. These forms hold when the other normal stress in the plane is $0$. The theories differ most in pure shear ($\sigma = 0$, that is, torsion only): Tresca gives an equivalent stress greater by $15.5\,\%$.

## Drugače: Na sliki

Draw a plane with the axes $\sigma'$ (horizontal) and $\sigma''$ (vertical), and let the third stress be $0$. Every plane state is one point. The yield limit is a closed curve around the origin: inside is safe, outside the material yields.

- **Von Mises** is an **ellipse**, tilted by $45^\circ$, with its major axis along the line $\sigma' = \sigma''$.
- **Tresca** is a **hexagon** inscribed in the ellipse.
- They have six points in common: $(\pm R_e,\ 0)$, $(0,\ \pm R_e)$ and $(R_e,\ R_e)$, $(-R_e,\ -R_e)$. These are the uniaxial states and uniform biaxial tension and compression, where the theories give the same result.
- The greatest gap is on the line $\sigma'' = -\sigma'$, which is pure shear. There the hexagon is crossed at $\sigma' = 0.5\,R_e$, the ellipse only at $0.577\,R_e$.

| point | state | Tresca | von Mises |
|---|---|---|---|
| $(R_e,\ 0)$ | tension | limit | limit |
| $(R_e,\ R_e)$ | biaxial tension | limit | limit |
| $(0.55\,R_e,\ -0.55\,R_e)$ | shear | outside | inside |

The hexagon lies everywhere within the ellipse, so Tresca is on the safe side.

## Drugače: Bolj natančno

**Where $\sqrt{\sigma^2 + 4\tau^2}$ and $\sqrt{\sigma^2 + 3\tau^2}$ come from.** For $\sigma_x = \sigma$, $\sigma_y = 0$, $\tau_{xy} = \tau$ the principal stresses in the plane are $\dfrac{\sigma}{2} \pm \sqrt{\dfrac{\sigma^2}{4} + \tau^2}$. The first is positive, the second negative, so $\sigma_2 = 0$. Tresca: $\sigma_1 - \sigma_3 = 2\sqrt{\dfrac{\sigma^2}{4} + \tau^2} = \sqrt{\sigma^2 + 4\tau^2}$. For von Mises with $\sigma_2 = 0$ we get $\sigma_{\mathrm{eq}}^2 = \sigma_1^2 - \sigma_1\sigma_3 + \sigma_3^2$. Because $\sigma_1 + \sigma_3 = \sigma$ and $\sigma_1\sigma_3 = -\tau^2$, it follows that $\sigma_{\mathrm{eq}}^2 = \sigma^2 - 3\sigma_1\sigma_3 = \sigma^2 + 3\tau^2$.

**Distortion energy.** The strain energy density can be divided into a part that changes the volume and a part that changes the shape. For a linearly elastic isotropic material the second part is

$$u_d = \frac{(\sigma_1 - \sigma_2)^2 + (\sigma_2 - \sigma_3)^2 + (\sigma_3 - \sigma_1)^2}{12\,G}$$

where $G$ is the shear modulus. In uniaxial tension $u_d = \dfrac{\sigma^2}{6G}$. Von Mises states that yielding occurs when $u_d$ reaches the value from the test. Equating the two gives exactly the formula for $\sigma_{\mathrm{eq,M}}$. You get the same result from the shear stress on the octahedral plane, which is equally inclined to all three principal directions.

**Limits of the theories.** Both ductile theories assume that the hydrostatic part ($\sigma_1 = \sigma_2 = \sigma_3$) does not cause yielding and that the material is the same in tension and in compression. For brittle materials, which are much stronger in compression, the Mohr and Coulomb-Mohr theories are also used.

## Preveri se

? Which set of three correctly states what we calculate in each theory?
- brittle: $\sigma_1 - \sigma_3$; Tresca: $\sigma_1$; von Mises: $\sqrt{\sigma^2 + 3\tau^2}$
~ You have swapped brittle materials and Tresca. Brittle materials fail because of the greatest tension $\sigma_1$, and Tresca measures the shear $\sigma_1 - \sigma_3$.
+ brittle: $\sigma_1$; Tresca: $\sigma_1 - \sigma_3$; von Mises: $\sqrt{\sigma^2 + 3\tau^2}$
- brittle: $\sigma_1$; Tresca: $\sqrt{\sigma^2 + 3\tau^2}$; von Mises: $\sqrt{\sigma^2 + 4\tau^2}$
~ The factors are swapped. The larger factor $4$ belongs to the stricter theory, which is Tresca.
> Rankine: $\sigma_1$; Tresca: $\sigma_1 - \sigma_3$ or $\sqrt{\sigma^2 + 4\tau^2}$; von Mises: $\sqrt{\sigma^2 + 3\tau^2}$ for bending with torsion.

? A shaft is loaded in torsion only, $\tau = 50\,\mathrm{MPa}$. Approximately what is the equivalent stress according to von Mises?
- $50\,\mathrm{MPa}$
~ This is the shear stress itself. The equivalent stress is the uniaxial normal stress that is equally dangerous, and it is greater.
- $71\,\mathrm{MPa}$
~ This is $\sqrt{2}\,\tau$. In von Mises the factor in front of $\tau^2$ is $3$, not $2$.
+ $87\,\mathrm{MPa}$
- $100\,\mathrm{MPa}$
~ This is the result according to Tresca, $2\tau$. Von Mises gives less.
> $\sigma_{\mathrm{eq,M}} = \sqrt{3}\,\tau \approx 1.73 \cdot 50 \approx 87\,\mathrm{MPa}$.

? Why does dry spaghetti break along a helix at $45^\circ$ when twisted?
- Because in torsion the shear stress is greatest on surfaces at $45^\circ$.
~ In pure torsion the shear is greatest in the transverse and longitudinal sections. At $45^\circ$ the normal stress is greatest.
+ Because it is brittle and breaks along the surface on which the greatest tensile stress $\sigma_1 = \tau$ acts.
- Because according to Tresca ductile materials yield at $45^\circ$.
~ Spaghetti is not ductile: it does not yield but breaks at once. Tresca describes the yielding of ductile metals.
> In pure torsion $\sigma_1 = \tau$ acts on the surface at $45^\circ$. A brittle material follows the greatest tension, so the crack turns into a helix.

? In a shaft the bending stress is $\sigma = 120\,\mathrm{MPa}$ and the allowable stress is $150\,\mathrm{MPa}$. What is the greatest allowable shear stress $\tau$ according to Tresca?
- $30\,\mathrm{MPa}$
~ You subtracted the stresses directly. Under the root it is the squares that are added: $\sigma^2 + 4\tau^2 \le \sigma_{\mathrm{allow}}^2$.
+ $45\,\mathrm{MPa}$
- $52\,\mathrm{MPa}$
~ You used von Mises (factor $3$). Tresca has the factor $4$ and allows less.
- $15\,\mathrm{MPa}$
~ This is $\dfrac{150 - 120}{2}$, a linear subtraction instead of squares.
> $\tau = \sqrt{\dfrac{150^2 - 120^2}{4}} = \sqrt{\dfrac{8100}{4}} = 45\,\mathrm{MPa}$.

? A glass saucepan lid is loaded biaxially in the middle: $\sigma' = 30\,\mathrm{MPa}$, $\sigma'' = 20\,\mathrm{MPa}$. What do you use to judge whether it will break?
- The von Mises $\sigma_{\mathrm{eq}} \approx 26\,\mathrm{MPa}$ and the yield strength.
~ Glass has no yield strength and does not yield. Von Mises describes ductile metals.
- The Tresca $\sigma_{\mathrm{eq}} = 10\,\mathrm{MPa}$, the difference of the two stresses.
~ Tresca does not apply to brittle materials; moreover, $\sigma_3 = 0$, so it would be $30\,\mathrm{MPa}$, not $10$.
+ The greatest tensile stress $\sigma_1 = 30\,\mathrm{MPa}$ and the tensile strength of glass $R_m$.
> Glass is brittle: it breaks when $\sigma_1$ reaches $R_m$. Therefore $\sigma_{\mathrm{eq}} = \sigma_1 = 30\,\mathrm{MPa}$.

:::simboli
\sigma_{\mathrm{eq}} | equivalent stress | | MPa | uniaxial, equally dangerous stress
\sigma_{\mathrm{eq,M}} | equivalent stress according to von Mises | \sigma_{\mathrm{eq,M}} = \sqrt{\sigma^2 + 3\tau^2} | MPa | form for bending with torsion
\sigma_{\mathrm{eq,T}} | equivalent stress according to Tresca | \sigma_{\mathrm{eq,T}} = \sigma_1 - \sigma_3 | MPa
\sigma_{\mathrm{allow}} | allowable stress | \sigma_{\mathrm{allow}} = \frac{R_e}{\nu} | MPa
\sigma_1, \sigma_2, \sigma_3 | principal stresses in order of size | | MPa | $\sigma_1 \ge \sigma_2 \ge \sigma_3$
\sigma | normal (bending) stress | \sigma = \frac{M}{W} | MPa
\tau | shear (torsional) stress | \tau = \frac{T}{W_p} | MPa
R_e | yield strength | | MPa
R_m | tensile strength | | MPa | for brittle materials
\nu | safety factor | \nu = \frac{R_e}{\sigma_{\mathrm{eq}}} | –
M | bending moment | | N\,mm
T | torque | | N\,mm
W | section modulus in bending | W = \frac{\pi d^3}{32} | mm^3 | for a circular cross-section
W_p | polar section modulus | W_p = \frac{\pi d^3}{16} | mm^3 | for a circular cross-section
d | diameter of the shaft | | mm
u_d | distortion energy density | | J/m^3
G | shear modulus | | MPa
\pi | the number pi | | 
:::
