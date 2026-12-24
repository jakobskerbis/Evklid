/-
vir: content/lessons/MAT-SS-3/kroznica.md
sha256: bd183679fd77498a8cf136fc1bdf5d9d68250e64ac3a76f592a6f04a613cadea
Model: točka je (x, y) ∈ ℝ² oziroma `!₂[x, y]` v evklidski ravnini, krožnica `Metric.sphere S r`, krog `Metric.closedBall`; `razdalja` in `na_kroznici`
  povezujeta oboje z enačbo (x − p)² + (y − q)² = r². Premica je y = kx + n (`skupne`: skupne točke s krožnico, `diskr`: diskriminanta) ali
  navpična x = c (`navpicna`); število skupnih točk je moč množice. Vektorji in ploščina trikotnika (|det|/2) so v koordinatah. Kilometri in
  metri so izpuščeni. Zaokrožitve √18 ≈ 4,24, √98 ≈ 9,9, √8 ≈ 2,83, √40 ≈ 6,32 so dokazane z mejo pol enote zadnjega mesta.
  Deljenje z 0 da v Leanu 0: pri y = 12/x bi x = 0 dal y = 0, kar ni na krožnici, zato pogoj x ≠ 0 v `preveri6` ni potreben.
Ni v Leanu: zgodbe (Nika, koza, dron, navigacija) razen računov, risbi in simulacija; »krožnico prepoznaš po enakih koeficientih pri x² in y² in
  brez člena xy« (pravilo prepoznavanja; deljenje z 2 v primeru je dokazano); »dve krivulji drugega reda imata lahko do štiri skupne točke«
  (Bézoutov izrek; primer s štirimi točkami je `preveri6`); »koliko presečišč vidiš na skici«; navodila v »Postopek«, glava tabele v Povzetku,
  besedila nalog, vprašanja, ponujeni odgovori in točkovanje.
-/
module

public import Mathlib

public section


namespace Evklid.Lekcije.MAT_SS_3.Kroznica

