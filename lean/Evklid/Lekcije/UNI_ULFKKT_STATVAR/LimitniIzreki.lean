/-
vir: content/lessons/UNI-ULFKKT-STATVAR/limitni-izreki.md
sha256: 243320f3e80b9a6b1f711a089732a5d554aebc2fab490fef325a54bfad76b733
Model: P je verjetnostna mera, E(X) = ∫ X dP, D(X) = `Var[X; P]`, σ(X) = `sd P X`. X₁, X₂, … so v Leanu X 0, X 1, …;
`S X n` je vsota prvih n, `pov X n` povprečje. `Zap P X μ v`: neodvisne, končen drugi moment, E = μ, D = v (= σ²);
`Enake`: poleg tega enako porazdeljene; `Ber P X p`: neodvisni poskusi z vrednostma 0 in 1, P(X_i = 1) = p. `Zvezna P X f` je
zvezna spremenljivka z gostoto f. Φ je `Fi`, integral standardne normalne gostote; tabelirane vrednosti so dokazane z mejami.
Zapis »≈ N(…)« je v Leanu limita ustrezne verjetnosti pri n → ∞. Približki pri končnem n (primeri 1, 2, 3a, 4, naloga 1, kviz 4) so
dokazani kot račun s Φ, ne kot ocena napake; pri primeru 3a je posebej dokazana natančna binomska verjetnost.
Enote so izpuščene. Približki imajo mejo polovice zadnjega mesta (ali manjšo), razen
2·(1 − Φ(2)) ≈ 0,046 (meja 0,0006; natančno 0,0455, lekcija računa z zaokroženo Φ(2)).
Ni v Leanu: zgodovina, risbe, simulacija povprečij (gama porazdelitev); velikost napake normalnega približka pri končnem n in
vodili n ≥ 30, np ≥ 10; popravek za zveznost kot utemeljen približek (uporabljen je v računih); razvoj M(t) = 1 + t²/2 + o(t²)
in izrek o zveznosti za momentno rodovne funkcije (CLI je dokazan neodvisno od te skice); Berry–Esseenova neenakost; da ima
povprečje neodvisnih Cauchyjevih spremenljivk isto porazdelitev kot ena; analogija z množico ljudi, primeri iz stroke brez številk.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_STATVAR.LimitniIzreki

open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Nat NNReal

/-- Neodvisne spremenljivke X₀, X₁, … z E(X_i) = μ in D(X_i) = v (= σ²), ne nujno enako porazdeljene. -/
structure Zap {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : ℕ → Ω → ℝ) (μ v : ℝ) : Prop where
  neodvisne : iIndepFun X P
  kvadrat : ∀ i, MemLp (X i) 2 P
  pricakovana : ∀ i, ∫ ω, X i ω ∂P = μ
  disperzija : ∀ i, Var[X i; P] = v

/-- Neodvisne in enako porazdeljene spremenljivke z E = μ in D = v. -/
structure Enake {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : ℕ → Ω → ℝ) (μ v : ℝ) : Prop where
  zap : Zap P X μ v
  enake : ∀ i, IdentDistrib (X i) (X 0) P P

/-- Bernoullijevi poskusi: X_i = 1 ob dogodku (verjetnost p) in 0 sicer, neodvisno. -/
structure Ber {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : ℕ → Ω → ℝ) (p : ℝ) : Prop where
  neodvisne : iIndepFun X P
  merljive : ∀ i, Measurable (X i)
  vrednosti : ∀ i ω, X i ω = 0 ∨ X i ω = 1
  uspeh : ∀ i, P.real {ω | X i ω = 1} = p

/-- Vsota prvih n členov, S_n. -/
noncomputable def S {Ω : Type*} (X : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) : ℝ := ∑ k ∈ Finset.range n, X k ω

/-- Povprečje prvih n členov. -/
noncomputable def pov {Ω : Type*} (X : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) : ℝ := S X n ω / n

/-- Gostota normalne porazdelitve N(μ, σ). -/
noncomputable def fnor (μ σ x : ℝ) : ℝ := 1 / (σ * √(2 * Real.pi)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2))

/-- Porazdelitvena funkcija Φ standardne normalne porazdelitve. -/
noncomputable def Fi (z : ℝ) : ℝ := ∫ u in Iic z, fnor 0 1 u

/-- Varianca σ² kot nenegativno število. -/
def va (σ : ℝ) : NNReal := ⟨σ ^ 2, sq_nonneg σ⟩

/-- Pomožno: gostota se ujema z Mathlibovo.
pomozno -/
theorem fnor_gauss (μ σ : ℝ) (hσ : 0 < σ) : fnor μ σ = gaussianPDFReal μ (va σ) := by
  ext x
  have h : √(2 * Real.pi * σ ^ 2) = σ * √(2 * Real.pi) := by
    rw [Real.sqrt_mul (by positivity), Real.sqrt_sq hσ.le, mul_comm]
  have e : ((va σ : NNReal) : ℝ) = σ ^ 2 := rfl
  rw [fnor, gaussianPDFReal, e, h, one_div]

/-- Pomožno: varianca ni nič.
pomozno -/
theorem va_ne (σ : ℝ) (hσ : 0 < σ) : va σ ≠ 0 := by
  intro h
  have : σ ^ 2 = 0 := congrArg NNReal.toReal h
  exact (pow_pos hσ 2).ne' this

/-- Pomožno: Mathlibova mera je integral gostote.
pomozno -/
theorem gauss_real (μ σ : ℝ) (hσ : 0 < σ) (s : Set ℝ) :
    (gaussianReal μ (va σ)).real s = ∫ x in s, fnor μ σ x := by
  rw [Measure.real, gaussianReal_apply_eq_integral μ (va_ne σ hσ), ENNReal.toReal_ofReal, fnor_gauss μ σ hσ]
  exact setIntegral_nonneg_of_ae (Filter.Eventually.of_forall (gaussianPDFReal_nonneg _ _))

/-- Pomožno: gostota je integrabilna.
pomozno -/
theorem fnor_int (μ σ : ℝ) (hσ : 0 < σ) : Integrable (fnor μ σ) := by
  rw [fnor_gauss μ σ hσ]; exact integrable_gaussianPDFReal _ _

/-- Pomožno: integral gostote je 1.
pomozno -/
theorem fnor_vsota (μ σ : ℝ) (hσ : 0 < σ) : ∫ x, fnor μ σ x = 1 := by
  rw [fnor_gauss μ σ hσ]; exact integral_gaussianPDFReal_eq_one μ (va_ne σ hσ)

/-- Pomožno: uvedba nove spremenljivke u = (x − μ)/σ.
pomozno -/
theorem uvedba (μ σ : ℝ) (hσ : 0 < σ) (x : ℝ) : ∫ t in Iic x, fnor μ σ t = Fi ((x - μ) / σ) := by
  rw [Fi, ← gauss_real μ σ hσ, ← gauss_real 0 1 one_pos]
  have h1 : (gaussianReal 0 (va 1)).map (fun u => σ * u + μ) = gaussianReal μ (va σ) := by
    have e : (fun u : ℝ => σ * u + μ) = (fun u => u + μ) ∘ (fun u => σ * u) := rfl
    rw [e, ← Measure.map_map (by fun_prop) (by fun_prop), gaussianReal_map_const_mul, gaussianReal_map_add_const]
    congr 1
    · ring
    · ext; change σ ^ 2 * 1 ^ 2 = σ ^ 2; ring
  rw [← h1, map_measureReal_apply (by fun_prop) measurableSet_Iic]
  congr 1
  ext u
  simp only [mem_preimage, mem_Iic]
  rw [le_div_iff₀ hσ]
  constructor <;> intro h <;> linarith

/-- Pomožno: Φ(−z) = 1 − Φ(z).
pomozno -/
theorem Fi_sim (z : ℝ) : Fi (-z) = 1 - Fi z := by
  rw [Fi, Fi, ← gauss_real 0 1 one_pos, ← gauss_real 0 1 one_pos]
  have := nullSingletonClass_gaussianReal (μ := 0) (va_ne 1 one_pos)
  have h1 : (gaussianReal 0 (va 1)).real (Iic (-z)) = (gaussianReal 0 (va 1)).real (Ici z) := by
    conv_lhs => rw [← neg_zero, ← gaussianReal_map_neg]
    rw [map_measureReal_apply (by fun_prop) measurableSet_Iic]
    congr 1; ext u; simp
  rw [h1, ← probReal_compl_eq_one_sub measurableSet_Iic, compl_Iic]
  exact measureReal_congr Ioi_ae_eq_Ici.symm

