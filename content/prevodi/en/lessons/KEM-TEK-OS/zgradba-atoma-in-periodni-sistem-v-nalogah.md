---
izvirnik: b93914cbc21b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At a hotel on holiday you are given the key to room 305. Before you even step into the lift, you know two things: the room is on the third floor and it is the fifth one along the corridor. The tourist map of the town says that the museum is in square C4. Again, two pieces of information tell you where to look, without you having to know the streets.

Both situations hide the same idea: **position carries information**. The periodic table is exactly such a map. The row (period) and the column (group) of an element tell you how many shells its atom has, how many electrons are in the outer shell, whether it is a metal and what kind of ion it will form. Competition problems often revolve around exactly this: read the structure from the position, or find the position from the structure.

The second twist is **isotopes**. Two travellers have the same name in their passports but suitcases of different weight. The name is the same, the mass is not. Atoms of the same element can also have different masses.

## Razlaga

**The atom in a picture.** Every atom has a tiny **nucleus** at its centre. It contains **protons** (positive, p⁺) and **neutrons** (no charge, n⁰). Around the nucleus, **electrons** (negative, e⁻) are arranged in **shells**. Draw a sulfur atom like a target:

:::risba atom
opis: A sulfur atom drawn as a target. At the centre is the nucleus with 16 protons. Around it are three circles: the first (K shell) has 2 electrons, the second (L shell) has 8, the third (M shell) has 6.
jedro: 16 p⁺
lupine: 2, 8, 6
:::

The atom as a whole has no charge, so it has as many electrons as protons. The number of protons is the **atomic number**. It determines the element: every atom with 16 protons is sulfur, regardless of everything else.

Shells fill from the inside out. The first can hold at most 2 electrons, the second at most 8, and in the first twenty elements the third also holds at most 8. The electrons in the last shell are the **outer** (valence) electrons. They decide how the atom behaves in reactions.

**The periodic table as a map.** The third row of the periodic table, in order:

| Element | Protons | e⁻ arrangement | Outer e⁻ |
|---|---|---|---|
| Na | 11 | 2, 8, 1 | 1 |
| Mg | 12 | 2, 8, 2 | 2 |
| Al | 13 | 2, 8, 3 | 3 |
| Si | 14 | 2, 8, 4 | 4 |
| P | 15 | 2, 8, 5 | 5 |
| S | 16 | 2, 8, 6 | 6 |
| Cl | 17 | 2, 8, 7 | 7 |
| Ar | 18 | 2, 8, 8 | 8 |

They all have three shells because they are in **period 3**. The period number is the number of shells. The number of outer electrons, however, goes up by one with each step to the right. The **main groups** are groups 1, 2 and 13 to 18. In them, the number of outer electrons is the last digit of the group number: sodium in group 1 has 1, aluminium in group 13 has 3, sulfur in group 16 has 6. In the old notation these are groups I A, III A and VI A, where the numeral is simply the number of outer electrons. The exception is helium: it is in group 18 but has only 2 electrons.

**Directions on the map.** On a map you know that north is at the top. In the periodic table there are three “directions”:

- **Down a group**, the atom gains one more shell. It is therefore **larger**, the outer electrons are further from the nucleus and the nucleus holds them more weakly.
- **To the right across a period**, the number of shells stays the same, but there are more and more protons. The nucleus attracts the electrons more strongly, so the atom gets **smaller**.
- **Metallic character** (how readily an atom gives away its outer electrons) increases downwards and to the left. Metals are on the left and at the bottom, non-metals at the top right.

This explains why potassium is more reactive than sodium: its only outer electron is further from the nucleus, so it gives it away more easily. With the halogens (group 17) it is the other way round. Fluorine is the most reactive because it is small and the electron it accepts comes close to the nucleus.

