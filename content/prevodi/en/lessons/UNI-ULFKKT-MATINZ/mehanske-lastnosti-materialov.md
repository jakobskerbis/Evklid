---
izvirnik: 41f150d8c229
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During the Second World War several thousand Liberty-class cargo ships were built in the USA. To make them quickly and cheaply, the hulls were welded instead of riveted. Some of the ships suddenly cracked in the cold sea, a few even breaking in two, although they were not overloaded. Investigations showed that the steel was strong enough, but at low temperature it was **brittle**. It could not withstand an impact or a crack.

Since then, steel has not been bought by price per kilogram alone. The test report (certificate) lists the numbers that tell you what you are paying for: yield strength, tensile strength, elongation, and impact toughness at a specified temperature. The structural steel designation S355J2, for example, tells you that the yield strength is at least $355\,\mathrm{MPa}$ and that at $-20\,^\circ\mathrm{C}$ a test piece absorbs at least $27\,\mathrm{J}$ on impact. How we measure these numbers and what they mean is the subject of this topic.

## Razlaga

**The tensile test on an actual test piece.** We clamp a round steel test piece of diameter $d_0 = 10.0\,\mathrm{mm}$ in a tensile testing machine. On it we mark the gauge length $L_0 = 50.0\,\mathrm{mm}$. The machine slowly stretches it and records the force $F$ and the extension $\Delta L$.

| point | $F$ [kN] | what we see |
|---|---|---|
| elastic region | $12.0$ | extension $0.0364\,\mathrm{mm}$, disappears after unloading |
| yield point | $28.3$ | the test piece starts to lengthen permanently |
| maximum force | $41.6$ | a constriction (neck) forms in one place |
| fracture | – | $L_u = 61.0\,\mathrm{mm}$, diameter at the neck $6.0\,\mathrm{mm}$ |

**From force to stress.** A thicker test piece withstands a larger force, so we divide the force by the original cross-section $S_0 = \pi d_0^2/4 = 78.54\,\mathrm{mm^2}$. We get the **engineering (nominal) stress** $\sigma = F/S_0$ in $\mathrm{MPa}$ ($1\,\mathrm{MPa} = 1\,\mathrm{N/mm^2}$). At $12.0\,\mathrm{kN}$ we have $\sigma \approx 152.8\,\mathrm{MPa}$. We divide the extension by $L_0$ and get the **strain** (relative extension) $\varepsilon = \Delta L/L_0 = 7.28 \cdot 10^{-4}$. In this way the result does not depend on the size of the test piece.

**Elasticity.** *Hooke's law:* let a bar be loaded uniaxially (force along the axis, uniform over the cross-section) and let the stress not exceed the **proportional limit** (the greatest stress up to which $\sigma$ is still proportional to $\varepsilon$). Then the stress is proportional to the strain, $\sigma = E\,\varepsilon$, and the deformation disappears after unloading. For our test piece $E = 152.8\,\mathrm{MPa} / 7.28 \cdot 10^{-4} \approx 2.10 \cdot 10^5\,\mathrm{MPa} = 210\,\mathrm{GPa}$. The **modulus of elasticity** $E$ tells us the stiffness: it depends on the bonds between the atoms, so almost all steels have about $210\,\mathrm{GPa}$. From $\dfrac{F}{S_0} = E\dfrac{\Delta L}{L_0}$ follows the extension of the bar $\Delta L = \dfrac{F L_0}{E S_0}$. At the same time the bar contracts transversely; the transverse strain is $\varepsilon_\mathrm{q} = -\nu\,\varepsilon$; Poisson's ratio $\nu$ is around $0.3$ for steels.

:::premisli
A designer wants a tension bar to stretch less under the same small load. So he replaces ordinary annealed steel with quenched steel, which is considerably stronger. Will the bar really stretch less?
---
No. The extension in the elastic region is determined by $E$, and this is about $210\,\mathrm{GPa}$ for both. Heat treatment shifts the yield strength but hardly changes the stiffness.
:::

