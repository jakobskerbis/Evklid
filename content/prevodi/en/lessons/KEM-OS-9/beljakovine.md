---
izvirnik: e58da34e78dc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nika plays the violin. A week before the school concert her instrument began to buzz at every louder note. The violin maker Tomaž looked at it and found the cause at once: at the edge the top plate had come unglued from the side. For the repair he did not take glue from a shop. From a cupboard he took brown grains of **hide glue**, soaked them in water and put the little pot in a water bath.

“The glue must be warm, but it must never boil,” he said. “And in thirty years' time someone will dissolve it again with heat and moisture when they open the violin for repair.”

Nika found out something else. Her strings are made of sheep gut, the hair of the bow is horsehair, and the glue is made from animal skin. All of this is made of the same kind of substance: **proteins**. Once you understand how proteins are built, you also understand why the glue holds, why you must not boil it and why egg white is hard after cooking.

## Razlaga

**First, a single example: three glycines.** Glycine $\mathrm{H_2NCH_2COOH}$ is the simplest amino acid, $M = 75\,\text{g/mol}$. You already know the peptide bond: the $\mathrm{{-}COOH}$ group of one amino acid joins with the $\mathrm{{-}NH_2}$ group of another, and a water molecule leaves. Let us join three glycines:

$$\mathrm{H_2N{-}CH_2{-}CO{-}NH{-}CH_2{-}CO{-}NH{-}CH_2{-}COOH}$$

Count: between three glycines there are **two** peptide bonds $\mathrm{{-}CO{-}NH{-}}$. So two water molecules have left ($M = 18\,\text{g/mol}$). The molar mass of the chain:

$$M = 3 \cdot 75 - 2 \cdot 18 = 189$$

So the chain has $189\,\text{g/mol}$, not $225\,\text{g/mol}$.

**Let us generalise.** Amino acids in a chain are like the links of a necklace: between two neighbours there is always one bond. With $n$ amino acids there is one fewer bond and one fewer water molecule:

$$N = n - 1$$

A short chain (up to about 50 amino acids) is called a **peptide**. A long chain with a hundred, a thousand or more amino acids is called a **protein**.

:::premisli
How many water molecules leave when one chain of $100$ amino acids forms? And how many if the same $100$ amino acids form two separate chains of $50$ each? Predict first, then check with the rule.
---
For one chain $99$. The first amino acid bonds with the second, the second with the third, and so on to the last. There is always one bond fewer than there are links, just as three glycines formed two bonds. For two chains $49 + 49 = 98$: each chain has its own beginning and end, and there is no bond between the two chains.
:::

In the simulation below, “Proteins from amino acids”, build a chain of four amino acids. Count the water molecules that leave and compare them with the number of links.

**Sequence.** Proteins contain $20$ different amino acids. Proteins differ from one another in which amino acids they have, how many there are and in what **sequence** they follow each other. Even one replaced amino acid can change how a protein works.

**Shape.** A long chain does not lie flat. It twists into a helix, folds and curls up into a ball. This spatial **shape** is essential for a protein: an enzyme works only if it has the right shape, just as a key works only with the right teeth. Drawn in words (Gly is short for glycine, Ala for alanine, Ser for serine):

```
sequence:   Gly–Ala–Gly–Ser–…   (like a string of beads)
shape:      the string twists into a helix, the helix into a ball
```

**Denaturation.** On heating, or in an acid, in a base, in alcohol or with salts of heavy metals (e.g. copper, lead), a protein loses its shape. We call this **denaturation**. The peptide bonds remain, the sequence remains, only the folding changes. This is how egg white sets and turns white when cooked. Denaturation is mostly irreversible.

:::premisli
A boiled egg does not turn back into a raw one when it cools. Why not, if all the peptide bonds have stayed whole?
---
Because during cooking the unfolded chains intertwine and stick to one another, not to the right parts of their own chain. The sequence is the same, but the right shape no longer re-forms by itself.
:::

**Hydrolysis.** During digestion (or long boiling in water) the peptide bonds break, and at each one a water molecule is bound. The protein gives shorter chains and finally amino acids. This is the reverse of the formation of the chain, just as with starch.

