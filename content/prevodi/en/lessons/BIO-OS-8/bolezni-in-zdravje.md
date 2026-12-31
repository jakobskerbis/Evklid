---
izvirnik: c37a9d03403a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

While playing football, Lara falls on the artificial turf and grazes her knee. A few bacteria get into the wound. In a warm, moist wound a bacterium can divide into two every $20$ minutes. In $12$ hours that is $36$ doublings, so a single bacterium would become $2^{36}$ bacteria, which is about $69$ billion. That is more than eight times as many as there are people on Earth.

And yet Lara's knee heals within a week and she is playing again. Who stopped the bacteria?

The answer is the body's defences. Once you understand them, you also know why a coach sends a sick player home, why an antibiotic does not help against flu and why some diseases cannot be caught.

## Razlaga

**1. Example: what happens in a graze.** A bacterium is a single-celled organism without a nucleus; its DNA is in the cytoplasm. When it has enough food and warmth, it grows and divides into two. Each new cell divides again. In this way, the number of bacteria doubles in equal time intervals. The time between two divisions is the **doubling time** $t_d$.

:::risba stolpci
opis: Number of bacteria from one bacterium that doubles every 20 minutes. At 0 min there is 1 bacterium, at 20 min 2, at 40 min 4, at 60 min 8, at 80 min 16, at 100 min 32, at 120 min 64.
os: number of bacteria
stolpec: 0 min | 1
stolpec: 20 min | 2
stolpec: 40 min | 4
stolpec: 60 min | 8
stolpec: 80 min | 16
stolpec: 100 min | 32
stolpec: 120 min | 64
podnapis: Each bar is twice as high as the previous one.
:::

You get the number of doublings $n$ by dividing the time by the doubling time. You then calculate the number of bacteria in the same way as the number of cells in cell division, except that there is not necessarily just one at the start:

$$n = \frac{t}{t_d}$$

$$N = N_0 \cdot 2^n$$

Here $N_0$ is the initial number of bacteria and $N$ is the number of bacteria after time $t$.

**2. The first barrier: the skin.** Healthy skin is a barrier that bacteria cannot get through. A graze is a hole in this barrier. Blood flows from the wound, clots into a scab and closes the hole again. The nose, mouth and airways are protected by a moist **mucous membrane**, to which bacteria and dust stick.

**3. Inflammation and white blood cells.** Around the wound the skin turns red, becomes warm and swells. We call this **inflammation**. The blood vessels widen, so more blood flows to the wound. The blood brings **white blood cells** (leucocytes): cells that seek out bacteria and engulf them. Pus consists of dead white blood cells and bacteria.

:::premisli
Lara rinses the wound with clean water straight away and disinfects it. Instead of $100$ bacteria, only $1$ remains in the wound. How long would it take until there were at least $100$ again, if they double every $20$ minutes? Estimate first, then calculate.
---
$7$ doublings are needed, since $2^6 = 64$ is still too few, but $2^7 = 128$ is enough. That is $7 \cdot 20 = 140$ minutes, more than two hours. By then the white blood cells are already engulfing the bacteria. So rinsing a wound helps the defences a great deal.
:::

**4. From one example to all pathogens.** Bacteria are not the only **pathogens**: this is what we call all the tiny intruders that trigger disease in the body. A disease that is caused by a pathogen and passes from one person to another is an **infectious disease**.

| Type | Examples of diseases | What helps |
|---|---|---|
| bacterium | tonsillitis, scarlet fever | antibiotic |
| virus | flu, chickenpox | vaccination in advance |
| parasite | lice, intestinal worms | medicines |

A **virus** is much smaller still than a bacterium. It does not grow or divide by itself. It puts its genetic material into your cell and forces the cell to make new viruses. An **antibiotic** is a medicine that kills bacteria or stops their growth. It does not work on viruses: it attacks parts of the bacterial cell, and a virus is not a cell.

A **parasite** lives on or in another organism and feeds at its expense. That organism is the **host**. Fungi cause diseases too: you can pick up an itchy fungal infection between your toes in a damp changing room.

Pathogens spread through droplets when people cough and sneeze, by touch, through a shared water bottle or towel, through dirty food and water, and through bites (a tick).

