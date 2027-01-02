---
izvirnik: b5be30f28356
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1897 Ferdinand Braun directed a beam of electrons into a glass tube and deflected it with the electrical signal being measured. For the first time a bright spot on a screen showed how such a signal changes with time. But the first oscilloscopes, with a free-running time sweep, did not give a steady picture: at each sweep of the screen the curve started in a different place and the picture drifted. The real breakthrough came only with oscilloscopes with **triggering**, which always start the sweep at the same point of the signal. Since then a repeating signal stands still on the screen, as if it had been photographed.

In a chemistry laboratory an oscilloscope answers questions that a voltmeter cannot: whether the ultrasonic bath really oscillates at $40\,\mathrm{kHz}$, why the pH meter shows an unsteady value, how fast the light pulse rises in a fluorescence measurement. A voltmeter gives a single number, whereas an oscilloscope gives the whole shape of the signal and, if we switch it to the **frequency display**, also which frequencies the signal is made up of.

## Razlaga

### First, a single screen

The screen has a grid with $10$ divisions horizontally and $8$ vertically. Suppose we see a sinusoidal signal that extends over $4.6$ divisions from bottom to top, while one period takes up $5.0$ divisions. The knob for the vertical axis is at $20\,\mathrm{V/div}$, the knob for the time axis at $5\,\mu\mathrm{s/div}$.

- Peak-to-peak voltage: $4.6 \cdot 20\,\mathrm{V} = 92\,\mathrm{V}$.
- Period: $5.0 \cdot 5\,\mu\mathrm{s} = 25\,\mu\mathrm{s}$, so the frequency is $40\,\mathrm{kHz}$.

Everything we read from the screen is the **number of divisions times the setting**. General rules follow from this example.

**Definition.** In the **time display** an oscilloscope draws the voltage $u(t)$: the vertical deflection is proportional to the voltage (sensitivity $k_y$ in $\mathrm{V/div}$), the horizontal one to the time (time base $k_x$ in $\mathrm{s/div}$). From the readings we get

$$u = k_y \cdot y$$

$$t = k_x \cdot x$$

where $y$ and $x$ are the readings in divisions. From the period we get the frequency $f = 1/T$.

From the peak-to-peak voltage $U_{pp}$ we get the peak value $U_p = U_{pp}/2$. For a sinusoidal signal the r.m.s. value is $U_p/\sqrt{2}$, but not for other shapes: that is why modern oscilloscopes calculate the r.m.s. value from the samples.

:::risba graf
opis: An oscilloscope screen with a grid of 10 divisions horizontally and 8 vertically. It shows two periods of a sinusoidal signal: one period takes up 5 divisions, and from bottom to top the signal extends over 4.6 divisions (2.3 divisions above and below the middle of the screen). The horizontal dashed line in the middle is the trigger level. The trigger point is at the left edge of the screen, where the signal crosses the level upwards (rising slope).
x: 0 .. 10 | 1 | x (divisions)
y: 0 .. 8 | 1 | y (divisions)
višina: 260
f: 4 + 2,3*sin(2*pi*x/5) | modra
črta: 0; 4 -> 10; 4 | črtkano oranžna
puščica: 8,1; 6,7 -> 8,1; 4,1 | | | oranžna
napis: 8,1; 6,8 | trigger level | nad | oranžna
puščica: 1,1; 7,6 -> 0,4; 5,2 | | | oranžna
napis: 1,15; 7,6 | rising slope | desno | oranžna
točka: 0; 4 | trigger | pod desno | oranžna
puščica: 0; 0,8 -> 5; 0,8
črta: 5; 0,5 -> 5; 1,1
napis: 2,8; 0,8 | period: 5 divisions | nad
črta: 1,25; 6,3 -> 3,75; 6,3 | črtkano siva
puščica: 3,75; 1,7 -> 3,75; 6,3
napis: 3,75; 6,4 | 4.6 divisions | nad
podnapis: A screen with 10 × 8 divisions; triggering is determined by level and slope
:::

### Triggering: why the picture stands still

The signal repeats itself, while the screen is drawn over and over again. If each sweep started at a random moment, the curves would overlap with a shift and the picture would drift.

**Definition.** The **trigger** is the condition that starts the acquisition: the signal of the chosen source must cross the **trigger level** in the chosen direction (the **slope**: rising or falling). The trigger point always lies at the same place on the screen, so each sweep draws the same part of the period.

Trigger modes:

- **automatic** (AUTO): if the condition does not occur within a few tenths of a second, the oscilloscope draws anyway; we see at least the zero line;
- **normal** (NORMAL): it draws only when the condition is met; when the signal is absent, the last picture remains;
- **single** (SINGLE): it captures one event and stops, suitable for one-off pulses.

If the level is above the highest value of the signal, the condition is never met: in normal mode the screen freezes, in automatic mode the picture drifts. For a signal with several similar crossings in a period (for example a pulse train) **holdoff** helps: after triggering, the oscilloscope does not accept a new condition for a certain time.

:::premisli
The input is a sine wave with a peak value of $1\,\mathrm{V}$, and we set the trigger level to $1.5\,\mathrm{V}$. What happens in automatic mode and what in normal mode?
---
The signal never reaches the level, so the condition is not met. In automatic mode the oscilloscope draws without a trigger once the waiting time has run out, and the picture drifts. In normal mode it waits and shows the last captured picture or nothing. The remedy is a level within the range of the signal.
:::

### Coupling and the probe

DC **coupling** shows the whole signal. AC coupling adds a series capacitor that cuts off the DC component: in this way we can magnify a small ripple ($50\,\mathrm{mV}$) on a supply voltage of $12\,\mathrm{V}$ over the whole screen. AC coupling is a high-pass filter with a cut-off frequency of a few hertz, so it distorts slow changes.

The input of an oscilloscope has a resistance of $1\,\mathrm{M\Omega}$ and in parallel with it about $15$ to $20\,\mathrm{pF}$ of capacitance. It therefore loads the test object, much like a voltmeter in the voltmeter-ammeter method. A **10:1 probe** has a $9\,\mathrm{M\Omega}$ resistor in its tip; with the input it forms a divider that reduces the signal ten times and also reduces the loading ten times. In parallel with the resistor in the tip is an adjustable capacitor.

**Theorem (compensated divider).** A divider made of $R_1 \parallel C_1$ (tip) and $R_2 \parallel C_2$ (input) has the same ratio $R_2/(R_1 + R_2)$ at all frequencies if and only if

$$R_1 C_1 = R_2 C_2.$$

*Proof.* The admittances of the branches are $Y_1 = 1/R_1 + \mathrm{j}\omega C_1$ and $Y_2 = 1/R_2 + \mathrm{j}\omega C_2$. The voltage ratio is $Y_1/(Y_1 + Y_2)$. This is independent of $\omega$ if $Y_2$ is the same multiple of $Y_1$ for all $\omega$: $1/R_2 = m/R_1$ and $C_2 = mC_1$. From these two it follows that $m = R_1/R_2 = C_2/C_1$, so $R_1C_1 = R_2C_2$. Conversely, if the condition holds, the ratio is $1/(1 + m) = R_2/(R_1 + R_2)$ everywhere.

We compensate a probe on a square wave supplied by the oscilloscope itself: flat tops mean the correct setting, overshoots or rounded edges the wrong one.

### Bandwidth and rise time

The input amplifier does not transmit arbitrarily fast changes. The **bandwidth** $B$ is the frequency at which the amplitude of a sine wave falls to $1/\sqrt{2}$ (by $3\,\mathrm{dB}$). The oscilloscope shows a fast step with a finite **rise time** $t_r$ (from $10\,\%$ to $90\,\%$ of the final value).

**Derivation** for a first-order system (low-pass RC). The step response is $1 - \mathrm{e}^{-t/\tau}$. It takes $\tau \ln(10/9)$ to reach $10\,\%$ and $\tau \ln 10$ to reach $90\,\%$; the difference is $\tau \ln 9 \approx 2.2\,\tau$. The cut-off frequency is $B = 1/(2\pi\tau)$, so

$$t_r = \frac{\ln 9}{2\pi B} \approx \frac{0.35}{B}.$$

If a signal with rise time $t_s$ and an oscilloscope with $t_o$ act one after the other, the measured time is approximately $t_m = \sqrt{t_s^2 + t_o^2}$.

### The digital oscilloscope and the frequency display

A digital oscilloscope **samples** the signal at the sampling frequency $f_s$ and stores $N$ samples (memory depth). The acquisition window lasts $T_z = N/f_s$.

**Theorem (sampling theorem).** If a signal has no components above the frequency $f_{max}$ and $f_s > 2 f_{max}$, the samples determine it exactly. A component with a frequency $f$ above $f_s/2$ appears at a false, **mirrored** frequency $|f - k f_s|$ (the nearest value for an integer $k$). This phenomenon is called **aliasing**.

