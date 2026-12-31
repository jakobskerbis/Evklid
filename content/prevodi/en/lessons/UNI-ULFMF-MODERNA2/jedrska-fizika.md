---
izvirnik: 5845c3286421
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The helium nucleus ${}^4\mathrm{He}$ is made of two protons and two neutrons. The mass of a proton is $1.007276\,\mathrm{u}$ and the mass of a neutron is $1.008665\,\mathrm{u}$, which makes $4.031882\,\mathrm{u}$ altogether. The measured mass of the helium nucleus, however, is $4.001506\,\mathrm{u}$. The whole is **lighter** than its parts, by $0.030376\,\mathrm{u}$. Where has the mass gone?

It has not disappeared: when nucleons bind into a nucleus, energy is released, and by $E = mc^2$ it carries mass away with it. This **mass defect** is a measure of how tightly the nucleus is bound. It tells us why the Sun shines, why a nuclear reactor gets energy from uranium, and why some nuclei are unstable and decay. We use the decay of unstable nuclei every day: with phosphorus ${}^{32}\mathrm{P}$ we label DNA in molecular biology, with technetium ${}^{99\mathrm{m}}\mathrm{Tc}$ and fluorine ${}^{18}\mathrm{F}$ we image organs in nuclear medicine, and with carbon ${}^{14}\mathrm{C}$ we determine the age of organic remains. For all this we need four concepts: binding energy, the law of radioactive decay, half-life and activity.

## Razlaga

### Structure of the nucleus and units

The nucleus ${}^A_Z\mathrm{X}$ has $Z$ protons (the **atomic number**) and $N = A - Z$ neutrons; $A$ is the **nucleon (mass) number**. Nuclei with the same $Z$ and different $N$ are **isotopes**. The radius of a nucleus is approximately $r \approx r_0A^{1/3}$ with $r_0 \approx 1.2\,\mathrm{fm}$, so its volume is proportional to $A$ and the density of nuclear matter is approximately the same for all nuclei.

We measure masses in **atomic mass units**: $1\,\mathrm{u}$ is one twelfth of the mass of a ${}^{12}\mathrm{C}$ atom, $1\,\mathrm{u} = 1.660539 \cdot 10^{-27}\,\mathrm{kg}$. Energy in nuclear physics is measured in $\mathrm{MeV}$, and a mass of $1\,\mathrm{u}$ corresponds to the energy

$$E_u = (1\,\mathrm{u})\,c^2 = 931.494\,\mathrm{MeV}.$$

### Binding energy: what the data show

**Definition.** The **binding energy** of the nucleus ${}^A_Z\mathrm{X}$ is the energy we must supply to take the nucleus apart into individual protons and neutrons. It equals the mass defect multiplied by $c^2$:

$$W_v = \left[Z\,m(^1\mathrm{H}) + N\,m_n - m(^A\mathrm{X})\right]c^2.$$

The formula contains **atomic** masses (from tables), $m(^1\mathrm{H}) = 1.007825\,\mathrm{u}$ and $m_n = 1.008665\,\mathrm{u}$. We may insert atomic masses because the masses of the $Z$ electrons cancel on the two sides (we neglect the total binding energy of the electrons, from $13.6\,\mathrm{eV}$ for hydrogen to about $0.8\,\mathrm{MeV}$ for uranium: it is more than a thousand times smaller than $W_v$).

Let us calculate $W_v$ and the **binding energy per nucleon** $W_v/A$ for a few nuclei:

| nucleus | $W_v$ / MeV | $W_v/A$ / MeV |
|---|---|---|
| ${}^2\mathrm{H}$ | $2.22$ | $1.11$ |
| ${}^4\mathrm{He}$ | $28.30$ | $7.07$ |
| ${}^{12}\mathrm{C}$ | $92.16$ | $7.68$ |
| ${}^{56}\mathrm{Fe}$ | $492.3$ | $8.79$ |
| ${}^{238}\mathrm{U}$ | $1802$ | $7.57$ |

The mass defects from which the values were calculated are, in order, $0.002388$; $0.030377$; $0.098940$; $0.528463$ and $1.934202\,\mathrm{u}$.

What do you notice? The total binding energy grows with $A$, which is not surprising. But $W_v/A$ first rises steeply, reaches its largest value of about $8.8\,\mathrm{MeV}$ around $A \approx 56$ (iron, nickel), and then slowly falls. For most nuclei it lies between $7.5$ and $8.8\,\mathrm{MeV}$, almost constant.

Two rules follow from this pattern:

1. **Nuclear forces have a short range and they saturate.** If every nucleon attracted all the others, $W_v$ would grow as $A^2$ and $W_v/A$ as $A$. A constant $W_v/A$ means that a nucleon feels only its neighbours. For heavy nuclei $W_v/A$ falls, because all the protons repel one another with the long-range electrostatic force.
2. **Energy is released when nuclei move towards the peak of the curve.** In the **fusion** of light nuclei and in the **fission** of heavy ones, the sum of the binding energies of the products is larger than the sum of the binding energies of the initial nuclei. The difference is the energy released.

For a nuclear reaction or decay, the energy released is the **$Q$ value**: the difference between the masses before and after, times $c^2$,

$$Q = \left(\sum m_{before} - \sum m_{after}\right)c^2.$$

When $Q > 0$, energy is released (as kinetic energy of the products and gamma radiation).

