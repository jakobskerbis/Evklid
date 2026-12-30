/-
vir: content/lessons/MAT-SS-4/statisticna-naloga.md
sha256: a543d65aae4b47248065489aa1d597c5722c372c1a9fbeb8de2cb8cd553a4ec9
Model: podatki so seznami (temperature v °C, ure treninga; spanje v desetinkah ure kot naravna števila), skupini nastaneta
s filtrom po vrednosti opisne spremenljivke oziroma po x; `sred l` je aritmetična sredina, mediana sodega števila podatkov
je povprečje srednjih dveh v urejeni permutaciji. Enote so izpuščene.
Ni v Leanu: pojmi in postopki brez računa (populacija, vzorec, reprezentativnost, vrste spremenljivk,
koraki statistične naloge, »povezanost ni vzrok«, tretja spremenljivka, omejitve; premisli, ustna vprašanja,
matura 1 in 2 c, kviza 1, 3 in 5 – besedni odgovori); ocene moči povezanosti z besedami (»močna«,
»skoraj na premici«) in odčitavanje z risb (dokazane so le monotonost podatkov in sredine sosednjih točk);
simulacija »Obdelava zbranih podatkov«. Korelacijski koeficient: dokazano le, da leži med −1 in 1;
`korelacija_med` velja tudi, ko je kakšna vsota kvadratov odklonov 0 (vsi x ali vsi y enaki), a le zaradi
Leanovega dogovora x/0 = 0 (r = 0); v lekciji r tam ni definiran.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.StatisticnaNaloga

/-! ## Uvod: murn kot termometer -/

/-- Uvod: tabela je urejena hkrati po temperaturi in po cvrkih (oboje narašča, pozitivna povezanost).
trditev: MAT-SS-4/statisticna-naloga#murn-narasca
besedilo: »Več ko je cvrkov, topleje je.« -/
theorem murn_narasca : [14, 16, 17, 19, 21, 22, 24, 26].Pairwise (· < ·) ∧
    [18, 22, 23, 28, 31, 34, 37, 41].Pairwise (· < ·) := by decide

/-- Uvod: 30 cvrkov leži med 28 (19 °C) in 31 (21 °C); linearno vmes je 19 + 2·(30 − 28)/(31 − 28) ≈ 20 °C.
trditev: MAT-SS-4/statisticna-naloga#murn-ocena
besedilo: »$30$ cvrkov leži med $28$ (pri $19$ °C) in $31$ (pri $21$ °C), zato je približno $20$ °C.« -/
theorem murn_ocena : (28 : ℝ) < 30 ∧ (30 : ℝ) < 31 ∧
    |(19 : ℝ) + 2 * (30 - 28) / (31 - 28) - 20| < 0.5 := by norm_num [abs_lt]

/-! ## Razlaga 2: korelacijski koeficient je med −1 in 1 -/

/-- Razlaga 2 (Povzetek, Ponovitev): korelacijski koeficient
r = Σ(xᵢ − x̄)(yᵢ − ȳ) / √(Σ(xᵢ − x̄)² · Σ(yᵢ − ȳ)²) leži med −1 in 1 (neenakost Cauchy–Schwarz).
trditev: MAT-SS-4/statisticna-naloga#korelacija-med
besedilo: »korelacijski koeficient je med $-1$ in $1$;« -/
theorem korelacija_med (N : ℕ) (x y : Fin N → ℝ) (mx my : ℝ) :
    -1 ≤ (∑ i, (x i - mx) * (y i - my)) / √((∑ i, (x i - mx) ^ 2) * ∑ i, (y i - my) ^ 2) ∧
    (∑ i, (x i - mx) * (y i - my)) / √((∑ i, (x i - mx) ^ 2) * ∑ i, (y i - my) ^ 2) ≤ 1 := by
  have cs := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i => x i - mx) (fun i => y i - my)
  have h := Real.abs_le_sqrt cs
  have h0 := Real.sqrt_nonneg ((∑ i, (x i - mx) ^ 2) * ∑ i, (y i - my) ^ 2)
  have : |(∑ i, (x i - mx) * (y i - my)) / √((∑ i, (x i - mx) ^ 2) * ∑ i, (y i - my) ^ 2)| ≤ 1 := by
    rw [abs_div, abs_of_nonneg h0]
    exact div_le_one_of_le₀ h h0
  exact abs_le.mp this