From the same samples the **frequency display** (FFT) calculates the spectrum: the amplitudes of the individual frequencies. The display extends to $f_s/2$, and the spacing between neighbouring frequencies is the **frequency resolution**

$$\Delta f = \frac{f_s}{N} = \frac{1}{T_z}.$$

A longer window gives a finer resolution. If the window does not contain a whole number of periods, the energy of one frequency spreads to its neighbours (**spectral leakage**); this is reduced with a window function (for example the Hann window), which softens the ends of the record.

A square wave of amplitude $A$ has only odd harmonics in its spectrum, with amplitudes $4A/(n\pi)$: $1.27\,A$, $0.42\,A$, $0.25\,A$ … In the time display we see the shape, in the frequency display the composition.

:::premisli
A record with $10\,000$ samples and $f_s = 100\,\mathrm{kS/s}$ has a resolution of $10\,\mathrm{Hz}$. Would a $10$ times higher sampling frequency (with the same $N$) distinguish hum at $50\,\mathrm{Hz}$ from $60\,\mathrm{Hz}$ better?
---
No, worse. $\Delta f = f_s/N$ would increase to $100\,\mathrm{Hz}$, because the window would last only $10\,\mathrm{ms}$. A higher $f_s$ extends the display upwards, but the resolution is determined only by the length of the window.
:::

## Rešeni primeri

### Example 1 (easier)

An ultrasonic bath in a laboratory is driven by a piezoelectric transducer. We connect a 10:1 probe to its terminals, and the oscilloscope is set for this probe. At $20\,\mathrm{V/div}$ and $5\,\mu\mathrm{s/div}$ the sinusoidal signal extends over $4.6$ divisions from peak to peak, and the period is $5.0$ divisions. What are the frequency, the peak voltage and the r.m.s. voltage?

**Podatki:** $k_y = 20\,\mathrm{V/div}$, $k_x = 5\,\mu\mathrm{s/div}$, $y_{pp} = 4.6$ divisions, $x_T = 5.0$ divisions, sinusoidal shape
**Iščemo:** $f$, $U_p$, $U_{eff}$

:::formula
$u = k_y \cdot y$, $t = k_x \cdot x$, $f = \dfrac{1}{T}$, $U_{eff} = \dfrac{U_p}{\sqrt{2}}$ (sine)
:::

**Rešitev:**

1. Period: $T = 5.0 \cdot 5\,\mu\mathrm{s} = 25\,\mu\mathrm{s}$.
2. Frequency: $f = 1/(25 \cdot 10^{-6}\,\mathrm{s}) = 40\,000\,\mathrm{Hz} = 40\,\mathrm{kHz}$.
3. Peak to peak: $U_{pp} = 4.6 \cdot 20\,\mathrm{V} = 92\,\mathrm{V}$; the peak value is half of this: $U_p = 46\,\mathrm{V}$.
4. The signal is sinusoidal, so $U_{eff} = 46\,\mathrm{V}/\sqrt{2} \approx 32.5\,\mathrm{V}$.
5. Answer: the transducer oscillates at $40\,\mathrm{kHz}$, the peak voltage is $46\,\mathrm{V}$ and the r.m.s. voltage about $32.5\,\mathrm{V}$.

### Example 2

In a fluorescence measurement a laser pulse excites the sample and a photodiode gives a voltage pulse. On an oscilloscope with a bandwidth of $100\,\mathrm{MHz}$ we measure a rise time of $4.2\,\mathrm{ns}$. What is the true rise time of the pulse? What bandwidth would the oscilloscope need for its own rise time to be three times shorter than the true one?

**Podatki:** $B = 100\,\mathrm{MHz}$, $t_m = 4.2\,\mathrm{ns}$, desired ratio $t_s/t_o = 3$
**Iščemo:** true rise time $t_s$, required bandwidth $B'$

:::formula
$t_o \approx \dfrac{0.35}{B}$, $t_m = \sqrt{t_s^2 + t_o^2}$
:::

**Rešitev:**

