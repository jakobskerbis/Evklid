---
izvirnik: 3435eb0b0562
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You pluck the open A string of a guitar. You hear a note at $110\,\mathrm{Hz}$, and along with it some faint higher tones: $220\,\mathrm{Hz}$, $330\,\mathrm{Hz}$, $440\,\mathrm{Hz}$. This string never plays a tone at $150\,\mathrm{Hz}$. It is fixed at both ends, so the only waves that persist on it are those for which a whole number of half-wavelengths fits onto the string.

In the evening you walk past an old sodium-vapour street lamp. It shines almost only yellow, at a wavelength of $589\,\mathrm{nm}$. You will never get green or blue light from it, no matter how much you heat it.

These seem to have nothing in common. But both are about the same idea: **a trapped wave has only certain allowed states**. The string is trapped between two fixed ends, and an electron is trapped near the nucleus. This idea explains why the elements in the periodic table are arranged the way they are, why sodium easily gives up an electron and why fluorine pulls electrons towards itself. In competitions it leads to problems in which you work out from a series of numbers which element is hiding behind the letter X.

## Razlaga

**A tempting picture.** Most people imagine the atom as a small solar system: the electrons circle in orbits, a shell is an orbit, and the more protons the nucleus has, the more strongly it holds all the electrons. Two things would follow from this picture. An electron could have any energy. The first ionisation energy would increase steadily across a period. Both predictions are wrong. Let us correct them one at a time.

**1. The electron as a standing wave.** The tone of a string is described by one whole number: which overtone is sounding. An electron is trapped in three dimensions, so it is described by three whole numbers, and a fourth is added by its own angular momentum, its spin. These are the **quantum numbers**:

| Number | Values | Tells you |
|---|---|---|
| principal $n$ | $1, 2, \ldots$ | the shell |
| angular momentum $l$ | $0, 1, \ldots, n-1$ | the shape |
| magnetic $m_l$ | $-l \ldots +l$ | the orientation |
| spin $m_s$ | $\pm\frac{1}{2}$ | the spin |

The principal number also largely determines the energy of the electron. An **orbital** is a region around the nucleus determined by $n$, $l$ and $m_l$. Electrons with the same $n$ and $l$ form a **subshell**. We label the values $l = 0, 1, 2, 3$ with the letters $s, p, d, f$. Because $m_l$ has exactly $2l + 1$ values, an $s$ subshell has one orbital, $p$ three, $d$ five and $f$ seven.

The **Pauli exclusion principle** says that no two electrons in an atom have all four quantum numbers the same. So there are at most two electrons in one orbital, with opposite spins. Shell $n$ has in total

$$N_\mathrm{orb} = n^2$$

orbitals and therefore at most $2n^2$ electrons.

**Hund's rule** tells us how a subshell fills: the electrons first each occupy their own orbital with the same spin, and only then do they pair up in the orbitals.

**2. Ionisation energy.** The **first ionisation energy** $E_{\mathrm{i},1}$ is the energy we use for 1 mol of atoms in the gaseous state to each give up one electron:

$$\mathrm{X(g)} \rightarrow \mathrm{X^+(g)} + \mathrm{e^-}$$

The process is endothermic, so $E_{\mathrm{i},1}$ is always positive. The second ionisation energy $E_{\mathrm{i},2}$ removes an electron from the ion $\mathrm{X^+}$, the third from $\mathrm{X^{2+}}$, and so on.

How strongly an outer electron feels the nucleus is given by the **effective nuclear charge**. The inner electrons shield the charge of the nucleus:

$$Z_\mathrm{eff} \approx Z - S$$

Here $Z$ is the atomic number and $S$ is the number of inner electrons. For sodium $Z_\mathrm{eff} \approx 11 - 10 = 1$, for chlorine $Z_\mathrm{eff} \approx 17 - 10 = 7$. Across a period $Z_\mathrm{eff}$ increases, while the shell stays the same. So the ionisation energy broadly increases. Down a group the outer electron is in a higher shell, further from the nucleus, so the ionisation energy decreases.

