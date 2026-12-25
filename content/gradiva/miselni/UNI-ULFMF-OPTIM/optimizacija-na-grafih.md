---
avtor: AI
stanje: osnutek
---

- Uteženo omrežje
  - utež $w(e)$: dolžina, cena ali čas
  - $d(s, v)$: dolžina najkrajše poti
- Najkrajše poti
  - Dijkstra: fiksiraj najmanjši $D$, sprosti povezave
  - pogoj: nenegativne uteži
  - Bellman–Ford: $n - 1$ krogov, zazna negativni cikel
- Najcenejše vpeto drevo
  - $n - 1$ povezav, najmanjša skupna cena
  - Kruskal ureja povezave, Prim širi drevo
  - napaka: poti v drevesu niso nujno najkrajše
- Prerezna lastnost
  - najlažja povezava čez prerez je varna
  - dokaz: zamenjava $T - f + e$
- Pretok
  - $0 \le f(e) \le c(e)$, ohranitev v vozliščih
  - povečujoča pot v rezidualnem omrežju
  - povezava nazaj prekliče pretok
- Najmanjši prerez
  - štejemo le povezave iz $S$ ven
  - $\max |f| = \min c(S)$
  - cele kapacitete dajo celoštevilski pretok
