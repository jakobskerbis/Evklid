---
izvirnik: 25f9d2802fe9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Testosterone is the male sex hormone that stimulates sperm production in the testes. A bodybuilder who injects it for months to get bigger muscles should therefore have more sperm than ever. At the doctor's, however, he learns the opposite: he has almost no sperm and his testes have shrunk. Many such athletes are temporarily infertile.

This paradox is not a mistake in the doctor's report. It is explained by the same mechanism that the contraceptive pill relies on and that doping in athletes merely abused. To understand it, you need to know how sex cells form and what gives orders to the testes and ovaries.

## Razlaga

**A tempting idea: “It always takes two to make offspring.”** In many animals it does not. **Asexual reproduction** needs only one parent. A hydra grows a **bud**, which breaks off as a new animal. A flatworm divides into two pieces and each one regrows the missing part. In aphids, females develop in summer from unfertilised eggs, which is called **parthenogenesis**; in bees, drones also develop from unfertilised eggs, but they receive only half of the queen's chromosomes.

In budding, fission and summer aphids the offspring are **clones**: genetically identical to the parent. This is fast and does not require finding a mate. The weakness is revealed by the first new disease: what destroys one destroys them all.

**A tempting idea: “Sexual reproduction is just a slower route to the same thing.”** In **sexual reproduction** two **sex cells** (gametes) fuse: a sperm cell and an egg cell. Each has half the number of chromosomes, $n$. The resulting **zygote** has the full number again, $2n$. Each offspring is a new mixture of both parents' genes, so the offspring differ from one another and at least some survive a change in the environment.

| | Asexual | Sexual |
|---|---|---|
| Parents | one | two (may be hermaphrodites) |
| Offspring | clones | all different |
| Speed | high | lower |
| Example | hydra, aphids | fish, birds, humans |

Fish and frogs lay their eggs in water, where the male fertilises them: **external fertilisation**, with a huge number of eggs because most of them perish. Reptiles, birds and mammals have **internal fertilisation** in the female's body, so there are fewer eggs.

In the simulation below, “Types of reproduction”, sort the examples into fission, budding, parthenogenesis or fragmentation (a new animal grows from a part of the body that has broken off) and sexual reproduction. Notice where the garden snail belongs: it is a hermaphrodite, yet it still mates with another snail.

**A tempting idea: “Sex cells form like all other cells, by mitosis.”**

:::premisli
Human body cells have $46$ chromosomes. How many would a zygote have if the sperm cell and the egg cell were formed by mitosis? And a zygote in the next generation?
---
$46 + 46 = 92$, and in the next generation $184$. The number would double every time, so sex cells must form by a division that halves it.
:::

This division is **meiosis**: two successive divisions after which a cell with $2n$ chromosomes gives cells with $n$ chromosomes ($23$ in humans). During meiosis homologous chromosomes (the two chromosomes of the same pair) exchange parts (**crossing over**), and the pairs are distributed to the daughter cells independently of one another. That is why two sperm cells from the same man are almost always different.

**Spermatogenesis** takes place in the seminiferous tubules of the testes from puberty to old age. One starting cell, the **primary spermatocyte**, gives **four** sperm cells. **Oogenesis** begins in the ovary even before a girl is born: the immature egg cells, **primary oocytes**, stop in the middle of the first division. From puberty onwards, one oocyte develops further each month. It gives **one** large egg cell with all the food reserves; the other cells get only a little cytoplasm and perish as **polar bodies**. The second division is completed only at fertilisation.

The **reproductive organs** do two jobs: they make gametes and hormones, and they bring the gametes together.

| Organ | Function |
|---|---|
| testes (in the scrotum) | sperm, testosterone |
| epididymis, sperm duct | maturation and path of the sperm |
| seminal vesicles, prostate | seminal fluid |
| penis with urethra | transfer of sperm into the vagina |
| ovaries | egg cells, oestrogen, progesterone |
| oviduct | path of the egg cell, fertilisation |
| uterus | development of the embryo |
| vagina | receives sperm, birth canal |

The testes hang outside the abdomen because sperm form best at a temperature a few degrees below body temperature.

**A tempting idea: “More sex hormone means more sex cells.”** The testes and ovaries do not work on their own. The **hypothalamus** secretes a hormone that stimulates the **pituitary gland**, which in turn secretes **FSH** (follicle-stimulating hormone) and **LH** (luteinising hormone). In men LH stimulates the testes to secrete testosterone, while FSH and testosterone together control sperm production. Testosterone in the blood inhibits the hypothalamus and the pituitary: this is the **negative feedback** you know from the endocrine system.