1. Rise time of the oscilloscope: $t_o = 0.35/(100 \cdot 10^6\,\mathrm{Hz}) = 3.5\,\mathrm{ns}$. It is almost as long as the measured one, so we must not neglect it.
2. We express the true time: $t_s = \sqrt{t_m^2 - t_o^2} = \sqrt{4.2^2 - 3.5^2}\,\mathrm{ns} \approx 2.32\,\mathrm{ns}$.
3. Desired rise time of the oscilloscope: $t_o' = 2.32/3\,\mathrm{ns} \approx 0.77\,\mathrm{ns}$.
4. Required bandwidth: $B' = 0.35/(0.77 \cdot 10^{-9}\,\mathrm{s}) \approx 4.5 \cdot 10^8\,\mathrm{Hz}$, about $450\,\mathrm{MHz}$.
5. Answer: the pulse rises in about $2.3\,\mathrm{ns}$; the measured $4.2\,\mathrm{ns}$ are mostly due to the oscilloscope. For a reliable measurement we need at least about $450\,\mathrm{MHz}$ (in practice $500\,\mathrm{MHz}$).

### Example 3 (harder)

We measure the impedance of a conductivity cell at $1\,\mathrm{kHz}$. The generator, the cell and a sensing resistor $R_s = 100\,\Omega$ are connected in series; the lower end of $R_s$ is at ground. Channel 1 measures the voltage across the cell and the resistor together, channel 2 the voltage across $R_s$. At $100\,\mu\mathrm{s/div}$ we read: the amplitude of channel 1 is $2.40\,\mathrm{V}$ and of channel 2 $0.50\,\mathrm{V}$; the signal of channel 2 leads channel 1 by $0.5$ of a division. The time reading is uncertain by $\pm 0.1$ of a division. Find the phase angle and the resistance and capacitance of the cell (model: $R_c$ and $C$ in series), and estimate how uncertain $C$ is.

**Podatki:** $f = 1\,\mathrm{kHz}$, $R_s = 100\,\Omega$, $U_1 = 2.40\,\mathrm{V}$, $U_2 = 0.50\,\mathrm{V}$, $k_x = 100\,\mu\mathrm{s/div}$, $x_{\Delta} = 0.5$ of a division (channel 2 leads), uncertainty $\pm 0.1$ of a division
**Iščemo:** $\varphi$, $R_c$, $C$, the range of $C$

:::formula
$\varphi = 360^\circ \cdot \dfrac{\Delta t}{T}$, $I = \dfrac{U_2}{R_s}$, $Z = \dfrac{U_1}{I}$, $R_s + R_c = Z\cos\varphi$, $X_C = Z\sin\varphi = \dfrac{1}{2\pi f C}$
:::

**Rešitev:**

1. Why such a circuit: the two grounds of the oscilloscope are joined, so we can measure only voltages relative to ground. We get the current from the voltage across $R_s$, which is in phase with the current.
2. Time shift: $\Delta t = 0.5 \cdot 100\,\mu\mathrm{s} = 50\,\mu\mathrm{s}$; the period is $T = 1\,\mathrm{ms}$.
3. Phase angle: $\varphi = 360^\circ \cdot 50/1000 = 18^\circ$. The current leads the voltage, so the circuit is capacitive.
4. Current: $I = 0.50\,\mathrm{V}/100\,\Omega = 5.0\,\mathrm{mA}$ (amplitude).
5. Total impedance: $Z = 2.40\,\mathrm{V}/0.0050\,\mathrm{A} = 480\,\Omega$.
6. Resistive part: $Z\cos 18^\circ \approx 456.5\,\Omega$; from this we subtract the sensing resistor: $R_c \approx 456.5\,\Omega - 100\,\Omega = 356.5\,\Omega$.
7. Reactive part: $X_C = Z\sin 18^\circ \approx 148.3\,\Omega$, so $C = 1/(2\pi \cdot 1000 \cdot 148.3)\,\mathrm{F} \approx 1.07\,\mu\mathrm{F}$.
8. Uncertainty: $\pm 0.1$ of a division is $\pm 10\,\mu\mathrm{s}$ or $\pm 3.6^\circ$. For $\varphi = 14.4^\circ$ we get $C \approx 1.33\,\mu\mathrm{F}$, for $21.6^\circ$ we get $C \approx 0.90\,\mu\mathrm{F}$.
9. Answer: the cell has $R_c \approx 357\,\Omega$ and $C \approx 1.07\,\mu\mathrm{F}$, but with a reading of half a division $C$ is uncertain by about $+24\,\%$ or $-16\,\%$ (approximately $\pm 20\,\%$). It is better to stretch the time axis or to use the automatic phase measurement.

### Example 4 – your turn

We record hum on the signal of a pH meter with $f_s = 100\,\mathrm{kS/s}$ and $N = 10\,000$ samples and look at the spectrum. What are the length of the window and the frequency resolution? Up to what frequency does the display extend? Where in the spectrum does interference from a switching power supply at $75\,\mathrm{kHz}$ appear if we do not remove it with a filter?

