---
avtor: AI
stanje: osnutek
---

- Frekvenčni odziv
  - vstavimo $s = \mathrm{j}\omega$, kjer je $\omega = 2\pi f$
  - sinus ostane sinus z isto frekvenco
  - pogoj: vsi poli imajo negativen realni del
- Bodejev diagram
  - amplituda $20\log_{10}|G|$ v dB, faza v stopinjah
  - zaporedna vezava: grafi se seštejejo
- Prvi red
  - prelom pri $1/T$: $-3\,\mathrm{dB}$ in $-45^\circ$
  - nato $-20\,\mathrm{dB}$ na dekado
  - pasovna širina je $1/T$
- Resonanca
  - vrh pri $\zeta < 1/\sqrt{2}$
  - $M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}}$
- Nyquistov diagram
  - krivulja $G(\mathrm{j}\omega)$ v kompleksni ravnini
  - prvi red: polkrog s polmerom $K/2$
- Nyquistov kriterij
  - odprta zanka stabilna: krivulja ne obkroži $-1$ in ne gre skoznjo
  - velja tudi pri mrtvem času
- Rezervi stabilnosti
  - fazna pri $|L| = 1$, amplitudna pri $-180^\circ$
  - največja zakasnitev je $\varphi_m/\omega_c$, kot v radianih