/-! ## Primer 1: višje je hladneje -/

/-- Primer 1, korak 1–2: temperature z višino padajo (negativna povezanost); padci 1,7; 1,7; 1,7; 2,2; 1,3 so
vsi med 1,3 in 2,2 °C.
trditev: MAT-SS-4/statisticna-naloga#primer1-pada
besedilo: »Povezanost je negativna. Padci so vsakič podobni (od $1{,}3$ do $2{,}2$ °C)« -/
theorem primer1_pada : (21.5 : ℝ) > 19.8 ∧ (19.8 : ℝ) > 18.1 ∧ (18.1 : ℝ) > 16.4 ∧ (16.4 : ℝ) > 14.2 ∧
    (14.2 : ℝ) > 12.9 ∧
    (21.5 : ℝ) - 19.8 = 1.7 ∧ (19.8 : ℝ) - 18.1 = 1.7 ∧ (18.1 : ℝ) - 16.4 = 1.7 ∧ (16.4 : ℝ) - 14.2 = 2.2 ∧
    (14.2 : ℝ) - 12.9 = 1.3 := by norm_num

/-- Primer 1, korak 3: na 1500 m pade temperatura za 21,5 − 12,9 = 8,6 °C, to je ≈ 0,57 °C na 100 m.
trditev: MAT-SS-4/statisticna-naloga#primer1-padec
besedilo: »Na $1500\,\mathrm{m}$ višinske razlike pade temperatura za $21{,}5 - 12{,}9 = 8{,}6$ °C, to je v povprečju približno $0{,}57$ °C na $100\,\mathrm{m}$.« -/
theorem primer1_padec : (1800 : ℝ) - 300 = 1500 ∧ (21.5 : ℝ) - 12.9 = 8.6 ∧
    |(8.6 : ℝ) / 15 - 0.57| < 0.005 := by norm_num [abs_lt]

/-- Primer 1, korak 4: 1350 m je na sredini med 1200 in 1500 m, ocena (16,4 + 14,2)/2 = 15,3 °C.
trditev: MAT-SS-4/statisticna-naloga#primer1-ocena
besedilo: »Višina $1350\,\mathrm{m}$ je na sredini med $1200$ in $1500\,\mathrm{m}$, zato: $\dfrac{16{,}4 + 14{,}2}{2} = 15{,}3$.« -/
theorem primer1_ocena : ((1200 : ℝ) + 1500) / 2 = 1350 ∧ ((16.4 : ℝ) + 14.2) / 2 = 15.3 := by norm_num

/-! ## Primer 2: deževni in suhi dnevi -/

/-- Primer 2, korak 1: podatki razdeljeni v skupini; suhi dnevi urejeno 25…30, deževni 19, 21, 22, 23.
trditev: MAT-SS-4/statisticna-naloga#primer2-skupini
besedilo: »Suhi dnevi: $25$, $26$, $27$, $28$, $29$, $30$. Deževni: $19$, $21$, $22$, $23$.« -/
theorem primer2_skupini : List.Perm [27, 29, 25, 30, 28, 26] [25, 26, 27, 28, 29, 30] ∧
    List.Perm [21, 23, 19, 22] [19, 21, 22, 23] ∧
    [25, 26, 27, 28, 29, 30].Pairwise (· ≤ ·) ∧ [19, 21, 22, 23].Pairwise (· ≤ ·) := by decide