**Podatki:** $f_s = 100\,\mathrm{kS/s}$, $N = 10\,000$, interference $f_m = 75\,\mathrm{kHz}$
**Iščemo:** $T_z$, $\Delta f$, the upper limit of the display, the displayed frequency of the interference

:::formula
$T_z = \dfrac{N}{f_s}$, $\Delta f = \dfrac{1}{T_z}$, display up to $\dfrac{f_s}{2}$, mirrored frequency $|f - k f_s|$
:::

**Rešitev:**

1. Length of the window: $T_z = 10\,000/100\,000\,\mathrm{s} = 0.1\,\mathrm{s}$.
2. Resolution: $\Delta f = 1/0.1\,\mathrm{s} = 10\,\mathrm{Hz}$; hum at $50\,\mathrm{Hz}$ and its harmonics are separate lines.
3. Do the last two steps yourself: how far does the display extend, and where does the interference appear?

:::premisli
What is the upper limit, and where is the interference?
---
The display extends to $f_s/2 = 50\,\mathrm{kHz}$. The interference at $75\,\mathrm{kHz}$ is above this limit, so it is mirrored: $|75 - 100|\,\mathrm{kHz} = 25\,\mathrm{kHz}$. In the spectrum we see a line at $25\,\mathrm{kHz}$ that does not really exist. An anti-aliasing filter before sampling or a higher $f_s$ helps.
:::

## Pogoste napake

- **Forgetting the probe setting.** A 10:1 probe on an input set for 1:1 shows a voltage ten times too small. Before we read, we check whether the oscilloscope knows which probe is connected.
- **$U_{pp}$ instead of $U_p$.** From the height from bottom to top we get $U_{pp}$; the peak value is half of this, and the r.m.s. value of a sine wave a further $\sqrt{2}$ times smaller. Anyone who takes $92\,\mathrm{V}/\sqrt{2}$ gets a value twice as large as it should be.
- **Bandwidth equal to the signal frequency.** “An oscilloscope with $100\,\mathrm{MHz}$ is enough for a $100\,\mathrm{MHz}$ sine wave” is not true: at $B$ the amplitude is already $29\,\%$ too small, and a square wave needs even higher harmonics. The rule: $B$ at least $3$ to $5$ times above the highest important frequency.
- **A higher $f_s$ for a better spectral resolution.** The FFT resolution is $1/T_z$; it is determined by the length of the window, not by the density of the samples.
- **Two grounds at different points.** The grounds of the two channels are connected inside the oscilloscope (and through earthing to the mains). If we attach the ground clip of a probe to a point that is not at the circuit's ground, we short-circuit it.

## Povzetek

- Time display: $u = k_y y$, $t = k_x x$; from the period $f = 1/T$; $U_p = U_{pp}/2$, for a sine wave $U_{eff} = U_p/\sqrt{2}$.
- Triggering: level and slope determine where the acquisition starts; the modes are automatic, normal and single; holdoff for complicated signals.
- AC coupling cuts off the DC component; a 10:1 probe reduces the loading and is compensated when $R_1C_1 = R_2C_2$.
- Bandwidth and rise time: $t_r \approx 0.35/B$; measured $t_m \approx \sqrt{t_s^2 + t_o^2}$.
- Phase shift of two channels: $\varphi = 360^\circ \cdot \Delta t/T$.
- Digital: $T_z = N/f_s$; sampling requires $f_s > 2f_{max}$, otherwise there is aliasing to $|f - kf_s|$.
- Frequency display (FFT): extends to $f_s/2$, resolution $\Delta f = 1/T_z$; a window function reduces spectral leakage.

## Za izpit

You must be able to state:

- how you read the voltage, period, frequency and phase shift from the screen, and what the r.m.s. value means for a non-sinusoidal signal;
- the definition of triggering, level and slope and the differences between the automatic, normal and single modes;
- the compensation condition of a probe with its proof, and how incorrect compensation shows on a square wave;
- the derivation of $t_r \approx 0.35/B$ for a first-order system and the relationship $t_m = \sqrt{t_s^2 + t_o^2}$;
- the sampling theorem, aliasing, and what the frequency resolution and the upper limit of the FFT depend on.

### Task 1