/-- Pomožno: delne vsote vrste izmenično omejujejo e^(−y).
pomozno -/
theorem taylor (n : ℕ) : ∀ y : ℝ, 0 ≤ y →
    0 ≤ (-1) ^ n * (Real.exp (-y) - ∑ k ∈ Finset.range n, (-y) ^ k / (k ! : ℝ)) := by
  induction n with
  | zero => intro y _; simpa using (Real.exp_pos (-y)).le
  | succ n ih =>
    have hd : ∀ y : ℝ, HasDerivAt
        (fun y : ℝ => (-1) ^ (n + 1) * (Real.exp (-y) - ∑ k ∈ Finset.range (n + 1), (-y) ^ k / (k ! : ℝ)))
        ((-1) ^ n * (Real.exp (-y) - ∑ k ∈ Finset.range n, (-y) ^ k / (k ! : ℝ))) y := by
      intro y
      have h2 : HasDerivAt (fun y : ℝ => ∑ k ∈ Finset.range (n + 1), (-y) ^ k / (k ! : ℝ))
          (-∑ k ∈ Finset.range n, (-y) ^ k / (k ! : ℝ)) y := by
        simp_rw [Finset.sum_range_succ']
        rw [← Finset.sum_neg_distrib]
        simp only [pow_zero]
        refine HasDerivAt.add_const _ (HasDerivAt.fun_sum fun k _ => ?_)
        have h3 := ((hasDerivAt_neg y).fun_pow (k + 1)).div_const ((k + 1)! : ℝ)
        convert h3 using 1
        rw [Nat.factorial_succ]; push_cast
        have : (k ! : ℝ) ≠ 0 := by positivity
        field_simp
      have h4 := ((((hasDerivAt_neg y).exp).sub h2).const_mul ((-1 : ℝ) ^ (n + 1)))
      convert h4 using 1
      ring
    intro y hy
    have hm : MonotoneOn (fun y : ℝ => (-1) ^ (n + 1) *
        (Real.exp (-y) - ∑ k ∈ Finset.range (n + 1), (-y) ^ k / (k ! : ℝ))) (Ici 0) := by
      refine monotoneOn_of_deriv_nonneg (convex_Ici 0) (fun x _ => (hd x).continuousAt.continuousWithinAt)
        (fun x _ => (hd x).differentiableAt.differentiableWithinAt) fun x hx => ?_
      rw [(hd x).deriv]
      rw [interior_Ici] at hx
      exact ih x hx.le
    have h0 := hm self_mem_Ici hy hy
    simpa [Finset.sum_range_succ'] using h0

/-- Pomožno: spodnja in zgornja meja za e^(−y).
pomozno -/
theorem exp_meje (m : ℕ) (y : ℝ) (hy : 0 ≤ y) :
    ∑ k ∈ Finset.range (2 * m), (-y) ^ k / (k ! : ℝ) ≤ Real.exp (-y) ∧
    Real.exp (-y) ≤ ∑ k ∈ Finset.range (2 * m + 1), (-y) ^ k / (k ! : ℝ) := by
  have h1 := taylor (2 * m) y hy
  have h2 := taylor (2 * m + 1) y hy
  rw [pow_succ, pow_mul] at h2
  rw [pow_mul] at h1
  norm_num at h1 h2
  exact ⟨h1, h2⟩

/-- Delna vsota vrste za ∫ e^(−u²/2) od 0 do z. -/
noncomputable def Av (n : ℕ) (z : ℝ) : ℝ := ∑ k ∈ Finset.range n, (-1) ^ k * z ^ (2 * k + 1) / (2 ^ k * (k ! : ℝ) * (2 * k + 1))

/-- Pomožno: integral delne vsote.
pomozno -/
theorem Av_int (n : ℕ) (z : ℝ) :
    ∫ u in (0 : ℝ)..z, ∑ k ∈ Finset.range n, (-(u ^ 2 / 2)) ^ k / (k ! : ℝ) = Av n z := by
  rw [intervalIntegral.integral_finsetSum fun k _ => Continuous.intervalIntegrable (by fun_prop) _ _, Av]
  refine Finset.sum_congr rfl fun k _ => ?_
  have e : ∀ u : ℝ, (-(u ^ 2 / 2)) ^ k / (k ! : ℝ) = ((-1) ^ k / (2 ^ k * (k ! : ℝ))) * u ^ (2 * k) := by
    intro u; rw [neg_pow, div_pow, ← pow_mul]; ring
  simp_rw [e]
  rw [intervalIntegral.integral_const_mul, integral_pow]
  push_cast
  field_simp
  simp

/-- Pomožno: Φ z določenim integralom.
pomozno -/
theorem Fi_int (z : ℝ) : Fi z = 1 / 2 + (√(2 * Real.pi))⁻¹ * ∫ u in (0 : ℝ)..z, Real.exp (-(u ^ 2 / 2)) := by
  have h0 : Fi 0 = 1 / 2 := by have := Fi_sim 0; rw [neg_zero] at this; linarith
  have h1 : Fi z - Fi 0 = ∫ u in (0 : ℝ)..z, fnor 0 1 u :=
    intervalIntegral.integral_Iic_sub_Iic (fnor_int 0 1 one_pos).integrableOn (fnor_int 0 1 one_pos).integrableOn
  have h2 : ∀ u, fnor 0 1 u = (√(2 * Real.pi))⁻¹ * Real.exp (-(u ^ 2 / 2)) := by
    intro u; rw [fnor]; congr 1
    · rw [one_mul, one_div]
    · congr 1; ring
  simp_rw [h2, intervalIntegral.integral_const_mul] at h1
  linarith

/-- Pomožno: meje za Φ(z) iz delnih vsot.
pomozno -/
theorem Fi_meje (m : ℕ) (z lo hi : ℝ) (hz : 0 ≤ z) (hlo : 1 / 2 ≤ lo) (h1 : (lo - 1 / 2) * 2.50662828 < Av (2 * m) z)
    (h2 : Av (2 * m + 1) z < (hi - 1 / 2) * 2.50662827) : lo < Fi z ∧ Fi z < hi := by
  have p1 := Real.pi_gt_d20
  have p2 := Real.pi_lt_d20
  have s1 : 2.50662827 < √(2 * Real.pi) := Real.lt_sqrt_of_sq_lt (by norm_num; linarith)
  have s2 : √(2 * Real.pi) < 2.50662828 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num; linarith
  have c : ∀ n, IntervalIntegrable (fun u : ℝ => ∑ k ∈ Finset.range n, (-(u ^ 2 / 2)) ^ k / (k ! : ℝ)) volume 0 z :=
    fun n => Continuous.intervalIntegrable (by fun_prop) _ _
  have ce : IntervalIntegrable (fun u : ℝ => Real.exp (-(u ^ 2 / 2))) volume 0 z :=
    Continuous.intervalIntegrable (by fun_prop) _ _
  have i1 := intervalIntegral.integral_mono_on hz (c (2 * m)) ce fun u _ => (exp_meje m (u ^ 2 / 2) (by positivity)).1
  have i2 := intervalIntegral.integral_mono_on hz ce (c (2 * m + 1)) fun u _ => (exp_meje m (u ^ 2 / 2) (by positivity)).2
  rw [Av_int] at i1 i2
  rw [Fi_int, inv_mul_eq_div]
  have p : 0 < √(2 * Real.pi) := by linarith
  constructor
  · rw [← sub_lt_iff_lt_add', lt_div_iff₀ p]; nlinarith
  · rw [← lt_sub_iff_add_lt', div_lt_iff₀ p]
    have : 0 ≤ (hi - 1 / 2) := by
      by_contra hc
      have h5 : 0 ≤ Av (2 * m) z := le_trans (by nlinarith) h1.le
      nlinarith
    nlinarith


/-- Pomožno: Φ je naraščajoča.
pomozno -/
theorem Fi_mono (a b : ℝ) (h : a ≤ b) : Fi a ≤ Fi b := by
  rw [Fi, Fi, ← gauss_real 0 1 one_pos, ← gauss_real 0 1 one_pos]
  exact measureReal_mono (Iic_subset_Iic.mpr h)
/-- Zvezna slučajna spremenljivka X z gostoto f. -/
structure Zvezna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (f : ℝ → ℝ) : Prop where
  mera : IsProbabilityMeasure P
  merljiva : Measurable X
  gostota : Measurable f
  nenegativna : ∀ x, 0 ≤ f x
  zakon : P.map X = volume.withDensity fun x => ENNReal.ofReal (f x)

/-- Standardni odklon σ(X) = √D(X). -/
noncomputable def sd {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) : ℝ := √(Var[X; P])

/-- Pomožno: D(X) = E(X²) − E(X)² za spremenljivko s končnim drugim momentom.
pomozno -/
theorem D_rac {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ} (h : MemLp X 2 P) :
    Var[X; P] = ∫ ω, X ω ^ 2 ∂P - (∫ ω, X ω ∂P) ^ 2 := by
  rw [variance_eq_sub h]; rfl

/-- Pomožno: E(g(X)) je integral g·f.
pomozno -/
theorem Zvezna.E {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {f : ℝ → ℝ} (h : Zvezna P X f) (g : ℝ → ℝ)
    (hg : Measurable g) : ∫ ω, g (X ω) ∂P = ∫ x, g x * f x := by
  rw [← integral_map h.merljiva.aemeasurable hg.aestronglyMeasurable, h.zakon,
    integral_withDensity_eq_integral_toReal_smul h.gostota.ennreal_ofReal (by simp)]
  refine integral_congr_ae (ae_of_all _ fun x => ?_)
  simp only [ENNReal.toReal_ofReal (h.nenegativna x), smul_eq_mul, mul_comm]

/-- Pomožno: E(g(X)) obstaja natanko tedaj, ko je g·f integrabilna.
pomozno -/
theorem Zvezna.obstaja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {f : ℝ → ℝ} (h : Zvezna P X f) (g : ℝ → ℝ)
    (hg : Measurable g) : Integrable (fun ω => g (X ω)) P ↔ Integrable fun x => g x * f x := by
  rw [← Function.comp_def, ← integrable_map_measure hg.aestronglyMeasurable h.merljiva.aemeasurable, h.zakon,
    integrable_withDensity_iff_integrable_smul' h.gostota.ennreal_ofReal (by simp)]
  refine integrable_congr (ae_of_all _ fun x => ?_)
  simp only [ENNReal.toReal_ofReal (h.nenegativna x), smul_eq_mul, mul_comm]

/-- Pomožno: disperzija iz gostote.
pomozno -/
theorem Zvezna.D {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {f : ℝ → ℝ} (h : Zvezna P X f)
    (hi : Integrable fun x => x ^ 2 * f x) : MemLp X 2 P ∧ Var[X; P] = (∫ x, x ^ 2 * f x) - (∫ x, x * f x) ^ 2 := by
  have := h.mera
  have h2 : MemLp X 2 P := (memLp_two_iff_integrable_sq h.merljiva.aestronglyMeasurable).mpr
    ((h.obstaja (fun x => x ^ 2) (by fun_prop)).mpr hi)
  exact ⟨h2, by rw [D_rac h2, h.E (fun x => x ^ 2) (by fun_prop), h.E (fun x => x) measurable_id]⟩

/-- Pomožno: priča za zvezno porazdelitev je mera z gostoto f.
pomozno -/
theorem zZ (f : ℝ → ℝ) (hm : Measurable f) (h0 : ∀ x, 0 ≤ f x) (h1 : ∫ x, f x = 1) :
    Zvezna (volume.withDensity fun x => ENNReal.ofReal (f x)) (fun x => x) f := by
  refine ⟨⟨?_⟩, measurable_id, hm, h0, Measure.map_id⟩
  have hi : Integrable f := by by_contra h; rw [integral_undef h] at h1; exact zero_ne_one h1
  rw [withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ, ← ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ h0),
    h1, ENNReal.ofReal_one]

/-- Mera na {1, …, n} z verjetnostmi p_i, za zglede izpolnljivosti. -/
noncomputable def mD {n : ℕ} (p : Fin n → ℝ) : Measure (Fin n) := ∑ i, ENNReal.ofReal (p i) • Measure.dirac i

/-- Pomožno: računanje z gostoto, ki je zvezna na [a, b] in 0 drugod.
pomozno -/
theorem odsek (a b : ℝ) (hab : a ≤ b) (g k : ℝ → ℝ) (hg : Continuous g) (hk : Continuous k) :
    ∫ x, g x * (if a ≤ x ∧ x ≤ b then k x else 0) = ∫ x in a..b, g x * k x ∧
    Integrable fun x => g x * (if a ≤ x ∧ x ≤ b then k x else 0) := by
  have e : (fun x => g x * (if a ≤ x ∧ x ≤ b then k x else 0)) = (Icc a b).indicator fun x => g x * k x := by
    ext x
    by_cases h : a ≤ x ∧ x ≤ b
    · rw [ite_eq_left h, Set.indicator_of_mem (show x ∈ Icc a b from h)]
    · rw [ite_eq_right h, Set.indicator_of_notMem (show x ∉ Icc a b from h), mul_zero]
  rw [e]
  refine ⟨?_, ?_⟩
  · rw [integral_indicator measurableSet_Icc, integral_Icc_eq_integral_Ioc, intervalIntegral.integral_of_le hab]
  · exact (integrable_indicator_iff measurableSet_Icc).mpr (hg.mul hk).continuousOn.integrableOn_Icc

/-- Gostota enakomerne porazdelitve na [a, b]. -/
noncomputable def fen (a b x : ℝ) : ℝ := if a ≤ x ∧ x ≤ b then 1 / (b - a) else 0

/-- Gostota eksponentne porazdelitve s parametrom l (= λ). -/
noncomputable def fexp (l x : ℝ) : ℝ := if 0 ≤ x then l * Real.exp (-(l * x)) else 0

/-- Cauchyjeva gostota. -/
noncomputable def fcau (x : ℝ) : ℝ := 1 / (Real.pi * (1 + x ^ 2))

/-- Pomožno: x^n e^(−λx) gre proti 0.
pomozno -/
theorem exp_lim (l : ℝ) (hl : 0 < l) (n : ℕ) : Tendsto (fun x : ℝ => x ^ n * Real.exp (-(l * x))) atTop (𝓝 0) := by
  have h := ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero n).comp (tendsto_id.const_mul_atTop hl)).const_mul ((l ^ n)⁻¹)
  rw [mul_zero] at h
  refine h.congr fun x => ?_
  have : l ^ n ≠ 0 := by positivity
  simp only [Function.comp_apply, id, mul_pow]
  field_simp

/-- Pomožno: x^n e^(−λx) je integrabilna na (0, ∞).
pomozno -/
theorem exp_int (l : ℝ) (hl : 0 < l) (n : ℕ) : IntegrableOn (fun x : ℝ => x ^ n * Real.exp (-(l * x))) (Ioi 0) := by
  have h := integrableOn_rpow_mul_exp_neg_mul_rpow (p := 1) (s := n) (b := l)
    (by have : (0 : ℝ) ≤ n := n.cast_nonneg
        linarith) one_pos hl
  refine h.congr_fun (fun x _ => ?_) measurableSet_Ioi
  simp only [Real.rpow_natCast, Real.rpow_one, neg_mul]

/-- Pomožno: integracija po delih, λ∫x^(n+1) e^(−λx) = (n + 1)∫x^n e^(−λx).
pomozno -/
theorem exp_delno (l : ℝ) (hl : 0 < l) (n : ℕ) : ∫ x in Ioi (0 : ℝ), x ^ (n + 1) * (l * Real.exp (-(l * x))) =
    (n + 1) * ∫ x in Ioi (0 : ℝ), x ^ n * Real.exp (-(l * x)) := by
  have hd : ∀ x ∈ Ici (0 : ℝ), HasDerivAt (fun x : ℝ => -(x ^ (n + 1) * Real.exp (-(l * x))))
      (x ^ (n + 1) * (l * Real.exp (-(l * x))) - (n + 1) * (x ^ n * Real.exp (-(l * x)))) x := by
    intro x _
    have h1 := (hasDerivAt_pow (n + 1) x).fun_mul (((hasDerivAt_id' x).const_mul l).fun_neg.exp)
    refine h1.fun_neg.congr_deriv ?_
    simp only [Nat.add_sub_cancel]; push_cast; ring
  have i1 : IntegrableOn (fun x : ℝ => x ^ (n + 1) * (l * Real.exp (-(l * x)))) (Ioi 0) :=
    IntegrableOn.congr_fun ((exp_int l hl (n + 1)).const_mul l) (fun x _ => by ring) measurableSet_Ioi
  have i2 : IntegrableOn (fun x : ℝ => (n + 1) * (x ^ n * Real.exp (-(l * x)))) (Ioi 0) := (exp_int l hl n).const_mul _
  have h := integral_Ioi_of_hasDerivAt_of_tendsto' hd (i1.sub i2) (by simpa using (exp_lim l hl (n + 1)).neg)
  rw [integral_sub i1 i2, integral_const_mul] at h
  simp at h
  linarith

/-- Pomožno: ∫ e^(−λx) = 1/λ.
pomozno -/
theorem exp_nic (l : ℝ) (hl : 0 < l) : ∫ x in Ioi (0 : ℝ), Real.exp (-(l * x)) = 1 / l := by
  have hd : ∀ x ∈ Ici (0 : ℝ), HasDerivAt (fun x : ℝ => -(1 / l) * Real.exp (-(l * x))) (Real.exp (-(l * x))) x := by
    intro x _
    refine ((((hasDerivAt_id' x).const_mul l).fun_neg.exp).const_mul (-(1 / l))).congr_deriv ?_
    field_simp
  have h := integral_Ioi_of_hasDerivAt_of_tendsto' hd (by simpa using exp_int l hl 0)
    (by simpa using (exp_lim l hl 0).const_mul (-(1 / l)))
  rw [h]; simp

/-- Pomožno: integral z eksponentno gostoto.
pomozno -/
theorem fexp_E (l : ℝ) (g : ℝ → ℝ) : (fun x => g x * fexp l x) = (Ici 0).indicator (fun x => g x * (l * Real.exp (-(l * x)))) ∧
    ∫ x, g x * fexp l x = ∫ x in Ioi (0 : ℝ), g x * (l * Real.exp (-(l * x))) := by
  have e : (fun x => g x * fexp l x) = (Ici 0).indicator (fun x => g x * (l * Real.exp (-(l * x)))) := by
    ext x
    by_cases h : 0 ≤ x
    · rw [fexp, ite_eq_left h, Set.indicator_of_mem (show x ∈ Ici 0 from h)]
    · rw [fexp, ite_eq_right h, Set.indicator_of_notMem (show x ∉ Ici 0 from h), mul_zero]
  exact ⟨e, by rw [e, integral_indicator measurableSet_Ici, integral_Ici_eq_integral_Ioi]⟩

/-- Pomožno: x^n krat eksponentna gostota je integrabilna.
pomozno -/
theorem fexp_int (l : ℝ) (hl : 0 < l) (n : ℕ) : Integrable fun x => x ^ n * fexp l x := by
  rw [(fexp_E l fun x => x ^ n).1, integrable_indicator_iff measurableSet_Ici, integrableOn_Ici_iff_integrableOn_Ioi]
  exact IntegrableOn.congr_fun ((exp_int l hl n).const_mul l) (fun x _ => by ring) measurableSet_Ioi

/-- Pomožno: priča za eksponentno porazdelitev.
pomozno -/
theorem zExp (l : ℝ) (hl : 0 < l) : Zvezna (volume.withDensity fun x => ENNReal.ofReal (fexp l x)) (fun x => x) (fexp l) := by
  refine zZ _ ?_ (fun x => by unfold fexp; split_ifs <;> positivity) ?_
  · exact Measurable.ite measurableSet_Ici (by fun_prop) measurable_const
  · have := (fexp_E l fun _ => 1).2
    simp only [one_mul] at this
    rw [this, integral_const_mul, exp_nic l hl]; field_simp

/-- Pomožno: E in D eksponentne porazdelitve.
pomozno -/
theorem exp_ED {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {l : ℝ} (hl : 0 < l) (h : Zvezna P X (fexp l)) :
    ∫ ω, X ω ∂P = 1 / l ∧ ∫ ω, X ω ^ 2 ∂P = 2 / l ^ 2 ∧ Var[X; P] = 1 / l ^ 2 := by
  have a : ∫ x in Ioi (0 : ℝ), x * (l * Real.exp (-(l * x))) = 1 / l := by
    have := exp_delno l hl 0
    simp only [zero_add, pow_one, pow_zero, one_mul, Nat.cast_zero] at this
    rw [this, exp_nic l hl]
  have b : ∫ x in Ioi (0 : ℝ), x ^ 2 * (l * Real.exp (-(l * x))) = 2 / l ^ 2 := by
    have := exp_delno l hl 1
    simp only [pow_one, Nat.cast_one] at this
    have c : ∫ x in Ioi (0 : ℝ), x * (l * Real.exp (-(l * x))) = l * ∫ x in Ioi (0 : ℝ), x * Real.exp (-(l * x)) := by
      rw [← integral_const_mul]; congr 1; ext x; ring
    have d : ∫ x in Ioi (0 : ℝ), x * Real.exp (-(l * x)) = 1 / l ^ 2 := by
      rw [c] at a; field_simp at a ⊢; linarith
    rw [show (2 : ℕ) = 1 + 1 from rfl, this, d]; ring
  have e1 : ∫ ω, X ω ∂P = 1 / l := by
    rw [h.E (fun x => x) measurable_id, (fexp_E l fun x => x).2, a]
  have e2 : ∫ ω, X ω ^ 2 ∂P = 2 / l ^ 2 := by
    rw [h.E (fun x => x ^ 2) (by fun_prop), (fexp_E l fun x => x ^ 2).2, b]
  have := h.mera
  refine ⟨e1, e2, ?_⟩
  rw [D_rac (h.D (fexp_int l hl 2)).1, e1, e2]; ring

/-- Pomožno: priča za enakomerno porazdelitev.
pomozno -/
theorem zEn (a b : ℝ) (hab : a < b) : Zvezna (volume.withDensity fun x => ENNReal.ofReal (fen a b x)) (fun x => x) (fen a b) := by
  have : 0 < b - a := sub_pos.mpr hab
  refine zZ _ ?_ (fun x => by unfold fen; split_ifs <;> positivity) ?_
  · exact Measurable.ite measurableSet_Icc measurable_const measurable_const
  · have := (odsek a b hab.le (fun _ => 1) (fun _ => 1 / (b - a)) (by fun_prop) (by fun_prop)).1
    simp only [one_mul] at this
    unfold fen
    rw [this, intervalIntegral.integral_const, smul_eq_mul]; field_simp

/-- Pomožno: iz Σ (k-ta Poissonova verjetnost) = 1 sledijo E(X) = λ, E(X²) = λ² + λ.
pomozno -/
theorem poisson_vsoti (r : ℝ≥0) : HasSum (fun n : ℕ => Real.exp (-r) * r ^ n / (n ! : ℝ) * n) r ∧
    HasSum (fun n : ℕ => Real.exp (-r) * r ^ n / (n ! : ℝ) * (n : ℝ) ^ 2) (r ^ 2 + r) := by
  have h0 := hasSum_one_poissonMeasure r
  have h1 : HasSum (fun n : ℕ => Real.exp (-r) * r ^ n / (n ! : ℝ) * n) r := by
    rw [← hasSum_nat_add_iff' 1]
    have h2 := h0.mul_left (r : ℝ)
    simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero, mul_zero, sub_zero]
    rw [mul_one] at h2
    refine h2.congr_fun fun n => ?_
    rw [Nat.factorial_succ]; push_cast
    have : (n ! : ℝ) ≠ 0 := by positivity
    field_simp
    ring
  refine ⟨h1, ?_⟩
  rw [← hasSum_nat_add_iff' 1]
  have h2 := (h1.mul_left (r : ℝ)).add (h0.mul_left (r : ℝ))
  simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero]
  rw [mul_one, ← pow_two] at h2
  convert h2 using 1
  · ext n
    rw [Nat.factorial_succ]; push_cast
    have : (n ! : ℝ) ≠ 0 := by positivity
    field_simp
    ring
  · ring

/-- Pomožno: meje za kvadratni koren.
pomozno -/
theorem koren (a lo hi : ℝ) (h0 : 0 ≤ lo) (h1 : 0 < hi) (h2 : lo ^ 2 < a) (h3 : a < hi ^ 2) : lo < √a ∧ √a < hi :=
  ⟨(Real.lt_sqrt h0).mpr h2, (Real.sqrt_lt' h1).mpr h3⟩

/-- Pomožno: priča za Cauchyjevo porazdelitev.
pomozno -/
theorem zCau : Zvezna (volume.withDensity fun x => ENNReal.ofReal (fcau x)) (fun x => x) fcau := by
  have p := Real.pi_pos
  refine zZ _ (by unfold fcau; fun_prop) (fun x => by unfold fcau; positivity) ?_
  have : ∀ x : ℝ, fcau x = Real.pi⁻¹ * (1 + x ^ 2)⁻¹ := fun x => by rw [fcau, one_div, mul_inv]
  simp_rw [this]
  rw [integral_const_mul, integral_univ_inv_one_add_sq]; field_simp

/-- Pomožno: E in D enakomerne porazdelitve.
pomozno -/
theorem en_ED {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (a b : ℝ) (hab : a < b)
    (h : Zvezna P X (fen a b)) : ∫ ω, X ω ∂P = (a + b) / 2 ∧ Var[X; P] = (b - a) ^ 2 / 12 := by
  have h0 : b - a ≠ 0 := (sub_pos.mpr hab).ne'
  have o1 := odsek a b hab.le (fun x => x) (fun _ => 1 / (b - a)) (by fun_prop) (by fun_prop)
  have o2 := odsek a b hab.le (fun x => x ^ 2) (fun _ => 1 / (b - a)) (by fun_prop) (by fun_prop)
  rw [intervalIntegral.integral_mul_const, integral_id] at o1
  rw [intervalIntegral.integral_mul_const, integral_pow] at o2
  constructor
  · rw [h.E (fun x => x) measurable_id]; unfold fen; rw [o1.1]; field_simp; ring
  · rw [(h.D (by unfold fen; exact o2.2)).2]; unfold fen; rw [o1.1, o2.1]; push_cast; field_simp; ring

/-- Pomožno: E in D Poissonove porazdelitve.
pomozno -/
theorem poi_ED {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℕ) (r : ℝ≥0) (h : HasLaw X (poissonMeasure r) P) :
    (∀ k, P.real {ω | X ω = k} = r ^ k / k ! * Real.exp (-r)) ∧ ∫ ω, (X ω : ℝ) ∂P = r ∧ Var[fun ω => (X ω : ℝ); P] = r ∧
    MemLp (fun ω => (X ω : ℝ)) 2 P := by
  have hP : IsProbabilityMeasure P := h.isProbabilityMeasure
  obtain ⟨s1, s2⟩ := poisson_vsoti r
  have m : ∀ g : ℕ → ℝ, ∫ ω, g (X ω) ∂P = ∑' n : ℕ, (Real.exp (-r) * r ^ n / (n ! : ℝ)) * g n := by
    intro g
    rw [← integral_map h.aemeasurable Measurable.of_discrete.aestronglyMeasurable, h.map_eq, integral_poissonMeasure]
    simp only [smul_eq_mul]
  have e1 : ∫ ω, (X ω : ℝ) ∂P = r := by rw [m fun n => (n : ℝ)]; exact s1.tsum_eq
  have e2 : ∫ ω, (X ω : ℝ) ^ 2 ∂P = r ^ 2 + r := by rw [m fun n => (n : ℝ) ^ 2]; exact s2.tsum_eq
  have a : AEMeasurable (fun ω => (X ω : ℝ)) P := (Measurable.of_discrete (f := fun n : ℕ => (n : ℝ))).comp_aemeasurable h.aemeasurable
  have l : MemLp (fun ω => (X ω : ℝ)) 2 P := by
    rw [memLp_two_iff_integrable_sq a.aestronglyMeasurable]
    have i : Integrable (fun n : ℕ => (n : ℝ) ^ 2) (poissonMeasure r) := by
      rw [integrable_poissonMeasure_iff]; simpa using s2.summable
    rw [← h.map_eq] at i
    exact i.comp_aemeasurable h.aemeasurable
  refine ⟨fun k => ?_, e1, by rw [D_rac l, e1, e2]; ring, l⟩
  have h1 := h.measureReal_eq (p := fun n => n = k) (measurableSet_singleton k)
  rw [h1]
  exact (poissonMeasure_real_singleton r k).trans (by ring)

/-- Pomožno: Φ je zvezna.
pomozno -/
theorem Fi_zv : Continuous Fi := by
  have h : Fi = fun z => 1 / 2 + (√(2 * Real.pi))⁻¹ * ∫ u in (0 : ℝ)..z, Real.exp (-(u ^ 2 / 2)) := funext Fi_int
  rw [h]
  exact continuous_const.add (continuous_const.mul
    (intervalIntegral.continuous_primitive (fun a b => Continuous.intervalIntegrable (by fun_prop) a b) 0))

/-- Pomožno: Φ(0) = 1/2.
pomozno -/
theorem Fi_0 : Fi 0 = 1 / 2 := by have := Fi_sim 0; rw [neg_zero] at this; linarith

/-- Pomožno: va 1 = 1.
pomozno -/
theorem va_1 : va 1 = 1 := by ext; change (1 : ℝ) ^ 2 = 1; norm_num

/-- Pomožno: verjetnosti standardne normalne porazdelitve s Φ.
pomozno -/
theorem gauss_Fi (z : ℝ) : (gaussianReal 0 1).real (Iic z) = Fi z ∧ (gaussianReal 0 1).real (Ioi z) = 1 - Fi z ∧
    (0 ≤ z → (gaussianReal 0 1).real (Ioo (-z) z) = 2 * Fi z - 1 ∧ (gaussianReal 0 1).real (Icc (-z) z) = 2 * Fi z - 1) := by
  have h : ∀ x, (gaussianReal 0 1).real (Iic x) = Fi x := fun x => by rw [← va_1, gauss_real 0 1 one_pos]; rfl
  have := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero
  refine ⟨h z, by rw [← h z, ← probReal_compl_eq_one_sub measurableSet_Iic, compl_Iic], fun hz => ?_⟩
  have h1 : (gaussianReal 0 1).real (Ioc (-z) z) = 2 * Fi z - 1 := by
    rw [← Iic_sdiff_Iic, measureReal_sdiff (Iic_subset_Iic.mpr (by linarith)) measurableSet_Iic, h, h, Fi_sim]; ring
  exact ⟨by rw [← h1]; exact measureReal_congr Ioo_ae_eq_Ioc, by rw [← h1]; exact measureReal_congr Ioc_ae_eq_Icc.symm⟩

/-- Pomožno: E, D in drugi moment vsote.
pomozno -/
theorem Zap.vsota {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {μ v : ℝ}
    (h : Zap P X μ v) (n : ℕ) : MemLp (S X n) 2 P ∧ ∫ ω, S X n ω ∂P = n * μ ∧ Var[S X n; P] = n * v := by
  have e : S X n = ∑ k ∈ Finset.range n, X k := by ext ω; rw [S, Finset.sum_apply]
  refine ⟨by unfold S; exact memLp_finsetSum _ fun i _ => h.kvadrat i, ?_, ?_⟩
  · unfold S
    rw [integral_finsetSum _ fun i _ => (h.kvadrat i).integrable one_le_two, Finset.sum_congr rfl fun i _ => h.pricakovana i]
    simp
  · rw [e, IndepFun.variance_sum (fun i _ => h.kvadrat i) fun i _ j _ hij => h.neodvisne.indepFun hij,
      Finset.sum_congr rfl fun i _ => h.disperzija i]
    simp

/-- Pomožno: E, D in drugi moment povprečja.
pomozno -/
theorem Zap.povp {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {μ v : ℝ}
    (h : Zap P X μ v) (n : ℕ) (hn : 0 < n) :
    MemLp (pov X n) 2 P ∧ ∫ ω, pov X n ω ∂P = μ ∧ Var[pov X n; P] = v / n := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  obtain ⟨a, b, c⟩ := h.vsota n
  have e : pov X n = fun ω => (n : ℝ)⁻¹ * S X n ω := by ext ω; rw [pov]; ring
  refine ⟨by rw [e]; exact a.const_mul _, ?_, ?_⟩
  · rw [e, integral_const_mul, b]; field_simp
  · rw [e, variance_const_mul, c]; field_simp

/-- Pomožno: neenakost Čebiševa.
pomozno -/
theorem ceb {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {Y : Ω → ℝ} (hY : MemLp Y 2 P) {ε : ℝ}
    (hε : 0 < ε) : P.real {ω | ε ≤ |Y ω - ∫ x, Y x ∂P|} ≤ Var[Y; P] / ε ^ 2 := by
  have h := meas_ge_le_variance_div_sq hY hε
  exact ENNReal.toReal_le_of_le_ofReal (div_nonneg (variance_nonneg _ _) (sq_nonneg _)) h

/-- Pomožno: Čebišev za povprečje.
pomozno -/
theorem Zap.ceb {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {μ v : ℝ}
    (h : Zap P X μ v) (n : ℕ) (hn : 0 < n) {ε : ℝ} (hε : 0 < ε) :
    P.real {ω | ε ≤ |pov X n ω - μ|} ≤ v / (n * ε ^ 2) := by
  have h1 := LimitniIzreki.ceb (h.povp n hn).1 hε
  rw [(h.povp n hn).2.1, (h.povp n hn).2.2, div_div] at h1
  exact h1

/-- Pomožno: iz dokaza šibkega zakona.
pomozno -/
theorem Zap.zvs {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {μ v : ℝ}
    (h : Zap P X μ v) {ε : ℝ} (hε : 0 < ε) : Tendsto (fun n => P.real {ω | ε ≤ |pov X n ω - μ|}) atTop (𝓝 0) := by
  have h1 : Tendsto (fun n : ℕ => v / (n * ε ^ 2)) atTop (𝓝 0) := by
    refine (tendsto_const_div_atTop_nhds_zero_nat (v / ε ^ 2)).congr fun n => ?_
    rw [div_div, mul_comm]
  refine squeeze_zero' (Eventually.of_forall fun _ => measureReal_nonneg) ?_ h1
  filter_upwards [eventually_gt_atTop 0] with n hn
  exact h.ceb n hn hε

/-- Pomožno: standardizirana vsota.
pomozno -/
theorem stand {Ω : Type*} (X : ℕ → Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ) (n : ℕ) (ω : Ω) :
    (S X n ω - n * μ) / (σ * √n) = (√n)⁻¹ * ∑ k ∈ Finset.range n, (X k ω - μ) / σ := by
  rw [← Finset.sum_div, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, S]
  field_simp

/-- Pomožno: centralni limitni izrek za množice z robom ničelne verjetnosti.
pomozno -/
theorem Enake.cli {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {μ σ : ℝ}
    (h : Enake P X μ (σ ^ 2)) (hσ : 0 < σ) (E : Set ℝ) (hE : MeasurableSet E) (hr : (gaussianReal 0 1) (frontier E) = 0) :
    Tendsto (fun n => P.real {ω | (S X n ω - n * μ) / (σ * √n) ∈ E}) atTop (𝓝 ((gaussianReal 0 1).real E)) := by
  have m0 := h.zap.kvadrat 0
  have mg : Measurable fun x : ℝ => (x - μ) / σ := by fun_prop
  have h1 := tendstoInDistribution_inv_sqrt_mul_sum (P := P) (X := fun k ω => (X k ω - μ) / σ) (Y := id)
    (P' := gaussianReal 0 1) HasLaw.id
    (by rw [integral_div, integral_sub (m0.integrable one_le_two) (integrable_const _), h.zap.pricakovana 0]; simp)
    (by
      have h2 := variance_eq_integral m0.aemeasurable
      rw [h.zap.disperzija 0, h.zap.pricakovana 0] at h2
      simp only [Pi.pow_apply, div_pow]
      rw [integral_div, ← h2, div_self (by positivity)])
    (h.zap.neodvisne.comp (fun _ x => (x - μ) / σ) fun _ => mg) fun i => (h.enake i).comp mg
  have h3 := ProbabilityMeasure.tendsto_measure_of_null_frontier_of_tendsto' h1.tendsto (E := E)
    (by simpa using hr)
  simp only [ProbabilityMeasure.coe_mk, Measure.map_id] at h3
  have h4 := (ENNReal.tendsto_toReal (measure_ne_top (gaussianReal 0 1) E)).comp h3
  refine h4.congr fun n => ?_
  simp only [Function.comp_apply]
  rw [Measure.map_apply_of_aemeasurable (h1.forall_aemeasurable n) hE, Measure.real]
  congr 2; ext ω
  simp only [mem_preimage, mem_ofPred_eq, stand X μ σ hσ]

/-- Pomožno: CLI za poltrake in intervale.
pomozno -/
theorem Enake.cli_Fi {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {μ σ : ℝ}
    (h : Enake P X μ (σ ^ 2)) (hσ : 0 < σ) (z : ℝ) :
    Tendsto (fun n => P.real {ω | (S X n ω - n * μ) / (σ * √n) ≤ z}) atTop (𝓝 (Fi z)) ∧
    Tendsto (fun n => P.real {ω | z < (S X n ω - n * μ) / (σ * √n)}) atTop (𝓝 (1 - Fi z)) ∧
    (0 < z → Tendsto (fun n => P.real {ω | |(S X n ω - n * μ) / (σ * √n)| < z}) atTop (𝓝 (2 * Fi z - 1)) ∧
      Tendsto (fun n => P.real {ω | |(S X n ω - n * μ) / (σ * √n)| ≤ z}) atTop (𝓝 (2 * Fi z - 1))) := by
  have := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero
  obtain ⟨g1, g2, g3⟩ := gauss_Fi z
  refine ⟨?_, ?_, fun hz => ⟨?_, ?_⟩⟩
  · rw [← g1]; exact h.cli hσ (Iic z) measurableSet_Iic (by rw [frontier_Iic]; exact measure_singleton z)
  · rw [← g2]; exact h.cli hσ (Ioi z) measurableSet_Ioi (by rw [frontier_Ioi]; exact measure_singleton z)
  · rw [← (g3 hz.le).1]
    simp_rw [abs_lt]
    exact h.cli hσ (Ioo (-z) z) measurableSet_Ioo (by rw [frontier_Ioo (by linarith)]; exact (Set.toFinite _).measure_zero _)
  · rw [← (g3 hz.le).2]
    simp_rw [abs_le]
    exact h.cli hσ (Icc (-z) z) measurableSet_Icc (by rw [frontier_Icc (by linarith)]; exact (Set.toFinite _).measure_zero _)

/-- Mera neskončnega zaporedja neodvisnih ponovitev poskusa ν, za zglede izpolnljivosti. -/
noncomputable def mI {α : Type*} [MeasurableSpace α] (ν : Measure α) : Measure (ℕ → α) := Measure.infinitePi fun _ => ν
instance {α : Type*} [MeasurableSpace α] (ν : Measure α) [IsProbabilityMeasure ν] : IsProbabilityMeasure (mI ν) := by
  unfold mI; infer_instance

/-- Pomožno: priča za neodvisne in enako porazdeljene spremenljivke.
pomozno -/
theorem zI {α : Type*} [MeasurableSpace α] (ν : Measure α) [IsProbabilityMeasure ν] (x : α → ℝ) (hx : Measurable x)
    (h2 : MemLp x 2 ν) (μ v : ℝ) (hμ : ∫ a, x a ∂ν = μ) (hv : Var[x; ν] = v) : Enake (mI ν) (fun i ω => x (ω i)) μ v := by
  have hp : ∀ i : ℕ, MeasurePreserving (fun ω : ℕ → α => ω i) (mI ν) ν := fun i =>
    measurePreserving_eval_infinitePi (fun _ => ν) i
  have hc : ∀ i : ℕ, MeasurePreserving (fun ω : ℕ → α => x (ω i)) (mI ν) (ν.map x) := fun i =>
    (hx.measurePreserving ν).comp (hp i)
  refine ⟨⟨iIndepFun_infinitePi (X := fun _ => x) fun _ => hx, fun i => h2.comp_measurePreserving (hp i), fun i => ?_, fun i => ?_⟩,
    fun i => ⟨(hc i).measurable.aemeasurable, (hc 0).measurable.aemeasurable, by rw [(hc i).map_eq, (hc 0).map_eq]⟩⟩
  · have h := integral_map (μ := mI ν) (hp i).measurable.aemeasurable (f := x) hx.aestronglyMeasurable
    rw [(hp i).map_eq] at h
    exact h.symm.trans hμ
  · rw [← hv]; exact (hp i).variance_fun_comp hx.aemeasurable

/-- Pomožno: priča z normalno porazdeljenimi členi N(μ, σ).
pomozno -/
theorem zN (μ σ : ℝ) : Enake (mI (gaussianReal 0 1)) (fun i ω => σ * ω i + μ) μ (σ ^ 2) := by
  have h : MemLp (fun x : ℝ => x) 2 (gaussianReal 0 1) := memLp_id_gaussianReal' 2 (by norm_num)
  refine zI (gaussianReal 0 1) (fun x => σ * x + μ) (by fun_prop) ((h.const_mul σ).add (memLp_const μ)) μ _ ?_ ?_
  · rw [integral_add ((h.integrable one_le_two).const_mul σ) (integrable_const _), integral_const_mul, integral_id_gaussianReal]
    simp
  · rw [variance_add_const (h.const_mul σ).aestronglyMeasurable, variance_const_mul, variance_fun_id_gaussianReal]; simp

/-- Mera kovanca: 0 in 1 z verjetnostma 1/2. -/
noncomputable def mK : Measure (Fin 2) := (2 : ENNReal)⁻¹ • Measure.dirac 0 + (2 : ENNReal)⁻¹ • Measure.dirac 1
instance : IsProbabilityMeasure mK := ⟨by simp [mK, ENNReal.inv_two_add_inv_two]⟩

/-- Pomožno: priča za Bernoullijeve poskuse s p = 1/2.
pomozno -/
theorem zB : Ber (mI mK) (fun i ω => (![0, 1] : Fin 2 → ℝ) (ω i)) (1 / 2) := by
  have hx : Measurable (![0, 1] : Fin 2 → ℝ) := measurable_of_finite _
  refine ⟨iIndepFun_infinitePi (X := fun _ => (![0, 1] : Fin 2 → ℝ)) fun _ => hx, fun i => hx.comp (measurable_pi_apply i),
    fun i ω => ?_, fun i => ?_⟩
  · generalize ω i = a; fin_cases a <;> simp
  · have hp : MeasurePreserving (fun ω : ℕ → Fin 2 => ω i) (mI mK) mK := measurePreserving_eval_infinitePi (fun _ => mK) i
    have h := hp.measureReal_preimage (s := {a | (![0, 1] : Fin 2 → ℝ) a = 1}) (Set.toFinite _).measurableSet.nullMeasurableSet
    refine h.trans ?_
    have e : {a | (![0, 1] : Fin 2 → ℝ) a = 1} = {1} := by ext a; fin_cases a <;> simp
    rw [e, Measure.real, mK]; simp

/-- Pomožno: Bernoullijevi poskusi so zaporedje z μ = p in σ² = p(1 − p); so tudi enako porazdeljeni.
pomozno -/
theorem Ber.zap {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {p : ℝ}
    (h : Ber P X p) : Enake P X p (p * (1 - p)) := by
  have hm : ∀ i, MeasurableSet {ω | X i ω = 1} := fun i => h.merljive i (measurableSet_singleton 1)
  have e : ∀ i, X i = {ω | X i ω = 1}.indicator 1 := by
    intro i; ext ω
    rcases h.vrednosti i ω with a | a
    · rw [Set.indicator_of_notMem (show ω ∉ {ω | X i ω = 1} by simp [a]), a]
    · rw [Set.indicator_of_mem (show ω ∈ {ω | X i ω = 1} from a), a]; rfl
  have l : ∀ i, MemLp (X i) 2 P := by
    intro i; rw [e i]; exact (memLp_const (1 : ℝ)).indicator (hm i).nullMeasurableSet
  have m : ∀ i, ∫ ω, X i ω ∂P = p := by
    intro i
    rw [← h.uspeh i, ← integral_indicator_one (hm i)]; exact congrArg (fun f => ∫ ω, f ω ∂P) (e i)
  refine ⟨⟨h.neodvisne, l, m, fun i => ?_⟩, fun i => ⟨(h.merljive i).aemeasurable, (h.merljive 0).aemeasurable, ?_⟩⟩
  · have q : ∀ ω, X i ω ^ 2 = X i ω := fun ω => by rcases h.vrednosti i ω with a | a <;> rw [a] <;> norm_num
    rw [D_rac (l i)]; simp_rw [q]; rw [m i]; ring
  · ext A hA
    rw [Measure.map_apply (h.merljive i) hA, Measure.map_apply (h.merljive 0) hA]
    have c : ∀ j, P (X j ⁻¹' A) = (open Classical in if (1 : ℝ) ∈ A then P {ω | X j ω = 1} else 0) +
        (open Classical in if (0 : ℝ) ∈ A then P {ω | X j ω = 1}ᶜ else 0) := by
      intro j
      classical
      rw [← measure_inter_add_sdiff (X j ⁻¹' A) (hm j)]
      congr 1
      · split_ifs with q
        · congr 1; ext ω; simp only [mem_inter_iff, mem_preimage, mem_ofPred_eq]
          exact ⟨fun a => a.2, fun a => ⟨by rw [a]; exact q, a⟩⟩
        · convert measure_empty (μ := P); ext ω; simp only [mem_inter_iff, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
          exact fun a => q (by rw [← a.2]; exact a.1)
      · have z : ∀ ω, ¬ X j ω = 1 → X j ω = 0 := fun ω a => (h.vrednosti j ω).resolve_right a
        split_ifs with q
        · congr 1; ext ω; simp only [Set.mem_sdiff, mem_preimage, mem_ofPred_eq, mem_compl_iff]
          exact ⟨fun a => a.2, fun a => ⟨by rw [z ω a]; exact q, a⟩⟩
        · convert measure_empty (μ := P); ext ω; simp only [Set.mem_sdiff, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
          exact fun a => q (by rw [← z ω a.2]; exact a.1)
    have u : ∀ j, P {ω | X j ω = 1} = P {ω | X 0 ω = 1} := by
      intro j
      have := (h.uspeh j).trans (h.uspeh 0).symm
      exact (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _) (measure_ne_top _ _)).mp this
    rw [c i, c 0, measure_compl (hm i) (measure_ne_top _ _), measure_compl (hm 0) (measure_ne_top _ _), u i]

/-- Pomožno: tabela Φ.
pomozno -/
theorem Fi_tab : (0.88296 < Fi 1.19 ∧ Fi 1.19 < 0.88302) ∧ (0.93318 < Fi 1.5 ∧ Fi 1.5 < 0.9332) ∧
    (0.975 < Fi 1.96 ∧ Fi 1.96 < 0.97501) ∧ (0.97724 < Fi 2 ∧ Fi 2 < 0.97724995) := by
  refine ⟨Fi_meje 7 _ _ _ ?_ ?_ ?_ ?_, Fi_meje 9 _ _ _ ?_ ?_ ?_ ?_, Fi_meje 10 _ _ _ ?_ ?_ ?_ ?_,
    Fi_meje 11 _ _ _ ?_ ?_ ?_ ?_⟩ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]

/-- Pomožno: tabela Φ za nalogo z detektorjem sevanja.
pomozno – orodje za več trditev -/
theorem Fi_tab2 : (0.98996 < Fi 2.326 ∧ Fi 2.326 < 0.99) ∧ (0.94999 < Fi 1.645 ∧ Fi 1.645 < 0.95002) ∧
    (0.54775 < Fi 0.12 ∧ Fi 0.12 < 0.54777) ∧ Fi 2.325 < 0.98998 ∧ 0.991 < Fi 2.375 ∧
    (0.5468 < Fi 0.1178 ∧ Fi 0.1179 < 0.547) := by
  have a := Fi_meje 13 2.326 0.98996 0.99 (by norm_num) (by norm_num) (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
    (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
  have b := Fi_meje 9 1.645 0.94999 0.95002 (by norm_num) (by norm_num) (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
    (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
  have c := Fi_meje 2 0.12 0.54775 0.54777 (by norm_num) (by norm_num) (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
    (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
  have d := Fi_meje 13 2.325 0.9899 0.98998 (by norm_num) (by norm_num) (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
    (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
  have e := Fi_meje 13 2.375 0.991 0.992 (by norm_num) (by norm_num) (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
    (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
  have f := Fi_meje 2 0.1178 0.5468 0.547 (by norm_num) (by norm_num) (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
    (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
  have g := Fi_meje 2 0.1179 0.5468 0.547 (by norm_num) (by norm_num) (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
    (by norm_num [Av, Finset.sum_range_succ, Nat.factorial])
  exact ⟨a, b, c, d.2, e.1, by linarith [f.1, f.2], g.2⟩

/-- Pomožno: korenski zapisi.
pomozno -/
theorem koreni : √(100 : ℝ) = 10 ∧ √(25 : ℝ) = 5 ∧ √(4 : ℝ) = 2 ∧ √(64 : ℝ) = 8 ∧ √(400 : ℝ) = 20 ∧ √(16 : ℝ) = 4 ∧
    √(10000 : ℝ) = 100 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)] <;> norm_num

/-! ## Razlaga: čas padanja -/

/-- E, D in odklon povprečja n neodvisnih meritev.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#povprecje
besedilo: »$$E(\bar X_n) = \mu$$  $$D(\bar X_n) = \frac{n\sigma^2}{n^2} = \frac{\sigma^2}{n}$$  $$\sigma(\bar X_n) = \frac{\sigma}{\sqrt{n}}$$« -/
theorem povprecje {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ) (hσ : 0 ≤ σ)
    (h : Zap P X μ (σ ^ 2)) (n : ℕ) (hn : 0 < n) : ∫ ω, pov X n ω ∂P = μ ∧ Var[pov X n; P] = n * σ ^ 2 / n ^ 2 ∧
    n * σ ^ 2 / n ^ 2 = σ ^ 2 / n ∧ sd P (pov X n) = σ / √n := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have e : n * σ ^ 2 / (n : ℝ) ^ 2 = σ ^ 2 / n := by field_simp
  exact ⟨(h.povp n hn).2.1, by rw [e]; exact (h.povp n hn).2.2, e,
    by rw [sd, (h.povp n hn).2.2, Real.sqrt_div (sq_nonneg σ), Real.sqrt_sq hσ]⟩
example := povprecje _ _ 1 0.2 (by norm_num) ((zN 1 0.2).zap) 4 (by norm_num)

/-- Tabela odklonov povprečja pri σ = 0,2 s.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#tabela-odklonov
besedilo: »| 1 | 0,2 s | | 4 | 0,1 s | | 25 | 0,04 s | | 100 | 0,02 s |« -/
theorem tabela_odklonov : (0.2 / √(1 : ℝ) : ℝ) = 0.2 ∧ (0.2 / √(4 : ℝ) : ℝ) = 0.1 ∧ (0.2 / √(25 : ℝ) : ℝ) = 0.04 ∧
    (0.2 / √(100 : ℝ) : ℝ) = 0.02 := by
  rw [Real.sqrt_one, koreni.1, koreni.2.1, koreni.2.2.1]; norm_num

/-- Polovična negotovost zahteva štirikrat toliko meritev.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#razpolovitev
besedilo: »Še 75. Odklon pada s korenom iz $n$, zato polovična negotovost zahteva štirikrat toliko meritev, skupaj 100. Podvojitev na 50 bi odklon zmanjšala le za faktor $\sqrt{2}$.« -/
theorem razpolovitev (σ : ℝ) (hσ : 0 < σ) : (∀ n : ℕ, 0 < n → (σ / √n = σ / √(25 : ℝ) / 2 ↔ n = 100)) ∧ (100 - 25 : ℕ) = 75 ∧
    (100 : ℕ) = 4 * 25 ∧ σ / √(50 : ℝ) = σ / √(25 : ℝ) / √2 := by
  refine ⟨fun n hn => ?_, by norm_num, by norm_num, ?_⟩
  · have h : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
    rw [koreni.2.1, div_div, div_eq_div_iff h.ne' (by norm_num), mul_right_inj' hσ.ne']
    constructor
    · intro e
      have : (n : ℝ) = 100 := by rw [← Real.sq_sqrt n.cast_nonneg, ← e]; norm_num
      exact_mod_cast this
    · intro e; rw [e]; push_cast; rw [koreni.1]; norm_num
  · rw [show (50 : ℝ) = 25 * 2 by norm_num, Real.sqrt_mul (by norm_num), div_div]
example := (razpolovitev 0.2 (by norm_num)).1 100 (by norm_num)

/-- Neenakost Čebiševa.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#cebisev
besedilo: »Če ima $Y$ pričakovano vrednost in končno disperzijo, za vsak $\varepsilon > 0$ velja  $$P(|Y - E(Y)| \ge \varepsilon) \le \frac{D(Y)}{\varepsilon^2}$$« -/
theorem cebisev {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (Y : Ω → ℝ) (hY : MemLp Y 2 P) (ε : ℝ)
    (hε : 0 < ε) : P.real {ω | |Y ω - ∫ x, Y x ∂P| ≥ ε} ≤ Var[Y; P] / ε ^ 2 := ceb hY hε
example := cebisev (Measure.dirac ()) (fun _ => 3) (memLp_const 3) 1 one_pos

/-- Dokaz neenakosti Čebiševa z indikatorjem I.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#cebisev-dokaz
besedilo: »Vedno velja $\varepsilon^2 I \le (Y - E(Y))^2$: pri $I = 1$ po definiciji dogodka, pri $I = 0$ zato, ker kvadrat ni negativen. Vzamemo pričakovani vrednosti obeh strani in dobimo $\varepsilon^2 P(|Y - E(Y)| \ge \varepsilon) \le D(Y)$. $\blacksquare$« -/
theorem cebisev_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (Y : Ω → ℝ) (mY : Measurable Y)
    (hY : MemLp Y 2 P) (ε : ℝ) (hε : 0 < ε) (I : Ω → ℝ) (hI : I = {ω | |Y ω - ∫ x, Y x ∂P| ≥ ε}.indicator 1) :
    (∀ ω, ε ^ 2 * I ω ≤ (Y ω - ∫ x, Y x ∂P) ^ 2) ∧ ∫ ω, ε ^ 2 * I ω ∂P = ε ^ 2 * P.real {ω | |Y ω - ∫ x, Y x ∂P| ≥ ε} ∧
    ∫ ω, (Y ω - ∫ x, Y x ∂P) ^ 2 ∂P = Var[Y; P] ∧ ε ^ 2 * P.real {ω | |Y ω - ∫ x, Y x ∂P| ≥ ε} ≤ Var[Y; P] := by
  have hs : MeasurableSet {ω | |Y ω - ∫ x, Y x ∂P| ≥ ε} := measurableSet_le measurable_const (by fun_prop)
  have a : ∀ ω, ε ^ 2 * I ω ≤ (Y ω - ∫ x, Y x ∂P) ^ 2 := by
    intro ω
    rw [hI]
    by_cases h : |Y ω - ∫ x, Y x ∂P| ≥ ε
    · rw [Set.indicator_of_mem (show ω ∈ {ω | |Y ω - ∫ x, Y x ∂P| ≥ ε} from h), ← sq_abs (Y ω - _), Pi.one_apply, mul_one]
      exact pow_le_pow_left₀ hε.le h 2
    · rw [Set.indicator_of_notMem (show ω ∉ {ω | |Y ω - ∫ x, Y x ∂P| ≥ ε} from h), mul_zero]; exact sq_nonneg _
  have b : ∫ ω, ε ^ 2 * I ω ∂P = ε ^ 2 * P.real {ω | |Y ω - ∫ x, Y x ∂P| ≥ ε} := by
    rw [integral_const_mul, hI, integral_indicator_one hs]
  refine ⟨a, b, (variance_eq_integral hY.aemeasurable).symm, ?_⟩
  rw [← b, variance_eq_integral hY.aemeasurable]
  refine integral_mono ?_ (hY.sub (memLp_const _)).integrable_sq a
  rw [hI]; exact ((integrable_const (1 : ℝ)).indicator hs).const_mul _
example := cebisev_dokaz (Measure.dirac ()) (fun _ => 3) measurable_const (memLp_const 3) 1 one_pos _ rfl

/-- Štoparica: osemdeset meritev po Čebiševu.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#stoparica-cebisev
besedilo: »Verjetnost prevelikega odstopanja je največ $\frac{0{,}04}{0{,}01\,n} = \frac{4}{n}$. Pogoj $\frac{4}{n} \le 0{,}05$ da $n \ge 80$. Osemdeset meritev zagotovo zadošča.« -/
theorem stoparica_cebisev {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ : ℝ)
    (h : Zap P X μ (0.2 ^ 2)) (n : ℕ) (hn : 0 < n) : Var[pov X n; P] = 0.04 / n ∧
    P.real {ω | |pov X n ω - μ| ≥ 0.1} ≤ 0.04 / (0.01 * n) ∧ (0.04 / (0.01 * n) : ℝ) = 4 / n ∧
    ((4 / n : ℝ) ≤ 0.05 ↔ 80 ≤ n) ∧ (80 ≤ n → P.real {ω | |pov X n ω - μ| ≥ 0.1} ≤ 0.05) := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  have a : P.real {ω | |pov X n ω - μ| ≥ 0.1} ≤ 0.04 / (0.01 * n) :=
    (h.ceb n hn (by norm_num : (0 : ℝ) < 0.1)).trans (le_of_eq (by norm_num; ring))
  have b : (0.04 / (0.01 * n) : ℝ) = 4 / n := by field_simp; norm_num
  have c : (4 / n : ℝ) ≤ 0.05 ↔ 80 ≤ n := by
    rw [div_le_iff₀ h0, ← Nat.cast_le (α := ℝ)]; push_cast; constructor <;> intro <;> linarith
  exact ⟨by rw [(h.povp n hn).2.2]; norm_num, a, b, c, fun d => (a.trans b.le).trans (c.mpr d)⟩
example := (stoparica_cebisev _ _ 1 ((zN 1 0.2).zap) 80 (by norm_num)).2.2.2.2 le_rfl

/-! ## Zakon velikih števil -/

/-- Šibki zakon velikih števil.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#sibki-zakon
besedilo: »Naj bodo $X_1, X_2, \dots$ neodvisne slučajne spremenljivke z enako pričakovano vrednostjo $\mu$ in enako končno disperzijo $\sigma^2$. Potem za vsak $\varepsilon > 0$ velja  $$\lim_{n \to \infty} P(|\bar X_n - \mu| \ge \varepsilon) = 0$$« -/
theorem sibki_zakon {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ)
    (h : Zap P X μ (σ ^ 2)) (ε : ℝ) (hε : 0 < ε) : Tendsto (fun n => P.real {ω | |pov X n ω - μ| ≥ ε}) atTop (𝓝 0) := h.zvs hε
example := sibki_zakon _ _ 1 2 ((zN 1 2).zap) 0.1 (by norm_num)

/-- Dokaz šibkega zakona.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#sibki-zakon-dokaz
besedilo: »Zaradi neodvisnosti je $D(\bar X_n) = \frac{\sigma^2}{n}$. Po neenakosti Čebiševa je  $$0 \le P(|\bar X_n - \mu| \ge \varepsilon) \le \frac{\sigma^2}{n\varepsilon^2}$$  Desna stran gre proti 0, zato gre proti 0 tudi verjetnost. $\blacksquare$« -/
theorem sibki_zakon_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ)
    (h : Zap P X μ (σ ^ 2)) (ε : ℝ) (hε : 0 < ε) : (∀ n : ℕ, 0 < n → Var[pov X n; P] = σ ^ 2 / n ∧
      0 ≤ P.real {ω | |pov X n ω - μ| ≥ ε} ∧ P.real {ω | |pov X n ω - μ| ≥ ε} ≤ σ ^ 2 / (n * ε ^ 2)) ∧
    Tendsto (fun n : ℕ => σ ^ 2 / (n * ε ^ 2)) atTop (𝓝 0) ∧ Tendsto (fun n => P.real {ω | |pov X n ω - μ| ≥ ε}) atTop (𝓝 0) := by
  refine ⟨fun n hn => ⟨(h.povp n hn).2.2, measureReal_nonneg, h.ceb n hn hε⟩, ?_, h.zvs hε⟩
  refine (tendsto_const_div_atTop_nhds_zero_nat (σ ^ 2 / ε ^ 2)).congr fun n => ?_
  rw [div_div, mul_comm]
example := (sibki_zakon_dokaz _ _ 1 2 ((zN 1 2).zap) 0.1 (by norm_num)).1 4 (by norm_num)

/-- Bernoullijeva posledica: relativna frekvenca konvergira k p.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#bernoulli
besedilo: »Potem je $\mu = p$, povprečje pa je **relativna frekvenca** $\frac{S_n}{n}$, kjer je $S_n = X_1 + \dots + X_n$ število uspehov. Relativna frekvenca v verjetnosti konvergira k $p$.« -/
theorem bernoulli {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (p : ℝ)
    (h : Ber P X p) : (∀ i, ∫ ω, X i ω ∂P = p) ∧ (∀ n ω, pov X n ω = S X n ω / n) ∧
    (∀ n ω, S X n ω = ((Finset.range n).filter fun k => X k ω = 1).card) ∧
    ∀ ε > 0, Tendsto (fun n => P.real {ω | |S X n ω / n - p| ≥ ε}) atTop (𝓝 0) := by
  refine ⟨h.zap.zap.pricakovana, fun n ω => by rw [pov], fun n ω => ?_, fun ε hε => h.zap.zap.zvs hε⟩
  rw [S, Finset.card_filter]; push_cast
  refine Finset.sum_congr rfl fun k _ => ?_
  rcases h.vrednosti k ω with a | a <;> rw [a] <;> norm_num
example := (bernoulli _ _ _ zB).2.2.2 0.1 (by norm_num)

/-- Detektor: presežek se razvodeni.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#razvodenitev
besedilo: »Presežek 5 zaznav se ne popravi, ampak razvodeni: po naslednjih 1000 poskusih je pričakovani delež $\frac{510}{1010} \approx 0{,}505$.« -/
theorem razvodenitev {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (h : Ber P X 0.5) :
    (10 - 10 * 0.5 : ℝ) = 5 ∧ ∫ ω, (10 + S X 1000 ω) ∂P = 510 ∧ ∫ ω, (10 + S X 1000 ω) / 1010 ∂P = 510 / 1010 ∧
    |(510 / 1010 : ℝ) - 0.505| < 0.0005 ∧ (510 - 1010 * 0.5 : ℝ) = 5 := by
  have a : ∫ ω, (10 + S X 1000 ω) ∂P = 510 := by
    rw [integral_add (integrable_const _) ((h.zap.zap.vsota 1000).1.integrable one_le_two), (h.zap.zap.vsota 1000).2.1]
    norm_num
  refine ⟨by norm_num, a, by rw [integral_div, a], by rw [abs_lt]; norm_num, by norm_num⟩
example := razvodenitev _ _ (by have := zB; norm_num at this ⊢; exact this)

/-! ## Centralni limitni izrek -/

/-- Pomožno: konvolucija dveh enakomernih gostot je trikotna.
pomozno -/
theorem trik (s : ℝ) : Integrable (fun u => fen (-(1 / 2)) (1 / 2) u * fen (-(1 / 2)) (1 / 2) (s - u)) ∧
    ∫ u, fen (-(1 / 2)) (1 / 2) u * fen (-(1 / 2)) (1 / 2) (s - u) = max (1 - |s|) 0 := by
  have e : (fun u => fen (-(1 / 2)) (1 / 2) u * fen (-(1 / 2)) (1 / 2) (s - u)) =
      (Icc (max (-(1 / 2)) (s - 1 / 2)) (min (1 / 2) (s + 1 / 2))).indicator 1 := by
    ext u
    by_cases h : u ∈ Icc (max (-(1 / 2)) (s - 1 / 2)) (min (1 / 2) (s + 1 / 2))
    · rw [Set.indicator_of_mem h]
      obtain ⟨h1, h2⟩ := h
      have a1 := (max_le_iff.mp h1); have a2 := (le_min_iff.mp h2)
      rw [fen, fen, ite_eq_left ⟨a1.1, a2.1⟩, ite_eq_left ⟨by linarith [a2.2], by linarith [a1.2]⟩]; norm_num
    · rw [Set.indicator_of_notMem h]
      by_cases h1 : -(1 / 2) ≤ u ∧ u ≤ 1 / 2
      · have h2 : ¬ (-(1 / 2) ≤ s - u ∧ s - u ≤ 1 / 2) := fun h3 =>
          h ⟨max_le h1.1 (by linarith [h3.2]), le_min h1.2 (by linarith [h3.1])⟩
        rw [fen, fen, ite_eq_right h2, mul_zero]
      · rw [fen, ite_eq_right h1, zero_mul]
  refine ⟨?_, ?_⟩
  · rw [e]
    exact (integrable_indicator_iff measurableSet_Icc).mpr
      (integrableOn_const (C := (1 : ℝ)) (by rw [Real.volume_Icc]; exact ENNReal.ofReal_ne_top))
  rw [e, integral_indicator_one measurableSet_Icc, Real.volume_real_Icc]
  congr 1
  rcases le_total 0 s with h | h
  · rw [abs_of_nonneg h, max_eq_right (by linarith), min_eq_left (by linarith)]; ring
  · rw [abs_of_nonpos h, max_eq_left (by linarith), min_eq_right (by linarith)]; ring

/-- Gostota ene napake je na [−1/2, 1/2] enaka 1, vsota dveh neodvisnih enakomernih napak pa ima trikotno gostoto.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#trikotnik
besedilo: »Ena napaka je ploščata, dve dasta trikotnik« -/
theorem trikotnik {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X Y : Ω → ℝ) (hX : Zvezna P X (fen (-(1 / 2)) (1 / 2)))
    (hY : Zvezna P Y (fen (-(1 / 2)) (1 / 2))) (h : IndepFun X Y P) :
    (∀ x : ℝ, -(1 / 2) ≤ x → x ≤ 1 / 2 → fen (-(1 / 2)) (1 / 2) x = 1) ∧
    Zvezna P (fun ω => X ω + Y ω) fun s => max (1 - |s|) 0 := by
  have := hX.mera
  refine ⟨fun x h1 h2 => by rw [fen, ite_eq_left ⟨h1, h2⟩]; norm_num, hX.mera, hX.merljiva.add hY.merljiva, by fun_prop,
    fun x => le_max_right _ _, ?_⟩
  have hf : Measurable fun x => ENNReal.ofReal (fen (-(1 / 2)) (1 / 2) x) := hX.gostota.ennreal_ofReal
  change P.map (X + Y) = _
  rw [h.map_add_eq_map_conv_map hX.merljiva hY.merljiva, hX.zakon, hY.zakon, conv_withDensity_eq_lconvolution hf hf]
  congr 1
  ext s
  rw [lconvolution_def, ← (trik s).2, ofReal_integral_eq_lintegral_ofReal (trik s).1
    (ae_of_all _ fun u => mul_nonneg (hX.nenegativna _) (hX.nenegativna _))]
  refine lintegral_congr fun u => ?_
  rw [ENNReal.ofReal_mul (hX.nenegativna _), show -u + s = s - u by ring]
example := by
  have h := zEn (-(1 / 2)) (1 / 2) (by norm_num)
  have := h.mera
  have hp := fun i : ℕ => measurePreserving_eval_infinitePi (fun _ : ℕ =>
    (volume : Measure ℝ).withDensity fun x => ENNReal.ofReal (fen (-(1 / 2)) (1 / 2) x)) i
  have hz := fun i : ℕ => (⟨inferInstance, (hp i).measurable, h.gostota, h.nenegativna, (hp i).map_eq⟩ : Zvezna
    (mI ((volume : Measure ℝ).withDensity fun x => ENNReal.ofReal (fen (-(1 / 2)) (1 / 2) x))) (fun ω => ω i) _)
  exact trikotnik _ _ _ (hz 0) (hz 1) ((iIndepFun_infinitePi (X := fun _ x => x) fun _ => measurable_id).indepFun zero_ne_one)

/-- Centralni limitni izrek.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#cli
besedilo: »Naj bodo $X_1, X_2, \dots$ neodvisne in **enako porazdeljene** s pričakovano vrednostjo $\mu$ in končno disperzijo $\sigma^2 > 0$. Za vsako realno število $z$ velja  $$\lim_{n \to \infty} P\left(\frac{S_n - n\mu}{\sigma\sqrt{n}} \le z\right) = \Phi(z)$$« -/
theorem cli {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ)
    (h : Enake P X μ (σ ^ 2)) (z : ℝ) : Tendsto (fun n : ℕ => P.real {ω | (S X n ω - n * μ) / (σ * √n) ≤ z}) atTop (𝓝 (Fi z)) :=
  (h.cli_Fi hσ z).1
example := cli _ _ 1 2 two_pos (zN 1 2) 0

/-- Povprečje: E = μ, odklon σ/√n in ista standardizirana spremenljivka kot vsota, zato ista limita.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#cli-povprecje
besedilo: »$$S_n \approx N(n\mu,\ \sigma\sqrt{n})$$  $$\bar X_n \approx N\left(\mu,\ \frac{\sigma}{\sqrt{n}}\right)$$« -/
theorem cli_povprecje {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Enake P X μ (σ ^ 2)) : (∀ n, ∫ ω, S X n ω ∂P = n * μ ∧ sd P (S X n) = σ * √n) ∧
    (∀ n : ℕ, 0 < n → ∫ ω, pov X n ω ∂P = μ ∧ sd P (pov X n) = σ / √n ∧
      ∀ ω, (pov X n ω - μ) / (σ / √n) = (S X n ω - n * μ) / (σ * √n)) ∧
    ∀ z, Tendsto (fun n : ℕ => P.real {ω | S X n ω ≤ n * μ + z * (σ * √n)}) atTop (𝓝 (Fi z)) ∧
      Tendsto (fun n : ℕ => P.real {ω | pov X n ω ≤ μ + z * (σ / √n)}) atTop (𝓝 (Fi z)) := by
  have hp := fun n (hn : 0 < n) => povprecje P X μ σ hσ.le h.zap n hn
  have q : ∀ n : ℕ, 0 < n → ∀ ω, (pov X n ω - μ) / (σ / √n) = (S X n ω - n * μ) / (σ * √n) := by
    intro n hn ω
    have a : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
    have b : (n : ℝ) = √n * √n := (Real.mul_self_sqrt n.cast_nonneg).symm
    have c : (n : ℝ) ≠ 0 := by positivity
    rw [pov, div_div_eq_mul_div, div_eq_div_iff hσ.ne' (by positivity)]
    field_simp
    rw [Real.sq_sqrt n.cast_nonneg]; ring
  refine ⟨fun n => ⟨(h.zap.vsota n).2.1, ?_⟩, fun n hn => ⟨(hp n hn).1, (hp n hn).2.2.2, q n hn⟩, fun z => ⟨?_, ?_⟩⟩
  · rw [sd, (h.zap.vsota n).2.2, Real.sqrt_mul n.cast_nonneg, Real.sqrt_sq hσ.le, mul_comm]
  · refine (h.cli_Fi hσ z).1.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    have a : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
    congr 1; ext ω; simp only [mem_ofPred_eq]
    rw [div_le_iff₀ (by positivity), sub_le_iff_le_add']
  · refine (h.cli_Fi hσ z).1.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    have a : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
    congr 1; ext ω; simp only [mem_ofPred_eq]
    rw [← q n hn, div_le_iff₀ (by positivity), sub_le_iff_le_add']
example := (cli_povprecje _ _ 1 2 two_pos (zN 1 2)).2.1 4 (by norm_num)

/-- De Moivre–Laplaceov izrek za število uspehov.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#de-moivre-laplace
besedilo: »Za binomsko porazdelitev (de Moivre–Laplaceov izrek)« -/
theorem de_moivre_laplace {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (p : ℝ)
    (h0 : 0 < p) (h1 : p < 1) (h : Ber P X p) (z : ℝ) :
    Tendsto (fun n : ℕ => P.real {ω | (S X n ω - n * p) / √(n * p * (1 - p)) ≤ z}) atTop (𝓝 (Fi z)) := by
  have a : 0 < p * (1 - p) := mul_pos h0 (by linarith)
  have b : Enake P X p (√(p * (1 - p)) ^ 2) := by rw [Real.sq_sqrt a.le]; exact h.zap
  refine (b.cli_Fi (Real.sqrt_pos.mpr a) z).1.congr fun n => ?_
  rw [← Real.sqrt_mul a.le, mul_comm (p * (1 - p)), mul_assoc]
example := de_moivre_laplace _ _ (1 / 2) (by norm_num) (by norm_num) zB 1

/-- Eksponentni čas s pričakovano vrednostjo 2 ms ima tudi odklon 2 ms.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#eksponentni-cas
besedilo: »eksponenten, s pričakovano vrednostjo in odklonom 2 ms.« -/
theorem eksponentni_cas {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X (fexp (1 / 2))) :
    ∫ ω, X ω ∂P = 2 ∧ sd P X = 2 := by
  have e := exp_ED (by norm_num) h
  refine ⟨by rw [e.1]; norm_num, ?_⟩
  rw [sd, e.2.2, show (1 / (1 / 2) ^ 2 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
example := eksponentni_cas _ _ (zExp (1 / 2) (by norm_num))

/-- Štoparica s CLI: 16 meritev.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#stoparica-cli
besedilo: »S CLI zahtevamo $1{,}96 \cdot \frac{0{,}2}{\sqrt{n}} \le 0{,}1$, ker je $\Phi(1{,}96) = 0{,}975$ in zunaj na vsaki strani ostane 0,025. Dobimo $\sqrt{n} \ge 3{,}92$ in $n \ge 15{,}4$, torej 16 meritev namesto 80.« -/
theorem stoparica_cli (n : ℕ) (hn : 0 < n) : |Fi 1.96 - 0.975| < 0.0005 ∧ (1 - 0.975 : ℝ) = 0.025 ∧
    (1.96 * (0.2 / √n) ≤ 0.1 ↔ 3.92 ≤ √(n : ℝ)) ∧ (3.92 ≤ √(n : ℝ) ↔ 3.92 ^ 2 ≤ (n : ℝ)) ∧ |(3.92 ^ 2 : ℝ) - 15.4| < 0.05 ∧
    (1.96 * (0.2 / √n) ≤ 0.1 ↔ 16 ≤ n) := by
  have a : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
  have b : 1.96 * (0.2 / √(n : ℝ)) ≤ 0.1 ↔ 3.92 ≤ √(n : ℝ) := by
    rw [← mul_div_assoc, div_le_iff₀ a]; constructor <;> intro <;> linarith
  have c : 3.92 ≤ √(n : ℝ) ↔ 3.92 ^ 2 ≤ (n : ℝ) := Real.le_sqrt' (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith [Fi_tab.2.2.1.1, Fi_tab.2.2.1.2], by norm_num, b, c, by rw [abs_lt]; norm_num,
    b.trans (c.trans ⟨fun h => ?_, fun h => ?_⟩)⟩
  · by_contra q
    have : (n : ℝ) ≤ 15 := by exact_mod_cast (by omega : n ≤ 15)
    norm_num at h; linarith
  · have : (16 : ℝ) ≤ n := by exact_mod_cast h
    norm_num; linarith
example := stoparica_cli 16 (by norm_num)

/-- Tabelirane vrednosti Φ.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#vrednosti-fi
besedilo: »Vrednosti: $\Phi(1{,}19) = 0{,}8830$; $\Phi(1{,}5) = 0{,}9332$; $\Phi(1{,}96) = 0{,}975$; $\Phi(2) = 0{,}9772$.« -/
theorem vrednosti_fi : |Fi 1.19 - 0.8830| < 0.00005 ∧ |Fi 1.5 - 0.9332| < 0.00005 ∧ |Fi 1.96 - 0.975| < 0.00005 ∧
    |Fi 2 - 0.9772| < 0.00005 := by
  obtain ⟨a, b, c, d⟩ := Fi_tab
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2, c.1, c.2, d.1, d.2]

/-! ## Rešeni primeri -/

/-- Formula primera 1 kot limita: verjetnost, da je povprečje od μ oddaljeno manj kot z odklonov, gre proti 2Φ(z) − 1.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer1-formula
besedilo: »$z = \frac{\varepsilon}{\sigma/\sqrt{n}}$  $P(|\bar X_n - \mu| < \varepsilon) \approx 2\Phi(z) - 1$« -/
theorem primer1_formula {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Enake P X μ (σ ^ 2)) (z : ℝ) (hz : 0 < z) :
    (∀ (n : ℕ) (ε : ℝ), 0 < n → (z = ε / (σ / √n) ↔ ε = z * (σ / √n))) ∧
    Tendsto (fun n : ℕ => P.real {ω | |pov X n ω - μ| < z * (σ / √n)}) atTop (𝓝 (2 * Fi z - 1)) := by
  have s : ∀ n : ℕ, 0 < n → 0 < σ / √(n : ℝ) := fun n hn => div_pos hσ (Real.sqrt_pos.mpr (by exact_mod_cast hn))
  refine ⟨fun n ε hn => eq_div_iff (s n hn).ne' |>.trans eq_comm, ((h.cli_Fi hσ z).2.2 hz).1.congr' ?_⟩
  filter_upwards [eventually_gt_atTop 0] with n hn
  congr 1; ext ω; simp only [mem_ofPred_eq]
  rw [← ((cli_povprecje P X μ σ hσ h).2.1 n hn).2.2 ω, abs_div, abs_of_pos (s n hn), div_lt_iff₀ (s n hn)]
example := (primer1_formula _ _ 1 0.5 (by norm_num) (zN 1 0.5) 2 two_pos).1 100 0.1 (by norm_num)

/-- Primer 1, koraka 1 in 2.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer1-z
besedilo: »Odklon povprečja je $\frac{0{,}5}{\sqrt{100}} = 0{,}05$ (v mA). 2. Meja je oddaljena $z = \frac{0{,}1}{0{,}05} = 2$ odklona.« -/
theorem primer1_z : (0.5 / √(100 : ℝ) : ℝ) = 0.05 ∧ (0.1 / 0.05 : ℝ) = 2 := by rw [koreni.1]; norm_num

/-- Primer 1, korak 3 in odgovor.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer1-odgovor
besedilo: »Normalna krivulja je simetrična, zato $2 \cdot 0{,}9772 - 1 = 0{,}9544$. 4. Odgovor: verjetnost je približno 0,954.« -/
theorem primer1_odgovor : (∀ z, Fi (-z) = 1 - Fi z) ∧ (2 * 0.9772 - 1 : ℝ) = 0.9544 ∧ |(2 * Fi 2 - 1) - 0.954| < 0.0005 := by
  refine ⟨Fi_sim, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [Fi_tab.2.2.2.1, Fi_tab.2.2.2.2]

/-- Primer 2, formula za enakomerno porazdelitev.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer2-formula
besedilo: »Enakomerna: $\mu = \frac{a+b}{2}$, $\sigma^2 = \frac{(b-a)^2}{12}$« -/
theorem primer2_formula {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (a b : ℝ) (hab : a < b)
    (h : Zvezna P X (fen a b)) : ∫ ω, X ω ∂P = (a + b) / 2 ∧ Var[X; P] = (b - a) ^ 2 / 12 := en_ED P X a b hab h
example := primer2_formula _ _ 0 1 one_pos (zEn 0 1 one_pos)

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer2-napaka
besedilo: »Ena napaka ima $\mu = 0$ in $\sigma^2 = \frac{1}{12}$ (interval je dolg 1).« -/
theorem primer2_napaka {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X (fen (-0.5) 0.5)) :
    ∫ ω, X ω ∂P = 0 ∧ Var[X; P] = 1 / 12 ∧ (0.5 - -0.5 : ℝ) = 1 := by
  have e := en_ED P X _ _ (by norm_num) h
  exact ⟨by rw [e.1]; norm_num, by rw [e.2]; norm_num, by norm_num⟩
example := primer2_napaka _ _ (zEn (-0.5) 0.5 (by norm_num))

/-- Mera neskončnega zaporedja neodvisnih napak zaokroževanja, za zgled izpolnljivosti. -/
noncomputable def mZ : Measure (ℕ → ℝ) := mI (volume.withDensity fun x => ENNReal.ofReal (fen (-0.5) 0.5 x))

instance : IsProbabilityMeasure mZ := by
  have := (zEn (-0.5) 0.5 (by norm_num)).mera
  unfold mZ; infer_instance

/-- Pomožno: priča za neodvisne napake zaokroževanja.
pomozno -/
theorem zZaok : Zap mZ (fun i ω => ω i) 0 (1 / 12) := by
  have h := zEn (-0.5) 0.5 (by norm_num)
  have := h.mera
  have e := en_ED _ _ _ _ (by norm_num) h
  have l := (h.D (odsek (-0.5) 0.5 (by norm_num) (fun x => x ^ 2) (fun _ => 1 / (0.5 - -0.5)) (by fun_prop) (by fun_prop)).2).1
  exact (zI _ (fun x => x) measurable_id l 0 (1 / 12) (by rw [e.1]; norm_num) (by rw [e.2]; norm_num)).zap

/-- Primer 2, korak 2.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer2-vsota
besedilo: »Pri neodvisnih se disperzije seštejejo: $D(S_n) = \frac{300}{12} = 25$, odklon vsote je 5 centov.« -/
theorem primer2_vsota {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ)
    (h : Zap P X 0 (1 / 12)) : ∫ ω, S X 300 ω ∂P = 0 ∧ Var[S X 300; P] = 300 / 12 ∧ (300 / 12 : ℝ) = 25 ∧ sd P (S X 300) = 5 := by
  obtain ⟨-, a, b⟩ := h.vsota 300
  have c : Var[S X 300; P] = 300 / 12 := by rw [b]; norm_num
  exact ⟨by rw [a]; norm_num, c, by norm_num, by rw [sd, c, show (300 / 12 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]⟩
example := primer2_vsota mZ (fun i ω => ω i) zZaok

/-- Primer 2, korak 3 in odgovor (največja možna napaka je 150 centov).
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer2-odgovor
besedilo: »$z = \frac{10}{5} = 2$. Upoštevamo oba repa: $2 \cdot (1 - 0{,}9772) = 0{,}0456$. 4. Odgovor: verjetnost je približno 0,046. V najslabšem primeru bi bila napaka 150 centov« -/
theorem primer2_odgovor : (10 / 5 : ℝ) = 2 ∧ (2 * (1 - 0.9772) : ℝ) = 0.0456 ∧ |2 * (1 - Fi 2) - 0.046| < 0.0006 ∧
    ∀ x : ℕ → ℝ, (∀ k, |x k| ≤ 0.5) → |∑ k ∈ Finset.range 300, x k| ≤ 150 := by
  refine ⟨by norm_num, by norm_num, ?_, fun x hx => ?_⟩
  · rw [abs_lt]; constructor <;> linarith [Fi_tab.2.2.2.1, Fi_tab.2.2.2.2]
  · refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum fun k _ => hx k).trans (le_of_eq ?_))
    simp; norm_num
example := primer2_odgovor.2.2.2 (fun _ => 0.5) (by norm_num)

/-- Primer 3, največja vrednost p(1 − p).
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer3-maksimum
besedilo: »Funkcija $p(1-p)$ ima maksimum $\frac{1}{4}$ pri $p = \frac{1}{2}$.« -/
theorem primer3_maksimum (p : ℝ) : p * (1 - p) ≤ 1 / 4 ∧ (p * (1 - p) = 1 / 4 ↔ p = 1 / 2) := by
  refine ⟨by nlinarith [sq_nonneg (p - 1 / 2)], fun h => ?_, fun h => by rw [h]; norm_num⟩
  have : (p - 1 / 2) ^ 2 = 0 := by linarith
  linarith [pow_eq_zero_iff two_ne_zero |>.mp this]

/-- Primer 3, formuli za velikost vzorca.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer3-formula
besedilo: »$n \ge \frac{1{,}96^2\,p(1-p)}{\varepsilon^2}$ in $p(1-p) \le \frac{1}{4}$« -/
theorem primer3_formula (p ε : ℝ) (h0 : 0 ≤ p) (h1 : p ≤ 1) (hε : 0 < ε) (n : ℕ) (hn : 0 < n) :
    (1.96 * √(p * (1 - p) / n) ≤ ε ↔ 1.96 ^ 2 * (p * (1 - p)) / ε ^ 2 ≤ n) ∧ p * (1 - p) ≤ 1 / 4 := by
  have a : (0 : ℝ) < n := by exact_mod_cast hn
  have b : 0 ≤ p * (1 - p) := mul_nonneg h0 (by linarith)
  refine ⟨?_, (primer3_maksimum p).1⟩
  rw [← le_div_iff₀' (by norm_num), Real.sqrt_le_left (by positivity), div_le_iff₀ a, div_le_iff₀ (by positivity)]
  constructor <;> intro h
  · rw [div_pow, div_mul_eq_mul_div, le_div_iff₀ (by norm_num)] at h; linarith
  · rw [div_pow, div_mul_eq_mul_div, le_div_iff₀ (by norm_num)]; linarith
example := primer3_formula (1 / 2) 0.02 (by norm_num) (by norm_num) (by norm_num) 2401 (by norm_num)

/-- Primer 3, formula za z: np in √(np(1 − p)) sta pričakovana vrednost in odklon števila uspehov.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer3-formula-z
besedilo: »$z = \frac{k - 0{,}5 - np}{\sqrt{np(1-p)}}$« -/
theorem primer3_formula_z {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (p : ℝ)
    (h : Ber P X p) (n : ℕ) (k : ℝ) : ∫ ω, S X n ω ∂P = n * p ∧ sd P (S X n) = √(n * p * (1 - p)) ∧
    (k - 0.5 - ∫ ω, S X n ω ∂P) / sd P (S X n) = (k - 0.5 - n * p) / √(n * p * (1 - p)) := by
  obtain ⟨-, a, b⟩ := h.zap.zap.vsota n
  have c : sd P (S X n) = √(n * p * (1 - p)) := by rw [sd, b, mul_assoc]
  exact ⟨a, c, by rw [a, c]⟩
example := primer3_formula_z _ _ _ zB 400 90

/-- Primer 3a, koraka 1 in 2.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer3-odklon
besedilo: »$np = 400 \cdot 0{,}2 = 80$ in $n(1-p) = 320$, oboje je več kot 10, zato normalni približek smemo uporabiti. 2. Odklon je $\sqrt{400 \cdot 0{,}2 \cdot 0{,}8} = 8$.« -/
theorem primer3_odklon : (400 * 0.2 : ℝ) = 80 ∧ (400 * (1 - 0.2) : ℝ) = 320 ∧ (80 : ℝ) > 10 ∧ (320 : ℝ) > 10 ∧
    √(400 * 0.2 * 0.8 : ℝ) = 8 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [show (400 * 0.2 * 0.8 : ℝ) = 64 by norm_num]; exact koreni.2.2.2.1

/-- Pomožno: natančna vrednost P(X < 90) kot celoštevilska vsota.
pomozno -/
theorem bin_stevec : 1175 * 5 ^ 400 < 10000 * (5 ^ 400 - ∑ k ∈ Finset.range 90, 400 !/(k ! * (400 - k)!) * 4 ^ (400 - k)) ∧
    10000 * (5 ^ 400 - ∑ k ∈ Finset.range 90, 400 !/(k ! * (400 - k)!) * 4 ^ (400 - k)) < 1185 * 5 ^ 400 ∧
    ∑ k ∈ Finset.range 90, 400 !/(k ! * (400 - k)!) * 4 ^ (400 - k) ≤ 5 ^ 400 := by decide +kernel

/-- Pomožno: verjetnost 1/5 v enotskem intervalu.
pomozno -/
theorem p5 : (1 / 5 : ℝ) ∈ unitInterval := by constructor <;> norm_num

/-- Pomožno: P(X ≥ 90) za Bin(400; 0,2).
pomozno -/
theorem bin_90 : 0.1175 < (binomial 400 ⟨1 / 5, p5⟩).real {k | 90 ≤ k} ∧ (binomial 400 ⟨1 / 5, p5⟩).real {k | 90 ≤ k} < 0.1185 := by
  have c : {k : ℕ | 90 ≤ k} = ((Finset.range 90 : Finset ℕ) : Set ℕ)ᶜ := by ext k; simp
  have s : (binomial 400 ⟨1 / 5, p5⟩).real (Finset.range 90 : Finset ℕ) =
      ((∑ k ∈ Finset.range 90, 400 !/(k ! * (400 - k)!) * 4 ^ (400 - k) : ℕ) : ℝ) / ((5 ^ 400 : ℕ) : ℝ) := by
    rw [Nat.cast_pow, Nat.cast_ofNat, ← sum_measureReal_singleton, Nat.cast_sum, Finset.sum_div]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' : k ≤ 400 := by have := Finset.mem_range.mp hk; omega
    rw [binomial_real_singleton, ← Nat.choose_eq_factorial_div_factorial hk']
    push_cast
    rw [show (1 - 1 / 5 : ℝ) = 4 / 5 by norm_num, div_pow, div_pow, one_pow, mul_assoc, div_mul_div_comm, one_mul, ← pow_add,
      Nat.add_sub_cancel' hk', mul_div_assoc]
  obtain ⟨h1, h2, h3⟩ := bin_stevec
  rw [c, probReal_compl_eq_one_sub (Finset.measurableSet _), s]
  generalize ∑ k ∈ Finset.range 90, 400 !/(k ! * (400 - k)!) * 4 ^ (400 - k) = N at h1 h2 h3 ⊢
  generalize 5 ^ 400 = M at h1 h2 h3 ⊢
  have p0 : 0 < M := by omega
  have p : (0 : ℝ) < M := by exact_mod_cast p0
  have h4 : (1175 : ℝ) * M < 10000 * (M - N) := by rw [← Nat.cast_sub h3]; exact_mod_cast h1
  have h5 : 10000 * (M - (N : ℝ)) < 1185 * M := by rw [← Nat.cast_sub h3]; exact_mod_cast h2
  rw [one_sub_div p.ne']
  constructor
  · rw [lt_div_iff₀ p]; linarith
  · rw [div_lt_iff₀ p]; linarith

/-- Primer 3a, koraka 3 in 4: normalni približek in natančna binomska vrednost.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer3-verjetnost
besedilo: »$z = \frac{89{,}5 - 80}{8} \approx 1{,}19$. 4. Iskana verjetnost je $$\begin{aligned}P(X \ge 90) &\approx 1 - 0{,}8830 \\ &= 0{,}117\end{aligned}$$ (natančna binomska vrednost je 0,118).« -/
theorem primer3_verjetnost {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℕ) (h : HasLaw X (binomial 400 ⟨1 / 5, p5⟩) P) :
    (90 - 0.5 - 80 : ℝ) / 8 = (89.5 - 80) / 8 ∧ |((89.5 - 80) / 8 : ℝ) - 1.19| < 0.005 ∧ (1 - 0.8830 : ℝ) = 0.117 ∧
    |(1 - Fi 1.19) - 0.117| < 0.0005 ∧ |P.real {ω | X ω ≥ 90} - 0.118| < 0.0005 := by
  have e : P.real {ω | X ω ≥ 90} = (binomial 400 ⟨1 / 5, p5⟩).real {k | 90 ≤ k} :=
    h.measureReal_eq (p := fun k => 90 ≤ k) (Set.to_countable _).measurableSet
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, by norm_num, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [Fi_tab.1.1, Fi_tab.1.2]
  · rw [e, abs_lt]; constructor <;> linarith [bin_90.1, bin_90.2]
example := primer3_verjetnost _ id HasLaw.id

/-- Primer 3b, CLI: 2401 klopov, in to zadošča pri vsakem p.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer3-cli
besedilo: »$$1{,}96 \cdot \frac{1}{2\sqrt{n}} \le 0{,}02$$ torej $\sqrt{n} \ge \frac{1{,}96}{0{,}04} = 49$ in $n \ge 49^2 = 2401$.« -/
theorem primer3_cli (n : ℕ) (hn : 0 < n) : √(1 / 2 * (1 - 1 / 2) / n) = 1 / (2 * √n) ∧
    (1.96 * (1 / (2 * √n)) ≤ 0.02 ↔ 1.96 / 0.04 ≤ √(n : ℝ)) ∧ (1.96 / 0.04 : ℝ) = 49 ∧ ((49 : ℝ) ≤ √n ↔ 49 ^ 2 ≤ n) ∧
    (49 ^ 2 : ℕ) = 2401 ∧ (2401 ≤ n → ∀ p : ℝ, 0 ≤ p → p ≤ 1 → 1.96 * √(p * (1 - p) / n) ≤ 0.02) := by
  have a : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
  refine ⟨?_, ?_, by norm_num, ?_, by norm_num, fun h p h0 h1 => ?_⟩
  · rw [Real.sqrt_div (by norm_num), show (1 / 2 * (1 - 1 / 2) : ℝ) = (1 / 2) ^ 2 by norm_num, Real.sqrt_sq (by norm_num), div_div]
  · rw [mul_one_div, div_le_iff₀ (by positivity), div_le_iff₀ (by norm_num)]; constructor <;> intro <;> linarith
  · rw [Real.le_sqrt' (by norm_num)]; exact_mod_cast Iff.rfl
  · rw [(primer3_formula p 0.02 h0 h1 (by norm_num) n hn).1, div_le_iff₀ (by norm_num)]
    have : (2401 : ℝ) ≤ n := by exact_mod_cast h
    linarith [(primer3_maksimum p).1]
example := (primer3_cli 2401 (by norm_num)).2.2.2.2.2 le_rfl 0.3 (by norm_num) (by norm_num)

/-- Primer 3b, Čebišev: 12 500 klopov; meja velja pri vsakem p.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer3-cebisev
besedilo: »Čebišev: $\frac{1}{4n \cdot 0{,}02^2} \le 0{,}05$ da $n \ge \frac{1}{4 \cdot 0{,}0004 \cdot 0{,}05} = 12500$.« -/
theorem primer3_cebisev {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (p : ℝ)
    (h : Ber P X p) (n : ℕ) (hn : 0 < n) : P.real {ω | |S X n ω / n - p| ≥ 0.02} ≤ 1 / (4 * n * 0.02 ^ 2) ∧
    ((1 / (4 * n * 0.02 ^ 2) : ℝ) ≤ 0.05 ↔ 1 / (4 * 0.0004 * 0.05) ≤ (n : ℝ)) ∧ (1 / (4 * 0.0004 * 0.05) : ℝ) = 12500 ∧
    (12500 ≤ n → P.real {ω | |S X n ω / n - p| ≥ 0.02} ≤ 0.05) := by
  have a : (0 : ℝ) < n := by exact_mod_cast hn
  have b : P.real {ω | |S X n ω / n - p| ≥ 0.02} ≤ 1 / (4 * n * 0.02 ^ 2) := by
    refine (h.zap.zap.ceb n hn (by norm_num : (0 : ℝ) < 0.02)).trans ?_
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_right (primer3_maksimum p).1 (by positivity : (0 : ℝ) ≤ 4 * n * 0.02 ^ 2)]
  have c : (1 / (4 * n * 0.02 ^ 2) : ℝ) ≤ 0.05 ↔ 1 / (4 * 0.0004 * 0.05) ≤ (n : ℝ) := by
    rw [div_le_iff₀ (by positivity), div_le_iff₀ (by norm_num)]; constructor <;> intro <;> linarith
  refine ⟨b, c, by norm_num, fun d => b.trans (c.mpr ?_)⟩
  have : (12500 : ℝ) ≤ n := by exact_mod_cast d
  norm_num; linarith
example := (primer3_cebisev _ _ _ zB 12500 (by norm_num)).2.2.2 le_rfl

/-- Primer 4, formula: pri eksponentni porazdelitvi je σ = μ.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer4-formula
besedilo: »Eksponentna: $\sigma = \mu$« -/
theorem primer4_formula {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (l : ℝ) (hl : 0 < l) (h : Zvezna P X (fexp l)) :
    sd P X = ∫ ω, X ω ∂P := by
  rw [sd, (exp_ED hl h).2.2, (exp_ED hl h).1, show 1 / l ^ 2 = (1 / l) ^ 2 by ring, Real.sqrt_sq (by positivity)]
example := primer4_formula _ _ 2 two_pos (zExp 2 two_pos)

/-- Primer 4, korak 2.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer4-vsota
besedilo: »Vsota ima pričakovano vrednost $100 \cdot 2 = 200$ in odklon $2 \cdot \sqrt{100} = 20$ (v ms).« -/
theorem primer4_vsota {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (hi : iIndepFun X P)
    (h : ∀ i, Zvezna P (X i) (fexp (1 / 2))) : ∫ ω, S X 100 ω ∂P = 100 * 2 ∧ (100 * 2 : ℝ) = 200 ∧
    sd P (S X 100) = 2 * √100 ∧ 2 * √(100 : ℝ) = 20 := by
  have z : Zap P X 2 (2 ^ 2) := by
    refine ⟨hi, fun i => ((h i).D (fexp_int _ (by norm_num) 2)).1, fun i => ?_, fun i => ?_⟩
    · rw [(exp_ED (by norm_num) (h i)).1]; norm_num
    · rw [(exp_ED (by norm_num) (h i)).2.2]; norm_num
  obtain ⟨-, a, b⟩ := z.vsota 100
  refine ⟨by rw [a]; norm_num, by norm_num, ?_, by rw [koreni.1]; norm_num⟩
  rw [sd, b, koreni.1, show ((100 : ℕ) * 2 ^ 2 : ℝ) = (2 * 10) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
example := by
  have h := zExp (1 / 2) (by norm_num)
  have := h.mera
  have hp := fun i : ℕ => measurePreserving_eval_infinitePi (fun _ : ℕ =>
    (volume : Measure ℝ).withDensity fun x => ENNReal.ofReal (fexp (1 / 2) x)) i
  exact primer4_vsota (mI ((volume : Measure ℝ).withDensity fun x => ENNReal.ofReal (fexp (1 / 2) x))) (fun i ω => ω i)
    (iIndepFun_infinitePi (X := fun _ x => x) fun _ => measurable_id)
    (fun i => ⟨inferInstance, (hp i).measurable, h.gostota, h.nenegativna, (hp i).map_eq⟩)

/-- Primer 4, odgovor.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#primer4-odgovor
besedilo: »Meja je pri $z = \frac{230 - 200}{20} = 1{,}5$, zato  $$\begin{aligned}P(S_n > 230) &\approx 1 - 0{,}9332 \\ &= 0{,}0668\end{aligned}$$« -/
theorem primer4_odgovor : ((230 - 200) / 20 : ℝ) = 1.5 ∧ (1 - 0.9332 : ℝ) = 0.0668 ∧ |(1 - Fi 1.5) - 0.0668| < 0.00005 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [Fi_tab.2.1.1, Fi_tab.2.1.2]

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: deljenje z n; za desetkrat manjši odklon stokrat več meritev.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#napaka-koren
besedilo: »Disperzija povprečja je $\frac{\sigma^2}{n}$, zato je odklon $\frac{\sigma}{\sqrt{n}}$. Za desetkrat manjši odklon potrebuješ stokrat več meritev.« -/
theorem napaka_koren (σ : ℝ) (hσ : 0 < σ) (n m : ℕ) (hn : 0 < n) (hm : 0 < m) : √(σ ^ 2 / n) = σ / √n ∧
    (σ / √m = σ / √n / 10 ↔ m = 100 * n) := by
  have a : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
  have b : 0 < √(m : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hm)
  refine ⟨by rw [Real.sqrt_div (sq_nonneg σ), Real.sqrt_sq hσ.le], ?_⟩
  rw [div_div, div_eq_div_iff b.ne' (by positivity), mul_right_inj' hσ.ne']
  constructor <;> intro h
  · have : (m : ℝ) = 100 * n := by
      rw [← Real.sq_sqrt m.cast_nonneg, ← h, mul_pow, Real.sq_sqrt n.cast_nonneg]; ring
    exact_mod_cast this
  · rw [h]; push_cast; rw [Real.sqrt_mul (by norm_num), koreni.1, mul_comm]
example := napaka_koren 2 two_pos 1 100 (by norm_num) (by norm_num)

/-- Pogosta napaka: odklon vsote raste, odklon povprečja pada.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#napaka-vsota
besedilo: »Odklon vsote je $\sigma\sqrt{n}$ in raste, odklon povprečja pada.« -/
theorem napaka_vsota {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Zap P X μ (σ ^ 2)) (n m : ℕ) (hn : 0 < n) (hnm : n < m) : sd P (S X n) = σ * √n ∧
    sd P (S X n) < sd P (S X m) ∧ sd P (pov X m) < sd P (pov X n) := by
  have a : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
  have b : √(n : ℝ) < √m := Real.sqrt_lt_sqrt n.cast_nonneg (by exact_mod_cast hnm)
  have c : ∀ k, sd P (S X k) = σ * √k := fun k => by
    rw [sd, (h.vsota k).2.2, Real.sqrt_mul k.cast_nonneg, Real.sqrt_sq hσ.le, mul_comm]
  refine ⟨c n, by rw [c, c]; exact mul_lt_mul_of_pos_left b hσ, ?_⟩
  rw [(povprecje P X μ σ hσ.le h n hn).2.2.2, (povprecje P X μ σ hσ.le h m (hn.trans hnm)).2.2.2]
  exact div_lt_div_of_pos_left hσ a b
example := napaka_vsota _ _ 1 2 two_pos ((zN 1 2).zap) 1 4 (by norm_num) (by norm_num)

/-- Pogosta napaka: pri zamiku ničle b se povprečje približa μ + b, ne μ.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#napaka-zamik
besedilo: »Povprečje meritev z istim zamikom ničle se ne približa pravi vrednosti, ampak zamaknjeni.« -/
theorem napaka_zamik {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ b : ℝ)
    (hb : b ≠ 0) (h : Zap P X μ (σ ^ 2)) :
    (∀ ε > 0, Tendsto (fun n => P.real {ω | |pov (fun i ω => X i ω + b) n ω - (μ + b)| ≥ ε}) atTop (𝓝 0)) ∧
    Tendsto (fun n => P.real {ω | |pov (fun i ω => X i ω + b) n ω - μ| ≥ |b| / 2}) atTop (𝓝 1) := by
  have z : Zap P (fun i ω => X i ω + b) (μ + b) (σ ^ 2) := by
    refine ⟨h.neodvisne.comp (fun _ x => x + b) fun _ => by fun_prop, fun i => (h.kvadrat i).add (memLp_const b), fun i => ?_,
      fun i => ?_⟩
    · rw [integral_add ((h.kvadrat i).integrable one_le_two) (integrable_const _), h.pricakovana i]; simp
    · rw [variance_add_const (h.kvadrat i).aestronglyMeasurable, h.disperzija i]
  have hb' : 0 < |b| / 2 := by have := abs_pos.mpr hb; linarith
  refine ⟨fun ε hε => z.zvs hε, ?_⟩
  have t := (z.zvs hb').const_sub 1
  rw [sub_zero] at t
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le t tendsto_const_nhds (fun n => ?_) fun n => measureReal_le_one
  have u : (1 : ℝ) ≤ P.real {ω | |b| / 2 ≤ |pov (fun i ω => X i ω + b) n ω - (μ + b)|} +
      P.real {ω | |pov (fun i ω => X i ω + b) n ω - μ| ≥ |b| / 2} := by
    rw [← probReal_univ (μ := P)]
    refine le_trans (measureReal_mono fun ω _ => ?_) (measureReal_union_le _ _)
    by_contra q
    rw [Set.mem_union, not_or] at q
    have q1 : |pov (fun i ω => X i ω + b) n ω - (μ + b)| < |b| / 2 := not_le.mp fun a => q.1 a
    have q2 : |pov (fun i ω => X i ω + b) n ω - μ| < |b| / 2 := not_le.mp fun a => q.2 a
    have q4 := abs_sub (pov (fun i ω => X i ω + b) n ω - μ) (pov (fun i ω => X i ω + b) n ω - (μ + b))
    rw [show pov (fun i ω => X i ω + b) n ω - μ - (pov (fun i ω => X i ω + b) n ω - (μ + b)) = b by ring] at q4
    linarith
  linarith
example := napaka_zamik _ _ 1 2 3 (by norm_num) ((zN 1 2).zap)

/-- Povzetek: zakon velikih števil in centralni limitni izrek skupaj.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#povzetek
besedilo: »$\bar X_n$ v verjetnosti konvergira k $\mu$, relativna frekvenca pa k $p$. - **Centralni limitni izrek:** za neodvisne, enako porazdeljene spremenljivke s končno pozitivno disperzijo je pri velikem $n$ $$S_n \approx N(n\mu,\ \sigma\sqrt{n})$$« -/
theorem povzetek {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ) (hσ : 0 < σ)
    (h : Enake P X μ (σ ^ 2)) : (∀ ε > 0, Tendsto (fun n => P.real {ω | |pov X n ω - μ| ≥ ε}) atTop (𝓝 0)) ∧
    (∀ p, Ber P X p → ∀ ε > 0, Tendsto (fun n => P.real {ω | |S X n ω / n - p| ≥ ε}) atTop (𝓝 0)) ∧
    ∀ z, Tendsto (fun n : ℕ => P.real {ω | S X n ω ≤ n * μ + z * (σ * √n)}) atTop (𝓝 (Fi z)) :=
  ⟨fun _ hε => h.zap.zvs hε, fun p hp => (bernoulli P X p hp).2.2.2, fun z => ((cli_povprecje P X μ σ hσ h).2.2 z).1⟩
example := povzetek _ _ 1 2 two_pos (zN 1 2)
example := (povzetek _ _ (1 / 2) (1 / 2) (by norm_num)
  (by have := zB.zap; norm_num at this ⊢; exact this)).2.1 (1 / 2) zB

/-! ## Naloga 1: detektor sevanja -/

/-- Pomožno: priča za neodvisna Poissonova števila.
pomozno -/
theorem zPo (r : ℝ≥0) : iIndepFun (fun (i : ℕ) (ω : ℕ → ℕ) => ω i) (mI (poissonMeasure r)) ∧
    ∀ i : ℕ, HasLaw (fun ω : ℕ → ℕ => ω i) (poissonMeasure r) (mI (poissonMeasure r)) := by
  have hp := fun i : ℕ => measurePreserving_eval_infinitePi (fun _ : ℕ => poissonMeasure r) i
  exact ⟨iIndepFun_infinitePi (X := fun _ x => x) fun _ => measurable_id, fun i => ⟨(hp i).measurable.aemeasurable, (hp i).map_eq⟩⟩

/-- Pomožno: neodvisna Poissonova števila so zaporedje z μ = σ² = r.
pomozno -/
theorem poi_zap {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {N : ℕ → Ω → ℕ} {r : ℝ≥0} (hi : iIndepFun N P)
    (h : ∀ i, HasLaw (N i) (poissonMeasure r) P) : Enake P (fun i ω => (N i ω : ℝ)) r r := by
  have m : Measurable fun n : ℕ => (n : ℝ) := Measurable.of_discrete
  refine ⟨⟨hi.comp (fun _ n => (n : ℝ)) fun _ => m, fun i => (poi_ED P (N i) r (h i)).2.2.2, fun i => (poi_ED P (N i) r (h i)).2.1,
    fun i => (poi_ED P (N i) r (h i)).2.2.1⟩, fun i => ?_⟩
  have a : IdentDistrib (N i) (N 0) P P := ⟨(h i).aemeasurable, (h 0).aemeasurable, by rw [(h i).map_eq, (h 0).map_eq]⟩
  exact a.comp m

/-- Naloga 1, korak 1: pri Poissonovi porazdelitvi sta E in D enaki.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga1-poisson
besedilo: »Število sunkov v 100 s je vsota 100 neodvisnih Poissonovih števil po 1 s, zato velja CLI. Pri Poissonovi porazdelitvi sta pričakovana vrednost in disperzija enaki.« -/
theorem naloga1_poisson {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (N : ℕ → Ω → ℕ) (r : ℝ≥0)
    (hr : 0 < r) (hi : iIndepFun N P) (h : ∀ i, HasLaw (N i) (poissonMeasure r) P) :
    (∀ i, ∫ ω, (N i ω : ℝ) ∂P = r ∧ Var[fun ω => (N i ω : ℝ); P] = r) ∧
    ∀ z, Tendsto (fun n : ℕ => P.real {ω | (S (fun i ω => (N i ω : ℝ)) n ω - n * r) / (√r * √n) ≤ z}) atTop (𝓝 (Fi z)) := by
  have e := poi_zap hi h
  have q : Enake P (fun i ω => (N i ω : ℝ)) r (√(r : ℝ) ^ 2) := by rw [Real.sq_sqrt r.coe_nonneg]; exact e
  exact ⟨fun i => ⟨e.zap.pricakovana i, e.zap.disperzija i⟩, fun z => (q.cli_Fi (Real.sqrt_pos.mpr (by exact_mod_cast hr)) z).1⟩
example := naloga1_poisson _ _ 4 (by norm_num) ((zPo 4).1) ((zPo 4).2)

/-- Naloga 1a, korak 2: brez vira.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga1-ozadje
besedilo: »Brez vira je pričakovana vrednost $4 \cdot 100 = 400$, odklon $\sqrt{400} = 20$.« -/
theorem naloga1_ozadje {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (N : ℕ → Ω → ℕ)
    (hi : iIndepFun N P) (h : ∀ i, HasLaw (N i) (poissonMeasure 4) P) : ∫ ω, S (fun i ω => (N i ω : ℝ)) 100 ω ∂P = 4 * 100 ∧
    (4 * 100 : ℝ) = 400 ∧ sd P (S (fun i ω => (N i ω : ℝ)) 100) = √400 ∧ √(400 : ℝ) = 20 := by
  obtain ⟨-, a, b⟩ := (poi_zap hi h).zap.vsota 100
  refine ⟨by rw [a]; norm_num, by norm_num, ?_, koreni.2.2.2.2.1⟩
  rw [sd, b]; norm_num
example := naloga1_ozadje _ _ ((zPo 4).1) ((zPo 4).2)

/-- Naloga 1a, koraka 2 in 3: najmanjši prag je c = 448 (tudi z natančno Φ).
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga1-prag
besedilo: »Zahteva: $\frac{c - 0{,}5 - 400}{20} \ge 2{,}326$. 3. Sledi $$\begin{aligned}c &\ge 400{,}5 + 20 \cdot 2{,}326 \\ &= 447{,}02\end{aligned}$$ Najmanjše celo število je $c = 448$.« -/
theorem naloga1_prag : (∀ c : ℝ, (c - 0.5 - 400) / 20 ≥ 2.326 ↔ c ≥ 400.5 + 20 * 2.326) ∧ (400.5 + 20 * 2.326 : ℝ) = 447.02 ∧
    (∀ c : ℕ, (c : ℝ) ≥ 447.02 ↔ 448 ≤ c) ∧ ∀ c : ℕ, 1 - Fi (((c : ℝ) - 0.5 - 400) / 20) ≤ 0.01 ↔ 448 ≤ c := by
  refine ⟨fun c => ?_, by norm_num, fun c => ⟨fun h => ?_, fun h => ?_⟩, fun c => ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [ge_iff_le, le_div_iff₀ (by norm_num)]; constructor <;> intro <;> linarith
  · by_contra q
    have : (c : ℝ) ≤ 447 := by exact_mod_cast (by omega : c ≤ 447)
    linarith
  · have : (448 : ℝ) ≤ c := by exact_mod_cast h
    linarith
  · by_contra q
    have a : (c : ℝ) ≤ 447 := by exact_mod_cast (by omega : c ≤ 447)
    have b := Fi_mono (((c : ℝ) - 0.5 - 400) / 20) 2.325 (by rw [div_le_iff₀ (by norm_num)]; linarith)
    linarith [Fi_tab2.2.2.2.1]
  · have a : (448 : ℝ) ≤ c := by exact_mod_cast h
    have b := Fi_mono 2.375 (((c : ℝ) - 0.5 - 400) / 20) (by rw [le_div_iff₀ (by norm_num)]; linarith)
    linarith [Fi_tab2.2.2.2.2.1]

/-- Tabelirane vrednosti Φ(2,326), Φ(1,645) in Φ(0,12).
pomozno – vrednosti so podane kot podatek -/
theorem naloga1_vrednosti : |Fi 2.326 - 0.99| < 0.00005 ∧ |Fi 1.645 - 0.95| < 0.00005 ∧ |Fi 0.12 - 0.5478| < 0.00005 := by
  obtain ⟨a, b, c, -⟩ := Fi_tab2
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2, c.1, c.2]

/-- Naloga 1b: z virom je število sunkov v 100 s vsota Poissonovih s parametrom 4,5.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga1-vir
besedilo: »Z virom je pričakovana vrednost $4{,}5 \cdot 100 = 450$, odklon $\sqrt{450} \approx 21{,}21$.« -/
theorem naloga1_vir {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (N : ℕ → Ω → ℕ) (r : ℝ≥0)
    (hr : (r : ℝ) = 4.5) (hi : iIndepFun N P) (h : ∀ i, HasLaw (N i) (poissonMeasure r) P) :
    ∫ ω, S (fun i ω => (N i ω : ℝ)) 100 ω ∂P = 4.5 * 100 ∧ (4.5 * 100 : ℝ) = 450 ∧
    sd P (S (fun i ω => (N i ω : ℝ)) 100) = √450 ∧ |√450 - 21.21| < 0.005 := by
  obtain ⟨-, a, b⟩ := (poi_zap hi h).zap.vsota 100
  have k := koren 450 21.213 21.214 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [a, hr]; norm_num, by norm_num, ?_, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩
  rw [sd, b, hr]; norm_num
example := naloga1_vir _ _ (9 / 2) (by norm_num) ((zPo (9 / 2)).1) ((zPo (9 / 2)).2)

/-- Naloga 1b: moč alarma.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga1-odkritje
besedilo: »Z virom je pričakovana vrednost $4{,}5 \cdot 100 = 450$, odklon $\sqrt{450} \approx 21{,}21$. Meja s popravkom, $448 - 0{,}5$, je pri $z = \frac{447{,}5 - 450}{21{,}21} \approx -0{,}12$. Verjetnost odkritja je $$\begin{aligned}1 - \Phi(-0{,}12) &= \Phi(0{,}12) \\ &\approx 0{,}548\end{aligned}$$« -/
theorem naloga1_odkritje : (4.5 * 100 : ℝ) = 450 ∧ |√450 - 21.21| < 0.005 ∧ |((447.5 - 450) / 21.21 : ℝ) - (-0.12)| < 0.005 ∧
    |((447.5 - 450) / √450 : ℝ) - (-0.12)| < 0.005 ∧ 1 - Fi (-0.12) = Fi 0.12 ∧ |Fi 0.12 - 0.548| < 0.0005 := by
  have k := koren 450 21.213 21.214 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have p : 0 < √(450 : ℝ) := by linarith [k.1]
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by rw [abs_lt]; norm_num, ?_, by rw [Fi_sim]; ring, ?_⟩
  · rw [abs_lt]
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith [k.1, k.2]
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith [k.1, k.2]
  · rw [abs_lt]; constructor <;> linarith [Fi_tab2.2.2.1.1, Fi_tab2.2.2.1.2]

/-- Naloga 1c, korak 5: obe zahtevi določata isto mejo; pogoja pomenita Φ-vrednosti 0,99 in 0,95.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga1-meja
besedilo: »Ista meja je torej hkrati $4t + 2{,}326\sqrt{4t}$ (lažni alarm) in $4{,}5t - 1{,}645\sqrt{4{,}5t}$ (odkritje).« -/
theorem naloga1_meja (t m : ℝ) (ht : 0 < t) : ((m - 4 * t) / √(4 * t) = 2.326 ↔ m = 4 * t + 2.326 * √(4 * t)) ∧
    ((m - 4.5 * t) / √(4.5 * t) = -1.645 ↔ m = 4.5 * t - 1.645 * √(4.5 * t)) := by
  have a : 0 < √(4 * t) := Real.sqrt_pos.mpr (by positivity)
  have b : 0 < √(4.5 * t) := Real.sqrt_pos.mpr (by positivity)
  rw [div_eq_iff a.ne', div_eq_iff b.ne']
  constructor <;> constructor <;> intro <;> linarith
example := naloga1_meja 265 1136 (by norm_num)

/-- Naloga 1c, korak 6.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga1-enacba
besedilo: »$$\begin{aligned}0{,}5\sqrt{t} &= 2{,}326 \cdot 2 \\ &\quad + 1{,}645 \cdot \sqrt{4{,}5} \\ &\approx 8{,}142\end{aligned}$$« -/
theorem naloga1_enacba (t : ℝ) (ht : 0 < t) : (4 * t + 2.326 * √(4 * t) = 4.5 * t - 1.645 * √(4.5 * t) ↔
    0.5 * √t = 2.326 * 2 + 1.645 * √4.5) ∧ |(2.326 * 2 + 1.645 * √4.5) - 8.142| < 0.0005 := by
  have k := koren 4.5 2.1213 2.1214 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have s : 0 < √t := Real.sqrt_pos.mpr ht
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩
  rw [Real.sqrt_mul (by norm_num) t, Real.sqrt_mul (by norm_num) t, koreni.2.2.1]
  have e : √t * √t = t := Real.mul_self_sqrt ht.le
  constructor <;> intro h
  · have h1 : √t * (0.5 * √t) = √t * (2.326 * 2 + 1.645 * √4.5) := by linear_combination 0.5 * e - h
    exact mul_left_cancel₀ s.ne' h1
  · linear_combination 0.5 * e - √t * h
example := naloga1_enacba 1 one_pos

/-- Naloga 1c, korak 7: čas merjenja.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga1-cas
besedilo: »Dobimo $\sqrt{t} \approx 16{,}28$ in $t \approx 265$ s.« -/
theorem naloga1_cas (t : ℝ) (ht : 0 < t) (h : 4 * t + 2.326 * √(4 * t) = 4.5 * t - 1.645 * √(4.5 * t)) :
    |√t - 16.28| < 0.005 ∧ |t - 265| < 0.5 := by
  have a := (naloga1_enacba t ht).1.mp h
  have k := koren 4.5 2.1213 2.12133 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b1 : 16.2828 < √t := by linarith [k.1]
  have b2 : √t < 16.2834 := by linarith [k.2]
  have e : √t * √t = t := Real.mul_self_sqrt ht.le
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_lt]; constructor <;> nlinarith
example := naloga1_cas ((2 * (2.326 * 2 + 1.645 * √4.5)) ^ 2) (by positivity)
  ((naloga1_enacba _ (by positivity)).1.mpr (by rw [Real.sqrt_sq (by positivity)]; ring))

/-- Naloga 1, odgovor: delež odkritij 55 %.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga1-odgovor
besedilo: »Odgovor: alarm pri 448 sunkih odkrije vir le v približno 55 % primerov« -/
theorem naloga1_odgovor : |(1 - Fi ((448 - 0.5 - 450) / √450)) - 0.55| < 0.005 := by
  have k := koren 450 21.213 21.214 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have p : 0 < √(450 : ℝ) := by linarith [k.1]
  have e : (448 - 0.5 - 450 : ℝ) / √450 = -(2.5 / √450) := by ring
  rw [e, Fi_sim]
  have a := Fi_mono 0.1178 (2.5 / √450) (by rw [le_div_iff₀ p]; linarith [k.2])
  have b := Fi_mono (2.5 / √450) 0.1179 (by rw [div_le_iff₀ p]; linarith [k.1])
  rw [abs_lt]; constructor <;> linarith [Fi_tab2.2.2.2.2.2.1, Fi_tab2.2.2.2.2.2.2]

/-! ## Naloga 2: šibki zakon -/

/-- Pomožno: Čebišev za paroma nekorelirane spremenljivke.
pomozno -/
theorem nekor {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {μ v : ℝ}
    (h2 : ∀ i, MemLp (X i) 2 P) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) (hD : ∀ i, Var[X i; P] = v)
    (hK : ∀ i j, i ≠ j → cov[X i, X j; P] = 0) (n : ℕ) (hn : 0 < n) : MemLp (pov X n) 2 P ∧ ∫ ω, pov X n ω ∂P = μ ∧
    Var[pov X n; P] = v / n := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have e : pov X n = fun ω => (n : ℝ)⁻¹ * S X n ω := by ext ω; rw [pov]; ring
  have m : MemLp (S X n) 2 P := by unfold S; exact memLp_finsetSum _ fun i _ => h2 i
  have s : Var[S X n; P] = n * v := by
    unfold S
    rw [variance_fun_sum' fun i _ => h2 i, Finset.sum_congr rfl fun i hi => (Finset.sum_eq_single_of_mem i hi fun j _ hj =>
      hK i j hj.symm).trans ((covariance_self (h2 i).aemeasurable).trans (hD i))]
    simp
  refine ⟨by rw [e]; exact m.const_mul _, ?_, by rw [e, variance_const_mul, s]; field_simp⟩
  rw [e, integral_const_mul]; unfold S
  rw [integral_finsetSum _ fun i _ => (h2 i).integrable one_le_two, Finset.sum_congr rfl fun i _ => hE i]
  simp; field_simp

/-- Naloga 2, korak 1: izrek.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga2-izrek
besedilo: »Izrek: če so $X_1, X_2, \dots$ neodvisne z enako pričakovano vrednostjo $\mu$ in enako končno disperzijo $\sigma^2$, gre $P(|\bar X_n - \mu| \ge \varepsilon)$ proti 0 za vsak $\varepsilon > 0$.« -/
theorem naloga2_izrek {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ)
    (h : Zap P X μ (σ ^ 2)) (ε : ℝ) (hε : 0 < ε) : Tendsto (fun n => P.real {ω | |pov X n ω - μ| ≥ ε}) atTop (𝓝 0) := h.zvs hε
example := naloga2_izrek _ _ 1 2 ((zN 1 2).zap) 0.1 (by norm_num)

/-- Naloga 2, korak 2: E(X̄) = μ brez neodvisnosti.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga2-pricakovana
besedilo: »Po linearnosti je $E(\bar X_n) = \mu$; tu neodvisnosti ne potrebujemo.« -/
theorem naloga2_pricakovana {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : ℕ → Ω → ℝ) (μ : ℝ)
    (hi : ∀ i, Integrable (X i) P) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) (n : ℕ) (hn : 0 < n) : ∫ ω, pov X n ω ∂P = μ := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  simp only [pov, S]
  rw [integral_div, integral_finsetSum _ fun i _ => hi i, Finset.sum_congr rfl fun i _ => hE i]
  simp [h0]
example := naloga2_pricakovana (Measure.dirac ()) (fun _ _ => 3) 3 (fun _ => integrable_const _) (fun _ => by simp) 5 (by norm_num)

/-- Naloga 2, korak 3: neodvisnost izniči kovariance.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga2-disperzija
besedilo: »Pri disperziji neodvisnost izniči kovariance: $D(\bar X_n) = \frac{1}{n^2} \cdot n\sigma^2 = \frac{\sigma^2}{n}$.« -/
theorem naloga2_disperzija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ)
    (h : Zap P X μ (σ ^ 2)) (n : ℕ) (hn : 0 < n) : (∀ i j, i ≠ j → cov[X i, X j; P] = 0) ∧
    Var[pov X n; P] = 1 / n ^ 2 * (n * σ ^ 2) ∧ 1 / (n : ℝ) ^ 2 * (n * σ ^ 2) = σ ^ 2 / n := by
  have h0 : (n : ℝ) ≠ 0 := by positivity
  have e : 1 / (n : ℝ) ^ 2 * (n * σ ^ 2) = σ ^ 2 / n := by field_simp
  exact ⟨fun i j hij => (h.neodvisne.indepFun hij).covariance_eq_zero (h.kvadrat i) (h.kvadrat j),
    by rw [e]; exact (h.povp n hn).2.2, e⟩
example := naloga2_disperzija _ _ 1 2 ((zN 1 2).zap) 4 (by norm_num)

/-- Naloga 2, korak 5: zadošča paroma nekoreliranost.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga2-nekorelirane
besedilo: »Neodvisnost smo uporabili samo v točki 3, zato zadošča, da so spremenljivke paroma nekorelirane.« -/
theorem naloga2_nekorelirane {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ)
    (h2 : ∀ i, MemLp (X i) 2 P) (hE : ∀ i, ∫ ω, X i ω ∂P = μ) (hD : ∀ i, Var[X i; P] = σ ^ 2)
    (hK : ∀ i j, i ≠ j → cov[X i, X j; P] = 0) (ε : ℝ) (hε : 0 < ε) :
    Tendsto (fun n => P.real {ω | |pov X n ω - μ| ≥ ε}) atTop (𝓝 0) := by
  have h1 : Tendsto (fun n : ℕ => σ ^ 2 / (n : ℝ) / ε ^ 2) atTop (𝓝 0) := by
    simpa using (tendsto_const_div_atTop_nhds_zero_nat (σ ^ 2)).div_const (ε ^ 2)
  refine squeeze_zero' (Eventually.of_forall fun _ => measureReal_nonneg) ?_ h1
  filter_upwards [eventually_gt_atTop 0] with n hn
  obtain ⟨a, b, c⟩ := nekor h2 hE hD hK n hn
  have d := ceb a hε
  rw [b, c] at d
  exact d
example := naloga2_nekorelirane (Measure.dirac ()) (fun _ _ => 3) 3 0 (fun _ => memLp_const 3) (fun _ => by simp)
  (fun _ => by rw [variance_dirac]; norm_num) (fun _ _ _ => by simp) 1 one_pos

/-- Naloga 2, korak 6: 180 vzorcev.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga2-nitrat
besedilo: »Za reko mora veljati $\frac{3^2}{n \cdot 1^2} \le 0{,}05$, torej $n \ge \frac{9}{0{,}05} = 180$ vzorcev.« -/
theorem naloga2_nitrat {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ : ℝ)
    (h : Zap P X μ (3 ^ 2)) (n : ℕ) (hn : 0 < n) : ((3 ^ 2 / (n * 1 ^ 2) : ℝ) ≤ 0.05 ↔ 9 / 0.05 ≤ (n : ℝ)) ∧
    (9 / 0.05 : ℝ) = 180 ∧ (180 ≤ n → P.real {ω | |pov X n ω - μ| ≥ 1} ≤ 0.05) := by
  have a : (0 : ℝ) < n := by exact_mod_cast hn
  have c : (3 ^ 2 / (n * 1 ^ 2) : ℝ) ≤ 0.05 ↔ 9 / 0.05 ≤ (n : ℝ) := by
    rw [div_le_iff₀ (by positivity), div_le_iff₀ (by norm_num)]; constructor <;> intro <;> linarith
  refine ⟨c, by norm_num, fun d => (h.ceb n hn one_pos).trans (c.mpr ?_)⟩
  have : (180 : ℝ) ≤ n := by exact_mod_cast d
  norm_num; linarith
example := (naloga2_nitrat _ _ 1 ((zN 1 3).zap) 180 (by norm_num)).2.2 le_rfl

/-- Naloga 2, korak 7: pozitivne kovariance povečajo disperzijo povprečja.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga2-kovariance
besedilo: »Vzorci, vzeti v isti uri, imajo pozitivne kovariance. Disperzija povprečja je tedaj večja od $\frac{\sigma^2}{n}$« -/
theorem naloga2_kovariance {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (σ : ℝ)
    (h2 : ∀ i, MemLp (X i) 2 P) (hD : ∀ i, Var[X i; P] = σ ^ 2) (hK : ∀ i j, i ≠ j → 0 < cov[X i, X j; P]) (n : ℕ)
    (hn : 2 ≤ n) : σ ^ 2 / n < Var[pov X n; P] := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have e : pov X n = fun ω => (n : ℝ)⁻¹ * S X n ω := by ext ω; rw [pov]; ring
  have s : n * σ ^ 2 < Var[S X n; P] := by
    unfold S
    rw [variance_fun_sum' fun i _ => h2 i]
    have a : (n : ℝ) * σ ^ 2 = ∑ i ∈ Finset.range n, Var[X i; P] := by rw [Finset.sum_congr rfl fun i _ => hD i]; simp
    rw [a]
    have q : ∀ i j, 0 ≤ cov[X i, X j; P] := by
      intro i j
      by_cases hij : i = j
      · subst hij; rw [covariance_self (h2 i).aemeasurable]; exact variance_nonneg _ _
      · exact (hK i j hij).le
    have t : ∀ i ∈ Finset.range n, Var[X i; P] < ∑ j ∈ Finset.range n, cov[X i, X j; P] := by
      intro i hi
      obtain ⟨j, hj, hij⟩ : ∃ j ∈ Finset.range n, j ≠ i := by
        by_cases c : i = 0
        · exact ⟨1, Finset.mem_range.mpr (by omega), by omega⟩
        · exact ⟨0, Finset.mem_range.mpr (by omega), fun d => c d.symm⟩
      rw [← covariance_self (h2 i).aemeasurable]
      exact Finset.single_lt_sum hij hi hj (hK i j hij.symm) fun k _ _ => q i k
    exact Finset.sum_lt_sum_of_nonempty ⟨0, Finset.mem_range.mpr (by omega)⟩ t
  rw [e, variance_const_mul, div_lt_iff₀ h0]
  have : (n : ℝ)⁻¹ ^ 2 * Var[S X n; P] * n = Var[S X n; P] / n := by field_simp
  rw [this, lt_div_iff₀ h0]; linarith
example := by
  have h : MemLp (fun x : ℝ => x) 2 (gaussianReal 0 1) := memLp_id_gaussianReal' 2 (by norm_num)
  have v : Var[fun x : ℝ => x; gaussianReal 0 1] = 1 ^ 2 := by rw [variance_fun_id_gaussianReal]; norm_num
  exact naloga2_kovariance (gaussianReal 0 1) (fun _ x => x) 1 (fun _ => h) (fun _ => v)
    (fun _ _ _ => by rw [covariance_self h.aemeasurable, v]; norm_num) 2 le_rfl

/-! ## Naloga 3: naključni biti -/

/-- Pomožno: verjetnost, da se vsota od nμ razlikuje za največ c, gre proti 0.
pomozno -/
theorem Enake.pas {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {μ σ : ℝ}
    (h : Enake P X μ (σ ^ 2)) (hσ : 0 < σ) (c : ℝ) :
    (∀ δ > 0, ∀ᶠ n : ℕ in atTop, P.real {ω | |S X n ω - n * μ| ≤ c} ≤ P.real {ω | |(S X n ω - n * μ) / (σ * √n)| ≤ δ}) ∧
    Tendsto (fun n : ℕ => P.real {ω | |S X n ω - n * μ| ≤ c}) atTop (𝓝 0) := by
  have a : ∀ δ > 0, ∀ᶠ n : ℕ in atTop,
      P.real {ω | |S X n ω - n * μ| ≤ c} ≤ P.real {ω | |(S X n ω - n * μ) / (σ * √n)| ≤ δ} := by
    intro δ hδ
    have t : Tendsto (fun n : ℕ => δ * σ * √(n : ℝ)) atTop atTop :=
      (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop).const_mul_atTop (by positivity)
    filter_upwards [t.eventually_ge_atTop c, eventually_gt_atTop 0] with n h1 hn
    have s : 0 < σ * √(n : ℝ) := mul_pos hσ (Real.sqrt_pos.mpr (by exact_mod_cast hn))
    refine measureReal_mono fun ω hω => ?_
    have hω' : |S X n ω - n * μ| ≤ c := hω
    change |(S X n ω - n * μ) / (σ * √n)| ≤ δ
    rw [abs_div, abs_of_pos s, div_le_iff₀ s]; linarith
  refine ⟨a, ?_⟩
  rw [Metric.tendsto_atTop']
  intro ε hε
  have z : Tendsto (fun δ => 2 * Fi δ - 1) (𝓝[>] 0) (𝓝 0) := by
    have u : Continuous fun δ => 2 * Fi δ - 1 := (Fi_zv.const_mul 2).sub continuous_const
    have w := u.tendsto 0
    rw [Fi_0] at w; norm_num at w
    exact w.mono_left nhdsWithin_le_nhds
  obtain ⟨δ, h1, h2⟩ := ((z.eventually_lt_const hε).and self_mem_nhdsWithin).exists
  have b := (((h.cli_Fi hσ δ).2.2 h2).2.eventually_lt_const h1).and (a δ h2)
  obtain ⟨N, hN⟩ := eventually_atTop.mp b
  refine ⟨N, fun n hn => ?_⟩
  rw [Real.dist_eq, sub_zero, abs_of_nonneg measureReal_nonneg]
  exact (hN n hn.le).2.trans_lt (hN n hn.le).1

/-- Naloga 3, korak 2: disperzija in odklon števila enic.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga3-odklon
besedilo: »Disperzija števila enic je $n \cdot \frac{1}{2} \cdot \frac{1}{2} = \frac{n}{4}$, zato je odklon $\frac{\sqrt{n}}{2}$ in raste čez vse meje.« -/
theorem naloga3_odklon {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ)
    (h : Ber P X (1 / 2)) : (∀ n : ℕ, Var[S X n; P] = n * (1 / 2) * (1 / 2) ∧ (n * (1 / 2) * (1 / 2) : ℝ) = n / 4 ∧
      sd P (S X n) = √n / 2) ∧ Tendsto (fun n : ℕ => √(n : ℝ) / 2) atTop atTop := by
  refine ⟨fun n => ?_, (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop).atTop_div_const two_pos⟩
  have a : Var[S X n; P] = n * (1 / 2) * (1 / 2) := by rw [(h.zap.zap.vsota n).2.2]; ring
  refine ⟨a, by ring, ?_⟩
  rw [sd, a, show (n * (1 / 2) * (1 / 2) : ℝ) = n / 2 ^ 2 by ring, Real.sqrt_div n.cast_nonneg, Real.sqrt_sq two_pos.le]
example := naloga3_odklon _ _ zB

/-- Naloga 3, korak 3: ocena s standardizirano vsoto.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga3-ocena
besedilo: »Odstopanje 5 je $5 : \frac{\sqrt{n}}{2} = \frac{10}{\sqrt{n}}$ odklona, kar gre proti 0. Naj bo $\delta > 0$ poljuben. Ko je $\frac{10}{\sqrt{n}} \le \delta$, je iskana verjetnost največ verjetnost, da standardizirana vsota leži na $[-\delta, \delta]$. Ta gre po CLI proti $2\Phi(\delta) - 1$.« -/
theorem naloga3_ocena {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ)
    (h : Ber P X (1 / 2)) (δ : ℝ) (hδ : 0 < δ) : (∀ n : ℕ, 5 / (√(n : ℝ) / 2) = 10 / √n) ∧
    Tendsto (fun n : ℕ => 10 / √(n : ℝ)) atTop (𝓝 0) ∧
    (∀ n : ℕ, 0 < n → 10 / √(n : ℝ) ≤ δ → P.real {ω | |S X n ω - n / 2| ≤ 5} ≤ P.real {ω | |(S X n ω - n / 2) / (√n / 2)| ≤ δ}) ∧
    Tendsto (fun n : ℕ => P.real {ω | |(S X n ω - n / 2) / (√n / 2)| ≤ δ}) atTop (𝓝 (2 * Fi δ - 1)) := by
  have e : Enake P X (1 / 2) ((1 / 2) ^ 2) := by have := h.zap; norm_num at this ⊢; exact this
  refine ⟨fun n => by rw [div_div_eq_mul_div]; norm_num,
    (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop).const_div_atTop 10, fun n hn h1 => ?_, ?_⟩
  · have s : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
    rw [div_le_iff₀ s] at h1
    refine measureReal_mono fun ω hω => ?_
    have hω' : |S X n ω - n / 2| ≤ 5 := hω
    change |(S X n ω - n / 2) / (√n / 2)| ≤ δ
    rw [abs_div, abs_of_pos (by positivity : 0 < √(n : ℝ) / 2), div_le_iff₀ (by positivity)]; linarith
  · refine ((e.cli_Fi (by norm_num) δ).2.2 hδ).2.congr fun n => ?_
    rw [mul_one_div, one_div_mul_eq_div]
example := (naloga3_ocena _ _ zB 1 one_pos).2.2.1 100 (by norm_num) (by push_cast; rw [koreni.1]; norm_num)

/-- Naloga 3, sklep: verjetnost gre proti 0, zato trditev iz naloge ni pravilna.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#naloga3-sklep
besedilo: »Število $2\Phi(\delta) - 1$ je pri majhnem $\delta$ poljubno blizu 0, zato gre iskana verjetnost proti **0**, ne proti 1.« -/
theorem naloga3_sklep {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ)
    (h : Ber P X (1 / 2)) : Tendsto (fun δ => 2 * Fi δ - 1) (𝓝 0) (𝓝 0) ∧
    Tendsto (fun n : ℕ => P.real {ω | |S X n ω - n / 2| ≤ 5}) atTop (𝓝 0) ∧
    ¬ Tendsto (fun n : ℕ => P.real {ω | |S X n ω - n / 2| ≤ 5}) atTop (𝓝 1) := by
  have e : Enake P X (1 / 2) ((1 / 2) ^ 2) := by have := h.zap; norm_num at this ⊢; exact this
  have a : Tendsto (fun n : ℕ => P.real {ω | |S X n ω - n / 2| ≤ 5}) atTop (𝓝 0) := by
    refine (e.pas (by norm_num) 5).2.congr fun n => ?_
    rw [mul_one_div]
  refine ⟨?_, a, fun b => zero_ne_one (tendsto_nhds_unique a b)⟩
  have w := (show Continuous fun δ => 2 * Fi δ - 1 from (Fi_zv.const_mul 2).sub continuous_const).tendsto 0
  rw [Fi_0] at w; norm_num at w; exact w
example := naloga3_sklep _ _ zB

/-! ## Drugače -/

/-- Pomožno: ena in minus ena z verjetnostma 1/2, neodvisno (koraki v megli).
pomozno -/
theorem zKor : Zap (mI mK) (fun i ω => (![-1, 1] : Fin 2 → ℝ) (ω i)) 0 (1 ^ 2) := by
  have a := zB.zap.zap
  have e : (fun (i : ℕ) (ω : ℕ → Fin 2) => (![-1, 1] : Fin 2 → ℝ) (ω i)) = fun i ω => 2 * (![0, 1] : Fin 2 → ℝ) (ω i) + -1 := by
    ext i ω; generalize ω i = b; fin_cases b <;> norm_num
  rw [e]
  refine ⟨a.neodvisne.comp (fun _ x => 2 * x + -1) fun _ => by fun_prop, fun i => ((a.kvadrat i).const_mul 2).add (memLp_const _),
    fun i => ?_, fun i => ?_⟩
  · rw [integral_add (((a.kvadrat i).integrable one_le_two).const_mul 2) (integrable_const _), integral_const_mul, a.pricakovana i]
    simp
  · rw [variance_add_const ((a.kvadrat i).const_mul 2).aestronglyMeasurable, variance_const_mul, a.disperzija i]; norm_num

/-- Analogija: tipična oddaljenost je √n, tipičen povprečni korak 1/√n.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#analogija
besedilo: »Tipična oddaljenost je $\sqrt{n}$: po 100 korakih okrog 10, po 10 000 okrog 100. - **Povprečni korak** je $\frac{S_n}{n}$. Po 100 korakih je tipično velik 0,1, po 10 000 le še 0,01.« -/
theorem analogija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (h : Zap P X 0 (1 ^ 2)) :
    (∀ n : ℕ, sd P (S X n) = √n) ∧ sd P (S X 100) = 10 ∧ sd P (S X 10000) = 100 ∧ sd P (pov X 100) = 0.1 ∧
    sd P (pov X 10000) = 0.01 := by
  have a : ∀ n : ℕ, sd P (S X n) = √n := fun n => by rw [sd, (h.vsota n).2.2, one_pow, mul_one]
  have b := fun n (hn : 0 < n) => (povprecje P X 0 1 zero_le_one h n hn).2.2.2
  refine ⟨a, by rw [a]; exact_mod_cast koreni.1, by rw [a]; exact_mod_cast koreni.2.2.2.2.2.2, ?_, ?_⟩
  · rw [b 100 (by norm_num)]; push_cast; rw [koreni.1]; norm_num
  · rw [b 10000 (by norm_num)]; push_cast; rw [koreni.2.2.2.2.2.2]; norm_num
example := analogija _ _ zKor

/-- Relativni odklon Poissonovega štetja pri pričakovanih 100 kolonijah.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#kolonije
besedilo: »Pri 100 preštetih kolonijah je relativni odklon $\frac{1}{\sqrt{100}} = 10\,\%$« -/
theorem kolonije {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (N : Ω → ℕ) (h : HasLaw N (poissonMeasure 100) P) :
    sd P (fun ω => (N ω : ℝ)) / ∫ ω, (N ω : ℝ) ∂P = 1 / √100 ∧ (1 / √100 : ℝ) = 0.10 := by
  have e := poi_ED P N 100 h
  rw [sd, e.2.2.1, e.2.1]; push_cast; rw [koreni.1]; norm_num
example := kolonije (poissonMeasure 100) id HasLaw.id

/-- Povprečenje 16 ponovitev zmanjša šum na četrtino.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#osciloskop
besedilo: »Pri 16 ponovitvah se neodvisni šum zmanjša na četrtino.« -/
theorem osciloskop {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ) (hσ : 0 ≤ σ)
    (h : Zap P X μ (σ ^ 2)) : sd P (pov X 16) = σ / 4 := by
  rw [(povprecje P X μ σ hσ h 16 (by norm_num)).2.2.2]; push_cast; rw [koreni.2.2.2.2.2.1]
example := osciloskop _ _ 1 2 two_pos.le ((zN 1 2).zap)

/-- Momentno rodovna funkcija standardizirane vsote je produkt n enakih faktorjev M(t/√n).
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#mgf-produkt
besedilo: »Funkcija standardizirane vsote je zaradi neodvisnosti produkt $n$ enakih faktorjev« -/
theorem mgf_produkt {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (hm : ∀ i, Measurable (X i)) (h : Enake P X μ (σ ^ 2)) (n : ℕ) (t : ℝ) :
    mgf (fun ω => (S X n ω - n * μ) / (σ * √n)) P t = mgf (fun ω => (X 0 ω - μ) / σ) P (t / √n) ^ n := by
  have mg : Measurable fun x : ℝ => (x - μ) / σ := by fun_prop
  have e : (fun ω => (S X n ω - n * μ) / (σ * √n)) = fun ω => (√n)⁻¹ * (∑ k ∈ Finset.range n, fun ω => (X k ω - μ) / σ) ω := by
    ext ω; rw [stand X μ σ hσ, Finset.sum_apply]
  have s : mgf (∑ k ∈ Finset.range n, fun ω => (X k ω - μ) / σ) P ((√n)⁻¹ * t) =
      ∏ k ∈ Finset.range n, mgf (fun ω => (X k ω - μ) / σ) P ((√n)⁻¹ * t) :=
    (h.zap.neodvisne.comp (fun _ x => (x - μ) / σ) fun _ => mg).mgf_sum (fun i => mg.comp (hm i)) _
  have u : ∀ i, mgf (fun ω => (X i ω - μ) / σ) P ((√n)⁻¹ * t) = mgf (fun ω => (X 0 ω - μ) / σ) P ((√n)⁻¹ * t) := fun i =>
    (((h.enake i).comp mg).comp (u := fun y => Real.exp ((√n)⁻¹ * t * y)) (by fun_prop)).integral_eq
  rw [e, mgf_const_mul, s, Finset.prod_congr rfl fun i _ => u i, Finset.prod_const, Finset.card_range, div_eq_inv_mul]
example := mgf_produkt _ _ 1 2 two_pos (fun i => by fun_prop) (zN 1 2) 3 0.5

/-- Limita produktov: (1 + t²/(2n) + o(1/n))^n → e^(t²/2).
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#mgf-limita
besedilo: »$$\left(M\left(\frac{t}{\sqrt{n}}\right)\right)^n = \left(1 + \frac{t^2}{2n} + o\left(\frac{1}{n}\right)\right)^n \to e^{t^2/2}$$« -/
theorem mgf_limita (t : ℝ) (r : ℕ → ℝ) (hr : r =o[atTop] fun n : ℕ => 1 / (n : ℝ)) :
    Tendsto (fun n : ℕ => (1 + t ^ 2 / (2 * n) + r n) ^ n) atTop (𝓝 (Real.exp (t ^ 2 / 2))) := by
  have a : Tendsto (fun n : ℕ => (n : ℝ) * r n) atTop (𝓝 0) := by
    refine hr.tendsto_div_nhds_zero.congr fun n => ?_
    rw [div_div_eq_mul_div, div_one, mul_comm]
  have b : Tendsto (fun n : ℕ => (n : ℝ) * (t ^ 2 / (2 * n) + r n)) atTop (𝓝 (t ^ 2 / 2)) := by
    have c := a.const_add (t ^ 2 / 2)
    rw [add_zero] at c
    refine c.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    have : (n : ℝ) ≠ 0 := by positivity
    field_simp
  refine (Real.tendsto_one_add_pow_exp_of_tendsto b).congr fun n => ?_
  rw [add_assoc]
example := mgf_limita 1 (fun _ => 0) (Asymptotics.isLittleO_zero _ _)

/-- Limita je momentno rodovna funkcija standardne normalne porazdelitve.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#mgf-normalna
besedilo: »Limita je momentno rodovna funkcija standardne normalne porazdelitve.« -/
theorem mgf_normalna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (Z : Ω → ℝ) (h : HasLaw Z (gaussianReal 0 1) P) (t : ℝ) :
    mgf Z P t = Real.exp (t ^ 2 / 2) := by
  rw [mgf_gaussianReal h]; congr 1; simp
example := mgf_normalna (gaussianReal 0 1) id HasLaw.id 1

/-- Pomožno: |x| ≤ 1 + število naravnih n z n + 1 < |x|.
pomozno -/
theorem stej (x : ℝ) : ENNReal.ofReal |x| ≤ 1 + ∑' n : ℕ, {y : ℝ | (n : ℝ) + 1 < |y|}.indicator 1 x := by
  have h1 : ENNReal.ofReal |x| ≤ 1 + ((⌈|x|⌉₊ - 1 : ℕ) : ENNReal) := by
    refine (ENNReal.ofReal_le_ofReal (Nat.le_ceil |x|)).trans ?_
    rw [ENNReal.ofReal_natCast]
    exact_mod_cast (by omega : ⌈|x|⌉₊ ≤ 1 + (⌈|x|⌉₊ - 1))
  refine h1.trans (add_le_add le_rfl (le_trans ?_ (sum_le_tsum (Finset.range (⌈|x|⌉₊ - 1)))))
  have h0 : ∀ n ∈ Finset.range (⌈|x|⌉₊ - 1), {y : ℝ | (n : ℝ) + 1 < |y|}.indicator (1 : ℝ → ENNReal) x = 1 := by
    intro n hn
    refine Set.indicator_of_mem (show (n : ℝ) + 1 < |x| from ?_) 1
    have h2 : n + 1 < ⌈|x|⌉₊ := by have := Finset.mem_range.mp hn; omega
    have h3 := Nat.lt_ceil.mp h2
    push_cast at h3; exact h3
  rw [Finset.sum_congr rfl h0]; simp

/-- Pomožno: če povprečja skoraj gotovo konvergirajo, pričakovana vrednost obstaja (Borel–Cantelli).
pomozno -/
theorem krepki_obrat {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : ℕ → Ω → ℝ} {μ : ℝ}
    (hm : ∀ i, Measurable (X i)) (hi : iIndepFun X P) (hd : ∀ i, IdentDistrib (X i) (X 0) P P)
    (h : ∀ᵐ ω ∂P, Tendsto (fun n => pov X n ω) atTop (𝓝 μ)) : Integrable (X 0) P := by
  have hs : ∀ n : ℕ, MeasurableSet {y : ℝ | (n : ℝ) + 1 < |y|} := fun n => measurableSet_lt measurable_const measurable_id.abs
  have ha : ∀ᵐ ω ∂P, ω ∉ limsup (fun n : ℕ => X n ⁻¹' {y : ℝ | (n : ℝ) + 1 < |y|}) atTop := by
    filter_upwards [h] with ω hω
    have h1 : Tendsto (fun n : ℕ => pov X (n + 1) ω - pov X n ω * ((n : ℝ) / (n + 1))) atTop (𝓝 0) := by
      have := ((tendsto_add_atTop_iff_nat 1).mpr hω).sub (hω.mul (tendsto_natCast_div_add_atTop (1 : ℝ)))
      simpa using this
    have h2 := h1.eventually (Metric.ball_mem_nhds (0 : ℝ) one_pos)
    rw [mem_limsup_iff_frequently_mem, not_frequently]
    filter_upwards [h2, eventually_gt_atTop 0] with n hn h0
    have h0' : (0 : ℝ) < n := by exact_mod_cast h0
    have h3 : pov X (n + 1) ω - pov X n ω * ((n : ℝ) / (n + 1)) = X n ω / (n + 1) := by
      unfold pov S; rw [Finset.sum_range_succ]; push_cast; field_simp; ring
    rw [h3, dist_zero_right, Real.norm_eq_abs, abs_div, abs_of_pos (by linarith : (0 : ℝ) < n + 1),
      div_lt_one (by linarith)] at hn
    exact not_lt.mpr hn.le
  have ht : ∑' n : ℕ, P (X n ⁻¹' {y : ℝ | (n : ℝ) + 1 < |y|}) ≠ ⊤ := by
    intro ht
    have h1 := measure_limsup_eq_one (fun n => hm n (hs n))
      ((iIndepSet_iff_meas_biInter fun n => hm n (hs n)).mpr fun T => hi.measure_inter_preimage_eq_mul T fun n _ => hs n) ht
    have h2 := measure_eq_zero_iff_ae_notMem.mpr ha
    rw [h1] at h2
    exact one_ne_zero h2
  refine ⟨(hm 0).aestronglyMeasurable, hasFiniteIntegral_iff_eNorm.mpr ?_⟩
  calc ∫⁻ ω, ‖X 0 ω‖ₑ ∂P ≤ ∫⁻ ω, (1 + ∑' n : ℕ, (X 0 ⁻¹' {y : ℝ | (n : ℝ) + 1 < |y|}).indicator 1 ω) ∂P :=
        lintegral_mono fun ω => by rw [Real.eNorm_eq_ofReal_abs]; exact stej (X 0 ω)
    _ = 1 + ∑' n : ℕ, P (X n ⁻¹' {y : ℝ | (n : ℝ) + 1 < |y|}) := by
        rw [lintegral_add_left measurable_const, lintegral_const, measure_univ, mul_one,
          lintegral_tsum fun n => (measurable_one.indicator (hm 0 (hs n))).aemeasurable]
        congr 1
        refine tsum_congr fun n => ?_
        rw [lintegral_indicator_one (hm 0 (hs n)), (hd n).measure_mem_eq (hs n)]
    _ < ⊤ := ENNReal.add_lt_top.mpr ⟨ENNReal.one_lt_top, ht.lt_top⟩

/-- Krepki zakon velikih števil: disperzija ni potrebna, pričakovana vrednost pa je (če povprečja skoraj gotovo konvergirajo
h kakemu številu, E(X₁) obstaja).
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#krepki-zakon
besedilo: »Za neodvisne, enako porazdeljene spremenljivke s pričakovano vrednostjo $\mu$ velja celo $P(\lim \bar X_n = \mu) = 1$. Disperzija za to ni potrebna, pričakovana vrednost pa je.« -/
theorem krepki_zakon {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ)
    (hm : ∀ i, Measurable (X i)) (hi : iIndepFun X P) (hd : ∀ i, IdentDistrib (X i) (X 0) P P) :
    (∀ μ, Integrable (X 0) P → ∫ ω, X 0 ω ∂P = μ → ∀ᵐ ω ∂P, Tendsto (fun n => pov X n ω) atTop (𝓝 μ)) ∧
    ∀ c, (∀ᵐ ω ∂P, Tendsto (fun n => pov X n ω) atTop (𝓝 c)) → Integrable (X 0) P := by
  refine ⟨fun μ hE hμ => ?_, fun c hc => krepki_obrat hm hi hd hc⟩
  have h := strong_law_ae_real X hE (fun i j hij => hi.indepFun hij) hd
  rw [hμ] at h
  exact h
example := (krepki_zakon _ _ (fun i => by fun_prop) ((zN 1 2).zap.neodvisne) ((zN 1 2).enake)).1 1
  (((zN 1 2).zap.kvadrat 0).integrable one_le_two) ((zN 1 2).zap.pricakovana 0)

/-- Cauchyjeva porazdelitev nima pričakovane vrednosti.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#cauchy
besedilo: »Cauchyjeva porazdelitev nima pričakovane vrednosti.« -/
theorem cauchy {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (h : Zvezna P X fcau) : ¬ Integrable X P := by
  have p := Real.pi_pos
  intro hi
  have hi := (h.obstaja (fun x => x) measurable_id).mp hi
  refine not_integrableOn_Ioi_inv (a := 1) ?_
  have h2 : IntegrableOn (fun x => 2 * Real.pi * (x * fcau x)) (Ioi 1) := (hi.const_mul _).integrableOn
  refine Integrable.mono' h2 (by fun_prop) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  have hx1 : (1 : ℝ) < x := hx
  have hx0 : 0 < x := by linarith
  rw [Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hx0), fcau]
  have : 2 * Real.pi * (x * (1 / (Real.pi * (1 + x ^ 2)))) = 2 * x / (1 + x ^ 2) := by field_simp
  rw [this, inv_eq_one_div, div_le_div_iff₀ hx0 (by positivity)]
  nlinarith
example := cauchy _ _ zCau

/-! ## Preveri se -/

/-- Kviz 1, povratna informacija: pogoja za normalni približek.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#kviz-fotoni
besedilo: »To je vsota 1000 indikatorjev; $np = 300$ in $n(1-p) = 700$ sta dovolj velika.« -/
theorem kviz_fotoni : (1000 * 0.3 : ℝ) = 300 ∧ (1000 * (1 - 0.3) : ℝ) = 700 ∧ (300 : ℝ) ≥ 10 ∧ (700 : ℝ) ≥ 10 := by norm_num

/-- Kviz 2: najmanj 144 meritev.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#kviz-meritve
besedilo: »$\sqrt{n} \ge \frac{0{,}6}{0{,}05} = 12$, torej $n \ge 144$.« -/
theorem kviz_meritve (n : ℕ) (hn : 0 < n) : (0.6 / √(n : ℝ) ≤ 0.05 ↔ 0.6 / 0.05 ≤ √(n : ℝ)) ∧ (0.6 / 0.05 : ℝ) = 12 ∧
    ((12 : ℝ) ≤ √n ↔ 144 ≤ n) := by
  have a : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
  refine ⟨?_, by norm_num, ?_⟩
  · rw [div_le_iff₀ a, div_le_iff₀ (by norm_num), mul_comm]
  · rw [Real.le_sqrt' (by norm_num), show (12 ^ 2 : ℝ) = 144 by norm_num]; exact_mod_cast Iff.rfl
example := kviz_meritve 144 (by norm_num)

/-- Kviz 3: odklon se razpolovi natanko pri štirikrat večjem n.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#kviz-krivulji
besedilo: »Odklon $\frac{\sigma}{\sqrt{n}}$ se razpolovi, ko je $n$ štirikrat večji.« -/
theorem kviz_krivulji (σ : ℝ) (hσ : 0 < σ) (n m : ℕ) (hn : 0 < n) (hm : 0 < m) : σ / √m = σ / √n / 2 ↔ m = 4 * n := by
  have a : 0 < √(n : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hn)
  have b : 0 < √(m : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast hm)
  rw [div_div, div_eq_div_iff b.ne' (by positivity), mul_right_inj' hσ.ne']
  constructor <;> intro h
  · have : (m : ℝ) = 4 * n := by
      rw [← Real.sq_sqrt m.cast_nonneg, ← h, mul_pow, Real.sq_sqrt n.cast_nonneg]; ring
    exact_mod_cast this
  · rw [h]; push_cast; rw [Real.sqrt_mul (by norm_num), koreni.2.2.1, mul_comm]
example := kviz_krivulji 2 two_pos 1 4 (by norm_num) (by norm_num)

/-- Kviz 3, povratna informacija: dvakrat več meritev zoži le za √2.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#kviz-dvakrat
besedilo: »Dvakrat več meritev zoži krivuljo le za faktor $\sqrt{2} \approx 1{,}4$, ne za 2.« -/
theorem kviz_dvakrat (σ n : ℝ) : σ / √(2 * n) = σ / √n / √2 ∧ |√2 - 1.4| < 0.05 := by
  have k := koren 2 1.41 1.42 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by rw [Real.sqrt_mul two_pos.le, div_div, mul_comm], by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

/-- Kviz 4: pravilni odklon, z in verjetnost.
trditev: UNI-ULFKKT-STATVAR/limitni-izreki#kviz-napaka
besedilo: »Deliti moramo s $\sqrt{64} = 8$: odklon je 0,5, $z = 2$ in verjetnost približno 0,023.« -/
theorem kviz_napaka : √(64 : ℝ) = 8 ∧ (4 / √(64 : ℝ) : ℝ) = 0.5 ∧ (1 / 0.5 : ℝ) = 2 ∧ |(1 - Fi 2) - 0.023| < 0.0005 := by
  refine ⟨koreni.2.2.2.1, by rw [koreni.2.2.2.1]; norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [Fi_tab.2.2.2.1, Fi_tab.2.2.2.2]

end Evklid.Lekcije.UNI_ULFKKT_STATVAR.LimitniIzreki
