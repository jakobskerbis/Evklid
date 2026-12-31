---
izvirnik: 11527b8ddbab
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Why do phone batteries use lithium and not sodium, of which there are tonnes in the sea? The answer lies in the positions of the two metals: lithium is the lightest metal, and its ion is tiny and travels easily between the layers of graphite. From the position of an element we can predict, without measuring, the size of its atom, how easily it gives up an electron and how strongly it pulls electrons in a bond. This is how Mendeleev predicted the properties of gallium and germanium before they were discovered.

You will need periodic properties throughout your studies: for bond polarity, redox reactions, spectroscopy and crystals.

By the end you will use the electron configuration and the **effective nuclear charge** to justify the trends in **radii**, **ionisation energy** and **electronegativity**.

## Razlaga

**1. Structure of the periodic table.** **Periodic law:** if we arrange the elements by increasing atomic number $Z$, their properties repeat periodically, because the configuration of the outer shell repeats periodically. A **period** (row) corresponds to the principal quantum number of the outer shell $n$. A **group** (column, numbered from $1$ to $18$) brings together elements with the same outer configuration, so they have similar chemical properties: alkali metals $ns^1$, alkaline earth metals $ns^2$, halogens $ns^2\,np^5$, noble gases $ns^2\,np^6$. According to the last occupied subshell we distinguish **blocks**: $s$ (groups $1$ and $2$), $p$ ($13$ to $18$), $d$ (transition elements, $3$ to $12$) and $f$ (lanthanoids and actinoids).

**2. Effective nuclear charge.** An outer electron does not feel the whole nuclear charge $Z$, because it is **shielded** by the inner electrons. It feels the effective charge

$$Z_\mathrm{eff} = Z - S,$$

where $S$ is the shielding constant. Electrons in the same shell shield each other poorly, while inner electrons shield well. An estimate is given by **Slater's rule** for an $ns$ or $np$ electron: every other electron in the same shell $n$ contributes $0.35$ to $S$ (in $1s$ it contributes $0.30$), every electron in the shell $n - 1$ contributes $0.85$, and every electron in the shells $n - 2$ and below contributes $1.00$. It follows that:

- **across a period** (from left to right, in the $s$ and $p$ blocks) $Z$ increases by $1$ but $S$ by only $0.35$ (one more electron in the same shell), so $Z_\mathrm{eff}$ increases by $1 - 0.35 = 0.65$ at each step: it **increases** markedly,
- **down a group** $Z_\mathrm{eff}$ for the outer electrons stays approximately the same (for Li, Na and K, according to Slater, $1.30$, $2.20$ and $2.20$), but $n$ increases, so the outer electrons are further from the nucleus.

Almost all periodic properties follow from these two facts.

:::premisli
Sodium and chlorine are both in period 3. Predict which atom is larger before you read the next step.
---
Sodium. The outer electrons of both are in the shell $n = 3$, but chlorine has a larger $Z_\mathrm{eff}$ and pulls them closer to the nucleus. The covalent radius of chlorine is about $99\,\mathrm{pm}$, the metallic radius of sodium about $186\,\mathrm{pm}$.
:::

**3. Atomic radius.** An atom has no sharp edge, so we determine the radius from distances between nuclei: the **covalent radius** is half the distance between the nuclei in a single bond between identical atoms, the **metallic radius** half the distance between neighbouring atoms in a metal. Trend:

- across a period the radius **decreases** (a larger $Z_\mathrm{eff}$ pulls the electrons more strongly),
- down a group it **increases** (a new shell).

The largest atoms are those of the alkali metals at the bottom left (Cs, Fr), the smallest those of the noble gases and halogens at the top right (He, F). For the transition metals the radius changes only a little across a period, because the electrons are added to the inner subshell $(n-1)d$.

**4. Ionic radius** is the part of the distance between the nuclei of neighbouring ions in a crystal that we assign to one ion. A **cation** is smaller than its atom: it loses its outer electrons (often a whole shell), and the remaining electrons feel a greater attraction. An **anion** is larger than its atom: the additional electron increases the repulsion, while $Z$ stays the same. In an **isoelectronic series** (species with the same number of electrons) the radius is smaller for a larger $Z$. For species with $10$ electrons (the configuration of neon):

$$r(\mathrm{O^{2-}}) > r(\mathrm{F^-}) > r(\mathrm{Na^+}) > r(\mathrm{Mg^{2+}}) > r(\mathrm{Al^{3+}}),$$

approximately $140$, $133$, $102$, $72$ and $54\,\mathrm{pm}$.