A 10:1 probe has a resistor $R_1 = 9\,\mathrm{M\Omega}$ in its tip with an adjustable capacitor $C_1$. The input of the oscilloscope has $R_2 = 1\,\mathrm{M\Omega}$ and $C_2 = 20\,\mathrm{pF}$ (cable included). a) What must $C_1$ be? b) What impedance does the compensated probe present to the test object at $10\,\mathrm{MHz}$ (neglect the resistance, since it is much greater)? c) The capacitor is mistakenly set to $3\,\mathrm{pF}$. We apply a square wave from $0$ to $5\,\mathrm{V}$ to the probe. What is the voltage at the input just after the edge and in the steady state, by how many per cent does the edge overshoot, and with what time constant does the overshoot settle?

**Rešitev:**

1. a) Compensation condition: $C_1 = R_2C_2/R_1 = 10^6 \cdot 20 \cdot 10^{-12}/(9 \cdot 10^6)\,\mathrm{F} \approx 2.22\,\mathrm{pF}$.
2. b) At high frequencies the capacitors, connected in series, dominate: $C = C_1C_2/(C_1 + C_2) = 2.0\,\mathrm{pF}$.
3. Reactance: $X = 1/(2\pi \cdot 10^7 \cdot 2.0 \cdot 10^{-12})\,\Omega \approx 7.96\,\mathrm{k\Omega}$. At $10\,\mathrm{MHz}$ the probe loads the test object with about $8\,\mathrm{k\Omega}$, not with $10\,\mathrm{M\Omega}$.
4. c) Just after the edge the voltage divides capacitively: $C_1/(C_1 + C_2) = 3/23 \approx 0.130$, so $5\,\mathrm{V} \cdot 0.130 \approx 0.65\,\mathrm{V}$.
5. In the steady state the resistive divider decides: $5\,\mathrm{V} \cdot 1/10 = 0.50\,\mathrm{V}$.
6. Overshoot: $0.65/0.50 - 1 \approx 0.30$, that is about $30\,\%$ (exactly $30.4\,\%$).
7. The voltage settles with a time constant determined by the parallel resistances and the sum of the capacitances (the Thévenin resistance as seen by the capacitors): $\tau = (R_1 \parallel R_2)(C_1 + C_2) = 0.9\,\mathrm{M\Omega} \cdot 23\,\mathrm{pF} \approx 20.7\,\mu\mathrm{s}$.
8. Answer: $C_1 \approx 2.22\,\mathrm{pF}$; at $10\,\mathrm{MHz}$ the loading is about $8\,\mathrm{k\Omega}$; at $3\,\mathrm{pF}$ the edge jumps to $0.65\,\mathrm{V}$ ($30\,\%$ overshoot) and in a few tens of microseconds ($\tau \approx 21\,\mu\mathrm{s}$) drops to $0.50\,\mathrm{V}$, so on the screen we see spikes at the start of each top.

### Task 2

Derive the rise time of a first-order system and show that $t_r \approx 0.35/B$. Justify how many times shorter the rise time of the oscilloscope must be than the rise time of the signal for the measured time to be longer than the true one by at most $5\,\%$ (assume $t_m = \sqrt{t_s^2 + t_o^2}$).

**Rešitev:**

1. A first-order low-pass system has the transfer function $1/(1 + \mathrm{j}\omega\tau)$; its modulus falls to $1/\sqrt{2}$ at $\omega\tau = 1$, so $B = 1/(2\pi\tau)$.
2. The response to a unit step is $1 - \mathrm{e}^{-t/\tau}$. It reaches the value $0.1$ at $t_1 = \tau\ln(10/9)$ and the value $0.9$ at $t_2 = \tau\ln 10$.
3. $t_r = t_2 - t_1 = \tau\ln 9 \approx 2.197\,\tau$.
4. We substitute $\tau = 1/(2\pi B)$: $t_r = \ln 9/(2\pi B) \approx 0.350/B$.
5. Let $t_s = q\,t_o$. The relative error is $t_m/t_s - 1 = \sqrt{1 + 1/q^2} - 1$.
6. The condition $\sqrt{1 + 1/q^2} \le 1.05$ gives $1/q^2 \le 1.1025 - 1 = 0.1025$, so $q \ge 3.13$.
7. Check: at $q = 3$ the error is $5.4\,\%$, at $q = 5$ it is $2.0\,\%$.
8. Answer: $t_r = \ln 9/(2\pi B) \approx 0.35/B$; the oscilloscope must be at least about $3$ times faster than the signal for an error of up to $5\,\%$, and $5$ times for an error of about $2\,\%$.

## Drugače: Z analogijo

