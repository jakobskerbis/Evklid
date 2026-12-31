---
izvirnik: 3a44799c8c0b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

“Just fix the copper gutter with galvanised steel screws,” advises a fellow student who helps a roofing plumber during the holidays. “Copper is durable, zinc is too, together they'll last even longer. Rust is just ordinary chemistry with oxygen, the metals don't care about each other.”

After two rainy winters the screw heads are eaten away and the gutter sags. The fellow student was wrong on two points. Corrosion in moisture is not just a reaction with oxygen but an **electrochemical process** with a flow of electrons. And two different metals in contact “care” about each other very much: one of them starts to sacrifice itself.

Once you understand how this tiny “battery” of two metals and water works, you can tell which metal in a pair corrodes, how much metal the current carries away, and which **type of corrosion** threatens a joint. Corrosion damage is estimated at several per cent of gross domestic product. Much of it could be prevented by the right choice of material and joint.

## Razlaga

We will put corrosion together from building blocks. Check each one with a single question.

**Building block 1: the metal gives up electrons.** An iron atom at the surface passes into the water as an ion and leaves two electrons in the metal:

$$\mathrm{Fe} \rightarrow \mathrm{Fe^{2+}} + 2e^-$$

This is **oxidation**. The place where it happens is called the **anode**. The metal at the anode dissolves, and that is corrosion.

*Preveri:* How do we write the oxidation of aluminium? (Odgovor: $\mathrm{Al} \rightarrow \mathrm{Al^{3+}} + 3e^-$.)

**Building block 2: the electrons have to go somewhere.** The metal cannot accumulate electrons, so another reaction uses them up. This is **reduction** at the **cathode**. In neutral or alkaline water with dissolved oxygen the reaction is

$$\mathrm{O_2} + 2\mathrm{H_2O} + 4e^- \rightarrow 4\,\mathrm{OH^-}$$

and in acid $2\mathrm{H^+} + 2e^- \rightarrow \mathrm{H_2}$. The $\mathrm{Fe^{2+}}$ and $\mathrm{OH^-}$ ions meet in the water and $\mathrm{Fe(OH)_2}$ forms, which is then oxidised further by oxygen to rust, a hydrated iron oxide.

*Preveri:* How many electrons does one $\mathrm{O_2}$ molecule use up? (Odgovor: four.)

**Building block 3: the corrosion cell.** The anode and the cathode form a **corrosion cell**, a small short-circuited battery. It works only if four conditions are met:

1. an anode, where the metal gives up electrons;
2. a cathode, where the electrons are used up;
3. an **electrolyte** (water with ions) that conducts ions between them;
4. an electrical contact through the metal, along which the electrons flow.

Remove one and corrosion almost stops. The anode and the cathode can be on the same piece of steel, for example under a drop of water into which oxygen dissolves through the surface.

:::premisli
Predict before you read on: where under the droplet will the steel dissolve, at the edge of the droplet or in its centre?
---
In the centre. At the edge the layer of water is thin and oxygen quickly reaches the metal, so the cathode is there. In the centre there is a shortage of oxygen, so the anode is there. Rust is deposited in a ring between them, where $\mathrm{Fe^{2+}}$ meets $\mathrm{OH^-}$.
:::

*Preveri:* Why does a steel fence in a dry desert hardly rust at all? (Odgovor: there is no electrolyte, condition 3 is missing.)

**Building block 4: which metal is the anode.** When two metals are in contact, the deciding factor is the **electrode potential** $E$, the voltage of the metal in an electrolyte measured against the standard hydrogen electrode. The metal with the more negative potential is less noble, becomes the anode and corrodes. The more noble one becomes the cathode and is protected. The driving voltage is the **potential difference** $\Delta E$:

$$\Delta E = E_k - E_a$$

Here $E_k$ is the standard potential of the cathode and $E_a$ that of the anode.

| metal | $E^\circ$ [V] | in seawater |
|---|---|---|
| gold | $+1.50$ | the most noble |
| copper | $+0.34$ | noble |
| iron | $-0.44$ | base (not noble) |
| zinc | $-0.76$ | very base |
| aluminium | $-1.66$ | between zinc and iron (passive) |

