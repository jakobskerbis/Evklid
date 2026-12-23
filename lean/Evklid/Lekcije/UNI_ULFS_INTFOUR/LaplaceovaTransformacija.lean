/-
vir: content/lessons/UNI-ULFS-INTFOUR/laplaceova-transformacija.md
sha256: 97ed63d57c6001132834477586c183dbc628847b9a9633298c59a9ad92c636e1
Model: `HL f s F` pomeni, da posplošeni integral ∫₀^∞ e^(−st) f(t) dt konvergira in je enak F: integrand je integrabilen na vsakem [0, R] in integrali od 0
do R gredo proti F, ko R → ∞. Tako je zapisana tudi »slika«; »original« pomeni, da ima navedena funkcija to sliko (za vse dovolj velike s). Namesto odsekoma
zvezne funkcije vzamemo šibkejši pogoj: integrabilna je na vsakem [0, R] (odsekoma zvezne funkcije ga izpolnjujejo, kar ni posebej dokazano). Stopnica
u(t − T) je `if T ≤ t`. Rešitve začetnih problemov so preverjene z odvodi; enote so izpuščene.
Ni v Leanu: Lerchov izrek o enoličnosti (zato tudi ne, da je original en sam); enoličnost rešitve začetnega problema je dokazana za enačbi 1. reda
(uvodni primer, Primer 2), za enačbe 2. reda ne; da k-kratni pol v izvirniku prinese faktorje t, …, tᵏ⁻¹ (dokazana je vrstica tabele za tⁿeᵃᵗ); splošni razcep na parcialne ulomke in
formula A = P(a)/Q'(a), abscisa konvergence in holomorfnost, slika konvolucije kot splošen izrek (dokazan je zgled t * sin t), izreka o mejnih vrednostih, zveza s Fourierovo transformacijo in Bromwichev
integral, zgodba, analogija z logaritmi, uporaba v stroki, postopki kot navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFS_INTFOUR.LaplaceovaTransformacija

open Real Filter Topology Set MeasureTheory
open scoped Nat

/-- Slika funkcije f v točki s je F: posplošeni integral konvergira k F. -/
def HL (f : ℝ → ℝ) (s F : ℝ) : Prop := (∀ R : ℝ, 0 ≤ R → IntervalIntegrable (fun t => exp (-(s * t)) * f t) volume 0 R) ∧
  Tendsto (fun R : ℝ => ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f t) atTop (𝓝 F)

/-! ## Pomožni izreki -/

/-- pomozno -/
theorem ofI {f : ℝ → ℝ} {s F : ℝ} (h : IntegrableOn (fun t => exp (-(s * t)) * f t) (Ioi 0)) (e : ∫ t in Ioi (0 : ℝ), exp (-(s * t)) * f t = F) : HL f s F :=
  ⟨fun _ hR => (intervalIntegrable_iff_integrableOn_Ioc_of_le hR).mpr (h.mono_set Ioc_subset_Ioi_self), e ▸ intervalIntegral_tendsto_integral_Ioi 0 h tendsto_id⟩

/-- pomozno -/
theorem cg {f g : ℝ → ℝ} {s F G : ℝ} (h : HL f s F) (e : ∀ t, g t = f t) (e2 : G = F) : HL g s G := by
  rw [e2, show g = f from funext e]; exact h

/-- pomozno -/
theorem lin {f g : ℝ → ℝ} {s F G : ℝ} (h : HL f s F) (k : HL g s G) (a b : ℝ) : HL (fun t => a * f t + b * g t) s (a * F + b * G) := by
  have e : (fun t => exp (-(s * t)) * (a * f t + b * g t)) = fun t => a * (exp (-(s * t)) * f t) + b * (exp (-(s * t)) * g t) := by funext t; ring
  unfold HL
  rw [e]
  refine ⟨fun R hR => ((h.1 R hR).const_mul a).add ((k.1 R hR).const_mul b), ((h.2.const_mul a).add (k.2.const_mul b)).congr' ?_⟩
  filter_upwards [eventually_ge_atTop 0] with R hR
  rw [intervalIntegral.integral_add ((h.1 R hR).const_mul a) ((k.1 R hR).const_mul b), intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]

/-- pomozno -/
theorem pw (n : ℕ) {a s : ℝ} (h : a < s) : HL (fun t => t ^ n * exp (a * t)) s (n ! / (s - a) ^ (n + 1)) := by
  have p : 0 < s - a := by linarith
  have k := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := (n : ℝ) + 1) (r := s - a) (by positivity) p
  have e : ∫ t in Ioi (0 : ℝ), exp (-(s * t)) * (t ^ n * exp (a * t)) = n ! / (s - a) ^ (n + 1) := by
    rw [Real.Gamma_nat_eq_factorial, add_sub_cancel_right, show (n : ℝ) + 1 = ((n + 1 : ℕ) : ℝ) by push_cast; ring, Real.rpow_natCast, one_div_pow, one_div_mul_eq_div] at k
    rw [← k]
    refine setIntegral_congr_fun measurableSet_Ioi fun t _ => ?_
    rw [Real.rpow_natCast, mul_left_comm, ← Real.exp_add]; congr 2; ring
  refine ofI ?_ e
  by_contra h0
  rw [integral_undef h0] at e
  exact absurd e (ne_of_lt (by positivity))

/-- pomozno -/
theorem ex {a s : ℝ} (h : a < s) : HL (fun t => exp (a * t)) s (1 / (s - a)) := cg (pw 0 h) (fun t => by simp) (by simp)

/-- pomozno -/
theorem en {s : ℝ} (h : 0 < s) : HL (fun _ => 1) s (1 / s) := cg (ex h) (fun t => by simp) (by simp)

/-- pomozno -/
theorem cs {a s : ℝ} (w : ℝ) (h : a < s) : HL (fun t => exp (a * t) * cos (w * t)) s ((s - a) / ((s - a) ^ 2 + w ^ 2)) ∧
    HL (fun t => exp (a * t) * sin (w * t)) s (w / ((s - a) ^ 2 + w ^ 2)) := by
  have p : 0 < s - a := by linarith
  obtain ⟨c, hc⟩ : ∃ c : ℂ, c = ⟨-(s - a), w⟩ := ⟨_, rfl⟩
  have cr : c.re = -(s - a) := by rw [hc]
  have ci : c.im = w := by rw [hc]
  have hr : c.re < 0 := by rw [cr]; linarith
  have hi := integrableOn_exp_mul_complex_Ioi hr 0
  have hv := integral_exp_mul_complex_Ioi hr 0
  have e1 : ∀ t : ℝ, RCLike.re (Complex.exp (c * t)) = exp (-(s * t)) * (exp (a * t) * cos (w * t)) := fun t => by
    rw [← mul_assoc, ← Real.exp_add]
    simp only [RCLike.re_eq_complex_re, Complex.exp_re, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, cr, ci]
    congr 2 <;> ring
  have e2 : ∀ t : ℝ, RCLike.im (Complex.exp (c * t)) = exp (-(s * t)) * (exp (a * t) * sin (w * t)) := fun t => by
    rw [← mul_assoc, ← Real.exp_add]
    simp only [RCLike.im_eq_complex_im, Complex.exp_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, cr, ci]
    congr 2 <;> ring
  have q : (s - a) ^ 2 + w ^ 2 ≠ 0 := by positivity
  have r1 := integral_re hi
  have r2 := integral_im hi
  rw [hv] at r1 r2
  have i1 := hi.re
  have i2 := hi.im
  simp only [e1] at r1 i1
  simp only [e2] at r2 i2
  refine ⟨ofI i1 (r1.trans ?_), ofI i2 (r2.trans ?_)⟩
  · simp [Complex.div_re, Complex.normSq_apply, cr, ci]; field_simp
    rw [show (a - s) ^ 2 = (s - a) ^ 2 by ring, div_self q]
  · simp [Complex.div_im, Complex.normSq_apply, cr, ci]; field_simp
    rw [show (a - s) ^ 2 = (s - a) ^ 2 by ring, mul_div_assoc, div_self q, mul_one]

/-- pomozno -/
theorem sh {f : ℝ → ℝ} {s a F : ℝ} (h : HL f (s - a) F) : HL (fun t => exp (a * t) * f t) s F := by
  have e : (fun t => exp (-(s * t)) * (exp (a * t) * f t)) = fun t => exp (-((s - a) * t)) * f t := by
    funext t; rw [← mul_assoc, ← Real.exp_add]; congr 2; ring
  unfold HL; rw [e]; exact h

/-- pomozno -/
theorem zak {f : ℝ → ℝ} {s F T : ℝ} (hT : 0 ≤ T) (h : HL f s F) : HL (fun t => if T ≤ t then f (t - T) else 0) s (exp (-(T * s)) * F) := by
  have z : EqOn (fun _ => (0 : ℝ)) (fun t => exp (-(s * t)) * (if T ≤ t then f (t - T) else 0)) (Ioo 0 T) := fun t ht => by
    beta_reduce; rw [ite_eq_right (not_le.mpr ht.2), mul_zero]
  have a0 : IntervalIntegrable (fun t => exp (-(s * t)) * (if T ≤ t then f (t - T) else 0)) volume 0 T :=
    (intervalIntegrable_iff_integrableOn_Ioo_of_le hT).mpr (integrableOn_zero.congr_fun z measurableSet_Ioo)
  have v0 : ∫ t in (0 : ℝ)..T, exp (-(s * t)) * (if T ≤ t then f (t - T) else 0) = 0 := by
    rw [intervalIntegral.integral_of_le hT, integral_Ioc_eq_integral_Ioo]
    exact setIntegral_eq_zero_of_forall_eq_zero fun t ht => (z ht).symm
  have e : ∀ t, T ≤ t → exp (-(T * s)) * (exp (-(s * (t - T))) * f (t - T)) = exp (-(s * t)) * (if T ≤ t then f (t - T) else 0) := fun t ht => by
    rw [ite_eq_left ht, ← mul_assoc, ← Real.exp_add]; congr 2; ring
  have a1 : ∀ R, T ≤ R → IntervalIntegrable (fun t => exp (-(s * t)) * (if T ≤ t then f (t - T) else 0)) volume T R := fun R hR => by
    have := ((h.1 (R - T) (by linarith)).comp_sub_right T).const_mul (exp (-(T * s)))
    rw [zero_add, sub_add_cancel] at this
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hR] at this ⊢
    exact this.congr_fun (fun t ht => e t ht.1.le) measurableSet_Ioc
  constructor
  · intro R hR
    rcases le_total T R with h1 | h1
    · exact a0.trans (a1 R h1)
    · refine a0.mono_set ?_
      rw [uIcc_of_le hR, uIcc_of_le hT]; exact Icc_subset_Icc_right h1
  · have t := (h.2.comp (tendsto_atTop_add_const_right atTop (-T) tendsto_id)).const_mul (exp (-(T * s)))
    refine t.congr' ?_
    filter_upwards [eventually_ge_atTop T] with R hR
    rw [← intervalIntegral.integral_add_adjacent_intervals a0 (a1 R hR), v0, zero_add]
    have k := intervalIntegral.integral_comp_sub_right (fun t => exp (-(s * t)) * f t) (a := T) (b := R) T
    simp only [Function.comp, id, ← sub_eq_add_neg]
    rw [sub_self] at k
    rw [← k, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [uIcc_of_le hR] at ht
    exact e t ht.1

/-- pomozno -/
theorem er0 {f : ℝ → ℝ} {a M t₀ s : ℝ} (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t)) (h : a < s) : Tendsto (fun t => exp (-(s * t)) * f t) atTop (𝓝 0) := by
  have l : Tendsto (fun t : ℝ => M * exp (-((s - a) * t))) atTop (𝓝 0) := by
    have := (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop (show 0 < s - a by linarith))).const_mul M
    rw [mul_zero] at this; exact this
  refine squeeze_zero_norm' ?_ l
  filter_upwards [eventually_ge_atTop t₀] with t ht
  rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos (exp_pos _)]
  refine (mul_le_mul_of_nonneg_left (hM t ht) (exp_pos _).le).trans_eq ?_
  rw [mul_left_comm, ← Real.exp_add]; congr 2; ring

/-- Obstoj slike.
pomozno -/
theorem ob {f : ℝ → ℝ} {a M t₀ s : ℝ} (hf : ∀ R, 0 ≤ R → IntervalIntegrable f volume 0 R) (h0 : 0 ≤ t₀) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t)) (h : a < s) :
    IntegrableOn (fun t => exp (-(s * t)) * f t) (Ioi 0) := by
  have m : AEStronglyMeasurable f (volume.restrict (Ioi t₀)) := by
    have : AEStronglyMeasurable f (volume.restrict (⋃ n : ℕ, Ioc (0 : ℝ) n)) :=
      aestronglyMeasurable_iUnion_iff.mpr fun n => ((intervalIntegrable_iff_integrableOn_Ioc_of_le n.cast_nonneg).mp (hf n n.cast_nonneg)).aestronglyMeasurable
    refine this.mono_set fun t ht => ?_
    obtain ⟨n, hn⟩ := exists_nat_ge t
    exact mem_iUnion.mpr ⟨n, h0.trans_lt ht, hn⟩
  rw [← Ioc_union_Ioi_eq_Ioi h0]
  refine IntegrableOn.union ?_ ?_
  · rw [← intervalIntegrable_iff_integrableOn_Ioc_of_le h0]
    exact (hf t₀ h0).continuousOn_mul (by fun_prop)
  · refine Integrable.mono' ((integrableOn_exp_mul_Ioi (show -(s - a) < 0 by linarith) t₀).const_mul M) ((by fun_prop : Continuous fun t => exp (-(s * t))).aestronglyMeasurable.mul m) ?_
    refine (ae_restrict_iff' measurableSet_Ioi).mpr (Eventually.of_forall fun t ht => ?_)
    rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos (exp_pos _)]
    refine (mul_le_mul_of_nonneg_left (hM t (le_of_lt ht)) (exp_pos _).le).trans_eq ?_
    rw [mul_left_comm, ← Real.exp_add]; congr 2; ring