/-! ## Pomožne trditve -/
/-- Pomožna: če je c − e ≥ 0, (c − e)² < a < (c + e)² in e > 0, je |√a − c| < e (zaokrožitev).
pomozno -/
theorem koren_priblizno {a c e : ℝ} (he : 0 < e) (h0 : 0 ≤ c - e) (h1 : (c - e) ^ 2 < a) (h2 : a < (c + e) ^ 2) : |Real.sqrt a - c| < e := by
  rw [abs_lt]; constructor
  · have : c - e < Real.sqrt a := by rw [Real.lt_sqrt h0]; exact h1
    linarith
  · have : Real.sqrt a < c + e := by rw [Real.sqrt_lt' (by linarith)]; exact h2
    linarith
example : |Real.sqrt 4 - 2| < 1 / 2 := koren_priblizno (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Koren iz a je c, če je c² = a in c ≥ 0.
pomozno -/
theorem koren_je {a c : ℝ} (h : c ^ 2 = a) (hc : 0 ≤ c) : √a = c := by rw [← h, Real.sqrt_sq hc]
/-- Pozitivno število s kvadratom c² je c.
pomozno -/
theorem polmer_iff {r c A : ℝ} (hc : 0 < c) (hA : A = c ^ 2) : (0 < r ∧ r ^ 2 = A) ↔ r = c :=
  ⟨fun ⟨h1, h2⟩ => (sq_eq_sq₀ h1.le hc.le).1 (h2.trans hA), fun h => by rw [h, hA]; exact ⟨hc, rfl⟩⟩
/-- Produkt linearnih faktorjev je 0 natanko pri eni od ničel.
pomozno -/
theorem nicli (x a b : ℝ) : (x - a) * (x - b) = 0 ↔ x = a ∨ x = b := by rw [mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Razdalja točk (x, y) in (p, q) v evklidski ravnini.
pomozno -/
theorem razdalja (x y p q : ℝ) : dist !₂[x, y] !₂[p, q] = √((x - p) ^ 2 + (y - q) ^ 2) := by
  rw [EuclideanSpace.dist_eq]; simp [Fin.sum_univ_two, Real.dist_eq, sq_abs]

/-! ## Razlaga: enačba krožnice -/
/-- Razlaga 2 in ustno vprašanje 1: pogoj razdalje √((x − p)² + (y − q)²) = r je za r ≥ 0 enakovreden središčni obliki (x − p)² + (y − q)² = r²
(kvadriranje ne doda rešitev, obe strani sta nenegativni).
trditev: MAT-SS-3/kroznica#srediscna-oblika
besedilo: »Iz pogoja $\sqrt{(x - p)^2 + (y - q)^2} = r$ s kvadriranjem dobimo $(x - p)^2 + (y - q)^2 = r^2$.« -/
theorem srediscna_oblika (x y p q r : ℝ) (hr : 0 ≤ r) : Real.sqrt ((x - p) ^ 2 + (y - q) ^ 2) = r ↔ (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 := by
  constructor
  · intro h; rw [← h, Real.sq_sqrt (by positivity)]
  · intro h; rw [h, Real.sqrt_sq hr]
example : Real.sqrt ((8 - 3) ^ 2 + (2 - 2) ^ 2) = 5 ↔ ((8 : ℝ) - 3) ^ 2 + (2 - 2) ^ 2 = 5 ^ 2 := srediscna_oblika 8 2 3 2 5 (by norm_num)
/-- Točka (x, y) je na krožnici s središčem (p, q) in polmerom r ≥ 0 natanko tedaj, ko je (x − p)² + (y − q)² = r².
pomozno -/
theorem na_kroznici {r : ℝ} (hr : 0 ≤ r) (x y p q : ℝ) : !₂[x, y] ∈ Metric.sphere !₂[p, q] r ↔ (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 := by
  rw [Metric.mem_sphere, razdalja, srediscna_oblika x y p q r hr]
/-- Razlaga 2: T leži na krožnici natanko tedaj, ko je oddaljena r od S, to je, ko ima vektor ST = (x − p, y − q) dolžino r.
trditev: MAT-SS-3/kroznica#vektor-st
besedilo: »**2. Popravek iz razdalje.** Krožnica s središčem $S(p, q)$ in polmerom $r$ je množica vseh točk $T(x, y)$ ravnine, ki so od $S$ oddaljene za $r$. Razdaljo poznaš iz vektorjev: to je dolžina vektorja $\overrightarrow{ST} = (x - p,\; y - q)$. Ta dolžina mora biti enaka polmeru:« -/
theorem vektor_st (x y p q r : ℝ) : (!₂[x, y] ∈ Metric.sphere !₂[p, q] r ↔ dist !₂[x, y] !₂[p, q] = r) ∧
    !₂[x, y] - !₂[p, q] = !₂[x - p, y - q] ∧ (!₂[x, y] ∈ Metric.sphere !₂[p, q] r ↔ ‖!₂[x - p, y - q]‖ = r) := by
  have h : !₂[x, y] - !₂[p, q] = !₂[x - p, y - q] := by ext i; fin_cases i <;> simp
  exact ⟨Metric.mem_sphere, h, by rw [Metric.mem_sphere, dist_eq_norm, h]⟩
/-- Razlaga 2: dolžina vektorja ST je √((x − p)² + (y − q)²); točka je na krožnici natanko tedaj, ko je polmer r enak temu korenu.
trditev: MAT-SS-3/kroznica#polmer-koren
besedilo: »$$r = \sqrt{(x - p)^2 + (y - q)^2}$$« -/
theorem polmer_koren (x y p q r : ℝ) : ‖!₂[x - p, y - q]‖ = √((x - p) ^ 2 + (y - q) ^ 2) ∧
    (!₂[x, y] ∈ Metric.sphere !₂[p, q] r ↔ r = √((x - p) ^ 2 + (y - q) ^ 2)) := by
  refine ⟨?_, by rw [Metric.mem_sphere, razdalja, eq_comm]⟩
  rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two, sq_abs]
/-- Razlaga 2 in Povzetek: krožnica s središčem (p, q) in polmerom r ≥ 0 je množica točk z (x − p)² + (y − q)² = r².
trditev: MAT-SS-3/kroznica#srediscna-mnozica
besedilo: »$$(x - p)^2 + (y - q)^2 = r^2$$« -/
theorem srediscna_mnozica (p q r : ℝ) (hr : 0 ≤ r) :
    {T : ℝ × ℝ | !₂[T.1, T.2] ∈ Metric.sphere !₂[p, q] r} = {T | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2} := Set.ext fun T => na_kroznici hr T.1 T.2 p q
example := srediscna_mnozica 3 2 5 (by norm_num)
/-- Lega točke (Razlaga 2, Povzetek): za r ≥ 0 je razdalja do središča manjša od r, enaka r ali večja od r natanko tedaj, ko je leva stran središčne
oblike manjša od r², enaka r² ali večja od r².
trditev: MAT-SS-3/kroznica#lega-tocke
besedilo: »Koordinate točke vstaviš v levo stran središčne oblike in rezultat primerjaš z $r^2$. Manj pomeni, da je točka znotraj kroga. Enako pomeni, da leži na krožnici. Več pomeni, da je zunaj.« -/
theorem lega_tocke (x y p q r : ℝ) (hr : 0 ≤ r) : (Real.sqrt ((x - p) ^ 2 + (y - q) ^ 2) < r ↔ (x - p) ^ 2 + (y - q) ^ 2 < r ^ 2) ∧
    (Real.sqrt ((x - p) ^ 2 + (y - q) ^ 2) = r ↔ (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2) ∧
    (r < Real.sqrt ((x - p) ^ 2 + (y - q) ^ 2) ↔ r ^ 2 < (x - p) ^ 2 + (y - q) ^ 2) := by
  have h0 : 0 ≤ (x - p) ^ 2 + (y - q) ^ 2 := by positivity
  have hs : Real.sqrt (r ^ 2) = r := Real.sqrt_sq hr
  refine ⟨?_, srediscna_oblika x y p q r hr, ?_⟩
  · conv_lhs => rw [← hs]
    exact Real.sqrt_lt_sqrt_iff h0
  · conv_lhs => rw [← hs]
    exact Real.sqrt_lt_sqrt_iff (sq_nonneg r)
example : Real.sqrt (((1 : ℝ) - 3) ^ 2 + (2 - 2) ^ 2) < 5 ↔ ((1 : ℝ) - 3) ^ 2 + (2 - 2) ^ 2 < 5 ^ 2 := (lega_tocke 1 2 3 2 5 (by norm_num)).1
/-- Razlaga 2: s središčem v izhodišču (p = q = 0) je enačba x² + y² = r².
trditev: MAT-SS-3/kroznica#izhodisce
besedilo: »Če je središče v izhodišču, sta $p$ in $q$ enaka $0$ in ostane enačba $x^2 + y^2 = r^2$.« -/
theorem izhodisce (x y r : ℝ) : (x - 0) ^ 2 + (y - 0) ^ 2 = r ^ 2 ↔ x ^ 2 + y ^ 2 = r ^ 2 := by simp only [sub_zero]
/-- Razlaga 1: točka (8, 2) ne ustreza napačni enačbi (x + 3)² + (y + 2)² = 5: 11² + 4² = 137 ≠ 5.
trditev: MAT-SS-3/kroznica#bliznjica
besedilo: »V napačno enačbo vstavimo: $(8 + 3)^2 + (2 + 2)^2 = 11^2 + 4^2 = 137$, kar ni $5$.« -/
theorem bliznjica : ((8 : ℝ) + 3) ^ 2 + (2 + 2) ^ 2 = 11 ^ 2 + 4 ^ 2 ∧ (11 : ℝ) ^ 2 + 4 ^ 2 = 137 ∧ (137 : ℝ) ≠ 5 := by norm_num
/-- Razlaga 2: točka (8, 2) ustreza pravilni enačbi (x − 3)² + (y − 2)² = 25: 5² + 0² = 25.
trditev: MAT-SS-3/kroznica#bliznjica-popravek
besedilo: »Točka $(8, 2)$ zdaj ustreza: $5^2 + 0^2 = 25$.« -/
theorem bliznjica_popravek : ((8 : ℝ) - 3) ^ 2 + (2 - 2) ^ 2 = 5 ^ 2 + 0 ^ 2 ∧ (5 : ℝ) ^ 2 + 0 ^ 2 = 25 := by norm_num
/-- Razlaga 2, premisli: x² + y² = 0 opisuje le izhodišče, x² + y² = −4 nobene točke.
trditev: MAT-SS-3/kroznica#premisli-tocka
besedilo: »Prva le eno točko, izhodišče $(0, 0)$: vsota dveh kvadratov je $0$ samo, če sta oba $0$. Druga ne opisuje nobene točke, ker vsota kvadratov ne more biti negativna.« -/
theorem premisli_tocka (x y : ℝ) : (x ^ 2 + y ^ 2 = 0 ↔ x = 0 ∧ y = 0) ∧ x ^ 2 + y ^ 2 ≠ -4 := by
  refine ⟨⟨fun h => ⟨by nlinarith [sq_nonneg x, sq_nonneg y], by nlinarith [sq_nonneg x, sq_nonneg y]⟩,
    fun ⟨a, b⟩ => by rw [a, b]; norm_num⟩, fun h => by nlinarith [sq_nonneg x, sq_nonneg y]⟩
/-- Razlaga 3: dopolnjevanje do popolnega kvadrata x² + Dx = (x + D/2)² − D²/4; npr. x² − 6x = (x − 3)² − 9.
trditev: MAT-SS-3/kroznica#dopolnjevanje
besedilo: »k $x^2 + Dx$ dodaš in odvzameš kvadrat polovice koeficienta. Tako je na primer $x^2 - 6x = (x - 3)^2 - 9$.« -/
theorem dopolnjevanje (x D : ℝ) : x ^ 2 + D * x = (x + D / 2) ^ 2 - D ^ 2 / 4 ∧ x ^ 2 - 6 * x = (x - 3) ^ 2 - 9 := ⟨by ring, by ring⟩
/-- Razlaga 3: iz središčne oblike z odpravo oklepajev dobiš splošno obliko z D = −2p, E = −2q, F = p² + q² − r².
trditev: MAT-SS-3/kroznica#srediscna-v-splosno
besedilo: »Če v središčni obliki odpraviš oklepaje in vse preneseš na levo, dobiš **splošno obliko** $x^2 + y^2 + Dx + Ey + F = 0$.« -/
theorem srediscna_v_splosno (x y p q r : ℝ) : (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ↔
      x ^ 2 + y ^ 2 + (-2 * p) * x + (-2 * q) * y + (p ^ 2 + q ^ 2 - r ^ 2) = 0 := by constructor <;> intro h <;> linear_combination h
/-- Razlaga 3 in Povzetek: splošna oblika x² + y² + Dx + Ey + F = 0 je enakovredna (x + D/2)² + (y + E/2)² = D²/4 + E²/4 − F: središče S(−D/2, −E/2),
r² = D²/4 + E²/4 − F.
trditev: MAT-SS-3/kroznica#splosna-oblika
besedilo: »Če to narediš s splošnima $D$ in $E$, dobiš: središče je v točki $S\!\left(-\frac{D}{2}, -\frac{E}{2}\right)$ in velja $r^2 = \frac{D^2}{4} + \frac{E^2}{4} - F$.« -/
theorem splosna_oblika (x y D E F : ℝ) : x ^ 2 + y ^ 2 + D * x + E * y + F = 0 ↔
      (x - (-D / 2)) ^ 2 + (y - (-E / 2)) ^ 2 = D ^ 2 / 4 + E ^ 2 / 4 - F := by constructor <;> intro h <;> linear_combination h
/-- Razlaga 3, Pogoste napake, ustno vprašanje 2: krožnica s polmerom r = √(D²/4 + E²/4 − F) je le, ko je ta vrednost pozitivna; pri 0 enačba opisuje
eno točko S(−D/2, −E/2), pri negativni nobene.
trditev: MAT-SS-3/kroznica#splosna-primeri
besedilo: »V splošnem enačba opisuje krožnico le, če je $\frac{D^2}{4} + \frac{E^2}{4} - F > 0$; če je ta vrednost $0$, opisuje eno samo točko.« -/
theorem splosna_primeri (D E F : ℝ) : (0 < D ^ 2 / 4 + E ^ 2 / 4 - F → ∀ x y, x ^ 2 + y ^ 2 + D * x + E * y + F = 0 ↔
      (x - (-D / 2)) ^ 2 + (y - (-E / 2)) ^ 2 = Real.sqrt (D ^ 2 / 4 + E ^ 2 / 4 - F) ^ 2) ∧
    (D ^ 2 / 4 + E ^ 2 / 4 - F = 0 → ∀ x y, x ^ 2 + y ^ 2 + D * x + E * y + F = 0 ↔ (x = -D / 2 ∧ y = -E / 2)) ∧
    (D ^ 2 / 4 + E ^ 2 / 4 - F < 0 → ∀ x y, x ^ 2 + y ^ 2 + D * x + E * y + F ≠ 0) := by
  refine ⟨fun h x y => ?_, fun h x y => ?_, fun h x y => ?_⟩
  · rw [splosna_oblika, Real.sq_sqrt h.le]
  · rw [splosna_oblika, h]
    constructor
    · intro e
      have a := sq_nonneg (x - -D / 2)
      have b := sq_nonneg (y - -E / 2)
      have ha : (x - -D / 2) ^ 2 = 0 := by linarith
      have hb : (y - -E / 2) ^ 2 = 0 := by linarith
      exact ⟨by have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 ha; linarith,
        by have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 hb; linarith⟩
    · rintro ⟨rfl, rfl⟩; ring
  · rw [ne_eq, splosna_oblika]
    intro e; nlinarith [sq_nonneg (x - -D / 2), sq_nonneg (y - -E / 2)]
example : (0 : ℝ) < 0 ^ 2 / 4 + 0 ^ 2 / 4 - (-1) ∧ (0 : ℝ) ^ 2 / 4 + 0 ^ 2 / 4 - 0 = 0 ∧ (0 : ℝ) ^ 2 / 4 + 0 ^ 2 / 4 - 1 < 0 := by norm_num
example := (splosna_primeri 0 0 (-1)).1 (by norm_num)
example := (splosna_primeri 0 0 0).2.1 (by norm_num)
example := (splosna_primeri (-2) 0 5).2.2 (by norm_num)
/-- Razlaga 3 (RACUN enako): 2x² + 2y² − 8x = 0 delimo z 2: x² + y² − 4x = 0, kar je (x − 2)² + y² = 4; (2x² + 2y² − 8x)/2 = (x − 2)² + y² − 4.
trditev: MAT-SS-3/kroznica#deljenje-z-2
besedilo: »Enačbo $2x^2 + 2y^2 - 8x = 0$ najprej deliš z $2$: $x^2 + y^2 - 4x = 0$. Dopolnjevanje do kvadrata da $(x - 2)^2 + y^2 = 4$.« -/
theorem deljenje_z_2 (x y : ℝ) : (2 * x ^ 2 + 2 * y ^ 2 - 8 * x = 0 ↔ x ^ 2 + y ^ 2 - 4 * x = 0) ∧
    (x ^ 2 + y ^ 2 - 4 * x = 0 ↔ (x - 2) ^ 2 + y ^ 2 = 4) ∧ (2 * x ^ 2 + 2 * y ^ 2 - 8 * x) / 2 = (x - 2) ^ 2 + y ^ 2 - 4 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    by ring⟩

/-! ## Razlaga: premica in krožnica -/
/-- Razlaga 5: kvadratna enačba za x, ki jo dobiš, ko y = kx + n vstaviš v krožnico s središčem (p, q) in polmerom r: (x − p)² + (kx + n − q)² − r² =
(1 + k²)x² + 2(k(n − q) − p)x + p² + (n − q)² − r².
trditev: MAT-SS-3/kroznica#vstavljena
besedilo: »Iz enačbe premice izraziš $y$ in ga vstaviš v enačbo krožnice. Dobiš kvadratno enačbo za $x$.« -/
theorem vstavljena (k n p q r x : ℝ) : (x - p) ^ 2 + (k * x + n - q) ^ 2 - r ^ 2 =
      (1 + k ^ 2) * (x * x) + 2 * (k * (n - q) - p) * x + (p ^ 2 + (n - q) ^ 2 - r ^ 2) := by ring
/-- Razlaga 5: diskriminanta kvadratne enačbe po vstavljanju premice y = kx + n v krožnico. -/
noncomputable def diskr (k n p q r : ℝ) : ℝ := discrim (1 + k ^ 2) (2 * (k * (n - q) - p)) (p ^ 2 + (n - q) ^ 2 - r ^ 2)
/-- Razlaga 5: diskriminanta je 4(1 + k²)(r² − d²), kjer je d = |kp − q + n|/√(1 + k²) razdalja središča od premice y = kx + n.
pomozno -/
theorem diskr_razdalja (k n p q r : ℝ) : diskr k n p q r = 4 * (1 + k ^ 2) * (r ^ 2 - (|k * p - q + n| / Real.sqrt (1 + k ^ 2)) ^ 2) := by
  have h1 : 0 < 1 + k ^ 2 := by positivity
  rw [div_pow, sq_abs, Real.sq_sqrt h1.le, diskr, discrim]
  field_simp
  ring
/-- Razlaga 5, tabela: D > 0 ↔ d < r, D = 0 ↔ d = r, D < 0 ↔ d > r (r > 0).
trditev: MAT-SS-3/kroznica#diskr-in-razdalja
besedilo: »| $D > 0$ | sekanta | $d < r$ | | $D = 0$ | tangenta | $d = r$ | | $D < 0$ | mimobežnica | $d > r$ |« -/
theorem diskr_in_razdalja (k n p q r : ℝ) (hr : 0 < r) : (0 < diskr k n p q r ↔ |k * p - q + n| / Real.sqrt (1 + k ^ 2) < r) ∧
    (diskr k n p q r = 0 ↔ |k * p - q + n| / Real.sqrt (1 + k ^ 2) = r) ∧ (diskr k n p q r < 0 ↔ r < |k * p - q + n| / Real.sqrt (1 + k ^ 2)) := by
  rw [diskr_razdalja]
  set d := |k * p - q + n| / Real.sqrt (1 + k ^ 2)
  have hd : 0 ≤ d := by positivity
  have h1 : 0 < 4 * (1 + k ^ 2) := by positivity
  have e : r ^ 2 - d ^ 2 = (r - d) * (r + d) := by ring
  have hrd : 0 < r + d := by linarith
  refine ⟨?_, ?_, ?_⟩
  · rw [mul_pos_iff_of_pos_left h1, e, mul_pos_iff_of_pos_right hrd, sub_pos]
  · rw [mul_eq_zero, or_iff_right h1.ne', e, mul_eq_zero, or_iff_left hrd.ne', sub_eq_zero, eq_comm]
  · rw [mul_neg_iff, e]
    constructor
    · rintro (⟨_, h⟩ | ⟨h, _⟩)
      · by_contra hc; push Not at hc; nlinarith
      · linarith
    · intro h; left; exact ⟨h1, by nlinarith⟩
example := diskr_in_razdalja 0 0 0 0 1 one_pos
/-- Pomožna: točka (x, y) je na krožnici in na premici y = kx + n natanko tedaj, ko je y = kx + n in x reši vstavljeno kvadratno enačbo.
pomozno -/
theorem sistem_kvadratna (k n p q r x y : ℝ) : ((x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ∧ y = k * x + n) ↔
      (y = k * x + n ∧ (1 + k ^ 2) * (x * x) + 2 * (k * (n - q) - p) * x + (p ^ 2 + (n - q) ^ 2 - r ^ 2) = 0) := by
  constructor
  · rintro ⟨h, rfl⟩; refine ⟨rfl, ?_⟩; rw [← vstavljena]; linarith
  · rintro ⟨rfl, h⟩; refine ⟨?_, rfl⟩; rw [← vstavljena] at h; linarith
/-- Razlaga 5 (in Povzetek, Preveri se, vprašanje 3): premica y = kx + n in krožnica imata pri D < 0 nobene, pri D = 0 natanko eno in pri D > 0
natanko dve skupni točki (mimobežnica, tangenta, sekanta).
trditev: MAT-SS-3/kroznica#lega-premice
besedilo: »Sekanta ima s krožnico dve skupni točki, tangenta eno, mimobežnica nobene.« -/
theorem lega_premice (k n p q r : ℝ) : (diskr k n p q r < 0 → ∀ x y, ¬ ((x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ∧ y = k * x + n)) ∧
    (diskr k n p q r = 0 → ∃ x₀, ∀ x y, ((x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ∧ y = k * x + n) ↔ (x = x₀ ∧ y = k * x₀ + n)) ∧
    (0 < diskr k n p q r → ∃ x₁ x₂, x₁ ≠ x₂ ∧ ∀ x y, ((x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ∧ y = k * x + n) ↔ ((x = x₁ ∨ x = x₂) ∧ y = k * x + n)) := by
  have ha : (1 + k ^ 2) ≠ 0 := by positivity
  refine ⟨fun h x y hxy => ?_, fun h => ?_, fun h => ?_⟩
  · rw [sistem_kvadratna] at hxy
    exact quadratic_ne_zero_of_discrim_ne_sq (fun s hs => by have := sq_nonneg s; unfold diskr at h; linarith) x hxy.2
  · refine ⟨-(2 * (k * (n - q) - p)) / (2 * (1 + k ^ 2)), fun x y => ?_⟩
    rw [sistem_kvadratna, quadratic_eq_zero_iff_of_discrim_eq_zero ha h]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨h2, by rw [h1, h2]⟩
    · rintro ⟨h1, h2⟩; exact ⟨by rw [h2, h1], h1⟩
  · set s := Real.sqrt (diskr k n p q r)
    have hs : diskr k n p q r = s * s := (Real.mul_self_sqrt h.le).symm
    have hs0 : 0 < s := Real.sqrt_pos.2 h
    refine ⟨(-(2 * (k * (n - q) - p)) + s) / (2 * (1 + k ^ 2)), (-(2 * (k * (n - q) - p)) - s) / (2 * (1 + k ^ 2)), ?_, fun x y => ?_⟩
    · intro e
      have h2 : (0 : ℝ) < 2 * (1 + k ^ 2) := by positivity
      rw [div_left_inj₀ h2.ne'] at e
      linarith
    · rw [sistem_kvadratna, quadratic_eq_zero_iff ha hs]
      tauto
example : diskr 0 2 0 0 1 < 0 ∧ diskr 0 1 0 0 1 = 0 ∧ 0 < diskr 0 0 0 0 1 := by unfold diskr discrim; norm_num
example := (lega_premice 0 2 0 0 1).1 (by unfold diskr discrim; norm_num)
example := (lega_premice 0 1 0 0 1).2.1 (by unfold diskr discrim; norm_num)
example := (lega_premice 0 0 0 0 1).2.2 (by unfold diskr discrim; norm_num)
/-- Razlaga 5: množica skupnih točk krožnice (središče (p, q), polmer r) in premice y = kx + n. -/
def skupne (k n p q r : ℝ) : Set (ℝ × ℝ) := {T | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.2 = k * T.1 + n}
/-- Število skupnih točk krožnice in premice y = kx + n je 2, 1 ali 0 natanko pri D > 0, D = 0 oziroma D < 0.
pomozno -/
theorem stevilo_skupnih (k n p q r : ℝ) : (0 < diskr k n p q r ↔ (skupne k n p q r).encard = 2) ∧
    (diskr k n p q r = 0 ↔ (skupne k n p q r).encard = 1) ∧ (diskr k n p q r < 0 ↔ (skupne k n p q r).encard = 0) := by
  obtain ⟨h1, h2, h3⟩ := lega_premice k n p q r
  rcases lt_trichotomy (diskr k n p q r) 0 with h | h | h
  · have e : (skupne k n p q r).encard = 0 :=
      Set.encard_eq_zero.2 (Set.eq_empty_iff_forall_notMem.2 fun T hT => h1 h T.1 T.2 hT)
    rw [e]; simp [h, h.ne, h.le]
  · obtain ⟨x₀, hx⟩ := h2 h
    have e : skupne k n p q r = {(x₀, k * x₀ + n)} := by ext ⟨x, y⟩; exact (hx x y).trans (by simp)
    rw [e, Set.encard_singleton, h]; simp
  · obtain ⟨a, b, hab, hx⟩ := h3 h
    have e : skupne k n p q r = {(a, k * a + n), (b, k * b + n)} := by
      ext ⟨x, y⟩
      refine (hx x y).trans ⟨?_, ?_⟩
      · rintro ⟨rfl | rfl, rfl⟩ <;> simp
      · rintro (h | h) <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj h <;> simp
    rw [e, Set.encard_pair (fun h => hab (Prod.mk.inj h).1)]; simp [h, h.ne', h.le]
/-- Razlaga 5, tabela: D > 0, dve skupni točki (sekanta) in d < r so enakovredni (d je razdalja središča od premice y = kx + n, r > 0).
trditev: MAT-SS-3/kroznica#vrstica-sekanta
besedilo: »| $D > 0$ | sekanta | $d < r$ |« -/
theorem vrstica_sekanta (k n p q r : ℝ) (hr : 0 < r) : (0 < diskr k n p q r ↔ (skupne k n p q r).encard = 2) ∧
    (0 < diskr k n p q r ↔ |k * p - q + n| / √(1 + k ^ 2) < r) := ⟨(stevilo_skupnih k n p q r).1, (diskr_in_razdalja k n p q r hr).1⟩
example := vrstica_sekanta 1 (-2) 3 2 5 (by norm_num)
/-- Razlaga 5, tabela: D = 0, natanko ena skupna točka (tangenta) in d = r so enakovredni (r > 0).
trditev: MAT-SS-3/kroznica#vrstica-tangenta
besedilo: »| $D = 0$ | tangenta | $d = r$ |« -/
theorem vrstica_tangenta (k n p q r : ℝ) (hr : 0 < r) : (diskr k n p q r = 0 ↔ (skupne k n p q r).encard = 1) ∧
    (diskr k n p q r = 0 ↔ |k * p - q + n| / √(1 + k ^ 2) = r) := ⟨(stevilo_skupnih k n p q r).2.1, (diskr_in_razdalja k n p q r hr).2.1⟩
example := vrstica_tangenta 0 1 0 0 1 (by norm_num)
/-- Razlaga 5, tabela: D < 0, nobena skupna točka (mimobežnica) in d > r so enakovredni (r > 0).
trditev: MAT-SS-3/kroznica#vrstica-mimobeznica
besedilo: »| $D < 0$ | mimobežnica | $d > r$ |« -/
theorem vrstica_mimobeznica (k n p q r : ℝ) (hr : 0 < r) : (diskr k n p q r < 0 ↔ (skupne k n p q r).encard = 0) ∧
    (diskr k n p q r < 0 ↔ |k * p - q + n| / √(1 + k ^ 2) > r) := ⟨(stevilo_skupnih k n p q r).2.2, (diskr_in_razdalja k n p q r hr).2.2⟩
example := vrstica_mimobeznica 0 2 0 0 1 (by norm_num)
/-- Razlaga 5: premica ima s krožnico natanko eno skupno točko (je tangenta). -/
def jeTangenta (k n p q r : ℝ) : Prop := ∃ x₀, ∀ x y, ((x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ∧ y = k * x + n) ↔ (x = x₀ ∧ y = k * x₀ + n)
/-- Skupne točke krožnice in navpične premice x = c so 2, 1 ali 0 natanko pri |c − p| < r, = r oziroma > r (r > 0).
pomozno -/
theorem navpicna (c p q r : ℝ) (hr : 0 < r) : (|c - p| < r ↔ {T : ℝ × ℝ | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.1 = c}.encard = 2) ∧
    (|c - p| = r ↔ {T : ℝ × ℝ | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.1 = c}.encard = 1) ∧
    (r < |c - p| ↔ {T : ℝ × ℝ | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.1 = c}.encard = 0) := by
  have k : (c - p) ^ 2 = |c - p| ^ 2 := (sq_abs _).symm
  have h0 := abs_nonneg (c - p)
  rcases lt_trichotomy (|c - p|) r with h | h | h
  · have hs : 0 < r ^ 2 - (c - p) ^ 2 := by rw [k]; nlinarith
    have hs2 := Real.sq_sqrt hs.le
    have hs0 := Real.sqrt_pos.2 hs
    have e : {T : ℝ × ℝ | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.1 = c} =
        {(c, q + √(r ^ 2 - (c - p) ^ 2)), (c, q - √(r ^ 2 - (c - p) ^ 2))} := by
      ext ⟨x, y⟩
      simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq]
      constructor
      · rintro ⟨h1, rfl⟩
        rcases (sq_eq_sq_iff_eq_or_eq_neg (a := y - q)).1 (by rw [hs2]; linarith) with h | h
        · exact Or.inl ⟨rfl, by linarith⟩
        · exact Or.inr ⟨rfl, by linarith⟩
      · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> exact ⟨by linarith, rfl⟩
    rw [e, Set.encard_pair (fun h => by have := (Prod.mk.inj h).2; linarith)]; simp [h, h.ne, h.le]
  · have e : {T : ℝ × ℝ | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.1 = c} = {(c, q)} := by
      ext ⟨x, y⟩
      simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq]
      constructor
      · rintro ⟨h1, rfl⟩
        rw [k, h] at h1
        exact ⟨rfl, sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (by linarith : (y - q) ^ 2 = 0))⟩
      · rintro ⟨rfl, rfl⟩; exact ⟨by rw [k, h]; ring, rfl⟩
    rw [e, Set.encard_singleton, h]; simp
  · have e : {T : ℝ × ℝ | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.1 = c}.encard = 0 := by
      refine Set.encard_eq_zero.2 (Set.eq_empty_iff_forall_notMem.2 ?_)
      rintro ⟨x, y⟩ ⟨h1, h2⟩
      simp only at h1 h2
      rw [h2, k] at h1; nlinarith [sq_nonneg (y - q)]
    rw [e]; simp [h, h.ne', h.le]
/-- Razlaga 5: premica (y = kx + n ali navpična x = c), ki je od središča oddaljena manj kot r, seka krožnico v dveh točkah, premica na razdalji r pa
ima z njo eno samo skupno točko (r > 0).
trditev: MAT-SS-3/kroznica#slika-pravokotnica
besedilo: »Če je ta krajša od polmera, premica gre skozi notranjost kroga in krožnico seka dvakrat. Če je enaka polmeru, se je le dotakne.« -/
theorem slika_pravokotnica (k n c p q r : ℝ) (hr : 0 < r) : ((|k * p - q + n| / √(1 + k ^ 2) < r ↔ (skupne k n p q r).encard = 2) ∧
      (|k * p - q + n| / √(1 + k ^ 2) = r ↔ (skupne k n p q r).encard = 1)) ∧
    (|c - p| < r ↔ {T : ℝ × ℝ | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.1 = c}.encard = 2) ∧
    (|c - p| = r ↔ {T : ℝ × ℝ | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.1 = c}.encard = 1) :=
  ⟨⟨(vrstica_sekanta k n p q r hr).2.symm.trans (vrstica_sekanta k n p q r hr).1,
    (vrstica_tangenta k n p q r hr).2.symm.trans (vrstica_tangenta k n p q r hr).1⟩, (navpicna c p q r hr).1, (navpicna c p q r hr).2.1⟩
example := slika_pravokotnica 1 (-2) 8 3 2 5 (by norm_num)
/-- Razlaga 5: premica y = kx + n je tangenta (ena sama skupna točka) natanko tedaj, ko je D = 0.
trditev: MAT-SS-3/kroznica#tangenta-iff
besedilo: »Diskriminanta $0$ ali $d = r$: **tangenta**.« -/
theorem tangenta_iff (k n p q r : ℝ) : jeTangenta k n p q r ↔ diskr k n p q r = 0 := by
  obtain ⟨h1, h2, h3⟩ := lega_premice k n p q r
  constructor
  · rintro ⟨x₀, hx₀⟩
    rcases lt_trichotomy (diskr k n p q r) 0 with h | h | h
    · exact absurd ((hx₀ x₀ _).2 ⟨rfl, rfl⟩) (h1 h x₀ _)
    · exact h
    · obtain ⟨a, b, hab, hx⟩ := h3 h
      have ha := ((hx₀ a (k * a + n)).1 ((hx a _).2 ⟨Or.inl rfl, rfl⟩)).1
      have hb := ((hx₀ b (k * b + n)).1 ((hx b _).2 ⟨Or.inr rfl, rfl⟩)).1
      exact absurd (ha.trans hb.symm) hab
  · exact h2
/-- Razlaga 5, premisli: premica skozi središče (y = q + k(x − p)) ima razdaljo d = 0 < r, zato je sekanta (dve skupni točki); presečišči sta
simetrični glede na S (krajišči premera).
trditev: MAT-SS-3/kroznica#premica-skozi-sredisce
besedilo: »Natanko dve. Razdalja od središča do premice je $d = 0$, kar je manj od vsakega polmera, zato je premica sekanta. Presečišči sta krajišči premera.« -/
theorem premica_skozi_sredisce (k p q r : ℝ) (hr : 0 < r) : 0 < diskr k (q - k * p) p q r ∧
    ∀ x y, ((x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ∧ y = k * x + (q - k * p)) →
      ((2 * p - x - p) ^ 2 + (2 * q - y - q) ^ 2 = r ^ 2 ∧ 2 * q - y = k * (2 * p - x) + (q - k * p)) := by
  refine ⟨?_, fun x y ⟨h1, h2⟩ => ⟨by linear_combination h1, by linear_combination -h2⟩⟩
  rw [(diskr_in_razdalja k _ p q r hr).1]
  have : k * p - q + (q - k * p) = 0 := by ring
  rw [this, abs_zero, zero_div]; exact hr
example : 0 < diskr 1 (0 - 1 * 0) 0 0 1 := (premica_skozi_sredisce 1 0 0 1 one_pos).1
/-- Razlaga 6 in ustno vprašanje 3: tangenta v točki T(x₀, y₀) krožnice je pravokotna na polmer ST: premica (x₀ − p)(x − x₀) + (y₀ − q)(y − y₀) = 0
ima s krožnico le skupno točko T.
trditev: MAT-SS-3/kroznica#tangenta-v-tocki
besedilo: »Za središče $S(p, q)$ in dotikališče $T(x_0, y_0)$ je zato enačba tangente $(x_0 - p)(x - x_0) + (y_0 - q)(y - y_0) = 0$, saj je skalarni produkt vektorja $\overrightarrow{ST}$ in vektorja od $T$ do poljubne točke $(x, y)$ tangente enak $0$.« -/
theorem tangenta_v_tocki (p q r x₀ y₀ : ℝ) (hT : (x₀ - p) ^ 2 + (y₀ - q) ^ 2 = r ^ 2) (x y : ℝ) :
    ((x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ∧ (x₀ - p) * (x - x₀) + (y₀ - q) * (y - y₀) = 0) ↔ (x = x₀ ∧ y = y₀) := by
  constructor
  · rintro ⟨h1, h2⟩
    have e : (x - x₀) ^ 2 + (y - y₀) ^ 2 = 0 := by linear_combination h1 - 2 * h2 - hT
    have a := sq_nonneg (x - x₀)
    have b := sq_nonneg (y - y₀)
    have ha : (x - x₀) ^ 2 = 0 := by linarith
    have hb : (y - y₀) ^ 2 = 0 := by linarith
    exact ⟨by have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 ha; linarith,
      by have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 hb; linarith⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨hT, by ring⟩
example : ((4 : ℝ) - 1) ^ 2 + (2 - -2) ^ 2 = 5 ^ 2 := by norm_num
example :=
  have w : ((4 : ℝ) - 1) ^ 2 + (2 - -2) ^ 2 = 5 ^ 2 := by norm_num
  tangenta_v_tocki (hT := w)
/-- Ustno vprašanje 3: tangenta v T je od središča oddaljena natanko r (r > 0).
trditev: MAT-SS-3/kroznica#tangenta-razdalja
besedilo: »Enakovredno je tangenta premica, ki je od središča oddaljena natanko $r$« -/
theorem tangenta_razdalja (p q r x₀ y₀ : ℝ) (hr : 0 < r) (hT : (x₀ - p) ^ 2 + (y₀ - q) ^ 2 = r ^ 2) :
    |(x₀ - p) * (p - x₀) + (y₀ - q) * (q - y₀)| / Real.sqrt ((x₀ - p) ^ 2 + (y₀ - q) ^ 2) = r := by
  have e : (x₀ - p) * (p - x₀) + (y₀ - q) * (q - y₀) = -r ^ 2 := by linear_combination -hT
  rw [e, hT, Real.sqrt_sq hr.le, abs_neg, abs_of_nonneg (sq_nonneg r)]
  field_simp
example : |((4 : ℝ) - 1) * (1 - 4) + (2 - -2) * (-2 - 2)| / Real.sqrt ((4 - 1) ^ 2 + (2 - -2) ^ 2) = 5 :=
  tangenta_razdalja 1 (-2) 5 4 2 (by norm_num) (by norm_num)
/-- Razlaga 7: skupne točke premice y = mx + n s parabolo y = ax² + bx + c so rešitve ax² + (b − m)x + (c − n) = 0, s hiperbolo y = k/x (k ≠ 0) pa
rešitve mx² + nx − k = 0 (te same dajo x ≠ 0).
trditev: MAT-SS-3/kroznica#premica-krivulja
besedilo: »Enako dobiš presečišča premice s parabolo $y = ax^2 + bx + c$ ali s hiperbolo $y = \frac{k}{x}$« -/
theorem premica_krivulja (a b c k m n x y : ℝ) (hk : k ≠ 0) :
    ((y = m * x + n ∧ y = a * x ^ 2 + b * x + c) ↔ (y = m * x + n ∧ a * x ^ 2 + (b - m) * x + (c - n) = 0)) ∧
    ((y = m * x + n ∧ x ≠ 0 ∧ y = k / x) ↔ (y = m * x + n ∧ m * x ^ 2 + n * x - k = 0)) := by
  constructor <;> refine and_congr_right fun h => ?_
  · rw [h]; constructor <;> intro h <;> linarith
  · refine ⟨fun ⟨hx, h2⟩ => ?_, fun h2 => ?_⟩
    · rw [h, eq_div_iff hx] at h2; linarith
    · have hx : x ≠ 0 := by rintro rfl; apply hk; linarith
      exact ⟨hx, by rw [eq_div_iff hx, h]; linarith⟩
example := premica_krivulja 1 0 0 12 1 1 3 4 (by norm_num)
/-- Razlaga 7: pri dveh krožnicah enačbi odšteješ; kvadrata se odštejeta in ostane premica 2(p₂ − p₁)x + 2(q₂ − q₁)y = r₁² − r₂² − p₁² + p₂² − q₁² +
q₂² skozi obe presečišči.
trditev: MAT-SS-3/kroznica#dve-kroznici
besedilo: »Pri dveh krožnicah enačbi odšteješ. Kvadrata se odštejeta in ostane premica skozi obe presečišči. Nato nadaljuješ kot v bloku 5.« -/
theorem dve_kroznici (x y p₁ q₁ r₁ p₂ q₂ r₂ : ℝ) : ((x - p₁) ^ 2 + (y - q₁) ^ 2 = r₁ ^ 2 ∧ (x - p₂) ^ 2 + (y - q₂) ^ 2 = r₂ ^ 2) ↔
      ((x - p₁) ^ 2 + (y - q₁) ^ 2 = r₁ ^ 2 ∧ 2 * (p₂ - p₁) * x + 2 * (q₂ - q₁) * y = r₁ ^ 2 - r₂ ^ 2 - p₁ ^ 2 + p₂ ^ 2 - q₁ ^ 2 + q₂ ^ 2) := by
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linear_combination h1 - h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linear_combination h1 - h2⟩
/-- Razlaga 7 (parabola y = ax², a ≠ 0): iz parabole je x² = y/a; vstavljeno v enačbo krožnice (x − p)² + (y − q)² = r² s p = 0 da enačbo za y: y/a +
(y − q)² = r².
trditev: MAT-SS-3/kroznica#parabola-vstavi
besedilo: »Pri paraboli $y = ax^2$ izraziš $x^2 = \frac{y}{a}$ in ga vstaviš v enačbo krožnice. Dobiš kvadratno enačbo za $y$.« -/
theorem parabola_vstavi (x y a q r : ℝ) (ha : a ≠ 0) : (x ^ 2 + (y - q) ^ 2 = r ^ 2 ∧ y = a * x ^ 2) ↔
      (y / a + (y - q) ^ 2 = r ^ 2 ∧ x ^ 2 = y / a) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hx : x ^ 2 = y / a := by rw [h2]; field_simp
    exact ⟨by rw [← hx]; exact h1, hx⟩
  · rintro ⟨h1, h2⟩
    refine ⟨by rw [h2]; exact h1, ?_⟩
    rw [h2]; field_simp
example : ((3 : ℝ) ^ 2 + (4 - 0) ^ 2 = 5 ^ 2 ∧ (4 : ℝ) = 4 / 9 * 3 ^ 2) ↔ ((4 : ℝ) / (4 / 9) + (4 - 0) ^ 2 = 5 ^ 2 ∧ (3 : ℝ) ^ 2 = 4 / (4 / 9)) :=
  parabola_vstavi 3 4 (4 / 9) 0 5 (by norm_num)
/-- Razlaga 7: rešitev za y z x² = y/a < 0 ne da nobene točke, z y/a = 0 eno (x = 0), z y/a > 0 dve, simetrični glede na os y (x = ±√(y/a)).
trditev: MAT-SS-3/kroznica#parabola-tocke
besedilo: »Pri paraboli rešitev za $y$, pri kateri je $x^2$ negativen, ne da nobene točke. Rešitev s pozitivnim $x^2$ da dve točki, simetrični glede na os $y$, rešitev z $x^2 = 0$ eno samo.« -/
theorem parabola_tocke (x c : ℝ) : (c < 0 → x ^ 2 ≠ c) ∧ (c = 0 → (x ^ 2 = c ↔ x = 0)) ∧
    (0 < c → (x ^ 2 = c ↔ x = Real.sqrt c ∨ x = -Real.sqrt c)) := by
  refine ⟨fun h e => by nlinarith [sq_nonneg x], fun h => by rw [h]; exact pow_eq_zero_iff two_ne_zero,
    fun h => ?_⟩
  have hs : Real.sqrt c ^ 2 = c := Real.sq_sqrt h.le
  constructor
  · intro e
    have : (x - Real.sqrt c) * (x + Real.sqrt c) = 0 := by linear_combination e - hs
    rcases mul_eq_zero.1 this with f | f
    · left; linarith
    · right; linarith
  · rintro (e | e)
    · rw [e]; exact hs
    · rw [e, neg_sq]; exact hs
example : ((-1 : ℝ) < 0 → (2 : ℝ) ^ 2 ≠ -1) ∧ ((0 : ℝ) = 0 → ((0 : ℝ) ^ 2 = 0 ↔ (0 : ℝ) = 0)) ∧
    ((0 : ℝ) < 9 → ((3 : ℝ) ^ 2 = 9 ↔ (3 : ℝ) = Real.sqrt 9 ∨ (3 : ℝ) = -Real.sqrt 9)) :=
  parabola_tocke 3 9 |>.2.2 |> fun h => ⟨fun _ => by norm_num, fun _ => by norm_num, h⟩
example := (parabola_tocke 2 (-1)).1 (by norm_num)
example := (parabola_tocke 0 0).2.1 rfl
example := (parabola_tocke 3 9).2.2 (by norm_num)

/-! ## Primer 1 -/
/-- Primer 1, obrazec (r > 0): točka je znotraj kroga, na krožnici ali zunaj kroga natanko tedaj, ko je leva stran manjša od r², enaka r² ali večja od
r².
trditev: MAT-SS-3/kroznica#obrazec-lega
besedilo: »$(x - p)^2 + (y - q)^2 = r^2$; lego točke dobiš s primerjavo leve strani z $r^2$.« -/
theorem obrazec_lega (x y p q r : ℝ) (hr : 0 < r) : (!₂[x, y] ∈ Metric.sphere !₂[p, q] r ↔ (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2) ∧
    (!₂[x, y] ∈ Metric.ball !₂[p, q] r ↔ (x - p) ^ 2 + (y - q) ^ 2 < r ^ 2) ∧
    (!₂[x, y] ∉ Metric.closedBall !₂[p, q] r ↔ (x - p) ^ 2 + (y - q) ^ 2 > r ^ 2) := by
  have h := lega_tocke x y p q r hr.le
  exact ⟨na_kroznici hr.le x y p q, by rw [Metric.mem_ball, razdalja]; exact h.1,
    by rw [Metric.mem_closedBall, razdalja, not_le]; exact h.2.2⟩
example := obrazec_lega 1 6 (-2) 3 4 (by norm_num)
/-- Primer 1, korak 1 in Pogoste napake: (x + 2)² + (y − 3)² = 16 je krožnica s S(−2, 3) in r = 4 (ne S(2, −3)).
trditev: MAT-SS-3/kroznica#primer1-enacba
besedilo: »Vstavimo $p = -2$ in $q = 3$. Minus in minus dasta plus, zato: $(x + 2)^2 + (y - 3)^2 = 16$ je enačba roba.« -/
theorem primer1_enacba (x y : ℝ) : (x + 2) ^ 2 + (y - 3) ^ 2 = 16 ↔ (x - (-2)) ^ 2 + (y - 3) ^ 2 = 4 ^ 2 := by
  constructor <;> intro h <;> linear_combination h
/-- Primer 1, korak 2: leva stran enačbe roba v točki A(1, 6) je (1 + 2)² + (6 − 3)² = 18.
trditev: MAT-SS-3/kroznica#primer1-leva
besedilo: »Za točko $A$ izračunamo levo stran: $(1 + 2)^2 + (6 - 3)^2 = 18$.« -/
theorem primer1_leva : ((1 : ℝ) - -2) ^ 2 + (6 - 3) ^ 2 = (1 + 2) ^ 2 + (6 - 3) ^ 2 ∧ ((1 : ℝ) + 2) ^ 2 + (6 - 3) ^ 2 = 18 := by norm_num
/-- Primer 1, korak 3: 18 > 16 = 4², zato A(1, 6) ni v krogu s središčem (−2, 3) in polmerom 4.
trditev: MAT-SS-3/kroznica#primer1-zunaj
besedilo: »Primerjamo: $18$ je več od $r^2 = 16$, torej je $A$ zunaj kroga.« -/
theorem primer1_zunaj : (18 : ℝ) > 16 ∧ (4 : ℝ) ^ 2 = 16 ∧ !₂[(1 : ℝ), 6] ∉ Metric.closedBall !₂[(-2 : ℝ), 3] 4 :=
  ⟨by norm_num, by norm_num, (obrazec_lega 1 6 (-2) 3 4 (by norm_num)).2.2.2 (by norm_num)⟩
/-- Primer 1, koraka 2–4: za A(1, 6) je (1 + 2)² + (6 − 3)² = 18 > 16, A je zunaj; razdalja √18 ≈ 4,24 km.
trditev: MAT-SS-3/kroznica#primer1-a
besedilo: »Odgovor: rob območja je krožnica $(x + 2)^2 + (y - 3)^2 = 16$; vas $A$ ni v dosegu, a je blizu roba ($\sqrt{18} \approx 4{,}24\,\mathrm{km}$ od oddajnika).« -/
theorem primer1_A : ((1 : ℝ) + 2) ^ 2 + (6 - 3) ^ 2 = 18 ∧ (16 : ℝ) < 18 ∧ |Real.sqrt 18 - 424 / 100| < 5 / 1000 := by
  refine ⟨by norm_num, by norm_num, koren_priblizno (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-! ## Primer 2 -/
/-- Primer 2, obrazec: x² + Dx = (x + D/2)² − D²/4.
trditev: MAT-SS-3/kroznica#obrazec-kvadrat
besedilo: »Dopolnjevanje do popolnega kvadrata: $x^2 + Dx = \left(x + \frac{D}{2}\right)^2 - \frac{D^2}{4}$« -/
theorem obrazec_kvadrat (x D : ℝ) : x ^ 2 + D * x = (x + D / 2) ^ 2 - D ^ 2 / 4 := by ring
/-- Primer 2, korak 1: x² − 6x = (x − 3)² − 9, polovica od −6 je −3.
trditev: MAT-SS-3/kroznica#primer2-x
besedilo: »Člene z $x$: $x^2 - 6x = (x - 3)^2 - 9$, ker je polovica od $-6$ enaka $-3$.« -/
theorem primer2_x (x : ℝ) : x ^ 2 - 6 * x = (x - 3) ^ 2 - 9 ∧ (-6 : ℝ) / 2 = -3 := ⟨by ring, by norm_num⟩
/-- Primer 2, korak 2: y² + 4y = (y + 2)² − 4, polovica od 4 je 2.
trditev: MAT-SS-3/kroznica#primer2-y
besedilo: »Člene z $y$: $y^2 + 4y = (y + 2)^2 - 4$, ker je polovica od $4$ enaka $2$.« -/
theorem primer2_y (y : ℝ) : y ^ 2 + 4 * y = (y + 2) ^ 2 - 4 ∧ (4 : ℝ) / 2 = 2 := ⟨by ring, by norm_num⟩
/-- Primer 2, korak 3: enačba x² + y² − 6x + 4y − 12 = 0 postane (x − 3)² − 9 + (y + 2)² − 4 − 12 = 0.
trditev: MAT-SS-3/kroznica#primer2-vstavimo
besedilo: »Vstavimo v enačbo: $(x - 3)^2 - 9 + (y + 2)^2 - 4 - 12 = 0$.« -/
theorem primer2_vstavimo (x y : ℝ) : x ^ 2 + y ^ 2 - 6 * x + 4 * y - 12 = 0 ↔ (x - 3) ^ 2 - 9 + (y + 2) ^ 2 - 4 - 12 = 0 := by
  constructor <;> intro h <;> linarith
/-- Primer 2, korak 4: števila prenesemo na desno, 9 + 4 + 12 = 25.
trditev: MAT-SS-3/kroznica#primer2-desna
besedilo: »Števila prenesemo na desno, desna stran je $9 + 4 + 12 = 25$, torej enačba $(x - 3)^2 + (y + 2)^2 = 25$.« -/
theorem primer2_desna (x y : ℝ) : ((x - 3) ^ 2 - 9 + (y + 2) ^ 2 - 4 - 12 = 0 ↔ (x - 3) ^ 2 + (y + 2) ^ 2 = 9 + 4 + 12) ∧
    (9 : ℝ) + 4 + 12 = 25 ∧ (x ^ 2 + y ^ 2 - 6 * x + 4 * y - 12 = 0 ↔ (x - 3) ^ 2 + (y + 2) ^ 2 = 25) := by
  refine ⟨?_, by norm_num, ?_⟩ <;> constructor <;> intro h <;> linarith
/-- Primer 2, koraki 1–5: x² − 6x = (x − 3)² − 9, y² + 4y = (y + 2)² − 4, 9 + 4 + 12 = 25, enačba je (x − 3)² + (y + 2)² = 25: S(3, −2), r = √25 = 5.
trditev: MAT-SS-3/kroznica#primer2
besedilo: »Odgovor: središče je $S(3, -2)$, polmer je $r = \sqrt{25} = 5$.« -/
theorem primer2 (x y : ℝ) : x ^ 2 - 6 * x = (x - 3) ^ 2 - 9 ∧ y ^ 2 + 4 * y = (y + 2) ^ 2 - 4 ∧
    (x ^ 2 + y ^ 2 - 6 * x + 4 * y - 12 = 0 ↔ (x - 3) ^ 2 - 9 + (y + 2) ^ 2 - 4 - 12 = 0) ∧
    ((x - 3) ^ 2 - 9 + (y + 2) ^ 2 - 4 - 12 = 0 ↔ (x - 3) ^ 2 + (y + 2) ^ 2 = 9 + 4 + 12) ∧ (9 + 4 + 12 : ℝ) = 25 ∧ Real.sqrt 25 = 5 := by
  refine ⟨by ring, by ring, ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩, by norm_num, ?_⟩
  rw [show (25 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Primer 3: Nikina cesta -/
/-- Primer 3, obrazec: dolžina daljice P₁P₂ je √((x₂ − x₁)² + (y₂ − y₁)²).
trditev: MAT-SS-3/kroznica#obrazec-daljica
besedilo: »dolžina daljice $P_1 P_2$ je $s = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$.« -/
theorem obrazec_daljica (x₁ y₁ x₂ y₂ : ℝ) : dist !₂[x₁, y₁] !₂[x₂, y₂] = √((x₂ - x₁) ^ 2 + (y₂ - y₁) ^ 2) := by rw [dist_comm, razdalja]
/-- Primer 3, korak 1: pri y = x − 2 je y − 2 = x − 4, zato krožnica da (x − 3)² + (x − 4)² = 25.
trditev: MAT-SS-3/kroznica#primer3-vstavimo
besedilo: »Vstavimo $y = x - 2$, tedaj je $y - 2 = x - 4$ in dobimo enačbo $(x - 3)^2 + (x - 4)^2 = 25$.« -/
theorem primer3_vstavimo (x y : ℝ) : ((x - 3) ^ 2 + (y - 2) ^ 2 = 25 ∧ y = x - 2) ↔ (y - 2 = x - 4 ∧ (x - 3) ^ 2 + (x - 4) ^ 2 = 25) := by
  constructor <;> rintro ⟨h1, h2⟩
  · have h : y - 2 = x - 4 := by linarith
    exact ⟨h, h ▸ h1⟩
  · exact ⟨h1 ▸ h2, by linarith⟩
/-- Primer 3, korak 2: (x − 3)² + (x − 4)² = 25 ↔ x² − 6x + 9 + x² − 8x + 16 = 25 ↔ 2x² − 14x = 0.
trditev: MAT-SS-3/kroznica#primer3-uredimo
besedilo: »Odpravimo oklepaje: $x^2 - 6x + 9 + x^2 - 8x + 16 = 25$, torej enačba $2x^2 - 14x = 0$.« -/
theorem primer3_uredimo (x : ℝ) : ((x - 3) ^ 2 + (x - 4) ^ 2 = 25 ↔ x ^ 2 - 6 * x + 9 + x ^ 2 - 8 * x + 16 = 25) ∧
    (x ^ 2 - 6 * x + 9 + x ^ 2 - 8 * x + 16 = 25 ↔ 2 * x ^ 2 - 14 * x = 0) := by constructor <;> constructor <;> intro h <;> linarith
/-- Primer 3, koraki 1–4 (RACUN): presečišči krožnice (x − 3)² + (y − 2)² = 25 in premice y = x − 2 sta natanko P₁(0, −2) in P₂(7, 5) (koraki: (x −
3)² + (x − 4)² = 25, 2x² − 14x = 0, 2x(x − 7) = 0).
trditev: MAT-SS-3/kroznica#primer3
besedilo: »Pripadajoča $y$ iz premice: $y_1 = 0 - 2 = -2$ in $y_2 = 7 - 2 = 5$. Presečišči sta $P_1(0, -2)$ in $P_2(7, 5)$.« -/
theorem primer3 (x y : ℝ) : ((x - 3) ^ 2 + (y - 2) ^ 2 = 25 ∧ y = x - 2) ↔ ((x = 0 ∧ y = -2) ∨ (x = 7 ∧ y = 5)) := by
  constructor
  · rintro ⟨h, rfl⟩
    have k1 : (x - 3) ^ 2 + (x - 4) ^ 2 = 25 := by linear_combination h
    have k2 : x ^ 2 - 6 * x + 9 + x ^ 2 - 8 * x + 16 = 25 := by linear_combination k1
    have k3 : 2 * x ^ 2 - 14 * x = 0 := by linear_combination k2
    have k4 : 2 * x * (x - 7) = 0 := by linear_combination k3
    rcases mul_eq_zero.1 k4 with e | e
    · left; constructor <;> linarith
    · right; constructor <;> linarith
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
/-- Primer 3, korak 5: P₂(7, 5) ustreza enačbi krožnice, (7 − 3)² + (5 − 2)² = 4² + 3² = 25.
trditev: MAT-SS-3/kroznica#primer3-preizkus
besedilo: »Preverimo $P_2$ v enačbi krožnice: $4^2 + 3^2 = 25$. Drži.« -/
theorem primer3_preizkus : ((7 : ℝ) - 3) ^ 2 + (5 - 2) ^ 2 = 4 ^ 2 + 3 ^ 2 ∧ (4 : ℝ) ^ 2 + 3 ^ 2 = 25 := by norm_num
/-- Primer 3, korak 6: razdalja med P₁(0, −2) in P₂(7, 5) je √(7² + 7²) = √98 ≈ 9,9; obe koordinati se spremenita za 7.
trditev: MAT-SS-3/kroznica#primer3-s
besedilo: »Dolžina: $s = \sqrt{7^2 + 7^2} = \sqrt{98} \approx 9{,}9$, ker se $x$ in $y$ oba spremenita za $7$.« -/
theorem primer3_s : (7 : ℝ) - 0 = 7 ∧ (5 : ℝ) - -2 = 7 ∧ dist !₂[(0 : ℝ), -2] !₂[(7 : ℝ), 5] = √(7 ^ 2 + 7 ^ 2) ∧
    √((7 : ℝ) ^ 2 + 7 ^ 2) = √98 ∧ |√(98 : ℝ) - 9.9| < 0.05 := by
  refine ⟨by norm_num, by norm_num, by rw [obrazec_daljica]; norm_num, by norm_num, koren_priblizno ?_ ?_ ?_ ?_⟩ <;> norm_num
/-- Primer 3, koraka 5–6: preizkus P₂: 4² + 3² = 25; dolžina s = √(7² + 7²) = √98 ≈ 9,9 km.
trditev: MAT-SS-3/kroznica#primer3-dolzina
besedilo: »Preverimo $P_2$ v enačbi krožnice: $4^2 + 3^2 = 25$. Drži. 6. Dolžina: $s = \sqrt{7^2 + 7^2} = \sqrt{98} \approx 9{,}9$, ker se $x$ in $y$ oba spremenita za $7$.« -/
theorem primer3_dolzina : ((7 : ℝ) - 3) ^ 2 + (5 - 2) ^ 2 = 4 ^ 2 + 3 ^ 2 ∧ (4 : ℝ) ^ 2 + 3 ^ 2 = 25 ∧
    Real.sqrt ((7 - 0) ^ 2 + (5 - -2) ^ 2) = Real.sqrt (7 ^ 2 + 7 ^ 2) ∧ (7 : ℝ) ^ 2 + 7 ^ 2 = 98 ∧ |Real.sqrt 98 - 99 / 10| < 5 / 100 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num,
    koren_priblizno (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
/-- Primer 3, korak 3: dve rešitvi pomenita sekanto (D > 0 za y = 1·x − 2).
trditev: MAT-SS-3/kroznica#primer3-sekanta
besedilo: »Izpostavimo: $2x(x - 7) = 0$, rešitvi sta $x_1 = 0$ in $x_2 = 7$. Dve rešitvi pomenita sekanto.« -/
theorem primer3_sekanta : 0 < diskr 1 (-2) 3 2 5 := by unfold diskr discrim; norm_num

/-! ## Primer 4 -/
/-- Primer 4, korak 1: iz 4x + 3y = 43 je y = (43 − 4x)/3 in y − 2 = (37 − 4x)/3.
trditev: MAT-SS-3/kroznica#primer4-y
besedilo: »Iz premice: $y = \frac{43 - 4x}{3}$, zato je $y - 2 = \frac{37 - 4x}{3}$.« -/
theorem primer4_y (x y : ℝ) : (4 * x + 3 * y = 43 ↔ y = (43 - 4 * x) / 3) ∧ (4 * x + 3 * y = 43 ↔ y - 2 = (37 - 4 * x) / 3) := by
  constructor <;> constructor <;> intro h <;> linarith
/-- Primer 4, korak 2: na premici je enačba krožnice enakovredna 9(x − 3)² + (37 − 4x)² = 225.
trditev: MAT-SS-3/kroznica#primer4-vstavimo
besedilo: »Vstavimo in pomnožimo z $9$, da odpravimo ulomek: dobimo enačbo $9(x - 3)^2 + (37 - 4x)^2 = 225$.« -/
theorem primer4_vstavimo (x y : ℝ) (h : 4 * x + 3 * y = 43) : (x - 3) ^ 2 + (y - 2) ^ 2 = 25 ↔ 9 * (x - 3) ^ 2 + (37 - 4 * x) ^ 2 = 225 := by
  rw [((primer4_y x y).2.1 h)]; constructor <;> intro h <;> linarith
example := primer4_vstavimo 7 5 (by norm_num)
/-- Primer 4, korak 3: ureditev enačbe in deljenje s 25.
trditev: MAT-SS-3/kroznica#primer4-uredimo
besedilo: »Odpravimo oklepaje in uredimo: $25x^2 - 350x + 1225 = 0$; delimo s $25$ in dobimo enačbo $x^2 - 14x + 49 = 0$.« -/
theorem primer4_uredimo (x : ℝ) : (9 * (x - 3) ^ 2 + (37 - 4 * x) ^ 2 = 225 ↔ 25 * x ^ 2 - 350 * x + 1225 = 0) ∧
    (25 * x ^ 2 - 350 * x + 1225 = 0 ↔ x ^ 2 - 14 * x + 49 = 0) := by constructor <;> constructor <;> intro h <;> linarith
/-- Primer 4 in premisli: premica 4x + 3y = 43 se krožnice (x − 3)² + (y − 2)² = 25 dotakne le v (7, 5) (koraki: 9(x − 3)² + (37 − 4x)² = 225, 25x² −
350x + 1225 = 0, x² − 14x + 49 = 0).
trditev: MAT-SS-3/kroznica#primer4
besedilo: »Rešitev je $x = 7$, iz premice $y = 5$. Pot se območja signala le dotakne v točki $(7, 5)$.« -/
theorem primer4 (x y : ℝ) : ((x - 3) ^ 2 + (y - 2) ^ 2 = 25 ∧ 4 * x + 3 * y = 43) ↔ (x = 7 ∧ y = 5) := by
  constructor
  · rintro ⟨h, hl⟩
    have hy : y = (43 - 4 * x) / 3 := by linarith
    have hy2 : y - 2 = (37 - 4 * x) / 3 := by rw [hy]; ring
    have k2 : 9 * (x - 3) ^ 2 + (37 - 4 * x) ^ 2 = 225 := by
      have : (x - 3) ^ 2 + ((37 - 4 * x) / 3) ^ 2 = 25 := by rw [← hy2]; exact h
      linear_combination 9 * this
    have k3 : 25 * x ^ 2 - 350 * x + 1225 = 0 := by linear_combination k2
    have k3' : x ^ 2 - 14 * x + 49 = 0 := by linear_combination k3 / 25
    have : (x - 7) ^ 2 = 0 := by linear_combination k3'
    have hx : x = 7 := by have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this; linarith
    exact ⟨hx, by rw [hx] at hl; linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num
/-- Primer 4, premisli: diskriminanta 14² − 4·49 = 0 (tangenta); ST = (4, 3) je pravokoten na smer (3, −4).
trditev: MAT-SS-3/kroznica#primer4-premisli
besedilo: »Diskriminanta je $14^2 - 4 \cdot 49 = 0$, zato je premica tangenta.« -/
theorem primer4_premisli : (14 : ℝ) ^ 2 - 4 * 49 = 0 ∧ ((7 : ℝ) - 3, (5 : ℝ) - 2) = (4, 3) ∧ (4 : ℝ) * 3 + 3 * (-4) = 0 := by norm_num

/-! ## Primer 5: krožnica in parabola -/
/-- Primer 5, obrazec: iz y = 4/9·x² je x² = 9y/4; k danemu y obstaja točka parabole natanko tedaj, ko je 9y/4 ≥ 0.
trditev: MAT-SS-3/kroznica#obrazec-parabola
besedilo: »Iz parabole $x^2 = \frac{9y}{4}$ vstavi v enačbo krožnice; vsak $y$ da točke le, če je $x^2 \ge 0$.« -/
theorem obrazec_parabola (y : ℝ) : (∀ x : ℝ, y = 4 / 9 * x ^ 2 ↔ x ^ 2 = 9 * y / 4) ∧ ((∃ x : ℝ, x ^ 2 = 9 * y / 4) ↔ 9 * y / 4 ≥ 0) :=
  ⟨fun x => by constructor <;> intro h <;> linarith, fun ⟨x, h⟩ => h ▸ sq_nonneg x, fun h => ⟨_, Real.sq_sqrt h⟩⟩
/-- Primer 5, korak 1: y = 4/9·x² ↔ x² = 9y/4.
trditev: MAT-SS-3/kroznica#primer5-x2
besedilo: »Iz enačbe parabole: $x^2 = \frac{9y}{4}$.« -/
theorem primer5_x2 (x y : ℝ) : y = 4 / 9 * x ^ 2 ↔ x ^ 2 = 9 * y / 4 := (obrazec_parabola y).1 x
/-- Primer 5, korak 2: 9y/4 + y² = 25 pomnožimo s 4: 9y + 4y² = 100, torej 4y² + 9y − 100 = 0.
trditev: MAT-SS-3/kroznica#primer5-vstavimo
besedilo: »Vstavimo v krožnico in pomnožimo s $4$: $9y + 4y^2 = 100$, torej enačba $4y^2 + 9y - 100 = 0$.« -/
theorem primer5_vstavimo (y : ℝ) : (∀ x : ℝ, x ^ 2 = 9 * y / 4 → (x ^ 2 + y ^ 2 = 25 ↔ 9 * y + 4 * y ^ 2 = 100)) ∧
    (9 * y + 4 * y ^ 2 = 100 ↔ 4 * y ^ 2 + 9 * y - 100 = 0) := by
  refine ⟨fun x h => ?_, ?_⟩
  · rw [h]; constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
example := (primer5_vstavimo 4).1 3 (by norm_num)
/-- Primer 5, korak 4: pri y = 4 da x² = 9y/4 vrednost 9, torej x = 3 ali x = −3.
trditev: MAT-SS-3/kroznica#primer5-x
besedilo: »Pri $y_1 = 4$ je $x^2 = 9$, torej $x = 3$ ali $x = -3$.« -/
theorem primer5_x (x : ℝ) : (9 : ℝ) * 4 / 4 = 9 ∧ (x ^ 2 = 9 ↔ x = 3 ∨ x = -3) := by
  refine ⟨by norm_num, ?_⟩
  rw [← sq_eq_sq_iff_eq_or_eq_neg]; norm_num
/-- Primer 5 (RACUN): skupni točki krožnice x² + y² = 25 in parabole y = 4x²/9 sta natanko (3, 4) in (−3, 4) (koraki: x² = 9y/4, 4y² + 9y − 100 = 0, y
= 4 ali y = −6,25; pri y = −6,25 bi bil x² < 0).
trditev: MAT-SS-3/kroznica#primer5
besedilo: »Odgovor: krožnica in parabola imata dve skupni točki, $P_1(3, 4)$ in $P_2(-3, 4)$. Rešitev $y = -6{,}25$ ne ustreza, ker bi zahtevala $x^2 < 0$.« -/
theorem primer5 (x y : ℝ) : (x ^ 2 + y ^ 2 = 25 ∧ y = 4 / 9 * x ^ 2) ↔ ((x = 3 ∧ y = 4) ∨ (x = -3 ∧ y = 4)) := by
  constructor
  · rintro ⟨h, hp⟩
    have k1 : x ^ 2 = 9 * y / 4 := by rw [hp]; ring
    have k2 : 4 * y ^ 2 + 9 * y - 100 = 0 := by
      have : 9 * y / 4 + y ^ 2 = 25 := by rw [← k1]; exact h
      linear_combination 4 * this
    have k3 : (y - 4) * (4 * y + 25) = 0 := by linear_combination k2
    rcases mul_eq_zero.1 k3 with e | e
    · have hy : y = 4 := by linarith
      have : x ^ 2 = 9 := by rw [k1, hy]; norm_num
      have : (x - 3) * (x + 3) = 0 := by linear_combination this
      rcases mul_eq_zero.1 this with f | f
      · left; exact ⟨by linarith, hy⟩
      · right; exact ⟨by linarith, hy⟩
    · exfalso
      have hy : y = -25 / 4 := by linarith
      have : x ^ 2 < 0 := by rw [k1, hy]; norm_num
      nlinarith [sq_nonneg x]
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
/-- Primer 5, korak 3 (RACUN vrednost, resi): diskriminanta 9² + 4·4·100 = 1681 = 41², y = (−9 ± 41)/8 da 4 in −6,25; 4y² + 9y − 100 = 0 ↔ y = −25/4
ali y = 4; 4(9y/4 + y² − 25) = 4y² + 9y − 100.
trditev: MAT-SS-3/kroznica#primer5-kvadratna
besedilo: »Diskriminanta: $9^2 + 4 \cdot 4 \cdot 100 = 1681 = 41^2$, zato $y = \frac{-9 \pm 41}{8}$. Rešitvi sta $y_1 = 4$ in $y_2 = -6{,}25$.« -/
theorem primer5_kvadratna (y : ℝ) : (9 : ℝ) ^ 2 + 4 * 4 * 100 = 1681 ∧ (1681 : ℝ) = 41 ^ 2 ∧ (-9 + 41 : ℝ) / 8 = 4 ∧ (-9 - 41 : ℝ) / 8 = -625 / 100 ∧
    (4 * y ^ 2 + 9 * y - 100 = 0 ↔ y = -25 / 4 ∨ y = 4) ∧ 4 * (9 * y / 4 + y ^ 2 - 25) = 4 * y ^ 2 + 9 * y - 100 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, by ring⟩
  rw [show 4 * y ^ 2 + 9 * y - 100 = 4 * (y + 25 / 4) * (y - 4) by ring, mul_eq_zero, mul_eq_zero]
  constructor
  · rintro ((e | e) | e)
    · norm_num at e
    · left; linarith
    · right; linarith
  · rintro (e | e)
    · left; right; linarith
    · right; linarith
/-- Primer 5, korak 5: točke krožnice x² + y² = 25 imajo y² ≤ 25, zato krožnica ne seže do y = −6,25 ((−25/4)² = 625/16 > 25).
trditev: MAT-SS-3/kroznica#primer5-korak5
besedilo: »Pri $y_2 = -6{,}25$ bi bil $x^2$ negativen. Ta rešitev ne da točke: parabola ne seže pod os $x$, krožnica pa sploh ne seže do $y = -6{,}25$.« -/
theorem primer5_korak5 (x y : ℝ) (h : x ^ 2 + y ^ 2 = 25) : y ^ 2 ≤ 25 ∧ y ≠ -25 / 4 := by
  have : y ^ 2 ≤ 25 := by nlinarith [sq_nonneg x]
  refine ⟨this, fun e => ?_⟩
  rw [e] at this; norm_num at this
example : (4 : ℝ) ^ 2 ≤ 25 ∧ (4 : ℝ) ≠ -25 / 4 := primer5_korak5 3 4 (by norm_num)
/-- Primer 5, koraka 4 in 6 (RACUN vrednost): pri y = 4 je x² = 9·4/4 = 9; preizkus 3² + 4² = 25 in 4/9·9 = 4.
trditev: MAT-SS-3/kroznica#primer5-preizkus
besedilo: »Preizkus za $(3, 4)$: $3^2 + 4^2 = 25$ in $\frac{4}{9} \cdot 9 = 4$.« -/
theorem primer5_preizkus : (9 : ℝ) * 4 / 4 = 9 ∧ (3 : ℝ) ^ 2 + 4 ^ 2 = 25 ∧ (4 : ℝ) / 9 * 9 = 4 := by norm_num

/-! ## Pogoste napake -/
/-- Krožnici s pozitivnima polmeroma in enako množico točk imata isto središče in isti polmer.
pomozno -/
theorem enolicna {p q r p' q' r' : ℝ} (hr : 0 < r) (hr' : 0 < r') : (∀ x y : ℝ, (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ↔
    (x - p') ^ 2 + (y - q') ^ 2 = r' ^ 2) ↔ p = p' ∧ q = q' ∧ r = r' := by
  refine ⟨fun h => ?_, fun ⟨h1, h2, h3⟩ x y => by rw [h1, h2, h3]⟩
  have a := (h (p + r) q).1 (by ring)
  have b := (h (p - r) q).1 (by ring)
  have c := (h p (q + r)).1 (by ring)
  have d := (h p (q - r)).1 (by ring)
  have e : p = p' := sub_eq_zero.1 ((mul_eq_zero.1 (show r * (p - p') = 0 by linarith)).resolve_left hr.ne')
  have f : q = q' := sub_eq_zero.1 ((mul_eq_zero.1 (show r * (q - q') = 0 by linarith)).resolve_left hr.ne')
  subst e f
  exact ⟨rfl, rfl, (sq_eq_sq₀ hr.le hr'.le).1 (by linarith)⟩
/-- Pogoste napake: (x + 2)² + (y − 3)² = 16 je krožnica s središčem (p, q) in polmerom r > 0 natanko pri p = −2, q = 3, r = 4; središče (2, −3) je
napačno.
trditev: MAT-SS-3/kroznica#napaka-predznak
besedilo: »**Napačen predznak središča.** Iz $(x + 2)^2 + (y - 3)^2 = 16$ kdo prebere $S(2, -3)$. V enačbi je razlika $x - p$, zato $x + 2$ pomeni $p = -2$. Pravilno: $S(-2, 3)$.« -/
theorem napaka_predznak {p q r : ℝ} (hr : 0 < r) : ((∀ x y : ℝ, (x + 2) ^ 2 + (y - 3) ^ 2 = 16 ↔ (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2) ↔
    -2 = p ∧ 3 = q ∧ 4 = r) ∧ ¬((-2 : ℝ) = 2 ∧ (3 : ℝ) = -3) := by
  refine ⟨?_, by norm_num⟩
  rw [← enolicna (by norm_num) hr]
  norm_num
example := napaka_predznak (p := -2) (q := 3) (r := 4) (by norm_num)
/-- Pogoste napake: (x − 1)² + y² = 9 ima polmer 3 (r² = 9), ne 9; pri r = 4 je desna stran 4² = 16 ≠ 4.
trditev: MAT-SS-3/kroznica#napaka-polmer
besedilo: »**Polmer namesto kvadrata polmera.** Iz $(x - 1)^2 + y^2 = 9$ kdo prebere $r = 9$. Na desni je $r^2$, zato je $r = 3$. Obratno: pri $r = 4$ na desno napiši $16$, ne $4$.« -/
theorem napaka_polmer (r : ℝ) : ((0 < r ∧ r ^ 2 = 9) ↔ r = 3) ∧ (9 : ℝ) ^ 2 ≠ 9 ∧
    (∀ x y : ℝ, (x - 1) ^ 2 + y ^ 2 = 9 ↔ (x - 1) ^ 2 + (y - 0) ^ 2 = 3 ^ 2) ∧ (4 : ℝ) ^ 2 = 16 ∧ (16 : ℝ) ≠ 4 :=
  ⟨polmer_iff (by norm_num) (by norm_num), by norm_num, fun x y => by norm_num, by norm_num, by norm_num⟩
/-- Pogoste napake: (x − 3)² je za 9 večji od x² − 6x, zato je x² − 6x = (x − 3)² − 9.
trditev: MAT-SS-3/kroznica#napaka-dopolnjevanje
besedilo: »**Pri dopolnjevanju pozabiš odvzeti dodano.** Kdor $x^2 - 6x$ zamenja kar z $(x - 3)^2$, je k enačbi skrivaj prištel $9$. Prištevek moraš odšteti: $(x - 3)^2 - 9$.« -/
theorem napaka_dopolnjevanje (x : ℝ) : (x - 3) ^ 2 = x ^ 2 - 6 * x + 9 ∧ (x - 3) ^ 2 ≠ x ^ 2 - 6 * x ∧
    x ^ 2 - 6 * x = (x - 3) ^ 2 - 9 := ⟨by ring, fun h => by linarith, by ring⟩
/-- Pogoste napake: pravilno je r² = D²/4 + E²/4 − F; s prištetim F je vrednost pri F > 0 prevelika, pri F < 0 premajhna.
trditev: MAT-SS-3/kroznica#napaka-f
besedilo: »**Napačen predznak prostega člena.** Ko $F$ preneseš na desno, se predznak spremeni: $r^2 = \frac{D^2}{4} + \frac{E^2}{4} - F$. Kdor prišteje $F$, dobi prevelik ali premajhen polmer.« -/
theorem napaka_F (D E F : ℝ) : (∀ x y : ℝ, x ^ 2 + y ^ 2 + D * x + E * y + F = 0 ↔ (x - -D / 2) ^ 2 + (y - -E / 2) ^ 2 = D ^ 2 / 4 + E ^ 2 / 4 - F) ∧
    (D ^ 2 / 4 + E ^ 2 / 4 - F < D ^ 2 / 4 + E ^ 2 / 4 + F ↔ 0 < F) ∧ (D ^ 2 / 4 + E ^ 2 / 4 + F < D ^ 2 / 4 + E ^ 2 / 4 - F ↔ F < 0) := by
  refine ⟨fun x y => splosna_oblika x y D E F, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith
/-- Pogoste napake: iz (x − 1)² + y² = 9 je r = √9 = 3; pri r = 4 je desna stran 16; x² − 6x se razlikuje od (x − 3)² za 9.
trditev: MAT-SS-3/kroznica#napake
besedilo: »Na desni je $r^2$, zato je $r = 3$. Obratno: pri $r = 4$ na desno napiši $16$, ne $4$.« -/
theorem napake (x : ℝ) : Real.sqrt 9 = 3 ∧ (4 : ℝ) ^ 2 = 16 ∧ (x - 3) ^ 2 - (x ^ 2 - 6 * x) = 9 := by
  refine ⟨?_, by norm_num, by ring⟩
  rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Povzetek, Ponovitev in Kot zgodba -/
/-- Povzetek: x² + y² + Dx + Ey + F = 0 opisuje krožnico s pozitivnim polmerom natanko tedaj, ko je D²/4 + E²/4 − F > 0.
trditev: MAT-SS-3/kroznica#splosna-kroznica
besedilo: »$$x^2 + y^2 + Dx + Ey + F = 0$$« -/
theorem splosna_kroznica (D E F : ℝ) : (∃ p q r : ℝ, 0 < r ∧ ∀ x y : ℝ, x ^ 2 + y ^ 2 + D * x + E * y + F = 0 ↔
    (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2) ↔ 0 < D ^ 2 / 4 + E ^ 2 / 4 - F := by
  constructor
  · rintro ⟨p, q, r, hr, h⟩
    have a := (splosna_oblika _ _ D E F).1 ((h (p + r) q).2 (by ring))
    have b := (splosna_oblika _ _ D E F).1 ((h (p - r) q).2 (by ring))
    nlinarith [sq_nonneg (p - -D / 2), sq_nonneg (q - -E / 2), mul_pos hr hr]
  · intro h
    exact ⟨_, _, _, Real.sqrt_pos.2 h, (splosna_primeri D E F).1 h⟩
/-- Povzetek: D > 0 je enakovredno d < r in obstoju dveh skupnih točk (r > 0): sekanta.
trditev: MAT-SS-3/kroznica#povzetek-sekanta
besedilo: »Diskriminanta $> 0$ ali $d < r$: **sekanta**.« -/
theorem povzetek_sekanta (k n p q r : ℝ) (hr : 0 < r) :
    (0 < diskr k n p q r ∨ |k * p - q + n| / √(1 + k ^ 2) < r) ↔ (skupne k n p q r).encard = 2 := by
  rw [← (vrstica_sekanta k n p q r hr).2, or_self]; exact (vrstica_sekanta k n p q r hr).1
example := povzetek_sekanta 1 (-2) 3 2 5 (by norm_num)
/-- Povzetek: D < 0 je enakovredno d > r in temu, da skupnih točk ni (r > 0): mimobežnica.
trditev: MAT-SS-3/kroznica#povzetek-mimobeznica
besedilo: »Diskriminanta $< 0$ ali $d > r$: **mimobežnica**.« -/
theorem povzetek_mimobeznica (k n p q r : ℝ) (hr : 0 < r) :
    (diskr k n p q r < 0 ∨ |k * p - q + n| / √(1 + k ^ 2) > r) ↔ (skupne k n p q r).encard = 0 := by
  rw [← (vrstica_mimobeznica k n p q r hr).2, or_self]; exact (vrstica_mimobeznica k n p q r hr).1
example := povzetek_mimobeznica 0 2 0 0 1 (by norm_num)
/-- Povzetek: če za kak y iz računa izide x² = c < 0, realnega x (točke) ni.
trditev: MAT-SS-3/kroznica#povzetek-ni-tocke
besedilo: »pri $x^2 < 0$ ni točke« -/
theorem povzetek_ni_tocke (c : ℝ) (hc : c < 0) : ¬ ∃ x : ℝ, x ^ 2 = c := fun ⟨x, h⟩ => (parabola_tocke x c).1 hc h
example := povzetek_ni_tocke (-225 / 16) (by norm_num)
/-- Ponovitev: enačba (x − p)² + (y − q)² = r² (r > 0) je krožnica s središčem S(p, q) in polmerom r; središče in polmer sta z njo enolično določena.
trditev: MAT-SS-3/kroznica#ponovitev-sredisce
besedilo: »$(x - p)^2 + (y - q)^2 = r^2$, središče $S(p, q)$ (na pamet)« -/
theorem ponovitev_sredisce {p q r p' q' r' : ℝ} (hr : 0 < r) (hr' : 0 < r') :
    (∀ x y : ℝ, (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ↔ !₂[x, y] ∈ Metric.sphere !₂[p', q'] r') ↔ p = p' ∧ q = q' ∧ r = r' := by
  simp only [na_kroznici hr'.le]; exact enolicna hr hr'
example := ponovitev_sredisce (p := 3) (q := 2) (r := 5) (p' := 3) (q' := 2) (r' := 5) (by norm_num) (by norm_num)
/-- Ponovitev: vsako krožnico (p, q, r) zapišemo v obliki x² + y² + Dx + Ey + F = 0 z natanko enimi D = −2p, E = −2q, F = p² + q² − r² (r > 0).
trditev: MAT-SS-3/kroznica#ponovitev-splosna
besedilo: »$x^2 + y^2 + Dx + Ey + F = 0$ (na pamet)« -/
theorem ponovitev_splosna {p q r D E F : ℝ} (hr : 0 < r) : (∀ x y : ℝ, (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ↔
    x ^ 2 + y ^ 2 + D * x + E * y + F = 0) ↔ D = -2 * p ∧ E = -2 * q ∧ F = p ^ 2 + q ^ 2 - r ^ 2 := by
  refine ⟨fun h => ?_, fun ⟨h1, h2, h3⟩ x y => by rw [h1, h2, h3]; exact srediscna_v_splosno x y p q r⟩
  have a := (h (p + r) q).1 (by ring)
  have b := (h (p - r) q).1 (by ring)
  have c := (h p (q + r)).1 (by ring)
  have d := (h p (q - r)).1 (by ring)
  have e := (mul_eq_zero.1 (show r * (D + 2 * p) = 0 by linarith)).resolve_left hr.ne'
  have f := (mul_eq_zero.1 (show r * (E + 2 * q) = 0 by linarith)).resolve_left hr.ne'
  have e' : D = -2 * p := by linarith
  have f' : E = -2 * q := by linarith
  subst e' f'
  exact ⟨rfl, rfl, by linarith⟩
example := ponovitev_splosna (p := 3) (q := -2) (r := 5) (D := -6) (E := 4) (F := -12) (by norm_num)
/-- Ponovitev: če je x² + y² + Dx + Ey + F = 0 krožnica s polmerom r > 0, je r² = D²/4 + E²/4 − F (in S = (−D/2, −E/2)).
trditev: MAT-SS-3/kroznica#ponovitev-polmer
besedilo: »$r^2 = \frac{D^2}{4} + \frac{E^2}{4} - F$ (na pamet)« -/
theorem ponovitev_polmer {p q r D E F : ℝ} (hr : 0 < r) (h : ∀ x y : ℝ, (x - p) ^ 2 + (y - q) ^ 2 = r ^ 2 ↔
    x ^ 2 + y ^ 2 + D * x + E * y + F = 0) : r ^ 2 = D ^ 2 / 4 + E ^ 2 / 4 - F ∧ p = -D / 2 ∧ q = -E / 2 := by
  obtain ⟨rfl, rfl, rfl⟩ := (ponovitev_splosna hr).1 h
  exact ⟨by ring, by ring, by ring⟩
example := ponovitev_polmer (p := 3) (q := -2) (r := 5) (D := -6) (E := 4) (F := -12) (by norm_num)
  ((ponovitev_splosna (by norm_num)).2 (by norm_num))
/-- Ponovitev: diskriminanta > 0, = 0, < 0 je enakovredna dvema, eni oziroma nobeni skupni točki.
trditev: MAT-SS-3/kroznica#ponovitev-lega
besedilo: »Lega premice: diskriminanta $> 0$ sekanta, $= 0$ tangenta, $< 0$ mimobežnica (na pamet)« -/
theorem ponovitev_lega (k n p q r : ℝ) : (diskr k n p q r > 0 ↔ (skupne k n p q r).encard = 2) ∧
    (diskr k n p q r = 0 ↔ (skupne k n p q r).encard = 1) ∧ (diskr k n p q r < 0 ↔ (skupne k n p q r).encard = 0) := stevilo_skupnih k n p q r
/-- Ponovitev, Pazi na: (x + 2)² = (x − p)² za vsak x natanko pri p = −2, zato je središče pri (x + 2)² + (y − 3)² = 4² točka (−2, 3), ne (2, −3).
trditev: MAT-SS-3/kroznica#pazi-predznak
besedilo: »$(x + 2)^2$ pomeni $p = -2$: središče je $S(-2, 3)$, ne $S(2, -3)$.« -/
theorem pazi_predznak (p : ℝ) : ((∀ x : ℝ, (x + 2) ^ 2 = (x - p) ^ 2) ↔ p = -2) ∧
    (∀ x y : ℝ, (x + 2) ^ 2 + (y - 3) ^ 2 = 4 ^ 2 ↔ !₂[x, y] ∈ Metric.sphere !₂[-2, 3] 4) ∧
    ¬ ∀ x y : ℝ, (x + 2) ^ 2 + (y - 3) ^ 2 = 4 ^ 2 ↔ !₂[x, y] ∈ Metric.sphere !₂[2, -3] 4 := by
  refine ⟨⟨fun h => ?_, fun h x => by rw [h]; ring⟩, fun x y => ?_, fun h => ?_⟩
  · linarith [h 1, h 0]
  · rw [na_kroznici (by norm_num), sub_neg_eq_add]
  · have := (h 2 3).1 (by norm_num)
    rw [na_kroznici (by norm_num)] at this; norm_num at this
/-- Ponovitev, Pazi na: r² = 9 (r > 0) da r = 3.
trditev: MAT-SS-3/kroznica#pazi-polmer
besedilo: »Na desni je $r^2$: pri $9$ je $r = 3$.« -/
theorem pazi_polmer (r : ℝ) : (0 < r ∧ r ^ 2 = 9) ↔ r = 3 := polmer_iff (by norm_num) (by norm_num)
/-- Ponovitev, Pazi na: x² − 6x = (x − 3)² − 9.
trditev: MAT-SS-3/kroznica#pazi-dopolnjevanje
besedilo: »Pri dopolnjevanju odštej dodano: $x^2 - 6x = (x - 3)^2 - 9$.« -/
theorem pazi_dopolnjevanje (x : ℝ) : x ^ 2 - 6 * x = (x - 3) ^ 2 - 9 := by ring
/-- Kot zgodba: točka roba je od kola S(3, 2) oddaljena 5; odmika |x − 3| in |y − 2| sta kateti pravokotnega trikotnika s hipotenuzo 5, zato je (x −
3)² + (y − 2)² = 25.
trditev: MAT-SS-3/kroznica#zgodba-pitagora
besedilo: »Za vsako točko roba je veljalo, da sta vodoravni in navpični odmik od kola kateti pravokotnega trikotnika s hipotenuzo $5$.« -/
theorem zgodba_pitagora (x y : ℝ) : (!₂[x, y] ∈ Metric.sphere !₂[3, 2] 5 ↔ |x - 3| ^ 2 + |y - 2| ^ 2 = 5 ^ 2) ∧
    (|x - 3| ^ 2 + |y - 2| ^ 2 = 5 ^ 2 ↔ (x - 3) ^ 2 + (y - 2) ^ 2 = 25) := by rw [na_kroznici (by norm_num), sq_abs, sq_abs]; norm_num

/-! ## Za maturo -/
/-- Naloga 1, korak 1: razpolovišče daljice A(−1, 4), B(5, −4) je S(2, 0).
trditev: MAT-SS-3/kroznica#matura1-sredisce
besedilo: »Središče je razpolovišče premera: $S\left(\frac{-1 + 5}{2}, \frac{4 + (-4)}{2}\right) = S(2, 0)$.« -/
theorem matura1_sredisce : midpoint ℝ !₂[(-1 : ℝ), 4] !₂[(5 : ℝ), -4] = !₂[(-1 + 5) / 2, (4 + -4) / 2] ∧
    ((-1 : ℝ) + 5) / 2 = 2 ∧ ((4 : ℝ) + -4) / 2 = 0 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  ext i; fin_cases i <;> norm_num [midpoint_eq_smul_add]
/-- Naloga 1, korak 2: |AB| = √(6² + (−8)²) = √100 = 10, polmer je polovica premera, 5.
trditev: MAT-SS-3/kroznica#matura1-premer
besedilo: »Dolžina premera je $|AB| = \sqrt{6^2 + (-8)^2} = \sqrt{100} = 10$, zato je polmer $r = 5$.« -/
theorem matura1_premer : dist !₂[(-1 : ℝ), 4] !₂[(5 : ℝ), -4] = √(6 ^ 2 + (-8) ^ 2) ∧ √((6 : ℝ) ^ 2 + (-8) ^ 2) = √100 ∧
    √(100 : ℝ) = 10 ∧ (10 : ℝ) / 2 = 5 := ⟨by rw [obrazec_daljica]; norm_num, by norm_num, koren_je (by norm_num) (by norm_num), by norm_num⟩
/-- Naloga 1, odgovor: krožnica s središčem (2, 0) in polmerom 5 je (x − 2)² + y² = 25; na njej so natanko točke T, iz katerih je AB viden pod pravim
kotom (AT · BT = 0, vključno z A in B), torej je AB premer.
trditev: MAT-SS-3/kroznica#matura1-odgovor
besedilo: »Odgovor: enačba krožnice je $(x - 2)^2 + y^2 = 25$.« -/
theorem matura1_odgovor (x y : ℝ) : (!₂[x, y] ∈ Metric.sphere !₂[2, 0] 5 ↔ (x - 2) ^ 2 + y ^ 2 = 25) ∧
    ((x - 2) ^ 2 + y ^ 2 = 25 ↔ (x - -1) * (x - 5) + (y - 4) * (y - -4) = 0) := by
  rw [na_kroznici (by norm_num), sub_zero]
  refine ⟨by norm_num, ?_⟩
  constructor <;> intro h <;> linarith
/-- Naloga 1 (RACUN vrednost, enako): središče S(2, 0) je razpolovišče AB, |AB| = √(6² + (−8)²) = √100 = 10, r = 5; enačba (x − 2)² + y² = 25, ki jo
izpolnita A in B; (x − 2)² + y² − 25 = x² − 4x + y² − 21.
trditev: MAT-SS-3/kroznica#matura1
besedilo: »Središče je razpolovišče premera: $S\left(\frac{-1 + 5}{2}, \frac{4 + (-4)}{2}\right) = S(2, 0)$. 2. Dolžina premera je $|AB| = \sqrt{6^2 + (-8)^2} = \sqrt{100} = 10$, zato je polmer $r = 5$. 3. Odgovor: enačba krožnice je $(x - 2)^2 + y^2 = 25$.« -/
theorem matura1 (x y : ℝ) : ((-1 : ℝ) + 5) / 2 = 2 ∧ ((4 : ℝ) + -4) / 2 = 0 ∧ Real.sqrt ((5 - -1) ^ 2 + (-4 - 4) ^ 2) = Real.sqrt (6 ^ 2 + (-8) ^ 2) ∧
    Real.sqrt (6 ^ 2 + (-8) ^ 2) = Real.sqrt 100 ∧ Real.sqrt 100 = 10 ∧ (10 : ℝ) / 2 = 5 ∧
    ((-1 : ℝ) - 2) ^ 2 + 4 ^ 2 = 25 ∧ ((5 : ℝ) - 2) ^ 2 + (-4) ^ 2 = 25 ∧ (x - 2) ^ 2 + y ^ 2 - 25 = x ^ 2 - 4 * x + y ^ 2 - 21 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, by norm_num, by norm_num, by norm_num,
    by ring⟩
  rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Naloga 2 a), korak 1: x² + 4x = (x + 2)² − 4 in y² − 2y = (y − 1)² − 1.
trditev: MAT-SS-3/kroznica#matura2-kvadrata
besedilo: »a) Dopolnimo do popolnih kvadratov: $x^2 + 4x = (x + 2)^2 - 4$ in $y^2 - 2y = (y - 1)^2 - 1$.« -/
theorem matura2_kvadrata (x y : ℝ) : x ^ 2 + 4 * x = (x + 2) ^ 2 - 4 ∧ y ^ 2 - 2 * y = (y - 1) ^ 2 - 1 := ⟨by ring, by ring⟩
/-- Naloga 2 a) (RACUN enako): x² + 4x = (x + 2)² − 4, y² − 2y = (y − 1)² − 1, enačba je (x + 2)² + (y − 1)² = 25: S(−2, 1), r = 5.
trditev: MAT-SS-3/kroznica#matura2a
besedilo: »a) Enačba postane $(x + 2)^2 - 4 + (y - 1)^2 - 1 - 20 = 0$ oziroma $(x + 2)^2 + (y - 1)^2 = 25$. Središče je $S(-2, 1)$, polmer $r = 5$.« -/
theorem matura2a (x y : ℝ) : x ^ 2 + 4 * x = (x + 2) ^ 2 - 4 ∧ y ^ 2 - 2 * y = (y - 1) ^ 2 - 1 ∧
    (x ^ 2 + y ^ 2 + 4 * x - 2 * y - 20 = 0 ↔ (x + 2) ^ 2 - 4 + (y - 1) ^ 2 - 1 - 20 = 0) ∧
    (x ^ 2 + y ^ 2 + 4 * x - 2 * y - 20 = 0 ↔ (x - (-2)) ^ 2 + (y - 1) ^ 2 = 5 ^ 2) ∧
    (x + 2) ^ 2 + (y - 1) ^ 2 - 25 = x ^ 2 + y ^ 2 + 4 * x - 2 * y - 20 := by
  refine ⟨by ring, by ring, ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩, by ring⟩
/-- Naloga 2 b), korak 3: iz x + y = 4 je y = 4 − x, y − 1 = 3 − x; na premici je enačba krožnice (x + 2)² + (3 − x)² = 25.
trditev: MAT-SS-3/kroznica#matura2-vstavimo
besedilo: »b) Iz enačbe premice izrazimo $y = 4 - x$, zato je $y - 1 = 3 - x$. Vstavimo v enačbo krožnice: $(x + 2)^2 + (3 - x)^2 = 25$.« -/
theorem matura2_vstavimo (x y : ℝ) : (x + y = 4 ↔ y = 4 - x) ∧ (x + y = 4 ↔ y - 1 = 3 - x) ∧
    (((x + 2) ^ 2 + (y - 1) ^ 2 = 25 ∧ x + y = 4) ↔ ((x + 2) ^ 2 + (3 - x) ^ 2 = 25 ∧ x + y = 4)) := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, and_congr_left fun h => ?_⟩
  rw [show y - 1 = 3 - x by linarith]
/-- Naloga 2 b) (RACUN enako, resi): presečišči krožnice in premice x + y = 4 sta natanko P₁(3, 1) in P₂(−2, 6) (koraki (x + 2)² + (3 − x)² = 25, 2x²
− 2x − 12 = 0, x² − x − 6 = 0, (x − 3)(x + 2) = 0).
trditev: MAT-SS-3/kroznica#matura2b
besedilo: »b) Razstavimo: $(x - 3)(x + 2) = 0$, zato $x_1 = 3$ in $x_2 = -2$. Iz premice $y_1 = 1$ in $y_2 = 6$. Presečišči sta $P_1(3, 1)$ in $P_2(-2, 6)$.« -/
theorem matura2b (x y : ℝ) : ((x + 2) ^ 2 + (y - 1) ^ 2 = 25 ∧ x + y = 4) ↔ ((x = 3 ∧ y = 1) ∨ (x = -2 ∧ y = 6)) := by
  constructor
  · rintro ⟨h, hl⟩
    have hy : y = 4 - x := by linarith
    subst hy
    have k1 : (x + 2) ^ 2 + (3 - x) ^ 2 = 25 := by linear_combination h
    have k2 : x ^ 2 + 4 * x + 4 + 9 - 6 * x + x ^ 2 = 25 := by linear_combination k1
    have k3 : 2 * x ^ 2 - 2 * x - 12 = 0 := by linear_combination k2
    have k4 : x ^ 2 - x - 6 = 0 := by linear_combination k3 / 2
    have k5 : (x - 3) * (x + 2) = 0 := by linear_combination k4
    rcases mul_eq_zero.1 k5 with e | e
    · left; constructor <;> linarith
    · right; constructor <;> linarith
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
/-- Naloga 2 b) (RACUN): (x + 2)² + (3 − x)² − 25 = 2x² − 2x − 12 in x² − x − 6 = 0 ↔ x = −2 ali x = 3.
trditev: MAT-SS-3/kroznica#matura2b-racun
besedilo: »b) Odpravimo oklepaje: $x^2 + 4x + 4 + 9 - 6x + x^2 = 25$, torej $2x^2 - 2x - 12 = 0$ oziroma $x^2 - x - 6 = 0$.« -/
theorem matura2b_racun (x : ℝ) : (x + 2) ^ 2 + (3 - x) ^ 2 - 25 = 2 * x ^ 2 - 2 * x - 12 ∧ (x ^ 2 - x - 6 = 0 ↔ x = -2 ∨ x = 3) := by
  refine ⟨by ring, ?_⟩
  rw [show x ^ 2 - x - 6 = (x + 2) * (x - 3) by ring, mul_eq_zero]
  constructor
  · rintro (e | e)
    · left; linarith
    · right; linarith
  · rintro (e | e)
    · left; linarith
    · right; linarith
/-- Ploščina trikotnika s krajiščema vektorjev (a, b) in (c, d) iz istega oglišča.
pomozno -/
noncomputable def ploscina (a b c d : ℝ) : ℝ := |a * d - b * c| / 2
/-- Naloga 2 c), korak 7: kateti SP₁ in SP₂ merita 5 in sta pravokotni; ploščina trikotnika SP₁P₂ je (5·5)/2 = 25/2.
trditev: MAT-SS-3/kroznica#matura2-ploscina
besedilo: »Ploščina: $\frac{5 \cdot 5}{2} = \frac{25}{2}$.« -/
theorem matura2_ploscina : dist !₂[(3 : ℝ), 1] !₂[(-2 : ℝ), 1] = 5 ∧ dist !₂[(-2 : ℝ), 6] !₂[(-2 : ℝ), 1] = 5 ∧
    ((3 : ℝ) - -2) * (-2 - -2) + (1 - 1) * (6 - 1) = 0 ∧ ploscina (3 - -2) (1 - 1) (-2 - -2) (6 - 1) = 5 * 5 / 2 ∧ (5 : ℝ) * 5 / 2 = 25 / 2 := by
  refine ⟨?_, ?_, by norm_num, by norm_num [ploscina], by norm_num⟩ <;> rw [razdalja] <;>
    exact koren_je (by norm_num) (by norm_num)
/-- Naloga 2 c) (RACUN vrednost): SP₁ = (5, 0) je vzporedna z osjo x, SP₂ = (0, 5) z osjo y, skalarni produkt 0 (pravi kot pri S); ploščina 5·5/2 =
25/2 (tudi po formuli |det(SP₁, SP₂)|/2).
trditev: MAT-SS-3/kroznica#matura2c
besedilo: »Kot pri $S$ je pravi, kateti sta polmera dolžine $5$. 7. c) Ploščina: $\frac{5 \cdot 5}{2} = \frac{25}{2}$.« -/
theorem matura2c : ((3 : ℝ) - -2, (1 : ℝ) - 1) = (5, 0) ∧ ((-2 : ℝ) - -2, (6 : ℝ) - 1) = (0, 5) ∧
    (5 : ℝ) * 0 + 0 * 5 = 0 ∧ (5 : ℝ) * 5 / 2 = 25 / 2 ∧ |(5 : ℝ) * 5 - 0 * 0| / 2 = 25 / 2 := by norm_num
/-- Naloga 2, odgovor: krožnica x² + y² + 4x − 2y − 20 = 0 ima S(−2, 1) in r = 5; premica x + y = 4 jo seka natanko v (3, 1) in (−2, 6); ploščina
trikotnika SP₁P₂ je 25/2.
trditev: MAT-SS-3/kroznica#matura2-odgovor
besedilo: »Odgovor: a) $S(-2, 1)$, $r = 5$; b) $P_1(3, 1)$ in $P_2(-2, 6)$; c) ploščina trikotnika je $\frac{25}{2}$ kvadratne enote.« -/
theorem matura2_odgovor (x y : ℝ) : (x ^ 2 + y ^ 2 + 4 * x - 2 * y - 20 = 0 ↔ !₂[x, y] ∈ Metric.sphere !₂[-2, 1] 5) ∧
    ((x ^ 2 + y ^ 2 + 4 * x - 2 * y - 20 = 0 ∧ x + y = 4) ↔ ((x = 3 ∧ y = 1) ∨ (x = -2 ∧ y = 6))) ∧
    ploscina (3 - -2) (1 - 1) (-2 - -2) (6 - 1) = 25 / 2 := by
  refine ⟨by rw [na_kroznici (by norm_num)]; exact (matura2a x y).2.2.2.1, ?_, by norm_num [ploscina]⟩
  rw [← matura2b, ← (matura2a x y).2.2.2.2, sub_eq_zero]
/-- Naloga 3 a), korak 1: dopolnitev do kvadratov; enačba je (x − 1)² + (y + 2)² = 25, središče S(1, −2), polmer 5.
trditev: MAT-SS-3/kroznica#matura3-sredisce
besedilo: »a) Dopolnimo: $x^2 - 2x = (x - 1)^2 - 1$ in $y^2 + 4y = (y + 2)^2 - 4$, zato je enačba $(x - 1)^2 + (y + 2)^2 = 25$. Središče je $S(1, -2)$, polmer $r = 5$.« -/
theorem matura3_sredisce (x y : ℝ) : x ^ 2 - 2 * x = (x - 1) ^ 2 - 1 ∧ y ^ 2 + 4 * y = (y + 2) ^ 2 - 4 ∧
    (x ^ 2 + y ^ 2 - 2 * x + 4 * y - 20 = 0 ↔ (x - 1) ^ 2 + (y + 2) ^ 2 = 25) ∧
    ((x - 1) ^ 2 + (y + 2) ^ 2 = 25 ↔ !₂[x, y] ∈ Metric.sphere !₂[1, -2] 5) := by
  refine ⟨by ring, by ring, by constructor <;> intro h <;> linarith, ?_⟩
  rw [na_kroznici (by norm_num), sub_neg_eq_add]; norm_num
/-- Naloga 3 a) (RACUN enako, vrednost): S(1, −2), r = 5; za A(8, −1) je (8 − 1)² + (−1 + 2)² = 49 + 1 = 50 > 25, A je zunaj.
trditev: MAT-SS-3/kroznica#matura3a
besedilo: »a) Za točko $A$: $(8 - 1)^2 + (-1 + 2)^2 = 49 + 1 = 50$. Ker je $50 > 25$, točka $A$ leži zunaj krožnice.« -/
theorem matura3a (x y : ℝ) : (x ^ 2 + y ^ 2 - 2 * x + 4 * y - 20 = 0 ↔ (x - 1) ^ 2 + (y - (-2)) ^ 2 = 5 ^ 2) ∧
    x ^ 2 - 2 * x = (x - 1) ^ 2 - 1 ∧ y ^ 2 + 4 * y = (y + 2) ^ 2 - 4 ∧ (x - 1) ^ 2 + (y + 2) ^ 2 - 25 = x ^ 2 + y ^ 2 - 2 * x + 4 * y - 20 ∧
    ((8 : ℝ) - 1) ^ 2 + (-1 + 2) ^ 2 = 49 + 1 ∧ (49 + 1 : ℝ) = 50 ∧ (25 : ℝ) < 50 := by
  refine ⟨⟨fun h => by linear_combination h, fun h => by linear_combination h⟩, by ring, by ring, by ring,
    by norm_num, by norm_num, by norm_num⟩
/-- Naloga 3 b), korak 3: T(4, 2) ustreza enačbi krožnice, (4 − 1)² + (2 + 2)² = 9 + 16 = 25.
trditev: MAT-SS-3/kroznica#matura3-t
besedilo: »b) Za točko $T$: $(4 - 1)^2 + (2 + 2)^2 = 9 + 16 = 25$, zato $T$ leži na krožnici.« -/
theorem matura3_T : ((4 : ℝ) - 1) ^ 2 + (2 + 2) ^ 2 = 9 + 16 ∧ (9 : ℝ) + 16 = 25 ∧ !₂[(4 : ℝ), 2] ∈ Metric.sphere !₂[(1 : ℝ), -2] 5 := by
  rw [na_kroznici (by norm_num)]; norm_num
