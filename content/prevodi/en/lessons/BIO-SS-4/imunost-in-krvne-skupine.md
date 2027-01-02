---
izvirnik: 09333f23bfbb
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Around 1900 a blood transfusion was a lottery: some patients recovered after it, others died within a few hours. Nobody knew why.

At that time the Viennese physician Karl Landsteiner was mixing the blood of his colleagues in test tubes. He noticed that one person's red blood cells sometimes stick together in clumps in another person's plasma, and sometimes do not. In this way he discovered the blood groups A, B and O; group AB was described soon afterwards by two of his associates. In 1940, with a colleague, he also described the Rh system.

Today a transfusion centre works like the stockroom of a shop. Every bag of blood has a label with the group, the expiry date and a barcode. The storekeeper has to know which bag may go to which patient. The answer is hidden in the immune system. Why does it attack blood that is perfectly healthy?

## Razlaga

**1. A tempting but wrong idea.** Many people think that the immune system attacks everything that is *harmful*. Then it would not reject a donor's healthy kidney or healthy blood cells of the wrong group. But it does reject them. So the criterion is not harmfulness but the difference between **self and non-self**.

**2. Antigens as barcodes.** The immune system recognises something foreign by its **antigens**. An antigen is a molecule, usually a protein or a sugar chain on the surface of a cell or virus, to which the immune system responds. Think of a checkout: the scanner reads the barcode, it does not check the quality of the product. In the same way an immune cell “reads” the antigen, not the danger.

**3. Pathogens.** The agents that cause disease, or **pathogens**, are viruses, bacteria, fungi, protozoa and parasites. Viruses are not cells; they multiply only inside the cells of a host. Some bacteria do harm with poisons (toxins), for example the tetanus bacterium.

**4. Two lines of defence.** The first is the **non-specific (innate) defence**: skin, mucous membranes, stomach acid, inflammation and **phagocytes**. Phagocytes (neutrophils and macrophages) swallow foreign bodies by phagocytosis and break them down in lysosomes. They act immediately, but in the same way against every foreign body.

The second is the **specific (acquired) defence** by lymphocytes, which are of two kinds: B lymphocytes and T cells. An activated B lymphocyte turns into a **plasma cell**, a cell that makes antibodies. Each lymphocyte has a receptor for just one antigen. During an infection, those that match the antigen multiply within a few days.

| Cell | What it does | Defence |
|---|---|---|
| phagocyte | swallows the foreign body; a macrophage presents its antigens to T cells | non-specific |
| B lymphocyte → plasma cell | the plasma cell secretes **antibodies** | specific |
| helper T cell | uses signalling molecules to activate B lymphocytes and killer T cells | specific |
| killer T cell | destroys an infected or cancerous cell | specific |
| memory cell | triggers a fast and strong response on renewed contact | specific |

An **antibody** (immunoglobulin) is a Y-shaped protein that binds to one specific antigen. It marks a foreign body for phagocytes or sticks several foreign bodies together. A vaccine contains antigens of a pathogen but does not cause the disease, so memory cells are formed in advance.

:::premisli
HIV destroys helper T cells. Predict: why does a person with AIDS not fall ill with just one disease but with a whole range of infections that do no harm to a healthy person?
---
Helper T cells activate B lymphocytes and killer T cells. Without them hardly any new antibodies are made, and infected cells remain. The specific defence is weakened against all pathogens, not only against HIV.
:::

**5. The ABO blood groups.** On the membrane of red blood cells there are sugar chains that act as antigens: A, B, both or neither. From the first year of life onwards the plasma already contains antibodies against the antigen that the person **does not have**.

| Group | Antigen on red blood cells | Antibodies in plasma | Genotype |
|---|---|---|---|
| A | A | anti-B | $I^AI^A$ or $I^Ai$ |
| B | B | anti-A | $I^BI^B$ or $I^Bi$ |
| AB | A and B | none | $I^AI^B$ |
| O | none | anti-A and anti-B | $ii$ |

When antibodies meet their antigen, they clump the red blood cells together (**agglutination**) and break them down (**haemolysis**). These were the clumps that Landsteiner saw.

**6. Codominance.** The gene for the ABO group has three alleles in the population: $I^A$, $I^B$ and $i$. Each person has two. The alleles $I^A$ and $I^B$ are **codominant**: in the heterozygote $I^AI^B$ both are expressed and the red blood cell carries both antigens. This is not a mixture, “half A, half B”. The allele $i$ is recessive.