Standard potentials apply to pure metals in a solution of their own ions with a concentration of $1\,\mathrm{mol/L}$. In a real environment the **galvanic series**, measured for example in seawater, is more reliable. There aluminium, titanium and stainless steel are covered by a thin oxide **passive layer**, so they behave as more noble than the table suggests.

*Preveri:* A copper pipe and a steel clamp are in contact. What corrodes? (Odgovor: the steel, because it has the more negative potential.)

**Building block 5: how much metal the current carries away.** Every ion that leaves the anode leaves $z$ electrons behind in the metal. By **Faraday's law** the mass of dissolved metal is

$$m = \frac{I\,t\,M}{z\,F}$$

where $I$ is the corrosion current, $t$ the time, $M$ the molar mass, $z$ the number of electrons given up per atom and $F = 96\,485\,\mathrm{C/mol}$ the Faraday constant. A designer is more interested in the thinning of the wall $h$. This is the volume of dissolved metal per unit area of the anode, $h = m/(\rho A)$. The current per unit area is the **current density** $i = I/A$, so:

$$h = \frac{i\,t\,M}{z\,F\,\rho}$$

*Preveri:* The current doubles; what happens to the mass of dissolved metal? (Odgovor: it doubles.)

**Building block 6: the area ratio.** The cathode determines how many electrons can be used up, and the anode determines over how large an area the current is spread. The rate of thinning is therefore not determined by the current itself but by the current density $i = I/A$ at the anode.

:::premisli
Which is worse: steel sheet with copper rivets or copper sheet with steel rivets? Why?
---
Copper sheet with steel rivets. The steel is the anode, but here it has a small area next to a large copper cathode. The current density at the rivets is high, so they quickly fall apart. In the opposite case a small current is spread over a large steel sheet. The rule: a small anode next to a large cathode is the worst combination.
:::

**Building block 7: types of corrosion.** The same cell shows itself in several ways, depending on the shape of the joint, the stresses and the microstructure:

| type | what happens | example |
|---|---|---|
| uniform | the surface thins everywhere | unprotected steel scaffolding |
| galvanic | a less noble metal in contact with a more noble one | a steel screw in a copper gutter |
| pitting | chlorides break through the passive layer locally | stainless steel railings by a salted road |
| crevice | oxygen runs out in a narrow gap, the gap becomes the anode | under a washer, in a lap joint |
| intergranular | attack along the grain boundaries | a stainless steel pipe next to a weld |
| selective | one component dissolves out of the alloy | dezincification of brass valves |
| stress corrosion | tensile stress and the environment produce cracks | stainless steel ceiling anchors in an indoor swimming pool |
| erosion corrosion | the flow of liquid carries away the protective layer | a copper pipe after a bend |

Intergranular corrosion of stainless steels is a consequence of **sensitisation**. During welding or incorrect heat treatment between approximately $450\,^\circ\mathrm{C}$ and $850\,^\circ\mathrm{C}$, chromium carbides precipitate along the grain boundaries. The zone next to the boundary is depleted of chromium and loses its passivity.

*Preveri:* Which type threatens a welded tank made of ordinary austenitic stainless steel? (Odgovor: intergranular, next to the weld.)

## Rešeni primeri

### Example 1: the gutter and the screw

A copper gutter is fastened with a galvanised steel screw. Which metal is the anode and what is the difference of the standard potentials? What changes when the zinc is used up?

**Podatki:** $E^\circ(\mathrm{Cu}) = +0.34\,\mathrm{V}$, $E^\circ(\mathrm{Zn}) = -0.76\,\mathrm{V}$, $E^\circ(\mathrm{Fe}) = -0.44\,\mathrm{V}$
**Iščemo:** the anode and $\Delta E$ before and after the zinc is used up

:::formula
$\Delta E = E_k - E_a$; the anode is the metal with the more negative standard potential.
:::

**Rešitev:**

