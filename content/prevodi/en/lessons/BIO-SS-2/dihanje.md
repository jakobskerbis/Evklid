---
izvirnik: 6c8fec38e484
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Lara swims the $200\,\mathrm{m}$ freestyle for her club. On the last length she always runs out of breath, so she starts taking very shallow breaths on every stroke. Her coach tells her: “Breathe less often, but more deeply.” A friend from the team disagrees: “If you breathe in more often, you get more air. Air is air.”

Before the national championships, Lara has to choose whom to believe. The answer is not a matter of taste but of calculation and of the structure of the lungs. Once you understand it, you will also know why you get out of breath sooner at altitude training, why smokers find running hard and how fish breathe.

## Razlaga

**Lara's case first.** With each breath you take in a certain volume of air. This is the **tidal volume** $V_\mathrm{d}$; at rest it is about $0.5\,\mathrm{L}$. The number of breaths per minute is the **breathing rate** $f$. Their product is the **minute ventilation**, the volume of air you breathe in in one minute:

$$V_\mathrm{min} = f \cdot V_\mathrm{d}$$

Lara first tries both ways while swimming easily:

- shallow and often: $f = 30$ per minute, $V_\mathrm{d} = 0.5\,\mathrm{L}$, so $V_\mathrm{min} = 30 \cdot 0.5 = 15\,\mathrm{L/min}$;
- deep and less often: $f = 15$ per minute, $V_\mathrm{d} = 1\,\mathrm{L}$, so $V_\mathrm{min} = 15 \cdot 1 = 15\,\mathrm{L/min}$.

Her friend would say: it's a draw. But the last part of every breath stays in the nose, pharynx, trachea and bronchi. No gas exchange takes place there. This volume is the **dead space** $V_\mathrm{dead}$, about $0.15\,\mathrm{L}$. Only the difference $V_\mathrm{d} - V_\mathrm{dead}$ reaches the alveoli (the tiny air sacs of the lungs) with each breath. This is the **alveolar ventilation**:

$$V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{dead})$$

- shallow: $V_\mathrm{A} = 30 \cdot 0.35 = 10.5\,\mathrm{L/min}$;
- deep: $V_\mathrm{A} = 15 \cdot 0.85 = 12.75\,\mathrm{L/min}$.

:::risba stolpci
opis: Two bars show the alveolar ventilation in litres per minute. Shallow, frequent breathing: 10.5. Deep, less frequent breathing: 12.75. The minute ventilation is 15 litres per minute in both cases.
podnapis: The same minute ventilation, different amounts of fresh air in the alveoli
os: L/min in the alveoli
korak: 5
stolpec: shallow and often | 10,5
stolpec: deep and less often | 12,75
:::

The coach is right. In deep breathing a smaller share of each breath goes into the dead space, so more fresh air reaches the alveoli.

:::premisli
What would happen if Lara panicked and breathed $60$ times per minute, taking only $0.2\,\mathrm{L}$ each time? Make a prediction before you calculate.
---
The minute ventilation would be $12\,\mathrm{L/min}$, which is not very little. But only $60 \cdot 0.05 = 3\,\mathrm{L/min}$ would reach the alveoli. Almost all the air would just swing back and forth in the dead space.
:::

**How air gets into the lungs.** The exchange of air in the lungs is called **ventilation**. The lungs have no muscles to stretch them, and they do not inflate by themselves. When you breathe in, the **diaphragm**, a muscle below the lungs, contracts and flattens. The external intercostal muscles raise the ribs. The volume of the chest cavity increases, the lungs stretch with it, the pressure in them falls below the outside air pressure, and air rushes in. In quiet breathing out, the muscles simply relax; the elastic lungs shrink, the pressure rises above the outside pressure and air leaves. During exertion, for example in Lara's sprint, breathing out is speeded up by the internal intercostal and abdominal muscles.

**The path of the air.** The nasal cavity warms, moistens and cleans the air. Next come the pharynx, the larynx with the epiglottis, which closes the trachea when you swallow, and then the **trachea**, held open by rings of cartilage. The trachea splits into two **bronchi**, and these branch into ever finer **bronchioles**. Mucus and cilia on the walls trap dust and bacteria and move them upwards. At the ends of the finest bronchioles are the **alveoli** (air sacs).

In the simulation below, “3D: Lungs”, switch on “Cross-section” and follow the trachea to the bronchi (“Bronchi” in the model) and their branches. In the simulation “3D: Alveoli” find the vessel that brings blood to the alveoli and the vessel that carries it away.

