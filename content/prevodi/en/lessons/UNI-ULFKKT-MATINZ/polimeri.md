---
izvirnik: 6de28b9e70cb
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before you read on, make a prediction. You hang a weight from a hook on a thin steel wire, and the same weight from another hook on a rubber band. You warm both for a while with a hairdryer. The wire gets longer, as you would expect: metals expand on heating. What does the stretched rubber band do? Most people guess that it lengthens even more, since rubber is “soft”. In fact it **shrinks** and lifts the weight.

If you like, try it yourself: hold a stretched rubber band against your lips to feel how it warms up, then release it quickly and feel it cool down. No rule you learned for metals explains this. It is explained by the structure of **polymers**: long chain molecules that have little in common with a metal crystal. Polymers are used for gas and water pipes, packaging, cable insulation, seals, housings, wind turbine blades and shoe soles. An engineer who applies the rules for steel to them will get the strength, the stiffness and the service temperature wrong.

## Razlaga

### Metal and polymer side by side

For metals you know the crystal lattice, dislocations, the tensile test and phase diagrams. A polymer is different already in its basic construction:

- **building block:** metal an atom, polymer a long chain (macromolecule);
- **bond within the building block:** metal metallic, polymer covalent along the chain;
- **bond between building blocks:** metal the same metallic bond, polymer weak forces and entanglement;
- **order:** metal a crystal, polymer amorphous or semi-crystalline;
- **modulus $E$:** metal $45$ to $400\,\mathrm{GPa}$, polymer $0.001$ to $4\,\mathrm{GPa}$;
- **density:** metal $1.7$ to $20\,\mathrm{g/cm^3}$, polymer $0.9$ to $2.2\,\mathrm{g/cm^3}$.

All the differences in properties come from a single one: along the chain the atoms are joined by strong covalent bonds, whereas neighbouring chains are held together only by van der Waals forces, in places by hydrogen bonds, and by the fact that the chains are entangled like spaghetti in a pot.

### The structure of the chain

**Definition.** A **polymer** is a substance made of macromolecules composed of a large number of repeating units that come from small molecules, **monomers**. The **repeating unit** is the smallest part that gives the chain when units are strung together: in polyethylene it is $-\mathrm{CH_2{-}CH_2}-$ from ethene, in PVC $-\mathrm{CH_2{-}CHCl}-$.

**Definition.** The **degree of polymerisation** $n$ is the number of repeating units in a chain. Since the chains have different lengths, the average degree of polymerisation is

$$n = \frac{M_n}{M_0},$$

where $M_0$ is the molar mass of the repeating unit and $M_n$ the number-average molar mass.

**Definition.** Let a sample contain $N_i$ chains with molar mass $M_i$; the number fraction of the chains is $x_i = N_i/\sum N_j$ and the mass fraction $w_i = N_iM_i/\sum N_jM_j$. The **number average** and the **mass average** of the molar mass are

$$M_n = \sum_i x_iM_i, \qquad M_w = \sum_i w_iM_i.$$

The **polydispersity index** is $\mathrm{PDI} = M_w/M_n$. $M_n$ is sensitive to short chains (each counts equally), $M_w$ to long ones (heavy chains have a greater weight in the average). Properties such as melt viscosity and toughness follow $M_w$ more closely.

**Theorem.** For every sample $M_w \ge M_n$; equality holds exactly when all the chains have the same molar mass.

**Proof.** From the definitions, $M_w = \dfrac{\sum N_iM_i^2}{\sum N_iM_i} = \dfrac{\sum x_iM_i^2}{M_n}$. The variance of the number distribution of the chains is $s^2 = \sum x_i(M_i - M_n)^2 = \sum x_iM_i^2 - M_n^2 \ge 0$. Hence $M_wM_n = M_n^2 + s^2 \ge M_n^2$ and $M_w = M_n + s^2/M_n \ge M_n$. Equality holds only for $s^2 = 0$, when all the $M_i$ are equal. ∎

Industrial polymers have a $\mathrm{PDI}$ from around $2$ (step-growth polymerisation at high conversion, e.g. PET and polyamides) to $10$ or more (some polyethylenes); values close to $1$ are obtained only by special processes, such as living anionic polymerisation.

**Shape of the chain** (from simple to complex):

- **linear** chains can pack closely together, which allows crystallisation (high-density polyethylene, PE-HD);
- **branched** chains with side branches pack less well, so the density is lower (low-density polyethylene, PE-LD);
- **crosslinked** chains are joined to one another in places by covalent bonds (vulcanised rubber);
- **network** polymers are a dense three-dimensional network of covalent bonds (epoxy resin).

For monomers with different side groups (propene, styrene), **tacticity** also matters: in an **isotactic** structure all the groups are on the same side of the chain, in a **syndiotactic** one they alternate, and in an **atactic** one they are random. Regular chains (isotactic polypropylene) crystallise, whereas atactic polystyrene is amorphous and therefore transparent. **Copolymers** made of two kinds of units can be statistical, alternating, block (thermoplastic elastomers) or graft (impact-resistant ABS).

### Crystallinity

In the solid state a metal is practically completely crystalline. A polymer cannot manage this: a long entangled chain cannot fold entirely into order. Polymers are therefore **amorphous** or **semi-crystalline**. In semi-crystalline polymers the chains in places fold back and forth into thin plates, **lamellae** (about $10\,\mathrm{nm}$ thick), with amorphous regions left between them; the lamellae grow radially from nuclei into spherical **spherulites**.

A crystalline region is denser than an amorphous one. From the measured density $\rho$ of a sample we can therefore calculate the mass fraction of the crystalline phase, the **degree of crystallinity**:

$$\chi = \frac{\rho_c\,(\rho - \rho_a)}{\rho\,(\rho_c - \rho_a)}.$$