Now the paradox is solved. The pituitary senses the injected testosterone as “enough”, so it almost stops secreting FSH and LH. Without them the testes are idle and shrink.

In women the hormones go round in the **menstrual cycle**, which usually lasts $21$ to $35$ days ($28$ on average). The first day of menstruation is day 1 of the cycle.

1. **The follicle grows.** FSH stimulates the growth of a follicle, a small sac containing an oocyte. The follicle secretes oestrogen, which rebuilds the lining of the uterus.
2. **Ovulation.** When there is a lot of oestrogen, the pituitary suddenly secretes a large amount of LH. The follicle bursts and releases the egg cell, about **$14$ days before the next menstruation**.
3. **Corpus luteum.** The remains of the follicle secrete progesterone, which prepares the lining for an embryo and inhibits FSH and LH.
4. **Menstruation.** Without fertilisation the corpus luteum breaks down after about two weeks, progesterone falls and the lining is shed.

:::risba premica
opis: The days of a 28-day menstrual cycle. Menstruation lasts from day 1 to day 5, the fertile days are from day 9 to day 15, and ovulation is on day 14.
od: 0
do: 28
oznake: 7
interval: 1 .. 5 | menstruation
interval: 9 .. 15 | fertile days
točka: 14 | ovulation
:::

**Fertilisation** takes place in the oviduct. A sperm cell has a head with a nucleus ($n$) and an **acrosome**, whose enzymes dissolve the coat of the egg cell, and a tail powered by mitochondria. Only one enters: immediately afterwards the coat changes so that it lets no others through. The nuclei fuse into a zygote with $46$ chromosomes. The egg cell lives for about one day and sperm in the female reproductive tract for up to five days, so about seven days of the cycle are **fertile**: from five days before ovulation to one day after it, as the number line above shows.

:::premisli
The contraceptive pill contains oestrogen and a progestogen, which is similar to progesterone. Predict what it does to FSH, LH and ovulation.
---
The hormones in the pill inhibit the hypothalamus and the pituitary, just as the corpus luteum does. FSH and LH stay low, the follicle does not mature and there is no ovulation. This is the same mechanism as in the bodybuilder taking testosterone.
:::

**A tempting idea: “All contraception protects against everything.”** **Contraception** prevents pregnancy. **Hormonal** methods (pill, patch, implant) mostly prevent ovulation. An **intrauterine device** hinders sperm and the implantation of the embryo in the uterus. A **condom** stops sperm and is the only method that also protects against sexually transmitted infections, such as HIV. **Natural methods** (counting days) are the least reliable, because ovulation can shift. We compare reliability using the **Pearl Index**: how many out of $100$ women become pregnant in one year despite using the method.

## Rešeni primeri

### Example 1: a racehorse's chromosomes

A horse has $64$ chromosomes in its body cells. How many does a stallion's sperm cell have, how many does a mare's egg cell have, and how many does a foal have?

**Podatki:** $2n = 64$ (body cell of a horse)
**Iščemo:** the number of chromosomes in a gamete ($n$) and in the zygote

:::formula
a gamete has half: $n = \dfrac{2n}{2}$; zygote: $n + n = 2n$
:::

**Rešitev:**

1. Gametes are formed by meiosis, which halves the number: $\dfrac{64}{2} = 32$.
2. The sperm cell and the egg cell each have $32$ chromosomes.
3. At fertilisation the nuclei fuse: $32 + 32 = 64$.
4. Answer: the gametes have $32$ chromosomes each, and the foal has $64$ again, like its parents.

### Example 2: twins in a basketball team

Twin brothers play in the same team but do not look alike: they are fraternal twins, from two egg cells and two sperm cells. Humans have $23$ pairs of chromosomes. How many different sperm cells can form purely because of the independent assortment of the pairs? How many different zygotes can the parents have?

**Podatki:** $n = 23$ pairs of chromosomes, each pair can go into a gamete in $2$ ways
**Iščemo:** the number of different gametes $K$ and zygotes $K_\mathrm{z}$

:::formula
$K = 2^{n}$ and $K_\mathrm{z} = K \cdot K$
:::

**Rešitev:**

1. From each pair one chromosome out of two goes into the gamete, and the $23$ pairs are distributed independently: $2^{23} = 8388608$.
2. The mother can also produce this many different egg cells. Any sperm cell can meet any egg cell: $8388608 \cdot 8388608 = 70368744177664$.
3. This is about $7.0 \cdot 10^{13}$, and crossing over increases the possibilities even further.
4. Answer: the father can produce about $8.4$ million different sperm cells, and the parents together about $7 \cdot 10^{13}$ different zygotes. That is why fraternal twin brothers are only as alike as any other two brothers.

