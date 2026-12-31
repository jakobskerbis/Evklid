---
izvirnik: 74f49dfee0da
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Next to a solar power plant on the roof of an industrial hall, a capacitor bank was installed to improve the power factor. Soon afterwards the capacitors in the hall began to overheat and the inverters began to trip suddenly. A measurement showed that the voltage of the fifth harmonic ($250\,\mathrm{Hz}$) on the busbars had risen from about $1\,\%$ to more than $20\,\%$ of the fundamental voltage. Yet the inverters were producing no more harmonic current than before. How can an added passive element, which uses no power at all, make a signal more than twenty times larger?

The phenomenon is called **resonance**. The same phenomenon picks out one radio station among a hundred, and makes ultrasonic wind sensors at weather stations and wireless charging possible. Once we understand it, we can use it or avoid it.

## Razlaga

### A tempting but wrong idea

Let us connect a resistor $R = 10\,\Omega$, a coil $L = 10\,\mathrm{mH}$ and a capacitor $C = 1\,\mu\mathrm{F}$ in series to a sinusoidal source with an amplitude of $5\,\mathrm{V}$. Most students say: by Kirchhoff's law the voltages across the elements add up to the source voltage, so none of them can be greater than $5\,\mathrm{V}$.

We measure at $f = 1592\,\mathrm{Hz}$: the amplitude is $50\,\mathrm{V}$ across the capacitor, also $50\,\mathrm{V}$ across the coil, and $5\,\mathrm{V}$ across the resistor.

The mistake is in the words “add up”. Kirchhoff's law holds for **phasors** (complex amplitudes), not for their magnitudes. The voltage of the coil leads the current by $90^\circ$, the voltage of the capacitor lags it by $90^\circ$. The two phasors are opposite and can almost cancel, even though each on its own is large.

:::risba skica
opis: Phasor diagram of the voltages of a series circuit at resonance, drawn to scale. The phasor of the coil voltage points vertically upwards and is 50 volts long. The phasor of the capacitor voltage points vertically downwards and is 50 volts long. The phasor of the resistor voltage points horizontally to the right and is 5 volts long; it is equal to the source voltage. The vertical phasors are opposite and cancel.
območje: -9; -12 .. 13; 12
enota: 12
puščica: 0; 0 -> 0; 10 | U_L = 50 V | desno | modra debelo
puščica: 0; 0 -> 0; -10 | U_C = 50 V | desno | oranžna debelo
puščica: 0; 0 -> 1; 0 | U_R = U = 5 V | desno | zelena debelo
podnapis: Voltage phasors at resonance, to scale: the voltages of the coil and the capacitor (50 V each) are opposite, leaving the resistor voltage of 5 V.
:::

### The series resonant circuit

The impedance of the series connection is

$$Z = R + \mathrm{j}\left(\omega L - \frac{1}{\omega C}\right).$$

**Definition.** **Resonance** of a series circuit occurs at the angular frequency at which the reactive part of the impedance is zero, $\omega_0 L = 1/(\omega_0 C)$:

$$\omega_0 = \frac{1}{\sqrt{LC}}.$$

At resonance $Z = R$: the impedance is at its smallest and purely resistive, and the current is at its greatest, $I_0 = U/R$, and in phase with the voltage. The reactances of the coil and the capacitor are equal, $X_0 = \omega_0 L = \sqrt{L/C}$ (the **characteristic impedance**).

**Definition.** The **quality factor** (Q factor) of the circuit is

$$Q = 2\pi\,\frac{W}{W_{loss}},$$

where $W$ is the energy stored in the circuit and $W_{loss}$ is the energy converted into heat in one period.

*Derivation for the series circuit.* At resonance the current is $i = I_p\sin\omega_0 t$. The energy passes back and forth between the coil and the capacitor, but the sum is constant: when the current is greatest, all of it is in the coil, $W = \tfrac{1}{2}LI_p^2$. The average power in the resistor is $\tfrac{1}{2}RI_p^2$, and in one period $T = 2\pi/\omega_0$ the energy used is $W_{loss} = \pi RI_p^2/\omega_0$. Hence

$$Q = \frac{\omega_0 L}{R} = \frac{1}{\omega_0 CR} = \frac{1}{R}\sqrt{\frac{L}{C}}.$$

The voltages across the reactive elements at resonance are $U_L = U_C = X_0 I_0 = (X_0/R)\,U = QU$. This is the answer to the opening puzzle: $Q = 10$ and $10 \cdot 5\,\mathrm{V} = 50\,\mathrm{V}$.