:::premisli
The fission of ${}^{235}\mathrm{U}$ produces two nuclei with $A$ around $95$ and $140$, where $W_v/A$ is about $8.5\,\mathrm{MeV}$, while for uranium it is about $7.6\,\mathrm{MeV}$. Estimate how much energy is released in one fission.
---
The binding energy per nucleon increases by approximately $0.9\,\mathrm{MeV}$, and there are about $235$ nucleons, so approximately $235 \cdot 0.9 \approx 200\,\mathrm{MeV}$ is released. This is indeed the measured fission energy, some tens of millions of times more than in the burning of one molecule (a few $\mathrm{eV}$).
:::

### Radioactive decay

Unstable nuclei decay spontaneously. The main types:

| decay | process | $A$, $Z$ |
|---|---|---|
| $\alpha$ | emits ${}^4\mathrm{He}$ | $-4$, $-2$ |
| $\beta^-$ | $n \to p + e^- + \bar\nu_e$ | $0$, $+1$ |
| $\beta^+$ | $p \to n + e^+ + \nu_e$ | $0$, $-1$ |
| $\gamma$ | transition to a lower state | $0$, $0$ |

The capture of an electron from the atomic shell ($p + e^- \to n + \nu_e$) produces the same change as $\beta^+$.

We calculate the $Q$ value from the atomic masses of the parent ($X$) and daughter ($Y$) atoms. For $\beta^-$ and electron capture, $Q = [m(X) - m(Y)]c^2$, because the shell electrons balance out. For $\beta^+$ the daughter atom has one electron fewer, and a positron also leaves the nucleus, so $Q = [m(X) - m(Y) - 2m_e]c^2$ with $2m_ec^2 = 1.022\,\mathrm{MeV}$; $\beta^+$ decay is possible only if the atomic mass of the parent exceeds that of the daughter by more than $2m_e$.

Every decay conserves nucleon number and charge. The label “m” (${}^{99\mathrm{m}}\mathrm{Tc}$) denotes a metastable excited state, which decays by emitting a $\gamma$ ray.

The key experience: the decay of an individual nucleus is **random**. A nucleus has no “age”: the probability that it decays in the next second is the same, no matter how long it has already existed. This probability per unit time is called the **decay constant** $\lambda$.

**Theorem (law of radioactive decay).** If at time $t = 0$ a sample has $N_0$ undecayed nuclei of the same isotope with decay constant $\lambda$, the expected number of undecayed nuclei at time $t$ is

$$N(t) = N_0\,e^{-\lambda t}.$$

**Derivation.** In a short time $\mathrm{d}t$ each nucleus decays with probability $\lambda\,\mathrm{d}t$, so on average $N\lambda\,\mathrm{d}t$ nuclei decay: $\mathrm{d}N = -\lambda N\,\mathrm{d}t$. We separate the variables, $\mathrm{d}N/N = -\lambda\,\mathrm{d}t$, and integrate from $0$ to $t$: $\ln(N/N_0) = -\lambda t$. $\square$

The **half-life** $t_{1/2}$ is the time in which half of the nuclei decay. From $N_0/2 = N_0e^{-\lambda t_{1/2}}$ it follows that

$$t_{1/2} = \frac{\ln 2}{\lambda}.$$

We can write the law as $N = N_0 \cdot 2^{-t/t_{1/2}}$: after each half-life, half of what was there remains. The **mean lifetime** of a nucleus is $\tau = 1/\lambda = t_{1/2}/\ln 2 \approx 1.44\,t_{1/2}$.

:::premisli
After two half-lives a sample still has a quarter of its nuclei. How many will it have after three half-lives, and will everything have decayed after twice as long (four half-lives)?
---
After three half-lives one eighth remains, after four one sixteenth. The expected number of nuclei never falls to zero: each half-life halves the remainder, not the original amount. The linear reasoning “all of it in two halves” is wrong.
:::

### Activity

**Definition.** The **activity** $R$ of a sample (in some textbooks $A$) is the number of decays per unit time,

$$R = -\frac{\mathrm{d}N}{\mathrm{d}t} = \lambda N.$$

The unit is the **becquerel**, $1\,\mathrm{Bq} = 1$ decay per second. An older unit is the curie, $1\,\mathrm{Ci} = 3.7 \cdot 10^{10}\,\mathrm{Bq}$. Since $R$ is proportional to $N$, it falls according to the same law:

$$R(t) = R_0\,e^{-\lambda t}.$$

An important consequence follows from $R = \lambda N$: at equal activity, the isotope with the longer half-life has **more** nuclei. This is why ${}^{238}\mathrm{U}$, with $t_{1/2} \approx 4.5 \cdot 10^9$ years, is present in rocks in large quantities but has a small activity per gram, whereas ${}^{18}\mathrm{F}$, with $t_{1/2} \approx 110\,\mathrm{min}$, has an activity suitable for imaging in just a tenth of a nanogram.

Half-lives of isotopes you will often meet in medical physics, biology and dating:

| isotope | decay | $t_{1/2}$ | use |
|---|---|---|---|
| ${}^{18}\mathrm{F}$ | $\beta^+$ | $110\,\mathrm{min}$ | PET |
| ${}^{99\mathrm{m}}\mathrm{Tc}$ | $\gamma$ | $6.0\,\mathrm{h}$ | SPECT |
| ${}^{32}\mathrm{P}$ | $\beta^-$ | $14.3\,\mathrm{d}$ | DNA |
| ${}^{14}\mathrm{C}$ | $\beta^-$ | $5730$ years | dating |

