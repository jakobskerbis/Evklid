---
izvirnik: f24f5e9b474e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During the Second World War the first jet engines were being built in Great Britain. The gas turbine worked, but the turbine blades, sitting in hot gas under a large centrifugal force, slowly stretched and cracked. Steels and light metals could not withstand these temperatures. Metallurgists therefore developed a nickel alloy with chromium and a little titanium and aluminium, called Nimonic 80. Its strength came from fine precipitates that remain stable even at about $750\,^\circ\mathrm{C}$. An aluminium alloy in the T6 temper overages above about $200\,^\circ\mathrm{C}$, and at $750\,^\circ\mathrm{C}$ it would even melt.

Copper and nickel are used for conductors, heat exchangers, valves, propellers, coins, springs and engine blades. The lesson goes from one concrete example (why copper and nickel mix in any ratio) to general rules for brasses, bronzes and superalloys.

## Razlaga

### A concrete example: the Cu-Ni alloy

Copper and nickel have the same crystal lattice (face-centred cubic, FCC), almost the same atomic radius (Cu $128\,\mathrm{pm}$, Ni $125\,\mathrm{pm}$), and similar electronegativity and valency. A nickel atom can therefore replace a copper atom at any lattice site. The result is an **unlimited solid solution**: in the solid state, every composition from pure copper to pure nickel is a single phase $\alpha$.

The phase diagram of such a pair is an **isomorphous** diagram: the melt at the top, $\alpha$ at the bottom, and in between a lens where the melt and $\alpha$ exist together.

:::risba graf
opis: The isomorphous copper–nickel phase diagram. The horizontal axis shows the mass fraction of nickel from 0 to 100 per cent, the vertical axis the temperature from 1000 to 1500 degrees Celsius. The left point is the melting point of copper at 1085 degrees, the right point the melting point of nickel at 1455 degrees. The points are joined by two curves that enclose a lens: the upper one is the liquidus, the lower one the solidus. Above the lens is the melt L, in the narrow lens the melt and phase α exist together (region L + α), and below the lens is phase α.
x: 0 .. 100 | 20 | % Ni
y: 1000 .. 1500 | 100 | T [°C]
f: 1085 + 5,945*x - 0,02245*x^2 | modra | 0 .. 100
f: 1085 + 4,017*x - 0,00317*x^2 | oranžna | 0 .. 100
točka: 0; 1085 | 1085 | pod desno
točka: 100; 1455 | 1455 | nad levo
napis: 25; 1380 | L | sredina | debelo
črta: 60; 1338 -> 70; 1262 | siva
napis: 72; 1240 | L + α | sredina
napis: 55; 1130 | α | sredina | debelo
napis: 38; 1330 | liquidus | levo | modra
napis: 82; 1352 | solidus | desno | oranžna
podnapis: The Cu-Ni phase diagram: pure copper on the left, pure nickel on the right
:::

The upper curve is the **liquidus**, the lower one the **solidus**. The left point is the melting point of copper ($1085\,^\circ\mathrm{C}$), the right one the melting point of nickel ($1455\,^\circ\mathrm{C}$). The alloy does not solidify at a single temperature, but over an interval between the liquidus and the solidus.

In the two-phase region we draw a horizontal **tie line** at a given temperature. Where it crosses the liquidus we read off the composition of the melt $C_\mathrm{L}$, and where it crosses the solidus the composition of the solid phase $C_\alpha$. The fractions of the phases are given by the **lever rule**:

$$W_\mathrm{L} = \frac{C_\alpha - C_0}{C_\alpha - C_\mathrm{L}}$$

$$W_\alpha = \frac{C_0 - C_\mathrm{L}}{C_\alpha - C_\mathrm{L}}$$

Here $C_0$ is the composition of the alloy. The rule takes its name from the lever: there is more of the phase whose composition is closer to that of the alloy.

### From the example to the rule: the Hume-Rothery rules

What we saw for Cu-Ni holds in general. The **Hume-Rothery rules** tell us when two metals are completely soluble in each other in the solid state:

1. the difference in atomic radii is less than about $15\,\%$;
2. the same crystal lattice;
3. similar electronegativity;
4. the same or similar valency.

If any condition is not met, the solubility is limited and new phases form at higher contents. This is what happens in brasses and bronzes.