:::premisli
We double the resistance of a series circuit, while $L$ and $C$ stay the same. What happens to the resonant frequency, to the voltage across the capacitor at resonance and to the width of the curve?
---
The resonant frequency stays the same, because it depends only on $L$ and $C$. The current at resonance is halved, so $U_C = QU$ is halved too. The bandwidth $R/L$ doubles: the curve is lower and wider.
:::

### The curve and the bandwidth

The ratio of the current at any frequency to the current at resonance is

$$\frac{I}{I_0} = \frac{1}{\sqrt{1 + Q^2\left(\frac{\omega}{\omega_0} - \frac{\omega_0}{\omega}\right)^2}}.$$

**Definition.** The **cut-off frequencies** $\omega_1 < \omega_0 < \omega_2$ are those at which the power in the resistor falls to half of its maximum and the current to $I_0/\sqrt{2}$. The **bandwidth** is $B = \omega_2 - \omega_1$.

**Theorem.** For a series circuit

$$B = \frac{R}{L} = \frac{\omega_0}{Q}, \qquad \omega_1\omega_2 = \omega_0^2.$$

*Proof.* The current falls to $I_0/\sqrt{2}$ when $|Z| = \sqrt{2}R$, that is, when the reactive part equals $\pm R$: $\omega L - 1/(\omega C) = \pm R$. We multiply by $\omega/L$: $\omega^2 \mp (R/L)\omega - \omega_0^2 = 0$. The positive solutions are $\omega_{1{,}2} = \mp\frac{R}{2L} + \sqrt{\frac{R^2}{4L^2} + \omega_0^2}$. Their difference is $R/L$ and their product $\omega_0^2$ (we substitute and use $(s - a)(s + a) = s^2 - a^2$).

The resonant frequency is therefore the **geometric** mean of the cut-off frequencies, not the arithmetic mean; for a large $Q$ the difference is negligible.

:::risba graf
opis: Resonance curve of a series circuit with a quality factor of 10: the ratio of the current to the current at resonance as a function of frequency. The curve has a peak with the value 1 at the resonant frequency f₀ and falls steeply on both sides. A horizontal dashed line at 0.71 cuts the curve at the cut-off frequencies f₁ (0.951 f₀) and f₂ (1.051 f₀). The distance between them is the bandwidth, one tenth of f₀.
x: 0,7 .. 1,3 | 0,1 | f / f_0
y: 0 .. 1,1 | 0,25 | I / I_0
f: 1/sqrt(1 + 100*(x - 1/x)^2) | modra debelo
črta: 0,7; 0,707 -> 1,3; 0,707 | črtkano siva
črta: 0,951; 0 -> 0,951; 0,707 | črtkano siva
črta: 1,051; 0 -> 1,051; 0,707 | črtkano siva
črta: 1; 0 -> 1; 1 | črtkano siva
točka: 0,951; 0,707 | f_1 | nad levo
točka: 1,051; 0,707 | f_2 | nad desno
točka: 1; 1 | f_0 | nad
napis: 1,2; 0,76 | 0,71 | nad
podnapis: Resonance curve for Q = 10: between the cut-off frequencies the current is at least 0.71 of its maximum.
:::

### The parallel resonant circuit

The ideal parallel circuit (resistor $R$, coil $L$ and capacitor $C$ in parallel) is the dual of the series circuit. The admittance is

$$Y = \frac{1}{R} + \mathrm{j}\left(\omega C - \frac{1}{\omega L}\right).$$

Resonance is again at $\omega_0 = 1/\sqrt{LC}$, but here at resonance the **admittance** is smallest, the **impedance** greatest ($Z = R$) and the current from the source smallest. The quality factor is $Q = R/(\omega_0 L) = \omega_0 RC$, the bandwidth $B = 1/(RC)$. The currents through the coil and the capacitor at resonance are $Q$ times greater than the source current: a large current circulates between them, while the source only covers the losses.

**The real parallel circuit.** In practice it is mainly the coil that has resistance: a branch $R + \mathrm{j}\omega L$ in parallel with $C$. Setting the reactive part of the admittance to zero gives

$$\omega_0 = \sqrt{\frac{1}{LC} - \frac{R^2}{L^2}}, \qquad Z_0 = \frac{L}{RC}.$$

*Derivation.* $Y = \frac{R - \mathrm{j}\omega L}{R^2 + \omega^2L^2} + \mathrm{j}\omega C$. The reactive part is zero when $C(R^2 + \omega^2L^2) = L$, from which $\omega_0$ follows. Then $R^2 + \omega_0^2L^2 = L/C$, and the resistive part of the admittance is $R/(L/C) = RC/L$, so $Z_0 = L/(RC)$. Resonance exists only if $R < \sqrt{L/C}$.