**5. Antibodies and memory.** Some white blood cells make **antibodies**: proteins that stick to one particular pathogen and mark it for destruction. In a first infection it takes a few days until there are enough of them; that is why you are ill. After the infection, **memory cells** remain in the blood. If the same pathogen comes again, antibodies are made much faster and in greater numbers, so you usually do not fall ill. You are then **immune**.

A **vaccine** contains a weakened or dead pathogen, or only a part of it. The body makes antibodies and memory cells without falling ill.

:::premisli
Why do you usually not get chickenpox again once you have had it, while you can catch a cold several times a year?
---
Chickenpox is caused by a single virus. At the next infection, memory cells recognise it immediately. Colds are caused by more than $200$ different viruses. Antibodies against one do not recognise another, so each new cold virus infects you again.
:::

**6. Diseases without a pathogen.** **Injuries** are caused by force: a sprained ankle, a broken bone, concussion after a blow to the head. **Hereditary diseases** are caused by a fault in a gene that a child inherits from its parents. In haemophilia, the gene for a protein that clots the blood is damaged; a wound therefore bleeds for a long time. Hereditary diseases are not infectious.

**7. Looking after your health.** Wash your hands, have your own water bottle and towel, rinse and cover wounds. Get vaccinated according to the vaccination programme. Get enough sleep, exercise and eat healthily, because this strengthens the body's defences. Wear protective equipment for sport (helmet, pads) and warm up before a match. When you are ill, stay at home so that you do not infect your teammates.

## Rešeni primeri

### Example 1 (easier): bacteria in a graze

$1$ bacterium gets into Lara's graze and doubles every $20$ minutes. How many bacteria would there be in the wound after $3$ hours if nothing stopped them?

**Podatki:** $N_0 = 1$, $t_d = 20\,\mathrm{min}$, $t = 3\,\mathrm{h}$
**Iščemo:** the number of bacteria $N$

:::formula
$n = \dfrac{t}{t_d}$ and $N = N_0 \cdot 2^n$
:::

**Rešitev:**

1. We convert the time to minutes so that it has the same unit as $t_d$: $3\,\mathrm{h} = 180\,\mathrm{min}$.
2. Number of doublings: $n = \dfrac{180\,\mathrm{min}}{20\,\mathrm{min}} = 9$.
3. Each doubling multiplies the number by $2$: $N = 1 \cdot 2^9 = 512$.
4. Answer: after $3$ hours there would be $512$ bacteria in the wound. That is why it is important that white blood cells start working straight away.

### Example 2: who caught what

The coach writes down why players are missing. Jan has tonsillitis, and the doctor found bacteria in the throat swab. Maja has flu. Tim has lice in his hair. Eva sprained her ankle in a match. Nik has haemophilia. What causes their problems, who can infect their teammates and whom will an antibiotic help?

**Podatki:** Jan: tonsillitis, bacteria; Maja: flu; Tim: lice; Eva: sprained ankle; Nik: haemophilia
**Iščemo:** the type of disease, whether it is infectious and whether an antibiotic helps

:::formula
Only diseases with a pathogen are infectious. Injuries and hereditary diseases are not infectious. An antibiotic kills only bacteria.
:::

**Rešitev:**

1. Jan: the pathogen is a bacterium. The disease is infectious. An antibiotic helps, because it works on bacteria.
2. Maja: flu is caused by a virus. It is infectious and spreads through droplets. An antibiotic does not help, because a virus is not a cell.
3. Tim: a louse is a parasite that feeds on blood. It spreads when heads touch and through caps and combs. An anti-lice shampoo helps, not an antibiotic.
4. Eva: a sprain is an injury caused by force. It is not infectious. Rest, cooling and a bandage help.
5. Nik: haemophilia is a hereditary disease, a fault in a gene. It is not infectious and cannot be caught.
6. Answer: Jan, Maja and Tim can infect their teammates. An antibiotic helps only Jan.

### Example 3 (harder): how fast do they divide?

In a laboratory, bacteria from a wound were grown on a culture medium. At the start there were $40$ of them, and after $3$ hours there were $2560$. How many minutes did it take them to double?

**Podatki:** $N_0 = 40$, $N = 2560$, $t = 3\,\mathrm{h} = 180\,\mathrm{min}$
**Iščemo:** the doubling time $t_d$

:::formula
From $N = N_0 \cdot 2^n$ we first find $n$, then $t_d = \dfrac{t}{n}$.
:::

