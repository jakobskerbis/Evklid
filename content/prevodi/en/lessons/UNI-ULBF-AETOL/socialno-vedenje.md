---
izvirnik: 2be4204bc0b3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A honeybee worker that stings a mammal usually dies: the barbed sting stays in the skin and is torn out of her abdomen. Most of the workers in a hive never reproduce. At first sight this contradicts natural selection, which is supposed to reward individuals with more offspring. A gene that sacrifices the individual ought to disappear within a few generations. Yet it does not: ants, bees, wasps and termites are among the most successful animals on Earth.

A similar picture is commonplace in a cycling race. The domestique rides in the wind, carries water bottles and waits for the team leader after a puncture. He himself almost never wins. In sport the reason is clear: the domestique gets a salary and a share of the prize money. But what does a sterile worker “get”? The answer came from kin selection and Hamilton's rule. With them we can explain alarm calls, helpers at the nest and colonies with a single queen.

## Razlaga

**A concrete example.** Before the breeding season a young female bird has two options. If she nests alone, as an inexperienced breeder she will raise $1$ chick on average. If she stays at home and helps her parents, her help allows them to raise $3$ more chicks. These are her full brothers and sisters.

What pays off from the point of view of her genes? A chick of her own carries half her genes, so it counts as $1 \cdot 0.5 = 0.5$ of a “gene point”. A full brother or sister also shares on average half its genes with her, altogether $3 \cdot 0.5 = 1.5$ points. Helping at the nest brings three times as many copies of her genes into the next generation as nesting independently.

:::premisli
Suppose that this year the mother found a new partner, so the chicks are only the helper's half-brothers and half-sisters. Does helping still pay off?
---
Yes. A half-sibling carries a quarter of her genes: $3 \cdot 0.25 = 0.75$ points, which is still more than $0.5$ for a chick of her own. The advantage gets smaller, but it does not disappear.
:::

**From the example to the concepts.** In the example we used three ideas, which we will now name.

**Altruism** (in the biological sense) is behaviour by which the actor reduces its own direct fitness (the number of its own offspring) but increases that of the recipient. Intention and feelings do not matter here; what counts is the consequences for reproduction. Hamilton classified social interactions by their effect on the two participants:

| | recipient gains | recipient loses |
|---|---|---|
| **actor gains** | cooperation (mutual benefit) | selfishness |
| **actor loses** | altruism | spite |

**The coefficient of relatedness** $r$ is the probability that, at a given place in the genome, a relative has the same allele as I do, inherited from a common ancestor. In diploid animals: parent and offspring $0.5$, full siblings $0.5$, half-siblings $0.25$, aunt and niece $0.25$, first cousins $0.125$.

**Kin selection** is the selection of genes through the success of relatives that carry copies of the same genes. An individual passes on genes not only through its own offspring (*direct fitness*) but also by helping relatives (*indirect fitness*). The sum of the two is **inclusive fitness**.

**Hamilton's rule.** A gene for altruistic behaviour spreads in a population if

$$rB > C.$$

Here $C$ is the number of its own offspring that the actor loses, $B$ the number of additional offspring of the recipient, and $r$ the relatedness between the actor and the recipient. $B$ and $C$ must be in the same “currency” (offspring or lives). Haldane famously said that he would give his life for two brothers or eight cousins: $2 \cdot 0.5 = 1$ and $8 \cdot 0.125 = 1$, which is exactly the break-even point.

Animals do not do calculations. The rule describes which genes spread. In practice individuals recognise relatives by indirect cues: who grew up in the same nest, how they smell, how they call.

**Altruism between non-relatives.** Non-relatives also sometimes help each other if the favour is returned. This is **reciprocal altruism**: vampire bats share blood with a neighbour who helped them the night before. It works only among individuals that meet often and remember who cheated.

**Eusociality** is the highest level of sociality. Three conditions must be met:

1. cooperative care of the brood,
2. overlap of at least two adult generations in the colony,
3. reproductive division of labour: some individuals reproduce, others are (almost) sterile.

Eusocial animals include many hymenopterans (ants, some bees and wasps), all termites, the naked mole-rat (*Heterocephalus glaber*) and some species of shrimp.