:::premisli
Which connection is suitable for **removing** (suppressing) a single frequency from a signal with many frequencies, and which for **emphasising** it at the output when supplied by a current source?
---
A series circuit connected across the two conductors has its smallest impedance at $\omega_0$ and short-circuits this frequency: it removes it (this is how harmonic filters work). A parallel circuit supplied with a current has its greatest impedance at $\omega_0$, so the voltage across it is greatest at this frequency: it emphasises it (the resonant circuit in a receiver).
:::

## Rešeni primeri

### Example 1 (easier)

For the opening series circuit ($R = 10\,\Omega$, $L = 10\,\mathrm{mH}$, $C = 1.0\,\mu\mathrm{F}$, source amplitude $5.0\,\mathrm{V}$) calculate the resonant frequency, the current, the quality factor, the voltage across the capacitor and the bandwidth in hertz.

**Podatki:** $R = 10\,\Omega$, $L = 0.010\,\mathrm{H}$, $C = 1.0 \cdot 10^{-6}\,\mathrm{F}$, $U = 5.0\,\mathrm{V}$
**Iščemo:** $f_0$, $I_0$, $Q$, $U_C$, $\Delta f$

:::formula
$\omega_0 = \dfrac{1}{\sqrt{LC}}$, $I_0 = \dfrac{U}{R}$, $Q = \dfrac{\omega_0 L}{R}$, $U_C = QU$, $B = \dfrac{R}{L}$
:::

**Rešitev:**

1. $\omega_0 = 1/\sqrt{0.010 \cdot 10^{-6}}\,\mathrm{s^{-1}} = 10\,000\,\mathrm{s^{-1}}$, so $f_0 = \omega_0/(2\pi) \approx 1592\,\mathrm{Hz}$.
2. At resonance $Z = R$: $I_0 = 5.0/10\,\mathrm{A} = 0.50\,\mathrm{A}$.
3. The characteristic impedance is $X_0 = 10\,000 \cdot 0.010\,\Omega = 100\,\Omega$, so $Q = 100/10 = 10$.
4. $U_C = QU = 10 \cdot 5.0\,\mathrm{V} = 50\,\mathrm{V}$.
5. $B = R/L = 10/0.010\,\mathrm{s^{-1}} = 1000\,\mathrm{s^{-1}}$, in hertz $\Delta f = 1000/(2\pi)\,\mathrm{Hz} \approx 159\,\mathrm{Hz}$.
6. Answer: $f_0 \approx 1.59\,\mathrm{kHz}$, $I_0 = 0.50\,\mathrm{A}$, $Q = 10$, the voltage across the capacitor is $50\,\mathrm{V}$ and the bandwidth is about $159\,\mathrm{Hz}$. The capacitor must be built for ten times the source voltage.

### Example 2

An ultrasonic wind sensor at a weather station has transducers that, close to resonance, we describe as a series circuit with $R = 500\,\Omega$ and $L = 40\,\mathrm{mH}$; the resonant frequency is $40\,\mathrm{kHz}$. Determine $C$, the quality factor and the exact cut-off frequencies. By how much does the current fall if we drive the transducer at $41\,\mathrm{kHz}$?

**Podatki:** $R = 500\,\Omega$, $L = 0.040\,\mathrm{H}$, $f_0 = 40\,\mathrm{kHz}$, $f = 41\,\mathrm{kHz}$
**Iščemo:** $C$, $Q$, $f_1$, $f_2$, $I/I_0$ at $41\,\mathrm{kHz}$

:::formula
$C = \dfrac{1}{\omega_0^2 L}$, $Q = \dfrac{\omega_0 L}{R}$, $\omega_{1{,}2} = \mp\dfrac{R}{2L} + \sqrt{\dfrac{R^2}{4L^2} + \omega_0^2}$, $\dfrac{I}{I_0} = \dfrac{1}{\sqrt{1 + Q^2\left(\frac{\omega}{\omega_0} - \frac{\omega_0}{\omega}\right)^2}}$
:::

**Rešitev:**

