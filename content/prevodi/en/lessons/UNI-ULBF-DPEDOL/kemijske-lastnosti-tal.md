---
izvirnik: 8676e874bdfc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An experiment for home or the lab class. Put two spoonfuls of air-dried soil in a glass and add five spoonfuls of distilled water or rainwater. Stir and leave to stand for half an hour. Pour off the clear liquid above the sediment and add a little red cabbage juice to it. A pinkish-red colour means acidic soil, violet roughly neutral, bluish alkaline. Put a few drops of vinegar on another sample: if it fizzes, the soil contains carbonates.

The Phoenix lander made the same two measurements on Mars in 2008. In a small cell it mixed Martian regolith with water and measured a pH of about $7.7$ with an electrode. Thermal analysis also showed carbonates.

If astronauts are ever to grow lettuce in a greenhouse on Mars, they will have to answer the questions that every forester or agronomist asks: how acidic the soil is, how many nutrients it can hold, how much organic matter there is and which nutrients the plants actually get. These are the four chemical properties of soil.

## Razlaga

**Block 1: pH.** pH measures how many hydrogen ions there are in the soil solution (the water in the soil pores):

$$\mathrm{pH} = -\log [\mathrm{H^+}]$$

where $[\mathrm{H^+}]$ is the amount concentration in $\mathrm{mol/L}$. The scale is logarithmic. One unit less means ten times more $\mathrm{H^+}$.

In the laboratory pH is measured in a suspension of soil and water in the ratio $1 : 2.5$ ($\mathrm{pH_{H_2O}}$) or in a $0.01\,\mathrm{M}$ $\mathrm{CaCl_2}$ solution. The second value is usually lower by about half a unit, because $\mathrm{Ca^{2+}}$ displaces some of the $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$ from the charged particles of clay and humus (block 2).

An approximate classification (the limits differ slightly between systems):

- below $4.5$: very acidic, e.g. soils under conifers on quartz bedrock;
- $4.5$ to $5.5$: acidic, often on silicate rocks;
- $5.5$ to $6.5$: slightly acidic;
- $6.5$ to $7.5$: neutral, often on limestone and dolomite;
- above $7.5$: alkaline, with free carbonates, like the Martian regolith.

Soils become acidic because of rain (dissolved $\mathrm{CO_2}$), organic acids from litter and the leaching of calcium and magnesium. Carbonates neutralise the acid: $\mathrm{CaCO_3 + 2H^+ \to Ca^{2+} + CO_2 + H_2O}$. It is this $\mathrm{CO_2}$ that makes the fizzing around a drop of vinegar.

*Hitri preizkus:* how many times more $\mathrm{H^+}$ is there in a soil with pH $5$ than in a soil with pH $7$? *(Odgovor: $100$ times.)*

**Block 2: particle charge and cation exchange.** Clay minerals and humus have a negative charge on their surface. It attracts cations from the soil solution: $\mathrm{Ca^{2+}}$, $\mathrm{Mg^{2+}}$, $\mathrm{K^+}$, $\mathrm{Na^+}$, $\mathrm{NH_4^+}$, $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$. They are bound in such a way that other cations can replace them. A root, for example, releases $\mathrm{H^+}$, which displaces $\mathrm{Ca^{2+}}$, and the root takes it up. This is called **cation exchange**.

**Cation exchange capacity (CEC, symbol KIK)** is the total amount of exchangeably bound cations that the soil can hold, per kilogram of dry soil. The unit is $\text{cmol(+)/kg}$. It counts charges, not ions: $1\,\mathrm{mol}$ of $\mathrm{Ca^{2+}}$ is $2\,\mathrm{mol(+)}$.

| Substance | CEC [cmol(+)/kg] | Reason |
|---|---|---|
| quartz sand | below 2 | almost no charge |
| kaolinite | 3–15 | charge mostly only on the edges |
| illite | 20–40 | charge in the layers, K between the layers blocks some of the sites |
| smectite | 80–120 | large internal surface |
| humus | 150–300 | carboxyl groups |

Soil is a mixture, so we estimate the CEC from the mass fractions of clay $w_\mathrm{g}$ and organic matter $w_\mathrm{OS}$:

$$\mathrm{KIK} \approx w_\mathrm{g}\,\mathrm{KIK_g} + w_\mathrm{OS}\,\mathrm{KIK_{OS}}$$