*Hitro preverjanje:* which ion is smaller, $\mathrm{Li^+}$ in a phone battery or $\mathrm{Na^+}$? ($\mathrm{Li^+}$: it has one shell fewer.)

**5. Ionisation energy.** The **first ionisation energy** $I_1$ is the minimum energy required to remove the most weakly bound electron from an isolated atom in the gaseous state and in its ground state; the $k$-th ionisation energy $I_k$ is defined in the same way for the ion $\mathrm{X^{(k-1)+}(g)}$:

$$\mathrm{X(g) \longrightarrow X^+(g) + e^-}, \qquad \Delta H \approx I_1 > 0.$$

We state it in $\mathrm{kJ/mol}$ or in $\mathrm{eV}$ per atom. The trend is the opposite of that for the radius: it **increases** across a period and **decreases** down a group. The alkali metals have the smallest $I_1$ ($\mathrm{Cs}$: $376\,\mathrm{kJ/mol}$), the noble gases the largest ($\mathrm{He}$: $2372\,\mathrm{kJ/mol}$).

First ionisation energies of the elements of period 2 ($\mathrm{kJ/mol}$):

| Li | Be | B | C |
|---|---|---|---|
| $520$ | $899$ | $801$ | $1086$ |

| N | O | F | Ne |
|---|---|---|---|
| $1402$ | $1314$ | $1681$ | $2081$ |

The two exceptions to the increase have a clear cause:

- **Be → B:** boron gives up a $2p$ electron, which is higher in energy and more shielded than the $2s$ electron of beryllium.
- **N → O:** oxygen has the first pair of electrons in the same orbital in $2p$; the repulsion between them makes removal easier. Nitrogen has a half-filled, stable $2p^3$ subshell.

**Successive ionisation energies** $I_1 < I_2 < I_3 < \dots$ increase, because the electron is removed from an increasingly positive ion. A **large jump** occurs when we begin to remove electrons from an inner shell (a noble gas configuration). From the position of the jump we identify the number of valence electrons and the group of the element.

:::premisli
Magnesium has the configuration $[\mathrm{Ne}]\,3s^2$. Between which two successive ionisation energies do you expect a large jump, and why?
---
Between $I_2$ and $I_3$. We remove the first two electrons from the $3s$ subshell, but the third has to come from the inner, strongly bound $2p^6$ subshell (measured: $I_2 = 1451$, $I_3 = 7733\,\mathrm{kJ/mol}$).
:::

**6. Electron affinity** $E_\mathrm{ea}$ is the energy released when an isolated atom in the gaseous state accepts an electron: $\mathrm{X(g) + e^- \to X^-(g)}$, $\Delta H \approx -E_\mathrm{ea}$. A positive $E_\mathrm{ea}$ means that the anion is more stable than the atom; for some atoms (Be, N, noble gases) it is negative or close to zero, a negative value meaning that energy is consumed. The halogens have the largest affinity (chlorine about $349\,\mathrm{kJ/mol}$ of energy released), since with the additional electron they reach a noble gas configuration. The trend is less regular than for ionisation energy.

**7. Electronegativity** $\chi$ is the ability of an atom to attract the bonding electrons towards itself in a chemical bond. It cannot be measured directly. **Pauling's definition** determines the difference in electronegativity from the excess of the dissociation energy of the polar bond over the average of the non-polar ones:

$$(\chi_\mathrm{A} - \chi_\mathrm{B})^2 = \frac{\Delta}{\mathrm{eV}},$$

$$\Delta = D(\mathrm{A{-}B}) - \tfrac12\left[D(\mathrm{A{-}A}) + D(\mathrm{B{-}B})\right],$$

where $\Delta$ is expressed in eV per molecule ($1\,\mathrm{eV} \leftrightarrow 96.49\,\mathrm{kJ/mol}$). Since the equation determines only differences, we fix the scale with the chosen value $\chi(\mathrm{H}) = 2.20$; electronegativity has no unit. Trend: it **increases** across a period and **decreases** down a group. Some values:

| Element | $\chi$ | Element | $\chi$ |
|---|---|---|---|
| F | $3.98$ | C | $2.55$ |
| O | $3.44$ | H | $2.20$ |
| Cl | $3.16$ | Na | $0.93$ |
| N | $3.04$ | K | $0.82$ |
| | | Cs | $0.79$ |

The difference in electronegativity $\Delta\chi$ between the bonded atoms tells us the character of the bond (as a guide): $\Delta\chi < 0.4$ non-polar covalent, $0.4 \le \Delta\chi < 1.7$ polar covalent, $\Delta\chi \gtrsim 1.7$ predominantly ionic. The boundaries are not sharp; the $\mathrm{H{-}F}$ bond with $\Delta\chi = 1.78$ is still covalent.

