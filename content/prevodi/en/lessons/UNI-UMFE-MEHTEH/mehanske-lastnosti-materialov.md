---
izvirnik: 31b96f6bd677
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a building site the foreman tests two reinforcing bars from the same batch of steel. The thinner one has a diameter of $8\,\mathrm{mm}$ and breaks at a force of $28.1\,\mathrm{kN}$. The thicker one has a diameter of $16\,\mathrm{mm}$ and withstands as much as $112.6\,\mathrm{kN}$, that is, four times more. The apprentice concludes: “The thicker bar is made of steel that is four times better.”

Is he right? Try to answer before you read on. Hint: the diameter has doubled, the force has quadrupled.

You need a description of the material that does not depend on the size of the piece. You use it to choose the steel for a beam, check a chisel after hardening and judge whether a fence will crack in the cold. Three tests provide the data: the **tensile test**, **hardness testing** and the **toughness test**.

## Razlaga

**1. Compare three bars.** From the same batch of steel, a bar with a diameter of $12\,\mathrm{mm}$ was also measured. The cross-section of a round bar is $S_0 = \pi d_0^2/4$:

| $d_0$ [mm] | $S_0$ [mm²] | $F_m$ [kN] | $F_m/S_0$ [MPa] |
|---|---|---|---|
| 8 | 50.3 | 28.1 | 559 |
| 12 | 113.1 | 63.3 | 560 |
| 16 | 201.1 | 112.6 | 560 |

The forces are very different, but the quotient in the last column hardly changes at all. So the apprentice is wrong: the thicker bar carries more only because it has a larger cross-section. The steel is the same.

**2. Stress.** The force per unit cross-section is called **stress**:

$$\sigma = \frac{F}{S_0}$$

The unit is $\mathrm{N/mm^2}$, which is the same as $\mathrm{MPa}$. The greatest stress that the test piece withstands is called the **tensile strength** $R_m$. For our batch $R_m \approx 560\,\mathrm{MPa}$, regardless of the thickness.

**3. The tensile test.** We clamp a standard test piece in a tensile testing machine and stretch it slowly. The machine continuously records the force $F$ and the extension $\Delta L$ of the gauge length $L_0$. The relative extension is the **strain**:

$$\varepsilon = \frac{\Delta L}{L_0}$$

We draw the stress–strain diagram. Describe it in words, as if you were sketching it on a board:

- From the origin there is first a steep straight line. After unloading, the test piece returns to its original length: this is the **elastic** region.
- At the **yield strength** $R_e$ (if there is no distinct yield point, we take $R_{p0.2}$, the stress at a permanent strain of $0.2\,\%$) the line bends. From here on, part of the extension remains permanently: **plastic** deformation.
- The curve continues to rise to its peak, $R_m$. There a **neck**, a narrowing, starts to form at one spot.
- Then the curve falls until fracture. The material does not become weaker: the cross-section in the neck gets smaller, but we still divide by the initial $S_0$.

**4. The same gradient for different steels.** Compare the initial straight part for three steels:

| steel | $R_e$ [MPa] | gradient $\sigma/\varepsilon$ [GPa] |
|---|---|---|
| structural S235 | 235 | 210 |
| reinforcing B500B | 500 | 210 |
| spring steel | 1200 | 210 |