**Now you understand Tomaž.** The glue is dissolved collagen from skin. As it dries, the long chains intertwine and hold the wood firmly together. If you boil the glue again and again, hydrolysis breaks the chains into shorter pieces, which intertwine less well, so the glue holds less well.

**Importance.** Proteins do very different jobs in the body:

| role | protein | what it does |
|---|---|---|
| structure | collagen, keratin | tendons, skin; hair, nails, horsehair |
| movement | muscle proteins | contract the muscles |
| enzymes | amylase in saliva | speeds up the breakdown of starch |
| transport | haemoglobin | carries oxygen in the blood |
| hormones | insulin | regulates glucose in the blood |
| defence | antibodies | recognise bacteria and viruses |

We get proteins from food: meat, fish, eggs, milk, cheese, beans, soya. By digestion the body breaks them down into amino acids and builds its own proteins from them. We must get nine amino acids from food, because the body does not make them itself. They are called **essential amino acids**. As a source of energy proteins give about $17\,\text{kJ/g}$, as much as carbohydrates.

**Test.** We test for proteins with **biuret reagent**. This is a blue solution of sodium hydroxide and copper sulfate. If we add a protein, the solution turns **violet**. Remember: iodine solution shows starch (dark blue), Fehling's reagent glucose (brick-red precipitate).

## Rešeni primeri

### Example 1 (easier): counting bonds

A peptide has $12$ amino acids in one chain. How many peptide bonds does it have, and how many water molecules left when it formed?

**Podatki:** number of amino acids $n = 12$, one chain
**Iščemo:** the number of peptide bonds $N$ and the number of water molecules

:::formula
$N = n - 1$; with each bond one water molecule leaves.
:::

**Rešitev:**

1. There are bonds only between neighbouring amino acids, so there is one fewer than there are links: $N = 12 - 1 = 11$.
2. Each bond released one water molecule, so $11$ water molecules left.
3. Answer: the peptide has $11$ peptide bonds; $11$ water molecules left when it formed.

### Example 2: the molar mass of a tetrapeptide

Four glycines join into one chain. What is its molar mass? Glycine has $M = 75\,\text{g/mol}$, water $18\,\text{g/mol}$.

**Podatki:** $n = 4$, $M(\text{glycine}) = 75\,\text{g/mol}$, $M(\mathrm{H_2O}) = 18\,\text{g/mol}$
**Iščemo:** the molar mass of the chain $M$

:::formula
$M = n \cdot 75\,\text{g/mol} - (n - 1) \cdot 18\,\text{g/mol}$
:::

**Rešitev:**

1. Four glycines together: $4 \cdot 75 = 300$, so $300\,\text{g/mol}$.
2. There are $4 - 1 = 3$ bonds, so three water molecules leave: $3 \cdot 18 = 54$, so $54\,\text{g/mol}$.
3. We subtract, because the water is no longer part of the chain: $300 - 54 = 246$.
4. Answer: the chain of four glycines has a molar mass of $246\,\text{g/mol}$.

### Example 3 (harder): a snack before a performance

Before a concert a singer eats $150\,\text{g}$ of curd cheese. The mass fraction of protein in the curd cheese is $12\,\%$. How much energy does she get from the protein? Proteins give $17\,\text{kJ/g}$.

**Podatki:** $m_\text{s} = 150\,\text{g}$, $w = 12\,\% = 0.12$, $e = 17\,\text{kJ/g}$
**Iščemo:** the energy from protein $E$

:::formula
$m = w \cdot m_\text{s}$, then $E = m \cdot e$
:::

**Rešitev:**

1. First the mass of protein, since curd cheese is not pure protein: $m = 0.12 \cdot 150\,\text{g} = 18\,\text{g}$.
2. Each gram gives $17\,\text{kJ}$: $E = 18\,\text{g} \cdot 17\,\text{kJ/g} = 306\,\text{kJ}$.
3. Answer: from the protein in the curd cheese the singer gets $306\,\text{kJ}$ of energy.

### Example 4: your turn – how many links?

A chain built only of glycines has a molar mass of $360\,\text{g/mol}$. How many glycines is it made of?

