---
avtor: AI
stanje: osnutek
---

- Tri osnovne enačbe
  - toplotna ali difuzijska: $u_t = au_{xx}$
  - valovna: $u_{tt} = c^2u_{xx}$
  - Laplaceova, stacionarno stanje: $u_{xx} + u_{yy} = 0$
- Tip enačbe
  - odloča predznak $B^2 - AC$
  - valovna hiperbolična, toplotna parabolična, Laplaceova eliptična
- Začetni in robni pogoji
  - Dirichlet: vrednost, Neumann: tok, Robin: kombinacija
  - valovna enačba potrebuje dva začetna pogoja
- Dobro postavljena naloga
  - obstoj, enoličnost, zvezna odvisnost od podatkov
  - toplota nazaj v času je slabo postavljena
- Separacija spremenljivk
  - nastavek $u = X(x)T(t)$, robova določita $k_n$
  - začetni profil da koeficiente Fourierove vrste
  - nehomogen rob: najprej odštej stacionarno rešitev
- D'Alembertova rešitev
  - val v levo in val v desno, hitrost $c$
  - zaprt ventil: tlačni skok $\rho cv_0$
- Princip maksimuma
  - največja vrednost je na začetku ali na robu
  - od tod enoličnost za toplotno in Laplaceovo enačbo
