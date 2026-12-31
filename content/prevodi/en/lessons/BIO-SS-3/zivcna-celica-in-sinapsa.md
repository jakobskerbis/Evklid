---
izvirnik: bc80b1e6e51a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

While hammering a nail you hit your thumb with the hammer. First, in an instant, you feel the blow. Only about a second later comes the dull, burning pain. Why twice?

It is about $1\,\mathrm{m}$ from the thumb to the spinal cord. Thick nerve fibres for touch conduct at a speed of about $50\,\mathrm{m/s}$, thin fibres for dull pain at only about $1\,\mathrm{m/s}$. The first signal arrives after $0.02\,\mathrm{s}$, the second after about $1\,\mathrm{s}$. The difference is not in the stimulus but in the structure of the fibres.

In the previous lesson, messages travelled as hormones through the blood, in seconds to minutes. The nervous system is faster and more precise: the signal travels along a “wire” to one particular cell. When you understand how, you also understand how coffee, alcohol, nicotine and some medicines work.

## Razlaga

**1. Structure of a neurone.** A nerve cell or **neurone** has three parts:

- the **cell body** with the nucleus, where most proteins are made;
- **dendrites**, short branched extensions that receive signals from other cells;
- the **axon**, one long extension that carries the signal away from the cell body. At the end it branches into **axon terminals**.

The path of the signal: dendrite → cell body → axon → terminal → next cell. An axon in the leg can be almost a metre long. An axon together with the sheath around it is called a **nerve fibre**.

*Preveri:* which part of the neurone passes the signal on? *(The axon terminal.)*

**2. Resting potential.** The membrane of a neurone separates two solutions with different concentrations of ions. Outside there are more sodium ions ($\mathrm{Na^+}$), inside more potassium ions ($\mathrm{K^+}$). This difference is maintained by the **sodium–potassium pump**: with energy from ATP it pumps $3$ $\mathrm{Na^+}$ out and $2$ $\mathrm{K^+}$ in. The membrane also contains **channels**, protein pores for particular ions. Through open channels $\mathrm{K^+}$ leaks out and carries away positive charge, so the inside remains negative.

The voltage between the inside and the outside of a resting cell is the **resting potential**, about $-70\,\mathrm{mV}$. The cell is like the compressed spring in a carpenter's staple gun: it is at rest, but ready to fire.

*Preveri:* does a resting neurone use energy? *(Yes. The pump uses ATP all the time.)*

**3. Action potential.** When a stimulus raises the potential to the **threshold** (about $-55\,\mathrm{mV}$), a rapid sequence takes place that lasts about $1$ to $2\,\mathrm{ms}$:

:::risba graf
opis: Diagram of an action potential: membrane voltage in millivolts against time. From rest at −70 mV the potential rises to the threshold of −55 mV, then steeply to the peak at +30 mV, falls below the resting potential to about −80 mV and returns to −70 mV. From the threshold to the return takes about 2 ms.
x: 0 .. 3 | 1 | t [ms]
y: -90 .. 40 | 10 | U [mV]
višina: 240
oznake: ne
mreža: ne
oznakax: 1 | 1
oznakax: 2 | 2
oznakax: 3 | 3
oznakay: 30 | +30
oznakay: 0 | 0
oznakay: -55 | −55
oznakay: -70 | −70
oznakay: -80 | −80
črta: 0; -55 -> 3; -55 | siva črtkano
napis: 3; -55 | threshold | nad levo | siva
črta: 0; -70 -> 0,5; -55 -> 1; 30 -> 1,6; -80 -> 2,4; -70 -> 3; -70 | modra debelo
točka: 1; 30 | peak | desno
točka: 0,5; -55 | | | siva
točka: 1,6; -80 | | | oranžna
točka: 2,4; -70 | rest | nad desno
podnapis: Time t in milliseconds, voltage U in millivolts.
:::

1. **Depolarisation:** the $\mathrm{Na^+}$ channels open. Sodium rushes into the cell and the inside becomes positive, up to about $+30\,\mathrm{mV}$.
2. **Repolarisation:** the $\mathrm{Na^+}$ channels close and the $\mathrm{K^+}$ channels open. Potassium leaves and the potential falls.
3. For a moment the potential falls below the resting potential (about $-80\,\mathrm{mV}$), then returns to $-70\,\mathrm{mV}$.