**Haplodiploidy.** In hymenopterans females develop from fertilised eggs (diploid) and males from unfertilised ones (haploid). The father has only one set of chromosomes, so all his daughters receive the same half of the genome from him. On the paternal half two sisters certainly have the same allele, on the maternal half only in half of cases. Sisters are therefore related by $r = 0.75$, whereas a worker would be related to a daughter by only $0.5$. Raising sisters would thus bring more copies of genes than raising daughters.

:::premisli
The queen mates with two males and each fertilises half the eggs. Predict: are the workers on average still more closely related to their sisters than to their own daughters?
---
No. Sisters with the same father have $r = 0.75$, but sisters with different fathers only $0.25$ (same mother, different fathers). The average is $\dfrac{0.75 + 0.25}{2} = 0.5$, the same as for a daughter. The advantage of haplodiploidy disappears with as few as two fathers.
:::

## Rešeni primeri

### Example 1: the “Alarm call” card

In class you are playing the board game “Gene League”. The player is a squirrel that spots a buzzard. The “Alarm call” card tells it: the call increases the risk of being caught, which costs it $0.2$ of an offspring on average. A full sister whose life is saved by the call therefore has on average $0.6$ of an offspring more. Does it pay to play the card?

**Podatki:** $C = 0.2$ of an offspring, $B = 0.6$ of an offspring, the recipient is a full sister
**Iščemo:** whether Hamilton's rule holds

:::formula
$rB > C$, full siblings: $r = 0.5$
:::

**Rešitev:**

1. Relatedness to a full sister: $r = 0.5$.
2. Indirect benefit: $rB = 0.5 \cdot 0.6 = 0.3$.
3. We compare it with the cost: $0.3 > 0.2$. The indirect benefit is greater than the loss, so the rule holds.
4. Answer: it pays to play the card, and in this case the gene for the alarm call spreads.

### Example 2: the smallest benefit

A female squirrel warns her half-sister with a call. The cost of the call is $0.3$ of an offspring. How large must the benefit to the half-sister be at least for the call to pay off?

**Podatki:** $C = 0.3$ of an offspring, the recipient is a half-sister
**Iščemo:** the smallest benefit $B$

:::formula
$rB > C \;\Rightarrow\; B > \dfrac{C}{r}$
:::

**Rešitev:**

1. Half-sisters have only one parent in common, so $r = 0.25$.
2. We divide the inequality by $r$ (a positive number, so the sign stays): $B > \dfrac{0.3}{0.25} = 1.2$.
3. Check at the boundary: $0.25 \cdot 1.2 = 0.3$, which is exactly equal to $C$.
4. Answer: because of the call the half-sister must gain more than $1.2$ offspring. Since the cost is only $0.3$, the benefit must be more than four times the cost.

### Example 3: sisters or daughters in bees

A hymenopteran worker has a choice: she can raise $4$ sisters (the queen mated with a single male) or, if she were to reproduce herself, $3$ daughters. Which brings her more copies of her genes?

**Podatki:** $4$ sisters, $3$ daughters, haplodiploidy, one father
**Iščemo:** the relatedness between sisters and a comparison of the “gene points”

:::formula
$r_{\text{sister}} = 0.5 \cdot 1 + 0.5 \cdot 0.5$, points $= r \cdot \text{number of individuals}$
:::

**Rešitev:**

1. A worker gets half her genome from her father. The father is haploid, so on this half a sister certainly has the same allele (probability $1$).
2. She gets the other half from the queen; the queen is diploid, so the probability of the same allele is $0.5$.
3. $r_{\text{sister}} = 0.5 \cdot 1 + 0.5 \cdot 0.5 = 0.75$.
4. Sisters: $4 \cdot 0.75 = 3$ points. Daughters: $3 \cdot 0.5 = 1.5$ points.
5. Answer: raising sisters brings twice as many copies of her genes as having daughters of her own.

### Example 4: now it's your turn

In reality a colony raises not only sisters but also brothers (males for mating). A worker can raise $4$ sisters and $4$ brothers ($r_{\text{brother}} = 0.25$), or on her own $8$ offspring ($r = 0.5$ for each). Which pays off more for her?

**Podatki:** $4$ sisters with $r = 0.75$; $4$ brothers with $r = 0.25$; $8$ offspring of her own with $r = 0.5$
**Iščemo:** a comparison of the “gene points”