:::premisli
Zinc has a radius of $134\,\mathrm{pm}$, but a hexagonal lattice and valency $2$. What do you expect for the solubility of zinc in copper: unlimited, limited or almost none?
---
Limited. The radius differs by only about $5\,\%$, so zinc dissolves well in copper (up to about $39\,\%$). The lattice and the valency, however, are different, so the solubility is not unlimited: at higher contents a new phase $\beta$ forms.
:::

### Copper

Pure copper has a density of $8.96\,\mathrm{g/cm^3}$, an elastic modulus of about $120\,\mathrm{GPa}$, and melts at $1085\,^\circ\mathrm{C}$. It is an excellent electrical and thermal conductor. To compare conductivities we use the **International Annealed Copper Standard** (IACS): $100\,\%$ IACS is $58.0\,\mathrm{MS/m}$.

Every foreign atom in the lattice scatters electrons and reduces the conductivity; even small amounts of phosphorus or iron lower it considerably. The best material for conductors is therefore pure copper, strengthened only by cold working. Copper alloys are stronger but conduct less well: this is the main trade-off when choosing.

### Brasses (Cu-Zn)

**Definition.** **Brass** is an alloy of copper with zinc as the main alloying element.

- **$\alpha$ brass** (up to about $37\,\%$ Zn): a solid solution with the lattice of copper, very easy to cold work. CuZn30 is used for deep drawing (cartridge cases, tubes). Up to about $30\,\%$ Zn, zinc increases strength and elongation *at the same time*, which is rare in alloys.
- **$\alpha + \beta$ brass** ($37$ to $45\,\%$ Zn): contains the $\beta$ phase with a body-centred cubic (BCC) lattice. At room temperature $\beta$ is ordered ($\beta'$), harder and more brittle. Above about $450\,^\circ\mathrm{C}$ it becomes disordered and ductile, so these brasses are **hot** worked (forging, extrusion). An example is CuZn40.
- **Free-cutting brass** CuZn39Pb3: lead does not dissolve in copper and remains as tiny globules. The chips break into short pieces and turning is fast. For drinking water there are new brasses with silicon or bismuth.

Two weaknesses of brass:

- **Dezincification**: in soft water or chlorides the zinc dissolves selectively, leaving porous, weak copper. It is inhibited by a little arsenic in $\alpha$ brass.
- **Stress corrosion cracking**: cold-worked brass with residual stresses cracks in an environment containing ammonia. The remedy is stress-relief annealing at about $250$ to $300\,^\circ\mathrm{C}$.

### Bronzes

**Definition.** **Bronze** is an alloy of copper whose main alloying element is not zinc or nickel. Without an adjective it usually means tin bronze.

- **Tin bronze** (Cu-Sn): wrought up to about $8\,\%$ Sn (phosphor bronze CuSn8; the phosphorus removes oxygen during casting), for springs and sliding parts. Cast bronzes with $10$ to $12\,\%$ Sn contain a hard $\delta$ phase in a soft matrix: ideal for bearings, because the hard particles carry the load while the soft matrix adapts to the shaft. Bell metal has about $20$ to $22\,\%$ Sn and is hard and brittle, but it rings beautifully.
- **Aluminium bronze** (about $10\,\%$ Al, with Ni and Fe): high strength and resistance to seawater and cavitation, for ship propellers and pumps. A layer of $\mathrm{Al_2O_3}$ forms on the surface.
- **Beryllium copper** (about $2\,\%$ Be): precipitation-hardenable like aluminium alloys. After solution annealing (about $790\,^\circ\mathrm{C}$), quenching and ageing (about $320\,^\circ\mathrm{C}$) it reaches a tensile strength of up to about $1300\,\mathrm{MPa}$. Uses: springs and contacts, non-sparking tools. Beryllium dust is toxic, so machining requires protection.

### Copper-nickel alloys

Because Cu and Ni mix in any ratio, the family is continuous:

- **CuNi10Fe1Mn** and **CuNi30Mn1Fe**: condenser tubes and ship pipework for seawater, resistant to biofouling;
- **constantan** (CuNi44): its electrical resistivity hardly changes with temperature, for measuring resistors and thermocouples;
- **Monel** (about $65\,\%$ Ni, the rest mostly Cu): chemical industry, marine engineering;
- coins: CuNi25 gives the white metal.

### Nickel and superalloys

Nickel has a face-centred cubic lattice all the way up to its melting point of $1455\,^\circ\mathrm{C}$, without a phase transformation. There are therefore no sudden changes in volume, there are many slip systems, and the metal is tough even when hot. The density is $8.90\,\mathrm{g/cm^3}$, the modulus about $200\,\mathrm{GPa}$.

**Definition.** A **superalloy** is an alloy based on nickel, cobalt or iron that keeps its strength and its resistance to creep and oxidation above about $0.6$ of the melting point in kelvins. **Creep** is slow permanent deformation under constant stress at high temperature.

Structure:

- the **$\gamma$** matrix: a solid solution of nickel with chromium, cobalt, molybdenum, tungsten and rhenium. Chromium forms a protective layer of $\mathrm{Cr_2O_3}$, and the heavy atoms slow down diffusion;
- the **$\gamma'$** precipitates: the ordered phase $\mathrm{Ni_3(Al,Ti)}$, cubes about $0.3$ to $0.5\,\mu\mathrm{m}$ in size, coherent with the matrix, in blades up to about $60$ to $70\,\%$ by volume;
- at the grain boundaries, carbides and a little boron and zirconium, which hinder grain boundary sliding.

The $\gamma'$ phase is special: its yield strength *increases* with rising temperature up to about $800\,^\circ\mathrm{C}$. A dislocation that enters the ordered lattice leaves wrongly arranged atoms behind it (an antiphase boundary), so the dislocations move in pairs.

**The development of blades** follows the idea that creep at high temperature takes place along the grain boundaries:

1. casting with equiaxed grains (boundaries in all directions);
2. **directional solidification**: columnar grains along the blade, no transverse boundaries;
3. **single crystal**: the blade is one single crystal, with no boundaries at all. The grain boundary elements (boron, zirconium), which lower the melting point, are no longer needed, so the alloy may be solution annealed at a higher temperature.

Inconel 718 is another important grade: it is hardened by the $\gamma''$ phase ($\mathrm{Ni_3Nb}$), it welds well, and it is the standard for turbine discs up to about $650\,^\circ\mathrm{C}$.

:::premisli
Why do we need a single-crystal blade at all, given that it is more expensive, if a fine-grained alloy actually has a higher yield strength at room temperature?
---
At room temperature grain boundaries block dislocations and strengthen the material. At high temperature, however, diffusion and grain sliding take place along the boundaries, which speeds up creep and the formation of pores at the boundaries. In a blade it is creep that matters, not the yield strength at room temperature.
:::

**Predicting the creep rupture time.** The Larson-Miller parameter combines the temperature $T$ in kelvins and the time to rupture $t_\mathrm{r}$ in hours:

$$P = T\,(C + \log_{10} t_\mathrm{r})$$

The constant $C$ is about $20$ for most metals. For a given alloy $P$ depends only on the stress, so from a short test at a higher temperature we can estimate a long lifetime at a lower one.

## Rešeni primeri

### Example 1 (easier): a conductor of copper or brass

A conductor of length $10\,\mathrm{m}$ with a cross-section of $2.5\,\mathrm{mm^2}$ is made of annealed copper ($58.0\,\mathrm{MS/m}$) or of CuZn37 brass ($15.5\,\mathrm{MS/m}$). Calculate the resistance of both and the conductivity of the brass as a percentage of IACS.

**Podatki:** $L = 10\,\mathrm{m}$, $A = 2.5\,\mathrm{mm^2} = 2.5 \cdot 10^{-6}\,\mathrm{m^2}$, $\sigma_\mathrm{Cu} = 58.0\,\mathrm{MS/m}$, $\sigma_\mathrm{M} = 15.5\,\mathrm{MS/m}$
**Iščemo:** the resistances $R$ and the conductivity of brass in $\%$ IACS

:::formula
$R = \dfrac{L}{\sigma A}$, conductivity in $\%$ IACS $= \dfrac{\sigma}{58.0\,\mathrm{MS/m}} \cdot 100\,\%$
:::

**Rešitev:**

1. Copper: $R = \dfrac{10}{58 \cdot 10^{6} \cdot 2.5 \cdot 10^{-6}} \approx 0.0690\,\Omega$.
2. Brass: $R = \dfrac{10}{15.5 \cdot 10^{6} \cdot 2.5 \cdot 10^{-6}} \approx 0.258\,\Omega$.
3. Conductivity of brass: $\dfrac{15.5}{58.0} \cdot 100 \approx 26.7\,\%$ IACS.
4. Why such a large difference: the zinc atoms in the lattice scatter electrons. The strength increases, the conductivity falls to a quarter.
5. Answer: the copper conductor has about $0.069\,\Omega$, the brass one about $0.26\,\Omega$; brass has a conductivity of about $27\,\%$ IACS.

### Example 2: solidification of a Cu-Ni alloy

A melt with $35\,\%$ Ni (mass fraction) is cooled. At $1250\,^\circ\mathrm{C}$ the tie line crosses the liquidus at $31.5\,\%$ Ni and the solidus at $42.5\,\%$ Ni. What are the fractions of the phases and the masses of the phases in $5\,\mathrm{kg}$ of alloy? Check with a nickel balance.

**Podatki:** $C_0 = 35\,\%$, $C_\mathrm{L} = 31.5\,\%$, $C_\alpha = 42.5\,\%$, $m = 5\,\mathrm{kg}$, $T = 1250\,^\circ\mathrm{C}$
**Iščemo:** $W_\mathrm{L}$, $W_\alpha$, the masses of the phases

:::formula
$W_\mathrm{L} = \dfrac{C_\alpha - C_0}{C_\alpha - C_\mathrm{L}}$, $W_\alpha = \dfrac{C_0 - C_\mathrm{L}}{C_\alpha - C_\mathrm{L}}$
:::

**Rešitev:**

1. Denominator: $42.5 - 31.5 = 11$.
2. Melt: $W_\mathrm{L} = \dfrac{42.5 - 35}{11} \approx 0.682$.
3. Solid phase: $W_\alpha = \dfrac{35 - 31.5}{11} \approx 0.318$; the sum is $1$.
4. Masses: $5 \cdot 0.682 \approx 3.41\,\mathrm{kg}$ of melt and $5 \cdot 0.318 \approx 1.59\,\mathrm{kg}$ of the $\alpha$ phase.
5. Nickel balance: $3.409 \cdot 0.315 + 1.591 \cdot 0.425 \approx 1.074 + 0.676 = 1.75\,\mathrm{kg}$, which is $35\,\%$ of $5\,\mathrm{kg}$. The rule checks out.
6. Answer: at $1250\,^\circ\mathrm{C}$ there is about $68\,\%$ melt ($3.4\,\mathrm{kg}$) and $32\,\%$ solid phase ($1.6\,\mathrm{kg}$).

### Example 3 (harder): a turbine blade

A turbine blade made of a single-crystal nickel superalloy ($\rho = 8700\,\mathrm{kg/m^3}$) has a constant cross-section and extends from radius $0.30\,\mathrm{m}$ to $0.40\,\mathrm{m}$. The rotor turns at $8000$ revolutions per minute. From creep tests, the Larson-Miller parameter ($C = 20$, $T$ in K, $t$ in h) is $27\,000$ at $200\,\mathrm{MPa}$ and $25\,500$ at $300\,\mathrm{MPa}$; linear interpolation holds in between. (a) What is the stress at the root of the blade? (b) What is the highest metal temperature for a time to rupture of $10\,000\,\mathrm{h}$? (c) What is the time to rupture if the metal is $50\,\mathrm{K}$ hotter?

**Podatki:** $\rho = 8700\,\mathrm{kg/m^3}$, $r_\mathrm{n} = 0.30\,\mathrm{m}$, $r_\mathrm{z} = 0.40\,\mathrm{m}$, $n = 8000\,\mathrm{min^{-1}}$, $P(200\,\mathrm{MPa}) = 27\,000$, $P(300\,\mathrm{MPa}) = 25\,500$, $C = 20$, $t_\mathrm{r} = 10\,000\,\mathrm{h}$, $\Delta T = 50\,\mathrm{K}$
**Iščemo:** $\sigma$, $T$, the new $t_\mathrm{r}$

:::formula
stress at the root of a blade with a constant cross-section: $\sigma = \dfrac{\rho\,\omega^2 (r_\mathrm{z}^2 - r_\mathrm{n}^2)}{2}$, $\omega = \dfrac{2\pi n}{60}$; $P = T\,(C + \log_{10} t_\mathrm{r})$
:::

**Rešitev:**

1. Angular velocity: $\omega = \dfrac{2\pi \cdot 8000}{60} \approx 837.8\,\mathrm{s^{-1}}$, $\omega^2 \approx 7.018 \cdot 10^{5}\,\mathrm{s^{-2}}$.
2. Difference of squares: $0.40^2 - 0.30^2 = 0.07\,\mathrm{m^2}$.
3. (a) $\sigma = \dfrac{8700 \cdot 7.018 \cdot 10^{5} \cdot 0.07}{2} \approx 2.137 \cdot 10^{8}\,\mathrm{Pa} \approx 214\,\mathrm{MPa}$. The stress does not depend on the cross-section: a larger cross-section carries a larger mass.
4. Interpolation: $P$ falls by $1500$ per $100\,\mathrm{MPa}$, so $P \approx 27\,000 - 15 \cdot 13.7 \approx 26\,794$.
5. (b) $T = \dfrac{P}{C + \log_{10} t_\mathrm{r}} = \dfrac{26\,794}{20 + 4} \approx 1116\,\mathrm{K}$, that is about $843\,^\circ\mathrm{C}$.
6. (c) At $T = 1166.4\,\mathrm{K}$: $\log_{10} t_\mathrm{r} = \dfrac{26\,794}{1166.4} - 20 \approx 2.972$, so $t_\mathrm{r} \approx 10^{2.972} \approx 940\,\mathrm{h}$.
7. Answer: the stress at the root is about $214\,\mathrm{MPa}$ and the metal may be at most about $843\,^\circ\mathrm{C}$ hot; at a temperature $50\,\mathrm{K}$ higher, the time to rupture shortens from $10\,000$ to about $940\,\mathrm{h}$, more than ten times. This is why blade cooling and thermal barrier coatings are so important.

### Example 4: your turn – a measuring resistor

A measuring resistor (shunt) has a resistance of $0.0100\,\Omega$ at $20\,^\circ\mathrm{C}$, and a current of $20\,\mathrm{A}$ flows through it. During operation it heats up to $70\,^\circ\mathrm{C}$. The temperature coefficient of resistance of copper is $0.0039\,\mathrm{K^{-1}}$, that of constantan about $2 \cdot 10^{-5}\,\mathrm{K^{-1}}$. By what percentage does the resistance change, and what voltage does a voltmeter across the shunt show for each material?

**Podatki:** $R_0 = 0.0100\,\Omega$, $I = 20\,\mathrm{A}$, $\Delta T = 50\,\mathrm{K}$, $\alpha_\mathrm{Cu} = 0.0039\,\mathrm{K^{-1}}$, $\alpha_\mathrm{K} = 2 \cdot 10^{-5}\,\mathrm{K^{-1}}$
**Iščemo:** the relative changes in resistance, the voltages $U$

:::formula
$R = R_0\,(1 + \alpha\,\Delta T)$, $U = I R$
:::

**Rešitev:**

1. At $20\,^\circ\mathrm{C}$: $U = 20 \cdot 0.01 = 0.2\,\mathrm{V}$ for both materials.
2. Copper: $\alpha\,\Delta T = 0.0039 \cdot 50 = 0.195$.
3. Now calculate the resistance of the copper and the constantan shunt at $70\,^\circ\mathrm{C}$, the voltages, and the error in the current measurement if the meter assumes $0.0100\,\Omega$.

:::premisli
What are the results, and which material do you choose?
---
Copper: $R = 0.01195\,\Omega$ ($19.5\,\%$ more), $U = 0.239\,\mathrm{V}$, the meter shows $23.9\,\mathrm{A}$ instead of $20\,\mathrm{A}$. Constantan: $\alpha\,\Delta T = 0.001$, $R = 0.01001\,\Omega$ ($0.1\,\%$ more), $U = 0.2002\,\mathrm{V}$, error $0.1\,\%$. You choose constantan: because it is a disordered solid solution, the Cu-Ni alloy has a high resistivity that depends little on temperature.
:::

## Pogoste napake

- **“Bronze is an alloy of copper and zinc.”** That is brass. Bronze is an alloy of copper with tin, aluminium, beryllium or silicon.
- **“More zinc always means better brass.”** Up to about $30\,\%$ Zn, strength and elongation both increase. Above about $37\,\%$ the $\beta$ phase forms; the brass is harder, but it is difficult to cold work and more prone to dezincification.
- **“An alloy has a single melting point like a pure metal.”** A Cu-Ni alloy solidifies over an interval between the liquidus and the solidus; the compositions of the melt and of the solid phase change during solidification.
- **The lever rule the wrong way round.** For the fraction of melt, the numerator is the distance from $C_0$ to the *solidus* (the opposite side), not to the liquidus.
- **“We strengthen a superalloy with fine grains, like steel.”** At high temperature grain boundaries speed up creep. The best blades are therefore single crystals, and the strength comes from the $\gamma'$ precipitates.

## Povzetek

- Cu and Ni: isomorphous system, unlimited solid solution (Hume-Rothery rules), solidification over an interval, lever rule $W_\mathrm{L} = \frac{C_\alpha - C_0}{C_\alpha - C_\mathrm{L}}$.
- The density of copper is $8.96\,\mathrm{g/cm^3}$. The standard $100\,\%$ IACS is $58.0\,\mathrm{MS/m}$. Alloying increases the strength and reduces the conductivity.
- Brass (Cu-Zn): $\alpha$ up to about $37\,\%$ Zn for cold working, $\alpha + \beta$ for hot working; lead for machinability; dezincification, stress corrosion cracking.
- Bronzes: tin (springs, bearings, bells), aluminium (propellers, seawater), beryllium (precipitation hardening, up to about $1300\,\mathrm{MPa}$).
- Cu-Ni alloys: seawater pipes, constantan, Monel, coins.
- Nickel superalloys: $\gamma$ matrix, $\gamma'$ precipitates $\mathrm{Ni_3(Al,Ti)}$, Cr against oxidation; single-crystal blades; Larson-Miller $P = T(C + \log_{10} t_\mathrm{r})$.

## Za izpit

You need to be able to explain:

- the Hume-Rothery rules, and why Cu and Ni are completely soluble in each other but Cu and Zn are not;
- the derivation of the lever rule from the mass balance;
- the difference between $\alpha$ and $\alpha + \beta$ brass, and the role of lead, arsenic and stress-relief annealing;
- the types of bronze with their uses, and the hardening process for beryllium copper;
- the structure of a nickel superalloy ($\gamma$, $\gamma'$, the elements and their roles), and why the blades are single crystals;
- the Larson-Miller parameter and how to use it.

### Task 1

A superalloy blade is loaded with $250\,\mathrm{MPa}$. For the alloy, $P = 27\,000 - 15\,(\sigma/\mathrm{MPa} - 200)$ holds ($C = 20$, $T$ in K, $t$ in h). Without a protective coating the metal surface is at $1000\,^\circ\mathrm{C}$. A ceramic thermal barrier coating of zirconium oxide with thickness $0.25\,\mathrm{mm}$ has a thermal conductivity of $1.0\,\mathrm{W/(m\,K)}$, and a heat flux of $0.5\,\mathrm{MW/m^2}$ flows through it. Assume that the metal temperature drops by the full temperature drop across the coating. (a) What is the time to rupture without the coating and with it? (b) What may the metal temperature be for $20\,000\,\mathrm{h}$?

**Rešitev:**

1. The parameter at $250\,\mathrm{MPa}$: $P = 27\,000 - 15 \cdot 50 = 26\,250$.
2. Temperature drop across the coating: $\Delta T = \dfrac{q\,d}{\lambda} = \dfrac{0.5 \cdot 10^{6} \cdot 0.25 \cdot 10^{-3}}{1.0} = 125\,\mathrm{K}$.
3. Without the coating $T = 1273.15\,\mathrm{K}$: $\log_{10} t_\mathrm{r} = \dfrac{26\,250}{1273.15} - 20 \approx 0.618$, $t_\mathrm{r} \approx 4.2\,\mathrm{h}$.
4. With the coating $T = 1148.15\,\mathrm{K}$: $\log_{10} t_\mathrm{r} = \dfrac{26\,250}{1148.15} - 20 \approx 2.863$, $t_\mathrm{r} \approx 730\,\mathrm{h}$.
5. Ratio: the coating extends the lifetime by a factor of about $176$.
6. (b) $T = \dfrac{26\,250}{20 + \log_{10} 20\,000} \approx \dfrac{26\,250}{24.301} \approx 1080\,\mathrm{K}$, about $807\,^\circ\mathrm{C}$.
7. Answer: without the coating the blade lasts only about $4\,\mathrm{h}$, with it about $730\,\mathrm{h}$; for $20\,000\,\mathrm{h}$ the metal must be cooler than about $807\,^\circ\mathrm{C}$. This is why blades, in addition to having a coating, are also cooled with air through internal channels.

### Task 2

State the Hume-Rothery rules and use them to justify why the Cu-Ni diagram is isomorphous while the Cu-Zn diagram has several phases. Derive the lever rule. Explain why $\gamma'$ precipitates strengthen nickel superalloys even at $800\,^\circ\mathrm{C}$.

**Rešitev:**

1. The rules: a difference in radii below about $15\,\%$, the same lattice, similar electronegativity, the same or similar valency. For Cu-Ni all of them are met (FCC, $128$ and $125\,\mathrm{pm}$, similar valencies), so the solution is unlimited. Zinc has a hexagonal lattice and valency $2$, so the solubility is limited; as the number of electrons per atom increases, the phases $\beta$, $\gamma$ and others become stable.
2. Derivation: mass of the alloy $m = m_\mathrm{L} + m_\alpha$, mass of nickel $m\,C_0 = m_\mathrm{L} C_\mathrm{L} + m_\alpha C_\alpha$.
3. Divide by $m$: $C_0 = W_\mathrm{L} C_\mathrm{L} + (1 - W_\mathrm{L}) C_\alpha$, so $W_\mathrm{L} (C_\alpha - C_\mathrm{L}) = C_\alpha - C_0$.
4. It follows that $W_\mathrm{L} = \dfrac{C_\alpha - C_0}{C_\alpha - C_\mathrm{L}}$ and $W_\alpha = 1 - W_\mathrm{L} = \dfrac{C_0 - C_\mathrm{L}}{C_\alpha - C_\mathrm{L}}$.
5. $\gamma'$: the ordered phase $\mathrm{Ni_3(Al,Ti)}$, coherent with $\gamma$, with a large volume fraction. A dislocation that enters it creates an antiphase boundary, so dislocations must travel in pairs, which requires a higher stress. At higher temperature the dislocations cross-slip into positions where they move less easily, so the yield strength rises up to about $800\,^\circ\mathrm{C}$.
6. Because $\gamma'$ is stable almost up to $1200\,^\circ\mathrm{C}$, the precipitates grow slowly and the alloy does not overage quickly.

## Drugače: Z analogijo

A metal lattice is like a car park with identical spaces. With copper and nickel all the cars are the same size and the same shape: a nickel car can park in any copper space, so the car park accepts any mixture (unlimited solubility). Zinc cars are of similar length but a different shape: a few of them fit among the copper ones, but if there are too many, a new car park with a different layout has to be drawn (the $\beta$ phase).

A superalloy is like a motorway with bricks: the $\gamma$ matrix is the lane, and the $\gamma'$ cubes are bricks standing close together. A dislocation is a lorry that has to get through. Each cube offers it a “wrong” path, so it can only get through in a convoy of two.

## Drugače: Uporaba v stroki

- **Electrical industry.** Conductors and windings of oxygen-free copper (Cu-OF, at least $99.95\,\%$ Cu); contact strips in switches and connectors made of CuSn or CuBe2, because they have to be a spring and a conductor at the same time.
- **Water supply.** Valves and fittings made of low-lead brasses that resist dezincification.
- **Shipbuilding.** Propellers of nickel aluminium bronze, condenser tubes of CuNi10Fe1Mn; watch out for galvanic contact with the steel hull.
- **Aircraft and power generation engines.** Single-crystal blades in the first turbine stage, Inconel 718 discs, a ceramic protective coating and cooling channels.

## Drugače: Bolj natančno

**Segregation.** The lever rule holds at equilibrium, when diffusion evens out the composition of the solid phase. In real casting, diffusion in the solid is too slow: the first cores of the grains are rich in nickel, the last layer is rich in copper. This is **coring** (microsegregation within the grains). We remove it by **homogenisation annealing** below the solidus.

**Phases in brass.** With increasing zinc content the phases $\alpha$ (FCC), $\beta$ (BCC), $\gamma$ (complex cubic, brittle) and others follow one another. They appear at a characteristic number of valence electrons per atom ($3/2$ for $\beta$, $21/13$ for $\gamma$). Such phases are called electron phases; similar ones also occur in Cu-Sn and Cu-Al.

## Preveri se

? Which alloy does not belong with the others?
- CuSn8
~ Tin bronze; this too is a copper-based alloy.
- CuZn37
~ Brass, a copper-based alloy.
- CuNi30Mn1Fe
~ A copper-nickel alloy; the base is still copper.
+ Inconel 718
> Inconel 718 is a nickel-based superalloy; the other three are copper-based alloys.

? A Cu-Ni alloy with $35\,\%$ Ni is in the two-phase region at a certain temperature; the melt has $32\,\%$ Ni, the solid phase $44\,\%$ Ni. What is the fraction of melt?
- $0.25$
~ You turned the lever round: the distance to the liquidus ($3$) gives the fraction of the solid phase, not of the melt.
+ $0.75$
- $0.5$
~ One half is right only if the composition of the alloy is in the middle of the tie line ($38\,\%$).
- $0.91$
~ You divided $32$ by $35$; the lever rule uses differences of compositions.
> $W_\mathrm{L} = \frac{44 - 35}{44 - 32} = 0.75$. The alloy is closer to the liquidus, so there is more melt.

? What is the consequence of alloying copper with $2\,\%$ beryllium and ageing it?
- a higher electrical conductivity than that of pure copper
~ Every alloying element reduces the conductivity; ageing restores it only partly.
+ a very high strength because of fine precipitates, so it is suitable for springs
- the alloy becomes magnetic
~ Beryllium is not ferromagnetic; magnetism has nothing to do with the precipitates.
- the alloy melts at a higher temperature than copper
~ Alloying copper usually lowers the melting point.
> Cu-Be is precipitation-hardenable: solution annealing, quenching and ageing give up to about $1300\,\mathrm{MPa}$.

? A student calculated the time to rupture: (1) $P = 26\,250$; (2) $T = 1000\,^\circ\mathrm{C}$; (3) $\log_{10} t_\mathrm{r} = 26\,250/1000 - 20 = 6.25$; (4) $t_\mathrm{r} \approx 1.8 \cdot 10^{6}\,\mathrm{h}$. Which step is wrong?
- step 1
~ The parameter is given correctly.
+ step 3, because the temperature is not in kelvins
- step 4
~ From $6.25$ it does follow that $10^{6.25}$ is about $1.8 \cdot 10^{6}$; the mistake is earlier.
- none
~ The result would mean $200$ years under load, which is impossible for a blade.
> The parameter takes $T = 1273.15\,\mathrm{K}$; then $\log_{10} t_\mathrm{r} \approx 0.62$ and $t_\mathrm{r} \approx 4\,\mathrm{h}$.

? After a few years, a brass valve in a house with soft, chloride-containing water is reddish, porous and leaking. What has happened, and what would help?
- stress corrosion cracking; a thicker wall helps
~ Cracking leaves cracks, not a reddish porous layer; its cause is ammonia, not chlorides.
+ dezincification; $\alpha$ brass with arsenic, or bronze, helps
- oxidation of copper; paint helps
~ Copper oxides are dark and thin; porous copper points to a loss of zinc.
- overageing; ageing again helps
~ Brass is not precipitation-hardenable, so ageing plays no role here.
> The zinc dissolves selectively and porous copper is left. $\alpha$ brasses with a little arsenic (DZR) or zinc-free alloys are resistant.

:::simboli
C_0 | composition of the alloy | | – | mass fraction of nickel in per cent
C_\mathrm{L} | composition of the melt | | – | read off the liquidus
C_\alpha | composition of the solid phase $\alpha$ | | – | read off the solidus
W_\mathrm{L} | mass fraction of the melt | W_\mathrm{L} = \frac{C_\alpha - C_0}{C_\alpha - C_\mathrm{L}} | –
W_\alpha | mass fraction of the $\alpha$ phase | W_\alpha = \frac{C_0 - C_\mathrm{L}}{C_\alpha - C_\mathrm{L}} | –
R | electrical resistance | R = \frac{L}{\sigma A} | \Omega
L | length of the conductor | | m
A | cross-section of the conductor | | m^2
\sigma | electrical conductivity or mechanical stress | | MS/m | stress in MPa
\sigma_\mathrm{Cu} | conductivity of copper | | MS/m
\sigma_\mathrm{M} | conductivity of brass | | MS/m
P | Larson-Miller parameter | P = T\,(C + \log_{10} t_\mathrm{r}) | – | $T$ in K, $t_\mathrm{r}$ in h
T | absolute temperature | | K
C | Larson-Miller constant | | – | about 20
t_\mathrm{r} | creep rupture time | | h
\rho | density | | kg/m^3
\omega | angular velocity | \omega = \frac{2\pi n}{60} | s^{-1}
n | rotational frequency | | min^{-1}
r_\mathrm{n} | inner radius of the blade | | m
r_\mathrm{z} | outer radius of the blade | | m
R_0 | resistance at 20 °C | | \Omega
\alpha | temperature coefficient of resistance | | K^{-1}
\Delta T | change in temperature | | K
U | voltage | U = I R | V
I | electric current | | A
:::
