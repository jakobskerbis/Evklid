---
izvirnik: e2a185447a34
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An exam question that you cannot yet solve: a coaxial cable in a chemical plant has an outer conductor with an inner radius of $b = 8\,\mathrm{mm}$, and between the conductors is polyethylene, which withstands at most $10\,\mathrm{MV/m}$. What should the radius of the inner conductor $a$ be for the cable to withstand the highest possible voltage?

The first impression leads in two directions. A thin inner conductor leaves thick insulation, but the field next to a thin wire is strong. A thick conductor has a weaker field at its surface, but the insulation is thin. An optimum exists and is surprisingly simple. We reach it in blocks: the definition of capacitance, a recipe for calculating it, three basic shapes, layers of dielectric, connections and energy. The answer is in the section For the exam, Task 1.

From electrostatics you already know the parallel-plate capacitor, the two ways of connecting capacitors and $W = \frac{1}{2}CU^2$. We do not repeat these results here but extend them to the shapes you meet in electrical engineering: cables, probes, multilayer insulation.

## Razlaga

**1. Capacitance.**

**Definition.** Two conductors with charges $+Q$ and $-Q$ have a voltage $U$ between them. The **capacitance** is
$$C = \frac{Q}{U}.$$
The unit is the farad, $1\,\mathrm{F} = 1\,\mathrm{C/V}$. In a linear dielectric the field and the voltage are proportional to the charge, so $C$ depends only on the shape, position and material, not on $Q$ or $U$.

*Preizkus:* we double the charge. What happens to $C$? (Nothing; $U$ doubles.)

**2. A recipe for the calculation.** For symmetrical shapes always the same four steps:

1. Assume a charge $Q$ on the inner conductor.
2. Use Gauss's law $\oint \vec D \cdot \mathrm{d}\vec A = Q$ to find the flux density $D$, then $E = D/\varepsilon$, where $\varepsilon = \varepsilon_r \varepsilon_0$.
3. Voltage: $U = \int_a^b E\,\mathrm{d}r$ from one conductor to the other.
4. $C = Q/U$; $Q$ must cancel.

*Preizkus:* for a parallel-plate capacitor you get $D = Q/S$, $U = Qd/(\varepsilon S)$ and $C = \varepsilon S/d$. (Known from electrostatics.)

**3. The coaxial capacitor.** An inner conductor of radius $a$, an outer one with inner radius $b$, length $l \gg b$. The Gaussian surface is a cylinder of radius $r$ between the conductors: $D \cdot 2\pi r l = Q$. So
$$E = \frac{Q}{2\pi\varepsilon l r}, \qquad a < r < b.$$

**Derivation.** $U = \int_a^b \frac{Q}{2\pi\varepsilon l r}\,\mathrm{d}r = \frac{Q}{2\pi\varepsilon l}\ln\frac{b}{a}$, so
$$C = \frac{2\pi\varepsilon l}{\ln(b/a)}.$$
For cables we state the capacitance per unit length $C' = C/l$, usually in $\mathrm{pF/m}$.

An important consequence: the field is not uniform. It is greatest next to the inner conductor, $E_{\max} = E(a) = \frac{U}{a\ln(b/a)}$. That is where the insulation breaks down first.

*Preizkus:* what is $E(2a)$ compared with $E(a)$? (Half.)

**4. The spherical capacitor.** An inner sphere of radius $a$, an outer shell of radius $b$. The Gaussian surface is a sphere: $E = \frac{Q}{4\pi\varepsilon r^2}$ and $U = \frac{Q}{4\pi\varepsilon}\left(\frac{1}{a} - \frac{1}{b}\right)$, so
$$C = \frac{4\pi\varepsilon ab}{b - a}.$$
For $b \to \infty$ we get an **isolated sphere**, $C = 4\pi\varepsilon a$; the Earth has only about $0.7\,\mathrm{mF}$.

*Preizkus:* what does the formula give for $b - a = d \ll a$? (Approximately $4\pi\varepsilon a^2/d = \varepsilon S/d$, a parallel-plate capacitor.)

**5. Layers of dielectric.** At the boundary of two dielectrics without free charge the normal component of $D$ and the tangential component of $E$ are continuous. Two rules follow from this:

- **layers perpendicular to the field** (one behind the other between the electrodes): $D$ is the same in both and the voltages add up, so the layers are capacitors connected in **series**;
- **layers parallel to the field** (side by side): $E$ is the same in both and the charges add up, so this is a **parallel** connection.

For layers one behind the other $\varepsilon_1 E_1 = \varepsilon_2 E_2$, so
$$\frac{E_1}{E_2} = \frac{\varepsilon_{r2}}{\varepsilon_{r1}}.$$
The field is greater in the material with the smaller permittivity.

:::premisli
In insulation with $\varepsilon_r = 4$ there is a small air bubble, flattened perpendicular to the field. Predict whether the field in the bubble is smaller than, equal to or greater than in the insulation. Why is this dangerous for high-voltage cables?
---
Greater, approximately four times: $D$ is continuous, and $\varepsilon_r$ of air is $1$. Air breaks down at about $3\,\mathrm{MV/m}$, much sooner than solid insulation. **Partial discharges** occur in the bubble and slowly erode the insulation until the cable fails.
:::

