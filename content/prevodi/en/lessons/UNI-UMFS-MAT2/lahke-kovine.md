---
izvirnik: ee67c61a752c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1906 the German metallurgist Alfred Wilm was looking for an aluminium alloy that he could harden like steel: he heated it and quenched it in water. An alloy with copper and magnesium was not hard after quenching, as he had expected it to be. But when he repeated the hardness measurements after a few days, the hardness was considerably greater. All that time the specimen had simply been lying in the laboratory. Under an optical microscope nothing in it had changed.

This cannot be explained with what we know about steels: steel is hardest immediately after quenching, and it softens with time and heating. Wilm's alloy, later named duralumin, gained its strength *after* quenching and without any visible change in structure. The explanation, invisibly small precipitates, was confirmed by X-ray diffraction only three decades later. This phenomenon, **precipitation hardening**, is the basis of aircraft structures, wheel rims, bicycle frames and phone housings. Below we compare three light metals, aluminium, magnesium and titanium, with steel, which you already know.

## Razlaga

### What “light” means

Light metals have a density below about $5\,\mathrm{g/cm^3}$. A comparison with iron:

- iron: $\rho = 7.87\,\mathrm{g/cm^3}$, $E = 210\,\mathrm{GPa}$, body-centred cubic (below $912\,^\circ\mathrm{C}$);
- aluminium: $\rho = 2.70\,\mathrm{g/cm^3}$, $E = 70\,\mathrm{GPa}$, face-centred cubic, melts at $660\,^\circ\mathrm{C}$;
- magnesium: $\rho = 1.74\,\mathrm{g/cm^3}$, $E = 45\,\mathrm{GPa}$, hexagonal close-packed, melts at $650\,^\circ\mathrm{C}$;
- titanium: $\rho = 4.51\,\mathrm{g/cm^3}$, $E \approx 110\,\mathrm{GPa}$, hexagonal $\alpha$ below $882\,^\circ\mathrm{C}$, body-centred cubic $\beta$ above it, melts at $1668\,^\circ\mathrm{C}$.

Notice that the elastic modulus falls in almost the same ratio as the density. The **specific stiffness** $E/\rho$ is about $25\,\mathrm{GPa\,cm^3/g}$ for all four. In tension, a light metal is not “stiffer for the same mass”. The advantage shows in the bending of thin walls and in the **specific strength** $R_\mathrm{p0.2}/\rho$, where good light alloys are several times better than structural steel.

### Aluminium alloys

Wrought alloys are designated with four digits (EN AW-xxxx). The first gives the main alloying element:

- 1xxx: pure aluminium (at least $99\,\%$), electrical conductors, foil;
- 3xxx: manganese, beverage cans and roofing;
- 5xxx: magnesium, ships and pressure vessels, good resistance to seawater;
- 2xxx: copper, aircraft structures (2024);
- 6xxx: magnesium and silicon, profiles and frames (6061, 6082);
- 7xxx: zinc with magnesium and copper, the strongest alloys (7075).

The 1xxx, 3xxx and 5xxx alloys are strengthened only by cold working (temper H). The 2xxx, 6xxx and 7xxx alloys are **heat-treatable**. Casting alloys (EN AC) are mostly Al-Si alloys (silumins), which cast well. The temper is written after a hyphen: O annealed, T4 solution annealed and naturally aged, T6 solution annealed and artificially aged to maximum strength.

### Precipitation hardening: a comparison with hardening steel

In steel, quenching traps the carbon in supersaturated martensite. This forms without diffusion and is hard at once; tempering (heating) softens it. In aluminium, quenching is only the first step and the alloy remains soft after it. The strength develops only during ageing, by diffusion.

**Definition.** **Precipitation hardening** is an increase in strength due to fine, uniformly distributed particles of a second phase that form from a supersaturated solid solution.

**The two conditions.** An alloy is precipitation-hardenable (1) if the solubility of the alloying element in the base metal falls sharply with decreasing temperature (the solvus curve in the phase diagram), and (2) if the precipitates formed during ageing are fine enough to hinder the motion of dislocations (at first coherent with the lattice of the matrix).