*Hitro preverjanje:* what kind of bond is $\mathrm{O{-}H}$ in water? ($\Delta\chi = 3.44 - 2.20 = 1.24$, polar covalent.)

**8. Metallic character** increases down a group and towards the left of a period, where the ionisation energy is small. Metals form cations and basic oxides ($\mathrm{Na_2O}$), non-metals form anions and acidic oxides ($\mathrm{SO_3}$), and the metalloids (B, Si, Ge, As) lie on the diagonal between them.

## Rešeni primeri

### Example 1 (easier)

Arrange the elements sodium, magnesium, chlorine and potassium in order of increasing first ionisation energy and justify the order by their positions in the periodic table.

**Podatki:** Na (period 3, group 1), Mg (period 3, group 2), Cl (period 3, group 17), K (period 4, group 1)
**Iščemo:** the order by $I_1$ from the smallest to the largest

:::formula
$I_1$ increases across a period (larger $Z_\mathrm{eff}$) and decreases down a group (larger $n$, larger radius).
:::

**Rešitev:**

1. Potassium and sodium are in the same group; the outer electron of potassium is in the shell $n = 4$, further from the nucleus, so $I_1(\mathrm{K}) < I_1(\mathrm{Na})$.
2. Na, Mg and Cl are in the same period; from left to right $Z_\mathrm{eff}$ increases, so $I_1(\mathrm{Na}) < I_1(\mathrm{Mg}) < I_1(\mathrm{Cl})$.
3. We combine the two: $\mathrm{K} < \mathrm{Na} < \mathrm{Mg} < \mathrm{Cl}$.
4. Check with measured values: $419$, $496$, $738$ and $1251\,\mathrm{kJ/mol}$.
5. Answer: the order of increasing first ionisation energy is K, Na, Mg, Cl.

### Example 2

An element from period 3 has successive ionisation energies $I_1 = 578$, $I_2 = 1817$, $I_3 = 2745$ and $I_4 = 11\,577\,\mathrm{kJ/mol}$. Which element is it? How much energy do we need to form $1\,\mathrm{mol}$ of triply charged cations from $1\,\mathrm{mol}$ of gaseous atoms?

**Podatki:** period 3; $I_1 = 578\,\mathrm{kJ/mol}$, $I_2 = 1817\,\mathrm{kJ/mol}$, $I_3 = 2745\,\mathrm{kJ/mol}$, $I_4 = 11\,577\,\mathrm{kJ/mol}$
**Iščemo:** the element and the energy for $\mathrm{X(g) \to X^{3+}(g) + 3\,e^-}$

:::formula
A large jump between $I_k$ and $I_{k+1}$ means $k$ valence electrons. $\quad E = I_1 + I_2 + I_3$
:::

**Rešitev:**

1. We calculate the ratios of successive energies, because a jump is easiest to spot in relative terms: $I_2/I_1 = 3.14$, $I_3/I_2 = 1.51$, $I_4/I_3 = 4.22$.
2. The largest jump is between $I_3$ and $I_4$: after three electrons we begin to remove an electron from the inner shell $2p^6$.
3. The element therefore has $3$ valence electrons ($3s^2\,3p^1$) and is in group 13 and period 3: it is **aluminium**.
4. The energy for $\mathrm{Al(g) \to Al^{3+}(g)}$ is the sum of the first three, because we remove the electrons one after another: $578 + 1817 + 2745 = 5140\,\mathrm{kJ/mol}$.
5. Answer: the element is aluminium; to form $1\,\mathrm{mol}$ of $\mathrm{Al^{3+}}$ ions from gaseous atoms we need $5140\,\mathrm{kJ}$. (In compounds this energy is recovered through the formation of the crystal lattice or the hydration of the ions.)

### Example 3 (harder)

Use Slater's rules to estimate the effective nuclear charge for an outer electron of sodium ($Z = 11$) and chlorine ($Z = 17$). Use the result to explain why the chlorine atom is smaller and has a larger ionisation energy, although both are in period 3. Then also calculate $Z_\mathrm{eff}$ for a $2p$ electron in the ion $\mathrm{Na^+}$ and explain why $I_2(\mathrm{Na}) = 4562\,\mathrm{kJ/mol}$ is almost ten times larger than $I_1(\mathrm{Na}) = 496\,\mathrm{kJ/mol}$.

