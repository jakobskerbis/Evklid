---
izvirnik: 7f01d7400b39
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Luka and his sister Ana are recording a song. A light on the mixing desk glows green when the volume is right and red when it is too loud. Ana sees the difference at once, Luka never does. Luka is red-green colour-blind, just like their grandfather on their mum's side. Mum sees colours perfectly normally.

The neighbour's great-grandfather played the guitar in a dance orchestra. When he fell off the stage and cut his arm, the wound would not stop bleeding. He had **haemophilia**, a disease in which the blood does not clot enough. His grandson had haemophilia too, but the women in the family never did.

At first sight the two have nothing in common: one concerns the eyes, the other the blood. But both appear almost always in men, and both skip over the mother. The same rule lies behind both of them. With it you will be able to read family trees and pictures of chromosomes.

## Razlaga

**Wrong idea 1: “There is one gene for every trait. Some people have a gene for music, others don't.”** For most traits this is not true. From the previous lesson you know inheritance with one gene and two alleles: the trait has only a few clearly separate forms. In humans such traits are colour blindness, haemophilia, the ABO blood groups (one gene with three alleles: A, B and O) and one form of deafness from birth.

But height, skin colour or musical talent do not have two or three forms. People can be $150\,\mathrm{cm}$, $163\,\mathrm{cm}$ or $178\,\mathrm{cm}$ tall, and everything in between. Such traits are **polygenic traits** (traits of many genes): each gene contributes a little, and the environment has a strong effect as well. For height this is nutrition, for music it is practice.

| Trait | How many genes | Environment |
|---|---|---|
| colour blindness | one gene | almost nothing |
| blood group | one gene | nothing |
| height | many genes | nutrition, illnesses |
| musical talent | many genes | practice, teacher |

Correction: there is no “gene for music”. There are many genes that contribute a little, and even more hours of practice.

**Wrong idea 2: “If almost only men have it, it is written on the Y chromosome.”** Remember: humans have $23$ pairs of chromosomes. $22$ pairs are the same in both sexes; these are the **autosomes** (body chromosomes). The twenty-third pair is the **sex chromosomes**: a woman has $XX$, a man $XY$. The $X$ chromosome is large and carries many genes. The $Y$ chromosome is small and carries only a few genes, including the one that directs the embryo to develop as a boy.

The gene for seeing red and green, and the gene for a protein needed for blood clotting, are on the $X$ chromosome, not on $Y$. We write the alleles as $X^B$ (normal vision) and $X^b$ (colour blindness): the letter at the top tells you which allele this $X$ chromosome carries. The allele $X^b$ is recessive. For haemophilia we write $X^H$ (normal clotting) and $X^h$ (haemophilia) in the same way.

- A man has only one $X$. If it carries $X^b$, he is colour-blind, since he has no other $X$ to mask it.
- A woman has two $X$ chromosomes. With the genotype $X^B X^b$ she sees normally but can pass the allele on to her children. Such a woman is called a **carrier**. She is colour-blind only if she has $X^b X^b$.

A son gets $Y$ from his father and $X$ from his mother. So a son always inherits colour blindness or haemophilia from his mother. About $8$ out of $100$ men are colour-blind, and fewer than $1$ out of $100$ women. Haemophilia is much rarer.

:::premisli
Perhaps Luka will be a father one day. Will he be able to pass his colour blindness on to a son? And what will he pass on to his daughters?
---
Not to a son: a son gets $Y$ from his father, not $X$. But every daughter gets her father's only $X$, which is $X^b$. If she has $X^B$ from her mum, she is a carrier.
:::

In the simulation below (“Colour blindness (X chromosome)”) choose a mum who is a carrier and a dad with normal vision. Notice: only sons can be colour-blind, and half of them are; daughters see normally, but half of them are carriers.

**Wrong idea 3: “If the parents don't have a trait, their child can't have it.”** With a recessive trait the child can. This is easiest to see in a **pedigree**, a family tree with agreed symbols: a square is a man, a circle is a woman, a filled symbol is a person with the trait, a circle with a dot is a carrier. A horizontal line connects the parents, a vertical one leads to the children. Luka's family:

:::risba skica
opis: A pedigree of colour blindness over three generations. At the top are the grandfather, a filled square, colour-blind, and the grandmother, an empty circle, with normal vision. Below them is their daughter, the mother, a circle with a dot, a carrier. The mother and the father, an empty square with normal vision, have two children: Luka, a filled square, colour-blind, and Ana, an empty circle with normal vision.
območje: 0; 1 .. 12,3; 8,6
enota: 25
pravokotnik: 3,4; 7,4 .. 4,2; 8,2 | modra polno
krog: 6,6; 7,8 | 0,4 | modra
črta: 4,2; 7,8 -> 6,2; 7,8
črta: 5,2; 7,8 -> 5,2; 5,3
napis: 3,2; 8,1 | grandfather | levo
napis: 3,2; 7,5 | colour-blind | levo
napis: 7,2; 8,1 | grandmother | desno
napis: 7,2; 7,5 | normal vision | desno
krog: 5,2; 4,9 | 0,4 | modra
krog: 5,2; 4,9 | 0,12 | modra polno
pravokotnik: 7,6; 4,5 .. 8,4; 5,3 | modra
črta: 5,6; 4,9 -> 7,6; 4,9
napis: 4,6; 5,2 | mother | levo
napis: 4,6; 4,6 | carrier | levo
napis: 8,6; 5,2 | father | desno
napis: 8,6; 4,6 | normal vision | desno
črta: 6,6; 4,9 -> 6,6; 3,4
črta: 5,2; 3,4 -> 8; 3,4
črta: 5,2; 3,4 -> 5,2; 2,4
črta: 8; 3,4 -> 8; 2,4
pravokotnik: 4,8; 1,6 .. 5,6; 2,4 | modra polno
krog: 8; 2 | 0,4 | modra
napis: 4,6; 2,3 | Luka | levo
napis: 4,6; 1,7 | colour-blind | levo
napis: 8,6; 2,3 | Ana | desno
napis: 8,6; 1,7 | normal vision | desno
podnapis: A square is a man, a circle a woman, a filled symbol is colour-blind, a circle with a dot is a carrier.
:::

Grandfather gave his $X^b$ to his daughter, so Mum is a carrier even though she sees normally. Mum passed it on to Luka. The trait “skipped” a generation.

**Wrong idea 4: “Down's syndrome is a hereditary disease carried by a recessive allele.”** In Down's syndrome it is not that one allele is faulty; there is a whole extra chromosome. It is detected by **chromosome analysis**. In a laboratory, cells from the blood (for an unborn child, from the amniotic fluid) are grown, their division is stopped when the chromosomes are most tightly coiled, and they are stained and photographed. The chromosomes are then arranged in pairs by size and counted. Such an ordered picture is called a **karyogram**.

An ordinary karyogram has $46$ chromosomes. In **Down's syndrome** there are three chromosomes 21 instead of two, and $47$ chromosomes in total; this is called **trisomy 21**. It arises when the pair of chromosomes 21 does not separate in meiosis: both go into the sex cell, so it has $24$ chromosomes instead of $23$. After fertilisation with an ordinary sex cell the embryo has $24 + 23 = 47$ chromosomes. This kind of error in meiosis is more common in older mothers. People with Down's syndrome develop more slowly and more often have heart defects; with support they learn, work, and many of them also play music.

:::premisli
But what if no chromosome 21 goes into the sex cell in meiosis? How many chromosomes would the embryo have after fertilisation with an ordinary cell?
---
The sex cell would have $22$ chromosomes and the embryo $22 + 23 = 45$. Because a whole chromosome with many genes is missing, such an embryo usually does not develop at all.
:::

## Rešeni primeri

### Example 1: colour blindness in children

The pianist Maja is a carrier of colour blindness; her husband, a drummer, sees colours normally. What is the probability that a son of theirs will be colour-blind? And what is the probability that any child of theirs will be colour-blind?