/-- Primer 2: zapis dijaka kot pari (temperatura, dež?); suhi (filter »ne dež«) so 27, 29, 25, 30, 28, 26,
deževni (filter »dež«) 21, 23, 19, 22; skupini skupaj štejeta vseh 10 dni (razdelitev podatkov).
trditev: MAT-SS-4/statisticna-naloga#primer2-razdelitev
besedilo: »Suhi dnevi: $25$, $26$, $27$, $28$, $29$, $30$. Deževni: $19$, $21$, $22$, $23$.« -/
theorem primer2_razdelitev :
    let d : List (ℕ × Bool) := [(27, false), (21, true), (29, false), (23, true), (25, false), (30, false),
      (19, true), (28, false), (22, true), (26, false)]
    d.length = 10 ∧ (d.filter (fun p => !p.2)).map Prod.fst = [27, 29, 25, 30, 28, 26] ∧
    (d.filter (fun p => p.2)).map Prod.fst = [21, 23, 19, 22] ∧
    (d.filter (fun p => !p.2)).length + (d.filter (fun p => p.2)).length = d.length := by decide

/-- Aritmetična sredina seznama podatkov: vsota, deljena s številom podatkov. -/
def sred (l : List ℚ) : ℚ := l.sum / l.length

/-- Najvišje temperature dni in ali je deževalo, v vrstnem redu zapisa (primer 2). -/
def dnevi : List (ℚ × Bool) := [(27, false), (21, true), (29, false), (23, true), (25, false), (30, false),
  (19, true), (28, false), (22, true), (26, false)]

/-- Temperature suhih dni. -/
def suhi : List ℚ := (dnevi.filter fun p => !p.2).map Prod.fst

/-- Temperature deževnih dni. -/
def dezevni : List ℚ := (dnevi.filter fun p => p.2).map Prod.fst

/-- Primer 2, formula: sredina skupine je edino število m, ki je v ravnotežju s podatki: vsota odklonov x_i − m je 0 natanko
tedaj, ko je m = (x₁ + … + x_N)/N (N ≥ 1).
trditev: MAT-SS-4/statisticna-naloga#sredina-ravnotezje
besedilo: »$\bar x = \dfrac{x_1 + x_2 + \dots + x_N}{N}$« -/
theorem sredina_ravnotezje (N : ℕ) (hN : 1 ≤ N) (x : Fin N → ℝ) (m : ℝ) :
    ∑ i, (x i - m) = 0 ↔ m = (∑ i, x i) / N := by
  have : (N : ℝ) ≠ 0 := by positivity
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, eq_div_iff this,
    sub_eq_zero, eq_comm, mul_comm]
example := sredina_ravnotezje 3 (by norm_num) (![1, 2, 6]) 3

/-- Ponovitev: N enakih vrednosti x̄ da isto vsoto kot podatki x₁, …, x_N natanko tedaj, ko je x̄ = (x₁ + … + x_N)/N.
trditev: MAT-SS-4/statisticna-naloga#sredina-delez
besedilo: »$\bar x = \frac{x_1 + x_2 + \dots + x_N}{N}$« -/
theorem sredina_delez (N : ℕ) (hN : 1 ≤ N) (x : Fin N → ℝ) (m : ℝ) :
    ∑ _i : Fin N, m = ∑ i, x i ↔ m = (∑ i, x i) / N := by
  have : (N : ℝ) ≠ 0 := by positivity
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, eq_div_iff this, mul_comm]
example := sredina_delez 3 (by norm_num) (![1, 2, 6]) 3