**Podatki:** Na: $Z = 11$, $1s^2\,2s^2\,2p^6\,3s^1$; Cl: $Z = 17$, $1s^2\,2s^2\,2p^6\,3s^2\,3p^5$; contributions to shielding $0.35$ (same shell), $0.85$ (shell $n-1$), $1.00$ (shell $n-2$ and below); $I_1(\mathrm{Na}) = 496\,\mathrm{kJ/mol}$, $I_2(\mathrm{Na}) = 4562\,\mathrm{kJ/mol}$, $I_1(\mathrm{Cl}) = 1251\,\mathrm{kJ/mol}$
**Iščemo:** $Z_\mathrm{eff}$ for both atoms and for a $2p$ electron in $\mathrm{Na^+}$, an explanation of the difference in radius and ionisation energy and of the jump between $I_1$ and $I_2$

:::formula
$Z_\mathrm{eff} = Z - S$, $\quad S = 0.35\,N_{n} + 0.85\,N_{n-1} + 1.00\,N_{\le n-2}$
:::

**Rešitev:**

1. Sodium: there are no other electrons in the shell $n = 3$ ($N_3 = 0$), there are $8$ in the shell $n = 2$ and $2$ in the shell $n = 1$. $S = 0 + 8 \cdot 0.85 + 2 \cdot 1.00 = 8.80$.
2. $Z_\mathrm{eff}(\mathrm{Na}) = 11 - 8.80 = 2.20$.
3. Chlorine: in the shell $n = 3$, besides the electron considered, there are $6$ more electrons, $8$ in the shell $n = 2$ and $2$ in the shell $n = 1$. $S = 6 \cdot 0.35 + 8 \cdot 0.85 + 2 \cdot 1.00 = 2.10 + 6.80 + 2.00 = 10.90$.
4. $Z_\mathrm{eff}(\mathrm{Cl}) = 17 - 10.90 = 6.10$.
5. The outer electrons of chlorine feel an effective charge almost three times larger ($6.10/2.20 \approx 2.8$), so they are closer to the nucleus (smaller radius: the covalent radius of chlorine is about $99\,\mathrm{pm}$, the metallic radius of sodium about $186\,\mathrm{pm}$) and more strongly bound (larger $I_1$: $1251$ compared with $496\,\mathrm{kJ/mol}$).
6. $\mathrm{Na^+}$ has the configuration $1s^2\,2s^2\,2p^6$; for a $2p$ electron the outer shell is now $n = 2$. In it, besides the electron considered, there are $7$ more electrons, and in the shell $n = 1$ there are $2$: $S = 7 \cdot 0.35 + 2 \cdot 0.85 = 2.45 + 1.70 = 4.15$.
7. $Z_\mathrm{eff}(2p, \mathrm{Na^+}) = 11 - 4.15 = 6.85$, which is $6.85/2.20 \approx 3.1$ times more than for the $3s$ electron; in addition, the electron in the shell $n = 2$ is closer to the nucleus. Together the two effects explain why $I_2/I_1 = 4562/496 \approx 9.2$.
8. Answer: $Z_\mathrm{eff}(\mathrm{Na}) \approx 2.2$, $Z_\mathrm{eff}(\mathrm{Cl}) \approx 6.1$; the larger effective charge in chlorine explains the smaller atom and the larger ionisation energy. A $2p$ electron in $\mathrm{Na^+}$ feels $Z_\mathrm{eff} \approx 6.9$ and is closer to the nucleus, so $I_2$ is almost ten times larger than $I_1$.

### Example 4: your turn

The aluminosilicate glass of a screen contains $\mathrm{Si{-}O}$ and $\mathrm{Al{-}O}$ bonds. Use the difference in electronegativity to estimate the character of both and find out which is more ionic.

**Podatki:** $\chi(\mathrm{O}) = 3.44$, $\chi(\mathrm{Si}) = 1.90$, $\chi(\mathrm{Al}) = 1.61$; limits: $\Delta\chi < 0.4$ non-polar, $0.4 \le \Delta\chi < 1.7$ polar covalent, $\Delta\chi \gtrsim 1.7$ predominantly ionic
**Iščemo:** the character of the $\mathrm{Si{-}O}$ and $\mathrm{Al{-}O}$ bonds and which is more ionic

:::formula
$\Delta\chi = |\chi_\mathrm{A} - \chi_\mathrm{B}|$; a larger $\Delta\chi$ means a more ionic bond.
:::

**Rešitev:**

1. $\mathrm{Si{-}O}$: $\Delta\chi = 3.44 - 1.90 = 1.54$.
2. Since $0.4 \le 1.54 < 1.7$, the $\mathrm{Si{-}O}$ bond is polar covalent; oxygen carries the partial negative charge, because it is more electronegative.
3. Calculate $\Delta\chi$ for $\mathrm{Al{-}O}$ and classify the bond yourself.