:::premisli
Which soil has the greater CEC: a sandy soil with $3\,\%$ humus or a loamy soil with $25\,\%$ kaolinite and $1\,\%$ humus? Take $10$ for kaolinite and $200\,\text{cmol(+)/kg}$ for humus. Predict, then calculate.
---
Sandy soil: $0.03 \cdot 200 = 6$. Loamy soil: $0.25 \cdot 10 + 0.01 \cdot 200 = 4.5$. The sandy soil with humus has the greater CEC, because per kilogram humus is a twenty times stronger exchanger than kaolinite.
:::

**Block 3: who sits on the exchange sites.** A large CEC does not in itself mean fertile soil. What matters is which cations occupy the sites. $\mathrm{Ca^{2+}}$, $\mathrm{Mg^{2+}}$, $\mathrm{K^+}$ and $\mathrm{Na^+}$ are called **base cations**, while $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$ are acid cations. **Base saturation** is the proportion of base cations:

$$V = \frac{\mathrm{Ca + Mg + K + Na}}{\mathrm{KIK}} \cdot 100\,\%$$

Cations are bound with different strengths, approximately $\mathrm{Al^{3+} > H^+ > Ca^{2+} > Mg^{2+} > K^+ \approx NH_4^+ > Na^+}$. A greater charge and a smaller hydrated ion mean a stronger bond. So, on acidification, $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$ displace calcium and magnesium, which are leached. Below a pH of about $5$ aluminium dissolves from minerals, and it is toxic to roots.

*Hitri preizkus:* a soil has a CEC of $20\,\text{cmol(+)/kg}$ and $5\,\text{cmol(+)/kg}$ of base cations. What is $V$? *(Odgovor: $25\,\%$.)*

**Block 4: organic matter.** Soil organic matter consists of the remains of plants, animals and microorganisms at all stages of decomposition. Its stable, dark part is **humus**. The laboratory measures organic carbon $C_\mathrm{org}$ and converts it:

$$w_\mathrm{OS} \approx 1.724 \cdot w_{C_\mathrm{org}}$$

The factor comes from the assumption that humus contains about $58\,\%$ carbon. Organic matter provides a large part of the CEC, stores a supply of nitrogen, phosphorus and sulfur, buffers changes in pH and glues particles into structural aggregates. The ratio $\mathrm{C : N}$ tells us how fast it decomposes. At values of about $10$ to $15$ microorganisms release nitrogen; above about $25$, as in conifer litter, they use it up themselves and decomposition is slow.

*Hitri preizkus:* the laboratory measures $2.9\,\%$ organic carbon. How much organic matter is there? *(Odgovor: about $5\,\%$.)*

**Block 5: nutrients and their availability.** Plants need the **macronutrients** N, P, K, Ca, Mg, S and the **micronutrients** Fe, Mn, Zn, Cu, B, Mo, Cl, Ni. Nutrients are held in the soil in three pools. In minerals they are a reserve that weathering releases over decades. On exchange sites they are available within weeks. In the soil solution they are available immediately. Nitrogen, phosphorus and sulfur are also bound in organic matter and are released by microorganisms.

What counts for the plant is not the total quantity of an element but its available form. This is strongly controlled by pH. Phosphorus is most available at a pH of about $6$ to $7$; in acidic soils it is bound by iron and aluminium, in alkaline soils by calcium. Iron, manganese, zinc and boron are more soluble in acidic soils. Molybdenum behaves the other way round.

:::premisli
The red colour of Mars comes from iron oxides. Why could lettuce in regolith with pH $7.7$ nevertheless be short of iron?
---
At a pH above $7$ almost all the iron is in insoluble oxides and hydroxides. There is very little of it in solution, so roots find it hard to take up. What decides is availability, not total content. The same happens on carbonate soils here on Earth, where plants show yellowing of the leaves (iron chlorosis).
:::

## Rešeni primeri

### Example 1 (easier): Mars against the forest

Phoenix measured the pH of Martian regolith as $7.7$. The soil under a spruce forest on silicate bedrock has pH $4.2$. How many times greater is the $\mathrm{H^+}$ concentration in the forest soil?

**Podatki:** $\mathrm{pH_{Mars}} = 7.7$, $\mathrm{pH_{forest}} = 4.2$
**Iščemo:** the ratio $[\mathrm{H^+}]_\mathrm{forest} : [\mathrm{H^+}]_\mathrm{Mars}$

