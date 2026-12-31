---
izvirnik: 0cabe31f9031
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A paradox from the garden: in a clay soil with $25\,\%$ water (by volume) a tomato plant wilts. In a sandy soil with only $10\,\%$ water the same tomato plant stands upright. More water, yet a thirsty plant?

Medicine knows a similar paradox. A castaway is surrounded by the sea and yet is dying of thirst. Seawater is so salty that the body uses more water to excrete the salt than it has gained. The water is there, but it is not **available**.

With soil the question is the same: not how much water there is in the soil, but how strongly the soil holds it. This determines whether a root will get the water at all, how long a field will withstand a drought and how much water irrigation brings.

## Razlaga

**Picture: soil after heavy rain.** Imagine soil that is completely soaked after a downpour. All the pores are full of water, there is no air. Let us follow it as it dries:

| $\Psi$ [kPa] | pF | State of the soil |
|---|---|---|
| $0$ | – | saturated soil |
| | ↓ | gravitational water drains away |
| $-33$ | $2.5$ | field capacity |
| | ↓ | plant-available water |
| $-1500$ | $4.2$ | wilting point |
| | ↓ | unavailable water |
| $-10^5$ | $\approx 6$ | air-dry soil |

On the left is the **water potential** $\Psi$. It tells you how strongly the soil “pulls” water towards itself. Zero means free water in a glass. A more negative potential means that the soil holds the water more strongly. The pF column is the same information on a logarithmic scale; we explain it at the end.

**First step down: gravitational water.** From the largest pores, wider than approximately $10\,\mathrm{\mu m}$, water drains to greater depths in one to three days. The soil cannot hold it. When drainage practically stops, the soil contains the most water it can retain against gravity. We call this state **field capacity** (PK). It corresponds to a potential of approximately $-10$ to $-33\,\mathrm{kPa}$; for sandy soils $-10$ is often taken, otherwise $-33\,\mathrm{kPa}$.

**Second step: the water taken by roots.** In medium-sized pores, between approximately $0.2$ and $10\,\mathrm{\mu m}$, water remains. Roots slowly empty them by suction. The narrower the pore, the more strongly it holds water, so the potential falls.

**The end of the roots' reach: the wilting point.** Most crop plants cannot create a suction stronger than approximately $-1500\,\mathrm{kPa}$ ($-1.5\,\mathrm{MPa}$). The plant then wilts and does not recover even overnight. We call this water content the **(permanent) wilting point** (TV). Water in the smallest pores, below approximately $0.2\,\mathrm{\mu m}$, and water in thin films around the particles stays in the soil, but the plant cannot reach it.

**Plant-available water** (RDV) is the band between the two limits: water that remained after drainage and that the soil does not yet hold too strongly.

:::premisli
Clay has many more fine pores than sand. Predict: does it have a higher or a lower wilting point (in $\%$ water)? Why?
---
Higher. The fine pores and the large surface area of clay particles hold a lot of water more strongly than $-1500\,\mathrm{kPa}$. This water is in the soil, but the root cannot extract it. That is why a plant in clay already wilts at $25\,\%$ water, but in sand only below about $5\,\%$.
:::

**The same in a table.** Texture determines the proportion of pores of each size, so soils differ greatly (approximate values, volumetric water content):

| Soil | PK | TV | RDV |
|---|---|---|---|
| sand | $12\,\%$ | $5\,\%$ | $7\,\%$ |
| loam | $32\,\%$ | $14\,\%$ | $18\,\%$ |
| clay | $44\,\%$ | $28\,\%$ | $16\,\%$ |

Sand has little water and almost all of it is available. Clay has the most water, but holds a large part of it so firmly that it is unavailable to plants.