1. At first the zinc on the screw is in contact with the copper. Zinc has the more negative potential, so it is the anode.
2. $\Delta E_1 = 0.34 - (-0.76) = 1.10$, that is $1.10\,\mathrm{V}$.
3. When the zinc next to the copper is used up, the steel touches the copper. Iron is more negative than copper, so it becomes the anode.
4. $\Delta E_2 = 0.34 - (-0.44) = 0.78$, that is $0.78\,\mathrm{V}$.
5. Answer: first the zinc coating corrodes ($1.10\,\mathrm{V}$), then the steel of the screw ($0.78\,\mathrm{V}$). The copper, as the cathode, stays intact.

### Example 2: an anchor in a damp wall

A steel anchor in a damp wall corrodes with a constant current of $2\,\mathrm{mA}$. How much iron does it lose in one year (365 days)? The iron is oxidised to $\mathrm{Fe^{2+}}$.

**Podatki:** $I = 2\,\mathrm{mA}$, $t = 365\,\mathrm{d}$, $M = 55.85\,\mathrm{g/mol}$, $z = 2$, $F = 96\,485\,\mathrm{C/mol}$
**Iščemo:** the mass $m$

:::formula
$m = \dfrac{I\,t\,M}{z\,F}$
:::

**Rešitev:**

1. Time in seconds: $t = 365 \cdot 24 \cdot 3600 = 31536000$, that is $3.15 \cdot 10^{7}\,\mathrm{s}$.
2. Current in amperes: $I = 0.002\,\mathrm{A}$.
3. Charge: $Q = I\,t = 0.002 \cdot 31536000 = 63072$, that is $63\,072\,\mathrm{C}$.
4. Mass: $m = \dfrac{63072 \cdot 55.85}{2 \cdot 96485} \approx 18.3$, that is $18.3\,\mathrm{g}$.
5. Answer: in one year the anchor loses approximately $18\,\mathrm{g}$ of iron.

### Example 3: aluminium and stainless steel on a façade

Option A: aluminium panels with a total area of $0.5\,\mathrm{m^2}$, fastened with stainless steel screws. Option B: stainless steel panels, fastened with aluminium rivets with a total area of $4\,\mathrm{cm^2}$. Assume that the galvanic current is $0.4\,\mathrm{mA}$ in both cases. By how much does the aluminium thin in one year?

**Podatki:** $I = 0.4\,\mathrm{mA}$, $A_A = 0.5\,\mathrm{m^2}$, $A_B = 4\,\mathrm{cm^2}$, $t = 3.1536 \cdot 10^{7}\,\mathrm{s}$, $M = 26.98\,\mathrm{g/mol}$, $z = 3$, $\rho = 2700\,\mathrm{kg/m^3}$
**Iščemo:** the thinning $h_A$ and $h_B$

:::formula
$i = \dfrac{I}{A}$, then $h = \dfrac{i\,t\,M}{z\,F\,\rho}$
:::

**Rešitev:**

1. The anode is aluminium in both cases, because it is less noble than passive stainless steel.
2. Current density A: $i_A = \dfrac{0.0004\,\mathrm{A}}{0.5\,\mathrm{m^2}} = 0.0008\,\mathrm{A/m^2}$.
3. Current density B: $4\,\mathrm{cm^2} = 0.0004\,\mathrm{m^2}$, so $i_B = \dfrac{0.0004\,\mathrm{A}}{0.0004\,\mathrm{m^2}} = 1\,\mathrm{A/m^2}$.
4. Thinning B (we convert the molar mass to $\mathrm{kg/mol}$): $h_B = \dfrac{1 \cdot 3.1536 \cdot 10^{7} \cdot 0.02698}{3 \cdot 96485 \cdot 2700} \approx 1.09 \cdot 10^{-3}\,\mathrm{m}$.
5. Thinning A: the current density is $1250$ times smaller, so $h_A \approx 8.7 \cdot 10^{-7}\,\mathrm{m}$.
6. Answer: with option A the aluminium thins by less than $1\,\mu\mathrm{m}$ per year, while with B the rivets lose approximately $1.1\,\mathrm{mm}$ per year and fall apart within a few years. In reality A is even more favourable, because the small cathode (the screws) gives a smaller current.