**Gas exchange by diffusion.** A gas in a mixture has its own **partial pressure**: the part of the total pressure that belongs to this gas. Air contains $21\,\%$ oxygen, so its partial pressure is $21\,\%$ of the air pressure. A gas diffuses to where its partial pressure is lower. The cells do not use energy to pump it.

| Gas | In the alveolus | In the blood arriving at the lungs | Direction of diffusion |
|---|---|---|---|
| oxygen | $13.3\,\mathrm{kPa}$ | $5.3\,\mathrm{kPa}$ | from the alveolus into the blood |
| carbon dioxide | $5.3\,\mathrm{kPa}$ | $6.1\,\mathrm{kPa}$ | from the blood into the alveolus |

The partial pressure of oxygen in an alveolus is lower than in the outside air (about $21\,\mathrm{kPa}$ there), because the fresh air mixes with the air left over from the previous breath and the blood continually carries oxygen away.

Carbon dioxide is produced in the cells in cellular respiration, travels to the lungs in the blood, and we breathe it out. In the blood, oxygen binds to haemoglobin in the red blood cells and travels to the cells.

**Why the lungs are made of alveoli.** Diffusion is faster if the area $A$ is large, the difference in partial pressures $\Delta p$ is large and the barrier of thickness $d$ is thin:

$$J \propto \frac{A \cdot \Delta p}{d}$$

Here $J$ is the rate of diffusion (how much gas crosses per second). The lungs have about $300$ million alveoli with a total area of about $70\,\mathrm{m^2}$, almost half a volleyball court. The walls of an alveolus and a capillary each consist of just one layer of flat cells, about $0.5\,\mathrm{\mu m}$ together. The surface is moist so that the gases dissolve. The difference in partial pressures is maintained by ventilation, which brings fresh air, and by the blood, which continually carries oxygen away.

**Gills and tracheae.** Fish breathe with **gills**: thin gill lamellae threaded with capillaries. The same volume of water contains about $30$ times less oxygen than air, so gills make use of **countercurrent flow**: the blood in the lamellae flows in the opposite direction to the water. This way the water has slightly more oxygen than the blood along the whole length of a lamella, and diffusion does not stop.

Insects have **tracheae**, a system of branching tubes that open at the surface through **spiracles**. Oxygen reaches the cells directly through them, without blood. Amphibians breathe with their lungs and through their skin, an earthworm only through its skin, so they must keep their skin moist. In the simulation below, “Respiratory organs of animals”, sort the animals by their respiratory organs. Notice that all respiratory organs are thin, moist and have a large surface area.

:::premisli
A fish on land suffocates, although there is much more oxygen in air than in water. Why?
---
Without the water that supports them, the thin gill lamellae stick together and dry out. The area for diffusion shrinks to a small fraction, and a dry surface does not dissolve gases.
:::

**Diseases of the respiratory system.** In **asthma** the bronchioles narrow because of inflammation and muscle spasm, so less air reaches the alveoli. In **pneumonia** fluid floods the alveoli; the barrier becomes thicker. In **emphysema**, most often caused by smoking, the walls of the alveoli tear and merge into larger sacs, so the surface area decreases. Smoking paralyses the cilia and causes chronic bronchitis and lung cancer. Respiratory infections such as colds, flu or tuberculosis are caused by viruses and bacteria.

## Rešeni primeri

### Example 1: a basketball player at rest and in a match

At rest a basketball player breathes in $12$ times per minute, taking $0.5\,\mathrm{L}$ each time. In the last quarter of a match he breathes in $40$ times per minute, taking $2.5\,\mathrm{L}$ each time. What is the minute ventilation in each case, and by what factor does it increase?

**Podatki:** at rest $f_1 = 12\,\mathrm{min^{-1}}$, $V_\mathrm{d1} = 0.5\,\mathrm{L}$; in the match $f_2 = 40\,\mathrm{min^{-1}}$, $V_\mathrm{d2} = 2.5\,\mathrm{L}$
**Iščemo:** $V_\mathrm{min}$ in both cases and their ratio

:::formula
$V_\mathrm{min} = f \cdot V_\mathrm{d}$
:::

**Rešitev:**

1. At rest: $V_\mathrm{min,1} = 12 \cdot 0.5 = 6\,\mathrm{L/min}$.
2. In the match: $V_\mathrm{min,2} = 40 \cdot 2.5 = 100\,\mathrm{L/min}$.
3. The ratio: $\dfrac{100}{6} \approx 16.7$.
4. Answer: the minute ventilation rises from $6$ to $100\,\mathrm{L/min}$, about $17$ times. Both the breathing rate and the depth of each breath increase.