**6. Connections and joining charged capacitors.** In parallel $C = C_1 + C_2$, in series $\frac{1}{C} = \frac{1}{C_1} + \frac{1}{C_2}$. Proof: capacitors in parallel have the same voltage and their charges add up, $Q = C_1U + C_2U$; capacitors in series carry the same charge (the middle island is neutral) and their voltages add up, $U = Q/C_1 + Q/C_2$. Two capacitances connected in series are a **capacitive divider**: both capacitors carry the same $Q$, so the voltage across the first is
$$U_1 = U\frac{C_2}{C_1 + C_2}.$$
The greater voltage is across the *smaller* capacitance.

When we connect capacitors that are already charged, none of this holds automatically. What holds is **conservation of charge** on each island of conductors that is not connected to a source. For a parallel connection with the same polarity the final voltage is $U = \frac{C_1U_1 + C_2U_2}{C_1 + C_2}$, while with opposite polarity the charges subtract.

*Preizkus:* $C_1 = C_2$, the first at $U_0$, the second empty. The final voltage? ($U_0/2$.)

**7. The energy of the electric field.** The energy of a capacitor is $W = \frac{1}{2}CU^2 = \frac{Q^2}{2C}$. It is stored in the field with the density
$$w = \frac{1}{2}ED = \frac{1}{2}\varepsilon E^2.$$
In a coaxial capacitor $w$ is greatest next to the inner conductor and falls as $1/r^2$; integrating over cylindrical shells $2\pi r l\,\mathrm{d}r$ we again get $Q^2/(2C)$ (Task 2).

:::premisli
We connect two identical capacitors, the first at $U_0$, the second empty. Charge is conserved. Is energy conserved too? Predict what fraction remains.
---
No. Before the connection $W_0 = \frac{1}{2}CU_0^2$, after it $2 \cdot \frac{1}{2}C(U_0/2)^2 = \frac{1}{4}CU_0^2$. Half remains. The other half is converted into heat in the wires and into radiation from the spark, no matter how small the resistance of the connection is.
:::

## Rešeni primeri

### Example 1: a capacitor bank

In the distribution substation of a plant the capacitors $C_1 = 10\,\mu\mathrm{F}$ and $C_2 = 20\,\mu\mathrm{F}$ are connected in series, and $C_3 = 30\,\mu\mathrm{F}$ is connected in parallel with this branch. The group is at a direct voltage of $400\,\mathrm{V}$. Find the equivalent capacitance, the voltage and charge on each capacitor and the stored energy.

**Podatki:** $C_1 = 10\,\mu\mathrm{F}$, $C_2 = 20\,\mu\mathrm{F}$ (series), $C_3 = 30\,\mu\mathrm{F}$ (parallel), $U = 400\,\mathrm{V}$
**Iščemo:** $C$, $U_1$, $U_2$, $U_3$, $Q_1$, $Q_2$, $Q_3$, $W$

:::formula
$\frac{1}{C_{12}} = \frac{1}{C_1} + \frac{1}{C_2}$, $\quad C = C_{12} + C_3$, $\quad Q = CU$, $\quad W = \frac{1}{2}CU^2$
:::

**Rešitev:**

1. Series branch: $C_{12} = \frac{10 \cdot 20}{10 + 20}\,\mu\mathrm{F} \approx 6.67\,\mu\mathrm{F}$.
2. Total: $C \approx 6.67\,\mu\mathrm{F} + 30\,\mu\mathrm{F} \approx 36.7\,\mu\mathrm{F}$.
3. The branch $C_1C_2$ has a voltage of $400\,\mathrm{V}$ and a charge of $Q_1 = Q_2 = C_{12}U \approx 2.67\,\mathrm{mC}$, because capacitors in series carry the same charge.
4. Divider: $U_1 = 400 \cdot \frac{20}{30}\,\mathrm{V} \approx 267\,\mathrm{V}$, $U_2 \approx 133\,\mathrm{V}$; the greater voltage is across the smaller $C_1$.
5. $U_3 = 400\,\mathrm{V}$, $Q_3 = 30\,\mu\mathrm{F} \cdot 400\,\mathrm{V} = 12\,\mathrm{mC}$.
6. Energy: $W = \frac{1}{2} \cdot 36.67 \cdot 10^{-6} \cdot 400^2\,\mathrm{J} \approx 2.93\,\mathrm{J}$.
7. Answer: $C \approx 36.7\,\mu\mathrm{F}$; $C_1$ has $267\,\mathrm{V}$ and $C_2$ has $133\,\mathrm{V}$, both have $2.67\,\mathrm{mC}$; $C_3$ has $400\,\mathrm{V}$ and $12\,\mathrm{mC}$; the stored energy is $2.93\,\mathrm{J}$.

### Example 2: a capacitive probe for the oil level