:::formula
$[\mathrm{H^+}] = 10^{-\mathrm{pH}}$, ratio $= 10^{\,\mathrm{pH_{Mars}} - \mathrm{pH_{forest}}}$
:::

**Rešitev:**

1. Forest: $[\mathrm{H^+}] = 10^{-4.2}\,\mathrm{mol/L} \approx 6.3 \cdot 10^{-5}\,\mathrm{mol/L}$.
2. Mars: $[\mathrm{H^+}] = 10^{-7.7}\,\mathrm{mol/L} \approx 2.0 \cdot 10^{-8}\,\mathrm{mol/L}$.
3. The difference in pH is $7.7 - 4.2 = 3.5$, so the ratio is $10^{3.5} \approx 3162$.
4. Answer: the forest soil contains about $3000$ times more $\mathrm{H^+}$, although the pH differs by only $3.5$ units.

### Example 2: base saturation from a laboratory report

The report for a brown soil lists the exchangeable cations in $\text{cmol(+)/kg}$: $\mathrm{Ca^{2+}}$ $9.0$, $\mathrm{Mg^{2+}}$ $2.0$, $\mathrm{K^+}$ $0.5$, $\mathrm{Na^+}$ $0.1$, $\mathrm{H^+ + Al^{3+}}$ $3.4$. What are the CEC and the base saturation? Is the soil eutric ($V > 50\,\%$) or dystric?

**Podatki:** $\mathrm{Ca} = 9.0$, $\mathrm{Mg} = 2.0$, $\mathrm{K} = 0.5$, $\mathrm{Na} = 0.1$, $\mathrm{H + Al} = 3.4$, all in $\text{cmol(+)/kg}$; the eutric limit is $50\,\%$
**Iščemo:** the CEC, $V$ and the soil designation

:::formula
$\mathrm{KIK} = \text{sum of all exchangeable cations}$

$V = \dfrac{\text{base cations}}{\mathrm{KIK}} \cdot 100\,\%$
:::

**Rešitev:**

1. Base cations: $9.0 + 2.0 + 0.5 + 0.1 = 11.6$ (in $\text{cmol(+)/kg}$).
2. CEC: $11.6 + 3.4 = 15.0$; the acid part counts here too.
3. $V = \dfrac{11.6}{15.0} \cdot 100\,\% \approx 77.3\,\%$.
4. $77.3\,\%$ is more than $50\,\%$.
5. Answer: the CEC is $15.0\,\text{cmol(+)/kg}$ and the base saturation about $77\,\%$; the soil is eutric.

### Example 3 (harder): how much compost for the Martian greenhouse

The regolith the astronauts intend to use has a CEC of about $5\,\text{cmol(+)/kg}$ and almost no organic matter. To grow lettuce they want a CEC of $15\,\text{cmol(+)/kg}$. What mass fraction of organic matter with a CEC of $200\,\text{cmol(+)/kg}$ must they mix in? Assume that the contributions add up.

**Podatki:** $\mathrm{KIK_{reg}} = 5$, $\mathrm{KIK_{OS}} = 200$, target $\mathrm{KIK} = 15$, all in $\text{cmol(+)/kg}$
**Iščemo:** the mass fraction of organic matter $w$

:::formula
$\mathrm{KIK} = (1 - w)\,\mathrm{KIK_{reg}} + w\,\mathrm{KIK_{OS}}$
:::

**Rešitev:**

1. Substitute: $15 = 5(1 - w) + 200\,w$.
2. Rearrange: $15 = 5 + 195\,w$, so $195\,w = 10$.
3. $w = \dfrac{10}{195} \approx 0.051$, that is about $5.1\,\%$.
4. Check: $0.9487 \cdot 5 + 0.0513 \cdot 200 \approx 15.0$.
5. Answer: they must mix in about $5\,\%$ organic matter (by mass). This also gives them a supply of nitrogen and phosphorus, but the pH of $7.7$ remains a problem for iron.

### Example 4: your turn – how much calcium is on the exchange sites

A topsoil (the upper $20\,\mathrm{cm}$) has $8\,\text{cmol(+)/kg}$ of exchangeable $\mathrm{Ca^{2+}}$ and a soil density of $1.3\,\mathrm{g/cm^3}$. How many kilograms of calcium are exchangeably bound in one hectare? The molar mass of Ca is $40.08\,\mathrm{g/mol}$.