**Derivation.** In a mass $m$, the mass $\chi m$ is crystalline and $(1-\chi)m$ amorphous. The volumes add up: $\dfrac{m}{\rho} = \dfrac{\chi m}{\rho_c} + \dfrac{(1-\chi)m}{\rho_a}$. We divide by $m$ and express $\chi$: $\chi\left(\dfrac{1}{\rho_a} - \dfrac{1}{\rho_c}\right) = \dfrac{1}{\rho_a} - \dfrac{1}{\rho}$, which on multiplication by $\rho\rho_a\rho_c$ gives the formula above.

Crystallinity increases the density, stiffness, strength, chemical resistance and melting point, but reduces the transparency (spherulites scatter light) and the toughness. It is higher for linear, regular chains, with slow cooling, and with stretching, which orders the chains.

:::premisli
A PET bottle is transparent, whereas an oven dish made of the same PET is opaque white. Which of them was cooled faster after shaping, and why?
---
The bottle. In fast cooling the chains have no time to fold, so they remain mostly amorphous and transparent. The oven dish is crystallised on purpose (slow cooling or heat treatment): the spherulites scatter light, so it is opaque, but it withstands a higher temperature.
:::

### Temperature: the melting point and the glass transition

A pure metal melts at a single temperature when heated. For polymers two are important:

**Definition.** The **glass transition temperature** $T_g$ is the temperature below which the chain segments in the amorphous regions are frozen (the polymer is hard and brittle like glass), while above it the segments can rotate about the bonds (the polymer is leathery or rubbery). At $T_g$ the heat capacity and the coefficient of thermal expansion change abruptly, and the modulus falls by about three orders of magnitude. The **melting point** $T_m$ is the temperature at which the crystalline regions melt; an amorphous polymer does not have one.

For many polymers $T_g$ (in kelvins) is between one half and two thirds of $T_m$. Examples: PE $T_g \approx -120\,^\circ\mathrm{C}$, $T_m \approx 135\,^\circ\mathrm{C}$ (an exception, the ratio is only about $0.4$); PP $-10$ and $165\,^\circ\mathrm{C}$; PET $75$ and $255\,^\circ\mathrm{C}$; PS (atactic) $T_g \approx 100\,^\circ\mathrm{C}$ with no melting point; PVC $T_g \approx 80\,^\circ\mathrm{C}$. At room temperature PE is above $T_g$, so it is tough and flexible; PS is below $T_g$, so it is hard and brittle like a yoghurt pot.

On heating, the modulus of an amorphous polymer passes through four stages: glassy (about $3\,\mathrm{GPa}$), the leathery transition at $T_g$, the rubbery plateau (about $1\,\mathrm{MPa}$) and viscous flow. Crosslinking removes the flow: rubber stays on the rubbery plateau until it decomposes.

### Thermoplastics, thermosets, elastomers

**Thermoplastics** consist of linear or branched chains with no covalent bonds between them. On heating, the weak forces between the chains give way and the substance softens or melts; on cooling it solidifies; the process is repeatable. They are processed by **injection moulding**, **extrusion** (pipes, films, profiles) and **blow moulding** (bottles), and waste is recycled by melting. Examples: PE, PP, PVC, PS, PET, polyamides (PA), polycarbonate (PC).

**Thermosets** (thermosetting resins) are densely crosslinked networks. The network is created by a chemical reaction (curing) during shaping, often with heating or the addition of a hardener. On reheating they do not soften but decompose at a high temperature, because covalent bonds would have to break. They are stiff, dimensionally stable and more heat-resistant, but brittle, and they cannot be remelted. Examples: epoxy resins, phenol-formaldehyde resins (Bakelite), melamine resins, unsaturated polyesters.

**Elastomers** are lightly crosslinked polymers above $T_g$. The chains between crosslinks are long and mobile, so the substance can be stretched reversibly by several hundred per cent, while the crosslinks prevent the chains from sliding permanently. Examples: natural rubber (vulcanised with sulfur), SBR in tyres, silicones, EPDM. Instead of covalent crosslinks, **thermoplastic elastomers** use hard blocks of a copolymer that melt on heating, so they can be injection-moulded like thermoplastics.

### Mechanical properties

You know the tensile test from metals. For polymers the same test shows three types of curve:

- **brittle** (PS, thermosets below $T_g$): almost linear up to fracture at a few per cent strain;
- **ductile thermoplastics** (PE, PP, PA): a yield point, then a **neck** that spreads along the whole test piece (**cold drawing**); in the neck the chains align along the direction of the pull and the material strengthens, and the strain can be several hundred per cent;
- **elastomers**: a low modulus, a large recoverable strain, no pronounced yield point.

The decisive difference from metals: the properties of polymers depend strongly on the **temperature** and the **rate** of loading. A polymer is **viscoelastic**: under a constant load it slowly goes on deforming (**creep**), and at a constant deformation the stress slowly falls (**relaxation**). In steel, creep matters only above a few hundred degrees, but in a plastic pipe it matters already at room temperature. That is why plastic pressure pipes are designed for their strength after $50$ years, not for their short-term tensile strength.

**Entropic elasticity.** Stretching steel moves atoms apart from their equilibrium positions and increases the internal energy. Stretching rubber merely straightens the chains: a coiled chain has incomparably more possible shapes than a straightened one, so it has a higher entropy. The force that pulls the band back is a consequence of the tendency towards higher entropy, not of the bond energy. For an ideal crosslinked elastomer, the theory of rubber elasticity gives the shear modulus

$$G = \frac{\rho RT}{M_c},$$

where $M_c$ is the average molar mass of the chain between two crosslinks; for small deformations $E = 3G$. At an extension ratio of $\lambda = L/L_0$ the stress with respect to the initial cross-section is $\sigma = G\,(\lambda - 1/\lambda^2)$.