## Rešeni primeri

### Example 1 (easier)

At 7.00 a nuclear medicine department prepares a solution of ${}^{99\mathrm{m}}\mathrm{Tc}$ with an activity of $800\,\mathrm{MBq}$. The half-life is $6.0\,\mathrm{h}$. What is the activity at 13.00 and at 16.00?

**Podatki:** $R_0 = 800\,\mathrm{MBq}$, $t_{1/2} = 6.0\,\mathrm{h}$, $t_1 = 6.0\,\mathrm{h}$, $t_2 = 9.0\,\mathrm{h}$
**Iščemo:** $R(t_1)$, $R(t_2)$

:::formula
$R(t) = R_0 \cdot 2^{-t/t_{1/2}}$
:::

**Rešitev:**

1. At 13.00 exactly one half-life has passed: $R = 800 \cdot 2^{-1}\,\mathrm{MBq} = 400\,\mathrm{MBq}$.
2. At 16.00, $9.0/6.0 = 1.5$ half-lives have passed: $R = 800 \cdot 2^{-1.5}\,\mathrm{MBq} \approx 800 \cdot 0.354\,\mathrm{MBq} \approx 283\,\mathrm{MBq}$.
3. Sense check: the value lies between $400\,\mathrm{MBq}$ (one half-life) and $200\,\mathrm{MBq}$ (two), but not in the middle ($300\,\mathrm{MBq}$), because activity falls exponentially, not linearly.
4. Answer: at 13.00 the activity is $400\,\mathrm{MBq}$, at 16.00 approximately $283\,\mathrm{MBq}$.

### Example 2

Calculate the binding energy and the binding energy per nucleon for ${}^{16}\mathrm{O}$ (atomic mass $15.994915\,\mathrm{u}$). Would energy be released or absorbed if one ${}^{16}\mathrm{O}$ nucleus formed from four ${}^4\mathrm{He}$ nuclei ($4.002603\,\mathrm{u}$)?

**Podatki:** $m(^{16}\mathrm{O}) = 15.994915\,\mathrm{u}$, $Z = 8$, $N = 8$, $m(^1\mathrm{H}) = 1.007825\,\mathrm{u}$, $m_n = 1.008665\,\mathrm{u}$, $m(^4\mathrm{He}) = 4.002603\,\mathrm{u}$, $E_u = 931.494\,\mathrm{MeV}$
**Iščemo:** $W_v$, $W_v/A$ for ${}^{16}\mathrm{O}$; $Q$ for $4\,{}^4\mathrm{He} \to {}^{16}\mathrm{O}$

:::formula
$W_v = \left[Z\,m(^1\mathrm{H}) + N\,m_n - m(^A\mathrm{X})\right]c^2$; $Q = \left(\sum m_{before} - \sum m_{after}\right)c^2$
:::

**Rešitev:**

1. Mass of the parts: $8 \cdot 1.007825 + 8 \cdot 1.008665 = 8.062600 + 8.069320 = 16.131920\,\mathrm{u}$.
2. Mass defect: $16.131920 - 15.994915 = 0.137005\,\mathrm{u}$.
3. Binding energy: $W_v = 0.137005 \cdot 931.494\,\mathrm{MeV} \approx 127.6\,\mathrm{MeV}$; per nucleon $127.6/16 \approx 7.98\,\mathrm{MeV}$.
4. The $Q$ value: $4 \cdot 4.002603 - 15.994915 = 0.015497\,\mathrm{u}$, so $Q \approx 0.015497 \cdot 931.494\,\mathrm{MeV} \approx 14.4\,\mathrm{MeV} > 0$.
5. Check with binding energies: $127.6 - 4 \cdot 28.30 = 14.4\,\mathrm{MeV}$. ✓ The electron masses cancel in both calculations.
6. Answer: ${}^{16}\mathrm{O}$ has $W_v \approx 127.6\,\mathrm{MeV}$ and $7.98\,\mathrm{MeV}$ per nucleon, which is more than helium ($7.07\,\mathrm{MeV}$). When oxygen forms from helium, about $14.4\,\mathrm{MeV}$ is released. In stars oxygen does not form all at once, but in steps: $3\,{}^4\mathrm{He} \to {}^{12}\mathrm{C}$, then ${}^{12}\mathrm{C} + {}^4\mathrm{He} \to {}^{16}\mathrm{O}$.

### Example 3 (harder)

A molecular biology laboratory buys a ${}^{32}\mathrm{P}$ solution with an activity of $37\,\mathrm{MBq}$ ($1\,\mathrm{mCi}$) on the reference date. The half-life is $14.27\,\mathrm{d}$, the atomic mass of ${}^{32}\mathrm{P}$ is $31.973907\,\mathrm{u}$ and that of ${}^{32}\mathrm{S}$ is $31.972071\,\mathrm{u}$. Calculate: (a) the decay constant in $\mathrm{s^{-1}}$, the number of nuclei and the mass of the phosphorus ${}^{32}\mathrm{P}$; (b) the activity after $30\,\mathrm{d}$; (c) how many days the waste must stand for the activity to fall below $10\,\mathrm{kBq}$; (d) the maximum energy that the electron can carry away in $\beta^-$ decay.