:::premisli
Maize with equally deep roots grows on all three soils, and all the soils are at PK at the start. It does not rain for a long time. Your neighbour bets on clay because it has the most water. On which soil will the maize really last longest, and where is your neighbour mistaken?
---
On loam, because it has the largest RDV ($18\,\%$). Clay does have the most water, but when the content falls to $28\,\%$, the rest is unavailable. What matters is the difference PK − TV, not PK.
:::

**Symbols at the end.** Water potential is the potential energy of water per unit volume relative to pure free water at a reference height and pressure. The unit is $\mathrm{J/m^3} = \mathrm{Pa}$. It is made up of parts:

$$\Psi = \Psi_m + \Psi_o + \Psi_g$$

- $\Psi_m$ – **matric potential**: the attraction of water to particle surfaces and capillarity in the pores. In unsaturated soils it is the main part.
- $\Psi_o$ – **osmotic potential**: due to dissolved salts. It counts where there is a semipermeable membrane, for example at a root.
- $\Psi_g$ – **gravitational potential**: due to height.

Water flows from a higher (less negative) potential to a lower one: soil ($-0.1\,\mathrm{MPa}$) → root → leaf → air (about $-100\,\mathrm{MPa}$).

We often give suction as the height of a water column $h$ in centimetres ($10\,\mathrm{cm} \approx 1\,\mathrm{kPa}$) and its logarithm $\mathrm{pF} = \log_{10} h$. For $-33\,\mathrm{kPa}$ we have $h \approx 336\,\mathrm{cm}$ and $\mathrm{pF} \approx 2.5$; for $-1500\,\mathrm{kPa}$ we have $h \approx 15\,300\,\mathrm{cm}$ and $\mathrm{pF} \approx 4.2$.

You get the volumetric water content $\theta$ from the gravimetric (mass) one $w$ using the bulk density of the soil $\rho_v$ (the mass of dry soil per volume, pores included): $\theta = w \cdot \rho_v/\rho_{\text{water}}$. The store of available water in a layer of thickness $z$ is

$$\mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z.$$

If you insert $z$ in millimetres, you get millimetres of water; $1\,\mathrm{mm}$ is $1\,\mathrm{L}$ per $\mathrm{m^2}$.

## Rešeni primeri

### Example 1: the water store in loam

A loam field has $32\,\%$ water at field capacity and $14\,\%$ at the wilting point (by volume). The roots reach $60\,\mathrm{cm}$ deep. How much available water is there in the root zone when the soil is at PK?

**Podatki:** $\theta_{PK} = 0.32$, $\theta_{TV} = 0.14$, $z = 60\,\mathrm{cm} = 600\,\mathrm{mm}$
**Iščemo:** RDV in mm

:::formula
$\mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z$
:::

**Rešitev:**

1. Difference between the fractions: $0.32 - 0.14 = 0.18$.
2. We multiply by the thickness in mm to get the depth of water: $0.18 \cdot 600\,\mathrm{mm} = 108\,\mathrm{mm}$.
3. Answer: the root zone contains $108\,\mathrm{mm}$ of available water, that is $108\,\mathrm{L}$ for every square metre.

### Example 2: from mass fractions

In the laboratory they measured a mass fraction of water of $25\,\%$ at PK and $11\,\%$ at TV. The bulk density of the soil is $1.4\,\mathrm{g/cm^3}$. How much available water is there in a layer of $40\,\mathrm{cm}$, and for how many days is it enough if the plants use $4\,\mathrm{mm}$ per day?

**Podatki:** $w_{PK} = 0.25$, $w_{TV} = 0.11$, $\rho_v = 1.4\,\mathrm{g/cm^3}$, $\rho_{\text{water}} = 1\,\mathrm{g/cm^3}$, $z = 400\,\mathrm{mm}$, use $4\,\mathrm{mm/day}$
**Iščemo:** RDV in mm and the number of days

:::formula
$\theta = w \cdot \dfrac{\rho_v}{\rho_{\text{water}}}$, $\quad \mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z$, $\quad t = \dfrac{\mathrm{RDV}}{\text{use}}$
:::