:::premisli
Use the equation for $G$ to explain the puzzle from the introduction: why does a stretched rubber band shrink on heating?
---
$G$ is proportional to the temperature $T$. When we heat the band, the force at the same length increases; since the weight stays the same, the band shrinks until the force equals the weight. Thermal motion coils the chains more and increases their entropy. Steel does not show this effect, because its elasticity comes from energy.
:::

**Other properties.** Polymers are good electrical and thermal insulators (thermal conductivity about $0.2\,\mathrm{W/(m\,K)}$), their thermal expansion is about ten times that of steel, and they are chemically resistant, but they are degraded by UV light, by oxygen at elevated temperature and by some solvents; most of them burn. The properties are tailored with **additives**: plasticisers (PVC for cables), UV stabilisers, fillers and fibres (glass fibres in PA).

## Rešeni primeri

### Example 1 (easier)

A pipe manufacturer buys polyethylene with a number-average molar mass of $140\,000\,\mathrm{g/mol}$. What is the average degree of polymerisation? How many repeating units does an average PVC chain with $M_n = 100\,000\,\mathrm{g/mol}$ have? Molar masses: $\mathrm{C}$ $12.011\,\mathrm{g/mol}$; $\mathrm{H}$ $1.008\,\mathrm{g/mol}$; $\mathrm{Cl}$ $35.45\,\mathrm{g/mol}$.

**Podatki:** $M_n(\mathrm{PE}) = 140\,000\,\mathrm{g/mol}$, $M_n(\mathrm{PVC}) = 100\,000\,\mathrm{g/mol}$, repeating units $\mathrm{C_2H_4}$ and $\mathrm{C_2H_3Cl}$, $M(\mathrm{C}) = 12.011\,\mathrm{g/mol}$, $M(\mathrm{H}) = 1.008\,\mathrm{g/mol}$, $M(\mathrm{Cl}) = 35.45\,\mathrm{g/mol}$
**Iščemo:** the degrees of polymerisation $n_\mathrm{PE}$ and $n_\mathrm{PVC}$

:::formula
$n = \dfrac{M_n}{M_0}$
:::

**Rešitev:**

1. The repeating unit of PE is $\mathrm{C_2H_4}$: $M_0 = 2 \cdot 12.011 + 4 \cdot 1.008 = 28.054\,\mathrm{g/mol}$.
2. $n_\mathrm{PE} = 140\,000/28.054 \approx 4990$.
3. The PVC unit is $\mathrm{C_2H_3Cl}$: $M_0 = 2 \cdot 12.011 + 3 \cdot 1.008 + 35.45 = 62.496\,\mathrm{g/mol}$.
4. $n_\mathrm{PVC} = 100\,000/62.496 \approx 1600$.
5. Answer: an average PE chain has about $5000$ units (about $10\,000$ carbon atoms), a PVC chain about $1600$ units. Since the PVC unit is heavier, the chain has fewer units at a similar molar mass.

### Example 2

We take a sample of PE from a reactor and separate it by chromatography into three fractions: $30\,\mathrm{g}$ with $M = 20\,000\,\mathrm{g/mol}$, $50\,\mathrm{g}$ with $M = 50\,000\,\mathrm{g/mol}$ and $20\,\mathrm{g}$ with $M = 100\,000\,\mathrm{g/mol}$. Calculate $M_n$, $M_w$ and $\mathrm{PDI}$.

**Podatki:** $m_1 = 30\,\mathrm{g}$, $M_1 = 20\,000\,\mathrm{g/mol}$; $m_2 = 50\,\mathrm{g}$, $M_2 = 50\,000\,\mathrm{g/mol}$; $m_3 = 20\,\mathrm{g}$, $M_3 = 100\,000\,\mathrm{g/mol}$
**Iščemo:** $M_n$, $M_w$, $\mathrm{PDI}$

:::formula
$n_i = \dfrac{m_i}{M_i}$, $M_n = \dfrac{\sum m_i}{\sum n_i}$, $M_w = \dfrac{\sum m_iM_i}{\sum m_i}$, $\mathrm{PDI} = \dfrac{M_w}{M_n}$
:::

**Rešitev:**

1. The masses of the fractions are given, so for $M_n$ we first calculate the amounts of chains: $n_1 = 30/20\,000\,\mathrm{mol} = 0.0015\,\mathrm{mol}$, $n_2 = 50/50\,000\,\mathrm{mol} = 0.0010\,\mathrm{mol}$, $n_3 = 20/100\,000\,\mathrm{mol} = 0.0002\,\mathrm{mol}$.
2. Altogether there are $0.0027\,\mathrm{mol}$ of chains in $100\,\mathrm{g}$: $M_n = 100/0.0027\,\mathrm{g/mol} \approx 37\,000\,\mathrm{g/mol}$.
3. The mass fractions are $0.30$; $0.50$ and $0.20$: $M_w = 0.30 \cdot 20\,000 + 0.50 \cdot 50\,000 + 0.20 \cdot 100\,000 = 51\,000\,\mathrm{g/mol}$.
4. $\mathrm{PDI} = 51\,000/37\,037 \approx 1.38$.
5. Answer: $M_n \approx 37\,000\,\mathrm{g/mol}$, $M_w = 51\,000\,\mathrm{g/mol}$, $\mathrm{PDI} \approx 1.38$. The number average is lower because more than half of the chains are the shortest ones (the number fraction of chains in the first fraction is $0.0015/0.0027 \approx 0.56$).

### Example 3 (harder)

A factory extrudes PE-HD pressure pipes with an outer diameter of $110\,\mathrm{mm}$ and a wall thickness of $10\,\mathrm{mm}$. The measured density of a sample is $0.955\,\mathrm{g/cm^3}$. The density of completely crystalline PE is $1.00\,\mathrm{g/cm^3}$, of amorphous PE $0.855\,\mathrm{g/cm^3}$.
a) Calculate the degree of crystallinity and the mass of the crystalline phase in one metre of pipe.
b) After heat treatment (slow cooling) the density increases to $0.965\,\mathrm{g/cm^3}$. What is the new crystallinity?
c) For comparison: a PE-LD film has a density of $0.920\,\mathrm{g/cm^3}$. Calculate its crystallinity and explain why PE-LD is not suitable for pressure pipes.