/-- Naloga 3 b) (RACUN vrednost, enako): T(4, 2) je na krožnici (9 + 16 = 25); tangenta v T je 3(x − 4) + 4(y − 2) = 0, tj. 3x + 4y = 20, in ima s
krožnico le skupno točko T; gre skozi A: 24 − 4 = 20.
trditev: MAT-SS-3/kroznica#matura3b
besedilo: »Tangenta je pravokotna na polmer $ST$, zato je $\overrightarrow{ST} = (3, 4)$ njen normalni vektor. Enačba tangente: $3(x - 4) + 4(y - 2) = 0$ oziroma $3x + 4y = 20$.« -/
theorem matura3b : ((4 : ℝ) - 1) ^ 2 + (2 + 2) ^ 2 = 9 + 16 ∧ (9 + 16 : ℝ) = 25 ∧ (∀ x y : ℝ, 3 * (x - 4) + 4 * (y - 2) = 3 * x + 4 * y - 20) ∧
    (∀ x y : ℝ, ((x - 1) ^ 2 + (y - -2) ^ 2 = 5 ^ 2 ∧ 3 * x + 4 * y = 20) ↔ (x = 4 ∧ y = 2)) ∧
    3 * (8 : ℝ) + 4 * (-1) = 24 - 4 ∧ (24 - 4 : ℝ) = 20 := by
  refine ⟨by norm_num, by norm_num, fun x y => by ring, fun x y => ?_, by norm_num, by norm_num⟩
  rw [← tangenta_v_tocki 1 (-2) 5 4 2 (by norm_num) x y]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linear_combination h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linear_combination h2⟩