**Rešitev:**

1. We convert the mass fraction to a volume fraction because we measure the store by volume: $\theta_{PK} = 0.25 \cdot 1.4 = 0.35$.
2. $\theta_{TV} = 0.11 \cdot 1.4 = 0.154$.
3. Difference: $0.35 - 0.154 = 0.196$.
4. $\mathrm{RDV} = 0.196 \cdot 400\,\mathrm{mm} = 78.4\,\mathrm{mm}$.
5. Time: $78.4/4 = 19.6$ days.
6. Answer: the layer contains $78.4\,\mathrm{mm}$ of available water, which without rain is enough for just under $20$ days.

### Example 3 (harder): physiological saline in the soil

In hospital patients are given an infusion of physiological saline, $0.9\,\%$ NaCl ($0.154\,\mathrm{mol/L}$). Its osmotic potential is close to that of blood plasma, so cells neither swell nor shrink. What would happen if the soil solution at PK had the same salt concentration? Take $T = 293\,\mathrm{K}$ and a matric potential of $-33\,\mathrm{kPa}$.

**Podatki:** $c = 0.154\,\mathrm{mol/L} = 154\,\mathrm{mol/m^3}$, NaCl dissociates into $i = 2$ ions, $R = 8.314\,\mathrm{J/(mol\,K)}$, $T = 293\,\mathrm{K}$, $\Psi_m = -33\,\mathrm{kPa}$, wilting point $-1500\,\mathrm{kPa}$
**Iščemo:** the osmotic potential $\Psi_o$ and the total potential at PK

:::formula
$\Psi_o = -i\,c\,R\,T$, $\quad \Psi = \Psi_m + \Psi_o$
:::

**Rešitev:**

1. Concentration of particles: $2 \cdot 154 = 308\,\mathrm{mol/m^3}$, because each NaCl has two ions.
2. $\Psi_o = -308 \cdot 8.314 \cdot 293\,\mathrm{Pa} \approx -750\,000\,\mathrm{Pa} = -750\,\mathrm{kPa}$.
3. In total: $\Psi \approx -33 - 750 = -783\,\mathrm{kPa}$.
4. Comparison: $783/1500 \approx 0.52$, so even at full field capacity the water is already more than halfway to the wilting point.
5. Answer: the root would find it hard to get water, like a patient drinking salt water. This is why saline soils and over-fertilised beds are dangerous for plants even though they are wet.

### Example 4: your turn (how much to water)

A garden has $32\,\%$ water at PK. A tensiometer and a sample show that the top $30\,\mathrm{cm}$ now contains only $20\,\%$ water. How many litres per square metre must you add for the layer to be at PK again?

**Podatki:** $\theta_{PK} = 0.32$, $\theta_{\text{now}} = 0.20$, $z = 300\,\mathrm{mm}$
**Iščemo:** the amount of water needed in $\mathrm{L/m^2}$

:::formula
$\text{water needed} = (\theta_{PK} - \theta_{\text{now}}) \cdot z$
:::

**Rešitev:**

1. The shortfall to PK is $0.32 - 0.20 = 0.12$ of the volume.
2. Multiply by the thickness of the layer and convert to litres yourself, then check:

:::premisli
How much water must be added?
---
$0.12 \cdot 300\,\mathrm{mm} = 36\,\mathrm{mm}$, which is $36\,\mathrm{L/m^2}$. More does not help: the excess would drain to greater depths as gravitational water.
:::

## Pogoste napake