### Example 4: your turn

A hot-dip galvanised steel post has a zinc coating $85\,\mu\mathrm{m}$ thick. By the sea, where it is splashed with salt water, the average corrosion current density of zinc is $0.01\,\mathrm{A/m^2}$. Approximately how many years does the coating last?

**Podatki:** $d_{Zn} = 85\,\mu\mathrm{m}$, $i = 0.01\,\mathrm{A/m^2}$, $t = 3.1536 \cdot 10^{7}\,\mathrm{s}$ (one year), $M = 65.38\,\mathrm{g/mol}$, $z = 2$, $\rho = 7140\,\mathrm{kg/m^3}$
**Iščemo:** the annual thinning $h$ and the lifetime of the coating

:::formula
$h = \dfrac{i\,t\,M}{z\,F\,\rho}$, then the number of years $= \dfrac{d_{Zn}}{h}$
:::

**Rešitev:**

1. Charge per square metre in one year: $0.01 \cdot 3.1536 \cdot 10^{7} = 315360$, that is $315\,360\,\mathrm{C/m^2}$.
2. Molar mass in base units: $M = 0.06538\,\mathrm{kg/mol}$.
3. Calculate $h$ and the lifetime yourself, then check:

:::premisli
What is $h$ and how many years does the coating last?
---
$h = \dfrac{315360 \cdot 0.06538}{2 \cdot 96485 \cdot 7140} \approx 1.50 \cdot 10^{-5}\,\mathrm{m} = 15\,\mu\mathrm{m}$ per year. The coating lasts approximately $\dfrac{85}{15} \approx 5.7$ years, then the steel starts to rust.
:::

## Pogoste napake

- **“Rust is ordinary chemistry with oxygen.”** In moisture, corrosion runs as a cell: electrons travel through the metal from the anode to the cathode, ions through the electrolyte. That is why contacts between metals, gaps and differences in access to oxygen matter.
- **“The metal with the higher potential corrodes.”** The other way round: the metal with the more negative potential gives up electrons and is the anode. The more noble metal is the cathode and is protected.
- **“A large anode is more dangerous because more metal is exposed.”** The penetration rate is determined by the current density $i = I/A$. A small anode next to a large cathode gets a high current density and quickly falls apart.
- **“Stainless steel does not corrode.”** It is protected only by an intact passive layer. Chlorides cause pitting and crevice corrosion, and sensitisation next to welds causes intergranular corrosion.
- **“The table of standard potentials tells you everything.”** Passive aluminium, titanium and stainless steel behave in the environment as more noble than $E^\circ$ suggests. To choose a pair, use the galvanic series for that environment.

## Povzetek

- Electrochemical corrosion is a corrosion cell: an anode (oxidation of the metal), a cathode (reduction of oxygen or hydrogen ions), an electrolyte and an electrical contact.
- The anode is the metal or the place with the more negative potential; the driving voltage is $\Delta E = E_k - E_a$.
- Faraday's law: $m = \dfrac{I\,t\,M}{z\,F}$; thinning $h = \dfrac{i\,t\,M}{z\,F\,\rho}$ with the current density $i = I/A$.
- A small anode next to a large cathode is the most dangerous combination.
- Types: uniform, galvanic, pitting, crevice, intergranular, selective, stress corrosion, erosion corrosion.
- In a real environment the galvanic series decides; passive metals are more noble than $E^\circ$ suggests.

## Za izpit

You need to be able to explain:

- the anodic and the cathodic reaction (in neutral water with oxygen and in acid) and where the metal dissolves;
- the four conditions for a corrosion cell to work, and what happens if you remove one;
- how to find the anode and $\Delta E = E_k - E_a$ from the potentials, and why the galvanic series is more reliable in a real environment (passivity);
- Faraday's law $m = \dfrac{I\,t\,M}{z\,F}$ and the derivation of the thinning $h = \dfrac{i\,t\,M}{z\,F\,\rho}$;
- why a small anode next to a large cathode is the most dangerous combination;
- the types of corrosion with examples, and the mechanism of sensitisation of stainless steel.