:::risba stolpci
opis: First ionisation energies of the elements of period 2 in kJ/mol: Li 520, Be 900, B 801, C 1086, N 1402, O 1314, F 1681, Ne 2081. The trend is upwards, but boron is lower than beryllium and oxygen is lower than nitrogen.
podnapis: First ionisation energy in period 2
os: kJ/mol
korak: 500
stolpec: Li | 520
stolpec: Be | 900
stolpec: B | 801
stolpec: C | 1086
stolpec: N | 1402
stolpec: O | 1314
stolpec: F | 1681
stolpec: Ne | 2081
:::

The trend is upwards, but with two dips. Boron is lower than beryllium: its last electron is in the $2p$ subshell, which has a higher energy than $2s$ and is partly shielded by the $2s$ electrons.

:::premisli
Oxygen has one more proton than nitrogen, and yet a lower first ionisation energy. Why? Think about how the electrons are arranged in $2p$.
---
Nitrogen has $2p^3$: according to Hund's rule there is one electron in each of the three $2p$ orbitals. Oxygen has $2p^4$, so there are two electrons in one orbital. They repel each other, so one of them is easier to remove, even though the nuclear charge is greater.
:::

**Successive ionisation energies** always increase, because you are removing an electron from an increasingly positive ion. But when you start removing from an inner shell with the electron configuration of a noble gas, the ionisation energy jumps by several times. The number of electrons before this jump is the number of valence electrons.

**3. Electronegativity.** **Electronegativity** $\chi$ tells us how strongly an atom in a bond pulls the shared electron pair towards itself. It increases to the right across a period and up a group, for the same reasons as ionisation energy. Fluorine has the highest, $\chi = 3.98$.

Pauling calculated it from bond energies. If atoms A and B shared the electrons completely equally, the energy of the A–B bond would be the average of the energies of the A–A and B–B bonds. The real bond is stronger. The excess $\Delta$ comes from the unequal sharing of the electrons:

$$\Delta = D_\mathrm{AB} - \frac{D_\mathrm{AA} + D_\mathrm{BB}}{2}$$

$$|\chi_\mathrm{A} - \chi_\mathrm{B}| = \sqrt{\frac{\Delta}{96.5\,\mathrm{kJ/mol}}}\qquad (\Delta \ge 0)$$

The number $96.5\,\mathrm{kJ/mol}$ is $1\,\mathrm{eV}$ per particle, converted to a mole. We fix the scale by the agreement that $\chi(\mathrm{H}) = 2.20$.

:::premisli
Chlorine has 17 protons, fluorine only 9. Estimate $Z_\mathrm{eff}$ for both. If it is the same, what then decides that fluorine has the greater electronegativity?
---
Both have $Z_\mathrm{eff} \approx 7$, because the inner electrons shield all the other protons. Fluorine's valence electrons are in the $n = 2$ shell, chlorine's in $n = 3$. In fluorine the shared pair is closer to the nucleus, so the nucleus attracts it more strongly.
:::

## Rešeni primeri

### Example 1: the capacity of a shell

How many subshells, how many orbitals and at most how many electrons does the shell $n = 4$ have?

**Podatki:** principal quantum number $n = 4$
**Iščemo:** the possible values of $l$, the number of orbitals $N_\mathrm{orb}$, the maximum number of electrons

:::formula
$l = 0, 1, \ldots, n - 1$; each subshell has $2l + 1$ orbitals; there are at most 2 electrons in an orbital.
:::

**Rešitev:**

1. For $n = 4$ we have $l = 0, 1, 2, 3$, so four subshells: $4s$, $4p$, $4d$, $4f$.
2. The numbers of orbitals in the subshells are $1, 3, 5, 7$, because $m_l$ has $2l + 1$ values in each.
3. In total: $1 + 3 + 5 + 7 = 16$, which agrees with $n^2 = 16$.
4. There are at most $2 \cdot 16 = 32$ electrons, because each orbital holds at most two.
5. Answer: the shell $n = 4$ has 4 subshells, 16 orbitals and room for at most 32 electrons.

### Example 2: element X from successive ionisation energies

Element X is in period 3. Its first four ionisation energies are $578$; $1817$; $2745$ and $11577\,\mathrm{kJ/mol}$. Which element is X?