- **“More water in the soil, more water for the plant.”** At TV clay still has $28\,\%$ water that the plant cannot reach. For the plant it is the difference PK − TV that counts, not the total content.
- **PK is the maximum water content.** The most water is in saturated soil. At PK the gravitational water has already drained away; as long as it stands in the pores, plants lack air.
- **A mass fraction used as a volume fraction.** If you insert $w = 25\,\%$ directly into the formula for RDV, for a soil with a bulk density above $1\,\mathrm{g/cm^3}$ you get too little water. First multiply by the bulk density of the soil.
- **The wrong direction of potential.** A more negative potential is not “less suction” but more. Water flows from $-33\,\mathrm{kPa}$ towards $-1500\,\mathrm{kPa}$, from moist to dry.
- **All the water at PK is available.** Anyone who calculates the store as $\theta_{PK} \cdot z$ forgets to subtract the water below the wilting point and overestimates how long the plant will last.

## Povzetek

- Water potential $\Psi$ (in kPa or MPa) tells you how strongly the soil holds water; free pure water has $0$. Water flows towards a more negative $\Psi$.
- $\Psi = \Psi_m + \Psi_o + \Psi_g$: matric (pores, surfaces), osmotic (salts), gravitational.
- Field capacity: the water content after the gravitational water has drained, $-10$ to $-33\,\mathrm{kPa}$ (pF $\approx 2$–$2.5$).
- Wilting point: $-1500\,\mathrm{kPa}$ (pF $\approx 4.2$), the plant wilts permanently.
- Plant-available water: $\mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z$; $1\,\mathrm{mm} = 1\,\mathrm{L/m^2}$. Convert the mass fraction with $\theta = w\,\rho_v/\rho_{\text{water}}$.
- Sand: little water, almost all available. Clay: a lot of water, a large part unavailable. Loam: the most available water.
- Salts lower $\Psi_o$ and reduce availability even in wet soil.

## Za izpit

You should be able to state:
- the definition of water potential (the energy of water per unit volume relative to pure free water, unit Pa) and its three components;
- the rule about the direction of flow: water flows from a higher to a lower potential; between two points in the soil the matric and gravitational parts decide, the osmotic part only at a semipermeable membrane (a root);
- the definitions of field capacity, wilting point and plant-available water with the potentials and pore sizes;
- the relationship between potential, the height of a water column and pF: $\mathrm{pF} = \log_{10} h$, $h$ in cm;
- the conversion of the mass fraction of water to the volume fraction and the calculation of RDV in mm;
- the effect of texture on PK, TV and RDV and the effect of salts through $\Psi_o = -i\,c\,R\,T$.

### Task 1

Maize roots in two layers. The upper one ($0$–$30\,\mathrm{cm}$) has mass fractions of water $w_{PK} = 24\,\%$ and $w_{TV} = 10\,\%$ and a bulk density of $1.35\,\mathrm{g/cm^3}$. The lower one ($30$–$70\,\mathrm{cm}$) has $w_{PK} = 28\,\%$, $w_{TV} = 17\,\%$ and $1.5\,\mathrm{g/cm^3}$. The maize uses $5\,\mathrm{mm}$ of water per day. (a) What is the RDV of the root zone? (b) We start irrigating when half of the RDV has been used. After how many days without rain is this, and how many $\mathrm{m^3}$ of water per hectare bring the soil back to PK? (c) At PK the soil solution of the upper layer contains $0.02\,\mathrm{mol/L}$ NaCl. What is its osmotic potential at PK, and what is it when the upper layer loses half of its RDV while the salts stay in it? Take $T = 293\,\mathrm{K}$.

**Rešitev:**