An oscilloscope is like a **stroboscope** on a spinning wheel. If the flash fires every time the wheel's valve is at the top, the wheel appears to stand still: this is triggering. If the flash fires at random moments, we see a smeared picture: this is a picture without a trigger.

The same analogy explains aliasing. If the flash fires slightly less than once per revolution, the wheel appears to turn slowly forwards; if slightly more, it appears to turn backwards. A digital oscilloscope with an $f_s$ that is too low sees a fast signal as a slow one, exactly as the eye sees a fast wheel under a stroboscope.

Bandwidth is like the inertia of a pointer: a heavy pointer does not follow fast jolts, so it blurs every fast edge into a slower rise.

## Drugače: Bolj natančno

**Lissajous curves.** In XY mode one channel deflects horizontally, the other vertically. Two sine waves of the same frequency with amplitudes $A_x$ and $A_y$ and phase shift $\varphi$ produce an ellipse. Where it crosses the vertical axis we have $y_0 = A_y\sin\varphi$, so $\sin\varphi = y_0/A_y$. A frequency ratio of $2:1$ produces a figure of eight; the number of points touching the horizontal and vertical edges gives the frequency ratio.

**R.m.s. value from samples.** A digital oscilloscope calculates $U_{eff} = \sqrt{\frac{1}{N}\sum u_i^2}$ over a whole number of periods. If the window does not cover whole periods, the result is slightly wrong; that is why the oscilloscope offers a “per cycle” calculation.

**Amplitude resolution.** An analogue-to-digital converter with $8$ bits divides the screen into $256$ steps; with $8$ divisions this is $32$ steps per division. So we magnify a small signal over the whole screen (a smaller $\mathrm{V/div}$), otherwise the graininess of the converter distorts it. High-resolution oscilloscopes have $12$ bits.

**FFT windows.** The rectangular window has the narrowest peak but the greatest leakage; the Hann window reduces leakage at the cost of a slightly wider peak; the “flat top” window gives the most accurate amplitude. The choice is a compromise between resolution and amplitude accuracy.

## Drugače: Uporaba v stroki

- **Electrochemistry.** In cyclic voltammetry and pulse methods an oscilloscope shows whether the potentiostat follows the voltage steps without overshoots; otherwise the measured currents are wrong.
- **Chemical kinetics with flash photolysis.** Transient absorption after a laser flash lasts from nanoseconds to milliseconds; in single mode the oscilloscope captures the whole decay, from which the rate constant is calculated. The bandwidth must be large enough (Example 2).
- **Tracking down interference.** The FFT shows whether the unsteadiness of a pH meter or spectrophotometer comes from the mains ($50\,\mathrm{Hz}$ and odd harmonics) or from a switching power supply (tens of kHz); the remedy depends on this: earthing, shielding or a filter.
- **Electronics and power engineering.** Engineers use an oscilloscope to check the switching times of transistors, the ripple of power supplies and the harmonics of currents; power quality standards limit these very harmonics.

## Preveri se

? Which item does **not** belong to the trigger settings?
- trigger level
~ The level is the voltage that the signal must cross for the acquisition to start; it is a basic trigger setting.
- slope (rising or falling)
~ The slope tells us in which direction the signal must cross the level; without it there would be two trigger points in a period.
+ sensitivity in $\mathrm{V/div}$
- holdoff
~ Holdoff is the time after triggering during which the oscilloscope does not accept a new condition; it belongs to the trigger settings.
> The sensitivity determines the size of the picture in the vertical direction, not the moment when the acquisition starts.

? On the screen, at $0.2\,\mathrm{ms/div}$, one period is $4.0$ divisions long. What is the frequency?
- $800\,\mathrm{Hz}$
~ You calculated the period $0.8\,\mathrm{ms}$ and read it as $0.8\,\mathrm{kHz}$; the frequency is the reciprocal of the period.
+ $1.25\,\mathrm{kHz}$
- $5\,\mathrm{kHz}$
~ You used only one division as the period; the period lasts four divisions.
> $T = 4.0 \cdot 0.2\,\mathrm{ms} = 0.8\,\mathrm{ms}$, so $f = 1/T = 1250\,\mathrm{Hz}$.

? A square wave with flat tops appears on the screen with spikes at the start of each top. What is the cause?
+ The capacitor in the probe is set to too large a value (the probe is overcompensated).
- The trigger level is too high.
~ Too high a level prevents triggering and the picture drifts or freezes, but it does not change the shape of the tops.
- The input is in AC coupling.
~ AC coupling causes a slow droop of the flat tops, not short spikes at the edges.
> When $C_1 > R_2C_2/R_1$, high frequencies (edges) get through with a larger ratio than the DC component; the edge overshoots and then settles (Task 1).