The action potential works on the **all-or-nothing** principle. If the stimulus does not reach the threshold, there is none. If it does, the action potential is always the same size.

:::premisli
You strike a nail once gently and once hard, each time at the same point. Predict: is the action potential in the touch fibre higher with the hard blow? How then does the brain know that the blow was harder?
---
It is not higher, because “all or nothing” applies. With a stronger stimulus the neurone fires more action potentials per second (a higher frequency), and neighbouring neurones are excited as well. The strength is encoded in how often the signals come, not in their size.
:::

**4. Propagation and myelin.** An action potential in one place depolarises the neighbouring part of the membrane, which depolarises the next, and so on. The ions do not travel along the axon from beginning to end; what travels is a *wave of opening channels*. The wave does not go back, because the channels behind it are unresponsive for a moment.

Many axons are wrapped in a **myelin sheath**. Outside the brain and spinal cord it is formed by **Schwann cells**, which wrap around the axon many times, like insulating tape around a wire. Between them are short bare gaps, the **nodes of Ranvier**. The signal jumps from node to node (**saltatory conduction**), so a myelinated fibre is up to a hundred times faster:

| Fibre | Speed | Example |
|---|---|---|
| thin, without myelin | $0.5$ to $2\,\mathrm{m/s}$ | dull pain |
| thick, with myelin | $50$ to $120\,\mathrm{m/s}$ | touch, order to a muscle |

:::premisli
In multiple sclerosis the immune system attacks the myelin sheath. Predict what happens to the signals to the muscles, and why.
---
The signals become slower or are lost at the damaged places, because without insulation they can no longer jump from node to node. The patient therefore has problems with movement, balance and vision.
:::

*Preveri:* where on a myelinated axon does an action potential arise at all? *(Only at the nodes of Ranvier, where the membrane is bare.)*

**5. The chemical synapse.** Between the axon terminal and the next cell there is a narrow **synaptic cleft**, about $20\,\mathrm{nm}$ wide. The electrical signal does not jump across it. Transmission is chemical:

1. The action potential reaches the terminal. Channels for calcium ions ($\mathrm{Ca^{2+}}$) open, and the ions enter.
2. Vesicles with a **neurotransmitter** (e.g. acetylcholine, dopamine, serotonin) fuse with the membrane and release it into the cleft.
3. The neurotransmitter diffuses across the cleft and binds to **receptors** on the membrane of the next cell (the **postsynaptic membrane**).
4. Channels open; a new potential arises in the next cell. If it reaches the threshold, an action potential is triggered.
5. An enzyme breaks down the neurotransmitter (acetylcholinesterase breaks down acetylcholine), or the terminal takes it back up. The synapse is ready again.

This path takes about $0.5\,\mathrm{ms}$ and goes in one direction only: the vesicles are only in the terminal, the receptors only on the other side.

*Preveri:* what triggers the release of the neurotransmitter? *(The entry of $\mathrm{Ca^{2+}}$ into the terminal.)*

**6. Psychoactive substances.** Substances that change the functioning of the brain almost always act on synapses. They imitate a neurotransmitter, occupy a receptor or prevent the neurotransmitter from being removed:

- **caffeine** occupies the receptors for adenosine, which otherwise causes sleepiness, so we are more awake;
- **nicotine** binds to some of the receptors for acetylcholine and excites them;
- **alcohol**, among other things, enhances the inhibitory neurotransmitter GABA, so responses slow down;
- **cocaine** prevents the reuptake of dopamine, so there is too much of it in the cleft.

With repeated use the brain adapts, e.g. with fewer receptors. More of the substance is needed for the same effect (**tolerance**), and without it unpleasant withdrawal symptoms appear, which point to **dependence**.

The simulation “Action potential and synapse” below shuffles the events for you. Place each one in the right phase, and at every step work out which ions enter the cell and which leave it.

## Rešeni primeri

### Example 1 (easier): how quickly to the spinal cord

A carpenter touches a sharp nail with a finger. The touch signal travels $0.9\,\mathrm{m}$ to the spinal cord along a myelinated fibre at a speed of $60\,\mathrm{m/s}$. How long does it take?

