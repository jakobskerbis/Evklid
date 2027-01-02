---
avtor: AI
stanje: osnutek
---

- Spoj p-n
  - osiromašena plast brez gibljivih nosilcev
  - $U_0 = \frac{k_BT}{e_0}\ln\frac{N_AN_D}{n_i^2}$
  - voltmeter vgrajene napetosti ne pokaže
- Shockleyjeva enačba
  - $I = I_s\left(\mathrm e^{U/U_T} - 1\right)$, $U_T = \frac{k_BT}{e_0}$
  - desetkrat večji tok: $59\,\mathrm{mV}$ več
  - $I_s$ je sorazmeren z $n_i^2$
- Majhen signal
  - $r_d \approx \frac{U_T}{I}$, pri $1\,\mathrm{mA}$ približno $26\,\Omega$
  - napaka: $U/I$ namesto naklona
- Usmernik
  - mostič: dva padca po $0{,}7\,\mathrm V$
  - valovitost $\Delta U \approx \frac{I_b}{2fC}$
- Zenerjeva dioda
  - dela v preboju, tok omeji upor
  - spremembe zmanjša delilnik $\frac{r_Z}{R + r_Z}$
- Meritve z diodo
  - temperatura: približno $-2\,\mathrm{mV/K}$ pri stalnem toku
  - naklon $\ln I$ proti $U$ da $k_B$