**Podatki:** $D = 0.110\,\mathrm{m}$, $t = 0.010\,\mathrm{m}$, $L = 1.0\,\mathrm{m}$, $\rho = 0.955\,\mathrm{g/cm^3}$, $\rho' = 0.965\,\mathrm{g/cm^3}$, $\rho_\mathrm{LD} = 0.920\,\mathrm{g/cm^3}$, $\rho_c = 1.00\,\mathrm{g/cm^3}$, $\rho_a = 0.855\,\mathrm{g/cm^3}$
**Iščemo:** $\chi$, the mass of the crystalline phase $m_c$, $\chi'$, $\chi_\mathrm{LD}$

:::formula
$\chi = \dfrac{\rho_c(\rho - \rho_a)}{\rho(\rho_c - \rho_a)}$, $V = \dfrac{\pi}{4}(D^2 - d^2)L$ with $d = D - 2t$, $m = \rho V$, $m_c = \chi m$
:::

**Rešitev:**

1. a) $\chi = \dfrac{1.00 \cdot (0.955 - 0.855)}{0.955 \cdot (1.00 - 0.855)} = \dfrac{0.100}{0.1385} \approx 0.722$.
2. The inner diameter is $d = 0.110 - 2 \cdot 0.010 = 0.090\,\mathrm{m}$. Volume of the wall per metre: $V = \tfrac{\pi}{4}(0.110^2 - 0.090^2) \cdot 1.0\,\mathrm{m^3} \approx 3.14 \cdot 10^{-3}\,\mathrm{m^3}$.
3. Mass: $m = 955\,\mathrm{kg/m^3} \cdot 3.14 \cdot 10^{-3}\,\mathrm{m^3} \approx 3.00\,\mathrm{kg}$; crystalline phase $m_c = 0.722 \cdot 3.00\,\mathrm{kg} \approx 2.17\,\mathrm{kg}$.
4. b) $\chi' = \dfrac{1.00 \cdot (0.965 - 0.855)}{0.965 \cdot 0.145} = \dfrac{0.110}{0.1399} \approx 0.786$. Slow cooling gave the chains time to fold into lamellae.
5. c) $\chi_\mathrm{LD} = \dfrac{1.00 \cdot (0.920 - 0.855)}{0.920 \cdot 0.145} = \dfrac{0.065}{0.1334} \approx 0.487$.
6. PE-LD has branched chains that pack poorly, so its crystallinity is only about one half. At room temperature it is above $T_g$, so the amorphous phase contributes little to the stiffness: less crystalline phase means a lower modulus, a lower yield strength, a lower melting point and faster creep under pressure.
7. Answer: the pipe has $\chi \approx 72\,\%$ and about $2.2\,\mathrm{kg}$ of crystalline phase per metre; after heat treatment $\chi \approx 79\,\%$. PE-LD has only $\chi \approx 49\,\%$, so it is too soft and would creep too quickly under constant pressure; it is suitable for films, where flexibility is an advantage.

### Example 4: your turn

A rubber seal made of crosslinked natural rubber has a modulus of $E = 1.5\,\mathrm{MPa}$ and a density of $920\,\mathrm{kg/m^3}$ at $300\,\mathrm{K}$. What is the average molar mass of the chain between crosslinks?

**Podatki:** $E = 1.5 \cdot 10^6\,\mathrm{Pa}$, $T = 300\,\mathrm{K}$, $\rho = 920\,\mathrm{kg/m^3}$, $R = 8.314\,\mathrm{J/(mol\,K)}$
**Iščemo:** $M_c$

:::formula
$E = 3G = \dfrac{3\rho RT}{M_c}$, so $M_c = \dfrac{3\rho RT}{E}$
:::

**Rešitev:**

1. The formula holds for an ideal elastomer above $T_g$ at a small deformation; natural rubber has $T_g \approx -70\,^\circ\mathrm{C}$, so the condition is met.
2. Numerator: $3 \cdot 920 \cdot 8.314 \cdot 300 \approx 6.88 \cdot 10^6$ (in $\mathrm{J/m^3}$, which is $\mathrm{Pa}$, times $\mathrm{kg/mol}$).
3. Your turn: divide by $E$ and calculate how many repeating isoprene units ($68.1\,\mathrm{g/mol}$) there are between two crosslinks.

:::premisli
What are $M_c$ and the number of units between crosslinks?
---
$M_c = 6.88 \cdot 10^6/1.5 \cdot 10^6\,\mathrm{kg/mol} \approx 4.59\,\mathrm{kg/mol} = 4590\,\mathrm{g/mol}$, which is about $4590/68.1 \approx 67$ isoprene units. Denser crosslinking (a smaller $M_c$) would give a harder seal, but a less stretchable one.
:::

## Pogoste napake

- **A single modulus and a single strength for a polymer.** “PE has $E = 1\,\mathrm{GPa}$” is true only at a particular temperature and rate. The same pipe is stiffer in winter than in summer, and it creeps under a constant load. When designing, use data for the actual temperature and time.
- **The glass transition is the melting point.** Nothing melts at $T_g$; the frozen segments of the amorphous regions merely become mobile. An amorphous polymer has no melting point, a semi-crystalline one has both $T_g$ and $T_m$.
- **A thermoset softens if you heat it enough.** A thermoset is one single crosslinked network of covalent bonds; on heating it decomposes, it does not melt. It therefore cannot be recycled by melting.
- **Confusing $M_n$ and $M_w$.** For fractions given by mass, $M_n$ is not the mass average: first calculate the amounts of chains $m_i/M_i$. $M_w \ge M_n$ always holds; a result $\mathrm{PDI} < 1$ is a mistake in the calculation.
- **Crystallinity as a volume fraction from linear interpolation.** $(\rho - \rho_a)/(\rho_c - \rho_a)$ is the volume fraction; the mass fraction has the additional factor $\rho_c/\rho$. The difference is a few percentage points, but it counts in an exam.
- **Rubber elasticity as in steel.** Under load, rubber shrinks on heating, because its force is entropic and increases with $T$. The rules for metals (thermal expansion, energetic elasticity) do not apply here.