In a tank of insulating oil ($\varepsilon_r = 2.2$) stands a vertical coaxial probe of length $L = 2.0\,\mathrm{m}$: an inner rod of radius $a = 5.0\,\mathrm{mm}$ and a perforated tube with an inner radius of $b = 20\,\mathrm{mm}$. The oil enters the tube up to the level $h$. Calculate the capacitance of the empty and of the full probe, and the oil level when the meter shows $150\,\mathrm{pF}$.

**Podatki:** $L = 2.0\,\mathrm{m}$, $a = 5.0\,\mathrm{mm}$, $b = 20\,\mathrm{mm}$, $\varepsilon_r = 2.2$ (oil), air $\varepsilon_r = 1$, $C_m = 150\,\mathrm{pF}$, $\varepsilon_0 = 8.854 \cdot 10^{-12}\,\mathrm{F/m}$
**Iščemo:** $C_{\text{empty}}$, $C_{\text{full}}$, $h$ at $C_m$

:::formula
$C' = \frac{2\pi\varepsilon_0}{\ln(b/a)}$ (air); the parts of the probe are in parallel: $C = C'\left[(L - h) + \varepsilon_r h\right]$
:::

**Rešitev:**

1. The oil and the air are one above the other, but the field is radial, that is, parallel to the boundary: the two parts of the probe are connected in parallel and the capacitances add up.
2. $C' = \frac{2\pi \cdot 8.854 \cdot 10^{-12}}{\ln 4}\,\mathrm{F/m} \approx 40.1\,\mathrm{pF/m}$.
3. Empty: $C_{\text{empty}} = 40.13 \cdot 2.0\,\mathrm{pF} \approx 80.3\,\mathrm{pF}$; full: $2.2 \cdot 80.26\,\mathrm{pF} \approx 177\,\mathrm{pF}$.
4. From $C_m = C'\left[L + (\varepsilon_r - 1)h\right]$ it follows that $h = \frac{C_m/C' - L}{\varepsilon_r - 1}$.
5. $h = \frac{150/40.13 - 2.0}{1.2}\,\mathrm{m} \approx 1.45\,\mathrm{m}$.
6. Answer: the empty probe has $80\,\mathrm{pF}$, the full one $177\,\mathrm{pF}$; at $150\,\mathrm{pF}$ the oil is $1.45\,\mathrm{m}$ high. The dependence is linear, which is the main advantage of this probe.

### Example 3: a cable with two-layer insulation

A coaxial cable has an inner conductor of radius $a = 1.0\,\mathrm{mm}$ and an outer conductor with an inner radius of $b = 8.0\,\mathrm{mm}$. Up to the radius $r_1 = 3.0\,\mathrm{mm}$ there is a layer with $\varepsilon_{r1} = 4.0$, and beyond it a layer with $\varepsilon_{r2} = 2.5$. Both materials withstand at most $E_{\text{allow}} = 10\,\mathrm{MV/m}$. What is the greatest permissible voltage? Calculate the capacitance per metre, the field on both sides of the boundary between the layers and the energy per metre at this voltage.

**Podatki:** $a = 1.0\,\mathrm{mm}$, $r_1 = 3.0\,\mathrm{mm}$, $b = 8.0\,\mathrm{mm}$, $\varepsilon_{r1} = 4.0$, $\varepsilon_{r2} = 2.5$, $E_{\text{allow}} = 10\,\mathrm{MV/m}$
**Iščemo:** $U_{\max}$, $C'$, $E$ at the boundary in both layers, $W'$

:::formula
$E = \frac{Q'}{2\pi\varepsilon_0\varepsilon_r r}$; $\quad U = \frac{Q'}{2\pi\varepsilon_0}\left[\frac{\ln(r_1/a)}{\varepsilon_{r1}} + \frac{\ln(b/r_1)}{\varepsilon_{r2}}\right]$; $\quad W' = \frac{1}{2}C'U^2$
:::

**Rešitev:**

1. $D = Q'/(2\pi r)$ is continuous across the boundary (the layers are perpendicular to the field, a series connection). In each layer $E$ falls as $1/r$, so it is greatest at the layer's inner edge.
2. Let us write $k = Q'/(2\pi\varepsilon_0)$ (unit $\mathrm{V}$). The inner layer has its maximum at $r = a$: $E = k/(\varepsilon_{r1}a)$. The outer one at $r = r_1$: $E = k/(\varepsilon_{r2}r_1)$.
3. The condition $E \le E_{\text{allow}}$ gives $k \le E_{\text{allow}}\varepsilon_{r1}a = 4.0 \cdot 10^4\,\mathrm{V}$ (inner) and $k \le E_{\text{allow}}\varepsilon_{r2}r_1 = 7.5 \cdot 10^4\,\mathrm{V}$ (outer). The smaller value decides: $k = 4.0 \cdot 10^4\,\mathrm{V}$.
4. The square bracket: $\frac{\ln 3}{4.0} + \frac{\ln(8/3)}{2.5} \approx 0.2747 + 0.3923 = 0.6670$.
5. $U_{\max} = 4.0 \cdot 10^4 \cdot 0.6670\,\mathrm{V} \approx 26.7\,\mathrm{kV}$.
6. $C' = \frac{2\pi\varepsilon_0}{0.6670} \approx 83.4\,\mathrm{pF/m}$.
7. At the boundary: in the inner layer $E = \frac{4.0 \cdot 10^4}{4.0 \cdot 3.0 \cdot 10^{-3}}\,\mathrm{V/m} \approx 3.33\,\mathrm{MV/m}$, in the outer one $\frac{4.0 \cdot 10^4}{2.5 \cdot 3.0 \cdot 10^{-3}}\,\mathrm{V/m} \approx 5.33\,\mathrm{MV/m}$. At the boundary the field jumps in the ratio $\varepsilon_{r1}/\varepsilon_{r2} = 1.6$.
8. $W' = \frac{1}{2} \cdot 83.4 \cdot 10^{-12} \cdot (26.68 \cdot 10^3)^2\,\mathrm{J/m} \approx 0.0297\,\mathrm{J/m}$.
9. Answer: the cable withstands at most about $26.7\,\mathrm{kV}$, limited by the inner layer next to the conductor. $C' \approx 83\,\mathrm{pF/m}$, the field at the boundary is $3.3\,\mathrm{MV/m}$ on the inside and $5.3\,\mathrm{MV/m}$ on the outside, and the energy is about $30\,\mathrm{mJ}$ per metre.