**Procedure (Al-$4\,\%$ Cu alloy):**

1. **Solution annealing** above the solvus (about $500\,^\circ\mathrm{C}$) but below the eutectic temperature $548\,^\circ\mathrm{C}$, in practice at $510$ to $520\,^\circ\mathrm{C}$: all the copper dissolves in $\alpha$.
2. **Quenching** in water: there is no time for diffusion and a **supersaturated solid solution** forms. At the same time many vacancies remain in the lattice, which later speed up diffusion.
3. **Ageing**: at room temperature (natural) or at $120$ to $200\,^\circ\mathrm{C}$ (artificial). The copper gathers into precipitates in the sequence: Guinier-Preston zones (platelets a few atoms thick) $\to$ $\theta''$ $\to$ $\theta'$ $\to$ the equilibrium phase $\theta$ ($\mathrm{Al_2Cu}$).

:::risba graf
opis: A qualitative graph of the strength Rp as a function of the ageing time t. From its initial value after quenching the strength first rises steeply, reaches a peak (temper T6) and then slowly falls (overageing). The axes have no numbers.
x: 0 .. 6 | 1 | t
y: 0 .. 6 | 1 | R_p
oznake: ne
f: 2 + 3*x*exp(1 - x) | debelo modra
točka: 1; 5 | peak (T6) | nad
napis: 4; 3,2 | overageing | nad
podnapis: Strength during ageing: a rise to the peak (T6), then overageing
:::

During ageing the strength first rises, reaches a peak and then falls. In overageing the precipitates grow, the distances between them increase and they lose coherence with the lattice. Dislocations then bypass them.

:::premisli
Why can we not harden Al-Mg alloys from the 5xxx group by ageing, although the solubility of magnesium also changes with temperature?
---
The precipitates that form in them are a coarse equilibrium phase at the grain boundaries, not fine coherent particles inside the grains. The first condition is met, the second is not: without fine precipitates there are no obstacles to dislocations. We therefore strengthen the 5xxx alloys by cold working.
:::

**Kinetics.** Ageing is a diffusion process, so it speeds up at higher temperature. The time to reach the same condition varies with absolute temperature according to the Arrhenius relation:

$$\frac{t_2}{t_1} = \exp\!\left(\frac{Q}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)\right)$$

where $Q$ is the activation energy of diffusion (for copper in aluminium about $130\,\mathrm{kJ/mol}$). A higher temperature gives a peak sooner, but a lower one: the precipitates grow faster and are coarser.

### Magnesium alloys

Magnesium is the lightest structural metal. It has a hexagonal lattice with few slip systems at room temperature, so it is difficult to cold work; sheet is formed at $200$ to $300\,^\circ\mathrm{C}$. Most of it is die cast. The most widely used alloy is **AZ91** (about $9\,\%$ Al, $1\,\%$ Zn): gearbox housings, steering wheel cores, laptop housings. Weaknesses: poor corrosion resistance, especially in contact with steel (a galvanic cell), and flammable chips during machining.

### Titanium alloys

Titanium is a good $40\,\%$ lighter than steel, has a very high specific strength, keeps it up to about $500\,^\circ\mathrm{C}$ and is extremely resistant to corrosion because of a dense layer of $\mathrm{TiO_2}$. It is expensive because it is extracted by a complicated process via $\mathrm{TiCl_4}$. Alloying elements stabilise one of the two modifications:

- **$\alpha$ stabilisers** (Al, O, N) raise the transition temperature;
- **$\beta$ stabilisers** (V, Mo, Nb, Fe) lower it.

We distinguish $\alpha$, $\alpha + \beta$ and $\beta$ alloys. The most common is the $\alpha + \beta$ alloy **Ti-6Al-4V**: aircraft parts, compressor blades, implants. $\alpha + \beta$ and $\beta$ alloys can also be hardened by heat treatment, with solution annealing and ageing.