1. $\omega_0 = 2\pi \cdot 40\,000\,\mathrm{s^{-1}} \approx 2.513 \cdot 10^5\,\mathrm{s^{-1}}$; $C = 1/(\omega_0^2 L) \approx 396\,\mathrm{pF}$.
2. $Q = 2.513 \cdot 10^5 \cdot 0.040/500 \approx 20.1$.
3. $R/(2L) = 6250\,\mathrm{s^{-1}}$; the square root $\sqrt{6250^2 + \omega_0^2} \approx 2.514 \cdot 10^5\,\mathrm{s^{-1}}$.
4. Cut-off frequencies: $f_1 \approx 39\,018\,\mathrm{Hz}$ and $f_2 \approx 41\,007\,\mathrm{Hz}$. The difference is $1989\,\mathrm{Hz} = R/(2\pi L)$, as the theorem predicts.
5. Check: $\sqrt{39\,018 \cdot 41\,007} \approx 40\,000$; the resonance is the geometric mean. The cut-off frequencies are not symmetrical about $40\,\mathrm{kHz}$ ($982\,\mathrm{Hz}$ below, $1007\,\mathrm{Hz}$ above).
6. At $41\,\mathrm{kHz}$: $x = 41/40 = 1.025$, $x - 1/x \approx 0.0494$, $Q(x - 1/x) \approx 0.993$, so $I/I_0 \approx 1/\sqrt{1 + 0.986} \approx 0.71$.
7. Answer: $C \approx 396\,\mathrm{pF}$, $Q \approx 20$, the band runs from about $39.0$ to $41.0\,\mathrm{kHz}$. Just $1\,\mathrm{kHz}$ (only $2.5\,\%$) away from resonance, the current falls to about $71\,\%$: the transducer has to be driven precisely.

### Example 3 (harder)

In the electrical network of the hall from the introduction, the inductance of the network (transformer and lines) per phase is $L = 0.50\,\mathrm{mH}$ and its resistance $R = 0.020\,\Omega$. The capacitor bank has $C = 0.81\,\mathrm{mF}$ per phase. The inverters inject a fifth-harmonic current with an RMS value of $2.0\,\mathrm{A}$ per phase; the phase voltage of the network is $230\,\mathrm{V}$. a) At what frequency does parallel resonance of the network with the capacitors occur? b) What is the harmonic voltage on the busbars with the capacitors and without them? c) What is the quality factor and what does it mean?

**Podatki:** $L = 5.0 \cdot 10^{-4}\,\mathrm{H}$, $R = 0.020\,\Omega$, $C = 8.1 \cdot 10^{-4}\,\mathrm{F}$, $I_5 = 2.0\,\mathrm{A}$ at $250\,\mathrm{Hz}$, $U_f = 230\,\mathrm{V}$
**Iščemo:** $f_0$, $U_5$ with and without the bank, $Q$

:::formula
$\omega_0 = \sqrt{\dfrac{1}{LC} - \dfrac{R^2}{L^2}}$, $Z_0 = \dfrac{L}{RC}$, $Q = \dfrac{\omega_0 L}{R}$, $Z_L = \sqrt{R^2 + \omega^2 L^2}$
:::

**Rešitev:**

1. Why a parallel circuit: for the current that the inverter injects into the busbars, the network (branch $R$, $L$) and the bank ($C$) are connected in parallel.
2. $1/(LC) \approx 2.47 \cdot 10^6\,\mathrm{s^{-2}}$, $R^2/L^2 = 1600\,\mathrm{s^{-2}}$; the second term is negligible. $\omega_0 \approx 1571\,\mathrm{s^{-1}}$, $f_0 \approx 250\,\mathrm{Hz}$: the resonance is exactly at the fifth harmonic.
3. Impedance at resonance: $Z_0 = 5.0 \cdot 10^{-4}/(0.020 \cdot 8.1 \cdot 10^{-4})\,\Omega \approx 30.9\,\Omega$.
4. Harmonic voltage with the bank: $U_5 = 2.0 \cdot 30.9\,\mathrm{V} \approx 62\,\mathrm{V}$, which is $62/230 \approx 27\,\%$ of the phase voltage.
5. Without the bank the harmonic current flows only through the network: reactance $\omega L = 1571 \cdot 5.0 \cdot 10^{-4}\,\Omega \approx 0.785\,\Omega$ and $Z_L = \sqrt{0.020^2 + 0.785^2}\,\Omega \approx 0.786\,\Omega$, so $U_5 \approx 1.57\,\mathrm{V}$, about $0.7\,\%$.
6. Quality factor: $Q = 1571 \cdot 5.0 \cdot 10^{-4}/0.020 \approx 39$. The ratio of the two voltages, $62/1.57 \approx 39$, is approximately $Q$.
7. Answer: the resonance is at $250\,\mathrm{Hz}$; the bank increases the harmonic voltage from $1.6\,\mathrm{V}$ to about $62\,\mathrm{V}$, which is about $39$ times as much (the quality factor of the circuit). The power quality standard allows about $6\,\%$ for the fifth harmonic; this is why chokes are added to capacitor banks to shift the resonance below $250\,\mathrm{Hz}$.

### Example 4: your turn