**Podatki:** $s = 0.9\,\mathrm{m}$, $v = 60\,\mathrm{m/s}$
**Iščemo:** time $t$

:::formula
$t = \dfrac{s}{v}$
:::

**Rešitev:**

1. The signal travels at a constant speed, so we divide the distance by the speed: $t = \dfrac{0.9\,\mathrm{m}}{60\,\mathrm{m/s}} = 0.015\,\mathrm{s}$.
2. In milliseconds: $0.015\,\mathrm{s} = 15\,\mathrm{ms}$.
3. Answer: the signal reaches the spinal cord in $15\,\mathrm{ms}$, faster than a blink.

### Example 2: changes of potential

During an action potential the potential of a neurone rises from $-70\,\mathrm{mV}$ to $+30\,\mathrm{mV}$, then falls to $-80\,\mathrm{mV}$. By how much does it rise? By how much is the lowest value below the resting potential? Which ions cause the rise?

**Podatki:** $U_{\mathrm{rest}} = -70\,\mathrm{mV}$, $U_{\mathrm{top}} = +30\,\mathrm{mV}$, $U_{\mathrm{min}} = -80\,\mathrm{mV}$
**Iščemo:** the rise $\Delta U_1$, the difference $\Delta U_2$ and the ions

:::formula
$\Delta U = U_{\mathrm{final}} - U_{\mathrm{initial}}$
:::

**Rešitev:**

1. Rise: $30 - (-70) = 100$, so $\Delta U_1 = 100\,\mathrm{mV}$. When subtracting a negative number, we add.
2. The lowest point relative to rest: $-80 - (-70) = -10$, so $\Delta U_2 = -10\,\mathrm{mV}$.
3. The rise is caused by $\mathrm{Na^+}$ rushing into the cell, because there is more sodium outside.
4. Answer: the potential rises by $100\,\mathrm{mV}$ because $\mathrm{Na^+}$ enters; the lowest value is $10\,\mathrm{mV}$ below the resting potential.

### Example 3 (harder): which fibre is it?

With two electrodes a doctor measures that a signal in a leg nerve travels $1.2\,\mathrm{m}$ in $24\,\mathrm{ms}$. Is the fibre myelinated?

**Podatki:** $s = 1.2\,\mathrm{m}$, $t = 24\,\mathrm{ms}$; fibres without myelin: up to about $2\,\mathrm{m/s}$, with myelin: $50$ to $120\,\mathrm{m/s}$
**Iščemo:** speed $v$ and the type of fibre

:::formula
$v = \dfrac{s}{t}$
:::

**Rešitev:**

1. We convert the time, because the speed is in $\mathrm{m/s}$: $24\,\mathrm{ms} = 0.024\,\mathrm{s}$.
2. Speed: $v = \dfrac{1.2\,\mathrm{m}}{0.024\,\mathrm{s}} = 50\,\mathrm{m/s}$.
3. We compare with the table: $50\,\mathrm{m/s}$ is far above $2\,\mathrm{m/s}$.
4. Answer: the signal travels at $50\,\mathrm{m/s}$, so the fibre is myelinated.

### Example 4: now you

A craftswoman touches a hot soldering iron with a finger and pulls her hand away by reflex. The signal goes $0.7\,\mathrm{m}$ to the spinal cord and $0.7\,\mathrm{m}$ back to the muscles, both times at a speed of $70\,\mathrm{m/s}$. On the way it crosses $2$ synapses, each of which delays the signal by $0.5\,\mathrm{ms}$. How much time passes from the touch to the order to the muscle?

**Podatki:** $s = 0.7\,\mathrm{m} + 0.7\,\mathrm{m}$, $v = 70\,\mathrm{m/s}$, $2$ synapses of $0.5\,\mathrm{ms}$ each
**Iščemo:** total time $t$

:::formula
$t = \dfrac{s}{v} + 2 \cdot t_{\mathrm{synapse}}$
:::

**Rešitev:**

1. Total distance: $0.7 + 0.7 = 1.4$, so $1.4\,\mathrm{m}$.
2. Conduction: $\dfrac{1.4\,\mathrm{m}}{70\,\mathrm{m/s}} = 0.02\,\mathrm{s} = 20\,\mathrm{ms}$.
3. Add the synapses yourself, then check:

:::premisli
How long do the synapses delay the signal, and what is the total time?
---
Synapses: $2 \cdot 0.5\,\mathrm{ms} = 1\,\mathrm{ms}$. Total: $20\,\mathrm{ms} + 1\,\mathrm{ms} = 21\,\mathrm{ms}$. The reflex is so fast because it goes only through the spinal cord, not through the brain.
:::

## Pogoste napake

These confusions appear in almost every class:

- **“A stronger stimulus gives a larger action potential.”** All or nothing applies: the peak is always about $+30\,\mathrm{mV}$. The neurone encodes the strength of the stimulus in the frequency of action potentials.
- **“Ions flow along the axon like electrons along a wire.”** Ions move only across the membrane, on the spot. What travels along the axon is a wave of opening channels, which depolarises each next part of the membrane.
- **“A resting neurone does nothing.”** The sodium–potassium pump uses ATP all the time. That is why the brain uses about a fifth of the body's energy, even during sleep.
- **“At a synapse the signal jumps across like a spark.”** At a chemical synapse the neurotransmitter diffuses across the cleft. That is why there is a delay here and why the signal goes in one direction only.
- **“Drugs bring something completely new to the brain.”** Most psychoactive substances imitate or block substances that the body already has, or change how they are removed.

## Povzetek

- Neurone: dendrites receive, the cell body processes, the axon carries the signal to the axon terminals.
- The resting potential of about $-70\,\mathrm{mV}$ is maintained by the sodium–potassium pump (which uses ATP); more $\mathrm{Na^+}$ outside, more $\mathrm{K^+}$ inside.
- Action potential: threshold about $-55\,\mathrm{mV}$, influx of $\mathrm{Na^+}$ (depolarisation to $+30\,\mathrm{mV}$), exit of $\mathrm{K^+}$ (repolarisation). All or nothing.
- Myelin (Schwann cells) insulates the axon; the signal jumps between the nodes of Ranvier, up to a hundred times faster.
- Chemical synapse: $\mathrm{Ca^{2+}}$ triggers the release of the neurotransmitter, which binds to the receptors of the next cell; transmission is in one direction, with a delay.
- Psychoactive substances act on synapses: they imitate neurotransmitters, occupy receptors or inhibit the removal of neurotransmitters.

## Drugače: Na sliki

Imagine a myelinated axon as an extension cable wrapped in insulating tape, with a bare bit of wire every few centimetres:

```
body ──[▓▓▓▓]─│─[▓▓▓▓]─│─[▓▓▓▓]─│─ terminal
          ↑   ↑
     Schwann     node of Ranvier
       cell      (bare part)

signal:  ●──────▶●──────▶●──────▶●
         jumps from node to node
```

Under the tape the channels do not open. The action potential arises only at the bare bits, so the signal jumps from one to the next.

A synapse, on the other hand, is like two scaffolds with a gap between them. The worker on the first scaffold cannot get across, so he throws slips of paper with an order (the neurotransmitter) over the gap. On the other scaffold only workers with gloves (receptors) catch them and start working. Then someone clears the slips away (an enzyme), so that the order does not stay in force for ever.

## Drugače: Bolj natančno

Why exactly $-70\,\mathrm{mV}$? Each ion “tends” towards its own equilibrium potential, at which diffusion and the electric force balance out. For $\mathrm{K^+}$ this is about $-90\,\mathrm{mV}$, for $\mathrm{Na^+}$ about $+60\,\mathrm{mV}$. A resting membrane lets through much more $\mathrm{K^+}$ than $\mathrm{Na^+}$, so the resting potential is close to that of potassium, but not exactly at it.

In the brain and spinal cord, myelin is formed by **oligodendrocytes** instead of Schwann cells; it is these sheaths that multiple sclerosis attacks.

The channels for the action potential are **voltage-gated**: they open when the voltage changes. The channels on the postsynaptic membrane are **ligand-gated**: they are opened by the binding of the neurotransmitter.

After an action potential the part of the membrane is **refractory** for a short time: the $\mathrm{Na^+}$ channels are inactivated and cannot open again straight away. That is why the signal does not go back and the neurone cannot fire infinitely often.