**Podatki:** period 3; $E_{\mathrm{i},1} = 578\,\mathrm{kJ/mol}$, $E_{\mathrm{i},2} = 1817\,\mathrm{kJ/mol}$, $E_{\mathrm{i},3} = 2745\,\mathrm{kJ/mol}$, $E_{\mathrm{i},4} = 11577\,\mathrm{kJ/mol}$
**Iščemo:** the number of valence electrons, the group and element X

:::formula
Calculate the quotients $\dfrac{E_{\mathrm{i},k+1}}{E_{\mathrm{i},k}}$. The largest quotient shows the transition to an inner shell.
:::

**Rešitev:**

1. $\dfrac{E_{\mathrm{i},2}}{E_{\mathrm{i},1}} = \dfrac{1817}{578} \approx 3.14$
2. $\dfrac{E_{\mathrm{i},3}}{E_{\mathrm{i},2}} = \dfrac{2745}{1817} \approx 1.51$
3. $\dfrac{E_{\mathrm{i},4}}{E_{\mathrm{i},3}} = \dfrac{11577}{2745} \approx 4.22$, the largest jump.
4. There are three electrons before the jump, so X has three valence electrons. The first quotient is also large, but it is only the transition from $3p$ to $3s$ in the same shell.
5. Answer: X is in group 13 and period 3; it is aluminium, $\mathrm{Al}$.

### Example 3: light that ionises sodium

The first ionisation energy of sodium is $496\,\mathrm{kJ/mol}$. What is the longest wavelength of light that still ionises a sodium atom? What is its frequency compared with concert pitch, $440\,\mathrm{Hz}$? Is sodium ionised by its own yellow light at $589\,\mathrm{nm}$?

**Podatki:** $E_{\mathrm{i},1} = 496\,\mathrm{kJ/mol}$, $N_\mathrm{A} = 6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$, $h = 6.626 \cdot 10^{-34}\,\mathrm{J\,s}$, $c = 2.998 \cdot 10^{8}\,\mathrm{m/s}$, $f_\mathrm{a} = 440\,\mathrm{Hz}$, $\lambda_\mathrm{yellow} = 589\,\mathrm{nm}$
**Iščemo:** the longest wavelength $\lambda$, the frequency $f$ and a yes/no answer

:::formula
The energy per atom $E = \dfrac{E_{\mathrm{i},1}}{N_\mathrm{A}}$; the photon energy $E = hf = \dfrac{hc}{\lambda}$
:::

**Rešitev:**

1. The ionisation energy is given per mole, but one photon ionises one atom: $E = \dfrac{496\,000\,\mathrm{J/mol}}{6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}} \approx 8.24 \cdot 10^{-19}\,\mathrm{J}$.
2. A longer wavelength means less energy, so the limiting photon carries exactly $E$: $\lambda = \dfrac{hc}{E} \approx 2.41 \cdot 10^{-7}\,\mathrm{m} = 241\,\mathrm{nm}$. This is ultraviolet light.
3. Frequency: $f = \dfrac{E}{h} \approx 1.24 \cdot 10^{15}\,\mathrm{Hz}$, which is approximately $2.8 \cdot 10^{12}$ times more than $440\,\mathrm{Hz}$.
4. The yellow light has $589\,\mathrm{nm} > 241\,\mathrm{nm}$, so less energy per photon. It can only excite the atom ($3s \rightarrow 3p$); it cannot ionise it.
5. Answer: sodium is ionised by light with a wavelength of up to $241\,\mathrm{nm}$ (a frequency of at least $1.24 \cdot 10^{15}\,\mathrm{Hz}$); its own yellow light does not ionise it.

### Example 4: your turn

Determine the electronegativity of chlorine from bond energies: $D(\mathrm{H{-}Cl}) = 431\,\mathrm{kJ/mol}$, $D(\mathrm{H{-}H}) = 436\,\mathrm{kJ/mol}$, $D(\mathrm{Cl{-}Cl}) = 242\,\mathrm{kJ/mol}$, $\chi(\mathrm{H}) = 2.20$.