### Task 1

A buried steel tank with a wall $6\,\mathrm{mm}$ thick is electrically connected to a copper pipe. The galvanic current between them is $0.5\,\mathrm{mA}$ and is determined by the copper cathode, so it is the same in all cases. For iron take $M = 55.85\,\mathrm{g/mol}$, $z = 2$, $\rho = 7870\,\mathrm{kg/m^3}$; one year is $3.1536 \cdot 10^{7}\,\mathrm{s}$, $F = 96\,485\,\mathrm{C/mol}$. (a) The tank is coated, but the coating has one defect with an area of $2\,\mathrm{cm^2}$. By how much does the wall at the defect thin in one year, and after how long is it perforated? (b) What is the annual thinning if the tank is not coated and $0.8\,\mathrm{m^2}$ of steel is in contact with moist soil? (c) What is the highest permissible current density if the wall is to lose at most $1\,\mathrm{mm}$ in $25$ years? (d) What do you conclude about coating the anode?

**Rešitev:**

1. The anode is the steel, because iron has a more negative potential than copper ($-0.44\,\mathrm{V}$ against $+0.34\,\mathrm{V}$).
2. (a) Area of the defect: $2\,\mathrm{cm^2} = 0.0002\,\mathrm{m^2}$. Current density: $i_a = \dfrac{0.0005\,\mathrm{A}}{0.0002\,\mathrm{m^2}} = 2.5\,\mathrm{A/m^2}$.
3. Molar mass in base units: $M = 0.05585\,\mathrm{kg/mol}$.
4. Annual thinning: $h_a = \dfrac{2.5 \cdot 3.1536 \cdot 10^{7} \cdot 0.05585}{2 \cdot 96485 \cdot 7870} \approx 2.90 \cdot 10^{-3}\,\mathrm{m}$, that is $2.9\,\mathrm{mm}$ per year.
5. Time to perforation: $\dfrac{6}{2.90} \approx 2.07$, that is approximately $2.1$ years (about $25$ months).
6. (b) Current density: $i_b = \dfrac{0.0005\,\mathrm{A}}{0.8\,\mathrm{m^2}} = 0.000625\,\mathrm{A/m^2}$, which is $4000$ times smaller than in (a).
7. The thinning is proportional to the current density: $h_b = \dfrac{2.90 \cdot 10^{-3}}{4000} \approx 7.2 \cdot 10^{-7}\,\mathrm{m}$, that is about $0.7\,\mu\mathrm{m}$ per year.
8. (c) From $h = \dfrac{i\,t\,M}{z\,F\,\rho}$ we express $i = \dfrac{h\,z\,F\,\rho}{t\,M}$. Time: $25 \cdot 3.1536 \cdot 10^{7} = 7.884 \cdot 10^{8}\,\mathrm{s}$.
9. $i_{max} = \dfrac{0.001 \cdot 2 \cdot 96485 \cdot 7870}{7.884 \cdot 10^{8} \cdot 0.05585} \approx 0.0345\,\mathrm{A/m^2}$.
10. Answer: (a) $2.9\,\mathrm{mm}$ per year, the wall is perforated in approximately two years; (b) about $0.7\,\mu\mathrm{m}$ per year; (c) at most about $0.034\,\mathrm{A/m^2}$; (d) a coating on the anode alone is dangerous, because the whole current concentrates at the defects (a small anode next to a large cathode). The cathode or both metals must be coated, and better still, the metals should be electrically separated.

### Task 2

State precisely the conditions for a corrosion cell to work. Write the anodic and the cathodic reaction for the rusting of steel under a drop of neutral water, and the overall reaction as far as $\mathrm{Fe(OH)_2}$. Justify where under the droplet the anode is and where the rust is deposited.

**Rešitev:**