A receiver in a lightning detection network listens for electromagnetic pulses at about $10\,\mathrm{kHz}$. Its ideal parallel input circuit has $L = 10\,\mathrm{mH}$ and a parallel resistance $R = 20\,\mathrm{k\Omega}$, and is tuned to $10\,\mathrm{kHz}$. Determine $C$, the quality factor and the bandwidth.

**Podatki:** $L = 0.010\,\mathrm{H}$, $R = 2.0 \cdot 10^4\,\Omega$, $f_0 = 10\,\mathrm{kHz}$
**Iščemo:** $C$, $Q$, $\Delta f$

:::formula
$C = \dfrac{1}{\omega_0^2 L}$, $Q = \dfrac{R}{\omega_0 L}$, $\Delta f = \dfrac{f_0}{Q} = \dfrac{1}{2\pi RC}$
:::

**Rešitev:**

1. $\omega_0 = 2\pi \cdot 10^4\,\mathrm{s^{-1}} \approx 62\,832\,\mathrm{s^{-1}}$, $C = 1/(\omega_0^2 L) \approx 25.3\,\mathrm{nF}$.
2. Reactance of the coil at resonance: $\omega_0 L \approx 628\,\Omega$.
3. Calculate the quality factor and the bandwidth yourself.

:::premisli
What are $Q$ and $\Delta f$?
---
$Q = 20\,000/628 \approx 31.8$ (for a parallel circuit, $Q$ is greater if $R$ is **greater**). $\Delta f = 10\,000/31.8\,\mathrm{Hz} \approx 314\,\mathrm{Hz}$; $1/(2\pi RC)$ gives the same. At resonance the current through the coil and the capacitor is about $32$ times greater than the current that comes from the antenna.
:::

## Pogoste napake

- **The voltage across an element cannot exceed the source voltage.** Kirchhoff's law holds for phasors. At resonance $U_L$ and $U_C$ cancel, but each is $Q$ times greater than the source voltage.
- **At resonance the current is always greatest.** This is true of a series circuit. In a parallel circuit the current from the source is **smallest** and the impedance greatest; a large current circulates only between $L$ and $C$.
- **The same formula for $Q$.** For a series circuit $Q = \omega_0 L/R$ (a greater $R$ means a lower quality factor), for an ideal parallel one $Q = R/(\omega_0 L)$ (a greater $R$ means a higher one). We choose the formula according to whether $R$ is connected in series or in parallel.
- **Resonance is in the middle of the band.** $\omega_0$ is the geometric mean $\sqrt{\omega_1\omega_2}$; for a small $Q$, $\omega_0$ is noticeably closer to the lower limit than the arithmetic mean is.
- **A real parallel circuit has $\omega_0 = 1/\sqrt{LC}$.** With the resistance of the coil, $\omega_0 = \sqrt{1/(LC) - R^2/L^2}$; for a small quality factor the difference is a few per cent or more (Task 1).

## Povzetek

- Resonance: the reactive part of the impedance (series) or admittance (parallel) is zero; ideally $\omega_0 = 1/\sqrt{LC}$.
- Series circuit: at $\omega_0$, $Z = R$ is smallest, the current is greatest, $U_L = U_C = QU$; $Q = \omega_0 L/R = \tfrac{1}{R}\sqrt{L/C}$.
- Quality factor from energy: $Q = 2\pi W/W_{loss}$.
- Bandwidth (power falls to half): $B = \omega_2 - \omega_1 = \omega_0/Q$, in series $R/L$; $\omega_1\omega_2 = \omega_0^2$.
- Ideal parallel circuit: at $\omega_0$, $Z = R$ is greatest, the source current is smallest, $I_L = I_C = QI$; $Q = R/(\omega_0 L)$, $B = 1/(RC)$.
- Real parallel circuit (resistance in the coil): $\omega_0 = \sqrt{1/(LC) - R^2/L^2}$, $Z_0 = L/(RC)$.
- Capacitor banks and the inductance of the network can form a resonance at a harmonic frequency and increase the harmonic voltage approximately $Q$ times.

## Za izpit

You need to be able to state:

- the definition of resonance for a series and a parallel circuit, and what happens to the current, impedance and phase at resonance;
- the definition of the quality factor in terms of energy and the derivation of $Q = \omega_0 L/R$ for a series circuit;
- the bandwidth theorem, $B = \omega_0/Q$ and $\omega_1\omega_2 = \omega_0^2$, with proof;
- why at resonance the voltages (series) or the currents (parallel) of $L$ and $C$ are $Q$ times greater;
- the derivation of the resonant frequency and impedance of a real parallel circuit, and the condition for resonance to exist.

### Task 1