### Example 2: a former captain with emphysema

The former captain of a football team was a smoker. Because of emphysema, the surface area of his alveoli has decreased from $70\,\mathrm{m^2}$ to $28\,\mathrm{m^2}$. To what fraction of the original does the rate of oxygen diffusion fall if the difference in partial pressures and the thickness of the barrier stay the same?

**Podatki:** $A_1 = 70\,\mathrm{m^2}$, $A_2 = 28\,\mathrm{m^2}$; $\Delta p$ and $d$ do not change
**Iščemo:** the ratio $\dfrac{J_2}{J_1}$

:::formula
For equal $\Delta p$ and $d$ the rate of diffusion is proportional to the area: $\dfrac{J_2}{J_1} = \dfrac{A_2}{A_1}$
:::

**Rešitev:**

1. $\Delta p$ and $d$ are the same, so they cancel in the ratio.
2. $\dfrac{J_2}{J_1} = \dfrac{28}{70} = 0.4$.
3. Answer: only $40\,\%$ as much oxygen crosses per second as before. That is why he is out of breath after just a few running steps, although he breathes in the same air.

### Example 3: altitude training

Lara goes to altitude training at about $2000\,\mathrm{m}$, where the air pressure is $80\,\mathrm{kPa}$; at home by the sea it is $101.3\,\mathrm{kPa}$. Air contains $21\,\%$ oxygen everywhere. What is the partial pressure of oxygen at home and at altitude? At rest at home she breathes in $6\,\mathrm{L}$ of air per minute. How much air per minute must she breathe in at altitude to get the same amount of oxygen?

**Podatki:** $p_1 = 101.3\,\mathrm{kPa}$, $p_2 = 80\,\mathrm{kPa}$, proportion of oxygen $21\,\%$, $V_1 = 6\,\mathrm{L/min}$
**Iščemo:** the two partial pressures of oxygen and the minute ventilation $V_2$ at altitude

:::formula
$p_{\mathrm{O_2}} = 0.21 \cdot p$; the amount of oxygen in a litre of air is proportional to the pressure, so $V_2 = V_1 \cdot \dfrac{p_1}{p_2}$
:::

**Rešitev:**

1. At home: $p_{\mathrm{O_2}} = 0.21 \cdot 101.3 \approx 21.3\,\mathrm{kPa}$.
2. At altitude: $p_{\mathrm{O_2}} = 0.21 \cdot 80 = 16.8\,\mathrm{kPa}$. The proportion of oxygen is the same, but the air pressure is about $21\,\%$ lower, so every litre of air also contains that much less oxygen. (It is a coincidence that both percentages are $21$.)
3. For the same amount of oxygen she must breathe in more air: $V_2 = 6 \cdot \dfrac{101.3}{80} \approx 7.6\,\mathrm{L/min}$.
4. Answer: the partial pressure of oxygen falls from $21.3$ to $16.8\,\mathrm{kPa}$, so at altitude Lara must breathe in about $7.6\,\mathrm{L}$ of air per minute. That is why she gets out of breath sooner there.

### Example 4: your turn

A diver with a snorkel breathes $20$ times per minute, taking $0.6\,\mathrm{L}$ each time. His dead space is $0.15\,\mathrm{L}$, and the snorkel adds another $0.15\,\mathrm{L}$. How much fresh air reaches the alveoli without the snorkel, and how much with it?

**Podatki:** $f = 20\,\mathrm{min^{-1}}$, $V_\mathrm{d} = 0.6\,\mathrm{L}$, dead space $0.15\,\mathrm{L}$, snorkel $0.15\,\mathrm{L}$
**Iščemo:** $V_\mathrm{A}$ without the snorkel and with it

:::formula
$V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{dead})$
:::

**Rešitev:**

1. Without the snorkel: $V_\mathrm{A} = 20 \cdot 0.45 = 9\,\mathrm{L/min}$.
2. The snorkel is an extension of the airways, so it is added to the dead space: $V_\mathrm{dead} = 0.15 + 0.15 = 0.3\,\mathrm{L}$.
3. Work out $V_\mathrm{A}$ with the snorkel and think about how the diver should breathe.

:::premisli
What is $V_\mathrm{A}$ with the snorkel, and what must the diver change?
---
$V_\mathrm{A} = 20 \cdot 0.3 = 6\,\mathrm{L/min}$, a third less than without the snorkel. He must breathe more deeply, because the dead space then matters less.
:::

## Pogoste napake