**Podatki:** $8\,\text{cmol(+)/kg}$ $\mathrm{Ca^{2+}}$, depth $0.2\,\mathrm{m}$, $\rho = 1.3\,\mathrm{g/cm^3} = 1300\,\mathrm{kg/m^3}$, area $1\,\mathrm{ha} = 10\,000\,\mathrm{m^2}$, $M = 40.08\,\mathrm{g/mol}$
**Iščemo:** the mass of exchangeable Ca per hectare

:::formula
$n_\mathrm{Ca} = \dfrac{n(+)}{2}$, $m_\mathrm{Ca} = n_\mathrm{Ca} \cdot M$, $m_\mathrm{fus} = A \cdot h \cdot \rho$
:::

**Rešitev:**

1. $\mathrm{Ca^{2+}}$ carries two charges: $8\,\text{cmol(+)/kg}$ is $4\,\mathrm{cmol/kg} = 0.04\,\mathrm{mol/kg}$.
2. Mass per kilogram of soil: $0.04 \cdot 40.08 \approx 1.603$, that is $1.603\,\mathrm{g/kg}$.
3. Mass of the topsoil: $10\,000\,\mathrm{m^2} \cdot 0.2\,\mathrm{m} \cdot 1300\,\mathrm{kg/m^3} = 2\,600\,000\,\mathrm{kg}$.
4. Multiply yourself and check:

:::premisli
How many kilograms of calcium per hectare is that?
---
$2\,600\,000\,\mathrm{kg} \cdot 1.603\,\mathrm{g/kg} \approx 4\,168\,000\,\mathrm{g}$, which is about $4170\,\mathrm{kg}$ or $4.2\,\mathrm{t}$ of calcium per hectare.
:::

## Pogoste napake

- **You think of pH as linear.** “pH $4$ is only slightly more acidic than pH $5$.” In reality there is ten times more $\mathrm{H^+}$, and for a difference of two units a hundred times more. Correction: always convert a pH difference into a power of $10$.
- **A large CEC means fertile soil.** Acidic forest soils can have a large CEC because of humus, but their exchange sites are mostly occupied by $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$. Correction: always read the CEC together with the base saturation.
- **You count ions instead of charges.** From $8\,\text{cmol(+)/kg}$ of $\mathrm{Ca^{2+}}$ you calculate $0.08\,\mathrm{mol/kg}$ of Ca and get twice too much calcium. Correction: for a divalent ion divide by $2$, for $\mathrm{Al^{3+}}$ by $3$.
- **A lot of an element in the soil means enough for plants.** Carbonate soils contain plenty of iron, yet plants still turn yellow. Correction: ask yourself whether the nutrient is in a soluble form at the given pH.
- **Organic matter is the same as organic carbon.** Carbon makes up only about $58\,\%$ of organic matter. Correction: multiply $C_\mathrm{org}$ by $1.724$.

## Povzetek

- pH $= -\log[\mathrm{H^+}]$; one unit means a tenfold difference. We measure in water ($1 : 2.5$) or in $\mathrm{CaCl_2}$.
- Clay minerals and humus have a negative charge and bind cations exchangeably; the total amount of these per kilogram of soil is called the CEC, in $\text{cmol(+)/kg}$.
- Per kilogram humus has the largest CEC ($150$ to $300$), followed by smectite, illite, kaolinite and sand.
- Base saturation $V$ is the proportion of Ca, Mg, K and Na in the CEC; above $50\,\%$ the soil is eutric, below this limit dystric.
- Organic matter $\approx 1.724 \cdot C_\mathrm{org}$; it provides CEC, a supply of N, P, S and structure, and buffers pH.
- Nutrients are in minerals, on exchange sites and in solution; availability is controlled by pH (P best at $6$ to $7$, Fe in acidic soil, Mo in alkaline).

## Za izpit

You must be able to state:
- the definition of pH, the meaning of the logarithmic scale and the difference between a measurement in water ($1 : 2.5$) and in $0.01\,\mathrm{M}$ $\mathrm{CaCl_2}$;
- the definition of CEC with its unit $\text{cmol(+)/kg}$ (it counts charges, not ions) and the order of magnitude of the CEC of sand, kaolinite, illite, smectite and humus;
- the definition of base saturation $V$, the base and acid cations and the $50\,\%$ limit between eutric and dystric soils;
- the order of binding strength of cations and why acidification leads to the leaching of Ca and Mg and, below a pH of about $5$, to aluminium toxicity;
- the conversion $w_\mathrm{OS} \approx 1.724 \cdot w_{C_\mathrm{org}}$ with the origin of the factor, the roles of organic matter and the meaning of the ratio $\mathrm{C : N}$;
- the three nutrient pools and the effect of pH on the availability of P, Fe, Mn and Mo.