/-- pomozno -/
theorem pd {f f' : ℝ → ℝ} {S : Set ℝ} (hS : S.Countable) (s : ℝ) (hc : ContinuousOn f (Ici 0)) (hd : ∀ t > 0, t ∉ S → HasDerivAt f (f' t) t)
    (hi : ∀ R, 0 ≤ R → IntervalIntegrable f' volume 0 R) {R : ℝ} (hR : 0 ≤ R) :
    ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f' t = exp (-(s * R)) * f R - f 0 + s * ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f t := by
  have cR : ContinuousOn f (Icc 0 R) := hc.mono Icc_subset_Ici_self
  have i1 : IntervalIntegrable (fun t => exp (-(s * t)) * f' t) volume 0 R := (hi R hR).continuousOn_mul (by fun_prop)
  have i2 : IntervalIntegrable (fun t => exp (-(s * t)) * f t) volume 0 R := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le hR]; exact (by fun_prop : Continuous fun t => exp (-(s * t))).continuousOn.mul cR
  have k := integral_eq_of_hasDerivAt_off_countable_of_le (fun t => exp (-(s * t)) * f t) (fun t => exp (-(s * t)) * f' t - s * (exp (-(s * t)) * f t)) hR hS
    ((by fun_prop : Continuous fun t => exp (-(s * t))).continuousOn.mul cR) (fun t ht => by
      have h1 : HasDerivAt (fun t => exp (-(s * t))) (exp (-(s * t)) * -(s * 1)) t := (((hasDerivAt_id t).const_mul s).neg).exp
      exact (h1.mul (hd t ht.1.1 ht.2)).congr_deriv (by ring)) (i1.sub (i2.const_mul s))
  rw [intervalIntegral.integral_sub i1 (i2.const_mul s), intervalIntegral.integral_const_mul] at k
  simp only [mul_zero, neg_zero, Real.exp_zero, one_mul] at k
  linarith

/-- Slika odvoda.
pomozno -/
theorem odv {f f' : ℝ → ℝ} {S : Set ℝ} (hS : S.Countable) {s F : ℝ} (hc : ContinuousOn f (Ici 0)) (hd : ∀ t > 0, t ∉ S → HasDerivAt f (f' t) t)
    (hi : ∀ R, 0 ≤ R → IntervalIntegrable f' volume 0 R) (h0 : Tendsto (fun t => exp (-(s * t)) * f t) atTop (𝓝 0)) (hF : HL f s F) : HL f' s (s * F - f 0) := by
  refine ⟨fun R hR => (hi R hR).continuousOn_mul (by fun_prop), ?_⟩
  have l := (h0.sub_const (f 0)).add (hF.2.const_mul s)
  rw [zero_sub, neg_add_eq_sub] at l
  refine l.congr' ?_
  filter_upwards [eventually_ge_atTop 0] with R hR
  exact (pd hS s hc hd hi hR).symm

/-- pomozno -/
theorem dvig {s F : ℝ} (hs : HL (fun t => exp (t ^ 2)) s F) : False := by
  have t : Tendsto (fun R : ℝ => R - (|s| + 1)) atTop atTop := tendsto_atTop_add_const_right atTop _ tendsto_id
  refine not_tendsto_nhds_of_tendsto_atTop (tendsto_atTop_mono' atTop ?_ t) F hs.2
  filter_upwards [eventually_ge_atTop (|s| + 1)] with R hR
  have p : 0 ≤ |s| + 1 := by positivity
  have c : Continuous fun t => exp (-(s * t)) * exp (t ^ 2) := by fun_prop
  rw [← intervalIntegral.integral_add_adjacent_intervals (c.intervalIntegrable 0 (|s| + 1)) (c.intervalIntegrable _ R)]
  have h1 : 0 ≤ ∫ t in (0 : ℝ)..(|s| + 1), exp (-(s * t)) * exp (t ^ 2) := intervalIntegral.integral_nonneg p fun t _ => by positivity
  have h2 : ∫ _ in (|s| + 1)..R, (1 : ℝ) ≤ ∫ t in (|s| + 1)..R, exp (-(s * t)) * exp (t ^ 2) := by
    refine intervalIntegral.integral_mono_on hR (by simp) (c.intervalIntegrable _ _) fun t ht => ?_
    rw [← Real.exp_add]
    refine Real.one_le_exp ?_
    nlinarith [ht.1, le_abs_self s, abs_nonneg s]
  rw [intervalIntegral.integral_const, smul_eq_mul, mul_one] at h2
  linarith

/-- pomozno -/
theorem de (a x : ℝ) : HasDerivAt (fun t => exp (a * t)) (a * exp (a * x)) x :=
  (((hasDerivAt_id x).const_mul a).exp).congr_deriv (by simp only [id]; ring)

/-- pomozno -/
theorem dc (w x : ℝ) : HasDerivAt (fun t => cos (w * t)) (-(w * sin (w * x))) x :=
  (((hasDerivAt_id x).const_mul w).cos).congr_deriv (by simp only [id]; ring)

/-- pomozno -/
theorem di (w x : ℝ) : HasDerivAt (fun t => sin (w * t)) (w * cos (w * x)) x :=
  (((hasDerivAt_id x).const_mul w).sin).congr_deriv (by simp only [id]; ring)

/-- pomozno -/
theorem l2 : 6.9314715 < Real.log 4 / 0.2 ∧ Real.log 4 / 0.2 < 6.931472 := by
  have := Real.log_two_gt_d9
  have := Real.log_two_lt_d9
  have e : Real.log 4 = 2 * Real.log 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
  rw [e, lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]; constructor <;> linarith

/-! ## Razlaga -/

/-- Slika konstante 4.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#konstanta
besedilo: »Za konstanto je $\int_0^\infty 4e^{-st}\,dt = \frac4s$ pri $s > 0$« -/
theorem konstanta (s : ℝ) (h : 0 < s) : HL (fun _ => 4) s (4 / s) := cg (lin (en h) (en h) 4 0) (fun _ => by norm_num) (by ring)

example := konstanta 1 one_pos

/-- Pomožno: enoličnost rešitve linearne enačbe 1. reda y' + ky = b.
pomozno -/
theorem enolicna (k b : ℝ) (hk : k ≠ 0) (y y' : ℝ → ℝ) (hd : ∀ t, 0 ≤ t → HasDerivAt y (y' t) t) (he : ∀ t, 0 ≤ t → y' t + k * y t = b) (t : ℝ) (ht : 0 ≤ t) :
    y t = b / k + (y 0 - b / k) * exp (-(k * t)) := by
  have g : ∀ u ∈ Set.Icc 0 t, HasDerivAt (fun u => (y u - b / k) * exp (k * u)) 0 u := fun u hu => by
    have h1 : HasDerivAt (fun u => exp (k * u)) (exp (k * u) * k) u := by
      simpa using ((hasDerivAt_id u).const_mul k).exp
    refine (((hd u hu.1).sub_const (b / k)).mul h1).congr_deriv ?_
    have := he u hu.1
    rw [show y' u = b - k * y u by linarith]; field_simp; ring
  have c := constant_of_has_deriv_right_zero (fun u hu => (g u hu).continuousAt.continuousWithinAt)
    (fun u hu => (g u ⟨hu.1, hu.2.le⟩).hasDerivWithinAt) t ⟨ht, le_rfl⟩
  simp only [mul_zero, exp_zero, mul_one] at c
  rw [exp_neg, ← c]; field_simp; ring

/-- Pomožno: začetni problem y' + ky = b, y(0) = c ima na [0, ∞) natanko eno rešitev.
pomozno -/
theorem enolicna_iff (k b c : ℝ) (hk : k ≠ 0) (y y' : ℝ → ℝ) (hd : ∀ t, 0 ≤ t → HasDerivAt y (y' t) t) :
    ((∀ t, 0 ≤ t → y' t + k * y t = b) ∧ y 0 = c) ↔ ∀ t, 0 ≤ t → y t = b / k + (c - b / k) * exp (-(k * t)) := by
  constructor
  · rintro ⟨he, rfl⟩ t ht
    exact enolicna k b hk y y' hd he t ht
  · intro h
    refine ⟨fun t ht => ?_, by rw [h 0 le_rfl]; simp⟩
    have h1 : HasDerivAt (fun t => b / k + (c - b / k) * exp (-(k * t))) (-(k * (c - b / k) * exp (-(k * t)))) t := by
      have e : HasDerivAt (fun u => exp (-(k * u))) (exp (-(k * t)) * -k) t := by
        simpa using ((hasDerivAt_id t).const_mul k).neg.exp
      exact ((e.const_mul (c - b / k)).const_add (b / k)).congr_deriv (by ring)
    have h2 : HasDerivWithinAt y (-(k * (c - b / k) * exp (-(k * t)))) (Ici 0) t :=
      h1.hasDerivWithinAt.congr (fun u hu => h u hu) (h t ht)
    have h3 := (uniqueDiffOn_Ici (0 : ℝ) t ht).eq_deriv _ (hd t ht).hasDerivWithinAt h2
    rw [h3, h t ht]; field_simp; ring

/-- Uvodni primer: rešitev, preizkus in slika; med odvedljivimi funkcijami je to na [0, ∞) edina rešitev začetnega problema.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#uvodni-primer
besedilo: »Od tod $Y = \frac{s + 4}{s(s + 2)} = \frac2s - \frac{1}{s + 2}$. Ker je $\frac2s$ slika konstante $2$ in $\frac{1}{s+2}$ slika $e^{-2t}$, je $y = 2 - e^{-2t}$. Preizkus: $y(0) = 1$ in $y' + 2y = 2e^{-2t} + 4 - 2e^{-2t} = 4$« -/
theorem uvodni_primer : (∀ s Y : ℝ, 0 < s → (s * Y - 1 + 2 * Y = 4 / s ↔ Y = (s + 4) / (s * (s + 2)))) ∧ (∀ s : ℝ, 0 < s → (s + 4) / (s * (s + 2)) = 2 / s - 1 / (s + 2)) ∧
    (∀ s : ℝ, 0 < s → HL (fun _ => 2) s (2 / s) ∧ HL (fun t => exp (-2 * t)) s (1 / (s + 2)) ∧ HL (fun t => 2 - exp (-2 * t)) s (2 / s - 1 / (s + 2))) ∧
    2 - exp (-2 * 0) = 1 ∧ (∀ t, HasDerivAt (fun t => 2 - exp (-2 * t)) (2 * exp (-2 * t)) t) ∧ (∀ t, 2 * exp (-2 * t) + 2 * (2 - exp (-2 * t)) = 4) ∧
    ∀ y y' : ℝ → ℝ, (∀ t, 0 ≤ t → HasDerivAt y (y' t) t) → (((∀ t, 0 ≤ t → y' t + 2 * y t = 4) ∧ y 0 = 1) ↔ ∀ t, 0 ≤ t → y t = 2 - exp (-2 * t)) := by
  refine ⟨fun s Y h => ?_, fun s h => by field_simp; ring, fun s h => ?_, by norm_num, fun t => ((de (-2) t).const_sub 2).congr_deriv (by ring), fun t => by ring, fun y y' hd => ?_⟩
  · have : s + 2 ≠ 0 := by positivity
    constructor
    · intro e; field_simp at e ⊢; linear_combination e
    · rintro rfl; field_simp; ring
  · have a := cg (lin (en h) (en h) 2 0) (g := fun _ => 2) (G := 2 / s) (fun _ => by norm_num) (by ring)
    have b := cg (ex (show -2 < s by linarith)) (g := fun t => exp (-2 * t)) (G := 1 / (s + 2)) (fun _ => rfl) (by rw [sub_neg_eq_add])
    exact ⟨a, b, cg (lin a b 1 (-1)) (fun t => by ring) (by ring)⟩
  · rw [enolicna_iff 2 4 1 two_ne_zero y y' hd]
    refine forall₂_congr fun t _ => ?_
    rw [show 4 / 2 + (1 - 4 / 2) * exp (-(2 * t)) = 2 - exp (-2 * t) by rw [neg_mul]; ring]

example := uvodni_primer.1 1 0 one_pos
example := (uvodni_primer.2.2.2.2.2.2 (fun t => 2 - exp (-2 * t)) (fun t => 2 * exp (-2 * t)) fun t _ => uvodni_primer.2.2.2.2.1 t).2 fun _ _ => rfl
example := uvodni_primer.2.1 1 one_pos
example := uvodni_primer.2.2.1 1 one_pos

/-- pomozno -/
theorem tr1 {y y' g : ℝ → ℝ} {q a M s Y G : ℝ} (hd : ∀ t, HasDerivAt y (y' t) t) (hg : Continuous g) (he : ∀ t, y' t + q * y t = g t) (hM : ∀ t ≥ 0, |y t| ≤ M * exp (a * t))
    (hs : a < s) (hY : HL y s Y) (hG : HL g s G) : s * Y - y 0 + q * Y = G := by
  have cy : Continuous y := continuous_iff_continuousAt.mpr fun t => (hd t).continuousAt
  have cy' : Continuous y' := by rw [show y' = fun t => g t - q * y t from funext fun t => by linarith [he t]]; fun_prop
  have k := odv countable_empty cy.continuousOn (fun t _ _ => hd t) (fun R _ => cy'.intervalIntegrable 0 R) (er0 hM hs) hY
  exact tendsto_nhds_unique (cg (lin k hY 1 q) (g := g) (fun t => by linarith [he t]) (by ring)).2 hG.2

/-- pomozno -/
theorem tr2 {y y' y'' g : ℝ → ℝ} {p q a M s Y G : ℝ} (hd : ∀ t, HasDerivAt y (y' t) t) (hd' : ∀ t, HasDerivAt y' (y'' t) t) (hg : Continuous g)
    (he : ∀ t, y'' t + p * y' t + q * y t = g t) (hM : ∀ t ≥ 0, |y t| ≤ M * exp (a * t)) (hM' : ∀ t ≥ 0, |y' t| ≤ M * exp (a * t)) (hs : a < s) (hY : HL y s Y) (hG : HL g s G) :
    s ^ 2 * Y - s * y 0 - y' 0 + p * (s * Y - y 0) + q * Y = G := by
  have cy : Continuous y := continuous_iff_continuousAt.mpr fun t => (hd t).continuousAt
  have cy' : Continuous y' := continuous_iff_continuousAt.mpr fun t => (hd' t).continuousAt
  have cy'' : Continuous y'' := by rw [show y'' = fun t => g t - p * y' t - q * y t from funext fun t => by linarith [he t]]; fun_prop
  have k := odv countable_empty cy.continuousOn (fun t _ _ => hd t) (fun R _ => cy'.intervalIntegrable 0 R) (er0 hM hs) hY
  have k2 := odv countable_empty cy'.continuousOn (fun t _ _ => hd' t) (fun R _ => cy''.intervalIntegrable 0 R) (er0 hM' hs) k
  exact tendsto_nhds_unique (cg (lin (lin k2 k 1 p) hY 1 q) (g := g) (fun t => by linarith [he t]) (by ring)).2 hG.2

/-- pomozno -/
theorem omj {a t u M : ℝ} (h : |u| ≤ M) : |exp (a * t) * u| ≤ M * exp (a * t) := by
  rw [abs_mul, abs_of_pos (exp_pos _), mul_comm]; exact mul_le_mul_of_nonneg_right h (exp_pos _).le

/-- Transformirana enačba uvodnega primera za vsako rešitev eksponentnega reda.
besedilo-kratko: enačba je cela vrstica
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#uvodna-enacba
besedilo: »$$sY - 1 + 2Y = \frac4s.$$« -/
theorem uvodna_enacba (y y' : ℝ → ℝ) (a M s Y : ℝ) (hd : ∀ t, HasDerivAt y (y' t) t) (he : ∀ t, y' t + 2 * y t = 4) (h0 : y 0 = 1) (hM : ∀ t ≥ 0, |y t| ≤ M * exp (a * t))
    (hs : a < s) (hs0 : 0 < s) (hY : HL y s Y) : s * Y - 1 + 2 * Y = 4 / s := by
  rw [← h0]; exact tr1 hd continuous_const he hM hs hY (konstanta s hs0)

example := uvodna_enacba (fun t => 2 - exp (-2 * t)) (fun t => 2 * exp (-2 * t)) 0 3 1 _ uvodni_primer.2.2.2.2.1 uvodni_primer.2.2.2.2.2.1 uvodni_primer.2.2.2.1 (fun t ht => by
  have h1 := exp_pos (-2 * t)
  have h2 := Real.exp_le_one_iff.mpr (show -2 * t ≤ 0 by linarith)
  rw [zero_mul, Real.exp_zero, abs_le]; constructor <;> linarith) one_pos one_pos (uvodni_primer.2.2.1 1 one_pos).2.2

/-- pomozno -/
theorem ob0 {f : ℝ → ℝ} {a M t₀ : ℝ} (hf : ∀ R, 0 ≤ R → IntervalIntegrable f volume 0 R) (h0 : 0 ≤ t₀) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t)) :
    Tendsto (fun s => ∫ t in Ioi (0 : ℝ), exp (-(s * t)) * f t) atTop (𝓝 0) := by
  have i := ob hf h0 hM (lt_add_one a)
  have k := tendsto_integral_filter_of_dominated_convergence (μ := volume.restrict (Ioi (0 : ℝ))) (l := atTop) (F := fun (s t : ℝ) => exp (-(s * t)) * f t) (f := fun _ => 0)
    (fun t => ‖exp (-((a + 1) * t)) * f t‖) ?_ ?_ i.norm ?_
  · rwa [integral_zero] at k
  · filter_upwards [eventually_gt_atTop a] with s hs using (ob hf h0 hM hs).aestronglyMeasurable
  · filter_upwards [eventually_ge_atTop (a + 1)] with s hs
    refine (ae_restrict_iff' measurableSet_Ioi).mpr (Eventually.of_forall fun t ht => ?_)
    rw [norm_mul, norm_mul, Real.norm_of_nonneg (exp_pos _).le, Real.norm_of_nonneg (exp_pos (-((a + 1) * t))).le]
    refine mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr (neg_le_neg (mul_le_mul_of_nonneg_right hs (le_of_lt ht)))) (norm_nonneg _)
  · refine (ae_restrict_iff' measurableSet_Ioi).mpr (Eventually.of_forall fun t ht => ?_)
    have := (Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.atTop_mul_const (show 0 < t from ht))).mul_const (f t)
    rw [zero_mul] at this; exact this

/-- Izrek o obstoju.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#obstoj
besedilo: »**Izrek (obstoj).** Če je $f$ odsekoma zvezna na $[0, \infty)$ in eksponentnega reda $a$, potem $F(s)$ obstaja (integral absolutno konvergira) za vse $s > a$, in velja $F(s) \to 0$, ko $s \to \infty$.« -/
theorem obstoj (f : ℝ → ℝ) (a M t₀ : ℝ) (hf : ∀ R, 0 ≤ R → IntervalIntegrable f volume 0 R) (h0 : 0 ≤ t₀) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t)) :
    ∃ F : ℝ → ℝ, (∀ s > a, IntegrableOn (fun t => |exp (-(s * t)) * f t|) (Ioi 0) ∧ HL f s (F s)) ∧ Tendsto F atTop (𝓝 0) :=
  ⟨fun s => ∫ t in Ioi (0 : ℝ), exp (-(s * t)) * f t, fun _ hs => ⟨(ob hf h0 hM hs).abs, ofI (ob hf h0 hM hs) rfl⟩, ob0 hf h0 hM⟩

example := obstoj (fun _ => 1) 0 1 0 (fun _ _ => by simp) le_rfl (fun _ _ => by simp)

/-- Slika eksponentne funkcije.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#slika-exp
besedilo: »$$\mathcal{L}\{e^{at}\} = \int_0^\infty e^{-(s-a)t}\,dt = \frac{1}{s - a}.$$« -/
theorem slika_exp (a s : ℝ) (h : a < s) : HL (fun t => exp (a * t)) s (1 / (s - a)) ∧ (∀ t : ℝ, exp (-(s * t)) * exp (a * t) = exp (-((s - a) * t))) := by
  refine ⟨ex h, fun t => ?_⟩
  rw [← Real.exp_add]; congr 1; ring

example := slika_exp 0 1 one_pos

/-- Vrstica tabele: 1.
besedilo-kratko: vrstica tabele
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#tabela-1
besedilo: »| $1$ | $\frac1s$ | $s > 0$ |« -/
theorem tabela_1 (s : ℝ) (h : 0 < s) : HL (fun _ => 1) s (1 / s) := en h

example := tabela_1 1 one_pos

/-- pomozno -/
theorem pw0 (n : ℕ) {s : ℝ} (h : 0 < s) : HL (fun t => t ^ n) s (n ! / s ^ (n + 1)) := cg (pw n h) (fun t => by simp) (by simp)

/-- pomozno -/
theorem cs0 (w : ℝ) {s : ℝ} (h : 0 < s) : HL (fun t => cos (w * t)) s (s / (s ^ 2 + w ^ 2)) ∧ HL (fun t => sin (w * t)) s (w / (s ^ 2 + w ^ 2)) :=
  ⟨cg (cs w h).1 (fun t => by simp) (by simp), cg (cs w h).2 (fun t => by simp) (by simp)⟩

/-- Vrstica tabele: potenca.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#tabela-2
besedilo: »| $t^n$ | $\frac{n!}{s^{n+1}}$ | $s > 0$ |« -/
theorem tabela_2 (n : ℕ) (s : ℝ) (h : 0 < s) : HL (fun t => t ^ n) s (n ! / s ^ (n + 1)) := pw0 n h

example := tabela_2 1 1 one_pos

/-- Vrstica tabele: eksponentna funkcija.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#tabela-3
besedilo: »| $e^{at}$ | $\frac{1}{s-a}$ | $s > a$ |« -/
theorem tabela_3 (a s : ℝ) (h : a < s) : HL (fun t => exp (a * t)) s (1 / (s - a)) := ex h

example := tabela_3 0 1 one_pos

/-- Vrstica tabele: kosinus.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#tabela-4
besedilo: »| $\cos\omega t$ | $\frac{s}{s^2+\omega^2}$ | $s > 0$ |« -/
theorem tabela_4 (w s : ℝ) (h : 0 < s) : HL (fun t => cos (w * t)) s (s / (s ^ 2 + w ^ 2)) := (cs0 w h).1

example := tabela_4 1 1 one_pos

/-- Vrstica tabele: sinus.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#tabela-5
besedilo: »| $\sin\omega t$ | $\frac{\omega}{s^2+\omega^2}$ | $s > 0$ |« -/
theorem tabela_5 (w s : ℝ) (h : 0 < s) : HL (fun t => sin (w * t)) s (w / (s ^ 2 + w ^ 2)) := (cs0 w h).2

example := tabela_5 1 1 one_pos

/-- Linearnost.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#linearnost
besedilo: »**Linearnost:** $\mathcal{L}\{\alpha f + \beta g\} = \alpha F + \beta G$, ker je integral linearen.« -/
theorem linearnost (f g : ℝ → ℝ) (s F G α β : ℝ) (h : HL f s F) (k : HL g s G) : HL (fun t => α * f t + β * g t) s (α * F + β * G) := lin h k α β

example := linearnost _ _ 1 _ _ 2 3 (en one_pos) (en one_pos)

/-- Premik v s.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#premik-s
besedilo: »**Premik v $s$ (dušenje):** $\mathcal{L}\{e^{at}f(t)\} = F(s - a)$. Faktor $e^{at}$ se v integralu združi z $e^{-st}$ v $e^{-(s-a)t}$.« -/
theorem premik_s (f : ℝ → ℝ) (s a F : ℝ) (h : HL f (s - a) F) : HL (fun t => exp (a * t) * f t) s F ∧ ∀ t : ℝ, exp (-(s * t)) * exp (a * t) = exp (-((s - a) * t)) := by
  refine ⟨sh h, fun t => ?_⟩
  rw [← Real.exp_add]; congr 1; ring

example := premik_s _ 1 0 _ (en (by norm_num))

/-- Premik v t.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#premik-t
besedilo: »**Premik v $t$ (zakasnitev):** z enotsko stopnico $u(t - T)$, ki je $0$ za $t < T$ in $1$ za $t \ge T$, velja $\mathcal{L}\{u(t - T)f(t - T)\} = e^{-Ts}F(s)$ za $T \ge 0$. Substitucija $\tau = t - T$ izloči $e^{-sT}$ iz integrala.« -/
theorem premik_t (f : ℝ → ℝ) (s F T : ℝ) (hT : 0 ≤ T) (h : HL f s F) : HL (fun t => if T ≤ t then f (t - T) else 0) s (exp (-(T * s)) * F) := zak hT h

example := premik_t _ 1 _ 1 zero_le_one (en one_pos)

/-- pomozno -/
theorem ci' {f : ℝ → ℝ} (hc : ContinuousOn f (Ici 0)) (R : ℝ) (hR : 0 ≤ R) : IntervalIntegrable f volume 0 R := by
  refine ContinuousOn.intervalIntegrable ?_
  rw [uIcc_of_le hR]; exact hc.mono Icc_subset_Ici_self

/-- Izrek o sliki odvoda.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#slika-odvoda
besedilo: »$$\mathcal{L}\{f'\} = sF(s) - f(0).$$« -/
theorem slika_odvoda (f f' : ℝ → ℝ) (S : Set ℝ) (hS : S.Countable) (a M t₀ s : ℝ) (hc : ContinuousOn f (Ici 0)) (h0 : 0 ≤ t₀) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t))
    (hd : ∀ t > 0, t ∉ S → HasDerivAt f (f' t) t) (hi : ∀ R, 0 ≤ R → IntervalIntegrable f' volume 0 R) (hs : a < s) : ∃ F, HL f s F ∧ HL f' s (s * F - f 0) := by
  have k := ofI (ob (ci' hc) h0 hM hs) rfl
  exact ⟨_, k, odv hS hc hd hi (er0 hM hs) k⟩

example := slika_odvoda (fun _ => 1) (fun _ => 0) (∅ : Set ℝ) countable_empty 0 1 0 1 continuousOn_const le_rfl (fun _ _ => by simp) (fun t _ _ => hasDerivAt_const t 1) (fun _ _ => by simp) one_pos

/-- Dokaz izreka o sliki odvoda; f' sme imeti skoke v točkah števne množice S.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#slika-odvoda-dokaz
besedilo: »Integracija po delih: $\int_0^R e^{-st}f'\,dt = e^{-sR}f(R) - f(0) + s\int_0^R e^{-st}f\,dt$. Ker je $|e^{-sR}f(R)| \le Me^{-(s-a)R} \to 0$ pri $s > a$, v limiti $R \to \infty$ dobimo trditev.« -/
theorem slika_odvoda_dokaz (f f' : ℝ → ℝ) (S : Set ℝ) (hS : S.Countable) (a M t₀ s F : ℝ) (hc : ContinuousOn f (Ici 0)) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t))
    (hd : ∀ t > 0, t ∉ S → HasDerivAt f (f' t) t) (hi : ∀ R, 0 ≤ R → IntervalIntegrable f' volume 0 R) (hs : a < s) (hF : HL f s F) :
    (∀ R ≥ 0, ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f' t = exp (-(s * R)) * f R - f 0 + s * ∫ t in (0 : ℝ)..R, exp (-(s * t)) * f t) ∧
    (∀ R ≥ t₀, |exp (-(s * R)) * f R| ≤ M * exp (-((s - a) * R))) ∧ Tendsto (fun R => exp (-(s * R)) * f R) atTop (𝓝 0) ∧ HL f' s (s * F - f 0) := by
  refine ⟨fun R hR => pd hS s hc hd hi hR, fun t ht => ?_, er0 hM hs, odv hS hc hd hi (er0 hM hs) hF⟩
  rw [abs_mul, abs_of_pos (exp_pos _)]
  refine (mul_le_mul_of_nonneg_left (hM t ht) (exp_pos _).le).trans_eq ?_
  rw [mul_left_comm, ← Real.exp_add]; congr 2; ring

example := slika_odvoda_dokaz (fun _ => 1) (fun _ => 0) (∅ : Set ℝ) countable_empty 0 1 0 1 _ continuousOn_const (fun _ _ => by simp) (fun t _ _ => hasDerivAt_const t 1) (fun _ _ => by simp) one_pos (en one_pos)

/-- Slika drugega odvoda.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#drugi-odvod
besedilo: »$$\mathcal{L}\{f''\} = s^2F(s) - sf(0) - f'(0).$$« -/
theorem drugi_odvod (f f' f'' : ℝ → ℝ) (S : Set ℝ) (hS : S.Countable) (a M t₀ s F : ℝ) (hc : ContinuousOn f (Ici 0)) (hc' : ContinuousOn f' (Ici 0)) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t))
    (hM' : ∀ t ≥ t₀, |f' t| ≤ M * exp (a * t)) (hd : ∀ t > 0, HasDerivAt f (f' t) t) (hd' : ∀ t > 0, t ∉ S → HasDerivAt f' (f'' t) t)
    (hi : ∀ R, 0 ≤ R → IntervalIntegrable f'' volume 0 R) (hs : a < s) (hF : HL f s F) : HL f'' s (s ^ 2 * F - s * f 0 - f' 0) := by
  have k := odv countable_empty hc (fun t ht _ => hd t ht) (ci' hc') (er0 hM hs) hF
  exact cg (odv hS hc' hd' hi (er0 hM' hs) k) (fun _ => rfl) (by ring)

example := drugi_odvod (fun _ => 1) (fun _ => 0) (fun _ => 0) (∅ : Set ℝ) countable_empty 0 1 0 1 _ continuousOn_const continuousOn_const (fun _ _ => by simp) (fun t _ => by simp)
  (fun t _ => hasDerivAt_const t 1) (fun t _ _ => hasDerivAt_const t 0) (fun _ _ => by simp) one_pos (en one_pos)

/-- Preizkus izreka na e^(at).
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#premisli-odvod
besedilo: »Leva stran: $\mathcal{L}\{ae^{at}\} = \frac{a}{s - a}$. Desna: $\frac{s}{s - a} - 1 = \frac{a}{s - a}$. Funkciji $e^{at}$ in $e^{at} + 5$ imata isti odvod, torej isto sliko odvoda, njuna $sF(s)$ pa se razlikujeta za $5$. Člen $-f(0)$ to razliko ravno odšteje« -/
theorem premisli_odvod (a s : ℝ) (h : a < s) (h0 : 0 < s) : HL (fun t => a * exp (a * t)) s (a / (s - a)) ∧ s / (s - a) - 1 = a / (s - a) ∧
    (∀ t, HasDerivAt (fun t => exp (a * t)) (a * exp (a * t)) t ∧ HasDerivAt (fun t => exp (a * t) + 5) (a * exp (a * t)) t) ∧
    HL (fun t => exp (a * t) + 5) s (1 / (s - a) + 5 / s) ∧ s * (1 / (s - a) + 5 / s) - s * (1 / (s - a)) = 5 ∧ (exp (a * 0) + 5) - exp (a * 0) = 5 := by
  have p : s - a ≠ 0 := by linarith
  refine ⟨cg (lin (ex h) (ex h) a 0) (fun t => by ring) (by ring), by field_simp; ring, fun t => ⟨de a t, (de a t).add_const 5⟩, cg (lin (ex h) (en h0) 1 5) (fun t => by ring) (by ring), ?_, by ring⟩
  field_simp; ring

example := premisli_odvod 0 1 one_pos one_pos

/-- Dopolnitev do kvadrata in premik v s.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#dusenje
besedilo: »$\frac{s + \alpha}{(s+\alpha)^2 + \beta^2} \mapsto e^{-\alpha t}\cos\beta t$, $\frac{\beta}{(s+\alpha)^2 + \beta^2} \mapsto e^{-\alpha t}\sin\beta t$« -/
theorem dusenje (α β s : ℝ) (h : -α < s) : HL (fun t => exp (-α * t) * cos (β * t)) s ((s + α) / ((s + α) ^ 2 + β ^ 2)) ∧ HL (fun t => exp (-α * t) * sin (β * t)) s (β / ((s + α) ^ 2 + β ^ 2)) := by
  have := cs β h; rwa [sub_neg_eq_add] at this

example := dusenje 0 1 1 (by norm_num)

/-- Večkratni pol: slika tⁿeᵃᵗ.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#veckratni-pol
besedilo: »$\mathcal{L}\{t^n e^{at}\} = \frac{n!}{(s-a)^{n+1}}$« -/
theorem veckratni_pol (n : ℕ) (a s : ℝ) (h : a < s) : HL (fun t => t ^ n * exp (a * t)) s (n ! / (s - a) ^ (n + 1)) := pw n h

example := veckratni_pol 1 0 1 one_pos

/-! ## Primeri 1 do 4 -/

/-- Primer 1, nastavek z izračunanima koeficientoma.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-1-1
besedilo: »Nastavek: $\frac{3s + 5}{(s+1)(s+3)} = \frac{A}{s + 1} + \frac{B}{s + 3}$.« -/
theorem primer_1_1 (A B : ℝ) : (∀ s : ℝ, s + 1 ≠ 0 → s + 3 ≠ 0 → (3 * s + 5) / ((s + 1) * (s + 3)) = A / (s + 1) + B / (s + 3)) ↔ A = 1 ∧ B = 2 := by
  constructor
  · intro h
    have a := h 0 (by norm_num) (by norm_num)
    have b := h 1 (by norm_num) (by norm_num)
    norm_num at a b
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ s h1 h2; field_simp; ring

example := (primer_1_1 1 2).mpr ⟨rfl, rfl⟩ 0 (by norm_num) (by norm_num)

/-- Primer 1, A.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-1-2
besedilo: »Pokrijemo $s + 1$ in vstavimo $s = -1$: $A = \frac{-3 + 5}{2} = 1$.« -/
theorem primer_1_2 : (3 * -1 + 5 : ℝ) / (-1 + 3) = (-3 + 5) / 2 ∧ ((-3 + 5) / 2 : ℝ) = 1 := by norm_num

/-- Primer 1, B.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-1-3
besedilo: »Pokrijemo $s + 3$ in vstavimo $s = -3$: $B = \frac{-9 + 5}{-2} = 2$.« -/
theorem primer_1_3 : (3 * -3 + 5 : ℝ) / (-3 + 1) = (-9 + 5) / -2 ∧ ((-9 + 5) / -2 : ℝ) = 2 := by norm_num

/-- pomozno -/
theorem eks {b s : ℝ} (h : -b < s) : HL (fun t => exp (-b * t)) s (1 / (s + b)) := cg (ex h) (fun _ => rfl) (by rw [sub_neg_eq_add])

/-- Primer 1, pola.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-1-4
besedilo: »Pol $-1$ da $e^{-t}$, pol $-3$ da $e^{-3t}$ (pozor na predznak).« -/
theorem primer_1_4 (s : ℝ) (h : -1 < s) : HL (fun t => exp (-1 * t)) s (1 / (s + 1)) ∧ HL (fun t => exp (-3 * t)) s (1 / (s + 3)) := ⟨eks h, eks (by linarith)⟩

example := primer_1_4 0 (by norm_num)

/-- Primer 1, odgovor.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-1-5
besedilo: »Odgovor: $f(t) = e^{-t} + 2e^{-3t}$.« -/
theorem primer_1_5 (s : ℝ) (h : -1 < s) : HL (fun t => exp (-t) + 2 * exp (-3 * t)) s ((3 * s + 5) / ((s + 1) * (s + 3))) := by
  have a : s + 1 ≠ 0 := by linarith
  have b : s + 3 ≠ 0 := by linarith
  exact cg (lin (primer_1_4 s h).1 (primer_1_4 s h).2 1 2) (fun t => by simp) (by field_simp; ring)

example := primer_1_5 0 (by norm_num)

/-- Primer 2, desna stran.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-2-1
besedilo: »Desna stran je $kc_\mathrm{v} = 10\,\mathrm{mg\,L^{-1}\,dan^{-1}}$« -/
theorem primer_2_1 : (0.2 * 50 : ℝ) = 10 := by norm_num

/-- Primer 2, transformirana enačba za vsako rešitev eksponentnega reda.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-2-2
besedilo: »Transformiramo: $sC - 10 + 0{,}2C = \frac{10}{s}$.« -/
theorem primer_2_2 (y y' : ℝ → ℝ) (a M s C : ℝ) (hd : ∀ t, HasDerivAt y (y' t) t) (he : ∀ t, y' t + 0.2 * y t = 0.2 * 50) (h0 : y 0 = 10) (hM : ∀ t ≥ 0, |y t| ≤ M * exp (a * t))
    (hs : a < s) (hs0 : 0 < s) (hY : HL y s C) : s * C - 10 + 0.2 * C = 10 / s := by
  have k := tr1 (g := fun _ => 0.2 * 50) hd continuous_const he hM hs hY (cg (lin (en hs0) (en hs0) 10 0) (fun _ => by norm_num) (G := 10 / s) (by ring))
  rwa [h0] at k


/-- Primer 2, transformirana enačba in njena rešitev.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-2-3
besedilo: »Izrazimo: $C = \frac{10s + 10}{s(s + 0{,}2)}$.« -/
theorem primer_2_3 (s C : ℝ) (h : 0 < s) : s * C - 10 + 0.2 * C = 10 / s ↔ C = (10 * s + 10) / (s * (s + 0.2)) := by
  have p : s + 0.2 ≠ 0 := by positivity
  rw [eq_div_iff h.ne', eq_div_iff (mul_ne_zero h.ne' p)]
  constructor <;> intro e <;> linear_combination e

example := primer_2_3 1 0 one_pos

/-- Primer 2, razcep.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-2-4
besedilo: »Razcep: $C = \frac{A}{s} + \frac{B}{s + 0{,}2}$; pri $s = 0$: $A = \frac{10}{0{,}2} = 50$; pri $s = -0{,}2$: $B = \frac{-2 + 10}{-0{,}2} = -40$.« -/
theorem primer_2_4 : (10 / 0.2 : ℝ) = 50 ∧ ((-2 + 10) / -0.2 : ℝ) = -40 ∧ ∀ s : ℝ, 0 < s → (10 * s + 10) / (s * (s + 0.2)) = 50 / s + -40 / (s + 0.2) := by
  refine ⟨by norm_num, by norm_num, fun s h => ?_⟩
  have p : s + 0.2 ≠ 0 := by positivity
  rw [div_add_div _ _ h.ne' p]; congr 1; ring

example := primer_2_4.2.2 1 one_pos

/-- Primer 2, original in preizkus enačbe; med odvedljivimi funkcijami je to na [0, ∞) edina rešitev začetnega problema.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-2-5
besedilo: »Original: $c(t) = 50 - 40e^{-0{,}2t}$ (v $\mathrm{mg/L}$). Preizkus: $c(0) = 50 - 40 = 10$.« -/
theorem primer_2_5 : (∀ s : ℝ, 0 < s → HL (fun t => 50 - 40 * exp (-0.2 * t)) s (50 / s + -40 / (s + 0.2))) ∧ 50 - 40 * exp (-0.2 * 0) = 10 ∧
    (∀ t, HasDerivAt (fun t => 50 - 40 * exp (-0.2 * t)) (8 * exp (-0.2 * t)) t ∧ 8 * exp (-0.2 * t) + 0.2 * (50 - 40 * exp (-0.2 * t)) = 0.2 * 50) ∧
    ∀ y y' : ℝ → ℝ, (∀ t, 0 ≤ t → HasDerivAt y (y' t) t) →
      (((∀ t, 0 ≤ t → y' t + 0.2 * y t = 0.2 * 50) ∧ y 0 = 10) ↔ ∀ t, 0 ≤ t → y t = 50 - 40 * exp (-0.2 * t)) := by
  refine ⟨fun s h => cg (lin (en h) (eks (show -0.2 < s by linarith)) 50 (-40)) (fun t => by ring) (by ring), by norm_num, fun t => ⟨(((de (-0.2) t).const_mul 40).const_sub 50).congr_deriv (by ring), by ring⟩, fun y y' hd => ?_⟩
  rw [enolicna_iff 0.2 (0.2 * 50) 10 (by norm_num) y y' hd]
  refine forall₂_congr fun t _ => ?_
  rw [show 0.2 * 50 / 0.2 + (10 - 0.2 * 50 / 0.2) * exp (-(0.2 * t)) = 50 - 40 * exp (-0.2 * t) by rw [neg_mul]; norm_num; ring]

example := primer_2_5.1 1 one_pos
example := (primer_2_5.2.2.2 (fun t => 50 - 40 * exp (-0.2 * t)) (fun t => 8 * exp (-0.2 * t)) fun t _ => (primer_2_5.2.2.1 t).1).2 fun _ _ => rfl

/-- pomozno -/
theorem p26 (t : ℝ) : (50 - 40 * exp (-0.2 * t) = 40 ↔ exp (-0.2 * t) = 1 / 4) ∧ (50 - 40 * exp (-0.2 * t) = 40 ↔ t = Real.log 4 / 0.2) := by
  have a : 50 - 40 * exp (-0.2 * t) = 40 ↔ exp (-0.2 * t) = 1 / 4 := by constructor <;> intro h <;> linarith
  refine ⟨a, a.trans ?_⟩
  rw [show (1 / 4 : ℝ) = exp (-Real.log 4) by rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num, Real.exp_eq_exp, eq_div_iff (by norm_num)]
  constructor <;> intro h <;> linarith

example := primer_2_2 (fun t => 50 - 40 * exp (-0.2 * t)) (fun t => 8 * exp (-0.2 * t)) 0 50 1 _ (fun t => (primer_2_5.2.2.1 t).1) (fun t => (primer_2_5.2.2.1 t).2) primer_2_5.2.1 (fun t ht => by
  have h1 := exp_pos (-0.2 * t)
  have h2 := Real.exp_le_one_iff.mpr (show -0.2 * t ≤ 0 by linarith)
  rw [zero_mul, Real.exp_zero, abs_le]; constructor <;> linarith) one_pos one_pos (primer_2_5.1 1 one_pos)

/-- Primer 2, pogoj.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-2-6
besedilo: »Pogoj $50 - 40e^{-0{,}2t_1} = 40$ da $e^{-0{,}2t_1} = \frac14$, $t_1 = \frac{\ln 4}{0{,}2}$.« -/
theorem primer_2_6 (t : ℝ) : (50 - 40 * exp (-0.2 * t) = 40 ↔ exp (-0.2 * t) = 1 / 4) ∧ (50 - 40 * exp (-0.2 * t) = 40 ↔ t = Real.log 4 / 0.2) := p26 t

/-- Primer 2, čas.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-2-7
besedilo: »$t_1 = 6{,}93\,\mathrm{dneva}$.« -/
theorem primer_2_7 : |Real.log 4 / 0.2 - 6.93| < 0.005 := by
  have := l2
  rw [abs_lt]; constructor <;> linarith

/-- Primer 2, odgovor.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-2-8
besedilo: »Odgovor: $c(t) = 50 - 40e^{-0{,}2t}\,\mathrm{mg/L}$; mejo $40\,\mathrm{mg/L}$ doseže po približno $6{,}9$ dneva in se približuje vrednosti potoka $50\,\mathrm{mg/L}$.« -/
theorem primer_2_8 : 50 - 40 * exp (-0.2 * (Real.log 4 / 0.2)) = 40 ∧ |Real.log 4 / 0.2 - 6.9| < 0.05 ∧ Tendsto (fun t => 50 - 40 * exp (-0.2 * t)) atTop (𝓝 50) := by
  have := l2
  refine ⟨(p26 _).2.mpr rfl, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  have := ((Real.tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg (show (-0.2 : ℝ) < 0 by norm_num))).const_mul 40).const_sub 50
  rw [mul_zero, sub_zero] at this; exact this

/-- Primer 3, transformirana enačba za vsako rešitev eksponentnega reda.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-3-1
besedilo: »Transformiramo: $s^2Y - 2 + 2sY + 5Y = \frac{8}{s + 1}$, saj sta $y(0) = 0$ in $y'(0) = 2$.« -/
theorem primer_3_1 (y y' y'' : ℝ → ℝ) (a M s Y : ℝ) (hd : ∀ t, HasDerivAt y (y' t) t) (hd' : ∀ t, HasDerivAt y' (y'' t) t) (he : ∀ t, y'' t + 2 * y' t + 5 * y t = 8 * exp (-1 * t))
    (h0 : y 0 = 0) (h1 : y' 0 = 2) (hM : ∀ t ≥ 0, |y t| ≤ M * exp (a * t)) (hM' : ∀ t ≥ 0, |y' t| ≤ M * exp (a * t)) (hs : a < s) (hs1 : -1 < s) (hY : HL y s Y) :
    s ^ 2 * Y - 2 + 2 * s * Y + 5 * Y = 8 / (s + 1) := by
  have k := tr2 hd hd' (by fun_prop) he hM hM' hs hY (cg (lin (eks hs1) (eks hs1) 8 0) (g := fun t => 8 * exp (-1 * t)) (G := 8 / (s + 1)) (fun t => by ring) (by ring))
  rw [h0, h1] at k; linear_combination k

/-- Primer 3, transformirana enačba in Y.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-3-2
besedilo: »Ker je $s^2 + 2s + 5 = (s + 1)^2 + 4$, je $Y = \frac{2}{(s+1)^2 + 4} + \frac{8}{(s + 1)\big((s+1)^2 + 4\big)}$.« -/
theorem primer_3_2 (s Y : ℝ) (h : s + 1 ≠ 0) : s ^ 2 + 2 * s + 5 = (s + 1) ^ 2 + 4 ∧
    (s ^ 2 * Y - 2 + 2 * s * Y + 5 * Y = 8 / (s + 1) ↔ Y = 2 / ((s + 1) ^ 2 + 4) + 8 / ((s + 1) * ((s + 1) ^ 2 + 4))) := by
  have p : (s + 1) ^ 2 + 4 ≠ 0 := by positivity
  refine ⟨by ring, ?_⟩
  rw [eq_div_iff h, div_add_div _ _ p (mul_ne_zero h p), eq_div_iff (mul_ne_zero p (mul_ne_zero h p))]
  constructor
  · intro e; linear_combination ((s + 1) ^ 2 + 4) * e
  · intro e; exact mul_left_cancel₀ p (by linear_combination e)

example := primer_3_2 0 0 (by norm_num)

/-- Primer 3, razcep.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-3-4
besedilo: »Razcep: $\frac{8}{u(u^2 + 4)} = \frac{A}{u} + \frac{Bu + D}{u^2 + 4}$; pri $u = 0$ je $A = \frac84 = 2$. Iz $8 = 2(u^2 + 4) + (Bu + D)u$ sledi $B = -2$, $D = 0$.« -/
theorem primer_3_4 : (∀ u : ℝ, u ≠ 0 → 8 / (u * (u ^ 2 + 4)) = 2 / u + (-2 * u + 0) / (u ^ 2 + 4)) ∧ (8 / 4 : ℝ) = 2 ∧
    ∀ B D : ℝ, (∀ u : ℝ, 8 = 2 * (u ^ 2 + 4) + (B * u + D) * u) ↔ B = -2 ∧ D = 0 := by
  refine ⟨fun u h => ?_, by norm_num, fun B D => ⟨fun h => ?_, ?_⟩⟩
  · have p : u ^ 2 + 4 ≠ 0 := by positivity
    rw [div_add_div _ _ h p]; congr 1; ring
  · have a := h 1
    have b := h (-1)
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ u; ring

example := primer_3_4.1 1 one_ne_zero

/-- Primer 3, Y v spremenljivki u.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-3-5
besedilo: »Torej $Y = \frac{2}{u} - \frac{2u}{u^2 + 4} + \frac{2}{u^2 + 4}$ z $u = s + 1$.« -/
theorem primer_3_5 (u : ℝ) (h : u ≠ 0) : 2 / (u ^ 2 + 4) + 8 / (u * (u ^ 2 + 4)) = 2 / u - 2 * u / (u ^ 2 + 4) + 2 / (u ^ 2 + 4) := by rw [primer_3_4.1 u h]; ring

example := primer_3_5 1 one_ne_zero

/-- Primer 3, originali.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-3-6
besedilo: »Originali v $u$: $\frac2u \mapsto 2$; $\frac{2u}{u^2+4} \mapsto 2\cos 2t$; $\frac{2}{u^2+4} \mapsto \sin 2t$.« -/
theorem primer_3_6 (u : ℝ) (h : 0 < u) : HL (fun _ => 2) u (2 / u) ∧ HL (fun t => 2 * cos (2 * t)) u (2 * u / (u ^ 2 + 4)) ∧ HL (fun t => sin (2 * t)) u (2 / (u ^ 2 + 4)) := by
  have k := cs0 2 h
  refine ⟨cg (lin (en h) (en h) 2 0) (fun _ => by norm_num) (by ring), cg (lin k.1 k.1 2 0) (fun t => by ring) (by norm_num; ring), cg k.2 (fun _ => rfl) (by norm_num)⟩

example := primer_3_6 1 one_pos

/-- Primer 3, premik v s.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-3-7
besedilo: »Premik v $s$ za $-1$ pomnoži z $e^{-t}$: $y = e^{-t}(2 - 2\cos 2t + \sin 2t)$.« -/
theorem primer_3_7 (s : ℝ) (h : -1 < s) : HL (fun t => exp (-1 * t) * (2 - 2 * cos (2 * t) + sin (2 * t))) s (2 / (s + 1) - 2 * (s + 1) / ((s + 1) ^ 2 + 4) + 2 / ((s + 1) ^ 2 + 4)) := by
  have k := primer_3_6 (s - -1) (by linarith)
  have := sh (cg (lin (lin k.1 k.2.1 1 (-1)) k.2.2 1 1) (g := fun t => 2 - 2 * cos (2 * t) + sin (2 * t)) (fun t => by ring) rfl)
  exact cg this (fun _ => rfl) (by rw [sub_neg_eq_add]; ring)

example := primer_3_7 0 (by norm_num)

/-- pomozno -/
theorem p38 (x : ℝ) : HasDerivAt (fun t => exp (-1 * t) * (2 - 2 * cos (2 * t) + sin (2 * t))) (exp (-1 * x) * (-2 + 4 * cos (2 * x) + 3 * sin (2 * x))) x ∧
    HasDerivAt (fun t => exp (-1 * t) * (-2 + 4 * cos (2 * t) + 3 * sin (2 * t))) (exp (-1 * x) * (2 + 2 * cos (2 * x) - 11 * sin (2 * x))) x :=
  ⟨((de (-1) x).mul ((((dc 2 x).const_mul 2).const_sub 2).add (di 2 x))).congr_deriv (by simp only [Pi.add_apply]; ring), ((de (-1) x).mul ((((dc 2 x).const_mul 4).const_add (-2)).add ((di 2 x).const_mul 3))).congr_deriv (by simp only [Pi.add_apply]; ring)⟩

/-- Primer 3, preizkus.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-3-8
besedilo: »Preizkus: $y(0) = 2 - 2 + 0 = 0$; $y' = e^{-t}(-2 + 4\cos 2t + 3\sin 2t)$, torej $y'(0) = -2 + 4 = 2$.« -/
theorem primer_3_8 : exp (-1 * 0) * (2 - 2 * cos (2 * 0) + sin (2 * 0)) = 0 ∧
    (∀ x, HasDerivAt (fun t => exp (-1 * t) * (2 - 2 * cos (2 * t) + sin (2 * t))) (exp (-1 * x) * (-2 + 4 * cos (2 * x) + 3 * sin (2 * x))) x) ∧
    exp (-1 * 0) * (-2 + 4 * cos (2 * 0) + 3 * sin (2 * 0)) = 2 := ⟨by norm_num, fun x => (p38 x).1, by norm_num⟩

/-- Primer 3, odgovor: funkcija reši enačbo in izpolni oba pogoja.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-3-9
besedilo: »Odgovor: $y = e^{-t}(2 - 2\cos 2t + \sin 2t)$« -/
theorem primer_3_9 : (∀ x, HasDerivAt (fun t => exp (-1 * t) * (2 - 2 * cos (2 * t) + sin (2 * t))) (exp (-1 * x) * (-2 + 4 * cos (2 * x) + 3 * sin (2 * x))) x) ∧
    (∀ x, HasDerivAt (fun t => exp (-1 * t) * (-2 + 4 * cos (2 * t) + 3 * sin (2 * t))) (exp (-1 * x) * (2 + 2 * cos (2 * x) - 11 * sin (2 * x))) x) ∧
    (∀ x, exp (-1 * x) * (2 + 2 * cos (2 * x) - 11 * sin (2 * x)) + 2 * (exp (-1 * x) * (-2 + 4 * cos (2 * x) + 3 * sin (2 * x))) +
      5 * (exp (-1 * x) * (2 - 2 * cos (2 * x) + sin (2 * x))) = 8 * exp (-1 * x)) ∧
    exp (-1 * 0) * (2 - 2 * cos (2 * 0) + sin (2 * 0)) = 0 ∧ exp (-1 * 0) * (-2 + 4 * cos (2 * 0) + 3 * sin (2 * 0)) = 2 :=
  ⟨fun x => (p38 x).1, fun x => (p38 x).2, fun x => by ring, primer_3_8.1, primer_3_8.2.2⟩

example := primer_3_1 _ _ _ (-1) 9 0 _ (fun x => (p38 x).1) (fun x => (p38 x).2) primer_3_9.2.2.1 primer_3_8.1 primer_3_8.2.2
  (fun t _ => omj (abs_le.mpr ⟨by linarith [cos_le_one (2 * t), neg_one_le_sin (2 * t)], by linarith [neg_one_le_cos (2 * t), sin_le_one (2 * t)]⟩))
  (fun t _ => omj (abs_le.mpr ⟨by linarith [neg_one_le_cos (2 * t), neg_one_le_sin (2 * t)], by linarith [cos_le_one (2 * t), sin_le_one (2 * t)]⟩)) (by norm_num) (by norm_num) (primer_3_7 0 (by norm_num))

/-- pomozno -/
theorem p43 : (∀ x, HasDerivAt (fun t => exp (-2 * t) * (2 * cos (3 * t) + 2 / 3 * sin (3 * t))) (exp (-2 * x) * (-2 * cos (3 * x) - 22 / 3 * sin (3 * x))) x) ∧
    (∀ x, HasDerivAt (fun t => exp (-2 * t) * (-2 * cos (3 * t) - 22 / 3 * sin (3 * t))) (exp (-2 * x) * (-18 * cos (3 * x) + 62 / 3 * sin (3 * x))) x) ∧
    (∀ x, exp (-2 * x) * (-18 * cos (3 * x) + 62 / 3 * sin (3 * x)) + 4 * (exp (-2 * x) * (-2 * cos (3 * x) - 22 / 3 * sin (3 * x))) +
      13 * (exp (-2 * x) * (2 * cos (3 * x) + 2 / 3 * sin (3 * x))) = 0) ∧
    exp (-2 * 0) * (2 * cos (3 * 0) + 2 / 3 * sin (3 * 0)) = 2 ∧ exp (-2 * 0) * (-2 * cos (3 * 0) - 22 / 3 * sin (3 * 0)) = -2 :=
  ⟨fun x => ((de (-2) x).mul (((dc 3 x).const_mul 2).add ((di 3 x).const_mul (2 / 3)))).congr_deriv (by simp only [Pi.add_apply]; ring),
    fun x => ((de (-2) x).mul (((dc 3 x).const_mul (-2)).sub ((di 3 x).const_mul (22 / 3)))).congr_deriv (by simp only [Pi.sub_apply]; ring), fun x => by ring, by norm_num, by norm_num⟩

/-- pomozno -/
theorem s43 (s : ℝ) (h : -2 < s) : HL (fun t => exp (-2 * t) * (2 * cos (3 * t) + 2 / 3 * sin (3 * t))) s ((2 * s + 6) / ((s + 2) ^ 2 + 9)) := by
  have k := cs (a := -2) 3 h
  rw [sub_neg_eq_add] at k
  exact cg (lin k.1 k.2 2 (2 / 3)) (fun t => by ring) (by norm_num; ring)

/-- Primer 4, transformirana enačba za vsako rešitev eksponentnega reda.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-4-1
besedilo: »Transformiramo: $s^2Y - 2s + 2 + 4(sY - 2) + 13Y = 0$.« -/
theorem primer_4_1 (y y' y'' : ℝ → ℝ) (a M s Y : ℝ) (hd : ∀ t, HasDerivAt y (y' t) t) (hd' : ∀ t, HasDerivAt y' (y'' t) t) (he : ∀ t, y'' t + 4 * y' t + 13 * y t = 0)
    (h0 : y 0 = 2) (h1 : y' 0 = -2) (hM : ∀ t ≥ 0, |y t| ≤ M * exp (a * t)) (hM' : ∀ t ≥ 0, |y' t| ≤ M * exp (a * t)) (hs : a < s) (hY : HL y s Y) :
    s ^ 2 * Y - 2 * s + 2 + 4 * (s * Y - 2) + 13 * Y = 0 := by
  have z : HL (fun _ => 0) s 0 := ⟨fun R _ => by simp, by simp⟩
  have k := tr2 hd hd' continuous_const he hM hM' hs hY z
  rw [h0, h1] at k; linear_combination k

/-- Primer 4, transformirana enačba in Y.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-4-2
besedilo: »Izrazimo: $Y = \frac{2s + 6}{s^2 + 4s + 13} = \frac{2s + 6}{(s + 2)^2 + 9}$.« -/
theorem primer_4_2 (s Y : ℝ) : (s ^ 2 * Y - 2 * s + 2 + 4 * (s * Y - 2) + 13 * Y = 0 ↔ Y = (2 * s + 6) / (s ^ 2 + 4 * s + 13)) ∧ (2 * s + 6) / (s ^ 2 + 4 * s + 13) = (2 * s + 6) / ((s + 2) ^ 2 + 9) := by
  have e : s ^ 2 + 4 * s + 13 = (s + 2) ^ 2 + 9 := by ring
  have p : (s + 2) ^ 2 + 9 ≠ 0 := by positivity
  refine ⟨?_, by rw [e]⟩
  rw [e, eq_div_iff p]
  constructor <;> intro h <;> linear_combination h

example := primer_4_1 _ _ _ (-2) 10 0 _ p43.1 p43.2.1 p43.2.2.1 p43.2.2.2.1 p43.2.2.2.2
  (fun t _ => omj (abs_le.mpr ⟨by linarith [neg_one_le_cos (3 * t), neg_one_le_sin (3 * t)], by linarith [cos_le_one (3 * t), sin_le_one (3 * t)]⟩))
  (fun t _ => omj (abs_le.mpr ⟨by linarith [cos_le_one (3 * t), sin_le_one (3 * t)], by linarith [neg_one_le_cos (3 * t), neg_one_le_sin (3 * t)]⟩)) (by norm_num) (s43 0 (by norm_num))

/-- Primer 4, rešitev; funkcija ustreza tudi enačbi in obema pogojema.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#primer-4-3
besedilo: »$2s + 6 = 2(s + 2) + 2$, torej $Y = 2\frac{s + 2}{(s+2)^2 + 9} + \frac23 \cdot \frac{3}{(s+2)^2 + 9}$ in $y = e^{-2t}\left(2\cos 3t + \frac23\sin 3t\right)$; $y(0) = 2$.« -/
theorem primer_4_3 : (∀ s : ℝ, 2 * s + 6 = 2 * (s + 2) + 2 ∧ (2 * s + 6) / ((s + 2) ^ 2 + 9) = 2 * ((s + 2) / ((s + 2) ^ 2 + 9)) + 2 / 3 * (3 / ((s + 2) ^ 2 + 9))) ∧
    (∀ s > -2, HL (fun t => exp (-2 * t) * (2 * cos (3 * t) + 2 / 3 * sin (3 * t))) s ((2 * s + 6) / ((s + 2) ^ 2 + 9))) ∧ exp (-2 * 0) * (2 * cos (3 * 0) + 2 / 3 * sin (3 * 0)) = 2 ∧
    (∀ x, HasDerivAt (fun t => exp (-2 * t) * (2 * cos (3 * t) + 2 / 3 * sin (3 * t))) (exp (-2 * x) * (-2 * cos (3 * x) - 22 / 3 * sin (3 * x))) x) ∧
    (∀ x, HasDerivAt (fun t => exp (-2 * t) * (-2 * cos (3 * t) - 22 / 3 * sin (3 * t))) (exp (-2 * x) * (-18 * cos (3 * x) + 62 / 3 * sin (3 * x))) x) ∧
    (∀ x, exp (-2 * x) * (-18 * cos (3 * x) + 62 / 3 * sin (3 * x)) + 4 * (exp (-2 * x) * (-2 * cos (3 * x) - 22 / 3 * sin (3 * x))) +
      13 * (exp (-2 * x) * (2 * cos (3 * x) + 2 / 3 * sin (3 * x))) = 0) ∧ exp (-2 * 0) * (-2 * cos (3 * 0) - 22 / 3 * sin (3 * 0)) = -2 :=
  ⟨fun s => ⟨by ring, by ring⟩, s43, by norm_num, p43.1, p43.2.1, p43.2.2.1, p43.2.2.2.2⟩

example := primer_4_3.2.1 0 (by norm_num)

/-! ## Pogoste napake -/

/-- Predznak pri polu.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#napaka-pol
besedilo: »Iz $\frac{1}{s + 2}$ nastane $e^{-2t}$, ne $e^{2t}$: pol je $s = -2$« -/
theorem napaka_pol (s : ℝ) (h : 2 < s) : HL (fun t => exp (-2 * t)) s (1 / (s + 2)) ∧ ¬ HL (fun t => exp (2 * t)) s (1 / (s + 2)) := by
  refine ⟨eks (by linarith), fun k => ?_⟩
  have e := tendsto_nhds_unique k.2 (ex h).2
  rw [div_eq_div_iff (by linarith) (by linarith)] at e; linarith

example := napaka_pol 3 (by norm_num)

/-- Pozabljen začetni pogoj.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#napaka-pogoj
besedilo: »$\mathcal{L}\{y'\} = sY$ velja le pri $y(0) = 0$« -/
theorem napaka_pogoj (f f' : ℝ → ℝ) (a M t₀ s F : ℝ) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t)) (hd : ∀ t, HasDerivAt f (f' t) t) (hi : ∀ R, 0 ≤ R → IntervalIntegrable f' volume 0 R)
    (hs : a < s) (hF : HL f s F) : HL f' s (s * F) ↔ f 0 = 0 := by
  have k := odv countable_empty (fun t _ => (hd t).continuousAt.continuousWithinAt) (fun t _ _ => hd t) hi (er0 hM hs) hF
  constructor
  · intro h; linarith [tendsto_nhds_unique h.2 k.2]
  · intro h; rwa [h, sub_zero] at k

example := napaka_pogoj (fun _ => 1) (fun _ => 0) 0 1 0 1 _ (fun _ _ => by simp) (fun t => hasDerivAt_const t 1) (fun _ _ => by simp) one_pos (en one_pos)

/-- Zamenjana sinus in kosinus.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#napaka-sinus
besedilo: »Pri $\frac{2}{s^2 + 4}$ je original $\sin 2t$, ne $2\sin 2t$« -/
theorem napaka_sinus (s : ℝ) (h : 0 < s) : HL (fun t => sin (2 * t)) s (2 / (s ^ 2 + 4)) ∧ ¬ HL (fun t => 2 * sin (2 * t)) s (2 / (s ^ 2 + 4)) := by
  have k := (primer_3_6 s h).2.2
  refine ⟨k, fun k2 => ?_⟩
  have e := tendsto_nhds_unique k2.2 (cg (lin k k 2 0) (g := fun t => 2 * sin (2 * t)) (fun t => by ring) rfl).2
  have : 0 < 2 / (s ^ 2 + 4) := by positivity
  linarith

example := napaka_sinus 1 one_pos

/-- Zapis zamaknjene funkcije.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#napaka-zakasnitev
besedilo: »na primer $u(t - 5)\,t = u(t - 5)\big((t - 5) + 5\big)$« -/
theorem napaka_zakasnitev (t : ℝ) : (if 5 ≤ t then t else 0) = if 5 ≤ t then (t - 5) + 5 else 0 := by rw [sub_add_cancel]

/-- Povzetek: obstoj.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#povzetek-obstoj
besedilo: »$F(s) = \int_0^\infty e^{-st}f(t)\,dt$ obstaja za $s > a$, če je $f$ odsekoma zvezna in eksponentnega reda $a$.« -/
theorem povzetek_obstoj (f : ℝ → ℝ) (a M t₀ : ℝ) (hf : ∀ R, 0 ≤ R → IntervalIntegrable f volume 0 R) (h0 : 0 ≤ t₀) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t)) (s : ℝ) (hs : a < s) :
    ∃ F, HL f s F := ⟨_, ofI (ob hf h0 hM hs) rfl⟩

example := povzetek_obstoj (fun _ => 1) 0 1 0 (fun _ _ => by simp) le_rfl (fun _ _ => by simp) 1 one_pos

/-- Povzetek: tabela.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#povzetek-tabela
besedilo: »Tabela: $1 \mapsto \frac1s$, $t^n \mapsto \frac{n!}{s^{n+1}}$, $e^{at} \mapsto \frac{1}{s-a}$, $\cos\omega t \mapsto \frac{s}{s^2+\omega^2}$, $\sin\omega t \mapsto \frac{\omega}{s^2+\omega^2}$.« -/
theorem povzetek_tabela (n : ℕ) (a w s : ℝ) (h : 0 < s) (ha : a < s) : HL (fun _ => 1) s (1 / s) ∧ HL (fun t => t ^ n) s (n ! / s ^ (n + 1)) ∧ HL (fun t => exp (a * t)) s (1 / (s - a)) ∧
    HL (fun t => cos (w * t)) s (s / (s ^ 2 + w ^ 2)) ∧ HL (fun t => sin (w * t)) s (w / (s ^ 2 + w ^ 2)) := ⟨en h, pw0 n h, ex ha, (cs0 w h).1, (cs0 w h).2⟩

example := povzetek_tabela 1 0 1 1 one_pos one_pos

/-! ## Naloga 1 -/

/-- Naloga 1, slika desne strani.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-1-1
besedilo: »Desno stran zapišemo s stopnico: $f(t) = 10\big(1 - u(t - 5)\big)$, torej $F(s) = \frac{10}{s}\left(1 - e^{-5s}\right)$.« -/
theorem naloga_1_1 : (∀ t : ℝ, (if t < 5 then (10 : ℝ) else 0) = 10 * (1 - if 5 ≤ t then 1 else 0)) ∧ ∀ s : ℝ, 0 < s → HL (fun t => if t < 5 then 10 else 0) s (10 / s * (1 - exp (-(5 * s)))) := by
  have e : ∀ t : ℝ, (if t < 5 then (10 : ℝ) else 0) = 10 * (1 - if 5 ≤ t then 1 else 0) := fun t => by
    rcases lt_or_ge t 5 with h | h
    · rw [ite_eq_left h, ite_eq_right (not_le.mpr h)]; norm_num
    · rw [ite_eq_right (not_lt.mpr h), ite_eq_left h]; norm_num
  exact ⟨e, fun s h => cg (lin (en h) (zak (T := 5) (by norm_num) (en h)) 10 (-10)) (fun t => by rw [e]; ring) (by ring)⟩

example := naloga_1_1.2 1 one_pos

/-- Naloga 1, transformirana enačba.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-1-2
besedilo: »Transformiramo ($c(0) = 0$): $(s + 0{,}2)C = F$, torej $C = \left(1 - e^{-5s}\right)G(s)$ z $G = \frac{10}{s(s + 0{,}2)}$.« -/
theorem naloga_1_2 (s C : ℝ) (h : 0 < s) : (s + 0.2) * C = 10 / s * (1 - exp (-(5 * s))) ↔ C = (1 - exp (-(5 * s))) * (10 / (s * (s + 0.2))) := by
  have p : s + 0.2 ≠ 0 := by positivity
  rw [show (1 - exp (-(5 * s))) * (10 / (s * (s + 0.2))) = 10 / s * (1 - exp (-(5 * s))) / (s + 0.2) by rw [div_mul_eq_div_div]; ring, eq_div_iff p, mul_comm]

example := naloga_1_2 1 0 one_pos

/-- pomozno -/
theorem gg {s : ℝ} (h : 0 < s) : HL (fun t => 50 * (1 - exp (-0.2 * t))) s (50 / s - 50 / (s + 0.2)) :=
  cg (lin (en h) (eks (show -0.2 < s by linarith)) 50 (-50)) (fun t => by ring) (by ring)

/-- Naloga 1, razcep.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-1-3
besedilo: »Razcep: $G = \frac{50}{s} - \frac{50}{s + 0{,}2}$, original $g(t) = 50\left(1 - e^{-0{,}2t}\right)$.« -/
theorem naloga_1_3 (s : ℝ) (h : 0 < s) : 10 / (s * (s + 0.2)) = 50 / s - 50 / (s + 0.2) ∧ HL (fun t => 50 * (1 - exp (-0.2 * t))) s (50 / s - 50 / (s + 0.2)) := by
  have p : s + 0.2 ≠ 0 := by positivity
  refine ⟨?_, gg h⟩
  rw [div_sub_div _ _ h.ne' p]; congr 1; ring

example := naloga_1_3 1 one_pos

/-- Koncentracija v nalogi 1: c(t) = g(t) − u(t − 5) g(t − 5). -/
noncomputable def c (t : ℝ) : ℝ := 50 * (1 - exp (-0.2 * t)) - if 5 ≤ t then 50 * (1 - exp (-0.2 * (t - 5))) else 0

/-- Naloga 1, original.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-1-4
besedilo: »Po premiku v $t$: $c(t) = g(t) - u(t - 5)\,g(t - 5)$.« -/
theorem naloga_1_4 (s : ℝ) (h : 0 < s) : HL c s ((1 - exp (-(5 * s))) * (50 / s - 50 / (s + 0.2))) :=
  cg (lin (gg h) (zak (T := 5) (by norm_num) (gg h)) 1 (-1)) (fun t => by unfold c; ring) (by ring)

example := naloga_1_4 1 one_pos

/-- pomozno -/
theorem c1 {t : ℝ} (h : t < 5) : c t = 50 * (1 - exp (-0.2 * t)) := by unfold c; rw [ite_eq_right (not_le.mpr h), sub_zero]

/-- pomozno -/
theorem c2 {t : ℝ} (h : 5 ≤ t) : c t = 50 * (exp (-0.2 * (t - 5)) - exp (-0.2 * t)) ∧ c t = 50 * (exp 1 - 1) * exp (-0.2 * t) := by
  have e : exp (-0.2 * (t - 5)) = exp 1 * exp (-0.2 * t) := by rw [← Real.exp_add]; congr 1; ring
  have a : c t = 50 * (exp (-0.2 * (t - 5)) - exp (-0.2 * t)) := by unfold c; rw [ite_eq_left h]; ring
  exact ⟨a, by rw [a, e]; ring⟩

/-- Naloga 1, prvi odsek.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-1-5
besedilo: »Za $0 \le t < 5$: $c = 50\left(1 - e^{-0{,}2t}\right)$, koncentracija raste.« -/
theorem naloga_1_5 : (∀ t, 0 ≤ t → t < 5 → c t = 50 * (1 - exp (-0.2 * t))) ∧ StrictMonoOn c (Ico 0 5) := by
  refine ⟨fun t _ h => c1 h, fun x hx y hy h => ?_⟩
  rw [c1 hx.2, c1 hy.2]
  have := Real.exp_lt_exp.mpr (show -0.2 * y < -0.2 * x by linarith)
  linarith

example := naloga_1_5.1 0 le_rfl (by norm_num)

/-- pomozno -/
theorem cpad {x y : ℝ} (hx : 5 ≤ x) (h : x < y) : c y < c x := by
  rw [(c2 hx).2, (c2 (hx.trans h.le)).2]
  have := Real.exp_lt_exp.mpr (show -0.2 * y < -0.2 * x by linarith)
  have p : 0 < 50 * (exp 1 - 1) := by linarith [Real.exp_one_gt_d9]
  exact mul_lt_mul_of_pos_left this p

/-- Naloga 1, drugi odsek.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-1-6
besedilo: »Za $t \ge 5$: $c = 50\left(e^{-0{,}2(t-5)} - e^{-0{,}2t}\right) = 50(e - 1)e^{-0{,}2t}$, koncentracija pada.« -/
theorem naloga_1_6 : (∀ t, 5 ≤ t → c t = 50 * (exp (-0.2 * (t - 5)) - exp (-0.2 * t)) ∧ c t = 50 * (exp 1 - 1) * exp (-0.2 * t)) ∧ StrictAntiOn c (Ici 5) :=
  ⟨fun _ => c2, fun _ hx _ _ h => cpad hx h⟩

example := naloga_1_6.1 5 le_rfl

/-- pomozno -/
theorem c5 : c 5 = 50 * (1 - exp (-1)) := by
  rw [(c2 le_rfl).1]; norm_num

/-- pomozno -/
theorem e1 : 0.3678 < exp (-1) ∧ exp (-1) < 0.3679 := by
  have a := Real.exp_one_gt_d9
  have b := Real.exp_one_lt_d9
  rw [Real.exp_neg]
  constructor
  · rw [lt_inv_comm₀ (by norm_num) (by positivity)]; norm_num at b ⊢; linarith
  · rw [inv_lt_comm₀ (by positivity) (by norm_num)]; norm_num at a ⊢; linarith

/-- Naloga 1, največja koncentracija.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-1-7
besedilo: »Največja je ob $t = 5$: $c_{\max} = 50\left(1 - e^{-1}\right) = 31{,}6\,\mathrm{mg/L}$; obe formuli se tam ujemata, $c$ je zvezna.« -/
theorem naloga_1_7 : (∀ t, 0 ≤ t → c t ≤ c 5) ∧ c 5 = 50 * (1 - exp (-1)) ∧ |50 * (1 - exp (-1)) - 31.6| < 0.05 ∧ Continuous c := by
  have h := e1
  refine ⟨fun t _ => ?_, c5, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  · rcases lt_or_ge t 5 with h1 | h1
    · rw [c1 h1, c5]
      have := Real.exp_lt_exp.mpr (show -1 < -0.2 * t by linarith)
      linarith
    · rcases h1.eq_or_lt with h2 | h2
      · rw [← h2]
      · exact (cpad le_rfl h2).le
  · unfold c
    refine Continuous.sub (by fun_prop) (Continuous.if_le (by fun_prop) continuous_const continuous_const continuous_id fun t ht => ?_)
    rw [← ht]; norm_num

example := naloga_1_7.1 0 le_rfl

/-- pomozno -/
theorem c10 : c 10 = 50 * (exp 1 - 1) * exp (-2) ∧ |c 10 - 11.6| < 0.05 := by
  have a : c 10 = 50 * (exp 1 - 1) * exp (-2) := by rw [(c2 (by norm_num)).2]; norm_num
  refine ⟨a, ?_⟩
  have h := e1
  have e : 50 * (exp 1 - 1) * exp (-2) = 50 * (exp (-1) - exp (-1) ^ 2) := by
    have : exp 1 * exp (-1) = 1 := by rw [← Real.exp_add]; norm_num
    rw [show (-2 : ℝ) = -1 + -1 by norm_num, Real.exp_add]; linear_combination 50 * exp (-1) * this
  rw [a, e, abs_lt]; constructor <;> nlinarith

/-- Naloga 1, po desetih dneh.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-1-8
besedilo: »Po $10$ dneh: $c = 50(e - 1)e^{-2} = 11{,}6\,\mathrm{mg/L}$.« -/
theorem naloga_1_8 : c 10 = 50 * (exp 1 - 1) * exp (-2) ∧ |c 10 - 11.6| < 0.05 := c10

/-- Naloga 1, odgovor; c res ustreza enačbi in c(0) = 0.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-1-9
besedilo: »Odgovor: $c$ raste do $31{,}6\,\mathrm{mg/L}$ ob koncu izpusta, nato eksponentno pojema; po $10$ dneh je $11{,}6\,\mathrm{mg/L}$.« -/
theorem naloga_1_9 : StrictMonoOn c (Ico 0 5) ∧ |c 5 - 31.6| < 0.05 ∧ (∀ t, 5 ≤ t → c t = 50 * (exp 1 - 1) * exp (-0.2 * t)) ∧ |c 10 - 11.6| < 0.05 ∧ c 0 = 0 ∧
    ∀ t, t ≠ 5 → HasDerivAt c ((if t < 5 then 10 else 0) - 0.2 * c t) t := by
  refine ⟨naloga_1_5.2, by rw [c5]; exact naloga_1_7.2.2.1, fun t h => (c2 h).2, c10.2, by rw [c1 (by norm_num)]; norm_num, fun t ht => ?_⟩
  rcases lt_or_gt_of_ne ht with h | h
  · rw [ite_eq_left h, c1 h]
    have k := ((de (-0.2) t).const_sub 1).const_mul 50
    refine (k.congr_deriv (by ring)).congr_of_eventuallyEq ?_
    filter_upwards [Iio_mem_nhds h] with x hx using c1 hx
  · rw [ite_eq_right (not_lt.mpr h.le), (c2 h.le).2]
    refine (((de (-0.2) t).const_mul (50 * (exp 1 - 1))).congr_deriv (by ring)).congr_of_eventuallyEq ?_
    filter_upwards [Ioi_mem_nhds h] with x hx using (c2 (le_of_lt hx)).2

example := naloga_1_9.2.2.1 5 le_rfl

/-! ## Nalogi 2 in 3 -/

/-- Naloga 2, transformirana enačba za vsako rešitev eksponentnega reda.
izpolnljivo: ročno – rešitev (1 − t + t²)e^t iz točke 5 izpolni vse pogoje z a = 2 in dovolj velikim M
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-2-1
besedilo: »Transformiramo: $s^2Y - s - 2(sY - 1) + Y = \frac{2}{s - 1}$.« -/
theorem naloga_2_1 (y y' y'' : ℝ → ℝ) (a M s Y : ℝ) (hd : ∀ t, HasDerivAt y (y' t) t) (hd' : ∀ t, HasDerivAt y' (y'' t) t) (he : ∀ t, y'' t + -2 * y' t + 1 * y t = 2 * exp (1 * t))
    (h0 : y 0 = 1) (h1 : y' 0 = 0) (hM : ∀ t ≥ 0, |y t| ≤ M * exp (a * t)) (hM' : ∀ t ≥ 0, |y' t| ≤ M * exp (a * t)) (hs : a < s) (hs1 : 1 < s) (hY : HL y s Y) :
    s ^ 2 * Y - s - 2 * (s * Y - 1) + Y = 2 / (s - 1) := by
  have k := tr2 hd hd' (by fun_prop) he hM hM' hs hY (cg (lin (ex hs1) (ex hs1) 2 0) (g := fun t => 2 * exp (1 * t)) (G := 2 / (s - 1)) (fun t => by ring) (by ring))
  rw [h0, h1] at k; linear_combination k

/-- Naloga 2, Y.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-2-2
besedilo: »Ker je $s^2 - 2s + 1 = (s - 1)^2$: $Y = \frac{s - 2}{(s - 1)^2} + \frac{2}{(s - 1)^3}$.« -/
theorem naloga_2_2 (s Y : ℝ) (h : s - 1 ≠ 0) : s ^ 2 - 2 * s + 1 = (s - 1) ^ 2 ∧ (s ^ 2 * Y - s - 2 * (s * Y - 1) + Y = 2 / (s - 1) ↔ Y = (s - 2) / (s - 1) ^ 2 + 2 / (s - 1) ^ 3) := by
  refine ⟨by ring, ?_⟩
  rw [show (s - 2) / (s - 1) ^ 2 + 2 / (s - 1) ^ 3 = ((s - 2) * (s - 1) + 2) / (s - 1) ^ 3 by field_simp, eq_div_iff h, eq_div_iff (pow_ne_zero 3 h)]
  constructor <;> intro e <;> linear_combination e

example := naloga_2_2 0 0 (by norm_num)

/-- Naloga 2, zapis števca.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-2-3
besedilo: »Števec zapišemo kot $s - 2 = (s - 1) - 1$: $Y = \frac{1}{s - 1} - \frac{1}{(s - 1)^2} + \frac{2}{(s - 1)^3}$.« -/
theorem naloga_2_3 (s : ℝ) (h : s - 1 ≠ 0) : s - 2 = (s - 1) - 1 ∧ (s - 2) / (s - 1) ^ 2 + 2 / (s - 1) ^ 3 = 1 / (s - 1) - 1 / (s - 1) ^ 2 + 2 / (s - 1) ^ 3 := by
  refine ⟨by ring, ?_⟩
  field_simp; ring

example := naloga_2_3 0 (by norm_num)

/-- Naloga 2, originali.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-2-4
besedilo: »Iz $\mathcal{L}\{t^ne^{t}\} = \frac{n!}{(s - 1)^{n+1}}$: $\frac{1}{(s-1)^2} \mapsto te^t$, $\frac{2}{(s-1)^3} \mapsto t^2e^t$.« -/
theorem naloga_2_4 (s : ℝ) (h : 1 < s) : (∀ n : ℕ, HL (fun t => t ^ n * exp (1 * t)) s (n ! / (s - 1) ^ (n + 1))) ∧ HL (fun t => t * exp t) s (1 / (s - 1) ^ 2) ∧ HL (fun t => t ^ 2 * exp t) s (2 / (s - 1) ^ 3) :=
  ⟨fun n => pw n h, cg (pw 1 h) (fun t => by simp) (by simp), cg (pw 2 h) (fun t => by simp) (by simp)⟩

example := naloga_2_4 2 (by norm_num)

/-- Naloga 2, original vsote.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-2-5
besedilo: »$y = e^t(1 - t + t^2)$.« -/
theorem naloga_2_5 (s : ℝ) (h : 1 < s) : HL (fun t => exp t * (1 - t + t ^ 2)) s (1 / (s - 1) - 1 / (s - 1) ^ 2 + 2 / (s - 1) ^ 3) := by
  have k := naloga_2_4 s h
  exact cg (lin (lin (ex h) k.2.1 1 (-1)) k.2.2 1 1) (fun t => by rw [one_mul t]; ring) (by ring)

example := naloga_2_5 2 (by norm_num)

/-- Naloga 2, preizkus.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-2-6
besedilo: »Preizkus: $y' = e^t(t^2 + t)$, $y'' = e^t(t^2 + 3t + 1)$; $y'' - 2y' + y = 2e^t$, $y(0) = 1$, $y'(0) = 0$.« -/
theorem naloga_2_6 : (∀ x, HasDerivAt (fun t => exp t * (1 - t + t ^ 2)) (exp x * (x ^ 2 + x)) x) ∧ (∀ x, HasDerivAt (fun t => exp t * (t ^ 2 + t)) (exp x * (x ^ 2 + 3 * x + 1)) x) ∧
    (∀ x, exp x * (x ^ 2 + 3 * x + 1) - 2 * (exp x * (x ^ 2 + x)) + exp x * (1 - x + x ^ 2) = 2 * exp x) ∧ exp 0 * (1 - 0 + 0 ^ 2) = 1 ∧ exp 0 * (0 ^ 2 + 0) = 0 := by
  refine ⟨fun x => ?_, fun x => ?_, fun x => by ring, by norm_num, by norm_num⟩
  · exact ((Real.hasDerivAt_exp x).mul (((hasDerivAt_id x).const_sub 1).add (hasDerivAt_pow 2 x))).congr_deriv (by simp; ring)
  · exact ((Real.hasDerivAt_exp x).mul ((hasDerivAt_pow 2 x).add (hasDerivAt_id x))).congr_deriv (by simp; ring)

/-- Naloga 2, odgovor.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-2-7
besedilo: »Odgovor: $y = (1 - t + t^2)e^t$« -/
theorem naloga_2_7 : ∃ y' y'' : ℝ → ℝ, (∀ x, HasDerivAt (fun t => (1 - t + t ^ 2) * exp t) (y' x) x) ∧ (∀ x, HasDerivAt y' (y'' x) x) ∧
    (∀ x, y'' x - 2 * y' x + (1 - x + x ^ 2) * exp x = 2 * exp x) ∧ (1 - 0 + 0 ^ 2) * exp 0 = 1 ∧ y' 0 = 0 := by
  refine ⟨_, _, fun x => ?_, naloga_2_6.2.1, fun x => by ring, by norm_num, by norm_num⟩
  have := naloga_2_6.1 x
  simpa only [mul_comm (exp _)] using this

/-- Naloga 3, izrek o obstoju.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-3-1
besedilo: »Izrek: če je $f$ odsekoma zvezna na $[0, \infty)$ in $|f(t)| \le Me^{at}$ za $t \ge t_0$, potem $\int_0^\infty e^{-st}f\,dt$ absolutno konvergira za vsak $s > a$.« -/
theorem naloga_3_1 (f : ℝ → ℝ) (a M t₀ : ℝ) (hf : ∀ R, 0 ≤ R → IntervalIntegrable f volume 0 R) (h0 : 0 ≤ t₀) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t)) (s : ℝ) (hs : a < s) :
    IntegrableOn (fun t => |exp (-(s * t)) * f t|) (Ioi 0) := (ob hf h0 hM hs).abs

example := naloga_3_1 (fun _ => 1) 0 1 0 (fun _ _ => by simp) le_rfl (fun _ _ => by simp) 1 one_pos

/-- Naloga 3, ocena in integral majorante.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-3-2
besedilo: »za $t \ge t_0$ je $|e^{-st}f| \le Me^{-(s-a)t}$ in $\int_{t_0}^\infty Me^{-(s-a)t}\,dt = \frac{M}{s - a}e^{-(s-a)t_0} < \infty$. Po primerjalnem kriteriju integral konvergira« -/
theorem naloga_3_2 (f : ℝ → ℝ) (a M t₀ s : ℝ) (hf : ∀ R, 0 ≤ R → IntervalIntegrable f volume 0 R) (h0 : 0 ≤ t₀) (hM : ∀ t ≥ t₀, |f t| ≤ M * exp (a * t)) (hs : a < s) :
    (∀ t ≥ t₀, |exp (-(s * t)) * f t| ≤ M * exp (-(s - a) * t)) ∧ ∫ t in Ioi t₀, M * exp (-(s - a) * t) = M / (s - a) * exp (-(s - a) * t₀) ∧ ∃ F, HL f s F := by
  refine ⟨fun t ht => ?_, ?_, _, ofI (ob hf h0 hM hs) rfl⟩
  · rw [abs_mul, abs_of_pos (exp_pos _)]
    refine (mul_le_mul_of_nonneg_left (hM t ht) (exp_pos _).le).trans_eq ?_
    rw [mul_left_comm, ← Real.exp_add]; congr 2; ring
  · rw [integral_const_mul, integral_exp_mul_Ioi (by linarith), neg_div_neg_eq]; ring

example := naloga_3_2 (fun _ => 1) 0 1 0 1 (fun _ _ => by simp) le_rfl (fun _ _ => by simp) one_pos

/-- Naloga 3, zapis integranda.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-3-3
besedilo: »Za $f = e^{t^2}$ in poljuben $s$ je $e^{-st}e^{t^2} = e^{t(t - s)}$.« -/
theorem naloga_3_3 (s t : ℝ) : exp (-(s * t)) * exp (t ^ 2) = exp (t * (t - s)) := by rw [← Real.exp_add]; congr 1; ring

/-- Naloga 3, ocena integranda.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-3-4
besedilo: »Za $t \ge s + 1$ (in $t \ge 1$) je $t(t - s) \ge t \ge 1$, zato je integrand $\ge e$ na neomejenem intervalu.« -/
theorem naloga_3_4 (s t : ℝ) (h : s + 1 ≤ t) (h1 : 1 ≤ t) : t ≤ t * (t - s) ∧ exp 1 ≤ exp (t * (t - s)) := by
  have : t ≤ t * (t - s) := by nlinarith
  exact ⟨this, Real.exp_le_exp.mpr (h1.trans this)⟩

example := naloga_3_4 0 1 (by norm_num) le_rfl

/-- Naloga 3, divergenca.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-3-5
besedilo: »Integral divergira za vsak $s$.« -/
theorem naloga_3_5 (s : ℝ) : ¬ ∃ F, HL (fun t => exp (t ^ 2)) s F := fun ⟨_, h⟩ => dvig h

/-- pomozno -/
theorem nered (a M t₀ : ℝ) : ¬ ∀ t ≥ t₀, |exp (t ^ 2)| ≤ M * exp (a * t) := fun h => by
  have c : Continuous fun t : ℝ => exp (t ^ 2) := by fun_prop
  exact dvig (ofI (ob (s := a + 1) (fun R _ => c.intervalIntegrable 0 R) (le_max_right t₀ 0) (fun t ht => h t ((le_max_left _ _).trans ht)) (lt_add_one a)) rfl)

/-- Naloga 3, odgovor.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#naloga-3-6
besedilo: »$\mathcal{L}\{e^{t^2}\}$ ne obstaja; funkcija ni eksponentnega reda« -/
theorem naloga_3_6 : (∀ s, ¬ ∃ F, HL (fun t => exp (t ^ 2)) s F) ∧ ∀ a M t₀ : ℝ, ¬ ∀ t ≥ t₀, |exp (t ^ 2)| ≤ M * exp (a * t) := ⟨naloga_3_5, nered⟩

/-! ## Preverjanje -/

/-- 1/(s²(s² + 1)) je slika konvolucije t * sin t, ki je enaka t − sin t.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#slika-t-sin
besedilo: »Primer: $\frac{1}{s^2(s^2+1)}$ je slika $t * \sin t = t - \sin t$.« -/
theorem slika_t_sin (s : ℝ) (h : 0 < s) : (∀ t : ℝ, ∫ τ in (0 : ℝ)..t, τ * sin (t - τ) = t - sin t) ∧
    HL (fun t => ∫ τ in (0 : ℝ)..t, τ * sin (t - τ)) s (1 / (s ^ 2 * (s ^ 2 + 1))) ∧ HL (fun t => t - sin t) s (1 / (s ^ 2 * (s ^ 2 + 1))) := by
  have c : ∀ t : ℝ, ∫ τ in (0 : ℝ)..t, τ * sin (t - τ) = t - sin t := fun t => by
    have hd : ∀ τ ∈ uIcc 0 t, HasDerivAt (fun τ => τ * cos (t - τ) + sin (t - τ)) (τ * sin (t - τ)) τ := fun τ _ => by
      have h1 := (hasDerivAt_id τ).const_sub t
      refine (((hasDerivAt_id τ).mul h1.cos).add h1.sin).congr_deriv ?_
      simp only [id]; ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (Continuous.intervalIntegrable (by fun_prop) _ _)]
    simp
  have k := lin (tabela_2 1 s h) (cs0 1 h).2 1 (-1)
  have e1 : (fun t : ℝ => 1 * t ^ 1 + -1 * sin (1 * t)) = fun t => t - sin t := by funext t; simp; ring
  have e2 : 1 * ((Nat.factorial 1 : ℝ) / s ^ (1 + 1)) + -1 * (1 / (s ^ 2 + 1 ^ 2)) = 1 / (s ^ 2 * (s ^ 2 + 1)) := by
    have : s ^ 2 + 1 ≠ 0 := by positivity
    simp only [Nat.factorial_one, Nat.cast_one, one_pow]
    field_simp; ring
  rw [e1, e2] at k
  exact ⟨c, by simp only [c]; exact k, k⟩

example := slika_t_sin 1 one_pos

/-- Kviz 1, polinom.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-1-a
besedilo: »$\mathcal{L}\{t^5\} = \frac{120}{s^6}$« -/
theorem kviz_1_a (s : ℝ) (h : 0 < s) : HL (fun t => t ^ 5) s (120 / s ^ 6) := cg (pw0 5 h) (fun _ => rfl) (by norm_num [Nat.factorial])

example := kviz_1_a 1 one_pos

/-- Kviz 1, dušeni kosinus.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-1-b
besedilo: »Je eksponentnega reda $3$; slika obstaja za $s > 3$.« -/
theorem kviz_1_b : (∀ t : ℝ, |exp (3 * t) * cos t| ≤ 1 * exp (3 * t)) ∧ ∀ s > 3, ∃ F, HL (fun t => exp (3 * t) * cos t) s F := by
  refine ⟨fun t => ?_, fun s h => ⟨_, cg (cs 1 h).1 (fun t => by rw [one_mul]) rfl⟩⟩
  rw [abs_mul, abs_of_pos (exp_pos _), one_mul]; exact mul_le_of_le_one_right (exp_pos _).le (abs_cos_le_one t)

example := kviz_1_b.2 4 (by norm_num)

/-- Kviz 1, stopnica.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-1-c
besedilo: »slika je $\frac{e^{-2s}}{s}$« -/
theorem kviz_1_c (s : ℝ) (h : 0 < s) : HL (fun t => if 2 ≤ t then 1 else 0) s (exp (-(2 * s)) / s) := cg (zak (by norm_num) (en h)) (fun _ => rfl) (by ring)

example := kviz_1_c 1 one_pos

/-- Kviz 1, razlaga.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-1
besedilo: »$e^{t^2}$ raste hitreje od vsake $e^{at}$, zato integral $\int_0^\infty e^{t^2 - st}\,dt$ divergira za vsak $s$.« -/
theorem kviz_1 : (∀ a M t₀ : ℝ, ¬ ∀ t ≥ t₀, |exp (t ^ 2)| ≤ M * exp (a * t)) ∧ ∀ s, ¬ ∃ F, HL (fun t => exp (t ^ 2)) s F := ⟨nered, naloga_3_5⟩

/-- Kviz 2, vrednost slike v 0 ni f(0).
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-2-a
besedilo: »To je $F(0) = 2 + \frac13$, ne $f(0)$; vrednost slike pri $s = 0$ ni začetna vrednost originala.« -/
theorem kviz_2_a : (4 / (0 + 2) - 1 / (0 - 3) : ℝ) = 2 + 1 / 3 ∧ (2 + 1 / 3 : ℝ) ≠ 4 * exp (-2 * 0) - exp (3 * 0) := by norm_num

/-- Kviz 2, razlaga.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-2
besedilo: »$f(t) = 4e^{-2t} - e^{3t}$, torej $f(0) = 4 - 1 = 3$.« -/
theorem kviz_2 : (∀ s > 3, HL (fun t => 4 * exp (-2 * t) - exp (3 * t)) s (4 / (s + 2) - 1 / (s - 3))) ∧ 4 * exp (-2 * 0) - exp (3 * 0) = 4 - 1 ∧ (4 - 1 : ℝ) = 3 :=
  ⟨fun s h => cg (lin (eks (show -2 < s by linarith)) (ex h) 4 (-1)) (fun t => by ring) (by ring), by norm_num, by norm_num⟩

example := kviz_2.1 4 (by norm_num)

/-- Kviz 4, korak 2.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-4-b
besedilo: »Iz $(s - 3)Y = 2$ res sledi $Y = \frac{2}{s - 3}$.« -/
theorem kviz_4_b (s Y : ℝ) (h : s - 3 ≠ 0) : (s - 3) * Y = 2 ↔ Y = 2 / (s - 3) := by rw [eq_div_iff h, mul_comm]

example := kviz_4_b 0 0 (by norm_num)

/-- Kviz 4, preizkus.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-4-c
besedilo: »Preizkus: $y = 2e^{-3t}$ da $y' - 3y = -12e^{-3t} \ne 0$.« -/
theorem kviz_4_c (t : ℝ) : HasDerivAt (fun t => 2 * exp (-3 * t)) (-6 * exp (-3 * t)) t ∧ -6 * exp (-3 * t) - 3 * (2 * exp (-3 * t)) = -12 * exp (-3 * t) ∧ -12 * exp (-3 * t) ≠ 0 :=
  ⟨((de (-3) t).const_mul 2).congr_deriv (by ring), by ring, mul_ne_zero (by norm_num) (exp_pos _).ne'⟩

/-- Kviz 4, razlaga.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-4
besedilo: »Pol je $s = 3$, zato $\frac{2}{s - 3} \mapsto 2e^{3t}$« -/
theorem kviz_4 (s : ℝ) (h : 3 < s) : HL (fun t => 2 * exp (3 * t)) s (2 / (s - 3)) := cg (lin (ex h) (ex h) 2 0) (fun t => by ring) (by ring)

example := kviz_4 4 (by norm_num)

/-- Kviz 5, razlaga.
trditev: UNI-ULFS-INTFOUR/laplaceova-transformacija#kviz-5
besedilo: »$q(t) = q_0\big(u(t - 2) - u(t - 6)\big)$, slika stopnice $u(t - T)$ je $\frac{e^{-Ts}}{s}$.« -/
theorem kviz_5 (q s : ℝ) (h : 0 < s) : (∀ T, 0 ≤ T → HL (fun t => if T ≤ t then 1 else 0) s (exp (-(T * s)) / s)) ∧
    HL (fun t => q * ((if 2 ≤ t then 1 else 0) - if 6 ≤ t then 1 else 0)) s (q / s * (exp (-(2 * s)) - exp (-(6 * s)))) := by
  have k : ∀ T, 0 ≤ T → HL (fun t => if T ≤ t then 1 else 0) s (exp (-(T * s)) / s) := fun T hT => cg (zak hT (en h)) (fun _ => rfl) (by ring)
  exact ⟨k, cg (lin (k 2 (by norm_num)) (k 6 (by norm_num)) q (-q)) (fun t => by ring) (by ring)⟩

example := (kviz_5 1 1 one_pos).1 1 zero_le_one

end Evklid.Lekcije.UNI_ULFS_INTFOUR.LaplaceovaTransformacija
