---
avtor: AI
stanje: osnutek
---

- Kompleksna amplituda
  - $x(t) = \operatorname{Re}(X\mathrm e^{\mathrm j\omega t})$
  - odvod po času je množenje z $\mathrm j\omega$
  - pozitivna faza pomeni prehitevanje
- Impedanca
  - $Z_R = R$, $Z_L = \mathrm j\omega L$, $Z_C = \frac{1}{\mathrm j\omega C}$
  - pravila za upore veljajo tudi tu
- Filter RC
  - nizkoprepustni $H = \frac{1}{1 + \mathrm j\omega RC}$
  - mejna frekvenca $\omega_m = \frac{1}{RC}$, tam $|H| = \frac{1}{\sqrt 2}$
- Obremenitev
  - naslednja stopnja spremeni prejšnjo
  - dva enaka filtra: pri $\omega RC = 1$ tretjina namesto polovice
- Zaporedna resonanca
  - $\omega_0 = \frac{1}{\sqrt{LC}}$
  - širina $\Delta\omega = \frac{\omega_0}{Q} = \frac{R}{L}$
- Širina in čas
  - $\Delta\omega\,\tau_E = 1$, $\tau_E$ je čas pojemanja energije
  - ozek pas pomeni dolgo zvonjenje
- Povprečna moč
  - $\bar P = \frac{1}{2}\operatorname{Re}(UI^*)$
