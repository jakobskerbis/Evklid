/-
vir: content/lessons/UNI-ULFKKT-MAT/veckratni-integrali.md
sha256: caa69cc095a1f2dcc76f35e3df4eaf92c812f384915f3ee97e5fc8d6eb7f7c6e
Model: dvojni in trojni integral je Mathlibov (Lebesgueov) integral po množici glede na ploščino oziroma prostornino; `RInt2` je definicija iz
lekcije (Riemannove vsote po delitvah pravokotnika na pravokotnike, limita neodvisna od delitve in točk), izrek `riemann` pa pove, da je vsaka
zvezna funkcija tako integrabilna in da je limita ravno ta integral. Točke ravnine so pari ℝ × ℝ, telesa so v (ℝ × ℝ) × ℝ, pri sfernih
koordinatah v `Fin 3 → ℝ`. »dA = r dr dφ« in podobno pomeni izrek o zamenjavi spremenljivk za integral. Prostornina in ploščina sta Lebesgueovi
meri. Krogla z gostoto je v SI (R = 0,1, ρ₀ = 3000); enote so izpuščene, zaokrožena števila so dokazana kot meje.
Ni v Leanu: zgodbe, risbe, navodila in razlage (polarna mreža, sferna celica, uporaba v stroki, katalizatorska zrna, mešala), da ∫ e^{x²} dx ni
elementaren, Darbouxove vsote in posplošitev integrabilnosti na nezvezne funkcije, dvakratna integrala, ki se razlikujeta, formule za maso in
težišče kot fizikalne definicije, sferne koordinate s kotom od ravnine xy.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.VeckratniIntegrali

open Real Set Filter Topology MeasureTheory

/-! ## Orodja -/

/-- Newton-Leibniz.
pomozno -/
theorem nl {f F : ℝ → ℝ} (h : ∀ x, HasDerivAt F (f x) x) (hf : Continuous f) (a b : ℝ) : ∫ x in a..b, f x = F b - F a :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h x) (hf.intervalIntegrable a b)