:::premisli
What kind of bond is $\mathrm{Al{-}O}$, and which of the two bonds is more ionic? Why?
---
$\Delta\chi = 3.44 - 1.61 = 1.83$, which is above the limit of $1.7$: the $\mathrm{Al{-}O}$ bond is predominantly ionic and more ionic than $\mathrm{Si{-}O}$. Aluminium is to the left of silicon in period 3, so it has a smaller electronegativity and gives up electrons to oxygen more easily.
:::

## Pogoste napake

- **“More electrons, larger atom.”** Across a period the atom gets **smaller**: the nuclear charge increases but there is no new shell.
- **Cations and anions.** $\mathrm{Na^+}$ is smaller than $\mathrm{Na}$, whereas $\mathrm{Cl^-}$ is larger than $\mathrm{Cl}$.
- **Exceptions in ionisation energy.** $I_1(\mathrm{O}) < I_1(\mathrm{N})$ and $I_1(\mathrm{B}) < I_1(\mathrm{Be})$.
- **Affinity instead of electronegativity.** Affinity applies to an isolated atom, electronegativity to an atom in a bond. There are no Pauling values for He, Ne and Ar; fluorine has the largest.
- **The limits of $\Delta\chi$ as a law.** The limit $1.7$ is only a guide; the melting point and the conductivity of the melt tell us more.

## Povzetek

- Period = $n$ of the outer shell; group = same outer configuration; blocks $s$, $p$, $d$, $f$.
- $Z_\mathrm{eff} = Z - S$ increases across a period, while down a group $n$ increases.
- **Radius** decreases across a period and increases down a group; cation < atom < anion; in an isoelectronic series a larger $Z$ means a smaller species.
- **Ionisation energy** increases across a period and decreases down a group; exceptions Be/B and N/O; a large jump in successive $I$ reveals the number of valence electrons.
- **Electronegativity** (Pauling) increases across a period and decreases down a group; largest for F ($3.98$); $\Delta\chi$ estimates the polarity of a bond.
- Metallic character increases towards the bottom left corner.

## Za izpit

You must be able to state:

- the periodic law and the relation of period, group and block to the electron configuration;
- the definition of $Z_\mathrm{eff} = Z - S$, Slater's rule and the derivation that $Z_\mathrm{eff}$ increases across a period by $0.65$ per element;
- the definitions of covalent, metallic and ionic radius and the justification of the order in an isoelectronic series;
- the precise definitions of $I_1$ and $I_k$, the justification of $I_{k+1} > I_k$ and of the exceptions Be/B and N/O;
- the definition of electron affinity and Pauling's definition of electronegativity, and the difference between them.

### Problem 1

The bond dissociation energies are $D(\mathrm{H{-}H}) = 436\,\mathrm{kJ/mol}$, $D(\mathrm{Cl{-}Cl}) = 243\,\mathrm{kJ/mol}$, $D(\mathrm{H{-}Cl}) = 432\,\mathrm{kJ/mol}$ and $D(\mathrm{F{-}F}) = 158\,\mathrm{kJ/mol}$; $1\,\mathrm{eV}$ per molecule corresponds to $96.49\,\mathrm{kJ/mol}$. (a) Using Pauling's definition and $\chi(\mathrm{H}) = 2.20$, calculate the electronegativity of chlorine, estimate the fraction of ionic character of the $\mathrm{H{-}Cl}$ bond with $1 - \mathrm{e}^{-(\Delta\chi)^2/4}$ and classify the bond. (b) Using the reverse calculation, estimate $D(\mathrm{Cl{-}F})$ if $\chi(\mathrm{F}) = 3.98$ and $\chi(\mathrm{Cl}) = 3.16$, and compare the estimate with the measured value of about $251\,\mathrm{kJ/mol}$.

**Rešitev:**