:::premisli
Bromine is in group 17, just below chlorine. Predict: will it react with sodium more or less vigorously than chlorine? Why?
---
Less vigorously. Bromine has one more shell, so the electron it accepts ends up further from the nucleus and the nucleus attracts it more weakly. For non-metals, which accept electrons, reactivity decreases down the group; for the metals of group 1, which give them away, it increases.
:::

**Ions.** An atom can give away or accept electrons, but it never changes its protons. This produces an **ion**, a particle with a charge. The metals on the left give away their outer electrons and become **positive** ions: Na⁺, Mg²⁺, Al³⁺. The non-metals on the right accept electrons until they have eight and become **negative** ions: Cl⁻, S²⁻. An ion often has the same electron arrangement as the nearest noble gas (group 18). Mg²⁺ has the arrangement 2, 8 like neon, S²⁻ has 2, 8, 8 like argon. But the ion remains magnesium or sulfur, because it still has its own protons.

**Isotopes.** Atoms of the same element have the same number of protons, but they can have different numbers of neutrons. We call such atoms **isotopes**. Chlorine has two: one has 18 neutrons, the other 20. Chemically they behave the same because they have the same number of electrons, but their masses are different.

The sum of protons and neutrons is the **mass number**. The mass of the electrons is negligible in comparison. Chlorine with 18 neutrons has mass number 35 (17 protons and 18 neutrons), so we call it chlorine-35; the other is chlorine-37. The **relative atomic mass** in the periodic table is the average of the masses of the isotopes, but **weighted** by their fractions: the more abundant isotope counts for more. Chlorine-35 is more abundant, so the average is closer to 35 than to 37:

:::risba premica
opis: A number line from 34 to 38. The two isotopes of chlorine are marked: Cl-35 at 35 (75 per cent of atoms) and Cl-37 at 37 (25 per cent of atoms). The average relative atomic mass 35.5 lies a quarter of the way from 35 to 37.
od: 34
do: 38
točka: 35 | Cl-35 (75%) | modra
točka: 37 | Cl-37 (25%) | modra
oznaka: 35,5 | 35,5
:::

:::premisli
Where on this line would the average lie if there were exactly half of each isotope? What does it tell you about the fractions if the average is closer to 37?
---
With half of each, the average would be exactly in the middle, at 36. If the average is closer to 37, the heavier isotope, chlorine-37, predominates.
:::

In the simulation below, “Atom, ions and isotopes”, build an atom by adding particles. Add one neutron to the nucleus and watch: the name of the element stays the same, only the mass number changes. Then take away one electron and watch how a charge appears.

**Writing it in symbols.** Now that you have the picture, here is the short notation. We write an isotope as $^{A}_{Z}\mathrm{X}$: at the top is the mass number $A$, at the bottom the atomic number $Z$, for example $^{37}_{17}\mathrm{Cl}$. From this you get the number of neutrons:

$$N = A - Z$$

An ion with charge $q$ (for Al³⁺ it is $q = +3$, for S²⁻ it is $q = -2$) has this many electrons:

$$n_e = Z - q$$

For an element with two isotopes with fractions $x_1$ and $x_2$ ($x_1 + x_2 = 1$), the relative atomic mass is

$$A_r = x_1 \cdot A_1 + x_2 \cdot A_2$$

where we simply take the mass number of an isotope as its mass. This is an approximation that is good enough for primary-school competitions. For the chlorine on the number line we get $A_r = 0.75 \cdot 35 + 0.25 \cdot 37 = 35.5$.

## Rešeni primeri

### Example 1 (easier): aluminium in an aeroplane

The fuselage of an aeroplane is mostly made of aluminium alloys. Aluminium has only one stable isotope, $^{27}_{13}\mathrm{Al}$. In compounds it is present as the ion Al³⁺. How many protons, neutrons and electrons does this ion have?

**Podatki:** $A = 27$, $Z = 13$, charge of the ion $q = +3$
**Iščemo:** the number of protons, neutrons $N$ and electrons $n_e$

:::formula
$N = A - Z$ and $n_e = Z - q$
:::