/-- Primer 2, korak 2: suhi dnevi v zapisu so 27, 29, 25, 30, 28, 26, njihova sredina je 27,5; urejeni so 25, …, 30, srednja
dva 27 in 28, mediana (27 + 28)/2 = 27,5.
trditev: MAT-SS-4/statisticna-naloga#primer2-suhi
besedilo: »Sredina suhih: $\dfrac{27 + 29 + 25 + 30 + 28 + 26}{6} = 27{,}5$; mediana $\dfrac{27 + 28}{2} = 27{,}5$.« -/
theorem primer2_suhi : suhi = [27, 29, 25, 30, 28, 26] ∧ sred suhi = (27 + 29 + 25 + 30 + 28 + 26) / 6 ∧
    (27 + 29 + 25 + 30 + 28 + 26 : ℚ) / 6 = 27.5 ∧
    List.Perm suhi [25, 26, 27, 28, 29, 30] ∧ [25, 26, 27, 28, 29, 30].Pairwise (· ≤ · : ℚ → ℚ → Prop) ∧
    ([25, 26, 27, 28, 29, 30] : List ℚ)[2]? = some 27 ∧ ([25, 26, 27, 28, 29, 30] : List ℚ)[3]? = some 28 ∧
    ((27 : ℚ) + 28) / 2 = 27.5 := by
  have h : suhi = [27, 29, 25, 30, 28, 26] := by decide +kernel
  refine ⟨h, by rw [h]; norm_num [sred], by norm_num, by rw [h]; decide +kernel, by decide +kernel, rfl, rfl, by norm_num⟩

/-- Primer 2, korak 3: deževni dnevi v zapisu so 21, 23, 19, 22, sredina 21,25; urejeni so 19, 21, 22, 23, mediana
(21 + 22)/2 = 21,5.
trditev: MAT-SS-4/statisticna-naloga#primer2-dezevni
besedilo: »Sredina deževnih: $\dfrac{21 + 23 + 19 + 22}{4} = 21{,}25$; mediana $\dfrac{21 + 22}{2} = 21{,}5$.« -/
theorem primer2_dezevni : dezevni = [21, 23, 19, 22] ∧ sred dezevni = (21 + 23 + 19 + 22) / 4 ∧
    (21 + 23 + 19 + 22 : ℚ) / 4 = 21.25 ∧
    List.Perm dezevni [19, 21, 22, 23] ∧ [19, 21, 22, 23].Pairwise (· ≤ · : ℚ → ℚ → Prop) ∧
    ([19, 21, 22, 23] : List ℚ)[1]? = some 21 ∧ ([19, 21, 22, 23] : List ℚ)[2]? = some 22 ∧
    ((21 : ℚ) + 22) / 2 = 21.5 := by
  have h : dezevni = [21, 23, 19, 22] := by decide +kernel
  refine ⟨h, by rw [h]; norm_num [sred], by norm_num, by rw [h]; decide +kernel, by decide +kernel, rfl, rfl, by norm_num⟩

/-- Primer 2, koraki 2–4: x̄_suho = 165/6 = 27,5, Me = (27 + 28)/2 = 27,5; x̄_dež = 85/4 = 21,25,
Me = (21 + 22)/2 = 21,5; razlika 27,5 − 21,25 = 6,25 ≈ 6; najtoplejši deževni (23) < najhladnejši suhi (25).
trditev: MAT-SS-4/statisticna-naloga#primer2
besedilo: »Razlika sredin: $27{,}5 - 21{,}25 = 6{,}25$. Tudi najtoplejši deževni dan ($23$ °C) je bil hladnejši od najhladnejšega suhega ($25$ °C).« -/
theorem primer2 : ((27 : ℝ) + 29 + 25 + 30 + 28 + 26) / 6 = 27.5 ∧ ((27 : ℝ) + 28) / 2 = 27.5 ∧
    ((21 : ℝ) + 23 + 19 + 22) / 4 = 21.25 ∧ ((21 : ℝ) + 22) / 2 = 21.5 ∧ (27.5 : ℝ) - 21.25 = 6.25 ∧
    |(6.25 : ℝ) - 6| < 0.5 ∧ (23 : ℝ) < 25 := by norm_num [abs_lt]

/-! ## Primer 3: veter in prašni delci -/