**Podatki:** $R_0 = 37\,\mathrm{MBq} = 3.7 \cdot 10^7\,\mathrm{Bq}$; $t_{1/2} = 14.27\,\mathrm{d}$; $m(^{32}\mathrm{P}) = 31.973907\,\mathrm{u}$; $m(^{32}\mathrm{S}) = 31.972071\,\mathrm{u}$; $1\,\mathrm{u} \approx 1.66054 \cdot 10^{-27}\,\mathrm{kg}$; $t = 30\,\mathrm{d}$, limit $R_m = 10\,\mathrm{kBq}$
**Iščemo:** $\lambda$, $N_0$, $m$; $R(30\,\mathrm{d})$; $t_m$; $Q$

:::formula
$\lambda = \dfrac{\ln 2}{t_{1/2}}$, $N = \dfrac{R}{\lambda}$, $R(t) = R_0\,e^{-\lambda t}$, $t_m = \dfrac{1}{\lambda}\ln\dfrac{R_0}{R_m}$, $Q = \left[m(^{32}\mathrm{P}) - m(^{32}\mathrm{S})\right]c^2$
:::

**Rešitev:**

1. (a) The half-life in seconds: $t_{1/2} = 14.27 \cdot 86\,400\,\mathrm{s} \approx 1.233 \cdot 10^6\,\mathrm{s}$, so $\lambda = 0.6931/1.233 \cdot 10^6\,\mathrm{s^{-1}} \approx 5.62 \cdot 10^{-7}\,\mathrm{s^{-1}}$.
2. Number of nuclei: $N_0 = R_0/\lambda = 3.7 \cdot 10^7/5.62 \cdot 10^{-7} \approx 6.58 \cdot 10^{13}$. The activity is in $\mathrm{s^{-1}}$, so $\lambda$ must also be in $\mathrm{s^{-1}}$.
3. Mass: $m = N_0 \cdot 31.97\,\mathrm{u} \approx 6.58 \cdot 10^{13} \cdot 31.97 \cdot 1.66054 \cdot 10^{-27}\,\mathrm{kg} \approx 3.49 \cdot 10^{-12}\,\mathrm{kg}$, that is about $3.5\,\mathrm{ng}$.
4. (b) $R = 37\,\mathrm{MBq} \cdot 2^{-30/14.27} \approx 37 \cdot 0.233\,\mathrm{MBq} \approx 8.6\,\mathrm{MBq}$.
5. (c) From $R_m = R_0 \cdot 2^{-t_m/t_{1/2}}$: $t_m = t_{1/2}\log_2(R_0/R_m) = 14.27\,\mathrm{d} \cdot \log_2 3700 \approx 14.27 \cdot 11.85\,\mathrm{d} \approx 169\,\mathrm{d}$.
6. (d) In $\beta^-$ decay the daughter atom has one more electron in its shell, which the atomic masses already take into account, so $Q = (31.973907 - 31.972071) \cdot 931.494\,\mathrm{MeV} \approx 0.001836 \cdot 931.494\,\mathrm{MeV} \approx 1.71\,\mathrm{MeV}$.
7. The energy is shared between the electron and the antineutrino (the recoil of the nucleus is negligible), so $1.71\,\mathrm{MeV}$ is the maximum energy of the electron; the average is about $0.7\,\mathrm{MeV}$, approximately $40\,\%$ of the maximum.
8. Answer: $\lambda \approx 5.62 \cdot 10^{-7}\,\mathrm{s^{-1}}$, $N_0 \approx 6.6 \cdot 10^{13}$ nuclei with a mass of only about $3.5\,\mathrm{ng}$; after $30\,\mathrm{d}$, $8.6\,\mathrm{MBq}$ remains, and it falls below $10\,\mathrm{kBq}$ after about $169$ days (almost $12$ half-lives); the electrons have at most $1.71\,\mathrm{MeV}$, so for shielding we use Perspex and not lead, in which bremsstrahlung would be produced.

### Example 4: your turn

A wooden artefact from an archaeological excavation has, per gram of carbon, only $30\,\%$ of the ${}^{14}\mathrm{C}$ activity found in the wood of living trees. The half-life is $5730$ years. How old is the artefact?

**Podatki:** $R/R_0 = 0.30$, $t_{1/2} = 5730$ years
**Iščemo:** the age $t$

:::formula
$\lambda = \dfrac{\ln 2}{t_{1/2}}$, $t = \dfrac{1}{\lambda}\ln\dfrac{R_0}{R}$
:::

**Rešitev:**

1. Decay constant: $\lambda = 0.6931/5730$ per year $\approx 1.210 \cdot 10^{-4}$ per year.
2. A living organism exchanges carbon with the atmosphere, so it has a constant ratio ${}^{14}\mathrm{C}/{}^{12}\mathrm{C}$; after death ${}^{14}\mathrm{C}$ only decays.
3. Your turn: calculate $t$ and check whether it lies between one and two half-lives.

:::premisli
How many years old is the artefact?
---
$t = \ln(1/0.30)/1.210 \cdot 10^{-4}$ years $\approx 1.204/1.210 \cdot 10^{-4}$ years $\approx 9950$ years. Two half-lives would give $25\,\%$, one $50\,\%$; $30\,\%$ is slightly above $25\,\%$, so the age is slightly less than $2 \cdot 5730 = 11\,460$ years. ✓
:::

## Pogoste napake