### Example 3: a swimmer's fertile days

A swimmer has a regular cycle $30$ days long. On approximately which day does she ovulate? Which days of the cycle are fertile if sperm live for $5$ days and the egg cell for $1$ day?

**Podatki:** $L = 30\,\text{days}$, sperm live for $5\,\text{days}$, the egg cell for $1\,\text{day}$, ovulation $14\,\text{days}$ before the next menstruation
**Iščemo:** the day of ovulation $d_\mathrm{o}$ and the fertile days

:::formula
$d_\mathrm{o} = L - 14$; fertile days from $d_\mathrm{o} - 5$ to $d_\mathrm{o} + 1$
:::

**Rešitev:**

1. We count back from the next menstruation: $30 - 14 = 16$, so ovulation is on day 16.
2. Sperm that arrive $5$ days earlier still live to meet the egg cell: $16 - 5 = 11$.
3. The egg cell lives for one more day after ovulation: $16 + 1 = 17$.
4. Answer: ovulation is around day 16, and the fertile days are from day 11 to day 17. Because the cycle can change (for example during hard training), counting days is an unreliable method of contraception.

### Example 4: your turn

In a study, $500$ women used the same contraceptive method for one year. $3$ became pregnant. Calculate the Pearl Index.

**Podatki:** $N = 3$ pregnancies, $500$ women, $12$ months
**Iščemo:** the Pearl Index $P$

:::formula
$P = \dfrac{N \cdot 1200}{M}$, where $M$ is the total number of months of use
:::

The number $1200 = 100 \cdot 12$ converts the result to $100$ women in one year.

**Rešitev:**

1. Total time of use: $M = 500 \cdot 12 = 6000$ months.
2. Substitute into the formula and calculate, then check:

:::premisli
What is $P$? What does the number tell us?
---
$P = \dfrac{3 \cdot 1200}{6000} = 0.6$. Out of $100$ women who use the method for one year, fewer than one becomes pregnant.
:::

## Pogoste napake

- **“Ovulation is always on day 14.”** Only in a $28$-day cycle. What is constant is the time from ovulation to the next menstruation, about $14$ days. In a $35$-day cycle ovulation is around day 21.
- **“One oocyte gives four egg cells.”** That is true only for sperm cells. Oogenesis gives one egg cell, which keeps all the food reserves; the rest are polar bodies.
- **“More testosterone, more sperm.”** Testosterone from outside silences the pituitary through negative feedback, and without FSH and LH the testes stop working.
- **“Sex cells have $46$ chromosomes.”** Sex cells are formed by meiosis and have $23$ chromosomes; only the zygote has $46$.
- **“The pill also protects against infections.”** It only prevents ovulation. Only a condom protects against sexually transmitted infections.

## Povzetek

- Asexual reproduction (budding, fission, parthenogenesis): one parent, offspring are clones, fast. Sexual: gametes ($n$) fuse into a zygote ($2n$), offspring are different.
- Meiosis halves the number of chromosomes; crossing over and independent assortment ($2^{23}$ possibilities) give variation. Spermatogenesis: $1 \to 4$ sperm cells; oogenesis: $1$ egg cell and polar bodies.
- Male organs: testes, epididymis, sperm duct, glands, urethra. Female: ovaries, oviducts, uterus, vagina.
- Hypothalamus, pituitary (FSH, LH), gonads (testosterone, oestrogen, progesterone); negative feedback.
- Cycle: growth of the follicle, ovulation about $14$ days before menstruation, corpus luteum, menstruation. Fertilisation in the oviduct, one sperm cell.
- Contraception: hormonal methods prevent ovulation, a condom also protects against infections, counting days is the least reliable; Pearl Index.

## Drugače: Kot zgodba

The start is in the vagina and the finish in the oviduct, only some $15$ to $20$ centimetres away. On the starting line are several hundred million competitors, each with $23$ chromosomes in its head and mitochondria in its neck as fuel.

The first part of the course is acidic and many stop right there. Then the course splits into two oviducts, but the finish is in only one of them. Only a few hundred reach the egg cell. All of them at once dissolve its coat with their acrosomes. When the first one breaks through, the coat changes and the door closes to all the others.

The winner does not get a medal. Its nucleus fuses with the nucleus of the egg cell, and two halves of $23$ make a whole with $46$ chromosomes: a zygote, the first cell of a new human being.