/-- Primer 3, korak 3: urejeno po hitrosti vetra so pari (3; 62), (5; 55), (8; 48), (10; 50), (12; 38),
(15; 33), (18; 30), (22; 24) (permutacija danih parov).
trditev: MAT-SS-4/statisticna-naloga#primer3-urejeno
besedilo: »Urejanje po hitrosti vetra: $3$, $5$, $8$, $10$, $12$, $15$, $18$, $22$; pripadajoči PM10: $62$, $55$, $48$, $50$, $38$, $33$, $30$, $24$.« -/
theorem primer3_urejeno :
    List.Perm [(12, 38), (3, 62), (18, 30), (8, 48), (22, 24), (5, 55), (15, 33), (10, 50)]
      [(3, 62), (5, 55), (8, 48), (10, 50), (12, 38), (15, 33), (18, 30), (22, 24)] ∧
    [3, 5, 8, 10, 12, 15, 18, 22].Pairwise (· < ·) := by decide

/-- Primer 3, korak 4: PM10 pada povsod razen pri (10; 50), ki malo odstopa (48 < 50).
trditev: MAT-SS-4/statisticna-naloga#primer3-pada
besedilo: »razsevni diagram ima točke, ki se spuščajo, ena ($10$; $50$) malo odstopa.« -/
theorem primer3_pada : [62, 55, 48].Pairwise (· > ·) ∧ [50, 38, 33, 30, 24].Pairwise (· > ·) ∧ 48 < 50 := by
  decide

/-- Primer 3, korak 4 in premisli: sredini (62 + 55 + 48 + 50)/4 = 53,75 in (38 + 33 + 30 + 24)/4 = 31,25;
razlika 53,75 − 31,25 = 22,5 µg/m³.
trditev: MAT-SS-4/statisticna-naloga#primer3
besedilo: »ob vetrovnejših dneh je bilo v povprečju za $53{,}75 - 31{,}25 = 22{,}5\,\mu\mathrm{g/m^3}$ manj prašnih delcev« -/
theorem primer3 : ((62 : ℝ) + 55 + 48 + 50) / 4 = 53.75 ∧ ((38 : ℝ) + 33 + 30 + 24) / 4 = 31.25 ∧
    (53.75 : ℝ) - 31.25 = 22.5 := by norm_num

/-! ## Za maturo, naloga 2 -/

/-- Matura 2 a): urejeno po x so pari (x, 10y): (0; 65), (1; 72), (2; 70), (3; 68), (4; 71), (5; 75), (6; 74),
(8; 80), (10; 79), (12; 83) – permutacija tabele (y v desetinkah ure).
trditev: MAT-SS-4/statisticna-naloga#matura2-urejeno
besedilo: »Urejeno po $x$: $x = 0, 1, 2, 3, 4, 5, 6, 8, 10, 12$, pripadajoči $y$ so $6{,}5$; $7{,}2$; $7{,}0$; $6{,}8$; $7{,}1$; $7{,}5$; $7{,}4$; $8{,}0$; $7{,}9$; $8{,}3$.« -/
theorem matura2_urejeno :
    List.Perm [(2, 70), (0, 65), (5, 75), (8, 80), (3, 68), (10, 79), (1, 72), (6, 74), (4, 71), (12, 83)]
      [(0, 65), (1, 72), (2, 70), (3, 68), (4, 71), (5, 75), (6, 74), (8, 80), (10, 79), (12, 83)] ∧
    [0, 1, 2, 3, 4, 5, 6, 8, 10, 12].Pairwise (· < ·) := by decide

