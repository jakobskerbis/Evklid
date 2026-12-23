/-
vir: content/lessons/UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve.md
sha256: 6f80e54287d6cec5b19daa200e4e7079b3f702e9e4c0429f19edb9a22817fceb
Model: P je verjetnostna mera, slučajna spremenljivka je merljiva funkcija `X : Ω → ℝ`, `F P X x` = P(X ≤ x), `pog` je
pogojna verjetnost. `Zvezna P X f` je definicija zvezne spremenljivke z gostoto f iz lekcije (f ≥ 0, ∫ f = 1, F(x) = ∫ f do x);
X ~ N(μ, σ), Exp(λ), U[a, b] pomeni `Zvezna P X` z gostoto `fnor μ σ`, `fexp λ`, `fen a b`. Φ je `Fi`, integral standardne
gostote; tabelirane vrednosti so dokazane z mejami. Bernoullijevo zaporedje so izidi `Fin n → Bool` z utežjo, ki je produkt
verjetnosti posameznih poskusov; `Pbin n p k` = P(X = k), `Pvsaj n p m` = P(X ≥ m) za število uspehov. Poissonova porazdelitev
je Mathlibova `poissonMeasure`. Enote so izpuščene, odstotki so deleži. Približki imajo mejo polovice zadnjega mesta (ali manjšo),
razen kjer izrek pove drugače.
Ni v Leanu: srednji čas eksponentne porazdelitve 1/λ (50 000 h pri detektorju); zgodba, risbe, analogije, izbira pravega modela (zakaj binomska, Poissonova …); da so eksponentne edine zvezne
porazdelitve brez spomina na [0, ∞); praktično pravilo n ≥ 50, p ≤ 0,1; zapis (1 − p_n)^n z logaritmom v dokazu Poissonovega izreka
(sam izrek je dokazan); zveza med Poissonovim štetjem in čakanjem kot procesom; tabela Bin(7; 0,3) (prekratki citati).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_STATVAR.SlucajneSpremenljivkeInPorazdelitve

open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped Nat NNReal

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

/-- Pomožno: iz Φ(y) = v in tabeliranih mej sledi lega y.
pomozno -/
theorem Fi_obrat (y v lo hi : ℝ) (h : Fi y = v) (h1 : Fi lo < v) (h2 : v < Fi hi) : lo < y ∧ y < hi := by
  constructor
  · by_contra hc; have := Fi_mono y lo (not_lt.mp hc); linarith
  · by_contra hc; have := Fi_mono hi y (not_lt.mp hc); linarith

/-- Pomožno: tabelirane vrednosti Φ, dokazane z mejami.
pomozno -/
theorem Fi_1 : 0.8413 < Fi 1 ∧ Fi 1 < 0.8414 := by
  refine Fi_meje 5 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]

/-- Pomožno: Φ(2).
pomozno -/
theorem Fi_2 : 0.97724 < Fi 2 ∧ Fi 2 < 0.97726 := by
  refine Fi_meje 8 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]

/-- Pomožno: Φ(3).
pomozno -/
theorem Fi_3 : 0.99864 < Fi 3 ∧ Fi 3 < 0.99866 := by
  refine Fi_meje 13 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]