1. Excess for $\mathrm{H{-}Cl}$: $\Delta = 432 - \tfrac12(436 + 243) = 432 - 339.5 = 92.5\,\mathrm{kJ/mol}$.
2. In eV per molecule: $92.5 / 96.49 \approx 0.959$, so $|\chi(\mathrm{Cl}) - \chi(\mathrm{H})| = \sqrt{0.959} \approx 0.98$.
3. Chlorine is more electronegative than hydrogen (at the top right of the table), so $\chi(\mathrm{Cl}) = 2.20 + 0.98 = 3.18$, which agrees well with the tabulated $3.16$.
4. Ionic character: $1 - \mathrm{e}^{-0.98^2/4} = 1 - \mathrm{e}^{-0.240} \approx 0.21$, that is, about $21\,\%$. Since $0.4 \le 0.98 < 1.7$, the bond is polar covalent.
5. (b) The difference is $\Delta\chi = 3.98 - 3.16 = 0.82$, so the excess is $0.82^2 = 0.6724\,\mathrm{eV}$ per molecule, which corresponds to $0.6724 \cdot 96.49\,\mathrm{kJ/mol} \approx 64.9\,\mathrm{kJ/mol}$.
6. From the definition: $D(\mathrm{Cl{-}F}) = \tfrac12(243 + 158) + 64.9 = 200.5 + 64.9 \approx 265\,\mathrm{kJ/mol}$.
7. The estimate is too high by a factor of $265/251 \approx 1.06$, that is, by about $6\,\%$: Pauling's relation is empirical.
8. Answer: $\chi(\mathrm{Cl}) \approx 3.18$, the $\mathrm{H{-}Cl}$ bond is polar covalent with about $21\,\%$ ionic character; the estimate $D(\mathrm{Cl{-}F}) \approx 265\,\mathrm{kJ/mol}$ is about $6\,\%$ above the measured value.

### Problem 2

Define the first and second ionisation energies precisely. Justify why $I_2 > I_1$ for every atom. Using Slater's rule, derive by how much $Z_\mathrm{eff}$ for an outer electron increases between neighbouring elements from B to Ne, and justify why nevertheless $I_1(\mathrm{B}) < I_1(\mathrm{Be})$ and $I_1(\mathrm{O}) < I_1(\mathrm{N})$.

**Rešitev:**

1. $I_1$ is the minimum energy for $\mathrm{X(g) \to X^+(g) + e^-}$, $I_2$ for $\mathrm{X^+(g) \to X^{2+}(g) + e^-}$; both species are isolated, in the gaseous state and in the ground state.
2. $I_2 > I_1$: we remove the second electron from a positive ion. The nucleus has the same $Z$ but there is one electron fewer, so the shielding is smaller and the repulsion between the electrons weaker; the remaining electrons feel a larger $Z_\mathrm{eff}$ and are closer to the nucleus.
3. From B to Ne we add electrons to the same shell $n = 2$: $Z$ increases by $1$ but $S$ by only $0.35$, because the new electron shields the outer electrons by $0.35$. So $\Delta Z_\mathrm{eff} = 1 - 0.35 = 0.65$ per element; e.g. $Z_\mathrm{eff}(\mathrm{N}) = 7 - (4 \cdot 0.35 + 2 \cdot 0.85) = 3.90$ and $Z_\mathrm{eff}(\mathrm{O}) = 4.55$.
4. Slater's rule treats $2s$ and $2p$ the same and does not distinguish paired electrons, so it predicts a monotonic increase and cannot explain the exceptions.
5. Be/B: boron gives up a $2p$ electron, which is higher in energy than $2s$, because it is partly shielded by the $2s$ electrons and penetrates less towards the nucleus; it is therefore easier to remove.
6. N/O: nitrogen has $2p^3$, each electron in its own orbital. In oxygen ($2p^4$) there are two electrons in one orbital; their repulsion raises the energy of one of them, so $I_1(\mathrm{O}) = 1314 < I_1(\mathrm{N}) = 1402\,\mathrm{kJ/mol}$.
7. Answer: $I_2 > I_1$ because the electron is removed from a positive ion with a larger $Z_\mathrm{eff}$; $Z_\mathrm{eff}$ increases by $0.65$ per element, and the exceptions are caused by the $2s$/$2p$ difference and the repulsion of paired electrons.

## Drugače: Na sliki

Trends on an outline of the periodic table ($r$ radius, $I_1$ ionisation energy, $\chi$ electronegativity):

:::risba skica
opis: An outline of the periodic table with the elements of the s and p blocks from period 2 to period 6: on the left Li, Na, K, Rb, Cs and Be, Mg, Ca, Sr, Ba, in the middle the transition metals, on the right the groups from B to F at the top and from Tl to At at the bottom. Arrows to the right and upwards: the first ionisation energy I₁ and the electronegativity χ increase across a period and up a group. Arrows to the left and downwards: the radius r and metallic character increase towards the left and down a group.
območje: 0; -6 .. 320; 154
pravokotnik: 30; 26 .. 270; 122 | ozadje
napis: 42; 110 | Li
napis: 71; 110 | Be
napis: 167; 110 | B
napis: 189; 110 | C
napis: 211; 110 | N
napis: 233; 110 | O
napis: 255; 110 | F
napis: 42; 92 | Na
napis: 71; 92 | Mg
napis: 167; 92 | Al
napis: 189; 92 | Si
napis: 211; 92 | P
napis: 233; 92 | S
napis: 255; 92 | Cl
napis: 42; 74 | K
napis: 71; 74 | Ca
napis: 167; 74 | Ga
napis: 189; 74 | Ge
napis: 211; 74 | As
napis: 233; 74 | Se
napis: 255; 74 | Br
napis: 42; 56 | Rb
napis: 71; 56 | Sr
napis: 167; 56 | In
napis: 189; 56 | Sn
napis: 211; 56 | Sb
napis: 233; 56 | Te
napis: 255; 56 | I
napis: 42; 38 | Cs
napis: 71; 38 | Ba
napis: 167; 38 | Tl
napis: 189; 38 | Pb
napis: 211; 38 | Bi
napis: 233; 38 | Po
napis: 255; 38 | At
napis: 119; 83 | transition | sredina | siva
napis: 119; 65 | metals | sredina | siva
puščica: 60; 134 -> 240; 134 | I_1 and χ increase | nad | modra
puščica: 280; 38 -> 280; 110 | I_1, χ | desno | modra
puščica: 240; 14 -> 60; 14 | r and metallic character increase | pod | oranžna
puščica: 20; 110 -> 20; 38 | r | levo | oranžna
:::