/-- Matura 2 b): skupini sta pravilna razdelitev tabele: x ≤ 4 da 10y = 70, 65, 68, 72, 71 (to so
6,5; 7,2; 7,0; 6,8; 7,1), x > 4 pa 75, 80, 79, 74, 83 (to so 7,5; 7,4; 8,0; 7,9; 8,3); skupaj 10 dijakov.
trditev: MAT-SS-4/statisticna-naloga#matura2b-skupini
besedilo: »b) Skupina z največ $4$ urami treninga: $\bar y_1 = \dfrac{6{,}5 + 7{,}2 + 7{,}0 + 6{,}8 + 7{,}1}{5} = \dfrac{34{,}6}{5} = 6{,}92$ ure. 4. b) Skupina z več kot $4$ urami: $\bar y_2 = \dfrac{7{,}5 + 7{,}4 + 8{,}0 + 7{,}9 + 8{,}3}{5} = \dfrac{39{,}1}{5} = 7{,}82$ ure.« -/
theorem matura2b_skupini :
    let d : List (ℕ × ℕ) :=
      [(2, 70), (0, 65), (5, 75), (8, 80), (3, 68), (10, 79), (1, 72), (6, 74), (4, 71), (12, 83)]
    List.Perm ((d.filter (fun p => p.1 ≤ 4)).map Prod.snd) [65, 72, 70, 68, 71] ∧
    List.Perm ((d.filter (fun p => 4 < p.1)).map Prod.snd) [75, 74, 80, 79, 83] ∧
    (d.filter (fun p => p.1 ≤ 4)).length + (d.filter (fun p => 4 < p.1)).length = d.length := by decide

/-- Tabela naloge 2: (x, y) = (ure treninga na teden, ure spanja na noč), dijaki 1–10. -/
def dijaki : List (ℕ × ℚ) :=
  [(2, 70 / 10), (0, 65 / 10), (5, 75 / 10), (8, 80 / 10), (3, 68 / 10), (10, 79 / 10), (1, 72 / 10), (6, 74 / 10),
    (4, 71 / 10), (12, 83 / 10)]

/-- Matura 2 b): dijaki z x ≤ 4 imajo y = 6,5; 7,2; 7,0; 6,8; 7,1 (do vrstnega reda), sredina 34,6/5 = 6,92.
trditev: MAT-SS-4/statisticna-naloga#matura2b-prva
besedilo: »b) Skupina z največ $4$ urami treninga: $\bar y_1 = \dfrac{6{,}5 + 7{,}2 + 7{,}0 + 6{,}8 + 7{,}1}{5} = \dfrac{34{,}6}{5} = 6{,}92$ ure.« -/
theorem matura2b_prva :
    List.Perm ((dijaki.filter fun p => p.1 ≤ 4).map Prod.snd) [65 / 10, 72 / 10, 70 / 10, 68 / 10, 71 / 10] ∧
    sred ((dijaki.filter fun p => p.1 ≤ 4).map Prod.snd) = (6.5 + 7.2 + 7.0 + 6.8 + 7.1) / 5 ∧
    (6.5 + 7.2 + 7.0 + 6.8 + 7.1 : ℚ) / 5 = 34.6 / 5 ∧ (34.6 : ℚ) / 5 = 6.92 := by
  refine ⟨by decide +kernel, ?_, by norm_num, by norm_num⟩
  norm_num [dijaki, sred, List.filter]

/-- Matura 2 b): dijaki z x > 4 imajo y = 7,5; 7,4; 8,0; 7,9; 8,3 (do vrstnega reda), sredina 39,1/5 = 7,82.
trditev: MAT-SS-4/statisticna-naloga#matura2b-druga
besedilo: »b) Skupina z več kot $4$ urami: $\bar y_2 = \dfrac{7{,}5 + 7{,}4 + 8{,}0 + 7{,}9 + 8{,}3}{5} = \dfrac{39{,}1}{5} = 7{,}82$ ure.« -/
theorem matura2b_druga :
    List.Perm ((dijaki.filter fun p => 4 < p.1).map Prod.snd) [75 / 10, 74 / 10, 80 / 10, 79 / 10, 83 / 10] ∧
    sred ((dijaki.filter fun p => 4 < p.1).map Prod.snd) = (7.5 + 7.4 + 8.0 + 7.9 + 8.3) / 5 ∧
    (7.5 + 7.4 + 8.0 + 7.9 + 8.3 : ℚ) / 5 = 39.1 / 5 ∧ (39.1 : ℚ) / 5 = 7.82 := by
  refine ⟨by decide +kernel, ?_, by norm_num, by norm_num⟩
  norm_num [dijaki, sred, List.filter]