:::formula
points $= \sum r \cdot \text{number of individuals}$
:::

**Rešitev:**

1. Sisters: $4 \cdot 0.75 = 3$ points.
2. Now calculate the points for the brothers, the sum of the two, and the points for her own offspring, then compare.

:::premisli
Who wins: sisters and brothers together, or her own offspring?
---
Brothers: $4 \cdot 0.25 = 1$ point, altogether $3 + 1 = 4$. Her own offspring: $8 \cdot 0.5 = 4$ points. The result is a draw: at a sex ratio of $1 : 1$ haplodiploidy alone gives no advantage.
:::

## Pogoste napake

- **“For the good of the species.”** A student explains that workers sacrifice themselves because this benefits the species. But a gene that sacrifices an individual for *any* member of the species would be displaced by selfish alleles. Altruism spreads because the help goes to carriers of the same alleles, that is, to relatives. What matters is relatedness $r$, not membership of the species.
- **$r$ as the proportion of shared genes.** “Humans and chimpanzees share $98\,\%$ of their genes, so $r = 0.98$.” No: $r$ measures the probability of the same allele *due to a recent common ancestor*, above the population average. For a brother it is $0.5$, not $0.999$.
- **Comparing $B$ with $C$ without $r$.** “The benefit $3$ is greater than the cost $1$, so it always pays off.” For a cousin $rB = 0.125 \cdot 3$, which is less than $1$. You must always multiply the benefit by the relatedness.
- **“Haplodiploidy explains eusociality.”** Termites and naked mole-rats are diploid and eusocial, while many haplodiploid wasps are not. Moreover, brothers are related to a worker by only $0.25$, and queens often mate with several males. Today more weight is given to the ancestral monogamy of queens and to ecological conditions (a valuable nest worth defending).
- **“The animal estimates relatedness and decides.”** Hamilton's rule describes the selection of genes over generations, not a conscious calculation. The mechanisms are simple: familiarity, smell, a shared nest.

## Povzetek

- Biological altruism: the actor loses offspring of its own, the recipient gains.
- Coefficient of relatedness $r$: the probability of the same allele due to a common ancestor (siblings $0.5$, half-siblings $0.25$, first cousins $0.125$).
- Kin selection: genes also spread through relatives; inclusive fitness = direct + indirect.
- Hamilton's rule: altruism spreads if $rB > C$.
- Reciprocal altruism helps to explain help between non-relatives that meet repeatedly.
- Eusociality: cooperative care of the brood, overlap of generations, division of reproduction. In hymenopterans sisters have $r = 0.75$ (haplodiploidy), but this is not the only explanation.

## Za izpit

You need to be able to state:
- the definition of biological altruism and Hamilton's classification of social interactions (cooperation, selfishness, altruism, spite);
- the definition of the coefficient of relatedness $r$ and its calculation from a pedigree with $r = \sum \left(\tfrac{1}{2}\right)^{L}$ for siblings, half-siblings, aunt and niece, and first cousins;
- Hamilton's rule $rB > C$ with the meaning of all three quantities and the condition of the same “currency”, and the concepts of direct, indirect and inclusive fitness;
- the conditions for reciprocal altruism between non-relatives;
- the three conditions of eusociality and the groups of animals in which we find it;
- the derivation of $r_{\text{sister}} = 0.75$ under haplodiploidy, the average $\bar r = 0.25 + \dfrac{0.5}{k}$ with $k$ fathers, and the reasons why haplodiploidy alone does not explain eusociality.

### Task 1

In a hymenopteran colony the queen has mated with $k$ males, which contributed equally to fertilising the eggs. A worker has two options. If she stays in the colony, her work raises $12$ siblings: $9$ sisters and $3$ brothers. If she leaves the colony and reproduces on her own, she raises $8$ offspring of her own ($r = 0.5$ for each). (a) Derive the average relatedness $\bar r$ between the worker and a sister she raises as a function of $k$. (b) Compare the two options in “gene points” for $k = 1$ and $k = 2$. (c) Up to what largest $k$ does helping in the colony still pay off? (d) For $k = 2$, what is the largest number of her own offspring that independent reproduction may bring for helping still to pay off?

**Rešitev:**