1. Upper layer: $\theta_{PK} = 0.24 \cdot 1.35 = 0.324$ and $\theta_{TV} = 0.10 \cdot 1.35 = 0.135$.
2. RDV of the upper layer: $(0.324 - 0.135) \cdot 300 = 56.7$ mm.
3. Lower layer: $\theta_{PK} = 0.28 \cdot 1.5 = 0.42$ and $\theta_{TV} = 0.17 \cdot 1.5 = 0.255$.
4. RDV of the lower layer: $(0.42 - 0.255) \cdot 400 = 66$ mm.
5. (a) In total: $56.7 + 66 = 122.7$ mm.
6. (b) Half: $122.7 / 2 = 61.35$ mm. Time: $61.35 / 5 = 12.27$ days, so after a little over $12$ days.
7. Irrigation dose: $1\,\mathrm{mm}$ is $1\,\mathrm{L/m^2}$, that is $10\,\mathrm{m^3/ha}$. We need $61.35 \cdot 10 = 613.5\,\mathrm{m^3/ha}$.
8. (c) At PK: $c = 20\,\mathrm{mol/m^3}$, $\Psi_o = -2 \cdot 20 \cdot 8.314 \cdot 293\,\mathrm{Pa} \approx -97\,400\,\mathrm{Pa} \approx -97\,\mathrm{kPa}$.
9. When the layer loses half of its RDV, $\theta = 0.324 - \dfrac{0.324 - 0.135}{2} = 0.2295$.
10. The same amount of salt is in less water: $c = 20 \cdot \dfrac{0.324}{0.2295} \approx 28.24\,\mathrm{mol/m^3}$.
11. $\Psi_o = -2 \cdot 28.24 \cdot 8.314 \cdot 293\,\mathrm{Pa} \approx -137\,600\,\mathrm{Pa} \approx -138\,\mathrm{kPa}$.
12. Answer: RDV is $122.7\,\mathrm{mm}$; we irrigate after a little over $12$ days with about $614\,\mathrm{m^3/ha}$. The osmotic potential falls from about $-97$ to about $-138\,\mathrm{kPa}$: as the soil dries, the salts become concentrated, so the total potential falls faster than the matric potential.

### Task 2

Two tensiometers in the same field show a matric potential of $-60\,\mathrm{kPa}$ at a depth of $20\,\mathrm{cm}$ (point A) and $-56\,\mathrm{kPa}$ at a depth of $80\,\mathrm{cm}$ (point B). The osmotic potential is the same at both points. (a) Calculate pF at both points. (b) Calculate the gravitational potential of point A relative to point B. (c) Justify in which direction water flows between the points. Take $\rho = 1000\,\mathrm{kg/m^3}$ and $g = 9.81\,\mathrm{m/s^2}$.

**Rešitev:**

1. (a) The height of the water column from $|\Psi_m| = \rho g h$. Point A: $h = \dfrac{60\,000}{1000 \cdot 9.81} \approx 6.12\,\mathrm{m} = 612\,\mathrm{cm}$, $\mathrm{pF} = \log_{10} 612 \approx 2.79$.
2. Point B: $h = \dfrac{56\,000}{1000 \cdot 9.81} \approx 5.71\,\mathrm{m} = 571\,\mathrm{cm}$, $\mathrm{pF} = \log_{10} 571 \approx 2.76$.
3. (b) Point A lies $80 - 20 = 60\,\mathrm{cm}$ above point B. $\Psi_g = \rho g \,\Delta z = 1000 \cdot 9.81 \cdot 0.6\,\mathrm{Pa} = 5886\,\mathrm{Pa} \approx 5.9\,\mathrm{kPa}$; at point B $\Psi_g = 0$.
4. (c) The osmotic part is the same at both points and cancels in the comparison. Total potential: A $-60 + 5.9 = -54.1\,\mathrm{kPa}$, B $-56 + 0 = -56\,\mathrm{kPa}$.
5. Since $-54.1 > -56$, point A has the higher total potential.
6. Answer: pF is $2.79$ at point A and $2.76$ at point B; both are between PK and TV. Water flows downwards, from A to B, although the soil at point A is drier. From the matric potential alone you would conclude that the flow is upwards; it is the total potential that decides.

### Task 3

Define precisely field capacity, wilting point and plant-available water. Then justify why loam has more plant-available water than sand and than clay.

**Rešitev:**