### Example 4: your turn

The metal sphere of a high-voltage generator in a laboratory has a radius of $a = 10\,\mathrm{cm}$ and stands in air far from other bodies. Air breaks down at $3.0\,\mathrm{MV/m}$. What are the capacitance, the greatest charge and the greatest voltage?

**Podatki:** $a = 0.10\,\mathrm{m}$, $E_p = 3.0\,\mathrm{MV/m}$, air $\varepsilon_r = 1$, $\varepsilon_0 = 8.854 \cdot 10^{-12}\,\mathrm{F/m}$
**Iščemo:** $C$, $Q_{\max}$, $U_{\max}$

:::formula
$C = 4\pi\varepsilon_0 a$, $\quad E(a) = \frac{Q}{4\pi\varepsilon_0 a^2}$, $\quad U = \frac{Q}{C}$
:::

**Rešitev:**

1. $C = 4\pi \cdot 8.854 \cdot 10^{-12} \cdot 0.10\,\mathrm{F} \approx 11.1\,\mathrm{pF}$.
2. The field at the surface equals $E_p$: $Q_{\max} = 4\pi\varepsilon_0 a^2 E_p \approx 3.34\,\mu\mathrm{C}$.
3. Finish it yourself: what is $U_{\max}$, and how do you express it without $\varepsilon_0$?

:::premisli
What is the greatest voltage?
---
$U_{\max} = Q_{\max}/C = E_p a = 3.0 \cdot 10^6 \cdot 0.10\,\mathrm{V} = 300\,\mathrm{kV}$. For a higher voltage you need a larger sphere, which is why generators have large, smooth electrodes.
:::

## Pogoste napake

- **A uniform field in the cable.** Anyone who uses $E = U/(b - a)$ gets the average field in Example 3 and overlooks that next to the inner conductor it is several times greater. With cylindrical symmetry $E \propto 1/r$.
- **Layers connected the wrong way.** Layers one behind the other between the electrodes are in series (the same $D$), layers side by side in parallel (the same $E$). Check which of the two is continuous in the given arrangement.
- **“Greater permittivity, greater field.”** For the same $D$ it is exactly the reverse: the field is greater in the material with the smaller $\varepsilon_r$. That is why an air gap is the weakest link of the insulation.
- **Energy conserved on connecting.** Charge is conserved, whereas energy decreases. Anyone who calculates the final voltage from conservation of energy gets the wrong result.
- **Polarity on connecting.** If we connect the $+$ plate of the first to the $-$ plate of the second, the charges on the island subtract. First draw which plates are on the same island.

## Povzetek

- $C = Q/U$, depends only on shape and material; $\varepsilon = \varepsilon_r\varepsilon_0$.
- Recipe: $Q$ → Gauss → $D$, $E$ → $U = \int E\,\mathrm{d}r$ → $C$.
- Coaxial $C = 2\pi\varepsilon l/\ln(b/a)$, $E \propto 1/r$, greatest next to the inner conductor; spherical $C = 4\pi\varepsilon ab/(b - a)$, isolated sphere $4\pi\varepsilon a$.
- Layers perpendicular to the field: in series, $D$ the same, $E$ greater where $\varepsilon_r$ is smaller. Layers parallel to the field: in parallel, $E$ the same.
- Capacitive divider: the greater voltage is across the smaller capacitance. When charged capacitors are connected, charge is conserved but energy is not.
- $W = \frac{1}{2}CU^2$, density $w = \frac{1}{2}ED = \frac{1}{2}\varepsilon E^2$.

## Za izpit

You must be able to state:

- the definition of capacitance and why it is independent of the charge;
- the derivation of $C$ of a parallel-plate, coaxial and spherical capacitor with Gauss's law, and $E(r)$ in each;
- the two boundary conditions at the interface of dielectrics and the rules for layers that follow from them;
- the proof for series and parallel connections, the capacitive divider and conservation of charge on connecting;
- $W = \frac{1}{2}CU^2$ and $w = \frac{1}{2}ED$, and the proof that the integral of $w$ over space gives $W$.