The alleles $I^A$ and $I^B$ code for enzymes that attach a different sugar to the same sugar chain. In the most common variant of the allele $i$ the loss of one nucleotide shifts the reading frame, so the enzyme does not work.

In the simulation below, “Inheritance of blood groups”, choose the parents $I^Ai$ and $I^Bi$. Notice that they can have children of all four groups.

**7. The Rh system.** The second important antigen of red blood cells is the **D antigen**. Someone who has it is Rh+ (the allele $D$ is dominant); someone who does not is Rh− (genotype $dd$). The difference from the ABO system: an Rh− person **does not have** anti-D antibodies from birth. They make them only after contact with Rh+ blood cells: after a transfusion or during childbirth, when the child's blood gets into the mother's circulation.

:::premisli
The mother is Rh−, the father and both children are Rh+. Why is it usually only the second child that is at risk, and not the first?
---
The mother comes into contact with the child's Rh+ red blood cells mainly during the first birth; only then do anti-D antibodies and memory cells form. In the second pregnancy anti-D antibodies cross the placenta and break down the child's red blood cells (haemolytic disease of the newborn). It is prevented by an injection of anti-D given to the mother after the birth: this removes the child's blood cells before the mother's immune system “remembers” them.
:::

**8. Transfusion.** There is one rule: the donor's red blood cells must not carry an antigen against which the recipient has antibodies. That is why O− is the **universal donor of red blood cells**: it has neither A nor B nor D. Group AB+ is the **universal recipient**: it has neither anti-A nor anti-B nor anti-D. For plasma the opposite is true: O plasma contains anti-A and anti-B, and the universal plasma is AB. In practice blood of the same group is given, and a **cross-match** is done first: the donor's red blood cells are mixed with the recipient's plasma to check whether they clump.

**9. Transplants.** For organs, ABO is not enough. Cells with a nucleus also carry the **HLA** tissue antigens, by which T cells recognise self. There are several HLA genes, each with many alleles, so two strangers almost never match. A brother or sister matches in all HLA antigens with probability $\frac{1}{4}$, an identical twin always. The recipient of an organ takes drugs that suppress the immune response (immunosuppressants) for life, and is therefore more susceptible to infections.

## Rešeni primeri

### Example 1 (easier): which bag from the shelf?

A patient with blood group B, Rh+ needs red blood cells. There are four bags on the shelf of the transfusion centre: O−, A+, B− and AB+. Which may he be given?

**Podatki:** recipient B, Rh+; bags O−, A+, B−, AB+
**Iščemo:** the bags that are safe for the recipient

:::formula
The donor's red blood cells must not carry an antigen against which the recipient has antibodies.
:::

**Rešitev:**

1. Group B has anti-A in the plasma; since he is Rh+, he does not make anti-D. Only antigen A is forbidden.
2. O− has no antigens, B− only B: both are safe.
3. A+ and AB+ carry antigen A, so anti-A would clump them.
4. Answer: the patient may be given the bags O− and B−.

### Example 2: children of parents A and B

The mother has group A, her father group O. The children's father has group B, his mother group O. With what probability does their child have each group?

**Podatki:** mother A, her father O; father B, his mother O
**Iščemo:** the probabilities of groups A, B, AB and O in the child

:::formula
The child gets one allele from the mother and one from the father. Probability of a genotype $= \dfrac{\text{number of favourable cells}}{\text{all cells}}$ in the cross.
:::

**Rešitev:**

1. The mother got the allele $i$ from her father (group O, $ii$), so she is $I^Ai$.
2. The father got $i$ from his mother, so he is $I^Bi$.
3. The cross (rows are egg cells, columns are sperm):

| ♀ \ ♂ | $I^B$ | $i$ |
|---|---|---|
| $I^A$ | $I^AI^B$ (AB) | $I^Ai$ (A) |
| $i$ | $I^Bi$ (B) | $ii$ (O) |

4. Each of the four cells is equally likely, so each group has probability $\frac{1}{4} = 0.25$.
5. Answer: the child has group A, B, AB or O, each with probability $25\,\%$. Group AB is a consequence of codominance.

### Example 3 (harder): an order for the maternity hospital