- **“Breathing more often is always better.”** With every breath about $0.15\,\mathrm{L}$ goes into the dead space. In shallow breathing this is a large part of the breath. Correct: what counts is $V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{dead})$, not just $f$.
- **Subtracting the dead space only once.** Anyone who calculates $V_\mathrm{min}$ and subtracts $0.15\,\mathrm{L}$ from it forgets that the dead space fills with every breath. You subtract it from $V_\mathrm{d}$ and only then multiply by $f$.
- **“The lungs suck in air by themselves.”** The lungs have no muscles to stretch them. The diaphragm and the intercostal muscles increase the volume of the chest cavity, the pressure falls, and air rushes in because of the pressure difference.
- **“The blood actively pumps oxygen out of the alveoli.”** Oxygen crosses by diffusion, because its partial pressure is higher in the alveolus than in the blood. The cells use no energy for this.
- **“In the lungs oxygen turns into carbon dioxide.”** Carbon dioxide is produced in the cells in cellular respiration. The air we breathe out still contains about $16\,\%$ oxygen.

## Povzetek

- Ventilation: when we breathe in, the diaphragm and the external intercostal muscles contract, the volume of the chest cavity increases, the pressure falls, and air rushes in. Quiet breathing out is passive.
- $V_\mathrm{min} = f \cdot V_\mathrm{d}$; $V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{dead})$ reaches the alveoli, and the dead space is about $0.15\,\mathrm{L}$. Deeper breathing is more efficient than shallow breathing.
- The path of the air: nose, pharynx, larynx, trachea, bronchi, bronchioles, alveoli.
- Gases are exchanged by diffusion from a higher to a lower partial pressure. The rate: $J \propto \dfrac{A \cdot \Delta p}{d}$. The alveoli provide about $70\,\mathrm{m^2}$ of surface area and a thin, moist barrier.
- Gills use the countercurrent flow of water and blood; the tracheae of insects lead air straight to the cells.
- Diseases: asthma narrows the bronchioles, pneumonia thickens the barrier, emphysema reduces the surface area; smoking harms the cilia and causes cancer.

## Drugače: Z analogijo

- **Ventilation as a syringe.** Close the end of a syringe with your finger and pull the plunger: the volume increases, and the pressure in the syringe falls. When you take your finger away, air rushes in. The plunger is the diaphragm, the syringe the chest cavity. The lungs do not pull the plunger; the air is pushed in by the outside pressure.
- **Dead space as a long straw.** If you drink through a very long straw and sip only a little, the juice never reaches your mouth. A shallow breath is the same: fresh air fills only the tubes.
- **Countercurrent flow as two conveyor belts.** On one, baskets full of balls (water with oxygen) travel in one direction; on the other, empty baskets (blood) travel in the opposite direction. On its way each empty basket meets fuller and fuller baskets, so at every point it can take another ball. If the belts ran in the same direction, the baskets would soon be level at half full, and the passing would stop.

## Drugače: Bolj natančno

The relationship $J \propto \dfrac{A \cdot \Delta p}{d}$ is called Fick's law of diffusion. It shows that the body can increase the exchange in three ways: more surface area (branched lungs, gill lamellae), a larger difference in partial pressures (ventilation and blood flow) and a thinner barrier.

Breathing is controlled by the respiratory centre in the medulla oblongata. It responds not so much to a lack of oxygen as, above all, to too much carbon dioxide in the blood. That is why hyperventilating before a breath-hold dive is dangerous: the diver breathes out a lot of carbon dioxide and so does not feel the need to breathe for a long time under water. Meanwhile the oxygen falls so low that he can lose consciousness before the respiratory centre warns him.

Besides lungs, birds have **air sacs**. Air flows through their lungs in one direction, even while they breathe out, so there is always fresh air next to the capillaries and it does not mix with the old air. This lets birds fly even at altitudes where a human can barely breathe. With countercurrent flow fish extract up to about $80\,\%$ of the oxygen from water, while a human extracts only about a quarter from the air breathed in.

## Preveri se

? Which animal is the odd one out, because it does not carry oxygen to its cells in the blood?
- trout
~ A trout takes in oxygen in its gills, and the blood then carries it to the cells.
- frog
~ A frog breathes with its lungs and through its skin, but in both cases the blood carries the oxygen away.
+ grasshopper
- earthworm
~ An earthworm breathes through its skin, and the blood then carries the oxygen around the body.
> A grasshopper has tracheae, tubes that lead air straight to the cells. In insects the blood carries hardly any oxygen.