### Task 1

Answer the question from the introduction: a cable with an inner radius of the outer conductor of $b = 8.0\,\mathrm{mm}$, polyethylene with $\varepsilon_r = 2.3$ and a permissible field of $E_{\text{allow}} = 10\,\mathrm{MV/m}$. (a) At which $a$ is the permissible voltage greatest, and what is it? (b) Compare with $a = 1.0\,\mathrm{mm}$ and $a = 2.0\,\mathrm{mm}$. (c) At the optimal $a$, what are the capacitance per metre and the energy per metre at the greatest voltage?

**Rešitev:**

1. The greatest field is next to the inner conductor: $E(a) = \frac{U}{a\ln(b/a)}$. The condition $E(a) = E_{\text{allow}}$ gives $U_{\max}(a) = E_{\text{allow}}\,a\ln(b/a)$. The permittivity cancels.
2. The derivative with respect to $a$: $\frac{\mathrm{d}U_{\max}}{\mathrm{d}a} = E_{\text{allow}}\left[\ln(b/a) - 1\right]$. It is zero at $\ln(b/a) = 1$, so $a = b/e$.
3. For $a < b/e$ the derivative is positive, for $a > b/e$ negative, so this is a maximum.
4. $a = 8.0/e\,\mathrm{mm} \approx 2.94\,\mathrm{mm}$; since $\ln(b/a) = 1$, we have $U_{\max} = E_{\text{allow}}\,a \approx 10^7 \cdot 2.943 \cdot 10^{-3}\,\mathrm{V} \approx 29.4\,\mathrm{kV}$.
5. (b) $a = 1.0\,\mathrm{mm}$: $U = 10^7 \cdot 10^{-3}\ln 8\,\mathrm{V} \approx 20.8\,\mathrm{kV}$; $a = 2.0\,\mathrm{mm}$: $U = 10^7 \cdot 2 \cdot 10^{-3}\ln 4\,\mathrm{V} \approx 27.7\,\mathrm{kV}$. The optimum is shallow: $\pm 30\,\%$ around $b/e$ loses only a few per cent.
6. (c) At $\ln(b/a) = 1$ we have $C' = 2\pi\varepsilon_0\varepsilon_r \approx 2\pi \cdot 8.854 \cdot 10^{-12} \cdot 2.3\,\mathrm{F/m} \approx 128\,\mathrm{pF/m}$.
7. $W' = \frac{1}{2} \cdot 128 \cdot 10^{-12} \cdot (29.43 \cdot 10^3)^2\,\mathrm{J/m} \approx 0.055\,\mathrm{J/m}$.
8. Answer: $a = b/e \approx 2.9\,\mathrm{mm}$, and the cable withstands about $29\,\mathrm{kV}$ (at $1\,\mathrm{mm}$ only $21\,\mathrm{kV}$, at $2\,\mathrm{mm}$ $28\,\mathrm{kV}$); $C' \approx 128\,\mathrm{pF/m}$, $W' \approx 55\,\mathrm{mJ/m}$.

### Task 2

Use Gauss's law to derive the capacitance of a coaxial capacitor. Then prove that the integral of the energy density $w = \frac{1}{2}\varepsilon E^2$ over the space between the conductors gives $W = \frac{Q^2}{2C}$. State where you use which assumption.

**Rešitev:**

1. Assumptions: $l \gg b$ (we neglect edge effects), a linear and homogeneous dielectric, the conductors are equipotential surfaces.
2. Because of cylindrical symmetry $\vec D$ points radially and depends only on $r$. Gaussian surface: a cylinder of radius $r$ and length $l$; the flux through its end faces is zero. $D \cdot 2\pi r l = Q$.
3. $E = \frac{Q}{2\pi\varepsilon l r}$ (linearity), $U = \int_a^b E\,\mathrm{d}r = \frac{Q}{2\pi\varepsilon l}\ln\frac{b}{a}$, so $C = \frac{2\pi\varepsilon l}{\ln(b/a)}$.
4. Energy: a thin cylindrical shell of radius $r$ and thickness $\mathrm{d}r$ has a volume of $2\pi r l\,\mathrm{d}r$, so $\mathrm{d}W = \frac{1}{2}\varepsilon\frac{Q^2}{4\pi^2\varepsilon^2 l^2 r^2} \cdot 2\pi r l\,\mathrm{d}r = \frac{Q^2}{4\pi\varepsilon l}\frac{\mathrm{d}r}{r}$.
5. The integral from $a$ to $b$: $W = \frac{Q^2}{4\pi\varepsilon l}\ln\frac{b}{a} = \frac{Q^2}{2} \cdot \frac{\ln(b/a)}{2\pi\varepsilon l} = \frac{Q^2}{2C}$.
6. Conclusion: the energy that we get from the work done in charging is stored entirely in the field; half of it is in the layer from $a$ to $\sqrt{ab}$.

### Task 3