**Podatki:** $D_\mathrm{HCl} = 431\,\mathrm{kJ/mol}$, $D_\mathrm{HH} = 436\,\mathrm{kJ/mol}$, $D_\mathrm{ClCl} = 242\,\mathrm{kJ/mol}$, $\chi(\mathrm{H}) = 2.20$
**Iščemo:** $\chi(\mathrm{Cl})$

:::formula
$\Delta = D_\mathrm{AB} - \dfrac{D_\mathrm{AA} + D_\mathrm{BB}}{2}$, $|\chi_\mathrm{A} - \chi_\mathrm{B}| = \sqrt{\dfrac{\Delta}{96.5\,\mathrm{kJ/mol}}}$
:::

**Rešitev:**

1. The average of the non-polar bonds: $\dfrac{436 + 242}{2} = 339$, in $\mathrm{kJ/mol}$.
2. The excess: $\Delta = 431 - 339 = 92$, in $\mathrm{kJ/mol}$.
3. Chlorine is a non-metal at the top right, so it will have a greater electronegativity than hydrogen. Calculate the difference and $\chi(\mathrm{Cl})$ yourself, then check:

:::premisli
What is $\chi(\mathrm{Cl})$?
---
$|\chi_\mathrm{Cl} - \chi_\mathrm{H}| = \sqrt{\dfrac{92}{96.5}} \approx 0.98$, so $\chi(\mathrm{Cl}) \approx 2.20 + 0.98 = 3.18$. Tables give $3.16$: the method is good to within a few hundredths.
:::

## Pogoste napake

- **“Ionisation energy always increases across a period.”** Anyone who reasons like this puts $\mathrm{Mg}$ before $\mathrm{Al}$. The dips at groups 13 and 16 are real: an electron in a new $p$ subshell and the first paired $p$ electron leave more easily. Before you put elements in order, check which element starts a $p$ subshell or pairs electrons in it for the first time.
- **“More protons mean a stronger attraction.”** Down a group $Z$ increases, but the ionisation energy and the electronegativity decrease. What counts is $Z_\mathrm{eff}$ and the distance from the nucleus, not the bare number of protons.
- **Wrong values of $l$ and $m_l$.** A $2d$ orbital does not exist, because $l \le n - 1$. The values of $m_l$ go from $-l$ to $+l$, not from $0$ to $l$, so $p$ has three orbitals, not two.
- **The jump in the wrong place.** With successive ionisation energies, the number of valence electrons equals the number of energies *before* the largest jump. Anyone who also counts the energy after the jump gets a group that is too high.
- **Pauling without the square root or without $96.5$.** The difference in electronegativity is the square root of $\Delta$ in electronvolts. Without the root you get the wrong difference, and without the division an absurdly large one.

## Povzetek

- The state of an electron is described by four quantum numbers: $n \ge 1$, $0 \le l \le n - 1$, $-l \le m_l \le l$, $m_s = \pm\frac{1}{2}$.
- A subshell has $2l + 1$ orbitals, a shell has $n^2$ orbitals and at most $2n^2$ electrons (Pauli principle).
- The first ionisation energy increases across a period (larger $Z_\mathrm{eff}$) and decreases down a group (larger $n$); there are dips at groups 13 and 16.
- Successive ionisation energies increase; the largest jump shows the number of valence electrons.
- Electronegativity increases to the right and upwards; the Pauling difference is $\sqrt{\Delta / 96.5\,\mathrm{kJ/mol}}$, where $\Delta$ is the excess bond energy.

## Drugače: Kot zgodba

The electron Nejc lives in a sodium atom, in the $3s$ orbital. Below him are ten electrons in the shells $n = 1$ and $n = 2$. When he looks towards the nucleus, he can hardly see the eleven protons: ten of them are hidden by his neighbours below. He feels the attraction of only one charge. When an ultraviolet photon with enough energy arrives, Nejc leaves without difficulty. That is $496\,\mathrm{kJ/mol}$.

His neighbour Ana stays behind in the $2p$ orbital. She is in the $n = 2$ shell, right next to the nucleus, and has nobody above her. She is shielded only by the two electrons in the $n = 1$ shell, so she feels almost nine protons. To leave, she needs more than nine times as much energy: $4562\,\mathrm{kJ/mol}$.

