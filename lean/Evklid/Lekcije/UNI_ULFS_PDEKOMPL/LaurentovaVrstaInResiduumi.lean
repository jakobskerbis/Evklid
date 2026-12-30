/-
vir: content/lessons/UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi.md
sha256: 0a90387bc8c0827a1592f83105180cc315d096294fa16de8a93cecf6c0ea3864
Model: `Laur f a r R c`: na kolobarju r < |z − a| < R (R : EReal, lahko ∞) je f(z) vsota Σ cₙ(z − a)ⁿ po n ∈ ℤ (`HasSum`). `Res f a ρ`: ρ je c₋₁ v taki vrsti na nekem kolobarju 0 < |z − a| < R
(residuum je enoličen: `res_en`). `Odpr`, `Pol f a m`, `Bist`: odpravljiva singularnost, pol stopnje m, bistvena singularnost po glavnem delu te vrste. Holomorfna na množici pomeni kompleksno odvedljiva v
vsaki njeni točki. Vrednost f v singularnosti ni pomembna (v Leanu je 1/0 = 0). Sklenjene krivulje so v dokazih krožnice (`∮ z in C(a, r)`, pozitivna smer) in pot iz daljice [−M, M] in loka
z = Me^{it}, 0 ≤ t ≤ π, nad njo (`Pot f M`, lok je `Lok f M`); splošne odsekoma gladke krivulje niso obravnavane. `Zg Q` so ničle polinoma Q v zgornji polravnini. Integral po ℝ je Lebesgueov z dokazano
integrabilnostjo, pri razliki stopenj 1 in pri (sin x)/x je limita integralov po [−M, M]. Enote so izpuščene. Predpostavke modela: Blasiusova formula, oblika toka in spektra.
Približki so dokazani z mejo polovice zadnjega zapisanega mesta.
Ni v Leanu: Cauchyjev izrek in izrek o residuih za poljubno enostavno sklenjeno krivuljo (tudi rezanje območja iz dokaza), absolutna nekonvergenca pri razliki stopenj 1, splošni Cauchyjev integral z zapisom
z(t), inverzna Laplaceova transformacija in druge uporabe v stroki, povprečna oddaljenost kometa po času, skice in risbe, seznam za izpit.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFS_PDEKOMPL.LaurentovaVrstaInResiduumi

open Filter Topology Set MeasureTheory
open Complex (I)
open scoped Nat

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
/-- Na kolobarju r < |z − a| < R (R je lahko ∞) je f(z) vsota Laurentove vrste s koeficienti c n, n ∈ ℤ. -/
def Laur (f : ℂ → ℂ) (a : ℂ) (r : ℝ) (R : EReal) (c : ℤ → ℂ) : Prop := ∀ z : ℂ, r < ‖z - a‖ → (‖z - a‖ : EReal) < R → HasSum (fun n : ℤ => c n * (z - a) ^ n) (f z)
/-- Residuum funkcije f v točki a je ρ: koeficient c₋₁ Laurentove vrste na nekem kolobarju 0 < |z − a| < R. -/
def Res (f : ℂ → ℂ) (a ρ : ℂ) : Prop := ∃ R : ℝ, 0 < R ∧ ∃ c, Laur f a 0 R c ∧ c (-1) = ρ
/-- Odpravljiva singularnost: glavni del vrste tik okoli a je prazen. -/
def Odpr (f : ℂ → ℂ) (a : ℂ) : Prop := ∃ R : ℝ, 0 < R ∧ ∃ c, Laur f a 0 R c ∧ ∀ n < 0, c n = 0
/-- Pol stopnje m: c₋ₘ ≠ 0, koeficienti z nižjim indeksom so 0. -/
def Pol (f : ℂ → ℂ) (a : ℂ) (m : ℕ) : Prop := 1 ≤ m ∧ ∃ R : ℝ, 0 < R ∧ ∃ c, Laur f a 0 R c ∧ c (-m) ≠ 0 ∧ ∀ n < -(m : ℤ), c n = 0
/-- Bistvena singularnost: glavni del je neskončen. -/
def Bist (f : ℂ → ℂ) (a : ℂ) : Prop := ∃ R : ℝ, 0 < R ∧ ∃ c, Laur f a 0 R c ∧ {n : ℤ | n < 0 ∧ c n ≠ 0}.Infinite
/-! ## Pomožni izreki: vrste in integrali po krožnici -/
/-- pomozno -/ theorem tpi : (2 * Real.pi * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
/-- Vrsto z enakomerno konvergenco integriramo členoma.
pomozno -/
theorem menj {ι : Type*} [Countable ι] {F : ι → ℂ → ℂ} {G : ℂ → ℂ} {u : ι → ℝ} {a : ℂ} {s : ℝ} (hs : 0 ≤ s) (hu : Summable u) (hc : ∀ n, ContinuousOn (F n) (Metric.sphere a s))
    (hb : ∀ n, ∀ z ∈ Metric.sphere a s, ‖F n z‖ ≤ u n) (hG : ∀ z ∈ Metric.sphere a s, HasSum (fun n => F n z) (G z)) : HasSum (fun n => ∮ z in C(a, s), F n z) (∮ z in C(a, s), G z) := by
  have t := (tendstoUniformlyOn_tsum hu hb).tendsto_circleIntegral_of_continuousOn hs (Eventually.of_forall fun S => continuousOn_finsetSum _ fun n _ => hc n); rw [circleIntegral.integral_congr hs fun z hz => (hG z hz).tsum_eq] at t; (refine t.congr fun S => ?_); exact circleIntegral.integral_fun_sum fun n _ => (hc n).circleIntegrable hs
/-- pomozno -/ theorem nesf {a z : ℂ} {s : ℝ} (hs : 0 < s) (hz : z ∈ Metric.sphere a s) : z - a ≠ 0 := by rw [mem_sphere_iff_norm] at hz; rw [← norm_pos_iff, hz]; exact hs
/-- pomozno -/ theorem zc {a : ℂ} {s : ℝ} (hs : 0 < s) (n : ℤ) : ContinuousOn (fun z => (z - a) ^ n) (Metric.sphere a s) := fun z hz => by have : ContinuousAt (fun z => (z - a) ^ n) z := ContinuousAt.zpow₀ (by fun_prop) n (.inl (nesf hs hz)); exact this.continuousWithinAt
/-- Integral potence po krožnici s središčem a.
pomozno -/
theorem ipot (a : ℂ) {s : ℝ} (hs : 0 < s) (n : ℤ) : (∮ z in C(a, s), (z - a) ^ n) = if n = -1 then 2 * Real.pi * I else 0 := by
  split_ifs with h
  · rw [h]; simp only [zpow_neg_one]; exact circleIntegral.integral_sub_center_inv a hs.ne'
  · exact circleIntegral.integral_sub_zpow_of_ne h a a s
/-- Koeficienti iz vrste: integral f(z)(z − a)^(−n−1) po krožnici v kolobarju je 2πi c n.
pomozno -/
theorem koe {f : ℂ → ℂ} {a : ℂ} {r s : ℝ} {R : EReal} {c : ℤ → ℂ} (h : Laur f a r R c) (hs : 0 < s) (h1 : r < s) (h2 : (s : EReal) < R) (n : ℤ) :
    (∮ z in C(a, s), f z / (z - a) ^ (n + 1)) = 2 * Real.pi * I * c n := by
  (have e : ‖(a + s : ℂ) - a‖ = s := by simp [abs_of_pos hs]); have b := (h (a + s) (by rw [e]; exact h1) (by rw [e]; exact h2)).summable.norm.mul_right (s ^ (-(n + 1)))
  have k := menj (a := a) (F := fun m z => c m * (z - a) ^ (m - (n + 1))) (G := fun z => f z / (z - a) ^ (n + 1)) hs.le b (fun m => continuousOn_const.mul (zc hs _)) (fun m z hz => ?_) fun z hz => ?_
  · refine k.unique ?_
    have q : ∀ m, (∮ z in C(a, s), c m * (z - a) ^ (m - (n + 1))) = if m = n then 2 * Real.pi * I * c n else 0 := fun m => by
      rw [circleIntegral.integral_const_mul, ipot a hs]; by_cases hm : m = n
      · subst hm; simp; ring
      · rw [ite_eq_right hm, ite_eq_right (by omega), mul_zero]
    simp only [q]; exact hasSum_ite_eq n _
  · have hz' := nesf hs hz; rw [mem_sphere_iff_norm] at hz; rw [norm_mul, norm_mul, norm_zpow, norm_zpow, hz, e, mul_assoc, ← zpow_add₀ hs.ne', sub_eq_add_neg]
  · have hz' := nesf hs hz; (rw [mem_sphere_iff_norm] at hz; refine ((h z (by rw [hz]; exact h1) (by rw [hz]; exact h2)).div_const ((z - a) ^ (n + 1))).congr_fun fun m => ?_); rw [zpow_sub₀ hz']; ring
/-- pomozno -/ theorem koe1 {f : ℂ → ℂ} {a : ℂ} {r s : ℝ} {R : EReal} {c : ℤ → ℂ} (h : Laur f a r R c) (hs : 0 < s) (h1 : r < s) (h2 : (s : EReal) < R) : (∮ z in C(a, s), f z) = 2 * Real.pi * I * c (-1) := by simpa using koe h hs h1 h2 (-1)
/-- Integral se med krožnicama v kolobarju ne spremeni.
pomozno -/
theorem premik {f : ℂ → ℂ} {a : ℂ} {s t : ℝ} (hs : 0 < s) (hst : s ≤ t) (h : ∀ z : ℂ, s ≤ ‖z - a‖ → ‖z - a‖ ≤ t → DifferentiableAt ℂ f z) : (∮ z in C(a, t), f z) = ∮ z in C(a, s), f z := by
  refine Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable hs hst countable_empty (fun z hz => ?_) fun z hz => ?_
  · refine (h z ?_ ?_).continuousAt.continuousWithinAt
    · simpa [dist_eq_norm] using hz.2
    · simpa [dist_eq_norm] using hz.1
  · refine h z ?_ ?_
    · have := hz.1.2; simp [dist_eq_norm] at this; exact this.le
    · have := hz.1.1; simp [dist_eq_norm] at this; exact this.le