The capacitor $C_1 = 2.0\,\mu\mathrm{F}$ is charged to $U_1 = 300\,\mathrm{V}$, the capacitor $C_2 = 4.0\,\mu\mathrm{F}$ to $U_2 = 100\,\mathrm{V}$. We connect them in parallel (a) with their pluses together, (b) with the plus of the first to the minus of the second. Calculate the final voltage and the energy loss in both cases, and prove the general formula for the loss.

**Rešitev:**

1. (a) Charge on the island: $Q = C_1U_1 + C_2U_2 = 600\,\mu\mathrm{C} + 400\,\mu\mathrm{C} = 1000\,\mu\mathrm{C}$; $U = \frac{1000}{6.0}\,\mathrm{V} \approx 167\,\mathrm{V}$.
2. Energy before: $\frac{1}{2} \cdot 2 \cdot 10^{-6} \cdot 300^2 + \frac{1}{2} \cdot 4 \cdot 10^{-6} \cdot 100^2 = 0.11\,\mathrm{J}$. After: $\frac{1}{2} \cdot 6 \cdot 10^{-6} \cdot 166.7^2\,\mathrm{J} \approx 0.0833\,\mathrm{J}$. The loss is about $26.7\,\mathrm{mJ}$.
3. (b) The charges subtract: $Q = 600\,\mu\mathrm{C} - 400\,\mu\mathrm{C} = 200\,\mu\mathrm{C}$, $U \approx 33.3\,\mathrm{V}$; energy after $\frac{1}{2} \cdot 6 \cdot 10^{-6} \cdot 33.33^2\,\mathrm{J} \approx 3.3\,\mathrm{mJ}$, loss about $107\,\mathrm{mJ}$.
4. In general (same polarity): $\Delta W = \frac{1}{2}C_1U_1^2 + \frac{1}{2}C_2U_2^2 - \frac{(C_1U_1 + C_2U_2)^2}{2(C_1 + C_2)}$.
5. Over the common denominator $2(C_1 + C_2)$ what remains in the numerator is $C_1C_2U_1^2 + C_1C_2U_2^2 - 2C_1C_2U_1U_2$, so $\Delta W = \frac{C_1C_2(U_1 - U_2)^2}{2(C_1 + C_2)} \ge 0$. For opposite polarity we replace $U_2$ by $-U_2$.
6. Check with the formula: (a) $\frac{8 \cdot 10^{-12} \cdot 200^2}{12 \cdot 10^{-6}}\,\mathrm{J} \approx 26.7\,\mathrm{mJ}$, (b) $\frac{8 \cdot 10^{-12} \cdot 400^2}{12 \cdot 10^{-6}}\,\mathrm{J} \approx 107\,\mathrm{mJ}$.
7. Answer: (a) $167\,\mathrm{V}$, loss $26.7\,\mathrm{mJ}$; (b) $33.3\,\mathrm{V}$, loss $107\,\mathrm{mJ}$. The loss is zero only when $U_1 = U_2$, and it does not depend on the resistance of the connection.

## Drugače: Na sliki

A cross-section of a coaxial cable and the variation of the field:

:::risba skica
opis: A cross-section of a coaxial cable. In the centre is the inner conductor of radius a, and coaxially around it the outer conductor of radius b. The electric field lines are straight and radial: eight arrows point from the inner conductor towards the outer one (drawn for a positively charged inner conductor).
območje: -5; -5 .. 5; 5,6
krog: 0; 0 | 4 | debelo
krog: 0; 0 | 1,3 | siva polno
puščica: 1,3; 0 -> 3,8; 0 | | | modra
puščica: 0,92; 0,92 -> 2,69; 2,69 | | | modra
puščica: 0; 1,3 -> 0; 3,8 | | | modra
puščica: -0,92; 0,92 -> -2,69; 2,69 | | | modra
puščica: -1,3; 0 -> -3,8; 0 | | | modra
puščica: -0,92; -0,92 -> -2,69; -2,69 | | | modra
puščica: 0; -1,3 -> 0; -3,8 | | | modra
puščica: 0,92; -0,92 -> 2,69; -2,69 | | | modra
napis: 0; 0 | a | sredina
napis: 0; 4,7 | outer conductor (radius b) | sredina
napis: 0; -4,6 | field lines: radial | sredina | modra
:::

:::risba graf
opis: A graph of the field strength E against the radius r between the conductors, drawn for b = 3a. At r = a the field is greatest (E max), then it falls as 1/r: at r = 2a it equals half the greatest value, at r = b = 3a a third. There is no curve for r less than a or greater than b.
x: 0 .. 4 | 1 | r
y: 0 .. 1,2 | 0,5 | E
oznake: ne
oznakax: 1 | a
oznakax: 2 | 2a
oznakax: 3 | b
oznakay: 1 | E_{max}
f: 1/x | debelo | 1 .. 3
črta: 1; 0 -> 1; 1 | črtkano siva
črta: 0; 1 -> 1; 1 | črtkano siva
črta: 2; 0 -> 2; 0,5 | črtkano siva
črta: 0; 0,5 -> 2; 0,5 | črtkano siva
črta: 3; 0 -> 3; 0,33 | črtkano siva
točka: 1; 1
točka: 2; 0,5
točka: 3; 0,33
napis: 0,05; 0,5 | E_{max}/2 | nad desno
napis: 2,3; 0,62 | E ∝ 1/r | desno
:::