### Task 1

The report for the upper $20\,\mathrm{cm}$ of an acidic forest soil with a density of $1.1\,\mathrm{g/cm^3}$ lists the exchangeable cations in $\text{cmol(+)/kg}$: $\mathrm{Ca^{2+}}$ $1.8$, $\mathrm{Mg^{2+}}$ $0.6$, $\mathrm{K^+}$ $0.3$, $\mathrm{Na^+}$ $0.1$, $\mathrm{H^+ + Al^{3+}}$ $9.2$. (a) Calculate the CEC and the base saturation and name the soil type accordingly. (b) By liming we want to reach $V = 60\,\%$. How many $\text{cmol(+)/kg}$ of acid cations must calcium replace if the CEC does not change? (c) What is the minimum number of tonnes of $\mathrm{CaCO_3}$ ($M = 100.09\,\mathrm{g/mol}$) per hectare needed for this? (d) Justify why the actual lime requirement is greater.

**Rešitev:**

1. Base cations: $1.8 + 0.6 + 0.3 + 0.1 = 2.8$ (in $\text{cmol(+)/kg}$).
2. CEC: $2.8 + 9.2 = 12.0$.
3. $V = \dfrac{2.8}{12.0} \cdot 100\,\% \approx 23.3\,\%$, which is less than $50\,\%$: the soil is dystric.
4. At $V = 60\,\%$ the base cations must amount to $0.60 \cdot 12.0 = 7.2$.
5. Calcium must replace $7.2 - 2.8 = 4.4$, that is $4.4\,\text{cmol(+)/kg} = 0.044\,\mathrm{mol(+)/kg}$.
6. One mole of $\mathrm{CaCO_3}$ neutralises two moles of $\mathrm{H^+}$ and gives one $\mathrm{Ca^{2+}}$ with two charges: $\dfrac{0.044}{2} = 0.022$, that is $0.022\,\mathrm{mol}$ of $\mathrm{CaCO_3}$ per kilogram of soil.
7. Mass of lime per kilogram of soil: $0.022 \cdot 100.09 \approx 2.202$, that is $2.202\,\mathrm{g/kg}$.
8. Mass of the layer per hectare: $10\,000\,\mathrm{m^2} \cdot 0.2\,\mathrm{m} \cdot 1100\,\mathrm{kg/m^3} = 2\,200\,000\,\mathrm{kg}$.
9. Mass of lime: $2\,200\,000 \cdot 2.202 \approx 4\,844\,000$, that is $4\,844\,000\,\mathrm{g} \approx 4.8\,\mathrm{t}$.
10. Answer: the CEC is $12.0\,\text{cmol(+)/kg}$, $V \approx 23\,\%$, the soil is dystric; $4.4\,\text{cmol(+)/kg}$ must be replaced, which requires at least about $4.8\,\mathrm{t}$ of $\mathrm{CaCO_3}$ per hectare. The actual requirement is greater because exchangeable $\mathrm{Al^{3+}}$ continually supplies $\mathrm{H^+}$ by hydrolysis (buffer capacity), and as the pH rises further carboxyl groups of humus dissociate, so the CEC increases and with it the number of sites that have to be occupied.

### Task 2

A soil contains $18\,\%$ clay, which is predominantly illite (CEC $30\,\text{cmol(+)/kg}$), and the laboratory measures $2.32\,\%$ organic carbon. For humus take a CEC of $200\,\text{cmol(+)/kg}$. In addition, $\mathrm{pH_{H_2O}} = 5.6$ and $\mathrm{pH_{CaCl_2}} = 5.0$ were measured. (a) Estimate the CEC of the soil. (b) What proportion of the CEC is contributed by organic matter? (c) How many times greater is the $\mathrm{H^+}$ concentration in the suspension with $\mathrm{CaCl_2}$ than in the aqueous one, and where does this difference come from?

**Rešitev:**