/-- Jedro Laurentovega izreka: f na kolobarju s ≤ |z − a| ≤ t je vsota vrste s koeficienti iz integralov.
pomozno -/
theorem jedro {f : ℂ → ℂ} {a w : ℂ} {s t : ℝ} (hs : 0 < s) (h1 : s < ‖w - a‖) (h2 : ‖w - a‖ < t) (h : ∀ z : ℂ, s ≤ ‖z - a‖ → ‖z - a‖ ≤ t → DifferentiableAt ℂ f z) :
    HasSum (fun n : ℤ => (2 * Real.pi * I)⁻¹ * (∮ z in C(a, s), f z / (z - a) ^ (n + 1)) * (w - a) ^ n) (f w) := by
  (have ht : 0 < t := by linarith [norm_nonneg (w - a)]); have wa : w - a ≠ 0 := norm_pos_iff.mp (hs.trans h1); have ct : ContinuousOn f (Metric.sphere a t) := fun z hz => (h z (by rw [mem_sphere_iff_norm.mp hz]; linarith) (mem_sphere_iff_norm.mp hz).le).continuousAt.continuousWithinAt
  (have cs : ContinuousOn f (Metric.sphere a s) := fun z hz => (h z (mem_sphere_iff_norm.mp hz).ge (by rw [mem_sphere_iff_norm.mp hz]; linarith)).continuousAt.continuousWithinAt); have nt : ∀ z ∈ Metric.sphere a t, z - w ≠ 0 := fun z hz e => by rw [sub_eq_zero.mp e, mem_sphere_iff_norm] at hz; linarith
  have ns : ∀ z ∈ Metric.sphere a s, z - w ≠ 0 := fun z hz e => by rw [sub_eq_zero.mp e, mem_sphere_iff_norm] at hz; linarith
  -- zunanja krožnica: Taylorjev del
  have o := hasSum_two_pi_I_cauchyPowerSeries_integral (ct.circleIntegrable ht.le) h2
  -- notranja krožnica: glavni del
  have i : HasSum (fun k : ℕ => ∮ z in C(a, s), f z * (z - a) ^ k / (w - a) ^ (k + 1)) (∮ z in C(a, s), -(f z / (z - w))) := by
    (obtain ⟨M, hM⟩ := (isCompact_sphere a s).exists_bound_of_continuousOn cs; have q0 : 0 ≤ s / ‖w - a‖ := by positivity); have q1 : s / ‖w - a‖ < 1 := (div_lt_one (hs.trans h1)).mpr h1; refine menj (u := fun k => M / ‖w - a‖ * (s / ‖w - a‖) ^ k) hs.le ((summable_geometric_of_lt_one q0 q1).mul_left _) (fun k => ?_) (fun k z hz => ?_) fun z hz => ?_
    · exact (cs.mul (by fun_prop)).div_const _
    · have := hM z hz; rw [mem_sphere_iff_norm] at hz; rw [norm_div, norm_mul, norm_pow, norm_pow, hz, div_pow, pow_succ, div_mul_div_comm, mul_comm (‖w - a‖ ^ k)]; gcongr
    · (have hq : ‖(z - a) / (w - a)‖ < 1 := by rw [norm_div, mem_sphere_iff_norm.mp hz]; exact q1); convert (hasSum_geometric_of_norm_lt_one hq).mul_left (f z / (w - a)) using 1
      · funext k; rw [div_pow, pow_succ]; field_simp
      · have := ns z hz; (have e : 1 - (z - a) / (w - a) = -(z - w) / (w - a) := by field_simp; ring); rw [e, inv_div]; field_simp
  -- funkcija (f(z) − f(w))/(z − w) je na kolobarju holomorfna
  have g : (∮ z in C(a, t), dslope f w z) = ∮ z in C(a, s), dslope f w z := by
    (refine premik hs (h1.trans h2).le fun z hz1 hz2 => ?_); rcases eq_or_ne z w with rfl | hzw
    · have : ∀ᶠ y in 𝓝 z, DifferentiableAt ℂ f y := by (have c : ContinuousAt (fun y : ℂ => ‖y - a‖) z := by fun_prop); filter_upwards [c.eventually (lt_mem_nhds h1), c.eventually (gt_mem_nhds h2)] with y y1 y2 using h y y1.le y2.le
      obtain ⟨u, hu, ho, hm⟩ := eventually_nhds_iff.mp this; exact ((Complex.differentiableOn_dslope (ho.mem_nhds hm)).mpr fun y hy => (hu y hy).differentiableWithinAt).differentiableAt (ho.mem_nhds hm)
    · exact (differentiableAt_dslope_of_ne hzw).mpr (h z hz1 hz2)
  have d : ∀ ρ, 0 < ρ → ContinuousOn f (Metric.sphere a ρ) → (∀ z ∈ Metric.sphere a ρ, z - w ≠ 0) → (∮ z in C(a, ρ), dslope f w z) = (∮ z in C(a, ρ), f z / (z - w)) - f w * ∮ z in C(a, ρ), (z - w)⁻¹ := by
    intro ρ hρ hc hn; have c2 : ContinuousOn (fun z => (z - w)⁻¹) (Metric.sphere a ρ) := ContinuousOn.inv₀ (by fun_prop) hn; rw [← circleIntegral.integral_const_mul, ← circleIntegral.integral_sub]
    · (refine circleIntegral.integral_congr hρ.le fun z hz => ?_); have := hn z hz; beta_reduce; rw [dslope_of_ne _ (sub_ne_zero.mp this), slope_def_field]; ring
    · exact ((hc.mul c2).congr fun z _ => div_eq_mul_inv _ _).circleIntegrable hρ.le
    · exact (continuousOn_const.mul c2).circleIntegrable hρ.le
  have i0 : (∮ z in C(a, s), (z - w)⁻¹) = 0 := by
    refine Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable hs.le countable_empty (fun z hz => ?_) fun z hz => ?_
    · (have : z - w ≠ 0 := fun e => by rw [sub_eq_zero.mp e, mem_closedBall_iff_norm] at hz; linarith); have : ContinuousAt (fun z => (z - w)⁻¹) z := ContinuousAt.inv₀ (by fun_prop) this; exact this.continuousWithinAt
    · (have : z - w ≠ 0 := fun e => by have := hz.1; rw [sub_eq_zero.mp e, mem_ball_iff_norm] at this; linarith); exact DifferentiableAt.inv (by fun_prop) this
  have i1 := circleIntegral.integral_sub_inv_of_mem_ball (c := a) (w := w) (R := t) (by rw [mem_ball_iff_norm]; exact h2)
  rw [d t ht ct nt, d s hs cs ns, i0, i1, mul_zero, sub_zero] at g; have v : HasSum (fun n : ℤ => (∮ z in C(a, s), f z / (z - a) ^ (n + 1)) * (w - a) ^ n) (2 * Real.pi * I * f w) := by
    have e : 2 * Real.pi * I * f w = (∮ z in C(a, t), (z - (a + (w - a)))⁻¹ • f z) + ∮ z in C(a, s), -(f z / (z - w)) := by
      (have n1 : (∮ z in C(a, s), -(f z / (z - w))) = -∮ z in C(a, s), f z / (z - w) := by simpa using circleIntegral.integral_const_mul (-1) (fun z => f z / (z - w)) a s); rw [n1, add_sub_cancel, ← g]; simp only [smul_eq_mul, div_eq_inv_mul]; ring
    rw [e]; refine HasSum.of_nat_of_neg_add_one (o.congr_fun fun n => ?_) (i.congr_fun fun k => ?_)
    · rw [← premik hs (h1.trans h2).le (f := fun z => f z / (z - a) ^ ((n : ℤ) + 1)) fun z hz1 hz2 => ?_]
      · rw [mul_comm, ← circleIntegral.integral_const_mul]; (refine circleIntegral.integral_congr ht.le fun z hz => ?_); have := nesf ht hz; beta_reduce; rw [smul_eq_mul, smul_eq_mul, zpow_natCast, show ((n : ℤ) + 1) = ((n + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast, div_pow, pow_succ]; field_simp
      · have : z - a ≠ 0 := norm_pos_iff.mp (hs.trans_le hz1); exact (h z hz1 hz2).div (DifferentiableAt.zpow (by fun_prop) (.inl this)) (zpow_ne_zero _ this)
    · rw [mul_comm, ← circleIntegral.integral_const_mul]; (refine circleIntegral.integral_congr hs.le fun z hz => ?_); have := nesf hs hz; beta_reduce; rw [show -((k : ℤ) + 1) + 1 = -(k : ℤ) by ring, zpow_neg, zpow_neg, zpow_natCast, show ((k : ℤ) + 1) = ((k + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast]; field_simp
  have := v.mul_left (2 * Real.pi * I)⁻¹; rw [← mul_assoc, inv_mul_cancel₀ tpi, one_mul] at this; exact this.congr_fun fun n => by ring
/-- pomozno -/ theorem rasc {b : ℕ → ℂ} {R : ℝ} (h : ∀ t : ℝ, 0 < t → t < R → Summable fun k => ‖b k‖ * t ^ k) : DifferentiableOn ℂ (fun u => ∑' k, b k * u ^ k) (Metric.ball 0 R) := fun u hu => by
  rw [mem_ball_zero_iff] at hu; obtain ⟨t, h1, h2⟩ := exists_between hu; have ht : 0 < t := (norm_nonneg u).trans_lt h1; refine ((Complex.differentiableOn_tsum_of_summable_norm (h t ht h2) (fun k => by fun_prop) Metric.isOpen_ball fun k w hw => ?_).differentiableAt (Metric.isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr h1))).differentiableWithinAt
  rw [mem_ball_zero_iff] at hw; rw [norm_mul, norm_pow]; gcongr
/-- Razcep v okolici singularnosti: f = g + p + ρ/(z − a), kjer je g holomorfna v a, p pa ima povsod zunaj a primitivno funkcijo G.
pomozno -/
theorem razc {f : ℂ → ℂ} {a ρ : ℂ} (h : Res f a ρ) : ∃ g p G : ℂ → ℂ, AnalyticAt ℂ g a ∧ (∀ z ≠ a, HasDerivAt G (p z) z) ∧ (∀ z ≠ a, DifferentiableAt ℂ p z) ∧ ∀ᶠ z in 𝓝[≠] a, f z = g z + p z + ρ / (z - a) := by
  obtain ⟨R, hR, c, hc, hρ⟩ := h; have sm : ∀ t : ℝ, 0 < t → t < R → Summable fun n : ℤ => ‖c n‖ * t ^ n := fun t h0 h1 => by (have e : ‖(a + t : ℂ) - a‖ = t := by simp [abs_of_pos h0]); have := (hc (a + t) (by rw [e]; exact h0) (by rw [e]; exact_mod_cast h1)).summable.norm; simpa only [norm_mul, norm_zpow, e] using this
  have dg := rasc (b := fun k => c k) (R := R) fun t h0 h1 => by simpa only [Function.comp_def, zpow_natCast] using (sm t h0 h1).comp_injective Nat.cast_injective
  have dφ : ∀ T : ℝ, 0 < T → DifferentiableOn ℂ (fun u => ∑' k : ℕ, c (-((k : ℤ) + 1 + 1)) * u ^ k) (Metric.ball 0 T) := fun T hT => rasc fun t h0 h1 => by
    (obtain ⟨s, s0, s1⟩ := exists_between (lt_min hR (inv_pos.mpr h0)); rw [lt_min_iff] at s1; have inj : Function.Injective fun k : ℕ => -((k : ℤ) + 1 + 1) := fun i j hij => by simpa using hij); refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_) (((sm s s0 s1.1).comp_injective inj).mul_left (s ^ 2))
    (have e : s ^ 2 * (‖c (-((k : ℤ) + 1 + 1))‖ * s ^ (-((k : ℤ) + 1 + 1))) = ‖c (-((k : ℤ) + 1 + 1))‖ * (s⁻¹) ^ k := by rw [zpow_neg, show ((k : ℤ) + 1 + 1) = ((k + 2 : ℕ) : ℤ) by push_cast; ring, zpow_natCast, pow_add, inv_pow]; field_simp); simp only [Function.comp]; rw [e]; have : t ≤ s⁻¹ := (le_inv_comm₀ h0 s0).mpr s1.2.le; gcongr
  have dφ' : Differentiable ℂ fun u => ∑' k : ℕ, c (-((k : ℤ) + 1 + 1)) * u ^ k := fun u => (dφ (‖u‖ + 1) (by positivity)).differentiableAt (Metric.isOpen_ball.mem_nhds (by rw [mem_ball_zero_iff]; linarith))
  obtain ⟨Φ, hΦ⟩ := dφ'.isExactOn_univ; have iv : ∀ z ≠ a, HasDerivAt (fun z => (z - a)⁻¹) (-1 / (z - a) ^ 2) z := fun z hz => ((hasDerivAt_id' z).sub_const a).fun_inv (sub_ne_zero.mpr hz)
  refine ⟨fun z => ∑' k : ℕ, c k * (z - a) ^ k, fun z => (∑' k : ℕ, c (-((k : ℤ) + 1 + 1)) * ((z - a)⁻¹) ^ k) / (z - a) ^ 2, fun z => -Φ (z - a)⁻¹, ?_, fun z hz => ?_, fun z hz => ?_, ?_⟩
  · (have : AnalyticAt ℂ (fun u => ∑' k : ℕ, c k * u ^ k) (a - a) := by rw [sub_self]; exact dg.analyticAt (Metric.isOpen_ball.mem_nhds (by simpa using hR))); exact this.comp (f := fun z => z - a) (by fun_prop)
  · refine ((hΦ _ trivial).comp z (iv z hz)).neg.congr_deriv ?_; ring
  · have hz' : z - a ≠ 0 := sub_ne_zero.mpr hz; exact ((dφ' _).comp z (iv z hz).differentiableAt).div (by fun_prop) (pow_ne_zero 2 hz')
  · (have b : ∀ᶠ z in 𝓝[≠] a, z ∈ Metric.ball a R := mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds a hR)); filter_upwards [b, eventually_mem_nhdsWithin] with z hz hza
    have hz' : z - a ≠ 0 := sub_ne_zero.mpr hza; rw [mem_ball_iff_norm] at hz; have h1 : HasSum (fun k : ℕ => c k * (z - a) ^ (k : ℤ)) (∑' k : ℕ, c k * (z - a) ^ k) := by have := (hc z (norm_pos_iff.mpr hz') (by exact_mod_cast hz)).summable.comp_injective Nat.cast_injective; simpa only [Function.comp_def, zpow_natCast] using this.hasSum
    have s2 := (dφ' (z - a)⁻¹); have h2 : HasSum (fun k : ℕ => c (-((k : ℤ) + 1)) * (z - a) ^ (-((k : ℤ) + 1))) (ρ / (z - a) + (∑' k : ℕ, c (-((k : ℤ) + 1 + 1)) * ((z - a)⁻¹) ^ k) / (z - a) ^ 2) := by
      (have inj : Function.Injective fun k : ℕ => -((k : ℤ) + 1) := fun i j hij => by simpa using hij); have s := (hc z (norm_pos_iff.mpr hz') (by exact_mod_cast hz)).summable.comp_injective inj
      (have e := s.hasSum; rw [s.tsum_eq_zero_add] at e; have v : ∀ x y : ℂ, x = y → HasSum ((fun n => c n * (z - a) ^ n) ∘ fun k : ℕ => -((k : ℤ) + 1)) x → HasSum (fun k : ℕ => c (-((k : ℤ) + 1)) * (z - a) ^ (-((k : ℤ) + 1))) y := fun x y h k => h ▸ k); refine v _ _ ?_ e; congr 1
      · simp [hρ, div_eq_mul_inv]
      · symm; rw [← tsum_div_const]
        (refine tsum_congr fun k => ?_); simp only [Function.comp]; rw [show (-(((k + 1 : ℕ) : ℤ) + 1)) = -((k : ℤ) + 1 + 1) by push_cast; ring, zpow_neg (z - a), show ((k : ℤ) + 1 + 1) = ((k + 2 : ℕ) : ℤ) by push_cast; ring, zpow_natCast, pow_add, inv_pow]; field_simp
    have := (hc z (norm_pos_iff.mpr hz') (by exact_mod_cast hz)).unique (HasSum.of_nat_of_neg_add_one h1 h2); rw [this]; ring
/-- pomozno -/ theorem razb {f : ℂ → ℂ} {U : Set ℂ} (S : Finset ℂ) (ρ : ℂ → ℂ) (hf : ∀ z ∈ U, z ∉ S → DifferentiableAt ℂ f z) (hS : ∀ a ∈ S, Res f a (ρ a)) :
    ∃ (h : ℂ → ℂ) (p G : ℂ → ℂ → ℂ), (∀ z ∈ U, DifferentiableAt ℂ h z) ∧ (∀ a ∈ S, ∀ z ≠ a, HasDerivAt (G a) (p a z) z ∧ DifferentiableAt ℂ (p a) z) ∧ ∀ z ∉ S, f z = h z + ∑ a ∈ S, (p a z + ρ a / (z - a)) := by
  classical
  have k : ∀ a, ∃ g p G : ℂ → ℂ, a ∈ S → AnalyticAt ℂ g a ∧ (∀ z ≠ a, HasDerivAt G (p z) z) ∧ (∀ z ≠ a, DifferentiableAt ℂ p z) ∧ ∀ᶠ z in 𝓝[≠] a, f z = g z + p z + ρ a / (z - a) := fun a => by
    by_cases ha : a ∈ S
    · obtain ⟨g, p, G, h⟩ := razc (hS a ha); exact ⟨g, p, G, fun _ => h⟩
    · exact ⟨0, 0, 0, fun h => absurd h ha⟩
  choose g p G k using k; have dt : ∀ a ∈ S, ∀ z ≠ a, DifferentiableAt ℂ (fun z => p a z + ρ a / (z - a)) z := fun a ha z hz => ((k a ha).2.2.1 z hz).add (DifferentiableAt.div (by fun_prop) (by fun_prop) (sub_ne_zero.mpr hz))
  refine ⟨fun z => if z ∈ S then g z z - ∑ b ∈ S.erase z, (p b z + ρ b / (z - b)) else f z - ∑ a ∈ S, (p a z + ρ a / (z - a)), p, G, fun z hz => ?_, fun a ha z hz => ⟨(k a ha).2.1 z hz, (k a ha).2.2.1 z hz⟩, fun z hz => by beta_reduce; rw [ite_eq_right hz]; ring⟩
  (have near : ∀ z, ∀ᶠ y in 𝓝[≠] z, y ∉ S := fun z => by (have : ∀ᶠ y in 𝓝 z, y ∉ S.erase z := (S.erase z).finite_toSet.isClosed.isOpen_compl.mem_nhds (by simp)); filter_upwards [mem_nhdsWithin_of_mem_nhds this, eventually_mem_nhdsWithin] with y hy hyz hyS; exact hy (Finset.mem_erase.mpr ⟨hyz, hyS⟩)); by_cases hzS : z ∈ S
  · have d : DifferentiableAt ℂ (fun y => g z y - ∑ b ∈ S.erase z, (p b y + ρ b / (y - b))) z := (k z hzS).1.differentiableAt.sub (DifferentiableAt.fun_sum fun b hb => dt b (Finset.mem_of_mem_erase hb) z (Finset.ne_of_mem_erase hb).symm)
    refine d.congr_of_eventuallyEq ?_; have e := (k z hzS).2.2.2; rw [eventually_nhdsWithin_iff] at e; have n := near z; rw [eventually_nhdsWithin_iff] at n; filter_upwards [e, n] with y hy hn; rcases eq_or_ne y z with rfl | hyz
    · rw [ite_eq_left hzS]
    · rw [ite_eq_right (hn hyz), hy hyz, ← Finset.add_sum_erase _ _ hzS]; ring
  · have d : DifferentiableAt ℂ (fun y => f y - ∑ a ∈ S, (p a y + ρ a / (y - a))) z := (hf z hz hzS).sub (DifferentiableAt.fun_sum fun b hb => dt b hb z fun e => hzS (e ▸ hb)); refine d.congr_of_eventuallyEq ?_; (have : ∀ᶠ y in 𝓝 z, y ∉ S := S.finite_toSet.isClosed.isOpen_compl.mem_nhds hzS); filter_upwards [this] with y hy; rw [ite_eq_right hy]
/-- pomozno -/ theorem izrek {f : ℂ → ℂ} {U : Set ℂ} (S : Finset ℂ) (ρ : ℂ → ℂ) (hf : ∀ z ∈ U, z ∉ S → DifferentiableAt ℂ f z) (hS : ∀ a ∈ S, Res f a (ρ a)) {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hc : Metric.closedBall c R ⊆ U) (hb : ∀ a ∈ S, a ∈ Metric.ball c R) : (∮ z in C(c, R), f z) = 2 * Real.pi * I * ∑ a ∈ S, ρ a := by
  obtain ⟨h, p, G, h1, h2, h3⟩ := razb S ρ hf hS; have hne : ∀ a ∈ S, ∀ z ∈ Metric.sphere c R, z ≠ a := fun a ha z hz e => by have := hb a ha; rw [← e, Metric.mem_ball, Metric.mem_sphere.mp hz] at this; exact lt_irrefl _ this
  have q : ∀ a ∈ S, CircleIntegrable (fun z => p a z + ρ a / (z - a)) c R := fun a ha => ContinuousOn.circleIntegrable hR.le fun z hz => (((h2 a ha z (hne a ha z hz)).2.continuousAt).add (ContinuousAt.div (f := fun _ => ρ a) (g := fun z => z - a) (by fun_prop) (by fun_prop) (sub_ne_zero.mpr (hne a ha z hz)))).continuousWithinAt
  have hh : ContinuousOn h (Metric.closedBall c R) := fun z hz => (h1 z (hc hz)).continuousAt.continuousWithinAt
  rw [circleIntegral.integral_congr hR.le fun z hz => h3 z fun hzS => hne z hzS z hz rfl, circleIntegral.integral_add ((hh.mono Metric.sphere_subset_closedBall).circleIntegrable hR.le)
    (CircleIntegrable.fun_sum S q), circleIntegral.integral_fun_sum q, Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable hR.le countable_empty hh
    fun z hz => h1 z (hc (Metric.ball_subset_closedBall hz.1)), zero_add, Finset.mul_sum]
  (refine Finset.sum_congr rfl fun a ha => ?_); have c1 : CircleIntegrable (p a) c R := ContinuousOn.circleIntegrable hR.le fun z hz => (h2 a ha z (hne a ha z hz)).2.continuousAt.continuousWithinAt
  have c2 : CircleIntegrable (fun z => ρ a / (z - a)) c R := ContinuousOn.circleIntegrable hR.le fun z hz => (ContinuousAt.div (f := fun _ => ρ a) (g := fun z => z - a) (by fun_prop) (by fun_prop) (sub_ne_zero.mpr (hne a ha z hz))).continuousWithinAt
  rw [circleIntegral.integral_add c1 c2, circleIntegral.integral_eq_zero_of_hasDerivWithinAt hR.le fun z hz => (h2 a ha z (hne a ha z hz)).1.hasDerivWithinAt, zero_add]; simp only [div_eq_mul_inv]; rw [circleIntegral.integral_const_mul, circleIntegral.integral_sub_inv_of_mem_ball (hb a ha)]; ring
/-! ## Pomožni izreki: polkrožnica nad realno osjo -/
/-- Prispevek loka z = M e^{it}, 0 ≤ t ≤ π. -/
noncomputable def Lok (f : ℂ → ℂ) (M : ℝ) : ℂ := ∫ t in (0 : ℝ)..Real.pi, f (M * Complex.exp (I * t)) * (I * M * Complex.exp (I * t))
/-- pomozno -/ theorem lokd (M t : ℝ) : HasDerivAt (fun t : ℝ => (M * Complex.exp (I * t) : ℂ)) (I * M * Complex.exp (I * t)) t := by have := (((Complex.ofRealCLM.hasDerivAt (x := t)).const_mul I).cexp).const_mul (M : ℂ); exact this.congr_deriv (by simp; ring)
/-- pomozno -/ theorem lokn (M t : ℝ) (hM : 0 ≤ M) : ‖(M * Complex.exp (I * t) : ℂ)‖ = M ∧ (M * Complex.exp (I * t) : ℂ).im = M * Real.sin t ∧ (M * Complex.exp (I * t) : ℂ).re = M * Real.cos t := by
  rw [mul_comm I]; refine ⟨by rw [norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_real, Real.norm_of_nonneg hM, mul_one], ?_, ?_⟩ <;>
  · rw [Complex.exp_mul_I]; simp [Complex.cos_ofReal_re, Complex.sin_ofReal_re]
/-- Osnovni izrek za sklenjeno pot: funkcija s primitivno funkcijo ima integral 0.
pomozno -/
theorem polk0 {p G : ℂ → ℂ} {M : ℝ} (h1 : ∀ x ∈ Icc (-M) M, HasDerivAt G (p x) x ∧ ContinuousAt p x) (hM : 0 ≤ M)
    (h2 : ∀ t ∈ Icc 0 Real.pi, HasDerivAt G (p (M * Complex.exp (I * t))) (M * Complex.exp (I * t)) ∧ ContinuousAt p (M * Complex.exp (I * t))) : (∫ x in -M..M, p x) + Lok p M = 0 := by
  have hp := Real.pi_pos.le; have a := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := -M) (b := M) (f := fun x : ℝ => G x) (f' := fun x : ℝ => p x)
    (fun x hx => by rw [uIcc_of_le (by linarith)] at hx; exact (h1 x hx).1.comp_ofReal)
    (ContinuousOn.intervalIntegrable fun x hx => by
      rw [uIcc_of_le (by linarith)] at hx
      exact (ContinuousAt.comp (f := fun x : ℝ => (x : ℂ)) (h1 x hx).2 (by fun_prop)).continuousWithinAt)
  have b := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := Real.pi) (f := fun t : ℝ => G (M * Complex.exp (I * t))) (f' := fun t : ℝ => p (M * Complex.exp (I * t)) * (I * M * Complex.exp (I * t)))
    (fun t ht => by rw [uIcc_of_le hp] at ht; exact (HasFDerivAt.comp_hasDerivAt t ((h2 t ht).1.hasFDerivAt.restrictScalars ℝ) (lokd M t)).congr_deriv (by simp; ring))
    (ContinuousOn.intervalIntegrable fun t ht => by rw [uIcc_of_le hp] at ht; exact ((ContinuousAt.comp (f := fun t : ℝ => (M * Complex.exp (I * t) : ℂ)) (h2 t ht).2 (lokd M t).continuousAt).mul (by fun_prop)).continuousWithinAt)
  (rw [Lok, a, b]; have e : (M * Complex.exp (I * Real.pi) : ℂ) = ((-M : ℝ) : ℂ) := by rw [mul_comm I, Complex.exp_pi_mul_I]; push_cast; ring); rw [e]; simp
/-- Integral 1/(z − a) po polkrožni poti, ki objame a, je 2πi.
pomozno -/
theorem polk1 {a : ℂ} {M : ℝ} (ha : 0 < a.im) (hM : ‖a‖ < M) : (∫ x in -M..M, ((x : ℂ) - a)⁻¹) + Lok (fun z => (z - a)⁻¹) M = 2 * Real.pi * I := by
  have hp := Real.pi_pos.le; have M0 : 0 < M := (norm_nonneg a).trans_lt hM; have ar := (Complex.abs_re_le_norm a).trans_lt hM; rw [abs_lt] at ar; have s1 : ∀ x : ℝ, I * (x - a) ∈ Complex.slitPlane := fun x => .inl (by simpa using ha)
  have s2 : ∀ t ∈ Icc 0 Real.pi, -I * (M * Complex.exp (I * t) - a) ∈ Complex.slitPlane := fun t ht => by
    obtain ⟨n1, n2, n3⟩ := lokn M t M0.le; rw [Complex.mem_slitPlane_iff]; by_contra hh; (rw [not_or, not_lt, not_not] at hh; have g : ∀ w : ℂ, (-I * (w - a)).im = a.re - w.re ∧ (-I * (w - a)).re = w.im - a.im := fun w => by simp); have q1 : M * Real.sin t ≤ a.im := by have := hh.1; rw [(g _).2, n2] at this; linarith
    (have q2 : M * Real.cos t = a.re := by have := hh.2; rw [(g _).1, n3] at this; linarith); have q3 : 0 ≤ M * Real.sin t := mul_nonneg M0.le (Real.sin_nonneg_of_mem_Icc ht); have q4 : ‖a‖ ^ 2 = a.re ^ 2 + a.im ^ 2 := by rw [Complex.sq_norm, Complex.normSq_apply]; ring
    (have q5 := Real.sin_sq_add_cos_sq t; have q6 : M ^ 2 = (M * Real.sin t) ^ 2 + (M * Real.cos t) ^ 2 := by linear_combination -M ^ 2 * q5); (have : M ^ 2 ≤ ‖a‖ ^ 2 := by rw [q4, q6, q2]; nlinarith); nlinarith [norm_nonneg a]
  (have nz1 : ∀ x : ℝ, (x : ℂ) - a ≠ 0 := fun x h => by have := s1 x; rw [h, mul_zero] at this; exact Complex.slitPlane_ne_zero this rfl); have nz2 : ∀ t ∈ Icc 0 Real.pi, (M * Complex.exp (I * t) - a : ℂ) ≠ 0 := fun t ht h => by have := s2 t ht; rw [h, mul_zero] at this; exact Complex.slitPlane_ne_zero this rfl
  have A := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := -M) (b := M) (f := fun x : ℝ => Complex.log (I * (x - a))) (f' := fun x : ℝ => ((x : ℂ) - a)⁻¹)
    (fun x _ => by have := (((Complex.ofRealCLM.hasDerivAt (x := x)).sub_const a).const_mul I).clog_real (s1 x); exact this.congr_deriv (by have := nz1 x; have := Complex.I_ne_zero; simp; field_simp))
    (Continuous.intervalIntegrable (Continuous.inv₀ (by fun_prop) nz1) _ _)
  have B := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := Real.pi) (f := fun t : ℝ => Complex.log (-I * (M * Complex.exp (I * t) - a))) (f' := fun t : ℝ => (M * Complex.exp (I * t) - a : ℂ)⁻¹ * (I * M * Complex.exp (I * t)))
    (fun t ht => by rw [uIcc_of_le hp] at ht; have := (((lokd M t).sub_const a).const_mul (-I)).clog_real (s2 t ht); exact this.congr_deriv (by have := nz2 t ht; have := Complex.I_ne_zero; field_simp))
    (ContinuousOn.intervalIntegrable fun t ht => by rw [uIcc_of_le hp] at ht; exact ((ContinuousAt.inv₀ (f := fun t : ℝ => (M * Complex.exp (I * t) - a : ℂ)) (by fun_prop) (nz2 t ht)).mul (by fun_prop)).continuousWithinAt)
  (rw [Lok, A, B]; have e : (M * Complex.exp (I * Real.pi) : ℂ) = ((-M : ℝ) : ℂ) := by rw [mul_comm I, Complex.exp_pi_mul_I]; push_cast; ring); have e0 : (M * Complex.exp (I * (0 : ℝ)) : ℂ) = M := by simp
  rw [e, e0]; have w1 : Complex.log (I * (M - a)) - Complex.log (-I * (M - a)) = Real.pi * I := by
    rw [show -I * (M - a) = -(I * (M - a)) by ring]
    apply Complex.ext
    · simp [Complex.log_re]
    · rw [Complex.sub_im, Complex.log_im, Complex.log_im, Complex.arg_neg_eq_arg_sub_pi_of_im_pos (by simp; linarith)]; simp
  have w2 : Complex.log (-I * (((-M : ℝ) : ℂ) - a)) - Complex.log (I * (((-M : ℝ) : ℂ) - a)) = Real.pi * I := by
    rw [show -I * (((-M : ℝ) : ℂ) - a) = -(I * (((-M : ℝ) : ℂ) - a)) by ring]
    apply Complex.ext
    · simp [Complex.log_re]
    · rw [Complex.sub_im, Complex.log_im, Complex.log_im, Complex.arg_neg_eq_arg_add_pi_of_im_neg (by simp; linarith)]; simp
  linear_combination w1 + w2
/-! ## Pomožni izreki: razvoj na kolobarju, poli in kvocienti -/
/-- Na kolobarju obstaja razvoj, koeficienti so integrali po katerikoli krožnici v kolobarju.
pomozno -/
theorem laur_ob {f : ℂ → ℂ} {a : ℂ} {r : ℝ} {R : EReal} (hr : 0 ≤ r) (h : ∀ z : ℂ, r < ‖z - a‖ → (‖z - a‖ : EReal) < R → DifferentiableAt ℂ f z) :
    ∃ c, Laur f a r R c ∧ ∀ s : ℝ, r < s → (s : EReal) < R → ∀ n : ℤ, c n = (2 * Real.pi * I)⁻¹ * ∮ z in C(a, s), f z / (z - a) ^ (n + 1) := by
  by_cases hs : ∃ s : ℝ, r < s ∧ (s : EReal) < R
  · obtain ⟨s0, h1, h2⟩ := hs
    have q : ∀ s t : ℝ, r < s → (t : EReal) < R → s ≤ t → ∀ n : ℤ, (∮ z in C(a, t), f z / (z - a) ^ (n + 1)) = ∮ z in C(a, s), f z / (z - a) ^ (n + 1) := fun s t a1 a2 a3 n =>
      premik (f := fun z => f z / (z - a) ^ (n + 1)) (hr.trans_lt a1) a3 fun z b1 b2 => by have : z - a ≠ 0 := norm_pos_iff.mp ((hr.trans_lt a1).trans_le b1); exact (h z (a1.trans_le b1) ((EReal.coe_le_coe_iff.mpr b2).trans_lt a2)).div (DifferentiableAt.zpow (by fun_prop) (.inl this)) (zpow_ne_zero _ this)
    have q2 : ∀ s : ℝ, r < s → (s : EReal) < R → ∀ n : ℤ, (∮ z in C(a, s0), f z / (z - a) ^ (n + 1)) = ∮ z in C(a, s), f z / (z - a) ^ (n + 1) := fun s a1 a2 n => by
      rcases le_total s0 s with e | e
      · exact (q s0 s h1 a2 e n).symm
      · exact q s s0 a1 h2 e n
    refine ⟨fun n => (2 * Real.pi * I)⁻¹ * ∮ z in C(a, s0), f z / (z - a) ^ (n + 1), fun w w1 w2 => ?_, fun s a1 a2 n => by beta_reduce; rw [q2 s a1 a2]⟩
    obtain ⟨s, s1, s2⟩ := exists_between w1; obtain ⟨t, t1, t2⟩ := EReal.lt_iff_exists_real_btwn.mp w2; have t1 := EReal.coe_lt_coe_iff.mp t1; have s3 : (s : EReal) < R := (EReal.coe_lt_coe_iff.mpr s2).trans w2; simp only [q2 s s1 s3]; exact jedro (hr.trans_lt s1) s2 t1 fun z z1 z2 => h z (s1.trans_le z1) ((EReal.coe_le_coe_iff.mpr z2).trans_lt t2)
  · exact ⟨0, fun z h1 h2 => absurd ⟨_, h1, h2⟩ hs, fun s h1 h2 => absurd ⟨s, h1, h2⟩ hs⟩
/-- pomozno -/ theorem laur_en {f : ℂ → ℂ} {a : ℂ} {r : ℝ} {R : EReal} {c d : ℤ → ℂ} (hr : 0 ≤ r) (hR : (r : EReal) < R) (h1 : Laur f a r R c) (h2 : Laur f a r R d) : c = d := by
  obtain ⟨s, s1, s2⟩ := EReal.lt_iff_exists_real_btwn.mp hR; have s1 := EReal.coe_lt_coe_iff.mp s1; funext n; exact mul_left_cancel₀ tpi ((koe h1 (hr.trans_lt s1) s1 s2 n).symm.trans (koe h2 (hr.trans_lt s1) s1 s2 n))
/-- pomozno -/ theorem laur_oz {f : ℂ → ℂ} {a : ℂ} {R S : ℝ} {c : ℤ → ℂ} (h : Laur f a 0 R c) (hS : S ≤ R) : Laur f a 0 S c := fun z z1 z2 => h z z1 (z2.trans_le (EReal.coe_le_coe_iff.mpr hS))
/-- Residuum je en sam.
pomozno -/
theorem res_en {f : ℂ → ℂ} {a ρ σ : ℂ} (h1 : Res f a ρ) (h2 : Res f a σ) : ρ = σ := by obtain ⟨R, hR, c, hc, rfl⟩ := h1; obtain ⟨S, hS, d, hd, rfl⟩ := h2; rw [laur_en le_rfl (by exact_mod_cast lt_min hR hS) (laur_oz hc (min_le_left R S)) (laur_oz hd (min_le_right R S))]
/-- pomozno -/ theorem res_ob {f : ℂ → ℂ} {a : ℂ} (h : ∀ᶠ z in 𝓝[≠] a, DifferentiableAt ℂ f z) : ∃ ρ, Res f a ρ := by
  (obtain ⟨ε, hε, h⟩ := Metric.eventually_nhds_iff.mp (eventually_nhdsWithin_iff.mp h); obtain ⟨c, hc, -⟩ := laur_ob (f := f) (a := a) (R := (ε : ℝ)) le_rfl fun z z1 z2 => h (by rw [dist_eq_norm]; exact_mod_cast z2) (fun e => by simp [show z = a from e] at z1)); exact ⟨c (-1), ε, hε, c, hc, rfl⟩
/-- Koeficienti razvoja funkcije g(z)/(z − a)^m. -/
noncomputable def kf (g : ℂ → ℂ) (a : ℂ) (m : ℕ) (n : ℤ) : ℂ := if -(m : ℤ) ≤ n then iteratedDeriv (n + m).toNat g a / (n + m).toNat ! else 0
/-- Če je f = g/(z − a)^m tik okoli a in je g holomorfna, so koeficienti f premaknjeni Taylorjevi koeficienti g.
pomozno -/
theorem lpol {f g : ℂ → ℂ} {a : ℂ} (m : ℕ) (hg : AnalyticAt ℂ g a) (h : ∀ᶠ z in 𝓝[≠] a, f z = g z / (z - a) ^ m) : ∃ R : ℝ, 0 < R ∧ Laur f a 0 R (kf g a m) := by
  obtain ⟨ε, hε, h⟩ := Metric.eventually_nhds_iff.mp ((eventually_nhdsWithin_iff.mp h).and (hg.eventually_analyticAt)); refine ⟨ε, hε, fun z z1 z2 => ?_⟩; have z2 : ‖z - a‖ < ε := by exact_mod_cast z2
  have z0 : z - a ≠ 0 := norm_pos_iff.mp z1; have t := (Complex.hasSum_taylorSeries_on_ball (c := a) (r := ε) (f := g) (fun w hw => (h hw).2.differentiableAt.differentiableWithinAt) (z := z) (by simpa [dist_eq_norm] using z2)).div_const ((z - a) ^ m); rw [(h (by rw [dist_eq_norm]; exact z2)).1 (sub_ne_zero.mp z0)]
  (have inj : Function.Injective fun k : ℕ => (k : ℤ) - m := fun x y e => by simpa using e); refine (inj.hasSum_iff fun n hn => ?_).mp (t.congr_fun fun k => ?_)
  · rw [kf, ite_eq_right, zero_mul]; intro e; exact hn ⟨(n + m).toNat, by simp only; omega⟩
  · simp only [Function.comp_def, kf]; rw [ite_eq_left (by omega), show ((k : ℤ) - m + m).toNat = k by omega, zpow_sub₀ z0, zpow_natCast, zpow_natCast, smul_eq_mul, smul_eq_mul]; field_simp
/-- pomozno -/ theorem kf0 (g : ℂ → ℂ) (a : ℂ) (m : ℕ) : kf g a m (-m) = g a := by simp [kf]
/-- pomozno -/ theorem kfn (g : ℂ → ℂ) (a : ℂ) (m : ℕ) (n : ℤ) (h : n < -m) : kf g a m n = 0 := by rw [kf, ite_eq_right (by omega)]
/-- pomozno -/ theorem res_pol {f g : ℂ → ℂ} {a : ℂ} (m : ℕ) (hg : AnalyticAt ℂ g a) (h : ∀ᶠ z in 𝓝[≠] a, f z = g z / (z - a) ^ (m + 1)) : Res f a (iteratedDeriv m g a / m !) := by obtain ⟨R, hR, h⟩ := lpol (m + 1) hg h; refine ⟨R, hR, _, h, ?_⟩; rw [kf, ite_eq_left (by omega), show (-1 + ((m + 1 : ℕ) : ℤ)).toNat = m by omega]
/-- pomozno -/ theorem pol_pol {f g : ℂ → ℂ} {a : ℂ} {m : ℕ} (hm : 1 ≤ m) (hg : AnalyticAt ℂ g a) (g0 : g a ≠ 0) (h : ∀ᶠ z in 𝓝[≠] a, f z = g z / (z - a) ^ m) : Pol f a m := by obtain ⟨R, hR, h⟩ := lpol m hg h; exact ⟨hm, R, hR, _, h, by rw [kf0]; exact g0, kfn g a m⟩
/-- pomozno -/ theorem res_1 {f g : ℂ → ℂ} {a : ℂ} (hg : AnalyticAt ℂ g a) (h : ∀ᶠ z in 𝓝[≠] a, f z = g z / (z - a)) : Res f a (g a) := by simpa using res_pol 0 hg (by simpa using h)
/-- pomozno -/ theorem odpr_g {f g : ℂ → ℂ} {a : ℂ} (hg : AnalyticAt ℂ g a) (h : ∀ᶠ z in 𝓝[≠] a, f z = g z) : Odpr f a := by obtain ⟨R, hR, h⟩ := lpol 0 hg (by simpa using h); exact ⟨R, hR, _, h, fun n hn => kfn g a 0 n (by simpa using hn)⟩
/-- Kvocient p/q z enostavno ničlo imenovalca: p/q = (p/dslope q a)/(z − a).
pomozno -/
theorem kvoc {p q : ℂ → ℂ} {a q' : ℂ} (hp : AnalyticAt ℂ p a) (hq : AnalyticAt ℂ q a) (q0 : q a = 0) (hd : HasDerivAt q q' a) (q1 : q' ≠ 0) :
    ∃ g, AnalyticAt ℂ g a ∧ g a = p a / q' ∧ ∀ z ≠ a, p z / q z = g z / (z - a) := by
  (have e : dslope q a a = q' := by rw [dslope_same, hd.deriv]); have s : AnalyticAt ℂ (dslope q a) a := by obtain ⟨u, hu, ho, hm⟩ := eventually_nhds_iff.mp hq.eventually_analyticAt; exact ((Complex.differentiableOn_dslope (ho.mem_nhds hm)).mpr fun y hy => (hu y hy).differentiableAt.differentiableWithinAt).analyticAt (ho.mem_nhds hm)
  refine ⟨fun z => p z / dslope q a z, hp.div s (by rw [e]; exact q1), by simp only [e], fun z hz => ?_⟩; have := sub_ne_zero.mpr hz; simp only [dslope_of_ne _ hz, slope_def_field, q0, sub_zero]; field_simp
/-- pomozno -/ theorem res_kv {p q : ℂ → ℂ} {a q' : ℂ} (hp : AnalyticAt ℂ p a) (hq : AnalyticAt ℂ q a) (q0 : q a = 0) (hd : HasDerivAt q q' a) (q1 : q' ≠ 0) : Res (fun z => p z / q z) a (p a / q') := by obtain ⟨g, h1, h2, h3⟩ := kvoc hp hq q0 hd q1; rw [← h2]; exact res_1 h1 (eventually_nhdsWithin_of_forall h3)
/-! ## Pomožni izreki: integral po realni osi -/
/-- Integral po sklenjeni poti: daljica [−M, M] in lok nad njo. -/
noncomputable def Pot (f : ℂ → ℂ) (M : ℝ) : ℂ := (∫ x in -M..M, f x) + Lok f M
/-- f je zvezna na poti.
pomozno -/
def ZP (f : ℂ → ℂ) (M : ℝ) : Prop := (∀ x ∈ Icc (-M) M, ContinuousAt f (x : ℝ)) ∧ ∀ t ∈ Icc 0 Real.pi, ContinuousAt f (M * Complex.exp (I * (t : ℝ)))
/-- pomozno -/ theorem zp1 {f : ℂ → ℂ} {M : ℝ} (hM : 0 ≤ M) (h : ZP f M) : IntervalIntegrable (fun x : ℝ => f x) volume (-M) M := ContinuousOn.intervalIntegrable fun x hx => by rw [uIcc_of_le (by linarith)] at hx; exact (ContinuousAt.comp (f := fun x : ℝ => (x : ℂ)) (h.1 x hx) (by fun_prop)).continuousWithinAt
/-- pomozno -/ theorem zp2 {f : ℂ → ℂ} {M : ℝ} (h : ZP f M) : IntervalIntegrable (fun t : ℝ => f (M * Complex.exp (I * t)) * (I * M * Complex.exp (I * t))) volume 0 Real.pi :=
  ContinuousOn.intervalIntegrable fun t ht => by rw [uIcc_of_le Real.pi_pos.le] at ht; have : ContinuousAt (fun t : ℝ => f (M * Complex.exp (I * t))) t := ContinuousAt.comp (f := fun t : ℝ => (M * Complex.exp (I * t) : ℂ)) (h.2 t ht) (by fun_prop); exact (this.mul (by fun_prop)).continuousWithinAt
/-- pomozno -/ theorem pot_add {f g : ℂ → ℂ} {M : ℝ} (hM : 0 ≤ M) (hf : ZP f M) (hg : ZP g M) : Pot (fun z => f z + g z) M = Pot f M + Pot g M := by simp only [Pot, Lok, add_mul]; rw [intervalIntegral.integral_add (zp1 hM hf) (zp1 hM hg), intervalIntegral.integral_add (zp2 hf) (zp2 hg)]; ring
/-- pomozno -/ theorem pot_sum {S : Finset ℂ} {f : ℂ → ℂ → ℂ} {M : ℝ} (hM : 0 ≤ M) (hf : ∀ a ∈ S, ZP (f a) M) : Pot (fun z => ∑ a ∈ S, f a z) M = ∑ a ∈ S, Pot (f a) M := by
  simp only [Pot, Lok, Finset.sum_mul]; rw [intervalIntegral.integral_finsetSum fun a ha => zp1 hM (hf a ha), intervalIntegral.integral_finsetSum fun a ha => zp2 (hf a ha), ← Finset.sum_add_distrib]
/-- pomozno -/ theorem pot_mul (c : ℂ) (f : ℂ → ℂ) (M : ℝ) : Pot (fun z => c * f z) M = c * Pot f M := by simp only [Pot, Lok, mul_assoc]; rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]; ring
/-- Točke poti so v zaprtem zgornjem polkrogu.
pomozno -/
theorem naPoti {P : ℂ → Prop} {M : ℝ} (hM : 0 ≤ M) (h : ∀ z : ℂ, 0 ≤ z.im → ‖z‖ ≤ M → (z.im = 0 ∨ ‖z‖ = M) → P z) :
    (∀ x ∈ Icc (-M) M, P (x : ℝ)) ∧ ∀ t ∈ Icc 0 Real.pi, P (M * Complex.exp (I * (t : ℝ))) := by
  refine ⟨fun x hx => h _ (by simp) (by rw [Complex.norm_real]; exact abs_le.mpr hx) (.inl (by simp)), fun t ht => ?_⟩; obtain ⟨n1, n2, -⟩ := lokn M t hM; exact h _ (by rw [n2]; exact mul_nonneg hM (Real.sin_nonneg_of_mem_Icc ht)) n1.le (.inr n1)
/-- Izrek o residuih za polkrožno pot.
pomozno -/
theorem polres {f : ℂ → ℂ} {δ : ℝ} (hδ : 0 < δ) (S : Finset ℂ) (ρ : ℂ → ℂ) (hf : ∀ z : ℂ, -δ < z.im → z ∉ S → DifferentiableAt ℂ f z) (hS : ∀ a ∈ S, Res f a (ρ a)) (hi : ∀ a ∈ S, 0 < a.im)
    {M : ℝ} (hM : 0 ≤ M) (hb : ∀ a ∈ S, ‖a‖ < M) : Pot f M = 2 * Real.pi * I * ∑ a ∈ S, ρ a := by
  obtain ⟨h, p, G, h1, h2, h3⟩ := razb (U := {z | -δ < z.im}) S ρ hf hS; have ne : ∀ a ∈ S, ∀ z : ℂ, (z.im = 0 ∨ ‖z‖ = M) → z ≠ a := fun a ha z hz e => by
    subst e; rcases hz with hz | hz
    · exact (hi z ha).ne' hz
    · exact (hb z ha).ne hz
  -- holomorfni del ima na krogu, ki vsebuje polkrog, primitivno funkcijo
  set C := M ^ 2 / (2 * δ) with hC; have C0 : 0 ≤ C := by positivity
  obtain ⟨H, hH⟩ := DifferentiableOn.isExactOn_ball (f := h) (c := I * C) (r := C + δ) fun z hz => (h1 z (by
    rw [mem_ball_iff_norm] at hz; have := (Complex.abs_im_le_norm _).trans_lt hz; simp [abs_lt] at this
    change -δ < z.im; linarith)).differentiableWithinAt
  have inb : ∀ z : ℂ, 0 ≤ z.im → ‖z‖ ≤ M → z ∈ Metric.ball (I * C) (C + δ) := fun z i0 zM => by rw [mem_ball_iff_norm]; refine lt_of_pow_lt_pow_left₀ 2 (by positivity) ?_; (have e1 : ‖z‖ ^ 2 ≤ M ^ 2 := by gcongr); (have e2 : M ^ 2 = C * (2 * δ) := by rw [hC]; field_simp); rw [Complex.sq_norm, Complex.normSq_apply] at e1 ⊢; simp; nlinarith [mul_nonneg i0 C0]
  have dh : ∀ z : ℂ, 0 ≤ z.im → DifferentiableAt ℂ h z := fun z i0 => h1 z (by change -δ < z.im; linarith)
  have k1 : Pot f M = Pot (fun z => (h z + ∑ a ∈ S, p a z) + ∑ a ∈ S, ρ a * (z - a)⁻¹) M := by
    (have q : ∀ z : ℂ, (z.im = 0 ∨ ‖z‖ = M) → f z = (h z + ∑ a ∈ S, p a z) + ∑ a ∈ S, ρ a * (z - a)⁻¹ := fun z hz => by rw [h3 z fun hzS => ne z hzS z hz rfl, Finset.sum_add_distrib, add_assoc]; simp only [div_eq_mul_inv]); simp only [Pot, Lok]; congr 1
    · exact intervalIntegral.integral_congr fun x _ => q x (.inl (by simp))
    · (refine intervalIntegral.integral_congr fun t _ => ?_); beta_reduce; rw [q _ (.inr (lokn M t hM).1)]
  have z2 : ∀ a ∈ S, ZP (fun z => (z - a)⁻¹) M := fun a ha => naPoti hM fun z _ _ hz => ContinuousAt.inv₀ (by fun_prop) (sub_ne_zero.mpr (ne a ha z hz))
  have dq : ∀ z : ℂ, 0 ≤ z.im → ‖z‖ ≤ M → (z.im = 0 ∨ ‖z‖ = M) → HasDerivAt (fun z => H z + ∑ a ∈ S, G a z) (h z + ∑ a ∈ S, p a z) z ∧ ContinuousAt (fun z => h z + ∑ a ∈ S, p a z) z := fun z i0 zM hz =>
    ⟨(hH z (inb z i0 zM)).add (HasDerivAt.fun_sum fun a ha => (h2 a ha z (ne a ha z hz)).1), (dh z i0).continuousAt.add (tendsto_finsetSum _ fun a ha => (h2 a ha z (ne a ha z hz)).2.continuousAt)⟩
  have dq' := naPoti hM dq; have z1 : ZP (fun z => h z + ∑ a ∈ S, p a z) M := ⟨fun x hx => (dq'.1 x hx).2, fun t ht => (dq'.2 t ht).2⟩; have z3 : ∀ a ∈ S, ZP (fun z => ρ a * (z - a)⁻¹) M := fun a ha => ⟨fun x hx => ((z2 a ha).1 x hx).const_mul _, fun t ht => ((z2 a ha).2 t ht).const_mul _⟩
  have z4 : ZP (fun z => ∑ a ∈ S, ρ a * (z - a)⁻¹) M := ⟨fun x hx => tendsto_finsetSum _ fun a ha => (z3 a ha).1 x hx, fun t ht => tendsto_finsetSum _ fun a ha => (z3 a ha).2 t ht⟩
  rw [k1, pot_add hM z1 z4, pot_sum hM z3, show Pot (fun z => h z + ∑ a ∈ S, p a z) M = 0 from polk0 (p := fun z => h z + ∑ a ∈ S, p a z) (G := fun z => H z + ∑ a ∈ S, G a z) dq'.1 hM dq'.2, zero_add, Finset.mul_sum]; refine Finset.sum_congr rfl fun a ha => ?_
  rw [pot_mul, show Pot (fun z => (z - a)⁻¹) M = 2 * Real.pi * I from polk1 (hi a ha) (hb a ha)]; ring
/-- Ocena loka: |f| ≤ K na loku da prispevek največ π M K.
pomozno -/
theorem lokb {f : ℂ → ℂ} {M K : ℝ} (hM : 0 ≤ M) (h : ∀ z : ℂ, 0 ≤ z.im → ‖z‖ = M → ‖f z‖ ≤ K) : ‖Lok f M‖ ≤ Real.pi * M * K := by
  have p := Real.pi_pos.le; have := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := Real.pi) (C := K * M) (f := fun t : ℝ => f (M * Complex.exp (I * t)) * (I * M * Complex.exp (I * t))) fun t ht => by
    rw [uIoc_of_le p] at ht; obtain ⟨n1, n2, -⟩ := lokn M t hM; rw [norm_mul, show I * M * Complex.exp (I * t) = I * (M * Complex.exp (I * t)) by ring, norm_mul, n1, Complex.norm_I, one_mul]; gcongr; exact h _ (by rw [n2]; exact mul_nonneg hM (Real.sin_nonneg_of_mem_Icc ⟨ht.1.le, ht.2⟩)) n1
  rw [sub_zero, abs_of_nonneg p] at this; rw [Lok]; linarith
/-- Če lok izgine, je limita integralov po [−M, M] vsota residuumov, pomnožena z 2πi.
pomozno -/
theorem poosi {f : ℂ → ℂ} {δ : ℝ} (hδ : 0 < δ) (S : Finset ℂ) (ρ : ℂ → ℂ) (hf : ∀ z : ℂ, -δ < z.im → z ∉ S → DifferentiableAt ℂ f z) (hS : ∀ a ∈ S, Res f a (ρ a)) (hi : ∀ a ∈ S, 0 < a.im)
    (hL : Tendsto (Lok f) atTop (𝓝 0)) : Tendsto (fun M : ℝ => ∫ x in -M..M, f x) atTop (𝓝 (2 * Real.pi * I * ∑ a ∈ S, ρ a)) := by
  (have e : ∀ᶠ M : ℝ in atTop, 0 ≤ M ∧ ∀ a ∈ S, ‖a‖ < M := (eventually_ge_atTop 0).and ((Filter.eventually_all_finset S).mpr fun a _ => eventually_gt_atTop _)); have := (tendsto_const_nhds (x := 2 * Real.pi * I * ∑ a ∈ S, ρ a)).sub hL; rw [sub_zero] at this; refine this.congr' ?_; filter_upwards [e] with M hM
  rw [← polres hδ S ρ hf hS hi hM.1 hM.2, Pot]; ring
/-- pomozno -/ theorem poosi' {f : ℂ → ℂ} {δ : ℝ} (hδ : 0 < δ) (S : Finset ℂ) (ρ : ℂ → ℂ) (hf : ∀ z : ℂ, -δ < z.im → z ∉ S → DifferentiableAt ℂ f z) (hS : ∀ a ∈ S, Res f a (ρ a)) (hi : ∀ a ∈ S, 0 < a.im)
    (hL : Tendsto (Lok f) atTop (𝓝 0)) (hI : Integrable fun x : ℝ => f x) : ∫ x : ℝ, f x = 2 * Real.pi * I * ∑ a ∈ S, ρ a :=
  tendsto_nhds_unique (intervalIntegral_tendsto_integral hI tendsto_neg_atTop_atBot tendsto_id) (poosi hδ S ρ hf hS hi hL)
/-- Jordanova ocena integrala.
pomozno -/
theorem jor {ω M : ℝ} (hω : 0 < ω) (hM : 0 < M) : (∫ t in (0 : ℝ)..Real.pi, Real.exp (-(ω * M * Real.sin t)) * M) ≤ Real.pi / ω := by
  have p := Real.pi_pos; have ii : ∀ a b : ℝ, IntervalIntegrable (fun t => Real.exp (-(ω * M * Real.sin t)) * M) volume a b := fun a b => (by fun_prop : Continuous fun t => Real.exp (-(ω * M * Real.sin t)) * M).intervalIntegrable a b
  have s : (∫ t in (Real.pi / 2)..Real.pi, Real.exp (-(ω * M * Real.sin t)) * M) = ∫ t in (0 : ℝ)..(Real.pi / 2), Real.exp (-(ω * M * Real.sin t)) * M := by
    have := intervalIntegral.integral_comp_sub_left (a := Real.pi / 2) (b := Real.pi) (fun t => Real.exp (-(ω * M * Real.sin t)) * M) Real.pi; simp only [Real.sin_pi_sub, sub_self] at this; rw [this]; congr 1; ring
  have u : (∫ t in (0 : ℝ)..(Real.pi / 2), Real.exp (-(ω * M * Real.sin t)) * M) ≤ ∫ t in (0 : ℝ)..(Real.pi / 2), Real.exp (-(2 * ω * M / Real.pi) * t) * M := by
    (refine intervalIntegral.integral_mono_on (by linarith) (ii _ _) ((by fun_prop : Continuous fun t => Real.exp (-(2 * ω * M / Real.pi) * t) * M).intervalIntegrable _ _) fun t ht => ?_); have := Real.mul_le_sin ht.1 ht.2; gcongr; (have k : 2 * ω * M / Real.pi * t = ω * M * (2 / Real.pi * t) := by ring); rw [neg_mul, k]; gcongr
  have v : (∫ t in (0 : ℝ)..(Real.pi / 2), Real.exp (-(2 * ω * M / Real.pi) * t) * M) = Real.pi / (2 * ω) * (1 - Real.exp (-(ω * M))) := by
    have d : ∀ t ∈ uIcc 0 (Real.pi / 2), HasDerivAt (fun t => -(Real.pi / (2 * ω)) * Real.exp (-(2 * ω * M / Real.pi) * t)) (Real.exp (-(2 * ω * M / Real.pi) * t) * M) t := fun t _ => ((((hasDerivAt_id' t).const_mul _).exp).const_mul _).congr_deriv (by field_simp)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d ((by fun_prop : Continuous fun t => Real.exp (-(2 * ω * M / Real.pi) * t) * M).intervalIntegrable _ _), show -(2 * ω * M / Real.pi) * (Real.pi / 2) = -(ω * M) by field_simp]; simp; ring
  (rw [← intervalIntegral.integral_add_adjacent_intervals (ii 0 (Real.pi / 2)) (ii _ _), s]; have w : Real.pi / (2 * ω) * (1 - Real.exp (-(ω * M))) ≤ Real.pi / (2 * ω) * 1 := by gcongr; linarith [Real.exp_pos (-(ω * M))]); (have x : Real.pi / ω = 2 * (Real.pi / (2 * ω) * 1) := by field_simp); rw [x]; linarith
/-- Jordanova lema: |g| ≤ μ na loku da prispevek funkcije g(z) e^{iωz} največ π μ/ω.
pomozno -/
theorem jorl {g : ℂ → ℂ} {ω M μ : ℝ} (hω : 0 < ω) (hM : 0 < M) (h : ∀ z : ℂ, 0 ≤ z.im → ‖z‖ = M → ‖g z‖ ≤ μ) : ‖Lok (fun z => g z * Complex.exp (I * ω * z)) M‖ ≤ Real.pi * μ / ω := by
  have p := Real.pi_pos.le; have m0 : 0 ≤ μ := (norm_nonneg _).trans (h (I * M) (by simp [hM.le]) (by simp [abs_of_pos hM]))
  have := intervalIntegral.norm_integral_le_of_norm_le (μ := volume) (a := 0) (b := Real.pi) (f := fun t : ℝ => g (M * Complex.exp (I * t)) * Complex.exp (I * ω * (M * Complex.exp (I * t))) * (I * M * Complex.exp (I * t)))
    (g := fun t => μ * (Real.exp (-(ω * M * Real.sin t)) * M)) p (.of_forall fun t ht => by
      obtain ⟨n1, n2, -⟩ := lokn M t hM.le; rw [norm_mul, norm_mul, show I * M * Complex.exp (I * t) = I * (M * Complex.exp (I * t)) by ring, norm_mul I, n1, Complex.norm_I, one_mul, Complex.norm_exp,
        show (I * ω * (M * Complex.exp (I * t))).re = -(ω * (M * Complex.exp (I * t) : ℂ).im) by simp, n2, ← mul_assoc, ← mul_assoc]
      gcongr
      exact h _ (by rw [n2]; exact mul_nonneg hM.le (Real.sin_nonneg_of_mem_Icc ⟨ht.1.le, ht.2⟩)) n1) ((by fun_prop : Continuous fun t => μ * (Real.exp (-(ω * M * Real.sin t)) * M)).intervalIntegrable _ _)
  rw [intervalIntegral.integral_const_mul] at this; refine this.trans ((mul_le_mul_of_nonneg_left (jor hω hM) m0).trans_eq (by ring))
/-! ## Pomožni izreki: racionalne funkcije -/
/-- P/Q pade vsaj kot 1/|z|^k, če je deg Q ≥ deg P + k.
pomozno -/
theorem pada {P Q : Polynomial ℂ} {k : ℕ} (h : P.natDegree + k ≤ Q.natDegree) (hQ : Q ≠ 0) : ∃ K > 0, ∃ M0 > 0, ∀ z : ℂ, M0 ≤ ‖z‖ → ‖P.eval z / Q.eval z‖ ≤ K / ‖z‖ ^ k := by
  have d : (P * Polynomial.X ^ k).degree ≤ Q.degree := by rw [Polynomial.degree_eq_natDegree hQ]; refine Polynomial.degree_le_natDegree.trans ?_; exact_mod_cast Polynomial.natDegree_mul_le.trans (by rw [Polynomial.natDegree_X_pow]; exact h)
  obtain ⟨K, hK, b⟩ := (Polynomial.isBigO_cobounded_of_degree_le d).exists_pos; obtain ⟨M, -, hM⟩ := (hasBasis_cobounded_norm (E := ℂ)).eventually_iff.mp b.bound; refine ⟨K, hK, max M 1, by positivity, fun z hz => ?_⟩
  have z0 : 0 < ‖z‖ := one_pos.trans_le ((le_max_right _ _).trans hz); have := hM (show z ∈ {z : ℂ | M ≤ ‖z‖} from (le_max_left _ _).trans hz); simp only [Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X, norm_mul, norm_pow] at this; rw [norm_div]; rcases (norm_nonneg (Q.eval z)).eq_or_lt with q | q
  · rw [← q]; simp; positivity
  · rw [div_le_div_iff₀ q (by positivity)]; linarith
/-- Ničle Q v zgornji polravnini. -/
noncomputable def Zg (Q : Polynomial ℂ) : Finset ℂ := by classical exact Q.roots.toFinset.filter fun a => 0 < a.im
/-- pomozno -/ theorem zg {Q : Polynomial ℂ} (hQ : Q ≠ 0) (a : ℂ) : a ∈ Zg Q ↔ Q.eval a = 0 ∧ 0 < a.im := by
  classical
  rw [Zg, Finset.mem_filter, Multiset.mem_toFinset, Polynomial.mem_roots hQ, Polynomial.IsRoot.def]
/-- pomozno -/ theorem pasQ {Q : Polynomial ℂ} (hQ : Q ≠ 0) (hr : ∀ x : ℝ, Q.eval (x : ℂ) ≠ 0) : ∃ δ : ℝ, 0 < δ ∧ ∀ z : ℂ, -δ < z.im → z ∉ Zg Q → Q.eval z ≠ 0 := by
  classical
  have : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ a ∈ Q.roots.toFinset, a.im < 0 → a.im < -δ := (Filter.eventually_all_finset _).mpr fun a _ => by
    by_cases h : a.im < 0
    · filter_upwards [eventually_nhdsWithin_of_eventually_nhds (gt_mem_nhds (show (0 : ℝ) < -a.im by linarith))] with δ hδ _; linarith
    · exact .of_forall fun _ h2 => absurd h2 h
  obtain ⟨δ, h1, h2⟩ := (this.and self_mem_nhdsWithin).exists; refine ⟨δ, h2, fun z hz hS e => ?_⟩; rcases lt_trichotomy z.im 0 with i | i | i
  · linarith [h1 z (by rw [Multiset.mem_toFinset, Polynomial.mem_roots hQ]; exact e) i]
  · exact hr z.re (by rw [show ((z.re : ℝ) : ℂ) = z from Complex.ext (by simp) (by simp [i])]; exact e)
  · exact hS ((zg hQ z).mpr ⟨e, i⟩)
/-- Zvezna funkcija, ki pada kot K/x², je integrabilna.
pomozno -/
theorem intx {f : ℝ → ℂ} (hc : Continuous f) {K M : ℝ} (h : ∀ x : ℝ, M ≤ |x| → ‖f x‖ ≤ K / |x| ^ 2) : Integrable f := by
  refine hc.locallyIntegrable.integrable_of_isBigO_cocompact (g := fun x : ℝ => (1 + x ^ 2)⁻¹) (.of_bound (2 * |K|) ?_) (integrable_inv_one_add_sq.integrableAtFilter _); (have : ∀ᶠ x : ℝ in cocompact ℝ, max M 1 ≤ |x| := by simpa using (tendsto_norm_cocompact_atTop (E := ℝ)).eventually_ge_atTop (max M 1)); filter_upwards [this] with x hx
  have x1 : 1 ≤ |x| := (le_max_right _ _).trans hx; refine (h x ((le_max_left _ _).trans hx)).trans ?_; rw [Real.norm_of_nonneg (by positivity), sq_abs, ← div_eq_mul_inv, div_le_div_iff₀ (by rw [← sq_abs]; positivity) (by positivity)]; (have : 1 ≤ x ^ 2 := by rw [← sq_abs]; nlinarith); nlinarith [le_abs_self K, abs_nonneg K]
/-- pomozno -/ theorem adx {P Q : Polynomial ℂ} {z : ℂ} (E : ℂ → ℂ) (hE : Differentiable ℂ E) (h : Q.eval z ≠ 0) : DifferentiableAt ℂ (fun z => P.eval z / Q.eval z * E z) z := (P.differentiable.differentiableAt.div Q.differentiable.differentiableAt h).mul (hE z)
/-- Splošni račun z ostanki za P/Q · E, kjer je |E| ≤ 1 v zgornji polravnini.
pomozno -/
theorem pq {P Q : Polynomial ℂ} (h : P.natDegree + 2 ≤ Q.natDegree) (hr : ∀ x : ℝ, Q.eval (x : ℂ) ≠ 0) {E : ℂ → ℂ} (hE : Differentiable ℂ E) (h1 : ∀ z : ℂ, 0 ≤ z.im → ‖E z‖ ≤ 1)
    {ρ : ℂ → ℂ} (hρ : ∀ a ∈ Zg Q, Res (fun z => P.eval z / Q.eval z * E z) a (ρ a)) :
    (∃ K, ∀ᶠ M : ℝ in atTop, ‖Lok (fun z => P.eval z / Q.eval z * E z) M‖ ≤ Real.pi * K / M) ∧ Integrable (fun x : ℝ => P.eval (x : ℂ) / Q.eval (x : ℂ) * E x) ∧ ∫ x : ℝ, P.eval (x : ℂ) / Q.eval (x : ℂ) * E x = 2 * Real.pi * I * ∑ a ∈ Zg Q, ρ a := by
  (have hQ : Q ≠ 0 := fun e => hr 0 (by simp [e])); obtain ⟨K, hK, M0, hM, b⟩ := pada h hQ; obtain ⟨δ, hδ, dq⟩ := pasQ hQ hr; have b2 : ∀ z : ℂ, 0 ≤ z.im → M0 ≤ ‖z‖ → ‖P.eval z / Q.eval z * E z‖ ≤ K / ‖z‖ ^ 2 := fun z i0 hz => by rw [norm_mul]; exact (mul_le_of_le_one_right (norm_nonneg _) (h1 z i0)).trans (b z hz)
  have L : ∀ᶠ M : ℝ in atTop, ‖Lok (fun z => P.eval z / Q.eval z * E z) M‖ ≤ Real.pi * K / M := by filter_upwards [eventually_ge_atTop M0] with M hM'; have M1 := hM.trans_le hM'; refine (lokb (K := K / M ^ 2) M1.le fun z i0 hz => by rw [← hz]; exact b2 z i0 (by rw [hz]; exact hM')).trans_eq (by field_simp)
  have c : Continuous fun x : ℝ => P.eval (x : ℂ) / Q.eval (x : ℂ) * E x := continuous_iff_continuousAt.mpr fun x => ContinuousAt.comp (g := fun z => P.eval z / Q.eval z * E z) (f := fun x : ℝ => (x : ℂ)) (adx E hE (hr x)).continuousAt (by fun_prop)
  (have J := intx c (K := K) (M := M0) fun x hx => by simpa using b2 x (by simp) (by simpa using hx)); refine ⟨⟨K, L⟩, J, poosi' hδ _ _ (fun z hz hS => adx E hE (dq z hz hS)) hρ (fun a ha => ((zg hQ a).mp ha).2) (squeeze_zero_norm' L (tendsto_const_nhds.div_atTop tendsto_id)) J⟩
/-- pomozno -/ theorem expd (ω : ℝ) : Differentiable ℂ fun z => Complex.exp (I * ω * z) := by fun_prop
/-- pomozno -/ theorem expn (ω : ℝ) (z : ℂ) : ‖Complex.exp (I * ω * z)‖ = Real.exp (-(ω * z.im)) := by rw [Complex.norm_exp]; simp
/-- pomozno -/ theorem exp1 {ω : ℝ} (hω : 0 ≤ ω) (z : ℂ) (h : 0 ≤ z.im) : ‖Complex.exp (I * ω * z)‖ ≤ 1 := by rw [expn, Real.exp_le_one_iff]; have := mul_nonneg hω h; linarith
/-- Če so koeficienti pod −m enaki 0, je f = g/(z − a)^m z g holomorfno v a in g(a) = c₋ₘ.
pomozno -/
theorem laur_g {f : ℂ → ℂ} {a : ℂ} {R : ℝ} {c : ℤ → ℂ} (hR : 0 < R) (hc : Laur f a 0 R c) (m : ℕ) (h0 : ∀ n < -(m : ℤ), c n = 0) :
    ∃ g, AnalyticAt ℂ g a ∧ g a = c (-m) ∧ ∀ᶠ z in 𝓝[≠] a, f z = g z / (z - a) ^ m := by
  have inj : Function.Injective fun k : ℕ => (k : ℤ) - m := fun x y e => by simpa using e
  have sm : ∀ z : ℂ, 0 < ‖z - a‖ → ‖z - a‖ < R → HasSum (fun k : ℕ => c (k - m) * (z - a) ^ k) ((z - a) ^ m * f z) := fun z z1 z2 => by
    have z0 : z - a ≠ 0 := norm_pos_iff.mp z1; have := ((inj.hasSum_iff fun n hn => ?_).mpr (hc z z1 (by exact_mod_cast z2))).mul_left ((z - a) ^ m)
    · (refine this.congr_fun fun k => ?_); simp only [Function.comp_def]; rw [zpow_sub₀ z0, zpow_natCast, zpow_natCast]; field_simp
    · rw [h0 n, zero_mul]; by_contra e; exact hn ⟨(n + m).toNat, by simp only; omega⟩
  have d := rasc (b := fun k : ℕ => c (k - m)) (R := R) fun t t0 t1 => by (have e : ‖(a + t : ℂ) - a‖ = t := by simp [abs_of_pos t0]); simpa only [norm_mul, norm_pow, e] using (sm (a + t) (by rw [e]; exact t0) (by rw [e]; exact t1)).summable.norm
  have d2 := (d.analyticAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hR))); refine ⟨fun z => ∑' k : ℕ, c (k - m) * (z - a) ^ k, AnalyticAt.comp_of_eq (g := fun u => ∑' k : ℕ, c (k - m) * u ^ k) (f := fun z => z - a) d2 (by fun_prop) (sub_self a), ?_, ?_⟩
  · simp only [sub_self]; rw [tsum_eq_single 0 fun k hk => by simp [hk]]; simp
  · refine eventually_nhdsWithin_iff.mpr (Metric.eventually_nhds_iff.mpr ⟨R, hR, fun z hz hza => ?_⟩); have z0 : z - a ≠ 0 := sub_ne_zero.mpr hza; beta_reduce; rw [(sm z (norm_pos_iff.mpr z0) (by rwa [dist_eq_norm] at hz)).tsum_eq]; field_simp
/-- pomozno -/ theorem izol {f : ℂ → ℂ} {U : Set ℂ} {S : Finset ℂ} (hf : ∀ z ∈ U, z ∉ S → DifferentiableAt ℂ f z) {a : ℂ} (h : U ∈ 𝓝 a) : ∃ ρ, Res f a ρ := by
  refine res_ob ?_; have := ((S.erase a).finite_toSet.isClosed.isOpen_compl).mem_nhds (show a ∈ ((S.erase a : Finset ℂ) : Set ℂ)ᶜ by simp); filter_upwards [nhdsWithin_le_nhds h, nhdsWithin_le_nhds this, self_mem_nhdsWithin] with z h1 h2 h3; exact hf z h1 fun h4 => h2 (Finset.mem_coe.mpr (Finset.mem_erase.mpr ⟨h3, h4⟩))
/-- pomozno -/ theorem geo (q : ℂ) (h : ‖q‖ < 1) : HasSum (fun k : ℕ => q ^ k) (1 / (1 - q)) := by simpa using hasSum_geometric_of_norm_lt_one h
/-! ## Uvod -/
/-- Geometrijska vrsta z vsoto 1/(1 + x²); pri x = 0,5 je vsota 0,8, pri x = 2 so delne vsote 1, −3, 13, −51, vrednost funkcije pa 0,2.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#uvod-vrsta
besedilo: »Za $|x| < 1$ je to geometrijska vrsta z vsoto $\frac{1}{1 + x^2}$. Pri $x = 0{,}5$ se delne vsote hitro ustalijo pri $0{,}8$. Pri $x = 2$ pa dobiš $1, -3, 13, -51, \dots$, čeprav je vrednost funkcije tam čisto navadnih $0{,}2$.« -/
theorem uvod_vrsta : (∀ x : ℝ, |x| < 1 → HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k)) (1 / (1 + x ^ 2))) ∧ (1 / (1 + 0.5 ^ 2) : ℝ) = 0.8 ∧ (1 : ℤ) - 2 ^ 2 = -3 ∧ (1 : ℤ) - 2 ^ 2 + 2 ^ 4 = 13 ∧ (1 : ℤ) - 2 ^ 2 + 2 ^ 4 - 2 ^ 6 = -51 ∧ (1 / (1 + 2 ^ 2) : ℝ) = 0.2 := by
  refine ⟨fun x hx => ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩; have := hasSum_geometric_of_abs_lt_one (r := -x ^ 2) (by rw [abs_neg, abs_pow]; nlinarith [abs_nonneg x]); rw [show (1 : ℝ) / (1 + x ^ 2) = (1 - -x ^ 2)⁻¹ by rw [sub_neg_eq_add, one_div]]; (refine this.congr_fun fun k => ?_); rw [neg_pow (x ^ 2), pow_mul]
example := uvod_vrsta.1 (1 / 2) (by norm_num [abs_of_pos])
/-- Imenovalec 1 + z² ima natanko ničli i in −i, obe na razdalji 1; na realni osi ničel ni.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#uvod-nicli
besedilo: »Na realni osi ga ne boš našel. Imenovalec $1 + z^2$ je nič pri $z = i$ in $z = -i$, ki sta od izhodišča oddaljena natanko $1$. Funkcija na realni osi čuti točki, ki na njej ne ležita.« -/
theorem uvod_nicli : (∀ z : ℂ, 1 + z ^ 2 = 0 ↔ z = I ∨ z = -I) ∧ ‖I - 0‖ = 1 ∧ ‖-I - 0‖ = 1 ∧ ∀ x : ℝ, 1 + x ^ 2 ≠ 0 := ⟨fun z => by rw [← sq_eq_sq_iff_eq_or_eq_neg, Complex.I_sq]; constructor <;> intro h <;> linear_combination h, by simp, by simp, fun x => by positivity⟩
/-! ## Integral po krivulji -/
/-- Integral potence po krožnici s polmerom r, zapisan s parametrom t.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#potenca-parameter
besedilo: »$$\oint (z - a)^n\,dz = i r^{n+1}\int_0^{2\pi} e^{i(n+1)t}\,dt.$$« -/
theorem potenca_parameter (a : ℂ) (r : ℝ) (hr : 0 < r) (n : ℤ) :
    (∮ z in C(a, r), (z - a) ^ n) = I * r ^ (n + 1) * ∫ t in (0 : ℝ)..2 * Real.pi, Complex.exp (I * (n + 1) * t) := by
  (have r0 : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'); rw [circleIntegral, ← intervalIntegral.integral_const_mul]; refine intervalIntegral.integral_congr fun t _ => ?_
  simp only [deriv_circleMap, circleMap, smul_eq_mul, add_sub_cancel_left, zero_add]; rw [mul_zpow, ← Complex.exp_int_mul, zpow_add_one₀ r0, show I * (n + 1) * t = t * I + n * (t * I) by ring, Complex.exp_add]; ring
example := potenca_parameter 0 1 one_pos 2
/-- Za n ≠ −1 je integral e^{i(n+1)t} po [0, 2π] enak 0, za n = −1 je integral enak 2π, skupaj s faktorjem i torej 2πi.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#potenca-izracun
besedilo: »Za $n \ne -1$ je integral periodičnega $e^{i(n+1)t}$ po celih periodah $0$. Za $n = -1$ integriramo $1$ in dobimo $2\pi i$:« -/
theorem potenca_izracun : (∀ n : ℤ, n ≠ -1 → (∫ t in (0 : ℝ)..2 * Real.pi, Complex.exp (I * (n + 1) * t)) = 0) ∧ I * (1 : ℂ) ^ (-1 + 1 : ℤ) * (∫ t in (0 : ℝ)..2 * Real.pi, Complex.exp (I * (((-1 : ℤ) : ℂ) + 1) * t)) = 2 * Real.pi * I := by
  (have k := fun n : ℤ => (potenca_parameter 0 1 one_pos n).symm.trans (ipot 0 one_pos n)); refine ⟨fun n hn => ?_, by simpa using k (-1)⟩; have := k n; rw [ite_eq_right hn] at this; simpa using this
example := potenca_izracun.1 0 (by norm_num)
/-- Integral 1/(z − a) po krožnici okoli a.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#integral-1z
besedilo: »$$\oint \frac{dz}{z - a} = 2\pi i.$$« -/
theorem integral_1z (a : ℂ) (r : ℝ) (hr : 0 < r) : (∮ z in C(a, r), 1 / (z - a)) = 2 * Real.pi * I := by simpa using ipot a hr (-1)
example := integral_1z I 2 two_pos
/-- Med celimi potencami ima neničelni integral le n = −1, in ta ni odvisen od polmera.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#ena-potenca
besedilo: »Izmed vseh celih potenc preživi le ena, polmer pa izgine.« -/
theorem ena_potenca (a : ℂ) (r s : ℝ) (hr : 0 < r) (hs : 0 < s) (n : ℤ) : ((∮ z in C(a, r), (z - a) ^ n) ≠ 0 ↔ n = -1) ∧ (∮ z in C(a, r), (z - a) ^ n) = ∮ z in C(a, s), (z - a) ^ n := by
  rw [ipot a hr, ipot a hs]; refine ⟨?_, rfl⟩
  split_ifs with h <;> simp [h, tpi]
example := ena_potenca 0 1 2 one_pos two_pos 3
/-- Integral 1/z² po enotski krožnici je 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#preizkus-z2
besedilo: »*Hiter preizkus:* koliko je $\oint \frac{dz}{z^2}$ po enotski krožnici? ($0$, saj je $n = -2$.)« -/
theorem preizkus_z2 : (∮ z in C(0, 1), 1 / z ^ 2) = 0 := by have := ipot 0 one_pos (-2); norm_num [zpow_neg] at this; simpa using this
/-! ## Cauchyjev izrek -/
/-- Cauchyjev izrek za krožnico in za sklenjeno pot iz daljice [−M, M] in polkrožnice nad njo.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#cauchy
besedilo: »$$\oint_C f(z)\,dz = 0.$$« -/
theorem cauchy (f : ℂ → ℂ) : (∀ (a : ℂ) (r : ℝ), 0 ≤ r → (∀ z ∈ Metric.closedBall a r, DifferentiableAt ℂ f z) → (∮ z in C(a, r), f z) = 0) ∧ ∀ M δ : ℝ, 0 ≤ M → 0 < δ → (∀ z : ℂ, -δ < z.im → DifferentiableAt ℂ f z) → Pot f M = 0 :=
  ⟨fun a r hr h => Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable hr countable_empty (fun z hz => (h z hz).continuousAt.continuousWithinAt) fun z hz => h z (Metric.ball_subset_closedBall hz.1),
    fun M δ hM hδ h => by simpa using polres hδ ∅ 0 (fun z hz _ => h z hz) (by simp) (by simp) hM (by simp)⟩
example := (cauchy Complex.exp).1 0 1 zero_le_one fun z _ => Complex.differentiable_exp z
example := (cauchy Complex.exp).2 1 1 zero_le_one one_pos fun z _ => Complex.differentiable_exp z
/-- Razcep izraza f dz ter izginjanje obeh integrandov Greenove formule po Cauchy-Riemannovih enačbah.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#cauchy-izpeljava
besedilo: »**Izpeljava** (za zvezen $f'$). Z $f = u + iv$ je $f\,dz = (u\,dx - v\,dy) + i(v\,dx + u\,dy)$. Greenova formula da ploskovna integrala funkcij $-v_x - u_y$ in $u_x - v_y$. Obe sta po Cauchy-Riemannovih enačbah nič. $\square$« -/
theorem cauchy_izpeljava : (∀ u v dx dy : ℝ, (u + I * v : ℂ) * (dx + I * dy) = (u * dx - v * dy) + I * (v * dx + u * dy)) ∧
    ∀ (f : ℂ → ℂ) (z : ℂ), DifferentiableAt ℂ f z → ∃ ux uy vx vy : ℝ, (HasDerivAt (fun x : ℝ => (f (x + I * z.im)).re) ux z.re ∧ HasDerivAt (fun y : ℝ => (f (z.re + I * y)).re) uy z.im) ∧
      (HasDerivAt (fun x : ℝ => (f (x + I * z.im)).im) vx z.re ∧ HasDerivAt (fun y : ℝ => (f (z.re + I * y)).im) vy z.im) ∧ -vx - uy = 0 ∧ ux - vy = 0 := by
  refine ⟨fun u v dx dy => by linear_combination (v * dy : ℂ) * Complex.I_sq, fun f z h => ?_⟩; have e : (z.re : ℂ) + I * z.im = z := by rw [mul_comm]; exact Complex.re_add_im z
  have a : HasDerivAt (fun x : ℝ => f (x + I * z.im)) (deriv f z * 1) z.re := by have := h.hasDerivAt; rw [← e] at this; have := this.comp (z.re : ℂ) ((hasDerivAt_id' (z.re : ℂ)).add_const (I * z.im)); rw [e] at this; exact this.comp_ofReal
  have b : HasDerivAt (fun y : ℝ => f (z.re + I * y)) (deriv f z * (I * 1)) z.im := by have := h.hasDerivAt; rw [← e] at this; have := this.comp (z.im : ℂ) (((hasDerivAt_id' (z.im : ℂ)).const_mul I).const_add (z.re : ℂ)); rw [e] at this; exact this.comp_ofReal
  refine ⟨_, _, _, _, ⟨Complex.reCLM.hasFDerivAt.comp_hasDerivAt _ a, Complex.reCLM.hasFDerivAt.comp_hasDerivAt _ b⟩, ⟨Complex.imCLM.hasFDerivAt.comp_hasDerivAt _ a, Complex.imCLM.hasFDerivAt.comp_hasDerivAt _ b⟩, ?_, ?_⟩ <;> simp
example := cauchy_izpeljava.2 Complex.exp 0 (Complex.differentiable_exp 0)
/-- Integrala po krožnicah, ki objameta iste singularnosti, sta enaka, če je f drugod na obeh krogih holomorfna.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#premikanje
besedilo: »Posledica: sklenjeno krivuljo smemo zvezno premikati in vrednost integrala se ne spremeni, dokler med premikanjem ne prečkamo točke, kjer $f$ ni holomorfna.« -/
theorem premikanje (f : ℂ → ℂ) (S : Finset ℂ) (a b : ℂ) (r s : ℝ) (hr : 0 < r) (hs : 0 < s) (h : ∀ z ∈ Metric.closedBall a r ∪ Metric.closedBall b s, z ∉ S → DifferentiableAt ℂ f z)
    (h1 : ∀ p ∈ S, p ∈ Metric.ball a r ∩ Metric.ball b s) : (∮ z in C(a, r), f z) = ∮ z in C(b, s), f z := by
  have : ∀ p, ∃ ρ, p ∈ S → Res f p ρ := fun p => by
    by_cases hp : p ∈ S
    · obtain ⟨ρ, h⟩ := izol h (mem_of_superset (Metric.isOpen_ball.mem_nhds (h1 p hp).1) (Metric.ball_subset_closedBall.trans subset_union_left)); exact ⟨ρ, fun _ => h⟩
    · exact ⟨0, fun h => absurd h hp⟩
  choose ρ hρ using this; rw [izrek S ρ h hρ hr subset_union_left fun p hp => (h1 p hp).1, izrek S ρ h hρ hs subset_union_right fun p hp => (h1 p hp).2]
/-- pomozno -/ theorem dinv {a z : ℂ} (h : z ≠ a) : DifferentiableAt ℂ (fun z => 1 / (z - a)) z := DifferentiableAt.div (by fun_prop) (by fun_prop) (sub_ne_zero.mpr h)
example := premikanje (fun z => 1 / (z - 0)) {0} 0 1 1 3 one_pos three_pos (fun z _ hz => dinv (by simpa using hz)) fun p hp => by rw [Finset.mem_singleton.mp hp]; norm_num
/-- Točka 3 leži zunaj krožnice |z| = 2, zato je integral 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#preizkus-zunaj
besedilo: »*Hiter preizkus:* koliko je $\oint \frac{dz}{z - 3}$ po krožnici $|z| = 2$? ($0$: točka $3$ leži zunaj.)« -/
theorem preizkus_zunaj : (∮ z in C(0, 2), 1 / (z - 3)) = 0 ∧ (3 : ℂ) ∉ Metric.closedBall 0 2 := by (have : (3 : ℂ) ∉ Metric.closedBall 0 2 := by norm_num); exact ⟨(cauchy _).1 0 2 two_pos.le fun z hz => dinv fun e => this (e ▸ hz), this⟩
/-! ## Laurentova vrsta -/
/-- Laurentov izrek: razvoj na kolobarju r < |z − a| < R obstaja, R je lahko ∞.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#laurent
besedilo: »$$f(z) = \sum_{n=-\infty}^{\infty} c_n (z - a)^n.$$« -/
theorem laurent (f : ℂ → ℂ) (a : ℂ) (r : ℝ) (R : EReal) (hr : 0 ≤ r) (h : ∀ z : ℂ, r < ‖z - a‖ → (‖z - a‖ : EReal) < R → DifferentiableAt ℂ f z) : ∃ c : ℤ → ℂ, Laur f a r R c := (laur_ob hr h).imp fun _ h => h.1
example := laurent (fun z => 1 / (z - 0)) 0 0 (1 : ℝ) le_rfl fun z hz _ => dinv (norm_pos_iff.mp (by simpa using hz))
/-- Koeficienti so z razvojem enolično določeni.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#laurent-enolicnost
besedilo: »Koeficienti so v tem kolobarju enolično določeni,« -/
theorem laurent_enolicnost (f : ℂ → ℂ) (a : ℂ) (r : ℝ) (R : EReal) (hr : 0 ≤ r) (hR : (r : EReal) < R) (h : ∀ z : ℂ, r < ‖z - a‖ → (‖z - a‖ : EReal) < R → DifferentiableAt ℂ f z) : ∃! c : ℤ → ℂ, Laur f a r R c :=
  have ⟨c, hc⟩ := laurent f a r R hr h
  ⟨c, hc, fun _ hd => laur_en hr hR hd hc⟩
example := laurent_enolicnost (fun z => 1 / (z - 0)) 0 0 (1 : ℝ) le_rfl (by exact_mod_cast one_pos) fun z hz _ => dinv (norm_pos_iff.mp (by simpa using hz))
/-- Formula za koeficiente velja za vsak razvoj in za vsako krožnico v kolobarju.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#laurent-koeficienti
besedilo: »$$c_n = \frac{1}{2\pi i}\oint \frac{f(z)}{(z - a)^{n+1}}\,dz,$$« -/
theorem laurent_koeficienti (f : ℂ → ℂ) (a : ℂ) (r s : ℝ) (R : EReal) (c : ℤ → ℂ) (hr : 0 ≤ r) (h : Laur f a r R c) (h1 : r < s) (h2 : (s : EReal) < R) (n : ℤ) :
    c n = 1 / (2 * Real.pi * I) * ∮ z in C(a, s), f z / (z - a) ^ (n + 1) := by rw [koe h (hr.trans_lt h1) h1 h2, one_div, inv_mul_cancel_left₀ tpi]
/-- pomozno -/ theorem lau1 : Laur (fun z => 1 / (z * (1 - z))) 0 0 (1 : ℝ) fun n => if -1 ≤ n then 1 else 0 := fun z z1 z2 => by
  (rw [sub_zero] at z1 z2 ⊢; have z2 : ‖z‖ < 1 := by exact_mod_cast z2); (have z0 := norm_pos_iff.mp z1; have e : 1 - z ≠ 0 := fun h => by rw [← sub_eq_zero.mp h] at z2; simp at z2); (have inj : Function.Injective fun k : ℕ => (k : ℤ) - 1 := fun x y e => by simpa using e); refine (inj.hasSum_iff fun n hn => ?_).mp ?_
  · beta_reduce; rw [ite_eq_right, zero_mul]; intro e; exact hn ⟨(n + 1).toNat, by simp only; omega⟩
  · have := (geo z z2).mul_left z⁻¹; beta_reduce; rw [show 1 / (z * (1 - z)) = z⁻¹ * (1 / (1 - z)) by field_simp]; (refine this.congr_fun fun k => ?_); simp only [Function.comp_def]; rw [ite_eq_left (by omega), zpow_sub_one₀ z0, zpow_natCast]; ring
example := laurent_koeficienti _ 0 0 (1 / 2) (1 : ℝ) _ le_rfl lau1 (by norm_num) (by rw [EReal.coe_lt_coe_iff]; norm_num) 3
/-- Geometrijska vrsta za |q| < 1.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#geometrijska
besedilo: »najpogosteje geometrijsko $\frac{1}{1 - q} = 1 + q + q^2 + \dots$ za $|q| < 1$.« -/
theorem geometrijska (q : ℂ) (h : ‖q‖ < 1) : HasSum (fun k : ℕ => q ^ k) (1 / (1 - q)) := geo q h
example := geometrijska (1 / 2) (by norm_num)
/-- Na 0 < |z| < 1: koeficienti pri potencah od −1 naprej so 1, ostali 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#vrsta-notranja
besedilo: »$$f(z) = \frac1z + 1 + z + z^2 + \dots$$« -/
theorem vrsta_notranja : Laur (fun z => 1 / (z * (1 - z))) 0 0 (1 : ℝ) (fun n => if -1 ≤ n then 1 else 0) ∧ ∀ z : ℂ, 0 < ‖z‖ → ‖z‖ < 1 → HasSum (fun k : ℕ => z ^ k) (1 / (z * (1 - z)) - 1 / z) := by
  refine ⟨lau1, fun z z1 z2 => ?_⟩; (have z0 := norm_pos_iff.mp z1; have e : 1 - z ≠ 0 := fun h => by rw [← sub_eq_zero.mp h] at z2; simp at z2); rw [show 1 / (z * (1 - z)) - 1 / z = 1 / (1 - z) by field_simp; ring]; exact geo z z2
example := vrsta_notranja.2 (1 / 2) (by norm_num) (by norm_num)
/-- pomozno -/ theorem lau2 : Laur (fun z => 1 / (z * (1 - z))) 0 1 ⊤ fun n => if n ≤ -2 then -1 else 0 := fun z z1 _ => by
  (rw [sub_zero] at z1 ⊢; have z0 := norm_pos_iff.mp (one_pos.trans z1); have e : 1 - z ≠ 0 := fun h => by rw [← sub_eq_zero.mp h] at z1; simp at z1); (have e2 : z - 1 ≠ 0 := fun h => e (by linear_combination -h)); (have inj : Function.Injective fun k : ℕ => -(k : ℤ) - 2 := fun x y e => by simpa using e); refine (inj.hasSum_iff fun n hn => ?_).mp ?_
  · beta_reduce; rw [ite_eq_right, zero_mul]; intro e; exact hn ⟨(-n - 2).toNat, by simp only; omega⟩
  · have := (geo z⁻¹ (by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ z1)).mul_left (-(z ^ 2)⁻¹); beta_reduce; rw [show 1 / (z * (1 - z)) = -(z ^ 2)⁻¹ * (1 / (1 - z⁻¹)) by rw [show 1 - z⁻¹ = (z - 1) / z by field_simp]; field_simp; ring]; refine this.congr_fun fun k => ?_
    simp only [Function.comp_def]; rw [ite_eq_left (by omega), zpow_sub₀ z0, zpow_neg, zpow_natCast, show (2 : ℤ) = (2 : ℕ) by rfl, zpow_natCast, inv_pow]; field_simp
/-- Na |z| > 1: koeficienti pri potencah do vključno −2 so −1, ostali 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#vrsta-zunanja
besedilo: »$$f(z) = -\frac{1}{z^2}\cdot\frac{1}{1 - \frac1z} = -\frac{1}{z^2} - \frac{1}{z^3} - \dots$$« -/
theorem vrsta_zunanja : Laur (fun z => 1 / (z * (1 - z))) 0 1 ⊤ (fun n => if n ≤ -2 then -1 else 0) ∧ ∀ z : ℂ, 1 < ‖z‖ → 1 / (z * (1 - z)) = -(1 / z ^ 2) * (1 / (1 - 1 / z)) := by
  refine ⟨lau2, fun z z1 => ?_⟩; (have z0 := norm_pos_iff.mp (one_pos.trans z1); have e : 1 - z ≠ 0 := fun h => by rw [← sub_eq_zero.mp h] at z1; simp at z1); (have e2 : z - 1 ≠ 0 := fun h => e (by linear_combination -h)); rw [show 1 - 1 / z = (z - 1) / z by field_simp]; field_simp; ring
example := vrsta_zunanja.2 2 (by norm_num)
/-- Vrsti sta različni: nobena vrsta notranjega kolobarja ne velja na zunanjem.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#razlicni-vrsti
besedilo: »Ista funkcija ima tu v različnih kolobarjih različni vrsti. Vedno povej, v katerem računaš.« -/
theorem razlicni_vrsti (c d : ℤ → ℂ) (hc : Laur (fun z => 1 / (z * (1 - z))) 0 0 (1 : ℝ) c) (hd : Laur (fun z => 1 / (z * (1 - z))) 0 1 ⊤ d) : c ≠ d := fun e => by
  have a := laur_en le_rfl (by exact_mod_cast one_pos) hc lau1; have b := laur_en zero_le_one (by exact_mod_cast EReal.coe_lt_top 1) hd lau2; have := congrFun (a.symm.trans (e.trans b)) 0; norm_num at this
example := razlicni_vrsti _ _ lau1 lau2
/-- pomozno -/ theorem rkv {P Q : ℂ → ℂ} {a q' r : ℂ} (hP : Differentiable ℂ P) (hQ : Differentiable ℂ Q) (q0 : Q a = 0) (hd : HasDerivAt Q q' a) (q1 : q' ≠ 0) (hr : P a / q' = r) : Res (fun z => P z / Q z) a r := by rw [← hr]; exact res_kv (hP.analyticAt a) (hQ.analyticAt a) q0 hd q1
/-- pomozno -/ theorem dkv {P Q : ℂ → ℂ} {z : ℂ} (hP : Differentiable ℂ P) (hQ : Differentiable ℂ Q) (h : Q z ≠ 0) : DifferentiableAt ℂ (fun z => P z / Q z) z := (hP z).div (hQ z) h
/-- Razvoj okoli 0 velja na 0 < |z| < 5 in na nobenem večjem kolobarju.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#preizkus-kolobar
besedilo: »*Hiter preizkus:* na katerem kolobarju okoli $0$, ki se začne pri $0$, velja Laurentova vrsta za $\frac{1}{z(z - 5)}$? (Na $0 < |z| < 5$.)« -/
theorem preizkus_kolobar : (∃ c, Laur (fun z => 1 / (z * (z - 5))) 0 0 (5 : ℝ) c) ∧ ∀ R : ℝ, 5 < R → ¬ ∃ c, Laur (fun z => 1 / (z * (z - 5))) 0 0 R c := by
  (have d : ∀ z : ℂ, z ≠ 0 → z ≠ 5 → DifferentiableAt ℂ (fun z => 1 / (z * (z - 5))) z := fun z h1 h2 => dkv (P := fun _ => 1) (Q := fun z => z * (z - 5)) (by fun_prop) (by fun_prop) (mul_ne_zero h1 (sub_ne_zero.mpr h2))); refine ⟨laurent _ 0 0 (5 : ℝ) le_rfl fun z z1 z2 => d z (norm_pos_iff.mp (by simpa using z1)) fun e => ?_, fun R hR ⟨c, hc⟩ => ?_⟩
  · rw [e, sub_zero] at z2; norm_num at z2
  · have r0 : Res (fun z => 1 / (z * (z - 5))) 0 (-(1 / 5)) := rkv (P := fun _ => 1) (Q := fun z => z * (z - 5)) (q' := -5) (by fun_prop) (by fun_prop) (by simp) (((hasDerivAt_id' _).mul ((hasDerivAt_id' _).sub_const _)).congr_deriv (by simp)) (by norm_num) (by norm_num)
    have r5 : Res (fun z => 1 / (z * (z - 5))) 5 (1 / 5) := rkv (P := fun _ => 1) (Q := fun z => z * (z - 5)) (q' := 5) (by fun_prop) (by fun_prop) (by simp) (((hasDerivAt_id' _).mul ((hasDerivAt_id' _).sub_const _)).congr_deriv (by simp)) (by norm_num) (by norm_num)
    obtain ⟨s, s1, s2⟩ := exists_between hR; have o := izrek (f := fun z => 1 / (z * (z - 5))) (U := univ) (c := 0) (R := s) {0, 5} (fun a => if a = 0 then -(1 / 5) else 1 / 5) (fun z _ hz => d z (fun e => hz (by simp [e])) fun e => hz (by simp [e])) (fun a ha => by
      rcases Finset.mem_insert.mp ha with rfl | h
      · simpa using r0
      · rw [Finset.mem_singleton.mp h]; simpa using r5) (by linarith) (subset_univ _) (fun a ha => by
      rcases Finset.mem_insert.mp ha with rfl | h
      · simp; linarith
      · rw [Finset.mem_singleton.mp h]; norm_num; exact s1)
    rw [Finset.sum_pair (by norm_num)] at o; have k := koe1 hc (s := s) (by linarith) (by linarith) (by exact_mod_cast s2); have m : c (-1) = -(1 / 5) := res_en ⟨R, by linarith, c, hc, rfl⟩ r0; rw [o, m] at k; have := mul_left_cancel₀ tpi k; norm_num at this
example := preizkus_kolobar.2 6 (by norm_num)
/-! ## Singularnosti -/
/-- pomozno -/ theorem dsl {f : ℂ → ℂ} (h : Differentiable ℂ f) (a : ℂ) : Differentiable ℂ (dslope f a) := differentiableOn_univ.mp ((Complex.differentiableOn_dslope univ_mem).mpr h.differentiableOn)
/-- sin z / z ima v 0 odpravljivo singularnost (prazen glavni del).
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#tabela-odpravljiva
besedilo: »| odpravljiva | prazen | $\frac{\sin z}{z}$ |« -/
theorem tabela_odpravljiva : Odpr (fun z => Complex.sin z / z) 0 := odpr_g ((dsl Complex.differentiable_sin 0).analyticAt 0) (eventually_nhdsWithin_of_forall fun z hz => by rw [dslope_of_ne _ hz, slope_def_field]; simp)
/-- cos z / z² ima v 0 pol druge stopnje.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#tabela-pol
besedilo: »| pol stopnje $m$ | do $(z-a)^{-m}$ | $\frac{\cos z}{z^2}$ |« -/
theorem tabela_pol : Pol (fun z => Complex.cos z / z ^ 2) 0 2 := pol_pol (by norm_num) (Complex.differentiable_cos.analyticAt 0) (by simp) (.of_forall fun z => by simp)
/-- Vrsta za z^m e^{1/z}: koeficient pri z^{m−k} je 1/k!.
pomozno -/
theorem ebist (m : ℕ) : Laur (fun z => z ^ m * Complex.exp (1 / z)) 0 0 ⊤ fun n => if n ≤ m then 1 / ((m - n).toNat ! : ℂ) else 0 := fun z z1 _ => by
  (rw [sub_zero] at z1 ⊢; have z0 := norm_pos_iff.mp z1; have inj : Function.Injective fun k : ℕ => (m : ℤ) - k := fun x y e => by simpa using e); refine (inj.hasSum_iff fun n hn => ?_).mp ?_
  · beta_reduce; rw [ite_eq_right, zero_mul]; intro e; exact hn ⟨(m - n).toNat, by simp only; omega⟩
  · have := (NormedSpace.expSeries_div_hasSum_exp (1 / z)).mul_left (z ^ m); (rw [← Complex.exp_eq_exp_ℂ] at this; refine this.congr_fun fun k => ?_); simp only [Function.comp_def]; rw [ite_eq_left (by omega), zpow_sub₀ z0, zpow_natCast, zpow_natCast, show ((m : ℤ) - (m - k)).toNat = k by omega, one_div_pow]; field_simp
/-- pomozno -/ theorem laur_top {f : ℂ → ℂ} {a : ℂ} {c : ℤ → ℂ} (h : Laur f a 0 ⊤ c) (R : ℝ) : Laur f a 0 R c := fun z z1 _ => h z z1 (EReal.coe_lt_top _)
/-- pomozno -/ theorem bist_e (m : ℕ) : Bist (fun z => z ^ m * Complex.exp (1 / z)) 0 := by
  refine ⟨1, one_pos, _, laur_top (ebist m) 1, ?_⟩; (refine Set.infinite_of_injective_forall_mem (f := fun k : ℕ => -(k : ℤ) - 1) (fun x y e => by simpa using e) fun k => ⟨by omega, ?_⟩); rw [ite_eq_left (by omega)]; exact one_div_ne_zero (by exact_mod_cast Nat.factorial_ne_zero _)
/-- e^{1/z} ima v 0 bistveno singularnost (neskončen glavni del).
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#tabela-bistvena
besedilo: »| bistvena | neskončen | $e^{1/z}$ |« -/
theorem tabela_bistvena : Bist (fun z => Complex.exp (1 / z)) 0 := by simpa using bist_e 0
/-- Za cos z / z² je v razvoju tik okoli 0 c₋₂ = 1 ≠ 0, nižji koeficienti pa so 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stopnja-pola
besedilo: »Pri polu stopnje $m$ je $c_{-m} \ne 0$, vsi koeficienti z nižjim indeksom pa so $0$. V zgledu je $m = 2$.« -/
theorem stopnja_pola : ∃ R : ℝ, 0 < R ∧ ∃ c, Laur (fun z => Complex.cos z / z ^ 2) 0 0 R c ∧ c (-2) = 1 ∧ c (-2) ≠ 0 ∧ ∀ n < (-2 : ℤ), c n = 0 := by
  obtain ⟨S, hS, k⟩ := lpol (f := fun z => Complex.cos z / z ^ 2) 2 (Complex.differentiable_cos.analyticAt 0) (.of_forall fun z => by simp); (have : kf Complex.cos 0 2 (-2) = 1 := by simpa using kf0 Complex.cos 0 2); exact ⟨S, hS, _, k, this, by rw [this]; exact one_ne_zero, fun n hn => kfn _ _ _ _ (by simpa using hn)⟩
/-- Odpravljivo singularnost popravi vrednost c₀; v polu gre |f| → ∞; e^{1/z} ima ob realni osi z desne limito ∞ in z leve 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#obnasanje
besedilo: »Odpravljivo singularnost popravimo tako, da funkciji v $a$ priredimo vrednost $c_0$. V polu gre $|f(z)| \to \infty$. V bistveni singularnosti limite ni, niti neskončne: $e^{1/z}$ gre proti $\infty$, če se ničli približujemo po pozitivni realni osi, in proti $0$, če se ji po negativni.« -/
theorem obnasanje : (∀ (f : ℂ → ℂ) (a : ℂ) (R : ℝ) (c : ℤ → ℂ), 0 < R → Laur f a 0 R c → (∀ n < 0, c n = 0) → AnalyticAt ℂ (Function.update f a (c 0)) a) ∧ (∀ (f : ℂ → ℂ) (a : ℂ) (m : ℕ), Pol f a m → Tendsto (fun z => ‖f z‖) (𝓝[≠] a) atTop) ∧
    Tendsto (fun x : ℝ => ‖Complex.exp (1 / x)‖) (𝓝[>] 0) atTop ∧ Tendsto (fun x : ℝ => Complex.exp (1 / x)) (𝓝[<] 0) (𝓝 0) := by
  (have n : ∀ x : ℝ, ‖Complex.exp (1 / x)‖ = Real.exp x⁻¹ := fun x => by rw [Complex.norm_exp]; congr 1; rw [one_div, ← Complex.ofReal_inv, Complex.ofReal_re]); refine ⟨fun f a R c hR h h0 => ?_, fun f a m ⟨hm, R, hR, c, h, c0, h0⟩ => ?_, ?_, ?_⟩
  · obtain ⟨g, g1, g2, g3⟩ := laur_g hR h 0 (by simpa using h0); refine g1.congr ?_; filter_upwards [eventually_nhdsWithin_iff.mp g3] with z hz; rcases eq_or_ne z a with rfl | e
    · simpa using g2
    · rw [Function.update_of_ne e, hz e]; simp
  · obtain ⟨g, g1, g2, g3⟩ := laur_g hR h m h0; have t1 : Tendsto (fun z => ‖g z‖) (𝓝[≠] a) (𝓝 ‖g a‖) := (g1.continuousAt.norm).tendsto.mono_left nhdsWithin_le_nhds
    have t2 : Tendsto (fun z => ‖z - a‖ ^ m) (𝓝[≠] a) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨?_, eventually_nhdsWithin_of_forall fun z hz => pow_pos (norm_pos_iff.mpr (sub_ne_zero.mpr hz)) m⟩; (have : ContinuousAt (fun z : ℂ => ‖z - a‖ ^ m) a := by fun_prop); have := this.tendsto; simp only [sub_self, norm_zero, zero_pow (by omega : m ≠ 0)] at this; exact this.mono_left nhdsWithin_le_nhds
    refine (t1.pos_mul_atTop (norm_pos_iff.mpr (by rw [g2]; exact c0)) (tendsto_inv_nhdsGT_zero.comp t2)).congr' ?_; filter_upwards [g3] with z hz; rw [hz, norm_div, norm_pow]; rfl
  · simp only [n]; exact Real.tendsto_exp_atTop.comp tendsto_inv_nhdsGT_zero
  · rw [tendsto_zero_iff_norm_tendsto_zero]; simp only [n]; exact Real.tendsto_exp_atBot.comp tendsto_inv_nhdsLT_zero
example := obnasanje.2.1 _ 0 2 tabela_pol
/-- (e^z − 1)/z³ ima pol druge stopnje: e^z − 1 = z + z²/2 + z³/6 + …, koeficienti kvocienta so c₋₃ = 0, c₋₂ = 1, c₋₁ = 1/2, c₀ = 1/6.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#premisli-stopnja
besedilo: »Tudi števec je v $0$ enak nič: $e^z - 1 = z + \frac{z^2}{2} + \frac{z^3}{6} + \dots$ Po deljenju ostane $\frac{1}{z^2} + \frac{1}{2z} + \frac16 + \dots$ Pol je druge stopnje.« -/
theorem premisli_stopnja : (∀ z : ℂ, HasSum (fun k : ℕ => z ^ (k + 1) / (k + 1)!) (Complex.exp z - 1)) ∧ Pol (fun z => (Complex.exp z - 1) / z ^ 3) 0 2 ∧ ∃ R : ℝ, 0 < R ∧ ∃ c, Laur (fun z => (Complex.exp z - 1) / z ^ 3) 0 0 R c ∧ (c (-3) = 0 ∧ c (-2) = 1) ∧ c (-1) = 1 / 2 ∧ c 0 = 1 / 6 := by
  obtain ⟨R, hR, h⟩ := lpol (f := fun z => (Complex.exp z - 1) / z ^ 3) (g := fun z => Complex.exp z - 1) (a := 0) 3 ((Complex.differentiable_exp.sub_const 1).analyticAt 0) (.of_forall fun z => by simp)
  have it : ∀ k : ℕ, iteratedDeriv (k + 1) (fun z => Complex.exp z - 1) 0 = 1 := fun k => by rw [iteratedDeriv_succ', show deriv (fun z => Complex.exp z - 1) = Complex.exp by funext z; simp, iteratedDeriv_eq_iterate, Complex.iter_deriv_exp, Complex.exp_zero]
  (have v3 : kf (fun z => Complex.exp z - 1) 0 3 (-3) = 0 := by simp [kf]); (have v2 : kf (fun z => Complex.exp z - 1) 0 3 (-2) = 1 := by have := it 0; simp [kf] at this ⊢); have v1 : kf (fun z => Complex.exp z - 1) 0 3 (-1) = 1 / 2 := by have := it 1; simp [kf]; norm_num at this; rw [this]; norm_num [Nat.factorial]
  (have v0 : kf (fun z => Complex.exp z - 1) 0 3 0 = 1 / 6 := by have := it 2; simp [kf]; norm_num at this; rw [this]; norm_num [Nat.factorial]); refine ⟨fun z => ?_, ⟨by norm_num, R, hR, _, h, by simp [v2], fun n hn => ?_⟩, R, hR, _, h, ⟨v3, v2⟩, v1, v0⟩
  · have := (hasSum_nat_add_iff' 1).mpr (NormedSpace.expSeries_div_hasSum_exp z); rw [← Complex.exp_eq_exp_ℂ] at this; simpa using this
  · rcases eq_or_ne n (-3) with rfl | e
    · exact v3
    · exact kfn _ _ _ _ (by push_cast at hn ⊢; omega)
/-! ## Residuum -/
/-- Integral po vsaki dovolj majhni krožnici okoli a je 2πi · c₋₁ = 2πi Res(f, a).
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#residuum-integral
besedilo: »To je edini člen, ki preživi integriranje po majhni krožnici okoli $a$. Integral je zato $2\pi i\,c_{-1}$.« -/
theorem residuum_integral (f : ℂ → ℂ) (a : ℂ) (R s : ℝ) (c : ℤ → ℂ) (h : Laur f a 0 R c) (hs : 0 < s) (hR : s < R) :
    (∮ z in C(a, s), f z) = 2 * Real.pi * I * c (-1) ∧ Res f a (c (-1)) := ⟨koe1 h hs hs (by exact_mod_cast hR), R, hs.trans hR, c, h, rfl⟩
example := residuum_integral _ 0 1 (1 / 2) _ lau1 (by norm_num) (by norm_num)
/-- pomozno -/ theorem pol_g {f : ℂ → ℂ} {a : ℂ} {m : ℕ} (h : Pol f a m) : ∃ g, AnalyticAt ℂ g a ∧ g a ≠ 0 ∧ ∀ᶠ z in 𝓝[≠] a, f z = g z / (z - a) ^ m := by obtain ⟨-, R, hR, c, hc, c0, h0⟩ := h; obtain ⟨g, g1, g2, g3⟩ := laur_g hR hc m h0; exact ⟨g, g1, by rw [g2]; exact c0, g3⟩
/-- V polu prve stopnje je residuum limita (z − a) f(z).
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#residuum-pol1
besedilo: »**Pol 1. stopnje:** $\operatorname{Res}(f, a) = \lim_{z \to a}(z - a)f(z)$.« -/
theorem residuum_pol1 (f : ℂ → ℂ) (a : ℂ) (h : Pol f a 1) : ∃ ρ, Res f a ρ ∧ Tendsto (fun z => (z - a) * f z) (𝓝[≠] a) (𝓝 ρ) := by
  obtain ⟨g, g1, -, g3⟩ := pol_g h; refine ⟨g a, res_1 g1 (by simpa using g3), (g1.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_⟩; filter_upwards [g3, self_mem_nhdsWithin] with z hz h0; have : z - a ≠ 0 := sub_ne_zero.mpr h0; rw [hz]; field_simp
example := residuum_pol1 (fun z => 1 / (z - 0)) 0 (pol_pol le_rfl (g := fun _ => 1) analyticAt_const one_ne_zero (.of_forall fun z => by simp))
/-- Residuum kvocienta: q(a) = 0, q′(a) ≠ 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#residuum-kvocient
besedilo: »\operatorname{Res}(f, a) = \frac{p(a)}{q'(a)}« -/
theorem residuum_kvocient (p q : ℂ → ℂ) (a : ℂ) (hp : AnalyticAt ℂ p a) (hq : AnalyticAt ℂ q a) (q0 : q a = 0) (q1 : deriv q a ≠ 0) : Res (fun z => p z / q z) a (p a / deriv q a) := res_kv hp hq q0 hq.differentiableAt.hasDerivAt q1
example := residuum_kvocient (fun _ => 1) id 0 analyticAt_const analyticAt_id rfl (by simp)
/-- V polu stopnje m je residuum limita (m − 1)-ega odvoda funkcije g(z) = (z − a)^m f(z), deljenega z (m − 1)!.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#residuum-pol-m
besedilo: »$$\operatorname{Res}(f, a) = \lim_{z \to a}\frac{g^{(m-1)}(z)}{(m-1)!}, \qquad g(z) = (z - a)^m f(z).$$« -/
theorem residuum_pol_m (f : ℂ → ℂ) (a : ℂ) (m : ℕ) (h : Pol f a m) : ∃ ρ, Res f a ρ ∧ Tendsto (fun z => iteratedDeriv (m - 1) (fun w => (w - a) ^ m * f w) z / (m - 1)!) (𝓝[≠] a) (𝓝 ρ) := by
  (obtain ⟨g, g1, -, g3⟩ := pol_g h; obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by have := h.1; omega⟩); rw [Nat.add_sub_cancel]; refine ⟨_, res_pol n g1 g3, ?_⟩; have c : ContinuousAt (iteratedDeriv n g) a := by have := AnalyticAt.iterated_deriv g1 n; rw [← iteratedDeriv_eq_iterate] at this; exact this.continuousAt
  refine ((c.tendsto.mono_left nhdsWithin_le_nhds).div_const _).congr' ?_; have := eventually_eventually_nhdsWithin.mpr g3; filter_upwards [this, self_mem_nhdsWithin] with z hz h0
  (rw [isOpen_compl_singleton.nhdsWithin_eq h0] at hz; have : g =ᶠ[𝓝 z] fun w => (w - a) ^ (n + 1) * f w := by filter_upwards [hz, isOpen_compl_singleton.mem_nhds h0] with w hw hwa; have : w - a ≠ 0 := sub_ne_zero.mpr hwa; rw [hw]; field_simp); rw [this.iteratedDeriv_eq]
example := residuum_pol_m _ 0 2 tabela_pol
/-- Limita, iz katere sledi formula za kvocient.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kvocient-limita
besedilo: »Formula za kvocient sledi iz $\frac{(z-a)\,p(z)}{q(z) - q(a)} \to \frac{p(a)}{q'(a)}$.« -/
theorem kvocient_limita (p q : ℂ → ℂ) (a q' : ℂ) (hp : ContinuousAt p a) (hq : HasDerivAt q q' a) (q1 : q' ≠ 0) : Tendsto (fun z => (z - a) * p z / (q z - q a)) (𝓝[≠] a) (𝓝 (p a / q')) := by
  (refine ((hp.tendsto.mono_left nhdsWithin_le_nhds).div (hasDerivAt_iff_tendsto_slope.mp hq) q1).congr fun z => ?_); simp only [Pi.div_apply, slope_def_field]; rw [div_div_eq_mul_div]; ring
example := kvocient_limita Complex.exp id 0 1 (by fun_prop) (hasDerivAt_id 0) one_ne_zero
/-- pomozno -/ theorem dq1 (a : ℂ) : HasDerivAt (fun z : ℂ => z ^ 2 + 1) (2 * a) a := ((hasDerivAt_pow 2 a).add_const 1).congr_deriv (by simp)
/-- pomozno -/ theorem ri : Res (fun z => 1 / (z ^ 2 + 1)) I (1 / (2 * I)) := rkv (P := fun _ => 1) (Q := fun z => z ^ 2 + 1) (by fun_prop) (by fun_prop) (by simp) (dq1 I) (by simp) rfl
/-- pomozno -/ theorem rmi : Res (fun z => 1 / (z ^ 2 + 1)) (-I) (-(1 / (2 * I))) := rkv (P := fun _ => 1) (Q := fun z => z ^ 2 + 1) (by fun_prop) (by fun_prop) (by simp) (dq1 (-I)) (by simp) (by field_simp)
/-- pomozno -/ theorem i2 : 1 / (2 * I) = -(I / 2) := by rw [div_eq_iff (by simp)]; linear_combination Complex.I_sq
/-- Residuum 1/(z² + 1) v i.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#preizkus-residuum
besedilo: »*Hiter preizkus:* koliko je residuum $\frac{1}{z^2 + 1}$ v $i$? ($\frac{1}{2i} = -\frac{i}{2}$.)« -/
theorem preizkus_residuum : Res (fun z => 1 / (z ^ 2 + 1)) I (1 / (2 * I)) ∧ 1 / (2 * I) = -(I / 2) := ⟨ri, i2⟩
/-! ## Izrek o residuih -/
/-- Izrek o residuih za krožnico in za sklenjeno pot iz daljice [−M, M] in polkrožnice.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#izrek-o-residuih
besedilo: »\oint_C f(z)\,dz = 2\pi i\sum_{k=1}^{N}\operatorname{Res}(f, a_k)« -/
theorem izrek_o_residuih (f : ℂ → ℂ) (S : Finset ℂ) (ρ : ℂ → ℂ) (hS : ∀ a ∈ S, Res f a (ρ a)) :
    (∀ (c : ℂ) (R : ℝ), 0 < R → (∀ z ∈ Metric.closedBall c R, z ∉ S → DifferentiableAt ℂ f z) → (∀ a ∈ S, a ∈ Metric.ball c R) → (∮ z in C(c, R), f z) = 2 * Real.pi * I * ∑ a ∈ S, ρ a) ∧
    ∀ M δ : ℝ, 0 ≤ M → 0 < δ → (∀ z : ℂ, -δ < z.im → z ∉ S → DifferentiableAt ℂ f z) → (∀ a ∈ S, 0 < a.im ∧ ‖a‖ < M) → Pot f M = 2 * Real.pi * I * ∑ a ∈ S, ρ a :=
  ⟨fun _ _ hR hf hb => izrek S ρ hf hS hR subset_rfl hb, fun _ _ hM hδ hf hb => polres hδ S ρ hf hS (fun a ha => (hb a ha).1) hM fun a ha => (hb a ha).2⟩
/-- pomozno -/ theorem r1z (a : ℂ) : Res (fun z => 1 / (z - a)) a 1 := res_1 (g := fun _ => 1) analyticAt_const (.of_forall fun _ => rfl)
example := (izrek_o_residuih (fun z => 1 / (z - I)) {I} 1 fun a ha => by rw [Finset.mem_singleton.mp ha]; exact r1z I).1 I 1 one_pos (fun z _ hz => dinv (by simpa using hz)) (by simp)
example := (izrek_o_residuih (fun z => 1 / (z - I)) {I} 1 fun a ha => by rw [Finset.mem_singleton.mp ha]; exact r1z I).2 2 1 two_pos.le one_pos (fun z _ hz => dinv (by simpa using hz)) (by simp)
/-- Integral po krožnici je vsota integralov po majhnih krožnicah okoli posameznih singularnosti.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#vsota-krogov
besedilo: »$$\oint_C f\,dz = \sum_{k=1}^{N}\oint_{C_k} f\,dz.$$« -/
theorem vsota_krogov (f : ℂ → ℂ) (S : Finset ℂ) (c : ℂ) (R : ℝ) (r : ℂ → ℝ) (hR : 0 < R) (hf : ∀ z ∈ Metric.closedBall c R, z ∉ S → DifferentiableAt ℂ f z)
    (h : ∀ a ∈ S, 0 < r a ∧ Metric.closedBall a (r a) ⊆ Metric.ball c R ∧ ∀ b ∈ S, b ∈ Metric.closedBall a (r a) → b = a) : (∮ z in C(c, R), f z) = ∑ a ∈ S, ∮ z in C(a, r a), f z := by
  have iB : ∀ a ∈ S, a ∈ Metric.ball c R := fun a ha => (h a ha).2.1 (Metric.mem_closedBall_self (h a ha).1.le)
  have : ∀ p, ∃ ρ, p ∈ S → Res f p ρ := fun p => by
    by_cases hp : p ∈ S
    · obtain ⟨ρ, h⟩ := izol hf (mem_of_superset (Metric.isOpen_ball.mem_nhds (iB p hp)) Metric.ball_subset_closedBall); exact ⟨ρ, fun _ => h⟩
    · exact ⟨0, fun h => absurd h hp⟩
  choose ρ hρ using this; (rw [izrek S ρ hf hρ hR subset_rfl iB, Finset.mul_sum]; refine Finset.sum_congr rfl fun a ha => ?_); obtain ⟨h1, h2, h3⟩ := h a ha
  have := izrek {a} ρ (U := Metric.closedBall a (r a)) (fun z hz hza => hf z (Metric.ball_subset_closedBall (h2 hz)) fun hzS => hza (by rw [h3 z hzS hz]; simp)) (fun b hb => by rw [Finset.mem_singleton.mp hb]; exact hρ a ha) h1 subset_rfl (fun b hb => by rw [Finset.mem_singleton.mp hb]; exact Metric.mem_ball_self h1); rw [this, Finset.sum_singleton]
example := vsota_krogov (fun z => 1 / (z - 0)) {0} 0 1 (fun _ => 1 / 2) one_pos (fun z _ hz => dinv (by simpa using hz)) fun a ha => by rw [Finset.mem_singleton.mp ha]; exact ⟨by norm_num, Metric.closedBall_subset_ball (by norm_num), fun b hb _ => by simpa using hb⟩
/-- pomozno -/ theorem dw (a : ℂ) : HasDerivAt (fun z : ℂ => I * (z - 1) * (z - 2)) (I * (2 * a - 3)) a := ((((hasDerivAt_id' a).sub_const 1).const_mul I).mul ((hasDerivAt_id' a).sub_const 2)).congr_deriv (by ring)
/-- Kompleksna hitrost dveh vrtincev. -/
noncomputable def w12 (z : ℂ) : ℂ := (5 * z - 7) / (I * (z - 1) * (z - 2))
/-- pomozno -/ theorem w1 : Res w12 1 (2 / I) := rkv (P := fun z => 5 * z - 7) (Q := fun z => I * (z - 1) * (z - 2)) (by fun_prop) (by fun_prop) (by simp) (dw 1) (by norm_num) (by field_simp; norm_num)
/-- pomozno -/ theorem w2 : Res w12 2 (3 / I) := rkv (P := fun z => 5 * z - 7) (Q := fun z => I * (z - 1) * (z - 2)) (by fun_prop) (by fun_prop) (by simp) (dw 2) (by norm_num) (by field_simp; norm_num)
/-- pomozno -/ theorem w12d (z : ℂ) (h1 : z ≠ 1) (h2 : z ≠ 2) : DifferentiableAt ℂ w12 z := dkv (P := fun z => 5 * z - 7) (Q := fun z => I * (z - 1) * (z - 2)) (by fun_prop) (by fun_prop)
  (mul_ne_zero (mul_ne_zero Complex.I_ne_zero (sub_ne_zero.mpr h1)) (sub_ne_zero.mpr h2))
/-- Vsak krog, ki objame samo pol 1, da 4π; samo pol 2: 6π; oba: 10π; nobenega: 0.
pomozno -/
theorem w12i (c : ℂ) (R : ℝ) (hR : 0 < R) : (1 ∈ Metric.ball c R → 2 ∉ Metric.closedBall c R → (∮ z in C(c, R), w12 z) = 4 * Real.pi) ∧ (1 ∉ Metric.closedBall c R → 2 ∈ Metric.ball c R → (∮ z in C(c, R), w12 z) = 6 * Real.pi) ∧
    (1 ∈ Metric.ball c R → 2 ∈ Metric.ball c R → (∮ z in C(c, R), w12 z) = 10 * Real.pi) := by
  refine ⟨fun h1 h2 => ?_, fun h1 h2 => ?_, fun h1 h2 => ?_⟩
  · rw [izrek (f := w12) {1} (fun _ => 2 / I) (U := Metric.closedBall c R) (fun z hz h => w12d z (by simpa using h) fun e => h2 (e ▸ hz)) (by simpa using w1) hR subset_rfl (by simpa using h1)]; simp; field_simp; norm_num
  · rw [izrek (f := w12) {2} (fun _ => 3 / I) (U := Metric.closedBall c R) (fun z hz h => w12d z (fun e => h1 (e ▸ hz)) (by simpa using h)) (by simpa using w2) hR subset_rfl (by simpa using h2)]; simp; field_simp; norm_num
  · rw [izrek (f := w12) {1, 2} (fun a => if a = 1 then 2 / I else 3 / I) (U := Metric.closedBall c R) (fun z hz h => w12d z (fun e => h (by simp [e])) (fun e => h (by simp [e])))
      (fun a ha => by
        rcases Finset.mem_insert.mp ha with rfl | h
        · simpa using w1
        · rw [Finset.mem_singleton.mp h, ite_eq_right (by norm_num)]; exact w2) hR subset_rfl (fun a ha => by
        rcases Finset.mem_insert.mp ha with rfl | h
        · exact h1
        · rw [Finset.mem_singleton.mp h]; exact h2), Finset.sum_pair (by norm_num)]
    norm_num; field_simp; norm_num
/-- Funkcija w ima v polih 1 in 2 residuuma 2/i in 3/i.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#gumica-poli
besedilo: »Funkcija $w(z) = \frac{5z - 7}{i(z - 1)(z - 2)}$ ima pola $1$ in $2$ z residuumoma $\frac2i$ in $\frac3i$« -/
theorem gumica_poli : w12 = (fun z => (5 * z - 7) / (I * (z - 1) * (z - 2))) ∧ Res w12 1 (2 / I) ∧ Res w12 2 (3 / I) := ⟨rfl, w1, w2⟩
/-- Ko krog objame še pol 2, se integral poveča s 4π na 10π, torej za 2πi · 3/i = 6π, ne glede na središče in polmer.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#gumica-prirastek
besedilo: »Oblika gumice vpliva samo na to, kje na poti se integral nabira, ne pa na končno vrednost. Ko objame še pol $2$, se ta poveča za $2\pi i\cdot\frac3i = 6\pi$.« -/
theorem gumica_prirastek (c d : ℂ) (r s : ℝ) (hr : 0 < r) (hs : 0 < s) (h1 : 1 ∈ Metric.ball c r ∧ 2 ∉ Metric.closedBall c r) (h2 : 1 ∈ Metric.ball d s ∧ 2 ∈ Metric.ball d s) :
    (∮ z in C(d, s), w12 z) - (∮ z in C(c, r), w12 z) = 2 * Real.pi * I * (3 / I) ∧ 2 * Real.pi * I * (3 / I) = 6 * Real.pi := by
  (have e : 2 * Real.pi * I * (3 / I) = (6 * Real.pi : ℂ) := by field_simp; norm_num); rw [(w12i c r hr).1 h1.1 h1.2, (w12i d s hs).2.2 h2.1 h2.2, e]; exact ⟨by ring, rfl⟩
example := gumica_prirastek 0 0 1.5 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem zr1 {z : ℂ} : z ^ 2 + 1 = 0 ↔ z = I ∨ z = -I := by rw [← uvod_nicli.1 z, add_comm]
/-- pomozno -/ theorem di (z : ℂ) (h1 : z ≠ I) (h2 : z ≠ -I) : DifferentiableAt ℂ (fun z => 1 / (z ^ 2 + 1)) z := dkv (P := fun _ => 1) (Q := fun z => z ^ 2 + 1) (by fun_prop) (by fun_prop) fun e => (zr1.mp e).elim h1 h2
/-- pomozno -/ theorem mIne : I ≠ -I := fun e => by have := congrArg Complex.im e; norm_num at this
/-- Integral 1/(z² + 1) po krožnici |z| = 2 je 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#premisli-nic
besedilo: »Integral $\oint \frac{dz}{z^2 + 1}$ po krožnici $|z| = 2$ je $0$.« -/
theorem premisli_nic : (∮ z in C(0, 2), 1 / (z ^ 2 + 1)) = 0 := by
  rw [izrek (f := fun z => 1 / (z ^ 2 + 1)) {I, -I} (fun a => if a = I then 1 / (2 * I) else -(1 / (2 * I))) (U := univ) (fun z hz h => di z (fun e => h (by simp [e])) (fun e => h (by simp [e])))
      (fun a ha => by
        rcases Finset.mem_insert.mp ha with rfl | h
        · simpa using ri
        · rw [Finset.mem_singleton.mp h, ite_eq_right mIne.symm]; exact rmi) two_pos (subset_univ _) (fun a ha => by
        rcases Finset.mem_insert.mp ha with rfl | h
        · simp
        · rw [Finset.mem_singleton.mp h]; simp), Finset.sum_pair mIne]
  rw [ite_eq_left rfl, ite_eq_right mIne.symm]; ring
/-- Residuuma v i in −i imata vsoto 0, integral po krožnici, ki objame le i, je π, zato funkcija v krogu ni holomorfna.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#premisli-resitev
besedilo: »Ne sledi. V krogu sta pola $i$ in $-i$ z residuumoma $\frac{1}{2i}$ in $-\frac{1}{2i}$. Njuna vsota je $0$, zato se prispevka izničita. Cauchyjev izrek ne velja v obratno smer, če preveriš samo eno krivuljo. Po krožnici, ki objame le $i$, bi dobil $\pi$.« -/
theorem premisli_resitev : (Res (fun z => 1 / (z ^ 2 + 1)) I (1 / (2 * I)) ∧ Res (fun z => 1 / (z ^ 2 + 1)) (-I) (-(1 / (2 * I)))) ∧ 1 / (2 * I) + -(1 / (2 * I)) = 0 ∧
    ∀ (c : ℂ) (R : ℝ), 0 < R → I ∈ Metric.ball c R → -I ∉ Metric.closedBall c R → (∮ z in C(c, R), 1 / (z ^ 2 + 1)) = (Real.pi : ℂ) := by
  refine ⟨⟨ri, rmi⟩, by ring, fun c R hR h1 h2 => ?_⟩; rw [izrek (f := fun z => 1 / (z ^ 2 + 1)) {I} (fun _ => 1 / (2 * I)) (U := Metric.closedBall c R) (fun z hz h => di z (by simpa using h) fun e => h2 (e ▸ hz)) (by simpa using ri) hR subset_rfl (by simpa using h1)]; simp only [Finset.sum_singleton]; field_simp
example := premisli_resitev.2.2 I 1 one_pos (by simp) (by rw [mem_closedBall_iff_norm, show -I - I = -(2 * I) by ring]; simp)
/-! ## Realni integrali -/
/-- pomozno -/ theorem resP {P Q : Polynomial ℂ} (hQ : Q ≠ 0) {E : ℂ → ℂ} (hE : Differentiable ℂ E) : ∃ ρ : ℂ → ℂ, ∀ a, Res (fun z => P.eval z / Q.eval z * E z) a (ρ a) := by
  classical
  (have : ∀ a, ∃ ρ, Res (fun z => P.eval z / Q.eval z * E z) a ρ := fun a => izol (U := univ) (S := Q.roots.toFinset) (fun z _ hz => adx E hE fun e => hz (by rw [Multiset.mem_toFinset, Polynomial.mem_roots hQ]; exact e)) univ_mem); choose ρ h using this; exact ⟨ρ, h⟩
/-- Integral racionalne funkcije po realni osi; residuumi v ničlah Q z Im a > 0 obstajajo in so enolični. (Predpostavka o skupnih ničlah ni potrebna.)
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#realni-integral
besedilo: »$$\int_{-\infty}^{\infty}\frac{P(x)}{Q(x)}\,dx = 2\pi i\sum_{\operatorname{Im} a_k > 0}\operatorname{Res}\left(\frac{P}{Q}, a_k\right).$$« -/
theorem realni_integral (P Q : Polynomial ℂ) (h : P.natDegree + 2 ≤ Q.natDegree) (hr : ∀ x : ℝ, Q.eval (x : ℂ) ≠ 0) :
    ∃ ρ : ℂ → ℂ, (∀ a, Res (fun z => P.eval z / Q.eval z) a (ρ a)) ∧ Integrable (fun x : ℝ => P.eval (x : ℂ) / Q.eval (x : ℂ)) ∧ ∫ x : ℝ, P.eval (x : ℂ) / Q.eval (x : ℂ) = 2 * Real.pi * I * ∑ a ∈ Zg Q, ρ a := by
  (have hQ : Q ≠ 0 := fun e => hr 0 (by simp [e])); obtain ⟨ρ, hρ⟩ := resP (P := P) hQ (E := fun _ => 1) (by fun_prop); (have := pq h hr (E := fun _ => 1) (by fun_prop) (by simp) fun a _ => hρ a); simp only [mul_one] at hρ this; exact ⟨ρ, hρ, this.2⟩
/-- pomozno -/ theorem q1p (x : ℝ) : (Polynomial.X ^ 2 + 1 : Polynomial ℂ).eval (x : ℂ) ≠ 0 := by (have : (x : ℂ) ^ 2 + 1 = ((x ^ 2 + 1 : ℝ) : ℂ) := by push_cast; ring); simp only [Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one]; rw [this]; exact_mod_cast (by positivity : x ^ 2 + 1 ≠ 0)
/-- pomozno -/ theorem q1d : (1 : Polynomial ℂ).natDegree + 2 ≤ (Polynomial.X ^ 2 + 1 : Polynomial ℂ).natDegree := by rw [show (Polynomial.X ^ 2 + 1 : Polynomial ℂ).natDegree = 2 by compute_degree!]; simp
example := realni_integral 1 (Polynomial.X ^ 2 + 1) q1d q1p
/-- Vsi poli zgornje polravnine so za velik M znotraj poti; na loku je |P/Q| ≤ K/M², prispevek loka je največ πK/M in gre proti 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#realni-dokaz
besedilo: »**Dokaz.** Za dovolj velik $M$ pot objame vse pole zgornje polravnine. Na loku je $\left|\frac{P}{Q}\right| \le \frac{K}{M^2}$ za neko konstanto $K$, dolžina loka je $\pi M$. Prispevek loka je zato po absolutni vrednosti največ $\frac{\pi K}{M}$, kar gre proti $0$. $\square$« -/
theorem realni_dokaz (P Q : Polynomial ℂ) (h : P.natDegree + 2 ≤ Q.natDegree) (hr : ∀ x : ℝ, Q.eval (x : ℂ) ≠ 0) :
    ∃ K > 0, (∀ᶠ M : ℝ in atTop, (∀ a ∈ Zg Q, ‖a‖ < M) ∧ (∀ z : ℂ, ‖z‖ = M → ‖P.eval z / Q.eval z‖ ≤ K / M ^ 2) ∧ ‖Lok (fun z => P.eval z / Q.eval z) M‖ ≤ Real.pi * K / M) ∧ Tendsto (fun M : ℝ => Real.pi * K / M) atTop (𝓝 0) := by
  (have hQ : Q ≠ 0 := fun e => hr 0 (by simp [e])); obtain ⟨K, hK, M0, hM, b⟩ := pada h hQ; refine ⟨K, hK, ?_, tendsto_const_nhds.div_atTop tendsto_id⟩; filter_upwards [eventually_ge_atTop M0, (Filter.eventually_all_finset (Zg Q)).mpr fun a _ => eventually_gt_atTop ‖a‖] with M h1 h2
  (have b' : ∀ z : ℂ, ‖z‖ = M → ‖P.eval z / Q.eval z‖ ≤ K / M ^ 2 := fun z hz => by rw [← hz]; exact b z (by rw [hz]; exact h1)); have M1 := hM.trans_le h1; exact ⟨h2, b', (lokb M1.le fun z _ hz => b' z hz).trans_eq (by field_simp)⟩
example := realni_dokaz 1 (Polynomial.X ^ 2 + 1) q1d q1p
/-- Integral z nihanjem kot limita integralov po [−M, M], že pri deg Q ≥ deg P + 1; ničle Q, ki štejejo, so v zgornji polravnini.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#nihanje
besedilo: »$$\int_{-\infty}^{\infty}\frac{P(x)}{Q(x)}\,e^{i\omega x}\,dx$$« -/
theorem nihanje (P Q : Polynomial ℂ) (ω : ℝ) (hω : 0 < ω) (h : P.natDegree + 1 ≤ Q.natDegree) (hr : ∀ x : ℝ, Q.eval (x : ℂ) ≠ 0) :
    ∃ ρ : ℂ → ℂ, (∀ a, Res (fun z => P.eval z / Q.eval z * Complex.exp (I * ω * z)) a (ρ a)) ∧ Tendsto (fun M : ℝ => ∫ x in -M..M, P.eval (x : ℂ) / Q.eval (x : ℂ) * Complex.exp (I * ω * x)) atTop (𝓝 (2 * Real.pi * I * ∑ a ∈ Zg Q, ρ a)) := by
  (have hQ : Q ≠ 0 := fun e => hr 0 (by simp [e])); obtain ⟨ρ, hρ⟩ := resP (P := P) hQ (expd ω); obtain ⟨K, hK, M0, hM, b⟩ := pada h hQ; obtain ⟨δ, hδ, dq⟩ := pasQ hQ hr; refine ⟨ρ, hρ, poosi hδ _ ρ (fun z hz hS => adx _ (expd ω) (dq z hz hS)) (fun a _ => hρ a) (fun a ha => ((zg hQ a).mp ha).2) ?_⟩
  have t : Tendsto (fun M : ℝ => Real.pi * (K / M ^ 1) / ω) atTop (𝓝 0) := by (have : Tendsto (fun M : ℝ => K / M ^ 1) atTop (𝓝 0) := by simp only [pow_one]; exact tendsto_const_nhds.div_atTop tendsto_id); simpa using (this.const_mul Real.pi).div_const ω
  refine squeeze_zero_norm' ?_ t; filter_upwards [eventually_ge_atTop M0] with M h1; exact jorl hω (hM.trans_le h1) fun z _ hz => by rw [← hz]; exact b z (by rw [hz]; exact h1)
example := nihanje 1 (Polynomial.X ^ 2 + 1) 1 one_pos (by have := q1d; omega) q1p
/-- Ocena eksponentnega faktorja v zgornji polravnini; pri realnih koeficientih in razliki stopenj vsaj 2 je integral s kosinusom realni del.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#nihanje-ocena
besedilo: »Pri razliki stopenj vsaj $2$ lok izgine z isto oceno, ker je v zgornji polravnini $|e^{i\omega z}| = e^{-\omega \operatorname{Im} z} \le 1$« -/
theorem nihanje_ocena (ω : ℝ) (hω : 0 < ω) : (∀ z : ℂ, 0 ≤ z.im → ‖Complex.exp (I * ω * z)‖ = Real.exp (-(ω * z.im)) ∧ Real.exp (-(ω * z.im)) ≤ 1) ∧
    ∀ P Q : Polynomial ℂ, P.natDegree + 2 ≤ Q.natDegree → (∀ x : ℝ, Q.eval (x : ℂ) ≠ 0) → Tendsto (Lok fun z => P.eval z / Q.eval z * Complex.exp (I * ω * z)) atTop (𝓝 0) := by
  refine ⟨fun z hz => ⟨expn ω z, by rw [← expn]; exact exp1 hω.le z hz⟩, fun P Q h hr => ?_⟩; obtain ⟨ρ, hρ⟩ := resP (P := P) (Q := Q) (fun e => hr 0 (by simp [e])) (expd ω); (obtain ⟨⟨K, hK⟩, -⟩ := pq h hr (expd ω) (exp1 hω.le) fun a _ => hρ a); exact squeeze_zero_norm' hK (tendsto_const_nhds.div_atTop tendsto_id)
example := nihanje_ocena 1 one_pos
/-- Račun z eksplicitno množico polov.
pomozno -/
theorem pqS {P Q : Polynomial ℂ} (h : P.natDegree + 2 ≤ Q.natDegree) {ω : ℝ} (hω : 0 ≤ ω) (S : Finset ℂ) (hS : ∀ a, Q.eval a = 0 ∧ 0 < a.im ↔ a ∈ S) (hr : ∀ x : ℝ, Q.eval (x : ℂ) ≠ 0) {ρ : ℂ → ℂ}
    (hρ : ∀ a ∈ S, Res (fun z => P.eval z / Q.eval z * Complex.exp (I * ω * z)) a (ρ a)) : Integrable (fun x : ℝ => P.eval (x : ℂ) / Q.eval (x : ℂ) * Complex.exp (I * ω * x)) ∧ ∫ x : ℝ, P.eval (x : ℂ) / Q.eval (x : ℂ) * Complex.exp (I * ω * x) = 2 * Real.pi * I * ∑ a ∈ S, ρ a := by
  (have : Zg Q = S := Finset.ext fun a => (zg (fun e => hr 0 (by simp [e])) a).trans (hS a)); rw [← this] at hρ ⊢; exact (pq h hr (expd ω) (exp1 hω) hρ).2
/-- pomozno -/ theorem zrw (w : ℝ) (z : ℂ) : z ^ 2 + w ^ 2 = 0 ↔ z = I * w ∨ z = -(I * w) := by rw [← sq_eq_sq_iff_eq_or_eq_neg, mul_pow, Complex.I_sq]; constructor <;> intro h <;> linear_combination h
/-- pomozno -/ theorem rew {w : ℝ} (hw : 0 < w) (ω : ℝ) : Res (fun z => Complex.exp (I * ω * z) / (z ^ 2 + w ^ 2)) (I * w) (Real.exp (-(ω * w)) / (2 * (I * w))) := by
  (have w0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw.ne'); refine rkv (P := fun z => Complex.exp (I * ω * z)) (Q := fun z => z ^ 2 + w ^ 2) (q' := 2 * (I * w)) (expd ω) (by fun_prop) ((zrw w _).mpr (.inl rfl)) (((hasDerivAt_pow 2 (I * w : ℂ)).add_const _).congr_deriv (by simp)) (by simp [w0]) ?_
  rw [Complex.ofReal_exp]; congr 2; push_cast; linear_combination (ω * w : ℂ) * Complex.I_sq
/-- Integral e^{iωx}/(x² + w²) po realni osi.
pomozno -/
theorem lorc {w ω : ℝ} (hw : 0 < w) (hω : 0 ≤ ω) : Integrable (fun x : ℝ => Complex.exp (I * ω * x) / (x ^ 2 + w ^ 2)) ∧ ∫ x : ℝ, Complex.exp (I * ω * x) / (x ^ 2 + w ^ 2) = Real.pi * Real.exp (-(ω * w)) / w := by
  (have w0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw.ne'); have e : ∀ z : ℂ, (1 : Polynomial ℂ).eval z / (Polynomial.X ^ 2 + Polynomial.C ((w : ℂ) ^ 2)).eval z * Complex.exp (I * ω * z) = Complex.exp (I * ω * z) / (z ^ 2 + w ^ 2) := fun z => by simp; ring
  (have dg : (Polynomial.X ^ 2 + Polynomial.C ((w : ℂ) ^ 2) : Polynomial ℂ).natDegree = 2 := by compute_degree!); have := pqS (P := 1) (Q := Polynomial.X ^ 2 + Polynomial.C ((w : ℂ) ^ 2)) (by rw [dg]; simp) hω {I * w} (fun a => ?_) (fun x => ?_) (ρ := fun _ => Real.exp (-(ω * w)) / (2 * (I * w))) fun a ha => ?_
  · simp only [e] at this; refine ⟨this.1, this.2.trans ?_⟩; rw [Finset.sum_singleton]; field_simp
  · simp only [Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_C, Finset.mem_singleton]; rw [zrw]; refine ⟨fun ⟨h1, h2⟩ => h1.resolve_right fun h => ?_, fun h => ⟨.inl h, by rw [h]; simpa using hw⟩⟩; rw [h] at h2; simp at h2; linarith
  · simp only [Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_C]; (have : (x : ℂ) ^ 2 + w ^ 2 = ((x ^ 2 + w ^ 2 : ℝ) : ℂ) := by push_cast; ring); rw [this]; exact_mod_cast (by positivity : x ^ 2 + w ^ 2 ≠ 0)
  · simp only [e]; rw [Finset.mem_singleton.mp ha]; exact rew hw ω
/-- pomozno -/ theorem kosw {w ω : ℝ} (hw : 0 < w) (hω : 0 ≤ ω) : ∫ x : ℝ, Real.cos (ω * x) / (x ^ 2 + w ^ 2) = Real.pi * Real.exp (-(ω * w)) / w := by
  (obtain ⟨h1, h2⟩ := lorc hw hω; have := Complex.reCLM.integral_comp_comm h1; rw [h2] at this; have r : (Real.pi * Real.exp (-(ω * w)) / w : ℂ) = ((Real.pi * Real.exp (-(ω * w)) / w : ℝ) : ℂ) := by push_cast; ring); rw [r] at this; refine Eq.trans (integral_congr_ae (.of_forall fun x => ?_)) this
  (have d : (x : ℂ) ^ 2 + w ^ 2 = ((x ^ 2 + w ^ 2 : ℝ) : ℂ) := by push_cast; ring); simp only [Complex.reCLM_apply]; rw [d, Complex.div_ofReal_re, show I * ω * x = ((ω * x : ℝ) : ℂ) * I by push_cast; ring, Complex.exp_ofReal_mul_I_re]
/-- pomozno -/ theorem kos11 : ∫ x : ℝ, Real.cos x / (1 + x ^ 2) = Real.pi / Real.exp 1 := by have := kosw one_pos zero_le_one; simp only [one_mul, mul_one, one_pow, div_one] at this; rw [Real.exp_neg, ← div_eq_mul_inv] at this; rw [← this]; congr 1; funext x; rw [add_comm]
/-- Integral iz uvoda.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#uvod-integral
besedilo: »Integral funkcije $\frac{\cos x}{1 + x^2}$ po vsej realni osi je $\frac{\pi}{e}$« -/
theorem uvod_integral : ∫ x : ℝ, Real.cos x / (1 + x ^ 2) = Real.pi / Real.exp 1 := kos11
/-- Residuum funkcije e^{iz}/(1 + z²) v i in integral.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kosinus-integral
besedilo: »$$\int_{-\infty}^{\infty}\frac{\cos x}{1 + x^2}\,dx = 2\pi i\cdot\frac{e^{-1}}{2i} = \frac{\pi}{e}.$$« -/
theorem kosinus_integral : Res (fun z => Complex.exp (I * z) / (1 + z ^ 2)) I (Real.exp (-1) / (2 * I)) ∧ ((∫ x : ℝ, Real.cos x / (1 + x ^ 2) : ℝ) : ℂ) = 2 * Real.pi * I * (Real.exp (-1) / (2 * I)) ∧ ∫ x : ℝ, Real.cos x / (1 + x ^ 2) = Real.pi / Real.exp 1 := by
  refine ⟨by simpa [add_comm] using rew one_pos 1, ?_, kos11⟩; rw [kos11, Real.exp_neg]; push_cast; field_simp
/-- pomozno -/ theorem ei (θ : ℝ) : (Complex.cos θ = 1 / 2 * (Complex.exp (I * θ) + 1 / Complex.exp (I * θ))) ∧ Complex.sin θ = 1 / (2 * I) * (Complex.exp (I * θ) - 1 / Complex.exp (I * θ)) := by
  rw [one_div (Complex.exp _), ← Complex.exp_neg, mul_comm I]; refine ⟨by rw [Complex.cos, neg_mul]; ring, ?_⟩; rw [Complex.sin, neg_mul, eq_comm, div_mul_eq_mul_div, div_eq_div_iff (by simp) two_ne_zero]; linear_combination 2 * (Complex.exp (θ * I) - Complex.exp (-(θ * I))) * Complex.I_sq
/-- pomozno -/ theorem kro (F : ℂ → ℂ) : (∮ z in C(0, 1), F z / (I * z)) = ∫ θ in (0 : ℝ)..2 * Real.pi, F (Complex.exp (I * θ)) := by
  (rw [circleIntegral]; refine intervalIntegral.integral_congr fun t _ => ?_); have := Complex.exp_ne_zero (t * I); simp only [deriv_circleMap, circleMap, smul_eq_mul, zero_add, Complex.ofReal_one, one_mul]; rw [mul_comm I (t : ℂ)]; field_simp
/-- Zamenjava z = e^{iθ}: izraza za kosinus in sinus, dz = iz dθ in prehod integrala na enotsko krožnico.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#zamenjava
besedilo: »$$\cos\theta = \frac12\left(z + \frac1z\right), \quad \sin\theta = \frac{1}{2i}\left(z - \frac1z\right), \quad d\theta = \frac{dz}{iz}.$$« -/
theorem zamenjava : (∀ θ : ℝ, (Complex.cos θ = 1 / 2 * (Complex.exp (I * θ) + 1 / Complex.exp (I * θ)) ∧ Complex.sin θ = 1 / (2 * I) * (Complex.exp (I * θ) - 1 / Complex.exp (I * θ))) ∧ HasDerivAt (fun θ : ℝ => Complex.exp (I * θ)) (I * Complex.exp (I * θ)) θ) ∧
    ∀ R : ℂ → ℂ → ℂ, (∫ θ in (0 : ℝ)..2 * Real.pi, R (Complex.cos θ) (Complex.sin θ)) = ∮ z in C(0, 1), R (1 / 2 * (z + 1 / z)) (1 / (2 * I) * (z - 1 / z)) / (I * z) := by
  refine ⟨fun θ => ⟨ei θ, by simpa using lokd 1 θ⟩, fun R => ?_⟩; rw [kro fun z => R (1 / 2 * (z + 1 / z)) (1 / (2 * I) * (z - 1 / z))]; exact intervalIntegral.integral_congr fun θ _ => by simp only [(ei θ).1, (ei θ).2]
/-- Ploščina pod 1/(1 + x²) iz residuuma v i.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#preizkus-arctg
besedilo: »*Hiter preizkus:* izračunaj $\int_{-\infty}^{\infty}\frac{dx}{1 + x^2}$ z residuumom v $i$. ($2\pi i\cdot\frac{1}{2i} = \pi$, enako kot z arkus tangensom.)« -/
theorem preizkus_arctg : Res (fun z => 1 / (z ^ 2 + 1)) I (1 / (2 * I)) ∧ 2 * Real.pi * I * (1 / (2 * I)) = (Real.pi : ℂ) ∧ ∫ x : ℝ, 1 / (1 + x ^ 2) = Real.pi := by
  refine ⟨ri, by field_simp, ?_⟩; have := kosw one_pos le_rfl; simp only [zero_mul, Real.cos_zero, neg_zero, Real.exp_zero, one_pow, mul_one, div_one] at this; rw [← this]; congr 1; funext x; rw [add_comm]
/-! ## Rešeni primeri -/
/-- pomozno -/ theorem polw : Pol w12 1 1 ∧ Pol w12 2 1 := by
  have k : ∀ a q', (5 * a - 7 : ℂ) ≠ 0 → I * (a - 1) * (a - 2) = 0 → HasDerivAt (fun z : ℂ => I * (z - 1) * (z - 2)) q' a → q' ≠ 0 → Pol w12 a 1 := fun a q' p0 q0 hd q1 => by
    obtain ⟨g, h1, h2, h3⟩ := kvoc (p := fun z => 5 * z - 7) (q := fun z => I * (z - 1) * (z - 2)) ((by fun_prop : Differentiable ℂ fun z : ℂ => 5 * z - 7).analyticAt a) ((by fun_prop : Differentiable ℂ fun z : ℂ => I * (z - 1) * (z - 2)).analyticAt a) q0 hd q1
    exact pol_pol le_rfl h1 (by rw [h2]; exact div_ne_zero p0 q1) (eventually_nhdsWithin_of_forall fun z hz => by simpa [w12] using h3 z hz)
  exact ⟨k 1 _ (by norm_num) (by simp) (dw 1) (by norm_num), k 2 _ (by norm_num) (by simp) (dw 2) (by norm_num)⟩
/-- Formuli, uporabljeni na w: residuum v obeh polih je limita (z − a) w(z), integral po |z| = 3 pa 2πi krat vsota.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#vrtinca-formula
besedilo: »$\oint_C w\,dz = 2\pi i\sum\operatorname{Res}(w, a_k)$, $\quad \operatorname{Res}(w, a) = \lim_{z \to a}(z - a)\,w(z)$« -/
theorem vrtinca_formula : (∃ ρ, Res w12 1 ρ ∧ Tendsto (fun z => (z - 1) * w12 z) (𝓝[≠] 1) (𝓝 ρ) ∧ ρ = 2 / I) ∧ (∃ ρ, Res w12 2 ρ ∧ Tendsto (fun z => (z - 2) * w12 z) (𝓝[≠] 2) (𝓝 ρ) ∧ ρ = 3 / I) ∧ (∮ z in C(0, 3), w12 z) = 2 * Real.pi * I * (2 / I + 3 / I) := by
  obtain ⟨ρ, h1, h2⟩ := residuum_pol1 w12 1 polw.1; obtain ⟨σ, h3, h4⟩ := residuum_pol1 w12 2 polw.2; refine ⟨⟨ρ, h1, h2, res_en h1 w1⟩, ⟨σ, h3, h4, res_en h3 w2⟩, ?_⟩; rw [(w12i 0 3 three_pos).2.2 (by simp) (by norm_num)]; field_simp; norm_num
/-- Pola prve stopnje v 1 in 2; števec tam ni 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#vrtinca-pola
besedilo: »Pola prve stopnje sta $1$ in $2$, saj števec tam ni $0$.« -/
theorem vrtinca_pola : (Pol w12 1 1 ∧ Pol w12 2 1) ∧ (5 * 1 - 7 : ℂ) ≠ 0 ∧ (5 * 2 - 7 : ℂ) ≠ 0 := ⟨polw, by norm_num, by norm_num⟩
/-- Residuuma hitrosti.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#vrtinca-residuuma
besedilo: »$\operatorname{Res}(w, 1) = \frac{5 - 7}{i(1 - 2)} = \frac{2}{i}$ in $\operatorname{Res}(w, 2) = \frac{10 - 7}{i(2 - 1)} = \frac{3}{i}$.« -/
theorem vrtinca_residuuma : (Res w12 1 ((5 - 7) / (I * (1 - 2))) ∧ (5 - 7) / (I * (1 - 2)) = 2 / I) ∧ Res w12 2 ((10 - 7) / (I * (2 - 1))) ∧ (10 - 7) / (I * (2 - 1)) = 3 / I := by (have a : (5 - 7) / (I * (1 - 2)) = 2 / I := by field_simp; norm_num); (have b : (10 - 7) / (I * (2 - 1)) = 3 / I := by field_simp; norm_num); rw [a, b]; exact ⟨⟨w1, rfl⟩, w2, rfl⟩
/-- Krožnica |z| = 1,5 objame samo pol 1.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#vrtinca-mala
besedilo: »Krožnica $|z| = 1{,}5$ objame samo pol $1$: integral je $2\pi i\cdot\frac{2}{i} = 4\pi$.« -/
theorem vrtinca_mala : (1 ∈ Metric.ball (0 : ℂ) 1.5 ∧ 2 ∉ Metric.closedBall (0 : ℂ) 1.5) ∧ (∮ z in C(0, 1.5), w12 z) = 2 * Real.pi * I * (2 / I) ∧ 2 * Real.pi * I * (2 / I) = (4 * Real.pi : ℂ) := by
  (have e : 2 * Real.pi * I * (2 / I) = (4 * Real.pi : ℂ) := by field_simp; norm_num); (have i : 1 ∈ Metric.ball (0 : ℂ) 1.5 ∧ 2 ∉ Metric.closedBall (0 : ℂ) 1.5 := by norm_num); exact ⟨i, by rw [e]; exact (w12i 0 1.5 (by norm_num)).1 i.1 i.2, e⟩
/-- Krožnica |z| = 3 objame oba pola.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#vrtinca-velika
besedilo: »Krožnica $|z| = 3$ objame oba: integral je $2\pi i\cdot\frac{5}{i} = 10\pi$.« -/
theorem vrtinca_velika : (1 ∈ Metric.ball (0 : ℂ) 3 ∧ 2 ∈ Metric.ball (0 : ℂ) 3) ∧ (∮ z in C(0, 3), w12 z) = 2 * Real.pi * I * (5 / I) ∧ 2 * Real.pi * I * (5 / I) = (10 * Real.pi : ℂ) := by
  (have e : 2 * Real.pi * I * (5 / I) = (10 * Real.pi : ℂ) := by field_simp; norm_num); (have i : 1 ∈ Metric.ball (0 : ℂ) 3 ∧ 2 ∈ Metric.ball (0 : ℂ) 3 := by norm_num); exact ⟨i, by rw [e]; exact (w12i 0 3 three_pos).2.2 i.1 i.2, e⟩
/-- Cirkulaciji (realna dela) in imaginarna dela 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#vrtinca-odgovor
besedilo: »Odgovor: $\Gamma_1 = 4\pi \approx 12{,}6\,\mathrm{m^2/s}$ in $\Gamma_2 = 10\pi \approx 31{,}4\,\mathrm{m^2/s}$. Imaginarni del je $0$, zato skozi krožnici ni neto pretoka.« -/
theorem vrtinca_odgovor : ((∮ z in C(0, 1.5), w12 z).re = 4 * Real.pi ∧ |4 * Real.pi - 12.6| ≤ 0.05) ∧ ((∮ z in C(0, 3), w12 z).re = 10 * Real.pi ∧ |10 * Real.pi - 31.4| ≤ 0.05) ∧ (∮ z in C(0, 1.5), w12 z).im = 0 ∧ (∮ z in C(0, 3), w12 z).im = 0 := by
  (have a : (∮ z in C(0, 1.5), w12 z) = ((4 * Real.pi : ℝ) : ℂ) := by rw [vrtinca_mala.2.1, vrtinca_mala.2.2]; push_cast; rfl); have b : (∮ z in C(0, 3), w12 z) = ((10 * Real.pi : ℝ) : ℂ) := by rw [vrtinca_velika.2.1, vrtinca_velika.2.2]; push_cast; rfl
  have := Real.pi_gt_d4; have := Real.pi_lt_d4; rw [a, b]; simp only [Complex.ofReal_re, Complex.ofReal_im, and_self, and_true, true_and]; constructor <;> rw [abs_le] <;> constructor <;> linarith
/-- pomozno -/ theorem kon (z : ℂ) : 0.3 * z ^ 2 + z + 0.3 = 0.3 * (z + 1 / 3) * (z + 3) := by ring
/-- pomozno -/ theorem kon0 (z : ℂ) : 0.3 * z ^ 2 + z + 0.3 = 0 ↔ z = -(1 / 3) ∨ z = -3 := by rw [kon, mul_eq_zero, mul_eq_zero, or_iff_right (by norm_num : (0.3 : ℂ) ≠ 0), eq_neg_iff_add_eq_zero, eq_neg_iff_add_eq_zero]
/-- pomozno -/ theorem konr : Res (fun z => 1 / (0.3 * z ^ 2 + z + 0.3)) (-(1 / 3)) 1.25 := rkv (P := fun _ => 1) (Q := fun z => 0.3 * z ^ 2 + z + 0.3) (q' := 0.8) (by fun_prop) (by fun_prop) (by norm_num)
  (((((hasDerivAt_pow 2 (-(1 / 3) : ℂ)).const_mul 0.3).add (hasDerivAt_id' _)).add_const _).congr_deriv (by norm_num)) (by norm_num) (by norm_num)
/-- pomozno -/ theorem koni : (∮ z in C(0, 1), 1 / (0.3 * z ^ 2 + z + 0.3)) = 2 * Real.pi * I * 1.25 := by
  rw [izrek (f := fun z => 1 / (0.3 * z ^ 2 + z + 0.3)) {-(1 / 3)} (fun _ => 1.25) (U := Metric.closedBall 0 1) (fun z hz h => dkv (P := fun _ => 1) (Q := fun z => 0.3 * z ^ 2 + z + 0.3) (by fun_prop) (by fun_prop) fun e => ?_) (fun a ha => by rw [Finset.mem_singleton.mp ha]; exact konr) one_pos subset_rfl (fun a ha => by rw [Finset.mem_singleton.mp ha]; norm_num), Finset.sum_singleton]
  rcases (kon0 z).mp e with e | e
  · exact h (by simp [e])
  · rw [e] at hz; norm_num at hz
/-- pomozno -/ theorem kon1 : (∮ z in C(0, 1), 1 / (I * (0.3 * z ^ 2 + z + 0.3))) = 1 / I * ∮ z in C(0, 1), 1 / (0.3 * z ^ 2 + z + 0.3) := by rw [← circleIntegral.integral_const_mul]; exact circleIntegral.integral_congr zero_le_one fun z _ => by beta_reduce; rw [one_div_mul_one_div]
/-- pomozno -/ theorem kon2 : ((∫ θ in (0 : ℝ)..2 * Real.pi, 1 / (1 + 0.6 * Real.cos θ) : ℝ) : ℂ) = ∮ z in C(0, 1), 1 / (I * (0.3 * z ^ 2 + z + 0.3)) := by
  (have := kro fun z => 1 / (1 + 0.6 * (1 / 2 * (z + 1 / z)))); rw [← intervalIntegral.integral_ofReal, Eq.comm]; refine Eq.trans (circleIntegral.integral_congr zero_le_one fun z hz => ?_) (this.trans (intervalIntegral.integral_congr fun θ _ => ?_))
  · (have z0 : z ≠ 0 := fun e => by rw [e] at hz; simp at hz); beta_reduce; rw [div_div, show (1 + 0.6 * (1 / 2 * (z + 1 / z))) * (I * z) = I * (0.3 * z ^ 2 + z + 0.3) by field_simp; ring]
  · beta_reduce; rw [← (ei θ).1]; push_cast; ring_nf
/-- pomozno -/ theorem kon3 : ∫ θ in (0 : ℝ)..2 * Real.pi, 1 / (1 + 0.6 * Real.cos θ) = 2.5 * Real.pi := by (have := kon2; rw [kon1, koni] at this; have e : 1 / I * (2 * Real.pi * I * 1.25) = ((2.5 * Real.pi : ℝ) : ℂ) := by push_cast; field_simp; norm_num); rw [e] at this; exact_mod_cast this
/-- Zamenjava v integralu primera: pred krajšanjem.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#komet-zamenjava
besedilo: »$z = e^{i\theta}$, $\quad \cos\theta = \frac12\left(z + \frac1z\right)$, $\quad d\theta = \frac{dz}{iz}$« -/
theorem komet_zamenjava : (∀ θ : ℝ, Complex.cos θ = 1 / 2 * (Complex.exp (I * θ) + 1 / Complex.exp (I * θ))) ∧ ((∫ θ in (0 : ℝ)..2 * Real.pi, 1 / (1 + 0.6 * Real.cos θ) : ℝ) : ℂ) = ∮ z in C(0, 1), 1 / (1 + 0.6 * (1 / 2 * (z + 1 / z))) / (I * z) := by
  refine ⟨fun θ => (ei θ).1, ?_⟩; rw [kro fun z => 1 / (1 + 0.6 * (1 / 2 * (z + 1 / z))), ← intervalIntegral.integral_ofReal]; exact intervalIntegral.integral_congr fun θ _ => by beta_reduce; rw [← (ei θ).1]; push_cast; ring_nf
/-- Parameter elipse.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#komet-parameter
besedilo: »$p = 10 \cdot (1 - 0{,}36) = 6{,}4\,\mathrm{au}$« -/
theorem komet_parameter : (10 * (1 - 0.6 ^ 2) : ℝ) = 10 * (1 - 0.36) ∧ (10 * (1 - 0.36) : ℝ) = 6.4 := by norm_num
/-- Integral po zamenjavi in krajšanju.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#komet-integral
besedilo: »$$I = \oint_{|z|=1}\frac{dz}{i\,(0{,}3z^2 + z + 0{,}3)}.$$« -/
theorem komet_integral : ((∫ θ in (0 : ℝ)..2 * Real.pi, 1 / (1 + 0.6 * Real.cos θ) : ℝ) : ℂ) = ∮ z in C(0, 1), 1 / (I * (0.3 * z ^ 2 + z + 0.3)) := kon2
/-- Ničli imenovalca; v enotskem krogu je samo −1/3.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#komet-nicli
besedilo: »Ničli imenovalca: $z = \frac{-1 \pm \sqrt{1 - 0{,}36}}{0{,}6} = \frac{-1 \pm 0{,}8}{0{,}6}$, to sta $-\frac13$ in $-3$. V enotskem krogu je samo $-\frac13$.« -/
theorem komet_nicli : (∀ z : ℂ, 0.3 * z ^ 2 + z + 0.3 = 0 ↔ z = -(1 / 3) ∨ z = -3) ∧ (√(1 - 0.36) = 0.8 ∧ ((-1 + 0.8) / 0.6 : ℝ) = -(1 / 3) ∧ ((-1 - 0.8) / 0.6 : ℝ) = -3) ∧ ‖(-(1 / 3) : ℂ)‖ < 1 ∧ 1 < ‖(-3 : ℂ)‖ := ⟨kon0, ⟨by rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num, by norm_num, by norm_num⟩, by norm_num, by norm_num⟩
/-- Residuum v −1/3: odvod imenovalca je 0,8.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#komet-residuum
besedilo: »Residuum funkcije $\frac{1}{0{,}3z^2 + z + 0{,}3}$ po formuli za kvocient: odvod imenovalca $0{,}6z + 1$ je v $-\frac13$ enak $0{,}8$, residuum je $\frac{1}{0{,}8} = 1{,}25$.« -/
theorem komet_residuum : (∀ z : ℂ, HasDerivAt (fun z : ℂ => 0.3 * z ^ 2 + z + 0.3) (0.6 * z + 1) z) ∧ (0.6 * -(1 / 3) + 1 : ℂ) = 0.8 ∧ Res (fun z => 1 / (0.3 * z ^ 2 + z + 0.3)) (-(1 / 3)) (1 / 0.8) ∧ (1 / 0.8 : ℂ) = 1.25 := by
  (have e : (1 / 0.8 : ℂ) = 1.25 := by norm_num); exact ⟨fun z => ((((hasDerivAt_pow 2 z).const_mul 0.3).add (hasDerivAt_id' _)).add_const _).congr_deriv (by norm_num; ring), by norm_num, by rw [e]; exact konr, e⟩
/-- Vrednost integrala I.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#komet-vrednost
besedilo: »$I = \frac{1}{i}\cdot 2\pi i\cdot 1{,}25 = 2{,}5\pi$.« -/
theorem komet_vrednost : 1 / I * (2 * Real.pi * I) * 1.25 = (2.5 * Real.pi : ℂ) ∧ ∫ θ in (0 : ℝ)..2 * Real.pi, 1 / (1 + 0.6 * Real.cos θ) = 2.5 * Real.pi := ⟨by field_simp; norm_num, kon3⟩
/-- Povprečje r = p/(1 + e cos θ) po kotu pri p = 6,4 in e = 0,6.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#komet-povprecje
besedilo: »$\bar r = \frac{6{,}4 \cdot 2{,}5\pi}{2\pi} = 8\,\mathrm{au}$.« -/
theorem komet_povprecje : 1 / (2 * Real.pi) * (∫ θ in (0 : ℝ)..2 * Real.pi, 6.4 / (1 + 0.6 * Real.cos θ)) = 6.4 * (2.5 * Real.pi) / (2 * Real.pi) ∧ 6.4 * (2.5 * Real.pi) / (2 * Real.pi) = 8 := by
  (have : (∫ θ in (0 : ℝ)..2 * Real.pi, 6.4 / (1 + 0.6 * Real.cos θ)) = 6.4 * ∫ θ in (0 : ℝ)..2 * Real.pi, 1 / (1 + 0.6 * Real.cos θ) := by rw [← intervalIntegral.integral_const_mul]; congr 1; funext θ; rw [mul_one_div]); have p := Real.pi_ne_zero; rw [this, kon3]; exact ⟨by ring, by field_simp; norm_num⟩
/-- Mala polos elipse je 8 au.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#komet-mala-polos
besedilo: »Odgovor: povprečje po kotu je $8\,\mathrm{au}$, enako mali polosi $a\sqrt{1 - e^2}$« -/
theorem komet_mala_polos : 10 * √(1 - 0.6 ^ 2) = 8 ∧ 1 / (2 * Real.pi) * (∫ θ in (0 : ℝ)..2 * Real.pi, 6.4 / (1 + 0.6 * Real.cos θ)) = 10 * √(1 - 0.6 ^ 2) := by (have : √(1 - 0.6 ^ 2) = 0.8 := by rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num); rw [this, komet_povprecje.1, komet_povprecje.2]; norm_num
/-- Razcep imenovalca pri tresenju stroja.
pomozno -/
theorem st0 (z : ℂ) : z ^ 4 - 6 * z ^ 2 + 25 = 0 ↔ (z = 2 + I ∨ z = -2 + I) ∨ z = 2 - I ∨ z = -2 - I := by (have : z ^ 4 - 6 * z ^ 2 + 25 = ((z - (2 + I)) * (z - (-2 + I))) * ((z - (2 - I)) * (z - (-2 - I))) := by linear_combination (2 * z ^ 2 + 9 - I ^ 2 : ℂ) * Complex.I_sq); rw [this, mul_eq_zero, mul_eq_zero, mul_eq_zero]; simp only [sub_eq_zero]
/-- pomozno -/ theorem std (z : ℂ) : HasDerivAt (fun z : ℂ => z ^ 4 - 6 * z ^ 2 + 25) (4 * z * (z ^ 2 - 3)) z := (((hasDerivAt_pow 4 z).sub ((hasDerivAt_pow 2 z).const_mul 6)).add_const _).congr_deriv (by norm_num; ring)
/-- pomozno -/ theorem st1 : (2 + I) ^ 2 = 3 + 4 * I ∧ 4 * (2 + I) * ((2 + I) ^ 2 - 3) = 16 * (-1 + 2 * I) ∧ 1 / (16 * (-1 + 2 * I)) = (-1 - 2 * I) / 80 := by
  (have n : (-1 + 2 * I : ℂ) ≠ 0 := fun e => by have := congrArg Complex.re e; norm_num at this); refine ⟨by linear_combination Complex.I_sq, by linear_combination (4 * I + 24) * Complex.I_sq, ?_⟩; rw [div_eq_div_iff (mul_ne_zero (by norm_num) n) (by norm_num)]; linear_combination 64 * Complex.I_sq
/-- pomozno -/ theorem st2 : (-2 + I) ^ 2 = 3 - 4 * I ∧ 4 * (-2 + I) * ((-2 + I) ^ 2 - 3) = 16 * (1 + 2 * I) ∧ 1 / (16 * (1 + 2 * I)) = (1 - 2 * I) / 80 := by
  (have n : (1 + 2 * I : ℂ) ≠ 0 := fun e => by have := congrArg Complex.re e; norm_num at this); refine ⟨by linear_combination Complex.I_sq, by linear_combination (4 * I - 24) * Complex.I_sq, ?_⟩; rw [div_eq_div_iff (mul_ne_zero (by norm_num) n) (by norm_num)]; linear_combination 64 * Complex.I_sq
/-- pomozno -/ theorem str (a r : ℂ) (h0 : a ^ 4 - 6 * a ^ 2 + 25 = 0) (h1 : 4 * a * (a ^ 2 - 3) ≠ 0) (h : 1 / (4 * a * (a ^ 2 - 3)) = r) : Res (fun z => 1 / (z ^ 4 - 6 * z ^ 2 + 25)) a r := rkv (P := fun _ => 1) (Q := fun z => z ^ 4 - 6 * z ^ 2 + 25) (by fun_prop) (by fun_prop) h0 (std a) h1 h
/-- pomozno -/ theorem str1 : Res (fun z => 1 / (z ^ 4 - 6 * z ^ 2 + 25)) (2 + I) ((-1 - 2 * I) / 80) := str _ _ ((st0 _).mpr (.inl (.inl rfl))) (by rw [st1.2.1]; intro e; have := congrArg Complex.re e; norm_num at this) (by rw [st1.2.1, st1.2.2])
/-- pomozno -/ theorem str2 : Res (fun z => 1 / (z ^ 4 - 6 * z ^ 2 + 25)) (-2 + I) ((1 - 2 * I) / 80) := str _ _ ((st0 _).mpr (.inl (.inr rfl))) (by rw [st2.2.1]; intro e; have := congrArg Complex.re e; norm_num at this) (by rw [st2.2.1, st2.2.2])
/-- pomozno -/ theorem stne : (2 + I : ℂ) ≠ -2 + I := fun e => by have := congrArg Complex.re e; norm_num at this
/-- pomozno -/ theorem str0 (x : ℝ) : x ^ 4 - 6 * x ^ 2 + 25 = (x ^ 2 - 5) ^ 2 + 4 * x ^ 2 ∧ 0 < x ^ 4 - 6 * x ^ 2 + 25 := ⟨by ring, by nlinarith [sq_nonneg (x ^ 2 - 3)]⟩
/-- pomozno -/ theorem sti : (Integrable fun x : ℝ => 1 / ((x ^ 2 - 5) ^ 2 + 4 * x ^ 2)) ∧ ((∫ x : ℝ, 1 / ((x ^ 2 - 5) ^ 2 + 4 * x ^ 2) : ℝ) : ℂ) = 2 * Real.pi * I * ((-1 - 2 * I) / 80 + (1 - 2 * I) / 80) := by
  (have dg : (Polynomial.X ^ 4 - 6 * Polynomial.X ^ 2 + 25 : Polynomial ℂ).natDegree = 4 := by compute_degree!); have ev : ∀ z : ℂ, (Polynomial.X ^ 4 - 6 * Polynomial.X ^ 2 + 25 : Polynomial ℂ).eval z = z ^ 4 - 6 * z ^ 2 + 25 := fun z => by simp
  (have e : ∀ z : ℂ, (1 : Polynomial ℂ).eval z / (z ^ 4 - 6 * z ^ 2 + 25) * Complex.exp (I * (0 : ℝ) * z) = 1 / (z ^ 4 - 6 * z ^ 2 + 25) := fun z => by simp); have c : ∀ x : ℝ, 1 / ((x : ℂ) ^ 4 - 6 * x ^ 2 + 25) = ((1 / ((x ^ 2 - 5) ^ 2 + 4 * x ^ 2) : ℝ) : ℂ) := fun x => by rw [← (str0 x).1]; push_cast; rfl
  have := pqS (P := 1) (Q := Polynomial.X ^ 4 - 6 * Polynomial.X ^ 2 + 25) (by rw [dg]; simp) le_rfl {2 + I, -2 + I} (fun a => ?_) (fun x => ?_) (ρ := fun a => if a = 2 + I then (-1 - 2 * I) / 80 else (1 - 2 * I) / 80) fun a ha => ?_
  · simp only [ev, e, c] at this; rw [Finset.sum_pair stne, ite_eq_left rfl, ite_eq_right stne.symm, integral_complex_ofReal] at this; exact ⟨this.1.re.congr (.of_forall fun x => Complex.ofReal_re _), this.2⟩
  · rw [ev, st0, Finset.mem_insert, Finset.mem_singleton]; refine ⟨fun ⟨h1, h2⟩ => h1.resolve_right fun h => ?_, fun h => ⟨.inl h, ?_⟩⟩
    · rcases h with rfl | rfl <;> norm_num at h2
    · rcases h with rfl | rfl <;> norm_num
  · rw [ev, show (x : ℂ) ^ 4 - 6 * x ^ 2 + 25 = ((x ^ 4 - 6 * x ^ 2 + 25 : ℝ) : ℂ) by push_cast; ring]; exact_mod_cast (str0 x).2.ne'
  · simp only [ev, e]; rcases Finset.mem_insert.mp ha with rfl | h
    · rw [ite_eq_left rfl]; exact str1
    · rw [Finset.mem_singleton.mp h, ite_eq_right stne.symm]; exact str2
/-- pomozno -/ theorem stI : ∫ x : ℝ, 1 / ((x ^ 2 - 5) ^ 2 + 4 * x ^ 2) = Real.pi / 10 := by have := sti.2; rw [show 2 * Real.pi * I * ((-1 - 2 * I) / 80 + (1 - 2 * I) / 80) = ((Real.pi / 10 : ℝ) : ℂ) by push_cast; linear_combination -(Real.pi / 10 : ℂ) * Complex.I_sq] at this; exact_mod_cast this
/-- Integral recipročnega polinoma kot 2πi krat vsota 1/Q′(a) po obeh zgornjih ničlah.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stroj-formula
besedilo: »$I = 2\pi i\sum_{\operatorname{Im} a_k > 0}\operatorname{Res}\left(\frac1Q, a_k\right)$, $\quad \operatorname{Res}\left(\frac1Q, a\right) = \frac{1}{Q'(a)}$« -/
theorem stroj_formula : ((∫ x : ℝ, 1 / ((x ^ 2 - 5) ^ 2 + 4 * x ^ 2) : ℝ) : ℂ) = 2 * Real.pi * I * (1 / (4 * (2 + I) * ((2 + I) ^ 2 - 3)) + 1 / (4 * (-2 + I) * ((-2 + I) ^ 2 - 3))) ∧
    Res (fun z => 1 / (z ^ 4 - 6 * z ^ 2 + 25)) (2 + I) (1 / (4 * (2 + I) * ((2 + I) ^ 2 - 3))) ∧ Res (fun z => 1 / (z ^ 4 - 6 * z ^ 2 + 25)) (-2 + I) (1 / (4 * (-2 + I) * ((-2 + I) ^ 2 - 3))) := by rw [st1.2.1, st1.2.2, st2.2.1, st2.2.2]; exact ⟨sti.2, str1, str2⟩
/-- Razcep imenovalca in ničli obeh faktorjev.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stroj-razcep
besedilo: »Razstavimo: $Q = (\omega^2 - 5 - 2i\omega)(\omega^2 - 5 + 2i\omega)$. Prvi faktor je $0$ pri $\omega = i \pm 2$, drugi pri $\omega = -i \pm 2$.« -/
theorem stroj_razcep (z : ℂ) : (z ^ 2 - 5) ^ 2 + 4 * z ^ 2 = (z ^ 2 - 5 - 2 * I * z) * (z ^ 2 - 5 + 2 * I * z) ∧ (z ^ 2 - 5 - 2 * I * z = 0 ↔ z = I + 2 ∨ z = I - 2) ∧ (z ^ 2 - 5 + 2 * I * z = 0 ↔ z = -I + 2 ∨ z = -I - 2) := by
  refine ⟨by linear_combination 4 * z ^ 2 * Complex.I_sq, ?_, ?_⟩
  · rw [show z ^ 2 - 5 - 2 * I * z = (z - (I + 2)) * (z - (I - 2)) by linear_combination -Complex.I_sq, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · rw [show z ^ 2 - 5 + 2 * I * z = (z - (-I + 2)) * (z - (-I - 2)) by linear_combination -Complex.I_sq, mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Realnih ničel ni, stopnji sta 4 in 0, razlika je vsaj 2.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stroj-pogoji
besedilo: »Realnih ničel ni, stopnja imenovalca je $4$, števca $0$. Pogoji izreka so izpolnjeni.« -/
theorem stroj_pogoji : (∀ x : ℝ, (x ^ 2 - 5) ^ 2 + 4 * x ^ 2 ≠ 0) ∧ (Polynomial.X ^ 4 - 6 * Polynomial.X ^ 2 + 25 : Polynomial ℂ).natDegree = 4 ∧ (1 : Polynomial ℂ).natDegree = 0 ∧ 0 + 2 ≤ 4 := ⟨fun x => by rw [← (str0 x).1]; exact (str0 x).2.ne', by compute_degree!, by simp, by norm_num⟩
/-- pomozno -/ theorem pol1 {P Q : ℂ → ℂ} {a q' : ℂ} (hP : Differentiable ℂ P) (hQ : Differentiable ℂ Q) (p0 : P a ≠ 0) (q0 : Q a = 0) (hd : HasDerivAt Q q' a) (q1 : q' ≠ 0) : Pol (fun z => P z / Q z) a 1 := by
  obtain ⟨g, h1, h2, h3⟩ := kvoc (hP.analyticAt a) (hQ.analyticAt a) q0 hd q1; exact pol_pol le_rfl h1 (by rw [h2]; exact div_ne_zero p0 q1) (eventually_nhdsWithin_of_forall fun z hz => by simpa using h3 z hz)
/-- Ničli v zgornji polravnini sta natanko 2 + i in −2 + i, obe sta pola prve stopnje.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stroj-zgornja
besedilo: »V zgornji polravnini sta $2 + i$ in $-2 + i$, oba pola prve stopnje.« -/
theorem stroj_zgornja : (∀ z : ℂ, z ^ 4 - 6 * z ^ 2 + 25 = 0 ∧ 0 < z.im ↔ z = 2 + I ∨ z = -2 + I) ∧ Pol (fun z => 1 / (z ^ 4 - 6 * z ^ 2 + 25)) (2 + I) 1 ∧ Pol (fun z => 1 / (z ^ 4 - 6 * z ^ 2 + 25)) (-2 + I) 1 := by
  refine ⟨fun z => ?_, pol1 (P := fun _ => 1) (Q := fun z => z ^ 4 - 6 * z ^ 2 + 25) (by fun_prop) (by fun_prop) one_ne_zero ((st0 _).mpr (.inl (.inl rfl))) (std _) (by rw [st1.2.1]; intro e; have := congrArg Complex.re e; norm_num at this),
    pol1 (P := fun _ => 1) (Q := fun z => z ^ 4 - 6 * z ^ 2 + 25) (by fun_prop) (by fun_prop) one_ne_zero ((st0 _).mpr (.inl (.inr rfl))) (std _) (by rw [st2.2.1]; intro e; have := congrArg Complex.re e; norm_num at this)⟩
  rw [st0]; refine ⟨fun ⟨h1, h2⟩ => h1.resolve_right fun h => ?_, fun h => ⟨.inl h, ?_⟩⟩
  · rcases h with rfl | rfl <;> norm_num at h2
  · rcases h with rfl | rfl <;> norm_num
/-- Razvita oblika in odvod.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stroj-odvod
besedilo: »$Q = \omega^4 - 6\omega^2 + 25$, zato je $Q' = 4\omega(\omega^2 - 3)$.« -/
theorem stroj_odvod (z : ℂ) : (z ^ 2 - 5) ^ 2 + 4 * z ^ 2 = z ^ 4 - 6 * z ^ 2 + 25 ∧ HasDerivAt (fun z : ℂ => z ^ 4 - 6 * z ^ 2 + 25) (4 * z * (z ^ 2 - 3)) z := ⟨by ring, std z⟩
/-- Residuum v 2 + i.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stroj-prvi
besedilo: »Pri $\omega = 2 + i$ je $\omega^2 = 3 + 4i$, torej $Q' = 4(2 + i)\cdot 4i = 16(-1 + 2i)$. Residuum je $\frac{1}{16(-1 + 2i)} = \frac{-1 - 2i}{80}$.« -/
theorem stroj_prvi : ((2 + I) ^ 2 = 3 + 4 * I ∧ 4 * (2 + I) * ((2 + I) ^ 2 - 3) = 4 * (2 + I) * (4 * I) ∧ 4 * (2 + I) * (4 * I) = 16 * (-1 + 2 * I)) ∧ 1 / (16 * (-1 + 2 * I)) = (-1 - 2 * I) / 80 ∧
    Res (fun z => 1 / (z ^ 4 - 6 * z ^ 2 + 25)) (2 + I) ((-1 - 2 * I) / 80) := ⟨⟨st1.1, by rw [st1.1]; ring, by linear_combination 16 * Complex.I_sq⟩, st1.2.2, str1⟩
/-- Residuum v −2 + i.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stroj-drugi
besedilo: »Pri $\omega = -2 + i$ je $\omega^2 = 3 - 4i$, torej $Q' = 4(-2 + i)\cdot(-4i) = 16(1 + 2i)$. Residuum je $\frac{1 - 2i}{80}$.« -/
theorem stroj_drugi : ((-2 + I) ^ 2 = 3 - 4 * I ∧ 4 * (-2 + I) * ((-2 + I) ^ 2 - 3) = 4 * (-2 + I) * (-4 * I) ∧ 4 * (-2 + I) * (-4 * I) = 16 * (1 + 2 * I)) ∧ 1 / (16 * (1 + 2 * I)) = (1 - 2 * I) / 80 ∧
    Res (fun z => 1 / (z ^ 4 - 6 * z ^ 2 + 25)) (-2 + I) ((1 - 2 * I) / 80) := ⟨⟨st2.1, by rw [st2.1]; ring, by linear_combination -16 * Complex.I_sq⟩, st2.2.2, str2⟩
/-- Vsota residuumov.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stroj-vsota
besedilo: »Vsota residuumov je $-\frac{4i}{80} = -\frac{i}{20}$. Realna dela sta se izničila.« -/
theorem stroj_vsota : (-1 - 2 * I) / 80 + (1 - 2 * I) / 80 = -(4 * I / 80) ∧ -(4 * I / 80) = -(I / 20) ∧ ((-1 - 2 * I) / 80 : ℂ).re + ((1 - 2 * I) / 80 : ℂ).re = 0 := by refine ⟨by ring, by ring, ?_⟩; rw [← Complex.add_re, show (-1 - 2 * I) / 80 + (1 - 2 * I) / 80 = ((-(1 / 20) : ℝ) : ℂ) * I by push_cast; ring]; simp
/-- Integral je π/10 ≈ 0,314 in efektivni odmik (v metrih) √(S₀ I) ≈ 3,5 · 10⁻³.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#stroj-odmik
besedilo: »$I = 2\pi i\cdot\left(-\frac{i}{20}\right) = \frac{\pi}{10} \approx 0{,}314$. Biti mora realen in pozitiven, ker je integrand na realni osi realen in pozitiven. Nato je $\sigma^2 = 4 \cdot 10^{-5}\cdot 0{,}314 \approx 1{,}26 \cdot 10^{-5}\,\mathrm{m^2}$ in $\sigma \approx 3{,}5 \cdot 10^{-3}\,\mathrm{m} = 3{,}5\,\mathrm{mm}$.« -/
theorem stroj_odmik : 2 * Real.pi * I * -(I / 20) = (Real.pi / 10 : ℂ) ∧ (∫ x : ℝ, 1 / ((x ^ 2 - 5) ^ 2 + 4 * x ^ 2) = Real.pi / 10 ∧ |Real.pi / 10 - 0.314| ≤ 0.0005 ∧ (0 : ℝ) < Real.pi / 10) ∧
    |4e-5 * (Real.pi / 10) - 1.26e-5| ≤ 0.005e-5 ∧ |√(4e-5 * (Real.pi / 10)) - 3.5e-3| ≤ 0.05e-3 := by
  have := Real.pi_gt_d4; have := Real.pi_lt_d4; refine ⟨by linear_combination -(Real.pi / 10 : ℂ) * Complex.I_sq, ⟨stI, by rw [abs_le]; constructor <;> linarith, by positivity⟩, by rw [abs_le]; constructor <;> linarith, ?_⟩; have a : 3.45e-3 ≤ √(4e-5 * (Real.pi / 10)) := Real.le_sqrt_of_sq_le (by norm_num; linarith)
  have b : √(4e-5 * (Real.pi / 10)) ≤ 3.55e-3 := Real.sqrt_le_iff.mpr ⟨by norm_num, by norm_num; linarith⟩; rw [abs_le]; constructor <;> linarith
/-! ## Pogoste napake -/
/-- Vsota residuumov po obeh polih je 0, integral pozitivne funkcije 1/(1 + x²) pa je π > 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#napaka-poli
besedilo: »Pri $\frac{1}{1 + x^2}$ vsota residuumov po obeh polih da $0$, kar je za pozitivno funkcijo nemogoče.« -/
theorem napaka_poli : 1 / (2 * I) + -(1 / (2 * I)) = 0 ∧ (Res (fun z => 1 / (z ^ 2 + 1)) I (1 / (2 * I)) ∧ Res (fun z => 1 / (z ^ 2 + 1)) (-I) (-(1 / (2 * I)))) ∧ 0 < ∫ x : ℝ, 1 / (1 + x ^ 2) := by refine ⟨by ring, ⟨ri, rmi⟩, ?_⟩; rw [preizkus_arctg.2.2]; exact Real.pi_pos
/-- pomozno -/ theorem odpr_np {f : ℂ → ℂ} {a : ℂ} (h : Odpr f a) (m : ℕ) : ¬ Pol f a m := fun ⟨hm, R, hR, c, hc, c0, _⟩ => by obtain ⟨S, hS, d, hd, d0⟩ := h; rw [laur_en le_rfl (by exact_mod_cast lt_min hR hS) (laur_oz hc (min_le_left R S)) (laur_oz hd (min_le_right R S))] at c0; exact c0 (d0 _ (by omega))
/-- sin z / z v 0 nima pola nobene stopnje, tudi števec je tam 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#napaka-stopnja
besedilo: »$\frac{\sin z}{z}$ v $0$ nima pola, ker je tudi števec $0$.« -/
theorem napaka_stopnja : (∀ m : ℕ, ¬ Pol (fun z => Complex.sin z / z) 0 m) ∧ Complex.sin 0 = 0 := ⟨odpr_np tabela_odpravljiva, Complex.sin_zero⟩
/-- pomozno -/ theorem r01 : Res (fun z => 1 / (z * (1 - z))) 0 1 := ⟨1, one_pos, _, lau1, by simp⟩
/-- V vrsti na |z| > 1 je c₋₁ = 0, residuum v 0 pa je 1.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#napaka-kolobar
besedilo: »V vrsti za $\frac{1}{z(1-z)}$ na $|z| > 1$ člena $\frac1z$ ni, residuum v $0$ pa je $1$.« -/
theorem napaka_kolobar (c : ℤ → ℂ) (h : Laur (fun z => 1 / (z * (1 - z))) 0 1 ⊤ c) : c (-1) = 0 ∧ Res (fun z => 1 / (z * (1 - z))) 0 1 := by rw [laur_en zero_le_one (by exact_mod_cast EReal.coe_lt_top 1) h lau2]; exact ⟨by norm_num, r01⟩
example := napaka_kolobar _ lau2
/-- pomozno -/ theorem kosn (z : ℂ) : (Real.exp z.im - Real.exp (-z.im)) / 2 ≤ ‖Complex.cos z‖ ∧ ‖Complex.cos z‖ ≤ (Real.exp z.im + Real.exp (-z.im)) / 2 := by
  (have a : ‖Complex.exp (z * I)‖ = Real.exp (-z.im) := by rw [Complex.norm_exp]; simp); (have b : ‖Complex.exp (-z * I)‖ = Real.exp z.im := by rw [Complex.norm_exp]; simp); (have e : ‖Complex.cos z‖ = ‖Complex.exp (-z * I) + Complex.exp (z * I)‖ / 2 := by rw [Complex.cos, norm_div, add_comm]; simp); rw [e]; constructor
  · have := norm_sub_le_norm_add (Complex.exp (-z * I)) (Complex.exp (z * I)); rw [a, b] at this; linarith
  · have := norm_add_le (Complex.exp (-z * I)) (Complex.exp (z * I)); rw [a, b] at this; linarith
/-- pomozno -/ theorem rcos {w : ℝ} (hw : 0 < w) : Res (fun z => Complex.cos z / (z ^ 2 + w ^ 2)) (I * w) (Real.cosh w / (2 * (I * w))) := by
  (have w0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw.ne'); refine rkv (P := Complex.cos) (Q := fun z => z ^ 2 + w ^ 2) (q' := 2 * (I * w)) Complex.differentiable_cos (by fun_prop) ((zrw w _).mpr (.inl rfl)) (((hasDerivAt_pow 2 (I * w : ℂ)).add_const _).congr_deriv (by simp)) (by simp [w0]) ?_; rw [mul_comm I, Complex.cos_mul_I]; push_cast; rfl
/-- Lok funkcije cos z/(z² + w²) ne izgine: sicer bi bil integral π cosh(w)/w namesto π e^{−w}/w.
pomozno -/
theorem lokcos {w : ℝ} (hw : 0 < w) : ¬ Tendsto (Lok fun z => Complex.cos z / (z ^ 2 + w ^ 2)) atTop (𝓝 0) := fun h => by
  have d : ∀ z : ℂ, -w < z.im → z ∉ ({I * w} : Finset ℂ) → DifferentiableAt ℂ (fun z => Complex.cos z / (z ^ 2 + w ^ 2)) z := fun z hz hS => dkv (P := Complex.cos) (Q := fun z => z ^ 2 + w ^ 2) Complex.differentiable_cos (by fun_prop) fun e => by
    rcases (zrw w z).mp e with e | e
    · exact hS (by simp [e])
    · rw [e] at hz; simp at hz
  have p := poosi hw {I * w} (fun _ => Real.cosh w / (2 * (I * w))) d (fun a ha => by rw [Finset.mem_singleton.mp ha]; exact rcos hw) (fun a ha => by rw [Finset.mem_singleton.mp ha]; simpa using hw) h
  have q := lorc hw zero_le_one; have ii : Integrable fun x : ℝ => Complex.cos x / ((x : ℂ) ^ 2 + w ^ 2) := by
    have := q.1.re.ofReal (𝕜 := ℂ); refine this.congr (.of_forall fun x => ?_); have d : (x : ℂ) ^ 2 + w ^ 2 = ((x ^ 2 + w ^ 2 : ℝ) : ℂ) := by push_cast; ring
    simp only [RCLike.re_eq_complex_re]; rw [d, Complex.div_ofReal_re, show I * (1 : ℝ) * x = (x : ℂ) * I by push_cast; ring, Complex.exp_ofReal_mul_I_re]; push_cast; exact congrArg (· / _) (Complex.ofReal_cos x)
  have v := tendsto_nhds_unique (intervalIntegral_tendsto_integral ii tendsto_neg_atTop_atBot tendsto_id) p; have r : ∫ x : ℝ, Complex.cos x / ((x : ℂ) ^ 2 + w ^ 2) = ((Real.pi * Real.exp (-(1 * w)) / w : ℝ) : ℂ) := by rw [← kosw hw zero_le_one, ← integral_complex_ofReal]; congr 1; funext x; push_cast; rw [one_mul]
  (have w0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw.ne'); rw [r, Finset.sum_singleton, show 2 * Real.pi * I * (Real.cosh w / (2 * (I * w))) = ((Real.pi * Real.cosh w / w : ℝ) : ℂ) by push_cast; field_simp] at v; have v := Complex.ofReal_injective v; have p := Real.pi_pos; have : Real.exp (-(1 * w)) = Real.cosh w := by field_simp at v; simpa [neg_mul] using v
  rw [Real.cosh_eq, one_mul] at this; have := Real.exp_lt_exp.mpr (show -w < w by linarith); linarith
/-- |cos z| je med sinh in cosh vrednosti Im z, torej raste kot e^{Im z}/2; lok pri cos z/(z² + 1) ne izgine, z e^{iz} pa izgine.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#napaka-kosinus
besedilo: »$\cos z$ tam raste kot $e^{\operatorname{Im} z}$, zato lok ne izgine.« -/
theorem napaka_kosinus : (∀ z : ℂ, (Real.exp z.im - Real.exp (-z.im)) / 2 ≤ ‖Complex.cos z‖ ∧ ‖Complex.cos z‖ ≤ (Real.exp z.im + Real.exp (-z.im)) / 2) ∧ ¬ Tendsto (Lok fun z => Complex.cos z / (z ^ 2 + 1)) atTop (𝓝 0) := ⟨kosn, by simpa using lokcos one_pos⟩
/-- Pri obhodu v smeri urnega kazalca (parameter teče od 2π do 0) se predznak integrala spremeni; 2πi ρ = ρ velja le za ρ = 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#napaka-smer
besedilo: »Vsota residuumov še ni integral, manjka $2\pi i$. Pri obhodu v smeri urnega kazalca se spremeni še predznak.« -/
theorem napaka_smer (f : ℂ → ℂ) (a : ℂ) (r : ℝ) : (∫ t in (2 * Real.pi)..0, deriv (circleMap a r) t • f (circleMap a r t)) = -∮ z in C(a, r), f z ∧ ∀ ρ : ℂ, 2 * Real.pi * I * ρ = ρ ↔ ρ = 0 := by
  refine ⟨by rw [circleIntegral, intervalIntegral.integral_symm], fun ρ => ⟨fun h => ?_, fun h => by simp [h]⟩⟩; (have : (2 * Real.pi * I - 1) * ρ = 0 := by linear_combination h); (refine (mul_eq_zero.mp this).resolve_left fun e => ?_); have := congrArg Complex.re e; norm_num at this
/-! ## Povzetek in naloge -/
/-- Integral po realni osi za poljubno podane residuume v zgornjih ničlah imenovalca.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#povzetek-realni
besedilo: »**Integral po realni osi** racionalne funkcije brez realnih polov: polkrožnica in zgornji poli, če je $\deg Q \ge \deg P + 2$.« -/
theorem povzetek_realni (P Q : Polynomial ℂ) (h : P.natDegree + 2 ≤ Q.natDegree) (hr : ∀ x : ℝ, Q.eval (x : ℂ) ≠ 0) (ρ : ℂ → ℂ) (hρ : ∀ a, Q.eval a = 0 → 0 < a.im → Res (fun z => P.eval z / Q.eval z) a (ρ a)) :
    ∫ x : ℝ, P.eval (x : ℂ) / Q.eval (x : ℂ) = 2 * Real.pi * I * ∑ a ∈ Zg Q, ρ a := by
  obtain ⟨σ, h1, -, h2⟩ := realni_integral P Q h hr; rw [h2]; congr 1; exact Finset.sum_congr rfl fun a ha => res_en (h1 a) (hρ a ((zg (fun e => hr 0 (by simp [e])) a).mp ha).1 ((zg (fun e => hr 0 (by simp [e])) a).mp ha).2)
example := povzetek_realni 1 (Polynomial.X ^ 2 + 1) q1d q1p _ fun a _ _ => (realni_integral 1 (Polynomial.X ^ 2 + 1) q1d q1p).choose_spec.1 a
/-- S kosinusom: cos(ωx)/(x² + w²) kot realni del integrala z e^{iωz}; od 0 do 2π pa z = e^{iθ}.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#povzetek-kosinus
besedilo: »**S kosinusom** računaj prek $e^{i\omega z}$, $\omega > 0$; **od $0$ do $2\pi$** uporabi $z = e^{i\theta}$.« -/
theorem povzetek_kosinus : (∀ w ω : ℝ, 0 < w → 0 < ω → ∫ x : ℝ, Real.cos (ω * x) / (x ^ 2 + w ^ 2) = (2 * Real.pi * I * (Real.exp (-(ω * w)) / (2 * (I * w))) : ℂ).re ∧
    Res (fun z => Complex.exp (I * ω * z) / (z ^ 2 + w ^ 2)) (I * w) (Real.exp (-(ω * w)) / (2 * (I * w)))) ∧ ∀ F : ℂ → ℂ, (∫ θ in (0 : ℝ)..2 * Real.pi, F (Complex.exp (I * θ))) = ∮ z in C(0, 1), F z / (I * z) := by
  refine ⟨fun w ω hw hω => ⟨?_, rew hw ω⟩, fun F => (kro F).symm⟩; (have w0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw.ne'); rw [kosw hw hω.le, show 2 * Real.pi * I * (Real.exp (-(ω * w)) / (2 * (I * w))) = ((Real.pi * Real.exp (-(ω * w)) / w : ℝ) : ℂ) by push_cast; field_simp, Complex.ofReal_re]
example := povzetek_kosinus.1 1 2 one_pos two_pos
/-- Hitrost ob valju in njen zapis z B = Γ/(2πi).
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#rotor-hitrost
besedilo: »(a) Označimo $B = \frac{\Gamma}{2\pi i}$. Potem je $w = U + \frac{B}{z} - \frac{UR^2}{z^2}$.« -/
theorem rotor_hitrost (U R G z : ℂ) : U - U * R ^ 2 / z ^ 2 + G / (2 * Real.pi * I * z) = U + G / (2 * Real.pi * I) / z - U * R ^ 2 / z ^ 2 := by rw [div_div]; ring
/-- Hitrost ob valju. -/
noncomputable def wr (U R G z : ℂ) : ℂ := U - U * R ^ 2 / z ^ 2 + G / (2 * Real.pi * I * z)
/-- pomozno -/ theorem wrg (U R G z : ℂ) (hz : z ≠ 0) : wr U R G z ^ 2 = (U * z ^ 2 + G / (2 * Real.pi * I) * z - U * R ^ 2) ^ 2 / z ^ 4 := by rw [wr, rotor_hitrost]; field_simp
/-- Kvadrat w ima pri U ≠ 0 (in R ≠ 0) v 0 pol četrte stopnje, koeficient pri 1/z⁴ je U²R⁴.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#rotor-pol
besedilo: »Kvadriramo: najnižja potenca je $\frac{U^2R^4}{z^4}$, zato ima $w^2$ pri $U \ne 0$ v $0$ pol četrte stopnje.« -/
theorem rotor_pol (U R G : ℂ) (hU : U ≠ 0) (hR : R ≠ 0) : Pol (fun z => wr U R G z ^ 2) 0 4 ∧ (-(U * R ^ 2)) ^ 2 = U ^ 2 * R ^ 4 := by
  refine ⟨pol_pol (g := fun z => (U * z ^ 2 + G / (2 * Real.pi * I) * z - U * R ^ 2) ^ 2) (by norm_num) ((by fun_prop : Differentiable ℂ _).analyticAt 0) (by simp [hU, hR]) (eventually_nhdsWithin_of_forall fun z hz => by rw [wrg _ _ _ _ hz, sub_zero]), by ring⟩
example := rotor_pol 10 1 (-150) (by norm_num) one_ne_zero
/-- pomozno -/ theorem mon (c : ℂ) (n : ℤ) : Laur (fun z => c * z ^ n) 0 0 ⊤ fun k => if k = n then c else 0 := fun z _ _ => by
  (have := hasSum_ite_eq n (c * z ^ n); refine this.congr_fun fun k => ?_); by_cases h : k = n
  · subst h; simp
  · simp [h]
/-- Zapis w² po potencah je končna Laurentova vrsta; koeficient pri 1/z je 2UB = UΓ/(πi).
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#rotor-residuum
besedilo: »Zapis je že končna Laurentova vrsta. Člen $\frac1z$ nastane samo iz produkta $U$ in $\frac Bz$, dvakrat. Residuum je $2UB = \frac{U\Gamma}{\pi i}$.« -/
theorem rotor_residuum (U R G : ℂ) : ∃ c : ℤ → ℂ, Laur (fun z => wr U R G z ^ 2) 0 0 ⊤ c ∧ (Function.support c ⊆ {0, -1, -2, -3, -4} ∧ c (-1) = 2 * U * (G / (2 * Real.pi * I))) ∧ 2 * U * (G / (2 * Real.pi * I)) = U * G / (Real.pi * I) ∧ Res (fun z => wr U R G z ^ 2) 0 (U * G / (Real.pi * I)) := by
  set B := G / (2 * Real.pi * I) with hB; have e : 2 * U * B = U * G / (Real.pi * I) := by rw [hB]; field_simp
  have h : Laur (fun z => wr U R G z ^ 2) 0 0 ⊤ fun k => (if k = 0 then U ^ 2 else 0) + (if k = -1 then 2 * U * B else 0) + (if k = -2 then B ^ 2 - 2 * U ^ 2 * R ^ 2 else 0) + (if k = -3 then -2 * U * R ^ 2 * B else 0) + if k = -4 then U ^ 2 * R ^ 4 else 0 := fun z z1 z2 => by
    have z0 : z ≠ 0 := norm_pos_iff.mp (by simpa using z1); have := ((((mon (U ^ 2) 0 z z1 z2).add (mon (2 * U * B) (-1) z z1 z2)).add (mon (B ^ 2 - 2 * U ^ 2 * R ^ 2) (-2) z z1 z2)).add (mon (-2 * U * R ^ 2 * B) (-3) z z1 z2)).add (mon (U ^ 2 * R ^ 4) (-4) z z1 z2)
    have v : wr U R G z ^ 2 = U ^ 2 * z ^ (0 : ℤ) + 2 * U * B * z ^ (-1 : ℤ) + (B ^ 2 - 2 * U ^ 2 * R ^ 2) * z ^ (-2 : ℤ) + -2 * U * R ^ 2 * B * z ^ (-3 : ℤ) + U ^ 2 * R ^ 4 * z ^ (-4 : ℤ) := by rw [wr, rotor_hitrost, ← hB, zpow_neg, zpow_neg, zpow_neg, zpow_neg]; simp only [zpow_ofNat, zpow_zero, zpow_one]; field_simp; ring
    beta_reduce; rw [v]; exact this.congr_fun fun k => by ring
  refine ⟨_, h, ⟨fun k hk => ?_, by norm_num⟩, e, 1, one_pos, _, laur_top h 1, by norm_num [e]⟩; by_contra h; simp only [mem_insert_iff, mem_singleton_iff, not_or] at h; exact hk (by simp [h])
/-- pomozno -/ theorem wrd (U R G z : ℂ) (hz : z ≠ 0) : DifferentiableAt ℂ (fun z => wr U R G z ^ 2) z := by
  have a : DifferentiableAt ℂ (fun z : ℂ => U * R ^ 2 / z ^ 2) z := dkv (P := fun _ => U * R ^ 2) (Q := fun z => z ^ 2) (by fun_prop) (by fun_prop) (pow_ne_zero 2 hz); have b : DifferentiableAt ℂ (fun z : ℂ => G / (2 * Real.pi * I * z)) z := dkv (P := fun _ => G) (Q := fun z => 2 * Real.pi * I * z) (by fun_prop) (by fun_prop) (mul_ne_zero tpi hz)
  exact (((differentiableAt_const U).sub a).add b).pow 2
/-- pomozno -/ theorem wri (U R G : ℂ) (r : ℝ) (hr : 0 < r) : (∮ z in C(0, r), wr U R G z ^ 2) = 2 * U * G := by obtain ⟨c, h, h1, h2, -⟩ := rotor_residuum U R G; rw [koe1 h hr hr (EReal.coe_lt_top r), h1.2, h2]; field_simp
/-- Integral w² po krožnici polmera r > 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#rotor-integral
besedilo: »(b) $\oint w^2\,dz = 2\pi i\cdot\frac{U\Gamma}{\pi i} = 2U\Gamma$.« -/
theorem rotor_integral (U R G : ℂ) (r : ℝ) (hr : 0 < r) : (∮ z in C(0, r), wr U R G z ^ 2) = 2 * Real.pi * I * (U * G / (Real.pi * I)) ∧ 2 * Real.pi * I * (U * G / (Real.pi * I)) = 2 * U * G := by (have : 2 * Real.pi * I * (U * G / (Real.pi * I)) = 2 * U * G := by field_simp); rw [this]; exact ⟨wri U R G r hr, rfl⟩
example := rotor_integral 10 1 (-150) 1 one_pos
/-- Sila iz Blasiusove formule (predpostavka modela): F_x − iF_y = (iϱ/2)∮w² dz.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#rotor-sila
besedilo: »$F_x - iF_y = \frac{i\rho}{2}\cdot 2U\Gamma = i\rho U\Gamma$. Primerjava delov: $F_x = 0$ in $F_y = -\rho U\Gamma$.« -/
theorem rotor_sila (U R G q Fx Fy : ℝ) (hR : 0 < R) (h : (Fx - I * Fy : ℂ) = I * q / 2 * ∮ z in C(0, R), wr U R G z ^ 2) : (Fx - I * Fy : ℂ) = I * q * U * G ∧ Fx = 0 ∧ Fy = -(q * U * G) := by
  (rw [wri _ _ _ R hR] at h; have e : (Fx - I * Fy : ℂ) = I * q * U * G := by rw [h]; ring); refine ⟨e, ?_, ?_⟩
  · simpa using congrArg Complex.re e
  · have := congrArg Complex.im e; simp at this; linarith
example := rotor_sila 10 1 (-150) 1.2 0 1800 one_pos (by rw [wri _ _ _ 1 one_pos]; push_cast; ring)
/-- Sila ni odvisna od polmera valja in krožnice, komponenta v smeri vetra je 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#rotor-polmer
besedilo: »Polmera v rezultatu ni in upora v smeri vetra v tem modelu tudi ne.« -/
theorem rotor_polmer (U R S G q : ℝ) (hR : 0 < R) (hS : 0 < S) : I * q / 2 * (∮ z in C(0, R), wr U R G z ^ 2) = I * q / 2 * (∮ z in C(0, S), wr U S G z ^ 2) ∧ (I * q / 2 * (∮ z in C(0, R), wr U R G z ^ 2)).re = 0 := by rw [wri _ _ _ R hR, wri _ _ _ S hS, show I * q / 2 * (2 * U * G) = I * ((q * U * G : ℝ) : ℂ) by push_cast; ring]; exact ⟨rfl, by simp⟩
example := rotor_polmer 10 1 2 (-150) 1.2 one_pos two_pos
/-- Sila na meter višine.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#rotor-sila-meter
besedilo: »(c) $F_y = -1{,}2 \cdot 10 \cdot (-150) = 1800\,\mathrm{N/m}$.« -/
theorem rotor_sila_meter : (-(1.2 * 10 * -150) : ℝ) = 1800 ∧ I * 1.2 / 2 * (∮ z in C(0, 1), wr 10 1 (-150) z ^ 2) = 0 - I * 1800 := by rw [wri _ _ _ 1 one_pos]; exact ⟨by norm_num, by ring⟩
/-- Sila na 20 m višine v N in kN.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#rotor-sila-skupna
besedilo: »Za $20\,\mathrm{m}$ višine: $1800 \cdot 20 = 36000\,\mathrm{N} = 36\,\mathrm{kN}$, pravokotno na veter.« -/
theorem rotor_sila_skupna : (1800 * 20 : ℝ) = 36000 ∧ (36000 / 1000 : ℝ) = 36 := by norm_num
/-- Izrek o residuih: residuumi obstajajo in integral po krožnici je 2πi krat njihova vsota.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#naloga-izrek
besedilo: »$\oint_C f\,dz = 2\pi i\sum\operatorname{Res}(f, a_k)$« -/
theorem naloga_izrek (f : ℂ → ℂ) (S : Finset ℂ) (c : ℂ) (R : ℝ) (hR : 0 < R) (hf : ∀ z ∈ Metric.closedBall c R, z ∉ S → DifferentiableAt ℂ f z) (hb : ∀ a ∈ S, a ∈ Metric.ball c R) :
    ∃ ρ : ℂ → ℂ, (∀ a ∈ S, Res f a (ρ a)) ∧ (∮ z in C(c, R), f z) = 2 * Real.pi * I * ∑ a ∈ S, ρ a := by
  have : ∀ p, ∃ ρ, p ∈ S → Res f p ρ := fun p => by
    by_cases hp : p ∈ S
    · obtain ⟨ρ, h⟩ := izol hf (mem_of_superset (Metric.isOpen_ball.mem_nhds (hb p hp)) Metric.ball_subset_closedBall); exact ⟨ρ, fun _ => h⟩
    · exact ⟨0, fun h => absurd h hp⟩
  choose ρ hρ using this; exact ⟨ρ, hρ, izrek S ρ hf hρ hR subset_rfl hb⟩
example := naloga_izrek (fun z => 1 / (z - 0)) {0} 0 1 one_pos (fun z _ hz => dinv (by simpa using hz)) fun a ha => by rw [Finset.mem_singleton.mp ha]; norm_num
/-- Območje med C in majhnimi krožnicami ne prispeva: razlika med integralom po C in vsoto integralov po C_k je 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#naloga-krogi
besedilo: »Dokaz: okoli $a_k$ izberemo majhne ločene krožnice $C_k$ znotraj $C$. Območje med njimi in $C$ z rezi razdelimo na dele brez lukenj, na vsakem je integral $0$. Prispevki rezov se izničijo, zato je $\oint_C f\,dz = \sum\oint_{C_k} f\,dz$.« -/
theorem naloga_krogi (f : ℂ → ℂ) (S : Finset ℂ) (c : ℂ) (R : ℝ) (r : ℂ → ℝ) (hR : 0 < R) (hf : ∀ z ∈ Metric.closedBall c R, z ∉ S → DifferentiableAt ℂ f z)
    (h : ∀ a ∈ S, 0 < r a ∧ Metric.closedBall a (r a) ⊆ Metric.ball c R ∧ ∀ b ∈ S, b ∈ Metric.closedBall a (r a) → b = a) : (∮ z in C(c, R), f z) - ∑ a ∈ S, (∮ z in C(a, r a), f z) = 0 := sub_eq_zero.mpr (vsota_krogov f S c R r hR hf h)
example := naloga_krogi (fun z => 1 / (z - 0)) {0} 0 1 (fun _ => 1 / 2) one_pos (fun z _ hz => dinv (by simpa using hz)) fun a ha => by rw [Finset.mem_singleton.mp ha]; exact ⟨by norm_num, Metric.closedBall_subset_ball (by norm_num), fun b hb _ => by simpa using hb⟩
/-- Členoma: integral vsakega člena c_n (z − a)^n je 0 razen pri n = −1, vsota integralov členov je integral f.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#naloga-clenoma
besedilo: »Na $C_k$ je $f = \sum c_n(z - a_k)^n$, konvergenca je enakomerna, zato integriramo členoma. Ker je $\oint(z - a_k)^n dz = 0$ za $n \ne -1$ in $2\pi i$ za $n = -1$, je $\oint_{C_k} f\,dz = 2\pi i\operatorname{Res}(f, a_k)$. $\square$« -/
theorem naloga_clenoma (f : ℂ → ℂ) (a : ℂ) (R s : ℝ) (c : ℤ → ℂ) (h : Laur f a 0 R c) (hs : 0 < s) (hR : s < R) :
    (∀ n : ℤ, (∮ z in C(a, s), c n * (z - a) ^ n) = if n = -1 then 2 * Real.pi * I * c (-1) else 0) ∧ HasSum (fun n : ℤ => ∮ z in C(a, s), c n * (z - a) ^ n) (∮ z in C(a, s), f z) := by
  have q : ∀ n : ℤ, (∮ z in C(a, s), c n * (z - a) ^ n) = if n = -1 then 2 * Real.pi * I * c (-1) else 0 := fun n => by
    rw [circleIntegral.integral_const_mul, ipot a hs]
    split_ifs with h
    · rw [h]; ring
    · simp
  refine ⟨q, ?_⟩; simp only [q]; rw [koe1 h hs hs (by exact_mod_cast hR)]; exact hasSum_ite_eq (-1) _
example := naloga_clenoma _ 0 1 (1 / 2) _ lau1 (by norm_num) (by norm_num)
/-- Residuum v 0 iz vrste na 0 < |z| < 1.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#naloga-residuum0
besedilo: »(b) Residuum v $0$ je koeficient vrste na $0 < |z| < 1$. Tam je $f = \frac1z + 1 + z + \dots$, torej $\operatorname{Res}(f, 0) = 1$.« -/
theorem naloga_residuum0 : (∀ z : ℂ, 0 < ‖z‖ → ‖z‖ < 1 → HasSum (fun k : ℕ => z ^ ((k : ℤ) - 1)) (1 / (z * (1 - z)))) ∧ Res (fun z => 1 / (z * (1 - z))) 0 1 := by
  refine ⟨fun z z1 z2 => ?_, r01⟩; (have z0 := norm_pos_iff.mp z1; have e : 1 - z ≠ 0 := fun h => by rw [← sub_eq_zero.mp h] at z2; simp at z2); have := (geo z z2).mul_left z⁻¹; rw [show 1 / (z * (1 - z)) = z⁻¹ * (1 / (1 - z)) by field_simp]; (refine this.congr_fun fun k => ?_); rw [zpow_sub_one₀ z0, zpow_natCast]; ring
example := naloga_residuum0.1 (1 / 2) (by norm_num) (by norm_num)
/-- Po krožnicah s polmerom več kot 1 je integral 0; residuuma 1 in −1 imata vsoto 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#naloga-odsotni
besedilo: »Odsotni člen na $|z| > 1$ pove, da je $\oint f\,dz = 0$ po krožnicah s polmerom več kot $1$. Te objamejo oba pola: $\operatorname{Res}(f, 0) + \operatorname{Res}(f, 1) = 1 + (-1) = 0$. Drugi residuum je $\frac{1}{1 - 2z}$ pri $z = 1$, to je $-1$.« -/
theorem naloga_odsotni : (∀ r : ℝ, 1 < r → (∮ z in C(0, r), 1 / (z * (1 - z))) = 0) ∧ (Res (fun z => 1 / (z * (1 - z))) 0 1 ∧ Res (fun z => 1 / (z * (1 - z))) 1 (-1)) ∧ (1 + -1 : ℂ) = 0 ∧ HasDerivAt (fun z : ℂ => z * (1 - z)) (1 - 2 * 1) 1 ∧ 1 / (1 - 2 * 1) = (-1 : ℂ) := by
  have d : HasDerivAt (fun z : ℂ => z * (1 - z)) (1 - 2 * 1) 1 := ((hasDerivAt_id' (1 : ℂ)).mul ((hasDerivAt_id' (1 : ℂ)).const_sub 1)).congr_deriv (by norm_num); refine ⟨fun r hr => ?_, ⟨r01, rkv (P := fun _ => 1) (Q := fun z => z * (1 - z)) (by fun_prop) (by fun_prop) (by simp) d (by norm_num) (by norm_num)⟩, by norm_num, d, by norm_num⟩
  rw [koe1 lau2 (one_pos.trans hr) hr (EReal.coe_lt_top r)]; norm_num
example := naloga_odsotni.1 2 one_lt_two
/-- pomozno -/ theorem rz2e : Res (fun z => z ^ 2 * Complex.exp (1 / z)) 0 (1 / 6) := ⟨1, one_pos, _, laur_top (ebist 2) 1, by norm_num [Nat.factorial]⟩
/-- Vrsta z² e^{1/z} = Σ z^{2−k}/k! in residuum.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#naloga-ebist
besedilo: »(c) $z^2 e^{1/z} = z^2 + z + \frac{1}{2!} + \frac{1}{3!\,z} + \frac{1}{4!\,z^2} + \dots$ Residuum je $\frac{1}{3!} = \frac16$.« -/
theorem naloga_ebist : (∀ z : ℂ, z ≠ 0 → HasSum (fun k : ℕ => z ^ (2 - (k : ℤ)) / k !) (z ^ 2 * Complex.exp (1 / z))) ∧ Res (fun z => z ^ 2 * Complex.exp (1 / z)) 0 (1 / (3 ! : ℂ)) ∧ (1 / (3 ! : ℂ)) = 1 / 6 := by
  (have e : (1 / (3 ! : ℂ)) = 1 / 6 := by norm_num [Nat.factorial]); refine ⟨fun z z0 => ?_, by rw [e]; exact rz2e, e⟩; have := (NormedSpace.expSeries_div_hasSum_exp (1 / z)).mul_left (z ^ 2); rw [← Complex.exp_eq_exp_ℂ] at this; refine this.congr_fun fun k => ?_
  rw [zpow_sub₀ z0, zpow_natCast, one_div_pow, show (2 : ℤ) = (2 : ℕ) by rfl, zpow_natCast]; field_simp
example := naloga_ebist.1 1 one_ne_zero
/-- Integral z² e^{1/z} po enotski krožnici.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#naloga-ebist-integral
besedilo: »Integral je $2\pi i\cdot\frac16 = \frac{\pi i}{3}$.« -/
theorem naloga_ebist_integral : (∮ z in C(0, 1), z ^ 2 * Complex.exp (1 / z)) = 2 * Real.pi * I * (1 / 6) ∧ 2 * Real.pi * I * (1 / 6) = Real.pi * I / 3 := by refine ⟨?_, by ring⟩; rw [koe1 (ebist 2) one_pos one_pos (EReal.coe_lt_top 1)]; norm_num [Nat.factorial]
/-- pomozno -/ theorem bist_np {f : ℂ → ℂ} {a : ℂ} (h : Bist f a) (m : ℕ) : ¬ Pol f a m := fun ⟨hm, R, hR, c, hc, _, h0⟩ => by
  obtain ⟨S, hS, d, hd, di⟩ := h; rw [← laur_en le_rfl (by exact_mod_cast lt_min hR hS) (laur_oz hc (min_le_left R S)) (laur_oz hd (min_le_right R S))] at di; refine di ((Set.finite_Icc (-(m : ℤ)) 0).subset fun n hn => ⟨?_, hn.1.le⟩); by_contra e; exact hn.2 (h0 n (by omega))
/-- Singularnost z² e^{1/z} je bistvena; nobena potenca z^m ne odpravi neskončnega glavnega dela, pola nobene stopnje ni.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#naloga-bistvena
besedilo: »Glavni del je neskončen, singularnost je bistvena. Nobena potenca $z^m$ ga ne odpravi, zato stopnja $m$, ki jo zahteva formula za pol, ne obstaja.« -/
theorem naloga_bistvena : Bist (fun z => z ^ 2 * Complex.exp (1 / z)) 0 ∧ (∀ m : ℕ, Bist (fun z => z ^ m * (z ^ 2 * Complex.exp (1 / z))) 0) ∧ ∀ m : ℕ, ¬ Pol (fun z => z ^ 2 * Complex.exp (1 / z)) 0 m := by refine ⟨bist_e 2, fun m => ?_, bist_np (bist_e 2)⟩; have := bist_e (m + 2); simpa only [pow_add, mul_assoc] using this
/-! ## Naloga 3 -/
/-- pomozno -/ theorem gt (t : ℝ) (z : ℂ) (hz : z + I ≠ 0) : HasDerivAt (fun z => Complex.exp (I * t * z) / (z + I) ^ 2) (I * t * Complex.exp (I * t * z) / (z + I) ^ 2 - 2 * Complex.exp (I * t * z) / (z + I) ^ 3) z := by
  have a : HasDerivAt (fun z : ℂ => Complex.exp (I * t * z)) (Complex.exp (I * t * z) * (I * t * 1)) z := ((hasDerivAt_id' z).const_mul _).cexp; have b : HasDerivAt (fun z : ℂ => (z + I) ^ 2) (((2 : ℕ) : ℂ) * (z + I) ^ (2 - 1) * 1) z := ((hasDerivAt_id' z).add_const I).fun_pow 2; exact (a.div b (pow_ne_zero 2 hz)).congr_deriv (by push_cast; field_simp)
/-- pomozno -/ theorem i2i : (I + I) ^ 2 = -4 ∧ (I + I) ^ 3 = -8 * I ∧ (I + I : ℂ) ≠ 0 := ⟨by linear_combination 4 * Complex.I_sq, by linear_combination 8 * I * Complex.I_sq, by rw [← two_mul]; simp⟩
/-- pomozno -/ theorem gv (t : ℝ) : I * t * Complex.exp (I * t * I) / (I + I) ^ 2 - 2 * Complex.exp (I * t * I) / (I + I) ^ 3 = Real.exp (-t) * (-(I * t / 4) + 1 / (4 * I)) ∧ Real.exp (-t) * (-(I * t / 4) + 1 / (4 * I)) = (-(I / 4) * (1 + t) * Real.exp (-t) : ℂ) := by
  (have e : Complex.exp (I * t * I) = Real.exp (-t) := by rw [Complex.ofReal_exp]; congr 1; push_cast; linear_combination (t : ℂ) * Complex.I_sq); (have j : 1 / (4 * I) = -(I / 4) := by rw [div_eq_iff (by simp)]; linear_combination Complex.I_sq); rw [i2i.1, i2i.2.1, e]; refine ⟨?_, by rw [j]; ring⟩
  rw [show 2 * (Real.exp (-t) : ℂ) / (-8 * I) = -(Real.exp (-t)) * (1 / (4 * I)) by field_simp; norm_num]; ring
/-- pomozno -/ theorem fg (t : ℝ) (z : ℂ) : Complex.exp (I * t * z) / (1 + z ^ 2) ^ 2 = Complex.exp (I * t * z) / (z + I) ^ 2 / (z - I) ^ 2 := by rw [div_div, ← mul_pow, show (z + I) * (z - I) = 1 + z ^ 2 by linear_combination -Complex.I_sq]
/-- pomozno -/ theorem ga (t : ℝ) : AnalyticAt ℂ (fun z => Complex.exp (I * t * z) / (z + I) ^ 2) I := ((expd t).analyticAt I).div ((by fun_prop : Differentiable ℂ fun z : ℂ => (z + I) ^ 2).analyticAt I) (pow_ne_zero 2 i2i.2.2)
/-- pomozno -/ theorem gr (t : ℝ) : Res (fun z => Complex.exp (I * t * z) / (1 + z ^ 2) ^ 2) I (-(I / 4) * (1 + t) * Real.exp (-t)) := by have := res_pol 1 (ga t) (.of_forall fun z => fg t z); rwa [iteratedDeriv_one, (gt t I i2i.2.2).deriv, (gv t).1, (gv t).2, Nat.factorial_one, Nat.cast_one, div_one] at this
/-- pomozno -/ theorem z1i (z : ℂ) : 1 + z ^ 2 = 0 ∧ 0 < z.im ↔ z = I := by rw [uvod_nicli.1 z]; refine ⟨fun ⟨h1, h2⟩ => h1.resolve_right fun h => ?_, fun h => ⟨.inl h, by rw [h]; simp⟩⟩; rw [h] at h2; norm_num at h2
/-- pomozno -/ theorem gint {t : ℝ} (ht : 0 ≤ t) : Integrable (fun x : ℝ => Complex.exp (I * t * x) / (1 + (x : ℂ) ^ 2) ^ 2) ∧ (∫ x : ℝ, Complex.exp (I * t * x) / (1 + (x : ℂ) ^ 2) ^ 2) = (Real.pi / 2 * (1 + t) * Real.exp (-t) : ℂ) := by
  have dg : ((1 + Polynomial.X ^ 2) ^ 2 : Polynomial ℂ).natDegree = 4 := by rw [Polynomial.natDegree_pow, show (1 + Polynomial.X ^ 2 : Polynomial ℂ).natDegree = 2 by compute_degree!]
  have e : ∀ z : ℂ, (1 : Polynomial ℂ).eval z / ((1 + Polynomial.X ^ 2) ^ 2 : Polynomial ℂ).eval z * Complex.exp (I * t * z) = Complex.exp (I * t * z) / (1 + z ^ 2) ^ 2 := fun z => by simp; ring
  have := pqS (P := 1) (Q := (1 + Polynomial.X ^ 2) ^ 2) (by rw [dg]; simp) ht {I} (fun a => ?_) (fun x => ?_) (ρ := fun _ => -(I / 4) * (1 + t) * Real.exp (-t)) fun a ha => ?_
  · simp only [e] at this; refine ⟨this.1, this.2.trans ?_⟩; rw [Finset.sum_singleton]; linear_combination -(Real.pi / 2 * (1 + t) * Real.exp (-t) : ℂ) * Complex.I_sq
  · rw [Finset.mem_singleton, ← z1i]; simp
  · simp only [Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one]; (have : (1 : ℂ) + x ^ 2 = ((1 + x ^ 2 : ℝ) : ℂ) := by push_cast; ring); rw [this]; exact pow_ne_zero 2 (by exact_mod_cast (by positivity : 1 + x ^ 2 ≠ 0))
  · simp only [e]; rw [Finset.mem_singleton.mp ha]; exact gr t
/-- Avtokorelacija spektra S(ω) = S₀/(1 + ω²)². -/
noncomputable def Rt (S0 t : ℝ) : ℝ := ∫ x : ℝ, S0 / (1 + x ^ 2) ^ 2 * Real.cos (x * t)
/-- pomozno -/ theorem Rre {S0 t : ℝ} (ht : 0 ≤ t) : Rt S0 t = (S0 * ∫ x : ℝ, Complex.exp (I * t * x) / (1 + (x : ℂ) ^ 2) ^ 2 : ℂ).re ∧ Rt S0 t = Real.pi * S0 / 2 * (1 + t) * Real.exp (-t) := by
  have i := (gint ht).1; have := Complex.reCLM.integral_comp_comm i; have a : Rt S0 t = S0 * (∫ x : ℝ, Complex.exp (I * t * x) / (1 + (x : ℂ) ^ 2) ^ 2 : ℂ).re := by
    rw [Rt, ← Complex.reCLM_apply, ← this, ← integral_const_mul]; congr 1; funext x; (have d : (1 + (x : ℂ) ^ 2) ^ 2 = (((1 + x ^ 2) ^ 2 : ℝ) : ℂ) := by push_cast; ring); rw [Complex.reCLM_apply, d, Complex.div_ofReal_re, show I * t * x = ((x * t : ℝ) : ℂ) * I by push_cast; ring, Complex.exp_ofReal_mul_I_re]; ring
  refine ⟨by rw [a, Complex.re_ofReal_mul], ?_⟩; rw [a, (gint ht).2, show (Real.pi / 2 * (1 + t) * Real.exp (-t) : ℂ) = ((Real.pi / 2 * (1 + t) * Real.exp (-t) : ℝ) : ℂ) by push_cast; ring, Complex.ofReal_re]; ring
/-- R(t) je realni del integrala z e^{iωt}; v zgornji polravnini je edini pol i, druge stopnje. (t ≥ 0)
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#moc-pol
besedilo: »(a) Ker je $S$ realna, je $R(t) = \operatorname{Re}\int S(\omega)e^{i\omega t}\,d\omega$. V zgornji polravnini ima $f(z) = \frac{e^{izt}}{(1 + z^2)^2}$ en sam pol, $z = i$, druge stopnje.« -/
theorem moc_pol (S0 t : ℝ) (ht : 0 ≤ t) : Rt S0 t = (S0 * ∫ x : ℝ, Complex.exp (I * t * x) / (1 + (x : ℂ) ^ 2) ^ 2 : ℂ).re ∧ (∀ z : ℂ, 1 + z ^ 2 = 0 ∧ 0 < z.im ↔ z = I) ∧ Pol (fun z => Complex.exp (I * t * z) / (1 + z ^ 2) ^ 2) I 2 :=
  ⟨(Rre ht).1, z1i, pol_pol (by norm_num) (ga t) (div_ne_zero (Complex.exp_ne_zero _) (pow_ne_zero 2 i2i.2.2)) (.of_forall fun z => fg t z)⟩
example := moc_pol 1 2 two_pos.le
/-- Ocena na loku polmera M > 1 za t ≥ 0 in izginjanje loka.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#moc-lok
besedilo: »Lok polmera $M > 1$: za $t \ge 0$ je $|e^{izt}| = e^{-t\operatorname{Im} z} \le 1$ in $|1 + z^2| \ge M^2 - 1$. Prispevek je največ $\frac{\pi M}{(M^2 - 1)^2} \to 0$.« -/
theorem moc_lok (t M : ℝ) (ht : 0 ≤ t) (hM : 1 < M) : (∀ z : ℂ, 0 ≤ z.im → ‖z‖ = M → (‖Complex.exp (I * t * z)‖ = Real.exp (-(t * z.im)) ∧ Real.exp (-(t * z.im)) ≤ 1) ∧ M ^ 2 - 1 ≤ ‖1 + z ^ 2‖) ∧
    ‖Lok (fun z => Complex.exp (I * t * z) / (1 + z ^ 2) ^ 2) M‖ ≤ Real.pi * M / (M ^ 2 - 1) ^ 2 ∧ Tendsto (fun M : ℝ => Real.pi * M / (M ^ 2 - 1) ^ 2) atTop (𝓝 0) := by
  have p : 0 < M ^ 2 - 1 := by nlinarith
  have k : ∀ z : ℂ, 0 ≤ z.im → ‖z‖ = M → (‖Complex.exp (I * t * z)‖ = Real.exp (-(t * z.im)) ∧ Real.exp (-(t * z.im)) ≤ 1) ∧ M ^ 2 - 1 ≤ ‖1 + z ^ 2‖ := fun z i0 hz => by refine ⟨⟨expn t z, by rw [← expn]; exact exp1 ht z i0⟩, ?_⟩; have := norm_sub_le_norm_add (z ^ 2) 1; rw [norm_pow, hz, norm_one, add_comm (z ^ 2)] at this; exact this
  refine ⟨k, (lokb (K := 1 / (M ^ 2 - 1) ^ 2) (by linarith) fun z i0 hz => ?_).trans_eq (by ring), ?_⟩
  · obtain ⟨⟨h1, h2⟩, h3⟩ := k z i0 hz; rw [norm_div, norm_pow, h1]; gcongr
  · have a : Tendsto (fun M : ℝ => 4 * Real.pi / M) atTop (𝓝 0) := tendsto_const_nhds.div_atTop tendsto_id; refine squeeze_zero' ((eventually_ge_atTop 0).mono fun M h => by have := Real.pi_pos; positivity) ?_ a; filter_upwards [eventually_ge_atTop 2] with M h; have q : M ^ 2 / 2 ≤ M ^ 2 - 1 := by nlinarith
    (have : (M ^ 2 / 2) ^ 2 ≤ (M ^ 2 - 1) ^ 2 := by gcongr); have p := Real.pi_pos; rw [div_le_div_iff₀ (by nlinarith [sq_nonneg M, pow_pos (by linarith : 0 < M) 4]) (by linarith)]; nlinarith
example := moc_lok 1 2 zero_le_one one_lt_two
/-- Odvod funkcije (z − i)² f(z) = e^{izt}/(z + i)² za z ≠ −i.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#moc-odvod
besedilo: »$$\frac{it\,e^{izt}}{(z + i)^2} - \frac{2e^{izt}}{(z + i)^3}.$$« -/
theorem moc_odvod (t : ℝ) (z : ℂ) (hz : z ≠ -I) : HasDerivAt (fun z => Complex.exp (I * t * z) / (z + I) ^ 2) (I * t * Complex.exp (I * t * z) / (z + I) ^ 2 - 2 * Complex.exp (I * t * z) / (z + I) ^ 3) z ∧
    (z ≠ I → (z - I) ^ 2 * (Complex.exp (I * t * z) / (1 + z ^ 2) ^ 2) = Complex.exp (I * t * z) / (z + I) ^ 2) :=
  ⟨gt t z fun e => hz (eq_neg_of_add_eq_zero_left e), fun h => by rw [fg]; field_simp [sub_ne_zero.mpr h]⟩
example := (moc_odvod 1 0 (by simp)).2 Complex.I_ne_zero.symm
/-- Vrednost odvoda v i, torej residuum.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#moc-residuum
besedilo: »Vstavimo $z = i$: $(2i)^2 = -4$ in $(2i)^3 = -8i$. Dobimo $e^{-t}\left(-\frac{it}{4} + \frac{1}{4i}\right) = -\frac{i}{4}(1 + t)e^{-t}$.« -/
theorem moc_residuum (t : ℝ) : ((2 * I) ^ 2 = -4 ∧ (2 * I) ^ 3 = -8 * I) ∧ Real.exp (-t) * (-(I * t / 4) + 1 / (4 * I)) = (-(I / 4) * (1 + t) * Real.exp (-t) : ℂ) ∧ Res (fun z => Complex.exp (I * t * z) / (1 + z ^ 2) ^ 2) I (-(I / 4) * (1 + t) * Real.exp (-t)) := ⟨by rw [two_mul]; exact ⟨i2i.1, i2i.2.1⟩, (gv t).2, gr t⟩
/-- Integral z eksponentno funkcijo za t ≥ 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#moc-integral
besedilo: »Integral je $2\pi i\cdot\left(-\frac i4\right)(1 + t)e^{-t} = \frac{\pi}{2}(1 + t)e^{-t}$, torej« -/
theorem moc_integral (t : ℝ) (ht : 0 ≤ t) : 2 * Real.pi * I * -(I / 4) * (1 + t) * Real.exp (-t) = (Real.pi / 2 * (1 + t) * Real.exp (-t) : ℂ) ∧ (∫ x : ℝ, Complex.exp (I * t * x) / (1 + (x : ℂ) ^ 2) ^ 2) = (Real.pi / 2 * (1 + t) * Real.exp (-t) : ℂ) := ⟨by linear_combination -(Real.pi / 2 * (1 + t) * Real.exp (-t) : ℂ) * Complex.I_sq, (gint ht).2⟩
example := moc_integral 1 zero_le_one
/-- Avtokorelacija za t ≥ 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#moc-avtokorelacija
besedilo: »$$R(t) = \frac{\pi S_0}{2}(1 + t)e^{-t}.$$« -/
theorem moc_avtokorelacija (S0 t : ℝ) (ht : 0 ≤ t) : Rt S0 t = Real.pi * S0 / 2 * (1 + t) * Real.exp (-t) := (Rre ht).2
example := moc_avtokorelacija 1 1 zero_le_one
/-- Zmanjšanje med t = 0 in t = 2 je približno 59 %.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#moc-odstotek
besedilo: »(b) $\frac{R(2)}{R(0)} = 3e^{-2} \approx 0{,}406$. Odgovor: manjša je za približno $59\,\%$.« -/
theorem moc_odstotek (S0 : ℝ) (h : 0 < S0) : Rt S0 2 / Rt S0 0 = 3 * Real.exp (-2) ∧ |3 * Real.exp (-2) - 0.406| ≤ 0.0005 ∧ |(1 - Rt S0 2 / Rt S0 0) * 100 - 59| ≤ 0.5 := by
  (have p := Real.pi_pos; have e : Rt S0 2 / Rt S0 0 = 3 * Real.exp (-2) := by rw [(Rre two_pos.le).2, (Rre le_rfl).2, neg_zero, Real.exp_zero]; field_simp; norm_num); have a := Real.exp_neg_one_gt_d9; have b := Real.exp_neg_one_lt_d9; have k : Real.exp (-2) = Real.exp (-1) ^ 2 := by rw [← Real.exp_nat_mul]; norm_num
  rw [e, k]; refine ⟨rfl, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> nlinarith
example := moc_odstotek 1 one_pos
/-- R je soda; za t < 0 velja formula z |t|, |e^{izt}| pa po imaginarni osi navzgor raste čez vse meje.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#moc-negativni
besedilo: »(c) Kosinus je sod, zato je $R(-t) = R(t)$. Za $t < 0$ je $R(t) = \frac{\pi S_0}{2}(1 + |t|)e^{-|t|}$. Z eksponentno funkcijo in zgornjim lokom tu ne bi šlo, ker $|e^{izt}|$ za $t < 0$ v zgornji polravnini raste.« -/
theorem moc_negativni (S0 : ℝ) : (∀ t : ℝ, Rt S0 (-t) = Rt S0 t) ∧ (∀ t : ℝ, Rt S0 t = Real.pi * S0 / 2 * (1 + |t|) * Real.exp (-|t|)) ∧ ∀ t : ℝ, t < 0 → Tendsto (fun y : ℝ => ‖Complex.exp (I * t * (I * y))‖) atTop atTop := by
  (have ev : ∀ t, Rt S0 (-t) = Rt S0 t := fun t => by simp only [Rt, mul_neg, Real.cos_neg]); refine ⟨ev, fun t => ?_, fun t ht => ?_⟩
  · rcases le_total 0 t with h | h
    · rw [abs_of_nonneg h, (Rre h).2]
    · rw [abs_of_nonpos h, ← ev, (Rre (neg_nonneg.mpr h)).2]
  · simp only [expn]; refine Real.tendsto_exp_atTop.comp ?_; have := tendsto_id.const_mul_atTop (neg_pos.mpr ht); exact this.congr fun y => by simp
example := (moc_negativni 1).2.2 (-1) (by norm_num)
/-! ## Drugače -/
/-- Vrsta za 1/(1 + z²) okoli 0 konvergira natanko za |z| < 1; razdalja izhodišča do i in −i je 1.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#uganka
besedilo: »konvergira v krogu, ki raste, dokler ne zadene najbližjih žebljev $i$ in $-i$. Zato je polmer konvergence $1$ v vseh smereh, tudi vzdolž realne osi.« -/
theorem uganka : (∀ z : ℂ, Summable (fun k : ℕ => (-1) ^ k * z ^ (2 * k)) ↔ ‖z‖ < 1) ∧ (∀ z : ℂ, ‖z‖ < 1 → HasSum (fun k : ℕ => (-1) ^ k * z ^ (2 * k)) (1 / (1 + z ^ 2))) ∧ ‖I‖ = 1 ∧ ‖-I‖ = 1 := by
  (have e : ∀ z : ℂ, (fun k : ℕ => (-1) ^ k * z ^ (2 * k)) = fun k => (-z ^ 2) ^ k := fun z => by funext k; rw [neg_pow (z ^ 2), pow_mul]); have n : ∀ z : ℂ, ‖-z ^ 2‖ < 1 ↔ ‖z‖ < 1 := fun z => by rw [norm_neg, norm_pow]; exact pow_lt_one_iff_of_nonneg (norm_nonneg z) two_ne_zero
  refine ⟨fun z => by rw [e, summable_geometric_iff_norm_lt_one, n], fun z hz => ?_, by simp, by simp⟩; rw [e, show 1 / (1 + z ^ 2) = 1 / (1 - -z ^ 2) by rw [sub_neg_eq_add]]; exact geo _ ((n z).mpr hz)
example := uganka.2.1 (1 / 2) (by norm_num)
/-- pomozno -/ theorem lorA {h w : ℝ} (hw : 0 < w) : ∫ x : ℝ, h * w ^ 2 / (x ^ 2 + w ^ 2) = Real.pi * h * w := by have := kosw hw le_rfl; simp only [zero_mul, Real.cos_zero, neg_zero, Real.exp_zero, mul_one] at this; simp only [mul_div_assoc (h * w ^ 2), ← mul_one_div (h * w ^ 2)]; rw [integral_const_mul, this]; field_simp
/-- Ploščina Lorentzove krivulje h w²/(x² + w²) je π h w.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#lorentz
besedilo: »**Astrofizika.** Spektralna črta, ki jo razširijo trki med atomi, je v modelu Lorentzova krivulja. Njena ploščina je po izreku o residuih sorazmerna z višino in s širino.« -/
theorem lorentz (h w : ℝ) (hw : 0 < w) : ∫ x : ℝ, h * w ^ 2 / (x ^ 2 + w ^ 2) = Real.pi * (h * w) := by rw [lorA hw]; ring
example := lorentz 10 1 one_pos
/-- Fibonaccijeva števila so koeficienti vrste za 1/(1 − z − z²); najbližja ničla imenovalca je (√5 − 1)/2 ≈ 0,618, kvocienti sosednjih števil gredo proti 1,618….
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#fibonacci
besedilo: »Fibonaccijeva števila so koeficienti Taylorjeve vrste za $\frac{1}{1 - z - z^2}$ okoli $0$. Pol, ki je izhodišču najbližji, leži v $\frac{\sqrt5 - 1}{2} \approx 0{,}618$. Zato števila rastejo približno kot potence obratne vrednosti $1{,}618$.« -/
theorem fibonacci : (PowerSeries.mk fun n => (Nat.fib (n + 1) : ℤ)) * (1 - PowerSeries.X - PowerSeries.X ^ 2) = 1 ∧ (∀ z : ℂ, 1 - z - z ^ 2 = 0 ↔ z = ((√5 - 1) / 2 : ℝ) ∨ z = (-(√5 + 1) / 2 : ℝ)) ∧
    (|(√5 - 1) / 2 - 0.618| ≤ 0.0005 ∧ |(√5 - 1) / 2| < |-(√5 + 1) / 2|) ∧ |1 / ((√5 - 1) / 2) - 1.618| ≤ 0.0005 ∧ Tendsto (fun n => (Nat.fib (n + 1) / Nat.fib n : ℝ)) atTop (𝓝 (1 / ((√5 - 1) / 2))) := by
  have s := Real.mul_self_sqrt (show (0 : ℝ) ≤ 5 by norm_num); have a : 2.236 < √5 := Real.lt_sqrt_of_sq_lt (by norm_num); have b : √5 < 2.2361 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num); have g : 1 / ((√5 - 1) / 2) = Real.goldenRatio := by rw [Real.goldenRatio, one_div_div, div_eq_div_iff (by linarith) two_ne_zero]; linarith
  refine ⟨?_, fun z => ?_, ⟨by rw [abs_le]; constructor <;> linarith, ?_⟩, ?_, ?_⟩
  · ext n
    rw [mul_sub, mul_sub, mul_one, pow_two, ← mul_assoc]; rcases n with _ | _ | n
    · simp
    · simp [PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_one]
    · simp only [map_sub, PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mk, PowerSeries.coeff_one]; rw [Nat.fib_add_two (n := n + 1)]; push_cast; simp
  · (have sc : (√5 : ℂ) * √5 = 5 := by exact_mod_cast s); (have : 1 - z - z ^ 2 = -((z - ((√5 - 1) / 2 : ℝ)) * (z - (-(√5 + 1) / 2 : ℝ))) := by push_cast; linear_combination -(1 / 4 : ℂ) * sc); rw [this, neg_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · rw [abs_of_pos (by linarith), abs_of_neg (by linarith)]; linarith
  · rw [g, Real.goldenRatio, abs_le]; constructor <;> linarith
  · rw [g]; exact tendsto_fib_succ_div_fib_atTop
/-- Jordanova ocena in neenakost, iz katere sledi.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#jordan-ocena
besedilo: »$$\int_0^{\pi} e^{-\omega M\sin t}\,M\,dt \le \frac{\pi}{\omega}.$$« -/
theorem jordan_ocena (ω M : ℝ) (hω : 0 < ω) (hM : 0 < M) : (∀ t ∈ Icc 0 (Real.pi / 2), 2 * t / Real.pi ≤ Real.sin t) ∧ (∫ t in (0 : ℝ)..Real.pi, Real.exp (-ω * M * Real.sin t) * M) ≤ Real.pi / ω := by refine ⟨fun t ht => by rw [mul_div_right_comm]; exact Real.mul_le_sin ht.1 ht.2, ?_⟩; simpa only [neg_mul] using jor hω hM
example := jordan_ocena 1 1 one_pos one_pos
/-- Jordanova lema: prispevek loka je največ πμ/ω, zato gre proti 0, če gre μ_M proti 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#jordan
besedilo: »Prispevek loka je največ $\frac{\pi\mu_M}{\omega}$. Zato pri eksponentni funkciji zadošča že $\deg Q \ge \deg P + 1$. Pri razliki stopenj natanko $1$ integral konvergira, a ne absolutno.« -/
theorem jordan (g : ℂ → ℂ) (ω : ℝ) (hω : 0 < ω) (μ : ℝ → ℝ) (h : ∀ M > 0, ∀ z : ℂ, 0 ≤ z.im → ‖z‖ = M → ‖g z‖ ≤ μ M) :
    (∀ M > 0, ‖Lok (fun z => g z * Complex.exp (I * ω * z)) M‖ ≤ Real.pi * μ M / ω) ∧ (Tendsto μ atTop (𝓝 0) → Tendsto (Lok fun z => g z * Complex.exp (I * ω * z)) atTop (𝓝 0)) := by
  (have k : ∀ M > 0, ‖Lok (fun z => g z * Complex.exp (I * ω * z)) M‖ ≤ Real.pi * μ M / ω := fun M hM => jorl hω hM (h M hM)); exact ⟨k, fun t => squeeze_zero_norm' ((eventually_gt_atTop 0).mono k) (by simpa using (t.const_mul Real.pi).div_const ω)⟩
example := jordan (fun z => 1 / z) 1 one_pos (fun M => 1 / M) fun M _ z _ hz => by rw [norm_div, norm_one, hz]
/-- pomozno -/ theorem poliz {g : ℂ → ℂ} {a : ℂ} (hg : AnalyticAt ℂ g a) : Tendsto (fun ε : ℝ => ∫ t in Real.pi..0, g (a + ε * Complex.exp (I * t)) / (ε * Complex.exp (I * t)) * (I * ε * Complex.exp (I * t))) (𝓝[>] 0) (𝓝 (-(Real.pi * I * g a))) := by
  have p := Real.pi_pos; rw [Metric.tendsto_nhdsWithin_nhds]; intro η hη; obtain ⟨δ, hδ, H⟩ := Metric.eventually_nhds_iff.mp ((hg.continuousAt.eventually (Metric.ball_mem_nhds (g a) (show 0 < η / 4 by positivity))).and hg.eventually_analyticAt); refine ⟨δ, hδ, fun ε e0 e1 => ?_⟩; have e0 : 0 < ε := e0; have e0' : (ε : ℂ) ≠ 0 := by exact_mod_cast e0.ne'
  rw [Real.dist_eq, sub_zero, abs_of_pos e0] at e1; have d : ∀ t : ℝ, dist (a + ε * Complex.exp (I * t)) a < δ := fun t => by rw [dist_eq_norm, add_sub_cancel_left, mul_comm I, norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_real, Real.norm_of_nonneg e0.le, mul_one]; exact e1
  have c : Continuous fun t : ℝ => g (a + ε * Complex.exp (I * t)) := continuous_iff_continuousAt.mpr fun t => ContinuousAt.comp (g := g) (f := fun t : ℝ => (a + ε * Complex.exp (I * t) : ℂ)) (H (d t)).2.continuousAt (by fun_prop)
  have q : (∫ t in Real.pi..0, g (a + ε * Complex.exp (I * t)) / (ε * Complex.exp (I * t)) * (I * ε * Complex.exp (I * t))) - -(Real.pi * I * g a) = ∫ t in Real.pi..0, (g (a + ε * Complex.exp (I * t)) - g a) * I := by
    (have : -(Real.pi * I * g a) = ∫ t in Real.pi..0, g a * I := by rw [intervalIntegral.integral_const]; simp; ring); rw [this, ← intervalIntegral.integral_sub]
    · (refine intervalIntegral.integral_congr fun t _ => ?_); have := Complex.exp_ne_zero (I * t); beta_reduce; field_simp
    · (have e : (fun t : ℝ => g (a + ε * Complex.exp (I * t)) / (ε * Complex.exp (I * t)) * (I * ε * Complex.exp (I * t))) = fun t : ℝ => g (a + ε * Complex.exp (I * t)) * I := by funext t; have := Complex.exp_ne_zero (I * t); field_simp); rw [e]; exact (c.mul (continuous_const : Continuous fun _ : ℝ => I)).intervalIntegrable _ _
    · exact continuous_const.intervalIntegrable _ _
  rw [dist_eq_norm, q]; refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := η / 4) fun t _ => ?_).trans_lt ?_
  · rw [norm_mul, Complex.norm_I, mul_one, ← dist_eq_norm]; exact (H (d t)).1.le
  · rw [zero_sub, abs_neg, abs_of_pos p]; nlinarith [Real.pi_lt_four]
/-- pomozno -/ theorem sinx : Tendsto (fun M : ℝ => ∫ x in -M..M, Real.sin x / x) atTop (𝓝 Real.pi) := by
  (have dE : Differentiable ℂ fun z => Complex.exp (I * (1 : ℝ) * z) := expd 1); set h := dslope (fun z => Complex.exp (I * (1 : ℝ) * z)) 0 with hh; have dh : Differentiable ℂ h := dsl dE 0; have v : ∀ z : ℂ, z ≠ 0 → h z = z⁻¹ * Complex.exp (I * (1 : ℝ) * z) - z⁻¹ := fun z hz => by rw [hh, dslope_of_ne _ hz, slope_def_field]; simp; ring
  have L : Tendsto (Lok fun z => z⁻¹ * Complex.exp (I * (1 : ℝ) * z)) atTop (𝓝 0) := (jordan (fun z => z⁻¹) 1 one_pos (fun M => M⁻¹) fun M _ z _ hz => by rw [norm_inv, hz]).2 tendsto_inv_atTop_zero
  have k : ∀ M : ℝ, 0 < M → (∫ x in -M..M, Real.sin x / x) = (Real.pi * I - Lok (fun z => z⁻¹ * Complex.exp (I * (1 : ℝ) * z)) M).im := fun M hM => by
    have p := (cauchy h).2 M 1 hM.le one_pos fun z _ => dh z
    have q : Lok h M = Lok (fun z => z⁻¹ * Complex.exp (I * (1 : ℝ) * z)) M - Real.pi * I := by
      (have M0 : (M : ℂ) ≠ 0 := by exact_mod_cast hM.ne'); (have : (Real.pi * I : ℂ) = ∫ t in (0 : ℝ)..Real.pi, I := by rw [intervalIntegral.integral_const]; simp); rw [eq_sub_iff_add_eq, this, Lok, Lok, ← intervalIntegral.integral_add]
      · (refine intervalIntegral.integral_congr fun t _ => ?_); have e := Complex.exp_ne_zero (I * t); beta_reduce; rw [v _ (mul_ne_zero M0 e), sub_mul, sub_add_eq_add_sub, sub_eq_iff_eq_add]; congr 1; field_simp
      · exact ((dh.continuous.comp (by fun_prop : Continuous fun t : ℝ => (M * Complex.exp (I * t) : ℂ))).mul (by fun_prop)).intervalIntegrable _ _
      · exact continuous_const.intervalIntegrable _ _
    (have r : (∫ x in -M..M, h x) = Real.pi * I - Lok (fun z => z⁻¹ * Complex.exp (I * (1 : ℝ) * z)) M := by rw [Pot, q] at p; linear_combination p); rw [← r]; have := Complex.imCLM.intervalIntegral_comp_comm (((dh.continuous.comp Complex.continuous_ofReal).intervalIntegrable (-M) M : IntervalIntegrable (fun x : ℝ => h x) volume (-M) M))
    simp only [Complex.imCLM_apply, Function.comp_apply] at this; rw [← this]; refine intervalIntegral.integral_congr_ae ?_; filter_upwards [compl_mem_ae_iff.mpr (show volume ({0} : Set ℝ) = 0 by simp)] with x hx _; have x0 : (x : ℂ) ≠ 0 := by exact_mod_cast hx
    rw [v _ x0, Complex.sub_im, ← Complex.ofReal_inv, Complex.im_ofReal_mul, Complex.ofReal_im, sub_zero, show I * (1 : ℝ) * x = (x : ℂ) * I by push_cast; ring, Complex.exp_ofReal_mul_I_im]; ring
  have := (Complex.continuous_im.tendsto _).comp ((tendsto_const_nhds (x := (Real.pi * I : ℂ))).sub L); rw [sub_zero] at this; simp only [Complex.mul_im, Complex.ofReal_re, Complex.I_im, mul_one, Complex.ofReal_im, zero_mul, add_zero] at this; exact this.congr' ((eventually_gt_atTop 0).mono fun M hM => (k M hM).symm)
/-- Obhod pola prve stopnje f(z) = g(z)/(z − a) po majhni polkrožnici v smeri urnega kazalca (t od π do 0) prispeva v limiti −πi g(a), kjer je g(a) residuum; integral (sin x)/x po [−M, M] gre proti π.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#sinx-x
besedilo: »Pri obhodu nad polom, v smeri urnega kazalca, ta v limiti prispeva $-\pi i\operatorname{Res}(f, a)$, torej polovico celega kroga z negativnim predznakom. Tako dobimo $\int_{-\infty}^{\infty}\frac{\sin x}{x}\,dx = \pi$.« -/
theorem sinx_x : (∀ (f g : ℂ → ℂ) (a : ℂ), AnalyticAt ℂ g a → (∀ z ≠ a, f z = g z / (z - a)) → Res f a (g a) ∧
    Tendsto (fun ε : ℝ => ∫ t in Real.pi..0, f (a + ε * Complex.exp (I * t)) * (I * ε * Complex.exp (I * t))) (𝓝[>] 0) (𝓝 (-(Real.pi * I * g a)))) ∧ Tendsto (fun M : ℝ => ∫ x in -M..M, Real.sin x / x) atTop (𝓝 Real.pi) := by
  refine ⟨fun f g a hg h => ⟨res_1 hg (eventually_nhdsWithin_of_forall h), (poliz hg).congr' ?_⟩, sinx⟩; filter_upwards [self_mem_nhdsWithin] with ε hε; (refine intervalIntegral.integral_congr fun t _ => ?_); have e : (ε : ℂ) * Complex.exp (I * t) ≠ 0 := mul_ne_zero (by exact_mod_cast (ne_of_gt hε)) (Complex.exp_ne_zero _); beta_reduce
  rw [h _ (fun q => e (by linear_combination q)), add_sub_cancel_left]
example := sinx_x.1 (fun z => Complex.exp z / (z - 0)) Complex.exp 0 (Complex.differentiable_exp.analyticAt 0) fun _ _ => rfl
/-- Residuum v neskončnosti −c₋₁: vsota vseh residuumov z njim vred je 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#residuum-neskoncnost
besedilo: »Če ima $f$ v $\mathbb{C}$ le končno mnogo singularnosti, vpeljemo $\operatorname{Res}(f, \infty) = -c_{-1}$, kjer je $c_{-1}$ koeficient vrste na $|z| > \varrho$ zunaj vseh singularnosti. Vsota vseh residuumov, vključno s tem, je $0$.« -/
theorem residuum_neskoncnost (f : ℂ → ℂ) (S : Finset ℂ) (ρ : ℂ → ℂ) (q : ℝ) (c : ℤ → ℂ) (hf : ∀ z ∉ S, DifferentiableAt ℂ f z) (hS : ∀ a ∈ S, Res f a (ρ a) ∧ ‖a‖ ≤ q) (hq : 0 ≤ q) (h : Laur f 0 q ⊤ c) : ∑ a ∈ S, ρ a + -c (-1) = 0 := by
  have a := koe1 h (s := q + 1) (by linarith) (by linarith) (EReal.coe_lt_top _); rw [izrek S ρ (U := univ) (fun z _ => hf z) (fun a ha => (hS a ha).1) (by linarith) (subset_univ _) fun a ha => by rw [mem_ball_zero_iff]; linarith [(hS a ha).2]] at a; linear_combination mul_left_cancel₀ tpi a
/-- pomozno -/ theorem d01 (z : ℂ) (h : z ∉ ({0, 1} : Finset ℂ)) : DifferentiableAt ℂ (fun z => 1 / (z * (1 - z))) z := dkv (P := fun _ => 1) (Q := fun z => z * (1 - z)) (by fun_prop) (by fun_prop) (mul_ne_zero (fun e => h (by simp [e])) fun e => h (by simp [(sub_eq_zero.mp e).symm]))
example := residuum_neskoncnost _ {0, 1} (fun a => if a = 0 then 1 else -1) 1 _ d01 (fun a ha => by
  rcases Finset.mem_insert.mp ha with rfl | h
  · simpa using r01
  · rw [Finset.mem_singleton.mp h]; simpa using naloga_odsotni.2.1.2) zero_le_one lau2
/-- 1/sin(1/z) ima v vsaki točki 1/(kπ), k ≠ 0, pol prve stopnje; te točke gredo proti 0, zato ima vsaka okolica ničle pole.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#neizolirana
besedilo: »$\frac{1}{\sin(1/z)}$ ima pole v $\frac{1}{k\pi}$, $k \ne 0$, ki se kopičijo v $0$. Točka $0$ zato ni izolirana« -/
theorem neizolirana : (∀ k : ℤ, k ≠ 0 → Pol (fun z => 1 / Complex.sin (1 / z)) (1 / (k * Real.pi)) 1) ∧ Tendsto (fun k : ℕ => (1 / ((k : ℤ) * Real.pi) : ℂ)) atTop (𝓝 0) ∧ ∀ R > 0, ∃ a : ℂ, 0 < ‖a‖ ∧ ‖a‖ < R ∧ Pol (fun z => 1 / Complex.sin (1 / z)) a 1 := by
  have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have A : ∀ k : ℤ, k ≠ 0 → Pol (fun z => 1 / Complex.sin (1 / z)) (1 / (k * Real.pi)) 1 := fun k hk => by
    have k0 : (k : ℂ) * Real.pi ≠ 0 := mul_ne_zero (by exact_mod_cast hk) pc; have a0 : (1 / (k * Real.pi) : ℂ) ≠ 0 := one_div_ne_zero k0; have h0 : ∀ a : ℂ, a ≠ 0 → HasDerivAt (fun z : ℂ => 1 / z) (-(a ^ 2)⁻¹) a := fun a ha => by simpa using hasDerivAt_inv ha
    have h1 := h0 _ a0; have h2 := (Complex.hasDerivAt_sin (1 / (1 / (k * Real.pi)))).comp (1 / (k * Real.pi) : ℂ) h1; have sn : Complex.sin (k * Real.pi) = 0 := Complex.sin_int_mul_pi k
    have an : AnalyticAt ℂ (fun z => Complex.sin (1 / z)) (1 / (k * Real.pi) : ℂ) := AnalyticAt.comp_of_eq (g := Complex.sin) (f := fun z => 1 / z) (Complex.differentiable_sin.analyticAt _) (analyticAt_const.div analyticAt_id a0) rfl
    obtain ⟨g, g1, g2, g3⟩ := kvoc (p := fun _ => 1) analyticAt_const an (by beta_reduce; rw [one_div_one_div, sn]) h2 (mul_ne_zero (by rw [one_div_one_div]; intro e; have := Complex.sin_sq_add_cos_sq (k * Real.pi : ℂ); rw [sn, e] at this; norm_num at this) (by simp [k0, hk]))
    refine pol_pol le_rfl g1 ?_ (eventually_nhdsWithin_of_forall fun z hz => by simpa using g3 z hz); rw [g2]; refine div_ne_zero one_ne_zero (mul_ne_zero (by rw [one_div_one_div]; intro e; have := Complex.sin_sq_add_cos_sq (k * Real.pi : ℂ); rw [sn, e] at this; norm_num at this) (by simp [k0, hk]))
  have T : Tendsto (fun k : ℕ => (1 / ((k : ℤ) * Real.pi) : ℂ)) atTop (𝓝 0) := by (have := (tendsto_inv_atTop_nhds_zero_nat (𝕜 := ℂ)).mul_const (Real.pi : ℂ)⁻¹; rw [zero_mul] at this; refine this.congr fun k => ?_); rw [one_div, mul_inv]; push_cast; rfl
  refine ⟨A, T, fun R hR => ?_⟩; (obtain ⟨k, h1, h2⟩ := ((T.eventually (Metric.ball_mem_nhds 0 hR)).and (eventually_ge_atTop 1)).exists; have k0 : (k : ℤ) ≠ 0 := by omega); exact ⟨_, norm_pos_iff.mpr (one_div_ne_zero (mul_ne_zero (by exact_mod_cast k0) pc)), by simpa using h1, A k k0⟩
example := neizolirana.1 1 one_ne_zero
/-! ## Preveri se -/
/-- Integral po majhni krožnici je 2πi Res(f, a), kar se od residuuma ρ ≠ 0 razlikuje.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-integral
besedilo: »Ta integral je $2\pi i\operatorname{Res}(f, a)$. Residuum je brez faktorja $2\pi i$.« -/
theorem kviz_integral (f : ℂ → ℂ) (a ρ : ℂ) (h : Res f a ρ) : ∃ R > 0, ∀ s, 0 < s → s < R → (∮ z in C(a, s), f z) = 2 * Real.pi * I * ρ ∧ (ρ ≠ 0 → (∮ z in C(a, s), f z) ≠ ρ) := by obtain ⟨R, hR, c, hc, rfl⟩ := h; refine ⟨R, hR, fun s h0 h1 => ?_⟩; rw [koe1 hc h0 h0 (by exact_mod_cast h1)]; exact ⟨rfl, fun h e => h (((napaka_smer id 0 1).2 _).mp e)⟩
example := kviz_integral _ _ _ (r1z 0)
/-- Limita (z − a) f(z): pri odpravljivi singularnosti 0, pri polu stopnje vsaj 2 absolutna vrednost raste čez vse meje.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-limita
besedilo: »To velja pri polu prve stopnje (in da $0$ pri odpravljivi). Pri polu višje stopnje ta limita ni končna.« -/
theorem kviz_limita (f : ℂ → ℂ) (a : ℂ) : (Pol f a 1 → ∃ ρ, Res f a ρ ∧ Tendsto (fun z => (z - a) * f z) (𝓝[≠] a) (𝓝 ρ)) ∧ (Odpr f a → Tendsto (fun z => (z - a) * f z) (𝓝[≠] a) (𝓝 0)) ∧ ∀ m ≥ 2, Pol f a m → Tendsto (fun z => ‖(z - a) * f z‖) (𝓝[≠] a) atTop := by
  refine ⟨residuum_pol1 f a, fun ⟨R, hR, c, hc, h0⟩ => ?_, fun m hm h => ?_⟩
  · obtain ⟨g, g1, -, g3⟩ := laur_g hR hc 0 (by simpa using h0); have : ContinuousAt (fun z => (z - a) * g z) a := (by fun_prop : ContinuousAt (fun z : ℂ => z - a) a).mul g1.continuousAt; have := this.tendsto; rw [sub_self, zero_mul] at this; refine (this.mono_left nhdsWithin_le_nhds).congr' ?_; filter_upwards [g3] with z hz; rw [hz]; simp
  · obtain ⟨g, g1, g2, g3⟩ := pol_g h; refine obnasanje.2.1 (fun z => (z - a) * f z) a (m - 1) (pol_pol (by omega) g1 g2 ?_); filter_upwards [g3, self_mem_nhdsWithin] with z hz h0; (have : z - a ≠ 0 := sub_ne_zero.mpr h0; obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩); rw [hz, Nat.add_sub_cancel, pow_succ]; field_simp
example := (kviz_limita _ 0).2.2 2 le_rfl tabela_pol
example := (kviz_limita _ 0).2.1 tabela_odpravljiva
/-- Na |z| > 1 je koeficient pri 1/z enak 0, residuum v 0 pa 1.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-kolobar
besedilo: »V bolj oddaljenem kolobarju so znotraj še druge singularnosti in koeficient je lahko drugačen, kot pri $\frac{1}{z(1-z)}$.« -/
theorem kviz_kolobar (c : ℤ → ℂ) (h : Laur (fun z => 1 / (z * (1 - z))) 0 1 ⊤ c) : ¬ Res (fun z => 1 / (z * (1 - z))) 0 (c (-1)) := fun e => by have := res_en e r01; rw [(napaka_kolobar c h).1] at this; exact zero_ne_one this
example := kviz_kolobar _ lau2
/-- pomozno -/ theorem kvi {f : ℂ → ℂ} (hf : ∀ z, z ≠ 1 → z ≠ -1 + I → z ≠ 3 → DifferentiableAt ℂ f z) (h1 : Res f 1 3) (h2 : Res f (-1 + I) (-(1 / 2))) : ‖-1 + I‖ = √2 ∧ √2 < 2 ∧ (∮ z in C(0, 2), f z) = 5 * Real.pi * I := by
  (have n : ‖-1 + I‖ = √2 := by rw [Complex.norm_def, Complex.normSq_apply]; norm_num); have s : √2 < 2 := (Real.sqrt_lt' two_pos).mpr (by norm_num); (have ne : (1 : ℂ) ≠ -1 + I := fun e => by have := congrArg Complex.im e; norm_num at this); refine ⟨n, s, ?_⟩
  rw [izrek {1, -1 + I} (fun a => if a = 1 then 3 else -(1 / 2)) (U := Metric.closedBall 0 2) (fun z hz h => hf z (fun e => h (by simp [e])) (fun e => h (by simp [e])) fun e => by rw [e] at hz; norm_num at hz) (fun a ha => by
      rcases Finset.mem_insert.mp ha with rfl | h
      · simpa using h1
      · rw [Finset.mem_singleton.mp h, ite_eq_right ne.symm]; exact h2) two_pos subset_rfl (fun a ha => by
      rcases Finset.mem_insert.mp ha with rfl | h
      · norm_num
      · rw [Finset.mem_singleton.mp h, mem_ball_zero_iff, n]; exact s), Finset.sum_pair ne, ite_eq_left rfl, ite_eq_right ne.symm]
  ring
/-- Funkcija s poli 1, −1 + i in 3 ter residuumi 3, −1/2 in 4.
pomozno -/
theorem kvf : ∃ f : ℂ → ℂ, (∀ z, z ≠ 1 → z ≠ -1 + I → z ≠ 3 → DifferentiableAt ℂ f z) ∧ Res f 1 3 ∧ Res f (-1 + I) (-(1 / 2)) := by
  (have ne : (1 : ℂ) ≠ -1 + I := fun e => by have := congrArg Complex.im e; norm_num at this); have p : (1 - (-1 + I) : ℂ) ≠ 0 := sub_ne_zero.mpr ne; have d : ∀ a : ℂ, HasDerivAt (fun z : ℂ => (z - 1) * (z - (-1 + I))) (2 * a - 1 - (-1 + I)) a := fun a => (((hasDerivAt_id' a).sub_const 1).mul ((hasDerivAt_id' a).sub_const _)).congr_deriv (by ring)
  refine ⟨fun z => (3 * (z - (-1 + I)) - 1 / 2 * (z - 1)) / ((z - 1) * (z - (-1 + I))), fun z h1 h2 _ => dkv (P := fun z => 3 * (z - (-1 + I)) - 1 / 2 * (z - 1)) (Q := fun z => (z - 1) * (z - (-1 + I))) (by fun_prop) (by fun_prop) (mul_ne_zero (sub_ne_zero.mpr h1) (sub_ne_zero.mpr h2)),
    rkv (P := fun z => 3 * (z - (-1 + I)) - 1 / 2 * (z - 1)) (Q := fun z => (z - 1) * (z - (-1 + I))) (by fun_prop) (by fun_prop) (by simp) (d 1) (by convert p using 1; ring) ?_,
    rkv (P := fun z => 3 * (z - (-1 + I)) - 1 / 2 * (z - 1)) (Q := fun z => (z - 1) * (z - (-1 + I))) (by fun_prop) (by fun_prop) (by simp) (d (-1 + I)) (by convert neg_ne_zero.mpr p using 1; ring) ?_⟩
  · rw [show (2 * 1 - 1 - (-1 + I) : ℂ) = 1 - (-1 + I) by ring, div_eq_iff p]; ring
  · rw [show (2 * (-1 + I) - 1 - (-1 + I) : ℂ) = -(1 - (-1 + I)) by ring, div_eq_iff (neg_ne_zero.mpr p)]; ring
/-- Znotraj krožnice |z| = 2 sta 1 in −1 + i; integral je 5πi.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-slika
besedilo: »Znotraj sta P in Q, ker je $|-1 + i| = \sqrt2 < 2$. Vsota je $3 - 0{,}5 = 2{,}5$, integral pa $2\pi i\cdot 2{,}5 = 5\pi i$.« -/
theorem kviz_slika (f : ℂ → ℂ) (hf : ∀ z, z ≠ 1 → z ≠ -1 + I → z ≠ 3 → DifferentiableAt ℂ f z) (h1 : Res f 1 3) (h2 : Res f (-1 + I) (-(1 / 2))) :
    (‖-1 + I‖ = √2 ∧ √2 < 2) ∧ (3 - 0.5 : ℝ) = 2.5 ∧ (∮ z in C(0, 2), f z) = 2 * Real.pi * I * 2.5 ∧ 2 * Real.pi * I * 2.5 = 5 * Real.pi * I := by
  (obtain ⟨a, b, c⟩ := kvi hf h1 h2; have e : 2 * Real.pi * I * 2.5 = 5 * Real.pi * I := by ring); exact ⟨⟨a, b⟩, by norm_num, by rw [e]; exact c, e⟩
example := kviz_slika kvf.choose (kvf.choose_spec.1) (kvf.choose_spec.2.1) (kvf.choose_spec.2.2)
/-- Vsota residuumov 2,5 brez faktorja 2πi ni iskani k.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-brez-faktorja
besedilo: »To je vsota residuumov v krogu. Pomnožiti jo moraš še z $2\pi i$.« -/
theorem kviz_brez_faktorja : (3 + -0.5 : ℝ) = 2.5 ∧ (2.5 : ℝ) ≠ 5 ∧ 2 * Real.pi * I * 2.5 = 5 * Real.pi * I := ⟨by norm_num, by norm_num, by ring⟩
/-- Točka 3 je zunaj krožnice; z njenim residuumom bi dobili napačnih 13.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-zunanja
besedilo: »Prištel si tudi singularnost S, ki leži zunaj krožnice.« -/
theorem kviz_zunanja : (3 : ℂ) ∉ Metric.closedBall (0 : ℂ) 2 ∧ (2 * (3 - 0.5 + 4) : ℝ) = 13 ∧ (13 : ℝ) ≠ 5 := by norm_num
/-- Brez negativnega predznaka pri Q bi dobili 7 namesto 5.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-predznak
besedilo: »Pri Q si spregledal negativni predznak.« -/
theorem kviz_predznak : (2 * (3 + 0.5) : ℝ) = 7 ∧ (2 * (3 + -0.5) : ℝ) = 5 ∧ (7 : ℝ) ≠ 5 := by norm_num
/-- pomozno -/ theorem z4i (z : ℂ) : z ^ 2 + 4 = 0 ↔ z = 2 * I ∨ z = -(2 * I) := by have := zrw 2 z; push_cast at this; rw [mul_comm I] at this; rw [← this]; norm_num
/-- Ničli z² + 4 in edina v zgornji polravnini.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-nicli
besedilo: »Ničli imenovalca sta $\pm 2i$, v zgornji polravnini je res samo $2i$.« -/
theorem kviz_nicli (z : ℂ) : (z ^ 2 + 4 = 0 ↔ z = 2 * I ∨ z = -(2 * I)) ∧ (z ^ 2 + 4 = 0 ∧ 0 < z.im ↔ z = 2 * I) := by refine ⟨z4i z, ?_⟩; rw [z4i]; refine ⟨fun ⟨h1, h2⟩ => h1.resolve_right fun h => ?_, fun h => ⟨.inl h, by rw [h]; simp⟩⟩; rw [h] at h2; norm_num at h2
/-- Residuum cos z/(z² + 4) v 2i.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-kvocient
besedilo: »Formula $\frac{p(a)}{q'(a)}$ je uporabljena prav: $q'(2i) = 4i$.« -/
theorem kviz_kvocient : HasDerivAt (fun z : ℂ => z ^ 2 + 4) (4 * I) (2 * I) ∧ Res (fun z => Complex.cos z / (z ^ 2 + 4)) (2 * I) (Complex.cos (2 * I) / (4 * I)) := by
  have d : HasDerivAt (fun z : ℂ => z ^ 2 + 4) (4 * I) (2 * I) := ((hasDerivAt_pow 2 (2 * I)).add_const 4).congr_deriv (by push_cast; ring); exact ⟨d, rkv (P := Complex.cos) (Q := fun z => z ^ 2 + 4) Complex.differentiable_cos (by fun_prop) ((z4i _).mpr (.inl rfl)) d (by simp) rfl⟩
/-- Lok pri cos z ne izgine; pravi integral je (π/2)e^{−2} ≈ 0,21, zgornja meja pa π/2 < 5,9.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-lok
besedilo: »$|\cos z|$ na loku raste približno kot $\frac12 e^{\operatorname{Im} z}$, zato lok ne izgine. Z $e^{iz}$ dobimo $\frac{\pi}{2}e^{-2} \approx 0{,}21$. Rezultat $5{,}9$ je nemogoč že zato, ker je integral največ $\int\frac{dx}{x^2 + 4} = \frac\pi2$.« -/
theorem kviz_lok : (∀ z : ℂ, (Real.exp z.im - Real.exp (-z.im)) / 2 ≤ ‖Complex.cos z‖ ∧ ‖Complex.cos z‖ ≤ (Real.exp z.im + Real.exp (-z.im)) / 2) ∧ ¬ Tendsto (Lok fun z => Complex.cos z / (z ^ 2 + 4)) atTop (𝓝 0) ∧
    (∫ x : ℝ, Real.cos x / (x ^ 2 + 4) = Real.pi / 2 * Real.exp (-2) ∧ |Real.pi / 2 * Real.exp (-2) - 0.21| ≤ 0.005) ∧ ∫ x : ℝ, 1 / (x ^ 2 + 4) = Real.pi / 2 ∧ (∫ x : ℝ, Real.cos x / (x ^ 2 + 4)) ≤ (∫ x : ℝ, 1 / (x ^ 2 + 4)) ∧ Real.pi / 2 < 5.9 := by
  (have f : (2 : ℝ) ^ 2 = 4 := by norm_num); have a := kosw two_pos zero_le_one; have b := kosw two_pos le_rfl; rw [f] at a b; simp only [one_mul, zero_mul, Real.cos_zero, neg_zero, Real.exp_zero, mul_one] at a b; have l := lokcos two_pos; rw [show ((2 : ℝ) : ℂ) ^ 2 = 4 by norm_num] at l
  (have c1 := Real.exp_neg_one_gt_d9; have c2 := Real.exp_neg_one_lt_d9; have k : Real.exp (-2) = Real.exp (-1) ^ 2 := by rw [← Real.exp_nat_mul]; norm_num); (have p1 := Real.pi_gt_d4; have p2 := Real.pi_lt_d4; have e1 : 0.1353 < Real.exp (-2) := by rw [k]; nlinarith); have e2 : Real.exp (-2) < 0.1354 := by rw [k]; nlinarith
  refine ⟨kosn, l, ⟨by rw [a]; ring, by rw [abs_le]; constructor <;> nlinarith⟩, b, ?_, by linarith⟩; rw [a, b]; gcongr; nlinarith
/-- Vrste singularnosti petih funkcij v 0.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-vrste
besedilo: »Pri drugi se ena ničla števca pokrajša, ostane pol prve stopnje. Kosinus in eksponentna funkcija v $0$ nista $0$, zato sta tam pola druge in tretje stopnje. $e^{1/z}$ ima neskončen glavni del.« -/
theorem kviz_vrste : Pol (fun z => (Complex.exp z - 1) / z ^ 2) 0 1 ∧ (Complex.cos 0 ≠ 0 ∧ Complex.exp 0 ≠ 0) ∧ Pol (fun z => Complex.cos z / z ^ 2) 0 2 ∧ Pol (fun z => Complex.exp z / z ^ 3) 0 3 ∧ Bist (fun z => Complex.exp (1 / z)) 0 := by
  refine ⟨pol_pol le_rfl ((dsl Complex.differentiable_exp 0).analyticAt 0) (by rw [dslope_same]; simp) (eventually_nhdsWithin_of_forall fun z hz => ?_), by simp, tabela_pol, pol_pol (by norm_num) (Complex.differentiable_exp.analyticAt 0) (by simp) (.of_forall fun z => by simp), tabela_bistvena⟩
  have : z ≠ 0 := hz; rw [dslope_of_ne _ hz, slope_def_field]; simp only [Complex.exp_zero, sub_zero, pow_one]; field_simp
/-- V števcu residuuma L v iw je w², en w se pokrajša z 2iw.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-krajsanje
besedilo: »V števcu je res $w^2$, a residuum v $iw$ ima v imenovalcu $2iw$, zato se en $w$ pokrajša.« -/
theorem kviz_krajsanje (h w : ℝ) (hw : 0 < w) : Res (fun z => h * w ^ 2 / (z ^ 2 + w ^ 2)) (I * w) (h * w ^ 2 / (2 * I * w)) ∧ h * w ^ 2 / (2 * I * w) = (h * w / (2 * I) : ℂ) := by
  (have w0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw.ne'); exact ⟨rkv (P := fun _ => h * w ^ 2) (Q := fun z => z ^ 2 + w ^ 2) (q' := 2 * I * w) (by fun_prop) (by fun_prop) ((zrw w _).mpr (.inl rfl)) (((hasDerivAt_pow 2 (I * w : ℂ)).add_const _).congr_deriv (by push_cast; ring)) (by simp [w0]) rfl, by field_simp⟩
example := kviz_krajsanje 10 1 one_pos
/-- Pri h = w = 1 je ploščina π; sicer je odvisna od produkta h w: pri A je 10π, pri B 15π.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-pi
besedilo: »Vrednost $\pi$ poznaš od $\frac{1}{1 + x^2}$, kjer je $h = w = 1$. V splošnem je odvisna od produkta $hw$.« -/
theorem kviz_pi : ∫ x : ℝ, 1 * 1 ^ 2 / (x ^ 2 + 1 ^ 2) = Real.pi ∧ (∀ h w : ℝ, 0 < w → ∫ x : ℝ, h * w ^ 2 / (x ^ 2 + w ^ 2) = Real.pi * (h * w)) ∧ (∫ x : ℝ, 10 * 1 ^ 2 / (x ^ 2 + 1 ^ 2)) < ∫ x : ℝ, 5 * 3 ^ 2 / (x ^ 2 + 3 ^ 2) := by refine ⟨by rw [lorA one_pos]; ring, fun h w hw => lorentz h w hw, ?_⟩; rw [lorA one_pos, lorA three_pos]; linarith [Real.pi_pos]
example := kviz_pi.2.1 10 1 one_pos
/-- Ploščina iz residuuma.
trditev: UNI-ULFS-PDEKOMPL/laurentova-vrsta-in-residuumi#kviz-ploscina
besedilo: »$\operatorname{Res}(L, iw) = \frac{hw^2}{2iw} = \frac{hw}{2i}$, zato je ploščina $2\pi i\cdot\frac{hw}{2i} = \pi h w$.« -/
theorem kviz_ploscina (h w : ℝ) (hw : 0 < w) : Res (fun z => h * w ^ 2 / (z ^ 2 + w ^ 2)) (I * w) (h * w / (2 * I)) ∧ 2 * Real.pi * I * (h * w / (2 * I)) = (Real.pi * h * w : ℂ) ∧ ∫ x : ℝ, h * w ^ 2 / (x ^ 2 + w ^ 2) = Real.pi * h * w := by obtain ⟨a, b⟩ := kviz_krajsanje h w hw; rw [b] at a; exact ⟨a, by field_simp, lorA hw⟩
example := kviz_ploscina 5 3 three_pos


end Evklid.Lekcije.UNI_ULFS_PDEKOMPL.LaurentovaVrstaInResiduumi
