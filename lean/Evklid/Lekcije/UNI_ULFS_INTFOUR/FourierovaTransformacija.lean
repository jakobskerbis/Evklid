/-
vir: content/lessons/UNI-ULFS-INTFOUR/fourierova-transformacija.md
sha256: 6e1814c15309c716fb6b4538b852ce4ff024f2c7722eb3630662a79e28177485
Model: `FT f ω` = ∫ f(t) e^{−iωt} dt, `kv` konvolucija, `en a` = e^{−at} za t ≥ 0, sicer 0, `dv a` = e^{−a|t|}, `pu a` pravokotni impulz na [−a, a], `gs σ` Gaussova gostota. `Skok f t l r`: ob točki t je
|f(t − s) − l| ≤ Cs in |f(t + s) − r| ≤ Cs; ta pogoj sledi iz
enostranskih limit in odvodov (izrek `skok`) in skupaj z f ∈ L¹ nadomesti odsekoma zvezno odvedljivost lekcije. Obratna formula je limita ∫ od −R do R. Zveza L² s Parsevalom je dokazana za f ∈ L¹ ∩ L²,
Plancherelov izrek pa kot enolična zvezna razširitev na L². Odziv sistema y = h * x in diferencialna enačba filtra sta predpostavki modela, enote so izpuščene. Približki so dokazani z mejo polovice
zadnjega zapisanega mesta.
Ni v Leanu: prehod od Fourierove vrste k integralu kot limita Riemannovih vsot (dokazani so le koeficienti), načelo nedoločenosti, spekter konstante in kosinusa z delta funkcijo, diskretna
transformacija in FFT, uporabe v stroki, skice in seznam za izpit.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFS_INTFOUR.FourierovaTransformacija

open Filter Topology Set MeasureTheory
open Complex (I)
open scoped FourierTransform

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
/-- Fourierova transformiranka F(ω) = ∫ f(t) e^{−iωt} dt. -/
noncomputable def FT (f : ℝ → ℂ) (ω : ℝ) : ℂ := ∫ t : ℝ, f t * Complex.exp (-(I * ω * t))
/-- Konvolucija (f * g)(t) = ∫ f(τ) g(t − τ) dτ. -/
noncomputable def kv (f g : ℝ → ℂ) (t : ℝ) : ℂ := ∫ τ : ℝ, f τ * g (t - τ)
/-! ## Pomožni izreki -/
/-- pomozno -/ theorem nex (ω t : ℝ) : ‖Complex.exp (-(I * ω * t))‖ = 1 := by rw [show -(I * ω * t) = ((-(ω * t) : ℝ) : ℂ) * I by push_cast; ring]; exact Complex.norm_exp_ofReal_mul_I _
/-- pomozno -/ theorem fti {f : ℝ → ℂ} (hf : Integrable f) (ω : ℝ) : Integrable fun t : ℝ => f t * Complex.exp (-(I * ω * t)) := hf.mul_bdd (c := 1) (by fun_prop : Continuous fun t : ℝ => Complex.exp (-(I * ω * t))).aestronglyMeasurable (.of_forall fun t => (nex ω t).le)
/-- pomozno -/ theorem ftm (f : ℝ → ℂ) (ω : ℝ) : FT f ω = 𝓕 f (ω / (2 * Real.pi)) := by rw [Real.fourier_real_eq_integral_exp_smul, FT]; refine integral_congr_ae (.of_forall fun t => ?_); (have : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero); beta_reduce; rw [smul_eq_mul, mul_comm]; congr 2; push_cast; field_simp
/-- pomozno -/ theorem fta {f g : ℝ → ℂ} (hf : Integrable f) (hg : Integrable g) (α β : ℂ) (ω : ℝ) : FT (fun t => α * f t + β * g t) ω = α * FT f ω + β * FT g ω := by
  rw [FT, FT, FT, ← integral_const_mul, ← integral_const_mul, ← integral_add ((fti hf ω).const_mul α) ((fti hg ω).const_mul β)]; refine integral_congr_ae (.of_forall fun t => ?_); beta_reduce; ring
/-- pomozno -/ theorem ftk (f : ℝ → ℂ) (α : ℂ) (ω : ℝ) : FT (fun t => α * f t) ω = α * FT f ω := by rw [FT, FT, ← integral_const_mul]; refine integral_congr_ae (.of_forall fun t => ?_); beta_reduce; ring
/-- pomozno -/ theorem fts (f : ℝ → ℂ) (t0 ω : ℝ) : FT (fun t => f (t - t0)) ω = Complex.exp (-(I * ω * t0)) * FT f ω := by
  rw [FT, FT, ← integral_const_mul, ← integral_sub_right_eq_self (fun t : ℝ => Complex.exp (-(I * ω * t0)) * (f t * Complex.exp (-(I * ω * t)))) t0]; refine integral_congr_ae (.of_forall fun t => ?_); beta_reduce; rw [mul_left_comm, ← Complex.exp_add]; congr 2; push_cast; ring
/-- pomozno -/ theorem ftr (f : ℝ → ℂ) {c : ℝ} (hc : c ≠ 0) (ω : ℝ) : FT (fun t => f (c * t)) ω = 1 / |c| * FT f (ω / c) := by
  have := Measure.integral_comp_mul_left (fun s : ℝ => f s * Complex.exp (-(I * ((ω / c : ℝ) : ℂ) * s))) c; rw [abs_inv, Complex.real_smul] at this; rw [FT, FT, one_div, ← Complex.ofReal_inv, ← this]; refine integral_congr_ae (.of_forall fun t => ?_); (have : (c : ℂ) ≠ 0 := by exact_mod_cast hc); beta_reduce; congr 2; push_cast; field_simp
/-- pomozno -/ theorem ftn (f : ℝ → ℂ) (ω : ℝ) : FT (fun t => f (-t)) ω = FT f (-ω) := by have := ftr f (c := -1) (by norm_num) ω; simpa [div_neg] using this
/-- Enostranska eksponentna funkcija: e^{−at} pri t ≥ 0, sicer 0. -/
noncomputable def en (a t : ℝ) : ℝ := if 0 ≤ t then Real.exp (-(a * t)) else 0
/-- Dvostranska eksponentna funkcija e^{−a|t|}. -/
noncomputable def dv (a t : ℝ) : ℝ := Real.exp (-(a * |t|))
/-- Pravokotni sunek višine 1 na [−a, a]. -/
noncomputable def pu (a t : ℝ) : ℝ := if |t| ≤ a then 1 else 0
/-- pomozno -/ theorem aio {a : ℝ} (ha : 0 < a) (ω : ℝ) : (a : ℂ) + I * ω ≠ 0 := fun h => by have := congrArg Complex.re h; simp at this; exact ha.ne' this
/-- pomozno -/ theorem eni {a : ℝ} (ha : 0 < a) : Integrable fun t => (en a t : ℂ) := by
  have : (fun t => (en a t : ℂ)) = (Ici (0 : ℝ)).indicator fun t : ℝ => Complex.exp ((-a : ℂ) * t) := by
    funext t; rw [en, indicator]; split_ifs with h1 h2 h2
    · rw [Complex.ofReal_exp]; congr 1; push_cast; ring
    · exact absurd h1 h2
    · exact absurd h2 h1
    · simp
  rw [this, integrable_indicator_iff measurableSet_Ici, integrableOn_Ici_iff_integrableOn_Ioi]; exact integrableOn_exp_mul_complex_Ioi (by simpa using ha) 0
/-- pomozno -/ theorem enf {a : ℝ} (ha : 0 < a) (ω : ℝ) : FT (fun t => (en a t : ℂ)) ω = 1 / (a + I * ω) := by
  have : (fun t : ℝ => (en a t : ℂ) * Complex.exp (-(I * ω * t))) = (Ici (0 : ℝ)).indicator fun t : ℝ => Complex.exp ((-(a + I * ω) : ℂ) * t) := by
    funext t; rw [en, indicator]; split_ifs with h1 h2 h2
    · rw [Complex.ofReal_exp, ← Complex.exp_add]; congr 1; push_cast; ring
    · exact absurd h1 h2
    · exact absurd h2 h1
    · simp
  rw [FT, this, integral_indicator measurableSet_Ici, integral_Ici_eq_integral_Ioi, integral_exp_mul_complex_Ioi (by simpa using ha) 0]; rw [Complex.ofReal_zero, mul_zero, Complex.exp_zero, neg_div_neg_eq]
/-- pomozno -/ theorem dve (a : ℝ) : (fun t => (dv a t : ℂ)) =ᵐ[volume] fun t => 1 * (en a t : ℂ) + 1 * (en a (-t) : ℂ) := by
  filter_upwards [compl_mem_ae_iff.mpr (show volume ({0} : Set ℝ) = 0 by simp)] with t ht; rcases lt_or_gt_of_ne (show t ≠ 0 from ht) with h | h
  · simp [dv, en, abs_of_neg h, not_le.mpr h, h.le]
  · simp [dv, en, abs_of_pos h, h.le, not_le.mpr h]
/-- pomozno -/ theorem dvi {a : ℝ} (ha : 0 < a) : Integrable fun t => (dv a t : ℂ) := (((eni ha).const_mul 1).add ((eni ha).comp_neg.const_mul 1)).congr (dve a).symm
/-- pomozno -/ theorem fcg {f g : ℝ → ℂ} (h : f =ᵐ[volume] g) (ω : ℝ) : FT f ω = FT g ω := integral_congr_ae (h.mono fun t ht => by beta_reduce; rw [ht])
/-- pomozno -/ theorem dvf {a : ℝ} (ha : 0 < a) (ω : ℝ) : FT (fun t => (dv a t : ℂ)) ω = 1 / (a + I * ω) + 1 / (a - I * ω) ∧ FT (fun t => (dv a t : ℂ)) ω = ((2 * a / (a ^ 2 + ω ^ 2) : ℝ) : ℂ) := by
  have h : FT (fun t => (dv a t : ℂ)) ω = 1 / (a + I * ω) + 1 / (a - I * ω) := by rw [fcg (dve a), fta (eni ha) (eni ha).comp_neg, ftn (fun t => (en a t : ℂ)), enf ha, enf ha]; push_cast; ring
  refine ⟨h, h.trans ?_⟩; (have h1 := aio ha ω; have h2 := aio ha (-ω); rw [Complex.ofReal_neg, mul_neg, ← sub_eq_add_neg] at h2; have h3 : (a : ℂ) ^ 2 + (ω : ℂ) ^ 2 = (a + I * ω) * (a - I * ω) := by ring_nf; rw [Complex.I_sq]; ring); push_cast; rw [h3]; field_simp; ring
/-- pomozno -/ theorem pui (a : ℝ) : Integrable fun t => (pu a t : ℂ) := by (have : (fun t => (pu a t : ℂ)) = (Icc (-a) a).indicator fun _ => 1 := by funext t; rw [pu, indicator]; simp only [mem_Icc, ← abs_le]; split_ifs <;> simp); rw [this, integrable_indicator_iff measurableSet_Icc]; exact integrableOn_const (by simp)
/-- pomozno -/ theorem pin {a : ℝ} (ha : 0 ≤ a) (g : ℝ → ℂ) : ∫ t : ℝ, (pu a t : ℂ) * g t = ∫ t in (-a)..a, g t := by
  (have : (fun t => (pu a t : ℂ) * g t) = (Icc (-a) a).indicator g := by funext t; rw [pu, indicator]; simp only [mem_Icc, ← abs_le]; split_ifs <;> simp); rw [this, integral_indicator measurableSet_Icc, integral_Icc_eq_integral_Ioc, intervalIntegral.integral_of_le (by linarith)]