A maternity hospital is buying anti-D protection for next year. It expects $1200$ births. Suppose that $15\,\%$ of mothers are Rh−, and that the child of an Rh− mother is Rh+ with a probability of approximately $60\,\%$. Only an Rh− mother who gives birth to an Rh+ child receives a dose after the birth. One dose costs €$50$. How many doses should they order, and how much will it cost?

**Podatki:** $N = 1200$ births, $p_1 = 0.15$ (fraction of Rh− mothers), $p_2 = 0.60$ (probability of an Rh+ child), $c = 50$ euros per dose
**Iščemo:** the number of doses $n_2$ and the cost $C$

:::formula
$n_1 = N \cdot p_1$, $\quad n_2 = n_1 \cdot p_2$, $\quad C = n_2 \cdot c$
:::

**Rešitev:**

1. Rh− mothers: $n_1 = 1200 \cdot 0.15 = 180$.
2. Only an Rh− mother who gives birth to an Rh+ child makes anti-D, so we also multiply by $p_2$: $n_2 = 180 \cdot 0.6 = 108$.
3. Cost: $C = 108 \cdot 50 = 5400$ euros.
4. Answer: they order $108$ doses, which cost €$5400$.

### Example 4: your turn – who can be the father?

A child has group O and the mother group A. Which group can the father have? Can the father be AB?

**Podatki:** child O, mother A
**Iščemo:** the father's possible groups

:::formula
A child $ii$ gets the allele $i$ from each parent.
:::

**Rešitev:**

1. A child with group O is $ii$, so it got one $i$ from its mother: the mother is $I^Ai$.
2. The other $i$ must come from the father, so the father must have at least one allele $i$.
3. Work it out yourself: which groups have a genotype with the allele $i$, and does anyone with group AB have it?

:::premisli
Which groups are possible for the father?
---
The father can be $I^Ai$ (A), $I^Bi$ (B) or $ii$ (O). Group AB ($I^AI^B$) does not have the allele $i$, so such a man cannot be the father of this child.
:::

## Pogoste napake

- **“The immune system attacks what is harmful.”** Then a healthy kidney would not be rejected. It recognises foreign antigens, not harmfulness.
- **Mixing up antigen and antibody.** “Group A has anti-A” would mean that a person clumps their own blood. Group A carries antigen A and has anti-B in the plasma. Antibodies are always against the antigen that you *do not have*.
- **Codominance as a mixture.** AB is not “half A, half B”: the red blood cell carries both antigens in full.
- **“O− is universal for everything.”** Only for red blood cells. O plasma contains anti-A and anti-B and would clump the red blood cells of a recipient with group A, B or AB.
- **“An Rh− person has anti-D from birth.”** Then even the first child would be at risk. Anti-D antibodies form only after contact with the D antigen.

## Povzetek

- The immune system tells self from non-self by antigens; pathogens are viruses, bacteria, fungi, protozoa and parasites.
- The non-specific defence (skin, mucous membranes, phagocytes, inflammation) acts immediately, the specific one after a few days: plasma cells secrete antibodies, helper T cells activate, killer T cells destroy infected cells, memory cells remain.
- ABO: the alleles $I^A$, $I^B$ (codominant) and $i$ (recessive); the plasma contains antibodies against the antigen that the person does not have.
- Rh: an Rh− person makes anti-D only after contact (transfusion, childbirth), so it is the second Rh+ child that is at risk.
- Transfusion: donor red blood cells without an antigen against which the recipient has antibodies; O− universal donor of red blood cells, AB+ universal recipient.
- Transplants: the HLA antigens must match; the recipient takes immunosuppressants.

## Drugače: Kot zgodba

The O− bag arrived in the stockroom on Monday. The label said: no A, no B, no D. “I'm like a product without a barcode,” she thought. On Tuesday she was taken to an accident victim of unknown group. Whatever antibodies he had in his plasma, they found nothing on her red blood cells to hold on to. The patient survived.

The neighbouring bag, A+, went to a patient with group B, but in the cross-match the patient's anti-A clumped its red blood cells. It was returned to the shelf.

In a transfusion what matters is not whether the blood is “good”, but which “codes” it carries and which antibodies are waiting in the recipient.

## Drugače: Korak za korakom s številkami