**Yield strength and tensile strength.** When **dislocations** (line defects in the crystal lattice) start to glide, the metal deforms permanently. The stress at which this happens is the **yield strength** $R_e = 28\,300\,\mathrm{N}/78.54\,\mathrm{mm^2} \approx 360\,\mathrm{MPa}$. For steels without a pronounced yield point we read off the **proof strength** $R_{p0{,}2}$ instead: the stress at which $0.2\,\%$ of permanent strain would remain after unloading. On the diagram we find it as the intersection of the curve with a line parallel to the elastic line and shifted by $\varepsilon = 0.002$. The maximum force gives the **tensile strength** $R_m = 41\,600\,\mathrm{N}/78.54\,\mathrm{mm^2} \approx 530\,\mathrm{MPa}$. We design structures according to $R_e$, since a permanently bent beam is no longer usable.

**Elastic energy.** If the curve is a straight line up to the yield strength (for steels the proportional limit is almost equal to $R_e$), then up to $R_e$ the material stores work per unit volume equal to the area of the triangle under the line: $U_\mathrm{p} = \tfrac12 R_e\,\varepsilon_e = \dfrac{R_e^2}{2E}$, since $\varepsilon_e = R_e/E$. The unit is $\mathrm{MPa} = \mathrm{MJ/m^3}$.

**Ductility.** How much a material stretches before fracture is given by the **elongation after fracture** $A = (L_u - L_0)/L_0 = 22.0\,\%$ and the **reduction of area** $Z = (S_0 - S_u)/S_0 = 64.0\,\%$, where $S_u = 28.27\,\mathrm{mm^2}$ is the cross-section at the neck. For a round cross-section $S = \pi d^2/4$, so $\pi/4$ cancels and $Z = 1 - \dfrac{d_u^2}{d_0^2}$. Large $A$ and $Z$ mean that the material gives a warning by visible deformation before it fractures.

**Generalisation: the $\sigma$–$\varepsilon$ curve.** All these points lie on one curve: first a steep straight line (gradient $E$), then yielding, work hardening (the stress rises again because the dislocations hinder one another) up to $R_m$, and after necking a drop until fracture. A brittle material, e.g. grey cast iron, breaks right at the end of the straight line, with almost no permanent deformation.

**True stress.** The true stress uses the instantaneous cross-section: $\sigma_\mathrm{p} = F/S$. Let the test piece deform uniformly (before necking) and let the volume be conserved during plastic deformation. Then $\sigma_\mathrm{p} = \sigma(1 + \varepsilon)$. *Proof:* from $S L = S_0 L_0$ and $L = L_0(1 + \varepsilon)$ it follows that $S = \dfrac{S_0}{1 + \varepsilon}$, so $\sigma_\mathrm{p} = \dfrac{F(1+\varepsilon)}{S_0} = \sigma(1 + \varepsilon)$. After $R_m$ the deformation concentrates in the neck and this relation no longer holds: the force falls, so the engineering stress (the falling force divided by the constant $S_0$) drops, while the true stress rises all the way to fracture, because the cross-section at the neck decreases even faster than the force.

**Hardness.** The tensile test destroys the test piece, so in practice we often measure **hardness**, the resistance to indentation. In the **Vickers** method we press in a diamond pyramid with a force $F$ and measure the diagonals of the indentation. In the **Brinell** method we press in a hard metal ball (tungsten carbide), and in the **Rockwell** method we measure the depth of the indentation. A larger indentation means a softer material. For steels, approximately, $R_m \approx 3.3 \cdot \mathrm{HV}$ (in $\mathrm{MPa}$), so hardness gives a quick estimate of the strength without cutting up the part.

**Toughness.** **Impact toughness** tells us how much energy a material absorbs when it is broken by an impact. In the **Charpy** test a pendulum released from a height $h_1$ breaks a V-notched test piece and rises only to $h_2$. The absorbed energy is $\mathrm{KV} = m g (h_1 - h_2)$ in joules. *Derivation:* in its extreme positions the pendulum is at rest, so the difference between its potential energies $mgh_1 - mgh_2$ equals the energy it gave to the test piece; here $h$ is measured for the centre of gravity of the pendulum, and friction and air resistance are neglected. In practice these losses are measured with a swing without a test piece and subtracted. Steels with the body-centred cubic lattice BCC (ferrite) have a **transition temperature**: above it they fracture in a ductile manner with a lot of energy, below it in a brittle manner with little. Metals with the face-centred cubic lattice FCC (austenitic stainless steel, aluminium, copper) do not have this transition. This explained the Liberty ships.