The field falls as $1/r$: at twice the radius it is half as large. It is strongest right next to the inner conductor, which is where the insulation “cracks” first.

The level probe from Example 2:

:::risba skica
opis: A vertical section of a tank with a coaxial probe. The probe (an inner rod and a tube around it) extends from the top to the bottom of the tank. The lower part of the tank and the probe is filled with oil up to the level at height h, and above the level is air.
območje: 0; 0 .. 10; 7,4
pravokotnik: 1; 0,5 .. 9; 3 | modra
črta: 1; 5,5 -> 1; 0,5 -> 9; 0,5 -> 9; 5,5 -> 1; 5,5
črta: 1; 3 -> 9; 3 | modra debelo
črta: 4,2; 0,5 -> 4,2; 6,5
črta: 5,8; 0,5 -> 5,8; 6,5
črta: 5; 0,5 -> 5; 6,5 | debelo
napis: 5; 6,9 | probe | sredina
napis: 7,5; 4,6 | air | sredina
napis: 7,5; 1,7 | oil | sredina
napis: 7,5; 3,1 | level | nad | modra
puščica: 2,5; 0,5 -> 2,5; 3 | h | levo
:::

The upper and lower parts of the probe are two parallel capacitors with the same $C'$ but different permittivity.

## Drugače: Uporaba v stroki

- **Level measurement.** Capacitive probes measure the level of oils, solvents and granulates in silos; with conducting liquids the rod is insulated and the liquid itself becomes the second electrode.
- **Reactive power compensation.** Capacitor banks next to motors in plants reduce the reactive current from the grid. Each has discharge resistors: a capacitor keeps its charge after being switched off, and the energy $\frac{1}{2}CU^2$ at a few hundred microfarads and $400\,\mathrm{V}$ is already dangerous.
- **Cables.** In long high-voltage cables the capacitance $C' \approx 100\,\mathrm{pF/m}$ causes a large charging current, so cable links longer than a few tens of kilometres are built with direct current. When cables are laid, they are checked for partial discharges, which point to bubbles and gaps in the insulation.
- **Components.** Multilayer ceramic capacitors (MLCCs) stack hundreds of thin layers in parallel to obtain microfarads in a millimetre-sized package. Supercapacitors have capacitances of up to a few thousand farads thanks to the double layer on porous carbon.

## Drugače: Bolj natančno

**The force between plates by virtual work.** A disconnected parallel-plate capacitor has constant $Q$. If we move the plates apart by $\mathrm{d}x$, the energy increases by $\mathrm{d}W = \frac{Q^2}{2}\,\mathrm{d}\!\left(\frac{x}{\varepsilon S}\right) = \frac{Q^2}{2\varepsilon S}\,\mathrm{d}x$. This work is done by an external force, so the plates attract each other with the force
$$F = \frac{Q^2}{2\varepsilon S} = \frac{1}{2}\varepsilon E^2 S.$$
The force per unit area equals the energy density. For a connected capacitor (constant $U$) we must also take into account the work of the source: $\mathrm{d}W_\text{source} = U\,\mathrm{d}Q = U^2\,\mathrm{d}C = 2\,\mathrm{d}W$ (the same sign; when moving the plates apart both are negative). The work of the external force is therefore $\mathrm{d}W - \mathrm{d}W_\text{source} = -\mathrm{d}W$, and the force comes out the same.

**The two-wire line.** For parallel conductors of radius $r_0$ at a distance $d \gg r_0$ we have $C' \approx \frac{\pi\varepsilon}{\ln(d/r_0)}$; you derive this by superposing the fields of two oppositely charged lines.

**Nonlinear dielectrics.** In ferroelectrics (barium titanate in ceramic capacitors) $\varepsilon_r$ falls with the field strength. We then define the differential capacitance $C = \mathrm{d}Q/\mathrm{d}U$, which at a high voltage can decrease by more than half.

## Preveri se

? Which description of the field strength $E(r)$ between the conductors of a coaxial capacitor is correct?
- $E$ is constant between the conductors, $E = U/(b - a)$.
~ This is so only in a parallel-plate capacitor; with cylindrical symmetry the field lines spread out with distance.
+ $E$ falls as $1/r$ and is greatest next to the inner conductor.
- $E$ falls as $1/r^2$, as for a point charge.
~ $1/r^2$ holds for spherical symmetry; the Gaussian cylinder has an area proportional to $r$, not to $r^2$.
- $E$ increases towards the outer conductor, because the area is greater there.
~ A greater area means more widely spaced field lines and a weaker field, not a stronger one.
> From $D \cdot 2\pi r l = Q$ it follows that $E \propto 1/r$; the greatest value is at $r = a$.