A coil with $L = 2.0\,\mathrm{mH}$ and resistance $R = 40\,\Omega$ is connected in parallel with a capacitor $C = 100\,\mathrm{nF}$. The circuit is supplied by a sinusoidal source with an amplitude of $10\,\mathrm{V}$. a) Determine the resonant frequency and compare it with $1/(2\pi\sqrt{LC})$. b) Calculate the impedance at resonance and the source current. c) Calculate the amplitudes of the currents in the branch with the coil and in the branch with the capacitor. Why are they not equal?

**Rešitev:**

1. a) $1/(LC) = 1/(2 \cdot 10^{-3} \cdot 10^{-7})\,\mathrm{s^{-2}} = 5.0 \cdot 10^9\,\mathrm{s^{-2}}$, $R^2/L^2 = (40/0.002)^2\,\mathrm{s^{-2}} = 4.0 \cdot 10^8\,\mathrm{s^{-2}}$.
2. $\omega_0 = \sqrt{5.0 \cdot 10^9 - 4.0 \cdot 10^8}\,\mathrm{s^{-1}} \approx 67\,820\,\mathrm{s^{-1}}$, $f_0 \approx 10.79\,\mathrm{kHz}$.
3. Ideal value: $1/\sqrt{LC} \approx 70\,711\,\mathrm{s^{-1}}$, $11.25\,\mathrm{kHz}$; the difference is about $4\,\%$, because the quality factor of the coil is small.
4. b) $Z_0 = L/(RC) = 0.002/(40 \cdot 10^{-7})\,\Omega = 500\,\Omega$; source current $10/500\,\mathrm{A} = 20\,\mathrm{mA}$, in phase with the voltage.
5. c) Branch with the capacitor: $I_C = U\omega_0 C = 10 \cdot 67\,820 \cdot 10^{-7}\,\mathrm{A} \approx 67.8\,\mathrm{mA}$.
6. Branch with the coil: $Z_L = \sqrt{40^2 + (67\,820 \cdot 0.002)^2}\,\Omega \approx 141.4\,\Omega$, so $I_L \approx 10/141.4\,\mathrm{A} \approx 70.7\,\mathrm{mA}$.
7. The currents are not opposite: $I_C$ leads the voltage by $90^\circ$, while $I_L$ lags it by less than $90^\circ$ (by $\arctan(\omega_0 L/R) \approx 73.6^\circ$). The reactive components cancel, while the active component of $I_L$ remains and equals the source current.
8. Answer: $f_0 \approx 10.8\,\mathrm{kHz}$ (the ideal formula gives $11.25\,\mathrm{kHz}$); $Z_0 = 500\,\Omega$, source current $20\,\mathrm{mA}$; the currents circulating in the branches are about $68\,\mathrm{mA}$ and $71\,\mathrm{mA}$. The quality factor of the coil is only $\omega_0 L/R \approx 3.4$, so the approximations for a large $Q$ do not hold here.

### Task 2

For a series $RLC$ circuit, prove that the bandwidth is $B = R/L = \omega_0/Q$ and that the resonant frequency is the geometric mean of the cut-off frequencies. Explain why $Q = 2\pi W/W_{loss}$ holds with $W = \tfrac{1}{2}LI_p^2$ and why this energy is constant at resonance.

**Rešitev:**

1. The power in the resistor is $\tfrac{1}{2}RI_p^2$ and the current $I_p = U_p/|Z|$. The power falls to half when $|Z| = \sqrt{2}R$, that is, when $(\omega L - 1/(\omega C))^2 = R^2$.
2. Two equations: $\omega L - 1/(\omega C) = +R$ (above resonance) and $= -R$ (below it). We multiply by $\omega/L$: $\omega^2 \mp (R/L)\omega - \omega_0^2 = 0$.
3. Positive solutions: $\omega_2 = \frac{R}{2L} + s$ and $\omega_1 = -\frac{R}{2L} + s$, where $s = \sqrt{R^2/(4L^2) + \omega_0^2}$.
4. $B = \omega_2 - \omega_1 = R/L$; with $Q = \omega_0 L/R$ we have $R/L = \omega_0/Q$.
5. $\omega_1\omega_2 = s^2 - R^2/(4L^2) = \omega_0^2$, so $\omega_0 = \sqrt{\omega_1\omega_2}$.
6. At resonance $i = I_p\sin\omega_0 t$, and the voltage across the capacitor lags by $90^\circ$: $u_C = -X_0I_p\cos\omega_0 t$ with $X_0 = \sqrt{L/C}$.
7. Energy: $\tfrac{1}{2}Li^2 + \tfrac{1}{2}Cu_C^2 = \tfrac{1}{2}LI_p^2\sin^2\omega_0 t + \tfrac{1}{2}C\frac{L}{C}I_p^2\cos^2\omega_0 t = \tfrac{1}{2}LI_p^2$, independent of time.
8. In one period the energy used is $\tfrac{1}{2}RI_p^2 \cdot 2\pi/\omega_0$; the ratio gives $2\pi W/W_{loss} = \omega_0 L/R = Q$.
9. Answer: $B = R/L = \omega_0/Q$, $\omega_0 = \sqrt{\omega_1\omega_2}$; at resonance the energy only flows back and forth between the coil and the capacitor and the source replaces just the losses, so $Q$ is the ratio of the stored energy to the energy used in one period (times $2\pi$).