:::premisli
In quenching we cool steel rapidly and **martensite** forms, a lattice supersaturated with carbon and highly strained. How do the hardness and the toughness change, and why do we then temper the steel (reheat it to a moderate temperature)?
---
The hardness increases greatly, but the toughness falls, because martensite is strained and brittle. By tempering we sacrifice some of the hardness to regain toughness.
:::

## Rešeni primeri

### Example 1 (easier): Vickers hardness

On a steel sample we use a force of $294.2\,\mathrm{N}$ (HV30) and measure the diagonals of the indentation as $0.510\,\mathrm{mm}$ and $0.530\,\mathrm{mm}$. What is the hardness?

**Podatki:** $F = 294.2\,\mathrm{N}$, $d_1 = 0.510\,\mathrm{mm}$, $d_2 = 0.530\,\mathrm{mm}$
**Iščemo:** the hardness $\mathrm{HV}$

:::formula
$\mathrm{HV} = 0.1891\,\dfrac{F}{d^2}$, $F$ in N, $d = \dfrac{d_1 + d_2}{2}$ in mm (for the origin of the constant see the section “More precisely”)
:::

**Rešitev:**

1. Mean diagonal: $d = \dfrac{0.510 + 0.530}{2} = 0.520\,\mathrm{mm}$; we take the mean because the indentation is never perfectly square.
2. $d^2 = 0.520^2 = 0.2704\,\mathrm{mm^2}$.
3. $\mathrm{HV} = 0.1891 \cdot \dfrac{294.2}{0.2704} \approx 206$.
4. Answer: the hardness is approximately $206\,\mathrm{HV30}$.

### Example 2: which bar is cheaper per unit of load capacity

A steel merchant sells round bars of diameter $8.0\,\mathrm{mm}$. A metre of S235 bar costs €$2.40$, a metre of S355 €$2.90$. With which do you pay less for each kilonewton of force that the bar withstands up to the yield strength?

**Podatki:** $d = 8.0\,\mathrm{mm}$, $R_{e1} = 235\,\mathrm{MPa}$, $R_{e2} = 355\,\mathrm{MPa}$, price €$2.40$ and €$2.90$ per metre
**Iščemo:** the forces $F_1$, $F_2$ and the price per kN

:::formula
$F = R_e \cdot S$, $S = \dfrac{\pi d^2}{4}$; price per kN $= \dfrac{\text{price}}{F}$
:::

**Rešitev:**

1. Cross-section: $S = \dfrac{\pi \cdot 8.0^2}{4} \approx 50.27\,\mathrm{mm^2}$.
2. S235: $F_1 = 235\,\mathrm{N/mm^2} \cdot 50.27\,\mathrm{mm^2} \approx 11\,810\,\mathrm{N} \approx 11.8\,\mathrm{kN}$.
3. S355: $F_2 = 355\,\mathrm{N/mm^2} \cdot S \approx 17\,840\,\mathrm{N} \approx 17.8\,\mathrm{kN}$ (with the unrounded $S$).
4. Price per kN: $\dfrac{2.40}{11.81} \approx 0.203$ euros and $\dfrac{2.90}{17.84} \approx 0.163$ euros.
5. Answer: the dearer S355 bar is about one fifth cheaper per unit of load capacity, because the strength increases more than the price.

### Example 3 (harder): is the cheaper offer really cheaper?

For an outdoor crane that will operate in winter down to $-20\,^\circ\mathrm{C}$ we need $2400\,\mathrm{kg}$ of steel plate. Supplier A sells S355JR at $1.10$ €/kg, supplier B S355J2 at $1.18$ €/kg. We release a Charpy pendulum of mass $20.0\,\mathrm{kg}$ (heights are measured for its centre of gravity) from a height of $1.50\,\mathrm{m}$. Without a test piece it rises to $1.49\,\mathrm{m}$ because of friction and air resistance. After breaking a test piece from offer A, cooled to $-20\,^\circ\mathrm{C}$, it rises to $1.38\,\mathrm{m}$. The requirement is at least $27\,\mathrm{J}$. (a) What is the impact toughness of steel A, corrected for losses? (b) What is the greatest height to which the pendulum could rise for the test piece to be acceptable? (c) Which offer do we choose, and how much more do we pay?