- **Linear decay.** “Half in one half-life, all of it in two.” Decay is exponential: after two half-lives a quarter remains.
- **Units of $\lambda$.** Activity in $\mathrm{Bq}$ is per second; if you calculate $\lambda$ from a half-life in days, $N = R/\lambda$ is wrong by a factor of $86\,400$.
- **Activity as an amount of substance.** A large activity does not mean many nuclei: at equal activity, a short-lived isotope has far fewer nuclei ($N = R/\lambda$).
- **The proton mass instead of the hydrogen atom.** If in $W_v$ you take the atomic mass of the nucleus $X$ and the mass of the proton, the electrons do not cancel. Use atomic masses consistently: $m(^1\mathrm{H})$ and $m(^A\mathrm{X})$.
- **Largest binding energy = heaviest nucleus.** The total $W_v$ does grow with $A$, but stability is measured by $W_v/A$, which peaks at iron and nickel.

## Povzetek

- The nucleus ${}^A_Z\mathrm{X}$: $Z$ protons, $N = A - Z$ neutrons; $1\,\mathrm{u}\,c^2 = 931.494\,\mathrm{MeV}$.
- Binding energy $W_v = [Z\,m(^1\mathrm{H}) + N\,m_n - m(^A\mathrm{X})]c^2$; $W_v/A$ peaks at about $8.8\,\mathrm{MeV}$ for $A \approx 56$.
- The fusion of light nuclei and the fission of heavy ones release energy; $Q = (\sum m_{before} - \sum m_{after})c^2$.
- The decays $\alpha$, $\beta^\pm$, $\gamma$ conserve $A$ and charge.
- Decay law $N = N_0e^{-\lambda t}$; $t_{1/2} = \ln 2/\lambda$, $\tau = 1/\lambda$.
- Activity $R = \lambda N = R_0e^{-\lambda t}$, unit $\mathrm{Bq}$.

## Za izpit

You should be able to state:

- the definition of binding energy and why we may use atomic masses in the formula;
- the shape of the $W_v/A$ curve and what it implies for nuclear forces, fusion and fission;
- the derivation of the law of radioactive decay from $\mathrm{d}N = -\lambda N\,\mathrm{d}t$ and the relations $t_{1/2} = \ln 2/\lambda$, $\tau = 1/\lambda$;
- the definition of activity, its unit and the relation $R = \lambda N$;
- the types of decay with their conservation laws, and how to calculate the $Q$ value.

### Task 1

A technetium generator contains ${}^{99}\mathrm{Mo}$ ($t_{1/2{,}1} = 65.94\,\mathrm{h}$), which decays into ${}^{99\mathrm{m}}\mathrm{Tc}$ ($t_{1/2{,}2} = 6.01\,\mathrm{h}$). At $t = 0$ the technetium is eluted (none is left), and the activity of the molybdenum is $10.0\,\mathrm{GBq}$. Assume that every decay of ${}^{99}\mathrm{Mo}$ gives ${}^{99\mathrm{m}}\mathrm{Tc}$ (in reality about $88\,\%$). (a) Derive the technetium activity $R_2(t)$. (b) When is it largest, and what is its value then? (c) What is the ratio $R_2/R_1$ after $24\,\mathrm{h}$ and after $72\,\mathrm{h}$, which value does it approach, and why?

**Rešitev:**

1. (a) The equations: $\dot N_1 = -\lambda_1N_1$, $\dot N_2 = \lambda_1N_1 - \lambda_2N_2$ (technetium is produced from molybdenum and itself decays).
2. The first gives $N_1 = N_{10}e^{-\lambda_1t}$. We solve the second with the ansatz $N_2 = C\,(e^{-\lambda_1t} - e^{-\lambda_2t})$, which satisfies $N_2(0) = 0$; substitution gives $C = \lambda_1N_{10}/(\lambda_2 - \lambda_1)$.
3. With $R_2 = \lambda_2N_2$ and $R_{10} = \lambda_1N_{10}$: $R_2(t) = R_{10}\dfrac{\lambda_2}{\lambda_2 - \lambda_1}\left(e^{-\lambda_1t} - e^{-\lambda_2t}\right)$.
4. The constants: $\lambda_1 = 0.6931/65.94\,\mathrm{h^{-1}} \approx 0.01051\,\mathrm{h^{-1}}$, $\lambda_2 = 0.6931/6.01\,\mathrm{h^{-1}} \approx 0.1153\,\mathrm{h^{-1}}$.
5. (b) Maximum: $\mathrm{d}R_2/\mathrm{d}t = 0$ gives $\lambda_1e^{-\lambda_1t} = \lambda_2e^{-\lambda_2t}$, so $t_{max} = \ln(\lambda_2/\lambda_1)/(\lambda_2 - \lambda_1) \approx \ln 10.97/0.1048\,\mathrm{h} \approx 22.9\,\mathrm{h}$.
6. $R_2(t_{max}) \approx 10.0 \cdot 1.100 \cdot (e^{-0.2402} - e^{-2.636})\,\mathrm{GBq} \approx 10.0 \cdot 1.100 \cdot (0.7865 - 0.0716)\,\mathrm{GBq} \approx 7.86\,\mathrm{GBq}$.
7. (c) After $24\,\mathrm{h}$: $R_1 = 10.0\,e^{-0.2523}\,\mathrm{GBq} \approx 7.77\,\mathrm{GBq}$ and $R_2 \approx 7.86\,\mathrm{GBq}$, ratio $\approx 1.01$: we are just past the maximum, at which $R_2 = R_1$ (from $\lambda_1N_1 = \lambda_2N_2$). After $72\,\mathrm{h}$: $R_1 \approx 4.69\,\mathrm{GBq}$, $R_2 \approx 5.16\,\mathrm{GBq}$, ratio $\approx 1.10$.
8. In general, $R_2/R_1 = \frac{\lambda_2}{\lambda_2 - \lambda_1}\left(1 - e^{-(\lambda_2 - \lambda_1)t}\right)$. Since $\lambda_2 > \lambda_1$, after a few half-lives of technetium the term $e^{-(\lambda_2 - \lambda_1)t}$ vanishes and what remains is $R_2/R_1 = \lambda_2/(\lambda_2 - \lambda_1) \approx 1.10$: **transient equilibrium**, in which technetium “follows” molybdenum.
9. Answer: $R_2(t) = R_{10}\frac{\lambda_2}{\lambda_2 - \lambda_1}(e^{-\lambda_1t} - e^{-\lambda_2t})$; the largest activity is about $7.9\,\mathrm{GBq}$ after approximately $23\,\mathrm{h}$, which is why hospitals elute the generator once a day.