/-- Naloga 3 b), korak 5: A(8, −1) leži na tangenti 3x + 4y = 20.
trditev: MAT-SS-3/kroznica#matura3-a-tangenta
besedilo: »b) Preizkus za $A$: $3 \cdot 8 + 4 \cdot (-1) = 24 - 4 = 20$. Tangenta gre skozi $A$.« -/
theorem matura3_A_tangenta : 3 * (8 : ℝ) + 4 * (-1) = 24 - 4 ∧ (24 : ℝ) - 4 = 20 := by norm_num
/-- Naloga 3 c), korak 6: navpična premica x = 8 je od S oddaljena 8 − 1 = 7 > 5 in s krožnico nima skupnih točk (ni tangenta).
trditev: MAT-SS-3/kroznica#matura3c-navpicna
besedilo: »c) Navpična premica $x = 8$ je od središča oddaljena $8 - 1 = 7 > 5$, zato ni tangenta.« -/
theorem matura3c_navpicna : (8 : ℝ) - 1 = 7 ∧ (5 : ℝ) < 7 ∧ ∀ y : ℝ, ((8 : ℝ) - 1) ^ 2 + (y - -2) ^ 2 ≠ 5 ^ 2 := by
  refine ⟨by norm_num, by norm_num, fun y h => ?_⟩
  nlinarith [sq_nonneg (y - -2)]