**Podatki:** $m_{\text{pl}} = 2400\,\mathrm{kg}$; $1.10$ €/kg and $1.18$ €/kg; $m = 20.0\,\mathrm{kg}$; $h_1 = 1.50\,\mathrm{m}$; $h_0 = 1.49\,\mathrm{m}$ (free swing); $h_2 = 1.38\,\mathrm{m}$; $g = 9.81\,\mathrm{m/s^2}$; requirement $\mathrm{KV} \ge 27\,\mathrm{J}$ at $-20\,^\circ\mathrm{C}$
**Iščemo:** $\mathrm{KV}$ of steel A at $-20\,^\circ\mathrm{C}$, the greatest permissible $h_2$, the choice and the difference in price

:::formula
$\mathrm{KV} = m g (h_0 - h_2)$, where $h_0$ takes the losses into account; $h_{2,\max} = h_0 - \dfrac{\mathrm{KV}_{\min}}{m g}$; difference in price $= m_{\text{pl}} \cdot \Delta(\text{price per kg})$
:::

**Rešitev:**

1. Height difference: $h_1 - h_2 = 1.50 - 1.38 = 0.12\,\mathrm{m}$, which without correction gives $20.0 \cdot 9.81 \cdot 0.12\,\mathrm{J} \approx 23.5\,\mathrm{J}$.
2. Losses: the free swing loses $20.0 \cdot 9.81 \cdot 0.01\,\mathrm{J} \approx 1.96\,\mathrm{J}$, which the test piece did not absorb.
3. Corrected value: $\mathrm{KV} = 20.0 \cdot 9.81 \cdot (1.49 - 1.38)\,\mathrm{J} \approx 21.6\,\mathrm{J}$, which is less than $27\,\mathrm{J}$: at this temperature steel A is below its transition temperature and fractures in a brittle manner.
4. Conversely: the test piece should absorb at least $27\,\mathrm{J}$, which corresponds to a height of $\dfrac{27}{20.0 \cdot 9.81}\,\mathrm{m} \approx 0.138\,\mathrm{m}$, so $h_{2,\max} = 1.49 - 0.1376 \approx 1.35\,\mathrm{m}$.
5. Steel B has the designation J2, which guarantees $27\,\mathrm{J}$ precisely at $-20\,^\circ\mathrm{C}$.
6. Difference in price: $2400 \cdot (1.18 - 1.10) = 192$ euros.
7. Answer: at $-20\,^\circ\mathrm{C}$ steel A has only about $21.6\,\mathrm{J}$ (the pendulum could rise to at most $1.35\,\mathrm{m}$), so we choose offer B; reliability in winter costs €$192$ more, which is little compared with the consequences of a brittle fracture.

### Example 4: your turn – ductility from a tensile test

A steel test piece has $d_0 = 8.0\,\mathrm{mm}$ and $L_0 = 80.0\,\mathrm{mm}$. After fracture we fit the two parts together: $L_u = 92.0\,\mathrm{mm}$, diameter at the neck $d_u = 6.4\,\mathrm{mm}$. Calculate the elongation after fracture $A$ and the reduction of area $Z$.

**Podatki:** $d_0 = 8.0\,\mathrm{mm}$, $L_0 = 80.0\,\mathrm{mm}$, $L_u = 92.0\,\mathrm{mm}$, $d_u = 6.4\,\mathrm{mm}$
**Iščemo:** $A$ and $Z$ in per cent

:::formula
$A = \dfrac{L_u - L_0}{L_0} \cdot 100\,\%$, $Z = \left(1 - \dfrac{d_u^2}{d_0^2}\right) \cdot 100\,\%$
:::

**Rešitev:**

1. Extension: $L_u - L_0 = 92.0 - 80.0 = 12.0\,\mathrm{mm}$.
2. Ratio of the diameters: $\dfrac{d_u}{d_0} = \dfrac{6.4}{8.0} = 0.80$; for the reduction of area we square it, because the cross-section is proportional to the square of the diameter.
3. Finish it yourself, then check:

:::premisli
What are $A$ and $Z$?
---
$A = \dfrac{12.0}{80.0} \cdot 100\,\% = 15.0\,\%$ and $Z = (1 - 0.64) \cdot 100\,\% = 36\,\%$.
:::

## Pogoste napake

