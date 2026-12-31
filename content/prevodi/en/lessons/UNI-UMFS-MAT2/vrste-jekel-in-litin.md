---
izvirnik: 8993892eec19
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

From an ISBN a librarian can tell the country and the publisher without opening the book. From the label on a medicine a pharmacist can tell the active ingredient and the dose. A mechanical engineer gets a drawing on which the shaft is marked only **42CrMo4** and the pump housing **EN-GJL-250**. These two short designations work like an ISBN: every character in its place means something. From the first you can tell that this is a steel with $0.42\,\%$ carbon, about $1\,\%$ chromium and some molybdenum, suitable for quenching and tempering. From the second, that the housing is made of grey cast iron with lamellar graphite and a tensile strength of at least $250\,\mathrm{MPa}$.

There are several thousand steels. If you can read designations, you can tell the properties from a drawing, choose a replacement from a catalogue, and not mix up stainless steel with ordinary steel in the warehouse. If you cannot, you order the wrong material, which welds badly, rusts or cracks.

## Razlaga

**First, one designation from start to finish.** Let us take **42CrMo4**.

1. The designation starts with a number, not with a letter (S, E, C, X or HS). It is therefore a **low-alloy** steel, designated by chemical composition (no alloying element reaches $5\,\%$).
2. The first number is a hundred times the mass fraction of carbon in per cent: $\frac{42}{100} = 0.42\,\%\ \mathrm{C}$.
3. The alloying elements follow in order of decreasing content: chromium, then molybdenum.
4. The number after the symbols is the content of the first element multiplied by a factor. For chromium the factor is $4$, so $\frac{4}{4} = 1\,\%\ \mathrm{Cr}$. Molybdenum has no number: its content is small and is not given in the designation.
5. The numerical designation of the same steel is **1.7225**. The first 1 means steel, the next two digits the group, and the last two the serial number.

The carbon, $0.42\,\%$, makes hardening possible, while chromium and molybdenum increase the hardenability. We quench and temper such a steel for shafts, bolts and gears. From one short designation we have obtained the composition and the use. Now let us generalise the rules.

**Definition.** **Steel** is an alloy of iron and carbon that has less than about $2\,\%$ carbon (more precisely $2.06\,\%$ according to the iron–cementite diagram; $2.11\,\%$ in English-language sources) and can be worked plastically. **Cast iron** has more carbon, usually $2.5$ to $4\,\%$; it is not forged but cast.

**Designation of steels according to the standard SIST EN 10027.** Part 1 specifies symbolic designations (steel names) in two groups, Part 2 numerical ones (steel numbers).

*Group 1: by use and mechanical properties.* The letter gives the purpose, the number the minimum yield strength $R_\mathrm{e}$ in $\mathrm{MPa}$ (for the thinnest products):
- **S**: structural steels, for example S235JR, S355J2;
- **E**: engineering steels, for example E295;
- **P**: steels for pressure vessels; **B**: steels for reinforcing concrete.

Additional symbols after S give the impact toughness: **JR** is $27\,\mathrm{J}$ at $20\,°\mathrm{C}$, **J0** at $0\,°\mathrm{C}$, **J2** at $-20\,°\mathrm{C}$. The yield strength falls with thickness: for S235 it is only $225\,\mathrm{MPa}$ for thicknesses from $16$ to $40\,\mathrm{mm}$.

*Group 2: by chemical composition.*
- **Unalloyed** (less than $1\,\%$ Mn): **C** + a hundred times the carbon content in per cent. C45 has $0.45\,\%$ C.
- **Low-alloy** (every element below $5\,\%$; unalloyed steels with at least $1\,\%$ Mn, for example 28Mn6, are designated in the same way): a hundred times the C content, the symbols of the elements, then the contents multiplied by factors: $4$ for Cr, Co, Mn, Ni, Si, W; $10$ for Al, Cu, Mo, Nb, Ti, V (and others); $100$ for N, P, S; $1000$ for B.
- **High-alloy** (at least one element at $5\,\%$ or more): **X** + a hundred times the C content, the symbols, then the *actual* contents separated by hyphens. X5CrNi18-10 has $0.05\,\%$ C, $18\,\%$ Cr and $10\,\%$ Ni.
- **High-speed**: **HS** + the contents of W, Mo, V, Co in that order. HS6-5-2 has $6\,\%$ W, $5\,\%$ Mo, $2\,\%$ V.