**Rešitev:**

1. There are as many protons as the atomic number: 13. They do not change when the ion forms.
2. Neutrons: $N = 27 - 13 = 14$.
3. Electrons: the atom has 13 electrons, and the 3+ ion has given away 3 of them, so $n_e = 13 - 3 = 10$.
4. Answer: the ion Al³⁺ has 13 protons, 14 neutrons and 10 electrons.

### Example 2: coordinates for a treasure

On a GPS treasure hunt (geocaching) you get a clue: “The next treasure is hidden by the element whose ion has charge 2− and electron arrangement 2, 8, 8. The coordinates are the period and the group of this element.” Which element is it and where is it?

**Podatki:** charge of the ion $q = -2$, electron arrangement in the ion 2, 8, 8 (in total $n_e = 18$)
**Iščemo:** the element, its period and its group

:::formula
$n_e = Z - q$, so $Z = n_e + q$
:::

**Rešitev:**

1. The ion is negative, so the atom has accepted electrons. The atom has fewer of them than the ion.
2. $Z = 18 + (-2) = 16$. The element with 16 protons is sulfur, S.
3. The electron arrangement in the atom is 2, 8, 6: three shells mean period 3, six outer electrons mean group 16 (VI A).
4. Answer: the treasure is hidden by sulfur; the coordinates are period 3 and group 16.

A trap: anyone who writes $Z = 18$ gets argon. Argon does have the arrangement 2, 8, 8, but as an atom, not as a 2− ion.

### Example 3 (harder): salt from the sea

From a trip to the seaside you bring back a little jar of sea salt. Besides sodium ions it also contains magnesium ions. Magnesium ($Z = 12$) has three isotopes: 79% of the atoms are magnesium-24, 10% magnesium-25 and 11% magnesium-26. What is the relative atomic mass of magnesium? How many neutrons does the heaviest isotope have?

**Podatki:** $A_1 = 24$, $x_1 = 79\,\% = 0.79$; $A_2 = 25$, $x_2 = 10\,\% = 0.10$; $A_3 = 26$, $x_3 = 11\,\% = 0.11$; $Z = 12$
**Iščemo:** the relative atomic mass $A_r$ and the number of neutrons $N$ in magnesium-26

:::formula
$A_r = x_1 \cdot A_1 + x_2 \cdot A_2 + x_3 \cdot A_3$ and $N = A - Z$
:::

**Rešitev:**

1. We know the formula for two isotopes. With three, the idea is the same: we multiply each mass number by its fraction and add the products, so we add a third term to the formula.
2. We convert the percentages into fractions and check that together they make a whole: $0.79 + 0.10 + 0.11 = 1$.
3. $A_r = 0.79 \cdot 24 + 0.10 \cdot 25 + 0.11 \cdot 26 = 24.32$.
4. We check that it makes sense: $24.32$ is between 24 and 26, close to 24, because the lightest isotope strongly predominates. The ordinary average of the three mass numbers would give 25, which is too much.
5. Neutrons in magnesium-26: $N = 26 - 12 = 14$.
6. Answer: the relative atomic mass of magnesium is approximately $24.3$; magnesium-26 has 14 neutrons.

### Example 4: your turn – copper coins

On your travels you get foreign coins that are partly made of copper. Copper has two isotopes, copper-63 and copper-65. Their exact relative masses are $62.93$ and $64.93$, and the relative atomic mass of copper is $63.55$. What fraction of copper atoms is copper-63?

**Podatki:** $A_1 = 62.93$, $A_2 = 64.93$, $A_r = 63.55$
**Iščemo:** the fraction $x_1$ of the isotope copper-63

:::formula
$A_r = x_1 \cdot A_1 + x_2 \cdot A_2$, where $x_2 = 1 - x_1$
:::

**Rešitev:**