- **Stress with the cross-section at the neck.** If you calculate $R_m$ with the final cross-section $S_u$, you get a value more than twice as large. Engineering stresses are always divided by the original $S_0$.
- **The diameter instead of the radius.** $S = \pi d^2$ gives a cross-section four times too large and a stress four times too small. The correct formula is $S = \pi d^2/4$.
- **“A stronger steel is also stiffer.”** Heat treatment and alloying change $R_e$ and $R_m$, but the modulus $E$ stays around $210\,\mathrm{GPa}$. You increase stiffness with a larger cross-section, not with a better steel.
- **“Hard means tough.”** Quenched martensite is very hard, but brittle. Hardness and toughness are often mutually exclusive; tempering gives us a compromise.
- **Toughness without a temperature.** $\mathrm{KV} = 100\,\mathrm{J}$ at room temperature says nothing about winter. Ferritic steels have a transition temperature, so the value on the test report is always tied to a temperature.

## Povzetek

- Tensile test: $\sigma = F/S_0$, $\varepsilon = \Delta L/L_0$; elastic region $\sigma = E\,\varepsilon$, for steels $E \approx 210\,\mathrm{GPa}$.
- The yield strength $R_e$ (or $R_{p0{,}2}$) is the onset of permanent deformation, the tensile strength is $R_m = F_{\max}/S_0$; we design according to $R_e$.
- Ductility: elongation after fracture $A$ and reduction of area $Z$.
- Hardness (Vickers, Brinell, Rockwell) is the resistance to indentation; for steels $R_m \approx 3.3 \cdot \mathrm{HV}$.
- Impact toughness (Charpy) $\mathrm{KV} = m g (h_1 - h_2)$; ferritic steels have a ductile–brittle transition temperature, austenitic steels and other metals with a face-centred lattice do not.
- Quenching increases the hardness and reduces the toughness; tempering restores some of the toughness.

## Za izpit

You must be able to explain:

- The definitions of engineering stress, strain, $R_e$, $R_{p0{,}2}$, $R_m$, $A$ and $Z$, and how to read them off the $\sigma$–$\varepsilon$ curve.
- Hooke's law with its conditions (uniaxial, below the proportional limit), the derivation of $\Delta L = \dfrac{F L_0}{E S_0}$ and of the elastic energy $\dfrac{R_e^2}{2E}$; why heat treatment hardly changes $E$.
- The proof of $\sigma_\mathrm{p} = \sigma(1 + \varepsilon)$ with its conditions, and the explanation of the drop of the engineering curve after $R_m$.
- The principles of hardness measurement (Vickers, Brinell, Rockwell) and the derivation of $\mathrm{KV} = mg(h_1 - h_2)$ with the correction for losses.
- The ductile–brittle transition temperature: for which lattices it occurs and why.

### Problem 1

We carry out a tensile test on a steel test piece with $d_0 = 12.0\,\mathrm{mm}$ and $L_0 = 60.0\,\mathrm{mm}$. At a force of $15.0\,\mathrm{kN}$ (elastic region) the extension is $0.0379\,\mathrm{mm}$, the proof strength corresponds to a force of $39.6\,\mathrm{kN}$, and the maximum force is $56.5\,\mathrm{kN}$. After fracture $L_u = 73.2\,\mathrm{mm}$ and the diameter at the neck is $7.8\,\mathrm{mm}$. (a) Determine $E$, $R_{p0{,}2}$, $R_m$, $A$ and $Z$. (b) What is the true stress at the maximum force if the engineering strain at that moment is $0.15$? (c) From this steel we make a round tension bar of length $2.0\,\mathrm{m}$ that carries $80\,\mathrm{kN}$, with a safety factor of $1.5$ with respect to $R_{p0{,}2}$. Choose the smallest whole-number diameter in millimetres and calculate the extension of the bar.

**Rešitev:**