**Podatki:** mother $X^B X^b$ (carrier), father $X^B Y$ (normal vision)
**Iščemo:** the probability of colour blindness among the sons and among all the children

:::formula
Punnett square for $X^B X^b \times X^B Y$; probability $P = \dfrac{k}{n}$ ($k$ favourable boxes, $n$ all the boxes considered)
:::

**Rešitev:**

1. The mother makes egg cells with $X^B$ or $X^b$, the father sperm cells with $X^B$ or $Y$.
2. Punnett square:

|  | $X^B$ | $Y$ |
|---|---|---|
| $X^B$ | $X^B X^B$ | $X^B Y$ |
| $X^b$ | $X^B X^b$ | $X^b Y$ |

3. The sons are in the right-hand column ($Y$ from the father). Of the two boxes, one is $X^b Y$: $P = \dfrac{1}{2} = 0.5$.
4. The daughters are in the left-hand column. None of them is $X^b X^b$, but one of the two is a carrier.
5. Among all four boxes, one is colour-blind: $P = \dfrac{1}{4} = 0.25$.
6. Answer: a son will be colour-blind with a probability of $50\,\%$, and any child with a probability of $25\,\%$.

### Example 2: a father with haemophilia

A violinist has haemophilia; his wife is not a carrier. What will their children be like?

**Podatki:** father $X^h Y$ (haemophilia), mother $X^H X^H$ (healthy, not a carrier)
**Iščemo:** the genotypes and phenotypes of the sons and daughters

:::formula
A son gets $X$ from his mother and $Y$ from his father; a daughter gets $X$ from both parents.
:::

**Rešitev:**

1. The mother has only the allele $X^H$, so every child gets it.
2. The sons get $Y$ from their father: they are all $X^H Y$, that is, healthy.
3. The daughters get their father's only $X$, which is $X^h$: they are all $X^H X^h$.
4. Answer: all the sons are healthy and do not carry the allele, while all the daughters are healthy carriers.

### Example 3: a deaf child of hearing parents

Both parents are musicians and hear normally. Their first child has been deaf from birth. This form of deafness is a recessive trait on an autosome: the allele $g$ causes deafness, the allele $G$ normal hearing. What are the genotypes of the parents? What is the probability that their second child will be able to hear?

**Podatki:** the parents can hear (phenotype $G\_$, second allele unknown), the first child is deaf ($gg$); $G$ dominant over $g$
**Iščemo:** the genotypes of the parents and the probability $P$ that the second child can hear

:::formula
A deaf child is $gg$: one $g$ comes from the mother and one from the father. Then the Punnett square $Gg \times Gg$ and $P = \dfrac{k}{n}$.
:::

**Rešitev:**

1. The child is $gg$, so each parent passed on the allele $g$.
2. The parents can hear, so each also has $G$. Both are heterozygotes $Gg$.
3. The Punnett square $Gg \times Gg$ has the boxes $GG$, $Gg$, $Gg$, $gg$.
4. A child with at least one $G$ can hear: three boxes out of four, $P = \dfrac{3}{4} = 0.75$.
5. The first child being deaf does not change the probability for the second: every fertilisation is a new event.
6. Answer: both parents are $Gg$; the second child will be able to hear with a probability of $75\,\%$.

### Example 4: your turn – a karyogram

A laboratory examines cells from the amniotic fluid. In the karyogram it counts $47$ chromosomes, with three at pair 21. The sperm cell had the usual $23$ chromosomes. How many chromosomes did the egg cell have, and what is the condition?

**Podatki:** embryo $n_z = 47$ chromosomes, three chromosomes 21; sperm cell $n_2 = 23$
**Iščemo:** the number of chromosomes in the egg cell $n_1$ and the name of the condition

:::formula
$n_z = n_1 + n_2$
:::

**Rešitev:**