/-- Porazdelitvena funkcija F(x) = P(X ≤ x). -/
noncomputable def F {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (x : ℝ) : ℝ := P.real {ω | X ω ≤ x}

/-- Pogojna verjetnost P(A | B). -/
noncomputable def pog {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (A B : Set Ω) : ℝ := (cond P B).real A

/-- X je zvezna slučajna spremenljivka z gostoto f (definicija iz lekcije). -/
structure Zvezna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (f : ℝ → ℝ) : Prop where
  merljiva : Measurable X
  nenegativna : ∀ x, 0 ≤ f x
  vsota : ∫ x, f x = 1
  porazdelitvena : ∀ x, F P X x = ∫ t in Iic x, f t

/-- Mera z gostoto f, za zglede izpolnljivosti. -/
noncomputable def mera (f : ℝ → ℝ) : Measure ℝ := volume.withDensity fun x => ENNReal.ofReal (f x)

/-- Pomožno: P(A | B) = P(A ∩ B)/P(B).
pomozno -/
theorem pog_def {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (A B : Set Ω) (hB : MeasurableSet B) :
    pog P A B = P.real (A ∩ B) / P.real B := by
  rw [pog, Measure.real, cond_apply hB, ENNReal.toReal_mul, ENNReal.toReal_inv, inter_comm, div_eq_inv_mul]
  rfl

/-- Pomožno: gostota je integrabilna.
pomozno -/
theorem Zvezna.int {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {f : ℝ → ℝ} (h : Zvezna P X f) :
    Integrable f := by
  by_contra hc
  have := h.vsota
  rw [integral_undef hc] at this
  exact zero_ne_one this

/-- Pomožno: vsaka gostota je gostota kakšne spremenljivke.
pomozno -/
theorem mera_verj (f : ℝ → ℝ) (h0 : ∀ x, 0 ≤ f x) (h1 : ∫ x, f x = 1) : IsProbabilityMeasure (mera f) := by
  have hi : Integrable f := by
    by_contra hc; rw [integral_undef hc] at h1; exact zero_ne_one h1
  constructor
  rw [mera, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ,
    ← ofReal_integral_eq_lintegral_ofReal hi (Filter.Eventually.of_forall h0), h1, ENNReal.ofReal_one]

/-- Pomožno: identiteta na meri z gostoto f je zvezna spremenljivka z gostoto f.
pomozno -/
theorem mera_zvezna (f : ℝ → ℝ) (h0 : ∀ x, 0 ≤ f x) (h1 : ∫ x, f x = 1) : Zvezna (mera f) (fun x => x) f := by
  have hi : Integrable f := by
    by_contra hc; rw [integral_undef hc] at h1; exact zero_ne_one h1
  refine ⟨measurable_id, h0, h1, fun x => ?_⟩
  have e : {ω : ℝ | ω ≤ x} = Iic x := rfl
  rw [F, e, Measure.real, mera, withDensity_apply _ measurableSet_Iic,
    ← ofReal_integral_eq_lintegral_ofReal hi.integrableOn (Filter.Eventually.of_forall h0),
    ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Iic fun t _ => h0 t)]

/-- Pomožno: P(a < X ≤ b) = F(b) − F(a).
pomozno -/
theorem F_razlika {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (hX : Measurable X) (a b : ℝ) (hab : a ≤ b) : P.real {ω | a < X ω ∧ X ω ≤ b} = F P X b - F P X a := by
  have h1 : {ω | X ω ≤ b} = {ω | X ω ≤ a} ∪ {ω | a < X ω ∧ X ω ≤ b} := by
    ext ω; simp only [mem_ofPred_eq, mem_union]; constructor
    · intro h; rcases le_or_gt (X ω) a with h2 | h2
      · exact Or.inl h2
      · exact Or.inr ⟨h2, h⟩
    · rintro (h | h)
      · exact h.trans hab
      · exact h.2
  have h2 : Disjoint {ω | X ω ≤ a} {ω | a < X ω ∧ X ω ≤ b} :=
    disjoint_left.mpr fun ω h3 h4 => absurd h4.1 (not_lt.mpr h3)
  rw [F, F, h1, measureReal_union h2 ((measurableSet_lt measurable_const hX).inter (measurableSet_le hX measurable_const))]
  ring

/-- Pomožno: P(a < X ≤ b) je integral gostote.
pomozno -/
theorem Zvezna.interval {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (a b : ℝ) (hab : a ≤ b) :
    P.real {ω | a < X ω ∧ X ω ≤ b} = ∫ x in a..b, f x := by
  rw [F_razlika P X h.merljiva a b hab, h.porazdelitvena, h.porazdelitvena]
  exact intervalIntegral.integral_Iic_sub_Iic h.int.integrableOn h.int.integrableOn

/-- Pomožno: F je kot integral zvezna.
pomozno -/
theorem Zvezna.F_eq {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) : F P X = fun x => F P X 0 + ∫ t in (0 : ℝ)..x, f t := by
  ext x
  rw [← intervalIntegral.integral_Iic_sub_Iic h.int.integrableOn h.int.integrableOn, h.porazdelitvena, h.porazdelitvena]
  ring

/-- Pomožno: F je kot integral zvezna.
pomozno -/
theorem Zvezna.F_zvezna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) : Continuous (F P X) := by
  rw [h.F_eq]
  exact continuous_const.add (intervalIntegral.continuous_primitive (fun _ _ => h.int.intervalIntegrable) 0)

/-- Pomožno: koraki dokaza, da je P(X = a) = 0.
pomozno -/
theorem Zvezna.tocka {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (a : ℝ) : (∀ d > 0, {ω | X ω = a} ⊆ {ω | a - d < X ω ∧ X ω ≤ a} ∧
      0 ≤ P.real {ω | X ω = a} ∧ P.real {ω | X ω = a} ≤ F P X a - F P X (a - d)) ∧
    Tendsto (fun d => F P X a - F P X (a - d)) (𝓝[>] 0) (𝓝 0) ∧ P.real {ω | X ω = a} = 0 := by
  have h1 : ∀ d > 0, {ω | X ω = a} ⊆ {ω | a - d < X ω ∧ X ω ≤ a} ∧
      0 ≤ P.real {ω | X ω = a} ∧ P.real {ω | X ω = a} ≤ F P X a - F P X (a - d) := by
    intro d hd
    have h2 : {ω | X ω = a} ⊆ {ω | a - d < X ω ∧ X ω ≤ a} := by
      intro ω hω; simp only [mem_ofPred_eq] at *; constructor <;> linarith
    exact ⟨h2, measureReal_nonneg, by
      rw [← F_razlika P X h.merljiva (a - d) a (by linarith)]; exact measureReal_mono h2⟩
  have h2 : Tendsto (fun d => F P X a - F P X (a - d)) (𝓝[>] 0) (𝓝 0) := by
    have h3 : Continuous fun d => F P X a - F P X (a - d) :=
      continuous_const.sub (h.F_zvezna.comp (continuous_const.sub continuous_id))
    have h4 := h3.tendsto 0
    simp only [sub_zero, sub_self] at h4
    exact h4.mono_left nhdsWithin_le_nhds
  refine ⟨h1, h2, le_antisymm (ge_of_tendsto h2 ?_) measureReal_nonneg⟩
  filter_upwards [self_mem_nhdsWithin] with d hd using (h1 d hd).2.2

/-- Pomožno: P(X > a) je integral gostote desno od a.
pomozno -/
theorem Zvezna.rep {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (a : ℝ) : P.real {ω | a < X ω} = 1 - F P X a ∧
    P.real {ω | a < X ω} = ∫ x in Ioi a, f x := by
  have e : {ω | a < X ω} = {ω | X ω ≤ a}ᶜ := by ext ω; simp
  have h1 : P.real {ω | a < X ω} = 1 - F P X a := by
    rw [e, probReal_compl_eq_one_sub (measurableSet_le h.merljiva measurable_const)]; rfl
  refine ⟨h1, ?_⟩
  have h2 := integral_add_compl (μ := volume) (measurableSet_Iic (a := a)) h.int
  rw [compl_Iic, h.vsota, ← h.porazdelitvena] at h2
  rw [h1]; linarith

/-- Pomožno: < in ≤ data isto verjetnost.
pomozno -/
theorem Zvezna.strogo {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (b : ℝ) : P.real {ω | X ω < b} = P.real {ω | X ω ≤ b} := by
  have e : {ω | X ω ≤ b} = {ω | X ω < b} ∪ {ω | X ω = b} := by ext ω; simp [le_iff_lt_or_eq]
  have d : Disjoint {ω | X ω < b} {ω | X ω = b} := disjoint_left.mpr fun ω h3 h4 => absurd h4 (ne_of_lt h3)
  rw [e, measureReal_union d (measurableSet_eq_fun h.merljiva measurable_const), (h.tocka b).2.2, add_zero]

/-- Pomožno: P(a ≤ X ≤ b) je integral gostote.
pomozno -/
theorem Zvezna.zaprt {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ}
    {f : ℝ → ℝ} (h : Zvezna P X f) (a b : ℝ) (hab : a ≤ b) :
    P.real {ω | a ≤ X ω ∧ X ω ≤ b} = ∫ x in a..b, f x := by
  have e : {ω | a ≤ X ω ∧ X ω ≤ b} = {ω | a < X ω ∧ X ω ≤ b} ∪ {ω | X ω = a} := by
    ext ω; simp only [mem_ofPred_eq, mem_union]; constructor
    · rintro ⟨h1, h2⟩; rcases h1.lt_or_eq with h3 | h3
      · exact Or.inl ⟨h3, h2⟩
      · exact Or.inr h3.symm
    · rintro (h1 | h1)
      · exact ⟨h1.1.le, h1.2⟩
      · exact ⟨h1.ge, h1.le.trans hab⟩
  have d : Disjoint {ω | a < X ω ∧ X ω ≤ b} {ω | X ω = a} :=
    disjoint_left.mpr fun ω h3 h4 => absurd h4 (ne_of_gt h3.1)
  rw [e, measureReal_union d (measurableSet_eq_fun h.merljiva measurable_const), (h.tocka a).2.2, add_zero,
    h.interval a b hab]

/-- Verjetnost izida ω v n neodvisnih poskusih: uspeh (true) ima verjetnost p, neuspeh 1 − p. -/
def utez (n : ℕ) (p : ℝ) (ω : Fin n → Bool) : ℝ := ∏ i, if ω i then p else 1 - p

/-- Število uspehov. -/
def uspehi {n : ℕ} (ω : Fin n → Bool) : ℕ := (Finset.univ.filter fun i => ω i = true).card

/-- Verjetnost dogodka A v Bernoullijevem zaporedju. -/
noncomputable def Pz (n : ℕ) (p : ℝ) (A : Finset (Fin n → Bool)) : ℝ := ∑ ω ∈ A, utez n p ω

/-- P(X = k) za X ~ Bin(n, p), število uspehov. -/
noncomputable def Pbin (n : ℕ) (p : ℝ) (k : ℕ) : ℝ := Pz n p (Finset.univ.filter fun ω => uspehi ω = k)

/-- P(X ≥ m) za X ~ Bin(n, p). -/
noncomputable def Pvsaj (n : ℕ) (p : ℝ) (m : ℕ) : ℝ := Pz n p (Finset.univ.filter fun ω => m ≤ uspehi ω)

/-- Pomožno: vrstni red s k uspehi ima verjetnost p^k (1 − p)^(n − k).
pomozno -/
theorem utez_eq (n : ℕ) (p : ℝ) (ω : Fin n → Bool) : utez n p ω = p ^ uspehi ω * (1 - p) ^ (n - uspehi ω) := by
  rw [utez, Finset.prod_ite, Finset.prod_const, Finset.prod_const, uspehi]
  congr 2
  have := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (Fin n))) (p := fun i => ω i = true)
  rw [Finset.card_univ, Fintype.card_fin] at this
  omega

/-- Pomožno: vrstnih redov s k uspehi je C(n, k).
pomozno -/
theorem st_vrstnih (n k : ℕ) : (Finset.univ.filter fun ω : Fin n → Bool => uspehi ω = k).card = n.choose k := by
  have h : (Finset.powersetCard k (Finset.univ : Finset (Fin n))).card = n.choose k := by
    rw [Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
  rw [← h]
  refine Finset.card_bij' (fun ω _ => Finset.univ.filter fun i => ω i = true) (fun s _ i => decide (i ∈ s)) ?_ ?_ ?_ ?_
  · intro ω hω; exact Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, (Finset.mem_filter.mp hω).2⟩
  · intro s hs; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by simpa [uspehi] using (Finset.mem_powersetCard.mp hs).2⟩
  · intro ω _; ext i; simp
  · intro s _; ext i; simp

/-- Pomožno: binomska formula.
pomozno -/
theorem bin (n k : ℕ) (p : ℝ) : Pbin n p k = n.choose k * p ^ k * (1 - p) ^ (n - k) := by
  rw [Pbin, Pz, Finset.sum_congr rfl (g := fun _ => p ^ k * (1 - p) ^ (n - k)), Finset.sum_const, st_vrstnih,
    nsmul_eq_mul, mul_assoc]
  intro ω hω
  rw [utez_eq, (Finset.mem_filter.mp hω).2]

/-- Pomožno: vsota po številu uspehov.
pomozno -/
theorem uspehi_le {n : ℕ} (ω : Fin n → Bool) : uspehi ω ≤ n := by
  have := Finset.card_filter_le (Finset.univ : Finset (Fin n)) (fun i => ω i = true)
  rwa [Finset.card_univ, Fintype.card_fin] at this

/-- Pomožno: P(X ≥ m) je vsota verjetnosti od m do n.
pomozno -/
theorem vsaj (n m : ℕ) (p : ℝ) : Pvsaj n p m = ∑ k ∈ Finset.Icc m n, Pbin n p k := by
  rw [Pvsaj, Pz, ← Finset.sum_fiberwise_of_maps_to (t := Finset.Icc m n) (g := uspehi)]
  · refine Finset.sum_congr rfl fun k hk => ?_
    rw [Pbin, Pz, Finset.filter_filter]
    refine Finset.sum_congr ?_ fun _ _ => rfl
    ext ω
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_Icc] at hk ⊢
    omega
  · intro ω hω
    exact Finset.mem_Icc.mpr ⟨(Finset.mem_filter.mp hω).2, uspehi_le ω⟩

/-- Pomožno: vse verjetnosti dajo 1.
pomozno -/
theorem bin_vsota (n : ℕ) (p : ℝ) : ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * p ^ k * (1 - p) ^ (n - k) =
    (p + (1 - p)) ^ n ∧ (p + (1 - p)) ^ n = 1 := by
  constructor
  · rw [add_pow]; exact Finset.sum_congr rfl fun k _ => by ring
  · rw [add_sub_cancel, one_pow]

/-- Pomožno: komplement, P(X ≥ m) = 1 − vsota manjših.
pomozno -/
theorem vsaj_kompl (n m : ℕ) (p : ℝ) (hm : m ≤ n + 1) : Pvsaj n p m = 1 - ∑ k ∈ Finset.range m, Pbin n p k := by
  have h := (bin_vsota n p).1.trans (bin_vsota n p).2
  simp_rw [← bin] at h
  rw [vsaj, ← h, ← Finset.sum_range_add_sum_Ico _ hm]
  have : Finset.Icc m n = Finset.Ico m (n + 1) := by
    ext x; rw [Finset.mem_Icc, Finset.mem_Ico, Nat.lt_succ_iff]
  rw [this, add_sub_cancel_left]

/-- Gostota eksponentne porazdelitve Exp(λ). -/
noncomputable def fexp (l t : ℝ) : ℝ := if 0 ≤ t then l * Real.exp (-(l * t)) else 0

/-- Gostota enakomerne porazdelitve U[a, b]. -/
noncomputable def fen (a b x : ℝ) : ℝ := if a ≤ x ∧ x ≤ b then 1 / (b - a) else 0

/-- Pomožno: gostota normalne je pozitivna.
pomozno -/
theorem fnor_poz (μ σ : ℝ) (hσ : 0 < σ) (x : ℝ) : 0 < fnor μ σ x := by unfold fnor; positivity

/-- Pomožno: gostota eksponentne ni negativna.
pomozno -/
theorem fexp_nn (l : ℝ) (hl : 0 < l) (t : ℝ) : 0 ≤ fexp l t := by unfold fexp; split_ifs <;> positivity

/-- Pomožno: integral eksponentne gostote desno od t.
pomozno -/
theorem fexp_rep (l : ℝ) (hl : 0 < l) (t : ℝ) (ht : 0 ≤ t) : ∫ x in Ioi t, fexp l x = Real.exp (-(l * t)) := by
  have h1 : ∀ x ∈ Ioi t, fexp l x = l * Real.exp (-l * x) := by
    intro x hx; rw [fexp, ite_eq_left (ht.trans (le_of_lt hx)), neg_mul]
  rw [setIntegral_congr_fun measurableSet_Ioi h1, integral_const_mul, integral_exp_mul_Ioi (by linarith)]
  rw [neg_mul]; field_simp

/-- Pomožno: integral eksponentne gostote je 1.
pomozno -/
theorem fexp_vsota (l : ℝ) (hl : 0 < l) : ∫ x, fexp l x = 1 := by
  have h : fexp l = (Ici 0).indicator (fun t => l * Real.exp (-(l * t))) := by
    ext t; simp [fexp, indicator]
  have h2 := fexp_rep l hl 0 le_rfl
  rw [mul_zero, neg_zero, Real.exp_zero] at h2
  rw [h, integral_indicator measurableSet_Ici, integral_Ici_eq_integral_Ioi, ← h2]
  refine setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
  simp only [fexp]
  rw [ite_eq_left (le_of_lt hx)]

/-- Pomožno: integral enakomerne gostote je delež dolžine.
pomozno -/
theorem fen_del (a b c d : ℝ) (hac : a ≤ c) (hcd : c ≤ d) (hdb : d ≤ b) :
    ∫ x in c..d, fen a b x = (d - c) / (b - a) := by
  rw [intervalIntegral.integral_congr (g := fun _ => 1 / (b - a))]
  · rw [intervalIntegral.integral_const, smul_eq_mul]; ring
  · intro x hx
    rw [uIcc_of_le hcd] at hx
    simp only [fen]
    rw [ite_eq_left ⟨hac.trans hx.1, hx.2.trans hdb⟩]

/-- Pomožno: integral enakomerne gostote je 1.
pomozno -/
theorem fen_vsota (a b : ℝ) (hab : a < b) : ∫ x, fen a b x = 1 := by
  have h : fen a b = (Icc a b).indicator (fun _ => 1 / (b - a)) := by ext t; simp [fen, indicator, mem_Icc]
  have h2 := fen_del a b a b le_rfl hab.le le_rfl
  rw [div_self (by linarith)] at h2
  rw [h, integral_indicator measurableSet_Icc, integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hab.le]
  refine Eq.trans ?_ h2
  refine intervalIntegral.integral_congr fun x hx => ?_
  rw [uIcc_of_le hab.le] at hx
  exact (ite_eq_left ⟨hx.1, hx.2⟩ : fen a b x = 1 / (b - a)).symm

/-- Pomožno: gostota enakomerne ni negativna.
pomozno -/
theorem fen_nn (a b : ℝ) (hab : a < b) (x : ℝ) : 0 ≤ fen a b x := by
  have : 0 < b - a := by linarith
  unfold fen; split_ifs <;> positivity

/-- Pomožno: P(T > t) za eksponentno spremenljivko.
pomozno -/
theorem exp_rep {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {T : Ω → ℝ} {l : ℝ}
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (t : ℝ) (ht : 0 ≤ t) : P.real {ω | t < T ω} = Real.exp (-(l * t)) := by
  rw [(h.rep t).2, fexp_rep l hl t ht]

/-- Pomožno: eksponentna je brez spomina.
pomozno -/
theorem exp_spomin {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {T : Ω → ℝ} {l : ℝ}
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    {ω | s + t < T ω} ⊆ {ω | s < T ω} ∧
    pog P {ω | s + t < T ω} {ω | s < T ω} = P.real {ω | s + t < T ω} / P.real {ω | s < T ω} ∧
    P.real {ω | s + t < T ω} / P.real {ω | s < T ω} = Real.exp (-(l * (s + t))) / Real.exp (-(l * s)) ∧
    Real.exp (-(l * (s + t))) / Real.exp (-(l * s)) = Real.exp (-(l * t)) ∧
    Real.exp (-(l * t)) = P.real {ω | t < T ω} := by
  have h1 : {ω | s + t < T ω} ⊆ {ω | s < T ω} := by intro ω hω; simp only [mem_ofPred_eq] at *; linarith
  refine ⟨h1, ?_, ?_, ?_, (exp_rep hl h t ht).symm⟩
  · rw [pog_def P _ _ (measurableSet_lt measurable_const h.merljiva), inter_eq_left.mpr h1]
  · rw [exp_rep hl h _ (by linarith), exp_rep hl h s hs]
  · rw [← Real.exp_sub]; congr 1; ring

/-- Pomožno: standardizacija porazdelitvene funkcije.
pomozno -/
theorem nor_F {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {μ σ : ℝ} (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) (x : ℝ) : P.real {ω | X ω ≤ x} = Fi ((x - μ) / σ) :=
  (h.porazdelitvena x).trans (uvedba μ σ hσ x)

/-- Pomožno: porazdelitvena funkcija Z = (X − μ)/σ.
pomozno -/
theorem nor_Z {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {μ σ : ℝ} (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) (z : ℝ) : P.real {ω | (X ω - μ) / σ ≤ z} = P.real {ω | X ω ≤ μ + σ * z} ∧
    P.real {ω | (X ω - μ) / σ ≤ z} = Fi z := by
  have e : {ω | (X ω - μ) / σ ≤ z} = {ω | X ω ≤ μ + σ * z} := by
    ext ω; simp only [mem_ofPred_eq]; rw [div_le_iff₀ hσ]; constructor <;> intro h <;> linarith
  refine ⟨by rw [e], ?_⟩
  rw [e, nor_F hσ h, add_sub_cancel_left, mul_div_cancel_left₀ _ hσ.ne']

/-- Pomožno: Z ~ N(0, 1).
pomozno -/
theorem nor_std {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} {μ σ : ℝ} (hσ : 0 < σ)
    (h : Zvezna P X (fnor μ σ)) : Zvezna P (fun ω => (X ω - μ) / σ) (fnor 0 1) :=
  ⟨(h.merljiva.sub_const μ).div_const σ, fun x => (fnor_poz 0 1 one_pos x).le, fnor_vsota 0 1 one_pos, fun z => (nor_Z hσ h z).2⟩

/-- Pomožno: verjetnost pasu μ ± kσ.
pomozno -/
theorem nor_pas {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {X : Ω → ℝ} {μ σ : ℝ}
    (hσ : 0 < σ) (h : Zvezna P X (fnor μ σ)) (k : ℝ) (hk : 0 ≤ k) :
    P.real {ω | μ - k * σ ≤ X ω ∧ X ω ≤ μ + k * σ} = 2 * Fi k - 1 := by
  rw [h.zaprt _ _ (by nlinarith), ← intervalIntegral.integral_Iic_sub_Iic h.int.integrableOn h.int.integrableOn,
    uvedba μ σ hσ, uvedba μ σ hσ, show (μ + k * σ - μ) / σ = k by rw [add_sub_cancel_left, mul_div_cancel_right₀ _ hσ.ne'],
    show (μ - k * σ - μ) / σ = -k by field_simp; ring, Fi_sim]
  ring

/-- Pomožno: Poissonov rep.
pomozno -/
theorem po_vsaj (r : ℝ≥0) (m : ℕ) : (poissonMeasure r).real {k | m ≤ k} =
    1 - ∑ k ∈ Finset.range m, (r : ℝ) ^ k / k ! * Real.exp (-r) := by
  have e : {k : ℕ | m ≤ k} = ((Finset.range m : Finset ℕ) : Set ℕ)ᶜ := by ext; simp
  rw [e, probReal_compl_eq_one_sub (Finset.measurableSet _), ← sum_measureReal_singleton]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [poissonMeasure_real_singleton]; ring

/-- Pomožno: Poissonova verjetnost v obliki iz lekcije.
pomozno -/
theorem po (r : ℝ≥0) (k : ℕ) : (poissonMeasure r).real {k} = (r : ℝ) ^ k / k ! * Real.exp (-r) := by
  rw [poissonMeasure_real_singleton]; ring

/-- Pomožno: približek za e^(−y) z delnimi vsotami.
pomozno -/
theorem exp_pribl (m : ℕ) (y lo hi : ℝ) (hy : 0 ≤ y) (h1 : lo < ∑ k ∈ Finset.range (2 * m), (-y) ^ k / (k ! : ℝ))
    (h2 : ∑ k ∈ Finset.range (2 * m + 1), (-y) ^ k / (k ! : ℝ) < hi) : lo < Real.exp (-y) ∧ Real.exp (-y) < hi :=
  ⟨h1.trans_le (exp_meje m y hy).1, (exp_meje m y hy).2.trans_lt h2⟩

/-- Pomožno: e^(−1).
pomozno -/
theorem e1 : 0.36787 < Real.exp (-1) ∧ Real.exp (-1) < 0.36789 := by
  refine exp_pribl 5 _ _ _ ?_ ?_ ?_ <;> norm_num [Finset.sum_range_succ, Nat.factorial]

/-- Pomožno: e^(−2).
pomozno -/
theorem e2 : 0.13533 < Real.exp (-2) ∧ Real.exp (-2) < 0.13534 := by
  refine exp_pribl 7 _ _ _ ?_ ?_ ?_ <;> norm_num [Finset.sum_range_succ, Nat.factorial]

/-- Pomožno: ln 10.
pomozno -/
theorem ln10 : 2.3025 < Real.log 10 ∧ Real.log 10 < 2.3027 := by
  have h1 : 0.1 < Real.exp (-2.3025) := (exp_pribl 9 2.3025 0.1 1 (by norm_num)
    (by norm_num [Finset.sum_range_succ, Nat.factorial]) (by norm_num [Finset.sum_range_succ, Nat.factorial])).1
  have h2 : Real.exp (-2.3027) < 0.1 := (exp_pribl 9 2.3027 0.05 0.1 (by norm_num)
    (by norm_num [Finset.sum_range_succ, Nat.factorial]) (by norm_num [Finset.sum_range_succ, Nat.factorial])).2
  have h3 : Real.exp (-Real.log 10) = 0.1 := by rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num
  rw [← h3, Real.exp_lt_exp] at h1 h2
  constructor <;> linarith

/-- Mera, na kateri je identiteta porazdeljena po N(28, 3). -/
noncomputable def mN : Measure ℝ := mera (fnor 28 3)
instance : IsProbabilityMeasure mN := mera_verj _ (fun x => (fnor_poz 28 3 (by norm_num) x).le) (fnor_vsota 28 3 (by norm_num))
/-- Pomožno: priča za N(28, 3).
pomozno -/
theorem zN : Zvezna mN (fun x => x) (fnor 28 3) :=
  mera_zvezna _ (fun x => (fnor_poz 28 3 (by norm_num) x).le) (fnor_vsota 28 3 (by norm_num))

/-- Mera, na kateri je identiteta porazdeljena po Exp(0,1). -/
noncomputable def mE : Measure ℝ := mera (fexp 0.1)
instance : IsProbabilityMeasure mE := mera_verj _ (fexp_nn 0.1 (by norm_num)) (fexp_vsota 0.1 (by norm_num))
/-- Pomožno: priča za Exp(0,1).
pomozno -/
theorem zE : Zvezna mE (fun x => x) (fexp 0.1) := mera_zvezna _ (fexp_nn 0.1 (by norm_num)) (fexp_vsota 0.1 (by norm_num))

/-- Mera, na kateri je identiteta porazdeljena po U[0, 10]. -/
noncomputable def mU : Measure ℝ := mera (fen 0 10)
instance : IsProbabilityMeasure mU := mera_verj _ (fen_nn 0 10 (by norm_num)) (fen_vsota 0 10 (by norm_num))
/-- Pomožno: priča za U[0, 10].
pomozno -/
theorem zU : Zvezna mU (fun x => x) (fen 0 10) := mera_zvezna _ (fen_nn 0 10 (by norm_num)) (fen_vsota 0 10 (by norm_num))

/-- Mera, na kateri je identiteta porazdeljena po U[0, 120]. -/
noncomputable def mU2 : Measure ℝ := mera (fen 0 120)
instance : IsProbabilityMeasure mU2 := mera_verj _ (fen_nn 0 120 (by norm_num)) (fen_vsota 0 120 (by norm_num))
/-- Pomožno: priča za U[0, 120].
pomozno -/
theorem zU2 : Zvezna mU2 (fun x => x) (fen 0 120) :=
  mera_zvezna _ (fen_nn 0 120 (by norm_num)) (fen_vsota 0 120 (by norm_num))

/-! ## Razlaga: porazdelitvena funkcija -/

/-- Uvod: pet dni, verjetnost dežja 0,2.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#uvod
besedilo: »Verjetnost, da je dan suh, je $0{,}8$, da je suhih vseh pet, pa $0{,}8^5 \approx 0{,}328$. Vsaj en deževen dan bo torej z verjetnostjo $1 - 0{,}328 = 0{,}672$« -/
theorem uvod : (1 - 0.2 : ℝ) = 0.8 ∧ Pbin 5 0.2 0 = 0.8 ^ 5 ∧ |(0.8 ^ 5 : ℝ) - 0.328| < 0.0005 ∧
    Pvsaj 5 0.2 1 = 1 - Pbin 5 0.2 0 ∧ |Pvsaj 5 0.2 1 - 0.672| < 0.0005 ∧ (1 - 0.328 : ℝ) = 0.672 := by
  rw [vsaj_kompl 5 1 _ (by norm_num), Finset.sum_range_one, bin, abs_lt, abs_lt]
  norm_num

/-- Porazdelitvena funkcija in njene lastnosti.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#porazdelitvena-funkcija
besedilo: »Njena **porazdelitvena funkcija** je $F(x) = P(X \le x)$. Funkcija $F$ je nepadajoča, zvezna z desne, $\lim_{x \to -\infty} F(x) = 0$ in $\lim_{x \to \infty} F(x) = 1$. Za $a < b$ je $\{X \le b\}$ disjunktna unija dogodkov $\{X \le a\}$ in $\{a < X \le b\}$, zato $P(a < X \le b) = F(b) - F(a)$.« -/
theorem porazdelitvena_funkcija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (hX : Measurable X) : (∀ x, F P X x = P.real {ω | X ω ≤ x}) ∧ Monotone (F P X) ∧
    (∀ x, ContinuousWithinAt (F P X) (Ici x) x) ∧ Tendsto (F P X) atBot (𝓝 0) ∧ Tendsto (F P X) atTop (𝓝 1) ∧
    ∀ a b, a < b → ({ω | X ω ≤ b} = {ω | X ω ≤ a} ∪ {ω | a < X ω ∧ X ω ≤ b} ∧
      Disjoint {ω | X ω ≤ a} {ω | a < X ω ∧ X ω ≤ b}) ∧ P.real {ω | a < X ω ∧ X ω ≤ b} = F P X b - F P X a := by
  have := (Measure.isProbabilityMeasure_map_iff (μ := P) hX.aemeasurable).mpr inferInstance
  have e : F P X = cdf (P.map X) := by
    ext x; rw [cdf_eq_real, map_measureReal_apply hX measurableSet_Iic]; rfl
  refine ⟨fun _ => rfl, e ▸ monotone_cdf _, fun x => e ▸ (cdf (P.map X)).right_continuous x, e ▸ tendsto_cdf_atBot _,
    e ▸ tendsto_cdf_atTop _, fun a b hab => ⟨⟨?_, ?_⟩, F_razlika P X hX a b hab.le⟩⟩
  · ext ω; simp only [mem_ofPred_eq, mem_union]; constructor
    · intro h; rcases le_or_gt (X ω) a with h2 | h2
      · exact Or.inl h2
      · exact Or.inr ⟨h2, h⟩
    · rintro (h | h)
      · exact h.trans hab.le
      · exact h.2
  · exact disjoint_left.mpr fun ω h3 h4 => absurd h4.1 (not_lt.mpr h3)
example := (porazdelitvena_funkcija mN (fun x => x) measurable_id).2.2.2.2.2 0 1 (by norm_num)

/-- Zvezna spremenljivka: posamezna točka ima verjetnost 0, verjetnost intervala je ploščina.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#zvezna-opis
besedilo: »Pri njej $P(X = a) = 0$ za vsak posamezen $a$; smiselno je le vprašanje, ali $X$ pade na *interval*. Opišemo jo z **gostoto** $f(x)$: verjetnost intervala je ploščina pod grafom gostote nad tem intervalom.« -/
theorem zvezna_opis {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (f : ℝ → ℝ)
    (h : Zvezna P X f) : (∀ a, P.real {ω | X ω = a} = 0) ∧
    ∀ a b, a ≤ b → P.real {ω | a ≤ X ω ∧ X ω ≤ b} = ∫ x in a..b, f x :=
  ⟨fun a => (h.tocka a).2.2, h.zaprt⟩
example := (zvezna_opis mN _ _ zN).2 0 1 (by norm_num)

/-- Verjetnost intervala in odvod porazdelitvene funkcije.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#zvezna-natancno
besedilo: »Tedaj je $P(a < X \le b) = \int_a^b f(x)\,dx$, v vsaki točki, kjer je $f$ zvezna, pa velja $F'(x) = f(x)$.« -/
theorem zvezna_natancno {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (f : ℝ → ℝ)
    (h : Zvezna P X f) : (∀ a b, a ≤ b → P.real {ω | a < X ω ∧ X ω ≤ b} = ∫ x in a..b, f x) ∧
    ∀ x, ContinuousAt f x → HasDerivAt (F P X) (f x) x := by
  refine ⟨h.interval, fun x hx => ?_⟩
  rw [h.F_eq]
  exact (intervalIntegral.integral_hasDerivAt_right h.int.intervalIntegrable
    h.int.aestronglyMeasurable.stronglyMeasurableAtFilter hx).const_add _
example := (zvezna_natancno mN _ _ zN).1 0 1 (by norm_num)

/-- Pri zvezni spremenljivki je P(X = a) = 0.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#tocka
besedilo: »**Trditev.** Če je $X$ zvezna, potem je $P(X = a) = 0$ za vsak $a \in \mathbb{R}$.« -/
theorem tocka {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (f : ℝ → ℝ)
    (h : Zvezna P X f) (a : ℝ) : P.real {ω | X ω = a} = 0 := (h.tocka a).2.2
example := tocka mN _ _ zN 28

/-- Dokaz, da je P(X = a) = 0.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#tocka-dokaz
besedilo: »*Dokaz.* Za vsak $h > 0$ je $\{X = a\} \subseteq \{a - h < X \le a\}$, zato $0 \le P(X = a) \le F(a) - F(a - h)$. Funkcija $F$ je kot integral zvezna, zato gre desna stran proti $0$, ko gre $h \to 0$. $\square$« -/
theorem tocka_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (f : ℝ → ℝ)
    (h : Zvezna P X f) (a : ℝ) : (∀ d > 0, {ω | X ω = a} ⊆ {ω | a - d < X ω ∧ X ω ≤ a} ∧
      0 ≤ P.real {ω | X ω = a} ∧ P.real {ω | X ω = a} ≤ F P X a - F P X (a - d)) ∧ Continuous (F P X) ∧
    Tendsto (fun d => F P X a - F P X (a - d)) (𝓝[>] 0) (𝓝 0) ∧ P.real {ω | X ω = a} = 0 :=
  ⟨(h.tocka a).1, h.F_zvezna, (h.tocka a).2⟩
example := (tocka_dokaz mN _ _ zN 28).1 1 one_pos

/-- Pri zvezni spremenljivki je vseeno, ali pišemo < ali ≤: enostransko (tudi > in ≥) in pri vseh štirih oblikah intervala.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#strogo
besedilo: »Posledica: pri zvezni spremenljivki je vseeno, ali pišemo $<$ ali $\le$.« -/
theorem strogo {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (f : ℝ → ℝ)
    (h : Zvezna P X f) : (∀ b, P.real {ω | X ω < b} = P.real {ω | X ω ≤ b}) ∧
    (∀ a, P.real {ω | a < X ω} = P.real {ω | a ≤ X ω}) ∧
    ∀ a b, P.real {ω | a < X ω ∧ X ω ≤ b} = P.real {ω | a ≤ X ω ∧ X ω ≤ b} ∧
      P.real {ω | a < X ω ∧ X ω < b} = P.real {ω | a ≤ X ω ∧ X ω ≤ b} ∧
      P.real {ω | a ≤ X ω ∧ X ω < b} = P.real {ω | a ≤ X ω ∧ X ω ≤ b} := by
  have k : ∀ (S T : Set Ω) (c : ℝ), S ⊆ T → T ⊆ S ∪ {ω | X ω = c} → P.real S = P.real T := fun S T c h1 h2 => by
    refine le_antisymm (measureReal_mono h1) ?_
    have := (measureReal_mono h2).trans (measureReal_union_le (μ := P) _ _)
    rwa [(h.tocka c).2.2, add_zero] at this
  have l : ∀ a b, P.real {ω | a < X ω ∧ X ω ≤ b} = P.real {ω | a ≤ X ω ∧ X ω ≤ b} := fun a b =>
    k _ _ a (fun ω hω => ⟨hω.1.le, hω.2⟩) fun ω hω => (lt_or_eq_of_le hω.1).imp (fun q => ⟨q, hω.2⟩) Eq.symm
  refine ⟨h.strogo, fun a => k _ _ a (fun ω hω => show a ≤ X ω from le_of_lt (show a < X ω from hω)) fun ω hω =>
    (lt_or_eq_of_le (show a ≤ X ω from hω)).imp (fun q => q) Eq.symm,
    fun a b => ⟨l a b, ?_, ?_⟩⟩
  · rw [← l a b]
    exact k _ _ b (fun ω hω => ⟨hω.1, hω.2.le⟩) fun ω hω => (lt_or_eq_of_le hω.2).imp (fun q => ⟨hω.1, q⟩) id
  · exact k _ _ b (fun ω hω => ⟨hω.1, hω.2.le⟩) fun ω hω => (lt_or_eq_of_le hω.2).imp (fun q => ⟨hω.1, q⟩) id
example := (strogo mN _ _ zN).2.2 25 31

/-- Termometer: nad točko je ploščina 0, odčitek 28 pomeni interval.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#termometer
besedilo: »Pas nad eno samo točko je širok $0$, zato je ploščina pod gostoto nad njim $0$« -/
theorem termometer (f : ℝ → ℝ) (a : ℝ) : volume.real ({a} : Set ℝ) = 0 ∧ ∫ x in ({a} : Set ℝ), f x = 0 := by
  constructor
  · simp [Measure.real]
  · rw [Measure.restrict_eq_zero.mpr (measure_singleton a), integral_zero_measure]

/-! ## Binomska in Poissonova -/

/-- Verjetnost enega vrstnega reda s k uspehi in število takih vrstnih redov.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#vrstni-red
besedilo: »En določen vrstni red s $k$ uspehi ima verjetnost $p^k(1-p)^{n-k}$, takih vrstnih redov pa je $\binom{n}{k}$« -/
theorem vrstni_red (n k : ℕ) (p : ℝ) : (∀ ω : Fin n → Bool, uspehi ω = k → utez n p ω = p ^ k * (1 - p) ^ (n - k)) ∧
    (Finset.univ.filter fun ω : Fin n → Bool => uspehi ω = k).card = n.choose k :=
  ⟨fun ω h => by rw [utez_eq, h], st_vrstnih n k⟩
example := (vrstni_red 3 2 0.3).1 ![true, true, false] (by decide)

/-- Binomska porazdelitev.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#binomska
besedilo: »$$P(X = k) = \binom{n}{k} p^k (1-p)^{n-k}, \quad k = 0, \ldots, n.$$« -/
theorem binomska (n : ℕ) (p : ℝ) (k : ℕ) (_hk : k ≤ n) :
    Pbin n p k = n.choose k * p ^ k * (1 - p) ^ (n - k) := bin n k p
example := binomska 7 0.3 2 (by norm_num)

/-- Največja možna vrednost je n, vsota verjetnosti je 1.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#binomska-vsota
besedilo: »Največja možna vrednost je $n$. Da je to res porazdelitev, pokaže binomski izrek: $\sum_{k=0}^{n} \binom{n}{k} p^k (1-p)^{n-k} = \big(p + (1-p)\big)^n = 1$« -/
theorem binomska_vsota (n : ℕ) (p : ℝ) : (∀ ω : Fin n → Bool, uspehi ω ≤ n) ∧ uspehi (fun _ : Fin n => true) = n ∧
    ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * p ^ k * (1 - p) ^ (n - k) = (p + (1 - p)) ^ n ∧ (p + (1 - p)) ^ n = 1 :=
  ⟨uspehi_le, by simp [uspehi], bin_vsota n p⟩

/-- Poissonova porazdelitev.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#poissonova
besedilo: »$$P(X = k) = \frac{\lambda^k}{k!}\, e^{-\lambda}, \quad k = 0, 1, 2, \ldots$$« -/
theorem poissonova (l : ℝ≥0) (k : ℕ) : (poissonMeasure l).real {k} = (l : ℝ) ^ k / k ! * Real.exp (-l) := po l k

/-- Vsota Poissonovih verjetnosti je 1.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#poissonova-vsota
besedilo: »Vsota je $1$ zaradi Taylorjeve vrste eksponentne funkcije: $\sum_{k=0}^{\infty} \frac{\lambda^k}{k!} e^{-\lambda} = e^{\lambda} e^{-\lambda} = 1$.« -/
theorem poissonova_vsota (l : ℝ) : ∑' k : ℕ, l ^ k / k ! * Real.exp (-l) = Real.exp l * Real.exp (-l) ∧
    Real.exp l * Real.exp (-l) = 1 := by
  constructor
  · rw [tsum_mul_right, Real.exp_eq_exp_ℝ, NormedSpace.exp_eq_tsum_div]
  · rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]

/-- Poissonov izrek.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#poissonov-izrek
besedilo: »Naj bo $X_n \sim \mathrm{Bin}(n, p_n)$ in naj gre $n p_n \to \lambda > 0$, ko $n \to \infty$. Potem za vsak fiksen $k = 0, 1, 2, \ldots$ velja $P(X_n = k) \to \frac{\lambda^k}{k!} e^{-\lambda}$.« -/
theorem poissonov_izrek (p : ℕ → ℝ) (l : ℝ) (_hl : 0 < l) (h : Tendsto (fun n : ℕ => n * p n) atTop (𝓝 l)) (k : ℕ) :
    Tendsto (fun n => Pbin n (p n) k) atTop (𝓝 (l ^ k / k ! * Real.exp (-l))) := by
  simp_rw [bin]
  have := tendsto_choose_mul_pow_of_tendsto_mul_atTop k h
  rwa [mul_div_assoc, mul_comm] at this
example := poissonov_izrek (fun n => 2 / n) 2 (by norm_num) (tendsto_const_nhds.congr' (by
  filter_upwards [eventually_gt_atTop 0] with n hn
  have : (n : ℝ) ≠ 0 := by positivity
  field_simp)) 3

/-! ## Enakomerna in eksponentna -/

/-- Enakomerna porazdelitev: verjetnost je delež dolžine.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#enakomerna
besedilo: »naj bo $a < b$; $X \sim U[a, b]$, če ima gostoto $f(x) = \frac{1}{b-a}$ za $a \le x \le b$ in $f(x) = 0$ sicer. Za $a \le c \le d \le b$ je zato $P(c \le X \le d) = \frac{d - c}{b - a}$, verjetnost je kar delež dolžine: verjetnost začetka med 14.40 in 14.55 je $\frac{15}{60} = 0{,}25$« -/
theorem enakomerna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (a b c d : ℝ)
    (hab : a < b) (h : Zvezna P X (fen a b)) (hac : a ≤ c) (hcd : c ≤ d) (hdb : d ≤ b) :
    (∀ x, a ≤ x → x ≤ b → fen a b x = 1 / (b - a)) ∧ (∀ x, ¬(a ≤ x ∧ x ≤ b) → fen a b x = 0) ∧ 0 < b - a ∧
    P.real {ω | c ≤ X ω ∧ X ω ≤ d} = (d - c) / (b - a) ∧ ((55 - 40) / (60 - 0) : ℝ) = 15 / 60 ∧ (15 / 60 : ℝ) = 0.25 :=
  ⟨fun x h1 h2 => ite_eq_left ⟨h1, h2⟩, fun x h1 => ite_eq_right h1, by linarith,
    by rw [h.zaprt c d hcd, fen_del a b c d hac hcd hdb], by norm_num, by norm_num⟩
example := enakomerna mU _ 0 10 2 5 (by norm_num) zU (by norm_num) (by norm_num) (by norm_num)

/-- Eksponentna porazdelitev: gostota in P(T > t).
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#eksponentna
besedilo: »$$f(t) = \lambda e^{-\lambda t}, \qquad P(T > t) = e^{-\lambda t}, \quad t \ge 0.$$« -/
theorem eksponentna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (t : ℝ) (ht : 0 ≤ t) :
    fexp l t = l * Real.exp (-(l * t)) ∧ P.real {ω | t < T ω} = Real.exp (-(l * t)) :=
  ⟨ite_eq_left ht, exp_rep hl h t ht⟩
example := eksponentna mE _ 0.1 (by norm_num) zE 15 (by norm_num)

/-- Izpeljava F(t) in P(T > t).
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#eksponentna-izpeljava
besedilo: »Z integracijo dobimo $F(t) = \int_0^t \lambda e^{-\lambda s}\,ds = \big[-e^{-\lambda s}\big]_0^t = 1 - e^{-\lambda t}$, zato $P(T > t) = e^{-\lambda t}$.« -/
theorem eksponentna_izpeljava {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (t : ℝ) (ht : 0 ≤ t) : F P T t = ∫ s in (0 : ℝ)..t, l * Real.exp (-(l * s)) ∧
    ∫ s in (0 : ℝ)..t, l * Real.exp (-(l * s)) = -Real.exp (-(l * t)) - -Real.exp (-(l * 0)) ∧
    -Real.exp (-(l * t)) - -Real.exp (-(l * 0)) = 1 - Real.exp (-(l * t)) ∧
    P.real {ω | t < T ω} = Real.exp (-(l * t)) := by
  have h1 : ∫ s in (0 : ℝ)..t, l * Real.exp (-(l * s)) = -Real.exp (-(l * t)) - -Real.exp (-(l * 0)) :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun s => -Real.exp (-(l * s)))
      (fun s _ => hasDerivAt_neg_exp_mul_exp) (Continuous.intervalIntegrable (by fun_prop) _ _)
  have h2 : -Real.exp (-(l * t)) - -Real.exp (-(l * 0)) = 1 - Real.exp (-(l * t)) := by
    rw [mul_zero, neg_zero, Real.exp_zero]; ring
  have h3 := exp_rep hl h t ht
  refine ⟨?_, h1, h2, h3⟩
  rw [h1, h2, ← h3, (h.rep t).1]; ring
example := eksponentna_izpeljava mE _ 0.1 (by norm_num) zE 15 (by norm_num)

/-- Eksponentna je brez spomina.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#brez-spomina
besedilo: »Eksponentna porazdelitev je **brez spomina**: $P(T > s + t \mid T > s) = P(T > t)$« -/
theorem brez_spomina {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    pog P {ω | s + t < T ω} {ω | s < T ω} = P.real {ω | t < T ω} := by
  obtain ⟨-, h1, h2, h3, h4⟩ := exp_spomin hl h s t hs ht
  rw [h1, h2, h3, h4]
example := brez_spomina mE _ 0.1 (by norm_num) zE 20 1 (by norm_num) (by norm_num)

/-- Izrek o odsotnosti spomina.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#odsotnost-spomina
besedilo: »**Izrek (odsotnost spomina).** Če je $T \sim \mathrm{Exp}(\lambda)$, potem za vse $s, t \ge 0$ velja $P(T > s + t \mid T > s) = P(T > t)$.« -/
theorem odsotnost_spomina {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) : ∀ s t, 0 ≤ s → 0 ≤ t →
    pog P {ω | s + t < T ω} {ω | s < T ω} = P.real {ω | t < T ω} := brez_spomina P T l hl h
example := odsotnost_spomina mE _ 0.1 (by norm_num) zE 20 1 (by norm_num) (by norm_num)

/-- Dokaz odsotnosti spomina.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#spomin-dokaz
besedilo: »*Dokaz.* Ker je $\{T > s + t\} \subseteq \{T > s\}$, je $P(T > s + t \mid T > s) = \frac{P(T > s + t)}{P(T > s)} = \frac{e^{-\lambda(s+t)}}{e^{-\lambda s}} = e^{-\lambda t} = P(T > t)$. $\square$« -/
theorem spomin_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    {ω | s + t < T ω} ⊆ {ω | s < T ω} ∧
    pog P {ω | s + t < T ω} {ω | s < T ω} = P.real {ω | s + t < T ω} / P.real {ω | s < T ω} ∧
    P.real {ω | s + t < T ω} / P.real {ω | s < T ω} = Real.exp (-(l * (s + t))) / Real.exp (-(l * s)) ∧
    Real.exp (-(l * (s + t))) / Real.exp (-(l * s)) = Real.exp (-(l * t)) ∧
    Real.exp (-(l * t)) = P.real {ω | t < T ω} := exp_spomin hl h s t hs ht
example := spomin_dokaz mE _ 0.1 (by norm_num) zE 20 1 (by norm_num) (by norm_num)

/-! ## Normalna -/

/-- Gostota normalne je simetrična okoli μ.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#simetricna
besedilo: »simetrična okoli središča $\mu$« -/
theorem simetricna (μ σ h : ℝ) : fnor μ σ (μ + h) = fnor μ σ (μ - h) := by unfold fnor; congr 3; ring

/-- Gostota normalne porazdelitve je res gostota.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#normalna
besedilo: »$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\, e^{-\frac{(x-\mu)^2}{2\sigma^2}}.$$« -/
theorem normalna (μ σ : ℝ) (hσ : 0 < σ) :
    (∀ x, fnor μ σ x = 1 / (σ * √(2 * Real.pi)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2))) ∧ (∀ x, 0 < fnor μ σ x) ∧
    ∫ x, fnor μ σ x = 1 := ⟨fun _ => rfl, fnor_poz μ σ hσ, fnor_vsota μ σ hσ⟩
example := normalna 28 3 (by norm_num)

/-- Izrek o standardizaciji.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#standardizacija
besedilo: »**Izrek (standardizacija).** Če je $X \sim N(\mu, \sigma)$, potem je $Z = \frac{X - \mu}{\sigma} \sim N(0, 1)$, zato $P(X \le x) = \Phi\big(\frac{x - \mu}{\sigma}\big)$.« -/
theorem standardizacija {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Zvezna P X (fnor μ σ)) : Zvezna P (fun ω => (X ω - μ) / σ) (fnor 0 1) ∧
    ∀ x, P.real {ω | X ω ≤ x} = Fi ((x - μ) / σ) := ⟨nor_std hσ h, nor_F hσ h⟩
example := standardizacija mN _ 28 3 (by norm_num) zN

/-- Dokaz izreka o standardizaciji.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#standardizacija-dokaz
besedilo: »*Dokaz.* $P(Z \le z) = P(X \le \mu + \sigma z) = \int_{-\infty}^{\mu + \sigma z} \frac{1}{\sigma\sqrt{2\pi}} e^{-\frac{(x-\mu)^2}{2\sigma^2}}\,dx$. Z uvedbo nove spremenljivke $u = \frac{x - \mu}{\sigma}$, $dx = \sigma\,du$, meja $\mu + \sigma z$ preide v $z$ in integral v $\int_{-\infty}^{z} \frac{1}{\sqrt{2\pi}} e^{-u^2/2}\,du = \Phi(z)$. $\square$« -/
theorem standardizacija_dokaz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Zvezna P X (fnor μ σ)) (z : ℝ) :
    P.real {ω | (X ω - μ) / σ ≤ z} = P.real {ω | X ω ≤ μ + σ * z} ∧
    P.real {ω | X ω ≤ μ + σ * z} = ∫ x in Iic (μ + σ * z), 1 / (σ * √(2 * Real.pi)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2)) ∧
    (∀ x, HasDerivAt (fun x => (x - μ) / σ) (1 / σ) x) ∧ (μ + σ * z - μ) / σ = z ∧
    ∫ x in Iic (μ + σ * z), 1 / (σ * √(2 * Real.pi)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2)) =
      ∫ u in Iic z, 1 / √(2 * Real.pi) * Real.exp (-u ^ 2 / 2) ∧
    ∫ u in Iic z, 1 / √(2 * Real.pi) * Real.exp (-u ^ 2 / 2) = Fi z := by
  have e : (μ + σ * z - μ) / σ = z := by rw [add_sub_cancel_left, mul_div_cancel_left₀ _ hσ.ne']
  have h2 : ∫ u in Iic z, 1 / √(2 * Real.pi) * Real.exp (-u ^ 2 / 2) = Fi z := by
    rw [Fi]; congr 1; ext u; rw [fnor]; norm_num
  refine ⟨(nor_Z hσ h z).1, h.porazdelitvena _, fun x => ((hasDerivAt_id x).sub_const μ).div_const σ, e, ?_, h2⟩
  rw [h2]; exact (uvedba μ σ hσ _).trans (by rw [e])
example := standardizacija_dokaz mN _ 28 3 (by norm_num) zN 2

/-- Simetrija Φ, standardizacija in pravilo 68–95–99,7.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#simetrija-fi
besedilo: »Ker je standardna gostota soda, velja $\Phi(-z) = 1 - \Phi(z)$. Verjetnosti torej beremo iz tabele, potem ko vrednost **standardiziramo**: $z = \frac{x - \mu}{\sigma}$. Za grobo oceno: znotraj $\mu \pm \sigma$ leži približno $68\,\%$, znotraj $\mu \pm 2\sigma$ približno $95\,\%$ in znotraj $\mu \pm 3\sigma$ približno $99{,}7\,\%$ vrednosti.« -/
theorem simetrija_fi {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Zvezna P X (fnor μ σ)) : (∀ u, fnor 0 1 (-u) = fnor 0 1 u) ∧ (∀ z, Fi (-z) = 1 - Fi z) ∧
    (∀ x, P.real {ω | X ω ≤ x} = Fi ((x - μ) / σ)) ∧
    |P.real {ω | μ - 1 * σ ≤ X ω ∧ X ω ≤ μ + 1 * σ} - 0.68| < 0.005 ∧
    |P.real {ω | μ - 2 * σ ≤ X ω ∧ X ω ≤ μ + 2 * σ} - 0.95| < 0.005 ∧
    |P.real {ω | μ - 3 * σ ≤ X ω ∧ X ω ≤ μ + 3 * σ} - 0.997| < 0.0005 := by
  rw [nor_pas hσ h 1 (by norm_num), nor_pas hσ h 2 (by norm_num), nor_pas hσ h 3 (by norm_num), abs_lt, abs_lt, abs_lt]
  have h1 := Fi_1
  have h2 := Fi_2
  have h3 := Fi_3
  refine ⟨fun u => by unfold fnor; congr 3; ring, Fi_sim, nor_F hσ h, ?_, ?_, ?_⟩ <;> constructor <;> linarith
example := simetrija_fi mN _ 28 3 (by norm_num) zN

/-! ## Rešeni primeri -/

/-- Formula primera 1.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer1-formula
besedilo: »$P(X = k) = \binom{n}{k} p^k (1-p)^{n-k}$« -/
theorem primer1_formula (n : ℕ) (p : ℝ) (k : ℕ) (_hk : k ≤ n) :
    Pbin n p k = n.choose k * p ^ k * (1 - p) ^ (n - k) := bin n k p
example := primer1_formula 7 0.3 2 (by norm_num)

/-- Primer 1: izbira dveh dni izmed sedmih.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer1-izbira
besedilo: »Izbira dveh dni izmed sedmih: $\binom{7}{2} = 21$.« -/
theorem primer1_izbira : (Finset.powersetCard 2 (Finset.univ : Finset (Fin 7))).card = Nat.choose 7 2 ∧ Nat.choose 7 2 = 21 :=
  ⟨by simp, by decide⟩

/-- Primer 1: verjetnost enega vrstnega reda.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer1-red
besedilo: »Verjetnost enega vrstnega reda: $0{,}3^2 \cdot 0{,}7^5 = 0{,}09 \cdot 0{,}16807 \approx 0{,}01513$.« -/
theorem primer1_red (ω : Fin 7 → Bool) (h : uspehi ω = 2) : utez 7 0.3 ω = 0.3 ^ 2 * 0.7 ^ 5 ∧
    (0.3 ^ 2 * 0.7 ^ 5 : ℝ) = 0.09 * 0.16807 ∧ |(0.09 * 0.16807 : ℝ) - 0.01513| < 0.000005 :=
  ⟨by rw [utez_eq, h]; norm_num, by norm_num, by rw [abs_lt]; norm_num⟩
example := primer1_red (fun i => decide (i.val < 2)) (by decide)

/-- Primer 1: rezultat.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer1-rezultat
besedilo: »$P(X = 2) = 21 \cdot 0{,}01513 \approx 0{,}318$.« -/
theorem primer1_rezultat : Pbin 7 0.3 2 = 21 * (0.3 ^ 2 * 0.7 ^ 5) ∧ |(21 * 0.01513 : ℝ) - 0.318| < 0.0005 ∧
    |Pbin 7 0.3 2 - 0.318| < 0.0005 := by
  rw [bin, show Nat.choose 7 2 = 21 by decide, abs_lt, abs_lt]; norm_num

/-- Formula primera 2.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer2-formula
besedilo: »$P(X = k) = \dfrac{\lambda^k}{k!} e^{-\lambda}$, $\quad P(X \ge 2) = 1 - P(X = 0) - P(X = 1)$« -/
theorem primer2_formula (l : ℝ≥0) : (∀ k : ℕ, (poissonMeasure l).real {k} = (l : ℝ) ^ k / k ! * Real.exp (-l)) ∧
    (poissonMeasure l).real {k | 2 ≤ k} = 1 - (poissonMeasure l).real {0} - (poissonMeasure l).real {1} := by
  refine ⟨po l, ?_⟩
  rw [po_vsaj, po, po, Finset.sum_range_succ, Finset.sum_range_one]; ring

/-- Primer 2: brez potresa.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer2-nic
besedilo: »$P(X = 0) = e^{-2} \approx 0{,}1353$.« -/
theorem primer2_nic : (poissonMeasure 2).real {0} = Real.exp (-2) ∧ |Real.exp (-2) - 0.1353| < 0.00005 := by
  have := e2
  refine ⟨by rw [po]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩

/-- Primer 2: en potres.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer2-en
besedilo: »$P(X = 1) = 2 e^{-2} \approx 0{,}2707$.« -/
theorem primer2_en : (poissonMeasure 2).real {1} = 2 * Real.exp (-2) ∧ |2 * Real.exp (-2) - 0.2707| < 0.00005 := by
  have := e2
  refine ⟨by rw [po]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩

/-- Primer 2: vsaj dva potresa.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer2-vsaj
besedilo: »Komplement, ker je »vsaj dva« neskončno mnogo vrednosti: $P(X \ge 2) \approx 1 - 0{,}1353 - 0{,}2707 = 0{,}594$.« -/
theorem primer2_vsaj : (poissonMeasure 2).real {k | 2 ≤ k} = 1 - (poissonMeasure 2).real {0} - (poissonMeasure 2).real {1} ∧
    (1 - 0.1353 - 0.2707 : ℝ) = 0.594 ∧ |(poissonMeasure 2).real {k | 2 ≤ k} - 0.594| < 0.0005 := by
  have h := (primer2_formula 2).2
  have := e2
  refine ⟨h, by norm_num, ?_⟩
  rw [h, primer2_nic.1, primer2_en.1, abs_lt]; constructor <;> linarith

/-- Formula primera 3: čakanje in število udarov v času t.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer3-formula
besedilo: »$P(T > t) = e^{-\lambda t}$, $\quad P(T \le t) = 1 - e^{-\lambda t}$, $\quad P(X = k) = \dfrac{(\lambda t)^k}{k!} e^{-\lambda t}$« -/
theorem primer3_formula {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l t : ℝ≥0)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) : P.real {ω | (t : ℝ) < T ω} = Real.exp (-(l * t)) ∧
    P.real {ω | T ω ≤ (t : ℝ)} = 1 - Real.exp (-(l * t)) ∧
    ∀ k : ℕ, (poissonMeasure (l * t)).real {k} = ((l : ℝ) * t) ^ k / k ! * Real.exp (-(l * t)) := by
  have h3 := exp_rep (NNReal.coe_pos.mpr hl) h t t.2
  refine ⟨h3, ?_, fun k => by rw [po]; push_cast; rfl⟩
  have h4 := (h.rep t).1
  rw [h3, F] at h4; linarith
example := primer3_formula mE (fun x => x) ⟨0.1, by norm_num⟩ 15 (NNReal.coe_pos.mp (show (0 : ℝ) < 0.1 by norm_num)) zE

/-- Primer 3: enote.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer3-enote
besedilo: »Enote izenačimo: $\lambda = \frac{6}{60\,\mathrm{min}} = 0{,}1\,\mathrm{min^{-1}}$.« -/
theorem primer3_enote : (6 / 60 : ℝ) = 0.1 := by norm_num

/-- Primer 3 (a).
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer3-a
besedilo: »(a) $\lambda t = 0{,}1 \cdot 15 = 1{,}5$, zato $P(T > 15) = e^{-1{,}5} \approx 0{,}223$.« -/
theorem primer3_a {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ)
    (h : Zvezna P T (fexp 0.1)) : (0.1 * 15 : ℝ) = 1.5 ∧ P.real {ω | 15 < T ω} = Real.exp (-1.5) ∧
    |Real.exp (-1.5) - 0.223| < 0.0005 := by
  have h2 : 0.2231 < Real.exp (-1.5) ∧ Real.exp (-1.5) < 0.2232 := by
    refine exp_pribl 6 _ _ _ ?_ ?_ ?_ <;> norm_num [Finset.sum_range_succ, Nat.factorial]
  refine ⟨by norm_num, by rw [exp_rep (by norm_num) h 15 (by norm_num)]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := primer3_a mE _ zE

/-- Primer 3 (b): zahteva.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer3-b
besedilo: »(b) Zahtevamo $1 - e^{-0{,}1 t} = 0{,}9$, torej $e^{-0{,}1 t} = 0{,}1$.« -/
theorem primer3_b {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ)
    (h : Zvezna P T (fexp 0.1)) (t : ℝ) (ht : 0 ≤ t) :
    (P.real {ω | T ω ≤ t} = 0.9 ↔ 1 - Real.exp (-(0.1 * t)) = 0.9) ∧
    (1 - Real.exp (-(0.1 * t)) = 0.9 ↔ Real.exp (-(0.1 * t)) = 0.1) := by
  have h3 := exp_rep (by norm_num) h t ht
  have h4 := (h.rep t).1
  rw [h3, F] at h4
  constructor <;> constructor <;> intro h5 <;> linarith
example := primer3_b mE _ zE 23 (by norm_num)

/-- Primer 3 (b): logaritmiranje.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer3-log
besedilo: »Logaritmiramo: $0{,}1\, t = \ln 10 \approx 2{,}303$, zato $t \approx 23{,}0\,\mathrm{min}$.« -/
theorem primer3_log (t : ℝ) : (Real.exp (-(0.1 * t)) = 0.1 ↔ 0.1 * t = Real.log 10) ∧ |Real.log 10 - 2.303| < 0.0005 ∧
    (0.1 * t = Real.log 10 → |t - 23.0| < 0.05) := by
  have h3 : Real.exp (-Real.log 10) = 0.1 := by rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num
  have h := ln10
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, fun h2 => by rw [abs_lt]; constructor <;> linarith⟩
  rw [← h3, Real.exp_eq_exp, neg_inj]
example := (primer3_log (10 * Real.log 10)).2.2 (by ring)

/-- Primer 3 (c): brez spomina, parameter za 10 minut je 1.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer3-c
besedilo: »eksponentna porazdelitev je brez spomina, zato $20$ mirnih minut na nadaljevanje ne vpliva. Število udarov $X$ v $10$ minutah je Poissonovo s parametrom $\lambda t = 0{,}1 \cdot 10 = 1$.« -/
theorem primer3_c {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ)
    (h : Zvezna P T (fexp 0.1)) : (∀ t, 0 ≤ t → pog P {ω | 20 + t < T ω} {ω | 20 < T ω} = P.real {ω | t < T ω}) ∧
    (0.1 * 10 : ℝ) = 1 :=
  ⟨fun t ht => brez_spomina P T 0.1 (by norm_num) h 20 t (by norm_num) ht, by norm_num⟩
example := (primer3_c mE _ zE).1 10 (by norm_num)

/-- Primer 3 (c): nič udarov ali en udar.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer3-nic-en
besedilo: »$P(X = 0) = e^{-1} \approx 0{,}3679$ in $P(X = 1) = 1 \cdot e^{-1} \approx 0{,}3679$.« -/
theorem primer3_nic_en : (poissonMeasure 1).real {0} = Real.exp (-1) ∧ |Real.exp (-1) - 0.3679| < 0.00005 ∧
    (poissonMeasure 1).real {1} = 1 * Real.exp (-1) := by
  have := e1
  refine ⟨by rw [po]; norm_num, by rw [abs_lt]; constructor <;> linarith, by rw [po]; norm_num⟩

/-- Primer 3 (c): vsaj dva udara.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer3-vsaj
besedilo: »Komplement: $P(X \ge 2) = 1 - 2e^{-1} \approx 0{,}264$.« -/
theorem primer3_vsaj : (poissonMeasure 1).real {k | 2 ≤ k} = 1 - 2 * Real.exp (-1) ∧
    |1 - 2 * Real.exp (-1) - 0.264| < 0.0005 := by
  have := e1
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith⟩
  rw [(primer2_formula 1).2, primer3_nic_en.1, primer3_nic_en.2.2]; ring

/-- Formula primera 4.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer4-formula
besedilo: »$z = \dfrac{x - \mu}{\sigma}$, $\quad P(X > x) = 1 - \Phi(z)$« -/
theorem primer4_formula {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Zvezna P X (fnor μ σ)) (x z : ℝ) (hz : z = (x - μ) / σ) : P.real {ω | x < X ω} = 1 - Fi z := by
  rw [(h.rep x).1, F, nor_F hσ h, hz]
example := primer4_formula mN _ 28 3 (by norm_num) zN 34 2 (by norm_num)

/-- Primer 4: standardizacija.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer4-z
besedilo: »Standardiziramo: $z = \frac{34 - 28}{3} = 2$.« -/
theorem primer4_z : ((34 - 28) / 3 : ℝ) = 2 := by norm_num

/-- Primer 4: rezultat; Φ(2) ≈ 0,9772 je dokazano.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#primer4-rezultat
besedilo: »$1 - 0{,}9772 = 0{,}0228$. Približno $2{,}3\,\%$ julijskih dni, torej v povprečju manj kot en dan na mesec, preseže $34\,^\circ\mathrm{C}$.« -/
theorem primer4_rezultat {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (h : Zvezna P X (fnor 28 3)) : |Fi 2 - 0.9772| < 0.00006 ∧ (1 - 0.9772 : ℝ) = 0.0228 ∧
    P.real {ω | 34 < X ω} = 1 - Fi 2 ∧ |P.real {ω | 34 < X ω} - 0.023| < 0.0005 ∧ 31 * P.real {ω | 34 < X ω} < 1 := by
  have h2 := Fi_2
  have h3 := primer4_formula P X 28 3 (by norm_num) h 34 2 (by norm_num)
  rw [h3, abs_lt, abs_lt]
  refine ⟨?_, by norm_num, rfl, ?_, by linarith⟩ <;> constructor <;> linarith
example := primer4_rezultat mN _ zN

/-! ## Pogoste napake in povzetek -/

/-- Vsaj enkrat: komplement.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#vsaj-enkrat
besedilo: »Za »vsaj enkrat« vzemi komplement: $1 - (1-p)^n$« -/
theorem vsaj_enkrat (n : ℕ) (p : ℝ) : Pvsaj n p 1 = 1 - (1 - p) ^ n := by
  rw [vsaj_kompl n 1 p (by omega), Finset.sum_range_one, bin]; simp

/-- Brez binomskega koeficienta dobimo en sam vrstni red.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#napaka-koeficient
besedilo: »Kdor za dva nevihtna dneva v tednu izračuna le $0{,}3^2 \cdot 0{,}7^5$, upošteva en sam vrstni red (npr. ponedeljek in torek). Dni lahko izberemo na $\binom{7}{2} = 21$ načinov« -/
theorem napaka_koeficient : utez 7 0.3 ![true, true, false, false, false, false, false] = 0.3 ^ 2 * 0.7 ^ 5 ∧
    (Finset.univ.filter fun ω : Fin 7 → Bool => uspehi ω = 2).card = Nat.choose 7 2 ∧ Nat.choose 7 2 = 21 ∧
    Pbin 7 0.3 2 ≠ 0.3 ^ 2 * 0.7 ^ 5 := by
  refine ⟨(primer1_red _ (by decide)).1, st_vrstnih 7 2, by decide, ?_⟩
  rw [bin, show Nat.choose 7 2 = 21 by decide]; norm_num

/-- Gostota ni verjetnost; gostota U[0, 1/2] je 2.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#gostota-ni
besedilo: »$f(28)$ ni $P(X = 28)$; ta je pri zvezni spremenljivki $0$. Gostota je lahko celo večja od $1$. Verjetnost je šele ploščina pod $f$ nad intervalom.« -/
theorem gostota_ni {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (f : ℝ → ℝ) (h : Zvezna P X f) : (P.real {ω | X ω = 28} = 0 ∧ (f 28 ≠ 0 → f 28 ≠ P.real {ω | X ω = 28})) ∧
    ((∀ x, 0 ≤ fen 0 (1 / 2) x) ∧ ∫ x, fen 0 (1 / 2) x = 1 ∧ 1 < fen 0 (1 / 2) 0) ∧
    ∀ a b, a ≤ b → P.real {ω | a ≤ X ω ∧ X ω ≤ b} = ∫ x in a..b, f x := by
  have h1 := (h.tocka 28).2.2
  exact ⟨⟨h1, fun h2 => by rwa [h1]⟩, ⟨fen_nn _ _ (by norm_num), fen_vsota _ _ (by norm_num), by norm_num [fen]⟩, h.zaprt⟩
example := (gostota_ni mN _ _ zN).1.2 (fnor_poz 28 3 (by norm_num) 28).ne'

/-- Strela ni na vrsti.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#na-vrsti
besedilo: »Dolgo čakanje ne poveča verjetnosti udara v naslednji minuti; eksponentna porazdelitev je brez spomina.« -/
theorem na_vrsti {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (s : ℝ) (hs : 0 ≤ s) :
    pog P {ω | s + 1 < T ω} {ω | s < T ω} = P.real {ω | 1 < T ω} := brez_spomina P T l hl h s 1 hs (by norm_num)
example := na_vrsti mE _ 0.1 (by norm_num) zE 20 (by norm_num)

/-- Povzetek: zvezna spremenljivka.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#povzetek-vrsti
besedilo: »Zvezna: gostota $f$, verjetnost je ploščina pod njo; $P(X = a) = 0$.« -/
theorem povzetek_vrsti {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (f : ℝ → ℝ)
    (h : Zvezna P X f) : (∀ a b, a ≤ b → P.real {ω | a ≤ X ω ∧ X ω ≤ b} = ∫ x in a..b, f x) ∧
    ∀ a, P.real {ω | X ω = a} = 0 := ⟨h.zaprt, fun a => (h.tocka a).2.2⟩
example := (povzetek_vrsti mN _ _ zN).1 0 1 (by norm_num)

/-- Povzetek: binomska.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#povzetek-binomska
besedilo: »število uspehov v $n$ neodvisnih poskusih, $P(X=k) = \binom{n}{k}p^k(1-p)^{n-k}$.« -/
theorem povzetek_binomska (n k : ℕ) (p : ℝ) : Pz n p (Finset.univ.filter fun ω => uspehi ω = k) =
    n.choose k * p ^ k * (1 - p) ^ (n - k) := bin n k p

/-- Povzetek: Poissonova.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#povzetek-poissonova
besedilo: »Poissonova s parametrom $\lambda$: število dogodkov v intervalu, $P(X=k) = \frac{\lambda^k}{k!}e^{-\lambda}$.« -/
theorem povzetek_poissonova (l : ℝ≥0) (k : ℕ) : (poissonMeasure l).real {k} = (l : ℝ) ^ k / k ! * Real.exp (-l) := po l k

/-- Povzetek: enakomerna.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#povzetek-enakomerna
besedilo: »Enakomerna na $[a,b]$: $f = \frac{1}{b-a}$, verjetnost je delež dolžine.« -/
theorem povzetek_enakomerna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (a b c d : ℝ)
    (h : Zvezna P X (fen a b)) (hac : a ≤ c) (hcd : c ≤ d) (hdb : d ≤ b) :
    (∀ x, a ≤ x → x ≤ b → fen a b x = 1 / (b - a)) ∧ P.real {ω | c ≤ X ω ∧ X ω ≤ d} = (d - c) / (b - a) :=
  ⟨fun x h1 h2 => ite_eq_left ⟨h1, h2⟩, by rw [h.zaprt c d hcd, fen_del a b c d hac hcd hdb]⟩
example := povzetek_enakomerna mU _ 0 10 2 5 zU (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: eksponentna.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#povzetek-eksponentna
besedilo: »Eksponentna: čas do naslednjega dogodka, $P(T > t) = e^{-\lambda t}$, brez spomina.« -/
theorem povzetek_eksponentna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    P.real {ω | t < T ω} = Real.exp (-(l * t)) ∧ pog P {ω | s + t < T ω} {ω | s < T ω} = P.real {ω | t < T ω} :=
  ⟨exp_rep hl h t ht, brez_spomina P T l hl h s t hs ht⟩
example := povzetek_eksponentna mE _ 0.1 (by norm_num) zE 20 1 (by norm_num) (by norm_num)

/-- Povzetek: normalna.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#povzetek-normalna
besedilo: »standardiziraj $z = \frac{x-\mu}{\sigma}$ in beri $\Phi(z)$« -/
theorem povzetek_normalna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Zvezna P X (fnor μ σ)) (x z : ℝ) (hz : z = (x - μ) / σ) : P.real {ω | X ω ≤ x} = Fi z := by
  rw [hz]; exact nor_F hσ h x
example := povzetek_normalna mN _ 28 3 (by norm_num) zN 34 2 (by norm_num)

/-! ## Za izpit -/

/-- P(a < X ≤ b) = F(b) − F(a).
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#izpit-f
besedilo: »$P(a < X \le b) = F(b) - F(a)$;« -/
theorem izpit_F {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (hX : Measurable X)
    (a b : ℝ) (hab : a < b) : P.real {ω | a < X ω ∧ X ω ≤ b} = F P X b - F P X a := F_razlika P X hX a b hab.le
example := izpit_F mN (fun x => x) measurable_id 0 1 (by norm_num)

/-- Pri zvezni je P(X = a) = 0.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#izpit-tocka
besedilo: »pri zvezni $P(X = a) = 0$;« -/
theorem izpit_tocka {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (f : ℝ → ℝ)
    (h : Zvezna P X f) (a : ℝ) : P.real {ω | X ω = a} = 0 := (h.tocka a).2.2
example := izpit_tocka mN _ _ zN 28

/-- Skupna verjetnost je 1.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#izpit-vsota
besedilo: »pri binomski, Poissonovi in eksponentni pa še dokaz, da je skupna verjetnost $1$;« -/
theorem izpit_vsota : (∀ (n : ℕ) (p : ℝ), ∑ k ∈ Finset.range (n + 1), Pbin n p k = 1) ∧
    (∀ l : ℝ≥0, ∑' k : ℕ, (poissonMeasure l).real {k} = 1) ∧ ∀ l : ℝ, 0 < l → ∫ t, fexp l t = 1 := by
  refine ⟨fun n p => ?_, fun l => ?_, fexp_vsota⟩
  · simp_rw [bin]; exact (bin_vsota n p).1.trans (bin_vsota n p).2
  · simp_rw [po]; exact (poissonova_vsota l).1.trans (poissonova_vsota l).2
example := izpit_vsota.2.2 2 (by norm_num)

/-- Izpeljava P(T > t) in odsotnost spomina.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#izpit-eksponentna
besedilo: »izpeljavo $P(T > t) = e^{-\lambda t}$ in dokaz, da je eksponentna porazdelitev brez spomina;« -/
theorem izpit_eksponentna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    P.real {ω | t < T ω} = Real.exp (-(l * t)) ∧ pog P {ω | s + t < T ω} {ω | s < T ω} = P.real {ω | t < T ω} :=
  povzetek_eksponentna P T l hl h s t hs ht
example := izpit_eksponentna mE _ 0.1 (by norm_num) zE 20 1 (by norm_num) (by norm_num)

/-- Simetrija Φ.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#izpit-fi
besedilo: »zvezo $\Phi(-z) = 1 - \Phi(z)$.« -/
theorem izpit_fi (z : ℝ) : Fi (-z) = 1 - Fi z := Fi_sim z

/-! ## Naloga 1 -/

/-- Pomožno: kvantila 0,90 in 0,95.
pomozno -/
theorem kvantila : (Fi 1.28155 < 0.9 ∧ 0.9 < Fi 1.28165) ∧ Fi 1.64485 < 0.95 ∧ 0.95 < Fi 1.64495 := by
  have h1 : 0.89 < Fi 1.28155 ∧ Fi 1.28155 < 0.9 := by
    refine Fi_meje 7 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  have h2 : 0.9 < Fi 1.28165 ∧ Fi 1.28165 < 0.91 := by
    refine Fi_meje 7 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  have h3 : 0.94 < Fi 1.64485 ∧ Fi 1.64485 < 0.95 := by
    refine Fi_meje 9 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  have h4 : 0.95 < Fi 1.64495 ∧ Fi 1.64495 < 0.96 := by
    refine Fi_meje 9 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  exact ⟨⟨h1.2, h2.1⟩, h3.2, h4.1⟩

/-- Naloga 1: prva enačba (kvantil 1,2816 na štiri decimalke).
izpolnljivo: ročno – μ = 32 − qσ, kjer je q natančni kvantil 0,90; obstaja, ker je Φ zvezna.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga1-prva
besedilo: »$P(X > 32) = 0{,}10$, zato $\Phi\big(\frac{32 - \mu}{\sigma}\big) = 0{,}90$ in $\frac{32 - \mu}{\sigma} = 1{,}2816$.« -/
theorem naloga1_prva {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Zvezna P X (fnor μ σ)) (h1 : P.real {ω | 32 < X ω} = 0.10) :
    Fi ((32 - μ) / σ) = 0.90 ∧ |(32 - μ) / σ - 1.2816| < 0.00005 := by
  have h2 := primer4_formula P X μ σ hσ h 32 _ rfl
  have h3 : Fi ((32 - μ) / σ) = 0.90 := by rw [h1] at h2; linarith
  obtain ⟨h4, h5⟩ := Fi_obrat _ 0.9 1.28155 1.28165 (by rw [h3]; norm_num) kvantila.1.1 kvantila.1.2
  exact ⟨h3, by rw [abs_lt]; constructor <;> linarith⟩

/-- Naloga 1: druga enačba (kvantil 1,6449 na štiri decimalke).
izpolnljivo: ročno – μ = 20 + qσ, kjer je q natančni kvantil 0,95; obstaja, ker je Φ zvezna.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga1-druga
besedilo: »$P(X < 20) = 0{,}05$, zato $\Phi\big(\frac{20 - \mu}{\sigma}\big) = 0{,}05$. Ker je $\Phi(-1{,}6449) = 1 - 0{,}95 = 0{,}05$, je $\frac{20 - \mu}{\sigma} = -1{,}6449$.« -/
theorem naloga1_druga {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ) (μ σ : ℝ)
    (hσ : 0 < σ) (h : Zvezna P X (fnor μ σ)) (h1 : P.real {ω | X ω < 20} = 0.05) :
    Fi ((20 - μ) / σ) = 0.05 ∧ Fi (-1.6449) = 1 - Fi 1.6449 ∧ |Fi 1.6449 - 0.95| < 0.00005 ∧ (1 - 0.95 : ℝ) = 0.05 ∧
    |(20 - μ) / σ - -1.6449| < 0.00005 := by
  have h3 : Fi ((20 - μ) / σ) = 0.05 := by rw [← nor_F hσ h, ← h.strogo, h1]
  have h6 : Fi (-((20 - μ) / σ)) = 0.95 := by rw [Fi_sim, h3]; norm_num
  obtain ⟨h4, h5⟩ := Fi_obrat _ 0.95 1.64485 1.64495 h6 kvantila.2.1 kvantila.2.2
  have h7 : 0.94996 < Fi 1.6449 ∧ Fi 1.6449 < 0.95004 := by
    refine Fi_meje 8 _ _ _ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]
  refine ⟨h3, Fi_sim _, ?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 1: σ iz razlike enačb.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga1-sigma
besedilo: »Enačbi odštejemo: $32 - 20 = (1{,}2816 + 1{,}6449)\,\sigma$, zato $\sigma = 12/2{,}9265 \approx 4{,}10\,^\circ\mathrm{C}$.« -/
theorem naloga1_sigma (μ σ : ℝ) (hσ : 0 < σ) (h1 : (32 - μ) / σ = 1.2816) (h2 : (20 - μ) / σ = -1.6449) :
    32 - 20 = (1.2816 + 1.6449) * σ ∧ σ = 12 / 2.9265 ∧ |σ - 4.10| < 0.005 := by
  rw [div_eq_iff hσ.ne'] at h1 h2
  have h3 : σ = 12 / 2.9265 := by linarith
  refine ⟨by linarith, h3, ?_⟩
  rw [h3, abs_lt]; norm_num
example := naloga1_sigma (32 - 1.2816 * (12 / 2.9265)) (12 / 2.9265) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1: μ.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga1-mu
besedilo: »$\mu = 32 - 1{,}2816 \cdot 4{,}100 \approx 26{,}7\,^\circ\mathrm{C}$.« -/
theorem naloga1_mu (μ σ : ℝ) (hσ : 0 < σ) (h1 : (32 - μ) / σ = 1.2816) (h2 : (20 - μ) / σ = -1.6449) :
    μ = 32 - 1.2816 * σ ∧ |σ - 4.100| < 0.0005 ∧ |(32 - 1.2816 * 4.100 : ℝ) - 26.7| < 0.05 ∧ |μ - 26.7| < 0.05 := by
  have h3 := (naloga1_sigma μ σ hσ h1 h2).2.1
  rw [div_eq_iff hσ.ne'] at h1
  have h4 : μ = 32 - 1.2816 * σ := by linarith
  refine ⟨h4, ?_, ?_, ?_⟩
  · rw [h3, abs_lt]; norm_num
  · rw [abs_lt]; norm_num
  · rw [h4, h3, abs_lt]; norm_num
example := naloga1_mu (32 - 1.2816 * (12 / 2.9265)) (12 / 2.9265) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1 (b): nič ali en dan.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga1-nic-en
besedilo: »$P(Y = 0) = 0{,}9^5 = 0{,}59049$, $P(Y = 1) = 5 \cdot 0{,}1 \cdot 0{,}9^4 = 0{,}32805$.« -/
theorem naloga1_nic_en : Pbin 5 0.1 0 = 0.9 ^ 5 ∧ (0.9 ^ 5 : ℝ) = 0.59049 ∧ Pbin 5 0.1 1 = 5 * 0.1 * 0.9 ^ 4 ∧
    (5 * 0.1 * 0.9 ^ 4 : ℝ) = 0.32805 := by
  rw [bin, bin]; norm_num

/-- Naloga 1 (b): vsaj dva dneva.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga1-vsaj
besedilo: »Komplement: $P(Y \ge 2) = 1 - 0{,}59049 - 0{,}32805 = 0{,}08146$.« -/
theorem naloga1_vsaj : Pvsaj 5 0.1 2 = 1 - Pbin 5 0.1 0 - Pbin 5 0.1 1 ∧ Pvsaj 5 0.1 2 = 1 - 0.59049 - 0.32805 ∧
    (1 - 0.59049 - 0.32805 : ℝ) = 0.08146 := by
  rw [vsaj_kompl 5 2 _ (by norm_num), Finset.sum_range_succ, Finset.sum_range_one, bin, bin]; norm_num

/-! ## Naloga 2 -/

/-- Definicija zvezne spremenljivke.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga2-zvezna
besedilo: »$X$ je zvezna, če obstaja $f \ge 0$ z $\int_{-\infty}^{\infty} f = 1$, da je $F(x) = P(X \le x) = \int_{-\infty}^{x} f(t)\,dt$ za vsak $x$.« -/
theorem naloga2_zvezna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (f : ℝ → ℝ) :
    Zvezna P X f ↔ Measurable X ∧ (∀ x, 0 ≤ f x) ∧ ∫ x, f x = 1 ∧ ∀ x, P.real {ω | X ω ≤ x} = ∫ t in Iic x, f t :=
  ⟨fun h => ⟨h.1, h.2, h.3, h.4⟩, fun h => ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩⟩
example := (naloga2_zvezna mE (fun x => x) (fexp 0.1)).mp zE

/-- Gostota eksponentne porazdelitve.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga2-gostota
besedilo: »Naj bo $\lambda > 0$. $T \sim \mathrm{Exp}(\lambda)$ ima gostoto $f(t) = \lambda e^{-\lambda t}$ za $t \ge 0$ in $f(t) = 0$ za $t < 0$.« -/
theorem naloga2_gostota (l : ℝ) : (∀ t, 0 ≤ t → fexp l t = l * Real.exp (-(l * t))) ∧ ∀ t, t < 0 → fexp l t = 0 :=
  ⟨fun _ h => ite_eq_left h, fun _ h => ite_eq_right (not_le.mpr h)⟩
example := (naloga2_gostota 2).1 1 (by norm_num)
example := (naloga2_gostota 2).2 (-1) (by norm_num)

/-- Gostota eksponentne je res gostota.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga2-integral
besedilo: »Očitno je $f \ge 0$ in $\int_0^{\infty} \lambda e^{-\lambda t}\,dt = \big[-e^{-\lambda t}\big]_0^{\infty} = 0 - (-1) = 1$.« -/
theorem naloga2_integral (l : ℝ) (hl : 0 < l) : (∀ t, 0 ≤ fexp l t) ∧
    ∫ t in Ioi (0 : ℝ), l * Real.exp (-(l * t)) = 0 - (-1) ∧ (0 - (-1) : ℝ) = 1 ∧
    Tendsto (fun t => -Real.exp (-(l * t))) atTop (𝓝 0) ∧ -Real.exp (-(l * 0)) = -1 := by
  refine ⟨fexp_nn l hl, ?_, by norm_num, ?_, by simp⟩
  · have h := fexp_rep l hl 0 le_rfl
    rw [mul_zero, neg_zero, Real.exp_zero] at h
    rw [show (0 - (-1) : ℝ) = 1 by norm_num, ← h]
    refine setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
    simp only [fexp]
    rw [ite_eq_left (le_of_lt hx)]
  · rw [← neg_zero]
    exact (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hl)).neg
example := naloga2_integral 2 (by norm_num)

/-- P(T > t) kot integral do neskončnosti.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga2-rep
besedilo: »Za $t \ge 0$: $P(T > t) = \int_t^{\infty} \lambda e^{-\lambda s}\,ds = \big[-e^{-\lambda s}\big]_t^{\infty} = e^{-\lambda t}$.« -/
theorem naloga2_rep {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (t : ℝ) (ht : 0 ≤ t) :
    P.real {ω | t < T ω} = ∫ s in Ioi t, l * Real.exp (-(l * s)) ∧
    ∫ s in Ioi t, l * Real.exp (-(l * s)) = 0 - -Real.exp (-(l * t)) ∧ 0 - -Real.exp (-(l * t)) = Real.exp (-(l * t)) := by
  have h1 : ∫ s in Ioi t, l * Real.exp (-(l * s)) = Real.exp (-(l * t)) := by
    rw [← fexp_rep l hl t ht]
    refine setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
    simp only [fexp]
    rw [ite_eq_left (ht.trans (le_of_lt hx))]
  exact ⟨by rw [h1, exp_rep hl h t ht], by rw [h1]; ring, by ring⟩
example := naloga2_rep mE _ 0.1 (by norm_num) zE 15 (by norm_num)

/-- Brez spomina, korak naloge 2.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga2-spomin
besedilo: »Za $s, t \ge 0$ je $\{T > s + t\} \subseteq \{T > s\}$, zato $P(T > s + t \mid T > s) = \frac{e^{-\lambda(s+t)}}{e^{-\lambda s}} = e^{-\lambda t} = P(T > t)$.« -/
theorem naloga2_spomin {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    {ω | s + t < T ω} ⊆ {ω | s < T ω} ∧
    pog P {ω | s + t < T ω} {ω | s < T ω} = Real.exp (-(l * (s + t))) / Real.exp (-(l * s)) ∧
    Real.exp (-(l * (s + t))) / Real.exp (-(l * s)) = Real.exp (-(l * t)) ∧
    Real.exp (-(l * t)) = P.real {ω | t < T ω} := by
  obtain ⟨h0, h1, h2, h3, h4⟩ := exp_spomin hl h s t hs ht
  exact ⟨h0, h1.trans h2, h3, h4⟩
example := naloga2_spomin mE _ 0.1 (by norm_num) zE 20 1 (by norm_num) (by norm_num)

/-- Enakomerna na [0, 10] ni brez spomina.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#naloga2-enakomerna
besedilo: »Enakomerna na $[0, 10]$: $P(T > t) = \frac{10 - t}{10}$ za $0 \le t \le 10$. Protiprimer s $s = 5$, $t = 2$: $P(T > 7 \mid T > 5) = \frac{P(T > 7)}{P(T > 5)} = \frac{0{,}3}{0{,}5} = 0{,}6$, a $P(T > 2) = 0{,}8$.« -/
theorem naloga2_enakomerna {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ)
    (h : Zvezna P T (fen 0 10)) : (∀ t, 0 ≤ t → t ≤ 10 → P.real {ω | t < T ω} = (10 - t) / 10) ∧
    pog P {ω | 7 < T ω} {ω | 5 < T ω} = P.real {ω | 7 < T ω} / P.real {ω | 5 < T ω} ∧
    P.real {ω | 7 < T ω} / P.real {ω | 5 < T ω} = 0.3 / 0.5 ∧ (0.3 / 0.5 : ℝ) = 0.6 ∧ P.real {ω | 2 < T ω} = 0.8 := by
  have h1 : ∀ t, 0 ≤ t → t ≤ 10 → P.real {ω | t < T ω} = (10 - t) / 10 := by
    intro t h0 h1
    have h2 := h.vsota
    have h3 := integral_add_compl (μ := volume) (measurableSet_Iic (a := 0)) h.int
    have h4 : ∫ x in Iic (0 : ℝ), fen 0 10 x = 0 := by
      rw [integral_Iic_eq_integral_Iio, setIntegral_congr_fun measurableSet_Iio (g := fun _ => 0), integral_zero]
      intro x hx
      exact ite_eq_right fun h5 => absurd h5.1 (not_le.mpr hx)
    have h5 : F P T t - F P T 0 = (t - 0) / (10 - 0) := by
      rw [← F_razlika P T h.merljiva 0 t h0, h.interval 0 t h0, fen_del 0 10 0 t le_rfl h0 h1]
    have h6 : F P T 0 = 0 := by rw [h.porazdelitvena, h4]
    rw [(h.rep t).1]; rw [h6] at h5; linarith
  refine ⟨h1, ?_, ?_, by norm_num, by rw [h1 2 (by norm_num) (by norm_num)]; norm_num⟩
  · rw [pog_def P _ _ (measurableSet_lt measurable_const h.merljiva), inter_eq_left.mpr]
    intro ω hω; simp only [mem_ofPred_eq] at *; linarith
  · rw [h1 7 (by norm_num) (by norm_num), h1 5 (by norm_num) (by norm_num)]; norm_num
example := (naloga2_enakomerna mU _ zU).1 2 (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Vrh normalne in ploščina enakomerne.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#vrh-in-ploscina
besedilo: »normalna je zvon z vrhom pri $\mu$; enakomerna je vodoraven pravokotnik nad $[a, b]$ z višino $\frac{1}{b-a}$, da je njegova ploščina $1$« -/
theorem vrh_in_ploscina : (∀ μ σ x : ℝ, 0 < σ → fnor μ σ x ≤ fnor μ σ μ) ∧
    ∀ a b : ℝ, a < b → (∀ x, a ≤ x → x ≤ b → fen a b x = 1 / (b - a)) ∧ (b - a) * (1 / (b - a)) = 1 ∧ ∫ x, fen a b x = 1 := by
  refine ⟨fun μ σ x hσ => ?_, fun a b hab => ⟨fun x h1 h2 => ite_eq_left ⟨h1, h2⟩, ?_, fen_vsota a b hab⟩⟩
  · unfold fnor
    refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by positivity)
    rw [sub_self, neg_div, neg_div]
    have : 0 ≤ (x - μ) ^ 2 / (2 * σ ^ 2) := by positivity
    simpa using this
  · have : b - a ≠ 0 := by linarith
    field_simp
example := vrh_in_ploscina.1 0 1 2 one_pos
example := vrh_in_ploscina.2 0 1 one_pos

/-- Detektor: leto dni brez odpovedi.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#detektor
besedilo: »vse leto ($8760\,\mathrm{h}$) pa brez odpovedi deluje z verjetnostjo $e^{-0{,}1752} \approx 0{,}84$« -/
theorem detektor {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ)
    (h : Zvezna P T (fexp (2 * 10⁻¹ ^ 5))) : P.real {ω | 8760 < T ω} = Real.exp (-0.1752) ∧ |Real.exp (-0.1752) - 0.84| < 0.005 := by
  have h2 : 0.8392 < Real.exp (-0.1752) ∧ Real.exp (-0.1752) < 0.8394 := by
    refine exp_pribl 3 _ _ _ ?_ ?_ ?_ <;> norm_num [Finset.sum_range_succ, Nat.factorial]
  exact ⟨by rw [exp_rep (by norm_num) h _ (by norm_num)]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := @detektor ℝ _ (mera (fexp (2 * 10⁻¹ ^ 5))) (mera_verj _ (fexp_nn _ (by norm_num)) (fexp_vsota _ (by norm_num)))
  (fun x => x) (mera_zvezna _ (fexp_nn _ (by norm_num)) (fexp_vsota _ (by norm_num)))

/-- Nezgode: P(X ≥ 7) pri povprečju 3.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#nezgode
besedilo: »Pri povprečju $3$ na leto je $P(X \ge 7) \approx 0{,}034$« -/
theorem nezgode : |(poissonMeasure 3).real {k | 7 ≤ k} - 0.034| < 0.0005 := by
  have h2 : 0.049786 < Real.exp (-3) ∧ Real.exp (-3) < 0.0497873 := by
    refine exp_pribl 10 _ _ _ ?_ ?_ ?_ <;> norm_num [Finset.sum_range_succ, Nat.factorial]
  rw [po_vsaj, ← Finset.sum_mul, abs_lt]
  norm_num [Finset.sum_range_succ, Nat.factorial]
  constructor <;> linarith

/-- Dokaz Poissonovega izreka: p_n gre proti 0.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#poisson-p
besedilo: »Naj bo $\lambda_n = n p_n$, torej $\lambda_n \to \lambda$ in $p_n = \lambda_n / n \to 0$; za dovolj velike $n$ je $0 < p_n < 1$« -/
theorem poisson_p (p : ℕ → ℝ) (l : ℝ) (hl : 0 < l) (h : Tendsto (fun n : ℕ => n * p n) atTop (𝓝 l)) :
    (∀ n : ℕ, 0 < n → p n = n * p n / n) ∧ Tendsto p atTop (𝓝 0) ∧ ∀ᶠ n in atTop, 0 < p n ∧ p n < 1 := by
  have h1 := tendsto_zero_of_tendsto_mul_atTop h
  refine ⟨fun n hn => ?_, h1, ?_⟩
  · have : (n : ℝ) ≠ 0 := by positivity
    field_simp
  · filter_upwards [h.eventually (lt_mem_nhds hl), h1.eventually (gt_mem_nhds one_pos)] with n h2 h3
    exact ⟨by
      by_contra hc
      have := mul_nonpos_of_nonneg_of_nonpos (n.cast_nonneg (α := ℝ)) (not_lt.mp hc)
      linarith, h3⟩
example := poisson_p (fun n => 2 / n) 2 (by norm_num) (tendsto_const_nhds.congr' (by
  filter_upwards [eventually_gt_atTop 0] with n hn
  have : (n : ℝ) ≠ 0 := by positivity
  field_simp))

/-- Dokaz Poissonovega izreka: razcep na štiri faktorje; n(n − 1)⋯(n − k + 1) je `n.descFactorial k`.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#poisson-razcep
besedilo: »$$\binom{n}{k} p_n^k (1 - p_n)^{n-k} = \frac{\lambda_n^k}{k!} \cdot \frac{n(n-1)\cdots(n-k+1)}{n^k} \cdot (1 - p_n)^{n} \cdot (1 - p_n)^{-k}.$$« -/
theorem poisson_razcep (n k : ℕ) (p : ℝ) (hn : 0 < n) (hk : k ≤ n) (hp : p < 1) :
    n.choose k * p ^ k * (1 - p) ^ (n - k) =
      ((n : ℝ) * p) ^ k / k ! * ((n.descFactorial k : ℝ) / (n : ℝ) ^ k) * (1 - p) ^ n * ((1 - p) ^ k)⁻¹ := by
  have h1 : (1 - p) ^ n = (1 - p) ^ (n - k) * (1 - p) ^ k := by rw [← pow_add, Nat.sub_add_cancel hk]
  have h2 : (n.descFactorial k : ℝ) = k ! * n.choose k := by exact_mod_cast Nat.descFactorial_eq_factorial_mul_choose n k
  have h3 : (1 - p) ^ k ≠ 0 := pow_ne_zero _ (by linarith)
  have h4 : (n : ℝ) ^ k ≠ 0 := by positivity
  have h5 : (k ! : ℝ) ≠ 0 := by positivity
  rw [h1, h2, mul_pow]; field_simp
example := poisson_razcep 5 2 0.1 (by norm_num) (by norm_num) (by norm_num)

/-- Dokaz Poissonovega izreka: limite faktorjev.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#poisson-limite
besedilo: »gre $\lambda_n^k \to \lambda^k$. Srednji ulomek je produkt $k$ faktorjev $1 - \frac{j}{n}$, $j = 0, \ldots, k-1$, ki gredo vsi proti $1$. Tudi $(1 - p_n)^{-k} \to 1$« -/
theorem poisson_limite (p : ℕ → ℝ) (l : ℝ) (h : Tendsto (fun n : ℕ => n * p n) atTop (𝓝 l)) (k : ℕ) :
    Tendsto (fun n : ℕ => ((n : ℝ) * p n) ^ k) atTop (𝓝 (l ^ k)) ∧
    (∀ n : ℕ, 0 < n → k ≤ n → (n.descFactorial k : ℝ) / (n : ℝ) ^ k = ∏ j ∈ Finset.range k, (1 - (j : ℝ) / n)) ∧
    (∀ j : ℕ, Tendsto (fun n : ℕ => 1 - (j : ℝ) / n) atTop (𝓝 1)) ∧
    Tendsto (fun n : ℕ => ((1 - p n) ^ k)⁻¹) atTop (𝓝 1) := by
  refine ⟨h.pow k, fun n hn hk => ?_, fun j => ?_, ?_⟩
  · have h0 : (n : ℝ) ≠ 0 := by positivity
    rw [Nat.descFactorial_eq_prod_range, Nat.cast_prod, ← Finset.card_range k, ← Finset.prod_const, Finset.card_range,
      ← Finset.prod_div_distrib]
    refine Finset.prod_congr rfl fun j hj => ?_
    rw [Nat.cast_sub ((Finset.mem_range.mp hj).le.trans hk), sub_div, div_self h0]
  · have := (tendsto_const_div_atTop_nhds_zero_nat (j : ℝ)).const_sub 1
    simpa using this
  · have := (((tendsto_zero_of_tendsto_mul_atTop h).const_sub 1).pow k).inv₀ (by simp)
    simpa using this
example := (poisson_limite (fun n => 2 / n) 2 (tendsto_const_nhds.congr' (by
  filter_upwards [eventually_gt_atTop 0] with n hn
  have : (n : ℝ) ≠ 0 := by positivity
  field_simp)) 3).2.1 5 (by norm_num) (by norm_num)

/-- Brez spomina, strnjeno.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#spomin-strnjeno
besedilo: »Brez spomina eksponentne: $P(T > s + t \mid T > s) = \frac{e^{-\lambda(s+t)}}{e^{-\lambda s}} = e^{-\lambda t}$.« -/
theorem spomin_strnjeno {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    pog P {ω | s + t < T ω} {ω | s < T ω} = Real.exp (-(l * (s + t))) / Real.exp (-(l * s)) ∧
    Real.exp (-(l * (s + t))) / Real.exp (-(l * s)) = Real.exp (-(l * t)) :=
  ⟨(naloga2_spomin P T l hl h s t hs ht).2.1, (naloga2_spomin P T l hl h s t hs ht).2.2.1⟩
example := spomin_strnjeno mE _ 0.1 (by norm_num) zE 20 1 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2: deset dni brez toče.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#kviz-toca
besedilo: »Komplement: vseh $10$ dni brez toče je $0{,}9^{10}$.« -/
theorem kviz_toca : Pbin 10 0.1 0 = 0.9 ^ 10 ∧ Pvsaj 10 0.1 1 = 1 - Pbin 10 0.1 0 := by
  rw [vsaj_kompl 10 1 _ (by norm_num), Finset.sum_range_one, bin]; norm_num

/-- Kviz 3: verjetnost ni sorazmerna z λ.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#kviz-sorazmerna
besedilo: »Verjetnost $e^{-\lambda t}$ ni sorazmerna z $\lambda$.« -/
theorem kviz_sorazmerna (t : ℝ) (ht : 0 < t) : ¬∃ c : ℝ, ∀ l : ℝ, 0 < l → Real.exp (-(l * t)) = c * l := by
  rintro ⟨c, h⟩
  have h1 := h 1 one_pos
  have h2 := h 2 two_pos
  have h3 : Real.exp (-(2 * t)) < Real.exp (-(1 * t)) := Real.exp_lt_exp.mpr (by linarith)
  have h4 := Real.exp_pos (-(1 * t))
  linarith
example := kviz_sorazmerna 0.5 (by norm_num)

/-- Kviz 3: postaji A in B v pol ure.
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#kviz-postaji
besedilo: »$P(T > t) = e^{-\lambda t}$: na A $\lambda t = 1$, na B $\lambda t = 2$, in $e^{-2} = (e^{-1})^2$.« -/
theorem kviz_postaji {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (T : Ω → ℝ) (l : ℝ)
    (hl : 0 < l) (h : Zvezna P T (fexp l)) (t : ℝ) (ht : 0 ≤ t) : P.real {ω | t < T ω} = Real.exp (-(l * t)) ∧
    (2 * (30 / 60) : ℝ) = 1 ∧ (4 * (30 / 60) : ℝ) = 2 ∧ Real.exp (-2) = Real.exp (-1) ^ 2 :=
  ⟨exp_rep hl h t ht, by norm_num, by norm_num, by rw [← Real.exp_nat_mul]; norm_num⟩
example := kviz_postaji mE _ 0.1 (by norm_num) zE 15 (by norm_num)

/-- Kviz 4: ploha med 14.30 in 15.15 (minute od 14.00).
trditev: UNI-ULFKKT-STATVAR/slucajne-spremenljivke-in-porazdelitve#kviz-ploha
besedilo: »Pri enakomerni je verjetnost delež dolžine: $\frac{45\,\mathrm{min}}{120\,\mathrm{min}} = 0{,}375$.« -/
theorem kviz_ploha {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X : Ω → ℝ)
    (h : Zvezna P X (fen 0 120)) : (∀ c d, 0 ≤ c → c ≤ d → d ≤ 120 → P.real {ω | c ≤ X ω ∧ X ω ≤ d} = (d - c) / 120) ∧
    P.real {ω | 30 ≤ X ω ∧ X ω ≤ 75} = 45 / 120 ∧ (45 / 120 : ℝ) = 0.375 := by
  have h1 : ∀ c d, 0 ≤ c → c ≤ d → d ≤ 120 → P.real {ω | c ≤ X ω ∧ X ω ≤ d} = (d - c) / 120 := by
    intro c d h1 h2 h3; rw [h.zaprt c d h2, fen_del 0 120 c d h1 h2 h3, sub_zero]
  exact ⟨h1, by rw [h1 30 75 (by norm_num) (by norm_num) (by norm_num)]; norm_num, by norm_num⟩
example := (kviz_ploha mU2 _ zU2).1 30 75 (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_STATVAR.SlucajneSpremenljivkeInPorazdelitve