1. Field capacity is the water content that the soil retains against gravity once the gravitational water has drained away (after one to three days). It corresponds to a matric potential of $-10$ to $-33\,\mathrm{kPa}$ (pF $2$ to $2.5$).
2. The wilting point is the water content at $-1500\,\mathrm{kPa}$ (pF $4.2$). The roots of most crop plants cannot create a stronger suction; the plant wilts and does not recover even overnight.
3. Plant-available water is the difference between the content at PK and at TV; in a layer of thickness $z$ it is $\mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z$.
4. The link with pores: water drains from pores wider than about $10\,\mathrm{\mu m}$. Pores between $0.2$ and $10\,\mathrm{\mu m}$ hold the available water. Water in pores below $0.2\,\mathrm{\mu m}$ and in films around the particles is unavailable.
5. Sand has mostly large pores: most of the water drains away, PK is low ($12\,\%$), TV too ($5\,\%$), and RDV is only $12 - 5 = 7\,\%$.
6. Clay has the most fine pores and a large particle surface area: PK is high ($44\,\%$), but so is TV ($28\,\%$), and RDV is $44 - 28 = 16\,\%$.
7. Loam has the largest proportion of medium-sized pores: $32 - 14 = 18\,\%$.
8. Conclusion: what decides the available water is the proportion of medium-sized pores, that is the difference PK − TV, not the total water content.

## Drugače: Z analogijo

Soil is like a kitchen sponge.

- You dip the sponge in water and lift it: it drips for a while. This is gravitational water.
- When it stops dripping, the sponge is at “field capacity”.
- You squeeze the sponge with your hand and press out quite a lot more water. Your hand is the root, the water pressed out is the available water.
- Even after the hardest squeeze the sponge is damp. Your hand cannot press this water out: it is the water below the wilting point.

A sponge with fine pores (clay) is still very wet after squeezing. A sponge with large holes (sand) holds little water in the first place, but lets almost all of it go.

## Drugače: Uporaba v stroki

**Soil laboratory.** An undisturbed soil sample in a metal cylinder is saturated with water and placed on a ceramic plate in a pressure chamber. At an excess pressure of $33\,\mathrm{kPa}$ they wait until water stops draining: the content corresponds to field capacity. At $1500\,\mathrm{kPa}$ they get the wilting point. The sample is weighed, dried at $105\,^\circ\mathrm{C}$ and weighed again; from the mass fraction and the bulk density they calculate $\theta$.

**Managing irrigation.** In a plantation an agronomist monitors tensiometers, which measure suction up to about $80\,\mathrm{kPa}$, or probes for the volumetric water content. They start irrigating when approximately half of the RDV has been used. On loam with an RDV of $18\,\%$ and with roots down to $40\,\mathrm{cm}$ the store is $72\,\mathrm{mm}$ and the dose is $36\,\mathrm{mm}$, that is $360\,\mathrm{m^3}$ of water per hectare. A larger dose would drain below the roots and carry away nitrate.

**Salinity in a greenhouse.** In drip irrigation with fertilisers salts accumulate. An adviser measures the electrical conductivity of a soil extract and, if necessary, leaches the soil with a larger dose of water, because a low osmotic potential reduces the availability of water even in wet soil.

## Preveri se

? A farmer soaks a field well and waits two days until water no longer drains away. Which water content does this correspond to?
- Saturation.
~ At saturation all the pores are full, even the largest. In two days this gravitational water has already drained away.
+ Field capacity.
- The wilting point.
~ The wilting point is the lower limit of available water, when roots can no longer draw it up. After irrigation the soil is far from it.
> Field capacity is the water content that remains once the gravitational water has drained away, usually after one to three days.

? Arrange from the highest (least negative) to the lowest water potential on a sunny day: leaf, air, soil, root.
- air > leaf > root > soil
~ This is the reverse order. Water flows from a higher to a lower potential, so from the soil towards the air, not the other way round.
+ soil > root > leaf > air
- root > soil > leaf > air
~ If the root had a higher potential than the soil, water would flow from the root into the soil.
> Water flows down the potential: soil (about $-0.1\,\mathrm{MPa}$) → root → leaf → air (about $-100\,\mathrm{MPa}$).