## Povzetek

- Polymer: chains of repeating units; covalent bonds along the chain, weak forces and entanglement between the chains.
- $n = M_n/M_0$; $M_n = \sum x_iM_i$, $M_w = \sum w_iM_i$, $M_w \ge M_n$, $\mathrm{PDI} = M_w/M_n$.
- Architecture: linear, branched, crosslinked, network; tacticity and copolymers.
- Amorphous or semi-crystalline (lamellae, spherulites); $\chi = \rho_c(\rho - \rho_a)/[\rho(\rho_c - \rho_a)]$.
- $T_g$: freezing of the segments of the amorphous phase; $T_m$: melting of the crystals; brittle below $T_g$, tough or rubbery above $T_g$.
- Thermoplastics (linear, can be remelted), thermosets (densely crosslinked, decompose), elastomers (lightly crosslinked, above $T_g$).
- Viscoelasticity: creep and relaxation already at room temperature; entropic elasticity of rubber $G = \rho RT/M_c$.

## Za izpit

You must be able to explain:

- the definitions of repeating unit, degree of polymerisation, $M_n$, $M_w$ and $\mathrm{PDI}$, and the proof that $M_w \ge M_n$;
- the types of chain architecture, tacticity and their effect on crystallinity;
- the derivation of the formula for the degree of crystallinity from the density;
- the definitions of $T_g$ and $T_m$, and how the modulus of an amorphous polymer changes with temperature;
- the differences between thermoplastics, thermosets and elastomers (structure, behaviour on heating, processing, examples);
- the cause of viscoelasticity and of entropic elasticity, and the relation $G = \rho RT/M_c$.

### Problem 1

A band of crosslinked natural rubber with density $920\,\mathrm{kg/m^3}$ has an average molar mass of the chain between crosslinks of $5.0\,\mathrm{kg/mol}$ and an initial cross-section of $4.0\,\mathrm{mm^2}$. a) Calculate the shear modulus and the tensile modulus at $20\,^\circ\mathrm{C}$. b) What force is needed to stretch the band to twice its length? c) What is the force at the same length at $60\,^\circ\mathrm{C}$? d) A steel wire of length $1.0\,\mathrm{m}$ (coefficient of thermal expansion $12 \cdot 10^{-6}\,\mathrm{K^{-1}}$) lengthens during this heating. By how much? Compare the behaviour of the two.

**Rešitev:**

1. a) $T = 293.15\,\mathrm{K}$: $G = \rho RT/M_c = 920 \cdot 8.314 \cdot 293.15/5.0\,\mathrm{Pa} \approx 4.48 \cdot 10^5\,\mathrm{Pa}$; $E = 3G \approx 1.35\,\mathrm{MPa}$, about $156\,000$ times less than steel.
2. b) At $\lambda = 2.0$: $\lambda - 1/\lambda^2 = 2.0 - 0.25 = 1.75$; $\sigma = 4.48 \cdot 10^5 \cdot 1.75\,\mathrm{Pa} \approx 7.84 \cdot 10^5\,\mathrm{Pa}$ (with the unrounded $G$ we get $7.85 \cdot 10^5\,\mathrm{Pa}$).
3. The stress is given with respect to the initial cross-section, so $F = \sigma S_0 = 7.85 \cdot 10^5\,\mathrm{Pa} \cdot 4.0 \cdot 10^{-6}\,\mathrm{m^2} \approx 3.14\,\mathrm{N}$. The linear Hooke's law ($E\varepsilon = 1.35\,\mathrm{MPa} \cdot 1.0$) would wrongly give a larger force, because it does not hold for large strains.
4. c) $G$ is proportional to $T$: $F_{60} = 3.14\,\mathrm{N} \cdot 333.15/293.15 \approx 3.57\,\mathrm{N}$, about $14\,\%$ more.
5. d) $\Delta L = \alpha L\Delta T = 12 \cdot 10^{-6} \cdot 1.0 \cdot 40\,\mathrm{m} = 4.8 \cdot 10^{-4}\,\mathrm{m} = 0.48\,\mathrm{mm}$.
6. Answer: $G \approx 0.45\,\mathrm{MPa}$, $E \approx 1.35\,\mathrm{MPa}$; for twice the length we need about $3.1\,\mathrm{N}$, and at $60\,^\circ\mathrm{C}$ it is $3.6\,\mathrm{N}$. On heating the steel lengthens by $0.48\,\mathrm{mm}$, whereas the stretched rubber would shrink under a constant force, because its force comes from entropy and increases with temperature.

### Problem 2

Define the number-average and the mass-average molar mass precisely. Prove that $M_w \ge M_n$ and say when equality holds. Decide, with reasons, whether mixing two samples with the same $M_n$ can give a mixture with a different $M_n$ or a different $\mathrm{PDI}$.

**Rešitev:**

1. For $N_i$ chains with molar mass $M_i$: $M_n = \sum N_iM_i/\sum N_i$ (the mass of the sample divided by the number of chains), $M_w = \sum N_iM_i^2/\sum N_iM_i$ (the average weighted by mass).
2. With the fractions $x_i$ we have $M_w = \sum x_iM_i^2/M_n$; the variance is $s^2 = \sum x_iM_i^2 - M_n^2 \ge 0$, so $M_w = M_n + s^2/M_n \ge M_n$.
3. Equality holds exactly for $s^2 = 0$, when all the chains have the same molar mass (a monodisperse sample).
4. A mixture of samples with the same $M_n$: the total mass divided by the total number of chains is again $M_n$, because each sample contributed a mass of $M_n$ per chain. $M_n$ does not change.
5. The $\mathrm{PDI}$, however, can change: a mixture of a narrow sample with $\mathrm{PDI} \approx 1$ and a broad sample has a variance that is a weighted average of the variances, so the $\mathrm{PDI}$ of the mixture lies between the two. If the $M_n$ of the samples differ, the spread between the averages is added to the variance, so the distribution of the mixture is broader than it would be from the samples alone.