1. $S_0 = \dfrac{\pi \cdot 12.0^2}{4} \approx 113.1\,\mathrm{mm^2}$.
2. $\sigma = \dfrac{15\,000}{113.1}\,\mathrm{MPa} \approx 132.6\,\mathrm{MPa}$, $\varepsilon = \dfrac{0.0379}{60.0} \approx 6.317 \cdot 10^{-4}$, $E = \dfrac{132.6}{6.317 \cdot 10^{-4}}\,\mathrm{MPa} \approx 2.10 \cdot 10^5\,\mathrm{MPa} = 210\,\mathrm{GPa}$.
3. $R_{p0{,}2} = \dfrac{39\,600}{113.1}\,\mathrm{MPa} \approx 350\,\mathrm{MPa}$, $R_m = \dfrac{56\,500}{113.1}\,\mathrm{MPa} \approx 500\,\mathrm{MPa}$ (both with the original cross-section).
4. $A = \dfrac{73.2 - 60.0}{60.0} \cdot 100\,\% = 22.0\,\%$, $Z = \left(1 - \dfrac{7.8^2}{12.0^2}\right) \cdot 100\,\% = (1 - 0.4225) \cdot 100\,\% \approx 57.8\,\%$.
5. Up to $R_m$ the deformation is uniform, so $\sigma_\mathrm{p} = R_m(1 + \varepsilon) = 499.6 \cdot 1.15\,\mathrm{MPa} \approx 575\,\mathrm{MPa}$.
6. Permissible stress: $\sigma_\mathrm{dop} = \dfrac{350.1}{1.5}\,\mathrm{MPa} \approx 233.4\,\mathrm{MPa}$.
7. Required cross-section $S = \dfrac{80\,000}{233.4}\,\mathrm{mm^2} \approx 342.7\,\mathrm{mm^2}$, diameter $d = \sqrt{\dfrac{4S}{\pi}} \approx 20.9\,\mathrm{mm}$, so we choose $21\,\mathrm{mm}$.
8. With $d = 21\,\mathrm{mm}$: $S = \dfrac{\pi \cdot 21^2}{4} \approx 346.4\,\mathrm{mm^2}$, the stress $\dfrac{80\,000}{346.4}\,\mathrm{MPa} \approx 231\,\mathrm{MPa}$ is below the yield strength, so Hooke's law holds.
9. $\Delta L = \dfrac{F L_0}{E S} = \dfrac{80\,000 \cdot 2000}{210\,000 \cdot 346.4}\,\mathrm{mm} \approx 2.20\,\mathrm{mm}$.
10. Answer: $E \approx 210\,\mathrm{GPa}$, $R_{p0{,}2} \approx 350\,\mathrm{MPa}$, $R_m \approx 500\,\mathrm{MPa}$, $A = 22\,\%$, $Z \approx 58\,\%$; the true stress at the maximum force is about $575\,\mathrm{MPa}$; the bar must have a diameter of $21\,\mathrm{mm}$ and extends by about $2.2\,\mathrm{mm}$.

### Problem 2

Define engineering stress and true stress precisely. Prove that $\sigma_\mathrm{p} = \sigma(1 + \varepsilon)$ holds for uniform deformation at constant volume, and explain why the engineering curve drops after $R_m$ even though the material is still work hardening. Derive how much elastic energy per unit volume a material takes up to the yield strength, and calculate it for a steel with $R_e = 355\,\mathrm{MPa}$ and $E = 210\,\mathrm{GPa}$.

**Rešitev:**

1. The engineering stress is $\sigma = F/S_0$ (original cross-section), the true stress $\sigma_\mathrm{p} = F/S$ (instantaneous cross-section).
2. Constant volume: $S L = S_0 L_0$; with $L = L_0(1 + \varepsilon)$ we get $S = \dfrac{S_0}{1 + \varepsilon}$.
3. $\sigma_\mathrm{p} = \dfrac{F}{S} = \dfrac{F(1 + \varepsilon)}{S_0} = \sigma(1 + \varepsilon)$; the condition is uniform deformation, so it holds only until necking begins.
4. After $R_m$ the deformation concentrates in the neck, and the cross-section there falls rapidly. Work hardening no longer makes up for the decrease in cross-section, so the force $F$ falls; the engineering stress divides the falling force by the constant $S_0$ and drops, while the true stress divides it by the even faster falling $S$ and rises.
5. Up to the yield strength $\sigma = E\varepsilon$, and the work per unit volume is the area under the line: $U_\mathrm{p} = \int_0^{\varepsilon_e} E\varepsilon\,\mathrm{d}\varepsilon = \tfrac12 E\varepsilon_e^2 = \dfrac{R_e^2}{2E}$.
6. $U_\mathrm{p} = \dfrac{355^2}{2 \cdot 210\,000}\,\mathrm{MPa} \approx 0.300\,\mathrm{MJ/m^3}$.
7. Answer: $\sigma_\mathrm{p} = \sigma(1 + \varepsilon)$ until necking begins; the engineering curve drops because the force falls; up to the yield strength the steel stores about $0.30\,\mathrm{MJ/m^3}$ of elastic energy.