1. Organic matter: $1.724 \cdot 2.32 \approx 4.0$, that is $w_\mathrm{OS} \approx 4.0\,\% = 0.040$.
2. Contribution of clay: $0.18 \cdot 30 = 5.4$ (in $\text{cmol(+)/kg}$).
3. Contribution of organic matter: $0.040 \cdot 200 = 8.0$.
4. CEC: $5.4 + 8.0 = 13.4$.
5. Proportion due to organic matter: $\dfrac{8.0}{13.4} \cdot 100\,\% \approx 59.7\,\%$.
6. The difference in pH is $5.6 - 5.0 = 0.6$, so the ratio of the concentrations is $10^{0.6} \approx 3.98$.
7. Answer: the CEC is about $13\,\text{cmol(+)/kg}$; about $60\,\%$ is contributed by organic matter, although by mass there is four and a half times less of it than of clay. In the suspension with $\mathrm{CaCl_2}$ there is about four times more $\mathrm{H^+}$, because $\mathrm{Ca^{2+}}$ displaces some of the $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$ from the exchange sites into solution.

### Task 3

State precisely the definitions of cation exchange capacity and base saturation. Then justify whether this statement is true: “Soils with a larger CEC are always more favourable for plants.” Support your answer with the example of acidic forest soils under conifers and the example of carbonate soils.

**Rešitev:**

1. CEC is the total amount of charge of the exchangeably bound cations that the soil can hold, per kilogram of dry soil; the unit is $\text{cmol(+)/kg}$. The carriers are the negatively charged surfaces of clay minerals and humus.
2. Base saturation $V$ is the proportion of the CEC occupied by the base cations $\mathrm{Ca^{2+}}$, $\mathrm{Mg^{2+}}$, $\mathrm{K^+}$ and $\mathrm{Na^+}$, as a percentage; the rest is occupied by the acid cations $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$.
3. The statement is not true. The CEC tells us only how many sites are available, not what is on them.
4. Acidic forest soils under conifers can have a large CEC because of humus. Since $\mathrm{Al^{3+}}$ and $\mathrm{H^+}$ bind more strongly than $\mathrm{Ca^{2+}}$ and $\mathrm{Mg^{2+}}$, they displace them, and the base cations are leached; $V$ is low (dystric soil).
5. Consequences at a pH below about $5$: dissolved aluminium is toxic to roots, phosphorus is bound by iron and aluminium, and litter with $\mathrm{C : N}$ above about $25$ decomposes slowly and does not release nitrogen.
6. Carbonate soils have a high $V$ and often a favourable CEC, but at a pH above $7.5$ iron is in insoluble oxides and hydroxides (chlorosis), and manganese and phosphorus, which is bound by calcium, are also poorly available.
7. Conclusion: the CEC must always be read together with the base saturation and the pH. The most favourable soils are those with a sufficient CEC, a high $V$ and a pH of about $6$ to $7$, where the most nutrients are available.

## Drugače: Na sliki

Imagine a clay particle as a small plate with minus signs all over its surface. Around it floats a cloud of cations: a lot of $\mathrm{Ca^{2+}}$, some $\mathrm{Mg^{2+}}$ and $\mathrm{K^+}$, and in acidic soils more and more $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$. Next to the plate is a root hair. Two $\mathrm{H^+}$ leave it and sit down on two minus sites, while the $\mathrm{Ca^{2+}}$ they have displaced floats off to the root. The number of minus signs on the plate is the CEC. The proportion of minus signs with base cations sitting next to them is the base saturation.

Availability of nutrients depending on pH:

:::risba skica
opis: A table with circles: the availability of six nutrients at pH 4, 5, 6, 7 and 8. A large filled circle means good, a smaller empty circle medium and a dot poor availability. Nitrogen and potassium: poor at 4, medium at 5, good at 6, 7 and 8. Phosphorus: poor at 4, medium at 5, good at 6 and 7, medium at 8. Iron and manganese: good at 4, 5 and 6, medium at 7, poor at 8. Molybdenum: poor at 4, medium at 5 and 6, good at 7 and 8.
območje: 1; 0,3 .. 8,7; 7,7
napis: 2,2; 7 | pH
napis: 4; 7 | 4
napis: 5; 7 | 5
napis: 6; 7 | 6
napis: 7; 7 | 7
napis: 8; 7 | 8
črta: 1,2; 6,5 -> 8,5; 6,5 | siva
napis: 2,2; 6 | nitrogen
krog: 4; 6 | 0,06 | siva polno
krog: 5; 6 | 0,2 | modra
krog: 6; 6 | 0,35 | modra polno
krog: 7; 6 | 0,35 | modra polno
krog: 8; 6 | 0,35 | modra polno
napis: 2,2; 5 | phosphorus
krog: 4; 5 | 0,06 | siva polno
krog: 5; 5 | 0,2 | modra
krog: 6; 5 | 0,35 | modra polno
krog: 7; 5 | 0,35 | modra polno
krog: 8; 5 | 0,2 | modra
napis: 2,2; 4 | potassium
krog: 4; 4 | 0,06 | siva polno
krog: 5; 4 | 0,2 | modra
krog: 6; 4 | 0,35 | modra polno
krog: 7; 4 | 0,35 | modra polno
krog: 8; 4 | 0,35 | modra polno
napis: 2,2; 3 | iron
krog: 4; 3 | 0,35 | modra polno
krog: 5; 3 | 0,35 | modra polno
krog: 6; 3 | 0,35 | modra polno
krog: 7; 3 | 0,2 | modra
krog: 8; 3 | 0,06 | siva polno
napis: 2,2; 2 | manganese
krog: 4; 2 | 0,35 | modra polno
krog: 5; 2 | 0,35 | modra polno
krog: 6; 2 | 0,35 | modra polno
krog: 7; 2 | 0,2 | modra
krog: 8; 2 | 0,06 | siva polno
napis: 2,2; 1 | molybdenum
krog: 4; 1 | 0,06 | siva polno
krog: 5; 1 | 0,2 | modra
krog: 6; 1 | 0,2 | modra
krog: 7; 1 | 0,35 | modra polno
krog: 8; 1 | 0,35 | modra polno
podnapis: Large filled circle: readily available. Smaller empty circle: medium. Dot: poor.
:::

The column at pH $6$ to $7$ is the “fullest”. That is why soils in horticulture and agriculture are often limed to this range. Martian regolith with pH $7.7$ lies on the right, where iron and manganese are in short supply.

## Drugače: Bolj natančno

**Permanent and variable charge.** In clay minerals the charge arises from isomorphous substitution: $\mathrm{Al^{3+}}$ replaces $\mathrm{Si^{4+}}$ in the tetrahedra or $\mathrm{Mg^{2+}}$ replaces $\mathrm{Al^{3+}}$ in the octahedra. This charge is permanent and does not depend on pH. Humus and oxides have a variable charge: $\mathrm{R{-}COOH \rightleftharpoons R{-}COO^- + H^+}$. At higher pH more groups are dissociated, so the CEC of humus increases with pH.

**Potential and effective CEC.** The standard measurement with ammonium acetate at pH $7$ gives the potential CEC. The effective CEC is the sum of the exchangeable cations at the actual pH of the soil. In acidic soils with a lot of humus the effective CEC is considerably smaller than the potential one, because some of the carboxyl groups are protonated.

**The origin of exchangeable acidity.** Aluminium hydrolyses: $\mathrm{Al^{3+} + H_2O \rightleftharpoons Al(OH)^{2+} + H^+}$. So exchangeable $\mathrm{Al^{3+}}$ continually supplies $\mathrm{H^+}$ to the solution, and the soil resists a rise in pH. We take this buffer capacity into account when calculating the lime requirement. A measurement in $\mathrm{CaCl_2}$ captures part of this acidity, so it is lower than a measurement in water.

## Preveri se

? Which row of exchangeable cations (in cmol(+)/kg) best fits a very acidic forest soil on silicate rock?
- Ca $18$, Mg $3$, K $0.5$, H + Al $0.5$ ($V \approx 98\,\%$)
~ Such a high base saturation fits a soil on carbonate bedrock, not an acidic one.
+ Ca $1.5$, Mg $0.5$, K $0.3$, H + Al $9.7$ ($V \approx 19\,\%$)
- Ca $2$, Mg $0.5$, K $0.3$, Na $9$ ($V = 100\,\%$)
~ A predominance of sodium is typical of saline soils. Acidic soils have $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$ on their exchange sites.
- all values $0$ (acidic soils have no CEC)
~ Acidic soils do have a CEC, often even a large one; the sites are just occupied by acid cations.
> In acidic soils $\mathrm{H^+}$ and $\mathrm{Al^{3+}}$ displace the base cations, so the base saturation is low.