### Problem 3

Explain the difference between thermoplastics, thermosets and elastomers at the level of chain structure. For each group state what happens on heating, how it is processed, and two examples. Explain why a thermoset is suitable for the housing of a switch in electrical wiring, a thermoplastic for a bottle and an elastomer for a seal.

**Rešitev:**

1. Thermoplastics: linear or branched chains with only weak forces between them; on heating they soften (amorphous ones above $T_g$) or melt (crystalline ones at $T_m$), and the process is repeatable; injection moulding, extrusion, blow moulding; PE, PET.
2. Thermosets: a dense three-dimensional network of covalent bonds formed by curing; on heating they do not soften but decompose; they are shaped during curing (compression moulding, casting, laminating); epoxy, phenol-formaldehyde.
3. Elastomers: sparse covalent crosslinks, long mobile chains above $T_g$; on heating they stay rubbery until they decompose; vulcanisation in a mould; natural rubber, silicone.
4. Switch housing: in a short circuit or when there is a spark it must not soften and flow; a thermoset is thermally and dimensionally stable and a good insulator.
5. Bottle: we need fast and cheap shaping by blow moulding and recycling by melting; only a thermoplastic makes this possible.
6. Seal: it must deform reversibly and seal against uneven surfaces; an elastomer makes this possible, because the crosslinks prevent permanent flow while the mobile chains allow a large recoverable strain.

## Drugače: Na sliki

Four chain architectures:

:::risba skica
opis: Four diagrams of chains, from top to bottom. Linear: a single zigzag chain without branches. Branched: a main chain with two short side branches. Crosslinked: three chains, with neighbouring ones joined in places by a covalent bond (four crosslinks, marked with dots). Network: a dense network with a junction every few atoms.
območje: 0; 0 .. 16; 12
napis: 0,3; 11 | linear | desno
črta: 5; 11,15 -> 5,5; 10,85 -> 6; 11,15 -> 6,5; 10,85 -> 7; 11,15 -> 7,5; 10,85 -> 8; 11,15 -> 8,5; 10,85 -> 9; 11,15 -> 9,5; 10,85 -> 10; 11,15 -> 10,5; 10,85 -> 11; 11,15 -> 11,5; 10,85 -> 12; 11,15 -> 12,5; 10,85 -> 13; 11,15 -> 13,5; 10,85 -> 14; 11,15 -> 14,5; 10,85 -> 15; 11,15 | modra
napis: 0,3; 9 | branched | desno
črta: 5; 9,15 -> 5,5; 8,85 -> 6; 9,15 -> 6,5; 8,85 -> 7; 9,15 -> 7,5; 8,85 -> 8; 9,15 -> 8,5; 8,85 -> 9; 9,15 -> 9,5; 8,85 -> 10; 9,15 -> 10,5; 8,85 -> 11; 9,15 -> 11,5; 8,85 -> 12; 9,15 -> 12,5; 8,85 -> 13; 9,15 -> 13,5; 8,85 -> 14; 9,15 -> 14,5; 8,85 -> 15; 9,15 | modra
črta: 7,5; 8,85 -> 7,9; 8,4 -> 8,4; 8,5 -> 8,8; 8,05 -> 9,3; 8,15 | modra
črta: 11,5; 8,85 -> 11,9; 8,4 -> 12,4; 8,5 -> 12,8; 8,05 -> 13,3; 8,15 | modra
napis: 0,3; 5,6 | crosslinked | desno
črta: 5; 6,85 -> 5,5; 6,55 -> 6; 6,85 -> 6,5; 6,55 -> 7; 6,85 -> 7,5; 6,55 -> 8; 6,85 -> 8,5; 6,55 -> 9; 6,85 -> 9,5; 6,55 -> 10; 6,85 -> 10,5; 6,55 -> 11; 6,85 -> 11,5; 6,55 -> 12; 6,85 -> 12,5; 6,55 -> 13; 6,85 -> 13,5; 6,55 -> 14; 6,85 -> 14,5; 6,55 -> 15; 6,85 | modra
črta: 5; 5,45 -> 5,5; 5,75 -> 6; 5,45 -> 6,5; 5,75 -> 7; 5,45 -> 7,5; 5,75 -> 8; 5,45 -> 8,5; 5,75 -> 9; 5,45 -> 9,5; 5,75 -> 10; 5,45 -> 10,5; 5,75 -> 11; 5,45 -> 11,5; 5,75 -> 12; 5,45 -> 12,5; 5,75 -> 13; 5,45 -> 13,5; 5,75 -> 14; 5,45 -> 14,5; 5,75 -> 15; 5,45 | modra
črta: 5; 4,65 -> 5,5; 4,35 -> 6; 4,65 -> 6,5; 4,35 -> 7; 4,65 -> 7,5; 4,35 -> 8; 4,65 -> 8,5; 4,35 -> 9; 4,65 -> 9,5; 4,35 -> 10; 4,65 -> 10,5; 4,35 -> 11; 4,65 -> 11,5; 4,35 -> 12; 4,65 -> 12,5; 4,35 -> 13; 4,65 -> 13,5; 4,35 -> 14; 4,65 -> 14,5; 4,35 -> 15; 4,65 | modra
črta: 7,5; 6,55 -> 7,5; 5,75 | oranžna debelo
točka: 7,5; 6,55
točka: 7,5; 5,75
črta: 12,5; 6,55 -> 12,5; 5,75 | oranžna debelo
točka: 12,5; 6,55
točka: 12,5; 5,75
črta: 9; 5,45 -> 9; 4,65 | oranžna debelo
točka: 9; 5,45
točka: 9; 4,65
črta: 14; 5,45 -> 14; 4,65 | oranžna debelo
točka: 14; 5,45
točka: 14; 4,65
napis: 0,3; 1,75 | network | desno
črta: 5; 0,7 -> 15; 0,7 | modra
črta: 5; 1,4 -> 15; 1,4 | modra
črta: 5; 2,1 -> 15; 2,1 | modra
črta: 5; 2,8 -> 15; 2,8 | modra
črta: 5,5; 0,7 -> 5,5; 2,8 | oranžna
črta: 6,5; 0,7 -> 6,5; 2,8 | oranžna
črta: 7,5; 0,7 -> 7,5; 2,8 | oranžna
črta: 8,5; 0,7 -> 8,5; 2,8 | oranžna
črta: 9,5; 0,7 -> 9,5; 2,8 | oranžna
črta: 10,5; 0,7 -> 10,5; 2,8 | oranžna
črta: 11,5; 0,7 -> 11,5; 2,8 | oranžna
črta: 12,5; 0,7 -> 12,5; 2,8 | oranžna
črta: 13,5; 0,7 -> 13,5; 2,8 | oranžna
črta: 14,5; 0,7 -> 14,5; 2,8 | oranžna
podnapis: The orange lines are covalent bonds between chains (crosslinks)
:::