/-- Naloga 3 c), korak 7: na premici y + 1 = k(x − 8) je y + 2 = kx − 8k + 1; vstavljeno v enačbo krožnice in urejeno.
trditev: MAT-SS-3/kroznica#matura3-vstavimo
besedilo: »c) Na premici je $y + 2 = kx - 8k + 1$. Vstavimo v enačbo krožnice: $(x - 1)^2 + (kx - 8k + 1)^2 = 25$, po ureditvi $(k^2 + 1)x^2 - 2(8k^2 - k + 1)x + 64k^2 - 16k - 23 = 0$.« -/
theorem matura3_vstavimo (k x y : ℝ) (h : y + 1 = k * (x - 8)) : y + 2 = k * x - 8 * k + 1 ∧
    ((x - 1) ^ 2 + (y + 2) ^ 2 = 25 ↔ (x - 1) ^ 2 + (k * x - 8 * k + 1) ^ 2 = 25) ∧ ((x - 1) ^ 2 + (k * x - 8 * k + 1) ^ 2 = 25 ↔
      (k ^ 2 + 1) * x ^ 2 - 2 * (8 * k ^ 2 - k + 1) * x + 64 * k ^ 2 - 16 * k - 23 = 0) := by
  have e : y + 2 = k * x - 8 * k + 1 := by linarith
  exact ⟨e, by rw [e], by constructor <;> intro h <;> linarith⟩