1. Conditions: an anode (the metal gives up electrons), a cathode (the electrons are used up), an electrolyte that conducts ions between them, and an electrical contact through the metal for the electrons. Without any one of these, corrosion almost stops.
2. Anode: $\mathrm{Fe} \rightarrow \mathrm{Fe^{2+}} + 2e^-$ (oxidation).
3. Cathode: $\mathrm{O_2} + 2\mathrm{H_2O} + 4e^- \rightarrow 4\,\mathrm{OH^-}$ (reduction).
4. Electron balance: one $\mathrm{O_2}$ molecule uses up $4$ electrons, that is, the electrons of two iron atoms. Overall: $2\,\mathrm{Fe} + \mathrm{O_2} + 2\mathrm{H_2O} \rightarrow 2\,\mathrm{Fe(OH)_2}$; this is oxidised further by oxygen to rust.
5. At the edge of the droplet the layer of water is thin and oxygen quickly reaches the metal, so reduction takes place there: the edge is the cathode. In the centre there is a shortage of oxygen and the iron dissolves there: the centre is the anode.
6. The electrons flow through the steel from the centre towards the edge, while the $\mathrm{Fe^{2+}}$ and $\mathrm{OH^-}$ ions move through the water towards each other. Rust is deposited in a ring between the centre and the edge, where they meet, and so not where the metal has disappeared.
7. Conclusion: the cell forms on a single piece of metal because of the difference in access to oxygen. The same applies to a crevice, where the gap is the anode.

### Task 3

From Faraday's law derive the equation for the thinning of a wall $h$ and check the unit. Then justify whether standard potentials are enough to predict which metal corrodes in the pair aluminium–stainless steel, and how fast.

**Rešitev:**

1. Each atom gives up $z$ electrons, so the charge $Q = I\,t$ dissolves $n = \dfrac{I\,t}{z\,F}$ moles of metal with mass $m = n\,M = \dfrac{I\,t\,M}{z\,F}$.
2. The dissolved volume is $V = \dfrac{m}{\rho}$. If an anode of area $A$ dissolves uniformly, then $V = A\,h$, so $h = \dfrac{m}{\rho\,A}$.
3. We substitute $m$ and $i = \dfrac{I}{A}$: $h = \dfrac{I\,t\,M}{z\,F\,\rho\,A} = \dfrac{i\,t\,M}{z\,F\,\rho}$.
4. Unit: $\dfrac{\mathrm{A/m^2} \cdot \mathrm{s} \cdot \mathrm{kg/mol}}{\mathrm{C/mol} \cdot \mathrm{kg/m^3}} = \dfrac{\mathrm{A\,s}}{\mathrm{C}} \cdot \mathrm{m} = \mathrm{m}$, because $1\,\mathrm{C} = 1\,\mathrm{A\,s}$. The molar mass must therefore be in $\mathrm{kg/mol}$.
5. Which metal: aluminium has $E^\circ = -1.66\,\mathrm{V}$ and iron $-0.44\,\mathrm{V}$, so the table correctly predicts that the anode is aluminium. The size of the difference is misleading, however: both metals are covered by a passive oxide layer, so in the environment they behave as more noble than $E^\circ$ suggests. The galvanic series measured in that environment is more reliable.
6. How fast: the potentials do not tell us this. $\Delta E > 0$ only means that the reaction can take place; the thinning is determined by the current density at the anode, and this depends on the ratio of the cathode and anode areas and on the electrolyte.
7. Conclusion: standard potentials give the direction (the anode is the less noble metal), but not the rate. For the rate you need the current and the area of the anode, and for a reliable direction the galvanic series.

## Drugače: Na sliki

Cross-section of a drop of water on a steel sheet:

:::risba skica
opis: Cross-section of a drop of water on a steel sheet. Above the droplet is air with oxygen O₂. In the centre of the droplet is the anode A, where iron passes into the water as Fe²⁺ ions. At the left and right edges of the droplet are the cathodes C, where OH⁻ ions form. Electrons e⁻ flow through the steel from the anode in the centre towards the cathodes at the edge.
območje: 0; -3,8 .. 16; 5
pravokotnik: 0; -2 .. 16; 0 | siva
lik: 14; 0 -> 13,8; 0,78 -> 13,2; 1,5 -> 12,24; 2,12 -> 11; 2,6 -> 9,55; 2,9 -> 8; 3 -> 6,45; 2,9 -> 5; 2,6 -> 3,76; 2,12 -> 2,8; 1,5 -> 2,2; 0,78 -> 2; 0 | modra
črta: 0; 0 -> 16; 0 | debelo
napis: 8; 4,2 | air (O_2)
napis: 8; 2,2 | A | sredina | debelo
napis: 8; 0,8 | Fe^{2+}
napis: 3,6; 1,5 | C | sredina | debelo
napis: 3,6; 0,5 | OH^-
napis: 12,4; 1,5 | C | sredina | debelo
napis: 12,4; 0,5 | OH^-
puščica: 7; -1,4 -> 4; -1,4 | e^- | nad
puščica: 9; -1,4 -> 12; -1,4 | e^- | nad
napis: 14,6; -1 | steel
napis: 3,6; -2,9 | cathode
napis: 8; -2,9 | anode
napis: 12,4; -2,9 | cathode
podnapis: A drop of water on steel: anode in the centre, cathode at the edge
:::

- **A (centre):** there is little oxygen, the iron gives up electrons and passes into the water as $\mathrm{Fe^{2+}}$. A pit forms here.
- **C (edge):** oxygen easily reaches the metal and uses up electrons, and $\mathrm{OH^-}$ ions form.
- Electrons flow through the steel from the centre towards the edge, while the ions move through the water in opposite directions.
- Where $\mathrm{Fe^{2+}}$ and $\mathrm{OH^-}$ meet, a ring of rust is deposited. The rust is therefore not at the place where the metal has disappeared.

The same picture applies to a crevice under a washer: there is little oxygen in the gap (anode) and plenty outside (cathode).

## Drugače: Bolj natančno

**Dependence of the potential on concentration.** The potential of the electrode $\mathrm{M^{z+}/M}$ is given by the Nernst equation $E = E^\circ + \dfrac{RT}{zF}\ln c(\mathrm{M^{z+}})$. Because there are few ions in the environment, the actual potentials are more negative than the standard ones. In this way, differences in the concentration of oxygen or ions make a cell out of a single piece of metal.

**Mixed potential.** On a corroding metal the anodic and cathodic currents are equal at the **corrosion potential** $E_{corr}$; the corrosion current $I_{corr}$ then flows. An Evans diagram plots both currents as functions of the potential, and the intersection of the curves gives $E_{corr}$ and $I_{corr}$. Often the cathodic reaction limits the rate, because oxygen reaches the surface only by diffusion. A larger cathode area therefore means a larger current, which explains the effect of the area ratio.

**Passivity.** Above a certain potential, an oxide layer a few nanometres thick forms on Fe, Cr, Ni, Al or Ti, and the current falls by several orders of magnitude. The chromium oxide in stainless steel (at least about $12\,\%$ Cr) renews itself when damaged. Chlorides break through the layer locally above the **pitting potential**. An acidic environment develops in the pit, which accelerates the attack.

**Thermodynamics is not kinetics.** A positive $\Delta E$ only tells us that the reaction can take place. The rate is determined by $I_{corr}$, so aluminium corrodes slowly in water despite its very negative $E^\circ$.

## Preveri se

? Which statement about electrochemical corrosion is correct?
- The metal dissolves at the cathode, rust forms at the anode.
~ The roles are swapped: the metal dissolves at the anode. Rust is deposited where the ions meet.
+ Without an electrolyte that conducts ions between the anode and the cathode, corrosion almost stops.
- Corrosion takes place only when two different metals are in contact.
~ The anode and the cathode can be on the same piece of metal, e.g. under a drop of water because of a difference in oxygen.
> A corrosion cell needs an anode, a cathode, an electrolyte and an electrical contact. Without an electrolyte the ions cannot travel.