1. A sister has the same father as the worker with probability $\dfrac{1}{k}$; then $r = 0.75$. With probability $1 - \dfrac{1}{k}$ they have different fathers and are linked only through the queen: on the maternal half of the genome the probability of the same allele is $0.5$, on the paternal half $0$, so $r = 0.5 \cdot 0.5 = 0.25$.
2. Average: $\bar r = \dfrac{1}{k} \cdot 0.75 + \left(1 - \dfrac{1}{k}\right) \cdot 0.25 = 0.25 + \dfrac{0.5}{k}$.
3. A brother develops from an unfertilised egg and has only the queen's genes, so the worker is related to him by $0.25$ regardless of $k$. The brothers bring $3 \cdot 0.25 = 0.75$ points.
4. Her own offspring: $8 \cdot 0.5 = 4$ points.
5. For $k = 1$: $\bar r = 0.75$, sisters $9 \cdot 0.75 = 6.75$ points, altogether $6.75 + 0.75 = 7.5$ points. This is more than $4$.
6. For $k = 2$: $\bar r = 0.5$, sisters $9 \cdot 0.5 = 4.5$ points, altogether $4.5 + 0.75 = 5.25$ points. Still more than $4$.
7. In general: the points for helping are $9 \cdot \left(0.25 + \dfrac{0.5}{k}\right) + 0.75 = 3 + \dfrac{4.5}{k}$. The condition $3 + \dfrac{4.5}{k} > 4$ gives $\dfrac{4.5}{k} > 1$, so $k < 4.5$.
8. Check: for $k = 4$ we have $\bar r = 0.375$ and $9 \cdot 0.375 + 0.75 = 4.125$ points, which is more than $4$. For $k = 5$ we have $\bar r = 0.35$ and $9 \cdot 0.35 + 0.75 = 3.9$ points, which is less than $4$.
9. For (d): with $k = 2$ helping brings $5.25$ points. Her own offspring bring $0.5\,n$; the condition $0.5\,n < 5.25$ gives $n < 10.5$.
10. Answer: (a) $\bar r = 0.25 + \dfrac{0.5}{k}$. (b) Helping brings $7.5$ points with one father and $5.25$ points with two, while independent reproduction brings $4$ points; helping pays off in both cases. (c) Helping pays off up to $k = 4$, but no longer with five or more fathers. (d) For $k = 2$ helping pays off as long as independent reproduction does not bring more than $10$ offspring. Here helping wins because in the colony the worker raises more individuals ($12$ instead of $8$), with more sisters than brothers among them, not because of haplodiploidy itself.

### Task 2

State Hamilton's rule precisely, together with the meaning of all the quantities in it. Derive it by counting copies of the actor's genes, and use it to explain why the explanation “workers sacrifice themselves for the good of the species” does not hold.

**Rešitev:**

1. Rule: a gene for altruistic behaviour spreads in a population if $rB > C$.
2. Quantities: $C$ is the number of its own offspring that the actor loses because of the behaviour. $B$ is the number of additional offspring that the recipient gains because of the behaviour. $r$ is the coefficient of relatedness between the actor and the recipient, that is, the probability that at a given place in the genome the recipient has the same allele due to a common ancestor. $B$ and $C$ must be in the same “currency”.
3. Loss: each of its own offspring carries $0.5$ of the actor's genes, so the actor loses $0.5\,C$ copies (its direct fitness decreases).
4. Gain: the recipient is related to the actor by $r$, and the recipient's offspring by $0.5\,r$. The additional $B$ offspring bring $0.5\,rB$ copies (the indirect fitness increases).
5. The gene spreads if the gain is greater than the loss: $0.5\,rB > 0.5\,C$. Dividing by $0.5$ gives $rB > C$. The inclusive fitness of the actor then increases.
6. “For the good of the species”: if the actor helps any member of the species whatsoever, the recipient is on average unrelated, $r = 0$. Then $rB = 0$, and the condition $0 > C$ does not hold for any positive cost. An allele for such sacrifice would be displaced by selfish alleles, whose carriers accept the benefit but do not pay the cost.
7. Conclusion: altruism persists only if the help is directed towards carriers of the same alleles, that is, relatives ($r > 0$), and the benefit is large enough: $B > \dfrac{C}{r}$. Workers help the queen, who produces their sisters and brothers, not the species.

### Task 3