**Rešitev:**

1. How many times the number increased: $\dfrac{2560}{40} = 64$.
2. Which power of $2$ is $64$: $2^6 = 64$, so there were $n = 6$ doublings.
3. Six doublings in $180$ minutes: $t_d = \dfrac{180\,\mathrm{min}}{6} = 30\,\mathrm{min}$.
4. Answer: the bacteria doubled every $30$ minutes.

### Example 4: your turn – vaccination at a tournament

$240$ children are playing at a football tournament. $95\,\%$ of them are vaccinated against measles. How many children are not protected?

**Podatki:** there are $240$ children in total, $95\,\%$ are vaccinated
**Iščemo:** the number of unvaccinated children

:::formula
part of the whole $= \dfrac{\text{percentage}}{100} \cdot \text{whole}$
:::

**Rešitev:**

1. The unvaccinated make up $100\,\% - 95\,\% = 5\,\%$.
2. Calculate $5\,\%$ of $240$ and check:

:::premisli
How many children are not protected?
---
$0.05 \cdot 240 = 12$ children. Because almost everyone around them is vaccinated, it is hard for the virus to reach them. In this way, those who are vaccinated also protect those who cannot be vaccinated.
:::

## Pogoste napake

- **“An antibiotic cures flu and colds.”** Flu and colds are caused by viruses. An antibiotic kills only bacteria; a virus is not a cell and the antibiotic does not affect it. For a viral disease, rest, fluids and vaccination in advance help.
- **“In two hours, with a doubling every 20 minutes, there are 6 times as many bacteria.”** Six doublings do not mean “times 6”, but “times 2” six times over: $2^6 = 64$. The number of bacteria grows faster and faster.
- **“All bacteria are harmful.”** Most bacteria do us no harm. Bacteria in the intestine help with digestion and crowd out harmful ones. Only a small share of bacteria cause diseases.
- **“You can catch haemophilia from a teammate.”** A hereditary disease is written in the genes you get from your parents. There is no pathogen that could pass to someone else, so it is not infectious.
- **“A vaccine cures a sick person.”** A vaccine prepares the body before the pathogen arrives. A vaccine no longer helps a patient with measles, because the infection is already there.

## Povzetek

- The pathogens of infectious diseases are bacteria, viruses, parasites and fungi. They spread through droplets, touch, shared objects, food, water and bites.
- A bacterium is a cell without a nucleus and it divides; a virus is not a cell and multiplies only in a host cell; a parasite lives on or in a host and feeds at its expense.
- Number of bacteria: $n = \dfrac{t}{t_d}$, $N = N_0 \cdot 2^n$.
- Defences: the skin and mucous membranes, inflammation with white blood cells that engulf pathogens, then antibodies and memory cells (immunity). A vaccine creates immunity without the disease.
- An antibiotic works only on bacteria.
- Injuries and hereditary diseases (e.g. haemophilia) are not infectious.
- For your health: hand washing, your own water bottle, vaccination, sleep, exercise, protective equipment.

## Drugače: Z analogijo

Imagine your body as a stadium at a big match.

- **The fence and the entrances** are the skin and the mucous membranes. Most uninvited guests do not get past them.
- **A graze** is a hole in the fence. Intruders, the bacteria, squeeze through it.
- **The stewards** who rush to the hole are the white blood cells. They catch the intruders and remove them. The crowd of stewards at the hole is the inflammation.
- **Photographs of banned fans** are the antibodies and memory cells. Anyone who has been caught once is recognised at the entrance at the next match.
- **A drill with a player acting as an intruder** is vaccination. The stewards learn the face, and nobody is in danger.

The comparison has a limit: a virus does not watch the match, but breaks into the “changing room”, your cell, and makes new viruses there.

## Drugače: Bolj natančno

The sizes of pathogens differ greatly. A flu virus measures about $0.1\,\mu\mathrm{m}$, a bacterium a few micrometres, a white blood cell about $12\,\mu\mathrm{m}$ and a louse about $3\,\mathrm{mm}$. You can see a bacterium with a school light microscope, but not a virus; for that we need an electron microscope.

There are two main kinds of white blood cells. **Phagocytes** (“eating cells”) engulf every foreign body they meet. **Lymphocytes** make antibodies and become memory cells; each lymphocyte recognises only one single pathogen.

