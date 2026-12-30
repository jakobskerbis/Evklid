/-
vir: content/lessons/UNI-UMFNM-NVER/slucajni-vektorji.md
sha256: bc12c26b5f26cb4e1330660fbcd61eee2ec61b88336d876962bbb4cc58d10925
Model: P je verjetnostna mera, `Zvezna P (X, Y) f` pomeni, da ima par gostoto f (zakon para je mera z gostoto f), `Por` je končna tabela
različnih vrednosti z verjetnostmi in vsoto 1. `FF` in `F1` sta skupna in robna porazdelitvena funkcija, `fX`, `fY` robni gostoti (integrala
po drugi spremenljivki), `fpog` pogojna gostota, `Kov` kovariančna matrika, `rho` korelacijski koeficient, D = `Var`, K = `cov`. »X ima
disperzijo« je `MemLp X 2 P`. `Norm2` je dvorazsežno normalen vektor, podan z gostoto iz lekcije; da ga da linearna preslikava dveh
neodvisnih standardnih normalnih spremenljivk, je dokazano. Φ = `Fi` je porazdelitvena funkcija N(0, 1), meji zanjo prideta iz vrste za
e^(−u²/2). Poslani bit: osem trojic (bit, napaka, napaka) z verjetnostmi produkta. Merljivost funkcij g in h v izreku o razcepu ni
potrebna. Enote so izpuščene; približki imajo mejo polovice zadnjega mesta (0,954 ima mejo 0,001, ker je zadnja števka iz tabele).
Ni v Leanu: risbe in skici, analogija s sencama, uporaba v stroki (Kalmanov filter, glavne komponente, Bayesov klasifikator), gostota kot
mešani odvod F, optimalnost E(Y | X) med vsemi funkcijami, normalnost vektorja po obrnljivi linearni preslikavi v obliki gostote
(lekcija je ne dokazuje; dokazana je normalnost linearnih kombinacij), vprašanja in ponujeni odgovori kviza.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_UMFNM_NVER.SlucajniVektorji

open MeasureTheory ProbabilityTheory Set Filter Topology Matrix
open scoped ENNReal NNReal

/-! ## Pojmi in pomožni izreki -/
/-- Diskretna porazdelitev: X (tudi par ali trojica) zavzame različne vrednosti x_i z verjetnostmi p_i z vsoto 1. -/
structure Por {Ω : Type*} [MeasurableSpace Ω] {V ι : Type*} [MeasurableSpace V] [Fintype ι] (P : Measure Ω) (X : Ω → V) (x : ι → V) (p : ι → ℝ) : Prop where
  mera : IsProbabilityMeasure P
  merljiva : Measurable X
  razlicne : Function.Injective x
  verj : ∀ i, P.real {ω | X ω = x i} = p i
  vsota : ∑ i, p i = 1
/-- Zvezni vektor (ali zvezna spremenljivka) z gostoto f; pri paru je V = ℝ × ℝ. -/
structure Zvezna {Ω : Type*} [MeasurableSpace Ω] {V : Type*} [MeasureSpace V] (P : Measure Ω) (X : Ω → V) (f : V → ℝ) : Prop where
  mera : IsProbabilityMeasure P
  merljiva : Measurable X
  gostota : Measurable f
  nenegativna : ∀ x, 0 ≤ f x
  zakon : P.map X = volume.withDensity fun x => ENNReal.ofReal (f x)
/-- Skupna porazdelitvena funkcija F(x, y) = P(X ≤ x, Y ≤ y). -/
noncomputable def FF {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X Y : Ω → ℝ) (x y : ℝ) : ℝ := P.real {ω | X ω ≤ x ∧ Y ω ≤ y}
/-- Porazdelitvena funkcija ene spremenljivke. -/
noncomputable def F1 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X : Ω → ℝ) (x : ℝ) : ℝ := P.real {ω | X ω ≤ x}
/-- Robna gostota prve komponente. -/
noncomputable def fX (f : ℝ × ℝ → ℝ) (x : ℝ) : ℝ := ∫ y, f (x, y)
/-- Robna gostota druge komponente. -/
noncomputable def fY (f : ℝ × ℝ → ℝ) (y : ℝ) : ℝ := ∫ x, f (x, y)
/-- Pogojna gostota druge komponente pri dani prvi. -/
noncomputable def fpog (f : ℝ × ℝ → ℝ) (x y : ℝ) : ℝ := f (x, y) / fX f x
/-- Korelacijski koeficient. -/
noncomputable def rho {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X Y : Ω → ℝ) : ℝ := cov[X, Y; P] / (√(Var[X; P]) * √(Var[Y; P]))
/-- pomozno -/ theorem Por.skoraj {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V ι : Type*} [MeasurableSpace V] [MeasurableSingletonClass V] [Fintype ι] {X : Ω → V} {x : ι → V} {p : ι → ℝ} (h : Por P X x p) : ∀ᵐ ω ∂P, ∃ i, X ω = x i := by
  (have := h.mera; have hm : ∀ i, MeasurableSet {ω | X ω = x i} := fun i => h.merljiva (measurableSet_singleton _)); have hd : Pairwise (Function.onFun Disjoint fun i => {ω | X ω = x i}) := by intro i j hij; rw [Function.onFun, Set.disjoint_left]; intro ω h1 h2; exact hij (h.razlicne (h1.symm.trans h2))
  ((have h1 : P.real (⋃ i, {ω | X ω = x i}) = 1 := by rw [measureReal_iUnion_fintype hd hm, Finset.sum_congr rfl fun i _ => h.verj i, h.vsota]); have h2 : ∀ᵐ ω ∂P, ω ∈ ⋃ i, {ω | X ω = x i} := by have h3 := probReal_compl_eq_one_sub (μ := P) (MeasurableSet.iUnion hm); rw [h1, sub_self] at h3; exact mem_ae_iff.mpr ((measureReal_eq_zero_iff).mp h3)); filter_upwards [h2] with ω hω; exact Set.mem_iUnion.mp hω
/-- pomozno -/ theorem Por.ae {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V ι : Type*} [MeasurableSpace V] [MeasurableSingletonClass V] [Fintype ι] {X : Ω → V} {x : ι → V} {p : ι → ℝ} (h : Por P X x p) (g : V → ℝ) : (fun ω => g (X ω)) =ᵐ[P] fun ω => ∑ i, {ω | X ω = x i}.indicator (fun _ => g (x i)) ω := by
  filter_upwards [h.skoraj] with ω hω; obtain ⟨i, hi⟩ := hω; rw [Finset.sum_eq_single i]; (rw [Set.indicator_of_mem (show ω ∈ {ω | X ω = x i} from hi), hi]); (intro j _ hj; exact Set.indicator_of_notMem (fun h4 => hj (h.razlicne ((show X ω = x j from h4).symm.trans hi))) _); (intro h5; exact absurd (Finset.mem_univ i) h5)
/-- pomozno -/ theorem Por.L2 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V ι : Type*} [MeasurableSpace V] [MeasurableSingletonClass V] [Fintype ι] {X : Ω → V} {x : ι → V} {p : ι → ℝ} (h : Por P X x p) (g : V → ℝ) : MemLp (fun ω => g (X ω)) 2 P := by
  (have := h.mera; refine MemLp.ae_eq (h.ae g).symm (memLp_finsetSum _ fun i _ => ?_)); exact (memLp_const (g (x i))).indicator (show MeasurableSet {ω | X ω = x i} from h.merljiva (measurableSet_singleton _)).nullMeasurableSet
/-- pomozno -/ theorem Por.E {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V ι : Type*} [MeasurableSpace V] [MeasurableSingletonClass V] [Fintype ι] {X : Ω → V} {x : ι → V} {p : ι → ℝ} (h : Por P X x p) (g : V → ℝ) : ∫ ω, g (X ω) ∂P = ∑ i, g (x i) * p i := by
  ((have := h.mera; have hm : ∀ i, MeasurableSet {ω | X ω = x i} := fun i => h.merljiva (measurableSet_singleton _)); rw [integral_congr_ae (h.ae g), integral_finsetSum _ fun i _ => (integrable_const _).indicator (hm i)]); (refine Finset.sum_congr rfl fun i _ => ?_); rw [integral_indicator_const _ (hm i), h.verj i, smul_eq_mul, mul_comm]