## Drugače: Z analogijo

Imagine three things from the shop: a rubber band, chewing gum and a rusk.

- **The rubber band** stretches and returns to its original shape. This is the elastic region; how hard you have to pull it for a given strain is given by $E$.
- **The chewing gum** stretches and stays stretched. This is plastic deformation beyond the yield strength; a long thread before it breaks means a large $A$.
- **The rusk** breaks without warning. This is a brittle material.

Toughness is like the crumple zone of a car: a good one is not one that does not deform, but one that absorbs as much energy as possible in a collision. Cold ferritic steel behaves like a rusk, warm ferritic steel more like chewing gum. The analogy has a limit: a rubber band is not a metal; its elasticity comes from polymer chains, not from the bonds between atoms in a lattice.

## Drugače: Bolj natančno

**True strain.** Just like stress, strain can also be calculated with respect to the instantaneous length: $\mathrm{d}\varepsilon_\mathrm{p} = \mathrm{d}L/L$, and by integration $\varepsilon_\mathrm{p} = \ln(L/L_0) = \ln(1 + \varepsilon)$. For small strains the two measures are almost equal, but for large ones (forming, rolling) we calculate with the true values, because they add up.

**Energy.** The area under the $\sigma$–$\varepsilon$ curve is the work per unit volume that the material takes up before fracture, in $\mathrm{J/m^3}$. A material with a large $R_m$ and a large $A$ has a large area and is tough. The Charpy $\mathrm{KV}$ measures this on impact and with a notch, which is more severe.

**The formula for Vickers.** The angle between opposite faces of the pyramid is $136^\circ$. The hardness is the force per unit area of the indentation: $\mathrm{HV} = \dfrac{2F\sin 68^\circ}{d^2}$ in $\mathrm{kgf/mm^2}$. When we insert the force in newtons, we multiply by $1/9.807 \approx 0.102$, so the constant is $2 \cdot \sin 68^\circ \cdot 0.102 \approx 0.1891$.

**Transition temperature.** In a body-centred cubic lattice the motion of screw dislocations depends strongly on temperature. At a low temperature the yield strength rises above the stress needed for cleavage fracture along crystal planes, and the material cracks without plastic deformation. In a face-centred cubic lattice there are enough easy slip systems at all temperatures, so there is no brittle transition. We lower the transition temperature by using fine-grained steel and less carbon.

## Preveri se

? Which method does not belong with the others?
- Brinell
~ The Brinell method measures hardness by indentation with a ball, just like the other two indentation methods.
- Vickers
~ The Vickers method measures hardness by indentation with a diamond pyramid.
- Rockwell
~ The Rockwell method measures hardness from the depth of the indentation.
+ Charpy
> The Charpy test measures impact toughness (the energy of fracture); the other three measure hardness.

? We load a bar of diameter $12.0\,\mathrm{mm}$ with a tensile force of $20.0\,\mathrm{kN}$. What is the stress?
- $44.2\,\mathrm{MPa}$
~ You calculated the cross-section as $\pi d^2$ instead of $\pi d^2/4$, so it is four times too large.
- $139\,\mathrm{MPa}$
~ You divided by $d^2$ and forgot the factor $\pi/4$.
+ $177\,\mathrm{MPa}$
> $S = \pi \cdot 12.0^2/4 \approx 113.1\,\mathrm{mm^2}$, $\sigma = 20\,000\,\mathrm{N}/113.1\,\mathrm{mm^2} \approx 177\,\mathrm{MPa}$.

? We quench steel so that martensite forms. What is the consequence?
- Hardness and toughness both increase.
~ In martensite hardness and toughness do not move together: hardness increases, toughness falls.
+ Hardness increases and toughness falls, so the steel is then tempered.
- The modulus of elasticity doubles.
~ $E$ depends on the bonds between the atoms and hardly changes with heat treatment.
> Martensite is supersaturated with carbon and strained, so it is hard and brittle; tempering reduces the stresses and restores some of the toughness.