? A soil contains $25\,\%$ illite (CEC about $30$) and $5\,\%$ humus (CEC about $200\,\text{cmol(+)/kg}$). What is the approximate CEC of the soil?
- about $230\,\text{cmol(+)/kg}$
~ The values for the pure substances have been added. Each contributes only in proportion to its mass fraction.
- about $200\,\text{cmol(+)/kg}$
~ Humus is not the only exchanger, nor does it make up the whole soil.
+ about $18\,\text{cmol(+)/kg}$
- about $1.8\,\text{cmol(+)/kg}$
~ An error in converting percentages: you divided both percentages by $1000$ instead of $100$ ($0.025$ and $0.005$ instead of $0.25$ and $0.05$).
> $0.25 \cdot 30 + 0.05 \cdot 200 = 7.5 + 10 = 17.5 \approx 18$. Humus contributes more than clay, although there is five times less of it.

? Why do fruit trees on carbonate soils with pH $8$ often show iron chlorosis, although the soil contains plenty of iron?
- Because there is no iron in carbonate soils.
~ There is enough iron; the problem is its form, not its quantity.
+ Because at high pH iron is bound in insoluble oxides and hydroxides and roots cannot take it up.
- Because high pH increases the solubility of iron to a toxic level.
~ The opposite is true: the solubility of iron falls sharply as pH increases.
- Because calcium permanently displaces iron from the exchange sites into the groundwater.
~ At this pH iron is not in the form of exchangeable cations at all, but in insoluble compounds.
> The availability of a nutrient is determined by its soluble form, and that depends on pH. Iron is available mainly in acidic soils.

? At what pH is the $\mathrm{H^+}$ concentration $1000$ times smaller than at pH $4.5$?
- pH $1.5$
~ A lower pH means more $\mathrm{H^+}$, not less. Here there would be $1000$ times more $\mathrm{H^+}$.
- pH $5.5$
~ One pH unit means a tenfold difference, not a thousandfold one.
+ pH $7.5$
- pH $4500$
~ pH is not multiplied by the factor; a factor of $1000 = 10^3$ means $3$ units.
> $1000 = 10^3$, so the pH increases by $3$ units: $4.5 + 3 = 7.5$.

? The regolith in the Martian greenhouse has pH $7.7$, a small CEC and no organic matter. Which additive increases the CEC the most and at the same time brings a supply of nitrogen?
- quartz sand
~ Quartz has almost no charge, so it does not increase the CEC, and it contains no nitrogen.
- lime ($\mathrm{CaCO_3}$)
~ Lime raises the pH and adds calcium, but it brings no exchange sites or nitrogen. At pH $7.7$ it is even harmful.
+ compost (organic matter)
- table salt
~ Sodium occupies exchange sites and damages the structure, but it adds neither CEC nor nitrogen.
> Per kilogram organic matter has the largest CEC, and it contains organically bound nitrogen, which microorganisms release.

:::simboli
\mathrm{pH} | soil pH (acidity) | \mathrm{pH} = -\log [\mathrm{H^+}] | – | a lower pH means a more acidic soil
\mathrm{KIK} | cation exchange capacity | \mathrm{KIK} \approx w_\mathrm{g}\,\mathrm{KIK_g} + w_\mathrm{OS}\,\mathrm{KIK_{OS}} | cmol(+)/kg | the sum of all exchangeable cations
w_\mathrm{g} | mass fraction of clay | | –
w_\mathrm{OS} | mass fraction of organic matter | w_\mathrm{OS} \approx 1.724 \cdot w_{C_\mathrm{org}} | –
w_{C_\mathrm{org}} | mass fraction of organic carbon | | –
w | mass fraction of the organic matter mixed in | | – | KIK = (1 − w) KIK_reg + w KIK_OS
V | base saturation | V = \dfrac{\text{base cations}}{\mathrm{KIK}} \cdot 100\,\% | \% | above 50 % eutric, below 50 % dystric soil
n | amount of charge of the exchangeable cations | | cmol(+)/kg | n(+), per kilogram of soil
n_\mathrm{Ca} | amount of exchangeable calcium | n_\mathrm{Ca} = \dfrac{n(+)}{2} | cmol/kg | Ca²⁺ carries two charges
m_\mathrm{Ca} | mass of exchangeable calcium per kilogram of soil | m_\mathrm{Ca} = n_\mathrm{Ca} \cdot M | g/kg | multiply by the mass of soil for the mass per hectare
M | molar mass of calcium | | g/mol | 40.08 g/mol
m_\mathrm{fus} | mass of soil | m_\mathrm{fus} = A \cdot h \cdot \rho | kg
A | area | | m^2 | 1 ha = 10 000 m²
h | thickness of the soil layer | | m
\rho | soil density | | kg/m^3 | 1.3 g/cm³ = 1300 kg/m³
:::