1. We call the unknown fraction $x_1$; the other isotope has the remainder, $1 - x_1$. Because the masses are given exactly, we use them instead of the mass numbers.
2. The equation: $62.93 \cdot x_1 + 64.93 \cdot (1 - x_1) = 63.55$.
3. Remove the brackets, solve the equation and check:

:::premisli
What is $x_1$? Does the result make sense given the position of $63.55$ between $62.93$ and $64.93$?
---
$64.93 - 2x_1 = 63.55$, so $2x_1 = 1.38$ and $x_1 = 0.69 = 69\,\%$. Copper-65 makes up $31\,\%$. It makes sense: $63.55$ is closer to the lighter isotope, so that one predominates.
:::

## Pogoste napake

- **You confuse the mass number with the number of neutrons.** For $^{23}_{11}\mathrm{Na}$ you write 23 neutrons. The mass number counts protons and neutrons together, so the number of neutrons is $23 - 11 = 12$.
- **Thinking that an ion becomes a different element.** “Mg²⁺ has 10 electrons like neon, so it is neon.” The element is determined by the protons, not the electrons. Mg²⁺ still has 12 protons and is a magnesium ion.
- **The wrong sign.** “Chlorine accepts an electron, so it is Cl⁺.” Electrons are negative: whoever accepts them becomes negative. A positive ion forms when an atom gives electrons away.
- **An ordinary average instead of a weighted one.** For chlorine you calculate $(35 + 37) : 2 = 36$. This holds only if the isotopes are equally abundant. Multiply each mass number by its fraction.
- **“More electrons, larger atom” within a period.** Chlorine has more electrons than sodium, yet it is smaller. In the same period they have the same number of shells, but chlorine has more protons, which attract the electrons more strongly.

## Povzetek

- The number of protons (atomic number $Z$) determines the element. An atom has as many electrons as protons.
- Mass number $A$ = protons + neutrons, so $N = A - Z$.
- Isotopes of the same element have the same number of protons and different numbers of neutrons.
- The relative atomic mass is a weighted average: $A_r = x_1 \cdot A_1 + x_2 \cdot A_2$ (one more term for each additional isotope).
- Shells: 2, 8, 8 (first 20 elements). Period = number of shells, main group = number of outer electrons (last digit; helium is the exception).
- Ion: metals give electrons away (positive ions), non-metals accept them (negative ions); $n_e = Z - q$.
- Down a group the atom gets larger, to the right across a period it gets smaller. Metallic character increases downwards and to the left.

## Drugače: Z analogijo

Imagine the periodic table as a hotel whose floors are numbered from the top down. The floor is the period: on the third floor all the “guests” have three shells. The door number along the corridor is the group: whoever stays at door 16 has 6 electrons in the outer shell.

The lower the floor, the more shells the atom has and the wider it is, as if every guest further down had a larger room. On the same floor, though, each next neighbour to the right “squeezes” its electrons more tightly, because it has more protons in its nucleus. That is why the apartments on the right are narrower.

Isotopes are twins in the same apartment: the same name (same number of protons), different weight (different number of neutrons).

## Drugače: Iz vsakdanjega življenja

You know the weighted average from school. If you have three fives and one two as your grades, the average is not $(5 + 2) : 2 = 3.5$ but $(3 \cdot 5 + 1 \cdot 2) : 4 = 4.25$. The more frequent grade counts for more.

It is the same with isotopes. In a heap of chlorine atoms, three out of four are lighter (35) and one out of four is heavier (37). The average is $\frac{3 \cdot 35 + 1 \cdot 37}{4} = 35.5$, the same as with the fractions $0.75$ and $0.25$.

You also meet ions every day. The label on mineral water lists magnesium (Mg²⁺), calcium (Ca²⁺) and sodium (Na⁺) ions. They are all positive because these are metals from groups 1 and 2, which readily give away their outer electrons.

## Preveri se