Explain, with reasons, whether haplodiploidy is sufficient as an explanation of eusociality. First state the conditions of eusociality and derive the relatedness between sisters under haplodiploidy, then give the evidence for and against.

**Rešitev:**

1. Eusociality requires three things: cooperative care of the brood, overlap of at least two adult generations in the colony, and reproductive division of labour (some individuals reproduce, others are almost sterile).
2. Relatedness between sisters: the paternal half of the genome is certainly the same in both sisters, because the father is haploid (probability $1$); on the maternal half the probability of the same allele is $0.5$. So $r_{\text{sister}} = 0.5 \cdot 1 + 0.5 \cdot 0.5 = 0.75$, which is more than $0.5$ for a daughter of her own.
3. For: raising a sister brings more copies of genes than raising a daughter, and eusociality has arisen several times in hymenopterans. Ant workers invest in the sexes at close to a $3 : 1$ ratio in favour of females (Trivers and Hare), which corresponds to the ratio of relatedness $0.75 : 0.25$.
4. Against, brothers: a worker is related to a brother by only $0.25$. At a sex ratio of $1 : 1$ the average relatedness to siblings is $\dfrac{0.75 + 0.25}{2} = 0.5$, the same as to her own offspring.
5. Against, several fathers: with $k$ fathers $\bar r = 0.25 + \dfrac{0.5}{k}$. For $k = 2$ already $\bar r = 0.5$, and for $k = 10$ only $0.3$. The honeybee queen mates with numerous drones, and yet the colony is eusocial.
6. Against, distribution: termites and naked mole-rats are diploid and eusocial, while many haplodiploid wasps are solitary. Haplodiploidy is therefore neither a necessary nor a sufficient condition.
7. Conclusion: haplodiploidy is not sufficient. Eusociality is better explained by the ancestral monogamy of queens, which ensures high relatedness in the colony, and by ecological conditions such as a valuable nest worth defending. At most, haplodiploidy made it easier for eusociality to arise in hymenopterans.

## Drugače: Z analogijo

A cycling team in a grand tour is like a family at the nest. The team leader is the “breeder”: only he can win the overall classification. The domestiques are the “workers”: they ride in the wind so that the leader saves his strength.

- **Cost $C$:** the domestique gives up his own chances of a stage win.
- **Benefit $B$:** the leader has a better chance of overall victory.
- **Relatedness $r$:** the share of the total prize money that goes to the domestique. In a team this is a contract, in animals shared alleles.

The domestique will work hard if his share of the leader's victory is greater than what he would get on his own. This is exactly what $rB > C$ says.

Where the analogy breaks down: a cyclist makes conscious decisions and may become the leader next year. An ant worker is often permanently sterile, and her behaviour is the result of gene selection, not a contract.

## Drugače: Bolj natančno

**Calculating $r$ from a pedigree.** For each path between two individuals through a common ancestor count the steps $L$ (from one individual to the ancestor and on to the other). For diploid organisms without inbreeding

$$r = \sum_{\text{paths}} \left(\tfrac{1}{2}\right)^{L}.$$

Full siblings have two paths (through the mother and through the father) of length $2$: $r = 2 \cdot \tfrac{1}{4} = 0.5$. First cousins have two paths of length $4$: $r = 2 \cdot \tfrac{1}{16} = 0.125$.

**Asymmetry under haplodiploidy.** A mother is related to her son by $0.5$, but a son to his mother by $1$, because he has only her genes. A worker is related to a sister by $0.75$ and to a brother by $0.25$.

**Several fathers.** If the queen mates with $k$ males that contribute equally, the average relatedness between workers is

$$\bar r = 0.25 + \frac{0.5}{k}.$$

For $k = 1$ it is $0.75$, for $k = 2$ it is $0.5$, and for $k = 10$ only $0.3$. In the honeybee the queen mates with numerous drones, and yet the colony is eusocial. Eusociality evolved in ancestors with monogamous queens; later multiple mating no longer did away with a eusociality that was already established.

**Sex ratio.** Because workers “value” sisters three times as much as brothers ($0.75 : 0.25$), from the workers' point of view the optimal investment in the sexes would be $3 : 1$ in favour of females, but from the queen's point of view $1 : 1$. In ants Trivers and Hare did indeed find investments that approach the ratio $3 : 1$. This is one of the stronger pieces of evidence that relatedness shapes the behaviour of workers.