? What happens if we heavily over-fertilise the soil with mineral fertiliser while the water content stays the same?
- Nothing, because there is as much water as before.
~ It is the potential that counts, not only the amount of water. Salts lower the osmotic potential.
+ The total water potential falls, the plant finds it harder to draw up water and may wilt in wet soil.
- The plant gets more water because the fertiliser draws water into the root.
~ Salts draw water towards themselves, so into the soil, not into the root. This is the same reason why seawater does not quench thirst.
> Dissolved salts add a negative $\Psi_o$. Since the root acts as a semipermeable membrane, the plant has to overcome the total potential.

? A layer is $30\,\mathrm{cm}$ thick, PK is $28\,\%$, TV $12\,\%$ (by volume). How much available water does it contain?
- $84\,\mathrm{mm}$
~ This is all the water at PK ($0.28 \cdot 300$). The plant cannot reach the water below the wilting point, so subtract it.
- $4.8\,\mathrm{mm}$
~ You inserted the thickness in centimetres. For millimetres of water insert it in millimetres: $300\,\mathrm{mm}$.
+ $48\,\mathrm{mm}$
- $36\,\mathrm{mm}$
~ This is the water at the wilting point ($0.12 \cdot 300$), so precisely the unavailable part.
> $\mathrm{RDV} = (0.28 - 0.12) \cdot 300\,\mathrm{mm} = 48\,\mathrm{mm}$, that is $48\,\mathrm{L/m^2}$.

? A soil moisture meter shows pF $3$. Approximately what is the matric potential?
- $-9.8\,\mathrm{kPa}$
~ This corresponds to pF $2$ ($100\,\mathrm{cm}$). At pF $3$ the column is $1000\,\mathrm{cm}$.
+ $-98\,\mathrm{kPa}$
- $-980\,\mathrm{kPa}$
~ This would be a column of $10\,000\,\mathrm{cm}$, that is pF $4$.
> $h = 10^3\,\mathrm{cm} = 10\,\mathrm{m}$ of water column, $\Psi = -\rho g h = -1000 \cdot 9.81 \cdot 10\,\mathrm{Pa} \approx -98\,\mathrm{kPa}$, which is between PK and TV.

:::simboli
\Psi | water potential | \Psi = \Psi_m + \Psi_o + \Psi_g | kPa | water flows to a lower (more negative) one
\Psi_m | matric potential | | kPa | attraction by particles and capillarity; at PK about −33 kPa
\Psi_o | osmotic potential | \Psi_o = -i\,c\,R\,T | kPa | due to dissolved salts
\Psi_g | gravitational potential | | kPa | due to height
\mathrm{RDV} | plant-available water | \mathrm{RDV} = (\theta_{PK} - \theta_{TV}) \cdot z | mm | 1 mm of water is 1 L per m²
\theta | volumetric water content of the soil | \theta = w \cdot \dfrac{\rho_v}{\rho_{\text{water}}} | –
\theta_{PK} | volumetric water content at field capacity | | –
\theta_{TV} | volumetric water content at the wilting point | | –
\theta_{\text{now}} | current volumetric water content | | –
z | thickness of the soil layer | | mm
w | mass fraction of water in the soil | | –
\rho_v | bulk density of the soil | | g/cm^3 | mass of dry soil per volume including pores
\rho_{\text{water}} | density of water | | g/cm^3 | 1 g/cm³
t | time for which the water store is enough | t = \dfrac{\mathrm{RDV}}{\text{use}} | day
i | number of ions from one formula unit | | – | NaCl: i = 2
c | amount concentration of the salt | | mol/m^3 | 1 mol/L = 1000 mol/m³
R | universal gas constant | | J/(mol K) | 8.314 J/(mol K)
T | absolute temperature | | K
:::