## Drugače: Korak za korakom s številkami

Follow the number of chromosomes in humans:

1. Body cell of a man and of a woman: $46$ ($2n$).
2. After meiosis: sperm cell $23$, egg cell $23$ ($n$).
3. One primary spermatocyte gives $4$ sperm cells, one primary oocyte gives $1$ egg cell.
4. Fertilisation: $23 + 23 = 46$, the zygote has $2n$ again.

Now follow the days of a $28$-day cycle:

1. Days 1–5: menstruation, FSH starts the growth of a follicle.
2. Up to day 14: the follicle grows, there is more and more oestrogen.
3. Day 14: LH peak, ovulation ($28 - 14 = 14$).
4. Days 15–28: corpus luteum, progesterone; without fertilisation a new cycle begins on day 29.

## Preveri se

? In aphids, females develop in summer from unfertilised eggs. What is this type of reproduction called?
- Budding
~ In budding a new animal grows out of the parent's body, not from an egg.
+ Parthenogenesis
- External fertilisation
~ There is no fertilisation here at all: the eggs are unfertilised.
- Meiosis
~ Meiosis is the division that produces sex cells, not a type of reproduction.
> Parthenogenesis is the development of offspring from an unfertilised egg cell; it is a form of asexual reproduction.

? Which order of events in the menstrual cycle is correct, starting with menstruation?
- menstruation, ovulation, growth of the follicle, corpus luteum
~ The egg cell is released from a mature follicle, so the follicle has to grow first.
+ menstruation, growth of the follicle, ovulation, corpus luteum
- menstruation, growth of the follicle, corpus luteum, ovulation
~ The corpus luteum is what remains of the follicle after ovulation, so it cannot form before it.
> FSH stimulates the growth of the follicle, the LH peak triggers ovulation, and the remains of the follicle form the corpus luteum; when it breaks down, menstruation follows.

? What happens if an athlete injects testosterone for a long time?
- More sperm are produced, because testosterone stimulates them.
~ This is the tempting idea from the introduction. Testosterone from outside silences the pituitary through feedback.
- It has no effect on sperm, it acts only on muscles.
~ Testosterone also acts on the hypothalamus and the pituitary, which regulate the testes.
+ The pituitary secretes less FSH and LH, so fewer sperm are produced.
> Negative feedback: a lot of testosterone in the blood inhibits the hypothalamus and the pituitary. Without FSH and LH the testes almost stop making sperm.

? How many egg cells form from $12$ primary oocytes?
- $48$
~ Four cells from one form in the case of sperm. In oogenesis three of the parts are polar bodies.
- $24$
~ Meiosis has two divisions, but in oogenesis only one cell gets all the cytoplasm.
+ $12$
- $6$
~ The number of cells is not halved; it is the number of chromosomes in the cell that is halved.
> Each primary oocyte gives one egg cell and polar bodies, so $12$.

? A cycle is regular and $35$ days long. On approximately which day is ovulation?
- day 14
~ That is true only for a $28$-day cycle. What is constant is the $14$ days before menstruation.
- day 17 or 18
~ That is half the cycle ($\dfrac{35}{2} = 17.5$). Ovulation is not in the middle, but $14$ days before the end.
+ day 21
> Ovulation is about $14$ days before the next menstruation: $35 - 14 = 21$.

<<RACUN
vrednost: 64/2 | 32
vrednost: 32+32 | 64
vrednost: 2^23 | 8388608
vrednost: 2^23*2^23 | 70368744177664
vrednost: 30-14 | 16
vrednost: 16-5 | 11
vrednost: 16+1 | 17
vrednost: 500*12 | 6000
vrednost: 100*12 | 1200
vrednost: 3*1200/6000 | 0.6
vrednost: 46+46 | 92
vrednost: 92+92 | 184
vrednost: 35-14 | 21
vrednost: 35/2 | 17.5
vrednost: 28-14 | 14
vrednost: 23+23 | 46
>>

:::simboli
n | number of chromosomes in a gamete (number of pairs) | | – | a body cell has $2n$, in humans $46$
K | number of different gametes | K = 2^{n} | –
K_\mathrm{z} | number of different zygotes | K_\mathrm{z} = K \cdot K | –
L | length of the cycle | | day
d_\mathrm{o} | day of ovulation | d_\mathrm{o} = L - 14 | day
P | Pearl Index | P = \dfrac{N \cdot 1200}{M} | – | pregnancies per 100 women per year
N | number of pregnancies | | –
M | total number of months of use | | month
:::