:::premisli
Why does a low-alloy steel have factors (16MnCr5 has $1.25\,\%$ Mn), but a high-alloy steel actual contents?
---
In low-alloy steels the contents are small, often below $1\,\%$. With a factor we get a whole number that is not confused with the carbon. In high-alloy steels the contents are large (for example $18\,\%$ Cr), so they can be written directly; the letter X tells us to read the numbers differently.
:::

**Structural steels.** The most common are S235, S275 and S355. We buy them by mechanical properties, not by composition. They must be **weldable**, so they have little carbon (usually below $0.2\,\%$). We assess weldability with the **carbon equivalent** (IIW formula):

$$\mathrm{CE} = C + \frac{\mathrm{Mn}}{6} + \frac{\mathrm{Cr} + \mathrm{Mo} + \mathrm{V}}{5} + \frac{\mathrm{Ni} + \mathrm{Cu}}{15}$$

where the element symbols are the mass fractions in per cent. Up to about $0.45$ the steel is readily weldable; from $0.45$ to $0.6$ we preheat it; above $0.6$ welding is demanding, because brittle martensite forms in the heat-affected zone.

Engineering steels also include **quenched and tempered** steels ($0.3$ to $0.5\,\%$ C, for example C45, 42CrMo4) for shafts, and **case-hardening** steels (below $0.2\,\%$ C, for example 16MnCr5), which are carburised at the surface and quenched for gears: a hard surface, a tough core.

**Tool steels** need hardness and wear resistance, so they have more carbon and carbide-forming elements.
- For cold work: X153CrMoV12 (1.2379), for blades and punches.
- For hot work: X40CrMoV5-1 (1.2344), for die-casting dies, because it keeps its strength at high temperature.
- High-speed: HS6-5-2 (1.3339), for drills and milling cutters; the hardness remains even when the cutting edge is red hot.

**Stainless steels** (SIST EN 10088) have at least $10.5\,\%$ chromium and at most $1.2\,\%$ carbon. At the surface the chromium forms a thin layer of chromium oxide that renews itself when damaged (**passivation**). By microstructure:
- **austenitic**, X5CrNi18-10 (1.4301): nickel preserves the face-centred lattice; the steel is tough, non-magnetic and readily weldable, but cannot be hardened by quenching;
- **ferritic**, X6Cr17 (1.4016): no nickel, magnetic, cheaper;
- **martensitic**, X20Cr13 (1.4021): enough carbon for hardening, magnetic, for knives and surgical instruments;
- **duplex**, X2CrNiMoN22-5-3 (1.4462): half ferrite, half austenite, higher strength and resistance to stress corrosion.

**Cast irons.** During cooling the carbon separates out as graphite or remains in cementite. The shape of the graphite decides the properties.
- **Grey cast iron with lamellar graphite**, EN-GJL-250: the number is the minimum tensile strength $R_\mathrm{m}$ in $\mathrm{MPa}$. The flakes act as notches, so it is brittle in tension (elongation below $1\,\%$), while in compression it is three to four times stronger. It damps vibrations well and is easy to machine and cast. Housings, machine bases, brake discs.
- **Cast iron with spheroidal graphite** (ductile or nodular), EN-GJS-400-15: $R_\mathrm{m} \ge 400\,\mathrm{MPa}$ and an elongation of $15\,\%$. The nodules do not act as notches, so the cast iron is tough. Crankshafts, pipes, chassis parts.
- **White cast iron**: all the carbon is in cementite, very hard and brittle; for wear parts and as the starting material for malleable cast iron.

A sketch of the view under the microscope (the graphite is dark):