The graph of $I_1(Z)$ is a “saw” with its peaks at the noble gases.

## Drugače: Uporaba v stroki

**Selective binding of ions.** $\mathrm{K^+}$ ($138\,\mathrm{pm}$) fits into the cavity of the crown ether 18-crown-6, while the smaller $\mathrm{Na^+}$ ($102\,\mathrm{pm}$) fits less well; it is used to dissolve potassium salts in non-polar solvents. Potassium channels distinguish between them in the same way.

**Geochemistry and toxicology.** Ions with a similar charge and radius substitute for one another: $\mathrm{Cd^{2+}}$ ($95\,\mathrm{pm}$) replaces $\mathrm{Ca^{2+}}$ ($100\,\mathrm{pm}$) in bones, and $\mathrm{F^-}$ replaces $\mathrm{OH^-}$ in tooth enamel.

**Atomic spectrometry.** The alkali metals (small $I_1$) are partly ionised in a flame; this is suppressed by adding $\mathrm{CsCl}$: caesium, with the smallest $I_1$, is itself ionised and fills the flame with electrons, which push back the ionisation of the analyte.

**Rechargeable batteries.** Lithium is the lightest metal and has a small $I_1$, so lithium batteries are light and hold a lot of energy per kilogram.

## Drugače: Korak za korakom s številkami

Use the difference in electronegativity to rank the bonds $\mathrm{C{-}H}$, $\mathrm{H{-}Cl}$, $\mathrm{H{-}F}$ and $\mathrm{Na{-}Cl}$ by polarity.

1. $\mathrm{C{-}H}$: $\Delta\chi = 2.55 - 2.20 = 0.35$ → almost non-polar.
2. $\mathrm{H{-}Cl}$: $\Delta\chi = 3.16 - 2.20 = 0.96$ → polar covalent.
3. $\mathrm{H{-}F}$: $\Delta\chi = 3.98 - 2.20 = 1.78$ → very polar covalent.
4. $\mathrm{Na{-}Cl}$: $\Delta\chi = 3.16 - 0.93 = 2.23$ → ionic.
5. **Order:** $\mathrm{C{-}H} < \mathrm{H{-}Cl} < \mathrm{H{-}F} < \mathrm{Na{-}Cl}$.
6. **Fraction of ionic character** according to Pauling, $1 - \mathrm{e}^{-(\Delta\chi)^2/4}$: about $3\,\%$, $21\,\%$, $55\,\%$ and $71\,\%$. No bond is $100\,\%$ ionic.

## Drugače: Bolj natančno

**What exactly we measure.** We measure $I$ by photoelectron spectroscopy, $I = h\nu - E_\mathrm{k}$; the peaks for all the subshells are direct proof of the shell structure. At $298\,\mathrm{K}$ the enthalpy of ionisation is larger by $\tfrac52RT \approx 6\,\mathrm{kJ/mol}$.

**Koopmans' approximation.** $I \approx -\varepsilon$ of the orbital; for hydrogen exactly $1312\,\mathrm{kJ/mol}$, while a hydrogen-like model gives the rough estimate $I \approx 1312\,\mathrm{kJ/mol} \cdot Z_\mathrm{eff}^2/n^2$. The Mulliken scale $\chi_\mathrm{M} = \tfrac12(I + A)$ relates electronegativity to $I$ and the affinity.

**The lanthanoid contraction and relativistic effects.** The poor shielding by $4f$ electrons makes hafnium and zirconium almost equal in size and chemically similar. In Au, Hg and Pb the $6s$ electrons contract because of relativistic effects; this is why gold is noble and mercury is liquid.