/-- Integral polinoma do stopnje 5.
pomozno -/
theorem pl {f : ℝ → ℝ} {a b I : ℝ} (c0 c1 c2 c3 c4 c5 : ℝ) (h : ∀ x, f x = c0 + c1 * x + c2 * x ^ 2 + c3 * x ^ 3 + c4 * x ^ 4 + c5 * x ^ 5)
    (hI : I = c0 * (b - a) + c1 / 2 * (b ^ 2 - a ^ 2) + c2 / 3 * (b ^ 3 - a ^ 3) + c3 / 4 * (b ^ 4 - a ^ 4) + c4 / 5 * (b ^ 5 - a ^ 5) +
      c5 / 6 * (b ^ 6 - a ^ 6)) : ∫ x in a..b, f x = I := by
  rw [show f = _ from funext h, nl (F := fun x => c0 * x + c1 / 2 * x ^ 2 + c2 / 3 * x ^ 3 + c3 / 4 * x ^ 4 + c4 / 5 * x ^ 5 + c5 / 6 * x ^ 6)
    (fun x => ?_) (by fun_prop), hI]
  · ring
  · exact (((((((hasDerivAt_id' x).const_mul c0).add ((hasDerivAt_pow 2 x).const_mul (c1 / 2))).add ((hasDerivAt_pow 3 x).const_mul (c2 / 3))).add
      ((hasDerivAt_pow 4 x).const_mul (c3 / 4))).add ((hasDerivAt_pow 5 x).const_mul (c4 / 5))).add
      ((hasDerivAt_pow 6 x).const_mul (c5 / 6))).congr_deriv (by norm_num; ring)

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-- Območje med ploskvama nad kompaktno množico.
pomozno -/
theorem kompakt {X : Type*} [TopologicalSpace X] {D : Set X} (hD : IsCompact D) {g₁ g₂ : X → ℝ} (h₁ : ContinuousOn g₁ D) (h₂ : ContinuousOn g₂ D)
    (h : ∀ x ∈ D, g₁ x ≤ g₂ x) : IsCompact {p : X × ℝ | p.1 ∈ D ∧ g₁ p.1 ≤ p.2 ∧ p.2 ≤ g₂ p.1} := by
  have hc : ContinuousOn (fun p : X × ℝ => (p.1, g₁ p.1 + p.2 * (g₂ p.1 - g₁ p.1))) (D ×ˢ Icc (0 : ℝ) 1) := by
    have c1 : ContinuousOn (fun p : X × ℝ => g₁ p.1) (D ×ˢ Icc (0 : ℝ) 1) := h₁.comp continuousOn_fst fun p hp => hp.1
    have c2 : ContinuousOn (fun p : X × ℝ => g₂ p.1) (D ×ˢ Icc (0 : ℝ) 1) := h₂.comp continuousOn_fst fun p hp => hp.1
    exact continuousOn_fst.prodMk (c1.add (continuousOn_snd.mul (c2.sub c1)))
  convert (hD.prod isCompact_Icc).image_of_continuousOn hc using 1
  ext ⟨x, y⟩
  constructor
  · rintro ⟨hx, h3, h4⟩
    simp only at hx h3 h4
    rcases (h x hx).eq_or_lt with e | e
    · exact ⟨(x, 0), ⟨hx, by simp⟩, by simp; linarith⟩
    · refine ⟨(x, (y - g₁ x) / (g₂ x - g₁ x)), ⟨hx, div_nonneg (by linarith) (by linarith), (div_le_one (by linarith)).2 (by linarith)⟩, ?_⟩
      have : g₂ x - g₁ x ≠ 0 := by linarith
      simp only [div_mul_cancel₀ _ this, add_sub_cancel]
  · rintro ⟨⟨x', t⟩, ⟨hx, h3, h4⟩, e⟩
    simp only [Prod.mk.injEq] at e hx h3 h4
    obtain ⟨rfl, rfl⟩ := e
    have := h x' hx
    exact ⟨hx, by nlinarith, by nlinarith⟩

/-- Integral po območju med dvema ploskvama nad kompaktno množico D.
pomozno -/
theorem pas {X : Type*} [TopologicalSpace X] [T2Space X] [SecondCountableTopology X] [MeasureSpace X] [BorelSpace X]
    [IsFiniteMeasureOnCompacts (volume : Measure X)] [SFinite (volume : Measure X)] {D : Set X} (hD : IsCompact D) {g₁ g₂ : X → ℝ}
    (h₁ : ContinuousOn g₁ D) (h₂ : ContinuousOn g₂ D) (h : ∀ x ∈ D, g₁ x ≤ g₂ x) {f : X × ℝ → ℝ}
    (hf : ContinuousOn f {p : X × ℝ | p.1 ∈ D ∧ g₁ p.1 ≤ p.2 ∧ p.2 ≤ g₂ p.1}) :
    ∫ p in {p : X × ℝ | p.1 ∈ D ∧ g₁ p.1 ≤ p.2 ∧ p.2 ≤ g₂ p.1}, f p = ∫ x in D, ∫ y in g₁ x..g₂ x, f (x, y) := by
  have hK := kompakt hD h₁ h₂ h
  have hi : IntegrableOn f _ (volume : Measure (X × ℝ)) := hf.integrableOn_compact hK
  rw [← integral_indicator hK.measurableSet, ← integral_indicator hD.measurableSet, Measure.volume_eq_prod,
    integral_prod _ (hi.integrable_indicator hK.measurableSet)]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  by_cases hx : x ∈ D
  · simp only [indicator_of_mem hx]
    rw [intervalIntegral.integral_of_le (h x hx), ← integral_Icc_eq_integral_Ioc, ← integral_indicator measurableSet_Icc]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    simp only [indicator, mem_ofPred_eq, mem_Icc, hx, true_and]
  · simp only [indicator_of_notMem hx]
    refine integral_eq_zero_of_ae (Eventually.of_forall fun y => ?_)
    simp [indicator, hx]

/-- Krog s polmerom R je kompakten.
pomozno -/
theorem krog_k (R : ℝ) : IsCompact {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2} := by
  refine (isCompact_Icc.prod isCompact_Icc : IsCompact (Icc (-|R|) |R| ×ˢ Icc (-|R|) |R|)).of_isClosed_subset
    (isClosed_le (by fun_prop) (by fun_prop)) fun p hp => ?_
  have hp : p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2 := hp
  exact ⟨abs_le.1 (sq_le_sq.1 (by nlinarith)), abs_le.1 (sq_le_sq.1 (by nlinarith))⟩

/-- Polarne koordinate v krogu.
pomozno -/
theorem polarno {R : ℝ} (hR : 0 ≤ R) {f : ℝ × ℝ → ℝ} (hf : ContinuousOn f {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}) :
    ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}, f p = ∫ φ in 0..2 * π, ∫ r in 0..R, f (r * cos φ, r * sin φ) * r := by
  have hm := (krog_k R).measurableSet
  have hc : ContinuousOn (fun p : ℝ × ℝ => f (p.1 * cos p.2, p.1 * sin p.2) * p.1) (Icc 0 R ×ˢ Icc (-π) π) := by
    refine ContinuousOn.mul (hf.comp (by fun_prop) fun p hp => ?_) continuousOn_fst
    have := hp.1
    simp only [mem_ofPred_eq]
    nlinarith [sin_sq_add_cos_sq p.2, this.1, this.2, mul_pow p.1 (cos p.2) 2, mul_pow p.1 (sin p.2) 2]
  have hi : IntegrableOn (fun p : ℝ × ℝ => f (p.1 * cos p.2, p.1 * sin p.2) * p.1) (Ioc 0 R ×ˢ Ioc (-π) π) (volume.prod volume) :=
    (hc.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)
  have e : ∫ p in polarCoord.target, p.1 • ({p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}).indicator f (polarCoord.symm p) =
      ∫ p in polarCoord.target, (Iic R ×ˢ univ).indicator (fun p : ℝ × ℝ => f (p.1 * cos p.2, p.1 * sin p.2) * p.1) p := by
    refine setIntegral_congr_fun polarCoord.open_target.measurableSet fun p hp => ?_
    have hp : 0 < p.1 := hp.1
    have h2 : (p.1 * cos p.2) ^ 2 + (p.1 * sin p.2) ^ 2 = p.1 ^ 2 := by linear_combination p.1 ^ 2 * sin_sq_add_cos_sq p.2
    simp only [indicator, polarCoord_symm_apply, mem_ofPred_eq, h2, mem_prod, mem_Iic, mem_univ, and_true, smul_eq_mul]
    by_cases h3 : p.1 ≤ R
    · rw [ite_eq_left h3, ite_eq_left (pow_le_pow_left₀ hp.le h3 2), mul_comm]
    · rw [ite_eq_right h3, ite_eq_right (fun h4 => h3 (abs_le_of_sq_le_sq h4 hR |> le_of_abs_le)), mul_zero]
  rw [← integral_indicator hm, ← integral_comp_polarCoord_symm, e, setIntegral_indicator (measurableSet_Iic.prod MeasurableSet.univ)]
  have s : polarCoord.target ∩ Iic R ×ˢ univ = Ioc 0 R ×ˢ Ioo (-π) π := by ext p; simp [polarCoord_target]; tauto
  have s' : (Ioc 0 R ×ˢ Ioo (-π) π : Set (ℝ × ℝ)) =ᵐ[volume.prod volume] Ioc 0 R ×ˢ Ioc (-π) π :=
    Measure.set_prod_ae_eq EventuallyEqSet.rfl Ioo_ae_eq_Ioc
  rw [s, Measure.volume_eq_prod, setIntegral_congr_set s', setIntegral_prod _ hi, integral_integral_swap (by rwa [Measure.prod_restrict]),
    ← intervalIntegral.integral_of_le (by linarith [pi_pos])]
  have per : Function.Periodic (fun φ => ∫ r in Ioc 0 R, f (r * cos φ, r * sin φ) * r) (2 * π) := fun φ => by simp only [cos_add_two_pi, sin_add_two_pi]
  have := per.intervalIntegral_add_eq (-π) 0
  rw [show -π + 2 * π = π by ring, zero_add] at this
  simp only [this, intervalIntegral.integral_of_le hR]

/-- Linearna preslikava z matriko (a b; c d) na ravnini.
-/
noncomputable def L2 (a b c d : ℝ) : ℝ × ℝ →L[ℝ] ℝ × ℝ :=
  (a • ContinuousLinearMap.fst ℝ ℝ ℝ + b • ContinuousLinearMap.snd ℝ ℝ ℝ).prod (c • ContinuousLinearMap.fst ℝ ℝ ℝ + d • ContinuousLinearMap.snd ℝ ℝ ℝ)

/-- Determinanta.
pomozno -/
theorem L2_det (a b c d : ℝ) : (L2 a b c d).det = !![a, b; c, d].det := by
  rw [L2, ← Matrix.toLin_finTwoProd_toContinuousLinearMap, LinearMap.det_toContinuousLinearMap, LinearMap.det_toLin]

/-- Zamenjava spremenljivk v ravnini.
pomozno -/
theorem zamenjava {Φ : ℝ × ℝ → ℝ × ℝ} {xu xv yu yv : ℝ × ℝ → ℝ} {D' D N : Set (ℝ × ℝ)} (hD' : MeasurableSet D') (hN : MeasurableSet N)
    (hN0 : volume N = 0) (hd : ∀ p ∈ D', HasFDerivWithinAt Φ (L2 (xu p) (xv p) (yu p) (yv p)) D' p) (hi : InjOn Φ (D' \ N)) (hs : Φ '' D' = D)
    (f : ℝ × ℝ → ℝ) : ∫ p in D, f p = ∫ p in D', f (Φ p) * |!![xu p, xv p; yu p, yv p].det| := by
  have h0 : volume (Φ '' (D' ∩ N)) = 0 :=
    addHaar_image_eq_zero_of_differentiableOn_of_addHaar_eq_zero _ (fun p hp => ((hd p hp.1).mono inter_subset_left).differentiableWithinAt)
      (measure_mono_null inter_subset_right hN0)
  have e1 : (D : Set (ℝ × ℝ)) =ᵐ[volume] Φ '' (D' \ N) := by
    rw [← hs, ← sdiff_union_inter D' N, image_union]
    simp only [sdiff_union_inter]
    exact union_ae_eq_left_of_ae_eq_empty (ae_eq_empty.2 h0)
  have e2 : (D' \ N : Set (ℝ × ℝ)) =ᵐ[volume] D' := sdiff_null_ae_eq_self hN0
  rw [setIntegral_congr_set e1, integral_image_eq_integral_abs_det_fderiv_smul _ (hD'.diff hN) (fun p hp => (hd p hp.1).mono sdiff_subset) hi,
    setIntegral_congr_set e2]
  simp only [L2_det, smul_eq_mul, mul_comm]

/-- Sferne koordinate (r, ϑ, φ) ↦ (x, y, z). -/
noncomputable def Sf (u : Fin 3 → ℝ) : Fin 3 → ℝ := ![u 0 * sin (u 1) * cos (u 2), u 0 * sin (u 1) * sin (u 2), u 0 * cos (u 1)]

/-- Jacobijeva matrika sfernih koordinat. -/
noncomputable def JS (r θ φ : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![sin θ * cos φ, r * cos θ * cos φ, -r * sin θ * sin φ; sin θ * sin φ, r * cos θ * sin φ, r * sin θ * cos φ; cos θ, -r * sin θ, 0]

/-- Determinanta.
pomozno -/
theorem JS_det (r θ φ : ℝ) : (JS r θ φ).det = r ^ 2 * sin θ := by
  rw [JS, Matrix.det_fin_three]
  simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Matrix.cons_val_fin_one]
  linear_combination (r ^ 2 * sin θ * cos θ ^ 2 + r ^ 2 * sin θ * sin θ ^ 2) * sin_sq_add_cos_sq φ + r ^ 2 * sin θ * sin_sq_add_cos_sq θ

/-- Odvod sfernih koordinat.
pomozno -/
theorem Sf_odvod (u : Fin 3 → ℝ) : HasFDerivAt Sf (Matrix.toLin' (JS (u 0) (u 1) (u 2))).toContinuousLinearMap u := by
  have h0 := hasFDerivAt_apply (𝕜 := ℝ) (F' := fun _ : Fin 3 => ℝ) 0 u
  have h1 := hasFDerivAt_apply (𝕜 := ℝ) (F' := fun _ : Fin 3 => ℝ) 1 u
  have h2 := hasFDerivAt_apply (𝕜 := ℝ) (F' := fun _ : Fin 3 => ℝ) 2 u
  rw [hasFDerivAt_pi']
  intro i
  fin_cases i
  · refine ((h0.mul h1.sin).mul h2.cos).congr_fderiv (ContinuousLinearMap.ext fun v => ?_)
    simp [JS, dotProduct, Fin.sum_univ_three]; ring
  · refine ((h0.mul h1.sin).mul h2.sin).congr_fderiv (ContinuousLinearMap.ext fun v => ?_)
    simp [JS, dotProduct, Fin.sum_univ_three]; ring
  · refine (h0.mul h1.cos).congr_fderiv (ContinuousLinearMap.ext fun v => ?_)
    simp [JS, dotProduct, Fin.sum_univ_three]; ring

/-- Kot iz kosinusa in sinusa na (0, 2π).
pomozno -/
theorem kot_en {a b : ℝ} (ha : 0 < a ∧ a < 2 * π) (hb : 0 < b ∧ b < 2 * π) (hc : cos a = cos b) (hs : sin a = sin b) : a = b := by
  have h : cos (a - b) = 1 := by rw [cos_sub, hc, hs]; linarith [sin_sq_add_cos_sq b]
  have := (cos_eq_one_iff_of_lt_of_lt (by linarith) (by linarith)).1 h
  linarith

/-- Zamenjava v sferne koordinate.
pomozno -/
theorem sferno {T : Set (Fin 3 → ℝ)} (hT : MeasurableSet T) (g : (Fin 3 → ℝ) → ℝ) :
    ∫ v in T, g v = ∫ u in {u : Fin 3 → ℝ | (0 < u 0 ∧ (0 < u 1 ∧ u 1 < π) ∧ (0 < u 2 ∧ u 2 < 2 * π)) ∧ Sf u ∈ T}, g (Sf u) * (u 0 ^ 2 * sin (u 1)) := by
  have hSc : Continuous Sf := continuous_iff_continuousAt.2 fun u => (Sf_odvod u).continuousAt
  have hS : MeasurableSet {u : Fin 3 → ℝ | (0 < u 0 ∧ (0 < u 1 ∧ u 1 < π) ∧ (0 < u 2 ∧ u 2 < 2 * π)) ∧ Sf u ∈ T} := by
    have o : ∀ (i : Fin 3) (c : ℝ), MeasurableSet {u : Fin 3 → ℝ | c < u i} := fun i c => (isOpen_lt continuous_const (continuous_apply i)).measurableSet
    have o' : ∀ (i : Fin 3) (c : ℝ), MeasurableSet {u : Fin 3 → ℝ | u i < c} := fun i c => (isOpen_lt (continuous_apply i) continuous_const).measurableSet
    exact ((o 0 0).inter (((o 1 0).inter (o' 1 π)).inter ((o 2 0).inter (o' 2 (2 * π))))).inter (hSc.measurable hT)
  have hinj : InjOn Sf {u : Fin 3 → ℝ | (0 < u 0 ∧ (0 < u 1 ∧ u 1 < π) ∧ (0 < u 2 ∧ u 2 < 2 * π)) ∧ Sf u ∈ T} := by
    rintro u ⟨⟨r1, ⟨t1, t2⟩, p1⟩, -⟩ v ⟨⟨r2, ⟨t3, t4⟩, p2⟩, -⟩ e
    have e0 : u 0 * sin (u 1) * cos (u 2) = v 0 * sin (v 1) * cos (v 2) := congrFun e 0
    have e1 : u 0 * sin (u 1) * sin (u 2) = v 0 * sin (v 1) * sin (v 2) := congrFun e 1
    have e2 : u 0 * cos (u 1) = v 0 * cos (v 1) := congrFun e 2
    have q : ∀ r t p : ℝ, (r * sin t * cos p) ^ 2 + (r * sin t * sin p) ^ 2 + (r * cos t) ^ 2 = r ^ 2 := fun r t p => by
      linear_combination (r ^ 2 * sin t ^ 2) * sin_sq_add_cos_sq p + r ^ 2 * sin_sq_add_cos_sq t
    have hr : u 0 = v 0 := by
      have := q (u 0) (u 1) (u 2)
      rw [e0, e1, e2, q] at this
      exact ((pow_left_inj₀ r2.le r1.le two_ne_zero).1 this).symm
    rw [hr] at e0 e1 e2
    have ht : u 1 = v 1 := injOn_cos ⟨t1.le, t2.le⟩ ⟨t3.le, t4.le⟩ (mul_left_cancel₀ r2.ne' e2)
    rw [ht] at e0 e1
    have hs : v 0 * sin (v 1) ≠ 0 := (mul_pos r2 (sin_pos_of_pos_of_lt_pi t3 t4)).ne'
    have hp := kot_en p1 p2 (mul_left_cancel₀ hs e0) (mul_left_cancel₀ hs e1)
    funext i; fin_cases i <;> assumption
  have him : (T : Set (Fin 3 → ℝ)) =ᵐ[volume] Sf '' {u : Fin 3 → ℝ | (0 < u 0 ∧ (0 < u 1 ∧ u 1 < π) ∧ (0 < u 2 ∧ u 2 < 2 * π)) ∧ Sf u ∈ T} := by
    have hz : volume {v : Fin 3 → ℝ | v 1 = 0} = 0 := by rw [volume_pi]; exact Measure.pi_hyperplane _ 1 0
    refine (ae_eq_set.2 ⟨measure_mono_null (fun v hv => ?_) hz, ?_⟩)
    · by_contra hy
      refine hv.2 ?_
      have hy : v 1 ≠ 0 := hy
      have hp : 0 < v 0 ^ 2 + v 1 ^ 2 := by positivity
      have hr : 0 < v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 := by positivity
      obtain ⟨r, hr0, hrr⟩ : ∃ r, 0 < r ∧ r ^ 2 = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 := ⟨√_, sqrt_pos.2 hr, sq_sqrt hr.le⟩
      obtain ⟨s, hs0, hss⟩ : ∃ s, 0 < s ∧ s ^ 2 = v 0 ^ 2 + v 1 ^ 2 := ⟨√_, sqrt_pos.2 hp, sq_sqrt hp.le⟩
      have b1 : |v 2| < r := abs_lt_of_sq_lt_sq (by nlinarith) hr0.le
      have b2 : |v 0| < s := abs_lt_of_sq_lt_sq (by have : 0 < v 1 ^ 2 := by positivity
                                                    nlinarith) hs0.le
      rw [abs_lt] at b1 b2
      have c1 : -1 < v 2 / r ∧ v 2 / r < 1 := ⟨by rw [lt_div_iff₀ hr0]; linarith, by rw [div_lt_one hr0]; linarith⟩
      have c2 : -1 < v 0 / s ∧ v 0 / s < 1 := ⟨by rw [lt_div_iff₀ hs0]; linarith, by rw [div_lt_one hs0]; linarith⟩
      have d1 : cos (arccos (v 2 / r)) = v 2 / r := cos_arccos c1.1.le c1.2.le
      have d2 : cos (arccos (v 0 / s)) = v 0 / s := cos_arccos c2.1.le c2.2.le
      have e1 : sin (arccos (v 2 / r)) = s / r := by
        rw [sin_arccos, show 1 - (v 2 / r) ^ 2 = (s / r) ^ 2 by field_simp; linarith, sqrt_sq (by positivity)]
      have e2 : sin (arccos (v 0 / s)) = |v 1| / s := by
        rw [sin_arccos, show 1 - (v 0 / s) ^ 2 = (|v 1| / s) ^ 2 by rw [div_pow, div_pow, sq_abs]; field_simp; linarith, sqrt_sq (by positivity)]
      have a1 := arccos_pos.2 c1.2
      have a2 := arccos_pos.2 c2.2
      have a3 : arccos (v 2 / r) < π := lt_of_le_of_ne (arccos_le_pi _) fun h => by rw [arccos_eq_pi] at h; linarith
      have a4 : arccos (v 0 / s) < π := lt_of_le_of_ne (arccos_le_pi _) fun h => by rw [arccos_eq_pi] at h; linarith
      have key : ∀ φ, 0 < φ → φ < 2 * π → cos φ = v 0 / s → sin φ = v 1 / s →
          v ∈ Sf '' {u : Fin 3 → ℝ | (0 < u 0 ∧ (0 < u 1 ∧ u 1 < π) ∧ (0 < u 2 ∧ u 2 < 2 * π)) ∧ Sf u ∈ T} := fun φ f1 f2 f3 f4 => by
        have : Sf ![r, arccos (v 2 / r), φ] = v := by
          funext i
          fin_cases i
          · simp [Sf, e1, f3]; field_simp
          · simp [Sf, e1, f4]; field_simp
          · simp [Sf, d1]; field_simp
        exact ⟨_, ⟨⟨hr0, ⟨a1, a3⟩, f1, f2⟩, by rw [this]; exact hv.1⟩, this⟩
      rcases lt_or_gt_of_ne hy with h | h
      · exact key (2 * π - arccos (v 0 / s)) (by linarith) (by linarith) (by rw [cos_two_pi_sub, d2])
          (by rw [sin_two_pi_sub, e2, abs_of_neg h]; ring)
      · exact key (arccos (v 0 / s)) a2 (by linarith) d2 (by rw [e2, abs_of_pos h])
    · rw [sdiff_eq_empty.2]
      · simp
      · rintro _ ⟨u, hu, rfl⟩; exact hu.2
  rw [setIntegral_congr_set him, integral_image_eq_integral_abs_det_fderiv_smul _ hS (fun u _ => (Sf_odvod u).hasFDerivWithinAt) hinj]
  refine setIntegral_congr_fun hS fun u hu => ?_
  have : 0 < sin (u 1) := sin_pos_of_pos_of_lt_pi hu.1.2.1.1 hu.1.2.1.2
  simp only [LinearMap.det_toContinuousLinearMap, LinearMap.det_toLin', JS_det, smul_eq_mul]
  rw [abs_of_nonneg (by positivity), mul_comm]

/-- Produkt po stožcu krogle: r ≤ R, 0 < ϑ ≤ α.
pomozno -/
theorem sf_produkt {R α : ℝ} (hR : 0 ≤ R) (h0 : 0 ≤ α) (hα : α ≤ π) {T : Set (Fin 3 → ℝ)} (hT : MeasurableSet T) {g : (Fin 3 → ℝ) → ℝ} {p q w : ℝ → ℝ}
    (hTS : ∀ u : Fin 3 → ℝ, 0 < u 0 → 0 < u 1 → u 1 < π → (Sf u ∈ T ↔ u 0 ≤ R ∧ u 1 ≤ α)) (hg : ∀ u : Fin 3 → ℝ, 0 < u 0 → g (Sf u) = p (u 0) * q (u 1) * w (u 2)) :
    ∫ v in T, g v = (∫ r in 0..R, p r * r ^ 2) * (∫ θ in 0..α, q θ * sin θ) * (∫ φ in 0..2 * π, w φ) := by
  rw [sferno hT]
  have s : {u : Fin 3 → ℝ | (0 < u 0 ∧ (0 < u 1 ∧ u 1 < π) ∧ (0 < u 2 ∧ u 2 < 2 * π)) ∧ Sf u ∈ T} =
      Set.pi univ ![Ioc 0 R, Ioc 0 α ∩ Iio π, Ioo 0 (2 * π)] := by
    ext u
    simp only [mem_ofPred_eq, Set.mem_pi, Set.mem_univ, true_imp_iff, Fin.forall_fin_succ, Fin.isValue]
    simp [mem_Ioc, mem_Ioo]
    constructor
    · rintro ⟨⟨a, ⟨b, c⟩, d⟩, e⟩
      have := (hTS u a b c).1 e
      exact ⟨⟨a, this.1⟩, ⟨⟨b, this.2⟩, c⟩, d⟩
    · rintro ⟨⟨a, a'⟩, ⟨⟨b, b'⟩, c⟩, d⟩
      exact ⟨⟨a, ⟨b, c⟩, d⟩, (hTS u a b c).2 ⟨a', b'⟩⟩
  have hm : MeasurableSet (Set.pi univ ![Ioc 0 R, Ioc 0 α ∩ Iio π, Ioo 0 (2 * π)]) :=
    MeasurableSet.univ_pi fun i => by fin_cases i <;> simp [measurableSet_Ioc.inter measurableSet_Iio]
  rw [s, setIntegral_congr_fun (g := fun u => ∏ i, ![fun r => p r * r ^ 2, fun θ => q θ * sin θ, w] i (u i)) hm, volume_pi,
    Measure.restrict_pi_pi, integral_fintype_prod_eq_prod]
  · have e : (Ioc 0 α ∩ Iio π : Set ℝ) =ᵐ[volume] Ioc 0 α := by
      rcases hα.eq_or_lt with h | h
      · rw [← h, show Ioc 0 α ∩ Iio α = Ioo 0 α by ext; simp; grind]; exact Ioo_ae_eq_Ioc
      · rw [inter_eq_left.2 fun x (hx : x ∈ Ioc 0 α) => hx.2.trans_lt h]
    simp only [Fin.prod_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, setIntegral_congr_set e, ← intervalIntegral.integral_of_le hR,
      ← intervalIntegral.integral_of_le h0, ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le two_pi_pos.le]
  · intro u hu
    have h := hu 0 (Set.mem_univ 0)
    simp only [Fin.prod_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, hg u h.1]
    ring

/-! ## Razlaga -/

/-- Definicija iz lekcije: I je limita Riemannovih vsot funkcije f na [a, b] × [c, d] (delitev na pravokotnike K i, ki se prekrivajo le v množici
ploščine 0, s premeri pod δ, točke ξ i ∈ K i poljubne). -/
def RInt2 (f : ℝ × ℝ → ℝ) (a b c d I : ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ (n : ℕ) (K : Fin n → Set (ℝ × ℝ)) (ξ : Fin n → ℝ × ℝ), (∀ i, ∃ p q r s, K i = Icc p q ×ˢ Icc r s) →
    (⋃ i, K i) = Icc a b ×ˢ Icc c d → (Pairwise fun i j => volume (K i ∩ K j) = 0) → (∀ i, Metric.diam (K i) < δ) → (∀ i, ξ i ∈ K i) →
    |∑ i, f (ξ i) * volume.real (K i) - I| < ε

/-- Zvezna funkcija je integrabilna v smislu definicije z Riemannovimi vsotami, limita je integral.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#riemann
besedilo: »Vsaka zvezna funkcija na $P$ je integrabilna.« -/
theorem riemann {f : ℝ × ℝ → ℝ} {a b c d : ℝ} (hf : ContinuousOn f (Icc a b ×ˢ Icc c d)) : RInt2 f a b c d (∫ p in Icc a b ×ˢ Icc c d, f p) := by
  intro ε hε
  have hK : IsCompact (Icc a b ×ˢ Icc c d) := isCompact_Icc.prod isCompact_Icc
  have huc := hK.uniformContinuousOn_of_continuous hf
  rw [Metric.uniformContinuousOn_iff] at huc
  have hV : 0 ≤ volume.real (Icc a b ×ˢ Icc c d) := measureReal_nonneg
  obtain ⟨δ, hδ, h⟩ := huc (ε / (2 * (volume.real (Icc a b ×ˢ Icc c d) + 1))) (by positivity)
  refine ⟨δ, hδ, fun n K ξ hr hU hp hd hξ => ?_⟩
  have hm : ∀ i, MeasurableSet (K i) := fun i => by obtain ⟨p, q, r, s, e⟩ := hr i; rw [e]; exact measurableSet_Icc.prod measurableSet_Icc
  have hs : ∀ i, K i ⊆ Icc a b ×ˢ Icc c d := fun i => hU ▸ subset_iUnion K i
  have hb : ∀ i, Bornology.IsBounded (K i) := fun i => hK.isBounded.subset (hs i)
  have hsum : ∀ g : ℝ × ℝ → ℝ, ContinuousOn g (Icc a b ×ˢ Icc c d) → ∫ p in Icc a b ×ˢ Icc c d, g p = ∑ i, ∫ p in K i, g p := fun g hg => by
    rw [← hU, integral_iUnion_ae (fun i => (hm i).nullMeasurableSet) (fun i j hij => hp hij) (by rw [hU]; exact hg.integrableOn_compact hK), tsum_fintype]
  have hvol : volume.real (Icc a b ×ˢ Icc c d) = ∑ i, volume.real (K i) := by simpa using hsum (fun _ => 1) continuousOn_const
  have hfin : ∀ i, volume (K i) < ⊤ := fun i => (hb i).measure_lt_top
  rw [hsum f hf, ← Finset.sum_sub_distrib]
  have ht : ∀ i ∈ Finset.univ, |f (ξ i) * volume.real (K i) - ∫ p in K i, f p| ≤ ε / (2 * (volume.real (Icc a b ×ˢ Icc c d) + 1)) * volume.real (K i) := by
    intro i _
    have e : f (ξ i) * volume.real (K i) - ∫ p in K i, f p = ∫ p in K i, (f (ξ i) - f p) := by
      rw [integral_sub (integrableOn_const (hfin i).ne) ((hf.integrableOn_compact hK).mono_set (hs i)), setIntegral_const, smul_eq_mul, mul_comm]
    rw [e, ← Real.norm_eq_abs]
    refine norm_setIntegral_le_of_norm_le_const (hfin i) fun p hp' => ?_
    have := h (ξ i) (hs i (hξ i)) p (hs i hp') ((Metric.dist_le_diam_of_mem (hb i) (hξ i) hp').trans_lt (hd i))
    exact this.le
  refine (Finset.abs_sum_le_sum_abs _ _).trans_lt ((Finset.sum_le_sum ht).trans_lt ?_)
  rw [← Finset.mul_sum, ← hvol, div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]
  nlinarith

example := riemann (f := fun p => p.1 + p.2) (a := 0) (b := 1) (c := 0) (d := 1) (by fun_prop)

/-- Prostornina telesa pod grafom.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#prostornina-graf
besedilo: »Če je $f \ge 0$, je to prostornina telesa pod grafom $z = f(x, y)$ nad $P$.« -/
theorem prostornina_graf {f : ℝ × ℝ → ℝ} {a b c d : ℝ} (hf : ContinuousOn f (Icc a b ×ˢ Icc c d)) (h0 : ∀ p ∈ Icc a b ×ˢ Icc c d, 0 ≤ f p) :
    volume.real {p : (ℝ × ℝ) × ℝ | p.1 ∈ Icc a b ×ˢ Icc c d ∧ 0 ≤ p.2 ∧ p.2 ≤ f p.1} = ∫ p in Icc a b ×ˢ Icc c d, f p := by
  have := pas (isCompact_Icc.prod isCompact_Icc) (g₁ := fun _ => 0) continuousOn_const hf h0 (f := fun _ => 1) continuousOn_const
  simpa using this

example := prostornina_graf (f := fun p => p.1 + p.2) (a := 0) (b := 1) (c := 0) (d := 1) (by fun_prop) fun p hp => add_nonneg hp.1.1 hp.2.1

/-- Lastnosti integrala in izrek o povprečni vrednosti; S(D) je ploščina.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#lastnosti
besedilo: »Integral je linearen, aditiven glede na območje ($\iint_{D_1 \cup D_2} = \iint_{D_1} + \iint_{D_2}$, če se $D_1$ in $D_2$ prekrivata le v množici ploščine $0$) in monoton (iz $f \le g$ sledi $\iint_D f\, dA \le \iint_D g\, dA$). **Izrek o povprečni vrednosti:** naj bo $D$ zaprto, omejeno in povezano območje in $f$ zvezna na $D$. Potem obstaja točka $(\xi, \eta) \in D$, da je $\iint_D f\, dA = f(\xi, \eta)\, S(D)$, kjer je $S(D) = \iint_D 1\, dA$ ploščina $D$.« -/
theorem lastnosti {f g : ℝ × ℝ → ℝ} {D D₁ D₂ : Set (ℝ × ℝ)} (hD : IsCompact D) (h1 : IsCompact D₁) (h2 : IsCompact D₂)
    (hf : ContinuousOn f (D ∪ (D₁ ∪ D₂))) (hg : ContinuousOn g D) :
    (∀ α β : ℝ, ∫ p in D, (α * f p + β * g p) = α * (∫ p in D, f p) + β * ∫ p in D, g p) ∧
    (volume (D₁ ∩ D₂) = 0 → ∫ p in D₁ ∪ D₂, f p = (∫ p in D₁, f p) + ∫ p in D₂, f p) ∧
    ((∀ p ∈ D, f p ≤ g p) → ∫ p in D, f p ≤ ∫ p in D, g p) ∧
    (∀ F : ℝ × ℝ → ℝ, ContinuousOn F D → IsConnected D → ∃ q ∈ D, ∫ p in D, F p = F q * ∫ _p in D, 1) ∧ ∫ _p in D, (1 : ℝ) = volume.real D := by
  have i : ∀ {F : ℝ × ℝ → ℝ} {K : Set (ℝ × ℝ)}, ContinuousOn F K → IsCompact K → IntegrableOn F K := fun h k => h.integrableOn_compact k
  have hS : ∫ _p in D, (1 : ℝ) = volume.real D := by simp
  have hf0 := hf.mono subset_union_left
  have hf1 := hf.mono (subset_union_left.trans subset_union_right)
  have hf2 := hf.mono (subset_union_right.trans subset_union_right)
  refine ⟨fun α β => ?_, fun h => ?_, fun h => ?_, fun F hF hc => ?_, hS⟩
  · refine (integral_add ((i hf0 hD).const_mul α) ((i hg hD).const_mul β)).trans ?_
    rw [integral_const_mul, integral_const_mul]
  · exact setIntegral_union₀ h h2.measurableSet.nullMeasurableSet (i hf1 h1) (i hf2 h2)
  · exact setIntegral_mono_on (i hf0 hD) (i hg hD) hD.measurableSet h
  · rw [hS]
    have hfin : volume D ≠ ⊤ := hD.measure_lt_top.ne
    rcases (measureReal_nonneg : 0 ≤ volume.real D).eq_or_lt with h0 | h0
    · obtain ⟨q, hq⟩ := hc.nonempty
      refine ⟨q, hq, ?_⟩
      rw [← h0, mul_zero, setIntegral_measure_zero _ ((measureReal_eq_zero_iff hfin).1 h0.symm)]
    · obtain ⟨m, hm, hm'⟩ := hD.exists_isMinOn hc.nonempty hF
      obtain ⟨M, hM, hM'⟩ := hD.exists_isMaxOn hc.nonempty hF
      have b1 : ∫ _p in D, F m ≤ ∫ p in D, F p := setIntegral_mono_on (integrableOn_const hfin) (i hF hD) hD.measurableSet fun p hp => hm' hp
      have b2 : ∫ p in D, F p ≤ ∫ _p in D, F M := setIntegral_mono_on (i hF hD) (integrableOn_const hfin) hD.measurableSet fun p hp => hM' hp
      rw [setIntegral_const, smul_eq_mul, mul_comm] at b1 b2
      obtain ⟨q, hq, e⟩ := hc.isPreconnected.intermediate_value hm hM hF ⟨(le_div_iff₀ h0).2 b1, (div_le_iff₀ h0).2 b2⟩
      exact ⟨q, hq, by rw [e, div_mul_cancel₀ _ h0.ne']⟩

example := (lastnosti (f := fun p => p.1) (g := fun p => p.1 + 1) (krog_k 1) (krog_k 1) (isCompact_singleton (x := (5, 5))) (by fun_prop) (by fun_prop)).2.1
  (measure_mono_null inter_subset_right (by simp))

/-- Fubini na pravokotniku.
pomozno -/
theorem fub {f : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hf : ContinuousOn f (Icc a b ×ˢ Icc c d)) :
    (∫ p in Icc a b ×ˢ Icc c d, f p = ∫ x in a..b, ∫ y in c..d, f (x, y)) ∧ (∫ p in Icc a b ×ˢ Icc c d, f p = ∫ y in c..d, ∫ x in a..b, f (x, y)) := by
  have hi : IntegrableOn f (Icc a b ×ˢ Icc c d) (volume.prod volume) := hf.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
  have e : ∫ p in Icc a b ×ˢ Icc c d, f p = ∫ x in Icc a b, ∫ y in Icc c d, f (x, y) := by rw [Measure.volume_eq_prod, setIntegral_prod _ hi]
  constructor
  · rw [e]; simp only [intervalIntegral.integral_of_le hab, intervalIntegral.integral_of_le hcd, integral_Icc_eq_integral_Ioc]
  · rw [e, integral_integral_swap (by rwa [Measure.prod_restrict])]
    simp only [intervalIntegral.integral_of_le hab, intervalIntegral.integral_of_le hcd, integral_Icc_eq_integral_Ioc]

/-- Fubinijev izrek.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#fubini
besedilo: »Naj bo $f$ zvezna na pravokotniku $P = [a, b] \times [c, d]$. Potem lahko dvojni integral izračunamo kot **dvakratni** integral, v poljubnem vrstnem redu:« -/
theorem fubini {f : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hf : ContinuousOn f (Icc a b ×ˢ Icc c d)) :
    ∫ p in Icc a b ×ˢ Icc c d, f p = ∫ x in a..b, ∫ y in c..d, f (x, y) ∧
    ∫ x in a..b, ∫ y in c..d, f (x, y) = ∫ y in c..d, ∫ x in a..b, f (x, y) :=
  ⟨(fub hab hcd hf).1, (fub hab hcd hf).1.symm.trans (fub hab hcd hf).2⟩

example := fubini (f := fun p => p.1 * p.2) zero_le_one zero_le_two (by fun_prop)

/-- Fubinijev izrek, enačba.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#fubini-enacba
besedilo: »$$\iint_P f\, dA = \int_a^b \left(\int_c^d f(x, y)\, dy\right) dx = \int_c^d \left(\int_a^b f(x, y)\, dx\right) dy.$$« -/
theorem fubini_enacba {f : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hf : ContinuousOn f (Icc a b ×ˢ Icc c d)) :
    ∫ p in Icc a b ×ˢ Icc c d, f p = ∫ x in a..b, ∫ y in c..d, f (x, y) ∧
    ∫ x in a..b, ∫ y in c..d, f (x, y) = ∫ y in c..d, ∫ x in a..b, f (x, y) := fubini hab hcd hf

example := fubini_enacba (f := fun p => p.1 * p.2) zero_le_one zero_le_two (by fun_prop)

/-- Integral produkta.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#produkt
besedilo: »Če je $f(x, y) = g(x)h(y)$, integral razpade na produkt $\int_a^b g\, dx \cdot \int_c^d h\, dy$.« -/
theorem produkt (g h : ℝ → ℝ) (a b c d : ℝ) : ∫ x in a..b, ∫ y in c..d, g x * h y = (∫ x in a..b, g x) * ∫ y in c..d, h y := by
  simp only [intervalIntegral.integral_const_mul, intervalIntegral.integral_mul_const]

/-- Ploščina je integral konstante 1.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#ploscina
besedilo: »ploščina $S(D) = \iint_D 1\, dA$« -/
theorem ploscina (D : Set (ℝ × ℝ)) : volume.real D = ∫ _p in D, 1 := by simp

/-- Območje tipa I.
pomozno -/
theorem t1 {a b : ℝ} (hab : a ≤ b) {φ₁ φ₂ : ℝ → ℝ} (h1 : ContinuousOn φ₁ (Icc a b)) (h2 : ContinuousOn φ₂ (Icc a b)) (h : ∀ x ∈ Icc a b, φ₁ x ≤ φ₂ x)
    {f : ℝ × ℝ → ℝ} (hf : ContinuousOn f {p : ℝ × ℝ | p.1 ∈ Icc a b ∧ φ₁ p.1 ≤ p.2 ∧ p.2 ≤ φ₂ p.1}) :
    ∫ p in {p : ℝ × ℝ | p.1 ∈ Icc a b ∧ φ₁ p.1 ≤ p.2 ∧ p.2 ≤ φ₂ p.1}, f p = ∫ x in a..b, ∫ y in φ₁ x..φ₂ x, f (x, y) := by
  rw [pas isCompact_Icc h1 h2 h hf, intervalIntegral.integral_of_le hab, integral_Icc_eq_integral_Ioc]

/-- Območje tipa II.
pomozno -/
theorem t2 {c d : ℝ} (hcd : c ≤ d) {ψ₁ ψ₂ : ℝ → ℝ} (h1 : ContinuousOn ψ₁ (Icc c d)) (h2 : ContinuousOn ψ₂ (Icc c d)) (h : ∀ y ∈ Icc c d, ψ₁ y ≤ ψ₂ y)
    {f : ℝ × ℝ → ℝ} (hf : ContinuousOn f {p : ℝ × ℝ | p.2 ∈ Icc c d ∧ ψ₁ p.2 ≤ p.1 ∧ p.1 ≤ ψ₂ p.2}) :
    ∫ p in {p : ℝ × ℝ | p.2 ∈ Icc c d ∧ ψ₁ p.2 ≤ p.1 ∧ p.1 ≤ ψ₂ p.2}, f p = ∫ y in c..d, ∫ x in ψ₁ y..ψ₂ y, f (x, y) := by
  have := t1 hcd h1 h2 h (f := fun p => f p.swap) (hf.comp continuous_swap.continuousOn fun p hp => hp)
  simp only [Prod.swap_prod_mk] at this
  rw [← this]
  exact ((Measure.measurePreserving_swap (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))).setIntegral_preimage_emb
    MeasurableEquiv.prodComm.measurableEmbedding f _).symm

/-- Splošno območje tipa I.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#tip-i
besedilo: »$$\iint_D f\, dA = \int_a^b \int_{\varphi_1(x)}^{\varphi_2(x)} f(x, y)\, dy\, dx.$$« -/
theorem tip_i {a b : ℝ} (hab : a ≤ b) {φ₁ φ₂ : ℝ → ℝ} (h1 : ContinuousOn φ₁ (Icc a b)) (h2 : ContinuousOn φ₂ (Icc a b)) (h : ∀ x ∈ Icc a b, φ₁ x ≤ φ₂ x)
    {f : ℝ × ℝ → ℝ} (hf : ContinuousOn f {p : ℝ × ℝ | p.1 ∈ Icc a b ∧ φ₁ p.1 ≤ p.2 ∧ p.2 ≤ φ₂ p.1}) :
    ∫ p in {p : ℝ × ℝ | p.1 ∈ Icc a b ∧ φ₁ p.1 ≤ p.2 ∧ p.2 ≤ φ₂ p.1}, f p = ∫ x in a..b, ∫ y in φ₁ x..φ₂ x, f (x, y) := t1 hab h1 h2 h hf

example := tip_i zero_le_one (φ₁ := fun x => x ^ 2) (φ₂ := fun x => x) (by fun_prop) (by fun_prop) (fun x hx => by nlinarith [hx.1, hx.2])
  (f := fun p => p.1) (by fun_prop)

/-- Območje tipa II.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#tip-ii
besedilo: »Območje **tipa II** je $\{c \le y \le d,\ \psi_1(y) \le x \le \psi_2(y)\}$ in pri njem najprej integriramo po $x$.« -/
theorem tip_ii {c d : ℝ} (hcd : c ≤ d) {ψ₁ ψ₂ : ℝ → ℝ} (h1 : ContinuousOn ψ₁ (Icc c d)) (h2 : ContinuousOn ψ₂ (Icc c d)) (h : ∀ y ∈ Icc c d, ψ₁ y ≤ ψ₂ y)
    {f : ℝ × ℝ → ℝ} (hf : ContinuousOn f {p : ℝ × ℝ | p.2 ∈ Icc c d ∧ ψ₁ p.2 ≤ p.1 ∧ p.1 ≤ ψ₂ p.2}) :
    ∫ p in {p : ℝ × ℝ | p.2 ∈ Icc c d ∧ ψ₁ p.2 ≤ p.1 ∧ p.1 ≤ ψ₂ p.2}, f p = ∫ y in c..d, ∫ x in ψ₁ y..ψ₂ y, f (x, y) := t2 hcd h1 h2 h hf

example := tip_ii zero_le_one (ψ₁ := fun x => x ^ 2) (ψ₂ := fun x => x) (by fun_prop) (by fun_prop) (fun x hx => by nlinarith [hx.1, hx.2])
  (f := fun p => p.1) (by fun_prop)

/-- Trojni integral po telesu med ploskvama nad kompaktnim območjem D.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#trojni
besedilo: »$$\iiint_T f\, dV = \iint_D \left(\int_{g_1(x,y)}^{g_2(x,y)} f\, dz\right) dA.$$« -/
theorem trojni {D : Set (ℝ × ℝ)} (hD : IsCompact D) {g₁ g₂ : ℝ × ℝ → ℝ} (h₁ : ContinuousOn g₁ D) (h₂ : ContinuousOn g₂ D) (h : ∀ x ∈ D, g₁ x ≤ g₂ x)
    {f : (ℝ × ℝ) × ℝ → ℝ} (hf : ContinuousOn f {p : (ℝ × ℝ) × ℝ | p.1 ∈ D ∧ g₁ p.1 ≤ p.2 ∧ p.2 ≤ g₂ p.1}) :
    ∫ p in {p : (ℝ × ℝ) × ℝ | p.1 ∈ D ∧ g₁ p.1 ≤ p.2 ∧ p.2 ≤ g₂ p.1}, f p = ∫ x in D, ∫ z in g₁ x..g₂ x, f (x, z) := pas hD h₁ h₂ h hf

example := trojni (krog_k 1) (g₁ := fun _ => 0) (g₂ := fun _ => 1) continuousOn_const continuousOn_const (fun _ _ => zero_le_one) (f := fun p => p.2) (by fun_prop)

/-- Prostornina je integral konstante 1.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#prostornina-telesa
besedilo: »Prostornina telesa je $V = \iiint_T 1\, dV$« -/
theorem prostornina_telesa (T : Set ((ℝ × ℝ) × ℝ)) : volume.real T = ∫ _p in T, 1 := by simp

/-- Jacobijeva determinanta je determinanta odvoda preslikave (x, y); elementi so parcialni odvodi.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#jacobi
besedilo: »$$J = \frac{\partial(x, y)}{\partial(u, v)} = \begin{vmatrix} \dfrac{\partial x}{\partial u} & \dfrac{\partial x}{\partial v} \\[2mm] \dfrac{\partial y}{\partial u} & \dfrac{\partial y}{\partial v} \end{vmatrix}.$$« -/
theorem jacobi {x y : ℝ × ℝ → ℝ} {u v : ℝ} (hx : DifferentiableAt ℝ x (u, v)) (hy : DifferentiableAt ℝ y (u, v)) :
    (fderiv ℝ (fun p => (x p, y p)) (u, v)).det = !![deriv (fun s => x (s, v)) u, deriv (fun t => x (u, t)) v;
      deriv (fun s => y (s, v)) u, deriv (fun t => y (u, t)) v].det := by
  have k : ∀ {z : ℝ × ℝ → ℝ}, DifferentiableAt ℝ z (u, v) → fderiv ℝ z (u, v) =
      deriv (fun s => z (s, v)) u • ContinuousLinearMap.fst ℝ ℝ ℝ + deriv (fun t => z (u, t)) v • ContinuousLinearMap.snd ℝ ℝ ℝ := fun {z} hz => by
    have a := (HasFDerivAt.comp_hasDerivAt (f := fun s => (s, v)) u hz.hasFDerivAt ((hasDerivAt_id' u).prodMk (hasDerivAt_const u v))).deriv
    have b := (HasFDerivAt.comp_hasDerivAt (f := fun t => (u, t)) v hz.hasFDerivAt ((hasDerivAt_const v u).prodMk (hasDerivAt_id' v))).deriv
    simp only [Function.comp_def] at a b
    rw [a, b]
    ext <;> simp
  rw [hx.fderiv_prodMk hy, k hx, k hy]
  exact L2_det _ _ _ _

example := jacobi (x := fun p => p.1) (y := fun p => p.2) (u := 0) (v := 0) (by fun_prop) (by fun_prop)

/-- Izrek o zamenjavi spremenljivk; preslikava je injektivna izven množice N s ploščino 0, L2 je odvod s parcialnimi odvodi. Pogoj J ≠ 0 ni potreben.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#zamenjava-spremenljivk
besedilo: »$$\iint_D f(x, y)\, dx\, dy = \iint_{D'} f\big(x(u, v), y(u, v)\big)\, |J|\, du\, dv.$$« -/
theorem zamenjava_spremenljivk {x y xu xv yu yv : ℝ × ℝ → ℝ} {D' D N : Set (ℝ × ℝ)} (hD' : MeasurableSet D') (hN : MeasurableSet N)
    (hN0 : volume N = 0) (hd : ∀ p ∈ D', HasFDerivWithinAt (fun p => (x p, y p)) (L2 (xu p) (xv p) (yu p) (yv p)) D' p)
    (hi : InjOn (fun p => (x p, y p)) (D' \ N)) (hs : (fun p => (x p, y p)) '' D' = D) (f : ℝ × ℝ → ℝ) :
    ∫ p in D, f p = ∫ p in D', f (x p, y p) * |!![xu p, xv p; yu p, yv p].det| := zamenjava hD' hN hN0 hd hi hs f

/-- Identiteta kot L2.
pomozno -/
theorem L2_id (p : ℝ × ℝ) (D' : Set (ℝ × ℝ)) : HasFDerivWithinAt (fun p : ℝ × ℝ => (p.1, p.2)) (L2 1 0 0 1) D' p := by
  refine (hasFDerivWithinAt_id p D').congr_fderiv ?_
  ext <;> simp [L2]

example := zamenjava_spremenljivk (x := fun p => p.1) (y := fun p => p.2) (xu := fun _ => 1) (xv := fun _ => 0) (yu := fun _ => 0) (yv := fun _ => 1)
  (D' := univ) (D := univ) (N := ∅) MeasurableSet.univ MeasurableSet.empty (by simp) (fun p _ => L2_id p _) (fun a _ b _ h => h) (by simp) (fun p => p.1)

/-- Ploščina slike pravokotnika pri linearni preslikavi z matriko (a b; c d).
trditev: UNI-ULFKKT-MAT/veckratni-integrali#linearna
besedilo: »Linearna preslikava z matriko $A$ preslika pravokotnik ploščine $|Q|$ v paralelogram ploščine $|\det A|\,|Q|$.« -/
theorem linearna (a b c d p q r s : ℝ) : volume.real (L2 a b c d '' (Icc p q ×ˢ Icc r s)) = |!![a, b; c, d].det| * volume.real (Icc p q ×ˢ Icc r s) := by
  have := Measure.addHaar_image_continuousLinearMap (volume : Measure (ℝ × ℝ)) (L2 a b c d) (Icc p q ×ˢ Icc r s)
  rw [measureReal_def, this, ENNReal.toReal_mul, ENNReal.toReal_ofReal (abs_nonneg _), measureReal_def, ← L2_det]

/-- Jacobijeva determinanta polarnih koordinat.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#polarne-j
besedilo: »$$J = \begin{vmatrix} \cos\varphi & -r\sin\varphi \\ \sin\varphi & r\cos\varphi \end{vmatrix} = r\cos^2\varphi + r\sin^2\varphi = r,$$« -/
theorem polarne_j (r φ : ℝ) : (fderiv ℝ (fun p : ℝ × ℝ => (p.1 * cos p.2, p.1 * sin p.2)) (r, φ)).det = !![cos φ, -r * sin φ; sin φ, r * cos φ].det ∧
    !![cos φ, -r * sin φ; sin φ, r * cos φ].det = r * cos φ ^ 2 + r * sin φ ^ 2 ∧ r * cos φ ^ 2 + r * sin φ ^ 2 = r := by
  refine ⟨?_, by rw [Matrix.det_fin_two_of]; ring, by linear_combination r * sin_sq_add_cos_sq φ⟩
  have := (hasFDerivAt_polarCoord_symm (r, φ)).fderiv
  rw [show (fun p : ℝ × ℝ => (p.1 * cos p.2, p.1 * sin p.2)) = polarCoord.symm from rfl, this, fderivPolarCoordSymm,
    LinearMap.det_toContinuousLinearMap, LinearMap.det_toLin]

/-- Element ploščine v polarnih koordinatah: za integral po vsej ravnini in po krogu.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#polarne-element
besedilo: »torej $dA = r\, dr\, d\varphi$.« -/
theorem polarne_element (f : ℝ × ℝ → ℝ) : ∫ p, f p = ∫ p in Ioi 0 ×ˢ Ioo (-π) π, f (p.1 * cos p.2, p.1 * sin p.2) * p.1 ∧
    ∀ R : ℝ, 0 ≤ R → ContinuousOn f {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2} →
      ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}, f p = ∫ φ in 0..2 * π, ∫ r in 0..R, f (r * cos φ, r * sin φ) * r := by
  refine ⟨?_, fun R hR hf => polarno hR hf⟩
  rw [← integral_comp_polarCoord_symm]
  simp only [polarCoord_symm_apply, smul_eq_mul, mul_comm, polarCoord_target]

example := (polarne_element fun _ => 1).2 1 zero_le_one continuousOn_const

/-- Cilindrične koordinate za telo nad krogom.
pomozno -/
theorem cil {R : ℝ} (hR : 0 ≤ R) {g : ℝ × ℝ → ℝ} (hg : Continuous g) (h0 : ∀ p : ℝ × ℝ, p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2 → 0 ≤ g p) {f : (ℝ × ℝ) × ℝ → ℝ} (hf : Continuous f) :
    ∫ p in {p : (ℝ × ℝ) × ℝ | p.1 ∈ {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2} ∧ 0 ≤ p.2 ∧ p.2 ≤ g p.1}, f p =
      ∫ φ in 0..2 * π, ∫ r in 0..R, (∫ z in 0..g (r * cos φ, r * sin φ), f ((r * cos φ, r * sin φ), z)) * r := by
  rw [pas (krog_k R) (g₁ := fun _ => 0) continuousOn_const hg.continuousOn h0 hf.continuousOn, polarno hR (Continuous.continuousOn ?_)]
  exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous (f := fun x z => f (x, z)) (by exact hf) hg

/-- Kvadrat polarnih koordinat.
pomozno -/
theorem pk (r φ : ℝ) : (r * cos φ) ^ 2 + (r * sin φ) ^ 2 = r ^ 2 := by linear_combination r ^ 2 * sin_sq_add_cos_sq φ

/-- Presek paraboloida z ravnino z = 0 je krožnica s polmerom 2.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#paraboloid-presek
besedilo: »Paraboloid seka ravnino pri $r = 2$« -/
theorem paraboloid_presek (r φ : ℝ) (hr : 0 ≤ r) : 4 - (r * cos φ) ^ 2 - (r * sin φ) ^ 2 = 0 ↔ r = 2 := by
  have h := pk r φ
  constructor
  · intro e; nlinarith
  · rintro rfl; linarith

example := paraboloid_presek 2 0 zero_le_two

/-- Prostornina pod paraboloidom.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#paraboloid
besedilo: »$$V = \int_0^{2\pi}\int_0^2 (4 - r^2)\, r\, dr\, d\varphi = 2\pi \left[2r^2 - \tfrac{r^4}{4}\right]_0^2 = 2\pi(8 - 4) = 8\pi \approx 25{,}1.$$« -/
theorem paraboloid : (∀ x y : ℝ, 0 ≤ 4 - x ^ 2 - y ^ 2 ↔ x ^ 2 + y ^ 2 ≤ 2 ^ 2) ∧
    volume.real {p : (ℝ × ℝ) × ℝ | 0 ≤ p.2 ∧ p.2 ≤ 4 - p.1.1 ^ 2 - p.1.2 ^ 2} = ∫ _φ in 0..2 * π, ∫ r in (0 : ℝ)..2, (4 - r ^ 2) * r ∧
    ∫ _φ in 0..2 * π, ∫ r in (0 : ℝ)..2, (4 - r ^ 2) * r = 2 * π * ((2 * 2 ^ 2 - 2 ^ 4 / 4) - (2 * 0 ^ 2 - 0 ^ 4 / 4)) ∧
    2 * π * ((2 * 2 ^ 2 - 2 ^ 4 / 4) - (2 * 0 ^ 2 - 0 ^ 4 / 4)) = 2 * π * (8 - 4) ∧ 2 * π * (8 - 4) = 8 * π ∧ |8 * π - 25.1| < 0.05 := by
  have h : ∀ x y : ℝ, 0 ≤ 4 - x ^ 2 - y ^ 2 ↔ x ^ 2 + y ^ 2 ≤ 2 ^ 2 := fun x y => by constructor <;> intro h <;> linarith
  refine ⟨h, ?_, ?_, by norm_num, by ring, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩
  · have := cil (R := 2) zero_le_two (g := fun p => 4 - p.1 ^ 2 - p.2 ^ 2) (by fun_prop) (fun p hp => (h _ _).2 hp) (f := fun _ => 1) continuous_const
    have s : {p : (ℝ × ℝ) × ℝ | p.1 ∈ {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 2 ^ 2} ∧ 0 ≤ p.2 ∧ p.2 ≤ 4 - p.1.1 ^ 2 - p.1.2 ^ 2} =
        {p : (ℝ × ℝ) × ℝ | 0 ≤ p.2 ∧ p.2 ≤ 4 - p.1.1 ^ 2 - p.1.2 ^ 2} := by
      ext p; exact ⟨fun q => q.2, fun q => ⟨(h _ _).1 (q.1.trans q.2), q⟩⟩
    rw [s] at this
    simpa [sub_sub, pk] using this
  · have e : ∫ r in (0 : ℝ)..2, (4 - r ^ 2) * r = 4 := pl 0 4 0 (-1) 0 0 (fun r => by ring) (by norm_num)
    rw [e, intervalIntegral.integral_const, smul_eq_mul]; norm_num

/-- Vsota kvadratov sfernih koordinat.
pomozno -/
theorem Sf_kv (u : Fin 3 → ℝ) : (Sf u 0) ^ 2 + (Sf u 1) ^ 2 + (Sf u 2) ^ 2 = u 0 ^ 2 := by
  simp only [Sf, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  linear_combination (u 0 ^ 2 * sin (u 1) ^ 2) * sin_sq_add_cos_sq (u 2) + u 0 ^ 2 * sin_sq_add_cos_sq (u 1)

/-- Sferne koordinate, odvod in determinanta.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#sferne-j
besedilo: »$$J = \begin{vmatrix} \sin\vartheta\cos\varphi & r\cos\vartheta\cos\varphi & -r\sin\vartheta\sin\varphi \\ \sin\vartheta\sin\varphi & r\cos\vartheta\sin\varphi & r\sin\vartheta\cos\varphi \\ \cos\vartheta & -r\sin\vartheta & 0 \end{vmatrix}.$$« -/
theorem sferne_j (u : Fin 3 → ℝ) : Sf u = ![u 0 * sin (u 1) * cos (u 2), u 0 * sin (u 1) * sin (u 2), u 0 * cos (u 1)] ∧
    (0 ≤ u 0 → √((Sf u 0) ^ 2 + (Sf u 1) ^ 2 + (Sf u 2) ^ 2) = u 0) ∧ (fderiv ℝ Sf u).det = (JS (u 0) (u 1) (u 2)).det ∧
    JS (u 0) (u 1) (u 2) = !![sin (u 1) * cos (u 2), u 0 * cos (u 1) * cos (u 2), -u 0 * sin (u 1) * sin (u 2);
      sin (u 1) * sin (u 2), u 0 * cos (u 1) * sin (u 2), u 0 * sin (u 1) * cos (u 2); cos (u 1), -u 0 * sin (u 1), 0] ∧
    (JS (u 0) (u 1) (u 2)).det = u 0 ^ 2 * sin (u 1) :=
  ⟨rfl, fun h => by rw [Sf_kv, sqrt_sq h], by rw [(Sf_odvod u).fderiv, LinearMap.det_toContinuousLinearMap, LinearMap.det_toLin'], rfl, JS_det _ _ _⟩

example := (sferne_j 0).2.1 le_rfl

/-- Jacobijeva determinanta sfernih koordinat.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#sferne-det
besedilo: »Jacobijeva determinanta je $r^2 \sin\vartheta$« -/
theorem sferne_det (u : Fin 3 → ℝ) : (fderiv ℝ Sf u).det = u 0 ^ 2 * sin (u 1) := (sferne_j u).2.2.1.trans (sferne_j u).2.2.2.2

/-- Zamenjava spremenljivk v prostoru; M u je Jacobijeva matrika.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#zamenjava-3
besedilo: »V treh razsežnostih je $J$ determinanta $3 \times 3$ in $dV = |J|\, du\, dv\, dw$.« -/
theorem zamenjava_3 {Φ : (Fin 3 → ℝ) → Fin 3 → ℝ} {M : (Fin 3 → ℝ) → Matrix (Fin 3) (Fin 3) ℝ} {T : Set (Fin 3 → ℝ)} (hT : MeasurableSet T)
    (hd : ∀ u ∈ T, HasFDerivWithinAt Φ (Matrix.toLin' (M u)).toContinuousLinearMap T u) (hi : InjOn Φ T) (g : (Fin 3 → ℝ) → ℝ) :
    ∫ v in Φ '' T, g v = ∫ u in T, g (Φ u) * |(M u).det| := by
  rw [integral_image_eq_integral_abs_det_fderiv_smul _ hT hd hi]
  simp only [LinearMap.det_toContinuousLinearMap, LinearMap.det_toLin', smul_eq_mul, mul_comm]

example := zamenjava_3 (Φ := fun u => u) (M := fun _ => 1) MeasurableSet.univ (fun u _ => (hasFDerivWithinAt_id u _).congr_fderiv (by ext; simp))
  (fun a _ b _ h => h) fun _ => 1

/-- Razvoj determinante po tretji vrstici.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#sferne-razvoj
besedilo: »razvoj po tretji vrstici da $\cos\vartheta \cdot r^2\sin\vartheta\cos\vartheta(\cos^2\varphi + \sin^2\varphi) + r\sin\vartheta \cdot r\sin^2\vartheta(\cos^2\varphi + \sin^2\varphi) = r^2\sin\vartheta(\cos^2\vartheta + \sin^2\vartheta) = r^2\sin\vartheta$. Ker je $\vartheta \in [0, \pi]$, je $J \ge 0$« -/
theorem sferne_razvoj (r θ φ : ℝ) : (JS r θ φ).det = cos θ * (r ^ 2 * sin θ * cos θ * (cos φ ^ 2 + sin φ ^ 2)) +
      r * sin θ * (r * sin θ ^ 2 * (cos φ ^ 2 + sin φ ^ 2)) ∧
    cos θ * (r ^ 2 * sin θ * cos θ * (cos φ ^ 2 + sin φ ^ 2)) + r * sin θ * (r * sin θ ^ 2 * (cos φ ^ 2 + sin φ ^ 2)) =
      r ^ 2 * sin θ * (cos θ ^ 2 + sin θ ^ 2) ∧ r ^ 2 * sin θ * (cos θ ^ 2 + sin θ ^ 2) = r ^ 2 * sin θ ∧
    (θ ∈ Icc 0 π → 0 ≤ (JS r θ φ).det) := by
  have a := cos_sq_add_sin_sq φ
  have b := cos_sq_add_sin_sq θ
  refine ⟨?_, ?_, by rw [b, mul_one], fun h => ?_⟩
  · rw [JS_det, a]; linear_combination (-r ^ 2 * sin θ) * b
  · rw [a]; ring
  · rw [JS_det]; exact mul_nonneg (sq_nonneg _) (sin_nonneg_of_nonneg_of_le_pi h.1 h.2)

example := (sferne_razvoj 1 0 0).2.2.2 ⟨le_rfl, pi_pos.le⟩

/-- Element prostornine v sfernih koordinatah za poljubno telo T in funkcijo g.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#sferne-element
besedilo: »$$dV = r^2 \sin\vartheta\, dr\, d\vartheta\, d\varphi.$$« -/
theorem sferne_element {T : Set (Fin 3 → ℝ)} (hT : MeasurableSet T) (g : (Fin 3 → ℝ) → ℝ) :
    ∫ v in T, g v = ∫ u in {u : Fin 3 → ℝ | (0 < u 0 ∧ (0 < u 1 ∧ u 1 < π) ∧ (0 < u 2 ∧ u 2 < 2 * π)) ∧ Sf u ∈ T}, g (Sf u) * (u 0 ^ 2 * sin (u 1)) :=
  sferno hT g

example := sferne_element MeasurableSet.univ fun _ => 1

/-- Krogla s polmerom R. -/
def Kr (R : ℝ) : Set (Fin 3 → ℝ) := {v | v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 ≤ R ^ 2}

/-- Zgornja polkrogla. -/
def Pk (R : ℝ) : Set (Fin 3 → ℝ) := {v | v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 ≤ R ^ 2 ∧ 0 ≤ v 2}

/-- Merljivost.
pomozno -/
theorem Kr_m (R : ℝ) : MeasurableSet (Kr R) := (isClosed_le (by fun_prop) (by fun_prop)).measurableSet

/-- Merljivost.
pomozno -/
theorem Pk_m (R : ℝ) : MeasurableSet (Pk R) := (Kr_m R).inter (isClosed_le continuous_const (continuous_apply 2)).measurableSet

/-- Integral po krogli.
pomozno -/
theorem krogla {R : ℝ} (hR : 0 ≤ R) {g : (Fin 3 → ℝ) → ℝ} {p q w : ℝ → ℝ} (hg : ∀ u : Fin 3 → ℝ, 0 < u 0 → g (Sf u) = p (u 0) * q (u 1) * w (u 2)) :
    ∫ v in Kr R, g v = (∫ r in 0..R, p r * r ^ 2) * (∫ θ in 0..π, q θ * sin θ) * (∫ φ in 0..2 * π, w φ) := by
  refine sf_produkt hR pi_pos.le le_rfl (Kr_m R) (fun u h0 _ h2 => ?_) hg
  simp only [Kr, mem_ofPred_eq, Sf_kv]
  exact ⟨fun h => ⟨(pow_le_pow_iff_left₀ h0.le hR two_ne_zero).1 h, h2.le⟩, fun h => (pow_le_pow_iff_left₀ h0.le hR two_ne_zero).2 h.1⟩

/-- Integral po polkrogli.
pomozno -/
theorem polkrogla {R : ℝ} (hR : 0 ≤ R) {g : (Fin 3 → ℝ) → ℝ} {p q w : ℝ → ℝ} (hg : ∀ u : Fin 3 → ℝ, 0 < u 0 → g (Sf u) = p (u 0) * q (u 1) * w (u 2)) :
    ∫ v in Pk R, g v = (∫ r in 0..R, p r * r ^ 2) * (∫ θ in 0..π / 2, q θ * sin θ) * (∫ φ in 0..2 * π, w φ) := by
  refine sf_produkt hR (by positivity) (by linarith [pi_pos]) (Pk_m R) (fun u h0 h1 h2 => ?_) hg
  simp only [Pk, mem_ofPred_eq, Sf_kv]
  refine and_congr (pow_le_pow_iff_left₀ h0.le hR two_ne_zero) ?_
  simp only [Sf, Matrix.cons_val]
  constructor
  · intro h
    by_contra h'
    have := cos_neg_of_pi_div_two_lt_of_lt (not_le.1 h') (by linarith)
    nlinarith
  · intro h
    exact mul_nonneg h0.le (cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) h)

/-- ∫ sin.
pomozno -/
theorem sinpi : ∫ θ in 0..π, sin θ = 2 := by rw [integral_sin]; norm_num

/-- ∫ sin do π/2.
pomozno -/
theorem sinpol : ∫ θ in 0..π / 2, sin θ = 1 := by rw [integral_sin]; norm_num

/-- Dvojna konstanta.
pomozno -/
theorem konst (c a : ℝ) : ∫ _x in 0..a, c = a * c := by simp

/-- Trikratni integral produkta po r, ϑ, φ.
pomozno -/
theorem tri (R α : ℝ) (p q : ℝ → ℝ) : ∫ _φ in 0..2 * π, ∫ θ in 0..α, ∫ r in 0..R, p r * q θ = 2 * π * (∫ θ in 0..α, q θ) * ∫ r in 0..R, p r := by
  simp only [intervalIntegral.integral_mul_const, intervalIntegral.integral_const_mul, konst]; ring

/-- Prostornina krogle.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#krogla-v
besedilo: »Za prostornino krogle polmera $R$ dobimo $\int_0^{2\pi}\int_0^\pi\int_0^R r^2\sin\vartheta\, dr\, d\vartheta\, d\varphi = 2\pi \cdot 2 \cdot \frac{R^3}{3} = \frac{4}{3}\pi R^3$.« -/
theorem krogla_v {R : ℝ} (hR : 0 ≤ R) : volume.real (Kr R) = ∫ _φ in 0..2 * π, ∫ θ in 0..π, ∫ r in 0..R, r ^ 2 * sin θ ∧
    ∫ _φ in 0..2 * π, ∫ θ in 0..π, ∫ r in 0..R, r ^ 2 * sin θ = 2 * π * 2 * (R ^ 3 / 3) ∧ 2 * π * 2 * (R ^ 3 / 3) = 4 / 3 * π * R ^ 3 := by
  have e : ∫ _φ in 0..2 * π, ∫ θ in 0..π, ∫ r in 0..R, r ^ 2 * sin θ = 2 * π * 2 * (R ^ 3 / 3) := by
    rw [tri R π (fun r => r ^ 2) sin, sinpi, pl 0 0 1 0 0 0 (fun r => by ring) rfl]; ring
  refine ⟨?_, e, by ring⟩
  have := krogla hR (g := fun _ => 1) (p := fun _ => 1) (q := fun _ => 1) (w := fun _ => 1) (fun u _ => by norm_num)
  rw [e, show volume.real (Kr R) = ∫ _v in Kr R, 1 by simp, this, konst]
  simp only [one_mul]
  rw [sinpi, pl 0 0 1 0 0 0 (fun r => by ring) rfl]; ring

example := krogla_v zero_le_one

/-- Radialna funkcija: dV = 4πr² dr.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#radialna
besedilo: »Če je integrand odvisen le od $r$, integracija po kotih da $4\pi$ in $dV$ nadomestimo z $4\pi r^2\, dr$« -/
theorem radialna {R : ℝ} (hR : 0 ≤ R) (p : ℝ → ℝ) : ∫ _φ in 0..2 * π, ∫ θ in 0..π, sin θ = 4 * π ∧
    ∫ v in Kr R, p √(v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2) = ∫ r in 0..R, p r * (4 * π * r ^ 2) := by
  refine ⟨by rw [sinpi, konst]; ring, ?_⟩
  rw [krogla hR (p := p) (q := fun _ => 1) (w := fun _ => 1) (fun u h => by rw [Sf_kv, sqrt_sq h.le]; ring), konst]
  simp only [one_mul]
  rw [sinpi, mul_assoc, ← intervalIntegral.integral_mul_const]
  exact intervalIntegral.integral_congr fun r _ => by ring

example := radialna zero_le_one fun r => r

/-! ## Primer 1 -/

/-- Formula iz primera.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p1-formula
besedilo: »Fubini: $\iint_P f\, dA = \int_a^b \left(\int_c^d f(x, y)\, dy\right) dx$« -/
theorem p1_formula {f : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hf : ContinuousOn f (Icc a b ×ˢ Icc c d)) :
    ∫ p in Icc a b ×ˢ Icc c d, f p = ∫ x in a..b, ∫ y in c..d, f (x, y) := (fub hab hcd hf).1

example := p1_formula (f := fun p => p.1 * p.2) zero_le_one zero_le_two (by fun_prop)

/-- Notranji integral.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p1-1
besedilo: »Notranji integral po $y$ (pri tem je $x$ konstanta): $\int_0^1 (x + 2y)\, dy = \left[xy + y^2\right]_0^1 = x + 1$.« -/
theorem p1_1 (x : ℝ) : ∫ y in (0 : ℝ)..1, (x + 2 * y) = (x * 1 + 1 ^ 2) - (x * 0 + 0 ^ 2) ∧ (x * 1 + 1 ^ 2) - (x * 0 + 0 ^ 2) = x + 1 :=
  ⟨pl x 2 0 0 0 0 (fun y => by ring) (by ring), by ring⟩

/-- Zunanji integral.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p1-2
besedilo: »Zunanji integral po $x$: $\int_0^2 (x + 1)\, dx = \left[\frac{x^2}{2} + x\right]_0^2 = 2 + 2 = 4$.« -/
theorem p1_2 : ∫ x in (0 : ℝ)..2, (x + 1) = ((2 : ℝ) ^ 2 / 2 + 2) - (0 ^ 2 / 2 + 0) ∧ ((2 : ℝ) ^ 2 / 2 + 2) - (0 ^ 2 / 2 + 0) = 2 + 2 ∧ (2 : ℝ) + 2 = 4 :=
  ⟨pl 1 1 0 0 0 0 (fun y => by ring) (by norm_num), by norm_num, by norm_num⟩

/-- Drugi vrstni red.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p1-3
besedilo: »Preizkus v drugem vrstnem redu: $\int_0^2 (x + 2y)\, dx = 2 + 4y$, nato $\int_0^1 (2 + 4y)\, dy = 2 + 2 = 4$.« -/
theorem p1_3 : (∀ y : ℝ, ∫ x in (0 : ℝ)..2, (x + 2 * y) = 2 + 4 * y) ∧ ∫ y in (0 : ℝ)..1, (2 + 4 * y) = 2 + 2 ∧ (2 : ℝ) + 2 = 4 :=
  ⟨fun y => pl (2 * y) 1 0 0 0 0 (fun x => by ring) (by ring), pl 2 4 0 0 0 0 (fun y => by ring) (by norm_num), by norm_num⟩

/-- Vrednost integrala.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p1-5
besedilo: »Odgovor: $\iint_P (x + 2y)\, dA = 4$.« -/
theorem p1_5 : ∫ p in Icc (0 : ℝ) 2 ×ˢ Icc (0 : ℝ) 1, (p.1 + 2 * p.2) = 4 := by
  rw [(fub zero_le_two zero_le_one (by fun_prop)).1]
  simp only [(p1_1 _).1, (p1_1 _).2]
  exact pl 1 1 0 0 0 0 (fun y => by ring) (by norm_num)

/-- Preizkus s povprečjem; povprečje linearne funkcije na pravokotniku je vrednost v središču.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p1-4
besedilo: »Preizkus s povprečjem: ploščina $P$ je $2$, povprečna vrednost $x + 2y$ v središču $(1;\ 0{,}5)$ je $2$ (za linearno funkcijo je povprečje enako vrednosti v središču), $2 \cdot 2 = 4$.« -/
theorem p1_4 : volume.real (Icc (0 : ℝ) 2 ×ˢ Icc (0 : ℝ) 1) = 2 ∧ ((1 : ℝ) + 2 * 0.5 = 2) ∧ (2 : ℝ) * 2 = 4 ∧
    (∫ p in Icc (0 : ℝ) 2 ×ˢ Icc (0 : ℝ) 1, (p.1 + 2 * p.2)) / volume.real (Icc (0 : ℝ) 2 ×ˢ Icc (0 : ℝ) 1) = 1 + 2 * 0.5 ∧
    ∀ a b c d α β γ : ℝ, a ≤ b → c ≤ d → ∫ p in Icc a b ×ˢ Icc c d, (α * p.1 + β * p.2 + γ) =
      (α * ((a + b) / 2) + β * ((c + d) / 2) + γ) * volume.real (Icc a b ×ˢ Icc c d) := by
  have v : ∀ {a b c d : ℝ}, a ≤ b → c ≤ d → volume.real (Icc a b ×ˢ Icc c d) = (b - a) * (d - c) := fun h h' => by
    rw [Measure.volume_eq_prod, measureReal_prod_prod, Real.volume_real_Icc_of_le h, Real.volume_real_Icc_of_le h']
  have v1 : volume.real (Icc (0 : ℝ) 2 ×ˢ Icc (0 : ℝ) 1) = 2 := by rw [v zero_le_two zero_le_one]; norm_num
  refine ⟨v1, by norm_num, by norm_num, by rw [p1_5, v1]; norm_num, fun a b c d α β γ h h' => ?_⟩
  rw [(fub h h' (by fun_prop)).1, v h h']
  have k : ∀ x : ℝ, ∫ y in c..d, (α * x + β * y + γ) = (α * x + γ) * (d - c) + β / 2 * (d ^ 2 - c ^ 2) := fun x =>
    pl (α * x + γ) β 0 0 0 0 (fun y => by ring) (by ring)
  simp only [k]
  exact pl (γ * (d - c) + β / 2 * (d ^ 2 - c ^ 2)) (α * (d - c)) 0 0 0 0 (fun y => by ring) (by ring)

example := p1_4.2.2.2.2 0 1 0 1 1 1 1 zero_le_one zero_le_one

/-! ## Primer 2 -/

/-- Formuli za tip I in II.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p2-formula
besedilo: »Tip I: $\iint_D f\, dA = \int_a^b \int_{\varphi_1(x)}^{\varphi_2(x)} f\, dy\, dx$; tip II: $\int_c^d \int_{\psi_1(y)}^{\psi_2(y)} f\, dx\, dy$« -/
theorem p2_formula {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) {φ₁ φ₂ ψ₁ ψ₂ : ℝ → ℝ} (h1 : ContinuousOn φ₁ (Icc a b)) (h2 : ContinuousOn φ₂ (Icc a b))
    (h : ∀ x ∈ Icc a b, φ₁ x ≤ φ₂ x) (h3 : ContinuousOn ψ₁ (Icc c d)) (h4 : ContinuousOn ψ₂ (Icc c d)) (h' : ∀ y ∈ Icc c d, ψ₁ y ≤ ψ₂ y)
    {f : ℝ × ℝ → ℝ} (hf : Continuous f) :
    ∫ p in {p : ℝ × ℝ | p.1 ∈ Icc a b ∧ φ₁ p.1 ≤ p.2 ∧ p.2 ≤ φ₂ p.1}, f p = ∫ x in a..b, ∫ y in φ₁ x..φ₂ x, f (x, y) ∧
    ∫ p in {p : ℝ × ℝ | p.2 ∈ Icc c d ∧ ψ₁ p.2 ≤ p.1 ∧ p.1 ≤ ψ₂ p.2}, f p = ∫ y in c..d, ∫ x in ψ₁ y..ψ₂ y, f (x, y) :=
  ⟨t1 hab h1 h2 h hf.continuousOn, t2 hcd h3 h4 h' hf.continuousOn⟩

example := p2_formula zero_le_one zero_le_one (φ₁ := fun _ => 0) (φ₂ := fun _ => 1) (ψ₁ := fun _ => 0) (ψ₂ := fun _ => 1) continuousOn_const continuousOn_const
  (fun _ _ => zero_le_one) continuousOn_const continuousOn_const (fun _ _ => zero_le_one) (f := fun p => p.1) (by fun_prop)

/-- Območje med premico y = x in parabolo y = x². -/
def D2 : Set (ℝ × ℝ) := {p | p.1 ∈ Icc 0 1 ∧ p.1 ^ 2 ≤ p.2 ∧ p.2 ≤ p.1}

/-- Presečišči in območje.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p2-1
besedilo: »Presečišča: $x = x^2$ da $x = 0$ in $x = 1$. Za $0 < x < 1$ je $x^2 < x$, zato parabola leži pod premico: $D = \{0 \le x \le 1,\ x^2 \le y \le x\}$.« -/
theorem p2_1 : (∀ x : ℝ, x = x ^ 2 ↔ x = 0 ∨ x = 1) ∧ (∀ x : ℝ, 0 < x → x < 1 → x ^ 2 < x) ∧
    {p : ℝ × ℝ | p.1 ^ 2 ≤ p.2 ∧ p.2 ≤ p.1} = {p : ℝ × ℝ | 0 ≤ p.1 ∧ p.1 ≤ 1 ∧ p.1 ^ 2 ≤ p.2 ∧ p.2 ≤ p.1} := by
  refine ⟨fun x => ⟨fun h => ?_, by rintro (rfl | rfl) <;> norm_num⟩, fun x h h' => by nlinarith, ?_⟩
  · have : x * (x - 1) = 0 := by linear_combination -h
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inl h
    · exact Or.inr (by linarith)
  · ext p
    refine ⟨fun h => ?_, fun h => h.2.2⟩
    have a := h.1.trans h.2
    have b : 0 ≤ p.1 := (sq_nonneg _).trans a
    refine ⟨b, ?_, h⟩
    by_contra h1
    nlinarith [not_le.1 h1]

example := p2_1.2.1 (1 / 2) (by norm_num) (by norm_num)

/-- Notranji integral.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p2-2
besedilo: »Notranji integral: $\int_{x^2}^{x} xy\, dy = x \cdot \left[\frac{y^2}{2}\right]_{x^2}^{x} = \frac{x}{2}(x^2 - x^4) = \frac{x^3 - x^5}{2}$.« -/
theorem p2_2 (x : ℝ) : ∫ y in x ^ 2..x, x * y = x * (x ^ 2 / 2 - (x ^ 2) ^ 2 / 2) ∧ x * (x ^ 2 / 2 - (x ^ 2) ^ 2 / 2) = x / 2 * (x ^ 2 - x ^ 4) ∧
    x / 2 * (x ^ 2 - x ^ 4) = (x ^ 3 - x ^ 5) / 2 := ⟨pl 0 x 0 0 0 0 (fun y => by ring) (by ring), by ring, by ring⟩

/-- Zunanji integral.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p2-3
besedilo: »Zunanji integral: $\int_0^1 \frac{x^3 - x^5}{2}\, dx = \frac{1}{2}\left(\frac{1}{4} - \frac{1}{6}\right) = \frac{1}{2} \cdot \frac{1}{12} = \frac{1}{24}$.« -/
theorem p2_3 : ∫ x in (0 : ℝ)..1, (x ^ 3 - x ^ 5) / 2 = 1 / 2 * (1 / 4 - 1 / 6) ∧ (1 : ℝ) / 2 * (1 / 4 - 1 / 6) = 1 / 2 * (1 / 12) ∧
    (1 : ℝ) / 2 * (1 / 12) = 1 / 24 := ⟨pl 0 0 0 (1 / 2) 0 (-1 / 2) (fun y => by ring) (by norm_num), by norm_num, by norm_num⟩

/-- Obrnjen vrstni red.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p2-4
besedilo: »Obrnjen vrstni red: za $0 \le y \le 1$ sega $x$ od premice $x = y$ do parabole $x = \sqrt{y}$, torej $D = \{0 \le y \le 1,\ y \le x \le \sqrt y\}$.« -/
theorem p2_4 : D2 = {p | p.2 ∈ Icc 0 1 ∧ p.2 ≤ p.1 ∧ p.1 ≤ √p.2} := by
  ext p
  simp only [D2, mem_ofPred_eq, mem_Icc]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    exact ⟨⟨(sq_nonneg _).trans h3, h4.trans h2⟩, h4, le_sqrt_of_sq_le h3⟩
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    have h5 : p.1 ^ 2 ≤ p.2 := by have := pow_le_pow_left₀ (h1.trans h3) h4 2; rwa [sq_sqrt h1] at this
    exact ⟨⟨h1.trans h3, by nlinarith [h1.trans h3]⟩, h5, h3⟩

/-- Integrala v obrnjenem vrstnem redu.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p2-5
besedilo: »$\int_y^{\sqrt y} xy\, dx = y\left[\frac{x^2}{2}\right]_y^{\sqrt y} = \frac{y}{2}(y - y^2)$ in $\int_0^1 \frac{y^2 - y^3}{2}\, dy = \frac{1}{2}\left(\frac{1}{3} - \frac{1}{4}\right) = \frac{1}{24}$.« -/
theorem p2_5 : (∀ y : ℝ, 0 ≤ y → ∫ x in y..√y, x * y = y * ((√y) ^ 2 / 2 - y ^ 2 / 2) ∧ y * ((√y) ^ 2 / 2 - y ^ 2 / 2) = y / 2 * (y - y ^ 2)) ∧
    ∫ y in (0 : ℝ)..1, (y ^ 2 - y ^ 3) / 2 = 1 / 2 * (1 / 3 - 1 / 4) ∧ (1 : ℝ) / 2 * (1 / 3 - 1 / 4) = 1 / 24 :=
  ⟨fun y hy => ⟨pl 0 y 0 0 0 0 (fun y => by ring) (by ring), by rw [sq_sqrt hy]; ring⟩,
    pl 0 0 (1 / 2) (-1 / 2) 0 0 (fun y => by ring) (by norm_num), by norm_num⟩

example := p2_5.1 1 zero_le_one

/-- Rezultat v obeh vrstnih redih.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p2-6
besedilo: »Odgovor: $\iint_D xy\, dA = \frac{1}{24} \approx 0{,}0417$; oba vrstna reda dasta isti rezultat.« -/
theorem p2_6 : ∫ p in D2, p.1 * p.2 = 1 / 24 ∧ |(1 : ℝ) / 24 - 0.0417| < 0.00005 ∧ ∫ x in (0 : ℝ)..1, ∫ y in x ^ 2..x, x * y = 1 / 24 ∧
    ∫ y in (0 : ℝ)..1, ∫ x in y..√y, x * y = 1 / 24 := by
  have a : ∫ p in D2, p.1 * p.2 = ∫ x in (0 : ℝ)..1, ∫ y in x ^ 2..x, x * y :=
    t1 zero_le_one (φ₁ := fun x => x ^ 2) (φ₂ := fun x => x) (by fun_prop) (by fun_prop) (fun x hx => by nlinarith [hx.1, hx.2]) (f := fun p => p.1 * p.2) (by fun_prop)
  have b : ∫ p in D2, p.1 * p.2 = ∫ y in (0 : ℝ)..1, ∫ x in y..√y, x * y := by
    rw [p2_4]
    exact t2 zero_le_one (ψ₁ := fun x => x) (ψ₂ := fun x => √x) (by fun_prop) (by fun_prop) (fun x hx => le_sqrt_of_sq_le (by nlinarith [hx.1, hx.2]))
      (f := fun p => p.1 * p.2) (by fun_prop)
  have c : ∫ x in (0 : ℝ)..1, ∫ y in x ^ 2..x, x * y = 1 / 24 := by
    simp only [(p2_2 _).1]
    exact pl 0 0 0 (1 / 2) 0 (-1 / 2) (fun y => by ring) (by norm_num)
  exact ⟨a.trans c, by norm_num [abs_lt], c, b.symm.trans (a.trans c)⟩

/-- Zamenjani meji.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#napaka-lega
besedilo: »V Primeru 2 je na $(0, 1)$ parabola pod premico; z obrnjenima mejama dobimo $-\frac{1}{24}$« -/
theorem napaka_lega : (∀ x : ℝ, x ∈ Ioo (0 : ℝ) 1 → x ^ 2 < x) ∧ ∫ x in (0 : ℝ)..1, ∫ y in x..x ^ 2, x * y = -(1 / 24) := by
  refine ⟨fun x h => by nlinarith [h.1, h.2], ?_⟩
  simp only [intervalIntegral.integral_symm (_ ^ 2) _, intervalIntegral.integral_neg, p2_6.2.2.1]

example := napaka_lega.1 (1 / 2) ⟨by norm_num, by norm_num⟩

/-! ## Primer 3 -/

/-- Gostota ρ₀(1 − r/R). -/
noncomputable def ro (ρ₀ R : ℝ) (v : Fin 3 → ℝ) : ℝ := ρ₀ * (1 - √(v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2) / R)

/-- Polarni zapis točke.
pomozno -/
theorem kr_param (a b s : ℝ) (hs : 0 ≤ s) (h : s ^ 2 = a ^ 2 + b ^ 2) : ∃ t ∈ Icc 0 (2 * π), a = s * cos t ∧ b = s * sin t := by
  have ez : ‖(⟨a, b⟩ : ℂ)‖ = s := by
    rw [Complex.norm_def, Complex.normSq_mk, ← sqrt_sq hs, h]; ring_nf
  have e1 : s * cos (Complex.arg ⟨a, b⟩) = a := by rw [← ez]; exact Complex.norm_mul_cos_arg _
  have e2 : s * sin (Complex.arg ⟨a, b⟩) = b := by rw [← ez]; exact Complex.norm_mul_sin_arg _
  have l := Complex.neg_pi_lt_arg ⟨a, b⟩
  have l' := Complex.arg_le_pi ⟨a, b⟩
  rcases le_or_gt 0 (Complex.arg ⟨a, b⟩) with h | h
  · exact ⟨_, ⟨h, by linarith⟩, e1.symm, e2.symm⟩
  · exact ⟨_ + 2 * π, ⟨by linarith, by linarith⟩, by rw [cos_add_two_pi, e1], by rw [sin_add_two_pi, e2]⟩

/-- Prostornina krogle in element prostornine.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-formula
besedilo: »sferne koordinate $dV = r^2\sin\vartheta\, dr\, d\vartheta\, d\varphi$« -/
theorem p3_formula {T : Set (Fin 3 → ℝ)} (hT : MeasurableSet T) (g : (Fin 3 → ℝ) → ℝ) :
    ∫ v in T, g v = ∫ u in {u : Fin 3 → ℝ | (0 < u 0 ∧ (0 < u 1 ∧ u 1 < π) ∧ (0 < u 2 ∧ u 2 < 2 * π)) ∧ Sf u ∈ T}, g (Sf u) * (u 0 ^ 2 * sin (u 1)) :=
  sferno hT g

example := p3_formula MeasurableSet.univ fun _ => 1

/-- Krogla v sfernih koordinatah.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-1
besedilo: »uporabimo sferne koordinate z mejami $0 \le r \le R$, $0 \le \vartheta \le \pi$, $0 \le \varphi \le 2\pi$.« -/
theorem p3_1 {R : ℝ} (hR : 0 < R) : Sf '' {u | u 0 ∈ Icc 0 R ∧ u 1 ∈ Icc 0 π ∧ u 2 ∈ Icc 0 (2 * π)} = Kr R := by
  ext v
  constructor
  · rintro ⟨u, ⟨h, -⟩, rfl⟩
    simp only [Kr, mem_ofPred_eq, Sf_kv]
    exact pow_le_pow_left₀ h.1 h.2 2
  · intro hv
    have hv : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 ≤ R ^ 2 := hv
    have n0 : 0 ≤ v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 := by positivity
    obtain ⟨r, r0, hr⟩ : ∃ r, 0 ≤ r ∧ r ^ 2 = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 := ⟨√_, sqrt_nonneg _, sq_sqrt n0⟩
    obtain ⟨s, s0, hs⟩ : ∃ s, 0 ≤ s ∧ s ^ 2 = v 0 ^ 2 + v 1 ^ 2 := ⟨√_, sqrt_nonneg _, sq_sqrt (by positivity)⟩
    obtain ⟨φ, hφ, a1, a2⟩ := kr_param (v 0) (v 1) s s0 hs
    obtain ⟨θ, hθ, b1, b2⟩ : ∃ θ ∈ Icc 0 π, v 2 = r * cos θ ∧ s = r * sin θ := by
      have ez : ‖(⟨v 2, s⟩ : ℂ)‖ = r := by rw [Complex.norm_def, Complex.normSq_mk, ← sqrt_sq r0, hr]; congr 1; linarith
      refine ⟨Complex.arg ⟨v 2, s⟩, ⟨Complex.arg_nonneg_iff.2 s0, Complex.arg_le_pi _⟩, ?_, ?_⟩
      · rw [← ez]; exact (Complex.norm_mul_cos_arg ⟨v 2, s⟩).symm
      · rw [← ez]; exact (Complex.norm_mul_sin_arg ⟨v 2, s⟩).symm
    refine ⟨![r, θ, φ], ⟨⟨r0, (pow_le_pow_iff_left₀ r0 hR.le two_ne_zero).1 (hr ▸ hv)⟩, hθ, hφ⟩, ?_⟩
    funext i
    fin_cases i
    · simp [Sf, ← b2, a1]
    · simp [Sf, ← b2, a2]
    · simp [Sf, b1]

example := p3_1 one_pos

/-- Radialni integral.
pomozno -/
theorem rad {R : ℝ} (hR : R ≠ 0) : ∫ r in 0..R, (r ^ 2 - r ^ 3 / R) = R ^ 3 / 12 := pl 0 0 1 (-1 / R) 0 0 (fun r => by ring) (by field_simp; ring)

/-- Masa krogle v sfernih koordinatah.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-2
besedilo: »$m = \int_0^{2\pi}\int_0^{\pi}\int_0^R \rho_0\left(1 - \frac{r}{R}\right) r^2 \sin\vartheta\, dr\, d\vartheta\, d\varphi$.« -/
theorem p3_2 {R : ℝ} (hR : 0 < R) (ρ₀ : ℝ) :
    ∫ v in Kr R, ro ρ₀ R v = ∫ _φ in 0..2 * π, ∫ θ in 0..π, ∫ r in 0..R, ρ₀ * (1 - r / R) * r ^ 2 * sin θ := by
  rw [krogla hR.le (p := fun r => ρ₀ * (1 - r / R)) (q := fun _ => 1) (w := fun _ => 1) (fun u h => by rw [ro, Sf_kv, sqrt_sq h.le]; ring), konst,
    tri R π (fun r => ρ₀ * (1 - r / R) * r ^ 2) sin]
  simp only [one_mul]; ring

example := p3_2 one_pos 1

/-- Kotna integrala.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-3
besedilo: »Kotna integrala: $\int_0^{2\pi} d\varphi = 2\pi$, $\int_0^\pi \sin\vartheta\, d\vartheta = \left[-\cos\vartheta\right]_0^\pi = 2$; skupaj $4\pi$.« -/
theorem p3_3 : ∫ _φ in 0..2 * π, (1 : ℝ) = 2 * π ∧ ∫ θ in 0..π, sin θ = -cos π - -cos 0 ∧ -cos π - -cos 0 = 2 ∧ 2 * π * 2 = 4 * π :=
  ⟨by rw [konst, mul_one], by rw [integral_sin]; ring, by norm_num, by ring⟩

/-- Radialni integral.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-4
besedilo: »Radialni integral: $\int_0^R \left(r^2 - \frac{r^3}{R}\right) dr = \frac{R^3}{3} - \frac{R^3}{4} = \frac{R^3}{12}$.« -/
theorem p3_4 {R : ℝ} (hR : 0 < R) : ∫ r in 0..R, (r ^ 2 - r ^ 3 / R) = R ^ 3 / 3 - R ^ 3 / 4 ∧ R ^ 3 / 3 - R ^ 3 / 4 = R ^ 3 / 12 :=
  ⟨by rw [rad hR.ne']; ring, by ring⟩

example := p3_4 one_pos

/-- Masa krogle.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-5
besedilo: »$m = 4\pi\rho_0 \cdot \frac{R^3}{12} = \frac{\pi\rho_0 R^3}{3}$.« -/
theorem p3_5 {R : ℝ} (hR : 0 < R) (ρ₀ : ℝ) : ∫ v in Kr R, ro ρ₀ R v = 4 * π * ρ₀ * (R ^ 3 / 12) ∧ 4 * π * ρ₀ * (R ^ 3 / 12) = π * ρ₀ * R ^ 3 / 3 := by
  refine ⟨?_, by ring⟩
  rw [p3_2 hR, tri R π (fun r => ρ₀ * (1 - r / R) * r ^ 2) sin, sinpi, ← rad hR.ne', ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
  exact intervalIntegral.integral_congr fun r _ => by ring

example := p3_5 one_pos 1

/-- Številke.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-6
besedilo: »Številke: $m = \frac{\pi \cdot 3000\,\mathrm{kg/m^3} \cdot (0{,}10\,\mathrm{m})^3}{3} = \pi \cdot 1{,}0\,\mathrm{kg} = 3{,}14\,\mathrm{kg}$.« -/
theorem p3_6 : ∫ v in Kr 0.1, ro 3000 0.1 v = π * 3000 * 0.1 ^ 3 / 3 ∧ π * 3000 * 0.1 ^ 3 / 3 = π * 1 ∧ |π * 1 - 3.14| < 0.005 :=
  ⟨by rw [(p3_5 (by norm_num) _).1]; ring, by ring, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩

/-- Povprečna gostota.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-7
besedilo: »Prostornina $V = \frac{4}{3}\pi (0{,}10\,\mathrm{m})^3 = 4{,}19 \cdot 10^{-3}\,\mathrm{m^3}$, povprečna gostota $\bar\rho = \frac{m}{V} = \frac{\pi\rho_0 R^3/3}{4\pi R^3/3} = \frac{\rho_0}{4} = 750\,\mathrm{kg/m^3}$.« -/
theorem p3_7 : volume.real (Kr 0.1) = 4 / 3 * π * 0.1 ^ 3 ∧ |4 / 3 * π * 0.1 ^ 3 - 4.19e-3| < 5e-6 ∧
    (∀ R ρ₀ : ℝ, 0 < R → (∫ v in Kr R, ro ρ₀ R v) / volume.real (Kr R) = (π * ρ₀ * R ^ 3 / 3) / (4 * π * R ^ 3 / 3) ∧
      (π * ρ₀ * R ^ 3 / 3) / (4 * π * R ^ 3 / 3) = ρ₀ / 4) ∧ (3000 : ℝ) / 4 = 750 := by
  have V : ∀ R : ℝ, 0 ≤ R → volume.real (Kr R) = 4 / 3 * π * R ^ 3 := fun R hR => (krogla_v hR).1.trans ((krogla_v hR).2.1.trans (krogla_v hR).2.2)
  refine ⟨V _ (by norm_num), meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4]), fun R ρ₀ hR => ⟨?_, ?_⟩, by norm_num⟩
  · rw [V R hR.le, (p3_5 hR _).1]; ring
  · have := pi_pos; field_simp

example := p3_7.2.2.1 1 1 one_pos

/-- Preizkus smisla: ρ na površju je 0, v središču ρ₀, povprečje ρ₀/4 je bližje 0.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-8
besedilo: »povprečna gostota je med $0$ (na površju) in $\rho_0$ (v središču), bližje $0$« -/
theorem p3_8 {R ρ₀ : ℝ} (hR : 0 < R) (h : 0 < ρ₀) : (∀ v : Fin 3 → ℝ, v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = R ^ 2 → ro ρ₀ R v = 0) ∧ ro ρ₀ R 0 = ρ₀ ∧
    (∫ v in Kr R, ro ρ₀ R v) / volume.real (Kr R) = ρ₀ / 4 ∧ 0 < ρ₀ / 4 ∧ ρ₀ / 4 < ρ₀ ∧ |ρ₀ / 4 - 0| < |ρ₀ / 4 - ρ₀| := by
  refine ⟨fun v hv => by rw [ro, hv, sqrt_sq hR.le, div_self hR.ne']; ring, by simp [ro], ?_, by linarith, by linarith, ?_⟩
  · have := p3_7.2.2.1 R ρ₀ hR
    exact this.1.trans this.2
  · rw [sub_zero, abs_of_pos (by linarith), abs_of_neg (by linarith)]; linarith

example := p3_8 one_pos one_pos

/-- Radialni integral z r³.
pomozno -/
theorem rad3 {R : ℝ} (hR : R ≠ 0) : ∫ r in 0..R, (r ^ 3 - r ^ 4 / R) = R ^ 4 / 20 := pl 0 0 0 1 (-1 / R) 0 (fun r => by ring) (by field_simp; ring)

/-- ∫ cos sin.
pomozno -/
theorem cs : ∫ θ in 0..π / 2, cos θ * sin θ = 1 / 2 := by
  rw [nl (F := fun x => sin x ^ 2 / 2) (fun x => (((hasDerivAt_sin x).pow 2).div_const 2).congr_deriv (by simp; ring)) (by fun_prop)]; norm_num

/-- Polkrogla: masa in simetrija.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-9
besedilo: »Polkrogla: $\vartheta$ teče le od $0$ do $\frac{\pi}{2}$, $\int_0^{\pi/2}\sin\vartheta\, d\vartheta = 1$, zato je $m_{1/2} = \frac{m}{2} = \frac{\pi\rho_0 R^3}{6} = 1{,}57\,\mathrm{kg}$. Zaradi simetrije okoli osi $z$ je $x_T = y_T = 0$.« -/
theorem p3_9 {R : ℝ} (hR : 0 < R) (ρ₀ : ℝ) : ∫ θ in 0..π / 2, sin θ = 1 ∧ ∫ v in Pk R, ro ρ₀ R v = (∫ v in Kr R, ro ρ₀ R v) / 2 ∧
    ∫ v in Pk R, ro ρ₀ R v = π * ρ₀ * R ^ 3 / 6 ∧ |π * 3000 * 0.1 ^ 3 / 6 - 1.57| < 0.005 ∧
    (∫ v in Pk R, v 0 * ro ρ₀ R v) / (∫ v in Pk R, ro ρ₀ R v) = 0 ∧ (∫ v in Pk R, v 1 * ro ρ₀ R v) / (∫ v in Pk R, ro ρ₀ R v) = 0 := by
  have m : ∫ v in Pk R, ro ρ₀ R v = π * ρ₀ * R ^ 3 / 6 := by
    rw [polkrogla hR.le (p := fun r => ρ₀ * (1 - r / R)) (q := fun _ => 1) (w := fun _ => 1) (fun u h => by rw [ro, Sf_kv, sqrt_sq h.le]; ring), konst]
    simp only [one_mul]
    rw [sinpol, show (fun r => ρ₀ * (1 - r / R) * r ^ 2) = fun r => ρ₀ * (r ^ 2 - r ^ 3 / R) by ext; ring, intervalIntegral.integral_const_mul, rad hR.ne']
    ring
  refine ⟨sinpol, by rw [m, (p3_5 hR _).1]; ring, m, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4]), ?_, ?_⟩
  · rw [polkrogla hR.le (p := fun r => r * (ρ₀ * (1 - r / R))) (q := sin) (w := cos) (fun u h => by rw [ro, Sf_kv, sqrt_sq h.le]; simp [Sf]; ring), integral_cos]; simp
  · rw [polkrogla hR.le (p := fun r => r * (ρ₀ * (1 - r / R))) (q := sin) (w := sin) (fun u h => by rw [ro, Sf_kv, sqrt_sq h.le]; simp [Sf]; ring), integral_sin]; simp

example := p3_9 one_pos 1

/-- Statični moment.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-10
besedilo: »Statični moment: $z = r\cos\vartheta$, torej $\iiint z\rho\, dV = \rho_0\int_0^{2\pi} d\varphi \int_0^{\pi/2}\cos\vartheta\sin\vartheta\, d\vartheta \int_0^R \left(r^3 - \frac{r^4}{R}\right) dr = \rho_0 \cdot 2\pi \cdot \frac{1}{2} \cdot \frac{R^4}{20} = \frac{\pi\rho_0 R^4}{20}$, ker je $\frac{R^4}{4} - \frac{R^4}{5} = \frac{R^4}{20}$.« -/
theorem p3_10 {R : ℝ} (hR : 0 < R) (ρ₀ : ℝ) : ∫ v in Pk R, v 2 * ro ρ₀ R v =
      ρ₀ * (∫ _φ in 0..2 * π, 1) * (∫ θ in 0..π / 2, cos θ * sin θ) * ∫ r in 0..R, (r ^ 3 - r ^ 4 / R) ∧
    ρ₀ * (∫ _φ in 0..2 * π, 1) * (∫ θ in 0..π / 2, cos θ * sin θ) * (∫ r in 0..R, (r ^ 3 - r ^ 4 / R)) = ρ₀ * (2 * π) * (1 / 2) * (R ^ 4 / 20) ∧
    ρ₀ * (2 * π) * (1 / 2) * (R ^ 4 / 20) = π * ρ₀ * R ^ 4 / 20 ∧ R ^ 4 / 4 - R ^ 4 / 5 = R ^ 4 / 20 := by
  refine ⟨?_, by rw [cs, rad3 hR.ne', konst, mul_one], by ring, by ring⟩
  rw [polkrogla hR.le (p := fun r => r * (ρ₀ * (1 - r / R))) (q := cos) (w := fun _ => 1) (fun u h => by rw [ro, Sf_kv, sqrt_sq h.le]; simp [Sf]; ring),
    show (fun r => r * (ρ₀ * (1 - r / R)) * r ^ 2) = fun r => ρ₀ * (r ^ 3 - r ^ 4 / R) by ext; ring, intervalIntegral.integral_const_mul]
  ring

example := p3_10 one_pos 1

/-- Težišče.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-11
besedilo: »$z_T = \frac{\pi\rho_0 R^4/20}{\pi\rho_0 R^3/6} = \frac{6R}{20} = 0{,}3R = 0{,}030\,\mathrm{m}$.« -/
theorem p3_11 {R ρ₀ : ℝ} (hR : 0 < R) (h : ρ₀ ≠ 0) : (∫ v in Pk R, v 2 * ro ρ₀ R v) / (∫ v in Pk R, ro ρ₀ R v) = (π * ρ₀ * R ^ 4 / 20) / (π * ρ₀ * R ^ 3 / 6) ∧
    (π * ρ₀ * R ^ 4 / 20) / (π * ρ₀ * R ^ 3 / 6) = 6 * R / 20 ∧ 6 * R / 20 = 0.3 * R ∧ (0.3 : ℝ) * 0.1 = 0.030 := by
  have a := p3_10 hR ρ₀
  refine ⟨by rw [a.1, a.2.1, a.2.2.1, (p3_9 hR _).2.2.1], ?_, by ring, by norm_num⟩
  have := pi_pos; field_simp

example := p3_11 one_pos one_ne_zero

/-- Homogena polkrogla.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-12
besedilo: »homogena polkrogla ima težišče pri $\frac{3R}{8} = 0{,}375R$; naša je gostejša pri središču, zato je težišče nižje.« -/
theorem p3_12 {R : ℝ} (hR : 0 < R) : (∫ v in Pk R, v 2) / (∫ _v in Pk R, 1) = 3 * R / 8 ∧ 3 * R / 8 = 0.375 * R ∧ 0.3 * R < 3 * R / 8 ∧
    ∀ ρ₀ : ℝ, 0 < ρ₀ → ro ρ₀ R 0 = ρ₀ ∧ ∀ v ∈ Kr R, ro ρ₀ R v ≤ ro ρ₀ R 0 := by
  refine ⟨?_, by ring, by linarith, fun ρ₀ h => ⟨by simp [ro], fun v _ => ?_⟩⟩
  · rw [polkrogla hR.le (p := fun r => r) (q := cos) (w := fun _ => 1) (fun u h => by simp [Sf]),
      polkrogla hR.le (g := fun _ => 1) (p := fun _ => 1) (q := fun _ => 1) (w := fun _ => 1) (fun u h => by norm_num), cs, konst]
    simp only [one_mul]
    rw [sinpol, pl 0 0 0 1 0 0 (fun r => by ring) rfl, pl 0 0 1 0 0 0 (fun r => by ring) rfl]
    have := pi_pos
    field_simp; ring
  · have : 0 ≤ √(v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2) / R := by positivity
    have e : ro ρ₀ R 0 = ρ₀ := by simp [ro]
    rw [e, ro]; nlinarith

example := (p3_12 one_pos).2.2.2 1 one_pos

/-- Odgovor.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#p3-13
besedilo: »Odgovor: masa krogle je $3{,}14\,\mathrm{kg}$, povprečna gostota $750\,\mathrm{kg/m^3}$; težišče zgornje polkrogle (masa $1{,}57\,\mathrm{kg}$) leži na osi $z$, $3{,}0\,\mathrm{cm}$ nad središčem.« -/
theorem p3_13 : |(∫ v in Kr 0.1, ro 3000 0.1 v) - 3.14| < 0.005 ∧ (∫ v in Kr 0.1, ro 3000 0.1 v) / volume.real (Kr 0.1) = 750 ∧
    |(∫ v in Pk 0.1, ro 3000 0.1 v) - 1.57| < 0.005 ∧ (∫ v in Pk 0.1, v 0 * ro 3000 0.1 v) / (∫ v in Pk 0.1, ro 3000 0.1 v) = 0 ∧
    (∫ v in Pk 0.1, v 1 * ro 3000 0.1 v) / (∫ v in Pk 0.1, ro 3000 0.1 v) = 0 ∧
    (∫ v in Pk 0.1, v 2 * ro 3000 0.1 v) / (∫ v in Pk 0.1, ro 3000 0.1 v) = 3.0 / 100 := by
  have h : (0 : ℝ) < 0.1 := by norm_num
  obtain ⟨-, -, a, b, c, d⟩ := p3_9 h 3000
  have e := p3_7.2.2.1 0.1 3000 h
  have f := p3_11 h (ρ₀ := 3000) (by norm_num)
  exact ⟨by rw [p3_6.1, p3_6.2.1]; exact p3_6.2.2, by rw [e.1, e.2]; norm_num, by rw [a]; exact b, c, d, by rw [f.1, f.2.1]; norm_num⟩

/-! ## Napake in povzetek -/

/-- Brez Jacobijeve determinante.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#napaka-brez-r
besedilo: »V polarnih koordinatah je $dA = r\, dr\, d\varphi$, ne $dr\, d\varphi$. Brez faktorja $r$ dobimo za ploščino kroga s polmerom $R$ napačno vrednost $2\pi R$ namesto $\pi R^2$.« -/
theorem napaka_brez_r {R : ℝ} (hR : 0 ≤ R) : volume.real {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2} = ∫ _φ in 0..2 * π, ∫ r in 0..R, r ∧
    ∫ _φ in 0..2 * π, ∫ r in 0..R, r = π * R ^ 2 ∧ ∫ _φ in 0..2 * π, ∫ _r in 0..R, (1 : ℝ) = 2 * π * R ∧ (0 < R → (2 * π * R = π * R ^ 2 ↔ R = 2)) := by
  refine ⟨?_, by rw [konst, pl 0 1 0 0 0 0 (fun r => by ring) rfl]; ring, by simp only [konst]; ring, fun h => ?_⟩
  · have := polarno hR (f := fun _ => 1) continuousOn_const
    simpa using this
  · constructor
    · intro e
      have : π * R * (R - 2) = 0 := by linear_combination -e
      have := (mul_eq_zero.1 this).resolve_left (by positivity)
      linarith
    · rintro rfl; ring

example := (napaka_brez_r zero_le_one).2.2.2 one_pos

/-- Kot ϑ do 2π.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#napaka-sferne
besedilo: »ker je $\sin\vartheta$ na $[\pi, 2\pi]$ negativen, se prispevka odštejeta: prostornina krogle bi prišla $0$.« -/
theorem napaka_sferne (R : ℝ) : (∀ θ ∈ Icc π (2 * π), sin θ ≤ 0) ∧ ∫ θ in π..2 * π, sin θ = -∫ θ in 0..π, sin θ ∧
    ∫ _φ in 0..2 * π, ∫ θ in 0..2 * π, ∫ r in 0..R, r ^ 2 * sin θ = 0 := by
  refine ⟨fun θ h => ?_, by rw [sinpi, integral_sin]; norm_num, by rw [tri R (2 * π) (fun r => r ^ 2) sin, integral_sin]; norm_num⟩
  have := sin_nonneg_of_nonneg_of_le_pi (x := θ - π) (by linarith [h.1]) (by linarith [h.2])
  rw [sin_sub_pi] at this
  linarith

example := (napaka_sferne 1).1 π ⟨le_rfl, by linarith [pi_pos]⟩

/-- Zrcaljenje obrne orientacijo; v izreku o zamenjavi je |J|.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#napaka-abs
besedilo: »Pri preslikavah, ki obrnejo orientacijo, je $J < 0$; v integral vstavimo $|J|$.« -/
theorem napaka_abs (f : ℝ × ℝ → ℝ) : !![(-1 : ℝ), 0; 0, 1].det < 0 ∧ ∫ p in Icc (-1 : ℝ) 0 ×ˢ Icc (0 : ℝ) 1, f p =
    ∫ p in Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, f (-p.1, p.2) * |!![(-1 : ℝ), 0; 0, 1].det| := by
  refine ⟨by rw [Matrix.det_fin_two_of]; norm_num, ?_⟩
  refine zamenjava (Φ := fun p => (-p.1, p.2)) (xu := fun _ => -1) (xv := fun _ => 0) (yu := fun _ => 0) (yv := fun _ => 1) (N := ∅)
    (measurableSet_Icc.prod measurableSet_Icc) MeasurableSet.empty (by simp) (fun p _ => ?_) (fun a _ b _ h => ?_) ?_ f
  · have : (L2 (-1) 0 0 1 : ℝ × ℝ → ℝ × ℝ) = fun p => (-p.1, p.2) := by ext p <;> simp [L2]
    rw [← this]; exact (L2 (-1) 0 0 1).hasFDerivWithinAt
  · simp only [Prod.mk.injEq, neg_inj] at h; exact Prod.ext h.1 h.2
  · ext p
    constructor
    · rintro ⟨q, ⟨⟨h1, h2⟩, h3⟩, rfl⟩; exact ⟨⟨by simpa using h2, by simpa using h1⟩, h3⟩
    · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨(-p.1, p.2), ⟨⟨by simpa using h2, by simp only; linarith⟩, h3⟩, by simp⟩

/-- Zamenjava spremenljivk v povzetku.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#povzetek-zamenjava
besedilo: »Zamenjava spremenljivk: $dx\, dy = |J|\, du\, dv$, $J = \frac{\partial(x, y)}{\partial(u, v)}$.« -/
theorem povzetek_zamenjava {x y xu xv yu yv : ℝ × ℝ → ℝ} {D' D : Set (ℝ × ℝ)} (hD' : MeasurableSet D')
    (hd : ∀ p ∈ D', HasFDerivWithinAt (fun p => (x p, y p)) (L2 (xu p) (xv p) (yu p) (yv p)) D' p) (hi : InjOn (fun p => (x p, y p)) D')
    (hs : (fun p => (x p, y p)) '' D' = D) (f : ℝ × ℝ → ℝ) : ∫ p in D, f p = ∫ p in D', f (x p, y p) * |!![xu p, xv p; yu p, yv p].det| :=
  zamenjava hD' MeasurableSet.empty (by simp) hd (hi.mono sdiff_subset) hs f

example := povzetek_zamenjava (x := fun p => p.1) (y := fun p => p.2) (xu := fun _ => 1) (xv := fun _ => 0) (yu := fun _ => 0) (yv := fun _ => 1)
  (D' := univ) (D := univ) MeasurableSet.univ (fun p _ => L2_id p _) (fun a _ b _ h => h) (by simp) (fun p => p.1)

/-- Vsi trije elementi (cilindrične: telo 0 ≤ z ≤ g(x, y) nad krogom).
trditev: UNI-ULFKKT-MAT/veckratni-integrali#povzetek-elementi
besedilo: »Polarne: $dA = r\, dr\, d\varphi$; cilindrične: $dV = r\, dr\, d\varphi\, dz$; sferne: $dV = r^2\sin\vartheta\, dr\, d\vartheta\, d\varphi$.« -/
theorem povzetek_elementi {R : ℝ} (hR : 0 ≤ R) {h : ℝ × ℝ → ℝ} (hh : Continuous h) (h0 : ∀ p : ℝ × ℝ, p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2 → 0 ≤ h p)
    {f : ℝ × ℝ → ℝ} {F : (ℝ × ℝ) × ℝ → ℝ} (hf : Continuous f) (hF : Continuous F) (g : (Fin 3 → ℝ) → ℝ) :
    ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}, f p = ∫ φ in 0..2 * π, ∫ r in 0..R, f (r * cos φ, r * sin φ) * r ∧
    ∫ p in {p : (ℝ × ℝ) × ℝ | p.1 ∈ {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2} ∧ 0 ≤ p.2 ∧ p.2 ≤ h p.1}, F p =
      ∫ φ in 0..2 * π, ∫ r in 0..R, (∫ z in 0..h (r * cos φ, r * sin φ), F ((r * cos φ, r * sin φ), z)) * r ∧
    ∫ v, g v = ∫ u in {u : Fin 3 → ℝ | 0 < u 0 ∧ (0 < u 1 ∧ u 1 < π) ∧ (0 < u 2 ∧ u 2 < 2 * π)}, g (Sf u) * (u 0 ^ 2 * sin (u 1)) := by
  refine ⟨polarno hR hf.continuousOn, cil hR hh h0 hF, ?_⟩
  have := sferno MeasurableSet.univ g
  simpa only [Measure.restrict_univ, Set.mem_univ, and_true] using this

example := povzetek_elementi zero_le_one (h := fun _ => 1) continuous_const (fun _ _ => zero_le_one) (f := fun _ => 1) (F := fun _ => 1) continuous_const
  continuous_const fun _ => 1

/-! ## Naloga 1 -/

/-- Trikotnik na oba načina.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n1-1
besedilo: »Območje je $\{0 \le y \le 1,\ y \le x \le 1\}$, to je trikotnik z oglišči $(0, 0)$, $(1, 0)$, $(1, 1)$; zapisan kot tip I: $\{0 \le x \le 1,\ 0 \le y \le x\}$.« -/
theorem n1_1 : {p : ℝ × ℝ | p.2 ∈ Icc 0 1 ∧ p.2 ≤ p.1 ∧ p.1 ≤ 1} = {p : ℝ × ℝ | p.1 ∈ Icc 0 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ p.1} ∧
    convexHull ℝ {((0 : ℝ), (0 : ℝ)), (1, 0), (1, 1)} = {p : ℝ × ℝ | p.1 ∈ Icc 0 1 ∧ 0 ≤ p.2 ∧ p.2 ≤ p.1} := by
  constructor
  · ext p; simp only [mem_ofPred_eq, mem_Icc]
    constructor
    · rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨⟨a.trans c, d⟩, a, c⟩
    · rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨⟨c, d.trans b⟩, d, b⟩
  · ext ⟨x, y⟩
    rw [convexHull_insert (by simp), convexHull_pair, convexJoin_singleton_left]
    simp only [mem_iUnion, mem_image, mem_ofPred_eq, mem_Icc, segment_eq_image, exists_prop, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul]
    constructor
    · rintro ⟨_, ⟨t, ⟨t0, t1⟩, rfl⟩, s, ⟨s0, s1⟩, e⟩
      have e1 := congrArg Prod.fst e
      have e2 := congrArg Prod.snd e
      simp at e1 e2
      have : 0 ≤ s * t := by positivity
      refine ⟨⟨by nlinarith, by nlinarith⟩, by nlinarith, by nlinarith⟩
    · rintro ⟨⟨a, b⟩, c, d⟩
      rcases a.eq_or_lt with rfl | a
      · exact ⟨_, ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩, 0, ⟨le_rfl, zero_le_one⟩, Prod.ext (by simp) (by simp; linarith)⟩
      · refine ⟨_, ⟨y / x, ⟨by positivity, (div_le_one a).2 d⟩, rfl⟩, x, ⟨a.le, b⟩, Prod.ext (by simp) (by simp; field_simp)⟩

/-- Integral x e^{x²}.
pomozno -/
theorem xe : ∫ x in (0 : ℝ)..1, x * exp (x ^ 2) = exp (1 ^ 2) / 2 - exp (0 ^ 2) / 2 :=
  nl (F := fun x => exp (x ^ 2) / 2) (fun x => (((hasDerivAt_pow 2 x).exp).div_const 2).congr_deriv (by simp; ring)) (by fun_prop) 0 1

/-- (e − 1)/2 ≈ 0,859.
pomozno -/
theorem e859 : |(exp 1 - 1) / 2 - 0.859| < 0.0005 := meja (by linarith [exp_one_gt_d9]) (by linarith [exp_one_lt_d9])

/-- Zamenjan vrstni red.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n1-2
besedilo: »$\int_0^1 \int_0^x e^{x^2}\, dy\, dx = \int_0^1 x e^{x^2}\, dx = \left[\frac{e^{x^2}}{2}\right]_0^1 = \frac{e - 1}{2} \approx 0{,}859$.« -/
theorem n1_2 : ∫ x in (0 : ℝ)..1, ∫ _y in (0 : ℝ)..x, exp (x ^ 2) = ∫ x in (0 : ℝ)..1, x * exp (x ^ 2) ∧
    ∫ x in (0 : ℝ)..1, x * exp (x ^ 2) = exp (1 ^ 2) / 2 - exp (0 ^ 2) / 2 ∧ exp (1 ^ 2) / 2 - exp (0 ^ 2) / 2 = (exp 1 - 1) / 2 ∧
    |(exp 1 - 1) / 2 - 0.859| < 0.0005 := ⟨by simp only [konst], xe, by norm_num; ring, e859⟩

/-- Projekcija telesa.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n1-3
besedilo: »Presek ploskev: $x^2 + y^2 = 2y$, torej $x^2 + (y - 1)^2 = 1$. Projekcija telesa na ravnino $xy$ je krog $D$ s središčem $(0, 1)$ in polmerom $1$; v njem je $2y \ge x^2 + y^2$, ravnina je zgoraj.« -/
theorem n1_3 : (∀ x y : ℝ, x ^ 2 + y ^ 2 = 2 * y ↔ x ^ 2 + (y - 1) ^ 2 = 1) ∧
    (fun p : (ℝ × ℝ) × ℝ => p.1) '' {p | p.1.1 ^ 2 + p.1.2 ^ 2 ≤ p.2 ∧ p.2 ≤ 2 * p.1.2} = {p : ℝ × ℝ | p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2} ∧
    ∀ x y : ℝ, x ^ 2 + (y - 1) ^ 2 ≤ 1 ^ 2 → x ^ 2 + y ^ 2 ≤ 2 * y := by
  refine ⟨fun x y => by constructor <;> intro h <;> linarith, ?_, fun x y h => by linarith⟩
  ext p
  constructor
  · rintro ⟨q, ⟨a, b⟩, rfl⟩
    simp only [mem_ofPred_eq]; linarith
  · intro h
    have h : p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2 := h
    exact ⟨(p, 2 * p.2), ⟨by simp only; linarith, le_rfl⟩, rfl⟩

example := n1_3.2.2 0 1 (by norm_num)

/-- Krog s središčem (0, 1) je kompakten in premik v izhodišče ohrani integral.
pomozno -/
theorem premik (f : ℝ × ℝ → ℝ) : ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2}, f p = ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2}, f (p.1, 1 + p.2) := by
  rw [← integral_indicator (isClosed_le (by fun_prop) (by fun_prop)).measurableSet, ← integral_indicator (krog_k 1).measurableSet,
    ← integral_add_right_eq_self _ ((0, 1) : ℝ × ℝ)]
  refine integral_congr_ae (Eventually.of_forall fun p => ?_)
  have e : p + (0, 1) = (p.1, 1 + p.2) := by ext <;> simp [add_comm]
  simp only [indicator, e, mem_ofPred_eq, add_sub_cancel_left]

/-- Kompaktnost.
pomozno -/
theorem krog1_k : IsCompact {p : ℝ × ℝ | p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2} := by
  have := (krog_k 1).image (f := fun p : ℝ × ℝ => (p.1, p.2 + 1)) (by fun_prop)
  convert this using 1
  ext p
  constructor
  · intro h; exact ⟨(p.1, p.2 - 1), h, by simp⟩
  · rintro ⟨q, h, rfl⟩; simpa using h

/-- Prostornina kot dvojni integral.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n1-4
besedilo: »$V = \iint_D \left(2y - x^2 - y^2\right) dA = \iint_D \left(1 - x^2 - (y - 1)^2\right) dA$.« -/
theorem n1_4 : volume.real {p : (ℝ × ℝ) × ℝ | p.1.1 ^ 2 + p.1.2 ^ 2 ≤ p.2 ∧ p.2 ≤ 2 * p.1.2} =
      ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2}, (2 * p.2 - p.1 ^ 2 - p.2 ^ 2) ∧
    ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2}, (2 * p.2 - p.1 ^ 2 - p.2 ^ 2) =
      ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2}, (1 - p.1 ^ 2 - (p.2 - 1) ^ 2) := by
  constructor
  · have := pas krog1_k (g₁ := fun p => p.1 ^ 2 + p.2 ^ 2) (g₂ := fun p => 2 * p.2) (by fun_prop) (by fun_prop)
      (fun p (hp : p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2) => by linarith) (f := fun _ => 1) continuousOn_const
    have s : {p : (ℝ × ℝ) × ℝ | p.1 ∈ {p : ℝ × ℝ | p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2} ∧ p.1.1 ^ 2 + p.1.2 ^ 2 ≤ p.2 ∧ p.2 ≤ 2 * p.1.2} =
        {p : (ℝ × ℝ) × ℝ | p.1.1 ^ 2 + p.1.2 ^ 2 ≤ p.2 ∧ p.2 ≤ 2 * p.1.2} := by
      ext p
      refine ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
      have := h.1.trans h.2
      simp only [mem_ofPred_eq]; linarith
    rw [s] at this
    simpa [sub_sub] using this
  · congr 1; ext p; ring

/-- Zamenjava spremenljivk.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n1-5
besedilo: »Zamenjava $x = r\cos\varphi$, $y = 1 + r\sin\varphi$ (premik in polarne koordinate), $|J| = r$, meje $0 \le r \le 1$, $0 \le \varphi \le 2\pi$; integrand postane $1 - r^2$.« -/
theorem n1_5 (f : ℝ × ℝ → ℝ) (hf : Continuous f) : ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + (p.2 - 1) ^ 2 ≤ 1 ^ 2}, f p =
      ∫ φ in 0..2 * π, ∫ r in (0 : ℝ)..1, f (r * cos φ, 1 + r * sin φ) * r ∧
    (∀ r φ : ℝ, 0 ≤ r → |!![cos φ, -r * sin φ; sin φ, r * cos φ].det| = r) ∧
    ∀ r φ : ℝ, 1 - (r * cos φ) ^ 2 - ((1 + r * sin φ) - 1) ^ 2 = 1 - r ^ 2 := by
  refine ⟨?_, fun r φ h => by rw [(polarne_j r φ).2.1, (polarne_j r φ).2.2, abs_of_nonneg h], fun r φ => by linear_combination -pk r φ⟩
  rw [premik, polarno zero_le_one (by fun_prop)]

example := (n1_5 (fun _ => 1) continuous_const).2.1 1 0 zero_le_one

/-- Prostornina.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n1-6
besedilo: »$V = \int_0^{2\pi}\int_0^1 (1 - r^2)\, r\, dr\, d\varphi = 2\pi\left(\frac{1}{2} - \frac{1}{4}\right) = \frac{\pi}{2} \approx 1{,}571$.« -/
theorem n1_6 : volume.real {p : (ℝ × ℝ) × ℝ | p.1.1 ^ 2 + p.1.2 ^ 2 ≤ p.2 ∧ p.2 ≤ 2 * p.1.2} = ∫ _φ in 0..2 * π, ∫ r in (0 : ℝ)..1, (1 - r ^ 2) * r ∧
    ∫ _φ in 0..2 * π, ∫ r in (0 : ℝ)..1, (1 - r ^ 2) * r = 2 * π * (1 / 2 - 1 / 4) ∧ 2 * π * (1 / 2 - 1 / 4) = π / 2 ∧ |π / 2 - 1.571| < 0.0005 := by
  refine ⟨?_, ?_, by ring, meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩
  · rw [n1_4.1, n1_4.2, (n1_5 _ (by fun_prop)).1]
    simp only [(n1_5 (fun _ => 1) continuous_const).2.2]
  · rw [konst, pl 0 1 0 (-1) 0 0 (fun r => by ring) rfl]; norm_num

/-- Odgovor.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n1-7
besedilo: »Odgovor: a) $\frac{e - 1}{2} \approx 0{,}859$; b) $V = \frac{\pi}{2} \approx 1{,}571$ (prostorninskih enot).« -/
theorem n1_7 : ∫ y in (0 : ℝ)..1, ∫ x in y..1, exp (x ^ 2) = (exp 1 - 1) / 2 ∧ |(exp 1 - 1) / 2 - 0.859| < 0.0005 ∧
    volume.real {p : (ℝ × ℝ) × ℝ | p.1.1 ^ 2 + p.1.2 ^ 2 ≤ p.2 ∧ p.2 ≤ 2 * p.1.2} = π / 2 ∧ |π / 2 - 1.571| < 0.0005 := by
  refine ⟨?_, e859, n1_6.1.trans (n1_6.2.1.trans n1_6.2.2.1), n1_6.2.2.2⟩
  have a := t2 zero_le_one (ψ₁ := fun y => y) (ψ₂ := fun _ => 1) (by fun_prop) (by fun_prop) (fun y hy => hy.2) (f := fun p => exp (p.1 ^ 2)) (by fun_prop)
  have b := t1 zero_le_one (φ₁ := fun _ => 0) (φ₂ := fun x => x) (by fun_prop) (by fun_prop) (fun y hy => hy.1) (f := fun p => exp (p.1 ^ 2)) (by fun_prop)
  rw [n1_1.1] at a
  exact a.symm.trans (b.trans (n1_2.1.trans (n1_2.2.1.trans n1_2.2.2.1)))

/-! ## Naloga 2 -/

/-- Izrek o zamenjavi (pogoj J ≠ 0 ni potreben, zveznost f tudi ne).
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n2-1
besedilo: »naj $\Phi\colon (u, v) \mapsto \big(x(u, v), y(u, v)\big)$ zvezno odvedljivo preslika $D'$ na $D$ in naj bo bijektivna ter $J = \frac{\partial(x, y)}{\partial(u, v)} \neq 0$ (oboje razen morda na množici ploščine $0$); $f$ naj bo zvezna na $D$. Potem je $\iint_D f\, dx\, dy = \iint_{D'} f\big(x(u, v), y(u, v)\big)\, |J|\, du\, dv$.« -/
theorem n2_1 {x y xu xv yu yv : ℝ × ℝ → ℝ} {D' D N : Set (ℝ × ℝ)} (hD' : MeasurableSet D') (hN : MeasurableSet N)
    (hN0 : volume N = 0) (hd : ∀ p ∈ D', HasFDerivWithinAt (fun p => (x p, y p)) (L2 (xu p) (xv p) (yu p) (yv p)) D' p)
    (hi : InjOn (fun p => (x p, y p)) (D' \ N)) (hs : (fun p => (x p, y p)) '' D' = D) (f : ℝ × ℝ → ℝ) :
    ∫ p in D, f p = ∫ p in D', f (x p, y p) * |!![xu p, xv p; yu p, yv p].det| := zamenjava hD' hN hN0 hd hi hs f

example := n2_1 (x := fun p => p.1) (y := fun p => p.2) (xu := fun _ => 1) (xv := fun _ => 0) (yu := fun _ => 0) (yv := fun _ => 1)
  (D' := univ) (D := univ) (N := ∅) MeasurableSet.univ MeasurableSet.empty (by simp) (fun p _ => L2_id p _) (fun a _ b _ h => h) (by simp) (fun p => p.1)

/-- Polarne koordinate: parcialni odvodi, determinanta in element ploščine.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n2-2
besedilo: »Polarne koordinate: $\frac{\partial x}{\partial r} = \cos\varphi$, $\frac{\partial x}{\partial \varphi} = -r\sin\varphi$, $\frac{\partial y}{\partial r} = \sin\varphi$, $\frac{\partial y}{\partial \varphi} = r\cos\varphi$; $J = r\cos^2\varphi + r\sin^2\varphi = r \ge 0$, zato $dA = r\, dr\, d\varphi$.« -/
theorem n2_2 (r φ : ℝ) (f : ℝ × ℝ → ℝ) : HasDerivAt (fun r => r * cos φ) (cos φ) r ∧ HasDerivAt (fun φ => r * cos φ) (-r * sin φ) φ ∧
    HasDerivAt (fun r => r * sin φ) (sin φ) r ∧ HasDerivAt (fun φ => r * sin φ) (r * cos φ) φ ∧
    !![cos φ, -r * sin φ; sin φ, r * cos φ].det = r * cos φ ^ 2 + r * sin φ ^ 2 ∧ r * cos φ ^ 2 + r * sin φ ^ 2 = r ∧
    ∫ p, f p = ∫ p in Ioi 0 ×ˢ Ioo (-π) π, f (p.1 * cos p.2, p.1 * sin p.2) * p.1 :=
  ⟨hasDerivAt_mul_const _, ((hasDerivAt_cos φ).const_mul r).congr_deriv (by ring), hasDerivAt_mul_const _, (hasDerivAt_sin φ).const_mul r,
    (polarne_j r φ).2.1, (polarne_j r φ).2.2, (polarne_element f).1⟩

/-- Zrcaljenje kroga.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n2-3
besedilo: »zamenjava $x = -u$, $y = v$ preslika $K$ samo nase in ima $J = \begin{vmatrix} -1 & 0 \\ 0 & 1 \end{vmatrix} = -1$, torej $|J| = 1$.« -/
theorem n2_3 : (fun p : ℝ × ℝ => (-p.1, p.2)) '' {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2} = {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2} ∧
    (∀ p : ℝ × ℝ, HasFDerivAt (fun p : ℝ × ℝ => (-p.1, p.2)) (L2 (-1) 0 0 1) p) ∧ !![(-1 : ℝ), 0; 0, 1].det = -1 ∧ |!![(-1 : ℝ), 0; 0, 1].det| = 1 := by
  have d : !![(-1 : ℝ), 0; 0, 1].det = -1 := by rw [Matrix.det_fin_two_of]; norm_num
  refine ⟨?_, fun p => ?_, d, by rw [d]; norm_num⟩
  · ext p
    constructor
    · rintro ⟨q, h, rfl⟩; simpa using h
    · intro h; exact ⟨(-p.1, p.2), by simpa using h, by simp⟩
  · have : (L2 (-1) 0 0 1 : ℝ × ℝ → ℝ × ℝ) = fun p => (-p.1, p.2) := by ext p <;> simp [L2]
    rw [← this]; exact (L2 (-1) 0 0 1).hasFDerivAt

/-- Lihost v x.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n2-4
besedilo: »Za $f(x, y) = x^3y^2 + \sin x$ velja $f(-u, v) = -u^3v^2 - \sin u = -f(u, v)$ (funkcija je liha v $x$).« -/
theorem n2_4 (f : ℝ → ℝ → ℝ) (hf : ∀ x y, f x y = x ^ 3 * y ^ 2 + sin x) (u v : ℝ) :
    f (-u) v = -u ^ 3 * v ^ 2 - sin u ∧ -u ^ 3 * v ^ 2 - sin u = -f u v := by
  rw [hf, hf, sin_neg]; exact ⟨by ring, by ring⟩

example := n2_4 (fun x y => x ^ 3 * y ^ 2 + sin x) (fun _ _ => rfl) 1 1

/-- Integral se pri zrcaljenju pomnoži z −1.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n2-5
besedilo: »Po izreku je $I = \iint_K f(-u, v)\, du\, dv = -I$, zato $2I = 0$.« -/
theorem n2_5 : ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2}, (p.1 ^ 3 * p.2 ^ 2 + sin p.1) =
      ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2}, ((-p.1) ^ 3 * p.2 ^ 2 + sin (-p.1)) ∧
    ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2}, ((-p.1) ^ 3 * p.2 ^ 2 + sin (-p.1)) = -∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2}, (p.1 ^ 3 * p.2 ^ 2 + sin p.1) ∧
    2 * ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2}, (p.1 ^ 3 * p.2 ^ 2 + sin p.1) = 0 := by
  have a := zamenjava (Φ := fun p => (-p.1, p.2)) (xu := fun _ => -1) (xv := fun _ => 0) (yu := fun _ => 0) (yv := fun _ => 1) (N := ∅)
    (krog_k 1).measurableSet MeasurableSet.empty (by simp) (fun p _ => (n2_3.2.1 p).hasFDerivWithinAt)
    (fun a _ b _ h => by simp only [Prod.mk.injEq, neg_inj] at h; exact Prod.ext h.1 h.2) n2_3.1 (fun p => p.1 ^ 3 * p.2 ^ 2 + sin p.1)
  simp only [n2_3.2.2.2, mul_one] at a
  have b : ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2}, ((-p.1) ^ 3 * p.2 ^ 2 + sin (-p.1)) =
      -∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2}, (p.1 ^ 3 * p.2 ^ 2 + sin p.1) := by
    rw [← integral_neg]; congr 1; ext p; rw [sin_neg]; ring
  exact ⟨a, b, by linarith⟩

/-- Odgovor.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#n2-6
besedilo: »integral je enak $0$, ker je območje simetrično glede na os $y$, integrand pa lih v $x$.« -/
theorem n2_6 : ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 1 ^ 2}, (p.1 ^ 3 * p.2 ^ 2 + sin p.1) = 0 ∧
    (∀ x y : ℝ, x ^ 2 + y ^ 2 ≤ 1 ^ 2 ↔ (-x) ^ 2 + y ^ 2 ≤ 1 ^ 2) ∧ ∀ x y : ℝ, (-x) ^ 3 * y ^ 2 + sin (-x) = -(x ^ 3 * y ^ 2 + sin x) :=
  ⟨by linarith [n2_5.2.2], fun x y => by rw [neg_sq], fun x y => by rw [sin_neg]; ring⟩

/-! ## Uporaba -/

/-- Rezanje v dveh smereh; S(x) je ploščina rezine.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#rezine
besedilo: »Pri fiksnem $x$ notranji integral $\int f(x, y)\, dy$ da ploščino rezine telesa (prečni prerez). Zunanji integral nato sešteje ploščine vseh rezin: $V = \int_a^b S(x)\, dx$. Če režemo v drugi smeri, dobimo isto prostornino.« -/
theorem rezine {f : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hf : ContinuousOn f (Icc a b ×ˢ Icc c d)) (h0 : ∀ p ∈ Icc a b ×ˢ Icc c d, 0 ≤ f p) :
    (∀ x ∈ Icc a b, volume.real {q : ℝ × ℝ | q.1 ∈ Icc c d ∧ 0 ≤ q.2 ∧ q.2 ≤ f (x, q.1)} = ∫ y in c..d, f (x, y)) ∧
    volume.real {p : (ℝ × ℝ) × ℝ | p.1 ∈ Icc a b ×ˢ Icc c d ∧ 0 ≤ p.2 ∧ p.2 ≤ f p.1} =
      ∫ x in a..b, volume.real {q : ℝ × ℝ | q.1 ∈ Icc c d ∧ 0 ≤ q.2 ∧ q.2 ≤ f (x, q.1)} ∧
    volume.real {p : (ℝ × ℝ) × ℝ | p.1 ∈ Icc a b ×ˢ Icc c d ∧ 0 ≤ p.2 ∧ p.2 ≤ f p.1} = ∫ y in c..d, ∫ x in a..b, f (x, y) := by
  have k : ∀ x ∈ Icc a b, volume.real {q : ℝ × ℝ | q.1 ∈ Icc c d ∧ 0 ≤ q.2 ∧ q.2 ≤ f (x, q.1)} = ∫ y in c..d, f (x, y) := fun x hx => by
    have := t1 hcd (φ₁ := fun _ => 0) (φ₂ := fun y => f (x, y)) continuousOn_const (hf.comp (by fun_prop) fun y hy => ⟨hx, hy⟩) (fun y hy => h0 _ ⟨hx, hy⟩)
      (f := fun _ => 1) continuousOn_const
    simpa using this
  refine ⟨k, ?_, (prostornina_graf hf h0).trans (fub hab hcd hf).2⟩
  rw [prostornina_graf hf h0, (fub hab hcd hf).1]
  exact intervalIntegral.integral_congr fun x hx => (k x (by rwa [uIcc_of_le hab] at hx)).symm

example := rezine (f := fun p => p.1 + p.2) zero_le_one zero_le_one (by fun_prop) fun p hp => add_nonneg hp.1.1 hp.2.1

/-- Množina snovi v valju s polmerom R in višino h.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#reaktor
besedilo: »koncentracija na sredini večja kot ob steni, na primer $c(r) = c_0\left(1 - \frac{r^2}{2R^2}\right)$. Množina snovi je $n = \int_0^h\int_0^{2\pi}\int_0^R c(r)\, r\, dr\, d\varphi\, dz = 2\pi h c_0\left(\frac{R^2}{2} - \frac{R^2}{8}\right) = \frac{3}{4}\pi R^2 h c_0$, torej $\frac{3}{4}$ vrednosti, ki bi jo dala konstantna koncentracija $c_0$.« -/
theorem reaktor {R h : ℝ} (hR : 0 < R) (hh : 0 ≤ h) (c₀ : ℝ) :
    ∫ p in {p : (ℝ × ℝ) × ℝ | p.1 ∈ {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2} ∧ 0 ≤ p.2 ∧ p.2 ≤ h}, c₀ * (1 - (p.1.1 ^ 2 + p.1.2 ^ 2) / (2 * R ^ 2)) =
      ∫ _z in 0..h, ∫ _φ in 0..2 * π, ∫ r in 0..R, c₀ * (1 - r ^ 2 / (2 * R ^ 2)) * r ∧
    ∫ _z in 0..h, ∫ _φ in 0..2 * π, ∫ r in 0..R, c₀ * (1 - r ^ 2 / (2 * R ^ 2)) * r = 2 * π * h * c₀ * (R ^ 2 / 2 - R ^ 2 / 8) ∧
    2 * π * h * c₀ * (R ^ 2 / 2 - R ^ 2 / 8) = 3 / 4 * π * R ^ 2 * h * c₀ ∧
    3 / 4 * π * R ^ 2 * h * c₀ = 3 / 4 * ∫ _p in {p : (ℝ × ℝ) × ℝ | p.1 ∈ {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2} ∧ 0 ≤ p.2 ∧ p.2 ≤ h}, c₀ ∧
    (0 < c₀ → c₀ * (1 - R ^ 2 / (2 * R ^ 2)) < c₀ * (1 - 0 ^ 2 / (2 * R ^ 2))) := by
  have hR' := hR.ne'
  have i : ∫ r in 0..R, c₀ * (1 - r ^ 2 / (2 * R ^ 2)) * r = c₀ * (R ^ 2 / 2 - R ^ 2 / 8) :=
    pl 0 c₀ 0 (-c₀ / (2 * R ^ 2)) 0 0 (fun r => by ring) (by field_simp; ring)
  have c1 := cil hR.le (g := fun _ => h) continuous_const (fun _ _ => hh) (f := fun p => c₀ * (1 - (p.1.1 ^ 2 + p.1.2 ^ 2) / (2 * R ^ 2))) (by fun_prop)
  have c2 := cil hR.le (g := fun _ => h) continuous_const (fun _ _ => hh) (f := fun _ => c₀) continuous_const
  have i' : ∫ r in 0..R, h * (c₀ * (1 - r ^ 2 / (2 * R ^ 2))) * r = h * (c₀ * (R ^ 2 / 2 - R ^ 2 / 8)) := by
    rw [← i, ← intervalIntegral.integral_const_mul]; exact intervalIntegral.integral_congr fun r _ => by ring
  have i2 : ∫ r in 0..R, h * c₀ * r = h * c₀ * (R ^ 2 / 2) := pl 0 (h * c₀) 0 0 0 0 (fun r => by ring) (by ring)
  simp only [pk, konst, i', i2] at c1 c2
  refine ⟨by rw [c1]; simp only [i, konst]; ring, by simp only [i, konst]; ring, by ring, by rw [c2]; ring, fun h0 => ?_⟩
  refine mul_lt_mul_of_pos_left ?_ h0
  have : R ^ 2 / (2 * R ^ 2) = 1 / 2 := by field_simp
  rw [this]; norm_num

example := (reaktor one_pos zero_le_one 1).2.2.2.2 one_pos

/-- Pretok v cevi.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#pretok
besedilo: »je hitrost v cevi parabolična, $v(r) = v_{\max}\left(1 - \frac{r^2}{R^2}\right)$. Prostorninski pretok je $\Phi_V = \int_0^{2\pi}\int_0^R v(r)\, r\, dr\, d\varphi = \frac{\pi R^2 v_{\max}}{2}$: povprečna hitrost je polovica največje.« -/
theorem pretok {R : ℝ} (hR : 0 < R) (v : ℝ) : ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}, v * (1 - (p.1 ^ 2 + p.2 ^ 2) / R ^ 2) =
      ∫ _φ in 0..2 * π, ∫ r in 0..R, v * (1 - r ^ 2 / R ^ 2) * r ∧ ∫ _φ in 0..2 * π, ∫ r in 0..R, v * (1 - r ^ 2 / R ^ 2) * r = π * R ^ 2 * v / 2 ∧
    (π * R ^ 2 * v / 2) / volume.real {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2} = v / 2 ∧
    (0 ≤ v → v * (1 - 0 ^ 2 / R ^ 2) = v ∧ ∀ r, v * (1 - r ^ 2 / R ^ 2) ≤ v) := by
  have hR' := hR.ne'
  have i : ∫ r in 0..R, v * (1 - r ^ 2 / R ^ 2) * r = v * R ^ 2 / 4 := pl 0 v 0 (-v / R ^ 2) 0 0 (fun r => by ring) (by field_simp; ring)
  refine ⟨?_, by rw [i, konst]; ring, ?_, fun h => ⟨by simp, fun r => ?_⟩⟩
  · rw [polarno hR.le (by fun_prop)]; simp only [pk]
  · rw [(napaka_brez_r hR.le).1, (napaka_brez_r hR.le).2.1]; have := pi_pos; field_simp
  · have : 0 ≤ r ^ 2 / R ^ 2 := by positivity
    nlinarith

example := (pretok one_pos 1).2.2.2 zero_le_one

/-! ## Korak za korakom -/

/-- ∫ e^{−r²} r.
pomozno -/
theorem er (R : ℝ) : ∫ r in 0..R, exp (-r ^ 2) * r = 1 / 2 * (1 - exp (-R ^ 2)) := by
  rw [nl (F := fun r => -exp (-r ^ 2) / 2) (fun x => (((hasDerivAt_pow 2 x).neg.exp).neg.div_const 2).congr_deriv (by simp; ring)) (by fun_prop)]
  simp; ring

/-- Integral po krogu s polmerom R.
pomozno -/
theorem gk {R : ℝ} (hR : 0 ≤ R) : ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}, exp (-(p.1 ^ 2 + p.2 ^ 2)) = π * (1 - exp (-R ^ 2)) := by
  rw [polarno hR (by fun_prop)]
  simp only [pk, er, konst]; ring

/-- Območje in meje.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#k-integral
besedilo: »**Integral:** $\int_0^{2\pi}\int_0^2 e^{-r^2}\, r\, dr\, d\varphi$« -/
theorem k_integral : ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 2 ^ 2}, exp (-(p.1 ^ 2 + p.2 ^ 2)) = ∫ _φ in 0..2 * π, ∫ r in (0 : ℝ)..2, exp (-r ^ 2) * r := by
  rw [polarno zero_le_two (by fun_prop)]; simp only [pk]

/-- Integrand v polarnih koordinatah.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#k-izbira
besedilo: »integrand je odvisen le od $x^2 + y^2 = r^2$« -/
theorem k_izbira (r φ : ℝ) : exp (-((r * cos φ) ^ 2 + (r * sin φ) ^ 2)) = exp (-r ^ 2) ∧ (r * cos φ) ^ 2 + (r * sin φ) ^ 2 = r ^ 2 := by rw [pk]; exact ⟨rfl, rfl⟩

/-- Meje: te vrednosti opišejo ravno krog.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#k-meje
besedilo: »$0 \le r \le 2$, $0 \le \varphi \le 2\pi$.« -/
theorem k_meje : (fun p : ℝ × ℝ => (p.1 * cos p.2, p.1 * sin p.2)) '' (Icc 0 2 ×ˢ Icc 0 (2 * π)) = {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 2 ^ 2} := by
  ext p
  constructor
  · rintro ⟨q, ⟨⟨a, b⟩, -⟩, rfl⟩
    simp only [mem_ofPred_eq, pk]; exact pow_le_pow_left₀ a b 2
  · intro h
    have h : p.1 ^ 2 + p.2 ^ 2 ≤ 2 ^ 2 := h
    obtain ⟨t, ht, a, b⟩ := kr_param p.1 p.2 √(p.1 ^ 2 + p.2 ^ 2) (sqrt_nonneg _) (sq_sqrt (by positivity))
    exact ⟨(√(p.1 ^ 2 + p.2 ^ 2), t), ⟨⟨sqrt_nonneg _, sqrt_le_iff.2 ⟨zero_le_two, h⟩⟩, ht⟩, Prod.ext a.symm b.symm⟩

/-- Substitucija.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#k-substitucija
besedilo: »$\int_0^2 e^{-r^2} r\, dr = \frac{1}{2}\int_0^4 e^{-t}\, dt = \frac{1}{2}(1 - e^{-4})$.« -/
theorem k_substitucija : ∫ r in (0 : ℝ)..2, exp (-r ^ 2) * r = 1 / 2 * ∫ t in (0 : ℝ)..4, exp (-t) ∧ 1 / 2 * ∫ t in (0 : ℝ)..4, exp (-t) = 1 / 2 * (1 - exp (-4)) := by
  have : ∫ t in (0 : ℝ)..4, exp (-t) = 1 - exp (-4) := by
    rw [nl (F := fun t => -exp (-t)) (fun x => ((hasDerivAt_neg x).exp.neg).congr_deriv (by ring)) (by fun_prop)]; simp; ring
  rw [this, er]; norm_num

/-- Kotni del.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#k-kotni
besedilo: »$\int_0^{2\pi} d\varphi = 2\pi$.« -/
theorem k_kotni : ∫ _φ in 0..2 * π, (1 : ℝ) = 2 * π := by rw [konst, mul_one]

/-- Rezultat.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#k-rezultat
besedilo: »**Rezultat:** $2\pi \cdot \frac{1}{2}(1 - e^{-4}) = \pi(1 - e^{-4}) = \pi \cdot 0{,}98168 = 3{,}084$.« -/
theorem k_rezultat : ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 2 ^ 2}, exp (-(p.1 ^ 2 + p.2 ^ 2)) = 2 * π * (1 / 2) * (1 - exp (-4)) ∧
    2 * π * (1 / 2) * (1 - exp (-4)) = π * (1 - exp (-4)) ∧ |(1 - exp (-4)) - 0.98168| < 0.000005 ∧ |π * (1 - exp (-4)) - 3.084| < 0.0005 := by
  have e : exp (-4) = exp (-1) ^ 4 := by rw [← exp_nat_mul]; norm_num
  have a := exp_neg_one_gt_d9
  have b := exp_neg_one_lt_d9
  have a' : 0.36787944 ^ 4 < exp (-4) := by rw [e]; exact pow_lt_pow_left₀ (by linarith) (by norm_num) (by norm_num)
  have b' : exp (-4) < 0.36787945 ^ 4 := by rw [e]; exact pow_lt_pow_left₀ (by linarith) (by positivity) (by norm_num)
  norm_num at a' b'
  have p1 := pi_gt_d4
  have p2 := pi_lt_d4
  exact ⟨by rw [gk zero_le_two, show (2 : ℝ) ^ 2 = 4 by norm_num]; ring, by ring, meja (by linarith) (by linarith), meja (by nlinarith) (by nlinarith)⟩

/-- Preizkus smisla.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#k-smisel
besedilo: »integrand je največ $1$, ploščina kroga je $4\pi \approx 12{,}6$« -/
theorem k_smisel : (∀ x y : ℝ, exp (-(x ^ 2 + y ^ 2)) ≤ 1) ∧ exp (-((0 : ℝ) ^ 2 + 0 ^ 2)) = 1 ∧ volume.real {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 2 ^ 2} = 4 * π ∧
    |4 * π - 12.6| < 0.05 :=
  ⟨fun x y => exp_le_one_iff.2 (by nlinarith [sq_nonneg x, sq_nonneg y]), by simp, by rw [(napaka_brez_r zero_le_two).1, (napaka_brez_r zero_le_two).2.1]; ring,
    meja (by linarith [pi_gt_d4]) (by linarith [pi_lt_d4])⟩

/-! ## Bolj natančno -/

/-- Fubinijev izrek z zvezno funkcijo F.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#natancno-fubini
besedilo: »Če je $f$ zvezna na $P = [a, b] \times [c, d]$, je funkcija $F(x) = \int_c^d f(x, y)\, dy$ zvezna in $\iint_P f\, dA = \int_a^b F(x)\, dx$.« -/
theorem natancno_fubini {f : ℝ × ℝ → ℝ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) (hf : ContinuousOn f (Icc a b ×ˢ Icc c d)) :
    ContinuousOn (fun x => ∫ y in c..d, f (x, y)) (Icc a b) ∧ ∫ p in Icc a b ×ˢ Icc c d, f p = ∫ x in a..b, ∫ y in c..d, f (x, y) := by
  refine ⟨?_, (fub hab hcd hf).1⟩
  have hg : Continuous fun p : ℝ × ℝ => f (projIcc a b hab p.1, projIcc c d hcd p.2) :=
    hf.comp_continuous (by fun_prop) fun p => ⟨(projIcc a b hab p.1).2, (projIcc c d hcd p.2).2⟩
  have := intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' (μ := volume)
    (f := fun x y => f (projIcc a b hab x, projIcc c d hcd y)) (by exact hg) c d
  refine this.continuousOn.congr fun x hx => intervalIntegral.integral_congr fun y hy => ?_
  rw [uIcc_of_le hcd] at hy
  simp only [projIcc_of_mem hab hx, projIcc_of_mem hcd hy]

example := natancno_fubini (f := fun p => p.1 * p.2) zero_le_one zero_le_two (by fun_prop)

/-- ∫ e^{−x²} = √π.
pomozno -/
theorem g1 : ∫ x : ℝ, exp (-x ^ 2) = √π := by simpa using integral_gaussian 1

/-- Gaussov integral v ravnini.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#gauss-ravnina
besedilo: »v limiti $R \to \infty$ vrednost $\iint_{\mathbb R^2} e^{-(x^2 + y^2)}\, dA = \pi$. Po Fubiniju je to $\left(\int_{-\infty}^\infty e^{-x^2}\, dx\right)^2$« -/
theorem gauss_ravnina : Tendsto (fun R : ℝ => ∫ p in {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ R ^ 2}, exp (-(p.1 ^ 2 + p.2 ^ 2))) atTop (𝓝 π) ∧
    ∫ p : ℝ × ℝ, exp (-(p.1 ^ 2 + p.2 ^ 2)) = π ∧ ∫ p : ℝ × ℝ, exp (-(p.1 ^ 2 + p.2 ^ 2)) = (∫ x : ℝ, exp (-x ^ 2)) ^ 2 := by
  have h : ∫ p : ℝ × ℝ, exp (-(p.1 ^ 2 + p.2 ^ 2)) = (∫ x : ℝ, exp (-x ^ 2)) ^ 2 := by
    rw [Measure.volume_eq_prod, sq, ← integral_prod_mul]
    congr 1; ext p; rw [← exp_add]; congr 1; ring
  refine ⟨?_, by rw [h, g1, sq_sqrt pi_pos.le], h⟩
  have t : Tendsto (fun R : ℝ => π * (1 - exp (-R ^ 2))) atTop (𝓝 (π * (1 - 0))) :=
    ((tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_pow_atTop two_ne_zero)).const_sub 1).const_mul π
  rw [sub_zero, mul_one] at t
  exact t.congr' ((eventually_ge_atTop 0).mono fun R hR => (gk hR).symm)

/-- Gaussov integral.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#gauss
besedilo: »$$\int_{-\infty}^{\infty} e^{-x^2}\, dx = \sqrt{\pi}.$$« -/
theorem gauss : ∫ x : ℝ, exp (-x ^ 2) = √π := g1

/-- Normirna konstanta normalne porazdelitve.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#normirna
besedilo: »Iz tega sledi normirna konstanta $\frac{1}{\sigma\sqrt{2\pi}}$ normalne porazdelitve.« -/
theorem normirna {σ : ℝ} (h : 0 < σ) (μ : ℝ) : ∫ x : ℝ, 1 / (σ * √(2 * π)) * exp (-(x - μ) ^ 2 / (2 * σ ^ 2)) = 1 := by
  have a := integral_gaussian (1 / (2 * σ ^ 2))
  rw [integral_const_mul, integral_sub_right_eq_self (fun x => exp (-x ^ 2 / (2 * σ ^ 2))) μ,
    show (fun x : ℝ => exp (-x ^ 2 / (2 * σ ^ 2))) = fun x => exp (-(1 / (2 * σ ^ 2)) * x ^ 2) by ext x; congr 1; ring, a,
    show π / (1 / (2 * σ ^ 2)) = (σ * √(2 * π)) ^ 2 by rw [mul_pow, sq_sqrt (by positivity)]; field_simp, sqrt_sq (by positivity)]
  have : 0 < √(2 * π) := sqrt_pos.2 (by positivity)
  field_simp

example := normirna one_pos 0

/-! ## Preveri se -/

/-- Integral produkta.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#kviz-1
besedilo: »Integrand je produkt, zato $\int_0^1 x\, dx \cdot \int_0^2 y\, dy = \frac{1}{2} \cdot 2 = 1$.« -/
theorem kviz_1 : ∫ x in (0 : ℝ)..1, ∫ y in (0 : ℝ)..2, x * y = (∫ x in (0 : ℝ)..1, x) * ∫ y in (0 : ℝ)..2, y ∧
    (∫ x in (0 : ℝ)..1, x) * (∫ y in (0 : ℝ)..2, y) = 1 / 2 * 2 ∧ (1 : ℝ) / 2 * 2 = 1 :=
  ⟨produkt (fun x => x) (fun y => y) 0 1 0 2, by rw [integral_id, integral_id]; norm_num, by norm_num⟩

/-- Jacobijeva determinanta.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#kviz-2
besedilo: »Jacobijeva determinanta polarnih koordinat je $\cos\varphi \cdot r\cos\varphi - (-r\sin\varphi)\sin\varphi = r$.« -/
theorem kviz_2 (r φ : ℝ) : !![cos φ, -r * sin φ; sin φ, r * cos φ].det = cos φ * (r * cos φ) - (-r * sin φ) * sin φ ∧
    cos φ * (r * cos φ) - (-r * sin φ) * sin φ = r := ⟨Matrix.det_fin_two_of _ _ _ _, by linear_combination r * sin_sq_add_cos_sq φ⟩

/-- Ploščina kroga.
trditev: UNI-ULFKKT-MAT/veckratni-integrali#kviz-3
besedilo: »$\int_0^{2\pi}\int_0^3 r\, dr\, d\varphi = 2\pi \cdot \frac{9}{2} = 9\pi$, kar je ploščina kroga s polmerom $3$. Rezultat $6\pi$ dobimo, če pozabimo na faktor $r$.« -/
theorem kviz_3 : ∫ _φ in 0..2 * π, ∫ r in (0 : ℝ)..3, r = 2 * π * (9 / 2) ∧ 2 * π * (9 / 2) = 9 * π ∧
    volume.real {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 ≤ 3 ^ 2} = 9 * π ∧ ∫ _φ in 0..2 * π, ∫ _r in (0 : ℝ)..3, (1 : ℝ) = 6 * π := by
  have h : (0 : ℝ) ≤ 3 := by norm_num
  exact ⟨by rw [(napaka_brez_r h).2.1]; ring, by ring, by rw [(napaka_brez_r h).1, (napaka_brez_r h).2.1]; ring, by rw [(napaka_brez_r h).2.2.1]; ring⟩

end Evklid.Lekcije.UNI_ULFKKT_MAT.VeckratniIntegrali