:::risba skica
opis: Two fields under the microscope, the graphite is dark. On the left grey cast iron (GJL): graphite in thin flakes with different orientations and sharp tips. On the right ductile cast iron (GJS): graphite in separate round nodules without edges.
območje: 0; 0 .. 32; 16,5
pravokotnik: 1; 4,5 .. 15; 14 | ozadje
pravokotnik: 17; 4,5 .. 31; 14 | ozadje
lik: 1,5; 11,45 -> 2,84; 12,44 -> 4,5; 12,55 -> 2,99; 12,03 | polno
lik: 5,94; 13,05 -> 7,27; 12,69 -> 8,06; 11,55 -> 7,02; 12,32 | polno
lik: 10,8; 10,79 -> 11,09; 12,23 -> 12,2; 13,21 -> 11,47; 12,02 | polno
lik: 12,34; 10,81 -> 13,62; 10,95 -> 14,66; 10,19 -> 13,51; 10,53 | polno
lik: 3,54; 11,15 -> 4,86; 10,3 -> 5,46; 8,85 -> 4,52; 10,02 | polno
lik: 6,83; 9,5 -> 8,42; 10,26 -> 10,17; 10,1 -> 8,49; 9,83 | polno
lik: 1,74; 7,05 -> 2,53; 8,19 -> 3,86; 8,55 -> 2,78; 7,82 | polno
lik: 5,18; 7,98 -> 6,66; 7,94 -> 7,82; 7,02 -> 6,51; 7,53 | polno
lik: 10,19; 6,44 -> 10,05; 7,72 -> 10,81; 8,76 -> 10,47; 7,61 | polno
lik: 12,08; 7,92 -> 13,33; 7,33 -> 13,92; 6,08 -> 13,02; 7,02 | polno
lik: 3,11; 5,88 -> 4,46; 6,47 -> 5,89; 6,12 -> 4,5; 6,03 | polno
lik: 8,6; 6,59 -> 9,41; 6,14 -> 9,4; 5,21 -> 9,03; 5,92 | polno
krog: 19; 12,5 | 0,55 | polno
krog: 23,5; 12,8 | 0,55 | polno
krog: 28,5; 12,3 | 0,55 | polno
krog: 21,2; 10,3 | 0,55 | polno
krog: 26; 10,5 | 0,55 | polno
krog: 29,5; 9,6 | 0,55 | polno
krog: 18,8; 8 | 0,55 | polno
krog: 23,6; 8,2 | 0,55 | polno
krog: 27,8; 7,6 | 0,55 | polno
krog: 20,8; 6 | 0,55 | polno
krog: 25,2; 6 | 0,55 | polno
krog: 29,6; 5,8 | 0,55 | polno
napis: 8; 15,3 | grey (GJL) | sredina | debelo
napis: 24; 15,3 | ductile (GJS) | sredina | debelo
napis: 8; 3,2 | flakes:
napis: 8; 1,4 | sharp edges
napis: 24; 3,2 | nodules:
napis: 24; 1,4 | no edges
:::

:::premisli
Grey and ductile cast iron can have the same composition. What happens to the tensile elongation if we change the graphite flakes into nodules, and why?
---
The elongation increases from less than $1\,\%$ to several per cent (to $15\,\%$ for GJS-400-15). The sharp edges of the flakes concentrate the stress, and a crack runs from flake to flake. A nodule has no sharp edges, so the metal matrix between the nodules can deform plastically.
:::

## Rešeni primeri

### Example 1 (easier): a tension bar of S235

A bar with cross-section $20\,\mathrm{mm} \times 10\,\mathrm{mm}$ is made of S235JR steel. What force may we load it with if we require a safety factor of $1.5$ against yielding? What does JR mean?

**Podatki:** designation S235JR, cross-section $A = 20\,\mathrm{mm} \cdot 10\,\mathrm{mm} = 200\,\mathrm{mm^2}$, thickness $10\,\mathrm{mm}$, safety factor $\nu = 1.5$
**Iščemo:** the permissible force $F$ and the meaning of JR

