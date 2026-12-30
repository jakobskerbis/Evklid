/-
vir: content/lessons/MAT-SS-4/doloceni-integral.md
sha256: e5c58ad519adc8d33c097b7e5756f1af4538f7e4b4e07ed9382a3f507c380bc3
Model: enote so izpuščene (pretvorba 1 L = 1000 cm³ je deljenje s 1000; »m/s · s = m« je račun s poljubnima enotama m in
s ≠ 0). Določeni integral je Mathlibov (Lebesgueov) `∫ x in a..b, f x`. Ploščina lika je ploščinska mera množice v ravnini
(`ploscina`), lik med grafoma je `regionBetween f g`, lik med grafom f in osjo x je `lik f a b` (brez robov, ki imajo
ploščino 0); dokazano je, da je to ∫ (g − f) oziroma ∫ |f|. Vrtenina je množica točk (x, w) ∈ ℝ × ℂ z a ≤ x ≤ b in
|w| ≤ |f(x)| (w je točka ravnine, pravokotne na os x), njena prostornina je mera te množice. Približki: napaka pod pol
enote zadnjega mesta.
Ni v Leanu: zgodbe v uvodu in v »Drugače« (trener, kolesar, GPS, števec kilometrov, kovanci, pokal); risbe in
simulacija »Ploščina pod grafom in Riemannove vsote« (tudi trditev, da sredinsko pravilo konvergira najhitreje); definicija
določenega integrala s spodnjimi in zgornjimi vsotami za splošno zvezno funkcijo (Mathlib integral definira po
Lebesgueu; dokazane so vsote za x² na [0, 1], njihove limite in vrednost integrala); prostornina vrtenine kot limita vsote
rezin (formula je dokazana iz ploščin presekov, ne z vsotami valjev); besedila nalog (dane funkcije in podatki), vprašanja in
ponujeni odgovori v Preveri se; razlaga »Arhimed«; točkovanje maturitetnih nalog.
Opomba: `kviz3` (π ∫ (2f)² = 4 · π ∫ f²) je zapisan brez predpostavke o integrabilnosti; za f, pri kateri f²
ni integrabilna, velja le zaradi Leanovega dogovora, da je integral take funkcije 0 (obe strani sta 0).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.DoloceniIntegral

open Real intervalIntegral Filter Topology