Modulus of an amorphous polymer on heating (logarithmic axis):

:::risba graf
opis: Graph of the modulus E of an amorphous polymer as a function of temperature T, with a logarithmic vertical axis. At low temperature there is a glassy region with a modulus of about 3 GPa. At the glass transition temperature the modulus falls steeply by about three orders of magnitude to the rubbery plateau at about 1 MPa. At a still higher temperature the curve of a thermoplastic falls steeply into viscous flow. The dashed horizontal line shows a crosslinked polymer, which stays on the plateau.
x: 0 .. 10 | 1 | T
y: 3 .. 10 | 1 | log E
oznake: ne
oznakax: 3 | T_g
oznakay: 9,5 | 3 GPa
oznakay: 6 | 1 MPa
f: 9.5 - 1.75*(1 + tanh((x-3)/0.35)) - 0.35*ln(1 + exp((x-8)/0.25)) | modra debelo
črta: 3; 3 -> 3; 10 | črtkano siva
črta: 7; 6 -> 10; 6 | črtkano oranžna
napis: 1,3; 9,5 | glassy | pod
napis: 5,5; 6 | rubbery plateau | nad
napis: 9,2; 4,6 | flow | desno
napis: 8,9; 6 | crosslinked | nad | oranžna
:::

A crosslinked polymer (elastomer) stays on the horizontal rubbery part, a thermoplastic descends into flow at a higher temperature, and for a thermoset even the rubbery part is very high, because dense bonds hold it.

## Drugače: Uporaba v stroki

**Water and gas pipes.** PE-HD pipes (PE 100) are designed according to the **minimum required strength** after $50$ years at $20\,^\circ\mathrm{C}$, which is determined by creep tests at several temperatures and extrapolation. The permitted pressure in the pipe is therefore considerably lower than the short-term tensile strength would suggest.

**Injection moulding and moulds.** On cooling, semi-crystalline thermoplastics shrink more (PP, PA about $1$ to $2\,\%$) than amorphous ones (PS, PC about $0.5\,\%$), so the moulds for them must be larger. The cooling rate in the mould determines the crystallinity and hence the stiffness of the product.

**Composite structures.** Wind turbine blades, aircraft parts and boats are made of epoxy or polyester resin with glass or carbon fibres. The thermoset matrix holds the fibres and transfers the load to them; the service temperature must be well below the $T_g$ of the cured resin, which is checked by differential scanning calorimetry (DSC).

**Recycling.** Thermoplastics are recycled mechanically by remelting, during which the chains partly break and $M_w$ falls. Thermosets and vulcanised rubber cannot be reprocessed by melting; they are ground into filler or broken down chemically, which is an important challenge for industry.

## Drugače: Bolj natančno

**Time–temperature superposition.** In viscoelastic polymers a higher temperature has a similar effect to a longer loading time. By shifting the modulus curves at different temperatures along the logarithmic time axis we assemble them into a single master curve. The shift factor above $T_g$ is described by the Williams–Landel–Ferry equation. In this way short tests at higher temperatures let us predict the behaviour over decades.

**Dependence of $T_g$ on molar mass.** Chain ends have more free volume, so short chains lower $T_g$: the Flory–Fox relation $T_g = T_{g,\infty} - K/M_n$ holds. Plasticisers act in a similar way: small molecules between the chains increase the mobility, so soft PVC has a $T_g$ below room temperature.

**Step-growth polymerisation.** In the reaction of two kinds of functional groups (polyesters, polyamides), the Carothers equation relates the average degree of polymerisation to the conversion $p$: $\bar{X}_n = 1/(1 - p)$. For chains with an average of $100$ units, $99\,\%$ of the groups must react, so the monomers must be very pure and in an exact ratio.

## Preveri se

? Which statement about the glass transition temperature $T_g$ is correct?
- At $T_g$ the crystalline regions of the polymer melt.
~ Crystals melt at the melting point $T_m$, which is higher than $T_g$. At $T_g$ only the mobility of the segments in the amorphous phase changes.
+ At $T_g$ the chain segments in the amorphous regions become mobile and the modulus falls sharply.
- A completely crystalline polymer has a more pronounced $T_g$ than an amorphous one.
~ The glass transition is a property of the amorphous phase; more crystallinity means a weaker transition, and a completely crystalline polymer would not have one.
> Below $T_g$ the segments are frozen and the polymer is glassy; above it they can rotate about the bonds, and the modulus falls by about three orders of magnitude.