Antibiotics kill the sensitive bacteria. If you take them unnecessarily or for too short a time, the most resistant ones survive. These multiply and the antibiotic no longer works on them. That is why you take an antibiotic only when a doctor prescribes it, and for the whole prescribed time.

A fever is a response of the defences: at a higher temperature many pathogens divide more slowly. But if the fever is high or lasts for several days, see a doctor.

## Preveri se

? A basketball player's scalp itches. In his hair the doctor finds tiny insects that live on his head and suck his blood. What are these insects?
- bacteria
~ Bacteria are single-celled and invisible to the naked eye; these are insects with legs.
- viruses
~ Viruses are not cells and we can see them only with an electron microscope.
+ parasites
- a sign of a hereditary disease
~ A hereditary disease has no pathogen; lice, however, pass from one head to another.
> Lice are parasites: they live on a host and feed at its expense, on its blood.

? Lara grazes her knee and bacteria get into the wound. Put the events in the order in which they happen.
1. Bacteria get in through the damaged skin.
2. The bacteria in the wound start to divide.
3. Around the wound the skin turns red and swells.
4. White blood cells engulf the bacteria.
5. The wound heals, and new skin closes the way again.
> First the barrier is broken, then the bacteria divide. The body responds with inflammation, which brings white blood cells; these destroy the bacteria, and finally the skin is renewed.

? What happens if a player who has been vaccinated against measles is infected with the measles virus at a match?
- He falls just as seriously ill as an unvaccinated player.
~ The vaccine left memory cells behind; the body recognises the virus and stops it before it multiplies.
+ His body quickly makes antibodies, so he does not fall ill or is only very mildly ill.
- Nothing happens, because the vaccine destroys the virus on the skin.
~ A vaccine does not work on the skin; it protects because the body has already prepared antibodies and memory.
- He falls ill because he gets bacteria together with the virus, and then an antibiotic helps him.
~ Measles is caused by a virus. An antibiotic does not work on viruses.
> The vaccine taught the body to recognise the measles virus. When infection occurs, memory cells quickly trigger the production of antibodies.

? After a match there are $15$ bacteria in a graze, and they double every $30$ minutes. How many bacteria would there be after $3$ hours if nothing stopped them?
= 960 | 0
~ 90 | You multiplied the number by $6$. Six doublings mean $2^6 = 64$, so $15 \cdot 64$.
~ 120 | You counted only $3$ doublings, one per hour. In $3$ hours there are six half-hour intervals.
> $n = \dfrac{180\,\mathrm{min}}{30\,\mathrm{min}} = 6$, $N = 15 \cdot 2^6 = 15 \cdot 64 = 960$.

? The bars show the number of bacteria in a culture medium at the start, after $1$ hour and after $2$ hours. How many minutes does it take the bacteria to double?
:::risba stolpci
opis: Number of bacteria in the culture medium. At 0 h there are 50 bacteria, at 1 h 400, at 2 h 3200.
os: number of bacteria
stolpec: 0 h | 50
stolpec: 1 h | 400
stolpec: 2 h | 3200
:::
= 20 min | 0
~ 60 | You think there is one doubling per hour. In one hour the number becomes $8$ times as large, which is three doublings.
~ 7.5 | You divided $60$ by $8$. You must divide by the number of doublings, not by the growth factor.
> In one hour: $\dfrac{400}{50} = 8 = 2^3$, so $3$ doublings. $t_d = \dfrac{60\,\mathrm{min}}{3} = 20\,\mathrm{min}$.

<<RACUN
vrednost: 720/20 | 36
vrednost: 2^36 | 68719476736
vrednost: 2^7 | 128
vrednost: 7*20 | 140
vrednost: 180/20 | 9
vrednost: 1*2^9 | 512
vrednost: 2560/40 | 64
resi: 2^n=64 | n | 6
vrednost: 180/6 | 30
vrednost: 0.05*240 | 12
vrednost: 180/30 | 6
vrednost: 15*2^6 | 960
vrednost: 400/50 | 8
vrednost: 60/3 | 20
>>

:::simboli
N | number of bacteria after time $t$ | N = N_0 \cdot 2^n | –
N_0 | initial number of bacteria | | –
n | number of doublings | n = \frac{t}{t_d} | –
t | growth time | | min
t_d | doubling time | t_d = \frac{t}{n} | min | time between two divisions
:::