:::premisli
Why is a titanium alloy a better choice for a part that works at $400\,^\circ\mathrm{C}$ than an aluminium alloy in the T6 temper, although the latter has a similar specific strength at room temperature?
---
At $400\,^\circ\mathrm{C}$ the aluminium alloy is far above its ageing temperature: the precipitates grow quickly, the alloy overages and loses its strength. Aluminium melts at only $660\,^\circ\mathrm{C}$, titanium at $1668\,^\circ\mathrm{C}$, so for titanium $400\,^\circ\mathrm{C}$ is relatively “cold”.
:::

## Rešeni primeri

### Example 1 (easier)

Compare the specific stiffness and the specific strength of the structural steel S355, the aluminium alloy EN AW-6061-T6, the magnesium alloy AZ91 and the titanium alloy Ti-6Al-4V.

**Podatki:** S355: $E = 210\,\mathrm{GPa}$, $\rho = 7.85\,\mathrm{g/cm^3}$, $R_\mathrm{p0.2} = 355\,\mathrm{MPa}$; 6061-T6: $68.9\,\mathrm{GPa}$; $2.70\,\mathrm{g/cm^3}$; $276\,\mathrm{MPa}$; AZ91: $45\,\mathrm{GPa}$; $1.81\,\mathrm{g/cm^3}$; $150\,\mathrm{MPa}$; Ti-6Al-4V: $114\,\mathrm{GPa}$; $4.43\,\mathrm{g/cm^3}$; $880\,\mathrm{MPa}$
**Iščemo:** $E/\rho$ and $R_\mathrm{p0.2}/\rho$

:::formula
specific stiffness $\dfrac{E}{\rho}$, specific strength $\dfrac{R_\mathrm{p0.2}}{\rho}$
:::

**Rešitev:**

1. Specific stiffness in $\mathrm{GPa\,cm^3/g}$: steel $210 / 7.85 \approx 26.8$; 6061 $68.9 / 2.70 \approx 25.5$; AZ91 $45 / 1.81 \approx 24.9$; titanium $114 / 4.43 \approx 25.7$.
2. Specific strength in $\mathrm{MPa\,cm^3/g}$: steel $355 / 7.85 \approx 45.2$; 6061 $276 / 2.70 \approx 102$; AZ91 $150 / 1.81 \approx 82.9$; titanium $880 / 4.43 \approx 199$.
3. Conclusion about stiffness: the values differ by only a few per cent. This is an empirical rule for almost all structural metals (the exception is beryllium with $E/\rho \approx 155\,\mathrm{GPa\,cm^3/g}$); a greater specific stiffness can be obtained only with composites.
4. Conclusion about strength: the titanium alloy is more than four times better than S355, the aluminium alloy more than twice.
5. Answer: for stiffness in tension all four metals are almost the same; for strength per unit mass Ti-6Al-4V leads, followed by 6061-T6 and AZ91, and S355 steel is last.

### Example 2: a car bonnet

A steel bonnet is a sheet $0.8\,\mathrm{mm}$ thick. We want to replace it with an aluminium one ($E = 70\,\mathrm{GPa}$, $\rho = 2.70\,\mathrm{g/cm^3}$) or a magnesium one ($E = 45\,\mathrm{GPa}$, $\rho = 1.81\,\mathrm{g/cm^3}$) with the same bending stiffness and the same area. What must the thickness be, and what is the mass compared with steel ($E = 210\,\mathrm{GPa}$, $\rho = 7.85\,\mathrm{g/cm^3}$)?

**Podatki:** $t_\mathrm{j} = 0.8\,\mathrm{mm}$, $E_\mathrm{j} = 210\,\mathrm{GPa}$, $\rho_\mathrm{j} = 7.85\,\mathrm{g/cm^3}$; Al: $70\,\mathrm{GPa}$; $2.70\,\mathrm{g/cm^3}$; Mg: $45\,\mathrm{GPa}$; $1.81\,\mathrm{g/cm^3}$
**Iščemo:** the thicknesses $t$ and the mass ratios $m/m_\mathrm{j}$

:::formula
bending stiffness of a plate $\propto E t^3$; equal stiffness: $t = t_\mathrm{j}\sqrt[3]{\dfrac{E_\mathrm{j}}{E}}$; $\dfrac{m}{m_\mathrm{j}} = \dfrac{\rho\, t}{\rho_\mathrm{j}\, t_\mathrm{j}}$
:::