1. Write down the recipient's antigens (A, B, D).
2. Write down their antibodies: anti-A if they do not have A; anti-B if they do not have B; for Rh− also anti-D (these form only after contact, but we allow for them in advance).
3. A donor is suitable if they have no antigen that the recipient does not have.

For four of the eight groups you get this many suitable donor groups:

| Recipient | Suitable donor groups | Number |
|---|---|---|
| O− | O− | $1$ |
| A+ | O−, O+, A−, A+ | $4$ |
| B− | O−, B− | $2$ |
| AB+ | all eight | $8$ |

Each antigen of the recipient doubles the number of possibilities: AB+ has three antigens and $2 \cdot 2 \cdot 2 = 8$ possibilities, A+ has two and $2 \cdot 2 = 4$.

## Preveri se

? Which of the following is **not** a pathogen?
- influenza virus
~ A virus is not a cell, but it causes disease: it multiplies in the cells of the host.
- tetanus bacterium
~ This bacterium is a pathogen; it does harm mainly with its poison (toxin).
+ antibody
- the fungus Candida
~ Fungi are pathogens too; Candida causes infections of the mucous membranes.
> An antibody is made by a plasma cell of our own body; it is a weapon against pathogens, not a pathogen.

? The father has group AB, the mother group O. With what probability does the child have group A?
- $\frac{1}{4}$
~ This is true of the parents $I^Ai$ and $I^Bi$ from Example 2. Here the mother has only the allele $i$.
+ $\frac{1}{2}$
- $0$
~ A child does not inherit its parents' groups but one allele from each: $I^A$ from the father and $i$ from the mother give A.
- $\frac{3}{4}$
~ $I^A$ is only one of the father's two alleles, so the child gets it in half of the cases.
> The mother always gives $i$, the father $I^A$ or $I^B$ with equal probability. The child is $I^Ai$ (A) or $I^Bi$ (B), each with probability $\frac{1}{2}$.

? What is the consequence of HIV destroying helper T cells?
+ B lymphocytes and killer T cells are poorly activated, so even otherwise harmless infections endanger the patient.
- The immune system begins to attack healthy cells, because it no longer tells harmful from useful.
~ The immune system does not distinguish by harmfulness; without helper cells the response is weaker, not misdirected.
- Phagocytes disappear, but the specific defence goes on working.
~ HIV does not destroy phagocytes; it is the specific defence that is affected.
> Helper T cells activate B lymphocytes and killer T cells. Without them the specific defence weakens against all pathogens.

? Tina reasons: (1) The patient has group A. (2) So he has anti-A antibodies in his plasma. (3) These would clump group A red blood cells. (4) So we must not give him group A red blood cells. In which step is the first mistake?
- in step 1
~ Step 1 is given in the question, not a conclusion.
+ in step 2
- in step 3
~ Step 3 follows correctly from step 2; the mistake is already in step 2.
- in step 4
~ Step 4 is wrong because it is based on step 2; the first mistake comes earlier.
> Group A has anti-B in the plasma; anti-A would clump its own blood. A patient with group A may be given group A red blood cells.

? Marko's kidneys are failing. His father, a friend with the same blood group and his identical twin brother all want to donate a kidney to him. Who is immunologically the best donor?
- his father
~ His father shares only one set of HLA genes with Marko; Marko got the other from his mother.
- the friend with the same blood group
~ An ABO match is not enough: the HLA tissue antigens of a stranger almost never match.
+ his identical twin brother
> An identical twin has the same HLA and ABO genes, so the immune system recognises his cells as self.

<<RACUN
vrednost: 1/4 | 0.25
vrednost: 1200*0.15 | 180
vrednost: 180*0.6 | 108
vrednost: 108*50 | 5400
vrednost: 2*2*2 | 8
vrednost: 2*2 | 4
>>

:::simboli
i | recessive allele of the ABO gene (group O) | | – | the genotype $ii$ gives group O
N | number of births per year | | –
p_1 | fraction of Rh− mothers | | – | a number between $0$ and $1$
p_2 | probability that the child of an Rh− mother is Rh+ | | – | a number between $0$ and $1$
n_1 | number of Rh− mothers | n_1 = N \cdot p_1 | –
n_2 | number of anti-D doses needed | n_2 = n_1 \cdot p_2 | –
c | price of one dose | | €
C | total cost | C = n_2 \cdot c | €
:::