:::formula
$F = \dfrac{R_\mathrm{e} \cdot A}{\nu}$
:::

**Rešitev:**

1. S means structural steel, $235$ the minimum yield strength in $\mathrm{MPa}$ for thicknesses up to $16\,\mathrm{mm}$. The bar is $10\,\mathrm{mm}$ thick, so $R_\mathrm{e} = 235\,\mathrm{MPa}$.
2. $F = \frac{235 \cdot 200}{1.5} \approx 31\,333\,\mathrm{N}$ (unit: $\mathrm{MPa} \cdot \mathrm{mm^2} = \mathrm{N}$).
3. JR means that at $20\,°\mathrm{C}$ the steel absorbs at least $27\,\mathrm{J}$ of impact energy. For cold conditions we would need J0 or J2.
4. Answer: the bar may be loaded with about $31\,\mathrm{kN}$; JR guarantees toughness at room temperature.

### Example 2: four designations on one drawing

An assembly drawing of a gearbox has four designations: 16MnCr5 (gear), 42CrMo4 (shaft), X5CrNi18-10 (cover for the food industry), HS6-5-2 (drill bit in the workshop). For each, work out the composition and the group.

**Podatki:** designations 16MnCr5, 42CrMo4, X5CrNi18-10, HS6-5-2; factor $4$ for Mn and Cr
**Iščemo:** the carbon content, the main alloying elements and the type of steel

:::formula
Low-alloy: $\%\mathrm{C} = \frac{\text{first number}}{100}$, content of an element $= \frac{\text{number}}{\text{factor}}$. High-alloy (X): the contents are written directly.
:::

**Rešitev:**

1. 16MnCr5: $\frac{16}{100} = 0.16\,\%$ C; manganese $\frac{5}{4} = 1.25\,\%$; less chromium. Little carbon: a case-hardening steel for gears.
2. 42CrMo4: $0.42\,\%$ C, $1\,\%$ Cr, some Mo. A quenched and tempered steel for shafts.
3. X5CrNi18-10: the letter X, so $0.05\,\%$ C, $18\,\%$ Cr, $10\,\%$ Ni. An austenitic stainless steel (1.4301), suitable for contact with food.
4. HS6-5-2: a high-speed steel with $6\,\%$ W, $5\,\%$ Mo, $2\,\%$ V (chromium, about $4\,\%$, is not written in the designation).
5. Answer: a case-hardening, a quenched and tempered, an austenitic stainless and a high-speed steel; the cover and the drill bit have a much higher content of alloying elements than the gear and the shaft, because there is a greater demand for corrosion resistance or for hot hardness.

### Example 3 (harder, exam level): weldability of two steels

From the certificates of two deliveries we have the compositions (mass fractions in $\%$). S355J2: C $0.18$; Mn $1.40$; Cr $0.05$; Mo $0.02$; V $0.01$; Ni $0.05$; Cu $0.10$. 42CrMo4: C $0.42$; Mn $0.75$; Cr $1.05$; Mo $0.22$; no V, Ni or Cu. Assess the weldability of both and suggest a procedure.

**Podatki:** compositions from the certificates (above); limits: $\mathrm{CE} \le 0.45$ readily weldable, $0.45$ to $0.6$ preheating, above $0.6$ demanding
**Iščemo:** $\mathrm{CE}$ of both steels and a recommendation

:::formula
$\mathrm{CE} = C + \dfrac{\mathrm{Mn}}{6} + \dfrac{\mathrm{Cr} + \mathrm{Mo} + \mathrm{V}}{5} + \dfrac{\mathrm{Ni} + \mathrm{Cu}}{15}$
:::

**Rešitev:**