Synapses can be **excitatory** (they move the potential towards the threshold) or **inhibitory** (e.g. GABA moves it away from the threshold). A neurone adds up all the signals that arrive at the same time from thousands of synapses. It fires an action potential only if the sum reaches the threshold.

## Preveri se

? Which sequence of membrane potential values corresponds to one action potential?
- $-70\,\mathrm{mV} \to -120\,\mathrm{mV} \to -70\,\mathrm{mV}$
~ An action potential is a rise in potential, because $\mathrm{Na^+}$ rushes into the cell, not a fall.
+ $-70\,\mathrm{mV} \to +30\,\mathrm{mV} \to -80\,\mathrm{mV} \to -70\,\mathrm{mV}$
- $+70\,\mathrm{mV} \to -30\,\mathrm{mV} \to +70\,\mathrm{mV}$
~ The inside of a resting cell is negative, not positive. The signs are reversed.
> From the resting potential it rises to $+30\,\mathrm{mV}$ when $\mathrm{Na^+}$ rushes in, falls slightly below the resting potential when $\mathrm{K^+}$ leaves, and then returns.

? The order to move the big toe travels along a myelinated fibre about $1\,\mathrm{m}$ long at a speed of about $100\,\mathrm{m/s}$. Approximately how long does it take?
- About $1\,\mathrm{ms}$
~ That would be true for $10\,\mathrm{cm}$. A metre is ten times longer.
+ About $10\,\mathrm{ms}$
- About $1\,\mathrm{s}$
~ Thin fibres without myelin conduct this slowly. A myelinated fibre is about a hundred times faster.
> $t = \dfrac{1\,\mathrm{m}}{100\,\mathrm{m/s}} = 0.01\,\mathrm{s} = 10\,\mathrm{ms}$.

? Why does the signal at a chemical synapse go in one direction only?
- Because the synaptic cleft slopes in one direction.
~ The cleft is just a narrow space. The direction is determined by where the vesicles are and where the receptors are.
- Because the neurotransmitter travels only with the blood flow.
~ The neurotransmitter does not travel with the blood but diffuses across the cleft; it is hormones that travel that way.
+ Because the vesicles with the neurotransmitter are only in the axon terminal, and the receptors only on the next cell.
> The neurotransmitter can be released only on one side and bind only on the other, so the path is one-way.

? The potential in a neurone rose from $-70\,\mathrm{mV}$ to $+30\,\mathrm{mV}$. What happened?
- $\mathrm{K^+}$ entered the cell.
~ There is already more potassium inside, so when the channels open it leaves. The exit of $\mathrm{K^+}$ lowers the potential.
+ $\mathrm{Na^+}$ rushed into the cell.
- The sodium–potassium pump pumped out more $\mathrm{Na^+}$.
~ The pump pumps $\mathrm{Na^+}$ out and so maintains the negative resting potential; it does not cause the rise.
> At the threshold the $\mathrm{Na^+}$ channels open. There is more sodium outside, so it rushes into the cell and the inside becomes positive.

? Cocaine prevents the axon terminal from taking dopamine back up. What follows?
- There is less dopamine in the cleft.
~ Cocaine does not reduce the release. Dopamine is released normally, it is just not removed.
- Dopamine is not released from the vesicles at all.
~ The release is triggered by $\mathrm{Ca^{2+}}$ and proceeds normally. Cocaine acts on the step after release.
+ Dopamine stays in the cleft for longer and excites the next cell for longer.
> Because dopamine is not removed, it binds to the receptors again and again. The effect is stronger and longer; in time the brain adapts, which leads to tolerance and dependence.

:::simboli
t | conduction time of the nerve signal | t = \dfrac{s}{v} | s | with synapses we also add the delays
s | length of the nerve pathway | | m
v | conduction speed of the nerve impulse | v = \dfrac{s}{t} | m/s | with myelin 50 to 120 m/s
U | membrane potential (voltage across the membrane) | | mV | about −70 mV at rest
U_{\mathrm{final}} | final membrane potential | | mV
U_{\mathrm{initial}} | initial membrane potential | | mV
t_{\mathrm{synapse}} | delay at one synapse | | ms | about 0.5 ms
:::