/-- pomozno -/ theorem K_rac {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (h : MemLp X 2 P) (h' : MemLp Y 2 P) : cov[X, Y; P] = ∫ ω, X ω * Y ω ∂P - (∫ ω, X ω ∂P) * ∫ ω, Y ω ∂P := by rw [covariance_eq_sub h h']; rfl
/-- pomozno -/ theorem D_rac {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} [IsProbabilityMeasure P] (h : MemLp X 2 P) : Var[X; P] = ∫ ω, X ω ^ 2 ∂P - (∫ ω, X ω ∂P) ^ 2 := by rw [variance_eq_sub h]; rfl
/-- pomozno -/ theorem Por.ver {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V ι : Type*} [MeasurableSpace V] [MeasurableSingletonClass V] [Fintype ι] {X : Ω → V} {x : ι → V} {p : ι → ℝ} (h : Por P X x p) (Q : V → Prop) [DecidablePred Q] (hQ : MeasurableSet {v | Q v}) : P.real {ω | Q (X ω)} = ∑ i, if Q (x i) then p i else 0 := by
  (((have := h.mera; have h1 := h.E fun v => if Q v then 1 else 0); have h2 : (fun ω => if Q (X ω) then (1 : ℝ) else 0) = {ω | Q (X ω)}.indicator 1 := by ext ω; by_cases hq : Q (X ω) <;> simp [hq]); (rw [h2, integral_indicator_one (show MeasurableSet {ω | Q (X ω)} from h.merljiva hQ)] at h1); rw [h1]); exact Finset.sum_congr rfl fun i _ => by split_ifs <;> simp
/-- Mera na končni množici z verjetnostmi p_i, za zglede izpolnljivosti. -/
noncomputable def mD {ι : Type*} [Fintype ι] [MeasurableSpace ι] (p : ι → ℝ) : Measure ι := ∑ i, ENNReal.ofReal (p i) • Measure.dirac i
/-- pomozno -/ theorem zD {V ι : Type*} [MeasurableSpace V] [Fintype ι] [MeasurableSpace ι] [MeasurableSingletonClass ι] (x : ι → V) (p : ι → ℝ) (hx : Function.Injective x) (h0 : ∀ i, 0 ≤ p i) (h1 : ∑ i, p i = 1) : Por (mD p) x x p := by
  (have e : ∀ s : Set ι, mD p s = ∑ i, ENNReal.ofReal (p i) * s.indicator 1 i := by intro s; rw [mD, sum_apply]; exact Finset.sum_congr rfl fun i _ => by rw [smul_apply, Measure.dirac_apply, smul_eq_mul]); refine ⟨⟨?_⟩, measurable_of_finite _, hx, fun i => ?_, h1⟩
  · rw [e]; simp [← ENNReal.ofReal_sum_of_nonneg fun i _ => h0 i, h1]
  · rw [Measure.real, e, Finset.sum_eq_single i]
    (simp [h0 i]); (intro j _ hj; simp [hx.ne hj]); (intro h; exact absurd (Finset.mem_univ i) h)
/-- pomozno -/ theorem Zvezna.E {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V : Type*} [MeasureSpace V] {X : Ω → V} {f : V → ℝ} (h : Zvezna P X f) (g : V → ℝ) (hg : Measurable g) : ∫ ω, g (X ω) ∂P = ∫ x, g x * f x := by
  ((rw [← integral_map h.merljiva.aemeasurable hg.aestronglyMeasurable, h.zakon, integral_withDensity_eq_integral_toReal_smul h.gostota.ennreal_ofReal (by simp)]); refine integral_congr_ae (ae_of_all _ fun x => ?_)); simp only [ENNReal.toReal_ofReal (h.nenegativna x), smul_eq_mul, mul_comm]
/-- pomozno -/ theorem Zvezna.obstaja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V : Type*} [MeasureSpace V] {X : Ω → V} {f : V → ℝ} (h : Zvezna P X f) (g : V → ℝ) (hg : Measurable g) : Integrable (fun ω => g (X ω)) P ↔ Integrable fun x => g x * f x := by
  ((rw [← Function.comp_def, ← integrable_map_measure hg.aestronglyMeasurable h.merljiva.aemeasurable, h.zakon, integrable_withDensity_iff_integrable_smul' h.gostota.ennreal_ofReal (by simp)]); refine integrable_congr (ae_of_all _ fun x => ?_)); simp only [ENNReal.toReal_ofReal (h.nenegativna x), smul_eq_mul, mul_comm]
/-- pomozno -/ theorem Zvezna.int {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V : Type*} [MeasureSpace V] {X : Ω → V} {f : V → ℝ} (h : Zvezna P X f) : Integrable f := by have := h.mera; simpa using (h.obstaja (fun _ => 1) measurable_const).mp (integrable_const 1)
/-- pomozno -/ theorem Zvezna.ena {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V : Type*} [MeasureSpace V] {X : Ω → V} {f : V → ℝ} (h : Zvezna P X f) : ∫ x, f x = 1 := by have := h.mera; simpa using (h.E (fun _ => 1) measurable_const).symm
/-- pomozno -/ theorem Zvezna.L2 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V : Type*} [MeasureSpace V] {X : Ω → V} {f : V → ℝ} (h : Zvezna P X f) (g : V → ℝ) (hg : Measurable g) (hi : Integrable fun x => g x ^ 2 * f x) : MemLp (fun ω => g (X ω)) 2 P := (memLp_two_iff_integrable_sq (hg.comp h.merljiva).aestronglyMeasurable).mpr ((h.obstaja (fun x => g x ^ 2) (by fun_prop)).mpr hi)
/-- pomozno -/ theorem Zvezna.ver {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V : Type*} [MeasureSpace V] {X : Ω → V} {f : V → ℝ} (h : Zvezna P X f) (A : Set V) (hA : MeasurableSet A) : P.real {ω | X ω ∈ A} = ∫ x in A, f x := by
  rw [show {ω | X ω ∈ A} = X ⁻¹' A from rfl, Measure.real, ← Measure.map_apply h.merljiva hA, h.zakon, withDensity_apply _ hA, ← ofReal_integral_eq_lintegral_ofReal h.int.integrableOn (ae_of_all _ h.nenegativna), ENNReal.toReal_ofReal (integral_nonneg h.nenegativna)]
/-- pomozno -/ theorem zZ {V : Type*} [MeasureSpace V] (f : V → ℝ) (hm : Measurable f) (h0 : ∀ x, 0 ≤ f x) (h1 : ∫ x, f x = 1) : Zvezna (volume.withDensity fun x => ENNReal.ofReal (f x)) (fun x => x) f := by
  (refine ⟨⟨?_⟩, measurable_id, hm, h0, Measure.map_id⟩; have hi : Integrable f := by by_contra h; rw [integral_undef h] at h1; exact zero_ne_one h1); rw [withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ, ← ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ h0), h1, ENNReal.ofReal_one]
/-- pomozno -/ theorem Zvezna.obrni {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) : Zvezna P (fun ω => (Y ω, X ω)) fun z => f (z.2, z.1) := by
  ((refine ⟨h.mera, h.merljiva.snd.prodMk h.merljiva.fst, h.gostota.comp measurable_swap, fun _ => h.nenegativna _, ?_⟩); have h1 : (fun ω => (Y ω, X ω)) = Prod.swap ∘ fun ω => (X ω, Y ω) := rfl); (rw [h1, ← Measure.map_map measurable_swap h.merljiva, h.zakon]; refine Measure.ext fun s hs => ?_); rw [Measure.map_apply measurable_swap hs, withDensity_apply _ (measurable_swap hs), withDensity_apply _ hs]
  have h2 := (Measure.measurePreserving_swap (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))).setLIntegral_comp_preimage hs (h.gostota.comp measurable_swap).ennreal_ofReal; exact h2
/-- pomozno -/ theorem Zvezna.robna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) : Zvezna P X (fX f) := by
  (have hi : Integrable f (volume.prod volume) := h.int; have hm : Measurable (fX f) := (h.gostota.stronglyMeasurable.integral_prod_right' (ν := volume)).measurable; have h0 : ∀ x, 0 ≤ fX f x := fun x => integral_nonneg fun y => h.nenegativna _); refine ⟨h.mera, h.merljiva.fst, hm, h0, ?_⟩
  (refine Measure.ext fun s hs => ?_); rw [show X = Prod.fst ∘ fun ω => (X ω, Y ω) from rfl, ← Measure.map_map measurable_fst h.merljiva, h.zakon, Measure.map_apply measurable_fst hs, withDensity_apply _ (measurable_fst hs), withDensity_apply _ hs, show (Prod.fst ⁻¹' s : Set (ℝ × ℝ)) = s ×ˢ univ by ext; simp, Measure.volume_eq_prod, ← Measure.prod_restrict,
    lintegral_prod _ h.gostota.ennreal_ofReal.aemeasurable]
  refine lintegral_congr_ae (ae_restrict_of_ae ?_); filter_upwards [hi.prod_right_ae] with x hx; rw [Measure.restrict_univ, fX, ofReal_integral_eq_lintegral_ofReal hx (ae_of_all _ fun y => h.nenegativna _)]
/-- pomozno -/ theorem Zvezna.robnaY {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) : Zvezna P Y (fY f) := h.obrni.robna
/-- pomozno -/ theorem Zvezna.enolicna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {V : Type*} [MeasureSpace V] {X : Ω → V} {f g : V → ℝ} (h : Zvezna P X f) (h' : Zvezna P X g) : f =ᵐ[volume] g := by
  have h1 := h.zakon.symm.trans h'.zakon; rw [withDensity_eq_iff h.gostota.ennreal_ofReal.aemeasurable h'.gostota.ennreal_ofReal.aemeasurable h.int.lintegral_lt_top.ne] at h1; filter_upwards [h1] with x hx; exact (ENNReal.ofReal_eq_ofReal_iff (h.nenegativna x) (h'.nenegativna x)).mp hx
/-- pomozno -/ theorem fub (F : ℝ × ℝ → ℝ) (G : ℝ → ℝ) (hF : Measurable F) (h0 : ∀ z, 0 ≤ F z) (h1 : ∀ᵐ x, Integrable (fun y => F (x, y))) (h2 : ∀ᵐ x, ∫ y, F (x, y) = G x) (h3 : Integrable G) : Integrable F ∧ ∫ z, F z = ∫ x, G x := by
  (have hi : Integrable F (volume.prod volume) := by refine (integrable_prod_iff hF.aestronglyMeasurable).mpr ⟨h1, h3.congr ?_⟩; filter_upwards [h2] with x hx; rw [← hx]; exact integral_congr_ae (ae_of_all _ fun y => (Real.norm_of_nonneg (h0 _)).symm)); exact ⟨hi, (integral_prod _ hi).trans (integral_congr_ae h2)⟩
/-- pomozno -/ theorem hI (a b : ℝ) (hab : a ≤ b) (φ g G : ℝ → ℝ) (hφ : ∀ x, x ≠ b → φ x = if a < x ∧ x < b then g x else 0) (hG : ∀ x, HasDerivAt G (g x) x) (hg : Continuous g) : Integrable φ ∧ ∫ x, φ x = G b - G a := by
  have e : φ =ᵐ[volume] (Ioo a b).indicator g := by
    filter_upwards [compl_mem_ae_iff.mpr (measure_singleton (μ := volume) b)] with x hx; rw [hφ x hx]; by_cases h : a < x ∧ x < b; (rw [ite_eq_left h, Set.indicator_of_mem (show x ∈ Ioo a b from h)]); (rw [ite_eq_right h, Set.indicator_of_notMem (show x ∉ Ioo a b from h)])
  rw [integrable_congr e, integral_congr_ae e, integrable_indicator_iff measurableSet_Ioo, integral_indicator measurableSet_Ioo]; refine ⟨(hg.integrableOn_Icc (a := a) (b := b)).mono_set Ioo_subset_Icc_self, ?_⟩; rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hab]; exact intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hG x) (hg.intervalIntegrable _ _)
/-- pomozno -/ theorem hJ (a L : ℝ) (φ g G : ℝ → ℝ) (hφ : ∀ x, φ x = if a < x then g x else 0) (hG : ∀ x, HasDerivAt G (g x) x) (h0 : ∀ x, a < x → 0 ≤ g x) (hL : Tendsto G atTop (𝓝 L)) : Integrable φ ∧ ∫ x, φ x = L - G a := by
  have e : φ = (Ioi a).indicator g := by
    ext x; rw [hφ]; by_cases h : a < x; (rw [ite_eq_left h, Set.indicator_of_mem (show x ∈ Ioi a from h)]); (rw [ite_eq_right h, Set.indicator_of_notMem (show x ∉ Ioi a from h)])
  rw [e, integrable_indicator_iff measurableSet_Ioi, integral_indicator measurableSet_Ioi]; exact ⟨integrableOn_Ioi_deriv_of_nonneg' (fun x _ => hG x) h0 hL, integral_Ioi_of_hasDerivAt_of_nonneg' (fun x _ => hG x) h0 hL⟩

/-! ## Tabeli A in B, robne verjetnosti -/
/-- Pari vrednosti (0, 0), (0, 1), (1, 0), (1, 1). -/
noncomputable def v4 : Fin 2 × Fin 2 → ℝ × ℝ := fun i => (((i.1 : ℕ) : ℝ), ((i.2 : ℕ) : ℝ))
/-- Postavitev A. -/
noncomputable def tA : Fin 2 × Fin 2 → ℝ := fun i => (![![0.81, 0.09], ![0.09, 0.01]] : Fin 2 → Fin 2 → ℝ) i.1 i.2
/-- Postavitev B. -/
noncomputable def tB : Fin 2 × Fin 2 → ℝ := fun i => (![![0.88, 0.02], ![0.02, 0.08]] : Fin 2 → Fin 2 → ℝ) i.1 i.2
/-- pomozno -/ theorem v4_inj : Function.Injective v4 := fun a b h => by have h1 := congrArg Prod.fst h; have h2 := congrArg Prod.snd h; simp only [v4, Nat.cast_inj] at h1 h2; exact Prod.ext (Fin.ext h1) (Fin.ext h2)
/-- pomozno -/ theorem wA : Por (mD tA) (fun i => ((v4 i).1, (v4 i).2)) v4 tA := zD v4 tA v4_inj (fun i => by obtain ⟨i, j⟩ := i; fin_cases i <;> fin_cases j <;> norm_num [tA]) (by norm_num [Fintype.sum_prod_type, tA])
/-- pomozno -/ theorem wB : Por (mD tB) (fun i => ((v4 i).1, (v4 i).2)) v4 tB := zD v4 tB v4_inj (fun i => by obtain ⟨i, j⟩ := i; fin_cases i <;> fin_cases j <;> norm_num [tB]) (by norm_num [Fintype.sum_prod_type, tB])
/-- Diskretni spremenljivki (vrednosti v števnih množicah S in T) sta neodvisni natanko tedaj, ko je verjetnost vsakega para produkt robnih.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#neodvisni-tabela
besedilo: »**Izrek.** (a) Diskretni $X$ in $Y$ sta neodvisni natanko tedaj, ko je $p_{ij} = P(X = x_i)\,P(Y = y_j)$ za **vsak** par $i$, $j$.« -/
theorem neodv_disk {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : Measurable X) (hY : Measurable Y) (S T : Set ℝ) (hS : S.Countable) (hT : T.Countable) (hs : ∀ᵐ ω ∂P, X ω ∈ S) (ht : ∀ᵐ ω ∂P, Y ω ∈ T) : IndepFun X Y P ↔ ∀ x ∈ S, ∀ y ∈ T, P.real {ω | X ω = x ∧ Y ω = y} = P.real {ω | X ω = x} * P.real {ω | Y ω = y} := by
  constructor
  · intro h x _ y _; have h1 := (indepFun_iff_measure_inter_preimage_eq_mul.mp h) {x} {y} (measurableSet_singleton _) (measurableSet_singleton _); have h2 := congrArg ENNReal.toReal h1; rw [ENNReal.toReal_mul] at h2; exact h2
  · intro h
    classical
    obtain ⟨ω₀, h1, h2⟩ := (hs.and ht).exists; have := hS.to_subtype; have := hT.to_subtype
    let X' : Ω → S := fun ω => ⟨if X ω ∈ S then X ω else X ω₀, by split_ifs with h3; exacts [h3, h1]⟩
    let Y' : Ω → T := fun ω => ⟨if Y ω ∈ T then Y ω else Y ω₀, by split_ifs with h3; exacts [h3, h2]⟩
    (have mX : Measurable X' := (Measurable.ite (hX hS.measurableSet) hX measurable_const).subtype_mk; have mY : Measurable Y' := (Measurable.ite (hY hT.measurableSet) hY measurable_const).subtype_mk; have eX : (fun ω => (X' ω : ℝ)) =ᵐ[P] X := by filter_upwards [hs] with ω h3; simp only [X', ite_eq_left h3]); have eY : (fun ω => (Y' ω : ℝ)) =ᵐ[P] Y := by
      filter_upwards [ht] with ω h3; simp only [Y', ite_eq_left h3]
    have h4 : IndepFun X' Y' P := by
      (rw [indepFun_iff_map_prod_eq_prod_map_map mX.aemeasurable mY.aemeasurable]; refine Measure.ext_of_singleton fun a => ?_); rw [← Set.singleton_prod_singleton, Measure.prod_prod, Measure.map_apply mX (measurableSet_singleton _), Measure.map_apply mY (measurableSet_singleton _), Measure.map_apply (mX.prodMk mY) (by measurability)]
      (have h5 := h a.1 a.1.2 a.2 a.2.2; have e1 : P (X' ⁻¹' {a.1}) = P {ω | X ω = a.1} := by refine measure_congr ?_; filter_upwards [eX] with ω h6; change X' ω = a.1 ↔ X ω = a.1; rw [← h6, Subtype.ext_iff]); have e2 : P (Y' ⁻¹' {a.2}) = P {ω | Y ω = a.2} := by refine measure_congr ?_; filter_upwards [eY] with ω h6; change Y' ω = a.2 ↔ Y ω = a.2; rw [← h6, Subtype.ext_iff]
      ((have e3 : P ((fun ω => (X' ω, Y' ω)) ⁻¹' ({a.1} ×ˢ {a.2})) = P {ω | X ω = a.1 ∧ Y ω = a.2} := by refine measure_congr ?_; filter_upwards [eX, eY] with ω h6 h7; change (X' ω = a.1 ∧ Y' ω = a.2) ↔ (X ω = a.1 ∧ Y ω = a.2); rw [← h6, ← h7, Subtype.ext_iff, Subtype.ext_iff]); rw [e1, e2, e3, ← ENNReal.toReal_eq_toReal_iff' (by finiteness) (by finiteness), ENNReal.toReal_mul]); exact h5
    exact (h4.comp measurable_subtype_coe measurable_subtype_coe).congr eX eY
/-- pomozno -/ theorem par4 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (t : Fin 2 × Fin 2 → ℝ) (h : Por P (fun ω => (X ω, Y ω)) v4 t) : P.real {ω | X ω = 1} = t (1, 0) + t (1, 1) ∧ P.real {ω | X ω = 0} = t (0, 0) + t (0, 1) ∧ P.real {ω | Y ω = 1} = t (0, 1) + t (1, 1) ∧ P.real {ω | Y ω = 0} = t (0, 0) + t (1, 0) ∧ P.real {ω | X ω = 1 ∧ Y ω = 1} = t (1, 1) ∧ P.real {ω | X ω = 0 ∧ Y ω = 0} = t (0, 0) ∧
    P.real {ω | X ω = 1 ∧ Y ω = 0} = t (1, 0) ∧ P.real {ω | X ω = 0 ∧ Y ω = 1} = t (0, 1) := by
  classical
  ((have m1 : ∀ a : ℝ, MeasurableSet {v : ℝ × ℝ | v.1 = a} := fun a => measurable_fst (measurableSet_singleton a)); have m2 : ∀ a : ℝ, MeasurableSet {v : ℝ × ℝ | v.2 = a} := fun a => measurable_snd (measurableSet_singleton a)); refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  (refine (h.ver (fun v => v.1 = 1) (m1 1)).trans ?_; simp [Fintype.sum_prod_type, v4]); (refine (h.ver (fun v => v.1 = 0) (m1 0)).trans ?_; simp [Fintype.sum_prod_type, v4]); (refine (h.ver (fun v => v.2 = 1) (m2 1)).trans ?_; simp [Fintype.sum_prod_type, v4]); (refine (h.ver (fun v => v.2 = 0) (m2 0)).trans ?_; simp [Fintype.sum_prod_type, v4])
  (refine (h.ver (fun v => v.1 = 1 ∧ v.2 = 1) ((m1 1).inter (m2 1))).trans ?_; simp [Fintype.sum_prod_type, v4]); (refine (h.ver (fun v => v.1 = 0 ∧ v.2 = 0) ((m1 0).inter (m2 0))).trans ?_; simp [Fintype.sum_prod_type, v4]); (refine (h.ver (fun v => v.1 = 1 ∧ v.2 = 0) ((m1 1).inter (m2 0))).trans ?_; simp [Fintype.sum_prod_type, v4])
  · refine (h.ver (fun v => v.1 = 0 ∧ v.2 = 1) ((m1 0).inter (m2 1))).trans ?_; simp [Fintype.sum_prod_type, v4]
/-- pomozno -/ theorem par4_neodv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (t : Fin 2 × Fin 2 → ℝ) (h : Por P (fun ω => (X ω, Y ω)) v4 t) : IndepFun X Y P ↔ t (0, 0) * t (1, 1) = t (0, 1) * t (1, 0) := by
  (have := h.mera; obtain ⟨a, b, c, d, e, f, g, k⟩ := par4 t h; have hs := h.vsota; simp only [Fintype.sum_prod_type, Fin.sum_univ_two] at hs; have h1 : ∀ᵐ ω ∂P, X ω ∈ ({0, 1} : Set ℝ) := by filter_upwards [h.skoraj] with ω hω; obtain ⟨⟨i, j⟩, hi⟩ := hω; have h2 := congrArg Prod.fst hi; fin_cases i <;> simp [v4] at h2 <;> simp [h2]); have h2 : ∀ᵐ ω ∂P, Y ω ∈ ({0, 1} : Set ℝ) := by
    filter_upwards [h.skoraj] with ω hω; obtain ⟨⟨i, j⟩, hi⟩ := hω; have h2 := congrArg Prod.snd hi; fin_cases j <;> simp [v4] at h2 <;> simp [h2]
  (((rw [neodv_disk h.merljiva.fst h.merljiva.snd {0, 1} {0, 1} (by simp) (by simp) h1 h2]); simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq, a, b, c, d, e, f, g, k]); (have h3 : t (1, 1) = 1 - t (0, 0) - t (0, 1) - t (1, 0) := by linarith); rw [h3]); constructor
  (rintro ⟨⟨h4, -⟩, -⟩; linear_combination h4); (intro h4; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> [linear_combination h4; linear_combination -h4; linear_combination -h4; linear_combination h4])
/-- Postavitev A: strežnika sta neodvisna, vsak stoji 10 % časa.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#postavitev-a
besedilo: »V postavitvi A ima vsak strežnik svoje napajanje:« -/
theorem postavitev_A {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Por P (fun ω => (X ω, Y ω)) v4 tA) : IndepFun X Y P ∧ P.real {ω | X ω = 1} = 0.1 ∧ P.real {ω | Y ω = 1} = 0.1 ∧ P.real {ω | X ω = 1 ∧ Y ω = 1} = 0.01 := by obtain ⟨a, b, c, d, e, -⟩ := par4 _ h; refine ⟨(par4_neodv _ h).mpr (by norm_num [tA]), ?_, ?_, ?_⟩ <;> [rw [a]; rw [c]; rw [e]] <;> norm_num [tA]
example := postavitev_A wA
/-- Pričakovano število nedosegljivih strežnikov je v obeh postavitvah 0,2, disperziji pa sta 0,18 in 0,32; vsaj en izpad ima v B manjšo verjetnost (0,12 proti 0,19), dvojni večjo (0,08 proti 0,01).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#enako-povprecje
besedilo: »V obeh je enako, $0{,}1 + 0{,}1 = 0{,}2$, ker je pričakovana vrednost vsote vsota pričakovanih vrednosti ne glede na odvisnost. Razlikuje se disperzija: v B so izpadi redkejši, a pogosteje dvojni. Povprečje torej tveganja hkratnega izpada ne pokaže.« -/
theorem enako_povprecje {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} : (Por P (fun ω => (X ω, Y ω)) v4 tA → ∫ ω, (X ω + Y ω) ∂P = 0.2 ∧ Var[fun ω => X ω + Y ω; P] = 0.18 ∧ P.real {ω | 1 ≤ X ω + Y ω} = 0.19 ∧ P.real {ω | X ω = 1 ∧ Y ω = 1} = 0.01) ∧ (Por P (fun ω => (X ω, Y ω)) v4 tB → ∫ ω, (X ω + Y ω) ∂P = 0.2 ∧ Var[fun ω => X ω + Y ω; P] = 0.32 ∧
      P.real {ω | 1 ≤ X ω + Y ω} = 0.12 ∧ P.real {ω | X ω = 1 ∧ Y ω = 1} = 0.08) := by
  classical
  (have hm : MeasurableSet {v : ℝ × ℝ | 1 ≤ v.1 + v.2} := measurableSet_le measurable_const (by fun_prop)); constructor <;> intro h <;> have := h.mera <;> refine ⟨(h.E fun v => v.1 + v.2).trans ?_, (D_rac (h.L2 fun v => v.1 + v.2)).trans ?_, (h.ver (fun v => 1 ≤ v.1 + v.2) hm).trans ?_, (par4 _ h).2.2.2.2.1.trans ?_⟩
  (norm_num [Fintype.sum_prod_type, v4, tA]); (rw [h.E fun v => (v.1 + v.2) ^ 2, h.E fun v => v.1 + v.2]; norm_num [Fintype.sum_prod_type, v4, tA]); (norm_num [Fintype.sum_prod_type, v4, tA]); (norm_num [tA]); (norm_num [Fintype.sum_prod_type, v4, tB]); (rw [h.E fun v => (v.1 + v.2) ^ 2, h.E fun v => v.1 + v.2]; norm_num [Fintype.sum_prod_type, v4, tB]); (norm_num [Fintype.sum_prod_type, v4, tB])
  · norm_num [tB]
example := enako_povprecje.1 wA
example := enako_povprecje.2 wB
/-- Skupna porazdelitvena funkcija je verjetnost, da par pade v četrtino ravnine levo in pod točko (x, y).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#skupna-funkcija
besedilo: »$$F(x, y) = P(X \le x,\ Y \le y).$$« -/
theorem skupna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (hX : Measurable X) (hY : Measurable Y) (x y : ℝ) : FF P X Y x y = (P.map fun ω => (X ω, Y ω)).real (Iic x ×ˢ Iic y) := by rw [Measure.real, Measure.map_apply (hX.prodMk hY) (measurableSet_Iic.prod measurableSet_Iic)]; rfl
example := skupna (P := mD tA) (X := fun i => ((v4 i).1)) (Y := fun i => ((v4 i).2)) (measurable_of_finite _) (measurable_of_finite _) 0 1
/-- pomozno -/ theorem vrsta {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : Measurable X) (hY : Measurable Y) {n : ℕ} (y : Fin n → ℝ) (hy : Function.Injective y) (h : ∀ ω, Y ω ∈ range y) (A : Set ℝ) (hA : MeasurableSet A) : P.real {ω | X ω ∈ A} = ∑ j, P.real {ω | X ω ∈ A ∧ Y ω = y j} := by
  rw [← measureReal_iUnion_fintype]; (congr 1; ext ω; obtain ⟨j, hj⟩ := h ω; simp only [Set.mem_iUnion]; exact ⟨fun h1 => ⟨j, h1, hj.symm⟩, fun ⟨_, h1, _⟩ => h1⟩); (intro i j hij; exact Set.disjoint_left.mpr fun ω h1 h2 => hij (hy (h1.2.symm.trans h2.2))); (exact fun j => (hX hA).inter (hY (measurableSet_singleton _)))
/-- Verjetnosti v tabeli so nenegativne in njihova vsota je 1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#tabela-vsota
besedilo: »Števila so nenegativna, njihova vsota je $1$. Robni verjetnosti sta vsoti vrstice in stolpca:« -/
theorem tabela_vsota {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : Measurable X) (hY : Measurable Y) {m n : ℕ} (x : Fin m → ℝ) (y : Fin n → ℝ) (hx : Function.Injective x) (hy : Function.Injective y) (h : ∀ ω, X ω ∈ range x) (h' : ∀ ω, Y ω ∈ range y) : (∀ i j, 0 ≤ P.real {ω | X ω = x i ∧ Y ω = y j}) ∧ ∑ i, ∑ j, P.real {ω | X ω = x i ∧ Y ω = y j} = 1 := by
  ((refine ⟨fun _ _ => measureReal_nonneg, ?_⟩); have h1 := vrsta (P := P) (X := fun _ => 0) measurable_const hX x hx h univ .univ); simp only [Set.mem_univ, Set.ofPred_true, probReal_univ, true_and] at h1; rw [h1]; exact Finset.sum_congr rfl fun i _ => (vrsta hX hY y hy h' {x i} (measurableSet_singleton _)).symm
/-- Robna verjetnost je vsota vrstice.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#vsota-vrstice
besedilo: »$$P(X = x_i) = \sum_j p_{ij}$$« -/
theorem vsota_vrstice {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : Measurable X) (hY : Measurable Y) {n : ℕ} (y : Fin n → ℝ) (hy : Function.Injective y) (h' : ∀ ω, Y ω ∈ range y) (x : ℝ) : P.real {ω | X ω = x} = ∑ j, P.real {ω | X ω = x ∧ Y ω = y j} := vrsta hX hY y hy h' {x} (measurableSet_singleton _)
/-- Robna verjetnost je vsota stolpca.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#vsota-stolpca
besedilo: »$$P(Y = y_j) = \sum_i p_{ij}$$« -/
theorem vsota_stolpca {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : Measurable X) (hY : Measurable Y) {m : ℕ} (x : Fin m → ℝ) (hx : Function.Injective x) (h : ∀ ω, X ω ∈ range x) (y : ℝ) : P.real {ω | Y ω = y} = ∑ i, P.real {ω | X ω = x i ∧ Y ω = y} := by
  (rw [show {ω | Y ω = y} = {ω | Y ω ∈ ({y} : Set ℝ)} from rfl, vrsta hY hX x hx h {y} (measurableSet_singleton _)]); exact Finset.sum_congr rfl fun i _ => by congr 1; ext ω; exact and_comm
/-- Vrednosti 0 in 1. -/
noncomputable def v2 : Fin 2 → ℝ := fun i => ((i : ℕ) : ℝ)
/-- pomozno -/ theorem v2_inj : Function.Injective v2 := fun a b h => Fin.ext (by simpa [v2] using h)
/-- pomozno -/ theorem v4r : (∀ i, (v4 i).1 ∈ range v2) ∧ ∀ i, (v4 i).2 ∈ range v2 := ⟨fun i => ⟨i.1, rfl⟩, fun i => ⟨i.2, rfl⟩⟩
example := have := wB.mera; tabela_vsota (P := mD tB) (measurable_of_finite _) (measurable_of_finite _) v2 v2 v2_inj v2_inj v4r.1 v4r.2
example := have := wB.mera; vsota_vrstice (P := mD tB) (X := fun i => ((v4 i).1)) (measurable_of_finite _) (measurable_of_finite _) v2 v2_inj v4r.2 1
example := have := wB.mera; vsota_stolpca (P := mD tB) (Y := fun i => ((v4 i).2)) (measurable_of_finite _) (measurable_of_finite _) v2 v2_inj v4r.1 1
example := have := wA.mera; neodv_disk (P := mD tA) (X := fun i => ((v4 i).1)) (Y := fun i => ((v4 i).2)) (measurable_of_finite _) (measurable_of_finite _) (range v2) (range v2) (Set.countable_range _) (Set.countable_range _) (ae_of_all _ v4r.1) (ae_of_all _ v4r.2)
/-- pomozno -/ theorem pogojna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (A B : Set Ω) (hA : MeasurableSet A) : (P[|A]).real B = P.real (A ∩ B) / P.real A := by rw [Measure.real, cond_apply hA, ENNReal.toReal_mul, ENNReal.toReal_inv, div_eq_inv_mul]; rfl
/-- Pogojna verjetnost je verjetnost celice, deljena z vsoto vrstice.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#pogojna-verjetnost
besedilo: »$$P(Y = y_j \mid X = x_i) = \frac{p_{ij}}{P(X = x_i)}$$« -/
theorem pogojna_verjetnost {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (hX : Measurable X) (x y : ℝ) : (P[|{ω | X ω = x}]).real {ω | Y ω = y} = P.real {ω | X ω = x ∧ Y ω = y} / P.real {ω | X ω = x} := pogojna _ _ (hX (measurableSet_singleton _))
example := pogojna_verjetnost (P := mD tA) (X := fun i => ((v4 i).1)) (Y := fun i => ((v4 i).2)) (measurable_of_finite _) 1 1
/-- V postavitvi A izpad prvega strežnika o drugem ne pove ničesar, v B ga močno poveča.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#pogojni-izpad
besedilo: »V postavitvi A je $P(Y = 1 \mid X = 1) = 0{,}01/0{,}10 = 0{,}1$: izpad prvega strežnika o drugem ne pove ničesar. V B je $0{,}08/0{,}10 = 0{,}8$.« -/
theorem pogojni_izpad {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} : (Por P (fun ω => (X ω, Y ω)) v4 tA → (P[|{ω | X ω = 1}]).real {ω | Y ω = 1} = 0.01 / 0.10 ∧ (0.01 / 0.10 : ℝ) = 0.1 ∧ P.real {ω | Y ω = 1} = 0.1) ∧ (Por P (fun ω => (X ω, Y ω)) v4 tB → (P[|{ω | X ω = 1}]).real {ω | Y ω = 1} = 0.08 / 0.10 ∧ (0.08 / 0.10 : ℝ) = 0.8) := by
  (constructor <;> intro h <;> obtain ⟨a, b, c, d, e, -⟩ := par4 _ h <;> rw [pogojna_verjetnost h.merljiva.fst, a, e]); (rw [c]; norm_num [tA]); (norm_num [tB])
example := pogojni_izpad.1 wA
example := pogojni_izpad.2 wB
/-- Dvojni izpad pri skupnem napajanju ni produkt robnih verjetnosti: spremenljivki sta odvisni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#napaka-produkt
besedilo: »**Skupna porazdelitev kot produkt robnih.** Kdor zapiše $0{,}1 \cdot 0{,}1 = 0{,}01$ za hkratni izpad, je predpostavil neodvisnost. Pri skupnem napajanju je verjetnost $0{,}08$. Produkt smeš uporabiti šele, ko neodvisnost poznaš ali utemeljiš.« -/
theorem napaka_produkt {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Por P (fun ω => (X ω, Y ω)) v4 tB) : P.real {ω | X ω = 1} * P.real {ω | Y ω = 1} = 0.1 * 0.1 ∧ (0.1 * 0.1 : ℝ) = 0.01 ∧ P.real {ω | X ω = 1 ∧ Y ω = 1} = 0.08 ∧ ¬IndepFun X Y P := by obtain ⟨a, b, c, d, e, -⟩ := par4 _ h; rw [par4_neodv _ h, a, c, e]; norm_num [tB]
example := napaka_produkt wB

/-! ## Skupna gostota, robni in pogojna gostota, neodvisnost -/
/-- pomozno -/ theorem cetrt (x y : ℝ) : MeasurableSet (Iic x ×ˢ Iic y : Set (ℝ × ℝ)) := measurableSet_Iic.prod measurableSet_Iic
/-- pomozno -/ theorem produkt_int (g h : ℝ → ℝ) : ∫ z : ℝ × ℝ, g z.1 * h z.2 = (∫ x, g x) * ∫ y, h y := integral_prod_mul (μ := volume) (ν := volume) g h
/-- Enotski kvadrat z gostoto 1, za zglede izpolnljivosti. -/
noncomputable def fK (z : ℝ × ℝ) : ℝ := (Ioo (0 : ℝ) 1).indicator 1 z.1 * (Ioo (0 : ℝ) 1).indicator 1 z.2
/-- pomozno -/ theorem wK : Zvezna (volume.withDensity fun x => ENNReal.ofReal (fK x)) (fun z : ℝ × ℝ => (z.1, z.2)) fK := by
  (refine zZ fK ?_ (fun z => mul_nonneg (indicator_nonneg (by simp) _) (indicator_nonneg (by simp) _)) ?_); (exact ((measurable_one.indicator measurableSet_Ioo).comp measurable_fst).mul ((measurable_one.indicator measurableSet_Ioo).comp measurable_snd)); (unfold fK; rw [produkt_int, integral_indicator_one measurableSet_Ioo]; simp)
/-- Prostornina telesa med ravnino in ploskvijo nad območjem A je verjetnost območja A.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#prostornina
besedilo: »Verjetnost, da par pade v območje $A$, je prostornina pod ploskvijo $z = f(x, y)$ nad tem območjem:« -/
theorem prostornina {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (A : Set (ℝ × ℝ)) (hA : MeasurableSet A) : (volume (regionBetween (fun _ => 0) f A)).toReal = P.real {ω | (X ω, Y ω) ∈ A} := by
  (rw [h.ver A hA, Measure.volume_eq_prod, volume_regionBetween_eq_integral integrableOn_zero h.int.integrableOn hA fun _ _ => h.nenegativna _, ENNReal.toReal_ofReal (setIntegral_nonneg hA fun _ _ => by simpa using h.nenegativna _)]); simp
example := prostornina wK (Iic 0 ×ˢ Iic 0) (cetrt 0 0)
/-- Verjetnost območja je dvakratni integral skupne gostote čez to območje.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#dvojni-integral
besedilo: »$$P\big((X, Y) \in A\big) = \iint_A f(x, y)\,dx\,dy$$« -/
theorem dvojni {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (A : Set (ℝ × ℝ)) (hA : MeasurableSet A) : P.real {ω | (X ω, Y ω) ∈ A} = ∫ z in A, f z ∧ P.real {ω | (X ω, Y ω) ∈ A} = ∫ x, ∫ y, A.indicator f (x, y) := by refine ⟨h.ver A hA, ?_⟩; rw [h.ver A hA, ← integral_indicator hA]; exact integral_prod _ (h.int.indicator hA)
example := dvojni wK (Iic 0 ×ˢ Iic 0) (cetrt 0 0)
/-- Izrek o robnih gostotah: obe komponenti sta zvezni, gostoti sta integrala skupne gostote.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#robni-gostoti
besedilo: »**Izrek (robni gostoti).** Če ima $(X, Y)$ skupno gostoto $f$, sta tudi $X$ in $Y$ zvezni, z gostotama« -/
theorem robni {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) : Zvezna P X (fun x => ∫ y, f (x, y)) ∧ Zvezna P Y (fun y => ∫ x, f (x, y)) := ⟨h.robna, h.robnaY⟩
example := robni wK
/-- Vsaka gostota komponente X je skoraj povsod enaka integralu skupne gostote po y.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#robna-x
besedilo: »$$f_X(x) = \int_{-\infty}^{\infty} f(x, y)\,dy$$« -/
theorem robna_x {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (k : ℝ → ℝ) (hk : Zvezna P X k) : ∀ᵐ x, k x = ∫ y, f (x, y) := hk.enolicna h.robna
example := robna_x wK _ wK.robna
/-- Vsaka gostota komponente Y je skoraj povsod enaka integralu skupne gostote po x.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#robna-y
besedilo: »$$f_Y(y) = \int_{-\infty}^{\infty} f(x, y)\,dx$$« -/
theorem robna_y {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (k : ℝ → ℝ) (hk : Zvezna P Y k) : ∀ᵐ y, k y = ∫ x, f (x, y) := hk.enolicna h.robnaY
example := robna_y wK _ wK.robnaY
/-- Polravnina levo od x: verjetnost je dvakratni integral, notranji integral je gostota.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#robni-dokaz
besedilo: »Zato je $P(X \le x) = \int_{-\infty}^{x}\left(\int_{-\infty}^{\infty} f(u, y)\,dy\right)du$.« -/
theorem robni_dokaz {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (x : ℝ) : F1 P X x = ∫ u in Iic x, ∫ y, f (u, y) := h.robna.ver (Iic x) measurableSet_Iic
example := robni_dokaz wK 1
/-- Pogojni verjetnosti v vrstici imata vsoto 1, integral pogojne gostote je 1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#pogojna-definicija
besedilo: »**Definicija.** Če je $P(X = x_i) > 0$ oziroma $f_X(x) > 0$, sta **pogojna verjetnost** in **pogojna gostota**« -/
theorem pogojna_vsota : (∀ (n : ℕ) (p : Fin n → ℝ), 0 < ∑ j, p j → ∑ j, p j / ∑ k, p k = 1) ∧ ∀ (f : ℝ × ℝ → ℝ) (x : ℝ), 0 < fX f x → ∫ y, fpog f x y = 1 := by (refine ⟨fun n p h => by rw [← Finset.sum_div, div_self h.ne'], fun f x h => ?_⟩); unfold fpog; rw [integral_div]; exact div_self h.ne'
example := pogojna_vsota.1 2 ![0.02, 0.08] (by norm_num [Fin.sum_univ_two])
example := pogojna_vsota.2 fK 0.5 (by unfold fX fK; simp only []; rw [integral_const_mul, integral_indicator_one measurableSet_Ioo]; norm_num)
/-- pomozno -/ theorem fX_nic {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) : ∀ᵐ x, ∀ᵐ y, f (x, y) = fX f x * fpog f x y := by
  have hi : Integrable f (volume.prod volume) := h.int; filter_upwards [hi.prod_right_ae] with x hx; by_cases h0 : fX f x = 0
  · (have h1 := (integral_eq_zero_iff_of_nonneg (fun y => h.nenegativna (x, y)) hx).mp h0); filter_upwards [h1] with y hy
    rw [h0, zero_mul]; exact hy
  · exact ae_of_all _ fun y => (mul_div_cancel₀ _ h0).symm
/-- Pogojna gostota: verjetnost dogodka X ≤ a, Y ≤ b dobimo tako, da pogojno verjetnost Y ≤ b pri danem x seštejemo z utežjo f_X(x).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#pogojna-gostota
besedilo: »$$f_{Y\mid X}(y \mid x) = \frac{f(x, y)}{f_X(x)}$$« -/
theorem pogojna_gostota {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (a b : ℝ) : FF P X Y a b = ∫ x in Iic a, fX f x * ∫ y in Iic b, fpog f x y := by
  have h1 := h.ver (Iic a ×ˢ Iic b) (cetrt a b); refine h1.trans ?_; rw [Measure.volume_eq_prod, setIntegral_prod _ h.int.integrableOn]; refine integral_congr_ae (ae_restrict_of_ae ?_); filter_upwards [fX_nic h] with x hx; rw [← integral_const_mul]; exact integral_congr_ae (ae_restrict_of_ae hx)
example := pogojna_gostota wK 1 1
/-- Spremenljivki sta neodvisni natanko tedaj, ko je skupna porazdelitvena funkcija produkt porazdelitvenih funkcij komponent.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#neodvisnost
besedilo: »**Definicija.** $X$ in $Y$ sta **neodvisni**, če je $F(x, y) = F_X(x)\,F_Y(y)$ za vse $x$, $y$. Tu sta $F_X$ in $F_Y$ porazdelitveni funkciji komponent.« -/
theorem neodvisni_F {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : Measurable X) (hY : Measurable Y) : IndepFun X Y P ↔ ∀ x y, FF P X Y x y = F1 P X x * F1 P Y y := by
  constructor
  · intro h x y; have h1 := congrArg ENNReal.toReal ((indepFun_iff_measure_inter_preimage_eq_mul.mp h) (Iic x) (Iic y) measurableSet_Iic measurableSet_Iic); rw [ENNReal.toReal_mul] at h1; exact h1
  · (intro h; have e : ∀ Z : Ω → ℝ, MeasurableSpace.comap Z inferInstance = MeasurableSpace.generateFrom (preimage Z '' range Iic) := fun Z => by rw [← MeasurableSpace.comap_generateFrom, ← borel_eq_generateFrom_Iic, BorelSpace.measurable_eq (α := ℝ)]); have p : ∀ Z : Ω → ℝ, IsPiSystem (preimage Z '' range Iic) := fun Z => by have := isPiSystem_Iic (α := ℝ) |>.comap Z; exact this
    (refine (IndepFun_iff_Indep _ _ _).mpr (IndepSets.indep hX.comap_le hY.comap_le (p X) (p Y) (e X) (e Y) ?_); rw [IndepSets_iff]; rintro _ _ ⟨_, ⟨x, rfl⟩, rfl⟩ ⟨_, ⟨y, rfl⟩, rfl⟩; have h1 := h x y; rw [FF, F1, F1, Measure.real, Measure.real, Measure.real, ← ENNReal.toReal_mul, ENNReal.toReal_eq_toReal_iff' (by finiteness) (by finiteness)] at h1); exact h1
example := have := wK.mera; neodvisni_F (P := volume.withDensity fun x => ENNReal.ofReal (fK x)) measurable_fst measurable_snd
/-- Zvezni spremenljivki s skupno gostoto sta neodvisni natanko tedaj, ko je skupna gostota skoraj povsod (razen morda na množici s ploščino 0) produkt robnih.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#neodvisnost-gostota
besedilo: »$$f(x, y) = f_X(x)\,f_Y(y)$$« -/
theorem neodv_gost {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) : IndepFun X Y P ↔ ∀ᵐ z : ℝ × ℝ, f z = fX f z.1 * fY f z.2 := by
  have := h.mera; have hx := h.robna; have hy := h.robnaY; rw [indepFun_iff_map_prod_eq_prod_map_map h.merljiva.fst.aemeasurable h.merljiva.snd.aemeasurable, h.zakon, hx.zakon, hy.zakon, prod_withDensity hx.gostota.ennreal_ofReal hy.gostota.ennreal_ofReal, ← Measure.volume_eq_prod]; have m : Measurable fun z : ℝ × ℝ => ENNReal.ofReal (fX f z.1) * ENNReal.ofReal (fY f z.2) :=
    (hx.gostota.comp measurable_fst).ennreal_ofReal.mul (hy.gostota.comp measurable_snd).ennreal_ofReal
  ((rw [withDensity_eq_iff h.gostota.ennreal_ofReal.aemeasurable m.aemeasurable h.int.lintegral_lt_top.ne]; refine Filter.eventually_congr (ae_of_all _ fun z => ?_)); beta_reduce); rw [← ENNReal.ofReal_mul (hx.nenegativna _), ENNReal.ofReal_eq_ofReal_iff (h.nenegativna z) (mul_nonneg (hx.nenegativna _) (hy.nenegativna _))]
example := neodv_gost wK
/-- Če je gostota produkt robnih, integral čez četrtino ravnine razpade na produkt porazdelitvenih funkcij.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#neodvisnost-dokaz
besedilo: »Če enakost velja, integral po $(-\infty, x] \times (-\infty, y]$ razpade na produkt $F_X(x)\,F_Y(y)$.« -/
theorem neodv_dokaz {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (hf : ∀ᵐ z : ℝ × ℝ, f z = fX f z.1 * fY f z.2) (x y : ℝ) : FF P X Y x y = ∫ z in Iic x ×ˢ Iic y, fX f z.1 * fY f z.2 ∧ FF P X Y x y = F1 P X x * F1 P Y y := by
  have := h.mera; refine ⟨(h.ver _ (cetrt x y)).trans (integral_congr_ae (ae_restrict_of_ae hf)), ?_⟩; exact (neodvisni_F h.merljiva.fst h.merljiva.snd).mp ((neodv_gost h).mpr hf) x y
/-- Dokaz izreka o razcepu: c₁c₂ = 1, robni gostoti sta c₂g in c₁h, njun produkt je f.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#razcep-dokaz
besedilo: »**Dokaz.** Naj bo $c_1 = \int g(x)\,dx$ in $c_2 = \int h(y)\,dy$. Ker je integral gostote $1$, je $c_1c_2 = 1$. Robni gostoti sta $f_X = c_2\,g$ in $f_Y = c_1\,h$. Njun produkt je $c_1c_2\,g\,h = f$. ∎« -/
theorem razcep_dokaz {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (g k : ℝ → ℝ) (hf : ∀ x y, f (x, y) = g x * k y) : (∫ x, g x) * (∫ y, k y) = 1 ∧ (∀ x, fX f x = (∫ y, k y) * g x) ∧ (∀ y, fY f y = (∫ x, g x) * k y) ∧ ∀ x y, fX f x * fY f y = f (x, y) := by
  (have h1 : (∫ x, g x) * (∫ y, k y) = 1 := by rw [← produkt_int, ← h.ena]; exact integral_congr_ae (ae_of_all _ fun z => (hf z.1 z.2).symm)); have h2 : ∀ x, fX f x = (∫ y, k y) * g x := fun x => by simp only [fX, hf]; rw [integral_const_mul, mul_comm]
  (have h3 : ∀ y, fY f y = (∫ x, g x) * k y := fun y => by simp only [fY, hf]; rw [integral_mul_const]); exact ⟨h1, h2, h3, fun x y => by rw [h2, h3, hf]; linear_combination g x * k y * h1⟩
example := razcep_dokaz wK _ _ fun _ _ => rfl
/-- Izrek o razcepu: gostota, ki je na vsej ravnini produkt funkcije x in funkcije y, pomeni neodvisnost.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#razcep
besedilo: »**Izrek (razcep).** Če je $f(x, y) = g(x)\,h(y)$ za **vse** $(x, y) \in \mathbb{R}^2$, kjer sta $g, h \ge 0$, sta $X$ in $Y$ neodvisni.« -/
theorem razcep {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (g k : ℝ → ℝ) (hf : ∀ x y, f (x, y) = g x * k y) : IndepFun X Y P := (neodv_gost h).mpr (ae_of_all _ fun z => ((razcep_dokaz h g k hf).2.2.2 z.1 z.2).symm)
example := razcep wK _ _ fun _ _ => rfl
example := neodv_dokaz wK ((neodv_gost wK).mp (razcep wK _ _ fun _ _ => rfl)) 1 1
/-- Študentski dokaz izreka o razcepu, tudi če razcep velja le do množice s ploščino 0.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga2-izrek
besedilo: »a) Izrek: če obstajata $g, h \ge 0$, da je $f(x, y) = g(x)h(y)$ za vse $(x, y) \in \mathbb{R}^2$ (do množice s ploščino $0$), sta $X$ in $Y$ neodvisni.« -/
theorem razcep_sp {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (g k : ℝ → ℝ) (hg : Measurable g) (hk : Measurable k) (g0 : ∀ x, 0 ≤ g x) (k0 : ∀ y, 0 ≤ k y) (hf : ∀ᵐ z : ℝ × ℝ, f z = g z.1 * k z.2) : IndepFun X Y P := by
  (have h' : Zvezna P (fun ω => (X ω, Y ω)) fun z => g z.1 * k z.2 := ⟨h.mera, h.merljiva, (hg.comp measurable_fst).mul (hk.comp measurable_snd), fun z => mul_nonneg (g0 _) (k0 _), h.zakon.trans (withDensity_congr_ae (by filter_upwards [hf] with z hz; rw [hz]))⟩); exact razcep h' g k fun _ _ => rfl
example := razcep_sp wK ((Ioo (0 : ℝ) 1).indicator 1) ((Ioo (0 : ℝ) 1).indicator 1) (measurable_one.indicator measurableSet_Ioo) (measurable_one.indicator measurableSet_Ioo) (indicator_nonneg (by simp)) (indicator_nonneg (by simp)) (ae_of_all _ fun _ => rfl)
/-- Sklep dokaza v študentski rešitvi: porazdelitvena funkcija razpade na produkt.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga2-dokaz
besedilo: »Dokaz: $c_1 = \int g$, $c_2 = \int h$. Iz $\iint f = 1$ sledi $c_1c_2 = 1$. Robni gostoti sta $f_X = c_2g$, $f_Y = c_1h$, zato je $f_Xf_Y = c_1c_2\,gh = f$. Integracija po $(-\infty, x] \times (-\infty, y]$ da $F(x, y) = F_X(x)F_Y(y)$.« -/
theorem naloga2_dokaz {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (g k : ℝ → ℝ) (hf : ∀ x y, f (x, y) = g x * k y) : (∫ x, g x) * (∫ y, k y) = 1 ∧ (∀ x y, fX f x * fY f y = f (x, y)) ∧ ∀ x y, FF P X Y x y = F1 P X x * F1 P Y y := by
  have := h.mera; exact ⟨(razcep_dokaz h g k hf).1, (razcep_dokaz h g k hf).2.2.2, (neodvisni_F h.merljiva.fst h.merljiva.snd).mp (razcep h g k hf)⟩
example := naloga2_dokaz wK _ _ fun _ _ => rfl
/-- pomozno -/ theorem odvisni {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (U : Set (ℝ × ℝ)) (hU : IsOpen U) (hn : U.Nonempty) (h0 : ∀ z ∈ U, f z = 0 ∧ 0 < fX f z.1 * fY f z.2) : ¬IndepFun X Y P := by
  (intro hi; have h1 := (neodv_gost h).mp hi; have h2 : volume U = 0 := measure_mono_null (fun z hz => by have h3 := h0 z hz; change ¬ (f z = fX f z.1 * fY f z.2); rw [h3.1]; exact h3.2.ne) (ae_iff.mp h1)); exact (hU.measure_pos volume hn).ne' h2
/-- Povzetek: robna gostota je integral skupne po drugi spremenljivki in je res gostota (integral 1).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#povzetek-robna
besedilo: »$$f_X(x) = \int_{-\infty}^{\infty} f(x, y)\,dy$$« -/
theorem povzetek_robna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) : Zvezna P X (fun x => ∫ y, f (x, y)) ∧ ∫ x, ∫ y, f (x, y) = 1 := ⟨h.robna, h.robna.ena⟩
example := povzetek_robna wK
/-- Povzetek: pogojna gostota je prerez, deljen z robno gostoto; skupno gostoto dobimo nazaj z množenjem.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#povzetek-pogojna
besedilo: »$$f_{Y\mid X}(y \mid x) = \frac{f(x, y)}{f_X(x)}$$« -/
theorem povzetek_pogojna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) : ∀ᵐ x, ∀ᵐ y, f (x, y) = fX f x * (f (x, y) / fX f x) := fX_nic h
example := povzetek_pogojna wK
/-- Verjetnost pravokotnika iz skupne porazdelitvene funkcije.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#pravokotnik
besedilo: »Za $a < b$ in $c < d$ je $P(a < X \le b,\ c < Y \le d)$ enako« -/
theorem pravokotnik {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : Measurable X) (hY : Measurable Y) (a b c d : ℝ) (hab : a < b) (hcd : c < d) : P.real {ω | (a < X ω ∧ X ω ≤ b) ∧ c < Y ω ∧ Y ω ≤ d} = FF P X Y b d - FF P X Y a d - FF P X Y b c + FF P X Y a c := by
  (have m : ∀ x y, MeasurableSet {ω | X ω ≤ x ∧ Y ω ≤ y} := fun x y => (hX measurableSet_Iic).inter (hY measurableSet_Iic)); have h1 : ∀ y, P.real ({ω | X ω ≤ b ∧ Y ω ≤ y} \ {ω | X ω ≤ a ∧ Y ω ≤ y}) = FF P X Y b y - FF P X Y a y := fun y => measureReal_sdiff (fun ω h => ⟨h.1.trans hab.le, h.2⟩) (m a y)
  (have h2 := measureReal_sdiff (μ := P) (s₁ := {ω | X ω ≤ b ∧ Y ω ≤ d} \ {ω | X ω ≤ a ∧ Y ω ≤ d}) (s₂ := {ω | X ω ≤ b ∧ Y ω ≤ c} \ {ω | X ω ≤ a ∧ Y ω ≤ c}) (fun ω h => ⟨⟨h.1.1, h.1.2.trans hcd.le⟩, fun h' => h.2 ⟨h'.1, h.1.2⟩⟩) ((m b c).diff (m a c))); rw [h1, h1] at h2
  rw [show {ω | (a < X ω ∧ X ω ≤ b) ∧ c < Y ω ∧ Y ω ≤ d} = ({ω | X ω ≤ b ∧ Y ω ≤ d} \ {ω | X ω ≤ a ∧ Y ω ≤ d}) \ ({ω | X ω ≤ b ∧ Y ω ≤ c} \ {ω | X ω ≤ a ∧ Y ω ≤ c}) from ?_, h2]
  · ring
  · ext ω; simp only [Set.mem_ofPred_eq, Set.mem_sdiff, not_and, not_le, not_forall, not_lt]; constructor
    · rintro ⟨⟨h3, h4⟩, h5, h6⟩; exact ⟨⟨⟨h4, h6⟩, fun h7 => absurd h7 (not_le.mpr h3)⟩, fun h7 => absurd h7.2 (not_le.mpr h5)⟩
    · (rintro ⟨⟨⟨h3, h4⟩, h5⟩, h6⟩; have h7 : a < X ω := by by_contra h8; exact absurd h4 (not_le.mpr (h5 (not_lt.mp h8)))); refine ⟨⟨h7, h3⟩, ?_, h4⟩
      by_contra h8; obtain ⟨h9, -⟩ := h6 ⟨h3, not_lt.mp h8⟩; exact absurd h9 (not_le.mpr h7)
example := have := wA.mera; pravokotnik (P := mD tA) (X := fun i => ((v4 i).1)) (Y := fun i => ((v4 i).2)) (measurable_of_finite _) (measurable_of_finite _) 0 1 0 1 one_pos one_pos
/-- Vektor (X, X) z enakomerno komponento leži na premici s ploščino 0, zato nima skupne gostote.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#brez-gostote
besedilo: »**Zvezni komponenti, a brez skupne gostote.** Če je $X$ enakomerna na $[0, 1]$ in $Y = X$, sta obe komponenti zvezni. Vektor pa z verjetnostjo $1$ leži na diagonali, ki ima ploščino $0$. Skupna gostota zato ne obstaja.« -/
theorem brez_gostote {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} (hX : Measurable X) (h : P.map X = volume.restrict (Icc 0 1)) : IsProbabilityMeasure P → Zvezna P X ((Icc (0 : ℝ) 1).indicator 1) ∧ P.real {ω | (X ω, X ω) ∈ {z : ℝ × ℝ | z.1 = z.2}} = 1 ∧ volume {z : ℝ × ℝ | z.1 = z.2} = 0 ∧ ¬∃ f, Zvezna P (fun ω => (X ω, X ω)) f := by
  intro hP; have hm : MeasurableSet {z : ℝ × ℝ | z.1 = z.2} := measurableSet_eq_fun measurable_fst measurable_snd; have h0 : volume {z : ℝ × ℝ | z.1 = z.2} = 0 := by
    ((rw [Measure.volume_eq_prod, Measure.measure_prod_null hm]; refine ae_of_all _ fun x => ?_); have e : (Prod.mk x ⁻¹' {z : ℝ × ℝ | z.1 = z.2}) = {x} := by ext y; simp [eq_comm]); exact (congrArg _ e).trans (measure_singleton x)
  (have h1 : P.real {ω | (X ω, X ω) ∈ {z : ℝ × ℝ | z.1 = z.2}} = 1 := by simp); refine ⟨⟨hP, hX, measurable_one.indicator measurableSet_Icc, indicator_nonneg (by simp), ?_⟩, h1, h0, ?_⟩
  (rw [h, ← withDensity_indicator_one measurableSet_Icc]; congr 1; ext x; by_cases hx : x ∈ Icc (0 : ℝ) 1 <;> simp [hx]); (rintro ⟨f, hf⟩; rw [hf.ver _ hm, Measure.restrict_eq_zero.mpr h0, integral_zero_measure] at h1; exact zero_ne_one h1)
example := brez_gostote (P := volume.restrict (Icc 0 1)) measurable_id Measure.map_id ⟨by simp⟩

/-! ## Kovariančna matrika in najboljša linearna napoved -/
/-- Kovariančna matrika Σ_ij = K(X_i, X_j). -/
noncomputable def Kov {Ω : Type*} [MeasurableSpace Ω] {n : ℕ} (P : Measure Ω) (X : Fin n → Ω → ℝ) : Matrix (Fin n) (Fin n) ℝ := Matrix.of fun i j => cov[X i, X j; P]
/-- Dve neodvisni standardni normalni spremenljivki, za zglede izpolnljivosti. -/
noncomputable def mG : Measure (ℝ × ℝ) := (gaussianReal 0 1).prod (gaussianReal 0 1)
instance : IsProbabilityMeasure mG := by unfold mG; infer_instance
/-- pomozno -/ theorem G_mom : MemLp (fun z : ℝ × ℝ => z.1) 2 mG ∧ MemLp (fun z : ℝ × ℝ => z.2) 2 mG ∧ ∫ z, z.1 ∂mG = 0 ∧ ∫ z, z.2 ∂mG = 0 ∧ Var[fun z : ℝ × ℝ => z.1; mG] = 1 ∧ Var[fun z : ℝ × ℝ => z.2; mG] = 1 ∧ cov[fun z : ℝ × ℝ => z.1, fun z => z.2; mG] = 0 := by
  (have h1 : MemLp (fun x : ℝ => x) 2 (gaussianReal 0 1) := memLp_id_gaussianReal 2); have l1 : HasLaw (fun z : ℝ × ℝ => z.1) (gaussianReal 0 1) mG := ⟨measurable_fst.aemeasurable, by simp [mG]⟩
  (have l2 : HasLaw (fun z : ℝ × ℝ => z.2) (gaussianReal 0 1) mG := ⟨measurable_snd.aemeasurable, by simp [mG]⟩); refine ⟨h1.comp_measurePreserving measurePreserving_fst, h1.comp_measurePreserving measurePreserving_snd, ?_, ?_, ?_, ?_, covariance_fst_snd_prod h1 h1⟩
  (rw [l1.integral_eq]; exact integral_id_gaussianReal); (rw [l2.integral_eq]; exact integral_id_gaussianReal); (rw [l1.variance_eq]; simp); (rw [l2.variance_eq]; simp)
/-- Ena priča za poljuben par: X = a·Z₁ + m, Y = b·Z₁ + c·Z₂ + k. -/
noncomputable def gX (a m : ℝ) (z : ℝ × ℝ) : ℝ := a * z.1 + m
/-- Druga komponenta priče. -/
noncomputable def gY (b c k : ℝ) (z : ℝ × ℝ) : ℝ := b * z.1 + c * z.2 + k
/-- pomozno -/ theorem wG (a m b c k : ℝ) : MemLp (gX a m) 2 mG ∧ MemLp (gY b c k) 2 mG ∧ ∫ z, gX a m z ∂mG = m ∧ ∫ z, gY b c k z ∂mG = k ∧ Var[gX a m; mG] = a ^ 2 ∧ Var[gY b c k; mG] = b ^ 2 + c ^ 2 ∧ cov[gX a m, gY b c k; mG] = a * b := by
  ((obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := G_mom; have i1 := h1.integrable one_le_two; have i2 := h2.integrable one_le_two; have k1 : MemLp (fun z : ℝ × ℝ => a * z.1) 2 mG := h1.const_mul a); have k2 : MemLp (fun z : ℝ × ℝ => b * z.1) 2 mG := h1.const_mul b); (have k3 : MemLp (fun z : ℝ × ℝ => c * z.2) 2 mG := h2.const_mul c); have mX : MemLp (gX a m) 2 mG := k1.add (memLp_const m)
  ((have mY0 : MemLp (fun z : ℝ × ℝ => b * z.1 + c * z.2) 2 mG := k2.add k3); have mY : MemLp (gY b c k) 2 mG := mY0.add (memLp_const k)); (have h7' : cov[fun z : ℝ × ℝ => z.2, fun z => z.1; mG] = 0 := by rw [covariance_comm, h7]); have c1 : cov[fun z : ℝ × ℝ => z.1, fun z => z.1; mG] = 1 := by rw [covariance_self i1.aemeasurable, h5]
  (have c2 : cov[fun z : ℝ × ℝ => z.2, fun z => z.2; mG] = 1 := by rw [covariance_self i2.aemeasurable, h6]); refine ⟨mX, mY, ?_, ?_, ?_, ?_, ?_⟩
  (unfold gX; rw [integral_add (i1.const_mul a) (integrable_const _), integral_const_mul, h3]; simp); (unfold gY; rw [integral_add (mY0.integrable one_le_two) (integrable_const _), integral_add (i1.const_mul b) (i2.const_mul c), integral_const_mul, integral_const_mul, h3, h4]; simp); (unfold gX; rw [variance_add_const k1.aestronglyMeasurable, variance_const_mul, h5, mul_one])
  · rw [← covariance_self mY.aestronglyMeasurable.aemeasurable]; unfold gY; rw [covariance_add_const_left (mY0.integrable one_le_two), covariance_add_const_right (mY0.integrable one_le_two)]; change cov[(fun z : ℝ × ℝ => b * z.1) + fun z => c * z.2, (fun z : ℝ × ℝ => b * z.1) + fun z => c * z.2; mG] = _
    rw [covariance_add_left k2 k3 (k2.add k3), covariance_add_right k2 k2 k3, covariance_add_right k3 k2 k3]; simp only [covariance_const_mul_left, covariance_const_mul_right, c1, c2, h7, h7']; ring
  · (unfold gX gY; rw [covariance_add_const_left (k1.integrable one_le_two), covariance_add_const_right (mY0.integrable one_le_two)]; change cov[fun z : ℝ × ℝ => a * z.1, (fun z : ℝ × ℝ => b * z.1) + fun z => c * z.2; mG] = _); rw [covariance_add_right k1 k2 k3]
    simp only [covariance_const_mul_left, covariance_const_mul_right, c1, h7]; ring
/-- pomozno -/ theorem zdruzi {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {n : ℕ} {X : Fin n → Ω → ℝ} [IsProbabilityMeasure P] (hX : ∀ i, MemLp (X i) 2 P) (a c : Fin n → ℝ) : cov[fun ω => ∑ i, a i * X i ω, fun ω => ∑ i, c i * X i ω; P] = ∑ i, ∑ j, a i * c j * cov[X i, X j; P] := by
  ((rw [covariance_fun_sum_fun_sum (fun i => (hX i).const_mul (a i)) fun i => (hX i).const_mul (c i)]); refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_); rw [covariance_const_mul_left, covariance_const_mul_right]; ring
/-- Kovarianca in disperzija: K(X, Y) = E(XY) − E(X)E(Y), D(X) = K(X, X).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kovarianca
besedilo: »Spomnimo se: kovarianca je $K(X, Y) = E(XY) - E(X)E(Y)$, disperzija pa $D(X) = K(X, X)$.« -/
theorem kovarianca {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) : cov[X, Y; P] = ∫ ω, X ω * Y ω ∂P - (∫ ω, X ω ∂P) * ∫ ω, Y ω ∂P ∧ Var[X; P] = cov[X, X; P] := ⟨K_rac hX hY, (covariance_self hX.aestronglyMeasurable.aemeasurable).symm⟩
example := kovarianca ((wG 1 0 1 1 0).1) ((wG 1 0 1 1 0).2.1)
/-- Pričakovana vrednost funkcije dveh komponent, ko integral absolutno konvergira.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#pricakovana-funkcije
besedilo: »$$E(g(X, Y)) = \iint g(x, y)\,f(x, y)\,dx\,dy$$« -/
theorem e_funkcije {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (g : ℝ × ℝ → ℝ) (hg : Measurable g) (hi : Integrable fun z => g z * f z) : Integrable (fun ω => g (X ω, Y ω)) P ∧ ∫ ω, g (X ω, Y ω) ∂P = ∫ x, ∫ y, g (x, y) * f (x, y) := ⟨(h.obstaja g hg).mpr hi, (h.E g hg).trans (integral_prod _ hi)⟩
example := e_funkcije wK (fun _ => 1) measurable_const (by simpa using wK.int)
/-- V diskretnem primeru (končna tabela) integral nadomesti vsota.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#pricakovana-vsota
besedilo: »V diskretnem primeru integral nadomesti vsota $\sum_{i,j} g(x_i, y_j)\,p_{ij}$« -/
theorem e_vsota {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {m n : ℕ} (x : Fin m → ℝ) (y : Fin n → ℝ) (p : Fin m × Fin n → ℝ) (h : Por P (fun ω => (X ω, Y ω)) (fun i : Fin m × Fin n => (x i.1, y i.2)) p) (g : ℝ × ℝ → ℝ) : ∫ ω, g (X ω, Y ω) ∂P = ∑ i, ∑ j, g (x i, y j) * p (i, j) := by rw [h.E g, Fintype.sum_prod_type]
example := e_vsota v2 v2 tA wA fun z => z.1 * z.2
/-- Na diagonali kovariančne matrike so disperzije, matrika je simetrična.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kovariancna-matrika
besedilo: »**Kovariančna matrika** $\mathbf\Sigma$ ima elemente $\Sigma_{ij} = K(X_i, X_j)$. Na diagonali so disperzije, matrika je simetrična.« -/
theorem kov_matrika {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {n : ℕ} (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) : (∀ i j, Kov P X i j = cov[X i, X j; P]) ∧ (∀ i, Kov P X i i = Var[X i; P]) ∧ (Kov P X)ᵀ = Kov P X := ⟨fun _ _ => rfl, fun i => covariance_self (hX i).aestronglyMeasurable.aemeasurable, by ext i j; exact covariance_comm _ _⟩
/-- Vektor iz dveh komponent. -/
noncomputable def par {Ω : Type*} [MeasurableSpace Ω] (X Y : Ω → ℝ) : Fin 2 → Ω → ℝ := ![X, Y]
/-- pomozno -/ theorem par_L2 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (hX : MemLp X 2 P) (hY : MemLp Y 2 P) : ∀ i, MemLp (par X Y i) 2 P := by intro i; fin_cases i <;> [exact hX; exact hY]
/-- pomozno -/ theorem Kov_par {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (hX : MemLp X 2 P) (hY : MemLp Y 2 P) : Kov P (par X Y) = !![Var[X; P], cov[X, Y; P]; cov[X, Y; P], Var[Y; P]] := by
  ext i j
  fin_cases i <;> fin_cases j
  (exact covariance_self hX.aestronglyMeasurable.aemeasurable); (rfl); (exact covariance_comm _ _); (exact covariance_self hY.aestronglyMeasurable.aemeasurable)
/-- pomozno -/ theorem wP (a m b c k : ℝ) : ∀ i, MemLp (par (gX a m) (gY b c k) i) 2 mG := par_L2 (wG a m b c k).1 (wG a m b c k).2.1
example := kov_matrika _ (wP 1 0 1 1 0)
/-- pomozno -/ theorem linearna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {m n : ℕ} [IsProbabilityMeasure P] (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) : (∀ i, ∫ ω, ((A *ᵥ fun j => X j ω) i + b i) ∂P = (A *ᵥ fun j => ∫ ω, X j ω ∂P) i + b i) ∧ Kov P (fun i ω => (A *ᵥ fun j => X j ω) i + b i) = A * Kov P X * Aᵀ := by
  ((have hi : ∀ i j, Integrable (fun ω => A i j * X j ω) P := fun i j => ((hX j).integrable one_le_two).const_mul _); have hs : ∀ i, Integrable (fun ω => (A *ᵥ fun j => X j ω) i) P := fun i => by simp only [Matrix.mulVec, dotProduct]; exact integrable_finsetSum _ fun j _ => hi i j); constructor
  · (intro i; rw [integral_add (hs i) (integrable_const _)]; simp only [Matrix.mulVec, dotProduct]; rw [integral_finsetSum _ fun j _ => hi i j]); simp [integral_const_mul]
  · (ext i k; change cov[fun ω => (A *ᵥ fun j => X j ω) i + b i, fun ω => (A *ᵥ fun j => X j ω) k + b k; P] = _); rw [covariance_add_const_left (hs i), covariance_add_const_right (hs k)]
    simp only [Matrix.mulVec, dotProduct]; rw [zdruzi hX, Matrix.mul_apply]; simp only [Matrix.mul_apply, Matrix.transpose_apply, Finset.sum_mul, Kov, Matrix.of_apply]; rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun l _ => by ring
/-- Linearna preslikava: E(AX + b) = A E(X) + b.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#linearna-preslikava
besedilo: »**Izrek (linearna preslikava).** Za matriko števil $\mathbf A$ in stolpec $\mathbf b$ ima $\mathbf Y = \mathbf A\mathbf X + \mathbf b$ pričakovano vrednost $\mathbf A\,E(\mathbf X) + \mathbf b$ in kovariančno matriko« -/
theorem linearna_E {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {m n : ℕ} [IsProbabilityMeasure P] (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) : (∀ i, ∫ ω, ((A *ᵥ fun j => X j ω) i + b i) ∂P = (A *ᵥ fun j => ∫ ω, X j ω ∂P) i + b i) ∧ Kov P (fun i ω => (A *ᵥ fun j => X j ω) i + b i) = A * Kov P X * Aᵀ := linearna X hX A b
/-- Kovariančna matrika preslikanega vektorja je AΣAᵀ.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#preslikana-matrika
besedilo: »$$\mathbf\Sigma_Y = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$$« -/
theorem linearna_K {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {m n : ℕ} [IsProbabilityMeasure P] (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) : Kov P (fun i ω => (A *ᵥ fun j => X j ω) i + b i) = A * Kov P X * Aᵀ := (linearna X hX A b).2
/-- Povzetek: brez premika b velja ista enačba.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#povzetek-matrika
besedilo: »$$\mathbf\Sigma_Y = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$$« -/
theorem povzetek_matrika {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {m n : ℕ} [IsProbabilityMeasure P] (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) (A : Matrix (Fin m) (Fin n) ℝ) : Kov P (fun i ω => (A *ᵥ fun j => X j ω) i) = A * Kov P X * Aᵀ := by simpa using linearna_K X hX A 0
/-- Σ = E(UUᵀ) za odmik U = X − E(X), odmik vektorja AX + b je AU.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#linearna-dokaz
besedilo: »Naj bo $\mathbf U = \mathbf X - E(\mathbf X)$ stolpec odmikov; tedaj je $\mathbf\Sigma = E(\mathbf U\mathbf U^{\mathsf T})$. Odmik vektorja $\mathbf Y$ je $\mathbf A\mathbf U$« -/
theorem linearna_dokaz {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {m n : ℕ} [IsProbabilityMeasure P] (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) : (∀ i j, Kov P X i j = ∫ ω, (X i ω - ∫ ω, X i ω ∂P) * (X j ω - ∫ ω, X j ω ∂P) ∂P) ∧
    ∀ i ω, (A *ᵥ fun j => X j ω) i + b i - ∫ ω, ((A *ᵥ fun j => X j ω) i + b i) ∂P = (A *ᵥ fun j => X j ω - ∫ ω, X j ω ∂P) i := by
  ((refine ⟨fun _ _ => rfl, fun i ω => ?_⟩); rw [(linearna X hX A b).1 i]); simp only [Matrix.mulVec, dotProduct, mul_sub, Finset.sum_sub_distrib]; ring
/-- Naloga 3 a: matrika preslikanega vektorja je E(A U Uᵀ Aᵀ), po elementih zapisana z odmikom U.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga3-a
besedilo: »a) Naj bo $\mathbf U = \mathbf X - E(\mathbf X)$. Odmik vektorja $\mathbf A\mathbf X + \mathbf b$ je $\mathbf A\mathbf U$. Po linearnosti je $E(\mathbf A\mathbf U\mathbf U^{\mathsf T}\mathbf A^{\mathsf T}) = \mathbf A\,E(\mathbf U\mathbf U^{\mathsf T})\,\mathbf A^{\mathsf T} = \mathbf A\mathbf\Sigma\mathbf A^{\mathsf T}$.« -/
theorem naloga3_a {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {m n : ℕ} [IsProbabilityMeasure P] (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) (A : Matrix (Fin m) (Fin n) ℝ) (i k : Fin m) : ∫ ω, (A *ᵥ fun j => X j ω - ∫ ω, X j ω ∂P) i * (A *ᵥ fun j => X j ω - ∫ ω, X j ω ∂P) k ∂P = (A * Kov P X * Aᵀ) i k := by
  ((rw [← linearna_K X hX A 0]; refine integral_congr_ae (ae_of_all _ fun ω => ?_)); beta_reduce); rw [← (linearna_dokaz X hX A 0).2 i ω, ← (linearna_dokaz X hX A 0).2 k ω]
example := linearna_E _ (wP 1 0 1 1 0) !![1, -1; 1, 1] ![1, 2]
example := linearna_K _ (wP 1 0 1 1 0) !![1, -1; 1, 1] ![1, 2]
example := povzetek_matrika _ (wP 1 0 1 1 0) !![1, -1; 1, 1]
example := linearna_dokaz _ (wP 1 0 1 1 0) !![1, -1; 1, 1] ![1, 2]
example := naloga3_a _ (wP 1 0 1 1 0) !![1, -1; 1, 1] 0 1
/-- pomozno -/ theorem psd {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {n : ℕ} [IsProbabilityMeasure P] (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) (a : Fin n → ℝ) : Var[fun ω => a ⬝ᵥ fun j => X j ω; P] = a ⬝ᵥ (Kov P X *ᵥ a) := by
  (((have h1 : MemLp (fun ω => a ⬝ᵥ fun j => X j ω) 2 P := by simp only [dotProduct]; exact memLp_finsetSum _ fun i _ => (hX i).const_mul _); rw [← covariance_self h1.aestronglyMeasurable.aemeasurable]); (simp only [dotProduct]; rw [zdruzi hX]; refine Finset.sum_congr rfl fun i _ => ?_); rw [Matrix.mulVec, dotProduct, Finset.mul_sum]); exact Finset.sum_congr rfl fun j _ => by rw [Kov, Matrix.of_apply]; ring
/-- Kovariančna matrika je pozitivno semidefinitna: aᵀΣa je disperzija.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#semidefinitna
besedilo: »Če je $\mathbf A$ ena sama vrstica $\mathbf a^{\mathsf T}$, dobimo $D(\mathbf a^{\mathsf T}\mathbf X) = \mathbf a^{\mathsf T}\mathbf\Sigma\,\mathbf a \ge 0$. To velja za vsak stolpec števil $\mathbf a$; pravimo, da je kovariančna matrika **pozitivno semidefinitna**« -/
theorem semidefinitna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {n : ℕ} [IsProbabilityMeasure P] (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) : (∀ a : Fin n → ℝ, Var[fun ω => a ⬝ᵥ fun j => X j ω; P] = a ⬝ᵥ (Kov P X *ᵥ a) ∧ 0 ≤ a ⬝ᵥ (Kov P X *ᵥ a)) ∧ (Kov P X).PosSemidef := by
  ((have h : ∀ a : Fin n → ℝ, 0 ≤ a ⬝ᵥ (Kov P X *ᵥ a) := fun a => by rw [← psd X hX a]; exact variance_nonneg _ _); refine ⟨fun a => ⟨psd X hX a, h a⟩, .of_dotProduct_mulVec_nonneg ?_ fun a => by simpa using h a⟩); ext i j; rw [Matrix.conjTranspose_apply]; exact covariance_comm _ _
example := semidefinitna _ (wP 1 0 1 1 0)
/-- Naloga 3 a: disperzija linearne kombinacije je aᵀΣa in ni negativna.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga3-semidefinitna
besedilo: »Za $\mathbf A = \mathbf a^{\mathsf T}$ je rezultat število $D(\mathbf a^{\mathsf T}\mathbf X) = \mathbf a^{\mathsf T}\mathbf\Sigma\mathbf a$. Disperzija ni negativna, zato je $\mathbf\Sigma$ pozitivno semidefinitna.« -/
theorem naloga3_psd {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {n : ℕ} [IsProbabilityMeasure P] (X : Fin n → Ω → ℝ) (hX : ∀ i, MemLp (X i) 2 P) (a : Fin n → ℝ) : Var[fun ω => a ⬝ᵥ fun j => X j ω; P] = a ⬝ᵥ (Kov P X *ᵥ a) ∧ (Kov P X).PosSemidef := ⟨psd X hX a, (semidefinitna X hX).2⟩
example := naloga3_psd _ (wP 1 0 1 1 0) ![2, -1]
/-- pomozno -/ theorem koreni {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (hX : 0 < Var[X; P]) (hY : 0 < Var[Y; P]) : (rho P X Y) ^ 2 = cov[X, Y; P] ^ 2 / (Var[X; P] * Var[Y; P]) := by rw [rho, div_pow, mul_pow, Real.sq_sqrt hX.le, Real.sq_sqrt hY.le]
/-- pomozno -/ theorem D_abc {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (a b : ℝ) : MemLp (fun ω => Y ω - a * X ω - b) 2 P ∧ ∫ ω, (Y ω - a * X ω - b) ∂P = ∫ ω, Y ω ∂P - a * ∫ ω, X ω ∂P - b ∧ Var[fun ω => Y ω - a * X ω - b; P] = Var[Y; P] - 2 * a * cov[X, Y; P] + a ^ 2 * Var[X; P] := by
  ((have k1 : MemLp (fun ω => a * X ω) 2 P := hX.const_mul a); have k2 : MemLp (fun ω => Y ω - a * X ω) 2 P := hY.sub k1); refine ⟨k2.sub (memLp_const b), ?_, ?_⟩
  (rw [integral_sub (k2.integrable one_le_two) (integrable_const _), integral_sub (hY.integrable one_le_two) (k1.integrable one_le_two), integral_const_mul]; simp); (rw [variance_sub_const k2.aestronglyMeasurable, variance_fun_sub hY k1, variance_const_mul, covariance_const_mul_right, covariance_comm]; ring)
/-- pomozno -/ theorem D_XY {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (a b : ℝ) : Var[fun ω => a * X ω + b * Y ω; P] = a ^ 2 * Var[X; P] + b ^ 2 * Var[Y; P] + 2 * a * b * cov[X, Y; P] := by
  rw [variance_fun_add (hX.const_mul a) (hY.const_mul b), variance_const_mul, variance_const_mul, covariance_const_mul_left, covariance_const_mul_right]; ring
/-- pomozno -/ theorem napaka {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (a b : ℝ) : ∫ ω, (Y ω - a * X ω - b) ^ 2 ∂P = Var[X; P] * (a - cov[X, Y; P] / Var[X; P]) ^ 2 + (∫ ω, Y ω ∂P - a * ∫ ω, X ω ∂P - b) ^ 2 + (Var[Y; P] - cov[X, Y; P] ^ 2 / Var[X; P]) := by
  obtain ⟨h1, h2, h3⟩ := D_abc hX hY a b; have h4 := D_rac h1; rw [h2, h3] at h4; field_simp; linear_combination -Var[X; P] * h4
/-- pomozno -/ theorem K_rho {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (h0 : 0 < Var[X; P]) (h1 : 0 < Var[Y; P]) : Var[Y; P] - cov[X, Y; P] ^ 2 / Var[X; P] = Var[Y; P] * (1 - rho P X Y ^ 2) := by rw [koreni h0 h1]; field_simp
/-- Izrek o najboljši linearni napovedi: povprečna kvadratna napaka je najmanjša, in to samo pri a = K/D(X), b = E(Y) − aE(X).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#najboljsa-napoved
besedilo: »$$a = \frac{K(X, Y)}{D(X)}, \qquad b = E(Y) - a\,E(X)$$« -/
theorem najboljsa {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (a b : ℝ) : (∀ a' b' : ℝ, ∫ ω, (Y ω - a * X ω - b) ^ 2 ∂P ≤ ∫ ω, (Y ω - a' * X ω - b') ^ 2 ∂P) ↔ a = cov[X, Y; P] / Var[X; P] ∧ b = ∫ ω, Y ω ∂P - a * ∫ ω, X ω ∂P := by
  constructor
  · (intro h; have h1 := h (cov[X, Y; P] / Var[X; P]) (∫ ω, Y ω ∂P - cov[X, Y; P] / Var[X; P] * ∫ ω, X ω ∂P); rw [napaka hX hY h0, napaka hX hY h0] at h1; simp only [sub_self] at h1; have h2 : Var[X; P] * (a - cov[X, Y; P] / Var[X; P]) ^ 2 + (∫ ω, Y ω ∂P - a * ∫ ω, X ω ∂P - b) ^ 2 ≤ 0 := by linarith); have h3 : 0 ≤ Var[X; P] * (a - cov[X, Y; P] / Var[X; P]) ^ 2 := by positivity
    (have h4 := sq_nonneg (∫ ω, Y ω ∂P - a * ∫ ω, X ω ∂P - b); have h5 : (a - cov[X, Y; P] / Var[X; P]) ^ 2 = 0 := by (have : Var[X; P] * (a - cov[X, Y; P] / Var[X; P]) ^ 2 = 0 := by linarith); exact (mul_eq_zero.mp this).resolve_left h0.ne'); have h6 : (∫ ω, Y ω ∂P - a * ∫ ω, X ω ∂P - b) ^ 2 = 0 := by linarith
    exact ⟨sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h5), (sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h6)).symm⟩
  · (rintro ⟨h1, h2⟩ a' b'; rw [napaka hX hY h0, napaka hX hY h0, h2, h1]; simp only [sub_self]; have h3 : 0 ≤ Var[X; P] * (a' - cov[X, Y; P] / Var[X; P]) ^ 2 := by positivity); have h4 := sq_nonneg (∫ ω, Y ω ∂P - a' * ∫ ω, X ω ∂P - b')
    linarith
/-- pomozno -/ theorem wD : 0 < Var[gX 2 0; mG] ∧ 0 < Var[gY 1 1 0; mG] := by rw [(wG 2 0 1 1 0).2.2.2.2.1, (wG 2 0 1 1 0).2.2.2.2.2.1]; norm_num
example := najboljsa ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1) wD.1 0 1
/-- Najmanjša povprečna kvadratna napaka je D(Y)(1 − ρ²).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#najmanjsa-napaka
besedilo: »**Izrek (najboljša linearna napoved).** Naj bo $D(X) > 0$ in $D(Y) > 0$. Povprečna kvadratna napaka $E\big((Y - aX - b)^2\big)$ je najmanjša pri« -/
theorem najmanjsa {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (h1 : 0 < Var[Y; P]) : IsLeast (range fun p : ℝ × ℝ => ∫ ω, (Y ω - p.1 * X ω - p.2) ^ 2 ∂P) (Var[Y; P] * (1 - rho P X Y ^ 2)) := by
  rw [← K_rho h0 h1]; constructor
  · refine ⟨(cov[X, Y; P] / Var[X; P], ∫ ω, Y ω ∂P - cov[X, Y; P] / Var[X; P] * ∫ ω, X ω ∂P), ?_⟩; beta_reduce; rw [napaka hX hY h0]; simp
  · (rintro _ ⟨p, rfl⟩; beta_reduce; rw [napaka hX hY h0]; have h3 : 0 ≤ Var[X; P] * (p.1 - cov[X, Y; P] / Var[X; P]) ^ 2 := by positivity); have h4 := sq_nonneg (∫ ω, Y ω ∂P - p.1 * ∫ ω, X ω ∂P - p.2)
    linarith
example := najmanjsa ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1) wD.1 wD.2
/-- Za napako W je E(W²) = D(W) + E(W)², izbira b naredi drugi člen 0, disperzije pa ne spremeni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#napoved-dokaz
besedilo: »Za napako $W = Y - aX - b$ je $E(W^2) = D(W) + \big(E(W)\big)^2$. Drugi člen z izbiro $b$ postane $0$, na prvega $b$ ne vpliva.« -/
theorem napoved_dokaz {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (a b b' : ℝ) : ∫ ω, (Y ω - a * X ω - b) ^ 2 ∂P = Var[fun ω => Y ω - a * X ω - b; P] + (∫ ω, (Y ω - a * X ω - b) ∂P) ^ 2 ∧ (∫ ω, (Y ω - a * X ω - b) ∂P = 0 ↔ b = ∫ ω, Y ω ∂P - a * ∫ ω, X ω ∂P) ∧
    Var[fun ω => Y ω - a * X ω - b; P] = Var[fun ω => Y ω - a * X ω - b'; P] := by
  (refine ⟨by rw [D_rac (D_abc hX hY a b).1]; ring, ?_, by rw [(D_abc hX hY a b).2.2, (D_abc hX hY a b').2.2]⟩); rw [(D_abc hX hY a b).2.1]; constructor <;> intro h <;> linarith
example := napoved_dokaz ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1) 1 2 3
/-- Disperzija napake, dopolnjena do kvadrata.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#dopolnitev-kvadrata
besedilo: »$$D(W) = D(X)\left(a - \frac{K}{D(X)}\right)^2 + D(Y) - \frac{K^2}{D(X)}$$« -/
theorem kvadrat {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (a b : ℝ) : Var[fun ω => Y ω - a * X ω - b; P] = Var[X; P] * (a - cov[X, Y; P] / Var[X; P]) ^ 2 + Var[Y; P] - cov[X, Y; P] ^ 2 / Var[X; P] := by rw [(D_abc hX hY a b).2.2]; field_simp; ring
example := kvadrat ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1) wD.1 1 2
/-- Disperzija napake je najmanjša, ko je oklepaj 0; ostane D(Y) − K²/D(X) = D(Y)(1 − ρ²).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#napoved-konec
besedilo: »kjer je $K = K(X, Y)$. Najmanjši je, ko je oklepaj $0$. Ostane $D(Y) - K^2/D(X) = D(Y)(1 - \rho^2)$. ∎« -/
theorem napoved_konec {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (h1 : 0 < Var[Y; P]) (a b : ℝ) : Var[Y; P] - cov[X, Y; P] ^ 2 / Var[X; P] ≤ Var[fun ω => Y ω - a * X ω - b; P] ∧ (Var[fun ω => Y ω - a * X ω - b; P] = Var[Y; P] - cov[X, Y; P] ^ 2 / Var[X; P] ↔ a - cov[X, Y; P] / Var[X; P] = 0) ∧
    Var[Y; P] - cov[X, Y; P] ^ 2 / Var[X; P] = Var[Y; P] * (1 - rho P X Y ^ 2) := by
  ((rw [kvadrat hX hY h0]; have h3 : 0 ≤ Var[X; P] * (a - cov[X, Y; P] / Var[X; P]) ^ 2 := by positivity); refine ⟨by linarith, ⟨fun h => ?_, fun h => by rw [h]; ring⟩, K_rho h0 h1⟩); (have : Var[X; P] * (a - cov[X, Y; P] / Var[X; P]) ^ 2 = 0 := by linarith); exact pow_eq_zero_iff two_ne_zero |>.mp ((mul_eq_zero.mp this).resolve_left h0.ne')
example := napoved_konec ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1) wD.1 wD.2 1 2
/-- pomozno -/ theorem rho_meja {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (h1 : 0 < Var[Y; P]) :
    |rho P X Y| ≤ 1 := by
  (have h2 : 0 ≤ Var[Y; P] * (1 - rho P X Y ^ 2) := by obtain ⟨p, hp⟩ := (najmanjsa hX hY h0 h1).1; rw [← hp]; exact integral_nonneg fun ω => sq_nonneg _); exact abs_le_one_iff_mul_self_le_one.mpr (by nlinarith [nonneg_of_mul_nonneg_right h2 h1])
/-- Posledice: |ρ| ≤ 1; pri |ρ| = 1 je Y = aX + b z verjetnostjo 1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#posledice
besedilo: »Napaka ni negativna, zato takoj sledi $|\rho| \le 1$. Pri $|\rho| = 1$ je napaka $0$: tedaj je $Y = aX + b$ z verjetnostjo $1$.« -/
theorem posledice {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (h1 : 0 < Var[Y; P]) :
    |rho P X Y| ≤ 1 ∧ (|rho P X Y| = 1 → ∀ᵐ ω ∂P, Y ω = cov[X, Y; P] / Var[X; P] * X ω + (∫ ω, Y ω ∂P - cov[X, Y; P] / Var[X; P] * ∫ ω, X ω ∂P)) := by
  (refine ⟨rho_meja hX hY h0 h1, fun h => ?_⟩); have h2 := napaka hX hY h0 (cov[X, Y; P] / Var[X; P]) (∫ ω, Y ω ∂P - cov[X, Y; P] / Var[X; P] * ∫ ω, X ω ∂P)
  ((rw [K_rho h0 h1, ← sq_abs (rho P X Y), h] at h2; have h3 := (integral_eq_zero_iff_of_nonneg (fun ω => sq_nonneg _) ((memLp_two_iff_integrable_sq (D_abc hX hY _ _).1.aestronglyMeasurable).mp (D_abc hX hY _ _).1)).mp (h2.trans (by ring))); filter_upwards [h3] with ω hω); have h4 := pow_eq_zero_iff two_ne_zero |>.mp hω; linarith
/-- pomozno -/ theorem rho_rac {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (s t k r : ℝ) (hs : 0 < s) (ht : 0 < t) (h1 : Var[X; P] = s ^ 2) (h2 : Var[Y; P] = t ^ 2) (h3 : cov[X, Y; P] = k) (h : k = r * (s * t)) : rho P X Y = r := by rw [rho, h1, h2, h3, Real.sqrt_sq hs.le, Real.sqrt_sq ht.le, h]; field_simp
example := posledice ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1) wD.1 wD.2
/-- pomozno -/ theorem wD1 : 0 < Var[gX 2 0; mG] ∧ 0 < Var[gY 1 0 0; mG] ∧ |rho mG (gX 2 0) (gY 1 0 0)| = 1 := by (obtain ⟨-, -, -, -, h1, h2, h3⟩ := wG 2 0 1 0 0; refine ⟨by rw [h1]; norm_num, by rw [h2]; norm_num, ?_⟩); rw [rho_rac 2 1 2 1 (by norm_num) (by norm_num) h1 (by rw [h2]; norm_num) (by rw [h3]; norm_num) (by norm_num)]; simp
example := (posledice (wG 2 0 1 0 0).1 (wG 2 0 1 0 0).2.1 wD1.1 wD1.2.1).2 wD1.2.2
/-- Pri ρ = 0 je najboljša linearna napoved kar konstanta E(Y), najmanjša napaka je D(Y).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#napoved-brez-povezave
besedilo: »Pri $\rho = 0$ premica ne pomaga nič; najboljša linearna napoved je kar $E(Y)$.« -/
theorem brez_povezave {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (h1 : 0 < Var[Y; P]) (h : rho P X Y = 0) (a b : ℝ) : ((∀ a' b' : ℝ, ∫ ω, (Y ω - a * X ω - b) ^ 2 ∂P ≤ ∫ ω, (Y ω - a' * X ω - b') ^ 2 ∂P) ↔ a = 0 ∧ b = ∫ ω, Y ω ∂P) ∧
    IsLeast (range fun p : ℝ × ℝ => ∫ ω, (Y ω - p.1 * X ω - p.2) ^ 2 ∂P) Var[Y; P] := by
  ((have h2 : cov[X, Y; P] = 0 := by have h3 := Real.sqrt_pos.mpr h0; have h4 := Real.sqrt_pos.mpr h1; exact (div_eq_zero_iff.mp h).resolve_right (by positivity)); refine ⟨?_, by simpa [h] using najmanjsa hX hY h0 h1⟩); rw [najboljsa hX hY h0, h2, zero_div]; constructor <;> rintro ⟨h5, h6⟩ <;> refine ⟨h5, ?_⟩ <;> rw [h6, h5] <;> ring
/-- pomozno -/ theorem wD0 : 0 < Var[gX 2 0; mG] ∧ 0 < Var[gY 0 1 3; mG] ∧ rho mG (gX 2 0) (gY 0 1 3) = 0 := by obtain ⟨-, -, -, -, h1, h2, h3⟩ := wG 2 0 0 1 3; exact ⟨by rw [h1]; norm_num, by rw [h2]; norm_num, rho_rac 2 1 0 0 (by norm_num) (by norm_num) h1 (by rw [h2]; norm_num) (by rw [h3]; norm_num) (by norm_num)⟩
example := brez_povezave ((wG 2 0 0 1 3).1) ((wG 2 0 0 1 3).2.1) wD0.1 wD0.2.1 wD0.2.2 0 3
/-- Korelacijski koeficient je brez enot: pri zamenjavi enote (pozitiven faktor) in premiku izhodišča se ne spremeni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#korelacija-brez-enot
besedilo: »Korelacijski koeficient $\rho = K(X, Y)/(\sigma_X\sigma_Y)$ že poznamo kot kovarianco brez enot.« -/
theorem brez_enot {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (c d m : ℝ) (hc : 0 < c) : rho P X Y = cov[X, Y; P] / (√(Var[X; P]) * √(Var[Y; P])) ∧ rho P (fun ω => c * X ω + m) Y = rho P X Y ∧ rho P X (fun ω => c * Y ω + d) = rho P X Y := by
  have h1 := (hX.const_mul c).integrable one_le_two; have h2 := (hY.const_mul c).integrable one_le_two; refine ⟨rfl, ?_, ?_⟩
  · rw [rho, rho, covariance_add_const_left h1, variance_add_const h1.aestronglyMeasurable, covariance_const_mul_left, variance_const_mul, Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq hc.le, mul_assoc, mul_div_mul_left _ _ hc.ne']
  · rw [rho, rho, covariance_add_const_right h2, variance_add_const h2.aestronglyMeasurable, covariance_const_mul_right, variance_const_mul, Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq hc.le, mul_left_comm, mul_div_mul_left _ _ hc.ne']
example := brez_enot ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1) 1000 0 0 (by norm_num)
/-- Zamenjava metrov z milimetri: kovarianca in odklon se povečata tisočkrat, ρ ostane enak.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kviz-enote
besedilo: »$K(1000X, Y) = 1000\,K(X, Y)$ in $\sigma(1000X) = 1000\,\sigma(X)$.« -/
theorem kviz_enote {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) : cov[fun ω => 1000 * X ω, Y; P] = 1000 * cov[X, Y; P] ∧ √(Var[fun ω => 1000 * X ω; P]) = 1000 * √(Var[X; P]) ∧ rho P (fun ω => 1000 * X ω) Y = rho P X Y ∧ Var[fun ω => 1000 * X ω; P] = 1000000 * Var[X; P] := by
  (refine ⟨covariance_const_mul_left _, ?_, by simpa using (brez_enot hX hY 1000 0 0 (by norm_num)).2.1, by rw [variance_const_mul]; norm_num⟩); rw [variance_const_mul, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
example := kviz_enote ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1)
/-- Posledica za izpit: iz izreka o najboljši linearni napovedi sledi |ρ| ≤ 1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#izpit-napoved
besedilo: »izrek o najboljši linearni napovedi z dokazom in posledico $|\rho| \le 1$;« -/
theorem izpit_napoved {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (h1 : 0 < Var[Y; P]) : IsLeast (range fun p : ℝ × ℝ => ∫ ω, (Y ω - p.1 * X ω - p.2) ^ 2 ∂P) (Var[Y; P] * (1 - rho P X Y ^ 2)) ∧ 0 ≤ Var[Y; P] * (1 - rho P X Y ^ 2) ∧ |rho P X Y| ≤ 1 := by
  have h := rho_meja hX hY h0 h1; exact ⟨najmanjsa hX hY h0 h1, mul_nonneg h1.le (by nlinarith [sq_abs (rho P X Y), abs_nonneg (rho P X Y)]), h⟩
example := izpit_napoved ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1) wD.1 wD.2
/-- Disperzija razlike; pri enakih disperzijah D ostane 2D(1 − ρ), kar gre proti 0, ko gre ρ proti 1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#razlika
besedilo: »iz $D(X - Y) = D(X) + D(Y) - 2K(X, Y)$ vidimo, da od motnje ostane malo, če sta disperziji skoraj enaki in je $\rho$ blizu $1$« -/
theorem razlika {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) : Var[fun ω => X ω - Y ω; P] = Var[X; P] + Var[Y; P] - 2 * cov[X, Y; P] ∧ (0 < Var[X; P] → Var[Y; P] = Var[X; P] → Var[fun ω => X ω - Y ω; P] = 2 * Var[X; P] * (1 - rho P X Y)) := by
  ((have h := D_XY hX hY 1 (-1); have e : (fun ω => 1 * X ω + -1 * Y ω) = fun ω => X ω - Y ω := by ext ω; ring); rw [e] at h); (refine ⟨by rw [h]; ring, fun h0 h1 => ?_⟩); rw [h, rho, h1, Real.mul_self_sqrt h0.le]; field_simp; ring
/-- pomozno -/ theorem wE : 0 < Var[gX 5 0; mG] ∧ Var[gY 3 4 0; mG] = Var[gX 5 0; mG] := by rw [(wG 5 0 3 4 0).2.2.2.2.1, (wG 5 0 3 4 0).2.2.2.2.2.1]; norm_num
example := (razlika ((wG 5 0 3 4 0).1) ((wG 5 0 3 4 0).2.1)).2 wE.1 wE.2
/-- Vektor LZ iz nekoreliranih komponent z disperzijo 1 ima kovariančno matriko LLᵀ.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#cholesky
besedilo: »Generiraj neodvisne standardne normalne $\mathbf Z$, razcepi $\mathbf\Sigma = \mathbf L\mathbf L^{\mathsf T}$ (Cholesky) in vzemi $\mathbf L\mathbf Z$. Njegova kovariančna matrika je $\mathbf L\mathbf I\mathbf L^{\mathsf T} = \mathbf\Sigma$.« -/
theorem cholesky {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {n : ℕ} [IsProbabilityMeasure P] (Z : Fin n → Ω → ℝ) (hZ : ∀ i, MemLp (Z i) 2 P) (h1 : ∀ i, Var[Z i; P] = 1) (hn : ∀ i j, i ≠ j → IndepFun (Z i) (Z j) P) (L S : Matrix (Fin n) (Fin n) ℝ) (hS : S = L * Lᵀ) : Kov P Z = 1 ∧ Kov P (fun i ω => (L *ᵥ fun j => Z j ω) i) = S := by
  have h : Kov P Z = 1 := by
    ext i j; rcases eq_or_ne i j with rfl | hij; (rw [(kov_matrika Z hZ).2.1, h1, Matrix.one_apply_eq]); (rw [Matrix.one_apply_ne hij]; exact (hn i j hij).covariance_eq_zero (hZ i) (hZ j))
  exact ⟨h, by rw [povzetek_matrika Z hZ, h, Matrix.mul_one, hS]⟩
/-- pomozno -/ theorem G_neodv : IndepFun (fun z : ℝ × ℝ => z.1) (fun z => z.2) mG := indepFun_prod measurable_id measurable_id
/-- pomozno -/ theorem wC : (∀ i, Var[par (fun z : ℝ × ℝ => z.1) (fun z => z.2) i; mG] = 1) ∧ ∀ i j, i ≠ j → IndepFun (par (fun z : ℝ × ℝ => z.1) (fun z => z.2) i) (par (fun z : ℝ × ℝ => z.1) (fun z => z.2) j) mG := by
  constructor; (intro i; fin_cases i <;> [exact G_mom.2.2.2.2.1; exact G_mom.2.2.2.2.2.1]); (intro i j h; fin_cases i <;> fin_cases j <;> [exact absurd rfl h; exact G_neodv; exact G_neodv.symm; exact absurd rfl h])
example := cholesky _ (par_L2 G_mom.1 G_mom.2.1) wC.1 wC.2 (!![2, 0; 1, 3]) (!![4, 2; 2, 10]) (by ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two])

/-! ## Drobec na rezini -/
/-- Enakomerna gostota na krogu s polmerom 1 (vrednost c na krogu, 0 zunaj). -/
noncomputable def fR (c : ℝ) (z : ℝ × ℝ) : ℝ := if z.1 ^ 2 + z.2 ^ 2 ≤ 1 then c else 0
/-- pomozno -/ theorem R_mer (c : ℝ) : Measurable (fR c) := by unfold fR; exact Measurable.ite (measurableSet_le (by fun_prop) measurable_const) measurable_const measurable_const
/-- pomozno -/ theorem R_prerez (c x : ℝ) : (fun y => fR c (x, y)) = (Icc (-√(1 - x ^ 2)) √(1 - x ^ 2)).indicator (fun _ => c) ∨ ((1 < x ^ 2) ∧ (fun y => fR c (x, y)) = fun _ => 0) := by
  rcases le_or_gt (x ^ 2) 1 with h | h
  · (refine Or.inl (funext fun y => ?_)); have h1 : x ^ 2 + y ^ 2 ≤ 1 ↔ y ∈ Icc (-√(1 - x ^ 2)) √(1 - x ^ 2) := by rw [Set.mem_Icc, ← abs_le, Real.le_sqrt (abs_nonneg y) (by linarith), sq_abs]; constructor <;> intro h <;> linarith
    (unfold fR; by_cases h2 : x ^ 2 + y ^ 2 ≤ 1); (rw [Set.indicator_of_mem (h1.mp h2)]; exact ite_eq_left h2); (rw [Set.indicator_of_notMem (fun h3 => h2 (h1.mpr h3))]; exact ite_eq_right h2)
  · (refine Or.inr ⟨h, funext fun y => ite_eq_right ?_⟩); have := sq_nonneg y; simp only [not_le]; linarith
/-- pomozno -/ theorem R_X (c x : ℝ) : Integrable (fun y => fR c (x, y)) ∧ fX (fR c) x = c * (2 * √(1 - x ^ 2)) := by
  (unfold fX; rcases R_prerez c x with h | ⟨h0, h⟩ <;> rw [h]); ((rw [integrable_indicator_iff measurableSet_Icc, integral_indicator measurableSet_Icc, setIntegral_const, Real.volume_real_Icc_of_le (by linarith [Real.sqrt_nonneg (1 - x ^ 2)]), smul_eq_mul]); exact ⟨integrableOn_const (by simp), by ring⟩); (rw [Real.sqrt_eq_zero_of_nonpos (by linarith)]; simp)
/-- pomozno -/ theorem R_vsota (c : ℝ) (hc : 0 ≤ c) : ∫ z, fR c z = c * Real.pi := by
  have e : (fun x : ℝ => c * (2 * √(1 - x ^ 2))) = (Ioc (-1 : ℝ) 1).indicator fun x => c * (2 * √(1 - x ^ 2)) := by
    ext x; by_cases h : x ∈ Ioc (-1 : ℝ) 1; (rw [Set.indicator_of_mem h]); (rw [Set.indicator_of_notMem h, Real.sqrt_eq_zero_of_nonpos, mul_zero, mul_zero]; by_contra h1; push Not at h1; have h2 := abs_lt.mp ((sq_lt_one_iff_abs_lt_one x).mp (by linarith)); exact h ⟨h2.1, h2.2.le⟩)
  (have hc' : Continuous fun x : ℝ => c * (2 * √(1 - x ^ 2)) := by fun_prop); have h := fub (fR c) (fun x => c * (2 * √(1 - x ^ 2))) (R_mer c) (fun z => by unfold fR; split_ifs <;> [exact hc; exact le_rfl]) (ae_of_all _ fun x => (R_X c x).1) (ae_of_all _ fun x => (R_X c x).2) (by rw [e, integrable_indicator_iff measurableSet_Ioc]; exact (hc'.integrableOn_Icc (a := -1) (b := 1)).mono_set Ioc_subset_Icc_self)
  rw [h.2, e, integral_indicator measurableSet_Ioc, ← intervalIntegral.integral_of_le (by norm_num), intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_sqrt_one_sub_sq]; ring
/-- pomozno -/ theorem wR : Zvezna (volume.withDensity fun x => ENNReal.ofReal (fR (1 / Real.pi) x)) (fun z : ℝ × ℝ => (z.1, z.2)) (fR (1 / Real.pi)) := zZ _ (R_mer _) (fun z => by unfold fR; split_ifs <;> positivity) (by rw [R_vsota _ (by positivity)]; field_simp)
/-- Konstantna gostota na krogu je gostota le pri vrednosti 1/π.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#rezina-gostota
besedilo: »zato je gostota konstantna: $f(x, y) = \frac{1}{\pi}$ na krogu in $0$ zunaj njega.« -/
theorem rezina (c : ℝ) (hc : 0 ≤ c) : ∫ z, fR c z = 1 ↔ c = 1 / Real.pi := by rw [R_vsota c hc, eq_div_iff Real.pi_ne_zero]
example := rezina 2 (by norm_num)
/-- Robna gostota lege x je dolžina tetive, deljena s π.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#rezina-robna
besedilo: »$$f_X(x) = \frac{2\sqrt{1 - x^2}}{\pi}, \quad |x| \le 1.$$« -/
theorem rezina_robna (x : ℝ) : fX (fR (1 / Real.pi)) x = 2 * √(1 - x ^ 2) / Real.pi := by rw [(R_X _ x).2]; ring
/-- Robna gostota ni konstantna: od sredine proti robu strogo pada do 0.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#rezina-neenakomerna
besedilo: »Čeprav je skupna gostota enakomerna, robna ni. Blizu $x = 0$ je tetiva dolga, na robu se skrči v točko.« -/
theorem rezina_neenakomerna : (∀ x x' : ℝ, 0 ≤ x → x < x' → x' ≤ 1 → fX (fR (1 / Real.pi)) x' < fX (fR (1 / Real.pi)) x) ∧ fX (fR (1 / Real.pi)) 0 = 2 / Real.pi ∧ fX (fR (1 / Real.pi)) 1 = 0 := by
  ((simp only [rezina_robna]; refine ⟨fun x x' h0 h1 h2 => ?_, by simp, by simp⟩); have h3 : √(1 - x' ^ 2) < √(1 - x ^ 2) := Real.sqrt_lt_sqrt (by nlinarith) (by nlinarith)); gcongr
example := rezina_neenakomerna.1 0 0.5 le_rfl (by norm_num) (by norm_num)
/-- Pogojna gostota na tetivi je konstantna in enaka 1/(dolžina tetive).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#rezina-pogojna
besedilo: »Na rezini je pri znanem $x$ gostota $f_{Y\mid X}$ enaka $\frac{1}{2\sqrt{1 - x^2}}$ na tetivi. Lega vzdolž tetive je torej enakomerno porazdeljena, dolžina tetive pa je odvisna od $x$.« -/
theorem rezina_pogojna (x : ℝ) (hx : |x| < 1) (y : ℝ) : fpog (fR (1 / Real.pi)) x y = if |y| ≤ √(1 - x ^ 2) then 1 / (2 * √(1 - x ^ 2)) else 0 := by
  (((have h0 : 0 < 1 - x ^ 2 := by linarith [(sq_lt_one_iff_abs_lt_one x).mpr hx]); have h1 := Real.sqrt_pos.mpr h0); (have h2 : x ^ 2 + y ^ 2 ≤ 1 ↔ |y| ≤ √(1 - x ^ 2) := by rw [Real.le_sqrt (abs_nonneg y) h0.le, sq_abs]; constructor <;> intro h <;> linarith); rw [fpog, rezina_robna]; unfold fR); by_cases h : |y| ≤ √(1 - x ^ 2)
  (rw [ite_eq_left h, ite_eq_left (h2.mpr h)]; field_simp); (rw [ite_eq_right h, ite_eq_right (mt h2.mp h), zero_div])
example := rezina_pogojna 0.6 (by rw [abs_of_pos] <;> norm_num) 0.1
/-- pomozno -/ theorem R_Y (c y : ℝ) : fY (fR c) y = c * (2 * √(1 - y ^ 2)) := by rw [← (R_X c y).2]; unfold fX fY fR; simp only [add_comm]
/-- pomozno -/ theorem rezina_odv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (fR (1 / Real.pi))) : ¬IndepFun X Y P := by
  ((refine odvisni h (Ioo 0.8 1 ×ˢ Ioo 0.8 1) (isOpen_Ioo.prod isOpen_Ioo) ⟨(0.9, 0.9), by constructor <;> constructor <;> norm_num⟩ ?_); rintro ⟨x, y⟩ ⟨⟨h1, h2⟩, h3, h4⟩); (simp only at h1 h2 h3 h4; have p1 : 0 < √(1 - x ^ 2) := Real.sqrt_pos.mpr (by nlinarith)); have p2 : 0 < √(1 - y ^ 2) := Real.sqrt_pos.mpr (by nlinarith)
  (refine ⟨ite_eq_right (by simp only [not_le]; nlinarith), ?_⟩); simp only [(R_X _ _).2, R_Y]; positivity
/-- Koordinati drobca sta odvisni: v okolici točke (0,9; 0,9) je f = 0, produkt robnih pa pozitiven.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#rezina-odvisni
besedilo: »V vogalu, na primer pri $(0{,}9; 0{,}9)$ in v okolici, je $f = 0$, produkt $f_X(x)f_Y(y)$ pa je pozitiven. Zato sta koordinati drobca **odvisni**.« -/
theorem rezina_odvisni {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (fR (1 / Real.pi))) : ¬IndepFun X Y P ∧ ∀ᶠ z in 𝓝 ((0.9, 0.9) : ℝ × ℝ), fR (1 / Real.pi) z = 0 ∧ 0 < fX (fR (1 / Real.pi)) z.1 * fY (fR (1 / Real.pi)) z.2 := by
  ((refine ⟨rezina_odv h, ?_⟩; filter_upwards [(isOpen_Ioo.prod isOpen_Ioo : IsOpen (Ioo (0.8 : ℝ) 1 ×ˢ Ioo (0.8 : ℝ) 1)).mem_nhds ⟨by constructor <;> norm_num, by constructor <;> norm_num⟩]); rintro ⟨x, y⟩ ⟨⟨h1, h2⟩, h3, h4⟩); (simp only at h1 h2 h3 h4; have p1 : 0 < √(1 - x ^ 2) := Real.sqrt_pos.mpr (by nlinarith)); have p2 : 0 < √(1 - y ^ 2) := Real.sqrt_pos.mpr (by nlinarith)
  (refine ⟨ite_eq_right (by simp only [not_le]; nlinarith), ?_⟩); simp only [(R_X _ _).2, R_Y]; positivity
example := rezina_odvisni wR
/-- pomozno -/ theorem R_kv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (g : ℝ × ℝ → ℝ) (hg : Measurable g) (hb : ∀ z, f z ≠ 0 → |g z| ≤ 1) : Integrable fun z => g z * f z := by
  (((refine h.int.mono' (hg.mul h.gostota).aestronglyMeasurable (ae_of_all _ fun z => ?_)); rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (h.nenegativna z)]); by_cases h0 : f z = 0); (rw [h0, mul_zero]); (exact mul_le_of_le_one_left (h.nenegativna z) (hb z h0))
/-- pomozno -/ theorem liho (φ : ℝ → ℝ) (h : ∀ x, φ (-x) = -φ x) : ∫ x, φ x = 0 := by have h1 := integral_neg_eq_self φ volume; simp only [h, integral_neg] at h1; linarith
/-- pomozno -/ theorem rezina_K {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (fR (1 / Real.pi))) : MemLp X 2 P ∧ MemLp Y 2 P ∧ cov[X, Y; P] = 0 := by
  (have := h.mera; have hb : ∀ z : ℝ × ℝ, fR (1 / Real.pi) z ≠ 0 → z.1 ^ 2 + z.2 ^ 2 ≤ 1 := fun z hz => by by_contra h1; exact hz (ite_eq_right h1)); have b1 : ∀ z : ℝ × ℝ, fR (1 / Real.pi) z ≠ 0 → |z.1 ^ 2| ≤ 1 := fun z hz => by rw [abs_of_nonneg (sq_nonneg _)]; nlinarith [hb z hz, sq_nonneg z.2]
  (have b2 : ∀ z : ℝ × ℝ, fR (1 / Real.pi) z ≠ 0 → |z.2 ^ 2| ≤ 1 := fun z hz => by rw [abs_of_nonneg (sq_nonneg _)]; nlinarith [hb z hz, sq_nonneg z.1]); have b3 : ∀ z : ℝ × ℝ, fR (1 / Real.pi) z ≠ 0 → |z.1 * z.2| ≤ 1 := fun z hz => by rw [abs_le]; constructor <;> nlinarith [hb z hz, sq_nonneg (z.1 + z.2), sq_nonneg (z.1 - z.2)]
  ((have l1 : MemLp X 2 P := h.L2 Prod.fst measurable_fst (R_kv h _ (by fun_prop) b1)); have l2 : MemLp Y 2 P := h.L2 Prod.snd measurable_snd (R_kv h _ (by fun_prop) b2)); refine ⟨l1, l2, ?_⟩; rw [K_rac l1 l2]; have e1 : ∫ ω, X ω * Y ω ∂P = 0 := by
    ((rw [(e_funkcije h (fun z => z.1 * z.2) (by fun_prop) (R_kv h _ (by fun_prop) b3)).2]); refine (integral_congr_ae (ae_of_all _ fun x => liho _ fun y => ?_)).trans (by simp)); simp only [fR, neg_sq]; ring
  have e2 : ∫ ω, X ω ∂P = 0 := by
    ((rw [h.robna.E (fun x => x) measurable_id]); refine liho _ fun x => ?_); simp only [rezina_robna, neg_sq]; ring
  rw [e1, e2]; ring
/-- Na rezini je kovarianca 0, sredina vsake tetive je pri y = 0, koordinati pa sta vseeno odvisni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#rezina-kovarianca
besedilo: »Na rezini je zaradi simetrije $K(X, Y) = 0$ in tudi krivulja ne pomaga, saj je sredina vsake tetive pri $y = 0$. Koordinati sta vseeno odvisni« -/
theorem rezina_kov {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (fR (1 / Real.pi))) : cov[X, Y; P] = 0 ∧ (∀ x, ∫ y, y * fpog (fR (1 / Real.pi)) x y = 0) ∧ ¬IndepFun X Y P := by (refine ⟨(rezina_K h).2.2, fun x => liho _ fun y => ?_, rezina_odv h⟩); simp only [fpog, fR, neg_sq]; ring
example := rezina_kov wR
/-- Drobec na rezini: ρ = 0, koordinati pa sta odvisni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#napaka-ro-nic
besedilo: »Pri drobcu na rezini je $\rho = 0$, koordinati pa sta odvisni.« -/
theorem rezina_rho {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (fR (1 / Real.pi))) : rho P X Y = 0 ∧ ¬IndepFun X Y P := ⟨by rw [rho, (rezina_K h).2.2, zero_div], rezina_odv h⟩
example := rezina_rho wR

/-! ## Primer 3: prva in druga zahteva -/
/-- Gostota c·e^(−2y) na območju 0 < x < y. -/
noncomputable def f3 (c : ℝ) (z : ℝ × ℝ) : ℝ := if 0 < z.1 ∧ z.1 < z.2 then c * Real.exp (-(2 * z.2)) else 0
/-- pomozno -/ theorem f3_mer (c : ℝ) : Measurable (f3 c) := by unfold f3; exact Measurable.ite ((measurableSet_lt measurable_const measurable_fst).inter (measurableSet_lt measurable_fst measurable_snd)) (by fun_prop) measurable_const
/-- pomozno -/ theorem f3_nn (c : ℝ) (hc : 0 ≤ c) (z : ℝ × ℝ) : 0 ≤ f3 c z := by unfold f3; split_ifs <;> positivity
/-- Integral ∫₀^∞ y^m e^(−2y) dy = m!/2^(m+1).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#formula-gama
besedilo: »$\int_0^\infty y^m e^{-2y}\,dy = \dfrac{m!}{2^{m+1}}$« -/
theorem gama (m : ℕ) : ∫ y in Ioi (0 : ℝ), y ^ m * Real.exp (-(2 * y)) = (m.factorial : ℝ) / 2 ^ (m + 1) := by
  ((have h := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := m + 1) (r := 2) (by positivity) (by norm_num)); rw [Real.Gamma_nat_eq_factorial, add_sub_cancel_right] at h); (simp only [Real.rpow_natCast] at h; rw [h, show (m : ℝ) + 1 = ((m + 1 : ℕ) : ℝ) by push_cast; ring, Real.rpow_natCast, one_div, inv_pow]); ring
/-- pomozno -/ theorem gam (m : ℕ) (k : ℝ) (φ : ℝ → ℝ) (hφ : ∀ y, φ y = if 0 < y then k * (y ^ m * Real.exp (-(2 * y))) else 0) : Integrable φ ∧ ∫ y, φ y = k * ((m.factorial : ℝ) / 2 ^ (m + 1)) := by
  have e : φ = (Ioi 0).indicator fun y => k * (y ^ m * Real.exp (-(2 * y))) := by
    ext y; rw [hφ]; by_cases h : 0 < y; (rw [ite_eq_left h, Set.indicator_of_mem (show y ∈ Ioi 0 from h)]); (rw [ite_eq_right h, Set.indicator_of_notMem (show y ∉ Ioi 0 from h)])
  ((have h0 : IntegrableOn (fun y : ℝ => y ^ m * Real.exp (-(2 * y))) (Ioi 0) := by (by_contra h; have h1 := gama m; rw [integral_undef h] at h1; have : (0 : ℝ) < (m.factorial : ℝ) / 2 ^ (m + 1) := by positivity); linarith); rw [e, integrable_indicator_iff measurableSet_Ioi, integral_indicator measurableSet_Ioi, integral_const_mul, gama]); exact ⟨h0.const_mul k, rfl⟩
/-- pomozno -/ theorem ex2 (k y : ℝ) : HasDerivAt (fun y : ℝ => k * Real.exp (-(2 * y))) (-2 * k * Real.exp (-(2 * y))) y := by (have h : HasDerivAt (fun y : ℝ => -(2 * y)) (-2) y := by simpa using ((hasDerivAt_id y).const_mul 2).fun_neg); convert h.exp.const_mul k using 1; ring
/-- pomozno -/ theorem f3_X (c x : ℝ) (hc : 0 ≤ c) : Integrable (fun y => f3 c (x, y)) ∧ fX (f3 c) x = if 0 < x then c / 2 * Real.exp (-(2 * x)) else 0 := by
  unfold fX; by_cases h : 0 < x
  · (rw [ite_eq_left h]; have hL : Tendsto (fun y : ℝ => -(c / 2) * Real.exp (-(2 * y))) atTop (𝓝 (-(c / 2) * 0)) := (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop two_pos)).const_mul _); have h1 := hJ x (-(c / 2) * 0) (fun y => f3 c (x, y)) (fun y => c * Real.exp (-(2 * y))) (fun y => -(c / 2) * Real.exp (-(2 * y)))
      (fun y => by simp only [f3, h, true_and]) (fun y => by convert ex2 (-(c / 2)) y using 1; ring) (fun y _ => by positivity) hL
    exact ⟨h1.1, h1.2.trans (by ring)⟩
  · rw [ite_eq_right h, show (fun y => f3 c (x, y)) = fun _ => 0 from funext fun y => by simp [f3, h]]; simp
/-- pomozno -/ theorem f3_Y (c y : ℝ) : Integrable (fun x => f3 c (x, y)) ∧ fY (f3 c) y = if 0 < y then c * y * Real.exp (-(2 * y)) else 0 := by
  unfold fY; by_cases h : 0 < y
  · (rw [ite_eq_left h]; have h1 := hI 0 y h.le (fun x => f3 c (x, y)) (fun _ => c * Real.exp (-(2 * y))) (fun x => c * Real.exp (-(2 * y)) * x) (fun x _ => rfl) (fun x => by simpa using (hasDerivAt_id x).const_mul (c * Real.exp (-(2 * y)))) continuous_const); exact ⟨h1.1, h1.2.trans (by ring)⟩
  · rw [ite_eq_right h, show (fun x => f3 c (x, y)) = fun _ => 0 from funext fun x => by unfold f3; exact ite_eq_right fun h1 => h (h1.1.trans h1.2)]; simp
/-- pomozno -/ theorem f3_ena (c : ℝ) (hc : 0 ≤ c) : ∫ z, f3 c z = c / 4 := by (have g := gam 0 (c / 2) (fX (f3 c)) fun x => by rw [(f3_X c x hc).2]; simp); exact ((fub (f3 c) _ (f3_mer c) (f3_nn c hc) (ae_of_all _ fun x => (f3_X c x hc).1) (ae_of_all _ fun x => rfl) g.1).2.trans g.2).trans (by norm_num; ring)
/-- pomozno -/ theorem w3 : Zvezna (volume.withDensity fun x => ENNReal.ofReal (f3 4 x)) (fun z : ℝ × ℝ => (z.1, z.2)) (f3 4) := zZ _ (f3_mer _) (f3_nn _ (by norm_num)) (by rw [f3_ena _ (by norm_num)]; norm_num)
/-- Funkcija c·e^(−2y) na 0 < x < y je (pri c ≥ 0) skupna gostota natanko pri c = 4; tak par obstaja.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-podatki
besedilo: »Strežnik beleži čas $X$ prve in čas $Y$ druge zahteve, merjeno v minutah od zagona. Skupna gostota je $f(x, y) = c\,e^{-2y}$ za $0 < x < y$ in $0$ drugod. (a) Določi $c$. (b) Izračunaj robni gostoti in presodi neodvisnost. (c) Izračunaj $\rho(X, Y)$. (d) Kolikšna je verjetnost, da med zahtevama mine več kot minuta?« -/
theorem primer3_podatki (c : ℝ) (hc : 0 ≤ c) : (∃ (P : Measure (ℝ × ℝ)), Zvezna P (fun z => (z.1, z.2)) (f3 c)) ↔ c = 4 := by
  constructor; (rintro ⟨P, h⟩; have := h.ena; rw [f3_ena c hc] at this; linarith); (rintro rfl; exact ⟨_, w3⟩)
example := primer3_podatki 4 (by norm_num)
/-- (a) Pri danem y integriramo po x od 0 do y; dobimo c/4 = 1, torej c = 4.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-c
besedilo: »(a) Pri danem $y$ gre $x$ od $0$ do $y$, zato je $\int_0^\infty c\,y\,e^{-2y}\,dy = \frac{c}{4} = 1$ in $c = 4$.« -/
theorem primer3_c (c : ℝ) : (∀ y, 0 < y → ∫ x, f3 c (x, y) = c * y * Real.exp (-(2 * y))) ∧ ∫ y in Ioi (0 : ℝ), c * y * Real.exp (-(2 * y)) = c / 4 ∧ (c / 4 = 1 ↔ c = 4) := by
  ((refine ⟨fun y hy => by have := (f3_Y c y).2; rwa [ite_eq_left hy] at this, ?_, by constructor <;> intro h <;> linarith⟩); have h := gama 1); simp only [mul_assoc]; rw [integral_const_mul]; simp only [pow_one] at h; rw [h]; norm_num; ring
example := (primer3_c 4).1 1 one_pos
/-- (b) Robna gostota prvega časa.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-fx
besedilo: »$$f_X(x) = \int_x^\infty 4e^{-2y}\,dy = 2e^{-2x}, \quad x > 0$$« -/
theorem primer3_fX (x : ℝ) (hx : 0 < x) : fX (f3 4) x = ∫ y in Ioi x, 4 * Real.exp (-(2 * y)) ∧ fX (f3 4) x = 2 * Real.exp (-(2 * x)) := by
  constructor; ((rw [← integral_indicator measurableSet_Ioi]; refine integral_congr_ae (ae_of_all _ fun y => ?_)); by_cases h : x < y <;> simp [f3, hx, h]); (rw [(f3_X 4 x (by norm_num)).2, ite_eq_left hx]; norm_num)
example := primer3_fX 1 one_pos
/-- (b) Robna gostota drugega časa.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-fy
besedilo: »$f_Y(y) = 4y\,e^{-2y}$ za $y > 0$.« -/
theorem primer3_fY (y : ℝ) (hy : 0 < y) : fY (f3 4) y = 4 * y * Real.exp (-(2 * y)) := by rw [(f3_Y 4 y).2, ite_eq_left hy]
example := primer3_fY 1 one_pos
/-- pomozno -/ theorem f3_odv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : ¬IndepFun X Y P := by
  (((refine odvisni h (Ioo 1 2 ×ˢ Ioo 0 1) (isOpen_Ioo.prod isOpen_Ioo) ⟨(3 / 2, 1 / 2), by constructor <;> constructor <;> norm_num⟩ ?_); rintro ⟨x, y⟩ ⟨⟨h1, h2⟩, h3, h4⟩); (simp only at h1 h2 h3 h4; refine ⟨ite_eq_right fun h5 => by simp only at h5; linarith [h5.2], ?_⟩); simp only [(f3_X 4 x (by norm_num)).2, (f3_Y 4 y).2]); rw [ite_eq_left (by linarith), ite_eq_left h3]; positivity
/-- Spremenljivki sta odvisni: pod premico y = x je f = 0, robni gostoti pa sta pozitivni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-odvisni
besedilo: »Spremenljivki sta odvisni. Izraz $4e^{-2y}$ je sicer videti kot produkt, a velja samo nad premico $y = x$; pod njo je $f = 0$, robni gostoti pa sta pozitivni.« -/
theorem primer3_odvisni {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : ¬IndepFun X Y P ∧ ∀ x y, 0 < y → y < x → f3 4 (x, y) = 0 ∧ 0 < fX (f3 4) x ∧ 0 < fY (f3 4) y := by
  (refine ⟨f3_odv h, fun x y hy hx => ⟨ite_eq_right fun h5 => by simp only at h5; linarith [h5.2], ?_, ?_⟩⟩); (rw [(primer3_fX x (hy.trans hx)).2]; positivity); (rw [primer3_fY y hy]; positivity)
example := primer3_odvisni w3
/-- Gostota na 0 < x < y na vsej ravnini ni oblike g(x)h(y).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#napaka-obmocje
besedilo: »$f(x, y) = 4e^{-2y}$ za $0 < x < y$ ni oblike $g(x)h(y)$ na vsej ravnini.« -/
theorem napaka_obmocje : ¬∃ g k : ℝ → ℝ, ∀ x y, f3 4 (x, y) = g x * k y := by rintro ⟨g, k, h⟩; exact f3_odv w3 (razcep w3 g k h)
/-- pomozno -/ theorem f3_mom {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : MemLp X 2 P ∧ MemLp Y 2 P ∧ ∫ ω, X ω ∂P = 1 / 2 ∧ ∫ ω, X ω ^ 2 ∂P = 1 / 2 ∧ ∫ ω, Y ω ∂P = 1 ∧ ∫ ω, Y ω ^ 2 ∂P = 3 / 2 ∧ ∫ ω, X ω * Y ω ∂P = 3 / 4 := by
  (have hx := h.robna; have hy := h.robnaY; have x1 := gam 1 2 (fun x => x * fX (f3 4) x) fun x => by rw [(f3_X 4 x (by norm_num)).2]; split_ifs <;> ring); have x2 := gam 2 2 (fun x => x ^ 2 * fX (f3 4) x) fun x => by rw [(f3_X 4 x (by norm_num)).2]; split_ifs <;> ring
  ((have y1 := gam 2 4 (fun y => y * fY (f3 4) y) fun x => by rw [(f3_Y 4 x).2]; split_ifs <;> ring); have y2 := gam 3 4 (fun y => y ^ 2 * fY (f3 4) y) fun x => by rw [(f3_Y 4 x).2]; split_ifs <;> ring); have xy : ∫ ω, X ω * Y ω ∂P = 3 / 4 := by
    (have g := gam 3 2 (fun y => if 0 < y then 2 * (y ^ 3 * Real.exp (-(2 * y))) else 0) fun y => rfl); have hz : ∀ y, Integrable (fun x => x * y * f3 4 (x, y)) ∧ ∫ x, x * y * f3 4 (x, y) = if 0 < y then 2 * (y ^ 3 * Real.exp (-(2 * y))) else 0 := fun y => by
      by_cases hy0 : 0 < y
      · (rw [ite_eq_left hy0]; have h1 := hI 0 y hy0.le (fun x => x * y * f3 4 (x, y)) (fun x => 4 * y * Real.exp (-(2 * y)) * x) (fun x => 4 * y * Real.exp (-(2 * y)) * (x ^ 2 / 2)) (fun x _ => by unfold f3; split_ifs <;> ring) (fun x => by convert ((hasDerivAt_pow 2 x).div_const 2).const_mul (4 * y * Real.exp (-(2 * y))) using 1; simp) (by fun_prop)); exact ⟨h1.1, h1.2.trans (by ring)⟩
      · rw [ite_eq_right hy0, show (fun x => x * y * f3 4 (x, y)) = fun _ => 0 from funext fun x => by unfold f3; rw [ite_eq_right fun h1 => hy0 (h1.1.trans h1.2), mul_zero]]; simp
    have h1 := fub (fun z => z.2 * z.1 * f3 4 (z.2, z.1)) _ (by have := (f3_mer 4).comp measurable_swap; exact (by fun_prop : Measurable fun z : ℝ × ℝ => z.2 * z.1).mul this) (fun z => by unfold f3; split_ifs with h2 <;> [skip; simp]; have := h2.1; have := h2.1.trans h2.2; simp only at *; positivity) (ae_of_all _ fun y => (hz y).1) (ae_of_all _ fun y => (hz y).2) g.1
    rw [h.obrni.E (fun z => z.2 * z.1) (by fun_prop), h1.2, g.2]; norm_num [Nat.factorial]
  (refine ⟨hx.L2 (fun x => x) measurable_id x2.1, hy.L2 (fun x => x) measurable_id y2.1, ?_, ?_, ?_, ?_, xy⟩); (rw [hx.E (fun x => x) measurable_id, x1.2]; norm_num); (rw [hx.E (fun x => x ^ 2) (by fun_prop), x2.2]; norm_num [Nat.factorial]); (rw [hy.E (fun x => x) measurable_id, y1.2]; norm_num [Nat.factorial]); (rw [hy.E (fun x => x ^ 2) (by fun_prop), y2.2]; norm_num [Nat.factorial])
/-- pomozno -/ theorem f3_DK {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : Var[X; P] = 1 / 4 ∧ Var[Y; P] = 1 / 2 ∧ cov[X, Y; P] = 1 / 4 := by have := h.mera; obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := f3_mom h; rw [D_rac h1, D_rac h2, K_rac h1 h2, h3, h4, h5, h6, h7]; norm_num
/-- X je eksponentna z λ = 2.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-x
besedilo: »(c) $X$ je eksponentna z $\lambda = 2$, zato je $E(X) = \frac{1}{2}$ in $D(X) = \frac{1}{4}$.« -/
theorem primer3_X {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : (∀ x, fX (f3 4) x = if 0 < x then 2 * Real.exp (-(2 * x)) else 0) ∧ ∫ ω, X ω ∂P = 1 / 2 ∧ Var[X; P] = 1 / 4 := ⟨fun x => by rw [(f3_X 4 x (by norm_num)).2]; norm_num, (f3_mom h).2.2.1, (f3_DK h).1⟩
example := primer3_X w3
/-- Momenta in disperzija drugega časa.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-y
besedilo: »$E(Y) = \int_0^\infty 4y^2e^{-2y}\,dy = 1$ in $E(Y^2) = \int_0^\infty 4y^3e^{-2y}\,dy = \frac{3}{2}$, torej $D(Y) = \frac{1}{2}$.« -/
theorem primer3_Y {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : ∫ ω, Y ω ∂P = 1 ∧ ∫ y in Ioi (0 : ℝ), 4 * (y ^ 2 * Real.exp (-(2 * y))) = 1 ∧ ∫ ω, Y ω ^ 2 ∂P = 3 / 2 ∧ ∫ y in Ioi (0 : ℝ), 4 * (y ^ 3 * Real.exp (-(2 * y))) = 3 / 2 ∧ Var[Y; P] = 1 / 2 := by
  refine ⟨(f3_mom h).2.2.2.2.1, ?_, (f3_mom h).2.2.2.2.2.1, ?_, (f3_DK h).2.1⟩ <;> rw [integral_const_mul, gama] <;> norm_num [Nat.factorial]
example := primer3_Y w3
/-- E(XY) in kovarianca.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-kovarianca
besedilo: »Najprej integriramo po $x$: $E(XY) = \int_0^\infty 4y\,e^{-2y} \cdot \frac{y^2}{2}\,dy = \int_0^\infty 2y^3e^{-2y}\,dy = \frac{3}{4}$. Zato je $K(X, Y) = \frac{3}{4} - \frac{1}{2} = \frac{1}{4}$.« -/
theorem primer3_K {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : ∫ ω, X ω * Y ω ∂P = 3 / 4 ∧ ∫ y in Ioi (0 : ℝ), 2 * (y ^ 3 * Real.exp (-(2 * y))) = 3 / 4 ∧ cov[X, Y; P] = 3 / 4 - 1 / 2 ∧ (3 / 4 - 1 / 2 : ℝ) = 1 / 4 := by
  (refine ⟨(f3_mom h).2.2.2.2.2.2, ?_, (f3_DK h).2.2.trans (by norm_num), by norm_num⟩); rw [integral_const_mul, gama]; norm_num [Nat.factorial]
example := primer3_K w3
/-- pomozno -/ theorem koren2 : 0.7071 < 1 / √(2 : ℝ) ∧ 1 / √(2 : ℝ) < 0.70711 := by
  ((have h0 : 0 < √(2 : ℝ) := by positivity); rw [lt_div_iff₀ h0, div_lt_iff₀ h0]); constructor <;> nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
/-- pomozno -/ theorem f3_rho {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : rho P X Y = 1 / √2 := by (obtain ⟨h1, h2, h3⟩ := f3_DK h; rw [rho, h1, h2, h3, show (1 / 4 : ℝ) = (1 / 2) ^ 2 by norm_num, Real.sqrt_sq (by norm_num), one_div 2, Real.sqrt_inv]); field_simp; norm_num
/-- Korelacijski koeficient obeh časov.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-ro
besedilo: »$\rho = \dfrac{1/4}{\sqrt{1/4 \cdot 1/2}} = \dfrac{1}{\sqrt 2} \approx 0{,}707$.« -/
theorem primer3_rho {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : rho P X Y = (1 / 4) / √(1 / 4 * (1 / 2)) ∧ rho P X Y = 1 / √2 ∧ |rho P X Y - 0.707| < 0.0005 := by (obtain ⟨h1, h2, h3⟩ := f3_DK h; refine ⟨by rw [rho, h1, h2, h3, Real.sqrt_mul (by norm_num)], f3_rho h, ?_⟩); rw [f3_rho h, abs_lt]; constructor <;> linarith [koren2.1, koren2.2]
example := primer3_rho w3
/-- pomozno -/ theorem e2 : 0.1353 < Real.exp (-2) ∧ Real.exp (-2) < 0.13534 := by
  ((have h : Real.exp (-2) = Real.exp (-1) ^ 2 := by rw [← Real.exp_nat_mul]; norm_num); have h1 := Real.exp_neg_one_gt_d9; have h2 := Real.exp_neg_one_lt_d9); rw [h]; constructor <;> nlinarith
/-- pomozno -/ theorem f3_razmik {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) (t : ℝ) (ht : 0 ≤ t) : P.real {ω | t < Y ω - X ω} = Real.exp (-(2 * t)) := by
  (have hm : MeasurableSet {z : ℝ × ℝ | t < z.2 - z.1} := measurableSet_lt measurable_const (by fun_prop)); refine (h.ver {z : ℝ × ℝ | t < z.2 - z.1} hm).trans ?_
  (rw [← integral_indicator hm]; have g := gam 0 (2 * Real.exp (-(2 * t))) (fun x => if 0 < x then 2 * Real.exp (-(2 * (x + t))) else 0) fun x => by rw [show -(2 * (x + t)) = -(2 * t) + -(2 * x) by ring, Real.exp_add]; split_ifs <;> ring); have hs : ∀ x, Integrable (fun y => ({z : ℝ × ℝ | t < z.2 - z.1}.indicator (f3 4)) (x, y)) ∧
      ∫ y, ({z : ℝ × ℝ | t < z.2 - z.1}.indicator (f3 4)) (x, y) = if 0 < x then 2 * Real.exp (-(2 * (x + t))) else 0 := fun x => by
    by_cases hx : 0 < x
    · (rw [ite_eq_left hx]; have hL : Tendsto (fun y : ℝ => -2 * Real.exp (-(2 * y))) atTop (𝓝 (-2 * 0)) := (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop two_pos)).const_mul _); have h1 := hJ (x + t) (-2 * 0) (fun y => ({z : ℝ × ℝ | t < z.2 - z.1}.indicator (f3 4)) (x, y)) (fun y => 4 * Real.exp (-(2 * y))) (fun y => -2 * Real.exp (-(2 * y))) (fun y => by
          (have e : (x, y) ∈ {z : ℝ × ℝ | t < z.2 - z.1} ↔ x + t < y := by simp only [Set.mem_ofPred_eq]; constructor <;> intro h <;> linarith); by_cases h2 : x + t < y
          · rw [Set.indicator_of_mem (e.mpr h2), ite_eq_left h2]; exact ite_eq_left ⟨hx, by simp only; linarith⟩
          · rw [Set.indicator_of_notMem (mt e.mp h2), ite_eq_right h2]) (fun y => by convert ex2 (-2) y using 1; ring) (fun y _ => by positivity) hL
      exact ⟨h1.1, h1.2.trans (by ring)⟩
    · rw [ite_eq_right hx, show (fun y => ({z : ℝ × ℝ | t < z.2 - z.1}.indicator (f3 4)) (x, y)) = fun _ => 0 from funext fun y => by
        by_cases h2 : (x, y) ∈ {z : ℝ × ℝ | t < z.2 - z.1}
        · rw [Set.indicator_of_mem h2]; exact ite_eq_right fun h3 => hx h3.1
        · rw [Set.indicator_of_notMem h2]]; simp
  (have h1 := fub _ _ ((f3_mer 4).indicator hm) (indicator_nonneg fun z _ => f3_nn 4 (by norm_num) z) (ae_of_all _ fun x => (hs x).1) (ae_of_all _ fun x => (hs x).2) g.1); rw [h1.2, g.2]; norm_num; ring
/-- (d) Verjetnost, da med zahtevama mine več kot minuta.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-razmik
besedilo: »$$P(Y - X > 1) = \int_0^\infty 2e^{-2(x + 1)}\,dx = e^{-2} \approx 0{,}135$$« -/
theorem primer3_razmik {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : P.real {ω | 1 < Y ω - X ω} = Real.exp (-2) ∧ ∫ x in Ioi (0 : ℝ), 2 * Real.exp (-(2 * (x + 1))) = Real.exp (-2) ∧ |P.real {ω | 1 < Y ω - X ω} - 0.135| < 0.0005 := by
  ((have h1 : P.real {ω | 1 < Y ω - X ω} = Real.exp (-2) := by rw [f3_razmik h 1 zero_le_one]; norm_num); refine ⟨h1, ?_, ?_⟩); ((have h2 := gama 0; simp only [pow_zero, one_mul] at h2; simp only [show ∀ x : ℝ, -(2 * (x + 1)) = -2 + -(2 * x) by intro x; ring, Real.exp_add]); rw [integral_const_mul, integral_const_mul, h2]; norm_num; ring); (rw [h1, abs_lt]; constructor <;> linarith [e2.1, e2.2])
example := primer3_razmik w3
/-- Pogoj Y − X > 1 pomeni y > x + 1; razmik sam je eksponenten z λ = 2.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-pogoj
besedilo: »(d) Pogoj je $y > x + 1$:« -/
theorem primer3_pogoj {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : (∀ x y : ℝ, 1 < y - x ↔ y > x + 1) ∧ ∀ t, 0 ≤ t → P.real {ω | t < Y ω - X ω} = Real.exp (-(2 * t)) := ⟨fun x y => by constructor <;> intro h <;> linarith, f3_razmik h⟩
example := (primer3_pogoj w3).2 1 zero_le_one
/-- Odgovor in kontrola K(X, Y) = D(X).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer3-odgovor
besedilo: »Odgovor: $c = 4$, spremenljivki sta odvisni, $\rho \approx 0{,}71$, več kot minuta med zahtevama mine z verjetnostjo $13{,}5\,\%$. Kontrola: $K(X, Y) = D(X)$, kar pričakujemo, če je drugi čas vsota prvega in neodvisnega razmika.« -/
theorem primer3_odgovor {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f3 4)) : ¬IndepFun X Y P ∧ |rho P X Y - 0.71| < 0.005 ∧
    |P.real {ω | 1 < Y ω - X ω} * 100 - 13.5| < 0.05 ∧ cov[X, Y; P] = Var[X; P] := by
  (refine ⟨f3_odv h, ?_, ?_, by rw [(f3_DK h).1, (f3_DK h).2.2]⟩); (rw [f3_rho h, abs_lt]; constructor <;> linarith [koren2.1, koren2.2]); (rw [(primer3_razmik h).1, abs_lt]; constructor <;> linarith [e2.1, e2.2])
example := primer3_odgovor w3

/-! ## Naloga 1, naloga 2 b in trikotnik iz kviza -/
/-- pomozno -/ theorem tri_mer (p : ℝ × ℝ → Prop) (hp : MeasurableSet {z | p z}) [DecidablePred p] (g : ℝ × ℝ → ℝ) (hg : Continuous g) : Measurable fun z => if p z then g z else 0 := Measurable.ite hp hg.measurable measurable_const
/-- Gostota c·x·y na trikotniku x > 0, y > 0, x + y < 1. -/
noncomputable def f1 (c : ℝ) (z : ℝ × ℝ) : ℝ := if 0 < z.1 ∧ 0 < z.2 ∧ z.1 + z.2 < 1 then c * (z.1 * z.2) else 0
/-- pomozno -/ theorem f1_mer (c : ℝ) : Measurable (f1 c) := tri_mer _ ((measurableSet_lt measurable_const measurable_fst).inter ((measurableSet_lt measurable_const measurable_snd).inter (measurableSet_lt (by fun_prop : Measurable fun z : ℝ × ℝ => z.1 + z.2) measurable_const))) (fun z => c * (z.1 * z.2)) (by fun_prop)
/-- pomozno -/ theorem f1_nn (c : ℝ) (hc : 0 ≤ c) (z : ℝ × ℝ) : 0 ≤ f1 c z := by unfold f1; split_ifs with h <;> [skip; exact le_rfl]; have := h.1; have := h.2.1; positivity
/-- Pomožno: momenti x^i (y^j) čez trikotnik x + y < s, najprej po y.
pomozno -/
theorem f1_I (c s : ℝ) (hs : s ≤ 1) (i j : ℕ) (x : ℝ) : Integrable (fun y => if x + y ≤ s then x ^ i * y ^ j * f1 c (x, y) else 0) ∧ ∫ y, (if x + y ≤ s then x ^ i * y ^ j * f1 c (x, y) else 0) = if 0 < x ∧ x < s then c * x ^ (i + 1) * (s - x) ^ (j + 2) / (j + 2) else 0 := by
  by_cases hx : 0 < x ∧ x < s
  · rw [ite_eq_left hx]; have h1 := hI 0 (s - x) (by linarith) (fun y => if x + y ≤ s then x ^ i * y ^ j * f1 c (x, y) else 0) (fun y => c * x ^ (i + 1) * y ^ (j + 1)) (fun y => c * x ^ (i + 1) * (y ^ (j + 2) / (j + 2))) (fun y hy => by
        by_cases h2 : 0 < y ∧ y < s - x
        · rw [ite_eq_left h2, ite_eq_left (by linarith), f1, ite_eq_left ⟨hx.1, h2.1, by simp only; linarith⟩]; ring
        · (rw [ite_eq_right h2]; split_ifs with h3 <;> [skip; rfl]); rw [f1, ite_eq_right fun h4 => h2 ⟨h4.2.1, lt_of_le_of_ne (by linarith) hy⟩, mul_zero]) (fun y => by
        convert ((hasDerivAt_pow (j + 2) y).div_const (j + 2)).const_mul (c * x ^ (i + 1)) using 1; push_cast; field_simp) (by fun_prop)
    exact ⟨h1.1, h1.2.trans (by rw [zero_pow (by omega)]; ring)⟩
  · (have e : (fun y => if x + y ≤ s then x ^ i * y ^ j * f1 c (x, y) else 0) = fun _ => 0 := funext fun y => by (split_ifs with h3 <;> [skip; rfl]); rw [f1, ite_eq_right fun h4 => hx ⟨h4.1, by have := h4.2.1; simp only at this; linarith⟩, mul_zero]); rw [ite_eq_right hx, e]; simp
/-- pomozno -/ theorem f1_II (c s : ℝ) (hc : 0 ≤ c) (hs0 : 0 ≤ s) (hs : s ≤ 1) (i j : ℕ) (G g : ℝ → ℝ) (hG : ∀ x, HasDerivAt G (g x) x) (hg : ∀ x, g x = c * x ^ (i + 1) * (s - x) ^ (j + 2) / (j + 2)) : Integrable (fun z : ℝ × ℝ => if z.1 + z.2 ≤ s then z.1 ^ i * z.2 ^ j * f1 c z else 0) ∧ ∫ z : ℝ × ℝ, (if z.1 + z.2 ≤ s then z.1 ^ i * z.2 ^ j * f1 c z else 0) = G s - G 0 := by
  (have hc' : Continuous g := by rw [show g = fun x => c * x ^ (i + 1) * (s - x) ^ (j + 2) / (j + 2) from funext hg]; fun_prop); have h1 := hI 0 s hs0 (fun x => if 0 < x ∧ x < s then c * x ^ (i + 1) * (s - x) ^ (j + 2) / (j + 2) else 0) g G (fun x _ => by rw [hg]) hG hc'
  (have hm : Measurable fun z : ℝ × ℝ => if z.1 + z.2 ≤ s then z.1 ^ i * z.2 ^ j * f1 c z else 0 := Measurable.ite (measurableSet_le (by fun_prop) measurable_const) ((by fun_prop : Measurable fun z : ℝ × ℝ => z.1 ^ i * z.2 ^ j).mul (f1_mer c)) measurable_const); have h2 := fub _ _ hm (fun z => by
    ((split_ifs <;> [skip; exact le_rfl]); unfold f1; split_ifs with h <;> [skip; simp]); have := h.1; have := h.2.1; positivity) (ae_of_all _ fun x => (f1_I c s hs i j x).1) (ae_of_all _ fun x => (f1_I c s hs i j x).2) h1.1
  exact ⟨h2.1, h2.2.trans h1.2⟩
/-- pomozno -/ theorem f1_vse (c : ℝ) (i j : ℕ) : (fun z : ℝ × ℝ => if z.1 + z.2 ≤ 1 then z.1 ^ i * z.2 ^ j * f1 c z else 0) = fun z => z.1 ^ i * z.2 ^ j * f1 c z := by (ext z; split_ifs with h <;> [rfl; skip]); rw [f1, ite_eq_right fun h1 => h h1.2.2.le, mul_zero]
/-- pomozno -/ theorem pol (a b d e k l : ℝ) (x : ℝ) : HasDerivAt (fun x : ℝ => a * x ^ 2 + b * x ^ 3 + d * x ^ 4 + e * x ^ 5 + k * x ^ 6 + l) (2 * a * x + 3 * b * x ^ 2 + 4 * d * x ^ 3 + 5 * e * x ^ 4 + 6 * k * x ^ 5) x := by
  have h := (((((hasDerivAt_pow 2 x).const_mul a).add ((hasDerivAt_pow 3 x).const_mul b)).add ((hasDerivAt_pow 4 x).const_mul d)).add ((hasDerivAt_pow 5 x).const_mul e)).add ((hasDerivAt_pow 6 x).const_mul k); convert h.add_const l using 1; push_cast; ring
/-- pomozno -/ theorem polI (a b d e k s : ℝ) (g : ℝ → ℝ) (hg : ∀ x, g x = 2 * a * x + 3 * b * x ^ 2 + 4 * d * x ^ 3 + 5 * e * x ^ 4 + 6 * k * x ^ 5) : ∫ x in (0 : ℝ)..s, g x = a * s ^ 2 + b * s ^ 3 + d * s ^ 4 + e * s ^ 5 + k * s ^ 6 := by
  (have hc : Continuous g := by rw [show g = _ from funext hg]; fun_prop); rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => (pol a b d e k 0 x).congr_deriv (hg x).symm) (hc.intervalIntegrable _ _)]; ring
/-- pomozno -/ theorem f1_ena (c : ℝ) (hc : 0 ≤ c) : ∫ z, f1 c z = c / 24 := by (have h := (f1_II c 1 hc zero_le_one le_rfl 0 0 _ _ (pol (c / 4) (-(c / 3)) (c / 8) 0 0 0) fun x => by ring).2); rw [f1_vse] at h; simp only [pow_zero, one_mul] at h; rw [h]; ring
/-- pomozno -/ theorem w1 : Zvezna (volume.withDensity fun x => ENNReal.ofReal (f1 24 x)) (fun z : ℝ × ℝ => (z.1, z.2)) (f1 24) := zZ _ (f1_mer _) (f1_nn _ (by norm_num)) (by rw [f1_ena _ (by norm_num)]; norm_num)
/-- pomozno -/ theorem f1_X (c x : ℝ) : fX (f1 c) x = if 0 < x ∧ x < 1 then c * (x * (1 - x) ^ 2 / 2) else 0 := by (have h := (f1_I c 1 le_rfl 0 0 x).2; have e : (fun y => if x + y ≤ 1 then x ^ 0 * y ^ 0 * f1 c (x, y) else 0) = fun y => f1 c (x, y) := by have := f1_vse c 0 0; ext y; have h1 := congrFun this (x, y); simp only at h1; rw [h1]; simp); rw [e] at h; unfold fX; rw [h]; split_ifs <;> [push_cast; rfl]; ring
/-- pomozno -/ theorem f1_Y (c y : ℝ) : fY (f1 c) y = fX (f1 c) y := by unfold fX fY f1; congr 1; ext x; simp only [add_comm y x, mul_comm y x, and_left_comm]
/-- (a) Konstanta: notranji integral je x(1 − x)²/2, zunanji 1/24, torej c = 24 (in s tem c je f res gostota).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-c
besedilo: »(a) $\int_0^{1-x} xy\,dy = \frac{x(1-x)^2}{2}$ in $\int_0^1 \frac{x(1-x)^2}{2}\,dx = \frac{1}{24}$, zato je $c = 24$.« -/
theorem naloga1_c : (∀ x, 0 < x → x < 1 → ∫ y in (0 : ℝ)..(1 - x), x * y = x * (1 - x) ^ 2 / 2) ∧ ∫ x in (0 : ℝ)..1, x * (1 - x) ^ 2 / 2 = 1 / 24 ∧ ∀ c : ℝ, 0 ≤ c → ((∃ P : Measure (ℝ × ℝ), Zvezna P (fun z => (z.1, z.2)) (f1 c)) ↔ c = 24) := by
  (refine ⟨fun x _ _ => by rw [intervalIntegral.integral_const_mul, integral_id]; ring, ?_, fun c hc => ⟨?_, ?_⟩⟩); (rw [polI (1 / 4) (-(1 / 3)) (1 / 8) 0 0 1 _ fun x => by ring]; norm_num); (rintro ⟨P, h⟩; have := h.ena; rw [f1_ena c hc] at this; linarith); (rintro rfl; exact ⟨_, w1⟩)
example := naloga1_c.1 0.5 (by norm_num) (by norm_num)
example := naloga1_c.2.2 24 (by norm_num)
/-- (a) Robni gostoti.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-robni
besedilo: »Robna gostota je $f_X(x) = 12x(1-x)^2$ za $0 < x < 1$. Zaradi simetrije je $f_Y(y) = 12y(1-y)^2$.« -/
theorem naloga1_robni (t : ℝ) (h0 : 0 < t) (h1 : t < 1) : fX (f1 24) t = 12 * t * (1 - t) ^ 2 ∧ fY (f1 24) t = 12 * t * (1 - t) ^ 2 := by rw [f1_Y, f1_X, ite_eq_left ⟨h0, h1⟩]; constructor <;> ring
example := naloga1_robni 0.5 (by norm_num) (by norm_num)
/-- (a) V zgornjem desnem delu kvadrata je f = 0, produkt robnih pozitiven: spremenljivki sta odvisni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-odvisni
besedilo: »v točkah z $x + y > 1$ znotraj enotskega kvadrata je $f = 0$, produkt robnih pa pozitiven. Spremenljivki sta odvisni.« -/
theorem naloga1_odv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : ¬IndepFun X Y P ∧ ∀ x y : ℝ, 0 < x → x < 1 → 0 < y → y < 1 → 1 < x + y → f1 24 (x, y) = 0 ∧ 0 < fX (f1 24) x * fY (f1 24) y := by
  have k : ∀ x y : ℝ, 0 < x → x < 1 → 0 < y → y < 1 → 1 < x + y → f1 24 (x, y) = 0 ∧ 0 < fX (f1 24) x * fY (f1 24) y := by
    ((intro x y hx hx1 hy hy1 hs; refine ⟨ite_eq_right fun h1 => by have := h1.2.2; simp only at this; linarith, ?_⟩); rw [(naloga1_robni x hx hx1).1, (naloga1_robni y hy hy1).2]); have := pow_pos (sub_pos.mpr hx1) 2; have := pow_pos (sub_pos.mpr hy1) 2; positivity
  ((refine ⟨odvisni h (Ioo (1 / 2) 1 ×ˢ Ioo (1 / 2) 1) (isOpen_Ioo.prod isOpen_Ioo) ⟨(3 / 4, 3 / 4), by constructor <;> constructor <;> norm_num⟩ ?_, k⟩); rintro ⟨x, y⟩ ⟨⟨h1, h2⟩, h3, h4⟩); simp only at h1 h2 h3 h4; exact k x y (by linarith) h2 (by linarith) h4 (by linarith)
example := naloga1_odv w1
/-- pomozno -/ theorem f1_E {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) (i j : ℕ) (G g : ℝ → ℝ) (hG : ∀ x, HasDerivAt G (g x) x) (hg : ∀ x, g x = 24 * x ^ (i + 1) * (1 - x) ^ (j + 2) / (j + 2)) : Integrable (fun z : ℝ × ℝ => z.1 ^ i * z.2 ^ j * f1 24 z) ∧ ∫ ω, X ω ^ i * Y ω ^ j ∂P = G 1 - G 0 := by
  ((have h1 := f1_II 24 1 (by norm_num) zero_le_one le_rfl i j G g hG hg); rw [f1_vse] at h1); exact ⟨h1.1, (h.E (fun z => z.1 ^ i * z.2 ^ j) (by fun_prop)).trans h1.2⟩
/-- pomozno -/ theorem f1_mom {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : MemLp X 2 P ∧ ∫ ω, X ω ∂P = 2 / 5 ∧ ∫ ω, X ω ^ 2 ∂P = 1 / 5 ∧ ∫ ω, X ω * Y ω ∂P = 2 / 15 := by
  ((have a := f1_E h 1 0 _ _ (pol 0 4 (-6) (12 / 5) 0 0) fun x => by push_cast; ring); have b := f1_E h 2 0 _ _ (pol 0 0 3 (-(24 / 5)) 2 0) fun x => by push_cast; ring); (have d := f1_E h 1 1 _ _ (pol 0 (8 / 3) (-6) (24 / 5) (-(4 / 3)) 0) fun x => by push_cast; ring); simp only [pow_zero, mul_one, pow_one] at a b d
  exact ⟨h.L2 Prod.fst measurable_fst b.1, a.2.trans (by norm_num), b.2.trans (by norm_num), d.2.trans (by norm_num)⟩
/-- pomozno -/ theorem f1_sim {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : Zvezna P (fun ω => (Y ω, X ω)) (f1 24) := by have h1 := h.obrni; rwa [show (fun z : ℝ × ℝ => f1 24 (z.2, z.1)) = f1 24 from funext fun z => by unfold f1; simp only [add_comm z.2 z.1, mul_comm z.2 z.1, and_left_comm]] at h1
/-- pomozno -/ theorem f1_DK {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : Var[X; P] = 1 / 25 ∧ Var[Y; P] = 1 / 25 ∧ cov[X, Y; P] = -(2 / 75) := by have := h.mera; obtain ⟨h1, h2, h3, h4⟩ := f1_mom h; obtain ⟨k1, k2, k3, -⟩ := f1_mom (f1_sim h); rw [D_rac h1, D_rac k1, K_rac h1 k1, h2, h3, h4, k2, k3]; norm_num
/-- (b) Momenta in disperzija, za obe spremenljivki enako.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-momenti
besedilo: »(b) $E(X) = \int_0^1 12x^2(1-x)^2\,dx = \frac{2}{5}$ in $E(X^2) = \int_0^1 12x^3(1-x)^2\,dx = \frac{1}{5}$. Zato je $D(X) = \frac{1}{5} - \frac{4}{25} = \frac{1}{25}$, enako za $Y$.« -/
theorem naloga1_mom {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : ∫ ω, X ω ∂P = 2 / 5 ∧ ∫ ω, X ω ^ 2 ∂P = 1 / 5 ∧ Var[X; P] = 1 / 5 - 4 / 25 ∧ (1 / 5 - 4 / 25 : ℝ) = 1 / 25 ∧ ∫ ω, Y ω ∂P = 2 / 5 ∧ Var[Y; P] = 1 / 25 := ⟨(f1_mom h).2.1, (f1_mom h).2.2.1, (f1_DK h).1.trans (by norm_num), by norm_num, (f1_mom (f1_sim h)).2.1, (f1_DK h).2.1⟩
example := naloga1_mom w1
/-- (b) Pričakovana vrednost produkta.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-exy
besedilo: »$E(XY) = \iint 24x^2y^2\,dx\,dy = \int_0^1 8x^2(1-x)^3\,dx = \frac{2}{15}$.« -/
theorem naloga1_EXY {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : ∫ ω, X ω * Y ω ∂P = 2 / 15 ∧ ∫ x in (0 : ℝ)..1, 8 * x ^ 2 * (1 - x) ^ 3 = 2 / 15 := by refine ⟨(f1_mom h).2.2.2, ?_⟩; rw [polI 0 (8 / 3) (-6) (24 / 5) (-(4 / 3)) 1 _ fun x => by ring]; norm_num
example := naloga1_EXY w1
/-- pomozno -/ theorem f1_rho {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : rho P X Y = -(2 / 3) := rho_rac (1 / 5) (1 / 5) (-(2 / 75)) (-(2 / 3)) (by norm_num) (by norm_num) (by rw [(f1_DK h).1]; norm_num) (by rw [(f1_DK h).2.1]; norm_num) (f1_DK h).2.2 (by norm_num)
/-- (b) Kovarianca in korelacijski koeficient sta negativna.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-kovarianca
besedilo: »$K(X, Y) = \frac{2}{15} - \frac{4}{25} = -\frac{2}{75}$ in $\rho = -\frac{2}{75} \cdot 25 = -\frac{2}{3}$. Negativna je pričakovano: če eno opravilo vzame več, ostane drugemu manj.« -/
theorem naloga1_K {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : cov[X, Y; P] = 2 / 15 - 4 / 25 ∧ (2 / 15 - 4 / 25 : ℝ) = -(2 / 75) ∧ rho P X Y = -(2 / 75) * 25 ∧ (-(2 / 75) * 25 : ℝ) = -(2 / 3) := ⟨(f1_DK h).2.2.trans (by norm_num), by norm_num, (f1_rho h).trans (by norm_num), by norm_num⟩
example := naloga1_K w1
/-- pomozno -/ theorem f1_S {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) (s : ℝ) (h0 : 0 ≤ s) (h1 : s ≤ 1) : P.real {ω | X ω + Y ω ≤ s} = s ^ 4 := by
  (have hm : MeasurableSet {z : ℝ × ℝ | z.1 + z.2 ≤ s} := measurableSet_le (by fun_prop) measurable_const); refine (h.ver {z : ℝ × ℝ | z.1 + z.2 ≤ s} hm).trans ?_
  (rw [← integral_indicator hm]; have k := (f1_II 24 s (by norm_num) h0 h1 0 0 _ _ (pol (6 * s ^ 2) (-(8 * s)) 3 0 0 0) fun x => by push_cast; ring).2); rw [show {z : ℝ × ℝ | z.1 + z.2 ≤ s}.indicator (f1 24) = fun z : ℝ × ℝ => if z.1 + z.2 ≤ s then z.1 ^ 0 * z.2 ^ 0 * f1 24 z else 0 from funext fun z => by
    by_cases h2 : z.1 + z.2 ≤ s
    · rw [Set.indicator_of_mem h2, ite_eq_left h2]; ring
    · rw [Set.indicator_of_notMem h2, ite_eq_right h2], k]
  ring
/-- (c) Notranji integral za skupno obremenitev.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-notranji
besedilo: »Pri danem $x$ gre $y$ od $0$ do $s - x$, integral po $y$ je $12x(s - x)^2$« -/
theorem naloga1_notranji (x s : ℝ) : ∫ y in (0 : ℝ)..(s - x), 24 * x * y = 12 * x * (s - x) ^ 2 := by rw [intervalIntegral.integral_const_mul, integral_id]; ring
/-- (c) Porazdelitvena funkcija skupne obremenitve.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-vsota
besedilo: »$$P(S \le s) = \int_0^s 12x(s - x)^2\,dx = s^4$$« -/
theorem naloga1_S {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) (s : ℝ) (h0 : 0 < s) (h1 : s < 1) : P.real {ω | X ω + Y ω ≤ s} = s ^ 4 ∧ ∫ x in (0 : ℝ)..s, 12 * x * (s - x) ^ 2 = s ^ 4 := by refine ⟨f1_S h s h0.le h1.le, ?_⟩; rw [polI (6 * s ^ 2) (-(8 * s)) 3 0 0 s _ fun x => by ring]; ring
example := naloga1_S w1 0.9 (by norm_num) (by norm_num)
/-- (c) Gostota 4s³ je odvod porazdelitvene funkcije; P(S > 0,9).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-gostota
besedilo: »Gostota je $f_S(s) = 4s^3$ na $(0, 1)$. $P(S > 0{,}9) = 1 - 0{,}9^4 \approx 0{,}344$.« -/
theorem naloga1_fS {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : (∀ s, 0 < s → s < 1 → HasDerivAt (fun s => P.real {ω | X ω + Y ω ≤ s}) (4 * s ^ 3) s) ∧ P.real {ω | 0.9 < X ω + Y ω} = 1 - 0.9 ^ 4 ∧ |P.real {ω | 0.9 < X ω + Y ω} - 0.344| < 0.0005 := by
  (have := h.mera; have h1 : P.real {ω | 0.9 < X ω + Y ω} = 1 - 0.9 ^ 4 := by (rw [← f1_S h 0.9 (by norm_num) (by norm_num), ← probReal_compl_eq_one_sub (s := {ω | X ω + Y ω ≤ 0.9}) (measurableSet_le (h.merljiva.fst.add h.merljiva.snd) measurable_const)]); congr 1; ext ω; simp); refine ⟨fun s h0 h2 => ?_, h1, by rw [h1, abs_lt]; norm_num⟩
  ((have h3 : HasDerivAt (fun s : ℝ => s ^ 4) (4 * s ^ 3) s := by simpa using hasDerivAt_pow 4 s); refine h3.congr_of_eventuallyEq ?_); filter_upwards [Ioo_mem_nhds h0 h2] with t ht; exact f1_S h t ht.1.le ht.2.le
example := naloga1_fS w1
example := (naloga1_fS w1).1 0.5 (by norm_num) (by norm_num)
/-- (d) Kontrola disperzije vsote po dveh poteh.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-kontrola
besedilo: »(d) $E(S) = \int_0^1 4s^4\,ds = \frac{4}{5}$, $E(S^2) = \int_0^1 4s^5\,ds = \frac{2}{3}$, torej $D(S) = \frac{2}{3} - \frac{16}{25} = \frac{2}{75}$. Po izreku o disperziji vsote je $D(S) = \frac{2}{25} - \frac{4}{75} = \frac{2}{75}$. Ujema se.« -/
theorem naloga1_D {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : ∫ s in (0 : ℝ)..1, 4 * s ^ 4 = 4 / 5 ∧ ∫ s in (0 : ℝ)..1, 4 * s ^ 5 = 2 / 3 ∧ (2 / 3 - 16 / 25 : ℝ) = 2 / 75 ∧ ∫ ω, (X ω + Y ω) ∂P = 4 / 5 ∧ ∫ ω, (X ω + Y ω) ^ 2 ∂P = 2 / 3 ∧ Var[fun ω => X ω + Y ω; P] = 2 / 75 ∧
    Var[fun ω => X ω + Y ω; P] = Var[X; P] + Var[Y; P] + 2 * cov[X, Y; P] ∧ (2 / 25 - 4 / 75 : ℝ) = 2 / 75 := by
  have := h.mera; have l1 := (f1_mom h).1; have l2 := (f1_mom (f1_sim h)).1; have d := D_XY l1 l2 1 1; simp only [one_mul, one_pow, mul_one] at d; have e : ∫ ω, (X ω + Y ω) ∂P = 4 / 5 := by rw [integral_add (l1.integrable one_le_two) (l2.integrable one_le_two), (f1_mom h).2.1, (f1_mom (f1_sim h)).2.1]; norm_num
  (((have dv : Var[fun ω => X ω + Y ω; P] = 2 / 75 := by rw [d, (f1_DK h).1, (f1_DK h).2.1, (f1_DK h).2.2]; norm_num); have q := D_rac (l1.add l2)); (change Var[fun ω => X ω + Y ω; P] = ∫ ω, (X ω + Y ω) ^ 2 ∂P - (∫ ω, (X ω + Y ω) ∂P) ^ 2 at q); rw [dv, e] at q); refine ⟨?_, ?_, by norm_num, e, by linarith, dv, d, by norm_num⟩ <;> rw [intervalIntegral.integral_const_mul, integral_pow] <;> norm_num
example := naloga1_D w1
/-- Odgovor naloge 1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga1-odgovor
besedilo: »Odgovor: $c = 24$, $\rho = -\frac{2}{3}$, obremenitev preseže $90\,\%$ z verjetnostjo približno $0{,}34$.« -/
theorem naloga1_odg {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (f1 24)) : rho P X Y = -(2 / 3) ∧ |P.real {ω | 0.9 < X ω + Y ω} - 0.34| < 0.005 := by refine ⟨f1_rho h, ?_⟩; rw [(naloga1_fS h).2.1, abs_lt]; norm_num
example := naloga1_odg w1
/-- Gostota 8xy na 0 < x < y < 1. -/
noncomputable def f2 (z : ℝ × ℝ) : ℝ := if 0 < z.1 ∧ z.1 < z.2 ∧ z.2 < 1 then 8 * (z.1 * z.2) else 0
/-- pomozno -/ theorem f2_X (x : ℝ) : Integrable (fun y => f2 (x, y)) ∧ fX f2 x = if 0 < x ∧ x < 1 then 4 * x * (1 - x ^ 2) else 0 := by
  unfold fX; by_cases hx : 0 < x ∧ x < 1
  · (rw [ite_eq_left hx]; have h1 := hI x 1 hx.2.le (fun y => f2 (x, y)) (fun y => 8 * (x * y)) (fun y => 8 * x * (y ^ 2 / 2)) (fun y _ => by simp only [f2, hx.1, true_and]) (fun y => by convert ((hasDerivAt_pow 2 y).div_const 2).const_mul (8 * x) using 1; norm_num; ring) (by fun_prop)); exact ⟨h1.1, h1.2.trans (by ring)⟩
  · rw [ite_eq_right hx, show (fun y => f2 (x, y)) = fun _ => 0 from funext fun y => ite_eq_right fun h => hx ⟨h.1, h.2.1.trans h.2.2⟩]; simp
/-- pomozno -/ theorem f2_Y (y : ℝ) : fY f2 y = if 0 < y ∧ y < 1 then 4 * y ^ 3 else 0 := by
  unfold fY; by_cases hy : 0 < y ∧ y < 1
  · (rw [ite_eq_left hy]; have h1 := hI 0 y hy.1.le (fun x => f2 (x, y)) (fun x => 8 * (x * y)) (fun x => 8 * y * (x ^ 2 / 2)) (fun x _ => by simp only [f2, hy.2, and_true]) (fun x => by convert ((hasDerivAt_pow 2 x).div_const 2).const_mul (8 * y) using 1; norm_num; ring) (by fun_prop)); exact h1.2.trans (by ring)
  · rw [ite_eq_right hy, show (fun x => f2 (x, y)) = fun _ => 0 from funext fun x => ite_eq_right fun h => hy ⟨h.1.trans h.2.1, h.2.2⟩]; simp
/-- pomozno -/ theorem w2 : Zvezna (volume.withDensity fun x => ENNReal.ofReal (f2 x)) (fun z : ℝ × ℝ => (z.1, z.2)) f2 := by
  (have m : Measurable f2 := tri_mer _ ((measurableSet_lt measurable_const measurable_fst).inter ((measurableSet_lt measurable_fst measurable_snd).inter (measurableSet_lt measurable_snd measurable_const))) (fun z => 8 * (z.1 * z.2)) (by fun_prop)); have n : ∀ z, 0 ≤ f2 z := fun z => by unfold f2; split_ifs with h <;> [skip; exact le_rfl]; have := h.1; have := h.1.trans h.2.1; positivity
  (have h1 := hI 0 1 zero_le_one (fX f2) _ _ (fun x _ => by rw [(f2_X x).2]) (fun x => (pol 2 0 (-1) 0 0 0 x).congr_deriv (by ring : _ = 4 * x * (1 - x ^ 2))) (by fun_prop)); exact zZ _ m n ((fub f2 _ m n (ae_of_all _ fun x => (f2_X x).1) (ae_of_all _ fun x => rfl) h1.1).2.trans (h1.2.trans (by norm_num)))
/-- pomozno -/ theorem f2_tocka (x y : ℝ) (hy : 0 < y) (hyx : y < x) (hx : x < 1) : f2 (x, y) = 0 ∧ 0 < fX f2 x * fY f2 y := by
  ((refine ⟨ite_eq_right fun h => by have := h.2.1; simp only at this; linarith, ?_⟩); rw [(f2_X x).2, f2_Y, ite_eq_left ⟨hy.trans hyx, hx⟩, ite_eq_left ⟨hy, hyx.trans hx⟩]); (have := hy.trans hyx; have : 0 < 1 - x ^ 2 := by nlinarith); positivity
/-- b) Robni gostoti pri f = 8xy na 0 < x < y < 1; spremenljivki sta odvisni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga2-b
besedilo: »b) Trditev je napačna, ker razcep ne velja na vsej ravnini. Robni gostoti sta $f_X(x) = \int_x^1 8xy\,dy = 4x(1 - x^2)$ in $f_Y(y) = \int_0^y 8xy\,dx = 4y^3$ na $(0, 1)$. V okolici točke $(0{,}8; 0{,}5)$ je $f = 0$, produkt $f_Xf_Y$ pa pozitiven. Spremenljivki sta odvisni.« -/
theorem naloga2_b {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f2) : (∀ x, 0 < x → x < 1 → fX f2 x = 4 * x * (1 - x ^ 2) ∧ ∫ y in x..1, 8 * x * y = 4 * x * (1 - x ^ 2)) ∧ (∀ y, 0 < y → y < 1 → fY f2 y = 4 * y ^ 3 ∧ ∫ x in (0 : ℝ)..y, 8 * y * x = 4 * y ^ 3) ∧ (∀ᶠ z in 𝓝 ((0.8, 0.5) : ℝ × ℝ), f2 z = 0 ∧ 0 < fX f2 z.1 * fY f2 z.2) ∧ ¬IndepFun X Y P := by
  have o : IsOpen (Ioo (0.6 : ℝ) 1 ×ˢ Ioo (0.1 : ℝ) 0.6) := isOpen_Ioo.prod isOpen_Ioo; have k : ∀ z ∈ Ioo (0.6 : ℝ) 1 ×ˢ Ioo (0.1 : ℝ) 0.6, f2 z = 0 ∧ 0 < fX f2 z.1 * fY f2 z.2 := by rintro ⟨x, y⟩ ⟨⟨h1, h2⟩, h3, h4⟩; simp only at h1 h2 h3 h4; exact f2_tocka x y (by linarith) (by linarith) h2
  (have m : ((0.8, 0.5) : ℝ × ℝ) ∈ Ioo (0.6 : ℝ) 1 ×ˢ Ioo (0.1 : ℝ) 0.6 := ⟨by constructor <;> norm_num, by constructor <;> norm_num⟩); refine ⟨fun x h0 h1 => ⟨by rw [(f2_X x).2, ite_eq_left ⟨h0, h1⟩], by rw [intervalIntegral.integral_const_mul, integral_id]; ring⟩,
    fun y h0 h1 => ⟨by rw [f2_Y, ite_eq_left ⟨h0, h1⟩], by rw [intervalIntegral.integral_const_mul, integral_id]; ring⟩, ?_, odvisni h _ o ⟨_, m⟩ k⟩
  filter_upwards [o.mem_nhds m] with z hz using k z hz
example := naloga2_b w2
example := (naloga2_b w2).1 0.5 (by norm_num) (by norm_num)
example := (naloga2_b w2).2.1 0.5 (by norm_num) (by norm_num)
/-- 8xy na 0 < x < y < 1 ni produkt funkcije x in funkcije y na vsej ravnini, čeprav je formula tak produkt.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga2-podatki
besedilo: »Vektor ima gostoto $f(x, y) = 8xy$ za $0 < x < y < 1$.« -/
theorem naloga2_podatki : ∫ z, f2 z = 1 ∧ ¬∃ g k : ℝ → ℝ, ∀ x y, f2 (x, y) = g x * k y := ⟨w2.ena, fun ⟨g, k, h⟩ => (naloga2_b w2).2.2.2 (razcep w2 g k h)⟩
/-- Trikotnik z oglišči (0, 0), (2, 0), (2, 1) s konstantno gostoto c. -/
noncomputable def fT (c : ℝ) (z : ℝ × ℝ) : ℝ := if 0 < z.1 ∧ z.1 < 2 ∧ 0 < z.2 ∧ z.2 < z.1 / 2 then c else 0
/-- pomozno -/ theorem fT_X (c x : ℝ) : Integrable (fun y => fT c (x, y)) ∧ fX (fT c) x = if 0 < x ∧ x < 2 then c * x / 2 else 0 := by
  unfold fX; by_cases hx : 0 < x ∧ x < 2
  · (rw [ite_eq_left hx]; have h1 := hI 0 (x / 2) (by linarith) (fun y => fT c (x, y)) (fun _ => c) (fun y => c * y) (fun y _ => by simp only [fT, hx.1, hx.2, true_and]) (fun y => by simpa using (hasDerivAt_id y).const_mul c) continuous_const); exact ⟨h1.1, h1.2.trans (by ring)⟩
  · rw [ite_eq_right hx, show (fun y => fT c (x, y)) = fun _ => 0 from funext fun y => ite_eq_right fun h => hx ⟨h.1, h.2.1⟩]; simp
/-- pomozno -/ theorem fT_vse (c : ℝ) (hc : 0 ≤ c) : Measurable (fT c) ∧ (∀ z, 0 ≤ fT c z) ∧ ∫ z, fT c z = c := by
  (have m : Measurable (fT c) := tri_mer _ ((measurableSet_lt measurable_const measurable_fst).inter ((measurableSet_lt measurable_fst measurable_const).inter ((measurableSet_lt measurable_const measurable_snd).inter (measurableSet_lt measurable_snd (by fun_prop))))) (fun _ => c) continuous_const); have n : ∀ z, 0 ≤ fT c z := fun z => by unfold fT; split_ifs <;> [exact hc; exact le_rfl]
  (have h1 := hI 0 2 zero_le_two (fX (fT c)) _ _ (fun x _ => by rw [(fT_X c x).2]) (fun x => (pol (c / 4) 0 0 0 0 0 x).congr_deriv (by ring : _ = c * x / 2)) (by fun_prop)); exact ⟨m, n, (fub (fT c) _ m n (ae_of_all _ fun x => (fT_X c x).1) (ae_of_all _ fun x => rfl) h1.1).2.trans (h1.2.trans (by ring))⟩
/-- pomozno -/ theorem wT : Zvezna (volume.withDensity fun x => ENNReal.ofReal (fT 1 x)) (fun z : ℝ × ℝ => (z.1, z.2)) (fT 1) := zZ _ (fT_vse 1 zero_le_one).1 (fT_vse 1 zero_le_one).2.1 (fT_vse 1 zero_le_one).2.2
/-- pomozno -/ theorem fT_ver {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (fT 1)) : P.real {ω | X ω < 1} = 1 / 4 := by
  refine (h.robna.ver (Iio 1) measurableSet_Iio).trans ?_; rw [← integral_indicator measurableSet_Iio]; have h1 := hI 0 1 zero_le_one ((Iio 1).indicator (fX (fT 1))) _ _ (fun x _ => by
    by_cases h2 : x < 1
    · rw [Set.indicator_of_mem h2, (fT_X 1 x).2]; simp only [h2, h2.trans one_lt_two]
    · rw [Set.indicator_of_notMem h2, ite_eq_right fun h3 => h2 h3.2]) (fun x => (pol (1 / 4) 0 0 0 0 0 x).congr_deriv (by ring : _ = 1 * x / 2)) (by fun_prop)
  exact h1.2.trans (by norm_num)
/-- Gostota na trikotniku je 1, verjetnost P(X < 1) je ploščina levega dela.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kviz-trikotnik
besedilo: »Ploščina celega trikotnika je $1$, zato je gostota $1$. Levi del je trikotnik s ploščino $\frac{1 \cdot 0{,}5}{2} = 0{,}25$.« -/
theorem kviz_trikotnik {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (fT 1)) : (∀ c : ℝ, 0 ≤ c → (∫ z, fT c z = 1 ↔ c = 1)) ∧ P.real {ω | X ω < 1} = 1 * 0.5 / 2 ∧ (1 * 0.5 / 2 : ℝ) = 0.25 := ⟨fun c hc => by rw [(fT_vse c hc).2.2], (fT_ver h).trans (by norm_num), by norm_num⟩
example := kviz_trikotnik wT
example := (kviz_trikotnik wT).1 1 zero_le_one
/-- Napačna pot: 0,75 je verjetnost desnega dela, ne P(X < 1).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kviz-trikotnik-desno
besedilo: »To je verjetnost $P(X > 1)$, desni del trikotnika.« -/
theorem kviz_desno {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) (fT 1)) : P.real {ω | 1 < X ω} = 0.75 ∧ P.real {ω | X ω < 1} ≠ 0.75 := by
  (have := h.mera; refine ⟨?_, by rw [fT_ver h]; norm_num⟩); have e : P.real {ω | 1 < X ω} = P.real {ω | X ω < 1}ᶜ := by
    (refine measureReal_congr ?_; have h1 : P {ω | X ω = 1} = 0 := by have h2 := h.robna.ver {1} (measurableSet_singleton _); rw [Measure.restrict_eq_zero.mpr (measure_singleton _), integral_zero_measure] at h2; exact (measureReal_eq_zero_iff).mp h2); filter_upwards [compl_mem_ae_iff.mpr h1] with ω hω
    have h3 : X ω ≠ 1 := hω; change (1 < X ω) ↔ ¬ (X ω < 1); rw [not_lt]; exact ⟨le_of_lt, fun h4 => lt_of_le_of_ne h4 h3.symm⟩
  rw [e, probReal_compl_eq_one_sub (s := {ω | X ω < 1}) (h.merljiva.fst measurableSet_Iio), fT_ver h]; norm_num
example := kviz_desno wT

/-! ## Dvorazsežna normalna porazdelitev -/
/-- Gostota normalne porazdelitve N(μ, σ). -/
noncomputable def fnor (μ σ x : ℝ) : ℝ := 1 / (σ * √(2 * Real.pi)) * Real.exp (-(x - μ) ^ 2 / (2 * σ ^ 2))
/-- Porazdelitvena funkcija Φ standardne normalne porazdelitve. -/
noncomputable def Fi (z : ℝ) : ℝ := (gaussianReal 0 1).real (Iic z)
/-- Eksponent q dvorazsežne normalne gostote, izražen z u in v. -/
noncomputable def qN (mX mY sX sY r : ℝ) (z : ℝ × ℝ) : ℝ := (((z.1 - mX) / sX) ^ 2 - 2 * r * ((z.1 - mX) / sX) * ((z.2 - mY) / sY) + ((z.2 - mY) / sY) ^ 2) / (1 - r ^ 2)
/-- Dvorazsežna normalna gostota. -/
noncomputable def fN (mX mY sX sY r : ℝ) (z : ℝ × ℝ) : ℝ := 1 / (2 * Real.pi * sX * sY * √(1 - r ^ 2)) * Real.exp (-qN mX mY sX sY r z / 2)
/-- pomozno -/ theorem fnor_g (μ σ : ℝ) (hσ : 0 < σ) : fnor μ σ = gaussianPDFReal μ (σ ^ 2).toNNReal := by ext x; rw [fnor, gaussianPDFReal, Real.coe_toNNReal _ (sq_nonneg σ), Real.sqrt_mul (by positivity) (σ ^ 2), Real.sqrt_sq hσ.le, one_div, mul_comm σ]
/-- pomozno -/ theorem va_ne (σ : ℝ) (hσ : 0 < σ) : (σ ^ 2).toNNReal ≠ 0 := (Real.toNNReal_pos.mpr (by positivity)).ne'
/-- pomozno -/ theorem fnor_m (μ σ : ℝ) : Measurable (fnor μ σ) := by unfold fnor; fun_prop
/-- pomozno -/ theorem fnor_mera (μ σ : ℝ) (hσ : 0 < σ) : (volume.withDensity fun x => ENNReal.ofReal (fnor μ σ x)) = gaussianReal μ (σ ^ 2).toNNReal := by rw [gaussianReal_of_var_ne_zero μ (va_ne σ hσ), fnor_g μ σ hσ]; rfl
/-- pomozno -/ theorem fnor_slika (μ σ : ℝ) : (gaussianReal 0 1).map (fun t => σ * t + μ) = gaussianReal μ (σ ^ 2).toNNReal := by
  ((rw [show (fun t : ℝ => σ * t + μ) = (fun u => u + μ) ∘ fun u => σ * u from rfl, ← Measure.map_map (by fun_prop) (by fun_prop), gaussianReal_map_const_mul, gaussianReal_map_add_const]); congr 1); (ring); (rw [mul_one]; ext; rw [Real.coe_toNNReal _ (sq_nonneg σ)]; rfl)
/-- pomozno -/ theorem fnor_L (μ σ : ℝ) (hσ : 0 < σ) (φ : ℝ → ℝ≥0∞) (hφ : Measurable φ) : ∫⁻ y, ENNReal.ofReal (fnor μ σ y) * φ y = ∫⁻ t, φ (σ * t + μ) ∂gaussianReal 0 1 := by (rw [← lintegral_map hφ (by fun_prop : Measurable fun t : ℝ => σ * t + μ), fnor_slika, ← fnor_mera μ σ hσ]); exact (lintegral_withDensity_eq_lintegral_mul _ (fnor_m μ σ).ennreal_ofReal hφ).symm
/-- pomozno -/ theorem s_poz (r : ℝ) (hr : |r| < 1) : 0 < 1 - r ^ 2 := by linarith [(sq_lt_one_iff_abs_lt_one r).mpr hr]
/-- pomozno -/ theorem fN_raz (mX mY sX sY r : ℝ) (hx : 0 < sX) (hy : 0 < sY) (hr : |r| < 1) (x y : ℝ) : fN mX mY sX sY r (x, y) = fnor mX sX x * fnor (mY + r * sY / sX * (x - mX)) (sY * √(1 - r ^ 2)) y := by
  ((have h0 := s_poz r hr; have h1 := Real.sqrt_pos.mpr h0; have hp : √(2 * Real.pi) * √(2 * Real.pi) = 2 * Real.pi := Real.mul_self_sqrt (by positivity)); have hp0 : 0 < √(2 * Real.pi) := by positivity); rw [fN, fnor, fnor, mul_mul_mul_comm, ← Real.exp_add]; congr 1
  · rw [div_mul_div_comm]; congr 1
    (ring); (linear_combination (-(sX * sY * √(1 - r ^ 2))) * hp)
  · congr 1; rw [mul_pow, Real.sq_sqrt h0.le, qN]; field_simp; ring
/-- pomozno -/ theorem fN_sim (mX mY sX sY r x y : ℝ) : fN mX mY sX sY r (x, y) = fN mY mX sY sX r (y, x) := by unfold fN qN; simp only; congr 2 <;> ring
/-- pomozno -/ theorem fnor_int (μ σ : ℝ) (hσ : 0 < σ) : Integrable (fnor μ σ) ∧ ∫ x, fnor μ σ x = 1 := by rw [fnor_g μ σ hσ]; exact ⟨integrable_gaussianPDFReal _ _, integral_gaussianPDFReal_eq_one μ (va_ne σ hσ)⟩
/-- pomozno -/ theorem fN_X (mX mY sX sY r : ℝ) (hx : 0 < sX) (hy : 0 < sY) (hr : |r| < 1) (x : ℝ) : Integrable (fun y => fN mX mY sX sY r (x, y)) ∧ fX (fN mX mY sX sY r) x = fnor mX sX x := by
  (have h1 := Real.sqrt_pos.mpr (s_poz r hr); unfold fX; simp only [fN_raz mX mY sX sY r hx hy hr]; obtain ⟨h2, h3⟩ := fnor_int (mY + r * sY / sX * (x - mX)) (sY * √(1 - r ^ 2)) (by positivity)); exact ⟨h2.const_mul _, by rw [integral_const_mul, h3, mul_one]⟩
/-- pomozno -/ theorem fN_Y (mX mY sX sY r : ℝ) (hx : 0 < sX) (hy : 0 < sY) (hr : |r| < 1) (y : ℝ) : fY (fN mX mY sX sY r) y = fnor mY sY y := by rw [← (fN_X mY mX sY sX r hy hx hr y).2]; unfold fX fY; simp only [fN_sim mX mY sX sY r]
/-- Vektor (X, Y) je dvorazsežno normalen s parametri μ_X, μ_Y, σ_X, σ_Y, ρ. -/
structure Norm2 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (X Y : Ω → ℝ) (mX mY sX sY r : ℝ) : Prop where
  sx : 0 < sX
  sy : 0 < sY
  ro : |r| < 1
  gost : Zvezna P (fun ω => (X ω, Y ω)) (fN mX mY sX sY r)
/-- pomozno -/ theorem wN (mX mY sX sY r : ℝ) (hx : 0 < sX) (hy : 0 < sY) (hr : |r| < 1) : Norm2 (volume.withDensity fun z => ENNReal.ofReal (fN mX mY sX sY r z)) (fun z : ℝ × ℝ => z.1) (fun z => z.2) mX mY sX sY r := by
  ((have h1 := s_poz r hr; have m : Measurable (fN mX mY sX sY r) := by unfold fN qN; fun_prop); have n : ∀ z, 0 ≤ fN mX mY sX sY r z := fun z => by unfold fN; positivity); exact ⟨hx, hy, hr, zZ _ m n ((fub _ _ m n (ae_of_all _ fun x => (fN_X mX mY sX sY r hx hy hr x).1) (ae_of_all _ fun x => (fN_X mX mY sX sY r hx hy hr x).2) (fnor_int mX sX hx).1).2.trans (fnor_int mX sX hx).2)⟩
/-- pomozno -/ theorem Norm2.stand {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) : P.map (fun ω => (X ω, Y ω)) = mG.map fun z => (gX sX mX z, gY (r * sY) (sY * √(1 - r ^ 2)) mY z) := by
  (obtain ⟨hx, hy, hr, h⟩ := h; have h1 := Real.sqrt_pos.mpr (s_poz r hr); have mT : Measurable fun z : ℝ × ℝ => (gX sX mX z, gY (r * sY) (sY * √(1 - r ^ 2)) mY z) := by unfold gX gY; fun_prop); refine Measure.ext_of_lintegral _ fun φ hφ => ?_
  rw [h.zakon, lintegral_withDensity_eq_lintegral_mul _ h.gostota.ennreal_ofReal hφ, lintegral_map hφ mT, mG, lintegral_prod (fun z : ℝ × ℝ => φ (gX sX mX z, gY (r * sY) (sY * √(1 - r ^ 2)) mY z)) (hφ.comp mT).aemeasurable, Measure.volume_eq_prod, lintegral_prod _ (h.gostota.ennreal_ofReal.mul hφ).aemeasurable]
  have e : ∀ x, ∫⁻ y, ((fun z => ENNReal.ofReal (fN mX mY sX sY r z)) * φ) (x, y) = ENNReal.ofReal (fnor mX sX x) * ∫⁻ t, φ (x, sY * √(1 - r ^ 2) * t + (mY + r * sY / sX * (x - mX))) ∂gaussianReal 0 1 := fun x => by
    ((have mφ : Measurable fun y => φ (x, y) := hφ.comp measurable_prodMk_left); have mp : Measurable fun y => ENNReal.ofReal (fnor (mY + r * sY / sX * (x - mX)) (sY * √(1 - r ^ 2)) y) * φ (x, y) := (fnor_m _ _).ennreal_ofReal.mul mφ); (rw [← fnor_L _ _ (by positivity) (fun y => φ (x, y)) mφ, ← lintegral_const_mul _ mp]); refine lintegral_congr fun y => ?_
    rw [Pi.mul_apply, fN_raz mX mY sX sY r hx hy hr, ENNReal.ofReal_mul (by unfold fnor; positivity), mul_assoc]
  (simp only [e]; have mI : Measurable fun x => ∫⁻ t, φ (x, sY * √(1 - r ^ 2) * t + (mY + r * sY / sX * (x - mX))) ∂gaussianReal 0 1 := Measurable.lintegral_prod_right' (f := fun p : ℝ × ℝ => φ (p.1, sY * √(1 - r ^ 2) * p.2 + (mY + r * sY / sX * (p.1 - mX)))) (hφ.comp (by fun_prop))); rw [fnor_L mX sX hx _ mI]
  (refine lintegral_congr fun a => lintegral_congr fun b => ?_); congr 2; unfold gY; field_simp; ring
/-- pomozno -/ theorem Norm2.L2 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) : MemLp X 2 P ∧ MemLp Y 2 P := by
  (have m := h.gost.merljiva; have w := wG sX mX (r * sY) (sY * √(1 - r ^ 2)) mY; have mT : Measurable fun z : ℝ × ℝ => (gX sX mX z, gY (r * sY) (sY * √(1 - r ^ 2)) mY z) := by unfold gX gY; fun_prop); constructor
  · (have k : MemLp Prod.fst 2 (P.map fun ω => (X ω, Y ω)) := by rw [h.stand]; exact (memLp_map_measure_iff measurable_fst.aestronglyMeasurable mT.aemeasurable).mpr w.1); exact (memLp_map_measure_iff measurable_fst.aestronglyMeasurable m.aemeasurable).mp k
  · (have k : MemLp Prod.snd 2 (P.map fun ω => (X ω, Y ω)) := by rw [h.stand]; exact (memLp_map_measure_iff measurable_snd.aestronglyMeasurable mT.aemeasurable).mpr w.2.1); exact (memLp_map_measure_iff measurable_snd.aestronglyMeasurable m.aemeasurable).mp k
/-- pomozno -/ theorem Norm2.K {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) : cov[X, Y; P] = r * (sX * sY) ∧ Var[X; P] = sX ^ 2 ∧ Var[Y; P] = sY ^ 2 := by
  (have m := h.gost.merljiva; have h1 := Real.sqrt_nonneg (1 - r ^ 2); have w := wG sX mX (r * sY) (sY * √(1 - r ^ 2)) mY; have mT : Measurable fun z : ℝ × ℝ => (gX sX mX z, gY (r * sY) (sY * √(1 - r ^ 2)) mY z) := by unfold gX gY; fun_prop); have c : ∀ f g : ℝ × ℝ → ℝ, Measurable f → Measurable g → cov[fun ω => f (X ω, Y ω), fun ω => g (X ω, Y ω); P] =
      cov[fun z => f (gX sX mX z, gY (r * sY) (sY * √(1 - r ^ 2)) mY z), fun z => g (gX sX mX z, gY (r * sY) (sY * √(1 - r ^ 2)) mY z); mG] := fun f g hf hg => by
    rw [← covariance_map_fun hf.aestronglyMeasurable hg.aestronglyMeasurable m.aemeasurable, h.stand, covariance_map_fun hf.aestronglyMeasurable hg.aestronglyMeasurable mT.aemeasurable]
  refine ⟨?_, ?_, ?_⟩; ((rw [show cov[X, Y; P] = _ from c Prod.fst Prod.snd measurable_fst measurable_snd]); refine w.2.2.2.2.2.2.trans (by ring)); ((rw [← covariance_self m.fst.aemeasurable, show cov[X, X; P] = _ from c Prod.fst Prod.fst measurable_fst measurable_fst]); exact (covariance_self (by unfold gX; fun_prop)).trans w.2.2.2.2.1)
  · (rw [← covariance_self m.snd.aemeasurable, show cov[Y, Y; P] = _ from c Prod.snd Prod.snd measurable_snd measurable_snd]); refine (covariance_self (by unfold gY; fun_prop)).trans (w.2.2.2.2.2.1.trans ?_)
    rw [mul_pow, mul_pow, Real.sq_sqrt (s_poz r h.ro).le]; ring
/-- pomozno -/ theorem Norm2.rho {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) : rho P X Y = r := rho_rac sX sY _ r h.sx h.sy h.K.2.1 h.K.2.2 h.K.1 rfl
/-- pomozno -/ theorem Norm2.gauss {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) : HasGaussianLaw (fun ω => (X ω, Y ω)) P := by
  have mg : IsGaussian mG := by unfold mG; infer_instance
  let L : ℝ × ℝ →L[ℝ] ℝ × ℝ := (sX • ContinuousLinearMap.fst ℝ ℝ ℝ).prod ((r * sY) • ContinuousLinearMap.fst ℝ ℝ ℝ + (sY * √(1 - r ^ 2)) • ContinuousLinearMap.snd ℝ ℝ ℝ)
  ((have m1 : IsGaussian (mG.map L) := inferInstance; have m2 : IsGaussian ((mG.map L).map fun x => x + (mX, mY)) := inferInstance); refine ⟨h.gost.merljiva.aemeasurable, ?_⟩); rw [h.stand]; rwa [Measure.map_map (by fun_prop) (by fun_prop)] at m2
/-- pomozno -/ theorem Norm2.komb {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) (a b : ℝ) : HasGaussianLaw (fun ω => a * X ω + b * Y ω) P := h.gauss.map_fun (a • ContinuousLinearMap.fst ℝ ℝ ℝ + b • ContinuousLinearMap.snd ℝ ℝ ℝ)
/-- Definicija in pomen parametrov: robni porazdelitvi sta N(μ_X, σ_X) in N(μ_Y, σ_Y), ρ je korelacijski koeficient.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#normalna-definicija
besedilo: »**dvorazsežno normalen**, če ima gostoto« -/
theorem normalna_def {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) : Zvezna P X (fnor mX sX) ∧ Zvezna P Y (fnor mY sY) ∧ rho P X Y = r := by
  ((have h1 := h.gost.robna; have h2 := h.gost.robnaY; rw [show fX (fN mX mY sX sY r) = fnor mX sX from funext fun x => (fN_X mX mY sX sY r h.sx h.sy h.ro x).2] at h1); rw [show fY (fN mX mY sX sY r) = fnor mY sY from funext fun y => fN_Y mX mY sX sY r h.sx h.sy h.ro y] at h2); exact ⟨h1, h2, h.rho⟩
/-- pomozno -/ theorem wNp : Norm2 (volume.withDensity fun z => ENNReal.ofReal (fN 1 2 3 4 0.5 z)) (fun z : ℝ × ℝ => z.1) (fun z => z.2) 1 2 3 4 0.5 := wN 1 2 3 4 0.5 (by norm_num) (by norm_num) (by rw [abs_of_pos] <;> norm_num)
example := normalna_def wNp
/-- Konstanta pred eksponentom je prava: integral čez ravnino je 1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#normalna-gostota
besedilo: »$$f(x, y) = \frac{1}{2\pi\sigma_X\sigma_Y\sqrt{1 - \rho^2}}\;e^{-q/2}$$« -/
theorem normalna_gostota {mX mY sX sY r : ℝ} (hx : 0 < sX) (hy : 0 < sY) (hr : |r| < 1) : ∫ z : ℝ × ℝ, 1 / (2 * Real.pi * sX * sY * √(1 - r ^ 2)) * Real.exp (-qN mX mY sX sY r z / 2) = 1 := (wN mX mY sX sY r hx hy hr).gost.ena
example := normalna_gostota (mX := 0) (mY := 0) (r := 0) one_pos one_pos (by simp)
/-- Eksponent q, dopolnjen do kvadrata; zato je pozitivno definiten in so krivulje enake gostote elipse.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#normalna-eksponent
besedilo: »$$q = \frac{u^2 - 2\rho uv + v^2}{1 - \rho^2}$$« -/
theorem normalna_q {r : ℝ} (hr : |r| < 1) (u v : ℝ) : (u ^ 2 - 2 * r * u * v + v ^ 2) / (1 - r ^ 2) = u ^ 2 + (v - r * u) ^ 2 / (1 - r ^ 2) ∧ 0 ≤ (u ^ 2 - 2 * r * u * v + v ^ 2) / (1 - r ^ 2) ∧ ((u ^ 2 - 2 * r * u * v + v ^ 2) / (1 - r ^ 2) = 0 ↔ u = 0 ∧ v = 0) := by
  ((have h := s_poz r hr; have e : (u ^ 2 - 2 * r * u * v + v ^ 2) / (1 - r ^ 2) = u ^ 2 + (v - r * u) ^ 2 / (1 - r ^ 2) := by field_simp; ring); have h2 : 0 ≤ (v - r * u) ^ 2 / (1 - r ^ 2) := by positivity); (refine ⟨e, by rw [e]; positivity, ?_⟩); rw [e]; constructor
  · (intro h3; have h4 : u = 0 := pow_eq_zero_iff two_ne_zero |>.mp (by nlinarith [sq_nonneg u])); subst h4
    (have h5 : (v - r * 0) ^ 2 / (1 - r ^ 2) = 0 := by linarith); exact ⟨rfl, by simpa [h.ne'] using h5⟩
  · rintro ⟨rfl, rfl⟩; simp
example := normalna_q (r := 0.5) (by rw [abs_of_pos] <;> norm_num) 1 2
/-- Komponenti dvorazsežno normalnega vektorja sta neodvisni natanko pri ρ = 0.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#normalna-neodvisnost
besedilo: »**Izrek.** Komponenti dvorazsežno normalnega vektorja sta neodvisni natanko tedaj, ko je $\rho = 0$.« -/
theorem normalna_neodv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) : IndepFun X Y P ↔ r = 0 := by
  constructor; (intro hi; have h1 := hi.covariance_eq_zero h.L2.1 h.L2.2; rw [h.K.1] at h1; exact (mul_eq_zero.mp h1).resolve_right (mul_pos h.sx h.sy).ne'); (intro h0; exact h.gauss.indepFun_of_covariance_eq_zero (by rw [h.K.1, h0, zero_mul]))
example := normalna_neodv wNp
/-- Pri ρ = 0 je q = u² + v² in gostota razpade na produkt; iz neodvisnosti sledi K = 0, torej ρ = 0.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#normalna-dokaz
besedilo: »**Dokaz.** Pri $\rho = 0$ je $q = u^2 + v^2$, zato gostota razpade na produkt funkcije $x$ in funkcije $y$ na vsej ravnini. Po izreku o razcepu sta komponenti neodvisni. Obratno iz neodvisnosti sledi $K(X, Y) = 0$, torej $\rho = 0$. ∎« -/
theorem normalna_dokaz {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) : (∀ z, qN mX mY sX sY 0 z = ((z.1 - mX) / sX) ^ 2 + ((z.2 - mY) / sY) ^ 2) ∧ (r = 0 → ∀ x y, fN mX mY sX sY r (x, y) = fnor mX sX x * fnor mY sY y) ∧ (IndepFun X Y P → cov[X, Y; P] = 0 ∧ r = 0) := by
  (refine ⟨fun z => by unfold qN; ring, fun h0 x y => ?_, fun hi => ⟨hi.covariance_eq_zero h.L2.1 h.L2.2, (normalna_neodv h).mp hi⟩⟩); rw [fN_raz mX mY sX sY r h.sx h.sy h.ro, h0]; simp
/-- pomozno -/ theorem wN0 : Norm2 (volume.withDensity fun z => ENNReal.ofReal (fN 1 2 3 4 0 z)) (fun z : ℝ × ℝ => z.1) (fun z => z.2) 1 2 3 4 0 := wN 1 2 3 4 0 (by norm_num) (by norm_num) (by simp)
example := (normalna_dokaz wN0).2.1 rfl
example := (normalna_dokaz wN0).2.2 ((normalna_neodv wN0).mpr rfl)
/-- Povzetek: pri dvorazsežno normalnem vektorju sta korelacijski koeficient 0 in neodvisnost enakovredna.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#povzetek-normalna
besedilo: »Pri **dvorazsežno normalnem** vektorju sta $\rho = 0$ in neodvisnost enakovredna.« -/
theorem povzetek_normalna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) : rho P X Y = 0 ↔ IndepFun X Y P := by rw [h.rho, normalna_neodv h]
example := povzetek_normalna wNp
/-- Za izpit: iz ρ = 0 sledi neodvisnost, dokaz po izreku o razcepu.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#izpit-normalna
besedilo: »gostoto dvorazsežne normalne porazdelitve in dokaz, da iz $\rho = 0$ sledi neodvisnost;« -/
theorem izpit_normalna {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) (h0 : r = 0) : IndepFun X Y P := razcep h.gost _ _ ((normalna_dokaz h).2.1 h0)
example := izpit_normalna wN0 rfl
/-- pomozno -/ theorem fnor_E (μ σ : ℝ) (hσ : 0 < σ) : Integrable (fun y => y * fnor μ σ y) ∧ ∫ y, y * fnor μ σ y = μ := by
  (have z : Zvezna (gaussianReal μ (σ ^ 2).toNNReal) (fun x => x) (fnor μ σ) := ⟨inferInstance, measurable_id, fnor_m μ σ, fun x => by unfold fnor; positivity, by rw [fnor_mera μ σ hσ]; exact Measure.map_id⟩); exact ⟨(z.obstaja (fun x => x) measurable_id).mp ((memLp_id_gaussianReal 1).integrable le_rfl), by rw [← z.E (fun x => x) measurable_id]; exact integral_id_gaussianReal⟩
/-- Pogojna pričakovana vrednost pri dvorazsežno normalnem vektorju je linearna funkcija x.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#normalna-napoved
besedilo: »$$E(Y \mid X = x) = \mu_Y + \rho\,\frac{\sigma_Y}{\sigma_X}(x - \mu_X)$$« -/
theorem normalna_napoved {mX mY sX sY r : ℝ} (hx : 0 < sX) (hy : 0 < sY) (hr : |r| < 1) (x : ℝ) : ∫ y, y * fpog (fN mX mY sX sY r) x y = mY + r * (sY / sX) * (x - mX) := by
  ((have h1 := Real.sqrt_pos.mpr (s_poz r hr); have h2 : 0 < fnor mX sX x := by unfold fnor; positivity); have e : ∀ y, fpog (fN mX mY sX sY r) x y = fnor (mY + r * sY / sX * (x - mX)) (sY * √(1 - r ^ 2)) y := fun y => by rw [fpog, (fN_X mX mY sX sY r hx hy hr x).2, fN_raz mX mY sX sY r hx hy hr, mul_div_cancel_left₀ _ h2.ne']); simp only [e]; rw [(fnor_E _ _ (by positivity)).2]; ring
example := normalna_napoved (mX := 1) (mY := 2) (r := 0.5) (by norm_num : (0 : ℝ) < 3) (by norm_num : (0 : ℝ) < 4) (by rw [abs_of_pos] <;> norm_num) 5
/-- Povprečje pogojnih povprečij je E(Y).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#pogojna-pricakovana
besedilo: »Če $E(Y)$ obstaja, velja $E(Y) = E\big(E(Y \mid X)\big)$« -/
theorem pogojna_pricakovana {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {f : ℝ × ℝ → ℝ} (h : Zvezna P (fun ω => (X ω, Y ω)) f) (hY : Integrable Y P) : ∫ ω, Y ω ∂P = ∫ x, (∫ y, y * fpog f x y) * fX f x := by
  ((have hi : Integrable (fun z : ℝ × ℝ => z.2 * f z) := (h.obstaja (fun z => z.2) measurable_snd).mp hY); rw [(e_funkcije h (fun z => z.2) measurable_snd hi).2]); refine integral_congr_ae ?_; filter_upwards [fX_nic h] with x hx; rw [← integral_mul_const]; refine integral_congr_ae ?_; filter_upwards [hx] with y hy; rw [hy]; ring
example := have := wNp.gost.mera; pogojna_pricakovana wNp.gost (wNp.L2.2.integrable one_le_two)
/-- pomozno -/ theorem mG_gost : mG = volume.withDensity fun z => ENNReal.ofReal (fN 0 0 1 1 0 z) := by
  ((have h := (wN 0 0 1 1 0 one_pos one_pos (by simp)).stand); have e : (fun z : ℝ × ℝ => (gX 1 0 z, gY (0 * 1) (1 * √(1 - 0 ^ 2)) 0 z)) = fun z => z := by ext z <;> simp [gX, gY]); rw [e] at h; exact (Measure.map_id'.symm.trans (h.trans Measure.map_id')).symm
/-- pomozno -/ theorem krog_mG (c : ℝ) (hc : 0 < c) : mG.real {z : ℝ × ℝ | z.1 ^ 2 + z.2 ^ 2 ≤ c ^ 2} = 1 - Real.exp (-(c ^ 2 / 2)) := by
  (have hm : MeasurableSet {z : ℝ × ℝ | z.1 ^ 2 + z.2 ^ 2 ≤ c ^ 2} := measurableSet_le (by fun_prop) measurable_const); have h := (wN 0 0 1 1 0 one_pos one_pos (by simp)).gost.ver _ hm
  rw [mG_gost]; refine h.trans ?_; rw [← integral_indicator hm, ← integral_comp_polarCoord_symm]; have e : ∀ p ∈ polarCoord.target, p.1 • ({z : ℝ × ℝ | z.1 ^ 2 + z.2 ^ 2 ≤ c ^ 2}.indicator (fN 0 0 1 1 0)) (polarCoord.symm p) = (if 0 < p.1 ∧ p.1 < c then p.1 * Real.exp (-(p.1 ^ 2 / 2)) else 0) * (1 / (2 * Real.pi)) ∨ p.1 = c := by
    (rintro ⟨ρ, θ⟩ ⟨h1, -⟩; have h1' : 0 < ρ := h1; simp only [polarCoord_symm_apply, smul_eq_mul, h1', true_and]; have k : (ρ * Real.cos θ) ^ 2 + (ρ * Real.sin θ) ^ 2 = ρ ^ 2 := by linear_combination ρ ^ 2 * Real.cos_sq_add_sin_sq θ); have k2 : fN 0 0 1 1 0 (ρ * Real.cos θ, ρ * Real.sin θ) = 1 / (2 * Real.pi) * Real.exp (-(ρ ^ 2 / 2)) := by
      unfold fN qN; simp only [sub_zero, div_one]; congr 1; (simp); (congr 1; linear_combination -(1 / 2) * k)
    rcases lt_trichotomy ρ c with h2 | h2 | h2; (left; rw [Set.indicator_of_mem (by simp only [Set.mem_ofPred_eq, k]; nlinarith), ite_eq_left h2, k2]; ring); (right; exact h2); (left; rw [Set.indicator_of_notMem (by simp only [Set.mem_ofPred_eq, k]; nlinarith), ite_eq_right h2.not_gt]; ring)
  have n : ∀ᵐ p : ℝ × ℝ, p.1 ≠ c := by
    ((have h3 : volume (({c} : Set ℝ) ×ˢ (univ : Set ℝ)) = 0 := by rw [Measure.volume_eq_prod, Measure.prod_prod, measure_singleton, zero_mul]); refine ae_iff.mpr (measure_mono_null (fun p hp => ?_) h3)); exact ⟨not_not.mp hp, trivial⟩
  rw [setIntegral_congr_ae (g := fun p : ℝ × ℝ => (if 0 < p.1 ∧ p.1 < c then p.1 * Real.exp (-(p.1 ^ 2 / 2)) else 0) * (1 / (2 * Real.pi))) polarCoord.open_target.measurableSet (by filter_upwards [n] with p hp h4; exact (e p h4).resolve_right hp), polarCoord_target,
    Measure.volume_eq_prod, setIntegral_prod_mul (fun ρ : ℝ => if 0 < ρ ∧ ρ < c then ρ * Real.exp (-(ρ ^ 2 / 2)) else 0) fun _ => 1 / (2 * Real.pi)]
  have h5 := hI 0 c hc.le ((Ioi 0).indicator fun ρ : ℝ => if 0 < ρ ∧ ρ < c then ρ * Real.exp (-(ρ ^ 2 / 2)) else 0) (fun ρ => ρ * Real.exp (-(ρ ^ 2 / 2))) (fun ρ => -Real.exp (-(ρ ^ 2 / 2))) (fun ρ _ => by
      by_cases h6 : 0 < ρ
      · rw [Set.indicator_of_mem (show ρ ∈ Ioi 0 from h6)]
      · rw [Set.indicator_of_notMem (show ρ ∉ Ioi 0 from h6), ite_eq_right fun h7 => h6 h7.1]) (fun ρ => by
      (have h8 : HasDerivAt (fun ρ : ℝ => -(ρ ^ 2 / 2)) (-ρ) ρ := by convert ((hasDerivAt_pow 2 ρ).div_const 2).fun_neg using 1; simp); convert h8.exp.fun_neg using 1; ring) (by fun_prop)
  ((rw [← integral_indicator measurableSet_Ioi, h5.2, setIntegral_const, Real.volume_real_Ioo_of_le (by linarith [Real.pi_pos]), smul_eq_mul]); have := Real.pi_ne_zero); field_simp; norm_num; ring
/-- Verjetnost elipse q ≤ c² je 1 − e^(−c²/2), neodvisno od ρ; pri c = 2 približno 0,865.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#elipsa
besedilo: »**Koliko verjetnosti je v elipsi.** Pri dvorazsežno normalnem vektorju je $P(q \le c^2) = 1 - e^{-c^2/2}$, neodvisno od $\rho$. Za elipso na sliki ($c = 2$) dobimo $1 - e^{-2} \approx 0{,}865$« -/
theorem elipsa {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) (c : ℝ) (hc : 0 < c) : P.real {ω | qN mX mY sX sY r (X ω, Y ω) ≤ c ^ 2} = 1 - Real.exp (-(c ^ 2 / 2)) ∧ |1 - Real.exp (-(2 ^ 2 / 2)) - 0.865| < 0.0005 := by
  have hr := s_poz r h.ro; have hs := h.sx; have ht := h.sy; have h1 := Real.sqrt_pos.mpr hr; constructor
  · (have hm : MeasurableSet {z : ℝ × ℝ | qN mX mY sX sY r z ≤ c ^ 2} := measurableSet_le (by unfold qN; fun_prop) measurable_const); have mT : Measurable fun z : ℝ × ℝ => (gX sX mX z, gY (r * sY) (sY * √(1 - r ^ 2)) mY z) := by unfold gX gY; fun_prop
    have h2 := map_measureReal_apply (μ := P) h.gost.merljiva hm; rw [h.stand, map_measureReal_apply mT hm] at h2; refine h2.symm.trans ((congrArg mG.real ?_).trans (krog_mG c hc)); ext z; simp only [Set.mem_preimage, Set.mem_ofPred_eq]; have e : qN mX mY sX sY r (gX sX mX z, gY (r * sY) (sY * √(1 - r ^ 2)) mY z) = z.1 ^ 2 + z.2 ^ 2 := by
      (unfold qN gX gY; simp only; rw [show (sX * z.1 + mX - mX) / sX = z.1 by field_simp; ring, show (r * sY * z.1 + sY * √(1 - r ^ 2) * z.2 + mY - mY) / sY = r * z.1 + √(1 - r ^ 2) * z.2 by field_simp; ring, div_eq_iff hr.ne']); linear_combination z.2 ^ 2 * Real.sq_sqrt hr.le
    rw [e]
  · rw [show -(2 ^ 2 / 2 : ℝ) = -2 by norm_num, abs_lt]; constructor <;> linarith [e2.1, e2.2]
example := elipsa wNp 2 two_pos

/-! ## Normalni komponenti brez normalnega vektorja, zveza Y = X² -/
/-- pomozno -/ theorem gauss_liho : ∫ x : ℝ, x * x ^ 2 ∂gaussianReal 0 1 = 0 := by
  ((have h : ∫ x : ℝ, x * x ^ 2 ∂(gaussianReal 0 1).map (fun x => -x) = ∫ x : ℝ, -x * (-x) ^ 2 ∂gaussianReal 0 1 := integral_map (by fun_prop) (by fun_prop : Continuous fun x : ℝ => x * x ^ 2).aestronglyMeasurable); rw [gaussianReal_map_neg, neg_zero] at h); simp only [neg_sq, neg_mul, integral_neg] at h; linarith
/-- pomozno -/ theorem gauss_L2 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} (hX : Measurable X) (h : P.map X = gaussianReal 0 1) : MemLp X 2 P ∧ MemLp (fun ω => X ω ^ 2) 2 P ∧ ∫ ω, X ω ∂P = 0 ∧ ∫ ω, X ω ^ 2 ∂P = 1 := by
  ((have mp : MeasurePreserving X P (gaussianReal 0 1) := ⟨hX, h⟩; have h1 : MemLp (fun x : ℝ => x) 2 (gaussianReal 0 1) := memLp_id_gaussianReal 2); have h4 : MemLp (fun x : ℝ => x) 4 (gaussianReal 0 1) := memLp_id_gaussianReal 4); have h2 : MemLp (fun x : ℝ => x ^ 2) 2 (gaussianReal 0 1) := by
    ((refine (memLp_two_iff_integrable_sq (by fun_prop)).mpr ?_); have := h4.integrable_norm_pow (by norm_num)); simpa [← pow_mul, (by decide : Even 4).pow_abs] using this
  ((have hi : P[X] = 0 := by have := integral_map (μ := P) hX.aemeasurable (f := fun x : ℝ => x) (by fun_prop); rw [h, integral_id_gaussianReal] at this; exact this.symm); refine ⟨h1.comp_measurePreserving mp, h2.comp_measurePreserving mp, hi, ?_⟩); (have h5 := integral_map (μ := P) hX.aemeasurable (f := fun x : ℝ => x ^ 2) (by fun_prop)); rw [h] at h5
  have h6 := D_rac h1; rw [integral_id_gaussianReal, variance_fun_id_gaussianReal] at h6; rw [← h5]; simp only [NNReal.coe_one] at h6; linarith
/-- Pri standardno normalni X in Y = X² je ρ = 0, čeprav krivulja y = x² napove Y brez napake.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kvadrat-brez-korelacije
besedilo: »Morda pa pomaga krivulja: če je $X$ standardno normalna in $Y = X^2$, je $\rho = 0$, krivulja $y = x^2$ pa $Y$ napove brez napake.« -/
theorem kvadrat_x {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X : Ω → ℝ} [IsProbabilityMeasure P] (hX : Measurable X) (h : P.map X = gaussianReal 0 1) : rho P X (fun ω => X ω ^ 2) = 0 ∧ ∫ ω, ((fun ω => X ω ^ 2) ω - X ω ^ 2) ^ 2 ∂P = 0 := by
  ((obtain ⟨h1, h2, h3, -⟩ := gauss_L2 hX h; refine ⟨?_, by simp⟩); have h4 := integral_map (μ := P) hX.aemeasurable (f := fun x : ℝ => x * x ^ 2) (by fun_prop)); rw [h, gauss_liho] at h4; rw [rho, K_rac h1 h2, h3, ← h4]; simp
example := kvadrat_x (P := gaussianReal 0 1) measurable_id Measure.map_id
/-- X je standardno normalna, S od nje neodvisen predznak (met poštenega kovanca). -/
structure Kov2 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (S X : Ω → ℝ) : Prop where
  mera : IsProbabilityMeasure P
  mS : Measurable S
  mX : Measurable X
  zak : P.map X = gaussianReal 0 1
  plus : P.real {ω | S ω = 1} = 1 / 2
  minus : P.real {ω | S ω = -1} = 1 / 2
  neodv : IndepFun S X P
/-- pomozno -/ theorem Kov2.pm {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) : ∀ᵐ ω ∂P, S ω = 1 ∨ S ω = -1 := by
  have := h.mera; have a : MeasurableSet {ω | S ω = 1} := h.mS (measurableSet_singleton 1); have b : MeasurableSet {ω | S ω = -1} := h.mS (measurableSet_singleton (-1)); have h1 : P.real ({ω | S ω = 1} ∪ {ω | S ω = -1}) = 1 := by rw [measureReal_union (Set.disjoint_left.mpr fun ω h1 h2 => by have := h1.symm.trans h2; norm_num at this) b, h.plus, h.minus]; norm_num
  have h3 := probReal_compl_eq_one_sub (μ := P) (a.union b); rw [h1, sub_self] at h3; exact mem_ae_iff.mpr ((measureReal_eq_zero_iff).mp h3)
/-- pomozno -/ theorem Kov2.ver {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) (E : Set Ω) (A B : Set ℝ) (hA : MeasurableSet A) (hB : MeasurableSet B) (h1 : ∀ ω, S ω = 1 → (ω ∈ E ↔ X ω ∈ A)) (h2 : ∀ ω, S ω = -1 → (ω ∈ E ↔ X ω ∈ B)) : P.real E = 1 / 2 * (gaussianReal 0 1).real A + 1 / 2 * (gaussianReal 0 1).real B := by
  have := h.mera; have k : ∀ (s : ℝ) (C : Set ℝ), MeasurableSet C → P.real {ω | S ω = s ∧ X ω ∈ C} = P.real {ω | S ω = s} * (gaussianReal 0 1).real C := fun s C hC => by have h3 := congrArg ENNReal.toReal ((indepFun_iff_measure_inter_preimage_eq_mul.mp h.neodv) {s} C (measurableSet_singleton _) hC); rw [ENNReal.toReal_mul, ← Measure.map_apply h.mX hC, h.zak] at h3; exact h3
  have e : P.real E = P.real ({ω | S ω = 1 ∧ X ω ∈ A} ∪ {ω | S ω = -1 ∧ X ω ∈ B}) := by
    refine measureReal_congr ?_; filter_upwards [h.pm] with ω hω; change ω ∈ E ↔ (S ω = 1 ∧ X ω ∈ A) ∨ (S ω = -1 ∧ X ω ∈ B); rcases hω with h3 | h3; (rw [h1 ω h3]; simp only [h3, true_and]; norm_num); (rw [h2 ω h3]; simp only [h3, true_and]; norm_num)
  have mb : MeasurableSet {ω | S ω = -1 ∧ X ω ∈ B} := (h.mS (measurableSet_singleton _)).inter (h.mX hB); rw [e, measureReal_union (Set.disjoint_left.mpr fun ω h3 h4 => by have := h3.1.symm.trans h4.1; norm_num at this) mb, k 1 A hA, k (-1) B hB, h.plus, h.minus]
/-- pomozno -/ theorem gauss_neg (A : Set ℝ) (hA : MeasurableSet A) : (gaussianReal 0 1).real {x | -x ∈ A} = (gaussianReal 0 1).real A := by (have h := map_measureReal_apply (μ := gaussianReal 0 1) (by fun_prop : Measurable fun x : ℝ => -x) hA); rw [gaussianReal_map_neg, neg_zero] at h; exact h.symm
/-- pomozno -/ theorem Kov2.zakY {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) : P.map (fun ω => S ω * X ω) = gaussianReal 0 1 := by
  ((have := h.mera; have m : Measurable fun ω => S ω * X ω := h.mS.mul h.mX); refine Measure.ext fun A hA => ?_); (have h1 := h.ver ((fun ω => S ω * X ω) ⁻¹' A) A {x | -x ∈ A} hA (measurable_neg hA) (fun ω h1 => by simp [h1]) (fun ω h1 => by simp [h1])); rw [gauss_neg A hA, ← map_measureReal_apply m hA] at h1
  ((refine (ENNReal.toReal_eq_toReal_iff' (by finiteness) (by finiteness)).mp ?_); change Measure.real _ _ = Measure.real _ _); linarith
/-- pomozno -/ theorem Kov2.K0 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) : ∫ ω, X ω * (S ω * X ω) ∂P = 0 ∧ cov[X, fun ω => S ω * X ω; P] = 0 := by
  ((have := h.mera; have m : Measurable fun ω => S ω * X ω := h.mS.mul h.mX); obtain ⟨h1, -, h3, h4⟩ := gauss_L2 h.mX h.zak); obtain ⟨k1, -, k3, -⟩ := gauss_L2 m h.zakY; have eS : ∫ ω, S ω ∂P = 0 := by
    (have e : S =ᵐ[P] fun ω => {ω | S ω = 1}.indicator (fun _ => (1 : ℝ)) ω - {ω | S ω = -1}.indicator (fun _ => (1 : ℝ)) ω := by filter_upwards [h.pm] with ω hω; rcases hω with h5 | h5 <;> simp [Set.indicator, h5] <;> norm_num); have a : MeasurableSet {ω | S ω = 1} := h.mS (measurableSet_singleton 1)
    have b : MeasurableSet {ω | S ω = -1} := h.mS (measurableSet_singleton (-1)); rw [integral_congr_ae e, integral_sub ((integrable_const _).indicator a) ((integrable_const _).indicator b), integral_indicator_const _ a, integral_indicator_const _ b]; change P.real {ω | S ω = 1} • (1 : ℝ) - P.real {ω | S ω = -1} • (1 : ℝ) = 0; rw [h.plus, h.minus, sub_self]
  have e : ∫ ω, X ω * (S ω * X ω) ∂P = 0 := by
    (((have h5 := (h.neodv.comp measurable_id (by fun_prop : Measurable fun x : ℝ => x ^ 2)).integral_fun_mul_eq_mul_integral h.mS.aestronglyMeasurable (h.mX.pow_const 2).aestronglyMeasurable); simp only [Function.comp_apply, id] at h5); (rw [show ∫ ω, X ω * (S ω * X ω) ∂P = ∫ ω, S ω * X ω ^ 2 ∂P from integral_congr_ae (ae_of_all _ fun ω => by ring), h5]); change (∫ ω, S ω ∂P) * _ = 0); rw [eS, zero_mul]
  exact ⟨e, by rw [K_rac h1 k1, e, h3]; ring⟩
/-- pomozno -/ theorem Kov2.odv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) : P.real {ω | |X ω| ≤ 1 ∧ 1 < |S ω * X ω|} = 0 ∧ 0 < P.real {ω | |X ω| ≤ 1} ∧ 0 < P.real {ω | 1 < |S ω * X ω|} := by
  (have := h.mera; have m : Measurable fun ω => S ω * X ω := h.mS.mul h.mX); have mA : MeasurableSet {x : ℝ | |x| ≤ 1} := measurableSet_le (by fun_prop) measurable_const
  ((have mB : MeasurableSet {x : ℝ | 1 < |x|} := measurableSet_lt measurable_const (by fun_prop)); have p : ∀ C : Set ℝ, volume C ≠ 0 → 0 < (gaussianReal 0 1).real C := fun C hC => ENNReal.toReal_pos (fun h0 => hC (gaussianReal_absolutelyContinuous' 0 one_ne_zero h0)) (by finiteness)); refine ⟨?_, ?_, ?_⟩
  · (rw [measureReal_eq_zero_iff]; have h0 : ∀ᵐ ω ∂P, ¬ (|X ω| ≤ 1 ∧ 1 < |S ω * X ω|) := by filter_upwards [h.pm] with ω hω; rcases hω with h5 | h5 <;> simp [h5]); simpa only [not_not] using ae_iff.mp h0
  · have h1 := map_measureReal_apply (μ := P) h.mX mA; rw [h.zak] at h1; refine lt_of_lt_of_eq (p _ ?_) h1; rw [show {x : ℝ | |x| ≤ 1} = Icc (-1) 1 from Set.ext fun x => by rw [Set.mem_ofPred_eq, abs_le]; rfl]; simp
  · (have h1 := map_measureReal_apply (μ := P) m mB; rw [h.zakY] at h1; refine lt_of_lt_of_eq (p _ ?_) h1; refine (lt_of_lt_of_le ?_ (measure_mono (show Ioo (1 : ℝ) 2 ⊆ _ from fun x hx => hx.1.trans_le (le_abs_self x)))).ne'); simp
/-- pomozno -/ theorem Kov2.ni {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) : ¬IndepFun X (fun ω => S ω * X ω) P := fun hi => by
  ((obtain ⟨h1, h2, h3⟩ := h.odv; have h4 := congrArg ENNReal.toReal ((indepFun_iff_measure_inter_preimage_eq_mul.mp hi) {x : ℝ | |x| ≤ 1} {x : ℝ | 1 < |x|} (measurableSet_le (by fun_prop) measurable_const) (measurableSet_lt measurable_const (by fun_prop)))); rw [ENNReal.toReal_mul] at h4); exact (mul_pos h2 h3).ne' (h4.symm.trans h1)
/-- Y = SX je standardno normalna in s X nekorelirana, a |Y| = |X|, zato sta spremenljivki odvisni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kovanec-normalna
besedilo: »Primer: $X$ je standardno normalna, predznak $S = \pm 1$ določi met kovanca in $Y = SX$. Tudi $Y$ je standardno normalna, kovarianca je $0$, vendar je $|Y| = |X|$, kar je zelo močna odvisnost.« -/
theorem kovanec {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) : P.map (fun ω => S ω * X ω) = gaussianReal 0 1 ∧ cov[X, fun ω => S ω * X ω; P] = 0 ∧ (∀ᵐ ω ∂P, |S ω * X ω| = |X ω|) ∧ ¬IndepFun X (fun ω => S ω * X ω) P := by refine ⟨h.zakY, h.K0.2, ?_, h.ni⟩; filter_upwards [h.pm] with ω hω; rcases hω with h5 | h5 <;> simp [h5]
/-- pomozno -/ theorem wS : Kov2 ((((1 / 2 : ℝ≥0∞) • Measure.dirac (1 : ℝ) + (1 / 2 : ℝ≥0∞) • Measure.dirac (-1)) : Measure ℝ).prod (gaussianReal 0 1)) (fun z : ℝ × ℝ => z.1) (fun z => z.2) := by
  set μ := (((1 / 2 : ℝ≥0∞) • Measure.dirac (1 : ℝ) + (1 / 2 : ℝ≥0∞) • Measure.dirac (-1)) : Measure ℝ)
  (have hμ : IsProbabilityMeasure μ := ⟨by simp [μ, ENNReal.inv_two_add_inv_two]⟩); have k : ∀ a : ℝ, (μ.prod (gaussianReal 0 1)).real {ω : ℝ × ℝ | ω.1 = a} = μ.real {a} := fun a => by have h := map_measureReal_apply (μ := μ.prod (gaussianReal 0 1)) measurable_fst (measurableSet_singleton a); rw [Measure.map_fst_prod, measure_univ, one_smul] at h; exact h.symm
  refine ⟨inferInstance, measurable_fst, measurable_snd, by simp, ?_, ?_, indepFun_prod measurable_id measurable_id⟩ <;> rw [k] <;> simp [μ, Measure.real, Set.indicator] <;> norm_num
example := kovanec wS
/-- Porazdelitev Y = SX: P(Y ≤ y) = ½P(X ≤ y) + ½P(−X ≤ y) = Φ(y).
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga2-predznak
besedilo: »Za $Y = SX$ je zaradi simetrije $P(Y \le y) = \frac{1}{2}P(X \le y) + \frac{1}{2}P(-X \le y) = \Phi(y)$, torej je $Y \sim N(0, 1)$.« -/
theorem naloga2_predznak {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) (y : ℝ) : P.real {ω | S ω * X ω ≤ y} = 1 / 2 * P.real {ω | X ω ≤ y} + 1 / 2 * P.real {ω | -X ω ≤ y} ∧ P.real {ω | S ω * X ω ≤ y} = Fi y := by
  have a1 := map_measureReal_apply (μ := P) h.mX (measurableSet_Iic (a := y)); have a2 := map_measureReal_apply (μ := P) h.mX (measurable_neg (measurableSet_Iic (a := y))); have a3 := map_measureReal_apply (μ := P) (h.mS.mul h.mX) (measurableSet_Iic (a := y)); rw [h.zak] at a1 a2; rw [show P.map (S * X) = _ from h.zakY] at a3
  have a4 : (gaussianReal 0 1).real (Neg.neg ⁻¹' Iic y) = (gaussianReal 0 1).real (Iic y) := gauss_neg (Iic y) measurableSet_Iic; refine ⟨?_, a3.symm⟩; change P.real ((S * X) ⁻¹' Iic y) = 1 / 2 * P.real (X ⁻¹' Iic y) + 1 / 2 * P.real (X ⁻¹' (Neg.neg ⁻¹' Iic y)); rw [← a3, ← a1, ← a2, a4]; ring
example := naloga2_predznak wS 1
/-- E(XY) = E(SX²) = 0, torej ρ = 0.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga2-kovarianca
besedilo: »Kovarianca: $E(XY) = E(SX^2) = E(S)E(X^2) = 0$, torej $\rho = 0$.« -/
theorem naloga2_kov {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) : ∫ ω, X ω * (S ω * X ω) ∂P = 0 ∧ rho P X (fun ω => S ω * X ω) = 0 := ⟨h.K0.1, by rw [rho, h.K0.2, zero_div]⟩
example := naloga2_kov wS
/-- Dogodek |X| ≤ 1, |Y| > 1 ima verjetnost 0, produkt ni 0; X + Y = 0 ima verjetnost ½, zato skupne gostote ni.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga2-odvisnost
besedilo: »Odvisnost: $P(|X| \le 1, |Y| > 1) = 0$, ker je $|Y| = |X|$, produkt verjetnosti pa ni $0$. Izrek zahteva, da je dvorazsežno normalen vektor. Tu ni: $X + Y$ je $0$ z verjetnostjo $\frac{1}{2}$, kar pri skupni gostoti ne bi bilo mogoče.« -/
theorem naloga2_odv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X S : Ω → ℝ} (h : Kov2 P S X) : P.real {ω | |X ω| ≤ 1 ∧ 1 < |S ω * X ω|} = 0 ∧ P.real {ω | |X ω| ≤ 1} * P.real {ω | 1 < |S ω * X ω|} ≠ 0 ∧ P.real {ω | X ω + S ω * X ω = 0} = 1 / 2 ∧ ¬∃ f, Zvezna P (fun ω => (X ω, S ω * X ω)) f := by
  (have := h.mera; have m : Measurable fun ω => S ω * X ω := h.mS.mul h.mX); have n := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero
  (have k : P.real {ω | X ω + S ω * X ω = 0} = 1 / 2 := by (rw [h.ver {ω | X ω + S ω * X ω = 0} {0} univ (measurableSet_singleton 0) .univ (fun ω h1 => by simp only [Set.mem_ofPred_eq, h1, one_mul, Set.mem_singleton_iff]; constructor <;> intro h2 <;> linarith) fun ω h1 => by simp [h1]]); simp [Measure.real, measure_singleton]); refine ⟨h.odv.1, (mul_pos h.odv.2.1 h.odv.2.2).ne', k, fun ⟨f, hf⟩ => ?_⟩
  (have hm : MeasurableSet {z : ℝ × ℝ | z.1 + z.2 = 0} := measurableSet_eq_fun (by fun_prop) measurable_const); have h0 : volume {z : ℝ × ℝ | z.1 + z.2 = 0} = 0 := by
    ((rw [Measure.volume_eq_prod, Measure.measure_prod_null hm]; refine ae_of_all _ fun x => ?_); have e : (Prod.mk x ⁻¹' {z : ℝ × ℝ | z.1 + z.2 = 0}) = {-x} := by ext y; simp only [Set.mem_preimage, Set.mem_ofPred_eq, Set.mem_singleton_iff]; constructor <;> intro h <;> linarith); exact (congrArg _ e).trans (measure_singleton _)
  have h1 := hf.ver _ hm; rw [Measure.restrict_eq_zero.mpr h0, integral_zero_measure] at h1; rw [show P.real {ω | X ω + S ω * X ω = 0} = 0 from h1] at k; norm_num at k
example := naloga2_odv wS

/-! ## Primer 1: dvakrat poslani bit -/
/-- Verjetnosti trojic (poslani bit, napaka prve kopije, napaka druge kopije): bit 1/2, neodvisni napaki 0,1. -/
noncomputable def t8 : Fin 2 × Fin 2 × Fin 2 → ℝ := fun i => 0.5 * ((![0.9, 0.1] : Fin 2 → ℝ) i.2.1 * (![0.9, 0.1] : Fin 2 → ℝ) i.2.2)
/-- Poslani bit. -/
noncomputable def xB (i : Fin 2 × Fin 2 × Fin 2) : ℝ := (![0, 1] : Fin 2 → ℝ) i.1
/-- Število prejetih enic: kopija je pri napaki 1 obrnjena. -/
noncomputable def yB (i : Fin 2 × Fin 2 × Fin 2) : ℝ := (![![0, 1], ![1, 0]] : Fin 2 → Fin 2 → ℝ) i.1 i.2.1 + (![![0, 1], ![1, 0]] : Fin 2 → Fin 2 → ℝ) i.1 i.2.2
/-- pomozno -/ theorem w8 : Por (mD t8) (fun i => i) (fun i => i) t8 := zD _ _ (fun _ _ h => h) (fun i => by obtain ⟨i, j, k⟩ := i; fin_cases i <;> fin_cases j <;> fin_cases k <;> norm_num [t8]) (by norm_num [Fintype.sum_prod_type, t8])
/-- pomozno -/ theorem bit_ver {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) (Q : Fin 2 × Fin 2 × Fin 2 → Prop) [DecidablePred Q] : P.real {ω | Q (T ω)} = ∑ i, if Q i then t8 i else 0 := h.ver Q (Set.toFinite _).measurableSet
/-- pomozno -/ theorem bit_tab {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) : P.real {ω | xB (T ω) = 0} = 0.5 ∧ P.real {ω | xB (T ω) = 1} = 0.5 ∧ P.real {ω | xB (T ω) = 0 ∧ yB (T ω) = 0} = 0.405 ∧ P.real {ω | xB (T ω) = 0 ∧ yB (T ω) = 1} = 0.09 ∧ P.real {ω | xB (T ω) = 0 ∧ yB (T ω) = 2} = 0.005 ∧
    P.real {ω | xB (T ω) = 1 ∧ yB (T ω) = 0} = 0.005 ∧ P.real {ω | xB (T ω) = 1 ∧ yB (T ω) = 1} = 0.09 ∧ P.real {ω | xB (T ω) = 1 ∧ yB (T ω) = 2} = 0.405 ∧
    P.real {ω | yB (T ω) = 0} = 0.41 ∧ P.real {ω | yB (T ω) = 1} = 0.18 ∧ P.real {ω | yB (T ω) = 2} = 0.41 := by
  classical
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  (refine (bit_ver h fun i => xB i = 0).trans ?_; norm_num [Fintype.sum_prod_type, xB, t8]); (refine (bit_ver h fun i => xB i = 1).trans ?_; norm_num [Fintype.sum_prod_type, xB, t8]); (refine (bit_ver h fun i => xB i = 0 ∧ yB i = 0).trans ?_; norm_num [Fintype.sum_prod_type, xB, yB, t8]); (refine (bit_ver h fun i => xB i = 0 ∧ yB i = 1).trans ?_; norm_num [Fintype.sum_prod_type, xB, yB, t8])
  (refine (bit_ver h fun i => xB i = 0 ∧ yB i = 2).trans ?_; norm_num [Fintype.sum_prod_type, xB, yB, t8]); (refine (bit_ver h fun i => xB i = 1 ∧ yB i = 0).trans ?_; norm_num [Fintype.sum_prod_type, xB, yB, t8]); (refine (bit_ver h fun i => xB i = 1 ∧ yB i = 1).trans ?_; norm_num [Fintype.sum_prod_type, xB, yB, t8])
  (refine (bit_ver h fun i => xB i = 1 ∧ yB i = 2).trans ?_; norm_num [Fintype.sum_prod_type, xB, yB, t8]); (refine (bit_ver h fun i => yB i = 0).trans ?_; norm_num [Fintype.sum_prod_type, yB, t8]); (refine (bit_ver h fun i => yB i = 1).trans ?_; norm_num [Fintype.sum_prod_type, yB, t8]); (refine (bit_ver h fun i => yB i = 2).trans ?_; norm_num [Fintype.sum_prod_type, yB, t8])
/-- pomozno -/ theorem bit_pog {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) (x y : ℝ) : (P[|{ω | xB (T ω) = x}]).real {ω | yB (T ω) = y} = P.real {ω | xB (T ω) = x ∧ yB (T ω) = y} / P.real {ω | xB (T ω) = x} ∧ (P[|{ω | yB (T ω) = y}]).real {ω | xB (T ω) = x} = P.real {ω | xB (T ω) = x ∧ yB (T ω) = y} / P.real {ω | yB (T ω) = y} := by
  constructor; (exact pogojna _ _ (h.merljiva (Set.toFinite {i | xB i = x}).measurableSet)); (rw [pogojna {ω | yB (T ω) = y} _ (h.merljiva (Set.toFinite {i | yB i = y}).measurableSet), Set.inter_comm]; rfl)
/-- Podatki modela: oba bita sta enako verjetna, kopiji se pokvarita neodvisno z verjetnostjo 0,1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer1-podatki
besedilo: »Vsaka kopija se neodvisno od druge pokvari z verjetnostjo $0{,}1$.« -/
theorem primer1_podatki {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) : P.real {ω | (T ω).2.1 = 1} = 0.1 ∧ P.real {ω | (T ω).2.2 = 1} = 0.1 ∧ P.real {ω | (T ω).2.1 = 1 ∧ (T ω).2.2 = 1} = 0.1 * 0.1 := by
  refine ⟨(bit_ver h fun i => i.2.1 = 1).trans ?_, (bit_ver h fun i => i.2.2 = 1).trans ?_, (bit_ver h fun i => i.2.1 = 1 ∧ i.2.2 = 1).trans ?_⟩ <;> norm_num [Fintype.sum_prod_type, t8]
example := primer1_podatki w8
/-- Pravilo produkta za skupno verjetnost.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#formula-produkt
besedilo: »$P(X = x, Y = y) = P(X = x)\,P(Y = y \mid X = x)$« -/
theorem formula_produkt {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : Measurable X) (x y : ℝ) (h : P.real {ω | X ω = x} ≠ 0) : P.real {ω | X ω = x ∧ Y ω = y} = P.real {ω | X ω = x} * (P[|{ω | X ω = x}]).real {ω | Y ω = y} := by rw [pogojna_verjetnost hX, mul_div_cancel₀ _ h]
example := have := wA.mera; formula_produkt (P := mD tA) (X := fun i => ((v4 i).1)) (Y := fun i => ((v4 i).2)) (measurable_of_finite _) 1 1 (by rw [((postavitev_A wA).2.1)]; norm_num)
/-- Korelacijski koeficient s pričakovanimi vrednostmi.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#formula-ro
besedilo: »$\rho = \dfrac{E(XY) - E(X)E(Y)}{\sqrt{D(X)\,D(Y)}}$« -/
theorem formula_rho {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) : rho P X Y = (∫ ω, X ω * Y ω ∂P - (∫ ω, X ω ∂P) * ∫ ω, Y ω ∂P) / √(Var[X; P] * Var[Y; P]) := by rw [rho, K_rac hX hY, Real.sqrt_mul (variance_nonneg _ _)]
example := formula_rho ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1)
/-- Pri X = 1 je Y binomska z n = 2 in p = 0,9, pri X = 0 je vrstni red obrnjen.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer1-binomska
besedilo: »Pri $X = 1$ je $Y$ binomska z $n = 2$ in $p = 0{,}9$: vrednosti $0$, $1$, $2$ imajo verjetnosti $0{,}01$; $0{,}18$; $0{,}81$. Pri $X = 0$ je vrstni red obrnjen.« -/
theorem primer1_binomska {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) : (∀ k : Fin 3, (P[|{ω | xB (T ω) = 1}]).real {ω | yB (T ω) = (k : ℕ)} = (Nat.choose 2 k : ℝ) * 0.9 ^ (k : ℕ) * 0.1 ^ (2 - (k : ℕ)) ∧ (P[|{ω | xB (T ω) = 1}]).real {ω | yB (T ω) = (k : ℕ)} = (![0.01, 0.18, 0.81] : Fin 3 → ℝ) k) ∧
    ∀ k : Fin 3, (P[|{ω | xB (T ω) = 0}]).real {ω | yB (T ω) = (k : ℕ)} = (![0.81, 0.18, 0.01] : Fin 3 → ℝ) k := by
  obtain ⟨a, b, c, d, e, f, g, k, -⟩ := bit_tab h; constructor <;> intro j <;> fin_cases j <;> simp only [(bit_pog h _ _).1] <;> norm_num [a, b, c, d, e, f, g, k]
example := primer1_binomska w8
/-- Vsoti po stolpcih in obe pogojni verjetnosti.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer1-pogojni
besedilo: »$P(X = 1 \mid Y = 2) = 0{,}405/0{,}41 \approx 0{,}988$ in $P(X = 1 \mid Y = 1) = 0{,}09/0{,}18 = 0{,}5$.« -/
theorem primer1_pogojni {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) : P.real {ω | yB (T ω) = 2} = 0.41 ∧ P.real {ω | yB (T ω) = 1} = 0.18 ∧ (P[|{ω | yB (T ω) = 2}]).real {ω | xB (T ω) = 1} = 0.405 / 0.41 ∧ |(0.405 / 0.41 : ℝ) - 0.988| < 0.0005 ∧ (P[|{ω | yB (T ω) = 1}]).real {ω | xB (T ω) = 1} = 0.09 / 0.18 ∧ (0.09 / 0.18 : ℝ) = 0.5 := by
  obtain ⟨a, b, c, d, e, f, g, k, l, m, n⟩ := bit_tab h; refine ⟨n, m, by rw [(bit_pog h _ _).2, k, n], by rw [abs_lt]; norm_num, by rw [(bit_pog h _ _).2, g, m], by norm_num⟩
example := primer1_pogojni w8
/-- Pričakovane vrednosti in kovarianca.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer1-kovarianca
besedilo: »Pričakovane vrednosti: $E(X) = 0{,}5$, $E(Y) = 0{,}18 + 2 \cdot 0{,}41 = 1$, $E(XY) = 0{,}09 + 2 \cdot 0{,}405 = 0{,}9$. Zato je $K(X, Y) = 0{,}9 - 0{,}5 = 0{,}4$.« -/
theorem primer1_kov {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) : ∫ ω, xB (T ω) ∂P = 0.5 ∧ ∫ ω, yB (T ω) ∂P = 0.18 + 2 * 0.41 ∧ (0.18 + 2 * 0.41 : ℝ) = 1 ∧ ∫ ω, xB (T ω) * yB (T ω) ∂P = 0.09 + 2 * 0.405 ∧ (0.09 + 2 * 0.405 : ℝ) = 0.9 ∧ cov[fun ω => xB (T ω), fun ω => yB (T ω); P] = 0.4 := by
  (have := h.mera; have a : ∫ ω, xB (T ω) ∂P = 0.5 := by rw [h.E xB]; norm_num [Fintype.sum_prod_type, xB, t8]); have b : ∫ ω, yB (T ω) ∂P = 0.18 + 2 * 0.41 := by rw [h.E yB]; norm_num [Fintype.sum_prod_type, yB, t8]
  (have c : ∫ ω, xB (T ω) * yB (T ω) ∂P = 0.09 + 2 * 0.405 := by rw [h.E fun i => xB i * yB i]; norm_num [Fintype.sum_prod_type, xB, yB, t8]); exact ⟨a, b, by norm_num, c, by norm_num, by rw [K_rac (h.L2 xB) (h.L2 yB), a, b, c]; norm_num⟩
example := primer1_kov w8
/-- Disperziji poslanega bita in števila enic.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer1-disperziji
besedilo: »Disperziji: $D(X) = 0{,}25$ in $D(Y) = 0{,}18 + 4 \cdot 0{,}41 - 1 = 0{,}82$.« -/
theorem primer1_D {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) : Var[fun ω => xB (T ω); P] = 0.25 ∧ Var[fun ω => yB (T ω); P] = 0.18 + 4 * 0.41 - 1 ∧ (0.18 + 4 * 0.41 - 1 : ℝ) = 0.82 := by
  (have := h.mera; refine ⟨?_, ?_, by norm_num⟩); (rw [D_rac (h.L2 xB), (primer1_kov h).1, h.E fun i => xB i ^ 2]; norm_num [Fintype.sum_prod_type, xB, t8]); (rw [D_rac (h.L2 yB), (primer1_kov h).2.1, h.E fun i => yB i ^ 2]; norm_num [Fintype.sum_prod_type, yB, t8])
example := primer1_D w8
/-- pomozno -/ theorem kor (a lo hi : ℝ) (h1 : 0 < hi) (h2 : lo ^ 2 < a) (h3 : a < hi ^ 2) : lo < √a ∧ √a < hi := ⟨Real.lt_sqrt_of_sq_lt h2, (Real.sqrt_lt' h1).mpr h3⟩
/-- pomozno -/ theorem bit_rho {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) : rho P (fun ω => xB (T ω)) (fun ω => yB (T ω)) = 0.4 / √(0.25 * 0.82) ∧ 0.8834 < 0.4 / √(0.25 * 0.82 : ℝ) ∧ 0.4 / √(0.25 * 0.82 : ℝ) < 0.8835 := by
  (((obtain ⟨k1, k2⟩ := kor (0.25 * 0.82) 0.45275 0.45278 (by norm_num) (by norm_num) (by norm_num)); have k0 : 0 < √(0.25 * 0.82 : ℝ) := by linarith); refine ⟨by rw [rho, (primer1_kov h).2.2.2.2.2, (primer1_D h).1, (primer1_D h).2.1, Real.sqrt_mul (by norm_num)]; norm_num, ?_, ?_⟩); (rw [lt_div_iff₀ k0]; linarith); (rw [div_lt_iff₀ k0]; linarith)
/-- Korelacijski koeficient bita in števila enic.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer1-ro
besedilo: »$\rho = 0{,}4/\sqrt{0{,}25 \cdot 0{,}82} \approx 0{,}883$.« -/
theorem primer1_rho {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) : rho P (fun ω => xB (T ω)) (fun ω => yB (T ω)) = 0.4 / √(0.25 * 0.82) ∧
    |0.4 / √(0.25 * 0.82 : ℝ) - 0.883| < 0.0005 := by
  obtain ⟨h1, h2, h3⟩ := bit_rho h; exact ⟨h1, by rw [abs_lt]; constructor <;> linarith⟩
example := primer1_rho w8
/-- Odgovor: verjetnost 98,8 %, bit in število enic sta odvisna.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer1-odgovor
besedilo: »Odgovor: dve prejeti enici pomenita poslano enico z verjetnostjo $98{,}8\,\%$. Bit in število enic sta odvisna, $\rho \approx 0{,}88$. Pri $Y = 1$ sprejemnik napako zazna, ne more pa je popraviti.« -/
theorem primer1_odg {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {T : Ω → Fin 2 × Fin 2 × Fin 2} (h : Por P T (fun i => i) t8) : |(P[|{ω | yB (T ω) = 2}]).real {ω | xB (T ω) = 1} * 100 - 98.8| < 0.05 ∧ ¬IndepFun (fun ω => xB (T ω)) (fun ω => yB (T ω)) P ∧ |rho P (fun ω => xB (T ω)) (fun ω => yB (T ω)) - 0.88| < 0.005 := by
  ((have := h.mera; obtain ⟨h1, h2, h3⟩ := bit_rho h; refine ⟨by rw [(primer1_pogojni h).2.2.1, abs_lt]; norm_num, fun hi => ?_, by rw [h1, abs_lt]; constructor <;> linarith⟩); have h4 := hi.covariance_eq_zero (h.L2 xB) (h.L2 yB)); rw [(primer1_kov h).2.2.2.2.2] at h4; norm_num at h4
example := primer1_odg w8

/-! ## Primer 2: robot in poševna reža -/
/-- pomozno -/ theorem Fi_sim (z : ℝ) : Fi (-z) = 1 - Fi z := by
  ((have n := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero; have h1 : (gaussianReal 0 1).real (Iic (-z)) = (gaussianReal 0 1).real (Ici z) := by rw [← gauss_neg (Iic (-z)) measurableSet_Iic]; congr 1; ext u; simp); rw [Fi, Fi, h1, ← probReal_compl_eq_one_sub measurableSet_Iic, compl_Iic]); exact measureReal_congr Ioi_ae_eq_Ici.symm
/-- pomozno -/ theorem taylor (n : ℕ) : ∀ y : ℝ, 0 ≤ y → 0 ≤ (-1) ^ n * (Real.exp (-y) - ∑ k ∈ Finset.range n, (-y) ^ k / (k.factorial : ℝ)) := by
  induction n with
  | zero => intro y _; simpa using (Real.exp_pos (-y)).le
  | succ n ih =>
    have hd : ∀ y : ℝ, HasDerivAt (fun y : ℝ => (-1) ^ (n + 1) * (Real.exp (-y) - ∑ k ∈ Finset.range (n + 1), (-y) ^ k / (k.factorial : ℝ))) ((-1) ^ n * (Real.exp (-y) - ∑ k ∈ Finset.range n, (-y) ^ k / (k.factorial : ℝ))) y := by
      intro y; have h2 : HasDerivAt (fun y : ℝ => ∑ k ∈ Finset.range (n + 1), (-y) ^ k / (k.factorial : ℝ)) (-∑ k ∈ Finset.range n, (-y) ^ k / (k.factorial : ℝ)) y := by
        (simp_rw [Finset.sum_range_succ']; (rw [← Finset.sum_neg_distrib]; simp only [pow_zero]; refine HasDerivAt.add_const _ (HasDerivAt.fun_sum fun k _ => ?_)); have h3 := ((hasDerivAt_neg y).fun_pow (k + 1)).div_const ((k + 1).factorial : ℝ)); (convert h3 using 1; rw [Nat.factorial_succ]; push_cast; have : (k.factorial : ℝ) ≠ 0 := by positivity); field_simp
      have h4 := ((((hasDerivAt_neg y).exp).sub h2).const_mul ((-1 : ℝ) ^ (n + 1))); convert h4 using 1; ring
    intro y hy; have hm : MonotoneOn (fun y : ℝ => (-1) ^ (n + 1) * (Real.exp (-y) - ∑ k ∈ Finset.range (n + 1), (-y) ^ k / (k.factorial : ℝ))) (Ici 0) := by
      ((refine monotoneOn_of_deriv_nonneg (convex_Ici 0) (fun x _ => (hd x).continuousAt.continuousWithinAt) (fun x _ => (hd x).differentiableAt.differentiableWithinAt) fun x hx => ?_); rw [(hd x).deriv]); rw [interior_Ici] at hx; exact ih x hx.le
    have h0 := hm self_mem_Ici hy hy; simpa [Finset.sum_range_succ'] using h0
/-- Delna vsota vrste za ∫ e^(−u²/2) od 0 do z. -/
noncomputable def Av (n : ℕ) (z : ℝ) : ℝ := ∑ k ∈ Finset.range n, (-1) ^ k * z ^ (2 * k + 1) / (2 ^ k * (k.factorial : ℝ) * (2 * k + 1))
/-- pomozno -/ theorem Av_int (n : ℕ) (z : ℝ) : ∫ u in (0 : ℝ)..z, ∑ k ∈ Finset.range n, (-(u ^ 2 / 2)) ^ k / (k.factorial : ℝ) = Av n z := by
  (((rw [intervalIntegral.integral_finsetSum fun k _ => Continuous.intervalIntegrable (by fun_prop) _ _, Av]); refine Finset.sum_congr rfl fun k _ => ?_); have e : ∀ u : ℝ, (-(u ^ 2 / 2)) ^ k / (k.factorial : ℝ) = ((-1) ^ k / (2 ^ k * (k.factorial : ℝ))) * u ^ (2 * k) := by intro u; rw [neg_pow, div_pow, ← pow_mul]; ring); simp_rw [e]
  rw [intervalIntegral.integral_const_mul, integral_pow]; push_cast; field_simp; simp
/-- pomozno -/ theorem Fi_int (z : ℝ) : Fi z = 1 / 2 + (√(2 * Real.pi))⁻¹ * ∫ u in (0 : ℝ)..z, Real.exp (-(u ^ 2 / 2)) := by
  (have f : ∀ z, Fi z = ∫ u in Iic z, fnor 0 1 u := fun z => by rw [Fi, Measure.real, gaussianReal_apply_eq_integral 0 one_ne_zero, ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Iic fun _ _ => gaussianPDFReal_nonneg _ _ _), fnor_g 0 1 one_pos]; simp); have h0 : Fi 0 = 1 / 2 := by have := Fi_sim 0; rw [neg_zero] at this; linarith
  (have h1 : Fi z - Fi 0 = ∫ u in (0 : ℝ)..z, fnor 0 1 u := by rw [f, f]; exact intervalIntegral.integral_Iic_sub_Iic (fnor_int 0 1 one_pos).1.integrableOn (fnor_int 0 1 one_pos).1.integrableOn); have h2 : ∀ u, fnor 0 1 u = (√(2 * Real.pi))⁻¹ * Real.exp (-(u ^ 2 / 2)) := by
    intro u; rw [fnor]; congr 1; (rw [one_mul, one_div]); (congr 1; ring)
  simp_rw [h2, intervalIntegral.integral_const_mul] at h1; linarith
/-- pomozno -/ theorem Fi_meje (m : ℕ) (z lo hi : ℝ) (hz : 0 ≤ z) (hlo : 1 / 2 ≤ lo) (hhi : 1 / 2 ≤ hi) (h1 : (lo - 1 / 2) * 2.50662828 < Av (2 * m) z) (h2 : Av (2 * m + 1) z < (hi - 1 / 2) * 2.50662827) : lo < Fi z ∧ Fi z < hi := by
  (have p1 := Real.pi_gt_d20; have p2 := Real.pi_lt_d20; have s1 : 2.50662827 < √(2 * Real.pi) := Real.lt_sqrt_of_sq_lt (by norm_num; linarith)); have s2 : √(2 * Real.pi) < 2.50662828 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num; linarith
  (have c : ∀ n, IntervalIntegrable (fun u : ℝ => ∑ k ∈ Finset.range n, (-(u ^ 2 / 2)) ^ k / (k.factorial : ℝ)) volume 0 z := fun n => Continuous.intervalIntegrable (by fun_prop) _ _); have ce : IntervalIntegrable (fun u : ℝ => Real.exp (-(u ^ 2 / 2))) volume 0 z := Continuous.intervalIntegrable (by fun_prop) _ _
  (have i1 := intervalIntegral.integral_mono_on hz (c (2 * m)) ce fun u _ => by have := taylor (2 * m) (u ^ 2 / 2) (by positivity); rw [pow_mul] at this; norm_num at this; exact this); have i2 := intervalIntegral.integral_mono_on hz ce (c (2 * m + 1)) fun u _ => by have := taylor (2 * m + 1) (u ^ 2 / 2) (by positivity); rw [pow_succ, pow_mul] at this; norm_num at this; exact this
  ((rw [Av_int] at i1 i2; rw [Fi_int, inv_mul_eq_div]; have p : 0 < √(2 * Real.pi) := by linarith); constructor); (rw [← sub_lt_iff_lt_add', lt_div_iff₀ p]; nlinarith); (rw [← lt_sub_iff_add_lt', div_lt_iff₀ p]; nlinarith)
/-- pomozno -/ theorem Fi_12 : (0.84134 < Fi 1 ∧ Fi 1 < 0.84135) ∧ 0.97724 < Fi 2 ∧ Fi 2 < 0.97726 := by
  constructor; (refine Fi_meje 5 _ _ _ ?_ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial]); (refine Fi_meje 8 _ _ _ ?_ ?_ ?_ ?_ ?_ <;> norm_num [Av, Finset.sum_range_succ, Nat.factorial])
/-- pomozno -/ theorem nor_pas {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {U : Ω → ℝ} (h : HasGaussianLaw U P) (hE : ∫ ω, U ω ∂P = 0) (s t : ℝ) (hs : 0 < s) (ht : 0 ≤ t) (hD : Var[U; P] = s ^ 2) : P.real {ω | |U ω| ≤ t} = 2 * Fi (t / s) - 1 := by
  ((have n := nullSingletonClass_gaussianReal (μ := 0) (v := 1) one_ne_zero; have h1 := h.map_eq_gaussianReal; rw [hE, hD, ← fnor_slika 0 s] at h1; have mA : MeasurableSet {x : ℝ | |x| ≤ t} := measurableSet_le (by fun_prop) measurable_const); have h2 := map_measureReal_apply_of_aemeasurable (μ := P) h.aemeasurable mA); (rw [h1, map_measureReal_apply (by fun_prop) mA] at h2); refine h2.symm.trans ?_
  (have e : (fun x : ℝ => s * x + 0) ⁻¹' {x : ℝ | |x| ≤ t} = Iic (t / s) \ Iio (-(t / s)) := by ext x; simp only [Set.mem_preimage, Set.mem_ofPred_eq, add_zero, abs_mul, abs_of_pos hs, Set.mem_sdiff, Set.mem_Iic, Set.mem_Iio, not_lt]; rw [← le_div_iff₀' hs, abs_le]; exact and_comm); have p0 : 0 ≤ t / s := by positivity
  ((have sub : Iio (-(t / s)) ⊆ Iic (t / s) := fun x hx => (show x < -(t / s) from hx).le.trans (by linarith)); rw [e, measureReal_sdiff sub measurableSet_Iio, measureReal_congr Iio_ae_eq_Iic]); change Fi (t / s) - Fi (-(t / s)) = _; rw [Fi_sim]; ring
/-- pomozno -/ theorem r2 : (1 / √2 : ℝ) * (1 / √2) = 1 / 2 := by rw [div_mul_div_comm, Real.mul_self_sqrt (by norm_num), one_mul]
/-- Matrika zasuka: vrstici sta enotska vektorja pravokotno na režo in vzdolž nje. -/
noncomputable def Az : Matrix (Fin 2) (Fin 2) ℝ := (1 / √2) • !![1, -1; 1, 1]
/-- pomozno -/ theorem Az_S (a b : ℝ) : Az * !![a, b; b, a] * Azᵀ = !![a - b, 0; 0, a + b] := by
  ((unfold Az; rw [Matrix.transpose_smul, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, r2]; have tr : (!![1, -1; 1, 1] : Matrix (Fin 2) (Fin 2) ℝ)ᵀ = !![1, 1; -1, 1] := by ext i j; fin_cases i <;> fin_cases j <;> rfl); rw [tr, Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.smul_of]); ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring
/-- Podatka o kovarianci pomenita ρ = 0 pri robotu A in ρ = 0,75 pri robotu B.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer2-podatki
besedilo: »Pri robotu A je $K(X, Y) = 0$, pri robotu B $0{,}03\,\mathrm{mm^2}$.« -/
theorem primer2_podatki {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {r : ℝ} (h : Norm2 P X Y 0 0 0.2 0.2 r) : Var[X; P] = 0.04 ∧ Var[Y; P] = 0.04 ∧ (cov[X, Y; P] = 0 ↔ r = 0) ∧ (cov[X, Y; P] = 0.03 ↔ r = 0.75) := by obtain ⟨h1, h2, h3⟩ := h.K; rw [h1, h2, h3]; refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith
/-- pomozno -/ theorem wAr : Norm2 (volume.withDensity fun z => ENNReal.ofReal (fN 0 0 0.2 0.2 0 z)) (fun z : ℝ × ℝ => z.1) (fun z => z.2) 0 0 0.2 0.2 0 := wN _ _ _ _ _ (by norm_num) (by norm_num) (by simp)
/-- pomozno -/ theorem wBr : Norm2 (volume.withDensity fun z => ENNReal.ofReal (fN 0 0 0.2 0.2 0.75 z)) (fun z : ℝ × ℝ => z.1) (fun z => z.2) 0 0 0.2 0.2 0.75 := wN _ _ _ _ _ (by norm_num) (by norm_num) (by rw [abs_of_pos] <;> norm_num)
example := primer2_podatki wBr
/-- Zasuk komponent: (U, V) = A(X, Y) in kovariančna matrika AΣAᵀ.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer2-formula
besedilo: »$U = \dfrac{X - Y}{\sqrt 2}$, $V = \dfrac{X + Y}{\sqrt 2}$, $\mathbf\Sigma_{UV} = \mathbf A\,\mathbf\Sigma\,\mathbf A^{\mathsf T}$« -/
theorem primer2_formula {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) : (∀ ω, Az *ᵥ (fun j => par X Y j ω) = ![(X ω - Y ω) / √2, (X ω + Y ω) / √2]) ∧ Kov P (par (fun ω => (X ω - Y ω) / √2) (fun ω => (X ω + Y ω) / √2)) = Az * Kov P (par X Y) * Azᵀ := by
  ((have e : ∀ ω, Az *ᵥ (fun j => par X Y j ω) = ![(X ω - Y ω) / √2, (X ω + Y ω) / √2] := fun ω => by ext i; fin_cases i <;> simp [Az, par, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring); refine ⟨e, ?_⟩); rw [← povzetek_matrika _ (par_L2 hX hY)]; congr 1; ext i ω; rw [e]; fin_cases i <;> rfl
example := primer2_formula ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1)
/-- Račun z matrikami za robota B v enotah 0,01 mm².
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer2-matrike
besedilo: »$$\frac{1}{2}\begin{pmatrix} 1 & -1 \\ 1 & 1 \end{pmatrix}\begin{pmatrix} 4 & 3 \\ 3 & 4 \end{pmatrix}\begin{pmatrix} 1 & 1 \\ -1 & 1 \end{pmatrix} = \begin{pmatrix} 1 & 0 \\ 0 & 7 \end{pmatrix}$$« -/
theorem primer2_matrike : (1 / 2 : ℝ) • (!![1, -1; 1, 1] * !![4, 3; 3, 4] * !![1, 1; -1, 1]) = (!![1, 0; 0, 7] : Matrix (Fin 2) (Fin 2) ℝ) := by ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]
/-- pomozno -/ theorem rob {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {r : ℝ} (h : Norm2 P X Y 0 0 0.2 0.2 r) : HasGaussianLaw (fun ω => (X ω - Y ω) / √2) P ∧ ∫ ω, (X ω - Y ω) / √2 ∂P = 0 ∧ Var[fun ω => (X ω - Y ω) / √2; P] = 0.04 * (1 - r) ∧ Var[fun ω => (X ω + Y ω) / √2; P] = 0.04 * (1 + r) := by
  (have := h.gost.mera; obtain ⟨h1, h2, h3⟩ := h.K; have e : (fun ω => (X ω - Y ω) / √2) = fun ω => (1 / √2) * X ω + (-(1 / √2)) * Y ω := by ext ω; ring); have e' : (fun ω => (X ω + Y ω) / √2) = fun ω => (1 / √2) * X ω + (1 / √2) * Y ω := by ext ω; ring
  ((have q := r2; have E : ∀ (Z : Ω → ℝ), Zvezna P Z (fnor 0 0.2) → ∫ ω, Z ω ∂P = 0 := fun Z hZ => by rw [hZ.E (fun x => x) measurable_id]; exact (fnor_E 0 0.2 (by norm_num)).2); have d := normalna_def h); refine ⟨by rw [e]; exact h.komb _ _, ?_, ?_, ?_⟩
  (rw [integral_div, integral_sub (h.L2.1.integrable one_le_two) (h.L2.2.integrable one_le_two), E X d.1, E Y d.2.1]; simp); (rw [e, D_XY h.L2.1 h.L2.2, h1, h2, h3]; linear_combination (0.08 - 0.08 * r) * q); (rw [e', D_XY h.L2.1 h.L2.2, h1, h2, h3]; linear_combination (0.08 + 0.08 * r) * q)
/-- Robot B: odklon pravokotno na režo je 0,1 mm, vzdolž reže √0,07 mm.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer2-odklon
besedilo: »Torej je $D(U) = 0{,}01\,\mathrm{mm^2}$ in $\sigma_U = 0{,}1\,\mathrm{mm}$. Vzdolž reže je odklon $\sqrt{0{,}07} \approx 0{,}265\,\mathrm{mm}$.« -/
theorem primer2_odklon {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Norm2 P X Y 0 0 0.2 0.2 0.75) : Var[fun ω => (X ω - Y ω) / √2; P] = 0.01 ∧ √(Var[fun ω => (X ω - Y ω) / √2; P]) = 0.1 ∧ √(Var[fun ω => (X ω + Y ω) / √2; P]) = √0.07 ∧ |√(0.07 : ℝ) - 0.265| < 0.0005 := by
  ((have h1 : Var[fun ω => (X ω - Y ω) / √2; P] = 0.01 := by rw [(rob h).2.2.1]; norm_num); obtain ⟨k1, k2⟩ := kor 0.07 0.2645 0.2646 (by norm_num) (by norm_num) (by norm_num)); refine ⟨h1, by rw [h1, show (0.01 : ℝ) = 0.1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)], by rw [(rob h).2.2.2]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := primer2_odklon wBr
/-- Robot A: kovariančna matrika je 0,04-kratnik enotske in po zasuku enaka, odklon je 0,2 mm.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer2-robot-a
besedilo: »Robot A: $\mathbf\Sigma$ je $0{,}04$-kratnik enotske matrike, zato je po zasuku enaka in $\sigma_U = 0{,}2\,\mathrm{mm}$.« -/
theorem primer2_A {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (h : Norm2 P X Y 0 0 0.2 0.2 0) : Kov P (par X Y) = (0.04 : ℝ) • 1 ∧ Az * Kov P (par X Y) * Azᵀ = Kov P (par X Y) ∧ √(Var[fun ω => (X ω - Y ω) / √2; P]) = 0.2 := by
  ((obtain ⟨h1, h2, h3⟩ := h.K; have k : Kov P (par X Y) = !![0.04, 0; 0, 0.04] := by rw [Kov_par h.L2.1 h.L2.2, h1, h2, h3]; norm_num); refine ⟨?_, by rw [k, Az_S]; norm_num, by rw [(rob h).2.2.1, show (0.04 * (1 - 0) : ℝ) = 0.2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]⟩); rw [k]; ext i j; fin_cases i <;> fin_cases j <;> simp
example := primer2_A wAr
/-- Verjetnosti pri obeh robotih: 2Φ(2) − 1 in 2Φ(1) − 1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer2-verjetnosti
besedilo: »Pri B je meja $2\sigma_U$, zato je verjetnost $2\Phi(2) - 1 \approx 0{,}954$. Pri A je meja $1\sigma_U$, verjetnost je $2\Phi(1) - 1 \approx 0{,}683$.« -/
theorem primer2_ver {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} : (Norm2 P X Y 0 0 0.2 0.2 0.75 → P.real {ω | |(X ω - Y ω) / √2| ≤ 0.2} = 2 * Fi 2 - 1) ∧ |2 * Fi 2 - 1 - 0.954| < 0.001 ∧ (Norm2 P X Y 0 0 0.2 0.2 0 → P.real {ω | |(X ω - Y ω) / √2| ≤ 0.2} = 2 * Fi 1 - 1) ∧ |2 * Fi 1 - 1 - 0.683| < 0.0005 := by
  (refine ⟨fun h => ?_, by rw [abs_lt]; constructor <;> linarith [Fi_12.2.1, Fi_12.2.2], fun h => ?_, by rw [abs_lt]; constructor <;> linarith [Fi_12.1.1, Fi_12.1.2]⟩); (rw [nor_pas (rob h).1 (rob h).2.1 0.1 0.2 (by norm_num) (by norm_num) (by rw [(rob h).2.2.1]; norm_num)]; norm_num); (rw [nor_pas (rob h).1 (rob h).2.1 0.2 0.2 (by norm_num) (by norm_num) (by rw [(rob h).2.2.1]; norm_num)]; norm_num)
example := primer2_ver.1 wBr
example := primer2_ver.2.2.1 wAr

/-! ## Prekrivanje izpadov, primer 4, naloga 3 in kviz -/
/-- Tabela: vsak strežnik stoji 10 % časa, oba hkrati delež q. -/
noncomputable def tS (q : ℝ) : Fin 2 × Fin 2 → ℝ := fun i => (![![0.8 + q, 0.1 - q], ![0.1 - q, q]] : Fin 2 → Fin 2 → ℝ) i.1 i.2
/-- pomozno -/ theorem wSq (q : ℝ) (h0 : 0 ≤ q) (h1 : q ≤ 0.1) : Por (mD (tS q)) (fun i => ((v4 i).1, (v4 i).2)) v4 (tS q) := zD v4 (tS q) v4_inj (fun i => by obtain ⟨i, j⟩ := i; fin_cases i <;> fin_cases j <;> simp [tS] <;> linarith) (by simp [Fintype.sum_prod_type, tS]; ring)
/-- Pri prekrivanju q je ρ = (q − 0,01)/0,09: najmanj −1/9 pri razmaknjenih izpadih (nikoli −1), največ 1 pri enakih; povprečno število izpadlih je ves čas 0,2, disperzija pa raste s q.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#prekrivanje
besedilo: »Meja $|\rho| \le 1$ velja za vsak par z disperzijama, ne pove pa, ali jo dani robni porazdelitvi sploh lahko dosežeta.« -/
theorem prekrivanje {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} (q : ℝ) (h : Por P (fun ω => (X ω, Y ω)) v4 (tS q)) : rho P X Y = (q - 0.01) / 0.09 ∧ (-(1 / 9) ≤ rho P X Y ∧ rho P X Y ≤ 1) ∧ (rho P X Y = -(1 / 9) ↔ q = 0) ∧ (rho P X Y = 1 ↔ q = 0.1) ∧ ∫ ω, (X ω + Y ω) ∂P = 0.2 ∧ Var[fun ω => X ω + Y ω; P] = 0.16 + 2 * q := by
  (have := h.mera; have q0 : 0 ≤ q := by have h1 := h.verj (1, 1); rw [show tS q (1, 1) = q from rfl] at h1; rw [← h1]; exact measureReal_nonneg); have q1 : 0 ≤ 0.1 - q := by have h1 := h.verj (0, 1); rw [show tS q (0, 1) = 0.1 - q from rfl] at h1; rw [← h1]; exact measureReal_nonneg
  ((have l1 := h.L2 fun v => v.1; have l2 := h.L2 fun v => v.2); have a : ∫ ω, X ω ∂P = 0.1 := by rw [h.E fun v => v.1]; simp [Fintype.sum_prod_type, v4, tS]); (have b : ∫ ω, Y ω ∂P = 0.1 := by rw [h.E fun v => v.2]; simp [Fintype.sum_prod_type, v4, tS]); have a2 : Var[X; P] = 0.3 ^ 2 := by rw [D_rac l1, a, h.E fun v => v.1 ^ 2]; simp [Fintype.sum_prod_type, v4, tS]; norm_num
  ((have b2 : Var[Y; P] = 0.3 ^ 2 := by rw [D_rac l2, b, h.E fun v => v.2 ^ 2]; simp [Fintype.sum_prod_type, v4, tS]; norm_num); have c : cov[X, Y; P] = q - 0.01 := by rw [K_rac l1 l2, a, b, h.E fun v => v.1 * v.2]; simp [Fintype.sum_prod_type, v4, tS]; norm_num); (have r : rho P X Y = (q - 0.01) / 0.09 := rho_rac 0.3 0.3 _ _ (by norm_num) (by norm_num) a2 b2 c (by norm_num)); have d := D_XY l1 l2 1 1
  simp only [one_mul, one_pow, mul_one] at d; rw [r]; refine ⟨rfl, ⟨?_, ?_⟩, ?_, ?_, ?_, by rw [d, a2, b2, c]; ring⟩
  (rw [le_div_iff₀ (by norm_num)]; linarith); (rw [div_le_iff₀ (by norm_num)]; linarith); (rw [div_eq_iff (by norm_num)]; constructor <;> intro h <;> linarith); (rw [div_eq_iff (by norm_num)]; constructor <;> intro h <;> linarith); (rw [integral_add (l1.integrable one_le_two) (l2.integrable one_le_two), a, b]; norm_num)
example := prekrivanje 0.08 (wSq 0.08 (by norm_num) (by norm_num))
/-- pomozno -/ theorem sum4 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X N : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hN : MemLp N 2 P) (hi : IndepFun X N P) : cov[X, fun ω => X ω + N ω; P] = Var[X; P] + cov[X, N; P] ∧ cov[X, N; P] = 0 ∧ Var[fun ω => X ω + N ω; P] = Var[X; P] + Var[N; P] := by
  (have h0 := hi.covariance_eq_zero hX hN; have d := D_XY hX hN 1 1; simp only [one_mul, one_pow, mul_one] at d; refine ⟨?_, h0, by rw [d, h0]; ring⟩); rw [← covariance_self hX.aestronglyMeasurable.aemeasurable]; exact covariance_add_right hX hX hN
/-- Napoved X iz Y: zamenjani vlogi v izreku o najboljši linearni napovedi.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer4-formula
besedilo: »$a = \dfrac{K(X, Y)}{D(Y)}$, napaka $D(X)(1 - \rho^2)$ (tokrat napovedujemo $X$ iz $Y$)« -/
theorem primer4_formula {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h0 : 0 < Var[X; P]) (h1 : 0 < Var[Y; P]) (a b : ℝ) : ((∀ a' b' : ℝ, ∫ ω, (X ω - a * Y ω - b) ^ 2 ∂P ≤ ∫ ω, (X ω - a' * Y ω - b') ^ 2 ∂P) ↔ a = cov[X, Y; P] / Var[Y; P] ∧ b = ∫ ω, X ω ∂P - a * ∫ ω, Y ω ∂P) ∧
    IsLeast (range fun p : ℝ × ℝ => ∫ ω, (X ω - p.1 * Y ω - p.2) ^ 2 ∂P) (Var[X; P] * (1 - rho P X Y ^ 2)) := by
  (have e : rho P Y X = rho P X Y := by rw [rho, rho, covariance_comm, mul_comm]); refine ⟨by rw [najboljsa hY hX h1, covariance_comm], by rw [← e]; exact najmanjsa hY hX h1 h0⟩
example := primer4_formula ((wG 2 0 1 1 0).1) ((wG 2 0 1 1 0).2.1) wD.1 wD.2 1 0
/-- Kovarianca signala z meritvijo.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer4-kovarianca
besedilo: »$K(X, Y) = K(X, X) + K(X, N) = 9\,\mathrm{V^2}$, ker je kovarianca linearna v vsaki spremenljivki.« -/
theorem primer4_K {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X N : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hN : MemLp N 2 P) (hi : IndepFun X N P) (h9 : Var[X; P] = 9) : cov[X, fun ω => X ω + N ω; P] = cov[X, X; P] + cov[X, N; P] ∧ cov[X, fun ω => X ω + N ω; P] = 9 := by
  obtain ⟨h1, h2, -⟩ := sum4 hX hN hi; exact ⟨by rw [h1, covariance_self hX.aestronglyMeasurable.aemeasurable], by rw [h1, h2, h9, add_zero]⟩
/-- Disperzija meritve.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer4-disperzija
besedilo: »Zaradi neodvisnosti je $D(Y) = 9 + 3 = 12\,\mathrm{V^2}$.« -/
theorem primer4_D {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X N : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hN : MemLp N 2 P) (hi : IndepFun X N P) (h9 : Var[X; P] = 9) (h3 : Var[N; P] = 3) : Var[fun ω => X ω + N ω; P] = 9 + 3 ∧ (9 + 3 : ℝ) = 12 := ⟨by rw [(sum4 hX hN hi).2.2, h9, h3], by norm_num⟩
/-- pomozno -/ theorem rho4 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X N : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hN : MemLp N 2 P) (hi : IndepFun X N P) (h9 : Var[X; P] = 9) (h3 : Var[N; P] = 3) : rho P X (fun ω => X ω + N ω) = 9 / √(9 * 12) := by rw [rho, (primer4_K hX hN hi h9).2, (primer4_D hX hN hi h9 h3).1, h9, Real.sqrt_mul (by norm_num)]; norm_num
/-- Najboljša linearna ocena signala je 0,75·Y z napako 2,25; ocena Y ima napako 3.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer4-ocena
besedilo: »Faktor je $a = 9/12 = 0{,}75$, najboljša linearna ocena je $0{,}75\,Y$. Korelacijski koeficient je $9/\sqrt{9 \cdot 12} \approx 0{,}866$, napaka $9 \cdot (1 - 0{,}75) = 2{,}25\,\mathrm{V^2}$. Če bi vzeli kar $Y$, bi bila napaka enaka disperziji šuma, $3\,\mathrm{V^2}$.« -/
theorem primer4_ocena {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X N : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hN : MemLp N 2 P) (hi : IndepFun X N P) (eX : ∫ ω, X ω ∂P = 0) (eN : ∫ ω, N ω ∂P = 0) (h9 : Var[X; P] = 9) (h3 : Var[N; P] = 3) :
    (∀ a b : ℝ, (∀ a' b' : ℝ, ∫ ω, (X ω - a * (X ω + N ω) - b) ^ 2 ∂P ≤ ∫ ω, (X ω - a' * (X ω + N ω) - b') ^ 2 ∂P) ↔ a = 9 / 12 ∧ b = 0) ∧ (9 / 12 : ℝ) = 0.75 ∧
    rho P X (fun ω => X ω + N ω) = 9 / √(9 * 12) ∧ |9 / √(9 * 12 : ℝ) - 0.866| < 0.0005 ∧
    IsLeast (range fun p : ℝ × ℝ => ∫ ω, (X ω - p.1 * (X ω + N ω) - p.2) ^ 2 ∂P) (9 * (1 - 0.75)) ∧ (9 * (1 - 0.75) : ℝ) = 2.25 ∧
    ∫ ω, (X ω - (X ω + N ω)) ^ 2 ∂P = 3 := by
  ((have hY : MemLp (fun ω => X ω + N ω) 2 P := hX.add hN); have d := (primer4_D hX hN hi h9 h3).1); (have r := rho4 hX hN hi h9 h3; have eY : ∫ ω, (X ω + N ω) ∂P = 0 := by rw [integral_add (hX.integrable one_le_two) (hN.integrable one_le_two), eX, eN, add_zero]); have f := primer4_formula hX hY (by rw [h9]; norm_num) (by rw [d]; norm_num)
  ((obtain ⟨k1, k2⟩ := kor (9 * 12) 10.392 10.3924 (by norm_num) (by norm_num) (by norm_num)); have k0 : 0 < √(9 * 12 : ℝ) := Real.sqrt_pos.mpr (by norm_num)); refine ⟨fun a b => ?_, by norm_num, r, ?_, ?_, by norm_num, ?_⟩
  · rw [(f a b).1, (primer4_K hX hN hi h9).2, d, eX, eY]; norm_num
  · rw [abs_lt]; constructor
    (rw [lt_sub_iff_add_lt, lt_div_iff₀ k0]; linarith); (rw [sub_lt_iff_lt_add, div_lt_iff₀ k0]; linarith)
  ((have l := (f 0 0).2; rw [r, div_pow, Real.sq_sqrt (by norm_num), h9] at l); convert l using 1; norm_num); (have h5 := D_rac hN; rw [eN, h3] at h5; rw [show ∫ ω, (X ω - (X ω + N ω)) ^ 2 ∂P = ∫ ω, N ω ^ 2 ∂P from integral_congr_ae (ae_of_all _ fun ω => by ring)]; linarith)
/-- Meritev sama ni najboljša linearna ocena signala.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#primer4-podatki
besedilo: »Prišteje se mu šum $N$, neodvisen od signala, z $E(N) = 0$ in $D(N) = 3\,\mathrm{V^2}$. Izmerimo $Y = X + N$.« -/
theorem primer4_podatki {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X N : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hN : MemLp N 2 P) (hi : IndepFun X N P) (eX : ∫ ω, X ω ∂P = 0) (eN : ∫ ω, N ω ∂P = 0) (h9 : Var[X; P] = 9) (h3 : Var[N; P] = 3) : ∫ ω, (X ω - 0.75 * (X ω + N ω)) ^ 2 ∂P = 2.25 ∧ (2.25 : ℝ) < ∫ ω, (X ω - (X ω + N ω)) ^ 2 ∂P := by
  (obtain ⟨a, b, -, -, ⟨⟨p, hp⟩, l⟩, c, d⟩ := primer4_ocena hX hN hi eX eN h9 h3; refine ⟨le_antisymm ?_ ?_, by rw [d]; norm_num⟩); ((have := (a 0.75 0).mpr ⟨by norm_num, rfl⟩ p.1 p.2); rw [show ∫ ω, (X ω - p.1 * (X ω + N ω) - p.2) ^ 2 ∂P = _ from hp, c] at this; simpa using this); (have := l ⟨(0.75, 0), rfl⟩; rw [c] at this; simpa using this)
/-- pomozno -/ theorem w4 : MemLp (gX 3 0) 2 mG ∧ MemLp (gY 0 √3 0) 2 mG ∧ IndepFun (gX 3 0) (gY 0 √3 0) mG ∧ Var[gX 3 0; mG] = 9 ∧ Var[gY 0 √3 0; mG] = 3 := by
  ((obtain ⟨a, b, -, -, c, d, -⟩ := wG 3 0 0 √3 0; refine ⟨a, b, ?_, by rw [c]; norm_num, by rw [d]; norm_num⟩); have h := G_neodv.comp (φ := fun x => 3 * x + 0) (ψ := fun x => 0 + √3 * x + 0) (by fun_prop) (by fun_prop)); (have e : gY 0 √3 0 = fun z : ℝ × ℝ => 0 + √3 * z.2 + 0 := by ext z; simp [gY]); rw [e]; exact h
example := primer4_K w4.1 w4.2.1 w4.2.2.1 w4.2.2.2.1
example := primer4_D w4.1 w4.2.1 w4.2.2.1 w4.2.2.2.1 w4.2.2.2.2
example := primer4_ocena w4.1 w4.2.1 w4.2.2.1 ((wG 3 0 0 √3 0).2.2.1) ((wG 3 0 0 √3 0).2.2.2.1) w4.2.2.2.1 w4.2.2.2.2
example := primer4_podatki w4.1 w4.2.1 w4.2.2.1 ((wG 3 0 0 √3 0).2.2.1) ((wG 3 0 0 √3 0).2.2.2.1) w4.2.2.2.1 w4.2.2.2.2
/-- Matrika Σ₁. -/
def S1 : Matrix (Fin 2) (Fin 2) ℝ := !![4, -3; -3, 9]
/-- Matrika Σ₂. -/
def S2 : Matrix (Fin 2) (Fin 2) ℝ := !![4, 7; 7, 9]
/-- pomozno -/ theorem w27 : Var[gX 2 0; mG] = 4 ∧ Var[gY (-(3 / 2)) √(27 / 4) 0; mG] = 9 ∧ cov[gX 2 0, gY (-(3 / 2)) √(27 / 4) 0; mG] = -3 := by obtain ⟨-, -, -, -, a, b, c⟩ := wG 2 0 (-(3 / 2)) √(27 / 4) 0; rw [a, b, c, Real.sq_sqrt (by norm_num)]; norm_num
/-- Σ₁ je kovariančna matrika nekega vektorja, Σ₂ pa ne more biti.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga3-matriki
besedilo: »$$\mathbf\Sigma_1 = \begin{pmatrix} 4 & -3 \\ -3 & 9 \end{pmatrix}, \quad \mathbf\Sigma_2 = \begin{pmatrix} 4 & 7 \\ 7 & 9 \end{pmatrix}$$« -/
theorem naloga3_matriki {Ω : Type*} [MeasurableSpace Ω] : (∃ (P : Measure (ℝ × ℝ)) (X : Fin 2 → ℝ × ℝ → ℝ), IsProbabilityMeasure P ∧ (∀ i, MemLp (X i) 2 P) ∧ Kov P X = !![4, -3; -3, 9]) ∧ ∀ (P : Measure Ω) (X : Fin 2 → Ω → ℝ), IsProbabilityMeasure P → (∀ i, MemLp (X i) 2 P) → Kov P X ≠ !![4, 7; 7, 9] := by
  (refine ⟨⟨mG, par (gX 2 0) (gY (-(3 / 2)) √(27 / 4) 0), inferInstance, wP 2 0 (-(3 / 2)) √(27 / 4) 0, ?_⟩, fun P X hP hX h => ?_⟩); (rw [Kov_par (wG 2 0 (-(3 / 2)) √(27 / 4) 0).1 (wG 2 0 (-(3 / 2)) √(27 / 4) 0).2.1, w27.1, w27.2.1, w27.2.2]); (have h1 := ((semidefinitna X hX).1 ![-3, 2]).2; rw [h] at h1; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two] at h1; linarith)
example := naloga3_matriki.2 mG (par (gX 1 0) (gY 1 1 0)) inferInstance (wP 1 0 1 1 0)
/-- b) Determinanta Σ₁ je 27, matrika je pozitivno definitna, ρ = −1/2.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga3-prva
besedilo: »b) Determinanta $\mathbf\Sigma_1$ je $4 \cdot 9 - 9 = 27 > 0$, tudi diagonala je pozitivna. Matrika je pozitivno definitna in je lahko kovariančna; $\rho = -3/\sqrt{4 \cdot 9} = -\frac{1}{2}$.« -/
theorem naloga3_prva {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} : S1.det = 4 * 9 - 9 ∧ (4 * 9 - 9 : ℝ) = 27 ∧ S1.PosDef ∧ (Var[X; P] = 4 → Var[Y; P] = 9 → cov[X, Y; P] = -3 → rho P X Y = -3 / √(4 * 9) ∧ rho P X Y = -(1 / 2)) := by
  refine ⟨by rw [S1, Matrix.det_fin_two_of]; norm_num, by norm_num, .of_dotProduct_mulVec_pos ?_ fun x hx => ?_, fun h1 h2 h3 => ⟨?_, ?_⟩⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [S1]
  · (have e : star x ⬝ᵥ (S1 *ᵥ x) = (2 * x 0 - 3 / 2 * x 1) ^ 2 + 27 / 4 * x 1 ^ 2 := by simp [S1, Matrix.mulVec, dotProduct, Fin.sum_univ_two]; ring); rw [e]
    rcases eq_or_ne (x 1) 0 with h | h; ((have h0 : x 0 ≠ 0 := fun h0 => hx (by ext i; fin_cases i <;> simp [h0, h])); have := pow_pos (abs_pos.mpr h0) 2; rw [sq_abs] at this; rw [h]; nlinarith); (positivity)
  (rw [rho, h1, h2, h3, Real.sqrt_mul (by norm_num)]); (exact rho_rac 2 3 (-3) _ (by norm_num) (by norm_num) (by rw [h1]; norm_num) (by rw [h2]; norm_num) h3 (by norm_num))
example := (naloga3_prva (P := mG)).2.2.2 w27.1 w27.2.1 w27.2.2
/-- b) Pri Σ₂ bi dobili negativno determinanto, ρ > 1 in negativno disperzijo.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga3-druga
besedilo: »Pri $\mathbf\Sigma_2$ je determinanta $36 - 49 = -13 < 0$. Dobili bi $\rho = \frac{7}{6} > 1$, zato ne more biti kovariančna. Isto pokaže disperzija: za $\mathbf a = (-3, 2)^{\mathsf T}$ bi bila $36 - 84 + 36 = -12$.« -/
theorem naloga3_druga : S2.det = 36 - 49 ∧ (36 - 49 : ℝ) = -13 ∧ (7 / √(4 * 9) : ℝ) = 7 / 6 ∧ (7 / 6 : ℝ) > 1 ∧ ![-3, 2] ⬝ᵥ (S2 *ᵥ ![-3, 2]) = 36 - 84 + 36 ∧ (36 - 84 + 36 : ℝ) = -12 ∧ ¬S2.PosSemidef := by
  ((have e : ![-3, 2] ⬝ᵥ (S2 *ᵥ ![-3, 2]) = 36 - 84 + 36 := by simp [S2, Matrix.mulVec, dotProduct, Fin.sum_univ_two]; norm_num); refine ⟨by rw [S2, Matrix.det_fin_two_of]; norm_num, by norm_num, ?_, by norm_num, e, by norm_num, fun h => ?_⟩); (rw [show (4 * 9 : ℝ) = 6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]); (have h1 := h.dotProduct_mulVec_nonneg ![-3, 2]; rw [star_trivial, e] at h1; norm_num at h1)
/-- pomozno -/ theorem WX {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (a : ℝ) : cov[fun ω => Y ω - a * X ω, X; P] = cov[X, Y; P] - a * Var[X; P] := by rw [covariance_fun_sub_left hY (hX.const_mul a) hX, covariance_const_mul_left, covariance_self hX.aestronglyMeasurable.aemeasurable, covariance_comm]
/-- c) Nekoreliranost ostanka z X določa a = −3/4.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga3-a-koeficient
besedilo: »c) $K(W, X) = K(X, Y) - aD(X) = -3 - 4a = 0$, zato je $a = -\frac{3}{4}$. To je koeficient najboljše linearne napovedi.« -/
theorem naloga3_koef {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h1 : Var[X; P] = 4) (h3 : cov[X, Y; P] = -3) (a : ℝ) : cov[fun ω => Y ω - a * X ω, X; P] = -3 - 4 * a ∧ (cov[fun ω => Y ω - a * X ω, X; P] = 0 ↔ a = -(3 / 4)) ∧ cov[X, Y; P] / Var[X; P] = -(3 / 4) := by
  rw [WX hX hY, h1, h3]; exact ⟨by ring, by constructor <;> intro h <;> linarith, by norm_num⟩
example := naloga3_koef ((wG 2 0 (-(3 / 2)) √(27 / 4) 0).1) ((wG 2 0 (-(3 / 2)) √(27 / 4) 0).2.1) w27.1 w27.2.2 1
/-- c) Disperzija ostanka.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga3-disperzija
besedilo: »$D(W) = D(Y)(1 - \rho^2) = 9 \cdot \frac{3}{4} = 6{,}75$.« -/
theorem naloga3_D {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h1 : Var[X; P] = 4) (h2 : Var[Y; P] = 9) (h3 : cov[X, Y; P] = -3) : Var[fun ω => Y ω - -(3 / 4) * X ω; P] = Var[Y; P] * (1 - rho P X Y ^ 2) ∧ Var[fun ω => Y ω - -(3 / 4) * X ω; P] = 9 * (3 / 4) ∧ (9 * (3 / 4) : ℝ) = 6.75 := by
  have r := ((naloga3_prva (X := X) (Y := Y) (P := P)).2.2.2 h1 h2 h3).2; have d := (D_abc hX hY (-(3 / 4)) 0).2.2; simp only [sub_zero] at d; rw [d, h1, h2, h3, r]; norm_num
example := naloga3_D ((wG 2 0 (-(3 / 2)) √(27 / 4) 0).1) ((wG 2 0 (-(3 / 2)) √(27 / 4) 0).2.1) w27.1 w27.2.1 w27.2.2
/-- c) Število a in disperzija sta za Σ₁ enolično določena: a = −3/4, D(W) = 6,75.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga3-podatki
besedilo: »Za vektor z matriko $\mathbf\Sigma_1$ poišči število $a$, pri katerem je $W = Y - aX$ nekoreliran z $X$, in izračunaj $D(W)$.« -/
theorem naloga3_podatki {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h : Kov P (par X Y) = S1) : (∃! a : ℝ, cov[fun ω => Y ω - a * X ω, X; P] = 0) ∧ ∀ a : ℝ, cov[fun ω => Y ω - a * X ω, X; P] = 0 → Var[fun ω => Y ω - a * X ω; P] = 6.75 := by
  ((rw [Kov_par hX hY] at h; have h1 : Var[X; P] = 4 := congrFun (congrFun h 0) 0; have h2 : Var[Y; P] = 9 := congrFun (congrFun h 1) 1; have h3 : cov[X, Y; P] = -3 := congrFun (congrFun h 0) 1; have k := fun a => (naloga3_koef hX hY h1 h3 a).2.1); refine ⟨⟨-(3 / 4), (k _).mpr rfl, fun a ha => (k a).mp ha⟩, fun a ha => ?_⟩); rw [(k a).mp ha, (naloga3_D hX hY h1 h2 h3).2.1]; norm_num
example := naloga3_podatki ((wG 2 0 (-(3 / 2)) √(27 / 4) 0).1) ((wG 2 0 (-(3 / 2)) √(27 / 4) 0).2.1) (by rw [Kov_par ((wG 2 0 (-(3 / 2)) √(27 / 4) 0).1) ((wG 2 0 (-(3 / 2)) √(27 / 4) 0).2.1), w27.1, w27.2.1, w27.2.2]; rfl)
/-- c) Pri dvorazsežno normalnem vektorju je tudi (X, W) normalen, zato iz nekoreliranosti sledi neodvisnost.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#naloga3-neodvisnost
besedilo: »Neodvisnost iz nekoreliranosti sledi, če je $(X, Y)$ dvorazsežno normalen: tedaj je tak tudi $(X, W)$, ker je preslikava obrnljiva.« -/
theorem naloga3_neodv {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} {mX mY sX sY r : ℝ} (h : Norm2 P X Y mX mY sX sY r) (a : ℝ) : HasGaussianLaw (fun ω => (X ω, Y ω - a * X ω)) P ∧ (cov[X, fun ω => Y ω - a * X ω; P] = 0 → IndepFun X (fun ω => Y ω - a * X ω) P) := by
  (have g : HasGaussianLaw (fun ω => (X ω, Y ω - a * X ω)) P := h.gauss.map_fun ((ContinuousLinearMap.fst ℝ ℝ ℝ).prod (ContinuousLinearMap.snd ℝ ℝ ℝ - a • ContinuousLinearMap.fst ℝ ℝ ℝ))); exact ⟨g, fun h0 => g.indepFun_of_covariance_eq_zero h0⟩
example := (naloga3_neodv wNp (2 / 3)).2 (by have := wNp.gost.mera; rw [covariance_comm, WX wNp.L2.1 wNp.L2.2, wNp.K.1, wNp.K.2.1]; norm_num)
/-- Kviz: disperzija razlike 2X − Y iz kovariančne matrike.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kviz-disperzija
besedilo: »$\mathbf a = (2, -1)^{\mathsf T}$: $4 \cdot 4 + 9 - 2 \cdot 2 \cdot 3 = 13$.« -/
theorem kviz_D {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h1 : Var[X; P] = 4) (h2 : Var[Y; P] = 9) (h3 : cov[X, Y; P] = 3) : Var[fun ω => 2 * X ω - Y ω; P] = 4 * 4 + 9 - 2 * 2 * 3 ∧ (4 * 4 + 9 - 2 * 2 * 3 : ℝ) = 13 := by
  (have d := D_XY hX hY 2 (-1); rw [h1, h2, h3, show (fun ω => 2 * X ω + -1 * Y ω) = fun ω => 2 * X ω - Y ω by ext ω; ring] at d); exact ⟨by rw [d]; norm_num, by norm_num⟩
/-- pomozno -/ theorem w13 : Var[gX 2 0; mG] = 4 ∧ Var[gY (3 / 2) √(27 / 4) 0; mG] = 9 ∧ cov[gX 2 0, gY (3 / 2) √(27 / 4) 0; mG] = 3 := by obtain ⟨-, -, -, -, a, b, c⟩ := wG 2 0 (3 / 2) √(27 / 4) 0; rw [a, b, c, Real.sq_sqrt (by norm_num)]; norm_num
example := kviz_D ((wG 2 0 (3 / 2) √(27 / 4) 0).1) ((wG 2 0 (3 / 2) √(27 / 4) 0).2.1) w13.1 w13.2.1 w13.2.2
/-- Napačen predznak mešanega člena da 37 namesto 13.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kviz-predznak
besedilo: »Predznak mešanega člena: $2 \cdot 2 \cdot (-1) \cdot 3 = -12$, ne $+12$.« -/
theorem kviz_37 : (2 * 2 * (-1) * 3 : ℝ) = -12 ∧ (4 * 4 + 9 + 12 : ℝ) = 37 ∧ (4 * 4 + 9 + 2 * 2 * (-1) * 3 : ℝ) ≠ 37 := by norm_num
/-- Vsota brez kovariance je 25; to je disperzija le pri nekoreliranih spremenljivkah.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kviz-brez-kovariance
besedilo: »Izpustil si kovarianco. Samo vsoto $4 \cdot 4 + 9$ dobiš pri nekoreliranih spremenljivkah.« -/
theorem kviz_25 {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h1 : Var[X; P] = 4) (h2 : Var[Y; P] = 9) : (Var[fun ω => 2 * X ω + (-1) * Y ω; P] = 4 * 4 + 9 ↔ cov[X, Y; P] = 0) ∧ (4 * 4 + 9 : ℝ) = 25 := by rw [D_XY hX hY, h1, h2]; exact ⟨by constructor <;> intro h <;> linarith, by norm_num⟩
example := kviz_25 ((wG 2 0 (3 / 2) √(27 / 4) 0).1) ((wG 2 0 (3 / 2) √(27 / 4) 0).2.1) w13.1 w13.2.1
/-- pomozno -/ theorem rho_lin {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X N : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hN : MemLp N 2 P) (hi : IndepFun X N P) (h0 : 0 < Var[X; P]) (h1 : Var[N; P] = Var[X; P]) (a b c : ℝ) : rho P X (fun ω => a * X ω + b * N ω + c) = a / √(a ^ 2 + b ^ 2) := by
  ((have k1 : MemLp (fun ω => a * X ω) 2 P := hX.const_mul a); have k2 : MemLp (fun ω => b * N ω) 2 P := hN.const_mul b); (have k : MemLp (fun ω => a * X ω + b * N ω) 2 P := k1.add k2); have z := hi.covariance_eq_zero hX hN
  (have e : cov[X, fun ω => a * X ω + b * N ω; P] = a * Var[X; P] := by refine (covariance_add_right hX k1 k2).trans ?_; rw [covariance_const_mul_right, covariance_const_mul_right, z, covariance_self hX.aestronglyMeasurable.aemeasurable]; ring); rw [rho, covariance_add_const_right (k.integrable one_le_two), variance_add_const k.aestronglyMeasurable, e, D_XY hX hN, z, h1,
    show a ^ 2 * Var[X; P] + b ^ 2 * Var[X; P] + 2 * a * b * 0 = Var[X; P] * (a ^ 2 + b ^ 2) by ring, Real.sqrt_mul h0.le, ← mul_assoc,
    Real.mul_self_sqrt h0.le, mul_comm a, mul_div_mul_left _ _ h0.ne']
/-- Razvrstitev v kvizu: koeficienti −1; −0,71; 0; 0,71; 1.
trditev: UNI-UMFNM-NVER/slucajni-vektorji#kviz-razvrstitev
besedilo: »Koeficienti so $-1$; $-0{,}71$; $0$; $0{,}71$; $1$. Velikost $\rho$ ne pove, kako strma je premica, temveč kako natančno $Y$ sledi premici.« -/
theorem kviz_red {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X N : Ω → ℝ} [IsProbabilityMeasure P] (hX : MemLp X 2 P) (hN : MemLp N 2 P) (hi : IndepFun X N P) (h0 : 0 < Var[X; P]) (h1 : Var[N; P] = Var[X; P]) : rho P X (fun ω => -2 * X ω + 3) = -1 ∧ rho P X (fun ω => -X ω + N ω) = -(1 / √2) ∧ rho P X N = 0 ∧ rho P X (fun ω => X ω + N ω) = 1 / √2 ∧
    rho P X (fun ω => 100 * X ω) = 1 ∧ |-(1 / √(2 : ℝ)) - -0.71| < 0.005 ∧ |1 / √(2 : ℝ) - 0.71| < 0.005 := by
  have k := rho_lin hX hN hi h0 h1; refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  (have := k (-2) 0 3; simp only [zero_mul, add_zero] at this; rw [this, show ((-2) ^ 2 + 0 ^ 2 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num); (have := k (-1) 1 0; simp only [neg_one_mul, one_mul, add_zero] at this; rw [this]; norm_num [neg_div]); (have := k 0 1 0; simpa using this); (have := k 1 1 0; simp only [one_mul, add_zero] at this; rw [this]; norm_num)
  (have := k 100 0 0; simp only [zero_mul, add_zero] at this; rw [this, show (100 ^ 2 + 0 ^ 2 : ℝ) = 100 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num); (rw [abs_lt]; constructor <;> linarith [koren2.1, koren2.2]); (rw [abs_lt]; constructor <;> linarith [koren2.1, koren2.2])
example := kviz_red G_mom.1 G_mom.2.1 G_neodv (by rw [G_mom.2.2.2.2.1]; norm_num) (by rw [G_mom.2.2.2.2.1, G_mom.2.2.2.2.2.1])

end Evklid.Lekcije.UNI_UMFNM_NVER.SlucajniVektorji