1. S355J2, the individual terms: $\frac{1.40}{6} \approx 0.233$; $\frac{0.05 + 0.02 + 0.01}{5} = 0.016$; $\frac{0.05 + 0.10}{15} = 0.01$.
2. Sum: $\mathrm{CE} \approx 0.18 + 0.233 + 0.016 + 0.01 = 0.439$.
3. 42CrMo4: $\frac{0.75}{6} = 0.125$ and $\frac{1.05 + 0.22}{5} = 0.254$.
4. Sum: $\mathrm{CE} = 0.42 + 0.125 + 0.254 = 0.799$.
5. S355J2 is below $0.45$: readily weldable, with slight preheating if necessary for thick plates or in the cold.
6. 42CrMo4 is above $0.6$: carbon and chromium cause the heat-affected zone to harden to martensite on rapid cooling and to crack. Preheating (about $300\,°\mathrm{C}$), slow cooling and tempering after welding are needed, or else a different design (a bolted joint, a shrink fit).
7. Answer: $\mathrm{CE} \approx 0.44$ for S355J2 (readily weldable) and $\mathrm{CE} \approx 0.80$ for 42CrMo4 (difficult to weld). This is why structures are welded from S steels, and quenched and tempered steels are welded only exceptionally.

### Example 4: your turn – is the cast iron hypoeutectic?

For cast irons we use a different carbon equivalent, $\mathrm{CE}_\mathrm{L} = C + \frac{\mathrm{Si} + \mathrm{P}}{3}$, which tells us how close to the eutectic the composition is. The eutectic value is $4.3\,\%$. A grey cast iron has C $3.4\,\%$, Si $2.1\,\%$, P $0.1\,\%$.

**Podatki:** C $3.4\,\%$; Si $2.1\,\%$; P $0.1\,\%$; eutectic at $4.3\,\%$
**Iščemo:** $\mathrm{CE}_\mathrm{L}$ and whether the cast iron is hypo- or hypereutectic

:::formula
$\mathrm{CE}_\mathrm{L} = C + \dfrac{\mathrm{Si} + \mathrm{P}}{3}$
:::

**Rešitev:**

1. Silicon and phosphorus shift the eutectic to lower carbon contents, so we “add” them to the carbon.
2. $\frac{2.1 + 0.1}{3} \approx 0.733$.
3. Now add up and compare with $4.3$ yourself.

:::premisli
What is $\mathrm{CE}_\mathrm{L}$, and what does it mean for solidification?
---
$\mathrm{CE}_\mathrm{L} \approx 3.4 + 0.733 = 4.13\,\%$, which is below $4.3\,\%$: the cast iron is slightly hypoeutectic. Austenite dendrites form first, then the eutectic with graphite solidifies. Near the eutectic, cast iron has good castability, so such a composition is chosen for thin-walled castings.
:::

## Pogoste napake

- **“The number in S235 is the carbon.”** In group 1 the number means the minimum yield strength in $\mathrm{MPa}$, not the composition. The first number is a hundred times the carbon content only in group 2 (C45, 42CrMo4).
- **The factor forgotten.** Anyone who reads “$4\,\%$ chromium” from 42CrMo4 has forgotten to divide by the factor $4$; the correct value is $1\,\%$. X designations have no factors.
- **“Stainless steel never rusts.”** The passive layer is damaged in chlorides (seawater, road salt) or in gaps and crevices. For the sea we choose a steel with molybdenum (X2CrNiMo17-12-2) or a duplex steel.
- **“Grey cast iron is strong because it is hard.”** Hardness is not tensile strength. Lamellar graphite acts as notches, so grey cast iron is brittle in tension; for impact loads we choose ductile cast iron.
- **Yield strength regardless of thickness.** For thicker products $R_\mathrm{e}$ is lower than the number in the designation (S235 above $16\,\mathrm{mm}$ only $225\,\mathrm{MPa}$). Overlooking the reduction leads to a cross-section that is too small (underdimensioning, Task 1).

## Povzetek