**Podatki:** $M = 360\,\text{g/mol}$, $M(\text{glycine}) = 75\,\text{g/mol}$, $M(\mathrm{H_2O}) = 18\,\text{g/mol}$
**Iščemo:** the number of glycines $n$

:::formula
$M = n \cdot 75\,\text{g/mol} - (n - 1) \cdot 18\,\text{g/mol}$
:::

**Rešitev:**

1. Each glycine brings $75$, each bond takes away $18$. We remove the brackets: $75n - 18(n - 1) = 75n - 18n + 18 = 57n + 18$.
2. We write the equation $57n + 18 = 360$, because the mass of the chain must be $360\,\text{g/mol}$.
3. Calculate $n$ yourself, then check the result by substitution.

:::premisli
How many glycines are there in the chain?
---
$57n = 360 - 18 = 342$, so $n = 342 : 57 = 6$. Check: $6 \cdot 75 - 5 \cdot 18 = 450 - 90 = 360$. The chain has $6$ glycines.
:::

## Pogoste napake

- **“There are as many water molecules as amino acids.”** For $12$ amino acids a student subtracts $12$ water molecules. But water leaves only where a bond forms, and there is one bond fewer than there are links. Correct: $N = n - 1$.
- **Forgetting the water.** A student calculates the molar mass of the chain as the sum of the amino acids ($4 \cdot 75 = 300\,\text{g/mol}$). The atoms that left as water are no longer in the chain. Subtract $(n - 1) \cdot 18\,\text{g/mol}$ from the sum.
- **“During cooking a protein breaks down into amino acids.”** Cooking egg white does not break the chains, it only changes their shape (denaturation). Breakdown into amino acids is hydrolysis, which takes place during digestion.
- **“Proteins are only for muscles.”** Muscles are only one of their jobs. Enzymes, haemoglobin, insulin and antibodies are proteins too.
- **Mixing up the tests.** A violet colour with biuret reagent means proteins. Dark blue with iodine solution means starch, a brick-red precipitate with Fehling's reagent glucose.

## Povzetek

- Proteins are long chains of amino acids joined by peptide bonds $\mathrm{{-}CO{-}NH{-}}$; short chains are peptides.
- With $n$ amino acids, $n - 1$ bonds form and $n - 1$ water molecules leave; $M = 75n - 18(n-1)$ for a chain of glycines.
- A protein is determined by the sequence of $20$ different amino acids and by its spatial shape (helix, ball).
- Denaturation (heat, acids, bases, alcohol, salts of heavy metals) destroys the shape, the bonds remain; hydrolysis (digestion) breaks the bonds, giving amino acids.
- Importance: structural (collagen, keratin), muscle, enzymes, transport (haemoglobin), hormones (insulin), defence (antibodies); energy $\approx 17\,\text{kJ/g}$.
- Test: biuret reagent turns violet with proteins.

## Drugače: Z analogijo

A protein is like a melody.

- **Amino acids are notes.** There are $20$ different ones available, just as a musician has a limited number of notes available.
- **The sequence is the melody.** The same notes in a different order give a different song. The same amino acids in a different sequence give a different protein. If you change a single note in a song, the listener hears the difference at once.
- **The shape is like a properly coiled microphone cable.** A neatly coiled cable takes up little space and uncoils without trouble. If you leave it on a hot stage and it gets tangled into knots, the wire stays the same and whole, but it is no longer usable. This is denaturation.
- **Hydrolysis is like cutting the cable into pieces.** Then the wire really is no longer whole.

The analogy has a limit: nothing joins notes together, whereas the amino acids in a chain really are chemically bonded.

## Drugače: Bolj natančno

Chemists describe the structure of a protein at four levels:

1. **Primary structure** is the sequence of amino acids in the chain.
2. **Secondary structure** is the repeating patterns, for example a helix or a pleated sheet. They are held by weak bonds between the groups $\mathrm{{-}CO{-}}$ and $\mathrm{{-}NH{-}}$ in the same chain.
3. **Tertiary structure** is the complete folding of the chain in space. In some proteins (insulin, the keratin in hair) parts of the chains are also linked by sulfur bridges.
4. **Quaternary structure** is the joining of several chains. Haemoglobin has four chains.

