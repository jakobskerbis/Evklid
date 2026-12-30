---
avtor: AI
stanje: osnutek
---

- Celoštevilski program
  - linearni program s celimi spremenljivkami
  - binaren: $x_j \in \{0, 1\}$, da ali ne
  - mešan: cele so le nekatere spremenljivke
- Linearna sprostitev
  - izpustimo zahtevo po celih številih
  - maksimum: $z^* \le \bar z$, minimum: $\bar C \le C^*$
  - zaokrožena rešitev je lahko nedopustna
- Vejitev
  - $x_j \le \lfloor v \rfloor$ ali $x_j \ge \lfloor v \rfloor + 1$
  - nobena cela rešitev se ne izgubi
- Zapiranje vozlišč
  - sprostitev je nedopustna
  - optimum sprostitve je celoštevilski
  - meja ni boljša od rekorda
- Konec in jamstvo
  - ni več odprtih vozlišč
  - omejene cele spremenljivke: končno drevo
  - vrzel $g = \frac{z_m - z_r}{z_r}$
- Modeliranje odločitev
  - zagon: strošek $Fu$, pogoj $x \le Mu$
  - največ ena izbira: $u + v \le 1$
  - tesnejše omejitve dajo boljšo mejo