## Drugače: Na sliki

Imagine a swing. Its natural frequency is $\omega_0$; you push it with periodic pushes. If you push at just the right moment, the amplitude grows from swing to swing until the losses (friction, air resistance) eat up as much energy as you add. For a swing with little friction (large $Q$) the amplitude is huge, but you have to hit the frequency very precisely: the curve is narrow. For a swing in water (small $Q$) the amplitude is modest, but it does not demand precision: the curve is wide.

The electric circuit is the same picture: the energy flows back and forth between the capacitor (like the height of the swing) and the coil (like its speed), and the resistor is the friction.

## Drugače: Uporaba v stroki

- **Power quality.** Before capacitor banks are installed in renewable power plants and in industry, the resonant frequency with the network is calculated; a common approximation is $h = \sqrt{S_k/Q_C}$ (the ratio of the short-circuit power of the network to the power of the bank gives the harmonic order). In Example 3, $S_k \approx 1\,\mathrm{MVA}$ and $Q_C \approx 40\,\mathrm{kvar}$, so $h \approx 5$. The solution is a **detuned** bank with a series choke.
- **Harmonic filters.** A series circuit tuned to the fifth or seventh harmonic short-circuits the harmonic current before it reaches the network.
- **Environmental sensors.** Ultrasonic anemometers, echo sounders for measuring snow depth and sodars work with transducers close to resonance, because there they reach the greatest amplitude with a small voltage.
- **Wireless power transfer.** When electric vehicles are charged, the transmitting and receiving coils are tuned with capacitors to the same resonant frequency; this way a lot of power is transferred even with weak coupling.
- **Radio communications.** Sensor networks in nature (measuring river flow, air pollution) use receivers with resonant circuits and crystals whose $Q$ is several thousand; this allows channels to sit close together.

## Drugače: Korak za korakom s številkami

A series circuit $R = 10\,\Omega$, $L = 10\,\mathrm{mH}$, $C = 1\,\mu\mathrm{F}$, $U = 5\,\mathrm{V}$. How does the current vary with frequency?

1. At $\omega = 5000\,\mathrm{s^{-1}}$: $X_L = 50\,\Omega$, $X_C = 200\,\Omega$, $X = -150\,\Omega$. $|Z| = \sqrt{10^2 + 150^2}\,\Omega \approx 150.3\,\Omega$, current $I \approx 33\,\mathrm{mA}$.
2. At $\omega = 9500\,\mathrm{s^{-1}}$: $X_L = 95\,\Omega$, $X_C \approx 105.3\,\Omega$, $X \approx -10.3\,\Omega$. $|Z| \approx 14.3\,\Omega$, current about $0.35\,\mathrm{A}$, almost the cut-off frequency.
3. At $\omega = 10\,000\,\mathrm{s^{-1}}$: $X = 0$, $|Z| = 10\,\Omega$, current $0.50\,\mathrm{A}$.
4. At $\omega = 20\,000\,\mathrm{s^{-1}}$: $X_L = 200\,\Omega$, $X_C = 50\,\Omega$, $X = 150\,\Omega$, again $33\,\mathrm{mA}$.
5. Notice: at $\omega_0/2$ and $2\omega_0$ the current is the same, because the curve is symmetrical on a logarithmic scale; this is another form of the theorem $\omega_1\omega_2 = \omega_0^2$.

## Preveri se

? An engineer says: “The bank and the network are in parallel resonance at $250\,\mathrm{Hz}$.” What does this mean for the harmonic current that the inverter injects at $250\,\mathrm{Hz}$?
- The current sees a very small impedance, so the harmonic voltage is small.
~ This is true of series resonance; in parallel resonance the impedance is greatest.
+ The current sees a very large impedance, so the harmonic voltage on the busbars is large.
- The harmonic current cancels out at resonance.
~ A parallel circuit does not cancel the source current; the source injects it, and the voltage is $Z_0$ times the current.
> At resonance a parallel circuit has its greatest impedance $Z_0 = L/(RC)$; the voltage is approximately $Q$ times greater than without the capacitors.