### Task 2

State precisely the assumptions from which the law of radioactive decay follows, and derive it. Prove that the mean lifetime of a nucleus is $\tau = 1/\lambda$, and show that $\tau = t_{1/2}/\ln 2$. Justify whether the half-life changes if we heat the sample or divide it in half.

**Rešitev:**

1. Assumptions: nuclei decay independently of one another; the probability of decay in the interval $\mathrm{d}t$ is $\lambda\,\mathrm{d}t$, the same for all nuclei and independent of how long they have existed.
2. Derivation: $\mathrm{d}N = -\lambda N\,\mathrm{d}t$, $\int_{N_0}^{N}\mathrm{d}N'/N' = -\lambda\int_0^t\mathrm{d}t'$, so $N = N_0e^{-\lambda t}$.
3. Lifetime: in the interval $[t, t + \mathrm{d}t]$, $\lambda N_0e^{-\lambda t}\,\mathrm{d}t$ nuclei decay, each of which has lived for $t$. The mean: $\tau = \frac{1}{N_0}\int_0^\infty t\,\lambda N_0e^{-\lambda t}\,\mathrm{d}t = \lambda\int_0^\infty te^{-\lambda t}\,\mathrm{d}t = \lambda \cdot \frac{1}{\lambda^2} = \frac{1}{\lambda}$ (integration by parts).
4. From $t_{1/2} = \ln 2/\lambda$ it follows that $\tau = t_{1/2}/\ln 2 \approx 1.44\,t_{1/2}$.
5. Heating: $\lambda$ is determined by nuclear processes with energies of $\mathrm{MeV}$, while thermal energies are only about $0.03\,\mathrm{eV}$, so $t_{1/2}$ does not change. The only measurable exception is electron capture: the electron density at the nucleus depends on the chemical bond, so $t_{1/2}$, for example for ${}^7\mathrm{Be}$, differs between compounds by less than $1\,\%$.
6. Division: $\lambda$ is a property of the nucleus, not of the sample; each half has the same $t_{1/2}$ and half the activity.

### Task 3

Radium ${}^{226}\mathrm{Ra}$ ($226.025410\,\mathrm{u}$) decays by $\alpha$ decay into radon. Write the decay equation, and calculate the $Q$ value ($m(^{222}\mathrm{Rn}) = 222.017578\,\mathrm{u}$, $m(^4\mathrm{He}) = 4.002603\,\mathrm{u}$) and the kinetic energy of the $\alpha$ particle if the radium is at rest before the decay.

**Rešitev:**

1. Equation: ${}^{226}_{88}\mathrm{Ra} \to {}^{222}_{86}\mathrm{Rn} + {}^4_2\mathrm{He}$; $226 = 222 + 4$, $88 = 86 + 2$. ✓
2. $Q = (226.025410 - 222.017578 - 4.002603) \cdot 931.494\,\mathrm{MeV} \approx 0.005229 \cdot 931.494\,\mathrm{MeV} \approx 4.87\,\mathrm{MeV}$.
3. Momentum is conserved: $p_\alpha = p_{Rn}$. Since $W_k = p^2/(2m)$, the energy is shared in inverse proportion to the masses: $W_\alpha = Q\,\dfrac{m_{Rn}}{m_{Rn} + m_\alpha}$.
4. $W_\alpha \approx 4.87 \cdot 222.0/226.0\,\mathrm{MeV} \approx 4.78\,\mathrm{MeV}$; the radon nucleus carries away the rest, about $0.09\,\mathrm{MeV}$.
5. Answer: $Q \approx 4.87\,\mathrm{MeV}$, the $\alpha$ particle has $4.78\,\mathrm{MeV}$. Since the decay has two products, all $\alpha$ particles from this transition have the same energy: the $\alpha$ spectrum is a line spectrum, while the $\beta$ spectrum is continuous (because of a third particle, the neutrino).

## Drugače: Korak za korakom s številkami

How many ${}^{18}\mathrm{F}$ nuclei are there in a PET dose with an activity of $370\,\mathrm{MBq}$, and what is their mass? $t_{1/2} = 109.8\,\mathrm{min}$, atomic mass $18.0\,\mathrm{u}$.