example := matura3_vstavimo (4 / 3) 5 (-5) (by norm_num)
/-- Naloga 3 c), koraki 7–8 (RACUN enako, resi): vstavljanje premice y + 1 = k(x − 8) da (k² + 1)x² − 2(8k² − k + 1)x + 64k² − 16k − 23 = 0; četrtina
diskriminante je −24k² + 14k + 24; premica je tangenta natanko pri 12k² − 7k − 12 = 0, tj. k = 4/3 ali k = −3/4; enako da (1 − 7k)² = 25(k² + 1).
trditev: MAT-SS-3/kroznica#matura3c
besedilo: »c) Premica je tangenta natanko tedaj, ko je diskriminanta te kvadratne enačbe enaka $0$. Njena četrtina je $(8k^2 - k + 1)^2 - (k^2 + 1)(64k^2 - 16k - 23) = -24k^2 + 14k + 24$, zato $12k^2 - 7k - 12 = 0$. Rešitvi sta $k = \frac{7 \pm 25}{24}$, torej $k = \frac43$ in $k = -\frac34$. (Enako enačbo da pogoj, da je razdalja središča od premice enaka polmeru: $(1 - 7k)^2 = 25(k^2 + 1)$.)« -/
theorem matura3c (k x : ℝ) : (x - 1) ^ 2 + (k * x - 8 * k + 1) ^ 2 - 25 =
      (k ^ 2 + 1) * x ^ 2 - 2 * (8 * k ^ 2 - k + 1) * x + 64 * k ^ 2 - 16 * k - 23 ∧
    (8 * k ^ 2 - k + 1) ^ 2 - (k ^ 2 + 1) * (64 * k ^ 2 - 16 * k - 23) = -24 * k ^ 2 + 14 * k + 24 ∧
    (jeTangenta k (-8 * k - 1) 1 (-2) 5 ↔ 12 * k ^ 2 - 7 * k - 12 = 0) ∧ (12 * k ^ 2 - 7 * k - 12 = 0 ↔ k = -3 / 4 ∨ k = 4 / 3) ∧
    ((1 - 7 * k) ^ 2 = 25 * (k ^ 2 + 1) ↔ k = -3 / 4 ∨ k = 4 / 3) := by
  have kv : 12 * k ^ 2 - 7 * k - 12 = 0 ↔ k = -3 / 4 ∨ k = 4 / 3 := by
    rw [show 12 * k ^ 2 - 7 * k - 12 = 12 * (k + 3 / 4) * (k - 4 / 3) by ring, mul_eq_zero, mul_eq_zero]
    constructor
    · rintro ((e | e) | e)
      · norm_num at e
      · left; linarith
      · right; linarith
    · rintro (e | e)
      · left; right; linarith
      · right; linarith
  refine ⟨by ring, by ring, ?_, kv, ?_⟩
  · rw [tangenta_iff, diskr, discrim]
    constructor
    · intro h; linear_combination (-1 / 8 : ℝ) * h
    · intro h; linear_combination (-8 : ℝ) * h
  · rw [← kv]
    constructor
    · intro h; linear_combination (1 / 2 : ℝ) * h
    · intro h; linear_combination (2 : ℝ) * h