? A student calculates the true rise time: “$t_o = 0.35/200\,\mathrm{MHz} = 1.75\,\mathrm{ns}$; measured $t_m = 2.5\,\mathrm{ns}$; so $t_s = t_m - t_o = 0.75\,\mathrm{ns}$.” Which step is wrong?
- the calculation of $t_o$
~ $0.35/(200 \cdot 10^6\,\mathrm{Hz}) = 1.75\,\mathrm{ns}$ is correct.
- the reading $t_m$
~ The reading is given in the task and we do not change it.
+ the subtraction $t_m - t_o$
> Rise times add up in quadrature: $t_s = \sqrt{2.5^2 - 1.75^2}\,\mathrm{ns} \approx 1.79\,\mathrm{ns}$, not $0.75\,\mathrm{ns}$.

? A laboratory technician records the ripple of a power supply with $f_s = 50\,\mathrm{kS/s}$. In the spectrum he sees a strong line at $10\,\mathrm{kHz}$, but the manufacturer says that the switching power supply works at $60\,\mathrm{kHz}$. What is the most likely explanation?
- The power supply is faulty and works at a six times lower frequency.
~ Mirroring explains the line without any fault; before we conclude that there is a fault, we check the sampling condition.
+ The component at $60\,\mathrm{kHz}$ is above $f_s/2$ and is mirrored to $|60 - 50|\,\mathrm{kHz} = 10\,\mathrm{kHz}$.
- The frequency resolution is too low.
~ The resolution determines how close two lines can be for us still to separate them; it does not move a line from $60$ to $10\,\mathrm{kHz}$.
> At $f_s = 50\,\mathrm{kS/s}$ the display extends only to $25\,\mathrm{kHz}$; higher components appear at false frequencies. You have to sample faster or add a filter.

:::simboli
u | instantaneous voltage | u = k_y \cdot y | V
t | time | t = k_x \cdot x | s
k_y | vertical sensitivity | | V | per division
k_x | time base | | s | per division
y | vertical reading | | – | in divisions
x | horizontal reading | | – | in divisions
y_{pp} | peak-to-peak height | | – | in divisions
x_T | length of a period on the screen | | – | in divisions
x_{\Delta} | shift between the channels on the screen | | – | in divisions
T | period | T = \frac{1}{f} | s
f | frequency | f = \frac{1}{T} | Hz
U_{pp} | peak-to-peak voltage | | V
U_p | peak voltage | U_p = \frac{U_{pp}}{2} | V
U_{eff} | r.m.s. voltage | U_{eff} = \frac{U_p}{\sqrt{2}} | V | for a sine wave
U_1, U_2 | amplitudes of channels 1 and 2 | | V
R_1, C_1 | resistor and capacitor in the probe tip | R_1 C_1 = R_2 C_2 | Ω, F
R_2, C_2 | input resistance and capacitance | | Ω, F
B | bandwidth of the oscilloscope | | Hz | a fall of 3 dB
t_r | rise time | t_r \approx \frac{0.35}{B} | s | from 10 % to 90 %
t_o | rise time of the oscilloscope | t_o \approx \frac{0.35}{B} | s
t_s | true rise time of the signal | t_s = \sqrt{t_m^2 - t_o^2} | s
t_m | measured rise time | t_m = \sqrt{t_s^2 + t_o^2} | s
\tau | time constant | | s
\varphi | phase angle | \varphi = 360^\circ \cdot \frac{\Delta t}{T} | °
\Delta t | time shift between the channels | | s
I | current amplitude | I = \frac{U_2}{R_s} | A
R_s | sensing resistor | | Ω
Z | impedance | Z = \frac{U_1}{I} | Ω
R_c | resistance of the cell | | Ω
X_C | reactance of the capacitor | X_C = \frac{1}{2\pi f C} | Ω
C | capacitance of the cell | | F
f_s | sampling frequency | | Hz | samples per second
f_{max} | highest frequency in the signal | | Hz
f_m | frequency of the interference | | Hz
N | number of samples | | –
T_z | length of the acquisition window | T_z = \frac{N}{f_s} | s
\Delta f | frequency resolution | \Delta f = \frac{f_s}{N} | Hz
k | integer in mirroring | | –
:::