/-- Matura 2 b): ȳ₁ = (6,5 + 7,2 + 7,0 + 6,8 + 7,1)/5 = 34,6/5 = 6,92; ȳ₂ = (7,5 + 7,4 + 8,0 + 7,9 + 8,3)/5 =
39,1/5 = 7,82; razlika 7,82 − 6,92 = 0,9 ure = 0,9·60 = 54 minut.
trditev: MAT-SS-4/statisticna-naloga#matura2b
besedilo: »Razlika: $7{,}82 - 6{,}92 = 0{,}9$ ure, to je $0{,}9 \cdot 60 = 54$ minut.« -/
theorem matura2b : (6.5 : ℝ) + 7.2 + 7.0 + 6.8 + 7.1 = 34.6 ∧ (34.6 : ℝ) / 5 = 6.92 ∧
    (7.5 : ℝ) + 7.4 + 8.0 + 7.9 + 8.3 = 39.1 ∧ (39.1 : ℝ) / 5 = 7.82 ∧ (7.82 : ℝ) - 6.92 = 0.9 ∧
    (0.9 : ℝ) * 60 = 54 := by norm_num

/-! ## Preveri se -/

/-- Preveri se 2: pri 8 urah sonca je sredina med (7; 21) in (9; 23): (21 + 23)/2 = 22 °C; temperature
naraščajo (pozitivna povezanost).
trditev: MAT-SS-4/statisticna-naloga#kviz2
besedilo: »Pri $8$ urah je sredina med točkama $(7; 21)$ in $(9; 23)$, torej približno $22$ °C. Povezanost je pozitivna.« -/
theorem kviz2 : ((7 : ℝ) + 9) / 2 = 8 ∧ ((21 : ℝ) + 23) / 2 = 22 ∧
    [14, 17, 18, 21, 23, 25, 27].Pairwise (· < ·) := by
  refine ⟨by norm_num, by norm_num, by decide⟩

/-- Preveri se 2, »8«: 8 je x (ure sonca); vrednost na navpični osi nad x = 8 na daljici med (7; 21) in (9; 23) je y = 22,
ne 8.
trditev: MAT-SS-4/statisticna-naloga#kviz2-osem
besedilo: »Iskana je temperatura na navpični osi nad $x = 8$.« -/
theorem kviz2_osem (k n : ℝ) (h7 : k * 7 + n = 21) (h9 : k * 9 + n = 23) : k * 8 + n = 22 ∧ k * 8 + n ≠ 8 := by
  have : k * 8 + n = 22 := by linarith
  exact ⟨this, by rw [this]; norm_num⟩
example := kviz2_osem 1 14 (by norm_num) (by norm_num)

/-- Preveri se 4: sončni 120/4 = 30, oblačni 60/4 = 15, razlika 15; napačni: 120 − 60 = 60, 30 : 15 = 2.
trditev: MAT-SS-4/statisticna-naloga#kviz4
besedilo: »$\bar x_{\text{sonce}} = \frac{120}{4} = 30$, $\bar x_{\text{oblačno}} = \frac{60}{4} = 15$, razlika $15$ čebel.« -/
theorem kviz4 : (30 : ℝ) + 34 + 26 + 30 = 120 ∧ (12 : ℝ) + 18 + 14 + 16 = 60 ∧ (120 : ℝ) / 4 = 30 ∧
    (60 : ℝ) / 4 = 15 ∧ (30 : ℝ) - 15 = 15 ∧ (120 : ℝ) - 60 = 60 ∧ (30 : ℝ) / 15 = 2 := by norm_num

end Evklid.Lekcije.MAT_SS_4.StatisticnaNaloga