? In a museum on your travels you read that the age of wood is determined using the isotope carbon-14, alongside which wood contains mainly carbon-12. What do the atoms of carbon-12 and carbon-14 have in common?
- The number of neutrons.
~ The neutrons are exactly what differs: carbon-12 has 6 of them, carbon-14 has 8.
+ The number of protons.
- The mass number.
~ The mass numbers are 12 and 14, so they are different. This is the number in the name of the isotope.
> Isotopes of the same element have the same number of protons (carbon has 6); they differ in the number of neutrons and therefore in mass number.

? Put the atoms in order from largest to smallest.
1. K
2. Na
3. Mg
4. Cl
> Potassium has four shells, the other three have three. Among Na, Mg and Cl in period 3 the atom gets smaller to the right, because the nucleus has more protons and attracts the electrons more strongly.

? The picture shows an atom of an element. What happens if it gives away all the electrons in its outer shell?
:::risba atom
opis: An atom drawn as a target. The nucleus has 12 protons. The first circle has 2 electrons, the second 8, the third 2.
jedro: 12 p⁺
lupine: 2, 8, 2
:::
- It becomes a neon atom, because it now has the arrangement 2, 8.
~ The element is determined by the protons. There are still 12 of them, so it is still magnesium, only as an ion.
- It becomes the ion Mg²⁻, because it has lost two electrons.
~ Electrons are negative. Whoever gives them away is left with more positive protons, so the charge is 2+.
+ It becomes the ion Mg²⁺ with the arrangement 2, 8.
- The mass number decreases by 2.
~ The mass number counts protons and neutrons. Electrons are not included, so it does not change.
> The atom with 12 protons is magnesium. When it gives away its 2 outer electrons, it has 12 protons and 10 electrons, so its charge is $2+$, and its arrangement is 2, 8.

? How many neutrons does the ion $^{56}_{26}\mathrm{Fe}^{3+}$ have?
= 30
~ 23 | This is the number of electrons in the ion ($26 - 3$). You get the neutrons from the mass number and the atomic number.
~ 26 | This is the number of protons. The number of neutrons is $A - Z$.
~ 56 | This is the mass number, the sum of protons and neutrons.
> $N = A - Z = 56 - 26 = 30$. The charge of the ion does not affect the neutrons.

? Boron has two isotopes: 20% of the atoms are boron-10 and 80% are boron-11. What is the relative atomic mass of boron?
= 10.8 | 0.02
~ 10.5 | This is the ordinary average. The more abundant boron-11 must count for more.
~ 10.2 | You have swapped the fractions: the 80% belongs to boron-11, not boron-10.
> $A_r = 0.2 \cdot 10 + 0.8 \cdot 11 = 10.8$. The result is closer to 11 because boron-11 is more abundant.

<<RACUN
vrednost: 27-13 | 14
vrednost: 13-3 | 10
vrednost: 18+(-2) | 16
vrednost: 0.75*35+0.25*37 | 35.5
vrednost: 0.79+0.10+0.11 | 1
vrednost: 0.79*24+0.10*25+0.11*26 | 24.32
vrednost: 26-12 | 14
vrednost: 23-11 | 12
resi: 62.93*x+64.93*(1-x)=63.55 | x | 0.69
vrednost: 56-26 | 30
vrednost: 0.2*10+0.8*11 | 10.8
vrednost: (3*5+1*2)/4 | 4.25
>>

:::simboli
Z | atomic number (number of protons) | | – | determines the element
A | mass number | A = Z + N | – | protons + neutrons
N | number of neutrons | N = A - Z | –
n_e | number of electrons in the ion | n_e = Z - q | –
q | charge of the ion | | – | e.g. $+3$ for Al³⁺, $-2$ for S²⁻
A_r | relative atomic mass | A_r = x_1 \cdot A_1 + x_2 \cdot A_2 | – | weighted average of the isotopes
A_1, A_2, A_3 | mass of an individual isotope | | – | approximately the mass number of the isotope
x_1, x_2, x_3 | fraction of an individual isotope | | – | percentage divided by 100; all the fractions add up to 1
:::