The yield strength changes by a factor of five, but the gradient stays the same. This gradient is the **modulus of elasticity** (Young's modulus) $E$, and the law is Hooke's law:

$$\sigma = E \cdot \varepsilon$$

$E$ describes **stiffness**, not strength. It depends mainly on the bonds between the atoms in the crystal lattice, so heat treatment hardly changes it. Aluminium has $E \approx 70\,\mathrm{GPa}$, so an aluminium beam of the same shape sags approximately three times as much as a steel one.

:::premisli
A metalworker replaces a steel beam made of S235 with one of the same shape made of S355 so that it will sag less. Will it really sag less under the same, small load? If not, what would he have to change to make it do so?
---
No. In the elastic region the strain is $\varepsilon = \sigma/E$, and $E$ is the same for both steels, $210\,\mathrm{GPa}$. The better steel withstands a greater load before it bends permanently, but the sag under the same force stays the same. Only a larger cross-section or a different material increases the stiffness.
:::

**5. Ductility.** After fracture we put the two parts together and measure the final gauge length $L_u$. The **elongation after fracture** is

$$A = \frac{L_u - L_0}{L_0} \cdot 100\,\%$$

A ductile steel (large $A$) deforms visibly before it fractures and so gives a warning. This is why reinforcement also needs a sufficiently large $A$.

**6. Hardness.** Hardness is the resistance to a hard body being pressed into the surface. The test is quick and hardly damages the piece:

- **Brinell (HB):** we press a ball of diameter $D$ into the surface with a force $F$ and measure the diameter of the indentation $d$. A smaller indentation means greater hardness.
- **Vickers (HV):** we press in a diamond pyramid and measure the diagonal of the indentation. Also suitable for hardened steel.
- **Rockwell (HRC):** we measure the depth to which a diamond cone is pressed in; the value is read off directly.

For Brinell

$$\mathrm{HB} = \frac{0.102 \cdot 2F}{\pi D \left(D - \sqrt{D^2 - d^2}\right)}$$

($F$ in N, $D$ and $d$ in mm). For unalloyed and low-alloy steels, hardness is related to strength: approximately, $R_m \approx 3.5 \cdot \mathrm{HB}$ in MPa. The estimate is rough, but you can measure hardness in a minute, whereas a tensile test requires a laboratory.

**7. Toughness.** Toughness is the ability of a material to absorb a lot of energy before it fractures. It is measured with the **Charpy test**: a heavy pendulum swings from a height $h_1$, strikes a notched test piece, breaks it and rises only to $h_2$. The energy absorbed is

$$\mathrm{KV} = m g (h_1 - h_2)$$

in joules. You notice a pattern: hardened steel is very hard but has a small $\mathrm{KV}$. Tempered steel is softer and much tougher. Hardness and toughness are often opposites.

For steels with the body-centred cubic lattice (ferritic steels), $\mathrm{KV}$ drops steeply below a certain temperature: this is the **transition temperature** between tough and brittle fracture. Face-centred cubic metals (aluminium, copper, austenitic stainless steel) do not have this transition.

:::premisli
Why do we measure toughness with a rapid blow on a notched test piece and not with a slow tensile test on a smooth bar?
---
Because a notch and a rapid blow are the worst possible conditions, which promote brittle fracture. In practice, a fence, a bolt or a beam has holes, threads and weld defects, and the load may be sudden. A smooth bar pulled slowly would stretch and show ductility that may not be there in the real component.
:::

## Rešeni primeri

### Example 1: the tensile strength of reinforcement

We pull a reinforcing bar with a diameter of $12\,\mathrm{mm}$ until it breaks; the maximum force is $64.5\,\mathrm{kN}$. The initial gauge length is $60\,\mathrm{mm}$, and after fracture it is $67.8\,\mathrm{mm}$. Calculate the tensile strength and the elongation after fracture.

**Podatki:** $d_0 = 12\,\mathrm{mm}$, $F_m = 64.5\,\mathrm{kN}$, $L_0 = 60\,\mathrm{mm}$, $L_u = 67.8\,\mathrm{mm}$
**Iščemo:** tensile strength $R_m$ and elongation after fracture $A$

:::formula
$S_0 = \dfrac{\pi d_0^2}{4}$, $R_m = \dfrac{F_m}{S_0}$, $A = \dfrac{L_u - L_0}{L_0} \cdot 100\,\%$
:::

**Rešitev:**

1. Cross-section, because we calculate strength with the initial cross-section: $S_0 = \dfrac{\pi \cdot 12^2}{4}\,\mathrm{mm^2} \approx 113.1\,\mathrm{mm^2}$.
2. We convert the force to newtons to get $\mathrm{N/mm^2}$: $F_m = 64\,500\,\mathrm{N}$.
3. $R_m = \dfrac{64\,500\,\mathrm{N}}{113.1\,\mathrm{mm^2}} \approx 570\,\mathrm{MPa}$.
4. Permanent extension: $67.8 - 60 = 7.8$ (in mm).
5. $A = \dfrac{7.8}{60} \cdot 100\,\% = 13\,\%$.
6. Answer: the tensile strength is approximately $570\,\mathrm{MPa}$, the elongation after fracture $13\,\%$.

### Example 2: a tie rod on scaffolding

A steel tie rod made of S235 with a length of $2.5\,\mathrm{m}$ and a diameter of $10\,\mathrm{mm}$ holds part of the scaffolding with a force of $12\,\mathrm{kN}$. Does it stay in the elastic region, and by how much does it extend? $E = 210\,\mathrm{GPa}$, $R_e = 235\,\mathrm{MPa}$.

**Podatki:** $L_0 = 2.5\,\mathrm{m} = 2500\,\mathrm{mm}$, $d_0 = 10\,\mathrm{mm}$, $F = 12\,\mathrm{kN}$, $E = 210\,\mathrm{GPa} = 210\,000\,\mathrm{MPa}$, $R_e = 235\,\mathrm{MPa}$
**Iščemo:** stress $\sigma$, comparison with $R_e$ and extension $\Delta L$

:::formula
$\sigma = \dfrac{F}{S_0}$, $\varepsilon = \dfrac{\sigma}{E}$, $\Delta L = \varepsilon \cdot L_0$
:::

**Rešitev:**

1. Cross-section: $S_0 = \dfrac{\pi \cdot 10^2}{4}\,\mathrm{mm^2} \approx 78.54\,\mathrm{mm^2}$.
2. Stress: $\sigma = \dfrac{12\,000\,\mathrm{N}}{78.54\,\mathrm{mm^2}} \approx 152.8\,\mathrm{MPa}$.
3. $152.8\,\mathrm{MPa} < 235\,\mathrm{MPa}$, so the tie rod is in the elastic region and Hooke's law holds.
4. Strain: $\varepsilon = \dfrac{152.8}{210\,000} \approx 7.28 \cdot 10^{-4}$.
5. Extension: $\Delta L \approx 7.28 \cdot 10^{-4} \cdot 2500\,\mathrm{mm} \approx 1.82\,\mathrm{mm}$.
6. Answer: the tie rod stays elastic and extends by approximately $1.8\,\mathrm{mm}$; after unloading it returns to its original length.

### Example 3: which steel is this?

A metalworker has a plate of an unknown structural steel. If it is S235, its tensile strength is between $360$ and $510\,\mathrm{MPa}$; if it is S355, between $470$ and $630\,\mathrm{MPa}$. With the Brinell test (ball $D = 10\,\mathrm{mm}$, force $29.42\,\mathrm{kN}$) he measures an indentation with a diameter of $4.8\,\mathrm{mm}$. Which steel is it likely to be?

**Podatki:** $D = 10\,\mathrm{mm}$, $F = 29\,420\,\mathrm{N}$, $d = 4.8\,\mathrm{mm}$, S235: $R_m = 360$ to $510\,\mathrm{MPa}$, S355: $R_m = 470$ to $630\,\mathrm{MPa}$
**Iščemo:** hardness $\mathrm{HB}$, estimate of $R_m$ and type of steel

:::formula
$\mathrm{HB} = \dfrac{0.102 \cdot 2F}{\pi D \left(D - \sqrt{D^2 - d^2}\right)}$, then $R_m \approx 3.5 \cdot \mathrm{HB}$
:::

**Rešitev:**

1. Under the root: $D^2 - d^2 = 100 - 23.04 = 76.96$, $\sqrt{76.96} \approx 8.773$.
2. The bracket: $10 - 8.773 = 1.227$ (in mm); this is twice the depth of the indentation.
3. Denominator: $\pi \cdot 10 \cdot 1.227 \approx 38.55$ (in $\mathrm{mm^2}$, twice the surface area of the indentation).
4. Numerator: $0.102 \cdot 2 \cdot 29\,420 \approx 6002$.
5. $\mathrm{HB} \approx \dfrac{6002}{38.55} \approx 156$.
6. Estimate of the strength: $R_m \approx 3.5 \cdot 156 = 546$ (in MPa).
7. $546\,\mathrm{MPa}$ is above the upper limit for S235 ($510\,\mathrm{MPa}$) and within the range of S355.
8. Answer: the plate is most probably made of S355. The conversion from hardness is only an estimate, so for a load-bearing structure we still require a test certificate.

### Example 4: your turn – steel for a winter building site

Steel for beams that will be outdoors in winter must have an impact energy of at least $27\,\mathrm{J}$ at $-20\,^\circ\mathrm{C}$. A Charpy pendulum has a mass of $20\,\mathrm{kg}$ and is released from a height of $1.50\,\mathrm{m}$. At $+20\,^\circ\mathrm{C}$ it rises to $1.10\,\mathrm{m}$ after breaking the test piece, and at $-20\,^\circ\mathrm{C}$ to $1.40\,\mathrm{m}$. Is the steel suitable?

**Podatki:** $m = 20\,\mathrm{kg}$, $g = 9.81\,\mathrm{m/s^2}$, $h_1 = 1.50\,\mathrm{m}$, $h_2 = 1.10\,\mathrm{m}$ (at $+20\,^\circ\mathrm{C}$), $h_2 = 1.40\,\mathrm{m}$ (at $-20\,^\circ\mathrm{C}$), requirement $\mathrm{KV} \geq 27\,\mathrm{J}$
**Iščemo:** impact energy $\mathrm{KV}$ at both temperatures

:::formula
$\mathrm{KV} = m g (h_1 - h_2)$
:::

**Rešitev:**

1. At $+20\,^\circ\mathrm{C}$: $\mathrm{KV} = 20 \cdot 9.81 \cdot 0.40 = 78.48$, that is, about $78\,\mathrm{J}$. At room temperature the steel is tough.
2. At $-20\,^\circ\mathrm{C}$ the height difference is $1.50 - 1.40 = 0.10$ (in m).
3. Calculate $\mathrm{KV}$ at $-20\,^\circ\mathrm{C}$ and compare it with the requirement.

:::premisli
What is $\mathrm{KV}$ at $-20\,^\circ\mathrm{C}$, and is the steel suitable?
---
$\mathrm{KV} = 20\,\mathrm{kg} \cdot 9.81\,\mathrm{m/s^2} \cdot 0.10\,\mathrm{m} \approx 19.6\,\mathrm{J}$. This is less than $27\,\mathrm{J}$, so the steel is not suitable. In the cold it is already below its transition temperature and fractures in a brittle way, although it has as much as $78\,\mathrm{J}$ at room temperature.
:::

## Pogoste napake

- **Force instead of stress.** “This bar withstands more, so it is better steel.” The force depends on the size of the piece, whereas the material is described by the stress $\sigma = F/S_0$. When you compare materials, always divide by the cross-section.
- **Diameter instead of radius.** $S_0 = \pi d_0^2$ is four times too large, and the stress is four times too small. Correct: $S_0 = \pi d_0^2/4 = \pi r^2$.
- **Confusing strength with stiffness.** A stronger steel does not sag less under the same force, because all steels have $E \approx 210\,\mathrm{GPa}$. Greater strength only means that permanent deformation sets in later.
- **Hard means tough.** A hardened chisel is very hard, but it can chip when struck. High hardness often means lower toughness; tempering achieves a balance.
- **Toughness is a constant property.** A ferritic steel that is tough at room temperature is brittle below the transition temperature. Always state toughness together with the test temperature.

## Povzetek

- Stress $\sigma = F/S_0$ (MPa = N/mm²) describes the material independently of the size of the piece; strain $\varepsilon = \Delta L/L_0$.
- The tensile test gives $E$ (stiffness, Hooke's law $\sigma = E\varepsilon$), the yield strength $R_e$ or $R_{p0.2}$, the tensile strength $R_m$ and the elongation after fracture $A$ (ductility).
- All steels have $E \approx 210\,\mathrm{GPa}$; strength varies greatly between steels, stiffness does not.
- Hardness (Brinell HB, Vickers HV, Rockwell HRC) is the resistance to indentation; for steels approximately $R_m \approx 3.5 \cdot \mathrm{HB}$.
- Toughness is measured with the Charpy test with a notch: $\mathrm{KV} = mg(h_1 - h_2)$ in J. Ferritic steels have a transition temperature below which they fracture in a brittle way.
- Hardness and toughness are often in opposition: hardening increases the hardness, tempering restores the toughness.

## Za izpit

You need to be able to state:

- the definitions of stress $\sigma = F/S_0$ and strain $\varepsilon = \Delta L/L_0$, and why we use them to describe the material independently of the size of the piece;
- the shape of the stress–strain diagram with the elastic and plastic regions, and the definitions of $R_e$, $R_{p0.2}$, $R_m$ and $A$;
- Hooke's law, the condition for its validity and the difference between stiffness ($E$) and strength ($R_e$, $R_m$);
- why the curve falls after $R_m$, although the material does not become weaker;
- the Brinell, Vickers and Rockwell hardness testing procedures, the Brinell equation and the estimate $R_m \approx 3.5 \cdot \mathrm{HB}$ with its range of validity;
- the Charpy test, the derivation of $\mathrm{KV} = mg(h_1 - h_2)$ from conservation of energy and the meaning of the transition temperature.

### Task 1

A round test piece of an unknown metal has $d_0 = 10\,\mathrm{mm}$ and $L_0 = 50\,\mathrm{mm}$. The tensile testing machine measures the following: at a force of $5.5\,\mathrm{kN}$ the extension is $0.050\,\mathrm{mm}$ (the straight part of the diagram); at a force of $21.2\,\mathrm{kN}$ the extension is $0.293\,\mathrm{mm}$; the maximum force is $24.3\,\mathrm{kN}$; after fracture $L_u = 56.0\,\mathrm{mm}$. (a) Calculate $E$ and decide whether the metal is steel or an aluminium alloy. (b) Show by calculation that the stress at $21.2\,\mathrm{kN}$ is the proof strength $R_{p0.2}$. (c) Calculate $R_m$ and $A$. (d) From this metal we make a tie rod with a length of $2.0\,\mathrm{m}$ for a force of $30\,\mathrm{kN}$. The stress must not exceed $R_{p0.2}/1.5$. Rods with diameters of $12$, $14$ and $16\,\mathrm{mm}$ are available. Which one do you choose, and by how much does the tie rod extend?

**Rešitev:**

1. Cross-section: $S_0 = \dfrac{\pi \cdot 10^2}{4}\,\mathrm{mm^2} \approx 78.54\,\mathrm{mm^2}$.
2. In the straight part: $\sigma = \dfrac{5500}{78.54} \approx 70.03\,\mathrm{MPa}$ and $\varepsilon = \dfrac{0.050}{50} = 0.001$.
3. $E = \dfrac{70.03}{0.001} = 70\,030\,\mathrm{MPa} \approx 70\,\mathrm{GPa}$. This is one third of the value for steel ($210\,\mathrm{GPa}$), so it is an aluminium alloy.
4. At $21.2\,\mathrm{kN}$: $\sigma = \dfrac{21\,200}{78.54} \approx 269.9\,\mathrm{MPa}$, total strain $\varepsilon = \dfrac{0.293}{50} = 0.00586$.
5. The elastic part of the strain would disappear after unloading: $\varepsilon_\mathrm{el} = \dfrac{269.9}{70\,030} \approx 0.00385$.
6. Permanent part: $0.00586 - 0.00385 = 0.00201$, that is, $0.2\,\%$. By definition, therefore, $R_{p0.2} \approx 270\,\mathrm{MPa}$.
7. $R_m = \dfrac{24\,300}{78.54} \approx 309\,\mathrm{MPa}$ and $A = \dfrac{56.0 - 50}{50} \cdot 100\,\% = 12\,\%$.
8. Permissible stress: $\dfrac{270}{1.5} = 180\,\mathrm{MPa}$. Cross-section needed: $\dfrac{30\,000}{180} \approx 166.7\,\mathrm{mm^2}$.
9. Smallest diameter: $d = \sqrt{\dfrac{4 \cdot 166.7}{\pi}} \approx 14.57\,\mathrm{mm}$. The $14\,\mathrm{mm}$ rod is too thin, so we choose $16\,\mathrm{mm}$.
10. For $16\,\mathrm{mm}$: $S = \dfrac{\pi \cdot 16^2}{4} \approx 201.1\,\mathrm{mm^2}$, $\sigma = \dfrac{30\,000}{201.1} \approx 149.2\,\mathrm{MPa}$.
11. Extension: $\Delta L = \dfrac{149.2}{70\,030} \cdot 2000\,\mathrm{mm} \approx 4.26\,\mathrm{mm}$.
12. Answer: (a) $E \approx 70\,\mathrm{GPa}$, an aluminium alloy; (b) the permanent strain is $0.2\,\%$, so $R_{p0.2} \approx 270\,\mathrm{MPa}$; (c) $R_m \approx 309\,\mathrm{MPa}$, $A = 12\,\%$; (d) the rod with a diameter of $16\,\mathrm{mm}$, which extends by approximately $4.3\,\mathrm{mm}$. A steel tie rod with the same load and the same cross-section would extend by only a third of this.

### Task 2

State precisely the definitions of the yield strength $R_e$, the proof strength $R_{p0.2}$, the tensile strength $R_m$ and the elongation after fracture $A$. Explain why the stress–strain curve falls after $R_m$. Then explain whether this statement is true: “Spring steel with $R_e = 1200\,\mathrm{MPa}$ is stiffer than S235 steel.” To do so, calculate the strain at the yield strength for both steels ($E = 210\,\mathrm{GPa}$).

**Rešitev:**

1. $R_e$ is the stress at which the material starts to yield: the strain increases without an increase in force and permanent (plastic) deformation begins; on the diagram the straight line bends there.
2. We use $R_{p0.2}$ when there is no distinct yield point: it is the stress at which a permanent strain of $0.2\,\%$ remains after unloading.
3. $R_m = F_m/S_0$ is the maximum force of the test divided by the initial cross-section; $A = \dfrac{L_u - L_0}{L_0} \cdot 100\,\%$ is the permanent relative extension of the gauge length after fracture and measures ductility.
4. The fall after $R_m$: at $R_m$ a neck starts to form. The cross-section in the neck shrinks quickly, so the test piece carries a smaller force. However, we still calculate the stress with the initial $S_0$, so the calculated value falls, although the material in the neck is not weaker.
5. Strain at the yield strength: S235 $\varepsilon = \dfrac{235}{210\,000} \approx 0.00112$, spring steel $\varepsilon = \dfrac{1200}{210\,000} \approx 0.00571$.
6. The statement is not true. Stiffness is measured by $E$, the gradient of the straight part, which is $210\,\mathrm{GPa}$ for both steels, because it is determined by the bonds between the atoms. At the same stress both have the same strain.
7. Conclusion: the two steels differ in strength. Spring steel can stretch elastically up to $0.57\,\%$, S235 only up to $0.11\,\%$, that is, approximately five times less; this is why the former is suitable for springs.

### Task 3

(a) A customer requires $R_m \geq 470\,\mathrm{MPa}$ for a plate of unalloyed steel. An inspector measures the Brinell hardness with a ball $D = 10\,\mathrm{mm}$ and a force of $29\,420\,\mathrm{N}$. What is the largest permissible diameter of the indentation for the plate still to be suitable according to the estimate $R_m \approx 3.5 \cdot \mathrm{HB}$? (b) A Charpy pendulum has a mass of $22\,\mathrm{kg}$, and its centre of mass is $0.80\,\mathrm{m}$ from the axis. We release it from a deflection of $140°$ from the vertical. After breaking a test piece at $+20\,^\circ\mathrm{C}$ it rises to $115°$, and at $-20\,^\circ\mathrm{C}$ to $128°$. The height of the centre of mass above its lowest position is $h = l(1 - \cos\alpha)$. Does the steel meet the requirement $\mathrm{KV} \geq 27\,\mathrm{J}$ at $-20\,^\circ\mathrm{C}$? Use $\cos 140° = -0.766$, $\cos 115° = -0.423$, $\cos 128° = -0.616$.

**Rešitev:**

1. Minimum hardness: $\mathrm{HB} = \dfrac{470}{3.5} \approx 134.3$.
2. From the Brinell equation we express the bracket: $D - \sqrt{D^2 - d^2} = \dfrac{0.102 \cdot 2F}{\pi D \cdot \mathrm{HB}} = \dfrac{6002}{\pi \cdot 10 \cdot 134.3} \approx 1.423$ (in mm).
3. The root: $\sqrt{D^2 - d^2} = 10 - 1.423 = 8.577$ (in mm).
4. $d = \sqrt{100 - 8.577^2} = \sqrt{100 - 73.56} \approx 5.14$ (in mm). A larger indentation means lower hardness, so we must have $d \leq 5.14\,\mathrm{mm}$.
5. Charpy: from $h = l(1 - \cos\alpha)$ it follows that $h_1 - h_2 = l(\cos\alpha_2 - \cos\alpha_1)$, so $\mathrm{KV} = m g\, l(\cos\alpha_2 - \cos\alpha_1)$.
6. Constant part: $m g\, l = 22 \cdot 9.81 \cdot 0.80 \approx 172.7$ (in J).
7. At $+20\,^\circ\mathrm{C}$: $\cos 115° - \cos 140° = -0.423 + 0.766 = 0.343$, $\mathrm{KV} \approx 172.7 \cdot 0.343 \approx 59.2\,\mathrm{J}$.
8. At $-20\,^\circ\mathrm{C}$: $-0.616 + 0.766 = 0.150$, $\mathrm{KV} \approx 172.7 \cdot 0.150 \approx 25.9\,\mathrm{J}$.
9. Answer: (a) the diameter of the indentation may be at most $5.14\,\mathrm{mm}$; (b) $25.9\,\mathrm{J} < 27\,\mathrm{J}$, so the steel does not meet the requirement at $-20\,^\circ\mathrm{C}$, although it has $59\,\mathrm{J}$ at room temperature. The transition temperature of this steel is too high for winter use.

## Drugače: Korak za korakom s številkami

A test piece of S235 has $d_0 = 10\,\mathrm{mm}$ ($S_0 \approx 78.54\,\mathrm{mm^2}$) and $L_0 = 50\,\mathrm{mm}$. The machine prints out:

| $F$ [kN] | $\Delta L$ [mm] | $\sigma$ [MPa] | $\varepsilon$ |
|---|---|---|---|
| 5 | 0.0152 | 63.7 | 0.000304 |
| 10 | 0.0303 | 127.3 | 0.000606 |
| 15 | 0.0455 | 191.0 | 0.000910 |

1. Divide each force by $S_0$: you get the $\sigma$ column.
2. Divide each extension by $L_0 = 50\,\mathrm{mm}$: you get the $\varepsilon$ column.
3. Check the proportionality: when the force doubles, so does the extension. We are in the elastic region.
4. Gradient: $191.0 / 0.000910 \approx 210\,000\,\mathrm{MPa} = 210\,\mathrm{GPa}$. This is $E$.
5. The rest of the printout shows that the curve bends at $18.5\,\mathrm{kN}$: $R_e = 18\,500 / 78.54 \approx 236\,\mathrm{MPa}$.
6. The maximum force is $28.3\,\mathrm{kN}$: $R_m = 28\,300 / 78.54 \approx 360\,\mathrm{MPa}$.
7. After fracture $L_u = 63\,\mathrm{mm}$: $A = 13/50 \cdot 100\,\% = 26\,\%$. A fairly ductile steel.

## Drugače: Kot zgodba

Tine the blacksmith forged a new chisel for a joiner. To make it cut well, he heated it until it glowed red and quenched it in water. A file slid along the blade as if along glass: the steel had become very hard, because martensite had formed.

The next day the joiner brought it back: at the first heavier blow the edge had chipped. Tine had gained hardness but lost toughness. Hard steel cannot deform, so the energy of the blow opens a crack.

After hardening the second chisel he heated it once more, this time only until the oxide turned straw yellow, approximately $230\,^\circ\mathrm{C}$, and cooled it. This is tempering. The chisel was slightly softer, but it no longer chipped.

In winter a sledge ran into his iron fence, and a rail snapped off like a dry branch. In summer the same fence had withstood every blow. The steel was below its transition temperature; a Charpy test in the cold would have shown this in advance.

## Preveri se

? Which statement about the stress–strain diagram in a tensile test of steel is correct?
- After the peak $R_m$ the curve falls because the material is weakened by the deformation.
~ The material in the neck even hardens. The curve falls because the cross-section in the neck gets smaller, while we divide by the initial $S_0$.
+ The gradient of the initial straight part is the modulus of elasticity $E$.
- The yield strength is the greatest stress that the test piece reaches.
~ The greatest stress is the tensile strength $R_m$. The yield strength $R_e$ is lower: that is where permanent deformation begins.
- The elongation after fracture is equal to the strain at the yield strength.
~ At the yield strength the strain is small (below $1\,\%$), whereas the elongation after fracture includes all of the plastic deformation, about $26\,\%$ for S235.
> In the elastic region $\sigma = E\varepsilon$ holds, so the gradient of the straight part is $E$, about $210\,\mathrm{GPa}$ for steel.

? A steel bar with a diameter of $20\,\mathrm{mm}$ breaks at a force of $141\,\mathrm{kN}$. What is its tensile strength?
- $112\,\mathrm{MPa}$
~ You get this with $S_0 = \pi d_0^2$. The cross-section of a circle is $\pi d_0^2/4$; otherwise it is four times too large.
- $353\,\mathrm{MPa}$
~ You get this if you calculate the cross-section as $d_0^2 = 400\,\mathrm{mm^2}$, that is, as a square instead of a circle.
+ $449\,\mathrm{MPa}$
- $0.449\,\mathrm{MPa}$
~ The force was left in kN. For $\mathrm{N/mm^2}$ convert it to N: $141\,000\,\mathrm{N}$.
> $S_0 = \pi \cdot 20^2/4 \approx 314.2\,\mathrm{mm^2}$, $R_m = 141\,000/314.2 \approx 449\,\mathrm{MPa}$.

? A student calculates the stress in a bar with $d_0 = 10\,\mathrm{mm}$ at a force of $15\,\mathrm{kN}$: “$S_0 = \pi \cdot 10^2 = 314\,\mathrm{mm^2}$, $\sigma = 15\,000/314 = 47.8\,\mathrm{MPa}$, safely far below $R_e = 235\,\mathrm{MPa}$.” Where is the mistake?
- The force should be in kN, not in N.
~ For $\mathrm{N/mm^2}$ = MPa the force must be in N; the student did this correctly.
+ In the formula for the cross-section the student inserted the diameter instead of the radius, so the stress is four times too small.
- The stress should also have been divided by $E$.
~ You divide by $E$ when you calculate the strain from the stress. For the stress itself, $F/S_0$ is enough.
- There is no mistake, the calculation is correct.
~ $\pi \cdot 10^2$ is the cross-section of a circle with a radius of $10\,\mathrm{mm}$, but the bar has a radius of $5\,\mathrm{mm}$.
> Correct: $S_0 = \pi \cdot 5^2 \approx 78.5\,\mathrm{mm^2}$, $\sigma \approx 191\,\mathrm{MPa}$. This is still below $R_e$, but the safety margin is much smaller than the student thought.

? We make a beam of the same shape once from S235 and once from spring steel with $R_e = 1200\,\mathrm{MPa}$. We load them with the same, small force. Which one sags more?
- The S235 beam, because it is weaker.
~ Weaker means that permanent deformation sets in at a smaller force. At a small force both are elastic, and the sag is determined by $E$.
- The spring steel beam, because it is springier.
~ Spring steel can deform elastically further before it bends permanently, but at the same force it does not sag more.
+ Both the same, because they have the same modulus of elasticity.
> Both steels have $E \approx 210\,\mathrm{GPa}$, so at the same stress the strain $\sigma/E$ is the same. They differ only in how much force they withstand.

? A joiner used a chisel immediately after it was hardened. When struck with a hammer, the blade chipped. What is the most probable cause?
- The chisel is too soft.
~ An edge that is too soft would fold over or be squashed, not chip.
- The steel has too small a modulus of elasticity.
~ Hardening hardly changes $E$; all steels have about $210\,\mathrm{GPa}$.
+ The steel is very hard but not tough enough, because it was not tempered.
- A hammer blow is too much for any steel.
~ A tempered chisel withstands such blows every day. The problem is the condition of the steel.
> Hardening produces martensite, which is hard and brittle. Tempering reduces the hardness only a little but greatly increases the toughness.

:::simboli
\sigma | stress | \sigma = \frac{F}{S_0} | MPa | MPa = N/mm²
F | force | | N
S_0 | initial cross-section | S_0 = \frac{\pi d_0^2}{4} | mm^2
d_0 | initial diameter of the test piece | | mm
F_m | maximum force in the tensile test | | N
R_m | tensile strength | R_m = \frac{F_m}{S_0} | MPa
R_e | yield strength | | MPa
R_{p0.2} | proof strength | | MPa | stress at a permanent strain of $0.2\,\%$
\varepsilon | strain | \varepsilon = \frac{\Delta L}{L_0} | –
\Delta L | extension | \Delta L = \varepsilon \cdot L_0 | mm
L_0 | initial gauge length | | mm
L_u | gauge length after fracture | | mm
E | modulus of elasticity | E = \frac{\sigma}{\varepsilon} | GPa | steel about $210\,\mathrm{GPa}$
A | elongation after fracture | A = \frac{L_u - L_0}{L_0} \cdot 100\,\% | \% | a measure of ductility
\mathrm{HB} | Brinell hardness | | – | no unit
D | diameter of the ball | | mm
d | diameter of the indentation | | mm
\mathrm{KV} | impact energy (Charpy toughness) | \mathrm{KV} = m g (h_1 - h_2) | J
m | mass of the pendulum | | kg
g | gravitational acceleration | | m/s^2
h_1 | initial height of the pendulum | | m
h_2 | height of the pendulum after fracture | | m
\pi | the number pi | |
:::