? A student calculates $R_m$ for a test piece with $d_0 = 10.0\,\mathrm{mm}$, $F_{\max} = 41.6\,\mathrm{kN}$ and a diameter at the neck of $6.0\,\mathrm{mm}$. (1) $S_0 = 78.5\,\mathrm{mm^2}$. (2) $S_u = 28.3\,\mathrm{mm^2}$. (3) $R_m = 41\,600/28.3 \approx 1470\,\mathrm{MPa}$. Which step is wrong?
- Step 1
~ $\pi \cdot 10.0^2/4 \approx 78.5\,\mathrm{mm^2}$ is correct.
- Step 2
~ $\pi \cdot 6.0^2/4 \approx 28.3\,\mathrm{mm^2}$ is the correct cross-section at the neck, needed for the reduction of area.
+ Step 3
> We calculate the tensile strength with the original cross-section: $R_m = 41\,600/78.5 \approx 530\,\mathrm{MPa}$.

? For an outdoor staircase in the mountains, where the temperature falls to $-20\,^\circ\mathrm{C}$ in winter, you are choosing between S235JR (toughness guaranteed at $+20\,^\circ\mathrm{C}$) and the slightly dearer S235J2 (at $-20\,^\circ\mathrm{C}$). Which do you choose?
- S235JR, because both have the same yield strength.
~ The same $R_e$ does not mean the same toughness in the cold. Below the transition temperature JR steel can fracture in a brittle manner.
+ S235J2, because its toughness is guaranteed at the lowest temperature of use.
- It makes no difference, because the staircase is not subjected to impacts.
~ A brittle fracture can be triggered by a crack or a notch next to a weld, not only by an impact; that is also how the Liberty ships cracked.
> The toughness must be guaranteed at the lowest temperature at which the part operates; the designation J2 guarantees this at $-20\,^\circ\mathrm{C}$.

:::simboli
\mathrm{HV} | Vickers hardness | \mathrm{HV} = 0.1891\,\dfrac{F}{d^2} | – | F in N, d in mm; for steels tensile strength ≈ 3.3 · HV
F | force | | N | at the yield strength F = Rₑ · S
d | mean diagonal of the indentation | d = \dfrac{d_1 + d_2}{2} | mm | in S = πd²/4 the diameter of the bar
d_1, d_2 | measured diagonals of the indentation | | mm
R_e | yield strength | | MPa |
R_{p0,2} | proof strength | | MPa | 0.2% permanent strain
R_m | tensile strength | R_m = \dfrac{F_{\max}}{S_0} | MPa |
\sigma | engineering stress | \sigma = \dfrac{F}{S_0} | MPa |
\sigma_\mathrm{p} | true stress | \sigma_\mathrm{p} = \dfrac{F}{S} | MPa | uniform deformation: σ(1 + ε)
\varepsilon | strain (relative extension) | \varepsilon = \dfrac{\Delta L}{L_0} | – |
E | modulus of elasticity | \sigma = E\,\varepsilon | MPa | steels ≈ 210 GPa
\nu | Poisson's ratio | \varepsilon_\mathrm{q} = -\nu\,\varepsilon | – | steels ≈ 0.3
U_\mathrm{p} | elastic energy per unit volume | U_\mathrm{p} = \dfrac{R_e^2}{2E} | MJ/m^3 | 1 MPa = 1 MJ/m³
S | cross-sectional area | S = \dfrac{\pi d^2}{4} | mm^2 |
\mathrm{KV} | impact toughness (energy absorbed in the Charpy test) | \mathrm{KV} = m g (h_1 - h_2) | J |
m | mass of the pendulum | | kg |
g | gravitational acceleration | | m/s^2 | 9{,}81 m/s²
h_1 | initial height of the pendulum | | m |
h_2 | height to which the pendulum rises after fracture | | m |
h_0 | height to which the pendulum rises without a test piece (free swing) | | m | h₁ − h₀ are the losses due to friction and air resistance
h_{2,\max} | greatest permissible height after fracture | h_{2,\max} = h_0 - \dfrac{\mathrm{KV}_{\min}}{m g} | m |
m_{\text{pl}} | mass of the steel plate | | kg |
A | elongation after fracture | A = \dfrac{L_u - L_0}{L_0} \cdot 100\,\% | \% |
L_u | gauge length after fracture | | mm |
L_0 | initial gauge length | | mm |
Z | reduction of area (narrowing of the cross-section) | Z = \left(1 - \dfrac{d_u^2}{d_0^2}\right) \cdot 100\,\% | \% |
d_u | diameter at the neck after fracture | | mm |
d_0 | initial diameter of the test piece | | mm |
:::