**Rešitev:**

1. The stiffness of a plate is proportional to $E$ and to the cube of the thickness (second moment of area $b t^3/12$).
2. Aluminium: $\sqrt[3]{210/70} = \sqrt[3]{3} \approx 1.442$, so $t \approx 0.8 \cdot 1.442 \approx 1.15\,\mathrm{mm}$.
3. Mass: $\dfrac{2.70 \cdot 1.154}{7.85 \cdot 0.8} \approx 0.50$.
4. Magnesium: $\sqrt[3]{210/45} \approx 1.671$, $t \approx 1.34\,\mathrm{mm}$; mass $\dfrac{1.81 \cdot 1.337}{7.85 \cdot 0.8} \approx 0.39$.
5. Why light metals win here but not in tension: the thickness grows only with the cube root of the ratio of the moduli, while the mass is linear in the density. The criterion for bending of plates is $E^{1/3}/\rho$, not $E/\rho$.
6. Answer: the aluminium bonnet is about $1.15\,\mathrm{mm}$ thick and weighs half as much as the steel one; the magnesium one is about $1.34\,\mathrm{mm}$ thick and weighs $39\,\%$ of it.

### Example 3 (harder): planning a heat treatment

An Al-$4\,\%$ Cu alloy (mass fractions) is to be hardened by heat treatment. From the phase diagram: the solvus at $4\,\%$ Cu is at about $500\,^\circ\mathrm{C}$, the eutectic temperature is $548\,^\circ\mathrm{C}$, the solubility of copper in $\alpha$ at room temperature is about $0.1\,\%$, and the $\theta$ phase contains about $53\,\%$ Cu. (a) In what range should the solution annealing temperature be? (b) What would be the mass fraction of the $\theta$ phase at equilibrium at room temperature? (c) At $190\,^\circ\mathrm{C}$ the alloy reaches peak strength in $10\,\mathrm{h}$. How long does it need at $170\,^\circ\mathrm{C}$ if $Q = 130\,\mathrm{kJ/mol}$?

**Podatki:** $w_0 = 4\,\%$, $T_\mathrm{solvus} \approx 500\,^\circ\mathrm{C}$, $T_\mathrm{e} = 548\,^\circ\mathrm{C}$, $w_\alpha = 0.1\,\%$, $w_\theta = 53\,\%$, $t_1 = 10\,\mathrm{h}$ at $T_1 = 463.15\,\mathrm{K}$, $T_2 = 443.15\,\mathrm{K}$, $Q = 130\,\mathrm{kJ/mol}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** the temperature range, the fraction of $\theta$, the time $t_2$

:::formula
lever rule: $W_\theta = \dfrac{w_0 - w_\alpha}{w_\theta - w_\alpha}$; $t_2 = t_1 \exp\!\left(\dfrac{Q}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)\right)$
:::

**Rešitev:**

1. (a) The temperature must be above the solvus, so that all the copper dissolves, and below the eutectic temperature, otherwise the eutectic at the grain boundaries starts to melt (“burning”). The window is therefore from about $500$ to $548\,^\circ\mathrm{C}$; in practice near $510$ to $520\,^\circ\mathrm{C}$, with a safety margin on both sides.
2. (b) Lever rule: $W_\theta = \dfrac{4 - 0.1}{53 - 0.1} \approx 0.074$, that is about $7.4\,\%$ of the $\theta$ phase. It is exactly this copper that can form precipitates during ageing.
3. (c) The ratio $Q/R = 130\,000 / 8.314 \approx 15\,636\,\mathrm{K}$.
4. Difference of the reciprocal temperatures: $\dfrac{1}{443.15} - \dfrac{1}{463.15} \approx 9.744 \cdot 10^{-5}\,\mathrm{K^{-1}}$.
5. Exponent: $15\,636 \cdot 9.744 \cdot 10^{-5} \approx 1.524$; $\mathrm e^{1.524} \approx 4.59$.
6. Time: $t_2 \approx 10 \cdot 4.59 \approx 45.9\,\mathrm{h}$.
7. Answer: (a) between about $500$ and $548\,^\circ\mathrm{C}$; (b) about $7.4\,\%$ of the $\theta$ phase; (c) about $46\,\mathrm{h}$. A lower temperature means a longer time but usually a slightly higher peak, because the precipitates are finer.