/-- Pomožna taktika za izenačenje odvodov v verigah `HasDerivAt`. -/
local macro "odv" : tactic =>
  `(tactic| first | ring | (norm_num; done) | (norm_num; ring) | (simp; ring) | (field_simp; ring))

/-- Razlaga, blok 4: Newton-Leibnizova formula ∫ₐᵇ f(x) dx = F(b) − F(a) za zvezno f in vsako
primitivno funkcijo F (na intervalu med a in b).
trditev: MAT-SS-4/doloceni-integral#newton-leibniz
besedilo: »Če je $F$ katera koli primitivna funkcija zvezne funkcije $f$ na intervalu $[a, b]$, velja $\int_a^b f(x) dx = F(b) - F(a)$.« -/
theorem newton_leibniz (f F : ℝ → ℝ) (a b : ℝ) (hf : ContinuousOn f (Set.uIcc a b))
    (hF : ∀ x ∈ Set.uIcc a b, HasDerivAt F (f x) x) : ∫ x in a..b, f x = F b - F a :=
  integral_eq_sub_of_hasDerivAt hF (hf.intervalIntegrable)

/-- Predpostavke trditve `newton_leibniz` se dajo izpolniti (f = 2x, F = x²). -/
example : ContinuousOn (fun x : ℝ => 2 * x) (Set.uIcc 0 1) ∧
    ∀ x ∈ Set.uIcc (0:ℝ) 1, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x :=
  ⟨by fun_prop, fun x _ => by simpa using hasDerivAt_pow 2 x⟩

/-- Predpostavke trditve `newton_leibniz` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : ContinuousOn (fun x : ℝ => 2 * x) (Set.uIcc 0 1) ∧ ∀ x ∈ Set.uIcc (0:ℝ) 1, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x :=
    ⟨by fun_prop, fun x _ => by simpa using hasDerivAt_pow 2 x⟩
  newton_leibniz (hf := w.1) (hF := w.2)

/-- Pomožna oblika Newton-Leibnizove formule za funkcije, zvezne na vsej realni osi.
pomozno -/
theorem nl (f F : ℝ → ℝ) (a b : ℝ) (hF : ∀ x, HasDerivAt F (f x) x) (hf : Continuous f) :
    ∫ x in a..b, f x = F b - F a :=
  integral_eq_sub_of_hasDerivAt (fun x _ => hF x) (hf.intervalIntegrable a b)

/-- Predpostavke trditve `nl` se dajo izpolniti (f = 2x, F = x²). -/
example : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x) ∧ Continuous (fun x : ℝ => 2 * x) :=
  ⟨fun x => by simpa using hasDerivAt_pow 2 x, by fun_prop⟩

/-- Ploščina množice v ravnini (mera). -/
noncomputable def ploscina (S : Set (ℝ × ℝ)) : ℝ := (MeasureTheory.volume S).toReal

/-- Lik med grafom f in osjo x na intervalu od a do b: točke strogo med 0 in f(x). -/
def lik (f : ℝ → ℝ) (a b : ℝ) : Set (ℝ × ℝ) :=
  regionBetween (fun x => min (f x) 0) (fun x => max (f x) 0) (Set.Ioc a b)

/-- Vrtenina: graf f na [a, b], zavrten okoli osi x (w je točka ravnine, pravokotne na os x). -/
def vrtenina (f : ℝ → ℝ) (a b : ℝ) : Set (ℝ × ℂ) := {p | p.1 ∈ Set.Icc a b ∧ ‖p.2‖ ≤ |f p.1|}

/-- Prostornina telesa (mera). -/
noncomputable def prostornina (S : Set (ℝ × ℂ)) : ℝ := (MeasureTheory.volume S).toReal

/-- Formula in povzetek: na ℝ zvezna f ima primitivno funkcijo; če je f zvezna le na [a, b] in F tam njena primitivna
funkcija, je ∫ₐᵇ f(x) dx = F(b) − F(a).
trditev: MAT-SS-4/doloceni-integral#newton-leibniz-povzetek
besedilo: »$\int_a^b f(x)\,dx = F(b) - F(a)$« -/
theorem newton_leibniz_povzetek (f : ℝ → ℝ) : (Continuous f → ∃ F : ℝ → ℝ, ∀ x, HasDerivAt F (f x) x) ∧
    ∀ (a b : ℝ) (F : ℝ → ℝ), ContinuousOn f (Set.uIcc a b) → (∀ x ∈ Set.uIcc a b, HasDerivAt F (f x) x) →
      ∫ x in a..b, f x = F b - F a :=
  ⟨fun hf => ⟨fun u => ∫ t in (0:ℝ)..u, f t, fun x => (hf.integral_hasStrictDerivAt 0 x).hasDerivAt⟩,
    fun a b F hf hF => newton_leibniz f F a b hf hF⟩
example := And.intro ((newton_leibniz_povzetek (fun x => 2 * x)).1 (by fun_prop)) ((newton_leibniz_povzetek (fun x => 2 * x)).2
  0 1 (fun x => x ^ 2) (by fun_prop) (fun x _ => by simpa using hasDerivAt_pow 2 x))

/-- Povzetek: če je s(t) lega in s' = v (v zvezna), je s(t₂) − s(t₁) = ∫ v(t) dt; pri v ≥ 0 je to prevožena pot, sicer premik.
trditev: MAT-SS-4/doloceni-integral#pot
besedilo: »$$s = \int_{t_1}^{t_2} v(t)\,dt$$« -/
theorem pot (s v : ℝ → ℝ) (hs : ∀ t, HasDerivAt s (v t) t) (hv : Continuous v) (t₁ t₂ : ℝ) :
    s t₂ - s t₁ = ∫ t in t₁..t₂, v t := (nl v s t₁ t₂ hs hv).symm
example := pot (fun t => t ^ 2) (fun t => 2 * t) (fun x => by simpa using hasDerivAt_pow 2 x) (by fun_prop) 0 1

/-- Razlaga, blok 4, in ustno vprašanje 2: ploščina A(x) = ∫ₐˣ f(t) dt zvezne funkcije f ima odvod
A'(x) = f(x), je torej primitivna funkcija integranda, in A(a) = 0.
trditev: MAT-SS-4/doloceni-integral#ploscinska-funkcija
besedilo: »v limiti $A'(x) = f(x)$. Ploščina je torej primitivna funkcija integranda.« -/
theorem ploscinska_funkcija (f : ℝ → ℝ) (hf : Continuous f) (a x : ℝ) :
    HasDerivAt (fun u => ∫ t in a..u, f t) (f x) x ∧ ∫ t in a..a, f t = 0 :=
  ⟨(hf.integral_hasStrictDerivAt a x).hasDerivAt, integral_same⟩

/-- Predpostavka trditve `ploscinska_funkcija` se da izpolniti (f = x²). -/
example : Continuous (fun x : ℝ => x ^ 2) := by fun_prop

/-- Predpostavke trditve `ploscinska_funkcija` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Continuous (fun x : ℝ => x ^ 2) := by fun_prop
  ploscinska_funkcija (hf := w)

/-- Razlaga, blok 4, in ustno vprašanje 2: konstanta C se v razliki izniči,
(F(b) + C) − (F(a) + C) = F(b) − F(a).
trditev: MAT-SS-4/doloceni-integral#konstanta-se-izgubi
besedilo: »se v razliki $\bigl(F(b) + C\bigr) - \bigl(F(a) + C\bigr)$ konstanta odšteje,« -/
theorem konstanta_se_izgubi (F : ℝ → ℝ) (a b C : ℝ) : (F b + C) - (F a + C) = F b - F a := by ring

/-- Pomožno: ploščina med grafoma zveznih funkcij f ≤ g je ∫ (g − f).
pomozno -/
theorem ploscina_med (f g : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b))
    (hg : ContinuousOn g (Set.Icc a b)) (h : ∀ x ∈ Set.Icc a b, f x ≤ g x) :
    ploscina (regionBetween f g (Set.Ioc a b)) = ∫ x in a..b, (g x - f x) := by
  have hi : 0 ≤ ∫ x in a..b, (g x - f x) := integral_nonneg hab fun x hx => sub_nonneg.mpr (h x hx)
  rw [integral_of_le hab] at hi ⊢
  unfold ploscina
  rw [MeasureTheory.Measure.volume_eq_prod, volume_regionBetween_eq_integral
    (hf.integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self) (hg.integrableOn_Icc.mono_set Set.Ioc_subset_Icc_self)
    measurableSet_Ioc fun x hx => h x (Set.Ioc_subset_Icc_self hx)]
  exact ENNReal.toReal_ofReal hi

/-- Pomožno: ploščina lika med grafom zvezne f in osjo x je ∫ |f|.
pomozno -/
theorem ploscina_lik (f : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b)) :
    ploscina (lik f a b) = ∫ x in a..b, |f x| := by
  unfold lik
  rw [ploscina_med _ _ a b hab (hf.inf continuousOn_const) (hf.sup continuousOn_const)
    fun x _ => (min_le_right _ _).trans (le_max_right _ _)]
  refine integral_congr fun x _ => ?_
  rcases le_total (f x) 0 with h | h
  · simp [h, abs_of_nonpos h]
  · simp [h, abs_of_nonneg h]

/-- Razlaga, blok 7: če je graf g na [a, b] nad grafom f, je ploščina lika med njima ∫ₐᵇ (g(x) − f(x)) dx.
trditev: MAT-SS-4/doloceni-integral#ploscina-med-krivuljama
besedilo: »Če je na intervalu $[a, b]$ graf $g$ ves čas nad grafom $f$, je ploščina vmes $\int_a^b \bigl(g(x) - f(x)\bigr)\,dx$: zgornja minus spodnja« -/
theorem ploscina_med_krivuljama (f g : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b))
    (hg : ContinuousOn g (Set.Icc a b)) (h : ∀ x ∈ Set.Icc a b, f x ≤ g x) :
    ploscina (regionBetween f g (Set.Ioc a b)) = ∫ x in a..b, (g x - f x) := ploscina_med f g a b hab hf hg h
example := ploscina_med_krivuljama (fun _ => 0) (fun _ => 1) 0 1 zero_le_one (by fun_prop) (by fun_prop)
  (fun _ _ => zero_le_one)

/-- Razlaga, blok 8, povzetek in ustno vprašanje 3: presek vrtenine pri x je krog s ploščino π f(x)², prostornina
vrtenine pa je V = π ∫ₐᵇ f(x)² dx (f zvezna na [a, b]).
trditev: MAT-SS-4/doloceni-integral#vrtenina
besedilo: »$V = \pi \int_a^b f(x)^2\,dx$« -/
theorem prostornina_vrtenine (f : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b)) :
    (∀ x ∈ Set.Icc a b, MeasureTheory.volume {w | (x, w) ∈ vrtenina f a b} = ENNReal.ofReal (π * f x ^ 2)) ∧
      prostornina (vrtenina f a b) = π * ∫ x in a..b, f x ^ 2 := by
  have hs : ∀ x ∈ Set.Icc a b, MeasureTheory.volume {w | (x, w) ∈ vrtenina f a b} = ENNReal.ofReal (π * f x ^ 2) := by
    intro x hx
    have e : {w | (x, w) ∈ vrtenina f a b} = Metric.closedBall (0:ℂ) |f x| := by
      ext w; simp only [vrtenina, Set.mem_ofPred_eq, mem_closedBall_zero_iff, hx, true_and]
    rw [e, Complex.volume_closedBall, ← ENNReal.ofReal_pow (abs_nonneg _), sq_abs, mul_comm π,
      ENNReal.ofReal_mul (sq_nonneg _), ← NNReal.coe_real_pi, ENNReal.ofReal_coe_nnreal]
  refine ⟨hs, ?_⟩
  have hm : MeasurableSet (vrtenina f a b) := by
    have hc : IsClosed {p : ℝ × ℂ | p.1 ∈ Set.Icc a b} := isClosed_Icc.preimage continuous_fst
    exact (hc.isClosed_le (f := fun p : ℝ × ℂ => ‖p.2‖) (g := fun p => |f p.1|) (by fun_prop)
      (hf.comp continuousOn_fst fun p hp => hp).abs).measurableSet
  have hi : MeasureTheory.IntegrableOn (fun x => π * f x ^ 2) (Set.Icc a b) :=
    ContinuousOn.integrableOn_Icc (continuousOn_const.mul (hf.pow 2))
  have hl : MeasureTheory.volume (vrtenina f a b) = ENNReal.ofReal (∫ x in Set.Icc a b, π * f x ^ 2) := by
    rw [MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_apply hm,
      MeasureTheory.ofReal_integral_eq_lintegral_ofReal hi (Eventually.of_forall fun x => mul_nonneg pi_pos.le (sq_nonneg _)),
      ← MeasureTheory.lintegral_indicator measurableSet_Icc]
    refine MeasureTheory.lintegral_congr fun x => ?_
    by_cases hx : x ∈ Set.Icc a b
    · rw [Set.indicator_of_mem hx]; exact hs x hx
    · have e : Prod.mk x ⁻¹' vrtenina f a b = ∅ := Set.eq_empty_of_forall_notMem fun w hw => hx hw.1
      rw [Set.indicator_of_notMem hx, e, MeasureTheory.measure_empty]
  have h0 : 0 ≤ π * ∫ x in a..b, f x ^ 2 := mul_nonneg pi_pos.le (integral_nonneg hab fun x _ => sq_nonneg _)
  rw [prostornina, hl, MeasureTheory.integral_Icc_eq_integral_Ioc, ← integral_of_le hab, integral_const_mul,
    ENNReal.toReal_ofReal h0]
example := prostornina_vrtenine (fun x => x) 0 1 zero_le_one (by fun_prop)

/-- Razlaga, blok 1: pravokotnik 10 s × 6 m/s ima ploščino 60 m, tj. ∫₀¹⁰ 6 dt = 60.
trditev: MAT-SS-4/doloceni-integral#kolesar
besedilo: »Lik pod njo je pravokotnik s stranicama $10 \mathrm{s}$ in $6 \mathrm{m/s}$, njegova ploščina pa je $60 \mathrm{m}$, ravno prevožena pot.« -/
theorem kolesar : ∫ _t in (0:ℝ)..10, (6:ℝ) = 60 := by
  rw [integral_const]; norm_num

/-- Spodnja vsota za x² na [0, 1] z n deli (višina na levem robu). -/
noncomputable def spodnja (n : ℕ) : ℝ := ∑ i ∈ Finset.range n, (1 / n) * ((i : ℝ) / n) ^ 2

/-- Zgornja vsota za x² na [0, 1] z n deli (višina na desnem robu). -/
noncomputable def zgornja (n : ℕ) : ℝ := ∑ i ∈ Finset.range n, (1 / n) * (((i : ℝ) + 1) / n) ^ 2

/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem vsota_kvadratov (n : ℕ) :
    ∑ i ∈ Finset.range n, (i : ℝ) ^ 2 = ((n : ℝ) - 1) * n * (2 * n - 1) / 6 := by
  induction n with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ, ih]; push_cast; ring

/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem vsota_kvadratov' (n : ℕ) :
    ∑ i ∈ Finset.range n, ((i : ℝ) + 1) ^ 2 = ((n : ℝ) + 1) * n * (2 * n + 1) / 6 := by
  induction n with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ, ih]; push_cast; ring

/-- Razlaga, blok 2: za n ≥ 1 je spodnja vsota (n − 1)(2n − 1)/(6n²).
pomozno -/
theorem spodnja_formula (n : ℕ) (hn : n ≠ 0) :
    spodnja n = ((n : ℝ) - 1) * (2 * n - 1) / (6 * n ^ 2) := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  unfold spodnja
  simp_rw [div_pow, ← Finset.mul_sum, ← Finset.sum_div, vsota_kvadratov]
  field_simp

/-- Razlaga, blok 2: za n ≥ 1 je zgornja vsota (n + 1)(2n + 1)/(6n²).
pomozno -/
theorem zgornja_formula (n : ℕ) (hn : n ≠ 0) :
    zgornja n = ((n : ℝ) + 1) * (2 * n + 1) / (6 * n ^ 2) := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  unfold zgornja
  simp_rw [div_pow, ← Finset.mul_sum, ← Finset.sum_div, vsota_kvadratov']
  field_simp

/-- Predpostavka trditev `spodnja_formula` in `zgornja_formula` se da izpolniti (n = 4). -/
example : (4 : ℕ) ≠ 0 := by norm_num

/-- Predpostavke trditve `zgornja_formula` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (4 : ℕ) ≠ 0 := by norm_num
  zgornja_formula (hn := w)

/-- Predpostavke trditve `spodnja_formula` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (4 : ℕ) ≠ 0 := by norm_num
  spodnja_formula (hn := w)

/-- Razlaga, blok 2, tabela: pri n = 4 sta vsoti 0,21875 in 0,46875.
trditev: MAT-SS-4/doloceni-integral#tabela-4
besedilo: »| $4$ | $0{,}21875$ | $0{,}46875$ |« -/
theorem tabela_4 : spodnja 4 = 0.21875 ∧ zgornja 4 = 0.46875 := by
  rw [spodnja_formula 4 (by norm_num), zgornja_formula 4 (by norm_num)]; norm_num

/-- Razlaga, blok 2, tabela: pri n = 10 sta vsoti 0,285 in 0,385.
trditev: MAT-SS-4/doloceni-integral#tabela-10
besedilo: »| $10$ | $0{,}285$ | $0{,}385$ |« -/
theorem tabela_10 : spodnja 10 = 0.285 ∧ zgornja 10 = 0.385 := by
  rw [spodnja_formula 10 (by norm_num), zgornja_formula 10 (by norm_num)]; norm_num

/-- Razlaga, blok 2, tabela: pri n = 100 sta vsoti 0,32835 in 0,33835.
trditev: MAT-SS-4/doloceni-integral#tabela-100
besedilo: »| $100$ | $0{,}32835$ | $0{,}33835$ |« -/
theorem tabela_100 : spodnja 100 = 0.32835 ∧ zgornja 100 = 0.33835 := by
  rw [spodnja_formula 100 (by norm_num), zgornja_formula 100 (by norm_num)]; norm_num

/-- Razlaga, blok 2, in prvi »Premisli«: razlika zgornje in spodnje vsote je 1/n
(0,25; 0,1; 0,01 in pri n = 1000 0,001).
trditev: MAT-SS-4/doloceni-integral#razlika-vsot
besedilo: »Razlika je torej $\frac{1}{n}$.« -/
theorem razlika_vsot (n : ℕ) (hn : n ≠ 0) : zgornja n - spodnja n = 1 / n := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  rw [zgornja_formula n hn, spodnja_formula n hn]; field_simp; ring

/-- Predpostavka trditve `razlika_vsot` se da izpolniti (n = 1000). -/
example : (1000 : ℕ) ≠ 0 := by norm_num

/-- Predpostavke trditve `razlika_vsot` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1000 : ℕ) ≠ 0 := by norm_num
  razlika_vsot (hn := w)

/-- Prvi »Premisli«: pri n = 1000 je razlika 0,001.
trditev: MAT-SS-4/doloceni-integral#razlika-1000
besedilo: »$0{,}001$.«
besedilo-kratko: odgovor »Premisli« na vprašanje za n = 1000 -/
theorem razlika_1000 : zgornja 1000 - spodnja 1000 = 0.001 := by
  rw [razlika_vsot 1000 (by norm_num)]; norm_num

/-- Drugi »Premisli«, uvodna trditev: razlike vsot pri n = 4, 10 in 100 so 0,25; 0,1 in 0,01.
trditev: MAT-SS-4/doloceni-integral#razlike-vsot
besedilo: »Razlika med zgornjo in spodnjo vsoto je bila $0{,}25$; $0{,}1$ in $0{,}01$« -/
theorem razlike_vsot : zgornja 4 - spodnja 4 = 0.25 ∧ zgornja 10 - spodnja 10 = 0.1 ∧
    zgornja 100 - spodnja 100 = 0.01 := by
  rw [razlika_vsot 4 (by norm_num), razlika_vsot 10 (by norm_num), razlika_vsot 100 (by norm_num)]; norm_num

/-- Razlaga, blok 2: prava ploščina 1/3 je med vsotama, spodnja < 1/3 < zgornja za vsak n ≥ 1.
trditev: MAT-SS-4/doloceni-integral#vsoti-okoli-tretjine
besedilo: »Prava ploščina je vedno nekje vmes.« -/
theorem vsoti_okoli_tretjine (n : ℕ) (hn : n ≠ 0) : spodnja n < 1 / 3 ∧ 1 / 3 < zgornja n := by
  have hpos : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hn
  rw [spodnja_formula n hn, zgornja_formula n hn]
  constructor
  · rw [div_lt_iff₀ (by positivity)]; nlinarith
  · rw [lt_div_iff₀ (by positivity)]; nlinarith

/-- Predpostavka trditve `vsoti_okoli_tretjine` se da izpolniti (n = 1). -/
example : (1 : ℕ) ≠ 0 := by norm_num

/-- Predpostavke trditve `vsoti_okoli_tretjine` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℕ) ≠ 0 := by norm_num
  vsoti_okoli_tretjine (hn := w)

/-- Razlaga, blok 2: obe vsoti se stiskata k istemu številu 1/3.
trditev: MAT-SS-4/doloceni-integral#vsoti-limita
besedilo: »Obe vsoti se stiskata k istemu številu, $\frac{1}{3}$.« -/
theorem vsoti_limita : Tendsto spodnja atTop (𝓝 (1 / 3)) ∧ Tendsto zgornja atTop (𝓝 (1 / 3)) := by
  have hu := (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ))
  have h1 : Tendsto (fun n : ℕ => 1 / 3 - 1 / 2 * (1 / (n : ℝ)) + 1 / 6 * (1 / (n : ℝ)) ^ 2) atTop
      (𝓝 (1 / 3)) := by
    have := ((tendsto_const_nhds (x := (1 / 3 : ℝ))).sub (hu.const_mul (1 / 2))).add
      ((hu.pow 2).const_mul (1 / 6))
    simpa using this
  have h2 : Tendsto (fun n : ℕ => 1 / 3 + 1 / 2 * (1 / (n : ℝ)) + 1 / 6 * (1 / (n : ℝ)) ^ 2) atTop
      (𝓝 (1 / 3)) := by
    have := ((tendsto_const_nhds (x := (1 / 3 : ℝ))).add (hu.const_mul (1 / 2))).add
      ((hu.pow 2).const_mul (1 / 6))
    simpa using this
  constructor
  · refine h1.congr' ?_
    filter_upwards [eventually_ne_atTop 0] with n hn
    have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
    rw [spodnja_formula n hn]; field_simp; ring
  · refine h2.congr' ?_
    filter_upwards [eventually_ne_atTop 0] with n hn
    have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
    rw [zgornja_formula n hn]; field_simp; ring

/-- Razlaga, bloka 2 in 4: ∫₀¹ x² dx = F(1) − F(0) = 1/3 za F(x) = x³/3.
trditev: MAT-SS-4/doloceni-integral#integral-x2
besedilo: »za $f(x) = x^2$ je $F(x) = \frac{x^3}{3}$ in $F(1) - F(0) = \frac{1}{3}$,« -/
theorem integral_x2 : ∫ x in (0:ℝ)..1, x ^ 2 = 1 / 3 := by
  calc ∫ x in (0:ℝ)..1, x ^ 2 = 1 ^ 3 / 3 - 0 ^ 3 / 3 :=
        nl (fun x => x ^ 2) (fun x => x ^ 3 / 3) 0 1
          (fun x => by simpa using (hasDerivAt_pow 3 x).div_const 3) (by fun_prop)
    _ = 1 / 3 := by norm_num

/-- Razlaga, blok 5, »Premisli«: ∫₋₁¹ x³ dx = 0.
trditev: MAT-SS-4/doloceni-integral#integral-x3-simetricen
besedilo: »Integral je $0$: graf je simetričen glede na izhodišče, del pod osjo je enako velik kot del nad njo.« -/
theorem integral_x3_simetricen : ∫ x in (-1:ℝ)..1, x ^ 3 = 0 := by
  rw [integral_pow]; norm_num

/-- Razlaga, blok 5, »Premisli«: ploščina lika med y = x³ in osjo x na [−1, 1] je
∫₋₁¹ |x³| dx = 2 · ∫₀¹ x³ dx = 2 · 1/4 = 1/2.
trditev: MAT-SS-4/doloceni-integral#ploscina-x3
besedilo: »Ploščina pa je $2 \cdot \int_0^1 x^3 dx = 2 \cdot \frac{1}{4} = \frac{1}{2}$.« -/
theorem ploscina_x3 : ∫ x in (-1:ℝ)..1, |x ^ 3| = 2 * ∫ x in (0:ℝ)..1, x ^ 3 ∧
    2 * ∫ x in (0:ℝ)..1, x ^ 3 = 1 / 2 := by
  have hc : Continuous (fun x : ℝ => |x ^ 3|) := by fun_prop
  have hsplit := integral_add_adjacent_intervals (hc.intervalIntegrable (μ := MeasureTheory.volume) (-1) 0)
    (hc.intervalIntegrable 0 1)
  have h1 : ∫ x in (-1:ℝ)..0, |x ^ 3| = ∫ x in (-1:ℝ)..0, -x ^ 3 := by
    refine integral_congr (fun x hx => ?_)
    rw [Set.uIcc_of_le (by norm_num)] at hx
    rw [abs_of_nonpos (by nlinarith [hx.2, sq_nonneg x])]
  have h2 : ∫ x in (0:ℝ)..1, |x ^ 3| = ∫ x in (0:ℝ)..1, x ^ 3 := by
    refine integral_congr (fun x hx => ?_)
    rw [Set.uIcc_of_le (by norm_num)] at hx
    rw [abs_of_nonneg (by have := hx.1; positivity)]
  have h3 : ∫ x in (0:ℝ)..1, x ^ 3 = 1 / 4 := by rw [integral_pow]; norm_num
  refine ⟨?_, by rw [h3]; norm_num⟩
  rw [← hsplit, h1, h2, integral_neg, integral_pow, h3]; norm_num

/-- Razlaga, blok 6: enaki meji, ∫ₐᵃ f dx = 0.
trditev: MAT-SS-4/doloceni-integral#enaki-meji
besedilo: »$\int_a^a f(x)\,dx = F(a) - F(a) = 0$: lik brez širine nima ploščine.« -/
theorem enaki_meji (f : ℝ → ℝ) (a : ℝ) : ∫ x in a..a, f x = 0 := integral_same

/-- Razlaga, blok 6: zamenjava mej, ∫_b^a f dx = −∫ₐᵇ f dx.
trditev: MAT-SS-4/doloceni-integral#zamenjava-mej
besedilo: »$\int_b^a f(x)\,dx = F(a) - F(b) = -\int_a^b f(x)\,dx$: ko meji zamenjaš, integral spremeni predznak.« -/
theorem zamenjava_mej (f : ℝ → ℝ) (a b : ℝ) : ∫ x in b..a, f x = -∫ x in a..b, f x := integral_symm a b

/-- Razlaga, blok 6: aditivnost, ∫ₐᵇ f + ∫_b^c f = ∫ₐᶜ f (za zvezno f, tudi če b ni med a in c).
trditev: MAT-SS-4/doloceni-integral#aditivnost
besedilo: »$\int_a^b f(x)\,dx + \int_b^c f(x)\,dx = \int_a^c f(x)\,dx$« -/
theorem aditivnost (f : ℝ → ℝ) (hf : Continuous f) (a b c : ℝ) :
    (∫ x in a..b, f x) + ∫ x in b..c, f x = ∫ x in a..c, f x :=
  integral_add_adjacent_intervals (hf.intervalIntegrable a b) (hf.intervalIntegrable b c)

/-- Predpostavka trditve `aditivnost` se da izpolniti (f = x²). -/
example : Continuous (fun x : ℝ => x ^ 2) := by fun_prop

/-- Predpostavke trditve `aditivnost` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Continuous (fun x : ℝ => x ^ 2) := by fun_prop
  aditivnost (hf := w)

/-- Razlaga, blok 6: (F(b) − F(a)) + (F(c) − F(b)) = F(c) − F(a).
trditev: MAT-SS-4/doloceni-integral#aditivnost-f
besedilo: »$\bigl(F(b) - F(a)\bigr) + \bigl(F(c) - F(b)\bigr) = F(c) - F(a)$« -/
theorem aditivnost_F (F : ℝ → ℝ) (a b c : ℝ) : (F b - F a) + (F c - F b) = F c - F a := by ring

/-- Povzetek: integral z enakima mejama je 0 (tudi po formuli F(a) − F(a)).
trditev: MAT-SS-4/doloceni-integral#enaki-meji-povzetek
besedilo: »$$\int_a^a f\,dx = 0$$« -/
theorem enaki_meji_povzetek (f F : ℝ → ℝ) (a : ℝ) : ∫ x in a..a, f x = 0 ∧ F a - F a = 0 := ⟨integral_same, sub_self _⟩

/-- Povzetek in ponovitev: zamenjava mej spremeni predznak integrala, enako kot F(a) − F(b) = −(F(b) − F(a)).
trditev: MAT-SS-4/doloceni-integral#zamenjava-mej-povzetek
besedilo: »$\int_b^a f\,dx = -\int_a^b f\,dx$« -/
theorem zamenjava_mej_povzetek (f F : ℝ → ℝ) (a b : ℝ) :
    ∫ x in b..a, f x = -∫ x in a..b, f x ∧ F a - F b = -(F b - F a) := ⟨integral_symm a b, by ring⟩

/-- Povzetek, ponovitev in formula v primeru 3: aditivnost za vsako f, integrabilno med a, b in med b, c.
trditev: MAT-SS-4/doloceni-integral#aditivnost-povzetek
besedilo: »$\int_a^b f\,dx + \int_b^c f\,dx = \int_a^c f\,dx$« -/
theorem aditivnost_povzetek (f : ℝ → ℝ) (a b c : ℝ) (h1 : IntervalIntegrable f MeasureTheory.volume a b)
    (h2 : IntervalIntegrable f MeasureTheory.volume b c) :
    (∫ x in a..b, f x) + ∫ x in b..c, f x = ∫ x in a..c, f x := integral_add_adjacent_intervals h1 h2
example := aditivnost_povzetek (fun x => x) 0 1 2 (continuous_id.intervalIntegrable _ _) (continuous_id.intervalIntegrable _ _)

/-- Razlaga, blok 6: linearnost, ∫ (f + g) = ∫ f + ∫ g in ∫ k f = k ∫ f (za zvezni f, g).
trditev: MAT-SS-4/doloceni-integral#linearnost
besedilo: »Integral vsote je vsota integralov, $\int_a^b \bigl(f(x) + g(x)\bigr)\,dx = \int_a^b f(x)\,dx + \int_a^b g(x)\,dx$, konstantni faktor pa izpostavimo: $\int_a^b k\,f(x)\,dx = k\int_a^b f(x)\,dx$.« -/
theorem linearnost (f g : ℝ → ℝ) (hf : Continuous f) (hg : Continuous g) (a b k : ℝ) :
    ∫ x in a..b, (f x + g x) = (∫ x in a..b, f x) + ∫ x in a..b, g x ∧
      ∫ x in a..b, k * f x = k * ∫ x in a..b, f x :=
  ⟨integral_add (hf.intervalIntegrable a b) (hg.intervalIntegrable a b), integral_const_mul k _⟩

/-- Predpostavke trditve `linearnost` se dajo izpolniti (f = x, g = x²). -/
example : Continuous (fun x : ℝ => x) ∧ Continuous (fun x : ℝ => x ^ 2) := ⟨by fun_prop, by fun_prop⟩

/-- Predpostavke trditve `linearnost` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : Continuous (fun x : ℝ => x) ∧ Continuous (fun x : ℝ => x ^ 2) := ⟨by fun_prop, by fun_prop⟩
  linearnost (hf := w.1) (hg := w.2)

/-- Pomožna trditev za primere k predpostavkam: ∫ₐᵇ (px + q) dx = p(b² − a²)/2 + q(b − a).
pomozno -/
theorem linearna (p q a b : ℝ) : ∫ x in a..b, (p * x + q) = p * (b ^ 2 - a ^ 2) / 2 + q * (b - a) := by
  rw [nl _ (fun x => p * x ^ 2 / 2 + q * x) a b
    (fun x => (((hasDerivAt_pow 2 x).const_mul p).div_const 2 |>.add ((hasDerivAt_id' x).const_mul q)).congr_deriv
      (by odv)) (by fun_prop)]
  ring

/-- Razlaga, blok 6, številski zgled: iz ∫₀² f = 3 in ∫₀⁵ f = 7 sledi ∫₂⁵ f = 7 − 3 = 4 in ∫₅² f = −4.
trditev: MAT-SS-4/doloceni-integral#zgled-aditivnost
besedilo: »Številski zgled: če je $\int_0^2 f(x) dx = 3$ in $\int_0^5 f(x) dx = 7$, je $\int_2^5 f(x) dx = 7 - 3 = 4$ in $\int_5^2 f(x) dx = -4$.« -/
theorem zgled_aditivnost (f : ℝ → ℝ) (hf : Continuous f) (h2 : ∫ x in (0:ℝ)..2, f x = 3)
    (h5 : ∫ x in (0:ℝ)..5, f x = 7) : ∫ x in (2:ℝ)..5, f x = 4 ∧ ∫ x in (5:ℝ)..2, f x = -4 := by
  have h := aditivnost f hf 0 2 5
  have h25 : ∫ x in (2:ℝ)..5, f x = 7 - 3 := by linarith
  refine ⟨by rw [h25]; norm_num, ?_⟩
  rw [zamenjava_mej, h25]; norm_num

/-- Predpostavke trditve `zgled_aditivnost` se dajo izpolniti (f(x) = −x/15 + 47/30). -/
example : ∃ f : ℝ → ℝ, Continuous f ∧ ∫ x in (0:ℝ)..2, f x = 3 ∧ ∫ x in (0:ℝ)..5, f x = 7 := by
  -- f(x) = p x + q: ∫₀² = 2p + 2q = 3, ∫₀⁵ = 25p/2 + 5q = 7 ⇒ p = −1/15, q = 47/30
  refine ⟨fun x => -1 / 15 * x + 47 / 30, by fun_prop, ?_, ?_⟩ <;>
  · beta_reduce; rw [linearna]; norm_num

/-- Predpostavke trditve `zgled_aditivnost` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ f : ℝ → ℝ, Continuous f ∧ ∫ x in (0:ℝ)..2, f x = 3 ∧ ∫ x in (0:ℝ)..5, f x = 7 := by
    -- f(x) = p x + q: ∫₀² = 2p + 2q = 3, ∫₀⁵ = 25p/2 + 5q = 7 ⇒ p = −1/15, q = 47/30
    refine ⟨fun x => -1 / 15 * x + 47 / 30, by fun_prop, ?_, ?_⟩ <;>
    · beta_reduce; rw [linearna]; norm_num
  (fun _ => trivial) (zgled_aditivnost (f := w.choose) (hf := w.choose_spec.1) (h2 := w.choose_spec.2.1) (h5 := w.choose_spec.2.2))

/-- Razlaga, blok 7, in »Pogoste napake«: če je g ≥ f na [a, b], je ∫ₐᵇ (g − f) ≥ 0, obratna razlika
(spodnja minus zgornja) pa da ∫ₐᵇ (f − g) = −∫ₐᵇ (g − f) ≤ 0.
trditev: MAT-SS-4/doloceni-integral#med-krivuljama
besedilo: »**Pri ploščini med krivuljama spodnja minus zgornja.** Rezultat je negativen.« -/
theorem med_krivuljama (f g : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (h : ∀ x ∈ Set.Icc a b, f x ≤ g x) :
    0 ≤ ∫ x in a..b, (g x - f x) ∧ ∫ x in a..b, (f x - g x) ≤ 0 := by
  have h1 : 0 ≤ ∫ x in a..b, (g x - f x) := integral_nonneg hab (fun x hx => by linarith [h x hx])
  refine ⟨h1, ?_⟩
  have : ∫ x in a..b, (f x - g x) = -∫ x in a..b, (g x - f x) := by
    rw [← integral_neg]; congr 1; ext x; ring
  linarith

/-- Predpostavke trditve `med_krivuljama` se dajo izpolniti (f = x + 2, g = 4 − x² na [−2, 1]). -/
example : (-2 : ℝ) ≤ 1 ∧ ∀ x ∈ Set.Icc (-2:ℝ) 1, x + 2 ≤ 4 - x ^ 2 :=
  ⟨by norm_num, fun x hx => by nlinarith [hx.1, hx.2]⟩

/-- Predpostavke trditve `med_krivuljama` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (-2 : ℝ) ≤ 1 ∧ ∀ x ∈ Set.Icc (-2:ℝ) 1, x + 2 ≤ 4 - x ^ 2 :=
    ⟨by norm_num, fun x hx => by nlinarith [hx.1, hx.2]⟩
  med_krivuljama (hab := w.1) (h := w.2)

/-- Primer 1, formula: pot je s = ∫₀⁴ v(t) dt = F(4) − F(0) za vsako F z F' = v (v zvezna).
trditev: MAT-SS-4/doloceni-integral#primer1-formula
besedilo: »$s = \int_0^4 v(t)\,dt = F(4) - F(0)$, kjer je $F' = v$« -/
theorem primer1_formula (v F : ℝ → ℝ) (hF : ∀ t, HasDerivAt F (v t) t) (hv : Continuous v) :
    ∫ t in (0:ℝ)..4, v t = F 4 - F 0 := nl v F 0 4 hF hv
example := primer1_formula (fun t => 2 * t) (fun t => t ^ 2) (fun x => by simpa using hasDerivAt_pow 2 x) (by fun_prop)

/-- Primer 1, korak 1: F(t) = 2t² − t³/6 ima odvod 4t − 0,5t².
trditev: MAT-SS-4/doloceni-integral#primer1-f
besedilo: »Primitivna funkcija po členih: $F(t) = 2t^2 - \frac{t^3}{6}$. Preizkus z odvajanjem: $F'(t) = 4t - 0{,}5t^2$.« -/
theorem primer1_F (t : ℝ) : HasDerivAt (fun t : ℝ => 2 * t ^ 2 - t ^ 3 / 6) (4 * t - 0.5 * t ^ 2) t := by
  have := ((hasDerivAt_pow 2 t).const_mul (2:ℝ)).sub ((hasDerivAt_pow 3 t).div_const 6)
  exact this.congr_deriv (by odv)

/-- Primer 1: primitivna funkcija F(t) = 2t² − t³/6. -/
noncomputable def F1 (t : ℝ) : ℝ := 2 * t ^ 2 - t ^ 3 / 6

/-- Primer 1, korak 2: F(4) = 32 − 64/6 = 64/3 ≈ 21,33.
trditev: MAT-SS-4/doloceni-integral#primer1-zgornja
besedilo: »Zgornja meja: $F(4) = 32 - \frac{64}{6} = \frac{64}{3} \approx 21{,}33$.« -/
theorem primer1_zgornja : F1 4 = 32 - 64 / 6 ∧ (32:ℝ) - 64 / 6 = 64 / 3 ∧ |(64 / 3 : ℝ) - 21.33| < 0.005 := by
  rw [abs_lt]; norm_num [F1]

/-- Primer 1, korak 3: F(0) = 0.
trditev: MAT-SS-4/doloceni-integral#primer1-spodnja
besedilo: »Spodnja meja: $F(0) = 0$.« -/
theorem primer1_spodnja : F1 0 = 0 := by norm_num [F1]

/-- Primer 1, korak 4: s = ∫₀⁴ v(t) dt = F(4) − F(0) ≈ 21,3 (m).
trditev: MAT-SS-4/doloceni-integral#primer1-pot
besedilo: »$s = F(4) - F(0) \approx 21{,}3\,\mathrm{m}$.« -/
theorem primer1_pot : ∫ t in (0:ℝ)..4, (4 * t - 0.5 * t ^ 2) = F1 4 - F1 0 ∧ |F1 4 - F1 0 - 21.3| < 0.05 := by
  refine ⟨nl _ F1 0 4 primer1_F (by fun_prop), ?_⟩
  rw [abs_lt]; norm_num [F1]

/-- Primer 1, koraki 2–4: s = ∫₀⁴ (4t − 0,5t²) dt = F(4) − F(0) = (32 − 64/6) − 0 = 64/3.
trditev: MAT-SS-4/doloceni-integral#primer1
besedilo: »Zgornja meja: $F(4) = 32 - \frac{64}{6} = \frac{64}{3} \approx 21{,}33$. 3. Spodnja meja: $F(0) = 0$. 4. $s = F(4) - F(0) \approx 21{,}3\,\mathrm{m}$.« -/
theorem primer1 : ∫ t in (0:ℝ)..4, (4 * t - 0.5 * t ^ 2) = 64 / 3 := by
  calc ∫ t in (0:ℝ)..4, (4 * t - 0.5 * t ^ 2)
      = (2 * 4 ^ 2 - 4 ^ 3 / 6) - (2 * 0 ^ 2 - 0 ^ 3 / 6) :=
        nl (fun t => 4 * t - 0.5 * t ^ 2) (fun t => 2 * t ^ 2 - t ^ 3 / 6) 0 4 primer1_F (by fun_prop)
    _ = (32 - 64 / 6) - 0 := by norm_num
    _ = 64 / 3 := by norm_num

/-- Primer 1, koraka 2 in 4: 64/3 ≈ 21,33 ≈ 21,3 (zaokroženo na stotinko oziroma desetinko).
trditev: MAT-SS-4/doloceni-integral#primer1-priblizek
besedilo: »Zgornja meja: $F(4) = 32 - \frac{64}{6} = \frac{64}{3} \approx 21{,}33$. 3. Spodnja meja: $F(0) = 0$. 4. $s = F(4) - F(0) \approx 21{,}3\,\mathrm{m}$.« -/
theorem primer1_priblizek : |(64 / 3 : ℝ) - 21.33| < 0.005 ∧ |(64 / 3 : ℝ) - 21.3| < 0.05 := by
  constructor <;> rw [abs_lt] <;> constructor <;> norm_num

/-- Primer 1, odgovor: v(4) = 16 − 8 = 8 m/s.
trditev: MAT-SS-4/doloceni-integral#primer1-v4
besedilo: »pri tem doseže hitrost $v(4) = 8\,\mathrm{m/s}$« -/
theorem primer1_v4 : (4 : ℝ) * 4 - 0.5 * 4 ^ 2 = 8 := by norm_num

/-- Primer 2, korak 1: x² − 2x − 3 = (x − 3)(x + 1); ničli sta 3 in −1.
trditev: MAT-SS-4/doloceni-integral#primer2-nicle
besedilo: »Ničle: $x^2 - 2x - 3 = (x - 3)(x + 1)$, na intervalu leži ničla $x = 3$.« -/
theorem primer2_nicle (x : ℝ) : x ^ 2 - 2 * x - 3 = (x - 3) * (x + 1) ∧
    (x ^ 2 - 2 * x - 3 = 0 ↔ x = 3 ∨ x = -1) := by
  have h : x ^ 2 - 2 * x - 3 = (x - 3) * (x + 1) := by ring
  refine ⟨h, ?_⟩
  rw [h, mul_eq_zero]
  constructor
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; linarith
    · right; linarith

/-- Primer 2, korak 1: na [0, 3] je graf pod osjo, na [3, 4] nad njo.
trditev: MAT-SS-4/doloceni-integral#primer2-predznak
besedilo: »Na $[0, 3]$ je graf pod osjo, na $[3, 4]$ nad njo.« -/
theorem primer2_predznak :
    (∀ x ∈ Set.Icc (0:ℝ) 3, x ^ 2 - 2 * x - 3 ≤ 0) ∧ (∀ x ∈ Set.Icc (3:ℝ) 4, 0 ≤ x ^ 2 - 2 * x - 3) :=
  ⟨fun x hx => by nlinarith [hx.1, hx.2], fun x hx => by nlinarith [hx.1, hx.2]⟩

example := primer2_predznak.1 1 ⟨zero_le_one, by norm_num⟩

/-- Primitivna funkcija iz primera 2: F(x) = x³/3 − x² − 3x.
trditev: MAT-SS-4/doloceni-integral#primer2-f
besedilo: »Primitivna funkcija: $F(x) = \frac{x^3}{3} - x^2 - 3x$« -/
theorem primer2_F (x : ℝ) :
    HasDerivAt (fun x : ℝ => x ^ 3 / 3 - x ^ 2 - 3 * x) (x ^ 2 - 2 * x - 3) x := by
  have := (((hasDerivAt_pow 3 x).div_const 3).sub (hasDerivAt_pow 2 x)).sub
    ((hasDerivAt_id' x).const_mul (3:ℝ))
  exact this.congr_deriv (by odv)

/-- Primer 2, korak 2: F(0) = 0, F(3) = −9, F(4) = −20/3.
trditev: MAT-SS-4/doloceni-integral#primer2-vrednosti
besedilo: »zato je $F(0) = 0$, $F(3) = -9$ in $F(4) = -\frac{20}{3}$« -/
theorem primer2_vrednosti : (0:ℝ) ^ 3 / 3 - 0 ^ 2 - 3 * 0 = 0 ∧ (3:ℝ) ^ 3 / 3 - 3 ^ 2 - 3 * 3 = -9 ∧
    (4:ℝ) ^ 3 / 3 - 4 ^ 2 - 3 * 4 = -20 / 3 := by norm_num

/-- Primer 2, korak 3: ∫₀³ f dx = −9 − 0 = −9.
trditev: MAT-SS-4/doloceni-integral#primer2-del1
besedilo: »$\int_0^3 f(x) dx = -9 - 0 = -9$« -/
theorem primer2_del1 : ∫ x in (0:ℝ)..3, (x ^ 2 - 2 * x - 3) = -9 := by
  calc ∫ x in (0:ℝ)..3, (x ^ 2 - 2 * x - 3) = -9 - 0 := by
        rw [nl _ _ 0 3 primer2_F (by fun_prop)]; norm_num
    _ = -9 := by norm_num

/-- Primer 2, korak 4: ∫₃⁴ f dx = −20/3 + 9 = 7/3.
trditev: MAT-SS-4/doloceni-integral#primer2-del2
besedilo: »$\int_3^4 f(x) dx = -\frac{20}{3} + 9 = \frac{7}{3}$« -/
theorem primer2_del2 : ∫ x in (3:ℝ)..4, (x ^ 2 - 2 * x - 3) = 7 / 3 := by
  calc ∫ x in (3:ℝ)..4, (x ^ 2 - 2 * x - 3) = -20 / 3 + 9 := by
        rw [nl _ _ 3 4 primer2_F (by fun_prop)]; norm_num
    _ = 7 / 3 := by norm_num

/-- Primer 2, odgovor in »Pogoste napake«: integral čez cel interval je le −20/3.
trditev: MAT-SS-4/doloceni-integral#primer2-cel
besedilo: »Integral čez cel interval bi dal le $-\frac{20}{3}$, ker se dela odštejeta.« -/
theorem primer2_cel : ∫ x in (0:ℝ)..4, (x ^ 2 - 2 * x - 3) = -20 / 3 := by
  rw [nl _ _ 0 4 primer2_F (by fun_prop)]; norm_num

/-- Primer 2, koraka 5–6: ploščina p = ∫₀⁴ |x² − 2x − 3| dx = 9 + 7/3 = 34/3 ≈ 11,33.
trditev: MAT-SS-4/doloceni-integral#primer2-ploscina
besedilo: »$p = 9 + \frac{7}{3} = \frac{34}{3} \approx 11{,}33$« -/
theorem primer2_ploscina : ∫ x in (0:ℝ)..4, |x ^ 2 - 2 * x - 3| = 34 / 3 ∧
    |(34 / 3 : ℝ) - 11.33| < 0.005 := by
  have hc : Continuous (fun x : ℝ => |x ^ 2 - 2 * x - 3|) := by fun_prop
  have hsplit := aditivnost _ hc 0 3 4
  have h1 : ∫ x in (0:ℝ)..3, |x ^ 2 - 2 * x - 3| = -∫ x in (0:ℝ)..3, (x ^ 2 - 2 * x - 3) := by
    rw [← integral_neg]
    refine integral_congr (fun x hx => ?_)
    rw [Set.uIcc_of_le (by norm_num)] at hx
    exact abs_of_nonpos (primer2_predznak.1 x hx)
  have h2 : ∫ x in (3:ℝ)..4, |x ^ 2 - 2 * x - 3| = ∫ x in (3:ℝ)..4, (x ^ 2 - 2 * x - 3) := by
    refine integral_congr (fun x hx => ?_)
    rw [Set.uIcc_of_le (by norm_num)] at hx
    exact abs_of_nonneg (primer2_predznak.2 x hx)
  refine ⟨?_, by rw [abs_lt]; constructor <;> norm_num⟩
  calc ∫ x in (0:ℝ)..4, |x ^ 2 - 2 * x - 3| = 9 + 7 / 3 := by
        rw [← hsplit, h1, h2, primer2_del1, primer2_del2]; norm_num
    _ = 34 / 3 := by norm_num

/-- Primer 2, formula: ničla na [0, 4] je le x = 3; ploščina lika je p = |∫₀³ f| + |∫₃⁴ f|.
trditev: MAT-SS-4/doloceni-integral#primer2-formula
besedilo: »Interval razdeli v ničli, nato $p = \left|\int_0^3 f(x)\,dx\right| + \left|\int_3^4 f(x)\,dx\right|$« -/
theorem primer2_formula : (∀ x ∈ Set.Icc (0:ℝ) 4, x ^ 2 - 2 * x - 3 = 0 ↔ x = 3) ∧
    ploscina (lik (fun x => x ^ 2 - 2 * x - 3) 0 4) =
      |∫ x in (0:ℝ)..3, (x ^ 2 - 2 * x - 3)| + |∫ x in (3:ℝ)..4, (x ^ 2 - 2 * x - 3)| := by
  refine ⟨fun x hx => ?_, ?_⟩
  · rw [(primer2_nicle x).2]
    exact ⟨fun h => h.resolve_right fun h => by linarith [hx.1], Or.inl⟩
  · rw [ploscina_lik _ 0 4 (by norm_num) (by fun_prop), primer2_ploscina.1, primer2_del1, primer2_del2,
      abs_of_neg (by norm_num), abs_of_pos (by norm_num)]
    norm_num
example := primer2_formula.1 3 (by norm_num)

/-- Primer 3, formula: aditivnost, zamenjava mej in integral konstante k (f zvezna).
trditev: MAT-SS-4/doloceni-integral#primer3-formula
besedilo: »$\int_a^b f\,dx + \int_b^c f\,dx = \int_a^c f\,dx$, $\quad \int_b^a f\,dx = -\int_a^b f\,dx$, $\quad \int_a^b k\,dx = k\,(b - a)$« -/
theorem primer3_formula (f : ℝ → ℝ) (hf : Continuous f) (a b c k : ℝ) :
    (∫ x in a..b, f x) + ∫ x in b..c, f x = ∫ x in a..c, f x ∧ ∫ x in b..a, f x = -∫ x in a..b, f x ∧
      ∫ _x in a..b, k = k * (b - a) :=
  ⟨aditivnost f hf a b c, integral_symm a b, by rw [integral_const, smul_eq_mul, mul_comm]⟩
example := primer3_formula (fun x => x) continuous_id

/-- Primer 3 a): iz ∫₀⁶ f = 10 in ∫₂⁶ f = 4 (f zvezna na [0, 6]) sledi ∫₀² f = 10 − 4 = 6.
Primer 3 b): ∫₀⁶ (3f − 2) = 3 · 10 − ∫₀⁶ 2 = 30 − 12 = 18 in ∫₆⁰ (3f − 2) = −18.
trditev: MAT-SS-4/doloceni-integral#primer3ab
besedilo: »a) Aditivnost: $\int_0^2 f\,dx + \int_2^6 f\,dx = \int_0^6 f\,dx$, zato je $\int_0^2 f(x)\,dx = 10 - 4 = 6$. 2. b) Najprej računamo z mejama v običajnem vrstnem redu. Linearnost: $\int_0^6 \bigl(3f(x) - 2\bigr)\,dx = 3 \cdot 10 - \int_0^6 2\,dx$. 3. b) $\int_0^6 2\,dx$ je ploščina pravokotnika s stranicama $6$ in $2$, torej $12$. Zato je $\int_0^6 \bigl(3f(x) - 2\bigr)\,dx = 30 - 12 = 18$. 4. b) Zamenjava mej spremeni predznak: $\int_6^0 \bigl(3f(x) - 2\bigr)\,dx = -18$.« -/
theorem primer3ab (f : ℝ → ℝ) (hf : ContinuousOn f (Set.Icc 0 6))
    (h06 : ∫ x in (0:ℝ)..6, f x = 10) (h26 : ∫ x in (2:ℝ)..6, f x = 4) :
    ∫ x in (0:ℝ)..2, f x = 6 ∧ ∫ x in (0:ℝ)..6, (3 * f x - 2) = 18 ∧
      ∫ x in (6:ℝ)..0, (3 * f x - 2) = -18 := by
  have hi : IntervalIntegrable f MeasureTheory.volume 0 6 := hf.intervalIntegrable_of_Icc (by norm_num)
  have hi02 : IntervalIntegrable f MeasureTheory.volume 0 2 :=
    hi.mono_set (by rw [Set.uIcc_of_le (by norm_num), Set.uIcc_of_le (by norm_num)];
                    exact Set.Icc_subset_Icc le_rfl (by norm_num))
  have hi26 : IntervalIntegrable f MeasureTheory.volume 2 6 :=
    hi.mono_set (by rw [Set.uIcc_of_le (by norm_num), Set.uIcc_of_le (by norm_num)];
                    exact Set.Icc_subset_Icc (by norm_num) le_rfl)
  have ha := integral_add_adjacent_intervals hi02 hi26
  have h18 : ∫ x in (0:ℝ)..6, (3 * f x - 2) = 18 := by
    calc ∫ x in (0:ℝ)..6, (3 * f x - 2) = 3 * 10 - ∫ _x in (0:ℝ)..6, (2:ℝ) := by
          rw [integral_sub (hi.const_mul 3) intervalIntegrable_const, integral_const_mul, h06]
      _ = 30 - 12 := by rw [integral_const]; norm_num
      _ = 18 := by norm_num
  refine ⟨?_, h18, ?_⟩
  · calc ∫ x in (0:ℝ)..2, f x = 10 - 4 := by linarith
      _ = 6 := by norm_num
  · rw [integral_symm, h18]

/-- Predpostavke trditve `primer3ab` se dajo izpolniti (f(x) = −2x/3 + 11/3). -/
example : ∃ f : ℝ → ℝ, ContinuousOn f (Set.Icc 0 6) ∧ ∫ x in (0:ℝ)..6, f x = 10 ∧
    ∫ x in (2:ℝ)..6, f x = 4 := by
  -- ∫₀⁶ = 18p + 6q = 10, ∫₂⁶ = 16p + 4q = 4 ⇒ p = −2/3, q = 11/3
  refine ⟨fun x => -2 / 3 * x + 11 / 3, by fun_prop, ?_, ?_⟩ <;>
  · beta_reduce; rw [linearna]; norm_num

/-- Predpostavke trditve `primer3ab` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ f : ℝ → ℝ, ContinuousOn f (Set.Icc 0 6) ∧ ∫ x in (0:ℝ)..6, f x = 10 ∧ ∫ x in (2:ℝ)..6, f x = 4 := by
    -- ∫₀⁶ = 18p + 6q = 10, ∫₂⁶ = 16p + 4q = 4 ⇒ p = −2/3, q = 11/3
    refine ⟨fun x => -2 / 3 * x + 11 / 3, by fun_prop, ?_, ?_⟩ <;>
    · beta_reduce; rw [linearna]; norm_num
  (fun _ => trivial) (primer3ab (f := w.choose) (hf := w.choose_spec.1) (h06 := w.choose_spec.2.1) (h26 := w.choose_spec.2.2))

/-- Pomožno: f(x) = −2x/3 + 11/3 je zvezna in ima ∫₀⁶ f = 10 in ∫₂⁶ f = 4 (vzorčna funkcija za predpostavke).
pomozno -/
theorem vzorec3 : ContinuousOn (fun x : ℝ => -2 / 3 * x + 11 / 3) (Set.Icc 0 6) ∧
    ∫ x in (0:ℝ)..6, (-2 / 3 * x + 11 / 3) = 10 ∧ ∫ x in (2:ℝ)..6, (-2 / 3 * x + 11 / 3) = 4 := by
  refine ⟨by fun_prop, ?_, ?_⟩ <;> rw [linearna] <;> norm_num

/-- Primer 3 a), korak 1: ∫₀² f + ∫₂⁶ f = ∫₀⁶ f, zato je ∫₀² f = 10 − 4 = 6.
trditev: MAT-SS-4/doloceni-integral#primer3-korak1
besedilo: »a) Aditivnost: $\int_0^2 f\,dx + \int_2^6 f\,dx = \int_0^6 f\,dx$, zato je $\int_0^2 f(x)\,dx = 10 - 4 = 6$.« -/
theorem primer3_korak1 (f : ℝ → ℝ) (hf : ContinuousOn f (Set.Icc 0 6)) (h06 : ∫ x in (0:ℝ)..6, f x = 10)
    (h26 : ∫ x in (2:ℝ)..6, f x = 4) : (∫ x in (0:ℝ)..2, f x) + ∫ x in (2:ℝ)..6, f x = ∫ x in (0:ℝ)..6, f x ∧
      ∫ x in (0:ℝ)..2, f x = 10 - 4 ∧ (10:ℝ) - 4 = 6 := by
  rw [(primer3ab f hf h06 h26).1, h06, h26]; norm_num
example := primer3_korak1 _ vzorec3.1 vzorec3.2.1 vzorec3.2.2

/-- Primer 3 b), korak 2: po linearnosti je ∫₀⁶ (3f − 2) = 3 · 10 − ∫₀⁶ 2.
trditev: MAT-SS-4/doloceni-integral#primer3-korak2
besedilo: »Linearnost: $\int_0^6 \bigl(3f(x) - 2\bigr)\,dx = 3 \cdot 10 - \int_0^6 2\,dx$.« -/
theorem primer3_korak2 (f : ℝ → ℝ) (hf : ContinuousOn f (Set.Icc 0 6)) (h06 : ∫ x in (0:ℝ)..6, f x = 10) :
    ∫ x in (0:ℝ)..6, (3 * f x - 2) = 3 * 10 - ∫ _x in (0:ℝ)..6, (2:ℝ) := by
  have hi : IntervalIntegrable f MeasureTheory.volume 0 6 := hf.intervalIntegrable_of_Icc (by norm_num)
  rw [integral_sub (hi.const_mul 3) intervalIntegrable_const, integral_const_mul, h06]
example := primer3_korak2 _ vzorec3.1 vzorec3.2.1

/-- Primer 3 b), korak 3: ∫₀⁶ 2 dx je ploščina pravokotnika 6 × 2, torej 12; ∫₀⁶ (3f − 2) = 30 − 12 = 18.
trditev: MAT-SS-4/doloceni-integral#primer3-korak3
besedilo: »b) $\int_0^6 2\,dx$ je ploščina pravokotnika s stranicama $6$ in $2$, torej $12$. Zato je $\int_0^6 \bigl(3f(x) - 2\bigr)\,dx = 30 - 12 = 18$.« -/
theorem primer3_korak3 (f : ℝ → ℝ) (hf : ContinuousOn f (Set.Icc 0 6)) (h06 : ∫ x in (0:ℝ)..6, f x = 10) :
    (∫ _x in (0:ℝ)..6, (2:ℝ) = ploscina (Set.Ioo 0 6 ×ˢ Set.Ioo 0 2) ∧ ∫ _x in (0:ℝ)..6, (2:ℝ) = 6 * 2 ∧ (6:ℝ) * 2 = 12) ∧
      ∫ x in (0:ℝ)..6, (3 * f x - 2) = 30 - 12 ∧ (30:ℝ) - 12 = 18 := by
  have h2 : ∫ _x in (0:ℝ)..6, (2:ℝ) = 6 * 2 := by rw [integral_const, smul_eq_mul]; norm_num
  have hp : ploscina (Set.Ioo 0 6 ×ˢ Set.Ioo 0 2) = 6 * 2 := by
    rw [ploscina, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, volume_Ioo, volume_Ioo,
      ENNReal.toReal_mul, ENNReal.toReal_ofReal (by norm_num), ENNReal.toReal_ofReal (by norm_num)]
    norm_num
  rw [primer3_korak2 f hf h06, h2, hp]; norm_num
example := primer3_korak3 _ vzorec3.1 vzorec3.2.1

/-- Primer 3 b), korak 4: zamenjava mej, ∫₆⁰ (3f − 2) = −∫₀⁶ (3f − 2) = −18.
trditev: MAT-SS-4/doloceni-integral#primer3-korak4
besedilo: »b) Zamenjava mej spremeni predznak: $\int_6^0 \bigl(3f(x) - 2\bigr)\,dx = -18$.« -/
theorem primer3_korak4 (f : ℝ → ℝ) (hf : ContinuousOn f (Set.Icc 0 6)) (h06 : ∫ x in (0:ℝ)..6, f x = 10) :
    ∫ x in (6:ℝ)..0, (3 * f x - 2) = -∫ x in (0:ℝ)..6, (3 * f x - 2) ∧ ∫ x in (6:ℝ)..0, (3 * f x - 2) = -18 := by
  have h := (primer3_korak3 f hf h06).2
  exact ⟨integral_symm _ _, by rw [integral_symm, h.1, h.2]⟩
example := primer3_korak4 _ vzorec3.1 vzorec3.2.1

/-- Primer 3 c): ∫₋₁² |x| dx = ∫₋₁⁰ (−x) dx + ∫₀² x dx = 1/2 + 2 = 5/2.
trditev: MAT-SS-4/doloceni-integral#primer3c
besedilo: »Interval razdelimo pri $0$: $\int_{-1}^{2} |x|\,dx = \int_{-1}^{0} (-x)\,dx + \int_0^2 x\,dx$. 6. c) $\int_{-1}^{0} (-x)\,dx = -\frac{x^2}{2}\Big|_{-1}^{0} = 0 + \frac{1}{2} = \frac{1}{2}$ in $\int_0^2 x\,dx = \frac{x^2}{2}\Big|_0^2 = 2$. 7. c) Seštejemo: $\frac{1}{2} + 2 = \frac{5}{2}$.« -/
theorem primer3c : ∫ x in (-1:ℝ)..2, |x| = (∫ x in (-1:ℝ)..0, -x) + ∫ x in (0:ℝ)..2, x ∧
    ∫ x in (-1:ℝ)..0, -x = 1 / 2 ∧ ∫ x in (0:ℝ)..2, x = 2 ∧ (1 / 2 : ℝ) + 2 = 5 / 2 := by
  have hc : Continuous (fun x : ℝ => |x|) := by fun_prop
  have hsplit := aditivnost _ hc (-1) 0 2
  have h1 : ∫ x in (-1:ℝ)..0, |x| = ∫ x in (-1:ℝ)..0, -x := by
    refine integral_congr (fun x hx => ?_)
    rw [Set.uIcc_of_le (by norm_num)] at hx
    exact abs_of_nonpos hx.2
  have h2 : ∫ x in (0:ℝ)..2, |x| = ∫ x in (0:ℝ)..2, x := by
    refine integral_congr (fun x hx => ?_)
    rw [Set.uIcc_of_le (by norm_num)] at hx
    exact abs_of_nonneg hx.1
  refine ⟨by rw [← hsplit, h1, h2], ?_, ?_, by norm_num⟩
  · rw [integral_neg, integral_id]; norm_num
  · rw [integral_id]; norm_num

/-- Primer 3 c), korak 5: |x| = −x za x < 0, |x| = x za x ≥ 0; interval razdelimo pri 0.
trditev: MAT-SS-4/doloceni-integral#primer3-korak5
besedilo: »c) Za $x < 0$ je $|x| = -x$, za $x \ge 0$ je $|x| = x$. Interval razdelimo pri $0$: $\int_{-1}^{2} |x|\,dx = \int_{-1}^{0} (-x)\,dx + \int_0^2 x\,dx$.« -/
theorem primer3_korak5 : (∀ x : ℝ, x < 0 → |x| = -x) ∧ (∀ x : ℝ, 0 ≤ x → |x| = x) ∧
    ∫ x in (-1:ℝ)..2, |x| = (∫ x in (-1:ℝ)..0, -x) + ∫ x in (0:ℝ)..2, x :=
  ⟨fun _ h => abs_of_neg h, fun _ h => abs_of_nonneg h, primer3c.1⟩
example := And.intro (primer3_korak5.1 (-1) (by norm_num)) (primer3_korak5.2.1 1 zero_le_one)

/-- Primer 3 c), korak 6: −x²/2 in x²/2 sta primitivni funkciji; integrala sta 0 + 1/2 = 1/2 in 2.
trditev: MAT-SS-4/doloceni-integral#primer3-korak6
besedilo: »c) $\int_{-1}^{0} (-x)\,dx = -\frac{x^2}{2}\Big|_{-1}^{0} = 0 + \frac{1}{2} = \frac{1}{2}$ in $\int_0^2 x\,dx = \frac{x^2}{2}\Big|_0^2 = 2$.« -/
theorem primer3_korak6 : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 / 2) x x) ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => -(x ^ 2 / 2)) (-x) x) ∧
    ∫ x in (-1:ℝ)..0, -x = -(0 ^ 2 / 2) - -((-1) ^ 2 / 2) ∧ -((0:ℝ) ^ 2 / 2) - -((-1) ^ 2 / 2) = 0 + 1 / 2 ∧
    (0:ℝ) + 1 / 2 = 1 / 2 ∧ ∫ x in (0:ℝ)..2, x = 2 ^ 2 / 2 - 0 ^ 2 / 2 ∧ (2:ℝ) ^ 2 / 2 - 0 ^ 2 / 2 = 2 := by
  have h : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 / 2) x x :=
    fun x => ((hasDerivAt_pow 2 x).div_const 2).congr_deriv (by odv)
  refine ⟨h, fun x => (h x).neg, ?_, by norm_num, by norm_num, ?_, by norm_num⟩
  · rw [primer3c.2.1]; norm_num
  · rw [primer3c.2.2.1]; norm_num

/-- Primer 3 c), preizkus z liki: (1 · 1)/2 + (2 · 2)/2 = 5/2.
trditev: MAT-SS-4/doloceni-integral#primer3c-liki
besedilo: »c) Seštejemo: $\frac{1}{2} + 2 = \frac{5}{2}$. Preizkus z liki: pod grafom sta trikotnika s ploščinama $\frac{1 \cdot 1}{2}$ in $\frac{2 \cdot 2}{2}$.« -/
theorem primer3c_liki : (1 * 1 : ℝ) / 2 + 2 * 2 / 2 = 5 / 2 := by norm_num

/-- Primer 4, formula: žoga je vrtenina grafa f(x) = 9 − x²/25 na [−15, 15], njena prostornina je π ∫ f².
trditev: MAT-SS-4/doloceni-integral#primer4-formula
besedilo: »$V = \pi \int_{-15}^{15} f(x)^2\,dx$« -/
theorem primer4_formula : prostornina (vrtenina (fun x => 9 - x ^ 2 / 25) (-15) 15) =
    π * ∫ x in (-15:ℝ)..15, (9 - x ^ 2 / 25) ^ 2 := (prostornina_vrtenine _ _ _ (by norm_num) (by fun_prop)).2

/-- Primer 4, korak 1: f(0) = 9 in f(15) = 0 za f(x) = 9 − x²/25.
trditev: MAT-SS-4/doloceni-integral#primer4-obris
besedilo: »Preverimo obris: $f(0) = 9$ (polmer na sredini) in $f(15) = 0$ (konica žoge).« -/
theorem primer4_obris : (9 : ℝ) - 0 ^ 2 / 25 = 9 ∧ (9 : ℝ) - 15 ^ 2 / 25 = 0 := by norm_num

/-- Primer 4, korak 2: f(x)² = 81 − 18x²/25 + x⁴/625.
trditev: MAT-SS-4/doloceni-integral#primer4-kvadrat
besedilo: »$f(x)^2 = 81 - \frac{18x^2}{25} + \frac{x^4}{625}$« -/
theorem primer4_kvadrat (x : ℝ) : (9 - x ^ 2 / 25) ^ 2 = 81 - 18 * x ^ 2 / 25 + x ^ 4 / 625 := by ring

/-- Primer 4, korak 4: G(x) = 81x − 6x³/25 + x⁵/3125 je primitivna funkcija za f(x)².
trditev: MAT-SS-4/doloceni-integral#primer4-g
besedilo: »Primitivna funkcija: $G(x) = 81x - \frac{6x^3}{25} + \frac{x^5}{3125}$« -/
theorem primer4_G (x : ℝ) :
    HasDerivAt (fun x : ℝ => 81 * x - 6 * x ^ 3 / 25 + x ^ 5 / 3125) ((9 - x ^ 2 / 25) ^ 2) x := by
  have := (((hasDerivAt_id' x).const_mul (81:ℝ)).sub (((hasDerivAt_pow 3 x).const_mul (6:ℝ)).div_const 25)).add
    ((hasDerivAt_pow 5 x).div_const 3125)
  exact this.congr_deriv (by odv)

/-- Primer 4, koraka 3 in 5: ∫₋₁₅¹⁵ f² = 2 ∫₀¹⁵ f², G(0) = 0 in G(15) = 1215 − 810 + 243 = 648.
trditev: MAT-SS-4/doloceni-integral#primer4-integral
besedilo: »Obris je simetričen, zato $V = 2\pi \int_0^{15} f(x)^2\,dx$: računamo samo polovico. 4. Primitivna funkcija: $G(x) = 81x - \frac{6x^3}{25} + \frac{x^5}{3125}$, $G(0) = 0$. 5. $G(15) = 1215 - 810 + 243 = 648$.« -/
theorem primer4_integral : ∫ x in (-15:ℝ)..15, (9 - x ^ 2 / 25) ^ 2 = 2 * ∫ x in (0:ℝ)..15, (9 - x ^ 2 / 25) ^ 2 ∧
    ∫ x in (0:ℝ)..15, (9 - x ^ 2 / 25) ^ 2 = 648 := by
  have h0 : ∫ x in (0:ℝ)..15, (9 - x ^ 2 / 25) ^ 2 = 648 := by
    calc ∫ x in (0:ℝ)..15, (9 - x ^ 2 / 25) ^ 2 = (1215 - 810 + 243) - 0 := by
          rw [nl _ _ 0 15 primer4_G (by fun_prop)]; norm_num
      _ = 648 := by norm_num
  refine ⟨?_, h0⟩
  rw [h0, nl _ _ (-15) 15 primer4_G (by fun_prop)]; norm_num

/-- Primer 4, korak 3: f(−x) = f(x), zato je V = 2π ∫₀¹⁵ f².
trditev: MAT-SS-4/doloceni-integral#primer4-polovica
besedilo: »Obris je simetričen, zato $V = 2\pi \int_0^{15} f(x)^2\,dx$: računamo samo polovico.« -/
theorem primer4_polovica : (∀ x : ℝ, 9 - (-x) ^ 2 / 25 = 9 - x ^ 2 / 25) ∧
    prostornina (vrtenina (fun x => 9 - x ^ 2 / 25) (-15) 15) = 2 * π * ∫ x in (0:ℝ)..15, (9 - x ^ 2 / 25) ^ 2 :=
  ⟨fun x => by rw [neg_sq], by rw [primer4_formula, primer4_integral.1]; ring⟩

/-- Primer 4, korak 5: G(15) = 1215 − 810 + 243 = 648.
trditev: MAT-SS-4/doloceni-integral#primer4-g15
besedilo: »$G(15) = 1215 - 810 + 243 = 648$.« -/
theorem primer4_G15 : (81:ℝ) * 15 - 6 * 15 ^ 3 / 25 + 15 ^ 5 / 3125 = 1215 - 810 + 243 ∧
    (1215:ℝ) - 810 + 243 = 648 := by norm_num

/-- Primer 4, korak 6: V = 2π · 648 = 1296π ≈ 4071,5 (cm³).
trditev: MAT-SS-4/doloceni-integral#primer4-prostornina
besedilo: »$V = 2\pi \cdot 648 = 1296\pi \approx 4071{,}5\,\mathrm{cm^3}$.« -/
theorem primer4_prostornina : prostornina (vrtenina (fun x => 9 - x ^ 2 / 25) (-15) 15) = 2 * π * 648 ∧
    2 * π * 648 = 1296 * π ∧ |1296 * π - 4071.5| < 0.05 := by
  refine ⟨by rw [primer4_polovica.2, primer4_integral.2], by ring, ?_⟩
  rw [abs_lt]; constructor <;> linarith [pi_gt_d6, pi_lt_d6]

/-- Primer 4, koraki 6–8: V = 2π · 648 = 1296π ≈ 4071,5 cm³ ≈ 4,07 L ≈ 4,1 L.
trditev: MAT-SS-4/doloceni-integral#primer4-v
besedilo: »$V = 2\pi \cdot 648 = 1296\pi \approx 4071{,}5\,\mathrm{cm^3}$. 7. Ker je $1\,\mathrm{L} = 1000\,\mathrm{cm^3}$, je $V \approx 4{,}07\,\mathrm{L}$. 8. Odgovor: v žogi je približno $4{,}1$ litra zraka.« -/
theorem primer4_V : π * ∫ x in (-15:ℝ)..15, (9 - x ^ 2 / 25) ^ 2 = 1296 * π ∧
    |1296 * π - 4071.5| < 0.05 ∧ |1296 * π / 1000 - 4.07| < 0.005 ∧ |1296 * π / 1000 - 4.1| < 0.05 := by
  obtain ⟨h1, h2⟩ := primer4_integral
  have p1 := pi_gt_d6
  have p2 := pi_lt_d6
  refine ⟨by rw [h1, h2]; ring, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 4, korak 7: V v litrih (1 L = 1000 cm³) je V/1000 ≈ 4,07.
trditev: MAT-SS-4/doloceni-integral#primer4-litri
besedilo: »Ker je $1\,\mathrm{L} = 1000\,\mathrm{cm^3}$, je $V \approx 4{,}07\,\mathrm{L}$.« -/
theorem primer4_litri : |prostornina (vrtenina (fun x => 9 - x ^ 2 / 25) (-15) 15) / 1000 - 4.07| < 0.005 := by
  rw [primer4_prostornina.1, abs_lt]; constructor <;> linarith [pi_gt_d6, pi_lt_d6]

/-- Primer 5, formula: stožec je vrtenina grafa f(x) = x/3 na [0, 30], njegova prostornina je π ∫₀³⁰ f².
trditev: MAT-SS-4/doloceni-integral#primer5-formula
besedilo: »$V = \pi \int_0^{30} f(x)^2\,dx$« -/
theorem primer5_formula : prostornina (vrtenina (fun x => x / 3) 0 30) = π * ∫ x in (0:ℝ)..30, (x / 3) ^ 2 :=
  (prostornina_vrtenine _ _ _ (by norm_num) (by fun_prop)).2

/-- Primer 5, korak 1: premica kx + n gre skozi (0, 0) in (30, 10) natanko pri k = 1/3 in n = 0, torej f(x) = x/3.
trditev: MAT-SS-4/doloceni-integral#primer5-premica
besedilo: »Plašč nastane z vrtenjem daljice od $(0, 0)$ do $(30, 10)$, torej $f(x) = \frac{x}{3}$« -/
theorem primer5_premica (k n : ℝ) : (k * 0 + n = 0 ∧ k * 30 + n = 10 ↔ k = 1 / 3 ∧ n = 0) ∧
    ∀ x : ℝ, 1 / 3 * x + 0 = x / 3 :=
  ⟨⟨fun h => ⟨by linarith [h.1, h.2], by linarith [h.1]⟩, fun h => by rw [h.1, h.2]; norm_num⟩, fun x => by ring⟩

/-- Primer 5, korak 2: f(x)² = x²/9, zato je V = π ∫₀³⁰ x²/9 dx.
trditev: MAT-SS-4/doloceni-integral#primer5-kvadrat
besedilo: »Kvadrat integranda: $f(x)^2 = \frac{x^2}{9}$, zato $V = \pi \int_0^{30} \frac{x^2}{9}\,dx$.« -/
theorem primer5_kvadrat : (∀ x : ℝ, (x / 3) ^ 2 = x ^ 2 / 9) ∧
    prostornina (vrtenina (fun x => x / 3) 0 30) = π * ∫ x in (0:ℝ)..30, x ^ 2 / 9 := by
  have h : ∀ x : ℝ, (x / 3) ^ 2 = x ^ 2 / 9 := fun x => by ring
  exact ⟨h, by rw [primer5_formula]; simp only [h]⟩

/-- Primer 5 (premisli): V = π ∫₀³⁰ (x/3)² dx = π · 27000/27 = 1000π ≈ 3142 cm³ ≈ 3,1 L, kar je
enako π r² h/3 pri r = 10, h = 30.
trditev: MAT-SS-4/doloceni-integral#primer5
besedilo: »$\int_0^{30} \frac{x^2}{9} dx = \frac{x^3}{27}\Big|_0^{30} = \frac{27000}{27} = 1000$, torej $V = 1000\pi \approx 3142 \mathrm{cm^3} \approx 3{,}1 \mathrm{L}$. Enako da formula za stožec $\frac{\pi r^2 h}{3}$.« -/
theorem primer5 : π * ∫ x in (0:ℝ)..30, (x / 3) ^ 2 = 1000 * π ∧ |1000 * π - 3142| < 0.5 ∧
    |1000 * π / 1000 - 3.1| < 0.05 ∧ π * 10 ^ 2 * 30 / 3 = 1000 * π := by
  have p1 := pi_gt_d6
  have p2 := pi_lt_d6
  have hF : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 3 / 27) ((x / 3) ^ 2) x := fun x =>
    ((hasDerivAt_pow 3 x).div_const 27).congr_deriv (by odv)
  refine ⟨?_, ?_, ?_, by ring⟩
  · calc π * ∫ x in (0:ℝ)..30, (x / 3) ^ 2 = π * (27000 / 27 - 0) := by
          rw [nl _ _ 0 30 hF (by fun_prop)]; norm_num
      _ = 1000 * π := by ring
  all_goals rw [abs_lt]; constructor <;> linarith

/-- Pogoste napake, »Prostornina brez kvadrata« (preizkus s stožcem): za stožec z višino h > 0 in
polmerom r je π ∫₀ʰ (r x/h)² dx = π r² h/3.
trditev: MAT-SS-4/doloceni-integral#stozec
besedilo: »Pomaga preizkus s stožcem: formula mora dati $\frac{\pi r^2 h}{3}$.« -/
theorem stozec (r h : ℝ) (hh : 0 < h) : π * ∫ x in (0:ℝ)..h, (r * x / h) ^ 2 = π * r ^ 2 * h / 3 := by
  have hF : ∀ x : ℝ, HasDerivAt (fun x : ℝ => r ^ 2 * x ^ 3 / (3 * h ^ 2)) ((r * x / h) ^ 2) x := fun x =>
    (((hasDerivAt_pow 3 x).const_mul (r ^ 2)).div_const (3 * h ^ 2)).congr_deriv
      (by field_simp; ring)
  rw [nl _ _ 0 h hF (by fun_prop)]
  field_simp; ring

/-- Predpostavka trditve `stozec` se da izpolniti (h = 30). -/
example : (0 : ℝ) < 30 := by norm_num

/-- Predpostavke trditve `stozec` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 30 := by norm_num
  stozec (hh := w)

/-- Pogoste napake, »F(0) je vedno 0«: za F(x) = −cos x je F(0) = −1, za F(x) = eˣ je F(0) = 1.
trditev: MAT-SS-4/doloceni-integral#f0-ni-0
besedilo: »za $F(x) = -\cos x$ je $F(0) = -1$, za $F(x) = e^x$ je $F(0) = 1$« -/
theorem F0_ni_0 : -cos (0:ℝ) = -1 ∧ exp (0:ℝ) = 1 := by simp

/-- Pogoste napake, »Meji v napačnem vrstnem redu«: F(a) − F(b) = −(F(b) − F(a)).
trditev: MAT-SS-4/doloceni-integral#napacni-red
besedilo: »$F(a) - F(b)$ da nasprotno predznačen rezultat.« -/
theorem napacni_red (F : ℝ → ℝ) (a b : ℝ) : F a - F b = -(F b - F a) := by ring

/-- Matura, naloga 1: primitivna funkcija F(x) = −3 cos x + 2 sin x. -/
noncomputable def F2 (x : ℝ) : ℝ := -3 * cos x + 2 * sin x

/-- Matura, naloga 1, korak 1: (−3 cos x + 2 sin x)' = 3 sin x + 2 cos x.
trditev: MAT-SS-4/doloceni-integral#matura1-primitivna
besedilo: »Primitivna funkcija: $F(x) = -3\cos x + 2\sin x$, ker je $(-3\cos x + 2\sin x)' = 3\sin x + 2\cos x$.« -/
theorem matura1_primitivna (x : ℝ) : HasDerivAt F2 (3 * sin x + 2 * cos x) x :=
  (((hasDerivAt_cos x).const_mul (-3:ℝ)).add ((hasDerivAt_sin x).const_mul (2:ℝ))).congr_deriv (by ring)

/-- Matura, naloga 1, korak 2: F(π/2) = −3 · 0 + 2 · 1 = 2 in F(0) = −3 · 1 + 2 · 0 = −3.
trditev: MAT-SS-4/doloceni-integral#matura1-meji
besedilo: »Zgornja meja: $F\!\left(\frac{\pi}{2}\right) = -3 \cdot 0 + 2 \cdot 1 = 2$. Spodnja meja: $F(0) = -3 \cdot 1 + 2 \cdot 0 = -3$.« -/
theorem matura1_meji : (F2 (π / 2) = -3 * 0 + 2 * 1 ∧ (-3:ℝ) * 0 + 2 * 1 = 2) ∧
    F2 0 = -3 * 1 + 2 * 0 ∧ (-3:ℝ) * 1 + 2 * 0 = -3 := by
  simp only [F2, cos_pi_div_two, sin_pi_div_two, cos_zero, sin_zero]; norm_num

/-- Matura, naloga 1 (in vrstica `integral` bloka RACUN): ∫₀^{π/2} (3 sin x + 2 cos x) dx =
F(π/2) − F(0) = (−3 · 0 + 2 · 1) − (−3 · 1 + 2 · 0) = 2 − (−3) = 5.
trditev: MAT-SS-4/doloceni-integral#matura1
besedilo: »$\int_0^{\pi/2} (3\sin x + 2\cos x) dx = F \left(\frac{\pi}{2}\right) - F(0) = 2 - (-3) = 5$« -/
theorem matura1 : ∫ x in (0:ℝ)..(π / 2), (3 * sin x + 2 * cos x) = 5 := by
  have hF : ∀ x : ℝ, HasDerivAt (fun x : ℝ => -3 * cos x + 2 * sin x) (3 * sin x + 2 * cos x) x :=
    fun x => (((hasDerivAt_cos x).const_mul (-3:ℝ)).add ((hasDerivAt_sin x).const_mul (2:ℝ))).congr_deriv
      (by ring)
  calc ∫ x in (0:ℝ)..(π / 2), (3 * sin x + 2 * cos x)
      = (-3 * cos (π / 2) + 2 * sin (π / 2)) - (-3 * cos 0 + 2 * sin 0) := nl _ _ 0 (π / 2) hF (by fun_prop)
    _ = (-3 * 0 + 2 * 1) - (-3 * 1 + 2 * 0) := by simp
    _ = 2 - (-3) := by norm_num
    _ = 5 := by norm_num

/-- Matura, naloga 2 a) (in vrstica `resi: 4-x^2=x+2`): 4 − x² = x + 2 ⇔ x² + x − 2 = 0 ⇔
(x + 2)(x − 1) = 0 ⇔ x = −2 ali x = 1.
trditev: MAT-SS-4/doloceni-integral#matura2a
besedilo: »a) Enačbo $4 - x^2 = x + 2$ preuredimo v $x^2 + x - 2 = 0$, torej $(x + 2)(x - 1) = 0$ in $x_1 = -2$, $x_2 = 1$.« -/
theorem matura2a (x : ℝ) : 4 - x ^ 2 = x + 2 ↔ x = -2 ∨ x = 1 := by
  calc 4 - x ^ 2 = x + 2 ↔ x ^ 2 + x - 2 = 0 := by constructor <;> intro h <;> linarith
    _ ↔ (x + 2) * (x - 1) = 0 := by rw [show x ^ 2 + x - 2 = (x + 2) * (x - 1) by ring]
    _ ↔ x = -2 ∨ x = 1 := by
        rw [mul_eq_zero]
        constructor
        · rintro (h | h)
          · left; linarith
          · right; linarith
        · rintro (h | h)
          · left; linarith
          · right; linarith

/-- Matura, naloga 2 a): f(−2) = 0 in f(1) = 3, presečišči sta P₁(−2, 0) in P₂(1, 3).
trditev: MAT-SS-4/doloceni-integral#matura2a-tocki
besedilo: »a) $f(-2) = 0$ in $f(1) = 3$, zato sta presečišči $P_1(-2, 0)$ in $P_2(1, 3)$.« -/
theorem matura2a_tocki : (-2 : ℝ) + 2 = 0 ∧ (1 : ℝ) + 2 = 3 ∧ (4 : ℝ) - (-2) ^ 2 = 0 ∧ (4 : ℝ) - 1 ^ 2 = 3 := by
  norm_num

/-- Matura, naloga 2 b) in c), korak 7: na [−2, 1] je 0 ≤ f(x) ≤ g(x) (parabola nad premico, premica
nad osjo x); npr. g(0) = 4 > f(0) = 2.
trditev: MAT-SS-4/doloceni-integral#matura2-lega
besedilo: »Na $[-2, 1]$ je parabola nad premico (na primer $g(0) = 4 > f(0) = 2$)« -/
theorem matura2_lega : ∀ x ∈ Set.Icc (-2:ℝ) 1, 0 ≤ x + 2 ∧ x + 2 ≤ 4 - x ^ 2 :=
  fun x hx => ⟨by linarith [hx.1], by nlinarith [hx.1, hx.2]⟩

example := matura2_lega 0 (by norm_num)

/-- Matura, naloga 2 b): primitivna funkcija H(x) = 2x − x²/2 − x³/3. -/
noncomputable def H (x : ℝ) : ℝ := 2 * x - x ^ 2 / 2 - x ^ 3 / 3

/-- Matura, naloga 2 b), korak 4: H' = 2 − x − x², H(1) = 2 − 1/2 − 1/3 = 7/6 in H(−2) = −4 − 2 + 8/3 = −10/3.
trditev: MAT-SS-4/doloceni-integral#matura2b-primitivna
besedilo: »b) Primitivna funkcija je $H(x) = 2x - \frac{x^2}{2} - \frac{x^3}{3}$, zato je $H(1) = 2 - \frac{1}{2} - \frac{1}{3} = \frac{7}{6}$ in $H(-2) = -4 - 2 + \frac{8}{3} = -\frac{10}{3}$.« -/
theorem matura2b_primitivna : (∀ x, HasDerivAt H (2 - x - x ^ 2) x) ∧
    (H 1 = 2 - 1 / 2 - 1 / 3 ∧ (2:ℝ) - 1 / 2 - 1 / 3 = 7 / 6) ∧
    H (-2) = -4 - 2 + 8 / 3 ∧ (-4:ℝ) - 2 + 8 / 3 = -10 / 3 := by
  refine ⟨fun x => ?_, by norm_num [H], by norm_num [H]⟩
  exact ((((hasDerivAt_id' x).const_mul (2:ℝ)).sub ((hasDerivAt_pow 2 x).div_const 2)).sub
    ((hasDerivAt_pow 3 x).div_const 3)).congr_deriv (by odv)

/-- Matura, naloga 2 b) (in vrstici `integral`, `vrednost`): p = ∫₋₂¹ (g − f) dx = ∫₋₂¹ (2 − x − x²) dx
= H(1) − H(−2) = 7/6 − (−10/3) = 7/6 + 20/6 = 27/6 = 9/2, kjer je H(1) = 2 − 1/2 − 1/3 = 7/6 in
H(−2) = −4 − 2 + 8/3 = −10/3.
trditev: MAT-SS-4/doloceni-integral#matura2b
besedilo: »b) $p = H(1) - H(-2) = \frac{7}{6} + \frac{20}{6} = \frac{27}{6} = \frac{9}{2}$.« -/
theorem matura2b : ∫ x in (-2:ℝ)..1, ((4 - x ^ 2) - (x + 2)) = 9 / 2 := by
  have hH : ∀ x : ℝ, HasDerivAt (fun x : ℝ => 2 * x - x ^ 2 / 2 - x ^ 3 / 3) ((4 - x ^ 2) - (x + 2)) x :=
    fun x => ((((hasDerivAt_id' x).const_mul (2:ℝ)).sub ((hasDerivAt_pow 2 x).div_const 2)).sub
      ((hasDerivAt_pow 3 x).div_const 3)).congr_deriv (by odv)
  calc ∫ x in (-2:ℝ)..1, ((4 - x ^ 2) - (x + 2))
      = (2 * 1 - 1 ^ 2 / 2 - 1 ^ 3 / 3) - (2 * (-2) - (-2) ^ 2 / 2 - (-2) ^ 3 / 3) :=
        nl _ _ (-2) 1 hH (by fun_prop)
    _ = (2 - 1 / 2 - 1 / 3) - (-4 - 2 + 8 / 3) := by norm_num
    _ = 7 / 6 - (-10 / 3) := by norm_num
    _ = 7 / 6 + 20 / 6 := by norm_num
    _ = 27 / 6 := by norm_num
    _ = 9 / 2 := by norm_num

/-- Matura, naloga 2 c) (in vrstici `integral`, `vrednost`): ničli g sta −2 in 2, med njima je g ≥ 0;
p₁ = ∫₋₂² (4 − x²) dx = 16/3 − (−16/3) = 32/3, delež (9/2)/(32/3) = 27/64 ≈ 42 %.
trditev: MAT-SS-4/doloceni-integral#matura2c
besedilo: »c) Ničli funkcije $g$ sta $-2$ in $2$, med njima je graf nad osjo $x$: $p_1 = \int_{-2}^{2} (4 - x^2)\,dx = \left(4x - \frac{x^3}{3}\right)\Big|_{-2}^{2} = \frac{16}{3} - \left(-\frac{16}{3}\right) = \frac{32}{3}$. 7. c) Premica je na $[-2, 1]$ nad osjo $x$, zato lik iz b) leži v tem liku. Delež: $\dfrac{p}{p_1} = \dfrac{9}{2} \cdot \dfrac{3}{32} = \dfrac{27}{64}$.« -/
theorem matura2c : (∀ x : ℝ, 4 - x ^ 2 = 0 ↔ x = -2 ∨ x = 2) ∧
    (∀ x ∈ Set.Icc (-2:ℝ) 2, 0 ≤ 4 - x ^ 2) ∧
    ∫ x in (-2:ℝ)..2, (4 - x ^ 2) = 32 / 3 ∧ (9 / 2 : ℝ) / (32 / 3) = 27 / 64 ∧
    |(27 / 64 : ℝ) - 0.42| < 0.005 := by
  have hG : ∀ x : ℝ, HasDerivAt (fun x : ℝ => 4 * x - x ^ 3 / 3) (4 - x ^ 2) x :=
    fun x => (((hasDerivAt_id' x).const_mul (4:ℝ)).sub ((hasDerivAt_pow 3 x).div_const 3)).congr_deriv
      (by odv)
  refine ⟨fun x => ?_, fun x hx => by nlinarith [hx.1, hx.2], ?_, by norm_num,
    by rw [abs_lt]; constructor <;> norm_num⟩
  · rw [show 4 - x ^ 2 = (2 + x) * (2 - x) by ring, mul_eq_zero]
    constructor
    · rintro (h | h)
      · left; linarith
      · right; linarith
    · rintro (h | h)
      · left; linarith
      · right; linarith
  · calc ∫ x in (-2:ℝ)..2, (4 - x ^ 2) = (4 * 2 - 2 ^ 3 / 3) - (4 * (-2) - (-2) ^ 3 / 3) :=
          nl _ _ (-2) 2 hG (by fun_prop)
      _ = 16 / 3 - (-16 / 3) := by norm_num
      _ = 32 / 3 := by norm_num

example := matura2c.2.1 0 (by norm_num)

/-- Matura, naloga 2 c), korak 6: ničli g sta ±2, med njima je g > 0; 4x − x³/3 je primitivna funkcija za g in ploščina
lika med grafom g in osjo x je p₁ = ∫₋₂² (4 − x²) dx = 16/3 − (−16/3) = 32/3.
trditev: MAT-SS-4/doloceni-integral#matura2c-ploscina
besedilo: »c) Ničli funkcije $g$ sta $-2$ in $2$, med njima je graf nad osjo $x$: $p_1 = \int_{-2}^{2} (4 - x^2)\,dx = \left(4x - \frac{x^3}{3}\right)\Big|_{-2}^{2} = \frac{16}{3} - \left(-\frac{16}{3}\right) = \frac{32}{3}$.« -/
theorem matura2c_ploscina : (∀ x : ℝ, 4 - x ^ 2 = 0 ↔ x = -2 ∨ x = 2) ∧ (∀ x ∈ Set.Ioo (-2:ℝ) 2, 0 < 4 - x ^ 2) ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => 4 * x - x ^ 3 / 3) (4 - x ^ 2) x) ∧
    ploscina (lik (fun x => 4 - x ^ 2) (-2) 2) = ∫ x in (-2:ℝ)..2, (4 - x ^ 2) ∧
    ∫ x in (-2:ℝ)..2, (4 - x ^ 2) = (4 * 2 - 2 ^ 3 / 3) - (4 * (-2) - (-2) ^ 3 / 3) ∧
    (4:ℝ) * 2 - 2 ^ 3 / 3 = 16 / 3 ∧ (4:ℝ) * (-2) - (-2) ^ 3 / 3 = -(16 / 3) ∧ (16 / 3 : ℝ) - -(16 / 3) = 32 / 3 := by
  refine ⟨matura2c.1, fun x hx => by nlinarith [hx.1, hx.2], fun x => ?_, ?_, ?_, by norm_num, by norm_num, by norm_num⟩
  · exact (((hasDerivAt_id' x).const_mul (4:ℝ)).sub ((hasDerivAt_pow 3 x).div_const 3)).congr_deriv (by odv)
  · rw [ploscina_lik _ _ _ (by norm_num) (by fun_prop)]
    refine integral_congr fun x hx => ?_
    rw [Set.uIcc_of_le (by norm_num)] at hx
    exact abs_of_nonneg (matura2c.2.1 x hx)
  · rw [matura2c.2.2.1]; norm_num
example := matura2c_ploscina.2.1 0 (by norm_num)

/-- Pomožno: ploščina lika med premico x + 2 in parabolo 4 − x² na [−2, 1] je 9/2.
pomozno -/
theorem matura2_p : ploscina (regionBetween (fun x => x + 2) (fun x => 4 - x ^ 2) (Set.Ioc (-2) 1)) = 9 / 2 := by
  rw [ploscina_med _ _ _ _ (by norm_num) (by fun_prop) (by fun_prop) fun x hx => (matura2_lega x hx).2, matura2b]

/-- Matura, naloga 2 c), korak 7: na [−2, 1] je x + 2 ≥ 0, zato lik iz b) leži v liku iz c); delež je
(9/2)/(32/3) = 9/2 · 3/32 = 27/64.
trditev: MAT-SS-4/doloceni-integral#matura2c-delez
besedilo: »c) Premica je na $[-2, 1]$ nad osjo $x$, zato lik iz b) leži v tem liku. Delež: $\dfrac{p}{p_1} = \dfrac{9}{2} \cdot \dfrac{3}{32} = \dfrac{27}{64}$.« -/
theorem matura2c_delez : (∀ x ∈ Set.Icc (-2:ℝ) 1, 0 ≤ x + 2) ∧
    regionBetween (fun x => x + 2) (fun x => 4 - x ^ 2) (Set.Ioc (-2) 1) ⊆ lik (fun x => 4 - x ^ 2) (-2) 2 ∧
    ploscina (regionBetween (fun x => x + 2) (fun x => 4 - x ^ 2) (Set.Ioc (-2) 1)) /
      ploscina (lik (fun x => 4 - x ^ 2) (-2) 2) = 9 / 2 * (3 / 32) ∧ (9 / 2 * (3 / 32) : ℝ) = 27 / 64 := by
  refine ⟨fun x hx => (matura2_lega x hx).1, ?_, ?_, by norm_num⟩
  · rintro ⟨x, y⟩ ⟨hx, hy⟩
    have h := (matura2_lega x (Set.Ioc_subset_Icc_self hx)).1
    exact ⟨⟨hx.1, hx.2.trans (by norm_num)⟩, (min_le_right _ _).trans_lt (h.trans_lt hy.1), hy.2.trans_le (le_max_left _ _)⟩
  · rw [matura2_p, matura2c_ploscina.2.2.2.1, matura2c.2.2.1]; norm_num
example := matura2c_delez.1 0 (by norm_num)

/-- Matura, naloga 2, odgovor: a) točka (x, y) je na obeh grafih natanko, če je (−2, 0) ali (1, 3); b) p = 9/2; c) ploščina
je 32/3, delež 27/64 ≈ 42 %.
trditev: MAT-SS-4/doloceni-integral#matura2-odgovor
besedilo: »Odgovor: a) $P_1(-2, 0)$ in $P_2(1, 3)$; b) $p = \frac{9}{2}$; c) ploščina je $\frac{32}{3}$, lik iz b) zavzema $\frac{27}{64}$ te ploščine (približno $42\,\%$).« -/
theorem matura2_odgovor : (∀ x y : ℝ, y = x + 2 ∧ y = 4 - x ^ 2 ↔ (x, y) = (-2, 0) ∨ (x, y) = (1, 3)) ∧
    ploscina (regionBetween (fun x => x + 2) (fun x => 4 - x ^ 2) (Set.Ioc (-2) 1)) = 9 / 2 ∧
    ploscina (lik (fun x => 4 - x ^ 2) (-2) 2) = 32 / 3 ∧ (9 / 2 : ℝ) / (32 / 3) = 27 / 64 ∧
    |(27 / 64 : ℝ) - 0.42| < 0.005 := by
  refine ⟨fun x y => ?_, matura2_p, by rw [matura2c_ploscina.2.2.2.1, matura2c.2.2.1], matura2c.2.2.2⟩
  simp only [Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2⟩
    rcases (matura2a x).mp (h2.symm.trans h1) with h | h <;> subst h
    · left; norm_num [h1]
    · right; norm_num [h1]
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-- Matura, naloga 3 a): f(4) = 12/2 = 6, f(16) = 12/4 = 3, višina 16 − 4 = 12.
trditev: MAT-SS-4/doloceni-integral#matura3a
besedilo: »a) $f(4) = \frac{12}{2} = 6$ in $f(16) = \frac{12}{4} = 3$, zato sta polmera $6 \mathrm{cm}$ in $3 \mathrm{cm}$; višina je $16 - 4 = 12$, torej $12 \mathrm{cm}$.« -/
theorem matura3a : 12 / √(4:ℝ) = 6 ∧ 12 / √(16:ℝ) = 3 ∧ (16:ℝ) - 4 = 12 := by
  have h4 : √(4:ℝ) = 2 := by rw [show (4:ℝ) = 2 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  have h16 : √(16:ℝ) = 4 := by rw [show (16:ℝ) = 4 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  rw [h4, h16]; norm_num

/-- Pomožno: 12/√x je zvezna na [4, c].
pomozno -/
theorem matura3_zvezna (c : ℝ) : ContinuousOn (fun x : ℝ => 12 / √x) (Set.Icc 4 c) :=
  continuousOn_const.div continuous_sqrt.continuousOn fun x hx => (sqrt_pos.mpr (by linarith [hx.1])).ne'

/-- Matura, naloga 3 b), koraki 2–4 (in vrstici `integral`, `vrednost`): f(x)² = 144/x za x > 0 in
V = π ∫₄¹⁶ 144/x dx = 144π(ln 16 − ln 4) = 144π ln 4 ≈ 627,14 cm³ (≈ 627 cm³).
trditev: MAT-SS-4/doloceni-integral#matura3b
besedilo: »$V = 144\pi(\ln 16 - \ln 4) = 144\pi\ln 4 \approx 627{,}14 \mathrm{cm^3}$« -/
theorem matura3b : (∀ x : ℝ, 0 < x → (12 / √x) ^ 2 = 144 / x) ∧
    π * ∫ x in (4:ℝ)..16, (12 / √x) ^ 2 = 144 * π * (log 16 - log 4) ∧
    144 * π * (log 16 - log 4) = 144 * π * log 4 ∧
    |144 * π * log 4 - 627.14| < 0.005 ∧ |144 * π * log 4 - 627| < 0.5 := by
  have hsq : ∀ x : ℝ, 0 < x → (12 / √x) ^ 2 = 144 / x := fun x hx => by
    rw [div_pow, sq_sqrt hx.le]; norm_num
  have hl4 : log 16 - log 4 = log 4 := by
    rw [← log_div (by norm_num) (by norm_num)]; norm_num
  have hlog4 : log (4:ℝ) = 2 * log 2 := by
    rw [show (4:ℝ) = 2 ^ 2 by norm_num, log_pow]; norm_num
  have p1 := pi_gt_d6
  have p2 := pi_lt_d6
  have l1 := log_two_gt_d9
  have l2 := log_two_lt_d9
  refine ⟨hsq, ?_, by rw [hl4], ?_, ?_⟩
  · have hc : ∫ x in (4:ℝ)..16, (12 / √x) ^ 2 = ∫ x in (4:ℝ)..16, 144 * x⁻¹ := by
      refine integral_congr (fun x hx => ?_)
      rw [Set.uIcc_of_le (by norm_num)] at hx
      rw [hsq x (by linarith [hx.1]), div_eq_mul_inv]
    rw [hc, integral_const_mul, integral_inv_of_pos (by norm_num) (by norm_num),
      log_div (by norm_num) (by norm_num)]
    ring
  all_goals
    rw [hlog4, abs_lt]
    constructor <;> nlinarith [mul_lt_mul'' p1 l1 (by norm_num) (by norm_num),
      mul_lt_mul'' p2 l2 (by positivity) (by positivity)]

example := matura3b.1 1 one_pos

/-- Matura, naloga 3 b), korak 2: V = π ∫₄¹⁶ f(x)² dx = π ∫₄¹⁶ 144/x dx.
trditev: MAT-SS-4/doloceni-integral#matura3b-formula
besedilo: »b) $V = \pi \int_4^{16} f(x)^2\,dx = \pi \int_4^{16} \frac{144}{x}\,dx$.« -/
theorem matura3b_formula :
    prostornina (vrtenina (fun x => 12 / √x) 4 16) = π * ∫ x in (4:ℝ)..16, (12 / √x) ^ 2 ∧
      π * ∫ x in (4:ℝ)..16, (12 / √x) ^ 2 = π * ∫ x in (4:ℝ)..16, 144 / x := by
  refine ⟨(prostornina_vrtenine _ _ _ (by norm_num) (matura3_zvezna 16)).2, ?_⟩
  congr 1
  refine integral_congr fun x hx => matura3b.1 x ?_
  rw [Set.uIcc_of_le (by norm_num)] at hx
  linarith [hx.1]

/-- Matura, naloga 3 b), korak 3: na [4, 16] je x > 0 in 144 ln x je primitivna funkcija za 144/x (tam je |x| = x).
trditev: MAT-SS-4/doloceni-integral#matura3b-primitivna
besedilo: »b) Na intervalu $[4, 16]$ je $x > 0$, zato je primitivna funkcija za $\frac{144}{x}$ kar $144\ln x$ (brez absolutne vrednosti).« -/
theorem matura3b_primitivna (x : ℝ) (hx : x ∈ Set.Icc (4:ℝ) 16) :
    0 < x ∧ HasDerivAt (fun x => 144 * log x) (144 / x) x ∧ |x| = x := by
  have h : 0 < x := by linarith [hx.1]
  exact ⟨h, ((hasDerivAt_log h.ne').const_mul 144).congr_deriv (by ring), abs_of_pos h⟩
example := matura3b_primitivna 4 (by norm_num)

/-- Pomožno: prostornina posode je 144π ln 4.
pomozno -/
theorem matura3_V : prostornina (vrtenina (fun x => 12 / √x) 4 16) = 144 * π * log 4 := by
  rw [matura3b_formula.1, matura3b.2.1, matura3b.2.2.1]

/-- Matura, naloga 3 c) (in vrstica `resi`): za 4 < c je prostornina dela π ∫₄ᶜ 144/x dx = 144π ln(c/4),
in 144π ln(c/4) = 72π ln 4 natanko pri c = 8 (ln(c/4) = ½ ln 4 = ln 2, c/4 = 2).
trditev: MAT-SS-4/doloceni-integral#matura3c
besedilo: »c) Prostornina dela med $x = 4$ in $x = c$ je $\pi \int_4^{c} \frac{144}{x}\,dx = 144\pi\ln\frac{c}{4}$ in mora biti enaka $\frac{V}{2} = 72\pi\ln 4$. 6. c) Sledi $\ln\frac{c}{4} = \frac{1}{2}\ln 4 = \ln 2$, torej $\frac{c}{4} = 2$ in $c = 8$.« -/
theorem matura3c (c : ℝ) (hc : 4 < c) :
    π * ∫ x in (4:ℝ)..c, (12 / √x) ^ 2 = 144 * π * log (c / 4) ∧
      (144 * π * log (c / 4) = 72 * π * log 4 ↔ c = 8) := by
  have hc0 : 0 < c := by linarith
  have hsq : ∀ x : ℝ, 0 < x → (12 / √x) ^ 2 = 144 * x⁻¹ := fun x hx => by
    rw [div_pow, sq_sqrt hx.le]; ring
  refine ⟨?_, ?_⟩
  · have h : ∫ x in (4:ℝ)..c, (12 / √x) ^ 2 = ∫ x in (4:ℝ)..c, 144 * x⁻¹ := by
      refine integral_congr (fun x hx => ?_)
      rw [Set.uIcc_of_le hc.le] at hx
      exact hsq x (by linarith [hx.1])
    rw [h, integral_const_mul, integral_inv_of_pos (by norm_num) hc0]; ring
  · have hlog4 : log (4:ℝ) = 2 * log 2 := by
      rw [show (4:ℝ) = 2 ^ 2 by norm_num, log_pow]; norm_num
    have hpi := pi_pos
    calc 144 * π * log (c / 4) = 72 * π * log 4 ↔ log (c / 4) = log 2 := by
          rw [hlog4]; constructor <;> intro h
          · nlinarith
          · rw [h]; ring
      _ ↔ c / 4 = 2 := by
          constructor
          · intro h; exact log_injOn_pos (by simp; positivity) (by simp) h
          · intro h; rw [h]
      _ ↔ c = 8 := by constructor <;> intro h <;> linarith

/-- Predpostavka trditve `matura3c` se da izpolniti (c = 8). -/
example : (4 : ℝ) < 8 := by norm_num

/-- Predpostavke trditve `matura3c` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (4 : ℝ) < 8 := by norm_num
  matura3c (hc := w)

/-- Matura, naloga 3 c), korak 5: del posode med 4 in c ima prostornino π ∫₄ᶜ 144/x dx = 144π ln(c/4), polovica celotne je
V/2 = 72π ln 4.
trditev: MAT-SS-4/doloceni-integral#matura3c-del
besedilo: »c) Prostornina dela med $x = 4$ in $x = c$ je $\pi \int_4^{c} \frac{144}{x}\,dx = 144\pi\ln\frac{c}{4}$ in mora biti enaka $\frac{V}{2} = 72\pi\ln 4$.« -/
theorem matura3c_del (c : ℝ) (hc : 4 < c) :
    prostornina (vrtenina (fun x => 12 / √x) 4 c) = π * ∫ x in (4:ℝ)..c, 144 / x ∧
      π * ∫ x in (4:ℝ)..c, 144 / x = 144 * π * log (c / 4) ∧
      prostornina (vrtenina (fun x => 12 / √x) 4 16) / 2 = 72 * π * log 4 := by
  have h : ∫ x in (4:ℝ)..c, (12 / √x) ^ 2 = ∫ x in (4:ℝ)..c, 144 / x := by
    refine integral_congr fun x hx => matura3b.1 x ?_
    rw [Set.uIcc_of_le hc.le] at hx
    linarith [hx.1]
  exact ⟨by rw [(prostornina_vrtenine _ _ _ hc.le (matura3_zvezna c)).2, h], by rw [← h, (matura3c c hc).1],
    by rw [matura3_V]; ring⟩
example := matura3c_del 8 (by norm_num)

/-- Matura, naloga 3 c), korak 6: enačba 144π ln(c/4) = 72π ln 4 pomeni ln(c/4) = ½ ln 4 = ln 2, torej c/4 = 2 in c = 8.
trditev: MAT-SS-4/doloceni-integral#matura3c-resitev
besedilo: »c) Sledi $\ln\frac{c}{4} = \frac{1}{2}\ln 4 = \ln 2$, torej $\frac{c}{4} = 2$ in $c = 8$.« -/
theorem matura3c_resitev (c : ℝ) (hc : 4 < c) : (144 * π * log (c / 4) = 72 * π * log 4 ↔ log (c / 4) = 1 / 2 * log 4) ∧
    1 / 2 * log 4 = log 2 ∧ (log (c / 4) = log 2 ↔ c / 4 = 2) ∧ (c / 4 = 2 ↔ c = 8) := by
  have hp := pi_pos
  refine ⟨⟨fun h => ?_, fun h => by rw [h]; ring⟩, ?_, ⟨fun h => ?_, fun h => by rw [h]⟩, ?_⟩
  · exact mul_left_cancel₀ (show 144 * π ≠ 0 by positivity) (by linarith)
  · rw [show (4:ℝ) = 2 ^ 2 by norm_num, log_pow]; push_cast; ring
  · exact log_injOn_pos (Set.mem_Ioi.mpr (by linarith)) (Set.mem_Ioi.mpr two_pos) h
  · constructor <;> intro h <;> linarith
example := matura3c_resitev 8 (by norm_num)

/-- Matura, naloga 3 d) (in vrstica `integral: 2*12/sqrt(x)`): p = ∫₄¹⁶ (f − (−f)) dx =
48√x |₄¹⁶ = 48(4 − 2) = 96.
trditev: MAT-SS-4/doloceni-integral#matura3d
besedilo: »$p = \int_4^{16} \bigl(f(x) - (-f(x))\bigr) dx = 2\int_4^{16} 12x^{-1/2} dx = 48\sqrt{x} \Big|_4^{16} = 48(4 - 2) = 96$« -/
theorem matura3d : ∫ x in (4:ℝ)..16, (12 / √x - -(12 / √x)) = 96 := by
  have hF : ∀ x ∈ Set.uIcc (4:ℝ) 16, HasDerivAt (fun x => 48 * √x) (12 / √x - -(12 / √x)) x := by
    intro x hx
    rw [Set.uIcc_of_le (by norm_num)] at hx
    have hx0 : 0 < x := by linarith [hx.1]
    have hs : √x ≠ 0 := (sqrt_pos.mpr hx0).ne'
    exact (((hasDerivAt_id' x).sqrt hx0.ne').const_mul (48:ℝ)).congr_deriv (by field_simp; ring)
  have hcont : ContinuousOn (fun x : ℝ => 12 / √x - -(12 / √x)) (Set.uIcc 4 16) := by
    rw [Set.uIcc_of_le (by norm_num)]
    intro x hx
    have hs : √x ≠ 0 := (sqrt_pos.mpr (by linarith [hx.1])).ne'
    exact (by fun_prop : ContinuousAt (fun x : ℝ => 12 / √x - -(12 / √x)) x).continuousWithinAt
  have h4 : √(4:ℝ) = 2 := by rw [show (4:ℝ) = 2 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  have h16 : √(16:ℝ) = 4 := by rw [show (16:ℝ) = 4 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  calc ∫ x in (4:ℝ)..16, (12 / √x - -(12 / √x)) = 48 * √16 - 48 * √4 :=
        newton_leibniz _ _ 4 16 hcont hF
    _ = 48 * (4 - 2) := by rw [h4, h16]; ring
    _ = 96 := by norm_num

/-- Matura, naloga 3, odgovor: a) f(4) = 6, f(16) = 3, višina 12; b) V ≈ 627; c) del med 4 in c > 4 ima polovico
prostornine natanko pri c = 8; d) ploščina med grafoma −f in f je 96.
trditev: MAT-SS-4/doloceni-integral#matura3-odgovor
besedilo: »Odgovor: a) polmera $6\,\mathrm{cm}$ in $3\,\mathrm{cm}$, višina $12\,\mathrm{cm}$; b) $V \approx 627\,\mathrm{cm^3}$; c) $c = 8$; d) $p = 96\,\mathrm{cm^2}$.« -/
theorem matura3_odgovor : (12 / √(4:ℝ) = 6 ∧ 12 / √(16:ℝ) = 3 ∧ (16:ℝ) - 4 = 12) ∧
    |prostornina (vrtenina (fun x => 12 / √x) 4 16) - 627| < 0.5 ∧
    (∀ c > 4, prostornina (vrtenina (fun x => 12 / √x) 4 c) = prostornina (vrtenina (fun x => 12 / √x) 4 16) / 2 ↔ c = 8) ∧
    ploscina (regionBetween (fun x => -(12 / √x)) (fun x => 12 / √x) (Set.Ioc 4 16)) = 96 := by
  refine ⟨matura3a, by rw [matura3_V]; exact matura3b.2.2.2.2, fun c hc => ?_, ?_⟩
  · obtain ⟨h1, h2, h3⟩ := matura3c_del c hc
    rw [h1, h2, h3]; exact (matura3c c hc).2
  · rw [ploscina_med (fun x => -(12 / √x)) _ _ _ (by norm_num) (matura3_zvezna 16).neg (matura3_zvezna 16) fun x _ => ?_, matura3d]
    have : 0 ≤ 12 / √x := by positivity
    linarith
example := matura3_odgovor.2.2.1 8 (by norm_num)

/-- Preveri se, vprašanje 1, prvi napačni odgovor: stalna hitrost w, ki da v 60 s isto pot, je integral, deljen s 60, in
ne integral sam (če ta ni 0); (m/s) · s = m.
trditev: MAT-SS-4/doloceni-integral#kviz1-povprecna
besedilo: »Povprečna hitrost je ta integral, deljen s $60\,\mathrm{s}$. Integral sam ima enoto $\mathrm{m/s} \cdot \mathrm{s} = \mathrm{m}$.« -/
theorem kviz1_povprecna (v : ℝ → ℝ) (w : ℝ) :
    (∫ _t in (0:ℝ)..60, w = ∫ t in (0:ℝ)..60, v t ↔ w = (∫ t in (0:ℝ)..60, v t) / 60) ∧
      (∫ t in (0:ℝ)..60, v t ≠ 0 → (∫ t in (0:ℝ)..60, v t) / 60 ≠ ∫ t in (0:ℝ)..60, v t) ∧
      ∀ m s : ℝ, s ≠ 0 → m / s * s = m := by
  refine ⟨?_, fun h e => h (by linarith), fun m s hs => div_mul_cancel₀ m hs⟩
  rw [integral_const, smul_eq_mul]
  constructor <;> intro h <;> linarith
example := (kviz1_povprecna (fun _ => 1) 1).2.1 (by norm_num)
example := (kviz1_povprecna (fun _ => 1) 1).2.2 6 2 two_ne_zero

/-- Preveri se, vprašanje 1, tretji napačni odgovor: kjer hitrost v na [0, 60] doseže največjo vrednost, je krajišče ali pa je v' = 0.
trditev: MAT-SS-4/doloceni-integral#kviz1-najvecja
besedilo: »Največjo hitrost bi poiskal z odvodom ($v' = 0$) in pregledom krajišč.« -/
theorem kviz1_najvecja (v : ℝ → ℝ) (t a : ℝ) (ht : t ∈ Set.Icc (0:ℝ) 60) (hm : ∀ u ∈ Set.Icc (0:ℝ) 60, v u ≤ v t)
    (hv : t ∈ Set.Ioo (0:ℝ) 60 → HasDerivAt v a t) : t = 0 ∨ t = 60 ∨ a = 0 := by
  rcases ht.1.eq_or_lt with h | h
  · exact Or.inl h.symm
  rcases ht.2.eq_or_lt with g | g
  · exact Or.inr (Or.inl g)
  exact Or.inr (Or.inr (IsLocalMax.hasDerivAt_eq_zero (Filter.mem_of_superset (Icc_mem_nhds h g) hm) (hv ⟨h, g⟩)))
example := kviz1_najvecja (fun t => -(t - 1) ^ 2) 1 0 (by norm_num) (fun u _ => by nlinarith [sq_nonneg (u - 1)])
  (fun _ => HasDerivAt.congr_deriv (f := fun t : ℝ => -(t - 1) ^ 2)
    (((hasDerivAt_id' (1:ℝ)).sub_const 1).pow 2).neg (by norm_num))

/-- Preveri se, vprašanje 1: za hitrost v ≥ 0 je ∫₀⁶⁰ v dt ploščina lika pod grafom in prevožena pot s(60) − s(0);
enota je (m/s) · s = m.
trditev: MAT-SS-4/doloceni-integral#kviz1-pot
besedilo: »Integral hitrosti po času je ploščina pod grafom $v(t)$, enota je $\mathrm{m/s} \cdot \mathrm{s} = \mathrm{m}$: to je prevožena pot.« -/
theorem kviz1_pot (s v : ℝ → ℝ) (hs : ∀ t, HasDerivAt s (v t) t) (hv : Continuous v) (h0 : ∀ t, 0 ≤ v t) :
    ∫ t in (0:ℝ)..60, v t = ploscina (lik v 0 60) ∧ ∫ t in (0:ℝ)..60, v t = s 60 - s 0 ∧
      ∀ m s : ℝ, s ≠ 0 → m / s * s = m := by
  refine ⟨?_, nl v s 0 60 hs hv, fun m s hs => div_mul_cancel₀ m hs⟩
  rw [ploscina_lik v 0 60 (by norm_num) hv.continuousOn]
  exact integral_congr fun t _ => (abs_of_nonneg (h0 t)).symm
example := (kviz1_pot (fun t => t) (fun _ => 1) (fun t => hasDerivAt_id' t) continuous_const fun _ => zero_le_one).2.2 6 2
  two_ne_zero

/-- Preveri se, vprašanje 2: I₁ = 1/2, I₂ = 1/3, I₃ = 1/4, torej I₃ < I₂ < I₁.
trditev: MAT-SS-4/doloceni-integral#kviz2
besedilo: »Na $(0, 1)$ leži graf $x^3$ pod grafom $x^2$, ta pa pod grafom $x$. Res: $I_3 = \frac{1}{4}$, $I_2 = \frac{1}{3}$, $I_1 = \frac{1}{2}$.« -/
theorem kviz2 : ∫ x in (0:ℝ)..1, x = 1 / 2 ∧ ∫ x in (0:ℝ)..1, x ^ 2 = 1 / 3 ∧
    ∫ x in (0:ℝ)..1, x ^ 3 = 1 / 4 ∧
    ∫ x in (0:ℝ)..1, x ^ 3 < ∫ x in (0:ℝ)..1, x ^ 2 ∧ ∫ x in (0:ℝ)..1, x ^ 2 < ∫ x in (0:ℝ)..1, x := by
  have h1 : ∫ x in (0:ℝ)..1, x = 1 / 2 := by rw [integral_id]; norm_num
  have h3 : ∫ x in (0:ℝ)..1, x ^ 3 = 1 / 4 := by rw [integral_pow]; norm_num
  rw [h1, integral_x2, h3]; norm_num

/-- Preveri se, vprašanje 2, napačna pot I₁ < I₂ < I₃: za 0 < x < 1 je x³ < x² < x, zato vrstni red ne velja.
trditev: MAT-SS-4/doloceni-integral#kviz2-potence
besedilo: »Višja potenca ni večja: za $0 < x < 1$ je $x^3 < x^2 < x$, ker množenje s številom, manjšim od $1$, zmanjšuje.« -/
theorem kviz2_potence : (∀ x : ℝ, 0 < x → x < 1 → x ^ 3 < x ^ 2 ∧ x ^ 2 < x) ∧
    (∀ x y : ℝ, 0 < x → y < 1 → y * x < x) ∧
    ¬ (∫ x in (0:ℝ)..1, x < ∫ x in (0:ℝ)..1, x ^ 2 ∧ ∫ x in (0:ℝ)..1, x ^ 2 < ∫ x in (0:ℝ)..1, x ^ 3) :=
  ⟨fun x h0 h1 => ⟨by nlinarith [mul_pos h0 h0, mul_pos (mul_pos h0 h0) (sub_pos.mpr h1)], by nlinarith⟩,
    fun x y hx hy => by nlinarith, fun h => absurd h.1 (not_lt.mpr kviz2.2.2.2.2.le)⟩
example := And.intro (kviz2_potence.1 (1 / 2) (by norm_num) (by norm_num)) (kviz2_potence.2.1 1 (1 / 2) one_pos (by norm_num))

/-- Preveri se, vprašanje 3: če obris podvojimo, se prostornina poveča štirikrat,
π ∫ (2f)² = 4 · π ∫ f².
trditev: MAT-SS-4/doloceni-integral#kviz3
besedilo: »$V = \pi \int_a^b \bigl(2f(x)\bigr)^2 dx = 4\pi \int_a^b f(x)^2 dx$: vsaka rezina ima dvakrat večji polmer, zato štirikrat večjo ploskev.« -/
theorem kviz3 (f : ℝ → ℝ) (a b : ℝ) :
    π * ∫ x in a..b, (2 * f x) ^ 2 = 4 * (π * ∫ x in a..b, f x ^ 2) := by
  have : ∫ x in a..b, (2 * f x) ^ 2 = ∫ x in a..b, 4 * f x ^ 2 := by
    congr 1; ext x; ring
  rw [this, integral_const_mul]; ring

/-- Preveri se, vprašanje 4: ∫₁³ 2x dx = 9 − 1 = 8.
trditev: MAT-SS-4/doloceni-integral#kviz4
besedilo: »$\int_1^3 2x dx = 9 - 1 = 8$« -/
theorem kviz4 : ∫ x in (1:ℝ)..3, 2 * x = 8 := by
  calc ∫ x in (1:ℝ)..3, 2 * x = 3 ^ 2 - 1 ^ 2 :=
        nl _ (fun x => x ^ 2) 1 3 (fun x => by simpa using hasDerivAt_pow 2 x) (by fun_prop)
    _ = 9 - 1 := by norm_num
    _ = 8 := by norm_num

/-- Preveri se, vprašanje 4, napačna pot −8: F(1) − F(3) = −8 za F(x) = x², pravilno je F(3) − F(1) = 8.
trditev: MAT-SS-4/doloceni-integral#kviz4-minus8
besedilo: »Odšteval si v napačnem vrstnem redu, $F(1) - F(3)$. Pravilno je zgornja minus spodnja.« -/
theorem kviz4_minus8 : (1:ℝ) ^ 2 - 3 ^ 2 = -8 ∧ ∫ x in (1:ℝ)..3, 2 * x = 3 ^ 2 - 1 ^ 2 ∧
    ∫ x in (1:ℝ)..3, 2 * x ≠ -8 := by rw [kviz4]; norm_num

/-- Preveri se, vprašanje 4, napačna pot 9: to je F(3); odšteti je treba še F(1) = 1.
trditev: MAT-SS-4/doloceni-integral#kviz4-devet
besedilo: »To je le $F(3)$. Odšteti moraš še vrednost pri spodnji meji, $F(1) = 1$.« -/
theorem kviz4_devet : (3:ℝ) ^ 2 = 9 ∧ (1:ℝ) ^ 2 = 1 ∧ ∫ x in (1:ℝ)..3, 2 * x = 9 - 1 ∧
    ∫ x in (1:ℝ)..3, 2 * x ≠ 9 := by rw [kviz4]; norm_num

/-- Preveri se, vprašanje 4, napačna pot 4: pravokotnik višine f(1) = 2 in širine 3 − 1 = 2 ima ploščino 4; f(x) = 2x
narašča, zato je lik pod grafom večji.
trditev: MAT-SS-4/doloceni-integral#kviz4-stiri
besedilo: »To je pravokotnik z višino $f(1) = 2$ in širino $2$. Funkcija pa na intervalu raste, zato je lik večji.« -/
theorem kviz4_stiri : (2:ℝ) * 1 = 2 ∧ (3:ℝ) - 1 = 2 ∧ (2:ℝ) * 2 = 4 ∧ StrictMono (fun x : ℝ => 2 * x) ∧
    4 < ∫ x in (1:ℝ)..3, 2 * x :=
  ⟨by norm_num, by norm_num, by norm_num, fun x y h => by simpa using h, by rw [kviz4]; norm_num⟩

/-- Preveri se, vprašanje 5: ploščina med y = x² − 1 in osjo x na [0, 2]:
∫₀¹ (x² − 1) = −2/3, ∫₁² (x² − 1) = 4/3, ∫₀² |x² − 1| = 2/3 + 4/3 = 2.
trditev: MAT-SS-4/doloceni-integral#kviz5
besedilo: »Ničla je $x = 1$. $\int_0^1 (x^2 - 1) dx = -\frac{2}{3}$, $\int_1^2 (x^2 - 1) dx = \frac{4}{3}$. Ploščina je $\frac{2}{3} + \frac{4}{3} = 2$.« -/
theorem kviz5 : ∫ x in (0:ℝ)..1, (x ^ 2 - 1) = -2 / 3 ∧ ∫ x in (1:ℝ)..2, (x ^ 2 - 1) = 4 / 3 ∧
    ∫ x in (0:ℝ)..2, |x ^ 2 - 1| = 2 := by
  have hF : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 3 / 3 - x) (x ^ 2 - 1) x := fun x =>
    (((hasDerivAt_pow 3 x).div_const 3).sub (hasDerivAt_id' x)).congr_deriv (by odv)
  have h1 : ∫ x in (0:ℝ)..1, (x ^ 2 - 1) = -2 / 3 := by rw [nl _ _ 0 1 hF (by fun_prop)]; norm_num
  have h2 : ∫ x in (1:ℝ)..2, (x ^ 2 - 1) = 4 / 3 := by rw [nl _ _ 1 2 hF (by fun_prop)]; norm_num
  refine ⟨h1, h2, ?_⟩
  have hc : Continuous (fun x : ℝ => |x ^ 2 - 1|) := by fun_prop
  have hsplit := aditivnost _ hc 0 1 2
  have e1 : ∫ x in (0:ℝ)..1, |x ^ 2 - 1| = -∫ x in (0:ℝ)..1, (x ^ 2 - 1) := by
    rw [← integral_neg]
    refine integral_congr (fun x hx => ?_)
    rw [Set.uIcc_of_le (by norm_num)] at hx
    exact abs_of_nonpos (by nlinarith [hx.1, hx.2])
  have e2 : ∫ x in (1:ℝ)..2, |x ^ 2 - 1| = ∫ x in (1:ℝ)..2, (x ^ 2 - 1) := by
    refine integral_congr (fun x hx => ?_)
    rw [Set.uIcc_of_le (by norm_num)] at hx
    exact abs_of_nonneg (by nlinarith [hx.1, hx.2])
  rw [← hsplit, e1, e2, h1, h2]; norm_num

/-- Preveri se, vprašanje 5, napačna pot 2/3: to je ∫₀² f, na [0, 1] pa je f ≤ 0; ploščina je večja (2).
trditev: MAT-SS-4/doloceni-integral#kviz5-integral
besedilo: »To je $\int_0^2 f(x)\,dx$. Ker je graf na $[0, 1]$ pod osjo, se ta del odšteje od dela nad osjo.« -/
theorem kviz5_integral : ∫ x in (0:ℝ)..2, (x ^ 2 - 1) = 2 / 3 ∧ (∀ x ∈ Set.Icc (0:ℝ) 1, x ^ 2 - 1 ≤ 0) ∧
    ∫ x in (0:ℝ)..2, (x ^ 2 - 1) = (∫ x in (1:ℝ)..2, (x ^ 2 - 1)) - |∫ x in (0:ℝ)..1, (x ^ 2 - 1)| ∧
    ploscina (lik (fun x => x ^ 2 - 1) 0 2) = 2 := by
  have h := aditivnost (fun x => x ^ 2 - 1) (by fun_prop) 0 1 2
  have h0 : ∫ x in (0:ℝ)..2, (x ^ 2 - 1) = 2 / 3 := by rw [← h, kviz5.1, kviz5.2.1]; norm_num
  refine ⟨h0, fun x hx => by nlinarith [hx.1, hx.2], ?_, ?_⟩
  · rw [h0, kviz5.1, kviz5.2.1, abs_of_neg (by norm_num)]; norm_num
  · rw [ploscina_lik _ 0 2 (by norm_num) (by fun_prop), kviz5.2.2]
example := kviz5_integral.2.1 0 (by norm_num)

/-- Preveri se, vprašanje 5, napačna pot 4/3: to je le del nad osjo, na [1, 2]; ploščina dela pod osjo na [0, 1] je 2/3.
trditev: MAT-SS-4/doloceni-integral#kviz5-nad-osjo
besedilo: »To je samo del nad osjo, na $[1, 2]$. Pozabil si lik pod osjo na $[0, 1]$.« -/
theorem kviz5_nad_osjo : (∀ x ∈ Set.Icc (1:ℝ) 2, 0 ≤ x ^ 2 - 1) ∧ ∫ x in (1:ℝ)..2, (x ^ 2 - 1) = 4 / 3 ∧
    |∫ x in (0:ℝ)..1, (x ^ 2 - 1)| = 2 / 3 ∧ ploscina (lik (fun x => x ^ 2 - 1) 0 2) ≠ 4 / 3 := by
  refine ⟨fun x hx => by nlinarith [hx.1, hx.2], kviz5.2.1, by rw [kviz5.1, abs_of_neg (by norm_num)]; norm_num, ?_⟩
  rw [kviz5_integral.2.2.2]; norm_num
example := kviz5_nad_osjo.1 1 (by norm_num)

/-- Preveri se, vprašanje 5, napačna pot −2/3: to je ∫₀¹ f < 0, ploščina pa ni nikoli negativna.
trditev: MAT-SS-4/doloceni-integral#kviz5-negativna
besedilo: »To je samo integral na $[0, 1]$, ki je negativen. Ploščina ne more biti negativna.« -/
theorem kviz5_negativna : ∫ x in (0:ℝ)..1, (x ^ 2 - 1) = -2 / 3 ∧ (-2 / 3 : ℝ) < 0 ∧ ∀ S, 0 ≤ ploscina S :=
  ⟨kviz5.1, by norm_num, fun _ => ENNReal.toReal_nonneg⟩

/-- Preveri se, vprašanje 6 (in vrstica `vrednost: -(10-3)`): iz ∫₀⁴ f = 10 in ∫₀¹ f = 3 sledi
∫₁⁴ f = 10 − 3 = 7 in ∫₄¹ f = −7 (f zvezna).
trditev: MAT-SS-4/doloceni-integral#kviz6
besedilo: »Zamenjava mej: $\int_4^1 f(x)\,dx = -7$.« -/
theorem kviz6 (f : ℝ → ℝ) (hf : Continuous f) (h4 : ∫ x in (0:ℝ)..4, f x = 10)
    (h1 : ∫ x in (0:ℝ)..1, f x = 3) : ∫ x in (4:ℝ)..1, f x = -7 := by
  have h := aditivnost f hf 0 1 4
  rw [zamenjava_mej]
  calc -∫ x in (1:ℝ)..4, f x = -(10 - 3) := by rw [show ∫ x in (1:ℝ)..4, f x = 10 - 3 by linarith]
    _ = -7 := by norm_num

/-- Predpostavke trditve `kviz6` se dajo izpolniti (f(x) = −x/3 + 19/6). -/
example : ∃ f : ℝ → ℝ, Continuous f ∧ ∫ x in (0:ℝ)..4, f x = 10 ∧ ∫ x in (0:ℝ)..1, f x = 3 := by
  -- ∫₀⁴ = 8p + 4q = 10, ∫₀¹ = p/2 + q = 3 ⇒ p = −1/3, q = 19/6
  refine ⟨fun x => -1 / 3 * x + 19 / 6, by fun_prop, ?_, ?_⟩ <;>
  · beta_reduce; rw [linearna]; norm_num

/-- Predpostavke trditve `kviz6` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ f : ℝ → ℝ, Continuous f ∧ ∫ x in (0:ℝ)..4, f x = 10 ∧ ∫ x in (0:ℝ)..1, f x = 3 := by
    -- ∫₀⁴ = 8p + 4q = 10, ∫₀¹ = p/2 + q = 3 ⇒ p = −1/3, q = 19/6
    refine ⟨fun x => -1 / 3 * x + 19 / 6, by fun_prop, ?_, ?_⟩ <;>
    · beta_reduce; rw [linearna]; norm_num
  (fun _ => trivial) (kviz6 (f := w.choose) (hf := w.choose_spec.1) (h4 := w.choose_spec.2.1) (h1 := w.choose_spec.2.2))

/-- Pomožno: f(x) = −x/3 + 19/6 je zvezna in ima ∫₀⁴ f = 10 in ∫₀¹ f = 3 (vzorčna funkcija za predpostavke).
pomozno -/
theorem vzorec6 : Continuous (fun x : ℝ => -1 / 3 * x + 19 / 6) ∧
    ∫ x in (0:ℝ)..4, (-1 / 3 * x + 19 / 6) = 10 ∧ ∫ x in (0:ℝ)..1, (-1 / 3 * x + 19 / 6) = 3 := by
  refine ⟨by fun_prop, ?_, ?_⟩ <;> rw [linearna] <;> norm_num

/-- Preveri se, vprašanje 6, napačna pot 7: to je ∫₁⁴ f; ∫₄¹ f ima nasproten predznak in ni 7.
trditev: MAT-SS-4/doloceni-integral#kviz6-sedem
besedilo: »To je $\int_1^4 f(x)\,dx$. Meji sta zamenjani, zato se spremeni predznak.« -/
theorem kviz6_sedem (f : ℝ → ℝ) (hf : Continuous f) (h4 : ∫ x in (0:ℝ)..4, f x = 10) (h1 : ∫ x in (0:ℝ)..1, f x = 3) :
    ∫ x in (1:ℝ)..4, f x = 7 ∧ ∫ x in (4:ℝ)..1, f x = -∫ x in (1:ℝ)..4, f x ∧ ∫ x in (4:ℝ)..1, f x ≠ 7 := by
  have h := aditivnost f hf 0 1 4
  refine ⟨by linarith, integral_symm _ _, ?_⟩
  rw [kviz6 f hf h4 h1]; norm_num
example := kviz6_sedem _ vzorec6.1 vzorec6.2.1 vzorec6.2.2

/-- Preveri se, vprašanje 6, napačna pot 13 = 10 + 3: iz ∫₀¹ f + ∫₁⁴ f = ∫₀⁴ f sledi ∫₁⁴ f = 10 − 3; ∫₄¹ f ni 13.
trditev: MAT-SS-4/doloceni-integral#kviz6-trinajst
besedilo: »Integralov ne seštej: iz $\int_0^1 f\,dx + \int_1^4 f\,dx = \int_0^4 f\,dx$ sledi $\int_1^4 f\,dx = 10 - 3$.« -/
theorem kviz6_trinajst (f : ℝ → ℝ) (hf : Continuous f) (h4 : ∫ x in (0:ℝ)..4, f x = 10) (h1 : ∫ x in (0:ℝ)..1, f x = 3) :
    (∫ x in (0:ℝ)..1, f x) + ∫ x in (1:ℝ)..4, f x = ∫ x in (0:ℝ)..4, f x ∧ ∫ x in (1:ℝ)..4, f x = 10 - 3 ∧
      (10:ℝ) + 3 = 13 ∧ ∫ x in (4:ℝ)..1, f x ≠ 13 := by
  have h := aditivnost f hf 0 1 4
  refine ⟨h, by linarith, by norm_num, ?_⟩
  rw [kviz6 f hf h4 h1]; norm_num
example := kviz6_trinajst _ vzorec6.1 vzorec6.2.1 vzorec6.2.2

/-- Preveri se, vprašanje 6, napačna pot −13: pravilno najprej 10 − 3 = 7, nato zamenjava predznaka, −7 in ne −13.
trditev: MAT-SS-4/doloceni-integral#kviz6-minus13
besedilo: »Integralov ne seštej: najprej odštej $10 - 3$, nato zamenjaj predznak.« -/
theorem kviz6_minus13 (f : ℝ → ℝ) (hf : Continuous f) (h4 : ∫ x in (0:ℝ)..4, f x = 10) (h1 : ∫ x in (0:ℝ)..1, f x = 3) :
    ∫ x in (4:ℝ)..1, f x = -(10 - 3) ∧ -((10:ℝ) + 3) = -13 ∧ ∫ x in (4:ℝ)..1, f x ≠ -13 := by
  rw [kviz6 f hf h4 h1]; norm_num
example := kviz6_minus13 _ vzorec6.1 vzorec6.2.1 vzorec6.2.2

end Evklid.Lekcije.MAT_SS_4.DoloceniIntegral