- Steel has less than about $2\,\%$ C (more precisely $2.06\,\%$), cast iron more; steel is worked, cast iron is cast.
- SIST EN 10027-1, group 1: S/E/P/B + the minimum $R_\mathrm{e}$ in $\mathrm{MPa}$; JR, J0, J2 = $27\,\mathrm{J}$ at $20$, $0$, $-20\,°\mathrm{C}$.
- Group 2: C45 (unalloyed), 42CrMo4 (low-alloy, factors $4$, $10$, $100$, $1000$), X5CrNi18-10 (high-alloy, actual contents), HS6-5-2 (high-speed). Numerical designation: 1.xxyy.
- Structural steels are weldable ($\mathrm{CE} \le 0.45$); quenched and tempered and case-hardening steels are for machine parts; tool steels are for cold work, hot work and high-speed cutting.
- Stainless: at least $10.5\,\%$ Cr; austenitic, ferritic, martensitic, duplex.
- Cast irons: grey (lamellar graphite, GJL, brittle, damps vibrations), ductile (spheroidal graphite, GJS, tough), white (cementite).

## Za izpit

You need to be able to explain:
- the boundary between steel and cast iron, and why cast iron is not forged;
- the designation rules of SIST EN 10027 for both groups, with the factors for low-alloy steels;
- the condition for a stainless steel and the four types by microstructure, with their properties;
- the difference between grey and ductile cast iron and the reason for it;
- the carbon equivalent and what it says about weldability.

### Task 1

A tie rod must carry $F = 120\,\mathrm{kN}$ with a safety factor of $1.5$ against yielding. Round bars of S235JR and S355J2 are available. The yield strength for thicknesses up to $16\,\mathrm{mm}$ is $235$ and $355\,\mathrm{MPa}$ respectively, and for $16$ to $40\,\mathrm{mm}$ it is $225$ and $345\,\mathrm{MPa}$ respectively. The density of steel is $7.85\,\mathrm{g/cm^3}$. (a) Find the smallest whole-number diameter in millimetres for each steel. (b) Compare the mass per metre.

**Rešitev:**

1. Required cross-section: $A = \frac{F \cdot \nu}{R_\mathrm{e}}$.
2. S235 with $235\,\mathrm{MPa}$: $A = \frac{120\,000 \cdot 1.5}{235} \approx 766\,\mathrm{mm^2}$ and $d = \sqrt{\frac{4A}{\pi}} \approx 31.2\,\mathrm{mm}$. This is above $16\,\mathrm{mm}$, so the value $235\,\mathrm{MPa}$ does not apply.
3. S235 with $225\,\mathrm{MPa}$: $A = \frac{120\,000 \cdot 1.5}{225} = 800\,\mathrm{mm^2}$ and $d \approx 31.9\,\mathrm{mm}$; we choose $32\,\mathrm{mm}$.
4. S355 with $355\,\mathrm{MPa}$: $A \approx 507\,\mathrm{mm^2}$, $d \approx 25.4\,\mathrm{mm}$, again above $16\,\mathrm{mm}$.
5. S355 with $345\,\mathrm{MPa}$: $A \approx 522\,\mathrm{mm^2}$, $d \approx 25.8\,\mathrm{mm}$; we choose $26\,\mathrm{mm}$.
6. Check: at $32\,\mathrm{mm}$ the stress is $\frac{120\,000}{804.2} \approx 149\,\mathrm{MPa} \le 150\,\mathrm{MPa}$; at $26\,\mathrm{mm}$ it is $\frac{120\,000}{530.9} \approx 226\,\mathrm{MPa} \le 230\,\mathrm{MPa}$. Both hold.
7. Mass per metre: $m' = \rho \cdot \frac{\pi d^2}{4} \cdot 1\,\mathrm{m}$. For $32\,\mathrm{mm}$: $7.85 \cdot 8.04 \cdot 100\,\mathrm{g} \approx 6.31\,\mathrm{kg}$; for $26\,\mathrm{mm}$: $\approx 4.17\,\mathrm{kg}$.
8. Answer: S235JR needs $32\,\mathrm{mm}$, S355J2 $26\,\mathrm{mm}$; the S355 rod is about a third lighter ($\left(\frac{26}{32}\right)^2 \approx 0.66$).

### Task 2

Justify why X5CrNi18-10 is stainless, non-magnetic and cannot be hardened by quenching, whereas X20Cr13 is stainless, magnetic and hardenable.