? Iron corrodes with a current of $1\,\mathrm{A}$ for one hour ($\mathrm{Fe} \rightarrow \mathrm{Fe^{2+}}$). How much iron dissolves? ($M = 55.85\,\mathrm{g/mol}$, $F = 96\,485\,\mathrm{C/mol}$)
- $2.08\,\mathrm{g}$
~ You get this with $z = 1$. An iron atom gives up two electrons, so $z = 2$.
+ $1.04\,\mathrm{g}$
- $0.0174\,\mathrm{g}$
~ You get this if you substitute the time in minutes ($60$) instead of in seconds ($3600$).
> $m = \dfrac{1 \cdot 3600 \cdot 55.85}{2 \cdot 96485}\,\mathrm{g} \approx 1.04\,\mathrm{g}$.

? Find the mistake in the solution. Task: a copper gutter rests on an aluminium bracket. (1) $E^\circ(\mathrm{Cu}) = +0.34\,\mathrm{V}$, $E^\circ(\mathrm{Al}) = -1.66\,\mathrm{V}$. (2) The anode is the metal with the higher potential, so the copper corrodes. (3) $\Delta E = 0.34 + 1.66 = 2.00\,\mathrm{V}$.
- Step (1): the potentials are wrong.
~ The values are the correct standard potentials of the two metals.
+ Step (2): the anode is the metal with the lower, more negative potential, that is, aluminium.
- Step (3): the difference should be $0.34 - 1.66 = -1.32\,\mathrm{V}$.
~ We subtract $-1.66$ from the potential of the cathode, and minus a minus gives plus: $2.00\,\mathrm{V}$ is correct.
> The less noble metal gives up electrons. The aluminium bracket corrodes, and the copper is the cathode.

? The same galvanic current flows once through an anode with an area of $1\,\mathrm{cm^2}$ and once through an anode with an area of $100\,\mathrm{cm^2}$. How do the rates of thinning compare?
- They are equal because the current is the same.
~ The dissolved mass is the same, not the depth. The mass is spread over areas of different size.
- The larger anode thins $100$ times faster because it has more metal.
~ More metal means that the current is spread over a larger area, so the current density is smaller.
+ The smaller anode thins $100$ times faster.
> $h \propto i = I/A$: at the same $I$ the current density on $1\,\mathrm{cm^2}$ is a hundred times greater.

? After a few years, a tank made of austenitic stainless steel leaks in a narrow band right next to the welds; elsewhere the surface is shiny. Which type of corrosion is it most likely to be?
- Uniform corrosion.
~ Uniform corrosion would thin the whole tank, not just the band next to the weld.
- Galvanic corrosion between the weld and the sheet.
~ The weld is made of the same steel, so there is no pair of different metals. What matters is the microstructure next to the weld.
+ Intergranular corrosion due to sensitisation.
> The steel next to the weld was between $450$ and $850\,^\circ\mathrm{C}$, chromium carbides precipitated along the grain boundaries, and the zone next to the boundaries lost its chromium and its passivity.

:::simboli
\Delta E | potential difference (driving voltage of the cell) | \Delta E = E_k - E_a | V
E_k | standard potential of the cathode | | V | the more noble metal
E_a | standard potential of the anode | | V | the less noble metal
m | mass of dissolved metal | m = \dfrac{I\,t\,M}{z\,F} | g
I | corrosion (galvanic) current | | A
t | time | | s
M | molar mass of the metal | | g/mol | in $h$ in kg/mol
z | number of electrons given up per atom | | – | Fe → Fe²⁺: $z = 2$
F | Faraday constant | | C/mol | $96\,485$
h | thinning of the wall in time $t$ | h = \dfrac{i\,t\,M}{z\,F\,\rho} | m
i | corrosion current density | i = \dfrac{I}{A} | A/m^2
A | area of the anode | | m^2
\rho | density of the metal | | kg/m^3
d_{Zn} | thickness of the zinc coating | | \mu m
e | electron | | |
\mathrm{Fe} | iron | | |
:::