### Example 4: your turn – an implant that disappears

For an ankle fracture a surgeon uses a degradable magnesium screw. The core of the screw has a radius of $1.5\,\mathrm{mm}$. Assume that in the body it corrodes uniformly from the surface at a rate of $0.4\,\mathrm{mm}$ per year. How long does it take for the core to disappear? What fraction of the original bending strength remains after $3$ months and after $1$ year, if it is proportional to $r^3$?

**Podatki:** $r_0 = 1.5\,\mathrm{mm}$, corrosion rate $0.4\,\mathrm{mm}$ per year, strength $\propto r^3$
**Iščemo:** the degradation time and the two strength fractions

:::formula
$r(t) = r_0 - v_\mathrm{k} t$, strength fraction $= \left(\dfrac{r}{r_0}\right)^3$
:::

**Rešitev:**

1. Degradation time of the core: $1.5 / 0.4 = 3.75$ years.
2. After $3$ months ($0.25$ years): $r = 1.5 - 0.1 = 1.4\,\mathrm{mm}$.
3. After $1$ year: $r = 1.1\,\mathrm{mm}$.
4. Now calculate the strength fractions and consider whether the screw does its job if the bone heals in three months.

:::premisli
What are the fractions, and what do they mean for the patient?
---
After $3$ months $(1.4/1.5)^3 \approx 0.81$, after a year $(1.1/1.5)^3 \approx 0.39$. The screw holds with more than $80\,\%$ of its strength until the bone heals, and then the bone gradually takes over the load. No second operation is needed to remove it. A titanium screw would stay in place or would have to be removed.
:::

## Pogoste napake

- **“Aluminium is stiffer than steel for the same mass.”** Not in tension: $E/\rho$ is almost the same. The advantage is in the bending of thin walls and in strength.
- **Quenching aluminium as if hardening steel.** After quenching the alloy is soft; only ageing gives it strength. In steel the strength is greatest immediately after quenching.
- **Longer or hotter ageing is always better.** After the peak the strength falls (overageing); this is why 2xxx and 7xxx alloys must not operate for long above about $150\,^\circ\mathrm{C}$.
- **Solution annealing “as high as possible”.** Above the eutectic temperature the grain boundaries partly melt and the alloy is useless.
- **Every aluminium alloy hardens by ageing.** The 1xxx, 3xxx and 5xxx alloys are not heat-treatable; we strengthen them by cold working.

## Povzetek