**Rešitev:**

1. Both steels have more than $10.5\,\%$ chromium ($18$ and $13\,\%$ respectively), so a passive layer of chromium oxide forms on the surface: both are stainless.
2. X5CrNi18-10 has $10\,\%$ nickel. Nickel stabilises austenite (face-centred cubic lattice) down to room temperature. Austenite is paramagnetic, so the steel is not magnetic.
3. Because it stays austenitic at all temperatures, there is no transformation to martensite on cooling; moreover, it has only $0.05\,\%$ C. Quenching does not harden it; we can strengthen it only by cold working.
4. X20Cr13 has no nickel; at high temperature it is austenitic, at room temperature it consists of ferrite and carbides. On rapid cooling the austenite transforms to martensite; $0.20\,\%$ C gives sufficient hardness.
5. Ferrite and martensite are ferromagnetic, so X20Cr13 is magnetic.
6. Conclusion: chromium determines the corrosion resistance, while the microstructure is determined by the ratio between the elements that stabilise austenite (Ni, C, N, Mn) and those that stabilise ferrite (Cr, Mo, Si). This is shown by the Schaeffler diagram (More precisely).

## Drugače: Z analogijo

A steel designation is like a number plate that has two systems. In group 1 the plate tells you *what the vehicle can do* (the minimum strength), but not what it is made of. In group 2 the plate tells you the *composition*, like a recipe: “$0.42$ parts of carbon, a little chromium, a pinch of molybdenum”. The factors are like the units in a recipe: for small quantities we count in pinches so that we do not have to write decimals, for large ones (X) simply in per cent.

Grey and ductile cast iron are like glass with cracks and glass with bubbles. Under load a crack (a flake) grows longer, while a bubble (a nodule) spreads the stress around itself.

## Drugače: Uporaba v stroki

**Purchasing and certificates.** Every delivery of steel comes with an inspection certificate, which gives the designation, the heat number, the composition and the measured mechanical properties. On receipt an engineer checks whether the values comply with the standard and calculates $\mathrm{CE}$ for the welding procedure.

**Materials databases.** The key to steel databases, material selection programs and data in simulations (the finite element method) is the numerical designation (1.4301), because it is unique and easier to search for than the symbolic one.

**Identification in the workshop.** When the designation is not known, a spark or X-ray fluorescence spectrometer measures the composition in a few seconds. A quick test with a magnet distinguishes austenitic stainless steel from ferritic or ordinary steel, but it does not distinguish 1.4301 from 1.4404 with molybdenum.

## Drugače: Bolj natančno

**The Schaeffler diagram.** The effect of alloying elements on the microstructure of stainless steels and welds is combined into two equivalents: the chromium equivalent $\mathrm{Cr} + \mathrm{Mo} + 1.5\,\mathrm{Si} + 0.5\,\mathrm{Nb}$ and the nickel equivalent $\mathrm{Ni} + 30\,\mathrm{C} + 0.5\,\mathrm{Mn}$. A point in the diagram tells us whether the weld will be austenitic, ferritic, martensitic or mixed. For X5CrNi18-10 the chromium equivalent is about $18$ to $19$ and the nickel equivalent about $12$, which is in the region of austenite with a little ferrite; this delta ferrite protects the weld from hot cracking.

**Why the yield strength falls with thickness.** Thicker plate cools more slowly after rolling, so its crystal grains are larger. According to the Hall-Petch relation the yield strength increases as the grain size decreases ($R_\mathrm{e}$ is linear in $d_\mathrm{z}^{-1/2}$). Larger grains give a lower $R_\mathrm{e}$, so the standard prescribes lower values for thicker products.

## Preveri se

? A drawing says EN-GJS-400-15. What does the number $15$ mean?
- the minimum Brinell hardness
~ Hardness is not part of this designation; the number after the strength is the elongation.
+ the minimum elongation at fracture in per cent
- the graphite content in per cent
~ There is a few per cent of graphite, but the designation does not give it.
- the silicon content in tenths of a per cent
~ The designation of a cast iron by mechanical properties does not give the composition.
> GJS is cast iron with spheroidal graphite, $400\,\mathrm{MPa}$ is the minimum tensile strength, $15\,\%$ the minimum elongation.