Chlorine's electron in $3p$ has a different fate. There are ten electrons below it too, but the nucleus has 17 protons, so it feels seven charges. Not only is it reluctant to leave: when chlorine forms a bond with hydrogen, it pulls the shared pair towards itself. This is how the story of electronegativity begins.

## Drugače: Korak za korakom s številkami

You always solve “how many electrons can have …” problems in the same way. Example: how many electrons can have $n = 4$ and $m_l = 0$?

1. Write down the allowed $l$ for the given $n$: $l = 0, 1, 2, 3$.
2. For each $l$ check whether it allows the given $m_l$. All four allow the value $m_l = 0$.
3. Each allowed pair $(l, m_l)$ is one orbital: 4 orbitals.
4. Multiply by 2 because of spin: $4 \cdot 2 = 8$ electrons.
5. If $m_s$ is also given, do not multiply by 2.

One more example with the same procedure: $n = 3$, $m_s = +\frac{1}{2}$. The shell has $3^2 = 9$ orbitals, and in each there is one electron with $m_s = +\frac{1}{2}$. The answer is 9.

## Preveri se

? A guitarist plays a harmonic: the string vibrates with three half-wavelengths. For an electron, a whole number plays a similar role. The electron is in a $3p$ orbital. Which quantum number tells you that the orbital is of type $p$ and not $s$ or $d$?
- the principal quantum number $n = 3$
~ $n$ gives the shell and the size of the orbital. In the $n = 3$ shell there are $s$, $p$ and $d$ orbitals.
+ the angular momentum quantum number $l = 1$
- the magnetic quantum number $m_l$
~ $m_l$ only tells you how the orbital is oriented in space, for example $p_x$ or $p_z$.
- the spin quantum number $m_s$
~ $m_s$ describes the electron, not the shape of the orbital; there can be two electrons with different $m_s$ in the same orbital.
> The shape of the orbital is determined by $l$: $l = 0$ is $s$, $l = 1$ is $p$, $l = 2$ is $d$.

? Put the elements in order of first ionisation energy, from smallest to largest.
1. $\mathrm{Na}$
2. $\mathrm{Al}$
3. $\mathrm{Mg}$
4. $\mathrm{Si}$
> $\mathrm{Na}$ $496$, $\mathrm{Al}$ $578$, $\mathrm{Mg}$ $738$, $\mathrm{Si}$ $786\,\mathrm{kJ/mol}$. Aluminium is below magnesium because its last electron is in the new $3p$ subshell.

? What happens to the first ionisation energy when you go from nitrogen ($Z = 7$) to oxygen ($Z = 8$) in period 2?
- It increases, because oxygen has one more proton.
~ This is the general trend, but here it is outweighed by the repulsion of two electrons in the same $2p$ orbital.
+ It decreases, because in oxygen there are for the first time two electrons in one $2p$ orbital, and they repel each other.
- It stays the same, because both elements are in the same shell.
~ The same shell does not mean the same energy: $Z_\mathrm{eff}$ and the arrangement of the electrons change.
- It jumps sharply, because oxygen starts a new shell.
~ You see a large jump in the *successive* ionisation energies of the same atom, when you remove electrons from an inner shell. Oxygen does not start a new shell.
> Nitrogen: $1402$, oxygen: $1314\,\mathrm{kJ/mol}$. The paired electron in $2p^4$ is easier to remove.

? The bars show the first four successive ionisation energies of element X from period 3. How many valence electrons does X have?
:::risba stolpci
opis: Successive ionisation energies of element X in kJ/mol: first 738, second 1451, third 7733, fourth 10543.
os: kJ/mol
korak: 2000
stolpec: 1. | 738
stolpec: 2. | 1451
stolpec: 3. | 7733
stolpec: 4. | 10543
:::
= 2 | 0
~ 3 | You are also counting the third energy, which is already after the jump. The valence electrons are those before the jump.
~ 4 | Not all the electrons shown are valence electrons. Find the largest jump between neighbouring bars.
~ 1 | The second energy is twice as large as the first, but that is the usual increase. The real jump is between the second and the third, by a factor of about 5.
> Between the 2nd and 3rd energies there is a jump by a factor of $7733 / 1451 \approx 5.3$. X has two valence electrons: it is magnesium.