- Light metals: Al ($2.70\,\mathrm{g/cm^3}$; $70\,\mathrm{GPa}$), Mg ($1.74$; $45\,\mathrm{GPa}$), Ti ($4.51$; $110\,\mathrm{GPa}$); $E/\rho$ is almost the same as for steel, but the specific strength is greater.
- Al alloys: 1xxx, 3xxx, 5xxx work hardening only; 2xxx, 6xxx, 7xxx heat-treatable; tempers O, H, T4, T6.
- Precipitation hardening: solution annealing above the solvus and below the eutectic, quenching to a supersaturated solution, ageing (GP zones, $\theta''$, $\theta'$, $\theta$); overageing after the peak.
- The two conditions: the solubility falls with decreasing temperature, and fine (coherent) precipitates form.
- Mg: hexagonal lattice, difficult to cold work, die casting (AZ91), corrosion.
- Ti: $\alpha$ (hcp) below $882\,^\circ\mathrm{C}$, $\beta$ (bcc) above; $\alpha$ stabilisers Al, O, N, $\beta$ stabilisers V, Mo; Ti-6Al-4V; excellent corrosion resistance and biocompatible.

## Za izpit

You need to be able to explain:

- the two conditions for precipitation hardening and the three steps of the procedure with the purpose of each;
- the precipitation sequence in Al-Cu and why the strength falls after the peak;
- the difference between hardening steel and precipitation hardening of aluminium;
- the designations of wrought aluminium alloys and tempers, and which groups are heat-treatable;
- the structure and stabilisers of titanium alloys and the properties of magnesium alloys;
- why $E/\rho$ is almost the same for metals, and when a light metal nevertheless saves mass.

### Task 1

A tie rod of length $0.8\,\mathrm{m}$ carries a force of $50\,\mathrm{kN}$ with a safety factor of $1.5$ against yielding. We choose between S355 ($E = 210\,\mathrm{GPa}$, $\rho = 7.85\,\mathrm{g/cm^3}$, $R_\mathrm{p0.2} = 355\,\mathrm{MPa}$), 7075-T6 ($71.7\,\mathrm{GPa}$; $2.81\,\mathrm{g/cm^3}$; $505\,\mathrm{MPa}$), AZ91 ($45\,\mathrm{GPa}$; $1.81\,\mathrm{g/cm^3}$; $150\,\mathrm{MPa}$) and Ti-6Al-4V ($114\,\mathrm{GPa}$; $4.43\,\mathrm{g/cm^3}$; $880\,\mathrm{MPa}$). (a) The rod may extend by at most $0.4\,\mathrm{mm}$. Which material gives the lightest rod? (b) What if the permitted extension is $2\,\mathrm{mm}$?

**Rešitev:**

1. Cross-section from strength: $A_\mathrm{s} = S F / R_\mathrm{p0.2}$. Cross-section from stiffness: $A_\mathrm{k} = F L / (E\,\Delta L)$. We take the larger one; the mass is $m = \rho A L$.
2. Strength: S355 $1.5 \cdot 50\,000 / 355 \approx 211\,\mathrm{mm^2}$; 7075 $\approx 149\,\mathrm{mm^2}$; AZ91 $500\,\mathrm{mm^2}$; titanium $\approx 85\,\mathrm{mm^2}$.
3. (a) Stiffness at $\Delta L = 0.4\,\mathrm{mm}$: S355 $50\,000 \cdot 800 / (210\,000 \cdot 0.4) \approx 476\,\mathrm{mm^2}$; 7075 $\approx 1395\,\mathrm{mm^2}$; AZ91 $\approx 2222\,\mathrm{mm^2}$; titanium $\approx 877\,\mathrm{mm^2}$. In all cases stiffness decides.
4. Masses (a): S355 $7850 \cdot 476 \cdot 10^{-6} \cdot 0.8 \approx 2.99\,\mathrm{kg}$; 7075 $\approx 3.14\,\mathrm{kg}$; titanium $\approx 3.11\,\mathrm{kg}$; AZ91 $\approx 3.22\,\mathrm{kg}$.
5. Conclusion (a): when stiffness in tension decides, the mass is proportional to $\rho/E$; because $E/\rho$ is almost the same, the masses are almost equal, and steel, the cheapest, is even the lightest.
6. (b) At $\Delta L = 2\,\mathrm{mm}$ the cross-sections from stiffness are five times smaller: S355 $95\,\mathrm{mm^2}$, 7075 $279\,\mathrm{mm^2}$, AZ91 $444\,\mathrm{mm^2}$, titanium $175\,\mathrm{mm^2}$.
7. The larger cross-section decides: S355 strength ($211\,\mathrm{mm^2}$), 7075 stiffness ($279$), AZ91 strength ($500$), titanium stiffness ($175$).
8. Masses (b): S355 $\approx 1.33\,\mathrm{kg}$; 7075 $\approx 0.63\,\mathrm{kg}$; AZ91 $\approx 0.72\,\mathrm{kg}$; titanium $\approx 0.62\,\mathrm{kg}$.
9. Answer: (a) all the options weigh about $3\,\mathrm{kg}$, and the steel one is the lightest; (b) titanium and 7075-T6 are almost equivalent (about $0.6\,\mathrm{kg}$), half the weight of steel; because of the price we would choose 7075-T6.

### Task 2

State precisely the two conditions for precipitation hardening and describe the procedure for an Al-Cu alloy. Explain why the strength reaches a peak during ageing, and compare the procedure with the quenching and tempering of steel.

**Rešitev:**

1. The conditions: the solubility of the alloying element in the base solid solution falls sharply with decreasing temperature; during ageing fine, uniformly distributed, initially coherent precipitates form.
2. Solution annealing above the solvus and below the eutectic dissolves the copper in $\alpha$; quenching traps the copper in a supersaturated solution and preserves the vacancies; ageing allows precipitates to form by diffusion.
3. Sequence: GP zones $\to$ $\theta''$ $\to$ $\theta'$ $\to$ $\theta$ ($\mathrm{Al_2Cu}$); the first are coherent, the last incoherent and coarse.
4. The peak: dislocations *cut through* small coherent precipitates, and the force needed is greater the larger the precipitate. Dislocations *bypass* large precipitates (the Orowan mechanism), and the force needed falls with increasing distance between the precipitates. The strength is greatest at the size where the two mechanisms meet.
5. Comparison: in steel, quenching creates hard martensite without diffusion, and tempering reduces the hardness and increases the toughness by diffusion. In aluminium, quenching gives a soft supersaturated solution, and ageing increases the strength by diffusion. What they have in common is that quenching creates a non-equilibrium state, which we then bring closer to equilibrium in a controlled way.

## Drugače: Na sliki

Imagine a dislocation as a rope that you drag across a field with pegs.

- Immediately after quenching there are no pegs: the copper is dissolved atom by atom, and the rope slides easily. The alloy is soft.
- In early ageing many tiny, soft pegs have been driven in at small distances. The rope has to cut through them. The bigger they are, the harder it gets.
- At the peak the pegs are just large enough for the rope to be barely able to cut them, and they are still closely spaced.
- In overageing the tiny pegs merge into a few thick posts. The rope cannot cut them, but it can bow out between them and go round. The gaps are large, so it gets easier again.

The curve of strength against time from the explanation is therefore a hill: on the left, cutting is decisive, on the right, bypassing.

## Drugače: Uporaba v stroki

- **Aviation.** The lower side of wings is often made of 2024-T3 (fatigue resistance), the upper side of 7075-T6 or newer 7xxx alloys (compressive strength).
- **Welding heat-treatable alloys.** In the heat-affected zone of a weld in 6061-T6 the precipitates partly dissolve, and slightly further from the weld they overage; the strength next to the weld drops by a third or more, which the designer must take into account, or the weld must be heat treated again.
- **Automotive industry.** Aluminium 6xxx sheet is supplied in the T4 temper. During paint baking (about $180\,^\circ\mathrm{C}$, $20$ to $30\,\mathrm{min}$) the car body is partly artificially aged, so one heat treatment does two jobs.
- **Medicine.** Ti-6Al-4V and pure titanium are the standard for hip prostheses, dental implants and bone plates. Bone bonds directly to titanium oxide (osseointegration). The modulus of titanium ($110\,\mathrm{GPa}$) is still several times greater than that of cortical bone (about $10$ to $30\,\mathrm{GPa}$), so the implant takes over part of the load and the bone around it may become thinner. Degradable magnesium screws are used for smaller fractures.

## Preveri se

? Which classification of wrought aluminium alloys is correct?
- heat-treatable: 1xxx, 3xxx, 5xxx
~ These groups have no fine precipitates; we strengthen them by cold working.
+ heat-treatable: 2xxx, 6xxx, 7xxx; work hardening only: 1xxx, 3xxx, 5xxx
- all groups are heat-treatable, they differ only in strength
~ The condition of fine precipitates is met only by alloys with Cu, Mg+Si and Zn+Mg.
- only casting alloys are heat-treatable
~ Al-Si-Mg casting alloys are indeed hardenable, but so are the wrought 2xxx, 6xxx and 7xxx alloys.
> Heat-treatable alloys are those in which fine particles precipitate from a supersaturated solution: Al-Cu, Al-Mg-Si, Al-Zn-Mg.

? A steel bonnet weighs $10\,\mathrm{kg}$. Approximately how much does an aluminium bonnet with the same bending stiffness weigh?
- about $3.4\,\mathrm{kg}$
~ This is only the ratio of the densities; for the same stiffness the aluminium bonnet must be thicker.
+ about $5\,\mathrm{kg}$
- about $10\,\mathrm{kg}$
~ The same mass would apply for the same stiffness in tension; in bending the thickness grows only with the cube root.
- about $15\,\mathrm{kg}$
~ Only the greater thickness is taken into account: $10 \cdot 1.44 \approx 14.4\,\mathrm{kg}$. It was forgotten that aluminium has only about a third of the density of steel.
> Thickness $\times 1.44$, density $\times 0.344$, mass $\times 0.50$, that is about $5\,\mathrm{kg}$.

? Why does the strength of an aluminium alloy fall when it is aged for too long?
- Because the copper dissolves in the aluminium again.
~ At the ageing temperature the solution is supersaturated; copper precipitates, it does not dissolve.
- Because martensite forms during ageing.
~ Martensite forms when steel is quenched; there is none in aluminium alloys.
+ Because the precipitates grow and become fewer and incoherent, so dislocations bypass them.
- Because the grains melt at the boundaries.
~ This happens when the alloy is overheated above the eutectic temperature during solution annealing, not during ageing.
> Overageing: coarse, sparse precipitates are a weaker obstacle than closely spaced fine ones, because dislocations bypass them by the Orowan mechanism.

? A drawing says EN AW-6082-T6. What has been done to the material?
- annealed and slowly cooled
~ That is temper O, the softest.
- cold rolled and then stabilised
~ Those are the H tempers, for alloys that are not heat-treatable.
+ solution annealed, quenched and artificially aged to maximum strength
- solution annealed, quenched and naturally aged
~ That is temper T4; T6 means artificial ageing at an elevated temperature.
> T6 = solution annealing + quenching + artificial ageing to the peak.

? Springs of beryllium bronze (Cu with about $2\,\%$ Be) reach a very high strength after quenching and ageing. What does this tell us about the Cu-Be phase diagram?
+ The solubility of beryllium in copper falls sharply with decreasing temperature, and fine precipitates form during ageing.
- Beryllium does not dissolve in copper at all.
~ Without solubility at high temperature there is no supersaturated solution, and therefore no precipitation hardening.
- The alloy undergoes a martensitic transformation at high temperature.
~ Hardening by ageing after quenching does not need martensite; that is the mechanism of steels.
- The solubility of beryllium increases slowly and uniformly with temperature.
~ A small change in solubility does not give a sufficiently supersaturated solution for strong hardening.
> The same conditions as for Al-Cu apply to every precipitation-hardenable alloy, including those of copper, nickel and titanium.

:::simboli
\rho | density | | g/cm^3
E | elastic modulus | | GPa
R_\mathrm{p0.2} | yield strength | | MPa | stress at $0.2\,\%$ permanent strain
t | sheet thickness or time | | mm | ageing time in h
t_\mathrm{j} | thickness of the steel sheet | | mm
E_\mathrm{j} | modulus of steel | | GPa
\rho_\mathrm{j} | density of steel | | g/cm^3
m | mass | m = \rho A L | kg
m_\mathrm{j} | mass of the steel part | | kg
W_\theta | mass fraction of the $\theta$ phase | W_\theta = \frac{w_0 - w_\alpha}{w_\theta - w_\alpha} | –
w_0 | mass fraction of copper in the alloy | | – | in per cent
w_\alpha | solubility of copper in $\alpha$ | | – | in per cent
w_\theta | fraction of copper in the $\theta$ phase | | – | in per cent
t_1, t_2 | ageing times | | h
T_1, T_2 | ageing temperatures | | K
Q | activation energy of diffusion | | J/mol
R | molar gas constant | | J/(mol\,K)
r | radius of the screw core | r = r_0 - v_\mathrm{k} t | mm
r_0 | initial radius | | mm
v_\mathrm{k} | corrosion rate | | mm/year
A | cross-section | | mm^2
L | length of the rod | | m
F | force | | N
S | safety factor | | –
\Delta L | extension | | mm
:::