1. **Half-life in seconds:** $109.8 \cdot 60\,\mathrm{s} = 6588\,\mathrm{s}$.
2. **Decay constant:** $\lambda = 0.6931/6588\,\mathrm{s^{-1}} \approx 1.052 \cdot 10^{-4}\,\mathrm{s^{-1}}$.
3. **Number of nuclei:** $N = R/\lambda = 3.7 \cdot 10^8/1.052 \cdot 10^{-4} \approx 3.52 \cdot 10^{12}$.
4. **Mass:** $m = 3.52 \cdot 10^{12} \cdot 18.0 \cdot 1.66054 \cdot 10^{-27}\,\mathrm{kg} \approx 1.05 \cdot 10^{-13}\,\mathrm{kg}$, about $0.1\,\mathrm{ng}$.
5. **After two hours of transport:** $R = 370 \cdot 2^{-120/109.8}\,\mathrm{MBq} \approx 370 \cdot 0.4688\,\mathrm{MBq} \approx 173\,\mathrm{MBq}$. This is why cyclotrons for PET are located close to hospitals.

## Drugače: Bolj natančno

**The liquid-drop model and the semi-empirical mass formula.** The pattern in the table of binding energies is described by Weizsäcker's formula, which treats the nucleus as a drop of incompressible liquid:

$$W_v = a_vA - a_sA^{2/3} - a_c\frac{Z(Z-1)}{A^{1/3}} - a_a\frac{(A - 2Z)^2}{A} + \delta.$$

The terms represent volume binding (saturation of the forces, $\propto A$), the weaker binding of nucleons at the surface ($\propto A^{2/3}$), the electrostatic repulsion of the protons, the asymmetry between the numbers of protons and neutrons (the Pauli principle) and the pairing term $\delta$ (even-even nuclei are more tightly bound). With constants fitted to measurements ($a_v \approx 15.8\,\mathrm{MeV}$, $a_s \approx 18.3\,\mathrm{MeV}$, $a_c \approx 0.71\,\mathrm{MeV}$, $a_a \approx 23.2\,\mathrm{MeV}$), it predicts $W_v$ of heavier nuclei to approximately $1\,\%$ and explains why stable heavy nuclei have more neutrons than protons.

**Counting statistics.** The number of decays that a detector counts in time $t$ follows a Poisson distribution: for an expected value $\bar n$ the standard deviation is $\sqrt{\bar n}$. For $10\,000$ counts the relative uncertainty is $1\,\%$, for $100$ counts $10\,\%$. The decay law holds for the expected value; when the number of nuclei is small, the deviations are large.

**Successive decays.** For the chain $1 \to 2 \to 3$ the general solution (the Bateman equations) leads to three cases: $\lambda_1 \ll \lambda_2$ (secular equilibrium, $R_2 = R_1$, e.g. radium and radon), $\lambda_1 < \lambda_2$ (transient equilibrium, the technetium generator) and $\lambda_1 > \lambda_2$ (no equilibrium).

## Drugače: Uporaba v stroki

**Nuclear medicine.** In PET the patient is given a glucose-like molecule containing ${}^{18}\mathrm{F}$. The positron from $\beta^+$ decay annihilates with an electron after less than a millimetre in the tissue, producing two $\gamma$ rays with an energy of $511\,\mathrm{keV}$ each, which fly off in opposite directions; from the pairs of hits, detectors around the patient reconstruct where the sugar has accumulated (tumours, brain, heart). In scintigraphy and SPECT, ${}^{99\mathrm{m}}\mathrm{Tc}$ emits $\gamma$ rays with an energy of $140\,\mathrm{keV}$, which escape from the body easily; the half-life of $6\,\mathrm{h}$ is long enough for the examination and short enough that the patient does not stay radioactive for long. Doses are always recalculated to the time of administration with the decay law.

**Dosimetry and radiation protection.** Activity tells us how many decays occur, not how much damage they do. For the effect on tissue we measure the absorbed dose in grays ($1\,\mathrm{Gy} = 1\,\mathrm{J/kg}$), and for the risk the effective dose in sieverts, which takes into account the type of radiation and the sensitivity of the organs. Protection makes use of distance, time and shielding: Perspex for $\beta$ radiation, lead or concrete for $\gamma$, and materials containing hydrogen for neutrons.

**Energy production.** The fission of one ${}^{235}\mathrm{U}$ nucleus releases about $200\,\mathrm{MeV}$; the complete fission of $1\,\mathrm{g}$ of uranium ${}^{235}\mathrm{U}$ would give about $8 \cdot 10^{10}\,\mathrm{J}$, approximately as much as burning a few tonnes of coal. Nuclear power stations convert part of this energy into electrical energy; spent fuel contains fission products with various half-lives, so its activity falls quickly in the first years, while the long-lived isotopes require long-term storage.

**Dating and analysis.** Radiocarbon dating with ${}^{14}\mathrm{C}$ reaches back to about $50\,000$ years; today decays are not counted, but the ${}^{14}\mathrm{C}$ atoms are counted directly with a mass spectrometer, which requires milligrams of sample instead of grams. For rocks, long-lived isotopes are used (potassium–argon, uranium–lead). In neutron activation analysis, a sample is irradiated with neutrons, and trace elements are determined from the energies and half-lives of the isotopes produced.

## Preveri se