**Hamilton's rule in the currency of genes.** The actor loses $C$ of its own offspring, each carrying $0.5$ of its genes. The recipient gains $B$ offspring, which are related to the actor by $0.5\,r$. The condition $0.5\,rB > 0.5\,C$ is equivalent to $rB > C$.

## Preveri se

? In a colony of naked mole-rats only one female reproduces, several generations care for the young together, and most individuals never reproduce. Which concept describes this kind of organisation?
- reciprocal altruism
~ Reciprocal altruism is an exchange of favours between (often unrelated) individuals, not the structure of a colony with castes.
- kin selection
~ Kin selection is a mechanism that can explain how the colony arose, not a name for the organisation itself.
+ eusociality
- haplodiploidy
~ Haplodiploidy is the mode of sex determination in hymenopterans. Naked mole-rats are diploid.
> All three conditions of eusociality are met: cooperative care of the brood, overlap of generations and reproductive division of labour.

? Rank the relatives of a diploid animal by coefficient of relatedness from the largest to the smallest.
+ full sister > half-sister = niece > first cousin
- full sister = half-sister > niece > first cousin
~ A half-sister has only one parent in common, so her relatedness is half as large: $0.25$, not $0.5$.
- first cousin > niece > half-sister > full sister
~ The order is reversed. A more distant relative has a smaller $r$, since the probability is halved at each step.
- full sister > niece > half-sister > first cousin
~ A niece and a half-sister are equally closely related: both have $r = 0.25$.
> Values: full sister $0.5$, half-sister $0.25$, niece $0.25$, first cousin $0.125$.

? What happens to the advantage that haplodiploidy gives to raising sisters if the queen mates with several males?
- It stays the same, because all the workers are daughters of the same queen.
~ The relatedness through the queen does indeed remain, but sisters with a different father are related to a worker by only $0.25$.
+ It decreases; with just two equally successful fathers the average relatedness between sisters is $0.5$, the same as to a daughter.
- It increases, because there is greater genetic diversity in the colony.
~ Genetic diversity can benefit the colony (e.g. in disease resistance), but the average relatedness between workers falls, it does not rise.
> The average is $0.25 + \dfrac{0.5}{k}$; for $k = 2$ it is $0.5$. The advantage of sisters over daughters disappears.

? A female warns her half-sister with a call. The call costs her $1$ offspring and brings the half-sister $3$ more offspring. Does Hamilton's rule predict that such a call spreads?
- Yes, because the benefit $3$ is greater than the cost $1$.
~ The benefit must be multiplied by the relatedness. The comparison $B > C$ is valid only for $r = 1$.
+ No, because $rB = 0.75$ is less than $C = 1$.
- Yes, because $rB = 1.5$ is greater than $C = 1$.
~ You get this with $r = 0.5$, which is right for a full sister. A half-sister has $r = 0.25$.
> $rB = 0.25 \cdot 3 = 0.75 < 1$. For a full sister the call would pay off, for a half-sister it does not.

? Helping a first cousin costs the actor $0.5$ of an offspring. What benefit $B$ must the cousin gain at least for the help to pay off?
- more than $0.0625$
~ You get this if you multiply $C \cdot r$. From $rB > C$ it follows that you must divide: $B > \dfrac{C}{r}$.
- more than $1$
~ This would be right for a full sibling ($r = 0.5$), not for a first cousin.
+ more than $4$
> $B > \dfrac{C}{r} = \dfrac{0.5}{0.125} = 4$ offspring.

:::simboli
r | coefficient of relatedness | r = \sum_{\text{paths}} \left(\tfrac{1}{2}\right)^{L} | – | from 0 to 1
B | benefit: additional offspring of the recipient | | – | in the same “currency” as C
C | cost: the actor's own offspring lost | | – | in the same “currency” as B
L | number of steps on the path through a common ancestor | | – | counted separately for each path
k | number of males with which the queen mates | | – | the males contribute equally
\bar{r} | average relatedness between workers | \bar{r} = 0.25 + \frac{0.5}{k} | – | for k = 1 it is 0.75
r_{\text{sister}} | relatedness between sisters under haplodiploidy | r_{\text{sister}} = 0{,}5 \cdot 1 + 0{,}5 \cdot 0{,}5 | – | 0{,}75
:::