? At rest a swimmer breathes in $16$ times per minute, taking $0.5\,\mathrm{L}$ each time. What is his minute ventilation?
- $16.5\,\mathrm{L/min}$
~ You added the breathing rate and the tidal volume. The minute ventilation is their product.
+ $8\,\mathrm{L/min}$
- $32\,\mathrm{L/min}$
~ You divided $16$ by $0.5$. The volume of each breath is multiplied by the number of breaths.
> $V_\mathrm{min} = f \cdot V_\mathrm{d} = 16 \cdot 0.5 = 8\,\mathrm{L/min}$.

? The diaphragm contracts and flattens. What follows directly?
- The pressure in the lungs rises and pushes air in.
~ Air flows from higher to lower pressure. If the pressure in the lungs rose, air would go out.
+ The volume of the chest cavity increases, the pressure in the lungs falls below the outside pressure and air rushes in.
- The lungs actively stretch and suck in air.
~ The lungs have no muscles to stretch them. They stretch because the volume of the chest cavity increases.
> When the diaphragm contracts it increases the volume, so the pressure in the lungs falls below the air pressure and air rushes in.

? Jan and Maja are calculating the alveolar ventilation for $f = 16\,\mathrm{min^{-1}}$, $V_\mathrm{d} = 0.5\,\mathrm{L}$, $V_\mathrm{dead} = 0.15\,\mathrm{L}$. Jan gets $8 - 0.15 = 7.85\,\mathrm{L/min}$, Maja $16 \cdot 0.35 = 5.6\,\mathrm{L/min}$. Who is right, and why?
- Jan, because there is only one dead space and we subtract it once.
~ There is indeed only one dead space, but it fills with air in each of the $16$ breaths.
- Neither, since all $8\,\mathrm{L/min}$ reach the alveoli.
~ $8\,\mathrm{L/min}$ is the minute ventilation. Part of every breath stays in the airways, where there is no gas exchange.
+ Maja, because the dead space fills with every breath.
> The dead space fills with every breath, so we subtract it from every breath: $V_\mathrm{A} = 16 \cdot (0.5 - 0.15) = 5.6\,\mathrm{L/min}$.

? A handball player with asthma is struggling to breathe during a match. What is happening in his lungs?
- The walls of the alveoli are tearing, so the surface area is smaller.
~ That happens in emphysema and is permanent. An asthma attack passes.
+ The bronchioles narrow, so less fresh air reaches the alveoli.
- The blood in the lungs can no longer bind oxygen.
~ In asthma the blood is normal. The problem is in the airways leading to the alveoli.
> In asthma the walls of the bronchioles become inflamed and the muscles in them contract. The medicine from an inhaler relaxes these muscles and widens the airways.

<<RACUN
vrednost: 30*0.5 | 15
vrednost: (0.5 - 0.15)*30 | 10.5
vrednost: (1 - 0.15)*15 | 12.75
vrednost: (0.2 - 0.15)*60 | 3
vrednost: 12*0.5 | 6
vrednost: 40*2.5 | 100
vrednost: 100/6 | 16.6667
vrednost: 28/70 | 0.4
vrednost: 0.21*101.3 | 21.273
vrednost: 0.21*80 | 16.8
vrednost: 6*101.3/80 | 7.5975
vrednost: 20*(0.6 - 0.15) | 9
vrednost: 20*(0.6 - 0.3) | 6
vrednost: 16*0.5 | 8
vrednost: 16*(0.5 - 0.15) | 5.6
>>

:::simboli
V_\mathrm{d} | tidal volume (the volume of one breath) | | L
f | breathing rate | | min^{-1} | number of breaths per minute
V_\mathrm{min} | minute ventilation | V_\mathrm{min} = f \cdot V_\mathrm{d} | L/min
V_\mathrm{dead} | dead space | | L | about $0.15\,\mathrm{L}$
V_\mathrm{A} | alveolar ventilation | V_\mathrm{A} = f \cdot (V_\mathrm{d} - V_\mathrm{dead}) | L/min
J | rate of diffusion | J \propto \dfrac{A \cdot \Delta p}{d} | – | in this lesson only as a ratio
A | area for gas exchange | | m^2
\Delta p | difference in partial pressures | | kPa
d | thickness of the barrier | | \mu m
J_1, J_2 | rate of diffusion before the disease and after it | | – | we compare only the ratio
A_1, A_2 | surface area of the alveoli before the disease and after it | | m^2
p_{\mathrm{O_2}} | partial pressure of oxygen | p_{\mathrm{O_2}} = 0.21 \cdot p | kPa
p | air pressure | | kPa
p_1, p_2 | air pressure at home and at altitude | | kPa
V_1, V_2 | minute ventilation at home and at altitude | V_2 = V_1 \cdot \dfrac{p_1}{p_2} | L/min
:::