? Three series circuits have the same $\omega_0$ and the same $R$, while their inductances are $1\,\mathrm{mH}$, $10\,\mathrm{mH}$ and $100\,\mathrm{mH}$. Order them by bandwidth from the narrowest to the widest.
+ $100\,\mathrm{mH}$, $10\,\mathrm{mH}$, $1\,\mathrm{mH}$
- $1\,\mathrm{mH}$, $10\,\mathrm{mH}$, $100\,\mathrm{mH}$
~ A greater $L$ at the same $\omega_0$ means a greater $Q = \omega_0 L/R$ and a narrower band $B = R/L$.
- They all have the same bandwidth, because $\omega_0$ is the same.
~ $\omega_0$ determines the position of the peak, but the width is determined by $R/L$.
> $B = R/L$: at the same $R$, the greatest $L$ has the narrowest band.

? What happens to the resonant frequency of a series circuit if we reduce the capacitance to a quarter?
- It falls to a quarter.
~ $\omega_0 \propto 1/\sqrt{C}$; a smaller $C$ increases the frequency.
- It becomes four times greater.
~ The dependence is through the square root: a quarter of $C$ gives $\sqrt{4} = 2$.
+ It doubles.
> $\omega_0 = 1/\sqrt{LC}$; $C \to C/4$ gives $\omega_0 \to 2\omega_0$.

? A series circuit has $L = 50\,\mathrm{mH}$, $C = 20\,\mathrm{nF}$ and $R = 25\,\Omega$. What is its quality factor?
- $0.016$
~ You calculated $R/X_0$; the quality factor of a series circuit is the inverse ratio, $X_0/R$.
+ $63$
- $1580$
~ You took $X_0 = \sqrt{L/C} \approx 1581\,\Omega$ but forgot to divide by $R$.
> $X_0 = \sqrt{0.05/(2 \cdot 10^{-8})}\,\Omega \approx 1581\,\Omega$, $Q = 1581/25 \approx 63$.

? We connect the circuit from the previous question at resonance to a source with an amplitude of $2.0\,\mathrm{V}$. What is the amplitude of the voltage across the capacitor?
- $2.0\,\mathrm{V}$
~ The phasors $U_L$ and $U_C$ cancel, but each on its own is $Q$ times greater than the source voltage.
- $1.0\,\mathrm{V}$
~ The source voltage is not split in half between $L$ and $C$; at resonance all of the source voltage is across the resistor.
+ about $126\,\mathrm{V}$
> $U_C = QU \approx 63 \cdot 2.0\,\mathrm{V} \approx 126\,\mathrm{V}$.

:::simboli
Z | impedance | | Ω
Z_0 | impedance at resonance | Z_0 = \frac{L}{RC} | Ω | real parallel circuit
Z_L | magnitude of the impedance of the branch with the coil | Z_L = \sqrt{R^2 + \omega^2 L^2} | Ω
Y | admittance | Y = \frac{1}{Z} | S
R | resistance | | Ω
L | inductance | | H
C | capacitance | | F
\omega | angular frequency | \omega = 2\pi f | 1/s
\omega_0 | resonant angular frequency | \omega_0 = \frac{1}{\sqrt{LC}} | 1/s
\omega_1, \omega_2 | cut-off angular frequencies | \omega_1 \omega_2 = \omega_0^2 | 1/s | the power falls to half
f, f_0 | frequency, resonant frequency | f_0 = \frac{\omega_0}{2\pi} | Hz
f_1, f_2 | cut-off frequencies | | Hz
\Delta f | bandwidth in hertz | \Delta f = \frac{f_0}{Q} | Hz
B | bandwidth | B = \omega_2 - \omega_1 | 1/s
Q | quality factor of the circuit | Q = \frac{\omega_0 L}{R} | – | in series
X_0 | characteristic impedance | X_0 = \sqrt{\frac{L}{C}} | Ω
I, I_0 | current, current at resonance | I_0 = \frac{U}{R} | A
I_p | peak value of the current | | A
I_5 | fifth-harmonic current | | A
I_L, I_C | currents in the branches with the coil and the capacitor | | A
U | source voltage | | V
U_L, U_C | voltage across the coil and the capacitor | U_C = QU | V | at resonance
U_R | voltage across the resistor | | V
U_5 | fifth-harmonic voltage | | V
U_f | phase voltage of the network | | V
W | stored energy | W = \frac{1}{2}LI_p^2 | J
W_{loss} | losses in one period | | J
T | period | T = \frac{2\pi}{\omega_0} | s
s | auxiliary quantity in the proof | | 1/s
Q_C | reactive power of the capacitor bank | | var
S_k | short-circuit power of the network | | VA
h | harmonic order | | –
:::