? Order the steels by carbon content from the lowest to the highest: X5CrNi18-10, C45, 16MnCr5, X153CrMoV12.
- C45, 16MnCr5, X5CrNi18-10, X153CrMoV12
~ C45 has $0.45\,\%$ C, which is more than the $0.16\,\%$ in 16MnCr5.
+ X5CrNi18-10, 16MnCr5, C45, X153CrMoV12
- 16MnCr5, X5CrNi18-10, C45, X153CrMoV12
~ X5 means $0.05\,\%$ C, which is less than $0.16\,\%$.
- X153CrMoV12, C45, 16MnCr5, X5CrNi18-10
~ This is the reverse order; X153 means $1.53\,\%$ C, the most.
> The contents are $0.05$; $0.16$; $0.45$ and $1.53\,\%$ carbon.

? What happens if we remove almost all the nickel from the austenitic stainless steel X5CrNi18-10, while the chromium stays at $18\,\%$?
- The steel is no longer stainless.
~ Corrosion resistance comes from chromium, of which there is still $18\,\%$.
+ The steel becomes ferritic and magnetic, but stays stainless.
- The steel becomes martensitic and we can harden it.
~ Martensite would need more carbon; at $0.05\,\%$ C it stays ferrite.
- Nothing changes, nickel is only there for a nice appearance.
~ Nickel preserves the austenite; without it the lattice changes.
> In this way we get a ferritic stainless steel, similar to X6Cr17.

? What percentage of manganese does the steel 20MnCr5 have?
- $5\,\%$
~ The number after the symbols is multiplied by a factor; divide it by $4$.
- $20\,\%$
~ $20$ is a hundred times the carbon content in per cent, so $0.20\,\%$ C.
+ $1.25\,\%$
- $0.5\,\%$
~ Here you divided by $10$, but the factor for Mn is $4$.
> $\frac{5}{4} = 1.25\,\%$ Mn.

? A steel has C $0.20\,\%$, Mn $1.2\,\%$, and negligible amounts of Cr, Mo, V, Ni and Cu. What is $\mathrm{CE}$, and is it readily weldable?
- $1.40$, poorly weldable
~ You divide the manganese by $6$, you do not add all of it.
+ $0.40$, readily weldable
- $0.20$, readily weldable
~ You forgot the manganese; it contributes $\frac{1.2}{6} = 0.2$.
- $0.60$, preheating needed
~ You divided the manganese by $3$ (like silicon in cast irons): $\frac{1.2}{3} = 0.4$. For steel it is $\frac{1.2}{6} = 0.2$, so $\mathrm{CE} = 0.40$.
> $\mathrm{CE} = 0.20 + \frac{1.2}{6} = 0.40 \le 0.45$.

:::simboli
\mathrm{CE} | carbon equivalent | | – | mass fractions in per cent
\mathrm{CE}_\mathrm{L} | carbon equivalent of cast iron | \mathrm{CE}_\mathrm{L} = C + \frac{\mathrm{Si} + \mathrm{P}}{3} | – | compared with the eutectic at 4.3
C | mass fraction of carbon (in per cent) | | –
\mathrm{Mn}, \mathrm{Cr}, \mathrm{Mo}, \mathrm{V}, \mathrm{Ni}, \mathrm{Cu}, \mathrm{Si}, \mathrm{P} | mass fractions of the alloying elements (in per cent) | | –
R_\mathrm{e} | yield strength | | MPa
R_\mathrm{m} | tensile strength | | MPa
F | permissible force | F = \frac{R_\mathrm{e} \cdot A}{\nu} | N
A | cross-section of the bar | | mm^2
\nu | safety factor | | –
d | diameter of the bar | d = \sqrt{\frac{4A}{\pi}} | mm
m' | mass per metre | | kg/m
:::