1. The usual number is $23 + 23 = 46$; here there is one chromosome too many.
2. The extra one is chromosome 21, because only this pair has three.
3. Calculate $n_1$ yourself and name the condition.

:::premisli
How many chromosomes did the egg cell have, and what is the condition called?
---
$n_1 = 47 - 23 = 24$. The egg cell had two chromosomes 21, because the pair did not separate in meiosis. The embryo has trisomy 21, which is Down's syndrome.
:::

## Pogoste napake

- **“There is one gene for musical talent (or height).”** Such traits have all the intermediate degrees, so they are shaped by many genes and the environment.
- **“Colour blindness passes from father to son.”** A son gets $Y$ from his father, but the gene is on $X$. A son inherits it from his mother. A father passes it on to his daughters, who become carriers.
- **“A woman can't be colour-blind.”** She can, if she has $X^b X^b$: her father is colour-blind and her mother is at least a carrier. That is why there are few such women, but not none.
- **“Half of the sons is the same as half of the children.”** If the mother is a carrier, half of the sons are colour-blind but only a quarter of all the children, because the daughters are not colour-blind.
- **“Down's syndrome is inherited like a recessive allele.”** It is caused by an extra chromosome 21, which arises from an error in meiosis. The parents usually have ordinary chromosomes.

## Povzetek

- Single-gene traits have clearly separate forms (colour blindness, haemophilia, ABO blood groups). Polygenic traits (height, skin colour, musical talent) have all the intermediate degrees and are strongly affected by the environment.
- Sex chromosomes: woman $XX$, man $XY$. The genes for colour blindness and haemophilia are on $X$; the alleles that cause them are recessive.
- A man with one recessive allele has the trait; a woman $X^B X^b$ is a carrier. A son gets $X$ from his mother and $Y$ from his father.
- Carrier mother and healthy father: half of the sons have the trait, half of the daughters are carriers.
- Pedigree: a square is a man, a circle a woman, a filled symbol the trait, a dot a carrier. A recessive trait can skip a generation.
- Chromosome analysis (a karyogram) shows the number and shape of the chromosomes. Down's syndrome is trisomy 21: $47$ chromosomes because of an error in meiosis.

## Drugače: Kot zgodba

Queen Victoria of England lived in the 19th century and had nine children. Nobody knew that she was a carrier of haemophilia; the allele most probably appeared in her family for the first time, since none of her ancestors had had haemophilia. Her son Leopold had haemophilia and died young, after a fall that would have been just a mishap for anyone else.

Victoria's daughters seemed healthy. At least two were carriers, but nobody could have known that. They married into royal families across Europe. Her granddaughter Alexandra became Empress of Russia. Alexandra's only son, the heir to the throne Alexei, had haemophilia. Every knock was dangerous for him. In the Spanish royal family, too, two of Victoria's great-grandsons had haemophilia.

In this story only men are ill, the carriers are healthy, and the allele travels along the female side of the pedigree until it reaches a son with only one $X$.

## Drugače: Korak za korakom s številkami

Why are there so many more colour-blind men than women? Let's calculate.

1. Suppose that $8$ out of $100$ $X$ chromosomes in Europe carry the allele $X^b$, which is a proportion of $0.08$.
2. A man has one $X$. He is colour-blind if it is $X^b$: a proportion of $0.08$, so $8$ out of $100$ men. Per $1000$ men: $1000 \cdot 0.08 = 80$.
3. A woman has two $X$ chromosomes. She is colour-blind only if both are $X^b$. The $X$ from her mum is $X^b$ with a probability of $0.08$, and so is the $X$ from her dad. For both to be $X^b$ at once, we multiply the probabilities.
4. $0.08 \cdot 0.08 = 0.0064$, so approximately $6$ out of $1000$ women ($1000 \cdot 0.0064 = 6.4$).
5. In every $1000$: $80$ men and approximately $6$ women. For a man one allele is enough.

## Preveri se