? The bond energies are $D(\mathrm{H{-}Br}) = 366\,\mathrm{kJ/mol}$, $D(\mathrm{H{-}H}) = 436\,\mathrm{kJ/mol}$ and $D(\mathrm{Br{-}Br}) = 193\,\mathrm{kJ/mol}$, $\chi(\mathrm{H}) = 2.20$. Calculate the Pauling electronegativity of bromine to two decimal places.
= 2.93 | 0.02
~ 2.73 | You forgot the square root: $\frac{51.5}{96.5} \approx 0.53$ is the square of the difference, not the difference.
~ 9.38 | You forgot to divide by $96.5\,\mathrm{kJ/mol}$, so the difference is absurdly large.
~ 1.47 | You subtracted the difference. Bromine is more electronegative than hydrogen, so you add it.
> $\Delta = 366 - \frac{436 + 193}{2} = 51.5\,\mathrm{kJ/mol}$, $\sqrt{51.5 / 96.5} \approx 0.73$, $\chi(\mathrm{Br}) \approx 2.93$ (in tables $2.96$).

<<RACUN
vrednost: 11-10 | 1
vrednost: 17-10 | 7
vrednost: 1+3+5+7 | 16
vrednost: 2*16 | 32
vrednost: 1817/578 | 3.14
vrednost: 2745/1817 | 1.51
vrednost: 11577/2745 | 4.22
vrednost: 496000/(6.022*10^23) | 8.24*10^-19
vrednost: 6.626*10^-34*2.998*10^8*6.022*10^23/496000 | 2.41*10^-7
vrednost: 496000/(6.022*10^23*6.626*10^-34) | 1.24*10^15
vrednost: 496000/(6.022*10^23*6.626*10^-34)/440 | 2.8*10^12
vrednost: (436+242)/2 | 339
vrednost: 431-339 | 92
vrednost: 2.20+sqrt(92/96.5) | 3.18
vrednost: 4562/496 | 9.2
vrednost: 7733/1451 | 5.3
vrednost: 366-(436+193)/2 | 51.5
vrednost: 2.20+sqrt(51.5/96.5) | 2.93
>>

:::simboli
N_\mathrm{orb} | number of orbitals in a shell | N_\mathrm{orb} = n^2 | – |
n | principal quantum number | | – | shell: $1, 2, 3, \ldots$
l | angular momentum quantum number | | – | from $0$ to $n - 1$
m_l | magnetic quantum number | | – | from $-l$ to $+l$
m_s | spin quantum number | | – | $+\frac{1}{2}$ or $-\frac{1}{2}$
Z_\mathrm{eff} | effective nuclear charge | Z_\mathrm{eff} \approx Z - S | – | the charge felt by an outer electron
Z | atomic number | | – |
S | number of inner electrons (shielding) | | – |
D_\mathrm{AB} | energy of the A–B bond | | kJ/mol |
D_\mathrm{AA}, D_\mathrm{BB} | energy of the non-polar A–A or B–B bond | | kJ/mol |
\chi_\mathrm{A}, \chi_\mathrm{B} | electronegativity of atom A or B | | – | Pauling scale, $\chi(\mathrm{H}) = 2.20$
E_{\mathrm{i},1} | first ionisation energy | | kJ/mol | per mole of atoms in the gas
E_{\mathrm{i},k} | $k$-th successive ionisation energy | | kJ/mol |
E | energy of a photon or of ionising one atom | E = hf = \frac{hc}{\lambda} | J |
N_\mathrm{A} | Avogadro constant | | mol^{-1} | $6.022 \cdot 10^{23}\,\mathrm{mol^{-1}}$
h | Planck constant | | J\,s | $6.626 \cdot 10^{-34}\,\mathrm{J\,s}$
f | frequency of the light | f = \frac{E}{h} | Hz |
c | speed of light | | m/s |
\lambda | wavelength of the light | \lambda = \frac{hc}{E} | m |
:::