/-- Naloga 3 c), korak 9: tangenta iz b) ima smerni koeficient −3/4 (3x + 4y = 20 ↔ y + 1 = −3/4(x − 8)); druga tangenta y + 1 = 4/3(x − 8) je 4x − 3y
= 35 (RACUN: 3(y + 1) − 4(x − 8) = 3y − 4x + 35).
trditev: MAT-SS-3/kroznica#matura3c-tangenti
besedilo: »c) Smerni koeficient $-\frac34$ ima tangenta iz b). Druga tangenta je $y + 1 = \frac43(x - 8)$ oziroma $4x - 3y = 35$.« -/
theorem matura3c_tangenti (x y : ℝ) : (3 * x + 4 * y = 20 ↔ y + 1 = -3 / 4 * (x - 8)) ∧
    (y + 1 = 4 / 3 * (x - 8) ↔ 4 * x - 3 * y = 35) ∧ 3 * (y + 1) - 4 * (x - 8) = 3 * y - 4 * x + 35 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    by ring⟩
/-- Naloga 3 c), korak 10 (RACUN enako, vrednost): dotikališče druge tangente 4x − 3y = 35 je B(5, −5) (9(x − 1)² + (4x − 29)² − 225 = 25(x − 5)²);
preizkus (5 − 1)² + (−5 + 2)² = 25.
trditev: MAT-SS-3/kroznica#matura3c-b
besedilo: »Vstavimo v enačbo krožnice in pomnožimo z $9$: $9(x - 1)^2 + (4x - 29)^2 = 225$, torej $25x^2 - 250x + 625 = 0$ oziroma $(x - 5)^2 = 0$. Dvojna rešitev $x = 5$ da $y = \frac{20 - 35}{3} = -5$, zato je $B(5, -5)$.« -/
theorem matura3c_B (x y : ℝ) : 9 * (x - 1) ^ 2 + (4 * x - 29) ^ 2 - 225 = 25 * (x - 5) ^ 2 ∧
    (((x - 1) ^ 2 + (y + 2) ^ 2 = 25 ∧ 4 * x - 3 * y = 35) ↔ (x = 5 ∧ y = -5)) ∧ ((5 : ℝ) - 1) ^ 2 + (-5 + 2) ^ 2 = 25 := by
  refine ⟨by ring, ?_, by norm_num⟩
  constructor
  · rintro ⟨h, hl⟩
    have hy : y + 2 = (4 * x - 29) / 3 := by linarith
    have : 9 * (x - 1) ^ 2 + (4 * x - 29) ^ 2 = 225 := by
      have e : (x - 1) ^ 2 + ((4 * x - 29) / 3) ^ 2 = 25 := by rw [← hy]; exact h
      linear_combination 9 * e
    have : 25 * (x - 5) ^ 2 = 0 := by linear_combination this
    have : (x - 5) ^ 2 = 0 := by linarith
    have hx : x = 5 := by have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this; linarith
    exact ⟨hx, by rw [hx] at hl; linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num
/-- Naloga 3 d) (RACUN vrednost): produkt smernih koeficientov 4/3·(−3/4) = −1 (pravokotni tangenti); ATSB je kvadrat s stranico 5 (stranice AT = (−4,
3), TS = (−3, −4), SB = (4, −3), BA = (3, 4) dolžine 5 in pravokotne zaporedne), ploščina 25 (tudi po formuli za ploščino mnogokotnika).
trditev: MAT-SS-3/kroznica#matura3d
besedilo: »d) Produkt smernih koeficientov je $\frac43 \cdot \left(-\frac34\right) = -1$, zato sta tangenti pravokotni. 12. d) Štirikotnik $ATSB$ ima pravi kot pri $A$ ter prava kota pri $T$ in $B$, ker je tangenta pravokotna na polmer. Zato je pravokotnik. Ker je $|ST| = |SB| = 5$, je kvadrat s stranico $5$. Ploščina je $25$.« -/
theorem matura3d : (4 / 3 : ℝ) * (-3 / 4) = -1 ∧ ((4 : ℝ) - 8, (2 : ℝ) - -1) = (-4, 3) ∧ ((1 : ℝ) - 4, (-2 : ℝ) - 2) = (-3, -4) ∧
    ((5 : ℝ) - 1, (-5 : ℝ) - -2) = (4, -3) ∧ ((8 : ℝ) - 5, (-1 : ℝ) - -5) = (3, 4) ∧
    (-4 : ℝ) ^ 2 + 3 ^ 2 = 5 ^ 2 ∧ (-3 : ℝ) ^ 2 + (-4) ^ 2 = 5 ^ 2 ∧ (4 : ℝ) ^ 2 + (-3) ^ 2 = 5 ^ 2 ∧ (3 : ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 ∧
    (-4 : ℝ) * -3 + 3 * -4 = 0 ∧ (-3 : ℝ) * 4 + -4 * -3 = 0 ∧ (4 : ℝ) * 3 + -3 * 4 = 0 ∧ (3 : ℝ) * -4 + 4 * 3 = 0 ∧ (5 : ℝ) * 5 = 25 ∧
    |(8 * 2 - 4 * (-1) + (4 * (-2) - 1 * 2) + (1 * (-5) - 5 * (-2)) + (5 * (-1) - 8 * (-5)) : ℝ)| / 2 = 25 := by norm_num
/-- Naloga 3 d), korak 11: produkt smernih koeficientov je −1; smerna vektorja (1, 4/3) in (1, −3/4) tangent iz A sta pravokotna.
trditev: MAT-SS-3/kroznica#matura3-pravokotni
besedilo: »d) Produkt smernih koeficientov je $\frac43 \cdot \left(-\frac34\right) = -1$, zato sta tangenti pravokotni.« -/
theorem matura3_pravokotni : (4 / 3 : ℝ) * (-(3 / 4)) = -1 ∧ (1 : ℝ) * 1 + 4 / 3 * (-(3 / 4)) = 0 ∧
    (∀ x y : ℝ, 4 * x - 3 * y = 35 ↔ y - -1 = 4 / 3 * (x - 8)) ∧ ∀ x y : ℝ, 3 * x + 4 * y = 20 ↔ y - -1 = -(3 / 4) * (x - 8) := by
  refine ⟨by norm_num, by norm_num, fun x y => ?_, fun x y => ?_⟩ <;> constructor <;> intro h <;> linarith
/-- Naloga 3 d), korak 12: v štirikotniku A(8, −1), T(4, 2), S(1, −2), B(5, −5) so koti pri A, T in B pravi, |ST| = |SB| = 5 in tudi drugi stranici
sta 5 (kvadrat); ploščina 5·5 = 25 je vsota ploščin trikotnikov ATS in ASB.
trditev: MAT-SS-3/kroznica#matura3-kvadrat
besedilo: »d) Štirikotnik $ATSB$ ima pravi kot pri $A$ ter prava kota pri $T$ in $B$, ker je tangenta pravokotna na polmer. Zato je pravokotnik. Ker je $|ST| = |SB| = 5$, je kvadrat s stranico $5$. Ploščina je $25$.« -/
theorem matura3_kvadrat : ((4 : ℝ) - 8) * (5 - 8) + (2 - -1) * (-5 - -1) = 0 ∧ ((8 : ℝ) - 4) * (1 - 4) + (-1 - 2) * (-2 - 2) = 0 ∧
    ((1 : ℝ) - 5) * (8 - 5) + (-2 - -5) * (-1 - -5) = 0 ∧ dist !₂[(1 : ℝ), -2] !₂[(4 : ℝ), 2] = 5 ∧
    dist !₂[(1 : ℝ), -2] !₂[(5 : ℝ), -5] = 5 ∧ dist !₂[(8 : ℝ), -1] !₂[(4 : ℝ), 2] = 5 ∧ dist !₂[(8 : ℝ), -1] !₂[(5 : ℝ), -5] = 5 ∧
    ploscina (4 - 8) (2 - -1) (1 - 8) (-2 - -1) + ploscina (1 - 8) (-2 - -1) (5 - 8) (-5 - -1) = 5 * 5 ∧ (5 : ℝ) * 5 = 25 := by
  simp only [razdalja]
  refine ⟨by norm_num, by norm_num, by norm_num, koren_je ?_ ?_, koren_je ?_ ?_, koren_je ?_ ?_, koren_je ?_ ?_, ?_, ?_⟩ <;>
    norm_num [ploscina, abs_of_pos, abs_of_neg]
/-- Naloga 3, odgovor: S(1, −2), r = 5, A(8, −1) je zunaj kroga; tangenti skozi A sta 3x + 4y = 20 in 4x − 3y = 35, ki se krožnice dotakneta le v (4,
2) oziroma B(5, −5); ploščina ATSB je 25.
trditev: MAT-SS-3/kroznica#matura3-odgovor
besedilo: »Odgovor: a) $S(1, -2)$, $r = 5$, $A$ je zunaj; b) tangenta $3x + 4y = 20$; c) tangenta $4x - 3y = 35$ z dotikališčem $B(5, -5)$; d) ploščina štirikotnika $ATSB$ je $25$ kvadratnih enot.« -/
theorem matura3_odgovor (x y : ℝ) : (x ^ 2 + y ^ 2 - 2 * x + 4 * y - 20 = 0 ↔ !₂[x, y] ∈ Metric.sphere !₂[1, -2] 5) ∧
    !₂[(8 : ℝ), -1] ∉ Metric.closedBall !₂[(1 : ℝ), -2] 5 ∧ (3 * (8 : ℝ) + 4 * -1 = 20 ∧ 4 * (8 : ℝ) - 3 * -1 = 35) ∧
    ((x ^ 2 + y ^ 2 - 2 * x + 4 * y - 20 = 0 ∧ 3 * x + 4 * y = 20) ↔ (x = 4 ∧ y = 2)) ∧
    ((x ^ 2 + y ^ 2 - 2 * x + 4 * y - 20 = 0 ∧ 4 * x - 3 * y = 35) ↔ (x = 5 ∧ y = -5)) ∧
    ploscina (4 - 8) (2 - -1) (1 - 8) (-2 - -1) + ploscina (1 - 8) (-2 - -1) (5 - 8) (-5 - -1) = 25 := by
  refine ⟨(matura3_sredisce x y).2.2.1.trans (matura3_sredisce x y).2.2.2,
    (obrazec_lega 8 (-1) 1 (-2) 5 (by norm_num)).2.2.2 (by norm_num), by norm_num, ?_, ?_, ?_⟩
  · rw [(matura3a x y).1]; exact matura3b.2.2.2.1 x y
  · rw [(matura3_sredisce x y).2.2.1]; exact (matura3c_B x y).2.1
  · rw [matura3_kvadrat.2.2.2.2.2.2.2.1]; norm_num

/-! ## Ustno vprašanje 2, Korak za korakom, Preveri se -/
/-- Ustno vprašanje 2 (RACUN enako): x² + y² − 2x + 5 = 0 je (x − 1)² + y² = −4 in nima nobene točke.
trditev: MAT-SS-3/kroznica#ustno2
besedilo: »Z dopolnjevanjem do popolnega kvadrata jo preoblikujemo v $(x - 1)^2 + y^2 = -4$. Vsota kvadratov ne more biti negativna, zato tej enačbi ne ustreza nobena točka.« -/
theorem ustno2 (x y : ℝ) : (x - 1) ^ 2 + y ^ 2 + 4 = x ^ 2 + y ^ 2 - 2 * x + 5 ∧
    (x ^ 2 + y ^ 2 - 2 * x + 5 = 0 ↔ (x - 1) ^ 2 + y ^ 2 = -4) ∧ x ^ 2 + y ^ 2 - 2 * x + 5 ≠ 0 := by
  refine ⟨by ring, ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩, fun h => ?_⟩
  nlinarith [sq_nonneg (x - 1), sq_nonneg y]
/-- Korak za korakom, korak 2: y = x + 1 vstavimo v x² + y² = 13.
trditev: MAT-SS-3/kroznica#korak2
besedilo: »Vstavimo v krožnico in dobimo enačbo $x^2 + (x + 1)^2 = 13$.« -/
theorem korak2 (x y : ℝ) : (x ^ 2 + y ^ 2 = 13 ∧ y = x + 1) ↔ (x ^ 2 + (x + 1) ^ 2 = 13 ∧ y = x + 1) := and_congr_left fun h => by rw [h]
/-- Korak za korakom, korak 3: kvadriranje in ureditev.
trditev: MAT-SS-3/kroznica#korak3
besedilo: »Kvadriramo: $x^2 + x^2 + 2x + 1 = 13$, to je enačba $2x^2 + 2x - 12 = 0$.« -/
theorem korak3 (x : ℝ) : (x ^ 2 + (x + 1) ^ 2 = 13 ↔ x ^ 2 + x ^ 2 + 2 * x + 1 = 13) ∧
    (x ^ 2 + x ^ 2 + 2 * x + 1 = 13 ↔ 2 * x ^ 2 + 2 * x - 12 = 0) := by constructor <;> constructor <;> intro h <;> linarith
/-- Korak za korakom, korak 4: delimo z 2.
trditev: MAT-SS-3/kroznica#korak4
besedilo: »Delimo z $2$: enačba $x^2 + x - 6 = 0$.« -/
theorem korak4 (x : ℝ) : 2 * x ^ 2 + 2 * x - 12 = 0 ↔ x ^ 2 + x - 6 = 0 := by constructor <;> intro h <;> linarith
/-- Korak za korakom, korak 5: diskriminanta x² + x − 6 je 1² − 4·(−6) = 25 > 0, premica y = x + 1 ima s krožnico x² + y² = 13 dve skupni točki
(sekanta).
trditev: MAT-SS-3/kroznica#korak5
besedilo: »Diskriminanta: $1^2 - 4 \cdot (-6) = 25$, pozitivna, torej sekanta.« -/
theorem korak5 : discrim (1 : ℝ) 1 (-6) = 1 ^ 2 - 4 * (-6) ∧ (1 : ℝ) ^ 2 - 4 * (-6) = 25 ∧ (0 : ℝ) < 25 ∧ (skupne 1 1 0 0 (√13)).encard = 2 := by
  refine ⟨by norm_num [discrim], by norm_num, by norm_num, (stevilo_skupnih _ _ _ _ _).1.1 ?_⟩
  rw [diskr, Real.sq_sqrt (by norm_num)]; norm_num [discrim]
/-- Korak za korakom, korak 6: rešitvi x² + x − 6 = 0 sta natanko 2 in −3; produkt je −6, vsota −1.
trditev: MAT-SS-3/kroznica#korak6
besedilo: »Rešitvi: $x_1 = 2$ in $x_2 = -3$ (preveri: $2 \cdot (-3) = -6$, $2 + (-3) = -1$).« -/
theorem korak6 (x : ℝ) : (x ^ 2 + x - 6 = 0 ↔ x = 2 ∨ x = -3) ∧ (2 : ℝ) * (-3) = -6 ∧ (2 : ℝ) + (-3) = -1 := by
  rw [← nicli]; refine ⟨?_, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith
/-- Korak za korakom, korak 8: točki (2, 3) in (−3, −2) ustrezata x² + y² = 13.
trditev: MAT-SS-3/kroznica#korak8
besedilo: »Preizkus: $2^2 + 3^2 = 13$ in $(-3)^2 + (-2)^2 = 13$. Obe točki ležita na krožnici.« -/
theorem korak8 : (2 : ℝ) ^ 2 + 3 ^ 2 = 13 ∧ (-3 : ℝ) ^ 2 + (-2) ^ 2 = 13 ∧ !₂[(2 : ℝ), 3] ∈ Metric.sphere !₂[(0 : ℝ), 0] (√13) ∧
    !₂[(-3 : ℝ), -2] ∈ Metric.sphere !₂[(0 : ℝ), 0] (√13) := by
  rw [na_kroznici (by positivity), na_kroznici (by positivity), Real.sq_sqrt (by norm_num)]; norm_num
/-- Drugače: Korak za korakom: premica y = x + 1 in krožnica x² + y² = 13 se sekata natanko v (2, 3) in (−3, −2) (koraki 2x² + 2x − 12 = 0, x² + x − 6
= 0, diskriminanta 1² − 4·(−6) = 25 > 0).
trditev: MAT-SS-3/kroznica#korak-za-korakom
besedilo: »Iz premice: $y_1 = 3$, $y_2 = -2$. Presečišči sta $(2, 3)$ in $(-3, -2)$.« -/
theorem korak_za_korakom (x y : ℝ) : ((x ^ 2 + y ^ 2 = 13 ∧ y = x + 1) ↔ ((x = 2 ∧ y = 3) ∨ (x = -3 ∧ y = -2))) ∧ (1 : ℝ) ^ 2 - 4 * (-6) = 25 ∧
    (2 : ℝ) * (-3) = -6 ∧ (2 : ℝ) + (-3) = -1 ∧ (2 : ℝ) ^ 2 + 3 ^ 2 = 13 ∧ (-3 : ℝ) ^ 2 + (-2) ^ 2 = 13 := by
  refine ⟨⟨?_, ?_⟩, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · rintro ⟨h, rfl⟩
    have k2 : x ^ 2 + (x + 1) ^ 2 = 13 := h
    have k3 : 2 * x ^ 2 + 2 * x - 12 = 0 := by linear_combination k2
    have k4 : x ^ 2 + x - 6 = 0 := by linear_combination k3 / 2
    have k6 : (x - 2) * (x + 3) = 0 := by linear_combination k4
    rcases mul_eq_zero.1 k6 with e | e
    · left; constructor <;> linarith
    · right; constructor <;> linarith
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
/-- Preveri se, vprašanje 1: (x − 2)² + y² = 9 je krožnica s središčem (2, 0) in polmerom 3; y² je (y − q)² pri q = 0.
trditev: MAT-SS-3/kroznica#preveri1-q
besedilo: »To je krožnica s središčem $(2, 0)$ in polmerom $3$; manjkajoči $q$ pomeni $q = 0$.« -/
theorem preveri1_q (x y : ℝ) : ((x - 2) ^ 2 + y ^ 2 = 9 ↔ !₂[x, y] ∈ Metric.sphere !₂[2, 0] 3) ∧ (y - 0) ^ 2 = y ^ 2 := by
  rw [na_kroznici (by norm_num), sub_zero]; norm_num
/-- Preveri se, vprašanje 1: x² + y² − 4x = 0 je (x − 2)² + y² = 4, krožnica s središčem (2, 0) in polmerom 2.
trditev: MAT-SS-3/kroznica#preveri1-f0
besedilo: »Dopolnjevanje da $(x - 2)^2 + y^2 = 4$, kar je krožnica s polmerom $2$. Prosti člen $0$ ne pomeni, da krožnice ni.« -/
theorem preveri1_F0 (x y : ℝ) : (x ^ 2 + y ^ 2 - 4 * x = 0 ↔ (x - 2) ^ 2 + y ^ 2 = 4) ∧
    ((x - 2) ^ 2 + y ^ 2 = 4 ↔ !₂[x, y] ∈ Metric.sphere !₂[2, 0] 2) := by
  rw [na_kroznici (by norm_num), sub_zero]
  exact ⟨(deljenje_z_2 x y).2.1, by norm_num⟩
/-- Preveri se, vprašanje 1: x² + y² + 2y = 3 je x² + (y + 1)² = 4, krožnica s središčem (0, −1).
trditev: MAT-SS-3/kroznica#preveri1-y
besedilo: »Dopolnjevanje da $x^2 + (y + 1)^2 = 4$, krožnica s središčem $(0, -1)$.« -/
theorem preveri1_y (x y : ℝ) : (x ^ 2 + y ^ 2 + 2 * y = 3 ↔ x ^ 2 + (y + 1) ^ 2 = 4) ∧
    (x ^ 2 + (y + 1) ^ 2 = 4 ↔ !₂[x, y] ∈ Metric.sphere !₂[0, -1] 2) := by
  rw [na_kroznici (by norm_num), sub_zero, sub_neg_eq_add]
  exact ⟨by constructor <;> intro h <;> linarith, by norm_num⟩
/-- Preveri se, vprašanje 1: (x + 1)² + (y − 3)² = −4 nima točke; x² + y² − 4x = 0 ↔ (x − 2)² + y² = 4; x² + y² + 2y = 3 ↔ x² + (y + 1)² = 4.
trditev: MAT-SS-3/kroznica#preveri1
besedilo: »Vsota kvadratov ne more biti negativna, zato enačbi $(x + 1)^2 + (y - 3)^2 = -4$ ne ustreza nobena točka.« -/
theorem preveri1 (x y : ℝ) : (x + 1) ^ 2 + (y - 3) ^ 2 ≠ -4 ∧ (x ^ 2 + y ^ 2 - 4 * x = 0 ↔ (x - 2) ^ 2 + y ^ 2 = 4) ∧
    (x ^ 2 + y ^ 2 + 2 * y = 3 ↔ x ^ 2 + (y + 1) ^ 2 = 4) := by
  refine ⟨fun h => by nlinarith [sq_nonneg (x + 1), sq_nonneg (y - 3)],
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩⟩
/-- Preveri se, vprašanje 2: x² + 8x = (x + 4)² − 16 in (x + 4)² = (x − p)² za vsak x natanko pri p = −4 (ne 4).
trditev: MAT-SS-3/kroznica#preveri2-predznak
besedilo: »Predznaka središča sta zamenjana: $x^2 + 8x = (x + 4)^2 - 16$ pomeni $p = -4$.« -/
theorem preveri2_predznak (p : ℝ) : (∀ x : ℝ, x ^ 2 + 8 * x = (x + 4) ^ 2 - 16) ∧ ((∀ x : ℝ, (x + 4) ^ 2 = (x - p) ^ 2) ↔ p = -4) ∧ (-4 : ℝ) ≠ 4 := by
  refine ⟨fun x => by ring, ⟨fun h => ?_, fun h x => by rw [h]; ring⟩, by norm_num⟩
  linarith [h 1, h 0]
/-- Preveri se, vprašanje 2: x² + y² + 8x − 2y + 8 = 0 ↔ (x + 4)² + (y − 1)² = 9: S(−4, 1), r = √9 = 3.
trditev: MAT-SS-3/kroznica#preveri2
besedilo: »$(x + 4)^2 - 16 + (y - 1)^2 - 1 + 8 = 0$, torej $(x + 4)^2 + (y - 1)^2 = 9$ in $r = 3$.« -/
theorem preveri2 (x y : ℝ) : (x ^ 2 + y ^ 2 + 8 * x - 2 * y + 8 = 0 ↔ (x + 4) ^ 2 - 16 + (y - 1) ^ 2 - 1 + 8 = 0) ∧
    (x ^ 2 + y ^ 2 + 8 * x - 2 * y + 8 = 0 ↔ (x - (-4)) ^ 2 + (y - 1) ^ 2 = 9) ∧ Real.sqrt 9 = 3 :=
  ⟨⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩, (napake 0).1⟩
/-- Preveri se, vprašanje 4: x² − 10x = (x − 5)² − 25, y² + 6y = (y + 3)² − 9; pravilna desna stran je 25 + 9 − 9 = 25 (ne 43), r = 5.
trditev: MAT-SS-3/kroznica#preveri4
besedilo: »Prosti člen $+9$ se pri prenosu na desno spremeni v $-9$: desna stran je $25 + 9 - 9 = 25$, zato je $r = 5$.« -/
theorem preveri4 (x y : ℝ) : x ^ 2 - 10 * x = (x - 5) ^ 2 - 25 ∧ y ^ 2 + 6 * y = (y + 3) ^ 2 - 9 ∧
    (x ^ 2 + y ^ 2 - 10 * x + 6 * y + 9 = 0 ↔ (x - 5) ^ 2 + (y + 3) ^ 2 = 25 + 9 - 9) ∧
    (25 + 9 - 9 : ℝ) = 25 ∧ (25 + 9 - 9 : ℝ) ≠ 43 ∧ Real.sqrt 25 = 5 := by
  refine ⟨by ring, by ring, ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    by norm_num, by norm_num, ?_⟩
  rw [show (25 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Preveri se, vprašanje 3: premica skozi središče (y = q + k(x − p) ali x = p) ima s krožnico (r > 0) dve skupni točki, diskriminanta je pozitivna.
trditev: MAT-SS-3/kroznica#preveri3-sredisce
besedilo: »Premica skozi središče je vedno sekanta, diskriminanta je takrat pozitivna.« -/
theorem preveri3_sredisce (k p q r : ℝ) (hr : 0 < r) : (skupne k (q - k * p) p q r).encard = 2 ∧ 0 < diskr k (q - k * p) p q r ∧
    {T : ℝ × ℝ | (T.1 - p) ^ 2 + (T.2 - q) ^ 2 = r ^ 2 ∧ T.1 = p}.encard = 2 :=
  ⟨(stevilo_skupnih _ _ _ _ _).1.1 (premica_skozi_sredisce k p q r hr).1, (premica_skozi_sredisce k p q r hr).1,
    (navpicna p p q r hr).1.1 (by simpa using hr)⟩
example := preveri3_sredisce 1 3 2 5 (by norm_num)
/-- Preveri se, vprašanje 5: točka bi bila na robu dosega natanko pri x² + y² = 9; za (2, 2) je vsota kvadratov 8, zato ni na robu.
trditev: MAT-SS-3/kroznica#preveri5-rob
besedilo: »Na robu bi bila, če bi bilo $x^2 + y^2 = 9$; tu je $8$.« -/
theorem preveri5_rob : (∀ x y : ℝ, !₂[x, y] ∈ Metric.sphere !₂[0, 0] 3 ↔ x ^ 2 + y ^ 2 = 9) ∧ (2 : ℝ) ^ 2 + 2 ^ 2 = 8 ∧
    !₂[(2 : ℝ), 2] ∉ Metric.sphere !₂[(0 : ℝ), 0] 3 := by
  have h : ∀ x y : ℝ, !₂[x, y] ∈ Metric.sphere !₂[0, 0] 3 ↔ x ^ 2 + y ^ 2 = 9 := fun x y => by
    rw [na_kroznici (by norm_num), sub_zero, sub_zero]; norm_num
  exact ⟨h, by norm_num, by rw [h]; norm_num⟩
/-- Preveri se, vprašanje 5: 2² + 2² = 8 < 9 = 3² (kmetija je v dosegu), razdalja √8 ≈ 2,83 km.
trditev: MAT-SS-3/kroznica#preveri5
besedilo: »Kmetija je $\sqrt{8} \approx 2{,}83\,\mathrm{km}$ od vzletišča, torej znotraj kroga z enačbo roba $x^2 + y^2 = 9$.« -/
theorem preveri5 : (2 : ℝ) ^ 2 + 2 ^ 2 = 8 ∧ (8 : ℝ) < 3 ^ 2 ∧ |Real.sqrt 8 - 283 / 100| < 5 / 1000 :=
  ⟨by norm_num, by norm_num, koren_priblizno (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
/-- Preveri se, vprašanje 6 (RACUN enako, resi): krožnica x² + y² = 25 in hiperbola y = 12/x imata natanko 4 skupne točke (3, 4), (4, 3), (−3, −4),
(−4, −3); x²(x² + (12/x)² − 25) = x⁴ − 25x² + 144 (x ≠ 0), z² − 25z + 144 = 0 ↔ z = 9 ali z = 16.
trditev: MAT-SS-3/kroznica#preveri6
besedilo: »Vstavimo $y = \frac{12}{x}$ in pomnožimo z $x^2$: $x^4 - 25x^2 + 144 = 0$, torej $x^2 = 9$ ali $x^2 = 16$. Točke so $(3, 4)$, $(4, 3)$, $(-3, -4)$ in $(-4, -3)$.« -/
theorem preveri6 (x y z : ℝ) : ((x ^ 2 + y ^ 2 = 25 ∧ y = 12 / x) ↔ ((x = 3 ∧ y = 4) ∨ (x = 4 ∧ y = 3) ∨ (x = -3 ∧ y = -4) ∨ (x = -4 ∧ y = -3))) ∧
    (x ≠ 0 → x ^ 2 * (x ^ 2 + (12 / x) ^ 2 - 25) = x ^ 4 - 25 * x ^ 2 + 144) ∧ (z ^ 2 - 25 * z + 144 = 0 ↔ z = 9 ∨ z = 16) := by
  have kz : ∀ z : ℝ, z ^ 2 - 25 * z + 144 = 0 ↔ z = 9 ∨ z = 16 := by
    intro z
    rw [show z ^ 2 - 25 * z + 144 = (z - 9) * (z - 16) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  have ke : ∀ x : ℝ, x ≠ 0 → x ^ 2 * (x ^ 2 + (12 / x) ^ 2 - 25) = x ^ 4 - 25 * x ^ 2 + 144 := by intro x hx; field_simp; ring
  refine ⟨⟨?_, ?_⟩, ke x, kz z⟩
  · rintro ⟨h, rfl⟩
    have hx : x ≠ 0 := by rintro rfl; norm_num at h
    have k : x ^ 4 - 25 * x ^ 2 + 144 = 0 := by rw [← ke x hx, h]; ring
    have k' : (x ^ 2) ^ 2 - 25 * x ^ 2 + 144 = 0 := by linear_combination k
    rcases (kz (x ^ 2)).1 k' with e | e
    · have : (x - 3) * (x + 3) = 0 := by linear_combination e
      rcases mul_eq_zero.1 this with f | f
      · left; have : x = 3 := by linarith
        subst this; norm_num
      · right; right; left; have : x = -3 := by linarith
        subst this; norm_num
    · have : (x - 4) * (x + 4) = 0 := by linear_combination e
      rcases mul_eq_zero.1 this with f | f
      · right; left; have : x = 4 := by linarith
        subst this; norm_num
      · right; right; right; have : x = -4 := by linarith
        subst this; norm_num
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
example := (preveri6 3 4 9).2.1 (by norm_num)
/-- Preveri se, vprašanje 6: s pozitivnim x sta le dve skupni točki; x = −3 in x = −4 data še dve na drugi veji y = 12/x (x < 0), vseh je 4, ne 2.
trditev: MAT-SS-3/kroznica#preveri6-veja
besedilo: »Upošteval si le pozitivna $x$. Za $x = -3$ in $x = -4$ dobiš točki na drugi veji hiperbole.« -/
theorem preveri6_veja (x y : ℝ) : ((x ^ 2 + y ^ 2 = 25 ∧ y = 12 / x ∧ 0 < x) ↔ ((x = 3 ∧ y = 4) ∨ (x = 4 ∧ y = 3))) ∧
    ((x ^ 2 + y ^ 2 = 25 ∧ y = 12 / x ∧ x < 0) ↔ ((x = -3 ∧ y = -4) ∨ (x = -4 ∧ y = -3))) := by
  rw [← and_assoc, ← and_assoc, (preveri6 x y 0).1]
  constructor <;> constructor
  · rintro ⟨h | h | h | h, h0⟩
    · exact Or.inl h
    · exact Or.inr h
    all_goals linarith [h.1]
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
  · rintro ⟨h | h | h | h, h0⟩
    · linarith [h.1]
    · linarith [h.1]
    · exact Or.inl h
    · exact Or.inr h
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
/-- Preveri se, vprašanje 7 (RACUN vrednost): r = √((−4 − 2)² + (7 + 1)²) = √(36 + 64) = √100 = 10.
trditev: MAT-SS-3/kroznica#preveri7
besedilo: »$r = \sqrt{(-4 - 2)^2 + (7 + 1)^2} = \sqrt{36 + 64} = \sqrt{100} = 10$« -/
theorem preveri7 : Real.sqrt ((-4 - 2) ^ 2 + (7 + 1) ^ 2) = Real.sqrt (36 + 64) ∧ Real.sqrt (36 + 64) = Real.sqrt 100 ∧ Real.sqrt 100 = 10 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Preveri se, vprašanje 7: 100 je r² = 6² + 8² (razliki koordinat sta −6 in 8), polmer je √100 = 10, ne 100.
trditev: MAT-SS-3/kroznica#preveri7-kvadrat
besedilo: »To je $r^2 = 6^2 + 8^2$. Polmer je koren te vsote.« -/
theorem preveri7_kvadrat : dist !₂[(-4 : ℝ), 7] !₂[(2 : ℝ), -1] ^ 2 = 6 ^ 2 + 8 ^ 2 ∧ (6 : ℝ) ^ 2 + 8 ^ 2 = 100 ∧
    dist !₂[(-4 : ℝ), 7] !₂[(2 : ℝ), -1] = √(6 ^ 2 + 8 ^ 2) ∧ √((6 : ℝ) ^ 2 + 8 ^ 2) = 10 ∧ (10 : ℝ) ≠ 100 := by
  have h : dist !₂[(-4 : ℝ), 7] !₂[(2 : ℝ), -1] = √(6 ^ 2 + 8 ^ 2) := by rw [razdalja]; norm_num
  rw [h, Real.sq_sqrt (by norm_num)]
  exact ⟨rfl, by norm_num, rfl, koren_je (by norm_num) (by norm_num), by norm_num⟩
/-- Preveri se, vprašanje 7: s prištetima koordinatama izide (−4 + 2)² + (7 − 1)² = 40 in √40 ≈ 6,32; pravilno (−4 − 2)² + (7 − (−1))² je 100, torej
10.
trditev: MAT-SS-3/kroznica#preveri7-predznak
besedilo: »Koordinati središča si prištel namesto odštel: $(-4 + 2)^2 + (7 - 1)^2 = 40$. Pravilno je $(-4 - 2)^2 + (7 - (-1))^2$.« -/
theorem preveri7_predznak : ((-4 : ℝ) + 2) ^ 2 + (7 - 1) ^ 2 = 40 ∧ |√(40 : ℝ) - 6.32| < 0.005 ∧
    dist !₂[(-4 : ℝ), 7] !₂[(2 : ℝ), -1] = √((-4 - 2) ^ 2 + (7 - -1) ^ 2) ∧ √(((-4 : ℝ) - 2) ^ 2 + (7 - -1) ^ 2) = 10 ∧ (40 : ℝ) ≠ 100 := by
  refine ⟨by norm_num, koren_priblizno ?_ ?_ ?_ ?_, razdalja _ _ _ _, koren_je ?_ ?_, ?_⟩ <;> norm_num

end Evklid.Lekcije.MAT_SS_3.Kroznica
