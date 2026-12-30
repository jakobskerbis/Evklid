# Blokade

> [!info] Samodejna stran, ne urejaj je ročno
> Kaj ustavlja delo in napake P0/P1, ki ustavijo pilot. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `1fa0f7a0f7`. Vsebina nazadnje spremenjena: 2026-12-30 07:22 UTC.

## Niti

- [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md): 2026-12-30 05:09Z: vrsta združitev: pred njo #1697 in #1695
- [Naredi skener zanesljiv](niti/naredi-skener-zanesljiv.md): 2026-12-30 05:09Z: čaka združitev #1697
- [Popravi nezanesljive teste v CI](niti/popravi-nezanesljive-teste-v-ci.md): 2026-12-30 05:09Z: vrsta združitev: pred njo #1697, #1695, #1703
- [Priklopi ChatGPT-jevo jedro k sodbi SymPy](niti/priklopi-chatgpt-jevo-jedro-k-sodbi-sympy.md): 2026-12-30 05:09Z: dnevna meja porabe

## Odprte napake P0 in P1

- **AUDIT-001** (P1, PRIPRAVLJENO ZA PONOVNI PREGLED): »Preverjeno« ob nepopolni množici rešitev (numerična rezerva; sistemi z več rešitvami tudi s SymPy). #935 združen; ponovni pregled 25. 11.: brez SymPy še koren nad 10⁶ (`(x−2)(x−2000000)=0`): j 25. …
- **AUDIT-042** (P1, PRIPRAVLJENO ZA PONOVNI PREGLED): Preverjanje v klepetu (`live-check.js`) in sodba koraka (`sodba-koraka.js`) bereta števila drugače kot kalkulatorja
- **AUDIT-058** (P1, PRIPRAVLJENO ZA PONOVNI PREGLED): Pretvorbe enot s predponami se ne preverijo – napake ×10 z enotami nikoli ujete (72 km/h = 200 m/s)
- **AUDIT-092** (P1, PRIPRAVLJENO ZA PONOVNI PREGLED): `server/sodba-koraka.js` ne poda sodbe, ko je preverjena množica rešitev prazna: `x^6 = −64` → presolve ∅, `stepVerdict` za »x = 2«, »x = ±2«, »x = −2« vrne null, zato napačno rešitev presoja samo …
- **AUDIT-105** (P1, PRIPRAVLJENO ZA PONOVNI PREGLED): Mešano število v NALOGI se bere kot zmnožek (`1\\frac{1}{2}` → `1·(1/2)`, »2 1/2« → `2·(1/2)`), zato pravilen odgovor dobi sodbo WRONG in napačen CORRECT. Inštruktor (`presolve` + `stepVerdict`): 13 …
- **AUDIT-237** (P1, PRIPRAVLJENO ZA PONOVNI PREGLED): `claimNote` (`server/live-check.js:1484`) dopušča odstopanje ±1 v zadnji prikazani števki, zato lahko za eno enoto napačna zaokrožitev dobi oceno »pravilno«. Dopolnitev 21. 12. (ponovljeno na …
- **AUDIT-271** (P1, PRIPRAVLJENO ZA PONOVNI PREGLED): Neenačba 1/(x−1)² > 4 dobi odgovor »ni rešitve«, 1/(x−1)² > 0 pa »vsa števila«. 1/(x-1)^2>4 → ∅ (prav: (1/2;1)∪(1;3/2)); 1/x^2>4 in 4/x^2>1 → ∅; 1/x^2>=1 → {−1}∪{1} (prav: [−1;0)∪(0;1]); 1/x^2>0 → ∅ …
- **AUDIT-337** (P1, PRIPRAVLJENO ZA PONOVNI PREGLED): Deljenje z decimalnim številom: 12 : 3,5 je v skenerju »Preverjeno« 2. 12/3.5 → 2, »preverjeno« (prav: 24/7); 1/2.5 → 0,25 (prav: 0,4); 6/2.0 → 0 (prav: 3); s=100/2.5 → s=25 (prav: 40). Prepis s …
- **AUDIT-338** (P1, PRIPRAVLJENO ZA PONOVNI PREGLED): Enačba z neznanko z indeksom (v₀, x₁, a₁) nima rešitve, neenačba pa velja za vse x. 10=v₀+2*3 → v₀ ∈ ∅ (prav: 4); 19=a₁+(4-1)*3 → ∅ (prav: 10); x_1+3=5 → ∅ (prav: 2); 2*x_1<6 → ℝ (prav: x₁<3); …

Vir: [register](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/revizija/register.md).