? Tina sees colours normally, but her father is colour-blind. What is Tina with regard to colour blindness?
- Colour-blind, because her father is colour-blind.
~ Tina sees normally, so she has at least one $X^B$. In a woman colour blindness shows only with $X^b X^b$.
+ A carrier with the genotype $X^B X^b$.
- Without the allele for colour blindness, because it is inherited only by sons.
~ A daughter always gets her father's only $X$; if the father is colour-blind, this is $X^b$.
- A homozygote $X^B X^B$.
~ She got one $X$ from her father, and it carries $X^b$, so she cannot have two $X^B$.
> She has $X^b$ from her father and $X^B$ from her mum: she sees normally but can pass the allele on to her sons.

? Put the steps of chromosome analysis in order from first to last.
1. taking cells from the blood or amniotic fluid
2. growing the cells and stopping their division
3. staining and photographing the chromosomes
4. arranging the chromosomes in pairs and counting them
> We can photograph chromosomes only during division, and we can arrange and count them only on the photograph.

? What would happen if the gene for colour blindness were on the $Y$ chromosome instead of on $X$?
- All the daughters of a colour-blind father would have it.
~ Daughters get $X$ from their father, not $Y$. Women do not have a $Y$ chromosome at all.
- Mothers would carry it, as they do now.
~ Women do not have a $Y$ chromosome, so they cannot pass it on.
+ All the sons of a colour-blind father would have it, and no woman would.
- It would be equally common in men and women.
~ Only men have the $Y$ chromosome, so the trait would be found only in men.
> A son always gets his father's $Y$. The trait would pass from a father to all his sons, and women would never have it.

? The mother is a carrier of haemophilia, the father is healthy. What is the probability that their next child will be a son with haemophilia?
- $0\,\%$
~ The father is healthy, but a son gets $X$ from his mother. Half of her egg cells carry $X^h$.
+ $25\,\%$
- $50\,\%$
~ This is the probability among the sons. The question asks about all the children, and half of them are daughters.
- $100\,\%$
~ The mother also has a healthy $X^H$ and passes it on to half of the children.
> The Punnett square $X^H X^h \times X^H Y$ has four boxes and only one is $X^h Y$: $\dfrac{1}{4} = 25\,\%$.

? There are $250$ boys at a music school. About $8$ out of $100$ men are colour-blind. How many colour-blind boys do you expect at the school? Enter the number.
= 20
~ 8 | $8$ is the number in every $100$ boys, but the school has $250$.
~ 31 | This is $250 : 8$. We multiply the proportion $\dfrac{8}{100}$ by the number of boys.
~ 2 | It is this rare in girls, who need two alleles $X^b$. Boys have only one $X$.
> $250 \cdot 0.08 = 20$ colour-blind boys.

:::simboli
X | X sex chromosome | | –
B | dominant allele for normal vision (superscript on $X$) | | –
b | recessive allele for colour blindness (superscript on $X$) | | –
Y | Y sex chromosome | | – | only in men
H | dominant allele for normal blood clotting (superscript on $X$) | | –
h | recessive allele for haemophilia (superscript on $X$) | | –
G | dominant allele for normal hearing | | –
g | recessive allele for deafness from birth | | –
P | probability | P = \dfrac{k}{n} | –
k | number of favourable boxes in the Punnett square | | –
n | number of all the boxes considered | | –
n_z | number of chromosomes in the embryo | n_z = n_1 + n_2 | –
n_1 | number of chromosomes in the egg cell | | –
n_2 | number of chromosomes in the sperm cell | | –
:::

<<RACUN
vrednost: 1/2 | 0.5
vrednost: 1/4 | 0.25
vrednost: 3/4 | 0.75
vrednost: 23+23 | 46
vrednost: 24+23 | 47
vrednost: 22+23 | 45
vrednost: 47-23 | 24
vrednost: 1000*0.08 | 80
vrednost: 0.08*0.08 | 0.0064
vrednost: 1000*0.0064 | 6.4
vrednost: 250*0.08 | 20
vrednost: 250/8 | 31.25
vrednost: 250*0.0064 | 1.6
>>