/-- pomozno -/ theorem iex (a : ℝ) {ω : ℝ} (hω : ω ≠ 0) : ∫ t in (-a)..a, Complex.exp (-(I * ω * t)) = ((2 * Real.sin (a * ω) / ω : ℝ) : ℂ) := by
  have w : (ω : ℂ) ≠ 0 := by exact_mod_cast hω
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := -a) (b := a) (f := fun t : ℝ => I / ω * Complex.exp (-(I * ω * t))) (f' := fun t : ℝ => Complex.exp (-(I * ω * t))) (fun t _ => by
    have h : HasDerivAt (fun z : ℂ => I / ω * Complex.exp (-(I * ω * z))) (I / ω * (Complex.exp (-(I * ω * t)) * -(I * ω * 1))) (t : ℂ) := ((((hasDerivAt_id' (t : ℂ)).const_mul (I * ω)).fun_neg).cexp).const_mul _; refine h.comp_ofReal.congr_deriv ?_
    field_simp; rw [Complex.I_sq]; ring) ((by fun_prop : Continuous fun t : ℝ => Complex.exp (-(I * ω * t))).intervalIntegrable _ _)
  rw [this, show -(I * ω * a) = ((-(a * ω) : ℝ) : ℂ) * I by push_cast; ring, show -(I * ω * ((-a : ℝ) : ℂ)) = ((a * ω : ℝ) : ℂ) * I by push_cast; ring, Complex.exp_mul_I, Complex.exp_mul_I]; push_cast; rw [Complex.cos_neg, Complex.sin_neg]; field_simp; ring_nf; rw [Complex.I_sq]; ring
/-- pomozno -/ theorem puf {a : ℝ} (ha : 0 ≤ a) (ω : ℝ) : FT (fun t => (pu a t : ℂ)) ω = if ω = 0 then ((2 * a : ℝ) : ℂ) else ((2 * Real.sin (a * ω) / ω : ℝ) : ℂ) := by
  rw [FT, pin ha]
  split_ifs with h
  · rw [h]; simp; ring
  · exact iex a h
/-- Spekter konvolucije.
pomozno -/
theorem kvf {f g : ℝ → ℂ} (hf : Integrable f) (hg : Integrable g) (ω : ℝ) : Integrable (kv f g) ∧ FT (kv f g) ω = FT f ω * FT g ω := by have e : kv f g = convolution f g (ContinuousLinearMap.mul ℂ ℂ) volume := rfl; refine ⟨by rw [e]; exact hf.integrable_convolution _ hg, ?_⟩; rw [e, ftm, ftm, ftm]; exact Real.fourier_mul_convolution_eq hf hg _
/-- Funkcija s posplošenim odvodom zunaj števne množice, oba integrabilna: limiti v ±∞ sta 0, integral odvoda je 0.
pomozno -/
theorem lim0 {h h' : ℝ → ℂ} {S : Set ℝ} (hS : S.Countable) (hc : Continuous h) (hd : ∀ t ∉ S, HasDerivAt h (h' t) t) (hi : Integrable h) (hi' : Integrable h') : Tendsto h atTop (𝓝 0) ∧ Tendsto h atBot (𝓝 0) ∧ ∫ t, h' t = 0 := by
  (have F : ∀ a b, ∫ t in a..b, h' t = h b - h a := fun a b => integral_eq_of_hasDerivAt_off_countable h h' hS hc.continuousOn (fun t ht => hd t ht.2) hi'.intervalIntegrable); have T : ∃ l, Tendsto h atTop (𝓝 l) := ⟨_, ((intervalIntegral_tendsto_integral_Ioi 0 hi'.integrableOn tendsto_id).add_const (h 0)).congr fun x => by rw [F]; simp⟩
  have B : ∃ l, Tendsto h atBot (𝓝 l) := ⟨_, ((intervalIntegral_tendsto_integral_Iic 0 hi'.integrableOn tendsto_id).const_sub (h 0)).congr fun x => by rw [F]; simp⟩
  obtain ⟨l, hl⟩ := T; obtain ⟨m, hm⟩ := B; have l0 : l = 0 := (hi.integrableAtFilter _).eq_zero_of_tendsto (fun s hs => by obtain ⟨b, hb⟩ := mem_atTop_sets.1 hs; rw [← top_le_iff, ← Real.volume_Ici (a := b)]; exact measure_mono hb) hl
  have m0 : m = 0 := (hi.integrableAtFilter _).eq_zero_of_tendsto (fun s hs => by obtain ⟨b, hb⟩ := mem_atBot_sets.1 hs; rw [← top_le_iff, ← Real.volume_Iic (a := b)]; exact measure_mono hb) hm
  rw [l0] at hl; rw [m0] at hm; refine ⟨hl, hm, tendsto_nhds_unique (intervalIntegral_tendsto_integral hi' tendsto_neg_atTop_atBot tendsto_id) ?_⟩; have := hl.sub (hm.comp tendsto_neg_atTop_atBot); rw [sub_zero] at this; exact this.congr fun x => by rw [F]; rfl
/-- Spekter odvoda.
pomozno -/
theorem fto {f f' : ℝ → ℂ} {S : Set ℝ} (hS : S.Countable) (hc : Continuous f) (hd : ∀ t ∉ S, HasDerivAt f (f' t) t) (hi : Integrable f) (hi' : Integrable f') (ω : ℝ) : FT f' ω = I * ω * FT f ω := by
  have e : ∀ t : ℝ, HasDerivAt (fun t : ℝ => Complex.exp (-(I * ω * t))) (-(I * ω) * Complex.exp (-(I * ω * t))) t := fun t => by have h : HasDerivAt (fun z : ℂ => Complex.exp (-(I * ω * z))) (Complex.exp (-(I * ω * t)) * -(I * ω * 1)) (t : ℂ) := (((hasDerivAt_id' (t : ℂ)).const_mul (I * ω)).fun_neg).cexp; exact h.comp_ofReal.congr_deriv (by ring)
  have := (lim0 (h := fun t => f t * Complex.exp (-(I * ω * t))) (h' := fun t => f' t * Complex.exp (-(I * ω * t)) + -(I * ω) * (f t * Complex.exp (-(I * ω * t)))) hS (by fun_prop) (fun t ht => ((hd t ht).fun_mul (e t)).congr_deriv (by ring)) (fti hi ω) ((fti hi' ω).add ((fti hi ω).const_mul _))).2.2
  rw [integral_add (fti hi' ω) ((fti hi ω).const_mul _), integral_const_mul] at this; rw [FT, FT]; linear_combination this
/-- Inverzna formula pri zvezni f in F ∈ L¹.
pomozno -/
theorem inv {f : ℝ → ℂ} (hc : Continuous f) (hf : Integrable f) (hF : Integrable (FT f)) (t : ℝ) : f t = 1 / (2 * Real.pi) * ∫ ω : ℝ, FT f ω * Complex.exp (I * ω * t) := by
  (have p := Real.pi_pos; have e : FT f = fun ω => 𝓕 f (ω / (2 * Real.pi)) := funext (ftm f)); have h : Integrable (𝓕 f) := by have := (hF.comp_mul_left' (show 2 * Real.pi ≠ 0 by positivity)); refine this.congr (.of_forall fun ν => ?_); beta_reduce; rw [ftm]; congr 1; field_simp
  have k := congrFun (hc.fourierInv_fourier_eq hf h) t; rw [Real.fourierInv_eq_fourier_neg, Real.fourier_real_eq_integral_exp_smul] at k; have m := Measure.integral_comp_div (fun ν : ℝ => 𝓕 f ν * Complex.exp (I * ((2 * Real.pi * ν : ℝ) : ℂ) * t)) (2 * Real.pi); rw [abs_of_pos (by positivity), Complex.real_smul] at m
  (have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast p.ne'); rw [← k, show (∫ ω : ℝ, FT f ω * Complex.exp (I * ω * t)) = ∫ x : ℝ, 𝓕 f (x / (2 * Real.pi)) * Complex.exp (I * ((2 * Real.pi * (x / (2 * Real.pi)) : ℝ) : ℂ) * t) from integral_congr_ae (.of_forall fun ω => by beta_reduce; rw [ftm]; congr 4; push_cast; field_simp), m]
  push_cast; rw [← mul_assoc, one_div_mul_cancel (by simp), one_mul]; refine integral_congr_ae (.of_forall fun ν => ?_); beta_reduce; rw [smul_eq_mul, mul_comm]; congr 2; push_cast; ring
/-! ## Osnovne lastnosti -/
/-- Povprečje nihanja čez okno dolžine T.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#povprecje-okna
besedilo: »$$\begin{aligned} &\frac1T\int_{t - T/2}^{t + T/2}\cos\omega\tau\,d\tau \\ &\quad = \frac{\sin(\omega T/2)}{\omega T/2}\cos\omega t. \end{aligned}$$« -/
theorem povprecje_okna (ω T t : ℝ) (hω : ω ≠ 0) (hT : T ≠ 0) : 1 / T * ∫ τ in (t - T / 2)..(t + T / 2), Real.cos (ω * τ) = Real.sin (ω * T / 2) / (ω * T / 2) * Real.cos (ω * t) := by
  rw [intervalIntegral.integral_comp_mul_left (fun x => Real.cos x) hω, integral_cos, show ω * (t + T / 2) = ω * t + ω * T / 2 by ring, show ω * (t - T / 2) = ω * t - ω * T / 2 by ring, Real.sin_add, Real.sin_sub, smul_eq_mul]; field_simp; ring
example := povprecje_okna 1 1 0 one_ne_zero one_ne_zero
/-- Primitivna funkcija, razlika sinusov in ωT/2 pri 50 Hz; faktorji za okna 10, 20, 30 in 40 ms.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#povprecje-racun
besedilo: »Račun je kratek: primitivna funkcija je $\frac{\sin\omega\tau}{\omega}$, razlika sinusov pa da $2\sin\frac{\omega T}{2}\cos\omega t$. Za $50\,\mathrm{Hz}$ je $\frac{\omega T}{2} = 50\pi T$ in dobimo:« -/
theorem povprecje_racun : (∀ ω τ : ℝ, ω ≠ 0 → HasDerivAt (fun s => Real.sin (ω * s) / ω) (Real.cos (ω * τ)) τ) ∧ (∀ ω T t : ℝ, Real.sin (ω * (t + T / 2)) - Real.sin (ω * (t - T / 2)) = 2 * Real.sin (ω * T / 2) * Real.cos (ω * t)) ∧ (∀ T : ℝ, 2 * Real.pi * 50 * T / 2 = 50 * Real.pi * T) ∧
    |Real.sin (50 * Real.pi * 0.010) / (50 * Real.pi * 0.010) - 0.637| ≤ 0.0005 ∧ Real.sin (50 * Real.pi * 0.020) / (50 * Real.pi * 0.020) = 0 ∧ |Real.sin (50 * Real.pi * 0.030) / (50 * Real.pi * 0.030) - -0.212| ≤ 0.0005 ∧ Real.sin (50 * Real.pi * 0.040) / (50 * Real.pi * 0.040) = 0 := by
  have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have p := Real.pi_pos; refine ⟨fun ω τ h => ?_, fun ω T t => ?_, fun T => by ring, ?_, ?_, ?_, ?_⟩
  · exact ((((hasDerivAt_id' τ).const_mul ω).sin).div_const ω).congr_deriv (by field_simp)
  · rw [show ω * (t + T / 2) = ω * t + ω * T / 2 by ring, show ω * (t - T / 2) = ω * t - ω * T / 2 by ring, Real.sin_add, Real.sin_sub]; ring
  · rw [show 50 * Real.pi * 0.010 = Real.pi / 2 by ring, Real.sin_pi_div_two, one_div_div, abs_le]; constructor
    · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ p]; linarith
    · rw [sub_le_iff_le_add, div_le_iff₀ p]; linarith
  · rw [show 50 * Real.pi * 0.020 = Real.pi by ring, Real.sin_pi, zero_div]
  · rw [show 50 * Real.pi * 0.030 = Real.pi / 2 + Real.pi by ring, Real.sin_add_pi, Real.sin_pi_div_two, show Real.pi / 2 + Real.pi = 3 * Real.pi / 2 by ring, neg_div, one_div_div, abs_le]; constructor
    · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_neg, div_le_iff₀ (by positivity)]; linarith
    · rw [sub_le_iff_le_add, neg_le, le_div_iff₀ (by positivity)]; linarith
  · rw [show 50 * Real.pi * 0.040 = 2 * Real.pi by ring, Real.sin_two_pi, zero_div]
example := povprecje_racun.1 1 0 one_ne_zero
/-- Okno 1/T na [−T/2, T/2]. -/
noncomputable def ok (T t : ℝ) : ℝ := 1 / T * pu (T / 2) t
/-- pomozno -/ theorem oki (T : ℝ) : Integrable fun t => (ok T t : ℂ) := ((pui (T / 2)).const_mul (1 / T : ℂ)).congr (.of_forall fun t => by simp [ok])
/-- pomozno -/ theorem okf {T : ℝ} (hT : 0 < T) {ω : ℝ} (hω : ω ≠ 0) : FT (fun t => (ok T t : ℂ)) ω = ((Real.sin (ω * T / 2) / (ω * T / 2) : ℝ) : ℂ) := by
  (have : (fun t => (ok T t : ℂ)) = fun t => (1 / T : ℂ) * (pu (T / 2) t : ℂ) := funext fun t => by simp [ok]); rw [this, ftk, puf (by positivity), ite_eq_right hω, show T / 2 * ω = ω * T / 2 by ring]; (have w : (ω : ℂ) ≠ 0 := by exact_mod_cast hω); (have w2 : (T : ℂ) ≠ 0 := by exact_mod_cast hT.ne'); push_cast; field_simp
/-- pomozno -/ theorem euler (ω t : ℝ) : Complex.exp (-(I * ω * t)) = Real.cos (ω * t) - I * Real.sin (ω * t) := by rw [show -(I * ω * t) = ((-(ω * t) : ℝ) : ℂ) * I by push_cast; ring, Complex.exp_mul_I]; push_cast; rw [Complex.cos_neg, Complex.sin_neg]; ring
/-- Faktor okna kot integral uteži, Eulerjeva formula in izničenje sinusnega dela pri sodi integrabilni uteži.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#faktor-okna
besedilo: »Faktor lahko zapišemo enotno. Če je $h(\tau)$ utež okna (tu $\frac1T$ znotraj in $0$ zunaj), je faktor pri frekvenci $\omega$ enak $\int h(\tau)e^{-i\omega\tau}\,d\tau$. Po Eulerjevi formuli je namreč $e^{-i\omega\tau} = \cos\omega\tau - i\sin\omega\tau$, sinusni del pa se pri simetričnem oknu izniči. Ta integral si zasluži ime.« -/
theorem faktor_okna : (∀ T ω : ℝ, 0 < T → ω ≠ 0 → ∫ τ : ℝ, (ok T τ : ℂ) * Complex.exp (-(I * ω * τ)) = ((Real.sin (ω * T / 2) / (ω * T / 2) : ℝ) : ℂ)) ∧ (∀ ω τ : ℝ, Complex.exp (-(I * ω * τ)) = Real.cos (ω * τ) - I * Real.sin (ω * τ)) ∧ ∀ (h : ℝ → ℝ) (ω : ℝ), (∀ τ, h (-τ) = h τ) → ∫ τ, h τ * Real.sin (ω * τ) = 0 := by
  refine ⟨fun T ω hT hω => okf hT hω, euler, fun h ω he => ?_⟩; have := integral_neg_eq_self (fun τ => h τ * Real.sin (ω * τ)) volume; simp only [he, mul_neg, Real.sin_neg] at this; rw [integral_neg] at this; linarith
example := faktor_okna.1 1 1 one_pos one_ne_zero
example := faktor_okna.2.2 (fun _ => 1) 1 (fun _ => rfl)
/-- Absolutna integrabilnost: f je merljiva in integral |f| je končen.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#absolutno-integrabilna
besedilo: »**2. Definicija.** Funkcija $f$ naj bo **absolutno integrabilna**, torej $\int_{-\infty}^\infty|f(t)|\,dt < \infty$. Pišemo $f \in L^1$.« -/
theorem absolutno_integrabilna (f : ℝ → ℂ) : Integrable f ↔ AEStronglyMeasurable f volume ∧ ∫⁻ t, ‖f t‖ₑ < ⊤ := Iff.rfl
/-- Definicija transformiranke; za f ∈ L¹ integral obstaja pri vsakem ω.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#definicija
besedilo: »$$F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt, \qquad \omega \in \mathbb{R}.$$« -/
theorem definicija (f : ℝ → ℂ) (hf : Integrable f) (ω : ℝ) : FT f ω = ∫ t : ℝ, f t * Complex.exp (-(I * ω * t)) ∧ Integrable fun t : ℝ => f t * Complex.exp (-(I * ω * t)) := ⟨rfl, fti hf ω⟩
example := definicija _ (eni one_pos) 0
/-- Spekter zapišemo z amplitudo in fazo; v hertzih je F(2πν) = ∫ f e^{−2πiνt} dt.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#spekter-oznake
besedilo: »Pišemo $F = \mathcal{F}\{f\}$. Kadar je $f$ signal v času, imenujemo $F$ njegov **spekter**, $|F|$ **amplitudni spekter**, $\arg F$ **fazni spekter** in $|F|^2$ **energijski spekter**. Krožna frekvenca $\omega$ in frekvenca $\nu$ v hertzih sta povezani z $\omega = 2\pi\nu$.« -/
theorem spekter_oznake (f : ℝ → ℂ) (ω ν : ℝ) : FT f ω = ‖FT f ω‖ * Complex.exp ((FT f ω).arg * I) ∧ ((‖FT f ω‖ ^ 2 : ℝ) : ℂ) = (starRingEnd ℂ) (FT f ω) * FT f ω ∧ (ω = 2 * Real.pi * ν ↔ ν = ω / (2 * Real.pi)) ∧ FT f (2 * Real.pi * ν) = ∫ t : ℝ, f t * Complex.exp (-(2 * Real.pi * I * ν * t)) := by
  have p := Real.pi_pos; refine ⟨(Complex.norm_mul_exp_arg_mul_I _).symm, by rw [← Complex.normSq_eq_norm_sq, Complex.normSq_eq_conj_mul_self], by rw [eq_div_iff (by positivity), mul_comm ν, eq_comm], ?_⟩; rw [FT]; refine integral_congr_ae (.of_forall fun t => ?_); beta_reduce; congr 2; push_cast; ring
/-- pomozno -/ theorem ocena {f : ℝ → ℂ} (ω : ℝ) : ‖FT f ω‖ ≤ ∫ t, ‖f t‖ := (norm_integral_le_integral_norm _).trans_eq (integral_congr_ae (.of_forall fun t => by beta_reduce; rw [norm_mul, nex, mul_one]))
/-- Osnovne lastnosti: obstoj, zveznost, omejenost in Riemann-Lebesgueova lema.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#osnovne-lastnosti
besedilo: »**Izrek (osnovne lastnosti).** Če je $f \in L^1$, potem $F(\omega)$ obstaja za vsak realen $\omega$, je zvezna in omejena, $|F(\omega)| \le \int_{-\infty}^\infty|f(t)|\,dt$, ter gre proti $0$, ko $\omega \to \pm\infty$ (Riemann-Lebesgueova lema).« -/
theorem osnovne_lastnosti (f : ℝ → ℂ) (hf : Integrable f) : (∀ ω : ℝ, Integrable fun t : ℝ => f t * Complex.exp (-(I * ω * t))) ∧ Continuous (FT f) ∧ (∀ ω, ‖FT f ω‖ ≤ ∫ t, ‖f t‖) ∧ Tendsto (FT f) atTop (𝓝 0) ∧ Tendsto (FT f) atBot (𝓝 0) := by
  have p := Real.pi_pos; have R := Real.zero_at_infty_fourier f; rw [cocompact_eq_atBot_atTop, tendsto_sup] at R; refine ⟨fti hf, ?_, ocena, ?_, ?_⟩
  · refine continuous_of_dominated (F := fun (ω : ℝ) (t : ℝ) => f t * Complex.exp (-(I * ω * t))) (bound := fun t => ‖f t‖) (fun ω => (fti hf ω).aestronglyMeasurable) (fun ω => .of_forall fun t => by rw [norm_mul, nex, mul_one]) hf.norm (.of_forall fun t => by fun_prop)
  · exact (R.2.comp (tendsto_id.atTop_div_const (show 0 < 2 * Real.pi by positivity))).congr fun ω => (ftm f ω).symm
  · exact (R.1.comp (tendsto_id.atBot_div_const (show 0 < 2 * Real.pi by positivity))).congr fun ω => (ftm f ω).symm
example := osnovne_lastnosti _ (eni one_pos)
/-- Dokaz ocene.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#dokaz-ocene
besedilo: »**Dokaz ocene.** Ker je $|e^{-i\omega t}| = 1$, je integral absolutne vrednosti $|f(t)e^{-i\omega t}|$ enak $\int|f(t)|\,dt$. Absolutna vrednost integrala ga ne preseže, torej $|F(\omega)| \le \int|f(t)|\,dt$. Integral zato absolutno konvergira pri vsakem $\omega$. $\square$« -/
theorem dokaz_ocene (f : ℝ → ℂ) (hf : Integrable f) (ω : ℝ) : (∀ t : ℝ, ‖Complex.exp (-(I * ω * t))‖ = 1) ∧ ∫ t : ℝ, ‖f t * Complex.exp (-(I * ω * t))‖ = ∫ t, ‖f t‖ ∧ ‖FT f ω‖ ≤ ∫ t, ‖f t‖ ∧ Integrable fun t : ℝ => ‖f t * Complex.exp (-(I * ω * t))‖ :=
  ⟨nex ω, integral_congr_ae (.of_forall fun t => by beta_reduce; rw [norm_mul, nex, mul_one]), ocena ω, (fti hf ω).norm⟩
example := dokaz_ocene _ (eni one_pos) 0
/-- Koeficient Fourierove vrste signala, ki je zunaj ene periode nič, z vrednostjo spektra.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#koeficient-vrste
besedilo: »Koeficient periodične funkcije je $\gamma_n = \frac1T\int_{-T/2}^{T/2}f e^{-in\omega_0t}\,dt$, torej za signal, ki je nič zunaj ene periode, kar $\gamma_n = \frac1TF(n\omega_0)$« -/
theorem koeficient_vrste (f : ℝ → ℂ) (T ω0 : ℝ) (n : ℤ) (hT : 0 < T) (h : ∀ t ∉ Ioc (-(T / 2)) (T / 2), f t = 0) (hω : ω0 = 2 * Real.pi / T) : 1 / T * ∫ t in (-(T / 2))..(T / 2), f t * Complex.exp (-(I * n * ω0 * t)) = 1 / T * FT f (n * ω0) ∧ 1 / T = ω0 / (2 * Real.pi) := by
  have p := Real.pi_ne_zero; refine ⟨?_, by rw [hω]; field_simp⟩; (have := setIntegral_eq_integral_of_forall_compl_eq_zero (μ := volume) (s := Ioc (-(T / 2)) (T / 2)) (f := fun t : ℝ => f t * Complex.exp (-(I * ((n * ω0 : ℝ) : ℂ) * t))) fun t ht => by rw [h t ht, zero_mul]); rw [intervalIntegral.integral_of_le (by linarith), FT, ← this]
  refine congrArg _ (setIntegral_congr_fun (measurableSet_Ioc (a := -(T / 2)) (b := T / 2)) fun t _ => ?_); beta_reduce; congr 2; push_cast; ring
example := koeficient_vrste (fun _ => 0) 1 _ 0 one_pos (fun _ _ => rfl) rfl
/-! ## Inverzna formula v skoku -/
/-- Lastnost ob točki t: levi in desni vrednosti l, r se f približuje vsaj linearno (to izpolni vsaka odsekoma gladka funkcija). -/
def Skok (f : ℝ → ℂ) (t : ℝ) (l r : ℂ) : Prop := ∃ δ > 0, ∃ C, ∀ s ∈ Ioo 0 δ, ‖f (t + s) - r‖ ≤ C * s ∧ ‖f (t - s) - l‖ ≤ C * s
/-- pomozno -/ theorem skok1 {g : ℝ → ℂ} {t σ : ℝ} {r d : ℂ} (h : HasDerivWithinAt (Function.update g t r) d ((fun s => t + σ * s) '' Ioi 0) t) (hσ : |σ| = 1) : ∃ δ > 0, ∃ C, ∀ s ∈ Ioo 0 δ, ‖g (t + σ * s) - r‖ ≤ C * s := by
  (obtain ⟨C, hC⟩ := h.isBigO_sub.bound; rw [Filter.prod_pure, eventually_map, eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at hC; obtain ⟨δ, hδ, H⟩ := hC; have σ0 : σ ≠ 0 := fun e => by simp [e] at hσ); refine ⟨δ, hδ, C, fun s hs => ?_⟩
  have := H (y := t + σ * s) (by rw [Real.dist_eq, add_sub_cancel_left, abs_mul, hσ, one_mul, abs_of_pos hs.1]; exact hs.2) ⟨s, hs.1, rfl⟩; rwa [Function.update_self, Function.update_of_ne (by simp [σ0, hs.1.ne']), add_sub_cancel_left, norm_mul, Real.norm_eq_abs, hσ, one_mul, Real.norm_of_nonneg hs.1.le] at this
/-- Odsekoma gladka funkcija: levi in desni odvod v t (po dodelitvi vrednosti l oziroma r) obstajata.
pomozno -/
theorem skok {f : ℝ → ℂ} {t : ℝ} {l r dl dr : ℂ} (h1 : HasDerivWithinAt (Function.update f t l) dl (Iio t) t) (h2 : HasDerivWithinAt (Function.update f t r) dr (Ioi t) t) : Skok f t l r := by
  obtain ⟨δ1, d1, C1, H1⟩ := skok1 (σ := -1) (h1.mono (by rintro _ ⟨s, hs, rfl⟩; have : 0 < s := hs; exact show t + -1 * s < t by linarith)) (by norm_num); obtain ⟨δ2, d2, C2, H2⟩ := skok1 (σ := 1) (h2.mono (by rintro _ ⟨s, hs, rfl⟩; have : 0 < s := hs; exact show t < t + 1 * s by linarith)) (by norm_num)
  refine ⟨min δ1 δ2, lt_min d1 d2, max C1 C2, fun s hs => ⟨?_, ?_⟩⟩
  · have := H2 s ⟨hs.1, hs.2.trans_le (min_le_right _ _)⟩; rw [one_mul] at this; exact this.trans (mul_le_mul_of_nonneg_right (le_max_right _ _) hs.1.le)
  · have := H1 s ⟨hs.1, hs.2.trans_le (min_le_left _ _)⟩; rw [neg_one_mul, ← sub_eq_add_neg] at this; exact this.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) hs.1.le)
/-- pomozno -/ theorem dir (W u : ℝ) : ∫ ω in (-W)..W, Complex.exp (I * ω * u) = if u = 0 then ((2 * W : ℝ) : ℂ) else ((2 * Real.sin (W * u) / u : ℝ) : ℂ) := by
  split_ifs with h
  · rw [h]; simp; ring
  · have := iex W (neg_ne_zero.mpr h); rw [mul_neg, Real.sin_neg, mul_neg, neg_div_neg_eq] at this; rw [← this]; refine intervalIntegral.integral_congr fun ω _ => ?_; beta_reduce; congr 1; push_cast; ring
/-- Delni integral inverza z Dirichletovim jedrom.
pomozno -/
theorem dirS {f : ℝ → ℂ} (hf : Integrable f) (W t : ℝ) (hW : 0 < W) : ∫ ω in (-W)..W, FT f ω * Complex.exp (I * ω * t) = ∫ u in Ioi (0 : ℝ), (f (t + u) + f (t - u)) * ((2 * Real.sin (W * u) / u : ℝ) : ℂ) := by
  have bb : ∀ ω s : ℝ, ‖Complex.exp (I * ω * s)‖ = 1 := fun ω s => by have := nex (-ω) s; rwa [show -(I * ((-ω : ℝ) : ℂ) * s) = I * ω * s by push_cast; ring] at this
  have a : ∫ ω in (-W)..W, FT f ω * Complex.exp (I * ω * t) = ∫ s : ℝ, f s * ∫ ω in (-W)..W, Complex.exp (I * ω * ((t - s : ℝ) : ℂ)) := by
    rw [intervalIntegral.integral_of_le (by linarith)]; have : ∀ ω : ℝ, FT f ω * Complex.exp (I * ω * t) = ∫ s : ℝ, f s * Complex.exp (I * ω * ((t - s : ℝ) : ℂ)) := fun ω => by rw [FT, ← integral_mul_const]; refine integral_congr_ae (.of_forall fun s => ?_); beta_reduce; rw [mul_assoc, ← Complex.exp_add]; congr 2; push_cast; ring
    simp only [this]; have hp : Integrable (Function.uncurry fun (ω s : ℝ) => f s * Complex.exp (I * ω * ((t - s : ℝ) : ℂ))) ((volume.restrict (Ioc (-W) W)).prod volume) := by
      have h1 : Integrable (fun _ : ℝ => (1 : ℂ)) (volume.restrict (Ioc (-W) W)) := integrableOn_const (by simp)
      have := (h1.mul_prod hf).mul_bdd (c := 1) (g := fun z : ℝ × ℝ => Complex.exp (I * z.1 * ((t - z.2 : ℝ) : ℂ))) (by fun_prop : Continuous fun z : ℝ × ℝ => Complex.exp (I * z.1 * ((t - z.2 : ℝ) : ℂ))).aestronglyMeasurable (.of_forall fun z => (bb z.1 _).le); exact this.congr (.of_forall fun z => by simp [Function.uncurry])
    rw [integral_integral_swap hp]; refine integral_congr_ae (.of_forall fun s => ?_); beta_reduce; rw [integral_const_mul, intervalIntegral.integral_of_le (by linarith)]
  have K : ∀ s, ‖∫ ω in (-W)..W, Complex.exp (I * ω * (s : ℝ))‖ ≤ 2 * W := fun s => by (have := intervalIntegral.norm_integral_le_of_norm_le_const (a := -W) (b := W) (C := 1) (f := fun ω : ℝ => Complex.exp (I * ω * s)) fun ω _ => (bb ω s).le); rwa [one_mul, show W - -W = 2 * W by ring, abs_of_pos (by linarith)] at this
  have KC : Continuous fun s : ℝ => ∫ ω in (-W)..W, Complex.exp (I * ω * s) := intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' (f := fun (s ω : ℝ) => Complex.exp (I * ω * s)) (by fun_prop) _ _
  (have i1 : Integrable fun u : ℝ => f (t - u) * ∫ ω in (-W)..W, Complex.exp (I * ω * u) := (hf.comp_sub_left t).mul_bdd KC.aestronglyMeasurable (.of_forall K)); have i2 : Integrable fun u : ℝ => f (t + u) * ∫ ω in (-W)..W, Complex.exp (I * ω * u) := (hf.comp_add_left t).mul_bdd KC.aestronglyMeasurable (.of_forall K)
  rw [a, ← integral_sub_left_eq_self _ volume t]; simp only [sub_sub_cancel]; rw [← integral_add_compl measurableSet_Ioi i1, compl_Ioi, ← neg_zero, ← integral_comp_neg_Ioi, neg_zero]
  have e : ∀ u : ℝ, f (t - -u) * ∫ ω in (-W)..W, Complex.exp (I * ω * ((-u : ℝ) : ℂ)) = f (t + u) * ∫ ω in (-W)..W, Complex.exp (I * ω * u) := fun u => by
    rw [sub_neg_eq_add, dir, dir]; rcases eq_or_ne u 0 with h | h
    · simp [h]
    · rw [ite_eq_right h, ite_eq_right (neg_ne_zero.mpr h), mul_neg, Real.sin_neg, mul_neg, neg_div_neg_eq]
  (simp only [e]; rw [← integral_add i1.integrableOn i2.integrableOn]; refine setIntegral_congr_fun measurableSet_Ioi fun u hu => ?_); beta_reduce; rw [dir, ite_eq_right (ne_of_gt hu)]; ring
/-- pomozno -/ theorem dir1 {f : ℝ → ℂ} (hf : Integrable f) {t : ℝ} {l r : ℂ} (h : Skok f t l r) : Tendsto (fun W : ℝ => (∫ ω in (-W)..W, FT f ω * Complex.exp (I * ω * t)) - (l + r) * ((2 * ∫ u in (0 : ℝ)..1, Real.sin (W * u) / u : ℝ) : ℂ)) atTop (𝓝 0) := by
  obtain ⟨δ, hδ, C, H⟩ := h; set η := min (δ / 2) 1 with hη; have η0 : 0 < η := lt_min (by linarith) one_pos; have ηd : η < δ := (min_le_left _ _).trans_lt (by linarith); have η1 : η ≤ 1 := min_le_right _ _; (set φ : ℝ → ℂ := fun u => f (t + u) + f (t - u) with hφ); have φi : Integrable φ := (hf.comp_add_left t).add (hf.comp_sub_left t)
  (set χ : ℝ → ℂ := (Ioc (0 : ℝ) 1).indicator fun _ => l + r with hχ); have χi : Integrable χ := (integrable_indicator_iff measurableSet_Ioc).mpr (integrableOn_const (by simp)); set ψ : ℝ → ℂ := (Ioi (0 : ℝ)).indicator fun u => (φ u - χ u) * (u : ℂ)⁻¹ with hψ
  have ψi : Integrable ψ := by
    have g1 : Integrable ((Ioc (0 : ℝ) η).indicator fun _ => (2 * |C| : ℝ)) := (integrable_indicator_iff measurableSet_Ioc).mpr (integrableOn_const (by simp))
    refine (g1.add ((φi.norm.add χi.norm).const_mul η⁻¹)).mono' (((φi.sub χi).aestronglyMeasurable.mul (by fun_prop : Measurable fun u : ℝ => (u : ℂ)⁻¹).aestronglyMeasurable).indicator measurableSet_Ioi) (.of_forall fun u => ?_); have q0 : 0 ≤ η⁻¹ * (‖φ u‖ + ‖χ u‖) := by positivity
    have q1 : 0 ≤ (Ioc (0 : ℝ) η).indicator (fun _ => (2 * |C| : ℝ)) u := indicator_nonneg (fun _ _ => by positivity) u; by_cases hu : u ∈ Ioi (0 : ℝ)
    · have u0 : 0 < u := hu; rw [hψ, indicator_of_mem hu, ← div_eq_mul_inv, norm_div, Complex.norm_real, Real.norm_of_nonneg u0.le]; rcases le_or_gt u η with h1 | h1
      · refine le_trans ?_ (le_add_of_nonneg_right q0); rw [indicator_of_mem (show u ∈ Ioc 0 η from ⟨u0, h1⟩), div_le_iff₀ u0, hχ, indicator_of_mem (show u ∈ Ioc 0 1 from ⟨u0, h1.trans η1⟩), hφ]; obtain ⟨a, b⟩ := H u ⟨u0, h1.trans_lt ηd⟩; rw [show f (t + u) + f (t - u) - (l + r) = (f (t + u) - r) + (f (t - u) - l) by ring]
        have := norm_add_le (f (t + u) - r) (f (t - u) - l); have := mul_le_mul_of_nonneg_right (le_abs_self C) u0.le; linarith
      · refine le_trans ?_ (le_add_of_nonneg_left q1); (rw [div_le_iff₀ u0]; have a := norm_sub_le (φ u) (χ u); have b : 1 ≤ η⁻¹ * u := by rw [inv_mul_eq_div, one_le_div η0]; exact h1.le); have := mul_le_mul_of_nonneg_left b (add_nonneg (norm_nonneg (φ u)) (norm_nonneg (χ u)))
        show ‖φ u - χ u‖ ≤ η⁻¹ * (‖φ u‖ + ‖χ u‖) * u
        linarith
    · rw [hψ, indicator_of_notMem hu, norm_zero]; exact add_nonneg q1 q0
  obtain ⟨-, -, -, R1, R2⟩ := osnovne_lastnosti ψ ψi; have R := ((R2.comp tendsto_neg_atTop_atBot).sub R1).mul_const (-I); rw [sub_zero, zero_mul] at R; refine R.congr' ((eventually_gt_atTop 0).mono fun W hW => ?_)
  have s1 : Integrable (fun u : ℝ => ψ u * ((2 * Real.sin (W * u) : ℝ) : ℂ)) := ψi.mul_bdd (c := 2) (by fun_prop : Continuous fun u : ℝ => ((2 * Real.sin (W * u) : ℝ) : ℂ)).aestronglyMeasurable (.of_forall fun u => by rw [Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_two]; linarith [Real.abs_sin_le_one (W * u)])
  have e1 : (FT ψ (-W) - FT ψ W) * -I = ∫ u : ℝ, ψ u * ((2 * Real.sin (W * u) : ℝ) : ℂ) := by rw [FT, FT, ← integral_sub (fti ψi (-W)) (fti ψi W), ← integral_mul_const]; refine integral_congr_ae (.of_forall fun u => ?_); beta_reduce; rw [euler, euler, neg_mul, Real.cos_neg, Real.sin_neg]; push_cast; ring_nf; rw [Complex.I_sq]; ring
  have sc : ∀ u : ℝ, |Real.sin (W * u) / u| ≤ W := fun u => by
    rcases eq_or_ne u 0 with h | h
    · simp [h, hW.le]
    · rw [abs_div, div_le_iff₀ (abs_pos.mpr h)]; exact (Real.abs_sin_le_abs).trans_eq (by rw [abs_mul, abs_of_pos hW])
  have s2 : Integrable (fun u : ℝ => χ u * ((2 * (Real.sin (W * u) / u) : ℝ) : ℂ)) := χi.mul_bdd (c := 2 * W) (by fun_prop : Measurable fun u : ℝ => ((2 * (Real.sin (W * u) / u) : ℝ) : ℂ)).aestronglyMeasurable (.of_forall fun u => by rw [Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_two]; linarith [sc u])
  have e2 : (l + r) * ((2 * ∫ u in (0 : ℝ)..1, Real.sin (W * u) / u : ℝ) : ℂ) = ∫ u in Ioi (0 : ℝ), χ u * ((2 * (Real.sin (W * u) / u) : ℝ) : ℂ) := by
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_ofReal, ← intervalIntegral.integral_const_mul, intervalIntegral.integral_of_le zero_le_one]
    (have := setIntegral_eq_of_subset_of_forall_sdiff_eq_zero (μ := volume) (f := fun u : ℝ => χ u * ((2 * (Real.sin (W * u) / u) : ℝ) : ℂ)) measurableSet_Ioi (show Ioc (0 : ℝ) 1 ⊆ Ioi 0 from Ioc_subset_Ioi_self) fun u hu => by rw [hχ, indicator_of_notMem hu.2, zero_mul]); rw [this]; refine setIntegral_congr_fun measurableSet_Ioc fun u hu => ?_
    beta_reduce; rw [hχ, indicator_of_mem hu]
  have e3 : ∫ u : ℝ, ψ u * ((2 * Real.sin (W * u) : ℝ) : ℂ) = ∫ u in Ioi (0 : ℝ), ψ u * ((2 * Real.sin (W * u) : ℝ) : ℂ) := (setIntegral_eq_integral_of_forall_compl_eq_zero fun u hu => by rw [hψ, indicator_of_notMem hu, zero_mul]).symm
  beta_reduce; rw [Function.comp_apply, e1, e3, dirS hf W t hW, e2, eq_sub_iff_add_eq, ← integral_add s1.integrableOn s2.integrableOn]; (refine setIntegral_congr_fun measurableSet_Ioi fun u hu => ?_); (have u0 : (u : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt hu)); beta_reduce; rw [hψ, indicator_of_mem hu]; push_cast; field_simp; ring
/-- Dirichletov integral, dobljen iz inverzne formule za e^{−|t|} v točki 0.
pomozno -/
theorem dir2 : Tendsto (fun W : ℝ => ((2 * ∫ u in (0 : ℝ)..1, Real.sin (W * u) / u : ℝ) : ℂ)) atTop (𝓝 (Real.pi : ℂ)) := by
  (have p := Real.pi_pos; have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast p.ne'); have dc : Continuous fun t => (dv 1 t : ℂ) := by unfold dv; fun_prop
  have L : ∀ s ∈ Ioo (0 : ℝ) 1, ‖(dv 1 s : ℂ) - 1‖ ≤ 1 * s := fun s hs => by rw [dv, ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hs.1, abs_le]; have := Real.add_one_le_exp (-(1 * s)); have := Real.exp_le_one_iff.mpr (by linarith [hs.1] : -(1 * s) ≤ 0); constructor <;> linarith [hs.1]
  have sk : Skok (fun t => (dv 1 t : ℂ)) 0 1 1 := ⟨1, one_pos, 1, fun s hs => ⟨by rw [zero_add]; exact L s hs, by have := L s hs; beta_reduce; rw [zero_sub, show dv 1 (-s) = dv 1 s by rw [dv, dv, abs_neg]]; exact this⟩⟩
  have Fi : Integrable (FT fun t => (dv 1 t : ℂ)) := by (have : (FT fun t => (dv 1 t : ℂ)) = fun ω => ((2 * (1 + ω ^ 2)⁻¹ : ℝ) : ℂ) := funext fun ω => by rw [(dvf one_pos ω).2]; congr 1; rw [mul_one, one_pow, div_eq_mul_inv]); rw [this]; exact (integrable_inv_one_add_sq.const_mul 2).ofReal
  have a := inv dc (dvi one_pos) Fi 0; have b := intervalIntegral_tendsto_integral (f := fun ω : ℝ => FT (fun t => (dv 1 t : ℂ)) ω * Complex.exp (I * ω * ((0 : ℝ) : ℂ))) (by simpa using Fi) tendsto_neg_atTop_atBot tendsto_id
  have c := (b.sub (dir1 (dvi one_pos) sk)).mul_const (1 / 2); have e : (∫ ω : ℝ, FT (fun t => (dv 1 t : ℂ)) ω * Complex.exp (I * ω * ((0 : ℝ) : ℂ))) = 2 * Real.pi := by (have : (dv 1 0 : ℂ) = 1 := by simp [dv]); rw [this] at a; field_simp at a; linear_combination -a
  rw [e, sub_zero, show (2 * Real.pi * (1 / 2) : ℂ) = Real.pi by ring] at c; exact c.congr fun W => by simp only [id]; ring
/-- Inverzna formula za f ∈ L¹, ki ima v t levo in desno vrednost l, r ter levi in desni odvod (odsekoma gladka funkcija).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#inverzna-formula
besedilo: »$$\begin{aligned} &\lim_{W \to \infty}\frac{1}{2\pi}\int_{-W}^{W}F(\omega)e^{i\omega t}\,d\omega \\ &\quad = \frac{f(t^-) + f(t^+)}{2}. \end{aligned}$$« -/
theorem inverzna_formula (f : ℝ → ℂ) (t : ℝ) (l r dl dr : ℂ) (hf : Integrable f) (h1 : HasDerivWithinAt (Function.update f t l) dl (Iio t) t) (h2 : HasDerivWithinAt (Function.update f t r) dr (Ioi t) t) : Tendsto (fun W : ℝ => 1 / (2 * Real.pi) * ∫ ω in (-W)..W, FT f ω * Complex.exp (I * ω * t)) atTop (𝓝 ((l + r) / 2)) := by
  (have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero); have := ((dir1 hf (skok h1 h2)).add (dir2.const_mul (l + r))).const_mul (1 / (2 * Real.pi) : ℂ); rw [zero_add, show 1 / (2 * Real.pi : ℂ) * ((l + r) * Real.pi) = (l + r) / 2 by field_simp] at this; exact this.congr fun W => by ring
example := inverzna_formula (fun _ => 0) 0 0 0 0 0 (integrable_zero _ _ _) (by have : Function.update (fun _ : ℝ => (0 : ℂ)) 0 0 = fun _ => 0 := by simp
                                                                               rw [this]; exact (hasDerivAt_const _ _).hasDerivWithinAt) (by have : Function.update (fun _ : ℝ => (0 : ℂ)) 0 0 = fun _ => 0 := by simp
                                                                                                                                             rw [this]; exact (hasDerivAt_const _ _).hasDerivWithinAt)
/-- pomozno -/ theorem dvF {a : ℝ} (ha : 0 < a) : Integrable (FT fun t => (dv a t : ℂ)) := by (have : (FT fun t => (dv a t : ℂ)) = fun ω => ((2 / a * (1 + (a⁻¹ * ω) ^ 2)⁻¹ : ℝ) : ℂ) := funext fun ω => by rw [(dvf ha ω).2]; congr 1; field_simp); rw [this]; exact ((integrable_inv_one_add_sq.comp_mul_left' (inv_ne_zero ha.ne')).const_mul (2 / a)).ofReal
/-- pomozno -/ theorem dvc (a : ℝ) : Continuous fun t => (dv a t : ℂ) := by unfold dv; fun_prop
/-- Enoličnost.
pomozno -/
theorem eno {f g : ℝ → ℂ} (hc : Continuous f) (kc : Continuous g) (hf : Integrable f) (hg : Integrable g) (h : ∀ ω, FT f ω = FT g ω) : f = g := by
  (have z : FT (fun t => 1 * f t + -1 * g t) = fun _ => 0 := funext fun ω => by rw [fta hf hg, h]; ring); funext t; have := inv (f := fun t => 1 * f t + -1 * g t) (by fun_prop) ((hf.const_mul 1).add (hg.const_mul (-1))) (by rw [z]; exact integrable_zero _ _ _) t; rw [z] at this; simp at this; linear_combination this
/-- Inverz pri zvezni f z F ∈ L¹ in enoličnost za zvezni funkciji iz L¹.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#inverz-zvezna
besedilo: »Če je $f$ zvezna in tudi $F \in L^1$, je $f(t) = \frac{1}{2\pi}\int_{-\infty}^\infty F(\omega)e^{i\omega t}\,d\omega$ za vsak $t$. Zvezni funkciji z enakima spektroma sta zato enaki.« -/
theorem inverz_zvezna : (∀ f : ℝ → ℂ, Continuous f → Integrable f → Integrable (FT f) → ∀ t : ℝ, f t = 1 / (2 * Real.pi) * ∫ ω : ℝ, FT f ω * Complex.exp (I * ω * t)) ∧ ∀ f g : ℝ → ℂ, Continuous f → Continuous g → Integrable f → Integrable g → (∀ ω, FT f ω = FT g ω) → f = g := ⟨fun _ h1 h2 h3 => inv h1 h2 h3, fun _ _ h1 h2 h3 h4 h => eno h1 h2 h3 h4 h⟩
example := inverz_zvezna.1 _ (dvc 1) (dvi one_pos) (dvF one_pos) 0
example := inverz_zvezna.2 _ _ (dvc 1) (dvc 1) (dvi one_pos) (dvi one_pos) (fun _ => rfl)
/-! ## Sunek in eksponentni zgledi -/
/-- Spekter pravokotnega sunka (ω ≠ 0).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#sunek-spekter
besedilo: »$$F(\omega) = \int_{-a}^{a}e^{-i\omega t}\,dt = \frac{2\sin a\omega}{\omega},$$« -/
theorem sunek_spekter (a ω : ℝ) (ha : 0 ≤ a) (hω : ω ≠ 0) : FT (fun t => (pu a t : ℂ)) ω = ∫ t in (-a)..a, Complex.exp (-(I * ω * t)) ∧ ∫ t in (-a)..a, Complex.exp (-(I * ω * t)) = ((2 * Real.sin (a * ω) / ω : ℝ) : ℂ) := ⟨by rw [FT, pin ha], iex a hω⟩
example := sunek_spekter 1 1 zero_le_one one_ne_zero
/-- pomozno -/ theorem prva {a : ℝ} (ha : 0 < a) : IsLeast {ω : ℝ | 0 < ω ∧ FT (fun t => (pu a t : ℂ)) ω = 0} (Real.pi / a) := by
  (have p := Real.pi_pos; have q : 0 < Real.pi / a := by positivity); constructor
  · refine ⟨q, ?_⟩; rw [puf ha.le, ite_eq_right q.ne', show a * (Real.pi / a) = Real.pi by field_simp, Real.sin_pi]; simp
  · rintro ω ⟨w0, hw⟩
    by_contra h; have h : ω < Real.pi / a := not_le.mp h; rw [lt_div_iff₀ ha] at h; rw [puf ha.le, ite_eq_right w0.ne', Complex.ofReal_eq_zero, div_eq_zero_iff, or_iff_left w0.ne'] at hw; have := Real.sin_pos_of_pos_of_lt_pi (mul_pos ha w0) (by linarith); linarith
/-- F(0) = 2a, prva pozitivna ničla π/a, njun produkt s trajanjem je 2π.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#sunek-nicla
besedilo: »pri $\omega = 0$ pa je $F(0) = 2a$. Primerjaj tri širine (trajanje sunka je $2a$, zadnji stolpec je prva ničla spektra):« -/
theorem sunek_nicla (a : ℝ) (ha : 0 < a) : FT (fun t => (pu a t : ℂ)) 0 = ((2 * a : ℝ) : ℂ) ∧ IsLeast {ω : ℝ | 0 < ω ∧ FT (fun t => (pu a t : ℂ)) ω = 0} (Real.pi / a) ∧ 2 * a * (Real.pi / a) = 2 * Real.pi := ⟨by rw [puf ha.le, ite_eq_left rfl], prva ha, by field_simp⟩
example := sunek_nicla 1 one_pos
/-- Enostranski signal je absolutno integrabilen, njegov spekter je integral od 0 do ∞.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#enostranski
besedilo: »**4. Eksponentni zgledi.** Naj bo $a > 0$. Za enostranski signal $f(t) = e^{-at}$ pri $t \ge 0$ in $0$ sicer dobimo« -/
theorem enostranski (a ω : ℝ) (ha : 0 < a) : (∀ t, 0 ≤ t → en a t = Real.exp (-(a * t))) ∧ (∀ t < 0, en a t = 0) ∧ Integrable (fun t => (en a t : ℂ)) ∧ FT (fun t => (en a t : ℂ)) ω = 1 / (a + I * ω) := ⟨fun t h => by rw [en, ite_eq_left h], fun t h => by rw [en, ite_eq_right (not_le.mpr h)], eni ha, enf ha ω⟩
example := enostranski 1 0 one_pos
/-- pomozno -/ theorem ena {a : ℝ} (ha : 0 < a) (ω : ℝ) : ∫ t in Ioi (0 : ℝ), Complex.exp (-(a + I * ω) * t) = 1 / (a + I * ω) := by rw [integral_exp_mul_complex_Ioi (by simpa using ha) 0, Complex.ofReal_zero, mul_zero, Complex.exp_zero, neg_div_neg_eq]
/-- Integral od 0 do ∞.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#enostranski-integral
besedilo: »$$F(\omega) = \int_0^\infty e^{-(a + i\omega)t}\,dt = \frac{1}{a + i\omega}.$$« -/
theorem enostranski_integral (a ω : ℝ) (ha : 0 < a) : FT (fun t => (en a t : ℂ)) ω = ∫ t in Ioi (0 : ℝ), Complex.exp (-(a + I * ω) * t) ∧ ∫ t in Ioi (0 : ℝ), Complex.exp (-(a + I * ω) * t) = 1 / (a + I * ω) := ⟨by rw [enf ha, ena ha], ena ha ω⟩
example := enostranski_integral 1 0 one_pos
/-- Dvostranski signal; prvi spekter pri ω ≠ 0 ni realen, drugi je realen in sod.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#dvostranski
besedilo: »Pri dvostranskem $e^{-a|t|}$ se prišteje še zrcalna polovica: $\frac{1}{a + i\omega} + \frac{1}{a - i\omega} = \frac{2a}{a^2 + \omega^2}$. Prvi spekter je kompleksen, ker signal ni simetričen. Drugi je realen in sod, ker je takšen tudi signal.« -/
theorem dvostranski (a ω : ℝ) (ha : 0 < a) : FT (fun t => (dv a t : ℂ)) ω = 1 / (a + I * ω) + 1 / (a - I * ω) ∧ 1 / (a + I * ω) + 1 / (a - I * ω) = ((2 * a / (a ^ 2 + ω ^ 2) : ℝ) : ℂ) ∧ (ω ≠ 0 → (FT (fun t => (en a t : ℂ)) ω).im ≠ 0) ∧ FT (fun t => (dv a t : ℂ)) (-ω) = FT (fun t => (dv a t : ℂ)) ω ∧ ∀ t, dv a (-t) = dv a t := by
  obtain ⟨h1, h2⟩ := dvf ha ω; refine ⟨h1, h1.symm.trans h2, fun h => ?_, by rw [(dvf ha (-ω)).2, h2, neg_sq], fun t => by rw [dv, dv, abs_neg]⟩; (rw [enf ha, one_div, Complex.inv_im]; have : ((a : ℂ) + I * ω).im = ω := by simp); rw [this]; exact div_ne_zero (neg_ne_zero.mpr h) (by rw [ne_eq, Complex.normSq_eq_zero]; exact aio ha ω)
example := dvostranski 1 1 one_pos
/-! ## Pravila -/
/-- Razteg časa.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#razteg
besedilo: »| razteg: $f(ct)$, $c \ne 0$ | $\frac{1}{\lvert c\rvert}F\left(\frac{\omega}{c}\right)$ |« -/
theorem razteg (f : ℝ → ℂ) (c ω : ℝ) (hc : c ≠ 0) : FT (fun t => f (c * t)) ω = 1 / |c| * FT f (ω / c) := ftr f hc ω
example := razteg (fun _ => 0) 2 1 two_ne_zero
/-- Zakasnitev s substitucijo; amplitudni spekter se ne spremeni.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#zakasnitev
besedilo: »**Izpeljava zakasnitve.** Pri substituciji $\tau = t - t_0$ je $e^{-i\omega t} = e^{-i\omega t_0}e^{-i\omega\tau}$, zato se faktor $e^{-i\omega t_0}$ izpostavi iz integrala, ostane pa $F(\omega)$. Ker ima $e^{-i\omega t_0}$ absolutno vrednost $1$, zakasnitev spremeni samo fazo; amplitudni spekter ne ve, **kdaj** se je signal zgodil.« -/
theorem zakasnitev (f : ℝ → ℂ) (t0 ω : ℝ) : (∀ t τ : ℝ, τ = t - t0 → Complex.exp (-(I * ω * t)) = Complex.exp (-(I * ω * t0)) * Complex.exp (-(I * ω * τ))) ∧ FT (fun t => f (t - t0)) ω = Complex.exp (-(I * ω * t0)) * FT f ω ∧ ‖Complex.exp (-(I * ω * t0))‖ = 1 ∧ ‖FT (fun t => f (t - t0)) ω‖ = ‖FT f ω‖ :=
  ⟨fun t τ h => by rw [← Complex.exp_add, h]; congr 1; push_cast; ring, fts f t0 ω, nex ω t0, by rw [fts, norm_mul, nex, one_mul]⟩
example := (zakasnitev (fun _ => 0) 1 1).1 1 _ rfl
/-- Transformiranka odvoda: f je zvezna in odvedljiva povsod razen v končno (ali števno) mnogo točkah, f in f′ sta absolutno integrabilni.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#transformiranka-odvoda
besedilo: »**Izrek (transformiranka odvoda).** Če je $f$ zvezna in odsekoma gladka ter sta $f, f' \in L^1$, je $\mathcal{F}\{f'\} = i\omega F(\omega)$.« -/
theorem transformiranka_odvoda (f f' : ℝ → ℂ) (S : Set ℝ) (hS : S.Countable) (hc : Continuous f) (hd : ∀ t ∉ S, HasDerivAt f (f' t) t) (hi : Integrable f) (hi' : Integrable f') (ω : ℝ) : FT f' ω = I * ω * FT f ω := fto hS hc hd hi hi' ω
/-- Odvod dvostranske eksponentne funkcije zunaj 0. -/
noncomputable def do_ (a t : ℝ) : ℝ := if 0 ≤ t then -a * Real.exp (-(a * |t|)) else a * Real.exp (-(a * |t|))
/-- pomozno -/ theorem dod (a : ℝ) : ∀ t ∉ ({0} : Set ℝ), HasDerivAt (fun t => (dv a t : ℂ)) (do_ a t : ℂ) t := fun t ht => by
  refine HasDerivAt.ofReal_comp ?_; rcases lt_or_gt_of_ne (show t ≠ 0 from ht) with h | h
  · (have e : (fun s => dv a s) =ᶠ[𝓝 t] fun s => Real.exp (a * s) := by filter_upwards [Iio_mem_nhds h] with s hs; rw [dv, abs_of_neg hs]; congr 1; ring); refine (((hasDerivAt_id' t).const_mul a).exp.congr_of_eventuallyEq e).congr_deriv ?_; rw [do_, ite_eq_right (not_le.mpr h), abs_of_neg h, show -(a * -t) = a * t by ring]; ring
  · (have e : (fun s => dv a s) =ᶠ[𝓝 t] fun s => Real.exp (-(a * s)) := by filter_upwards [Ioi_mem_nhds h] with s hs; rw [dv, abs_of_pos hs]); refine ((((hasDerivAt_id' t).const_mul a).fun_neg.exp).congr_of_eventuallyEq e).congr_deriv ?_; rw [do_, ite_eq_left h.le, abs_of_pos h]; ring
/-- pomozno -/ theorem doi {a : ℝ} (ha : 0 < a) : Integrable fun t => (do_ a t : ℂ) := by
  refine ((dvi ha).norm.const_mul a).mono' ?_ (.of_forall fun t => ?_)
  · refine (Complex.measurable_ofReal.comp ?_).aestronglyMeasurable; exact Measurable.ite measurableSet_Ici (by fun_prop) (by fun_prop)
  · rw [Complex.norm_real, Complex.norm_real, dv, do_, Real.norm_of_nonneg (Real.exp_pos _).le]
    split_ifs
    · rw [norm_mul, norm_neg, Real.norm_of_nonneg ha.le, Real.norm_of_nonneg (Real.exp_pos _).le]
    · rw [norm_mul, Real.norm_of_nonneg ha.le, Real.norm_of_nonneg (Real.exp_pos _).le]
example := transformiranka_odvoda _ _ _ (countable_singleton 0) (dvc 1) (dod 1) (dvi one_pos) (doi one_pos) 1
/-- Dokaz: f je integral svojega odvoda, limiti v ±∞ sta 0, zato v integraciji po delih ni robnih členov.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#dokaz-odvoda
besedilo: »**Dokaz.** Ker je $f' \in L^1$, ima $f(t) = f(0) + \int_0^tf'$ limiti pri $t \to \pm\infty$. Ker je tudi $f \in L^1$, sta obe limiti $0$. Integracija po delih zato nima robnih členov: $\int f'e^{-i\omega t}\,dt = i\omega\int fe^{-i\omega t}\,dt$. $\square$« -/
theorem dokaz_odvoda (f f' : ℝ → ℂ) (S : Set ℝ) (hS : S.Countable) (hc : Continuous f) (hd : ∀ t ∉ S, HasDerivAt f (f' t) t) (hi : Integrable f) (hi' : Integrable f') : (∀ t, f t = f 0 + ∫ s in (0 : ℝ)..t, f' s) ∧ Tendsto f atTop (𝓝 0) ∧ Tendsto f atBot (𝓝 0) ∧ ∀ ω : ℝ, ∫ t : ℝ, f' t * Complex.exp (-(I * ω * t)) = I * ω * ∫ t : ℝ, f t * Complex.exp (-(I * ω * t)) := by
  obtain ⟨a, b, -⟩ := lim0 hS hc hd hi hi'; exact ⟨fun t => by rw [integral_eq_of_hasDerivAt_off_countable f f' hS hc.continuousOn (fun t ht => hd t ht.2) hi'.intervalIntegrable]; ring, a, b, fto hS hc hd hi hi'⟩
example := dokaz_odvoda _ _ _ (countable_singleton 0) (dvc 1) (dod 1) (dvi one_pos) (doi one_pos)
/-! ## Konvolucija -/
/-- pomozno -/ theorem kvb {f g : ℝ → ℂ} {M : ℝ} (hf : Integrable f) (hg : Integrable g) (hM : ∀ t, ‖g t‖ ≤ M) (t : ℝ) : Integrable fun τ => f τ * g (t - τ) := hf.mul_bdd (hg.comp_sub_left t).aestronglyMeasurable (.of_forall fun _ => hM _)
/-- Definicija konvolucije.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#konvolucija-def
besedilo: »$$(f * g)(t) = \int_{-\infty}^\infty f(\tau)g(t - \tau)\,d\tau.$$« -/
theorem konvolucija_def (f g : ℝ → ℂ) (t : ℝ) : kv f g t = ∫ τ : ℝ, f τ * g (t - τ) := rfl
/-- pomozno -/ theorem prekr {b : ℝ} (t : ℝ) : kv (fun t => (pu (b / 2) t : ℂ)) (fun t => (pu (b / 2) t : ℂ)) t = ((max 0 (b - |t|) : ℝ) : ℂ) := by
  have : (fun τ => (pu (b / 2) τ : ℂ) * (pu (b / 2) (t - τ) : ℂ)) = (Icc (max (-(b / 2)) (t - b / 2)) (min (b / 2) (t + b / 2))).indicator fun _ => 1 := by
    funext τ; (have e : τ ∈ Icc (max (-(b / 2)) (t - b / 2)) (min (b / 2) (t + b / 2)) ↔ |τ| ≤ b / 2 ∧ |t - τ| ≤ b / 2 := by rw [mem_Icc, max_le_iff, le_min_iff, abs_le, abs_le]; constructor <;> rintro ⟨⟨_, _⟩, _, _⟩ <;> refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith); rw [pu, pu]; by_cases h1 : |τ| ≤ b / 2 <;> by_cases h2 : |t - τ| ≤ b / 2
    · rw [indicator_of_mem (e.mpr ⟨h1, h2⟩)]; simp [h1, h2]
    · rw [indicator_of_notMem fun h => h2 (e.mp h).2]; simp [h2]
    · rw [indicator_of_notMem fun h => h1 (e.mp h).1]; simp [h1]
    · rw [indicator_of_notMem fun h => h1 (e.mp h).1]; simp [h1]
  rw [kv, this, integral_indicator measurableSet_Icc, setIntegral_const, Real.volume_real_Icc]; rw [Complex.real_smul, mul_one]; congr 1; rcases le_total 0 t with h | h
  · rw [max_eq_right (by linarith : -(b / 2) ≤ t - b / 2), min_eq_left (by linarith), abs_of_nonneg h, max_comm]; congr 1; ring
  · rw [max_eq_left (by linarith : t - b / 2 ≤ -(b / 2)), min_eq_right (by linarith), abs_of_nonpos h, max_comm]; congr 1; ring
/-- Obstoj konvolucije skoraj povsod oziroma povsod ter zgled dveh pravokotnikov.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#konvolucija-obstoj
besedilo: »Integral obstaja za skoraj vsak $t$; če je ena od funkcij tudi omejena, pa za vsak $t$. Preberi jo takole: drugo funkcijo zrcališ, zamakneš za $t$, pomnožiš s prvo in izračunaš ploščino. Pri dveh enakih pravokotnikih širine $1$ in višine $1$ je ta ploščina dolžina prekrivanja, torej $1 - |t|$ za $|t| \le 1$ in $0$ sicer. Iz dveh sunkov s skoki nastane zvezen trikotnik.« -/
theorem konvolucija_obstoj : (∀ f g : ℝ → ℂ, Integrable f → Integrable g → ∀ᵐ t, Integrable fun τ => f τ * g (t - τ)) ∧ (∀ (f g : ℝ → ℂ) (M : ℝ), Integrable f → Integrable g → (∀ t, ‖g t‖ ≤ M) → ∀ t, Integrable fun τ => f τ * g (t - τ)) ∧
    (∀ t, |t| ≤ 1 → kv (fun t => (pu (1 / 2) t : ℂ)) (fun t => (pu (1 / 2) t : ℂ)) t = ((1 - |t| : ℝ) : ℂ)) ∧ (∀ t, 1 < |t| → kv (fun t => (pu (1 / 2) t : ℂ)) (fun t => (pu (1 / 2) t : ℂ)) t = 0) ∧ Continuous (kv (fun t => (pu (1 / 2) t : ℂ)) (fun t => (pu (1 / 2) t : ℂ))) := by
  refine ⟨fun f g hf hg => hf.ae_convolution_exists (ContinuousLinearMap.mul ℂ ℂ) hg, fun f g M hf hg h t => kvb hf hg h t, fun t h => by rw [prekr, max_eq_right (by linarith)], fun t h => by rw [prekr, max_eq_left (by linarith), Complex.ofReal_zero], ?_⟩
  rw [show kv (fun t => (pu (1 / 2) t : ℂ)) (fun t => (pu (1 / 2) t : ℂ)) = fun t => ((max 0 (1 - |t|) : ℝ) : ℂ) from funext prekr]; fun_prop
example := konvolucija_obstoj.1 _ _ (eni one_pos) (eni one_pos)
example := konvolucija_obstoj.2.1 _ _ 1 (pui 1) (pui 1) (fun t => by unfold pu; split_ifs <;> simp)
/-- pomozno -/ theorem enkv (a t : ℝ) : kv (fun t => (en a t : ℂ)) (fun t => (en a t : ℂ)) t = if 0 ≤ t then ((t * Real.exp (-(a * t)) : ℝ) : ℂ) else 0 := by
  have : (fun τ => (en a τ : ℂ) * (en a (t - τ) : ℂ)) = (Icc 0 t).indicator fun _ => ((Real.exp (-(a * t)) : ℝ) : ℂ) := by
    funext τ; rw [en, en]; by_cases h1 : 0 ≤ τ <;> by_cases h2 : 0 ≤ t - τ
    · rw [indicator_of_mem (show τ ∈ Icc 0 t from ⟨h1, by linarith⟩), ite_eq_left h1, ite_eq_left h2, ← Complex.ofReal_mul, ← Real.exp_add]; congr 2; ring
    · rw [indicator_of_notMem (show τ ∉ Icc 0 t from fun h => h2 (by linarith [h.2]))]; simp [h2]
    · rw [indicator_of_notMem (show τ ∉ Icc 0 t from fun h => h1 h.1)]; simp [h1]
    · rw [indicator_of_notMem (show τ ∉ Icc 0 t from fun h => h1 h.1)]; simp [h1]
  rw [kv, this, integral_indicator measurableSet_Icc, setIntegral_const, Real.volume_real_Icc, Complex.real_smul, sub_zero]
  split_ifs with h
  · rw [max_eq_left h]; push_cast; ring
  · rw [max_eq_right (not_le.mp h).le]; simp
/-- Zgled e^{−at} s samim seboj in kvadrat spektra.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#konvolucija-zgled
besedilo: »Kaj se zgodi s spektri? Poskusimo na znanem paru. Signal $e^{-at}$ ($t \ge 0$) konvoluiramo s samim seboj: za $t \ge 0$ je $\int_0^te^{-a\tau}e^{-a(t-\tau)}\,d\tau = te^{-at}$. Spekter rezultata izračunamo po delih: $\int_0^\infty te^{-(a+i\omega)t}\,dt = \frac{1}{(a + i\omega)^2}$, ravno kvadrat prvotnega. Vzorec velja splošno.« -/
theorem konvolucija_zgled (a : ℝ) (ha : 0 < a) : (∀ t, 0 ≤ t → kv (fun t => (en a t : ℂ)) (fun t => (en a t : ℂ)) t = ∫ τ in (0 : ℝ)..t, ((Real.exp (-(a * τ)) * Real.exp (-(a * (t - τ))) : ℝ) : ℂ)) ∧ (∀ t, 0 ≤ t → ∫ τ in (0 : ℝ)..t, Real.exp (-(a * τ)) * Real.exp (-(a * (t - τ))) = t * Real.exp (-(a * t))) ∧
    ∀ ω : ℝ, ∫ t in Ioi (0 : ℝ), t * Complex.exp (-(a + I * ω) * t) = 1 / (a + I * ω) ^ 2 ∧ 1 / (a + I * ω) ^ 2 = FT (fun t => (en a t : ℂ)) ω ^ 2 := by
  have k : ∀ t, ∫ τ in (0 : ℝ)..t, Real.exp (-(a * τ)) * Real.exp (-(a * (t - τ))) = t * Real.exp (-(a * t)) := fun t => by rw [intervalIntegral.integral_congr (g := fun _ => Real.exp (-(a * t))) fun τ _ => by beta_reduce; rw [← Real.exp_add]; congr 1; ring, intervalIntegral.integral_const, smul_eq_mul, sub_zero]
  refine ⟨fun t ht => by rw [enkv, ite_eq_left ht, intervalIntegral.integral_ofReal, k], fun t _ => k t, fun ω => ⟨?_, by rw [enf ha, one_div_pow]⟩⟩
  have := (kvf (eni ha) (eni ha) ω).2; rw [enf ha, FT] at this; rw [show 1 / ((a : ℂ) + I * ω) ^ 2 = 1 / (a + I * ω) * (1 / (a + I * ω)) by rw [pow_two, one_div_mul_one_div], ← this, ← integral_Ici_eq_integral_Ioi, ← integral_indicator measurableSet_Ici]; refine integral_congr_ae (.of_forall fun t => ?_); beta_reduce; rw [enkv, indicator]; by_cases h : 0 ≤ t
  · rw [ite_eq_left (show t ∈ Ici 0 from h), ite_eq_left h, Complex.ofReal_mul, Complex.ofReal_exp, mul_assoc, ← Complex.exp_add]; congr 2; push_cast; ring
  · rw [ite_eq_right (show t ∉ Ici 0 from h), ite_eq_right h, zero_mul]
example := konvolucija_zgled 1 one_pos
/-- Izrek o konvoluciji.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#izrek-konvolucija
besedilo: »$$\mathcal{F}\{f * g\} = F(\omega) \cdot G(\omega).$$« -/
theorem izrek_konvolucija (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) : Integrable (kv f g) ∧ ∀ ω, FT (kv f g) ω = FT f ω * FT g ω := ⟨(kvf hf hg 0).1, fun ω => (kvf hf hg ω).2⟩
example := izrek_konvolucija _ _ (eni one_pos) (eni one_pos)
/-- Zamenjan vrstni red integracije.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#dokaz-konvolucija
besedilo: »$$\begin{aligned} &\mathcal{F}\{f * g\} \\ &\; = \int f(\tau)\left(\int g(t - \tau)e^{-i\omega t}\,dt\right)d\tau. \end{aligned}$$« -/
theorem dokaz_konvolucija (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) (ω : ℝ) : Integrable (fun p : ℝ × ℝ => f p.2 * g (p.1 - p.2)) (volume.prod volume) ∧ FT (kv f g) ω = ∫ τ : ℝ, f τ * ∫ t : ℝ, g (t - τ) * Complex.exp (-(I * ω * t)) := by
  refine ⟨hf.convolution_integrand (ContinuousLinearMap.mul ℂ ℂ) hg, ?_⟩; rw [(kvf hf hg ω).2, FT, ← integral_mul_const]; refine integral_congr_ae (.of_forall fun τ => ?_); have := fts g τ ω; rw [FT] at this; beta_reduce; rw [this]; ring
example := dokaz_konvolucija _ _ (eni one_pos) (eni one_pos) 0
/-- Notranji integral in izpostavljeni faktor.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#dokaz-notranji
besedilo: »Notranji integral je po pravilu o zakasnitvi $e^{-i\omega\tau}G(\omega)$. Ostane $G(\omega)\int f(\tau)e^{-i\omega\tau}\,d\tau = F(\omega)G(\omega)$. $\square$« -/
theorem dokaz_notranji (f g : ℝ → ℂ) (ω : ℝ) : (∀ τ : ℝ, ∫ t : ℝ, g (t - τ) * Complex.exp (-(I * ω * t)) = Complex.exp (-(I * ω * τ)) * FT g ω) ∧ ∫ τ : ℝ, f τ * (Complex.exp (-(I * ω * τ)) * FT g ω) = FT g ω * ∫ τ : ℝ, f τ * Complex.exp (-(I * ω * τ)) ∧ FT g ω * ∫ τ : ℝ, f τ * Complex.exp (-(I * ω * τ)) = FT f ω * FT g ω :=
  ⟨fun τ => fts g τ ω, by rw [← integral_const_mul]; exact integral_congr_ae (.of_forall fun τ => by beta_reduce; ring), mul_comm _ _⟩
/-- Izhod naprave s privzeto obliko y = h * x: v spektru množenje s H, nihanje e^{iωt} se pomnoži s H(ω).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#impulzni-odziv
besedilo: »izhod je konvolucija vhoda s funkcijo $h$, ki jo imenujemo **impulzni odziv**, v spektru pa se vhod pomnoži s $H = \mathcal{F}\{h\}$, **frekvenčnim odzivom**. Filtriranje je množenje.« -/
theorem impulzni_odziv (h x : ℝ → ℂ) (hh : Integrable h) (hx : Integrable x) (ω : ℝ) : FT (kv x h) ω = FT x ω * FT h ω ∧ ∀ t : ℝ, kv h (fun s => Complex.exp (I * ω * s)) t = FT h ω * Complex.exp (I * ω * t) := by
  refine ⟨(kvf hx hh ω).2, fun t => ?_⟩; rw [kv, FT, ← integral_mul_const]; refine integral_congr_ae (.of_forall fun τ => ?_); beta_reduce; rw [mul_assoc (h τ), ← Complex.exp_add]; congr 2; push_cast; ring
example := impulzni_odziv _ _ (eni one_pos) (eni one_pos) 1
/-! ## Parsevalova enakost -/
/-- Fourierova transformiranka v smislu L² se na L¹ ∩ L² skoraj povsod ujema z integralsko.
pomozno -/
theorem l2ae {f : ℝ → ℂ} (hf : Integrable f) (h2 : MemLp f 2) : (𝓕 (h2.toLp f) : Lp (α := ℝ) ℂ 2 volume) =ᵐ[volume] 𝓕 f := by
  have ce : Continuous (𝓕 f) := by (have p := Real.pi_pos; have : 𝓕 f = fun ν => FT f (2 * Real.pi * ν) := funext fun ν => by rw [ftm]; congr 1; field_simp); rw [this]; exact (osnovne_lastnosti f hf).2.1.comp (by fun_prop)
  (refine ae_eq_of_integral_contDiff_smul_eq ((Lp.memLp _).locallyIntegrable (by norm_num)) ce.locallyIntegrable fun g gd gs => ?_); set G := HasCompactSupport.toSchwartzMap (f := fun x => (g x : ℂ)) (gs.comp_left (g := fun y : ℝ => (y : ℂ)) Complex.ofReal_zero) (Complex.ofRealCLM.contDiff.comp gd) with hG; have Ge : ∀ x, G x = (g x : ℂ) := fun _ => rfl
  have a := DFunLike.congr_fun (Lp.fourier_toTemperedDistribution_eq (h2.toLp f)) G; rw [TemperedDistribution.fourier_apply, Lp.toTemperedDistribution_apply, Lp.toTemperedDistribution_apply] at a
  have b := VectorFourier.integral_fourierIntegral_smul_eq_flip (L := innerₗ ℝ) (e := Real.fourierChar) (μ := volume) (ν := volume) (f := G) (g := f) Real.continuous_fourierChar continuous_inner G.integrable hf; have c : ∫ x, (𝓕 G) x • (h2.toLp f) x = ∫ x, (𝓕 G) x • f x := integral_congr_ae (h2.coeFn_toLp.mono fun x hx => by beta_reduce; rw [hx])
  (rw [c] at a; have e1 : ∀ ξ, VectorFourier.fourierIntegral Real.fourierChar volume (innerₗ ℝ) G ξ = 𝓕 G ξ := fun ξ => (congrFun (SchwartzMap.fourier_coe G) ξ).symm); have e2 : ∀ x, VectorFourier.fourierIntegral Real.fourierChar volume (innerₗ ℝ).flip f x = 𝓕 f x := fun x => by rw [flip_innerₗ]; rfl
  simp only [e1, e2] at b; rw [a] at b; simp only [Ge, Complex.coe_smul] at b; exact b
/-- pomozno -/ theorem pl {f g : ℝ → ℂ} (hf : Integrable f) (hf2 : MemLp f 2) (hg : Integrable g) (hg2 : MemLp g 2) : (Integrable fun ω => FT f ω * (starRingEnd ℂ) (FT g ω)) ∧ ∫ t, f t * (starRingEnd ℂ) (g t) = 1 / (2 * Real.pi) * ∫ ω, FT f ω * (starRingEnd ℂ) (FT g ω) := by
  (have p := Real.pi_pos; have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast p.ne'); have a := Lp.inner_fourier_eq (hg2.toLp g) (hf2.toLp f); rw [L2.inner_def, L2.inner_def] at a; have e : ∀ x y : ℂ, inner ℂ x y = y * (starRingEnd ℂ) x := fun x y => RCLike.inner_apply x y
  simp only [e] at a; have i1 := L2.integrable_inner (𝕜 := ℂ) (𝓕 (hg2.toLp g) : Lp (α := ℝ) ℂ 2 volume) (𝓕 (hf2.toLp f)); simp only [e] at i1
  have q1 : (fun x => (𝓕 (hf2.toLp f) : Lp (α := ℝ) ℂ 2 volume) x * (starRingEnd ℂ) ((𝓕 (hg2.toLp g) : Lp (α := ℝ) ℂ 2 volume) x)) =ᵐ[volume] fun ν => 𝓕 f ν * (starRingEnd ℂ) (𝓕 g ν) := by filter_upwards [l2ae hf hf2, l2ae hg hg2] with x h1 h2; rw [h1, h2]
  have q2 : (fun x => (hf2.toLp f) x * (starRingEnd ℂ) ((hg2.toLp g) x)) =ᵐ[volume] fun t => f t * (starRingEnd ℂ) (g t) := by filter_upwards [hf2.coeFn_toLp, hg2.coeFn_toLp] with x h1 h2; rw [h1, h2]
  rw [integral_congr_ae q1, integral_congr_ae q2] at a; have i2 := (i1.congr q1).comp_div (show 2 * Real.pi ≠ 0 by positivity); refine ⟨i2.congr (.of_forall fun ω => by beta_reduce; rw [ftm, ftm]), ?_⟩; have m := Measure.integral_comp_div (fun ν : ℝ => 𝓕 f ν * (starRingEnd ℂ) (𝓕 g ν)) (2 * Real.pi); rw [abs_of_pos (by positivity), Complex.real_smul, a] at m
  simp only [ftm]; rw [m]; push_cast; field_simp
/-- pomozno -/ theorem nsq (z : ℂ) : z * (starRingEnd ℂ) z = ((‖z‖ ^ 2 : ℝ) : ℂ) := by rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
/-- pomozno -/ theorem par {f : ℝ → ℂ} (hf : Integrable f) (hf2 : MemLp f 2) : (Integrable fun ω => ‖FT f ω‖ ^ 2) ∧ ∫ t, ‖f t‖ ^ 2 = 1 / (2 * Real.pi) * ∫ ω, ‖FT f ω‖ ^ 2 := by
  obtain ⟨h1, h2⟩ := pl hf hf2 hf hf2; simp only [nsq] at h1 h2; refine ⟨h1.re.congr (.of_forall fun ω => Complex.ofReal_re _), ?_⟩; rw [integral_complex_ofReal, integral_complex_ofReal] at h2; exact_mod_cast h2
/-- pomozno -/ theorem mL {f : ℝ → ℂ} {M : ℝ} (hf : Integrable f) (h : ∀ t, ‖f t‖ ≤ M) : MemLp f 2 := by
  rw [memLp_two_iff_integrable_sq_norm hf.aestronglyMeasurable]; refine (hf.norm.const_mul M).mono' (hf.aestronglyMeasurable.norm.pow 2) (.of_forall fun t => ?_); rw [Real.norm_of_nonneg (by positivity), pow_two]; exact mul_le_mul_of_nonneg_right (h t) (norm_nonneg _)
/-- pomozno -/ theorem dvm {a : ℝ} (ha : 0 < a) : MemLp (fun t => (dv a t : ℂ)) 2 := mL (M := 1) (dvi ha) fun t => by rw [Complex.norm_real, dv, Real.norm_of_nonneg (Real.exp_pos _).le]; exact Real.exp_le_one_iff.mpr (by have := mul_nonneg ha.le (abs_nonneg t); linarith)
/-- pomozno -/ theorem dv0 {a : ℝ} (ha : 0 < a) : ∫ t, dv a t = 2 / a := by have := (dvf ha 0).2; rw [FT] at this; simp only [Complex.ofReal_zero, mul_zero, zero_mul, neg_zero, Complex.exp_zero, mul_one] at this; rw [integral_complex_ofReal, Complex.ofReal_inj] at this; rw [this]; field_simp; ring
/-- pomozno -/ theorem dv2 (a t : ℝ) : dv a t ^ 2 = dv (2 * a) t := by rw [dv, dv, ← Real.exp_nat_mul]; congr 1; push_cast; ring
/-- pomozno -/ theorem dvn (a t : ℝ) : ‖(dv a t : ℂ)‖ ^ 2 = dv (2 * a) t := by rw [Complex.norm_real, Real.norm_eq_abs, sq_abs, dv2]
/-- Energiji signala e^{−|t|} v času in v spektru.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#parseval-poskus
besedilo: »**7. Parsevalova enakost.** Poskus: za $f = e^{-|t|}$ je $\int f^2\,dt = 2\int_0^\infty e^{-2t}\,dt = 1$. V spektru je $\int_{-\infty}^\infty\frac{4}{(1 + \omega^2)^2}\,d\omega = 4 \cdot \frac{\pi}{2} = 2\pi$. Številki se razlikujeta natanko za faktor $2\pi$.« -/
theorem parseval_poskus : ∫ t, dv 1 t ^ 2 = 2 * ∫ t in Ioi (0 : ℝ), Real.exp (-(2 * t)) ∧ 2 * ∫ t in Ioi (0 : ℝ), Real.exp (-(2 * t)) = 1 ∧ (∀ ω, ‖FT (fun t => (dv 1 t : ℂ)) ω‖ ^ 2 = 4 / (1 + ω ^ 2) ^ 2) ∧ ∫ ω : ℝ, 4 / (1 + ω ^ 2) ^ 2 = 4 * (Real.pi / 2) ∧ 4 * (Real.pi / 2) = 2 * Real.pi := by
  (have p := Real.pi_pos; have a : ∫ t, dv 1 t ^ 2 = 1 := by simp only [dv2]; rw [dv0 (by norm_num)]; norm_num); have b : 2 * ∫ t in Ioi (0 : ℝ), Real.exp (-(2 * t)) = 1 := by have := integral_comp_mul_left_Ioi (fun s => Real.exp (-s)) 0 (show (0 : ℝ) < 2 by norm_num); rw [mul_zero, integral_exp_neg_Ioi_zero] at this; rw [this]; norm_num
  (have c : ∀ ω, ‖FT (fun t => (dv 1 t : ℂ)) ω‖ ^ 2 = 4 / (1 + ω ^ 2) ^ 2 := fun ω => by rw [(dvf one_pos ω).2, Complex.norm_real, Real.norm_eq_abs, sq_abs, mul_one, one_pow, div_pow]; norm_num); have d := (par (dvi one_pos) (dvm one_pos)).2; simp only [dvn, c] at d; rw [dv0 (by norm_num)] at d; refine ⟨a.trans b.symm, b, c, ?_, by ring⟩
  field_simp at d ⊢; linarith
/-- Parsevalova enakost za f ∈ L¹ s končno energijo (tudi |F|² je tedaj integrabilen).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#parseval-pogoj
besedilo: »**Izrek (Parseval).** Če je $f \in L^1$ in $\int|f|^2\,dt < \infty$, potem velja« -/
theorem parseval_pogoj (f : ℝ → ℂ) (hf : Integrable f) (h2 : Integrable fun t => ‖f t‖ ^ 2) : (Integrable fun ω => ‖FT f ω‖ ^ 2) ∧ ∫ t, ‖f t‖ ^ 2 = 1 / (2 * Real.pi) * ∫ ω, ‖FT f ω‖ ^ 2 := par hf ((memLp_two_iff_integrable_sq_norm hf.aestronglyMeasurable).mpr h2)
example := parseval_pogoj _ (dvi one_pos) ((memLp_two_iff_integrable_sq_norm (dvi one_pos).aestronglyMeasurable).mp (dvm one_pos))
/-- Parsevalova enakost za omejeno f ∈ L¹ (pogoj končne energije je tedaj izpolnjen).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#parseval-formula
besedilo: »$$\int_{-\infty}^\infty|f(t)|^2\,dt = \frac{1}{2\pi}\int_{-\infty}^\infty|F(\omega)|^2\,d\omega.$$« -/
theorem parseval_formula (f : ℝ → ℂ) (M : ℝ) (hf : Integrable f) (hM : ∀ t, ‖f t‖ ≤ M) : ∫ t, ‖f t‖ ^ 2 = 1 / (2 * Real.pi) * ∫ ω, ‖FT f ω‖ ^ 2 := (par hf (mL hf hM)).2
example := parseval_formula _ 1 (pui 1) (fun t => by unfold pu; split_ifs <;> simp)
/-- pomozno -/ theorem bnd {f : ℝ → ℂ} (hc : Continuous f) (hf : Integrable f) (hF : Integrable (FT f)) : MemLp f 2 := mL (M := 1 / (2 * Real.pi) * ∫ ω, ‖FT f ω‖) hf fun t => by
  have p := Real.pi_pos; rw [inv hc hf hF t, norm_mul, show ‖(1 / (2 * Real.pi) : ℂ)‖ = 1 / (2 * Real.pi) by rw [← Complex.ofReal_ofNat, ← Complex.ofReal_mul, ← Complex.ofReal_one, ← Complex.ofReal_div, Complex.norm_real, Real.norm_of_nonneg (by positivity)]]
  refine mul_le_mul_of_nonneg_left ((norm_integral_le_integral_norm _).trans_eq (integral_congr_ae (.of_forall fun ω => ?_))) (by positivity); beta_reduce; rw [norm_mul, show I * ω * t = ((ω * t : ℝ) : ℂ) * I by push_cast; ring, Complex.norm_exp_ofReal_mul_I, mul_one]
/-- Konjugirana inverzna formula in integrabilnost, ki jo potrebuje Fubinijev izrek.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#parseval-dokaz
besedilo: »**Dokaz** (za zvezno $f$, pri kateri je tudi $F \in L^1$). Konjugirana inverzna formula je $\overline{f(t)} = \frac{1}{2\pi}\int\overline{F(\omega)}e^{-i\omega t}\,d\omega$. Vstavimo jo v $\int f\overline f\,dt$ in zamenjamo vrstni red, kar dopušča Fubini, ker sta $f$ in $F$ absolutno integrabilni:« -/
theorem parseval_dokaz (f : ℝ → ℂ) (hc : Continuous f) (hf : Integrable f) (hF : Integrable (FT f)) : (∀ t : ℝ, (starRingEnd ℂ) (f t) = 1 / (2 * Real.pi) * ∫ ω : ℝ, (starRingEnd ℂ) (FT f ω) * Complex.exp (-(I * ω * t))) ∧ Integrable (fun p : ℝ × ℝ => f p.1 * FT f p.2) (volume.prod volume) := by
  refine ⟨fun t => ?_, hf.mul_prod hF⟩; rw [inv hc hf hF t, map_mul, ← integral_conj]; congr 1
  · rw [show (1 / (2 * Real.pi) : ℂ) = ((1 / (2 * Real.pi) : ℝ) : ℂ) by push_cast; rfl, Complex.conj_ofReal]
  · refine integral_congr_ae (.of_forall fun ω => ?_); beta_reduce; rw [map_mul, ← Complex.exp_conj]; congr 2; simp
example := parseval_dokaz _ (dvc 1) (dvi one_pos) (dvF one_pos)
/-- Zamenjani vrstni red.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#parseval-zamenjava
besedilo: »$$\begin{aligned} &\int|f|^2\,dt = \\ &\frac{1}{2\pi}\int\overline{F(\omega)}\left(\int f(t)e^{-i\omega t}\,dt\right)d\omega. \end{aligned}$$« -/
theorem parseval_zamenjava (f : ℝ → ℂ) (hc : Continuous f) (hf : Integrable f) (hF : Integrable (FT f)) : ((∫ t, ‖f t‖ ^ 2 : ℝ) : ℂ) = 1 / (2 * Real.pi) * ∫ ω : ℝ, (starRingEnd ℂ) (FT f ω) * ∫ t : ℝ, f t * Complex.exp (-(I * ω * t)) := by
  have := (pl hf (bnd hc hf hF) hf (bnd hc hf hF)).2; simp only [nsq (f _)] at this; rw [← integral_complex_ofReal, this]; congr 1; exact integral_congr_ae (.of_forall fun ω => mul_comm _ _)
example := parseval_zamenjava _ (dvc 1) (dvi one_pos) (dvF one_pos)
/-- V oklepaju je F(ω).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#parseval-oklepaj
besedilo: »V oklepaju stoji $F(\omega)$, zato je integrand $\overline{F}F = |F|^2$. $\square$« -/
theorem parseval_oklepaj (f : ℝ → ℂ) (ω : ℝ) : ∫ t : ℝ, f t * Complex.exp (-(I * ω * t)) = FT f ω ∧ (starRingEnd ℂ) (FT f ω) * FT f ω = ((‖FT f ω‖ ^ 2 : ℝ) : ℂ) := ⟨rfl, by rw [mul_comm, nsq]⟩
/-- Delež energije signala e^{−|t|} na pasu |ω| ≤ 1 (celotna energija je 1).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#energija-pas
besedilo: »Levo stran imenujemo **energija** signala. Enakost pove, da je $\frac{1}{2\pi}|F(\omega)|^2$ gostota energije po krožni frekvenci. Pri $e^{-|t|}$ na pas $|\omega| \le 1$ odpade $\frac12 + \frac1\pi = 0{,}818$, torej $82\,\%$ energije.« -/
theorem energija_pas : 1 / (2 * Real.pi) * ∫ ω in (-1 : ℝ)..1, ‖FT (fun t => (dv 1 t : ℂ)) ω‖ ^ 2 = 1 / 2 + 1 / Real.pi ∧ |1 / 2 + 1 / Real.pi - 0.818| ≤ 0.0005 ∧ |(1 / 2 + 1 / Real.pi) / (∫ t, ‖(dv 1 t : ℂ)‖ ^ 2) - 0.82| ≤ 0.005 := by
  have p := Real.pi_pos; have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have m : |1 / 2 + 1 / Real.pi - 0.818| ≤ 0.0005 := by
    rw [abs_le]; constructor
    · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, ← sub_le_iff_le_add', le_div_iff₀ p]; linarith
    · rw [sub_le_iff_le_add, ← le_sub_iff_add_le', div_le_iff₀ p]; linarith
  refine ⟨?_, m, ?_⟩
  · have d : ∀ x : ℝ, HasDerivAt (fun x => 2 * (x / (1 + x ^ 2) + Real.arctan x)) (4 / (1 + x ^ 2) ^ 2) x := fun x => by (have q : 1 + x ^ 2 ≠ 0 := by positivity); refine ((((hasDerivAt_id' x).fun_div (((hasDerivAt_id' x).fun_pow 2).const_add 1) q).fun_add (Real.hasDerivAt_arctan x)).const_mul 2).congr_deriv ?_; field_simp; ring
    (have c : Continuous fun x : ℝ => 4 / (1 + x ^ 2) ^ 2 := by fun_prop (disch := intro x; positivity)); have := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => d x) (c.intervalIntegrable (-1) 1); simp only [parseval_poskus.2.2.1]; rw [this, Real.arctan_neg, Real.arctan_one]; field_simp; ring
  · simp only [dvn]; rw [dv0 (by norm_num), show (2 : ℝ) / (2 * 1) = 1 by norm_num, div_one]; rw [abs_le] at m ⊢; constructor <;> linarith
/-- Frekvenčni odziv okna: ničle natanko pri celem številu period, vmes predznak (−1)ⁿ; pri 30 ms in 50 Hz ostane 21 % z minusom.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#odziv-okna
besedilo: »**8. Uganka v eni vrstici.** Okno $T$ ima frekvenčni odziv $H(\omega) = \frac{\sin(\omega T/2)}{\omega T/2}$. Ničle ima natanko tam, kjer je $T$ celo število period, med njimi pa menja predznak. Okno $30\,\mathrm{ms}$ obsega poldrugo periodo, zato pusti $21\,\%$ bruma z obrnjenim predznakom.« -/
theorem odziv_okna : (∀ T ω : ℝ, 0 < T → 0 < ω → FT (fun t => (ok T t : ℂ)) ω = ((Real.sin (ω * T / 2) / (ω * T / 2) : ℝ) : ℂ) ∧ (Real.sin (ω * T / 2) / (ω * T / 2) = 0 ↔ ∃ n : ℕ, 1 ≤ n ∧ T = n * (2 * Real.pi / ω))) ∧
    (∀ (T ω : ℝ) (n : ℕ), 0 < T → 0 < ω → n * (2 * Real.pi / ω) < T → T < (n + 1) * (2 * Real.pi / ω) → 0 < (-1) ^ n * (Real.sin (ω * T / 2) / (ω * T / 2))) ∧ (0.030 = 1.5 * (0.020 : ℝ)) ∧ Real.sin (50 * Real.pi * 0.030) / (50 * Real.pi * 0.030) < 0 ∧ |-(Real.sin (50 * Real.pi * 0.030) / (50 * Real.pi * 0.030)) - 0.21| ≤ 0.005 := by
  have p := Real.pi_pos; have v := povprecje_racun.2.2.2.2.2.1; rw [abs_le] at v; refine ⟨fun T ω hT hω => ⟨okf hT hω.ne', ?_⟩, fun T ω n hT hω h1 h2 => ?_, by norm_num, by linarith, by rw [abs_le]; constructor <;> linarith⟩
  · rw [div_eq_zero_iff, or_iff_left (by positivity : ω * T / 2 ≠ 0)]; constructor
    · intro h; obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp h; have n0 : 0 < n := by (have : 0 < (n : ℝ) * Real.pi := by rw [hn]; positivity); exact_mod_cast pos_of_mul_pos_left this p.le
      lift n to ℕ using n0.le
      exact ⟨n, by exact_mod_cast n0, by push_cast at hn; field_simp; linarith⟩
    · rintro ⟨n, -, h⟩
      rw [h, show ω * (n * (2 * Real.pi / ω)) / 2 = n * Real.pi by field_simp]; exact Real.sin_nat_mul_pi n
  · (have a : (n : ℝ) * Real.pi < ω * T / 2 := by have := mul_lt_mul_of_pos_left h1 hω; field_simp at this; linarith); (have b : ω * T / 2 < (n + 1) * Real.pi := by have := mul_lt_mul_of_pos_left h2 hω; field_simp at this; linarith); have s := Real.sin_pos_of_pos_of_lt_pi (x := ω * T / 2 - n * Real.pi) (by linarith) (by linarith)
    rw [Real.sin_sub_nat_mul_pi] at s; rw [← mul_div_assoc]; exact div_pos s (by positivity)
example := odziv_okna.1 1 1 one_pos one_pos
example := odziv_okna.2.1 (3 * Real.pi) 1 1 (by positivity) one_pos (by have := Real.pi_pos; push_cast; linarith) (by have := Real.pi_pos; push_cast; linarith)
/-! ## Primer 1 -/
/-- Znani par, ω = 2πν in zakasnitev: H e^{iωt} = |H| e^{iω(t − Δt)} pri Δt = −arg H/ω.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#filter-formula
besedilo: »$\mathcal{F}\{e^{-at},\ t \ge 0\} = \frac{1}{a + i\omega}$; $\omega = 2\pi\nu$; zakasnitev je $\Delta t = -\frac{\arg H}{\omega}$« -/
theorem filter_formula (a ω : ℝ) (ha : 0 < a) (hω : ω ≠ 0) (H : ℂ) (Δ : ℝ) (hΔ : Δ = -H.arg / ω) : FT (fun t => (en a t : ℂ)) ω = 1 / (a + I * ω) ∧ (∀ ν : ℝ, FT (fun t => (en a t : ℂ)) (2 * Real.pi * ν) = 1 / (a + I * ((2 * Real.pi * ν : ℝ) : ℂ))) ∧ ∀ t : ℝ, H * Complex.exp (I * ω * t) = ‖H‖ * Complex.exp (I * ω * ((t - Δ : ℝ) : ℂ)) := by
  refine ⟨enf ha ω, fun ν => enf ha _, fun t => ?_⟩; have w : (ω : ℂ) ≠ 0 := by exact_mod_cast hω
  conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I H]
  rw [mul_assoc, ← Complex.exp_add]; congr 2; rw [hΔ]; push_cast; field_simp; ring
example := filter_formula 1 1 one_pos one_ne_zero 1 _ rfl
/-- Impulzni odziv filtra. -/
noncomputable def rc (τ0 t : ℝ) : ℝ := 1 / τ0 * en (1 / τ0) t
/-- Frekvenčni odziv filtra.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#filter-odziv
besedilo: »Uporabimo znani par z $a = \frac{1}{\tau_0}$ in linearnost: $H(\omega) = \frac{1}{\tau_0} \cdot \frac{1}{1/\tau_0 + i\omega} = \frac{1}{1 + i\omega\tau_0}$.« -/
theorem filter_odziv (τ0 ω : ℝ) (hτ : 0 < τ0) : FT (fun t => (rc τ0 t : ℂ)) ω = 1 / τ0 * (1 / (((1 / τ0 : ℝ) : ℂ) + I * ω)) ∧ 1 / τ0 * (1 / (((1 / τ0 : ℝ) : ℂ) + I * ω)) = 1 / (1 + I * ω * τ0) := by
  (have t0 : (τ0 : ℂ) ≠ 0 := by exact_mod_cast hτ.ne'); refine ⟨?_, ?_⟩
  · rw [← enf (by positivity : 0 < 1 / τ0), ← ftk]; congr 1; funext t; simp [rc]
  · have h1 := aio (by positivity : 0 < 1 / τ0) ω; rw [one_div_mul_one_div]; congr 1; push_cast; field_simp
example := filter_odziv 1 1 one_pos
/-- Krožna frekvenca in ωτ₀.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#filter-omega
besedilo: »Pri $50\,\mathrm{Hz}$ je $\omega = 100\pi\,\mathrm{s^{-1}}$ in $\omega\tau_0 = 100\pi \cdot 0{,}002 = 0{,}628$.« -/
theorem filter_omega : 2 * Real.pi * 50 = 100 * Real.pi ∧ |100 * Real.pi * 0.002 - 0.628| ≤ 0.0005 := by have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; exact ⟨by ring, by rw [abs_le]; constructor <;> linarith⟩
/-- pomozno -/ theorem absH (x : ℝ) : ‖(1 / (1 + I * x) : ℂ)‖ = 1 / √(1 + x ^ 2) := by rw [norm_div, norm_one, Complex.norm_def, Complex.normSq_apply]; congr 2; simp; ring
/-- Absolutna vrednost odziva pri ωτ₀ = 0,2π.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#filter-delez
besedilo: »Absolutna vrednost: $|H| = \frac{1}{\sqrt{1 + 0{,}628^2}} = 0{,}847$.« -/
theorem filter_delez : (∀ x : ℝ, ‖(1 / (1 + I * x) : ℂ)‖ = 1 / √(1 + x ^ 2)) ∧ |1 / √(1 + 0.628 ^ 2) - 0.847| ≤ (0.0005 : ℝ) ∧ |1 / √(1 + (100 * Real.pi * 0.002) ^ 2) - 0.847| ≤ 0.0005 := by
  have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have k : ∀ x : ℝ, 0.6279 ≤ x → x ≤ 0.6284 → |1 / √(1 + x ^ 2) - 0.847| ≤ 0.0005 := fun x h1 h2 => by
    have a : 1.1806 ≤ √(1 + x ^ 2) := Real.le_sqrt_of_sq_le (by nlinarith); have b : √(1 + x ^ 2) ≤ 1.1812 := Real.sqrt_le_iff.mpr ⟨by norm_num, by nlinarith⟩; (have s : 0 < √(1 + x ^ 2) := by linarith); rw [abs_le]; constructor
    · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ s]; linarith
    · rw [sub_le_iff_le_add, div_le_iff₀ s]; linarith
  exact ⟨absH, k _ (by norm_num) (by norm_num), k _ (by linarith) (by linarith)⟩
/-- Arkus tangens med delnima vsotama potenčne vrste.
pomozno -/
theorem atb {x : ℝ} (hx : 0 ≤ x) : x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7 + x ^ 9 / 9 - x ^ 11 / 11 ≤ Real.arctan x ∧ Real.arctan x ≤ x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7 + x ^ 9 / 9 - x ^ 11 / 11 + x ^ 13 / 13 := by
  have w : ∀ y : ℝ, 1 + y ^ 2 ≠ 0 := fun y => by positivity
  have a : ∀ y : ℝ, HasDerivAt (fun y : ℝ => y - y ^ 3 / 3 + y ^ 5 / 5 - y ^ 7 / 7 + y ^ 9 / 9 - y ^ 11 / 11) (1 - y ^ 2 + y ^ 4 - y ^ 6 + y ^ 8 - y ^ 10) y := fun y => by
    refine (((((hasDerivAt_id' y).fun_sub ((hasDerivAt_pow 3 y).div_const 3)).fun_add ((hasDerivAt_pow 5 y).div_const 5)).fun_sub ((hasDerivAt_pow 7 y).div_const 7)).fun_add ((hasDerivAt_pow 9 y).div_const 9)).fun_sub ((hasDerivAt_pow 11 y).div_const 11) |>.congr_deriv ?_; push_cast; ring
  have m1 : Monotone fun y : ℝ => Real.arctan y - (y - y ^ 3 / 3 + y ^ 5 / 5 - y ^ 7 / 7 + y ^ 9 / 9 - y ^ 11 / 11) := by
    (have d := fun y => (Real.hasDerivAt_arctan y).fun_sub (a y)); (refine monotone_of_deriv_nonneg (fun y => (d y).differentiableAt) fun y => ?_); rw [(d y).deriv, show 1 / (1 + y ^ 2) - (1 - y ^ 2 + y ^ 4 - y ^ 6 + y ^ 8 - y ^ 10) = y ^ 12 / (1 + y ^ 2) by have := w y; field_simp; ring]; positivity
  have m2 : Monotone fun y : ℝ => (y - y ^ 3 / 3 + y ^ 5 / 5 - y ^ 7 / 7 + y ^ 9 / 9 - y ^ 11 / 11) + y ^ 13 / 13 - Real.arctan y := by
    (have d := fun y => ((a y).fun_add ((hasDerivAt_pow 13 y).div_const 13)).fun_sub (Real.hasDerivAt_arctan y)); refine monotone_of_deriv_nonneg (fun y => (d y).differentiableAt) fun y => ?_
    rw [(d y).deriv]; push_cast; rw [show 1 - y ^ 2 + y ^ 4 - y ^ 6 + y ^ 8 - y ^ 10 + 13 * y ^ (13 - 1) / 13 - 1 / (1 + y ^ 2) = y ^ 14 / (1 + y ^ 2) by have := w y; norm_num; field_simp; ring]; positivity
  have h1 := m1 hx; have h2 := m2 hx; simp at h1 h2; constructor <;> linarith
/-- pomozno -/ theorem atn : 0.5608 ≤ Real.arctan (100 * Real.pi * 0.002) ∧ Real.arctan (100 * Real.pi * 0.002) ≤ 0.5613 ∧ 0.5605 ≤ Real.arctan 0.628 ∧ Real.arctan 0.628 ≤ 0.5613 := by
  have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; refine ⟨(le_trans (by norm_num) (atb (x := 0.6283) (by norm_num)).1).trans (Real.arctan_mono (by linarith)), (Real.arctan_mono (by linarith : _ ≤ (0.6284 : ℝ))).trans ((atb (by norm_num)).2.trans (by norm_num)), le_trans (by norm_num) (atb (by norm_num)).1, (atb (by norm_num)).2.trans (by norm_num)⟩
/-- pomozno -/ theorem argH (x : ℝ) : (1 / (1 + I * x) : ℂ).arg = -Real.arctan x := by
  (have q : 0 < 1 + x ^ 2 := by positivity); (have re : (1 / (1 + I * x) : ℂ).re = 1 / (1 + x ^ 2) := by rw [one_div, Complex.inv_re, Complex.normSq_apply]; simp; ring_nf); have im : (1 / (1 + I * x) : ℂ).im = -x / (1 + x ^ 2) := by rw [one_div, Complex.inv_im, Complex.normSq_apply]; simp; ring_nf
  have a : |(1 / (1 + I * x) : ℂ).arg| < Real.pi / 2 := Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl (by rw [re]; positivity)); rw [abs_lt] at a; rw [← Real.arctan_neg, ← Real.arctan_tan (by linarith [a.1]) a.2, Complex.tan_arg, re, im]; congr 1; field_simp
/-- Faza odziva.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#filter-faza
besedilo: »Faza je $-\arctan 0{,}628 = -0{,}561$. Predznak minus pomeni zaostajanje.« -/
theorem filter_faza : (∀ x : ℝ, (1 / (1 + I * x) : ℂ).arg = -Real.arctan x) ∧ |-Real.arctan 0.628 - -0.561| ≤ 0.0005 ∧ |(1 / (1 + I * ((100 * Real.pi * 0.002 : ℝ) : ℂ)) : ℂ).arg - -0.561| ≤ 0.0005 := by obtain ⟨h1, h2, h3, h4⟩ := atn; exact ⟨argH, by rw [abs_le]; constructor <;> linarith, by rw [argH, abs_le]; constructor <;> linarith⟩
/-- Zakasnitev v sekundah, tudi z nezaokroženo fazo.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#filter-zakasnitev
besedilo: »Zakasnitev: $\Delta t = \frac{0{,}561}{100\pi} = 0{,}00179\,\mathrm{s}$.« -/
theorem filter_zakasnitev : |0.561 / (100 * Real.pi) - 0.00179| ≤ 0.000005 ∧ |Real.arctan (100 * Real.pi * 0.002) / (100 * Real.pi) - 0.00179| ≤ 0.000005 := by
  (have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; obtain ⟨h1, h2, -⟩ := atn; have q : 0 < 100 * Real.pi := by positivity); constructor <;> rw [abs_le] <;> constructor
  · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ q]; linarith
  · rw [sub_le_iff_le_add, div_le_iff₀ q]; linarith
  · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ q]; linarith
  · rw [sub_le_iff_le_add, div_le_iff₀ q]; linarith
/-! ## Primer 2 -/
/-- pomozno -/ theorem pum (a : ℝ) : MemLp (fun t => (pu a t : ℂ)) 2 := mL (M := 1) (pui a) fun t => by unfold pu; split_ifs <;> simp
/-- pomozno -/ theorem pue {a : ℝ} (ha : 0 ≤ a) : ∫ t, ‖(pu a t : ℂ)‖ ^ 2 = 2 * a := by
  (have h : ∀ t, ‖(pu a t : ℂ)‖ ^ 2 = pu a t := fun t => by unfold pu; split_ifs <;> simp); (have := pin ha fun _ => 1); (simp only [mul_one, intervalIntegral.integral_const, integral_complex_ofReal] at this; simp only [h]; have t2 : ((∫ t, pu a t : ℝ) : ℂ) = ((2 * a : ℝ) : ℂ) := by rw [this]; simp; ring); exact_mod_cast t2
/-- pomozno -/ theorem pup {a : ℝ} (ha : 0 ≤ a) : 2 * a = 1 / (2 * Real.pi) * ∫ ω : ℝ, (2 * Real.sin (a * ω) / ω) ^ 2 := by
  rw [← pue ha, (par (pui a) (pum a)).2]; congr 1; refine integral_congr_ae ?_; filter_upwards [compl_mem_ae_iff.mpr (show volume ({0} : Set ℝ) = 0 by simp)] with ω hω; rw [puf ha, ite_eq_right (show ω ≠ 0 from hω), Complex.norm_real, Real.norm_eq_abs, sq_abs]
/-- Trije pari v okvirju s formulami: sunek, zakasnitev, Parseval.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#bit-formule
besedilo: »sunek na $[-a, a]$ da $\frac{2\sin a\omega}{\omega}$; $\mathcal{F}\{f(t - t_0)\} = e^{-i\omega t_0}F(\omega)$; $\int|f|^2\,dt = \frac{1}{2\pi}\int|F|^2\,d\omega$« -/
theorem bit_formule (a ω : ℝ) (ha : 0 ≤ a) (hω : ω ≠ 0) : FT (fun t => (pu a t : ℂ)) ω = ((2 * Real.sin (a * ω) / ω : ℝ) : ℂ) ∧ (∀ (f : ℝ → ℂ) (t0 : ℝ), FT (fun t => f (t - t0)) ω = Complex.exp (-(I * ω * t0)) * FT f ω) ∧ ∀ f : ℝ → ℂ, Integrable f → MemLp f 2 → ∫ t, ‖f t‖ ^ 2 = 1 / (2 * Real.pi) * ∫ ω, ‖FT f ω‖ ^ 2 :=
  ⟨by rw [puf ha, ite_eq_right hω], fun f t0 => fts f t0 ω, fun _ h1 h2 => (par h1 h2).2⟩
example := (bit_formule 1 1 zero_le_one one_ne_zero).2.2 _ (pui 1) (pum 1)
/-- Bit: višina 3 na [2, 6]. -/
noncomputable def bit (t : ℝ) : ℝ := if 2 ≤ t ∧ t ≤ 6 then 3 else 0
/-- Bit je zakasnjen simetrični sunek.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#bit-sredina
besedilo: »Sredina sunka je $t_0 = 4$, polovično trajanje $a = 2$. Zato je to simetrični sunek, zakasnjen za $4\,\mathrm{\mu s}$.« -/
theorem bit_sredina : ((2 + 6) / 2 = (4 : ℝ)) ∧ ((6 - 2) / 2 = (2 : ℝ)) ∧ ∀ t, bit t = 3 * pu 2 (t - 4) := by refine ⟨by norm_num, by norm_num, fun t => ?_⟩; (have e : |t - 4| ≤ 2 ↔ 2 ≤ t ∧ t ≤ 6 := by rw [abs_le]; constructor <;> rintro ⟨_, _⟩ <;> constructor <;> linarith); rw [bit, pu]; simp only [e]; split_ifs <;> norm_num
/-- pomozno -/ theorem bitf (ω : ℝ) : FT (fun t => (bit t : ℂ)) ω = 3 * (Complex.exp (-(I * ω * (4 : ℝ))) * FT (fun t => (pu 2 t : ℂ)) ω) := by rw [← fts (fun t => (pu 2 t : ℂ)), ← ftk]; congr 1; funext t; rw [bit_sredina.2.2]; push_cast; rfl
/-- Spekter bita (ω ≠ 0).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#bit-spekter
besedilo: »Višina $3$, sunek $\frac{2\sin2\omega}{\omega}$ in zakasnitev $e^{-4i\omega}$ skupaj dajo $F(\omega) = \frac{6e^{-4i\omega}\sin2\omega}{\omega}$.« -/
theorem bit_spekter (ω : ℝ) (hω : ω ≠ 0) : FT (fun t => (bit t : ℂ)) ω = 6 * Complex.exp (-(4 * I * ω)) * Real.sin (2 * ω) / ω := by rw [bitf, puf (by norm_num), ite_eq_right hω, show -(I * ω * ((4 : ℝ) : ℂ)) = -(4 * I * ω) by push_cast; ring]; push_cast; ring
example := bit_spekter 1 one_ne_zero
/-- Vrednost v 0 in ploščina.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#bit-ploscina
besedilo: »Preizkus pri $\omega \to 0$: $F(0) = 6 \cdot 2 = 12$, enako ploščini $3 \cdot 4 = 12$ v $\mathrm{V\,\mu s}$.« -/
theorem bit_ploscina : FT (fun t => (bit t : ℂ)) 0 = 12 ∧ Tendsto (FT fun t => (bit t : ℂ)) (𝓝 0) (𝓝 12) ∧ (6 * 2 = (12 : ℝ)) ∧ (3 * 4 = (12 : ℝ)) ∧ ∫ t, bit t = 3 * 4 := by
  (have h : FT (fun t => (bit t : ℂ)) 0 = 12 := by rw [bitf, puf (by norm_num), ite_eq_left rfl]; simp; norm_num); have i : Integrable fun t => (bit t : ℂ) := (((pui 2).comp_sub_right 4).const_mul 3).congr (.of_forall fun t => by beta_reduce; rw [bit_sredina.2.2]; push_cast; rfl)
  refine ⟨h, by have := (osnovne_lastnosti _ i).2.1.tendsto 0; rwa [h] at this, by norm_num, by norm_num, ?_⟩; (rw [FT] at h; simp only [Complex.ofReal_zero, mul_zero, zero_mul, neg_zero, Complex.exp_zero, mul_one] at h; rw [integral_complex_ofReal] at h; have : ∫ t, bit t = 12 := by exact_mod_cast h); rw [this]; norm_num
/-- Prva ničla v µs⁻¹ in v MHz.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#bit-nicla
besedilo: »Prva ničla: $2\omega = \pi$, torej $\omega = \frac{\pi}{2}\,\mathrm{\mu s^{-1}}$ in $\nu_0 = \frac{\omega}{2\pi} = 0{,}25\,\mathrm{MHz}$, kar je $250\,\mathrm{kHz}$. To je obratna vrednost trajanja $4\,\mathrm{\mu s}$.« -/
theorem bit_nicla : IsLeast {ω : ℝ | 0 < ω ∧ FT (fun t => (bit t : ℂ)) ω = 0} (Real.pi / 2) ∧ 2 * (Real.pi / 2) = Real.pi ∧ Real.pi / 2 / (2 * Real.pi) = 0.25 ∧ (0.25 * 1000 = (250 : ℝ)) ∧ (0.25 = 1 / (4 : ℝ)) := by
  have p := Real.pi_ne_zero; refine ⟨?_, by ring, by field_simp; norm_num, by norm_num, by norm_num⟩; (have : {ω : ℝ | 0 < ω ∧ FT (fun t => (bit t : ℂ)) ω = 0} = {ω : ℝ | 0 < ω ∧ FT (fun t => (pu 2 t : ℂ)) ω = 0} := by ext ω; simp only [mem_ofPred_eq, bitf, mul_eq_zero, Complex.exp_ne_zero, false_or]; norm_num); rw [this]; exact prva two_pos
/-- Energija bita in Parsevalova enakost.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#bit-energija
besedilo: »Energija v času: $\int f^2\,dt = 3^2 \cdot 4 = 36$. Faza v $|F|^2$ odpade, zato Parseval da $36 = \frac{1}{2\pi}\int\frac{36\sin^22\omega}{\omega^2}\,d\omega$.« -/
theorem bit_energija : ∫ t, bit t ^ 2 = 3 ^ 2 * 4 ∧ (3 ^ 2 * 4 = (36 : ℝ)) ∧ (∀ ω : ℝ, ω ≠ 0 → ‖FT (fun t => (bit t : ℂ)) ω‖ ^ 2 = 36 * Real.sin (2 * ω) ^ 2 / ω ^ 2) ∧ 36 = 1 / (2 * Real.pi) * ∫ ω : ℝ, 36 * Real.sin (2 * ω) ^ 2 / ω ^ 2 := by
  refine ⟨?_, by norm_num, fun ω h => ?_, ?_⟩
  · have a := pue (a := 2) (by norm_num); (have : ∀ t, bit t ^ 2 = 9 * ‖(pu 2 (t - 4) : ℂ)‖ ^ 2 := fun t => by rw [bit_sredina.2.2, Complex.norm_real, Real.norm_eq_abs, sq_abs]; ring); simp only [this]; rw [integral_const_mul, integral_sub_right_eq_self (fun t => ‖(pu 2 t : ℂ)‖ ^ 2), a]; norm_num
  · rw [bitf, norm_mul, norm_mul, nex, one_mul, puf (by norm_num), ite_eq_right h, Complex.norm_real, Real.norm_eq_abs, mul_pow, sq_abs]; simp; ring
  · have := pup (a := 2) (by norm_num); rw [show (fun ω : ℝ => 36 * Real.sin (2 * ω) ^ 2 / ω ^ 2) = fun ω => 9 * (2 * Real.sin (2 * ω) / ω) ^ 2 from funext fun ω => by ring, integral_const_mul]; linarith
example := bit_energija.2.2.1 1 one_ne_zero
/-- Vrednost integrala.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#bit-integral
besedilo: »Od tod $\int_{-\infty}^\infty\frac{\sin^22\omega}{\omega^2}\,d\omega = 2\pi$.« -/
theorem bit_integral : ∫ ω : ℝ, Real.sin (2 * ω) ^ 2 / ω ^ 2 = 2 * Real.pi := by have := bit_energija.2.2.2; simp only [mul_div_assoc] at this; rw [integral_const_mul] at this; have := Real.pi_pos; field_simp at *; linarith
/-- Odgovor primera 2.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#bit-odgovor
besedilo: »Odgovor: $F(\omega) = \frac{6e^{-4i\omega}\sin2\omega}{\omega}$, prva ničla je pri $250\,\mathrm{kHz}$, integral je $2\pi$.« -/
theorem bit_odgovor : (∀ ω : ℝ, ω ≠ 0 → FT (fun t => (bit t : ℂ)) ω = 6 * Complex.exp (-(4 * I * ω)) * Real.sin (2 * ω) / ω) ∧ IsLeast {ω : ℝ | 0 < ω ∧ FT (fun t => (bit t : ℂ)) ω = 0} (Real.pi / 2) ∧ Real.pi / 2 / (2 * Real.pi) * 1000 = 250 ∧ ∫ ω : ℝ, Real.sin (2 * ω) ^ 2 / ω ^ 2 = 2 * Real.pi :=
  ⟨bit_spekter, bit_nicla.1, by rw [bit_nicla.2.2.1]; norm_num, bit_integral⟩
example := bit_odgovor.1 1 one_ne_zero
/-! ## Primer 3 -/
/-- Lorentzov profil. -/
noncomputable def lo (a x : ℝ) : ℝ := a / (Real.pi * (a ^ 2 + x ^ 2))
/-- Pravila iz okvirja: par za e^{−a|t|}, konvolucija, inverz in Parseval za ta par.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#crta-formule
besedilo: »$\mathcal{F}\{e^{-a|t|}\} = \frac{2a}{a^2 + \omega^2}$; $\mathcal{F}\{f * g\} = FG$; inverzna formula in Parsevalova enakost« -/
theorem crta_formule (a ω : ℝ) (ha : 0 < a) (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) : FT (fun t => (dv a t : ℂ)) ω = ((2 * a / (a ^ 2 + ω ^ 2) : ℝ) : ℂ) ∧ FT (kv f g) ω = FT f ω * FT g ω ∧ (∀ t : ℝ, (dv a t : ℂ) = 1 / (2 * Real.pi) * ∫ ω : ℝ, FT (fun t => (dv a t : ℂ)) ω * Complex.exp (I * ω * t)) ∧ ∫ t, ‖(dv a t : ℂ)‖ ^ 2 = 1 / (2 * Real.pi) * ∫ ω, ‖FT (fun t => (dv a t : ℂ)) ω‖ ^ 2 :=
  ⟨(dvf ha ω).2, (kvf hf hg ω).2, inv (dvc a) (dvi ha) (dvF ha), (par (dvi ha) (dvm ha)).2⟩
example := crta_formule 1 0 one_pos _ _ (eni one_pos) (eni one_pos)
/-- pomozno -/ theorem loF {a : ℝ} (ha : 0 < a) (ω : ℝ) : FT (fun t => (dv a t : ℂ)) ω = 2 * Real.pi * (lo a ω : ℂ) := by (have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero); (have q : ((a : ℂ) ^ 2 + (ω : ℂ) ^ 2) ≠ 0 := by exact_mod_cast (by positivity : a ^ 2 + ω ^ 2 ≠ 0)); rw [(dvf ha ω).2, lo]; push_cast; field_simp
/-- pomozno -/ theorem loi {a : ℝ} (ha : 0 < a) : Integrable fun x => (lo a x : ℂ) := by (have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero); exact ((dvF ha).const_mul (1 / (2 * Real.pi) : ℂ)).congr (.of_forall fun x => by beta_reduce; rw [loF ha]; field_simp)
/-- pomozno -/ theorem loc {a : ℝ} (ha : 0 < a) : Continuous fun x => (lo a x : ℂ) := by unfold lo; have := Real.pi_pos; exact Complex.continuous_ofReal.comp (by fun_prop (disch := intro x; positivity))
/-- pomozno -/ theorem lof {a : ℝ} (ha : 0 < a) (ω : ℝ) : FT (fun x => (lo a x : ℂ)) ω = (dv a ω : ℂ) := by
  (have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero); have := inv (dvc a) (dvi ha) (dvF ha) (-ω); rw [show dv a (-ω) = dv a ω by rw [dv, dv, abs_neg]] at this; rw [this, FT, ← integral_const_mul]; refine integral_congr_ae (.of_forall fun x => ?_)
  beta_reduce; rw [loF ha, show I * x * ((-ω : ℝ) : ℂ) = -(I * ω * x) by push_cast; ring]; field_simp
/-- Zveznost, integrabilnost in spekter Lorentzovega profila.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#crta-spekter
besedilo: »Funkciji $q_1$ in $e^{-a|\omega|}$ sta zvezni in absolutno integrabilni, zato velja tudi $\mathcal{F}\{q_1\} = e^{-a|\omega|}$ in enako $\mathcal{F}\{q_2\} = e^{-b|\omega|}$.« -/
theorem crta_spekter (a : ℝ) (ha : 0 < a) : (Continuous fun x => (lo a x : ℂ)) ∧ Integrable (fun x => (lo a x : ℂ)) ∧ (Continuous fun ω => (dv a ω : ℂ)) ∧ Integrable (fun ω => (dv a ω : ℂ)) ∧ ∀ ω, FT (fun x => (lo a x : ℂ)) ω = ((Real.exp (-(a * |ω|)) : ℝ) : ℂ) := ⟨loc ha, loi ha, dvc a, dvi ha, lof ha⟩
example := crta_spekter 0.02 (by norm_num)
/-- pomozno -/ theorem lokv {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : kv (fun x => (lo a x : ℂ)) (fun x => (lo b x : ℂ)) = fun x => (lo (a + b) x : ℂ) := by
  have p := Real.pi_pos; have B : BddAbove (range fun x => ‖(lo b x : ℂ)‖) := ⟨b / (Real.pi * b ^ 2), by rintro _ ⟨x, rfl⟩; beta_reduce; rw [Complex.norm_real, lo, Real.norm_of_nonneg (by positivity)]; gcongr; nlinarith [sq_nonneg x]⟩; refine eno ?_ (loc (add_pos ha hb)) (kvf (loi ha) (loi hb) 0).1 (loi (add_pos ha hb)) fun ω => ?_
  · exact B.continuous_convolution_right_of_integrable (ContinuousLinearMap.mul ℂ ℂ) (loi ha) (loc hb)
  · rw [(kvf (loi ha) (loi hb) ω).2, lof ha, lof hb, lof (add_pos ha hb), ← Complex.ofReal_mul, dv, dv, dv, ← Real.exp_add]; congr 2; ring
/-- Zaznani profil.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#crta-profil
besedilo: »To je transformiranka profila iste oblike s parametrom $a + b = 0{,}07\,\mathrm{nm}$. Zaradi enoličnosti je $q(x) = \frac{0{,}07}{\pi(0{,}07^2 + x^2)}$.« -/
theorem crta_profil : (0.02 + 0.05 = (0.07 : ℝ)) ∧ (∀ a b x : ℝ, 0 < a → 0 < b → kv (fun x => (lo a x : ℂ)) (fun x => (lo b x : ℂ)) x = (lo (a + b) x : ℂ)) ∧ ∀ x : ℝ, kv (fun x => (lo 0.02 x : ℂ)) (fun x => (lo 0.05 x : ℂ)) x = ((0.07 / (Real.pi * (0.07 ^ 2 + x ^ 2)) : ℝ) : ℂ) := by
  refine ⟨by norm_num, fun a b x ha hb => congrFun (lokv ha hb) x, fun x => ?_⟩; rw [congrFun (lokv (by norm_num) (by norm_num)) x]; norm_num [lo]
example := crta_profil.2.1 1 1 0 one_pos one_pos
/-- Polovična višina in širina.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#crta-sirina
besedilo: »Na polovični višini je $x^2 = (a + b)^2$, torej $x = \pm0{,}07$ in širina $2 \cdot 0{,}07 = 0{,}14\,\mathrm{nm}$. Lastna črta ima širino $0{,}04\,\mathrm{nm}$.« -/
theorem crta_sirina : (∀ c x : ℝ, 0 < c → (lo c x = lo c 0 / 2 ↔ x ^ 2 = c ^ 2) ∧ (x ^ 2 = c ^ 2 ↔ x = c ∨ x = -c)) ∧ (2 * 0.07 = (0.14 : ℝ)) ∧ (0.07 - -0.07 = (0.14 : ℝ)) ∧ (2 * 0.02 = (0.04 : ℝ)) := by
  refine ⟨fun c x hc => ⟨?_, sq_eq_sq_iff_eq_or_eq_neg⟩, by norm_num, by norm_num, by norm_num⟩; (have p := Real.pi_pos; have q : 0 < c ^ 2 + x ^ 2 := by positivity); rw [lo, lo]; field_simp; constructor <;> intro h <;> linarith
example := crta_sirina.1 1 1 one_pos
/-- pomozno -/ theorem lom {a : ℝ} (ha : 0 < a) : MemLp (fun x => (lo a x : ℂ)) 2 := by (have p := Real.pi_pos; refine mL (M := a / (Real.pi * a ^ 2)) (loi ha) fun x => ?_); rw [Complex.norm_real, lo, Real.norm_of_nonneg (by positivity)]; gcongr; nlinarith [sq_nonneg x]
/-- Integral kvadrata zaznanega profila.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#crta-parseval
besedilo: »Parseval: $\int q^2\,dx = \frac{1}{2\pi}\int e^{-2(a+b)|\omega|}\,d\omega$. Integral na desni je $\frac{1}{a + b}$, zato je rezultat $\frac{1}{2\pi(a + b)}$.« -/
theorem crta_parseval (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : ∫ x, lo (a + b) x ^ 2 = 1 / (2 * Real.pi) * ∫ ω, Real.exp (-(2 * (a + b) * |ω|)) ∧ ∫ ω, Real.exp (-(2 * (a + b) * |ω|)) = 1 / (a + b) ∧ ∫ x, lo (a + b) x ^ 2 = 1 / (2 * Real.pi * (a + b)) := by
  (have c := add_pos ha hb; have h := (par (loi c) (lom c)).2; simp only [lof c, dv2, Complex.norm_real, Real.norm_eq_abs, sq_abs] at h; have e : ∫ ω, dv (2 * (a + b)) ω = 1 / (a + b) := by rw [dv0 (by positivity)]; field_simp); refine ⟨h, e, ?_⟩; rw [h, e, one_div_mul_one_div]
example := crta_parseval 0.02 0.05 (by norm_num) (by norm_num)
/-- Številska vrednost integrala v nm⁻¹.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#crta-vrednost
besedilo: »Vstavimo: $\frac{1}{2\pi \cdot 0{,}07} = 2{,}27\,\mathrm{nm^{-1}}$.« -/
theorem crta_vrednost : |1 / (2 * Real.pi * 0.07) - 2.27| ≤ 0.005 := by
  (have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have q : 0 < 2 * Real.pi * 0.07 := by positivity); rw [abs_le]; constructor
  · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ q]; linarith
  · rw [sub_le_iff_le_add, div_le_iff₀ q]; linarith
/-! ## Primer 4 -/
/-- Trikotni sunek sile. -/
noncomputable def tr (p0 b t : ℝ) : ℝ := if |t| ≤ b then p0 * (1 - |t| / b) else 0
/-- pomozno -/ theorem trk {p0 b : ℝ} (hb : 0 < b) (t : ℝ) : (tr p0 b t : ℂ) = p0 / b * kv (fun t => (pu (b / 2) t : ℂ)) (fun t => (pu (b / 2) t : ℂ)) t := by
  (have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'); rw [prekr, tr]; split_ifs with h
  · rw [max_eq_right (by linarith)]; push_cast; field_simp
  · rw [max_eq_left (by linarith)]; simp
/-- Trikotnik kot konvolucija dveh pravokotnikov širine b.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#udarec-formula
besedilo: »trikotnik je konvolucija dveh pravokotnikov širine $b$; $\mathcal{F}\{f * g\} = FG$« -/
theorem udarec_formula (b t : ℝ) (hb : 0 < b) (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) (ω : ℝ) : kv (fun t => (pu (b / 2) t : ℂ)) (fun t => (pu (b / 2) t : ℂ)) t = (tr b b t : ℂ) ∧ FT (kv f g) ω = FT f ω * FT g ω :=
  ⟨by rw [trk hb]; have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
      rw [div_self b0, one_mul], (kvf hf hg ω).2⟩
example := udarec_formula 1 0 one_pos _ _ (eni one_pos) (eni one_pos) 0
/-- Dolžina prekrivanja in p = (p₀/b)(r * r).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#udarec-prekrivanje
besedilo: »Naj bo $r$ sunek višine $1$ na $\left[-\frac b2, \frac b2\right]$. Prekrivanje dveh takih sunkov ima dolžino $b - |t|$, zato je $p = \frac{p_0}{b}(r * r)$.« -/
theorem udarec_prekrivanje (p0 b : ℝ) (hb : 0 < b) : (∀ t, |t| ≤ b → kv (fun t => (pu (b / 2) t : ℂ)) (fun t => (pu (b / 2) t : ℂ)) t = ((b - |t| : ℝ) : ℂ)) ∧ ∀ t, (tr p0 b t : ℂ) = p0 / b * kv (fun t => (pu (b / 2) t : ℂ)) (fun t => (pu (b / 2) t : ℂ)) t := ⟨fun t h => by rw [prekr, max_eq_right (by linarith)], trk hb⟩
example := udarec_prekrivanje 2000 0.001 (by norm_num)
/-- pomozno -/ theorem trf {p0 b : ℝ} (hb : 0 < b) (ω : ℝ) : FT (fun t => (tr p0 b t : ℂ)) ω = p0 / b * FT (fun t => (pu (b / 2) t : ℂ)) ω ^ 2 := by rw [show (fun t => (tr p0 b t : ℂ)) = fun t => (p0 / b : ℂ) * kv (fun t => (pu (b / 2) t : ℂ)) (fun t => (pu (b / 2) t : ℂ)) t from funext (trk hb), ftk, (kvf (pui _) (pui _) ω).2, pow_two]
/-- pomozno -/ theorem trz {p0 b : ℝ} (hb : 0 < b) {ω : ℝ} (hω : ω ≠ 0) : FT (fun t => (tr p0 b t : ℂ)) ω = ((p0 * b * (Real.sin (ω * b / 2) ^ 2 / (ω * b / 2) ^ 2) : ℝ) : ℂ) := by
  (have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'); (have w : (ω : ℂ) ≠ 0 := by exact_mod_cast hω); rw [trf hb, puf (by positivity), ite_eq_right hω, show b / 2 * ω = ω * b / 2 by ring]; push_cast; field_simp
/-- Spekter trikotnega sunka.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#udarec-spekter
besedilo: »Spekter $r$ je $\frac{2\sin(\omega b/2)}{\omega}$, zato je $P(\omega) = \frac{p_0}{b} \cdot \frac{4\sin^2(\omega b/2)}{\omega^2}$. Z oznako $z = \frac{\omega b}{2}$ to zapišemo kot $P = p_0b\,\frac{\sin^2z}{z^2}$.« -/
theorem udarec_spekter (p0 b ω z : ℝ) (hb : 0 < b) (hω : ω ≠ 0) (hz : z = ω * b / 2) : FT (fun t => (pu (b / 2) t : ℂ)) ω = ((2 * Real.sin (ω * b / 2) / ω : ℝ) : ℂ) ∧ FT (fun t => (tr p0 b t : ℂ)) ω = ((p0 / b * (4 * Real.sin (ω * b / 2) ^ 2 / ω ^ 2) : ℝ) : ℂ) ∧ FT (fun t => (tr p0 b t : ℂ)) ω = ((p0 * b * (Real.sin z ^ 2 / z ^ 2) : ℝ) : ℂ) := by
  (have h : FT (fun t => (pu (b / 2) t : ℂ)) ω = ((2 * Real.sin (ω * b / 2) / ω : ℝ) : ℂ) := by rw [puf (by positivity), ite_eq_right hω, show b / 2 * ω = ω * b / 2 by ring]); exact ⟨h, by rw [trf hb, h]; push_cast; ring, by rw [hz]; exact trz hb hω⟩
example := udarec_spekter 2000 0.001 1 _ (by norm_num) one_ne_zero rfl
/-- Sunek sile P(0).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#udarec-sunek
besedilo: »$P(0) = p_0b$, torej $2000 \cdot 0{,}001 = 2\,\mathrm{N\,s}$. To je sunek sile, ploščina trikotnika.« -/
theorem udarec_sunek (p0 b : ℝ) (hb : 0 < b) : FT (fun t => (tr p0 b t : ℂ)) 0 = ((p0 * b : ℝ) : ℂ) ∧ ∫ t, tr p0 b t = p0 * b ∧ (2000 * 0.001 = (2 : ℝ)) := by
  (have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'); (have h : FT (fun t => (tr p0 b t : ℂ)) 0 = ((p0 * b : ℝ) : ℂ) := by rw [trf hb, puf (by positivity), ite_eq_left rfl]; push_cast; field_simp); refine ⟨h, ?_, by norm_num⟩
  rw [FT] at h; simp only [Complex.ofReal_zero, mul_zero, zero_mul, neg_zero, Complex.exp_zero, mul_one] at h; rw [integral_complex_ofReal] at h; exact_mod_cast h
example := udarec_sunek 2000 0.001 (by norm_num)
/-- Oznaka z v hertzih; za ν > 0 je P = 0 natanko pri sin z = 0.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#udarec-z
besedilo: »Upoštevaj $z = \frac{\omega b}{2} = \pi\nu b$ ter poišči prvo ničlo in vrednost pri $500\,\mathrm{Hz}$.« -/
theorem udarec_z (p0 b ν : ℝ) (hp : 0 < p0) (hb : 0 < b) (hν : 0 < ν) : 2 * Real.pi * ν * b / 2 = Real.pi * ν * b ∧ (FT (fun t => (tr p0 b t : ℂ)) (2 * Real.pi * ν) = 0 ↔ Real.sin (Real.pi * ν * b) = 0) := by
  (have p := Real.pi_pos; have e : 2 * Real.pi * ν * b / 2 = Real.pi * ν * b := by ring); refine ⟨e, ?_⟩; rw [trz hb (by positivity), e, Complex.ofReal_eq_zero, mul_eq_zero, or_iff_right (by positivity), div_eq_zero_iff, or_iff_left (by positivity), pow_eq_zero_iff two_ne_zero]
example := udarec_z 1 1 1 one_pos one_pos one_pos
/-- Prva ničla 1/b, razmerje pri 500 Hz in ničla pri dvakrat daljšem udarcu.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#udarec-odgovor
besedilo: »Ničla: $\pi\nu b = \pi$, torej $\nu = \frac1b = 1000\,\mathrm{Hz}$. Pri $500\,\mathrm{Hz}$ je $\pi\nu b = \frac\pi2$ in razmerje $\frac{4}{\pi^2} = 0{,}405$, zato je $P = 0{,}81\,\mathrm{N\,s}$. Mehkejša konica da ničlo že pri $500\,\mathrm{Hz}$: počasnejši udarec visoke frekvence vzbudi le še šibko.« -/
theorem udarec_odgovor : (∀ p0 b : ℝ, 0 < p0 → 0 < b → IsLeast {ν : ℝ | 0 < ν ∧ FT (fun t => (tr p0 b t : ℂ)) (2 * Real.pi * ν) = 0} (1 / b)) ∧ (1 / 0.001 = (1000 : ℝ)) ∧ Real.pi * 500 * 0.001 = Real.pi / 2 ∧ FT (fun t => (tr 2000 0.001 t : ℂ)) (2 * Real.pi * 500) = ((4 / Real.pi ^ 2 : ℝ) : ℂ) * FT (fun t => (tr 2000 0.001 t : ℂ)) 0 ∧ |4 / Real.pi ^ 2 - 0.405| ≤ 0.0005 ∧ |4 / Real.pi ^ 2 * 2 - 0.81| ≤ 0.005 ∧ (1 / (2 * 0.001) = (500 : ℝ)) := by
  (have p := Real.pi_pos; have p1 := Real.pi_gt_d6; have p2 := Real.pi_lt_d6; have q1 : 9.8695 ≤ Real.pi ^ 2 := by nlinarith); (have q2 : Real.pi ^ 2 ≤ 9.8697 := by nlinarith); have q : 0 < Real.pi ^ 2 := by positivity
  refine ⟨fun p0 b hp hb => ⟨⟨by positivity, (udarec_z p0 b _ hp hb (by positivity)).2.mpr (by rw [show Real.pi * (1 / b) * b = Real.pi by field_simp]; exact Real.sin_pi)⟩, ?_⟩, by norm_num, by ring, ?_, ?_, ?_, by norm_num⟩
  · rintro ν ⟨h0, h⟩
    rw [udarec_z p0 b ν hp hb h0 |>.2] at h; by_contra hc; have hc := not_le.mp hc; rw [lt_div_iff₀ hb] at hc; have := Real.sin_pos_of_pos_of_lt_pi (x := Real.pi * ν * b) (by positivity) (by nlinarith); linarith
  · rw [trz (by norm_num) (by positivity), (udarec_sunek 2000 0.001 (by norm_num)).1, show 2 * Real.pi * 500 * 0.001 / 2 = Real.pi / 2 by ring, Real.sin_pi_div_two, ← Complex.ofReal_mul]; congr 1; field_simp; norm_num
  · rw [abs_le]; constructor
    · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ q]; linarith
    · rw [sub_le_iff_le_add, div_le_iff₀ q]; linarith
  · rw [div_mul_eq_mul_div, abs_le]; constructor
    · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ q]; linarith
    · rw [sub_le_iff_le_add, div_le_iff₀ q]; linarith
example := udarec_odgovor.1 1 1 one_pos one_pos
/-! ## Pogoste napake in povzetek -/
/-- Signal f(t − 3) ima faktor e^{−3iω}; s faktorjem e^{+3iω} bi dobili spekter f(t + 3).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#napaka-zakasnitev
besedilo: »**Napačen predznak pri zakasnitvi.** Signal $f(t - 3)$ se zgodi pozneje in ima faktor $e^{-3i\omega}$. Študent vidi minus v $t - 3$ in ga »obrne«. Pravilo preveri s substitucijo $\tau = t - t_0$.« -/
theorem napaka_zakasnitev (f : ℝ → ℂ) (ω : ℝ) : FT (fun t => f (t - 3)) ω = Complex.exp (-(3 * I * ω)) * FT f ω ∧ FT (fun t => f (t + 3)) ω = Complex.exp (3 * I * ω) * FT f ω := by have a := fts f 3 ω; have b := fts f (-3) ω; simp only [sub_neg_eq_add] at b; refine ⟨by rw [a]; congr 2; push_cast; ring, by rw [b]; congr 2; push_cast; ring⟩
/-- Spekter absolutno integrabilne funkcije: integral obstaja in je omejen.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#povzetek-definicija
besedilo: »$$F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt$$« -/
theorem povzetek_definicija (f : ℝ → ℂ) (hf : Integrable f) (ω : ℝ) : FT f ω = ∫ t : ℝ, f t * Complex.exp (-(I * ω * t)) ∧ Integrable (fun t : ℝ => f t * Complex.exp (-(I * ω * t))) ∧ ‖FT f ω‖ ≤ ∫ t, ‖f t‖ := ⟨rfl, fti hf ω, ocena ω⟩
example := povzetek_definicija _ (eni one_pos) 0
/-- Konvolucija postane produkt spektrov.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#povzetek-konvolucija
besedilo: »**Konvolucija** $(f * g)(t) = \int f(\tau)g(t - \tau)\,d\tau$ postane produkt spektrov:« -/
theorem povzetek_konvolucija (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) (ω : ℝ) : (∀ t, kv f g t = ∫ τ : ℝ, f τ * g (t - τ)) ∧ FT (kv f g) ω = FT f ω * FT g ω := ⟨fun _ => rfl, (kvf hf hg ω).2⟩
example := povzetek_konvolucija _ _ (eni one_pos) (eni one_pos) 0
/-- Kot enakost funkcij.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#povzetek-produkt
besedilo: »$$\mathcal{F}\{f * g\} = F \cdot G$$« -/
theorem povzetek_produkt (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) : FT (kv f g) = FT f * FT g := funext fun ω => (kvf hf hg ω).2
example := povzetek_produkt _ _ (eni one_pos) (eni one_pos)
/-- Parsevalova enakost za f ∈ L¹ ∩ L².
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#povzetek-parseval
besedilo: »$$\int|f|^2\,dt = \frac{1}{2\pi}\int|F|^2\,d\omega$$« -/
theorem povzetek_parseval (f : ℝ → ℂ) (hf : Integrable f) (h2 : MemLp f 2) : ∫ t, ‖f t‖ ^ 2 = 1 / (2 * Real.pi) * ∫ ω, ‖FT f ω‖ ^ 2 := (par hf h2).2
example := povzetek_parseval _ (dvi one_pos) (dvm one_pos)
/-- Definicija, pogoj in ocena.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#izpit-ocena
besedilo: »definicijo transformiranke, pogoj $f \in L^1$ in dokaz ocene $|F(\omega)| \le \int|f|\,dt$,« -/
theorem izpit_ocena (f : ℝ → ℂ) (hf : Integrable f) (ω : ℝ) : Integrable (fun t : ℝ => f t * Complex.exp (-(I * ω * t))) ∧ ‖FT f ω‖ ≤ ∫ t : ℝ, ‖f t * Complex.exp (-(I * ω * t))‖ ∧ ∫ t : ℝ, ‖f t * Complex.exp (-(I * ω * t))‖ = ∫ t, ‖f t‖ := ⟨fti hf ω, norm_integral_le_integral_norm _, (dokaz_ocene f hf ω).2.1⟩
example := izpit_ocena _ (eni one_pos) 0
/-- Trije spektri.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#izpit-spektri
besedilo: »izpeljavo spektrov pravokotnega sunka, $e^{-at}$ ($t \ge 0$) in $e^{-a|t|}$,« -/
theorem izpit_spektri (a ω : ℝ) (ha : 0 < a) (hω : ω ≠ 0) : FT (fun t => (pu a t : ℂ)) ω = ((2 * Real.sin (a * ω) / ω : ℝ) : ℂ) ∧ FT (fun t => (en a t : ℂ)) ω = 1 / (a + I * ω) ∧ FT (fun t => (dv a t : ℂ)) ω = ((2 * a / (a ^ 2 + ω ^ 2) : ℝ) : ℂ) := ⟨by rw [puf ha.le, ite_eq_right hω], enf ha ω, (dvf ha ω).2⟩
example := izpit_spektri 1 1 one_pos one_ne_zero
/-! ## Naloga 1: gladka pot -/
/-- Dopustna pot y z odvodom y′ zunaj števne množice: y, y′ sta absolutno integrabilni in imata končno energijo. -/
def Dop (y y' : ℝ → ℝ) : Prop := (∃ S : Set ℝ, S.Countable ∧ ∀ t ∉ S, HasDerivAt y (y' t) t) ∧ Continuous y ∧ (Integrable (fun t => (y t : ℂ)) ∧ Integrable fun t => (y' t : ℂ)) ∧ MemLp (fun t => (y t : ℂ)) 2 ∧ MemLp (fun t => (y' t : ℂ)) 2
/-- Cena J pri λ = 4 in želeni poti e^{−|t|}. -/
noncomputable def Jc (y y' : ℝ → ℝ) : ℝ := ∫ t, ((y t - dv 1 t) ^ 2 + 4 * y' t ^ 2)
/-- Optimalna pot in njen odvod. -/
noncomputable def ys (t : ℝ) : ℝ := 2 / 3 * dv (1 / 2) t - 1 / 3 * dv 1 t
/-- Odvod optimalne poti. -/
noncomputable def yo (t : ℝ) : ℝ := 2 / 3 * do_ (1 / 2) t - 1 / 3 * do_ 1 t
/-- Spektra kot realni funkciji. -/
noncomputable def Xs (ω : ℝ) : ℝ := 2 / (1 + ω ^ 2)
/-- Optimalni spekter. -/
noncomputable def Ys (ω : ℝ) : ℝ := Xs ω / (1 + 4 * ω ^ 2)
/-- pomozno -/ theorem hp : (0 : ℝ) < 1 / 2 := by norm_num
/-- pomozno -/ theorem xsf (ω : ℝ) : FT (fun t => (dv 1 t : ℂ)) ω = (Xs ω : ℂ) := by rw [(dvf one_pos ω).2, Xs, mul_one, one_pow]
/-- pomozno -/ theorem yse : (fun t => (ys t : ℂ)) = fun t => (2 / 3 : ℂ) * (dv (1 / 2) t : ℂ) + (-1 / 3 : ℂ) * (dv 1 t : ℂ) := funext fun t => by rw [ys]; push_cast; ring
/-- pomozno -/ theorem ysi : Integrable fun t => (ys t : ℂ) := by rw [yse]; exact ((dvi hp).const_mul _).add ((dvi one_pos).const_mul _)
/-- pomozno -/ theorem ysf (ω : ℝ) : FT (fun t => (ys t : ℂ)) ω = (Ys ω : ℂ) := by
  (rw [yse, fta (dvi hp) (dvi one_pos), (dvf hp ω).2, (dvf one_pos ω).2, Ys, Xs]; have h1 : (1 + ω ^ 2) ≠ 0 := by positivity); (have h2 : (1 + 4 * ω ^ 2) ≠ 0 := by positivity); have h3 : ((1 / 2) ^ 2 + ω ^ 2) ≠ 0 := by positivity
  (have : 2 / 3 * (2 * (1 / 2) / ((1 / 2) ^ 2 + ω ^ 2)) + -1 / 3 * (2 * 1 / (1 ^ 2 + ω ^ 2)) = 2 / (1 + ω ^ 2) / (1 + 4 * ω ^ 2) := by rw [show ((1 / 2) ^ 2 + ω ^ 2 : ℝ) = (1 + 4 * ω ^ 2) / 4 by ring, one_pow]; field_simp; ring); rw [← this]; push_cast; ring
/-- pomozno -/ theorem ysm : MemLp (fun t => (ys t : ℂ)) 2 := by rw [yse]; exact ((dvm hp).const_mul _).add ((dvm one_pos).const_mul _)
/-- Dopolnitev do kvadrata.
pomozno -/
theorem kvd (Y : ℂ) (X l : ℝ) (hl : 0 ≤ l) : ‖Y - X‖ ^ 2 + l * ‖Y‖ ^ 2 = (1 + l) * ‖Y - ((X / (1 + l) : ℝ) : ℂ)‖ ^ 2 + l / (1 + l) * X ^ 2 := by (have h : 1 + l ≠ 0 := by positivity); simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im]; field_simp; ring
/-- Pri fiksnem ω je integrand najmanjši natanko pri Y = X/(1 + λω²).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#pot-minimum
besedilo: »Drugi člen od $Y$ ni odvisen, prvi je nenegativen. Najmanjša vrednost nastopi natanko tedaj, ko je prvi člen povsod $0$, torej pri $Y = \frac{X}{1 + \lambda\omega^2}$.« -/
theorem pot_minimum (l ω X : ℝ) (hl : 0 ≤ l) (Y : ℂ) : ‖Y - X‖ ^ 2 + l * ω ^ 2 * ‖Y‖ ^ 2 = (1 + l * ω ^ 2) * ‖Y - ((X / (1 + l * ω ^ 2) : ℝ) : ℂ)‖ ^ 2 + l * ω ^ 2 / (1 + l * ω ^ 2) * X ^ 2 ∧ l * ω ^ 2 / (1 + l * ω ^ 2) * X ^ 2 ≤ ‖Y - X‖ ^ 2 + l * ω ^ 2 * ‖Y‖ ^ 2 ∧
    (‖Y - X‖ ^ 2 + l * ω ^ 2 * ‖Y‖ ^ 2 = l * ω ^ 2 / (1 + l * ω ^ 2) * X ^ 2 ↔ Y = ((X / (1 + l * ω ^ 2) : ℝ) : ℂ)) := by
  have h := kvd Y X (l * ω ^ 2) (by positivity); (have q : 0 < 1 + l * ω ^ 2 := by positivity); refine ⟨h, by rw [h]; exact le_add_of_nonneg_left (by positivity), ?_⟩; rw [h, add_eq_right, mul_eq_zero, or_iff_right q.ne', pow_eq_zero_iff two_ne_zero, norm_eq_zero, sub_eq_zero]
example := pot_minimum 4 1 1 (by norm_num) 0
/-- Spektra želene in optimalne poti.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#pot-spektra
besedilo: »(b) $X = \frac{2}{1 + \omega^2}$, zato je $Y = \frac{2}{(1 + \omega^2)(1 + 4\omega^2)}$.« -/
theorem pot_spektra (ω : ℝ) : FT (fun t => (dv 1 t : ℂ)) ω = ((2 / (1 + ω ^ 2) : ℝ) : ℂ) ∧ 2 / (1 + ω ^ 2) / (1 + 4 * ω ^ 2) = 2 / ((1 + ω ^ 2) * (1 + 4 * ω ^ 2)) := ⟨xsf ω, div_div _ _ _⟩
/-- Inverza po enoličnosti (tu: spektra navedenih funkcij).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#pot-inverza
besedilo: »Inverza: $\frac{2}{1 + \omega^2}$ pripada $e^{-|t|}$. Iz para z $a = \frac12$, ki je $\frac{1}{1/4 + \omega^2} = \frac{4}{1 + 4\omega^2}$, sledi, da $\frac{1}{1 + 4\omega^2}$ pripada $\frac14e^{-|t|/2}$.« -/
theorem pot_inverza (ω : ℝ) : FT (fun t => (dv 1 t : ℂ)) ω = ((2 / (1 + ω ^ 2) : ℝ) : ℂ) ∧ FT (fun t => (dv (1 / 2) t : ℂ)) ω = ((1 / (1 / 4 + ω ^ 2) : ℝ) : ℂ) ∧ 1 / (1 / 4 + ω ^ 2) = 4 / (1 + 4 * ω ^ 2) ∧ FT (fun t => (1 / 4 : ℂ) * (dv (1 / 2) t : ℂ)) ω = ((1 / (1 + 4 * ω ^ 2) : ℝ) : ℂ) := by
  (have h2 : (1 + 4 * ω ^ 2) ≠ 0 := by positivity); (have h3 : (1 / 4 + ω ^ 2) ≠ 0 := by positivity); (have e : 1 / (1 / 4 + ω ^ 2) = 4 / (1 + 4 * ω ^ 2) := by rw [show (1 / 4 + ω ^ 2 : ℝ) = (1 + 4 * ω ^ 2) / 4 by ring, one_div_div]); have h : FT (fun t => (dv (1 / 2) t : ℂ)) ω = ((1 / (1 / 4 + ω ^ 2) : ℝ) : ℂ) := by rw [(dvf hp ω).2]; congr 1; norm_num
  exact ⟨xsf ω, h, e, by rw [ftk, h, e]; push_cast; ring⟩
/-- pomozno -/ theorem dvr (a : ℝ) : Continuous (dv a) := by unfold dv; fun_prop
/-- Optimalna pot kot inverz optimalnega spektra (edina zvezna funkcija iz L¹ s tem spektrom).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#pot-optimalna
besedilo: »Koeficient pri $e^{-|t|/2}$ je $2 \cdot \frac43 \cdot \frac14 = \frac23$, zato je $y(t) = \frac23e^{-|t|/2} - \frac13e^{-|t|}$.« -/
theorem pot_optimalna : (2 * (4 / 3) * (1 / 4) = (2 / 3 : ℝ)) ∧ (∀ t, ys t = 2 / 3 * Real.exp (-(1 / 2 * |t|)) - 1 / 3 * Real.exp (-(1 * |t|))) ∧ (∀ ω, FT (fun t => (ys t : ℂ)) ω = ((2 / ((1 + ω ^ 2) * (1 + 4 * ω ^ 2)) : ℝ) : ℂ)) ∧ ∀ y : ℝ → ℂ, Continuous y → Integrable y → (∀ ω, FT y ω = ((2 / ((1 + ω ^ 2) * (1 + 4 * ω ^ 2)) : ℝ) : ℂ)) → y = fun t => (ys t : ℂ) := by
  (have h : ∀ ω, FT (fun t => (ys t : ℂ)) ω = ((2 / ((1 + ω ^ 2) * (1 + 4 * ω ^ 2)) : ℝ) : ℂ) := fun ω => by rw [ysf, Ys, Xs, div_div]); exact ⟨by norm_num, fun _ => rfl, h, fun y hc hi hy => eno hc (by have := dvr 1; have := dvr (1 / 2); unfold ys; fun_prop) hi ysi fun ω => by rw [hy, h]⟩
example := pot_optimalna.2.2.2 (fun t => (ys t : ℂ)) (Complex.continuous_ofReal.comp (by have := dvr 1; have := dvr (1 / 2); unfold ys; fun_prop)) ysi pot_optimalna.2.2.1
/-- Preizkus v 0 in ploščini.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#pot-preizkus
besedilo: »Preizkus: $y(0) = \frac23 - \frac13 = \frac13$. Ploščini sta enaki, kot zahteva $Y(0) = X(0)$: $2\left(\frac43 - \frac13\right) = 2$.« -/
theorem pot_preizkus : ys 0 = 2 / 3 - 1 / 3 ∧ (2 / 3 - 1 / 3 = (1 / 3 : ℝ)) ∧ Ys 0 = Xs 0 ∧ ∫ t, ys t = ∫ t, dv 1 t ∧ ∫ t, ys t = 2 * (4 / 3 - 1 / 3) ∧ (2 * (4 / 3 - 1 / 3) = (2 : ℝ)) := by
  (have i1 : Integrable (dv (1 / 2)) := by simpa using (dvi hp).re); have i2 : Integrable (dv 1) := by simpa using (dvi one_pos).re
  (have a : ∫ t, ys t = 2 := by unfold ys; rw [integral_sub (i1.const_mul _) (i2.const_mul _), integral_const_mul, integral_const_mul, dv0 hp, dv0 one_pos]; norm_num); refine ⟨by simp [ys, dv], by norm_num, by simp [Ys], by rw [a, dv0 one_pos]; norm_num, by rw [a]; norm_num, by norm_num⟩
/-- pomozno -/ theorem xx : ∫ t, dv 1 t * dv 1 t = 1 ∧ ∫ t, dv 1 t * ys t = 5 / 9 := by
  (have m : ∀ a b t, dv a t * dv b t = dv (a + b) t := fun a b t => by rw [dv, dv, dv, ← Real.exp_add]; congr 1; ring); (have i : ∀ {a : ℝ}, 0 < a → Integrable (dv a) := fun ha => by simpa using (dvi ha).re); constructor
  · simp only [m]; rw [dv0 (by norm_num)]; norm_num
  · (have : ∀ t, dv 1 t * ys t = 2 / 3 * dv (1 + 1 / 2) t - 1 / 3 * dv (1 + 1) t := fun t => by rw [← m, ← m, ys]; ring); simp only [this]; rw [integral_sub ((i (by norm_num)).const_mul _) ((i (by norm_num)).const_mul _), integral_const_mul, integral_const_mul, dv0 (by norm_num), dv0 (by norm_num)]; norm_num
/-- pomozno -/ theorem xp : (Integrable fun ω => Xs ω * (Xs ω - Ys ω)) ∧ ∫ t, dv 1 t * (dv 1 t - ys t) = 1 / (2 * Real.pi) * ∫ ω, Xs ω * (Xs ω - Ys ω) := by
  (have e : (fun t => ((dv 1 t - ys t : ℝ) : ℂ)) = fun t => (1 : ℂ) * (dv 1 t : ℂ) + (-1 : ℂ) * (ys t : ℂ) := funext fun t => by push_cast; ring); have i : Integrable fun t => ((dv 1 t - ys t : ℝ) : ℂ) := by rw [e]; exact ((dvi one_pos).const_mul _).add (ysi.const_mul _)
  (have m : MemLp (fun t => ((dv 1 t - ys t : ℝ) : ℂ)) 2 := by rw [e]; exact ((dvm one_pos).const_mul _).add (ysm.const_mul _)); have f : ∀ ω, FT (fun t => ((dv 1 t - ys t : ℝ) : ℂ)) ω = ((Xs ω - Ys ω : ℝ) : ℂ) := fun ω => by rw [e, fta (dvi one_pos) ysi, xsf, ysf]; push_cast; ring
  obtain ⟨h1, h2⟩ := pl (dvi one_pos) (dvm one_pos) i m; simp only [f, xsf, Complex.conj_ofReal, ← Complex.ofReal_mul] at h1 h2; rw [integral_complex_ofReal, integral_complex_ofReal] at h2; exact ⟨h1.re.congr (.of_forall fun ω => Complex.ofReal_re _), by exact_mod_cast h2⟩
/-- pomozno -/ theorem x49 : ∫ t, dv 1 t * (dv 1 t - ys t) = 4 / 9 := by (have i : ∀ {f : ℝ → ℝ}, MemLp (fun t => (f t : ℂ)) 2 → Integrable fun t => dv 1 t * f t := fun hf => by have := (dvm one_pos).integrable_mul hf; exact this.re.congr (.of_forall fun t => by simp)); simp only [mul_sub]; rw [integral_sub (i (dvm one_pos)) (i ysm), xx.1, xx.2]; norm_num
/-- Cena izražena s spektrom.
pomozno -/
theorem jpar {y y' : ℝ → ℝ} (h : Dop y y') : (Integrable fun ω => (1 + 4 * ω ^ 2) * ‖FT (fun t => (y t : ℂ)) ω - (Ys ω : ℂ)‖ ^ 2) ∧ Jc y y' = 1 / (2 * Real.pi) * (∫ ω, (‖FT (fun t => (y t : ℂ)) ω - (Xs ω : ℂ)‖ ^ 2 + 4 * ω ^ 2 * ‖FT (fun t => (y t : ℂ)) ω‖ ^ 2)) ∧ Jc y y' = 1 / (2 * Real.pi) * (∫ ω, (1 + 4 * ω ^ 2) * ‖FT (fun t => (y t : ℂ)) ω - (Ys ω : ℂ)‖ ^ 2) + 4 / 9 := by
  (obtain ⟨⟨S, hS, hd⟩, hc, ⟨i1, i2⟩, m1, m2⟩ := h; have e : (fun t => ((y t - dv 1 t : ℝ) : ℂ)) = fun t => (1 : ℂ) * (y t : ℂ) + (-1 : ℂ) * (dv 1 t : ℂ) := funext fun t => by push_cast; ring); have i : Integrable fun t => ((y t - dv 1 t : ℝ) : ℂ) := by rw [e]; exact (i1.const_mul _).add ((dvi one_pos).const_mul _)
  (have m : MemLp (fun t => ((y t - dv 1 t : ℝ) : ℂ)) 2 := by rw [e]; exact (m1.const_mul _).add ((dvm one_pos).const_mul _)); have f : ∀ ω, FT (fun t => ((y t - dv 1 t : ℝ) : ℂ)) ω = FT (fun t => (y t : ℂ)) ω - (Xs ω : ℂ) := fun ω => by rw [e, fta i1 (dvi one_pos), xsf]; ring
  have g : ∀ ω, ‖FT (fun t => (y' t : ℂ)) ω‖ ^ 2 = ω ^ 2 * ‖FT (fun t => (y t : ℂ)) ω‖ ^ 2 := fun ω => by rw [fto hS (by fun_prop) (fun t ht => (hd t ht).ofReal_comp) i1 i2, norm_mul, norm_mul, Complex.norm_I, one_mul, mul_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs]
  obtain ⟨a1, a2⟩ := par i m; obtain ⟨b1, b2⟩ := par i2 m2; simp only [f] at a1 a2; simp only [g] at b1 b2; have n : ∀ x : ℝ, ‖(x : ℂ)‖ ^ 2 = x ^ 2 := fun x => by rw [Complex.norm_real, Real.norm_eq_abs, sq_abs]
  have j1 := (memLp_two_iff_integrable_sq_norm i.aestronglyMeasurable).mp m; have j2 := (memLp_two_iff_integrable_sq_norm i2.aestronglyMeasurable).mp m2; simp only [n] at a2 b2 j1 j2; have b3 : Integrable fun ω => 4 * ω ^ 2 * ‖FT (fun t => (y t : ℂ)) ω‖ ^ 2 := (b1.const_mul 4).congr (.of_forall fun ω => by beta_reduce; ring)
  have J : Jc y y' = 1 / (2 * Real.pi) * (∫ ω, (‖FT (fun t => (y t : ℂ)) ω - (Xs ω : ℂ)‖ ^ 2 + 4 * ω ^ 2 * ‖FT (fun t => (y t : ℂ)) ω‖ ^ 2)) := by rw [Jc, integral_add j1 (j2.const_mul 4), integral_const_mul, a2, b2, integral_add a1 b3]; simp only [mul_assoc (4 : ℝ)]; rw [integral_const_mul]; ring
  have D : ∀ ω, ‖FT (fun t => (y t : ℂ)) ω - (Xs ω : ℂ)‖ ^ 2 + 4 * ω ^ 2 * ‖FT (fun t => (y t : ℂ)) ω‖ ^ 2 = (1 + 4 * ω ^ 2) * ‖FT (fun t => (y t : ℂ)) ω - (Ys ω : ℂ)‖ ^ 2 + Xs ω * (Xs ω - Ys ω) := fun ω => by rw [kvd _ (Xs ω) (4 * ω ^ 2) (by positivity), ← Ys]; congr 1; (have : 1 + 4 * ω ^ 2 ≠ 0 := by positivity); rw [Ys]; field_simp; ring
  (have E : Integrable fun ω => (1 + 4 * ω ^ 2) * ‖FT (fun t => (y t : ℂ)) ω - (Ys ω : ℂ)‖ ^ 2 := ((a1.add b3).sub xp.1).congr (.of_forall fun ω => by have := D ω; simp only [Pi.add_apply, Pi.sub_apply]; linarith)); refine ⟨E, J, ?_⟩; rw [J]; simp only [D]; rw [integral_add E xp.1, mul_add, ← xp.2, x49]
/-- Zapis najmanjše vrednosti s spektroma in v času.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#pot-najmanjsa
besedilo: »(c) Najmanjša vrednost je $J_{\min} = \frac{1}{2\pi}\int X\left(X - Y\right)d\omega$, saj je $\frac{\lambda\omega^2}{1 + \lambda\omega^2}X = X - Y$. Ker sta $X$ in $Y$ realni, je to v času $\int x(x - y)\,dt$.« -/
theorem pot_najmanjsa : (∀ ω, 4 * ω ^ 2 / (1 + 4 * ω ^ 2) * Xs ω = Xs ω - Ys ω) ∧ 1 / (2 * Real.pi) * ∫ ω, Xs ω * (Xs ω - Ys ω) = ∫ t, dv 1 t * (dv 1 t - ys t) := by refine ⟨fun ω => ?_, xp.2.symm⟩; (have : 1 + 4 * ω ^ 2 ≠ 0 := by positivity); rw [Ys]; field_simp; ring
/-- pomozno -/ theorem dyo : Dop ys yo ∧ (∀ t, HasDerivAt ys (yo t) t) ∧ Continuous yo := by
  (have cy : Continuous ys := by have := dvr 1; have := dvr (1 / 2); unfold ys; fun_prop); have r : ∀ (a t : ℝ), t ≠ 0 → HasDerivAt (dv a) (do_ a t) t := fun a t ht => by have := (Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (dod a t ht)); simpa [Function.comp_def] using this
  have dy : ∀ t, t ≠ 0 → HasDerivAt ys (yo t) t := fun t ht => ((r (1 / 2) t ht).const_mul _).sub ((r 1 t ht).const_mul _)
  have co : Continuous yo := by
    (have : yo = fun t => if 0 ≤ t then -(1 / 3) * Real.exp (-(1 / 2 * |t|)) + 1 / 3 * Real.exp (-(1 * |t|)) else 1 / 3 * Real.exp (-(1 / 2 * |t|)) - 1 / 3 * Real.exp (-(1 * |t|)) := by funext t; rw [yo, do_, do_]; split_ifs <;> ring); rw [this]; exact Continuous.if_le (by fun_prop) (by fun_prop) continuous_const continuous_id fun t ht => by simp [← ht]
  have ty : (fun t => (yo t : ℂ)) = fun t => (2 / 3 : ℂ) * (do_ (1 / 2) t : ℂ) + (-1 / 3 : ℂ) * (do_ 1 t : ℂ) := funext fun t => by rw [yo]; push_cast; ring
  have mo : ∀ {a : ℝ}, 0 < a → MemLp (fun t => (do_ a t : ℂ)) 2 := fun {a} ha => mL (M := a) (doi ha) fun t => by
    have : Real.exp (-(a * |t|)) ≤ 1 := Real.exp_le_one_iff.mpr (by have := mul_nonneg ha.le (abs_nonneg t); linarith); rw [Complex.norm_real, do_]; split_ifs
    · rw [norm_mul, norm_neg, Real.norm_of_nonneg ha.le, Real.norm_of_nonneg (Real.exp_pos _).le]; exact mul_le_of_le_one_right ha.le this
    · rw [norm_mul, Real.norm_of_nonneg ha.le, Real.norm_of_nonneg (Real.exp_pos _).le]; exact mul_le_of_le_one_right ha.le this
  refine ⟨⟨⟨{0}, countable_singleton 0, fun t ht => dy t ht⟩, cy, ⟨ysi, by rw [ty]; exact ((doi hp).const_mul _).add ((doi one_pos).const_mul _)⟩, ysm, by rw [ty]; exact ((mo hp).const_mul _).add ((mo one_pos).const_mul _)⟩, fun t => ?_, co⟩; rcases eq_or_ne t 0 with rfl | h
  · exact hasDerivAt_of_hasDerivAt_of_ne (fun t ht => dy t ht) cy.continuousAt co.continuousAt
  · exact dy t h
/-- pomozno -/ theorem jys : Jc ys yo = 4 / 9 := by rw [(jpar dyo.1).2.2]; simp [ysf]
/-- Račun najmanjše vrednosti.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#pot-vrednost
besedilo: »Prvi del je $\int x^2\,dt = 1$. Drugi je $\int xy\,dt$, zaradi sodosti dvakratnik integrala od $0$ do $\infty$. Tam je $xy = \frac23e^{-3t/2} - \frac13e^{-2t}$, zato dobimo $2\left(\frac49 - \frac16\right) = \frac59$. Torej $J_{\min} = 1 - \frac59 = \frac49$.« -/
theorem pot_vrednost : ∫ t, dv 1 t ^ 2 = 1 ∧ (∀ t, 0 ≤ t → dv 1 t * ys t = 2 / 3 * Real.exp (-(3 * t / 2)) - 1 / 3 * Real.exp (-(2 * t))) ∧ ∫ t, dv 1 t * ys t = 2 * (4 / 9 - 1 / 6) ∧ (2 * (4 / 9 - 1 / 6) = (5 / 9 : ℝ)) ∧ (1 - 5 / 9 = (4 / 9 : ℝ)) ∧ Jc ys yo = 1 - 5 / 9 := by
  refine ⟨by simp only [pow_two]; exact xx.1, fun t ht => ?_, by rw [xx.2]; norm_num, by norm_num, by norm_num, by rw [jys]; norm_num⟩; rw [ys, dv, dv, abs_of_nonneg ht, mul_sub, mul_left_comm, ← Real.exp_add, mul_left_comm, ← Real.exp_add]; congr 3 <;> ring_nf
example := pot_vrednost.2.1 1 zero_le_one
/-- Ceni poti y = x in y = 0.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#pot-primerjava
besedilo: »Primerjava: za $y = x$ je $J = 4\int x'^2\,dt = 4$, za $y = 0$ je $J = \int x^2\,dt = 1$.« -/
theorem pot_primerjava : Jc (dv 1) (do_ 1) = 4 * ∫ t, do_ 1 t ^ 2 ∧ 4 * ∫ t, do_ 1 t ^ 2 = 4 ∧ Jc (fun _ => 0) (fun _ => 0) = ∫ t, dv 1 t ^ 2 ∧ ∫ t, dv 1 t ^ 2 = 1 := by
  (have h : ∀ t, do_ 1 t ^ 2 = dv 1 t * dv 1 t := fun t => by rw [do_, dv]; split_ifs <;> ring); refine ⟨by rw [Jc, ← integral_const_mul]; exact integral_congr_ae (.of_forall fun t => by beta_reduce; ring), by simp only [h]; rw [xx.1]; norm_num, ?_, pot_vrednost.1⟩; rw [Jc]; exact integral_congr_ae (.of_forall fun t => by beta_reduce; ring)
/-- Optimalna pot med vsemi dopustnimi je ena sama, njena cena je 4/9, odvod je povsod zvezen, faktor filtra je 1/(1 + 4ω²).
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#pot-odgovor
besedilo: »Odgovor: optimalna pot je $y = \frac23e^{-|t|/2} - \frac13e^{-|t|}$ s ceno $\frac49$. Oster vrh želene poti nadomesti nižji in zaobljen; odvod $y$ je v $0$ zvezen. Glajenje je nizkoprepustni filter $\frac{1}{1 + \lambda\omega^2}$.« -/
theorem pot_odgovor : (Dop ys yo ∧ Jc ys yo = 4 / 9) ∧ (∀ y y' : ℝ → ℝ, Dop y y' → 4 / 9 ≤ Jc y y' ∧ (Jc y y' = 4 / 9 → y = ys)) ∧ ((∀ t, HasDerivAt ys (yo t) t) ∧ Continuous yo) ∧ ∀ ω, FT (fun t => (ys t : ℂ)) ω = 1 / (1 + 4 * ω ^ 2) * FT (fun t => (dv 1 t : ℂ)) ω := by
  have p := Real.pi_pos; refine ⟨⟨dyo.1, jys⟩, fun y y' h => ?_, dyo.2, fun ω => by rw [ysf, xsf, Ys]; push_cast; ring⟩; obtain ⟨E, -, J⟩ := jpar h; have n0 : ∀ ω, 0 ≤ (1 + 4 * ω ^ 2) * ‖FT (fun t => (y t : ℂ)) ω - (Ys ω : ℂ)‖ ^ 2 := fun ω => by positivity
  have I0 := integral_nonneg_of_ae (μ := volume) (.of_forall n0); refine ⟨by rw [J]; exact le_add_of_nonneg_left (by positivity), fun e => ?_⟩; rw [J, add_eq_right, mul_eq_zero, or_iff_right (by positivity), integral_eq_zero_iff_of_nonneg n0 E] at e
  obtain ⟨-, hc, ⟨i1, -⟩, -⟩ := h; have k : FT (fun t => (y t : ℂ)) = FT fun t => (ys t : ℂ) := by
    refine Continuous.ae_eq_iff_eq volume (osnovne_lastnosti _ i1).2.1 (osnovne_lastnosti _ ysi).2.1 |>.mp ?_; filter_upwards [e] with ω hω; (have q : 1 + 4 * ω ^ 2 ≠ 0 := by positivity); simp only [Pi.zero_apply, mul_eq_zero, q, false_or, pow_eq_zero_iff two_ne_zero, norm_eq_zero, sub_eq_zero] at hω; rw [hω, ysf]
  have := eno (by fun_prop) (Complex.continuous_ofReal.comp dyo.1.2.1) i1 ysi (congrFun k); exact funext fun t => Complex.ofReal_injective (congrFun this t)
example := (pot_odgovor.2.1 ys yo dyo.1).1
/-! ## Naloga 2: konvolucija -/
/-- Izrek o konvoluciji pri vsakem ω.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#odmev-izrek
besedilo: »(a) Izrek: če sta $f, g \in L^1$, potem je $f * g \in L^1$ in $\mathcal{F}\{f * g\}(\omega) = F(\omega)G(\omega)$ za vsak $\omega$.« -/
theorem odmev_izrek (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) : Integrable (kv f g) ∧ ∀ ω, FT (kv f g) ω = FT f ω * FT g ω := izrek_konvolucija f g hf hg
example := odmev_izrek _ _ (pui 1) (eni one_pos)
/-- Notranji integral s substitucijo s = t − τ.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#odmev-notranji
besedilo: »Po zamenjavi je notranji integral $\int g(t - \tau)e^{-i\omega t}\,dt$. S substitucijo $s = t - \tau$ je enak $e^{-i\omega\tau}G(\omega)$.« -/
theorem odmev_notranji (g : ℝ → ℂ) (ω τ : ℝ) : ∫ t : ℝ, g (t - τ) * Complex.exp (-(I * ω * t)) = ∫ s : ℝ, g s * Complex.exp (-(I * ω * ((s + τ : ℝ) : ℂ))) ∧ ∫ t : ℝ, g (t - τ) * Complex.exp (-(I * ω * t)) = Complex.exp (-(I * ω * τ)) * FT g ω := by
  refine ⟨?_, fts g τ ω⟩; rw [← integral_sub_right_eq_self (fun s : ℝ => g s * Complex.exp (-(I * ω * ((s + τ : ℝ) : ℂ)))) τ]; simp
/-- Komutativnost konvolucije zveznih omejenih funkcij iz L¹ prek enoličnosti.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#odmev-komutativnost
besedilo: »(b) Množenje števil je komutativno: $FG = GF$. Konvoluciji $f * g$ in $g * f$ imata zato isti spekter. Pri zveznih omejenih $f, g \in L^1$ sta obe konvoluciji zvezni, zato sta po enoličnosti enaki v vsaki točki.« -/
theorem odmev_komutativnost (f g : ℝ → ℂ) (M : ℝ) (hc : Continuous f) (kc : Continuous g) (hf : Integrable f) (hg : Integrable g) (hM : ∀ t, ‖f t‖ ≤ M) (kM : ∀ t, ‖g t‖ ≤ M) : (∀ ω, FT (kv f g) ω = FT (kv g f) ω) ∧ Continuous (kv f g) ∧ Continuous (kv g f) ∧ kv f g = kv g f := by
  have c1 : Continuous (kv f g) := BddAbove.continuous_convolution_right_of_integrable (ContinuousLinearMap.mul ℂ ℂ) ⟨M, by rintro _ ⟨t, rfl⟩; exact kM t⟩ hf kc; have c2 : Continuous (kv g f) := BddAbove.continuous_convolution_right_of_integrable (ContinuousLinearMap.mul ℂ ℂ) ⟨M, by rintro _ ⟨t, rfl⟩; exact hM t⟩ hg hc
  (have e : ∀ ω, FT (kv f g) ω = FT (kv g f) ω := fun ω => by rw [(kvf hf hg ω).2, (kvf hg hf ω).2, mul_comm]); exact ⟨e, c1, c2, eno c1 c2 (kvf hf hg 0).1 (kvf hg hf 0).1 e⟩
/-- pomozno -/ theorem dvo {a : ℝ} (ha : 0 < a) (t : ℝ) : ‖(dv a t : ℂ)‖ ≤ 1 := by rw [Complex.norm_real, dv, Real.norm_of_nonneg (Real.exp_pos _).le]; exact Real.exp_le_one_iff.mpr (by have := mul_nonneg ha.le (abs_nonneg t); linarith)
example := odmev_komutativnost _ _ 1 (dvc 1) (dvc 2) (dvi one_pos) (dvi two_pos) (dvo one_pos) (dvo two_pos)
/-- Frekvenca, ki je v posnetku ni, je tudi v odmevu ni.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#odmev-frekvenca
besedilo: »(c) Če je $F(\omega_1) = 0$, je tudi $F(\omega_1)G(\omega_1) = 0$, ne glede na $G$.« -/
theorem odmev_frekvenca (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) (ω1 : ℝ) (h : FT f ω1 = 0) : FT f ω1 * FT g ω1 = 0 ∧ FT (kv f g) ω1 = 0 := ⟨by rw [h, zero_mul], by rw [(kvf hf hg ω1).2, h, zero_mul]⟩
example := odmev_frekvenca _ _ (pui 1) (eni one_pos) Real.pi (by rw [puf zero_le_one, ite_eq_right Real.pi_ne_zero, one_mul, Real.sin_pi]; simp)
/-! ## Naloga 3: Gaussov profil -/
/-- Gaussov profil. -/
noncomputable def gs (σ x : ℝ) : ℝ := 1 / (σ * √(2 * Real.pi)) * Real.exp (-(x ^ 2) / (2 * σ ^ 2))
/-- pomozno -/ theorem gse (σ : ℝ) : (gs σ) = fun x => 1 / (σ * √(2 * Real.pi)) * Real.exp (-(1 / (2 * σ ^ 2)) * x ^ 2) := funext fun x => by rw [gs]; congr 2; ring
/-- pomozno -/ theorem gsi {σ : ℝ} (hσ : 0 < σ) : Integrable (fun x => (gs σ x : ℂ)) ∧ Integrable (fun x : ℝ => (x : ℂ) * (gs σ x : ℂ)) := by
  (have b : 0 < 1 / (2 * σ ^ 2) := by positivity); constructor
  · rw [gse]; exact ((integrable_exp_neg_mul_sq b).const_mul _).ofReal
  · refine (((integrable_mul_exp_neg_mul_sq b).const_mul (1 / (σ * √(2 * Real.pi)))).ofReal (𝕜 := ℂ)).congr (.of_forall fun x => ?_); rw [gse]; beta_reduce; rw [← Complex.ofReal_mul]; simp only [Complex.coe_algebraMap]; push_cast; ring
/-- pomozno -/ theorem gs1 {σ : ℝ} (hσ : 0 < σ) : ∫ x, gs σ x = 1 := by have p := Real.pi_pos; rw [gse, integral_const_mul, integral_gaussian, show Real.pi / (1 / (2 * σ ^ 2)) = σ ^ 2 * (2 * Real.pi) by field_simp, Real.sqrt_mul (sq_nonneg σ) (2 * Real.pi), Real.sqrt_sq hσ.le]; exact one_div_mul_cancel (by positivity)
/-- pomozno -/ theorem gsd {σ : ℝ} (hσ : 0 < σ) (x : ℝ) : HasDerivAt (gs σ) (-(x / σ ^ 2) * gs σ x) x := by refine ((((((hasDerivAt_id' x).fun_pow 2).fun_neg).div_const (2 * σ ^ 2)).exp).const_mul (1 / (σ * √(2 * Real.pi)))).congr_deriv ?_; rw [gs]; push_cast; field_simp
/-- Odvod profila.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#gauss-odvod
besedilo: »(a) Odvajamo: $f_\sigma'(x) = -\frac{x}{\sigma^2}f_\sigma(x)$.« -/
theorem gauss_odvod (σ x : ℝ) (hσ : 0 < σ) : HasDerivAt (gs σ) (-(x / σ ^ 2) * gs σ x) x := gsd hσ x
example := gauss_odvod 1 0 one_pos
/-- Odvajanje pod integralom po ω.
pomozno -/
theorem ftd {f : ℝ → ℂ} (hf : Integrable f) (hx : Integrable fun x : ℝ => (x : ℂ) * f x) (ω : ℝ) : HasDerivAt (FT f) (FT (fun x => -I * x * f x) ω) ω := by
  (have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero); have a := Real.hasDerivAt_fourier hf (by simpa using hx) (ω / (2 * Real.pi)); have b := a.scomp ω ((hasDerivAt_id' ω).div_const (2 * Real.pi)); rw [show FT f = 𝓕 f ∘ fun ω => ω / (2 * Real.pi) from funext (ftm f)]; refine b.congr_deriv ?_
  rw [← ftm, Complex.real_smul, ← ftk]; congr 1; funext x; rw [smul_eq_mul]; push_cast; field_simp
/-- Odvod spektra; odvajanje pod integralom dovoli |x| f ∈ L¹.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#gauss-spekter-odvod
besedilo: »Za desno odvajamo $F$ po $\omega$: $F'(\omega) = \int(-ix)f_\sigma e^{-i\omega x}\,dx$, torej je $\mathcal{F}\{xf_\sigma\} = iF'(\omega)$. Odvajanje pod integralom je dovoljeno, ker je $|x|f_\sigma \in L^1$.« -/
theorem gauss_spekter_odvod (σ : ℝ) (hσ : 0 < σ) : Integrable (fun x : ℝ => (x : ℂ) * (gs σ x : ℂ)) ∧ ∀ ω : ℝ, HasDerivAt (FT fun x => (gs σ x : ℂ)) (∫ x : ℝ, -I * x * (gs σ x : ℂ) * Complex.exp (-(I * ω * x))) ω ∧ FT (fun x => (x : ℂ) * (gs σ x : ℂ)) ω = I * deriv (FT fun x => (gs σ x : ℂ)) ω := by
  obtain ⟨h1, h2⟩ := gsi hσ; refine ⟨h2, fun ω => ⟨ftd h1 h2 ω, ?_⟩⟩; rw [(ftd h1 h2 ω).deriv, ← ftk]; congr 1; funext x; linear_combination ((x : ℂ) * (gs σ x : ℂ)) * Complex.I_sq
example := gauss_spekter_odvod 1 one_pos
/-- pomozno -/ theorem gsF {σ : ℝ} (hσ : 0 < σ) (ω : ℝ) : HasDerivAt (FT fun x => (gs σ x : ℂ)) (-(σ : ℂ) ^ 2 * ω * FT (fun x => (gs σ x : ℂ)) ω) ω ∧ I * ω * FT (fun x => (gs σ x : ℂ)) ω = -(I / (σ : ℂ) ^ 2) * deriv (FT fun x => (gs σ x : ℂ)) ω := by
  (obtain ⟨h1, h2⟩ := gsi hσ; have s : (σ : ℂ) ≠ 0 := by exact_mod_cast hσ.ne'); have a := fto (f := fun x => (gs σ x : ℂ)) (f' := fun x => ((-(x / σ ^ 2) * gs σ x : ℝ) : ℂ)) countable_empty (by unfold gs; fun_prop) (fun t _ => (gsd hσ t).ofReal_comp) h1 ((h2.const_mul (-1 / (σ : ℂ) ^ 2)).congr (.of_forall fun x => by beta_reduce; push_cast; ring)) ω
  have b := (gauss_spekter_odvod σ hσ).2 ω; rw [show (fun x : ℝ => ((-(x / σ ^ 2) * gs σ x : ℝ) : ℂ)) = fun x : ℝ => (-1 / (σ : ℂ) ^ 2) * ((x : ℂ) * (gs σ x : ℂ)) from funext fun x => by push_cast; ring, ftk, b.2] at a; have e : I * ω * FT (fun x => (gs σ x : ℂ)) ω = -(I / (σ : ℂ) ^ 2) * deriv (FT fun x => (gs σ x : ℂ)) ω := by rw [← a]; ring
  refine ⟨?_, e⟩; (have : deriv (FT fun x => (gs σ x : ℂ)) ω = -(σ : ℂ) ^ 2 * ω * FT (fun x => (gs σ x : ℂ)) ω := by field_simp at e; exact mul_left_cancel₀ Complex.I_ne_zero (by linear_combination I * e)); rw [← this]; exact b.1.differentiableAt.hasDerivAt
/-- Diferencialna enačba za spekter.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#gauss-enacba
besedilo: »Enačba: $i\omega F = -\frac{i}{\sigma^2}F'$, torej $F' = -\sigma^2\omega F$.« -/
theorem gauss_enacba (σ ω : ℝ) (hσ : 0 < σ) : I * ω * FT (fun x => (gs σ x : ℂ)) ω = -(I / (σ : ℂ) ^ 2) * deriv (FT fun x => (gs σ x : ℂ)) ω ∧ deriv (FT fun x => (gs σ x : ℂ)) ω = -(σ : ℂ) ^ 2 * ω * FT (fun x => (gs σ x : ℂ)) ω := ⟨(gsF hσ ω).2, (gsF hσ ω).1.deriv⟩
example := gauss_enacba 1 1 one_pos
/-- pomozno -/ theorem gsf {σ : ℝ} (hσ : 0 < σ) (ω : ℝ) : FT (fun x => (gs σ x : ℂ)) ω = ((Real.exp (-(σ ^ 2 * ω ^ 2 / 2)) : ℝ) : ℂ) := by
  have E : ∀ ω : ℝ, HasDerivAt (fun ω : ℝ => ((Real.exp (σ ^ 2 * ω ^ 2 / 2) : ℝ) : ℂ)) (((Real.exp (σ ^ 2 * ω ^ 2 / 2) * (σ ^ 2 * ω) : ℝ)) : ℂ) ω := fun ω => HasDerivAt.ofReal_comp ((((((hasDerivAt_id' ω).fun_pow 2).const_mul (σ ^ 2)).div_const 2).exp).congr_deriv (by push_cast; ring))
  (have d : ∀ ω : ℝ, HasDerivAt (fun ω => FT (fun x => (gs σ x : ℂ)) ω * ((Real.exp (σ ^ 2 * ω ^ 2 / 2) : ℝ) : ℂ)) 0 ω := fun ω => ((gsF hσ ω).1.fun_mul (E ω)).congr_deriv (by push_cast; ring)); have k := is_const_of_deriv_eq_zero (fun ω => (d ω).differentiableAt) (fun ω => (d ω).deriv) ω 0
  (have z : FT (fun x => (gs σ x : ℂ)) 0 = 1 := by rw [FT]; simp only [Complex.ofReal_zero, mul_zero, zero_mul, neg_zero, Complex.exp_zero, mul_one]; rw [integral_complex_ofReal, gs1 hσ]; simp); beta_reduce at k; rw [z] at k; rw [Real.exp_neg, Complex.ofReal_inv]; exact eq_inv_of_mul_eq_one_left (by rw [k]; simp)
/-- Rešitev enačbe in vrednost v 0.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#gauss-spekter
besedilo: »Rešitev je $F(\omega) = F(0)e^{-\sigma^2\omega^2/2}$ in $F(0) = \int f_\sigma\,dx = 1$. $\square$« -/
theorem gauss_spekter (σ : ℝ) (hσ : 0 < σ) : (∀ ω, FT (fun x => (gs σ x : ℂ)) ω = FT (fun x => (gs σ x : ℂ)) 0 * ((Real.exp (-(σ ^ 2 * ω ^ 2 / 2)) : ℝ) : ℂ)) ∧ FT (fun x => (gs σ x : ℂ)) 0 = ((∫ x, gs σ x : ℝ) : ℂ) ∧ ∫ x, gs σ x = 1 := by
  (have z : FT (fun x => (gs σ x : ℂ)) 0 = 1 := by rw [gsf hσ]; simp); exact ⟨fun ω => by rw [z, one_mul, gsf hσ], by rw [z, gs1 hσ]; simp, gs1 hσ⟩
example := gauss_spekter 1 one_pos
/-- pomozno -/ theorem gsc (σ : ℝ) : Continuous fun x => (gs σ x : ℂ) := by unfold gs; fun_prop
/-- pomozno -/ theorem gskv {s1 s2 : ℝ} (h1 : 0 < s1) (h2 : 0 < s2) : kv (fun x => (gs s1 x : ℂ)) (fun x => (gs s2 x : ℂ)) = fun x => (gs √(s1 ^ 2 + s2 ^ 2) x : ℂ) := by
  have p := Real.pi_pos; have q : 0 < √(s1 ^ 2 + s2 ^ 2) := Real.sqrt_pos.mpr (by positivity)
  have B : BddAbove (range fun x => ‖(gs s2 x : ℂ)‖) := ⟨1 / (s2 * √(2 * Real.pi)), by
    rintro _ ⟨x, rfl⟩; beta_reduce; rw [Complex.norm_real, gs, Real.norm_of_nonneg (by positivity)]
    exact mul_le_of_le_one_right (by positivity) (Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg x]) (by positivity)))⟩
  refine eno ?_ (gsc _) (kvf (gsi h1).1 (gsi h2).1 0).1 (gsi q).1 fun ω => ?_
  · exact B.continuous_convolution_right_of_integrable (ContinuousLinearMap.mul ℂ ℂ) (gsi h1).1 (gsc s2)
  · rw [(kvf (gsi h1).1 (gsi h2).1 ω).2, gsf h1, gsf h2, gsf q, Real.sq_sqrt (by positivity), ← Complex.ofReal_mul, ← Real.exp_add]; congr 2; ring
/-- Skupni profil.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#gauss-skupni
besedilo: »Profil je spet iste oblike s $\sigma = \sqrt{0{,}3^2 + 0{,}4^2} = 0{,}5$, torej $0{,}5″$.« -/
theorem gauss_skupni : √(0.3 ^ 2 + 0.4 ^ 2) = (0.5 : ℝ) ∧ (∀ s1 s2 : ℝ, 0 < s1 → 0 < s2 → kv (fun x => (gs s1 x : ℂ)) (fun x => (gs s2 x : ℂ)) = fun x => (gs √(s1 ^ 2 + s2 ^ 2) x : ℂ)) ∧ kv (fun x => (gs 0.3 x : ℂ)) (fun x => (gs 0.4 x : ℂ)) = fun x => (gs 0.5 x : ℂ) := by
  (have h : √(0.3 ^ 2 + 0.4 ^ 2) = (0.5 : ℝ) := by rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num); exact ⟨h, fun s1 s2 h1 h2 => gskv h1 h2, by rw [gskv (by norm_num) (by norm_num), h]⟩
example := gauss_skupni.2.1 1 1 one_pos one_pos
/-- Največja vrednost profila in razmerje vrhov.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#gauss-vrh
besedilo: »Vršna vrednost je $\frac{1}{\sigma\sqrt{2\pi}}$, razmerje zato $\frac{0{,}3}{0{,}5} = 0{,}6$.« -/
theorem gauss_vrh : (∀ σ : ℝ, 0 < σ → IsGreatest (range (gs σ)) (1 / (σ * √(2 * Real.pi)))) ∧ gs 0.5 0 / gs 0.3 0 = 0.3 / 0.5 ∧ (0.3 / 0.5 = (0.6 : ℝ)) := by
  have p := Real.pi_pos; have q : 0 < √(2 * Real.pi) := Real.sqrt_pos.mpr (by positivity); refine ⟨fun σ hσ => ⟨⟨0, by simp [gs]⟩, ?_⟩, by simp [gs]; field_simp, by norm_num⟩
  rintro _ ⟨x, rfl⟩
  exact mul_le_of_le_one_right (by positivity) (Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg x]) (by positivity)))
example := gauss_vrh.1 1 one_pos
/-! ## Korak za korakom s številkami -/
/-- Meritev številka n: 14, 10, 6, 10, … -/
def me (n : ℕ) : ℝ := if n % 4 = 0 then 14 else if n % 4 = 2 then 6 else 10
/-- pomozno -/ theorem mes (n : ℕ) : me n + me (n + 1) + me (n + 2) + me (n + 3) = 40 := by (have : n % 4 = 0 ∨ n % 4 = 1 ∨ n % 4 = 2 ∨ n % 4 = 3 := by omega); rcases this with h | h | h | h <;> simp [me, Nat.add_mod, h] <;> norm_num
/-- Okno štirih meritev da 10 ne glede na začetek.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#okno-stirih
besedilo: »**Okno štirih meritev.** $\frac{14 + 10 + 6 + 10}{4} = 10$. Kjerkoli začneš, je vsota enaka; nihanje izgine.« -/
theorem okno_stirih : (14 + 10 + 6 + 10) / 4 = (10 : ℝ) ∧ ∀ n, (me n + me (n + 1) + me (n + 2) + me (n + 3)) / 4 = 10 := ⟨by norm_num, fun n => by rw [mes]; norm_num⟩
/-- Okno šestih meritev z začetkom pri 14.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#okno-sestih-a
besedilo: »**Okno šestih, začetek pri 14.** Vsota je $64$, povprečje $\frac{64}{6} = 10{,}67$.« -/
theorem okno_sestih_a : (∀ k, me (4 * k) = 14 ∧ me (4 * k) + me (4 * k + 1) + me (4 * k + 2) + me (4 * k + 3) + me (4 * k + 4) + me (4 * k + 5) = 64) ∧ |64 / 6 - 10.67| ≤ (0.005 : ℝ) := by refine ⟨fun k => ⟨by simp [me], ?_⟩, by rw [abs_le]; constructor <;> norm_num⟩; rw [mes]; simp [me, Nat.add_mod]; norm_num
/-- Okno šestih meritev z začetkom pri 6.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#okno-sestih-b
besedilo: »**Okno šestih, začetek pri 6.** Vsota je $56$, povprečje $\frac{56}{6} = 9{,}33$.« -/
theorem okno_sestih_b : (∀ k, me (4 * k + 2) = 6 ∧ me (4 * k + 2) + me (4 * k + 2 + 1) + me (4 * k + 2 + 2) + me (4 * k + 2 + 3) + me (4 * k + 2 + 4) + me (4 * k + 2 + 5) = 56) ∧ |56 / 6 - 9.33| ≤ (0.005 : ℝ) := by refine ⟨fun k => ⟨by simp [me, Nat.add_mod], ?_⟩, by rw [abs_le]; constructor <;> norm_num⟩; rw [mes]; simp [me, Nat.add_mod]; norm_num
/-- pomozno -/ theorem s2b : 1.4142 ≤ √2 ∧ √2 ≤ 1.4143 := ⟨Real.le_sqrt_of_sq_le (by norm_num), Real.sqrt_le_iff.mpr ⟨by norm_num, by norm_num⟩⟩
/-- Faktor okna šestih meritev.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#okno-faktor
besedilo: »**Kolikšen je faktor?** Nihanje $4\cos\frac{\pi t}{2}$ ima pri $t = 2{,}5$ vrednost $-2{,}83$, odmik povprečja je $+0{,}67$. Razmerje je $\frac{0{,}667}{-2{,}83} = -0{,}236$.« -/
theorem okno_faktor : |4 * Real.cos (Real.pi * 2.5 / 2) - -2.83| ≤ 0.005 ∧ |(64 / 6 - 10) - 0.67| ≤ (0.005 : ℝ) ∧ |0.667 / -2.83 - -0.236| ≤ (0.0005 : ℝ) ∧ |(64 / 6 - 10) / (4 * Real.cos (Real.pi * 2.5 / 2)) - -0.236| ≤ 0.0005 := by
  obtain ⟨h1, h2⟩ := s2b; have c : 4 * Real.cos (Real.pi * 2.5 / 2) = -(2 * √2) := by rw [show Real.pi * 2.5 / 2 = Real.pi / 4 + Real.pi by ring, Real.cos_add_pi, Real.cos_pi_div_four]; ring
  (have q : 0 < 2 * √2 := by linarith); refine ⟨by rw [c, abs_le]; constructor <;> linarith, by rw [abs_le]; constructor <;> norm_num, by rw [abs_le]; constructor <;> norm_num, ?_⟩; rw [c, div_neg, abs_le]; constructor
  · rw [neg_le_sub_iff_le_add, ← sub_le_iff_le_add, le_neg, div_le_iff₀ q]; linarith
  · rw [sub_le_iff_le_add, neg_le, le_div_iff₀ q]; linarith
/-- Zvezni faktor pri poldrugi periodi.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#okno-zvezni
besedilo: »**Primerjava z zveznim računom.** Okno obsega poldrugo periodo, zato zvezni faktor znaša $\frac{\sin1{,}5\pi}{1{,}5\pi} = -0{,}212$. Majhna razlika nastane, ker smo integral nadomestili s šestimi točkami.« -/
theorem okno_zvezni : (6 / 4 = (1.5 : ℝ)) ∧ |Real.sin (1.5 * Real.pi) / (1.5 * Real.pi) - -0.212| ≤ 0.0005 := by have h := povprecje_racun.2.2.2.2.2.1; rw [show 50 * Real.pi * 0.030 = 1.5 * Real.pi by ring] at h; exact ⟨by norm_num, h⟩
/-! ## Bolj natančno in kviz -/
/-- Zvezna razširitev na L² (zapis v hertzih, 𝓕f(ν) = F(2πν)): natanko ena zvezna preslikava se na L¹ ∩ L² ujema z integralsko, je bijektivna, skalarni produkt pa se ohranja.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#plancherel
besedilo: »Plancherelov izrek pove, da se transformacija z $L^1 \cap L^2$ enolično zvezno razširi na ves $L^2$, tam je obrnljiva in do faktorja $2\pi$ ohranja skalarni produkt: $\int f\overline g\,dt = \frac{1}{2\pi}\int F\overline G\,d\omega$. Parsevalova enakost je primer $g = f$.« -/
theorem plancherel : (∃! T : Lp (α := ℝ) ℂ 2 volume → Lp (α := ℝ) ℂ 2 volume, Continuous T ∧ ∀ (f : ℝ → ℂ) (h : MemLp f 2), Integrable f → T (h.toLp f) =ᵐ[volume] fun ν => FT f (2 * Real.pi * ν)) ∧ (∀ T : Lp (α := ℝ) ℂ 2 volume → Lp (α := ℝ) ℂ 2 volume, Continuous T → (∀ (f : ℝ → ℂ) (h : MemLp f 2), Integrable f → T (h.toLp f) =ᵐ[volume] fun ν => FT f (2 * Real.pi * ν)) → Function.Bijective T ∧ ∀ f g, inner ℂ (T f) (T g) = inner ℂ f g) ∧
    (∀ f g : ℝ → ℂ, Integrable f → MemLp f 2 → Integrable g → MemLp g 2 → ∫ t, f t * (starRingEnd ℂ) (g t) = 1 / (2 * Real.pi) * ∫ ω, FT f ω * (starRingEnd ℂ) (FT g ω)) ∧ ∀ f : ℝ → ℂ, Integrable f → MemLp f 2 → ∫ t, ‖f t‖ ^ 2 = 1 / (2 * Real.pi) * ∫ ω, ‖FT f ω‖ ^ 2 := by
  (have e : ∀ f : ℝ → ℂ, (fun ν => FT f (2 * Real.pi * ν)) = 𝓕 f := fun f => funext fun ν => by rw [ftm]; congr 1; have := Real.pi_pos; field_simp); simp only [e]; set F : Lp (α := ℝ) ℂ 2 volume → Lp (α := ℝ) ℂ 2 volume := ⇑(Lp.fourierTransformₗᵢ ℝ ℂ) with hF
  have U : ∀ T : Lp (α := ℝ) ℂ 2 volume → Lp (α := ℝ) ℂ 2 volume, Continuous T → (∀ (f : ℝ → ℂ) (h : MemLp f 2), Integrable f → T (h.toLp f) =ᵐ[volume] 𝓕 f) → T = F := fun T hT h => by
    refine (SchwartzMap.denseRange_toLpCLM (E := ℝ) (F := ℂ) (p := 2) (μ := volume) ENNReal.ofNat_ne_top).equalizer hT (Lp.fourierTransformₗᵢ ℝ ℂ).continuous (funext fun g => ?_); exact Lp.ext ((h g (g.memLp 2 volume) g.integrable).trans (l2ae g.integrable (g.memLp 2 volume)).symm)
  refine ⟨⟨F, ⟨(Lp.fourierTransformₗᵢ ℝ ℂ).continuous, fun f h hf => l2ae hf h⟩, fun T hT => U T hT.1 hT.2⟩, fun T h1 h2 => ?_, fun f g h1 h2 h3 h4 => (pl h1 h2 h3 h4).2, fun f h1 h2 => (par h1 h2).2⟩; rw [U T h1 h2]; exact ⟨(Lp.fourierTransformₗᵢ ℝ ℂ).bijective, fun f g => (Lp.fourierTransformₗᵢ ℝ ℂ).inner_map_map f g⟩
example := plancherel.2.2.1 _ _ (dvi one_pos) (dvm one_pos) (dvi one_pos) (dvm one_pos)
example := plancherel.2.2.2 _ (dvi one_pos) (dvm one_pos)
example := plancherel.2.1 (⇑(Lp.fourierTransformₗᵢ ℝ ℂ)) (Lp.fourierTransformₗᵢ ℝ ℂ).continuous (fun f h hf => (l2ae hf h).trans (.of_forall fun ν => by beta_reduce; rw [ftm]; congr 1; have := Real.pi_pos; field_simp))
/-- Konstanta 1 in e^{iω₁t} nista v L¹, njuna energija ni končna.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#konstanta
besedilo: »Nista v $L^1$ in tudi nimata končne energije.« -/
theorem konstanta (ω1 : ℝ) : ¬ Integrable (fun _ : ℝ => (1 : ℂ)) ∧ ¬ Integrable (fun t : ℝ => Complex.exp (I * ω1 * t)) ∧ ¬ Integrable (fun _ : ℝ => ‖(1 : ℂ)‖ ^ 2) ∧ ¬ Integrable (fun t : ℝ => ‖Complex.exp (I * ω1 * t)‖ ^ 2) := by
  (have n : ∀ t : ℝ, ‖Complex.exp (I * ω1 * t)‖ = 1 := fun t => by rw [show I * ω1 * t = ((ω1 * t : ℝ) : ℂ) * I by push_cast; ring]; exact Complex.norm_exp_ofReal_mul_I _); have r : ¬ Integrable (fun _ : ℝ => (1 : ℝ)) := fun h => by have := (integrable_const_iff.mp h).resolve_left one_ne_zero; exact absurd this.measure_univ_lt_top (by simp)
  refine ⟨fun h => r (by simpa using h.norm), fun h => r (by simpa only [n] using h.norm), by simpa using r, by simpa only [n, one_pow] using r⟩
/-- Simetrična oblika transformiranke. -/
noncomputable def Fsim (f : ℝ → ℂ) (ω : ℝ) : ℂ := 1 / (√(2 * Real.pi) : ℂ) * FT f ω
/-- Dogovori: zapis z ν (brez faktorja v inverzu in Parsevalu) in simetrična oblika s faktorjem √(2π) v izreku o konvoluciji.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#dogovori
besedilo: »**Dogovori.** Z $\nu$ namesto $\omega$ se glasi $\hat f(\nu) = \int f(t)e^{-2\pi i\nu t}\,dt$. Tedaj v inverzu in Parsevalovi enakosti ni nobenega faktorja. Simetrična oblika postavi $\frac{1}{\sqrt{2\pi}}$ pred oba integrala; izrek o konvoluciji potem dobi dodaten faktor $\sqrt{2\pi}$.« -/
theorem dogovori (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) (hc : Continuous f) (hF : Integrable (FT f)) : (∀ ν : ℝ, 𝓕 f ν = ∫ t : ℝ, f t * Complex.exp (-(2 * Real.pi * I * ν * t))) ∧ (∀ t : ℝ, f t = ∫ ν : ℝ, 𝓕 f ν * Complex.exp (2 * Real.pi * I * ν * t)) ∧ ∫ t, ‖f t‖ ^ 2 = ∫ ν, ‖𝓕 f ν‖ ^ 2 ∧
    (∀ t : ℝ, f t = 1 / (√(2 * Real.pi) : ℂ) * ∫ ω : ℝ, Fsim f ω * Complex.exp (I * ω * t)) ∧ ∀ ω, Fsim (kv f g) ω = √(2 * Real.pi) * (Fsim f ω * Fsim g ω) := by
  (have p := Real.pi_pos; have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast p.ne'); (have r : (√(2 * Real.pi) : ℂ) * √(2 * Real.pi) = 2 * Real.pi := by rw [← Complex.ofReal_mul, Real.mul_self_sqrt (by positivity)]; push_cast; ring); have r0 : (√(2 * Real.pi) : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.mpr (by positivity : 0 < 2 * Real.pi)).ne'
  (have e : ∀ ν, 𝓕 f ν = FT f (2 * Real.pi * ν) := fun ν => by rw [ftm]; congr 1; field_simp); refine ⟨fun ν => by rw [e, (spekter_oznake f 0 ν).2.2.2], fun t => ?_, ?_, fun t => ?_, fun ω => ?_⟩
  · have m := Measure.integral_comp_mul_left (fun ω : ℝ => FT f ω * Complex.exp (I * ω * t)) (2 * Real.pi); rw [abs_of_pos (by positivity), Complex.real_smul] at m; rw [inv hc hf hF t, show (1 / (2 * Real.pi) : ℂ) = (((2 * Real.pi)⁻¹ : ℝ) : ℂ) by push_cast; rw [one_div], ← m]
    refine integral_congr_ae (.of_forall fun ν => ?_); beta_reduce; rw [e]; congr 2; push_cast; ring
  · have m := Measure.integral_comp_mul_left (fun ω : ℝ => ‖FT f ω‖ ^ 2) (2 * Real.pi); rw [abs_of_pos (by positivity), smul_eq_mul] at m; rw [(par hf (bnd hc hf hF)).2, one_div, ← m]; exact integral_congr_ae (.of_forall fun ν => by beta_reduce; rw [e])
  · rw [inv hc hf hF t, ← integral_const_mul, ← integral_const_mul]; refine integral_congr_ae (.of_forall fun ω => ?_); beta_reduce; rw [Fsim, ← r]; field_simp
  · rw [Fsim, Fsim, Fsim, (kvf hf hg ω).2]; field_simp
example := dogovori _ _ (dvi one_pos) (dvi one_pos) (dvc 1) (dvF one_pos)
/-- Vrednost spektra v 0.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#kviz-ploscina
besedilo: »Pri $\omega = 0$ je $e^{-i\omega t} = 1$, zato je $F(0)$ ploščina pod signalom, šteta s predznakom.« -/
theorem kviz_ploscina (f : ℝ → ℝ) : (∀ t : ℝ, Complex.exp (-(I * (0 : ℝ) * t)) = 1) ∧ FT (fun t => (f t : ℂ)) 0 = ((∫ t, f t : ℝ) : ℂ) := by (have h : ∀ t : ℝ, Complex.exp (-(I * (0 : ℝ) * t)) = 1 := fun t => by simp); exact ⟨h, by rw [FT]; simp only [h, mul_one]; exact integral_complex_ofReal⟩
/-- pomozno -/ theorem kvs : FT (fun t => (dv 3 t : ℂ)) 4 = ((6 / 25 : ℝ) : ℂ) := by rw [(dvf three_pos 4).2]; congr 1; norm_num
/-- Napačen števec 1.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#kviz-stevec-a
besedilo: »To je $\frac{1}{a^2 + \omega^2}$; v števcu manjka $2a = 6$.« -/
theorem kviz_stevec_a : 1 / (3 ^ 2 + 4 ^ 2) = (0.04 : ℝ) ∧ (2 * 3 = (6 : ℝ)) ∧ FT (fun t => (dv 3 t : ℂ)) 4 ≠ ((0.04 : ℝ) : ℂ) := ⟨by norm_num, by norm_num, by rw [kvs, Ne, Complex.ofReal_inj]; norm_num⟩
/-- Napačen števec 2ω.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#kviz-stevec-b
besedilo: »V števcu si uporabil $2\omega = 8$ namesto $2a = 6$.« -/
theorem kviz_stevec_b : (2 * 4 = (8 : ℝ)) ∧ 2 * 4 / (3 ^ 2 + 4 ^ 2) = (0.32 : ℝ) ∧ (2 * 3 = (6 : ℝ)) ∧ FT (fun t => (dv 3 t : ℂ)) 4 ≠ ((0.32 : ℝ) : ℂ) := ⟨by norm_num, by norm_num, by norm_num, by rw [kvs, Ne, Complex.ofReal_inj]; norm_num⟩
/-- Pravilna vrednost.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#kviz-blazilnik
besedilo: »$F(4) = \frac{2 \cdot 3}{3^2 + 4^2} = \frac{6}{25} = 0{,}24$.« -/
theorem kviz_blazilnik : FT (fun t => (dv 3 t : ℂ)) 4 = ((2 * 3 / (3 ^ 2 + 4 ^ 2) : ℝ) : ℂ) ∧ 2 * 3 / (3 ^ 2 + 4 ^ 2) = (6 / 25 : ℝ) ∧ 6 / 25 = (0.24 : ℝ) := ⟨by rw [kvs]; norm_num, by norm_num, by norm_num⟩
/-- Korak (1) je pravilen.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#kviz-korak-a
besedilo: »$\int_0^\infty e^{-(2 + i\omega)t}\,dt = \frac{1}{2 + i\omega}$; korak je pravilen.« -/
theorem kviz_korak_a (ω : ℝ) : ∫ t in Ioi (0 : ℝ), Complex.exp (-(2 + I * ω) * t) = 1 / (2 + I * ω) := by simpa using ena two_pos ω
/-- Pri ω = 0 dasta pravilni in napačni faktor isto absolutno vrednost 1/2.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#kviz-korak-c
besedilo: »Pri $\omega = 0$ je eksponentni faktor $1$, zato vrednost $\frac12$ drži kljub prejšnji napaki.« -/
theorem kviz_korak_c : Complex.exp (3 * I * (0 : ℝ)) = 1 ∧ ‖Complex.exp (3 * I * (0 : ℝ)) / (2 + I * (0 : ℝ))‖ = 1 / 2 ∧ ‖FT (fun t => (en 2 (t - 3) : ℂ)) 0‖ = 1 / 2 := by refine ⟨by simp, by simp, ?_⟩; rw [fts (fun t => (en 2 t : ℂ)), norm_mul, nex, enf two_pos]; simp
/-- Izločeni faktor pri substituciji t = τ + 3.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#kviz-substitucija
besedilo: »Preveri s substitucijo $\tau = t - 3$: iz $e^{-i\omega(\tau + 3)}$ se izloči $e^{-3i\omega}$.« -/
theorem kviz_substitucija (ω τ : ℝ) : Complex.exp (-(I * ω * ((τ + 3 : ℝ) : ℂ))) = Complex.exp (-(3 * I * ω)) * Complex.exp (-(I * ω * τ)) := by rw [← Complex.exp_add]; congr 1; push_cast; ring
/-- Pravilni spekter; pri ω = π/3 se od napačnega razlikuje, pri ω = 0 ne.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#kviz-zakasnitev
besedilo: »Zakasnitev za $t_0$ da faktor $e^{-i\omega t_0}$, torej $F(\omega) = \frac{e^{-3i\omega}}{2 + i\omega}$. Preizkus pri $\omega = 0$ te napake ne odkrije.« -/
theorem kviz_zakasnitev : (∀ (f : ℝ → ℂ) (t0 ω : ℝ), FT (fun t => f (t - t0)) ω = Complex.exp (-(I * ω * t0)) * FT f ω) ∧ (∀ ω : ℝ, FT (fun t => (en 2 (t - 3) : ℂ)) ω = Complex.exp (-(3 * I * ω)) / (2 + I * ω)) ∧ Complex.exp (-(3 * I * (0 : ℝ))) / (2 + I * (0 : ℝ)) = Complex.exp (3 * I * (0 : ℝ)) / (2 + I * (0 : ℝ)) ∧ Complex.exp (-(3 * I * ((Real.pi / 6 : ℝ) : ℂ))) ≠ Complex.exp (3 * I * ((Real.pi / 6 : ℝ) : ℂ)) := by
  refine ⟨fts, fun ω => ?_, by simp, fun h => ?_⟩
  · rw [fts (fun t => (en 2 t : ℂ)), enf two_pos, show -(I * ω * ((3 : ℝ) : ℂ)) = -(3 * I * ω) by push_cast; ring]; push_cast; ring
  · rw [show -(3 * I * ((Real.pi / 6 : ℝ) : ℂ)) = ((-(Real.pi / 2) : ℝ) : ℂ) * I by push_cast; ring, show 3 * I * ((Real.pi / 6 : ℝ) : ℂ) = ((Real.pi / 2 : ℝ) : ℂ) * I by push_cast; ring] at h; have := congrArg Complex.im h; rw [Complex.exp_ofReal_mul_I_im, Complex.exp_ofReal_mul_I_im, Real.sin_neg, Real.sin_pi_div_two] at this; norm_num at this
/-- Prva ničla sunka s trajanjem 2a je 2π/(2a): trajanji 2 in 4 pri ničlah π in π/2; pri enaki ploščini je B pol nižji.
trditev: UNI-ULFS-INTFOUR/fourierova-transformacija#kviz-trajanje
besedilo: »Prva ničla je pri $\omega = \frac{2\pi}{\text{trajanje}}$. Za A je trajanje $2$, za B $4$. Zaradi enake ploščine je sunek B polovico nižji.« -/
theorem kviz_trajanje : (∀ T : ℝ, 0 < T → IsLeast {ω : ℝ | 0 < ω ∧ FT (fun t => (pu (T / 2) t : ℂ)) ω = 0} (2 * Real.pi / T)) ∧ (∀ T : ℝ, 0 < T → (2 * Real.pi / T = Real.pi ↔ T = 2) ∧ (2 * Real.pi / T = Real.pi / 2 ↔ T = 4)) ∧ ∀ hA hB : ℝ, hA * 2 = hB * 4 → hB = hA / 2 := by
  have p := Real.pi_pos; refine ⟨fun T hT => ?_, fun T hT => ⟨?_, ?_⟩, fun hA hB h => by linarith⟩
  · rw [show 2 * Real.pi / T = Real.pi / (T / 2) by field_simp]; exact prva (by positivity)
  · rw [div_eq_iff hT.ne', mul_comm, mul_right_inj' p.ne', eq_comm]
  · rw [div_eq_div_iff hT.ne' two_ne_zero, show 2 * Real.pi * 2 = Real.pi * 4 by ring, mul_right_inj' p.ne', eq_comm]
example := kviz_trajanje.1 1 one_pos
example := kviz_trajanje.2.1 1 one_pos
example := kviz_trajanje.2.2 2 1 (by norm_num)


end Evklid.Lekcije.UNI_ULFS_INTFOUR.FourierovaTransformacija