? The repeating unit of polypropylene has a molar mass of $42.08\,\mathrm{g/mol}$. What is the degree of polymerisation of a sample with $M_n = 210\,000\,\mathrm{g/mol}$?
- about $8.8 \cdot 10^6$
~ You multiplied the molar mass by the mass of the unit instead of dividing. The degree of polymerisation is the number of units: $M_n/M_0$.
+ about $5000$
- about $2500$
~ You also divided by $2$, as if the repeating unit were two propene molecules ($84\,\mathrm{g/mol}$). The repeating unit of PP is one propene unit, $-\mathrm{CH_2{-}CH(CH_3)}-$ with $42.08\,\mathrm{g/mol}$.
> $n = M_n/M_0 = 210\,000/42.08 \approx 4990$, that is, about $5000$ units.

? A student calculates the crystallinity of PE with density $0.940\,\mathrm{g/cm^3}$ ($\rho_c = 1.00$, $\rho_a = 0.855\,\mathrm{g/cm^3}$): (1) $\rho - \rho_a = 0.085$; (2) $\rho_c - \rho_a = 0.145$; (3) $\chi = 0.085/0.145 = 0.586$; (4) the crystallinity is $58.6\,\%$. Where is the mistake?
- in step (1)
~ The difference $0.940 - 0.855 = 0.085$ is correct.
- in step (2)
~ The difference $1.00 - 0.855 = 0.145$ is correct.
+ in step (3)
> The ratio of the differences is the volume fraction. The mass fraction has the additional factor $\rho_c/\rho$: $\chi = 1.00 \cdot 0.085/(0.940 \cdot 0.145) \approx 0.624$, that is, $62.4\,\%$.

? Compare epoxy resin and polyethylene on heating to $200\,^\circ\mathrm{C}$. What happens?
- Both melt, because all polymers are liquid at a high temperature.
~ Thermosets do not melt: the covalent network prevents the chains from sliding past one another.
- The epoxy melts at a lower temperature, because it is more brittle.
~ Brittleness at room temperature has nothing to do with melting. Epoxy is brittle because it is densely crosslinked, and that is precisely why it does not melt.
+ The PE melts and can be reshaped; the epoxy stays solid and decomposes at an even higher temperature.
> PE is a thermoplastic made of linear chains with weak forces between them (melting point about $135\,^\circ\mathrm{C}$). Epoxy is a thermoset with a dense network of covalent bonds that does not soften on heating but decomposes.

? A plastic shelf made of PP in a warm warehouse sags noticeably after a few months under the constant weight of boxes, although the stress in it was far below the yield strength. What happened?
- The shelf was overloaded and flowed plastically, like steel above its yield strength.
~ The stress was below the yield strength; in steel at room temperature the deformation would be elastic and constant. In a polymer the deformation grows with time.
+ The polymer crept: under a constant load a viscoelastic material goes on deforming with time, and heat speeds this up.
- At room temperature PP is below $T_g$ and therefore brittle, so it broke and sagged.
~ PP has $T_g \approx -10\,^\circ\mathrm{C}$, so at room temperature it is above it. Brittleness would cause fracture, not slow sagging.
> In polymers creep matters already at room temperature, and it speeds up at a higher temperature. Polymer parts are therefore designed using creep data for the intended service time.

:::simboli
n | degree of polymerisation | n = \frac{M_n}{M_0} | – | number of repeating units
M_n | number-average molar mass | M_n = \sum_i x_iM_i | g/mol
M_w | mass-average molar mass | M_w = \sum_i w_iM_i | g/mol | always $M_w \ge M_n$
M_0 | molar mass of the repeating unit | | g/mol
M_i | molar mass of chains of type $i$ | | g/mol
x_i | number fraction of the chains | x_i = \frac{N_i}{\sum N_j} | –
w_i | mass fraction of the chains | w_i = \frac{N_iM_i}{\sum N_jM_j} | –
N_i | number of chains with molar mass $M_i$ | | –
i | label of the type of chain | | –
s | standard deviation of the molar mass | | g/mol
\mathrm{PDI} | polydispersity index | \mathrm{PDI} = \frac{M_w}{M_n} | – | at least 1
m_i | mass of a fraction | | g
n_i | amount of chains in a fraction | n_i = \frac{m_i}{M_i} | mol
\chi | degree of crystallinity (mass fraction) | \chi = \frac{\rho_c(\rho - \rho_a)}{\rho(\rho_c - \rho_a)} | –
\rho | density of the sample | | g/cm^3 | in $G = \rho RT/M_c$ in kg/m³
\rho_c | density of the completely crystalline polymer | | g/cm^3
\rho_a | density of the completely amorphous polymer | | g/cm^3
m | mass | m = \rho V | kg
m_c | mass of the crystalline phase | m_c = \chi m | kg
V | volume of the pipe wall | V = \frac{\pi}{4}(D^2 - d^2)L | m^3
D | outer diameter of the pipe | | m
d | inner diameter of the pipe | d = D - 2t | m
t | wall thickness | | m
L | length | | m
T_g | glass transition temperature | | K
T_m | melting point | | K
T | temperature | | K
G | shear modulus of the elastomer | G = \frac{\rho RT}{M_c} | Pa
E | tensile (Young's) modulus | E = 3G | Pa | elastomer, small deformations
M_c | molar mass of the chain between crosslinks | M_c = \frac{3\rho RT}{E} | kg/mol
R | molar gas constant | | J/(mol\,K) | 8{,}314
\lambda | extension ratio (ratio of lengths) | \lambda = \frac{L}{L_0} | –
L_0 | initial length | | m
\sigma | stress with respect to the initial cross-section | \sigma = G\,(\lambda - 1/\lambda^2) | Pa
:::