? Estimate the capacitance of a coaxial cable $100\,\mathrm{m}$ long with polyethylene insulation (conductor radii of the order of a millimetre).
- about $10\,\mathrm{pF}$
~ This would be for a piece of cable about $10\,\mathrm{cm}$ long; $C$ increases with length.
+ about $10\,\mathrm{nF}$
- about $10\,\mu\mathrm{F}$
~ For microfarads you need thin layers with a large area, as in electrolytic or multilayer capacitors.
- about $10\,\mathrm{mF}$
~ Large electrolytic capacitors have this much, whereas a cable has only about $100\,\mathrm{pF}$ per metre.
> $C' = 2\pi\varepsilon_0\varepsilon_r/\ln(b/a) \approx 100\,\mathrm{pF/m}$ at $\varepsilon_r \approx 2.3$ and $b/a \approx 3.5$, so $100\,\mathrm{m}$ has about $10\,\mathrm{nF}$.

? Why does insulation with a thin air gap lying perpendicular to the field break down at a lower voltage than insulation without one?
- Because air conducts current.
~ Dry air is a good insulator; the problem is the field strength, not the conductivity.
- Because the field in the gap decreases and the whole voltage drops across the solid insulation.
~ Exactly the reverse: for the same $D$ the field is greater in the material with the smaller $\varepsilon_r$.
+ Because $D$ is continuous, the field in the air is $\varepsilon_r$ times greater, while air withstands a smaller field.
> $\varepsilon_1E_1 = \varepsilon_2E_2$; $E$ is greater in the air, while the breakdown strength of air ($3\,\mathrm{MV/m}$) is much smaller than that of solid insulation.

? For a capacitive sensor you need a parallel-plate capacitor with a capacitance of $1.0\,\mathrm{nF}$ and an air gap of $0.10\,\mathrm{mm}$. What must the area of the plates be?
- about $1.1\,\mathrm{cm^2}$
~ You converted as if $1\,\mathrm{m^2} = 100\,\mathrm{cm^2}$; in fact it is $10^4\,\mathrm{cm^2}$, so $0.0113\,\mathrm{m^2} = 113\,\mathrm{cm^2}$.
+ about $113\,\mathrm{cm^2}$
- about $1.1\,\mathrm{m^2}$
~ You converted the spacing $0.10\,\mathrm{mm}$ to $0.010\,\mathrm{m}$ instead of $10^{-4}\,\mathrm{m}$.
> $S = Cd/\varepsilon_0 = 10^{-9} \cdot 10^{-4}/(8.854 \cdot 10^{-12})\,\mathrm{m^2} \approx 0.0113\,\mathrm{m^2}$.

? Two identical capacitors: the first charged to $U_0$, the second empty. We connect them in parallel. What is the total energy after the connection compared with the initial energy?
- The same, energy is conserved.
~ Charge is conserved; some of the energy is converted into heat as the charge flows across.
+ Half.
- A quarter.
~ Each capacitor separately has a quarter; together that is two quarters.
- Double, because there are now two charged capacitors.
~ The energy cannot increase without a source; the voltage has fallen to half.
> The voltage is $U_0/2$ and the total energy $2 \cdot \frac{1}{2}C(U_0/2)^2 = \frac{1}{4}CU_0^2$, half of $\frac{1}{2}CU_0^2$.

:::simboli
C | capacitance | C = \frac{Q}{U} | F
Q | charge on the inner conductor | | C
U | voltage between the conductors | | V
\varepsilon | permittivity of the material | \varepsilon = \varepsilon_r\varepsilon_0 | F/m
\varepsilon_r | relative permittivity | | –
\varepsilon_0 | permittivity of free space | | F/m | $8.854 \cdot 10^{-12}\,\mathrm{F/m}$
\varepsilon_{r1}, \varepsilon_{r2} | relative permittivities of the layers | | –
D | electric flux density | D = \varepsilon E | C/m^2
E | electric field strength | E = \frac{D}{\varepsilon} | V/m
E_{\text{allow}}, E_p | permissible or breakdown field strength | | V/m
a | radius of the inner conductor | | m
b | inner radius of the outer conductor | | m
r | distance from the axis or centre | | m
r_1 | radius of the boundary between the layers | | m
r_0 | radius of a conductor of the line | | m
l | length of the capacitor | | m
L | length of the probe | | m
h | height of the level | | m
S | area of a plate | | m^2
d | spacing of plates or conductors | | m
C' | capacitance per unit length | C' = \frac{C}{l} | F/m
Q' | charge per unit length | | C/m
W | energy of the capacitor | W = \frac{1}{2}CU^2 | J
W' | energy per unit length | W' = \frac{1}{2}C'U^2 | J/m
w | energy density of the field | w = \frac{1}{2}ED | J/m^3
C_1, C_2, C_3 | capacitances of the individual capacitors | | F
C_{12} | equivalent capacitance of the series branch | | F
U_1, U_2 | voltages across the capacitors | | V
U_{\max} | greatest permissible voltage | | V
C_m | measured capacitance | | F
F | force between the plates | F = \frac{Q^2}{2\varepsilon S} | N
k | auxiliary quantity $Q'/(2\pi\varepsilon_0)$ | | V
:::