? Which statement about the binding energy per nucleon is correct?
- It is largest for uranium, because uranium has the most nucleons.
~ A heavy nucleus does have the largest total binding energy, but per nucleon it is smaller for uranium ($7.6\,\mathrm{MeV}$) than for iron.
+ It is largest around iron and nickel, so the fusion of light nuclei and the fission of heavy ones release energy.
- It is exactly the same for all nuclei, because nuclear forces saturate.
~ Saturation explains why $W_v/A$ is almost constant, not exactly the same: for light nuclei it is smaller (surface), and for heavy ones it is reduced by electrostatic repulsion.
> The $W_v/A$ curve has a peak of about $8.8\,\mathrm{MeV}$ at $A \approx 56$. A move towards the peak (fusion from the left, fission from the right) increases the binding energy and releases it.

? A sample has an activity of $1000\,\mathrm{Bq}$. What is its activity after three half-lives?
- $0\,\mathrm{Bq}$
~ Decay is not linear; after each half-life half of the remainder is left, never zero.
- $333\,\mathrm{Bq}$
~ You divided the activity by the number of half-lives. The correct way is to halve it three times: $2^{-3}$.
+ $125\,\mathrm{Bq}$
> $R = 1000 \cdot 2^{-3}\,\mathrm{Bq} = 125\,\mathrm{Bq}$.

? Where is the error in the solution? “The activity of ${}^{32}\mathrm{P}$ is $37\,\mathrm{MBq}$, $t_{1/2} = 14.27\,\mathrm{d}$. (1) $\lambda = \ln 2/14.27 \approx 0.0486$. (2) $N = R/\lambda = 3.7 \cdot 10^7/0.0486 \approx 7.6 \cdot 10^8$ nuclei. (3) The mass is $7.6 \cdot 10^8 \cdot 32\,\mathrm{u}$.”
- in step 1
~ $\ln 2/14.27 \approx 0.0486$ is correct, but in units of $\mathrm{d^{-1}}$, which becomes a problem in the next step.
+ in step 2
- in step 3
~ If $N$ were correct, the mass would indeed be $N \cdot 32\,\mathrm{u}$. The error is earlier.
> The activity is in decays per second, but $\lambda$ is per day. Correctly, $\lambda \approx 5.62 \cdot 10^{-7}\,\mathrm{s^{-1}}$ and $N \approx 6.6 \cdot 10^{13}$: the number was too small by a factor of $86\,400$.

? Samples of ${}^{18}\mathrm{F}$ ($t_{1/2} = 110\,\mathrm{min}$) and ${}^{32}\mathrm{P}$ ($t_{1/2} = 14.3\,\mathrm{d}$) have the same activity. Which has more nuclei?
- Both have the same number, because they have the same activity.
~ Activity is $\lambda N$; with different $\lambda$, the same activity means a different $N$.
- ${}^{18}\mathrm{F}$, because it decays faster.
~ Each individual nucleus decays faster, so fewer nuclei are enough for the same number of decays per second.
+ ${}^{32}\mathrm{P}$, approximately $190$ times more.
> $N = R/\lambda = R\,t_{1/2}/\ln 2$. The ratio of the half-lives is $14.3 \cdot 1440/110 \approx 190$, so phosphorus has about $190$ times more nuclei.

? The laboratory rules say that short-lived radioactive waste may go into ordinary waste only after “ten half-lives”. To what fraction does the activity fall in this time?
- to one tenth
~ That would be true if the activity fell linearly to zero in ten steps. Each half-life halves it.
+ to approximately one thousandth ($2^{-10} \approx 1/1024$)
- to zero, because everything decays after ten half-lives
~ Exponential decay never reaches zero; $2^{-10}$ of the initial activity remains.
> After ten half-lives, $2^{-10} = 1/1024$ of the initial activity remains, that is approximately $0.1\,\%$. For ${}^{32}\mathrm{P}$ this means almost five months of storage.

:::simboli
A | nucleon (mass) number | A = Z + N | –
Z | atomic (proton) number | | –
N | number of neutrons or of undecayed nuclei | | – | the meaning depends on the section
r | radius of the nucleus | r \approx r_0A^{1/3} | fm
r_0 | nuclear radius constant | | fm | about 1.2 fm
E_u | energy corresponding to a mass of 1 u | E_u = (1\,\mathrm{u})\,c^2 | MeV | 931.494 MeV
c | speed of light | | m/s
W_v | binding energy of the nucleus | W_v = \left[Z\,m(^1\mathrm{H}) + N\,m_n - m(^A\mathrm{X})\right]c^2 | MeV
m_n | mass of the neutron | | u
Q | energy released in the reaction | Q = \left(\sum m_{before} - \sum m_{after}\right)c^2 | MeV
m_{before} | mass of the particles before the reaction | | u
m_{after} | mass of the particles after the reaction | | u
N_0 | initial number of nuclei | | –
\lambda | decay constant | \lambda = \frac{\ln 2}{t_{1/2}} | s^{-1}
t | time | | s
e | base of the natural logarithm | | – | e ≈ 2{,}718
t_{1/2} | half-life | t_{1/2} = \frac{\ln 2}{\lambda} | s
\tau | mean lifetime | \tau = \frac{1}{\lambda} | s
R | activity | R = \lambda N | Bq
R_0 | initial activity | | Bq
R_m | limiting activity | | Bq
t_m | time for the activity to fall to the limit | t_m = \frac{1}{\lambda}\ln\frac{R_0}{R_m} | d
m | mass of the sample | | kg
a_v, a_s, a_c, a_a | constants of the mass formula | | MeV
\delta | pairing term | | MeV
:::