Denaturation destroys the second, third and fourth levels; the first remains. How important the first level is can be seen from sickle-cell anaemia: in two of the four chains of haemoglobin (each of these has $146$ amino acids) just one amino acid is replaced. The red blood cells are therefore sickle-shaped and carry oxygen less well.

Biuret reagent changes colour with chains that have at least two peptide bonds. Individual amino acids do not give a violet colour.

## Preveri se

? Which substance does **not** belong with the others?
- keratin
~ Keratin is the protein of hair, nails and the horsehair of a bow, even though we do not eat it.
- collagen
~ Collagen is the protein of skin and tendons; hide glue is made from it too.
+ starch
- haemoglobin
~ Haemoglobin is a protein in the blood that carries oxygen. It is coloured, but it is still a chain of amino acids.
> Starch is a polysaccharide made of glucose units. Keratin, collagen and haemoglobin are proteins, chains of amino acids.

? A protein has one chain with $30$ amino acids. How many water molecules left when it formed?
- $30$
~ Water leaves with each bond, not with each amino acid. There is one bond fewer than there are links.
+ $29$
- $31$
~ There are bonds only between neighbouring links; there is no extra bond at the ends of the chain.
- $15$
~ You get this if you divide the amino acids into separate pairs ($30 : 2$). In a chain each link bonds with the next, including the second with the third.
> $N = n - 1 = 30 - 1 = 29$ peptide bonds, so $29$ water molecules.

? When cooked, egg white turns white and hard. What happens to the proteins in it?
- They break down into individual amino acids.
~ That is hydrolysis, which takes place during digestion. When an egg is cooked, the peptide bonds remain.
+ Their shape changes; the sequence and the peptide bonds remain.
- They turn into fats.
~ Cooking a protein does not produce a new kind of substance such as an ester of glycerol.
- Water evaporates from the chains, so they set.
~ Setting does not come from evaporation; an egg in its shell sets too, although the water cannot get out.
> This is denaturation: heat destroys the spatial shape of the chains, which intertwine and set. The bonds between the amino acids remain.

? Luka is calculating the molar mass of a chain of five glycines. In which step did he make a mistake?
1) $5 \cdot 75 = 375$, so $375\,\text{g/mol}$.
2) $5$ peptide bonds form.
3) $5 \cdot 18 = 90$ leaves, so $90\,\text{g/mol}$.
4) $M = 375 - 90 = 285$, so $285\,\text{g/mol}$.
- in step 1
~ Five glycines together do have $375\,\text{g/mol}$; the mistake comes later.
+ in step 2
- in step 3
~ The calculation $5 \cdot 18 = 90$ is correct, but it already starts from the wrong number of bonds.
- nowhere, the result is correct
~ With five links there are free groups at the ends; there are bonds only between neighbours.
> With $5$ glycines there are only $4$ bonds. Correct: $375 - 4 \cdot 18 = 375 - 72 = 303$, so $303\,\text{g/mol}$.

? After hard training Nika asks her coach why she must also eat eggs, milk or beans, not just bread. What is the best answer?
- Because proteins give much more energy than carbohydrates.
~ Proteins give about $17\,\text{kJ/g}$, as much as carbohydrates. Their importance is not in energy.
+ Because the body builds its own proteins from the amino acids in food, and some amino acids it does not make itself.
- Because the body builds proteins from food into the muscles unchanged.
~ The body first breaks proteins down into amino acids by hydrolysis and builds its own from them.
- Because only the muscles need proteins.
~ Proteins are also enzymes, hormones, antibodies and haemoglobin, not only muscles.
> By digestion the body gets amino acids and builds its own proteins from them. Nine amino acids are essential: we can get them only from food.

:::simboli
M | molar mass (of an amino acid, water or a chain) | M = n \cdot 75 - (n - 1) \cdot 18 | g/mol | the relation holds for a chain of glycines only
n | number of amino acids in the chain | | –
N | number of peptide bonds (and of water molecules) | N = n - 1 | –
m | mass of protein | m = w \cdot m_\text{s} | g
w | mass fraction of protein in the curd cheese | | –
m_\text{s} | mass of the curd cheese | | g
E | energy from protein | E = m \cdot e | kJ
e | energy value of protein | | kJ/g | about $17\,\text{kJ/g}$
:::