## Preveri se

? Which atom has the largest radius?
- sodium
~ Sodium is the highest in the group (shell $n = 3$) and is the smallest of those listed; perhaps you mixed up the direction of the trend.
- potassium
~ Potassium is larger than sodium, but caesium has two more shells, so it is larger still.
+ caesium
> Shells are added down a group, so caesium ($n = 6$) is the largest.

? Why does oxygen have a smaller first ionisation energy than nitrogen?
- because oxygen has a smaller nuclear charge
~ Quite the opposite: oxygen has $Z = 8$, nitrogen $Z = 7$; the larger charge would in fact increase the energy.
+ because one $2p$ orbital of oxygen contains two electrons that repel each other
- because the oxygen atom is larger than the nitrogen atom
~ Oxygen is in fact slightly smaller than nitrogen; the cause is the repulsion in the doubly occupied $2p$ orbital.
> Oxygen has $2p^4$: one pair of electrons in the same orbital, and the repulsion within the pair makes removal easier. Nitrogen has a half-filled $2p^3$ subshell.

? Which is the correct order of the radii of the isoelectronic species?
+ $\mathrm{Na^+} < \mathrm{F^-} < \mathrm{O^{2-}}$
- $\mathrm{O^{2-}} < \mathrm{F^-} < \mathrm{Na^+}$
~ The order is reversed: for the same number of electrons a larger nuclear charge shrinks the species, so $\mathrm{Na^+}$ is the smallest.
- $\mathrm{F^-} < \mathrm{Na^+} < \mathrm{O^{2-}}$
~ $\mathrm{Na^+}$ has the largest nuclear charge ($Z = 11$) and is therefore smaller than $\mathrm{F^-}$, not larger.
> They all have $10$ electrons; the largest nuclear charge ($Z = 11$) pulls them in the most, so $\mathrm{Na^+}$ is the smallest.

? Which element has the largest electronegativity?
- oxygen
~ Oxygen is the second most electronegative ($3.44$), but fluorine is even further to the right in the same period.
- chlorine
~ Chlorine is in the same group as fluorine but one shell lower; electronegativity decreases down a group.
+ fluorine
> Fluorine is at the top right (leaving out the noble gases) and has $\chi = 3.98$.

? An element has successive ionisation energies $I_1 = 496$, $I_2 = 4562$ and $I_3 = 6910\,\mathrm{kJ/mol}$. Which group is it in?
+ group 1
- group 2
~ For group 2 the large jump would have to come only between $I_2$ and $I_3$; here it is already between $I_1$ and $I_2$.
- group 13
~ The number of values given does not tell you the number of valence electrons; what counts is where the largest jump is.
> The largest jump is between $I_1$ and $I_2$ ($4562/496 \approx 9.2$): one valence electron, so it is sodium in group 1.

:::simboli
Z_\mathrm{eff} | effective nuclear charge | Z_\mathrm{eff} = Z - S | – | in units of the elementary charge
Z | atomic number of the element | | – | number of protons in the nucleus
S | shielding constant | S = 0.35\,N_{n} + 0.85\,N_{n-1} + 1.00\,N_{\le n-2} | – | according to Slater's rules
N_{n} | number of other electrons in the same shell n | | –
N_{n-1} | number of electrons in the shell n − 1 | | –
N_{\le n-2} | number of electrons in the shells n − 2 and below | | –
n | principal quantum number of the outer shell | | – | equal to the period number
r | radius of an atom or ion | | pm
\Delta H | enthalpy change on ionisation or electron gain | | kJ/mol | ionisation: ΔH ≈ I₁ > 0 (energy is consumed); electron gain: ΔH ≈ −Eₑₐ
I_1 | first ionisation energy | | kJ/mol | smallest for the alkali metals
I_2 | second ionisation energy | | kJ/mol
I_3 | third ionisation energy | | kJ/mol
I_k | k-th ionisation energy | | kJ/mol
I_{k+1} | (k + 1)-th ionisation energy | | kJ/mol
k | sequence number of the electron removed | | – | large jump after Iₖ: k valence electrons
E | energy for removing three electrons | E = I_1 + I_2 + I_3 | kJ/mol
\chi | electronegativity | | –
\Delta\chi | difference in electronegativity of the bonded atoms | \Delta\chi = \lvert\chi_\mathrm{A} - \chi_\mathrm{B}\rvert | – | a larger Δχ means a more ionic bond
\chi_\mathrm{A}, \chi_\mathrm{B} | electronegativities of the bonded atoms A and B | | –
D | bond dissociation energy | | kJ/mol | e.g. D(A−B) for the bond between A and B
:::
